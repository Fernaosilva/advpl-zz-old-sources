#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "FILEIO.CH" 
#INCLUDE "UPDEST59.CH"
#DEFINE PULALINHA CHR(13)+CHR(10)

//-------------------------------------------------------------------
/*/{Protheus.doc} UPDEST59
Atualização dos campos _ITEMGRD e _OP

@author Ricardo Prandi
@since 04/04/2017	
@version P11
/*/
//-------------------------------------------------------------------

User Function UPDEST59()

Local lGravouLog := .F.
Local oOk        := LoadBitmap( GetResources(), "LBOK" )
Local oNOk       := LoadBitmap( GetResources(), "LBNO" )
Local oList

Private __cInterNet	:= Nil
Private aArqUpd  		:= {}                                                       
Private aEmpr    		:= {}

Private cTitulo    	:= STR0001 
Private cAcao      	:= STR0002 
Private cArqEmp    	:= 'SIGAMAT.EMP'
Private cApresenta 	:= ''
Private cItemAju   	:= STR0003 
Private cTerAceite 	:= ''
Private cLogUpdate 	:= ''
Private cEscEmp    	:= STR0004 
Private cEmpAtu    	:= ''
Private lConcordo  	:= .F.
Private nTela      	:= 0
Private nAtuTotal  	:= 0
Private nAtuParci  	:= 0

Private oTitulo
Private oAcao
Private oEmpAtu
Private oSelEmp
Private oMemo1
Private oMemo2
Private oMemo3
Private oMemo4
Private oDlgUpd
Private oPanel1
Private oPanel2
Private oPanel3
Private oPanel4
Private oPanel5
Private oMtTotal
Private oMtParci
Private oItemAju
Private oAtuTotal
Private oAtuParc1
Private oAtuParc2
Private oAtuParc3
Private oApresenta
Private oTerAceite
Private oChkAceite
Private oBtnAvanca
Private oBtnCancelar

cApresenta := STR0005+PULALINHA 

cTerAceite := STR0006+PULALINHA 
cTerAceite += PULALINHA
cTerAceite += STR0007+PULALINHA 
cTerAceite += PULALINHA
cTerAceite += STR0008+PULALINHA
cTerAceite += PULALINHA
cTerAceite += STR0009+PULALINHA 

SET DELETED ON                                    

//Abre o arquivo de Empresas de forma compartilhada
If !OpenSM0(.T.)
	Final(STR0010)//"SIGAMAT.EMP com problemas!" 
EndIf

SM0->(DbGotop())                             
Do While ! SM0->(Eof())
	If !Empty(SM0->M0_CODIGO) .And. aScan(aEmpr, {|x| x[2] == SM0->M0_CODIGO}) == 0
		aAdd(aEmpr, {.F.,SM0->M0_CODIGO,SM0->M0_NOME})
	EndIf
	SM0->(DbSkip())
EndDo

DEFINE DIALOG oDlgUpd TITLE STR0011 FROM 0, 0 TO 22, 75 SIZE 550, 350 PIXEL
@ 000,000 BITMAP oBmp RESNAME 'Login' OF oDlgUpd SIZE 095, oDlgUpd:nBottom NOBORDER WHEN .F. PIXEL
@ 005,070 SAY oTitulo         VAR cTitulo OF oDlgUpd PIXEL FONT (TFont():New('Arial',0,-13,.T.,.T.))
@ 015,070 SAY oAcao           VAR cAcao   OF oDlgUpd PIXEL
@ 155,140 BUTTON oBtnCancelar PROMPT STR0012 SIZE 60,14 ACTION If(oBtnCancelar:cCaption == STR0012,oDlgUpd:End(),GravaLog(.T.,cLogUpdate,@lGravouLog)) OF oDlgUpd PIXEL
@ 155,210 BUTTON oBtnAvanca   PROMPT STR0013 SIZE 60,14 ACTION If(oBtnAvanca:cCaption   == STR0014,(GravaLog(.F.,cLogUpdate,lGravouLog),oDlgUpd:End()),SelePanel(@nTela)) OF oDlgUpd PIXEL
oDlgUpd:nStyle := nOR( DS_MODALFRAME, WS_POPUP, WS_CAPTION, WS_VISIBLE )

