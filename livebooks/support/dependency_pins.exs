# One published dependency snapshot for both Mix and fresh Livebook runtimes.
%{
  selecto: [
    git: "git@github.com:seeken/selecto.git",
    ref: "6c2383e5853a031c3c1b66edacb96a402fdca183"
  ],
  selecto_db_postgresql: [
    git: "git@github.com:seeken/selecto_db_postgresql.git",
    ref: "3310324015fc6d112b547d49d0eba5dd2f4d5341"
  ],
  selecto_templates: [
    git: "git@github.com:seeken/selecto_templates.git",
    ref: "fe60a2ee16b8fc147aaccc999b12680dd36a6971"
  ],
  selecto_components: [
    git: "git@github.com:seeken/selecto_components.git",
    ref: "32667f5711d4fafa174700ffd03684ddf21240e9"
  ]
}
