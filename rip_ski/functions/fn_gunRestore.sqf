/*
 * RIP_SKI_fnc_gunRestore
 * [unidad] - devuelve el arma guardada tal cual estaba (accesorios, cargador y balas).
 * Si la unidad murio, la deja en el piso al lado del cuerpo.
 */
params ["_u"];
private _saved = _u getVariable ["RIP_SKI_gunSaved", []];
_u setVariable ["RIP_SKI_gun", "", true];
_u setVariable ["RIP_SKI_gunSaved", nil];
if (_saved isEqualTo []) exitWith {};
if (alive _u) then {
    if (primaryWeapon _u != "") exitWith {
        // ya tiene otra arma principal (se la dieron mientras esquiaba): la guardada va al piso
        private _h = createVehicle ["GroundWeaponHolder", getPosATL _u, [], 0.5, "CAN_COLLIDE"];
        _h addWeaponWithAttachmentsCargoGlobal [_saved, 1];
    };
    private _lo = getUnitLoadout _u;
    _lo set [0, _saved];
    _u setUnitLoadout _lo;
} else {
    private _h = createVehicle ["GroundWeaponHolder", getPosATL _u, [], 0.5, "CAN_COLLIDE"];
    _h addWeaponWithAttachmentsCargoGlobal [_saved, 1];
};
