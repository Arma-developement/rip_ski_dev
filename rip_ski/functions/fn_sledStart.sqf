/*
 * RIP_SKI_fnc_sledStart
 * [unidad, [texEsquies, texBastones]] - PRUEBA: sube a la IA a un "vehiculo con esquies" (RIP_SKI_Sled)
 * como conductora. El juego la maneja (rutas, obstaculos, waypoints). Si se baja o muere, el vehiculo se borra.
 */
params ["_u", "_gear"];
private _log = {
    params ["_msg"];
    diag_log text format ["[RIP_SKI] vehiculo: %1", _msg];
    if (RIP_SKI_debug) then {[format ["[RIP_SKI] vehiculo: %1", _msg]] remoteExec ["systemChat", 0]};
};
if (!local _u || {!alive _u} || {!isNull objectParent _u}) exitWith {
    [format ["%1 no se puede subir (local %2, viva %3, en vehiculo %4)", name _u, local _u, alive _u, !isNull objectParent _u]] call _log;
};
if !(isClass (configFile >> "CfgVehicles" >> "RIP_SKI_Sled")) exitWith {["falta la clase RIP_SKI_Sled"] call _log};

private _pos = getPosATL _u;
private _dir = getDir _u;
private _veh = createVehicle ["RIP_SKI_Sled", [0, 0, 1000], [], 0, "CAN_COLLIDE"];
if (isNull _veh) exitWith {["no se pudo crear"] call _log};
_veh allowDamage false;
_veh setDir _dir;
_veh setPosATL [_pos select 0, _pos select 1, (_pos select 2) + 0.15];
_veh setObjectTextureGlobal [0, _gear select 0];
_veh setObjectTextureGlobal [1, _gear select 1];
_veh setFuel 1;
// que la IA no se baje sola (sin puntos de dano el juego puede creerlo "inmovil")
_veh allowCrewInImmobile [true, true];
_veh setUnloadInCombat [false, false];
_u setVariable ["RIP_SKI_sled", _veh, true];

// el vehiculo tiene que ser del grupo y estar asignado, si no el lider le ordena bajarse
private _grp = group _u;
_grp addVehicle _veh;
_u assignAsDriver _veh;
_u moveInDriver _veh;
[_u] allowGetIn true;
[_u] orderGetIn true;
[{(_this select 0) allowDamage true}, [_veh], 1] call CBA_fnc_waitAndExecute;

// Sin combustible real: si llega a vaciarse, se vuelve a llenar
_veh addEventHandler ["Fuel", {params ["_veh", "_has"]; if (!_has && {local _veh}) then {_veh setFuel 1}}];
_veh addEventHandler ["GetOut", {
    params ["_veh", "", "_unit"];
    diag_log text format ["[RIP_SKI] vehiculo: %1 se bajo", name _unit];
    [{params ["_veh"]; if (!isNull _veh && {(crew _veh) isEqualTo []}) then {deleteVehicle _veh}}, [_veh], 3] call CBA_fnc_waitAndExecute;
}];
_u addEventHandler ["Killed", {
    params ["_u"];
    private _veh = _u getVariable ["RIP_SKI_sled", objNull];
    if (isNull _veh) exitWith {};
    [{params ["_u", "_veh"]; moveOut _u; deleteVehicle _veh}, [_u, _veh], 1] call CBA_fnc_waitAndExecute;
}];

// Estabilizador (donde el vehiculo es local): no deja que se de vuelta ni que se embale en bajada
[{
    params ["_veh", "_id"];
    if (isNull _veh || {!alive _veh}) exitWith {[_id] call CBA_fnc_removePerFrameHandler};
    if (!local _veh) exitWith {};
    private _up = vectorUp _veh;
    private _n = surfaceNormal getPosASL _veh;
    if (acos (((_up vectorDotProduct _n) min 1) max -1) > 10) then {
        private _newUp = vectorNormalized ((_up vectorMultiply 0.4) vectorAdd (_n vectorMultiply 0.6));
        private _dir = vectorDir _veh;
        _dir = vectorNormalized (_dir vectorDiff (_newUp vectorMultiply (_dir vectorDotProduct _newUp)));
        private _v = velocity _veh;
        _veh setVectorDirAndUp [_dir, _newUp];
        _veh setVelocity _v;
    };
    private _v = velocity _veh;
    private _s = vectorMagnitude _v;
    if (_s > 11) then {_veh setVelocity (_v vectorMultiply (11 / _s))};   // ~40 km/h
}, 0, _veh] call CBA_fnc_addPerFrameHandler;

// diagnostico a los 3 s
[{
    params ["_u", "_veh", "_log"];
    [format ["%1 -> creado %2, conductor %3, puede moverse %4, combustible %5",
        name _u, !isNull _veh, if (isNull _veh) then {"-"} else {driver _veh isEqualTo _u}, canMove _veh, fuel _veh]] call _log;
}, [_u, _veh, _log], 3] call CBA_fnc_waitAndExecute;
