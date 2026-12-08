// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIItemInfo {
public:
    CUIItemInfo();
    auto Draw();
    auto InitItem(CUICellItem*, CInventoryItem*, unsigned int, char const*);
    auto InitItemInfo(_vector2<float>, _vector2<float>, char const*);
    auto InitItemInfo(char const*);
    auto TryAddArtefactInfo(CInventoryItem&);
    auto TryAddBoosterInfo(CInventoryItem&);
    auto TryAddConditionInfo(CInventoryItem&, CInventoryItem*);
    auto TryAddOutfitInfo(CInventoryItem&, CInventoryItem*);
    auto TryAddUpgradeInfo(CInventoryItem&);
    auto TryAddWpnInfo(CInventoryItem&, CInventoryItem*);
    ~CUIItemInfo();
};
