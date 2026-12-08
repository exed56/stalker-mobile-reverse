// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUICustomEdit {
public:
    CUICustomEdit();
    auto CaptureFocus(bool);
    auto ClearText();
    auto Draw();
    auto Enable(bool);
    auto GetText() const;
    auto Init(unsigned int, bool, bool, bool);
    auto InitCustomEdit(_vector2<float>, _vector2<float>);
    auto OnKeyboardAction(int, EUIMessages);
    auto OnMouseAction(float, float, EUIMessages);
    auto OnTextInput(char const*);
    auto Register_callbacks();
    auto SendMessage(CUIWindow*, short, void*);
    auto SetNextFocusCapturer(CUICustomEdit*);
    auto SetPasswordMode(bool);
    auto SetText(char const*);
    auto Show(bool);
    auto Update();
    auto ec();
    auto nothing();
    auto press_commit();
    auto press_escape();
    auto press_tab();
    ~CUICustomEdit();
};
