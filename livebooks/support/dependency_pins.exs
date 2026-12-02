# One published dependency snapshot for both Mix and fresh Livebook runtimes.
%{
  selecto: [
    git: "git@github.com:seeken/selecto.git",
    ref: "e9ed86463ce96aa94970988f725e0180a1abdda4"
  ],
  selecto_db_postgresql: [
    git: "git@github.com:seeken/selecto_db_postgresql.git",
    ref: "ed48076dc5e9f4bcf874910484dbbcc18e227914"
  ],
  selecto_templates: [
    git: "git@github.com:seeken/selecto_templates.git",
    ref: "f9eb5d3da8f79b4b110e93a51ed252f3c1f344e2"
  ],
  selecto_components: [
    git: "git@github.com:seeken/selecto_components.git",
    ref: "4a007347cd212c0f2bc98855a20c50ac55427131"
  ]
}
