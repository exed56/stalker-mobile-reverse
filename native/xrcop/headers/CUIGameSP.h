// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIGameSP {
public:
    CUIGameSP();
    auto ChangeLevel(unsigned short, unsigned int, _vector3<float>, _vector3<float>, _vector3<float>, _vector3<float>, bool, shared_str const&, bool);
    auto FillDebugInfo();
    auto FillDebugTree(CUIDebugState const&);
    auto HideShownDialogs();
    auto IR_UIOnKeyboardPress(int);
    auto OnFrame();
    auto OnUIReset();
    auto ReinitDialogs();
    auto SetClGame(game_cl_GameState*);
    auto StartCarBody(CInventoryOwner*, CInventoryBox*);
    auto StartCarBody(CInventoryOwner*, CInventoryOwner*);
    auto StartDialog(CUIDialogWnd*, bool);
    auto StartTalk(bool);
    auto StartTrade(CInventoryOwner*, CInventoryOwner*);
    auto StartUpgrade(CInventoryOwner*, CInventoryOwner*);
    auto StopDialog(CUIDialogWnd*);
    ~CUIGameSP();
};
