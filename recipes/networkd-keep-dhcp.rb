# Under memory pressure systemd-networkd can time out renewing the DHCPv4
# address. It then marks ens5 as failed and stops renewing, and the host is
# unreachable once the lease expires. Keep the address instead. netplan cannot
# express KeepConfiguration, so drop in an override for its generated
# /run/systemd/network/10-netplan-ens5.network.
directory '/etc/systemd/network/10-netplan-ens5.network.d' do
  mode '755'
end

file '/etc/systemd/network/10-netplan-ens5.network.d/keep-configuration.conf' do
  mode '644'
  content "[Network]\nKeepConfiguration=dhcp\n"
  notifies :run, 'execute[reload systemd-networkd]'
end

execute 'reload systemd-networkd' do
  command 'networkctl reload'
  action :nothing
end
