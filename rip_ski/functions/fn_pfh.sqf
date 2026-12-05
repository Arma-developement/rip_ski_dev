/*
 * RIP_SKI_fnc_pfh
 * Fisica del esquiador (solo en la maquina del jugador que esquia, cada cuadro).
 *  W = impulsarse con los bastones   S = frenar (cuna)   A/D = doblar
 *  Shift = agacharse (huevo, mas rapido)   V = saltar
 * La gravedad empuja pendiente abajo, los esquies hacen que la velocidad siga a la punta,
 * hay rozamiento de nieve + aire, saltos al pasar lomas y choque contra objetos.
 */
params ["", "_pfh"];
private _st = RIP_SKI_st;
private _u = _st get "unit";

if (isNull _u || {!(_u getVariable ["RIP_SKI_on", false])}) exitWith {
    [_pfh] call CBA_fnc_removePerFrameHandler;
    RIP_SKI_pfh = nil;
};
// Salidas: muerto, inconsciente, subio a un vehiculo, lo engancharon, cambio de unidad (Zeus), agua
// (muerto/inconsciente/vehiculo/enganchado: sin tocar la animacion, ya la maneja otro sistema)
if (!alive _u || {_u getVariable ["ACE_isUnconscious", false]} || {!isNull objectParent _u} || {!isNull attachedTo _u}) exitWith {
    [_u, 2] call RIP_SKI_fnc_stop;
};
// Zeus tomo otra unidad: el esquiador queda en PAUSA con los esquies puestos (quieto, a su altura,
// sin caerse) y sigue normal cuando se vuelve a controlarlo
if !(ACE_player isEqualTo _u) exitWith {
    _st set ["vel", [0, 0, 0]];
    _u setPosASL (_st get "pos");
    _u setVelocity [0, 0, 0];
};

// Tiempo del JUEGO (no del reloj): con el juego en pausa no avanza y el esquiador no se mueve
private _now = time;
private _dt = ((_now - (_st getOrDefault ["lastT", _now])) max 0) min 0.05;
_st set ["lastT", _now];
// Quieto en el lugar: pausa (un jugador), menu de pausa, camara libre o Zeus abiertos
if (_dt <= 0 || {isGamePaused} || {!isNull (findDisplay 49)} || {!isNull (findDisplay 314)} || {!isNull (findDisplay 312)} || {!isNull curatorCamera}) exitWith {
    _st set ["vel", [0, 0, 0]];
    _u setPosASL (_st get "pos");
    _u setVelocity [0, 0, 0];
};
private _g = RIP_SKI_gravity;

private _pos = +(_st get "pos");
// Si algo lo movio lejos (teletransporte, Zeus), se toma la posicion real
if ((getPosASL _u) distance _pos > 3) then {
    _pos = getPosASL _u;
    _st set ["vel", [0, 0, 0]];
    _st set ["air", false];
};
private _vel = _st get "vel";
private _air = _st get "air";
if (surfaceIsWater _pos) exitWith {[_u, 0] call RIP_SKI_fnc_stop};

// --- Teclas ---
private _fwd = ((inputAction "MoveForward") + (inputAction "MoveFastForward") + (inputAction "MoveSlowForward")) min 1;
private _brake = (inputAction "MoveBack") min 1;
private _steer = (((inputAction "TurnRight") + (inputAction "MoveRight")) min 1) - (((inputAction "TurnLeft") + (inputAction "MoveLeft")) min 1);
private _tuck = (inputAction "Turbo") > 0.5;
private _jump = (inputAction "GetOver") > 0.5;
if (!isNull curatorCamera || {dialog} || {visibleMap} || {!isNull (findDisplay 602)} || {!isNull (findDisplay 312)}) then {
    _fwd = 0; _brake = 0; _steer = 0; _tuck = false; _jump = false;
};
private _poles = _u getVariable ["RIP_SKI_poles", false];

// --- Direccion ---
private _vh = [_vel select 0, _vel select 1, 0];
private _spd = vectorMagnitude _vh;
private _turn = RIP_SKI_turnRate * (1 - 0.4 * ((_spd / 25) min 1));
if (_spd < 1) then {_turn = RIP_SKI_turnRate * 0.6};
// El rumbo lo manejan SOLO A/D (el mouse mueve la camara, no gira al esquiador)
private _h = ((_st getOrDefault ["heading", getDir _u]) + _steer * _turn * _dt) mod 360;
_st set ["heading", _h];
private _f = [sin _h, cos _h, 0];

private _snow = [_pos] call RIP_SKI_fnc_isSnow;
private _n = surfaceNormal _pos;
private _push = 0;

