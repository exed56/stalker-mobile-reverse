// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class type_motion {
public:
    auto clear();
    auto dir(CEntityAlive&, SHit const&, float&);
    auto motion(type_motion::edirection) const;
    auto set_motion(IKinematicsAnimated*, unsigned short, char const*);
    auto setup(IKinematicsAnimated*, CInifile const*, char const*, char const*);
    ~type_motion();
};
