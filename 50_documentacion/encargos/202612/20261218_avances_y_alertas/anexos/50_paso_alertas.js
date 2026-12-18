// 50_paso_alertas.js (encargo 20261218_avances_y_alertas, sesion 36)
// Mide en Chrome sin cabeza la pestana «Avances y alertas» del motor: que abra con su direccion,
// que el resumen sea el que R escribio para el territorio (clave tipo|codigo|dependencia), que las
// tarjetas cuenten las filas del territorio y del nivel, el filtro de tarjeta, el tramo de 50
// filas, el bloque fijo bajo la barra de pantallas, la leyenda (marcas de 30 px alineadas y
// alineamiento vertical medido sobre la tinta), el recuadro de una marca, el enlace a la ficha
// en el grado de la fila (paso hacia adelante) con Atras, la descarga CSV y el ancho a 390 px.
// Solo imprime lineas clave=valor con banderas, conteos y posiciones: ningun nombre, RBD ni ruta.
// Uso: node 50_paso_alertas.js <motor.html>
// Requiere puppeteer-core (por NODE_PATH; node >= 22.12) y Chrome. El ejecutable se busca solo
// por variables de entorno: CHROME, ProgramFiles, ProgramFiles(x86), LOCALAPPDATA y la cache de
// Puppeteer bajo USERPROFILE o HOME.
const fs = require("fs");
const path = require("path");
const url = require("url");

