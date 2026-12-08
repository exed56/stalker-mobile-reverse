// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace sqfs {
class Image {
public:
    auto data_block(unsigned long, unsigned int, std::__ndk1::vector<unsigned char, std::__ndk1::allocator<unsigned char> >&);
    auto fragment(unsigned int, unsigned long&, unsigned int&);
    auto list(std::__ndk1::function<void (sqfs::Entry const&)> const&);
    auto meta(unsigned long, unsigned long, unsigned int, void*, unsigned long);
    auto meta_block(unsigned long, std::__ndk1::vector<unsigned char, std::__ndk1::allocator<unsigned char> >&, unsigned long&);
    auto open(char const*);
    auto pread(unsigned long, void*, unsigned long);
    auto read(sqfs::Entry const&, std::__ndk1::vector<unsigned char, std::__ndk1::allocator<unsigned char> >&);
    auto reopen(int);
    auto walk(unsigned long, std::__ndk1::basic_string<char, std::__ndk1::char_traits<char>, std::__ndk1::allocator<char> > const&, std::__ndk1::function<void (sqfs::Entry const&)> const&, int);
    ~Image();
};
} // namespace sqfs
