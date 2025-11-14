#INCLUDE 'PROTHEUS.CH'
#INCLUDE "TBICONN.CH"
#INCLUDE "FILEIO.CH" 
#INCLUDE "UPDCOM09.CH"                   
#DEFINE PULALINHA CHR(13)+CHR(10)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    |UPDCOM09  ³ Autor ³Julio C.Guerato	    ³ Data ³ 02/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Update para implementacao de campos Ref.Central de Compras ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACOM													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UPDCOM09()
Local lGravouLog := .F.
Local oOk        := LoadBitmap( GetResources(), "LBOK" )
Local oNOk       := LoadBitmap( GetResources(), "LBNO" )
Local oList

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

#IFNDEF TOP
	Alert(STR0060) //"UPDCOM09 - Não e permitido executar este update em ambiente CodeBase."
	Return Nil
#ENDIF

cApresenta := STR0005+PULALINHA //A rotina de atualização irá criar os campos e parâmetros necessários para a utilização do novo processo referente a remessa para beneficiamento em ordens de produção.

cTerAceite := STR0006+PULALINHA //Antes de iniciar a atualização, você deve ler e aceitar os termos e as condições a seguir. Após aceitá-los, você pode prosseguir com a atualização.
cTerAceite += PULALINHA
cTerAceite += STR0007+PULALINHA//"ATENÇÃO:"
cTerAceite += PULALINHA
cTerAceite += STR0008+PULALINHA//Este update tem como objetivo criar os campos "PV Benefic." (D4_NUMPVBN), "Item PV BN" (D4_ITEPVBN) e o parâmetro MV_EMPBN.
cTerAceite += PULALINHA
cTerAceite += STR0009+PULALINHA//Estes novos atributos a serem criados no dicionário irão permitir a utilização do novo processo de remessa para beneficiamento em ordens de produção que se resume basicamente na geração de empenhos para produtos do tipo BN e na vinculação de PV's a Empenhos.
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
±±³Funcao    ³AjustaTabs³ Autor ³Julio C.Guerato	    ³ Data ³02/10/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao principal do UPD						              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDCOM09                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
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
Private cModulo    := 'PCP'
Private lMsFinalAut:= .F.
Private nModulo    := 02 //-- SIGACOM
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
			oMtTotal:nTotal := 3
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ LOG - Secao inicial ³          
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lFirst
				cTexto += STR0035+DtoC(Date())+STR0036+SubStr(Time(), 1, 5)+PULALINHA
				cTexto += PULALINHA
				cTexto += STR0037 +"UPDCOM09" +PULALINHA//"LOG do update " 
				lFirst := .F.
			EndIf
			cTexto += '======================'+PULALINHA
			cTexto += STR0038 + AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)
			cTexto += PULALINHA+PULALINHA
			cTexto += STR0039
			cTexto += PULALINHA+PULALINHA
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                          
			//³ Atualizando o arquivo SX2 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := STR0040 +"SX2"
			cTexto += UPDAtuSX2()
			oMtTotal:Set(++nAtuTotal)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                          
			//³ Atualizando o arquivo SIX ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := STR0040 +"SIX"
			cTexto += UPDAtuSIX()
			oMtTotal:Set(++nAtuTotal)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                          
			//³ Atualizando o arquivo SX3 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := STR0040 +"SX3"
			cTexto += UPDAtuSX3()
			oMtTotal:Set(++nAtuTotal)		
						                        
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                          
			//³ Atualizando Estrutura do Banco de Dados ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuParc1:cCaption := STR0050
			
			If Len(aArqUpd) > 0
				nAtuParci := 0
				oMtParci:nTotal := 1
			EndIf
		
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				If !(aArqUpd[nX] $ cJaProc)
					If nX == 1
						cTexto += STR0051//"Atualizada a estrutura física dos arquivos:"
					EndIf
					oMtParci:Set(++nAtuParci)
					oAtuParc1:cCaption := STR0052+aArqUpd[nX]//"Atualizando estrutura física do arquivo "  
					cTexto += aArqUpd[nX]+PULALINHA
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
				EndIf
			Next nY
					
			oMtTotal:Set(++nAtuTotal)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                          
			//³ Atualizando o arquivo SX6 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := STR0040 +"SX6"
			cTexto += UPDAtuSX6()
			oMtTotal:Set(++nAtuTotal)		
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                          
			//³ Atualizando o arquivo SXB ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oAtuTotal:cCaption := STR0040 +"SXB"
			cTexto += UPDAtuSXB()
			oMtTotal:Set(++nAtuTotal)		

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                          
			//³ LOG - Secao referente a filial ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cTexto += STR0042 +AllTrim(SM0->M0_CODFIL+' - '+SM0->M0_FILIAL) +PULALINHA//"*Ajuste feito nas tabelas da filial"
			cTexto += PULALINHA
				
			MsgRun(STR0043+AllTrim(SM0->M0_CODIGO+'-'+SM0->M0_NOME),STR0033,{|| RpcClearEnv()})//"Aguarde... Finalizando Ambiente da Empresa "
		EndIf
	EndIf
	aArqUpd:={}
	cJaProc:=""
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
±±ºPrograma  |GravaLog  ºAutor  ³Microsiga           º Data ³  26/01/07   º±±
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
		cFile := 'COM09'+Right(CriaTrab(, .F.), 3)+'.LOG'
		Do While File(cFile)
			cFile := 'COM09'+Right(CriaTrab(, .F.), 3)+'.LOG'
		EndDo
		nOcorr := 1
	ElseIf !(Upper(Right(cFile, 3))=='.LOG')	
		cFile += '.LOG'
		nOcorr := 2
	EndIf
	
	lRet := MemoWrite(cFile, cTexto)
	
	If nOcorr == 1
		Aviso('UPDCOM09', STR0045+cFile+STR0046, {'Ok'})//"Este LOG foi salvo automaticamente como "##" no diretorio dos SXs."
	ElseIf nOcorr == 2
		Aviso('UPDCOM09',STR0047+cFile+').', {'Ok'})//"A extencao '.LOG' foi adicionada ao arquivo, que foi salvo do diretorio escolhido ("
	EndIf
