// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace file_transfer {
class filetransfer_node {
public:
    auto calculate_chunk_size(unsigned int, unsigned int);
    filetransfer_node(CMemoryWriter*, unsigned int, unsigned int, fastdelegate::FastDelegate<void (file_transfer::sending_status_t, unsigned int, unsigned int)> const&, unsigned int);
    filetransfer_node(buffer_vector<std::__ndk1::pair<unsigned char*, unsigned int const> >*, unsigned int, fastdelegate::FastDelegate<void (file_transfer::sending_status_t, unsigned int, unsigned int)> const&, unsigned int);
    filetransfer_node(shared_str const&, unsigned int, fastdelegate::FastDelegate<void (file_transfer::sending_status_t, unsigned int, unsigned int)> const&);
    filetransfer_node(unsigned char*, unsigned int, unsigned int, fastdelegate::FastDelegate<void (file_transfer::sending_status_t, unsigned int, unsigned int)> const&, unsigned int);
    auto is_complete();
    auto is_ready_to_send();
    auto make_data_packet(NET_Packet&);
    auto opened() const;
    auto signal_callback(file_transfer::sending_status_t);
    ~filetransfer_node();
};
} // namespace file_transfer
