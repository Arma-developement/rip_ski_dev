/*
 * RIP_SKI_fnc_canStart
 * [unidad] -> se puede poner los esquies ahora (tiene esquies, a pie, vivo, no nadando ni cuerpo a tierra).
 */
params ["_u"];
alive _u
&& {!(_u getVariable ["RIP_SKI_on", false])}
&& {isNull objectParent _u}
&& {isNull attachedTo _u}
&& {!(_u getVariable ["ACE_isUnconscious", false])}
&& {!(_u getVariable ["ace_dragging_isCarrying", false])}
&& {!(_u getVariable ["ace_dragging_isDragging", false])}
&& {stance _u in ["STAND", "CROUCH"]}
&& {!surfaceIsWater getPosASL _u}
&& {((getPosATL _u) select 2) < 0.5}
&& {(([_u] call RIP_SKI_fnc_findGear) select 0) != ""}
