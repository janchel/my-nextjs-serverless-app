export default function Home() {
  return (
    <main style={{ padding: "40px", fontFamily: "system-ui, sans-serif" }}>
      <h1>Hello SST + Next.js + CloudFront</h1>
      <p>
        Deployment time: {new Date().toISOString()}
      </p>
    </main>
  );
}