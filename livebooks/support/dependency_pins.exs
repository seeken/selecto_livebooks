# One published dependency snapshot for both Mix and fresh Livebook runtimes.
%{
  selecto: [
    git: "git@github.com:seeken/selecto.git",
    ref: "535c2d16f8bfc447e12cb33f5aae7e95891d2722"
  ],
  selecto_db_postgresql: [
    git: "git@github.com:seeken/selecto_db_postgresql.git",
    ref: "f3b945976a284d4167f25de625b50f6fb0893063"
  ],
  selecto_templates: [
    git: "git@github.com:seeken/selecto_templates.git",
    ref: "82edc38ccf366f1d2fbb517540d2685cb310bb2f"
  ],
  selecto_components: [
    git: "git@github.com:seeken/selecto_components.git",
    ref: "4a007347cd212c0f2bc98855a20c50ac55427131"
  ]
}
