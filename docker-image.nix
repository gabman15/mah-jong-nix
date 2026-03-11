pkgs: mah-jong:

pkgs.dockerTools.buildImage {
  name = "mahjong";
  config = {
    Cmd = [ "${mah-jong}/bin/mj-server" ];
    WorkingDir = "/mahjong";
  };
}
