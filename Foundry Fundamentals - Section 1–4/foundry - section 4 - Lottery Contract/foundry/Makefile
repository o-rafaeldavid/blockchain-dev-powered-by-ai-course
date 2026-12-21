-include .env

.PHONY: all test deploy

help:
	@echo "Usage:"
	@echo " make deploy [ARGS=...]"

build:; forge build

install:; forge install Cyfrin/foundry-devops --no-commit && forge install transmissions11/solmate --no-commit && forge install zeppelin/openzeppelin-contracts --no-commit && forge install smartcontractkit/chainlink-evm --no-commit

test:; forge test

NETWORK_ARGS := --rpc-url http://127.0.0.1:8545 --private-key $(PRIVATE_KEY) --broadcast -vvvv

# if --network sepolia is used, then use sepolia stuff, otherwise, use anvil
ifeq ($(findstring --network sepolia,$(ARGS)),--network sepolia)
	NETWORK_ARGS := --rpc-url $(SEPOLIA_RPC_URL) --private-key $(SEPOLIA_PRIVATE_KEY) --broadcast --verify --etherscan-api-key $(ETHERSCAN_API_KEY) -vvvv
endif

anvil:; anvil -m "test test test test test test test test test test test junk" --steps-tracing --block-time 1; cast rpc anvil_mine --rpc-url http://127.0.0.1:8545

deploy:
	@forge script script/DeployRaffle.s.sol:DeployRaffle $(NETWORK_ARGS)