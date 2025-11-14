#INCLUDE 'PROTHEUS.CH'
#INCLUDE "CNTAUPD37.CH"
#DEFINE PULALINHA CHR(13)+CHR(10)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ CNTAUPD37³ Autor ³ Joao Goncalves	    ³ Data ³ 19/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Integracao entre SIGAGCT e SIGATEC.		  				  ³±±
±±³			 ³ Faturamento de excedentes em medicao						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGCT/SIGATEC											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Main Function GCTUPD37()
Local lGravouLog := .F.
Local oOk        := LoadBitmap( GetResources(), "LBOK" )
Local oNOk       := LoadBitmap( GetResources(), "LBNO" )
Local oList

Private __cInterNet:= Nil
Private aArqUpd  := {}                                                       
Private aEmpr    := {}

Private cTitulo    := STR0001 //Update UPDPCP12
Private cAcao      := STR0002 //Novas funcionalidades no configurador de produtos
Private cArqEmp    := 'SIGAMAT.EMP'
Private cApresenta := ''
Private cItemAju   := STR0003 //Andamento do ajuste de cada tabela:
Private cTerAceite := ''
Private cLogUpdate := ''
Private cEscEmp    := STR0004 //Atenção: para que o ajuste possa ser efetuado NENHUM usuário pode estar utilizando o sistema!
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

cApresenta := STR0005+PULALINHA //A rotina de atualização irá criar os campos necessários para a utilização das novas funcionalidades existentes no Configurador de Produtos: vinculo à opcionais e substituição de componentes.

cTerAceite := STR0006+PULALINHA //Antes de iniciar a atualização, você deve ler e aceitar os termos e as condições a seguir. Após aceitá-los, você pode prosseguir com a atualização.
cTerAceite += PULALINHA
cTerAceite += STR0007+PULALINHA//"ATENÇÃO:"
cTerAceite += PULALINHA
cTerAceite += STR0008+PULALINHA//Este update tem como objetivo criar os campos 'OK' (BU_OK), "Grupo Opc." (BU_GROPC), "Item Opc" (BU_OPC) e "Comp. Geram?" (BP_ESTRUT).
cTerAceite += PULALINHA
cTerAceite += STR0009+PULALINHA//Estes novos campos a serem criados no dicionário irão permitir a utilização dos novos recursos existentes na rotina de Configurador de Produtos que permitem o vinculo de opcionais nos componentes e também a substituição de componentes.
cTerAceite += PULALINHA
cTerAceite += STR0010+PULALINHA//"IMPORTANTE: o parâmetro será criado de forma a não alterar o funcionamento atual do sistema. Caso deseje habilitar esta nova funcionalidade, deverá ser configurado o parâmetro via Configurador."

SET DELETED ON                                    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo de Empresas de forma compartilhada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !OpenSM0(.T.)
	Final(STR0012)//"SIGAMAT.EMP com problemas!" 
EndIf
SM0->(DbGotop())                             
Do While ! SM0->(Eof())
	If !Empty(SM0->M0_CODIGO) .And. aScan(aEmpr, {|x| x[2] == SM0->M0_CODIGO}) == 0
		aAdd(aEmpr, {.F.,SM0->M0_CODIGO,SM0->M0_NOME})
	EndIf
	SM0->(DbSkip())
EndDo

DEFINE DIALOG oDlgUpd TITLE STR0013 FROM 0, 0 TO 22, 75 SIZE 550, 350 PIXEL//"SIGAPCP - Update"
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

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |SelePanel ºAutor  ³Microsiga           º Data ³  01/22/07   º±±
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
±±³Funcao    ³AjustaTabs³ Autor ³Andre Anjos		    ³ Data ³25/11/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao principal do UPD						              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTAUPD37                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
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
Local aArrPV	 := {}
Local cJaProc    := ""

Private __LPYME    := .F.
Private cModulo    := 'GCT'
Private lMsFinalAut:= .F.
Private nModulo    := 69 //-- SIGAGCT
Private oMemoLog

