// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CHitMarker {
public:
    auto AddGrenade_ForMark(CGrenade*);
    CHitMarker();
    auto Hit(_vector3<float> const&);
    auto InitShader(char const*);
    auto InitShader_Grenade(char const*);
    auto Render();
    auto Update_GrenadeView(_vector3<float>&);
    auto net_Relcase(IGameObject*);
    ~CHitMarker();
};
