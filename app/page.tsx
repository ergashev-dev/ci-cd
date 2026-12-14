import { sum, subtract } from "@/lib/math";

export default function Home() {
  return (
    <main style={{ padding: 40, fontFamily: "sans-serif" }}>
      <h1>CI/CD Demo</h1>
      <p>2 + 3 = {sum(2, 3)}</p>
      <p>5 - 2 = {subtract(5, 2)}</p>
    </main>
  );
}
