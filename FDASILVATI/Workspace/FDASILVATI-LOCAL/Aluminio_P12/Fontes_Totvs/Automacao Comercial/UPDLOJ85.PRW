#INCLUDE "Protheus.ch"
#INCLUDE "UpdLoj85.ch"

#DEFINE X3_USADO_EMUSO 		"€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO 		"€€€€€€€€€€€€€€€" 
#DEFINE X3_USADO_OBRIGATO 		"€€€€€€€€€€€€€€ฐ"   
#DEFINE X3_NAOOBRIGAT 			"ม€" 
#DEFINE X3_RESER 				"þภ"  
#DEFINE X3_RESEROBRIG 			"€"  
#DEFINE X3_RESER_NUMERICO 		"๘ว" 
#DEFINE X3_RES					"€€"

Static cRotina		:= "UpdLoj85"
Static nTamDiv		:= 125

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณUpdLoj85   บAutor  ณVendas Clientes       บ Data ณ  02/08/11   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para ajuste de sx6                                      บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLOJA e SigaFRT                                             บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function UpdLoj85()

Local lRet			:= .T.

Private oMainWnd
Private aArq  		:= {}
Private aAjUnico	:= {}
Private lSIX		:= .F.

//Desligar refresh no lock do TOP
#IFDEF TOP
	TCInternal(5,'*OFF')
#ENDIF
Set Deleted On
//Interface para viabilizar o emprego da barra de progressao e da funcao Aviso
DEFINE WINDOW oMainWnd FROM 0,0 TO 01,1 TITLE OemToAnsi(STR0001) //"Ajustes de dicionแrio"
ACTIVATE WINDOW oMainWnd ICONIZED ON INIT (lRet := PergProc(),oMainWnd:End())
If 	!lRet
	Return Nil
Endif
Processa({|| ProcAtua()},cRotina,STR0002,.F.) //"Processando ajustes..."

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPergProc   บAutor  ณVendas Clientes       บ Data ณ  12/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                               บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function PergProc()

Local lRet			:= .T.
Local cMens			:= ""

cMens := STR0003 + CRLF //"Atencao !"
cMens += STR0004 + CRLF //"Esta rotina irแ atualizar os dicionแrios de dados para a utiliza็ใo de "
cMens += STR0005 + CRLF //"novas funcionalidades do SIGALOJA/SIGAFAT."
cMens += STR0006 + CRLF //"Importante : "
cMens += STR0007 //"1. Nใo devem existir usuแrios utilizando o sistema durante a "
cMens += STR0008 + CRLF //"atualiza็ใo!"
If Aviso(STR0009,cMens,{STR0010,STR0011},3) # 1 //"Ajustes de dicionแrio-SIGALOJA/SIGAFAT"###"Confirmar"###"Cancelar"
	Return !lRet
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProcAtua   บAutor  ณVendas Clientes       บ Data ณ  12/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para processar as atualizacoes                          บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ProcAtua()

Local lRet			:= .T.
Local aEmp			:= ConectaSM0()
Local ni			:= 0
Local nx			:= 0
Local cLOG			:= ""
Local cLOGArq		:= ""
Local cTipoArq    	:= STR0012 //"Arquivos Texto (*.TXT) |*.txt|"
Local oTela	
Local oMemo
Local oFont

Private nEtapas	:= 7

If Len(aEmp) == 0
	Return Nil
Endif
ProcRegua(1)
IncProc(STR0014) //"Processando ajustes (iniciando)"
//Avaliar os ambientes
For ni := 1 to Len(aEmp)
	RpcSetType(3)
	RpcSetEnv(aEmp[ni][1],aEmp[ni][2])
	RpcClearEnv()	
	OpenSm0Excl()	
Next ni
If cPaisLoc # "BRA"
	MsgAlert(STR0013,cRotina) //"Esta rotina destina-se somente para a localidade Brasil."
	Return Nil
Endif
//Processar as empresas e filiais
For ni := 1 to Len(aEmp)
	RpcSetType(3)
	RpcSetEnv(aEmp[ni][1],aEmp[ni][2])
	ProcRegua(nEtapas)

	IncProc(STR0015) //"Ajustando o SX6"
	cLOG += ProcAjSX6()
			
	RpcClearEnv()
	OpenSm0Excl()	
Next ni
RpcSetEnv(aEmp[1][1],aEmp[1][2],,,,,{"SL1"})
cLOG := STR0016 + CRLF + IIf(Empty(cLOG),Replicate("-",nTamDiv) + CRLF + STR0017,cLOG) //"LOG DA ATUALIZAวรO :"###"NENHUM AJUSTE EFETUADO"
DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
DEFINE MSDIALOG oTela TITLE STR0018 FROM 3,0 to 500,658 PIXEL //"Ajustes concluํdos"
@05,05 GET oMemo VAR cLOG MEMO SIZE 320,230 OF oTela PIXEL
oMemo:bRClicked := {||AllwaysTrue()}
oMemo:oFont := oFont
DEFINE SBUTTON  FROM 237,300 TYPE 1 ACTION oTela:End() ENABLE OF oTela PIXEL
DEFINE SBUTTON  FROM 237,265 TYPE 13 ACTION (cArqLOG := cGetFile(cTipoArq,""),IIf(Empty(cArqLOG),.T.,MemoWrite(cArqLOG,cLOG))) ENABLE OF oTela PIXEL
ACTIVATE MSDIALOG oTela CENTER

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProcAjSX6  บAutor  ณVendas Clientes       บ Data ณ  16/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para processar as atualizacoes no SX6                   บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ProcAjSX6()

