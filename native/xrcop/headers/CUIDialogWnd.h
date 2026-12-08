// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIDialogWnd {
public:
    auto AllowCenterCursor(bool);
    auto AllowCursor(bool);
    auto AllowMovement(bool);
    CUIDialogWnd(char const*);
    auto FillDebugInfo();
    auto GetHolder() const;
    auto HideDialog();
    auto IR_process();
    auto OnControllerAction(int, ControllerAxisState const&, EUIMessages);
    auto OnKeyboardAction(int, EUIMessages);
    auto SetHolder(CDialogHolder*);
    auto Show(bool);
    auto ShowDialog(bool);
    auto ShowOrHideDialog(bool);
    auto script_register(lua_State*);
    ~CUIDialogWnd();
};
