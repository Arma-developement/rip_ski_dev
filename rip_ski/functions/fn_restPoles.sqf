/*
 * RIP_SKI_fnc_restPoles
 * [unidad, portador, bastonIzq, bastonDer, anclaManoIzq] - (cada cuadro, local) bastones clavados en la nieve
 * cruzados en X; el arma se apoya en el cruce, justo debajo de la mano de adelante. El cruce sigue hacia
 * donde apunta el arma. Se enganchan al portador (asi se pueden alargar si hace falta para llegar al suelo).
 * El origen del baston es el puno y la cana sale hacia su -Z (1.2 m).
 */
params ["_u", "_car", "_pL", "_pR", "_aL"];
private _wd = _u weaponDirection (currentWeapon _u);
private _d = vectorNormalized [_wd select 0, _wd select 1, 0];
if (_d isEqualTo [0, 0, 0]) then {_d = vectorDir _car};
private _s = [_d select 1, -(_d select 0), 0];          // hacia la derecha del arma
// cruce: debajo de la mano de adelante, un poco hacia el frente
private _c = ((getPosWorldVisual _aL) vectorAdd (_d vectorMultiply RIP_SKI_restFwd)) vectorAdd [0, 0, -RIP_SKI_restDrop];
// de pie el cruce queda alto: bastones mas acostados (puntas mas abiertas) y casi sin puno arriba del cruce,
// asi no tapan la mira
private _stand = (_u getVariable ["RIP_SKI_rest", 0]) == 1;
private _tipFwd = [RIP_SKI_restTipFwd, RIP_SKI_restTipFwdStand] select _stand;
private _tipSide = [RIP_SKI_restTipSide, RIP_SKI_restTipSideStand] select _stand;
private _over = [RIP_SKI_restOver, RIP_SKI_restOverStand] select _stand;
// el cruce se corre un poco a la izquierda (si no queda descentrado del arma)
_c = _c vectorAdd (_s vectorMultiply ([RIP_SKI_restSideKneel, RIP_SKI_restSideStand] select _stand));
{
    _x params ["_pole", "_side"];
    // punta: adelante y hacia el costado, un poco hundida en la nieve
    private _t = (_c vectorAdd (_d vectorMultiply _tipFwd)) vectorAdd (_s vectorMultiply (_side * _tipSide));
    _t set [2, (getTerrainHeightASL _t) - RIP_SKI_restSink];
    private _up = vectorNormalized (_c vectorDiff _t);
    // el puno pasa el cruce (los bastones se cruzan, no se tocan en la punta)
    private _g = _c vectorAdd (_up vectorMultiply _over);
    // si no llega al suelo se alarga (con la nieve no se nota)
    private _k = (((_g distance _t) / RIP_SKI_poleLen) max 1) min 1.6;
    private _dir = vectorNormalized (_d vectorDiff (_up vectorMultiply (_d vectorDotProduct _up)));
    _pole attachTo [_car, _car worldToModelVisual (ASLToAGL _g)];
    _pole setVectorDirAndUp [_car vectorWorldToModelVisual _dir, _car vectorWorldToModelVisual _up];
    _pole setObjectScale _k;
} forEach [[_pL, -1], [_pR, 1]];
