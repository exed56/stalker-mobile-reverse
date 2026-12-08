// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPHActorCharacter {
public:
    CPHActorCharacter(bool);
    auto CanJump();
    auto ChooseRestrictionType(ERestrictionType, float, CPHCharacter*);
    auto ClearRestrictors();
    auto Create(float*);
    auto Destroy();
    auto Disable();
    auto InitContact(dContact*, bool&, unsigned short, unsigned short);
    auto Jump(_vector3<float> const&);
    auto PhTune(float);
    auto Restrictor(ERestrictionType);
    auto SetAcceleration(_vector3<float>);
    auto SetMaterial(unsigned short);
    auto SetObjectContactCallback(void (*)(bool&, bool, dContact&, SGameMtl*, SGameMtl*));
    auto SetPhysicsRefObject(IPhysicsShellHolder*);
    auto SetRestrictorRadius(ERestrictionType, float);
    auto ValidateWalkOn();
    auto update_last_material();
    ~CPHActorCharacter();
};
