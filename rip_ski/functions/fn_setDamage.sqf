/*
 * RIP_SKI_fnc_setDamage
 * [unidad, permitir] - apaga/prende el dano (motor + ACE Medical) para que saltar no lastime.
 * Si la mision ya tenia la unidad invulnerable, no la vuelve vulnerable.
 */
params ["_u", "_allow"];
if (!local _u) exitWith {};
if (!_allow) then {
    if (isNil {_u getVariable "RIP_SKI_dmgSaved"}) then {
        _u setVariable ["RIP_SKI_dmgSaved", [isDamageAllowed _u, _u getVariable ["ace_medical_allowDamage", true]]];
    };
    _u allowDamage false;
    _u setVariable ["ace_medical_allowDamage", false];
} else {
    if (isNil {_u getVariable "RIP_SKI_dmgSaved"}) exitWith {};   // nunca se le saco el dano: no tocar
    private _saved = _u getVariable "RIP_SKI_dmgSaved";
    _u allowDamage (_saved select 0);
    _u setVariable ["ace_medical_allowDamage", _saved select 1];
    _u setVariable ["RIP_SKI_dmgSaved", nil];
};
