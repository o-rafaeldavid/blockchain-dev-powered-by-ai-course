// SPDX-License-Identifier: MIT
pragma solidity 0.8.19;

import {VRFCoordinatorV2_5Mock} from "@chainlink/contracts/src/v0.8/vrf/mocks/VRFCoordinatorV2_5Mock.sol";
import {EnumerableSet} from "@openzeppelin/contracts@4.9.6/utils/structs/EnumerableSet.sol";

/**
 * @notice Local-only mock (Anvil / forge test).
 * The original createSubscription() builds the subId from blockhash(block.number - 1).
 * `forge script` simulates first and broadcasts later, in other blocks, so the subId
 * from the simulation is not the real one and fundSubscription/addConsumer revert with
 * InvalidSubscription(). On a fresh Anvil (block 0) it also underflows.
 * Here the subId is a counter (1, 2, 3...), like the VRF v2 mock, so it is the same
 * in the simulation and on-chain.
 */
contract LocalVRFCoordinatorV2_5Mock is VRFCoordinatorV2_5Mock {
    using EnumerableSet for EnumerableSet.UintSet;

    constructor(
        uint96 _baseFee,
        uint96 _gasPrice,
        int256 _weiPerUnitLink
    ) VRFCoordinatorV2_5Mock(_baseFee, _gasPrice, _weiPerUnitLink) {}

    function createSubscriptionDeterministic()
        external
        nonReentrant
        returns (uint256 subId)
    {
        s_currentSubNonce++;
        subId = s_currentSubNonce;

        s_subscriptions[subId] = Subscription({
            balance: 0,
            nativeBalance: 0,
            reqCount: 0
        });
        s_subscriptionConfigs[subId] = SubscriptionConfig({
            owner: msg.sender,
            requestedOwner: address(0),
            consumers: new address[](0)
        });
        s_subIds.add(subId);

        emit SubscriptionCreated(subId, msg.sender);
    }
}
