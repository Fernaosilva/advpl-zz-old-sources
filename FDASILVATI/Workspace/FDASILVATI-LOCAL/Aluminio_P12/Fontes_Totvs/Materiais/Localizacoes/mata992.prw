#INCLUDE "MATA992.ch"
#INCLUDE "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMATA992   บ Autor ณ Julio Cesar        บ Fechaณ  02-06-03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Realiza o cadastro do arquivo SFP, onde eh determinado o   บฑฑ
ฑฑบ          ณ CAI para cada range de notas e serie.                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ      
ฑฑบUso       ณ MATA992                                                    บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ PROGRAMADOR  ณ DATA   ณ BOPS ณ  MOTIVO DA ALTERACAO                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณMayra Camargo ณ14/07/16ณPCREQ-ณSe agrega funcionalidad para PERU para  ณฑฑ
ฑฑณ              ณ        ณ5713  ณpermitir que FP_SERIE2  sea editable al ณฑฑ
ฑฑณ              ณ        ณ      ณalterar un registro.                    ณฑฑ
ฑฑศออออออออออออออฯออออออออฯออออออฯออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function MATA992
Local aGerarCFD := {}
Local cMsgCFD   := ""
Local nX        := 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRelease 11.5 - Controle de Formularios ณ
//ณPaises:Chile/Colombia  - F1CHI		  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local lCFolLocR5 :=	GetRpoRelease ("R5") .AND. ;
					SuperGetMv("MV_CTRLFOL",,.F.) .AND. ;
					cPaisLoc$"CHI|COL"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracion de Variables                                            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private cCadastro := STR0001 //"Archivo de Control de Formularios"
Private cString   := "SFP"
Private cDelFunc  := "MA992DelOk()"
Private lGerarCFD := .F.
Private aRotina   := MenuDef()


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRelease 11.5 - Controle de Formularios                       ณ
//ณPara os seguintes paises localizados, a rotina sera executadaณ
//ณno SIGALOJA apenas p/ release 11.5 e parametro MV_CTRLFOL = Tณ
//ณPaises: Chile/Colombia   - F1CHI                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If cPaisLoc $ "CHI|COL" .AND. nModulo == 12
	If !lCFolLocR5
		Return NIL
	EndIf
EndIf	      

lGerarCFD := .F.
aGerarCFD := CFDVerific()
If aGerarCFD[1] <> "0" 
	If Empty(aGerarCFD[2])
		lGerarCFD := .T.
	Else
	    If !Empty(aGerarCFD[2])
			cMsgCFD := ""
			For nX := 1 To Len(aGerarCFD[2])
				cMsgCFD += aGerarCFD[2][nX][2] + CRLF
			Next
			MsgAlert(cMsgCFD,STR0017)
		Endif
	Endif
Endif
dbSelectArea("SFP")
dbSetOrder(1)

If aGerarCFD[1] == "0" .Or. lGerarCFD
	dbSelectArea(cString)
	mBrowse( 6,1,22,75,cString)
Endif

Return Nil

/*/
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณA992Incluiณ Autor ณ Julio Cesar           ณ Data | 02/06/03 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Programa de atualizacao de Controle de Formularios         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ A992Inclui(ExpC1,ExpN1,ExpN2)                              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpC1 = Alias do arquivo                                   ณฑฑ
ฑฑณ          ณ ExpN1 = Numero do registro                                 ณฑฑ
ฑฑณ          ณ ExpN2 = Opcao selecionada                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ MATA992                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
FUNCTION A992Inclui(cAlias,nReg,nOpc)
LOCAL nOpcA 
LOCAL l992Inc  := (ExistBlock("M992Inc"))
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Limpa algum filtro do SFP                                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
LOCAL cOldFilter := SFP->( dbFilter() ) 
SFP->( dbClearFilter() ) 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a entrada de dados do arquivo                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
PRIVATE aTELA[0][0],aGETS[0]

While .T.
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Envia para processamento dos Gets          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nOpcA:=0
	
	Begin Transaction
	nOpcA:=AxInclui( cAlias, nReg, nOpc,,,,"MA992TudOk(nOpc,nReg)")
	If l992Inc
		ExecBlock("M992Inc",.f.,.f., nOpcA )
	Endif
	End Transaction
	Exit
EndDo
dbSelectArea(cAlias)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Retorna o filtro original                                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !Empty( cOldFilter )                                          
	SET FILTER TO &cOldFilter
EndIf                     
	
Return Nil

/*/
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณA992Alteraณ Autor ณ Julio Cesar           ณ Data | 02/06/03 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Programa de alteracao de Controle de Formularios           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ A992Altera(ExpC1,ExpN1,ExpN2)                              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpC1 = Alias do arquivo                                   ณฑฑ
ฑฑณ          ณ ExpN1 = Numero do registro                                 ณฑฑ
ฑฑณ          ณ ExpN2 = Opcao selecionada                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ MATA992                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
FUNCTION A992Altera(cAlias,nReg,nOpc)

