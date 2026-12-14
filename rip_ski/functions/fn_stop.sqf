/*
 * RIP_SKI_fnc_stop
 * [unidad, modo] modo 0 = se los saca parado, 1 = caida (queda en el piso), 2 = sin animacion (muerto/inconsciente)
 */
params ["_u", ["_mode", 0]];
if !(_u getVariable ["RIP_SKI_on", false]) exitWith {};
_u setVariable ["RIP_SKI_on", false, true];
// Si se sacan mientras se controla otra unidad (Zeus), se vuelven a poner al regresar a esta
if (alive _u && {local _u} && {hasInterface} && {!(ACE_player isEqualTo _u)}) then {
    _u setVariable ["RIP_SKI_resume", true];
};
// Diagnostico (opcion "Mostrar velocidad"): quien saco los esquies
if (RIP_SKI_debug && {hasInterface}) then {
    private _why = format ["RIP Esquies: se sacaron (modo %1) vivo=%2 incons=%3 vehiculo=%4 enganchado=%5 controlando=%6",
        _mode, alive _u, _u getVariable ["ACE_isUnconscious", false], !isNull objectParent _u, !isNull attachedTo _u, ACE_player isEqualTo _u];
    systemChat _why;
    diag_log _why;
};
_u setVariable ["RIP_SKI_push", false, true];
// con el arma en las manos: se queda con ella (no hay nada guardado que devolver)
private _gunOut = _u getVariable ["RIP_SKI_gunOut", false];
_u setVariable ["RIP_SKI_gunOut", false, true];
if ((_u getVariable ["RIP_SKI_rest", 0]) > 0) then {_u setVariable ["RIP_SKI_rest", 0, true]; if (local _u) then {_u setUnitRecoilCoefficient 1}};
// soltar y borrar el portador invisible
private _car = _u getVariable ["RIP_SKI_car", objNull];
if (!isNull _car) then {
    if ((attachedTo _u) isEqualTo _car) then {detach _u};
    if ((objectParent _u) isEqualTo _car) then {moveOut _u};   // estaba en la posicion de tiro (arma en las manos)
    deleteVehicle _car;
    _u setVariable ["RIP_SKI_car", objNull, true];
};
switch (_mode) do {
    case 0: {[_u, ["AmovPercMstpSnonWnonDnon", "AmovPercMstpSrasWrflDnon"] select _gunOut] remoteExec ["switchMove", 0]};
    case 1: {[_u, ["AmovPpneMstpSnonWnonDnon", "AmovPpneMstpSrasWrflDnon"] select _gunOut] remoteExec ["switchMove", 0]};
    default {};
};
if (alive _u && {_mode < 2}) then {
    private _p = getPosASL _u;
    _p set [2, getTerrainHeightASL _p];
    _u setPosASL _p;
    _u setVelocity [0, 0, 0];
};
// Devolver el dano un momento despues de bajar al suelo (que el cambio de altura no lastime)
if (local _u) then {[{[_this, true] call RIP_SKI_fnc_setDamage}, _u, 1] call CBA_fnc_waitAndExecute};
[_u] call RIP_SKI_fnc_removeProps;
if (local _u && {!isPlayer _u}) then {_u enableAI "ANIM"};
// Mochila de esqui: los esquies y bastones vuelven a verse en la mochila
if (local _u && {_u getVariable ["RIP_SKI_bagUsed", false]}) then {
    _u setVariable ["RIP_SKI_bagUsed", nil, true];
    private _bpc = backpackContainer _u;
    private _tex = getArray (configFile >> "CfgVehicles" >> backpack _u >> "hiddenSelectionsTextures");
    if (!isNull _bpc && {count _tex > 2}) then {
        _bpc setObjectTextureGlobal [1, _tex select 1];
        _bpc setObjectTextureGlobal [2, _tex select 2];
    };
};
if (local _u) then {[_u] call RIP_SKI_fnc_gunRestore};
if (local _u) then {[] call RIP_SKI_fnc_hud};
