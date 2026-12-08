// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace doors {
class door {
public:
    auto change_state(doors::actor*);
    auto change_state(doors::actor*, doors::door_state);
    auto change_state(doors::actor*, doors::door_state, doors::door_state);
    door(CPhysicObject*);
    auto get_matrix() const;
    auto get_vector(doors::door_state) const;
    auto is_blocked(doors::door_state) const;
    auto is_locked(doors::door_state) const;
    auto lock();
    auto on_change_state(doors::door_state);
    auto position() const;
    auto unlock();
    ~door();
};
} // namespace doors
