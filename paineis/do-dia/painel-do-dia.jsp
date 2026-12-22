<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
  <%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c" %>
    <%@ taglib uri="/WEB-INF/tld/sankhyaUtil.tld" prefix="snk" %>
      <!DOCTYPE html>
      <html lang="pt-BR">

      <head>
        <meta charset="UTF-8">
        <title>Painel do dia</title>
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

          .bloco .linha {
            padding: 16px
          }

          .num {
            width: 200px;
            text-align: right;
            font-weight: bold;
            font-size: 20px
          }

          .tit {
            grid-template-columns: 1fr 160px 140px
          }

          .tit span:nth-child(2),
          .tit span:nth-child(3) {
            text-align: right
          }

          .tit button {
            justify-self: end
          }

          .tit.botao {
            grid-template-columns: 1fr 100px 140px 160px
          }

          @media(max-width:600px) {

            .tit,
            .tit.botao {
              grid-template-columns: 1fr 1fr
            }

            .num {
              width: auto;
              font-size: 16px
            }
          }
        </style>
      </head>

      <body>

        <c:catch var="erro_cob">
          <snk:query var="q_cob" dataSource="MGEDS">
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
        <c:catch var="erro_ped">
          <snk:query var="q_ped" dataSource="MGEDS">
            SELECT C.NUNOTA AS NUNOTA,
            C.NUMNOTA AS NUMNOTA,
            C.STATUSNOTA AS STATUSNOTA,
            C.CODPARC AS CODPARC,
            P.NOMEPARC AS CLIENTE,
            NVL(V.APELIDO,'Sem vendedor') AS VENDEDOR,
            NVL(E.NOMEFANTASIA,TO_CHAR(C.CODEMP)) AS EMPRESA,
            TO_CHAR(C.DTNEG,'DD/MM/YYYY') AS DATA,
            TRUNC(SYSDATE) - TRUNC(C.DTNEG) AS DIAS,
            PR.DESCRPROD AS PRODUTO,
            I.CODVOL AS UNIDADE,
            I.QTDNEG - NVL(I.QTDENTREGUE,0) AS QTD,
            ROUND((I.QTDNEG - NVL(I.QTDENTREGUE,0)) / NULLIF(I.QTDNEG,0) * (I.VLRTOT - NVL(I.VLRDESC,0)),2) AS VALOR
            FROM TGFCAB C
            INNER JOIN TGFITE I ON I.NUNOTA = C.NUNOTA
            INNER JOIN TGFPRO PR ON PR.CODPROD = I.CODPROD
            INNER JOIN TGFPAR P ON P.CODPARC = C.CODPARC
            LEFT JOIN TGFVEN V ON V.CODVEND = C.CODVEND
            LEFT JOIN TSIEMP E ON E.CODEMP = C.CODEMP
            WHERE C.TIPMOV = 'P'
            AND C.PENDENTE = 'S'
            AND I.PENDENTE = 'S'
            AND I.SEQUENCIA > 0
            AND NVL(I.USOPROD,'R') <> 'D'
              AND I.QTDNEG > NVL(I.QTDENTREGUE,0)
              ORDER BY C.DTNEG, C.NUNOTA, I.SEQUENCIA
          </snk:query>
        </c:catch>
        <c:catch var="erro_comp">
          <snk:query var="q_comp" dataSource="MGEDS">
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
        <c:catch var="erro_os">
          <snk:query var="q_os" dataSource="MGEDS">
            SELECT S.NUMOS AS NUMOS,
            TO_CHAR(S.DTABERTURA,'YYYY-MM-DD') AS ABERTURA,
            TO_CHAR(S.DHPREVISTA,'YYYY-MM-DD') AS PREVISTA,
            TO_CHAR(S.DHFECHAMENTO,'YYYY-MM-DD') AS FECHAMENTO,
            TRUNC(NVL(S.DHFECHAMENTO,SYSDATE)) - TRUNC(S.DTABERTURA) AS DIASFIM,
            TRUNC(SYSDATE) - TRUNC(S.DTABERTURA) AS DIAS,
            S.STATUSOS AS STATUSOS,
            S.CODEQUIPAMENTO AS IDEQ,
            S.TIPO AS TIPO,
            (SELECT MAX(O.OPCAO) FROM TDDOPC O JOIN TDDCAM C ON C.NUCAMPO = O.NUCAMPO
            WHERE C.NOMETAB = 'DH_OSCORDSER' AND C.NOMECAMPO = 'STATUSSERVICO' AND O.VALOR = S.STATUSSERVICO) AS ETAPA,
            EMP.NOMEFANTASIA AS EMPRESA,
            PAR.NOMEPARC AS CLIENTE,
            T.TIPOOS AS SERVICO,
            USU.NOMEUSU AS TECNICO,
            E.DESCREQUIP AS EQUIPAMENTO,
            E.AD_MARCA AS MARCA,
            E.AD_CARGATERMICA AS CARGA,
            DBMS_LOB.SUBSTR(S.DESCRSERV,500,1) AS DIAGNOSTICO
            FROM DH_OSCORDSER S
            LEFT JOIN TSIEMP EMP ON EMP.CODEMP = S.CODEMP
            LEFT JOIN TGFPAR PAR ON PAR.CODPARC = S.CODPARC
            LEFT JOIN DH_OSCTIPORD T ON T.CODTIPODEOS = S.CODTIPODEOS
            LEFT JOIN TSIUSU USU ON USU.CODUSU = S.CODUSURESPOFICINA
            LEFT JOIN DH_EQUIPAMENTO E ON E.ID_EQUIPAMENTO = S.CODEQUIPAMENTO
            ORDER BY S.DTABERTURA
          </snk:query>
        </c:catch>
        <c:catch var="erro_cli">
          <snk:query var="q_cli" dataSource="MGEDS">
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

        <div class="topo">
          <h1>Painel do dia</h1>
        </div>
        <div class="abas" id="abas"></div>
        <table id="cob" data-erro="${empty erro_cob ? 'N' : 'S'}" hidden>
          <tbody>
            <c:forEach items="${q_cob.rows}" var="r">
              <tr>
                <td>
                  <c:out value="${r.NUFIN}" />
                </td>
                <td>
                  <c:out value="${r.CODPARC}" />
                </td>
                <td>
                  <c:out value="${r.CLIENTE}" />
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
        <table id="ped" data-erro="${empty erro_ped ? 'N' : 'S'}" hidden>
          <tbody>
            <c:forEach items="${q_ped.rows}" var="r">
              <tr>
                <td>
                  <c:out value="${r.NUNOTA}" />
                </td>
                <td>
                  <c:out value="${r.CLIENTE}" />
                </td>
                <td>
                  <c:out value="${r.DIAS}" />
                </td>
                <td>
                  <c:out value="${r.VALOR}" />
                </td>
                <td>
                  <c:out value="${r.STATUSNOTA}" />
                </td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
        <table id="comp" data-erro="${empty erro_comp ? 'N' : 'S'}" hidden>
          <tbody>
            <c:forEach items="${q_comp.rows}" var="r">
              <tr>
                <td>
                  <c:out value="${r.PRODUTO}" />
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
        <table id="os" data-erro="${empty erro_os ? 'N' : 'S'}" hidden>
          <tbody>
            <c:forEach items="${q_os.rows}" var="r">
              <tr>
                <td>
                  <c:out value="${r.NUMOS}" />
                </td>
                <td>
                  <c:out value="${r.CLIENTE}" />
                </td>
                <td>
                  <c:out value="${r.EQUIPAMENTO}" />
                </td>
                <td>
                  <c:out value="${r.STATUSOS}" />
                </td>
                <td>
                  <c:out value="${r.DIAS}" />
                </td>
                <td>
                  <c:out value="${r.PREVISTA}" />
                </td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
        <table id="cli" data-erro="${empty erro_cli ? 'N' : 'S'}" hidden>
          <tbody>
            <c:forEach items="${q_cli.rows}" var="r">
              <tr>
                <td>
                  <c:out value="${r.CLIENTE}" />
                </td>
                <td>
                  <c:out value="${r.DIAS}" />
                </td>
                <td>
                  <c:out value="${r.TOTAL}" />
                </td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
        <div id="lista"></div>
        <div class="graficos" id="graficos" hidden></div>
        <script>
          function $(id){
            
            return document.getElementById(id);
            }

