/*
 * RIP_SKI_fnc_zeusModule
 * Modulo de Zeus "Esquies (poner / sacar)" en la carpeta "RIP - Modules" (Zeus Enhanced).
 * Sobre una unidad: si tiene esquies se los saca; si no, pregunta color (y si va a todo el grupo) y se los pone.
 */
params ["", ["_unit", objNull]];
// puesto sobre el portador invisible de un esquiador: se toma al esquiador
if (!isNull _unit && {_unit isKindOf "RIP_SKI_Carrier"}) then {_unit = _unit getVariable ["RIP_SKI_unit", objNull]};
// puesto sobre el "vehiculo con esquies" (prueba): se toma a su conductor
if (!isNull _unit && {_unit isKindOf "RIP_SKI_Sled"}) then {_unit = driver _unit};
if (!isNull _unit && {!(_unit isKindOf "CAManBase")} && {(objectParent _unit) isKindOf "RIP_SKI_Sled"}) then {_unit = driver objectParent _unit};
if (isNull _unit || {!(_unit isKindOf "CAManBase")}) exitWith {
    [localize "STR_RIP_SKI_ZeusNoUnit"] call zen_common_fnc_showMessage;
};
// en el "vehiculo con esquies" (prueba): bajarla
private _sled = _unit getVariable ["RIP_SKI_sled", objNull];
if ((!isNull _sled && {vehicle _unit isEqualTo _sled}) || {(objectParent _unit) isKindOf "RIP_SKI_Sled"}) exitWith {
    {
        if ((objectParent _x) isKindOf "RIP_SKI_Sled") then {[_x] remoteExec ["RIP_SKI_fnc_sledStop", _x]};
    } forEach [_unit];
    [localize "STR_RIP_SKI_ZeusOff"] call zen_common_fnc_showMessage;
};
if (_unit getVariable ["RIP_SKI_on", false]) exitWith {
    {
        if (_x getVariable ["RIP_SKI_on", false]) then {[_x, 0] remoteExec ["RIP_SKI_fnc_stop", _x]};
    } forEach [_unit];
    [localize "STR_RIP_SKI_ZeusOff"] call zen_common_fnc_showMessage;
};
[
    localize "STR_RIP_SKI_ZeusTitle",
    [
        ["COMBO", localize "STR_RIP_SKI_AttrColor", [[0, 1, 2, 3, 4, 5, -1], [
            localize "STR_RIP_SKI_ColRip", localize "STR_RIP_SKI_ColBlack", localize "STR_RIP_SKI_ColWhite",
            localize "STR_RIP_SKI_ColM81", localize "STR_RIP_SKI_ColSnow", localize "STR_RIP_SKI_ColWood",
            localize "STR_RIP_SKI_ColRandom"], 0]],
        ["COMBO", localize "STR_RIP_SKI_AttrMode", [[0, 1], [localize "STR_RIP_SKI_ModeSkier", localize "STR_RIP_SKI_ModeSled"], 0]],
        ["CHECKBOX", localize "STR_RIP_SKI_ZeusGroup", false]
    ],
    {
        params ["_values", "_unit"];
        _values params ["_color", "_mode", "_group"];
        private _list = [[_unit], (units group _unit) select {alive _x && {isNull objectParent _x}}] select _group;
        {
            if !(_x getVariable ["RIP_SKI_on", false]) then {
                _x setVariable ["RIP_SKI_color", _color, true];
                _x setVariable ["RIP_SKI_mode", _mode, true];
                _x setVariable ["RIP_SKI_forced", true, true];
                [_x] remoteExec ["RIP_SKI_fnc_aiStart", _x];
            };
        } forEach _list;
        [localize "STR_RIP_SKI_ZeusOn"] call zen_common_fnc_showMessage;
    },
    {},
    _unit
] call zen_dialog_fnc_create;
