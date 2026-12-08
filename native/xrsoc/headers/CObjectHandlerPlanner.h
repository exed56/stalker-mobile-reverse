// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CObjectHandlerPlanner {
public:
    auto add_evaluators(CMissile*);
    auto add_evaluators(CWeapon*);
    auto add_item(CInventoryItem*);
    auto add_operators(CMissile*);
    auto add_operators(CWeapon*);
    auto init_storage();
    auto remove_evaluators(IGameObject*);
    auto remove_item(CInventoryItem*);
    auto remove_operators(IGameObject*);
    auto set_goal(MonsterSpace::EObjectAction, CGameObject*, unsigned int, unsigned int, unsigned int, unsigned int);
    auto setup(CAI_Stalker*);
    auto update();
};
