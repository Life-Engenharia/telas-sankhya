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

          .etapa {
            width: 140px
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
            grid-template-columns: 80px 1fr 80px;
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
            .etapa {
              display: none
            }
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

        <div class="topo">
          <h1>Manutenção</h1><input type="search" id="busca" placeholder="Buscar cliente, equipamento ou OS">
        </div>
        <div class="abas" id="abas"></div>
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
                <td>
                  <c:out value="${r.IDEQ}" />
                </td>
              </tr>
            </c:forEach>
          </tbody>
        </table>

        <div id="ordens">
          <div class="cards" id="cards"></div>
          <div class="tipos" id="tipos"></div>
          <div id="lista"></div>
        </div>
        <div class="graficos" id="graficos" hidden></div>

        <script>
          var CAMPOS=['NUMOS','ABERTURA','PREVISTA','FECHAMENTO','DIASFIM','DIAS','STATUSOS','TIPO','ETAPA','EMPRESA','CLIENTE','SERVICO','TECNICO','EQUIPAMENTO','MARCA','CARGA','DIAGNOSTICO','IDEQ'];
var SIT={A:'Em manutenção',P:'Pendente',E:'Encerrada'};
var DADOS=Array.prototype.map.call(document.querySelectorAll('#dados tr'),function(tr){
  var o={};Array.prototype.forEach.call(tr.cells,function(td,i){o[CAMPOS[i]]=td.textContent.trim();});
  o.SITUACAO=SIT[o.STATUSOS]||o.STATUSOS;
  o.IDADE=parseInt(o.STATUSOS==='E'?o.DIASFIM:o.DIAS,10)||0;
  return o;
});
var CARDS=[['A','Em manutenção'],['P','Pendentes'],['E','Encerradas']];
var TIPOS=[['','Todas'],['PREVENTIVA','Preventivas'],['CORRETIVA','Corretivas'],['OUTRAS','Outras']];
var estado={sit:'A',tipo:'',aberta:''};
function $(id){return document.getElementById(id);}
function el(tag,texto,classe){var e=document.createElement(tag);if(texto!==undefined)e.textContent=texto;if(classe)e.className=classe;if(tag==='button')e.type='button';return e;}
function br(d){return d?d.split('-').reverse().join('/'):'';}
function doTipo(o,t){if(!t)return true;if(t==='OUTRAS')return o.TIPO!=='PREVENTIVA'&&o.TIPO!=='CORRETIVA';return o.TIPO===t;}
function campo(rotulo,valor,classe){var d=el('div',undefined,classe);d.appendChild(el('span',rotulo));d.appendChild(document.createTextNode(valor));return d;}
function desenha(){
  var t=$('busca').value.toLowerCase();
  var b=DADOS.filter(function(o){return !t||(o.NUMOS+' '+o.CLIENTE+' '+o.EQUIPAMENTO+' '+o.TECNICO).toLowerCase().indexOf(t)>=0;});
  $('cards').textContent='';
  CARDS.forEach(function(c){
    var x=el('button',c[1],'card'+(estado.sit===c[0]?' on':''));
    x.appendChild(el('b',String(b.filter(function(o){return o.STATUSOS===c[0]&&doTipo(o,estado.tipo);}).length)));
    x.onclick=function(){estado.sit=c[0];desenha();};
    $('cards').appendChild(x);
  });
  $('tipos').textContent='';
  TIPOS.forEach(function(c){
    var x=el('button',c[1],estado.tipo===c[0]?'on':'');
    x.onclick=function(){estado.tipo=c[0];desenha();};
    $('tipos').appendChild(x);
  });
  var linhas=b.filter(function(o){return o.STATUSOS===estado.sit&&doTipo(o,estado.tipo);}).sort(function(x,y){return y.IDADE-x.IDADE;});
  var lista=$('lista');lista.textContent='';
  linhas.forEach(function(o){
    var item=el('div',undefined,'item'),l=el('button',undefined,'linha'),q=el('span',undefined,'quem');
    q.appendChild(el('b',o.CLIENTE));
    q.appendChild(el('span',o.EQUIPAMENTO+' · OS '+o.NUMOS,'sub'));
    l.appendChild(q);
    l.appendChild(el('span',o.ETAPA,'etapa sub'));
    l.appendChild(el('span',o.IDADE+(o.IDADE===1?' dia':' dias'),'dias'+(o.STATUSOS!=='E'&&o.IDADE>30?' velho':'')));
    l.onclick=function(){estado.aberta=estado.aberta===o.NUMOS?'':o.NUMOS;desenha();};
    item.appendChild(l);
    if(estado.aberta===o.NUMOS){
      var d=el('div',undefined,'det');
      d.appendChild(campo('Serviço',o.SERVICO));
      d.appendChild(campo('Técnico',o.TECNICO||'Sem técnico'));
      d.appendChild(campo('Abertura',br(o.ABERTURA)));
      d.appendChild(campo(o.FECHAMENTO?'Fechamento':'Previsão',br(o.FECHAMENTO||o.PREVISTA)||'Não informada'));
      d.appendChild(campo('Empresa',o.EMPRESA));
      if(o.MARCA||o.CARGA)d.appendChild(campo('Marca e carga térmica',[o.MARCA,o.CARGA].filter(Boolean).join(' · ')));
      d.appendChild(campo('Diagnóstico inicial',o.DIAGNOSTICO||'Não informado','todo'));
      item.appendChild(d);
    }
    lista.appendChild(item);
  });
  if(!linhas.length)lista.appendChild(el('div','Nenhuma ordem de serviço aqui.','vazio'));
}
var MESES=['jan','fev','mar','abr','mai','jun','jul','ago','set','out','nov','dez'];
function mes(o){return o.ABERTURA.slice(0,7);}
function nomeMes(m){return MESES[Number(m.slice(5,7))-1]+'/'+m.slice(2,4);}
function meses(lista){var v={};lista.forEach(function(o){v[mes(o)]=1;});return Object.keys(v).sort().slice(-6);}
function pct(n,t){return t?Math.round(100*n/t):0;}
function media(l){return l.length?Math.round(10*l.reduce(function(s,o){return s+Number(o.DIASFIM);},0)/l.length)/10:0;}
function num(v){return String(v).replace('.',',');}
function grafico(titulo,valor,nota,barras,maximo){
  var g=el('div',undefined,'graf');
  g.appendChild(el('h2',titulo));g.appendChild(el('div',valor,'num'));g.appendChild(el('div',nota,'sub'));
  barras.forEach(function(b){
    var l=el('div',undefined,'barra'),t=el('div',undefined,'trilho'),p=el('div');
    p.style.width=(maximo?100*b[1]/maximo:0)+'%';t.appendChild(p);
    l.appendChild(el('span',b[0]));l.appendChild(t);l.appendChild(el('span',b[2]));
    g.appendChild(l);
  });
  $('graficos').appendChild(g);
}
function retornos(){
  var ultima={},r={};
  DADOS.filter(function(o){return o.TIPO==='CORRETIVA'&&o.IDEQ;}).sort(function(x,y){return x.ABERTURA.localeCompare(y.ABERTURA)||x.NUMOS-y.NUMOS;}).forEach(function(o){
    var d=new Date(o.ABERTURA);
    if(ultima[o.IDEQ]&&(d-ultima[o.IDEQ])/86400000<=30)r[o.NUMOS]=true;
    ultima[o.IDEQ]=d;
  });
  return r;
}
function graficos(){
  $('graficos').textContent='';
  var fim=DADOS.filter(function(o){return o.STATUSOS==='E'&&o.FECHAMENTO;});
  var porTipo=TIPOS.slice(1).map(function(t){var l=fim.filter(function(o){return doTipo(o,t[0]);});return [t[1],media(l),l.length?num(media(l))+' d ('+l.length+')':'sem dados'];});
  grafico('Tempo médio de resolução',fim.length?num(media(fim))+' dias':'sem dados',fim.length+' OS encerradas com data de fechamento',porTipo,Math.max.apply(null,porTipo.map(function(b){return b[1];})));
  var enc=DADOS.filter(function(o){return o.STATUSOS==='E';});
  grafico('Taxa de resolução',pct(enc.length,DADOS.length)+'%',enc.length+' de '+DADOS.length+' OS encerradas, por mês de abertura',meses(DADOS).map(function(m){
    var l=DADOS.filter(function(o){return mes(o)===m;}),n=l.filter(function(o){return o.STATUSOS==='E';}).length;
    return [nomeMes(m),pct(n,l.length),pct(n,l.length)+'% ('+n+'/'+l.length+')'];
  }),100);
  var ret=retornos(),cor=DADOS.filter(function(o){return o.TIPO==='CORRETIVA'&&o.IDEQ;});
  var q=cor.filter(function(o){return ret[o.NUMOS];}).length;
  grafico('Taxa de retorno',pct(q,cor.length)+'%',q+' de '+cor.length+' corretivas repetidas no mesmo equipamento em até 30 dias',meses(cor).map(function(m){
    var l=cor.filter(function(o){return mes(o)===m;}),n=l.filter(function(o){return ret[o.NUMOS];}).length;
    return [nomeMes(m),pct(n,l.length),pct(n,l.length)+'% ('+n+'/'+l.length+')'];
  }),100);
}
var tela='ordens';
function abas(){
  $('abas').textContent='';
  [['ordens','Ordens'],['graficos','Gráficos']].forEach(function(a){
    var x=el('button',a[1],tela===a[0]?'on':'');
    x.onclick=function(){tela=a[0];abas();};
    $('abas').appendChild(x);
  });
  $('ordens').hidden=tela!=='ordens';$('graficos').hidden=tela!=='graficos';$('busca').hidden=tela!=='ordens';
}
graficos();abas();
$('busca').oninput=desenha;
desenha();
        </script>
      </body>

      </html>