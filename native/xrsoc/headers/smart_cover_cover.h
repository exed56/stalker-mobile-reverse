// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace smart_cover {
class cover {
public:
    auto action_level_vertex_id(smart_cover::loophole const&, shared_str const&) const;
    auto best_loophole(_vector3<float> const&, float&, bool const&, bool) const;
    cover(smart_cover::object const&, intrusive_ptr<smart_cover::description, RestrictionSpace::CTimeIntrusiveBase>, bool, bool, luabind::adl::object const&);
    auto evaluate_loophole(_vector3<float> const&, smart_cover::loophole*&, smart_cover::loophole*&, float&, bool) const;
    auto evaluate_loophole_for_default_usage(_vector3<float> const&, smart_cover::loophole*&, smart_cover::loophole*&, float&) const;
    auto in_min_acceptable_range(smart_cover::loophole const&, _vector3<float> const&, float const&) const;
    auto is_position_in_danger_fov(smart_cover::loophole const&, _vector3<float> const&) const;
    auto is_position_in_fov(smart_cover::loophole const&, _vector3<float> const&) const;
    auto is_position_in_range(smart_cover::loophole const&, _vector3<float> const&) const;
    auto level_vertex_id(smart_cover::loophole const&) const;
    auto vertex(smart_cover::loophole const&, smart_cover::loophole_data&);
    ~cover();
};
} // namespace smart_cover
