// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CHitMemoryManager {
public:
    auto Load(char const*);
    auto add(CEntityAlive const*);
    auto add(MemorySpace::CHitObject const&);
    auto add(float, _vector3<float> const&, IGameObject const*, short);
    auto clear_delayed_objects();
    auto enable(IGameObject const*, bool);
    auto hit(CEntityAlive const*) const;
    auto load(IReader&);
    auto on_requested_spawn(IGameObject*);
    auto reinit();
    auto reload(char const*);
    auto remove(MemorySpace::CHitObject const*);
    auto remove_links(IGameObject*);
    auto save(NET_Packet&) const;
    auto update();
    ~CHitMemoryManager();
};
