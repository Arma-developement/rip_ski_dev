/*
 * RIP_SKI_fnc_visualsLoop (cada 0.4 s, en todos los clientes)
 * Crea/borra esquies y bastones de quienes esquian cerca, y reproduce el sonido de deslizamiento.
 */
private _cam = positionCameraToWorld [0, 0, 0];
// Medir una vez la altura normal del pie (jugador parado, a pie, quieto)
if (isNil "RIP_SKI_ankleH" && {alive player} && {isNull objectParent player} && {stance player == "STAND"} && {speed player < 0.5} && {!(player getVariable ["RIP_SKI_on", false])}) then {
    private _h = [player] call RIP_SKI_fnc_footHeight;
    if (!isNil "_h" && {_h > 0 && _h < 0.4}) then {RIP_SKI_ankleH = _h};
};
// Limpiar: dejo de esquiar, se fue lejos, se desconecto o subio a un vehiculo
for "_i" from (count RIP_SKI_watched - 1) to 0 step -1 do {
    (RIP_SKI_watched select _i) params ["_u", "_p"];
    if (isNull _u || {!(_u getVariable ["RIP_SKI_on", false])} || {!isNull objectParent _u && {!((objectParent _u) isEqualTo (_u getVariable ["RIP_SKI_car", objNull]))}} || {(_u distance _cam) > (RIP_SKI_viewDist + 100)}) then {
        {deleteVehicle _x} forEach _p;
        RIP_SKI_watched deleteAt _i;
    };
};
// Seguridad: una unidad de esta maquina que quedo con la postura de esqui sin estar esquiando
// (por ejemplo al volver de controlar otra unidad con Zeus) vuelve a pararse normal sobre el suelo
{
    if (!isNull _x && {alive _x} && {local _x} && {isNull objectParent _x}
        && {!(_x getVariable ["RIP_SKI_on", false])}
        && {!(_x getVariable ["ACE_isUnconscious", false])}
        && {(toLower animationState _x) in ["rip_ski_stance", "rip_ski_tuck", "rip_ski_push", "rip_ski_gun"]}) then {
        [_x, ["AmovPercMstpSnonWnonDnon", "AmovPercMstpSrasWrflDnon"] select (primaryWeapon _x != "" && {currentWeapon _x == primaryWeapon _x})] remoteExec ["switchMove", 0];
        private _p = getPosASL _x;
        _p set [2, getTerrainHeightASL _p];
        _x setPosASL _p;
        _x setVelocity [0, 0, 0];
    };
} forEach ([player, ACE_player] arrayIntersect [player, ACE_player]);

// Agregar a los que empezaron a esquiar
{
    if (_x getVariable ["RIP_SKI_on", false] && {isNull objectParent _x || {(objectParent _x) isEqualTo (_x getVariable ["RIP_SKI_car", objNull])}} && {(_x distance _cam) < RIP_SKI_viewDist}) then {
        [_x] call RIP_SKI_fnc_addProps;
    };
} forEach allUnits;
// Sonido segun la velocidad (solo apoyado en la nieve)
{
    _x params ["_u", "", "", "_next"];
    if (time > _next && {(missionNamespace getVariable ["RIP_SKI_slideVol", 60]) > 0} && {alive _u} && {(_u distance _cam) < 120}) then {
        private _v = vectorMagnitude velocity _u;
        if (_v > 2.5 && {(((getPosATL _u) select 2) - (_u getVariable ["RIP_SKI_lift", 0])) < 0.4}) then {
            // clips de 4 s con entrada/salida suave: el siguiente arranca mientras el anterior se apaga
            // (se alternan los dos esquies como fuente, asi un sonido no corta al otro)
            private _src = (_x select 1) select ([0, 1] select ((_x param [4, 0]) mod 2 == 1));
            if (isNull _src) then {_src = _u};
            // volumen elegido por cada jugador (opcion de CBA): 10 niveles
            private _lvl = (round ((missionNamespace getVariable ["RIP_SKI_slideVol", 60]) / 10)) max 1 min 10;
            _src say3D [format ["RIP_SKI_Slide%1_%2", 1 + floor ((_v / 9) min 2), _lvl], 120, 1];
            _x set [3, time + RIP_SKI_slideEvery];
            _x set [4, (_x param [4, 0]) + 1];
        };
    };
} forEach RIP_SKI_watched;
