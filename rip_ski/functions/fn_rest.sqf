/*
 * RIP_SKI_fnc_rest
 * [unidad, modo] - apoyo de tiro con los bastones clavados en X (como un bipode).
 * modo: -1 = alternar (tecla), 0 = soltar, 1 = de pie, 2 = rodilla en tierra.
 * Solo con el arma en las manos, detenido y con bastones. Mientras dura: quieto en el lugar, menos balanceo
 * y menos retroceso. Teclas (XEH_postInit): C apoyarse / soltar, X de pie / rodilla en tierra.
 */
params ["_u", ["_mode", -1]];
if (!local _u || {!(_u getVariable ["RIP_SKI_on", false])}) exitWith {};
private _st = missionNamespace getVariable ["RIP_SKI_st", createHashMap];
private _cur = _u getVariable ["RIP_SKI_rest", 0];
if (_mode < 0) then {
    if (_cur > 0) then {_mode = 0} else {
        if !(_u getVariable ["RIP_SKI_gunOut", false]) exitWith {_mode = -2; [localize "STR_RIP_SKI_RestNoGun", 2, _u] call ace_common_fnc_displayTextStructured};
        if !(_u getVariable ["RIP_SKI_poles", false]) exitWith {_mode = -2; [localize "STR_RIP_SKI_RestNoPoles", 2, _u] call ace_common_fnc_displayTextStructured};
        if ((vectorMagnitude (_st getOrDefault ["vel", [0, 0, 0]])) > 1.5 || {_st getOrDefault ["air", false]}) exitWith {
            _mode = -2; [localize "STR_RIP_SKI_RestMoving", 2, _u] call ace_common_fnc_displayTextStructured;
        };
        _mode = 1;
    };
};
if (_mode < 0 || {_mode == _cur}) exitWith {};
_u setVariable ["RIP_SKI_rest", _mode, true];
_st set ["vel", [0, 0, 0]];
// postura: suelto = la de tiro sin mira; de pie apoyado = la misma con mira; rodilla en tierra = la del juego
private _anim = ["RIP_SKI_Gun", "RIP_SKI_GunRest", "RIP_SKI_GunKneel"] select _mode;
_st set ["anim", _anim];
[_u, _anim] remoteExec ["switchMove", 0];
// menos retroceso apoyado (el balanceo lo baja el factor que se agrega a ACE en XEH_postInit)
_u setUnitRecoilCoefficient ([1, 0.6] select (_mode > 0));
