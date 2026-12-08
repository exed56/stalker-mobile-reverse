// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class dxImGuiRender {
public:
    auto Copy(IImGuiRender&);
    auto Frame();
    auto OnDeviceCreate(ImGuiContext*);
    auto OnDeviceDestroy();
    auto OnDeviceResetBegin();
    auto OnDeviceResetEnd();
    auto Render(ImDrawData*);
    auto SetState(ImDrawData*);
};
} // namespace render_gl
} // namespace render
} // namespace xray
