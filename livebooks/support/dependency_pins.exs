# One published dependency snapshot for both Mix and fresh Livebook runtimes.
%{
  selecto: [
    git: "git@github.com:seeken/selecto.git",
    ref: "f0ab99f495e6e444bca2b909834ffc46e474b2a9"
  ],
  selecto_db_postgresql: [
    git: "git@github.com:seeken/selecto_db_postgresql.git",
    ref: "fc6f4a6ff8b9912cc0fb10cd363cc24b91b1b43d"
  ],
  selecto_templates: [
    git: "git@github.com:seeken/selecto_templates.git",
    ref: "8594a259b4923a0960e9d981d5376ae666f5970a"
  ],
  selecto_components: [
    git: "git@github.com:seeken/selecto_components.git",
    ref: "2e25be94af1bf25c3386e3e7e34e2a1beb246ef2"
  ]
}
