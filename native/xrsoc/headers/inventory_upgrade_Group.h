// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace inventory {
namespace upgrade {
class Group {
public:
    auto add_parent_upgrade(inventory::upgrade::UpgradeBase&);
    auto can_install(CInventoryItem&, inventory::upgrade::UpgradeBase&, bool);
    auto construct(shared_str const&, inventory::upgrade::UpgradeBase&, inventory::upgrade::Manager&);
    auto fill_root(inventory::upgrade::Root*);
    auto highlight_down();
    auto highlight_up();
};
} // namespace upgrade
} // namespace inventory
