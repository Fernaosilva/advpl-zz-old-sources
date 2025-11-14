#INCLUDE "rwmake.ch"
#include "topconn.ch"
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ WROP820  ³ Autor ³ Eduardo Arcieri       ³ Data ³ 18/06/2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatorio de Ordem de Producao, Lista de Acompanhamento e    ³±±
±±³          ³ Capa da OP                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Eduardo Arc ³16/02/04³1182³Atualizacao AP6 com Top connect e SLQ Server  ³±±
±±³Eduardo Arc ³31/07/06³1913³Alteracao de programa conf.email enviado.     ³±±
±±³            ³        ³    ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function WROP820()

SetPrvt("TITULO,CSTRING,WNREL,CDESC,AORD,TAMANHO")
SetPrvt("CABEC1,CABEC2,NOMEPROG,ARETURN,CPERG,NLASTKEY")
SetPrvt("CBTXT,CBCONT,M_PAG,CINDEX,CKEY,CCOND")
SetPrvt("CALMOX,CLOCALIZ,CNUMOP,LI,TITULO1,TITULO2,TITULO3")
SetPrvt("CDESC1,CDESC2,CDESC3,CSTRING,IMPRIME,CPICT")
SetPrvt("lFlagOP,cNumOP,nTipo,I")
SetPrvt("aRelOP,aListaFerr,aLOCALIZACAO,aSaldoEst")

