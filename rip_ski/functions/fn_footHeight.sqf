/*
 * RIP_SKI_fnc_footHeight
 * [unidad] -> altura (m) del punto del pie izquierdo sobre la posicion de la unidad, con la animacion actual.
 * Usa el primer punto que exista en el modelo (RIP_SKI_footPoints) y lo recuerda en RIP_SKI_footPoint.
 */
params ["_u"];
private _feetZ = (_u worldToModel (ASLToAGL (getPosASL _u))) select 2;
if (!isNil "RIP_SKI_footPoint") exitWith {
    private _f = _u selectionPosition (RIP_SKI_footPoint select 0);
    if (_f isEqualTo [0, 0, 0]) then {nil} else {(_f select 2) - _feetZ}
};
private _res = nil;
{
    _x params ["_l", "_r"];
    private _f = _u selectionPosition _l;
    if !(_f isEqualTo [0, 0, 0]) exitWith {
        RIP_SKI_footPoint = [_l, _r];
        _res = (_f select 2) - _feetZ;
    };
} forEach RIP_SKI_footPoints;
_res
