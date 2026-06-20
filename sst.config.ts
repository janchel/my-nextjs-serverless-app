/// <reference path="./.sst/platform/config.d.ts" />

export default $config({
  app(input) {
    return {
      name: "my-nextjs-app",
      removal: input?.stage === "production" ? "retain" : "remove",
      protect: ["production"].includes(input?.stage),
      home: "aws",
      providers: {
        aws: {
          region: "ap-southeast-1",
          defaultTags: {
            tags: {
              Project: "my-nextjs-app",
              Stage: input?.stage || "dev",
              ManagedBy: "sst",
            },
          },
        },
      },
    };
  },
  async run() {
    const { MyStack } = await import("./stacks/MyStack");
    MyStack();
  },
});