// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSpaceRestriction {
public:
    auto accessible(Fsphere const&);
    auto accessible(unsigned int, float);
    auto accessible_nearest(_vector3<float> const&, _vector3<float>&);
    auto affect(intrusive_ptr<CSpaceRestrictionBridge, RestrictionSpace::CTimeIntrusiveBase>, Fsphere const&) const;
    auto affect(intrusive_ptr<CSpaceRestrictionBridge, RestrictionSpace::CTimeIntrusiveBase>, _vector3<float> const&, _vector3<float> const&) const;
    auto affect(intrusive_ptr<CSpaceRestrictionBridge, RestrictionSpace::CTimeIntrusiveBase>, unsigned int, float) const;
    auto affect(intrusive_ptr<CSpaceRestrictionBridge, RestrictionSpace::CTimeIntrusiveBase>, unsigned int, unsigned int) const;
    auto initialize();
    auto merge(intrusive_ptr<CSpaceRestrictionBridge, RestrictionSpace::CTimeIntrusiveBase>, std::__ndk1::vector<intrusive_ptr<CSpaceRestrictionBridge, RestrictionSpace::CTimeIntrusiveBase>, xalloc<intrusive_ptr<CSpaceRestrictionBridge, RestrictionSpace::CTimeIntrusiveBase> > > const&) const;
    auto merge_in_out_restrictions();
    auto name() const;
    auto remove_border();
};
