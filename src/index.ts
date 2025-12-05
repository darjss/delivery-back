import { Elysia } from "elysia";
import { openapi } from '@elysiajs/openapi'
import { CloudflareAdapter } from 'elysia/adapter/cloudflare-worker'

const app = new Elysia({
  aot:false,
  adapter: CloudflareAdapter,
})
.use(openapi())
.get("/", () => "Hello Elysia");

export default app;
