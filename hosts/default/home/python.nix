{ pkgs, ... }:
{
  home.packages = [
    pkgs.uv
    pkgs.ty
    (pkgs.python314.withPackages (
      ps: with ps; [
        python-lsp-server
        python-lsp-ruff
        pandas
        httpx
        xlrd
        xlwt
        sympy
        numpy
        matplotlib
        pandas
        scikit-learn
        seaborn

        (ps.buildPythonPackage rec {
          pname = "kitcat";
          version = "2.0.2";
          pyproject = true;

          src = pkgs.fetchFromGitHub {
            owner = "mil-ad";
            repo = "kitcat";
            tag = "v${version}";
            hash = "sha256-r3AIsHQKGVrRzxXszupp8ZjgbjGHv4QJ75IEhgiOUm4=";
          };

          buildInputs = [ ps.matplotlib ];
          build-system = [ ps.uv-build ];

          postPatch = ''
            substituteInPlace pyproject.toml \
              --replace-fail "uv_build>=0.11.13,<0.12.0" "uv_build"
          '';
        })


      ]
    ))

  ];
}
