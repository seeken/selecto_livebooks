# One published dependency snapshot for both Mix and fresh Livebook runtimes.
%{
  selecto: [
    git: "git@github.com:seeken/selecto.git",
    ref: "d58e218f4ff6a38ec003076775797ca75cc72fd2"
  ],
  selecto_db_postgresql: [
    git: "git@github.com:seeken/selecto_db_postgresql.git",
    ref: "0a6986d9193c47cc6f6d4d2c347fa1c53a88dd42"
  ],
  selecto_templates: [
    git: "git@github.com:seeken/selecto_templates.git",
    ref: "d4e8ccc679e646997d17c219bb4f6d6b100d59fa"
  ],
  selecto_components: [
    git: "git@github.com:seeken/selecto_components.git",
    ref: "66234cc8f2d4f2c89065187b87429314b3df9b34"
  ]
}
