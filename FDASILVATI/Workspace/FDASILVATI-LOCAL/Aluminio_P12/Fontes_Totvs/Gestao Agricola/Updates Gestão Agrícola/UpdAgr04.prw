#INCLUDE 'PROTHEUS.CH'
#INCLUDE "TBICONN.CH"
#INCLUDE "FILEIO.CH" 
#INCLUDE "UPDAGR04.CH"
#DEFINE PULALINHA CHR(13)+CHR(10)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDAGR04  ³ Autor ³Microsiga S/A          ³ Data ³ 28/03/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Correcao dicionario - tabela NPL (re)implementada	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAAGR                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDAGR04()
Local lGravouLog := .F.
Local oOk        := LoadBitmap( GetResources(), "LBOK" )
Local oNOk       := LoadBitmap( GetResources(), "LBNO" )
Local oList

Private __cInterNet:= Nil
Private aArqUpd  := {}                                                       
Private aEmpr    := {}

Private cTitulo    := STR0001 //Update UPDCOM15
Private cAcao      := STR0002 //"Integração Protheus X ACC"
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

cApresenta := STR0005+PULALINHA //A rotina de atualização irá criar os campos e parâmetros necessários para a utilização do novo processo referente a remessa para beneficiamento em ordens de produção.

cTerAceite := STR0006+PULALINHA //Antes de iniciar a atualização, você deve ler e aceitar os termos e as condições a seguir. Após aceitá-los, você pode prosseguir com a atualização.
cTerAceite += PULALINHA
cTerAceite += STR0007+PULALINHA//"ATENÇÃO:"
cTerAceite += PULALINHA
cTerAceite += STR0008+PULALINHA//Este update tem como objetivo criar no dicionário de dados as tabelas, campos, índices e parâmetros necessários para utilização da integração entre o módulo de Compras Protheus e o portal ACC de E-Procurement.
cTerAceite += PULALINHA
cTerAceite += STR0009+PULALINHA//A integração entre o módulo de Compras Protheus e o portal ACC de E-Procurement permite a realização de cotações, bem como sua análise, via web (através do portal ACC) através do conceito de leilão virtual. Maiores detalhes disponíveis no boletim técnico que acompanha esta implementação."
cTerAceite += PULALINHA
cTerAceite += STR0010+PULALINHA//IMPORTANTE: O dicionário será atualizado de forma a não alterar o tratamento atual do sistema. Caso deseje utilizar esta nova funcionalidade, os parâmetros e cadastros necessário devem ser configurados.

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
@ 155,210 BUTTON oBtnAvanca   PROMPT STR0015 SIZE 60,14 ACTION If(oBtnAvanca:cCaption  == STR0029,(GravaLog(.F.,cLogUpdate,lGravouLog),oDlgUpd:End()),SelePanel(@nTela)) OF oDlgUpd PIXEL//"Avancar"##"&Finalizar"
oDlgUpd:nStyle := nOR( DS_MODALFRAME, WS_POPUP, WS_CAPTION, WS_VISIBLE )

oPanel1 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oApresenta VAR STR0016 OF oPanel1                        FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL//"Bem-Vindo!"
@ 015,005 GET oMemo1     VAR cApresenta  OF oPanel1 MEMO PIXEL SIZE 180,100 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo1:lReadOnly := .T.

oPanel2 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oTerAceite VAR STR0017 OF oPanel2                         FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL//"Leia com atencao!"
@ 015,005 GET oMemo2     VAR cTerAceite  OF oPanel2 MEMO PIXEL SIZE 180,90 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
@ 109,125 CheckBox oChkAceite VAR lConcordo PROMPT STR0018 SIZE 80,10 Of oPanel2 PIXEL//"Li e estou ciente."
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
@ 010,000 SAY oSay       VAR STR0021                            OF oPanel4        PIXEL FONT (TFont():New('Arial',0,-11,.T.,.T.))//"rocessamento total do ajuste:" 
@ 050,000 SAY oItemAju   VAR cItemAju                           OF oPanel4        PIXEL FONT (TFont():New('Arial',0,-11,.T.,.T.))
@ 037,000 SAY oAtuTotal  VAR Space(40)                          OF oPanel4        PIXEL
@ 077,000 SAY oAtuParc1  VAR Space(40)                          OF oPanel4        PIXEL
@ 087,000 SAY oAtuParc2  VAR Space(40)                          OF oPanel4        PIXEL
@ 097,000 SAY oAtuParc3  VAR Space(40)                          OF oPanel4        PIXEL
@ 020,000 METER oMtTotal VAR nAtuTotal TOTAL 1000  SIZE 190, 15 OF oPanel4 UPDATE PIXEL
@ 060,000 METER oMtParci VAR nAtuParci TOTAL 1000  SIZE 190, 15 OF oPanel4 UPDATE PIXEL

oPanel5 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oLogUpdate VAR STR0023 OF oPanel5                         FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL//"Execução do ajuste"
@ 015,005 GET oMemo4     VAR cLogUpdate  OF oPanel5 MEMO PIXEL SIZE 180,90 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo4:lReadOnly   := .T.

