// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CLevelGraph {
public:
    CLevelGraph();
    CLevelGraph(char const*);
    auto Initialize(char const*);
    auto check_position_in_direction(unsigned int, _vector3<float> const&, _vector3<float> const&, float) const;
    auto check_position_in_direction_slow(unsigned int, _vector2<float> const&, _vector2<float> const&) const;
    auto check_vertex_in_direction_slow(unsigned int, _vector2<float> const&, unsigned int) const;
    auto choose_point(_vector3<float> const&, _vector3<float> const&, LevelGraph::SContour const&, int, _vector3<float>&, int&) const;
    auto cover_in_direction(float, float, float, float, float) const;
    auto create_straight_path(unsigned int, _vector2<float> const&, _vector2<float> const&, std::__ndk1::vector<_vector3<float>, xalloc<_vector3<float> > >&, std::__ndk1::vector<unsigned int, xalloc<unsigned int> >&, bool, bool) const;
    auto create_straight_path(unsigned int, _vector3<float> const&, _vector3<float> const&, std::__ndk1::vector<_vector3<float>, xalloc<_vector3<float> > >&, std::__ndk1::vector<unsigned int, xalloc<unsigned int> >&, bool, bool) const;
    auto distance(_vector3<float> const&, LevelGraph::CLevelVertex const*) const;
    auto farthest_vertex_in_direction(unsigned int, _vector3<float> const&, _vector3<float> const&, unsigned int&, std::__ndk1::vector<bool, xalloc<bool> >*, bool) const;
    auto guess_vertex_id(unsigned int const&, _vector3<float> const&) const;
    auto mark_nodes_in_direction(unsigned int, _vector3<float> const&, _vector3<float> const&, float, std::__ndk1::vector<unsigned int, xalloc<unsigned int> >&, std::__ndk1::vector<bool, xalloc<bool> >*) const;
    auto mark_nodes_in_direction(unsigned int, _vector3<float> const&, _vector3<float> const&, std::__ndk1::vector<unsigned int, xalloc<unsigned int> >&, std::__ndk1::vector<bool, xalloc<bool> >*) const;
    auto mark_nodes_in_direction(unsigned int, _vector3<float> const&, unsigned int, std::__ndk1::vector<unsigned int, xalloc<unsigned int> >&, std::__ndk1::vector<bool, xalloc<bool> >*) const;
    auto neighbour_in_direction(_vector3<float> const&, unsigned int) const;
    auto vertex(_vector3<float> const&) const;
    auto vertex(unsigned int, _vector3<float> const&) const;
    auto vertex_id(_vector3<float> const&) const;
    ~CLevelGraph();
};
