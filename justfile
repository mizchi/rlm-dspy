set shell := ["zsh", "-cu"]

default:
  @just --list

install:
  pnpm install

test:
  pnpm test

check:
  pnpm check

eval *args:
  pnpm node scripts/eval.ts {{args}}

eval-ablation *args:
  pnpm node scripts/eval_ablation.ts {{args}}

flatbuffers-longrun *args:
  pnpm node scripts/flatbuffers_long_run.ts {{args}}

lint-longrun *args:
  pnpm node scripts/lint_long_run.ts {{args}}

moon-check:
  moon -C moonbit check --target native src

moon-test:
  moon -C moonbit test --target native src

ci: test check
