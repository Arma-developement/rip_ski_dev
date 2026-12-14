/*
 * RIP_SKI_fnc_place
 * [unidad, estado, posASL, rumbo, velocidad, velocidadUnidad]
 * Ubica al esquiador. Con portador (arma en las manos, va en su posicion de tiro): mueve el portador y le da la velocidad
 * real, que es lo que usan los demas clientes para dibujarlo fluido. Sin portador: mueve la unidad.
 */
params ["_u", "_st", "_pos", "_h", "_vel", "_velU"];
private _car = _st getOrDefault ["car", objNull];
// Con el arma en las manos la unidad va en la posicion de tiro del portador: se mueve el portador
if (isNull _car || {!((objectParent _u) isEqualTo _car)}) exitWith {
    // Multijugador: posicion, direccion y velocidad REAL en UNA sola actualizacion; con esa velocidad
    // los demas clientes predicen el movimiento entre envio y envio (fluido, sin teletransporte)
    private _d = [sin _h, cos _h, 0];
    _u setVelocityTransformation [_pos, _pos, _velU, _velU, _d, _d, [0, 0, 1], [0, 0, 1], 1];
    // Saltos en multijugador: a veces no llegaba ninguna actualizacion en el aire (los demas no lo veian saltar).
    // Se fuerza un envio SOLO al despegar y al aterrizar (forzarlo seguido en el aire se veia trabado); en el
    // medio los demas lo mueven con la velocidad que se manda.
    if (isMultiplayer) then {
        private _air = _st getOrDefault ["air", false];
        if (_air isNotEqualTo (_st getOrDefault ["airNet", false])) then {
            _st set ["airNet", _air];
            _u setPosASL _pos;
            _u setVelocity _velU;
        };
    };
};
if (!local _car && {time > (_st getOrDefault ["ownT", 0])}) then {
    _st set ["ownT", time + 1];
    [_car, clientOwner] remoteExec ["setOwner", 2];
};
private _k = RIP_SKI_carUp + RIP_SKI_ffvAdj;   // el proxy de la posicion de tiro esta RIP_SKI_carUp m abajo del portador
// MP FIX: like the skier on foot, the carrier gets position, direction and REAL velocity in ONE update, so
// other clients predict it between network updates (setDir/setPosWorld/setVelocity apart made it stutter).
// setVelocityTransformation takes getPosASL positions; the carrier always stands upright, so the gap
// between its getPosWorld (model centre, what _k is measured to) and getPosASL is a fixed offset.
private _off = (getPosWorld _car) vectorDiff (getPosASL _car);
private _p = (_pos vectorAdd [0, 0, _k]) vectorDiff _off;
private _d = [sin _h, cos _h, 0];
_car setVelocityTransformation [_p, _p, _vel, _vel, _d, _d, [0, 0, 1], [0, 0, 1], 1];
