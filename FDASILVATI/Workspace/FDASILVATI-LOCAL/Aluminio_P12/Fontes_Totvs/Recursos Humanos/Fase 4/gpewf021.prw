#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"
#Include "AP5MAIL.CH"
#Include "SIGAWF.CH"
#Include "GPEWF021.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPEWF021  บAutor  ณEquipe RH Inovacao  บ Data ณ 28/03/2011  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ -Envia email dos funcionarios que estao com o Contrato de  บฑฑ
ฑฑบ          ณ  Trabalho encerrando no periodo informado via parametro    บฑฑ
ฑฑบ          ณ -Chamado SDPTWY                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Microsiga Protheus - P11                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GPEWF021(aParam1)

Private cAcesso		:= ""	//utilizado pela funcao VerSenha
Private lWorkFlow	:= .F.

Default aParam1 := {}

/*
ConOut( "1. (**********) Parametros recebidos pelo fonte (**********)" )
ConOut( aParam1[1] )	//-Parametro 1 passado na chamada do GpeWf021(.T.,"Teste")
//ConOut( aParam1[2] )	//-Parametro 2 passado na chamada do GpeWf021(.T.,"Teste")
ConOut( aParam1[2] )	//-Empresa 1
ConOut( aParam1[3] )	//-Filial 1

varinfo(" - Parametros Recebidos - ", aParam1)
*/

lWorkFlow := Iif( Len(aParam1)>0, .T., .F. )

If lWorkFlow
	RpcSetType(3)	//-Nao console licencas
	//-RpcSetEnv ( cRpcEmp, cRpcFil, cEnvUser, cEnvPass, cEnvMod, cFunName, aTables, lShowFinal, lAbend, lOpenSX, lConnect )
	PREPARE ENVIRONMENT EMPRESA (aParam1[2]) FILIAL (aParam1[3]) MODULO "GPE" FUNNAME "GPEWF021" 
EndIf

GPEWFProc(aParam1)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfQryRGE   บAutor  ณEquipe RH Inovacao  บ Data ณ 28/03/2011  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Funcao principal                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GPEWFProc(aParam1)

Local cTitle  := OemToAnsi(STR0001)	//"Aviso de Final de Contrato"

Local cData01	:= ""
Local cData02	:= ""
Local DiasCont	:= 30
Local lCont		:= .F.

Private cTableCabec	:= ""
Private cTableHeader:= ""
Private cTableItens	:= ""
Private cTableRodap	:= ""

//-Monta query com dados dos contratos
If fQryRHA(aParam1)
	lCont := .T.
	
	dbSelectArea("RCA")
	dbSetOrder( RetOrder("RCA","RCA_FILIAL+RCA_MNEMON") )
	If dbSeek(xFilial("RCA")+"P_DIASCONT",.F.)
		DiasCont:= Val(Alltrim(RCA->RCA_CONTEU))
	EndIf
	
	cData01 := DTOS(dDataBase)
	cData02 := DTOS(dDataBase+DiasCont)
	
EndIf

//-Monta query com dados dos contratos
If lCont .And. fQryRGE(cTitle,cData01,cData02)
	
	//-Chama funcao de envio de email
	dbSelectArea("QRGE")
	RhEnviaWF(aParam1,cTitle,cData01,cData02)
	
	If Select("QRHA") > 0
		QRHA->(dbCloseArea())
	Endif
	
	If Select("QRGE") > 0
		QRGE->(dbCloseArea())
	Endif
	
EndIf

If lWorkFlow
	RESET ENVIRONMENT
EndIf
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfQryRHA   บAutor  ณEquipe RH Inovacao  บ Data ณ 28/03/2011  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Funcao principal                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fQryRHA(aParam1)

Local nTReg  := 0
Local lRet   := .F.
Local cAlias := "QRHA"

//??dbSelectArea("SX2")
MsgRun(OemToAnsi(STR0002),"",{|| CursorWait(),ImpOK(),CursorArrow()})	//"Aguarde ..."

