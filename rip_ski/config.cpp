////////////////////////////////////////////////////////////////////
//DeRap: config.bin
//Produced from mikero's Dos Tools Dll version 10.13
//https://mikero.bytex.digital/Downloads
//'now' is Mon Dec 14 18:09:58 2026 : 'file' last modified on Thu Dec 10 03:29:57 2026
////////////////////////////////////////////////////////////////////

#define _ARMA_

class CfgPatches
{
	class rip_ski
	{
		name = "RIP - Esquies";
		author = "Roul";
		units[] = {"Item_RIP_Skis","Item_RIP_SkiPoles","Item_RIP_Skis_Black","Item_RIP_SkiPoles_Black","Item_RIP_Skis_White","Item_RIP_SkiPoles_White","Item_RIP_Skis_M81","Item_RIP_SkiPoles_M81","Item_RIP_Skis_Snow","Item_RIP_SkiPoles_Snow","Item_RIP_Skis_Wood","Item_RIP_SkiPoles_Wood","RIP_SKI_Box","RIP_SKI_PropSki","RIP_SKI_PropPole","RIP_SKI_PropSki_Black","RIP_SKI_PropPole_Black","RIP_SKI_PropSki_White","RIP_SKI_PropPole_White","RIP_SKI_PropSki_M81","RIP_SKI_PropPole_M81","RIP_SKI_PropSki_Snow","RIP_SKI_PropPole_Snow","RIP_SKI_PropSki_Wood","RIP_SKI_PropPole_Wood"};
		weapons[] = {"RIP_Skis","RIP_SkiPoles","RIP_Skis_Black","RIP_SkiPoles_Black","RIP_Skis_White","RIP_SkiPoles_White","RIP_Skis_M81","RIP_SkiPoles_M81","RIP_Skis_Snow","RIP_SkiPoles_Snow","RIP_Skis_Wood","RIP_SkiPoles_Wood"};
		requiredVersion = 2.1;
		requiredAddons[] = {"A3_Data_F_Decade_Loadorder","3DEN","cba_main","ace_common","ace_interact_menu"};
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
			class isSnow{};
			class canStart{};
			class start{};
			class begin{};
			class stop{};
			class crash{};
			class pfh{};
			class addProps{};
			class attachPoles{};
			class attachSkis{};
			class footHeight{};
			class hud{};
			class setDamage{};
			class rideHeight{};
			class findGear{};
			class gunStow{};
			class gunRestore{};
			class physicsInit{};
			class aiForce{};
			class aiStart{};
			class aiPfh{};
			class simStep{};
			class zeusModule{};
			class sledStart{};
			class sledStop{};
			class carrier{};
			class place{};
			class removeProps{};
			class visualsLoop{};
			class visualsFrame{};
			class addActions{};
			class toggle{};
			class gunToggle{};
			class rest{};
			class restPoles{};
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
		hiddenSelections[] = {"camo","camo2"};
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_co.paa","\rip_ski\data\rip_skipole_co.paa"};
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
	class RIP_Skis_Black: RIP_Skis
	{
		displayName = "$STR_RIP_SKI_Skis_Black";
		picture = "\rip_ski\ui\rip_ski_skis_black_ca.paa";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_black_co.paa","\rip_ski\data\rip_skipole_black_co.paa"};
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
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_white_co.paa","\rip_ski\data\rip_skipole_white_co.paa"};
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
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_m81_co.paa","\rip_ski\data\rip_skipole_m81_co.paa"};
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
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_snow_co.paa","\rip_ski\data\rip_skipole_snow_co.paa"};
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
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_wood_co.paa","\rip_ski\data\rip_skipole_wood_co.paa"};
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
	class Bag_Base;
	class RIP_SKI_Bag_Base: Bag_Base
	{
		author = "Roul";
		scope = 1;
		scopeCurator = 0;
		scopeArsenal = 0;
		displayName = "$STR_RIP_SKI_Bag";
		picture = "\rip_ski\ui\rip_ski_set_ca.paa";
		model = "\rip_ski\models\rip_ski_pack.p3d";
		maximumLoad = 160;
		mass = 80;
		hiddenSelections[] = {"camo","camo1","camo2"};
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_co.paa","\rip_ski\data\rip_skipole_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_co.paa";
	};
	class RIP_SKI_Pack_Base: RIP_SKI_Bag_Base
	{
		displayName = "$STR_RIP_SKI_Pack";
		picture = "\rip_ski\ui\rip_ski_pack_ca.paa";
		model = "\rip_ski\models\rip_ski_pack.p3d";
		maximumLoad = 200;
		mass = 80;
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_co.paa","\rip_ski\data\rip_skipole_co.paa"};
	};
	class RIP_SKI_Pack3_Base: RIP_SKI_Pack_Base
	{
		displayName = "$STR_RIP_SKI_Pack3";
		picture = "\rip_ski\ui\rip_ski_pack3_ca.paa";
		model = "\rip_ski\models\rip_ski_pack3.p3d";
		maximumLoad = 160;
		mass = 70;
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_co.paa","\rip_ski\data\rip_skipole_co.paa"};
	};
	class RIP_SKI_Pack_Rip_Rip: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_rip_rip";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_co.paa","\rip_ski\data\rip_skipole_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_co.paa";
	};
	class RIP_SKI_Pack_Rip_Black: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_rip_black";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_co.paa","\rip_ski\data\rip_skipole_black_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_black_co.paa";
	};
	class RIP_SKI_Pack_Rip_White: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_rip_white";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_co.paa","\rip_ski\data\rip_skipole_white_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_white_co.paa";
	};
	class RIP_SKI_Pack_Rip_M81: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_rip_m81";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_co.paa","\rip_ski\data\rip_skipole_m81_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_m81_co.paa";
	};
	class RIP_SKI_Pack_Rip_Snow: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_rip_snow";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_co.paa","\rip_ski\data\rip_skipole_snow_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_snow_co.paa";
	};
	class RIP_SKI_Pack_Rip_Wood: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_rip_wood";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_co.paa","\rip_ski\data\rip_skipole_wood_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_wood_co.paa";
	};
	class RIP_SKI_Pack_Rip_None: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_rip_none";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_co.paa",""};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_co.paa";
		RIP_SKI_poleTex = "";
	};
	class RIP_SKI_Pack_Black_Rip: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_black_rip";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_black_co.paa","\rip_ski\data\rip_skipole_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_black_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_co.paa";
	};
	class RIP_SKI_Pack_Black_Black: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_black_black";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_black_co.paa","\rip_ski\data\rip_skipole_black_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_black_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_black_co.paa";
	};
	class RIP_SKI_Pack_Black_White: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_black_white";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_black_co.paa","\rip_ski\data\rip_skipole_white_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_black_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_white_co.paa";
	};
	class RIP_SKI_Pack_Black_M81: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_black_m81";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_black_co.paa","\rip_ski\data\rip_skipole_m81_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_black_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_m81_co.paa";
	};
	class RIP_SKI_Pack_Black_Snow: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_black_snow";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_black_co.paa","\rip_ski\data\rip_skipole_snow_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_black_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_snow_co.paa";
	};
	class RIP_SKI_Pack_Black_Wood: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_black_wood";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_black_co.paa","\rip_ski\data\rip_skipole_wood_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_black_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_wood_co.paa";
	};
	class RIP_SKI_Pack_Black_None: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_black_none";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_black_co.paa",""};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_black_co.paa";
		RIP_SKI_poleTex = "";
	};
	class RIP_SKI_Pack_White_Rip: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_white_rip";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_white_co.paa","\rip_ski\data\rip_skipole_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_white_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_co.paa";
	};
	class RIP_SKI_Pack_White_Black: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_white_black";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_white_co.paa","\rip_ski\data\rip_skipole_black_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_white_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_black_co.paa";
	};
	class RIP_SKI_Pack_White_White: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_white_white";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_white_co.paa","\rip_ski\data\rip_skipole_white_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_white_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_white_co.paa";
	};
	class RIP_SKI_Pack_White_M81: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_white_m81";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_white_co.paa","\rip_ski\data\rip_skipole_m81_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_white_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_m81_co.paa";
	};
	class RIP_SKI_Pack_White_Snow: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_white_snow";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_white_co.paa","\rip_ski\data\rip_skipole_snow_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_white_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_snow_co.paa";
	};
	class RIP_SKI_Pack_White_Wood: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_white_wood";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_white_co.paa","\rip_ski\data\rip_skipole_wood_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_white_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_wood_co.paa";
	};
	class RIP_SKI_Pack_White_None: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_white_none";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_white_co.paa",""};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_white_co.paa";
		RIP_SKI_poleTex = "";
	};
	class RIP_SKI_Pack_M81_Rip: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_m81_rip";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_m81_co.paa","\rip_ski\data\rip_skipole_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_m81_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_co.paa";
	};
	class RIP_SKI_Pack_M81_Black: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_m81_black";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_m81_co.paa","\rip_ski\data\rip_skipole_black_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_m81_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_black_co.paa";
	};
	class RIP_SKI_Pack_M81_White: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_m81_white";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_m81_co.paa","\rip_ski\data\rip_skipole_white_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_m81_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_white_co.paa";
	};
	class RIP_SKI_Pack_M81_M81: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_m81_m81";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_m81_co.paa","\rip_ski\data\rip_skipole_m81_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_m81_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_m81_co.paa";
	};
	class RIP_SKI_Pack_M81_Snow: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_m81_snow";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_m81_co.paa","\rip_ski\data\rip_skipole_snow_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_m81_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_snow_co.paa";
	};
	class RIP_SKI_Pack_M81_Wood: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_m81_wood";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_m81_co.paa","\rip_ski\data\rip_skipole_wood_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_m81_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_wood_co.paa";
	};
	class RIP_SKI_Pack_M81_None: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_m81_none";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_m81_co.paa",""};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_m81_co.paa";
		RIP_SKI_poleTex = "";
	};
	class RIP_SKI_Pack_Snow_Rip: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_snow_rip";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_snow_co.paa","\rip_ski\data\rip_skipole_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_snow_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_co.paa";
	};
	class RIP_SKI_Pack_Snow_Black: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_snow_black";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_snow_co.paa","\rip_ski\data\rip_skipole_black_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_snow_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_black_co.paa";
	};
	class RIP_SKI_Pack_Snow_White: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_snow_white";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_snow_co.paa","\rip_ski\data\rip_skipole_white_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_snow_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_white_co.paa";
	};
	class RIP_SKI_Pack_Snow_M81: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_snow_m81";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_snow_co.paa","\rip_ski\data\rip_skipole_m81_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_snow_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_m81_co.paa";
	};
	class RIP_SKI_Pack_Snow_Snow: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_snow_snow";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_snow_co.paa","\rip_ski\data\rip_skipole_snow_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_snow_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_snow_co.paa";
	};
	class RIP_SKI_Pack_Snow_Wood: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_snow_wood";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_snow_co.paa","\rip_ski\data\rip_skipole_wood_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_snow_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_wood_co.paa";
	};
	class RIP_SKI_Pack_Snow_None: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_snow_none";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_snow_co.paa",""};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_snow_co.paa";
		RIP_SKI_poleTex = "";
	};
	class RIP_SKI_Pack_Wood_Rip: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_wood_rip";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_wood_co.paa","\rip_ski\data\rip_skipole_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_wood_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_co.paa";
	};
	class RIP_SKI_Pack_Wood_Black: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_wood_black";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_wood_co.paa","\rip_ski\data\rip_skipole_black_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_wood_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_black_co.paa";
	};
	class RIP_SKI_Pack_Wood_White: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_wood_white";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_wood_co.paa","\rip_ski\data\rip_skipole_white_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_wood_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_white_co.paa";
	};
	class RIP_SKI_Pack_Wood_M81: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_wood_m81";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_wood_co.paa","\rip_ski\data\rip_skipole_m81_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_wood_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_m81_co.paa";
	};
	class RIP_SKI_Pack_Wood_Snow: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_wood_snow";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_wood_co.paa","\rip_ski\data\rip_skipole_snow_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_wood_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_snow_co.paa";
	};
	class RIP_SKI_Pack_Wood_Wood: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_wood_wood";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_wood_co.paa","\rip_ski\data\rip_skipole_wood_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_wood_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_wood_co.paa";
	};
	class RIP_SKI_Pack_Wood_None: RIP_SKI_Pack_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack_wood_none";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack_co.paa","\rip_ski\data\rip_ski_wood_co.paa",""};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_wood_co.paa";
		RIP_SKI_poleTex = "";
	};
	class RIP_SKI_Pack3_Rip_Rip: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_rip_rip";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_co.paa","\rip_ski\data\rip_skipole_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_co.paa";
	};
	class RIP_SKI_Pack3_Rip_Black: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_rip_black";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_co.paa","\rip_ski\data\rip_skipole_black_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_black_co.paa";
	};
	class RIP_SKI_Pack3_Rip_White: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_rip_white";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_co.paa","\rip_ski\data\rip_skipole_white_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_white_co.paa";
	};
	class RIP_SKI_Pack3_Rip_M81: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_rip_m81";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_co.paa","\rip_ski\data\rip_skipole_m81_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_m81_co.paa";
	};
	class RIP_SKI_Pack3_Rip_Snow: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_rip_snow";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_co.paa","\rip_ski\data\rip_skipole_snow_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_snow_co.paa";
	};
	class RIP_SKI_Pack3_Rip_Wood: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_rip_wood";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_co.paa","\rip_ski\data\rip_skipole_wood_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_wood_co.paa";
	};
	class RIP_SKI_Pack3_Rip_None: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_rip_none";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_co.paa",""};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_co.paa";
		RIP_SKI_poleTex = "";
	};
	class RIP_SKI_Pack3_Black_Rip: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_black_rip";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_black_co.paa","\rip_ski\data\rip_skipole_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_black_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_co.paa";
	};
	class RIP_SKI_Pack3_Black_Black: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_black_black";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_black_co.paa","\rip_ski\data\rip_skipole_black_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_black_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_black_co.paa";
	};
	class RIP_SKI_Pack3_Black_White: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_black_white";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_black_co.paa","\rip_ski\data\rip_skipole_white_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_black_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_white_co.paa";
	};
	class RIP_SKI_Pack3_Black_M81: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_black_m81";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_black_co.paa","\rip_ski\data\rip_skipole_m81_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_black_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_m81_co.paa";
	};
	class RIP_SKI_Pack3_Black_Snow: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_black_snow";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_black_co.paa","\rip_ski\data\rip_skipole_snow_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_black_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_snow_co.paa";
	};
	class RIP_SKI_Pack3_Black_Wood: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_black_wood";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_black_co.paa","\rip_ski\data\rip_skipole_wood_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_black_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_wood_co.paa";
	};
	class RIP_SKI_Pack3_Black_None: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_black_none";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_black_co.paa",""};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_black_co.paa";
		RIP_SKI_poleTex = "";
	};
	class RIP_SKI_Pack3_White_Rip: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_white_rip";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_white_co.paa","\rip_ski\data\rip_skipole_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_white_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_co.paa";
	};
	class RIP_SKI_Pack3_White_Black: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_white_black";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_white_co.paa","\rip_ski\data\rip_skipole_black_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_white_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_black_co.paa";
	};
	class RIP_SKI_Pack3_White_White: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_white_white";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_white_co.paa","\rip_ski\data\rip_skipole_white_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_white_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_white_co.paa";
	};
	class RIP_SKI_Pack3_White_M81: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_white_m81";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_white_co.paa","\rip_ski\data\rip_skipole_m81_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_white_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_m81_co.paa";
	};
	class RIP_SKI_Pack3_White_Snow: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_white_snow";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_white_co.paa","\rip_ski\data\rip_skipole_snow_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_white_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_snow_co.paa";
	};
	class RIP_SKI_Pack3_White_Wood: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_white_wood";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_white_co.paa","\rip_ski\data\rip_skipole_wood_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_white_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_wood_co.paa";
	};
	class RIP_SKI_Pack3_White_None: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_white_none";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_white_co.paa",""};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_white_co.paa";
		RIP_SKI_poleTex = "";
	};
	class RIP_SKI_Pack3_M81_Rip: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_m81_rip";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_m81_co.paa","\rip_ski\data\rip_skipole_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_m81_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_co.paa";
	};
	class RIP_SKI_Pack3_M81_Black: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_m81_black";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_m81_co.paa","\rip_ski\data\rip_skipole_black_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_m81_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_black_co.paa";
	};
	class RIP_SKI_Pack3_M81_White: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_m81_white";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_m81_co.paa","\rip_ski\data\rip_skipole_white_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_m81_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_white_co.paa";
	};
	class RIP_SKI_Pack3_M81_M81: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_m81_m81";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_m81_co.paa","\rip_ski\data\rip_skipole_m81_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_m81_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_m81_co.paa";
	};
	class RIP_SKI_Pack3_M81_Snow: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_m81_snow";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_m81_co.paa","\rip_ski\data\rip_skipole_snow_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_m81_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_snow_co.paa";
	};
	class RIP_SKI_Pack3_M81_Wood: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_m81_wood";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_m81_co.paa","\rip_ski\data\rip_skipole_wood_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_m81_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_wood_co.paa";
	};
	class RIP_SKI_Pack3_M81_None: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_m81_none";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_m81_co.paa",""};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_m81_co.paa";
		RIP_SKI_poleTex = "";
	};
	class RIP_SKI_Pack3_Snow_Rip: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_snow_rip";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_snow_co.paa","\rip_ski\data\rip_skipole_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_snow_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_co.paa";
	};
	class RIP_SKI_Pack3_Snow_Black: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_snow_black";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_snow_co.paa","\rip_ski\data\rip_skipole_black_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_snow_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_black_co.paa";
	};
	class RIP_SKI_Pack3_Snow_White: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_snow_white";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_snow_co.paa","\rip_ski\data\rip_skipole_white_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_snow_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_white_co.paa";
	};
	class RIP_SKI_Pack3_Snow_M81: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_snow_m81";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_snow_co.paa","\rip_ski\data\rip_skipole_m81_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_snow_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_m81_co.paa";
	};
	class RIP_SKI_Pack3_Snow_Snow: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_snow_snow";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_snow_co.paa","\rip_ski\data\rip_skipole_snow_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_snow_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_snow_co.paa";
	};
	class RIP_SKI_Pack3_Snow_Wood: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_snow_wood";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_snow_co.paa","\rip_ski\data\rip_skipole_wood_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_snow_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_wood_co.paa";
	};
	class RIP_SKI_Pack3_Snow_None: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_snow_none";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_snow_co.paa",""};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_snow_co.paa";
		RIP_SKI_poleTex = "";
	};
	class RIP_SKI_Pack3_Wood_Rip: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_wood_rip";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_wood_co.paa","\rip_ski\data\rip_skipole_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_wood_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_co.paa";
	};
	class RIP_SKI_Pack3_Wood_Black: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_wood_black";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_wood_co.paa","\rip_ski\data\rip_skipole_black_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_wood_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_black_co.paa";
	};
	class RIP_SKI_Pack3_Wood_White: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_wood_white";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_wood_co.paa","\rip_ski\data\rip_skipole_white_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_wood_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_white_co.paa";
	};
	class RIP_SKI_Pack3_Wood_M81: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_wood_m81";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_wood_co.paa","\rip_ski\data\rip_skipole_m81_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_wood_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_m81_co.paa";
	};
	class RIP_SKI_Pack3_Wood_Snow: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_wood_snow";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_wood_co.paa","\rip_ski\data\rip_skipole_snow_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_wood_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_snow_co.paa";
	};
	class RIP_SKI_Pack3_Wood_Wood: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_wood_wood";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_wood_co.paa","\rip_ski\data\rip_skipole_wood_co.paa"};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_wood_co.paa";
		RIP_SKI_poleTex = "\rip_ski\data\rip_skipole_wood_co.paa";
	};
	class RIP_SKI_Pack3_Wood_None: RIP_SKI_Pack3_Base
	{
		scope = 2;
		scopeCurator = 2;
		scopeArsenal = 2;
		displayName = "$STR_RIP_SKI_Pack3_wood_none";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_pack3_co.paa","\rip_ski\data\rip_ski_wood_co.paa",""};
		RIP_SKI_skiTex = "\rip_ski\data\rip_ski_wood_co.paa";
		RIP_SKI_poleTex = "";
	};
	class Quadbike_01_base_F;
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
		class TransportMagazines{};
		class TransportWeapons{};
		class TransportBackpacks{};
	};
	class RIP_SKI_PropSki: NonStrategic
	{
		author = "Roul";
		scope = 2;
		scopeCurator = 2;
		displayName = "$STR_RIP_SKI_PropSki";
		model = "\rip_ski\models\rip_ski_single.p3d";
		editorCategory = "EdCat_Things";
		editorSubcategory = "RIP_TR_Sub";
		vehicleClass = "Small_items";
		icon = "iconObject_1x2";
		hiddenSelections[] = {"camo"};
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_co.paa"};
		destrType = "DestructNo";
		armor = 1000;
		mapSize = 1.7;
	};
	class RIP_SKI_PropPole: RIP_SKI_PropSki
	{
		displayName = "$STR_RIP_SKI_PropPole";
		model = "\rip_ski\models\rip_skipole_single.p3d";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_skipole_co.paa"};
		mapSize = 1.3;
	};
	class RIP_SKI_PropSki_Black: RIP_SKI_PropSki
	{
		displayName = "$STR_RIP_SKI_PropSki_Black";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_black_co.paa"};
	};
	class RIP_SKI_PropPole_Black: RIP_SKI_PropPole
	{
		displayName = "$STR_RIP_SKI_PropPole_Black";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_skipole_black_co.paa"};
	};
	class RIP_SKI_PropSki_White: RIP_SKI_PropSki
	{
		displayName = "$STR_RIP_SKI_PropSki_White";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_white_co.paa"};
	};
	class RIP_SKI_PropPole_White: RIP_SKI_PropPole
	{
		displayName = "$STR_RIP_SKI_PropPole_White";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_skipole_white_co.paa"};
	};
	class RIP_SKI_PropSki_M81: RIP_SKI_PropSki
	{
		displayName = "$STR_RIP_SKI_PropSki_M81";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_m81_co.paa"};
	};
	class RIP_SKI_PropPole_M81: RIP_SKI_PropPole
	{
		displayName = "$STR_RIP_SKI_PropPole_M81";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_skipole_m81_co.paa"};
	};
	class RIP_SKI_PropSki_Snow: RIP_SKI_PropSki
	{
		displayName = "$STR_RIP_SKI_PropSki_Snow";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_snow_co.paa"};
	};
	class RIP_SKI_PropPole_Snow: RIP_SKI_PropPole
	{
		displayName = "$STR_RIP_SKI_PropPole_Snow";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_skipole_snow_co.paa"};
	};
	class RIP_SKI_PropSki_Wood: RIP_SKI_PropSki
	{
		displayName = "$STR_RIP_SKI_PropSki_Wood";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_wood_co.paa"};
	};
	class RIP_SKI_PropPole_Wood: RIP_SKI_PropPole
	{
		displayName = "$STR_RIP_SKI_PropPole_Wood";
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_skipole_wood_co.paa"};
	};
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
	class RIP_SKI_Sled: Quadbike_01_base_F
	{
		author = "Roul";
		scope = 1;
		scopeCurator = 0;
		side = 3;
		faction = "CIV_F";
		crew = "C_man_1";
		displayName = "$STR_RIP_SKI_Sled";
		model = "\rip_ski\models\rip_ski_sled.p3d";
		vehicleClass = "Car";
		mapSize = 1.5;
		fuelCapacity = 10000;
		fuelConsumptionRate = 0.0001;
		maxSpeed = 35;
		antiRollbarForceCoef = 60;
		antiRollbarForceLimit = 60;
		antiRollbarSpeedMin = 0;
		antiRollbarSpeedMax = 40;
		accelAidForceCoef = 0;
		accelAidForceYOffset = 0;
		dampersBumpCoef = 0.1;
		driverAction = "RIP_SKI_Drv";
		driverInAction = "RIP_SKI_Drv";
		getInAction = "RIP_SKI_Drv";
		getOutAction = "GetOutLow";
		memoryPointsGetInDriver = "pos driver";
		memoryPointsGetInDriverDir = "pos driver dir";
		getInRadius = 2.5;
		driverLeftHandAnimName = "";
		driverRightHandAnimName = "";
		driverLeftLegAnimName = "";
		driverRightLegAnimName = "";
		transportSoldier = 0;
		cargoProxyIndexes[] = {};
		hideWeaponsDriver = 1;
		class Turrets{};
		hiddenSelections[] = {"camo","camo2"};
		hiddenSelectionsTextures[] = {"\rip_ski\data\rip_ski_co.paa","\rip_ski\data\rip_skipole_co.paa"};
		class TextureSources{};
		textureList[] = {};
		animationList[] = {};
		class AnimationSources{};
		class Reflectors{};
		class Exhausts{};
		class HitPoints{};
		class Damage
		{
			tex[] = {};
			mat[] = {};
		};
		selectionBrakeLights = "";
		selectionBackLights = "";
		selectionDamage = "";
		armor = 500;
		damageResistance = 0.05;
		destrType = "DestructNo";
		class Sounds{};
		soundEngineOnInt[] = {"",0,1};
		soundEngineOnExt[] = {"",0,1};
		soundEngineOffInt[] = {"",0,1};
		soundEngineOffExt[] = {"",0,1};
		class TransportItems{};
		class TransportMagazines{};
		class TransportWeapons{};
		class TransportBackpacks{};
		transportMaxBackpacks = 0;
		ace_cargo_space = 0;
		ace_refuel_fuelCapacity = 0;
		class Wheels
		{
			class LF
			{
				boneName = "wheel_1_1_damper";
				steering = 1;
				side = "left";
				center = "wheel_1_1_axis";
				boundary = "wheel_1_1_bound";
				width = 0.12;
				mass = 10;
				MOI = 0.5;
				dampingRate = 0.5;
				dampingRateDamaged = 10;
				dampingRateDestroyed = 10000;
				maxBrakeTorque = 150;
				maxHandBrakeTorque = 0;
				suspTravelDirection[] = {0,-1,0};
				suspForceAppPointOffset = "wheel_1_1_axis";
				tireForceAppPointOffset = "wheel_1_1_axis";
				maxCompression = 0.06;
				maxDroop = 0.06;
				sprungMass = 80;
				springStrength = 26000;
				springDamperRate = 3600;
				longitudinalStiffnessPerUnitGravity = 3000;
				latStiffX = 20;
				latStiffY = 120;
				frictionVsSlipGraph[] = {{0,1},{0.5,1},{1,1}};
			};
			class LR: LF
			{
				boneName = "wheel_1_2_damper";
				steering = 0;
				center = "wheel_1_2_axis";
				boundary = "wheel_1_2_bound";
				suspForceAppPointOffset = "wheel_1_2_axis";
				tireForceAppPointOffset = "wheel_1_2_axis";
				maxHandBrakeTorque = 300;
			};
			class RF: LF
			{
				boneName = "wheel_2_1_damper";
				side = "right";
				center = "wheel_2_1_axis";
				boundary = "wheel_2_1_bound";
				suspForceAppPointOffset = "wheel_2_1_axis";
				tireForceAppPointOffset = "wheel_2_1_axis";
			};
			class RR: RF
			{
				boneName = "wheel_2_2_damper";
				steering = 0;
				center = "wheel_2_2_axis";
				boundary = "wheel_2_2_bound";
				suspForceAppPointOffset = "wheel_2_2_axis";
				tireForceAppPointOffset = "wheel_2_2_axis";
				maxHandBrakeTorque = 300;
			};
		};
	};
	class RIP_SKI_Carrier: RIP_SKI_Sled
	{
		displayName = "$STR_RIP_SKI_Carrier";
		hiddenSelectionsTextures[] = {"",""};
		getInRadius = 0;
		maxSpeed = 200;
		ace_dragging_canDrag = 0;
		ace_dragging_canCarry = 0;
		class CargoTurret;
		class Turrets: Turrets
		{
			class CargoTurret_01: CargoTurret
			{
				gunnerAction = "RIP_SKI_Gun";
				gunnerInAction = "RIP_SKI_Gun";
				memoryPointsGetInGunner = "pos driver";
				memoryPointsGetInGunnerDir = "pos driver dir";
				gunnerGetInAction = "";
				gunnerGetOutAction = "";
				getInRadius = 0;
				gunnerName = "$STR_RIP_SKI_Carrier";
				proxyIndex = 1;
				isPersonTurret = 1;
				canHideGunner = 0;
				allowLauncherIn = 0;
				allowLauncherOut = 0;
				showAsCargo = 0;
				dontCreateAI = 1;
				hasGunner = 0;
				ejectDeadGunner = 1;
				canEject = 0;
				hideWeaponsGunner = 0;
				minTurn = -45;
				maxTurn = 45;
				minElev = -40;
				maxElev = 45;
				initTurn = 0;
				initElev = 0;
			};
		};
		extCameraPosition[] = {0,1.5,-3.5};
	};
	class RIP_SKI_Anchor: RIP_SKI_SkiProp
	{
		displayName = "";
		model = "\A3\Weapons_f\empty.p3d";
		hiddenSelections[] = {};
		hiddenSelectionsTextures[] = {};
	};
};
class CfgSounds
{
	class RIP_SKI_Slide1_1
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",0.07,0.9,50};
		titles[] = {};
	};
	class RIP_SKI_Slide1_2
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",0.14,0.9,50};
		titles[] = {};
	};
	class RIP_SKI_Slide1_3
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",0.21,0.9,50};
		titles[] = {};
	};
	class RIP_SKI_Slide1_4
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",0.28,0.9,50};
		titles[] = {};
	};
	class RIP_SKI_Slide1_5
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",0.35,0.9,50};
		titles[] = {};
	};
	class RIP_SKI_Slide1_6
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",0.42,0.9,50};
		titles[] = {};
	};
	class RIP_SKI_Slide1_7
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",0.49,0.9,50};
		titles[] = {};
	};
	class RIP_SKI_Slide1_8
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",0.56,0.9,50};
		titles[] = {};
	};
	class RIP_SKI_Slide1_9
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",0.63,0.9,50};
		titles[] = {};
	};
	class RIP_SKI_Slide1_10
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",0.7,0.9,50};
		titles[] = {};
	};
	class RIP_SKI_Slide2_1
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",0.12,1,70};
		titles[] = {};
	};
	class RIP_SKI_Slide2_2
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",0.24,1,70};
		titles[] = {};
	};
	class RIP_SKI_Slide2_3
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",0.36,1,70};
		titles[] = {};
	};
	class RIP_SKI_Slide2_4
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",0.48,1,70};
		titles[] = {};
	};
	class RIP_SKI_Slide2_5
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",0.6,1,70};
		titles[] = {};
	};
	class RIP_SKI_Slide2_6
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",0.72,1,70};
		titles[] = {};
	};
	class RIP_SKI_Slide2_7
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",0.84,1,70};
		titles[] = {};
	};
	class RIP_SKI_Slide2_8
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",0.96,1,70};
		titles[] = {};
	};
	class RIP_SKI_Slide2_9
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",1.08,1,70};
		titles[] = {};
	};
	class RIP_SKI_Slide2_10
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",1.2,1,70};
		titles[] = {};
	};
	class RIP_SKI_Slide3_1
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",0.19,1.12,90};
		titles[] = {};
	};
	class RIP_SKI_Slide3_2
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",0.38,1.12,90};
		titles[] = {};
	};
	class RIP_SKI_Slide3_3
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",0.57,1.12,90};
		titles[] = {};
	};
	class RIP_SKI_Slide3_4
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",0.76,1.12,90};
		titles[] = {};
	};
	class RIP_SKI_Slide3_5
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",0.95,1.12,90};
		titles[] = {};
	};
	class RIP_SKI_Slide3_6
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",1.14,1.12,90};
		titles[] = {};
	};
	class RIP_SKI_Slide3_7
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",1.33,1.12,90};
		titles[] = {};
	};
	class RIP_SKI_Slide3_8
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",1.52,1.12,90};
		titles[] = {};
	};
	class RIP_SKI_Slide3_9
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",1.71,1.12,90};
		titles[] = {};
	};
	class RIP_SKI_Slide3_10
	{
		name = "";
		sound[] = {"\rip_ski\sounds\rip_ski_slide.ogg",1.9,1.12,90};
		titles[] = {};
	};
};
class CfgMovesBasic
{
	class ManActions
	{
		RIP_SKI_Stance = "RIP_SKI_Stance";
		RIP_SKI_Tuck = "RIP_SKI_Tuck";
		RIP_SKI_Push = "RIP_SKI_Push";
		RIP_SKI_Drv = "RIP_SKI_Drv";
		RIP_SKI_Gun = "RIP_SKI_Gun";
		RIP_SKI_GunKneel = "RIP_SKI_GunKneel";
		RIP_SKI_GunRest = "RIP_SKI_GunRest";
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
		class RifleStandActions;
		class RIP_SKI_FFVActions: RifleStandActions
		{
			AdjustF = "";
			AdjustB = "";
			AdjustL = "";
			AdjustR = "";
			AdjustLF = "";
			AdjustLB = "";
			AdjustRB = "";
			AdjustRF = "";
			agonyStart = "";
			agonyStop = "";
			medicStop = "";
			medicStart = "";
			medicStartUp = "";
			medicStartRightSide = "";
			GestureAgonyCargo = "";
			grabCarry = "";
			grabCarried = "";
			grabDrag = "";
			grabDragged = "";
			carriedStill = "";
			released = "";
			releasedBad = "";
			TurnL = "";
			TurnR = "";
			TurnLRelaxed = "";
			TurnRRelaxed = "";
			ReloadMagazine = "";
			ReloadMGun = "";
			ReloadRPG = "ReloadRPG";
			ReloadMortar = "";
			WalkF = "";
			WalkLF = "";
			WalkRF = "";
			WalkL = "";
			WalkR = "";
			WalkLB = "";
			WalkRB = "";
			WalkB = "";
			PlayerWalkF = "";
			PlayerWalkLF = "";
			PlayerWalkRF = "";
			PlayerWalkL = "";
			PlayerWalkR = "";
			PlayerWalkLB = "";
			PlayerWalkRB = "";
			PlayerWalkB = "";
			SlowF = "";
			SlowLF = "";
			SlowRF = "";
			SlowL = "";
			SlowR = "";
			SlowLB = "";
			SlowRB = "";
			SlowB = "";
			PlayerSlowF = "";
			PlayerSlowLF = "";
			PlayerSlowRF = "";
			PlayerSlowL = "";
			PlayerSlowR = "";
			PlayerSlowLB = "";
			PlayerSlowRB = "";
			PlayerSlowB = "";
			FastF = "";
			FastLF = "";
			FastRF = "";
			FastL = "";
			FastR = "";
			FastLB = "";
			FastRB = "";
			FastB = "";
			TactF = "";
			TactLF = "";
			TactRF = "";
			TactL = "";
			TactR = "";
			TactLB = "";
			TactRB = "";
			TactB = "";
			PlayerTactF = "";
			PlayerTactLF = "";
			PlayerTactRF = "";
			PlayerTactL = "";
			PlayerTactR = "";
			PlayerTactLB = "";
			PlayerTactRB = "";
			PlayerTactB = "";
			EvasiveLeft = "";
			EvasiveRight = "";
			startSwim = "";
			surfaceSwim = "";
			bottomSwim = "";
			StopSwim = "";
			startDive = "";
			SurfaceDive = "";
			BottomDive = "";
			StopDive = "";
			Down = "";
			Up = "";
			PlayerStand = "";
			PlayerCrouch = "";
			PlayerProne = "";
			Lying = "";
			Stand = "";
			Combat = "";
			Crouch = "";
			CanNotMove = "";
			Civil = "";
			CivilLying = "";
			FireNotPossible = "";
			WeaponOn = "";
			WeaponOff = "";
			JumpOff = "";
			StrokeFist = "";
			StrokeGun = "";
			SitDown = "";
			Salute = "";
			saluteOff = "";
			GetOver = "";
			Diary = "";
			Surrender = "";
			Gear = "";
			BinocOn = "";
			BinocOff = "";
			PutDown = "";
			PutDownEnd = "";
			Medic = "";
			MedicOther = "";
			Treated = "";
			LadderOnDown = "";
			LadderOnUp = "";
			LadderOff = "";
			LadderOffTop = "";
			LadderOffBottom = "";
			SecondaryWeapon = "";
			Binoculars = "";
			upDegree = "ManPosCombat";
			stop = "RIP_SKI_Gun";
			stopRelaxed = "RIP_SKI_Gun";
			default = "RIP_SKI_Gun";
			PrimaryWeapon = "RIP_SKI_Gun";
			HandGunOn = "";
			die = "Unconscious";
			Unconscious = "Unconscious";
		};
		class RIP_SKI_FFVRestActions: RIP_SKI_FFVActions
		{
			stop = "RIP_SKI_GunRest";
			stopRelaxed = "RIP_SKI_GunRest";
			default = "RIP_SKI_GunRest";
			PrimaryWeapon = "RIP_SKI_GunRest";
		};
		class RIP_SKI_FFVKneelActions: RIP_SKI_FFVActions
		{
			upDegree = "ManPosCrouch";
			stop = "RIP_SKI_GunKneel";
			stopRelaxed = "RIP_SKI_GunKneel";
			default = "RIP_SKI_GunKneel";
			PrimaryWeapon = "RIP_SKI_GunKneel";
		};
	};
};
class CfgMovesMaleSdr: CfgMovesBasic
{
	class States
	{
		class AmovPercMstpSnonWnonDnon;
		class AmovPercMstpSrasWrflDnon;
		class AmovPknlMstpSrasWrflDnon;
		class Crew;
		class RIP_SKI_Drv: Crew
		{
			file = "\rip_ski\anims\rip_ski_drv.rtm";
			looped = 1;
			speed = 1;
			interpolationSpeed = 4;
			leftHandIKBeg = 0;
			leftHandIKEnd = 0;
			rightHandIKBeg = 0;
			rightHandIKEnd = 0;
			leftHandIKCurve[] = {0};
			rightHandIKCurve[] = {0};
			leftLegIKCurve[] = {0};
			rightLegIKCurve[] = {0};
			weaponIK = 0;
			enableDirectControl = 0;
			head = "headNo";
			aimingBody = "aimingNo";
			aiming = "aimingNo";
			legs = "legsNo";
			disableWeapons = 1;
			ConnectTo[] = {};
			InterpolateTo[] = {"Unconscious",0.1};
		};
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
			ConnectTo[] = {"RIP_SKI_Tuck",0.1,"RIP_SKI_Push",0.1};
			InterpolateTo[] = {"RIP_SKI_Tuck",0.1,"RIP_SKI_Push",0.1,"RIP_SKI_Gun",0.1,"Unconscious",0.1,"AmovPercMstpSnonWnonDnon",0.2,"AmovPpneMstpSnonWnonDnon",0.2};
		};
		class RIP_SKI_Tuck: RIP_SKI_Stance
		{
			file = "\rip_ski\anims\rip_ski_tuck.rtm";
			equivalentTo = "RIP_SKI_Tuck";
			interpolationSpeed = 2.5;
			ConnectTo[] = {"RIP_SKI_Stance",0.1,"RIP_SKI_Push",0.1};
			InterpolateTo[] = {"RIP_SKI_Stance",0.1,"RIP_SKI_Push",0.1,"Unconscious",0.1,"AmovPercMstpSnonWnonDnon",0.2,"AmovPpneMstpSnonWnonDnon",0.2};
		};
		class RIP_SKI_Gun: AmovPercMstpSrasWrflDnon
		{
			file = "\rip_ski\anims\rip_ski_gun.rtm";
			actions = "RIP_SKI_FFVActions";
			equivalentTo = "RIP_SKI_Gun";
			speed = 100000;
			enableOptics = 0;
			variantsPlayer[] = {};
			variantsAI[] = {};
			ConnectTo[] = {};
			InterpolateTo[] = {"Unconscious",0.1,"RIP_SKI_GunKneel",0.2,"RIP_SKI_GunRest",0.1};
		};
		class RIP_SKI_GunRest: RIP_SKI_Gun
		{
			actions = "RIP_SKI_FFVRestActions";
			equivalentTo = "RIP_SKI_GunRest";
			enableOptics = 1;
			InterpolateTo[] = {"Unconscious",0.1,"RIP_SKI_GunKneel",0.2,"RIP_SKI_Gun",0.1};
		};
		class RIP_SKI_GunKneel: AmovPknlMstpSrasWrflDnon
		{
			actions = "RIP_SKI_FFVKneelActions";
			equivalentTo = "RIP_SKI_GunKneel";
			enableOptics = 1;
			variantsPlayer[] = {};
			variantsAI[] = {};
			ConnectTo[] = {};
			InterpolateTo[] = {"Unconscious",0.1,"RIP_SKI_Gun",0.2,"RIP_SKI_GunRest",0.2};
		};
		class RIP_SKI_Push: RIP_SKI_Stance
		{
			file = "\rip_ski\anims\rip_ski_push.rtm";
			equivalentTo = "RIP_SKI_Push";
			speed = 0.9;
			interpolationSpeed = 4;
			ConnectTo[] = {"RIP_SKI_Stance",0.1,"RIP_SKI_Tuck",0.1};
			InterpolateTo[] = {"RIP_SKI_Stance",0.1,"RIP_SKI_Tuck",0.1,"Unconscious",0.1,"AmovPercMstpSnonWnonDnon",0.2,"AmovPpneMstpSnonWnonDnon",0.2};
		};
	};
};
class Cfg3DEN
{
	class Object
	{
		class AttributeCategories
		{
			class RIP_SKI_Attributes
			{
				displayName = "$STR_RIP_SKI_Cat";
				collapsed = 1;
				class Attributes
				{
					class RIP_SKI_onSkis
					{
						displayName = "$STR_RIP_SKI_AttrOn";
						tooltip = "$STR_RIP_SKI_AttrOnTip";
						property = "RIP_SKI_onSkis";
						control = "Checkbox";
						expression = "if (_value) then {[_this] call RIP_SKI_fnc_aiForce}";
						defaultValue = "false";
						condition = "objectBrain";
						typeName = "BOOL";
					};
					class RIP_SKI_mode
					{
						displayName = "$STR_RIP_SKI_AttrMode";
						tooltip = "$STR_RIP_SKI_AttrModeTip";
						property = "RIP_SKI_mode";
						control = "Combo";
						expression = "_this setVariable ['RIP_SKI_mode', _value, true]";
						defaultValue = "0";
						condition = "objectBrain";
						typeName = "NUMBER";
						class Values
						{
							class M0
							{
								name = "$STR_RIP_SKI_ModeSkier";
								value = 0;
							};
							class M1
							{
								name = "$STR_RIP_SKI_ModeSled";
								value = 1;
							};
						};
					};
					class RIP_SKI_color
					{
						displayName = "$STR_RIP_SKI_AttrColor";
						tooltip = "$STR_RIP_SKI_AttrColorTip";
						property = "RIP_SKI_color";
						control = "Combo";
						expression = "_this setVariable ['RIP_SKI_color', _value, true]";
						defaultValue = "0";
						condition = "objectBrain";
						typeName = "NUMBER";
						class Values
						{
							class C0
							{
								name = "$STR_RIP_SKI_ColRip";
								value = 0;
							};
							class C1
							{
								name = "$STR_RIP_SKI_ColBlack";
								value = 1;
							};
							class C2
							{
								name = "$STR_RIP_SKI_ColWhite";
								value = 2;
							};
							class C3
							{
								name = "$STR_RIP_SKI_ColM81";
								value = 3;
							};
							class C4
							{
								name = "$STR_RIP_SKI_ColSnow";
								value = 4;
							};
							class C5
							{
								name = "$STR_RIP_SKI_ColWood";
								value = 5;
							};
							class C6
							{
								name = "$STR_RIP_SKI_ColRandom";
								value = -1;
							};
						};
					};
				};
			};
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
class XtdGearModels
{
	class CfgVehicles
	{
		class RIP_SKI_Pack
		{
			label = "$STR_RIP_SKI_Pack";
			author = "Roul";
			options[] = {"skis","poles"};
			class skis
			{
				label = "$STR_RIP_SKI_AX_Skis";
				changeingame = 0;
				alwaysSelectable = 1;
				values[] = {"rip","black","white","m81","snow","wood"};
				class rip
				{
					label = "$STR_RIP_SKI_ColRip";
				};
				class black
				{
					label = "$STR_RIP_SKI_ColBlack";
				};
				class white
				{
					label = "$STR_RIP_SKI_ColWhite";
				};
				class m81
				{
					label = "$STR_RIP_SKI_ColM81";
				};
				class snow
				{
					label = "$STR_RIP_SKI_ColSnow";
				};
				class wood
				{
					label = "$STR_RIP_SKI_ColWood";
				};
			};
			class poles
			{
				label = "$STR_RIP_SKI_AX_Poles";
				changeingame = 0;
				alwaysSelectable = 1;
				values[] = {"rip","black","white","m81","snow","wood","none"};
				class rip
				{
					label = "$STR_RIP_SKI_ColRip";
				};
				class black
				{
					label = "$STR_RIP_SKI_ColBlack";
				};
				class white
				{
					label = "$STR_RIP_SKI_ColWhite";
				};
				class m81
				{
					label = "$STR_RIP_SKI_ColM81";
				};
				class snow
				{
					label = "$STR_RIP_SKI_ColSnow";
				};
				class wood
				{
					label = "$STR_RIP_SKI_ColWood";
				};
				class none
				{
					label = "$STR_RIP_SKI_NoPoles";
				};
			};
		};
		class RIP_SKI_Pack3
		{
			label = "$STR_RIP_SKI_Pack3";
			author = "Roul";
			options[] = {"skis","poles"};
			class skis
			{
				label = "$STR_RIP_SKI_AX_Skis";
				changeingame = 0;
				alwaysSelectable = 1;
				values[] = {"rip","black","white","m81","snow","wood"};
				class rip
				{
					label = "$STR_RIP_SKI_ColRip";
				};
				class black
				{
					label = "$STR_RIP_SKI_ColBlack";
				};
				class white
				{
					label = "$STR_RIP_SKI_ColWhite";
				};
				class m81
				{
					label = "$STR_RIP_SKI_ColM81";
				};
				class snow
				{
					label = "$STR_RIP_SKI_ColSnow";
				};
				class wood
				{
					label = "$STR_RIP_SKI_ColWood";
				};
			};
			class poles
			{
				label = "$STR_RIP_SKI_AX_Poles";
				changeingame = 0;
				alwaysSelectable = 1;
				values[] = {"rip","black","white","m81","snow","wood","none"};
				class rip
				{
					label = "$STR_RIP_SKI_ColRip";
				};
				class black
				{
					label = "$STR_RIP_SKI_ColBlack";
				};
				class white
				{
					label = "$STR_RIP_SKI_ColWhite";
				};
				class m81
				{
					label = "$STR_RIP_SKI_ColM81";
				};
				class snow
				{
					label = "$STR_RIP_SKI_ColSnow";
				};
				class wood
				{
					label = "$STR_RIP_SKI_ColWood";
				};
				class none
				{
					label = "$STR_RIP_SKI_NoPoles";
				};
			};
		};
	};
};
class XtdGearInfos
{
	class CfgVehicles
	{
		class RIP_SKI_Pack_Rip_Rip
		{
			model = "RIP_SKI_Pack";
			skis = "rip";
			poles = "rip";
		};
		class RIP_SKI_Pack_Rip_Black
		{
			model = "RIP_SKI_Pack";
			skis = "rip";
			poles = "black";
		};
		class RIP_SKI_Pack_Rip_White
		{
			model = "RIP_SKI_Pack";
			skis = "rip";
			poles = "white";
		};
		class RIP_SKI_Pack_Rip_M81
		{
			model = "RIP_SKI_Pack";
			skis = "rip";
			poles = "m81";
		};
		class RIP_SKI_Pack_Rip_Snow
		{
			model = "RIP_SKI_Pack";
			skis = "rip";
			poles = "snow";
		};
		class RIP_SKI_Pack_Rip_Wood
		{
			model = "RIP_SKI_Pack";
			skis = "rip";
			poles = "wood";
		};
		class RIP_SKI_Pack_Rip_None
		{
			model = "RIP_SKI_Pack";
			skis = "rip";
			poles = "none";
		};
		class RIP_SKI_Pack_Black_Rip
		{
			model = "RIP_SKI_Pack";
			skis = "black";
			poles = "rip";
		};
		class RIP_SKI_Pack_Black_Black
		{
			model = "RIP_SKI_Pack";
			skis = "black";
			poles = "black";
		};
		class RIP_SKI_Pack_Black_White
		{
			model = "RIP_SKI_Pack";
			skis = "black";
			poles = "white";
		};
		class RIP_SKI_Pack_Black_M81
		{
			model = "RIP_SKI_Pack";
			skis = "black";
			poles = "m81";
		};
		class RIP_SKI_Pack_Black_Snow
		{
			model = "RIP_SKI_Pack";
			skis = "black";
			poles = "snow";
		};
		class RIP_SKI_Pack_Black_Wood
		{
			model = "RIP_SKI_Pack";
			skis = "black";
			poles = "wood";
		};
		class RIP_SKI_Pack_Black_None
		{
			model = "RIP_SKI_Pack";
			skis = "black";
			poles = "none";
		};
		class RIP_SKI_Pack_White_Rip
		{
			model = "RIP_SKI_Pack";
			skis = "white";
			poles = "rip";
		};
		class RIP_SKI_Pack_White_Black
		{
			model = "RIP_SKI_Pack";
			skis = "white";
			poles = "black";
		};
		class RIP_SKI_Pack_White_White
		{
			model = "RIP_SKI_Pack";
			skis = "white";
			poles = "white";
		};
		class RIP_SKI_Pack_White_M81
		{
			model = "RIP_SKI_Pack";
			skis = "white";
			poles = "m81";
		};
		class RIP_SKI_Pack_White_Snow
		{
			model = "RIP_SKI_Pack";
			skis = "white";
			poles = "snow";
		};
		class RIP_SKI_Pack_White_Wood
		{
			model = "RIP_SKI_Pack";
			skis = "white";
			poles = "wood";
		};
		class RIP_SKI_Pack_White_None
		{
			model = "RIP_SKI_Pack";
			skis = "white";
			poles = "none";
		};
		class RIP_SKI_Pack_M81_Rip
		{
			model = "RIP_SKI_Pack";
			skis = "m81";
			poles = "rip";
		};
		class RIP_SKI_Pack_M81_Black
		{
			model = "RIP_SKI_Pack";
			skis = "m81";
			poles = "black";
		};
		class RIP_SKI_Pack_M81_White
		{
			model = "RIP_SKI_Pack";
			skis = "m81";
			poles = "white";
		};
		class RIP_SKI_Pack_M81_M81
		{
			model = "RIP_SKI_Pack";
			skis = "m81";
			poles = "m81";
		};
		class RIP_SKI_Pack_M81_Snow
		{
			model = "RIP_SKI_Pack";
			skis = "m81";
			poles = "snow";
		};
		class RIP_SKI_Pack_M81_Wood
		{
			model = "RIP_SKI_Pack";
			skis = "m81";
			poles = "wood";
		};
		class RIP_SKI_Pack_M81_None
		{
			model = "RIP_SKI_Pack";
			skis = "m81";
			poles = "none";
		};
		class RIP_SKI_Pack_Snow_Rip
		{
			model = "RIP_SKI_Pack";
			skis = "snow";
			poles = "rip";
		};
		class RIP_SKI_Pack_Snow_Black
		{
			model = "RIP_SKI_Pack";
			skis = "snow";
			poles = "black";
		};
		class RIP_SKI_Pack_Snow_White
		{
			model = "RIP_SKI_Pack";
			skis = "snow";
			poles = "white";
		};
		class RIP_SKI_Pack_Snow_M81
		{
			model = "RIP_SKI_Pack";
			skis = "snow";
			poles = "m81";
		};
		class RIP_SKI_Pack_Snow_Snow
		{
			model = "RIP_SKI_Pack";
			skis = "snow";
			poles = "snow";
		};
		class RIP_SKI_Pack_Snow_Wood
		{
			model = "RIP_SKI_Pack";
			skis = "snow";
			poles = "wood";
		};
		class RIP_SKI_Pack_Snow_None
		{
			model = "RIP_SKI_Pack";
			skis = "snow";
			poles = "none";
		};
		class RIP_SKI_Pack_Wood_Rip
		{
			model = "RIP_SKI_Pack";
			skis = "wood";
			poles = "rip";
		};
		class RIP_SKI_Pack_Wood_Black
		{
			model = "RIP_SKI_Pack";
			skis = "wood";
			poles = "black";
		};
		class RIP_SKI_Pack_Wood_White
		{
			model = "RIP_SKI_Pack";
			skis = "wood";
			poles = "white";
		};
		class RIP_SKI_Pack_Wood_M81
		{
			model = "RIP_SKI_Pack";
			skis = "wood";
			poles = "m81";
		};
		class RIP_SKI_Pack_Wood_Snow
		{
			model = "RIP_SKI_Pack";
			skis = "wood";
			poles = "snow";
		};
		class RIP_SKI_Pack_Wood_Wood
		{
			model = "RIP_SKI_Pack";
			skis = "wood";
			poles = "wood";
		};
		class RIP_SKI_Pack_Wood_None
		{
			model = "RIP_SKI_Pack";
			skis = "wood";
			poles = "none";
		};
		class RIP_SKI_Pack3_Rip_Rip
		{
			model = "RIP_SKI_Pack3";
			skis = "rip";
			poles = "rip";
		};
		class RIP_SKI_Pack3_Rip_Black
		{
			model = "RIP_SKI_Pack3";
			skis = "rip";
			poles = "black";
		};
		class RIP_SKI_Pack3_Rip_White
		{
			model = "RIP_SKI_Pack3";
			skis = "rip";
			poles = "white";
		};
		class RIP_SKI_Pack3_Rip_M81
		{
			model = "RIP_SKI_Pack3";
			skis = "rip";
			poles = "m81";
		};
		class RIP_SKI_Pack3_Rip_Snow
		{
			model = "RIP_SKI_Pack3";
			skis = "rip";
			poles = "snow";
		};
		class RIP_SKI_Pack3_Rip_Wood
		{
			model = "RIP_SKI_Pack3";
			skis = "rip";
			poles = "wood";
		};
		class RIP_SKI_Pack3_Rip_None
		{
			model = "RIP_SKI_Pack3";
			skis = "rip";
			poles = "none";
		};
		class RIP_SKI_Pack3_Black_Rip
		{
			model = "RIP_SKI_Pack3";
			skis = "black";
			poles = "rip";
		};
		class RIP_SKI_Pack3_Black_Black
		{
			model = "RIP_SKI_Pack3";
			skis = "black";
			poles = "black";
		};
		class RIP_SKI_Pack3_Black_White
		{
			model = "RIP_SKI_Pack3";
			skis = "black";
			poles = "white";
		};
		class RIP_SKI_Pack3_Black_M81
		{
			model = "RIP_SKI_Pack3";
			skis = "black";
			poles = "m81";
		};
		class RIP_SKI_Pack3_Black_Snow
		{
			model = "RIP_SKI_Pack3";
			skis = "black";
			poles = "snow";
		};
		class RIP_SKI_Pack3_Black_Wood
		{
			model = "RIP_SKI_Pack3";
			skis = "black";
			poles = "wood";
		};
		class RIP_SKI_Pack3_Black_None
		{
			model = "RIP_SKI_Pack3";
			skis = "black";
			poles = "none";
		};
		class RIP_SKI_Pack3_White_Rip
		{
			model = "RIP_SKI_Pack3";
			skis = "white";
			poles = "rip";
		};
		class RIP_SKI_Pack3_White_Black
		{
			model = "RIP_SKI_Pack3";
			skis = "white";
			poles = "black";
		};
		class RIP_SKI_Pack3_White_White
		{
			model = "RIP_SKI_Pack3";
			skis = "white";
			poles = "white";
		};
		class RIP_SKI_Pack3_White_M81
		{
			model = "RIP_SKI_Pack3";
			skis = "white";
			poles = "m81";
		};
		class RIP_SKI_Pack3_White_Snow
		{
			model = "RIP_SKI_Pack3";
			skis = "white";
			poles = "snow";
		};
		class RIP_SKI_Pack3_White_Wood
		{
			model = "RIP_SKI_Pack3";
			skis = "white";
			poles = "wood";
		};
		class RIP_SKI_Pack3_White_None
		{
			model = "RIP_SKI_Pack3";
			skis = "white";
			poles = "none";
		};
		class RIP_SKI_Pack3_M81_Rip
		{
			model = "RIP_SKI_Pack3";
			skis = "m81";
			poles = "rip";
		};
		class RIP_SKI_Pack3_M81_Black
		{
			model = "RIP_SKI_Pack3";
			skis = "m81";
			poles = "black";
		};
		class RIP_SKI_Pack3_M81_White
		{
			model = "RIP_SKI_Pack3";
			skis = "m81";
			poles = "white";
		};
		class RIP_SKI_Pack3_M81_M81
		{
			model = "RIP_SKI_Pack3";
			skis = "m81";
			poles = "m81";
		};
		class RIP_SKI_Pack3_M81_Snow
		{
			model = "RIP_SKI_Pack3";
			skis = "m81";
			poles = "snow";
		};
		class RIP_SKI_Pack3_M81_Wood
		{
			model = "RIP_SKI_Pack3";
			skis = "m81";
			poles = "wood";
		};
		class RIP_SKI_Pack3_M81_None
		{
			model = "RIP_SKI_Pack3";
			skis = "m81";
			poles = "none";
		};
		class RIP_SKI_Pack3_Snow_Rip
		{
			model = "RIP_SKI_Pack3";
			skis = "snow";
			poles = "rip";
		};
		class RIP_SKI_Pack3_Snow_Black
		{
			model = "RIP_SKI_Pack3";
			skis = "snow";
			poles = "black";
		};
		class RIP_SKI_Pack3_Snow_White
		{
			model = "RIP_SKI_Pack3";
			skis = "snow";
			poles = "white";
		};
		class RIP_SKI_Pack3_Snow_M81
		{
			model = "RIP_SKI_Pack3";
			skis = "snow";
			poles = "m81";
		};
		class RIP_SKI_Pack3_Snow_Snow
		{
			model = "RIP_SKI_Pack3";
			skis = "snow";
			poles = "snow";
		};
		class RIP_SKI_Pack3_Snow_Wood
		{
			model = "RIP_SKI_Pack3";
			skis = "snow";
			poles = "wood";
		};
		class RIP_SKI_Pack3_Snow_None
		{
			model = "RIP_SKI_Pack3";
			skis = "snow";
			poles = "none";
		};
		class RIP_SKI_Pack3_Wood_Rip
		{
			model = "RIP_SKI_Pack3";
			skis = "wood";
			poles = "rip";
		};
		class RIP_SKI_Pack3_Wood_Black
		{
			model = "RIP_SKI_Pack3";
			skis = "wood";
			poles = "black";
		};
		class RIP_SKI_Pack3_Wood_White
		{
			model = "RIP_SKI_Pack3";
			skis = "wood";
			poles = "white";
		};
		class RIP_SKI_Pack3_Wood_M81
		{
			model = "RIP_SKI_Pack3";
			skis = "wood";
			poles = "m81";
		};
		class RIP_SKI_Pack3_Wood_Snow
		{
			model = "RIP_SKI_Pack3";
			skis = "wood";
			poles = "snow";
		};
		class RIP_SKI_Pack3_Wood_Wood
		{
			model = "RIP_SKI_Pack3";
			skis = "wood";
			poles = "wood";
		};
		class RIP_SKI_Pack3_Wood_None
		{
			model = "RIP_SKI_Pack3";
			skis = "wood";
			poles = "none";
		};
	};
};
class cfgMods
{
	author = "";
	timepacked = "1796862597";
};
