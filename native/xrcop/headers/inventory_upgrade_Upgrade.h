// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace inventory {
namespace upgrade {
class Upgrade {
public:
    Upgrade();
    auto can_add(CInventoryItem&);
    auto can_install(CInventoryItem&, bool);
    auto check_scheme_index(_vector2<int> const&) const;
    auto construct(shared_str const&, inventory::upgrade::Group&, inventory::upgrade::Manager&);
    auto fill_root_container(inventory::upgrade::Root*);
    auto get_prerequisites();
    auto highlight_down();
    auto highlight_up();
    auto run_effects(bool);
    auto set_highlight(bool);
    ~Upgrade();
};
} // namespace upgrade
} // namespace inventory
