/*
 * RIP_SKI_fnc_isSnow
 * [posASL] -> true si el suelo en esa posicion es nieve/hielo (o si la opcion "cualquier superficie" esta activa).
 */
params ["_pos"];
if (RIP_SKI_anySurface) exitWith {true};
if (surfaceIsWater _pos) exitWith {false};
private _s = toLower surfaceType _pos;
private _cached = RIP_SKI_surfaceCache get _s;
if (!isNil "_cached") exitWith {_cached};
private _cfg = configFile >> "CfgSurfaces" >> (_s select [1]);
private _txt = _s + " " + toLower getText (_cfg >> "soundEnviron") + " " + toLower getText (_cfg >> "files") + " " + toLower getText (_cfg >> "impact");
private _r = RIP_SKI_snowWords findIf {_txt find _x >= 0} >= 0;
RIP_SKI_surfaceCache set [_s, _r];
_r
