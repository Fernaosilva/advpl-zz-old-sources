#INCLUDE 'PROTHEUS.CH'
#INCLUDE "TBICONN.CH"
#INCLUDE "FILEIO.CH" 
#INCLUDE "UPDCOM14.CH"
#DEFINE PULALINHA CHR(13)+CHR(10)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    | UPDCOM15 ³ Autor ³Andre Anjos		    ³ Data ³ 11/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Update para implementacao da integracao Protheus X ACC.	  |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACOM													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UPDCOM15()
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
±±³Funcao    ³AjustaTabs³ Autor ³Andre Anjos		    ³ Data ³11/05/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao principal do UPD						              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDCOM15                                                   ³±±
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
			
			oAtuTotal:cCaption := STR0040 +"SX1"//"Atualizando o arquivo "
			cTexto += COMAtuSX1()
			oMtTotal:Set(++nAtuTotal)
								
			oAtuTotal:cCaption := STR0040 +"SX2"//"Atualizando o arquivo "
			cTexto += COMAtuSX2()
			oMtTotal:Set(++nAtuTotal)

			oAtuTotal:cCaption := STR0040 +"SX3"//"Atualizando o arquivo "
			cTexto += COMAtuSX3()
			oMtTotal:Set(++nAtuTotal)					

			oAtuTotal:cCaption := STR0040 +"SIX"//"Atualizando o arquivo "
			cTexto += COMAtuSIX()
			oMtTotal:Set(++nAtuTotal)
		
			oAtuTotal:cCaption := STR0040 +"SX6"//"Atualizando o arquivo "
			cTexto += COMAtuSX6()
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
	//Limpa a variavel para a proxima empresa                                    
	cJaProc := ""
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
±±³Fun‡…o    ³OpenSM0    ³ Autor ³Andre Anjos	        ³ Data ³11/05/2009³±±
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
±±³Funcao    ³COMAtuDir ³ Autor ³ Andre Anjos          	³ Data ³ 14/03/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria os diretorios para guardar os arquivos XML.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACOM                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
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
±±³Funcao    ³COMAtuSX1 ³ Autor ³ Andre Anjos          	³ Data ³ 11/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria a opcao Ambiente Colaborativo no MATA130 e MATA134    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACOM                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function COMAtuSX1()
Local cTexto 	:= ""
Local aHelpP132 := {}
Local aHelpE132 := {}
Local aHelpS132 := {}
Local aHelpP134 := {}
Local aHelpE134 := {}
Local aHelpS134 := {}
	
nAtuParci     	:= 0
oMtParci:nTotal := 11

dbSelectArea("SX1")
dbSetOrder(1)
If !dbSeek(PadR("MTA132",Len(X1_GRUPO))+"01")
	aAdd( aHelpP132, "Solicitação de compra inicial a ser filtrada." )
	aAdd( aHelpE132, "Inicial purchase request to be filtered." )
	aAdd( aHelpS132, "Solicitud de compra inicial a ser filtrada." )

	PutSx1("MTA132","01","De Solicitação ?","¿De Solicitud ?","From request ?","mv_ch1","C",6,0,0,;
	"G","","","","","mv_par01","","","","","","","","","","","","","","","","",aHelpP132,aHelpE132,aHelpS132)
	
	cTexto += STR0059 +"MTA132/01" +PULALINHA  //"Criada nova pergunta para o programa MATA132: "	
    aHelpP132 := {}
    aHelpE132 := {}
    aHelpS132 := {}	
EndIf
oMtParci:Set(++nAtuParci)

If !dbSeek(PadR("MTA132",Len(X1_GRUPO))+"02")
	Aadd( aHelpP132, "Solicitação de compra final a ser filtrada." )
	Aadd( aHelpE132, "Final purchase request to be filtered." )
	Aadd( aHelpS132, "Solicitud de compra final a ser filtrada." )

	PutSx1("MTA132","02","Até Solicitação ?","¿A Solicitud ?","To request ?","mv_ch2","C",6,0,0,;
	"G","","","","","mv_par02","","","","","","","","","","","","","","","","",aHelpP132,aHelpE132,aHelpS132)

	cTexto += STR0059 +"MTA132/02" +PULALINHA //"Criada nova pergunta para o programa MATA132: "	
    aHelpP132 := {}
    aHelpE132 := {}
    aHelpS132 := {}
EndIf
oMtParci:Set(++nAtuParci)

If !dbSeek(PadR("MTA132",Len(X1_GRUPO))+"03")
	Aadd( aHelpP132, "Data de emissão inicial a ser filtrada." )
	Aadd( aHelpE132, "Begin issue date to be filtered." )
	Aadd( aHelpS132, "Fecha de emisión inicial a ser filtrada." )
	
	PutSx1("MTA132","03","Dt Emissão Inicial ?","¿De Fecha Emision ?","Initial Issue Date ?","mv_ch3","D",8,0,0,;
	"G","","","","","mv_par03","","","","","","","","","","","","","","","","",aHelpP132,aHelpE132,aHelpS132)

	cTexto += STR0059 +"MTA132/03" +PULALINHA //"Criada nova pergunta para o programa MATA132: "	
	aHelpP132 := {}
    aHelpE132 := {}
    aHelpS132 := {}
