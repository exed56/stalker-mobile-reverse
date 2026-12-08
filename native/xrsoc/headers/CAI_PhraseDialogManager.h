// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CAI_PhraseDialogManager {
public:
    auto AnswerPhrase(intrusive_ptr<CPhraseDialog, intrusive_base>&);
    CAI_PhraseDialogManager();
    auto ReceivePhrase(intrusive_ptr<CPhraseDialog, intrusive_base>&);
    auto RestoreDefaultStartDialog();
    auto SetDefaultStartDialog(shared_str);
    auto SetStartDialog(shared_str);
    auto UpdateAvailableDialogs(CPhraseDialogManager*);
};
