// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CStalkerKillWoundedPlanner {
public:
    CStalkerKillWoundedPlanner(CAI_Stalker*, char const*);
    auto add_actions();
    auto add_evaluators();
    auto execute();
    auto finalize();
    auto initialize();
    auto setup(CAI_Stalker*, CPropertyStorage*);
    auto update();
    ~CStalkerKillWoundedPlanner();
};
