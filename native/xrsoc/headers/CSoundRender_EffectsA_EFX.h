// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSoundRender_EffectsA_EFX {
public:
    CSoundRender_EffectsA_EFX();
    auto commit();
    auto create_lowpass() const;
    auto destroy_filter(unsigned int&) const;
    auto get_listener(CSoundRender_Environment&);
    auto set_listener(CSoundRender_Environment const&);
    auto set_lowpass(unsigned int, float, float) const;
    ~CSoundRender_EffectsA_EFX();
};
