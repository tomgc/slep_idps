# Revision independiente del motor (FASE R): otro lenguaje y otro lector que los del
# encargo. Uso, desde la raiz: python <este archivo> <antes.html> <despues.html>
# Imprime conteos, hashes y nombres de campos; ningun RBD ni nombre.
import base64, collections, hashlib, json, re, sys, zlib

PAY = re.compile(rb'Uint8Array\.from\(atob\("([A-Za-z0-9+/=]+)"\)')
ALE = re.compile(rb'ALERTAS_B64 = "([A-Za-z0-9+/=]+)"')
FEC = re.compile(rb'"fecha_generacion":"\d{4}-\d\d-\d\d"')

def leer(ruta):
    h = open(ruta, "rb").read()
    p, a = PAY.findall(h), ALE.findall(h)
    assert len(p) == 1 and len(a) == 1
    crudo = zlib.decompress(base64.b64decode(p[0]), 47)
    assert len(FEC.findall(crudo)) == 1
    hash82 = hashlib.sha256(FEC.sub(b'"fecha_generacion":"0000-00-00"', crudo)).hexdigest()
    resto = ALE.sub(b"A", PAY.sub(b"P", h))
    return hash82, json.loads(crudo), json.loads(zlib.decompress(base64.b64decode(a[0]), 47)), resto

def dif(x, y, ruta, sal):
    if type(x) is not type(y): sal.append(ruta)
    elif isinstance(x, dict):
        for k in set(x) | set(y):
            if k not in x or k not in y: sal.append(ruta + (k, "falta"))
            else: dif(x[k], y[k], ruta + (k,), sal)
    elif isinstance(x, list):
        if len(x) != len(y): sal.append(ruta + ("largo",))
        else:
            for i, (u, v) in enumerate(zip(x, y)): dif(u, v, ruta + (i,), sal)
    elif x != y: sal.append(ruta)

ha, da, aa, ra = leer(sys.argv[1]); hb, db, ab, rb = leer(sys.argv[2])
print("hash_antes=%s hash_despues=%s" % (ha[:16], hb[:16]))
s = []; dif(da, db, (), s)
c = collections.Counter("/".join("#" if isinstance(k, int) else k for k in r) for r in s if r[-1] != "fecha_generacion")
print("diferencias=" + ",".join("%s:%d" % kv for kv in sorted(c.items())))
print("plantilla_igual=%s" % ("si" if ra == rb else "no"))
s = []; dif(aa, ab, (), s)
print("alertas=" + ",".join(sorted({"/".join(str(k) for k in r[:2]) for r in s})))

def filas(e):
    return e if isinstance(e, list) else [dict(zip(e, v)) for v in zip(*e.values())]
def cuenta(d):
    n = collections.Counter(str(f.get("cod_slep")) for f in filas(d["establecimientos"]))
    return " ".join("%s:%d" % (k, n[k]) for k in ("201", "602", "1308", "1316"))
print("con_datos_antes=%s / con_datos_despues=%s" % (cuenta(da), cuenta(db)))
