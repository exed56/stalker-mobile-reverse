// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class NvStripInfo {
public:
    auto Build(std::__ndk1::vector<xray::render::render_gl::NvEdgeInfo*, xalloc<xray::render::render_gl::NvEdgeInfo*> >&, std::__ndk1::vector<xray::render::render_gl::NvFaceInfo*, xalloc<xray::render::render_gl::NvFaceInfo*> >&);
    auto Combine(std::__ndk1::vector<xray::render::render_gl::NvFaceInfo*, xalloc<xray::render::render_gl::NvFaceInfo*> > const&, std::__ndk1::vector<xray::render::render_gl::NvFaceInfo*, xalloc<xray::render::render_gl::NvFaceInfo*> > const&);
    auto SharesEdge(xray::render::render_gl::NvFaceInfo const*, std::__ndk1::vector<xray::render::render_gl::NvEdgeInfo*, xalloc<xray::render::render_gl::NvEdgeInfo*> >&);
    auto Unique(std::__ndk1::vector<xray::render::render_gl::NvFaceInfo*, xalloc<xray::render::render_gl::NvFaceInfo*> >&, xray::render::render_gl::NvFaceInfo*);
};
} // namespace render_gl
} // namespace render
} // namespace xray
