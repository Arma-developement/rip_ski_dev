class CfgPatches
{
    class rip_ski
    {
        name = "RIP - Esquies";
        author = "Roul";
        units[] = {"Item_RIP_Skis", "Item_RIP_SkiPoles", "Item_RIP_Skis_Black", "Item_RIP_SkiPoles_Black", "Item_RIP_Skis_White", "Item_RIP_SkiPoles_White", "Item_RIP_Skis_M81", "Item_RIP_SkiPoles_M81", "Item_RIP_Skis_Snow", "Item_RIP_SkiPoles_Snow", "Item_RIP_Skis_Wood", "Item_RIP_SkiPoles_Wood", "RIP_SKI_Box"};
        weapons[] = {"RIP_Skis", "RIP_SkiPoles", "RIP_Skis_Black", "RIP_SkiPoles_Black", "RIP_Skis_White", "RIP_SkiPoles_White", "RIP_Skis_M81", "RIP_SkiPoles_M81", "RIP_Skis_Snow", "RIP_SkiPoles_Snow", "RIP_Skis_Wood", "RIP_SkiPoles_Wood"};
        requiredVersion = 2.10;
        requiredAddons[] = {"A3_Data_F_Decade_Loadorder", "cba_main", "ace_common", "ace_interact_menu"};
    };
};

class CfgFunctions
{
    class RIP_SKI
    {
        tag = "RIP_SKI";
        class Ski
        {
            file = "rip_ski\functions";
            class isSnow {};
            class canStart {};
            class start {};
            class begin {};
            class stop {};
            class crash {};
            class pfh {};
            class addProps {};
            class attachPoles {};
            class attachSkis {};
            class footHeight {};
            class hud {};
            class setDamage {};
            class rideHeight {};
            class findGear {};
            class gunStow {};
            class gunRestore {};
            class removeProps {};
            class visualsLoop {};
            class visualsFrame {};
            class addActions {};
            class toggle {};
        };
    };
};

class CfgEditorSubcategories
{
    class RIP_TR_Sub
    {
        displayName = "RIP";
    };
};

// ----------------------------------------------------------------------------
// Objetos de inventario: esquies (obligatorios) y bastones (opcionales: sin
// bastones no te podes impulsar bien en el plano)
// ----------------------------------------------------------------------------
class CfgWeapons
{
    class ACE_ItemCore;
    class CBA_MiscItem_ItemInfo;

