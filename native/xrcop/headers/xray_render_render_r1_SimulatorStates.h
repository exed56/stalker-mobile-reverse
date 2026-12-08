// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class SimulatorStates {
public:
    auto clear();
    auto equal(xray::render::render_r1::SimulatorStates&);
    auto record(xray::render::render_r1::glState*&);
    auto set_RS(unsigned int, unsigned int);
    auto set_SAMP(unsigned int, unsigned int, unsigned int);
    auto set_TSS(unsigned int, unsigned int, unsigned int);
};
} // namespace render_r1
} // namespace render
} // namespace xray
