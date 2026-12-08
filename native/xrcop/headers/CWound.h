// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CWound {
public:
    auto AddHit(float, ALife::EHitType);
    auto BloodSize();
    CWound(unsigned short);
    auto GetBoneNum();
    auto GetDestroy();
    auto GetParticleBoneNum();
    auto Incarnation(float, float);
    auto SetBoneNum(unsigned short);
    auto SetDestroy(bool);
    auto SetParticleBoneNum(unsigned short);
    auto TotalSize();
    auto TypeSize(ALife::EHitType);
    auto load(IReader&);
    auto save(NET_Packet&);
    ~CWound();
};
