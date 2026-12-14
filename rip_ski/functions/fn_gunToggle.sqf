/*
 * RIP_SKI_fnc_gunToggle
 * [unidad] - esquiando: saca el arma (posicion de tiro: piernas en postura de esqui, el torso gira con el
 * mouse hasta 45 grados a cada lado) o la vuelve a guardar. Sin bastones mientras tanto: solo se desliza.
 */
params ["_u"];
if (!local _u || {!(_u getVariable ["RIP_SKI_on", false])} || {!alive _u}) exitWith {};
private _st = missionNamespace getVariable ["RIP_SKI_st", createHashMap];
if (_u getVariable ["RIP_SKI_gunOut", false]) exitWith {
    [_u, 0] call RIP_SKI_fnc_rest;
    [_u] call RIP_SKI_fnc_gunStow;
    _u setVariable ["RIP_SKI_gunOut", false, true];
    // bajar de la posicion de tiro y borrar el portador: sigue esquiando a pie, donde estaba
    private _car = _u getVariable ["RIP_SKI_car", objNull];
    if ((objectParent _u) isEqualTo _car) then {moveOut _u};
    if (!isNull _car) then {deleteVehicle _car};
    _u setVariable ["RIP_SKI_car", objNull, true];
    _st set ["car", objNull];
    _st set ["anim", "RIP_SKI_Stance"]; _st set ["animT", time + 1];
    [_u, "RIP_SKI_Stance"] remoteExec ["switchMove", 0];
    if (_st getOrDefault ["unit", objNull] isEqualTo _u) then {
        private _p = _st get "pos";
        _u setVelocityTransformation [_p, _p, [0, 0, 0], [0, 0, 0], [sin (_st get "heading"), cos (_st get "heading"), 0], [sin (_st get "heading"), cos (_st get "heading"), 0], [0, 0, 1], [0, 0, 1], 1];
    };
};
private _saved = _u getVariable ["RIP_SKI_gunSaved", []];
if (_saved isEqualTo [] || {primaryWeapon _u != ""}) exitWith {[localize "STR_RIP_SKI_NoGun", 2, _u] call ace_common_fnc_displayTextStructured;};
_saved params ["_w", ["_muzzle", ""], ["_pointer", ""], ["_optic", ""], ["_mag", []], ["_mag2", []], ["_bipod", ""]];
_u addWeapon _w;
{if (_x != "") then {_u addPrimaryWeaponItem _x}} forEach [_muzzle, _pointer, _optic, _bipod];
{if (_x isNotEqualTo [] && {(_x select 0) != ""}) then {_u addWeaponItem [_w, _x, true]}} forEach [_mag, _mag2];
_u selectWeapon _w;
_u setVariable ["RIP_SKI_gunSaved", nil];
_u setVariable ["RIP_SKI_gunOut", true, true];
_st set ["anim", "RIP_SKI_Gun"];
[_u, _st] call RIP_SKI_fnc_carrier;