const out = [];
const linea = (k, v) => out.push(k + "=" + v);
const espera = ms => new Promise(r => setTimeout(r, ms));
// Las rutas de la carpeta personal pueden traer espacios: se reemplazan enteras antes que el patron general.
const RUTAS_PROPIAS = [process.cwd(), require("os").homedir()].filter(Boolean)
  .flatMap(r => [r, r.replace(/\\/g, "/"), r.replace(/\//g, "\\")]).sort((a, b) => b.length - a.length);
const limpio = e => { let m = String((e && e.message) || e).split("\n")[0];
  for (const r of RUTAS_PROPIAS) m = m.split(r).join("<ruta>");
  return String((e && e.name) || "Error") + ": " +
    m.replace(/[A-Za-z]:[\\/][^\s'"]*/g, "<ruta>").replace(/\/[^\s'"]+\/[^\s'"]*/g, "<ruta>"); };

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

// Estado de la pestana: texto del resumen, clave esperada para el territorio, el texto que R
// escribio para esa clave y el nivel, tarjetas, filas visibles y recuento propio de las filas
// del territorio (sin pasaTerr: con la regla escrita aqui).
async function leer(page, terr, nivel) {
  return page.evaluate((terr, nivel) => {
    const K = ["salio", "subio", "sobre", "critica", "alta", "seguimiento"];
    const clave = terr.kind + "|" + terr.cod + "|" + (terr.dep || "");
    const res = (ALERTAS.resumen[clave] || ALERTAS.vacio)[nivel] || [];
    const esperado = res.map(p => (Array.isArray(p) ? p : [p]).join("")).join("\n");
    const visto = [...document.querySelectorAll(".al-resumen p")].map(p => p.textContent).join("\n");
    const marcasMax = Math.max(0, ...[...document.querySelectorAll(".al-resumen p")].map(p => p.querySelectorAll("mark").length));
    const pasa = e => (terr.kind === "nacional" || (terr.kind === "slep" && String(e.cod_slep) === String(terr.cod)) ||
      (terr.kind === "comuna" && e.cod_com === terr.cod) || (terr.kind === "region" && e.cod_reg === terr.cod)) &&
      (!terr.dep || e.cod_depe2 === terr.dep);
    const F = ALERTAS.filas, n = {}, av = new Set(), al = new Set();
    K.forEach(k => n[k] = 0);
    for (let i = 0; i < F.rows; i++) {
      const e = est[F.rbd[i]];
      if (!e || !pasa(e)) continue;
      if (nivel !== "todos" && ALERTAS.meta.nivel[F.g[i]] !== nivel) continue;
      n[F.k[i]]++;
      (K.indexOf(F.k[i]) < 3 ? av : al).add(F.rbd[i]);
    }
    const tarjetas = [...document.querySelectorAll(".al-card .al-card-n")].map(x => x.textContent.replace(/\./g, "")).join(",");
    const p4 = (visto.split("\n").pop() || "").replace(/\./g, "");
    const num = re => { const m = p4.match(re); return m ? +m[1] : 0; };
    return {
      clave_existe: ALERTAS.resumen[clave] ? 1 : 0,
      resumen_igual: esperado.length > 0 && visto === esperado ? 1 : 0,
      parrafos: document.querySelectorAll(".al-resumen p").length,
      marcas_max: marcasMax,
      tarjetas, recuento: K.map(k => n[k]).join(","),
      p4_avance: num(/^(\d+) establecimientos? tienen? un avance/) === av.size ? 1 : 0,
      p4_alerta: (al.size === 0 ? /ninguno tiene una alerta|ni una alerta/.test(p4) : num(/y (\d+) (?:una alerta|tienen? una alerta)/) === al.size) ? 1 : 0,
      filas: document.querySelectorAll(".al-tb tbody tr").length,
      estado: (document.querySelector(".al-estado") || {}).textContent || ""
    };
  }, terr, nivel);
}

// Elementos de la pestana que no caben en su contenedor (fuera del area de la tabla, que se desplaza a lo
// ancho a proposito bajo 1.180 px; la leyenda y la barra de estado si se miden). Con el panel abierto.
async function fueraDePadre(page) {
  return page.evaluate(() => {
    const d = document.querySelector(".al-uso"); if (d) d.open = true;
    const raiz = document.querySelector(".al"), tabla = document.querySelector(".al-tabla");
    let n = 0;
    for (const e of raiz.querySelectorAll("*")) {
      if (tabla.contains(e) && !e.closest(".al-ley") && !e.closest(".al-barra") && !e.matches(".al-ley-ayuda")) continue;
      const r = e.getBoundingClientRect(), q = e.parentElement.getBoundingClientRect();
      if (r.width === 0) continue;
      if (r.right > q.right + 0.5 || r.left < q.left - 0.5) n++;
    }
    if (d) d.open = false;
    return n;
  });
}

// Elige un territorio en el selector: pestana del modal, consulta y dependencia opcional.
async function elegirTerritorio(page, pestana, consulta, dep) {
  await page.click(".al-terr");
  await page.waitForSelector(".modal .modal-tab", { timeout: 10000 });
  const tabs = await page.$$(".modal .modal-tab");
  for (const t of tabs) { if ((await t.evaluate(x => x.textContent)) === pestana) { await t.click(); break; } }
  await espera(300);
  if (dep != null) { const s = await page.$(".modal .modal-dep select"); if (s) await s.select(dep); }
  if (consulta) { const inp = await page.$(".modal .input-search"); if (inp) { await inp.type(consulta, { delay: 5 }); } }
  await espera(400);
  const filas = await page.$$(".modal .check-row");
  if (!filas.length) return 0;
  await filas[0].click();
  await page.waitForFunction(() => !document.querySelector(".modal"), { timeout: 10000 });
  await espera(400);
  return 1;
}

// Huecos de tinta de la leyenda: captura del recuadro, filas con pixeles oscuros (luminancia <
// 150) en el ancho de los titulos de la columna izquierda («Indicadores:» y «Frente a su GSE:»);
// devuelve [hueco superior, hueco inferior, captura estable (1 o 0)].
async function tintaLeyenda(page) {
  // La leyenda se captura en su lugar natural, a 300 px del borde superior de la ventana, con la pagina
  // quieta: con el bloque fijo pegado a la barra, o con la pagina en movimiento, la captura puede traer
  // filas de la tabla (revision tecnica, rondas 1 y 2).
  await page.evaluate(() => window.scrollTo(0, 0));
  await espera(300);
  const nat = await page.evaluate(() => document.querySelector(".al-ley").getBoundingClientRect().top + window.scrollY);
  const destino = Math.max(0, Math.round(nat) - 300);
  await page.evaluate(y => window.scrollTo(0, y), destino);
  await espera(300);
  const el = await page.$(".al-ley");
  const x = await page.evaluate(() => {
    const box = document.querySelector(".al-ley").getBoundingClientRect();
    const r = [...document.querySelectorAll(".al-ley .al-ley-k")].map(k => k.getBoundingClientRect());
    return [Math.min(...r.map(q => q.left)) - box.left, Math.max(...r.map(q => q.right)) - box.left];
  });
  // Captura estable: antes y despues de capturar, la pagina sigue en el destino y el recuadro, en su lugar natural.
  const pos = () => page.evaluate(() => [window.scrollY, document.querySelector(".al-ley").getBoundingClientRect().top]);
  const antes = await pos();
  const b64 = await el.screenshot({ encoding: "base64" });
  const despues = await pos();
  const quieta = q => Math.abs(q[0] - destino) < 0.5 && Math.abs(q[1] - (nat - destino)) < 0.5;
  const estable = quieta(antes) && quieta(despues) ? 1 : 0;
  const p2 = await page.browser().newPage();
  try {
    return await p2.evaluate(async (b64, x0, x1) => {
      const img = new Image(); img.src = "data:image/png;base64," + b64; await img.decode();
      const c = document.createElement("canvas"); c.width = img.width; c.height = img.height;
      const g = c.getContext("2d"); g.drawImage(img, 0, 0);
      const d = g.getImageData(0, 0, c.width, c.height).data, W = c.width, H = c.height;
      const oscura = (xx, yy) => { const i = 4 * (yy * W + xx); return 0.299 * d[i] + 0.587 * d[i + 1] + 0.114 * d[i + 2] < 150; };
      const filas = [];
      for (let yy = 1; yy < H - 1; yy++) {
        for (let xx = Math.max(1, Math.floor(x0)); xx < Math.min(W - 1, Math.ceil(x1)); xx++) if (oscura(xx, yy)) { filas.push(yy); break; }
      }
      if (!filas.length) return [-1, -1];
      return [filas[0] - 1, (H - 2) - filas[filas.length - 1]];
    }, b64, x[0], x[1]).then(r => [r[0], r[1], estable]);
  } finally { await p2.close(); }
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
  const nueva = async (w) => { const p = await browser.newPage();
    await p.setViewport({ width: w || 1280, height: 900, deviceScaleFactor: 1 });
    p.on("pageerror", () => { errores++; });
    await p.setRequestInterception(true);
    p.on("request", r => { const u = r.url(); if (/^https?:/.test(u)) { red++; r.abort(); } else r.continue(); });
    return p; };
  try {
    const page = await nueva(1280);
    await page.goto(dir + "#alertas", { waitUntil: "load" });
    let hay = 1;
    try { await page.waitForSelector(".al-resumen", { timeout: 20000 }); } catch (e) { hay = 0; }
    linea("pestana_existe", hay);
    if (!hay) throw new Error("sin pestana");   // el motor de hoy: el resto no se mide (calibracion)
    await page.evaluate(() => document.fonts.ready);
    const foco = await page.evaluate(() => ({ kind: "slep", cod: String(DATA.meta.slep_foco), dep: "" }));
    // A0: apertura en Costa Central, nivel Todos.
    await bloque("a0", async () => {
      const t = await page.evaluate(() => ({
        activa: (document.querySelector(".screen-tab.is-active") || {}).textContent || "",
        hash: location.hash, y: Math.round(window.scrollY) }));
      linea("a0_pestana", t.activa === "Avances y alertas" && t.hash === "#alertas" ? 1 : 0);
      const r = await leer(page, foco, "todos");
      linea("a0_clave", r.clave_existe); linea("a0_resumen_igual", r.resumen_igual);
      linea("a0_parrafos", r.parrafos); linea("a0_marcas_max", r.marcas_max);
      linea("a0_tarjetas", r.tarjetas); linea("a0_tarjetas_recuento", r.tarjetas === r.recuento ? 1 : 0);
      linea("a0_p4", r.p4_avance && r.p4_alerta ? 1 : 0); linea("a0_filas", r.filas);
    });
    // A1: niveles Basica y Media (y vuelta a Todos).
    await bloque("a1", async () => {
      for (const [lab, nv] of [["Básica", "basica"], ["Media", "media"]]) {
        const bs = await page.$$(".al-seg-b");
        for (const b of bs) { if ((await b.evaluate(x => x.textContent)) === lab) { await b.click(); break; } }
        await espera(300);
        const r = await leer(page, foco, nv);
        linea("a1_" + nv + "_resumen_igual", r.resumen_igual);
        linea("a1_" + nv + "_tarjetas", r.tarjetas);
        linea("a1_" + nv + "_tarjetas_recuento", r.tarjetas === r.recuento ? 1 : 0);
        linea("a1_" + nv + "_p4", r.p4_avance && r.p4_alerta ? 1 : 0);
      }
      const bs = await page.$$(".al-seg-b");
      for (const b of bs) { if ((await b.evaluate(x => x.textContent)) === "Todos") { await b.click(); break; } }
      await espera(300);
    });
    // A2: filtro de tarjeta (Prioridad critica) y su retiro con un segundo clic.
    await bloque("a2", async () => {
      const cards = await page.$$(".al-card");
      await cards[3].click(); await espera(300);
      const f = await page.evaluate(() => ({ n: document.querySelectorAll(".al-tb tbody tr").length,
        quitar: [...document.querySelectorAll(".al-pill")].some(b => b.textContent === "Quitar filtro"),
        tags: [...document.querySelectorAll(".al-tb tbody .al-tag")].every(t => t.classList.contains("critica")) }));
      linea("a2_filas_critica", f.n); linea("a2_solo_critica", f.tags ? 1 : 0); linea("a2_boton_quitar", f.quitar ? 1 : 0);
      await cards[3].click(); await espera(300);
      linea("a2_sin_filtro_filas", await page.evaluate(() => document.querySelectorAll(".al-tb tbody tr").length));
    });
    // A3: «Mostrar N mas».
    await bloque("a3", async () => {
      const b = await page.$(".al-mas .al-pill");
      linea("a3_boton", b ? 1 : 0);
      if (b) { await b.click(); await espera(300); }
      linea("a3_filas", await page.evaluate(() => document.querySelectorAll(".al-tb tbody tr").length));
    });
    // A4: leyenda (marcas de 30 px alineadas entre filas) y alineamiento vertical sobre la tinta.
    await bloque("a4", async () => {
      const lg = await page.evaluate(() => [...document.querySelectorAll(".al-ley .al-lg")].map(x => {
        const q = x.getBoundingClientRect(); return [q.left, q.top + q.height / 2, q.width]; }));
      linea("a4_fuera_de_padre", await fueraDePadre(page));
      linea("a4_marcas", lg.length);
      linea("a4_marcas_30", lg.filter(m => Math.abs(m[2] - 30) < 0.5).length);
      const col = lg.length === 8 && [0, 1, 2, 3].every(i => Math.abs(lg[i][0] - lg[4 + i][0]) < 0.5);
      linea("a4_columnas_alineadas", col ? 1 : 0);
      const f1 = lg.slice(0, 4).every(m => Math.abs(m[1] - lg[0][1]) < 0.5), f2 = lg.slice(4).every(m => Math.abs(m[1] - lg[4][1]) < 0.5);
      linea("a4_centros_por_fila", f1 && f2 ? 1 : 0);
      const [s, i, est] = await tintaLeyenda(page);
      linea("a4_captura_estable", est);
      // Igual con tolerancia de 1 px (la tinta depende del rasterizado de cada sistema).
      linea("a4_tinta_igual", s >= 0 && Math.abs(s - i) <= 1 ? 1 : 0);
      linea("a4_tinta_sup", s); linea("a4_tinta_inf", i);
    });
    // A5: bloque fijo bajo la barra de pantallas al bajar, sin filas entre ambos.
    await bloque("a5", async () => {
      await page.evaluate(() => { const t = document.querySelector(".al-tb"); window.scrollTo(0, t.getBoundingClientRect().top + window.scrollY + 600); });
      await espera(400);
      const m = await page.evaluate(() => {
        const nav = document.querySelector(".app-nav").getBoundingClientRect(), stk = document.querySelector(".al-stk").getBoundingClientRect();
        const th = document.querySelector(".al-thead").getBoundingClientRect();
        // Filas que se ven entre la barra de pantallas y el bloque fijo (el bloque es opaco y las tapa).
        const filas = [...document.querySelectorAll(".al-tb tbody tr")].map(r => r.getBoundingClientRect());
        const hueco = stk.top - nav.bottom;
        const entre = hueco > 1 ? filas.filter(r => r.bottom > nav.bottom && r.top < stk.top).length : 0;
        return { d: Math.round(stk.top - nav.bottom), entre };
      });
      linea("a5_bajo_barra", Math.abs(m.d) <= 1 ? 1 : 0); linea("a5_filas_entre", m.entre);
      await page.evaluate(() => window.scrollTo(0, 0)); await espera(300);
    });
    // A6: recuadro de una marca (cursor encima).
    await bloque("a6", async () => {
      const mk = await page.$(".al-tb tbody .al-mk");
      await mk.hover(); await espera(200);
      linea("a6_recuadro", await mk.evaluate(x => getComputedStyle(x.querySelector(".al-tip")).display === "block" ? 1 : 0));
    });
    // A7: el nombre abre la ficha en el grado de la fila (entrada nueva) y Atras vuelve a la pestana.
    await bloque("a7", async () => {
      const ult = await page.evaluate(() => {
        const rows = [...document.querySelectorAll(".al-tb tbody tr")];
        // Fila de 2° medio de un establecimiento que tambien tiene fila de 4° basico: la unica que
        // discrimina si la ficha abre en el grado de la fila (revision, ronda 2).
        const nom = x => x.querySelector(".al-lnk").textContent, gr = x => x.querySelector("td.nw span").textContent;
        const con4 = new Set(rows.filter(x => gr(x) === "4° básico").map(nom));
        const r = rows.find(x => gr(x) === "2° medio" && con4.has(nom(x))) || rows[0];
        window.__al_nom = r.querySelector(".al-lnk").textContent; window.__al_grado = r.querySelector("td.nw span").textContent;
        r.setAttribute("data-al-elegida", "1"); return [history.length, con4.has(nom(r)) && gr(r) === "2° medio" ? 1 : 0]; });
      linea("a7_fila_con_4b", ult[1]);
      await page.click("tr[data-al-elegida] .al-lnk");
      await page.waitForFunction(() => location.hash === "#ficha", { timeout: 10000 });
      await espera(500);
      const f = await page.evaluate(n0 => {
        const nom = (document.querySelector(".ficha-name") || {}).textContent;
        const grupos = [...document.querySelectorAll(".ficha-bar .nivelsel")];
        const g = grupos.find(x => (x.querySelector(".nivelsel-lab") || {}).textContent === "Nivel");
        const on = g && g.querySelector(".lvl-b.on");
        return { mismo: !!nom && nom.startsWith(window.__al_nom), grado: on ? on.textContent === window.__al_grado : false,
          entrada: history.length === n0 + 1, y: Math.round(window.scrollY) };
      }, ult[0]);
      linea("a7_ficha_mismo_ee", f.mismo ? 1 : 0); linea("a7_ficha_grado_fila", f.grado ? 1 : 0);
      linea("a7_entrada_nueva", f.entrada ? 1 : 0); linea("a7_ficha_arriba", f.y === 0 ? 1 : 0);
      await page.evaluate(() => history.back());
      await page.waitForFunction(() => location.hash === "#alertas", { timeout: 10000 });
      await espera(400);
      linea("a7_atras_alertas", await page.evaluate(() => document.querySelector(".al-resumen") ? 1 : 0));
    });
    // A8: otros territorios por el selector (comuna, region con dependencia y pais).
    await bloque("a8", async () => {
      const casos = [["Comuna", "Quintero", "", "comuna"], ["Región", "Valparaíso", "1", "region"], ["Nacional", null, "", "nacional"]];
      for (const [pest, q, dep, nom] of casos) {
        const ok = await elegirTerritorio(page, pest, q, dep);
        const terr = await page.evaluate((pest, q, dep) => {
          if (pest === "Nacional") return { kind: "nacional", cod: "CL", dep: dep || "" };
          if (pest === "Comuna") { const c = DATA.comunas.find(x => x.nom.toLowerCase() === q.toLowerCase()); return { kind: "comuna", cod: c ? c.cod : "?", dep: dep || "" }; }
          const r = DATA.regiones.find(x => x.nom === q); return { kind: "region", cod: r ? r.cod : "?", dep: dep || "" };
        }, pest, q, dep);
        const r = await leer(page, terr, "todos");
        linea("a8_" + nom + "_elegido", ok);
        linea("a8_" + nom + "_resumen_igual", r.resumen_igual);
        linea("a8_" + nom + "_tarjetas_recuento", r.tarjetas === r.recuento ? 1 : 0);
        linea("a8_" + nom + "_p4", r.p4_avance && r.p4_alerta ? 1 : 0);
      }
      // D-S36-3: el panorama usa el mismo territorio que la pestana (el ultimo elegido aqui es el pais).
      const tabs = await page.$$(".screen-tab");
      for (const t of tabs) { if ((await t.evaluate(x => x.textContent)) === "Panorama territorial") { await t.click(); break; } }
      await page.waitForFunction(() => location.hash === "#panorama", { timeout: 10000 });
      await espera(400);
      linea("a8_panorama_mismo_territorio", await page.evaluate(() => ((document.querySelector(".pan-name") || {}).textContent || "") === "Chile" ? 1 : 0));
      await page.evaluate(() => history.back());
      await page.waitForFunction(() => location.hash === "#alertas", { timeout: 10000 });
      await espera(400);
    });
    // A9: descarga CSV del territorio en curso (pais): nombre del archivo, BOM, separador y filas.
    await bloque("a9", async () => {
      const r = await page.evaluate(async () => {
        let cap = null; const orig = URL.createObjectURL;
        URL.createObjectURL = b => { cap = b; return "blob:x"; };
        const clickOrig = HTMLAnchorElement.prototype.click; let nombre = null;
        HTMLAnchorElement.prototype.click = function () { nombre = this.download; };
        [...document.querySelectorAll(".al-pill")].find(b => b.textContent === "Descargar lista (CSV)").click();
        URL.createObjectURL = orig; HTMLAnchorElement.prototype.click = clickOrig;
        const bytes = cap ? new Uint8Array(await cap.arrayBuffer()) : new Uint8Array(0);
        const bom = bytes[0] === 0xEF && bytes[1] === 0xBB && bytes[2] === 0xBF;
        const t = new TextDecoder("utf-8", { ignoreBOM: true }).decode(bytes).replace(/^\uFEFF/, "");
        const lineas = t.split("\r\n");
        const tot = +((document.querySelector(".al-estado") || {}).textContent || "").replace(/\./g, "").replace(/^Mostrando \d+ de (\d+).*$/, "$1");
        return { nombre_ok: /^idps_avances_alertas_[a-z0-9_]+_todos\.csv$/.test(nombre || "") ? 1 : 0,
          bom: bom ? 1 : 0, sep: (lineas[0].match(/;/g) || []).length, filas_ok: lineas.length - 1 === tot ? 1 : 0 };
      });
      linea("a9_nombre", r.nombre_ok); linea("a9_bom", r.bom); linea("a9_separadores_cabecera", r.sep); linea("a9_filas", r.filas_ok);
    });
    await page.close();
    // A10: a 390 px, sin desborde horizontal de la pagina y sin bloque fijo y sin elementos fuera de su contenedor.
    await bloque("a10", async () => {
      const p = await nueva(390);
      await p.goto(dir + "#alertas", { waitUntil: "load" });
      await p.waitForSelector(".al-resumen", { timeout: 30000 });
      const m = await p.evaluate(() => ({ ancho: document.documentElement.scrollWidth,
        pos: getComputedStyle(document.querySelector(".al-stk")).position }));
      linea("m_desborde", m.ancho > 390 ? 1 : 0); linea("m_bloque_fijo", m.pos === "sticky" ? 1 : 0);
      linea("m_fuera_de_padre", await fueraDePadre(p));
      await p.close();
    });
  } catch (e) {
    if (String(e && e.message) !== "sin pestana") throw e;
  } finally {
    try { await browser.close(); } catch (e) { console.error("close: " + limpio(e)); }
  }
  linea("excepciones", excepciones);
  linea("errores_pagina", errores);
  linea("peticiones_red", red);
  linea("codigo", 0);
  console.log(out.join("\n"));
})().catch(e => { console.error("general: " + limpio(e)); linea("codigo", 4); console.log(out.join("\n")); });
