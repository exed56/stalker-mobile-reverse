// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace doors {
class actor {
public:
    actor(CAI_Stalker const&);
    auto add_new_door(float, doors::door*, std::__ndk1::vector<doors::door*, xalloc<doors::door*> > const&, std::__ndk1::vector<doors::door*, xalloc<doors::door*> >&, buffer_vector<doors::door*>&, doors::door_state);
    auto get_name() const;
    auto get_position() const;
    auto lua_game_object() const;
    auto need_update() const;
    auto on_door_destroy(doors::door&);
    auto process_doors(float, std::__ndk1::vector<doors::door*, xalloc<doors::door*> >&, buffer_vector<doors::door*> const&, doors::door_state, doors::door_state);
    auto revert_states(std::__ndk1::vector<doors::door*, xalloc<doors::door*> >&, doors::door_state);
    auto update_doors(std::__ndk1::vector<doors::door*, xalloc<doors::door*> > const&, float);
    ~actor();
};
} // namespace doors
