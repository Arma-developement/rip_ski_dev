// RIP Esquies - postInit
if (!hasInterface) exitWith {};

call RIP_SKI_fnc_addActions;

// Modulo de Zeus (si esta Zeus Enhanced): carpeta "RIP - Modules"
if (isClass (configFile >> "CfgPatches" >> "zen_custom_modules")) then {
    ["RIP - Modules", localize "STR_RIP_SKI_ZeusModule", RIP_SKI_fnc_zeusModule, "\rip_ski\ui\rip_ski_set_ca.paa"] call zen_custom_modules_fnc_register;
};

// Tecla para ponerse/sacarse los esquies (cambiala en Configurar > Controles > Addons)
[localize "STR_RIP_SKI_Cat", "RIP_SKI_toggleKey", localize "STR_RIP_SKI_KeyToggle",
    {[ACE_player] call RIP_SKI_fnc_toggle; true}, {}, [0x25, [true, true, false]]] call CBA_fnc_addKeybind;   // Ctrl+Shift+K
// Tecla para sacar/guardar el arma mientras se esquia (disparar desde la cadera)
[localize "STR_RIP_SKI_Cat", "RIP_SKI_gunKey", localize "STR_RIP_SKI_KeyGun",
    {if (ACE_player getVariable ["RIP_SKI_on", false]) then {[ACE_player] call RIP_SKI_fnc_gunToggle; true} else {false}},
    {}, [0x22, [true, true, false]]] call CBA_fnc_addKeybind;   // Ctrl+Shift+G
[localize "STR_RIP_SKI_Cat", "RIP_SKI_restKey", localize "STR_RIP_SKI_KeyRest",
    {if (ACE_player getVariable ["RIP_SKI_on", false]) then {[ACE_player] call RIP_SKI_fnc_rest; true} else {false}},
    {}, [0x2E, [false, false, false]]] call CBA_fnc_addKeybind;   // C
// apoyado en los bastones: alterna entre de pie y rodilla en tierra (si no esta apoyado, X hace lo de siempre)
[localize "STR_RIP_SKI_Cat", "RIP_SKI_kneelKey", localize "STR_RIP_SKI_KeyKneel",
    {
        private _r = ACE_player getVariable ["RIP_SKI_rest", 0];
        if (_r > 0) then {[ACE_player, [2, 1] select (_r == 2)] call RIP_SKI_fnc_rest; true} else {false}
    },
    {}, [0x2D, [false, false, false]]] call CBA_fnc_addKeybind;   // X

// Esquies y bastones de todos los que esquian (cada cliente los dibuja localmente)
RIP_SKI_watched = [];
[RIP_SKI_fnc_visualsLoop, 0.4] call CBA_fnc_addPerFrameHandler;
[RIP_SKI_fnc_visualsFrame, 0] call CBA_fnc_addPerFrameHandler;

// Al volver a una unidad (por ejemplo despues de controlar otra con Zeus): si esquiaba, se vuelven a poner los esquies
["unit", {
    params ["_new"];
    // Unidad que ya tiene esquies puestos (IA forzada desde el editor, tomada con Zeus): esquiar con ella
    if (_new getVariable ["RIP_SKI_on", false] && {local _new} && {alive _new}
        && {isNil "RIP_SKI_st" || {!((RIP_SKI_st get "unit") isEqualTo _new)} || {isNil "RIP_SKI_pfh"}}) then {
        [_new] call RIP_SKI_fnc_physicsInit;
    };
    if (_new getVariable ["RIP_SKI_resume", false]) then {
        _new setVariable ["RIP_SKI_resume", nil];
        [{
            params ["_u"];
            if (alive _u && {ACE_player isEqualTo _u} && {!(_u getVariable ["RIP_SKI_on", false])}) then {[_u] call RIP_SKI_fnc_begin};
        }, [_new], 0.5] call CBA_fnc_waitAndExecute;
    };
}] call CBA_fnc_addPlayerEventHandler;

// Servidor: borra portadores invisibles que quedaron sin esquiador (desconexion, unidad borrada...)
if (isServer) then {
    [{
        {
            // se le da un margen desde que el servidor lo ve por primera vez
            private _seen = _x getVariable "RIP_SKI_seen";
            if (isNil "_seen") then {_x setVariable ["RIP_SKI_seen", time]} else {
                private _u = _x getVariable ["RIP_SKI_unit", objNull];
                if (time > _seen + 15 && {isNull _u || {!((objectParent _u) isEqualTo _x)}}) then {deleteVehicle _x};
            };
        } forEach (entities "RIP_SKI_Carrier");
    }, 10] call CBA_fnc_addPerFrameHandler;
};

// Balanceo del arma esquiando (se suma a los factores de ACE): apoyado en los bastones mucho menos;
// disparando en movimiento un cabeceo leve que crece con la velocidad
["multiplier", {
    private _u = ACE_player;
    switch (_u getVariable ["RIP_SKI_rest", 0]) do {
        case 1: {0.35};
        case 2: {0.2};
        default {
            if (_u getVariable ["RIP_SKI_gunOut", false]) then {
                1 + (((vectorMagnitude velocity (vehicle _u)) / RIP_SKI_swaySpeed) min 1) * RIP_SKI_swayMove
            } else {1}
        };
    }
}, "rip_ski_rest"] call ace_common_fnc_addSwayFactor;
