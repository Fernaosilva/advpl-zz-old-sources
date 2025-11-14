
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTIWAPPLY  บAutor  ณGuilherme C. Leal   บ Data ณ  12/18/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Este programa faz a aplicacao dos Aceleradores baixados.   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template de Implantacao Wizard SIGATIW                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

//Declara comandos e Defines 

#xcommand DEFAULT <uVar1> := <uVal1> ;
      [, <uVarN> := <uValN> ] => ;
    <uVar1> := If( <uVar1> == nil, <uVal1>, <uVar1> ) ;;
   [ <uVarN> := If( <uVarN> == nil, <uValN>, <uVarN> ); ]

#define CRLF Chr(13)+Chr(10)
#Define DIRCOPY '\TIW\' + Space(197)

STATIC __ErrorInfo := ''


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o	 ณ P_TIWCFG ณ Autor ณ Guilherme C. Leal     ณ Data ณ 20021022 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Monta ambiente e executa a TIWApply.                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso		 ณ SIGATIW                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function P_TIWCFG(cPath,cFiles)
Local bFinal := {|| PutTplMessage(-1,"") }

// Bloco de codigo a ser executado em caso de erro.
ErrorBlock( {|e| TIWError(e) } )
 
BEGIN SEQUENCE

// Montagem do Ambiente
MsApp():New('SIGATIW') 
oApp:CreateEnv() 
oApp:bMainInit:= {|| TIWApply(cPath,cFiles,@bFinal),Eval(bFinal),Ms_Quit()}
__lInternet := .F.
lMsFinalAuto := .F.
oApp:lMenu:= .F. 
oApp:lShortCut:= .F. 
oApp:lMessageBar:= .F. 
oApp:cModDesc:= 'SIGATIW' 
oApp:RunApp()

RECOVER 

// Em caso de erro, faz o procedimento a seguir
Qout("Error ["+__ErrorInfo+"]")
PutTPLMessage(-1,"Ocorreu um erro durante a aplica็ใo do TIW")
Final("Ocorreu um erro durante a aplica็ใo do TIW") 
 
END SEQUENCE
 
Return 
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTIWError  บAutor  ณGuilherme C. Leal   บ Data ณ  12/18/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina responsavel pelo tratamento do erro ocorrido.       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template de Implantacao Wizard SIGATIW                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
 
Function TIWError(e)
Local nS
 
__ErrorInfo := e:description  + CRLF 
For nS := 2 to 20
 If !empty(procname(nS))
  __ErrorInfo += 'Called from '+padr(procname(nS),60)+' '+str(procline(nS),6) + CRLF 
 Endif
Next
Break  // Volta para o RECOVER ou End Sequence
 
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTIWAbort  บAutor  ณGuilherme C. Leal   บ Data ณ  12/18/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Manda mensagem de erro para o Server e vai para o RECOVER  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template de Implantacao Wizard SIGATIW                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TIWAbort(cMessage)
__ErrorInfo := cMessage  + CRLF
Break
Return 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTIWApply  บAutor  ณGuilherme C. Leal   บ Data ณ  12/18/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta Wizard para a configuracao e aplicacao dos Acelera-  บฑฑ
ฑฑบ          ณ dores                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template de Implantacao Wizard SIGATIW                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function TIWApply(cPath,cFiles,bFinal)
Local lRet    := .F.				// Retorno da Funcao
Local oWnd							// Objeto Dialog
Local oWizard						// Objeto Wizard

Local cText
Local oPanel
Local nI      := 0

Local cWhile  := ""
Local cSeek   := ""
Local aCpoFil := {}
Local aCabFil := {}
Local aTamFil := {}
Local aLinFil := {}
Local oLbxFil := NIL
Local cTmpEmp := ""
Local cTmpFil := ""

Local oSayTIW := NIL
Local oBtnTIW := NIL
Local oGetTiw := NIL
Local aRetPrj := LoadPrj(cPath,cFiles)  // Faz a carga do projeto de acordo com o arquivo .TIW
Local aPrj    := aRetPrj[1]
Local cCgc    := aRetPrj[2]
Local oTreeTIW:= NIL
Local bCancel := {|| .T. }
Local bFinish := {|| .T. }

Local aEnchTIW := {}

