// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CCylinderGeom {
public:
    CCylinderGeom(Fcylinder const&);
    auto create();
    auto get_Extensions(_vector3<float> const&, float, float&, float&) const;
    auto get_local_form(Fmatrix&);
    auto get_mass(dMass&);
    auto local_center();
    auto radius();
    auto set_build_position(_vector3<float> const&);
    auto set_local_form(Fmatrix const&);
    auto set_radius(float);
    auto volume();
};
