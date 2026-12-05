/*
 * RIP_SKI_fnc_addProps
 * [unidad] - crea (localmente, en esta maquina) los esquies en los pies y los bastones en las manos.
 * RIP_SKI_watched: [[unidad, [esquiIzq, esquiDer, bastonIzq, bastonDer], agachado, proximoSonido], ...]
 */
params ["_u"];
if (isNull _u || {RIP_SKI_watched findIf {(_x select 0) isEqualTo _u} >= 0}) exitWith {};
private _sL = "RIP_SKI_SkiProp" createVehicleLocal [0, 0, 0];
private _sR = "RIP_SKI_SkiProp" createVehicleLocal [0, 0, 0];
[_u, _sL, _sR, false] call RIP_SKI_fnc_attachSkis;
(_u getVariable ["RIP_SKI_tex", ["", ""]]) params [["_texS", ""], ["_texP", ""]];
if (_texS != "") then {_sL setObjectTexture [0, _texS]; _sR setObjectTexture [0, _texS]};
private _props = [_sL, _sR, objNull, objNull, objNull, objNull];
if (_u getVariable ["RIP_SKI_poles", false]) then {
    private _pL = "RIP_SKI_PoleProp" createVehicleLocal [0, 0, 0];
    private _pR = "RIP_SKI_PoleProp" createVehicleLocal [0, 0, 0];
    // anclas invisibles pegadas a los huesos de las manos (giran con la mano)
    private _aL = "RIP_SKI_Anchor" createVehicleLocal [0, 0, 0];
    private _aR = "RIP_SKI_Anchor" createVehicleLocal [0, 0, 0];
    _aL attachTo [_u, [0, 0, 0], RIP_SKI_boneHandL, true];
    _aR attachTo [_u, [0, 0, 0], RIP_SKI_boneHandR, true];
    if (_texP != "") then {_pL setObjectTexture [0, _texP]; _pR setObjectTexture [0, _texP]};
    _props set [2, _pL];
    _props set [3, _pR];
    _props set [4, _aL];
    _props set [5, _aR];
    [_u, _pL, _pR, _aL, _aR] call RIP_SKI_fnc_attachPoles;
};
RIP_SKI_watched pushBack [_u, _props, false, time + random 1];
