// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUITextureMaster {
public:
    auto FindItem(shared_str const&, TEX_INFO&);
    auto FindItem(shared_str const&, char const*);
    auto FindItem(shared_str const&, char const*, TEX_INFO&);
    auto FreeCachedShaders();
    auto FreeTexInfo();
    auto GetTextureFileName(char const*);
    auto GetTextureHeight(shared_str const&);
    auto GetTextureHeight(shared_str const&, float&);
    auto GetTextureRect(shared_str const&);
    auto GetTextureShader(shared_str const&, FactoryPtr<IUIShader>&);
    auto GetTextureWidth(shared_str const&);
    auto GetTextureWidth(shared_str const&, float&);
    auto InitTexture(shared_str const&, CUIStaticItem*, shared_str const&);
    auto InitTexture(shared_str const&, shared_str const&, FactoryPtr<IUIShader>&, _rect<float>&);
    auto ItemExist(shared_str const&);
    auto ParseShTexInfo(CUIXml&, bool);
    auto ParseShTexInfo(char const*);
    auto ParseShTexInfo(char const*, char const*);
    auto script_register(lua_State*);
};
