import sys,struct,zipfile,hashlib,pathlib,secrets,datetime,io
from cryptography import x509
from cryptography.x509.oid import NameOID
from cryptography.hazmat.primitives import hashes,serialization as ser
from cryptography.hazmat.primitives.asymmetric import rsa,padding
from cryptography.hazmat.primitives.serialization import pkcs12
sys.stdout.reconfigure(encoding='utf-8')
MAGIC=b'APK Sig Block 42'; lp=lambda b:struct.pack('<I',len(b))+b
def split(d):
    e=d.rfind(b'PK\5\6'); cd=struct.unpack('<I',d[e+16:e+20])[0]; return cd,e
def digest(parts):
    ch=[]
    for p in parts:
        for i in range(0,len(p),1<<20):
            c=p[i:i+(1<<20)]; ch.append(hashlib.sha256(b'\xa5'+struct.pack('<I',len(c))+c).digest())
    return hashlib.sha256(b'\x5a'+struct.pack('<I',len(ch))+b''.join(ch)).digest()
def items(b):
    o=0;r=[]
    while o<len(b): n=struct.unpack('<I',b[o:o+4])[0]; assert o+4+n<=len(b); r.append(b[o+4:o+4+n]); o+=4+n
    return r
def verify(path):
    d=open(path,'rb').read(); cd,e=split(d); assert d[cd-16:cd]==MAGIC
    n=struct.unpack('<Q',d[cd-24:cd-16])[0]; st=cd-n-8; o=st+8; v=None
    assert struct.unpack('<Q',d[st:st+8])[0]==n
    while o<cd-24:
        l,i=struct.unpack('<QI',d[o:o+12])
        if i==0x7109871a: v=d[o+12:o+8+l]
        o+=8+l
    signer=items(items(v)[0])[0]; sd,sigs,pub=items(signer)
    digs,certs,_=items(sd)[:3]; cert=x509.load_der_x509_certificate(items(certs)[0])
    assert cert.public_key().public_bytes(ser.Encoding.DER,ser.PublicFormat.SubjectPublicKeyInfo)==pub
    done=False
    for s in items(sigs):
        if struct.unpack('<I',s[:4])[0]==0x0103: cert.public_key().verify(items(s[4:])[0],sd,padding.PKCS1v15(),hashes.SHA256()); done=True
    assert done
    eo=bytearray(d[e:]); eo[16:20]=struct.pack('<I',st)
    want=[items(x[4:])[0] for x in items(digs) if struct.unpack('<I',x[:4])[0]==0x0103][0]
    assert want==digest([d[:st],d[cd:e],bytes(eo)])
    print('v2 OK',pathlib.Path(path).name,cert.subject.rfc4514_string(),cert.fingerprint(hashes.SHA256()).hex()[:16])
def align(src):
    out=io.BytesIO(); zi=zipfile.ZipFile(src)
    with zipfile.ZipFile(out,'w') as zo:
        for i in zi.infolist():
            n=zipfile.ZipInfo(i.filename,(1981,1,1,1,1,2)); n.compress_type=i.compress_type; n.external_attr=0
            if i.compress_type==0:
                pad=-(out.tell()+30+len(i.filename.encode()))%4
                if pad: pad+=4; n.extra=struct.pack('<HH',0xd935,pad-4)+b'\0'*(pad-4)
            zo.writestr(n,zi.read(i))
    return out.getvalue()
def sign(src,dst,kd):
    kd=pathlib.Path(kd); kd.mkdir(exist_ok=True); ks=kd/'abuayoub-new.p12'; pw=kd/'password.txt'
    if ks.exists(): key,cert,_=pkcs12.load_key_and_certificates(ks.read_bytes(),pw.read_bytes())
    else:
        key=rsa.generate_private_key(65537,2048); nm=x509.Name([x509.NameAttribute(NameOID.COMMON_NAME,'Abu Ayoub')])
        t=datetime.datetime(2026,1,1); cert=x509.CertificateBuilder().subject_name(nm).issuer_name(nm).public_key(key.public_key()).serial_number(x509.random_serial_number()).not_valid_before(t).not_valid_after(t.replace(year=2060)).sign(key,hashes.SHA256())
        p=secrets.token_urlsafe(18).encode(); pw.write_bytes(p); ks.write_bytes(pkcs12.serialize_key_and_certificates(b'abuayoub',key,cert,None,ser.BestAvailableEncryption(p)))
    d=align(src); cd,e=split(d); dg=digest([d[:cd],d[cd:e],d[e:]]); alg=struct.pack('<I',0x0103)
    sd=lp(lp(alg+lp(dg)))+lp(lp(cert.public_bytes(ser.Encoding.DER)))+lp(b'')
    sig=key.sign(sd,padding.PKCS1v15(),hashes.SHA256()); pub=key.public_key().public_bytes(ser.Encoding.DER,ser.PublicFormat.SubjectPublicKeyInfo)
    v=lp(lp(lp(sd)+lp(lp(alg+lp(sig)))+lp(pub))); pair=struct.pack('<QI',len(v)+4,0x7109871a)+v
    n=len(pair)+24; blk=struct.pack('<Q',n)+pair+struct.pack('<Q',n)+MAGIC
    eo=bytearray(d[e:]); eo[16:20]=struct.pack('<I',cd+len(blk)); open(dst,'wb').write(d[:cd]+blk+d[cd:e]+eo)
orig,built,dst,kd=sys.argv[1:]
verify(orig); sign(built,dst,kd); verify(dst)
a,b=zipfile.ZipFile(orig),zipfile.ZipFile(dst); assert b.testzip() is None
f=open(dst,'rb')
for i in b.infolist():
    if i.compress_type==0:
        f.seek(i.header_offset+26); x,y=struct.unpack('<HH',f.read(4)); assert (i.header_offset+30+x+y)%4==0,i.filename
print('aligned; arsc method',b.getinfo('resources.arsc').compress_type)
for n in a.namelist():
    if n.startswith('lib/'): assert a.read(n)==b.read(n); print('same',n)
print('missing/renamed:',sorted(set(a.namelist())-set(b.namelist()))); print('added:',sorted(set(b.namelist())-set(a.namelist())))
