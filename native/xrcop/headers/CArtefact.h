// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CArtefact {
public:
    auto Action(unsigned short, unsigned int);
    auto ActivateArtefact();
    auto AdditionalInventoryWeight() const;
    CArtefact();
    auto CanBeActivated();
    auto CanBeInvisible();
    auto CanTake() const;
    auto CreateArtefactActivation();
    auto FollowByPath(char const*, int, _vector3<float>);
    auto ForceTransform(Fmatrix const&);
    auto GetAfRank() const;
    auto Hide();
    auto Interpolate();
    auto Load(char const*);
    auto MoveTo(_vector3<float> const&);
    auto OnActiveItem();
    auto OnAnimationEnd(unsigned int);
    auto OnH_A_Chield();
    auto OnH_B_Independent(bool);
    auto OnHiddenItem();
    auto OnStateSwitch(unsigned int, unsigned int);
    auto PhDataUpdate(float);
    auto PlayAnimIdle();
    auto Show();
    auto StartLights();
    auto StopActivation();
    auto StopLights();
    auto SwitchAfParticles(bool);
    auto SwitchVisibility(bool);
    auto UpdateCL();
    auto UpdateLights();
    auto UpdateWorkload(unsigned int);
    auto UpdateXForm();
    auto create_physic_shell();
    auto net_Destroy();
    auto net_Spawn(CSE_Abstract*);
    auto script_register(lua_State*);
    auto shedule_Update(unsigned int);
    ~CArtefact();
};
