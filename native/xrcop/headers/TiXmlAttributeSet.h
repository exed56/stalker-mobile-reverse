// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class TiXmlAttributeSet {
public:
    auto Add(TiXmlAttribute*);
    auto Find(char const*) const;
    auto Find(std::__ndk1::basic_string<char, std::__ndk1::char_traits<char>, xalloc<char> > const&) const;
    auto Remove(TiXmlAttribute*);
    TiXmlAttributeSet();
    ~TiXmlAttributeSet();
};
