// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUI3tButton {
public:
    CUI3tButton();
    auto Draw();
    auto DrawTexture();
    auto InitButton(_vector2<float>, _vector2<float>);
    auto InitSoundH(char const*);
    auto InitSoundT(char const*);
    auto InitTexture(char const*, bool);
    auto InitTexture(char const*, char const*, char const*, char const*, bool);
    auto OnClick();
    auto OnFocusReceive();
    auto PlaySoundH();
    auto PlaySoundT();
    auto SetHeight(float);
    auto SetTextureOffset(float, float);
    auto SetWidth(float);
    auto Update();
};
