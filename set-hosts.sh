#!/bin/bash
# Script to create a /etc/hosts file
# V 20250616-002

TS=`date +"%Y%m%d%H%M%S"`

echo "127.0.0.1	localhost
127.0.1.1	`hostname -s`
# The following lines are desirable for IPv6 capable hosts
::1		ip6-localhost ip6-loopback
fe00::0		ip6-localnet
ff00::0		ip6-mcastprefix
ff02::1		ip6-allnodes
# BELOW ENTRIES ARE USED INSTEAD OF DNS REGISTRATION
10.0.0.1	host HRT3T14
10.0.0.2	host HRT3T14
10.0.0.3	dc dc.kemptech.biz
10.0.0.4	iis iis.kemptech.biz
10.0.0.5	ws1 ws1.kemptech.biz
10.0.0.6	ws2 ws2.kemptech.biz
10.0.0.7	automate automate.kemptech.biz
10.0.0.8	courier courier.kemptech.biz
10.0.0.0	node1 node1.kemptech.biz
10.0.0.10	node2 node2.kemptech.biz
10.0.0.15	vlm15
10.0.0.16	vlm16
10.0.0.18	vlm18
10.0.0.19	vlm19
10.0.0.20	jumpbox jumpbox.localnet
10.0.1.21	invws1 invsw1.localnet
10.0.1.22	invws2 invsw2.localnet
10.0.2.23	invex1 invex1.localnet
10.0.2.31	invsv1 invsv1.localnet
10.0.2.32	invsv2 invsv2.localnet
10.0.0.41	invgw1 invgw1.localnet
10.0.0.42	invgw2 invgw2.localnet
10.0.0.50	invca invca.localnet
10.0.0.51	invrouter invrouter.localnet
10.0.0.60	invns invns.localnet
" > ./hosts.new

# Update /etc/hosts file

sudo mkdir -p /old/etc
sudo mv /etc/hosts /old/etc/hosts.$TS
sudo cp ./hosts.new /etc/hosts
rm ./hosts.new

