// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CDangerManager {
public:
    auto Load(char const*);
    auto add(CDangerObject const&);
    auto add(MemorySpace::CHitObject const&);
    auto add(MemorySpace::CSoundObject const&);
    auto add(MemorySpace::CVisibleObject const&);
    auto do_evaluate(CDangerObject const&) const;
    auto evaluate(CDangerObject const&) const;
    auto ignore(CGameObject const*);
    auto is_useful(CDangerObject const&) const;
    auto load(IReader&);
    auto reinit();
    auto reload(char const*);
    auto remove(CDangerObject const&);
    auto remove_links(IGameObject const*);
    auto save(NET_Packet&) const;
    auto update();
    auto useful(CDangerObject const&) const;
    ~CDangerManager();
};
