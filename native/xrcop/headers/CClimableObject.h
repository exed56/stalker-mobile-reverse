// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CClimableObject {
public:
    auto AxDistToLowerP(CPHCharacter*) const;
    auto AxDistToUpperP(CPHCharacter*) const;
    auto BeforeLadder(CPHCharacter*, float) const;
    CClimableObject();
    auto Center(_vector3<float>&) const;
    auto DDAxis(_vector3<float>&) const;
    auto DDLowerP(CPHCharacter*, _vector3<float>&) const;
    auto DDNorm(_vector3<float>&) const;
    auto DDSide(_vector3<float>&) const;
    auto DDSideToAxis(CPHCharacter*, _vector3<float>&) const;
    auto DDToAxis(CPHCharacter*, _vector3<float>&) const;
    auto DDToPlain(CPHCharacter*, _vector3<float>&) const;
    auto DDUpperP(CPHCharacter*, _vector3<float>&) const;
    auto DSideToAxis(CPHCharacter*, _vector3<float>&) const;
    auto DToAxis(CPHCharacter*, _vector3<float>&) const;
    auto DToPlain(CPHCharacter*, _vector3<float>&) const;
    auto DefineClimbState(CPHCharacter*) const;
    auto InRange(CPHCharacter*) const;
    auto InTouch(CPHCharacter*) const;
    auto Load(char const*);
    auto LowerPoint(_vector3<float>&) const;
    auto ObjectContactCallback(bool&, bool, dContact&, SGameMtl*, SGameMtl*);
    auto POnAxis(CPHCharacter*, _vector3<float>&) const;
    auto Radius() const;
    auto UpdateCL();
    auto UpperPoint(_vector3<float>&) const;
    auto UsedAI_Locations();
    auto net_Destroy();
    auto net_Spawn(CSE_Abstract*);
    auto shedule_Update(unsigned int);
    ~CClimableObject();
};
