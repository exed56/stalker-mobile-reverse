// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class VertexStagingBuffer {
public:
    auto Create(unsigned long, bool);
    auto Destroy();
    auto DiscardHostBuffer();
    auto GetBufferHandle() const;
    auto GetSystemMemoryUsage() const;
    auto GetVideoMemoryUsage() const;
    auto IsValid() const;
    auto Map(unsigned long, unsigned long, bool);
    auto Unmap(bool);
    ~VertexStagingBuffer();
};
} // namespace render_gl
} // namespace render
} // namespace xray