EndIf
oMtParci:Set(++nAtuParci)

If !dbSeek(PadR("MTA132",Len(X1_GRUPO))+"04")
	Aadd( aHelpP132, "Data de emissão final a ser filtrada." )
	Aadd( aHelpE132, "Ending issue date to be filtered." )
	Aadd( aHelpS132, "Fecha de emisión final a ser filtrada." )

	PutSx1("MTA132","04","Dt Emissão Final ?","¿A Fecha Emision ?","Final Issue Date ?","mv_ch4","D",8,0,0,;
	"G","","","","","mv_par04","","","","","","","","","","","","","","","","",aHelpP132,aHelpE132,aHelpS132)

	cTexto += STR0059 +"MTA132/04" +PULALINHA //"Criada nova pergunta para o programa MATA132: "	
	aHelpP132 := {}
    aHelpE132 := {}
    aHelpS132 := {}
EndIf
oMtParci:Set(++nAtuParci)

If !dbSeek(PadR("MTA132",Len(X1_GRUPO))+"05")	
	Aadd( aHelpP132, "Informe ao sistema qual tabela deverá " )
	Aadd( aHelpP132, "ser considerada para obtenção dos     " )
	Aadd( aHelpP132, "fornecedores do produto.              " )
	
	Aadd( aHelpE132, "Indicate to the system witch table" )
	Aadd( aHelpE132, "must be loaded to get the products ")
	Aadd( aHelpE132, "suppliers." 						   )
	
	Aadd( aHelpS132, "Informe al sistema cual tabla deberá  " )
	Aadd( aHelpS132, "ser considerada para obtención de los " )
	Aadd( aHelpS132, "proveedores del producto.             " )
	
	PutSx1("MTA132","05","Utiliza amarração ?","¿Utiliza Vinculo ?","Use Binding ?","mv_ch5","N",1,0,1,;
	"C","","","","","mv_par05","Produto","Producto","Product","","Grupo","Grupo","Group","Ambos","Ambos","Both","","","","","","",aHelpP132,aHelpE132,aHelpS132)

	cTexto += STR0059 +"MTA132/05" +PULALINHA //"Criada nova pergunta para o programa MATA132: "	
	aHelpP132 := {}
    aHelpE132 := {}
    aHelpS132 := {}
EndIf
oMtParci:Set(++nAtuParci)

If !dbSeek(PadR("MTA134",Len(X1_GRUPO))+"01")
	Aadd( aHelpP134, "C.Custo inicial a ser filtrada." )
	Aadd( aHelpE134, "Inicial C.Center to be filtered" )
	Aadd( aHelpS134, "C.Coste inicial a ser filtrada" )

	
	PutSx1("MTA134","01","De C.Custo ?","¿De C.Costo ?","From C.Center ?","mv_ch1","C",9,0,0,"G","","","","",;
	"mv_par01","","","","","","","","","","","","","","","","",aHelpP134,aHelpE134,aHelpS134)
	
	cTexto += STR0059 +"MTA134/01" +PULALINHA //"Criada nova pergunta para o programa MATA132: "	
    aHelpP134 := {}
    aHelpE134 := {}
    aHelpS134 := {}	
EndIf
oMtParci:Set(++nAtuParci)

If !dbSeek(PadR("MTA134",Len(X1_GRUPO))+"02")
	Aadd( aHelpP134, "C.Custo final a ser filtrada." )
	Aadd( aHelpE134, "Ending C.Center to be filtered" )
	Aadd( aHelpS134, "C.Coste final a ser filtrada" )

	PutSx1("MTA134","02","Até C.Custo ?","¿A C.Costo ?","To C.Center ?","mv_ch2","C",9,0,0,"G","","","","",;
	"mv_par02","","","","","","","","","","","","","","","","",aHelpP134,aHelpE134,aHelpS134)
	
	cTexto += STR0059 +"MTA134/02" +PULALINHA //"Criada nova pergunta para o programa MATA132: "	
	aHelpP134 := {}
    aHelpE134 := {}
    aHelpS134 := {}
EndIf
oMtParci:Set(++nAtuParci)

If !dbSeek(PadR("MTA134",Len(X1_GRUPO))+"03")
	Aadd( aHelpP134, "Un. medida inicial a ser filtrada." )
	Aadd( aHelpE134, "Inicial measure unit to be filtered." )
	Aadd( aHelpS134, "Un. medida Inicial a ser filtrada." )

	PutSx1("MTA134","03","De Un. Medida ?","¿De Un. Medida ?","From Measure Unit ?","mv_ch3","C",2,0,0,"G","","","","",;
	"mv_par03","","","","","","","","","","","","","","","","",aHelpP134,aHelpE134,aHelpS134)
	
	cTexto += STR0059 +"MTA134/03" +PULALINHA //"Criada nova pergunta para o programa MATA132: "	
	aHelpP134 := {}
    aHelpE134 := {}
    aHelpS134 := {}
