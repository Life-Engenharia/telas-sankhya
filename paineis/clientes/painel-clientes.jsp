<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
  <%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c" %>
    <%@ taglib uri="/WEB-INF/tld/sankhyaUtil.tld" prefix="snk" %>
      <!DOCTYPE html>
      <html lang="pt-BR">

      <head>
        <meta charset="UTF-8">
        <title>Clientes parados</title>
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

          .linha .aviso {
            width: auto;
            padding: 4px 10px;
            background: #fff4d6;
            color: #7a5200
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
            SELECT R.CODPARC AS CODPARC, P.NOMEPARC AS CLIENTE, P.TELEFONE AS TELEFONE, P.EMAIL AS EMAIL,
            NVL(V.APELIDO,'Sem vendedor') AS VENDEDOR,
            TO_CHAR(R.ULTIMA,'DD/MM/YYYY') AS ULTIMA,
            TRUNC(SYSDATE) - TRUNC(R.ULTIMA) AS DIAS,
            R.NOTAS AS NOTAS, R.TOTAL AS TOTAL,
            (SELECT COUNT(*) FROM TGFFIN F WHERE F.CODPARC = R.CODPARC AND F.RECDESP = 1 AND F.PROVISAO = 'N'
            AND F.DHBAIXA IS NULL AND F.DTVENC < TRUNC(SYSDATE)) AS VENCIDOS, (SELECT COUNT(*) FROM TGFCAB O WHERE
              O.CODPARC=R.CODPARC AND O.TIPMOV='P' AND O.PENDENTE='S' ) AS PEDIDOS FROM (SELECT C.CODPARC, MAX(C.DTNEG)
              AS ULTIMA, COUNT(*) AS NOTAS, SUM(C.VLRNOTA) AS TOTAL, MAX(C.CODVEND) KEEP (DENSE_RANK LAST ORDER BY
              C.DTNEG, C.NUNOTA) AS CODVEND FROM TGFCAB C WHERE C.TIPMOV='V' AND C.STATUSNOTA='L' AND C.CODPARC> 1
              GROUP BY C.CODPARC) R
              INNER JOIN TGFPAR P ON P.CODPARC = R.CODPARC
              LEFT JOIN TGFVEN V ON V.CODVEND = R.CODVEND
              WHERE TRUNC(SYSDATE) - TRUNC(R.ULTIMA) > 90
              ORDER BY R.TOTAL DESC
          </snk:query>
        </c:catch>
        <c:catch var="erroB">
          <snk:query var="n" dataSource="MGEDS">
            SELECT X.CODPARC AS CODPARC, X.NUNOTA AS NUNOTA, X.NUMNOTA AS NUMNOTA, TO_CHAR(X.DTNEG,'DD/MM/YYYY') AS
            DATA, X.VLRNOTA AS VALOR
            FROM (SELECT C.CODPARC, C.NUNOTA, C.NUMNOTA, C.DTNEG, C.VLRNOTA,
            ROW_NUMBER() OVER (PARTITION BY C.CODPARC ORDER BY C.DTNEG DESC, C.NUNOTA DESC) AS ORDEM,
            MAX(C.DTNEG) OVER (PARTITION BY C.CODPARC) AS ULTIMA
            FROM TGFCAB C
            WHERE C.TIPMOV = 'V' AND C.STATUSNOTA = 'L' AND C.CODPARC > 1) X
            WHERE X.ORDEM <= 5 AND TRUNC(SYSDATE) - TRUNC(X.ULTIMA)> 90
              ORDER BY X.CODPARC, X.ORDEM
          </snk:query>
        </c:catch>

        <div class="topo">
          <h1>Clientes parados</h1><input type="search" id="busca" placeholder="Buscar cliente ou vendedor">
        </div>
        <div class="abas" id="abas"></div>
        <c:if test="${not empty erro}">
          <div class="erro">Não foi possível consultar os clientes:
            <c:out value="${erro}" />
          </div>
        </c:if>
        <c:if test="${not empty erroB}">
          <div class="erro">Não foi possível consultar as últimas notas:
            <c:out value="${erroB}" />
          </div>
        </c:if>

        <table id="dados" hidden>
          <tbody>
            <c:forEach items="${q.rows}" var="r">
              <tr>
                <td>
                  <c:out value="${r.CODPARC}" />
                </td>
                <td>
                  <c:out value="${r.CLIENTE}" />
                </td>
                <td>
                  <c:out value="${r.TELEFONE}" />
                </td>
                <td>
                  <c:out value="${r.EMAIL}" />
                </td>
                <td>
                  <c:out value="${r.VENDEDOR}" />
                </td>
                <td>
                  <c:out value="${r.ULTIMA}" />
                </td>
                <td>
                  <c:out value="${r.DIAS}" />
                </td>
                <td>
                  <c:out value="${r.NOTAS}" />
                </td>
                <td>
                  <c:out value="${r.TOTAL}" />
                </td>
                <td>
                  <c:out value="${r.VENCIDOS}" />
                </td>
                <td>
                  <c:out value="${r.PEDIDOS}" />
                </td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
        <table id="notas" hidden>
          <tbody>
            <c:forEach items="${n.rows}" var="r">
              <tr>
                <td>
                  <c:out value="${r.CODPARC}" />
                </td>
                <td>
                  <c:out value="${r.NUNOTA}" />
                </td>
                <td>
                  <c:out value="${r.NUMNOTA}" />
                </td>
                <td>
                  <c:out value="${r.DATA}" />
                </td>
                <td>
                  <c:out value="${r.VALOR}" />
                </td>
              </tr>
            </c:forEach>
          </tbody>
        </table>

        <div id="clientes">
          <div class="cards" id="cards"></div>
          <div id="lista"></div>
        </div>
        <div class="graficos" id="graficos" hidden></div>
        <script>

          function $(id){return document.getElementById(id);}
function el(tag,texto,classe){
  var e=document.createElement(tag);
  if(texto!==undefined)e.textContent=texto;
  if(classe)e.className=classe;
  if(tag==='button')e.type='button';
  return e;
  }

function le(id,campos){
  return Array.prototype.map.call(document.querySelectorAll('#'+id+' tbody tr'),

  function(tr){
    var o={};Array.prototype.forEach.call(tr.cells,function(td,i){o[campos[i]]=td.textContent.trim();});
    return o;});
    }

function num(v){
  return parseFloat(v)||0;
  }

function reais(v){
  return v.toLocaleString('pt-BR',{style:'currency',currency:'BRL'});}

function qtd(n,um,varios){
  return n+' '+(n===1?um:varios);
  }

var NOTAS=le('notas',['CODPARC','NUNOTA','NUMNOTA','DATA','VALOR']);
var DADOS=le('dados',['CODPARC','CLIENTE','TELEFONE','EMAIL','VENDEDOR','ULTIMA','DIAS',
'NOTAS','TOTAL','VENCIDOS','PEDIDOS']).map(
  function(o){o.DIAS=num(o.DIAS);o.NOTAS=num(o.NOTAS);o.TOTAL=num(o.TOTAL);o.VENCIDOS=num(o.VENCIDOS);o.PEDIDOS=num(o.PEDIDOS);
  return o;});

var CARDS=[['3 a 6 meses sem comprar',91,180],['6 meses a 1 ano',181,365],['Mais de 1 ano',366,1e9]];

var estado={card:-1,aberto:'',aba:0};
function faixa(l,c){
  return l.filter(
    function(o){
    return o.DIAS>=c[1]&&o.DIAS<=c[2];});
    }

function soma(l){
  return l.reduce(
    function(s,o){
    return s+o.TOTAL;},0);
    }

function abrir(n){if(typeof openApp==='function')openApp('br.com.sankhya.com.mov.CentralNotas',{NUNOTA:parseInt(n,10)});}

function filtrados(){
  var t=$('busca').value.toLowerCase();
  return DADOS.filter(
    function(o){
    return !t||(o.CLIENTE+' '+o.VENDEDOR).toLowerCase().indexOf(t)>=0;});
}

function campo(rotulo,valor){
  var d=el('div');d.appendChild(el('span',rotulo));d.appendChild(document.createTextNode(valor));return d;
  }

function desenhaLista(base){
  $('cards').textContent='';


  CARDS.forEach(function(c,i){
    var l=faixa(base,c),x=el('button',c[0],'card'+(estado.card===i?' on':''));
    x.appendChild(el('b',String(l.length)));
    x.appendChild(el('small','já compraram '+reais(soma(l))));
    x.onclick=function(){estado.card=estado.card===i?-1:i;estado.aberto='';desenha();};
    $('cards').appendChild(x);
  });


  var lista=$('lista');lista.textContent='';
  var l=(estado.card<0?base:faixa(base,CARDS[estado.card])).slice().sort(
    function(a,b){
    return b.TOTAL-a.TOTAL;});

  l.forEach(function(o){
    var item=el('div',undefined,'item'),b=el('button',undefined,'linha'),q=el('span',undefined,'quem');
    q.appendChild(el('b',o.CLIENTE));
    q.appendChild(el('span','Última compra em '+o.ULTIMA+' · '+o.VENDEDOR,'sub'));
    b.appendChild(q);
    if(o.VENCIDOS>0)b.appendChild(el('span','Deve títulos','dias aviso'));
    b.appendChild(el('span',qtd(o.DIAS,'dia','dias'),'dias'));
    b.appendChild(el('span',reais(o.TOTAL),'valor'));
    b.onclick=function(){estado.aberto=estado.aberto===o.CODPARC?'':o.CODPARC;desenha();};
    item.appendChild(b);
    if(estado.aberto===o.CODPARC){
      var d=el('div',undefined,'det');
      d.appendChild(campo('Telefone',o.TELEFONE||'Não cadastrado'));
      d.appendChild(campo('E-mail',o.EMAIL||'Não cadastrado'));
      d.appendChild(campo('Notas emitidas',String(o.NOTAS)));
      d.appendChild(campo('Média por nota',reais(o.NOTAS?o.TOTAL/o.NOTAS:0)));
      d.appendChild(campo('Títulos vencidos',String(o.VENCIDOS)));
      d.appendChild(campo('Pedidos em aberto',String(o.PEDIDOS)));
      item.appendChild(d);

      NOTAS.filter(function(n){
        return n.CODPARC===o.CODPARC;}).forEach(
          function(n){
        var t=el('div',undefined,'tit');

        t.appendChild(el('span',n.NUMNOTA&&n.NUMNOTA!=='0'?'Nota '+n.NUMNOTA:'Lançamento '+n.NUNOTA));
        t.appendChild(el('span',n.DATA));
        t.appendChild(el('span',reais(num(n.VALOR)),'valor'));
        var x=el('button','Abrir nota');x.onclick=function(){abrir(n.NUNOTA);};
        t.appendChild(x);item.appendChild(t);
      });
    }
    lista.appendChild(item);
  });
  if(!l.length)lista.appendChild(el('div','Nenhum cliente aqui.','vazio'));
}
function grafico(titulo,pares){
  var g=el('div',undefined,'graf');g.appendChild(el('h2',titulo));
  var max=Math.max.apply(null,pares.map(
    function(p){
    return p[1];}).concat([1]));

  pares.forEach(function(p){
    var b=el('div',undefined,'barra'),t=el('div',undefined,'trilho'),f=el('div');
    f.style.width=(Math.max(p[1],0)*100/max)+'%';t.appendChild(f);
    b.appendChild(el('span',p[0]));b.appendChild(t);b.appendChild(el('span',reais(p[1])));
    g.appendChild(b);
  });
  if(!pares.length)g.appendChild(el('div','Sem dados.','vazio'));
  return g;
}
function desenhaGraficos(base){
  var g=$('graficos');g.textContent='';
  g.appendChild(grafico('Histórico por tempo parado',CARDS.map(
    function(c){
    return [c[0],soma(faixa(base,c))];})));

  g.appendChild(grafico('Maiores clientes parados',base.slice().sort(
    function(a,b){
    return b.TOTAL-a.TOTAL;}).slice(0,8).map(function(o){
      return [o.CLIENTE,o.TOTAL];})));

  var m={};base.forEach(function(o){m[o.VENDEDOR]=(m[o.VENDEDOR]||0)+o.TOTAL;});
  g.appendChild(grafico('Por vendedor da última venda',Object.keys(m).map(
    function(k){
    return [k,m[k]];}).sort(function(a,b){
      return b[1]-a[1];}).slice(0,8)));
}
function desenha(){
  var base=filtrados();
  $('abas').textContent='';
  ['Clientes','Gráficos'].forEach(function(n,i){
    var x=el('button',n,estado.aba===i?'on':'');x.onclick=function(){estado.aba=i;desenha();};$('abas').appendChild(x);});
  $('clientes').hidden=estado.aba!==0;$('graficos').hidden=estado.aba!==1;
  if(estado.aba===0)desenhaLista(base);
  else desenhaGraficos(base);
}
$('busca').oninput=desenha;
desenha();
        </script>
      </body>

      </html>