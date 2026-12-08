// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace inventory {
namespace upgrade {
class UpgradeBase {
public:
    auto add_dependent_groups(char const*, inventory::upgrade::Manager&);
    auto can_install(CInventoryItem&, bool);
    auto construct(shared_str const&, inventory::upgrade::Manager&);
    auto contain_upgrade(shared_str const&) const;
    auto fill_root_container(inventory::upgrade::Root*);
    auto is_root();
    auto make_known();
};
} // namespace upgrade
} // namespace inventory
