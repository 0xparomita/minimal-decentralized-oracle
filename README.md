# Minimal Decentralized Oracle

This repository provides a framework for building a custom price feed. It is designed for protocols that need off-chain data (like ETH/USD prices) delivered on-chain without relying on expensive third-party providers during development.

## Architecture


1. **Provider Update:** Authorized entities call `updatePrice` with the latest data.
2. **Data Storage:** The contract stores the price and a block timestamp.
3. **Consumption:** DeFi protocols call `getLatestPrice` to calculate liquidations, swaps, or collateral ratios.

## Security
- **Stale Data Prevention:** Includes a check to ensure data isn't older than a specified threshold.
- **Access Control:** Only addresses with the `PROVIDER_ROLE` can submit price updates.
