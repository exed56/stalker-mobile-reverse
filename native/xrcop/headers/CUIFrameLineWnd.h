// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIFrameLineWnd {
public:
    CUIFrameLineWnd(char const*);
    auto Draw();
    auto DrawElements() const;
    auto FillDebugInfo();
    auto FillDebugTree(CUIDebugState const&);
    auto GetTitleText(bool);
    auto InitTexture(char const*, bool);
    auto InitTextureEx(char const*, char const*, bool);
    auto SetHorizontal(bool);
    auto script_register(lua_State*);
};
