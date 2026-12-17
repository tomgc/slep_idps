// 50_paso_ficha.js (encargo 20261217_ficha_paso_adelante, S35-2)
// Mide en Chrome sin cabeza si cambiar de establecimiento dentro de la ficha es un paso
// hacia adelante: entrada nueva en el historial, ficha arriba, y Atras que vuelve al
// establecimiento anterior (o a la invitacion) con su nivel y su vista, en su posicion.
// Solo imprime lineas clave=valor con banderas, conteos y posiciones: ningun nombre, RBD
// ni ruta. Los nombres y los RBD se comparan dentro del navegador.
// Uso: node 50_paso_ficha.js <motor.html>
// Requiere puppeteer-core (por NODE_PATH; node >= 22.12) y Chrome. El ejecutable se busca
// solo por variables de entorno: CHROME, ProgramFiles, ProgramFiles(x86), LOCALAPPDATA y
// la cache de Puppeteer bajo USERPROFILE o HOME.
const fs = require("fs");
const path = require("path");
const url = require("url");

const out = [];
const linea = (k, v) => out.push(k + "=" + v);
const espera = ms => new Promise(r => setTimeout(r, ms));
// Diagnostico a stderr sin rutas: el nombre del error y la primera linea del mensaje.
const limpio = e => String((e && e.name) || "Error") + ": " +
  String((e && e.message) || e).split("\n")[0]
    .replace(/[A-Za-z]:[\\/][^\s'"]*/g, "<ruta>").replace(/\/[^\s'"]+\/[^\s'"]*/g, "<ruta>");

function buscarChrome() {
  const c = [];
  if (process.env.CHROME) c.push(["env", process.env.CHROME]);
  for (const v of ["ProgramFiles", "ProgramFiles(x86)", "LOCALAPPDATA"]) {
    if (process.env[v]) c.push(["chrome", path.join(process.env[v], "Google", "Chrome", "Application", "chrome.exe")]);
  }
  const casa = process.env.USERPROFILE || process.env.HOME;
  if (casa) {
    const cache = path.join(casa, ".cache", "puppeteer", "chrome");
    try {
      for (const v of fs.readdirSync(cache).sort().reverse()) {
        c.push(["chrome_puppeteer", path.join(cache, v, "chrome-win64", "chrome.exe")]);
        c.push(["chrome_puppeteer", path.join(cache, v, "chrome-linux64", "chrome")]);
      }
    } catch (e) {}
  }
  for (const [tipo, p] of c) { try { if (fs.statSync(p).isFile()) return [tipo, p]; } catch (e) {} }
  return ["ninguno", null];
}

async function nombre(page) {
  return page.evaluate(() => { const n = document.querySelector(".ficha-name"); return n ? n.textContent : null; });
}
async function estado(page) {
  return page.evaluate(() => ({
    largo: history.length, hash: location.hash, y: Math.round(window.scrollY),
    conEE: !!history.state && Object.prototype.hasOwnProperty.call(history.state, "fichaRbd"),
    invitacion: !!document.querySelector(".screen-stub"),
    tarjetas: document.querySelectorAll(".card").length
  }));
}
// Nivel y vista activos en la cabecera de la ficha (texto del boton encendido).
async function nivelVista(page) {
  return page.evaluate(() => {
    const grupos = [...document.querySelectorAll(".ficha-bar .nivelsel")];
    const on = lab => { const g = grupos.find(x => (x.querySelector(".nivelsel-lab") || {}).textContent === lab);
      const b = g && g.querySelector(".lvl-b.on"); return b ? b.textContent : null; };
    return { nivel: on("Nivel"), vista: on("Vista") };
  });
}
// Atras o Adelante: espera a que cambie la entrada del historial (tope 10 s) y a que se dibuje.
async function moverse(page, dir) {
  const antes = await page.evaluate(() => JSON.stringify(history.state) + "|" + location.href);
  await page.evaluate(d => { d < 0 ? history.back() : history.forward(); }, dir);
  try {
    await page.waitForFunction(a => (JSON.stringify(history.state) + "|" + location.href) !== a, { timeout: 10000 }, antes);
  } catch (e) {}
  await espera(400);
}
// Escribe una consulta en el buscador de establecimiento, deja la pagina en `yFijar` (si se
// da) y elige una opcion: la primera cuyo RBD difiere del abierto, o la del RBD abierto si
// `mismo`. Devuelve [1 si eligio, la posicion vertical justo antes de elegir].
async function elegir(page, consulta, mismo, yFijar) {
  const inp = await page.$(".estab-search");
  if (!inp) return [0, null];
  await inp.click({ clickCount: 3 });
  await inp.type(consulta, { delay: 5 });
  try { await page.waitForSelector(".estab-opt", { timeout: 10000 }); } catch (e) { return [0, null]; }
  if (yFijar != null) { await page.evaluate(y => window.scrollTo(0, y), yFijar); await espera(300); }
  const y = await page.evaluate(() => Math.round(window.scrollY));
  const ok = await page.evaluate(mismo => {
    const rbdDe = t => { const m = /RBD\s*(\S+)/.exec(t || ""); return m ? m[1] : null; };
    const abierto = rbdDe((document.querySelector(".ficha-rbd") || {}).textContent);
    const ops = [...document.querySelectorAll(".estab-opt")];
    const rbdOp = o => rbdDe((o.querySelector(".eo-m") || o).textContent);
    const b = mismo ? ops.find(o => abierto && rbdOp(o) === abierto) : ops.find(o => rbdOp(o) !== abierto);
    if (!b) return 0; b.click(); return 1;
  }, !!mismo);
  if (ok) {
    try { await page.waitForFunction(() => !document.querySelector(".estab-opt"), { timeout: 10000 }); } catch (e) {}
  }
  await espera(500);
  return [ok, y];
}
async function abrirTarjeta(page, indice) {
  await page.waitForSelector(".card", { timeout: 30000 });
  await page.evaluate(i => { const cs = document.querySelectorAll(".card"); (cs[i] || cs[0]).click(); }, indice || 0);
  await page.waitForSelector(".ficha-name", { timeout: 30000 });
  await espera(500);
}
// Enciende en la cabecera de la ficha otro boton (no encendido ni desactivado) del grupo `lab`.
async function otroBoton(page, lab) {
  return page.evaluate(lab => {
    const g = [...document.querySelectorAll(".ficha-bar .nivelsel")].find(x => (x.querySelector(".nivelsel-lab") || {}).textContent === lab);
    const b = g && [...g.querySelectorAll(".lvl-b")].find(b => !b.classList.contains("on") && !b.disabled && !b.classList.contains("is-off"));
    if (!b) return 0; b.click(); return 1;
  }, lab);
}

