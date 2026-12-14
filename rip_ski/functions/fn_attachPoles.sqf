/*
 * RIP_SKI_fnc_attachPoles
 * [unidad, bastonIzq, bastonDer, anclaIzq, anclaDer] - como RIP Flags: cada ancla esta pegada al hueso de su
 * mano (sigue la rotacion de la mano) y el baston cuelga del ancla con el eje del puno.
 * El origen del baston es el centro del puno y la cana sale por el lado del menique.
 */
params ["_u", "_pL", "_pR", "_aL", "_aR", ["_world", false], ["_fr", []]];
// _world = true: SIN attachTo. El puno y el eje se miden desde el ancla al marco del cuerpo (mismo instante de
// simulacion) y el baston se ubica donde se DIBUJA el cuerpo (fluido en otros clientes).
private _mirror = {params ["_v"]; [-(_v select 0), _v select 1, _v select 2]};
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
            private _natY = (_u worldToModelVisual (_anchor modelToWorldVisual _grip)) select 1;
            _shift set [1, _leftY - _natY + RIP_SKI_poleFwdExtraR];   // +Y del cuerpo = hacia adelante
        };
        if (_shift isNotEqualTo [0, 0, 0]) then {
            _grip = _grip vectorAdd (_anchor vectorWorldToModelVisual (_u vectorModelToWorldVisual _shift));
        };
        private _up = vectorNormalized _axis;
        private _dir = vectorNormalized (_fwd vectorDiff (_up vectorMultiply (_fwd vectorDotProduct _up)));
        if (_world) then {
            if (!isNull attachedTo _pole) then {detach _pole};
            private _pB = _u worldToModel (_anchor modelToWorld _grip);
            private _dB = _u vectorWorldToModel (_anchor vectorModelToWorld _dir);
            private _uB = _u vectorWorldToModel (_anchor vectorModelToWorld _up);
            // Otros clientes: la mano de un jugador remoto se actualiza a saltos (al ritmo de la red); se suaviza
            // un poco (~1/20 s) para que el baston no "corte". El esquiador propio va sin suavizar.
            if (!local _u) then {
                private _sm = _pole getVariable "RIP_SKI_sm";
                if (!isNil "_sm" && {((_sm select 0) distance _pB) < 0.5}) then {
                    private _k = 1 - exp (-(diag_deltaTime max 0.001) * RIP_SKI_poleSmooth);
                    _pB = (_sm select 0) vectorAdd (((_pB vectorDiff (_sm select 0))) vectorMultiply _k);
                    _dB = vectorNormalized ((_sm select 1) vectorAdd (((_dB vectorDiff (_sm select 1))) vectorMultiply _k));
                    _uB = vectorNormalized ((_sm select 2) vectorAdd (((_uB vectorDiff (_sm select 2))) vectorMultiply _k));
                };
                _pole setVariable ["RIP_SKI_sm", [_pB, _dB, _uB]];
            };
            _pole setPosWorld ([_fr, _pB] call RIP_SKI_m2w);
            _pole setVectorDirAndUp [[_fr, _dB] call RIP_SKI_v2w, [_fr, _uB] call RIP_SKI_v2w];
        } else {
            _pole attachTo [_anchor, _grip];
            _pole setVectorDirAndUp [_dir, _up];
        };
        if (!_right) then {_leftY = (_u worldToModelVisual (_anchor modelToWorldVisual _grip)) select 1};
    };
} forEach [[_pL, _aL, false], [_pR, _aR, true]];
