// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace file_transfer {
class buffers_vector_reader {
public:
    auto accumulate_size();
    buffers_vector_reader(buffer_vector<std::__ndk1::pair<unsigned char*, unsigned int const> >*);
    auto is_first_packet();
    auto make_data_packet(NET_Packet&, unsigned int);
    auto opened() const;
    auto read_from_current_buf(NET_Packet&, unsigned int);
    auto size();
    auto tell();
    ~buffers_vector_reader();
};
} // namespace file_transfer
