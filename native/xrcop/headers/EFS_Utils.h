// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class EFS_Utils {
public:
    auto AppendFolderToName(char const*, char*, unsigned long, int, int);
    auto AppendFolderToName(char*, unsigned long, int, int);
    auto ChangeFileExt(char const*, char const*);
    auto ChangeFileExt(std::__ndk1::basic_string<char, std::__ndk1::char_traits<char>, xalloc<char> > const&, char const*);
    auto ExcludeBasePath(char const*, char const*);
    auto ExtractFileExt(char const*);
    auto ExtractFileName(char const*);
    auto ExtractFilePath(char const*);
    auto GenerateName(char const*, char const*, char const*, char*, unsigned long);
    auto GetOpenNameInternal(char const*, char*, unsigned long, bool, char const*, int);
    auto GetSaveName(char const*, char (&) [8192], char const*, int);
};
