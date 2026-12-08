// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIStatic {
public:
    auto AdjustHeightToText();
    auto AdjustWidthToText();
    CUIStatic(char const*);
    auto ColorAnimationSetTextColor(unsigned int, bool);
    auto ColorAnimationSetTextureColor(unsigned int, bool);
    auto CreateShader(char const*, char const*);
    auto Draw();
    auto DrawText();
    auto DrawTexture();
    auto EnableHeading(bool);
    auto FillDebugInfo();
    auto GetConstHeading();
    auto GetHeading();
    auto GetTextColor();
    auto GetTextureRect_script();
    auto InitTexture(char const*, bool);
    auto InitTextureEx(char const*, char const*, bool);
    auto OnFocusLost();
    auto ResetXformAnimation();
    auto SetConstHeading(bool);
    auto SetEllipsis(bool);
    auto SetHeading(float);
    auto SetShader(FactoryPtr<IUIShader> const&);
    auto SetTextAlignment(IGameFont::EAligment);
    auto SetTextComplexMode(bool);
    auto SetTextOffset(float, float);
    auto SetTextureRect_script(_rect<float>*);
    auto SetVTextAlignment(EVTextAlignment);
    auto SetXformLightAnim(char const*, bool);
    auto TextItemControl();
    auto Update();
    auto script_register(lua_State*);
    ~CUIStatic();
};
