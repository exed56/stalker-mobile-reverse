// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUILines {
public:
    CUILines();
    auto CutFirstColoredTextEntry(unsigned int&, std::__ndk1::basic_string<char, std::__ndk1::char_traits<char>, xalloc<char> >&) const;
    auto Draw(float, float);
    auto GetColorFromText(std::__ndk1::basic_string<char, std::__ndk1::char_traits<char>, xalloc<char> > const&) const;
    auto GetIndentByAlign() const;
    auto GetText() const;
    auto GetVIndentByAlign();
    auto GetVisibleHeight();
    auto OnDeviceReset();
    auto ParseText(bool);
    auto ParseTextToColoredLine(std::__ndk1::basic_string_view<char, std::__ndk1::char_traits<char> > const&);
    auto Reset();
    auto SetColoringMode(bool);
    auto SetCutWordsMode(bool);
    auto SetEllipsis(bool);
    auto SetFont(CGameFont*);
    auto SetPasswordMode(bool);
    auto SetText(char const*);
    auto SetTextColor(unsigned int);
    auto SetTextComplexMode(bool);
    auto SetTextST(char const*);
    auto SetUseNewLineMode(bool);
};
