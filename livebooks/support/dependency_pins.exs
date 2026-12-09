# One published dependency snapshot for both Mix and fresh Livebook runtimes.
%{
  selecto: [
    git: "git@github.com:seeken/selecto.git",
    ref: "d58e218f4ff6a38ec003076775797ca75cc72fd2"
  ],
  selecto_db_postgresql: [
    git: "git@github.com:seeken/selecto_db_postgresql.git",
    ref: "9758dd38c2cde947ad1e89e2ede372c541fcc9f0"
  ],
  selecto_templates: [
    git: "git@github.com:seeken/selecto_templates.git",
    ref: "f503cc16e0ca3067c0c120a613857af08095b275"
  ],
  selecto_components: [
    git: "git@github.com:seeken/selecto_components.git",
    ref: "1b059b887e23b7bade59f4427165265746debb71"
  ]
}