For nEmp:=1 to len(aEmpr)
	If aEmpr[nEmp,1]//Verifica se a empresa deve ser atualizada
		cEmpAtu := aEmpr[nEmp,2]

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Abre o arquivo de Empresas de forma exclusiva e alimenta array com todas as Filiais que terao o ajuste processado ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !OpenSM0(.F.)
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
			oAtuParc3:cCaption := STR0031+AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)//"Executando compatibilizador para a empresa: "  
		
			MsgRun(STR0032+AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)+'...',STR0033,{|| CursorWait(), AbreEmpre(SM0->M0_CODIGO, SM0->M0_CODFIL, cModulo) ,CursorArrow()})	
			
			cFilAnt := SM0->M0_CODFIL //-- Seta para a filial atual a variavel utilizada pela funcao xFilial()
			lMsHelpAuto := .F. //-- Seta variavel para forcar a exibicao dos HELPs na tela
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza variaveis da janela principal ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nAtuTotal := 0
			oMtTotal:nTotal := 5
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ LOG - Secao inicial ³          
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lFirst
				cTexto += STR0035+DtoC(Date())+STR0036+SubStr(Time(), 1, 5)+PULALINHA
				cTexto += PULALINHA
				cTexto += STR0037 +"GCTUPD37" +PULALINHA//"LOG do update " 
				lFirst := .F.
			EndIf
			cTexto += '======================'+PULALINHA
			cTexto += STR0038 + AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)
			cTexto += PULALINHA+PULALINHA
									
			oAtuTotal:cCaption := STR0040 +"SIX"//"Atualizando o arquivo "
			cTexto += GCTAtuSIX()
			oMtTotal:Set(++nAtuTotal)

			oAtuTotal:cCaption := STR0040 +"SX2"//"Atualizando o arquivo "
			cTexto += GCTAtuSX2()
			oMtTotal:Set(++nAtuTotal)

			oAtuTotal:cCaption := STR0040 +"SX3"//"Atualizando o arquivo "
			cTexto += GCTAtuSX3()
			oMtTotal:Set(++nAtuTotal)
			
			oAtuTotal:cCaption := STR0040 +"SX6"//"Atualizando o arquivo "
			cTexto += GCTAtuSX6()
			oMtTotal:Set(++nAtuTotal)
			
			oAtuTotal:cCaption := STR0040 +"SXB"//"Atualizando o arquivo "
			cTexto += GCTAtuSXB()
			oMtTotal:Set(++nAtuTotal)
						
			oAtuParc1:cCaption := STR0050//"Atualizando estrutura do banco de dados"
			
			If Len(aArqUpd) > 0
				nAtuParci := 0
				oMtParci:nTotal := Len(aArqUpd)
			EndIf
		
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				If !(aArqUpd[nX] $ cJaProc)
					oMtParci:Set(++nAtuParci)
					oAtuParc1:cCaption := STR0052+aArqUpd[nX]//"Atualizando estrutura física do arquivo "
					If Select(aArqUpd[nX])>0
						dbSelecTArea(aArqUpd[nX])
						dbCloseArea()
					EndIf
					X31UpdTable(aArqUpd[nX])
					If __GetX31Error()
						Alert(__GetX31Trace())
						cTexto += STR0053+aArqUpd[nX]+PULALINHA//"Falha ao atualizar estrutura física do arquivo "
					Else
						cJaProc += aArqUpd[nX]+"*"
					EndIf
				Else
					oMtParci:Set(++nAtuParci)
				EndIf
			Next nY
					
			oMtTotal:Set(++nAtuTotal)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                          
			//³ LOG - Secao referente a filial ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cTexto += STR0042 +AllTrim(SM0->M0_CODFIL+' - '+SM0->M0_FILIAL) +PULALINHA//"*Ajuste feito nas tabelas da filial"
			cTexto += PULALINHA
				
			MsgRun(STR0043+AllTrim(SM0->M0_CODIGO+'-'+SM0->M0_NOME),STR0033,{|| RpcClearEnv()})//"Aguarde... Finalizando Ambiente da Empresa "
		EndIf
	EndIf
Next nEmp

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe o LOG do ajuste ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cLogUpdate := cTexto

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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |AbreEmpre ºAutor  ³Microsiga           º Data ³  01/18/07   º±±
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
±±ºPrograma  |Concordo  ºAutor  ³Microsiga           º Data ³  01/18/07   º±±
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
±±ºPrograma  |GravaLog  ºAutor  ³Microsiga           º Data ³  01/26/07   º±±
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
		cFile := 'GCT37'+Right(CriaTrab(, .F.), 3)+'.LOG'
		Do While File(cFile)
			cFile := 'GCT37'+Right(CriaTrab(, .F.), 3)+'.LOG'
		EndDo
		nOcorr := 1
	ElseIf !(Upper(Right(cFile, 3))=='.LOG')	
		cFile += '.LOG'
		nOcorr := 2
	EndIf
	
	lRet := MemoWrite(cFile, cTexto)
	
	If nOcorr == 1
		Aviso('GCTUPD37', STR0045+cFile+STR0046, {'Ok'})//"Este LOG foi salvo automaticamente como "##" no diretorio dos SXs."
	ElseIf nOcorr == 2
		Aviso('GCTUPD37',STR0047+cFile+').', {'Ok'})//"A extencao '.LOG' foi adicionada ao arquivo, que foi salvo do diretorio escolhido ("
	EndIf
EndIf	

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³GCTAtuSX2 ³ Autor ³ Andre Anjos          	³ Data ³ 19/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria a tabela AGW						                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTAUPD37                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GCTAtuSX2()
Local cTexto  := ""
Local cPath   := ""

nAtuParci     	:= 0
oMtParci:nTotal := 1

dbSelectArea("SX2")
dbSetOrder(1)
dbGoTop()
cPath := SX2->X2_PATH
If !dbSeek("AGW")
	RecLock("SX2",.T.)
	Replace X2_CHAVE With "AGW"
	Replace X2_PATH  With cPath
	Replace X2_ARQUIVO With "AGW"+SM0->M0_CODIGO+"0"
	Replace X2_NOME With "Localizações Físicas"
	Replace X2_NOMESPA With "Localizaciones Físicas"
	Replace X2_NOMEENG With "Physical Locations"
	Replace X2_MODO With "E"
	Replace X2_UNICO With "AGW_FILIAL+AGW_CODFAB+AGW_LOJAFA+AGW_PRODUT+AGW_NUMSER+AGW_CONTRA"
	Replace X2_PYME With "S"
	Replace X2_MODULO With 28
	Replace X2_DISPLAY With "AGW_CODFAB+AGW_LOJAFA+AGW_PRODUT+AGW_NUMSER+AGW_CONTRA"
	MsUnLock()

	cTexto += STR0056 +"AGW" +PULALINHA
EndIf
oMtParci:Set(++nAtuParci)

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³GCTATUSX3 ³ Autor ³Andre Anjos			³ Data ³ 19/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria dicionario para a tabela SGI		                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CNTAUPD37                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GCTAtuSX3()
Local aSX3   	 := {}
Local aEstrut	 := {}
Local i      	 := 0    
Local j      	 := 0
Local cOrdem     := "01"
Local cTexto     := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSX3 com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut := {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL"}

//-- Campos na CNB
SX3->(dbSetOrder(1))
SX3->(dbSeek("CNC"))
SX3->(dbSkip(-1))
cOrdem := SX3->X3_ORDEM

SX3->(dbSetOrder(2))
If !SX3->(dbSeek("CNB_BASINS"))
	aAdd(aSx3,{"CNB",cOrdem,"CNB_BASINS","C",1,0,"Base Instal.","Base Instal.","Instal. Base","Base Instalada",;
				"Base Instalada","Installed Base","","Pertence('12') .And. CN200VlBas()",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),;
				"'2'","",1,Chr(254) + Chr(192),"","","S","N","A","R","","","1=Sim;2=Não","1=Si;2=No","1=Yes;2=No","",;
				"C200BIWhen('CNB_BASINS')","","","","S","",""})
				
	PutHelp("PCNB_BASINS",;
		{"Indica se o item da planilha irá","gerar base instalada no","módulo Gestão de Serviços."},;
		{"Indica si el ítem de la plantilla irá","generar base instalada en lo","módulo Gestión de Servicios."},;
		{"Define if this item of worksheet will","generate installed base at","Service Management module."},;
		.F.)
		
	cOrdem := Soma1(cOrdem)
