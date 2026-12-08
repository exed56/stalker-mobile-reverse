// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
namespace PS {
class CPGDef {
public:
    CPGDef();
    auto Load(IReader&);
    auto Load2(CInifile&);
    auto Save(IWriter&);
    auto Save2(CInifile&);
    auto SetName(char const*);
    ~CPGDef();
};
} // namespace PS
} // namespace render_r1
} // namespace render
} // namespace xray
