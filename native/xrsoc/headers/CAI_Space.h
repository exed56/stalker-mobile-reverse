// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CAI_Space {
public:
    auto GetInstance();
    auto LoadCommonScripts();
    auto RegisterScriptClasses();
    auto RestartScriptEngine();
    auto SetupScriptEngine();
    auto Unsubscribe(unsigned long, CAI_Space::EEventID);
    auto init();
    auto load(char const*);
    auto set_alife(CALifeSimulator*);
    auto unload(bool);
    ~CAI_Space();
};
