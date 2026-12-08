// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CRayPick {
public:
    CRayPick();
    CRayPick(_vector3<float> const&, _vector3<float> const&, float, collide::rq_target, CScriptGameObject*);
    auto get_distance();
    auto get_element();
    auto get_object();
    auto get_result();
    auto query();
    auto set_direction(_vector3<float>&);
    auto set_flags(collide::rq_target);
    auto set_ignore_object(CScriptGameObject*);
    auto set_position(_vector3<float>&);
    auto set_range(float);
};