Local nOpcA 
Local l992Alt    := (ExistBlock("M992Alt")) 
Local aCpos      := {"FP_NUMINI","FP_NUMFIM","FP_CAI","FP_DTAVAL","FP_ATIVO"}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRelease 11.5 - Controle de Formularios ณ
//ณPaises:Chile/Colombia - F1CHI		  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local lCFolLocR5 :=	GetRpoRelease ("R5") .AND. ;
					SuperGetMv("MV_CTRLFOL",,.F.) .AND. ;
					cPaisLoc$"CHI|COL"

If cPaisLoc <> 'EQU' 
	Private aDadosOri := {SFP->FP_NUMINI,SFP->FP_NUMFIM,SFP->FP_CAI}
Else
	Private aDadosOri := {SFP->FP_NUMINI,SFP->FP_NUMFIM,SFP->FP_NUMAUT}
EndIf					

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a entrada de dados do arquivo                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
PRIVATE aTELA[0][0],aGETS[0]

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Localizacao Bolivia                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If cPaisLoc == "BOL" .And. LocBol()
	aCpos := {"FP_NUMINI","FP_NUMFIM","FP_CAI","FP_DTAVAL","FP_ATIVO","FP_SERIE","FP_NUMAUT","FP_CODCTR","FP_CHAVE","FP_ESPECIE","FP_LOTE"}
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ       Tratamento especifico para localizado Peru        ณ
//ณ  Abaixo estใo os campos ficam editaveis na altera็ใo da ณ 
//ณ tabela SFP (Controle de formulแrios)                    ณ  
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If cPaisLoc == "PER"
	aCpos := {"FP_DTAVAL","FP_SERIE","FP_FILUSO","FP_NUMINI","FP_NUMFIM","FP_NUMAUT","FP_ATIVO","FP_SERIE2"}
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Localizacao Colombia                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If cPaisLoc == "COL"
	aCpos := {"FP_DTAVAL","FP_SERIE","FP_FILUSO","FP_NUMINI","FP_NUMFIM","FP_NUMAUT","FP_ATIVO"}
EndIf
	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Localizacao Equador                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
If cPaisLoc == "EQU" 
	aCpos      := {"FP_NUMINI","FP_NUMFIM","FP_NUMAUT","FP_DTAVAL","FP_ATIVO"}
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Localizacao Chile - Release 11.5  - F1CHI  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
If lCFolLocR5
	If cPaisLoc == "CHI" 
		aCpos      := {"FP_DTAVAL","FP_ATIVO"}
	EndIf
EndIf

If lGerarCFD
	Aadd(aCpos,"FP_NRCERT")
	Aadd(aDadosOri,SFP->FP_NRCERT)
Endif

While .T.
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Envia para processamento dos Gets          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nOpcA:=0
	
	Begin Transaction                                      
	nOpcA:=AxAltera(cAlias,nReg,nOpc,,aCpos,,,"MA992TudOk(nOpc,nReg)")
	If l992Alt
		ExecBlock("M992Alt",.f.,.f., nOpcA )
	Endif
	End Transaction
	Exit
EndDo
dbSelectArea(cAlias)
	
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMA992TudOkบ Autor ณ Julio Cesar        บ Fechaณ  02-06-03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Realiza a validacao que verifica se a chave informada ja   บฑฑ
ฑฑบ          ณ existe no arquivo SFP.                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MATA992                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function MA992TudOk(nOpc,nReg)

Local lRet     := .T.
Local aAreaAtu := GetArea()
Local cMsg := ""
Local aDadosNew:= {} 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRelease 11.5 - Controle de Formularios ณ
//ณPaises:Chile/Colombia  - F1CHI		  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local lCFolLocR5 :=	GetRpoRelease ("R5") .AND. ;
					SuperGetMv("MV_CTRLFOL",,.F.) .AND. ;
					cPaisLoc$"CHI|COL"

// Isaac Silva 14/01/2010
// Rotina para validar os campos, nao esquecer de SUBSTITUIR MSGALERT POR STR

