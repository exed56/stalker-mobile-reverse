// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSoundRender_TargetA {
public:
    CSoundRender_TargetA();
    auto _destroy();
    auto _initialize();
    auto _restart();
    auto fill_parameters();
    auto ns_fill_efx();
    auto render();
    auto rewind();
    auto start(CSoundRender_Emitter*);
    auto stop();
    auto submit_all_buffers() const;
    auto submit_buffer(unsigned int) const;
    auto update();
};
