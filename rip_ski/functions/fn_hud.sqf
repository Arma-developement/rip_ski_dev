/*
 * RIP_SKI_fnc_hud
 * [velocidad m/s, normal del suelo, nieve, en el aire] - cartel de depuracion (opcion "Mostrar velocidad").
 * Sin argumentos lo borra.
 */
if (_this isEqualTo []) exitWith {ctrlDelete (uiNamespace getVariable ["RIP_SKI_hud", controlNull])};
params ["_spd", "_n", "_snow", "_air"];
private _ctrl = uiNamespace getVariable ["RIP_SKI_hud", controlNull];
if (isNull _ctrl) then {
    private _d = findDisplay 46;
    if (isNull _d) exitWith {};
    _ctrl = _d ctrlCreate ["RscStructuredText", -1];
    _ctrl ctrlSetPosition [safeZoneX + safeZoneW - 0.34, safeZoneY + 0.30, 0.32, 0.11];
    _ctrl ctrlSetBackgroundColor [0, 0, 0, 0.45];
    _ctrl ctrlCommit 0;
    uiNamespace setVariable ["RIP_SKI_hud", _ctrl];
};
if (isNull _ctrl) exitWith {};
_ctrl ctrlSetStructuredText parseText format [
    "<t align='center' size='1.6' font='PuristaBold'>%1 km/h</t><br/><t align='center' size='0.85'>pendiente %2 grados | %3%4</t>",
    round (_spd * 3.6), round (acos ((_n select 2) min 1)), ["sin nieve", "nieve"] select _snow, [""," | en el aire"] select _air
];
