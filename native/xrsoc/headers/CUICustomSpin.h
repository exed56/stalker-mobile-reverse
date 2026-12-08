// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUICustomSpin {
public:
    CUICustomSpin();
    auto Draw();
    auto Enable(bool);
    auto GetText();
    auto InitSpin(_vector2<float>, _vector2<float>);
    auto OnBtnDownClick();
    auto OnBtnUpClick();
    auto SendMessage(CUIWindow*, short, void*);
    auto SetTextColor(unsigned int);
    auto SetTextColorD(unsigned int);
    auto Update();
    ~CUICustomSpin();
};
