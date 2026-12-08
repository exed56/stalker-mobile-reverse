// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIScrollBar {
public:
    CUIScrollBar();
    auto ClampByViewRect();
    auto Draw();
    auto Enable(bool);
    auto FillDebugInfo();
    auto InitScrollBar(_vector2<float>, float, bool, char const*);
    auto IsRelevant() const;
    auto OnKeyboardAction(int, EUIMessages);
    auto OnMouseAction(float, float, EUIMessages);
    auto OnMouseDown(int);
    auto OnMouseDownEx();
    auto OnMouseUp(int);
    auto PosViewFromScroll(int, int) const;
    auto Refresh();
    auto Reset();
    auto ScrollDec(bool);
    auto ScrollInc(bool);
    auto SendMessage(CUIWindow*, short, void*);
    auto SetHeight(float);
    auto SetPosScrollFromView(float, float, float);
    auto SetRange(int, int);
    auto SetScrollPosClamped(int);
    auto SetStepSize(int);
    auto SetWidth(float);
    auto Show(bool);
    auto TryScrollDec(bool);
    auto TryScrollInc(bool);
    auto UpdateScrollBar();
};
