/*
 * RIP_SKI_fnc_gunStow
 * [unidad] - guarda el arma principal (con accesorios y cargador) y la saca de las manos/espalda;
 * mientras se esquia se ve una copia cruzada en el pecho (RIP_SKI_gun = modelo, publica).
 */
params ["_u"];
private _w = primaryWeapon _u;
if (_w == "") exitWith {};
private _i = (weaponsItems _u) findIf {(_x select 0) == _w};
if (_i < 0) exitWith {};
_u setVariable ["RIP_SKI_gunSaved", (weaponsItems _u) select _i];
private _m = getText (configFile >> "CfgWeapons" >> _w >> "model");
if (_m != "" && {(_m select [0, 1]) != "\"}) then {_m = "\" + _m};
if (_m != "" && {(toLower _m) find ".p3d" < 0}) then {_m = _m + ".p3d"};
_u setVariable ["RIP_SKI_gun", _m, true];
_u removeWeapon _w;
