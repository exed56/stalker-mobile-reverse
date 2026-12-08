// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace inventory {
namespace upgrade {
class Manager {
public:
    Manager();
    auto add_group(shared_str const&, inventory::upgrade::UpgradeBase&);
    auto add_property(shared_str const&);
    auto add_root(shared_str const&);
    auto add_upgrade(shared_str const&, inventory::upgrade::Group&);
    auto can_add_upgrade(CInventoryItem&, shared_str const&);
    auto can_install_upgrade(CInventoryItem&, shared_str const&);
    auto compute_range(char const*, float&, float&);
    auto compute_range_section(char const*, char const*, float&, float&);
    auto get_group(shared_str const&);
    auto get_item_scheme(CInventoryItem&);
    auto get_property(shared_str const&);
    auto get_root(shared_str const&);
    auto get_upgrade(shared_str const&);
    auto get_upgrade_by_index(CInventoryItem&, _vector2<int> const&);
    auto highlight_hierarchy(CInventoryItem&, shared_str const&);
    auto init_install(CInventoryItem&);
    auto is_known_upgrade(CInventoryItem&, shared_str const&);
    auto is_known_upgrade(shared_str const&);
    auto item_upgrades_exist(shared_str const&);
    auto load_all_inventory();
    auto load_all_properties();
    auto make_known_upgrade(CInventoryItem&, shared_str const&);
    auto make_known_upgrade(shared_str const&);
    auto reset_highlight(CInventoryItem&);
    auto upgrade_add(CInventoryItem&, shared_str const&);
    auto upgrade_install(CInventoryItem&, shared_str const&, bool);
    auto upgrade_verify(shared_str const&, shared_str const&);
    ~Manager();
};
} // namespace upgrade
} // namespace inventory
