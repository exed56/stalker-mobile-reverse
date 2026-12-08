// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIEditBox {
public:
    CUIEditBox();
    auto InitCustomEdit(_vector2<float>, _vector2<float>);
    auto InitTexture(char const*, bool);
    auto InitTextureEx(char const*, char const*, bool);
    auto IsChangedOptValue() const;
    auto SaveBackUpOptValue();
    auto SaveOptValue();
    auto SetCurrentOptValue();
    auto UndoOptValue();
    auto script_register(lua_State*);
};
