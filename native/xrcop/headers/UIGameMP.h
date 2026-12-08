// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class UIGameMP {
public:
    auto IR_UIOnKeyboardPress(int);
    auto IR_UIOnKeyboardRelease(int);
    auto IsServerInfoShown();
    auto SetClGame(game_cl_GameState*);
    auto SetServerLogo(unsigned char const*, unsigned int);
    auto SetServerRules(unsigned char const*, unsigned int);
    auto ShowDemoPlayControl();
    auto ShowServerInfo();
    UIGameMP();
    ~UIGameMP();
};
