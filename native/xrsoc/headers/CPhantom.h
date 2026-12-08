// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPhantom {
public:
    CPhantom();
    auto Hit(SHit*);
    auto Load(char const*);
    auto OnDeadState();
    auto OnFlyState();
    auto OnIdleState();
    auto PlayParticles(shared_str const&, int, Fmatrix const&);
    auto PsyHit(IGameObject const*, float);
    auto SwitchToState_internal(CPhantom::EState);
    auto UpdateCL();
    auto UpdateFlyMedia();
    auto UpdatePosition(_vector3<float> const&);
    auto XFORM_center();
    auto animation_end_callback(CBlend*);
    auto load(IReader&);
    auto net_Destroy();
    auto net_Export(NET_Packet&);
    auto net_Import(NET_Packet&);
    auto net_Spawn(CSE_Abstract*);
    auto save(NET_Packet&);
    auto shedule_Update(unsigned int);
    ~CPhantom();
};
