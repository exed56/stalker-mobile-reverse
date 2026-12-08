// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CLensFlare {
public:
    auto AppendDef(shared_str);
    CLensFlare();
    auto OnDeviceCreate();
    auto OnDeviceDestroy();
    auto OnFrame(CEnvDescriptorMixer const&, float);
    auto Render(bool, bool, bool);
    auto save(bool) const;
    ~CLensFlare();
};
