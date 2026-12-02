# Aelidrys42 (A42) — Tokenizer Project

## Deployed Token Information
- **Token Name:** Aelidrys42
- **Ticker Symbol:** A42
- **Decimals:** 18
- **Max Supply:** 1,000,000 A42
- **Initial Supply:** 500,000 A42
- **Network:** Ethereum Sepolia Testnet (Chain ID: `11155111`)
- **Contract Address:** `0x81f0D044bc80A7226F08c2BD02Dd1c95C8cC65be`
- **Block Explorer:** [View on Sepolia Etherscan](https://sepolia.etherscan.io/address/0x81f0D044bc80A7226F08c2BD02Dd1c95C8cC65be)

---

## Architectural & Technical Choices

1. **Blockchain Platform — Ethereum Sepolia Testnet:**
   - Selected for its stability, mature developer tooling, EVM compatibility, and accessible testnet faucets without requiring mainnet funds.
2. **Token Standard — ERC-20:**
   - Adheres strictly to the ERC-20 fungible token standard, ensuring seamless compatibility with wallets (such as MetaMask) and block explorers (Etherscan).
3. **Smart Contract Language & Security — Solidity & OpenZeppelin:**
   - Written in Solidity (`^0.8.28`) which includes built-in arithmetic overflow/underflow protection.
   - Built on top of audited **OpenZeppelin** contracts (`ERC20` and `Ownable`) to eliminate common security vulnerabilities and enforce strict access control on privileged operations (`mint`).
4. **Development & Deployment Framework — Hardhat:**
   - Used Hardhat for compiling, managing encrypted private keys safely via `hardhat-keystore`, and executing deterministic deployment scripts.

---

## Repository Structure
- `code/`: Contains the commented Solidity smart contract (`Aelidrys42.sol`).
- `deployment/`: Contains the deployment script (`deploy.ts`).
- `documentation/`: Contains the project whitepaper and user/evaluator interaction guide.


