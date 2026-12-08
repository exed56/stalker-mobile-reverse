// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class CHW {
public:
    auto BeginPixEvent(char const*) const;
    auto BeginScene();
    CHW();
    auto CreateDevice(SDL_Window*);
    auto DestroyDevice();
    auto EndPixEvent() const;
    auto EndScene();
    auto GetCurrentContext() const;
    auto GetDeviceState() const;
    auto GetSurfaceSize();
    auto HasExtension(char const*);
    auto MakeContextCurrent(IRender::RenderContext) const;
    auto OnAppActivate();
    auto OnAppDeactivate();
    auto Present();
    auto Reset();
    auto SetPrimaryAttributes(unsigned int&);
    auto ThisInstanceIsGlobal() const;
    auto UpdateViews();
    ~CHW();
};
} // namespace render_r1
} // namespace render
} // namespace xray
