// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./Ownable.sol";

contract Counter is Ownable {
    uint256 private count;

    constructor(uint256 _initialValue) Ownable() {
        count = _initialValue;
    }

    function increment() public onlyOwner {
        count += 1;
    }

    function decrement() public onlyOwner {
        require(count > 0, "Counter: cannot go below zero");
        count -= 1;
    }

    function getCount() public view returns (uint256) {
        return count;
    }
}
