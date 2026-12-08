// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CDialogHolder {
public:
    auto AddDialogToRender(CUIWindow*);
    CDialogHolder();
    auto CleanInternals();
    auto DoRenderDialogs();
    auto FillDebugInfo();
    auto FillDebugTree(CUIDebugState const&);
    auto ForgetDialog(CUIDialogWnd*);
    auto ForgetDialogEverywhere(CUIDialogWnd*);
    auto IR_UIOnControllerHold(int, ControllerAxisState const&);
    auto IR_UIOnControllerPress(int, ControllerAxisState const&);
    auto IR_UIOnControllerRelease(int, ControllerAxisState const&);
    auto IR_UIOnKeyboardHold(int);
    auto IR_UIOnKeyboardPress(int);
    auto IR_UIOnKeyboardRelease(int);
    auto IR_UIOnMouseMove(int, int);
    auto IR_UIOnMouseWheel(float, float);
    auto IR_UIOnTextInput(char const*);
    auto IsAlive(CDialogHolder const*);
    auto OnExternalHideIndicators();
    auto OnFrame();
    auto RemoveDialogToRender(CUIWindow*);
    auto SetMainInputReceiver(CUIDialogWnd*, bool);
    auto StartDialog(CUIDialogWnd*, bool);
    auto StartMenu(CUIDialogWnd*, bool);
    auto StartStopMenu(CUIDialogWnd*, bool);
    auto StopDialog(CUIDialogWnd*);
    auto StopMenu(CUIDialogWnd*);
    auto TopInputReceiver();
    auto UpdateCursorVisibility();
    auto script_register(lua_State*);
    ~CDialogHolder();
};
