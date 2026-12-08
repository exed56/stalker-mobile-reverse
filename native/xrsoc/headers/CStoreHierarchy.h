// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CStoreHierarchy {
public:
    CStoreHierarchy();
    auto FindItem(shared_str const&, CStoreHierarchy::item*);
    auto Init(CUIXml&, char const*);
    auto InitItemsInGroup(shared_str const&, CStoreHierarchy::item*);
    auto LoadLevel(CUIXml&, int, CStoreHierarchy::item*, int);
    auto MoveDown(shared_str const&);
    auto MoveUp();
    ~CStoreHierarchy();
};
