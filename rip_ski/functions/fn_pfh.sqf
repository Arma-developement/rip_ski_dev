/*
 * RIP_SKI_fnc_pfh
 * Fisica del esquiador (solo en la maquina del jugador que esquia, cada cuadro).
 *  W = impulsarse con los bastones   S = frenar (cuna)   A/D = doblar
 *  Shift = agacharse (huevo, mas rapido)   V = saltar
 * La gravedad empuja pendiente abajo, los esquies hacen que la velocidad siga a la punta,
 * hay rozamiento de nieve + aire, saltos al pasar lomas y choque contra objetos.
 */
params ["", "_pfh"];
private _st = RIP_SKI_st;
private _u = _st get "unit";

if (isNull _u || {!(_u getVariable ["RIP_SKI_on", false])}) exitWith {
    [_pfh] call CBA_fnc_removePerFrameHandler;
    RIP_SKI_pfh = nil;
};
// Salidas: muerto, inconsciente, subio a un vehiculo (que no sea su portador del arma), lo engancharon, cambio de unidad (Zeus), agua
// (muerto/inconsciente/vehiculo/enganchado: sin tocar la animacion, ya la maneja otro sistema)
if (!alive _u || {_u getVariable ["ACE_isUnconscious", false]} || {!isNull objectParent _u && {!((objectParent _u) isEqualTo (_u getVariable ["RIP_SKI_car", objNull]))}} || {!isNull attachedTo _u}) exitWith {
    [_u, 2] call RIP_SKI_fnc_stop;
};
// Zeus tomo otra unidad: el esquiador queda en PAUSA con los esquies puestos (quieto, a su altura,
// sin caerse) y sigue normal cuando se vuelve a controlarlo
if !(ACE_player isEqualTo _u) exitWith {
    // IA con esquies (tomada con Zeus y soltada): la vuelve a manejar su piloto
    if (_u getVariable ["RIP_SKI_forced", false]) exitWith {
        [_pfh] call CBA_fnc_removePerFrameHandler;
        RIP_SKI_pfh = nil;
    };
    _st set ["vel", [0, 0, 0]];
    [_u, _st, _st get "pos", _st getOrDefault ["heading", getDir _u], [0, 0, 0], [0, 0, 0]] call RIP_SKI_fnc_place;
};

// Tiempo del JUEGO (no del reloj): con el juego en pausa no avanza y el esquiador no se mueve
private _now = time;
private _dt = ((_now - (_st getOrDefault ["lastT", _now])) max 0) min 0.05;
_st set ["lastT", _now];
// Quieto en el lugar: SOLO en un jugador (pausa, menu, camara libre o Zeus). En multijugador el juego no se
// pausa: se sigue deslizando sin teclas (si no, quedaba frenado en el lugar o colgado en el aire).
if (_dt <= 0 || {isGamePaused} || {!isMultiplayer && {!isNull (findDisplay 49) || {!isNull (findDisplay 314)} || {!isNull (findDisplay 312)} || {!isNull curatorCamera}}}) exitWith {
    _st set ["vel", [0, 0, 0]];
    [_u, _st, _st get "pos", _st getOrDefault ["heading", getDir _u], [0, 0, 0], [0, 0, 0]] call RIP_SKI_fnc_place;
};
// --- Teclas ---
private _fwd = ((inputAction "MoveForward") + (inputAction "MoveFastForward") + (inputAction "MoveSlowForward")) min 1;
private _brake = (inputAction "MoveBack") min 1;
private _steer = (((inputAction "TurnRight") + (inputAction "MoveRight")) min 1) - (((inputAction "TurnLeft") + (inputAction "MoveLeft")) min 1);
private _tuck = (inputAction "Turbo") > 0.5;
private _jump = (inputAction "GetOver") > 0.5;
if (!isNull curatorCamera || {dialog} || {!isNull (findDisplay 49)} || {!isNull (findDisplay 314)} || {visibleMap} || {!isNull (findDisplay 602)} || {!isNull (findDisplay 312)}) then {
    _fwd = 0; _brake = 0; _steer = 0; _tuck = false; _jump = false;
};
private _r = [_u, _st, _dt, [_fwd, _brake, _steer, _tuck, _jump], false] call RIP_SKI_fnc_simStep;

// --- Cartel de velocidad (depuracion) ---
if (RIP_SKI_debug && {time > (_st getOrDefault ["hudT", 0])}) then {
    _st set ["hudT", time + 0.1];
    _r call RIP_SKI_fnc_hud;
};
