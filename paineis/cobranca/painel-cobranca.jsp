<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
  <%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c" %>
    <%@ taglib uri="/WEB-INF/tld/sankhyaUtil.tld" prefix="snk" %>
      <!DOCTYPE html>
      <html lang="pt-BR">

      <head>
        <meta charset="UTF-8">
        <title>Cobrança</title>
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
            grid-template-columns: 1fr 100px 100px 130px auto;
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
            SELECT F.NUFIN AS NUFIN,
            F.NUMNOTA AS NUMNOTA,
            F.DESDOBRAMENTO AS PARCELA,
            F.CODPARC AS CODPARC,
            P.NOMEPARC AS CLIENTE,
            P.TELEFONE AS TELEFONE,
            NVL(E.NOMEFANTASIA,TO_CHAR(F.CODEMP)) AS EMPRESA,
            TO_CHAR(F.DTVENC,'DD/MM/YYYY') AS VENCIMENTO,
            TRUNC(SYSDATE) - TRUNC(F.DTVENC) AS ATRASO,
            F.VLRDESDOB AS VALOR
            FROM TGFFIN F
            INNER JOIN TGFPAR P ON P.CODPARC = F.CODPARC
            LEFT JOIN TSIEMP E ON E.CODEMP = F.CODEMP
            WHERE F.RECDESP = 1
            AND F.PROVISAO = 'N'
            AND F.DHBAIXA IS NULL
            AND TRUNC(F.DTVENC) <= TRUNC(SYSDATE) + 7 ORDER BY F.DTVENC </snk:query>
        </c:catch>
        <c:catch var="erroB">
          <snk:query var="b" dataSource="MGEDS">
            SELECT TO_CHAR(TRUNC(F.DHBAIXA,'MM'),'MM/YYYY') AS MES,
            SUM(F.VLRBAIXA) AS VALOR
            FROM TGFFIN F
            WHERE F.RECDESP = 1
            AND F.PROVISAO = 'N'
            AND F.DHBAIXA >= ADD_MONTHS(TRUNC(SYSDATE,'MM'),-5)
            GROUP BY TRUNC(F.DHBAIXA,'MM')
            ORDER BY TRUNC(F.DHBAIXA,'MM')
          </snk:query>
        </c:catch>

        <div class="topo">
          <h1>Cobrança</h1><input type="search" id="busca" placeholder="Buscar cliente ou nota">
        </div>
        <div class="abas" id="abas"></div>
        <c:if test="${not empty erro}">
          <div class="erro">Não foi possível consultar os títulos:
            <c:out value="${erro}" />
          </div>
        </c:if>

        <table id="dados" hidden>
          <tbody>
            <c:forEach items="${q.rows}" var="r">
              <tr>
                <td>
                  <c:out value="${r.NUFIN}" />
                </td>
                <td>
                  <c:out value="${r.NUMNOTA}" />
                </td>
                <td>
                  <c:out value="${r.PARCELA}" />
                </td>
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
                  <c:out value="${r.EMPRESA}" />
                </td>
                <td>
                  <c:out value="${r.VENCIMENTO}" />
                </td>
                <td>
                  <c:out value="${r.ATRASO}" />
                </td>
                <td>
                  <c:out value="${r.VALOR}" />
                </td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
        <table id="baixas" hidden data-ok="${empty erroB ? 'S' : 'N'}">
          <tbody>
            <c:forEach items="${b.rows}" var="r">
              <tr>
                <td>
                  <c:out value="${r.MES}" />
                </td>
                <td>
                  <c:out value="${r.VALOR}" />
                </td>
              </tr>
            </c:forEach>
          </tbody>
        </table>

        <div id="titulos">
          <div class="cards" id="cards"></div>
          <div class="tipos" id="tipos"></div>
          <div id="lista"></div>
        </div>
        <div class="graficos" id="graficos" hidden></div>

        <script>
          var CAMPOS=['NUFIN','NUMNOTA','PARCELA','CODPARC','CLIENTE','TELEFONE','EMPRESA','VENCIMENTO','ATRASO','VALOR'];
