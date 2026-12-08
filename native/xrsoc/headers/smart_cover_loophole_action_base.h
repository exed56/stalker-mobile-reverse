// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace smart_cover {
class loophole_action_base {
public:
    auto enemy_in_fov() const;
    loophole_action_base(CAI_Stalker*, char const*);
    auto nearest_loophole_direction(_vector3<float> const&) const;
    auto process_default(bool const&);
    auto process_enemy(bool const&);
    auto process_fire_object(bool const&);
    auto process_fire_position(bool const&);
    auto setup_sight(bool const&);
};
} // namespace smart_cover