EndIf	

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDAtuSX2 ³ Autor ³ Julio C.Guerato      	³ Data ³ 02/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria a tabela no SX2						                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UPDAtuSX2()
Local cTexto  := ""
Local cPath   := ""

nAtuParci     	:= 0
oMtParci:nTotal := 1

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("SD1")
cPath := SX2->X2_PATH
If !dbSeek("SDP")
	RecLock("SX2",.T.)
	Replace X2_CHAVE With "SDP"
	Replace X2_PATH  With cPath
	Replace X2_ARQUIVO With "SDP"+SM0->M0_CODIGO+"0"
	Replace X2_NOME With "Previsão Entr.Pedido Compra"
	Replace X2_MODO With "C"
	Replace X2_UNICO With "DP_FILIAL+DP_FILCEN+DP_FILNEC+DP_PEDCEN+DP_ITPCCN"
	Replace X2_PYME With "N"
	Replace X2_MODULO With 2
	Replace X2_DISPLAY With "DP_FILIAL+DP_FILCEN+DP_FILNEC+DP_PEDCEN+DP_ITPCCN"
	MsUnLock()

	cTexto += STR0056 +"SDP" +PULALINHA
EndIf
oMtParci:Set(++nAtuParci)

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDAtuSIX ³ Autor ³ Julio C.Guerato      	³ Data ³ 02/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria indices da tabela 							          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UPDAtuSIX()
Local cTexto  := ""

nAtuParci     	:= 0
oMtParci:nTotal := 1

dbSelectArea("SIX")
dbSetOrder(1)
If !dbSeek("SDP"+"1")
	RecLock("SIX",.T.)
	Replace INDICE With "SDP"
	Replace ORDEM With "1"
	Replace CHAVE With "DP_FILIAL+DP_FILCEN+DP_FILNEC+DP_CODPRO"
	Replace DESCRICAO With "Filial+Fil.Centr.+Fil.Necessid+Cod.Produto"
	Replace PROPRI With "S"
	Replace SHOWPESQ With "S"                              
	MsUnLock()
	cTexto += STR0057 +"SDP/1" +PULALINHA
EndIf
oMtParci:Set(++nAtuParci)
                                                                              
If !dbSeek("SDP"+"2")
	RecLock("SIX",.T.)
	Replace INDICE With "SDP"
	Replace ORDEM With "2"
	Replace CHAVE With "DP_FILIAL+DP_FILCEN+DP_FILNEC+DP_PEDCEN+DP_ITPCCN"
	Replace DESCRICAO With "Filial+Fil.Centr.+Fil.Necessid+Ped.Centr+It.Pc.Cent"
	Replace PROPRI With "S"
	Replace SHOWPESQ With "S"
	MsUnLock()
	cTexto += STR0057 +"SDP/2" +PULALINHA
EndIf
oMtParci:Set(++nAtuParci)

If !dbSeek("SDP"+"3")
	RecLock("SIX",.T.)
	Replace INDICE With "SDP"
	Replace ORDEM With "3"
	Replace CHAVE With "DP_FILIAL+DP_FILCEN+DP_FILNEC+DP_PEDORI+DP_ITPCOR"
	Replace DESCRICAO With "Filial+Fil.Centr.+Fil.Necessid+Ped.Orig.+It.Pc.Orig"
	Replace PROPRI With "S"
	Replace SHOWPESQ With "S"
	MsUnLock()
	cTexto += STR0057 +"SDP/3" +PULALINHA
EndIf
oMtParci:Set(++nAtuParci)

If !dbSeek("SDP"+"4")
	RecLock("SIX",.T.)
	Replace INDICE With "SDP"
	Replace ORDEM With "4"
	Replace CHAVE With "DP_FILIAL+DP_FILCEN+DP_PEDCEN+DP_ITPCCN"
	Replace DESCRICAO With "Filial+Fil.Centr.+Fil.Necessid+Ped.Centr+It.Pc.Cent"
	Replace PROPRI With "S"
	Replace SHOWPESQ With "S"
	MsUnLock()
	cTexto += STR0057 +"SDP/4" +PULALINHA
