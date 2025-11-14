#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "FILEIO.CH" 
#INCLUDE "UPDPCP21.CH"
#DEFINE PULALINHA CHR(13)+CHR(10)

//-------------------------------------------------------------------
/*/{Protheus.doc} UPDPCP21
Update para criacao da tabela CZI, CZJ e CZK

@author Ricardo Prandi
@since 17/10/2013
@version P11
@obs Tabelas para a versão do MRP exclusivo para TOP (MATA712)
/*/
//-------------------------------------------------------------------

User Function UPDPCP21()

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
//Programa:	OpenSM0 
//Autor:		Ricardo Prandi         
//Data:		17/10/2013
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
//Programa:	SelePanel 
//Autor:		Ricardo Prandi         
//Data:		17/10/2013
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
//Programa:	Concordo 
//Autor:		Ricardo Prandi         
//Data:		17/10/2013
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
//Programa:	AjustaTabs 
//Autor:		Ricardo Prandi         
//Data:		17/10/2013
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
				cTexto += STR0033 +"UPDPCP21" +PULALINHA 
				lFirst := .F.
			EndIf
			
			cTexto += '======================'+PULALINHA
			cTexto += STR0034 + AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)
			cTexto += PULALINHA+PULALINHA
			cTexto += STR0035
			cTexto += PULALINHA+PULALINHA
					
			//Atualiza CZI
			oAtuTotal:cCaption := STR0036 +"SX3"
			cTexto += AtuX3CZI()
			oMtTotal:Set(++nAtuTotal)		

			oAtuTotal:cCaption := STR0036 +"SX2"
			cTexto += AtuX2CZI()
			oMtTotal:Set(++nAtuTotal)
			
			oAtuTotal:cCaption := STR0036 +"SIX"
			cTexto += AtuXICZI()
			oMtTotal:Set(++nAtuTotal)
						
			oAtuParc1:cCaption := STR0037
			
			//Atualiza CZJ
			oAtuTotal:cCaption := STR0048 +"SX3"
			cTexto += AtuX3CZJ()
			oMtTotal:Set(++nAtuTotal)		

			oAtuTotal:cCaption := STR0048 +"SX2"
			cTexto += AtuX2CZJ()
			oMtTotal:Set(++nAtuTotal)
			
			oAtuTotal:cCaption := STR0048 +"SIX"
			cTexto += AtuXICZJ()
			oMtTotal:Set(++nAtuTotal)
			
			//Atualiza CZK
			oAtuTotal:cCaption := STR0049 +"SX3"
			cTexto += AtuX3CZK()
			oMtTotal:Set(++nAtuTotal)		

			oAtuTotal:cCaption := STR0049 +"SX2"
			cTexto += AtuX2CZK()
			oMtTotal:Set(++nAtuTotal)
			
			oAtuTotal:cCaption := STR0049 +"SIX"
			cTexto += AtuXICZK()
			oMtTotal:Set(++nAtuTotal)
			
			oAtuTotal:cCaption := STR0054 + "MATR882"
			cTexto += AtuX1882()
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
//Programa:	AbreEmpre 
//Autor:		Ricardo Prandi         
//Data:		17/10/2013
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
//Programa:	AtuX2CZI 
//Autor:		Ricardo Prandi         
//Data:		17/10/2013
//Descricao:	Cria a tabela CZI
//------------------------------------------------------------------------*/
Static Function AtuX2CZI()
Local cTexto  := ""
Local cPath   := ""

nAtuParci := 0
oMtParci:nTotal := 1

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("SB1")
cPath := SX2->X2_PATH
If !dbSeek("CZI")
	RecLock("SX2",.T.)
	SX2->X2_CHAVE		:= "CZI"
	SX2->X2_PATH		:= cPath
	SX2->X2_ARQUIVO	:= "CZI"+SM0->M0_CODIGO+"0"
	SX2->X2_NOME		:= "Objetos do MRP"
	SX2->X2_NOMESPA	:= "Objetos do MRP"
	SX2->X2_NOMEENG	:= "Objetos do MRP"
	SX2->X2_MODO		:= "E"
	SX2->X2_MODOUN	:= "E"
	SX2->X2_MODOEMP	:= "E"
	SX2->X2_PYME		:= "S"
	SX2->X2_MODULO	:= 10
	MsUnLock()

	cTexto += STR0043 +"CZI" +PULALINHA
EndIf
oMtParci:Set(++nAtuParci)

Return cTexto

/*------------------------------------------------------------------------//
//Programa:	AtuX2CZJ
//Autor:		Ricardo Prandi         
//Data:		18/10/2013
//Descricao:	Cria a tabela CZJ
//------------------------------------------------------------------------*/
Static Function AtuX2CZJ()
Local cTexto  := ""
Local cPath   := ""

nAtuParci := 0
oMtParci:nTotal := 1

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("SB1")
cPath := SX2->X2_PATH
If !dbSeek("CZJ")
	RecLock("SX2",.T.)
	SX2->X2_CHAVE		:= "CZJ"
	SX2->X2_PATH		:= cPath
	SX2->X2_ARQUIVO	:= "CZJ"+SM0->M0_CODIGO+"0"
	SX2->X2_NOME		:= "Movimentacoes do MRP"
	SX2->X2_NOMESPA	:= "Movimentacoes do MRP"
	SX2->X2_NOMEENG	:= "Movimentacoes do MRP"
	SX2->X2_MODO		:= "E"
	SX2->X2_MODOUN	:= "E"
	SX2->X2_MODOEMP	:= "E"
	SX2->X2_PYME		:= "S"
	SX2->X2_MODULO	:= 10
	MsUnLock()

	cTexto += STR0043 +"CZJ" +PULALINHA
EndIf
oMtParci:Set(++nAtuParci)

Return cTexto

/*------------------------------------------------------------------------//
//Programa:	AtuX2CZK 
//Autor:		Ricardo Prandi         
//Data:		18/10/2013
//Descricao:	Cria a tabela CZK
//------------------------------------------------------------------------*/
Static Function AtuX2CZK()
Local cTexto  := ""
Local cPath   := ""

nAtuParci := 0
oMtParci:nTotal := 1

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("SB1")
cPath := SX2->X2_PATH
If !dbSeek("CZK")
	RecLock("SX2",.T.)
	SX2->X2_CHAVE		:= "CZK"
	SX2->X2_PATH		:= cPath
	SX2->X2_ARQUIVO	:= "CZK"+SM0->M0_CODIGO+"0"
	SX2->X2_NOME		:= "Periodos do MRP"
	SX2->X2_NOMESPA	:= "Periodos do MRP"
	SX2->X2_NOMEENG	:= "Periodos do MRP"
	SX2->X2_MODO		:= "E"
	SX2->X2_MODOUN	:= "E"
	SX2->X2_MODOEMP	:= "E"
	SX2->X2_PYME		:= "S"
	SX2->X2_MODULO	:= 10
	MsUnLock()

	cTexto += STR0043 +"CZK" +PULALINHA
