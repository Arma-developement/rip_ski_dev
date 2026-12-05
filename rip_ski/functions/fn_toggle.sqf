/*
 * RIP_SKI_fnc_toggle - tecla: ponerse o sacarse los esquies
 */
params ["_u"];
if (_u getVariable ["RIP_SKI_on", false]) then {
    [_u] call RIP_SKI_fnc_stop;
} else {
    if ([_u] call RIP_SKI_fnc_canStart) then {[_u] call RIP_SKI_fnc_start};
};
