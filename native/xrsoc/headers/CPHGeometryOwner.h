// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPHGeometryOwner {
public:
    CPHGeometryOwner();
    auto CreateGroupSpace();
    auto DestroyGroupSpace();
    auto GeomByBoneID(unsigned short);
    auto SetMaterial(unsigned short);
    auto SetPhObjectInGeomData(CPHObject*);
    auto add_Box(Fobb const&);
    auto add_Cylinder(Fcylinder const&);
    auto add_ObjectContactCallback(void (*)(bool&, bool, dContact&, SGameMtl*, SGameMtl*));
    auto add_Shape(SBoneShape const&);
    auto add_Shape(SBoneShape const&, Fmatrix const&);
    auto add_Sphere(Fsphere const&);
    auto add_geom(CODEGeom*);
    auto build();
    auto build_Geom(CODEGeom&);
    auto build_Geom(unsigned short);
    auto calc_volume_data();
    auto clear_cashed_tries();
    auto clear_motion_history(bool);
    auto dSpacedGeometry();
    auto destroy();
    auto getRadius();
    auto get_CallbackData();
    auto get_Extensions(_vector3<float> const&, float, float&, float&) const;
    auto get_MaxAreaDir(_vector3<float>&);
    auto get_ObjectContactCallback();
    auto get_mc_data();
    auto get_mc_geoms();
    auto get_mc_kinematics(IKinematics*, _vector3<float>&, float&);
    auto get_mc_vs_transform(_vector3<float>&, Fmatrix const&);
    auto group_add(CODEGeom&);
    auto group_remove(CODEGeom&);
    auto numberOfGeoms() const;
    auto remove_ObjectContactCallback(void (*)(bool&, bool, dContact&, SGameMtl*, SGameMtl*));
    auto remove_geom(CODEGeom*);
    auto setPosition(_vector3<float> const&);
    auto setStaticForm(Fmatrix const&);
    auto set_CallbackData(void*);
    auto set_ContactCallback(void (*)(CDB::TRI*, dContactGeom*));
    auto set_ObjectContactCallback(void (*)(bool&, bool, dContact&, SGameMtl*, SGameMtl*));
    auto set_PhysicsRefObject(IPhysicsShellHolder*);
    auto set_body(dxBody*);
    ~CPHGeometryOwner();
};