EndIf
oMtParci:Set(++nAtuParci)

Return cTexto

/*------------------------------------------------------------------------//
//Programa:	AtuXICZI 
//Autor:		Ricardo Prandi         
//Data:		17/10/2013
//Descricao:	Cria indices da tabela CZI	
//------------------------------------------------------------------------*/
Static Function AtuXICZI()
Local cTexto  := ""

nAtuParci := 0
oMtParci:nTotal := 2

dbSelectArea("SIX")
dbSetOrder(1)
If !dbSeek("CZI1")
	RecLock("SIX",.T.)
	SIX->INDICE	:= "CZI"
	SIX->ORDEM		:= "1"
	SIX->CHAVE		:= "CZI_FILIAL+CZI_PROD+CZI_NRRV+CZI_PERMRP"
	SIX->DESCRICAO:= "Filial + Produto + Revisao + periodo"
	SIX->DESCSPA	:= "Filial + Produto + Revisao + periodo"
	SIX->DESCENG	:= "Filial + Produto + Revisao + periodo"
	SIX->PROPRI	:= "U"
	SIX->SHOWPESQ	:= "S"
	MsUnLock()
	cTexto += STR0044 +"CZI/1" +PULALINHA
EndIf

oMtParci:Set(++nAtuParci)

If !dbSeek("CZI2")
	RecLock("SIX",.T.)
	SIX->INDICE	:= "CZI"
	SIX->ORDEM		:= "2"
	SIX->CHAVE		:= "CZI_FILIAL+CZI_ALIAS+CZI_NRLV+CZI_PROD+CZI_NRRV"
	SIX->DESCRICAO:= "Filial + Alias + Nivel + Produto + Revisao"
	SIX->DESCSPA	:= "Filial + Alias + Nivel + Produto + Revisao"
	SIX->DESCENG	:= "Filial + Alias + Nivel + Produto + Revisao"
	SIX->PROPRI	:= "U"
	SIX->SHOWPESQ	:= "S"
	MsUnLock()
	cTexto += STR0044 +"CZI/2" +PULALINHA
EndIf

oMtParci:Set(++nAtuParci)

If !dbSeek("CZI3")
	RecLock("SIX",.T.)
	SIX->INDICE	:= "CZI"
	SIX->ORDEM		:= "3"
	SIX->CHAVE		:= "CZI_FILIAL+CZI_PROD+CZI_ALIAS+CZI_DTOG"
	SIX->DESCRICAO:= "Filial + Produto + Alias + Data"
	SIX->DESCSPA	:= "Filial + Produto + Alias + Data"
	SIX->DESCENG	:= "Filial + Produto + Alias + Data"
	SIX->PROPRI	:= "U"
	SIX->SHOWPESQ	:= "S"
	MsUnLock()
	cTexto += STR0044 +"CZI/3" +PULALINHA
EndIf

oMtParci:Set(++nAtuParci)

If !dbSeek("CZI4")
	RecLock("SIX",.T.)
	SIX->INDICE	:= "CZI"
	SIX->ORDEM		:= "4"
	SIX->CHAVE		:= "CZI_FILIAL+CZI_ALIAS+CZI_DOC+CZI_DTOG" 
	SIX->DESCRICAO:= "Filial + Alias + Documento + Data"
	SIX->DESCSPA	:= "Filial + Alias + Documento + Data"
	SIX->DESCENG	:= "Filial + Alias + Documento + Data"
	SIX->PROPRI	:= "U"
	SIX->SHOWPESQ	:= "S"
	MsUnLock()
	cTexto += STR0044 +"CZI/4" +PULALINHA
EndIf

oMtParci:Set(++nAtuParci)

If !dbSeek("CZI5")
	RecLock("SIX",.T.)
	SIX->INDICE	:= "CZI"
	SIX->ORDEM		:= "5"
	SIX->CHAVE		:= "CZI_FILIAL+CZI_PROD+CZI_OPCORD+CZI_NRRV+CZI_PERMRP+CZI_NRRGAL" 
	SIX->DESCRICAO:= "Filial + Produto + Opcional + Revisao + Periodo + Tipo"
	SIX->DESCSPA	:= "Filial + Produto + Opcional + Revisao + Periodo + Tipo"
	SIX->DESCENG	:= "Filial + Produto + Opcional + Revisao + Periodo + Tipo"
	SIX->PROPRI	:= "U"
	SIX->SHOWPESQ	:= "S"
	MsUnLock()
	cTexto += STR0044 +"CZI/5" +PULALINHA
EndIf

oMtParci:Set(++nAtuParci)

Return cTexto

/*------------------------------------------------------------------------//
//Programa:	AtuXICZJ 
//Autor:		Ricardo Prandi         
//Data:		18/10/2013
//Descricao:	Cria indices da tabela CZJ	
//------------------------------------------------------------------------*/
Static Function AtuXICZJ()
Local cTexto  := ""

nAtuParci := 0
oMtParci:nTotal := 2

dbSelectArea("SIX")
dbSetOrder(1)
If !dbSeek("CZJ1")
	RecLock("SIX",.T.)
	SIX->INDICE	:= "CZJ"
	SIX->ORDEM		:= "1"
	SIX->CHAVE		:= "CZJ_FILIAL+CZJ_PROD+CZJ_NRRV"
	SIX->DESCRICAO:= "Filial + Produto + Revisao"
	SIX->DESCSPA	:= "Filial + Produto + Revisao"
	SIX->DESCENG	:= "Filial + Produto + Revisao"
	SIX->PROPRI	:= "U"
	SIX->SHOWPESQ	:= "S"
	MsUnLock()
	cTexto += STR0044 +"CZJ/1" +PULALINHA
EndIf

oMtParci:Set(++nAtuParci)

If !dbSeek("CZJ2")
	RecLock("SIX",.T.)
	SIX->INDICE	:= "CZJ"
	SIX->ORDEM		:= "2"
	SIX->CHAVE		:= "CZJ_FILIAL+CZJ_NRLV+CZJ_PROD+CZJ_NRRV"
	SIX->DESCRICAO:= "Filial + Nivel + Produto + Revisao"
	SIX->DESCSPA	:= "Filial + Nivel + Produto + Revisao"
	SIX->DESCENG	:= "Filial + Nivel + Produto + Revisao"
	SIX->PROPRI	:= "U"
	SIX->SHOWPESQ	:= "S"
	MsUnLock()
	cTexto += STR0044 +"CZJ/2" +PULALINHA
EndIf

oMtParci:Set(++nAtuParci)

