// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CObjectHandler {
public:
    CObjectHandler();
    auto Load(char const*);
    auto OnItemDrop(CInventoryItem*, bool);
    auto OnItemTake(CInventoryItem*);
    auto actualize_strap_mode(CWeapon*) const;
    auto aim_time(CWeapon const&) const;
    auto aim_time(CWeapon const&, unsigned int const&) const;
    auto attach(CInventoryItem*);
    auto best_weapon() const;
    auto can_use_dynamic_lights();
    auto detach(CInventoryItem*);
    auto goal_reached();
    auto is_weapon_going_to_be_strapped(CGameObject const*) const;
    auto net_Spawn(CSE_Abstract*);
    auto reinit(CAI_Stalker*);
    auto reload(char const*);
    auto set_goal(MonsterSpace::EObjectAction, CGameObject*, unsigned int, unsigned int, unsigned int, unsigned int);
    auto set_goal(MonsterSpace::EObjectAction, CInventoryItem*, unsigned int, unsigned int, unsigned int, unsigned int);
    auto set_inertia(CWeapon const&, unsigned int const&, unsigned int const&) const;
    auto update();
    auto weapon_bones(int&, int&, int&) const;
    auto weapon_strapped() const;
    auto weapon_strapped(CWeapon*) const;
    auto weapon_unstrapped() const;
    auto weapon_unstrapped(CWeapon*) const;
    ~CObjectHandler();
};
