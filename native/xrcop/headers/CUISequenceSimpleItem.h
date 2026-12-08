// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUISequenceSimpleItem {
public:
    auto ActionText(EGameActions) const;
    auto ConsumesKey(int) const;
    auto IsPlaying();
    auto Load(CUIXml*, int);
    auto OnControllerPress(int);
    auto OnKeyboardPress(int);
    auto OnMousePress(int);
    auto OnRender();
    auto Start();
    auto Stop(bool);
    auto Update();
    auto current_factor();
    ~CUISequenceSimpleItem();
};
