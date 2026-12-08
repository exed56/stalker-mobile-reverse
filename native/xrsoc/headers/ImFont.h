// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class ImFont {
public:
    auto AddRemapChar(unsigned short, unsigned short);
    auto CalcTextSizeA(float, float, float, char const*, char const*, char const**);
    auto CalcWordWrapPosition(float, char const*, char const*, float);
    auto ClearOutputData();
    auto GetFontBaked(float, float);
    ImFont();
    auto IsGlyphInFont(unsigned short);
    auto IsGlyphRangeUnused(unsigned int, unsigned int);
    auto RenderChar(ImDrawList*, float, ImVec2 const&, unsigned int, unsigned short, ImVec4 const*);
    auto RenderText(ImDrawList*, float, ImVec2 const&, unsigned int, ImVec4 const&, char const*, char const*, float, int);
    ~ImFont();
};
