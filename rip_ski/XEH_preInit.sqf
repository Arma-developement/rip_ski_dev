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

// --- IA con esquies ---
// Marco del cuerpo para ubicar esquies/bastones: [origenMundo, rumbo]. Para el esquiador propio el rumbo es el
// de la fisica (el mouse ya no los hace girar como trompo); para los demas, el rumbo dibujado.
RIP_SKI_v2w = {params ["_fr", "_v"]; private _h = _fr select 1; [(_v select 0) * cos _h + (_v select 1) * sin _h, -(_v select 0) * sin _h + (_v select 1) * cos _h, _v select 2]};
RIP_SKI_w2v = {params ["_fr", "_v"]; private _h = _fr select 1; [(_v select 0) * cos _h - (_v select 1) * sin _h, (_v select 0) * sin _h + (_v select 1) * cos _h, _v select 2]};
RIP_SKI_m2w = {params ["_fr", "_p"]; (_fr select 0) vectorAdd ([_fr, _p] call RIP_SKI_v2w)};
RIP_SKI_hopHeight = 0;        // m: saltito automatico al ponerse los esquies (0 = no; no corregia a los demas clientes)
// Altura FIJA: la unidad queda en la nieve (0 m) en todas las maquinas y la animacion pone el cuerpo a la altura
// justa. Asi los demas clientes (que dejan a la unidad remota apoyada en el suelo) lo ven igual. -1 = medir como antes.
RIP_SKI_footprint = [[0.3, 0.2], [0.3, -0.2], [-0.3, 0.2], [-0.3, -0.2]];   // m [adelante, costado]: huella de los pies (pendientes)
RIP_SKI_netDither = 0.15;     // m/s: temblor alternado en la velocidad vertical enviada, para que la red actualice mas seguido (0 = no)
RIP_SKI_poleSmooth = 20;      // suavizado de los bastones de OTROS jugadores (mas alto = menos suave)
RIP_SKI_fixedLift = 0.095;    // = bootGap - skiThick: anula esos terminos (unidad a 0 m + bodyLift)
RIP_SKI_hopDelay = 2;         // s despues de ponerselos (con 1 s los otros clientes todavia no lo veian)
RIP_SKI_carUp = 2.0;          // el portador invisible va 2 m arriba del esquiador (no toca el piso); = FFV_UP de gen_ski_vehicle.py
// Apoyo de tiro con los bastones (bastones en X)
RIP_SKI_poleLen = 1.2;         // m del puno a la punta
RIP_SKI_restFwd = 0.05;        // el cruce, adelante de la mano de apoyo (m)
RIP_SKI_restDrop = 0.07;       // y debajo (donde apoya el guardamanos)
RIP_SKI_restOver = 0.12;       // el puno pasa el cruce
RIP_SKI_restTipFwd = 0.25;     // puntas: adelante del cruce
RIP_SKI_restTipSide = 0.38;    // y separadas a cada lado
RIP_SKI_restTipFwdStand = 0.35;   // de pie: puntas mas adelante
RIP_SKI_restTipSideStand = 0.62;  // y mas abiertas (bastones mas acostados, no tapan la mira)
RIP_SKI_restOverStand = 0.04;     // y el puno casi no pasa el cruce
RIP_SKI_restSideStand = -0.02;    // y el cruce 2 cm a la izquierda (centrado con el arma)
RIP_SKI_restSideKneel = -0.03;    // rodilla en tierra: el cruce 3 cm a la izquierda
RIP_SKI_restSink = 0.06;       // hundidas en la nieve
RIP_SKI_kneelSkiLYaw = 20;        // rodilla en tierra: esqui izquierdo girado a la derecha (grados)
RIP_SKI_kneelSkiLFwd = 0.03;      // y adelantado (m)
RIP_SKI_swayMove = 1.2;       // arma afuera en movimiento: balanceo extra (1.2 = hasta 2.2 veces el normal)
RIP_SKI_swaySpeed = 12;       // m/s con los que llega al maximo
RIP_SKI_ffvAdj = 0;           // ajuste fino de altura con el arma en las manos (m; se puede probar desde la consola)
RIP_SKI_aiMaxSpeed = 35;        // km/h: la IA frena si va mas rapido
RIP_SKI_aiArrive = 5;           // m: a esta distancia del destino se frena y se queda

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
RIP_SKI_minRide = -0.02;        // la unidad nunca queda mas de 2 cm bajo el suelo (evita dano del juego)
RIP_SKI_bootGap = 0.13;         // medido en el juego: cuanto hay que bajar el cuerpo para que la bota apoye en la fijacion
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

// --- Opciones (menu de CBA: Configurar addons > RIP - Esquies) ---
private _cat = localize "STR_RIP_SKI_Cat";
["RIP_SKI_anySurface", "CHECKBOX", [localize "STR_RIP_SKI_SetAny", localize "STR_RIP_SKI_SetAnyTip"], _cat, true, 1] call CBA_fnc_addSetting;
["RIP_SKI_maxSpeed", "SLIDER", [localize "STR_RIP_SKI_SetMax", localize "STR_RIP_SKI_SetMaxTip"], _cat, [20, 150, 80, 0], 1] call CBA_fnc_addSetting;
["RIP_SKI_crashSpeed", "SLIDER", [localize "STR_RIP_SKI_SetCrash", localize "STR_RIP_SKI_SetCrashTip"], _cat, [10, 100, 35, 0], 1] call CBA_fnc_addSetting;
["RIP_SKI_bodyLift", "SLIDER", [localize "STR_RIP_SKI_SetLift", localize "STR_RIP_SKI_SetLiftTip"], _cat, [-1.5, 1.5, 0, 3], 1] call CBA_fnc_addSetting;
["RIP_SKI_skiLift", "SLIDER", [localize "STR_RIP_SKI_SetSkiLift", localize "STR_RIP_SKI_SetSkiLiftTip"], _cat, [-1.5, 1.5, 0, 3], 1, {
    if (!isNil "RIP_SKI_watched") then {RIP_SKI_watched apply {_x set [2, -1]}};
}] call CBA_fnc_addSetting;
["RIP_SKI_debug", "CHECKBOX", [localize "STR_RIP_SKI_SetDebug", localize "STR_RIP_SKI_SetDebugTip"], _cat, false, 0, {
    if (!_this) then {ctrlDelete (uiNamespace getVariable ["RIP_SKI_hud", controlNull])};
}] call CBA_fnc_addSetting;
["RIP_SKI_slideVol", "SLIDER", [localize "STR_RIP_SKI_SetVol", localize "STR_RIP_SKI_SetVolTip"], _cat, [0, 100, 60, 0], 0] call CBA_fnc_addSetting;
["RIP_SKI_crashDamage", "CHECKBOX", [localize "STR_RIP_SKI_SetDmg", localize "STR_RIP_SKI_SetDmgTip"], _cat, true, 1] call CBA_fnc_addSetting;
