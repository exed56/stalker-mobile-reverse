// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace file_transfer {
class server_site {
public:
    auto is_receiving_active(ClientID const&) const;
    auto is_transfer_active(ClientID const&, ClientID const&) const;
    auto on_message(NET_Packet*, ClientID const&);
    server_site();
    auto start_receive_file(CMemoryWriter&, ClientID const&, fastdelegate::FastDelegate<void (file_transfer::receiving_status_t, unsigned int, unsigned int)>&);
    auto start_receive_file(shared_str const&, ClientID const&, fastdelegate::FastDelegate<void (file_transfer::receiving_status_t, unsigned int, unsigned int)>&);
    auto start_transfer_file(CMemoryWriter&, unsigned int, ClientID const&, ClientID const&, fastdelegate::FastDelegate<void (file_transfer::sending_status_t, unsigned int, unsigned int)>&, unsigned int);
    auto start_transfer_file(buffer_vector<std::__ndk1::pair<unsigned char*, unsigned int const> >&, ClientID const&, ClientID const&, fastdelegate::FastDelegate<void (file_transfer::sending_status_t, unsigned int, unsigned int)>&, unsigned int);
    auto start_transfer_file(shared_str const&, ClientID const&, ClientID const&, fastdelegate::FastDelegate<void (file_transfer::sending_status_t, unsigned int, unsigned int)>&);
    auto start_transfer_file(unsigned char*, unsigned int, ClientID const&, ClientID const&, fastdelegate::FastDelegate<void (file_transfer::sending_status_t, unsigned int, unsigned int)>&, unsigned int);
    auto stop_obsolete_receivers();
    auto stop_receive_file(ClientID const&);
    auto stop_receiving_sessions(buffer_vector<ClientID> const&);
    auto stop_transfer_file(std::__ndk1::pair<ClientID, ClientID> const&);
    auto stop_transfer_sessions(buffer_vector<std::__ndk1::pair<ClientID, ClientID> > const&);
    auto update_transfer();
    ~server_site();
};
} // namespace file_transfer
