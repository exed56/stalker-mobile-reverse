// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class Fmatrix {
public:
    auto div(Fmatrix const&, float);
    auto div(float);
    auto getHPB(float&, float&, float&) const;
    auto identity();
    auto invert(Fmatrix const&);
    auto invert_44(Fmatrix const&);
    auto invert_b(Fmatrix const&);
    auto mapXYZ();
    auto mapXZY();
    auto mapYXZ();
    auto mapYZX();
    auto mapZXY();
    auto mapZYX();
    auto mk_xform(Fquaternion const&, _vector3<float> const&);
    auto mul(Fmatrix const&, Fmatrix const&);
    auto mul(Fmatrix const&, float);
    auto mul(float);
    auto mul_43(Fmatrix const&, Fmatrix const&);
    auto rotateX(float);
    auto rotateY(float);
    auto rotateZ(float);
    auto rotation(Fquaternion const&);
    auto rotation(_vector3<float> const&, _vector3<float> const&);
    auto rotation(_vector3<float> const&, float);
    auto scale(_vector3<float> const&);
    auto scale(float, float, float);
    auto set(Fmatrix const&);
    auto set(_vector3<float> const&, _vector3<float> const&, _vector3<float> const&, _vector3<float> const&);
    auto setHPB(float, float, float);
    auto setXYZ(float, float, float);
    auto setXYZi(float, float, float);
    auto translate(_vector3<float> const&);
    auto translate(float, float, float);
    auto transpose(Fmatrix const&);
};