EndIf
oMtParci:Set(++nAtuParci)

If !dbSeek("SDP"+"5")
	RecLock("SIX",.T.)
	Replace INDICE With "SDP"
	Replace ORDEM With "5"
	Replace CHAVE With "DP_FILIAL+DP_FILNEC+DP_CODPRO"
	Replace DESCRICAO With "Filial+Fil.Necessid+Ped.Centr+Cod.Produto"
	Replace PROPRI With "S"
	Replace SHOWPESQ With "S"
	MsUnLock()
	cTexto += STR0057 +"SDP/5" +PULALINHA
EndIf
oMtParci:Set(++nAtuParci)

If !dbSeek("SC6"+"A")
	RecLock("SIX",.T.)
	Replace INDICE With "SC6"
	Replace ORDEM With "A"
	Replace CHAVE With "C6_FILIAL+C6_FILPED+C6_PEDCOM+C6_ITPC"
	Replace DESCRICAO With "Filial+Fil.Ped.Compra+Ped.Compra+Item PC"
	Replace PROPRI With "S"
	Replace SHOWPESQ With "S"
	MsUnLock()
	cTexto += STR0057 +"SC6/A" +PULALINHA
EndIf
oMtParci:Set(++nAtuParci)

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDATUSX3 ³ Autor ³Julio C.Guerato      	³ Data ³ 02/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria dicionario para da tabela 			                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UPDAtuSX3()
Local aSX3   	 := {}
Local aEstrut	 := {}
Local i      	 := 0    
Local j      	 := 0
Local cAlias 	 := ''   
Local cOrdem     := "01"
Local cTexto     := ""
Local cUsado     := ""
Local cReserv    := ""
Local cUsadoFil  := ""
Local cReservFil := ""
Local nTamCodPro := 15

