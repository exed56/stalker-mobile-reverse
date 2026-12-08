// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class death_anims {
public:
    auto clear();
    death_anims();
    auto motion(CEntityAlive&, SHit const&, float&) const;
    auto setup(IKinematicsAnimated*, char const*, CInifile const*);
    ~death_anims();
};
