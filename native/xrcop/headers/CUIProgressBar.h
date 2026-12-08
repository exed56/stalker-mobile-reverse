// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIProgressBar {
public:
    CUIProgressBar();
    auto Draw();
    auto FillDebugInfo();
    auto ForceSetProgressPos(float);
    auto GetProgressPos() const;
    auto GetRange_max() const;
    auto GetRange_min() const;
    auto InitProgressBar(_vector2<float>, _vector2<float>, CUIProgressBar::EOrientMode);
    auto SetProgressPos(float);
    auto SetRange(float, float);
    auto ShowBackground(bool);
    auto Update();
    auto UpdateProgressBar();
    auto script_register(lua_State*);
};
