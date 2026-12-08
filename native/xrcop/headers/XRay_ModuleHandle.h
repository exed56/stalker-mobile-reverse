// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace XRay {
class ModuleHandle {
public:
    auto Close();
    auto GetProcAddress(char const*) const;
    auto IsLoaded() const;
    ModuleHandle(bool);
    ModuleHandle(char const*, bool);
    auto Open(char const*);
    auto operator()() const;
    ~ModuleHandle();
};
} // namespace XRay
