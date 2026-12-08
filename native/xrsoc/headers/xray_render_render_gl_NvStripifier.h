// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class NvStripifier {
public:
    auto AlreadyExists(xray::render::render_gl::NvFaceInfo*, std::__ndk1::vector<xray::render::render_gl::NvFaceInfo*, xalloc<xray::render::render_gl::NvFaceInfo*> >&);
    auto AvgStripSize(std::__ndk1::vector<xray::render::render_gl::NvStripInfo*, xalloc<xray::render::render_gl::NvStripInfo*> > const&);
    auto BuildStripifyInfo(std::__ndk1::vector<xray::render::render_gl::NvFaceInfo*, xalloc<xray::render::render_gl::NvFaceInfo*> >&, std::__ndk1::vector<xray::render::render_gl::NvEdgeInfo*, xalloc<xray::render::render_gl::NvEdgeInfo*> >&);
    auto CalcNumHitsFace(xray::render::render_gl::VertexCache*, xray::render::render_gl::NvFaceInfo*);
    auto CalcNumHitsStrip(xray::render::render_gl::VertexCache*, xray::render::render_gl::NvStripInfo*);
    auto CommitStrips(std::__ndk1::vector<xray::render::render_gl::NvStripInfo*, xalloc<xray::render::render_gl::NvStripInfo*> >&, std::__ndk1::vector<xray::render::render_gl::NvStripInfo*, xalloc<xray::render::render_gl::NvStripInfo*> > const&);
    auto CountRemainingTris(std::__ndk1::__list_iterator<xray::render::render_gl::NvStripInfo*, void*>, std::__ndk1::__list_iterator<xray::render::render_gl::NvStripInfo*, void*>);
    auto CreateStrips(std::__ndk1::vector<xray::render::render_gl::NvStripInfo*, xalloc<xray::render::render_gl::NvStripInfo*> > const&, std::__ndk1::vector<int, xalloc<int> >&, bool, unsigned int&);
    auto FindAllStrips(std::__ndk1::vector<xray::render::render_gl::NvStripInfo*, xalloc<xray::render::render_gl::NvStripInfo*> >&, std::__ndk1::vector<xray::render::render_gl::NvFaceInfo*, xalloc<xray::render::render_gl::NvFaceInfo*> >&, std::__ndk1::vector<xray::render::render_gl::NvEdgeInfo*, xalloc<xray::render::render_gl::NvEdgeInfo*> >&, int);
    auto FindEdgeInfo(std::__ndk1::vector<xray::render::render_gl::NvEdgeInfo*, xalloc<xray::render::render_gl::NvEdgeInfo*> >&, int, int);
    auto FindGoodResetPoint(std::__ndk1::vector<xray::render::render_gl::NvFaceInfo*, xalloc<xray::render::render_gl::NvFaceInfo*> >&, std::__ndk1::vector<xray::render::render_gl::NvEdgeInfo*, xalloc<xray::render::render_gl::NvEdgeInfo*> >&);
    auto FindOtherFace(std::__ndk1::vector<xray::render::render_gl::NvEdgeInfo*, xalloc<xray::render::render_gl::NvEdgeInfo*> >&, int, int, xray::render::render_gl::NvFaceInfo*);
    auto FindStartPoint(std::__ndk1::vector<xray::render::render_gl::NvFaceInfo*, xalloc<xray::render::render_gl::NvFaceInfo*> >&, std::__ndk1::vector<xray::render::render_gl::NvEdgeInfo*, xalloc<xray::render::render_gl::NvEdgeInfo*> >&);
    auto FindTraversal(std::__ndk1::vector<xray::render::render_gl::NvFaceInfo*, xalloc<xray::render::render_gl::NvFaceInfo*> >&, std::__ndk1::vector<xray::render::render_gl::NvEdgeInfo*, xalloc<xray::render::render_gl::NvEdgeInfo*> >&, xray::render::render_gl::NvStripInfo*, xray::render::render_gl::NvStripStartInfo&);
    auto GetSharedVertex(xray::render::render_gl::NvFaceInfo*, xray::render::render_gl::NvFaceInfo*);
    auto GetUniqueVertexInB(xray::render::render_gl::NvFaceInfo*, xray::render::render_gl::NvFaceInfo*);
    auto IsCW(xray::render::render_gl::NvFaceInfo*, int, int);
    auto NextIsCW(int);
    auto NumNeighbors(xray::render::render_gl::NvFaceInfo*, std::__ndk1::vector<xray::render::render_gl::NvEdgeInfo*, xalloc<xray::render::render_gl::NvEdgeInfo*> >&);
    NvStripifier();
    auto RemoveSmallStrips(std::__ndk1::vector<xray::render::render_gl::NvStripInfo*, xalloc<xray::render::render_gl::NvStripInfo*> >&, std::__ndk1::vector<xray::render::render_gl::NvStripInfo*, xalloc<xray::render::render_gl::NvStripInfo*> >&, std::__ndk1::vector<xray::render::render_gl::NvFaceInfo*, xalloc<xray::render::render_gl::NvFaceInfo*> >&);
    auto SplitUpStripsAndOptimize(std::__ndk1::vector<xray::render::render_gl::NvStripInfo*, xalloc<xray::render::render_gl::NvStripInfo*> >&, std::__ndk1::vector<xray::render::render_gl::NvStripInfo*, xalloc<xray::render::render_gl::NvStripInfo*> >&, std::__ndk1::vector<xray::render::render_gl::NvEdgeInfo*, xalloc<xray::render::render_gl::NvEdgeInfo*> >&, std::__ndk1::vector<xray::render::render_gl::NvFaceInfo*, xalloc<xray::render::render_gl::NvFaceInfo*> >&);
    auto Stripify(std::__ndk1::vector<unsigned short, xalloc<unsigned short> > const&, int, int, std::__ndk1::vector<xray::render::render_gl::NvStripInfo*, xalloc<xray::render::render_gl::NvStripInfo*> >&, std::__ndk1::vector<xray::render::render_gl::NvFaceInfo*, xalloc<xray::render::render_gl::NvFaceInfo*> >&);
    auto UpdateCacheFace(xray::render::render_gl::VertexCache*, xray::render::render_gl::NvFaceInfo*);
    auto UpdateCacheStrip(xray::render::render_gl::VertexCache*, xray::render::render_gl::NvStripInfo*);
    ~NvStripifier();
};
} // namespace render_gl
} // namespace render
} // namespace xray
