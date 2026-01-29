// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {AccessControl} from "@openzeppelin/contracts/access/AccessControl.sol";

contract PriceOracle is AccessControl {
    bytes32 public constant PROVIDER_ROLE = keccak256("PROVIDER_ROLE");

    struct PriceData {
        uint256 price;
        uint256 timestamp;
    }

    mapping(bytes32 => PriceData) private _prices;
    uint256 public constant STALE_THRESHOLD = 1 hours;

    event PriceUpdated(bytes32 indexed assetKey, uint256 price, uint256 timestamp);

    constructor() {
        _grantRole(DEFAULT_ADMIN_ROLE, msg.sender);
    }

    function updatePrice(string memory assetSymbol, uint256 price) external onlyRole(PROVIDER_ROLE) {
        bytes32 assetKey = keccak256(abi.encodePacked(assetSymbol));
        _prices[assetKey] = PriceData({
            price: price,
            timestamp: block.timestamp
        });

        emit PriceUpdated(assetKey, price, block.timestamp);
    }

    function getLatestPrice(string memory assetSymbol) external view returns (uint256) {
        bytes32 assetKey = keccak256(abi.encodePacked(assetSymbol));
        PriceData memory data = _prices[assetKey];

        require(data.timestamp > 0, "Price not initialized");
        require(block.timestamp - data.timestamp <= STALE_THRESHOLD, "Price data is stale");

        return data.price;
    }

    function getAssetKey(string memory assetSymbol) public pure returns (bytes32) {
        return keccak256(abi.encodePacked(assetSymbol));
    }
}
