// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIFixedScrollBar {
public:
    CUIFixedScrollBar();
    auto ClampByViewRect();
    auto InitScrollBar(_vector2<float>, bool, char const*);
    auto OnKeyboardAction(int, EUIMessages);
    auto OnMouseAction(float, float, EUIMessages);
    auto OnMouseDown(int);
    auto OnMouseDownEx();
    auto OnMouseUp(int);
    auto SendMessage(CUIWindow*, short, void*);
    auto SetPosScrollFromView(float, float, float);
    auto UpdateScrollBar();
};