If SFP->(FieldPos("FP_TIPOFOR")) > 0  .And. SFP->(FieldPos("FP_QTDITEM"))  > 0
	If M->FP_TIPOFOR=="1" .And. M->FP_QTDITEM == 0
		MsgAlert(STR0018) // "O Tipo Form. Pr้-Impresso, o campo QtItPreImp,nใo deverแ ser Zero"
		lRet := .F.
	ElseIf M->FP_TIPOFOR=="2" .And. M->FP_QTDITEM > 0
		MsgAlert(STR0019) //"O Tipo Form. Normal, o campo QtItPreImp,deverแ ser Zero"
		lRet := .F.
	ElseIf M->FP_TIPOFOR=="1" .And. Empty(M->FP_NUMFIM)
		MsgAlert(STR0020) //" Numero final de formulario ้ obrigatorio"        
		lRet := .F.
	ElseIf M->FP_TIPOFOR=="2" .And. !Empty(M->FP_NUMFIM)
		MsgAlert(STR0021) //"Numero final nao deve ser preenchido para o formulario auto impresso"
		lRet := .F.
	Endif
EndIf

//
If lGerarCFD
	M->FP_NUMINI := PadL(AllTrim(M->FP_NUMINI),TamSX3("FP_NUMINI")[1],"0")
	M->FP_NUMFIM := PadL(AllTrim(M->FP_NUMFIM),TamSX3("FP_NUMFIM")[1],"0")
	If (Empty(M->FP_NRCERT) .Or. Empty(M->FP_NUMINI) .Or. Val(M->FP_NUMFIM) <= 0) .OR. ( cPaisLoc != "MEX" .And. Empty(M->FP_CAI))
		cMsg := STR0013 + CRLF
		cMsg += RetTitle("FP_FILUSO") + CRLF
		If (cPaisLoc != "MEX")
			cMsg += RetTitle("FP_CAI") + CRLF
		EndIf
		cMsg += RetTitle("FP_NRCERT") + CRLF
		cMsg += RetTitle("FP_NUMINI") + CRLF
		cMsg += RetTitle("FP_NUMFIM") + CRLF + CRLF
		cMsg += STR0014
		MsgAlert(cMsg)
		lRet := .F.
	Endif
Endif

M->FP_FILUSO := Iif(Empty(M->FP_FILUSO), cFilAnt,M->FP_FILUSO)

If cPaisLoc <> 'EQU'
	aDadosNew:= {M->FP_FILUSO,M->FP_SERIE,M->FP_CAI,M->FP_NUMINI,;
             M->FP_NUMFIM,M->FP_ESPECIE}
Else
	aDadosNew:= {M->FP_FILUSO,M->FP_SERIE,M->FP_NUMAUT,M->FP_NUMINI,;
             M->FP_NUMFIM,M->FP_ESPECIE}	
EndIf

//So valida a existencia de registros igual quando se trata de inclusoes
If lRet
	If nOpc == 3
		SFP->(dbSetOrder(3))
		If SFP->( dbSeek(xFilial("SFP")+aDadosNew[1]+aDadosNew[2]+aDadosNew[3]+;
		          aDadosNew[4]+aDadosNew[5]+aDadosNew[6]) )
		    
		    If lGerarCFD      
				MsgAlert(STR0015)
			Else
				MsgAlert(STR0007) //"Ja existe o CAI informado. Inclusao na realizada."
			Endif
			lRet := .F.
		EndIf
	EndIf
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRelease 11.5 - Controle de Formularios ณ
//ณPaises:Chile/Colombia - F1CHI		  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lCFolLocR5
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณUm range de numeracao deve ser unico exclusivo ณ
	//ณpara uma determinada serie , Exemplo: 		  ณ
	//ณ                                               ณ
	//ณSERIE 	ESPECIE	INICIO  FIM                   ณ
	//ณ------ 	------- -------	------				  ณ
	//ณSR1     	FCT     00001   00010                 ณ
	//ณSR2     	BLT     00011   00020                 ณ
	//ณSR2     	BLT     00001   00010 <----ERRADO !!  ณ	
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lRet .And. dbSeek(xFilial("SFP"))
	 	While !Eof() .And.	SFP->FP_FILIAL==xFilial("SFP")   
			If (nOpc == 4 .And. RecNo() <> nReg) .Or. nOpc == 3
				//Verifica se o numero inicial informado ja pertence a algum range...
				If aDadosNew[4] >= SFP->FP_NUMINI .And. aDadosNew[4] <= SFP->FP_NUMFIM .AND. SFP->FP_SERIE== aDadosNew[2] .AND. SFP->FP_ESPECIE == aDadosNew[6]				   
					MsgAlert(STR0008) //"Ja existe um intervalo para o numero inicial informado. Inclusao na realizada"
					lRet := .F.
					Exit
				EndIf
								
				//Verifica se o numero final informado ja pertence a algum range...
				If aDadosNew[5] >= SFP->FP_NUMINI .And. aDadosNew[5] <= SFP->FP_NUMFIM .AND. SFP->FP_SERIE== aDadosNew[2] .AND. SFP->FP_ESPECIE == aDadosNew[6]	 			   
					MsgAlert(STR0009) //"Ja existe um intervalo para o numero final informado. Inclusao na realizada"
					lRet := .F.
					Exit
				EndIf 				
				
				//Verifica se a serie ja esta em uso por outro lote de formulario.
				If aDadosNew[2] == SFP->FP_SERIE .And. aDadosNew[4] >= SFP->FP_NUMINI .And. aDadosNew[5] <= SFP->FP_NUMFIM .And. SFP->FP_ESPECIE == aDadosNew[6]
					MsgAlert(STR0022)//"A s้rie informada jแ estแ em uso !"
					lRet := .F.
					Exit
				EndIf
									
			EndIf	
			dbSkip()
		End	
	EndIf
