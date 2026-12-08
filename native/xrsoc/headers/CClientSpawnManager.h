// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CClientSpawnManager {
public:
    auto add(unsigned short, unsigned short, CClientSpawnManager::CSpawnCallback&);
    auto add(unsigned short, unsigned short, fastdelegate::FastDelegate<void (IGameObject*)> const&);
    auto add(unsigned short, unsigned short, luabind::functor<void> const&);
    auto add(unsigned short, unsigned short, luabind::functor<void> const&, luabind::adl::object const&);
    auto callback(CClientSpawnManager::CSpawnCallback&, IGameObject*);
    auto callback(IGameObject*);
    auto callback(unsigned short, unsigned short) const;
    auto clear();
    auto clear(unsigned short);
    auto merge_spawn_callbacks(CClientSpawnManager::CSpawnCallback&, CClientSpawnManager::CSpawnCallback&);
    auto remove(std::__ndk1::map<unsigned short, CClientSpawnManager::CSpawnCallback, std::__ndk1::less<unsigned short>, xalloc<std::__ndk1::pair<unsigned short const, CClientSpawnManager::CSpawnCallback> > >&, unsigned short, unsigned short, bool);
    auto remove(unsigned short, unsigned short);
    auto script_register(lua_State*);
    ~CClientSpawnManager();
};
