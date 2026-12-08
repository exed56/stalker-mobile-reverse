// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUISequencer {
public:
    CUISequencer();
    auto Destroy();
    auto GetNextItem();
    auto GrabInput();
    auto IR_OnActivate();
    auto IR_OnControllerHold(int, ControllerAxisState const&);
    auto IR_OnControllerPress(int, ControllerAxisState const&);
    auto IR_OnControllerRelease(int, ControllerAxisState const&);
    auto IR_OnKeyboardHold(int);
    auto IR_OnKeyboardPress(int);
    auto IR_OnKeyboardRelease(int);
    auto IR_OnMouseHold(int);
    auto IR_OnMouseMove(int, int);
    auto IR_OnMousePress(int);
    auto IR_OnMouseRelease(int);
    auto IR_OnMouseWheel(float, float);
    auto Next();
    auto OnFrame();
    auto OnRender();
    auto SkipAll();
    auto Start(char const*);
    auto Stop();
    auto StoredIR() const;
    auto WaitsForAction(EGameActions);
};
