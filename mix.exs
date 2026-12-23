# SPDX-FileCopyrightText: 2026 Vince Nibler
#
# SPDX-License-Identifier: MIT

defmodule AshLotus.MixProject do
  use Mix.Project

  @version "0.1.0-alpha.2"
  @source_url "https://github.com/vintrepid/ash_lotus"

  def project do
    [
      app: :ash_lotus,
      version: @version,
      elixir: "~> 1.20",
      elixirc_paths: elixirc_paths(Mix.env()),
      test_load_filters: [~r{^test/(?!fixtures/).*_test\.exs$}],
      test_ignore_filters: [~r{^test/fixtures/}],
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      description: "The curated Ash distribution for Lotus applications",
      # JournalAsh/SolidAsh enforce GCM for every encryption/rotation key.
      # Hex labels the entire Cloak package; see SECURITY.md.
      hex: [ignore_advisories: ["EEF-CVE-2026-95105"]],
      package: package(),
      docs: docs(),
      source_url: @source_url,
      maestro: [
        owned_branch: "main",
        owned_forks: [
          ash_ri: [
            branch: "main",
            repository: "https://github.com/vintrepid/ash_ri.git",
            update: :manual
          ],
          ash: [
            branch: "main",
            repository: "https://github.com/vintrepid/ash_lotus_core.git",
            update: :manual,
            upstream_branch: "main",
            upstream_url: "https://github.com/ash-project/ash.git"
          ],
          ash_authentication: [
            branch: "security/magic-link-hardening-v4",
            repository: "https://github.com/vintrepid/ash_authentication.git",
            update: :manual,
            upstream_branch: "stable-4.0",
            upstream_url: "https://github.com/team-alembic/ash_authentication.git"
          ],
          cinder: [
            branch: "main",
            repository: "https://github.com/vintrepid/cinder.git",
            update: :manual,
            upstream_branch: "main",
            upstream_url: "https://github.com/sevenseacat/cinder.git"
          ],
          journal_ash: [
            branch: "main",
            repository: "https://github.com/vintrepid/journal_ash.git",
            update: :manual
          ],
          korero: [
            branch: "main",
            repository: "https://github.com/vintrepid/korero.git",
            update: :manual
          ],
          solid_ash: [
            branch: "master",
            repository: "https://github.com/vintrepid/solid_ash.git",
            update: :manual,
            verify: [
              ["env", "MIX_ENV=test", "mix", "format", "--check-formatted"],
              ["env", "MIX_ENV=test", "mix", "compile", "--warnings-as-errors"],
              ["mix", "test", "test/vault_security_test.exs", "test/security_inventory_test.exs"],
              ["env", "MIX_ENV=test", "mix", "solid_ash.security"],
              ["mix", "test"]
            ]
          ],
          tag_ash: [
            branch: "main",
            repository: "https://github.com/vintrepid/tag_ash.git",
            update: :manual
          ]
        ],
        compatibility_overrides: [
          [
            consumer: :ash_admin,
            consumer_version: "1.5.2",
            dependency: :cinder,
            requirement: "~> 0.9",
            version: "1.0.0-dev",
            revision: "dca642dacd26e137de41ee661cba3948fda8f7b2",
            reason:
              "Strict dependency compilation passed with Cinder 1.0.0-dev; consumer and host regression gates also apply."
          ]
        ]
      ],
      aliases: aliases()
    ]
  end

  # Run "mix help compile.app" to learn about applications.
  def application do
    [
      extra_applications: [:logger]
    ]
  end

  # Run "mix help deps" to learn about dependencies.
  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      {:ash_ri,
       github: "vintrepid/ash_ri", ref: "208c50957211a7094669dc9c0347b04b23c446a1", override: true},
      # Match the Apple identity verification fix already used by consumers.
      {:assent, ">= 0.3.2", override: true},
      {:ash,
       github: "vintrepid/ash_lotus_core",
       ref: "695db834a8bfbdc3f3d3f42fd1674053816fa1eb",
       override: true},
      {:korero,
       github: "vintrepid/korero", ref: "f1e8c833aff4d0da949ec98f01486ba587a26e8a", override: true},
      {:journal_ash,
       github: "vintrepid/journal_ash",
       ref: "decd9377840920309388fd1e5a2c0f9d9ae9d107",
       override: true},
      {:solid_ash,
       github: "vintrepid/solid_ash",
       ref: "185b5ef2e7e94ec244794517c5c02970149d10c3",
       override: true},
      {:tag_ash,
       github: "vintrepid/tag_ash",
       ref: "cbb7d5b27695ce74226efd14ff7f8dafdafd4205",
       override: true},
      {:cinder,
       github: "vintrepid/cinder", ref: "dca642dacd26e137de41ee661cba3948fda8f7b2", override: true},
      {:ash_authentication,
       git: "https://github.com/vintrepid/ash_authentication.git",
       ref: "4f41b77d56fdb44e2c3d8fc2459d42df61e6c2b2",
       override: true},
      {:ash_postgres, ">= 2.15.2"},
      {:ash_cloak, ">= 0.5.0"},
      {:ash_phoenix, ">= 2.3.27"},
      {:ash_ai, ">= 1.4.1"},
      {:ash_paper_trail, ">= 0.8.1"},
      {:ash_state_machine, ">= 0.3.0"},
      {:ash_archival, ">= 2.0.5"},
      {:ash_money, ">= 0.2.7"},
      {:ash_oban, ">= 0.10.3"},
      {:ash_admin, ">= 1.4.0"},
      {:ash_authentication_phoenix, ">= 2.17.4"},
      {:ash_json_api, ">= 1.8.0"},
      {:ash_sql, ">= 0.8.9"},
      {:ex_money_sql, ">= 2.2.0"},
      {:decimal, ">= 3.2.0"},
      {:ex_doc, ">= 0.40.4", only: :dev, runtime: false},
      {:igniter, ">= 0.8.6"},
      {:spark, ">= 2.7.10"},
      {:mint, ">= 1.10.2"}
    ]
  end

  defp elixirc_paths(:test), do: ["lib", "test/support"]
  defp elixirc_paths(_environment), do: ["lib"]

  defp package do
    [
      maintainers: ["Vince Nibler"],
      licenses: ["MIT"],
      links: %{"GitHub" => @source_url},
      files: ~w(lib .formatter.exs mix.exs README.md LICENSE CHANGELOG.md SECURITY.md)
    ]
  end

  defp docs do
    [
      main: "readme",
      source_url: @source_url,
      extras: ["README.md", "CHANGELOG.md", "SECURITY.md"]
    ]
  end

  def cli do
    [preferred_envs: [precommit: :test]]
  end

  defp aliases do
    [
      precommit: [
        "format --check-formatted",
        "compile --warnings-as-errors",
        "test",
        "cmd sh scripts/check_consumer.sh"
      ]
    ]
  end
end
