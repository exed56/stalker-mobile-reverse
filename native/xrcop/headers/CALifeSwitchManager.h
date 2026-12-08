// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CALifeSwitchManager {
public:
    auto add_online(CSE_ALifeDynamicObject*, bool);
    auto remove_online(CSE_ALifeDynamicObject*, bool);
    auto set_switch_distance(float);
    auto switch_distance() const;
    auto switch_object(CSE_ALifeDynamicObject*);
    auto switch_offline(CSE_ALifeDynamicObject*);
    auto switch_online(CSE_ALifeDynamicObject*);
    auto synchronize_location(CSE_ALifeDynamicObject*);
    auto try_switch_offline(CSE_ALifeDynamicObject*);
    auto try_switch_online(CSE_ALifeDynamicObject*);
    ~CALifeSwitchManager();
};