function el(tag,texto,classe){var e=document.createElement(tag);
if(texto!==undefined)e.textContent=texto;
if(classe)e.className=classe;
if(tag==='button')e.type='button';
return e;
}

function le(id,campos){return Array.prototype.map.call(document.querySelectorAll('#'+id+' tbody tr'),function(tr){var o={};Array.prototype.forEach.call(tr.cells,function(td,i){o[campos[i]]=td.textContent.trim();});return o;});}
function num(v){
  return parseFloat(v)||0;
  }

function reais(v){
  return v.toLocaleString('pt-BR',{style:'currency',currency:'BRL'});
  }

function fmt(v){
  return v.toLocaleString('pt-BR',{maximumFractionDigits:2});
  }

function qtd(n,um,varios){
  return n+' '+(n===1?um:varios);
  }

function soma(l,c){
  return l.reduce(
    function(s,o){
      return s+num(o[c]);},0);
      }

function agrupa(l,chave,campoValor){
  var m={},r=[];l.forEach(
  function(o){
  var g=m[o[chave]];if(!g){g=m[o[chave]]={primeiro:o,total:0,n:0};r.push(g);}g.total+=num(o[campoValor]);g.n++;});
  return r;
  }
function abrir(n){if(typeof openApp==='function')openApp('br.com.sankhya.com.mov.CentralNotas',{NUNOTA:parseInt(n,10)});}
function hoje(){var d=new Date();

function z(n){
  return (n<10?'0':'')+n;}return d.getFullYear()+'-'+z(d.getMonth()+1)+'-'+z(d.getDate());}
