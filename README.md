# swift_bite

Flutter food delivery app with role-based restaurant, customer, flows — built with Clean Architecture, BLoC, and Firebase.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1.0"/>
<title>SwiftBite – All UI Screens</title>
<style>
  :root {
    --orange: #F97316;
    --orange-light: #FFF7ED;
    --orange-mid: #FED7AA;
    --green: #16A34A;
    --green-light: #F0FDF4;
    --green-mid: #BBF7D0;
    --blue: #2563EB;
    --blue-light: #EFF6FF;
    --blue-mid: #BFDBFE;
    --red: #EF4444;
    --purple: #7C3AED;
    --purple-light: #F5F3FF;
    --yellow: #F59E0B;
    --bg: #1a1a2e;
    --surface: #16213e;
    --card: #1f2b47;
    --phone-bg: #F8F9FB;
    --phone-border: #334155;
    --text-primary: #1E293B;
    --text-secondary: #64748B;
    --text-muted: #94A3B8;
    --border: #E2E8F0;
    --border-strong: #CBD5E1;
    --surface-1: #F1F5F9;
    --surface-2: #FFFFFF;
    --bg-accent: #F1F5F9;
  }

  * { box-sizing: border-box; margin: 0; padding: 0; }

  body {
    background: var(--bg);
    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
    min-height: 100vh;
    padding: 24px 16px 40px;
  }

  /* ── Page header ── */
  .page-header {
    text-align: center;
    margin-bottom: 40px;
  }
  .page-header .logo {
    font-size: 28px;
    font-weight: 700;
    color: var(--orange);
    letter-spacing: -0.5px;
  }
  .page-header .logo span { color: #fff; }
  .page-header p {
    color: #94A3B8;
    font-size: 13px;
    margin-top: 4px;
  }

  /* ── Section labels ── */
  .section-label {
    text-align: center;
    color: var(--orange);
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 2px;
    text-transform: uppercase;
    margin: 40px 0 20px;
    display: flex;
    align-items: center;
    gap: 12px;
  }
  .section-label::before, .section-label::after {
    content: '';
    flex: 1;
    height: 1px;
    background: #2d3f5e;
  }

  /* ── Role badges ── */
  .role-badge {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    font-size: 10px;
    font-weight: 600;
    letter-spacing: 1.5px;
    text-transform: uppercase;
    padding: 4px 12px;
    border-radius: 20px;
    margin: 0 auto 20px;
    display: flex;
    width: fit-content;
    margin: 0 auto 20px;
  }
  .role-customer { background: rgba(249,115,22,0.15); color: var(--orange); border: 1px solid rgba(249,115,22,0.3); }
  .role-owner    { background: rgba(22,163,74,0.15);  color: var(--green);  border: 1px solid rgba(22,163,74,0.3);  }
  .role-rider    { background: rgba(37,99,235,0.15);  color: var(--blue);   border: 1px solid rgba(37,99,235,0.3);  }
  .role-shared   { background: rgba(124,58,237,0.15); color: var(--purple); border: 1px solid rgba(124,58,237,0.3); }

  /* ── Grid layouts ── */
  .phones-grid {
    display: flex;
    flex-wrap: wrap;
    gap: 28px;
    justify-content: center;
    max-width: 1200px;
    margin: 0 auto;
  }

  /* ── Phone frame ── */
  .phone-wrap {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 10px;
  }
  .phone-name {
    font-size: 10px;
    color: #94A3B8;
    text-align: center;
    font-weight: 500;
    letter-spacing: 0.5px;
    text-transform: uppercase;
  }
  .phone {
    width: 210px;
    border-radius: 36px;
    border: 2.5px solid var(--phone-border);
    background: var(--phone-bg);
    overflow: hidden;
    display: flex;
    flex-direction: column;
    box-shadow: 0 20px 60px rgba(0,0,0,0.5), 0 0 0 1px rgba(255,255,255,0.05);
    min-height: 440px;
  }
  .notch-bar {
    height: 30px;
    background: var(--phone-bg);
    display: flex;
    align-items: center;
    justify-content: center;
    flex-shrink: 0;
    border-bottom: 0.5px solid var(--border);
  }
  .notch {
    width: 64px;
    height: 8px;
    background: #CBD5E1;
    border-radius: 4px;
  }

  /* ── Shared UI atoms ── */
  .scr-hdr {
    display: flex;
    align-items: center;
    gap: 8px;
    padding: 10px 12px;
    border-bottom: 0.5px solid var(--border);
    background: var(--surface-2);
    flex-shrink: 0;
  }
  .scr-hdr-title { font-size: 13px; font-weight: 600; color: var(--text-primary); }
  .back { font-size: 18px; color: var(--text-secondary); line-height: 1; cursor: pointer; }
  .ml-auto { margin-left: auto; }

  .scroll-body { flex: 1; overflow-y: auto; }
  .scroll-body::-webkit-scrollbar { display: none; }

  .bottom-nav {
    height: 54px;
    border-top: 0.5px solid var(--border);
    display: flex;
    background: var(--surface-2);
    flex-shrink: 0;
  }
  .nav-item {
    flex: 1;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    gap: 2px;
    font-size: 9px;
    color: var(--text-muted);
  }
  .nav-item.active-o { color: var(--orange); }
  .nav-item.active-g { color: var(--green); }
  .nav-item.active-b { color: var(--blue); }
  .nav-icon { font-size: 19px; }

  .btn-primary {
    background: var(--orange);
    color: white;
    border: none;
    border-radius: 10px;
    padding: 10px;
    font-size: 12px;
    font-weight: 600;
    text-align: center;
    cursor: pointer;
    width: 100%;
  }
  .btn-green {
    background: var(--green);
    color: white;
    border: none;
    border-radius: 10px;
    padding: 10px;
    font-size: 12px;
    font-weight: 600;
    text-align: center;
    cursor: pointer;
    width: 100%;
  }
  .btn-blue {
    background: var(--blue);
    color: white;
    border: none;
    border-radius: 10px;
    padding: 10px;
    font-size: 12px;
    font-weight: 600;
    text-align: center;
    cursor: pointer;
    width: 100%;
  }
  .btn-outline {
    border: 0.5px solid var(--border-strong);
    background: var(--surface-1);
    color: var(--text-secondary);
    border-radius: 10px;
    padding: 10px;
    font-size: 12px;
    font-weight: 500;
    text-align: center;
    cursor: pointer;
    width: 100%;
  }
  .field-label { font-size: 10px; color: var(--text-secondary); margin-bottom: 3px; font-weight: 600; }
  .field {
    background: var(--surface-1);
    border: 0.5px solid var(--border);
    border-radius: 8px;
    padding: 9px 10px;
    font-size: 11px;
    color: var(--text-muted);
    margin-bottom: 10px;
    width: 100%;
  }
  .card {
    background: var(--surface-2);
    border: 0.5px solid var(--border);
    border-radius: 12px;
    overflow: hidden;
  }
  .divider { height: 0.5px; background: var(--border); }
  .pad { padding: 10px 12px; }
  .pad-sm { padding: 7px 12px; }
  .star { color: var(--yellow); }
  .tag {
    display: inline-flex;
    align-items: center;
    gap: 3px;
    font-size: 9px;
    padding: 2px 7px;
    border-radius: 20px;
  }
  .tag-green { background: var(--green-light); color: var(--green); border: 0.5px solid var(--green-mid); }
  .tag-orange { background: var(--orange-light); color: var(--orange); border: 0.5px solid var(--orange-mid); }
  .tag-blue { background: var(--blue-light); color: var(--blue); border: 0.5px solid var(--blue-mid); }
  .tag-red { background: #FEF2F2; color: var(--red); border: 0.5px solid #FECACA; }

  /* toggle */
  .toggle-wrap { display: flex; align-items: center; gap: 6px; }
  .toggle-track { width: 30px; height: 16px; border-radius: 8px; position: relative; flex-shrink: 0; }
  .toggle-track.on { background: var(--green); }
  .toggle-track.off { background: var(--border-strong); }
  .toggle-thumb { width: 12px; height: 12px; background: white; border-radius: 50%; position: absolute; top: 2px; }
  .toggle-thumb.on { right: 2px; }
  .toggle-thumb.off { left: 2px; }

  /* ═══════════════════════════════════════
     SCREEN-SPECIFIC STYLES
  ═══════════════════════════════════════ */

  /* ── Splash ── */
  .splash-bg {
    flex: 1;
    background: linear-gradient(160deg, #EA6A0A 0%, #F97316 60%, #FB923C 100%);
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    gap: 10px;
  }
  .splash-logo { width: 64px; height: 64px; background: white; border-radius: 18px; display: flex; align-items: center; justify-content: center; font-size: 32px; box-shadow: 0 8px 24px rgba(0,0,0,0.2); }
  .splash-name { color: white; font-size: 22px; font-weight: 700; letter-spacing: -0.5px; }
  .splash-tag { color: rgba(255,255,255,0.75); font-size: 11px; }
  .loader-bar { width: 80px; height: 3px; background: rgba(255,255,255,0.3); border-radius: 2px; margin-top: 20px; overflow: hidden; }
  .loader-fill { width: 55%; height: 100%; background: white; border-radius: 2px; }

  /* ── Onboarding ── */
  .ob-body { flex: 1; display: flex; flex-direction: column; padding: 14px; }
  .ob-img { border-radius: 14px; display: flex; align-items: center; justify-content: center; margin-bottom: 14px; position: relative; overflow: hidden; flex-shrink: 0; }
  .ob-title { font-size: 15px; font-weight: 700; color: var(--text-primary); margin-bottom: 6px; line-height: 1.3; }
  .ob-sub { font-size: 11px; color: var(--text-secondary); line-height: 1.6; margin-bottom: 14px; flex: 1; }
  .dots { display: flex; gap: 5px; margin-bottom: 14px; }
  .dot { width: 7px; height: 7px; border-radius: 3.5px; background: var(--border-strong); }
  .dot.done { background: var(--orange); opacity: 0.4; }
  .dot.active { width: 20px; background: var(--orange); }
  .btn-row { display: flex; gap: 8px; }
  .btn-back { flex: 1; border: 0.5px solid var(--border-strong); border-radius: 10px; padding: 9px; font-size: 11px; font-weight: 600; text-align: center; color: var(--text-secondary); }
  .btn-next { flex: 2; background: var(--orange); border-radius: 10px; padding: 9px; font-size: 11px; font-weight: 600; text-align: center; color: white; }

  /* ── Login / Register ── */
  .auth-body { flex: 1; padding: 16px; display: flex; flex-direction: column; overflow-y: auto; }
  .auth-logo { font-size: 20px; font-weight: 700; color: var(--orange); margin-bottom: 2px; }
  .auth-sub { font-size: 10px; color: var(--text-muted); margin-bottom: 16px; }
  .role-pills { display: flex; gap: 6px; margin-bottom: 12px; }
  .role-pill { flex: 1; border: 0.5px solid var(--border); border-radius: 20px; padding: 5px 3px; font-size: 9px; text-align: center; color: var(--text-secondary); }
  .role-pill.active { border-color: var(--orange); background: var(--orange-light); color: var(--orange); }
  .or-row { display: flex; align-items: center; gap: 8px; margin: 8px 0; }
  .or-line { flex: 1; height: 0.5px; background: var(--border); }
  .or-text { font-size: 10px; color: var(--text-muted); }
  .btn-google { background: var(--surface-1); border: 0.5px solid var(--border); border-radius: 10px; padding: 9px; font-size: 11px; color: var(--text-primary); text-align: center; display: flex; align-items: center; justify-content: center; gap: 6px; }
  .g-icon { width: 14px; height: 14px; border-radius: 50%; background: #EA4335; display: inline-block; flex-shrink: 0; }
  .link-row { font-size: 10px; color: var(--text-muted); text-align: center; margin-top: auto; padding-top: 8px; }
  .link-row a { color: var(--orange); text-decoration: none; font-weight: 600; }

  /* ── Register Restaurant ── */
  .reg-hero { height: 80px; background: linear-gradient(135deg, #16A34A, #22C55E); display: flex; align-items: center; justify-content: center; gap: 8px; flex-shrink: 0; }
  .reg-hero-icon { width: 44px; height: 44px; background: rgba(255,255,255,0.2); border-radius: 12px; display: flex; align-items: center; justify-content: center; font-size: 22px; }
  .step-indicator { display: flex; align-items: center; gap: 0; padding: 10px 12px; border-bottom: 0.5px solid var(--border); flex-shrink: 0; }
  .step-dot { width: 22px; height: 22px; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 10px; font-weight: 700; flex-shrink: 0; }
  .step-dot.done { background: var(--green); color: white; }
  .step-dot.current { background: var(--orange); color: white; }
  .step-dot.todo { background: var(--surface-1); color: var(--text-muted); border: 1px solid var(--border); }
  .step-line { flex: 1; height: 1px; background: var(--border); }
  .step-line.done { background: var(--green); }

  /* ── Home ── */
  .banner { height: 82px; background: linear-gradient(135deg, #EA6A0A, #F97316); border-radius: 12px; padding: 12px; display: flex; flex-direction: column; justify-content: flex-end; position: relative; overflow: hidden; }
  .banner-emoji { position: absolute; right: 12px; top: 50%; transform: translateY(-50%); font-size: 32px; opacity: 0.9; }
  .rest-card { border-radius: 12px; overflow: hidden; border: 0.5px solid var(--border); background: var(--surface-2); }
  .rest-img { height: 80px; display: flex; align-items: center; justify-content: center; font-size: 36px; position: relative; }
  .rest-badge { position: absolute; top: 6px; left: 6px; background: var(--orange); color: white; font-size: 8px; padding: 2px 6px; border-radius: 4px; font-weight: 600; }
  .rest-info { padding: 8px 10px 10px; }
  .rest-name { font-size: 12px; font-weight: 600; color: var(--text-primary); margin-bottom: 3px; }
  .meta-row { display: flex; gap: 8px; flex-wrap: wrap; }
  .meta-item { font-size: 9px; color: var(--text-muted); display: flex; align-items: center; gap: 2px; }

  /* ── Restaurant Detail ── */
  .menu-tabs { display: flex; border-bottom: 0.5px solid var(--border); overflow-x: auto; flex-shrink: 0; }
  .menu-tabs::-webkit-scrollbar { display: none; }
  .m-tab { font-size: 10px; padding: 7px 12px; color: var(--text-muted); white-space: nowrap; flex-shrink: 0; }
  .m-tab.active { color: var(--orange); border-bottom: 2px solid var(--orange); }
  .menu-item { display: flex; gap: 8px; padding: 9px 12px; border-bottom: 0.5px solid var(--border); }
  .menu-img { width: 50px; height: 50px; border-radius: 8px; background: var(--orange-light); display: flex; align-items: center; justify-content: center; font-size: 24px; flex-shrink: 0; }
  .menu-name { font-size: 11px; font-weight: 600; color: var(--text-primary); margin-bottom: 2px; }
  .menu-desc { font-size: 9px; color: var(--text-muted); margin-bottom: 5px; line-height: 1.4; }
  .menu-price { font-size: 11px; font-weight: 600; color: var(--orange); }
  .add-btn { width: 24px; height: 24px; border-radius: 7px; background: var(--orange); color: white; display: flex; align-items: center; justify-content: center; font-size: 16px; font-weight: 700; align-self: flex-end; flex-shrink: 0; line-height: 1; }

  /* ── Cart ── */
  .cart-item { display: flex; align-items: center; gap: 8px; padding: 9px 12px; border-bottom: 0.5px solid var(--border); }
  .cart-img { width: 42px; height: 42px; border-radius: 8px; background: var(--orange-light); display: flex; align-items: center; justify-content: center; font-size: 22px; flex-shrink: 0; }
  .qty-ctrl { display: flex; align-items: center; gap: 6px; margin-left: auto; }
  .qty-btn { width: 22px; height: 22px; border-radius: 6px; border: 0.5px solid var(--border); display: flex; align-items: center; justify-content: center; font-size: 13px; color: var(--text-primary); background: var(--surface-1); flex-shrink: 0; }
  .qty-val { font-size: 12px; font-weight: 600; color: var(--text-primary); min-width: 12px; text-align: center; }

  /* ── Checkout ── */
  .pay-option { display: flex; align-items: center; gap: 8px; padding: 8px; border: 0.5px solid var(--border); border-radius: 10px; margin-bottom: 7px; }
  .pay-option.active { border-color: var(--orange); background: var(--orange-light); }
  .pay-icon { width: 30px; height: 30px; border-radius: 8px; background: var(--surface-1); display: flex; align-items: center; justify-content: center; font-size: 15px; flex-shrink: 0; }
  .radio { width: 15px; height: 15px; border-radius: 50%; border: 1.5px solid var(--border); margin-left: auto; flex-shrink: 0; }
  .radio.active { border-color: var(--orange); background: var(--orange); }

  /* ── Tracking ── */
  .track-map { height: 120px; background: #EEF2FF; position: relative; overflow: hidden; flex-shrink: 0; }
  .road { position: absolute; background: rgba(0,0,0,0.08); }
  .road-h { height: 2px; width: 100%; }
  .road-v { width: 2px; height: 100%; }
  .tl-item { display: flex; align-items: center; gap: 8px; }
  .tl-dot { width: 10px; height: 10px; border-radius: 50%; flex-shrink: 0; }
  .tl-dot.done { background: var(--orange); }
  .tl-dot.cur { background: var(--orange); box-shadow: 0 0 0 3px var(--orange-light); }
  .tl-dot.todo { background: var(--border); }
  .tl-lbl { font-size: 10px; color: var(--text-muted); }
  .tl-lbl.done { color: var(--text-primary); }
  .tl-lbl.cur { color: var(--orange); font-weight: 600; }
  .tl-line { width: 1px; height: 10px; background: var(--border); margin-left: 4px; }

  /* ── Orders ── */
  .order-card { border: 0.5px solid var(--border); border-radius: 10px; margin-bottom: 8px; overflow: hidden; }
  .order-hdr { display: flex; justify-content: space-between; align-items: center; padding: 8px 10px; background: var(--surface-1); border-bottom: 0.5px solid var(--border); }
  .order-rest { font-size: 11px; font-weight: 600; color: var(--text-primary); }
  .order-body { padding: 8px 10px; }

  /* ── Profile ── */
  .prof-hero { padding: 14px 12px; display: flex; align-items: center; gap: 10px; border-bottom: 0.5px solid var(--border); background: var(--surface-1); }
  .prof-av { width: 50px; height: 50px; border-radius: 50%; background: var(--orange-light); display: flex; align-items: center; justify-content: center; font-size: 26px; flex-shrink: 0; border: 2px solid var(--orange); }
  .menu-row { display: flex; align-items: center; gap: 9px; padding: 10px 12px; border-bottom: 0.5px solid var(--border); }
  .menu-row-icon { width: 30px; height: 30px; border-radius: 8px; background: var(--surface-1); display: flex; align-items: center; justify-content: center; font-size: 15px; flex-shrink: 0; }

  /* ── Saved Addresses ── */
  .addr-card { display: flex; gap: 8px; padding: 10px; border: 0.5px solid var(--border); border-radius: 10px; margin-bottom: 8px; }
  .addr-icon { width: 32px; height: 32px; border-radius: 8px; background: var(--orange-light); display: flex; align-items: center; justify-content: center; font-size: 15px; flex-shrink: 0; }

  /* ── Notifications ── */
  .notif-item { display: flex; gap: 9px; padding: 10px 12px; border-bottom: 0.5px solid var(--border); }
  .notif-icon { width: 34px; height: 34px; border-radius: 10px; display: flex; align-items: center; justify-content: center; font-size: 16px; flex-shrink: 0; }
  .notif-dot { width: 7px; height: 7px; border-radius: 50%; background: var(--orange); flex-shrink: 0; margin-top: 4px; }

  /* ── Restaurant Dashboard ── */
  .owner-top { background: linear-gradient(135deg, #15803D, #16A34A); padding: 12px; flex-shrink: 0; }
  .stat-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 7px; padding: 10px 12px; border-bottom: 0.5px solid var(--border); }
  .stat-card { background: var(--surface-1); border-radius: 9px; padding: 8px; }
  .stat-label { font-size: 9px; color: var(--text-muted); margin-bottom: 2px; }
  .stat-val { font-size: 14px; font-weight: 700; color: var(--text-primary); }
  .stat-sub { font-size: 9px; color: var(--green); }
  .new-order-card { margin: 0 12px 8px; border: 1.5px solid var(--green); border-radius: 10px; overflow: hidden; }
  .new-order-hdr { background: var(--green-light); padding: 7px 9px; display: flex; justify-content: space-between; align-items: center; border-bottom: 0.5px solid var(--green-mid); }
  .prep-card { margin: 0 12px 8px; border: 0.5px solid var(--orange-mid); border-radius: 10px; overflow: hidden; }
  .prep-hdr { background: var(--orange-light); padding: 7px 9px; display: flex; justify-content: space-between; align-items: center; border-bottom: 0.5px solid var(--orange-mid); }

  /* ── Menu Management ── */
  .menu-cat-hdr { padding: 6px 12px; font-size: 9px; font-weight: 700; color: var(--text-muted); background: var(--surface-1); text-transform: uppercase; letter-spacing: 0.5px; }
  .m-item { display: flex; align-items: center; gap: 8px; padding: 9px 12px; border-bottom: 0.5px solid var(--border); }
  .m-img { width: 42px; height: 42px; border-radius: 8px; background: var(--orange-light); display: flex; align-items: center; justify-content: center; font-size: 22px; flex-shrink: 0; }

  /* ── Add Menu Item ── */
  .img-upload { height: 80px; border: 1.5px dashed var(--border-strong); border-radius: 10px; display: flex; align-items: center; justify-content: center; flex-direction: column; gap: 4px; margin-bottom: 10px; background: var(--surface-1); }

  /* ── Earnings chart ── */
  .bar-chart { display: flex; align-items: flex-end; gap: 5px; height: 60px; }
  .bar-wrap { flex: 1; display: flex; flex-direction: column; align-items: center; gap: 3px; }
  .bar { width: 100%; border-radius: 3px 3px 0 0; }
  .bar-lbl { font-size: 8px; color: var(--text-muted); }

  /* ── Rider ── */
  .rider-top { background: linear-gradient(135deg, #1D4ED8, #2563EB); padding: 12px; flex-shrink: 0; }
  .delivery-card { margin: 0 12px 8px; border: 2px solid var(--blue); border-radius: 12px; overflow: hidden; }
  .delivery-hdr { background: var(--blue-light); padding: 8px 10px; border-bottom: 0.5px solid var(--blue-mid); }
  .route-point { display: flex; align-items: center; gap: 6px; }
  .route-dot { width: 9px; height: 9px; border-radius: 50%; flex-shrink: 0; }
  .route-line { width: 1px; height: 9px; background: var(--border); margin-left: 4px; }
  .delivery-map { height: 110px; background: #EEF2FF; position: relative; overflow: hidden; flex-shrink: 0; }
  .nav-bar { display: flex; align-items: center; gap: 8px; margin: 8px 12px; background: var(--blue-light); border: 0.5px solid var(--blue-mid); border-radius: 10px; padding: 8px; }
  .nav-dir { width: 32px; height: 32px; background: var(--blue); border-radius: 8px; display: flex; align-items: center; justify-content: center; font-size: 16px; flex-shrink: 0; }

  /* ── Map address picker ── */
  .map-full { flex: 1; background: #E5EAF0; position: relative; overflow: hidden; }
  .map-grid-line { position: absolute; background: rgba(255,255,255,0.7); }
  .map-center-pin { position: absolute; top: 50%; left: 50%; transform: translate(-50%, -100%); font-size: 30px; filter: drop-shadow(0 2px 4px rgba(0,0,0,0.3)); }
  .map-confirm-bar { position: absolute; bottom: 0; left: 0; right: 0; background: white; padding: 10px 12px; border-top: 0.5px solid var(--border); }

  /* ══════════════════
     FOOTER
  ══════════════════ */
  .page-footer {
    text-align: center;
    margin-top: 52px;
    color: #334155;
    font-size: 11px;
  }
  .page-footer span { color: var(--orange); font-weight: 600; }
</style>
</head>
<body>

<div class="page-header">
  <div class="logo">Swift<span>Bite</span> 🍜</div>
  <p>Complete UI Screens · Role-based Flutter App · Nepal Context</p>
</div>

<!-- ═══════════════════════════════════
     SHARED / AUTH SCREENS
═══════════════════════════════════ -->
<div class="section-label">Shared — Launch &amp; Auth</div>
<div class="role-badge role-shared">🔐 All Roles</div>

<div class="phones-grid">

  <!-- 1. Splash -->
  <div class="phone-wrap">
    <div class="phone">
      <div class="notch-bar"><div class="notch"></div></div>
      <div class="splash-bg">
        <div class="splash-logo">🍜</div>
        <div class="splash-name">SwiftBite</div>
        <div class="splash-tag">Food delivered fast</div>
        <div class="loader-bar"><div class="loader-fill"></div></div>
      </div>
    </div>
    <div class="phone-name">Splash</div>
  </div>

  <!-- 2. Onboarding 1 -->
  <div class="phone-wrap">
    <div class="phone">
      <div class="notch-bar"><div class="notch"></div></div>
      <div class="ob-body">
        <div style="display:flex;justify-content:flex-end;margin-bottom:10px"><span style="font-size:10px;color:var(--text-muted)">Skip</span></div>
        <div class="ob-img" style="height:150px;background:#FFF7ED;">
          <div style="position:relative;width:100%;height:100%;display:flex;align-items:center;justify-content:center;">
            <div style="font-size:56px">🛵</div>
            <div style="position:absolute;bottom:8px;left:50%;transform:translateX(-50%);background:var(--orange);color:white;font-size:8px;padding:3px 10px;border-radius:20px;white-space:nowrap;font-weight:600">Delivered in 30 min</div>
          </div>
        </div>
        <div class="ob-title">Fast delivery to your door</div>
        <div class="ob-sub">Order from your favourite local restaurants and get food delivered in minutes, right here in Kathmandu.</div>
        <div class="dots"><div class="dot active"></div><div class="dot"></div><div class="dot"></div></div>
        <div class="btn-row"><div class="btn-next" style="flex:1">Next →</div></div>
      </div>
    </div>
    <div class="phone-name">Onboarding 1/3</div>
  </div>

  <!-- 3. Onboarding 2 -->
  <div class="phone-wrap">
    <div class="phone">
      <div class="notch-bar"><div class="notch"></div></div>
      <div class="ob-body">
        <div style="display:flex;justify-content:flex-end;margin-bottom:10px"><span style="font-size:10px;color:var(--text-muted)">Skip</span></div>
        <div class="ob-img" style="height:150px;background:#FFF1F2;">
          <div style="position:relative;width:100%;height:100%;overflow:hidden;">
            <div style="position:absolute;height:2px;background:#E5E7EB;width:100%;top:40%"></div>
            <div style="position:absolute;height:2px;background:#E5E7EB;width:100%;top:65%"></div>
            <div style="position:absolute;width:2px;background:#E5E7EB;height:100%;left:30%"></div>
            <div style="position:absolute;width:2px;background:#E5E7EB;height:100%;left:65%"></div>
            <div style="position:absolute;width:46px;height:46px;border-radius:50%;background:rgba(249,115,22,0.12);top:52px;left:50%;transform:translateX(-50%)"></div>
            <div style="position:absolute;width:30px;height:30px;border-radius:50%;background:rgba(249,115,22,0.18);top:60px;left:50%;transform:translateX(-50%)"></div>
            <div style="position:absolute;font-size:26px;top:32px;left:50%;transform:translateX(-50%)">📍</div>
            <div style="position:absolute;font-size:14px;top:22px;left:14px">🍛</div>
            <div style="position:absolute;font-size:14px;top:22px;right:14px">🍔</div>
            <div style="position:absolute;font-size:14px;bottom:14px;left:14px">🥟</div>
            <div style="position:absolute;font-size:14px;bottom:14px;right:14px">🍕</div>
            <div style="position:absolute;bottom:8px;left:50%;transform:translateX(-50%);background:var(--orange);color:white;font-size:8px;padding:3px 10px;border-radius:20px;white-space:nowrap;font-weight:600">4 restaurants nearby</div>
          </div>
        </div>
        <div class="ob-title">Find the best food near you</div>
        <div class="ob-sub">Browse hundreds of local restaurants around Kathmandu. Filter by cuisine, rating, or delivery time and order in seconds.</div>
        <div class="dots"><div class="dot done"></div><div class="dot active"></div><div class="dot"></div></div>
        <div class="btn-row"><div class="btn-back">← Back</div><div class="btn-next">Next →</div></div>
      </div>
    </div>
    <div class="phone-name">Onboarding 2/3</div>
  </div>

  <!-- 4. Onboarding 3 -->
  <div class="phone-wrap">
    <div class="phone">
      <div class="notch-bar"><div class="notch"></div></div>
      <div class="ob-body">
        <div style="display:flex;justify-content:flex-end;margin-bottom:10px"><span style="font-size:10px;color:var(--text-muted)">Skip</span></div>
        <div class="ob-img" style="height:150px;background:#F0FDF4;">
          <div style="position:relative;width:100%;height:100%;display:flex;flex-direction:column;justify-content:center;padding:10px;gap:5px;">
            <div style="background:white;border-radius:10px;padding:8px;">
              <div style="font-size:9px;font-weight:700;color:var(--text-secondary);margin-bottom:6px;">Pay your way</div>
              <div style="display:flex;align-items:center;gap:6px;padding:5px 6px;background:#F5F3FF;border-radius:7px;margin-bottom:4px;">
                <div style="width:22px;height:22px;border-radius:5px;background:#EDE9FE;display:flex;align-items:center;justify-content:center;font-size:12px;">💜</div>
                <div><div style="font-size:9px;font-weight:600;color:#6D28D9">Khalti</div></div>
                <div style="margin-left:auto;font-size:10px;color:var(--green)">✓</div>
              </div>
              <div style="display:flex;align-items:center;gap:6px;padding:5px 6px;background:#F0FDF4;border-radius:7px;margin-bottom:4px;">
                <div style="width:22px;height:22px;border-radius:5px;background:#DCFCE7;display:flex;align-items:center;justify-content:center;font-size:12px;">🟢</div>
                <div><div style="font-size:9px;font-weight:600;color:#15803D">eSewa</div></div>
                <div style="margin-left:auto;font-size:10px;color:var(--green)">✓</div>
              </div>
              <div style="display:flex;align-items:center;gap:6px;padding:5px 6px;border-radius:7px;">
                <div style="width:22px;height:22px;border-radius:5px;background:var(--surface-1);display:flex;align-items:center;justify-content:center;font-size:12px;">💵</div>
                <div><div style="font-size:9px;font-weight:600;color:var(--text-primary)">Cash on delivery</div></div>
                <div style="margin-left:auto;font-size:10px;color:var(--green)">✓</div>
              </div>
            </div>
          </div>
        </div>
        <div class="ob-title">Easy payments, happy eating</div>
        <div class="ob-sub">Pay with Khalti, eSewa, or cash on delivery. Secure, fast, and built for Nepal. Track your rider live on the map.</div>
        <div class="dots"><div class="dot done"></div><div class="dot done"></div><div class="dot active"></div></div>
        <div class="btn-row"><div class="btn-back">← Back</div><div class="btn-next">Get started</div></div>
      </div>
    </div>
    <div class="phone-name">Onboarding 3/3</div>
  </div>

  <!-- 5. Login -->
  <div class="phone-wrap">
    <div class="phone">
      <div class="notch-bar"><div class="notch"></div></div>
      <div class="auth-body">
        <div style="font-size:36px;margin-bottom:8px">🍜</div>
        <div class="auth-logo">SwiftBite</div>
        <div class="auth-sub">Sign in to continue</div>
        <div class="field-label">Email</div>
        <div class="field">you@example.com</div>
        <div class="field-label">Password</div>
        <div class="field">••••••••</div>
        <div style="font-size:10px;color:var(--orange);text-align:right;margin-top:-6px;margin-bottom:10px;font-weight:600">Forgot password?</div>
        <div class="btn-primary" style="margin-bottom:10px">Sign in</div>
        <div class="or-row"><div class="or-line"></div><div class="or-text">or</div><div class="or-line"></div></div>
        <div class="btn-google"><div class="g-icon"></div> Continue with Google</div>
        <div class="link-row" style="margin-top:12px">Don't have an account? <a href="#">Sign up</a></div>
      </div>
    </div>
    <div class="phone-name">Login</div>
  </div>

  <!-- 6. Register -->
  <div class="phone-wrap">
    <div class="phone">
      <div class="notch-bar"><div class="notch"></div></div>
      <div class="auth-body">
        <div class="auth-logo">Create account</div>
        <div class="auth-sub">Choose your role to get started</div>
        <div class="role-pills">
          <div class="role-pill active">🧑 Customer</div>
          <div class="role-pill">🍽 Restaurant</div>
          <div class="role-pill">🛵 Rider</div>
        </div>
        <div class="field-label">Full name</div>
        <div class="field">Sudan Bhusal</div>
        <div class="field-label">Email</div>
        <div class="field">you@example.com</div>
        <div class="field-label">Phone</div>
        <div class="field">+977 98XXXXXXXX</div>
        <div class="field-label">Password</div>
        <div class="field">••••••••</div>
        <div class="btn-primary" style="margin-bottom:8px">Create account</div>
        <div class="link-row">Already have an account? <a href="#">Sign in</a></div>
      </div>
    </div>
    <div class="phone-name">Register</div>
  </div>

</div><!-- /phones-grid -->


<!-- ═══════════════════════════════════
     RESTAURANT REGISTRATION
═══════════════════════════════════ -->
<div class="section-label">Restaurant Owner — Registration Setup</div>
<div class="role-badge role-owner">🍽 Restaurant Owner</div>

<div class="phones-grid">

  <!-- 7. Register Restaurant - Step 1 Basic Info -->
  <div class="phone-wrap">
    <div class="phone">
      <div class="notch-bar"><div class="notch"></div></div>
      <div class="reg-hero">
        <div class="reg-hero-icon">🍽</div>
        <div>
          <div style="color:white;font-size:13px;font-weight:700">Register Restaurant</div>
          <div style="color:rgba(255,255,255,0.75);font-size:10px">Step 1 of 3 — Basic info</div>
        </div>
      </div>
      <div class="step-indicator">
        <div class="step-dot current">1</div>
        <div class="step-line"></div>
        <div class="step-dot todo">2</div>
        <div class="step-line"></div>
        <div class="step-dot todo">3</div>
      </div>
      <div class="scroll-body" style="padding:12px">
        <div class="img-upload">
          <div style="font-size:24px">📷</div>
          <div style="font-size:10px;color:var(--text-muted)">Upload restaurant photo</div>
        </div>
        <div class="field-label">Restaurant name *</div>
        <div class="field">Krishnarpan Kitchen</div>
        <div class="field-label">Cuisine type *</div>
        <div class="field">🇳🇵 Nepali, Chinese</div>
        <div class="field-label">Description</div>
        <div class="field" style="min-height:52px">Authentic Nepali home food...</div>
        <div class="field-label">Phone number *</div>
        <div class="field">+977 98XXXXXXXX</div>
        <div class="btn-green">Next: Location →</div>
      </div>
    </div>
    <div class="phone-name">Register Restaurant 1/3</div>
  </div>

  <!-- 8. Register Restaurant - Step 2 Location -->
  <div class="phone-wrap">
    <div class="phone">
      <div class="notch-bar"><div class="notch"></div></div>
      <div class="reg-hero">
        <div class="reg-hero-icon">📍</div>
        <div>
          <div style="color:white;font-size:13px;font-weight:700">Restaurant Location</div>
          <div style="color:rgba(255,255,255,0.75);font-size:10px">Step 2 of 3 — Location &amp; hours</div>
        </div>
      </div>
      <div class="step-indicator">
        <div class="step-dot done">✓</div>
        <div class="step-line done"></div>
        <div class="step-dot current">2</div>
        <div class="step-line"></div>
        <div class="step-dot todo">3</div>
      </div>
      <div class="scroll-body" style="padding:12px">
        <div style="height:90px;background:#E5EAF0;border-radius:10px;position:relative;overflow:hidden;margin-bottom:10px;border:0.5px solid var(--border)">
          <div style="position:absolute;height:2px;background:rgba(0,0,0,0.1);width:100%;top:40%"></div>
          <div style="position:absolute;height:2px;background:rgba(0,0,0,0.1);width:100%;top:65%"></div>
          <div style="position:absolute;width:2px;background:rgba(0,0,0,0.1);height:100%;left:35%"></div>
          <div style="position:absolute;width:2px;background:rgba(0,0,0,0.1);height:100%;left:65%"></div>
          <div style="position:absolute;top:50%;left:50%;transform:translate(-50%,-100%);font-size:26px;filter:drop-shadow(0 2px 4px rgba(0,0,0,0.3))">📍</div>
          <div style="position:absolute;bottom:6px;left:50%;transform:translateX(-50%);background:white;border:0.5px solid var(--border);border-radius:6px;padding:3px 8px;font-size:9px;white-space:nowrap">Tap to reposition pin</div>
        </div>
        <div class="field-label">Full address *</div>
        <div class="field">Baneshwor, Kathmandu 44600</div>
        <div class="field-label">Delivery radius (km)</div>
        <div class="field">3 km</div>
        <div class="field-label">Opening hours</div>
        <div style="display:flex;gap:6px;margin-bottom:10px">
          <div class="field" style="margin-bottom:0;flex:1">10:00 AM</div>
          <div style="display:flex;align-items:center;font-size:10px;color:var(--text-muted)">to</div>
          <div class="field" style="margin-bottom:0;flex:1">10:00 PM</div>
        </div>
        <div class="field-label">Min. order amount (रू)</div>
        <div class="field">200</div>
        <div class="btn-green">Next: Delivery fees →</div>
      </div>
    </div>
    <div class="phone-name">Register Restaurant 2/3</div>
  </div>

  <!-- 9. Register Restaurant - Step 3 Delivery -->
  <div class="phone-wrap">
    <div class="phone">
      <div class="notch-bar"><div class="notch"></div></div>
      <div class="reg-hero">
        <div class="reg-hero-icon">🛵</div>
        <div>
          <div style="color:white;font-size:13px;font-weight:700">Delivery Setup</div>
          <div style="color:rgba(255,255,255,0.75);font-size:10px">Step 3 of 3 — Final details</div>
        </div>
      </div>
      <div class="step-indicator">
        <div class="step-dot done">✓</div>
        <div class="step-line done"></div>
        <div class="step-dot done">✓</div>
        <div class="step-line done"></div>
        <div class="step-dot current">3</div>
      </div>
      <div class="scroll-body" style="padding:12px">
        <div class="field-label">Delivery fee (रू)</div>
        <div class="field">40</div>
        <div class="field-label">Average preparation time</div>
        <div class="field">20 minutes</div>
        <div class="field-label">Payment methods accepted</div>
        <div style="display:flex;flex-direction:column;gap:7px;margin-bottom:12px">
          <div style="display:flex;align-items:center;gap:8px;padding:8px;border:0.5px solid var(--green);border-radius:8px;background:var(--green-light)">
            <span style="font-size:13px">💜</span><span style="font-size:11px;font-weight:600;color:var(--green)">Khalti</span>
            <div class="toggle-wrap" style="margin-left:auto"><div class="toggle-track on"><div class="toggle-thumb on"></div></div></div>
          </div>
          <div style="display:flex;align-items:center;gap:8px;padding:8px;border:0.5px solid var(--green);border-radius:8px;background:var(--green-light)">
            <span style="font-size:13px">🟢</span><span style="font-size:11px;font-weight:600;color:var(--green)">eSewa</span>
            <div class="toggle-wrap" style="margin-left:auto"><div class="toggle-track on"><div class="toggle-thumb on"></div></div></div>
          </div>
          <div style="display:flex;align-items:center;gap:8px;padding:8px;border:0.5px solid var(--border);border-radius:8px">
            <span style="font-size:13px">💵</span><span style="font-size:11px;color:var(--text-primary)">Cash on delivery</span>
            <div class="toggle-wrap" style="margin-left:auto"><div class="toggle-track on"><div class="toggle-thumb on"></div></div></div>
          </div>
        </div>
        <div class="field-label">Bank account (for payouts)</div>
        <div class="field">AC: XXXXXXXXXXXXXXXXX</div>
        <div class="btn-green">Submit for review ✓</div>
        <div style="font-size:9px;color:var(--text-muted);text-align:center;margin-top:6px">Our team reviews your listing within 24 hours</div>
      </div>
    </div>
    <div class="phone-name">Register Restaurant 3/3</div>
  </div>

  <!-- 10. Approval Pending -->
  <div class="phone-wrap">
    <div class="phone">
      <div class="notch-bar"><div class="notch"></div></div>
      <div style="flex:1;display:flex;flex-direction:column;align-items:center;justify-content:center;padding:24px;text-align:center;">
        <div style="font-size:56px;margin-bottom:12px">⏳</div>
        <div style="font-size:15px;font-weight:700;color:var(--text-primary);margin-bottom:8px">Under review</div>
        <div style="font-size:11px;color:var(--text-secondary);line-height:1.6;margin-bottom:20px">Your restaurant has been submitted. Our team will review and approve your listing within 24 hours. You'll get a notification once approved.</div>
        <div style="background:var(--orange-light);border:0.5px solid var(--orange-mid);border-radius:10px;padding:12px;width:100%;text-align:left;margin-bottom:16px">
          <div style="font-size:10px;font-weight:700;color:var(--orange);margin-bottom:6px">While you wait…</div>
          <div style="font-size:10px;color:var(--text-secondary);line-height:1.7">
            ✓ Prepare your menu photos<br>
            ✓ Set up your first menu items<br>
            ✓ Check your bank details
          </div>
        </div>
        <div class="btn-primary">Go to dashboard</div>
      </div>
    </div>
    <div class="phone-name">Approval Pending</div>
  </div>

</div><!-- /phones-grid -->


<!-- ═══════════════════════════════════
     CUSTOMER SCREENS
═══════════════════════════════════ -->
<div class="section-label">Customer Flow</div>
<div class="role-badge role-customer">🧑 Customer</div>

<div class="phones-grid">

  <!-- 11. Home -->
  <div class="phone-wrap">
    <div class="phone">
      <div class="notch-bar"><div class="notch"></div></div>
      <div style="display:flex;justify-content:space-between;align-items:flex-start;padding:10px 12px 6px;background:var(--surface-2)">
        <div>
          <div style="font-size:9px;color:var(--text-muted);display:flex;align-items:center;gap:2px">📍 Deliver to</div>
          <div style="font-size:13px;font-weight:700;color:var(--text-primary)">New Baneshwor ▾</div>
        </div>
        <div style="width:30px;height:30px;border-radius:9px;background:var(--surface-1);border:0.5px solid var(--border);display:flex;align-items:center;justify-content:center;font-size:16px;position:relative">
          🔔
          <div style="position:absolute;top:4px;right:4px;width:7px;height:7px;border-radius:50%;background:var(--orange);border:1.5px solid white"></div>
        </div>
      </div>
      <div style="margin:0 12px 8px;background:var(--surface-1);border:0.5px solid var(--border);border-radius:10px;padding:8px 10px;display:flex;align-items:center;gap:6px">
        <span style="font-size:14px">🔍</span><span style="font-size:11px;color:var(--text-muted)">Search restaurants or dishes...</span>
      </div>
      <div class="scroll-body">
        <div style="padding:0 12px 10px">
          <div class="banner">
            <div class="banner-emoji">🍔</div>
            <div style="font-size:8px;color:rgba(255,255,255,0.85);background:rgba(255,255,255,0.2);border-radius:4px;padding:2px 6px;width:fit-content;margin-bottom:4px;font-weight:600">🔥 Limited offer</div>
            <div style="font-size:14px;font-weight:700;color:white">50% off your first order</div>
          </div>
        </div>
        <div style="display:flex;justify-content:space-between;align-items:center;padding:0 12px;margin-bottom:8px">
          <div style="font-size:12px;font-weight:700;color:var(--text-primary)">Categories</div>
        </div>
        <div style="display:flex;gap:8px;padding:0 12px;margin-bottom:12px;overflow-x:auto">
          <div style="display:flex;flex-direction:column;align-items:center;gap:4px;flex-shrink:0">
            <div style="width:38px;height:38px;border-radius:10px;background:var(--orange-light);border:1.5px solid var(--orange);display:flex;align-items:center;justify-content:center;font-size:20px">🍕</div>
            <div style="font-size:9px;color:var(--orange);font-weight:600">All</div>
          </div>
          <div style="display:flex;flex-direction:column;align-items:center;gap:4px;flex-shrink:0">
            <div style="width:38px;height:38px;border-radius:10px;background:var(--surface-1);display:flex;align-items:center;justify-content:center;font-size:20px">🍜</div>
            <div style="font-size:9px;color:var(--text-muted)">Nepali</div>
          </div>
          <div style="display:flex;flex-direction:column;align-items:center;gap:4px;flex-shrink:0">
            <div style="width:38px;height:38px;border-radius:10px;background:var(--surface-1);display:flex;align-items:center;justify-content:center;font-size:20px">🍔</div>
            <div style="font-size:9px;color:var(--text-muted)">Burgers</div>
          </div>
          <div style="display:flex;flex-direction:column;align-items:center;gap:4px;flex-shrink:0">
            <div style="width:38px;height:38px;border-radius:10px;background:var(--surface-1);display:flex;align-items:center;justify-content:center;font-size:20px">🥟</div>
            <div style="font-size:9px;color:var(--text-muted)">Momo</div>
          </div>
          <div style="display:flex;flex-direction:column;align-items:center;gap:4px;flex-shrink:0">
            <div style="width:38px;height:38px;border-radius:10px;background:var(--surface-1);display:flex;align-items:center;justify-content:center;font-size:20px">🥗</div>
            <div style="font-size:9px;color:var(--text-muted)">Healthy</div>
          </div>
        </div>
        <div style="display:flex;justify-content:space-between;align-items:center;padding:0 12px;margin-bottom:8px">
          <div style="font-size:12px;font-weight:700;color:var(--text-primary)">Nearby restaurants</div>
          <div style="font-size:10px;color:var(--orange);font-weight:600">See all</div>
        </div>
        <div style="padding:0 12px;display:flex;flex-direction:column;gap:8px;padding-bottom:10px">
          <div class="rest-card">
            <div class="rest-img" style="background:#FFF7ED">🍛<div class="rest-badge">20% OFF</div></div>
            <div class="rest-info">
              <div class="rest-name">Krishnarpan Kitchen</div>
              <div class="meta-row">
                <div class="meta-item"><span class="star">★</span> 4.8</div>
                <div class="meta-item">⏱ 25–35 min</div>
                <div class="meta-item">🛵 रू 40</div>
              </div>
            </div>
          </div>
          <div class="rest-card">
            <div class="rest-img" style="background:#F0F9FF">🍔</div>
            <div class="rest-info">
              <div class="rest-name">Burger Station</div>
              <div class="meta-row">
                <div class="meta-item"><span class="star">★</span> 4.5</div>
                <div class="meta-item">⏱ 20–30 min</div>
                <div class="meta-item">🛵 रू 60</div>
              </div>
            </div>
          </div>
        </div>
      </div>
      <div class="bottom-nav">
        <div class="nav-item active-o"><div class="nav-icon">🏠</div>Home</div>
        <div class="nav-item"><div class="nav-icon">🔍</div>Explore</div>
        <div class="nav-item"><div class="nav-icon">📦</div>Orders</div>
        <div class="nav-item"><div class="nav-icon">👤</div>Profile</div>
      </div>
    </div>
    <div class="phone-name">Customer Home</div>
  </div>

  <!-- 12. Restaurant Detail -->
  <div class="phone-wrap">
    <div class="phone">
      <div class="notch-bar"><div class="notch"></div></div>
      <div style="height:90px;background:#FFF7ED;display:flex;align-items:center;justify-content:center;font-size:48px;position:relative;flex-shrink:0">
        🍛
        <div style="position:absolute;top:8px;left:8px;width:26px;height:26px;border-radius:8px;background:white;display:flex;align-items:center;justify-content:center;font-size:14px;border:0.5px solid var(--border)">←</div>
        <div style="position:absolute;top:8px;right:8px;width:26px;height:26px;border-radius:8px;background:white;display:flex;align-items:center;justify-content:center;font-size:14px;border:0.5px solid var(--border)">♡</div>
      </div>
      <div style="padding:10px 12px;border-bottom:0.5px solid var(--border);flex-shrink:0">
        <div class="tag tag-green" style="margin-bottom:5px"><div style="width:5px;height:5px;border-radius:50%;background:var(--green)"></div> Open now</div>
        <div style="font-size:13px;font-weight:700;color:var(--text-primary);margin-bottom:3px">Krishnarpan Kitchen</div>
        <div style="font-size:10px;color:var(--text-muted);margin-bottom:5px">Nepali · Traditional · Veg friendly</div>
        <div class="meta-row">
          <div class="meta-item"><span class="star">★</span> 4.8 (240)</div>
          <div class="meta-item">⏱ 25–35 min</div>
          <div class="meta-item">Min रू 200</div>
        </div>
      </div>
      <div class="menu-tabs">
        <div class="m-tab active">Dal Bhat</div>
        <div class="m-tab">Snacks</div>
        <div class="m-tab">Drinks</div>
        <div class="m-tab">Desserts</div>
      </div>
      <div class="scroll-body">
        <div class="menu-item">
          <div class="menu-img">🍱</div>
          <div style="flex:1">
            <div class="menu-name">Dal Bhat Set</div>
            <div class="menu-desc">Rice, lentil soup, seasonal veggies, pickle</div>
            <div class="menu-price">रू 220</div>
          </div>
          <div class="add-btn">+</div>
        </div>
        <div class="menu-item">
          <div class="menu-img">🥟</div>
          <div style="flex:1">
            <div class="menu-name">Chicken Momo (8 pcs)</div>
            <div class="menu-desc">Steamed, served with achar</div>
            <div class="menu-price">रू 180</div>
          </div>
          <div class="add-btn">+</div>
        </div>
        <div class="menu-item">
          <div class="menu-img">🍜</div>
          <div style="flex:1">
            <div class="menu-name">Thukpa</div>
            <div class="menu-desc">Noodle soup with vegetables</div>
            <div class="menu-price">रू 150</div>
          </div>
          <div class="add-btn">+</div>
        </div>
      </div>
      <div style="padding:8px 12px;border-top:0.5px solid var(--border);flex-shrink:0">
        <div class="btn-primary">View cart (2 items · रू 400)</div>
      </div>
    </div>
    <div class="phone-name">Restaurant Detail</div>
  </div>

  <!-- 13. Cart -->
  <div class="phone-wrap">
    <div class="phone">
      <div class="notch-bar"><div class="notch"></div></div>
      <div class="scr-hdr"><span class="back">←</span><span class="scr-hdr-title">Your cart</span><span class="ml-auto" style="font-size:9px;color:var(--text-muted)">Krishnarpan</span></div>
      <div class="scroll-body">
        <div class="cart-item">
          <div class="cart-img">🍱</div>
          <div><div style="font-size:11px;font-weight:600;color:var(--text-primary)">Dal Bhat Set</div><div style="font-size:11px;color:var(--orange)">रू 220</div></div>
          <div class="qty-ctrl"><div class="qty-btn">−</div><div class="qty-val">2</div><div class="qty-btn">+</div></div>
        </div>
        <div class="cart-item">
          <div class="cart-img">🥟</div>
          <div><div style="font-size:11px;font-weight:600;color:var(--text-primary)">Chicken Momo</div><div style="font-size:11px;color:var(--orange)">रू 180</div></div>
          <div class="qty-ctrl"><div class="qty-btn">−</div><div class="qty-val">1</div><div class="qty-btn">+</div></div>
        </div>
        <div style="display:flex;gap:6px;padding:9px 12px;border-bottom:0.5px solid var(--border)">
          <div style="flex:1;background:var(--surface-1);border:0.5px solid var(--border);border-radius:8px;padding:8px 10px;font-size:10px;color:var(--text-muted)">Enter promo code</div>
          <div style="background:var(--orange);color:white;border-radius:8px;padding:8px 12px;font-size:10px;font-weight:600">Apply</div>
        </div>
        <div class="pad">
          <div style="font-size:10px;font-weight:700;color:var(--text-secondary);text-transform:uppercase;letter-spacing:0.5px;margin-bottom:8px">Bill Summary</div>
          <div style="display:flex;justify-content:space-between;margin-bottom:5px"><span style="font-size:10px;color:var(--text-secondary)">Subtotal</span><span style="font-size:10px;color:var(--text-primary)">रू 620</span></div>
          <div style="display:flex;justify-content:space-between;margin-bottom:5px"><span style="font-size:10px;color:var(--text-secondary)">Delivery fee</span><span style="font-size:10px;color:var(--text-primary)">रू 40</span></div>
          <div style="display:flex;justify-content:space-between;margin-bottom:6px"><span style="font-size:10px;color:var(--text-secondary)">Discount (FIRST50)</span><span style="font-size:10px;color:var(--green)">− रू 60</span></div>
          <div style="height:0.5px;background:var(--border);margin-bottom:6px"></div>
          <div style="display:flex;justify-content:space-between"><span style="font-size:12px;font-weight:700;color:var(--text-primary)">Total</span><span style="font-size:12px;font-weight:700;color:var(--orange)">रू 600</span></div>
        </div>
        <div style="padding:0 12px 12px"><div class="btn-primary">Proceed to checkout</div></div>
      </div>
    </div>
    <div class="phone-name">Cart</div>
  </div>

  <!-- 14. Checkout -->
  <div class="phone-wrap">
    <div class="phone">
      <div class="notch-bar"><div class="notch"></div></div>
      <div class="scr-hdr"><span class="back">←</span><span class="scr-hdr-title">Checkout</span></div>
      <div class="scroll-body" style="padding:10px 12px">
        <div style="font-size:10px;font-weight:700;color:var(--text-secondary);text-transform:uppercase;letter-spacing:0.5px;margin-bottom:6px">Delivery address</div>
        <div style="height:56px;background:#E5EAF0;border-radius:10px;margin-bottom:6px;display:flex;align-items:center;justify-content:center;font-size:10px;color:var(--blue);font-weight:600;border:0.5px solid var(--border)">📍 Tap to change on map</div>
        <div style="background:var(--surface-1);border:0.5px solid var(--border);border-radius:10px;padding:8px;margin-bottom:14px">
          <div style="font-size:9px;color:var(--orange);font-weight:700;margin-bottom:3px">📍 Home</div>
          <div style="font-size:10px;color:var(--text-primary);line-height:1.5">New Baneshwor, Kathmandu 44600, near Radisson Hotel</div>
        </div>
        <div style="font-size:10px;font-weight:700;color:var(--text-secondary);text-transform:uppercase;letter-spacing:0.5px;margin-bottom:6px">Payment method</div>
        <div class="pay-option active">
          <div class="pay-icon" style="background:#EDE9FE">💜</div>
          <div><div style="font-size:11px;font-weight:600;color:#6D28D9">Khalti</div><div style="font-size:9px;color:var(--text-muted)">Digital wallet</div></div>
          <div class="radio active"></div>
        </div>
        <div class="pay-option">
          <div class="pay-icon" style="background:#DCFCE7">🟢</div>
          <div><div style="font-size:11px;font-weight:600">eSewa</div><div style="font-size:9px;color:var(--text-muted)">Digital wallet</div></div>
          <div class="radio"></div>
        </div>
        <div class="pay-option">
          <div class="pay-icon">💵</div>
          <div><div style="font-size:11px;font-weight:600">Cash on delivery</div><div style="font-size:9px;color:var(--text-muted)">Pay when received</div></div>
          <div class="radio"></div>
        </div>
        <div style="font-size:10px;font-weight:700;color:var(--text-secondary);text-transform:uppercase;letter-spacing:0.5px;margin:10px 0 6px">Special instructions</div>
        <div style="background:var(--surface-1);border:0.5px solid var(--border);border-radius:8px;padding:8px;font-size:10px;color:var(--text-muted);margin-bottom:12px">No extra spice please...</div>
        <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:10px"><span style="font-size:12px;font-weight:700;color:var(--text-primary)">Total</span><span style="font-size:14px;font-weight:700;color:var(--orange)">रू 600</span></div>
        <div class="btn-primary">Place order 🎉</div>
      </div>
    </div>
    <div class="phone-name">Checkout</div>
  </div>

  <!-- 15. Map Address Picker -->
  <div class="phone-wrap">
    <div class="phone">
      <div class="notch-bar"><div class="notch"></div></div>
      <div class="scr-hdr"><span class="back">←</span><span class="scr-hdr-title">Pick delivery location</span></div>
      <div class="map-full">
        <div style="position:absolute;height:2px;background:rgba(255,255,255,0.8);width:100%;top:30%"></div>
        <div style="position:absolute;height:2px;background:rgba(255,255,255,0.8);width:100%;top:55%"></div>
        <div style="position:absolute;height:2px;background:rgba(255,255,255,0.8);width:100%;top:75%"></div>
        <div style="position:absolute;width:2px;background:rgba(255,255,255,0.8);height:100%;left:25%"></div>
        <div style="position:absolute;width:2px;background:rgba(255,255,255,0.8);height:100%;left:55%"></div>
        <div style="position:absolute;width:2px;background:rgba(255,255,255,0.8);height:100%;left:80%"></div>
        <div style="position:absolute;width:50px;height:50px;border-radius:50%;background:rgba(249,115,22,0.15);top:50%;left:50%;transform:translate(-50%,-50%)"></div>
        <div style="position:absolute;width:32px;height:32px;border-radius:50%;background:rgba(249,115,22,0.25);top:50%;left:50%;transform:translate(-50%,-50%)"></div>
        <div class="map-center-pin">📍</div>
        <div style="position:absolute;top:10px;left:50%;transform:translateX(-50%);background:white;border-radius:8px;padding:5px 10px;font-size:9px;color:var(--text-secondary);box-shadow:0 2px 8px rgba(0,0,0,0.15);white-space:nowrap">Move map to adjust pin</div>
        <div class="map-confirm-bar">
          <div style="font-size:10px;font-weight:600;color:var(--text-primary);margin-bottom:2px">📍 New Baneshwor, Kathmandu</div>
          <div style="font-size:9px;color:var(--text-muted);margin-bottom:8px">Near Radisson Hotel · 44600</div>
          <div class="btn-primary">Confirm location</div>
        </div>
      </div>
    </div>
    <div class="phone-name">Map Address Picker</div>
  </div>

  <!-- 16. Order History -->
  <div class="phone-wrap">
    <div class="phone">
      <div class="notch-bar"><div class="notch"></div></div>
      <div class="scr-hdr"><span class="scr-hdr-title">My orders</span></div>
      <div style="display:flex;border-bottom:0.5px solid var(--border);flex-shrink:0">
        <div style="flex:1;text-align:center;padding:8px 0;font-size:10px;font-weight:700;color:var(--orange);border-bottom:2px solid var(--orange)">Active</div>
        <div style="flex:1;text-align:center;padding:8px 0;font-size:10px;color:var(--text-muted)">Past</div>
      </div>
      <div class="scroll-body" style="padding:10px 12px">
        <div class="order-card" style="border-color:var(--orange-mid)">
          <div class="order-hdr" style="background:var(--orange-light)">
            <span class="order-rest">Krishnarpan Kitchen</span>
            <span class="tag tag-orange">Preparing</span>
          </div>
          <div class="order-body">
            <div style="font-size:10px;color:var(--text-secondary);margin-bottom:5px">Dal Bhat Set × 2, Chicken Momo × 1</div>
            <div style="display:flex;justify-content:space-between;align-items:center">
              <span style="font-size:11px;font-weight:700;color:var(--text-primary)">रू 600</span>
              <div style="background:var(--orange);color:white;font-size:9px;padding:4px 9px;border-radius:6px;font-weight:600">Track order</div>
            </div>
          </div>
        </div>
        <div style="font-size:10px;font-weight:700;color:var(--text-secondary);margin:8px 0 6px">Past orders</div>
        <div class="order-card">
          <div class="order-hdr">
            <span class="order-rest">Burger Station</span>
            <span class="tag tag-green">Delivered</span>
          </div>
          <div class="order-body">
            <div style="font-size:10px;color:var(--text-secondary);margin-bottom:5px">Chicken Burger × 1, Fries × 1</div>
            <div style="display:flex;justify-content:space-between;align-items:center">
              <span style="font-size:11px;font-weight:700;color:var(--text-primary)">रू 340</span>
              <div style="display:flex;align-items:center;gap:6px"><span style="font-size:9px;color:var(--text-muted)">2 days ago</span><div style="font-size:9px;color:var(--orange);border:0.5px solid var(--orange);border-radius:6px;padding:3px 7px;font-weight:600">Reorder</div></div>
            </div>
          </div>
        </div>
      </div>
      <div class="bottom-nav">
        <div class="nav-item"><div class="nav-icon">🏠</div>Home</div>
        <div class="nav-item"><div class="nav-icon">🔍</div>Explore</div>
        <div class="nav-item active-o"><div class="nav-icon">📦</div>Orders</div>
        <div class="nav-item"><div class="nav-icon">👤</div>Profile</div>
      </div>
    </div>
    <div class="phone-name">Order History</div>
  </div>

  <!-- 17. Explore / Search -->
  <div class="phone-wrap">
    <div class="phone">
      <div class="notch-bar"><div class="notch"></div></div>
      <div class="scr-hdr"><span class="scr-hdr-title">Explore</span></div>
      <div style="display:flex;align-items:center;gap:6px;margin:8px 12px;background:var(--surface-1);border:1px solid var(--orange);border-radius:10px;padding:8px 10px;flex-shrink:0">
        <span style="font-size:14px">🔍</span><span style="font-size:11px;color:var(--text-primary);flex:1">momo</span><span style="font-size:14px;color:var(--text-muted)">✕</span>
      </div>
      <div style="display:flex;gap:6px;padding:0 12px;margin-bottom:8px;overflow-x:auto;flex-shrink:0">
        <div style="border:0.5px solid var(--orange);border-radius:20px;padding:4px 10px;font-size:9px;color:var(--orange);background:var(--orange-light);font-weight:600;white-space:nowrap">All</div>
        <div style="border:0.5px solid var(--border);border-radius:20px;padding:4px 10px;font-size:9px;color:var(--text-secondary);white-space:nowrap">🌿 Veg</div>
        <div style="border:0.5px solid var(--border);border-radius:20px;padding:4px 10px;font-size:9px;color:var(--text-secondary);white-space:nowrap">⚡ Fast</div>
        <div style="border:0.5px solid var(--border);border-radius:20px;padding:4px 10px;font-size:9px;color:var(--text-secondary);white-space:nowrap">⭐ Top rated</div>
      </div>
      <div class="scroll-body">
        <div style="padding:4px 12px 6px;font-size:10px;color:var(--text-muted)">12 results for "momo"</div>
        <div class="menu-item"><div class="menu-img">🥟</div><div style="flex:1"><div class="menu-name">Chicken Momo (8 pcs)</div><div class="menu-desc">Krishnarpan · <span class="star">★</span> 4.8</div><div class="menu-price">रू 180</div></div><div class="add-btn">+</div></div>
        <div class="menu-item"><div class="menu-img">🥟</div><div style="flex:1"><div class="menu-name">Steam Momo (10 pcs)</div><div class="menu-desc">Momo House · <span class="star">★</span> 4.6</div><div class="menu-price">रू 160</div></div><div class="add-btn">+</div></div>
        <div class="menu-item"><div class="menu-img">🍜</div><div style="flex:1"><div class="menu-name">C-Momo</div><div class="menu-desc">Roadside Bites · <span class="star">★</span> 4.3</div><div class="menu-price">रू 140</div></div><div class="add-btn">+</div></div>
        <div class="menu-item"><div class="menu-img">🥟</div><div style="flex:1"><div class="menu-name">Jhol Momo</div><div class="menu-desc">Thakali Kitchen · <span class="star">★</span> 4.7</div><div class="menu-price">रू 200</div></div><div class="add-btn">+</div></div>
      </div>
      <div class="bottom-nav">
        <div class="nav-item"><div class="nav-icon">🏠</div>Home</div>
        <div class="nav-item active-o"><div class="nav-icon">🔍</div>Explore</div>
        <div class="nav-item"><div class="nav-icon">📦</div>Orders</div>
        <div class="nav-item"><div class="nav-icon">👤</div>Profile</div>
      </div>
    </div>
    <div class="phone-name">Explore / Search</div>
  </div>

  <!-- 18. Profile -->
  <div class="phone-wrap">
    <div class="phone">
      <div class="notch-bar"><div class="notch"></div></div>
      <div class="scroll-body">
        <div class="prof-hero">
          <div class="prof-av">👤</div>
          <div>
            <div style="font-size:13px;font-weight:700;color:var(--text-primary)">Sudan Bhusal</div>
            <div style="font-size:10px;color:var(--text-muted)">bhusalsudan79@gmail.com</div>
            <div class="tag tag-orange" style="margin-top:4px">Customer</div>
          </div>
        </div>
        <div style="padding:6px 0">
          <div style="padding:5px 12px;font-size:9px;font-weight:700;color:var(--text-muted);text-transform:uppercase;letter-spacing:0.5px">Account</div>
          <div class="menu-row"><div class="menu-row-icon">📍</div><div style="font-size:11px;color:var(--text-primary)">Saved addresses</div><div class="ml-auto" style="font-size:14px;color:var(--text-muted)">›</div></div>
          <div class="menu-row"><div class="menu-row-icon">💳</div><div style="font-size:11px;color:var(--text-primary)">Payment methods</div><div class="ml-auto" style="font-size:14px;color:var(--text-muted)">›</div></div>
          <div class="menu-row"><div class="menu-row-icon">🔔</div><div style="font-size:11px;color:var(--text-primary)">Notifications</div><div class="ml-auto" style="font-size:14px;color:var(--text-muted)">›</div></div>
          <div class="menu-row"><div class="menu-row-icon">🌐</div><div style="font-size:11px;color:var(--text-primary)">Language</div><div class="ml-auto" style="font-size:10px;color:var(--text-muted)">English ›</div></div>
        </div>
        <div class="divider"></div>
        <div style="padding:6px 0">
          <div style="padding:5px 12px;font-size:9px;font-weight:700;color:var(--text-muted);text-transform:uppercase;letter-spacing:0.5px">Support</div>
          <div class="menu-row"><div class="menu-row-icon">❓</div><div style="font-size:11px;color:var(--text-primary)">Help &amp; FAQ</div><div class="ml-auto" style="font-size:14px;color:var(--text-muted)">›</div></div>
          <div class="menu-row"><div class="menu-row-icon">⭐</div><div style="font-size:11px;color:var(--text-primary)">Rate the app</div><div class="ml-auto" style="font-size:14px;color:var(--text-muted)">›</div></div>
          <div class="menu-row"><div class="menu-row-icon" style="background:#FEF2F2">🚪</div><div style="font-size:11px;color:var(--red);font-weight:600">Sign out</div></div>
        </div>
      </div>
      <div class="bottom-nav">
        <div class="nav-item"><div class="nav-icon">🏠</div>Home</div>
        <div class="nav-item"><div class="nav-icon">🔍</div>Explore</div>
        <div class="nav-item"><div class="nav-icon">📦</div>Orders</div>
        <div class="nav-item active-o"><div class="nav-icon">👤</div>Profile</div>
      </div>
    </div>
    <div class="phone-name">Profile</div>
  </div>

  <!-- 19. Saved Addresses -->
  <div class="phone-wrap">
    <div class="phone">
      <div class="notch-bar"><div class="notch"></div></div>
      <div class="scr-hdr"><span class="back">←</span><span class="scr-hdr-title">Saved addresses</span><span class="ml-auto" style="font-size:11px;color:var(--orange);font-weight:600">+ Add</span></div>
      <div class="scroll-body" style="padding:10px 12px">
        <div class="addr-card" style="border-color:var(--orange-mid);background:var(--orange-light)">
          <div class="addr-icon">🏠</div>
          <div style="flex:1">
            <div style="font-size:10px;font-weight:700;color:var(--orange);margin-bottom:2px">Home · Default</div>
            <div style="font-size:10px;color:var(--text-primary);line-height:1.4">New Baneshwor, Kathmandu 44600, near Radisson Hotel</div>
          </div>
          <div style="font-size:12px;color:var(--text-muted);align-self:flex-start">✏️</div>
        </div>
        <div class="addr-card">
          <div class="addr-icon">🏢</div>
          <div style="flex:1">
            <div style="font-size:10px;font-weight:700;color:var(--text-secondary);margin-bottom:2px">Work</div>
            <div style="font-size:10px;color:var(--text-primary);line-height:1.4">Tinkune, Kathmandu 44600, near airport road</div>
          </div>
          <div style="font-size:12px;color:var(--text-muted);align-self:flex-start">✏️</div>
        </div>
        <div style="border:1.5px dashed var(--border-strong);border-radius:10px;padding:14px;text-align:center;margin-top:4px">
          <div style="font-size:20px;margin-bottom:5px">➕</div>
          <div style="font-size:11px;color:var(--text-muted)">Add a new address</div>
        </div>
      </div>
    </div>
    <div class="phone-name">Saved Addresses</div>
  </div>

  <!-- 20. Notifications -->
  <div class="phone-wrap">
    <div class="phone">
      <div class="notch-bar"><div class="notch"></div></div>
      <div class="scr-hdr"><span class="back">←</span><span class="scr-hdr-title">Notifications</span><span class="ml-auto" style="font-size:10px;color:var(--orange);font-weight:600">Mark all read</span></div>
      <div class="scroll-body">
        <div style="padding:6px 12px;font-size:9px;font-weight:700;color:var(--text-muted);text-transform:uppercase;letter-spacing:0.5px">Today</div>
        <div class="notif-item" style="background:var(--orange-light)">
          <div class="notif-icon" style="background:var(--orange-light)">🛵</div>
          <div style="flex:1">
            <div style="font-size:11px;font-weight:600;color:var(--text-primary);margin-bottom:2px">Rider is on the way!</div>
            <div style="font-size:10px;color:var(--text-secondary)">Roshan picked up your order from Krishnarpan Kitchen</div>
            <div style="font-size:9px;color:var(--text-muted);margin-top:2px">2 min ago</div>
          </div>
          <div class="notif-dot"></div>
        </div>
        <div class="notif-item" style="background:var(--orange-light)">
          <div class="notif-icon" style="background:var(--green-light)">✅</div>
          <div style="flex:1">
            <div style="font-size:11px;font-weight:600;color:var(--text-primary);margin-bottom:2px">Order confirmed</div>
            <div style="font-size:10px;color:var(--text-secondary)">Krishnarpan Kitchen accepted your order #1042</div>
            <div style="font-size:9px;color:var(--text-muted);margin-top:2px">15 min ago</div>
          </div>
          <div class="notif-dot"></div>
        </div>
        <div style="padding:6px 12px;font-size:9px;font-weight:700;color:var(--text-muted);text-transform:uppercase;letter-spacing:0.5px">Yesterday</div>
        <div class="notif-item">
          <div class="notif-icon" style="background:#FEF9C3">🎉</div>
          <div style="flex:1">
            <div style="font-size:11px;font-weight:600;color:var(--text-primary);margin-bottom:2px">Use code MOMO20</div>
            <div style="font-size:10px;color:var(--text-secondary)">Get 20% off all momo orders this weekend!</div>
            <div style="font-size:9px;color:var(--text-muted);margin-top:2px">1 day ago</div>
          </div>
        </div>
        <div class="notif-item">
          <div class="notif-icon" style="background:var(--green-light)">⭐</div>
          <div style="flex:1">
            <div style="font-size:11px;font-weight:600;color:var(--text-primary);margin-bottom:2px">Order delivered!</div>
            <div style="font-size:10px;color:var(--text-secondary)">How was Burger Station? Leave a review</div>
            <div style="font-size:9px;color:var(--text-muted);margin-top:2px">1 day ago</div>
          </div>
        </div>
      </div>
    </div>
    <div class="phone-name">Notifications</div>
  </div>

  <!-- 21. Rate & Review -->
  <div class="phone-wrap">
    <div class="phone">
      <div class="notch-bar"><div class="notch"></div></div>
      <div class="scr-hdr"><span class="back">←</span><span class="scr-hdr-title">Rate your order</span></div>
      <div class="scroll-body" style="padding:14px 12px;text-align:center">
        <div style="font-size:32px;margin-bottom:8px">🍛</div>
        <div style="font-size:14px;font-weight:700;color:var(--text-primary);margin-bottom:4px">Krishnarpan Kitchen</div>
        <div style="font-size:10px;color:var(--text-muted);margin-bottom:16px">Order #1042 · Dal Bhat Set, Momo</div>
        <div style="font-size:11px;font-weight:600;color:var(--text-secondary);margin-bottom:8px">How was the food?</div>
        <div style="font-size:34px;letter-spacing:6px;margin-bottom:16px;cursor:pointer">★★★★☆</div>
        <div style="font-size:11px;font-weight:600;color:var(--text-secondary);margin-bottom:8px;text-align:left">How was the delivery?</div>
        <div style="font-size:28px;letter-spacing:4px;margin-bottom:16px;text-align:left;cursor:pointer">★★★★★</div>
        <div style="font-size:11px;font-weight:600;color:var(--text-secondary);margin-bottom:6px;text-align:left">Write a review (optional)</div>
        <div style="background:var(--surface-1);border:0.5px solid var(--border);border-radius:8px;padding:10px;font-size:10px;color:var(--text-muted);text-align:left;margin-bottom:12px;min-height:56px">Amazing dal bhat, authentic home taste...</div>
        <div style="display:flex;gap:6px;margin-bottom:14px;flex-wrap:wrap">
          <div style="border:0.5px solid var(--orange);border-radius:20px;padding:4px 10px;font-size:9px;color:var(--orange);background:var(--orange-light)">😋 Delicious</div>
          <div style="border:0.5px solid var(--border);border-radius:20px;padding:4px 10px;font-size:9px;color:var(--text-secondary)">⚡ Fast delivery</div>
          <div style="border:0.5px solid var(--border);border-radius:20px;padding:4px 10px;font-size:9px;color:var(--text-secondary)">📦 Good packing</div>
        </div>
        <div class="btn-primary">Submit review</div>
      </div>
    </div>
    <div class="phone-name">Rate &amp; Review</div>
  </div>

</div><!-- /phones-grid -->


<!-- ═══════════════════════════════════
     RESTAURANT OWNER SCREENS
═══════════════════════════════════ -->
<div class="section-label">Restaurant Owner Dashboard</div>
<div class="role-badge role-owner">🍽 Restaurant Owner</div>

<div class="phones-grid">

  <!-- 22. Owner Dashboard -->
  <div class="phone-wrap">
    <div class="phone">
      <div class="notch-bar"><div class="notch"></div></div>
      <div class="owner-top">
        <div style="font-size:9px;color:rgba(255,255,255,0.75);margin-bottom:2px">Restaurant dashboard</div>
        <div style="font-size:15px;font-weight:700;color:white;margin-bottom:8px">Krishnarpan Kitchen</div>
        <div style="display:flex;align-items:center;gap:6px;background:rgba(255,255,255,0.15);border-radius:8px;padding:5px 8px;width:fit-content">
          <div class="toggle-track on"><div class="toggle-thumb on"></div></div>
          <span style="font-size:10px;color:white;font-weight:600">Open for orders</span>
        </div>
      </div>
      <div class="stat-grid">
        <div class="stat-card"><div class="stat-label">Today's orders</div><div class="stat-val">24</div><div class="stat-sub">↑ 3 from yesterday</div></div>
        <div class="stat-card"><div class="stat-label">Today's revenue</div><div class="stat-val">रू 8,400</div><div class="stat-sub">↑ 12% this week</div></div>
        <div class="stat-card"><div class="stat-label">Avg prep time</div><div class="stat-val">18 min</div><div class="stat-sub" style="color:var(--text-muted)">Target: 20 min</div></div>
        <div class="stat-card"><div class="stat-label">Rating</div><div class="stat-val">4.8 ⭐</div><div class="stat-sub">240 reviews</div></div>
      </div>
      <div style="padding:7px 12px 3px;font-size:10px;font-weight:700;color:var(--text-secondary)">Incoming orders</div>
      <div class="scroll-body">
        <div class="new-order-card">
          <div class="new-order-hdr">
            <span style="font-size:10px;font-weight:700;color:var(--green)">🆕 Order #1042</span>
            <span style="font-size:9px;color:var(--text-muted)">Just now</span>
          </div>
          <div style="padding:8px 10px">
            <div style="font-size:10px;color:var(--text-secondary);margin-bottom:6px">Dal Bhat × 2 · Momo × 1 · <strong>रू 620</strong></div>
            <div style="display:flex;gap:6px">
              <div style="flex:1;background:var(--green);color:white;border-radius:7px;padding:6px;font-size:10px;font-weight:700;text-align:center">✓ Accept</div>
              <div style="flex:1;background:var(--surface-1);color:var(--red);border:0.5px solid #FECACA;border-radius:7px;padding:6px;font-size:10px;text-align:center">✗ Reject</div>
            </div>
          </div>
        </div>
        <div class="prep-card">
          <div class="prep-hdr">
            <span style="font-size:10px;font-weight:700;color:var(--orange)">⏳ Order #1041</span>
            <span style="font-size:10px;font-weight:700;color:var(--orange)">08:32 left</span>
          </div>
          <div style="display:flex;justify-content:space-between;align-items:center;padding:8px 10px">
            <div style="font-size:10px;color:var(--text-secondary)">Thukpa × 1 · Sel Roti × 2</div>
            <div style="background:var(--orange);color:white;border-radius:7px;padding:5px 10px;font-size:9px;font-weight:700">Mark ready</div>
          </div>
        </div>
      </div>
      <div class="bottom-nav">
        <div class="nav-item active-g"><div class="nav-icon">📊</div>Dashboard</div>
        <div class="nav-item"><div class="nav-icon">📋</div>Orders</div>
        <div class="nav-item"><div class="nav-icon">🍽</div>Menu</div>
        <div class="nav-item"><div class="nav-icon">💰</div>Earnings</div>
      </div>
    </div>
    <div class="phone-name">Owner Dashboard</div>
  </div>

  <!-- 23. Menu Management -->
  <div class="phone-wrap">
    <div class="phone">
      <div class="notch-bar"><div class="notch"></div></div>
      <div class="scr-hdr"><span class="scr-hdr-title">Menu</span><span class="ml-auto"><div class="btn-green" style="padding:5px 10px;font-size:10px;width:auto;border-radius:7px">+ Add item</div></span></div>
      <div class="scroll-body">
        <div class="menu-cat-hdr">Dal Bhat</div>
        <div class="m-item">
          <div class="m-img">🍱</div>
          <div style="flex:1"><div style="font-size:11px;font-weight:600;color:var(--text-primary)">Dal Bhat Set</div><div style="font-size:10px;color:var(--green)">रू 220</div></div>
          <div class="toggle-wrap"><div class="toggle-track on"><div class="toggle-thumb on"></div></div><span style="font-size:13px;color:var(--text-muted);margin-left:4px">✏️</span></div>
        </div>
        <div class="m-item">
          <div class="m-img">🍛</div>
          <div style="flex:1"><div style="font-size:11px;font-weight:600;color:var(--text-primary)">Special Thali</div><div style="font-size:10px;color:var(--green)">रू 320</div></div>
          <div class="toggle-wrap"><div class="toggle-track on"><div class="toggle-thumb on"></div></div><span style="font-size:13px;color:var(--text-muted);margin-left:4px">✏️</span></div>
        </div>
        <div class="menu-cat-hdr">Snacks</div>
        <div class="m-item">
          <div class="m-img">🥟</div>
          <div style="flex:1"><div style="font-size:11px;font-weight:600;color:var(--text-primary)">Chicken Momo</div><div style="font-size:10px;color:var(--green)">रू 180</div></div>
          <div class="toggle-wrap"><div class="toggle-track on"><div class="toggle-thumb on"></div></div><span style="font-size:13px;color:var(--text-muted);margin-left:4px">✏️</span></div>
        </div>
        <div class="m-item">
          <div class="m-img">🥟</div>
          <div style="flex:1"><div style="font-size:11px;font-weight:600;color:var(--text-primary)">Veg Momo</div><div style="font-size:10px;color:var(--text-muted)">रू 140 · Unavailable</div></div>
          <div class="toggle-wrap"><div class="toggle-track off"><div class="toggle-thumb off"></div></div><span style="font-size:13px;color:var(--text-muted);margin-left:4px">✏️</span></div>
        </div>
        <div class="menu-cat-hdr">Drinks</div>
        <div class="m-item">
          <div class="m-img">🍵</div>
          <div style="flex:1"><div style="font-size:11px;font-weight:600;color:var(--text-primary)">Masala Tea</div><div style="font-size:10px;color:var(--green)">रू 40</div></div>
          <div class="toggle-wrap"><div class="toggle-track on"><div class="toggle-thumb on"></div></div><span style="font-size:13px;color:var(--text-muted);margin-left:4px">✏️</span></div>
        </div>
      </div>
      <div class="bottom-nav">
        <div class="nav-item"><div class="nav-icon">📊</div>Dashboard</div>
        <div class="nav-item"><div class="nav-icon">📋</div>Orders</div>
        <div class="nav-item active-g"><div class="nav-icon">🍽</div>Menu</div>
        <div class="nav-item"><div class="nav-icon">💰</div>Earnings</div>
      </div>
    </div>
    <div class="phone-name">Menu Management</div>
  </div>

  <!-- 24. Add Menu Item -->
  <div class="phone-wrap">
    <div class="phone">
      <div class="notch-bar"><div class="notch"></div></div>
      <div class="scr-hdr"><span class="back">←</span><span class="scr-hdr-title">Add menu item</span></div>
      <div class="scroll-body" style="padding:12px">
        <div class="img-upload">
          <div style="font-size:26px">🍽</div>
          <div style="font-size:10px;color:var(--text-muted)">Upload dish photo</div>
          <div style="font-size:9px;color:var(--orange);font-weight:600;margin-top:2px">Tap to browse</div>
        </div>
        <div class="field-label">Dish name *</div>
        <div class="field">Chicken Momo (8 pcs)</div>
        <div class="field-label">Description</div>
        <div class="field" style="min-height:44px">Steamed dumplings filled with chicken...</div>
        <div class="field-label">Price (रू) *</div>
        <div class="field">180</div>
        <div class="field-label">Category *</div>
        <div class="field">Snacks ▾</div>
        <div class="field-label">Preparation time (min)</div>
        <div class="field">15</div>
        <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:10px">
          <div><div style="font-size:11px;font-weight:600;color:var(--text-primary)">Vegetarian</div><div style="font-size:9px;color:var(--text-muted)">Mark if dish is veg</div></div>
          <div class="toggle-wrap"><div class="toggle-track off"><div class="toggle-thumb off"></div></div></div>
        </div>
        <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:14px">
          <div><div style="font-size:11px;font-weight:600;color:var(--text-primary)">Available now</div><div style="font-size:9px;color:var(--text-muted)">Show to customers</div></div>
          <div class="toggle-wrap"><div class="toggle-track on"><div class="toggle-thumb on"></div></div></div>
        </div>
        <div class="btn-green">Save item</div>
      </div>
    </div>
    <div class="phone-name">Add Menu Item</div>
  </div>

  <!-- 25. Earnings -->
  <div class="phone-wrap">
    <div class="phone">
      <div class="notch-bar"><div class="notch"></div></div>
      <div class="scr-hdr"><span class="scr-hdr-title">Earnings</span></div>
      <div class="scroll-body" style="padding:10px 12px">
        <div style="display:flex;gap:6px;margin-bottom:10px">
          <div style="flex:1;background:var(--green-light);border:0.5px solid var(--green-mid);border-radius:9px;padding:9px;text-align:center">
            <div style="font-size:9px;color:var(--text-muted);margin-bottom:3px">This week</div>
            <div style="font-size:15px;font-weight:700;color:var(--green)">रू 42,800</div>
          </div>
          <div style="flex:1;background:var(--surface-1);border:0.5px solid var(--border);border-radius:9px;padding:9px;text-align:center">
            <div style="font-size:9px;color:var(--text-muted);margin-bottom:3px">This month</div>
            <div style="font-size:15px;font-weight:700;color:var(--text-primary)">रू 1,84,000</div>
          </div>
        </div>
        <div style="background:var(--surface-1);border:0.5px solid var(--border);border-radius:10px;padding:10px;margin-bottom:10px">
          <div style="font-size:10px;font-weight:700;color:var(--text-primary);margin-bottom:8px">Daily revenue (this week)</div>
          <div class="bar-chart">
            <div class="bar-wrap"><div class="bar" style="height:30px;background:var(--green)"></div><div class="bar-lbl">Mon</div></div>
            <div class="bar-wrap"><div class="bar" style="height:46px;background:var(--green)"></div><div class="bar-lbl">Tue</div></div>
            <div class="bar-wrap"><div class="bar" style="height:36px;background:var(--green)"></div><div class="bar-lbl">Wed</div></div>
            <div class="bar-wrap"><div class="bar" style="height:54px;background:var(--green)"></div><div class="bar-lbl">Thu</div></div>
            <div class="bar-wrap"><div class="bar" style="height:26px;background:#BBF7D0;border:1.5px dashed var(--green)"></div><div class="bar-lbl">Fri</div></div>
          </div>
        </div>
        <div style="font-size:10px;font-weight:700;color:var(--text-primary);margin-bottom:6px">Top items today</div>
        <div style="background:var(--surface-1);border:0.5px solid var(--border);border-radius:10px;overflow:hidden">
          <div style="display:flex;justify-content:space-between;align-items:center;padding:8px 10px;border-bottom:0.5px solid var(--border)">
            <div style="display:flex;align-items:center;gap:6px"><span style="font-size:16px">🍱</span><span style="font-size:10px;color:var(--text-primary);font-weight:600">Dal Bhat Set</span></div>
            <div style="text-align:right"><div style="font-size:10px;font-weight:700;color:var(--green)">14 sold</div><div style="font-size:9px;color:var(--text-muted)">रू 3,080</div></div>
          </div>
          <div style="display:flex;justify-content:space-between;align-items:center;padding:8px 10px">
            <div style="display:flex;align-items:center;gap:6px"><span style="font-size:16px">🥟</span><span style="font-size:10px;color:var(--text-primary);font-weight:600">Chicken Momo</span></div>
            <div style="text-align:right"><div style="font-size:10px;font-weight:700;color:var(--green)">9 sold</div><div style="font-size:9px;color:var(--text-muted)">रू 1,620</div></div>
          </div>
        </div>
      </div>
      <div class="bottom-nav">
        <div class="nav-item"><div class="nav-icon">📊</div>Dashboard</div>
        <div class="nav-item"><div class="nav-icon">📋</div>Orders</div>
        <div class="nav-item"><div class="nav-icon">🍽</div>Menu</div>
        <div class="nav-item active-g"><div class="nav-icon">💰</div>Earnings</div>
      </div>
    </div>
    <div class="phone-name">Earnings</div>
  </div>

  <!-- 26. Restaurant Settings -->
  <div class="phone-wrap">
    <div class="phone">
      <div class="notch-bar"><div class="notch"></div></div>
      <div class="scr-hdr"><span class="back">←</span><span class="scr-hdr-title">Restaurant settings</span></div>
      <div class="scroll-body">
        <div style="padding:10px 12px;border-bottom:0.5px solid var(--border)">
          <div style="font-size:9px;font-weight:700;color:var(--text-muted);text-transform:uppercase;letter-spacing:0.5px;margin-bottom:8px">Status</div>
          <div style="display:flex;align-items:center;justify-content:space-between;padding:8px;background:var(--green-light);border-radius:9px;border:0.5px solid var(--green-mid)">
            <div><div style="font-size:11px;font-weight:700;color:var(--green)">Open for orders</div><div style="font-size:9px;color:var(--text-muted)">Customers can place orders</div></div>
            <div class="toggle-wrap"><div class="toggle-track on"><div class="toggle-thumb on"></div></div></div>
          </div>
        </div>
        <div style="padding:10px 12px;border-bottom:0.5px solid var(--border)">
          <div style="font-size:9px;font-weight:700;color:var(--text-muted);text-transform:uppercase;letter-spacing:0.5px;margin-bottom:8px">Restaurant details</div>
          <div class="menu-row" style="padding:8px 0;border-bottom:none"><div class="menu-row-icon">📝</div><div style="font-size:11px;color:var(--text-primary)">Edit basic info</div><div class="ml-auto" style="font-size:14px;color:var(--text-muted)">›</div></div>
          <div class="menu-row" style="padding:8px 0;border-bottom:none"><div class="menu-row-icon">📍</div><div style="font-size:11px;color:var(--text-primary)">Location &amp; radius</div><div class="ml-auto" style="font-size:14px;color:var(--text-muted)">›</div></div>
          <div class="menu-row" style="padding:8px 0;border-bottom:none"><div class="menu-row-icon">🕐</div><div style="font-size:11px;color:var(--text-primary)">Opening hours</div><div class="ml-auto" style="font-size:10px;color:var(--text-muted)">10am–10pm ›</div></div>
        </div>
        <div style="padding:10px 12px;border-bottom:0.5px solid var(--border)">
          <div style="font-size:9px;font-weight:700;color:var(--text-muted);text-transform:uppercase;letter-spacing:0.5px;margin-bottom:8px">Delivery</div>
          <div class="menu-row" style="padding:8px 0;border-bottom:none"><div class="menu-row-icon">🛵</div><div style="font-size:11px;color:var(--text-primary)">Delivery fee</div><div class="ml-auto" style="font-size:10px;color:var(--text-muted)">रू 40 ›</div></div>
          <div class="menu-row" style="padding:8px 0;border-bottom:none"><div class="menu-row-icon">📏</div><div style="font-size:11px;color:var(--text-primary)">Delivery radius</div><div class="ml-auto" style="font-size:10px;color:var(--text-muted)">3 km ›</div></div>
          <div class="menu-row" style="padding:8px 0;border-bottom:none"><div class="menu-row-icon">💰</div><div style="font-size:11px;color:var(--text-primary)">Minimum order</div><div class="ml-auto" style="font-size:10px;color:var(--text-muted)">रू 200 ›</div></div>
        </div>
      </div>
    </div>
    <div class="phone-name">Restaurant Settings</div>
  </div>

</div><!-- /phones-grid -->


<div class="page-footer">
  <span>SwiftBite</span> · 26 screens · Flutter role-based app · Nepal context<br>
  Customer (orange) · Restaurant Owner (green)
</div>

</body>
</html>


For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
[Uploading swiftbite_all_screens (1).html…]()
