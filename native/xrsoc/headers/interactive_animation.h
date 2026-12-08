// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class interactive_animation {
public:
    auto collide();
    auto contact_callback(bool&, bool, dContact&, SGameMtl*, SGameMtl*);
    auto create_shell(CPhysicsShellHolder*);
    interactive_animation(CPhysicsShellHolder*, CBlend*);
    auto update(Fmatrix const&);
    ~interactive_animation();
};
