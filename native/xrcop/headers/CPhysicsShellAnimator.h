// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPhysicsShellAnimator {
public:
    CPhysicsShellAnimator(CPhysicsShell*, CInifile const*, char const*);
    auto CreateJoint(CPHElement*);
    auto CreateJoints(char const*);
    auto OnFrame();
    ~CPhysicsShellAnimator();
};
