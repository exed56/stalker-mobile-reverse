// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CODEGeom {
public:
    CODEGeom();
    auto add_obj_contact_cb(void (*)(bool&, bool, dContact&, SGameMtl*, SGameMtl*));
    auto add_self_mass(dMass&, _vector3<float> const&);
    auto add_self_mass(dMass&, _vector3<float> const&, float);
    auto add_to_space(dxSpace*);
    auto build(_vector3<float> const&);
    auto clear_cashed_tries();
    auto clear_motion_history(bool);
    auto collide_fluids() const;
    auto destroy();
    auto get_Box(Fmatrix&, _vector3<float>&) const;
    auto get_callback_data();
    auto get_final_tx(dxGeom*, float const*&, float const*&, float*, float*);
    auto get_final_tx_bt(float const*&, float const*&, float*, float*) const;
    auto get_global_center_bt(_vector3<float>&);
    auto get_local_center_bt(_vector3<float>&);
    auto get_local_form_bt(Fmatrix&);
    auto get_mass(dMass&, _vector3<float> const&);
    auto get_mass(dMass&, _vector3<float> const&, float);
    auto get_xform(Fmatrix&) const;
    auto init();
    auto move_local_basis(Fmatrix const&);
    auto remove_from_space(dxSpace*);
    auto remove_obj_contact_cb(void (*)(bool&, bool, dContact&, SGameMtl*, SGameMtl*));
    auto set_body(dxBody*);
    auto set_build_position(_vector3<float> const&);
    auto set_callback_data(void*);
    auto set_contact_cb(void (*)(CDB::TRI*, dContactGeom*));
    auto set_local_form_bt(Fmatrix const&);
    auto set_material(unsigned short);
    auto set_obj_contact_cb(void (*)(bool&, bool, dContact&, SGameMtl*, SGameMtl*));
    auto set_ph_object(CPHObject*);
    auto set_ref_object(IPhysicsShellHolder*);
    auto set_static_ref_form(Fmatrix const&);
    ~CODEGeom();
};
