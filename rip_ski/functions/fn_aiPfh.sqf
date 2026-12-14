/*
 * RIP_SKI_fnc_aiPfh (cada cuadro, donde la IA es local)
 * Piloto de la IA con esquies: va hacia su waypoint (lider) o su lugar en la formacion (subordinado),
 * dobla hacia alla, se impulsa con los bastones, frena al llegar o si va demasiado rapido.
 * Usa la misma fisica que el jugador (RIP_SKI_fnc_simStep).
 */
params ["_args", "_pfh"];
_args params ["_u"];
if (isNull _u || {!(_u getVariable ["RIP_SKI_on", false])}) exitWith {[_pfh] call CBA_fnc_removePerFrameHandler};
if (!local _u) exitWith {};                                  // la maneja otra maquina (Zeus / jugador)
if (!alive _u || {_u getVariable ["ACE_isUnconscious", false]} || {!isNull objectParent _u} || {!isNull attachedTo _u && {!((attachedTo _u) isKindOf "RIP_SKI_Carrier")}}) exitWith {
    [_pfh] call CBA_fnc_removePerFrameHandler;
    _u enableAI "ANIM";
    [_u, 2] call RIP_SKI_fnc_stop;
};
if (isPlayer _u || {hasInterface && {ACE_player isEqualTo _u}}) exitWith {};   // la maneja una persona

private _st = _u getVariable "RIP_SKI_aiSt";
private _now = time;
private _last = _st getOrDefault ["lastT", _now];
// si estuvo un rato sin manejarse (Zeus la tuvo), retomar desde donde esta
if (_now - _last > 0.5) then {
    _st set ["pos", getPosASL _u];
    _st set ["vel", [0, 0, 0]];
    _st set ["air", false];
    _st set ["heading", getDir _u];
    _last = _now;
};
private _dt = ((_now - _last) max 0) min 0.05;
_st set ["lastT", _now];
if (_dt <= 0) exitWith {};

// --- A donde va ---
private _grp = group _u;
private _tgt = [];
if (leader _grp isEqualTo _u) then {
    private _wi = currentWaypoint _grp;
    if (_wi < count waypoints _grp) then {
        private _wp = waypointPosition [_grp, _wi];
        if (_wp isNotEqualTo [0, 0, 0]) then {_tgt = _wp};
    };
    if (_tgt isEqualTo []) then {
        (expectedDestination _u) params ["_p", "_mode"];
        if (_mode != "DoNotPlan" && {_p isNotEqualTo [0, 0, 0]}) then {_tgt = _p};
    };
} else {
    private _fp = formationPosition _u;
    if (_fp isNotEqualTo [0, 0, 0]) then {_tgt = _fp};
};

private _vel = _st get "vel";
private _spd = vectorMagnitude [_vel select 0, _vel select 1, 0];
private _fwd = 0; private _brake = 0; private _steer = 0;
if (_tgt isEqualTo []) then {
    _brake = 1;                                                // sin destino: frenar y quedarse
} else {
    private _pos = _st get "pos";
    private _dist = _pos distance2D _tgt;
    private _bearing = _pos getDir _tgt;
    // Esquivar: cada 0.2 s mira hacia adelante en varios angulos y elige el libre mas cercano al destino
    if (time > (_st getOrDefault ["avoidT", 0])) then {
        _st set ["avoidT", time + 0.2];
        private _look = ((_spd * 2.5) max 6) min 25;
        private _best = -1;
        {
            private _b = _bearing + _x;
            private _dir = [sin _b, cos _b, 0] vectorMultiply _look;
            private _clear = true;
            {
                private _from = _pos vectorAdd [0, 0, _x];
                private _res = lineIntersectsSurfaces [_from, _from vectorAdd _dir, _u, _u getVariable ["RIP_SKI_car", objNull], true, 1, "GEOM", "NONE"];
                if (_res isNotEqualTo [] && {!isNull ((_res select 0) select 2)}) exitWith {_clear = false};
            } forEach [0.15, 0.6];
            if (_clear) exitWith {_best = _b};
        } forEach [0, 20, -20, 40, -40, 65, -65, 90, -90];
        _st set ["avoidBlocked", _best < 0];
        _st set ["avoidBearing", [_best, _bearing] select (_best < 0)];
    };
    _bearing = _st getOrDefault ["avoidBearing", _bearing];
    private _diff = (((_bearing - (_st getOrDefault ["heading", getDir _u])) + 540) mod 360) - 180;
    _steer = ((_diff / 25) max -1) min 1;
    if (_dist < RIP_SKI_aiArrive) then {
        _brake = 1;
    } else {
        if (abs _diff < 55) then {_fwd = 1};
        if (_spd * 3.6 > RIP_SKI_aiMaxSpeed) then {_brake = 0.6; _fwd = 0};   // no pasarse de velocidad
        if (abs _diff > 100 && {_spd > 3}) then {_brake = 1; _fwd = 0};       // va al reves: frenar para doblar
        if (_dist < RIP_SKI_aiArrive * 3 && {_spd > 4}) then {_brake = 0.8; _fwd = 0};
        if (_st getOrDefault ["avoidBlocked", false]) then {_brake = 1; _fwd = 0};   // todo tapado: frenar
    };
};
[_u, _st, _dt, [_fwd, _brake, _steer, false, false], true] call RIP_SKI_fnc_simStep;
