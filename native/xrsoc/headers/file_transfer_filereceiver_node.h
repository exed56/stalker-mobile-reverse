// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace file_transfer {
class filereceiver_node {
public:
    filereceiver_node(CMemoryWriter*, fastdelegate::FastDelegate<void (file_transfer::receiving_status_t, unsigned int, unsigned int)> const&);
    filereceiver_node(shared_str const&, fastdelegate::FastDelegate<void (file_transfer::receiving_status_t, unsigned int, unsigned int)> const&);
    auto is_complete();
    auto receive_packet(NET_Packet&);
    auto signal_callback(file_transfer::receiving_status_t);
    ~filereceiver_node();
};
} // namespace file_transfer
