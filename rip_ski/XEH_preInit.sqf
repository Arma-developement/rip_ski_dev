// RIP Esquies - valores (editalos aca si hace falta)

// --- Variantes de color: [objeto de inventario, textura] (se usa el primero que tenga el jugador) ---
RIP_SKI_skiItems = [
    ["RIP_Skis", "\rip_ski\data\rip_ski_co.paa"],
    ["RIP_Skis_Black", "\rip_ski\data\rip_ski_black_co.paa"],
    ["RIP_Skis_White", "\rip_ski\data\rip_ski_white_co.paa"],
    ["RIP_Skis_M81", "\rip_ski\data\rip_ski_m81_co.paa"],
    ["RIP_Skis_Snow", "\rip_ski\data\rip_ski_snow_co.paa"],
    ["RIP_Skis_Wood", "\rip_ski\data\rip_ski_wood_co.paa"]
];
RIP_SKI_poleItems = [
    ["RIP_SkiPoles", "\rip_ski\data\rip_skipole_co.paa"],
    ["RIP_SkiPoles_Black", "\rip_ski\data\rip_skipole_black_co.paa"],
    ["RIP_SkiPoles_White", "\rip_ski\data\rip_skipole_white_co.paa"],
    ["RIP_SkiPoles_M81", "\rip_ski\data\rip_skipole_m81_co.paa"],
    ["RIP_SkiPoles_Snow", "\rip_ski\data\rip_skipole_snow_co.paa"],
    ["RIP_SkiPoles_Wood", "\rip_ski\data\rip_skipole_wood_co.paa"]
];

// --- Fisica del deslizamiento ---
RIP_SKI_gravity = 9.81;
RIP_SKI_mu = 0.05;              // rozamiento sobre nieve (menos = resbala mas)
RIP_SKI_muStatic = 0.10;        // por debajo de esta pendiente (~6 grados) no arrancas solo
RIP_SKI_muOff = 0.65;           // rozamiento fuera de la nieve (te frena enseguida)
RIP_SKI_drag = 0.0065;          // resistencia del aire parado (velocidad maxima en bajada)
RIP_SKI_dragTuck = 0.0035;      // resistencia del aire agachado (Shift)
RIP_SKI_brakeDecel = 4.5;       // m/s2 de frenado con S (cuna)
RIP_SKI_brakeHold = 4.0;        // con S te quedas quieto en pendientes de hasta ~22 grados
RIP_SKI_pushAccel = 2.2;        // m/s2 al impulsarte con los bastones (W)
RIP_SKI_pushMax = 5.0;          // m/s maxima a la que el impulso todavia empuja
RIP_SKI_pushAccelNoPoles = 0.9; // sin bastones (patinando)
RIP_SKI_pushMaxNoPoles = 2.2;
RIP_SKI_turnRate = 75;          // grados/s de giro con A/D (a velocidad alta gira un poco menos)
RIP_SKI_carve = 140;            // grados/s que la velocidad sigue a la punta de los esquies
RIP_SKI_skidLoss = 0.0016;      // velocidad que se pierde por cada grado de derrape
RIP_SKI_jumpSpeed = 3.2;        // m/s hacia arriba al saltar (V)
RIP_SKI_noFallDmgTime = 1.0;    // segundos sin dano despues de aterrizar (no hay dano por caida al saltar)

// --- Donde van esquies y bastones (offsets respecto del hueso, salen de gen_ski_anims.py) ---
RIP_SKI_boneFootL = "leftfoot";
RIP_SKI_boneFootR = "rightfoot";
RIP_SKI_boneHandL = "lefthand";
RIP_SKI_boneHandR = "righthand";
RIP_SKI_soleOffset = [0, 0.05, -0.09];   // (ya no se usa: los esquies se miden desde los pies del jugador)
// Esquies: van enganchados al punto del pie (sigue la animacion). Se mide en el juego a que altura
// esta ese punto con el jugador parado normal (RIP_SKI_ankleH) y el esqui va justo debajo.
RIP_SKI_liftMeasureTime = 0.8;  // segundos que se mide la altura al ponerse los esquies; despues queda FIJA
RIP_SKI_ankleHDefault = 0.10;   // si todavia no se pudo medir
// Puntos del modelo del soldado que se prueban para el pie (izquierdo, derecho)
RIP_SKI_footPoints = [["leftfoot", "rightfoot"], ["lefttoebase", "righttoebase"], ["leftleg", "rightleg"]];
RIP_SKI_skiFwdStance = -0.05;   // negativo = esqui mas atras (la bota queda en la fijacion)
RIP_SKI_skiFwdTuck = -0.05;
RIP_SKI_skiThick = 0.035;       // grosor esqui + fijacion: la bota queda encima
RIP_SKI_bootGap = 0.13;         // medido en el juego: cuanto hay que bajar el cuerpo para que la bota apoye en la fijacion
// MP FIX: the ski poses now stand on their own (pelvis raised in the .rtm files), so the unit stays
// at snow level: a fixed lift that cancels skiThick - bootGap, instead of the measured one. Other
// machines always draw the unit at ground level, so any lift here is what they'd see buried.
// Set to -1 to go back to the measured lift.
RIP_SKI_fixedLift = RIP_SKI_bootGap - RIP_SKI_skiThick;
// Bastones: posicion/orientacion respecto de cada mano, por postura y a lo largo del impulso
#include "pose_data.hpp"
// Bastones: MISMO metodo que RIP Flags (validado en el juego). Un ancla invisible va pegada al hueso
// de la mano y gira con ella; el baston cuelga del ancla con el eje del puno. Valores del marco de la
// mano izquierda; la derecha es espejo en X.
RIP_SKI_gripPole = [0.0236, 0.0034, -0.0155];      // centro del puno (igual que RIPF_gripPole)
RIP_SKI_gripFix = [-0.0026, -0.0084, 0.0381];      // correccion medida en el juego (igual que RIPF_fixPole)
RIP_SKI_poleAxis = [-0.1312, 0.9912, 0.0146];      // eje del puno: el baston sale hacia el lado contrario (abajo)
RIP_SKI_poleFwd = [-0.6798, -0.0792, -0.7291];
RIP_SKI_gripAdjust = [0, 0, 0];                    // ajuste fino en vivo desde la consola (marco de la mano)
// Mano DERECHA: puno del que ayuda a sostener la bandera grande en RIP Flags
// (RIPF_gripBannerR + RIPF_fixBannerR, marco de la mano derecha, sin espejo)
RIP_SKI_gripPoleR = [-0.0518, -0.074, 0.0412];
// Corrimiento extra de cada baston respecto del CUERPO (no de la mano): [derecha, adelante, arriba] (m)
RIP_SKI_poleShiftL = [0, 0, 0.03];   // izquierdo: 3 cm arriba
RIP_SKI_poleShiftR = [-0.025, 0, 0.04];   // derecho: 2.5 cm a la izquierda, 4 cm arriba (adelante/atras: igual al izquierdo)
RIP_SKI_poleMatchFwd = true;    // el derecho copia la distancia adelante/atras del izquierdo
RIP_SKI_poleFwdExtraR = 0.04;   // derecho: 4 cm mas ADELANTE que el izquierdo (+ = adelante, - = atras)

