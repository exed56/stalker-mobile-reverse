// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPHWorld {
public:
    auto AddCall(CPHCondition*, CPHAction*);
    auto AddFreezedObject(CPHObject*);
    auto AddObject(CPHObject*);
    auto AddRecentlyDisabled(CPHObject*);
    auto AddUpdateObject(CPHUpdateObject*);
    CPHWorld();
    auto CalcNumSteps(unsigned int);
    auto Create(bool, CObjectSpace*, CObjectList*);
    auto CutVelocity(float, float);
    auto Destroy();
    auto DumpStatistics(IGameFont&, IPerformanceAlert*);
    auto FrameStep(float);
    auto Freeze();
    auto GetState(std::__ndk1::vector<std::__ndk1::pair<CPHSynchronize*, SPHNetState>, xalloc<std::__ndk1::pair<CPHSynchronize*, SPHNetState> > >&);
    auto IsFreezed();
    auto NetRelcase(CPhysicsShell*);
    auto ObjectsNumber();
    auto OnFrame();
    auto RemoveFreezedObject(CPHItemList<CPHObject>::iterator);
    auto RemoveFromRecentlyDisabled(CPHItemList<CPHObject>::iterator);
    auto RemoveObject(CPHItemList<CPHObject>::iterator);
    auto RemoveUpdateObject(CPHItemList<CPHUpdateObject>::iterator);
    auto SetGravity(float);
    auto SetStep(float);
    auto Step();
    auto StepNumIterations(int);
    auto StepTouch();
    auto UnFreeze();
    auto UpdateObjectsNumber();
    auto script_register(lua_State*);
};