If !dbSeek("CZJ3")
	RecLock("SIX",.T.)
	SIX->INDICE	:= "CZJ"
	SIX->ORDEM		:= "3"
	SIX->CHAVE		:= "CZJ_FILIAL+CZJ_PROD+CZJ_OPCORD+CZJ_NRRV"
	SIX->DESCRICAO:= "Filial + Produto + Opcional + Revisao"
	SIX->DESCSPA	:= "Filial + Produto + Opcional + Revisao"
	SIX->DESCENG	:= "Filial + Produto + Opcional + Revisao"
	SIX->PROPRI	:= "U"
	SIX->SHOWPESQ	:= "S"
	MsUnLock()
	cTexto += STR0044 +"CZJ/3" +PULALINHA
EndIf

oMtParci:Set(++nAtuParci)

Return cTexto

/*------------------------------------------------------------------------//
//Programa:	AtuXICZK 
//Autor:		Ricardo Prandi         
//Data:		17/10/2013
//Descricao:	Cria indices da tabela CZK	
//------------------------------------------------------------------------*/
Static Function AtuXICZK()
Local cTexto  := ""

nAtuParci := 0
oMtParci:nTotal := 2

dbSelectArea("SIX")
dbSetOrder(1)
If !dbSeek("CZK1")
	RecLock("SIX",.T.)
	SIX->INDICE	:= "CZK"
	SIX->ORDEM		:= "1"
	SIX->CHAVE		:= "CZK_FILIAL+CZK_RGCZJ+CZK_PERMRP"
	SIX->DESCRICAO:= "Filial + Registro + Periodo"
	SIX->DESCSPA	:= "Filial + Registro + Periodo"
	SIX->DESCENG	:= "Filial + Registro + Periodo"
	SIX->PROPRI	:= "U"
	SIX->SHOWPESQ	:= "S"
	MsUnLock()
	cTexto += STR0044 +"CZK/1" +PULALINHA
EndIf

oMtParci:Set(++nAtuParci)

Return cTexto

/*------------------------------------------------------------------------//
//Programa:	AtuX3CZI 
//Autor:		Ricardo Prandi         
//Data:		17/10/2013
//Descricao:	Cria campos da tabela CZI
//------------------------------------------------------------------------*/
Static Function AtuX3CZI()
Local cTexto  := ""
Local cUsado  := ""
Local cReserv := ""
Local cGrpSxg := ""
Local nTam    := 30

nAtuParci := 0

dbSelectArea("SX3")
dbSetOrder(2)
  
dbSeek("B1_FILIAL")
cUsado  := SX3->X3_USADO
cReserv := SX3->X3_RESERV
nTam	 := SX3->X3_TAMANHO
cGrpSxg := SX3->X3_GRPSXG

IF !dbSeek("CZI_FILIAL")
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZI"
	SX3->X3_ORDEM		:= "01"
	SX3->X3_CAMPO		:= "CZI_FILIAL" 
	SX3->X3_TIPO		:= "C"
	SX3->X3_TAMANHO	:= nTam
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "Filial"
	SX3->X3_TITSPA	:= "Sucursal"
	SX3->X3_TITENG	:= "Branch"
	SX3->X3_DESCRIC	:= "Filial"
	SX3->X3_DESCSPA	:= "Sucursal"
	SX3->X3_DESCENG	:= "Branch"
	SX3->X3_PICTURE	:= "@!"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "N"
	SX3->X3_VISUAL	:= "V"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	SX3->X3_GRPSXG   	:= cGrpSxg
	MsUnLock()
	cTexto += STR0045 +"CZI_FILIAL" +PULALINHA
Else
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO	:= nTam
	SX3->X3_GRPSXG   	:= cGrpSxg
	MsUnLock() 
	
	cTexto += STR0045 +"CZI_FILIAL" +PULALINHA
EndIf

IF !dbSeek("CZI_DTOG")
	dbSeek("C1_DATPRF")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
  		
  	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZI"
	SX3->X3_ORDEM		:= "02"
	SX3->X3_CAMPO		:= "CZI_DTOG" 
	SX3->X3_TIPO		:= "D"
	SX3->X3_TAMANHO	:= 8
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "Data alias"
	SX3->X3_TITSPA	:= "Data alias"
	SX3->X3_TITENG	:= "Data alias"
	SX3->X3_DESCRIC	:= "Data do alias"
	SX3->X3_DESCSPA	:= "Data do alias"
	SX3->X3_DESCENG	:= "Data do alias"
	SX3->X3_PICTURE	:= ""
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0045 +"CZI_DTOG" +PULALINHA
EndIf
	
IF !dbSeek("CZI_PERMRP")
	dbSeek("CZ5_CDLIPO")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
  		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZI"
	SX3->X3_ORDEM		:= "03"
	SX3->X3_CAMPO		:= "CZI_PERMRP" 
	SX3->X3_TIPO		:= "C"
	SX3->X3_TAMANHO	:= 3
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "Periodo"
	SX3->X3_TITSPA	:= "Periodo"
	SX3->X3_TITENG	:= "Periodo"
	SX3->X3_DESCRIC	:= "Numero do Periodo"
	SX3->X3_DESCSPA	:= "Numero do Periodo"
	SX3->X3_DESCENG	:= "Numero do Periodos"
	SX3->X3_PICTURE	:= "@!"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0045 +"CZI_PERMRP" +PULALINHA
EndIf			

IF !dbSeek("CZI_NRMRP")
	dbSeek("C2_SEQMRP")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
 		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZI"
	SX3->X3_ORDEM		:= "04"
	SX3->X3_CAMPO		:= "CZI_NRMRP" 
	SX3->X3_TIPO		:= "C"
	SX3->X3_TAMANHO	:= 6
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "Num MRP"
	SX3->X3_TITSPA	:= "Num MRP"
	SX3->X3_TITENG	:= "Num MRP"
	SX3->X3_DESCRIC	:= "Numero MRP"
	SX3->X3_DESCSPA	:= "Numero MRP"
	SX3->X3_DESCENG	:= "Numero MRP"
	SX3->X3_PICTURE	:= "@!"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0045 +"CZI_NRMRP" +PULALINHA
EndIf

IF !dbSeek("CZI_NRLV")
	dbSeek("G1_NIV")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
 		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZI"
	SX3->X3_ORDEM		:= "05"
	SX3->X3_CAMPO		:= "CZI_NRLV" 
	SX3->X3_TIPO		:= "C"
	SX3->X3_TAMANHO	:= 2
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "Nivel"
	SX3->X3_TITSPA	:= "Nivel"
	SX3->X3_TITENG	:= "Nivel"
	SX3->X3_DESCRIC	:= "Nivel item na estrutura"
	SX3->X3_DESCSPA	:= "Nivel item na estrutura"
	SX3->X3_DESCENG	:= "Nivel item na estrutura"
	SX3->X3_PICTURE	:= "@!"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0045 +"CZI_NRLV" +PULALINHA
