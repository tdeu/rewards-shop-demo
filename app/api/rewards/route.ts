import 'server-only';
import { NextResponse } from 'next/server';

// Lists the reward packs. Read-only, no Hedera key involved.
export async function GET() {
  return NextResponse.json({ packs: [{ id: 'starter', priceHbar: 25 }] });
}
