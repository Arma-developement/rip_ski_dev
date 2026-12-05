/*
 * RIP_SKI_fnc_start
 * Guarda el arma y se pone los esquies (cuando el arma ya esta en la espalda).
 */
params ["_u"];
if !([_u] call RIP_SKI_fnc_canStart) exitWith {};
if !([getPosASL _u] call RIP_SKI_fnc_isSnow) exitWith {
    [localize "STR_RIP_SKI_NoSnow", 2, _u] call ace_common_fnc_displayTextStructured;
};
if (currentWeapon _u != "") then {_u action ["SwitchWeapon", _u, _u, 299]};
[
    {currentWeapon _this == "" && {!(_this getVariable ["ace_common_isActive", false])}},
    {[_this] call RIP_SKI_fnc_begin},
    _u, 3,
    {[_this] call RIP_SKI_fnc_begin}
] call CBA_fnc_waitUntilAndExecute;