    class RIP_Skis: ACE_ItemCore
    {
        author = "Roul";
        scope = 2;
        scopeArsenal = 2;
        displayName = "$STR_RIP_SKI_Skis";
        descriptionShort = "$STR_RIP_SKI_SkisDesc";
        picture = "\rip_ski\ui\rip_ski_skis_ca.paa";
        model = "\rip_ski\models\rip_ski_ground.p3d";
        icon = "iconObject_circle";
        class ItemInfo: CBA_MiscItem_ItemInfo
        {
            mass = 90;
        };
        hiddenSelections[] = {"camo", "camo2"};
        hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_co.paa", "\rip_ski\data\rip_skipole_co.paa"};
    };
    class RIP_SkiPoles: ACE_ItemCore
    {
        author = "Roul";
        scope = 2;
        scopeArsenal = 2;
        displayName = "$STR_RIP_SKI_Poles";
        descriptionShort = "$STR_RIP_SKI_PolesDesc";
        picture = "\rip_ski\ui\rip_ski_poles_ca.paa";
        model = "\rip_ski\models\rip_skipole_ground.p3d";
        icon = "iconObject_circle";
        class ItemInfo: CBA_MiscItem_ItemInfo
        {
            mass = 15;
        };
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\rip_ski\data\rip_skipole_co.paa"};
    };
    // Variantes de color (se pueden combinar esquies de un color con bastones de otro)
    class RIP_Skis_Black: RIP_Skis
    {
        displayName = "$STR_RIP_SKI_Skis_Black";
        picture = "\rip_ski\ui\rip_ski_skis_black_ca.paa";
        hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_black_co.paa", "\rip_ski\data\rip_skipole_black_co.paa"};
    };
    class RIP_SkiPoles_Black: RIP_SkiPoles
    {
        displayName = "$STR_RIP_SKI_Poles_Black";
        picture = "\rip_ski\ui\rip_ski_poles_black_ca.paa";
        hiddenSelectionsTextures[] = {"\rip_ski\data\rip_skipole_black_co.paa"};
    };
    class RIP_Skis_White: RIP_Skis
    {
        displayName = "$STR_RIP_SKI_Skis_White";
        picture = "\rip_ski\ui\rip_ski_skis_white_ca.paa";
        hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_white_co.paa", "\rip_ski\data\rip_skipole_white_co.paa"};
    };
    class RIP_SkiPoles_White: RIP_SkiPoles
    {
        displayName = "$STR_RIP_SKI_Poles_White";
        picture = "\rip_ski\ui\rip_ski_poles_white_ca.paa";
        hiddenSelectionsTextures[] = {"\rip_ski\data\rip_skipole_white_co.paa"};
    };
    class RIP_Skis_M81: RIP_Skis
    {
        displayName = "$STR_RIP_SKI_Skis_M81";
        picture = "\rip_ski\ui\rip_ski_skis_m81_ca.paa";
        hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_m81_co.paa", "\rip_ski\data\rip_skipole_m81_co.paa"};
    };
    class RIP_SkiPoles_M81: RIP_SkiPoles
    {
        displayName = "$STR_RIP_SKI_Poles_M81";
        picture = "\rip_ski\ui\rip_ski_poles_m81_ca.paa";
        hiddenSelectionsTextures[] = {"\rip_ski\data\rip_skipole_m81_co.paa"};
    };
    class RIP_Skis_Snow: RIP_Skis
    {
        displayName = "$STR_RIP_SKI_Skis_Snow";
        picture = "\rip_ski\ui\rip_ski_skis_snow_ca.paa";
        hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_snow_co.paa", "\rip_ski\data\rip_skipole_snow_co.paa"};
    };
    class RIP_SkiPoles_Snow: RIP_SkiPoles
    {
        displayName = "$STR_RIP_SKI_Poles_Snow";
        picture = "\rip_ski\ui\rip_ski_poles_snow_ca.paa";
        hiddenSelectionsTextures[] = {"\rip_ski\data\rip_skipole_snow_co.paa"};
    };
    class RIP_Skis_Wood: RIP_Skis
    {
        displayName = "$STR_RIP_SKI_Skis_Wood";
        picture = "\rip_ski\ui\rip_ski_skis_wood_ca.paa";
        hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_wood_co.paa", "\rip_ski\data\rip_skipole_wood_co.paa"};
    };
    class RIP_SkiPoles_Wood: RIP_SkiPoles
    {
        displayName = "$STR_RIP_SKI_Poles_Wood";
        picture = "\rip_ski\ui\rip_ski_poles_wood_ca.paa";
        hiddenSelectionsTextures[] = {"\rip_ski\data\rip_skipole_wood_co.paa"};
    };
};

class CfgVehicles
{
    class Item_Base_F;
    class NonStrategic;
    class Box_NATO_Equip_F;

    // Para poner en el editor / Zeus tirados en el piso
    class Item_RIP_Skis: Item_Base_F
    {
        author = "Roul";
        scope = 2;
        scopeCurator = 2;
        displayName = "$STR_RIP_SKI_Skis";
        vehicleClass = "Items";
        editorCategory = "EdCat_Equipment";
        editorSubcategory = "EdSubcat_InventoryItems";
        class TransportItems
        {
            class RIP_Skis
            {
                name = "RIP_Skis";
                count = 1;
            };
        };
    };
    class Item_RIP_SkiPoles: Item_Base_F
    {
        author = "Roul";
        scope = 2;
        scopeCurator = 2;
        displayName = "$STR_RIP_SKI_Poles";
        vehicleClass = "Items";
        editorCategory = "EdCat_Equipment";
        editorSubcategory = "EdSubcat_InventoryItems";
        class TransportItems
        {
            class RIP_SkiPoles
            {
                name = "RIP_SkiPoles";
                count = 1;
            };
        };
    };

