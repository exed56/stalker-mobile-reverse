// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class WeaponUsageStatistic {
public:
    auto ChangePlayerName(char const*, char const*);
    auto Clear();
    auto ConvertToTeamIndex(short);
    auto FindBullet(unsigned int, std::__ndk1::__wrap_iter<BulletData*>&);
    auto FindPlayer(char const*);
    auto GetPlayer(char const*, std::__ndk1::__wrap_iter<Player_Statistic*>&);
    auto OnBleedKill(game_PlayerState*, game_PlayerState*, unsigned short);
    auto OnBullet_Check_Request(SHit*);
    auto OnBullet_Check_Result(bool);
    auto OnBullet_Fire(SBullet*, CCartridge const&);
    auto OnBullet_Hit(SBullet*, unsigned short, short, _vector3<float>);
    auto OnBullet_Remove(SBullet*);
    auto OnExplosionKill(game_PlayerState*, SHit const&);
    auto OnPlayerAddMoney(game_PlayerState*, int);
    auto OnPlayerBringArtefact(game_PlayerState*);
    auto OnPlayerKillPlayer(game_PlayerState*, KILL_TYPE, SPECIAL_KILL_TYPE);
    auto OnPlayerKilled(game_PlayerState*);
    auto OnPlayerSpawned(game_PlayerState*);
    auto OnUpdateRequest(NET_Packet*);
    auto OnUpdateRespond(NET_Packet*, shared_str const&, unsigned int);
    auto OnWeaponBought(game_PlayerState*, char const*);
    auto On_Check_Respond(NET_Packet*);
    auto RemoveBullet(std::__ndk1::__wrap_iter<BulletData*>&);
    auto SVUpdateAliveTimes();
    auto SaveData();
    auto SaveDataLtx(CInifile&);
    auto Send_Check_Respond();
    auto SetCollectData(bool);
    auto Update();
    WeaponUsageStatistic();
    auto Write(__sFILE*);
    auto WriteLtx(CInifile&);
    ~WeaponUsageStatistic();
};
