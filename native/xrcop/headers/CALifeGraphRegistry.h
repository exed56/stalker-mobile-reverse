// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CALifeGraphRegistry {
public:
    CALifeGraphRegistry();
    auto add(CSE_ALifeDynamicObject*, unsigned short, bool);
    auto attach(CSE_Abstract&, CSE_ALifeInventoryItem*, unsigned short, bool, bool);
    auto detach(CSE_Abstract&, CSE_ALifeInventoryItem*, unsigned short, bool, bool);
    auto forget(CSE_ALifeDynamicObject*);
    auto on_load();
    auto remove(CSE_ALifeDynamicObject*, unsigned short, bool);
    auto setup_current_level();
    auto update(CSE_ALifeDynamicObject*);
    ~CALifeGraphRegistry();
};