EndIf
If !SX3->(dbSeek('CNB_GERBIN'))
	aAdd(aSx3,{"CNB",cOrdem,'CNB_GERBIN',"C",1,0,"Base Gerada","Base Gener.","Gener. Base","Base Gerada",;
				"Base Generada","Generated Base","","Pertence('12')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),;
				"'2'","",1,Chr(254) + Chr(192),"","","S","N","V","R","","","1=Sim;2=Não","1=Si;2=No","1=Yes;2=No","","","","","","S","",""})
				
	PutHelp("PCNB_GERBIN",;
		{"Indica se foi gerada base","instalada para este item."},;
		{"Indica se fue generada base","instalada para este ítem."},;
		{"Indicates it was generated","installed base for this item."},;
		.F.) 
		
	cOrdem := Soma1(cOrdem)        
EndIf
SX3->(dbSetOrder(2))
If !SX3->(dbSeek("CNB_TABPRC"))
	aAdd(aSx3,{"CNB",cOrdem,"CNB_TABPRC","C",3,0,"Tab. Preço","Tab. Precio","Price Tab.","Tabela de Preço",;
				"Tabla de Precio","Price Table","","ExistCpo('DA0')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),;
				"","DA0",1,Chr(254) + Chr(192),"","","S","N","A","R","","","","","","","C200BIWhen('CNB_TABPRC')",;
				"","","","S","",""})
				
	PutHelp("PCNB_TABPRC",;
		{"Tabela de preço para cálculo do","preço unitário que será","aplicado ao excedente."},;
		{"Tabla de precio para cálculo de lo","precio unitario que será","aplicado al excedente."},;
		{"Price table to calculate the","unit price that will be","applied to the overrun."},;
		.F.)
		
	cOrdem := Soma1(cOrdem)
EndIf

//-- Campos na CNE
SX3->(dbSetOrder(1))
SX3->(dbSeek("CNF"))
SX3->(dbSkip(-1))
cOrdem := SX3->X3_ORDEM

SX3->(dbSetOrder(2))
If !SX3->(dbSeek("CNE_TABPRC"))
	aAdd(aSx3,{"CNE",cOrdem,"CNE_TABPRC","C",3,0,"Tab. Preço","Tab. Precio","Price Tab.","Tabela de Preço",;
				"Tabla de Precio","Price Table","","ExistCpo('DA0')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),;
				"","DA0",1,Chr(254) + Chr(192),"","","S","N","V","R","","","","","","","","","","","S","",""})
				
	PutHelp("PCNE_TABPRC",;
		{"Tabela de preço para cálculo do","preço unitário que será","aplicado ao excedente."},;
		{"Tabla de precio para cálculo de lo","precio unitario que será","aplicado al excedente."},;
		{"Price table to calculate the","unit price that will be","applied to the overrun."},;
		.F.)
		
	cOrdem := Soma1(cOrdem)
EndIf
If !SX3->(dbSeek('CNE_EXCEDE'))
	aAdd(aSx3,{"CNE",cOrdem,'CNE_EXCEDE',"C",1,0,"Excedente","Excedente","Overrun","Excedente",;
				"Excedente","Overrun","","Pertence('12')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) +;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),"'2'","",1,;
				Chr(254) + Chr(192),"","","S","N","V","R","","","1=Sim;2=Não","1=Si;2=No","1=Yes;2=No","","","","","","S","",""})
				
	PutHelp("PCNE_EXCEDE",;
		{"Indica se o item da medição é","excedente contratual."},;
		{"Indica si el ítem de la medición","es excedente contractual."},;
		{"Indicates if the measurement item","it's a contract overrun."},;
		.F.) 
		
	cOrdem := Soma1(cOrdem)        
EndIf

//-- Campos da AGW
If !SX3->(dbSeek('AGW_FILIAL'))
	aAdd(aSX3,{'AGW','01','AGW_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal',;
				'Branch of the System','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) +;
				Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(254) + Chr(192),;
				'','','S','N','V','R','','','','','','','','','033','','S',"",""})
	
	PutHelp("PAGW_FILIAL",;
		{"Filial de controle do sistema."},;
		{"Sucursal de controle del sistema."},;
		{"System control branch."},;
		.F.) 
EndIf
If !SX3->(dbSeek('AGW_CONTRA'))
	aAdd(aSX3,{'AGW','02','AGW_CONTRA','C',15,0,'Contrato','Contracto','Contract','Contrato','Contracto','Contract','@!','AT110VlCtr()',;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','CN9',1,Chr(254) + Chr(192),'','','S','N','A','R',;
				'','','','','','','INCLUI','','','','S',"",""})

	PutHelp('PAGW_CONTRA',;
		{"Número do contrato para o qual está"," registrada a localização física."},;
		{"Número del contrato para lo cual","está registrada la localización física."},;
		{"Contract number which is","use in this physical location."},;
		.F.) 
EndIf
If !SX3->(dbSeek('AGW_PLANIL'))
	aAdd(aSX3,{'AGW','03','AGW_PLANIL','C',6,0,'Planilha','Plantilla','Worksheer','Numero da Planilha','Numero de la Plantilla',;
				'Worksheer Number','@!','AT110VlPla()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) +;
				Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','CNBAGW',1,Chr(254) + Chr(192),;
				'','','S','N','A','R','','','','','','','INCLUI .And. !Empty(M->AGW_CONTRA)','','','','S',"",""})

	PutHelp('PAGW_PLANIL',;
		{"Número da planilha de contrato para a","qual está registrada a localização","física."},;
		{"Número de la plantilla del","contracto."},;
		{"Contract worksheet number"},;
		.F.) 
