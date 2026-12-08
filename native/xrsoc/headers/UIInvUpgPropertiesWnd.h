// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class UIInvUpgPropertiesWnd {
public:
    UIInvUpgPropertiesWnd();
    auto init_from_xml(char const*);
    auto set_info(std::__ndk1::vector<shared_str, xalloc<shared_str> > const&);
    auto set_item_info(CInventoryItem&);
    auto set_upgrade_info(inventory::upgrade::Upgrade&);
    ~UIInvUpgPropertiesWnd();
};
