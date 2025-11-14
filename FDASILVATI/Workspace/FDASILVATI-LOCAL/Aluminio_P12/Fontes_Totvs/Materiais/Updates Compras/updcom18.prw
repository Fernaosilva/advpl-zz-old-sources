#INCLUDE 'PROTHEUS.CH'
#INCLUDE "TBICONN.CH"
#INCLUDE "FILEIO.CH" 
#INCLUDE "UPDCOM18.CH"                   
#DEFINE PULALINHA CHR(13)+CHR(10)

//FILIAL
#DEFINE X3_USADO_NAOUSADO 		"€€€€€€€€€€€€€€€"
#DEFINE X3_RES					"€€"

//OBRIGATORIO-NAO ALTERAVEL
#DEFINE X3_USADO_OBRIGATO 		"€€€€€€€€€€€€€€ "
#DEFINE X3_RES_NAO_ALT			"Ü+"

//VIRTUAL

#DEFINE X3_USADO_VIRTUAL			"€€€€€€€€€€€€€€ "
#DEFINE X3_RES_VIRTUAL			"’€" 
 
//NORMAL
#DEFINE X3_USADO_NORMAL			"€€€€€€€€€€€€€€ "
#DEFINE X3_RES_NORMAL			"šA" 

//OBRIGATORIO-ALTERAVEL
#DEFINE X3_USADO_OBRIG_ALT 		"€€€€€€€€€€€€€€ " 
#DEFINE X3_RESEROBRIG 			"…€"
 
//OBRIGATORIO - NAO USADO 
#DEFINE X3_USADO_OBRINAOU 		"€€€€€€€€€€€€€€°" 
#DEFINE X3_RES_NAO_USADO			"…€"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    |UPDCOM18  ³ Autor ³TOTVS				    ³ Data ³01/04/10  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Update para implementacao de campos na SF1                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACOM													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UpdCom18(lWizard)
Local lGravouLog := .F.
Local oOk        := LoadBitmap( GetResources(), "LBOK" )
Local oNOk       := LoadBitmap( GetResources(), "LBNO" )         
Local oList
Local cLog		 := ""

Private __cInterNet:= Nil
Private aArqUpd  := {}                                                       
Private aEmpr    := {}

Private cTitulo    := STR0001 
Private cAcao      := STR0002 
Private cArqEmp    := 'SIGAMAT.EMP'
Private cApresenta := ''
Private cItemAju   := STR0003 
Private cTerAceite := ''
Private cLogUpdate := ''
Private cEscEmp    := STR0004 
Private cEmpAtu    := ''

Private lConcordo  := .F.

Private nTela      := 0
Private nAtuTotal  := 0
Private nAtuParci  := 0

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

Default lWizard := .F.

cApresenta := STR0005+PULALINHA 

cTerAceite := STR0006+PULALINHA
cTerAceite += PULALINHA
cTerAceite += STR0007+PULALINHA
cTerAceite += PULALINHA
cTerAceite += STR0008+PULALINHA
cTerAceite += PULALINHA
cTerAceite += STR0009+PULALINHA
cTerAceite += PULALINHA
cTerAceite += STR0010+PULALINHA

SET DELETED ON                                    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo de Empresas de forma compartilhada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !OpenSM0(.T.)
	If lWizard
		Return STR0012
	Endif
	Final(STR0012)//"SIGAMAT.EMP com problemas!" 
EndIf
SM0->(DbGotop())                             
Do While ! SM0->(Eof())
	If !Empty(SM0->M0_CODIGO) .And. aScan(aEmpr, {|x| x[2] == SM0->M0_CODIGO}) == 0
		aAdd(aEmpr, {Iif(lWizard,.T.,.F.),SM0->M0_CODIGO,SM0->M0_NOME})
	EndIf
	SM0->(DbSkip())
EndDo

If lWizard
	cLog := AjustaTabs(lWizard)
	Return cLog
Else

DEFINE DIALOG oDlgUpd TITLE STR0013 FROM 0, 0 TO 22, 75 SIZE 550, 350 PIXEL//"SIGACOM - Update"
@ 000,000 BITMAP oBmp RESNAME 'Login' OF oDlgUpd SIZE 095, oDlgUpd:nBottom NOBORDER WHEN .F. PIXEL
@ 005,070 SAY oTitulo         VAR cTitulo OF oDlgUpd PIXEL FONT (TFont():New('Arial',0,-13,.T.,.T.))
@ 015,070 SAY oAcao           VAR cAcao   OF oDlgUpd PIXEL
@ 155,140 BUTTON oBtnCancelar PROMPT STR0014 SIZE 60,14 ACTION If(oBtnCancelar:cCaption == STR0014,oDlgUpd:End(),GravaLog(.T.,cLogUpdate,@lGravouLog)) OF oDlgUpd PIXEL//"Cancelar"
@ 155,210 BUTTON oBtnAvanca   PROMPT STR0015 SIZE 60,14 ACTION If(oBtnAvanca:cCaption  == STR0029,(GravaLog(.F.,cLogUpdate,lGravouLog),oDlgUpd:End()),SelePanel(@nTela)) OF oDlgUpd PIXEL//"Avancar"
oDlgUpd:nStyle := nOR( DS_MODALFRAME, WS_POPUP, WS_CAPTION, WS_VISIBLE )

oPanel1 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oApresenta VAR STR0016 OF oPanel1                        FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL//"Bem-Vindo!"
@ 015,005 GET oMemo1     VAR cApresenta  OF oPanel1 MEMO PIXEL SIZE 180,100 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo1:lReadOnly := .T.

oPanel2 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oTerAceite VAR STR0017 OF oPanel2                         FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL//"Leia com atencao!"
@ 015,005 GET oMemo2     VAR cTerAceite  OF oPanel2 MEMO PIXEL SIZE 180,90 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
@ 109,125 CheckBox oChkAceite VAR lConcordo PROMPT STR0018 SIZE 80,10 Of oPanel2 PIXEL//"Sim, li e aceito o termo acima."
oMemo2:lReadOnly   := .T.
oChkAceite:bChange := {|| Concordo(lConcordo)}

oPanel3 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )

oList := TWBrowse():New( 10, 07, 150, 65,,{ "", STR0019, STR0020 },,oPanel3,,,,,,,,,,,,.F.,,.T.,,.F.,,,)//"Código"##"Empresa"
oList:SetArray(aEmpr)
oList:bLine      := { || { If( aEmpr[oList:nAT,1], oOk, oNOK ), aEmpr[oList:nAt,2], aEmpr[oList:nAT,3] } }
oList:bLDblClick := { || aEmpr[oList:nAt,1] := !aEmpr[oList:nAt,1] } 
@ 095,005 GET oMemo3 VAR cEscEmp OF oPanel3 MEMO PIXEL SIZE 180,20 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo3:lReadOnly := .T.
                              
oPanel4 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 010,000 SAY oSay       VAR STR0021                            OF oPanel4        PIXEL FONT (TFont():New('Arial',0,-11,.T.,.T.))//"Atualizações Realizadas:" 
@ 050,000 SAY oItemAju   VAR cItemAju                           OF oPanel4        PIXEL FONT (TFont():New('Arial',0,-11,.T.,.T.))
@ 037,000 SAY oAtuTotal  VAR Space(40)                          OF oPanel4        PIXEL
@ 077,000 SAY oAtuParc1  VAR Space(40)                          OF oPanel4        PIXEL
@ 087,000 SAY oAtuParc2  VAR Space(40)                          OF oPanel4        PIXEL
@ 097,000 SAY oAtuParc3  VAR Space(40)                          OF oPanel4        PIXEL
@ 020,000 METER oMtTotal VAR nAtuTotal TOTAL 1000  SIZE 190, 15 OF oPanel4 UPDATE PIXEL
@ 060,000 METER oMtParci VAR nAtuParci TOTAL 1000  SIZE 190, 15 OF oPanel4 UPDATE PIXEL

