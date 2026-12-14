/*
 * RIP_SKI_fnc_aiForce
 * [unidad] - expresion del atributo del editor "Esquies puestos". Corre en el servidor y manda
 * a ponerle los esquies en la maquina donde la unidad es local (servidor, HC o jugador).
 */
params ["_u"];
if (!isServer || {is3DEN}) exitWith {};
_u setVariable ["RIP_SKI_forced", true, true];
[{
    params ["_u"];
    if (!isNull _u && {alive _u}) then {[_u] remoteExec ["RIP_SKI_fnc_aiStart", _u]};
}, [_u], 2] call CBA_fnc_waitAndExecute;
