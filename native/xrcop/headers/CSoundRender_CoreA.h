// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSoundRender_CoreA {
public:
    CSoundRender_CoreA(CSoundManager&);
    auto _clear();
    auto _initialize();
    auto _initialize_devices_list();
    auto _restart();
    auto set_master_volume(float);
    auto update_listener(_vector3<float> const&, _vector3<float> const&, _vector3<float> const&, _vector3<float> const&, float);
};