oPanel5 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oLogUpdate VAR STR0023 OF oPanel5                         FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL//"Atualizações realizadas:"
@ 015,005 GET oMemo4     VAR cLogUpdate  OF oPanel5 MEMO PIXEL SIZE 180,90 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo4:lReadOnly   := .T.

ACTIVATE DIALOG oDlgUpd CENTER ON INIT SelePanel(@nTela)

Endif

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |SelePanel ºAutor  ³TOTVS               º Data ³  01/22/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Controla a atualizacao das interfaces visuais              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ UPD                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SelePanel(nTela)
Local lRet := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza variaveis da janela principal ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oTitulo:nLeft           := 120; oTitulo:Refresh()
oAcao:nLeft             := 120; oAcao:Refresh()
oBmp:lVisibleControl    := .T.
oPanel1:lVisibleControl := .F.
oPanel2:lVisibleControl := .F.
oPanel3:lVisibleControl := .F.
oPanel4:lVisibleControl := .F.
oPanel5:lVisibleControl := .F.
                                       
Do Case
	Case nTela == 0 //-- Apresentacao
		oPanel1:lVisibleControl := .T.
	Case nTela == 1 //-- Termo de aceite
		oPanel2:lVisibleControl := .T.
		oBtnAvanca:lActive      := .F.
	Case nTela == 2 //-- Selecao da empresa
		oPanel3:lVisibleControl := .T.
	Case nTela == 3 //-- Execucao do ajuste
	   If (aScan(aEmpr,{|x| x[1]}) > 0)
			cAcao                   := STR0023; oAcao:Refresh()//"Execucao do ajuste"
			oPanel4:lVisibleControl := .T.
			oBtnCancelar:lActive    := .F. //-- A partir deste ponto nao pode mais ser cancelado
			oBtnAvanca:lActive      := .F.
			AjustaTabs()
			cItemAju                := STR0024; oItemAju:Refresh()//"Andamento do ajuste de cada tabela:" 
			oAtuTotal:cCaption      := STR0025; oAtuTotal:Refresh()//"Ajuste finalizado!"
			oAtuParc1:cCaption      := STR0026; oAtuParc1:Refresh()//"Ajuste das tabelas finalizado!"
			oAtuParc2:cCaption      := ''; oAtuParc2:Refresh()
			oAtuParc3:cCaption      := ''; oAtuParc3:Refresh()
			oBtnAvanca:lActive      := .T.
		Else
			lRet := .F.
			oPanel3:lVisibleControl := .T.
			Alert(STR0027)//"Selecione a empresa"
		EndIf
	Case nTela == 4
		cAcao                   := STR0025; oAcao:Refresh()//"Ajuste finalizado!"
		oPanel5:lVisibleControl := .T.
		oBtnCancelar:cCaption   := STR0028//"&Salvar Log"
		oBtnCancelar:lActive    := .T.
		oBtnAvanca:cCaption     := STR0029//"&Finalizar"
EndCase

If lRet
	nTela ++
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaTabs³ Autor ³TOTVS		    	    ³ Data ³01/04/10  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao principal do UPD						              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDCOMDANFE                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaTabs(lWizard)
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
Local aArrPV	 := {}
Local cJaProc    := ""

Private __LPYME    := .F.
Private cModulo    := 'COM'
Private lMsFinalAut:= .F.
Private nModulo    := 02 //-- SIGACOM
Private oMemoLog

Default lWizard	 := .F.

For nEmp:=1 to len(aEmpr)
	If aEmpr[nEmp,1]//Verifica se a empresa deve ser atualizada
		cEmpAtu := aEmpr[nEmp,2]

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Abre o arquivo de Empresas de forma exclusiva e alimenta array com todas as Filiais que terao o ajuste processado ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !OpenSM0(.F.)
			If lWizard
				Return STR0030
			Endif
			Final(STR0030)//"SIGAMAT.EMP em uso!"
		EndIf

		SM0->(dbGotop())
		Do While !SM0->(Eof())
			If SM0->M0_CODIGO == SubStr(cEmpAtu,1,2)
				Exit
			EndIf
			SM0->(dbSkip())
		EndDo
		
		If !Empty(SM0->M0_CODIGO)
			If !lWizard
				oAtuParc3:cCaption := STR0031+AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)//"Executando compatibilizador para a empresa: "  
		    
				MsgRun(STR0032+AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)+'...',STR0033,{|| CursorWait(), AbreEmpre(SM0->M0_CODIGO, SM0->M0_CODFIL, cModulo) ,CursorArrow()})	
			Else
				AbreEmpre(SM0->M0_CODIGO, SM0->M0_CODFIL, cModulo)	
			Endif
			
			cFilAnt := SM0->M0_CODFIL //-- Seta para a filial atual a variavel utilizada pela funcao xFilial()
			lMsHelpAuto := .F. //-- Seta variavel para forcar a exibicao dos HELPs na tela
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza variaveis da janela principal ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nAtuTotal := 0
			If !lWizard
				oMtTotal:nTotal := 3
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ LOG - Secao inicial ³          
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lFirst
				cTexto += STR0035+DtoC(Date())+STR0036+SubStr(Time(), 1, 5)+PULALINHA
				cTexto += PULALINHA
				cTexto += STR0037 +"UPDCOM18" +PULALINHA//"LOG do update " 
				lFirst := .F.
			EndIf
			cTexto += '======================'+PULALINHA
			cTexto += STR0038 + AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)
			cTexto += PULALINHA+PULALINHA
			cTexto += STR0039
			cTexto += PULALINHA+PULALINHA
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                          
			//³ Atualizando o arquivo SX3 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lWizard
				oAtuTotal:cCaption := STR0040 +"SX3"
			Endif
			cTexto += UPDAtuSX3(lWizard)
			If !lWizard
				oMtParci:Set(++nAtuParci)
				oMtTotal:Set(++nAtuTotal)    
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                          
			//³ Atualizado Help de Campos ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ComAtuHlp()		
						                        
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                          
			//³ Atualizando Estrutura do Banco de Dados ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lWizard
				oAtuParc1:cCaption := STR0050
			Endif
			
			If Len(aArqUpd) > 0
				nAtuParci := 0
				If !lWizard
					oMtParci:nTotal := 1
				Endif
			EndIf
		
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				If !(aArqUpd[nX] $ cJaProc)
					If nX == 1
						cTexto += STR0051//"Atualizada a estrutura física dos arquivos:"
					EndIf
					If !lWizard
						oMtParci:Set(++nAtuParci)
						oAtuParc1:cCaption := STR0052+aArqUpd[nX]//"Atualizando estrutura física do arquivo "  
					Endif
					cTexto += aArqUpd[nX]+PULALINHA
					If Select(aArqUpd[nX])>0
						dbSelecTArea(aArqUpd[nX])
						dbCloseArea()
					EndIf
					X31UpdTable(aArqUpd[nX])
					If __GetX31Error()
						If !lWizard
							Alert(__GetX31Trace())
						Endif
						cTexto += STR0053+aArqUpd[nX]+PULALINHA//"Falha ao atualizar estrutura física do arquivo "
					Else
						cJaProc += aArqUpd[nX]+"*"
					EndIf
				EndIf
			Next nY
					
			If !lWizard
				oMtTotal:Set(++nAtuTotal)
				oMtTotal:Set(++nAtuTotal)      
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                          
			//³ LOG - Secao referente a filial ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cTexto += STR0042 +AllTrim(SM0->M0_CODFIL+' - '+SM0->M0_FILIAL) +PULALINHA//"*Ajuste feito nas tabelas da filial"
			cTexto += PULALINHA
				
			If !lWizard
				MsgRun(STR0043+AllTrim(SM0->M0_CODIGO+'-'+SM0->M0_NOME),STR0033,{|| RpcClearEnv()})//"Aguarde... Finalizando Ambiente da Empresa "
			Endif
		EndIf
	EndIf
	aArqUpd:={}
	cJaProc:=""
Next nEmp

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe o LOG do ajuste ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cLogUpdate := cTexto

If lWizard
	RpcClearEnv(.T.)
	Return cTexto
