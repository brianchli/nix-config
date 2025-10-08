{
  hostname,
  username,
  ...
}:
#############################################################
#
#  Host & Users configuration
#
#############################################################
{
  networking.hostName = hostname;
  networking.computerName = hostname;
  system.defaults.smb.NetBIOSName = hostname;

  users.users."${username}" = {
    home = "/Users/${username}";
    description = username;
    uid = 501;
  };

  users.knownUsers = [ "${username}" ];

  nix.settings.trusted-users = [username];
}
