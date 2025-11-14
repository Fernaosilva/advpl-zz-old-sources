#INCLUDE "CCTA005.ch"
#INCLUDE "PROTHEUS.CH"

STATIC nBufSize := 4096


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ CCTA005  ณ Autor ณ Marcelo Akama         ณ Data ณ 02-06-2009 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Programa de importacao / exportacao de projetos com          ณฑฑ
ฑฑณ          ณ composicao aux   atraves de arquivos texto (.CSV).           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Generico                                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ PROGRAMADOR  ณ DATA   ณ FNC  ณ  MOTIVO DA ALTERACAO                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ              ณ        ณ      ณ                                          ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function CCTA005()
Local aRet  := {}
Local nOpc  := IIf(Type("ParamIxb[1]") == "U",1,ParamIxb[1])
Local aArea := GetArea()

Private oProcess := NIL

If ParamBox( {	{ 1, STR0001, SPACE(TamSX3("AF8_PROJET")[1]), "", "dbSeek(xFilial('AF8')+AllTrim(mv_par01))"+IIf(nOpc==1,""," .And. CCTVldFase(mv_par01,.T.)"), IIf(nOpc==1,"AF8","AF8001"), "", 85, .T. },;
				{ 6, STR0002, SPACE(50), "", IIf(nOpc==1,"","IIf( Empty(MV_PAR02) .OR. (FILE(mv_par02) .and. right(upper(rtrim(mv_par02)),4)=='.CSV'),.T., Aviso('"+STR0003+"','"+STR0004+"',{'"+STR0005+"'},2)==9 )"), "", 55, .T., STR0006 };
			 }, IIf( nOpc==1, STR0007, STR0008 ), @aRet )

	If nOpc == 1
		//Processa({|| A005Export(aRet[1], aRet[2])}, "Exportando CSV. Aguarde...") //"Exportando CSV. Aguarde..."
		oProcess := MsNewProcess():New( {|lEnd| A005Export(aRet[1], aRet[2], lEnd, oProcess)} , STR0009 )	// "Exportando CSV..."
	Else
		//Processa({|| A005Import(aRet[1], aRet[2])}, "Importando CSV. Aguarde...") //"Importando CSV. Aguarde..."
		oProcess := MsNewProcess():New( {|lEnd| A005Import(aRet[1], aRet[2], lEnd, oProcess)} , STR0010 )	// "Importando CSV..."
	EndIf
	
	oProcess:Activate()
	
EndIf

