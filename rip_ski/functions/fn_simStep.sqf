/*
 * RIP_SKI_fnc_simStep
 * [unidad, estado, dt, [adelante, freno, giro, huevo, salto], esIA]
 * Un paso de la fisica de esqui (la usan el jugador y la IA). Mueve la unidad, maneja choques,
 * saltos, dano por caida y la postura. Devuelve [velocidad m/s, normal del suelo, nieve, en el aire].
 */
params ["_u", "_st", "_dt", "_in", ["_isAI", false]];
_in params ["_fwd", "_brake", "_steer", "_tuck", "_jump"];
private _result = [0, [0, 0, 1], true, false];
// Con el arma en las manos (disparo desde la cadera): sin bastones (solo se desliza) y sin huevo
private _gun = _u getVariable ["RIP_SKI_gunOut", false];
private _poles = (_u getVariable ["RIP_SKI_poles", false]) && {!_gun};
if (_gun) then {_tuck = false};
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
if (surfaceIsWater _pos) exitWith {[_u, 0] call RIP_SKI_fnc_stop; _result};
// Apoyado en los bastones (apoyo de tiro): quieto en el lugar, a la altura del suelo
private _rest = _u getVariable ["RIP_SKI_rest", 0];
if (_rest > 0) exitWith {
    // rodilla en tierra = postura del juego, que no viene hundida como la de esqui: sin esa correccion
    private _lift = [_st get "lift", 0] select (_rest == 2);
    _pos set [2, (getTerrainHeightASL _pos) + ((_lift + RIP_SKI_skiThick - RIP_SKI_bootGap + RIP_SKI_bodyLift) max RIP_SKI_minRide)];
    _st set ["pos", _pos];
    _st set ["vel", [0, 0, 0]];
    _st set ["air", false];
    [_u, _st, _pos, _st getOrDefault ["heading", getDir _u], [0, 0, 0], [0, 0, 0]] call RIP_SKI_fnc_place;
    if (!_isAI && {!((objectParent _u) isEqualTo (_st getOrDefault ["car", objNull]))} && {time > (_st get "animT")}) then {
        _st set ["animT", time + 1];
        [_u, _st] call RIP_SKI_fnc_carrier;
        [_u, ["RIP_SKI_GunRest", "RIP_SKI_GunKneel"] select (_rest == 2)] remoteExec ["switchMove", 0];
    };
    [0, surfaceNormal _pos, true, false]
};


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
        private _res = lineIntersectsSurfaces [_from, _from vectorAdd _reach, _u, _st getOrDefault ["car", objNull], true, 1, "GEOM", "NONE"];
        if (_res isNotEqualTo [] && {!isNull ((_res select 0) select 2)}) exitWith {_hit = _res};
    } forEach [0.7, 0.3, 0.12, 1.3];   // 0.12 = piedras bajas
    if (_hit isNotEqualTo []) then {
        // la IA nunca se cae: se frena (y su piloto busca por donde seguir)
        if (!_isAI && {_spd * 3.6 > RIP_SKI_crashSpeed}) then {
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
    _result
};

// --- Moverse ---
private _nx = (_pos select 0) + (_vh select 0) * _dt;
private _ny = (_pos select 1) + (_vh select 1) * _dt;
// La postura de esqui se dibuja hundida: al ponerse los esquies se mide UNA vez cuanto bajo el pie
// respecto de parado normal (durante RIP_SKI_liftMeasureTime) y despues esa altura queda FIJA.
if (!_isAI && {!(_st getOrDefault ["liftFixed", false])} && {time > (_st get "liftT")}) then {
    _st set ["liftT", time + 0.1];
    private _h = [_u] call RIP_SKI_fnc_footHeight;
    if (!isNil "_h" && {(toLower animationState _u) in ["rip_ski_stance", "rip_ski_tuck", "rip_ski_push"]}) then {
        private _base = missionNamespace getVariable ["RIP_SKI_ankleH", RIP_SKI_ankleHDefault];
        private _samples = _st getOrDefault ["liftSamples", []];
        _samples pushBack (((_base - _h) max -1) min 2);   // puede ser negativo: la animacion ya viene levantada
        _st set ["liftSamples", _samples];
        _st set ["lift", _samples select (count _samples - 1)];
        if (time > (_st get "liftStart") + RIP_SKI_liftMeasureTime) then {
            // valor del medio de lo medido (descarta lecturas raras) y se guarda para las proximas veces
            private _sorted = +_samples; _sorted sort true;
            private _lift = _sorted select floor (count _sorted / 2);
            _st set ["lift", _lift];
            _st set ["liftFixed", true];
            RIP_SKI_liftCache = _lift;
            _u setVariable ["RIP_SKI_lift", _lift, true];
            if (RIP_SKI_debug) then {systemChat format ["RIP Esquies: correccion de altura %1 m (cerca de 0 = la animacion ya viene a la altura justa)", (round (_lift * 100)) / 100]};
        };
    };
};
private _tz = (getTerrainHeightASL [_nx, _ny]) + (((_st get "lift") + RIP_SKI_skiThick - RIP_SKI_bootGap + RIP_SKI_bodyLift) max RIP_SKI_minRide);   // los pies arriba del esqui, nunca bajo el suelo
// En pendiente: que ningun pie quede bajo el suelo (el juego lo empuja y LASTIMA). Se mira el terreno bajo
// la huella de los pies y se sube lo que haga falta (en plano no cambia nada).
private _tc = getTerrainHeightASL [_nx, _ny];
private _clr = 0;
{
    _x params ["_a", "_b"];
    private _p = [_nx + (sin _h) * _a + (cos _h) * _b, _ny + (cos _h) * _a - (sin _h) * _b];
    _clr = _clr max ((getTerrainHeightASL _p) - _tc);
} forEach (RIP_SKI_footprint + [[0.3 + _spd * 0.06, 0]]);   // + un punto mas adelante segun la velocidad
_tz = _tz max (_tc + (_clr min 0.4));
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
    // saltito automatico al ponerse los esquies (asi queda a la altura correcta)
    // (espera a que la altura ya este fija y a que los demas clientes ya tengan la postura de esqui:
    //  si salta antes, en los otros clientes no corrige nada)
    if (RIP_SKI_hopHeight > 0 && {time > (_st getOrDefault ["hopT", 1e9])} && {_isAI || {_st getOrDefault ["liftFixed", false]}}
        && {(toLower animationState _u) in ["rip_ski_stance", "rip_ski_tuck", "rip_ski_push"]}) then {
        _st deleteAt "hopT";
        _vz = sqrt (2 * _g * RIP_SKI_hopHeight); _air = true; _z = _tz + 0.02;
    };
    if (_jump && {time > (_st get "jumpT")}) then {
        _st set ["jumpT", time + 1];
        _vz = RIP_SKI_jumpSpeed; _air = true; _z = _tz + 0.02;
    };
};
// Sin dano por caida: en el aire y un rato despues de aterrizar la unidad no recibe dano
if (_air || {_landing > 0}) then {_st set ["protectT", time + RIP_SKI_noFallDmgTime]};
// bajadas muy empinadas y rapidas: tambien sin dano (el juego puede tomarlas como caida)
if (!_air && {abs _vz > 2}) then {_st set ["protectT", time + 0.5]};
// Cambio brusco de pendiente a velocidad (salir de una bajada, una loma): el juego lo toma como CHOQUE contra
// el suelo ("collision") y lastima. Si la velocidad vertical cambia rapido, sin dano un momento.
private _vzPrev = _st getOrDefault ["vzPrev", _vz];
_st set ["vzPrev", _vz];
if (!_air && {_spd > 5} && {abs (_vz - _vzPrev) / (_dt max 0.005) > 3}) then {_st set ["protectT", time + 1]};
// y mirando adelante: si la pendiente a 1 s de camino es distinta de la actual, protegido desde antes
if (!_air && {_spd > 8}) then {
    private _ahead = [_nx, _ny, 0] vectorAdd ((vectorNormalized [_vh select 0, _vh select 1, 0]) vectorMultiply (_spd * 0.6));
    private _nA = surfaceNormal _ahead;
    if (acos (((_n vectorDotProduct _nA) min 1) max -1) > 6) then {_st set ["protectT", time + 1]};
};
private _protect = _air || {time < (_st getOrDefault ["protectT", 0])};
if (_protect isNotEqualTo (_st getOrDefault ["protected", false])) then {
    _st set ["protected", _protect];
    [_u, !_protect] call RIP_SKI_fnc_setDamage;
};

