// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class CModelPool {
public:
    CModelPool();
    auto ClearPool(int);
    auto Create(char const*, IReader*);
    auto CreateChild(char const*, IReader*);
    auto CreatePE(xray::render::render_gl::PS::CPEDef*);
    auto CreatePG(xray::render::render_gl::PS::CPGDef*);
    auto Delete(xray::render::render_gl::dxRender_Visual*&, int);
    auto DeleteInternal(xray::render::render_gl::dxRender_Visual*&, int);
    auto DeleteQueue();
    auto Destroy();
    auto Discard(xray::render::render_gl::dxRender_Visual*&, int);
    auto Instance_Create(unsigned int);
    auto Instance_Duplicate(xray::render::render_gl::dxRender_Visual*);
    auto Instance_Find(char const*);
    auto Instance_Load(char const*, IReader*, int);
    auto Instance_Load(char const*, int);
    auto Instance_Register(char const*, xray::render::render_gl::dxRender_Visual*);
    auto Prefetch();
    auto dump();
    auto memory_stats(unsigned int&, unsigned int&, unsigned int&, unsigned int&);
    auto ns_prefetch_level();
    ~CModelPool();
};
} // namespace render_gl
} // namespace render
} // namespace xray
