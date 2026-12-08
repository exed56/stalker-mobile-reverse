// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CMaterialManager {
public:
    CMaterialManager(IGameObject*, CPHMovementControl*);
    auto Load(char const*);
    auto reinit();
    auto reload(char const*);
    auto set_run_mode(bool);
    auto update(float, float, float, bool);
    ~CMaterialManager();
};
