
#!/usr/bin/env bash
set -e

# Clean up if exists
ip netns del ns1 2>/dev/null || true
ip netns del ns2 2>/dev/null || true
ip link del veth1 2>/dev/null || true
ip link del veth2 2>/dev/null || true

# Now the rest of the script...


# Create namespaces
ip netns add ns1
ip netns add ns2

# Create veth pair
ip link add veth1 type veth peer name veth2

# Move interfaces to namespaces
ip link set veth1 netns ns1
ip link set veth2 netns ns2

# Assign IPs
ip netns exec ns1 ip addr add 10.0.0.1/24 dev veth1
ip netns exec ns2 ip addr add 10.0.0.2/24 dev veth2

# Bring them up
ip netns exec ns1 ip link set veth1 up
ip netns exec ns1 ip link set lo up

ip netns exec ns2 ip link set veth2 up
ip netns exec ns2 ip link set lo up

# Test connectivity
ip netns exec ns1 ping -c 3 10.0.0.2
