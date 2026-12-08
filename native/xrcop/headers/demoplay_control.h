// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class demoplay_control {
public:
    auto activate_filer(demoplay_control::EAction, shared_str const&);
    auto cancel_pause_on();
    auto deactivate_filter();
    demoplay_control();
    auto on_artefactcapturing_impl(unsigned int, unsigned int, NET_Packet&);
    auto on_artefactdelivering_impl(unsigned int, unsigned int, NET_Packet&);
    auto on_artefactloosing_impl(unsigned int, unsigned int, NET_Packet&);
    auto on_die_impl(unsigned int, unsigned int, NET_Packet&);
    auto on_kill_impl(unsigned int, unsigned int, NET_Packet&);
    auto on_round_start_impl(unsigned int, unsigned int, NET_Packet&);
    auto pause_on(demoplay_control::EAction, shared_str const&);
    auto process_action();
    auto rewind_until(demoplay_control::EAction, shared_str const&, fastdelegate::FastDelegate<void ()>);
    auto stop_rewind();
    ~demoplay_control();
};
