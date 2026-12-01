# One published dependency snapshot for both Mix and fresh Livebook runtimes.
%{
  selecto: [
    git: "git@github.com:seeken/selecto.git",
    ref: "0be7246a3a9b021887f7da3fce2033083bd29ad4"
  ],
  selecto_db_postgresql: [
    git: "git@github.com:seeken/selecto_db_postgresql.git",
    ref: "f3b945976a284d4167f25de625b50f6fb0893063"
  ],
  selecto_templates: [
    git: "git@github.com:seeken/selecto_templates.git",
    ref: "804dda5ea8b3852828a47ad35c4d6cac71a526a4"
  ],
  selecto_components: [
    git: "git@github.com:seeken/selecto_components.git",
    ref: "4a007347cd212c0f2bc98855a20c50ac55427131"
  ]
}