var COB=le('cob',['NUFIN', 'CODPARC', 'CLIENTE', 'ATRASO', 'VALOR']),PED=le('ped',['NUNOTA', 'CLIENTE', 'DIAS', 'VALOR', 'STATUSNOTA']),COMP=le('comp',['PRODUTO', 'UNIDADE', 'ESTOQUE', 'MINIMO', 'COMPROMETIDO', 'RECEBER']),OS=le('os',['NUMOS', 'CLIENTE', 'EQUIPAMENTO', 'STATUSOS', 'DIAS', 'PREVISTA']),CLI=le('cli',['CLIENTE', 'DIAS', 'TOTAL']);
var vencidos=COB.filter(
  function(o){
    return num(o.ATRASO)>0;});
var venceHoje=COB.filter(
  function(o){
    return num(o.ATRASO)===0;});
var venceSemana=COB.filter(
  function(o){
    return num(o.ATRASO)<0;});
var pedParados=PED.filter(
  function(o){
    return num(o.DIAS)>30;});
var comprar=COMP.map(
  function(o){
    var est=num(o.ESTOQUE),comp=num(o.COMPROMETIDO);
return {o:o,comp:comp,q:Math.max(0,num(o.MINIMO)+comp-Math.max(0,est)-num(o.RECEBER))};}).filter(
  function(x){
    return x.q>0&&x.comp>0;});
var osAtrasadas=OS.filter(
  function(o){
    return o.STATUSOS!=='E'&&(num(o.DIAS)>30||(o.PREVISTA&&o.PREVISTA<hoje()));});
function maiores(l,c){
  return l.slice().sort(
    function(a,b){
      return b[c]-a[c];}).slice(0,5);}