EndIf
If !SX3->(dbSeek('AGW_ITEM'))
	aAdd(aSX3,{'AGW','04','AGW_ITEM','C',3,0,'Item','Item','Item','Item da Planilha','Item de la Plantilla','Worksheet Number',;
				'@!','AT110VlPla()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) +;
				Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(254) + Chr(192),'','','S','N','A','R',;
				'','','','','','','INCLUI .And. !Empty(M->AGW_PLANIL)','','','','S',"",""})

	PutHelp('PAGW_ITEM',;
		{"Item da planilha de contrato para o","qual esta registrada a localização","física."},;
		{"Determina el número del contrato para lo","cual está registrada la localización","física."},;
		{"Worksheet item to which is registered","the physical location."},;
		.F.) 
EndIf
If !SX3->(dbSeek('AGW_CLIENT'))
	aAdd(aSX3,{'AGW','05','AGW_CLIENT','C',6,0,'Cliente','Cliente','Customer','Cliente','Cliente','Customer','@!','ExistCpo("SA1",M->AGW_CLIENT+M->AGW_LOJA,,,,!EMPTY(M->AGW_LOJA))',;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','SA1',1,Chr(254) + Chr(192),'','','S','S','A','R',;
				'€','','','','','','Empty(M->AGW_CONTRA)','','','','S',"",""})

	PutHelp("PAGW_CLIENT",;
		{"Código do cliente em posse do","equipamento."},;
		{"Código del cliente en posesión","de lo equipamiento."},;
		{"Customer's code in equipment","possession."},;
		.F.) 
EndIf
If !SX3->(dbSeek('AGW_LOJA'))
	aAdd(aSX3,{'AGW','06','AGW_LOJA','C',2,0,'Loja','Tienda','Unit','Loja do Cliente','Tienda del Cliente',"Customer's Unit",'@!','ExistCpo("SA1",M->AGW_CLIENT+M->AGW_LOJA)',;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(254) + Chr(192),'','','S','S','A','R',;
				'€','','','','','','Empty(M->AGW_CONTRA)','','','','S',"",""})

	PutHelp('PGW_LOJA',;
		{"Loja do cliente em posse do","equipamento."},;
		{"Tienda del cliente en posesión","de lo equipamiento."},;
		{"Customer's unit in equipment","possession."},;
		.F.) 
EndIf
If !SX3->(dbSeek('AGW_PRODUT'))
	aAdd(aSX3,{'AGW','07','AGW_PRODUT','C',15,0,'Produto','Producto','Product','Produto','Producto','Product','@!','AT110VlPrd()',;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','SB1',1,Chr(254) + Chr(192),'','','S','S','A','R',;
				'€','','','','','','Empty(M->AGW_CONTRA)','','','','S',"",""})

	PutHelp('PAGW_PRODUT',;
		{"Código do produto/equipamento que está","nesta localização física."},;
		{"Código del producto/equipamiento que está","en esta localización física."},;
		{"Product/Equipment code that which is","in this physical location."},;
		.F.) 
EndIf
If !SX3->(dbSeek('AGW_DESCRI'))
	aAdd(aSX3,{'AGW','08','AGW_DESCRI','C',30,0,'Descrição','Descripción','Description','Descrição','Descripción','Description',;
				'@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) +;
				 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'If(!INCLUI,Posicione("SB1",1,xFilial("SB1")+AGW->AGW_PRODUT,"B1_DESC"),"")','',1,Chr(254) + Chr(192),'','',;
				 'S','N','V','V','','','','','','','','','','','S',"",""})

	PutHelp('PAGW_DESCRI',;
		{"Descrição do produto/equipamento desta","localização física."},;
		{"Descripción del producto/equipamiento","de esta localización física."},;
		{"Product/Equipment description which is","in this physical location."},;
		.F.) 
EndIf
If !SX3->(dbSeek('AGW_NUMSER'))
	aAdd(aSX3,{'AGW','09','AGW_NUMSER','C',20,0,'Número Série','Número Serie','Serial Num.','Número Série','Número Serie',;
				'Serial Number','@!','AT110VlSer()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) +;
				Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','AA3_01',1,	Chr(254) + Chr(192),;
				'','','S','S','A','R','€','','','','','','INCLUI','','','','S',"",""})

	PutHelp('PAGW_NUMSER',;
		{"Número de série do produto/equipamento","desta localização física."},;
		{"Número de serie del producto/equipamiento","de esta localización física."},;
		{"Product/Equipment serial number which is"," in this physical location."},;
		.F.) 
EndIf
If !SX3->(dbSeek('AGW_ENDERE'))
	aAdd(aSX3,{'AGW','10','AGW_ENDERE','C',40,0,'Endereço','Dirección','Address','Endereço','Dirección','Address','@!','',;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(254) + Chr(192),'','','S','S','A','R','€',;
				'','','','','','','','','','S',"",""})

	PutHelp('PAGW_ENDERE',;
		{"Endereço no qual o produto/equipamento","foi/será instalado."},;
		{"Dirección en lo cual el producto/","equipamiento fue/será instalado."},;
		{"Address where the product/equipment","was/will be installed."},;
		.F.) 
EndIf
If !SX3->(dbSeek('AGW_BAIRRO'))
	aAdd(aSX3,{'AGW','11','AGW_BAIRRO','C',30,0,'Bairro','Barrio','Neighborhood','Bairro','Barrio','Neighborhood','@!','',;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(254) + Chr(192),'','','S','N','A','R',;
				'','','','','','','','','','','S',"",""})

	PutHelp('PAGW_BAIRRO',;
		{"Bairro no qual o produto/equipamento","foi/será instalado."},;
		{"Barrio en lo cual el producto/","equipamiento fue/será instalado."},;
		{"Neighborhood where the product/equipment","was/will be installed."},;
		.F.) 
