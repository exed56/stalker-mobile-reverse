// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class vision_client {
public:
    auto eye_pp_s01();
    auto eye_pp_s2();
    auto feel_vision_mtl_transp(IGameObject*, unsigned int);
    auto reinit();
    auto reload(char const*);
    auto remove_links(IGameObject*);
    auto shedule_Name() const;
    auto shedule_Needed();
    auto shedule_Scale() const;
    auto shedule_Update(unsigned int);
    vision_client(CEntity*, unsigned int const&);
    ~vision_client();
};
