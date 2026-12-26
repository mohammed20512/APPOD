# APPOS Starter v1

A first foundation, not the complete APPOS vision. Includes a Next.js dashboard, Groq AI route, Tavily search route, Supabase email magic-link UI, and SQL schema with Row Level Security.

## Setup
1. Copy `.env.example` to `.env.local`.
2. Fill `GROQ_API_KEY`, `TAVILY_API_KEY`, `NEXT_PUBLIC_SUPABASE_URL`, and `NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY`.
3. In Supabase: Authentication → Sign In / Providers → enable Email. Set Site URL and allowed redirect URLs for your local/deployed app.
4. In Supabase SQL Editor, run `supabase/schema.sql`.
5. Install Node.js 20.9+ and run `npm install`, then `npm run dev`.
6. Import the repository into Vercel and add the same four environment variables.

Never commit `.env.local`. Never put Groq/Tavily secrets in browser code. Supabase publishable key is designed for client use only when RLS policies protect data.

## Current limitations
This archive has not been installed or run in a live environment here. The ZIP structure can be checked, but npm build and live API/auth tests remain to be done. The SQL creates a projects table, but the UI does not yet save/list projects. Email sign-in requires correct Supabase URL and email delivery configuration. Code generation, sandbox execution, automated repair, multilingual UI, project save/list, deployment automation and app-store publishing are future milestones. Add rate limiting, monitoring, abuse protection and a security review before public launch.
