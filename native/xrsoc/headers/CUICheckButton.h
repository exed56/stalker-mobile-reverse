// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUICheckButton {
public:
    CUICheckButton();
    auto GetCheck() const;
    auto InitCheckButton(_vector2<float>, _vector2<float>, char const*);
    auto InitTexture2(char const*);
    auto IsChangedOptValue() const;
    auto OnMouseAction(float, float, EUIMessages);
    auto OnMouseDown(int);
    auto SaveBackUpOptValue();
    auto SaveOptValue();
    auto SetCheck(bool);
    auto SetCurrentOptValue();
    auto SetDependControl(CUIWindow*);
    auto UndoOptValue();
    auto Update();
};