ACTIVATE DIALOG oDlgUpd CENTER ON INIT SelePanel(@nTela)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |SelePanel ºAutor  ³Microsiga           º Data ³  11/05/09   º±±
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
			cItemAju                := STR0024; oItemAju:Refresh()//"Processamento parcial do ajuste:" 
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
±±³Funcao    ³UPDAGR04  ³ Autor ³Microsiga S/A          ³ Data ³ 28/03/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Correcao dicionario - tabela NPL (re)implementada	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAAGR                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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
Private cModulo    := 'COM'
Private lMsFinalAut:= .F.
Private nModulo    := 10 //-- SIGACOM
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
		
			MsgRun(STR0032+AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)+'...',STR0033,{|| CursorWait(), AbreEmpre(SM0->M0_CODIGO, SM0->M0_CODFIL, cModulo) ,CursorArrow()}) //"Inicializando ambiente para a empresa"##"Aguarde..."
			
			cFilAnt := SM0->M0_CODFIL //-- Seta para a filial atual a variavel utilizada pela funcao xFilial()
			lMsHelpAuto := .F. //-- Seta variavel para forcar a exibicao dos HELPs na tela
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza variaveis da janela principal ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nAtuTotal := 0
			oMtTotal:nTotal := 6
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ LOG - Secao inicial ³          
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lFirst
				cTexto += STR0035+DtoC(Date())+STR0036+SubStr(Time(), 1, 5)+PULALINHA  //">> Ajuste iniciado em "
				cTexto += PULALINHA
				cTexto += STR0037 +"UPDCOM15" +PULALINHA//"LOG do update " 
				lFirst := .F.
			EndIf
			cTexto += '======================'+PULALINHA
			cTexto += STR0038 + AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME) //"Empresa: "
			cTexto += PULALINHA+PULALINHA
			cTexto += STR0039   //"Resultado final da execução do UPD:"
			cTexto += PULALINHA+PULALINHA

			oAtuTotal:cCaption := STR0061 //"Atualizando RootPath do sistema"
			cTexto += COMAtuDir()
			oMtTotal:Set(++nAtuTotal)
								
			oAtuTotal:cCaption := STR0040 +"SX2"//"Atualizando o arquivo "
			cTexto := AGRAtuSX2()
			oMtTotal:Set(++nAtuTotal)

			oAtuTotal:cCaption := STR0040 +"SX3"//"Atualizando o arquivo "
			cTexto += AGRAtuSX3()
			oMtTotal:Set(++nAtuTotal)					

			oAtuTotal:cCaption := STR0040 +"SIX"//"Atualizando o arquivo "
			cTexto += AGRAtuSIX()
			oMtTotal:Set(++nAtuTotal)
		
			oAtuTotal:cCaption := STR0040 +"SX7"//"Atualizando o arquivo "
			cTexto += AGRAtuSX7()
			oMtTotal:Set(++nAtuTotal)		
						
			oAtuParc1:cCaption := STR0050//"Atualizando estrutura do banco de dados"
			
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

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                          
			//³ LOG - Secao referente a filial ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cTexto += STR0042 +AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME) +PULALINHA//"*Ajuste feito nas tabelas da filial"
			cTexto += PULALINHA
				
			MsgRun(STR0043+AllTrim(SM0->M0_CODIGO+'-'+SM0->M0_NOME),STR0033,{|| RpcClearEnv()})//"Encerrando ambiente para a empresa ## Aguarde..."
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
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDAGR04  ³ Autor ³Microsiga S/A          ³ Data ³ 28/03/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Correcao dicionario - tabela NPL (re)implementada	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAAGR                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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
		cFile := 'COM11'+Right(CriaTrab(, .F.), 3)+'.LOG'
		Do While File(cFile)
			cFile := 'COM11'+Right(CriaTrab(, .F.), 3)+'.LOG'
		EndDo
		nOcorr := 1
	ElseIf !(Upper(Right(cFile, 3))=='.LOG')	
		cFile += '.LOG'
		nOcorr := 2
	EndIf
	
	lRet := MemoWrite(cFile, cTexto)
	
	If nOcorr == 1
		Aviso('UPDCOM15"', STR0045+cFile+STR0046, {'Ok'})//"Este LOG foi salvo automaticamente como "##" no diretorio dos SXs."
	ElseIf nOcorr == 2
		Aviso('UPDCOM15',STR0047+cFile+').', {'Ok'})//"A extencao '.LOG' foi adicionada ao arquivo, que foi salvo do diretorio escolhido ("
	EndIf
EndIf	

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDAGR04  ³ Autor ³Microsiga S/A          ³ Data ³ 28/03/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Correcao dicionario - tabela NPL (re)implementada	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAAGR                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function COMAtuDir()
nAtuParci     	:= 0
oMtParci:nTotal := 8

