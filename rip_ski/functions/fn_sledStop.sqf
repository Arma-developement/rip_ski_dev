/*
 * RIP_SKI_fnc_sledStop
 * [unidad] - (donde la unidad es local) baja a la IA del "vehiculo con esquies" y lo borra.
 */
params ["_u"];
private _veh = _u getVariable ["RIP_SKI_sled", objNull];
if (isNull _veh) then {_veh = objectParent _u};
if (isNull _veh || {!(_veh isKindOf "RIP_SKI_Sled")}) exitWith {};
unassignVehicle _u;
(group _u) leaveVehicle _veh;
moveOut _u;
_u setVariable ["RIP_SKI_sled", objNull, true];
_u setVariable ["RIP_SKI_forced", false, true];
[{params ["_veh"]; if (!isNull _veh) then {{moveOut _x} forEach crew _veh; deleteVehicle _veh}}, [_veh], 1] call CBA_fnc_waitAndExecute;
