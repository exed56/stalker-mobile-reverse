// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CGameFont {
public:
    CGameFont(char const*, char const*, unsigned char);
    CGameFont(char const*, unsigned char);
    auto CurrentHeight_();
    auto GetCutLengthPos(float, char const*);
    auto Initialize(char const*, char const*);
    auto MasterOut(bool, bool, bool, bool, float, float, float, char const*, std::__va_list);
    auto OnRender();
    auto Out(float, float, char const*, ...);
    auto OutI(float, float, char const*, ...);
    auto OutNext(char const*, ...);
    auto OutNextVA(char const*, std::__va_list);
    auto OutSet(float, float);
    auto OutSetI(float, float);
    auto OutSkip(float);
    auto SetHeight(float);
    auto SetHeightI(float);
    auto SizeOf_(char);
    auto SizeOf_(char const*);
    auto SizeOf_(unsigned short const*);
    auto SplitByWidth(unsigned short*, unsigned short, float, char const*);
    auto get_actions_text_length(char const*);
    auto smart_strlen(char const*);
    ~CGameFont();
};
