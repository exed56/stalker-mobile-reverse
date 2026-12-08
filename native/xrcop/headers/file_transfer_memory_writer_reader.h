// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace file_transfer {
class memory_writer_reader {
public:
    auto is_first_packet();
    auto make_data_packet(NET_Packet&, unsigned int);
    memory_writer_reader(CMemoryWriter*, unsigned int);
    auto opened() const;
    auto size();
    auto tell();
    ~memory_writer_reader();
};
} // namespace file_transfer