EndIf
If !SX3->(dbSeek('AGW_MUN'))
	aAdd(aSX3,{'AGW','12','AGW_MUN','C',30,0,'Município','Municipio','City','Município','Municipio','City','@!','',;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(254) + Chr(192),'','','S','N','A','R',;
				'','','','','','','','','','','S',"",""})

	PutHelp('PAGW_MUN',;
		{"Município no qual o produto/equipamento","foi/será instalado."},;
		{"Municipio en lo cual el producto/","equipamiento fue/será instalado."},;
		{"City where the product/equipment","was/will be installed."},;
		.F.) 
EndIf
If !SX3->(dbSeek('AGW_EST'))
	aAdd(aSX3,{'AGW','13','AGW_EST','C',2,0,'Estado','Provincia','State','Estado','Provincia','State','@!','ExistCpo("SX5","12"+M->AGW_EST)',;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','12',1,Chr(254) + Chr(192),'','','S','N','A','R',;
				'','','','','','','','','','','S',"",""})

	PutHelp('PAGW_EST',;
		{"Estado no qual o produto/equipamento","foi/será instalado."},;
		{"Provincia en lo cual el producto/","equipamiento fue/será instalado."},;
		{"State where the product/equipment","was/will be installed."},;
		.F.) 
EndIf
If !SX3->(dbSeek('AGW_CEP'))
	aAdd(aSX3,{'AGW','14','AGW_CEP','C',8,0,'CEP','CP','Zip Code','Cod. Enderecamento Postal','Cod. Dirección Postal','Zip Code',;
				'@R 99999-999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) +;
				Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(254) + Chr(192),'','',;
				'S','N','A','R','','','','','','','','','','','S',"",""})

	PutHelp('PAGW_CEP',;
		{"CEP no qual o produto/equipamento","foi/será instalado."},;
		{"CP en lo cual el producto/","equipamiento fue/será instalado."},;
		{"Zip where the product/equipment","was/will be installed."},;
		.F.) 
EndIf
If !SX3->(dbSeek('AGW_SETOR'))
	aAdd(aSX3,{'AGW','15','AGW_SETOR','C',20,0,'Setor','Sector','Sector','Setor','Sector','Sector','@!','',;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(254) + Chr(192),'','','S','S','A','R',;
				'','','','','','','','','','','S',"",""})

	PutHelp('PAGW_SETOR',;
		{"Setor no qual o produto/equipamento","foi/será instalado."},;
		{"Sector en lo cual el producto/","equipamiento fue/será instalado."},;
		{"Sector where the product/equipment","was/will be installed."},;
		.F.) 
EndIf
If !SX3->(dbSeek('AGW_DDD'))
	aAdd(aSX3,{'AGW','16','AGW_DDD','C',3,0,'DDD','DDN','DDD','Código do DDD','Codigo del DDN','DDD Code','@!','',;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(254) + Chr(192),'','','S','N','A','R',;
				'','','','','','','','','','','S',"",""})

	PutHelp('PAGW_DDD',;
		{"DDD no qual o produto/equipamento","foi/será instalado."},;
		{"DDN en lo cual el producto/","equipamiento fue/será instalado."},;
		{"DDD where the product/equipment","was/will be installed."},;
		.F.) 
EndIf
If !SX3->(dbSeek('AGW_TELEFO'))
	aAdd(aSX3,{'AGW','17','AGW_TELEFO','C',20,0,'Telefone','Telefono','Phone','Telefone','Telefono','Phone','@!','',;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(192),'','','S','N','A','R',;
				'','','','','','','','','','','S',"",""})

	PutHelp('PAGW_TELEFO',;
		{"Telefone no qual o produto/equipamento","foi/será instalado."},;
		{"Telefono en lo cual el producto/","equipamiento fue/será instalado."},;
		{"Phone where the product/equipment","was/will be installed."},;
		.F.) 
EndIf
If !SX3->(dbSeek('AGW_CONTAT'))
	aAdd(aSX3,{'AGW','18','AGW_CONTAT','C',15,0,'Responsável','Responsable','Responsible','Responsável','Responsable','Responsible','@!','',;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(254) + Chr(192),'','','S','S','A','R',;
				'','','','','','','','','','','S',"",""})

	PutHelp('PAGW_CONTAT',;
		{"Nome do responsável pela base","instalada."},;
		{"Nombre del responsable por la base","instalada."},;
		{"Responsible name for installed"," base."},;
		.F.) 
EndIf
If !SX3->(dbSeek('AGW_EMAIL'))
	aAdd(aSX3,{'AGW','19','AGW_EMAIL','C',50,0,'E-mail','E-mail','E-mail','E-mail','E-mail','E-mail','','',;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(254) + Chr(192),'','','S','N','A','R',;
				'','','','','','','','','','','S',"",""})

	PutHelp('PAGW_EMAIL',;
		{"E-mail do responsável pela base","instalada."},;
		{"E-mail del responsable por la base","instalada."},;
		{"Responsible e-mail for installed base"},;
		.F.) 
EndIf
If !SX3->(dbSeek('AGW_CODFAB'))
	aAdd(aSX3,{'AGW','20','AGW_CODFAB','C',6,0,'Fabricante','Fabricante','Manufacturer','Fabricante','Fabricante','Manufacturer','@!','ExistCpo("SA1",M->AGW_CODFAB+RTRIM(M->AGW_LOJAFA),,,,!EMPTY(M->AGW_LOJAFA))',;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','SA1',1,Chr(254) + Chr(192),'','','S','N','A','R',;
				'','','','','','','','','','','S',"",""})

	PutHelp('PAGW_CODFAB',;
		{"Código do fabricante do produto/","equipamento."},;
		{"Código del fabricante de lo","producto/equipamiento."},;
		{"Product/Equipment's manufacturer code."},;
		.F.) 