EndIf

dbSeek("B1_COD")
cUsado  := SX3->X3_USADO
cReserv := SX3->X3_RESERV
nTam	 := SX3->X3_TAMANHO
cGrpSxg := SX3->X3_GRPSXG

IF !dbSeek("CZI_PROD")
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZI"
	SX3->X3_ORDEM		:= "06"
	SX3->X3_CAMPO		:= "CZI_PROD" 
	SX3->X3_TIPO		:= "C"
	SX3->X3_TAMANHO	:= nTam
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "Produto"
	SX3->X3_TITSPA	:= "Produto"
	SX3->X3_TITENG	:= "Produto"
	SX3->X3_DESCRIC	:= "Codigo do produto"
	SX3->X3_DESCSPA	:= "Codigo do produto"
	SX3->X3_DESCENG	:= "Codigo do produto"
	SX3->X3_PICTURE	:= "@!"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	SX3->X3_GRPSXG   	:= cGrpSxg
	MsUnLock()
	cTexto += STR0045 +"CZI_PROD" +PULALINHA
Else
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO	:= nTam
	SX3->X3_GRPSXG   	:= cGrpSxg
	MsUnLock() 
	
	cTexto += STR0045 +"CZI_PROD" +PULALINHA
EndIf
	
IF !dbSeek("CZI_NRRV")
	dbSeek("B1_REVATU")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
 		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZI"
	SX3->X3_ORDEM		:= "07"
	SX3->X3_CAMPO		:= "CZI_NRRV" 
	SX3->X3_TIPO		:= "C"
	SX3->X3_TAMANHO	:= 3
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "Revisao"
	SX3->X3_TITSPA	:= "Revisao"
	SX3->X3_TITENG	:= "Revisao"
	SX3->X3_DESCRIC	:= "Revisao do produto"
	SX3->X3_DESCSPA	:= "Revisao do produto"
	SX3->X3_DESCENG	:= "Revisao do produto"
	SX3->X3_PICTURE	:= "@!"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0045 +"CZI_NRRV" +PULALINHA
EndIf

IF !dbSeek("CZI_ALIAS")
	dbSeek("B1_REVATU")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
  		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZI"
	SX3->X3_ORDEM		:= "08"
	SX3->X3_CAMPO		:= "CZI_ALIAS" 
	SX3->X3_TIPO		:= "C"
	SX3->X3_TAMANHO	:= 3
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "Alias"
	SX3->X3_TITSPA	:= "Alias"
	SX3->X3_TITENG	:= "Alias"
	SX3->X3_DESCRIC	:= "Alias do produto"
	SX3->X3_DESCSPA	:= "Alias do produto"
	SX3->X3_DESCENG	:= "Alias do produto"
	SX3->X3_PICTURE	:= "@!"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0045 +"CZI_ALIAS" +PULALINHA
EndIf

IF !dbSeek("CZI_NRRGAL")
	dbSeek("CZ6_QTTEUT")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
 		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZI"
	SX3->X3_ORDEM		:= "09"
	SX3->X3_CAMPO		:= "CZI_NRRGAL" 
	SX3->X3_TIPO		:= "N"
	SX3->X3_TAMANHO	:= 14
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "Registro"
	SX3->X3_TITSPA	:= "Registro"
	SX3->X3_TITENG	:= "Registro"
	SX3->X3_DESCRIC	:= "Num registro do alias"
	SX3->X3_DESCSPA	:= "Num registro do alias"
	SX3->X3_DESCENG	:= "Num registro do alias"
	SX3->X3_PICTURE	:= "99999999999999"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0045 +"CZI_NRRGAL" +PULALINHA
EndIf

IF !dbSeek("CZI_TPRG")
	dbSeek("CZ5_TPMV")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
 		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZI"
	SX3->X3_ORDEM		:= "10"
	SX3->X3_CAMPO		:= "CZI_TPRG" 
	SX3->X3_TIPO		:= "C"
	SX3->X3_TAMANHO	:= 1
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "Tipo"
	SX3->X3_TITSPA	:= "Tipo"
	SX3->X3_TITENG	:= "Tipo"
	SX3->X3_DESCRIC	:= "Tipo do documento"
	SX3->X3_DESCSPA	:= "Tipo do documento"
	SX3->X3_DESCENG	:= "Tipo do documento"
	SX3->X3_PICTURE	:= "@!"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0045 +"CZI_TPRG" +PULALINHA
EndIf

IF !dbSeek("CZI_DOC")
	dbSeek("B1_COD")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
 		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZI"
	SX3->X3_ORDEM		:= "11"
	SX3->X3_CAMPO		:= "CZI_DOC" 
	SX3->X3_TIPO		:= "C"
	SX3->X3_TAMANHO	:= 30
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "Documento"
	SX3->X3_TITSPA	:= "Documento"
	SX3->X3_TITENG	:= "Documento"
	SX3->X3_DESCRIC	:= "Documento"
	SX3->X3_DESCSPA	:= "Documento"
	SX3->X3_DESCENG	:= "Documento"
	SX3->X3_PICTURE	:= "@!"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0045 +"CZI_DOC" +PULALINHA
EndIf

IF !dbSeek("CZI_DOCKEY")
	dbSeek("B1_COD")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
 		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZI"
	SX3->X3_ORDEM		:= "12"
	SX3->X3_CAMPO		:= "CZI_DOCKEY" 
	SX3->X3_TIPO		:= "C"
	SX3->X3_TAMANHO	:= 13
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "Doc ligacao"
	SX3->X3_TITSPA	:= "Doc ligacao"
	SX3->X3_TITENG	:= "Doc ligacao"
	SX3->X3_DESCRIC	:= "Documento de ligacao"
	SX3->X3_DESCSPA	:= "Documento de ligacao"
	SX3->X3_DESCENG	:= "Documento de ligacao"
	SX3->X3_PICTURE	:= "@!"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0045 +"CZI_DOCKEY" +PULALINHA
EndIf

IF !dbSeek("CZI_DOCREV")
	dbSeek("C2_REVISAO")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
 		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZI"
	SX3->X3_ORDEM		:= "13"
	SX3->X3_CAMPO		:= "CZI_DOCREV" 
	SX3->X3_TIPO		:= "C"
	SX3->X3_TAMANHO	:= 3
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "Revisao doc"
	SX3->X3_TITSPA	:= "Revisao doc"
	SX3->X3_TITENG	:= "Revisao doc"
	SX3->X3_DESCRIC	:= "Revisao do documento"
	SX3->X3_DESCSPA	:= "Revisao do documento"
	SX3->X3_DESCENG	:= "Revisao do documento"
	SX3->X3_PICTURE	:= "@!"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0045 +"CZI_DOCREV" +PULALINHA
