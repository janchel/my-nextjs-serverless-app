export function MyStack() {
  const site = new sst.aws.Nextjs("MyWeb", {
    path: "web",
  });

  return {
    site: site.url,
  };
}