// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace inventory {
namespace upgrade {
class Root {
public:
    auto add_upgrade(inventory::upgrade::Upgrade*);
    auto construct(shared_str const&, inventory::upgrade::Manager&);
    auto contain_upgrade(shared_str const&) const;
    auto get_upgrade_by_index(_vector2<int> const&) const;
    auto highlight_hierarchy(shared_str const&);
    auto is_root();
    auto reset_highlight();
    auto verify_scheme_index(_vector2<int> const&) const;
};
} // namespace upgrade
} // namespace inventory
