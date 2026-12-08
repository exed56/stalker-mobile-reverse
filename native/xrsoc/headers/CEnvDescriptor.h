// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CEnvDescriptor {
public:
    auto ed_show_params(CEnvironment const&);
    auto load(CEnvironment&, CInifile const&, char const*);
    auto on_device_create();
    auto on_device_destroy();
    auto on_prepare();
    auto on_unload();
    auto save(CInifile&, char const*) const;
};
