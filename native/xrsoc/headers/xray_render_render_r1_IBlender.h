// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class IBlender {
public:
    auto Compile(xray::render::render_r1::CBlender_Compile&);
    auto Create(unsigned long);
    auto Destroy(xray::render::render_r1::IBlender*&);
    IBlender();
    auto Load(IReader&, unsigned short);
    auto Save(IWriter&);
    ~IBlender();
};
} // namespace render_r1
} // namespace render
} // namespace xray
