pragma solidity ^0.8.0;

import "../src/bytecode_to_solidity.sol";

contract TestBytecodeConversion {
    function testCalculate() public returns (uint256) {
        BytecodeConversion bc = new BytecodeConversion();
        uint256 result = bc.calculate();
        require(result == 20, "Test failed: calculate() expected 20");
        return result;
    }

    function testCalculateWithInput() public returns (uint256) {
        BytecodeConversion bc = new BytecodeConversion();
        uint256 result = bc.calculateWithInput(10, 10);
        require(result == 20, "Test failed: calculateWithInput(10,10) expected 20");
        return result;
    }

    function testCalculateWithInputCustom() public returns (uint256) {
        BytecodeConversion bc = new BytecodeConversion();
        uint256 result = bc.calculateWithInput(5, 3);
        require(result == 8, "Test failed: calculateWithInput(5,3) expected 8");
        return result;
    }
}