/*
 * RIP_SKI_fnc_gunStow
 * [unidad] - guarda el arma principal (con accesorios y cargador) y la saca de las manos/espalda;
 * mientras se esquia el arma no se ve (al sacarse los esquies vuelve tal cual estaba).
 */
params ["_u"];
private _w = primaryWeapon _u;
if (_w == "") exitWith {};
private _i = (weaponsItems _u) findIf {(_x select 0) == _w};
if (_i < 0) exitWith {};
_u setVariable ["RIP_SKI_gunSaved", (weaponsItems _u) select _i];
_u removeWeapon _w;
