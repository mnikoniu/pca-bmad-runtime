# pca-bmad-runtime

Portable BMAD runtime for cross-org collaboration.

## Contents

| Directory | Purpose |
|-----------|---------|
| `_config/` | Agent configuration, manifests, IDE integration templates |
| `core/` | Core BMAD framework files |
| `bmm/` | BMAD Method Module — agents, configs, workflows |
| `bmb/` | BMAD Builder Module — agents, workflows |
| `tea/` | Test Engineering & Architecture module |
| `cis/` | Creative & Innovation Strategy module |
| `scripts/` | Workspace setup and utility scripts |

## Usage

This repository is consumed via a **multi-root workspace**. It appears as a peer root alongside project collaboration repositories.

### Workspace Layout

```text
~/workspace/
├── bmad/                  # this repo (pca-bmad-runtime)
├── docs/                  # docs nexus (PCA contributors only)
└── docs-collab/
    └── <project>/         # docs-collab-<project>
```

External collaborators who do not need the full `docs` nexus:

```text
~/workspace/
├── bmad/                  # this repo (pca-bmad-runtime)
└── docs-collab/
    └── <project>/         # docs-collab-<project>
```

### Setup

1. Clone this repository into your workspace directory.
2. Run the workspace setup script to generate the multi-root workspace configuration: `./bmad/scripts/eco-workspace-setup.sh`.
3. Open the generated workspace file in your IDE.
4. BMAD agents resolve runtime files from this root directly.

## Source of Truth

This repository is the **canonical source** for the BMAD runtime. Runtime changes are authored here and distributed to all consumers via the multi-root workspace.

## Versioning

Tagged releases are used for stability. Collaboration workspaces should update the runtime by checking out a tagged release rather than tracking `main` continuously.
