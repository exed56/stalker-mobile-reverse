// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class CHOM {
public:
    CHOM();
    auto Disable();
    auto DispatchMTRender();
    auto DumpStatistics(IGameFont&, IPerformanceAlert*);
    auto Enable();
    auto Load();
    auto Render(CFrustum&);
    auto Render_DB(CFrustum&);
    auto Unload();
    auto visible(Fbox2 const&, float) const;
    auto visible(Fbox3 const&) const;
    auto visible(svector<_vector3<float>, 48ul> const&) const;
    auto visible(vis_data&) const;
    ~CHOM();
};
} // namespace render_gl
} // namespace render
} // namespace xray
