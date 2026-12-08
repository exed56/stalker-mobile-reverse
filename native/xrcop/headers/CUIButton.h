// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIButton {
public:
    CUIButton();
    auto DrawText();
    auto DrawTexture();
    auto Enable(bool);
    auto GetAccelerator(unsigned long) const;
    auto IsAccelerator(int) const;
    auto OnClick();
    auto OnFocusLost();
    auto OnKeyboardAction(int, EUIMessages);
    auto OnMouseAction(float, float, EUIMessages);
    auto Reset();
    auto SetAccelerator(int, bool, unsigned long);
    auto Update();
    auto script_register(lua_State*);
    ~CUIButton();
};
