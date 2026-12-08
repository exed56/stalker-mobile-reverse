// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class IClientStatistic {
public:
    auto Clear();
    IClientStatistic();
    IClientStatistic(CTimer*);
    IClientStatistic(IClientStatistic const&);
    auto getBPS() const;
    auto getDroppedCount() const;
    auto getMPS_Receive() const;
    auto getMPS_Send() const;
    auto getPeakBPS() const;
    auto getPing() const;
    auto getReceivedPerSec() const;
    auto getRetriedCount() const;
    auto getSendedPerSec() const;
    ~IClientStatistic();
};