titulo   := ""
cString  := "SC2"
wnrel    := "WROP820"
cDesc    := "Este programa ira imprimir a Rela‡„o das Ordens de Produ‡„o, Lista de acompanhamento e Capa de OP"
aOrd     := {"Por Numero","Por Produto","Por Centro de Custo","Por Prazo de Entrega"}
cDesc1	 := " "
cDesc2   := " "
cDesc3   := " "
cabec1   := ""
cabec2   := ""
nomeprog := "WROP820"
aReturn  := {"Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
cPerg    := "WRP820"
nLastKey := 0
lFlagOP  := .F.

// Variaveis utilizadas para Impressao do Cabecalho e Rodape
cbtxt    := space(10)
cbcont   := 0
m_pag    := 1


// Variaveis utilizadas para parametros
// mv_par01            // Da OP
// mv_par02            // Ate a OP
// mv_par03            // Da data
// mv_par04            // Ate a data
// mv_par05            // Imprime OP     == 1(Sim) 2(Nao)
// mv_par06            // Lista Acomp    == 1(Sim) 2(Nao)
// mv_par07            // Capa           == 1(Sim) 2(Nao)
// mv_par08            // Pendencias     == 1(Sim) 2(Nao)
// mv_par09            // Situacao       == 1(Em Aberto) 2(Encerrada)
// PRIMA // mv_par10            // Localização       == 1(Do Empenho) 2(Armaz.21)

AjustaSX1()
pergunte(cPerg,.F.)

// Ajuste parametros da impessao - SETPRINT
//wnrel := Setprint(cString, wnrel,cPerg, @Titulo, cDesc1, cDesc2, cDesc3, .f., aOrd, .t., Tamanho)
wnrel := Setprint(cString, wnrel,cPerg, @Titulo, cDesc1, cDesc2, cDesc3, .f., aOrd, .f., "M")

if LastKey() == 27 .Or. nLastkey == 27
	return
endif

// Aceita parametros e faz ajustes
SetDefault(aReturn, cString)
If LastKey() == 27 .Or. nLastkey == 27
	return
endif

nCaract := 15 //iif(aReturn[4]==1, 15, 18)

//Matriz
aRelOP := {}
/* Composicao
1 , AADD(aRelOP, {xOP;                     //O.P. Numero
2 ,           xPRODUTO;                   //Produto
3 ,           xLOCAL;                     //ALMOXARIFADO DE REGISTRO DE APONTAMENTO DA OP
4 ,           xSALDO_OP;                  //Saldo da O.P
5 ,           xQUANT_OP;                  //Quantid. Original
6 ,           xDAT_INI;                   //DATA PREVISTA PARA INICIO DA PRODUCAO
7 ,           xDAT_FIM;                   //DATA PREVISTA PARA FINAL  DA PRODUCAO
8 ,           xSITUACAO;                  //SITUACAO DA OP
9 ,           xOBSERVACAO;                //OBSERVACAO
10,           xSALDO_A_PRODUZIR;          //Qtd.Disponibiliz. Para Producao
11,           xDAT_ENCER } )              //DATA DO ENCERRAMENTO DA OP
12,           xSALDO_A_LIBERAR;           //Quantididade a Disponibilizar
13,           xPRIORIDADE } )             //PRIORIDADE
14,            xQUANT_ESTOR;              //Quantid.Cancelada
15,           xQUANT_PRO;                 //Quantid.Produzida
16,           xSALDO_A_LIBERAR;           //Quantididade a Disponibilizar
17,           xSALDO_OP;                  //Saldo da O.P
18,           xSaldo_dispro               //Saldo Disponivel a Produzir
19,           xPRODUTO;                   //Produto
20,           xTIPO_PROD;                 //TIPO
21,           xDESC_PROD;                 //Descricao do Produto
*/


aListaCP := {}  // Matriz para coleta de dados da Grade de OPs Geradas x Liberadas
/* Composicao
1 AADD(aListaCP,  {xOP;                                          //O.P. Numero
2 ,    COMPONENTE+"/"+ALMOX_COMP;                                //Componente/Alm
3 ,    D4_QTDEORI;                                               //Quantid. Original
4 ,    D4_QUANT;                                                 //Saldo do Empenho
5 ,    Iif(nPos == 0, SALDO_FISICO, aSaldoEst[nPos,2]+D4_QUANT); //Sld.Disp Estoque
6 ,    xOP + COMPONENTE+"/"+ALMOX_COMP;                          //OP + Componente/Local
7 ,    DESC_COMP;                                                //Descricao do Componente
8 ,    TIPO_COMP;                                                //Tipo
9 ,    UNID_COMP;                                                //UN
10,    PRIORIDADE } )                                            //PRIORIDADE
*/

aSaldoEst := {}  // Matriz para Calculo de saldo disponivel em estoque com base na Grade de OPs Geradas x Liberadas
/* Composicao
Campo [ 1 ] = Componente+Almoxarifado
Campo [ 2 ] = Saldo disponivel em Estoque
Campo [ 3 ] = Saldo a Classificar
Campo [ 4 ] = Saldo em Pedido de Compras
*/

aListaFerr:={}
/* Composicao
Campo [  1 ] Ordem de Producao
Campo [  2 ] Codigo Ferramenta
Campo [  3 ] Descricao
*/

aLOCALIZACAO := {}
/*
AADD(aLOCALIZACAO, {xCOMPONENTE       //COMPONENTE
,                   xLOCALIZACAO      //LOCALIZACAO
,                   Alltrim(LOTE)})   //LOTE
*/

c1VWQUERY := ""
c2VWQUERY := ""
c3VWQUERY := ""


//
Processa({||fColeta() })
RptStatus({||fImprime()})

nRetorno := TCSQLExec("DROP VIEW "+c1VWQUERY)
nRetorno := TCSQLExec("DROP VIEW "+c2VWQUERY)
nRetorno := TCSQLExec("DROP VIEW "+c3VWQUERY)


//

set device to screen
if aReturn[5] == 1
	Set Printer TO
	dbCommitall()
	ourspool(wnrel)
endif

MS_FLUSH()

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fColeta  ³ Autor ³ Eduardo Arcieri     ³ Data ³ 18.06.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
/*/
Static Function fColeta()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Criacao de Views                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

c1VWQUERY := "VW01_OPS_EM_ABERTO_X_REGISTRO_ANALITICO_LIBERACAO_OP"+DTOS(DATE())+Substr(TIME(),1,2)+Substr(TIME(),4,2)+Substr(TIME(),7,2)
_cQuery := " CREATE VIEW "+c1VWQUERY
_cQuery += " AS "
_cQuery += " SELECT SC2.C2_NUM+SC2.C2_ITEM+SC2.C2_SEQUEN     AS OP, "
_cQuery += "        SC2.C2_PRODUTO                           AS PRODUTO, "
_cQuery += "        SB1.B1_DESC                              AS DESCRICAO, "
_cQuery += "        SB1.B1_TIPO                              AS TIPO, "
_cQuery += "        SC2.C2_QUANT                             AS QUANTIDADE, "
_cQuery += "        CASE
_cQuery += "           WHEN ZZB.ZZB_Q_LIB IS NULL OR ZZB.ZZB_Q_LIB = 0 THEN 0 "
_cQuery += "           ELSE ZZB.ZZB_Q_LIB "
_cQuery += "        END                                      AS LIBERADA, "

_cQuery += "        CASE "
_cQuery += "           WHEN ZZB_STATUS = 'C' THEN  ZZB.ZZB_Q_LIB "
_cQuery += "           ELSE 0 "
_cQuery += "        END                                      AS ESTORNADA, "
_cQuery += "        ZZB.ZZB_Q_PROD                           AS PRODUZIDA, "

_cQuery += "        CASE "
_cQuery += "           WHEN ( SC2.C2_PRIOR+ZZB.ZZB_DATA+ZZB.ZZB_HORA+ZZB.ZZB_OP IS NULL OR ZZB.ZZB_Q_LIB-ZZB.ZZB_Q_PROD IS NULL OR ZZB.ZZB_Q_LIB-ZZB.ZZB_Q_PROD = 0 ) THEN ('1'+SC2.C2_PRIOR+SC2.C2_DATPRF+Ltrim(Convert(Varchar(5),GetDate(),8))+SC2.C2_NUM+SC2.C2_ITEM+SC2.C2_SEQUEN) "
_cQuery += "           ELSE ('0'+SC2.C2_PRIOR+ZZB.ZZB_DATA+ZZB.ZZB_HORA+ZZB.ZZB_OP) "
_cQuery += "        END                                      AS PRIORIDADE, "

_cQuery += "        CASE "
_cQuery += "           WHEN ( (SC2.C2_PRIOR+ZZB.ZZB_DATA+ZZB.ZZB_HORA+ZZB.ZZB_OP) IS NULL OR (ZZB.ZZB_Q_LIB-ZZB.ZZB_Q_PROD) IS NULL OR (ZZB.ZZB_Q_LIB-ZZB.ZZB_Q_PROD) = 0 ) THEN (SC2.C2_DATPRF) "
_cQuery += "           ELSE (ZZB.ZZB_DATA) "
_cQuery += "        END                                      AS DATA_PRI, "

_cQuery += "        CASE "
_cQuery += "           WHEN ( (SC2.C2_PRIOR+ZZB.ZZB_DATA+ZZB.ZZB_HORA+ZZB.ZZB_OP) IS NULL OR (ZZB.ZZB_Q_LIB-ZZB.ZZB_Q_PROD) IS NULL OR (ZZB.ZZB_Q_LIB-ZZB.ZZB_Q_PROD) = 0 ) THEN (Ltrim(Convert(Varchar(5),GetDate(),8))) "
_cQuery += "           ELSE (ZZB.ZZB_HORA) "
_cQuery += "        END                                      AS HORA_PRI, "

_cQuery += "        (SC2.C2_PRIOR)                           AS C2_PRIOR, "
_cQuery += "        (SC2.C2_LOCAL)                           AS ALMOX_PROD, "
_cQuery += "        (SC2.C2_DATPRI)                          AS DATA_INI, "
_cQuery += "        (SC2.C2_DATPRF)                          AS DATA_FIM, "
_cQuery += "        (SC2.C2_STATUS)                          AS SITUACAO, "
_cQuery += "        (SC2.C2_OBS)                             AS OBSERVACAO, "
_cQuery += "        (SC2.C2_DATRF)                           AS DATA_ENCER, "
_cQuery += "        SC2.C2_EMISSAO                           AS EMISSAO_OP  "
_cQuery += " FROM "+retsqlname("SC2")+" SC2 "
_cQuery += " LEFT JOIN "+retsqlname("ZZB")+" ZZB ON ZZB.ZZB_OP = SC2.C2_NUM + SC2.C2_ITEM + SC2.C2_SEQUEN AND ZZB.D_E_L_E_T_ <> '*' "
_cQuery += " INNER JOIN "+retsqlname("SB1")+" SB1 ON SB1.B1_COD = SC2.C2_PRODUTO AND SB1.D_E_L_E_T_ <> '*' AND SB1.B1_FILIAL   = '"+xFILIAL("SB1")+"' "  //cFILANT
If MV_par09 == 1  //Apenas OPS - 1 Em aberto
	_cQuery += " WHERE (SC2.C2_DATRF IS NULL OR SC2.C2_DATRF = '') AND SC2.D_E_L_E_T_ <> '*' "
Else              //Apenas OPS - 1 Encerradas
	_cQuery += " WHERE ((SC2.C2_DATRF IS NOT NULL) OR (SC2.C2_DATRF <> '')) AND SC2.D_E_L_E_T_ <> '*' "
Endif

nRetorno := TCSQLExec(_cQuery)

If nRetorno <> 0
	Alert("Falha na criacao de View Temporaria, informe ao GDSI, rotina WRGRADOP !")
	lRet := .F.
	Return(lRet)
Endif


c2VWQUERY := "VW02_SALDO_OPS_EM_ABERTO_POR_PRIORIDADE"+DTOS(DATE())+Substr(TIME(),1,2)+Substr(TIME(),4,2)+Substr(TIME(),7,2)
_cQuery := " CREATE VIEW "+c2VWQUERY
_cQuery += " AS "
_cQuery += " SELECT OP, "
_cQuery += "        MAX(PRODUTO)                                               AS PRODUTO, "
_cQuery += "        MAX(DESCRICAO)                                             AS DESCRICAO, "
_cQuery += "        MAX(TIPO)                                                  AS TIPO, "
_cQuery += "        MAX(QUANTIDADE)                                            AS QUANTIDADE, "
_cQuery += "        SUM(LIBERADA)                                              AS LIBERADA, "
_cQuery += "        SUM(ESTORNADA)                                             AS ESTORNADA, "
_cQuery += "        SUM(PRODUZIDA)                                             AS PRODUZIDA, "
_cQuery += "        SUM(LIBERADA - ESTORNADA) - SUM(PRODUZIDA)                 AS SALDO_A_PRODUZIR, "
_cQuery += "        MAX(QUANTIDADE) - SUM(PRODUZIDA)                           AS SALDO_OP, "
_cQuery += "        MAX(QUANTIDADE) - SUM(LIBERADA - ESTORNADA)                AS SALDO_A_LIBERAR, "
_cQuery += "        MAX(PRIORIDADE)                                            AS PRIORIDADE, "
_cQuery += "        MAX(DATA_PRI)                                              AS DATA_PRI, "
_cQuery += "        MAX(HORA_PRI)                                              AS HORA_PRI, "
_cQuery += "        MAX(C2_PRIOR)                                              AS C2_PRIOR, "
_cQuery += "        MAX(ALMOX_PROD)                                            AS ALMOX_PROD, "
_cQuery += "        MAX(DATA_INI)                                              AS DATA_INI, "
_cQuery += "        MAX(DATA_FIM)                                              AS DATA_FIM, "
_cQuery += "        MAX(SITUACAO)                                              AS SITUACAO, "
_cQuery += "        MAX(OBSERVACAO)                                            AS OBSERVACAO, "
_cQuery += "        MAX(DATA_ENCER)                                            AS DATA_ENCER, "
_cQuery += "        MAX(EMISSAO_OP)                                            AS EMISSAO_OP "
_cQuery += " FROM "+c1VWQUERY
_cQuery += " GROUP BY OP "

nRetorno := TCSQLExec(_cQuery)

If nRetorno <> 0
	Alert("Falha na criacao de View Temporaria, informe ao GDSI, rotina WLIBOP00 !")
	nRetorno := TCSQLExec("DROP VIEW "+c1VWQUERY)
	lRet := .F.
	Return(lRet)
Endif

c3VWQUERY := "VW05_SALDOS_A_CLASSIFICAR_"+DTOS(DATE())+Substr(TIME(),1,2)+Substr(TIME(),4,2)+Substr(TIME(),7,2)
_cQuery := " CREATE VIEW "+c3VWQUERY
_cQuery += " AS "
_cQuery += " SELECT SD1.D1_COD          AS COMPONENTE, "
_cQuery += "        SD1.D1_LOCAL        AS ALMOXARIFADO, "
_cQuery += "        SUM(SD1.D1_QUANT)   AS QUANTIDADE "
_cQuery += " FROM "+retsqlname("SD1")+" SD1 "
_cQuery += " WHERE SD1.D1_TES = '' AND SD1.D_E_L_E_T_ <> '*' AND SD1.D1_FILIAL = '"+xFILIAL("SD1")+"' "  //cFILANT
_cQuery += " AND   SUBSTRING(SD1.D1_COD,1,15) <> 'PROD. IMPORTADO' "
_cQuery += " GROUP BY SD1.D1_COD, SD1.D1_LOCAL "
_cQuery += " UNION "
_cQuery += " SELECT SWN.WN_PRODUTO      AS COMPONENTE, "
_cQuery += "        SB1.B1_LOCPAD       AS ALMOXARIFADO, "
_cQuery += "        SUM(SWN.WN_QUANT)   AS QUANTIDADE "
_cQuery += " FROM "+retsqlname("SWN")+" SWN "
_cQuery += " INNER JOIN "+retsqlname("SB1")+" SB1 ON SB1.B1_COD = SWN.WN_PRODUTO AND SB1.D_E_L_E_T_<> '*' AND B1_FILIAL = '"+xFILIAL("SB1")+"' "  //cFILANT
_cQuery += " INNER JOIN "+retsqlname("SD1")+" SD1 ON SD1.D1_DOC = SWN.WN_DOC AND SD1.D1_SERIE = SWN.WN_SERIE AND SD1.D1_FORNECE = SWN.WN_FORNECE AND SD1.D1_LOJA = SWN.WN_LOJA AND SD1.D_E_L_E_T_ <> '*' AND SD1.D1_FILIAL = '"+xFILIAL("SD1")+"' "  //cFILANT
_cQuery += " WHERE SWN.D_E_L_E_T_ <> '*' " //AND SWN.WN_FILIAL = ''
_cQuery += " AND   SUBSTRING(SD1.D1_COD,1,15) = 'PROD. IMPORTADO' AND SD1.D1_TES = '' "
_cQuery += " GROUP BY SWN.WN_PRODUTO, SB1.B1_LOCPAD "

nRetorno := TCSQLExec(_cQuery)

If nRetorno <> 0
	Alert("Falha na criacao de View Temporaria, informe ao GDSI, rotina WLIBOP00 !")
	nRetorno := TCSQLExec("DROP VIEW "+c1VWQUERY)
	nRetorno := TCSQLExec("DROP VIEW "+c2VWQUERY)
	lRet := .F.
	Return(lRet)
Endif

// Final Views

// Inicio Select
_cQuery := " SELECT COUNT(*) AS TOTAL "
_cQuery += " FROM "+retsqlname("SD4")+" SD4 "
_cQuery += " INNER JOIN "+c2VWQUERY+" VW02 ON SD4.D4_OP = VW02.OP "
_cQuery += " INNER JOIN "+retsqlname("SB2")+" SB2 ON SB2.B2_COD = SD4.D4_COD AND SB2.B2_LOCAL = SD4.D4_LOCAL AND SB2.D_E_L_E_T_ <> '*' AND SB2.B2_FILIAL = '"+xFILIAL("SB2")+"' "  //cFILANT
_cQuery += " INNER JOIN "+retsqlname("SB1")+" SB1 ON SB1.B1_COD = SD4.D4_COD                                 AND SB1.D_E_L_E_T_ <> '*' AND SB1.B1_FILIAL = '"+xFILIAL("SB1")+"' "  //cFILANT
_cQuery += " WHERE SD4.D_E_L_E_T_ <> '*'  "
_cQuery += " AND   SD4.D4_QUANT    > 0    "
_cQuery += " AND   SD4.D4_FILIAL   = '"+xFILIAL("SD4")+"' "  //cFILANT
cArqTemp:= "SEL04_RELACAO_COMPONENTES_X_OPS_EM_ABERTO_POR_PRIORIDADE_COUNT_"+DTOS(DATE())+Substr(TIME(),1,2)+Substr(TIME(),4,2)+Substr(TIME(),7,2)
TCQUERY _cQuery ALIAS &cArqTemp NEW
dbSelectArea(cArqTemp) //Result Set de Query com dados de movimentacao ja pre-compilados
dbgotop()
xTOTALREG := TOTAL
ProcRegua(TOTAL) // Seta regua para incremento posterior
dbCloseArea()

_cQuery := " SELECT VW02.PRIORIDADE       AS PRIORIDADE, "
_cQuery += "        MAX(DATA_PRI)         AS DATA_PRI, "
_cQuery += "        MAX(HORA_PRI)         AS HORA_PRI, "
_cQuery += "        MAX(C2_PRIOR)         AS C2_PRIOR, "
_cQuery += "        MAX(SD4.D4_OP)        AS OP, "
_cQuery += "        MAX(VW02.PRODUTO)     AS PRODUTO, "
_cQuery += "        MAX(DESCRICAO)        AS DESC_PROD, "
_cQuery += "        MAX(TIPO)             AS TIPO_PROD, "
_cQuery += "        MAX(ALMOX_PROD)       AS LOCAL_OP, "
_cQuery += "        MAX(DATA_INI)         AS DATA_INI, "
_cQuery += "        MAX(DATA_FIM)         AS DATA_FIM, "
_cQuery += "        MAX(SITUACAO)         AS SITUACAO, "
_cQuery += "        MAX(OBSERVACAO)       AS OBSERVACAO, "
_cQuery += "        MAX(DATA_ENCER)       AS DATA_ENCER, "
_cQuery += "        MAX(EMISSAO_OP)       AS EMISSAO_OP, "
_cQuery += "        MAX(VW02.QUANTIDADE)  AS QUANT_OP, "
_cQuery += "        MAX(SALDO_OP)         AS SALDO_OP, "
_cQuery += "        MAX(LIBERADA)         AS QUANT_LIB, "
_cQuery += "        MAX(ESTORNADA)        AS QUANT_ESTOR, "
_cQuery += "        MAX(PRODUZIDA)        AS QUANT_PRO, "
_cQuery += "        MAX(SALDO_A_PRODUZIR) AS SALDO_A_PRODUZIR, "
_cQuery += "        MAX(SALDO_A_LIBERAR)  AS SALDO_A_LIBERAR, "
_cQuery += "        SD4.D4_COD            AS COMPONENTE, "
_cQuery += "        SD4.D4_LOCAL          AS ALMOX_COMP, "
_cQuery += "        MAX(SB1.B1_DESC)      AS DESC_COMP, "
_cQuery += "        MAX(SB1.B1_UM)        AS UNID_COMP, "
_cQuery += "        MAX(SB1.B1_TIPO)      AS TIPO_COMP, "
_cQuery += "        SUM(SD4.D4_QTDEORI)   AS D4_QTDEORI, "
_cQuery += "        SUM(SD4.D4_QUANT)     AS D4_QUANT, "
_cQuery += "        MAX(SB2.B2_QATU)      AS SALDO_FISICO, "
_cQuery += "        CASE "
_cQuery += "           WHEN MAX(VW05.QUANTIDADE) IS NOT NULL THEN MAX(VW05.QUANTIDADE) "
_cQuery += "           ELSE MAX(SB2.B2_NAOCLAS) "
_cQuery += "        END                   AS SALDO_A_CLASSIFICAR, "
_cQuery += "        MAX(SB2.B2_SALPEDI)   AS SALDO_EM_PEDIDO "
_cQuery += " FROM "+retsqlname("SD4")+" SD4 "
_cQuery += " INNER JOIN "+c2VWQUERY+" VW02 ON SD4.D4_OP = VW02.OP "
_cQuery += " INNER JOIN "+retsqlname("SB2")+" SB2 ON SB2.B2_COD = SD4.D4_COD AND SB2.B2_LOCAL = SD4.D4_LOCAL AND SB2.D_E_L_E_T_ <> '*' AND SB2.B2_FILIAL = '"+xFILIAL("SB2")+"' "  //cFILANT
_cQuery += " INNER JOIN "+retsqlname("SB1")+" SB1 ON SB1.B1_COD = SD4.D4_COD                                 AND SB1.D_E_L_E_T_ <> '*' AND SB1.B1_FILIAL = '"+xFILIAL("SB1")+"' "  //cFILANT
_cQuery += " LEFT  JOIN "+c3VWQUERY+" VW05 ON VW05.COMPONENTE = SD4.D4_COD AND VW05.ALMOXARIFADO = SD4.D4_LOCAL "
_cQuery += " WHERE SD4.D_E_L_E_T_ <> '*' "
_cQuery += " AND   SD4.D4_QUANT    > 0 "
_cQuery += " AND   SD4.D4_FILIAL   = '"+xFILIAL("SD4")+"' "  //cFILANT
_cQuery += " GROUP BY  VW02.PRIORIDADE, SD4.D4_COD, SD4.D4_LOCAL "
_cQuery += " ORDER BY  VW02.PRIORIDADE, SD4.D4_COD, SD4.D4_LOCAL "

cArqTemp:= "SEL03_RELACAO_COMPONENTES_X_OPS_EM_ABERTO_POR_PRIORIDADE_"+DTOS(DATE())+Substr(TIME(),1,2)+Substr(TIME(),4,2)+Substr(TIME(),7,2)
TCQUERY _cQuery ALIAS &cArqTemp NEW
dbSelectArea(cArqTemp) //Result Set de Query com dados de movimentacao ja pre-compilados
dbgotop()

While !Eof()
	
	
	
	xOP               := OP                                                                                 //1 - O.P. Numero
	xPRODUTO          := PRODUTO                                                                            //2 - Produto
	xLOCAL            := LOCAL_OP                                                                           //3 - ALMOXARIFADO DE REGISTRO DE APONTAMENTO DA OP
	xSALDO_OP         := SALDO_OP                                                                           //4 - Saldo da O.P
	xQUANT_OP         := QUANT_OP                                                                           //5 - Quantid. Original
	xDAT_INI          := Ctod(SubStr(DATA_INI,7,2)+"/"+SubStr(DATA_INI,5,2)+"/"+SubStr(DATA_INI,1,4))       //6 - DATA PREVISTA PARA INICIO DA PRODUCAO
	xDAT_FIM          := Ctod(SubStr(DATA_FIM,7,2)+"/"+SubStr(DATA_FIM,5,2)+"/"+SubStr(DATA_FIM,1,4))       //7 - DATA PREVISTA PARA FINAL  DA PRODUCAO
	xSITUACAO         := SITUACAO                                                                           //8 - SITUACAO DA OP
	xOBSERVACAO       := OBSERVACAO                                                                         //9 - OBSERVACAO
	xSALDO_A_PRODUZIR := SALDO_A_PRODUZIR                                                                   //10- Qtd.Disponibiliz. Para Producao
	xDAT_ENCER        := Ctod(SubStr(DATA_ENCER,7,2)+"/"+SubStr(DATA_ENCER,5,2)+"/"+SubStr(DATA_ENCER,1,4)) //11- DATA DO ENCERRAMENTO DA OP
	xSALDO_A_LIBERAR  := SALDO_A_LIBERAR                                                                    //12- Quantididade a Disponibilizar
	xPRIORIDADE       := PRIORIDADE                                                                         //13- PRIORIDADE
	xQUANT_ESTOR      := QUANT_ESTOR                                                                        //14- Quantid.Cancelada
	xQUANT_PRO        := QUANT_PRO                                                                          //15- Quantid.Produzida
	xSaldo_dispro     := 0                                                                                  //16- Saldo Disponivel a Produzir
	xTIPO_PROD        := TIPO_PROD                                                                          //17- TIPO
	xDESC_PROD        := SUBSTR(DESC_PROD,1,30)                                                             //18- Descricao do Produto
	xEMISSAO_OP       := Ctod(SubStr(EMISSAO_OP,7,2)+"/"+SubStr(EMISSAO_OP,5,2)+"/"+SubStr(EMISSAO_OP,1,4)) //19- Emissao
	
	
	xFlag         := .T.
	
	While PRIORIDADE == xPRIORIDADE .And. !Eof()
		
		//Calulando Saldo Disponivel por componente e local
		
		
		xSaldo_emp    := D4_QUANT - ( (xSALDO_A_PRODUZIR / xQUANT_OP) * D4_QTDEORI )
		
		nPos := 0
		nPos := ASCAN(aSaldoEst, {|aVal| aVal[1] == COMPONENTE+ALMOX_COMP})
		
		If nPos == 0
			AADD(aSaldoEst,{COMPONENTE+ALMOX_COMP;
			,               SALDO_FISICO        - ( (xSALDO_A_PRODUZIR / xQUANT_OP) * D4_QTDEORI );
			,               SALDO_A_CLASSIFICAR; // - ( (xSALDO_A_LIBERAR  / xQUANT_OP) * D4_QTDEORI );
			,               SALDO_EM_PEDIDO })  // - ( (xSALDO_A_LIBERAR  / xQUANT_OP) * D4_QTDEORI )    })
		Else
			
			If (!xFlag) .And. ( ( aSaldoEst[ASCAN(aSaldoEst, {|aVal| aVal[1] == COMPONENTE+ALMOX_COMP}) ,2] / D4_QTDEORI ) * xSALDO_A_LIBERAR ) < x1Saldo_dispro
				x1Saldo_dispro :=  ( aSaldoEst[ASCAN(aSaldoEst, {|aVal| aVal[1] == COMPONENTE+ALMOX_COMP}) ,2] / D4_QTDEORI ) * xSALDO_A_LIBERAR
			Endif
			
			If x1Saldo_dispro < xSALDO_A_LIBERAR
				aSaldoEst[nPos,3] := aSaldoEst[nPos,3] - ( (xSALDO_A_LIBERAR  / xQUANT_OP) * D4_QTDEORI )
				If aSaldoEst[nPos,3] <= 0
					aSaldoEst[nPos,4] := aSaldoEst[nPos,4] - ( (xSALDO_A_LIBERAR  / xQUANT_OP) * D4_QTDEORI )
				Endif
			Endif
			
			aSaldoEst[nPos,2] := aSaldoEst[nPos,2] -  ( (xSALDO_A_PRODUZIR / xQUANT_OP) * D4_QTDEORI )
		Endif
		
		
		If xFlag
			x1Saldo_dispro :=  ( aSaldoEst[ASCAN(aSaldoEst, {|aVal| aVal[1] == COMPONENTE+ALMOX_COMP}) ,2] / D4_QTDEORI ) * xSALDO_A_LIBERAR
		Endif
		
		
		AADD(aListaCP,  {xOP;                                          //1 - O.P. Numero
		,    COMPONENTE+"/"+ALMOX_COMP;                                //2 - Componente/Alm
		,    D4_QTDEORI;                                               //3 - Quantid. Original
		,    D4_QUANT;                                                 //4 - Saldo do Empenho
		,    Iif(nPos == 0, SALDO_FISICO, aSaldoEst[nPos,2]+D4_QUANT); //5 - Sld.Disp Estoque
		,    xOP + COMPONENTE+"/"+ALMOX_COMP;                          //6 - OP + Componente/Local
		,    DESC_COMP;                                                //7 - Descricao do Componente
		,    TIPO_COMP;                                                //8 - Tipo
		,    UNID_COMP;                                                //9 - UN
		,    Iif( x1Saldo_dispro < xSALDO_A_LIBERAR, Iif(nPos == 0,SALDO_A_CLASSIFICAR, aSaldoEst[nPos,3]+( (xSALDO_A_LIBERAR  / xQUANT_OP) * D4_QTDEORI ) ), 0);     //10- Sld a Classificar
		,    Iif( x1Saldo_dispro < xSALDO_A_LIBERAR, Iif(nPos == 0,SALDO_EM_PEDIDO    , aSaldoEst[nPos,4]+( (xSALDO_A_LIBERAR  / xQUANT_OP) * D4_QTDEORI ) ), 0);     //11- Sld em Pedido
		,    PRIORIDADE;                                               //12 - PRIORIDADE
		,    ALMOX_COMP  } )                                           //13 - ALMOXARIFADO_EMPENHO
		
		If xFlag
			xSaldo_dispro :=  ( aSaldoEst[ASCAN(aSaldoEst, {|aVal| aVal[1] == COMPONENTE+ALMOX_COMP}) ,2] / D4_QTDEORI ) * xSALDO_A_LIBERAR
			xFlag := .F.
			
		ElseIf  ( ( aSaldoEst[ASCAN(aSaldoEst, {|aVal| aVal[1] == COMPONENTE+ALMOX_COMP}) ,2] / D4_QTDEORI ) * xSALDO_A_LIBERAR ) < xSaldo_dispro
			xSaldo_dispro :=  ( aSaldoEst[ASCAN(aSaldoEst, {|aVal| aVal[1] == COMPONENTE+ALMOX_COMP}) ,2] / D4_QTDEORI ) * xSALDO_A_LIBERAR
			
		Endif
		
		
		dbSkip()
		
		Incproc()
		
	Enddo
	
	
	AADD(aRelOP, {xOP;                     //1 - O.P. Numero
	,	           xPRODUTO;                //2 - Produto
	,             xLOCAL;                  //3 - ALMOXARIFADO DE REGISTRO DE APONTAMENTO DA OP
	,             xSALDO_OP;               //4 - Saldo da O.P
	,             xQUANT_OP;               //5 - Quantid. Original
	,             xDAT_INI;                //6 - DATA PREVISTA PARA INICIO DA PRODUCAO
	,             xDAT_FIM;                //7 - DATA PREVISTA PARA FINAL  DA PRODUCAO
	,             xSITUACAO;               //8 - SITUACAO DA OP
	,             xOBSERVACAO;             //9 - OBSERVACAO
	,             xSALDO_A_PRODUZIR;       //10- Qtd.Disponibiliz. Para Producao
	,             xDAT_ENCER;              //11- DATA DO ENCERRAMENTO DA OP
	,             xSALDO_A_LIBERAR;        //12- Quantididade a Disponibilizar
	,             xPRIORIDADE;             //13- PRIORIDADE
	,             xQUANT_ESTOR;            //14- Quantid.Cancelada
	,             xQUANT_PRO;              //15- Quantid.Produzida
	,             xSaldo_dispro;           //16- Saldo Disponivel a Produzir
	,             xTIPO_PROD;              //17- TIPO
	,             xDESC_PROD;              //18- Descricao do Produto
	,             xEMISSAO_OP  })          //19- Emissao
	
Enddo
dbCloseArea()


//FERRAMENTAL
_cQuery := " SELECT OP, "
_cQuery += "        ZZD.ZZD_CODFER AS CODIGO, "
_cQuery += "        SB1.B1_DESC    AS DESCRICAO "
_cQuery += " FROM "+retsqlname("ZZD")+" ZZD "
_cQuery += " INNER JOIN "+retsqlname("SB1")+" SB1 ON SB1.B1_COD =  ZZD.ZZD_CODFER AND SB1.D_E_L_E_T_<>'*' AND SB1.B1_FILIAL = '"+xFILIAL("SB1")+"' "  //cFILANT
_cQuery += " INNER JOIN "+c2VWQUERY+" VW02 ON VW02.PRODUTO = ZZD.ZZD_CODIGO "
_cQuery += " WHERE ZZD.D_E_L_E_T_ <> '*' AND ZZD.ZZD_FILIAL = '"+xFILIAL("ZZD")+"' "  //cFILANT
cArqTemp:= "SEL05_RELACAO_FERRAMENTAL_X_OPS_EM_ABERTO_POR_PRIORIDADE_"+DTOS(DATE())+Substr(TIME(),1,2)+Substr(TIME(),4,2)+Substr(TIME(),7,2)
TCQUERY _cQuery ALIAS &cArqTemp NEW
dbSelectArea(cArqTemp) //Result Set de Query com dados de movimentacao ja pre-compilados
dbgotop()

While !Eof()
	nPos := 0
	nPos := ASCAN(aListaFerr, {|aVal| aVal[1]+aVal[2] == OP+CODIGO})
	If nPos == 0
		AADD(aListaFerr, {OP;              //Ordem de Producao
		,                 CODIGO;          //Codigo Ferramenta
		,                 DESCRICAO })     //Descricao
	Endif
	
	dbSkip()
Enddo
dbCloseArea()

//LOCALIZACAO
_cQuery := " SELECT SD4.D4_COD     AS COMPONENTE, "


// Prima 20181022 A pedido de Anderson
If MV_par10 == 1  //Usa Localização 1 = do empenho SD4_LOCAL  2 = 	Armaz. 21
		_cQuery += "        SD4.D4_LOCAL   AS ALMOXARIFADO, "
Else 
		_cQuery += "        '21'  AS ALMOXARIFADO, "
Endif
// Prima 20181022 A pedido de Anderson

_cQuery += "        ZZA.ZZA_LOCALI AS LOCALIZACAO, "
_cQuery += "        ZZA.ZZA_LOTE   AS LOTE "
_cQuery += " FROM "+retsqlname("ZZA")+" ZZA "


// Prima 20181022 A pedido de Anderson
If MV_par10 == 1  //Usa Localização 1 = do empenho SD4_LOCAL  2 = 	Armaz. 21
		_cQuery += " INNER JOIN "+retsqlname("SD4")+" SD4 ON SD4.D4_COD = ZZA.ZZA_COD AND SD4.D4_LOCAL = ZZA.ZZA_LOCAL AND SD4.D_E_L_E_T_ <> '*' AND SD4.D4_FILIAL = '"+xFILIAL("SD4")+"' "  //cFILANT
Else
		_cQuery += " INNER JOIN "+retsqlname("SD4")+" SD4 ON SD4.D4_COD = ZZA.ZZA_COD AND '21'  = ZZA.ZZA_LOCAL AND SD4.D_E_L_E_T_ <> '*' AND SD4.D4_FILIAL = '"+xFILIAL("SD4")+"' "  //cFILANT
Endif
// Prima 20181022 A pedido de Anderson



_cQuery += " INNER JOIN "+c2VWQUERY+" VW02 ON SD4.D4_OP = VW02.OP "
_cQuery += " WHERE ZZA.D_E_L_E_T_ <> '*'  "
_cQuery += " ORDER BY SD4.D4_COD, SD4.D4_LOCAL, ZZA.ZZA_LOCALI "

cArqTemp:= "SEL05_RELACAO_FERRAMENTAL_X_OPS_EM_ABERTO_POR_PRIORIDADE_"+DTOS(DATE())+Substr(TIME(),1,2)+Substr(TIME(),4,2)+Substr(TIME(),7,2)
TCQUERY _cQuery ALIAS &cArqTemp NEW
dbSelectArea(cArqTemp) //Result Set de Query com dados de movimentacao ja pre-compilados
dbgotop()

While !Eof()
	xCOMPONENTE := COMPONENTE+"/"+ALMOXARIFADO
	xLOCALIZACAO:= LOCALIZACAO
	xLOTE       := ""
	While  COMPONENTE+"/"+ALMOXARIFADO+LOCALIZACAO ==     xCOMPONENTE+xLOCALIZACAO .And. !Eof()
		
		nPos := ASCAN(aLOCALIZACAO, {|aVal| aVal[1]+aVal[2] == xCOMPONENTE+xLOCALIZACAO})
		If nPos == 0
			AADD(aLOCALIZACAO, {xCOMPONENTE,xLOCALIZACAO,Alltrim(LOTE)})
		Else
			If AT(LOTE,aLOCALIZACAO[nPos,3]) == 0
				aLOCALIZACAO[nPos,3] := Alltrim(aLOCALIZACAO[nPos,3]+Iif(Len(aLOCALIZACAO[nPos,3])<39,"/"+LOTE,Iif(Len(aLOCALIZACAO[nPos,3])==39,"/Etc.."," ")))
			Endif
		Endif
		
		dbSkip()
	Enddo
Enddo
dbCloseArea()



//
aRelOP      := ASORT(aRelOP       ,,, { |x, y| x[13]     < y[13]})
aListaCP    := ASORT(aListaCP     ,,, { |x, y| x[1]+x[2] < y[1]+y[2]})
aListaFerr  := ASORT(aListaFerr   ,,, { |x, y| x[1]+x[2] < y[1]+y[2]})
aLOCALIZACAO:= ASORT(aLOCALIZACAO ,,, { |x, y| x[1]+x[2] < y[1]+y[2]})

Return


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fImprime ³ Autor ³ Eduardo Arcieri     ³ Data ³ 18.06.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
/*/
Static Function fImprime()


If Empty(aRelOP)
	Return
Endif

SetRegua(len(aRelOP))

nFlagImp := .F.
lFlagP   := .F.

For I := 1 To Len(aRelOP)
	
	If aRelOP[I,1] >= MV_par01 .And. aRelOP[I,1] <= MV_par02;
		.And. aRelOP[I,19] >= MV_par03;
		.And. aRelOP[I,19] <= MV_par04
		
		If mv_par05 == 1  //Imprime Ordem de Producao
			
			nTipo:= 1  //1=Ordem de Producao 2=Listagem de Acompanhamento 3=Capa de OP
			li   := 80
			nPos := 0
			nPos := ASCAN(aListaCP, {|aVal| aVal[1] == aRelOP[I,1]})
			lFlagP:= .F.
			If nPos <> 0
				
				While aListaCP[nPos,1] == aRelOP[I,1]
					
					If li > 50
						CabecOp()
						lFlagP:= .T.
					Endif
					
					++li
					@ li, 000 Psay Substr(aListaCP[nPos,2],1,15)
					@ li, 016 Psay SubStr(aListaCP[nPos,7],1,30)
					@ li, 047 Psay "|"
					@ li, 049 Psay aListaCP[nPos,9]
					@ li, 052 Psay "|"
					@ li, 054 Psay transform(aListaCP[nPos,4], "@E 999999.999999")
					@ li, 068 Psay "|"
					@ li, 070 Psay Iif(npos<>0, transform(Iif(aListaCP[npos,5] <=0, aListaCP[nPos,4],Iif(aListaCP[npos,5] > aListaCP[nPos,4], 0,  aListaCP[nPos,4]-aListaCP[npos,5])), "@E 999999.999999"), transform(0.00, "@E 999999.999999"))
					@ li, 084 Psay "|"
					@ li, 086 Psay aListaCP[nPos,13]
					@ li, 090 Psay "|"
					
					n1Pos := 0
					n1Pos := ASCAN(aLOCALIZACAO, {|aVal| aVal[1] == aListaCP[nPos,2]})
					
					If n1Pos <> 0
						
						While aLOCALIZACAO[n1Pos,1] == aListaCP[nPos,2]
							
							@ li, 092 Psay SubStr(aLOCALIZACAO[n1Pos,2],1,8)
							@ li, 101 Psay "|"
							@ li, 103 Psay aLOCALIZACAO[n1Pos,3]
							
							If Len(aLOCALIZACAO) == n1Pos
								Exit
							ElseIf aLOCALIZACAO[n1Pos+1,1] <> aListaCP[nPos,2]
								Exit
							Endif
							
							n1Pos++
							
							li++
							@ li, 090 Psay "|"
							
							If li > 50
								CabecOp()
							Endif
							
						Enddo
						
					Endif
					
					If Len(aListaCP) == nPos
						Exit
						
					ElseIf aListaCP[nPos+1,1] <> aRelOP[I,1]
						Exit
						
					Endif
					
					nPos++
					
					
				Enddo
				
			Endif
			
			If lFlagP
			    li++
				If li < 50
					For _x1 := Li to 50
						@ Li  ,00 PSAY " "
						li := li + 1
					Next _x1
				Endif
				
				li := li + 2
				@ li  ,00 PSAY PADC("OBS: O saldo de estoque disponivel considerado nesta listagem esta calculado confome ",130)
				li := li + 1
				@ li  ,00 PSAY PADC("   : prioridade de geracao e liberacao das ordens de producao.                       ",130)
				
			Endif
			
		Endif
		
		If mv_par06 == 1 //Imprime Lista de Acompanhamento
			
			nTipo := 2  //1=Ordem de Producao 2=Listagem de Acompanhamento 3=Capa de OP
			li    := 80
			lFlagP:= .F.
			nPos  := 0
			nPos  := ASCAN(aListaCP, {|aVal| aVal[1] == aRelOP[I,1]})
			
			If nPos <> 0
				
				While aListaCP[nPos,1] == aRelOP[I,1]
					
					If li > 50
						CabecOp()
						lFlagP := .T.
					Endif
					
					++li
					@ li, 000 Psay Substr(aListaCP[nPos,2],1,15)
					@ li, 016 Psay SubStr(aListaCP[nPos,7],1,30)
					@ li, 047 Psay "|"
					@ li, 049 Psay aListaCP[nPos,9]
					@ li, 052 Psay "|"
					@ li, 054 Psay transform(aListaCP[nPos,3], "@E 999999.999999")
					@ li, 084 Psay "|"
					@ li, 086 Psay aListaCP[nPos,13]
					@ li, 090 Psay "|"
			
					n9Pos := 0
					n9Pos := ASCAN(aLOCALIZACAO, {|aVal| aVal[1] == aListaCP[nPos,2]})
					
					If n9Pos <> 0
						
						While aLOCALIZACAO[n9Pos,1] == aListaCP[nPos,2]
							
							@ li, 092 Psay SubStr(aLOCALIZACAO[n9Pos,2],1,8)
							@ li, 101 Psay "|"
							@ li, 103 Psay aLOCALIZACAO[n9Pos,3]
							
							If Len(aLOCALIZACAO) == n9Pos
								Exit
							ElseIf aLOCALIZACAO[n9Pos+1,1] <> aListaCP[nPos,2]
								Exit
							Endif
							
							n9Pos++
							
							li++
							@ li, 090 Psay "|"
							
							If li > 50
								CabecOp()
							Endif
							
						Enddo
						
					Endif
					
					If Len(aListaCP) == nPos
						Exit
					ElseIf aListaCP[nPos+1,1] <> aRelOP[I,1]
						Exit
					Endif
					
					nPos++
					
				Enddo
				
				n1Pos := 0
				n1Pos := ASCAN(aListaFerr, {|aVal| aVal[1] == aRelOP[I,1]})
				
				If n1Pos <> 0
					
					lSubTitulo := .T.
					
					While aListaFerr[n1Pos,1] == aRelOP[I,1]
						
						If lSubTitulo
							li := li +2
							@ li, 000 PSAY "F E R R A M E N T A S:"
							li++
							lSubTitulo := .F.
							
						Endif
						
						li++
						@ li, 13 PSAY aListaFerr[n1Pos,2] + " - " +  Substr(aListaFerr[n1Pos,3],1,30)
						
						If Len(aListaFerr)
							Exit
							
						ElseIf aListaFerr[n1Pos+1,1] <> aRelOP[I,1]
							Exit
							
						Endif
						
						n1Pos++
						If li > 50
							CabecOp()
							lSubTitulo := .T.
							
						Endif
						
					Enddo
					
				Endif
				
			Endif
			
			If lFlagP
			    li++
				If li < 50
					li := li + 1
					For _x1 := Li to 50
						@ Li  ,00 PSAY " "
						li := li + 1
					Next _x1
					
				Endif
				
				@ Li  ,40 PSAY "      _____________________           ______________          ____/____  /____"
				li := li + 1
				@ Li  ,40 PSAY "          ALMOXARIFADO                     VISTO                   DATA "
				
			Endif
			
		Endif
		
		
		If mv_par07 == 1  //Imprime Capa da Ordem de Producao
			
			nTipo  := 3  //1=Ordem de Producao 2=Listagem de Acompanhamento 3=Capa de OP
			CabecOp()
			
			++li
			@ li,0 PSAY "+" + replicate("=", 115)+ "+"
			++li
			@ li,0 PSAY "|       DATA        |       PROD       |      SALDO       |       DPRO       |EXPEDICAO/ALMOXAR.|       PCP         |"
			++li
			@ li,0 PSAY "+" + replicate("=", 115)+ "+"
			++li
			for _nSeq := 1 to 13
				@ li,0 PSAY "|                   |                  |                  |                  |                  |                   |"
				++li
				@ li,0 PSAY "|-------------------------------------------------------------------------------------------------------------------|"
				++li
			next _nSeq
			
			@ li,0 PSAY "|                   |                  |                  |                  |                  |                   |"
			++li
			@ li,0 PSAY "+" + replicate("=", 115) + "+"
			++li
			@ li,0 PSAY "| OBS :" + space(109) + "|"
			++li
			@ li,0 PSAY "|" + space(115) + "|"
			++li
			@ li,0 PSAY "|" + space(115) + "|"
			++li
			@ li,0 PSAY "+" + replicate("=", 115) + "+"
			++li
			
			for _x1 := Li to 50
				@ Li, 00 PSAY " "
				++li
			next _x1
			
			@ Li, 40 PSAY "      _____________________           ______________          ____/____  /____"
			++li
			@ Li, 40 PSAY "          ALMOXARIFADO                     VISTO                   DATA "
		Endif
		
		
		If mv_par08 == 1 //Imprime Lista de Pendencias e Base for igual a Liberacao
			
			If ( (aRelOP[I,12] > 0) .And. (aRelOP[I,16] < aRelOP[I,12]) ) //Se Saldo disponivel a produzir for menor que saldo a liberar para a OP
				
				nTipo:= 4  //1=Ordem de Producao 2=Listagem de Acompanhamento 3=Capa de OP 4=Lista de Pendencias
				nPos := 0
				nPos := ASCAN(aListaCP, {|aVal| aVal[1] == aRelOP[I,1]})
				li   := 80
				lFlagP := .F.
				If nPos <> 0
					While aListaCP[nPos,1] == aRelOP[I,1]
						
						If Iif(aListaCP[npos,5] <=0, .T., Iif(aListaCP[npos,5] < aListaCP[nPos,4], .T., .F.))
							
							If li > 50
								CabecOp()
								lFlagP := .T.
							Endif
							
							++li
							@ li, 000 Psay Substr(aListaCP[nPos,2],1,15)
							@ li, 016 Psay SubStr(aListaCP[nPos,7],1,30)
							@ li, 047 Psay "|"
							@ li, 049 Psay aListaCP[nPos,9]
							@ li, 052 Psay "|"
							@ li, 054 Psay Iif(npos<>0, transform(Iif(aListaCP[npos,5] <=0, aListaCP[nPos,4],Iif(aListaCP[npos,5] > aListaCP[nPos,4], 0,  aListaCP[nPos,4]-aListaCP[npos,5])), "@E 999999.999999"), transform(0.00, "@E 999999.999999"))
							@ li, 067 Psay "|"
							@ li, 069 Psay aListaCP[nPos,13]
							
							
						Endif
						
						If Len(aListaCP) == nPos
							Exit
						ElseIf aListaCP[nPos+1,1] <> aRelOP[I,1]
							Exit
						Endif
						
						nPos++
						
						if li > 50
							CabecOp()
						Endif
					Enddo
					
					If lFlagP
					    li++
						If li < 50
							For _x1 := Li to 50
								@ Li  ,00 PSAY " "
								li := li + 1
							Next _x1
						Endif
						
						li := li + 2
						@ li  ,00 PSAY PADC("OBS: O saldo de estoque disponivel considerado nesta listagem esta calculado confome ",130)
						li := li + 1
						@ li  ,00 PSAY PADC("   : prioridade de geracao e liberacao das ordens de producao.                       ",130)
						
					Endif
					
				Endif
			Endif
		Endif
		
	Endif
	
	Incregua()
	
Next

If lFlagP
	eject
	//Roda(cbcont,cbtxt,"M")
Endif

return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ CabecOp  ³ Autor ³ Paulo Boschetti       ³ Data ³ 07/07/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao³ Monta o cabecalho da Ordem de Producao                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function CabecOp()


titulo1 := Iif(nTipo == 1, "O R D E M     D E     P R O D U C A O", Iif(nTipo == 2, "L I S T A G E M    D E    A C O M P A N H A M E N T O", Iif(nTipo == 3,"C A P A      D E    .O.P","L I S T A G E M   D E   P E N D E N C I A S")))
cabec(titulo1, cabec1, cabec2, nomeprog, "M", 15)

++li
@ Li, 00 Psay "Numero da Ordem de Producao: " + aRelOP[I,1]
++li
@ Li, 00 Psay "Codigo Nitere..............: " + aRelOP[I,2] +  "           Modulo............: " + aRelOP[I,18]
++li
@ Li, 00 Psay "Almoxarifado Destino.......: " + aRelOP[I,3]
++li
@ Li, 00 Psay "Quantidade a ser Produzida :"
@ Li, 28 Psay aRelOP[I,4] Picture PesqPictQt("C2_QUANT", 18)
@ Li, 61 Psay "Quantidade Original da O.P.:"
@ Li, 89 Psay aRelOP[I,5]  PICTURE PesqPictQt("C2_QUANT",18)
++li
@ Li, 00 Psay "Quant.Disponib.P/Producao  :"
@ Li, 28 Psay aRelOP[I,10] Picture PesqPictQt("C2_QUANT", 18)
@ Li, 61 Psay "Quant.a Disponib.p/Producao:"
@ Li, 89 Psay aRelOP[I,12]  PICTURE PesqPictQt("C2_QUANT",18)
++li
@ Li, 00 Psay "Data Inicio Prev...........:    " + dtoc(aRelOP[I,6])
@ Li, 61 Psay "Data Fim    Prev...........:    " + dtoc(aRelOP[I,7])
++li

If empty(aRelOP[I,11])
	@ Li, 00 Psay "Status.....................:   OP Normal"
Else
	@ Li, 00 Psay "Status.....................:   OP Encerrada" + Iif( !empty(aRelOP[I,11]), " em "+Dtoc(aRelOP[I,11])," ")
Endif

@ Li, 61 Psay "Observacao................ : " + aRelOP[I,9]
++li
@ Li, 00 Psay replicate("*",133)
++li
If nTipo == 1
	@ Li, 00 Psay "CODIGO          DESCRICAO                      | UM |    QUANTIDADE |         FALTA | ALM |  LOCALIZ | LOTE"
	//             123456789012345 123456789012345678901234567890   12   999999.999999   999999.999999   12    12345678   XXXX/XXXX/XXXX/XXXX/XXXX/XXXX/XXXX/XXXX/XXXX/ETC...
	//                       1         2         3         4         5         6         7         8         9         0         1         2         3         4         5
	//             0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	
ElseIf nTipo == 2
	@ Li, 00 Psay "CODIGO          DESCRICAO                      | UM | QUANTIDADE                   | ALM | LOCALIZ  | LOTE"
	//             123456789012345 123456789012345678901234567890   12  999999.999999                   12    
	//                      1         2         3         4         5         6         7         8         9         0         1         2         3         4         5
	//             123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
ElseIf nTipo == 4
	@ Li, 00 Psay "CODIGO          DESCRICAO                      | UM |PENDENCIA(Qt) | ALM "
Endif
++li
@ Li, 00 Psay replicate("*",133)
++li

return



////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function AjustaSX1()

Local cAlias := alias()
Local aPerg  := {}
Local nI
Local nPerg

// Variaveis utilizadas para parametros
// mv_par01            // Da OP
// mv_par02            // Ate a OP
// mv_par03            // Da data
// mv_par04            // Ate a data
// mv_par05            // Imprime OP     == 1(Sim) 2(Nao)
// mv_par06            // Lista Acomp    == 1(Sim) 2(Nao)
// mv_par07            // Capa           == 1(Sim) 2(Nao)
// mv_par08            // Pendencias     == 1(Sim) 2(Nao)
// mv_par09            // Situacao       == 1(Em Aberto) 2(Encerrada)
//           1     2                       3                       4                       5         6    7   8  9  10   11  12          13           14  15  16  17  18           19  20  21  22  23        24  25  26  27  28            29  30  31  32  33  34  35  36  37  38

aadd(aPerg, {"01", "OP De             ? ", "OP De             ? ", "OP De             ? ", "mv_pa1", "C", 11, 0, 0, "G", "", "mv_par01", "   ", "", "", "", "", "   ", "", "", "", "", "      ", "", "", "", "", "          ", "", "", "", "", "", "", "", "", "SC2", ""})
aadd(aPerg, {"02", "OP Ate            ? ", "OP Ate            ? ", "OP Ate            ? ", "mv_pa2", "C", 11, 0, 0, "G", "", "mv_par02", "   ", "", "", "", "", "   ", "", "", "", "", "      ", "", "", "", "", "          ", "", "", "", "", "", "", "", "", "SC2", ""})
aadd(aPerg, {"03", "Data De           ? ", "Data De           ? ", "Data De           ? ", "mv_pa3", "D", 08, 0, 0, "G", "", "mv_par03", "   ", "", "", "", "", "   ", "", "", "", "", "      ", "", "", "", "", "          ", "", "", "", "", "", "", "", "", "   ", ""})
aadd(aPerg, {"04", "Data Ate          ? ", "Data Ate          ? ", "Data Ate          ? ", "mv_pa4", "D", 08, 0, 0, "G", "", "mv_par04", "   ", "", "", "", "", "   ", "", "", "", "", "      ", "", "", "", "", "          ", "", "", "", "", "", "", "", "", "   ", ""})
aadd(aPerg, {"05", "Imprime OP        ? ", "Imprime OP        ? ", "Imprime OP        ? ", "mv_pa5", "N", 01, 0, 0, "C", "", "mv_par05", "Sim", "", "", "", "", "Nao", "", "", "", "", "      ", "", "", "", "", "          ", "", "", "", "", "", "", "", "", "   ", ""})
aadd(aPerg, {"06", "Lista Acompanhamento", "Lista Acompanhamento", "Lista Acompanhamento", "mv_pa6", "N", 01, 0, 0, "C", "", "mv_par06", "Sim", "", "", "", "", "Nao", "", "", "", "", "      ", "", "", "", "", "          ", "", "", "", "", "", "", "", "", "   ", ""})
aadd(aPerg, {"07", "Imprime Capa OP   ? ", "Imprime Capa OP   ? ", "Imprime Capa OP   ? ", "mv_pa7", "N", 01, 0, 0, "C", "", "mv_par07", "Sim", "", "", "", "", "Nao", "", "", "", "", "      ", "", "", "", "", "          ", "", "", "", "", "", "", "", "", "   ", ""})
aadd(aPerg, {"08", "Lista Pendencias OP ", "Lista Pendencias OP ", "Lista Pendencias OP ", "mv_pa8", "N", 01, 0, 0, "C", "", "mv_par08", "Sim"      , "", "", "", "", "Nao", "", "", "", "", "      ", "", "", "", "", "          ", "", "", "", "", "", "", "", "", "   ", ""})
aadd(aPerg, {"09", "Apenas OPs          ", "Apenas OPs          ", "Apenas OPs          ", "mv_pa9", "N", 01, 0, 0, "C", "", "mv_par09", "Em Aberto", "", "", "", "", "Encerrada", "", "", "", "", "      ", "", "", "", "", "          ", "", "", "", "", "", "", "", "", "   ", ""})
aadd(aPerg, {"10", "Usa Localização					", "Usa Localização					", "Usa Localização					", "mv_paa", "N", 01, 0, 0, "C", "", "mv_par10", "Do Empenho", "", "", "", "", "Armaz.21", "", "", "", "", "      ", "", "", "", "", "          ", "", "", "", "", "", "", "", "", "   ", ""})

nPerg := len(aPerg)

dbSelectArea("SX1")
dbSetOrder(1)
dbGotop()
If dbseek(cPerg)
   dbSelectArea(cAlias)
   return()
Endif

for nI := 1 to nPerg
	if ! dbseek(cPerg + aPerg[nI][1])
		reclock("SX1", .T.)
		SX1->X1_GRUPO   := cPerg
		SX1->X1_ORDEM   := aPerg[nI][1]
		SX1->X1_PERGUNT := aPerg[nI][2]
		SX1->X1_PERSPA  := aPerg[nI][3]
		SX1->X1_PERENG  := aPerg[nI][4]
		SX1->X1_VARIAVL := aPerg[nI][5]
		SX1->X1_TIPO    := aPerg[nI][6]
		SX1->X1_TAMANHO := aPerg[nI][7]
		SX1->X1_DECIMAL := aPerg[nI][8]
		SX1->X1_PRESEL  := aPerg[nI][9]
		SX1->X1_GSC     := aPerg[nI][10]
		SX1->X1_VALID   := aPerg[nI][11]
		SX1->X1_VAR01   := aPerg[nI][12]
		SX1->X1_DEF01   := aPerg[nI][13]
		SX1->X1_DEFSPA1 := aPerg[nI][14]
		SX1->X1_DEFENG1 := aPerg[nI][15]
		SX1->X1_CNT01   := aPerg[nI][16]
		SX1->X1_VAR02   := aPerg[nI][17]
		SX1->X1_DEF02   := aPerg[nI][18]
		SX1->X1_DEFSPA2 := aPerg[nI][19]
		SX1->X1_DEFENG2 := aPerg[nI][20]
		SX1->X1_CNT02   := aPerg[nI][21]
		SX1->X1_VAR03   := aPerg[nI][22]
		SX1->X1_DEF03   := aPerg[nI][23]
		SX1->X1_DEFSPA3 := aPerg[nI][24]
		SX1->X1_DEFENG3 := aPerg[nI][25]
		SX1->X1_CNT03   := aPerg[nI][26]
		SX1->X1_VAR04   := aPerg[nI][27]
		SX1->X1_DEF04   := aPerg[nI][28]
		SX1->X1_DEFSPA4 := aPerg[nI][29]
		SX1->X1_DEFENG4 := aPerg[nI][30]
		SX1->X1_CNT04   := aPerg[nI][31]
		SX1->X1_VAR05   := aPerg[nI][32]
		SX1->X1_DEF05   := aPerg[nI][33]
		SX1->X1_DEFSPA5 := aPerg[nI][34]
		SX1->X1_DEFENG5 := aPerg[nI][35]
		SX1->X1_CNT05   := aPerg[nI][36]
		SX1->X1_F3      := aPerg[nI][37]
		SX1->X1_GRPSXG  := aPerg[nI][38]
		msunlock()
	endif
next nI

dbSelectArea(cAlias)

return







