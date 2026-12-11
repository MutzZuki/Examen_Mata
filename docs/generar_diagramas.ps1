Add-Type -AssemblyName System.Drawing
$out = $args[0]
$C = [Drawing.Color]
function NewC($w,$h){ $script:W=$w; $script:bmp=New-Object Drawing.Bitmap $w,$h; $script:g=[Drawing.Graphics]::FromImage($script:bmp); $script:g.SmoothingMode='AntiAlias'; $script:g.TextRenderingHint='AntiAliasGridFit'; $script:g.Clear([Drawing.Color]::White) }
function Br($hex){ New-Object Drawing.SolidBrush ([Drawing.ColorTranslator]::FromHtml($hex)) }
function Pn($hex='#000000',$w=1){ New-Object Drawing.Pen ([Drawing.ColorTranslator]::FromHtml($hex)),$w }
function Fnt($sz,$bold=$false){ $st=[Drawing.FontStyle]::Regular; if($bold){$st=[Drawing.FontStyle]::Bold}; New-Object Drawing.Font('Arial',[single]$sz,$st) }
function Txt($t,$x,$y,$sz=10,$col='#000000',$bold=$false){ $f=New-Object Drawing.StringFormat; $f.Alignment='Center'; $f.LineAlignment='Center'; $script:g.DrawString($t,(Fnt $sz $bold),(Br $col),[single]$x,[single]$y,$f) }
function TxtL($t,$x,$y,$sz=10,$col='#000000',$bold=$false){ $f=New-Object Drawing.StringFormat; $f.Alignment='Near'; $f.LineAlignment='Center'; $script:g.DrawString($t,(Fnt $sz $bold),(Br $col),[single]$x,[single]$y,$f) }
function Header($title){ $x=$script:W-340; $script:g.FillRectangle((Br '#FFFFFF'),$x,10,330,62); $script:g.DrawRectangle((Pn),$x,10,330,62); Txt $title ($x+165) 24 10 '#FF0000'; Txt 'ELABORÓ: MATA HERNANDEZ ARMANDO MISAEL' ($x+165) 41 9 '#FF0000'; Txt 'FECHA 11/12/2026' ($x+165) 58 9 '#FF0000' }
function Nd($k,$x,$y,$rx,$ry){ @{k=$k;x=$x;y=$y;rx=$rx;ry=$ry} }
function Bd($n,$tx,$ty){ $dx=$tx-$n.x; $dy=$ty-$n.y; if($dx -eq 0 -and $dy -eq 0){$dx=1}
  if($n.k -eq 'r'){ $f=1/[math]::Max([math]::Abs($dx)/$n.rx,[math]::Abs($dy)/$n.ry) } else { $f=1/[math]::Sqrt([math]::Pow($dx/$n.rx,2)+[math]::Pow($dy/$n.ry,2)) }
  @(($n.x+$dx*$f),($n.y+$dy*$f)) }
function Ln($a,$b,$dash=$false,$arrow=$false,$label='',$l1='',$l2='',$lo=-10){
  $p1=Bd $a $b.x $b.y; $p2=Bd $b $a.x $a.y; $pen=Pn '#000000' 1.3
  if($dash){$pen.DashStyle='Dash'}; if($arrow){$pen.CustomEndCap=New-Object Drawing.Drawing2D.AdjustableArrowCap(5,7)}
  $script:g.DrawLine($pen,[single]$p1[0],[single]$p1[1],[single]$p2[0],[single]$p2[1])
  $mx=($p1[0]+$p2[0])/2; $my=($p1[1]+$p2[1])/2
  if($label){ Txt $label $mx ($my+$lo) 9 '#000000' }
  if($l1){ Txt $l1 ($p1[0]+($p2[0]-$p1[0])*0.12) ($p1[1]+($p2[1]-$p1[1])*0.12-11) 10 '#000000' $true }
  if($l2){ Txt $l2 ($p2[0]-($p2[0]-$p1[0])*0.12) ($p2[1]-($p2[1]-$p1[1])*0.12-11) 10 '#000000' $true } }
