// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to CPhysicsShellHolder {
public:
    auto BonceDamagerCallback(float&);
    auto HideAllWeapons(bool);
    auto IObject();
    auto IsActor();
    auto IsCollideWithActorCamera();
    auto IsCollideWithBullets();
    auto IsInventoryItem();
    auto IsStalker();
    auto MovementCollisionEnable(bool);
    auto ObjectCastIDamageSource();
    auto ObjectCollisionModel();
    auto ObjectGetCollisionHitCallback();
    auto ObjectGetDestroy() const;
    auto ObjectID() const;
    auto ObjectKinematics();
    auto ObjectName() const;
    auto ObjectNameSect() const;
    auto ObjectNameVisual() const;
    auto ObjectPPhysicsShell();
    auto ObjectPhCollisionDamageReceiver();
    auto ObjectPosition();
    auto ObjectProcessingActivate();
    auto ObjectProcessingDeactivate();
    auto ObjectSpatialMove();
    auto ObjectXFORM();
    auto OnPhysicsImpact(float);
    auto PHCapture();
    auto has_parent_object();
    auto on_physics_disable();
    auto physics_character() const;
    auto physics_shell() const;
    ~CPhysicsShellHolder();
};
