// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CRestrictions {
public:
    auto AddGroup(char const*, char const*);
    auto AddRestriction4rank(unsigned int, shared_str const&);
    auto Dump() const;
    auto GetGroupCount(shared_str const&) const;
    auto GetItemCount(shared_str const&) const;
    auto GetItemGroup(shared_str const&) const;
    auto GetRestr(shared_str const&);
    auto InitGroups();
    auto IsAvailable(shared_str const&);
    auto IsGroupExist(shared_str const&) const;
    auto find_restr_item(unsigned int const&, shared_str const&) const;
    auto find_restr_item_internal(unsigned int const&, shared_str const&);
};
