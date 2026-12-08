// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CALifeHumanObjectHandler {
public:
    auto attach_available_ammo(CSE_ALifeItemWeapon*, std::__ndk1::vector<CSE_ALifeInventoryItem*, xalloc<CSE_ALifeInventoryItem*> >&, std::__ndk1::vector<unsigned short, xalloc<unsigned short> >*);
    auto attach_items();
    auto best_detector();
    auto best_weapon();
    auto can_take_item(CSE_ALifeInventoryItem*);
    auto choose_detector(std::__ndk1::vector<unsigned short, xalloc<unsigned short> >*);
    auto choose_equipment(std::__ndk1::vector<unsigned short, xalloc<unsigned short> >*);
    auto choose_fast();
    auto choose_food(std::__ndk1::vector<unsigned short, xalloc<unsigned short> >*);
    auto choose_group(CSE_ALifeGroupAbstract*);
    auto choose_medikit(std::__ndk1::vector<unsigned short, xalloc<unsigned short> >*);
    auto choose_valuables();
    auto choose_weapon(ALife::EWeaponPriorityType const&, std::__ndk1::vector<unsigned short, xalloc<unsigned short> >*);
    auto collect_ammo_boxes();
    auto detach_all(bool);
    auto get_available_ammo_count(CSE_ALifeItemWeapon const*, std::__ndk1::vector<CSE_ALifeInventoryItem*, xalloc<CSE_ALifeInventoryItem*> >&, std::__ndk1::vector<unsigned short, xalloc<unsigned short> >*);
    auto get_available_ammo_count(CSE_ALifeItemWeapon const*, std::__ndk1::vector<unsigned short, xalloc<unsigned short> >&);
    auto process_items();
    auto update_weapon_ammo();
};
