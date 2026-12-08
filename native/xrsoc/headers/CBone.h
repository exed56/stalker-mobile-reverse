// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CBone {
public:
    auto BindMove(_vector3<float> const&);
    auto BindRotate(_vector3<float> const&);
    auto BoneMove(_vector3<float> const&);
    auto BoneRotate(_vector3<float> const&, float, bool);
    CBone();
    auto ClampByLimits();
    auto CopyData(CBone*);
    auto LoadData(IReader&);
    auto Load_0(IReader&);
    auto Load_1(IReader&);
    auto Pick(float&, _vector3<float> const&, _vector3<float> const&, Fmatrix const&);
    auto ResetData();
    auto Save(IWriter&);
    auto SaveData(IWriter&);
    auto ShapeMove(_vector3<float> const&, bool);
    auto ShapeRotate(_vector3<float> const&, bool);
    auto ShapeScale(_vector3<float> const&, bool);
    auto get_obb() const;
};
