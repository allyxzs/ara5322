# 🌙 ARA 5322 · Cronista · Sueño y Descanso

[![CI](https://github.com/allyxzs/ara5322/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5322/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5322/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5322/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5322/)

## Acerca de
Agente local-first y trilingüe para **Sueño y Descanso** en el rol de **Cronista**. Conduce el día: guion, bienvenida y plan B.

- 🌙 Fundamentos de sueño y descanso
- 🌙 Plan semanal de sueño y descanso
- 🌙 Lista de verificación de sueño y descanso
- 🌙 Notas de sueño y descanso

## Captura
![ARA 5322 screenshot](docs/screenshot.png)

## Demostración
![ARA 5322 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Contenido educativo de bienestar: no diagnostica y no sustituye terapia ni atención profesional. En crisis, busca ayuda profesional o de emergencia.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5322.cr` with specs in `spec/ara5322_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
