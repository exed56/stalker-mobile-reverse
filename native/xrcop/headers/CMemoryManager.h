// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CMemoryManager {
public:
    CMemoryManager(CEntityAlive*, CSound_UserDataVisitor*);
    auto Load(char const*);
    auto enable(IGameObject const*, bool);
    auto load(IReader&);
    auto make_object_visible_somewhen(CEntityAlive const*);
    auto memory(IGameObject const*) const;
    auto memory_position(IGameObject const*) const;
    auto memory_time(IGameObject const*) const;
    auto on_requested_spawn(IGameObject*);
    auto on_restrictions_change();
    auto reinit();
    auto reload(char const*);
    auto remove_links(IGameObject*);
    auto save(NET_Packet&) const;
    auto update(float);
    auto update_enemies(bool const&);
    ~CMemoryManager();
};