EndIf
oMtParci:Set(++nAtuParci)

If !dbSeek(PadR("MTA134",Len(X1_GRUPO))+"04")
	Aadd( aHelpP134, "Un. medida final a ser filtrada." )
	Aadd( aHelpE134, "Ending measure unit to be filtered." )
	Aadd( aHelpS134, "Un. medida final a ser filtrada." )
	
	PutSx1("MTA134","04","Até Un. Medida ?","¿A Un. Medida ?","To Measure Unit ?","mv_ch4","C",2,0,0,"G","","","","",;
	"mv_par04","","","","","","","","","","","","","","","","",aHelpP134,aHelpE134,aHelpS134)
	
	cTexto += STR0059 +"MTA134/04" +PULALINHA //"Criada nova pergunta para o programa MATA132: "	
	aHelpP134 := {}
    aHelpE134 := {}
    aHelpS134 := {}	
EndIf
oMtParci:Set(++nAtuParci)

If !dbSeek(PadR("MTA134",Len(X1_GRUPO))+"05")
	Aadd( aHelpP134, "Cond. pagamento inicial a ser filtrado." )
	Aadd( aHelpE134, "Inicial payment term to be filtered." )
	Aadd( aHelpS134, "Cond. pago inicial a ser filtrado." )

	PutSx1("MTA134","05","De Codigo ?","¿De Codigo ?","From Code ?","mv_ch5","C",3,0,0,"G","","","","",;
	"mv_par05","","","","","","","","","","","","","","","","",aHelpP134,aHelpE134,aHelpS134)
	
	cTexto += STR0059 +"MTA134/05" +PULALINHA //"Criada nova pergunta para o programa MATA132: "	
	aHelpP134 := {}
    aHelpE134 := {}
    aHelpS134 := {}	
EndIf
oMtParci:Set(++nAtuParci)

If !dbSeek(PadR("MTA134",Len(X1_GRUPO))+"06")
	Aadd( aHelpP134, "Cond. pagamento final a ser filtrado." )
	Aadd( aHelpE134, "Ending payment term to be filtered." )
	Aadd( aHelpS134, "Cond. pago final a ser filtrado." )
	
	PutSx1("MTA134","06","Até Codigo ?","¿A Codigo ?","To Code ?","mv_ch6","C",3,0,0,"G","","","","",;
	"mv_par06","","","","","","","","","","","","","","","","",aHelpP134,aHelpE134,aHelpS134)
	
	cTexto += STR0059 +"MTA134/06" +PULALINHA //"Criada nova pergunta para o programa MATA132: "	
	aHelpP134 := {}
    aHelpE134 := {}
    aHelpS134 := {}	
EndIf
    
Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³COMAtuSX2 ³ Autor ³ Andre Anjos          	³ Data ³ 11/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria a tabela SCZ						                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACOM                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function COMAtuSX2()
Local cTexto  := ""
Local cPath   := ""

nAtuParci     	:= 0
oMtParci:nTotal := 1

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("SC8")
cPath := SX2->X2_PATH
If !dbSeek("SCZ")
	RecLock("SX2",.T.)
	Replace X2_CHAVE With "SCZ"
	Replace X2_PATH  With cPath
	Replace X2_ARQUIVO With "SCZ"+SM0->M0_CODIGO+"0"
	Replace X2_NOME With "Monitor ACC"
	Replace X2_NOMESPA With "Monito ACC"
	Replace X2_NOMEENG With "ACC's Monitor"
	Replace X2_MODO With "C"
	Replace X2_PYME With "N"
	Replace X2_MODULO With 2
	MsUnLock()

	cTexto += STR0056 +"SCZ" +PULALINHA //"Criada nova tabela no dicionário de dados: "	
EndIf
oMtParci:Set(++nAtuParci)

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³COMAtuSIX ³ Autor ³ Andre Anjos          	³ Data ³ 11/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria indices da tabela SGI						          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACOM                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function COMAtuSIX()
Local cTexto  := ""
Local nOrdem  := 0

nAtuParci     	:= 0
oMtParci:nTotal := 5

dbSelectArea("SIX")
dbSetOrder(1)
If !dbSeek("SCZ1")
	RecLock("SIX",.T.)
	Replace INDICE With "SCZ"
	Replace ORDEM With "1"
	Replace CHAVE With "CZ_FILIAL+DToS(CZ_DATA)+CZ_HORA"
	Replace DESCRICAO With "Data+Hora"
	Replace DESCSPA With "Data+Hora"
	Replace DESCENG With "Date+Hour"
	Replace PROPRI With "S"
	Replace SHOWPESQ With "S"
	MsUnLock()
	cTexto += STR0057 +"SCZ/1" +PULALINHA //"Criado novo índice no dicionário de dados: "	
EndIf
oMtParci:Set(++nAtuParci)

