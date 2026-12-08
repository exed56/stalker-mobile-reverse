// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CALifeSimulatorBase {
public:
    CALifeSimulatorBase(IPureServer*, char const*);
    auto append_item_vector(std::__ndk1::vector<unsigned short, xalloc<unsigned short> >&, std::__ndk1::vector<CSE_ALifeInventoryItem*, xalloc<CSE_ALifeInventoryItem*> >&);
    auto assign_death_position(CSE_ALifeCreatureAbstract*, unsigned short, CSE_ALifeSchedulable*);
    auto create(CSE_ALifeDynamicObject*&, CSE_ALifeDynamicObject*, unsigned short const&);
    auto create(CSE_ALifeGroupAbstract*, CSE_ALifeDynamicObject*);
    auto create(CSE_ALifeObject*);
    auto destroy();
    auto level_name() const;
    auto on_death(CSE_Abstract*, CSE_Abstract*);
    auto register_object(CSE_ALifeDynamicObject*, bool);
    auto release(CSE_Abstract*, bool);
    auto reload(char const*);
    auto spawn_item(char const*, _vector3<float> const&, unsigned int, unsigned short, unsigned short, bool);
    auto unload();
    auto unregister_object(CSE_ALifeDynamicObject*, bool);
    ~CALifeSimulatorBase();
};
