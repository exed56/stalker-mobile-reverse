// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class CDrawUtilities {
public:
    auto DD_DrawFace_begin(int);
    auto DD_DrawFace_end();
    auto DD_DrawFace_flush(int);
    auto DD_DrawFace_push(_vector3<float> const&, _vector3<float> const&, _vector3<float> const&, unsigned int);
    auto DrawAABB(Fmatrix const&, _vector3<float> const&, _vector3<float> const&, unsigned int, unsigned int, int, int);
    auto DrawAABB(_vector3<float> const&, _vector3<float> const&, unsigned int, unsigned int, int, int);
    auto DrawAxis(Fmatrix const&);
    auto DrawBox(_vector3<float> const&, _vector3<float> const&, int, int, unsigned int, unsigned int);
    auto DrawCone(Fmatrix const&, _vector3<float> const&, _vector3<float> const&, float, float, unsigned int, unsigned int, int, int);
    auto DrawCross(_vector3<float> const&, float, float, float, float, float, float, unsigned int, int);
    auto DrawCylinder(Fmatrix const&, _vector3<float> const&, _vector3<float> const&, float, float, unsigned int, unsigned int, int, int);
    auto DrawDirectionalLight(_vector3<float> const&, _vector3<float> const&, float, float, unsigned int);
    auto DrawEntity(unsigned int, resptr_core<xray::render::render_r1::Shader, xray::render::render_r1::resptrcode_shader>);
    auto DrawFace(_vector3<float> const&, _vector3<float> const&, _vector3<float> const&, unsigned int, unsigned int, int, int);
    auto DrawFlag(_vector3<float> const&, float, float, float, float, unsigned int, int);
    auto DrawGrid();
    auto DrawIdentBox(int, int, unsigned int, unsigned int);
    auto DrawIdentCone(int, int, unsigned int, unsigned int);
    auto DrawIdentCylinder(int, int, unsigned int, unsigned int);
    auto DrawIdentSphere(int, int, unsigned int, unsigned int);
    auto DrawIdentSpherePart(int, int, unsigned int, unsigned int);
    auto DrawJoint(_vector3<float> const&, float, unsigned int);
    auto DrawLine(_vector3<float> const&, _vector3<float> const&, unsigned int);
    auto DrawLineSphere(_vector3<float> const&, float, unsigned int, int);
    auto DrawLink(_vector3<float> const&, _vector3<float> const&, float, unsigned int);
    auto DrawOBB(Fmatrix const&, Fobb const&, unsigned int, unsigned int);
    auto DrawObjectAxis(Fmatrix const&, float, int);
    auto DrawPivot(_vector3<float> const&, float);
    auto DrawPlane(_vector3<float> const&, _vector2<float> const&, _vector3<float> const&, unsigned int, unsigned int, int, int, int);
    auto DrawPlane(_vector3<float> const&, _vector3<float> const&, _vector2<float> const&, unsigned int, unsigned int, int, int, int);
    auto DrawPointLight(_vector3<float> const&, float, unsigned int);
    auto DrawPrimitiveL(_D3DPRIMITIVETYPE, unsigned int, _vector3<float>*, int, unsigned int, int, int);
    auto DrawPrimitiveLIT(_D3DPRIMITIVETYPE, unsigned int, xray::render::render_r1::FVF::LIT*, int, int, int);
    auto DrawPrimitiveTL(_D3DPRIMITIVETYPE, unsigned int, xray::render::render_r1::FVF::TL*, int, int, int);
    auto DrawRectangle(_vector3<float> const&, _vector3<float> const&, _vector3<float> const&, unsigned int, unsigned int, int, int);
    auto DrawRomboid(_vector3<float> const&, float, unsigned int);
    auto DrawSelectionBox(_vector3<float> const&, _vector3<float> const&, unsigned int*);
    auto DrawSelectionRect(_vector2<int> const&, _vector2<int> const&);
    auto DrawSound(_vector3<float> const&, float, unsigned int);
    auto DrawSphere(Fmatrix const&, _vector3<float> const&, float, unsigned int, unsigned int, int, int);
    auto DrawSpotLight(_vector3<float> const&, _vector3<float> const&, float, float, unsigned int);
    auto OnDeviceCreate();
    auto OnDeviceDestroy();
    auto OnRender();
    auto OutText(_vector3<float> const&, char const*, unsigned int, unsigned int);
    auto UpdateGrid(int, float, int);
    auto dbgDrawEdge(_vector3<float> const&, _vector3<float> const&, unsigned int, char const*);
    auto dbgDrawFace(_vector3<float> const&, _vector3<float> const&, _vector3<float> const&, unsigned int, char const*);
    auto dbgDrawPlacement(_vector3<float> const&, int, unsigned int, char const*, unsigned int);
    auto dbgDrawVert(_vector3<float> const&, unsigned int, char const*);
};
} // namespace render_r1
} // namespace render
} // namespace xray
