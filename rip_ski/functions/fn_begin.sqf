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
// Mochila de esqui: los esquies y bastones "salen" de la mochila (se ocultan en ella mientras se esquia)
private _bpc = backpackContainer _u;
if (!isNull _bpc && {isText (configFile >> "CfgVehicles" >> backpack _u >> "RIP_SKI_skiTex")}) then {
    _bpc setObjectTextureGlobal [1, ""];
    _bpc setObjectTextureGlobal [2, ""];
    _u setVariable ["RIP_SKI_bagUsed", true, true];
};
_u setVariable ["RIP_SKI_push", false, true];
_u setVariable ["RIP_SKI_gunOut", false, true];
_u setVariable ["RIP_SKI_rest", 0, true];
_u setVariable ["RIP_SKI_lift", [RIP_SKI_fixedLift, missionNamespace getVariable ["RIP_SKI_liftCache", 0]] select (RIP_SKI_fixedLift < 0), true];
[_u] call RIP_SKI_fnc_gunStow;   // el arma va cruzada en el pecho
_u setVariable ["RIP_SKI_on", true, true];
[_u, false] call RIP_SKI_fnc_setDamage;   // sin dano mientras se acomoda la altura
[_u, "RIP_SKI_Stance"] remoteExec ["switchMove", 0];

// Diagnostico (opcion "Mostrar velocidad"): de donde viene el dano de ACE mientras se esquia (solo mira, no cambia nada)
if (isNil "RIP_SKI_dmgEH") then {
    RIP_SKI_dmgEH = ["ace_medical_woundReceived", {
        params ["_unit", "_damages", "_src", "_ammo"];
        if (RIP_SKI_debug && {local _unit} && {_unit getVariable ["RIP_SKI_on", false]}) then {
            private _t = format ["RIP Esquies dano: %1 fuente %2 municion '%3' vel %4 km/h alto %5 m aire %6",
                _damages apply {[_x select 1, (round ((_x select 0) * 100)) / 100]}, _src, _ammo, round (speed _unit),
                (round (((getPosATL _unit) select 2) * 100)) / 100, !isNil "RIP_SKI_st" && {RIP_SKI_st getOrDefault ["air", false]}];
            diag_log _t;
            systemChat _t;
        };
    }] call CBA_fnc_addEventHandler;
};
[_u] call RIP_SKI_fnc_physicsInit;
[_u] call RIP_SKI_fnc_addProps;
[localize (["STR_RIP_SKI_HelpNoPoles", "STR_RIP_SKI_Help"] select _poles), 6, _u, 16] call ace_common_fnc_displayTextStructured;
