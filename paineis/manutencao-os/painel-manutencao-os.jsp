<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
  <%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c" %>
    <%@ taglib uri="/WEB-INF/tld/sankhyaUtil.tld" prefix="snk" %>
      <!DOCTYPE html>
      <html lang="pt-BR">

      <head>
        <meta charset="UTF-8">
        <title>Painel de Manutenção</title>
        <snk:load />
        <style>
          body {
            font-family: Roboto, Arial, sans-serif;
            margin: 0;
            padding: 14px;
            background: #f4f6f8;
            color: #1f2933;
            font-size: 13px
          }

          h1 {
            font-size: 18px;
            margin: 0 0 10px
          }

          .filtros {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            margin-bottom: 12px
          }

          .filtros label {
            display: flex;
            flex-direction: column;
            font-size: 11px;
            color: #616e7c
          }

          .filtros select,
          .filtros input,
          .filtros button {
            padding: 5px;
            border: 1px solid #cbd2d9;
            border-radius: 4px;
            background: #fff;
            font-size: 13px
          }

          .filtros button {
            align-self: flex-end;
            cursor: pointer
          }

          .cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 10px;
            margin-bottom: 12px
          }

          .card {
            background: #fff;
            border-radius: 6px;
            padding: 10px 12px;
            border-left: 4px solid #2f80ed;
            cursor: pointer;
            box-shadow: 0 1px 2px rgba(0, 0, 0, .08)
          }

          .card b {
            display: block;
            font-size: 24px
          }

          .card.on {
            outline: 2px solid #2f80ed
          }

          .abas button {
            border: 0;
            background: #e4e7eb;
            padding: 7px 14px;
            margin-right: 4px;
            border-radius: 6px 6px 0 0;
            cursor: pointer
          }

          .abas button.on {
            background: #fff;
            font-weight: bold
          }

          .wrap {
            background: #fff;
            overflow: auto
          }

          table.lista {
            width: 100%;
            border-collapse: collapse
          }

          .lista th,
          .lista td {
            padding: 6px 8px;
            border-bottom: 1px solid #e4e7eb;
            text-align: left;
            vertical-align: top
          }

          .lista th {
            cursor: pointer;
            background: #fafbfc;
            white-space: nowrap
          }

          .lista tbody tr {
            cursor: pointer
          }

          .lista tbody tr:hover {
            background: #eef5ff
          }

          .tag {
            display: inline-block;
            padding: 1px 6px;
            border-radius: 8px;
            font-size: 11px;
            background: #fdecea;
            color: #a61b1b;
            margin-right: 3px
          }

          .velho {
            color: #a61b1b;
            font-weight: bold
          }

          .det td {
            background: #f8fafc;
            white-space: pre-wrap
          }

          .erro {
            background: #fdecea;
            color: #a61b1b;
            padding: 10px;
            border-radius: 6px
          }
        </style>
      </head>

      <body>

        <c:catch var="erro">
          <snk:query var="q" dataSource="MGEDS">
            SELECT S.NUMOS AS NUMOS,
            TO_CHAR(S.DTABERTURA,'YYYY-MM-DD') AS ABERTURA,
            TO_CHAR(S.DHPREVISTA,'YYYY-MM-DD') AS PREVISTA,
            TO_CHAR(S.DHFECHAMENTO,'YYYY-MM-DD') AS FECHAMENTO,
            TRUNC(NVL(S.DHFECHAMENTO,SYSDATE)) - TRUNC(S.DTABERTURA) AS DIASFIM,
            TRUNC(SYSDATE) - TRUNC(S.DTABERTURA) AS DIAS,
            S.STATUSOS AS STATUSOS,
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

        <h1>Painel de Manutenção</h1>
        <c:if test="${not empty erro}">
          <div class="erro">Não foi possível consultar as ordens de serviço:
            <c:out value="${erro}" />
          </div>
        </c:if>

        <table id="dados" hidden>
          <tbody>
            <c:forEach items="${q.rows}" var="r">
              <tr>
                <td>
                  <c:out value="${r.NUMOS}" />
                </td>
                <td>
                  <c:out value="${r.ABERTURA}" />
                </td>
                <td>
                  <c:out value="${r.PREVISTA}" />
                </td>
                <td>
                  <c:out value="${r.FECHAMENTO}" />
                </td>
                <td>
                  <c:out value="${r.DIASFIM}" />
                </td>
                <td>
                  <c:out value="${r.DIAS}" />
                </td>
                <td>
                  <c:out value="${r.STATUSOS}" />
                </td>
                <td>
                  <c:out value="${r.TIPO}" />
                </td>
                <td>
                  <c:out value="${r.ETAPA}" />
                </td>
                <td>
                  <c:out value="${r.EMPRESA}" />
                </td>
                <td>
                  <c:out value="${r.CLIENTE}" />
                </td>
                <td>
                  <c:out value="${r.SERVICO}" />
                </td>
                <td>
                  <c:out value="${r.TECNICO}" />
                </td>
                <td>
                  <c:out value="${r.EQUIPAMENTO}" />
                </td>
                <td>
                  <c:out value="${r.MARCA}" />
                </td>
                <td>
                  <c:out value="${r.CARGA}" />
                </td>
                <td>
                  <c:out value="${r.DIAGNOSTICO}" />
                </td>
              </tr>
            </c:forEach>
          </tbody>
        </table>

        <div class="filtros">
          <label>Abertura de<input type="date" id="de"></label>
          <label>até<input type="date" id="ate"></label>
          <label>Empresa<select id="EMPRESA"></select></label>
          <label>Tipo de serviço<select id="SERVICO"></select></label>
          <label>Situação<select id="SITUACAO"></select></label>
          <label>Técnico<select id="TECNICO"></select></label>
          <label>Buscar<input type="text" id="busca" placeholder="OS, cliente, equipamento"></label>
          <button id="limpar" type="button">Limpar</button>
        </div>
        <div class="cards" id="cards"></div>
        <div class="abas" id="abas"></div>
        <div class="wrap">
          <table class="lista">
            <thead>
              <tr id="cab"></tr>
            </thead>
            <tbody id="corpo"></tbody>
          </table>
        </div>

        <script>
          var CAMPOS=['NUMOS','ABERTURA','PREVISTA','FECHAMENTO','DIASFIM','DIAS','STATUSOS','TIPO','ETAPA','EMPRESA','CLIENTE','SERVICO','TECNICO','EQUIPAMENTO','MARCA','CARGA','DIAGNOSTICO'];