// --- Arma principal: mientras se esquia se guarda (no se ve) y al sacarse los esquies vuelve tal cual ---

// --- Superficies que cuentan como nieve (se busca en el nombre del suelo y su config) ---
RIP_SKI_snowWords = ["snow", "nieve", "hielo", "glacier", "frozen", "winter", "glace"];
RIP_SKI_surfaceCache = createHashMap;

// --- Distancias de dibujo para los demas jugadores ---
RIP_SKI_viewDist = 1500;        // se crean esquies/bastones de otros hasta esta distancia
RIP_SKI_animDist = 250;         // hasta aca se acomodan a la pendiente y mueven los bastones
RIP_SKI_slideEvery = 3.2;       // s entre clips de deslizamiento (clip de 4 s con 0.8 s de fundido)

// --- MP TEST switches (change live in the debug console; each is read on the machine shown) ---
RIP_SKI_moveMode = 1;     // skier's machine: 1 = setVelocityTransformation, 0 = original setDir/setPosASL/setVelocity
RIP_SKI_noLift = false;   // skier's machine: true = no lift, the unit stays at snow level
RIP_SKI_netDebug = false; // any machine: true = readout over every skier nearby (height, speed, pose)
RIP_SKI_propMode = 1;     // watcher's machine: 1 = skis/poles placed each frame where the body is drawn, 0 = original attachTo

// --- Opciones (menu de CBA: Configurar addons > RIP - Esquies) ---
private _cat = localize "STR_RIP_SKI_Cat";
["RIP_SKI_anySurface", "CHECKBOX", [localize "STR_RIP_SKI_SetAny", localize "STR_RIP_SKI_SetAnyTip"], _cat, true, 1] call CBA_fnc_addSetting;
["RIP_SKI_maxSpeed", "SLIDER", [localize "STR_RIP_SKI_SetMax", localize "STR_RIP_SKI_SetMaxTip"], _cat, [20, 150, 80, 0], 1] call CBA_fnc_addSetting;
["RIP_SKI_crashSpeed", "SLIDER", [localize "STR_RIP_SKI_SetCrash", localize "STR_RIP_SKI_SetCrashTip"], _cat, [10, 100, 35, 0], 1] call CBA_fnc_addSetting;
["RIP_SKI_bodyLift", "SLIDER", [localize "STR_RIP_SKI_SetLift", localize "STR_RIP_SKI_SetLiftTip"], _cat, [-1.5, 1.5, 0, 3], 1] call CBA_fnc_addSetting;
["RIP_SKI_skiLift", "SLIDER", [localize "STR_RIP_SKI_SetSkiLift", localize "STR_RIP_SKI_SetSkiLiftTip"], _cat, [-1.5, 1.5, 0, 3], 1, {
    if (!isNil "RIP_SKI_watched") then {RIP_SKI_watched apply {_x set [2, -1]}};
}] call CBA_fnc_addSetting;
["RIP_SKI_debug", "CHECKBOX", [localize "STR_RIP_SKI_SetDebug", localize "STR_RIP_SKI_SetDebugTip"], _cat, true, 0, {
    if (!_this) then {ctrlDelete (uiNamespace getVariable ["RIP_SKI_hud", controlNull])};
}] call CBA_fnc_addSetting;
["RIP_SKI_crashDamage", "CHECKBOX", [localize "STR_RIP_SKI_SetDmg", localize "STR_RIP_SKI_SetDmgTip"], _cat, true, 1] call CBA_fnc_addSetting;
