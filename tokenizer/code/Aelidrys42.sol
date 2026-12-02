// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

// import ERC20 and Ownable from openzeppelin
import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title Aelidrys42 Token
 * @dev ERC-20 token created on Ethereum Sepolia Testnet for the 42 Tokenizer project.
 */
contract Aelidrys42 is ERC20, Ownable {

    // max tokens
    uint256 public constant MAX_SUPPLY = 1_000_000 * 10 ** 18;

    // executed one time when we send the contract to the blochain
    // Ownable specify the owner
    // ERC20 (Ethereum Request for Comments 20) a contract technical standard from openzeppelin
    constructor(uint256 initialSupply) ERC20("Aelidrys42", "A42") Ownable(msg.sender) {
        require(initialSupply <= MAX_SUPPLY, "Initial supply exceeds max supply");
        _mint(msg.sender, initialSupply);
    }

    // min function allow just the contract owner to create new tokens
    function mint(address to, uint256 amount) external onlyOwner {
        require(totalSupply() + amount <= MAX_SUPPLY, "Minting exceeds max supply");
        _mint(to, amount);
    }

    // burn function allow any user to burn his tokens
    function burn(uint256 amount) external {
        _burn(msg.sender, amount);
    }
}

