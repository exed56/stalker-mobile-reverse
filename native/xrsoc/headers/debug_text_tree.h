// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace debug {
class text_tree {
public:
    auto add_line();
    auto clear();
    auto find_node(std::__ndk1::basic_string<char, std::__ndk1::char_traits<char>, xalloc<char> > const&);
    auto find_or_add(std::__ndk1::basic_string<char, std::__ndk1::char_traits<char>, xalloc<char> > const&);
    auto prepare(int, int, std::__ndk1::vector<int, xalloc<int> >&);
    auto toggle_show(int);
};
} // namespace debug