If !dbSeek("SCZ2")
	RecLock("SIX",.T.)
	Replace INDICE With "SCZ"
	Replace ORDEM With "2"
	Replace CHAVE With "CZ_FILIAL+CZ_DOC506"
	Replace DESCRICAO With "Doc. 506"
	Replace DESCSPA With "Doc. 506"
	Replace DESCENG With "Doc. 506"
	Replace PROPRI With "S"
	Replace SHOWPESQ With "N"
	MsUnLock()
	cTexto += STR0057 +"SCZ/2" +PULALINHA
EndIf
oMtParci:Set(++nAtuParci)

If !dbSeek("SCZ3")
	RecLock("SIX",.T.)
	Replace INDICE With "SCZ"
	Replace ORDEM With "3"
	Replace CHAVE With "CZ_FILIAL+CZ_ARQUIVO"
	Replace DESCRICAO With "Arquivo"
	Replace DESCSPA With "Archivo"
	Replace DESCENG With "File"
	Replace PROPRI With "S"
	Replace SHOWPESQ With "N"
	MsUnLock()
	cTexto += STR0057 +"SCZ/3" +PULALINHA
EndIf
oMtParci:Set(++nAtuParci)

SIX->(dbSeek("SC9"))
SIX->(dbSkip(-1))
nOrdem := SIX->(ORDEM)
If !dbSeek("SC8"+cValToChar(nOrdem)) .Or. AllTrim(CHAVE) # "C8_FILIAL+C8_ACCNUM+C8_ACCITEM+C8_FORNECE+C8_LOJA"
	nOrdem := Soma1(SIX->(ORDEM))
	RecLock("SIX",!dbSeek("SC8"+CValToChar(nOrdem)))
	Replace INDICE With "SC8"
	Replace ORDEM With CvalToChar(nOrdem)
	Replace CHAVE With "C8_FILIAL+C8_ACCNUM+C8_ACCITEM+C8_FORNECE+C8_LOJA"
	Replace DESCRICAO With "Cot. ACC + Item ACC + Fornecedor + Loja"
	Replace DESCSPA With "Cot. ACC + Item ACC + Proveedor + Tienda"
	Replace DESCENG With "ACC Quo. + ACC Item + Proveedor + Tienda"
	Replace PROPRI With "S"
	Replace SHOWPESQ With "S"
	Replace NICKNAME With "ACC"
	MsUnLock()
	cTexto += STR0057 +"SC8/"+CvalToChar(nOrdem)+PULALINHA
EndIf
oMtParci:Set(++nAtuParci)

SIX->(dbSeek("SC2"))
SIX->(dbSkip(-1))
nOrdem := SIX->(ORDEM)
If !dbSeek("SC1"+cValToChar(nOrdem)) .Or. AllTrim(CHAVE) # "C1_FILIAL+C1_ACCNUM+C1_ACCITEM"
	nOrdem := Soma1(SIX->(ORDEM))
	RecLock("SIX",!dbSeek("SC1"+cValToChar(nOrdem)))
	Replace INDICE With "SC1"
	Replace ORDEM With CvalToChar(nOrdem)
	Replace CHAVE With "C1_FILIAL+C1_ACCNUM+C1_ACCITEM"
	Replace DESCRICAO With "Sol. ACC + Item ACC"
	Replace DESCSPA With "Sol. ACC + Item ACC"
	Replace DESCENG With "ACC Cot. + ACC Item"
	Replace PROPRI With "S"
	Replace SHOWPESQ With "S"
	Replace NICKNAME With "ACC"
	MsUnLock()
	cTexto += STR0057 +"SC1/"+CvalToChar(nOrdem)+PULALINHA
EndIf
oMtParci:Set(++nAtuParci)

SIX->(dbSeek("SY2"))
SIX->(dbSkip(-1))
nOrdem := SIX->(ORDEM)
If !dbSeek("SY1"+cValToChar(nOrdem)) .Or. AllTrim(CHAVE) # "Y1_FILIAL+Y1_ACCID"
	nOrdem := Soma1(SIX->(ORDEM))
	RecLock("SIX",!dbSeek("SY1"+cValToChar(nOrdem)))
	Replace INDICE With "SY1"
	Replace ORDEM With CvalToChar(nOrdem)
	Replace CHAVE With "Y1_FILIAL+Y1_ACCID"
	Replace DESCRICAO With "Perfil ACC"
	Replace DESCSPA With "Perfil ACC"
	Replace DESCENG With "Prof. ACC"
	Replace PROPRI With "S"
	Replace SHOWPESQ With "N"
	Replace NICKNAME With "ACC"
	MsUnLock()
	cTexto += STR0057 +"SY1/"+CvalToChar(nOrdem)+PULALINHA
