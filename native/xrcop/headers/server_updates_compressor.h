// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class server_updates_compressor {
public:
    auto begin_updates();
    auto create_update_bin_writer();
    auto deinit_compression();
    auto end_updates(std::__ndk1::__wrap_iter<NET_Packet* const*>&, std::__ndk1::__wrap_iter<NET_Packet* const*>&);
    auto flush_accumulative_buffer();
    auto get_current_dest();
    auto goto_next_dest();
    auto init_compression();
    server_updates_compressor();
    auto write_update_for(unsigned short, NET_Packet&);
    ~server_updates_compressor();
};