If lWorkFlow
	cQuery := "SELECT RA_EMAIL,RA_FILIAL,RA_MAT,RHA.* FROM "+"RHA"+aParam1[2]+"0"+" RHA "
Else
	cQuery := "SELECT RA_EMAIL,RA_FILIAL,RA_MAT,RHA.* FROM "+RetSqlName("RHA")+" RHA "
EndIf
cQuery += "INNER JOIN "+RetSqlName("SRA")+" RA "
cQuery += "ON RA.D_E_L_E_T_=' ' AND RA_FILIAL='"+xFilial("SRA")+"' "
cQuery += "AND RA_MAT=RHA_MAT AND RA_EMAIL>' ' "

cQuery += "WHERE RHA.D_E_L_E_T_=' ' AND RHA_FILIAL='"+xFilial("RHA")+"' "
cQuery += "AND RHA_PROCES='GPEWF021' "
cQuery += "ORDER BY RHA_FILIAL,RHA_PROCES,RHA_MAT,RHA_SEQ "

cQuery := ChangeQuery(cQuery)

If Select(cAlias) > 0
	(cAlias)->(dbCloseArea())
Endif

TCQUERY cQuery NEW ALIAS &cAlias
Count To nTReg	//# Conta os registros retornados
(cAlias)->(dbGotop())

If nTReg > 0
	lRet := .T.
EndIf
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfQryRGE   บAutor  ณEquipe RH Inovacao  บ Data ณ 28/03/2011  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Funcao principal                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fQryRGE(cTitle,cData01,cData02)

Local nTReg  := 0
Local lRet   := .F.
Local cAlias := "QRGE"

//??dbSelectArea("SX2")
MsgRun(OemToAnsi(STR0002),"",{|| CursorWait(),ImpOK(),CursorArrow()})	//"Aguarde ..."

cQuery := "SELECT RA_FILIAL,RA_MAT,RA_CC,RA_DEPTO,RA_NOME,RGE.* FROM "+RetSqlName("RGE")+" RGE "

cQuery += "INNER JOIN "+RetSqlName("SRA")+" RA "
cQuery += "ON RA.D_E_L_E_T_=' ' AND RA_FILIAL='"+xFilial("SRA")+"' "
cQuery += "AND RA_MAT=RGE_MAT "

cQuery += "WHERE RGE.D_E_L_E_T_=' ' AND RGE_FILIAL='"+xFilial("RGE")+"' "
cQuery += "AND SUBSTR(RGE_DATAFI,1,6)>='"+cData01+"' "
cQuery += "AND SUBSTR(RGE_DATAFI,1,6)<='"+cData02+"' "

cQuery += "ORDER BY RGE_FILIAL,RGE_MAT,RGE_TIPOCO,RGE_DATAIN "

cQuery := ChangeQuery(cQuery)

If Select(cAlias) > 0
	(cAlias)->(dbCloseArea())
Endif

TCQUERY cQuery NEW ALIAS &cAlias
Count To nTReg	//# Conta os registros retornados
aEval( RGE->(dbStruct()),{|x| IIF(x[2] != "C",TcSetField(cAlias,x[1],x[2],x[3],x[4]),Nil)} )	//# Corrige a forma das Datas e Numeros
(cAlias)->(dbGotop())

If nTReg > 0
	lRet := .T.
	
	//-Monta o corpo do email
	fMontaEmail(cTitle)
EndIf
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfMontaEmailบAutor ณEquipe RH Inovacao  บ Data ณ 28/03/2011  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Funcao principal                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fMontaEmail(cTitle)

Local nQtdFunc := 0

cTableCabec := ''

