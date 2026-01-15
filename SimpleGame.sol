// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract SimpleGame {
    // A variable to store the score
    uint256 public highScore;
    address public player;

    // This runs once when you deploy the contract
    constructor() {
        player = msg.sender; // The person deploying is the 'player'
        highScore = 0;       // Start score at 0
    }

    // A function to update the score
    function updateScore(uint256 newScore) public {
        // Only allow the score to increase
        if (newScore > highScore) {
            highScore = newScore;
        }
    }
    
    // A function to reset the score (only the player can do this)
    function resetGame() public {
        require(msg.sender == player, "Only the player can reset!");
        highScore = 0;
    }
}