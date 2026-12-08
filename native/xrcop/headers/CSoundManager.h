// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSoundManager {
public:
    auto Create();
    auto CreateDevicesList();
    auto Destroy();
    auto IsSoundEnabled() const;
    auto env_load();
    auto env_unload();
    auto get_env_library() const;
    auto refresh_env_library();
};