    class Item_RIP_Skis_Black: Item_RIP_Skis
    {
        displayName = "$STR_RIP_SKI_Skis_Black";
        class TransportItems
        {
            class RIP_Skis_Black
            {
                name = "RIP_Skis_Black";
                count = 1;
            };
        };
    };
    class Item_RIP_SkiPoles_Black: Item_RIP_SkiPoles
    {
        displayName = "$STR_RIP_SKI_Poles_Black";
        class TransportItems
        {
            class RIP_SkiPoles_Black
            {
                name = "RIP_SkiPoles_Black";
                count = 1;
            };
        };
    };
    class Item_RIP_Skis_White: Item_RIP_Skis
    {
        displayName = "$STR_RIP_SKI_Skis_White";
        class TransportItems
        {
            class RIP_Skis_White
            {
                name = "RIP_Skis_White";
                count = 1;
            };
        };
    };
    class Item_RIP_SkiPoles_White: Item_RIP_SkiPoles
    {
        displayName = "$STR_RIP_SKI_Poles_White";
        class TransportItems
        {
            class RIP_SkiPoles_White
            {
                name = "RIP_SkiPoles_White";
                count = 1;
            };
        };
    };
    class Item_RIP_Skis_M81: Item_RIP_Skis
    {
        displayName = "$STR_RIP_SKI_Skis_M81";
        class TransportItems
        {
            class RIP_Skis_M81
            {
                name = "RIP_Skis_M81";
                count = 1;
            };
        };
    };
    class Item_RIP_SkiPoles_M81: Item_RIP_SkiPoles
    {
        displayName = "$STR_RIP_SKI_Poles_M81";
        class TransportItems
        {
            class RIP_SkiPoles_M81
            {
                name = "RIP_SkiPoles_M81";
                count = 1;
            };
        };
    };
    class Item_RIP_Skis_Snow: Item_RIP_Skis
    {
        displayName = "$STR_RIP_SKI_Skis_Snow";
        class TransportItems
        {
            class RIP_Skis_Snow
            {
                name = "RIP_Skis_Snow";
                count = 1;
            };
        };
    };
    class Item_RIP_SkiPoles_Snow: Item_RIP_SkiPoles
    {
        displayName = "$STR_RIP_SKI_Poles_Snow";
        class TransportItems
        {
            class RIP_SkiPoles_Snow
            {
                name = "RIP_SkiPoles_Snow";
                count = 1;
            };
        };
    };
    class Item_RIP_Skis_Wood: Item_RIP_Skis
    {
        displayName = "$STR_RIP_SKI_Skis_Wood";
        class TransportItems
        {
            class RIP_Skis_Wood
            {
                name = "RIP_Skis_Wood";
                count = 1;
            };
        };
    };
    class Item_RIP_SkiPoles_Wood: Item_RIP_SkiPoles
    {
        displayName = "$STR_RIP_SKI_Poles_Wood";
        class TransportItems
        {
            class RIP_SkiPoles_Wood
            {
                name = "RIP_SkiPoles_Wood";
                count = 1;
            };
        };
    };

    // Caja con 6 equipos completos (RIP) y uno de cada color
    class RIP_SKI_Box: Box_NATO_Equip_F
    {
        author = "Roul";
        scope = 2;
        scopeCurator = 2;
        displayName = "$STR_RIP_SKI_Box";
        editorCategory = "EdCat_Supplies";
        editorSubcategory = "RIP_TR_Sub";
        class TransportItems
        {
            class RIP_Skis
            {
                name = "RIP_Skis";
                count = 6;
            };
            class RIP_SkiPoles
            {
                name = "RIP_SkiPoles";
                count = 6;
            };
            class RIP_Skis_Black
            {
                name = "RIP_Skis_Black";
                count = 1;
            };
            class RIP_SkiPoles_Black
            {
                name = "RIP_SkiPoles_Black";
                count = 1;
            };
            class RIP_Skis_White
            {
                name = "RIP_Skis_White";
                count = 1;
            };
            class RIP_SkiPoles_White
            {
                name = "RIP_SkiPoles_White";
                count = 1;
            };
            class RIP_Skis_M81
            {
                name = "RIP_Skis_M81";
                count = 1;
            };
            class RIP_SkiPoles_M81
            {
                name = "RIP_SkiPoles_M81";
                count = 1;
            };
            class RIP_Skis_Snow
            {
                name = "RIP_Skis_Snow";
                count = 1;
            };
            class RIP_SkiPoles_Snow
            {
                name = "RIP_SkiPoles_Snow";
                count = 1;
            };
            class RIP_Skis_Wood
            {
                name = "RIP_Skis_Wood";
                count = 1;
            };
            class RIP_SkiPoles_Wood
            {
                name = "RIP_SkiPoles_Wood";
                count = 1;
            };
        };
        class TransportMagazines {};
        class TransportWeapons {};
        class TransportBackpacks {};
    };

    // Lo que se ve en los pies y en las manos (los crea cada cliente, local, sin colision)
    class RIP_SKI_SkiProp: NonStrategic
    {
        author = "Roul";
        scope = 1;
        scopeCurator = 0;
        displayName = "$STR_RIP_SKI_Skis";
        model = "\rip_ski\models\rip_ski.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_co.paa"};
        destrType = "DestructNo";
        armor = 1000;
        mapSize = 0.5;
    };
    class RIP_SKI_PoleProp: RIP_SKI_SkiProp
    {
        displayName = "$STR_RIP_SKI_Poles";
        model = "\rip_ski\models\rip_skipole.p3d";
        hiddenSelectionsTextures[] = {"\rip_ski\data\rip_skipole_co.paa"};
    };
    // Ancla invisible pegada al hueso de la mano (como RIP_Anchor de RIP Flags)
    class RIP_SKI_Anchor: RIP_SKI_SkiProp
    {
        displayName = "";
        model = "\A3\Weapons_f\empty.p3d";
        hiddenSelections[] = {};
        hiddenSelectionsTextures[] = {};
    };
};

