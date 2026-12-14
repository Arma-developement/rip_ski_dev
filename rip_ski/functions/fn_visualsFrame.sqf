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
        // Esquies: siguen la pendiente del suelo (en el aire quedan horizontales)
        private _nW = [surfaceNormal getPosASL _u, [0, 0, 1]] select _air;
        // marco del cuerpo: rumbo de la fisica para el esquiador propio (el mouse no lo hace girar)
        private _yaw = getDirVisual _u;
        if (local _u && {!isNil "RIP_SKI_st"} && {(RIP_SKI_st get "unit") isEqualTo _u}) then {_yaw = RIP_SKI_st getOrDefault ["heading", _yaw]};
        private _fr = [getPosWorldVisual _u, _yaw];
        // con el arma en las manos va en la posicion de tiro del portador: la posicion dibujada del cuerpo
        // queda un cuadro atras (el portador se mueve despues) y los esquies se iban unos cm para atras
        private _carF = _u getVariable ["RIP_SKI_car", objNull];
        if (!isNull _carF && {(objectParent _u) isEqualTo _carF}) then {
            _fr set [0, (_fr select 0) vectorAdd ((velocity _carF) vectorMultiply diag_deltaTime)];
        };
        private _nM = [_fr, _nW] call RIP_SKI_w2v;
        private _dM = vectorNormalized ([0, 1, 0] vectorDiff (_nM vectorMultiply (_nM select 1)));
        // ubicados donde se dibuja el cuerpo (sin attachTo): fluido tambien en otros clientes
        [_u, _sL, _sR, _tuck, true, _dM, _nM, _fr, _air] call RIP_SKI_fnc_attachSkis;
        // Bastones (cada cuadro: el corrimiento respecto del cuerpo depende de como gira la mano)
        // con el arma en las manos los bastones quedan colgados (no se ven)
        if (!isNull _pL) then {
            private _gun = _u getVariable ["RIP_SKI_gunOut", false];
            private _car = _u getVariable ["RIP_SKI_car", objNull];
            private _rest = _gun && {(_u getVariable ["RIP_SKI_rest", 0]) > 0} && {!isNull _car};
            private _hide = _gun && {!_rest};
            if (_hide isNotEqualTo (_pL getVariable ["RIP_SKI_hid", false])) then {
                _pL setVariable ["RIP_SKI_hid", _hide]; _pL hideObject _hide; _pR hideObject _hide;
            };
            if (_rest) then {
                [_u, _car, _pL, _pR, _aL] call RIP_SKI_fnc_restPoles;
            } else {
                // dejo de apoyarse: los bastones vuelven a su tamano y se sueltan del portador
                if (!isNull attachedTo _pL && {(attachedTo _pL) isKindOf "RIP_SKI_Carrier"}) then {
                    {_x setObjectScale 1; detach _x} forEach [_pL, _pR];
                };
                if (!_gun) then {[_u, _pL, _pR, _aL, _aR, true, _fr] call RIP_SKI_fnc_attachPoles};
            };
        };
    } else {
        // lejos (no se actualizan cada cuadro): se vuelven a enganchar al cuerpo una vez
        if (!isNull _u && {!isNull (_p select 0)} && {isNull attachedTo (_p select 0)}) then {
            _p params ["_sL", "_sR", "_pL", "_pR", "_aL", "_aR"];
            [_u, _sL, _sR, false] call RIP_SKI_fnc_attachSkis;
            if (!isNull _pL) then {[_u, _pL, _pR, _aL, _aR] call RIP_SKI_fnc_attachPoles};
        };
    };
} forEach RIP_SKI_watched;
