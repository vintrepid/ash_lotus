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
            revision: "0bf84e309245b06b8ef2daf5d2f6405ed591311b",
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
       github: "vintrepid/ash_ri", ref: "d187724af550c6c55ea285d64fcff8d07901237c", override: true},
      # Match the Apple identity verification fix already used by consumers.
      {:assent, ">= 0.3.2", override: true},
      {:ash,
       github: "vintrepid/ash_lotus_core",
       ref: "99702b746b9b6cd641cebcd6a291d0007c9f94aa",
       override: true},
      {:korero,
       github: "vintrepid/korero", ref: "73cd24751d9792d48966b2a844177b08469c977e", override: true},
      {:journal_ash,
       github: "vintrepid/journal_ash",
       ref: "f8bb4905bad77dc218a2764cb1febd359163b7c6",
       override: true},
      {:solid_ash,
       github: "vintrepid/solid_ash",
       ref: "4392df56fb430ca54dc4e512883627207e1d603c",
       override: true},
      {:tag_ash,
       github: "vintrepid/tag_ash",
       ref: "49cfa9a79588178321ff261f55b012480c2bff8a",
       override: true},
      {:cinder,
       github: "vintrepid/cinder", ref: "0bf84e309245b06b8ef2daf5d2f6405ed591311b", override: true},
      {:ash_authentication,
       git: "https://github.com/vintrepid/ash_authentication.git",
       ref: "f8e11170994e5f875b635b9b33b616a1b4e19812",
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
