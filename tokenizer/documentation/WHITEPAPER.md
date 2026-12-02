# Aelidrys42 (A42) Whitepaper

## 1. Overview & Purpose
**Aelidrys42 (A42)** is a decentralized ERC-20 utility and educational reward token built on the Ethereum Sepolia Testnet as part of the 42 network curriculum. It demonstrates secure asset issuance, supply management, and role-based access control on an EVM-compatible blockchain.

## 2. Tokenomics
- **Name:** Aelidrys42
- **Symbol:** A42
- **Decimals:** 18
- **Maximum Supply Cap:** `1,000,000 A42` (enforced on-chain via `MAX_SUPPLY`)
- **Initial Circulating Supply:** `500,000 A42` (minted to the deployer address upon contract creation)
- **Reserve Supply:** `500,000 A42` (mintable exclusively by the contract owner up to the cap)

## 3. Security & Governance Model
- **Ownership Control (`Ownable`):** Only the designated contract owner can invoke `mint()` to issue new tokens. Any unauthorized call reverts immediately.
- **Hard Supply Cap:** Even the owner cannot mint tokens beyond `MAX_SUPPLY` (`1,000,000 A42`).
- **Deflationary Mechanism (`burn`):** Any token holder can permanently destroy their own tokens via `burn()`, reducing total circulating supply.
- **No Hidden Privileges:** The owner cannot freeze user accounts, reverse completed transfers, or seize user balances.
