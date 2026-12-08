// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CFontManager {
public:
    CFontManager();
    auto GetFontByName(char const*);
    auto GetFontTexName(char const*);
    auto InitializeFont(CGameFont*&, char const*, unsigned int);
    auto InitializeFonts();
    auto OnUIReset();
    auto Render();
    ~CFontManager();
};
