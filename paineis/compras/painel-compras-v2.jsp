<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
  <%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c" %>
    <%@ taglib uri="/WEB-INF/tld/sankhyaUtil.tld" prefix="snk" %>
      <!DOCTYPE html>
      <html lang="pt-BR">

      <head>
        <meta charset="UTF-8">
        <title>Compras e reposição</title>
        <snk:load />
        <style>
          * {
            box-sizing: border-box
          }

          body {
            font-family: Roboto, Arial, sans-serif;
            margin: 0;
            padding: 20px;
            background: #f5f7fa;
            color: #1f2933;
            font-size: 14px
          }

          .topo {
            padding-right: 44px;
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 16px
          }

          h1 {
            font-size: 20px;
            margin: 0
          }

          #busca {
            width: 280px;
            max-width: 100%;
            padding: 9px 12px;
            border: 1px solid #d3d9e0;
            border-radius: 8px;
            font-size: 14px
          }

          .cards {
            display: flex;
            gap: 12px;
            margin-bottom: 16px
          }

          .card {
            flex: 1;
            border: 2px solid transparent;
            background: #fff;
            border-radius: 10px;
            padding: 12px 16px;
            text-align: left;
            cursor: pointer;
            font: inherit;
            color: #616e7c
          }

          .card b {
            display: block;
            font-size: 28px;
            color: #1f2933
          }

          .card.on {
            border-color: #2f80ed;
            background: #eef5ff
          }

          .tipos {
            display: flex;
            flex-wrap: wrap;
            gap: 6px;
            margin-bottom: 12px
          }

          .tipos button {
            border: 1px solid #d3d9e0;
            background: #fff;
            border-radius: 16px;
            padding: 6px 14px;
            cursor: pointer;
            font: inherit
          }

          .tipos button.on {
            background: #1f2933;
            border-color: #1f2933;
            color: #fff
          }

          .item {
            background: #fff;
            border-radius: 10px;
            margin-bottom: 8px
          }

          .linha {
            display: flex;
            width: 100%;
            gap: 16px;
            align-items: center;
            border: 0;
            background: none;
            padding: 12px 16px;
            text-align: left;
            cursor: pointer;
            font: inherit;
            color: inherit
          }

          .quem {
            flex: 1;
            min-width: 0
          }

          .quem b {
            display: block
          }

          .sub {
            color: #616e7c;
            font-size: 13px
          }

          .valor {
            width: 150px;
            text-align: right;
            font-weight: bold
          }

          .tit .valor {
            width: auto
          }

          .card small {
            display: block;
            font-size: 13px
          }

          .tit {
            display: grid;
            grid-template-columns: 1fr 100px 130px auto;
            gap: 12px;
            align-items: center;
            padding: 8px 16px;
            border-top: 1px solid #eef1f4;
            font-size: 13px
          }

          .tit button {
            border: 1px solid #d3d9e0;
            background: #fff;
            border-radius: 8px;
            padding: 4px 10px;
            cursor: pointer;
            font: inherit
          }

          .linha .comprar {
            width: 170px
          }

          .linha .conferir {
            width: 140px;
            background: #fff4d6;
            color: #7a5200;
            font-weight: bold
          }

          .fone {
            padding: 8px 16px;
            border-top: 1px solid #eef1f4;
            color: #616e7c
          }

          .dias {
            width: 80px;
            text-align: center;
            border-radius: 14px;
            padding: 4px 0;
            background: #eef1f4;
            font-size: 13px
          }

          .dias.velho {
            background: #fdecea;
            color: #a61b1b;
            font-weight: bold
          }

          .det {
            border-top: 1px solid #eef1f4;
            padding: 12px 16px;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 10px
          }

          .det .todo {
            grid-column: 1/-1;
            white-space: pre-wrap
          }

          .det span {
            display: block;
            color: #616e7c;
            font-size: 12px
          }

          .vazio {
            text-align: center;
            color: #616e7c;
            padding: 30px
          }

          .abas {
            display: flex;
            gap: 4px;
            border-bottom: 1px solid #d3d9e0;
            margin-bottom: 16px
          }

          .abas button {
            border: 0;
            background: none;
            padding: 8px 14px;
            cursor: pointer;
            font: inherit;
            color: #616e7c;
            border-bottom: 3px solid transparent
          }

          .abas button.on {
            color: #1f2933;
            font-weight: bold;
            border-bottom-color: #2f80ed
          }

          .graficos {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
            gap: 12px
          }

          .graf {
            background: #fff;
            border-radius: 10px;
            padding: 16px
          }

          .graf h2 {
            font-size: 14px;
            margin: 0;
            color: #616e7c;
            font-weight: normal
          }

          .graf .num {
            font-size: 30px;
            font-weight: bold;
            margin: 4px 0
          }

          .barra {
            display: grid;
            grid-template-columns: 110px 1fr 120px;
            gap: 8px;
            align-items: center;
            margin-top: 10px;
            font-size: 13px
          }

          .trilho {
            background: #eef1f4;
            border-radius: 6px;
            height: 12px
          }

          .trilho div {
            background: #2f80ed;
            border-radius: 6px;
            height: 12px
          }

          .barra span:last-child {
            text-align: right;
            color: #616e7c
          }

          [hidden] {
            display: none !important
          }

          .erro {
            background: #fdecea;
            color: #a61b1b;
            padding: 10px;
            border-radius: 6px
          }

          @media(max-width:600px) {
            .tit {
              grid-template-columns: 1fr 1fr
            }

            .valor {
              width: auto
            }
          }
        </style>
      </head>

      <body>

        <c:catch var="erro">
          <snk:query var="q" dataSource="MGEDS">
            SELECT X.CODPROD AS CODPROD, X.PRODUTO AS PRODUTO, X.GRUPO AS GRUPO, X.UNIDADE AS UNIDADE,
            X.ESTOQUE AS ESTOQUE, X.MINIMO AS MINIMO,
            GREATEST(X.RESERVADO, X.VENDIDO) AS COMPROMETIDO,
            X.RECEBER AS RECEBER
            FROM (
            SELECT P.CODPROD AS CODPROD, P.DESCRPROD AS PRODUTO, G.DESCRGRUPOPROD AS GRUPO, P.CODVOL AS UNIDADE,
            NVL(E.ESTOQUE,0) AS ESTOQUE,
            NVL(E.RESERVADO,0) AS RESERVADO,
            GREATEST(NVL(P.ESTMIN,0), NVL(E.ESTMIN,0)) AS MINIMO,
            NVL(V.QTD,0) AS VENDIDO,
            NVL(O.QTD,0) AS RECEBER
            FROM TGFPRO P
            LEFT JOIN TGFGRU G ON G.CODGRUPOPROD = P.CODGRUPOPROD
            LEFT JOIN (SELECT CODPROD, SUM(ESTOQUE) AS ESTOQUE, SUM(RESERVADO) AS RESERVADO, SUM(ESTMIN) AS ESTMIN
            FROM TGFEST WHERE CODPARC = 0 GROUP BY CODPROD) E ON E.CODPROD = P.CODPROD
            LEFT JOIN (SELECT I.CODPROD, SUM(I.QTDNEG - NVL(I.QTDENTREGUE,0)) AS QTD
            FROM TGFITE I INNER JOIN TGFCAB C ON C.NUNOTA = I.NUNOTA
            WHERE C.TIPMOV = 'P' AND C.PENDENTE = 'S' AND I.PENDENTE = 'S'
            AND I.QTDNEG > NVL(I.QTDENTREGUE,0) GROUP BY I.CODPROD) V ON V.CODPROD = P.CODPROD
            LEFT JOIN (SELECT I.CODPROD, SUM(I.QTDNEG - NVL(I.QTDENTREGUE,0)) AS QTD
            FROM TGFITE I INNER JOIN TGFCAB C ON C.NUNOTA = I.NUNOTA
            WHERE C.TIPMOV = 'O' AND C.PENDENTE = 'S' AND I.PENDENTE = 'S'
            AND I.QTDNEG > NVL(I.QTDENTREGUE,0) GROUP BY I.CODPROD) O ON O.CODPROD = P.CODPROD
            WHERE P.ATIVO = 'S' AND NVL(P.USOPROD,'R') <> 'S'
              ) X
              WHERE X.MINIMO > 0 OR X.VENDIDO > 0 OR X.RESERVADO > 0 OR X.RECEBER > 0 OR X.ESTOQUE < 0 ORDER BY
                X.PRODUTO </snk:query>
        </c:catch>
        <c:catch var="erroB">
          <snk:query var="o" dataSource="MGEDS">
            SELECT I.CODPROD AS CODPROD, C.NUNOTA AS NUNOTA, P.NOMEPARC AS FORNECEDOR,
            TO_CHAR(C.DTNEG,'DD/MM/YYYY') AS DATA,
            I.QTDNEG - NVL(I.QTDENTREGUE,0) AS QTD,
            ROUND((I.QTDNEG - NVL(I.QTDENTREGUE,0)) / NULLIF(I.QTDNEG,0) * (I.VLRTOT - NVL(I.VLRDESC,0)),2) AS VALOR
            FROM TGFITE I
            INNER JOIN TGFCAB C ON C.NUNOTA = I.NUNOTA
            INNER JOIN TGFPAR P ON P.CODPARC = C.CODPARC
            WHERE C.TIPMOV = 'O' AND C.PENDENTE = 'S' AND I.PENDENTE = 'S'
            AND I.QTDNEG > NVL(I.QTDENTREGUE,0)
            ORDER BY C.DTNEG
          </snk:query>
        </c:catch>

        <div class="topo">
          <h1>Compras e reposição</h1><input type="search" id="busca" placeholder="Buscar produto, código ou grupo">
        </div>
        <div class="abas" id="abas"></div>
        <c:if test="${not empty erro}">
          <div class="erro">Não foi possível consultar o estoque:
            <c:out value="${erro}" />
          </div>
        </c:if>
        <c:if test="${not empty erroB}">
          <div class="erro">Não foi possível consultar os pedidos de compra:
            <c:out value="${erroB}" />
          </div>
        </c:if>

        <table id="dados" hidden>
          <tbody>
            <c:forEach items="${q.rows}" var="r">
              <tr>
                <td>
                  <c:out value="${r.CODPROD}" />
                </td>
                <td>
                  <c:out value="${r.PRODUTO}" />
                </td>
                <td>
                  <c:out value="${r.GRUPO}" />
                </td>
                <td>
                  <c:out value="${r.UNIDADE}" />
                </td>
                <td>
                  <c:out value="${r.ESTOQUE}" />
                </td>
                <td>
                  <c:out value="${r.MINIMO}" />
                </td>
                <td>
                  <c:out value="${r.COMPROMETIDO}" />
                </td>
                <td>
                  <c:out value="${r.RECEBER}" />
                </td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
        <table id="compras" hidden>
          <tbody>
            <c:forEach items="${o.rows}" var="r">
              <tr>
                <td>
                  <c:out value="${r.CODPROD}" />
                </td>
                <td>
                  <c:out value="${r.NUNOTA}" />
                </td>
                <td>
                  <c:out value="${r.FORNECEDOR}" />
                </td>
                <td>
                  <c:out value="${r.DATA}" />
                </td>
                <td>
                  <c:out value="${r.QTD}" />
                </td>
                <td>
                  <c:out value="${r.VALOR}" />
                </td>
              </tr>
            </c:forEach>
          </tbody>
        </table>

        <div id="produtos">
          <div class="cards" id="cards"></div>
          <div id="lista"></div>
        </div>
        <div class="graficos" id="graficos" hidden></div>
        <script>


          function $(id){
            return document.getElementById(id);
            }


