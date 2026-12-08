// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUITaskWnd {
public:
    CUITaskWnd(UIHint*);
    auto Draw();
    auto DrawHint();
    auto FillDebugTree(CUIDebugState const&);
    auto Init();
    auto IsPrimaryObjectsEnabled() const;
    auto IsQuestNpcsEnabled() const;
    auto IsSecondaryTasksEnabled() const;
    auto IsTreasuresEnabled() const;
    auto IsUsingCursorRightNow() const;
    auto OnControllerAction(int, ControllerAxisState const&, EUIMessages);
    auto OnKeyboardAction(int, EUIMessages);
    auto OnShowTaskListWnd(CUIWindow*, void*) const;
    auto OnTask1DbClicked(CUIWindow*, void*);
    auto OnTask2DbClicked(CUIWindow*, void*);
    auto PrimaryObjectsEnabled(bool);
    auto QuestNpcsEnabled(bool);
    auto ReloadTaskInfo();
    auto SecondaryTasksEnabled(bool);
    auto SendMessage(CUIWindow*, short, void*);
    auto Show(bool);
    auto Show_TaskListWnd(bool) const;
    auto Switch_ShowMapLegend() const;
    auto TaskSetTargetMap(CGameTask*) const;
    auto TaskShowMapSpot(CGameTask*, bool) const;
    auto TreasuresEnabled(bool);
    auto Update();
    ~CUITaskWnd();
};
