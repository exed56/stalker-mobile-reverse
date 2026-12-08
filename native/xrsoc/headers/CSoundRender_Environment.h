// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSoundRender_Environment {
public:
    CSoundRender_Environment();
    auto clamp();
    auto lerp(CSoundRender_Environment&, CSoundRender_Environment&, float);
    auto load(CInifile const&, shared_str const&);
    auto load(IReader*);
    auto save(IWriter*);
    auto set_default();
    auto set_identity();
    ~CSoundRender_Environment();
};