function el(tag,texto,classe){
  var e=document.createElement(tag);

  if(texto!==undefined)e.textContent=texto;
  if(classe)e.className=classe;
  if(tag==='button')e.type='button';
  return e;}

function le(id,campos){
  return Array.prototype.map.call(document.querySelectorAll('#'+id+' tbody tr'),
  function(tr){
    var o={};Array.prototype.forEach.call(tr.cells,function(td,i){o[campos[i]]=td.textContent.trim();});
    return o;});
    
    }


function num(v){
  return parseFloat(v)||0;
  }

function fmt(v){
  return v.toLocaleString('pt-BR',{maximumFractionDigits:2});
  }

function reais(v){
  return v.toLocaleString('pt-BR',{style:'currency',currency:'BRL'});
  }

var COMPRAS=le('compras',['CODPROD','NUNOTA','FORNECEDOR','DATA','QTD','VALOR']);
var DADOS=le('dados',['CODPROD','PRODUTO','GRUPO','UNIDADE','ESTOQUE','MINIMO','COMPROMETIDO','RECEBER']).map(
  function(o){
  o.ESTOQUE=num(o.ESTOQUE);o.MINIMO=num(o.MINIMO);o.COMPROMETIDO=num(o.COMPROMETIDO);o.RECEBER=num(o.RECEBER);
  o.LIVRE=o.ESTOQUE-o.COMPROMETIDO;
  o.COMPRAR=Math.max(0,o.MINIMO+o.COMPROMETIDO-Math.max(0,o.ESTOQUE)-o.RECEBER);
  return o;
});

