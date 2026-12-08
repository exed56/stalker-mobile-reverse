// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CStalkerAnimationPair {
public:
    auto on_animation_end();
    auto play(IKinematicsAnimated*, void (*)(CBlend*), bool const&, bool const&, bool, unsigned int const&, bool);
    auto play_global_animation(IKinematicsAnimated*, void (*)(CBlend*), unsigned int const&, bool const&, bool const&, bool);
    auto reset();
    auto select(std::__ndk1::vector<MotionID, xalloc<MotionID> > const&, std::__ndk1::vector<float, xalloc<float> > const*);
    auto select_animation(std::__ndk1::vector<MotionID, xalloc<MotionID> > const&, std::__ndk1::vector<float, xalloc<float> > const*);
    auto synchronize(IKinematicsAnimated*, CStalkerAnimationPair const&) const;
    auto target_matrix(_vector3<float> const&, _vector3<float> const&);
    auto use_animation_movement_control(IKinematicsAnimated*, MotionID const&) const;
};