Private lRefresh:= .T.
Private cGetTiw := DIRCOPY
Private oOk     := LoadBitMap(GetResources(), "LBOK")        	// Bitmap utilizado no Lisbox  (Marcado)
Private oNo     := LoadBitMap(GetResources(), "LBNO")			// Bitmap utilizado no Lisbox  (Desmarcado)
Private oNever  := LoadBitMap(GetResources(), "DISABLE")		// Bitmap utilizado no Lisbox  (Desabilitado)
Private aPerg   := Array(5)
Private aCoord  := {}
Private aFileAtu:= {}

// Verifica se o projeto foi carregado, caso nao, aborta aplicacao
If Empty(aPrj)
	TIWAbort('Arquivo TIW invแlido ou danificado!')
	Return
EndIf

// Abre SIGAMAT.EMP como TMP para consegiur montar o ambiente inicial 
dbUseArea( .T., , cArqEmp, "TMP", .F. , .F. )

DbGotop()

cTmpEmp := TMP->M0_CODIGO
cTmpFil := TMP->M0_CODFIL
TMP->(DbCloseArea())

// Configura ambiente para a empresa encontrada no sigamat
MsgRun("Configurando ambiente...","Aguarde...",{|| RpcSetEnv(cTmpEmp,cTmpFil) })

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValida o CGC para saber se a empresa em que o TIW         ณ
//ณesta sendo aplicada eh a mesma para a qual ele foi baixadoณ
//ณcaso nao seja, aborta a aplicacao.                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !TIWVldCGC(cCgc)
	MsgStop('O TIW que esta sendo aplicado nใo ้ vแlido para essa empresa!')
	TIWAbort('O TIW que esta sendo aplicado nao e valido para essa empresa!')
EndIF

cText  := 	'Este programa irแ auxiliแ-lo durante o processo de aplica็ใo do TIW.' + Chr(13) + Chr(10) + ;
			'Pressione o Botใo "Avan็ar" para o proximo passo.'

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria objeto Wizard ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oWizard = APWizard():New( "TIW - Acelerador de Implanta็ใo", "Introdu็ใo", "TIW - Acelerador de Implanta็ใo", cText, {|| .T. }, {|| .T.}, .T., , , .F. )
				 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAltera Blocos de codigo padrao do Wizard para permitir a  ณ
//ณintegracao com o IDE.                                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

bCancel := oWizard:oCancel:bAction
oWizard:oCancel:bAction := {|| EVal(bCancel),bFinal := {|| PutTPLMessage(-1,'Cancelado pelo operador')} }

bFinish := oWizard:oFinish:bAction
oWizard:oFinish:bAction := {|| EVal(bFinish),bFinal := {|| PutTPLMessage(1,'Configura็ใo completada com sucesso, processando arquivos...')} }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPainel de Filiais    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

oWizard:NewPanel( "Empresas/Filiais", "Selecione as Empresas/Filiais para aplica็ใo do TIW.", {|| .T.}, {|| !Empty(cGetTIW) .AND. ( AScan(aLinFil,{|x,y| x[1] = 1 } ) > 0 ) }, {|| .T.}, .T., )
oPanel := oWizard:GetPanel(2)

cSeek  := "''"
cWhile := "!EOF()"

AAdd(aCpoFil,{'Codigo '     ,'M0_CODIGO','@!',02,,,,'C',,,'M0_CODIGO',})
AAdd(aCpoFil,{'Empresa '    ,'M0_NOME'  ,'@!',20,,,,'C',,,'M0_NOME'  ,})
AAdd(aCpoFil,{'Cod. Filial ','M0_CODFIL','@!',02,,,,'C',,,'M0_CODFIL',})
AAdd(aCpoFil,{'Filial '     ,'M0_FILIAL','@!',25,,,,'C',,,'M0_FILIAL',})

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca todas as Empresas/Filiais do SM0.   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aRet    := LocxGrid("SM0",cWhile,,.T.,".F.",cSeek,1,,,aCpoFil)