var BLOCOS=[
 {id:'cob',titulo:'Cobrar',sub:qtd(vencidos.length,'título vencido','títulos vencidos')+' · '+reais(soma(venceHoje,'VALOR'))+' vence hoje',num:reais(soma(vencidos,'VALOR')),n:vencidos.length,tela:'Cobrança',
  linhas:maiores(agrupa(vencidos,'CODPARC','VALOR'),'total').map(
    function(g){
      return [g.primeiro.CLIENTE,qtd(g.n,'título','títulos'),reais(g.total)];})},
 {id:'ped',titulo:'Destravar pedidos',sub:'Parados há mais de 30 dias · '+reais(soma(pedParados,'VALOR')),num:qtd(agrupa(pedParados,'NUNOTA','VALOR').length,'pedido','pedidos'),n:pedParados.length,tela:'Carteira de pedidos',
  linhas:agrupa(pedParados,'NUNOTA','VALOR').sort(
    function(a,b){
      return num(b.primeiro.DIAS)-num(a.primeiro.DIAS);}).slice(0,5).map(
        function(g){
          return [g.primeiro.CLIENTE,qtd(num(g.primeiro.DIAS),'dia','dias'),reais(g.total),g.primeiro.NUNOTA];})},
 {id:'comp',titulo:'Comprar',sub:'Falta para atender pedido ou reserva',num:qtd(comprar.length,'produto','produtos'),n:comprar.length,tela:'Compras e reposição',
  linhas:maiores(comprar,'comp').map(function(x){return [x.o.PRODUTO,'estoque '+fmt(num(x.o.ESTOQUE)),'comprar '+fmt(x.q)+' '+x.o.UNIDADE];})},
 {id:'os',titulo:'Manutenções atrasadas',sub:'Abertas há mais de 30 dias ou com previsão vencida',num:qtd(osAtrasadas.length,'OS','OS'),n:osAtrasadas.length,tela:'Painel de manutenção',
  linhas:osAtrasadas.slice().sort(
    function(a,b){
      return num(b.DIAS)-num(a.DIAS);}).slice(0,5).map(
    function(o){
      return [o.CLIENTE,'OS '+o.NUMOS,qtd(num(o.DIAS),'dia','dias')];})},
 {id:'cli',titulo:'Reativar clientes',sub:'Sem comprar há mais de 90 dias · já compraram '+reais(soma(CLI,'TOTAL')),num:qtd(CLI.length,'cliente','clientes'),n:CLI.length,tela:'Clientes parados',
  linhas:CLI.slice().sort(
    function(a,b){
      return num(b.TOTAL)-num(a.TOTAL);}).slice(0,5).map(
    function(o){
    return [o.CLIENTE,qtd(num(o.DIAS),'dia','dias'),reais(num(o.TOTAL))];})}
];
var estado={aberto:'',aba:0};
function desenhaLista(){
  var lista=$('lista');lista.textContent='';
  BLOCOS.forEach(function(k){
    var falhou=$(k.id).getAttribute('data-erro')==='S';
    var item=el('div',undefined,'item bloco'),b=el('button',undefined,'linha'),q=el('span',undefined,'quem');
    q.appendChild(el('b',k.titulo));q.appendChild(el('span',falhou?'Não foi possível consultar':k.sub,'sub'));
    b.appendChild(q);b.appendChild(el('span',falhou?'?':k.num,'num'));
    b.onclick=function(){estado.aberto=estado.aberto===k.id?'':k.id;desenha();};
    item.appendChild(b);
    if(estado.aberto===k.id&&!falhou){
      k.linhas.forEach(function(l){
        var t=el('div',undefined,'tit');
        t.appendChild(el('span',l[0]));t.appendChild(el('span',l[1]));t.appendChild(el('span',l[2]));

        if(l[3]){
          var x=el('button','Abrir pedido '+l[3]);x.onclick=function(){abrir(l[3]);};t.className='tit botao';t.appendChild(x);}
        item.appendChild(t);
      });
      item.appendChild(el('div',k.linhas.length?'Lista completa na tela '+k.tela+'.':'Nada pendente aqui.','fone'));
    }
    lista.appendChild(item);
  });
}
function grafico(titulo,pares){
  var g=el('div',undefined,'graf');g.appendChild(el('h2',titulo));
  var max=Math.max.apply(null,pares.map(
    function(p){
      return p[1];}).concat([1]));
  pares.forEach(function(p){
    var b=el('div',undefined,'barra'),t=el('div',undefined,'trilho'),f=el('div');
    f.style.width=(Math.max(p[1],0)*100/max)+'%';t.appendChild(f);
    b.appendChild(el('span',p[0]));b.appendChild(t);b.appendChild(el('span',p[2]));g.appendChild(b);
  });
  return g;
}
function desenhaGraficos(){
  var g=$('graficos');g.textContent='';
  function r(n,l){var v=soma(l,'VALOR');
  return [n,v,reais(v)];
  }
  g.appendChild(grafico('A receber',[r('Vencido',vencidos),r('Vence hoje',venceHoje),r('Próximos 7 dias',venceSemana)]));
  g.appendChild(grafico('Pedidos em carteira',[r('Confirmados',PED.filter(
    function(o){
      return o.STATUSNOTA==='L';})),r('A confirmar',PED.filter(
    function(o){
      return o.STATUSNOTA!=='L';}))]));
}
function desenha(){
  $('abas').textContent='';
  ['Hoje','Gráficos'].forEach(
    function(n,i){
      var x=el('button',n,estado.aba===i?'on':'');x.onclick=function(){estado.aba=i;desenha();};$('abas').appendChild(x);});
  $('lista').hidden=estado.aba!==0;$('graficos').hidden=estado.aba!==1;
  if(estado.aba===0)desenhaLista();
  else desenhaGraficos();
}
desenha();
        </script>
      </body>

      </html>