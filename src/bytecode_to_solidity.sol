pragma solidity ^0.8.0;

contract BytecodeConversion {
    function calculate() public pure returns (uint256 result) {
        assembly {
            result := add(0x0a, 0x0a)
        }
    }

    function calculateWithInput(uint8 a, uint8 b) public pure returns (uint256 result) {
        assembly {
            result := add(a, b)
        }
    }
}