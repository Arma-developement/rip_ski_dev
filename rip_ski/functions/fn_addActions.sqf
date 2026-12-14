/*
 * RIP_SKI_fnc_addActions
 * Autointeraccion ACE: Equipo > Esquies > Ponerse / Sacarse los esquies.
 */
private _icon = "\rip_ski\ui\rip_ski_set_ca.paa";

private _menu = ["RIP_SKI_menu", localize "STR_RIP_SKI_Menu", _icon, {},
    {
        params ["", "_player"];
        _player getVariable ["RIP_SKI_on", false] || {(([_player] call RIP_SKI_fnc_findGear) select 0) != ""}
    }
] call ace_interact_menu_fnc_createAction;

private _on = ["RIP_SKI_on", localize "STR_RIP_SKI_PutOn", _icon,
    {params ["", "_player"]; [_player] call RIP_SKI_fnc_start},
    {params ["", "_player"]; [_player] call RIP_SKI_fnc_canStart}
] call ace_interact_menu_fnc_createAction;

private _off = ["RIP_SKI_off", localize "STR_RIP_SKI_TakeOff", _icon,
    {params ["", "_player"]; [_player] call RIP_SKI_fnc_stop},
    {params ["", "_player"]; _player getVariable ["RIP_SKI_on", false]}
] call ace_interact_menu_fnc_createAction;

private _gunOn = ["RIP_SKI_gunOn", localize "STR_RIP_SKI_GunDraw", "",
    {params ["", "_player"]; [_player] call RIP_SKI_fnc_gunToggle},
    {params ["", "_player"]; _player getVariable ["RIP_SKI_on", false] && {!(_player getVariable ["RIP_SKI_gunOut", false])} && {(_player getVariable ["RIP_SKI_gunSaved", []]) isNotEqualTo []}}
] call ace_interact_menu_fnc_createAction;
private _gunOff = ["RIP_SKI_gunOff", localize "STR_RIP_SKI_GunHolster", "",
    {params ["", "_player"]; [_player] call RIP_SKI_fnc_gunToggle},
    {params ["", "_player"]; _player getVariable ["RIP_SKI_on", false] && {_player getVariable ["RIP_SKI_gunOut", false]}}
] call ace_interact_menu_fnc_createAction;

["CAManBase", 1, ["ACE_SelfActions", "ACE_Equipment"], _menu, true] call ace_interact_menu_fnc_addActionToClass;
["CAManBase", 1, ["ACE_SelfActions", "ACE_Equipment", "RIP_SKI_menu"], _gunOn, true] call ace_interact_menu_fnc_addActionToClass;
["CAManBase", 1, ["ACE_SelfActions", "ACE_Equipment", "RIP_SKI_menu"], _gunOff, true] call ace_interact_menu_fnc_addActionToClass;
["CAManBase", 1, ["ACE_SelfActions", "ACE_Equipment", "RIP_SKI_menu"], _on, true] call ace_interact_menu_fnc_addActionToClass;
["CAManBase", 1, ["ACE_SelfActions", "ACE_Equipment", "RIP_SKI_menu"], _off, true] call ace_interact_menu_fnc_addActionToClass;
// Con el arma en las manos el esquiador va en la posicion de tiro del portador invisible: dentro de un
// vehiculo la autointeraccion de ACE muestra las acciones del vehiculo, asi que van tambien ahi
["RIP_SKI_Carrier", 1, ["ACE_SelfActions"], _gunOff, true] call ace_interact_menu_fnc_addActionToClass;
["RIP_SKI_Carrier", 1, ["ACE_SelfActions"], _off, true] call ace_interact_menu_fnc_addActionToClass;
