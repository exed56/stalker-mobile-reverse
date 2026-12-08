// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIDragDropReferenceList {
public:
    CUIDragDropReferenceList();
    auto Initialize(char const*, char const*, CUIXml*);
    auto LoadItemTexture(char const*, _vector2<int>);
    auto OnItemDBClick(CUIWindow*, void*);
    auto OnItemDrop(CUIWindow*, void*);
    auto ReloadReferences(CInventoryOwner*);
    auto RemoveItem(CUICellItem*, bool);
    auto SetItem(CUICellItem*);
    auto SetItem(CUICellItem*, _vector2<float>);
    auto SetItem(CUICellItem*, _vector2<int>);
    auto UpdateLabels();
    ~CUIDragDropReferenceList();
};
