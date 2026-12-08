// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class CRenderTarget {
public:
    auto Begin();
    CRenderTarget();
    auto End();
    auto NeedColorMapping() const;
    auto NeedPostProcess() const;
    auto Perform() const;
    auto begin_pda();
    auto calc_tc_duality_ss(_vector2<float>&, _vector2<float>&, _vector2<float>&, _vector2<float>&);
    auto calc_tc_noise(_vector2<float>&, _vector2<float>&);
    auto copy_scope();
    auto end_pda();
    auto phase_combine(bool, bool);
    auto phase_combine_fpp(unsigned int, unsigned int, unsigned int, _vector2<float>, _vector2<float>, _vector2<float>, _vector2<float>, _vector2<float>, _vector2<float>);
    auto phase_distortion();
    auto u_setrt(xray::render::render_r1::CBackend&, resptr_core<xray::render::render_r1::CRT, xray::render::render_r1::resptrcode_crt> const&, resptr_core<xray::render::render_r1::CRT, xray::render::render_r1::resptrcode_crt> const&);
    auto u_setrt(xray::render::render_r1::CBackend&, unsigned int, unsigned int, unsigned int, unsigned int);
    auto u_setrt_base(xray::render::render_r1::CBackend&);
    ~CRenderTarget();
};
} // namespace render_r1
} // namespace render
} // namespace xray
