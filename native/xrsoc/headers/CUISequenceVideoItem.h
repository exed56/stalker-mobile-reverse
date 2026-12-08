// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUISequenceVideoItem {
public:
    CUISequenceVideoItem(CUISequencer*);
    auto IsPlaying();
    auto Load(CUIXml*, int);
    auto OnRender();
    auto Start();
    auto Stop(bool);
    auto Update();
    ~CUISequenceVideoItem();
};
