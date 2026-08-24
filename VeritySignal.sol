// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract VeritySignal {
    struct Signal {
        string signalCategory;
        string outcomeType;
        uint256 verificationCycle;
        string verificationSource;
        string signalType;
    }

    event SignalCreated(
        address indexed creator,
        uint256 indexed signalId,
        string signalCategory,
        string outcomeType,
        uint256 verificationCycle,
        string verificationSource,
        string signalType,
        uint256 timestamp
    );

    Signal[] public signals;
    mapping(address => uint256) public totalSignalsByCreator;

    function createSignal(
        string calldata _signalCategory,
        string calldata _outcomeType,
        uint256 _verificationCycle,
        string calldata _verificationSource,
        string calldata _signalType
    ) external returns (uint256) {
        Signal memory newSignal = Signal({
            signalCategory: _signalCategory,
            outcomeType: _outcomeType,
            verificationCycle: _verificationCycle,
            verificationSource: _verificationSource,
            signalType: _signalType
        });

        signals.push(newSignal);
        uint256 signalId = signals.length - 1;

        totalSignalsByCreator[msg.sender] += 1;

        emit SignalCreated(
            msg.sender,
            signalId,
            _signalCategory,
            _outcomeType,
            _verificationCycle,
            _verificationSource,
            _signalType,
            block.timestamp
        );

        return signalId;
    }

    function getSignal(uint256 index) external view returns (Signal memory) {
        require(index < signals.length, "Invalid signal index");
        return signals[index];
    }

    function getSignalsCount() external view returns (uint256) {
        return signals.length;
    }
}
