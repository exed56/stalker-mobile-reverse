// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class GameEventQueue {
public:
    auto Create();
    auto Create(NET_Packet&, unsigned short, unsigned int, ClientID);
    auto CreateSafe(NET_Packet&, unsigned short, unsigned int, ClientID);
    auto EraseEvents(fastdelegate::FastDelegate<bool (GameEvent*)>);
    GameEventQueue();
    auto Release();
    auto Retreive();
    auto SetIgnoreEventsFor(bool, ClientID);
    ~GameEventQueue();
};
