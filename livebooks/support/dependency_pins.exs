# One published dependency snapshot for both Mix and fresh Livebook runtimes.
%{
  selecto: [
    git: "git@github.com:seeken/selecto.git",
    ref: "8cf1891a33905d51e89776ccadef0ffb62253b22"
  ],
  selecto_db_postgresql: [
    git: "git@github.com:seeken/selecto_db_postgresql.git",
    ref: "88fdd223b8f73b5fa12419503c361593b5f246f0"
  ],
  selecto_templates: [
    git: "git@github.com:seeken/selecto_templates.git",
    ref: "f2c3a88ae75125673c175e29dc48dc9c6efbbb8a"
  ],
  selecto_components: [
    git: "git@github.com:seeken/selecto_components.git",
    ref: "d7758475dd5bac3e449fbf977fc1d9d4660c649d"
  ]
}