EndIf

IF !dbSeek("CZI_ITEM")
	dbSeek("B1_COD")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
 		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZI"
	SX3->X3_ORDEM		:= "14"
	SX3->X3_CAMPO		:= "CZI_ITEM" 
	SX3->X3_TIPO		:= "C"
	SX3->X3_TAMANHO	:= 15
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "Item"
	SX3->X3_TITSPA	:= "Item"
	SX3->X3_TITENG	:= "Item"
	SX3->X3_DESCRIC	:= "Item"
	SX3->X3_DESCSPA	:= "Item"
	SX3->X3_DESCENG	:= "Item"
	SX3->X3_PICTURE	:= "@!"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0045 +"CZI_ITEM" +PULALINHA
EndIf

IF !dbSeek("CZI_QUANT")
	dbSeek("B2_QFIM")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZI"
	SX3->X3_ORDEM		:= "15"
	SX3->X3_CAMPO		:= "CZI_QUANT" 
	SX3->X3_TIPO		:= "N"
	SX3->X3_TAMANHO	:= 12
	SX3->X3_DECIMAL	:= 2
	SX3->X3_TITULO	:= "Quantidade"
	SX3->X3_TITSPA	:= "Quantidade"
	SX3->X3_TITENG	:= "Quantidade"
	SX3->X3_DESCRIC	:= "Quantidade"
	SX3->X3_DESCSPA	:= "Quantidade"
	SX3->X3_DESCENG	:= "Quantidade"
	SX3->X3_PICTURE	:= "@E 999,999,999.99"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0045 +"CZI_QUANT" +PULALINHA
EndIf
	
IF !dbSeek("CZI_PRODOG")
	dbSeek("B1_COD")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
 		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZI"
	SX3->X3_ORDEM		:= "16"
	SX3->X3_CAMPO		:= "CZI_PRODOG" 
	SX3->X3_TIPO		:= "C"
	SX3->X3_TAMANHO	:= 30
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "P Original"
	SX3->X3_TITSPA	:= "P Original"
	SX3->X3_TITENG	:= "P Original"
	SX3->X3_DESCRIC	:= "Produto original"
	SX3->X3_DESCSPA	:= "Produto original"
	SX3->X3_DESCENG	:= "Produto original"
	SX3->X3_PICTURE	:= "@!"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0045 +"CZI_PRODOG" +PULALINHA
EndIf

IF !dbSeek("CZI_OPC",.T.)
	dbSeek("C2_MOPC")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
 		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZI"
	SX3->X3_ORDEM		:= "17"
	SX3->X3_CAMPO		:= "CZI_OPC" 
	SX3->X3_TIPO		:= "M"
	SX3->X3_TAMANHO	:= 10
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "Opcionais"
	SX3->X3_TITSPA	:= "Opcionais"
	SX3->X3_TITENG	:= "Opcionais"
	SX3->X3_DESCRIC	:= "Opcionais"
	SX3->X3_DESCSPA	:= "Opcionais"
	SX3->X3_DESCENG	:= "Opcionais"
	SX3->X3_PICTURE	:= ""
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0045 +"CZI_OPC" +PULALINHA
EndIf

IF !dbSeek("CZI_OPCORD",.T.)
	dbSeek("C2_OPC")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
 		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZI"
	SX3->X3_ORDEM		:= "18"
	SX3->X3_CAMPO		:= "CZI_OPCORD" 
	SX3->X3_TIPO		:= "C"
	SX3->X3_TAMANHO	:= 200
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "Opcional"
	SX3->X3_TITSPA	:= "Opcional"
	SX3->X3_TITENG	:= "Opcional"
	SX3->X3_DESCRIC	:= "Opcional para ordenacao"
	SX3->X3_DESCSPA	:= "Opcional para ordenacao"
	SX3->X3_DESCENG	:= "Opcional para ordenacao"
	SX3->X3_PICTURE	:= "@!"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0045 +"CZI_OPCORD" +PULALINHA
EndIf

Return cTexto

/*------------------------------------------------------------------------//
//Programa:	AtuX3CZJ 
//Autor:		Ricardo Prandi         
//Data:		18/10/2013
//Descricao:	Cria campos da tabela CZJ
//------------------------------------------------------------------------*/
Static Function AtuX3CZJ()
Local cTexto  := ""
Local cUsado  := ""
Local cReserv := ""
Local cGrpSxg := ""
Local nTam    := 30

nAtuParci := 0

dbSelectArea("SX3")
dbSetOrder(2)

dbSeek("B1_FILIAL")
cUsado  := SX3->X3_USADO
cReserv := SX3->X3_RESERV
nTam	 := SX3->X3_TAMANHO
cGrpSxg := SX3->X3_GRPSXG
  
IF !dbSeek("CZJ_FILIAL")
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZJ"
	SX3->X3_ORDEM		:= "01"
	SX3->X3_CAMPO		:= "CZJ_FILIAL" 
	SX3->X3_TIPO		:= "C"
	SX3->X3_TAMANHO	:= nTam
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "Filial"
	SX3->X3_TITSPA	:= "Sucursal"
	SX3->X3_TITENG	:= "Branch"
	SX3->X3_DESCRIC	:= "Filial"
	SX3->X3_DESCSPA	:= "Sucursal"
	SX3->X3_DESCENG	:= "Branch"
	SX3->X3_PICTURE	:= "@!"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "N"
	SX3->X3_VISUAL	:= "V"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	SX3->X3_GRPSXG   	:= cGrpSxg
	MsUnLock()
	cTexto += STR0046 +"CZJ_FILIAL" +PULALINHA
Else
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO	:= nTam
	SX3->X3_GRPSXG   	:= cGrpSxg
	MsUnLock() 
	
	cTexto += STR0046 +"CZJ_FILIAL" +PULALINHA
EndIf

IF !dbSeek("CZJ_NRMRP")
	dbSeek("C2_SEQMRP")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
 		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZJ"
	SX3->X3_ORDEM		:= "02"
	SX3->X3_CAMPO		:= "CZJ_NRMRP" 
	SX3->X3_TIPO		:= "C"
	SX3->X3_TAMANHO	:= 6
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "Num MRP"
	SX3->X3_TITSPA	:= "Num MRP"
	SX3->X3_TITENG	:= "Num MRP"
	SX3->X3_DESCRIC	:= "Numero MRP"
	SX3->X3_DESCSPA	:= "Numero MRP"
	SX3->X3_DESCENG	:= "Numero MRP"
	SX3->X3_PICTURE	:= "@!"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0046 +"CZJ_NRMRP" +PULALINHA