oPanel1 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oApresenta VAR STR0015 OF oPanel1 FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL
@ 015,005 GET oMemo1     VAR cApresenta  OF oPanel1 MEMO PIXEL SIZE 180,100 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo1:lReadOnly := .T.

oPanel2 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oTerAceite VAR STR0016    OF oPanel2                        FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL
@ 015,005 GET oMemo2     VAR cTerAceite OF oPanel2 MEMO PIXEL SIZE 180,90 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
@ 109,125 CheckBox oChkAceite VAR lConcordo PROMPT STR0017 SIZE 80,10 Of oPanel2 PIXEL
oMemo2:lReadOnly   := .T.
oChkAceite:bChange := {|| Concordo(lConcordo)}

oPanel3 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )

oList := TWBrowse():New( 10, 07, 150, 65,,{ "", STR0018, STR0019 },,oPanel3,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
oList:SetArray(aEmpr)
oList:bLine      := { || { If( aEmpr[oList:nAT,1], oOk, oNOK ), aEmpr[oList:nAt,2], aEmpr[oList:nAT,3] } }
oList:bLDblClick := { || aEmpr[oList:nAt,1] := !aEmpr[oList:nAt,1] } 
@ 095,005 GET oMemo3 VAR cEscEmp OF oPanel3 MEMO PIXEL SIZE 180,20 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo3:lReadOnly := .T.
                              
oPanel4 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 010,000 SAY oSay       VAR STR0020                            OF oPanel4        PIXEL FONT (TFont():New('Arial',0,-11,.T.,.T.)) 
@ 050,000 SAY oItemAju   VAR cItemAju                           OF oPanel4        PIXEL FONT (TFont():New('Arial',0,-11,.T.,.T.))
@ 037,000 SAY oAtuTotal  VAR Space(40)                          OF oPanel4        PIXEL
@ 077,000 SAY oAtuParc1  VAR Space(40)                          OF oPanel4        PIXEL
@ 087,000 SAY oAtuParc2  VAR Space(40)                          OF oPanel4        PIXEL
@ 097,000 SAY oAtuParc3  VAR Space(40)                          OF oPanel4        PIXEL
@ 020,000 METER oMtTotal VAR nAtuTotal TOTAL 1000  SIZE 190, 15 OF oPanel4 UPDATE PIXEL
@ 060,000 METER oMtParci VAR nAtuParci TOTAL 1000  SIZE 190, 15 OF oPanel4 UPDATE PIXEL

oPanel5 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oLogUpdate VAR STR0021    OF oPanel5                        FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL
@ 015,005 GET oMemo4     VAR cLogUpdate OF oPanel5 MEMO PIXEL SIZE 180,90 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo4:lReadOnly := .T.

ACTIVATE DIALOG oDlgUpd CENTER ON INIT SelePanel(@nTela)

Return Nil

/*------------------------------------------------------------------------//
//Programa:		OpenSM0 
//Autor:		Ricardo Prandi         
//Data:			04/04/2017	
//Descricao:	Efetua a abertura do SM0 exclusivo 
//Parametros:	lCompart - Indica se é compartilhado
//------------------------------------------------------------------------*/
Static Function OpenSM0(lCompart)
Local lOpen      := .F.
Local nLoop      := 0

If Select('SM0') > 0
	dbSelectArea('SM0')
	dbCloseArea()
EndIf

For nLoop := 1 To 20
	dbUseArea(.T.,, 'SIGAMAT.EMP', 'SM0', lCompart, lCompart )
	If Select('SM0') > 0
		lOpen := .T.
		dbSetIndex('SIGAMAT.IND')
		Exit
	EndIf
	Sleep(500)
Next nLoop

Return lOpen

/*------------------------------------------------------------------------//
//Programa:		SelePanel 
//Autor:		Ricardo Prandi         
//Data:			04/04/2017	
//Descricao:	Controla a atualizacao das interfaces visuais 
//Parametros:	nTela - Numero da tela
//------------------------------------------------------------------------*/
Static Function SelePanel(nTela)
Local lRet := .T.

//Atualiza variaveis da janela principal
oTitulo:nLeft           := 120; oTitulo:Refresh()
oAcao:nLeft             := 120; oAcao:Refresh()
oBmp:lVisibleControl    := .T.
oPanel1:lVisibleControl := .F.
oPanel2:lVisibleControl := .F.
oPanel3:lVisibleControl := .F.
oPanel4:lVisibleControl := .F.
oPanel5:lVisibleControl := .F.
                                       
Do Case
	Case nTela == 0 
		//-- Apresentacao
		oPanel1:lVisibleControl := .T.
	Case nTela == 1 
		//-- Termo de aceite
		oPanel2:lVisibleControl := .T.
		oBtnAvanca:lActive      := .F.
	Case nTela == 2 
		//-- Selecao da empresa
		oPanel3:lVisibleControl := .T.
	Case nTela == 3 
	   //-- Execucao do ajuste
	   If (aScan(aEmpr,{|x| x[1]}) > 0)
			cAcao                   := STR0021; oAcao:Refresh()
			oPanel4:lVisibleControl := .T.
			
			//-- A partir deste ponto nao pode mais ser cancelado
			oBtnCancelar:lActive    := .F. 
			oBtnAvanca:lActive      := .F.
			AjustaTabs()
			cItemAju                := STR0022; oItemAju:Refresh() 
			oAtuTotal:cCaption      := STR0023; oAtuTotal:Refresh()
			oAtuParc1:cCaption      := STR0024; oAtuParc1:Refresh()
			oAtuParc2:cCaption      := ''; oAtuParc2:Refresh()
			oAtuParc3:cCaption      := ''; oAtuParc3:Refresh()
			oBtnAvanca:lActive      := .T.
		Else
			lRet := .F.
			oPanel3:lVisibleControl := .T.
			Alert(STR0025)
		EndIf
	Case nTela == 4
		cAcao                   := STR0023; oAcao:Refresh()
		oPanel5:lVisibleControl := .T.
		oBtnCancelar:cCaption   := STR0026
		oBtnCancelar:lActive    := .T.
		oBtnAvanca:cCaption     := STR0014
EndCase

If lRet
	nTela ++
EndIf

Return Nil

/*------------------------------------------------------------------------//
//Programa:		Concordo 
//Autor:		Ricardo Prandi         
//Data:			04/04/2017	
//Descricao:	Funcao para controlar a marcacao do checkbox
//Parametros:	lConcordo: indica se o checkbox esta marcado ou nao	
//------------------------------------------------------------------------*/
Static Function Concordo(lConcordo)

If lConcordo
	oBtnAvanca:lActive := .T.
Else
	oBtnAvanca:lActive := .F.
EndIf

Return Nil

/*------------------------------------------------------------------------//
//Programa:		AjustaTabs 
//Autor:		Ricardo Prandi         
//Data:			04/04/2017	
//Descricao:	Funcao principal do UPD	
//------------------------------------------------------------------------*/
Static Function AjustaTabs()
Local aFilSB8    := {}
Local aFilSD5    := {}
Local aFilSBJ    := {}
Local aRecnoSM0  := {}
Local aRecnoSX7  := {}
Local cTexto     := ''
Local lRet       := .T.
Local lIncluiSX7 := .F.
Local nX         := 0
Local nEmp       := 0
Local lFirst     := .T.
Local aArrPV     := {}
Local cJaProc    := ""

Private __LPYME     := .F.
Private cModulo     := 'PCP'
Private lMsFinalAut := .F.
Private nModulo     := 10 //-- SIGAPCP
Private oMemoLog

For nEmp := 1 to len(aEmpr)
	//Verifica se a empresa deve ser atualizada
	If aEmpr[nEmp,1]
		cEmpAtu := aEmpr[nEmp,2]

		//Abre o arquivo de Empresas de forma exclusiva e alimenta array com todas as Filiais que terao o ajuste processado
		If !OpenSM0(.F.)
			Final(STR0027)
		EndIf

		SM0->(dbGotop())
		Do While !SM0->(Eof())
			If SM0->M0_CODIGO == SubStr(cEmpAtu,1,2)
				Exit
			EndIf
			SM0->(dbSkip())
		EndDo
		
		If !Empty(SM0->M0_CODIGO)
			oAtuParc3:cCaption := STR0028+AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)  
		
			MsgRun(STR0029+AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)+'...',STR0030,{|| CursorWait(), AbreEmpre(SM0->M0_CODIGO, SM0->M0_CODFIL, cModulo) ,CursorArrow()})	
			
			//-- Seta para a filial atual a variavel utilizada pela funcao xFilial()
			cFilAnt := SM0->M0_CODFIL 
			//-- Seta variavel para forcar a exibicao dos HELPs na tela
			lMsHelpAuto := .F. 
			//Atualiza variaveis da janela principal
			nAtuTotal := 0
			oMtTotal:nTotal := 3
			
			//LOG - Secao inicial           
			If lFirst
				cTexto += STR0031+DtoC(Date())+STR0032+SubStr(Time(), 1, 5)+PULALINHA
				cTexto += PULALINHA
				cTexto += STR0033 +"UPDEST59" +PULALINHA 
				lFirst := .F.
			EndIf
			
			cTexto += '======================'+PULALINHA
			cTexto += STR0034 + AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)
			cTexto += PULALINHA+PULALINHA
			cTexto += STR0035
			cTexto += PULALINHA+PULALINHA
					
			//Atualiza CZI
			oAtuTotal:cCaption := STR0036
			cTexto += AtuX3ItGr()
			oMtTotal:Set(++nAtuTotal)		

			oAtuParc1:cCaption := STR0037
			
			If Len(aArqUpd) > 0
				nAtuParci := 0
				oMtParci:nTotal := Len(aArqUpd)
			EndIf
		
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				If !(aArqUpd[nX] $ cJaProc)
					If nX == 1
						cTexto += STR0038
					EndIf
					oMtParci:Set(++nAtuParci)
					oAtuParc1:cCaption := STR0039+aArqUpd[nX]  
					cTexto += aArqUpd[nX]+PULALINHA
					If Select(aArqUpd[nX])>0
						dbSelecTArea(aArqUpd[nX])
						dbCloseArea()
					EndIf
					X31UpdTable(aArqUpd[nX])
					If __GetX31Error()
						Alert(__GetX31Trace())
						cTexto += STR0040+aArqUpd[nX]+PULALINHA
					Else
						cJaProc += aArqUpd[nX]+"*"
					EndIf
				Else
					oMtParci:Set(++nAtuParci)
				EndIf
			Next nY
					
			oMtTotal:Set(++nAtuTotal)
			
			//LOG - Secao referente a filial
			cTexto += STR0041 +AllTrim(SM0->M0_CODFIL+' - '+SM0->M0_FILIAL) +PULALINHA
			cTexto += PULALINHA
		EndIf
	EndIf