MakeDir("xmlacc\506\")
oMtParci:Set(++nAtuParci)
MakeDir("xmlacc\511\")
oMtParci:Set(++nAtuParci)
MakeDir("xmlacc\530\")
oMtParci:Set(++nAtuParci)
MakeDir("xmlacc\710\")
oMtParci:Set(++nAtuParCi)
MakeDir("xmlacc\720\")
oMtParci:Set(++nAtuParci)
MakeDir("xmlacc\533\")
oMtParci:Set(++nAtuParci)
MakeDir("xmlacc\582\")
oMtParci:Set(++nAtuParci)
MakeDir("xmlacc\csv\")
oMtParci:Set(++nAtuParci)

Return STR0060 +PULALINHA //"Criada estrutura de diretórios "xmlcaas" no RootPath do sistema."


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AGRAtuSIX ³ Autor ³ Ricardo Berti       	³ Data ³ 28/03/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria indices da tabela NPL						          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAAGR                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AGRAtuSIX()
Local cTexto  := ""

nAtuParci     	:= 0
oMtParci:nTotal := 2
oMtParci:Set(++nAtuParci)

dbSelectArea("SIX")
dbSetOrder(1)
If !dbSeek("NPL1")
	RecLock("SIX",.T.)
	Replace INDICE With "NPL"
	Replace ORDEM With "1"
	Replace CHAVE With "NPL_FILIAL+NPL_CODCLI+NPL_LOJCLI+NPL_SAFRA+NPL_ARM"
	Replace DESCRICAO With "Cod. Cliente + Loja Cliente + Safra + Armazem"
	Replace DESCSPA With "Cod. Cliente + Tiend Client + Cosecha + Almacen"
	Replace DESCENG With "Custom.Code + Custom.Store + Crop + Warehouse"
	Replace PROPRI With "S"
	Replace SHOWPESQ With "S"
	MsUnLock()
	cTexto += STR0062+"NPL/1" +PULALINHA //"Criado novo índice no dicionário de dados: "	
EndIf

oMtParci:Set(++nAtuParci)

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AGRAtuSX2 ³ Autor ³ Ricardo Berti       	³ Data ³ 28/03/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria tabela NPL e ajusta grupo de campos do AGR			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAAGR                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AGRAtuSX2()
Local cTexto  := ""
Local cPath   := ""

nAtuParci     	:= 0
oMtParci:nTotal := 2
oMtParci:Set(++nAtuParci)

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("NPA")
cPath := SX2->X2_PATH
If !dbSeek("NPL")
	RecLock("SX2",.T.)
	Replace X2_CHAVE With "NPL"
	Replace X2_PATH  With cPath
	Replace X2_ARQUIVO With "NPL"+SM0->M0_CODIGO+"0"
	Replace X2_NOME With "Saldo dos Romaneios"
	Replace X2_NOMESPA With "Saldo Listas de Embarque"
	Replace X2_NOMEENG With "Packing List Balance"
	Replace X2_MODO With "E"
	Replace X2_PYME With "N"
	Replace X2_MODULO With 67
	MsUnLock()
	cTexto += STR0056+"NPL" +PULALINHA //"Criada nova tabela no dicionário de dados: "	
EndIf
oMtParci:Set(++nAtuParci)

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AGRAtuSX3 ³ Autor ³ Ricardo Berti       	³ Data ³ 28/03/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Cria campos e altera valids				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAAGR                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AGRAtuSX3()
Local aSX3   	 := {}
Local aEstrut	 := {}
Local i      	 := 0    
Local j      	 := 0
Local cAlias 	 := ''   
Local cOrdem     := "01"
Local cTexto     := ""
Local cX3_Usado	 := ""
Local cX3_Reserv := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSX3 com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut := { 'X3_ARQUIVO', 'X3_ORDEM'  , 'X3_CAMPO'  , 'X3_TIPO'   , 'X3_TAMANHO', 'X3_DECIMAL', ;
             'X3_TITULO' , 'X3_TITSPA' , 'X3_TITENG' , 'X3_DESCRIC', 'X3_DESCSPA', 'X3_DESCENG', ;
             'X3_PICTURE', 'X3_VALID'  , 'X3_USADO'  , 'X3_RELACAO', 'X3_F3'     , 'X3_NIVEL'  , ;
             'X3_RESERV' , 'X3_CHECK'  , 'X3_TRIGGER', 'X3_PROPRI' , 'X3_BROWSE' , 'X3_VISUAL' , ;
             'X3_CONTEXT', 'X3_OBRIGAT', 'X3_VLDUSER', 'X3_CBOX'   , 'X3_CBOXSPA', 'X3_CBOXENG', ;
             'X3_PICTVAR', 'X3_WHEN'   , 'X3_INIBRW' , 'X3_GRPSXG' , 'X3_FOLDER' , 'X3_PYME'   }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tabela NPL - Saldo Romaneios ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SX3")
SX3->(DbSetOrder(2))

dbSelectArea("SXG")
SXG->(dbSeek("033"))  // Filial

If !SX3->(dbSeek("NPL_FILIAL"))
	aAdd( aSX3, { ;
		'NPL'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'NPL_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		SXG->XG_SIZE															, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial'																, ; //X3_DESCRIC
		'Sucursal'																, ; //X3_DESCSPA
		'Branch'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'S'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'033'   																, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		} ) //X3_PYME
EndIf	

If !SX3->(dbSeek("NPL_CODCLI"))

	SXG->(dbSeek("001"))  // Cod. Cliente/Fornec.
	SX3->(dbSeek("NPK_CODCLI"))
	cX3_Usado := SX3->X3_USADO
	cX3_Reserv:= SX3->X3_RESERV

	aAdd( aSX3, { ;
		'NPL'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'NPL_CODCLI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		SXG->XG_SIZE															, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cod. Cliente'															, ; //X3_TITULO
		'Cod. Cliente'															, ; //X3_TITSPA
		'Custom.Code'															, ; //X3_TITENG
		'Código do Cliente'														, ; //X3_DESCRIC
		'Código del Cliente'													, ; //X3_DESCSPA
		'Customer Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"ExistCpo('SA1')"														, ; //X3_VALID
		cX3_Usado																, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SA1'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		cX3_Reserv																, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		'S'																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'001'																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		} ) //X3_PYME
EndIf

If !SX3->(dbSeek("NPL_LOJCLI"))

	SXG->(dbSeek("002"))  // Loja Cliente/Fornec.
	SX3->(dbSeek("NPK_LOJCLI"))
	cX3_Usado := SX3->X3_USADO
	cX3_Reserv:= SX3->X3_RESERV

	aAdd( aSX3, { ;
		'NPL'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'NPL_LOJCLI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		SXG->XG_SIZE															, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Loja Cliente'															, ; //X3_TITULO
		'Tiend Client'															, ; //X3_TITSPA
		'Custom.Store'															, ; //X3_TITENG
		'Loja do Cliente'														, ; //X3_DESCRIC
		'Tienda del Cliente'													, ; //X3_DESCSPA
		'Customer store'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"ExistCpo('SA1',M->NPL_CODCLI+M->NPL_LOJCLI)"							, ; //X3_VALID
		cX3_Usado																, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		cX3_Reserv																, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		'S'																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'002'																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		} ) //X3_PYME
EndIf

If !SX3->(dbSeek("NPL_NOMCLI"))

	SX3->(dbSeek("NPK_NOMCLI"))
	cX3_Usado := SX3->X3_USADO
	cX3_Reserv:= SX3->X3_RESERV

	aAdd( aSX3, { ;
		'NPL'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'NPL_NOMCLI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome Cliente'															, ; //X3_TITULO
		'Nomb Cliente'															, ; //X3_TITSPA
		'Custom. Name'															, ; //X3_TITENG
		'Nome do Cliente'														, ; //X3_DESCRIC
		'Nombre del Cliente'													, ; //X3_DESCSPA
		'Customer name'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		""																		, ; //X3_VALID
		cX3_Usado																, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		cX3_Reserv																, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		} ) //X3_PYME
EndIf

If !SX3->(dbSeek("NPL_SAFRA"))

	SX3->(dbSeek("NPO_SAFRA"))
	cX3_Usado := SX3->X3_USADO
	cX3_Reserv:= SX3->X3_RESERV

	aAdd( aSX3, { ;
		'NPL'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'NPL_SAFRA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Safra'																	, ; //X3_TITULO
		'Cosecha'																, ; //X3_TITSPA
		'Grop'																	, ; //X3_TITENG
		'Codigo da safra'														, ; //X3_DESCRIC
		'Codigo de la Cosecha'													, ; //X3_DESCSPA
		'Grop code'		 														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"ExistCpo('NN1')"														, ; //X3_VALID
		cX3_Usado																, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'NN1'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		cX3_Reserv																, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		} ) //X3_PYME
EndIf

If !SX3->(dbSeek("NPL_ARM"))

	SXG->(dbSeek("024"))  // Armazem
	SX3->(dbSeek("NPK_ARM"))
	cX3_Usado := SX3->X3_USADO
	cX3_Reserv:= SX3->X3_RESERV

	aAdd( aSX3, { ;
		'NPL'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'NPL_ARM'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		SXG->XG_SIZE															, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Armazem'																, ; //X3_TITULO
		'Almacen'																, ; //X3_TITSPA
		'Warehouse'																, ; //X3_TITENG
		'Codigo do Armazem'														, ; //X3_DESCRIC
		'Codigo del Almacen'													, ; //X3_DESCSPA
		'Warehouse code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"ExistCpo('NNR')"														, ; //X3_VALID
		cX3_Usado																, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'NNR'																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		cX3_Reserv																, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'024'																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		} ) //X3_PYME
EndIf

If !SX3->(dbSeek("NPL_ENBRUT"))

	SX3->(dbSeek("NPI_OBS"))
	cX3_Usado := SX3->X3_USADO
	cX3_Reserv:= SX3->X3_RESERV

	aAdd( aSX3, { ;
		'NPL'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'NPL_ENBRUT'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		14																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Ent. Bruto'																	, ; //X3_TITULO
		'Ent. Bruto'																, ; //X3_TITSPA
		'Gross Inflow'																	, ; //X3_TITENG
		'Total de Entrada Bruto'														, ; //X3_DESCRIC
		'Total de Entrada Bruto'													, ; //X3_DESCSPA
		'Gross Inflow Total'		 														, ; //X3_DESCENG
		'@E 999,999,999.99'																	, ; //X3_PICTURE
		""														, ; //X3_VALID
		cX3_Usado																, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		cX3_Reserv																, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		} ) //X3_PYME
EndIf

If !SX3->(dbSeek("NPL_ENDESC"))

	SX3->(dbSeek("NPI_OBS"))
	cX3_Usado := SX3->X3_USADO
	cX3_Reserv:= SX3->X3_RESERV

	aAdd( aSX3, { ;
		'NPL'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'NPL_ENDESC'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		14																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Ent. Desc.'																	, ; //X3_TITULO
		'Ent. Desc.'																, ; //X3_TITSPA
		'Disc. Inflow'																	, ; //X3_TITENG
		'Total de Entrada Desconto'														, ; //X3_DESCRIC
		'Total Entrada Descuento'													, ; //X3_DESCSPA
		'Discount Inflow Total'		 														, ; //X3_DESCENG
		'@E 999,999,999.99'																	, ; //X3_PICTURE
		""														, ; //X3_VALID
		cX3_Usado																, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		cX3_Reserv																, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		} ) //X3_PYME
EndIf

If !SX3->(dbSeek("NPL_ENEXTR"))

	SX3->(dbSeek("NPI_OBS"))
	cX3_Usado := SX3->X3_USADO
	cX3_Reserv:= SX3->X3_RESERV

	aAdd( aSX3, { ;
		'NPL'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'NPL_ENEXTR'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		14																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Ent. Extra'																	, ; //X3_TITULO
		'Ent. Extra'																, ; //X3_TITSPA
		'Extra Inflow'																	, ; //X3_TITENG
		'Total de Entrada Extra'														, ; //X3_DESCRIC
		'Total de Entrada Extra'													, ; //X3_DESCSPA
		'Extra Inflow Total'		 														, ; //X3_DESCENG
		'@E 999,999,999.99'																	, ; //X3_PICTURE
		""														, ; //X3_VALID
		cX3_Usado																, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		cX3_Reserv																, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		} ) //X3_PYME
EndIf

If !SX3->(dbSeek("NPL_ENLIQU"))

	SX3->(dbSeek("NPI_OBS"))
	cX3_Usado := SX3->X3_USADO
	cX3_Reserv:= SX3->X3_RESERV

	aAdd( aSX3, { ;
		'NPL'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'NPL_ENLIQU'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		14																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Ent. Liqu.'																	, ; //X3_TITULO
		'Ent. Neto'																, ; //X3_TITSPA
		'Net Inflow'																	, ; //X3_TITENG
		'Total de Entrada Liquido'														, ; //X3_DESCRIC
		'Total de Entrada Neto'													, ; //X3_DESCSPA
		'Net Inflow Total'		 														, ; //X3_DESCENG
		'@E 999,999,999.99'																	, ; //X3_PICTURE
		""														, ; //X3_VALID
		cX3_Usado																, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		cX3_Reserv																, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		} ) //X3_PYME
EndIf

If !SX3->(dbSeek("NPL_ENTRFS"))

	SX3->(dbSeek("NPI_OBS"))
	cX3_Usado := SX3->X3_USADO
	cX3_Reserv:= SX3->X3_RESERV

	aAdd( aSX3, { ;
		'NPL'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'NPL_ENTRFS'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		14																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Ent. Transf.'																	, ; //X3_TITULO
		'Ent. Transf.'																, ; //X3_TITSPA
		'Transf.Inflw'																	, ; //X3_TITENG
		'Total de Entrada Transfer'														, ; //X3_DESCRIC
		'Total de Entrada Transfer'													, ; //X3_DESCSPA
		'Transfer Inflow Total'		 														, ; //X3_DESCENG
		'@E 999,999,999.99'																	, ; //X3_PICTURE
		""														, ; //X3_VALID
		cX3_Usado																, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		cX3_Reserv																, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		} ) //X3_PYME
EndIf


If !SX3->(dbSeek("NPL_SDBRUT"))

	SX3->(dbSeek("NPI_OBS"))
	cX3_Usado := SX3->X3_USADO
	cX3_Reserv:= SX3->X3_RESERV

	aAdd( aSX3, { ;
		'NPL'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'NPL_SDBRUT'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		14																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Sai. Bruto'																	, ; //X3_TITULO
		'Sai. Bruto'																, ; //X3_TITSPA
		'Gross Outfl.'																	, ; //X3_TITENG
		'Total de Saida Bruto'														, ; //X3_DESCRIC
		'Total de Salida Bruto'													, ; //X3_DESCSPA
		'Gross Outflow Total'		 														, ; //X3_DESCENG
		'@E 999,999,999.99'																	, ; //X3_PICTURE
		""														, ; //X3_VALID
		cX3_Usado																, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		cX3_Reserv																, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		} ) //X3_PYME
EndIf

If !SX3->(dbSeek("NPL_SDDESC"))

	SX3->(dbSeek("NPI_OBS"))
	cX3_Usado := SX3->X3_USADO
	cX3_Reserv:= SX3->X3_RESERV

	aAdd( aSX3, { ;
		'NPL'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'NPL_SDDESC'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		14																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Sai. Desc.'																	, ; //X3_TITULO
		'Sal. Desc.'																, ; //X3_TITSPA
		'Disc. Outfl.'																	, ; //X3_TITENG
		'Total de Saida Desconto'														, ; //X3_DESCRIC
		'Total de Salida Descuento'													, ; //X3_DESCSPA
		'Discount Outflow Total'		 														, ; //X3_DESCENG
		'@E 999,999,999.99'																	, ; //X3_PICTURE
		""														, ; //X3_VALID
		cX3_Usado																, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		cX3_Reserv																, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		} ) //X3_PYME
EndIf

If !SX3->(dbSeek("NPL_SDEXTR"))

	SX3->(dbSeek("NPI_OBS"))
	cX3_Usado := SX3->X3_USADO
	cX3_Reserv:= SX3->X3_RESERV

	aAdd( aSX3, { ;
		'NPL'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'NPL_SDEXTR'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		14																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Sai. Extra'																	, ; //X3_TITULO
		'Sal. Extra'																, ; //X3_TITSPA
		'Extra Outfl.'																	, ; //X3_TITENG
		'Total de Saida Extra'														, ; //X3_DESCRIC
		'Total de Salida Extra'													, ; //X3_DESCSPA
		'Extra Outflow Total'		 														, ; //X3_DESCENG
		'@E 999,999,999.99'																	, ; //X3_PICTURE
		""														, ; //X3_VALID
		cX3_Usado																, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		cX3_Reserv																, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		} ) //X3_PYME
EndIf

If !SX3->(dbSeek("NPL_SDLIQU"))

	SX3->(dbSeek("NPI_OBS"))
	cX3_Usado := SX3->X3_USADO
	cX3_Reserv:= SX3->X3_RESERV

	aAdd( aSX3, { ;
		'NPL'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'NPL_SDLIQU'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		14																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Sai. Liqu.'																	, ; //X3_TITULO
		'Sal. Neto'																, ; //X3_TITSPA
		'Net Outflow'																	, ; //X3_TITENG
		'Total de Saida Liquido'														, ; //X3_DESCRIC
		'Total de Salida Neto'													, ; //X3_DESCSPA
		'Net Outflow Total'		 														, ; //X3_DESCENG
		'@E 999,999,999.99'																	, ; //X3_PICTURE
		""														, ; //X3_VALID
		cX3_Usado																, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		cX3_Reserv																, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		} ) //X3_PYME
EndIf

If !SX3->(dbSeek("NPL_SDTRFS"))

	SX3->(dbSeek("NPI_OBS"))
	cX3_Usado := SX3->X3_USADO
	cX3_Reserv:= SX3->X3_RESERV

	aAdd( aSX3, { ;
		'NPL'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'NPL_SDTRFS'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		14																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Sai. Transf.'																	, ; //X3_TITULO
		'Sal. Transf.'																, ; //X3_TITSPA
		'Transf. Outf'																	, ; //X3_TITENG
		'Total de Saida Transfer.'														, ; //X3_DESCRIC
		'Total de Salida Transfer'													, ; //X3_DESCSPA
		'Transfer Outflow Total'		 														, ; //X3_DESCENG
		'@E 999,999,999.99'																	, ; //X3_PICTURE
		""														, ; //X3_VALID
		cX3_Usado																, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		cX3_Reserv																, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		} ) //X3_PYME
EndIf

If !SX3->(dbSeek("NPL_SALDO"))

	SX3->(dbSeek("NPI_OBS"))
	cX3_Usado := SX3->X3_USADO
	cX3_Reserv:= SX3->X3_RESERV

	aAdd( aSX3, { ;
		'NPL'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'NPL_SALDO'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		14																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Saldo'																	, ; //X3_TITULO
		'Saldo'																, ; //X3_TITSPA
		'Balance'																	, ; //X3_TITENG
		'Saldo do Cliente'														, ; //X3_DESCRIC
		'Saldo del Cliente'													, ; //X3_DESCSPA
		'Customer balance'		 														, ; //X3_DESCENG
		'@E 999,999,999.99'																	, ; //X3_PICTURE
		""														, ; //X3_VALID
		cX3_Usado																, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		cX3_Reserv																, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		} ) //X3_PYME
EndIf

dbSelectArea("SX3")
SX3->(DbSetOrder(2))

If SXG->(dbSeek("018")) // No.Documento

	If SX3->(dbSeek("NO1_NUMERO")) .And. (SX3->X3_GRPSXG <> "018" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "018"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NO1"}) == 0
				Aadd(aSX3,{"NO1"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf       
	
	If SX3->(dbSeek("NO2_NUMCP")) .And. (SX3->X3_GRPSXG <> "018" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "018"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NO2"}) == 0
				Aadd(aSX3,{"NO2"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf          
	
	If SX3->(dbSeek("NO3_NUMCP")) .And. (SX3->X3_GRPSXG <> "018" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "018"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NO3"}) == 0
				Aadd(aSX3,{"NO3"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	
	If SX3->(dbSeek("NO7_NUMERO")) .And. (SX3->X3_GRPSXG <> "018" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "018"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NO7"}) == 0
				Aadd(aSX3,{"NO7"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf       
	
	If SX3->(dbSeek("NO8_NUMERO")) .And. (SX3->X3_GRPSXG <> "018" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "018"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NO8"}) == 0
				Aadd(aSX3,{"NO8"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf    
	
	If SX3->(dbSeek("NO8_NUMCT")) .And. (SX3->X3_GRPSXG <> "018" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "018"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NO8"}) == 0
				Aadd(aSX3,{"NO8"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf	
	
	If SX3->(dbSeek("NOA_NUMERO")) .And. (SX3->X3_GRPSXG <> "018" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "018"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NOA"}) == 0
				Aadd(aSX3,{"NOA"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf    

	If SX3->(dbSeek("NPA_NFSNUM")) .And. (SX3->X3_GRPSXG <> "018" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "018"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NPA"}) == 0
				Aadd(aSX3,{"NPA"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
	If SX3->(dbSeek("NQD_DOC")) .And. (SX3->X3_GRPSXG <> "018" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "018"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NQD"}) == 0
				Aadd(aSX3,{"NQD"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
	If SX3->(dbSeek("NQF_DOC")) .And. (SX3->X3_GRPSXG <> "018" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "018"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NQF"}) == 0
				Aadd(aSX3,{"NQF"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
	If SX3->(dbSeek("NQT_DOC")) .And. (SX3->X3_GRPSXG <> "018" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "018"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NQT"}) == 0
				Aadd(aSX3,{"NQT"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
EndIf

If SXG->(dbSeek("001"))  // Cod. Cliente/Fornec.
	If SX3->(dbSeek("NNR_CODCLI")) .And. (SX3->X3_GRPSXG <> "001" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "001"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NNR"}) == 0
				Aadd(aSX3,{"NNR"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
	If SX3->(dbSeek("NPA_CODCLI")) .And. (SX3->X3_GRPSXG <> "001" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "001"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NPA"}) == 0
				Aadd(aSX3,{"NPA"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("NPD_CODCLI")) .And. (SX3->X3_GRPSXG <> "001" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "001"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NPD"}) == 0
				Aadd(aSX3,{"NPD"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
	If SX3->(dbSeek("NPI_CDCLIO")) .And. (SX3->X3_GRPSXG <> "001" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "001"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NPI"}) == 0
				Aadd(aSX3,{"NPI"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
	If SX3->(dbSeek("NPI_CDCLID")) .And. (SX3->X3_GRPSXG <> "001" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "001"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NPI"}) == 0
				Aadd(aSX3,{"NPI"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
	If SX3->(dbSeek("NPK_CODCLI")) .And. (SX3->X3_GRPSXG <> "001" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "001"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NPK"}) == 0
				Aadd(aSX3,{"NPK"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
	If SX3->(dbSeek("NPL_CODCLI")) .And. (SX3->X3_GRPSXG <> "001" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "001"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NPL"}) == 0
				Aadd(aSX3,{"NPL"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
	If SX3->(dbSeek("NPO_CODCLI")) .And. (SX3->X3_GRPSXG <> "001" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "001"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NPO"}) == 0
				Aadd(aSX3,{"NPO"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
	If SX3->(dbSeek("NPR_CODCLI")) .And. (SX3->X3_GRPSXG <> "001" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "001"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NPR"}) == 0
				Aadd(aSX3,{"NPR"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
EndIf

If SXG->(dbSeek("002")) // Loja Cli/Forn.

	If SX3->(dbSeek("NNR_LOJCLI")) .And. (SX3->X3_GRPSXG <> "002" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "002"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NNR"}) == 0
				Aadd(aSX3,{"NNR"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
	If SX3->(dbSeek("NPA_LOJCLI")) .And. (SX3->X3_GRPSXG <> "002" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "002"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NPA"}) == 0
				Aadd(aSX3,{"NPA"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
	If SX3->(dbSeek("NPD_LOJCLI")) .And. (SX3->X3_GRPSXG <> "002" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "002"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NPD"}) == 0
				Aadd(aSX3,{"NPD"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
	If SX3->(dbSeek("NPI_LJCLIO")) .And. (SX3->X3_GRPSXG <> "002" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "002"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NPI"}) == 0
				Aadd(aSX3,{"NPI"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
	If SX3->(dbSeek("NPI_LJCLID")) .And. (SX3->X3_GRPSXG <> "002" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "002"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NPI"}) == 0
				Aadd(aSX3,{"NPI"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
	If SX3->(dbSeek("NPK_LOJCLI")) .And. (SX3->X3_GRPSXG <> "002" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "002"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NPK"}) == 0
				Aadd(aSX3,{"NPK"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
	If SX3->(dbSeek("NPL_LOJCLI")) .And. (SX3->X3_GRPSXG <> "002" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "002"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NPL"}) == 0
				Aadd(aSX3,{"NPL"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
	If SX3->(dbSeek("NPO_LOJCLI")) .And. (SX3->X3_GRPSXG <> "002" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "002"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NPO"}) == 0
				Aadd(aSX3,{"NPO"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
	If SX3->(dbSeek("NPR_LOJCLI")) .And. (SX3->X3_GRPSXG <> "002" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "002"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NPR"}) == 0
				Aadd(aSX3,{"NPR"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
EndIf

If SXG->(dbSeek("030"))  // Cod.Produto
	If SX3->(dbSeek("NPA_CODPRO")) .And. (SX3->X3_GRPSXG <> "030" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "030"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NPA"}) == 0
				Aadd(aSX3,{"NPA"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
EndIf

If SXG->(dbSeek("024"))  // Armazem

	If SX3->(dbSeek("NN2_ARMPAD")) .And. (SX3->X3_GRPSXG <> "024" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "024"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NN2"}) == 0
				Aadd(aSX3,{"NN2"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
	If SX3->(dbSeek("NPD_ARM")) .And. (SX3->X3_GRPSXG <> "024" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "024"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NPD"}) == 0
				Aadd(aSX3,{"NPD"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
	If SX3->(dbSeek("NPD_ARMDES")) .And. (SX3->X3_GRPSXG <> "024" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "024"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NPD"}) == 0
				Aadd(aSX3,{"NPD"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
	If SX3->(dbSeek("NPI_ARMDES")) .And. (SX3->X3_GRPSXG <> "024" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "024"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NPI"}) == 0
				Aadd(aSX3,{"NPI"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
	If SX3->(dbSeek("NPL_ARM")) .And. (SX3->X3_GRPSXG <> "024" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "024"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NPL"}) == 0
				Aadd(aSX3,{"NPL"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
	If SX3->(dbSeek("NQD_LOCAL")) .And. (SX3->X3_GRPSXG <> "024" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "024"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NQD"}) == 0
				Aadd(aSX3,{"NQD"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
	If SX3->(dbSeek("NQT_ARMDES")) .And. (SX3->X3_GRPSXG <> "024" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "024"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NQT"}) == 0
				Aadd(aSX3,{"NQT"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
	If SX3->(dbSeek("NQT_ARMORI")) .And. (SX3->X3_GRPSXG <> "024" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "024"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NQT"}) == 0
				Aadd(aSX3,{"NQT"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf

EndIf

If SXG->(dbSeek("003"))  // Cta.Contabil
	If SX3->(dbSeek("NQD_CONTA")) .And. (SX3->X3_GRPSXG <> "003" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "003"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NQD"}) == 0
				Aadd(aSX3,{"NQD"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
EndIf
If SXG->(dbSeek("005"))  // Item Cta.Contabil
	If SX3->(dbSeek("NQD_ITEM")) .And. (SX3->X3_GRPSXG <> "005" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "005"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NQD"}) == 0
				Aadd(aSX3,{"NQD"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
EndIf
If SXG->(dbSeek("004"))  // CCusto
	If SX3->(dbSeek("NQD_CC")) .And. (SX3->X3_GRPSXG <> "004" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "004"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NQD"}) == 0
				Aadd(aSX3,{"NQD"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
EndIf
If SXG->(dbSeek("006"))  // CLVL
	If SX3->(dbSeek("NQD_CLVL")) .And. (SX3->X3_GRPSXG <> "006" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "006"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "NQD"}) == 0
				Aadd(aSX3,{"NQD"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()
	EndIf
EndIf

nAtuParci := 0
oMtParci:nTotal := Len(aSX3)
For i:= 1 To Len(aSX3)
	oAtuParc1:cCaption := STR0051+ aSX3[i,1]//"Atualizando a estrutura do arquivo "
    If Len(aSX3[i]) > 1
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
	EndIf
	If !(aSX3[i,1]$cAlias)
		cAlias += aSX3[i,1]+"/"
		aAdd(aArqUpd,aSX3[i,1])
		If aSX3[i,1] = 'NPL'
			cTexto += STR0051+ aSX3[i,1] + PULALINHA//"Atualizada a estrutura do arquivo: "	
		Else
			cTexto += STR0055+ aSX3[i,1] + PULALINHA//"Atualizado dicionário para a tabela: "
		EndIf
	EndIf
	oMtParci:Set(++nAtuParci); SysRefresh()
Next i
dbSelectArea("SX3")
dbSetOrder(2)
Return cTexto

oMtParci:Set(++nAtuParci)
SysRefresh()

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AGRAtuSX7 ³ Autor ³ Ricardo Berti       	³ Data ³ 28/03/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ajusta gatilhos											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAAGR                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AGRAtuSX7()
Local cTexto  := ""

nAtuParci     	:= 0
oMtParci:nTotal := 2

dbSelectArea("SX7")
dbSetOrder(1)
If !dbSeek("NPL_CODCLI")
	RecLock("SX7",.T.)   
	Replace X7_CAMPO	With "NPL_CODCLI"
	Replace X7_SEQUENC	With "001"
	Replace X7_REGRA 	With "M->NPL_NOMCLI := SA1->A1_NOME"
	Replace X7_CDOMIN   With "NPL_NOMCLI"
	Replace X7_TIPO 	With "P"
	Replace X7_SEEK     With "S"
	Replace X7_ALIAS    With "SA1"	
	Replace X7_ORDEM 	With 1
	Replace X7_CHAVE 	With "xFilial('SA1')+M->NPL_CODCLI"
	Replace X7_PROPRI 	With "S"
	Replace X7_CONDIC 	With ''
	MsUnLock()

	cTexto += STR0063+SX7->X7_CAMPO +PULALINHA // "Criado novo gatilho no dicionário de dados: "
EndIf
oMtParci:Set(++nAtuParci)

If !dbSeek("NPL_LOJCLI")
	RecLock("SX7",.T.)   
	Replace X7_CAMPO	With "NPL_LOJCLI"
	Replace X7_SEQUENC	With "001"
	Replace X7_REGRA 	With "M->NPL_NOMCLI := SA1->A1_NOME"
	Replace X7_CDOMIN   With "NPL_NOMCLI"
	Replace X7_TIPO 	With "P"
	Replace X7_SEEK     With "S"
	Replace X7_ALIAS    With "SA1"	
	Replace X7_ORDEM 	With 1
	Replace X7_CHAVE 	With "xFilial('SA1')+M->NPL_CODCLI+M->NPL_LOJCLI"
	Replace X7_PROPRI 	With "S"
	Replace X7_CONDIC 	With ''
	MsUnLock()

	cTexto += STR0063+SX7->X7_CAMPO +PULALINHA // "Criado novo gatilho no dicionário de dados: "
EndIf
oMtParci:Set(++nAtuParci)

Return cTexto            