function linhas(id){
  return Array.prototype.slice.call(document.querySelectorAll('#'+id+' tbody tr'));
  }

var DADOS=linhas('dados').map(function(tr){
  var o={};Array.prototype.forEach.call(tr.cells,function(td,i){o[CAMPOS[i]]=td.textContent.trim();});
  o.ATRASO=parseInt(o.ATRASO,10)||0;o.VALOR=parseFloat(o.VALOR)||0;
  return o;
});

var CARDS=[['V','Vencido',function(o){
  return o.ATRASO>0;}],['H','Vence hoje',function(o){
    return o.ATRASO===0;}],['S','Vence nos próximos 7 dias',function(o){
      return o.ATRASO<0;}]];


var estado={card:0,empresa:'',aberto:'',aba:0};
function $(id){
  return document.getElementById(id);
  }

function el(tag,texto,classe){
  var e=document.createElement(tag);if(texto!==undefined)e.textContent=texto;if(classe)e.className=classe;if(tag==='button')e.type='button';return e;
  }

function reais(v){
  return v.toLocaleString('pt-BR',{style:'currency',currency:'BRL'});
  }

function soma(l){
  return l.reduce(function(s,o){
    return s+o.VALOR;},0);
}
function qtd(n,um,varios){
  return n+' '+(n===1?um:varios);
  }

function filtrados(){
  var t=$('busca').value.toLowerCase();
  return DADOS.filter(function(o){
    return (!estado.empresa||o.EMPRESA===estado.empresa)&&(!t||(o.CLIENTE+' '+o.NUMNOTA+' '+o.NUFIN).toLowerCase().indexOf(t)>=0);});
}

function clientes(lista){
  var m={},r=[];
  lista.forEach(
    function(o){
    var c=m[o.CODPARC];
    if(!c){c=m[o.CODPARC]={cod:o.CODPARC,nome:o.CLIENTE,fone:o.TELEFONE,titulos:[],total:0,atraso:o.ATRASO};r.push(c);}
    c.titulos.push(o);c.total+=o.VALOR;c.atraso=Math.max(c.atraso,o.ATRASO);
  });

  return r;
}

function abrir(n){if(typeof openApp==='function')openApp('br.com.sankhya.fin.cad.movimentacaoFinanceira',{NUFIN:parseInt(n,10)});
}

