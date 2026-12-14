/*
 * RIP_SKI_fnc_findGear
 * [unidad] -> [texturaEsquies o "", texturaBastones o ""] segun la mochila de esqui o lo que lleve en el inventario.
 */
params ["_u"];
// Mochila de esqui: los esquies y bastones salen de la mochila (con sus colores), sin items en el inventario
private _bp = backpack _u;
if (_bp != "" && {isText (configFile >> "CfgVehicles" >> _bp >> "RIP_SKI_skiTex")}) exitWith {
    [getText (configFile >> "CfgVehicles" >> _bp >> "RIP_SKI_skiTex"), getText (configFile >> "CfgVehicles" >> _bp >> "RIP_SKI_poleTex")]
};
private _all = items _u;
private _find = {
    params ["_list"];
    private _i = _list findIf {(_x select 0) in _all};
    if (_i < 0) then {""} else {(_list select _i) select 1}
};
[[RIP_SKI_skiItems] call _find, [RIP_SKI_poleItems] call _find]
