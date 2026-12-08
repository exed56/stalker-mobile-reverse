// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class ai_obstacle {
public:
    auto compute_impl();
    auto compute_matrix(Fmatrix&, _vector3<float> const&);
    auto correct_position(_vector3<float>&);
    auto distance_to(_vector3<float> const&) const;
    auto on_move();
    auto prepare_inside(_vector3<float>&, _vector3<float>&);
};
