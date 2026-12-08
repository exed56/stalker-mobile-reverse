// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPhraseDialog {
public:
    auto AddPhrase(CUIXml*, TiXmlNode*, shared_str const&, shared_str const&);
    auto AddPhrase(char const*, shared_str const&, shared_str const&, int);
    auto AutoTestCheckAllPhrases();
    CPhraseDialog();
    auto CurrentSpeaker() const;
    auto DialogCaption();
    auto GetPhrase(shared_str const&);
    auto GetPhraseText(shared_str const&, bool);
    auto Init(CPhraseDialogManager*, CPhraseDialogManager*);
    auto InitXmlIdToIndex();
    auto Load(shared_str);
    auto MarkBroken(char const*);
    auto OtherSpeaker() const;
    auto OurPartner(CPhraseDialogManager*) const;
    auto Precondition(CGameObject const*, CGameObject const*);
    auto Priority();
    auto Reset();
    auto SayPhrase(intrusive_ptr<CPhraseDialog, intrusive_base>&, shared_str const&);
    auto SetCaption(char const*);
    auto SetPriority(int);
    auto allIsDummy();
    auto load_shared(char const*);
    ~CPhraseDialog();
};
