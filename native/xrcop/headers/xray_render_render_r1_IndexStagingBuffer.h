// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class IndexStagingBuffer {
public:
    auto Create(unsigned long, bool, bool);
    auto Destroy();
    auto DiscardHostBuffer();
    auto GetBufferHandle() const;
    auto GetSystemMemoryUsage() const;
    auto GetVideoMemoryUsage() const;
    auto IsValid() const;
    auto Map(unsigned long, unsigned long, bool);
    auto Unmap(bool);
    ~IndexStagingBuffer();
};
} // namespace render_r1
} // namespace render
} // namespace xray
