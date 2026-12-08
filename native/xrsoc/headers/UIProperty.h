// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class UIProperty {
public:
    UIProperty();
    auto compute_value(std::__ndk1::vector<shared_str, xalloc<shared_str> > const&);
    auto get_property();
    auto init_from_xml(CUIXml&);
    auto init_property(shared_str const&);
    auto read_value_from_section(char const*, char const*, float&);
    auto show_result(char const*);
};
