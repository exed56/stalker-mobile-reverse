// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class D3DXRenderBase {
public:
    auto Begin();
    auto Clear();
    auto ClearTarget();
    auto Create(SDL_Window*, unsigned int&, unsigned int&, float&, float&);
    auto CreateQuadIB();
    auto DeferredLoad(bool);
    auto Destroy();
    auto DumpStatistics(IGameFont&, IPerformanceAlert*);
    auto End();
    auto GetCacheStatPolys();
    auto GetDeviceState();
    auto GetForceGPU_REF();
    auto GetImGuiTextureId(char const*);
    auto HWSupportsShaderYUV2RGB();
    auto ObtainRequiredWindowFlags(unsigned int&);
    auto OnAssetsChanged();
    auto OnDeviceCreate(char const*);
    auto OnDeviceDestroy(bool);
    auto Reset(SDL_Window*, unsigned int&, unsigned int&, float&, float&);
    auto ResourcesDeferredUnload();
    auto ResourcesDeferredUpload();
    auto ResourcesDestroyNecessaryTextures();
    auto ResourcesDumpMemoryUsage();
    auto ResourcesGetMemoryUsage(unsigned int&, unsigned int&, unsigned int&, unsigned int&);
    auto ResourcesStoreNecessaryTextures();
    auto SetCacheXform(Fmatrix&, Fmatrix&);
    auto SetupStates();
    auto model_ResetShader(IRenderVisual*, int);
    auto model_SetShader(IRenderVisual*, char const*, char const*, int);
    auto ns_find_textures(char const*, std::__ndk1::vector<shared_str, xalloc<shared_str> >&);
    auto ns_texture_load(char const*, char const*);
    auto ns_texture_loaded_name(char const*);
    auto overdrawBegin();
    auto overdrawEnd();
    auto setBrightness(float);
    auto setContrast(float);
    auto setGamma(float);
    auto updateGamma();
};
} // namespace render_r1
} // namespace render
} // namespace xray