Endif

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OpenSM0    ³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ UPD														  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OpenSM0(lCompart)
Local lOpen      := .F.
Local nLoop      := 0

If Select('SM0') > 0
	dbSelectArea('SM0')
	SM0->(dbCloseArea())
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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |AbreEmpre ºAutor  ³TOTVS		         º Data ³  01/18/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao que abre conexao para a empresa selecionada         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cCodEmp: Codigo da empresa								  º±±
±±º			 ³ cCodFil: Codigo da filial								  º±±
±±º			 ³ cModulo: Modulo								  			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ UPD                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AbreEmpre(cCodEmp, cCodFil, cModulo)

RpcSetType(3) //-- Nao consome licensas
RpcSetEnv(cCodEmp, cCodFil,,,cModulo) //-- Inicializa as variaveis genericas e abre a empresa/filial

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |Concordo  ºAutor  ³TOTVS		         º Data ³  01/18/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao para controlar a marcacao do checkbox				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ lConcordo: indica se o checkbox esta marcado ou nao		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ UPD                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Concordo(lConcordo)

If lConcordo
	oBtnAvanca:lActive := .T.
Else
	oBtnAvanca:lActive := .F.
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |GravaLog  ºAutor  ³TOTVS		         º Data ³  26/01/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao para gerar o arquivo de log do update.			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ lSalvaUsu: indica se abre dialog para o usuario digitar	  º±±
±±º			 ³ cTexto: texto a ser gravado no arquivo					  º±±
±±º			 ³ lRet: indica se o log ja foi gerado pelo usuario			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ UPD                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GravaLog(lSalvaUsu, cTexto, lRet)
Local cFile  := ''
Local cMask	 := STR0044//"Arquivos de Log (*.LOG) |*.log|"
Local nOcorr := 0

If !lRet
	If lSalvaUsu
		cFile := cGetFile(cMask, '')
	EndIf	
	If Empty(cFile)
		cFile := 'COM18'+Right(CriaTrab(, .F.), 3)+'.LOG'
		Do While File(cFile)
			cFile := 'COM18'+Right(CriaTrab(, .F.), 3)+'.LOG'
		EndDo
		nOcorr := 1
	ElseIf !(Upper(Right(cFile, 3))=='.LOG')	
		cFile += '.LOG'
		nOcorr := 2
	EndIf
	
	lRet := MemoWrite(cFile, cTexto)
	
	If nOcorr == 1
		Aviso('UPDCOM18', STR0045+cFile+STR0046, {'Ok'})//"Este LOG foi salvo automaticamente como "##" no diretorio dos SXs."
	ElseIf nOcorr == 2
		Aviso('UPDCOM18',STR0047+cFile+').', {'Ok'})//"A extencao '.LOG' foi adicionada ao arquivo, que foi salvo do diretorio escolhido ("
	EndIf
EndIf	

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDATUSX3 ³ Autor ³TOTVS			      	³ Data ³01/04/10  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria dicionario para da tabela 			                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UPDAtuSX3(lWizard)
Local aSX3   	 := {}
Local aEstrut	 := {}
Local i      	 := 0    
Local j      	 := 0
Local cAlias 	 := ''   
Local cOrdem     := "01"
Local cTexto     := ""
Local cUsado     := ""
Local cReserv    := ""