_pos = [_nx, _ny, _z];
_st set ["pos", _pos];
_st set ["vel", [_vh select 0, _vh select 1, _vz]];
_st set ["air", _air];
// Con portador (normal): se mueve el portador con la velocidad real (los demas lo ven fluido).
// Sin portador: se mueve la unidad; apoyada sin velocidad vertical (el juego lo tomaria como caida).
// Multijugador: un "temblor" minimo y alternado en la velocidad VERTICAL que se manda (no en la posicion ni en
// el rumbo: la camara no se mueve) para que el juego note cambios y actualice a los demas mas seguido.
private _vzN = (_vz max -4) min 4;
if (RIP_SKI_netDither > 0 && {isMultiplayer} && {_spd > 0.5}) then {
    private _sgn = [1, -1] select (_st getOrDefault ["dith", false]);
    _st set ["dith", _sgn > 0];
    _vzN = _vzN + _sgn * RIP_SKI_netDither;
};
[_u, _st, _pos, _h, [_vh select 0, _vh select 1, _vz], [_vh select 0, _vh select 1, _vzN]] call RIP_SKI_fnc_place;
// (velocidad vertical REAL tambien apoyado: con 0, en bajada los otros clientes lo veian "levitando" porque
//  entre envio y envio lo movian en horizontal. El dano en pendiente lo evitan la huella de los pies y las
//  protecciones de abajo)

// --- Postura (se ve en todos los clientes) ---
private _anim = toLower animationState _u;
private _want = "RIP_SKI_Stance";
if (_tuck) then {_want = "RIP_SKI_Tuck"} else {
    if (_fwd > 0.1 && {_poles} && {!_air}) then {_want = "RIP_SKI_Push"};
};
// Con el arma: va en la posicion de tiro del portador (la postura la pone el juego); si se cayo de ahi, vuelve
if (_gun) exitWith {
    if (!_isAI && {!((objectParent _u) isEqualTo (_st getOrDefault ["car", objNull]))} && {time > (_st get "animT")}) then {
        _st set ["animT", time + 1];
        [_u, _st] call RIP_SKI_fnc_carrier;
    };
    [vectorMagnitude [_vh select 0, _vh select 1, _vz], _n, _snow, _air]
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
[vectorMagnitude [_vh select 0, _vh select 1, _vz], _n, _snow, _air]
