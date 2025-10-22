
# import <nixpkgs>
# using systems current channel version to grab packages 
# in order to update this channel, have to run update command imperatively

# i.e. 


with (import <nixpkgs> {});

mkShell {
  buildInputs = [
    pkgs.neovim
    pkgs.vim
  ];

  shellHook = ''
    echo "hello mom"
  '';
}
