/*
 * RIP_SKI_fnc_visualsFrame (cada cuadro, en todos los clientes, solo esquiadores cercanos)
 * Esquies apoyados segun la pendiente; bastones en las manos siguiendo la animacion.
 */
if (RIP_SKI_watched isEqualTo []) exitWith {};
private _cam = positionCameraToWorld [0, 0, 0];
{
    private _entry = _x;
    _entry params ["_u", "_p", "_vt"];
    if (!isNull _u && {(_u distance _cam) < RIP_SKI_animDist}) then {
        _p params ["_sL", "_sR", "_pL", "_pR", "_aL", "_aR"];
        private _tuck = (toLower animationState _u) == "rip_ski_tuck";
        // En el aire = la unidad esta mas alta que su altura normal de esqui
        private _air = (((getPosATLVisual _u) select 2) - ([_u] call RIP_SKI_fnc_rideHeight)) > 0.25;
        [_u, _sL, _sR, _tuck] call RIP_SKI_fnc_attachSkis;
        // Esquies: siguen la pendiente del suelo (en el aire quedan horizontales)
        private _nW = [surfaceNormal getPosASL _u, [0, 0, 1]] select _air;
        private _nM = _u vectorWorldToModel _nW;
        private _dM = vectorNormalized ([0, 1, 0] vectorDiff (_nM vectorMultiply (_nM select 1)));
        // MP FIX: placed (not attached) skis take world vectors, at the body's drawn orientation
        if (RIP_SKI_propMode in [1, true]) then {
            _dM = _u vectorModelToWorldVisual _dM;
            _nM = _u vectorModelToWorldVisual _nM;
        };
        _sL setVectorDirAndUp [_dM, _nM];
        _sR setVectorDirAndUp [_dM, _nM];
        // Bastones (cada cuadro: el corrimiento respecto del cuerpo depende de como gira la mano)
        if (!isNull _pL) then {[_u, _pL, _pR, _aL, _aR] call RIP_SKI_fnc_attachPoles};
    } else {
        // MP FIX: placed props aren't updated out here, so pin them to the body where they are
        if (!isNull _u && {RIP_SKI_propMode in [1, true]} && {isNull attachedTo (_p select 0)}) then {
            {
                if (!isNull _x) then {
                    private _d = _u vectorWorldToModelVisual vectorDirVisual _x;
                    private _up = _u vectorWorldToModelVisual vectorUpVisual _x;
                    _x attachTo [_u, _u worldToModelVisual ASLToAGL getPosWorldVisual _x];
                    _x setVectorDirAndUp [_d, _up];
                };
            } forEach (_p select [0, 4]);
        };
    };
} forEach RIP_SKI_watched;
