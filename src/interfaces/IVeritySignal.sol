// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

/**
 * @title IVeritySignal
 * @notice Interface of the Verity Signal registry, which allows users to publish
 * verification signals describing a category, an outcome, and a source.
 */
interface IVeritySignal {
    /* -------------------------------------------------------------------------- */
    /*                                   STRUCT                                   */
    /* -------------------------------------------------------------------------- */

    /**
     * @notice A verified signal published by a creator.
     * @dev Describes the data stored for each published signal.
     * @param signalCategory Category of the signal (e.g. "liquidity", "representation").
     * @param outcomeType The type of outcome the signal reports.
     * @param verificationCycle The verification cycle the signal belongs to.
     * @param verificationSource The source where the verification was performed.
     * @param signalType The type of the signal.
     */
    struct Signal {
        string signalCategory;
        string outcomeType;
        uint256 verificationCycle;
        string verificationSource;
        string signalType;
    }

    /* -------------------------------------------------------------------------- */
    /*                                    EVENT                                   */
    /* -------------------------------------------------------------------------- */

    /**
     * @notice Emitted whenever a new signal is created in the registry.
     * @param creator The address that created the signal.
     * @param signalId The unique identifier assigned to the created signal.
     * @param signal The signal data that was stored.
     * @param timestamp The block timestamp at which the signal was created.
     */
    event SignalCreated(
        address indexed creator,
        uint256 indexed signalId,
        Signal signal,
        uint256 timestamp
    );

    /* -------------------------------------------------------------------------- */
    /*                                    ERROR                                   */
    /* -------------------------------------------------------------------------- */

    /// @notice Revert reason used when a requested signal index is out of bounds.
    error InvalidSignalIndex();


    /* -------------------------------------------------------------------------- */
    /*                                  EXTERNAL                                  */
    /* -------------------------------------------------------------------------- */

    /**
     * @notice Creates a new signal and stores it in the registry.
     * @param newSignal The signal data to store.
     * @return signalId The unique identifier assigned to the newly created signal.
     */
    function createSignal(Signal calldata newSignal) external returns (uint256 signalId);

    /* -------------------------------------------------------------------------- */
    /*                                   GETTERS                                  */
    /* -------------------------------------------------------------------------- */

    /**
     * @notice Returns the signal stored at the given index.
     * @param index The index of the signal to retrieve.
     * @return signal The signal stored at the given index.
     */
    function getSignal(uint256 index) external view returns (Signal memory signal);

    /**
     * @notice Returns the total number of signals stored in the registry.
     * @return count The total number of stored signals.
     */
    function getSignalsCount() external view returns (uint256 count);

    /**
     * @notice Returns the number of signals published by a given creator.
     * @param creator The address of the creator.
     * @return signals The number of signals published by the creator.
     */
    function getTotalSignalsByCreator(address creator) external view returns(uint256 signals);
}
