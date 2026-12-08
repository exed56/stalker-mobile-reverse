// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CRocketLauncher {
public:
    auto AttachRocket(unsigned short, CGameObject*);
    CRocketLauncher();
    auto DetachRocket(unsigned short, bool);
    auto LaunchRocket(Fmatrix const&, _vector3<float> const&, _vector3<float> const&);
    auto Load(char const*);
    auto SpawnRocket(shared_str const&, CGameObject*);
    auto dropCurrentRocket();
    auto getCurrentRocket();
    auto getRocketCount();
    ~CRocketLauncher();
};
