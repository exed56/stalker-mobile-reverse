// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPolterTele {
public:
    CPolterTele(CPoltergeist*);
    auto load(char const*);
    auto tele_find_objects(std::__ndk1::vector<IGameObject*, xalloc<IGameObject*> >&, _vector3<float> const&);
    auto tele_fire_objects();
    auto tele_raise_objects();
    auto trace_object(IGameObject*, _vector3<float> const&);
    auto update_frame();
    auto update_schedule();
    ~CPolterTele();
};
