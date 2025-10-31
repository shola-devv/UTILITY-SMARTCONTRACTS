To run any of the contract, uncomment(take out the slashes) the specific contract with what you want and run:

forge script script/SendEthScript.s.sol:SendEthScript \
--rpc-url $RPC_URL \
--private-key $PRIVATE_KEY \
--broadcast \
--value 0.02ether


Make sure you have the following before you run!
an .env file with

QUICKNODE_RPC_URL=""
PRIVATE_KEY=""
ETHERSCAN_API_KEY=""


1 to Send an amount of eth to a specific contract you hardcode from a wallet you have its private key,