function desenhaTitulos(base){
  $('cards').textContent='';

  CARDS.forEach(function(c,i){
    var l=base.filter(c[2]),x=el('button',c[1],'card'+(estado.card===i?' on':''));
    x.appendChild(el('b',reais(soma(l))));
    x.appendChild(el('small',qtd(l.length,'título','títulos')));
    x.onclick=function(){estado.card=i;estado.aberto='';desenha();};
    $('cards').appendChild(x);
  });

  var lista=$('lista');lista.textContent='';

  var cs=clientes(base.filter(CARDS[estado.card][2])).sort(
    function(a,b){
      return b.atraso-a.atraso||b.total-a.total;});
  cs.forEach(function(c){
    var item=el('div',undefined,'item'),l=el('button',undefined,'linha'),q=el('span',undefined,'quem');
    q.appendChild(el('b',c.nome));
    q.appendChild(el('span',qtd(c.titulos.length,'título','títulos'),'sub'));
    l.appendChild(q);
    if(c.atraso>0)l.appendChild(el('span',qtd(c.atraso,'dia','dias'),'dias'+(c.atraso>30?' velho':'')));
    l.appendChild(el('span',reais(c.total),'valor'));
    l.onclick=function(){estado.aberto=estado.aberto===c.cod?'':c.cod;desenha();};
    item.appendChild(l);
    if(estado.aberto===c.cod){
      item.appendChild(el('div','Telefone: '+(c.fone||'não cadastrado'),'fone'));
      c.titulos.forEach(function(o){
        var t=el('div',undefined,'tit');
        t.appendChild(el('span',(o.NUMNOTA&&o.NUMNOTA!=='0'?'Nota '+o.NUMNOTA:'Título '+o.NUFIN)+(o.PARCELA&&o.PARCELA!=='0'?' · parcela '+o.PARCELA:'')+' · '+o.EMPRESA));
        t.appendChild(el('span',o.VENCIMENTO));
        t.appendChild(el('span',o.ATRASO>0?qtd(o.ATRASO,'dia','dias'):''));
        t.appendChild(el('span',reais(o.VALOR),'valor'));
        var x=el('button','Abrir título');x.onclick=function(){abrir(o.NUFIN);};
        t.appendChild(x);item.appendChild(t);
      });
    }
    lista.appendChild(item);
  });
  if(!cs.length)lista.appendChild(el('div','Nenhum título aqui.','vazio'));
}
function grafico(titulo,destaque,pares){
  var g=el('div',undefined,'graf');g.appendChild(el('h2',titulo));
  if(destaque)g.appendChild(el('div',destaque,'num'));
  var max=Math.max.apply(null,pares.map(function(p){
    return p[1];}).concat([1]));
  pares.forEach(function(p){
    var b=el('div',undefined,'barra'),t=el('div',undefined,'trilho'),f=el('div');
    f.style.width=(Math.max(p[1],0)*100/max)+'%';t.appendChild(f);
    b.appendChild(el('span',p[0]));b.appendChild(t);b.appendChild(el('span',reais(p[1])));
    g.appendChild(b);
  });
  if(!pares.length)g.appendChild(el('div','Sem dados no período.','vazio'));
  return g;
}
function desenhaGraficos(base){
  var venc=base.filter(CARDS[0][2]),g=$('graficos');g.textContent='';
  var faixas=[['Até 30 dias',1,30],['31 a 90 dias',31,90],['91 a 180 dias',91,180],['181 a 365 dias',181,365],['Mais de 1 ano',366,1e9]];
  g.appendChild(grafico('Vencido por tempo de atraso',reais(soma(venc)),faixas.map(
    function(f){
      return [f[0],soma(venc.filter(function(o){
        return o.ATRASO>=f[1]&&o.ATRASO<=f[2];}))];})));

  var top=clientes(venc).sort(
    function(a,b){
    return b.total-a.total;}).slice(0,8);

  g.appendChild(grafico('Maiores devedores','',top.map(
    function(c){
      return [c.nome,c.total];})));
  if($('baixas').getAttribute('data-ok')==='S'){
    g.appendChild(grafico('Recebido por mês (todas as empresas)','',linhas('baixas').map(
      function(tr){
        return [tr.cells[0].textContent.trim(),parseFloat(tr.cells[1].textContent)||0];})));
  }
}
function botoes(id,nomes,atual,escolhe){
  $(id).textContent='';
  nomes.forEach(
    function(n){
      var x=el('button',n[1],atual===n[0]?'on':'');x.onclick=function(
      ){escolhe(n[0]);desenha();};$(id).appendChild(x);});
}

function desenha(){
  var base=filtrados();
  botoes('abas',[[0,'Títulos'],[1,'Gráficos']],estado.aba,function(v){estado.aba=v;});

  var emp=DADOS.map(
    function(o){
      return o.EMPRESA;}).filter(
        function(v,i,a){
          return a.indexOf(v)===i;}).sort();

  botoes('tipos',emp.length>1?[['','Todas as empresas']].concat(emp.map(
    function(e){
      return [e,e];})):[],estado.empresa,function(v){estado.empresa=v;});
  $('titulos').hidden=estado.aba!==0;$('graficos').hidden=estado.aba!==1;
  if(estado.aba===0)desenhaTitulos(base);
  else desenhaGraficos(base);
}
$('busca').oninput=desenha;
desenha();
        </script>
      </body>

      </html>