// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIDiaryWnd {
public:
    auto AddNews();
    CUIDiaryWnd();
    auto Draw();
    auto FillNews();
    auto Init();
    auto LoadJournalTab();
    auto LoadNewsTab();
    auto MarkNewsAsRead(bool);
    auto OnFilterChanged(CUIWindow*, void*);
    auto OnSrcListItemClicked(CUIWindow*, void*);
    auto Reload(CUIDiaryWnd::EDiaryFilter);
    auto ReloadJournal();
    auto Reset();
    auto ResetJournal();
    auto SendMessage(CUIWindow*, short, void*);
    auto Show(bool);
    auto UnloadJournalTab();
    auto UnloadNewsTab();
    auto UpdateJournal();
    ~CUIDiaryWnd();
};
