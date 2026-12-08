// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CControlPathBuilder {
public:
    CControlPathBuilder(CCustomMonster*);
    auto build_special(_vector3<float> const&, unsigned int, unsigned int);
    auto can_use_distributed_computations(unsigned int) const;
    auto find_nearest_vertex(unsigned int const&, _vector3<float> const&, float const&);
    auto fix_position(_vector3<float> const&, unsigned int, _vector3<float>&);
    auto get_node_in_radius(unsigned int, float, float, unsigned int, unsigned int&);
    auto is_moving_on_path();
    auto is_path_built();
    auto is_path_end(float);
    auto load(char const*);
    auto make_inactual();
    auto on_build_path();
    auto on_travel_point_change(unsigned int const&);
    auto reinit();
    auto update_schedule();
    auto valid_and_accessible(_vector3<float>&, unsigned int);
    auto valid_destination(_vector3<float> const&, unsigned int);
    ~CControlPathBuilder();
};
