/*
 * RIP_SKI_fnc_physicsInit
 * [unidad] - arranca la fisica de esqui en ESTA maquina para la unidad que se controla
 * (al ponerse los esquies, o al tomar con Zeus una IA que ya tiene esquies puestos).
 */
params ["_u"];
private _pos = getPosASL _u;
_pos set [2, getTerrainHeightASL _pos];
RIP_SKI_st = createHashMapFromArray [
    ["unit", _u], ["heading", getDir _u], ["pos", _pos], ["vel", [0, 0, 0]], ["air", false], ["hopT", time + RIP_SKI_hopDelay],
    ["jumpT", 0], ["animT", time + 1], ["pushT", 0], ["anim", "RIP_SKI_Stance"], ["lift", [RIP_SKI_fixedLift, missionNamespace getVariable ["RIP_SKI_liftCache", 0]] select (RIP_SKI_fixedLift < 0)], ["liftT", time + 0.3], ["liftStart", time + 0.3], ["liftFixed", RIP_SKI_fixedLift >= 0 || {!isNil "RIP_SKI_liftCache"}], ["protectT", time + 2], ["protected", true]
];
if (isNil "RIP_SKI_pfh") then {
    RIP_SKI_pfh = [RIP_SKI_fnc_pfh, 0] call CBA_fnc_addPerFrameHandler;
};