EndIf
If !SX3->(dbSeek('AGW_LOJAFA'))
	aAdd(aSX3,{'AGW','21','AGW_LOJAFA','C',2,0,'Loja Fabric.','Tienda Fabr.','Manuf. Unit','Loja do Fabricante','Tienda del Fabricante','Manufaturer Unit','@!','ExistCpo("SA1",M->AGW_CODFAB+M->AGW_LOJAFA)',;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(254) + Chr(192),'','','S','N','A','R',;
				'','','','','','','','','','','S',"",""})

	PutHelp('PAGW_LOJAFA',;
		{"Loja do fabricante do produto/equipamento."},;
		{"Tienda del fabricante de lo","producto/equipamiento."},;
		{"Product/Equipment's manufacturer unit."},;
		.F.) 
EndIf

PutHelp("SCNTEC_01",;
	{"Cadastre a localização física do item."},;
	{"Dé de alta la localización física del ítem."},;
	{"Archive the physical location of the item"},;
	.F.)
	
PutHelp("PCNTEC_02",;
	{"Quantidade inválida para geração de base","instalada."},;
	{"Cantidad inválida para generación de base","instalada."},;
	{"Invalid quantity to generate installed","base."},;
	.F.)

PutHelp("SCNTEC_02",;
	{"A quantidade deve ser unitária."},;
	{"La cantidad debe ser unitaria."},;
	{"Quantity must be unit."},;
	.F.)
	
PutHelp("PCNTEC_03",;
	{"O parâmetro MV_OCORROS está configurado","incorretamente."},;
	{"El parámetro MV_OCORROS está configurado","incorrectamente."},;
	{"The parameter MV_OCORROS is set incorrectly."},;
	.F.)

PutHelp("SCNTEC_03",;
	{"Preencha o parâmetro com o cód. da","ocorrência para geração de OS ","da base instalada."},;
	{"Llene el parámetro con el cód. de la ","ocurrencia para generación de OS de","la base instalada."},;
	{"Fill the parameter with the occurrence","code to generate the installed","base SO."},;
	.F.)
	
PutHelp("PAT110_01",;
	{"Este produto/eqto está localizado em","outro cliente com contrato em","andamento."},;
	{"Este producto/eqto está localizado en","otro cliente con contrato en","marcha."},;
	{"This product/equip is located into","another client with an","in progress contract."},;
	.F.)

PutHelp("SAT110_01",;
	{"Apenas um contrato poderá utilizar","um determinado produto/eqto."},;
	{"Sólo un contrato podrá utilizar","un determinado producto/eqto."},;
	{"Only one contract may use a","particular product/equip."},;
	.F.)
	
PutHelp("PCNTA120_13",;
	{"Esta opção está disponível apenas para","medições encerradas."},;
	{"This option is avaiable only for","finished measurements."},;
	{"Esta opción está disponible sólo para"," mediciones concluidas."},;
	.F.)

PutHelp("SCNTA120_13",;
	{'Para medições em aberto, altere e acione","o botão "Excedente".'},;
	{'For open measurements, alter and hit the","button "Surplus".'},;
	{'Para mediciones en abierto, altere y","accione el botón "Excedente".'},;
	.F.)
	
nAtuParci := 0
oMtParci:nTotal := Len(aSX3)

For i:= 1 To Len(aSX3)
	oAtuParc1:cCaption := STR0054 + aSX3[i,1]//"Atualizando a estrutura do arquivo "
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
	If aScan(aArqUpd,{|x| x == aSX3[i,1]}) == 0
		aAdd(aArqUpd,aSX3[i,1])
		cTexto += STR0051 +aSX3[i,1] + PULALINHA //"Atualizada a estrutura física do arquivo "
	EndIf
	oMtParci:Set(++nAtuParci); SysRefresh()
Next i

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ GCTAtuSIX 	º Autor ³ Microsiga          º Data ³  19/04/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de atualizacao do arquivo de indices.			      	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ CNTAUPD37										     		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GCTAtuSIX()
Local aEstrut   := {}
Local aSIX      := {}
Local nI        := 0
Local nJ        := 0
Local cTexto    := ""

dbSelectArea("SIX")
dbSetOrder(1)

aEstrut := {'INDICE','ORDEM','CHAVE','DESCRICAO','DESCSPA','DESCENG','PROPRI','F3','NICKNAME','SHOWPESQ'}

If !dbSeek("AGW1")
	aAdd(aSIX,{'AGW','1','AGW_FILIAL+AGW_NUMSER+AGW_CONTRA+AGW_PRODUT+AGW_CODFAB+AGW_LOJAFA',;
				'Número Serie + Contrato + Produto + Fabricante + Loja Fabric.',;
				'Número Serie + Contracto + Producto + Fabricante + Tienda Fabr.',;
				'Serial Num. + Contract + Product + Manufacturer + Unit Manuf.','S','','','S'} )
EndIf
If !dbSeek("AGW2")
	aAdd(aSIX,{'AGW','2','AGW_FILIAL+AGW_CONTRA+AGW_PLANIL+AGW_ITEM','Contrato + Planilha + Item',;
				'Contracto + Plantilla + Item','Contract + Worksheet + Item','S','','','S'} )
EndIf
If !dbSeek("AGW3")
	aAdd(aSIX,{'AGW','3','AGW_FILIAL+AGW_CLIENT+AGW_LOJA+AGW_PRODUT+AGW_NUMSER','Cliente + Loja + Produto + Número Série',;
				'Cliente + Tienda + Producto + Número Serie','Customer + Unit + Product + Serial Num.','S','','','S'} )
EndIf
If !dbSeek("AGW4")
	aAdd(aSIX,{'AGW','4','AGW_FILIAL+AGW_CODFAB+AGW_LOJAFA+AGW_PRODUT+AGW_NUMSER','Fabricante + Loja Fabric. + Produto + Número Série',;
				'Fabricante + Tienda Fabr. + Producto + Número Serie','Manufacturer + Manuf. Unit + Product + Serial Num.','S','','','S'} )