EndIf

IF !dbSeek("CZJ_NRLV")
	dbSeek("G1_NIV")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
 		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZJ"
	SX3->X3_ORDEM		:= "03"
	SX3->X3_CAMPO		:= "CZJ_NRLV" 
	SX3->X3_TIPO		:= "C"
	SX3->X3_TAMANHO	:= 2
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "Nivel"
	SX3->X3_TITSPA	:= "Nivel"
	SX3->X3_TITENG	:= "Nivel"
	SX3->X3_DESCRIC	:= "Nivel item na estrutura"
	SX3->X3_DESCSPA	:= "Nivel item na estrutura"
	SX3->X3_DESCENG	:= "Nivel item na estrutura"
	SX3->X3_PICTURE	:= "@!"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0046 +"CZJ_NRLV" +PULALINHA
EndIf

dbSeek("B1_COD")
cUsado  := SX3->X3_USADO
cReserv := SX3->X3_RESERV
nTam	 := SX3->X3_TAMANHO
cGrpSxg := SX3->X3_GRPSXG

IF !dbSeek("CZJ_PROD")
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZJ"
	SX3->X3_ORDEM		:= "04"
	SX3->X3_CAMPO		:= "CZJ_PROD" 
	SX3->X3_TIPO		:= "C"
	SX3->X3_TAMANHO	:= nTam
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "Produto"
	SX3->X3_TITSPA	:= "Produto"
	SX3->X3_TITENG	:= "Produto"
	SX3->X3_DESCRIC	:= "Codigo do produto"
	SX3->X3_DESCSPA	:= "Codigo do produto"
	SX3->X3_DESCENG	:= "Codigo do produto"
	SX3->X3_PICTURE	:= "@!"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	SX3->X3_GRPSXG   	:= cGrpSxg
	MsUnLock()
	cTexto += STR0046 +"CZJ_PROD" +PULALINHA
Else
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO	:= nTam
	SX3->X3_GRPSXG   	:= cGrpSxg
	MsUnLock() 
	
	cTexto += STR0046 +"CZJ_PROD" +PULALINHA
EndIf

IF !dbSeek("CZJ_OPC",.T.)
	dbSeek("C2_MOPC")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
 		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZJ"
	SX3->X3_ORDEM		:= "07"
	SX3->X3_CAMPO		:= "CZJ_OPC" 
	SX3->X3_TIPO		:= "M"
	SX3->X3_TAMANHO	:= 10
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "Opcionais"
	SX3->X3_TITSPA	:= "Opcionais"
	SX3->X3_TITENG	:= "Opcionais"
	SX3->X3_DESCRIC	:= "Opcionais"
	SX3->X3_DESCSPA	:= "Opcionais"
	SX3->X3_DESCENG	:= "Opcionais"
	SX3->X3_PICTURE	:= ""
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0046 +"CZJ_OPC" +PULALINHA
EndIf

IF !dbSeek("CZJ_OPCORD",.T.)
	dbSeek("C2_OPC")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
 		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZJ"
	SX3->X3_ORDEM		:= "05"
	SX3->X3_CAMPO		:= "CZJ_OPCORD" 
	SX3->X3_TIPO		:= "C"
	SX3->X3_TAMANHO	:= 200
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "Opcional"
	SX3->X3_TITSPA	:= "Opcional"
	SX3->X3_TITENG	:= "Opcional"
	SX3->X3_DESCRIC	:= "Opcional para ordenacao"
	SX3->X3_DESCSPA	:= "Opcional para ordenacao"
	SX3->X3_DESCENG	:= "Opcional para ordenacao"
	SX3->X3_PICTURE	:= "@!"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0046 +"CZJ_OPCORD" +PULALINHA
EndIf

IF !dbSeek("CZJ_NRRV")
	dbSeek("B1_REVATU")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
 		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZJ"
	SX3->X3_ORDEM		:= "06"
	SX3->X3_CAMPO		:= "CZJ_NRRV" 
	SX3->X3_TIPO		:= "C"
	SX3->X3_TAMANHO	:= 3
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "Revisao"
	SX3->X3_TITSPA	:= "Revisao"
	SX3->X3_TITENG	:= "Revisao"
	SX3->X3_DESCRIC	:= "Revisao do produto"
	SX3->X3_DESCSPA	:= "Revisao do produto"
	SX3->X3_DESCENG	:= "Revisao do produto"
	SX3->X3_PICTURE	:= "@!"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0046 +"CZJ_NRRV" +PULALINHA
EndIf

IF !dbSeek("CZJ_MOPC",.T.)
	dbSeek("C2_MOPC")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
 		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZJ"
	SX3->X3_ORDEM		:= "08"
	SX3->X3_CAMPO		:= "CZJ_MOPC" 
	SX3->X3_TIPO		:= "M"
	SX3->X3_TAMANHO	:= 10
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "M Opcional"
	SX3->X3_TITSPA	:= "M Opcional"
	SX3->X3_TITENG	:= "M Opcional"
	SX3->X3_DESCRIC	:= "Memo de opcionais"
	SX3->X3_DESCSPA	:= "Memo de opcionais"
	SX3->X3_DESCENG	:= "Memo de opcionais"
	SX3->X3_PICTURE	:= ""
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0046 +"CZJ_OPC" +PULALINHA
EndIf

Return cTexto

/*------------------------------------------------------------------------//
//Programa:	AtuX3CZK 
//Autor:		Ricardo Prandi         
//Data:		17/10/2013
//Descricao:	Cria campos da tabela CZK
//------------------------------------------------------------------------*/
Static Function AtuX3CZK()
Local cTexto  := ""
Local cUsado  := ""
Local cReserv := ""

nAtuParci := 0

dbSelectArea("SX3")
dbSetOrder(2)

dbSeek("B1_FILIAL")
cUsado  := SX3->X3_USADO
cReserv := SX3->X3_RESERV
nTam	 := SX3->X3_TAMANHO
cGrpSxg := SX3->X3_GRPSXG
  
IF !dbSeek("CZK_FILIAL")
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZK"
	SX3->X3_ORDEM		:= "01"
	SX3->X3_CAMPO		:= "CZK_FILIAL" 
	SX3->X3_TIPO		:= "C"
	SX3->X3_TAMANHO	:= nTam
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "Filial"
	SX3->X3_TITSPA	:= "Sucursal"
	SX3->X3_TITENG	:= "Branch"
	SX3->X3_DESCRIC	:= "Filial"
	SX3->X3_DESCSPA	:= "Sucursal"
	SX3->X3_DESCENG	:= "Branch"
	SX3->X3_PICTURE	:= "@!"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "N"
	SX3->X3_VISUAL	:= "V"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	SX3->X3_GRPSXG   	:= cGrpSxg
	MsUnLock()
	cTexto += STR0047 +"CZK_FILIAL" +PULALINHA