Default lWizard	 := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSX3 com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut := {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL"}

// === Obtem a ultima ordem === 
SX3->(DbSetOrder(1))
SX3->(MsSeek("SF1"+"ZZ",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SF1"
    cOrdem := Val(RetAsc(SX3->X3_ORDEM,2,.F.)) + 1
    cOrdem := RetAsc(Str(cOrdem),2,.T.)
	lRet := .T.
EndIf

dbSelectArea("SX3")
SX3->(DbSetOrder(2))

// === CAMPO F1_TRANSP ===
If !SX3->(MsSeek(PadR("F1_TRANSP",10)))
	RetX3Cpos("F2_TRANSP")
	
	Aadd(aSX3,{	"SF1",;								//Arquivo
				cOrdem,;							//Ordem
			    PadR("F1_TRANSP",10),;				//Campo
				"C",;								//Tipo
				6,;									//Tamanho
				0,;									//Decimal
				"Transp.",;							//Titulo
				"Transp.",;							//Titulo SPA
				"Carrier Code",;					//Titulo ENG
				"Codigo da Transportadora",;		//Descricao
				"Codigo del Transportador",;		//Descricao SPA
				"Carrier Code",;					//Descricao ENG
				"@!",;								//Picture
				"ExistCPO('SA4',M->F1_TRANSP,1)",;	//VALID
				cUsado,;							//USADO
				"",;								//RELACAO
				"SA4",;								//F3
				1,;									//NIVEL
				cReserv,;							//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"",;								//PROPRI
				"N",;								//BROWSE
				"",;								//VISUAL
				"",;								//CONTEXT
				"",;								//OBRIGAT
				"",;								//VLDUSER
				"",;								//CBOX
				"",;								//CBOX SPA
				"",;								//CBOX ENG
				"",;								//PICTVAR
				"",;								//WHEN
				"",;								//INIBRW
				"",;								//SXG
				"",;								//FOLDER
				"N"})								//PYME
EndIf

// === CAMPO F1_PLIQUI ===
If !SX3->(MsSeek(PadR("F1_PLIQUI",10)))
	RetX3Cpos("F2_PLIQUI")
	cOrdem := RetAsc(Str(Val(RetAsc(cOrdem,2,.F.)) + 1),2,.T.)

	Aadd(aSX3,{	"SF1",;						//Arquivo
				cOrdem,;					//Ordem
				PadR("F1_PLIQUI",10),;	    //Campo
				"N",;						//Tipo
				11,;						//Tamanho
				4,;							//Decimal
				"Peso Liquido",;			//Titulo
				"Peso Neto",;				//Titulo SPA
				"Net Weight",;				//Titulo ENG
				"Peso Liquido da N.F.",;	//Descricao
				"Peso Neto de La Factura",;	//Descricao SPA
				"Net Weight on Invoice",;	//Descricao ENG
				"@E 999999.9999",;			//Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"",;						//PROPRI
				"N",;						//BROWSE
				"",;						//VISUAL
				"",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER			
				"N"})						//PYME
EndIf

// === CAMPO F1_PBRUTO ===
If !SX3->(MsSeek(PadR("F1_PBRUTO",10))) 
	RetX3Cpos("F2_PBRUTO")     
	cOrdem := RetAsc(Str(Val(RetAsc(cOrdem,2,.F.)) + 1),2,.T.)

	Aadd(aSX3,{	"SF1",;						//Arquivo
				cOrdem,;					//Ordem
				PadR("F1_PBRUTO",10),;		//Campo
				"N",;						//Tipo
				11,;						//Tamanho
				4,;							//Decimal
				"Peso Bruto",;				//Titulo
				"Peso Bruto",;				//Titulo SPA
				"Gross Weight",;			//Titulo ENG
				"Peso Bruto da N.F.",;		//Descricao
				"Peso Bruto de La Factura",;//Descricao SPA
				"Gross Weight on Invoice",;	//Descricao ENG
				"@E 999999.9999",;			//Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"",;						//PROPRI
				"N",;						//BROWSE
				"",;						//VISUAL
				"",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER			
				"N"})						//PYME
EndIf

// === CAMPO F1_ESPECI1 ===
If !SX3->(MsSeek(PadR("F1_ESPECI1",10)))
	RetX3Cpos("F2_ESPECI1")     
	cOrdem := RetAsc(Str(Val(RetAsc(cOrdem,2,.F.)) + 1),2,.T.)

	Aadd(aSX3,{	"SF1",;				//Arquivo
				cOrdem,;			//Ordem
				PadR("F1_ESPECI1",10),;	//Campo
				"C",;				//Tipo
				10,;				//Tamanho
				0,;					//Decimal
				"Especie 1",;		//Titulo
				"Especie 1",;		//Titulo SPA
				"Type 1",;			//Titulo ENG
				"Especie 1",;		//Descricao
				"Especie 1",;		//Descricao SPA
				"Type 1",;			//Descricao ENG
				"@!",;				//Picture
				"",;				//VALID
				cUsado,;			//USADO
				"",;				//RELACAO
				"",;				//F3
				1,;					//NIVEL
				cReserv,;			//RESERV
				"",;				//CHECK
				"",;				//TRIGGER
				"",;				//PROPRI
				"N",;				//BROWSE
				"",;				//VISUAL
				"",;				//CONTEXT
				"",;				//OBRIGAT
				"",;				//VLDUSER
				"",;				//CBOX
				"",;				//CBOX SPA
				"",;				//CBOX ENG
				"",;				//PICTVAR
				"",;				//WHEN
				"",;				//INIBRW
				"",;				//SXG
				"",;				//FOLDER			
				"N"})				//PYME
EndIf

// === CAMPO F1_VOLUME1 ===
If !SX3->(MsSeek(PadR("F1_VOLUME1",10)))
	RetX3Cpos("F2_VOLUME1")     
	cOrdem := RetAsc(Str(Val(RetAsc(cOrdem,2,.F.)) + 1),2,.T.)

	Aadd(aSX3,{	"SF1",;				//Arquivo
				cOrdem,;			//Ordem
				PadR("F1_VOLUME1",10),;	//Campo
				"N",;				//Tipo
				6,;					//Tamanho
				0,;					//Decimal
				"Volume 1",;		//Titulo
				"Volume 1",;		//Titulo SPA
				"Volume 1",;		//Titulo ENG
				"Volume 1",;		//Descricao
				"Volume 1",;		//Descricao SPA
				"Volume 1",;		//Descricao ENG
				"@E 999999",;		//Picture
				"",;				//VALID
				cUsado,;			//USADO
				"",;				//RELACAO
				"",;				//F3
				1,;					//NIVEL
				cReserv,;			//RESERV
				"",;				//CHECK
				"",;				//TRIGGER
				"",;				//PROPRI
				"N",;				//BROWSE
				"",;				//VISUAL
				"",;				//CONTEXT
				"",;				//OBRIGAT
				"",;				//VLDUSER
				"",;				//CBOX
				"",;				//CBOX SPA
				"",;				//CBOX ENG
				"",;				//PICTVAR
				"",;				//WHEN
				"",;				//INIBRW
				"",;				//SXG
				"",;				//FOLDER			
				"N"})				//PYME
EndIf

// === CAMPO F1_ESPECI2 ===
If !SX3->(MsSeek(PadR("F1_ESPECI2",10)))
	RetX3Cpos("F2_ESPECI2")     
	cOrdem := RetAsc(Str(Val(RetAsc(cOrdem,2,.F.)) + 1),2,.T.)

	Aadd(aSX3,{	"SF1",;				//Arquivo
				cOrdem,;			//Ordem
				PadR("F1_ESPECI2",10),;	//Campo
				"C",;				//Tipo
				10,;				//Tamanho
				0,;					//Decimal
				"Especie 2",;		//Titulo
				"Especie 2",;		//Titulo SPA
				"Type 2",;			//Titulo ENG
				"Especie 2",;		//Descricao
				"Especie 2",;		//Descricao SPA
				"Type 2",;			//Descricao ENG
				"@!",;				//Picture
				"",;				//VALID
				cUsado,;			//USADO
				"",;				//RELACAO
				"",;				//F3
				1,;					//NIVEL
				cReserv,;			//RESERV
				"",;				//CHECK
				"",;				//TRIGGER
				"",;				//PROPRI
				"N",;				//BROWSE
				"",;				//VISUAL
				"",;				//CONTEXT
				"",;				//OBRIGAT
				"",;				//VLDUSER
				"",;				//CBOX
				"",;				//CBOX SPA
				"",;				//CBOX ENG
				"",;				//PICTVAR
				"",;				//WHEN
				"",;				//INIBRW
				"",;				//SXG
				"",;				//FOLDER			
				"N"})				//PYME
EndIf

// === CAMPO F1_VOLUME2 ===
If !SX3->(MsSeek(PadR("F1_VOLUME2",10)))
	RetX3Cpos("F2_VOLUME2")     
	cOrdem := RetAsc(Str(Val(RetAsc(cOrdem,2,.F.)) + 1),2,.T.)

	Aadd(aSX3,{	"SF1",;				//Arquivo
				cOrdem,;			//Ordem
				PadR("F1_VOLUME2",10),;	//Campo
				"N",;				//Tipo
				6,;					//Tamanho
				0,;					//Decimal
				"Volume 2",;		//Titulo
				"Volume 2",;		//Titulo SPA
				"Volume 2",;		//Titulo ENG
				"Volume 2",;		//Descricao
				"Volume 2",;		//Descricao SPA
				"Volume 2",;		//Descricao ENG
				"@E 999999",;		//Picture
				"",;				//VALID
				cUsado,;			//USADO
				"",;				//RELACAO
				"",;				//F3
				1,;					//NIVEL
				cReserv,;			//RESERV
				"",;				//CHECK
				"",;				//TRIGGER
				"",;				//PROPRI
				"N",;				//BROWSE
				"",;				//VISUAL
				"",;				//CONTEXT
				"",;				//OBRIGAT
				"",;				//VLDUSER
				"",;				//CBOX
				"",;				//CBOX SPA
				"",;				//CBOX ENG
				"",;				//PICTVAR
				"",;				//WHEN
				"",;				//INIBRW
				"",;				//SXG
				"",;				//FOLDER			
				"N"})				//PYME
EndIf

// === CAMPO F1_ESPECI3 ===
If !SX3->(MsSeek(PadR("F1_ESPECI3",10)))
	RetX3Cpos("F2_ESPECI3")     
	cOrdem := RetAsc(Str(Val(RetAsc(cOrdem,2,.F.)) + 1),2,.T.)

	Aadd(aSX3,{	"SF1",;				//Arquivo
				cOrdem,;			//Ordem
				PadR("F1_ESPECI3",10),;	//Campo
				"C",;				//Tipo
				10,;				//Tamanho
				0,;					//Decimal
				"Especie 3",;		//Titulo
				"Especie 3",;		//Titulo SPA
				"Type 3",;			//Titulo ENG
				"Especie 3",;		//Descricao
				"Especie 3",;		//Descricao SPA
				"Type 3",;			//Descricao ENG
				"@!",;				//Picture
				"",;				//VALID
				cUsado,;			//USADO
				"",;				//RELACAO
				"",;				//F3
				1,;					//NIVEL
				cReserv,;			//RESERV
				"",;				//CHECK
				"",;				//TRIGGER
				"",;				//PROPRI
				"N",;				//BROWSE
				"",;				//VISUAL
				"",;				//CONTEXT
				"",;				//OBRIGAT
				"",;				//VLDUSER
				"",;				//CBOX
				"",;				//CBOX SPA
				"",;				//CBOX ENG
				"",;				//PICTVAR
				"",;				//WHEN
				"",;				//INIBRW
				"",;				//SXG
				"",;				//FOLDER			
				"N"})				//PYME
EndIf

// === CAMPO F1_VOLUME3 ===
If !SX3->(MsSeek(PadR("F1_VOLUME3",10)))
	RetX3Cpos("F2_VOLUME3")     
	cOrdem := RetAsc(Str(Val(RetAsc(cOrdem,2,.F.)) + 1),2,.T.)
	
	Aadd(aSX3,{	"SF1",;				//Arquivo
				cOrdem,;			//Ordem
				PadR("F1_VOLUME3",10),;	//Campo
				"N",;				//Tipo
				6,;					//Tamanho
				0,;					//Decimal
				"Volume 3",;		//Titulo
				"Volume 3",;		//Titulo SPA
				"Volume 3",;		//Titulo ENG
				"Volume 3",;		//Descricao
				"Volume 3",;		//Descricao SPA
				"Volume 3",;		//Descricao ENG
				"@E 999999",;		//Picture
				"",;				//VALID
				cUsado,;			//USADO
				"",;				//RELACAO
				"",;				//F3
				1,;					//NIVEL
				cReserv,;			//RESERV
				"",;				//CHECK
				"",;				//TRIGGER
				"",;				//PROPRI
				"N",;				//BROWSE
				"",;				//VISUAL
				"",;				//CONTEXT
				"",;				//OBRIGAT
				"",;				//VLDUSER
				"",;				//CBOX
				"",;				//CBOX SPA
				"",;				//CBOX ENG
				"",;				//PICTVAR
				"",;				//WHEN
				"",;				//INIBRW
				"",;				//SXG
				"",;				//FOLDER			
				"N"})				//PYME
EndIf

// === CAMPO F1_ESPECI4 ===
If !SX3->(MsSeek(PadR("F1_ESPECI4",10)))
	RetX3Cpos("F2_VOLUME4")     
	cOrdem := RetAsc(Str(Val(RetAsc(cOrdem,2,.F.)) + 1),2,.T.)
	
	Aadd(aSX3,{	"SF1",;				//Arquivo
				cOrdem,;			//Ordem
				PadR("F1_ESPECI4",10),;	//Campo
				"C",;				//Tipo
				10,;				//Tamanho
				0,;					//Decimal
				"Especie 4",;		//Titulo
				"Especie 4",;		//Titulo SPA
				"Type 4",;			//Titulo ENG
				"Especie 4",;		//Descricao
				"Especie 4",;		//Descricao SPA
				"Type 4",;			//Descricao ENG
				"@!",;				//Picture
				"",;				//VALID
				cUsado,;			//USADO
				"",;				//RELACAO
				"",;				//F3
				1,;					//NIVEL
				cReserv,;			//RESERV
				"",;				//CHECK
				"",;				//TRIGGER
				"",;				//PROPRI
				"N",;				//BROWSE
				"",;				//VISUAL
				"",;				//CONTEXT
				"",;				//OBRIGAT
				"",;				//VLDUSER
				"",;				//CBOX
				"",;				//CBOX SPA
				"",;				//CBOX ENG
				"",;				//PICTVAR
				"",;				//WHEN
				"",;				//INIBRW
				"",;				//SXG
				"",;				//FOLDER			
				"N"})				//PYME
EndIf

// === CAMPO F1_VOLUME4 ===
If !SX3->(MsSeek(PadR("F1_VOLUME4",10)))
	RetX3Cpos("F2_VOLUME4")     
	cOrdem := RetAsc(Str(Val(RetAsc(cOrdem,2,.F.)) + 1),2,.T.)
	
	Aadd(aSX3,{	"SF1",;				//Arquivo
				cOrdem,;			//Ordem
				PadR("F1_VOLUME4",10),; //Campo
				"N",;				//Tipo
				6,;					//Tamanho
				0,;					//Decimal
				"Volume 4",;		//Titulo
				"Volume 4",;		//Titulo SPA
				"Volume 4",;		//Titulo ENG
				"Volume 4",;		//Descricao
				"Volume 4",;		//Descricao SPA
				"Volume 4",;		//Descricao ENG
				"@E 999999",;		//Picture
				"",;				//VALID
				cUsado,;			//USADO
				"",;				//RELACAO
				"",;				//F3
				1,;					//NIVEL
				cReserv,;			//RESERV
				"",;				//CHECK
				"",;				//TRIGGER
				"",;				//PROPRI
				"N",;				//BROWSE
				"",;				//VISUAL
				"",;				//CONTEXT
				"",;				//OBRIGAT
				"",;				//VLDUSER
				"",;				//CBOX
				"",;				//CBOX SPA
				"",;				//CBOX ENG
				"",;				//PICTVAR
				"",;				//WHEN
				"",;				//INIBRW
				"",;				//SXG
				"",;				//FOLDER			
				"N"})				//PYME
EndIf     

// === CAMPO F1_PLACA ===
If !SX3->(MsSeek(PadR("F1_PLACA",10)))
	RetX3Cpos("F2_ESPECI1")     
	cOrdem := RetAsc(Str(Val(RetAsc(cOrdem,2,.F.)) + 1),2,.T.)

	Aadd(aSX3,{	"SF1",;			 		//Arquivo
				cOrdem,;		  		//Ordem
				PadR("F1_PLACA",10),; 	//Campo
				"C",;					//Tipo
				8,;			   			//Tamanho
				0,;						//Decimal
				"Placa",;    			//Titulo
				"Matricula ",;			//Titulo SPA
				"Numberplate",;			//Titulo ENG
				"Placa ",;	 			//Descricao
				"Matricula Vehiculo",;	//Descricao SPA
				"Vehicle Numberplate",; //Descricao ENG
				"@!",;			  		//Picture
				"",;			   		//VALID
				cUsado,;		   		//USADO
				"",;			   		//RELACAO
				"",;			  		//F3
				1,;				  		//NIVEL
				cReserv,;		  		//RESERV
				"",;			   		//CHECK
				"",;			   		//TRIGGER
				"",;			  		//PROPRI
				"N",;			   		//BROWSE
				"",;			   		//VISUAL
				"",;			   		//CONTEXT
				"",;			   		//OBRIGAT
				"",;			   		//VLDUSER
				"",;			   		//CBOX
				"",;			   		//CBOX SPA
				"",;			   		//CBOX ENG
				"",;			   		//PICTVAR
				"",;			   		//WHEN
				"",;			   		//INIBRW
				"",;			   		//SXG
				"",;			   		//FOLDER			
				"N"})			   		//PYME
EndIf

// === CAMPO F1_VALPEDAG ===
If !SX3->(MsSeek(PadR("F1_VALPEDG",10)))
	RetX3Cpos("F2_ESPECI1")     
	cOrdem := RetAsc(Str(Val(RetAsc(cOrdem,2,.F.)) + 1),2,.T.)

	Aadd(aSX3,{	"SF1",;				//Arquivo
				cOrdem,;			//Ordem
				PadR("F1_VALPEDG",10),; //Campo
				"N",;				//Tipo
				14,;			   	//Tamanho
				2,;					//Decimal
				"Vlr.Pedagio",; 	//Titulo
				"Valor Peaje",;		//Titulo SPA
				"Toll Value",;		//Titulo ENG
				"Valor Pedagio",;	//Descricao
				"Valor Peaje",;		//Descricao SPA
				"Toll Value",; 		//Descricao ENG
				"@E 999,999,999.99",; //Picture
				"POSITIVO()",;		//VALID
				cUsado,;			//USADO
				"",;				//RELACAO
				"",;				//F3
				1,;					//NIVEL
				cReserv,;			//RESERV
				"",;				//CHECK
				"",;				//TRIGGER
				"",;				//PROPRI
				"N",;				//BROWSE
				"",;				//VISUAL
				"",;				//CONTEXT
				"",;				//OBRIGAT
				"",;				//VLDUSER
				"",;				//CBOX
				"",;				//CBOX SPA
				"",;				//CBOX ENG
				"",;				//PICTVAR
				"",;				//WHEN
				"",;				//INIBRW
				"",;				//SXG
				"",;				//FOLDER			
				"N"})				//PYME
EndIf        

// === CAMPO F1_FORRET ===
If !SX3->(MsSeek(PadR("F1_FORRET",10)))
	RetX3Cpos("F2_ESPECI1")   
	cOrdem := RetAsc(Str(Val(RetAsc(cOrdem,2,.F.)) + 1),2,.T.)
	
	Aadd(aSX3,{	"SF1",;					//Arquivo
				cOrdem,;				//Ordem
				PadR("F1_FORRET",10),; //Campo
				"C",;					//Tipo
				6,;			   			//Tamanho
				0,;				 		//Decimal
				"For Retirada",; 		//Titulo
				"Prv Retirada",;		//Titulo SPA
				"Removal Supp",;		//Titulo ENG
				"Fornecedor Retirada",;	//Descricao
				"Proovedor Retirada",;	//Descricao SPA
				"Removal Supllier",; 	//Descricao ENG
				"@!",; 					//Picture
				"",;					//VALID
				cUsado,;				//USADO
				"",;					//RELACAO
				"SA2",;					//F3
				1,;	 					//NIVEL
				cReserv,;				//RESERV
				"",;					//CHECK
				"",;					//TRIGGER
				"",;					//PROPRI
				"N",;					//BROWSE
				"",;					//VISUAL
				"",;					//CONTEXT
				"",;					//OBRIGAT
				"",;					//VLDUSER
				"",;					//CBOX
				"",;					//CBOX SPA
				"",;					//CBOX ENG
				"",;					//PICTVAR
				"",;					//WHEN
				"",;					//INIBRW
				"001",;					//SXG
				"",;					//FOLDER			
				"N"})					//PYME
EndIf          

// === CAMPO F1_LOJARET ===
If !SX3->(MsSeek(PadR("F1_LOJARET",10)))    
	RetX3Cpos("F2_ESPECI1")   
	cOrdem := RetAsc(Str(Val(RetAsc(cOrdem,2,.F.)) + 1),2,.T.)

	Aadd(aSX3,{	"SF1",;					//Arquivo
				cOrdem,;				//Ordem
				PadR("F1_LOJARET",10),; //Campo
				"C",;					//Tipo
				2,;			   			//Tamanho
				0,;				 		//Decimal
				"Loja Retirada",; 		//Titulo
				"Valor Peaje",;			//Titulo SPA
				"Toll Value",;			//Titulo ENG
				"Loja Retirada",;  		//Descricao
				"Tienda Retirada",;		//Descricao SPA
				"Removal Shop",;   		//Descricao ENG
				"@!",; 					//Picture
				"",;					//VALID
				cUsado,;				//USADO
				"",;					//RELACAO
				"",;					//F3
				1,;	 					//NIVEL
				cReserv,;				//RESERV
				"",;					//CHECK
				"",;					//TRIGGER
				"",;					//PROPRI
				"N",;					//BROWSE
				"",;					//VISUAL
				"",;					//CONTEXT
				"",;					//OBRIGAT
				"",;					//VLDUSER
				"",;					//CBOX
				"",;					//CBOX SPA
				"",;					//CBOX ENG
				"",;					//PICTVAR
				"",;					//WHEN
				"",;					//INIBRW
				"002",;					//SXG
				"",;					//FOLDER			
				"N"})					//PYME
EndIf

// === CAMPO F1_FORENT ===
If !SX3->(MsSeek(PadR("F1_FORENT",10)))
	RetX3Cpos("F2_ESPECI1")   
	cOrdem := RetAsc(Str(Val(RetAsc(cOrdem,2,.F.)) + 1),2,.T.)
	
	Aadd(aSX3,{	"SF1",;					//Arquivo
				cOrdem,;				//Ordem
				PadR("F1_FORENT",10),; //Campo
				"C",;					//Tipo
				6,;			   			//Tamanho
				0,;				 		//Decimal
				"For Entrega",; 		//Titulo
				"Prv Entrega",;	    	//Titulo SPA
				"Delivery Supp",;		//Titulo ENG
				"Fornecedor Entrega",;	//Descricao
				"Proovedor Entrega",;	//Descricao SPA
				"Delivery Supllier",; 	//Descricao ENG
				"@!",; 					//Picture
				"",;					//VALID
				cUsado,;				//USADO
				"",;					//RELACAO
				"SA2",;					//F3
				1,;	 					//NIVEL
				cReserv,;				//RESERV
				"",;					//CHECK
				"",;					//TRIGGER
				"",;					//PROPRI
				"N",;					//BROWSE
				"",;					//VISUAL
				"",;					//CONTEXT
				"",;					//OBRIGAT
				"",;					//VLDUSER
				"",;					//CBOX
				"",;					//CBOX SPA
				"",;					//CBOX ENG
				"",;					//PICTVAR
				"",;					//WHEN
				"",;					//INIBRW
				"001",;					//SXG
				"",;					//FOLDER			
				"N"})					//PYME
EndIf 

// === CAMPO F1_LOJAENT ===
If !SX3->(MsSeek(PadR("F1_LOJAENT",10)))    
	RetX3Cpos("F2_ESPECI1")   
	cOrdem := RetAsc(Str(Val(RetAsc(cOrdem,2,.F.)) + 1),2,.T.)

	Aadd(aSX3,{	"SF1",;					//Arquivo
				cOrdem,;				//Ordem
				PadR("F1_LOJAENT",10),; //Campo
				"C",;					//Tipo
				2,;			   			//Tamanho
				0,;				 		//Decimal
				"Loja Entrega",; 		//Titulo
				"Tienda Entrega",;		//Titulo SPA
				"Delivery Shop",;		//Titulo ENG
				"Loja Entrega",;  		//Descricao
				"Tienda Entrega",;		//Descricao SPA
				"Delivery Shop",;   	//Descricao ENG
				"@!",; 					//Picture
				"",;					//VALID
				cUsado,;				//USADO
				"",;					//RELACAO
				"",;					//F3
				1,;	 					//NIVEL
				cReserv,;				//RESERV
				"",;					//CHECK
				"",;					//TRIGGER
				"",;					//PROPRI
				"N",;					//BROWSE
				"",;					//VISUAL
				"",;					//CONTEXT
				"",;					//OBRIGAT
				"",;					//VLDUSER
				"",;					//CBOX
				"",;					//CBOX SPA
				"",;					//CBOX ENG
				"",;					//PICTVAR
				"",;					//WHEN
				"",;					//INIBRW
				"002",;					//SXG
				"",;					//FOLDER			
				"N"})					//PYME
EndIf

// === CAMPO F1_MODAL ===
If !SX3->(MsSeek(PadR("F1_MODAL",10)))    

	cOrdem := RetAsc(Str(Val(RetAsc(cOrdem,2,.F.)) + 1),2,.T.)

	Aadd(aSX3,{	"SF1",;														//X3_ARQUIVO
				cOrdem,;													//X3_ORDEM
				PadR("F1_MODAL",10),;										//X3_CAMPO
				"C",;														//X3_TIPO
				2,;															//X3_TAMANHO
				0,;															//X3_DECIMAL
				"Modal. transporte",;										//X3_TITULO
				"Modo transporte",;											//X3_TITSPA
				"Mode of transport",;										//X3_TITENG
				"Modalidade de transporte",;								//X3_DESCRIC
				"Modo de transporte",;										//X3_DESCSPA
				"Mode of transport",;										//X3_DESCENG
				"@!",;														//X3_PICTURE
				'MaFisRef("NF_MODAL","MT100",M->F1_MODAL)',;				//X3_VALID
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),  ;	//X3_USADO
				"",;														//X3_RELACAO
				"",;														//X3_F3
				1,;															//X3_NIVEL
				Chr(254) + Chr(128),;										//X3_RESERV
				"",;														//X3_CHECK
				"",;														//X3_TRIGGER
				"S",;														//X3_PROPRI
				"S",;														//X3_BROWSE
				"A",;														//X3_VISUAL
				"R",;														//X3_CONTEXT
				"",;														//X3_OBRIGAT
				"",;														//X3_VLDUSER
				"01=Rodoviário;02=Aéreo;03=Aquaviário;04=Ferroviário;05=Dutoviário;06=Multimodal",;	//X3_CBOX
				"01=Rodoviário;02=Aéreo;03=Aquaviário;04=Ferroviário;05=Dutoviário;06=Multimodal",;	//X3_CBOXSPA
				"01=Rodoviário;02=Aéreo;03=Aquaviário;04=Ferroviário;05=Dutoviário;06=Multimodal",;	//X3_CBOXENG
				"",;														//X3_PICTVAR
				"",;														//X3_WHEN
				"",;														//X3_INIBRW
				"",;														//X3_GRPSXG
				"",;														//X3_FOLDER
				"S"})														//X3_PYME
EndIf

// === CAMPO F1_DEVMERC ===
If !SX3->(MsSeek(PadR("F1_DEVMERC",10)))    

	cOrdem := RetAsc(Str(Val(RetAsc(cOrdem,2,.F.)) + 1),2,.T.)

	Aadd(aSX3,{	"SF1",;														//X3_ARQUIVO
				cOrdem,;													//X3_ORDEM
				PadR("F1_DEVMERC",10),;										//X3_CAMPO
				"C",;														//X3_TIPO
				1,;															//X3_TAMANHO
				0,;															//X3_DECIMAL
				"Dev.merc.n.r",;										//X3_TITULO
				"Dev.merc.n.r",;											//X3_TITSPA
				"Dev.merc.n.r",;										//X3_TITENG
				"Devol. merc. nao recebida",;								//X3_DESCRIC
				"Devol. merc. nao recebida",;										//X3_DESCSPA
				"Devol. merc. nao recebida",;										//X3_DESCENG
				"@!",;														//X3_PICTURE
				'Pertence(" SN")',;				//X3_VALID
				X3_USADO_NORMAL,  ;	//X3_USADO
				"",;														//X3_RELACAO
				"",;														//X3_F3
				1,;															//X3_NIVEL
				X3_RES_NORMAL,;										//X3_RESERV
				"",;														//X3_CHECK
				"",;														//X3_TRIGGER
				"S",;														//X3_PROPRI
				"S",;														//X3_BROWSE
				"A",;														//X3_VISUAL
				"R",;														//X3_CONTEXT
				"",;														//X3_OBRIGAT
				"",;														//X3_VLDUSER
				"S=Sim;N=Nao",;	//X3_CBOX
				"S=Si;N=No",;	//X3_CBOXSPA
				"S=Yes;N=No",;	//X3_CBOXENG
				"",;														//X3_PICTVAR
				"",;														//X3_WHEN
				"",;														//X3_INIBRW
				"",;														//X3_GRPSXG
				"",;														//X3_FOLDER
				"S"})														//X3_PYME
EndIf

// === CAMPO F1_DOCISEN ===
If !SX3->(MsSeek(PadR("F1_DOCISEN",10)))    

	cOrdem := RetAsc(Str(Val(RetAsc(cOrdem,2,.F.)) + 1),2,.T.)

	Aadd(aSX3,{	"SF1",;														//X3_ARQUIVO
				cOrdem,;													//X3_ORDEM
				PadR("F1_DOCISEN",10),;										//X3_CAMPO
				"C",;														//X3_TIPO
				9,;															//X3_TAMANHO
				0,;															//X3_DECIMAL
				"Doc.Fol.Isen.",;										//X3_TITULO
				"Doc.Fol.Isen.",;											//X3_TITSPA
				"Doc.Fol.Isen.",;										//X3_TITENG
				"Documento Folha Isento",;								//X3_DESCRIC
				"Documento Folha Isento",;										//X3_DESCSPA
				"Documento Folha Isento",;										//X3_DESCENG
				"@!",;														//X3_PICTURE
				'',;														//X3_VALID
				X3_USADO_NORMAL,;											//X3_USADO
				"",;														//X3_RELACAO
				"",;														//X3_F3
				1,;															//X3_NIVEL
				X3_RES_NORMAL,;											//X3_RESERV
				"",;														//X3_CHECK
				"",;														//X3_TRIGGER
				"S",;														//X3_PROPRI
				"S",;														//X3_BROWSE
				"",;														//X3_VISUAL
				"R",;														//X3_CONTEXT
				"",;														//X3_OBRIGAT
				"",;														//X3_VLDUSER
				"",;														//X3_PICTVAR
				"",;														//X3_WHEN
				"",;														//X3_INIBRW
				"",;														//X3_GRPSXG
				"",;														//X3_FOLDER
				"S"})														//X3_PYME
EndIf

// === CAMPO F1_VERBAIS ===
If !SX3->(MsSeek(PadR("F1_VERBAIS",10)))    

	cOrdem := RetAsc(Str(Val(RetAsc(cOrdem,2,.F.)) + 1),2,.T.)

	Aadd(aSX3,{	"SF1",;														//X3_ARQUIVO
				cOrdem,;													//X3_ORDEM
				PadR("F1_VERBAIS",10),;										//X3_CAMPO
				"C",;														//X3_TIPO
				9,;															//X3_TAMANHO
				0,;															//X3_DECIMAL
				"Verba Isen.",;										//X3_TITULO
				"Verba Isen.",;											//X3_TITSPA
				"Verba Isen.",;										//X3_TITENG
				"Verba Folha Isento",;								//X3_DESCRIC
				"Verba Folha Isento",;										//X3_DESCSPA
				"Verba Folha Isento",;										//X3_DESCENG
				"@!",;														//X3_PICTURE
				'',;														//X3_VALID
				X3_USADO_NORMAL,;											//X3_USADO
				"",;														//X3_RELACAO
				"",;														//X3_F3
				1,;															//X3_NIVEL
				X3_RES_NORMAL,;											//X3_RESERV
				"",;														//X3_CHECK
				"",;														//X3_TRIGGER
				"S",;														//X3_PROPRI
				"S",;														//X3_BROWSE
				"",;														//X3_VISUAL
				"R",;														//X3_CONTEXT
				"",;														//X3_OBRIGAT
				"",;														//X3_VLDUSER
				"",;														//X3_PICTVAR
				"",;														//X3_WHEN
				"",;														//X3_INIBRW
				"",;														//X3_GRPSXG
				"",;														//X3_FOLDER
				"S"})														//X3_PYME
EndIf

// === Obtem a ultima ordem === 
SX3->(DbSetOrder(1))
SX3->(MsSeek("SB5"+"ZZ",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SB5"
    cOrdem := Val(RetAsc(SX3->X3_ORDEM,2,.F.)) + 1
    cOrdem := RetAsc(Str(cOrdem),2,.T.)
	lRet := .T.
EndIf

dbSelectArea("SX3")
SX3->(DbSetOrder(2))

// === CAMPO B5_INSSPAT ===
If !SX3->(MsSeek(PadR("B5_INSSPAT",10)))

	cOrdem := RetAsc(Str(Val(RetAsc(cOrdem,2,.F.)) + 1),2,.T.)

	Aadd(aSX3,{	"SB5",;														//X3_ARQUIVO
				cOrdem,;													//X3_ORDEM
				PadR("B5_INSSPAT",10),;										//X3_CAMPO
				"C",;														//X3_TIPO
				1,;															//X3_TAMANHO
				0,;															//X3_DECIMAL
				"Inc.Ins.Pat.",;										//X3_TITULO
				"Inc.Ins.Pat.",;											//X3_TITSPA
				"Inc.Ins.Pat.",;										//X3_TITENG
				"Incide INSS Patronal",;								//X3_DESCRIC
				"Incide INSS Patronal",;										//X3_DESCSPA
				"Incide INSS Patronal",;										//X3_DESCENG
				"@!",;														//X3_PICTURE
				'Pertence("12")',;										//X3_VALID
				X3_USADO_NORMAL,;											//X3_USADO
				'"2"',;													//X3_RELACAO
				"",;														//X3_F3
				1,;															//X3_NIVEL
				X3_RES_NORMAL,;											//X3_RESERV
				"",;														//X3_CHECK
				"",;														//X3_TRIGGER
				"S",;														//X3_PROPRI
				"S",;														//X3_BROWSE
				"",;														//X3_VISUAL
				"R",;														//X3_CONTEXT
				"",;														//X3_OBRIGAT
				"",;														//X3_VLDUSER
				"1=Sim;2=Não",;	//X3_CBOX
				"1=Sim;2=Não",;	//X3_CBOXSPA
				"1=Sim;2=Não",;	//X3_CBOXENG
				"",;														//X3_PICTVAR
				"",;														//X3_WHEN
				"",;														//X3_INIBRW
				"",;														//X3_GRPSXG
				"",;														//X3_FOLDER
				"S"})														//X3_PYME
EndIf

nAtuParci := 0
If !lWizard
	oMtParci:nTotal := Len(aSX3)
Endif

For i:= 1 To Len(aSX3)
	If !lWizard
		oAtuParc1:cCaption := STR0054 + aSX3[i,1]//"Atualizando a estrutura do arquivo "
	Endif
	dbSelectArea("SX3")
	dbSetOrder(2)
	RecLock("SX3",.T.)
	For j:=1 To Len(aSX3[i])		
		If FieldPos(aEstrut[j])>0
			FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
		EndIf
	Next j
	dbCommit()        
	MsUnLock()
	If !(aSX3[i,1]$cAlias)
		cAlias += aSX3[i,1]+"/"
		aAdd(aArqUpd,aSX3[i,1])
		cTexto += STR0055 + aSX3[i,1] + PULALINHA//"Atualizada a estrutura do arquivo: "	
	EndIf
	If !lWizard
		oMtParci:Set(++nAtuParci); SysRefresh()
	Endif
Next i                                      

// Carrega O Array com as tabelas que foram atualizadas...
// Condição implementada devido o SX3 estar atualizado porém a Tabela no Banco não estar
// Desta forma, irá verificar se as tabelas existem e atualizar as que não tiver os campos
// mesmo que não existam no array aSX3.
If Len(aSX3)=0
   aAdd(aArqUpd,"SF1")
   cTexto += STR0055 + "SF1" + PULALINHA//"Atualizada a estrutura do arquivo: "	
EndIf

dbSelectArea("SX3")
dbSetOrder(2)

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ComAtuHlp  ³Autor ³TOTVS		           ³ Data ³ 09/09/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Ajusta Help's da Rotina                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                    
Static Function ComAtuHlp()                                       
PutHelp( 'PF1_ESPECI1',	{"Espécie ou volume de embalagem 1.","Ex.: caixas."}, {"Type or volume of package 1.","E.g.: boxes."}, {"Especie o volumen de embalaje 1.","Ej.: cajas."}, .T. )
PutHelp( 'PF1_ESPECI2',	{"Espécie ou volume de embalagem 2.","Ex.: caixas."}, {"Type or volume of package 2.","E.g.: boxes."}, {"Especie o volumen de embalaje 2.","Ej.: cajas."}, .T. )
PutHelp( 'PF1_ESPECI3',	{"Espécie ou volume de embalagem 3.","Ex.: caixas."}, {"Type or volume of package 3.","E.g.: boxes."}, {"Especie o volumen de embalaje 3.","Ej.: cajas."}, .T. )
PutHelp( 'PF1_ESPECI4',	{"Espécie ou volume de embalagem 4.","Ex.: caixas."}, {"Type or volume of package 4.","E.g.: boxes."}, {"Especie o volumen de embalaje 4.","Ej.: cajas."}, .T. )
PutHelp( 'PF1_VOLUME1',	{"Quantidade de volume na espécie 1"}, {"Type or volume of package 1."}, {"Cantidad de volumen en la especie 1"}, .T. )
PutHelp( 'PF1_VOLUME2',	{"Quantidade de volume na espécie 2"}, {"Type or volume of package 2."}, {"Cantidad de volumen en la especie 2"}, .T. )
PutHelp( 'PF1_VOLUME3',	{"Quantidade de volume na espécie 3"}, {"Type or volume of package 3."}, {"Cantidad de volumen en la especie 3"}, .T. )
PutHelp( 'PF1_VOLUME4',	{"Quantidade de volume na espécie 4"}, {"Type or volume of package 4."}, {"Cantidad de volumen en la especie 4"}, .T. )
PutHelp( 'PF1_PLIQUI',	{"Peso líquido da mercadoria impresso", "na nota fiscal."}, {"Net weight of goods printed","on invoice."}, {"Peso neto de la mercaderia impreso","en la factura."}, .T. )
PutHelp( 'PF1_PBRUTO',	{"Peso bruto da mercadoria impresso na", "nota fiscal."}, {"Gross weight of goods printed on","invoice."}, {"Peso bruto de la mercaderia impreso en la","factura."}, .T. )
PutHelp( 'PF1_TRANSP',	{"Código de identificação da", "transportadora."}, {"Identification code of","carrier."}, {"Codigo de identificacion de la","transportadora."}, .T. )    
PutHelp( 'PF1_VALPEDG',	{"Valor do Pedágio"}, {"Valor de peaje"}, {"Value of Toll"}, .T. )    
PutHelp( 'PF1_FORRET' ,	{"Fornecedor Retirada"}	, {"Removal Supplier"}, {"Proveedor Retirada"}, .T. )
PutHelp( 'PF1_LOJARET',	{"Loja Retirada"}		, {"Removal Shop"}    , {"Tienda Retirada"}   , .T. )
PutHelp( 'PF1_FORENT' ,	{"Objetivo de atender a necessidade", " do arquivo EFDSPED Fiscal ou par", "a outras finalidades conforme nec", "essidade, por exemplo: Mercadoria","a ser entregue em outro fornecedo", "r."},{"El objetivo es atender a las nece", "sidades del archivo EFDSPED Fisca", "l o, para otros propositos, de ac", "uerdo con la necesidad. Ejemplo: ", "mercaderia que se entregara en ot", "ro proveedor."}, {"The aim is to comply with the nee", "d of Fiscal EFDSPED file, or for ", "other purposes, depending on the ", "need, for example: Good to be del", "ivered in another supplier."}, .T. )
PutHelp( 'PF1_LOJAENT',	{"Objetivo de atender a necessidade", " do arquivo EFDSPED Fiscal ou par", "a outras finalidades conforme nec", "essidade, por exemplo: Mercadoria","a ser entregue em outro fornecedo", "r."},{"El objetivo es atender a las nece", "sidades del archivo EFDSPED Fisca", "l o, para otros propositos, de ac", "uerdo con la necesidad. Ejemplo: ", "mercaderia que se entregara en ot", "ro proveedor."}, {"The aim is to comply with the nee", "d of Fiscal EFDSPED file, or for ", "other purposes, depending on the ", "need, for example: Good to be del", "ivered in another supplier."}, .T. )
PutHelp( 'PF1_MODAL',	{"Indica a modalidade do transporte."},{"Indica el modo de transporte."}, {"Indicates the mode of transportation."}, .T. )
PutHelp( 'PF1_DOCISEN',	{"Documento Folha Isento."},{"Documento Folha Isento."}, {"Documento Folha Isento."}, .T. )
PutHelp( 'PF1_VERBAIS',	{"Verba Folha Isento."},{"Verba Folha Isento."}, {"Verba Folha Isento."}, .T. )
PutHelp( 'PB5_INSSPAT',	{"Aplica-se quando for autônomo MEI."},{"Aplica-se quando for autônomo MEI."}, {"Aplica-se quando for autônomo MEI."}, .T. )
PutHelp( 'PF1_DEVMERC',	{"Campo utilizado para identificar se é","uma devolução de mercadoria que não foi","entregue ao destinatário em atendimento","ao Artigo 453, I, do RICMS/2000 SP."},{"Campo utilizado para identificar se é","uma devolução de mercadoria que não foi","entregue ao destinatário em atendimento","ao Artigo 453, I, do RICMS/2000 SP."},{"Campo utilizado para identificar se é","uma devolução de mercadoria que não foi","entregue ao destinatário em atendimento","ao Artigo 453, I, do RICMS/2000 SP."}, .T. )

Return STR0021+CHR(13)+CHR(10) //"Arquivo de Help (sigahlp.hlp) atualizado"


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³RetX3Cpos  ³ Autor ³TOTVS			        ³ Data ³24/05/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o X3_RESERV e X3_USADO dos campos                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao COM                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function RetX3Cpos(cCampo)   
Local nI:=0

//--Pesquisa um campo existente para gravar o Reserv e o Usado
If SX3->(MsSeek(cCampo)) 
	For nI := 1 To SX3->(FCount())
		If "X3_RESERV" $ SX3->(FieldName(nI))
			cReserv:= SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_USADO"  $ SX3->(FieldName(nI))
			cUsado:= SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
	Next
EndIf

Return 
