# CI/CD Demo

Next.js loyihasi uchun CI/CD: har bir `git push` da GitHub Actions kodni avtomatik tekshiradi, Vercel esa saytni avtomatik deploy qiladi.

## CI — Continuous Integration

`.github/workflows/ci.yml` har safar `main` branch'ga push yoki Pull Request bo'lganda ishga tushadi:

1. Checkout — kodni yuklab oladi
2. Node.js 22 o'rnatadi (npm cache bilan)
3. `npm ci` — paketlarni `package-lock.json` bo'yicha o'rnatadi
4. `npm run lint` — ESLint
5. `npm test` — Vitest testlar (`lib/math.test.ts`)
6. `npm run build` — Next.js build

Bitta step fail bo'lsa, pipeline to'xtaydi va xato darhol ko'rinadi.

## CD — Continuous Deployment

GitHub + Vercel:

1. vercel.com ga GitHub bilan kiring
2. **Add New → Project** da `ergashev-dev/ci-cd` repository'ni import qiling (Framework: Next.js avtomatik aniqlanadi)
3. **Deploy** tugmasini bosing
4. Shundan keyin har bir push uchun Vercel o'zi build va deploy qiladi

## Lokal ishga tushirish

```bash
npm install
npm run dev      # development
npm run lint     # ESLint
npm test         # Vitest
npm run build    # production build
```