(async () => {
  const motor = process.argv[2];
  const [tipo, exe] = buscarChrome();
  linea("navegador", tipo);
  let puppeteer = null;
  try { puppeteer = require("puppeteer-core"); } catch (e) { console.error("require: " + limpio(e)); }
  if (!exe || !motor || !puppeteer) { linea("codigo", 2); console.log(out.join("\n")); return; }
  const dir = url.pathToFileURL(path.resolve(motor)).href;
  let browser = null;
  try {
    browser = await puppeteer.launch({ executablePath: exe, headless: true,
      args: ["--disable-gpu", "--no-sandbox", "--no-first-run", "--no-default-browser-check"] });
  } catch (e) { console.error("launch: " + limpio(e)); linea("codigo", 3); console.log(out.join("\n")); return; }
  let errores = 0, red = 0, excepciones = 0;
  const bloque = async (nom, f) => { try { await f(); } catch (e) { excepciones++; console.error(nom + ": " + limpio(e)); } };
  const nueva = async () => { const p = await browser.newPage();
    await p.setViewport({ width: 1280, height: 900 });
    p.on("pageerror", () => { errores++; });
    await p.setRequestInterception(true);
    p.on("request", r => { const u = r.url(); if (/^https?:/.test(u)) { red++; r.abort(); } else r.continue(); });
    return p; };
  try {
    // R0: regresion de s34b. Panorama bajado -> tarjeta (ficha arriba) -> Atras (panorama en su posicion).
    await bloque("r0", async () => {
      const page = await nueva();
      await page.goto(dir, { waitUntil: "load" });
      await page.waitForSelector(".card", { timeout: 30000 });
      await page.evaluate(() => window.scrollTo(0, 1500)); await espera(500);
      const y0 = await page.evaluate(() => Math.round(window.scrollY));
      await page.evaluate(() => { const cs = [...document.querySelectorAll(".card")];
        const c = cs.find(c => { const r = c.getBoundingClientRect(); return r.top > 0 && r.bottom < window.innerHeight; }) || cs[0];
        c.click(); });
      await page.waitForSelector(".ficha-name", { timeout: 30000 }); await espera(500);
      const a = await estado(page);
      linea("r0_ficha_arriba", a.hash === "#ficha" && a.y === 0 ? 1 : 0);
      await moverse(page, -1);
      const b = await estado(page);
      linea("r0_atras_panorama_en_su_posicion", b.hash === "" && y0 > 0 && Math.abs(b.y - y0) <= 2 ? 1 : 0);
    });

    // R1: buscador de la ficha. Panorama -> tarjeta (EE1) -> buscador con la pagina bajada a 800
    // (EE2) -> Atras -> Adelante -> Atras x2.
    await bloque("r1", async () => {
      const page = await nueva();
      await page.goto(dir, { waitUntil: "load" });
      await abrirTarjeta(page, 0);
      const n1 = await nombre(page);
      const e0 = await estado(page);
      const [ok1, yDejada] = await elegir(page, "esc", false, 800);
      const n2 = await nombre(page); const e1 = await estado(page);
      linea("r1_y_dejada", yDejada);
      linea("r1_eligio", ok1);
      linea("r1_cambio_ee", n2 && n2 !== n1 ? 1 : 0);
      linea("r1_entradas_nuevas", e1.largo - e0.largo);
      linea("r1_hash", e1.hash);
      linea("r1_y_tras_elegir", e1.y);
      linea("r1_estado_con_ee", e1.conEE ? 1 : 0);
      await moverse(page, -1);
      const e2 = await estado(page); const n3 = await nombre(page);
      linea("r1_atras_vuelve_ee1", n3 === n1 ? 1 : 0);
      linea("r1_atras_y_repuesta", yDejada > 0 && Math.abs(e2.y - yDejada) <= 2 ? 1 : 0);
      linea("r1_atras_hash", e2.hash);
      await moverse(page, 1);
      const e3 = await estado(page); const n4 = await nombre(page);
      linea("r1_adelante_vuelve_ee2", n4 === n2 ? 1 : 0);
      linea("r1_adelante_y", e3.y);
      await moverse(page, -1); await moverse(page, -1);
      const e4 = await estado(page);
      linea("r1_panorama_al_final", e4.hash === "" && e4.tarjetas > 0 ? 1 : 0);
    });

    // R2: buscador de la invitacion. #ficha sin establecimiento -> buscador -> Atras.
    // R3: elegir el establecimiento que ya esta abierto (por su RBD) no crea entrada.
    await bloque("r2", async () => {
      const page = await nueva();
      await page.goto(dir + "#ficha", { waitUntil: "load" });
      await page.waitForSelector(".screen-stub", { timeout: 30000 });
      const f0 = await estado(page);
      const [ok2] = await elegir(page, "esc", false, null);
      const f1 = await estado(page);
      linea("r2_eligio", ok2);
      linea("r2_ficha_abierta", (await nombre(page)) ? 1 : 0);
      linea("r2_entradas_nuevas", f1.largo - f0.largo);
      await moverse(page, -1);
      const f2 = await estado(page);
      linea("r2_atras_invitacion", f2.invitacion && f2.hash === "#ficha" ? 1 : 0);
      await moverse(page, 1);
      const g0 = await estado(page);
      const rbd = await page.evaluate(() => { const m = /RBD\s*(\S+)/.exec((document.querySelector(".ficha-rbd") || {}).textContent || ""); return m ? m[1] : ""; });
      const [ok3] = await elegir(page, rbd, true, null);
      const g1 = await estado(page);
      linea("r3_eligio", ok3);
      linea("r3_entradas_nuevas", g1.largo - g0.largo);
    });

    // R4: nivel y vista. La primera tarjeta con otro nivel disponible -> otro nivel y la otra
    // vista -> buscador (otro EE) -> en el otro EE, otra vista y otro nivel -> Atras: vuelve
    // con el nivel y la vista que se dejaron en el primero.
    await bloque("r4", async () => {
      const page = await nueva();
      let cambio = 0;
      for (let i = 0; i < 60 && !cambio; i++) {
        await page.goto(dir, { waitUntil: "load" });
        await abrirTarjeta(page, i);
        cambio = await otroBoton(page, "Nivel");
      }
      linea("r4_otro_nivel", cambio);
      if (!cambio) return;
      await espera(500);
      await otroBoton(page, "Vista");
      await espera(500);
      const dejado = await nivelVista(page);
      const n1 = await nombre(page);
      const [ok4] = await elegir(page, "esc", false, null);
      await otroBoton(page, "Vista"); await espera(400);
      await otroBoton(page, "Nivel"); await espera(400);
      const nv0 = await nivelVista(page);
      await moverse(page, -1);
      const n2 = await nombre(page); const nv = await nivelVista(page);
      linea("r4_eligio", ok4);
      linea("r4_atras_vuelve_ee", n2 === n1 ? 1 : 0);
      linea("r4_nivel_repuesto", dejado.nivel && nv.nivel === dejado.nivel ? 1 : 0);
      linea("r4_vista_repuesta", dejado.vista && nv.vista === dejado.vista ? 1 : 0);
      linea("r4_elegido_en_otra_vista", nv0.vista !== dejado.vista || nv0.nivel !== dejado.nivel ? 1 : 0);
    });
  } finally {
    try { await browser.close(); } catch (e) { console.error("close: " + limpio(e)); }
  }
  linea("excepciones", excepciones);
  linea("errores_pagina", errores);
  linea("peticiones_red", red);
  linea("codigo", 0);
  console.log(out.join("\n"));
})().catch(e => { console.error("general: " + limpio(e)); linea("codigo", 4); console.log(out.join("\n")); });