// Sonido de deslizamiento (tres intensidades segun la velocidad)
class CfgSounds
{
    class RIP_SKI_Slide1
    {
        name = "";
        sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg", 0.7, 0.9, 50};
        titles[] = {};
    };
    class RIP_SKI_Slide2
    {
        name = "";
        sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg", 1.2, 1.0, 70};
        titles[] = {};
    };
    class RIP_SKI_Slide3
    {
        name = "";
        sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg", 1.9, 1.12, 90};
        titles[] = {};
    };
};

// Posturas: parado con rodillas flexionadas, y en "huevo" (Shift) para ir mas rapido.
// Las teclas de movimiento no mueven al personaje: el deslizamiento lo hace el script.
class CfgMovesBasic
{
    class ManActions
    {
        RIP_SKI_Stance = "RIP_SKI_Stance";
        RIP_SKI_Tuck = "RIP_SKI_Tuck";
        RIP_SKI_Push = "RIP_SKI_Push";
    };
    class Actions
    {
        class NoActions;
        class RIP_SKI_Actions: NoActions
        {
            stop = "RIP_SKI_Stance";
            default = "RIP_SKI_Stance";
            StopRelaxed = "RIP_SKI_Stance";
            Stand = "RIP_SKI_Stance";
            Unconscious = "Unconscious";
            turnSpeed = 0;
            limitFast = 1;
            useFastMove = 0;
        };
    };
};
class CfgMovesMaleSdr: CfgMovesBasic
{
    class States
    {
        class AmovPercMstpSnonWnonDnon;
        class RIP_SKI_Stance: AmovPercMstpSnonWnonDnon
        {
            file = "\rip_ski\anims\rip_ski_stance.rtm";
            actions = "RIP_SKI_Actions";
            looped = 1;
            speed = 0.5;
            duty = -0.5;
            interpolationSpeed = 3;
            disableWeapons = 1;
            disableWeaponsLong = 1;
            enableOptics = 0;
            showWeaponAim = 0;
            canPullTrigger = 0;
            weaponIK = 0;
            leftHandIKCurve[] = {};
            rightHandIKCurve[] = {};
            leftHandIKBeg = 0;
            leftHandIKEnd = 0;
            rightHandIKBeg = 0;
            rightHandIKEnd = 0;
            variantsPlayer[] = {};
            variantsAI[] = {};
            equivalentTo = "RIP_SKI_Stance";
            ConnectTo[] = {"RIP_SKI_Tuck", 0.1, "RIP_SKI_Push", 0.1};
            InterpolateTo[] = {"RIP_SKI_Tuck", 0.1, "RIP_SKI_Push", 0.1, "Unconscious", 0.1, "AmovPercMstpSnonWnonDnon", 0.2, "AmovPpneMstpSnonWnonDnon", 0.2};
        };
        class RIP_SKI_Tuck: RIP_SKI_Stance
        {
            file = "\rip_ski\anims\rip_ski_tuck.rtm";
            equivalentTo = "RIP_SKI_Tuck";
            interpolationSpeed = 2.5;
            ConnectTo[] = {"RIP_SKI_Stance", 0.1, "RIP_SKI_Push", 0.1};
            InterpolateTo[] = {"RIP_SKI_Stance", 0.1, "RIP_SKI_Push", 0.1, "Unconscious", 0.1, "AmovPercMstpSnonWnonDnon", 0.2, "AmovPpneMstpSnonWnonDnon", 0.2};
        };
        // Impulso con los dos bastones (W): ciclo de ~1.1 s
        class RIP_SKI_Push: RIP_SKI_Stance
        {
            file = "\rip_ski\anims\rip_ski_push.rtm";
            equivalentTo = "RIP_SKI_Push";
            speed = 0.9;
            interpolationSpeed = 4;
            ConnectTo[] = {"RIP_SKI_Stance", 0.1, "RIP_SKI_Tuck", 0.1};
            InterpolateTo[] = {"RIP_SKI_Stance", 0.1, "RIP_SKI_Tuck", 0.1, "Unconscious", 0.1, "AmovPercMstpSnonWnonDnon", 0.2, "AmovPpneMstpSnonWnonDnon", 0.2};
        };
    };
};

class Extended_PreInit_EventHandlers
{
    class RIP_SKI_preInit
    {
        init = "call compile preprocessFileLineNumbers '\rip_ski\XEH_preInit.sqf'";
    };
};

class Extended_PostInit_EventHandlers
{
    class RIP_SKI_postInit
    {
        init = "call compile preprocessFileLineNumbers '\rip_ski\XEH_postInit.sqf'";
    };
};
