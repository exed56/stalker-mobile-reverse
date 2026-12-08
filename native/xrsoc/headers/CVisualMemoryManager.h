// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CVisualMemoryManager {
public:
    CVisualMemoryManager(CAI_Stalker*);
    CVisualMemoryManager(CCustomMonster*);
    CVisualMemoryManager(vision_client*);
    auto add_not_yet_visible_object(MemorySpace::CNotYetVisibleObject const&);
    auto add_visible_object(IGameObject const*, float, bool);
    auto add_visible_object(MemorySpace::CVisibleObject);
    auto clear_delayed_objects();
    auto current_state() const;
    auto enable(IGameObject const*, bool);
    auto feel_vision_mtl_transp(IGameObject*, unsigned int);
    auto get_object_velocity(CGameObject const*, MemorySpace::CNotYetVisibleObject const&) const;
    auto get_prev_time(CGameObject const*) const;
    auto get_visible_value(CGameObject const*, float, float, float, float, float) const;
    auto initialize();
    auto load(IReader&);
    auto mask() const;
    auto not_yet_visible_object(CGameObject const*);
    auto object_luminocity(CGameObject const*) const;
    auto object_visible_distance(CGameObject const*, float&) const;
    auto on_requested_spawn(IGameObject*);
    auto reinit();
    auto reload(char const*);
    auto remove(MemorySpace::CVisibleObject const*);
    auto remove_links(IGameObject*);
    auto save(NET_Packet&) const;
    auto should_ignore_object(IGameObject const*) const;
    auto update(float);
    auto visible(CGameObject const*, float);
    auto visible(unsigned int, float, float) const;
    auto visible_now(CGameObject const*) const;
    auto visible_object(CGameObject const*);
    auto visible_object_time_last_seen(IGameObject const*) const;
    auto visible_right_now(CGameObject const*) const;
    ~CVisualMemoryManager();
};
