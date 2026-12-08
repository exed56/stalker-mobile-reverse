// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPHCollideValidator {
public:
    auto Init();
    auto InitObject(CPHObject&);
    auto IsAnimatedObject(CPHObject const&);
    auto IsGroupObject(CPHObject const&);
    auto LastGroupRegistred();
    auto RegisterGroup();
    auto RegisterObjToGroup(unsigned int, CPHObject&);
    auto RegisterObjToLastGroup(CPHObject&);
    auto RestoreGroupObject(CPHObject const&);
    auto SetAnimatedClass(CPHObject&);
    auto SetAnimatedClassNotCollide(CPHObject&);
    auto SetCharacterClass(CPHObject&);
    auto SetCharacterClassNotCollide(CPHObject&);
    auto SetClassSmall(CPHObject&);
    auto SetClassSmallNotCollide(CPHObject&);
    auto SetDynamicNotCollide(CPHObject&);
    auto SetNonDynamicObject(CPHObject&);
    auto SetRagDollClass(CPHObject&);
    auto SetRagDollClassNotCollide(CPHObject&);
    auto SetStaticCollision(CPHObject&, bool);
    auto SetStaticNotCollide(CPHObject&);
};
