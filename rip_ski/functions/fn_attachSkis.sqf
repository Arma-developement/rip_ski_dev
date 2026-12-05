/*
 * RIP_SKI_fnc_attachSkis
 * [unidad, esquiIzq, esquiDer, agachado] - cada esqui debajo de su pie (adelante/costado segun el pie animado)
 * a una altura FIJA respecto del cuerpo: la que corresponde a la nieve cuando el esquiador esta apoyado.
 * Como va pegado al cuerpo, al saltar los esquies suben y bajan con los pies.
 */
params ["_u", "_sL", "_sR", "_tuck"];
private _pts = missionNamespace getVariable ["RIP_SKI_footPoint", [RIP_SKI_boneFootL, RIP_SKI_boneFootR]];
private _fwd = [RIP_SKI_skiFwdStance, RIP_SKI_skiFwdTuck] select _tuck;
// pies del modelo (posicion de la unidad) menos lo que el script la levanta sobre la nieve
private _feetZ = (_u worldToModelVisual (ASLToAGL (getPosASLVisual _u))) select 2;
private _height = [_u] call RIP_SKI_fnc_rideHeight;
private _z = _feetZ - _height + RIP_SKI_skiThick + RIP_SKI_skiLift;   // origen del esqui = placa; la base queda en la nieve
{
    _x params ["_obj", "_pt"];
    private _f = _u selectionPosition _pt;
    private _off = [_f select 0, (_f select 1) + _fwd, _z];
    if (RIP_SKI_propMode in [1, true]) then {
        // MP FIX: placed every frame where the body is DRAWN. Attached objects follow a remote
        // unit's network position instead, so they drift ahead of and behind the body.
        if (!isNull attachedTo _obj) then {detach _obj};
        _obj setPosWorld (_u modelToWorldVisualWorld _off);
    } else {
        _obj attachTo [_u, _off];
    };
} forEach [[_sL, _pts select 0], [_sR, _pts select 1]];
