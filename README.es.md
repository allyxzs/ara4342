# 📷 ARA 4342 · Cronista · Fotografía cinematográfica

[![CI](https://github.com/allyxzs/ara4342/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4342/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4342/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4342/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4342/)

## Acerca de
Agente local-first y trilingüe para **Fotografía cinematográfica** en el rol de **Cronista**. Conduce el día: guion, bienvenida y plan B.

- 📷 Plan de luz
- 📷 Elección de lente
- 📷 Paleta de colores
- 📷 Movimientos de cámara

## Captura
![ARA 4342 screenshot](docs/screenshot.png)

## Demostración
![ARA 4342 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Herramienta educativa: no descarga ni redistribuye obras protegidas.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara4342.cr` with specs in `spec/ara4342_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