Else
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO	:= nTam
	SX3->X3_GRPSXG   	:= cGrpSxg
	MsUnLock() 
	
	cTexto += STR0047 +"CZK_FILIAL" +PULALINHA
EndIf

IF !dbSeek("CZK_NRMRP")
	dbSeek("C2_SEQMRP")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
 		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZK"
	SX3->X3_ORDEM		:= "02"
	SX3->X3_CAMPO		:= "CZK_NRMRP" 
	SX3->X3_TIPO		:= "C"
	SX3->X3_TAMANHO	:= 6
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "Num MRP"
	SX3->X3_TITSPA	:= "Num MRP"
	SX3->X3_TITENG	:= "Num MRP"
	SX3->X3_DESCRIC	:= "Numero MRP"
	SX3->X3_DESCSPA	:= "Numero MRP"
	SX3->X3_DESCENG	:= "Numero MRP"
	SX3->X3_PICTURE	:= "@!"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0047 +"CZK_NRMRP" +PULALINHA
EndIf

IF !dbSeek("CZK_RGCZJ")
	dbSeek("CZ6_QTTEUT")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
 		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZK"
	SX3->X3_ORDEM		:= "03"
	SX3->X3_CAMPO		:= "CZK_RGCZJ" 
	SX3->X3_TIPO		:= "N"
	SX3->X3_TAMANHO	:= 10
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "Seq"
	SX3->X3_TITSPA	:= "Seq"
	SX3->X3_TITENG	:= "Seq"
	SX3->X3_DESCRIC	:= "Sequencial CZJ"
	SX3->X3_DESCSPA	:= "Sequencial CZJ"
	SX3->X3_DESCENG	:= "Sequencial CZJ"
	SX3->X3_PICTURE	:= "9999999999"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0047 +"CZK_RGCZJ" +PULALINHA
EndIf

IF !dbSeek("CZK_PERMRP")
	dbSeek("CZ5_CDLIPO")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
  		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZK"
	SX3->X3_ORDEM		:= "04"
	SX3->X3_CAMPO		:= "CZK_PERMRP" 
	SX3->X3_TIPO		:= "C"
	SX3->X3_TAMANHO	:= 3
	SX3->X3_DECIMAL	:= 0
	SX3->X3_TITULO	:= "Periodo"
	SX3->X3_TITSPA	:= "Periodo"
	SX3->X3_TITENG	:= "Periodo"
	SX3->X3_DESCRIC	:= "Numero do Periodo"
	SX3->X3_DESCSPA	:= "Numero do Periodo"
	SX3->X3_DESCENG	:= "Numero do Periodo"
	SX3->X3_PICTURE	:= "@!"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0047 +"CZK_PERMRP" +PULALINHA
EndIf

IF !dbSeek("CZK_QTSLES")
	dbSeek("B2_QFIM")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZK"
	SX3->X3_ORDEM		:= "05"
	SX3->X3_CAMPO		:= "CZK_QTSLES" 
	SX3->X3_TIPO		:= "N"
	SX3->X3_TAMANHO	:= 12
	SX3->X3_DECIMAL	:= 2
	SX3->X3_TITULO	:= "Saldo"
	SX3->X3_TITSPA	:= "Saldo"
	SX3->X3_TITENG	:= "Saldo"
	SX3->X3_DESCRIC	:= "Quantidade de saldo"
	SX3->X3_DESCSPA	:= "Quantidade de saldo"
	SX3->X3_DESCENG	:= "Quantidade de saldo"
	SX3->X3_PICTURE	:= "@E 999,999,999.99"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0047 +"CZK_QTSLES" +PULALINHA
EndIf

IF !dbSeek("CZK_QTENTR")
	dbSeek("B2_QFIM")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZK"
	SX3->X3_ORDEM		:= "06"
	SX3->X3_CAMPO		:= "CZK_QTENTR" 
	SX3->X3_TIPO		:= "N"
	SX3->X3_TAMANHO	:= 12
	SX3->X3_DECIMAL	:= 2
	SX3->X3_TITULO	:= "Entrada"
	SX3->X3_TITSPA	:= "Entrada"
	SX3->X3_TITENG	:= "Entrada"
	SX3->X3_DESCRIC	:= "Quantidade de entradas"
	SX3->X3_DESCSPA	:= "Quantidade de entradas"
	SX3->X3_DESCENG	:= "Quantidade de entradas"
	SX3->X3_PICTURE	:= "@E 999,999,999.99"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0047 +"CZK_QTENTR" +PULALINHA
EndIf

IF !dbSeek("CZK_QTSAID")
	dbSeek("B2_QFIM")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZK"
	SX3->X3_ORDEM		:= "07"
	SX3->X3_CAMPO		:= "CZK_QTSAID" 
	SX3->X3_TIPO		:= "N"
	SX3->X3_TAMANHO	:= 12
	SX3->X3_DECIMAL	:= 2
	SX3->X3_TITULO	:= "Saidas"
	SX3->X3_TITSPA	:= "Saidas"
	SX3->X3_TITENG	:= "Saidas"
	SX3->X3_DESCRIC	:= "Quantidade de Saidas"
	SX3->X3_DESCSPA	:= "Quantidade de Saidas"
	SX3->X3_DESCENG	:= "Quantidade de Saidas"
	SX3->X3_PICTURE	:= "@E 999,999,999.99"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0047 +"CZK_QTSAID" +PULALINHA
EndIf

IF !dbSeek("CZK_QTSEST")
	dbSeek("B2_QFIM")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZK"
	SX3->X3_ORDEM		:= "08"
	SX3->X3_CAMPO		:= "CZK_QTSEST" 
	SX3->X3_TIPO		:= "N"
	SX3->X3_TAMANHO	:= 12
	SX3->X3_DECIMAL	:= 2
	SX3->X3_TITULO	:= "Estrutura"
	SX3->X3_TITSPA	:= "Estrutura"
	SX3->X3_TITENG	:= "Estrutura"
	SX3->X3_DESCRIC	:= "Quantidade por estrutura"
	SX3->X3_DESCSPA	:= "Quantidade por estrutura"
	SX3->X3_DESCENG	:= "Quantidade por estrutura"
	SX3->X3_PICTURE	:= "@E 999,999,999.99"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0047 +"CZK_QTSEST" +PULALINHA
EndIf

