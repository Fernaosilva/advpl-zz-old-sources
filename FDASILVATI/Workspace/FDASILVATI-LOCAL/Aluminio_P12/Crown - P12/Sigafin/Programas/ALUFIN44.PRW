#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#Include "TbiCode.ch"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUFIN44 ³ Autor ³ RICARDO LIMA          ³ Data ³ 04.12.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calcula Saldo de Pedido Liberado e atualiza no Cliente     ³±±
±±³          ³ Chamado: 324883                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³Chamado³  Motivo da Alteracao                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe      ³03/02/16³303631 ³ PROJETO A002/14 - UNIFICACAO CADASTRO   ³±±
±±³Geraldo     ³        ³       ³ Ajuste na query p/ somar todas  filiais ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUFIN44()


if Select("SX2") == 0
	
	RPCSetType( 3 )						//Não consome licensa de uso
	RpcSetEnv("01","01",,,,GetEnvServer(),{ "SA1" })
	
	U_ALUFI44A()
	
	RpcClearEnv() //Libera o Environment
	
else
	
	_nOpca := 0
	
	_oDlg := oSend( MSDialog(), "New", 5, 10, 20, 63,"Calculo de Saldo de Pedido Liberado",,,.F.,,,,,GetWndDefault(),.F.,,,.F.)
	@ 20,18  SAY "Essa rotina Calcula o Saldo do Pedido Liberado e"
	@ 30,18  SAY "Atualiza o Campo no Cadastro de Cliente."
	
	bOk     := {||_nOpcA := 1, oSend(_oDlg, "End")}
	bCancel := {||_nOpcA := 0, oSend(_oDlg, "End")}
	bInit   := {|| EnchoiceBar(_oDlg, bOk, bCancel) }
	
	oSend( _oDlg, "Activate",,,,.T.,,, bInit )
	
	If _nOpca == 0
		Return
	EndIf
	
	MsAguarde({|| U_ALUFI44A() },"Aguarde","Este processamento poderá levar alguns minutos...")
	
endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUFIN44A³ Autor ³ RICARDO LIMA          ³ Data ³ 04.12.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calcula Saldo de Pedido Liberado e Atualiza no Cliente     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUFI44A()

Local cQuery   := ""
Local cNumCli  := ""
Local cLojCli  := ""
Local _cUpdate := ""
Local nSldPed  := 0
Local lAuto    := .F.

_cUpdate := " UPDATE "+RetSqlName('SA1')+" SET A1_SALPEDL = 0 "
_cUpdate += " WHERE D_E_L_E_T_ = ' ' "
TcSqlExec( _cUpdate )
TcSqlExec( "COMMIT" )

If Select("TRBSC9") > 0
	TRBSC9->(dbCloseArea())
EndIf

