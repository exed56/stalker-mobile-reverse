// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class BotBrain {
public:
    auto aim(float, unsigned int, BotSelf const&, std::__ndk1::vector<BotSense, xalloc<BotSense> > const&, BotControl&);
    auto choose(unsigned int, BotSelf const&, std::__ndk1::vector<BotSense, xalloc<BotSense> > const&, BotObjective const&, BotNav const&);
    auto find(std::__ndk1::vector<BotSense, xalloc<BotSense> > const&, unsigned short) const;
    auto friendly_in_line(BotSelf const&, std::__ndk1::vector<BotSense, xalloc<BotSense> > const&, _vector3<float> const&, unsigned short) const;
    auto init(unsigned int, int);
    auto move(unsigned int, BotSelf const&, std::__ndk1::vector<BotSense, xalloc<BotSense> > const&, BotNav const&, BotControl&);
    auto on_damage(_vector3<float> const&, unsigned short);
    auto on_sound(_vector3<float> const&, unsigned short);
    auto reset_life();
    auto rnd();
    auto seen(unsigned short, bool);
    auto sense(unsigned int, BotSelf const&, std::__ndk1::vector<BotSense, xalloc<BotSense> > const&, unsigned short);
    auto set_goal(_vector3<float> const&, BotNav const&, BotSelf const&, unsigned int);
    auto state_name() const;
    auto steer(unsigned int, BotSelf const&, BotNav const&, bool&);
    auto think(float, unsigned int, BotSelf const&, std::__ndk1::vector<BotSense, xalloc<BotSense> > const&, unsigned short, BotObjective const&, BotNav const&, BotControl&);
};