Else 
	SFP->(dbSetOrder(5))
If lRet .And. SFP->( dbSeek(xFilial("SFP")+aDadosNew[1]+aDadosNew[2]+aDadosNew[6]) )
	While SFP->(!Eof()) .And.	xFilial("SFP")+SFP->FP_FILUSO+SFP->FP_SERIE+SFP->FP_ESPECIE ==;
	    	                xFilial("SFP")+aDadosNew[1]+aDadosNew[2]+aDadosNew[6]
	
			If (nOpc == 4 .And. RecNo() <> nReg) .Or. nOpc == 3
				//Verifica se o numero inicial informado ja pertence a algum range...
				If aDadosNew[4] >= SFP->FP_NUMINI .And. aDadosNew[4] <= SFP->FP_NUMFIM 			   
					MsgAlert(STR0008) //"Ja existe um range para o numero inicial informado. Inclusao na realizada"
					lRet := .F.
					Exit
				EndIf
								
				//Verifica se o numero inicial informado ja pertence a algum range...
				If aDadosNew[5] >= SFP->FP_NUMINI .And. aDadosNew[5] <= SFP->FP_NUMFIM 			   
					MsgAlert(STR0009) //"Ja existe um range para o numero final informado. Inclusao na realizada"
					lRet := .F.
					Exit
				EndIf
							
			EndIf
			SFP->(dbSkip())
		End
	EndIf
EndIf


//Executa funcao que valida a alteracao dos ranges das Facturas X CAI
If lRet .And. nOpc == 4
	lRet := VlAltRange(aDadosOri,aDadosNew)
EndIf 

If !lGerarCFD
	//Valida a especie caso o parametro MV_CONTNF seja igual a "I"
	If lRet .And. GetMV("MV_CONTNF",,"I") == "I" .And. Empty(M->FP_ESPECIE)
		MsgAlert(STR0012) //"Es necesario ingresar una especie valida. Inclusion no realizada."
		lRet := .F.
	EndIf
EndIf

A992Lote() 

RestArea(aAreaAtu)

Return(lRet)  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMA992DelOkบ Autor ณ Julio Cesar        บ Fechaณ  02-06-03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Realiza a validacao que verifica se pode ser realizada a   บฑฑ
ฑฑบ          ณ exclusao do registro selecionado.                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MATA992                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function MA992DelOk()

Local lRet     := .T.
Local aAreaAtu := GetArea()
Local aAreaSF2 := {} 
Local aAreaSF1 := {}
Local cModAcSF2:= Posicione("SX2",1,"SF2","X2_MODO")  
Local cModAcSF1:= Posicione("SX2",1,"SF1","X2_MODO") 
Local cFilSF2  := "" 
Local cFilSF1  := ""
Local alEspec  := {}
Local clEspec  := ""
Local clPos	   := ""
Local nI	   := 0	
Local llAux	   := .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRelease 11.5 - Controle de Formularios ณ
//ณPaises:Chile/Colombia  - F1CHI		  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local lCFolLocR5 :=	GetRpoRelease ("R5") .AND. ;
					SuperGetMv("MV_CTRLFOL",,.F.) .AND. ;
					cPaisLoc$"CHI|COL"
Local cEstRes	:= ""										//Codigo da estacao em que a serie esta reservada
Local cSerie	:= ""										//Codigo da serie

