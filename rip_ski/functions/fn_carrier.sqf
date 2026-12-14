/*
 * RIP_SKI_fnc_carrier
 * [unidad, estado] - (donde se maneja la unidad) con el arma en las manos: sube la unidad a la posicion de tiro
 * del portador invisible (RIP_SKI_Carrier). El portador lo mueve la fisica (fn_place) 2 m arriba del esquiador;
 * la unidad queda donde estaba, con las piernas en postura de esqui, y apunta girando el torso.
 * Si el portador es de otra maquina (Zeus tomo la unidad), pide que pase a esta.
 */
params ["_u", "_st"];
private _car = _u getVariable ["RIP_SKI_car", objNull];
private _h = _st getOrDefault ["heading", getDir _u];
private _pos = _st getOrDefault ["pos", getPosASL _u];
if (isNull _car) then {
    _car = createVehicle ["RIP_SKI_Carrier", [0, 0, 1000 + random 500], [], 0, "CAN_COLLIDE"];
    _car allowDamage false;
    _car lock 2;
    _car setVariable ["RIP_SKI_unit", _u, true];
    _u setVariable ["RIP_SKI_car", _car, true];
} else {
    if (!local _car) then {[_car, clientOwner] remoteExec ["setOwner", 2]};
};
_car setVectorDirAndUp [[sin _h, cos _h, 0], [0, 0, 1]];
_car setPosWorld (_pos vectorAdd [0, 0, RIP_SKI_carUp + RIP_SKI_ffvAdj]);
_car setVelocity (_st getOrDefault ["vel", [0, 0, 0]]);
_st set ["car", _car];
if !((objectParent _u) isEqualTo _car) then {
    if (!isNull attachedTo _u) then {detach _u};
    _u moveInTurret [_car, [0]];
};
_car
