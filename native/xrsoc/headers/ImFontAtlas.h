// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class ImFontAtlas {
public:
    auto AddCustomRect(int, int, ImFontAtlasRect*);
    auto AddFont(ImFontConfig const*);
    auto AddFontDefault(ImFontConfig const*);
    auto AddFontDefaultBitmap(ImFontConfig const*);
    auto AddFontDefaultVector(ImFontConfig const*);
    auto AddFontFromFileTTF(char const*, float, ImFontConfig const*, unsigned short const*);
    auto AddFontFromMemoryCompressedBase85TTF(char const*, float, ImFontConfig const*, unsigned short const*);
    auto AddFontFromMemoryCompressedTTF(void const*, int, float, ImFontConfig const*, unsigned short const*);
    auto AddFontFromMemoryTTF(void*, int, float, ImFontConfig const*, unsigned short const*);
    auto Clear();
    auto ClearFonts();
    auto ClearInputData();
    auto ClearTexData();
    auto CompactCache();
    auto GetCustomRect(int, ImFontAtlasRect*) const;
    auto GetGlyphRangesDefault();
    ImFontAtlas();
    auto RemoveCustomRect(int);
    auto RemoveFont(ImFont*);
    auto SetFontLoader(ImFontLoader const*);
    ~ImFontAtlas();
};
