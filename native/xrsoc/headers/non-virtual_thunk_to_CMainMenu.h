// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to CMainMenu {
public:
    auto FillDebugTree(CUIDebugState const&);
    auto IR_OnActivate();
    auto IR_OnControllerHold(int, ControllerAxisState const&);
    auto IR_OnControllerPress(int, ControllerAxisState const&);
    auto IR_OnControllerRelease(int, ControllerAxisState const&);
    auto IR_OnDeactivate();
    auto IR_OnKeyboardHold(int);
    auto IR_OnKeyboardPress(int);
    auto IR_OnKeyboardRelease(int);
    auto IR_OnMouseHold(int);
    auto IR_OnMouseMove(int, int);
    auto IR_OnMousePress(int);
    auto IR_OnMouseRelease(int);
    auto IR_OnMouseWheel(float, float);
    auto IR_OnTextInput(char const*);
    auto OnDeviceReset();
    auto OnFrame();
    auto OnRender();
    auto OnUIReset();
    ~CMainMenu();
};
