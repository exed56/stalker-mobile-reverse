// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CEnvAmbient {
public:
    auto create_effect(CInifile const&, char const*);
    auto create_sound_channel(CInifile const&, char const*, char const*);
    auto destroy();
    auto load(CInifile const&, CInifile const&, CInifile const&, shared_str const&);
    ~CEnvAmbient();
};