If lCFolLocR5
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณRelease 11.5 - Controle de Formularios ณ
	//ณPaises:Chile/Colombia  - F1CHI		  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู        
	cSerie := SFP->FP_SERIE
	//Verificar se a serie do lote de formulario esta reservada para alguma estacao.		
	If ChkResEst (cSerie,@cEstRes)
	    MsgAlert(STR0023 + cSerie + STR0024 + cEstRes + "." + STR0025)//"A s้rie "#" estแ reservada para a estacao "#"Operacao cancelada."
		lRet := .F.
		Return(lRet) 			
	EndIf

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerificar se existem notas de saida gravadas (SF2) com ณ
	//ณa serie do controle de formulario                      ณ
	//ณ                                                       ณ
	//ณ1=FCT (Factura)                                        ณ
	//ณ2=FCX(Factura Exenta)                                  ณ
	//ณ3=BLT (Boleta)                                         ณ
	//ณ4=BLX(Boleta Exenta)                                   ณ
	//ณ6=NDC (Nota De Debito P/Cliente)                       ณ
	//ณ7=NDI (Nota De Debito Interna)                         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
   	If Empty(SFP->FP_ESPECIE) .Or. SFP->FP_ESPECIE$"1|2|3|4|6|7"
		dbSelectArea("SF2") 
		aAreaSF2 := GetArea()
		cFilSF2 := Iif(Empty(cModAcSF2),TAMSX3("F2_FILIAL")[1],SFP->FP_FILUSO)
		dbSetOrder(4)
		If dbSeek(cFilSF2+SFP->FP_SERIE,.F.)
			While !Eof() .And. F2_FILIAL == cFilSF2
				If	F2_FILIAL+F2_SERIE+F2_DOC >= SFP->FP_FILUSO+SFP->FP_SERIE+SFP->FP_NUMINI .And.;
					F2_FILIAL+F2_SERIE+F2_DOC <= SFP->FP_FILUSO+SFP->FP_SERIE+SFP->FP_NUMFIM			 
					If lGerarCFD
						MsgAlert(STR0016)
					Else
						MsgAlert(STR0026 + STR0025)//"Controle de formulแrio ja utilizado na geracao de notas fiscais."#"Operacao cancelada."
					EndIf
					lRet := .F.
					Exit
				EndIf
				dbSkip()
			End
		EndIf
		RestArea(aAreaSF2)
	EndIf		 
	
   	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณRealiza validacao para as facturas ณ
	//ณgravadas no Arquivo SF1	          ณ
	//ณ                                   ณ
	//ณ1=FCT (Factura)                    ณ
	//ณ2=FCX (Factura Exenta)	          ณ
	//ณ8=NCC (Nota De Credito P/Cliente)  ณ
	//ณ9=NCI (Nota De Cr้dito Interna)    ณ
	//ณA=NCX (Nota De Cr้dito Exenta)     ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lRet .And. (Empty(SFP->FP_ESPECIE) .Or. SFP->FP_ESPECIE$"1|2|8|9|A")
		dbSelectArea("SF1") 
   		SF1->(DBGoTop())
		aAreaSF1 := GetArea()
		cFilSF1 := Iif(Empty(cModAcSF1),TAMSX3("F1_FILIAL")[1],SFP->FP_FILUSO)		
		While SF1->(!EOF()) .AND. F1_FILIAL == cFilSF1   											  
			If	F1_FILIAL+F1_SERIE+F1_DOC >= SFP->FP_FILUSO+SFP->FP_SERIE+SFP->FP_NUMINI .And.;
				F1_FILIAL+F1_SERIE+F1_DOC <= SFP->FP_FILUSO+SFP->FP_SERIE+SFP->FP_NUMFIM			 
				If lGerarCFD
					MsgAlert(STR0016)
				Else		
					MsgAlert(STR0026 + STR0025)//"Lote de formulแrio ja utilizado na geracao de notas fiscais."#"Operacao cancelada."
				EndIf
				lRet := .F.
				Exit
			EndIf
			dbSkip()
		End
		RestArea(aAreaSF1)
	EndIf				
	RestArea(aAreaAtu)

