/*
 * RIP_SKI_fnc_findGear
 * [unidad] -> [texturaEsquies o "", texturaBastones o ""] segun lo que lleve en el inventario.
 */
params ["_u"];
private _all = items _u;
private _find = {
    params ["_list"];
    private _i = _list findIf {(_x select 0) in _all};
    if (_i < 0) then {""} else {(_list select _i) select 1}
};
[[RIP_SKI_skiItems] call _find, [RIP_SKI_poleItems] call _find]
