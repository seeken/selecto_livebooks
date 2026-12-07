# One published dependency snapshot for both Mix and fresh Livebook runtimes.
%{
  selecto: [
    git: "git@github.com:seeken/selecto.git",
    ref: "b9e3bd0056f3f8871f8b8af5a4406c148aee0b80"
  ],
  selecto_db_postgresql: [
    git: "git@github.com:seeken/selecto_db_postgresql.git",
    ref: "0f57526b74d452950bae97895a0fa015a9062d7a"
  ],
  selecto_templates: [
    git: "git@github.com:seeken/selecto_templates.git",
    ref: "344a15d2d85b7afe0c5959250c25d7d1aa0170a7"
  ],
  selecto_components: [
    git: "git@github.com:seeken/selecto_components.git",
    ref: "b6891d104b4b11e2769dbe6400fc9ebdca92efce"
  ]
}
