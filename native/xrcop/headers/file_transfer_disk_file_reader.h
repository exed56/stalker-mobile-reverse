// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace file_transfer {
class disk_file_reader {
public:
    disk_file_reader(shared_str const&);
    auto is_first_packet();
    auto make_data_packet(NET_Packet&, unsigned int);
    auto opened() const;
    auto size();
    auto tell();
    ~disk_file_reader();
};
} // namespace file_transfer
