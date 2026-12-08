// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPHDestroyable {
public:
    CPHDestroyable();
    auto Destroy(unsigned short, char const*);
    auto GenSpawnReplace(unsigned short, char const*, shared_str);
    auto Init();
    auto InitServerObject(CSE_Abstract*);
    auto Load(CInifile*, char const*);
    auto Load(char const*);
    auto NotificateDestroy(CPHDestroyableNotificate*);
    auto NotificatePart(CPHDestroyableNotificate*);
    auto PhysicallyRemovePart(CPHDestroyableNotificate*);
    auto PhysicallyRemoveSelf();
    auto RespawnInit();
    auto SetFatalHit(SHit const&);
    auto SheduleUpdate(unsigned int);
};
