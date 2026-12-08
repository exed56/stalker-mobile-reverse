// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CStalkerCombatPlanner {
public:
    CStalkerCombatPlanner(CAI_Stalker*, char const*);
    auto add_actions();
    auto add_evaluators();
    auto execute();
    auto finalize();
    auto initialize();
    auto load(IReader&);
    auto on_best_cover_changed(CCoverPoint const*, CCoverPoint const*);
    auto save(NET_Packet&);
    auto setup(CAI_Stalker*, CPropertyStorage*);
    auto update();
    ~CStalkerCombatPlanner();
};
