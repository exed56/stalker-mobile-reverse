// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPHSkeleton {
public:
    CPHSkeleton();
    auto ClearUnsplited();
    auto CopySpawnInit();
    auto Init();
    auto InitServerObject(CSE_Abstract*);
    auto Load(char const*);
    auto LoadNetState(NET_Packet&);
    auto PHSplit();
    auto ReadyForRemove();
    auto RecursiveBonesCheck(unsigned short);
    auto RespawnInit();
    auto RestoreNetState(CSE_PHSkeleton*);
    auto SaveNetState(NET_Packet&);
    auto SetAutoRemove(unsigned int);
    auto SetNotNeedSave();
    auto Spawn(CSE_Abstract*);
    auto SpawnCopy();
    auto UnsplitSingle(CPHSkeleton*);
    auto Update(unsigned int);
    ~CPHSkeleton();
};
