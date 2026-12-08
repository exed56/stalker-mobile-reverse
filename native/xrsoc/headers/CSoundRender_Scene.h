// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSoundRender_Scene {
public:
    auto get_environment(_vector3<float> const&);
    auto get_occlusion(_vector3<float> const&, float, _vector3<float>*);
    auto get_occlusion_to(_vector3<float> const&, _vector3<float> const&, float);
    auto i_play(resptr_core<CSound, resptrcode_sound>&, unsigned int, float);
    auto ns_ray_pick(_vector3<float> const&, _vector3<float> const&, float, float&);
    auto object_relcase(IGameObject*);
    auto pause_emitters(bool);
    auto play(resptr_core<CSound, resptrcode_sound>&, IGameObject*, unsigned int, float);
    auto play_at_pos(resptr_core<CSound, resptrcode_sound>&, IGameObject*, _vector3<float> const&, unsigned int, float);
    auto play_no_feedback(resptr_core<CSound, resptrcode_sound>&, IGameObject*, unsigned int, float, _vector3<float>*, float*, float*, _vector2<float>*);
    auto set_environment(unsigned int, CSound_environment**);
    auto set_environment_size(CSound_environment*, CSound_environment**);
    auto set_geometry_env(IReader*);
    auto set_geometry_occ(CDB::MODEL*, Fbox3 const&);
    auto set_geometry_som(IReader*);
    auto set_handler(void (*)(resptr_core<CSound, resptrcode_sound> const&, float));
    auto set_user_env(CSound_environment*);
    auto stop_emitters() const;
    auto update();
    ~CSoundRender_Scene();
};
