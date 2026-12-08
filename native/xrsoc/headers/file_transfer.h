// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class file_transfer {
public:
    auto make_abort_packet(NET_Packet&, ClientID const&);
    auto make_reject_packet(NET_Packet&, ClientID const&);
    auto split_received_to_buffers(unsigned char*, unsigned int, buffer_vector<std::__ndk1::pair<unsigned char const*, unsigned int const> >&);
};
