// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class dxStatGraphRender {
public:
    auto Copy(IStatGraphRender&);
    auto OnDeviceCreate();
    auto OnDeviceDestroy();
    auto OnRender(CStatGraph&);
    auto RenderBack(CStatGraph&);
    auto RenderBarLines(CStatGraph&, xray::render::render_r1::FVF::L**, std::__ndk1::deque<CStatGraph::SElement, xalloc<CStatGraph::SElement> >&) const;
    auto RenderBars(CStatGraph&, xray::render::render_r1::FVF::L**, std::__ndk1::deque<CStatGraph::SElement, xalloc<CStatGraph::SElement> >&);
    auto RenderLines(CStatGraph&, xray::render::render_r1::FVF::L**, std::__ndk1::deque<CStatGraph::SElement, xalloc<CStatGraph::SElement> >&) const;
    auto RenderMarkers(CStatGraph&, xray::render::render_r1::FVF::L**, std::__ndk1::deque<CStatGraph::SMarker, xalloc<CStatGraph::SMarker> >&);
};
} // namespace render_r1
} // namespace render
} // namespace xray