//cTableCabec := '<html>'	- Linha consta no arquivo .HTML
cTableCabec += '<head>'
cTableCabec += '<meta http-equiv="Content-Language" content="pt-br">'
cTableCabec += '<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">'
cTableCabec += '<title>'+cTitle+'</title>'
cTableCabec += '</head>'
cTableCabec += '<body bgcolor="#FFFFFF" bgproperties="fixed">'
cTableCabec += '<p><b style="mso-bidi-font-weight:normal">'+cTitle+'<o:p></o:p></b></p>'
cTableCabec += '<table	 border="1" cellpadding="0" cellspacing="0">'

cTableHeader := '	<tr><strong>'
cTableHeader += '		<td><p><font size="4">'
cTableHeader += 		'Filial'
cTableHeader += '		</font></p></td>'
cTableHeader += '		<td><p><font size="4">'
cTableHeader += 		'Centro de Custo'
cTableHeader += '		</font></p></td>'
cTableHeader += '		<td><p><font size="4">'
cTableHeader += 		'Departamento'
cTableHeader += '		</font></p></td>'
cTableHeader += '		<td><p><font size="4">'
cTableHeader += 		'Matricula'
cTableHeader += '		</font></p></td>'
cTableHeader += '		<td><p><font size="4">'
cTableHeader += 		'Nome do Funcionario'
cTableHeader += '		</font></p></td>'
cTableHeader += '		<td><p><font size="4">'
cTableHeader += 		'Tipo'
cTableHeader += '		</font></p></td>'
cTableHeader += '		<td><p><font size="4">'
cTableHeader += 		'Data Ini'
cTableHeader += '		</font></p></td>'
cTableHeader += '		<td><p><font size="4">'
cTableHeader += 		'Data Fim'
cTableHeader += '		</font></p></td>'
cTableHeader += '	</strong></tr>'

cTableItens := ''
dbSelectArea("QRGE")
While !Eof()
	
	// Assinala os valores no html.
	/*
	//oHtml:ValByName("EMPRESA"	, cEmpAnt )
	//oHtml:ValByName("FILIAL"	, cFilAnt )
	oHtml:ValByName("FILIAL" 	, QRGE->RA_FILIAL )
	oHtml:ValByName("CCUSTO" 	, QRGE->RA_CC )
	oHtml:ValByName("DEPTO" 	, QRGE->RA_DEPTO )
	oHtml:ValByName("MATR"		, QRGE->RA_MAT )
	oHtml:ValByName("NOME"		, QRGE->RA_NOME )
	oHtml:ValByName("TIPOC" 	, QRGE->RGE_TIPOCO )
	oHtml:ValByName("DTINI" 	, DTOC(QRGE->RGE_DATAIN) )
	oHtml:ValByName("DTFIM" 	, DTOC(QRGE->RGE_DATAFI) )
	*/
	cTableItens += '<tr class="texto">'+Chr(13)+Chr(10)
	cTableItens += '<td align="center">'+QRGE->RA_FILIAL+'</td>'
	cTableItens += '<td align="center">'+QRGE->RA_CC+'</td>'
	cTableItens += '<td align="center">'+QRGE->RA_DEPTO+'</td>'
	cTableItens += '<td align="center">'+QRGE->RA_MAT+'</td>'
	cTableItens += '<td align="center">'+QRGE->RA_NOME+'</td>'
	cTableItens += '<td align="center">'+QRGE->RGE_TIPOCO+'</td>'
	cTableItens += '<td align="center">'+DTOC(QRGE->RGE_DATAIN)+'</td>'
	cTableItens += '<td align="center">'+DTOC(QRGE->RGE_DATAFI)+'</td>'
	
	cTableItens += '</tr>'+Chr(13)+Chr(10)
	
	nQtdFunc += 1
	
	dbSkip()
EndDo

cTableRodap := '</table>'
cTableRodap += '<p>'+OemToAnsi(STR0003)+Str(nQtdFunc,7)+'</p>'	//"Total de Funcionarios: "
cTableRodap += '<br>'
cTableRodap += '</body>'
//cTableRodap += '</html>'	- Linha consta no arquivo .HTML

Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRhEnviaWF บAutor  ณEquipe RH Inovacao  บ Data ณ 28/03/2011  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Funcao principal                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RhEnviaWF(aParam1,cTitle,cData01,cData02)

