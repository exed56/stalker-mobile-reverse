// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class item_respawn_manager {
public:
    auto add_new_rpoint(shared_str, RPoint const&);
    auto check_to_delete(unsigned short);
    auto clear_level_items();
    auto clear_respawn_sections();
    auto clear_respawns();
    item_respawn_manager();
    auto load_respawn_section(shared_str const&);
    auto load_section_items(CInifile&, char const*, std::__ndk1::vector<item_respawn_manager::section_item, xalloc<item_respawn_manager::section_item> >*);
    auto make_respawn_entity(shared_str const&, unsigned char, unsigned short);
    auto parse_string(char const*, unsigned int, item_respawn_manager::section_item&);
    auto respawn_all_items();
    auto respawn_item(CSE_Abstract*);
    auto respawn_level_items();
    auto update(unsigned int);
    ~item_respawn_manager();
};
