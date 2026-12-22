import type { Metadata } from "next";
import "./globals.css";
export const metadata: Metadata = {
 title:"KAVENZO CO. — Your Style. Your Design. Your Identity.",
 description:"Premium custom apparel, sublimation printing and personalised products by KAVENZO CO.",
};
export default function RootLayout({children}:{children:React.ReactNode}) {
 return <html lang="en"><body>{children}</body></html>;
}