function Actor($name,$x,$y){ $p=Pn '#000000' 1.5; $g=$script:g; $g.DrawEllipse($p,($x-11),($y-30),22,22); $g.DrawLine($p,$x,($y-8),$x,($y+22)); $g.DrawLine($p,($x-20),($y+2),($x+20),($y+2)); $g.DrawLine($p,$x,($y+22),($x-16),($y+44)); $g.DrawLine($p,$x,($y+22),($x+16),($y+44)); Txt $name $x ($y+60) 10; Nd 'r' $x ($y+2) 22 30 }
function UC($t,$x,$y,$rx=105,$ry=32){ $script:g.FillEllipse((Br '#B4F0FF'),($x-$rx),($y-$ry),(2*$rx),(2*$ry)); $script:g.DrawEllipse((Pn),($x-$rx),($y-$ry),(2*$rx),(2*$ry)); Txt $t $x $y 10; Nd 'e' $x $y $rx $ry }
function Save($name){ $script:bmp.Save("$out\$name",[Drawing.Imaging.ImageFormat]::Png); $script:g.Dispose(); $script:bmp.Dispose() }

# ============ CASOS DE USO ============
NewC 1100 700; $g=$script:g
TxtL 'Diagrama de casos de uso - EcoPaso' 20 25 14 '#000000' $true
Header 'DCU ECOPASO MATA'
$g.FillRectangle((Br '#FFFFC8'),230,90,640,580); $g.DrawRectangle((Pn),230,90,640,580); Txt 'Sistema EcoPaso (tienda en línea)' 550 108 10 '#000000' $true
$vis=Actor 'Visitante' 90 230; $cli=Actor 'Cliente' 90 520; $adm=Actor 'Administrador' 1000 400
$u1=Nd 'e' 370 160 105 32; $u2=Nd 'e' 370 250 105 32; $u3=Nd 'e' 370 340 105 32; $u4=Nd 'e' 370 450 105 32; $u5=Nd 'e' 370 560 105 32
$u6=Nd 'e' 730 210 105 32; $u7=Nd 'e' 730 360 105 32; $u8=Nd 'e' 730 490 105 32
Ln $vis $u1 $false $true; Ln $vis $u2 $false $true; Ln $vis $u3 $false $true
Ln $cli $u4 $false $true; Ln $cli $u5 $false $true; Ln $cli $vis $false $true 'hereda' '' '' -12
Ln $adm $u7 $false $true; Ln $adm $u8 $false $true
Ln $u6 $u1 $true $true '<<extend>>' '' '' -10; Ln $u2 $u1 $true $true '' '' '' 0
Ln $u5 $u4 $true $true '<<include>>' '' '' 0; Ln $u7 $u8 $true $true '<<include>>' '' '' 0
$null=UC 'Ver catálogo' 370 160; $null=UC 'Filtrar por categoría' 370 250; $null=UC 'Registrarse / Iniciar sesión' 370 340; $null=UC 'Agregar al carrito' 370 450; $null=UC 'Comprar ahora' 370 560
$null=UC 'Consultar disponibilidad' 730 210; $null=UC 'Gestionar productos' 730 360; $null=UC 'Actualizar inventario' 730 490
Save 'casos_de_uso.png'

# ============ CLASES ============
function Klass($name,$attrs,$meths,$x,$y,$w){
  $h=26+[math]::Max(1,$attrs.Count)*17+8+[math]::Max(1,$meths.Count)*17+8; $g=$script:g
  $g.FillRectangle((Br '#FFFFC8'),$x,$y,$w,$h); $g.DrawRectangle((Pn '#000000' 1.5),$x,$y,$w,$h)
  Txt $name ($x+$w/2) ($y+13) 11 '#000000' $true
  $ya=$y+26; $g.DrawLine((Pn),$x,$ya,($x+$w),$ya)
  $i=0; foreach($a in $attrs){ TxtL $a ($x+6) ($ya+12+17*$i) 9; $i++ }
  $yb=$ya+[math]::Max(1,$attrs.Count)*17+8; $g.DrawLine((Pn),$x,$yb,($x+$w),$yb)
  $i=0; foreach($m in $meths){ TxtL $m ($x+6) ($yb+12+17*$i) 9; $i++ }
  Nd 'r' ($x+$w/2) ($y+$h/2) ($w/2) ($h/2) }
