// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class obstacles_query {
public:
    auto compute_area();
    auto merge(_vector3<float> const&, float const&, obstacles_query const&);
    auto merge(obstacles_query const&);
    auto merge(std::__ndk1::vector<unsigned int, xalloc<unsigned int> > const&);
    auto objects_changed(_vector3<float> const&, float const&) const;
    auto remove_links(IGameObject*);
    auto remove_objects(_vector3<float> const&, float const&);
    auto set_intersection(obstacles_query const&);
};