EndIf
oMtParci:Set(++nAtuParci)

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³COMATUSX3 ³ Autor ³Andre Anjos			³ Data ³ 11/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria dicionario para a tabela SGI		                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACOM                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function COMAtuSX3()
Local aSX3   	 := {}
Local aEstrut	 := {}
Local i      	 := 0    
Local j      	 := 0
Local cAlias 	 := ''   
Local cOrdem     := "01"
Local cTexto     := ""
Local cFilUsado  := ""
Local cFilReserv := ""
Local cUsado     := ""
Local cReserv    := ""
Local cUsado2    := ""
Local cReserv2   := ""
Local cUsado3    := ""
Local cReserv3   := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSX3 com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut := {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL"}

SX3->(dbSetOrder(2))
SX3->(dbSeek("C8_FILIAL"))
cFilUsado   := SX3->X3_USADO
cFilReserv  := SX3->X3_RESERV
SX3->(dbSeek("C8_DESPESA"))
cUsado  := SX3->X3_USADO
cReserv := SX3->X3_RESERV
SX3->(dbSeek("C8_ORIGEM"))
cUsado2  := SX3->X3_USADO
cReserv2 := SX3->X3_RESERV
SX3->(dbSeek("Y1_GRAPRCP"))
cUsado3  := SX3->X3_USADO
cReserv3 := SX3->X3_RESERV

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tabela SCZ - Monitor ACC ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(dbSeek("CZ_FILIAL"))
	aAdd(aSx3,{"SCZ","01","CZ_FILIAL","C",SX3->X3_TAMANHO,0,"Filial","Sucursal","Branch","Filial","Sucursal","Branch","@!","",cFilUsado,"","",1,cFilReserv,"","","S","N","V","R","","","","","","","","","","","S","",""})
EndIf
If !SX3->(dbSeek("CZ_STATUS"))
	aAdd(aSx3,{"SCZ","02","CZ_STATUS","C",1,0,"Status","Estatus","Status","Status da Mensagem","Estatus de la Mensaje","Message Status","","",cUsado,"","",1,cReserv,"","","S","N","V","R","","","1=Pendente ACC;2=Erro","1=Piendente ACC;2=Error","1=ACC Waiting;2=Error","","","","","","N","",""})

	PutSX1Help("PCZ_STATUS",;
				{"Situação da mensagem."},;
				{"Situacción de la mensaje."},;
				{"Message situattion."},;
				.T.)
EndIf
If !SX3->(dbSeek("CZ_DATA"))
	aAdd(aSx3,{"SCZ","03","CZ_DATA","D",8,0,"Data","Fecha","Date","Data do Evento","Fecha del Evento","Event Date","","",cUsado,"","",1,cReserv,"","","S","S","V","R","","","","","","","","","","","N","",""})

	PutSX1Help("PCZ_DATA",;
				{"Data da tentativa de envio/recebimento."},;
				{"Fecha de la tentativa de envío/recibimiento."},;
				{"Date of attempt to send/receive."},;
				.T.)
EndIf
If !SX3->(dbSeek("CZ_HORA"))
	aAdd(aSx3,{"SCZ","04","CZ_HORA","C",8,0,"Hora","Hora","Hour","Hora do Evento","Hora del Evento","Event Hour","","",cUsado,"","",1,cReserv,"","","S","S","V","R","","","","","","","","","","","N","",""})

	PutSX1Help("PCZ_HORA",;
				{"Hora da tentativa de envio/recebimento."},;
				{"Hora de la tentativa de envío/recibimiento."},;
				{"Hour of attempt to send/receive."},;
				.T.)
EndIf
If !SX3->(dbSeek("CZ_MSG"))
	aAdd(aSx3,{"SCZ","05","CZ_MSG","C",3,0,"Mensagem","Mensaje","Message","Código da Mensagem","Código de la Mensaje","Message Code","","",cUsado,"","",1,cReserv,"","","S","S","V","R","","","","","","","","","","","N","",""})

	PutSX1Help("PCZ_MSG",;
				{"Código que identifica a mensagem de","integração."},;
				{"Código que identifica el mensaje de","integracción."},;
				{"Message code wich identifies the ","integration."},;
				.T.)
EndIf	
If !SX3->(dbSeek("CZ_DOC506"))
	aAdd(aSx3,{"SCZ","06","CZ_DOC506","C",10,0,"Doc. 506","Doc. 506","506 Doc.","Documento 506","Documento 506","506 Document","","",cUsado2,"","",1,cReserv2,"","","S","N","V","R","","","","","","","","","","","N","",""})
	
	PutSX1Help("PCZ_DOC506",;
			{"Código da SC da mensagem."},;
			{"Código de la SC del mensaje."},;
			{"PR code of message."},;
			.T.)
EndIf
If !SX3->(dbSeek("CZ_ARQUIVO"))
	aAdd(aSx3,{"SCZ","07","CZ_ARQUIVO","C",100,0,"Arquivo","Ficheiro","File","Arquivo XML Gerado","Ficheiro XML Generado","XML File Generated","","",cUsado,"","",1,cReserv,"","","S","S","V","R","","","","","","","","","","","N","",""})

	PutSX1Help("PCZ_ARQUIVO",;
				{"Arquivo XML gerado a partir do evento."},;
				{"Archivo XML generado a partir del evento."},;
				{"XML file generated by the event."},;
				.T.)
EndIf
If !SX3->(dbSeek("CZ_CODLOG"))
	aAdd(aSx3,{"SCZ","08","CZ_CODLOG","C",6,0,"Cod. Log","Cod. Log","Log Code","Código do Log","Codigo del Log","Log Code","","",cUsado2,"","",1,cReserv2,"","","S","N","V","R","","","","","","","","","","","N","",""})
	
	PutSX1Help("PCZ_CODLOG",;
			{"Código do log gravado na tabela SYP."},;
			{"Código del log grabado en la tabla SYP."},;
			{"Log code archived in SYP table."},;
			.T.)
EndIf         

If !SX3->(dbSeek("CZ_LOG"))
	aAdd(aSx3,{"SCZ",cOrdem,"CZ_LOG","M",80,0,"Log","Log","Log","Log da Ocorrência","Log de la Ocorrecia","Log","","",cUsado,"E_MSMM(SCZ->CZ_CODLOG,80)","",1,cReserv,"","","S","N","V","V","","","","","","","","","","","N","",""})
	
	PutSX1Help("PCZ_LOG",;
		{"Detalhes da ocorrencia para a mensagem."},;
		{"Detalles de la ocorrencia para el mensaje."},;
		{"Occurrence details for the message."},;
		.T.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tabela SC1 - SC's ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(dbSetOrder(1))
SX3->(dbSeek("SC2"))
SX3->(dbSkip(-1))
cOrdem := Soma1(SX3->X3_ORDEM)
SX3->(dbSetOrder(2))
If !SX3->(dbSeek("C1_ACCPROC"))
	aAdd(aSx3,{"SC1",cOrdem,"C1_ACCPROC","C",1,0,"ACC?","¿ACC?","ACC?","Inidica se esta no ACC.","Inidica si esta en el ACC.","Indicates if it's in ACC.","","Pertence('12')",cUsado,"","",1,cReserv,"","","S","N","V","R","","","1=Sim;2=Não","1=Si;2=No","1=Yes;2=No","","","","","","N","",""})
	cOrdem := Soma1(cOrdem)        

	PutSX1Help("PC1_ACCPROC",;
			{"Indica se a solicitação foi submetida ao ACC."},;
			{"Indica si la solicitud fue sometida al ACC."},;
			{"Indicates whether the request was submitted to ACC."},;
			.T.)
EndIf
If !SX3->(dbSeek("C1_ACCNUM"))
	aAdd(aSx3,{"SC1",cOrdem,"C1_ACCNUM","C",50,0,"Sol. ACC","Sol. ACC","ACC Req.","Solicitação ACC","Solicitud ACC","ACC Requisition","","",cUsado2,"","",1,cReserv2,"","","S","N","V","R","","","","","","","","","","","N","",""})
	cOrdem := Soma1(cOrdem)        
	
	PutSX1Help("PC1_ACCNUM",;
		{"Número da solicitação de compra no ACC."},;
		{"Numero de la solicitud de compra en ACC."},;
		{"Purchase request number in ACC."},;
		.T.)
EndIf
If !SX3->(dbSeek("C1_ACCITEM"))
	aAdd(aSx3,{"SC1",cOrdem,"C1_ACCITEM","C",50,0,"Item ACC","Item ACC","ACC Item","Item Sol. ACC","Item Sol. ACC","ACC Req. Item","","",cUsado2,"","",1,cReserv2,"","","S","N","V","R","","","","","","","","","","","N","",""})
	
	PutSX1Help("PC1_ACCITEM",;
		{"Item da solicitação de compra no ACC."},;
		{"Item de la solicitud de compra en ACC."},;
		{"Purchase request item number in ACC."},;
		.T.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tabela SC3 - Contratos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(dbSetOrder(1))
SX3->(dbSeek("SC4"))
SX3->(dbSkip(-1))
cOrdem := Soma1(SX3->X3_ORDEM)
SX3->(dbSetOrder(2))
If !SX3->(dbSeek("C3_ACCPROC"))
	aAdd(aSx3,{"SC3",cOrdem,"C3_ACCPROC","C",1,0,"ACC?","¿ACC?","ACC?","Inidica se esta no ACC.","Inidica si esta en el ACC.","Indicates if it's in ACC.","","Pertence('12')",cUsado,"","",2,cReserv,"","","S","N","A","R","","","1=Sim;2=Não","1=Si;2=No","1=Yes;2=No","","INCLUI","","","","N","",""})
	cOrdem := Soma1(cOrdem)        

	PutSX1Help("PC3_ACCPROC",;
			{"Indica se a solicitação foi submetida ao ACC."},;
			{"Indica si la solicitud fue sometida al ACC."},;
			{"Indicates whether the request was submitted to ACC."},;
			.T.)
EndIf

If !SX3->(dbSeek("C3_TES"))
aAdd( aSX3, { ;
	'SC3'																	, ; //X3_ARQUIVO
	'43'																	, ; //X3_ORDEM
	'C3_TES'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Entrada'															, ; //X3_TITULO
	'Tipo Entrada'															, ; //X3_TITSPA
	'Entry Type'															, ; //X3_TITENG
	'Tipo de entrada da nota'												, ; //X3_DESCRIC
	'Tipo de Entr. de Factura'												, ; //X3_DESCSPA
	'Nota Fiscal Entry Type'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'( Vazio().Or.ExistCpo("SF4") ) .And. (MaAvalTes("E",M->C3_TES).And.MaFisRef("IT_TES","MT120",M->C3_TES))', ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SF4'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''											                        , ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''										                            , ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME
	PutSX1Help("PC3_TES",;
			{"Informe o tipo de entrada e saída deste item. Utilize a tecla de consulta se necessário. Somente os TES de entrada são permitidos."},;
			{"Introduzca el tipo de entrada y salida de este artículo. Use la tecla de consulta si es necesario. Solamente los TES de entrada permitidos."},;
			{"Enter the type of input and output this item. Use the query key if necessary. Only input TES allowed."},;
			.T.)
EndIf

If !SX3->(dbSeek("C3_BASEIPI"))
aAdd( aSX3, { ;
	'SC3'																	, ; //X3_ARQUIVO
	'44'																	, ; //X3_ORDEM
	'C3_BASEIPI'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Vlr.Base IPI'															, ; //X3_TITULO
	'Vlr.Base IPI'															, ; //X3_TITSPA
	'IPI Basis Vl'															, ; //X3_TITENG
	'Valor Base de Calc. IPI'												, ; //X3_DESCRIC
	'Valor Base de Calc. IPI'												, ; //X3_DESCSPA
	'IPI Calculation Basis Val'												, ; //X3_DESCENG
	'@E 999,999,999.99'														, ; //X3_PICTURE
	'Positivo().And.MaFisRef("IT_BASEIPI","MT120",M->C3_BASEIPI)'			, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(146) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''											                        , ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''										                            , ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME
	PutSX1Help("PC3_BASEIPI",;
			{"Base de cálculo do IPI."},;
			{"Base imponible IPI."},;
			{"IPI tax base."},;
			.T.)
EndIf

If !SX3->(dbSeek("C3_VALIPI"))
aAdd( aSX3, { ;
	'SC3'																	, ; //X3_ARQUIVO
	'45'																	, ; //X3_ORDEM
	'C3_VALIPI'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Vlr.IPI'																, ; //X3_TITULO
	'Vlr.IPI'																, ; //X3_TITSPA
	'IPI Value'																, ; //X3_TITENG
	'Valor do IPI do Item'													, ; //X3_DESCRIC
	'Valor de IPI del Item'													, ; //X3_DESCSPA
	'Item IPI Value'														, ; //X3_DESCENG
	'@E 999,999,999.99'														, ; //X3_PICTURE
	'Positivo().And.MaFisRef("IT_VALIPI","MT120",M->C3_VALIPI)'				, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(146) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''											, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''										, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME
	PutSX1Help("PC3_VALIPI",;
			{"Valor do IPI."},;
			{"Valor IPI."},;
			{"IPI value."},;
			.T.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tabela SC8 - Cotacoes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(dbSetOrder(1))
SX3->(dbSeek("SC9"))
SX3->(dbSkip(-1))
cOrdem := Soma1(SX3->X3_ORDEM)
SX3->(dbSetOrder(2))
If !SX3->(dbSeek("C8_ACCNUM"))
	aAdd(aSx3,{"SC8",cOrdem,"C8_ACCNUM","C",50,0,"Cot. ACC","Cot. ACC","ACC Quo.","Cotação ACC","Cotización ACC","ACC Quotation","","",cUsado2,"","",1,cReserv2,"","","S","N","V","R","","","","","","","","","","","N","",""})
	cOrdem := Soma1(cOrdem)        
	
	PutSX1Help("PC8_ACCNUM",;
		{"Número da cotação de compra no ACC."},;
		{"Numero de la cotización de compra en ACC."},;
		{"Quotation number in ACC."},;
		.T.)
EndIf
If !SX3->(dbSeek("C8_ACCITEM"))
	aAdd(aSx3,{"SC8",cOrdem,"C8_ACCITEM","C",50,0,"Item ACC","Item ACC","ACC Item","Item Cot. ACC","Item Cot. ACC","ACC Quo. Item","","",cUsado2,"","",1,cReserv2,"","","S","N","V","R","","","","","","","","","","","N","",""})
	cOrdem := Soma1(cOrdem)        
	
	PutSX1Help("PC8_ACCITEM",;
		{"Item da cotação de compra no ACC."},;
		{"Item de la cotización de compra en ACC."},;
		{"Quotation item in ACC."},;
		.T.)	
EndIf
IF SX3->(dbSeek("C8_SEGUM"))
	If ! 'VAZIO()' $ Upper(SX3->X3_VALID)
		Reclock("SX3",.F.)
	 	SX3->X3_VALID := 'Vazio().Or.(' +AllTrim(SX3->X3_VALID) +')'
		MsUnlock()
	Endif	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tabela SC7 - Pedido de compra ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(dbSetOrder(1))
SX3->(dbSeek("SC8"))
SX3->(dbSkip(-1))
cOrdem := Soma1(SX3->X3_ORDEM)
SX3->(dbSetOrder(2))
If !SX3->(dbSeek("C7_ACCNUM"))
	aAdd(aSx3,{"SC7",cOrdem,"C7_ACCNUM","C",50,0,"Ped. ACC","Ped. ACC","ACC Ord.","Pedido ACC","Pedido ACC","ACC Order","","",cUsado2,"","",1,cReserv2,"","","S","N","V","R","","","","","","","","","","","N","",""})
	cOrdem := Soma1(cOrdem)        
	
	PutSX1Help("PC7_ACCNUM",;
		{"Número do pedido de compra no ACC."},;
		{"Numero de la cotización de compra en ACC."},;
		{"Purchase order number in ACC."},;
		.T.)
EndIf
If !SX3->(dbSeek("C7_ACCITEM"))
	aAdd(aSx3,{"SC7",cOrdem,"C7_ACCITEM","C",50,0,"Item ACC","Item ACC","ACC Item","Item Ped. ACC","Item Ped. ACC","ACC Ord. Item","","",cUsado2,"","",1,cReserv2,"","","S","N","V","R","","","","","","","","","","","N","",""})
	cOrdem := Soma1(cOrdem)        
	
	PutSX1Help("PC7_ACCITEM",;
		{"Item do pedido de compra no ACC."},;
		{"Item de la cotización de compra en ACC."},;
		{"Purchase order item in ACC."},;
		.T.)
EndIf
If !SX3->(dbSeek("C7_ACCPROC"))
	aAdd(aSx3,{"SC7",cOrdem,"C7_ACCPROC","C",1,0,"ACC?","¿ACC?","ACC?","Inidica se esta no ACC.","Inidica si esta en el ACC.","Indicates if it's in ACC.","","Pertence('12')",cUsado,"","",2,cReserv,"","","S","N","A","R","","","1=Sim;2=Não","1=Si;2=No","1=Yes;2=No","","INCLUI","","","","N","",""})
	cOrdem := Soma1(cOrdem)        

	PutSX1Help("PC7_ACCPROC",;
			{"Indica se a solicitação foi submetida ao ACC."},;
			{"Indica si la solicitud fue sometida al ACC."},;
			{"Indicates whether the request was submitted to ACC."},;
			.T.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tabela SCY - Compradores ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(dbSetOrder(1))
SX3->(dbSeek("SY2"))
SX3->(dbSkip(-1))
cOrdem := Soma1(SX3->X3_ORDEM)
SX3->(dbSetOrder(2))
IF !SX3->(dbSeek("Y1_ACCID"))
	aAdd(aSx3,{"SY1",cOrdem,"Y1_ACCID","C",22,0,"Perfil ACC","Perfil ACC","Profile ACC","Perfil ACC","Perfil ACC","Profile ACC","","",cUsado3,"","",1,cReserv3,"","","S","S","A","R","","","","","","","","","","","N","",""})

	PutSX1Help("PY1_ACCID",;
				{"Perfil do comprador no portal ACC."},;
				{"Perfil del comprador del portal ACC."},;
				{"Profile approver in the portal ACC."},;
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
dbSelectArea("SX3")
dbSetOrder(2)
Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³COMAtuSX6 ³ Autor ³ Andre Anjos          	³ Data ³ 11/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria os parametros da integracao.						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACOM                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function COMAtuSX6()
Local cTexto  := ""

nAtuParci     	:= 0
oMtParci:nTotal := 2

dbSelectArea("SX6")
dbSetOrder(1)
If !dbSeek("  MV_ACCSERV")
	RecLock("SX6",.T.)
	Replace X6_VAR 		With "MV_ACCSERV"
	Replace X6_TIPO 	With "C"
	Replace X6_DESCRIC  With "Servidor do portal ACC destino das mensagens"
	Replace X6_DESC1 	With "referentes a integração ACC."
	Replace X6_DSCSPA   With "Servidor del portal ACC destino de los mensajes"
	Replace X6_DSCSPA1 	With "referentes la integración ACC."
	Replace X6_DSCENG   With "Server of portal ACC wich is destination of"
	Replace X6_DSCENG1 	With "messages reffered to ACC integration."
	MsUnLock()

	cTexto += STR0058 +SX6->X6_VAR +PULALINHA
EndIf
oMtParci:Set(++nAtuParci)

If !dbSeek("  MV_ACCISV")
	RecLock("SX6",.T.)
	Replace X6_VAR 		With "MV_ACCISV"
	Replace X6_TIPO 	With "C"
	Replace X6_DESCRIC  With "Identificação no portal ACC para integração"
	Replace X6_DESC1 	With "ACC."
	Replace X6_DSCSPA   With "Identificación en el portal ACC para integración"
	Replace X6_DSCSPA1	With "ACC."
	Replace X6_DSCENG   With "Identification into ACC portal to ACC integration."
	MsUnLock()

	cTexto += STR0058 +SX6->X6_VAR +PULALINHA
EndIf
oMtParci:Set(++nAtuParci)

Return cTexto
