// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPHAICharacter {
public:
    CPHAICharacter();
    auto Create(float*);
    auto InitContact(dContact*, bool&, unsigned short, unsigned short);
    auto Jump(_vector3<float> const&);
    auto TryPosition(_vector3<float>, bool);
    auto UpdateStaticDamage(dContact*, SGameMtl*, bool);
    auto ValidateWalkOn();
};
