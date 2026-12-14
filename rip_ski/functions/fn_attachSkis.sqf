/*
 * RIP_SKI_fnc_attachSkis
 * [unidad, esquiIzq, esquiDer, agachado] - cada esqui debajo de su pie (adelante/costado segun el pie animado)
 * a una altura FIJA respecto del cuerpo: la que corresponde a la nieve cuando el esquiador esta apoyado.
 * Como va pegado al cuerpo, al saltar los esquies suben y bajan con los pies.
 */
params ["_u", "_sL", "_sR", "_tuck", ["_world", false], ["_dM", [0, 1, 0]], ["_nM", [0, 0, 1]], ["_fr", []], ["_air", false]];
// _world = true: SIN attachTo, se ubican cada cuadro donde se DIBUJA el cuerpo (en otros clientes el cuerpo
// se dibuja suavizado y lo enganchado sigue la posicion de red: por eso se trababan). _dM/_nM: orientacion (modelo).
private _pts = missionNamespace getVariable ["RIP_SKI_footPoint", [RIP_SKI_boneFootL, RIP_SKI_boneFootR]];
private _fwd = [RIP_SKI_skiFwdStance, RIP_SKI_skiFwdTuck] select _tuck;
// pies del modelo (posicion de la unidad) menos lo que el script la levanta sobre la nieve
private _feetZ = (_u worldToModelVisual (ASLToAGL (getPosASLVisual _u))) select 2;
private _height = [_u] call RIP_SKI_fnc_rideHeight;
private _z = _feetZ - _height + RIP_SKI_skiThick + RIP_SKI_skiLift;   // origen del esqui = placa; la base queda en la nieve
// rodilla en tierra (apoyo de tiro): el esqui de la pierna de la rodilla (derecha) sigue hacia donde apunta
// ese pie y queda en diagonal; el izquierdo (pie apoyado adelante) sigue derecho
private _kneel = (_u getVariable ["RIP_SKI_rest", 0]) == 2;
{
    _x params ["_obj", "_pt", "_toe"];
    private _f = _u selectionPosition _pt;
    private _off = [_f select 0, (_f select 1) + _fwd, _z];
    private _dS = _dM;
    if (_kneel && {_obj isEqualTo _sL}) then {
        // izquierdo: un poco girado hacia la derecha y adelantado
        private _a = RIP_SKI_kneelSkiLYaw;
        _dS = vectorNormalized ((_dM vectorMultiply (cos _a)) vectorDiff ((_nM vectorCrossProduct _dM) vectorMultiply (sin _a)));
        _off = _off vectorAdd [(_dS select 0) * RIP_SKI_kneelSkiLFwd, (_dS select 1) * RIP_SKI_kneelSkiLFwd, 0];
    };
    if (_kneel && {_obj isEqualTo _sR}) then {
        private _t = _u selectionPosition _toe;
        private _h = vectorNormalized [(_t select 0) - (_f select 0), (_t select 1) - (_f select 1), 0];
        if (_h isNotEqualTo [0, 0, 0]) then {
            _dS = vectorNormalized (_h vectorDiff (_nM vectorMultiply (_h vectorDotProduct _nM)));
            _off = [(_f select 0) + (_h select 0) * _fwd, (_f select 1) + (_h select 1) * _fwd, _z];
        };
    };
    if (_world) then {
        if (!isNull attachedTo _obj) then {detach _obj};
        private _w = [_fr, _off] call RIP_SKI_m2w;
        // apoyado: el esqui va SOBRE LA NIEVE en este punto (no depende de a que altura dibuja cada cliente el cuerpo)
        if (!_air) then {_w set [2, (getTerrainHeightASL _w) + RIP_SKI_skiThick + RIP_SKI_skiLift]};
        _obj setPosWorld _w;
        _obj setVectorDirAndUp [[_fr, _dS] call RIP_SKI_v2w, [_fr, _nM] call RIP_SKI_v2w];
    } else {
        _obj attachTo [_u, _off];
        _obj setVectorDirAndUp [_dS, _nM];
    };
} forEach [[_sL, _pts select 0, "lefttoebase"], [_sR, _pts select 1, "righttoebase"]];
