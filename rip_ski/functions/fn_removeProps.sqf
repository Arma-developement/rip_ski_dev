/*
 * RIP_SKI_fnc_removeProps
 * [unidad] - borra los esquies/bastones que esta maquina dibuja para esa unidad.
 */
params ["_u"];
private _i = RIP_SKI_watched findIf {(_x select 0) isEqualTo _u};
if (_i < 0) exitWith {};
{deleteVehicle _x} forEach ((RIP_SKI_watched select _i) select 1);
RIP_SKI_watched deleteAt _i;
