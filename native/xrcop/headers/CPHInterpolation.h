// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPHInterpolation {
public:
    CPHInterpolation();
    auto GetPosition(_vector3<float>&, unsigned short);
    auto GetRotation(Fquaternion&, unsigned short);
    auto InterpolatePosition(_vector3<float>&);
    auto InterpolateRotation(Fmatrix&);
    auto ResetPositions();
    auto ResetRotations();
    auto SetBody(dxBody*);
    auto SetPosition(_vector3<float> const&, unsigned short);
    auto SetRotation(Fquaternion const&, unsigned short);
    auto UpdatePositions();
    auto UpdateRotations();
};
