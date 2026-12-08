// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CALifeSpawnRegistry {
public:
    CALifeSpawnRegistry(char const*);
    auto build_root_spawns();
    auto build_story_spawns();
    auto fill_new_spawns(CGraphVertex<CServerEntityWrapper*, unsigned short, CGraphAbstract<CServerEntityWrapper*, float, unsigned short, Loki::EmptyType> >*, std::__ndk1::vector<unsigned short, xalloc<unsigned short> >&, unsigned long, std::__ndk1::vector<unsigned short, xalloc<unsigned short> >&);
    auto fill_new_spawns(std::__ndk1::vector<unsigned short, xalloc<unsigned short> >&, unsigned long, std::__ndk1::vector<unsigned short, xalloc<unsigned short> >&);
    auto fill_new_spawns_single(CGraphVertex<CServerEntityWrapper*, unsigned short, CGraphAbstract<CServerEntityWrapper*, float, unsigned short, Loki::EmptyType> >*, std::__ndk1::vector<unsigned short, xalloc<unsigned short> >&, unsigned long, std::__ndk1::vector<unsigned short, xalloc<unsigned short> >&);
    auto load(IReader&, char const*);
    auto load(IReader&, xrGUID*);
    auto load(char const*);
    auto load_updates(IReader&);
    auto save(IWriter&);
    auto save_updates(IWriter&);
    ~CALifeSpawnRegistry();
};
