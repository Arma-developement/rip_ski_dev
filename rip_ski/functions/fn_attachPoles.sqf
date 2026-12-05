/*
 * RIP_SKI_fnc_attachPoles
 * [unidad, bastonIzq, bastonDer, anclaIzq, anclaDer] - como RIP Flags: cada ancla esta pegada al hueso de su
 * mano (sigue la rotacion de la mano) y el baston cuelga del ancla con el eje del puno.
 * El origen del baston es el centro del puno y la cana sale por el lado del menique.
 *
 * MP FIX (RIP_SKI_propMode 1): the anchors ride the hand bones of a remote unit at its NETWORK
 * position, not where its body is drawn, so attached poles drift ahead of and behind the body.
 * In mode 1 the grip is measured in the body's frame, with anchor and body in the same
 * (simulation) time scope, and the pole is placed every frame at the body's DRAWN transform.
 */
params ["_u", "_pL", "_pR", "_aL", "_aR"];
private _mirror = {params ["_v"]; [-(_v select 0), _v select 1, _v select 2]};
private _place = RIP_SKI_propMode in [1, true];
// a point in the anchor's frame -> the same point in the body's frame
private _toBody = if (_place) then {
    {params ["_anchor", "_p"]; _u worldToModel (_anchor modelToWorld _p)}
} else {
    {params ["_anchor", "_p"]; _u worldToModelVisual (_anchor modelToWorldVisual _p)}
};
private _leftY = -999;  // adelante/atras del puno izquierdo (coordenadas del cuerpo)
{
    _x params ["_pole", "_anchor", "_right"];
    if (!isNull _pole && {!isNull _anchor}) then {
        private _axis = if (_right) then {[RIP_SKI_poleAxis] call _mirror} else {RIP_SKI_poleAxis};
        private _fwd = if (_right) then {[RIP_SKI_poleFwd] call _mirror} else {RIP_SKI_poleFwd};
        // izquierda: puno de la bandera en mano; derecha: puno del companero de la bandera grande
        private _grip = if (_right) then {
            RIP_SKI_gripPoleR vectorAdd [-(RIP_SKI_gripAdjust select 0), RIP_SKI_gripAdjust select 1, RIP_SKI_gripAdjust select 2]
        } else {
            (RIP_SKI_gripPole vectorAdd RIP_SKI_gripAdjust) vectorAdd RIP_SKI_gripFix
        };
        // corrimiento respecto del cuerpo, pasado al marco de la mano (cambia si la mano gira)
        private _shift = +([RIP_SKI_poleShiftL, RIP_SKI_poleShiftR] select _right);
        // derecho: misma distancia adelante/atras que el izquierdo (se iguala en cada cuadro)
        if (_right && {RIP_SKI_poleMatchFwd} && {_leftY > -900}) then {
            private _natY = ([_anchor, _grip] call _toBody) select 1;
            _shift set [1, _leftY - _natY + RIP_SKI_poleFwdExtraR];   // +Y del cuerpo = hacia adelante
        };
        private _up = vectorNormalized _axis;
        private _dir = vectorNormalized (_fwd vectorDiff (_up vectorMultiply (_fwd vectorDotProduct _up)));
        if (_place) then {
            // everything in the body's frame (the shift already is), then out at the drawn transform
            private _o = [_anchor, [0, 0, 0]] call _toBody;
            private _gripB = ([_anchor, _grip] call _toBody) vectorAdd _shift;
            private _dirB = ([_anchor, _dir] call _toBody) vectorDiff _o;
            private _upB = ([_anchor, _up] call _toBody) vectorDiff _o;
            if (!isNull attachedTo _pole) then {detach _pole};
            _pole setPosWorld (_u modelToWorldVisualWorld _gripB);
            _pole setVectorDirAndUp [_u vectorModelToWorldVisual _dirB, _u vectorModelToWorldVisual _upB];
            if (!_right) then {_leftY = _gripB select 1};
        } else {
            if (_shift isNotEqualTo [0, 0, 0]) then {
                _grip = _grip vectorAdd (_anchor vectorWorldToModelVisual (_u vectorModelToWorldVisual _shift));
            };
            _pole attachTo [_anchor, _grip];
            _pole setVectorDirAndUp [_dir, _up];
            if (!_right) then {_leftY = ([_anchor, _grip] call _toBody) select 1};
        };
    };
} forEach [[_pL, _aL, false], [_pR, _aR, true]];
