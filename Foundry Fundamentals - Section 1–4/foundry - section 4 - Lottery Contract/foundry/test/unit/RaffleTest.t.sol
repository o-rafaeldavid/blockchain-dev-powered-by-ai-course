// SPDX-License-Identifier: MIT
pragma solidity 0.8.19;

import {HelperConfig} from "../../script/HelperConfig.s.sol";
import {DeployRaffle} from "../../script/DeployRaffle.s.sol";
import {Raffle} from "../../src/Raffle.sol";
import {Test, console} from "forge-std/Test.sol";

contract RaffleTest is Test {
    event EnteredRaffle(address indexed player);

    Raffle raffle;
    HelperConfig helperConfig;

    uint256 entranceFee;
    uint256 interval;
    address vrfCoordinator;
    bytes32 gasLane;
    uint256 subscriptionId;
    uint32 callbackGasLimit;

    address public PLAYER = makeAddr("player");
    uint256 constant STARTING_USER_BALANCE = 10 ether;

    function setUp() external {
        DeployRaffle deployer = new DeployRaffle();
        (raffle, helperConfig) = deployer.run();

        (
            entranceFee,
            interval,
            vrfCoordinator,
            gasLane,
            subscriptionId,
            callbackGasLimit,

        ) = helperConfig.activeNetworkConfig();

        vm.deal(PLAYER, STARTING_USER_BALANCE);
    }

    function testRaffleInitializesInOpenState() public view {
        assert(raffle.getRaffleState() == Raffle.RaffleState.OPEN);
    }

    function testRaffleRevertOnNotEnoughETH() public {
        // Arrange
        vm.prank(PLAYER);
        // Act / Assert
        vm.expectRevert(Raffle.Raffle__NotEnoughETHSent.selector);
        raffle.enterRaffle();
    }

    function testRaffleRecordsPlayerOnEnter() public {
        vm.prank(PLAYER);
        raffle.enterRaffle{value: entranceFee}();
        address playerRecorded = raffle.getPlayer(0);
        assert(playerRecorded == PLAYER);
    }

    function testEmitsEventOnEnterance() public {
        vm.prank(PLAYER);
        /**
         * Th topic0 is always checked by default:
         * is the event by itself (EnteredRaffle(address indexed player)).
         * Just indexed topics.
         *
         * vm.expectEmit(
         *  bool checkTopic1,
         *  bool checkTopic2,
         *  bool checkTopic3,
         *  bool checkData, (data / no indexed parameters)
         *  address emitter, (optional)
         * )
         */
        vm.expectEmit(true, false, false, false, address(raffle));
        // event with the exact model of the emitted by Raffle
        emit EnteredRaffle(PLAYER);
        // real event emition
        raffle.enterRaffle{value: entranceFee}();

        /**
         * OBS
         * At these version (0.8.19) we cannot emit the real
         * event, the one that belongs to another contract.
         * So we declare a copy of it.
         */
    }

    function testCantEnterWhenRaffleIsCalculating() public {
        // first entrance
        vm.prank(PLAYER);
        raffle.enterRaffle{value: entranceFee}();

        // time-travelling to when the raffle is closed and calculating
        vm.warp(block.timestamp + interval + 1);
        vm.roll(block.number + 1);
        raffle.performUpkeep("");

        // second try for entrance (will revert)
        vm.expectRevert(Raffle.Raffle__RaffleNotOpen.selector);
        vm.prank(PLAYER);
        raffle.enterRaffle{value: entranceFee}();
    }
}
