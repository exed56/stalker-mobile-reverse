// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace doors {
class manager {
public:
    auto actualize_doors_state(doors::actor&, float);
    auto is_door_blocked(doors::door*) const;
    auto is_door_locked(doors::door const*) const;
    auto lock_door(doors::door*);
    manager(Fbox3 const&);
    auto on_door_is_closed(doors::door*);
    auto on_door_is_open(doors::door*);
    auto register_door(CPhysicObject&);
    auto unlock_door(doors::door*);
    auto unregister_door(doors::door*&);
    ~manager();
};
} // namespace doors