NewC 1250 820; $g=$script:g
TxtL 'Diagrama de clases - EcoPaso' 20 25 14 '#000000' $true
Header 'DC ECOPASO MATA'
$cat=Klass 'Categoria' @('-id : int','-nombre : String') @('+getNombre() : String') 40 130 220
$pro=Klass 'Producto' @('-id : int','-nombre : String','-descripcion : String','-precio : double','-stock : int','-imagen : String') @('+getEstado() : String','+getEtiqueta() : String') 440 110 270
$det=Klass 'DetallePedido' @('-cantidad : int','-subtotal : double') @('+calcularSubtotal() : double') 930 120 240
$ped=Klass 'Pedido' @('-id : int','-fecha : Date','-total : double','-estado : String') @('+agregarProducto(p : Producto)','+calcularTotal() : double') 930 430 260
$cli=Klass 'Cliente' @('-id : int','-nombre : String','-correo : String','-contraseña : String') @('+registrar() : void','+iniciarSesion() : boolean') 440 470 270
$dao=Klass 'ProductoDAO' @() @('+listar() : List<Producto>','+categorias() : List<String>') 40 480 270
Ln $cat $pro $false $false 'contiene' '1' '*' 
Ln $pro $det $false $false 'aparece en' '1' '*'
Ln $ped $det $false $false 'incluye' '1' '*'
Ln $cli $ped $false $false 'realiza' '1' '*'
Ln $dao $pro $true $true '<<usa>>' '' '' 12
Save 'diagrama_clases.png'

# ============ ENTIDAD RELACION ============
function Ent($name,$attrs,$x,$y,$w){ $h=28+$attrs.Count*18+8; $g=$script:g
  $g.FillRectangle((Br '#FFFFFF'),$x,$y,$w,$h); $g.FillRectangle((Br '#B4F0FF'),$x,$y,$w,28); $g.DrawRectangle((Pn '#000000' 1.5),$x,$y,$w,$h); $g.DrawLine((Pn),$x,($y+28),($x+$w),($y+28))
  Txt $name ($x+$w/2) ($y+14) 11 '#000000' $true; $i=0; foreach($a in $attrs){ TxtL $a ($x+8) ($y+28+13+18*$i) 9; $i++ }
  Nd 'r' ($x+$w/2) ($y+$h/2) ($w/2) ($h/2) }
function Rel($t,$x,$y){ $pts=@((New-Object Drawing.PointF($x,($y-32))),(New-Object Drawing.PointF(($x+62),$y)),(New-Object Drawing.PointF($x,($y+32))),(New-Object Drawing.PointF(($x-62),$y))); $script:g.FillPolygon((Br '#FFFFC8'),$pts); $script:g.DrawPolygon((Pn '#000000' 1.3),$pts); Txt $t $x $y 9; Nd 'e' $x $y 62 32 }
NewC 1250 780; $g=$script:g
TxtL 'Diagrama entidad-relación - EcoPaso' 20 25 14 '#000000' $true
Header 'DER ECOPASO MATA'
$eC=Ent 'CATEGORIA' @('PK  id : INT','nombre : VARCHAR(50)') 30 130 230
$eP=Ent 'PRODUCTO' @('PK  id : INT','nombre : VARCHAR(100)','descripcion : VARCHAR(255)','precio : DECIMAL(10,2)','stock : INT','FK  categoria_id : INT') 450 100 270
$eD=Ent 'DETALLE_PEDIDO' @('PK  id : INT','FK  pedido_id : INT','FK  producto_id : INT','cantidad : INT') 950 120 260
$eCl=Ent 'CLIENTE' @('PK  id : INT','nombre : VARCHAR(100)','correo : VARCHAR(100)','contraseña : VARCHAR(100)') 450 480 270
$ePe=Ent 'PEDIDO' @('PK  id : INT','fecha : DATE','total : DECIMAL(10,2)','FK  cliente_id : INT') 950 480 260
$r1=Rel 'contiene' 345 190; $r2=Rel 'aparece en' 835 210; $r3=Rel 'incluye' 1080 360; $r4=Rel 'realiza' 835 570
Ln $eC $r1; Ln $r1 $eP $false $false '' '' 'N'; Ln $eC $r1 $false $false '' '1' ''
Ln $eP $r2 $false $false '' '1' ''; Ln $r2 $eD $false $false '' 'N' ''
Ln $ePe $r3 $false $false '' '1' ''; Ln $r3 $eD $false $false '' 'N' ''
Ln $eCl $r4 $false $false '' '1' ''; Ln $r4 $ePe $false $false '' 'N' ''
Save 'entidad_relacion.png'

