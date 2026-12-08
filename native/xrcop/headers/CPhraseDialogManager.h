// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPhraseDialogManager {
public:
    auto AddAvailableDialog(shared_str, CPhraseDialogManager*);
    auto AddDialog(intrusive_ptr<CPhraseDialog, intrusive_base>&);
    CPhraseDialogManager();
    auto GetDialogByID(shared_str const&) const;
    auto HaveAvailableDialog(shared_str const&) const;
    auto InitDialog(CPhraseDialogManager*, intrusive_ptr<CPhraseDialog, intrusive_base>&);
    auto ReceivePhrase(intrusive_ptr<CPhraseDialog, intrusive_base>&);
    auto SayPhrase(intrusive_ptr<CPhraseDialog, intrusive_base>&, shared_str const&);
    auto UpdateAvailableDialogs(CPhraseDialogManager*);
    ~CPhraseDialogManager();
};
