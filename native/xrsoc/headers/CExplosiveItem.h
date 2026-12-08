// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CExplosiveItem {
public:
    auto ActivateExplosionBox(_vector3<float> const&, _vector3<float>&);
    CExplosiveItem();
    auto GetRayExplosionSourcePos(_vector3<float>&);
    auto Hit(SHit*);
    auto Load(char const*);
    auto OnEvent(NET_Packet&, unsigned short);
    auto StartTimerEffects();
    auto UpdateCL();
    auto net_Destroy();
    auto net_Relcase(IGameObject*);
    auto shedule_Needed();
    auto shedule_Update(unsigned int);
    ~CExplosiveItem();
};