Next nEmp

//Exibe o LOG do ajuste
cLogUpdate := cTexto

Return Nil

/*------------------------------------------------------------------------//
//Programa:		AbreEmpre 
//Autor:		Ricardo Prandi         
//Data:			04/04/2017	
//Descricao:	Funcao que abre conexao para a empresa selecionada
//Parametros:	cCodEmp: Codigo da empresa								 
//			 	cCodFil: Codigo da filial								  
//			 	cModulo: Modulo
//------------------------------------------------------------------------*/
Static Function AbreEmpre(cCodEmp, cCodFil, cModulo)

//-- Nao consome licensas
RpcSetType(3) 
//-- Inicializa as variaveis genericas e abre a empresa/filial
RpcSetEnv(cCodEmp, cCodFil,,,cModulo) 

Return Nil

/*------------------------------------------------------------------------//
//Programa:		AtuX3ItGr 
//Autor:		Ricardo Prandi         
//Data:			04/04/2017
//Descricao:	Cria campos da tabela CZI
//------------------------------------------------------------------------*/
Static Function AtuX3ItGr()
Local cTexto    := ""
Local cUsado    := ""
Local nX        := 1

//ATUALIZA OS CAMPOS _ITEMGRD
dbSelectArea("SX3")
dbSetOrder(2)
  
