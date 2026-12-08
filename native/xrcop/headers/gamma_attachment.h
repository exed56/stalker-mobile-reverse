// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class gamma_attachment {
public:
    auto register_script(lua_State*, luabind::class_<CScriptGameObject, luabind::bases<>, luabind::null_type, luabind::null_type>&);
    auto remove_owner(CGameObject const&);
    auto render_hud(CGameObject const&, IKinematics&, Fmatrix const&, unsigned int, IRenderable*);
};
