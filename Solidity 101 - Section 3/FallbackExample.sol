// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;


contract FallbackExample {
    uint256 public result;

    // just recieves balance
    receive() external payable {
        result = 1;
    }

    // recieves balance and can recieve data (calldata)
    fallback() external payable {
        result = 2;
    }

    // Explainer:
    //         msg.data empty?
    //             /   \
    //            yes  no
    //            /      \
    // exists recieve()?  fallback()
    //       /  \
    //     yes   no
    //     /       \
    // recieve()   fallback()
}