{
  description = "Jupyter + PyTorch dev env";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }: 
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in {
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = [
          (pkgs.python3.withPackages (p: with p; [
            torch
            torchvision
            pip
            virtualenv
            numpy
            matplotlib
            jupyterlab
          ]))
        ];

        shellHook = ''
          if [ ! -d ./venv ]; then
            python -m venv venv
          fi
          source ./venv/bin/activate
        '';
      };
    };
}