Else

	If cPaisLoc <> "VEN"
	      
		//Realiza validacao para as notas gravadas no arquivo SF2...
		If Empty(SFP->FP_ESPECIE) .Or. SFP->FP_ESPECIE$"1|3|5" .OR. cPaisLoc == "DOM"
			dbSelectArea("SF2") 
			aAreaSF2 := GetArea()
			cFilSF2 := Iif(Empty(cModAcSF2),TAMSX3("F2_FILIAL")[1],SFP->FP_FILUSO)
			dbSetOrder(1)
			If dbSeek(cFilSF2+SFP->FP_NUMINI+SFP->FP_SERIE,Iif(cPaisLoc == "DOM",.T.,.F.)) .OR. cPaisLoc == "DOM"
				While !Eof() .And. F2_FILIAL == cFilSF2
					If	F2_FILIAL+F2_SERIE+F2_DOC >= SFP->FP_FILUSO+SFP->FP_SERIE+SFP->FP_NUMINI .And.;
						F2_FILIAL+F2_SERIE+F2_DOC <= SFP->FP_FILUSO+SFP->FP_SERIE+SFP->FP_NUMFIM			 
						If lGerarCFD
							MsgAlert(STR0016)
						Else
							MsgAlert(STR0010) //"Esse CAI ja foi utilizado na geracao de notas fiscais. Exclusao nao realizada."
						Endif
						lRet := .F.
						Exit
					EndIf
					dbSkip()
				End
			EndIf
			RestArea(aAreaSF2)
		EndIf
		
		//Realiza validacao para as facturas gravadas no Arquivo SF1
		If lRet .And. (Empty(SFP->FP_ESPECIE) .Or. SFP->FP_ESPECIE$"1|2|4")
			dbSelectArea("SF1") 
			aAreaSF1 := GetArea()
			cFilSF1 := Iif(Empty(cModAcSF1),TAMSX3("F1_FILIAL")[1],SFP->FP_FILUSO)
			dbSetOrder(1)
			If dbSeek(cFilSF1+SFP->FP_NUMINI+SFP->FP_SERIE,.F.)
				While !Eof() .And. F1_FILIAL == cFilSF1
					If	F1_FILIAL+F1_SERIE+F1_DOC >= SFP->FP_FILUSO+SFP->FP_SERIE+SFP->FP_NUMINI .And.;
						F1_FILIAL+F1_SERIE+F1_DOC <= SFP->FP_FILUSO+SFP->FP_SERIE+SFP->FP_NUMFIM			 
						If lGerarCFD
							MsgAlert(STR0016)
						Else
							MsgAlert(STR0010) //"Esse CAI ja foi utilizado na geracao de notas fiscais. Exclusao nao realizada."
						Endif
						lRet := .F.
						Exit
					EndIf
					dbSkip()
				End
			EndIf
			RestArea(aAreaSF1)
		EndIf
		RestArea(aAreaAtu)
	Else
		clEspec := SuperGetMv("MV_ESPCF")
		alEspec := Separa(clEspec,";")					
		For nI := 1 to Len(alEspec)
			If SFP->FP_ESPECIE == alltrim(str(nI))
				clPos := alEspec[nI]
				llAux := .T.
				Exit
			EndIF
		Next nI     
	 
		//Realiza validacao para as notas gravadas no arquivo SF2...
		If Empty(SFP->FP_ESPECIE) .Or. SFP->FP_ESPECIE$"1|3|4|6"
			dbSelectArea("SF2") 
			SF2->(DBGotop())			
			aAreaSF2 := GetArea()
			cFilSF2 := Iif(Empty(cModAcSF2),TAMSX3("F2_FILIAL")[1],SFP->FP_FILUSO)		
			If llAux
				While SF2->(!EOF()) .AND. F2_FILIAL == cFilSF2   											  
					If clPos == alltrim(SF2->F2_ESPECIE)
						If SF2->F2_DOC >= SFP->FP_NUMINI .AND. SF2->F2_DOC <= SFP->FP_NUMFIM
							If lGerarCFD
								MsgAlert(STR0016)								
							Else
								MsgAlert(STR0010) //"Esse CAI ja foi utilizado na geracao de notas fiscais. Exclusao nao realizada."
							Endif
							lRet := .F.
							Exit
						EndIF
					EndIF 
					SF2->(DBSkip())
				EndDo
			EndIF
		EndIF
				
		//Realiza validacao para as facturas gravadas no Arquivo SF1
		If lRet .And. (Empty(SFP->FP_ESPECIE) .Or. SFP->FP_ESPECIE$"1|2|5|6")
			dbSelectArea("SF1") 
			SF1->(DBGoTop())
			aAreaSF1 := GetArea()
			cFilSF1 := Iif(Empty(cModAcSF1),TAMSX3("F1_FILIAL")[1],SFP->FP_FILUSO)
			If llAux
				While SF1->(!EOF()) .AND. F1_FILIAL == cFilSF1   											  
					If clPos == alltrim(SF1->F1_ESPECIE)
						If SF1->F1_DOC >= SFP->FP_NUMINI .AND. SF1->F1_DOC <= SFP->FP_NUMFIM
							If lGerarCFD
								MsgAlert(STR0016)								
							Else
								MsgAlert(STR0010) //"Esse CAI ja foi utilizado na geracao de notas fiscais. Exclusao nao realizada."
							Endif
							lRet := .F.
							Exit
						EndIF
					EndIF 
					SF1->(DBSkip())
				EndDo
			EndIF
		EndIF	
	EndIF
