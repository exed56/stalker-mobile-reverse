// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CDestroyablePhysicsObject {
public:
    CDestroyablePhysicsObject();
    auto CanRemoveObject();
    auto Destroy();
    auto Hit(SHit*);
    auto InitServerObject(CSE_Abstract*);
    auto OnChangeVisual();
    auto PPhysicsShellHolder();
    auto _construct();
    auto net_Destroy();
    auto net_Spawn(CSE_Abstract*);
    auto shedule_Update(unsigned int);
    ~CDestroyablePhysicsObject();
};
