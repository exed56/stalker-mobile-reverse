// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSoundMemoryManager {
public:
    auto Load(char const*);
    auto add(IGameObject const*, int, _vector3<float> const&, float);
    auto add(MemorySpace::CSoundObject const&, bool);
    auto clear_delayed_objects();
    auto enable(IGameObject const*, bool);
    auto feel_sound_new(IGameObject*, int, resptr_core<CSound_UserData, resptr_base<CSound_UserData> >, _vector3<float> const&, float);
    auto load(IReader&);
    auto on_requested_spawn(IGameObject*);
    auto reinit();
    auto reload(char const*);
    auto remove(MemorySpace::CSoundObject const*);
    auto remove_links(IGameObject*);
    auto save(NET_Packet&) const;
    auto update();
    ~CSoundMemoryManager();
};