RestArea(aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCCTVldFaseบAutor  ณMarcelo Akama       บ Data ณ  03-06-2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao criada a partir da PmsVldFase pois no F3 ocorre erro บฑฑ
ฑฑบ          ณquando executa um seek na mesma tabela, mesmo restaurando a บฑฑ
ฑฑบ          ณarea                                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function CCTVldFase(cProj,lMsg)
Local aArea   := GetArea()
Local aAreaAFE:= AFE->(GetArea())
Local lRet    := .F.
Local nPosIni, nLen

DEFAULT cProj := AF8->AF8_PROJET
DEFAULT lMsg  := .F.

If !(cProj==AF8->AF8_PROJET)
	dbSelectArea("AF8")
	AF8->(dbSetOrder(1))
	dbSeek(xFilial("AF8")+cProj)
EndIf

If AF8->AF8_USAAJT == "1" // Verifica se usa composicao aux
	lRet:=.T.
Else
	If lMsg
		Aviso(STR0003, STR0011+" "+STR0012, {STR0005}, 2) //"Aviso"###"Este projeto nao utiliza composicao aux. Selecione um projeto com composicao aux."###"Fechar"
	EndIf
EndIf

If lRet  // Verifica se o projeto estแ em Revisao
	If AF8->AF8_PRJREV=="1" .And. AF8->AF8_STATUS<>"2" .And. GetNewPar("MV_PMSRBLQ","N")=="S"
		lRet := .F.
		If lMsg
			Aviso(STR0003, STR0013+" "+STR0014, {STR0005}, 2) //"Aviso"###"Este projeto nao se encontra em revisao. Para realizar uma alteracao no projeto, deve-se primeiro Iniciar uma revisao no projeto atraves do Gerenciamento de Revisoes."###"Fechar"
		EndIf
	Else
		lRet := .T.
	EndIf
EndIf
If lRet // Verifica se pode alterar
	dbSelectArea("AFE")
	dbSetOrder(1)
	If MsSeek(xFilial("AFE")+AF8->AF8_PROJET+AF8->AF8_REVISA)  			   
		// se for um projeto NORMAL, nao ้ uma simulacao
		If AFE->AFE_TIPO <> "2"        
			RestArea(aAreaAFE)
			dbSelectArea("AEA")
			dbSetOrder(1)
			If MsSeek(xFilial("AEA")+AF8->AF8_FASE)
				If AEA->AEA_EVEN11 == "1"
					lRet := .T.
				Else
					lRet := .F.
					If AT("11=",AEA->AEA_MSG1) > 0 
						nPosIni	:= AT("11=",AEA->AEA_MSG1)+3
						nLen	:= AT(";",Substr(AEA->AEA_MSG1+";",nPosIni,Len(AEA->AEA_MSG1+";")-nPosIni+1))
						If lMsg
							Aviso(STR0003,AllTrim(Substr(AEA->AEA_MSG1,nPosIni,nLen-1)),{STR0005},2) //"Aviso" // Msg //"Fechar"
						EndIf
					ElseIf AT("**=",AEA->AEA_MSG1) > 0
						nPosIni	:= AT("**=",AEA->AEA_MSG1)+3
						nLen	:= AT(";",Substr(AEA->AEA_MSG1+";",nPosIni,Len(AEA->AEA_MSG1+";")-nPosIni+1))
						If lMsg
							Aviso(STR0003,AllTrim(Substr(AEA->AEA_MSG1,nPosIni,nLen-1)),{STR0005},2) //"Aviso" // Msg //"Fechar"
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
		RestArea(aAreaAFE)
	EndIf	
EndIf

RestArea(aArea)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA005ErrMsgบAutor  ณMarcelo Akama       บ Data ณ  04-06-2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCaixa de dialogo para exibir os erros encontrados durante o บฑฑ
ฑฑบ          ณprocesso                                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A005ErrMsg(cErros)
Local oDlg, oMemo, oBtn, oGrp

DEFINE MSDIALOG oDlg FROM 0,0 TO 400,400 PIXEL TITLE STR0015

oGrp := tGroup():New(3, 3, 201, 197, "", oDlg, , , .T.)
oMemo:= tMultiget():New(5,5,{|u|if(Pcount()>0,cErros:=u,cErros)},oDlg,190,175,,.T.,,,,.T.)
@ 185, 145 BUTTON oBtn PROMPT STR0005 OF oDlg PIXEL ACTION oDlg:End()

ACTIVATE MSDIALOG oDlg CENTERED

conout(cErros)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTxtEncode บAutor  ณMarcelo Akama       บ Data ณ  03-06-2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCodifica CRLF e aspas duplas e limita a 1024 caracteres     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TxtEncode(cTxt, cErros, cMsg)

DEFAULT cErros := ''
DEFAULT cMsg   := ''

cTxt:=StrTran(cTxt, Chr(13)+Chr(10), Chr(182))
cTxt:=StrTran(cTxt, Chr(10), Chr(182))
cTxt:=StrTran(cTxt, Chr(13), Chr(182))
cTxt:=StrTran(cTxt, Chr(34), Chr(148))
If Len(cTxt)>1024
	cTxt:=Left(cTxt,1024)
	cErros += cMsg + STR0016 + Chr(13) + Chr(10)
EndIf

Return cTxt

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTxtDecode บAutor  ณMarcelo Akama       บ Data ณ  03-06-2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณDecodifica CRLF e aspas duplas em textos codificados pela   บฑฑ
ฑฑบ          ณTxtEncode                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TxtDecode(cTxt)

cTxt:=StrTran(cTxt, Chr(182), Chr(13)+Chr(10))
cTxt:=StrTran(cTxt, Chr(148), Chr(34))

Return cTxt

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetLine  บAutor  ณMarcelo Akama       บ Data ณ   04-06-2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExtrai a primeira linha da string e le informacoes do       บฑฑ
ฑฑบ          ณarquivo quando necessario                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GetLine(cTxt, cLine, cErros, nHandle, nError)
Local nPos
Local nLen
Local lRet := .F.
Local cBuf := ""
Local nLidos

DEFAULT cErros := ""

nLen:=2
nPos:=AT(chr(13)+chr(10), cTxt) // Procura CRLF
If nPos == 0 // Se nao encontrou, tenta
	nPos:=AT(chr(13), cTxt) // Procura CR
	nLen:=1
EndIf
If nPos == 0
	nPos:=AT(chr(10), cTxt) // Procura LF
	nLen:=1
EndIf

If nPos == 0 .And. nHandle <> nil // Se nao encontrar, le mais um bloco do arquivo
	nLidos:=FREAD( nHandle, @cBuf, nBufSize )
	nError:=FERROR()
	If nError==0
		If nLidos == 0
			nPos := len(cTxt)
		Else
			cTxt := cTxt + cBuf
			nLen:=2
			nPos:=AT(chr(13)+chr(10), cTxt) // Procura CRLF
			If nPos == 0 // Se nao encontrou, tenta
				nPos:=AT(chr(13), cTxt) // Procura CR
				nLen:=1
			EndIf
			If nPos == 0
				nPos:=AT(chr(10), cTxt) // Procura LF
				nLen:=1
			EndIf
		EndIf
	EndIf
EndIf

If nPos == 0
	If Len(cTxt)>0
		cErros += STR0017 + " - " + "CRLF" + " " + STR0018 + Chr(13) + Chr(10)
	EndIf
Else
	cLine := Left(cTxt, nPos-1)
	cTxt := Stuff(cTxt,1,nPos+nLen-1,'')
	lRet := .T.
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetToken  บAutor  ณMarcelo Akama       บ Data ณ  04-06-2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExtrai o primeiro token da string                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GetToken(cTxt, cToken, cErros)
Local nPos
Local lRet := .F.
Local cBuf := ""

DEFAULT cErros := ""

nPos:=AT(';', cTxt) // Procura o separador

If nPos == 0
	If Len(cTxt)>0
		cToken := cTxt
		cTxt   := ""
		lRet   := .T.
	Else
		cErros += STR0017 + " - " + STR0019 + Chr(13) + Chr(10)
	EndIf
Else
	cToken := Left(cTxt, nPos-1)
	cTxt   := Stuff(cTxt,1,nPos,'')
	lRet   := .T.
EndIf

If lRet
	cToken := Alltrim(cToken)
	If left(cToken,1) == '"'
		If Type(cToken)="C"
			cToken:=&(cToken)
		EndIf
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA005Valor บAutor  ณMarcelo Akama       บ Data ณ  04-06-2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณConverte texto para string verificando separador de decimaisบฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A005Valor(cTxt)
Local nPosDF :=  AT('.',cTxt)
Local nPosDL := RAT('.',cTxt)
Local nPosCF :=  AT(',',cTxt)
Local nPosCL := RAT(',',cTxt)
Local nRet  := nil

If nPosDF==0
	If nPosCF>0
		If nPosCF==nPosCL
			cTxt := StrTran(cTxt, ',', '.')		// 123,45 -> 123.45
		Else
			cTxt := StrTran(cTxt, ',', '')		// 123,456,789 -> 123456789
		EndIf
	EndIf
Else
	If nPosCF==0
		If nPosDF<>nPosDL
			cTxt := StrTran(cTxt, '.', '')		// 123.456.789 -> 123456789
		EndIf
	Else
		If nPosDF<>nPosDL .And. nPosCF<>nPosCL
			cTxt := StrTran(cTxt, '.', '')		// 1.234.567,890,123 -> 1234567890123
			cTxt := StrTran(cTxt, ',', '')
		ElseIf nPosDL<nPosCL
			cTxt := StrTran(cTxt, '.', '')		// 1.234,56 -> 1234.56
			cTxt := StrTran(cTxt, ',', '.')		// 1.234.567,89 -> 1234567.89
		Else
			cTxt := StrTran(cTxt, ',', '')		// 1,234.56 -> 1234.56  // 1,234,567.89 -> 1234567.89
		EndIf
	EndIf
EndIf

nRet := val(cTxt)

Return nRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA005Clean บAutor  ณMarcelo Akama       บ Data ณ  05-06-2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณApaga arquivos temporarios                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A005Clean(cAlias, cArq, cErros)
Local aArea := GetArea()

dbSelectArea(cAlias)
If !(Alltrim(Upper(Alias()))==Alltrim(Upper(cAlias)))
	cErros += STR0020 + " " + cAlias
EndIf
dbCloseArea()

If FErase( cArq+".DBF" ) <> 0
	cErros += STR0021 + " " + cArq+".DBF" + " (" + Alltrim(str(FError())) + ")"
EndIf	
If FErase( cArq+OrdBagExt() ) <> 0
	cErros += STR0021 + " " + cArq+OrdBagExt() + " (" + Alltrim(str(FError())) + ")"
EndIf	

RestArea(aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA005TableNบAutor  ณMarcelo Akama       บ Data ณ  05-06-2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณApaga arquivos temporarios                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A005TableName(cAlias)
Local aAreaSX2 := SX2->(GetArea())
Local cRet

DEFAULT cAlias := Alias()

dbSelectArea("SX2")
dbSetOrder(1)
If dbSeek( cAlias )
	cRet := X2Nome()
Else
	cRet := cAlias
EndIf

RestArea(aAreaSX2)

Return Alltrim(cRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA005CnvNumบAutor  ณMarcelo Akama       บ Data ณ  05-06-2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณConverte bytes em Kb, Mb conforme a melhor escala           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A005CnvVal(nNum)
Local cRet

DEFAULT nNum := 0

Do Case
	Case nNum<1000
		cRet := Alltrim(str(Round(nNum,2),2)) + " bytes"
	Case nNum>=1000 .And. nNum<1023995
		cRet := Alltrim(str(Round(nNum/1024,2),2)) + " Kb"
	Case nNum>=1023995 .And. nNum<1048570758
		cRet := Alltrim(str(Round(nNum/1048576,2),2)) + " Mb"
	Otherwise
        cRet := Alltrim(str(Round(nNum/1073741824,2),2)) + " Gb"
EndCase

Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTable2CSV บAutor  ณMarcelo Akama       บ Data ณ  03-06-2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExporta os registros da tabela de acordo com a chave de     บฑฑ
ฑฑบ          ณbusca para o formato .CSV                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Table2CSV(nHandle, cAlias, nOrd, cExpr, cChave, lVirtual, cErros, cFldId, lEnd, oProc)
Local aArea
Local aAreaSX3
Local aCampos := {}
Local cBuf    := ""
Local cSep    := ";"
Local nX
Local lRet    := .F.
Local cAux
Local cTabela
Local nFields
Local nRecs
Local nRec

DEFAULT cAlias   := Alias()
DEFAULT nOrd     := IndexOrd()
DEFAULT cExpr    := IndexKey()
DEFAULT lVirtual := .F.
DEFAULT cFldId   := cExpr
DEFAULT lEnd     := .F.

cTabela := A005TableName(cAlias)

aAreaSX3 := SX3->(GetArea())
dbSelectArea("SX3")
dbSetOrder(1)
MsSeek(cAlias)
If Eof()
	cErros += STR0022 + " "+cAlias + CHR(13) + CHR(10)
Else
	lRet:=.T.
	cBuf += "H" + cSep + '"' + cAlias + '"'
	cAux := ""
	nFields := 0
	Do While !Eof() .And. X3_ARQUIVO == cAlias
		If lEnd
			Exit
		EndIf
		If X3_CONTEXT<>"V" .Or. lVirtual
			AADD(aCampos,{X3_CAMPO, X3_TIPO, X3_TAMANHO, X3_DECIMAL, Alltrim(X3Titulo())})
			cAux += cSep+'"'+X3_CAMPO+'"'
			nFields++
		EndIf
		dbSkip()
	EndDo
	cBuf += cSep + Alltrim(Str(nFields)) + cAux + CHR(13) + CHR(10)
EndIf
RestArea(aAreaSX3)

If lRet
	aArea := (cAlias)->(GetArea())
	dbSelectArea(cAlias)
	dbSetOrder(nOrd)

	MsSeek(cChave)
	nRecs:=0
	Do While !Eof() .And. &(cExpr)==cChave
		nRecs++
		dbSkip()
	EndDo

	cBuf += "B" + cSep + '"' + cAlias + '"' + cSep + Alltrim(Str(nRecs)) + CHR(13) + CHR(10)
	
	oProc:SetRegua2(nRecs)

	MsSeek(cChave)
	nRec:=0
	Do While !Eof() .And. &(cExpr)==cChave
		nRec++
		oProc:IncRegua2(STR0023 + " " + Alltrim(Str(nRec)) + " " + STR0024 + " " + Alltrim(Str(nRecs)) + "...")
		
		cBuf += "L" + cSep + '"' + cAlias + '"' + cSep + Alltrim(Str(nRec))
		
		If lEnd
			Exit
		EndIf

		For nX := 1 to Len(aCampos)
		
			Do Case
				Case aCampos[nX, 2] == 'C'
					cAux := '"' + TxtEncode( &(cAlias+"->"+aCampos[nX, 1]) , @cErros, cTabela+" ("+&(cFldId)+") ("+aCampos[nX, 5]+"): ") + '"'
				Case aCampos[nX, 2] == 'D'
					cAux := DTOS( &(cAlias+"->"+aCampos[nX, 1]) )
				Case aCampos[nX, 2] == 'N'
					cAux := StrZero( &(cAlias+"->"+aCampos[nX, 1]) , aCampos[nX, 3], aCampos[nX, 4])
				Case aCampos[nX, 2] == 'L'
					cAux := IIf( &(cAlias+"->"+aCampos[nX, 1]) , ".T.", ".F.")
				Case aCampos[nX, 2] == 'M'
					cAux := '"' + TxtEncode( &(cAlias+"->"+aCampos[nX, 1]) , @cErros, cTabela+" ("+&(cFldId)+") ("+aCampos[nX, 5]+"): ") + '"'
				Otherwise
					cAux := ""
			End Case
			cBuf += cSep+cAux
		Next nX
		
		cBuf += CHR(13) + CHR(10)
		
		If Len(cBuf) > nBufSize
			FWrite(nHandle,cBuf,Len(cBuf))
			cBuf:=""
		EndIf
		
		dbSkip()
	EndDo
	
	cBuf += "E" + cSep + '"' + cAlias + '"' + CHR(13) + CHR(10)

	FWrite(nHandle,cBuf,Len(cBuf))

EndIf

RestArea(aArea)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCSV2TmpTblบAutor  ณMarcelo Akama       บ Data ณ  03-06-2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImporta os registros contidos no arquivo .CSV para as       บฑฑ
ฑฑบ          ณtabelas temporแrias                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CSV2TmpTbl(cArqCSV, cArqAF8, cArqAJY, cArqAEM, cArqAJT, cArqAJU, cArqAJV, cArqAJX, cArqAFC, cArqAF9, cArqAEL, cArqAFB, cArqAEN, cArqAFD, cArqAFZ, cArqAFP, cArqAJ4, cErros, lEnd, oProc)

Local aArea    := GetArea()
Local aAreaSX3 := SX3->(GetArea())
Local nHandle
Local cBuf     := ""
Local cCurTbl  := ""
Local cLastID  := "E"
Local lRet     := .F.
Local lFirst   := .T.
Local lOk      := .T.
Local nTotal   := 0
Local nLidos   := 0
Local nError
Local aStru
Local cArq
Local cAux
Local cLin
Local nLin
Local cID
Local nX
Local nFields
Local nRec
Local nRecs
Local nArq
Local aArqs :=	{;
					{"AF8", .F., "AF8_PROJET"},;
					{"AJY", .F., "AJY_INSUMO"},;
					{"AEM", .F., "AEM_INSUMO+AEM_ITEM"},;
					{"AJT", .F., "AJT_COMPUN"},;
					{"AJU", .F., "AJU_COMPUN+AJU_ITEM"},;
					{"AJV", .F., "AJV_COMPUN+AJV_ITEM"},;
					{"AJX", .F., "AJX_COMPUN+AJX_ITEM"},;
					{"AFC", .F., "AFC_EDT"},;
					{"AF9", .F., "AF9_TAREFA"},;
					{"AEL", .F., "AEL_TAREFA+AEL_ITEM"},;
					{"AFB", .F., "AFB_TAREFA+AFB_ITEM"},;
					{"AEN", .F., "AEN_TAREFA+AEN_ITEM"},;
					{"AFD", .F., "AFD_TAREFA+AFD_ITEM"},;
					{"AFZ", .F., "AFZ_TAREFA+AFZ_DATA"},;
					{"AFP", .F., "AFP_TAREFA+AFP_EDT+AFP_ITEM"},;
					{"AJ4", .F., "AJ4_TAREFA+AJ4_ITEM"};
				}

DEFAULT cErros := ""
DEFAULT lEnd   := .F.

If (nHandle := FOpen(cArqCSV))== -1
	cErros += STR0025 + " - " + STR0026 + " "+strzero(ferror(),4) + Chr(13) + Chr(10)
	Return .F.
EndIf

// Determina o tamanho do arquivo
nTotal := FSeek(nHandle,0,2)

// Move o ponteiro do arquivo para o inicio
FSeek(nHandle,0)

dbSelectArea("SX3")
SX3->(dbSetOrder(2))

oProc:SetRegua2(nTotal)

nLin := 0
Do While lOk .And. GetLine(@cBuf, @cLin, @cErros, nHandle, @nError)
	If lEnd
		Exit
	EndIf
	
	nLidos += nBufSize
	If nLidos>nTotal
		nLidos := nTotal
	EndIf
	oProc:nMeter2 := nLidos-1
	oProc:IncRegua2(STR0027 + "... " + A005CnvVal(nLidos) + " " + STR0024 + " " + A005CnvVal(nTotal) + "...")

	If lFirst // Check do arquivo
		If Left(cLin,2)=="H;"
			lFirst := .F.
		Else
			cErros += STR0028 + Chr(13) + Chr(10)
			lOk := .F.
		EndIf
	EndIf
	
	nLin++

	lOk := GetToken(@cLin, @cID, @cErros) // Obtem o identificador da linha
	If lOk
		lOk := GetToken(@cLin, @cAux, @cErros) // Obtem a tabela
	EndIf
	If lOk
		If cID == "H" // Header
			If cLastID=="E" // Verifica sequencia - Antes de um Header deve haver um final
				cLastID := cID
			Else
				cErros += STR0017 + " - " + cLastID + " " + STR0029 + ' "H". ' + STR0030 + ' "E"' + Chr(13) + Chr(10)
				lOk := .F.
			EndIf
			If lOk // Verifica se a tabela lida e valida
				nArq := ASCAN(aArqs, {|a| a[1] == cAux})
				If nArq>0
					If aArqs[nArq,2]
						cErros += STR0017 + " - " + STR0031 + " " + cAux + " " + STR0032 + Chr(13) + Chr(10)
						lOk := .F.
					Else
						cCurTbl := cAux
						cArq:="cArq"+aArqs[nArq,1]
						aArqs[nArq,2] := .T.
					EndIf
				Else
					cErros += STR0017 + " - " + STR0033 + ': "' + cAux + '"' + Chr(13) + Chr(10)
					lOk := .F.
				EndIf
			EndIf
			If lOk // Le a quantidade de campos
				lOk := GetToken(@cLin, @cAux, @cErros)
				If lOk
					If Type(cAux)=="N"
						nFields := A005Valor(cAux)
					Else
						cErros += STR0017 + "(" + cCurTbl + ") - " + STR0034 + ': "' + cAux + '"' + Chr(13) + Chr(10)
						lOk := .F.
					EndIf
				EndIf
			EndIf
			If lOk // Inicia a leitura dos campos
				nX      := 0
				aStru := {}
				Do While lOk .And. !Empty(cLin)
					lOk := GetToken(@cLin, @cAux, @cErros)
					If lOk
						SX3->(MsSeek(cAux))
						If SX3->(Eof())
							cErros += STR0017 + "(" + cCurTbl + ") - " + STR0035 + ': "' + cAux + '"' + Chr(13) + Chr(10)
							lOk := .F.
						Else
							AADD(aStru, {SX3->X3_CAMPO, SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL})
							nX++
						EndIf
					EndIf
				EndDo
				If lOk .And. nX <> nFields
					cErros += STR0017 + "(" + cCurTbl + ") - " + STR0036 + " " + Alltrim(str(nFields)) + "->" + Alltrim(str(nX)) + Chr(13) + Chr(10)
					lOk := .F.
				EndIf
			EndIf
			If lOk // Cria a tabela temporaria e indice
				&(cArq) := CriaTrab(aStru, .T.)
				dbUseArea(.T.,,&(cArq),cArq,.F.,.F.)				
				IndRegua( cArq, &(cArq), aArqs[nArq,3] )
				nRecs := 0
			EndIf
		ElseIf cID == "B" // Inicio registros
			If !cLastID$"H" // Verifica sequencia - Antes de uma linha de total deve haver um cabecalho
				cErros += STR0017 + "(" + cCurTbl + ") - " + cLastID + " " + STR0029 + ' "B". ' + STR0030 + ' "H"' + Chr(13) + Chr(10)
				lOk := .F.
			Else
				cLastID := cID
			EndIf
			If lOk // Verifica se a tabela lida e valida
				nPos := ASCAN(aArqs, {|a| a[1] == cAux})
				If !(cAux==cCurTbl)
					cErros += STR0017 + "(" + cCurTbl + ") - " + STR0037 + " " + cAux + ". " + STR0038 + ": " + cCurTbl + Chr(13) + Chr(10)
					lOk := .F.
				EndIf
			EndIf
			If lOk // Le a quantidade de registros
				lOk := GetToken(@cLin, @cAux, @cErros)
				If lOk
					If Type(cAux)=="N"
						nRecs   := A005Valor(cAux)
						nRec    := 0
					Else
						cErros += STR0017 + "(" + cCurTbl + ") - " + STR0039 + ': "' + cAux + '"' + Chr(13) + Chr(10)
						lOk := .F.
					EndIf
				EndIf
			EndIf
		ElseIf cID == "L" // Linha
			If !cLastID$"BL" // Verifica sequencia - Antes de uma linha deve haver um inicio ou uma linha
				cErros += STR0017 + "(" + cCurTbl + ") - " + cLastID + " " + STR0029 + ' "L". ' + STR0030 + ' "B" ' + "ou" + ' "L"' + Chr(13) + Chr(10)
				lOk := .F.
			Else
				cLastID := cID
			EndIf
			If lOk // Verifica se a tabela lida e valida
				nPos := ASCAN(aArqs, {|a| a[1] == cAux})
				If !(cAux==cCurTbl)
					cErros += STR0017 + "(" + cCurTbl + ") - " + STR0040 + " " + cAux + ". " + STR0038 + ": " + cCurTbl + Chr(13) + Chr(10)
					lOk := .F.
				EndIf
			EndIf
			If lOk // Le o "recno"
				lOk := GetToken(@cLin, @cAux, @cErros)
				If lOk
					If Type(cAux)=="N"
						nX := A005Valor(cAux)
						If nX<>nRec+1
							cErros += STR0017 + "(" + cCurTbl + ") - " + STR0041 + ". " + STR0030 + " " + Alltrim(Str(nRec+1)) + "->" + Alltrim(Str(nX)) + Chr(13) + Chr(10)
							lOk := .F.
						EndIf
					Else
						cErros += STR0017 + "(" + cCurTbl + ") - " + STR0042 + ': "' + cAux + '"' + Chr(13) + Chr(10)
						lOk := .F.
					EndIf
				EndIf
			EndIf
			If lOk // Inicia a leitura dos campos
				nX := 0
				RecLock(cArq, .T.)
				Do While lOk .And. !Empty(cLin)
					lOk := GetToken(@cLin, @cAux, @cErros)
					If lOk
						nX++
						If nX <= Len(aStru)
							Do Case
								Case aStru[nX, 2] == 'C'
									&(cArq+"->"+aStru[nX,1]) := TxtDecode(cAux)
								Case aStru[nX, 2] == 'D'
									&(cArq+"->"+aStru[nX,1]) := STOD(cAux)
								Case aStru[nX, 2] == 'N'
									If Type(cAux)=="N"
										&(cArq+"->"+aStru[nX,1]) := A005Valor(cAux)
									Else
										cErros += STR0017 + "(" + cCurTbl + ") - " + STR0043 + ': "' + cAux + '"' + Chr(13) + Chr(10)
										lOk := .F.
									EndIf
								Case aStru[nX, 2] == 'L'
									If Type(cAux)=="L"
										&(cArq+"->"+aStru[nX,1]) := &(cAux)
									Else
										cErros += STR0017 + "(" + cCurTbl + ") - " + STR0044 + ': "' + cAux + '"' + Chr(13) + Chr(10)
										lOk := .F.
									EndIf
								Case aStru[nX, 2] == 'M'
									&(cArq+"->"+aStru[nX,1]) := TxtDecode(cAux)
								Otherwise
							End Case
						EndIf
					EndIf
				EndDo
				nRec++
				(cArq)->(MsUnlock())
				If lOk .And. nX <> nFields
					cErros += STR0017 + "(" + cCurTbl + ") - " + STR0036 + " " + Alltrim(str(nFields)) + "->" + Alltrim(str(nX)) + Chr(13) + Chr(10)
					lOk := .F.
				EndIf
			EndIf
		ElseIf cID == "E" // Fim dos registros
			If !cLastID$"BL" // Verifica sequencia - Antes de uma linha deve haver um inicio ou uma linha
				cErros += STR0017 + "(" + cCurTbl + ") - " + cLastID + " " + STR0029 + ' "E". ' + STR0030 + ' "B" ' + STR0045 + ' "L"' + Chr(13) + Chr(10)
				lOk := .F.
			Else
				cLastID := cID
			EndIf
			If lOk // Verifica se a tabela lida e valida
				nPos := ASCAN(aArqs, {|a| a[1] == cAux})
				If !(cAux==cCurTbl)
					cErros += STR0017 + "(" + cCurTbl + ") - " + STR0040 + " " + cAux + ". " + STR0038 + ": " + cCurTbl + Chr(13) + Chr(10)
					lOk := .F.
				EndIf
			EndIf
			If lOk // Verifica se o total de registros lidos e igual ao esperado
				If nRec <> nRecs
					cErros += STR0017 + "(" + cCurTbl + ") - " + STR0046 + " " + Alltrim(str(nRecs)) + "->" + Alltrim(str(nRec)) + Chr(13) + Chr(10)
					lOk := .F.
				EndIf
			EndIf
		Else
			cErros += STR0017 + "(" + cCurTbl + ") - " + STR0030 + ' "H","L" ' + STR0045 + ' "T"->"' + cID +'"' + Chr(13) + Chr(10)
			lOk := .F.
		EndIf
		If lOk .And. Len(Alltrim(cLin))>0
			cErros += STR0017 + "(" + cCurTbl + ") - " + STR0047 + ': "' + Alltrim(cLin) +'"' + Chr(13) + Chr(10)
			lOk := .F.
		EndIf
	EndIf
	
EndDo

If nError==0
	lRet := lOk
	If lOk
		For nX := 1 to Len(aArqs)
			If !aArqs[nX, 2]
				lOk := .F.
				cErros += STR0017 + " - " + STR0048 + ": " + aArqs[nX, 1] + Chr(13) + Chr(10)
			EndIf
		Next nX
		If lOk
			// Assign o valor das variaveis macro executadas nas variaveis normais
			// para retornar corretamente os nomes dos arquivos
			cArqAF8:=&("cArqAF8")
			cArqAJY:=&("cArqAJY")
			cArqAEM:=&("cArqAEM")
			cArqAJT:=&("cArqAJT")
			cArqAJU:=&("cArqAJU")
			cArqAJV:=&("cArqAJV")
			cArqAJX:=&("cArqAJX")
			cArqAFC:=&("cArqAFC")
			cArqAF9:=&("cArqAF9")
			cArqAEL:=&("cArqAEL")
			cArqAFB:=&("cArqAFB")
			cArqAEN:=&("cArqAEN")
			cArqAFD:=&("cArqAFD")
			cArqAFZ:=&("cArqAFZ")
			cArqAFP:=&("cArqAFP")
			cArqAJ4:=&("cArqAJ4")
		Else
			For nX := 1 to Len(aArqs)
				If aArqs[nX, 2]
					dbSelectArea( "cArq"+aArqs[nX,1] )
					dbCloseArea()
				EndIf
			Next nX
		EndIf
	EndIf
Else
	cErros += STR0017 + " - " + STR0026 + " "+strzero(nError,4) + Chr(13) + Chr(10)
EndIf

FClose(nHandle)
RestArea(aAreaSX3)
RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA005ExportบAutor  ณMarcelo Akama       บ Data ณ  03-06-2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A005Export(cProj, cFile, lEnd, oProc)
Local aArea    := GetArea()
Local aAreaAF8 := AF8->(GetArea())
Local nHandle
Local cErros   := ""
Local cRevisa

If File(cFile)
	If Aviso(STR0003, STR0049, {STR0050, STR0050},2) == 2 //"Aviso" // "Arquivo ja existe. Sobrescreve?" // "Sim", "Nao"
		Return
	EndIf
EndIf

If (nHandle := FCreate(cFile))== -1
	MsgStop(STR0052, STR0026 + " " + strzero(ferror(),4))
	Return
EndIf

dbSelectArea("AF8")
dbSetOrder(1)
MsSeek(xFilial("AF8")+cProj)
cProj  :=AF8->AF8_PROJET
cRevisa:=AF8->AF8_REVISA

oProc:SetRegua1(16)

// AF8 Projetos
oProc:IncRegua1(STR0053 + " " + A005TableName("AF8") + "...")
Table2CSV(nHandle, "AF8", 1, "AF8->AF8_FILIAL+AF8->AF8_PROJET", xFilial("AF8")+cProj, .F., @cErros, "AF8->AF8_PROJET", lEnd, oProc)

// AJY Insumos do Projetos
oProc:IncRegua1(STR0053 + " " + A005TableName("AJY") + "...")
Table2CSV(nHandle, "AJY", 1, "AJY->AJY_FILIAL+AJY->AJY_PROJET+AJY->AJY_REVISA", xFilial("AJY")+cProj+cRevisa, .F., @cErros, "AJY->AJY_PROJET+'/'+AJY->AJY_INSUMO", lEnd, oProc)

// AEK Estrutura dos Insumos do Projetos
oProc:IncRegua1(STR0053 + " " + A005TableName("AEM") + "...")
Table2CSV(nHandle, "AEM", 1, "AEM->AEM_FILIAL+AEM->AEM_PROJET+AEM->AEM_REVISA", xFilial("AEM")+cProj+cRevisa, .F., @cErros, "AEM->AEM_PROJET+'/'+AEM->AEM_INSUMO+'/'+AEM->AEM_SUBINS", lEnd, oProc)

// AJT Composi็ใo aux do Projeto
oProc:IncRegua1(STR0053 + " " + A005TableName("AJT") + "...")
Table2CSV(nHandle, "AJT", 2, "AJT->AJT_FILIAL+AJT->AJT_PROJET+AJT->AJT_REVISA", xFilial("AJT")+cProj+cRevisa, .F., @cErros, "AJT->AJT_PROJET+'/'+AJT->AJT_COMPUN", lEnd, oProc)

// AJU Recursos da Composi็ใo aux do Projeto
oProc:IncRegua1(STR0053 + " " + A005TableName("AJU") + "...")
Table2CSV(nHandle, "AJU", 2, "AJU->AJU_FILIAL+AJU->AJU_PROJET+AJU->AJU_REVISA", xFilial("AJU")+cProj+cRevisa, .F., @cErros, "AJU->AJU_PROJET+'/'+AJU->AJU_COMPUN+'/'+AJU->AJU_INSUMO", lEnd, oProc)

// AJV Despesas da Composi็ใo aux do Projeto
oProc:IncRegua1(STR0053 + " " + A005TableName("AJV") + "...")
Table2CSV(nHandle, "AJV", 2, "AJV->AJV_FILIAL+AJV->AJV_PROJET+AJV->AJV_REVISA", xFilial("AJV")+cProj+cRevisa, .F., @cErros, "AJV->AJV_PROJET+'/'+AJV->AJV_COMPUN+'/'+AJV->AJV_ITEM", lEnd, oProc)

// AJX Subcomposicao da Composi็ใo aux do Projeto
oProc:IncRegua1(STR0053 + " " + A005TableName("AJX") + "...")
Table2CSV(nHandle, "AJX", 2, "AJX->AJX_FILIAL+AJX->AJX_PROJET+AJX->AJX_REVISA", xFilial("AJX")+cProj+cRevisa, .F., @cErros, "AJX->AJX_PROJET+'/'+AJX->AJX_COMPUN+'/'+AJX->AJX_SUBCOM", lEnd, oProc)

// AFC Estrutura do Projeto
oProc:IncRegua1(STR0053 + " " + A005TableName("AFC") + "...")
Table2CSV(nHandle, "AFC", 1, "AFC->AFC_FILIAL+AFC->AFC_PROJET+AFC->AFC_REVISA", xFilial("AFC")+cProj+cRevisa, .F., @cErros, "AFC->AFC_PROJET", lEnd, oProc)

// AF9 Tarefas do Projeto
oProc:IncRegua1(STR0053 + " " + A005TableName("AF9") + "...")
Table2CSV(nHandle, "AF9", 1, "AF9->AF9_FILIAL+AF9->AF9_PROJET+AF9->AF9_REVISA", xFilial("AF9")+cProj+cRevisa, .F., @cErros, "AF9->AF9_TAREFA", lEnd, oProc)

// AEL Insumos da tarefa do Projeto
oProc:IncRegua1(STR0053 + " " + A005TableName("AEL") + "...")
Table2CSV(nHandle, "AEL", 1, "AEL->AEL_FILIAL+AEL->AEL_PROJET+AEL->AEL_REVISA", xFilial("AEL")+cProj+cRevisa, .F., @cErros, "AEL->AEL_TAREFA+'/'+AEL->AEL_ITEM", lEnd, oProc)

// AFB Despesas da Tarefa do Projeto
oProc:IncRegua1(STR0053 + " " + A005TableName("AFB") + "...")
Table2CSV(nHandle, "AFB", 1, "AFB->AFB_FILIAL+AFB->AFB_PROJET+AFB->AFB_REVISA", xFilial("AFB")+cProj+cRevisa, .F., @cErros, "AFB->AFB_TAREFA+'/'+AFB->AFB_ITEM", lEnd, oProc)

// AEN Sub-composi็๕es da Tarefa do Projeto
oProc:IncRegua1(STR0053 + " " + A005TableName("AEN") + "...")
Table2CSV(nHandle, "AEN", 1, "AEN->AEN_FILIAL+AEN->AEN_PROJET+AEN->AEN_REVISA", xFilial("AEN")+cProj+cRevisa, .F., @cErros, "AEN->AEN_TAREFA+'/'+AEN->AEN_ITEM", lEnd, oProc)

// AFD Relacionamentos
oProc:IncRegua1(STR0053 + " " + A005TableName("AFD") + "...")
Table2CSV(nHandle, "AFD", 1, "AFD->AFD_FILIAL+AFD->AFD_PROJET+AFD->AFD_REVISA", xFilial("AFD")+cProj+cRevisa, .F., @cErros, "AFD->AFD_TAREFA+'/'+AFD->AFD_ITEM", lEnd, oProc)

// AFZ Cronograma por perํodo
oProc:IncRegua1(STR0053 + " " + A005TableName("AFZ") + "...")
Table2CSV(nHandle, "AFZ", 1, "AFZ->AFZ_FILIAL+AFZ->AFZ_PROJET+AFZ->AFZ_REVISA", xFilial("AFZ")+cProj+cRevisa, .F., @cErros, "AFZ->AFZ_TAREFA", lEnd, oProc)

// AFP Eventos do Projeto
oProc:IncRegua1(STR0053 + " " + A005TableName("AFP") + "...")
Table2CSV(nHandle, "AFP", 1, "AFP->AFP_FILIAL+AFP->AFP_PROJET+AFP->AFP_REVISA", xFilial("AFP")+cProj+cRevisa, .F., @cErros, "AFP->AFP_TAREFA+'/'+AFP->AFP_ITEM", lEnd, oProc)

// AJ4 Relacionamentos Tarefa x EDT
oProc:IncRegua1(STR0053 + " " + A005TableName("AJ4") + "...")
Table2CSV(nHandle, "AJ4", 2, "AJ4->AJ4_FILIAL+AJ4->AJ4_PROJET+AJ4->AJ4_REVISA", xFilial("AJ4")+cProj+cRevisa, .F., @cErros, "AJ4->AJ4_TAREFA+'/'+AJ4->AJ4_ITEM", lEnd, oProc)

FClose(nHandle)
RestArea(aAreaAF8)
RestArea(aArea)

If cErros<>""
	A005ErrMsg(cErros)
Else
	Aviso(STR0003, STR0054, {STR0005}, 2) //"Aviso" // "Arquivo exportado com sucesso" // "Fechar"
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA005ImportบAutor  ณMarcelo Akama       บ Data ณ  03-06-2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A005Import(cProj, cFile, lEnd, oProc)

Local lOk
Local cRevisa
Local cErros   := ""
Local aArea    := GetArea()
Local aAreaSX3 := SX3->(GetArea())
Local aAreaAF8 := AF8->(GetArea())
Local aAreaAJY := AJY->(GetArea())
Local aAreaAEM := AEM->(GetArea())
Local aAreaAJT := AJT->(GetArea())
Local aAreaAJU := AJU->(GetArea())
Local aAreaAJV := AJV->(GetArea())
Local aAreaAJx := AJX->(GetArea())
Local aAreaAFC := AFC->(GetArea())
Local aAreaAF9 := AF9->(GetArea())
Local aAreaAEL := AEL->(GetArea())
Local aAreaAFB := AFB->(GetArea())
Local aAreaAEN := AEN->(GetArea())
Local aAreaAFD := AFD->(GetArea())
Local aAreaAFZ := AFZ->(GetArea())
Local aAreaAFP := AFP->(GetArea())
Local aAreaAJ4 := AJ4->(GetArea())
Local nRec
Local nTotal
Local nPos
Local aStru
Local nX
Local fVal
Local cCod
Local cArqAF8, cArqAJY, cArqAEM, cArqAJT, cArqAJU, cArqAJV, cArqAJX, cArqAFC, cArqAF9, cArqAEL, cArqAFB, cArqAEN, cArqAFD, cArqAFZ, cArqAFP, cArqAJ4


dbSelectArea("AF8")
dbSetOrder(1)
MsSeek(xFilial("AF8")+cProj)
If Eof()
	cErros += STR0055 + ": " + cProj
	lOk := .F.
Else
	cProj  :=AF8->AF8_PROJET
	cRevisa:=AF8->AF8_REVISA
	MsRLock()
EndIf

oProc:SetRegua1(17)

oProc:IncRegua1(STR0056)
lOk := CSV2TmpTbl(cFile, @cArqAF8, @cArqAJY, @cArqAEM, @cArqAJT, @cArqAJU, @cArqAJV, @cArqAJX, @cArqAFC, @cArqAF9, @cArqAEL, @cArqAFB, @cArqAEN, @cArqAFD, @cArqAFZ, @cArqAFP, @cArqAJ4, @cErros, lEnd, oProc)

If lOk
	dbSelectArea("SX3")
	dbSetOrder(2)
	
	// AF8 Projetos
	oProc:IncRegua1(STR0057 + " " + A005TableName("AF8") + "...")
	dbSelectArea("cArqAF8")
	aStru:=dbStruct()
	dbSetOrder(1)
	dbGoTop()
	nRec:=1
	nTotal:=RecCount()
	oProc:SetRegua2(nTotal)
	Do While !Eof()
		If lEnd
			Exit
		EndIf
		oProc:IncRegua2(STR0058 + " " + Alltrim(str(nRec)) + " " + STR0024 + " " + Alltrim(str(nTotal)) + "...")
		
		For nX := 1 to Len(aStru)
			SX3->(MsSeek(aStru[nX,1]))
			If !SX3->(Eof())
				If !( SX3->X3_FOLDER=='1' .And. X3USO(SX3->X3_USADO) .And. ((SubStr(BIN2STR(SX3->X3_OBRIGAT),1,1) == "x") .or. VerByte(SX3->X3_RESERV,7)) );
						.And. !( SUBSTR( aStru[nX,1], 4, len(aStru[nX,1]) ) $ ",_FILIAL,_PROJET,_REVISA," )
			   	   	nPos 	:= AF8->(FieldPos( aStru[nX,1] ))
			   	   	If nPos != 0
			   	   		fVal := FieldGet( FieldPos( aStru[nX,1] ) )
						AF8->( FieldPut( nPos, fVal ) )
					EndIf
				EndIf
			EndIf
		Next
		
		dbSkip()
		nRec++
	EndDo

	// AJY Insumos do Projetos
	oProc:IncRegua1(STR0057 + " " + A005TableName("AJY") + "...")
	dbSelectArea("AJY")
	dbSetOrder(2)
	dbSelectArea("cArqAJY")
	aStru:=dbStruct()
	dbSetOrder(1)
	nRec:=1
	nTotal:=RecCount()
	oProc:SetRegua2(nTotal+1)
	oProc:IncRegua2(STR0059)
	AJY->( MsSeek(xFilial("AJY")+cProj+cRevisa) )
	Do While !AJY->( Eof() ) .And. AJY->(AJY_FILIAL+AJY_PROJET+AJY_REVISA)==xFilial("AJY")+cProj+cRevisa
		If !MsSeek(AJY->AJY_INSUMO)
			AJY->( RecLock("AJY",.F.) )
			AJY->( dbDelete() )
			AJY->( MsUnLock() )
		EndIf
		AJY->(dbSkip())
	EndDo
	
	dbGoTop()
	Do While !Eof()
		If lEnd
			Exit
		EndIf
		oProc:IncRegua2(STR0058 + " " + Alltrim(str(nRec)) + " " + STR0024 + " " + Alltrim(str(nTotal)) + "...")
		
		cCod := FieldGet( FieldPos( "AJY_INSUMO" ) )
		AJY->( MsSeek(xFilial("AJY")+cProj+cRevisa+cCod) )
		AJY->( RecLock( "AJY", AJY->(Eof()) ) )
		dbSelectArea("cArqAJY")
		
		For nX := 1 to Len(aStru)
			SX3->(MsSeek(aStru[nX,1]))
			If !SX3->(Eof())
		   	   	nPos := AJY->(FieldPos( aStru[nX,1] ))
				Do Case
					Case aStru[nX,1] == "AJY_FILIAL"
						fVal := xFilial("AJY")
					Case aStru[nX,1] == "AJY_PROJET"
						fVal := cProj
					Case aStru[nX,1] == "AJY_REVISA"
						fVal := cRevisa
					Otherwise
			   	   		fVal := FieldGet( FieldPos( aStru[nX,1] ) )
				End Case
		   	   	If nPos != 0
					AJY->( FieldPut( nPos, fVal ) )
				EndIf
			EndIf
		Next

		AJY->( MsUnLock() )
		
		dbSkip()
		nRec++
	EndDo

	// AEM Estrutura dos Insumos do Projetos
	oProc:IncRegua1(STR0057 + " " + A005TableName("AEM") + "...")
	dbSelectArea("AEM")
	dbSetOrder(1)
	dbSelectArea("cArqAEM")
	aStru:=dbStruct()
	dbSetOrder(1)
	nRec:=1
	nTotal:=RecCount()
	oProc:SetRegua2(nTotal+1)
	oProc:IncRegua2(STR0059)
	AEM->( MsSeek(xFilial("AEM")+cProj+cRevisa) )
	Do While !AEM->( Eof() ) .And. AEM->(AEM_FILIAL+AEM_PROJET+AEM_REVISA)==xFilial("AEM")+cProj+cRevisa
		If !MsSeek(AEM->AEM_INSUMO+AEM->AEM_ITEM)
			AEM->( RecLock("AEM",.F.) )
			AEM->( dbDelete() )
			AEM->( MsUnLock() )
		EndIf
		AEM->(dbSkip())
	EndDo
	
	dbGoTop()
	Do While !Eof()
		If lEnd
			Exit
		EndIf
		oProc:IncRegua2(STR0058 + " " + Alltrim(str(nRec)) + " " + STR0024 + " " + Alltrim(str(nTotal)) + "...")
		
		cCod := FieldGet( FieldPos( "AEM_INSUMO" ) ) + FieldGet( FieldPos( "AEM_ITEM" ) )
		AEM->( MsSeek(xFilial("AEM")+cProj+cRevisa+cCod) )
		AEM->( RecLock( "AEM", AEM->(Eof()) ) )
		dbSelectArea("cArqAEM")
		
		For nX := 1 to Len(aStru)
			SX3->(MsSeek(aStru[nX,1]))
			If !SX3->(Eof())
		   	   	nPos := AEM->(FieldPos( aStru[nX,1] ))
				Do Case
					Case aStru[nX,1] == "AEM_FILIAL"
						fVal := xFilial("AEM")
					Case aStru[nX,1] == "AEM_PROJET"
						fVal := cProj
					Case aStru[nX,1] == "AEM_REVISA"
						fVal := cRevisa
					Otherwise
			   	   		fVal := FieldGet( FieldPos( aStru[nX,1] ) )
				End Case
		   	   	If nPos != 0
					AEM->( FieldPut( nPos, fVal ) )
				EndIf
			EndIf
		Next

		AEM->( MsUnLock() )
		
		dbSkip()
		nRec++
	EndDo

	// AJT Composi็ใo aux do Projeto
	oProc:IncRegua1(STR0057 + " " + A005TableName("AJT") + "...")
	dbSelectArea("AJT")
	dbSetOrder(2)
	dbSelectArea("cArqAJT")
	aStru:=dbStruct()
	dbSetOrder(1)
	nRec:=1
	nTotal:=RecCount()
	oProc:SetRegua2(nTotal+1)
	oProc:IncRegua2(STR0059)
	AJT->( MsSeek(xFilial("AJT")+cProj+cRevisa) )
	Do While !AJT->( Eof() ) .And. AJT->(AJT_FILIAL+AJT_PROJET+AJT_REVISA)==xFilial("AJT")+cProj+cRevisa
		If !MsSeek(AJT->AJT_COMPUN)
			AJT->( RecLock("AJT",.F.) )
			AJT->( dbDelete() )
			AJT->( MsUnLock() )
		EndIf
		AJT->(dbSkip())
	EndDo
	
	dbGoTop()
	Do While !Eof()
		If lEnd
			Exit
		EndIf
		oProc:IncRegua2(STR0058 + " " + Alltrim(str(nRec)) + " " + STR0024 + " " + Alltrim(str(nTotal)) + "...")
		
		cCod := FieldGet( FieldPos( "AJT_COMPUN" ) )
		AJT->( MsSeek(xFilial("AJT")+cProj+cRevisa+cCod) )
		AJT->( RecLock( "AJT", AJT->(Eof()) ) )
		dbSelectArea("cArqAJT")
		
		For nX := 1 to Len(aStru)
			SX3->(MsSeek(aStru[nX,1]))
			If !SX3->(Eof())
		   	   	nPos := AJT->(FieldPos( aStru[nX,1] ))
				Do Case
					Case aStru[nX,1] == "AJT_FILIAL"
						fVal := xFilial("AJT")
					Case aStru[nX,1] == "AJT_PROJET"
						fVal := cProj
					Case aStru[nX,1] == "AJT_REVISA"
						fVal := cRevisa
					Otherwise
			   	   		fVal := FieldGet( FieldPos( aStru[nX,1] ) )
				End Case
		   	   	If nPos != 0
					AJT->( FieldPut( nPos, fVal ) )
				EndIf
			EndIf
		Next

		AJT->( MsUnLock() )
		
		dbSkip()
		nRec++
	EndDo

	// AJU Insumos da Composi็ใo aux do Projeto
	oProc:IncRegua1(STR0057 + " " + A005TableName("AJU") + "...")
	dbSelectArea("AJU")
	dbSetOrder(2)
	dbSelectArea("cArqAJU")
	aStru:=dbStruct()
	dbSetOrder(1)
	nRec:=1
	nTotal:=RecCount()
	oProc:SetRegua2(nTotal+1)
	oProc:IncRegua2(STR0059)
	AJU->( MsSeek(xFilial("AJU")+cProj+cRevisa) )
	Do While !AJU->( Eof() ) .And. AJU->(AJU_FILIAL+AJU_PROJET+AJU_REVISA)==xFilial("AJU")+cProj+cRevisa
		If !MsSeek(AJU->AJU_COMPUN+AJU->AJU_ITEM)
			AJU->( RecLock("AJU",.F.) )
			AJU->( dbDelete() )
			AJU->( MsUnLock() )
		EndIf
		AJU->(dbSkip())
	EndDo
	
	dbGoTop()
	Do While !Eof()
		If lEnd
			Exit
		EndIf
		oProc:IncRegua2(STR0058 + " " + Alltrim(str(nRec)) + " " + STR0024 + " " + Alltrim(str(nTotal)) + "...")
		
		cCod := FieldGet( FieldPos( "AJU_COMPUN" ) ) + FieldGet( FieldPos( "AJU_ITEM" ) )
		AJU->( MsSeek(xFilial("AJU")+cProj+cRevisa+cCod) )
		AJU->( RecLock( "AJU", AJU->(Eof()) ) )
		dbSelectArea("cArqAJU")
		
		For nX := 1 to Len(aStru)
			SX3->(MsSeek(aStru[nX,1]))
			If !SX3->(Eof())
		   	   	nPos := AJU->(FieldPos( aStru[nX,1] ))
				Do Case
					Case aStru[nX,1] == "AJU_FILIAL"
						fVal := xFilial("AJU")
					Case aStru[nX,1] == "AJU_PROJET"
						fVal := cProj
					Case aStru[nX,1] == "AJU_REVISA"
						fVal := cRevisa
					Otherwise
			   	   		fVal := FieldGet( FieldPos( aStru[nX,1] ) )
				End Case
		   	   	If nPos != 0
					AJU->( FieldPut( nPos, fVal ) )
				EndIf
			EndIf
		Next

		AJU->( MsUnLock() )
		
		dbSkip()
		nRec++
	EndDo

	// AJV Despesas da Composi็ใo aux do Projeto
	oProc:IncRegua1(STR0057 + " " + A005TableName("AJV") + "...")
	dbSelectArea("AJV")
	dbSetOrder(2)
	dbSelectArea("cArqAJV")
	aStru:=dbStruct()
	dbSetOrder(1)
	nRec:=1
	nTotal:=RecCount()
	oProc:SetRegua2(nTotal+1)
	oProc:IncRegua2(STR0059)
	AJV->( MsSeek(xFilial("AJV")+cProj+cRevisa) )
	Do While !AJV->( Eof() ) .And. AJV->(AJV_FILIAL+AJV_PROJET+AJV_REVISA)==xFilial("AJV")+cProj+cRevisa
		If !MsSeek(AJV->AJV_COMPUN+AJV->AJV_ITEM)
			AJV->( RecLock("AJV",.F.) )
			AJV->( dbDelete() )
			AJV->( MsUnLock() )
		EndIf
		AJV->(dbSkip())
	EndDo
	
	dbGoTop()
	Do While !Eof()
		If lEnd
			Exit
		EndIf
		oProc:IncRegua2(STR0058 + " " + Alltrim(str(nRec)) + " " + STR0024 + " " + Alltrim(str(nTotal)) + "...")
		
		cCod := FieldGet( FieldPos( "AJV_COMPUN" ) ) + FieldGet( FieldPos( "AJV_ITEM" ) )
		AJV->( MsSeek(xFilial("AJV")+cProj+cRevisa+cCod) )
		AJV->( RecLock( "AJV", AJV->(Eof()) ) )
		dbSelectArea("cArqAJV")
		
		For nX := 1 to Len(aStru)
			SX3->(MsSeek(aStru[nX,1]))
			If !SX3->(Eof())
		   	   	nPos := AJV->(FieldPos( aStru[nX,1] ))
				Do Case
					Case aStru[nX,1] == "AJV_FILIAL"
						fVal := xFilial("AJV")
					Case aStru[nX,1] == "AJV_PROJET"
						fVal := cProj
					Case aStru[nX,1] == "AJV_REVISA"
						fVal := cRevisa
					Otherwise
			   	   		fVal := FieldGet( FieldPos( aStru[nX,1] ) )
				End Case
		   	   	If nPos != 0
					AJV->( FieldPut( nPos, fVal ) )
				EndIf
			EndIf
		Next

		AJV->( MsUnLock() )
		
		dbSkip()
		nRec++
	EndDo

	// AJX Subcomposicoes da Composi็ใo aux do Projeto
	oProc:IncRegua1(STR0057 + " " + A005TableName("AJX") + "...")
	dbSelectArea("AJX")
	dbSetOrder(2)
	dbSelectArea("cArqAJX")
	aStru:=dbStruct()
	dbSetOrder(1)
	nRec:=1
	nTotal:=RecCount()
	oProc:SetRegua2(nTotal+1)
	oProc:IncRegua2(STR0059)
	AJX->( MsSeek(xFilial("AJX")+cProj+cRevisa) )
	Do While !AJX->( Eof() ) .And. AJX->(AJX_FILIAL+AJX_PROJET+AJX_REVISA)==xFilial("AJX")+cProj+cRevisa
		If !MsSeek(AJX->AJX_COMPUN+AJX->AJX_ITEM)
			AJX->( RecLock("AJX",.F.) )
			AJX->( dbDelete() )
			AJX->( MsUnLock() )
		EndIf
		AJX->(dbSkip())
	EndDo
	
	dbGoTop()
	Do While !Eof()
		If lEnd
			Exit
		EndIf
		oProc:IncRegua2(STR0058 + " " + Alltrim(str(nRec)) + " " + STR0024 + " " + Alltrim(str(nTotal)) + "...")
		
		cCod := FieldGet( FieldPos( "AJX_COMPUN" ) ) + FieldGet( FieldPos( "AJX_ITEM" ) )
		AJX->( MsSeek(xFilial("AJX")+cProj+cRevisa+cCod) )
		AJX->( RecLock( "AJX", AJX->(Eof()) ) )
		dbSelectArea("cArqAJX")
		
		For nX := 1 to Len(aStru)
			SX3->(MsSeek(aStru[nX,1]))
			If !SX3->(Eof())
		   	   	nPos := AJX->(FieldPos( aStru[nX,1] ))
				Do Case
					Case aStru[nX,1] == "AJX_FILIAL"
						fVal := xFilial("AJX")
					Case aStru[nX,1] == "AJX_PROJET"
						fVal := cProj
					Case aStru[nX,1] == "AJX_REVISA"
						fVal := cRevisa
					Otherwise
			   	   		fVal := FieldGet( FieldPos( aStru[nX,1] ) )
				End Case
		   	   	If nPos != 0
					AJX->( FieldPut( nPos, fVal ) )
				EndIf
			EndIf
		Next

		AJX->( MsUnLock() )
		
		dbSkip()
		nRec++
	EndDo

	// AFC Estrutura do Projeto
	oProc:IncRegua1(STR0057 + " " + A005TableName("AFC") + "...")
	dbSelectArea("AFC")
	dbSetOrder(1)
	dbSelectArea("cArqAFC")
	aStru:=dbStruct()
	dbSetOrder(1)
	nRec:=1
	nTotal:=RecCount()
	oProc:SetRegua2(nTotal+1)
	oProc:IncRegua2(STR0059)
	AFC->( MsSeek(xFilial("AFC")+cProj+cRevisa) )
	Do While !AFC->( Eof() ) .And. AFC->(AFC_FILIAL+AFC_PROJET+AFC_REVISA)==xFilial("AFC")+cProj+cRevisa
		If !MsSeek(AFC->AFC_EDT)
			AFC->( RecLock("AFC",.F.) )
			AFC->( dbDelete() )
			AFC->( MsUnLock() )
		EndIf
		AFC->(dbSkip())
	EndDo
	
	dbGoTop()
	Do While !Eof()
		If lEnd
			Exit
		EndIf
		oProc:IncRegua2(STR0058 + " " + Alltrim(str(nRec)) + " " + STR0024 + " " + Alltrim(str(nTotal)) + "...")
		
		cCod := FieldGet( FieldPos( "AFC_EDT" ) )
		AFC->( MsSeek(xFilial("AFC")+cProj+cRevisa+cCod) )
		AFC->( RecLock( "AFC", AFC->(Eof()) ) )
		dbSelectArea("cArqAFC")
		
		For nX := 1 to Len(aStru)
			SX3->(MsSeek(aStru[nX,1]))
			If !SX3->(Eof())
		   	   	nPos := AFC->(FieldPos( aStru[nX,1] ))
				Do Case
					Case aStru[nX,1] == "AFC_FILIAL"
						fVal := xFilial("AFC")
					Case aStru[nX,1] == "AFC_PROJET"
						fVal := cProj
					Case aStru[nX,1] == "AFC_REVISA"
						fVal := cRevisa
					Otherwise
			   	   		fVal := FieldGet( FieldPos( aStru[nX,1] ) )
				End Case
		   	   	If nPos != 0
					AFC->( FieldPut( nPos, fVal ) )
				EndIf
			EndIf
		Next

		AFC->( MsUnLock() )
		
		dbSkip()
		nRec++
	EndDo

	// AF9 Tarefas do Projeto
	oProc:IncRegua1(STR0057 + " " + A005TableName("AF9") + "...")
	dbSelectArea("AF9")
	dbSetOrder(1)
	dbSelectArea("cArqAF9")
	aStru:=dbStruct()
	dbSetOrder(1)
	nRec:=1
	nTotal:=RecCount()
	oProc:SetRegua2(nTotal+1)
	oProc:IncRegua2(STR0059)
	AF9->( MsSeek(xFilial("AF9")+cProj+cRevisa) )
	Do While !AF9->( Eof() ) .And. AF9->(AF9_FILIAL+AF9_PROJET+AF9_REVISA)==xFilial("AF9")+cProj+cRevisa
		If !MsSeek(AF9->AF9_TAREFA)
			AF9->( RecLock("AF9",.F.) )
			AF9->( dbDelete() )
			AF9->( MsUnLock() )
		EndIf
		AF9->(dbSkip())
	EndDo
	
	dbGoTop()
	Do While !Eof()
		If lEnd
			Exit
		EndIf
		oProc:IncRegua2(STR0058 + " " + Alltrim(str(nRec)) + " " + STR0024 + " " + Alltrim(str(nTotal)) + "...")
		
		cCod := FieldGet( FieldPos( "AF9_TAREFA" ) )
		AF9->( MsSeek(xFilial("AF9")+cProj+cRevisa+cCod) )
		AF9->( RecLock( "AF9", AF9->(Eof()) ) )
		dbSelectArea("cArqAF9")
		
		For nX := 1 to Len(aStru)
			SX3->(MsSeek(aStru[nX,1]))
			If !SX3->(Eof())
		   	   	nPos := AF9->(FieldPos( aStru[nX,1] ))
				Do Case
					Case aStru[nX,1] == "AF9_FILIAL"
						fVal := xFilial("AF9")
					Case aStru[nX,1] == "AF9_PROJET"
						fVal := cProj
					Case aStru[nX,1] == "AF9_REVISA"
						fVal := cRevisa
					Otherwise
			   	   		fVal := FieldGet( FieldPos( aStru[nX,1] ) )
				End Case
		   	   	If nPos != 0
					AF9->( FieldPut( nPos, fVal ) )
				EndIf
			EndIf
		Next

		AF9->( MsUnLock() )
		
		dbSkip()
		nRec++
	EndDo

	// AEL Insumos da tarefa do Projeto
	oProc:IncRegua1(STR0057 + " " + A005TableName("AEL") + "...")
	dbSelectArea("AEL")
	dbSetOrder(1)
	dbSelectArea("cArqAEL")
	aStru:=dbStruct()
	dbSetOrder(1)
	nRec:=1
	nTotal:=RecCount()
	oProc:SetRegua2(nTotal+1)
	oProc:IncRegua2(STR0059)
	AEL->( MsSeek(xFilial("AEL")+cProj+cRevisa) )
	Do While !AEL->( Eof() ) .And. AEL->(AEL_FILIAL+AEL_PROJET+AEL_REVISA)==xFilial("AEL")+cProj+cRevisa
		If !MsSeek(AEL->AEL_TAREFA + AEL->AEL_ITEM)
			AEL->( RecLock("AEL",.F.) )
			AEL->( dbDelete() )
			AEL->( MsUnLock() )
		EndIf
		AEL->(dbSkip())
	EndDo
	
	dbGoTop()
	Do While !Eof()
		If lEnd
			Exit
		EndIf
		oProc:IncRegua2(STR0058 + " " + Alltrim(str(nRec)) + " " + STR0024 + " " + Alltrim(str(nTotal)) + "...")
		
		cCod := FieldGet( FieldPos( "AEL_TAREFA" ) ) + FieldGet( FieldPos( "AEL_ITEM" ) )
		AEL->( MsSeek(xFilial("AEL")+cProj+cRevisa+cCod) )
		AEL->( RecLock( "AEL", AEL->(Eof()) ) )
		dbSelectArea("cArqAEL")
		
		For nX := 1 to Len(aStru)
			SX3->(MsSeek(aStru[nX,1]))
			If !SX3->(Eof())
		   	   	nPos := AEL->(FieldPos( aStru[nX,1] ))
				Do Case
					Case aStru[nX,1] == "AEL_FILIAL"
						fVal := xFilial("AEL")
					Case aStru[nX,1] == "AEL_PROJET"
						fVal := cProj
					Case aStru[nX,1] == "AEL_REVISA"
						fVal := cRevisa
					Otherwise
			   	   		fVal := FieldGet( FieldPos( aStru[nX,1] ) )
				End Case
		   	   	If nPos != 0
					AEL->( FieldPut( nPos, fVal ) )
				EndIf
			EndIf
		Next

		AEL->( MsUnLock() )
		
		dbSkip()
		nRec++
	EndDo

	// AFB Despesas da Tarefa do Projeto
	oProc:IncRegua1(STR0057 + " " + A005TableName("AFB") + "...")
	dbSelectArea("AFB")
	dbSetOrder(1)
	dbSelectArea("cArqAFB")
	aStru:=dbStruct()
	dbSetOrder(1)
	nRec:=1
	nTotal:=RecCount()
	oProc:SetRegua2(nTotal+1)
	oProc:IncRegua2(STR0059)
	AFB->( MsSeek(xFilial("AFB")+cProj+cRevisa) )
	Do While !AFB->( Eof() ) .And. AFB->(AFB_FILIAL+AFB_PROJET+AFB_REVISA)==xFilial("AFB")+cProj+cRevisa
		If !MsSeek(AFB->AFB_TAREFA + AFB->AFB_ITEM)
			AFB->( RecLock("AFB",.F.) )
			AFB->( dbDelete() )
			AFB->( MsUnLock() )
		EndIf
		AFB->(dbSkip())
	EndDo
	
	dbGoTop()
	Do While !Eof()
		If lEnd
			Exit
		EndIf
		oProc:IncRegua2(STR0058 + " " + Alltrim(str(nRec)) + " " + STR0024 + " " + Alltrim(str(nTotal)) + "...")
		
		cCod := FieldGet( FieldPos( "AFB_TAREFA" ) ) + FieldGet( FieldPos( "AFB_ITEM" ) )
		AFB->( MsSeek(xFilial("AFB")+cProj+cRevisa+cCod) )
		AFB->( RecLock( "AFB", AFB->(Eof()) ) )
		dbSelectArea("cArqAFB")
		
		For nX := 1 to Len(aStru)
			SX3->(MsSeek(aStru[nX,1]))
			If !SX3->(Eof())
		   	   	nPos := AFB->(FieldPos( aStru[nX,1] ))
				Do Case
					Case aStru[nX,1] == "AFB_FILIAL"
						fVal := xFilial("AFB")
					Case aStru[nX,1] == "AFB_PROJET"
						fVal := cProj
					Case aStru[nX,1] == "AFB_REVISA"
						fVal := cRevisa
					Otherwise
			   	   		fVal := FieldGet( FieldPos( aStru[nX,1] ) )
				End Case
		   	   	If nPos != 0
					AFB->( FieldPut( nPos, fVal ) )
				EndIf
			EndIf
		Next

		AFB->( MsUnLock() )
		
		dbSkip()
		nRec++
	EndDo

	// AEN Sub-composi็๕es da Tarefa do Projeto
	oProc:IncRegua1(STR0057 + " " + A005TableName("AEN") + "...")
	dbSelectArea("AEN")
	dbSetOrder(1)
	dbSelectArea("cArqAEN")
	aStru:=dbStruct()
	dbSetOrder(1)
	nRec:=1
	nTotal:=RecCount()
	oProc:SetRegua2(nTotal+1)
	oProc:IncRegua2(STR0059)
	AEN->( MsSeek(xFilial("AEN")+cProj+cRevisa) )
	Do While !AEN->( Eof() ) .And. AEN->(AEN_FILIAL+AEN_PROJET+AEN_REVISA)==xFilial("AEN")+cProj+cRevisa
		If !MsSeek(AEN->AEN_TAREFA + AEN->AEN_ITEM)
			AEN->( RecLock("AEN",.F.) )
			AEN->( dbDelete() )
			AEN->( MsUnLock() )
		EndIf
		AEN->(dbSkip())
	EndDo
	
	dbGoTop()
	Do While !Eof()
		If lEnd
			Exit
		EndIf
		oProc:IncRegua2(STR0058 + " " + Alltrim(str(nRec)) + " " + STR0024 + " " + Alltrim(str(nTotal)) + "...")
		
		cCod := FieldGet( FieldPos( "AEN_TAREFA" ) ) + FieldGet( FieldPos( "AEN_ITEM" ) )
		AEN->( MsSeek(xFilial("AEN")+cProj+cRevisa+cCod) )
		AEN->( RecLock( "AEN", AEN->(Eof()) ) )
		dbSelectArea("cArqAEN")
		
		For nX := 1 to Len(aStru)
			SX3->(MsSeek(aStru[nX,1]))
			If !SX3->(Eof())
		   	   	nPos := AEN->(FieldPos( aStru[nX,1] ))
				Do Case
					Case aStru[nX,1] == "AEN_FILIAL"
						fVal := xFilial("AEN")
					Case aStru[nX,1] == "AEN_PROJET"
						fVal := cProj
					Case aStru[nX,1] == "AEN_REVISA"
						fVal := cRevisa
					Otherwise
			   	   		fVal := FieldGet( FieldPos( aStru[nX,1] ) )
				End Case
		   	   	If nPos != 0
					AEN->( FieldPut( nPos, fVal ) )
				EndIf
			EndIf
		Next

		AEN->( MsUnLock() )
		
		dbSkip()
		nRec++
	EndDo

	// AFD Relacionamentos
	oProc:IncRegua1(STR0057 + " " + A005TableName("AFD") + "...")
	dbSelectArea("AFD")
	dbSetOrder(1)
	dbSelectArea("cArqAFD")
	aStru:=dbStruct()
	dbSetOrder(1)
	nRec:=1
	nTotal:=RecCount()
	oProc:SetRegua2(nTotal+1)
	oProc:IncRegua2(STR0059)
	AFD->( MsSeek(xFilial("AFD")+cProj+cRevisa) )
	Do While !AFD->( Eof() ) .And. AFD->(AFD_FILIAL+AFD_PROJET+AFD_REVISA)==xFilial("AFD")+cProj+cRevisa
		If !MsSeek(AFD->AFD_TAREFA + AFD->AFD_ITEM)
			AFD->( RecLock("AFD",.F.) )
			AFD->( dbDelete() )
			AFD->( MsUnLock() )
		EndIf
		AFD->(dbSkip())
	EndDo
	
	dbGoTop()
	Do While !Eof()
		If lEnd
			Exit
		EndIf
		oProc:IncRegua2(STR0058 + " " + Alltrim(str(nRec)) + " " + STR0024 + " " + Alltrim(str(nTotal)) + "...")
		
		cCod := FieldGet( FieldPos( "AFD_TAREFA" ) ) + FieldGet( FieldPos( "AFD_ITEM" ) )
		AFD->( MsSeek(xFilial("AFD")+cProj+cRevisa+cCod) )
		AFD->( RecLock( "AFD", AFD->(Eof()) ) )
		dbSelectArea("cArqAFD")
		
		For nX := 1 to Len(aStru)
			SX3->(MsSeek(aStru[nX,1]))
			If !SX3->(Eof())
		   	   	nPos := AFD->(FieldPos( aStru[nX,1] ))
				Do Case
					Case aStru[nX,1] == "AFD_FILIAL"
						fVal := xFilial("AFD")
					Case aStru[nX,1] == "AFD_PROJET"
						fVal := cProj
					Case aStru[nX,1] == "AFD_REVISA"
						fVal := cRevisa
					Otherwise
			   	   		fVal := FieldGet( FieldPos( aStru[nX,1] ) )
				End Case
		   	   	If nPos != 0
					AFD->( FieldPut( nPos, fVal ) )
				EndIf
			EndIf
		Next

		AFD->( MsUnLock() )
		
		dbSkip()
		nRec++
	EndDo

	// AFZ Cronograma por perํodo
	oProc:IncRegua1(STR0057 + " " + A005TableName("AFZ") + "...")
	dbSelectArea("AFZ")
	dbSetOrder(1)
	dbSelectArea("cArqAFZ")
	aStru:=dbStruct()
	dbSetOrder(1)
	nRec:=1
	nTotal:=RecCount()
	oProc:SetRegua2(nTotal+1)
	oProc:IncRegua2(STR0059)
	AFZ->( MsSeek(xFilial("AFZ")+cProj+cRevisa) )
	Do While !AFZ->( Eof() ) .And. AFZ->(AFZ_FILIAL+AFZ_PROJET+AFZ_REVISA)==xFilial("AFZ")+cProj+cRevisa
		If !MsSeek(AFZ->AFZ_TAREFA + DTOS(AFZ->AFZ_DATA))
			AFZ->( RecLock("AFZ",.F.) )
			AFZ->( dbDelete() )
			AFZ->( MsUnLock() )
		EndIf
		AFZ->(dbSkip())
	EndDo
	
	dbGoTop()
	Do While !Eof()
		If lEnd
			Exit
		EndIf
		oProc:IncRegua2(STR0058 + " " + Alltrim(str(nRec)) + " " + STR0024 + " " + Alltrim(str(nTotal)) + "...")
		
		cCod := FieldGet( FieldPos( "AFZ_TAREFA" ) ) + DTOS( FieldGet( FieldPos( "AFZ_DATA" ) ) )
		AFZ->( MsSeek(xFilial("AFZ")+cProj+cRevisa+cCod) )
		AFZ->( RecLock( "AFZ", AFZ->(Eof()) ) )
		dbSelectArea("cArqAFZ")
		
		For nX := 1 to Len(aStru)
			SX3->(MsSeek(aStru[nX,1]))
			If !SX3->(Eof())
		   	   	nPos := AFZ->(FieldPos( aStru[nX,1] ))
				Do Case
					Case aStru[nX,1] == "AFZ_FILIAL"
						fVal := xFilial("AFZ")
					Case aStru[nX,1] == "AFZ_PROJET"
						fVal := cProj
					Case aStru[nX,1] == "AFZ_REVISA"
						fVal := cRevisa
					Otherwise
			   	   		fVal := FieldGet( FieldPos( aStru[nX,1] ) )
				End Case
		   	   	If nPos != 0
					AFZ->( FieldPut( nPos, fVal ) )
				EndIf
			EndIf
		Next

		AFZ->( MsUnLock() )
		
		dbSkip()
		nRec++
	EndDo

	// AFP Eventos do Projeto
	oProc:IncRegua1(STR0057 + " " + A005TableName("AFP")  + "...")
	dbSelectArea("AFP")
	dbSetOrder(1)
	dbSelectArea("cArqAFP")
	aStru:=dbStruct()
	dbSetOrder(1)
	nRec:=1
	nTotal:=RecCount()
	oProc:SetRegua2(nTotal+1)
	oProc:IncRegua2(STR0059)
	AFP->( MsSeek(xFilial("AFP")+cProj+cRevisa) )
	Do While !AFP->( Eof() ) .And. AFP->(AFP_FILIAL+AFP_PROJET+AFP_REVISA)==xFilial("AFP")+cProj+cRevisa
		If !MsSeek(AFP->AFP_TAREFA + AFP->AFP_ITEM)
			AFP->( RecLock("AFP",.F.) )
			AFP->( dbDelete() )
			AFP->( MsUnLock() )
		EndIf
		AFP->(dbSkip())
	EndDo
	
	dbGoTop()
	Do While !Eof()
		If lEnd
			Exit
		EndIf
		oProc:IncRegua2(STR0058 + " " + Alltrim(str(nRec)) + " " + STR0024 + " " + Alltrim(str(nTotal)) + "...")
		
		cCod := FieldGet( FieldPos( "AFP_TAREFA" ) ) + FieldGet( FieldPos( "AFP_ITEM" ) )
		AFP->( MsSeek(xFilial("AFP")+cProj+cRevisa+cCod) )
		AFP->( RecLock( "AFP", AFP->(Eof()) ) )
		dbSelectArea("cArqAFP")
		
		For nX := 1 to Len(aStru)
			SX3->(MsSeek(aStru[nX,1]))
			If !SX3->(Eof())
		   	   	nPos := AFP->(FieldPos( aStru[nX,1] ))
				Do Case
					Case aStru[nX,1] == "AFP_FILIAL"
						fVal := xFilial("AFP")
					Case aStru[nX,1] == "AFP_PROJET"
						fVal := cProj
					Case aStru[nX,1] == "AFP_REVISA"
						fVal := cRevisa
					Otherwise
			   	   		fVal := FieldGet( FieldPos( aStru[nX,1] ) )
				End Case
		   	   	If nPos != 0
					AFP->( FieldPut( nPos, fVal ) )
				EndIf
			EndIf
		Next

		AFP->( MsUnLock() )
		
		dbSkip()
		nRec++
	EndDo

	// AJ4 Relacionamentos Tarefa x EDT
	oProc:IncRegua1(STR0057 + " " + A005TableName("AJ4") + "...")
	dbSelectArea("AJ4")
	dbSetOrder(1)
	dbSelectArea("cArqAJ4")
	aStru:=dbStruct()
	dbSetOrder(1)
	nRec:=1
	nTotal:=RecCount()
	oProc:SetRegua2(nTotal+1)
	oProc:IncRegua2(STR0059)
	AJ4->( MsSeek(xFilial("AJ4")+cProj+cRevisa) )
	Do While !AJ4->( Eof() ) .And. AJ4->(AJ4_FILIAL+AJ4_PROJET+AJ4_REVISA)==xFilial("AJ4")+cProj+cRevisa
		If !MsSeek(AJ4->AJ4_TAREFA + AJ4->AJ4_ITEM)
			AJ4->( RecLock("AJ4",.F.) )
			AJ4->( dbDelete() )
			AJ4->( MsUnLock() )
		EndIf
		AJ4->(dbSkip())
	EndDo
	
	dbGoTop()
	Do While !Eof()
		If lEnd
			Exit
		EndIf
		oProc:IncRegua2(STR0058 + " " + Alltrim(str(nRec)) + " " + STR0024 + " " + Alltrim(str(nTotal)) + "...")
		
		cCod := FieldGet( FieldPos( "AJ4_TAREFA" ) ) + FieldGet( FieldPos( "AJ4_ITEM" ) )
		AJ4->( MsSeek(xFilial("AJ4")+cProj+cRevisa+cCod) )
		AJ4->( RecLock( "AJ4", AJ4->(Eof()) ) )
		dbSelectArea("cArqAJ4")
		
		For nX := 1 to Len(aStru)
			SX3->(MsSeek(aStru[nX,1]))
			If !SX3->(Eof())
		   	   	nPos := AJ4->(FieldPos( aStru[nX,1] ))
				Do Case
					Case aStru[nX,1] == "AJ4_FILIAL"
						fVal := xFilial("AJ4")
					Case aStru[nX,1] == "AJ4_PROJET"
						fVal := cProj
					Case aStru[nX,1] == "AJ4_REVISA"
						fVal := cRevisa
					Otherwise
			   	   		fVal := FieldGet( FieldPos( aStru[nX,1] ) )
				End Case
		   	   	If nPos != 0
					AJ4->( FieldPut( nPos, fVal ) )
				EndIf
			EndIf
		Next

		AJ4->( MsUnLock() )
		
		dbSkip()
		nRec++
	EndDo

	// Apaga os arquivos temporarios

	oProc:IncRegua1(STR0060)

	oProc:SetRegua2(16)

	oProc:IncRegua2(STR0061 + " " + cArqAF8 + "...")
	A005Clean("cArqAF8", cArqAF8, @cErros)
	
	oProc:IncRegua2(STR0061 + " " + cArqAJY + "...")
	A005Clean("cArqAJY", cArqAJY, @cErros)

	oProc:IncRegua2(STR0061 + " " + cArqAEM + "...")
	A005Clean("cArqAEM", cArqAEM, @cErros)
	
	oProc:IncRegua2(STR0061 + " " + cArqAJT + "...")
	A005Clean("cArqAJT", cArqAJT, @cErros)
	
	oProc:IncRegua2(STR0061 + " " + cArqAJU + "...")
	A005Clean("cArqAJU", cArqAJU, @cErros)
	
	oProc:IncRegua2(STR0061 + " " + cArqAJV + "...")
	A005Clean("cArqAJV", cArqAJV, @cErros)
	
	oProc:IncRegua2(STR0061 + " " + cArqAJX + "...")
	A005Clean("cArqAJX", cArqAJX, @cErros)
	
	oProc:IncRegua2(STR0061 + " " + cArqAFC + "...")
	A005Clean("cArqAFC", cArqAFC, @cErros)

	oProc:IncRegua2(STR0061 + " " + cArqAF9 + "...")
	A005Clean("cArqAF9", cArqAF9, @cErros)

	oProc:IncRegua2(STR0061 + " " + cArqAEL + "...")
	A005Clean("cArqAEL", cArqAEL, @cErros)

	oProc:IncRegua2(STR0061 + " " + cArqAFB + "...")
	A005Clean("cArqAFB", cArqAFB, @cErros)

	oProc:IncRegua2(STR0061 + " " + cArqAEN + "...")
	A005Clean("cArqAEN", cArqAEN, @cErros)

	oProc:IncRegua2(STR0061 + " " + cArqAFD + "...")
	A005Clean("cArqAFD", cArqAFD, @cErros)

	oProc:IncRegua2(STR0061 + " " + cArqAFZ + "...")
	A005Clean("cArqAFZ", cArqAFZ, @cErros)

	oProc:IncRegua2(STR0061 + " " + cArqAFP + "...")
	A005Clean("cArqAFP", cArqAFP, @cErros)

	oProc:IncRegua2(STR0061 + " " + cArqAJ4 + "...")
	A005Clean("cArqAJ4", cArqAJ4, @cErros)

	dbSelectArea("AF8")
	MsUnlock()

EndIf

If cErros<>""
	A005ErrMsg(cErros)
ElseIf lOk
	Aviso(STR0003, STR0062, {STR0005}, 2) //"Aviso" // "Arquivo importado com sucesso" // "Fechar"
EndIf


RestArea(aAreaSX3)
RestArea(aAreaAF8)
RestArea(aAreaAJY)
RestArea(aAreaAEM)
RestArea(aAreaAJT)
RestArea(aAreaAJU)
RestArea(aAreaAJV)
RestArea(aAreaAJX)
RestArea(aAreaAFC)
RestArea(aAreaAF9)
RestArea(aAreaAEL)
RestArea(aAreaAFB)
RestArea(aAreaAEN)
RestArea(aAreaAFD)
RestArea(aAreaAFZ)
RestArea(aAreaAFP)
RestArea(aAreaAJ4)
RestArea(aArea)

Return

