/*
 * RIP_SKI_fnc_crash
 * [unidad, velocidad m/s] - se cae: termina el modo esqui, queda en el piso y (opcional) se lastima con ACE Medical.
 */
params ["_u", "_spd"];
[_u, 1] call RIP_SKI_fnc_stop;
if (hasInterface && {ACE_player isEqualTo _u}) then {
    addCamShake [7, 1.2, 25];
    [localize "STR_RIP_SKI_Crash", 2.5, _u] call ace_common_fnc_displayTextStructured;
};
if (RIP_SKI_crashDamage && {!isNil "ace_medical_fnc_addDamageToUnit"}) then {
    private _dmg = ((_spd * 3.6 - RIP_SKI_crashSpeed) / 60) max 0.1 min 0.9;
    [_u, _dmg, selectRandom ["LeftLeg", "RightLeg", "Body"], "falling"] call ace_medical_fnc_addDamageToUnit;
};
