// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIWindow {
public:
    auto AttachChild(CUIWindow*);
    CUIWindow(char const*);
    auto CursorOverWindow() const;
    auto DetachAll();
    auto DetachChild(CUIWindow*);
    auto Draw();
    auto Draw(float, float);
    auto FillDebugInfo();
    auto FillDebugTree(CUIDebugState const&);
    auto FindChild(shared_str);
    auto FocusReceiveTime() const;
    auto GetAbsoluteRect(_rect<float>&) const;
    auto GetChildMouseHandler();
    auto GetCurrentMouseHandler();
    auto GetHeight() const;
    auto GetMessageTarget();
    auto GetWidth() const;
    auto InstallScriptCallGuard();
    auto IsAutoDelete() const;
    auto IsChild(CUIWindow*) const;
    auto IsEnabled() const;
    auto OnControllerAction(int, ControllerAxisState const&, EUIMessages);
    auto OnDbClick();
    auto OnFocusLost();
    auto OnFocusReceive();
    auto OnKeyboardAction(int, EUIMessages);
    auto OnMouseAction(float, float, EUIMessages);
    auto OnMouseDown(int);
    auto OnMouseMove();
    auto OnMouseScroll(float);
    auto OnMouseUp(int);
    auto OnTextInput(char const*);
    auto Reset();
    auto ResetAll();
    auto SendMessage(CUIWindow*, short, void*);
    auto SetAutoDelete(bool);
    auto SetCapture(CUIWindow*, bool);
    auto SetKeyboardCapture(CUIWindow*, bool);
    auto SetParent(CUIWindow*);
    auto SetWindowName(char const*);
    auto ShowChildren(bool);
    auto Update();
    auto script_register(lua_State*);
    ~CUIWindow();
};
