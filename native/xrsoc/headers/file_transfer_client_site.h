// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace file_transfer {
class client_site {
public:
    client_site();
    auto on_message(NET_Packet*);
    auto start_receive_file(CMemoryWriter&, ClientID const&, fastdelegate::FastDelegate<void (file_transfer::receiving_status_t, unsigned int, unsigned int)>&);
    auto start_receive_file(shared_str const&, ClientID const&, fastdelegate::FastDelegate<void (file_transfer::receiving_status_t, unsigned int, unsigned int)>&);
    auto start_transfer_file(shared_str const&, fastdelegate::FastDelegate<void (file_transfer::sending_status_t, unsigned int, unsigned int)>&);
    auto start_transfer_file(unsigned char*, unsigned int, fastdelegate::FastDelegate<void (file_transfer::sending_status_t, unsigned int, unsigned int)>&, unsigned int);
    auto stop_obsolete_receivers();
    auto stop_receive_file(ClientID const&);
    auto stop_receiving_sessions(buffer_vector<ClientID> const&);
    auto stop_transfer_file();
    auto update_transfer();
    ~client_site();
};
} // namespace file_transfer
