// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CBreakableObject {
public:
    auto ActivateBroken();
    auto ApplyExplosion(_vector3<float> const&, float);
    auto Break();
    CBreakableObject();
    auto CheckHitBreak(float, ALife::EHitType);
    auto CollisionHit(unsigned short, unsigned short, float, _vector3<float> const&, _vector3<float>&);
    auto CreateBroken();
    auto CreateUnbroken();
    auto DestroyUnbroken();
    auto Hit(SHit*);
    auto Init();
    auto Load(char const*);
    auto ProcessDamage();
    auto SendDestroy();
    auto Split();
    auto UpdateCL();
    auto UsedAI_Locations();
    auto enable_notificate();
    auto net_Destroy();
    auto net_Export(NET_Packet&);
    auto net_Import(NET_Packet&);
    auto net_Spawn(CSE_Abstract*);
    auto shedule_Update(unsigned int);
    ~CBreakableObject();
};
