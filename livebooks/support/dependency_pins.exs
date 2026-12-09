# One published dependency snapshot for both Mix and fresh Livebook runtimes.
%{
  selecto: [
    git: "git@github.com:seeken/selecto.git",
    ref: "d58e218f4ff6a38ec003076775797ca75cc72fd2"
  ],
  selecto_db_postgresql: [
    git: "git@github.com:seeken/selecto_db_postgresql.git",
    ref: "9758dd38c2cde947ad1e89e2ede372c541fcc9f0"
  ],
  selecto_templates: [
    git: "git@github.com:seeken/selecto_templates.git",
    ref: "2bb81e6b3793e4112ea997ea9766684edc654828"
  ],
  selecto_components: [
    git: "git@github.com:seeken/selecto_components.git",
    ref: "66d18b2d7571ce5d7027bd327ec49c43b1469f41"
  ]
}
