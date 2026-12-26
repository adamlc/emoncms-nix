# Pinned upstream sources. Emoncms core 12.2.7 (2026-12-23, the stable branch
# head), plus each module's release on its stable branch. Versions are those in
# each commit's module.json.
{ fetchFromGitHub }:
let
  gh =
    owner: repo: rev: hash:
    fetchFromGitHub {
      inherit
        owner
        repo
        rev
        hash
        ;
    };
in
{
  emoncms = {
    version = "12.2.7";
    src =
      gh "emoncms" "emoncms" "ae06a4e93483739b52ddff51f3fbd1db6a9f659c"
        "sha256-hPvYCnUmkhoOH89ZyGjjrW3jxpjP61bg9KdzV0ug6Jw=";
  };

  # Installed directly into Modules/<name>
  modules = {
    graph = {
      version = "3.5.1";
      src =
        gh "emoncms" "graph" "a4249767f3dbbfa1a9a85d5c93d2143602a4a5f1"
          "sha256-YHweiQ8/YYCryyZ3IOQwarQRc8G6Rmsouro6f2zWAms=";
    };
    dashboard = {
      version = "4.2.1";
      src =
        gh "emoncms" "dashboard" "5c8b09cbd8c53e44a99a3bbdaf24f52992675bdd"
          "sha256-nrCcztccXedt1Pl2WtKRc10TvNNumJqX9EXXJR8ebYY=";
    };
    app = {
      version = "3.8.7";
      src =
        gh "emoncms" "app" "b23229b3d7ddfeeea11a6aab9220cdc6f82fe6ec"
          "sha256-0nvfRrke8SQJMVv7SSebS19SqmNCW1e/C7Z/luVf+6M=";
    };
    device = {
      version = "2.6.4";
      src =
        gh "emoncms" "device" "e0cda2ae3c09af38303fee347ec4b8bcce19f224"
          "sha256-LWqy/rDd+bAh7odFKV96kh8UhrcyfmvrHIzIJEtr2+Y=";
    };
  };

  # Installed under <emoncms_dir>/modules/<name>, with <name>-module symlinked into Modules/
  linkedModules = {
    sync = {
      version = "3.6.2";
      src =
        gh "emoncms" "sync" "979c63005e9e385996c1bac8c054412f4b486efa"
          "sha256-qbyktsoaZCbYsv/uaVx7OOx6+WUCayf2hOngx5G3ErY=";
    };
    postprocess = {
      version = "2.8.2";
      src =
        gh "emoncms" "postprocess" "fab1602c4d88c818c90d5b3d9ad1a9389aec1937"
          "sha256-CXAiXr/a9muDey9qkjA4dWtz0h90se5S9p+z6Qd7igg=";
    };
    backup = {
      version = "2.6.1";
      src =
        gh "emoncms" "backup" "0795d51cb38d2496fa32adfb32b16e5357bd8d63"
          "sha256-ESVH/WFlj69Lo8omoerrYAFFodhXkSjd2+adVuEd4/k=";
    };
  };

  mosquitto-php = {
    version = "0.5.1";
    # openenergymonitor fork, branch php8 (mgdm/Mosquitto-PHP does not build on PHP 8)
    src =
      gh "openenergymonitor" "Mosquitto-PHP" "426a08afc452a5779a1404ffb875aed375431dfa"
        "sha256-IOlqP4HEGyUNpS4ttLOIbDTyYwEMCIjNRAZJoLmq944=";
  };
}
