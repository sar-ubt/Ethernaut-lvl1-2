MY@DESKTOP-NQD6C8U MINGW64 ~/ethernaut-fallback-foundry (main)
$ forge script script/FalloutScript.s.sol --rpc-url $RPC_URL --private-key $PRIVATE_KEY --broadcast
[⠊] Compiling...
[⠒] Compiling 4 files with Solc 0.8.33
[⠢] Solc 0.8.33 finished in 992.32ms
Compiler run successful with warnings:
Warning (9207): 'transfer' is deprecated and scheduled for removal. Use 'call{value: <amount>}("")' instead.
  --> src/Fallout.sol:32:9:
   |
32 |         allocator.transfer(allocations[allocator]);
   |         ^^^^^^^^^^^^^^^^^^

Warning (9207): 'transfer' is deprecated and scheduled for removal. Use 'call{value: <amount>}("")' instead.
  --> src/Fallout.sol:36:9:
   |
36 |         owner.transfer(address(this).balance);
   |         ^^^^^^^^^^^^^^

Script ran successfully.

== Logs ==
  new owner of the contract: 0xB13806FDcC2ecd7De3773B0F7AD8aBd221c30628
  my Address:  0xB13806FDcC2ecd7De3773B0F7AD8aBd221c30628

## Setting up 1 EVM.

==========================

Chain 11155111

Estimated gas price: 0.001100023 gwei

Estimated total gas used for script: 95802

Estimated amount required: 0.000000105384403446 ETH

==========================

##### sepolia
✅  [Success] Hash: 0x366d213f1dacb969bca5d05f89277fe71b06097ea92a627b21b5090326291500
Block: 10462157                                                                                                                                                 
Paid: 0.000000072057386072 ETH (65506 gas * 0.001100012 gwei)

✅ Sequence #1 on sepolia | Total Paid: 0.000000072057386072 ETH (65506 gas * avg 0.001100012 gwei)                                                             
                                                                                                                                                                
                                                                                                                                                                
==========================

ONCHAIN EXECUTION COMPLETE & SUCCESSFUL.

Transactions saved to: C:/Users/MY/ethernaut-fallback-foundry/broadcast\FalloutScript.s.sol\11155111\run-latest.json

Sensitive values saved to: C:/Users/MY/ethernaut-fallback-foundry/cache\FalloutScript.s.sol\11155111\run-latest.json
