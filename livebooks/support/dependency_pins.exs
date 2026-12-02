# One published dependency snapshot for both Mix and fresh Livebook runtimes.
%{
  selecto: [
    git: "git@github.com:seeken/selecto.git",
    ref: "b4773f0b20712ca302276cd7b4432852283f0edf"
  ],
  selecto_db_postgresql: [
    git: "git@github.com:seeken/selecto_db_postgresql.git",
    ref: "2d051f9cff8159618a95a3ae78c73890d7fbb007"
  ],
  selecto_templates: [
    git: "git@github.com:seeken/selecto_templates.git",
    ref: "35ae6b53f686b4e0ea08bb002c2f162ef42eb282"
  ],
  selecto_components: [
    git: "git@github.com:seeken/selecto_components.git",
    ref: "4a007347cd212c0f2bc98855a20c50ac55427131"
  ]
}
