// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CEngineAPI {
public:
    CEngineAPI();
    auto CreateRendererList(std::__ndk1::array<RendererModule*, 2ul> const&);
    auto Destroy();
    auto Initialize(GameModule*);
    auto SelectRenderer();
    ~CEngineAPI();
};
