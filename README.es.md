# ⛑️ ARA 5604 · Curador · Primeros Auxilios Básicos

[![CI](https://github.com/allyxzs/ara5604/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5604/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5604/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5604/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5604/)

## Acerca de
Agente local-first y trilingüe para **Primeros Auxilios Básicos** en el rol de **Curador**. Explora tradiciones, etiqueta e ideas económicas.

- ⛑️ Fundamentos de primeros auxilios básicos
- ⛑️ Plan semanal de primeros auxilios básicos
- ⛑️ Lista de verificación de primeros auxilios básicos
- ⛑️ Notas de primeros auxilios básicos

## Captura
![ARA 5604 screenshot](docs/screenshot.png)

## Demostración
![ARA 5604 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Orientación general y educativa: no sustituye servicios de emergencia ni autoridades oficiales. En una emergencia, llama al número de emergencia local.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5604.cr` with specs in `spec/ara5604_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
