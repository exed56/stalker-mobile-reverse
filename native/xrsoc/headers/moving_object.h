// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class moving_object {
public:
    auto ignore(IGameObject const*);
    auto ignored(IGameObject const*);
    moving_object(CEntityAlive const*);
    auto on_object_move();
    auto predict_position(float const&) const;
    auto target_position() const;
    auto update_position();
    ~moving_object();
};