EndIf
	
Return(lRet) 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVlAltRangeบ Autor ณ Julio Cesar        บ Fechaณ  02-06-03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica se o range de numero das facturas pode ser        บฑฑ
ฑฑบ          ณ alterado.                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MATA992                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function VlAltRange(aDadosOri,aDadosNew)

Local lRet      := .T.
Local aAreaSF2  := {}                                
Local aAreaSF1  := {}
Local cModAcSF2 := Posicione("SX2",1,"SF2","X2_MODO") 
Local cModAcSF1 := Posicione("SX2",1,"SF1","X2_MODO")
Local cFilSF2   := "" 
Local cFilSF1   := "" 

//Realiza validacao para as facturas gravadas no Arquivo SF2
If Empty(aDadosNew[6]) .Or. aDadosNew[6]$"1|3|5" 
	//Realiza validacoes caso o numero inicial tenha sido alterado...
	If aDadosOri[1] < aDadosNew[4]
		cFilSF2 := Iif(Empty(cModAcSF2),TAMSX3("F2_FILIAL")[1],aDadosNew[1])
		dbSelectArea("SF2")
		aAreaSF2 := GetArea()
		dbSetOrder(1)
		//Caso o numero original seja menor que o informado verifica se existe
		//alguma factura impressa para o range e se o campo CAI esta gravado...
		If dbSeek(cFilSF2+aDadosOri[1]+aDadosNew[2],.F.)
			If F2_FILIAL+F2_DOC+F2_SERIE <= aDadosNew[1]+aDadosNew[4]+aDadosNew[6]
				MsgAlert(STR0011) //"O numero inicial nao podera ser alterado, pois o seu range ja foi utilizado."
				lRet := .F.
			EndIf
		EndIf
		RestArea(aAreaSF2)
	EndIf	   

	//Realiza validacoes caso o numero inicial tenha sido alterado...
	If lRet .And. aDadosOri[2] > aDadosNew[5]
		cFilSF2 := Iif(Empty(cModAcSF2),TAMSX3("F2_FILIAL")[1],aDadosNew[1])
		dbSelectArea("SF2")
		aAreaSF2 := GetArea()
		dbSetOrder(1)
		//Caso o numero original seja menor que o informado verifica se existe
		//alguma factura impressa para o range e se o campo CAI esta gravado...
		If dbSeek(cFilSF2+aDadosNew[5]+aDadosNew[2],.F.)
			If F2_FILIAL+F2_DOC+F2_SERIE <= aDadosNew[1]+aDadosOri[2]+aDadosNew[2]
				MsgAlert(STR0011) //"O numero inicial nao podera ser alterado, pois o seu range ja foi utilizado."
				lRet := .F.
			EndIf
		EndIf
		RestArea(aAreaSF2)
	EndIf	   
EndIf

//Realiza validacao para as facturas gravadas no Arquivo SF1
If lRet .And. (Empty(aDadosNew[6]) .Or. aDadosNew[6]$"1|2|4")
	//Realiza validacoes caso o numero inicial tenha sido alterado...
	If aDadosOri[1] < aDadosNew[4]
		cFilSF1 := Iif(Empty(cModAcSF1),TAMSX3("F1_FILIAL")[1],aDadosNew[1])
		dbSelectArea("SF1")
		aAreaSF1 := GetArea()
		dbSetOrder(1)
		//Caso o numero original seja menor que o informado verifica se existe
		//alguma factura impressa para o range e se o campo CAI esta gravado...
		If dbSeek(cFilSF1+aDadosOri[1]+aDadosNew[2],.F.)
			If F1_FILIAL+F1_DOC+F1_SERIE <= aDadosNew[1]+aDadosNew[4]+aDadosNew[2]
				MsgAlert(STR0011) //"O numero inicial nao podera ser alterado, pois o seu range ja foi utilizado."
				lRet := .F.
			EndIf
		EndIf
		RestArea(aAreaSF1)
	EndIf	   

	//Realiza validacoes caso o numero inicial tenha sido alterado...
	If lRet .And. aDadosOri[2] > aDadosNew[5]
		cFilSF1 := Iif(Empty(cModAcSF1),TAMSX3("F1_FILIAL")[1],aDadosNew[1])
		dbSelectArea("SF1")
		aAreaSF1 := GetArea()
		dbSetOrder(1)
		//Caso o numero original seja menor que o informado verifica se existe
		//alguma factura impressa para o range e se o campo CAI esta gravado...
		If dbSeek(cFilSF1+aDadosNew[5]+aDadosNew[2],.F.)
			If F1_FILIAL+F1_DOC+F1_SERIE <= aDadosNew[1]+aDadosOri[2]+aDadosNew[2]
				MsgAlert(STR0011) //"O numero inicial nao podera ser alterado, pois o seu range ja foi utilizado."
				lRet := .F.
			EndIf
		EndIf
		RestArea(aAreaSF1)
	EndIf	   
