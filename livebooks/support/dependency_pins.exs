# One published dependency snapshot for both Mix and fresh Livebook runtimes.
%{
  selecto: [
    git: "git@github.com:seeken/selecto.git",
    ref: "d58e218f4ff6a38ec003076775797ca75cc72fd2"
  ],
  selecto_db_postgresql: [
    git: "git@github.com:seeken/selecto_db_postgresql.git",
    ref: "d85cde8b2dc749b3f76ad0fda275db54d5041474"
  ],
  selecto_templates: [
    git: "git@github.com:seeken/selecto_templates.git",
    ref: "303718c1770a95540583473f14ab665aaf4c3d72"
  ],
  selecto_components: [
    git: "git@github.com:seeken/selecto_components.git",
    ref: "a450a7413ab47d88be0b2d21ae4ca526727e4a4d"
  ]
}