Local cPicture	 := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSX3 com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut := {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL"}

SXG->(dbSetOrder(1))
If SXG->(dbSeek("030"))
	nTamCodPro:= SXG->XG_SIZE
EndIf

SX3->(dbSetOrder(2))
SX3->(dbSeek("B1_COD"))
cUsado   := SX3->X3_USADO
cReserv  := SX3->X3_RESERV
cPicture := SX3->X3_PICTURE

SX3->(dbSeek("D1_FILIAL"))
cUsadoFil   := SX3->X3_USADO
cReservFil  := SX3->X3_RESERV

SX3->(dbSetOrder(2))

/* Novo Alias que será Criado */
If !SX3->(MsSeek(PadR("DP_FILIAL",10)))
	Aadd(aSX3,{	"SDP",;								//Arquivo
				cOrdem,;							//Ordem
				PadR("DP_FILIAL",10),; 			//Campo
				"C",;								//Tipo
				FWGETTAMFILIAL,;   			//Tamanho
				0,;									//Decimal
				"Filial",;					    	//Titulo
				"",;					     		//Titulo SPA
				"",;								//Titulo ENG
				"Filial",;							//Descricao
				"",;								//Descricao SPA
				"",;	  						    //Descricao ENG
				"@!",;								//Picture
				"",;								//VALID
				cUsadoFil,;			//USADO
				"",;				//RELACAO
				"",;				//F3
				1,;					//NIVEL
				cReservFil,;		//RESERV
				"",;				//CHECK
				"",;				//TRIGGER
				"S",;				//PROPRI
				"N",;				//BROWSE
				"V",;				//VISUAL
				"R",;				//CONTEXT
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
				
	PutSX1Help("PDP_FILIAL",;
				{"Código que identifica a filial", "da empre-sa usuária do sistema."},;
				{""},;
				{""},;
				.T.)
EndIf

If !SX3->(MsSeek(PadR("DP_FILCEN",10)))
	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{	"SDP",;								//Arquivo
				cOrdem,;							//Ordem
				PadR("DP_FILCEN",10),; 			//Campo
				"C",;								//Tipo
				FWGETTAMFILIAL,;						   			//Tamanho
				0,;									//Decimal
				"Fil.Centr.",;				    	//Titulo
				"",;					     		//Titulo SPA
				"",;								//Titulo ENG
				"Fil.Centralizadora",;				//Descricao
				"",;								//Descricao SPA
				"",;	  						    //Descricao ENG
				"@!",;								//Picture
				"",;								//VALID
				cUsado,;			//USADO
				"",;				//RELACAO
				"",;				//F3
				1,;					//NIVEL
				cReserv,;			//RESERV
				"",;				//CHECK
				"",;				//TRIGGER
				"S",;				//PROPRI
				"N",;				//BROWSE
				"V",;				//VISUAL
				"R",;				//CONTEXT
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
				
	PutSX1Help("PDP_FILCEN",;
				{"Código que identifica a","filial centralizadora."},;
				{""},;
				{""},;
				.T.)

EndIf

If !SX3->(MsSeek(PadR("DP_FILNEC",10)))
	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{	"SDP",;								//Arquivo
				cOrdem,;							//Ordem
				PadR("DP_FILNEC",10),; 			//Campo
				"C",;								//Tipo
				FWGETTAMFILIAL,;						   			//Tamanho
				0,;									//Decimal
				"Fil.Necessid",;			    	//Titulo
				"",;					     		//Titulo SPA
				"",;								//Titulo ENG
				"Filial Necessidade",;				//Descricao
				"",;								//Descricao SPA
				"",;	  						    //Descricao ENG
				"@!",;								//Picture
				"",;								//VALID
				cUsado,;			//USADO
				"",;				//RELACAO
				"",;				//F3
				1,;					//NIVEL
				cReserv,;			//RESERV
				"",;				//CHECK
				"",;				//TRIGGER
				"S",;				//PROPRI
				"N",;				//BROWSE
				"V",;				//VISUAL
				"R",;				//CONTEXT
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

	PutSX1Help("PDP_FILNEC",;
				{"Código que identifica","a filial de necessidade."},;
				{""},;
				{""},;
				.T.)

EndIf

If !SX3->(MsSeek(PadR("DP_CODPRO",10)))
	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{	"SDP",;								//Arquivo
				cOrdem,;							//Ordem
				PadR("DP_CODPRO",10),; 			//Campo
				"C",;								//Tipo
				nTamCodPro,;			   			//Tamanho
				0,;									//Decimal
				"Cod.Produto",;	 			    	//Titulo
				"",;					     		//Titulo SPA
				"",;								//Titulo ENG
				"Codigo Produto",;					//Descricao
				"",;								//Descricao SPA
				"",;	  						    //Descricao ENG
				"@!",;								//Picture
				"",;								//VALID
				cUsado,;			//USADO
				"",;				//RELACAO
				"",;				//F3
				1,;					//NIVEL
				cReserv,;			//RESERV
				"",;				//CHECK
				"",;				//TRIGGER
				"",;				//PROPRI
				"N",;				//BROWSE
				"A",;				//VISUAL
				"R",;				//CONTEXT
				"",;				//OBRIGAT
				"",;				//VLDUSER
				"",;				//CBOX
				"",;				//CBOX SPA
				"",;				//CBOX ENG
				"",;				//PICTVAR
				"",;				//WHEN
				"",;				//INIBRW
				"030",;				//SXG
				"",;				//FOLDER			
				"N"})				//PYME

	PutSX1Help("PDP_CODPRO",;
				{"Código do Produto no ","Pedido de Compras"},;
				{""},;
				{""},;
				.T.)

EndIf

If !SX3->(MsSeek(PadR("DP_QUANT",10)))
	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{	"SDP",;								//Arquivo
				cOrdem,;							//Ordem
				PadR("DP_QUANT",10),; 		   		//Campo
				"N",;								//Tipo
				14,;					   			//Tamanho
				2,;									//Decimal
				"Qtd.Prevista",;			    	//Titulo
				"",;					     		//Titulo SPA
				"",;								//Titulo ENG
				"Quantidade Prevista",;				//Descricao
				"",;								//Descricao SPA
				"",;	  						    //Descricao ENG
				"@E 99999999.99",;					//Picture
				"",;								//VALID
				cUsado,;			//USADO
				"",;				//RELACAO
				"",;				//F3
				1,;					//NIVEL
				cReserv,;			//RESERV
				"",;				//CHECK
				"",;				//TRIGGER
				"",;				//PROPRI
				"N",;				//BROWSE
				"A",;				//VISUAL                
				"R",;				//CONTEXT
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

	PutSX1Help("PDP_QUANT",;
				{"Quantidade Prevista"},;
				{"Quantidade Prevista"},;
				{"Quantidade Prevista"},;
				.T.)

EndIf

If !SX3->(MsSeek(PadR("DP_QTDENT",10)))
	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{	"SDP",;								//Arquivo
				cOrdem,;							//Ordem
				PadR("DP_QTDENT",10),; 			//Campo
				"N",;								//Tipo
				14,;					   			//Tamanho
				2,;									//Decimal
				"Qtd.Entregue",;			    	//Titulo
				"",;					     		//Titulo SPA
				"",;								//Titulo ENG
				"Quantidade Entregue",;				//Descricao
				"",;								//Descricao SPA
				"",;	  						    //Descricao ENG
				"@E 99999999.99",;					//Picture
				"",;								//VALID
				cUsado,;			//USADO
				"",;				//RELACAO
				"",;				//F3
				1,;					//NIVEL
				cReserv,;			//RESERV
				"",;				//CHECK
				"",;				//TRIGGER
				"",;				//PROPRI
				"N",;				//BROWSE
				"A",;				//VISUAL
				"R",;				//CONTEXT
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

	PutSX1Help("PDP_QTDENT",;
				{"Quantidade já entregue do ","pedido de compras"},;
				{""},;
				{""},;
				.T.)
				
EndIf

If !SX3->(MsSeek(PadR("DP_PEDCEN",10)))
	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{	"SDP",;								//Arquivo
				cOrdem,;							//Ordem
				PadR("DP_PEDCEN",10),; 			//Campo
				"C",;								//Tipo
				6,;						   			//Tamanho
				0,;									//Decimal
				"Ped.Cent",;				    	//Titulo
				"",;					     		//Titulo SPA
				"",;								//Titulo ENG
				"Pedido Centralizado",;				//Descricao
				"",;								//Descricao SPA
				"",;	  						    //Descricao ENG
				"@!",;								//Picture
				"",;								//VALID
				cUsado,;			//USADO
				"",;				//RELACAO
				"",;				//F3
				1,;					//NIVEL
				cReserv,;			//RESERV
				"",;				//CHECK
				"",;				//TRIGGER
				"S",;				//PROPRI
				"N",;				//BROWSE
				"A",;				//VISUAL
				"R",;				//CONTEXT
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

	PutSX1Help("PDP_PEDCEN",;
				{"Pedido de Compras Aglutinado","na Filial Centralizadora"},;
				{""},;
				{""},;
				.T.)

EndIf

If !SX3->(MsSeek(PadR("DP_ITPCCN",10)))
	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{	"SDP",;								//Arquivo
				cOrdem,;							//Ordem
				PadR("DP_ITPCCN",10),; 			//Campo
				"C",;								//Tipo
				4,;						   			//Tamanho
				0,;									//Decimal
				"It.Pc.Cent",;				    	//Titulo
				"",;					     		//Titulo SPA
				"",;								//Titulo ENG
				"Item Pc.Cent",;     				//Descricao
				"",;								//Descricao SPA
				"",;	  						    //Descricao ENG
				"@!",;								//Picture
				"",;								//VALID
				cUsado,;			//USADO
				"",;				//RELACAO
				"",;				//F3
				1,;					//NIVEL
				cReserv,;			//RESERV
				"",;				//CHECK
				"",;				//TRIGGER
				"S",;				//PROPRI
				"N",;				//BROWSE
				"A",;				//VISUAL
				"R",;				//CONTEXT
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

	PutSX1Help("PDP_ITPCCN",;
				{"Item do Pedido de Compras","Aglutinado na Filial","Centralizadora"},;
				{""},;
				{""},;
				.T.)

EndIf

If !SX3->(MsSeek(PadR("DP_PEDORI",10)))
	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{	"SDP",;								//Arquivo
				cOrdem,;							//Ordem
				PadR("DP_PEDORI",10),; 			//Campo
				"C",;								//Tipo
				6,;						   			//Tamanho
				0,;									//Decimal
				"Ped.Orig.",;				    	//Titulo
				"",;					     		//Titulo SPA
				"",;								//Titulo ENG
				"Pedido Original",;					//Descricao
				"",;								//Descricao SPA
				"",;	  						    //Descricao ENG
				"@!",;								//Picture
				"",;								//VALID
				cUsado,;			//USADO
				"",;				//RELACAO
				"",;				//F3
				1,;					//NIVEL
				cReserv,;			//RESERV
				"",;				//CHECK
				"",;				//TRIGGER
				"",;				//PROPRI
				"N",;				//BROWSE
				"A",;				//VISUAL
				"R",;				//CONTEXT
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

	PutSX1Help("PDP_PEDORI",;
				{"Pedido de Compras gerado para","a Filial de Necessidade"},;
				{""},;
				{""},;
   			    .T.)

EndIf

If !SX3->(MsSeek(PadR("DP_ITPCOR",10)))
	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{	"SDP",;								//Arquivo
				cOrdem,;							//Ordem
				PadR("DP_ITPCOR",10),; 			//Campo
				"C",;								//Tipo
				4,;						   			//Tamanho
				0,;									//Decimal
				"It.Pc.Orig",;				    	//Titulo
				"",;					     		//Titulo SPA
				"",;								//Titulo ENG
				"Item Pedido Original",;			//Descricao
				"",;								//Descricao SPA
				"",;	  						    //Descricao ENG
				"@!",;								//Picture
				"",;								//VALID
				cUsado,;			//USADO
				"",;				//RELACAO
				"",;				//F3
				1,;					//NIVEL
				cReserv,;			//RESERV
				"",;				//CHECK
				"",;				//TRIGGER
				"",;				//PROPRI
				"N",;				//BROWSE
				"A",;				//VISUAL
				"R",;				//CONTEXT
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

	PutSX1Help("PDP_ITPCOR",;
				{"Item do Pedido de Compras","gerado para a Filial","de Necessidade"},;
				{""},;
				{""},;
				.T.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Campos que serão adicionados na Tabela SD1  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(dbSetOrder(2))
SX3->(dbSeek("D1_GRUPO"))
cUsado   := SX3->X3_USADO
cReserv  := SX3->X3_RESERV

SX3->(DbSetOrder(1))
SX3->(MsSeek("SD1"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SD1"
    cOrdem := Val(RetAsc(SX3->X3_ORDEM,2,.F.)) + 1
    cOrdem := RetAsc(Str(cOrdem),2,.T.)
EndIf               

SX3->(dbSetOrder(2))

If !SX3->(MsSeek(PadR("D1_PCCENTR",10)))
	Aadd(aSX3,{	"SD1",;								//Arquivo
				cOrdem,;							//Ordem
				PadR("D1_PCCENTR",10),; 			//Campo
				"C",;								//Tipo
				6,;						   			//Tamanho
				0,;									//Decimal
				"Ped.Cent",;				    	//Titulo
				"",;					     		//Titulo SPA
				"",;								//Titulo ENG
				"Pedido Centralizador",;			//Descricao
				"",;								//Descricao SPA
				"",;	  						    //Descricao ENG
				"@!",;								//Picture
				"A178Valid()",;						//VALID
				cUsado,;			//USADO
				"",;				//RELACAO
				"SDP",;		//F3
				1,;					//NIVEL
				cReserv,;			//RESERV
				"",;				//CHECK
				"",;				//TRIGGER
				"S",;				//PROPRI
				"N",;				//BROWSE
				"A",;				//VISUAL
				"R",;				//CONTEXT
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

	PutSX1Help("PD1_PCCENTR",;
				{"Número do Pedido de Compras","Centralizador gerado por","Aglutinação."},;
				{""},;
				{""},;
				.T.)
EndIf


If !SX3->(MsSeek(PadR("D1_ITPCCEN",10)))
	cOrdem := RetAsc(Str(Val(RetAsc(cOrdem,2,.F.)) + 1),2,.T.)
	Aadd(aSX3,{	"SD1",;								//Arquivo
				cOrdem,;							//Ordem
				PadR("D1_ITPCCEN",10),; 			//Campo
				"C",;								//Tipo
				4,;						   			//Tamanho
				0,;									//Decimal
				"It.Pc.Cent",;				    	//Titulo
				"",;					     		//Titulo SPA
				"",;								//Titulo ENG
				"It.Pedido Centralizador",;			//Descricao
				"",;								//Descricao SPA
				"",;	  						    //Descricao ENG
				"@!",;								//Picture
				"A178Valid()",;						//VALID
				cUsado,;			//USADO
				"",;				//RELACAO
				"SDP",;		//F3
				1,;					//NIVEL
				cReserv,;			//RESERV
				"",;				//CHECK
				"",;				//TRIGGER
				"S",;				//PROPRI
				"N",;				//BROWSE
				"A",;				//VISUAL
				"R",;				//CONTEXT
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
				
	PutSX1Help("PD1_ITPCCEN",;
				{"Item do Pedido de Compras ","Centralizador gerado por ","Aglutinação."},;
				{""},;
				{""},;
				.T.)
				
EndIf

If !SX3->(MsSeek(PadR("D1_QTPCCEN",10)))
	SX3->(dbSetOrder(2))
	SX3->(dbSeek("D1_GRUPO"))
	cUsado   := SX3->X3_USADO
	cReserv  := SX3->X3_RESERV

	cOrdem := RetAsc(Str(Val(RetAsc(cOrdem,2,.F.)) + 1),2,.T.)
	Aadd(aSX3,{	"SD1",;								//Arquivo
				cOrdem,;							//Ordem
				PadR("D1_QTPCCEN",10),; 			//Campo
				"N",;								//Tipo
				11,;					   			//Tamanho
				2,;									//Decimal
				"Qt.Vinc.PCC.",;			    	//Titulo
				"",;					     		//Titulo SPA
				"",;								//Titulo ENG
				"Qt.Vinc.Ped.Compra Centr.",;		//Descricao
				"",;								//Descricao SPA
				"",;	  						    //Descricao ENG
				"@E 99999999.99",;					//Picture
				"",;								//VALID
				cUsado,;			//USADO
				"",;				//RELACAO
				"",;				//F3
				1,;					//NIVEL
				cReserv,;			//RESERV
				"",;				//CHECK
				"",;				//TRIGGER
				"",;				//PROPRI
				"N",;				//BROWSE
				"V",;				//VISUAL
				"R",;				//CONTEXT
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

	PutSX1Help("PD1_QTPCCEN",;
				{"Quantidade que foi vinculada da"," Nota Fiscal ao Pedido de ","Compras Centralizador."},;
				{""},;
				{""},;
				.T.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Campos que serão adicionados na Tabela SC6  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(dbSetOrder(2))
SX3->(dbSeek("D1_GRUPO"))
cUsado   := SX3->X3_USADO
cReserv  := SX3->X3_RESERV

SX3->(DbSetOrder(1))
SX3->(MsSeek("SC6"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SC6"
    cOrdem := Val(RetAsc(SX3->X3_ORDEM,2,.F.)) + 1
    cOrdem := RetAsc(Str(cOrdem),2,.T.)
EndIf

SX3->(dbSetOrder(2))

If !SX3->(MsSeek(PadR("C6_PEDCOM",10)))
	Aadd(aSX3,{	"SC6",;								//Arquivo
				cOrdem,;							//Ordem
				PadR("C6_PEDCOM",10),; 				//Campo
				"C",;								//Tipo
				6,;						   			//Tamanho
				0,;									//Decimal
				"Ped.Compra",;				    	//Titulo
				"",;					     		//Titulo SPA
				"",;								//Titulo ENG
				"Ped.Compra Vinc.ao PV",;			//Descricao
				"",;								//Descricao SPA
				"",;	  						    //Descricao ENG
				"@!",;								//Picture
				"",;								//VALID
				cUsado,;			//USADO
				"",;				//RELACAO
				"",;				//F3
				1,;					//NIVEL
				cReserv,;			//RESERV
				"",;				//CHECK
				"",;				//TRIGGER
				"S",;				//PROPRI
				"N",;				//BROWSE
				"V",;				//VISUAL
				"R",;				//CONTEXT
				"N",;				//OBRIGAT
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

	PutSX1Help("PC6_PEDCOM",;
				{"Pedido Compra da Filial de Necessidade","que está vinculado ao Pedido de Venda"},;
				{""},;
				{""},;
				.T.)

EndIf

If !SX3->(MsSeek(PadR("C6_ITPC",10)))
	cOrdem := RetAsc(Str(Val(RetAsc(cOrdem,2,.F.)) + 1),2,.T.)
	Aadd(aSX3,{	"SC6",;								//Arquivo
				cOrdem,;							//Ordem
				PadR("C6_ITPC",10),; 				//Campo
				"C",;								//Tipo
				4,;						   			//Tamanho
				0,;									//Decimal
				"Item PC",;				    		//Titulo
				"",;					     		//Titulo SPA
				"",;								//Titulo ENG
				"Item Ped.Compra Vinc.PV",;			//Descricao
				"",;								//Descricao SPA
				"",;	  						    //Descricao ENG
				"@!",;								//Picture
				"",;								//VALID
				cUsado,;			//USADO
				"",;				//RELACAO
				"",;				//F3
				1,;					//NIVEL
				cReserv,;			//RESERV
				"",;				//CHECK
				"",;				//TRIGGER
				"S",;				//PROPRI
				"N",;				//BROWSE
				"V",;				//VISUAL
				"R",;				//CONTEXT
				"N",;				//OBRIGAT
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

	PutSX1Help("PC6_ITPC",;
				{"Item do Pedido Compra da Filial de ","Necessidade que está vinculado ao","Pedido de Venda"},;
				{""},;
				{""},;
				.T.)

EndIf

If !SX3->(MsSeek(PadR("C6_FILPED",10)))
	cOrdem := RetAsc(Str(Val(RetAsc(cOrdem,2,.F.)) + 1),2,.T.)
	Aadd(aSX3,{	"SC6",;								//Arquivo
				cOrdem,;							//Ordem
				PadR("C6_FILPED",10),; 				//Campo
				"C",;								//Tipo
				FWGETTAMFILIAL,;						   			//Tamanho
				0,;									//Decimal
				"Fil.Ped.Comp.",;		    		//Titulo
				"",;					     		//Titulo SPA
				"",;								//Titulo ENG
				"Filial do Pedido de Compras",;		//Descricao
				"",;								//Descricao SPA
				"",;	  						    //Descricao ENG
				"@!",;								//Picture
				"",;								//VALID
				cUsado,;			//USADO
				"",;				//RELACAO
				"",;				//F3
				1,;					//NIVEL
				cReserv,;			//RESERV
				"",;				//CHECK
				"",;				//TRIGGER
				"S",;				//PROPRI
				"N",;				//BROWSE
				"V",;				//VISUAL
				"R",;				//CONTEXT
				"N",;				//OBRIGAT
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

	PutSX1Help("PC6_FILPED",;
				{"Filial onde o Pedido de Compra Vinculado","ao Pedido de Venda foi gerado"},;
				{""},;
				{""},;
				.T.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Campos que serão adicionados na Tabela SC7  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(dbSetOrder(2))
SX3->(dbSeek("C7_ICMSRET"))
cUsado   := SX3->X3_USADO
cReserv  := SX3->X3_RESERV

SX3->(DbSetOrder(1))
SX3->(MsSeek("SC7"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SC7"
    cOrdem := Val(RetAsc(SX3->X3_ORDEM,2,.F.)) + 1
    cOrdem := RetAsc(Str(cOrdem),2,.T.)
EndIf

SX3->(dbSetOrder(2))

If !SX3->(MsSeek(PadR("C7_FILCEN",10)))
	Aadd(aSX3,{	"SC7",;								//Arquivo
				cOrdem,;							//Ordem
				PadR("C7_FILCEN",10),; 				//Campo
				"C",;								//Tipo
				FWGETTAMFILIAL,;						   			//Tamanho
				0,;									//Decimal
				"Fil.Central.",;			    	//Titulo
				"",;					     		//Titulo SPA
				"",;								//Titulo ENG
				"Fil.Centraliz.Ped.Compra",;		//Descricao
				"",;								//Descricao SPA
				"",;	  						    //Descricao ENG
				"@!",;								//Picture
				"",;								//VALID
				cUsado,;			//USADO
				"",;				//RELACAO
				"",;				//F3
				1,;					//NIVEL
				cReserv,;			//RESERV
				"",;				//CHECK
				"",;				//TRIGGER
				"S",;				//PROPRI
				"N",;				//BROWSE
				"V",;				//VISUAL
				"R",;				//CONTEXT
				"N",;				//OBRIGAT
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

	PutSX1Help("PC7_FILCEN",;
				{"Filial ao qual os Pedidos de Compras","foram Aglutinados pelo Processo de"," Central de Compras"},;
				{""},;
				{""},;
				.T.)

EndIf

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
	If !(aSX3[i,1]$cAlias)
		cAlias += aSX3[i,1]+"/"
		aAdd(aArqUpd,aSX3[i,1])
		cTexto += STR0055 + aSX3[i,1] + PULALINHA//"Atualizada a estrutura do arquivo: "	
	EndIf
	oMtParci:Set(++nAtuParci); SysRefresh()
Next i 

If SX3->(MsSeek(PadR("D1_PCCENTR",10))) .And. (SX3->X3_USADO<>cUsado .Or. SX3->X3_RESERV<>cReserv)
	RecLock("SX3",.F.)
	 SX3->X3_USADO  	:= cUsado
	 SX3->X3_RESERV	:= cReserv
	MsUnLock()
	oMtParci:Set(++nAtuParci)
EndIf
	
If SX3->(MsSeek(PadR("D1_ITPCCEN",10))) .And. (SX3->X3_USADO<>cUsado .Or. SX3->X3_RESERV<>cReserv)
	RecLock("SX3",.F.)
	 SX3->X3_USADO  	:= cUsado
	 SX3->X3_RESERV	:= cReserv
	MsUnLock()
EndIf
// Carrega O Array com as tabelas que foram atualizadas...
// Condição implementada devido o SX3 estar atualizado porém a Tabela no Banco não estar
// Desta forma, irá verificar se as tabelas existem e atualizar as que não tiver os campos
// mesmo que não existam no array aSX3.
If Len(aSX3)=0
   aAdd(aArqUpd,"SDP")
   aAdd(aArqUpd,"SD1")
   aAdd(aArqUpd,"SC6")
   aAdd(aArqUpd,"SC7")
   cTexto += STR0055 + "SDP/SD1/SC6/SC7" + PULALINHA//"Atualizada a estrutura do arquivo: "	
EndIf

dbSelectArea("SX3")
dbSetOrder(2)

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UPDAtuSX6 ³ Autor ³Microsiga S/A          ³ Data ³06/10/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UPDAtuSX6()
Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''

aEstrut:= {	"X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
			"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
//³MV_VPCCNFE ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÙ               
AADD(aSx6,{Space(FWSizeFilial()),"MV_VPCCNFE","C",;
				"Obrigatorio vincular Pedido de Compra Centralizado",;
				"",;
                "",;
                "no Documento de Entrada 0=Nao,1=Sim e deve existir",;
                "",;
                "",;
                "o Saldo Total, 2=Sim e baixa o saldo Disponivel.   ",;
                "",;
                "",;
                "1",;
                "1",;
                "1",;
                "S","S"})

dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	oMtParci:Set(++nAtuParci); SysRefresh()
	If !Empty(aSX6[i][2])
		If !dbSeek(aSX6[i,1]+aSX6[i,2])
			lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
			cTexto += STR0059 + " "+ aSX6[i,2] + PULALINHA	//"Atualizando dicionario de parametros:"
			oAtuParc1:cCaption := STR0059 + " "+ aSX6[i,2]	//"Atualizando dicionario de parametros:"
		EndIf
	EndIf
Next i

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDAtuSXB ³ Autor ³ Julio C.Guerato     	³ Data ³ 06/10/09 |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria Consulta na SXB						                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UPDAtuSXB()
Local cTexto  := ""

//nAtuParci     	:= 0                
//oMtParci:nTotal := 7

dbSelectArea("SXB")
If !dbSeek("SDP")
	RecLock("SXB",.T.)
	SXB->XB_ALIAS := "SDP"
	SXB->XB_TIPO := "1"
	SXB->XB_SEQ := "01"
	SXB->XB_COLUNA := "RE"
	SXB->XB_DESCRI := "Pedidos Previstos"
	SXB->XB_CONTEM := "SDP"
	MsUnLock()
	oMtParci:Set(++nAtuParci)
	
	RecLock("SXB",.T.)
	SXB->XB_ALIAS := "SDP"
	SXB->XB_TIPO := "2"
	SXB->XB_SEQ := "01"
	SXB->XB_COLUNA := "01"
	SXB->XB_CONTEM := "A178CONSULTA()"
	MsUnLock()
	oMtParci:Set(++nAtuParci)
	
	RecLock("SXB",.T.)
	SXB->XB_ALIAS := "SDP"
	SXB->XB_TIPO := "5"
	SXB->XB_SEQ := "01"
	SXB->XB_CONTEM := "SDP->DP_PEDCEN"
	MsUnLock()
	oMtParci:Set(++nAtuParci)
	
	RecLock("SXB",.T.)
	SXB->XB_ALIAS := "SDP"
	SXB->XB_TIPO := "5"
	SXB->XB_SEQ := "02"
	SXB->XB_CONTEM := "SDP->DP_ITPCCN"
	MsUnLock()
	oMtParci:Set(++nAtuParci)

	cTexto += STR0058 +" SDP "+PULALINHA
	oAtuParc1:cCaption := STR0058 + "SDP"
EndIf

Return cTexto

