/*
 * RIP_SKI_fnc_aiStart
 * [unidad] - (donde la unidad es local) le pone los esquies a una IA: equipo, postura, arma guardada.
 * La IA esquia sola hacia sus waypoints o su lugar en la formacion (RIP_SKI_fnc_aiPfh); si Zeus la toma, esquia el jugador.
 */
params ["_u"];
if (isNull _u || {!alive _u} || {!local _u} || {_u getVariable ["RIP_SKI_on", false]}) exitWith {};
// Color elegido en el editor (0 RIP ... 5 Madera, -1 al azar): se le da ese equipo
private _c = _u getVariable ["RIP_SKI_color", 0];
if (_c < 0 || {_c >= count RIP_SKI_skiItems}) then {_c = floor random count RIP_SKI_skiItems};
private _skiIt = RIP_SKI_skiItems select _c;
private _poleIt = RIP_SKI_poleItems select _c;
// con mochila de esqui: usa los esquies y bastones de la mochila (no agrega items)
private _bag = isText (configFile >> "CfgVehicles" >> backpack _u >> "RIP_SKI_skiTex");
if (!_bag) then {
    if !((_skiIt select 0) in items _u) then {_u addItem (_skiIt select 0)};
    if !((_poleIt select 0) in items _u) then {_u addItem (_poleIt select 0)};
};
// Si la unidad la maneja un jugador, se pone los esquies como siempre
if (hasInterface && {_u isEqualTo player}) exitWith {[_u] call RIP_SKI_fnc_begin};
private _gear = [_skiIt select 1, _poleIt select 1];   // se ve el color elegido
if (_bag) then {
    _gear = [_u] call RIP_SKI_fnc_findGear;
    private _bpc = backpackContainer _u;
    _bpc setObjectTextureGlobal [1, ""];
    _bpc setObjectTextureGlobal [2, ""];
    _u setVariable ["RIP_SKI_bagUsed", true, true];
};
// PRUEBA: modo "vehiculo con esquies" (lo maneja el manejo del juego: esquiva y sigue caminos)
if ((_u getVariable ["RIP_SKI_mode", 0]) == 1) exitWith {[_u, _gear] call RIP_SKI_fnc_sledStart};
_u setVariable ["RIP_SKI_tex", _gear, true];
_u setVariable ["RIP_SKI_poles", (_gear select 1) != "", true];
_u setVariable ["RIP_SKI_push", false, true];
_u setVariable ["RIP_SKI_lift", RIP_SKI_fixedLift max 0, true];
[_u] call RIP_SKI_fnc_gunStow;
_u setVariable ["RIP_SKI_on", true, true];
_u disableAI "ANIM";
[_u, "RIP_SKI_Stance"] remoteExec ["switchMove", 0];
// Piloto de la IA (misma fisica que el jugador)
private _pos = getPosASL _u;
_pos set [2, getTerrainHeightASL _pos];
_u setVariable ["RIP_SKI_aiSt", createHashMapFromArray [
    ["unit", _u], ["heading", getDir _u], ["pos", _pos], ["vel", [0, 0, 0]], ["air", false], ["hopT", time + RIP_SKI_hopDelay],
    ["jumpT", 0], ["animT", time + 1], ["pushT", 0], ["anim", "RIP_SKI_Stance"], ["lift", RIP_SKI_fixedLift max 0], ["liftFixed", true],
    ["protectT", time + 2], ["protected", false], ["lastT", time]
]];
[RIP_SKI_fnc_aiPfh, 0, [_u]] call CBA_fnc_addPerFrameHandler;