aCpoFil := AClone(aRet[2])
aCabFil := AClone(aRet[3])
aTamFil := AClone(aRet[4])
aLinFil := AClone(aRet[5])

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta ListBox para selecao das empresas   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If ValType(aLinFil) == "A" .And. Len(aLinFil) > 0
	oSayTIW := TSay():New( 005, 004, {|| 'Salvar Aquivos em ' } ,oPanel,,, .F., .F., .F., .T.,,,,, .F., .F., .F., .F., .F. )
	oGetTIW := TGet():New( 004, 050,,oPanel,205 ,,'@!', {|| .T. } ,,,,.F.,, .T.,, .F., , .F., .F.,{|| .T. },,.F.,,Padr(cGetTIW,255),,,,.T.)
	oGetTIW:bSetGet := { | u | If( PCount() == 0, cGetTIW,cGetTIW:= u ) }
	oGetTIW:lReadOnly := .T.

	oBtnTIW := SBUTTON():Create(oPanel)
	oBtnTIW:nLeft   := oGetTIW:nLeft + oGetTIW:nWidth + 05
	oBtnTIW:nTop    := 005
	oBtnTIW:nWidth  := 52
	oBtnTIW:nHeight := 22
	oBtnTIW:nType   := 13
	oBtnTIW:bAction := {||  TIWGetFile(@cGetTIW,@oGetTIW) }

	oLbxFil	:= TwBrowse():New(020,000,000,000,,aCabFil,aTamFil,oPanel,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
	oLbxFil:nHeight  := oPanel:nHeight - oLbxFil:nTop
	oLbxFil:nWidth   := oPanel:nWidth
	oLbxFil:lColDrag := .T.
	oLbxFil:nFreeze  := 1
	oLbxFil:SetArray(aLinFil)
	oLbxFil:bLine:= { || {If(aLinFil[oLbxFil:nAt,1]>0,oOk,If(aLinFil[oLbxFil:nAt,1]<0,oNo,oNever)),;
							aLinFil[oLbxFil:nAt,2],;
							aLinFil[oLbxFil:nAt,3],;
							aLinFil[oLbxFil:nAt,4],;
							aLinFil[oLbxFil:nAt,5] } }

	oLbxFil:bLDblClick :={|| TIWChgMark(oLbxFil,aLinFil,{|| .T. },.T.) }
	
EndIf

oWizard:NewPanel( "Arquivos ", "Selecione os arquivos que serใo Compilados/Aplicados/Copiados", {|| .T.}, {|| .T. }, {|| Processa( {|| lRet := TIWFinaliza(aPrj,aLinFil) }, "Gravando Arquivos..."),lRet }, .T., )
oPanel := oWizard:GetPanel(3)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta objeto TREE e carrega com os Aceleradores baixados ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

oTreeTIW:= DbTree():New(000,000,000,000, oPanel,,,.T.,)
oTreeTIW:nLeft     := 002
oTreeTIW:nHeight   := oPanel:nHeight - 2
oTreeTIW:nWidth    := oPanel:nWidth/2 - 30
oTreeTIW:bChange   := {|x| BuildDados(@aPrj,@aEnchTIW,@oPanel,x:GetCargo()) }

CarregaTree(@oTreeTIW,aPrj)

oWizard:Activate( .T.,,, )

Return                                                                                    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTIWGetFileบAutor  ณGuilherme C. Leal   บ Data ณ  12/18/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao para selecionar o Arquivo TIW a ser aplicado        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template de Implantacao Wizard SIGATIW                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function TIWGetFile(cGetTIW,oGetTIW)
Local lRet := .T.
Local cFileDest := cGetFile("Arquivos TIW |*.TIW|",'Selecione o Arquivo TIW a ser aplicado',0,'C:\',.T.,GETF_LOCALFLOPPY+GETF_LOCALHARD+GETF_RETDIRECTORY)

If !Empty(cFileDest)
	cGetTIW := Padr(AllTrim(cFileDest),255)
	oGetTIW:Refresh()
	lRet    := .T.
Else
	lRet := .F.
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCarregaTreeบAutor  ณGuilherme C. Leal   บ Data ณ  12/18/02   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao para a carga do Tree.                                บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template de Implantacao Wizard SIGATIW                      บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CarregaTree(oTree,aPrj)
Local nI      := 0
Local nX      := 0
Local nZ      := 0
Local cDescri := ""
Local cCargo  := ""

Local aFolder := {}
Local aFiles  := {}

oTree:Reset() // Limpa o Tree

// Adiciona o Item Raiz
oTree:AddTree("TIW"+Space(60),.T.,,,,,"TIW"+Space(27))

// Faz a varredura do Projeto para carregar o Tree
For nI := 1 To Len(aPrj)
	cDescri := aPrj[nI][1]
	cCargo  := aPrj[nI][3]
	oTree:AddTree(cDescri,.T.,,,,,cCargo)
	
	// Para cada pasta dentro do projeto cria mais um nivel
	aFolder := AClone(aPrj[nI][2])
	For nX:= 1 To Len(aFolder)
		cDescri := aFolder[nX][1]
		cCargo  := aFolder[nX][3]
		oTree:AddTree(cDescri,.T.,,,,,cCargo)
		
		// Para cada arquivo dentro das pastas, cria mais um nivel
		aFiles := AClone(aFolder[nX][2])
		For nZ:= 1 To Len(aFiles)
			cDescri := aFiles[nZ][1]
			cCargo  := aFiles[nZ][3]
			oTree:AddTreeItem(cDescri,,,cCargo)
		Next nZ
		oTree:EndTree()
		
	Next nX
	oTree:EndTree()

Next nI

oTree:EndTree()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLoadPrj    บAutor  ณGuilherme C. Leal   บ Data ณ  12/18/02   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao para a carga do projeto no array                     บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template de Implantacao Wizard SIGATIW                      บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LoadPrj(cPath,cFiles)
Local cFile     := cPath+'TIWPRJ.TXT'
Local aPrj      := {}
Local aFolder   := {}
Local aSource   := {}
Local aBinary   := {}
Local cLine     := ""
Local nPosKey   := 0
Local cClasse   := ""
Local cConteudo := ""
Local cTipo     := ""
Local cChave    := ""
Local aOpcoes   := {}
Local cCgc      := NIL

If !MsFile(cFile)
	Return{,}
EndIf

FT_FUSE(cFile) //abre arquivo
FT_FGOTOP()    //inicio do arquivo

While !FT_FEOF()  // Le arquivo por linhas e carrega no Array de acordo com as suas caracteristicas
	cLine     := FT_FREADLN()
	nPosKey   := At("=",cLine)
	cClasse   := Substr(cLine,1,nPosKey-1)
	cConteudo := Substr(cLine,nPosKey+1)
	// CGC da empresa que foi baixada
	If cClasse == "KEY"
		cCgc := AllTrim(cConteudo)
	EndIf
	
	// Projetos
	If cClasse == "PROJECT"
		cChave    := "TIW" + StrZero(Len(aPrj)+1,3)
		AAdd(aPrj,{cConteudo,{},cChave})
	EndIf
	
	// Pastas do Projeto
	If cClasse == "FOLDER"
		cChave    := aPrj[Len(aPrj)][3] + StrZero(Len(aPrj[Len(aPrj)][2])+1,3)
		AAdd(aPrj[Len(aPrj)][2],{cConteudo,{},cChave})
	EndIf
	// Arquivos de cada pasta
	If cClasse == "FILE"
		cChave    := aPrj[Len(aPrj)][2][Len(aPrj[Len(aPrj)][2])][3] + StrZero(Len(aPrj[Len(aPrj)][2][Len(aPrj[Len(aPrj)][2])][2])+1,3)
		nPosKey   := At("|",cConteudo)
		cTipo     := Substr(cConteudo,nPosKey+1,2)
		cConteudo := Left(cConteudo,nPosKey-1)

		If Substr(cConteudo,RAt(".",cConteudo),3) == ".CH"
			cTipo := "01"
		EndIf

		Do Case

		//ฺฤฤaOpcoesฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Posicoes:                                            ณ
		//ณ [1]- Indica se o arquivo sera compilado  (Sim/Nao)   ณ
		//ณ [2]- Se o Arquivo sera Aplicado na base  (Sim/Nao)   ณ
		//ณ [3]- Metodo de Aplicacao (Adicionar/Sobrescrever)    ณ
		//ณ [4]- Se o arquivo sera copiado (Sim/Nao)             ณ
		//ณ [5]- Endereco aonde o Arquivo serแ copiado.          ณ
		//ณ                                                      ณ
		//ณ Sendo que cada posicao possui outras duas:           ณ
		//ณ    [1]- Valor da Opcao 0-Hide, 1-Enabled, 2-Disabled ณ
		//ณ    [2]- Valor Inicial do Parametro                   ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

			Case cTipo == "01"
				aOpcoes := { {2,"1"}, {0,"1"}, {0,"2"}   , {0,"1"}, {0,DIRCOPY} } 
			Case cTipo == "02"
				aOpcoes := { {2,"1"}, {0,"1"}, {0,"2"}   , {1,"1"}, {1,DIRCOPY} } 
			Case cTipo == "03"
				aOpcoes := { {0,"1"}, {2,"1"}, {1,"1"}   , {0,"1"}, {0,DIRCOPY} } 
			Case cTipo == "04"
				aOpcoes := { {0,"1"}, {0,"1"}, {0,"2"}   , {1,"1"}, {1,DIRCOPY} } 
			Case cTipo == "05"
				aOpcoes := { {0,"1"}, {2,"1"}, {1,"2"}   , {1,"1"}, {1,DIRCOPY} } 
		EndCase
		
		AAdd(aPrj[Len(aPrj)][2][Len(aPrj[Len(aPrj)][2])][2],{ cConteudo, aOpcoes, cChave, cTipo, cPath })
	EndIf
	
	FT_FSKIP()
End

FT_FUSE() //fecha arquivo

Return {aPrj,cCgc}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBuildDadosบAutor  ณGuilherme C. Leal   บ Data ณ  12/18/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta painel de Dados, de acordo com a opcao selecionada   บฑฑ
ฑฑบ          ณ no Tree                                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template de Implantacao Wizard SIGATIW                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function BuildDados(aPrj,aEnchTIW,oPanel,cCargo)
Local aCpos     := {}
Local aCposEnch := {}
Local aFile     := {}
Local oEnchTIW  := NIL
Local nPosEnch  := 0
Local nPosProj  := 0
Local nPosFldr  := 0
Local nPosFile  := 0

cCargo := AllTrim(cCargo)

// Se for Folder ou Projeto, nเo exibe informacoes.
If Len(cCargo) < 12
	AEval(aEnchTIW,{|x,y| x[2]:Hide() })
	Return
EndIf

// Pega dados do Arquivo para montar Enchoice.
nPosProj  := Val(Substr(cCargo,04,3))
nPosFldr  := Val(Substr(cCargo,07,3))
nPosFile  := Val(Substr(cCargo,10,3))

aFile := aPrj[nPosProj][2][nPosFldr][2][nPosFile]
SaveData(@aPrj,aPerg)

aFileAtu := {nPosProj,nPosFldr,nPosFile}

cTipo := aFile[4]

// Monta Campos da Enchoice
nPosEnch := AScan(aEnchTIW,{|x,y| x[1] == cTipo })
If nPosEnch = 0
	If aFile[2][1][1] != 0
		AAdd(aCpos  ,{'Compilar   ? ', 'aPerg[1]' ,'C',001,0,'@!   ', {|| },.T.,0,'"1"'    ,'',{|| .T. },( aFile[2][1][1]=2 ),.F.,'1=Sim;2=Nao',,.F.,})
	EndIf
	If aFile[2][2][1] != 0
		AAdd(aCpos  ,{'Aplicar    ? ', 'aPerg[2]' ,'C',001,0,'@!   ', {|| },.T.,0,'"1"'    ,'',{|| .T. },( aFile[2][2][1]=2 ),.F.,'1=Sim;2=Nao',,.F.,})
	EndIf
	If aFile[2][3][1] != 0
		AAdd(aCpos  ,{'M้todo     ? ', 'aPerg[3]' ,'C',001,0,'@!   ', {|| },.T.,0,'"2"'    ,'',{|| .T. },( aFile[2][3][1]=2 ),.F.,'1=Sobrescrever;2=Adicionar',,.F.,})
	EndIf
	If aFile[2][4][1] != 0
		AAdd(aCpos  ,{'Salvar     ? ', 'aPerg[4]' ,'C',001,0,'@!   ', {|| },.T.,0,'"1"'    ,'',{|| .T. },( aFile[2][3][1]=2 ),.F.,'1=Sim;2=Nao',,.F.,})
	EndIf
	If aFile[2][5][1] != 0
		AAdd(aCpos  ,{'Endereco     ', 'aPerg[5]' ,'C',255,0,'@S50!', {|| },.T.,0,'cGetTiw','',{|| .T. },( aFile[2][4][1]=2 ),.F.,''           ,,.F.,})
	EndIf
	// Monta a Ecnhoice
	oEnchTIW:= MSMGet():New(,,4,,,,,{0,(oPanel:nWidth / 4)-14,(oPanel:nHeight/2)-1,(oPanel:nWidth / 2)-1},,,,,,oPanel,,,.T.,,,.T.,AClone(aCpos),,)
	AAdd(aEnchTIW,{ cTipo, oEnchTIW })
	nPosEnch := Len(aEnchTIW)
EndIf
      
aPerg[1] := If(!aFile[2][1][2]==NIL,aFile[2][1][2],"1")
aPerg[2] := If(!aFile[2][2][2]==NIL,aFile[2][2][2],"1")
aPerg[3] := If(!aFile[2][3][2]==NIL,aFile[2][3][2],"2")
aPerg[4] := If(!aFile[2][4][2]==NIL,aFile[2][4][2],"1")
aPerg[5] := If(!aFile[2][5][2]==NIL,aFile[2][5][2],cGetTIW)

AEval(aEnchTIW,{|x,y| If(y==nPosEnch,x[2]:Show(),x[2]:Hide())})
aEnchTIW[nPosEnch][2]:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSaveData  บAutor  ณGuilherme C. Leal   บ Data ณ  12/18/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna Informacoes digitadas na tela para o Array aPrj    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template de Implantacao Wizard SIGATIW                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function SaveData(aPrj,aPerg)
Local aFile := {}
If Empty(aFileAtu)
	Return
EndIf

aFile := aPrj[aFileAtu[1]][2][aFileAtu[2]][2][aFileAtu[3]]

aFile[2][1][2] := aPerg[1]
aFile[2][2][2] := aPerg[2]
aFile[2][3][2] := aPerg[3]
aFile[2][4][2] := aPerg[4]
aFile[2][5][2] := aPerg[5]

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFinaliza  บAutor  ณGuilherme C. Leal   บ Data ณ  12/18/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Aplica arquivos, conforme configuracao efetuada.           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template de Implantacao Wizard SIGATIW                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TIWFinaliza(aPrj,aLinFil)
Local nI      := 0
Local nJ      := 0
Local nK      := 0
Local nL      := 0
Local cDir    := ""
Local cPathTmp:= ""
Local aEmp    := {}
Local aFiles  := {}
Local aFolder := {}

Local aAplicar:= {}

// Monta array aEmp no Fomato {{Emp1+Fil1},{Emp2+Fil2},{EmpN+FilN}}
AEval(aLinFil,{|x,y| If( x[1]==1, AAdd( aEmp,x[2]+x[4] ), ) } )

ProcRegua(Len(aPrj))
IncProc()
// Varre Array de Configuracao e faz os procedimentos necessarios
For nI := 1 To Len(aPrj)
	aFolder := AClone(aPrj[nI][2])
	For nJ:= 1 To Len(aFolder)
		aFiles := AClone(aFolder[nJ][2])
		For nK:= 1 To Len(aFiles)
			cPathTmp := aFiles[nK][5]
			If aFiles[nK][2][1][1] != 0 // Compilar
			EndIf
			If aFiles[nK][2][2][1] != 0 // Aplicar
				If aFiles[nK][2][2][2] == "1" // Metodo
					AAdd(aAplicar,{aFiles[nK][4], AllTrim(aFiles[nK][1]), aFiles[nK][2][3][2] })
				EndIf
			EndIf
			If aFiles[nK][2][4][1] != 0 // Copiar
				cDir := cGetTIW
				If !Empty(aFiles[nK][2][5][2])
					cDir := aFiles[nK][2][5][2] // Endereco para copia
				EndIf
				cDir := AllTrim(cDir)
				cDir += IIf(Right(cDir,1)=="\","","\")
				MakeDir(cDir) // se o Diretorio informado nเo existir, cria
				If !__CopyFile(AllTrim(cPathTmp)+"\"+AllTrim(aFiles[nK][1]),cDir+AllTrim(aFiles[nK][1]))
					MsgStop("Nใo foi possํvel copiar um ou mais arquivos, verifique os parโmetros informados.")
					Return .F.
				EndIf
			EndIf
		Next nK
	Next nJ
IncProc()
Next nI

// Grava arquivo INI para ser lido pela APLIB140, programa que faz a aplicacao dos SX's
TIWGrvINIFile(cPathTmp,aEmp,aAplicar)
IncProc()
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGrvINIFileบAutor  ณGuilherme C. Leal   บ Data ณ  12/18/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava arquivo INI para ser lido pela APLIB140.             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template de Implantacao Wizard SIGATIW                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TIWGrvINIFile(cPath,aEmp,aAplicar)
Local nI := 0
Local cFile   := '\TEMP\TIWFILES.INI'
Local nHdl    := fCreate( cFile )
Local aLinhas := {}
Local aSXS    := {}
Local aDados  := {}
Local cSecao  := ""
Local nArq    := 0
Local cRoot   := GetSrvProfString("RootPath","")  // Busca Rootpath no Ap7Srv.ini

If Empty(aEmp) .Or. Empty(aAplicar)
	Return
EndIf

nPosRoot := At(AllTrim(cRoot),AllTrim(cPath))
If nPosRoot > 0
	cPath := Substr(cPath,Len(AllTrim(cRoot))+1)
EndIf

// Separa SX's dos dados
AEval(aAplicar,{|x,y| If(x[1]=='03',AAdd(aSXS,x[2]),AAdd(aDados,{x[2],x[3]}))  })
ASort(aSXS,,,{|x,y| x < y })
ASort(aDados,,,{|x,y| x[1] < y[1] })

// Empresas a serem aplicadas
AAdd(aLinhas, "[EMPRESAS]" )
For nI := 1 To Len(aEmp)
	AAdd(aLinhas,"EMP"+AllTrim(Str(nI))+"="+aEmp[nI]  )
Next nI
AAdd(aLinhas, "" )

// SX's
For nI := 1 to Len(aSXS)
	If cSecao != Left(aSXS[nI],3)
		cSecao := Left(aSXS[nI],3)
		AAdd(aLinhas,"[" + cSecao + "]")
		nArq := 1
	EndIf
	AAdd(aLinhas,"FILE"+AllTrim(Str(nArq))+"="+ cPath+aSxs[nI])
	nArq++
Next nI

// Cabecalho dos Arquivos de Dados
cSecao := ""
AAdd(aLinhas,"")
AAdd(aLinhas,"[DADOS]")
For nI := 1 to Len(aDados)
	If cSecao != Left(aDados[nI][1],3)
		cSecao := Left(aDados[nI][1],3)
		AAdd(aLinhas,"TABLE"+AllTrim(STR(nI))+"="+cSecao)
	EndIf
Next nI

// Arquivos de Dados
cSecao := ""
AAdd(aLinhas,"")
For nI := 1 to Len(aDados)
	If cSecao != Left(aDados[nI][1],3)
		cSecao := Left(aDados[nI][1],3)
		AAdd(aLinhas,"[" + cSecao + "]")
		nArq := 1
	EndIf
	AAdd(aLinhas,"OVERWRITE"+AllTrim(Str(nArq))+"="+ IIf(aDados[nI][2]=="1","1","0") )
	AAdd(aLinhas,"FILE"+AllTrim(Str(nArq))+"="+ cPath+aDados[nI][1])
	nArq++
Next nI

AEval(aLinhas,{|x,y| fWrite(nHdl,x+CRLF,Len(x)+2) })
fWrite(nHdl,CRLF,2)
fClose(nHdl)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTIWChgMarkบAutor  ณGuilherme C. Leal   บ Data ณ  12/18/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Inverte a Marca do ListBox.                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template de Implantacao Wizard SIGATIW                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TIWChgMark(oLbx,aLin,bGrav,lMult)
DEFAULT lMult := .T.

If !lMult
	AEval(aLin, {|x,y| x[1] := -1} )
	AEval(oLbx:aArray, {|x,y| x[1] := -1} )
	oLbx:Refresh()
EndIf
If Eval(bGrav)
	aLin[oLbx:nAt,1] := aLin[oLbx:nAT,1] * -1
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTIWVldCGC บAutor  ณGuilherme C. Leal   บ Data ณ  12/18/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida o CGC do Cliente.                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template de Implantacao Wizard SIGATIW                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TIWVldCGC(cCgc)
Local lRet := .F.
Local nRegSM0 := SM0->(Recno())
If Empty(cCgc)
	Return .F.
EndIf

// Se gerado internamente, o CGC vem como "999999999" testes
If AllTrim(cCgc) == "999999999"
	Return .T.
EndIf

// Busca no Sigamat a empresa indicada, se encontrar, valida OK
SM0->(DbGotop())
While !SM0->(EOF())
	If AllTrim(SM0->M0_CGC) == AllTrim(cCGC)
		alert('cgcvalido ' + AllTrim(SM0->M0_CGC) + "/" + AllTrim(cCGC) )
		lRet := .T.
		Exit
	EndIf
	SM0->(DbSkip())
EndDo
SM0->(DbGoto(nRegSM0))
Return lRet