IF !dbSeek("CZK_QTSALD")
	dbSeek("B2_QFIM")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZK"
	SX3->X3_ORDEM		:= "09"
	SX3->X3_CAMPO		:= "CZK_QTSALD" 
	SX3->X3_TIPO		:= "N"
	SX3->X3_TAMANHO	:= 12
	SX3->X3_DECIMAL	:= 2
	SX3->X3_TITULO	:= "Saldo final"
	SX3->X3_TITSPA	:= "Saldo final"
	SX3->X3_TITENG	:= "Saldo final"
	SX3->X3_DESCRIC	:= "Saldo final"
	SX3->X3_DESCSPA	:= "Saldo final"
	SX3->X3_DESCENG	:= "Saldo final"
	SX3->X3_PICTURE	:= "@E 999,999,999.99"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0047 +"CZK_QTSALD" +PULALINHA
EndIf

IF !dbSeek("CZK_QTNECE")
	dbSeek("B2_QFIM")
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
		
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO	:= "CZK"
	SX3->X3_ORDEM		:= "10"
	SX3->X3_CAMPO		:= "CZK_QTNECE" 
	SX3->X3_TIPO		:= "N"
	SX3->X3_TAMANHO	:= 12
	SX3->X3_DECIMAL	:= 2
	SX3->X3_TITULO	:= "Necessidade"
	SX3->X3_TITSPA	:= "Necessidade"
	SX3->X3_TITENG	:= "Necessidade"
	SX3->X3_DESCRIC	:= "Saldo Necessidade"
	SX3->X3_DESCSPA	:= "Saldo Necessidade"
	SX3->X3_DESCENG	:= "Saldo Necessidade"
	SX3->X3_PICTURE	:= "@E 999,999,999.99"
	SX3->X3_USADO		:= cUsado
	SX3->X3_NIVEL		:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "S"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_PYME		:= "S"
	MsUnLock()
	cTexto += STR0047 +"CZK_QTNECE" +PULALINHA
EndIf

Return cTexto

/*-------------------------------------------------------------------------/
//Programa:	GravaLog
//Autor:		Ricardo Prandi
//Data:		18/10/2013
//Descricao:	Funcao para gerar o arquivo de log do update. 
//Parametros:	lSalvaUsu: indica se abre dialog para o usuario digitar                        
//				cTexto:    texto a ser gravado no arquivo
//				lRet:      indica se o log ja foi gerado pelo usuario		           
//------------------------------------------------------------------------*/
Static Function GravaLog(lSalvaUsu, cTexto, lRet)
Local cFile  := ''
Local cMask	 := STR0050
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
		Aviso('UPDPCP21',STR0051+cFile+STR0052,{'Ok'})
	ElseIf nOcorr == 2
		Aviso('UPDPCP21',STR0053+cFile+').', {'Ok'})
	EndIf
EndIf	

Return Nil

/*------------------------------------------------------------------------//
//Programa:	AtuX1882 
//Autor:		Ricardo Prandi         
//Data:		17/10/2013
//Descricao:	Cria indices da tabela CZK	
//------------------------------------------------------------------------*/
Static Function AtuX1882()
Local cTexto  := ""

nAtuParci := 0
oMtParci:nTotal := 2

PutSx1("MATR882","01","Lista MRP"                   ,"Lista MRP"                   ,"Lista MRP"                   ,"mv_ch1","N", 1,0,3,"C","",""   ,""   ,"","mv_par01","Tudo"          ,"Tudo"          ,"Tudo"         ,"1","So com Saidas","So com saidas" ,"So com saidas","So c/ Nec."  ,"So c/ Nec."   ,"So c/ Nec."  ,"","","","","","",{"Considera o MRP somente com as saidas, ","com as necessidades ou tudo no cadastro ","de projeção de estoques (CZI)."},{},{})
PutSx1("MATR882","02","De produto"                  ,"De produto"                  ,"De produto"                  ,"mv_ch2","C",30,0,0,"G","","SB1","030","","mv_par02",""              ,""              ,""             ,"" ,""             ,""              ,""             ,""            ,""             ,""            ,"","","","","","",{"Produto inicial a ser considerado na ","filtragem do MRP."}                                                          ,{},{})
PutSx1("MATR882","03","Ate produto"                 ,"Ate produto"                 ,"Ate produto"                 ,"mv_ch3","C",30,0,0,"G","","SB1","030","","mv_par03",""              ,""              ,""             ,"" ,""             ,""              ,""             ,""            ,""             ,""            ,"","","","","","",{"Produto final a ser considerado na ","filtragem do MRP."}                                                            ,{},{})                                                        
PutSx1("MATR882","04","Lista LOG de enventos no MRP","Lista LOG de enventos no MRP","Lista LOG de enventos no MRP","mv_ch4","N", 1,0,2,"C","",""   ,""   ,"","mv_par04","Sim"           ,"Si"            ,"Yes"          ,"1","Não"          ,"No"            ,"No"           ,""            ,""             ,""            ,"","","","","","",{"Indica se será impresso o LOG de eventos ","do MRP."}                                                                ,{},{})                                                                
PutSx1("MATR882","05","Custo Produto"               ,"Costo Producto"              ,"Product Cost"                ,"mv_ch5","N", 1,0,1,"C","",""   ,""   ,"","mv_par05","Custo Standard","Costo Estandar","Standard Cost","1","Custo Medio"  ,"Costo Promedio","Average Cost" ,"Preco Compra","Precio Compra","Average Cost","","","","","","",{"Define o custo do produto usado para ","calculo de compra das necessidades"}                                         ,{},{})                                         
PutSx1("MATR882","06","Aglutina Periodos"           ,"Agrupa Periodos"             ,"Group periods"               ,"mv_ch6","N", 1,0,2,"C","",""   ,""   ,"","mv_par06","Sim"           ,"Si"            ,"Yes"          ,"2","Nao"          ,"No"            ,"No"           ,""            ,""             ,""            ,"","","","","","",{"Se informado Sim soma mais de um ","periodo na mesma coluna"}                                                        ,{},{})
PutSx1("MATR882","07","Periodos para aglutinar"     ,"Periodos para agrupar"       ,"Periods to group"            ,"mv_ch7","N", 3,0,8,"G","",""   ,""   ,"","mv_par07",""              ,""              ,""             ,"" ,""             ,""              ,""             ,""            ,""             ,""            ,"","","","","","",{"Numero de periodos a serem somados e ","exibidos em cada coluna"}                                                    ,{},{})
PutSx1("MATR882","08","Lista a Necess. da Estrutura","Lista a Necess. da Estrutura","Lista a Necess. da Estrutura","mv_ch8","N", 1,0,2,"C","",""   ,""   ,"","mv_par08","Sim"           ,"Si"            ,"Yes"          ,"2","Nao"          ,"No"            ,"No"           ,""            ,""             ,""            ,"","","","","","",{"Permite listar a necessidade da estru-","tura do produto caso exista"}                                               ,{},{})

cTexto += STR0055 +"MATR882" +PULALINHA


oMtParci:Set(++nAtuParci)

Return cTexto