// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIGameTDM {
public:
    CUIGameTDM();
    auto IR_UIOnKeyboardPress(int);
    auto IR_UIOnKeyboardRelease(int);
    auto Init(int);
    auto OnFrame();
    auto Render();
    auto SetBuyMsgCaption(char const*);
    auto SetClGame(game_cl_GameState*);
    auto SetFraglimit(int, int);
    auto SetScoreCaption(int, int);
    auto UnLoad();
    ~CUIGameTDM();
};
