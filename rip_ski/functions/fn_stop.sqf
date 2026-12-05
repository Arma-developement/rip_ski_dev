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
switch (_mode) do {
    case 0: {[_u, "AmovPercMstpSnonWnonDnon"] remoteExec ["switchMove", 0]};
    case 1: {[_u, "AmovPpneMstpSnonWnonDnon"] remoteExec ["switchMove", 0]};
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
if (local _u) then {[_u] call RIP_SKI_fnc_gunRestore};
if (local _u) then {[] call RIP_SKI_fnc_hud};
