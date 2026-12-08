// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class SGameTaskObjective {
public:
    auto AddCompleteFunc_script(char const*);
    auto AddCompleteInfo_script(char const*);
    auto AddFailFunc_script(char const*);
    auto AddFailInfo_script(char const*);
    auto AddOnCompleteFunc_script(char const*);
    auto AddOnCompleteInfo_script(char const*);
    auto AddOnFailFunc_script(char const*);
    auto AddOnFailInfo_script(char const*);
    auto CallAllFuncs(std::__ndk1::vector<luabind::functor<bool>, xalloc<luabind::functor<bool> > > const&);
    auto ChangeMapLocation(char const*, unsigned short);
    auto ChangeStateCallback();
    auto CheckFunctions(std::__ndk1::vector<luabind::functor<bool>, xalloc<luabind::functor<bool> > > const&) const;
    auto CheckInfo(std::__ndk1::vector<shared_str, xalloc<shared_str> > const&) const;
    auto CommitScriptHelperContents();
    auto CreateMapLocation(bool);
    auto GetDescription_script() const;
    auto GetID() const;
    auto GetIconName_script() const;
    auto GetTaskState() const;
    auto GetTitle_script() const;
    auto GetType_script() const;
    auto RemoveMapLocations(bool);
    auto RetryMapObject();
    SGameTaskObjective();
    SGameTaskObjective(CGameTask*, unsigned short);
    auto SendInfo(std::__ndk1::vector<shared_str, xalloc<shared_str> > const&);
    auto SetArticleID_script(char const*);
    auto SetArticleKey_script(char const*);
    auto SetDescription_script(char const*);
    auto SetIconName_script(char const*);
    auto SetMapHint_script(char const*);
    auto SetMapLocation_script(char const*);
    auto SetMapObjectID_script(int);
    auto SetTaskState(ETaskState);
    auto SetTitle_script(char const*);
    auto SetType_script(int);
    auto UpdateState();
    auto load(IReader&);
    auto save(IWriter&);
};
