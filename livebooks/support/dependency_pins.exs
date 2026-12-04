# One published dependency snapshot for both Mix and fresh Livebook runtimes.
%{
  selecto: [
    git: "git@github.com:seeken/selecto.git",
    ref: "02f0ef3a0f2c6a0b061dfb6aa02bff297df214cf"
  ],
  selecto_db_postgresql: [
    git: "git@github.com:seeken/selecto_db_postgresql.git",
    ref: "8314173c2e7e1ee6a85afd826748adbde20ea9c7"
  ],
  selecto_templates: [
    git: "git@github.com:seeken/selecto_templates.git",
    ref: "748c0d24fdb3193018f61cd60776d97ab97e2be7"
  ],
  selecto_components: [
    git: "git@github.com:seeken/selecto_components.git",
    ref: "b0040cf098f2de2a7b31d5ac2b1fc7df64659554"
  ]
}
