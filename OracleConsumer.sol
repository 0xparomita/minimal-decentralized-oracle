// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IPriceOracle {
    function getLatestPrice(string memory assetSymbol) external view returns (uint256);
}

contract OracleConsumer {
    IPriceOracle public oracle;

    constructor(address _oracleAddress) {
        oracle = IPriceOracle(_oracleAddress);
    }

    function checkValue(string memory asset, uint256 amount) external view returns (uint256) {
        uint256 price = oracle.getLatestPrice(asset);
        // Assuming price has 8 decimals (standard for USD feeds)
        return (amount * price) / 10**8;
    }
}
