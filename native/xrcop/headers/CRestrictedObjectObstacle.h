// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CRestrictedObjectObstacle {
public:
    CRestrictedObjectObstacle(CCustomMonster*, obstacles_query const&, obstacles_query const&);
    auto add_border(_vector3<float> const&, _vector3<float> const&) const;
    auto add_border(unsigned int, float) const;
    auto add_border(unsigned int, unsigned int) const;
    auto apply(obstacles_query const&, _vector3<float> const&, _vector3<float> const&) const;
    auto apply(obstacles_query const&, unsigned int const&) const;
    auto apply(obstacles_query const&, unsigned int const&, unsigned int const&) const;
    auto remove_border() const;
};
