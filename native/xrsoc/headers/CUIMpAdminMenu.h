// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIMpAdminMenu {
public:
    CUIMpAdminMenu();
    auto Init();
    auto OnKeyboardAction(int, EUIMessages);
    auto RemoteAdminLogin(CUIWindow*, void*);
    auto SendMessage(CUIWindow*, short, void*);
    auto SetActiveSubdialog(shared_str const&);
    auto ShowMessageBox(CUIMessageBox::E_MESSAGEBOX_STYLE, char const*);
    ~CUIMpAdminMenu();
};
