// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSoundRender_Core {
public:
    CSoundRender_Core(CSoundManager&);
    auto DumpStatistics(IGameFont&, IPerformanceAlert*);
    auto _clear();
    auto _initialize();
    auto _restart();
    auto attach_tail(CSound&, char const*);
    auto create(char const*, esound_type, unsigned int);
    auto create_scene();
    auto destroy(CSound&);
    auto destroy_scene(ISoundScene*&);
    auto env_apply();
    auto i_allow_play(CSoundRender_Emitter const*);
    auto i_create_source(char const*);
    auto i_destroy_source(CSoundRender_Source*);
    auto i_start(CSoundRender_Emitter*) const;
    auto ns_room_env();
    auto ns_room_probe(_vector3<float> const&);
    auto pause_emitters(bool);
    auto refresh_sources();
    auto render();
    auto statistic(CSound_stats*, CSound_stats_ext*);
    auto stop_emitters();
    auto update(_vector3<float> const&, _vector3<float> const&, _vector3<float> const&, _vector3<float> const&);
    auto update_listener(_vector3<float> const&, _vector3<float> const&, _vector3<float> const&, _vector3<float> const&, float);
};
