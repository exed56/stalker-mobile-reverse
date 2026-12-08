// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace game_sv_CaptureTheArtefact {
class MyTeam {
public:
    auto DeactivateArtefact();
    auto GetArtefactOwner() const;
    auto IsArtefactActivated();
    MyTeam();
    MyTeam(game_sv_CaptureTheArtefact::MyTeam const&);
    MyTeam(unsigned long, unsigned short, shared_str const&, shared_str const&);
    auto OnPlayerActivateArtefact(unsigned short);
    auto OnPlayerAttachArtefact(CSE_ActorMP*);
    auto OnPlayerDetachArtefact(CSE_ActorMP*);
    auto SetArtefactRPoint(RPoint const&);
};
} // namespace game_sv_CaptureTheArtefact
