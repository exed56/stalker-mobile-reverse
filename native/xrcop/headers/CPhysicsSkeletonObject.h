// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPhysicsSkeletonObject {
public:
    CPhysicsSkeletonObject();
    auto CreatePhysicsShell(CSE_Abstract*);
    auto Load(char const*);
    auto PHObjectPositionUpdate();
    auto SpawnInitPhysics(CSE_Abstract*);
    auto UpdateCL();
    auto UsedAI_Locations();
    auto net_Destroy();
    auto net_Save(NET_Packet&);
    auto net_SaveRelevant();
    auto net_Spawn(CSE_Abstract*);
    auto shedule_Update(unsigned int);
    ~CPhysicsSkeletonObject();
};