var CARDS=[
  ['Em falta',function(o){
    return o.ESTOQUE<0||(o.LIVRE<=0&&(o.MINIMO>0||o.COMPROMETIDO>0));}],
  ['Abaixo do mínimo',function(o){
    return o.LIVRE>0&&o.LIVRE<o.MINIMO;}],
  ['A receber do fornecedor',function(o){
    return o.RECEBER>0;}]
];

var estado={card:0,aberto:'',aba:0,limite:100};
function abrir(n){
  if(typeof openApp==='function')openApp('br.com.sankhya.com.mov.CentralNotas',{NUNOTA:parseInt(n,10)});}

function filtrados(){
  var t=$('busca').value.toLowerCase();
  return DADOS.filter(
    function(o){
      return !t||(o.PRODUTO+' '+o.CODPROD+' '+o.GRUPO).toLowerCase().indexOf(t)>=0;});
}

function campo(rotulo,valor){
  var d=el('div');d.appendChild(el('span',rotulo));d.appendChild(document.createTextNode(valor));return d;
  }

function desenhaLista(base){
  $('cards').textContent='';
  CARDS.forEach(
    function(c,i){
    var n=base.filter(c[1]).length,x=el('button',c[0],'card'+(estado.card===i?' on':''));
    x.appendChild(el('b',String(n)));x.appendChild(el('small',n===1?'produto':'produtos'));
    x.onclick=function(){estado.card=i;estado.aberto='';estado.limite=100;desenha();};
    $('cards').appendChild(x);
  });

  var lista=$('lista');lista.textContent='';
  var l=base.filter(CARDS[estado.card][1]).sort(
    function(a,b){
    return (b.COMPROMETIDO>0)-(a.COMPROMETIDO>0)||(b.COMPRAR>0)-(a.COMPRAR>0)||a.PRODUTO.localeCompare(b.PRODUTO);
  });

  l.slice(0,estado.limite).forEach(
    function(o){
    var item=el('div',undefined,'item'),b=el('button',undefined,'linha'),q=el('span',undefined,'quem');
    q.appendChild(el('b',o.PRODUTO));
    q.appendChild(el('span',o.CODPROD+' · '+o.GRUPO+(o.COMPROMETIDO>0?' · com pedido ou reserva':''),'sub'));
    b.appendChild(q);
    if(o.ESTOQUE<0)b.appendChild(el('span','Conferir estoque','dias conferir'));
    if(o.COMPRAR>0)b.appendChild(el('span','Comprar '+fmt(o.COMPRAR)+' '+o.UNIDADE,'dias velho comprar'));
    else if(o.RECEBER>0)b.appendChild(el('span','Chegando '+fmt(o.RECEBER)+' '+o.UNIDADE,'dias comprar'));
    b.appendChild(el('span',fmt(o.ESTOQUE)+' '+o.UNIDADE,'valor'));
    b.onclick=function(){estado.aberto=estado.aberto===o.CODPROD?'':o.CODPROD;desenha();};
    item.appendChild(b);
    if(estado.aberto===o.CODPROD){
      var d=el('div',undefined,'det');
      d.appendChild(campo('Em estoque',fmt(o.ESTOQUE)));
      d.appendChild(campo('Mínimo',fmt(o.MINIMO)));
      d.appendChild(campo('Comprometido',fmt(o.COMPROMETIDO)));
      d.appendChild(campo('A receber',fmt(o.RECEBER)));
      if(o.ESTOQUE<0)d.appendChild(el('div','Saldo negativo: confira entradas e baixas. Na sugestão de compra ele conta como zero.','todo'));
      item.appendChild(d);
      COMPRAS.filter(
        function(c){
          return c.CODPROD===o.CODPROD;}).forEach(
        function(c){
        var t=el('div',undefined,'tit');
        t.appendChild(el('span','Pedido de compra '+c.NUNOTA+' · '+c.FORNECEDOR));
        t.appendChild(el('span',c.DATA));
        t.appendChild(el('span',fmt(num(c.QTD))+' '+o.UNIDADE));
        var x=el('button','Abrir pedido');x.onclick=function(){abrir(c.NUNOTA);};
        t.appendChild(x);item.appendChild(t);
      });
    }
    lista.appendChild(item);
  });
  if(l.length>estado.limite){
    var m=el('button','Mostrar mais ('+(l.length-estado.limite)+' restantes)','card');
    m.onclick=function(){estado.limite+=100;desenha();};lista.appendChild(m);
  }
  if(!l.length)lista.appendChild(el('div','Nenhum produto aqui.','vazio'));
}
function grafico(titulo,pares,formata){
  var g=el('div',undefined,'graf');g.appendChild(el('h2',titulo));
  var max=Math.max.apply(null,pares.map(
    function(p){
      return p[1];}).concat([1]));
  pares.forEach(
    function(p){
    var b=el('div',undefined,'barra'),t=el('div',undefined,'trilho'),f=el('div');
    f.style.width=(p[1]*100/max)+'%';t.appendChild(f);
    b.appendChild(el('span',p[0]));b.appendChild(t);b.appendChild(el('span',formata(p[1])));
    g.appendChild(b);
  });
  if(!pares.length)g.appendChild(el('div','Sem dados.','vazio'));
  return g;
}
function soma(lista,chave,valor){
  var m={};lista.forEach(
    function(o){m[o[chave]]=(m[o[chave]]||0)+valor(o);});
  return Object.keys(m).map(function(k){
    return [k,m[k]];}).sort(function(a,b){
      return b[1]-a[1];}).slice(0,8);
}
function desenhaGraficos(base){
  var g=$('graficos');g.textContent='';
  var um=function(){
    return 1;},ids={};
  base.forEach(
    function(o){ids[o.CODPROD]=true;});
  g.appendChild(grafico('Produtos em falta por grupo',soma(base.filter(CARDS[0][1]),'GRUPO',um),fmt));
  g.appendChild(grafico('Abaixo do mínimo por grupo',soma(base.filter(CARDS[1][1]),'GRUPO',um),fmt));
  g.appendChild(grafico('A receber por fornecedor',soma(COMPRAS.filter(
    function(c){
      return ids[c.CODPROD];}),'FORNECEDOR',
      function(c){
        return num(c.VALOR);}),reais));
}
function desenha(){
  var base=filtrados();
  $('abas').textContent='';
  ['Produtos','Gráficos'].forEach(
    function(n,i){
      var x=el('button',n,estado.aba===i?'on':'');x.onclick=function(){estado.aba=i;desenha();};$('abas').appendChild(x);});
  $('produtos').hidden=estado.aba!==0;$('graficos').hidden=estado.aba!==1;
  if(estado.aba===0)desenhaLista(base);else desenhaGraficos(base);
}
$('busca').oninput=function(){estado.limite=100;desenha();};
desenha();
        </script>
      </body>

      </html>