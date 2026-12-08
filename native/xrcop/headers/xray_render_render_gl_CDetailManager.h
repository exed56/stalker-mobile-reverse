// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class CDetailManager {
public:
    CDetailManager();
    auto DispatchMTCalc();
    auto Load();
    auto QueryDB(int, int);
    auto Render(xray::render::render_gl::CBackend&, CFrustum const*);
    auto Unload();
    auto UpdateVisibleM();
    auto UseVS() const;
    auto WaitCalc();
    auto cache_Decompress(xray::render::render_gl::CDetailManager::Slot*);
    auto cache_Initialize();
    auto cache_Query(int, int);
    auto cache_Task(int, int, xray::render::render_gl::CDetailManager::Slot*);
    auto cache_Update(int, int, _vector3<float>&);
    auto cache_Validate();
    auto hw_Load();
    auto hw_Load_Geom();
    auto hw_Load_Shaders();
    auto hw_Render(xray::render::render_gl::CBackend&, CFrustum const*);
    auto hw_Render_dump(xray::render::render_gl::CBackend&, _vector4<float> const&, _vector4<float> const&, _vector4<float> const&, unsigned int, unsigned int, CFrustum const*);
    auto hw_Unload();
    auto soft_Load();
    auto soft_Render();
    auto soft_Unload();
    ~CDetailManager();
};
} // namespace render_gl
} // namespace render
} // namespace xray
