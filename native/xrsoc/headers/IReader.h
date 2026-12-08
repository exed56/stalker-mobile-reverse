// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class IReader {
public:
    auto advance(unsigned long);
    auto close();
    auto elapsed() const;
    auto find_chunk(unsigned int, bool*);
    auto open_chunk(unsigned int);
    auto open_chunk_iterator(unsigned int&, IReader*);
    auto r(void*, unsigned long);
    auto r_string(char*, unsigned long);
    auto r_string(std::__ndk1::basic_string<char, std::__ndk1::char_traits<char>, xalloc<char> >&);
    auto r_stringZ(char*, unsigned long);
    auto r_stringZ(shared_str&);
    auto r_stringZ(std::__ndk1::basic_string<char, std::__ndk1::char_traits<char>, xalloc<char> >&);
    auto seek(unsigned long);
    auto skip_stringZ();
    auto tell() const;
    auto try_r_string(char*, unsigned long);
};
