# Zener Cards — ESP Trainer

A free, in-browser practice tool built on the classic **Zener card** deck — the five symbols used in the early ESP experiments at Duke University. Predict the next card before you see it, and the app scores every call so you can track your accuracy.

**Live app:** [radius.center/zener/zener.html](https://radius.center/zener/zener.html)

| Circle | Plus | Waves | Square | Star |
|:---:|:---:|:---:|:---:|:---:|
| ◯ | ✚ | 〰 | ▢ | ☆ |

## Features

- **35 possible cards** — the five classic shapes in seven pen colors (black, purple, blue, green, yellow, orange, red)
- **Instant scoring** — 2 points when shape and color both match, 1 point for one match, 0 for none
- **Running accuracy** — a live *Correct / Total (percentage)* counter
- **Light & dark mode** — remembered between visits
- **Touch-friendly** — enlarged controls and full-width card images on phones and tablets
- **No account, no tracking** — everything runs locally in the browser; nothing is sent to a server

## How to use it

1. **Choose the shape** you expect: Circle, Plus, Waves, Square, or Star.
2. **Choose the color** you expect: Black, Purple, Blue, Green, Yellow, Orange, or Red.
3. **Press Reveal.** A card is drawn at random, shown on screen, and your guess is scored immediately.
4. **Press New** to clear the card and selections, then make your next call. The button alternates between *Reveal* and *New* after every draw.

> Decide before you look — the score is recorded the instant you press *Reveal*, and an empty guess counts as a miss.

## Scoring

| Your guess | Points |
|---|---|
| Shape **and** color both match | 2 |
| Only one of them matches | 1 |
| Neither matches | 0 |

Because one round can earn up to 2 points while the total counts rounds, the percentage can pass 100% — a 100% score simply means one point per card on average. Counters reset when the page reloads; only your light/dark preference is saved.

## The odds

| If you are only guessing… | Chance per card |
|---|---|
| Shape is correct | 1 in 5 (20%) |
| Color is correct | 1 in 7 (≈14.3%) |
| Shape **and** color are correct | 1 in 35 (≈2.9%) |
| Expected score | ≈0.34 points per card (≈34 points per 100 cards) |

Short streaks above or below that are statistical noise, not a change in ability.

## Background

Zener cards were designed in the early 1930s by psychologist **Karl Zener** for parapsychologist **J. B. Rhine** at Duke University. The original deck has **25 cards** built from five symbols — circle, cross (plus), three wavy lines, square, and star — each appearing five times, replacing hand-drawn cards so ESP tests could be repeated with a standardized deck. In the classic experiment a "sender" looks at one card at a time while a "receiver" names the symbol; consistently beating chance was read as evidence of telepathy. The same test opens the 1984 film *Ghostbusters*.

This app keeps the five shapes but adds seven colors (35 cards). The optional **Straight / Curved** pattern choices are cosmetic and do not affect scoring.

## A word of honesty

Careful laboratory work over nearly a century has not produced reliable evidence that Zener cards measure psychic ability. Randomness, selective memory, and streaks are expected — enjoy the app as a mindfulness or intuition game, not as proof of anything.

## Run it locally

No build step or server is required — it is plain HTML, CSS, and JavaScript.

```text
open zener.html
```

| File | Purpose |
|---|---|
| `zener.html` | The app: cards, controls, scoring |
| `help.html` | Instructions, scoring, background, FAQ |
| `1-*.png` … `5-*.png` | Card images (shape prefix 1–5, one per color) |
| `favicon.png` | Site icon |

## Deployment

The app is deployed at [radius.center](https://radius.center/zener/zener.html) as static files; pushing to `main` and syncing the folder to the web root is all it takes.
