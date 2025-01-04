echo "Installing Bitcoin Core .... "
mkdir install
cd install
wget https://bitcoincore.org/bin/bitcoin-core-28.0/bitcoin-28.0-x86_64-linux-gnu.tar.gz > /dev/null 2>&1
tar --extract -f bitcoin-28.0-x86_64-linux-gnu.tar.gz
cp -r bitcoin-28.0/bin/* /usr/local/bin/
mkdir -p ~/.bitcoin
echo "testnet4=1
whitelist=bloomfilter@0.0.0.0/0
[test]
debug=net
logips=1">> ~/.bitcoin/bitcoin.conf
cd ..
bitcoind -daemon
sleep 5
echo "Doing IBD ...."
bitcoin-cli getblockchaininfo | grep '"initialblockdownload": false'
while [ ${PIPESTATUS[1]} -eq 1 ]; 
do
   bitcoin-cli getblockchaininfo | grep '"initialblockdownload": false'
done