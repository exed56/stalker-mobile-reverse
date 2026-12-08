// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSoundRender_Emitter {
public:
    CSoundRender_Emitter(CSoundRender_Scene*);
    auto Event_Propagade();
    auto Event_ReleaseOwner();
    auto acquire_blocks();
    auto begin_render();
    auto cancel();
    auto discard_prefilled_blocks();
    auto dispatch_prefill();
    auto fill_all_blocks();
    auto fill_block(void*, unsigned int);
    auto fill_data(void*, unsigned int, unsigned int);
    auto get_bytes_total() const;
    auto get_cursor(bool) const;
    auto get_length_sec() const;
    auto i_stop();
    auto move_cursor(int);
    auto obtain_block();
    auto occ_gain() const;
    auto pause(bool, int);
    auto play_time();
    auto priority() const;
    auto release_blocks();
    auto render();
    auto rewind();
    auto set_cursor(unsigned int);
    auto set_frequency(float);
    auto set_position(_vector3<float> const&);
    auto set_time(float);
    auto start(resptr_core<CSound, resptrcode_sound> const&, unsigned int, float);
    auto stop(bool);
    auto stop_target();
    auto switch_to_2D();
    auto switch_to_3D();
    auto update(float, float);
    auto update_culling(float);
    auto update_environment(float);
    auto wait_prefill() const;
    ~CSoundRender_Emitter();
};