# ============ WIREFRAMES ============
function Bx($x,$y,$w,$h,$fill='#E6E6E6',$t='',$sz=9){ $script:g.FillRectangle((Br $fill),$x,$y,$w,$h); $script:g.DrawRectangle((Pn '#666666' 1.2),$x,$y,$w,$h); if($t){Txt $t ($x+$w/2) ($y+$h/2) $sz '#333333' $true} }
function Img($x,$y,$w,$h){ Bx $x $y $w $h '#D9D9D9'; $p=Pn '#999999' 1; $script:g.DrawLine($p,$x,$y,($x+$w),($y+$h)); $script:g.DrawLine($p,($x+$w),$y,$x,($y+$h)) }
function Lines($x,$y,$w,$n){ for($i=0;$i -lt $n;$i++){ $ww=$w; if($i -eq $n-1){$ww=$w*0.6}; $script:g.FillRectangle((Br '#BFBFBF'),$x,($y+$i*14),$ww,7) } }
function Note($t,$x,$y){ TxtL $t $x $y 9 '#C00000' $true }
NewC 1400 1130; $g=$script:g
TxtL 'Wireframe - Página principal (escritorio)' 20 20 13 '#000000' $true
$g.DrawRectangle((Pn '#333333' 2),60,50,1000,1030)
Bx 60 50 1000 60 '#CFCFCF'; Bx 80 62 110 36 '#9E9E9E' 'LOGO'; Bx 760 70 60 20 '#BFBFBF' 'Inicio'; Bx 835 70 70 20 '#BFBFBF' 'Running'; Bx 920 70 60 20 '#BFBFBF' 'Carrito'
Note '1. Encabezado / navegación' 1070 80
Img 60 110 1000 260; Bx 90 160 280 24 '#8C8C8C' 'Título del banner' 10; Lines 90 205 300 3; Bx 90 270 150 40 '#6E6E6E' 'COMPRAR AHORA' 9
Note '2. Banner principal (Hero)' 1070 240
Bx 60 370 1000 50 '#F2F2F2'; Bx 85 383 90 24 '#BFBFBF' 'Todos'; Bx 190 383 90 24 '#BFBFBF' 'Running'; Bx 295 383 90 24 '#BFBFBF' 'Urbano'; Bx 400 383 90 24 '#BFBFBF' 'Trekking'
Note '3. Barra de categorías' 1070 395
for($r=0;$r -lt 2;$r++){ for($c=0;$c -lt 3;$c++){ $x=90+$c*320; $y=450+$r*290
  Bx $x $y 290 270 '#FFFFFF'; Img ($x+8) ($y+8) 274 130; Bx ($x+12) ($y+148) 140 12 '#9E9E9E'; Lines ($x+12) ($y+170) 250 1; Bx ($x+12) ($y+190) 120 18 '#D0E8D0' '● Disponible' 8; Bx ($x+12) ($y+222) 266 34 '#6E6E6E' 'COMPRAR AHORA' 9 } }
Note '4. Cuadrícula de productos' 1070 700
Note '(foto, nombre, precio, estado, botón)' 1070 720
Bx 60 1050 1000 30 '#CFCFCF' 'Pie de página' 9; Note '5. Footer' 1070 1065
Save 'wireframe_escritorio.png'

NewC 460 1250; $g=$script:g
TxtL 'Wireframe - Móvil' 20 20 13 '#000000' $true
$g.DrawRectangle((Pn '#333333' 2),40,50,380,1170)
Bx 40 50 380 56 '#CFCFCF'; Bx 55 62 80 32 '#9E9E9E' 'LOGO'; Bx 360 68 40 20 '#BFBFBF' '☰'
Img 40 106 380 200; Bx 60 190 180 20 '#8C8C8C' 'Título' 9; Bx 60 250 130 34 '#6E6E6E' 'COMPRAR AHORA' 8
Bx 40 306 380 44 '#F2F2F2'; Bx 52 316 60 24 '#BFBFBF' 'Todos' 8; Bx 120 316 70 24 '#BFBFBF' 'Running' 8; Bx 198 316 60 24 '#BFBFBF' 'Urbano' 8; Bx 266 316 70 24 '#BFBFBF' 'Trekking' 8
for($i=0;$i -lt 3;$i++){ $y=370+$i*270; Bx 60 $y 340 250 '#FFFFFF'; Img 68 ($y+8) 324 110; Bx 76 ($y+128) 140 12 '#9E9E9E'; Lines 76 ($y+148) 280 1; Bx 76 ($y+166) 120 18 '#D0E8D0' '● Disponible' 8; Bx 76 ($y+196) 308 38 '#6E6E6E' 'COMPRAR AHORA' 9 }
Bx 40 1180 380 40 '#CFCFCF' 'Pie de página' 9
Save 'wireframe_movil.png'