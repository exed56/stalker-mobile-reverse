// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPHActivationShape {
public:
    auto Activate(_vector3<float>, unsigned short, float, float, bool);
    CPHActivationShape();
    auto Create(_vector3<float>, _vector3<float>, IPhysicsShellHolder*, CPHActivationShape::EType, unsigned short);
    auto CutVelocity(float, float);
    auto Destroy();
    auto InitContact(dContact*, bool&, unsigned short, unsigned short);
    auto PhDataUpdate(float);
    auto PhTune(float);
    auto Position();
    auto Size(_vector3<float>&);
    auto dSpacedGeom();
    auto get_spatial_params();
    auto set_rotation(Fmatrix const&);
    ~CPHActivationShape();
};
