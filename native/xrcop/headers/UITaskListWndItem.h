// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class UITaskListWndItem {
public:
    auto Focus() const;
    auto OnFocusLost();
    auto OnFocusReceive();
    auto OnKeyboardAction(int, EUIMessages);
    auto OnMouseAction(float, float, EUIMessages);
    auto SendMessage(CUIWindow*, short, void*);
    UITaskListWndItem();
    auto Update();
    auto hide_hint();
    auto init_task(CGameTask*, UITaskListWnd*);
    auto update_view();
};