var SIT={A:'Em manutenção',P:'Pendente',E:'Encerrada'};
var DADOS=Array.prototype.map.call(document.querySelectorAll('#dados tr'),function(tr){
  var o={};Array.prototype.forEach.call(tr.cells,function(td,i){o[CAMPOS[i]]=td.textContent.trim();});
  o.SITUACAO=SIT[o.STATUSOS]||o.STATUSOS;
  o.IDADE=parseInt(o.STATUSOS==='E'?o.DIASFIM:o.DIAS,10)||0;
  return o;
});
var CARDS=[
 ['abertas','Em manutenção',function(o){return o.STATUSOS==='A';}],
 ['pend','Pendentes',function(o){return o.STATUSOS==='P';}],
 ['enc','Encerradas',function(o){return o.STATUSOS==='E';}],
 ['velhas','Abertas há mais de 30 dias',function(o){return o.STATUSOS!=='E'&&o.IDADE>30;}],
 ['semprev','Abertas sem data prevista',function(o){return o.STATUSOS!=='E'&&!o.PREVISTA;}],
 ['incons','Com fechamento e não encerradas',function(o){return o.STATUSOS!=='E'&&!!o.FECHAMENTO;}]
];
var ABAS=[
 ['todas','Todas',function(){return true;}],
 ['prev','Preventivas',function(o){return o.TIPO==='PREVENTIVA';}],
 ['corr','Corretivas',function(o){return o.TIPO==='CORRETIVA';}],
 ['outras','Outras',function(o){return o.TIPO!=='PREVENTIVA'&&o.TIPO!=='CORRETIVA';}]
];
var COLS=[['NUMOS','OS'],['ABERTURA','Abertura'],['CLIENTE','Cliente'],['EQUIPAMENTO','Equipamento'],['CARGA','Carga térmica'],['SERVICO','Tipo de serviço'],['TECNICO','Técnico'],['SITUACAO','Situação'],['ETAPA','Etapa'],['IDADE','Dias']];
var estado={aba:'todas',card:'',ord:'IDADE',dir:-1,aberta:''};
function $(id){return document.getElementById(id);}
function el(tag,texto,classe){var e=document.createElement(tag);if(texto!==undefined)e.textContent=texto;if(classe)e.className=classe;return e;}
function br(d){return d?d.split('-').reverse().join('/'):'';}
function acha(lista,id){for(var i=0;i<lista.length;i++){if(lista[i][0]===id)return lista[i][2];}return null;}
['EMPRESA','SERVICO','SITUACAO','TECNICO'].forEach(function(c){
  var s=$(c),v={};DADOS.forEach(function(o){if(o[c])v[o[c]]=1;});
  s.appendChild(new Option('Todos',''));
  Object.keys(v).sort().forEach(function(k){s.appendChild(new Option(k,k));});
});
function base(){
  var de=$('de').value,ate=$('ate').value,t=$('busca').value.toLowerCase();
  return DADOS.filter(function(o){
    if(de&&o.ABERTURA<de)return false;
    if(ate&&o.ABERTURA>ate)return false;
    if(!['EMPRESA','SERVICO','SITUACAO','TECNICO'].every(function(c){return !$(c).value||o[c]===$(c).value;}))return false;
    return !t||(o.NUMOS+' '+o.CLIENTE+' '+o.EQUIPAMENTO+' '+o.MARCA).toLowerCase().indexOf(t)>=0;
  });
}
function desenha(){
  var b=base(),daAba=b.filter(acha(ABAS,estado.aba));
  $('cards').textContent='';
  CARDS.forEach(function(c){
    var d=el('div',c[1],'card'+(estado.card===c[0]?' on':''));
    d.appendChild(el('b',String(daAba.filter(c[2]).length)));
    d.onclick=function(){estado.card=estado.card===c[0]?'':c[0];desenha();};
    $('cards').appendChild(d);
  });
  $('abas').textContent='';
  ABAS.forEach(function(a){
    var x=el('button',a[1]+' ('+b.filter(a[2]).length+')',estado.aba===a[0]?'on':'');
    x.type='button';x.onclick=function(){estado.aba=a[0];desenha();};
    $('abas').appendChild(x);
  });
  var linhas=estado.card?daAba.filter(acha(CARDS,estado.card)):daAba.slice();
  var k=estado.ord;
  linhas.sort(function(x,y){
    var r=(k==='IDADE'||k==='NUMOS')?Number(x[k])-Number(y[k]):String(x[k]).localeCompare(String(y[k]),'pt-BR');
    return r*estado.dir;
  });
  $('cab').textContent='';
  COLS.forEach(function(c){
    var th=el('th',c[1]+(k===c[0]?(estado.dir>0?' ▲':' ▼'):''));
    th.onclick=function(){estado.dir=estado.ord===c[0]?-estado.dir:1;estado.ord=c[0];desenha();};
    $('cab').appendChild(th);
  });
  var corpo=$('corpo');corpo.textContent='';
  linhas.forEach(function(o){
    var tr=el('tr');
    COLS.forEach(function(c){
      var v=c[0]==='ABERTURA'?br(o.ABERTURA):String(o[c[0]]);
      tr.appendChild(el('td',v,c[0]==='IDADE'&&o.STATUSOS!=='E'&&o.IDADE>30?'velho':''));
    });
    tr.onclick=function(){estado.aberta=estado.aberta===o.NUMOS?'':o.NUMOS;desenha();};
    corpo.appendChild(tr);
    if(estado.aberta===o.NUMOS){
      var d=el('tr','','det'),td=el('td','Empresa: '+o.EMPRESA+'\nMarca: '+o.MARCA+'\nPrevisão: '+(br(o.PREVISTA)||'não informada')+'\nFechamento: '+(br(o.FECHAMENTO)||'não informado')+'\nDiagnóstico inicial: '+(o.DIAGNOSTICO||'não informado'));
      td.colSpan=COLS.length;d.appendChild(td);corpo.appendChild(d);
    }
  });
  if(!linhas.length){var v=el('tr'),t=el('td','Nenhuma OS para os filtros escolhidos.');t.colSpan=COLS.length;v.appendChild(t);corpo.appendChild(v);}
}
['de','ate','EMPRESA','SERVICO','SITUACAO','TECNICO','busca'].forEach(function(i){$(i).oninput=desenha;$(i).onchange=desenha;});
$('limpar').onclick=function(){['de','ate','EMPRESA','SERVICO','SITUACAO','TECNICO','busca'].forEach(function(i){$(i).value='';});estado.card='';desenha();};
desenha();
        </script>
      </body>

      </html>