/*
 * RIP_SKI_fnc_begin
 * Entra en modo esqui: postura, variables publicas (los demas ven esquies y bastones) y fisica local.
 */
params ["_u"];
if (!alive _u || {!isNull objectParent _u} || {_u getVariable ["RIP_SKI_on", false]}) exitWith {};
private _gear = [_u] call RIP_SKI_fnc_findGear;
private _poles = (_gear select 1) != "";
_u setVariable ["RIP_SKI_tex", _gear, true];   // colores: los demas ven los mismos esquies/bastones
// Altura normal del pie (parado), antes de cambiar la animacion
if (stance _u == "STAND") then {
    private _h = [_u] call RIP_SKI_fnc_footHeight;
    if (!isNil "_h" && {_h > 0 && _h < 0.4}) then {RIP_SKI_ankleH = _h};
};
_u setVariable ["RIP_SKI_poles", _poles, true];
_u setVariable ["RIP_SKI_push", false, true];
// MP FIX: a fixed lift (RIP_SKI_fixedLift) when set, instead of measuring it
private _fixed = RIP_SKI_fixedLift >= 0;
private _lift0 = [missionNamespace getVariable ["RIP_SKI_liftCache", 0], RIP_SKI_fixedLift] select _fixed;
_u setVariable ["RIP_SKI_lift", _lift0, true];
[_u] call RIP_SKI_fnc_gunStow;   // el arma va cruzada en el pecho
_u setVariable ["RIP_SKI_on", true, true];
[_u, false] call RIP_SKI_fnc_setDamage;   // sin dano mientras se acomoda la altura
[_u, "RIP_SKI_Stance"] remoteExec ["switchMove", 0];

private _pos = getPosASL _u;
_pos set [2, getTerrainHeightASL _pos];
RIP_SKI_st = createHashMapFromArray [
    ["unit", _u], ["heading", getDir _u], ["pos", _pos], ["vel", (velocity _u) vectorMultiply 0.5], ["air", false],
    ["jumpT", 0], ["animT", time + 1], ["pushT", 0], ["anim", "RIP_SKI_Stance"], ["lift", _lift0], ["liftT", time + 0.3], ["liftStart", time + 0.3], ["liftFixed", _fixed || {!isNil "RIP_SKI_liftCache"}], ["protectT", time + 2], ["protected", true]
];
if (isNil "RIP_SKI_pfh") then {
    RIP_SKI_pfh = [RIP_SKI_fnc_pfh, 0] call CBA_fnc_addPerFrameHandler;
};
[_u] call RIP_SKI_fnc_addProps;
[localize (["STR_RIP_SKI_HelpNoPoles", "STR_RIP_SKI_Help"] select _poles), 6, _u, 16] call ace_common_fnc_displayTextStructured;
