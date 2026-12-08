// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CBoxGeom {
public:
    CBoxGeom(Fobb const&);
    auto create();
    auto get_Extensions(_vector3<float> const&, float, float&, float&) const;
    auto get_local_form(Fmatrix&);
    auto get_mass(dMass&);
    auto get_max_area_dir_bt(_vector3<float>&);
    auto get_size(_vector3<float>&) const;
    auto local_center();
    auto radius();
    auto set_build_position(_vector3<float> const&);
    auto set_local_form(Fmatrix const&);
    auto set_size(_vector3<float> const&);
    auto volume();
};
