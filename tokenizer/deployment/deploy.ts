import { network } from "hardhat";

async function main() {
  const { ethers } = await network.connect();

  //  define the initial supply of the token (500,000 tokens with 18 decimals)
  const initialSupply = ethers.parseUnits("500000", 18);

  // get the contract factory for the Aelidrys42 token and send them with some SepoliaETH to the blockchain
  const token = await ethers.deployContract("Aelidrys42", [initialSupply]);
  // wait for the contract to be deployed
  await token.waitForDeployment();

  // get the contract address
  const contractAddress = await token.getAddress();
  console.log("==========================================");
  console.log("Aelidrys42 deployed successfully!");
  console.log("Contract Address:", contractAddress);
  console.log("==========================================");
}

// run the main function and catch any errors
main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
