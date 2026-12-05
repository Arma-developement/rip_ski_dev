// RIP Esquies - postInit
if (!hasInterface) exitWith {};

call RIP_SKI_fnc_addActions;

// Tecla para ponerse/sacarse los esquies (cambiala en Configurar > Controles > Addons)
[localize "STR_RIP_SKI_Cat", "RIP_SKI_toggleKey", localize "STR_RIP_SKI_KeyToggle",
    {[ACE_player] call RIP_SKI_fnc_toggle; true}, {}, [0x25, [true, true, false]]] call CBA_fnc_addKeybind;   // Ctrl+Shift+K

// Esquies y bastones de todos los que esquian (cada cliente los dibuja localmente)
RIP_SKI_watched = [];
[RIP_SKI_fnc_visualsLoop, 0.4] call CBA_fnc_addPerFrameHandler;
[RIP_SKI_fnc_visualsFrame, 0] call CBA_fnc_addPerFrameHandler;

// Al volver a una unidad (por ejemplo despues de controlar otra con Zeus): si esquiaba, se vuelven a poner los esquies
["unit", {
    params ["_new"];
    if (_new getVariable ["RIP_SKI_resume", false]) then {
        _new setVariable ["RIP_SKI_resume", nil];
        [{
            params ["_u"];
            if (alive _u && {ACE_player isEqualTo _u} && {!(_u getVariable ["RIP_SKI_on", false])}) then {[_u] call RIP_SKI_fnc_begin};
        }, [_new], 0.5] call CBA_fnc_waitAndExecute;
    };
}] call CBA_fnc_addPlayerEventHandler;
