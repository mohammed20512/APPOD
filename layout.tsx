import type { Metadata } from "next"; import "./globals.css";
export const metadata: Metadata = { title: "APPOS — Build, Prove, Evolve", description: "Research, improve and build better software products." };
export default function RootLayout({children}:{children:React.ReactNode}) { return <html lang="en"><body>{children}</body></html>; }
