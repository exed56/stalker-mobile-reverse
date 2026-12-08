// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace gunslinger {
class cell_icons {
public:
    auto additional_icon(shared_str const&, shared_str&, _vector2<float>&);
    cell_icons(CUIWeaponCellItem*);
    auto check_addon_flags(gunslinger::cell_icons::icon_data&, unsigned int);
    auto correct_offsets(_vector2<float>*, unsigned int);
    auto create_element(shared_str const&, _vector2<float> const&);
    auto create_elements();
    auto create_icon(gunslinger::cell_icons::icon_data&);
    auto destroy_icon(gunslinger::cell_icons::icon_data&);
    auto drag_icons(CUIWindow*);
    auto init_icon(CUIStatic*, gunslinger::cell_icons::icon_data const&, bool);
    auto init_uniq();
    auto on_addons_changed(unsigned int, shared_str const&, shared_str const&, shared_str const&);
    auto process_upgrade(shared_str const&);
    auto reorder();
    auto reposition(bool);
    auto set_color(unsigned int);
    auto set_status(gunslinger::cell_icons::icon_data&, shared_str const&, bool);
    auto set_total_status(char const*, bool);
    auto to_front(gunslinger::cell_icons::icon_data&);
    auto ui_to_front();
    auto update();
    auto update_additional_icon(shared_str const&, shared_str const&);
};
} // namespace gunslinger