Local cRet			:= ""
Local aSX6			:= {}
Local aEstru		:= {}
Local cFil			:= Space(RetTamCmp("033","L1_FILIAL"))
Local ni			:= 0
Local nx			:= 0

aEstru := {"X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD",;
	"X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}


//		   X6_FIL	,X6_VAR			,X6_TIPO,X6_DESCRIC		,X6_DSCSPA		,X6_DSCENG		,X6_DESC1		,X6_DSCSPA1		,X6_DSCENG1		,X6_DESC2		,X6_DSCSPA2		,X6_DSCENG2		,X6_CONTEUD	,X6_CONTSPA	,X6_CONTENG	,X6_PROPRI	,X6_PYME
aAdd(aSX6,{cFil		,"MV_LJRECPA"	,"L"	,STR0019		,STR0019		,STR0019		,""				,""				,""				,""				,""				,""				,".T."		,".T."		,".T."		,"S"		,"S"}) //"Recalcula o valor das parcelas ao alterar dados ?"

ProcRegua(Len(aSX6))
dbSelectArea("SX6")
SX6->(dbSetOrder(1))
For ni := 1 to Len(aSX6)
	IncProc()
	If !SX6->(dbSeek(aSX6[ni][1] + aSX6[ni][2]))
		cRet += STR0020 + aSX6[ni][2] + CRLF //"- Inclusใo do parโmetro : "
		RecLock("SX6",.T.)
		For nx := 1 to Len(aEstru)
			SX6->&(aEstru[nx]) := aSX6[ni][nx]
		Next nx
		dbCommit()
		MsUnlock()
	Endif
Next ni
If !Empty(cRet)
	cRet := Replicate("-",nTamDiv) + CRLF + STR0021 + CRLF + cRet //"AJUSTES NO SX6 : "
Endif

Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณConectaSM0 บAutor  ณVendas Clientes       บ Data ณ  12/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para conectar em modo exclusivo o SIGAMAT.EMP           บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ConectaSM0()

Local aRet			:= {}
Local cArq			:= "SIGAMAT.EMP"
Local cArqInd		:= "SIGAMAT.IND"
Local nCont			:= 0
Local lOk			:= .F.
Local lFWLoadSM0	:= FindFunction("FWLoadSM0")
Local lFWCodFilSM0 	:= FindFunction("FWCodFil")
	
Static nTentativas	:= 10
Static nIntervalo	:= 100

Do While nCont <= nTentativas                                  	
	dbUseArea(.T.,/*dbSetDriver()*/,cArq,"SM0",.F.,.F.)
	If Select("SM0") # 0
		SM0->(dbSetIndex(cArqInd))
		SM0->(dbGoTop())
		lOk := .T.
		Exit
	Endif
	nCont++
	Sleep(nIntervalo)
EndDo
If !lOk
	MsgAlert(STR0022 + CRLF + STR0023,cRotina) //"O arquivo de empresas nใo pode ser aberta em modo exclusivo!"###"Processo de atualiza็ใo cancelado!"
	Break
Endif
If lFWLoadSM0
	aRet := FWLoadSM0()
Else
	Do While !SM0->(Eof())
		aAdd(aRet,{SM0->M0_CODIGO,IIf(lFWCodFilSM0,FWCodFil(),SM0->M0_CODFIL),"","","",SM0->M0_NOME,SM0->M0_FILIAL})
		SM0->(dbSkip())
	EndDo
Endif
SM0->(dbGoTop())

Return aRet        

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRetTamCmp  บAutor  ณVendas Clientes       บ Data ณ  16/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para retornar o tamanho padrao de um determinado campo  บฑฑ
ฑฑบ          ณpesquisando o seu tamanho na tabela de grupo de campos.        บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function RetTamCmp(cGrupo,cCampo,nTamPad)

Local aAreaSXG		:= SXG->(GetArea())
Local nTam			:= 0

Default nTamPad	:= TamSX3(cCampo)[1]

If Empty(cGrupo) .OR. Empty(cCampo) .OR. Empty(nTamPad)
	Return nTam
Endif
dbSelectArea("SXG")
SXG->(dbSetOrder(1))
If SXG->(dbSeek(cGrupo))
	If SXG->XG_SIZE < nTamPad
		nTam := nTamPad
	Else
		nTam := SXG->XG_SIZE
	Endif
Else
	nTam := nTamPad
Endif
RestArea(aAreaSXG)

Return nTam


