// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;
import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";

abstract contract PriceConverter {
    AggregatorV3Interface internal s_priceFeed;

    constructor(address priceFeed) {
        _setPriceFeed(priceFeed);
    }

    function getPrice() internal view returns (uint256) {
        (, int256 answer, , , ) = s_priceFeed.latestRoundData();
        return uint256(answer * 1e10);
    }

    function getConversionRate(
        uint256 ethAmount
    ) internal view returns (uint256) {
        return (getPrice() * ethAmount) / 1e18;
    }

    function getVersion() public view returns (uint256) {
        return s_priceFeed.version();
    }

    function _setPriceFeed(address priceFeed) internal {
        s_priceFeed = AggregatorV3Interface(priceFeed);
    }
}
