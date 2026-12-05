/*
 * RIP_SKI_fnc_rideHeight
 * [unidad] -> cuanto levanta el script a la unidad sobre la nieve mientras esquia (mismo calculo que la fisica).
 */
params ["_u"];
(_u getVariable ["RIP_SKI_lift", 0]) + RIP_SKI_skiThick - RIP_SKI_bootGap + RIP_SKI_bodyLift
