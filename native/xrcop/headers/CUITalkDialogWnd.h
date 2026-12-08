// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUITalkDialogWnd {
public:
    auto AddAnswer(char const*, char const*, bool);
    auto AddIconedAnswer(char const*, char const*, _rect<float>, char const*);
    auto AddIconedAnswer(char const*, char const*, char const*, char const*);
    auto AddPendingAnswer(char const*, char const*);
    auto AddQuestion(char const*, char const*, int, bool);
    CUITalkDialogWnd();
    auto ClearAll();
    auto ClearQuestions();
    auto FocusOnFirstQuestion() const;
    auto FocusOnLastQuestion() const;
    auto FocusOnNextQuestion(bool, bool) const;
    auto Hide();
    auto InitTalkDialogWnd();
    auto OnExitClicked(CUIWindow*, void*);
    auto OnKeyboardAction(int, EUIMessages);
    auto OnQuestionClicked(CUIWindow*, void*);
    auto OnTradeClicked(CUIWindow*, void*);
    auto OnUpgradeClicked(CUIWindow*, void*);
    auto RemoveAnswer(CUIWindow*);
    auto SendMessage(CUIWindow*, short, void*);
    auto SetOsoznanieMode(bool);
    auto SetOthersName(char const*);
    auto SetOurName(char const*);
    auto SetTradeMode();
    auto Show();
    auto TryScrollAnswersList(bool);
    auto UpdateButtonsLayout(bool, bool);
    ~CUITalkDialogWnd();
};
