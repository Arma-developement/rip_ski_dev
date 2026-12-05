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

// MP TEST: readout over every skier within 150 m (RIP_SKI_netDebug = true). Compare what the
// skier's own machine shows with what a watcher's machine shows for the same skier:
//   ATL   height of the unit's position above the terrain under it (m)
//   lift  the lift the skier's machine applies (RIP_SKI_lift, public)
//   spd   speed (km/h) and vertical speed (m/s) this machine has for the unit
addMissionEventHandler ["Draw3D", {
    if (!RIP_SKI_netDebug) exitWith {};
    private _cam = positionCameraToWorld [0, 0, 0];
    {
        if ((_x getVariable ["RIP_SKI_on", false]) && {(_x distance _cam) < 150}) then {
            private _p = getPosASLVisual _x;
            private _v = velocity _x;
            drawIcon3D ["", [1, 1, 0, 1], (ASLToAGL _p) vectorAdd [0, 0, 2.2], 0, 0, 0,
                format ["%1  %2  ATL %3  lift %4  spd %5 vz %6  %7",
                    name _x, ["remote", "LOCAL"] select (local _x),
                    ((_p select 2) - getTerrainHeightASL _p) toFixed 2,
                    (_x getVariable ["RIP_SKI_lift", 0]) toFixed 2,
                    round (3.6 * vectorMagnitude _v), (_v select 2) toFixed 1,
                    animationState _x],
                0, 0.03, "PuristaMedium", "center", true];
        };
    } forEach allUnits;
}];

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