EndIf

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM992TpFactบ Autor ณ Julio Cesar        บ Fechaณ  02-06-03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Determina se o campo FP_ESPECIE pode ser editado ou nao.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MATA992                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function M992TpFact()

lRet := Iif(GetMV("MV_CONTNF",,"I")=="I",.T.,.F.)

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMenuDef   ณ Autor ณ Marco Bianchi         ณ Data ณ01/09/2006ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Utilizacao de menu Funcional                               ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณArray com opcoes da rotina.                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณParametros do array a Rotina:                               ณฑฑ
ฑฑณ          ณ1. Nome a aparecer no cabecalho                             ณฑฑ
ฑฑณ          ณ2. Nome da Rotina associada                                 ณฑฑ
ฑฑณ          ณ3. Reservado                                                ณฑฑ
ฑฑณ          ณ4. Tipo de Transao a ser efetuada:                        ณฑฑ
ฑฑณ          ณ    1 - Pesquisa e Posiciona em um Banco de Dados           ณฑฑ
ฑฑณ          ณ    2 - Simplesmente Mostra os Campos                       ณฑฑ
ฑฑณ          ณ    3 - Inclui registros no Bancos de Dados                 ณฑฑ
ฑฑณ          ณ    4 - Altera o registro corrente                          ณฑฑ
ฑฑณ          ณ    5 - Remove o registro corrente do Banco de Dados        ณฑฑ
ฑฑณ          ณ5. Nivel de acesso                                          ณฑฑ
ฑฑณ          ณ6. Habilita Menu Funcional                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao efetuada                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function MenuDef()
     
Private aRotina := {	{STR0002,"AxPesqui"	,0,1,0,.F.} ,;	//"Buscar"
                    	{STR0003,"AxVisual"	,0,2,0,NIL} ,;		//"Visualizar"
             			{STR0004,"A992Inclui",0,3,0,NIL} ,;	//"Incluir"
             			{STR0005,"A992Altera",0,4,0,NIL} ,;	//"Modificar"
             			{STR0006,"AxDeleta"	,0,5,0,NIL} }		//"Borrar"

If ExistBlock("M992MNU")
	ExecBlock("M992MNU",.F.,.F.)
EndIf

Return(aRotina)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA992Lote  บ Autor ณ Sergio S. Fuzinaka บ Fechaณ  20.07.07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Validacao do campo Lote                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MATA992                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function A992Lote()

If cPaisLoc == "BOL" .And. LocBol() .And. M->FP_LOTE == "2"
	M->FP_CODCTR := Space(TamSx3("FP_CODCTR")[1])
Endif

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM992VCAI  บ Autor ณ Paulo Augusto      บ Fechaณ  23.12.09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Validacao do codigo de CAI                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MATA992                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function M992VCAI(cTipo) 

Local nTipoDc:=1
Local lRet:=.T.
Default cTipo:="1"
If FindFunction("VldCAIE")
	nTipoDc:=Iif(cTipo="1",1,Iif(cTipo="5",2,3))
	lRet:=VldCAIE(SM0->M0_CGC,Alltrim(M->FP_SERIE),nTipoDc,SUBS(M->FP_NUMINI,1,4),M->FP_CAI,M->FP_DTAVAL )
EndIf

Return(lRet)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณChkResEst บ Autor ณ Vendas CRM		 บ Data ณ  24/03/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica se a serie do formulario esta reservado p/ estacaoบฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MATA992                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function ChkResEst (cSerie,cEstRes)
Local lRet	:= .F. 			//Retorno
Local aArea := GetArea()   	//Area
DEFAULT cSerie:= ""
DEFAULT cEstRes:=""

DbSelectArea("SL6")
DbSetOrder(1)

If DbSeek(xFilial("SL6")+cSerie)
	cEstRes:= SL6->L6_ESTACAO
	lRet:= .T.
EndIf

SL6->(DbCloseArea())
RestArea(aArea) 

Return lRet 