EndIf

nAtuParci := 0
oMtParci:nTotal := Len(aSIX)

For nI := 1 To Len(aSIX)
	oAtuParc1:cCaption := STR0058 +aSIX[nI,2] +STR0059 +aSIX[nI,1]

	RecLock("SIX",.T.)
	For nJ := 1 To Len(aSIX[nI])		
		If FieldPos(aEstrut[nJ]) > 0
			FieldPut(FieldPos(aEstrut[nJ]),aSIX[nI,nJ])
		EndIf
	Next nJ
	MsUnLock()
	
	If aScan(aArqUpd,{|x| x == aSIX[nI,1]}) == 0
		aAdd(aArqUpd,aSIX[nI,1])
	EndIf
	
	cTexto += STR0060 +aSIX[nI,2] +STR0061 +aSIX[nI,1] +CRLF
	oMtParci:Set(++nAtuParci); SysRefresh()
Next nI

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ GCTAtuSX6 	º Autor ³ Microsiga          º Data ³  19/04/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de criacao de parametros.						      	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ CNTAUPD37											   		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GCTAtuSX6()
Local aEstrut   := {}
Local aSX6      := {}
Local nI        := 0
Local nJ        := 0
Local cTexto    := ""

dbSelectArea("SX6")
dbSetOrder(1)

aEstrut := {'X6_VAR','X6_TIPO','X6_DESCRIC','X6_DSCSPA','X6_DSCENG','X6_DESC1','X6_DSCSPA1','X6_DSCENG1','X6_DESC2','X6_DSCSPA2','X6_DSCENG2','X6_CONTEUD','X6_CONTSPA','X6_CONTENG','X6_PROPRI','X6_PYME','X6_DEFPOR','X6_DEFSPA','X6_DEFENG'}

If !dbSeek(Space(FWSizeFilial())+'MV_CNINTFS')
	aAdd(aSX6,{'MV_CNINTFS','L','Indica se está ativa a integração entre os módulos',;
				'Indica se está activa la integración entre los','Indicates if the integration between the modules',;
				'Gestão de Contratos e Gestão de Serviços.','módulos Gestión de Contratos y Gestión de Servicios.',;
				'Contract Management and Service Management is active.','','','','F','F','F','S','S','F','F','F'})
EndIf
If !dbSeek(Space(FWSizeFilial())+'MV_OCORROS')
	aAdd(aSX6,{'MV_OCORROS','C','Código da ocorrência para geração de ordem de',;
				'Código de la ocurrencia para generación de orden','Occurrence code to generate the service order',;
				'serviço automaticamente na integração entre os','de servicio automáticamente en la integración',;
				'automatically in Contract Managment and','módulos Gestão de Contratos e Gestão de Serviços.',;
				'entre los módulos GCT y Gestión de Servicios.','Service Management module integration.','','','','S','S','','',''})
EndIf
If !dbSeek(Space(FWSizeFilial())+'MV_CNBTEXC')
	aAdd(aSX6,{'MV_CNBTEXC','C','Indica se permite o faturamento de excedentes na',;
				'Indica se permite la facturación de excedentes en','Indicates if allow the billing of overruns at',;
				'medição de contrato.','la medición de contracto.','contract measurement.','','','','N','N','N','S','S','N','N','N'})

Else 
	RecLock("SX6",.F.)
	X6_VALID := ""
    SX6->(MsUnLock())
EndIf

nAtuParci := 0
oMtParci:nTotal := Len(aSX6)

For nI := 1 To Len(aSX6)
	oAtuParc1:cCaption := STR0062 +aSX6[nI,1]

	RecLock("SX6",.T.)
	For nJ := 1 To Len(aSX6[nI])		
		If FieldPos(aEstrut[nJ]) > 0
			FieldPut(FieldPos(aEstrut[nJ]),aSX6[nI,nJ])
		EndIf
	Next nJ
	MsUnLock()
	cTexto += STR0063 +aSX6[nI,1] +CRLF
	oMtParci:Set(++nAtuParci); SysRefresh()
Next nI

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ GCTAtuSXB 	º Autor ³ Microsiga          º Data ³  19/04/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de criacao de parametros.						      	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ CNTAUPD37											   		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GCTAtuSXB()
Local aEstrut   := {}
Local aSXB      := {}
Local nI        := 0
Local nJ        := 0
Local cTexto    := ""
Local cJaProc   := ""

dbSelectArea("SXB")
dbSetOrder(1)

aEstrut := {'XB_ALIAS','XB_TIPO','XB_SEQ','XB_COLUNA','XB_DESCRI','XB_DESCSPA','XB_DESCENG','XB_CONTEM'}

If !dbSeek("CNBAGW")
	aAdd(aSXB,{"CNBAGW",'1','01','DB','Planilhas para TEC','Plantillas para TEC','Worksheet for TEC','CNB'})
	aAdd(aSXB,{"CNBAGW",'2','01','01','Nr Contrato + Revisa','Nr Contrato + Revisi','Contract Nbr + Revie',''})
	aAdd(aSXB,{"CNBAGW",'4','01','01','Nr Planilha','Nr Plantilla','Works. Nr','CNB_NUMERO'})
	aAdd(aSXB,{"CNBAGW",'4','01','02','Nr do Item','Nr del Item','Item Number','CNB_ITEM'})
	aAdd(aSXB,{"CNBAGW",'4','01','03','Produto','Producto','Product','CNB_PRODUT'})
	aAdd(aSXB,{"CNBAGW",'5','01','','','','','CNB_NUMERO'})
	aAdd(aSXB,{"CNBAGW",'5','02','','','','','CNB_ITEM'})
	aAdd(aSXB,{"CNBAGW",'6','01','','','','','CNB_CONTRA == M->AGW_CONTRA .And. CNB_REVISA == Posicione("CN9",1,xFilial("CN9")+M->AGW_CONTRA,"CN9_REVATU")'})
EndIf

