// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class TiXmlBase {
public:
    auto ConvertUTF32ToUTF8(unsigned long, char*, int*);
    auto GetEntity(char const*, char*, int*, TiXmlEncoding);
    auto IsAlpha(unsigned char, TiXmlEncoding);
    auto IsAlphaNum(unsigned char, TiXmlEncoding);
    auto ReadName(char const*, std::__ndk1::basic_string<char, std::__ndk1::char_traits<char>, xalloc<char> >*, TiXmlEncoding);
    auto ReadText(char const*, std::__ndk1::basic_string<char, std::__ndk1::char_traits<char>, xalloc<char> >*, bool, char const*, bool, TiXmlEncoding);
    auto SkipWhiteSpace(char const*, TiXmlEncoding);
    auto StringEqual(char const*, char const*, bool, TiXmlEncoding);
};