dbSeek("C1_ITEMGRD")
cUsado  := SX3->X3_USADO

IF dbSeek("C2_ITEMGRD")
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO	:= 3
	SX3->X3_USADO   := cUsado
	MsUnLock() 
	
	cTexto += STR0042 +"C2_ITEMGRD" +PULALINHA
EndIf

IF dbSeek("C4_ITEMGRD")
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO	:= 3
	SX3->X3_USADO   := cUsado
	MsUnLock() 
	
	cTexto += STR0042 +"C4_ITEMGRD" +PULALINHA
EndIf

IF dbSeek("C6_ITEMGRD")
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO	:= 3
	SX3->X3_USADO   := cUsado
	MsUnLock() 
	
	cTexto += STR0042 +"C6_ITEMGRD" +PULALINHA
EndIf

IF dbSeek("DL_ITEMGRD")
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO	:= 3
	SX3->X3_USADO   := cUsado
	MsUnLock() 
	
	cTexto += STR0042 +"DL_ITEMGRD" +PULALINHA
EndIf

IF dbSeek("HC_ITEMGRD")
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO	:= 3
	SX3->X3_USADO   := cUsado
	MsUnLock() 
	
	cTexto += STR0042 +"HC_ITEMGRD" +PULALINHA
EndIf

IF dbSeek("HT_ITEMGRD")
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO	:= 3
	SX3->X3_USADO   := cUsado
	MsUnLock() 
	
	cTexto += STR0042 +"HT_ITEMGRD" +PULALINHA
