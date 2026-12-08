// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CLensFlareDescriptor {
public:
    auto AddFlare(float, float, float, char const*, char const*);
    CLensFlareDescriptor(shared_str const&, CInifile const*);
    auto OnDeviceCreate();
    auto OnDeviceDestroy();
    auto SetGradient(float, float, char const*, char const*);
    auto SetSource(float, bool, char const*, char const*);
    auto ed_show_params();
    auto save(CInifile*) const;
};