//Felipe - 03/02/16 - Chamado 303631 - Ajuste na query p/ somar todas  filiais
cQuery := " SELECT CASE WHEN C9010.C9_FILIAL='01' THEN 'MAN' "
cQuery += "             WHEN C9010.C9_FILIAL='02' THEN 'CBV' "
cQuery += "             WHEN C9010.C9_FILIAL='03' THEN 'ARJ' "
cQuery += "             ELSE 'PTG' "
cQuery += "             END AS FILIAL , "
cQuery += "  C9010.C9_PEDIDO, C9010.C9_ITEM, C9010.C9_DATALIB, C9010.C9_CLIENTE, C9010.C9_LOJA, C5010.C5_MOEDA, C9010.C9_QTDLIB, C9010.C9_PRCVEN, C9010.C9_QTDLIB*C9010.C9_PRCVEN VLPEDLIB "
cQuery += "  FROM        SC9010 C9010 "
cQuery += "  INNER JOIN  SC5010 C5010 ON C9010.C9_FILIAL=C5010.C5_FILIAL AND C9010.C9_PEDIDO=C5010.C5_NUM AND C9010.C9_CLIENTE=C5010.C5_CLIENTE AND C9010.C9_LOJA=C5010.C5_LOJACLI "
cQuery += "  INNER JOIN  SC6010 C6010 ON C9010.C9_FILIAL=C6010.C6_FILIAL AND C9010.C9_PEDIDO=C6010.C6_NUM AND C9010.C9_ITEM=C6010.C6_ITEM AND C9010.C9_CLIENTE=C6010.C6_CLI AND C9010.C9_LOJA=C6010.C6_LOJA "
cQuery += "  INNER JOIN  SF4010 F4010 ON C6010.C6_FILIAL=F4010.F4_FILIAL AND C6010.C6_TES=F4010.F4_CODIGO "
cQuery += "  INNER JOIN  SA1010 A1    ON C9010.C9_CLIENTE=A1.A1_COD AND C9010.C9_LOJA=A1.A1_LOJA "
cQuery += "  WHERE C9010.C9_NFISCAL = ' ' AND C9010.C9_BLEST = ' ' AND C9010.C9_BLCRED = ' ' AND C9010.D_E_L_E_T_ = ' ' AND F4010.F4_DUPLIC = 'S' "
cQuery += "  UNION "
cQuery += "  SELECT CASE WHEN C9030.C9_FILIAL='01' THEN 'EST' "
cQuery += "              WHEN C9030.C9_FILIAL='02' THEN 'ISA' "
cQuery += "              ELSE 'TER' "
cQuery += "              END AS FILIAL , "
cQuery += "  C9030.C9_PEDIDO, C9030.C9_ITEM, C9030.C9_DATALIB, C9030.C9_CLIENTE, C9030.C9_LOJA, C5030.C5_MOEDA, C9030.C9_QTDLIB, C9030.C9_PRCVEN, C9030.C9_QTDLIB*C9030.C9_PRCVEN VLPEDLIB "
cQuery += "  FROM        SC9030 C9030 "
cQuery += "  INNER JOIN  SC5030 C5030 ON C9030.C9_FILIAL=C5030.C5_FILIAL AND C9030.C9_PEDIDO=C5030.C5_NUM AND C9030.C9_CLIENTE=C5030.C5_CLIENTE AND C9030.C9_LOJA=C5030.C5_LOJACLI "
cQuery += "  INNER JOIN  SC6030 C6030 ON C9030.C9_FILIAL=C6030.C6_FILIAL AND C9030.C9_PEDIDO=C6030.C6_NUM AND C9030.C9_ITEM=C6030.C6_ITEM AND C9030.C9_CLIENTE=C6030.C6_CLI AND C9030.C9_LOJA=C6030.C6_LOJA "
cQuery += "  INNER JOIN  SF4030 F4030 ON C6030.C6_FILIAL=F4030.F4_FILIAL AND C6030.C6_TES=F4030.F4_CODIGO "
cQuery += "  INNER JOIN  SA1010 A1    ON C9030.C9_CLIENTE=A1.A1_COD AND C9030.C9_LOJA=A1.A1_LOJA "
cQuery += "  WHERE C9030.C9_NFISCAL = ' ' AND C9030.C9_BLEST = ' ' AND C9030.C9_BLCRED = ' ' AND C9030.D_E_L_E_T_ = ' ' AND F4030.F4_DUPLIC = 'S' "
cQuery += "  ORDER BY C9_CLIENTE , C9_LOJA , FILIAL "
cQuery := ChangeQuery(cQuery)
MemoWrite("\SYSTEM\QUERY\ALUFIN44.SQL",cQuery)
dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),"TRBSC9",.T.,.T.)

cNumCli := TRBSC9->C9_CLIENTE
cLojCli := TRBSC9->C9_LOJA
WHILE !TRBSC9->(EOF())
	IF cNumCli = TRBSC9->C9_CLIENTE
		IF TRBSC9->C5_MOEDA = 2
			nSldPed := nSldPed + ( TRBSC9->VLPEDLIB * RecMoeda(STOD(TRBSC9->C9_DATALIB),"2"))
		ELSE
			nSldPed := nSldPed + TRBSC9->VLPEDLIB
		ENDIF
		DbSelectArea("TRBSC9")
		DbSkip()
	ELSE
		DbSelectArea("SA1")
		DbSetOrder(1)
		if DbSeek( xFilial("SA1") + cNumCli + cLojCli )
			RECLOCK("SA1",.F.)
			SA1->A1_SALPEDL := nSldPed
			MSUNLOCK()
			nSldPed := 0
			cNumCli := TRBSC9->C9_CLIENTE
			cLojCli := TRBSC9->C9_LOJA
		else
			nSldPed := 0
			cNumCli := TRBSC9->C9_CLIENTE
			cLojCli := TRBSC9->C9_LOJA
		endif
	ENDIF
ENDDO

Return