// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUITalkWnd {
public:
    auto AddAnswer(shared_str const&, char const*);
    auto AddIconedMessage(char const*, char const*, _rect<float>, char const*);
    auto AddIconedMessage(char const*, char const*, char const*, char const*);
    auto AddQuestion(shared_str const&, shared_str const&, int, bool);
    auto AskQuestion();
    auto AutoTestClick(unsigned int, CRandom&, shared_str&);
    auto AutoTestDialogID() const;
    CUITalkWnd();
    auto Draw();
    auto InitOthersStartDialog();
    auto InitTalkDialog();
    auto InitTalkWnd();
    auto LiveApplyReplies();
    auto LiveAsk();
    auto LiveLine(char const*, bool);
    auto LiveOptions(bool);
    auto LiveUnwait();
    auto LiveWait();
    auto NeedCursor() const;
    auto NeedUpdateQuestions();
    auto OnControllerAction(int, ControllerAxisState const&, EUIMessages);
    auto OnKeyboardAction(int, EUIMessages);
    auto OnPartnerDestroy(CInventoryOwner*);
    auto PlaySnd(char const*);
    auto RemoteClearQuestions();
    auto SayPhrase(shared_str const&);
    auto SendMessage(CUIWindow*, short, void*);
    auto Show(bool);
    auto Stop();
    auto StopSnd();
    auto StopTalk();
    auto SwitchToTrade();
    auto SwitchToUpgrade();
    auto ToTopicMode();
    auto TopicMode();
    auto Update();
    auto UpdateQuestions();
};