if (!_air) then {
    // Gravedad a lo largo de la pendiente (componente horizontal)
    private _nz = _n select 2;
    private _ag = [_g * _nz * (_n select 0), _g * _nz * (_n select 1), 0];
    // Impulso (bastones / patinando)
    private _along = _vh vectorDotProduct _f;
    if (_fwd > 0.1 && {!_tuck}) then {
        private _max = [RIP_SKI_pushMaxNoPoles, RIP_SKI_pushMax] select _poles;
        if (_along < _max) then {_push = ([RIP_SKI_pushAccelNoPoles, RIP_SKI_pushAccel] select _poles) * _fwd};
    };
    _vh = _vh vectorAdd (_ag vectorMultiply _dt);
    _vh = _vh vectorAdd (_f vectorMultiply (_push * _dt));

    // Los esquies llevan la velocidad hacia donde apuntan (derrapar cuesta velocidad)
    _spd = vectorMagnitude _vh;
    if (_spd > 0.05) then {
        private _tgt = [_f, _f vectorMultiply -1] select ((_vh vectorDotProduct _f) < 0);
        private _cur = vectorNormalized _vh;
        private _ang = acos (((_cur vectorDotProduct _tgt) max -1) min 1);
        private _maxRot = [RIP_SKI_carve * _dt, 180] select (_spd < 1);
        private _k = [_maxRot / (_ang max 0.001), 1] select (_ang <= _maxRot);
        private _nd = vectorNormalized ((_cur vectorMultiply (1 - _k)) vectorAdd (_tgt vectorMultiply _k));
        _spd = _spd * (1 - ((_ang min _maxRot) * RIP_SKI_skidLoss));
        _vh = _nd vectorMultiply _spd;
    };

    // Rozamiento (nieve / fuera de la nieve), aire y freno
    private _mu = [RIP_SKI_muOff, RIP_SKI_mu] select _snow;
    private _dec = _g * _nz * _mu + ([RIP_SKI_drag, RIP_SKI_dragTuck] select _tuck) * _spd * _spd;
    if (_brake > 0.1) then {_dec = _dec + RIP_SKI_brakeDecel * _brake};
    if (_spd > 0) then {
        private _ns = (_spd - _dec * _dt) max 0;
        _vh = _vh vectorMultiply (_ns / _spd);
        _spd = _ns;
    };
    // Quieto: en pendiente suave (o frenando) no arranca solo
    private _slope = vectorMagnitude _ag;
    if (_spd < 0.25 && {_push == 0} && {(_slope < _g * _nz * RIP_SKI_muStatic) || {_brake > 0.1 && {_slope < RIP_SKI_brakeHold}}}) then {
        _vh = [0, 0, 0]; _spd = 0;
    };
} else {
    // En el aire: un poco de resistencia del aire, nada mas
    _spd = vectorMagnitude _vh;
    if (_spd > 0) then {
        private _ns = (_spd - ([RIP_SKI_drag, RIP_SKI_dragTuck] select _tuck) * _spd * _spd * _dt) max 0;
        _vh = _vh vectorMultiply (_ns / _spd);
        _spd = _ns;
    };
};

// Tope de velocidad
private _vmax = RIP_SKI_maxSpeed / 3.6;
if (_spd > _vmax) then {_vh = _vh vectorMultiply (_vmax / _spd); _spd = _vmax};

// --- Choques contra objetos (arboles, paredes, vehiculos...) ---
private _stepLen = _spd * _dt;
if (_stepLen > 0.001) then {
    private _dir = vectorNormalized _vh;
    private _reach = _dir vectorMultiply (_stepLen + 0.45);
    private _hit = [];
    {
        private _from = _pos vectorAdd [0, 0, _x];
        private _res = lineIntersectsSurfaces [_from, _from vectorAdd _reach, _u, objNull, true, 1, "GEOM", "NONE"];
        if (_res isNotEqualTo [] && {!isNull ((_res select 0) select 2)}) exitWith {_hit = _res};
    } forEach [0.7, 0.3, 1.3];
    if (_hit isNotEqualTo []) then {
        if (_spd * 3.6 > RIP_SKI_crashSpeed) then {
            _st set ["crash", _spd];
        } else {
            _vh = [0, 0, 0]; _spd = 0;
        };
    };
};
if (!isNil {_st get "crash"}) exitWith {
    private _s = _st get "crash";
    _st deleteAt "crash";
    [_u, _s] call RIP_SKI_fnc_crash;
};

