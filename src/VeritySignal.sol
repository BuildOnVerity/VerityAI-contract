// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import { IVeritySignal } from "./interfaces/IVeritySignal.sol";

/**
 * @title VeritySignal
 * @notice Implementation of {IVeritySignal}.
 */
contract VeritySignal is IVeritySignal {
    /// @dev Stores every signal published to the registry.
    Signal[] internal _signals;

    /// @dev Tracks the total number of signals published by each creator.
    mapping(address => uint256) internal _totalSignalsByCreator;

    /// @inheritdoc IVeritySignal
    function createSignal(Signal calldata newSignal) external returns (uint256 signalId) {
        signalId = _signals.length;
        _signals.push(newSignal);

        _totalSignalsByCreator[msg.sender] += 1;

        emit SignalCreated(
            msg.sender,
            signalId,
            newSignal,
            block.timestamp
        );
    }

    /// @inheritdoc IVeritySignal
    function getSignal(uint256 index) external view returns (Signal memory signal) {
        require(index < _signals.length, InvalidSignalIndex());
        signal = _signals[index];
    }

    /// @inheritdoc IVeritySignal
    function getSignalsCount() external view returns (uint256 count) {
        count = _signals.length;
    }

    /// @inheritdoc IVeritySignal
    function getTotalSignalsByCreator(address creator) external view returns(uint256 signals) {
        signals = _totalSignalsByCreator[creator];
    }
}
