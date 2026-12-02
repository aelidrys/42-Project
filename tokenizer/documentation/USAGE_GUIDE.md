# Usage & Evaluation Guide

## 1. Importing Aelidrys42 (A42) into MetaMask
1. Open **MetaMask** and switch the network to **Sepolia** (enable *Show test networks* in settings if hidden).
2. Under the **Tokens** tab, open the menu (`⋮`) and click **Manage tokens** -> **Add Custom token**.
3. Paste the Contract Address (`0x81f0D044bc80A7226F08c2BD02Dd1c95C8cC65be`).
4. Verify that the symbol auto-fills as `A42` and decimals as `18`, then click **Next** -> **Import**.

## 2. Interacting via Sepolia Etherscan
Visit the verified contract page on [Sepolia Etherscan](https://sepolia.etherscan.io/token/0x81f0D044bc80A7226F08c2BD02Dd1c95C8cC65be#code).


### Read Functions (`Read Contract` tab)
- `name()` / `symbol()` / `decimals()`: Inspect token metadata.
- `totalSupply()` / `MAX_SUPPLY()`: Check current circulating supply vs. maximum cap.
- `balanceOf(address)`: Query the `A42` balance of any wallet address.
- `owner()`: Verify the current administrator address.

### Write Functions (`Write Contract` tab)
- `transfer(to, amount)`: Send `A42` tokens directly from your wallet to another address (remember to append 18 zeros for decimals, e.g., `10000000000000000000` for `10 A42`).
- `approve(spender, amount)` & `transferFrom(from, to, amount)`: Authorize another address to spend a specific allowance on your behalf.
- `mint(to, amount)`: *(Owner only)* Mint new tokens to a target address without exceeding `MAX_SUPPLY`.
- `burn(amount)`: Permanently burn tokens from your own balance.


## 3. Deploying the Contract from Scratch (For Evaluators)
To deploy a fresh instance of `Aelidrys42` onto the Sepolia Testnet:

1. **Install Dependencies:**
   ```bash
   npm install
   ```

2. **Compile the Smart Contract:**
   ```bash
   npx hardhat compile
   ```

3. **Obtain Your Credentials:**
   - **`SEPOLIA_RPC_URL`:** Create a free account on a node provider such as [Alchemy](https://www.alchemy.com/) or [Infura](https://www.infura.io/), create a new app/project, select the **Ethereum Sepolia** network, and copy the HTTPS endpoint URL (e.g., `https://eth-sepolia.g.alchemy.com/v2/YOUR_API_KEY`).
   - **`SEPOLIA_PRIVATE_KEY`:** Open **MetaMask**, click the account menu (`⋮`) -> **Account details** -> **Show private key**, enter your wallet password, and copy the hexadecimal private key. *(Ensure this test wallet holds `SepoliaETH` from a faucet to cover gas fees).*

4. **Configure Encrypted Credentials (`hardhat-keystore`):**
   Store your credentials locally in an encrypted keystore (never commit secrets in plain text):
   ```bash
   npx hardhat keystore set SEPOLIA_RPC_URL
   npx hardhat keystore set SEPOLIA_PRIVATE_KEY
   ```

5. **Run the Deployment Script:**
   Execute the deployment script targeting the Sepolia network:
   ```bash
   npx hardhat run deployment/deploy.ts --network sepolia
   ```