Local oP, oHtml
Local cMyRoot := GetSrvProfString("RootPath","")
Local cModHtm := "\workflow\WFEndContract.html"
Local cPara   := ""

If !File(cMyRoot+cModHtm)
	If lWorkFlow
		ConOut( "Arquivo "+cMyRoot+cModHtm+" nใo encontrado !")
	Else
		Alert("Arquivo "+cMyRoot+cModHtm+" nใo encontrado !")
	EndIf
	Return
EndIf

//# Busca os emails que devem receber o email
dbSelectArea("QRHA")
While !Eof()

	If !fEstAfast(QRHA->RA_MAT,STOD(cData01))
		
		cPara += Alltrim(QRHA->RA_EMAIL)+";"
	Else
		cPara += Alltrim(QRHA->RHA_EMAILS)+";"
	EndIf
	
	dbSkip()
	
EndDo

// Inicializa a classe TWFProcess (WorkFlow).
oP := TWFProcess():New( "RhEnviaWF1", cTitle )

// Cria uma nova tarefa para o processo.
oP:NewTask("CONTRATO", cModHtm)

//Assunto do E-Mail
If lWorkFlow
	oP:cSubject := OemToAnsi(STR0004) + aParam1[2] + " / " + OemToAnsi(STR0005) + aParam1[3]	//"Empresa: "###"Filial: "
Else
	oP:cSubject := OemToAnsi(STR0004) + cEmpAnt + " / " + OemToAnsi(STR0005) + cFilAnt			//"Empresa: "###"Filial: "
EndIf

//Processo que sera executado para a resposta do E-Mail
oP:bReturn  := ""

// Tempos limite de espera das respostas, em dias, horas e minutos.
oP:bTimeout := {{"",0,4,0}}

// Define o destinatario do WorkFlow.
oP:cTo := cPara

// Faz uso do objeto ohtml que pertence ao processo.
oHtml := oP:oHtml

// Atualiza as variaveis do email
oHtml:ValByName("CABEC" , cTableCabec )
oHtml:ValByName("HEADER", cTableHeader )
oHtml:ValByName("ITENS" , cTableItens )
oHtml:ValByName("RODAP" , cTableRodap )

// Gerando os arquivos de controle deste processo e enviando a mensagem.
oP:Start()
oP:Finish()

If lWorkFlow
	ConOut(OemToAnsi(STR0006))	//"Email enviado com sucesso !!!"
Else
	Alert(OemToAnsi(STR0006))	//"Email enviado com sucesso !!!"
EndIf
Return


/******************************/
Static Function ImpOK()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfEstAfast บAutor  ณEquipe RH Inovacao  บ Data ณ 28/03/2011  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao indica se o funcionario esta afastado na data infor-บฑฑ
ฑฑบ          ณ mada como parametro                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Protheus                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fEstAfast(cMatr,dData)
Local lRet  := .F.
Local aArea := GetArea()

DEFAULT cMatr := SRA->RA_MAT
DEFAULT dData := dDataBase

dbSelectArea("SR8")
dbSetorder(1)	//-R8_FILIAL+R8_MAT+DTOS(R8_DATAINI)+R8_TIPO

If dbSeek(xFilial("SR8")+cMatr+AnoMes(dData),.T.)
	
	While !Eof() .And. SR8->R8_MAT==cMatr
		
		If dData >= SR8->R8_DATAINI .And. (dData <= SR8->R8_DATAFIM .Or. Empty(SR8->R8_DATAFIM))
			lRet := .T.
			Exit
		EndIf
		
		dbSkip()
	EndDo
EndIf

RestArea(aArea)
Return(lRet)