// --- Moverse ---
private _nx = (_pos select 0) + (_vh select 0) * _dt;
private _ny = (_pos select 1) + (_vh select 1) * _dt;
// La postura de esqui se dibuja hundida: al ponerse los esquies se mide UNA vez cuanto bajo el pie
// respecto de parado normal (durante RIP_SKI_liftMeasureTime) y despues esa altura queda FIJA.
if (!(_st getOrDefault ["liftFixed", false]) && {time > (_st get "liftT")}) then {
    _st set ["liftT", time + 0.1];
    private _h = [_u] call RIP_SKI_fnc_footHeight;
    if (!isNil "_h" && {(toLower animationState _u) in ["rip_ski_stance", "rip_ski_tuck", "rip_ski_push"]}) then {
        private _base = missionNamespace getVariable ["RIP_SKI_ankleH", RIP_SKI_ankleHDefault];
        private _samples = _st getOrDefault ["liftSamples", []];
        _samples pushBack (((_base - _h) max 0) min 2);
        _st set ["liftSamples", _samples];
        _st set ["lift", selectMax _samples];
        if (time > (_st get "liftStart") + RIP_SKI_liftMeasureTime) then {
            // valor del medio de lo medido (descarta lecturas raras) y se guarda para las proximas veces
            private _sorted = +_samples; _sorted sort true;
            private _lift = _sorted select floor (count _sorted / 2);
            _st set ["lift", _lift];
            _st set ["liftFixed", true];
            RIP_SKI_liftCache = _lift;
            _u setVariable ["RIP_SKI_lift", _lift, true];
        };
    };
};
private _tz = (getTerrainHeightASL [_nx, _ny]) + (_st get "lift") + RIP_SKI_skiThick - RIP_SKI_bootGap + RIP_SKI_bodyLift;   // los pies quedan arriba del esqui
private _vz = _vel select 2;
private _z = _tz;
private _landing = 0;
if (_air) then {
    _vz = _vz - _g * _dt;
    _z = (_pos select 2) + _vz * _dt;
    if (_z <= _tz) then {
        _landing = -_vz;
        _z = _tz; _air = false; _vz = 0;
    };
} else {
    // Si el suelo cae mas rapido que la gravedad (una loma), sale volando
    private _zb = (_pos select 2) + _vz * _dt - 0.5 * _g * _dt * _dt;
    if (_zb > _tz + 0.06 && {_spd > 4}) then {
        _air = true; _z = _zb; _vz = _vz - _g * _dt;
    } else {
        _z = _tz;
        _vz = (((_tz - (_pos select 2)) / _dt) max (-1.5 * _spd - 1)) min (1.5 * _spd + 1);
    };
    if (_jump && {time > (_st get "jumpT")}) then {
        _st set ["jumpT", time + 1];
        _vz = RIP_SKI_jumpSpeed; _air = true; _z = _tz + 0.02;
    };
};
// Sin dano por caida: en el aire y un rato despues de aterrizar la unidad no recibe dano
if (_air || {_landing > 0}) then {_st set ["protectT", time + RIP_SKI_noFallDmgTime]};
private _protect = _air || {time < (_st getOrDefault ["protectT", 0])};
if (_protect isNotEqualTo (_st getOrDefault ["protected", false])) then {
    _st set ["protected", _protect];
    [_u, !_protect] call RIP_SKI_fnc_setDamage;
};

// MP TEST: RIP_SKI_noLift = true keeps the unit at snow level (no lift), to see whether the
// lift is what other players see buried
if (RIP_SKI_noLift && {!_air}) then {_z = getTerrainHeightASL [_nx, _ny]};
_pos = [_nx, _ny, _z];
_st set ["pos", _pos];
_st set ["vel", [_vh select 0, _vh select 1, _vz]];
_st set ["air", _air];
private _netVel = [_vh select 0, _vh select 1, (_vz max -4) min 4];
if (RIP_SKI_moveMode in [1, true]) then {
    // MP TEST: position, velocity and direction in ONE update, with the real velocity, which
    // other machines extrapolate from (instead of three separate setDir/setPosASL/setVelocity)
    private _dirV = [sin _h, cos _h, 0];
    _u setVelocityTransformation [_pos, _pos, _netVel, _netVel, _dirV, _dirV, [0, 0, 1], [0, 0, 1], 1];
} else {
    _u setDir _h;
    _u setPosASL _pos;
    _u setVelocity _netVel;
};

// --- Postura (se ve en todos los clientes) ---
private _anim = toLower animationState _u;
private _want = "RIP_SKI_Stance";
if (_tuck) then {_want = "RIP_SKI_Tuck"} else {
    if (_fwd > 0.1 && {_poles} && {!_air}) then {_want = "RIP_SKI_Push"};
};
if (_anim in ["rip_ski_stance", "rip_ski_tuck", "rip_ski_push"]) then {
    if (_want isNotEqualTo (_st get "anim")) then {
        _st set ["anim", _want];
        _u playMoveNow _want;
    };
} else {
    // algo le cambio la animacion (caida, etc.): volver a la postura
    if (time > (_st get "animT")) then {
        _st set ["animT", time + 1];
        _st set ["anim", _want];
        [_u, _want] remoteExec ["switchMove", 0];
    };
};

// --- Cartel de velocidad (depuracion) ---
if (RIP_SKI_debug && {time > (_st getOrDefault ["hudT", 0])}) then {
    _st set ["hudT", time + 0.1];
    [vectorMagnitude [_vh select 0, _vh select 1, _vz], _n, _snow, _air] call RIP_SKI_fnc_hud;
};
