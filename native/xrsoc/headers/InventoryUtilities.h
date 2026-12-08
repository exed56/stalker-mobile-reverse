// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class InventoryUtilities {
public:
    auto ClearCharacterInfoStrings();
    auto CreateShaders();
    auto DestroyShaders();
    auto FreeRoom_inBelt(std::__ndk1::vector<CInventoryItem*, xalloc<CInventoryItem*> >&, CInventoryItem*, int, int);
    auto GetBuyMenuShader();
    auto GetDateAsString(unsigned long, InventoryUtilities::EDatePrecision, char, bool);
    auto GetEquipmentIconsShader();
    auto GetEquipmentIconsShader(shared_str const&);
    auto GetGameDateAsString(InventoryUtilities::EDatePrecision, char, bool);
    auto GetGameTimeAsString(InventoryUtilities::ETimePrecision, char, bool);
    auto GetGoodwillAsText(int);
    auto GetGoodwillColor(int);
    auto GetMPCharIconsShader();
    auto GetOutfitUpgradeIconsShader();
    auto GetRankAsText(int);
    auto GetRelationColor(ALife::ERelationType);
    auto GetReputationAsText(int);
    auto GetReputationColor(int);
    auto GetTimeAndDateAsString(unsigned long);
    auto GetTimeAsString(unsigned long, InventoryUtilities::ETimePrecision, char, bool);
    auto GetTimePeriodAsString(char*, unsigned int, unsigned long, unsigned long);
    auto GetWeaponUpgradeIconsShader();
    auto Get_GameTimeAndDate_AsString();
    auto GreaterRoomInRuck(CInventoryItem*, CInventoryItem*);
    auto IconTexK();
    auto IconTexName(shared_str const&);
    auto IconTexRect(shared_str const&);
    auto SendInfoToActor(char const*);
    auto SendInfoToLuaScripts(shared_str);
    auto UpdateWeight(CUIStatic&, CInventoryOwner*, bool);
    auto UpdateWeightStr(CUIStatic&, CUIStatic&, CInventoryOwner*);
};
