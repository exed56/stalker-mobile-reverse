// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class SHeliMovementState {
public:
    auto AlreadyOnPoint();
    auto CreateRoundPoints(_vector3<float>, float, float, float, std::__ndk1::vector<SHeliMovementState::STmpPt, xalloc<SHeliMovementState::STmpPt> >&);
    auto GetAngSpeedHeading(float);
    auto GetAngSpeedPitch(float);
    auto GetDistanceToDestPosition();
    auto GetSafeAltitude();
    auto GetSpeedInDestPoint();
    auto Load(char const*);
    auto SetDestPosition(_vector3<float>*);
    auto SetPointFlags(unsigned int, unsigned int);
    auto SetSpeedInDestPoint(float);
    auto Update();
    auto UpdateMovToPoint();
    auto UpdatePatrolPath();
    auto getPathAltitude(_vector3<float>&, float);
    auto goByRoundPath(_vector3<float>, float, bool);
    auto goPatrolByPatrolPath(char const*, int);
    auto load(IReader&);
    auto net_Destroy();
    auto reinit();
    auto save(NET_Packet&);
    ~SHeliMovementState();
};
