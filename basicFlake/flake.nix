{
  description = "my epic vim collection";
  # Running the evaluation command later, nix creates flake.lock
  # curly braces here are called a SET

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs }:
  let 
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
  in
  {
    # if you name your shell bob do so like this 
    # then invoke `nix develop .#bob`
    # bob = 
    # commnent line below

    devShells.${system}.default = 
      pkgs.mkShell
        {
          buildInputs = [
            pkgs.neovim
            pkgs.vim
          ];
         
          shellHook = ''
            echo "hello mom"
          '';
        };
  };
}
