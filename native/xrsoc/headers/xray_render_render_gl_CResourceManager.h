// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class CResourceManager {
public:
    auto CompatibilityCheck();
    auto Create(char const*, char const*, char const*, char const*);
    auto Create(xray::render::render_gl::IBlender*, char const*, char const*, char const*, char const*);
    auto CreateGeom(_D3DVERTEXELEMENT9 const*, unsigned int, unsigned int);
    auto CreateGeom(unsigned int, unsigned int, unsigned int);
    auto DBG_VerifyGeoms();
    auto DeferredUnload();
    auto DeferredUpload();
    auto Delete(xray::render::render_gl::Shader const*);
    auto DeleteGeom(xray::render::render_gl::SGeometry const*);
    auto DestroyNecessaryTextures();
    auto Dump(bool);
    auto ED_UpdateBlender(char const*, xray::render::render_gl::IBlender*);
    auto ED_UpdateConstant(char const*, xray::render::render_gl::CConstant*);
    auto ED_UpdateMatrix(char const*, xray::render::render_gl::CMatrix*);
    auto Evict();
    auto LS_Load();
    auto LS_Unload();
    auto OnDeviceCreate(IReader*);
    auto OnDeviceCreate(char const*);
    auto OnDeviceDestroy(int);
    auto StoreNecessaryTextures();
    auto _CreateCS(char const*);
    auto _CreateConstant(char const*);
    auto _CreateConstantList(xray::render::render_gl::SConstantList&);
    auto _CreateConstantTable(xray::render::render_gl::R_constant_table&);
    auto _CreateDS(char const*);
    auto _CreateDecl(_D3DVERTEXELEMENT9 const*);
    auto _CreateElement(xray::render::render_gl::ShaderElement&&);
    auto _CreateGS(char const*);
    auto _CreateHS(char const*);
    auto _CreateMatrix(char const*);
    auto _CreateMatrixList(xray::render::render_gl::SMatrixList&);
    auto _CreatePP(char const*, char const*, char const*, char const*, char const*);
    auto _CreatePS(char const*);
    auto _CreatePass(xray::render::render_gl::SPass const&);
    auto _CreateRT(char const*, unsigned int, unsigned int, _D3DFORMAT, unsigned int, unsigned int, _flags<unsigned int>);
    auto _CreateState(xray::render::render_gl::SimulatorStates&);
    auto _CreateTexture(char const*);
    auto _CreateTextureList(xray::render::render_gl::STextureList&);
    auto _CreateVS(char const*, unsigned int);
    auto _DeleteCS(xray::render::render_gl::SCS const*);
    auto _DeleteConstant(xray::render::render_gl::CConstant const*);
    auto _DeleteConstantList(xray::render::render_gl::SConstantList const*);
    auto _DeleteConstantTable(xray::render::render_gl::R_constant_table const*);
    auto _DeleteDS(xray::render::render_gl::SDS const*);
    auto _DeleteDecl(xray::render::render_gl::SDeclaration const*);
    auto _DeleteElement(xray::render::render_gl::ShaderElement const*);
    auto _DeleteGS(xray::render::render_gl::SGS const*);
    auto _DeleteHS(xray::render::render_gl::SHS const*);
    auto _DeleteMatrix(xray::render::render_gl::CMatrix const*);
    auto _DeleteMatrixList(xray::render::render_gl::SMatrixList const*);
    auto _DeletePP(xray::render::render_gl::SPP const*);
    auto _DeletePS(xray::render::render_gl::SPS const*);
    auto _DeletePass(xray::render::render_gl::SPass const*);
    auto _DeleteRT(xray::render::render_gl::CRT const*);
    auto _DeleteState(xray::render::render_gl::SState const*);
    auto _DeleteTexture(xray::render::render_gl::CTexture const*);
    auto _DeleteTextureList(xray::render::render_gl::STextureList const*);
    auto _DeleteVS(xray::render::render_gl::SVS const*);
    auto _DumpMemoryUsage();
    auto _FindBlender(char const*);
    auto _GetBlender(char const*);
    auto _GetMemoryUsage(unsigned int&, unsigned int&, unsigned int&, unsigned int&);
    auto _LinkPP(xray::render::render_gl::SPass&);
    auto _ParseList(std::__ndk1::vector<shared_str, xalloc<shared_str> >&, char const*);
    auto _cpp_Create(char const*, char const*, char const*, char const*);
    auto _cpp_Create(xray::render::render_gl::IBlender*, char const*, char const*, char const*, char const*);
    auto _lua_Create(char const*, char const*);
    auto _lua_HasShader(char const*);
    auto ns_find_texture(char const*);
    auto ns_find_textures(char const*, std::__ndk1::vector<shared_str, xalloc<shared_str> >&);
    auto reset_begin();
    auto reset_end();
    ~CResourceManager();
};
} // namespace render_gl
} // namespace render
} // namespace xray
