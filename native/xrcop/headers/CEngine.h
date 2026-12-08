// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CEngine {
public:
    CEngine();
    auto Destroy();
    auto Initialize(GameModule*, std::__ndk1::array<RendererModule*, 2ul> const&);
    auto OnEvent(CEvent*, unsigned long, unsigned long);
    auto OnFrame();
    ~CEngine();
};
