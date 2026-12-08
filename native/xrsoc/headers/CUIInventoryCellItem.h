// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIInventoryCellItem {
public:
    CUIInventoryCellItem(CInventoryItem*);
    auto CreateDragItem();
    auto CreateLayer(char const*, _vector2<float>, float);
    auto EqualTo(CUICellItem*);
    auto InitLayer(CUIStatic*, char const*, _vector2<float>, bool, float);
    auto InitNsLayer(CUIStatic*, _rect<float> const&, bool);
    auto IsAlive() const;
    auto IsHelper();
    auto IsHelperOrHasHelperChild();
    auto OnAfterChild(CUIDragDropListEx*);
    auto RemoveLayer(SIconLayer const*);
    auto SetIsHelper(bool);
    auto SetTextureColor(unsigned int);
    auto SwapData(CUICellItem*);
    auto Update();
    auto UpdateItemText();
    auto ns_build_icon(CInventoryItem*);
};