EndIf

//AJUSTA CAMPOS _OP
aSX3 := {"C1_OP","C7_OP","CP_OP","CQ_OP","D1_OP","D2_OP","D3_OP","D4_OP","D4_OPORIG","D5_OP","D8_OP","DC_OP","H6_OP",;
		 "CB0_OP","CB0_OPREQ","CB1_OP","CB7_OP","CB8_OP","CBG_OP","CBH_OP","CFD_OP","BTV_OP","DXM_OP","NP9_OP","QPK_OP","QPL_OP","QPM_OP",;
		 "QPR_OP","QQG_OP","QQI_OP","QQJ_OP","QQL_OP","BC_OP","BD_OP","CC_OP","CY_OP","DL_OP","E1_OP","E2_OP","GO_OP","H8_OP","HC_OP",;
		 "HD_OP","HE_OP","HH_OP","HY_OP","TD9_OP"}
		 
aArqUpd := {"SC1", "SC7", "SCQ", "SD1","SD2","SD3","SD4","SD4","SD5","SD8","SDC","SH6",;
			 "CB0","CB0","CB1","CB7","CB8","CBG","CBH","CFD","BTV","DXM","NP9","QPK","QPL","QPM",;
			 "QPR","QQG","QQI","QQJ","QQL","SBC","SBD","SCC","SCY","SDL","SE1","SE2","SGO","SH8","SHC",;
			 "SHD","SHE","SHH","SHY","TD9"}
		 
For nX := 1 To Len(aSX3)
	If dbSeek(aSX3[nX])
		cTexto += STR0042 + aSX3[nX] + PULALINHA
		RecLock("SX3",.F.)
		Replace X3_TAMANHO With 14
		SX3->(MsUnlock())
	EndIf
Next nX

Return cTexto

/*-------------------------------------------------------------------------/
//Programa:		GravaLog
//Autor:		Ricardo Prandi
//Data:			04/04/2017	
//Descricao:	Funcao para gerar o arquivo de log do update. 
//Parametros:	lSalvaUsu: indica se abre dialog para o usuario digitar                        
//				cTexto:    texto a ser gravado no arquivo
//				lRet:      indica se o log ja foi gerado pelo usuario		           
//------------------------------------------------------------------------*/
Static Function GravaLog(lSalvaUsu, cTexto, lRet)
Local cFile  := ''
Local cMask	 := STR0043
Local nOcorr := 0

If !lRet
	If lSalvaUsu
		cFile := cGetFile(cMask, '')
	EndIf	
	If Empty(cFile)
		cFile := 'PCP21'+Right(CriaTrab(, .F.), 3)+'.LOG'
		Do While File(cFile)
			cFile := 'PCP21'+Right(CriaTrab(, .F.), 3)+'.LOG'
		EndDo
		nOcorr := 1
	ElseIf !(Upper(Right(cFile, 3))=='.LOG')	
		cFile += '.LOG'
		nOcorr := 2
	EndIf
	
	lRet := MemoWrite(cFile, cTexto)
	
	If nOcorr == 1
		Aviso('UPDPCP21',STR0044+cFile+STR0045,{'Ok'})
	ElseIf nOcorr == 2
		Aviso('UPDPCP21',STR0046+cFile+').', {'Ok'})
	EndIf
EndIf	

Return Nil