If !dbSeek("AA3_01")
	aAdd(aSXB,{'AA3_01','1','01','DB','Número Serie B.Inst.','Numero Serie B.Inst.','Numero Serie B.Inst.','AA3'})
	aAdd(aSXB,{'AA3_01','2','01','06','Nr.Serie','Num. Serie','Serial Numb.',''})
	aAdd(aSXB,{'AA3_01','4','01','01','Nr.Serie','Num. Serie','Serial Numb.','AA3_NUMSER'})
	aAdd(aSXB,{'AA3_01','4','01','02','Produto/Eqto','Produc/Equi.','Prod/Equip','AA3_CODPRO'})
	aAdd(aSXB,{'AA3_01','4','01','03','Cod. Cliente','Cliente','Customer','AA3_CODCLI'})
	aAdd(aSXB,{'AA3_01','4','01','04','Loja','Tienda','Unit','AA3_LOJA'})
	aAdd(aSXB,{'AA3_01','5','01','','','','','AA3->AA3_NUMSER'})
EndIf

If !dbSeek("AA3_02")
	aAdd(aSXB,{'AA3_02','1','01','DB','Cliente x Eqpto','Cliente vs. Equipo','Customer x Equipment','AA3'})
	aAdd(aSXB,{'AA3_02','2','01','01','Cliente/Prod./N.Ser.','Cliente/Prod./N.Ser.','Cust./Prod./Sr.Inv.',''})
	aAdd(aSXB,{'AA3_02','2','02','03','Cliente/Modelo/N.Ser','Cliente/Modelo/N.Ser','Cust./Mod./Ser.No.',''})
	aAdd(aSXB,{'AA3_02','2','03','06','Nr.Serie','Nro. Serie','Series No.',''})
	aAdd(aSXB,{'AA3_02','2','04','07','Plaqueta','Plaqueta','Plate',''})
	aAdd(aSXB,{'AA3_02','4','01','01','Cliente/Loja','Cliente/Tienda','Customer/Unit','AA3_CODCLI+AA3_LOJA'})
	aAdd(aSXB,{'AA3_02','4','01','02','Produto','Producto','Product','AA3_CODPRO'})
	aAdd(aSXB,{'AA3_02','4','01','03','Nr.Serie','Nro. Serie','Serial Numb.','AA3_NUMSER'})
	aAdd(aSXB,{'AA3_02','4','01','04','Modelo','Modelo','Model','AA3_MODELO'})
	aAdd(aSXB,{'AA3_02','4','01','05','Fabricante','Fabricante','Manufacturer','AA3_FORNEC+AA3_LOJAFO'})
	aAdd(aSXB,{'AA3_02','4','02','06','Cliente/Loja','Cliente/Tienda','Customer/Unit','AA3_CODCLI+AA3_LOJA'})
	aAdd(aSXB,{'AA3_02','4','02','07','Produto','Producto','Product','AA3_CODPRO'})
	aAdd(aSXB,{'AA3_02','4','02','08','Nr.Serie','Nro. Serie','Serial Numb.','AA3_NUMSER'})
	aAdd(aSXB,{'AA3_02','4','02','09','Modelo','Modelo','Model','AA3_MODELO'})
	aAdd(aSXB,{'AA3_02','4','02','10','Fabricante','Fabricante','Manufacturer','AA3_FORNEC+AA3_LOJAFO'})
	aAdd(aSXB,{'AA3_02','4','03','11','Cliente/Loja','Cliente/Tienda','Customer/Unit','AA3_CODCLI+AA3_LOJA'})
	aAdd(aSXB,{'AA3_02','4','03','12','Produto','Producto','Product','AA3_CODPRO'})
	aAdd(aSXB,{'AA3_02','4','03','13','Nr.Serie','Num. Serie','Serial Numb.','AA3_NUMSER'})
	aAdd(aSXB,{'AA3_02','4','03','14','Modelo','Modelo','Model','AA3_MODELO'})
	aAdd(aSXB,{'AA3_02','4','03','15','Fabricante','Fabricante','Manufacturer','AA3_FORNEC+AA3_LOJAFO'})
	aAdd(aSXB,{'AA3_02','4','04','16','Cliente/Loja','Cliente/Tienda','Customer/Unit','AA3_CODCLI+AA3_LOJA'})
	aAdd(aSXB,{'AA3_02','4','04','17','Produto','Producto','Product','AA3_CODPRO'})
	aAdd(aSXB,{'AA3_02','4','04','18','Nr.Serie','Nro. Serie','Serial Numb.','AA3_NUMSER'})
	aAdd(aSXB,{'AA3_02','4','04','19','Modelo','Modelo','Model','AA3_MODELO'})
	aAdd(aSXB,{'AA3_02','4','04','20','Fabricante','Fabricante','Manufacturer','AA3_FORNEC+AA3_LOJAFO'})
	aAdd(aSXB,{'AA3_02','5','01','','','','','AA3->AA3_CODPRO'})
	aAdd(aSXB,{'AA3_02','5','02','','','','','AA3->AA3_NUMSER'})
	aAdd(aSXB,{'AA3_02','6','01','','','','','AA3->AA3_CODPRO == oGetDados:aCols[oGetDados:nAt,nPosiProd]'})
EndIf

nAtuParci := 0
oMtParci:nTotal := Len(aSXB)

For nI := 1 To Len(aSXB)
	oAtuParc1:cCaption := STR0064 +aSXB[nI,1]

	RecLock("SXB",.T.)
	For nJ := 1 To Len(aSXB[nI])		
		If FieldPos(aEstrut[nJ]) > 0
			FieldPut(FieldPos(aEstrut[nJ]),aSXB[nI,nJ])
		EndIf
	Next nJ
	MsUnLock()
	If !(aSXB[nI,1] $ cJaProc)
		cTexto  += STR0065 +aSXB[nI,1] +CRLF
		cJaProc += aSXB[nI,1] +"/"
	EndIf
	oMtParci:Set(++nAtuParci); SysRefresh()
Next nI

Return cTexto