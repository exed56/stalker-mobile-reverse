// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CItemMgr {
public:
    auto Dump() const;
    auto GetItemCost(shared_str const&, unsigned int) const;
    auto GetItemIdx(shared_str const&) const;
    auto GetItemName(unsigned int) const;
    auto GetItemSlotIdx(shared_str const&) const;
    auto GetItemsCount() const;
    auto Load(shared_str const&);
};
