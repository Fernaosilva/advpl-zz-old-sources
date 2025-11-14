#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "FILEIO.CH" 
#INCLUDE "UPDEST48.CH"
#DEFINE PULALINHA CHR(13)+CHR(10)                                      

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDEST48  ³ Autor ³Leonardo Quintania     ³ Data ³ 25/10/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Update com objetivo de realizar tratamento 				  ³±±
±±³			 ³ para medicamentos(ANVISA) RDC017                        	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UPDEST48()

Local lGravouLog := .F.
Local oOk        := LoadBitmap( GetResources(), "LBOK" )
Local oNOk       := LoadBitmap( GetResources(), "LBNO" )
Local oList

Private __cInterNet	:= Nil
Private aArqUpd  	:= {}                                                       
Private aEmpr    	:= {}

Private cTitulo    	:= STR0001 //Update UPDEST48
Private cAcao      	:= STR0002 //Novas funcionalidades no configurador de produtos
Private cArqEmp    	:= 'SIGAMAT.EMP'
Private cApresenta 	:= ''
Private cItemAju   	:= STR0003 //Andamento do ajuste de cada tabela:
Private cTerAceite 	:= ''
Private cLogUpdate 	:= ''
Private cEscEmp    	:= STR0004 //Atenção: para que o ajuste possa ser efetuado NENHUM usuário pode estar utilizando o sistema!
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

cApresenta := STR0005+PULALINHA //A rotina de atualização irá criar e atualizar campos necessários para tratamento para Medicamentos(ANVISA) RDC017.

cTerAceite := STR0006+PULALINHA //"Antes de iniciar a atualização, você deve ler e aceitar os termos e as condições a seguir. Após aceitá-los, você pode prosseguir com a atualização.
cTerAceite += PULALINHA
cTerAceite += STR0007+PULALINHA//"AVISO:
cTerAceite += PULALINHA
cTerAceite += STR0008+PULALINHA//"Este compatibilizador irá processar atualizações nos dicionários de dados da(s) empresa(s) selecionada(s) criando assim uma nova tabela com seus respectivos índices e campos."
cTerAceite += PULALINHA
cTerAceite += STR0009+PULALINHA//"IMPORTANTE: O funcionamento dessa implementação dependerá, além do processamento deste update, da configuração do parâmetro MV_CHKOPER. Maiores detalhes disponíveis no boletim que acompanha este update."
cTerAceite += PULALINHA
cTerAceite += STR0010+PULALINHA//"OBSERVAÇÃO: A atualização será processada de forma a não impactar nas funcionalidades já existentes no sistema.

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

DEFINE DIALOG oDlgUpd TITLE STR0013 FROM 0, 0 TO 22, 75 SIZE 550, 350 PIXEL//"SIGAEST - Update"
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

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SelePanel ³ Autor ³  Leonardo Quintania   ³ Data ³ 25/10/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao utilizada para selecao atraves de painel            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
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

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaTabs³ Autor ³Leonardo Quintania     ³ Data ³25/10/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao de processamento do ajuste das tabelas              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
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
Private cModulo    := 'PCP'
Private lMsFinalAut:= .F.
Private nModulo    := 10 //-- SIGAPCP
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
			oMtTotal:nTotal := 7
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ LOG - Secao inicial ³          
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lFirst
				cTexto += STR0035+DtoC(Date())+STR0036+SubStr(Time(), 1, 5)+PULALINHA
				cTexto += PULALINHA
				cTexto += STR0037 +"UPDEST48" +PULALINHA//"LOG do update " 
				lFirst := .F.
			EndIf
			cTexto += '======================'+PULALINHA
			cTexto += STR0038 + AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)
			cTexto += PULALINHA+PULALINHA
			cTexto += STR0039
			cTexto += PULALINHA+PULALINHA
				
			oAtuTotal:cCaption := STR0040 +"SX2"//"Atualizando o arquivo "
			cTexto += UpdAtuSX2()
			oMtTotal:Set(++nAtuTotal)
			
			oAtuTotal:cCaption := STR0040 +"SIX"//"Atualizando o arquivo "
			cTexto += UpdAtuSIX()
			oMtTotal:Set(++nAtuTotal)      
			
			oAtuTotal:cCaption := STR0040 +"SXG"//"Atualizando o arquivo "
			cTexto += UpdAtuSXG()
			oMtTotal:Set(++nAtuTotal)      
			
			oAtuTotal:cCaption := STR0040 +"SX3"//"Atualizando o arquivo "
			cTexto += UpdAtuSX3()
			oMtTotal:Set(++nAtuTotal)		
			 
			oAtuTotal:cCaption := STR0040 +"SX6"//"Atualizando o arquivo "
			cTexto += UpdAtuSX6()
			oMtTotal:Set(++nAtuTotal)
			
			oAtuTotal:cCaption := STR0040 +"SX1"//"Atualizando o arquivo "
			cTexto += UpdAtuSX1()
			oMtTotal:Set(++nAtuTotal)
			
			oAtuParc1:cCaption := STR0050//"Atualizando estrutura do banco de dados"
			
			If Len(aArqUpd) > 0
				nAtuParci := 0
				oMtParci:nTotal := Len(aArqUpd)   
			EndIf
		
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				oMtParci:Set(++nAtuParci)  
				If !(aArqUpd[nX] $ cJaProc)
					If nX == 1
						cTexto += STR0056//"Atualizada a estrutura física dos arquivos: "
					EndIf
					oAtuParc1:cCaption := STR0057+aArqUpd[nX]//"Atualizando estrutura física do arquivo: "  
					cTexto += aArqUpd[nX]+PULALINHA
					If Select(aArqUpd[nX])>0
						dbSelecTArea(aArqUpd[nX])
						dbCloseArea()
					EndIf
					X31UpdTable(aArqUpd[nX])
					If __GetX31Error()
						Alert(__GetX31Trace())
						cTexto += STR0058+aArqUpd[nX]+PULALINHA//"Falha ao atualizar estrutura física do arquivo "
					Else
						cJaProc += aArqUpd[nX]+"*"
					EndIf
				EndIf
			Next nX
						
			oMtTotal:Set(++nAtuTotal)
			SysRefresh()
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

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OpenSM0    ³ Autor ³Leonardo Quintania    ³ Data ³25/10/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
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

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AbreEmpre  ³ Autor ³Leonardo Quintania    ³ Data ³25/10/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura da Empresa                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AbreEmpre(cCodEmp, cCodFil, cModulo)

RpcSetType(3) //-- Nao consome licensas
RpcSetEnv(cCodEmp, cCodFil,,,cModulo) //-- Inicializa as variaveis genericas e abre a empresa/filial

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³Concordo   ³ Autor ³Leonardo Quintania    ³ Data ³25/10/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Termo de Aceite                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Concordo(lConcordo)

If lConcordo
	oBtnAvanca:lActive := .T.
Else
	oBtnAvanca:lActive := .F.
EndIf

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GravaLog   ³ Autor ³Leonardo Quintania    ³ Data ³25/10/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao utilizada para gravacao do Log                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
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
		cFile := 'UPDEST48'+Right(CriaTrab(, .F.), 3)+'.LOG'
		Do While File(cFile)
			cFile := 'UPDEST48'+Right(CriaTrab(, .F.), 3)+'.LOG'
		EndDo
		nOcorr := 1
	ElseIf !(Upper(Right(cFile, 3))=='.LOG')	
		cFile += '.LOG'
		nOcorr := 2
	EndIf
	
	lRet := MemoWrite(cFile, cTexto)
	
	If nOcorr == 1
		Aviso('UPDEST48', STR0045+cFile+STR0046, {'Ok'})//"Este LOG foi salvo automaticamente como "##" no diretorio dos SXs."
	ElseIf nOcorr == 2
		Aviso('UPDEST48',STR0047+cFile+').', {'Ok'})//"A extencao '.LOG' foi adicionada ao arquivo, que foi salvo do diretorio escolhido ("
	EndIf
EndIf	

Return Nil

/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdAtuSX1  |Autor ³Leonardo Quintania    ³ Data ³ 18/01/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao utilizada para atualizar o dicionario SX1           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cTexto                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDEST48                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UpdAtuSX1()
Local cTexto 	:= ""

dbSelectArea("SXG")
dbSetOrder(1)

If SXG->(dbSeek("069"))
	nAtuParci       := 0
	oMtParci:nTotal := 1
	/*Campos Inspeção de Entradas*/
	If 	SX1->(dbSeek("QER200    " + "05")) .And. SX1->X1_TAMANHO # SXG->XG_SIZE
		RecLock("SX1",.F.)
		Replace SX1->X1_GRPSXG  With "069"
		Replace SX1->X1_TAMANHO With SXG->XG_SIZE
		SX1->(MsUnLock())
		cTexto += STR0056 +"SX1 QER200" +PULALINHA  //Atualizando 
	EndIf
	oMtParci:Set(++nAtuParci)
	
	If 	SX1->(dbSeek("QER050    " + "05")) .And. SX1->X1_TAMANHO # SXG->XG_SIZE
		RecLock("SX1",.F.)
		Replace SX1->X1_GRPSXG  With "069"
		Replace SX1->X1_TAMANHO With SXG->XG_SIZE
		SX1->(MsUnLock())
		cTexto += STR0056 +"SX1 QER050" +PULALINHA  //Atualizando 
	EndIf
	oMtParci:Set(++nAtuParci)
	
	If 	SX1->(dbSeek("QER090    " + "05")) .And. SX1->X1_TAMANHO # SXG->XG_SIZE
		RecLock("SX1",.F.)
		Replace SX1->X1_GRPSXG  With "069"
		Replace SX1->X1_TAMANHO With SXG->XG_SIZE
		SX1->(MsUnLock())
		cTexto += STR0056 +"SX1 QER090" +PULALINHA  //Atualizando 
	EndIf
	oMtParci:Set(++nAtuParci)
	
	If 	SX1->(dbSeek("QER240    " + "09")) .And. SX1->X1_TAMANHO # SXG->XG_SIZE
		RecLock("SX1",.F.)
		Replace SX1->X1_GRPSXG  With "069"
		Replace SX1->X1_TAMANHO With SXG->XG_SIZE
		SX1->(MsUnLock())
		cTexto += STR0056 +"SX1 QER240-09" +PULALINHA  //Atualizando 
	EndIf
	oMtParci:Set(++nAtuParci)
	
	If 	SX1->(dbSeek("QER240    " + "10")) .And. SX1->X1_TAMANHO # SXG->XG_SIZE
		RecLock("SX1",.F.)
		Replace SX1->X1_GRPSXG  With "069"
		Replace SX1->X1_TAMANHO With SXG->XG_SIZE
		SX1->(MsUnLock())
		cTexto += STR0056 +"SX1 QER240-10" +PULALINHA  //Atualizando 
	EndIf
	oMtParci:Set(++nAtuParci)
	
	If 	SX1->(dbSeek("QER270    " + "09")) .And. SX1->X1_TAMANHO # SXG->XG_SIZE
		RecLock("SX1",.F.)
		Replace SX1->X1_GRPSXG  With "069"
		Replace SX1->X1_TAMANHO With SXG->XG_SIZE
		SX1->(MsUnLock())
		cTexto += STR0056 +"SX1 QER270-09" +PULALINHA  //Atualizando 
	EndIf
	oMtParci:Set(++nAtuParci)
	
	If 	SX1->(dbSeek("QER270    " + "10")) .And. SX1->X1_TAMANHO # SXG->XG_SIZE
		RecLock("SX1",.F.)
		Replace SX1->X1_GRPSXG  With "069"
		Replace SX1->X1_TAMANHO With SXG->XG_SIZE
		SX1->(MsUnLock())
		cTexto += STR0056 +"SX1 QER270-10" +PULALINHA  //Atualizando 
	EndIf
	oMtParci:Set(++nAtuParci)
	
	/*Campos Inspeção de Processos*/
	
	If 	SX1->(dbSeek("QPR040    " + "02")) .And. SX1->X1_TAMANHO # SXG->XG_SIZE
		RecLock("SX1",.F.)
		Replace SX1->X1_GRPSXG  With "069"
		Replace SX1->X1_TAMANHO With SXG->XG_SIZE
		SX1->(MsUnLock())
		cTexto += STR0056 +"SX1 QPR040-02" +PULALINHA  //Atualizando 
	EndIf
	oMtParci:Set(++nAtuParci)
	
	If 	SX1->(dbSeek("QPR040    " + "05")) .And. SX1->X1_TAMANHO # SXG->XG_SIZE
		RecLock("SX1",.F.)
		Replace SX1->X1_GRPSXG  With "069"
		Replace SX1->X1_TAMANHO With SXG->XG_SIZE
		SX1->(MsUnLock())
		cTexto += STR0056 +"SX1 QPR040-05" +PULALINHA  //Atualizando 
	EndIf
	oMtParci:Set(++nAtuParci)
	
	If 	SX1->(dbSeek("QPR050    " + "05")) .And. SX1->X1_TAMANHO # SXG->XG_SIZE
		RecLock("SX1",.F.)
		Replace SX1->X1_GRPSXG  With "069"
		Replace SX1->X1_TAMANHO With SXG->XG_SIZE
		SX1->(MsUnLock())
		cTexto += STR0056 +"SX1 QPR050-05" +PULALINHA  //Atualizando 
	EndIf
	oMtParci:Set(++nAtuParci)
	
	If 	SX1->(dbSeek("QPR060    " + "06")) .And. SX1->X1_TAMANHO # SXG->XG_SIZE
		RecLock("SX1",.F.)
		Replace SX1->X1_GRPSXG  With "069"
		Replace SX1->X1_TAMANHO With SXG->XG_SIZE
		SX1->(MsUnLock())
		cTexto += STR0056 +"SX1 QPR060-06" +PULALINHA  //Atualizando 
	EndIf
	oMtParci:Set(++nAtuParci)
	
	If 	SX1->(dbSeek("QPR060    " + "09")) .And. SX1->X1_TAMANHO # SXG->XG_SIZE
		RecLock("SX1",.F.)
		Replace SX1->X1_GRPSXG  With "069"
		Replace SX1->X1_TAMANHO With SXG->XG_SIZE
		SX1->(MsUnLock())
		cTexto += STR0056 +"SX1 QPR060-09" +PULALINHA  //Atualizando 
	EndIf
	oMtParci:Set(++nAtuParci)
	
	If 	SX1->(dbSeek("QPR150    " + "04")) .And. SX1->X1_TAMANHO # SXG->XG_SIZE
		RecLock("SX1",.F.)
		Replace SX1->X1_GRPSXG  With "069"
		Replace SX1->X1_TAMANHO With SXG->XG_SIZE
		SX1->(MsUnLock())
		cTexto += STR0056 +"SX1 QPR150-04" +PULALINHA  //Atualizando 
	EndIf
	oMtParci:Set(++nAtuParci)
	
	If 	SX1->(dbSeek("QPR190    " + "07")) .And. SX1->X1_TAMANHO # SXG->XG_SIZE
		RecLock("SX1",.F.)
		Replace SX1->X1_GRPSXG  With "069"
		Replace SX1->X1_TAMANHO With SXG->XG_SIZE
		SX1->(MsUnLock())
		cTexto += STR0056 +"SX1 QPR190-07" +PULALINHA  //Atualizando 
	EndIf
	oMtParci:Set(++nAtuParci)
	
	If 	SX1->(dbSeek("QPR190    " + "08")) .And. SX1->X1_TAMANHO # SXG->XG_SIZE
		RecLock("SX1",.F.)
		Replace SX1->X1_GRPSXG  With "069"
		Replace SX1->X1_TAMANHO With SXG->XG_SIZE
		SX1->(MsUnLock())
		cTexto += STR0056 +"SX1 QPR190-08" +PULALINHA  //Atualizando 
	EndIf
	oMtParci:Set(++nAtuParci)
	
	If 	SX1->(dbSeek("QPR090    " + "02")) .And. SX1->X1_TAMANHO # SXG->XG_SIZE
		RecLock("SX1",.F.)
		Replace SX1->X1_GRPSXG  With "069"
		Replace SX1->X1_TAMANHO With SXG->XG_SIZE
		SX1->(MsUnLock())
		cTexto += STR0056 +"SX1 QPR090-02" +PULALINHA  //Atualizando 
	EndIf
	oMtParci:Set(++nAtuParci)
	
	If 	SX1->(dbSeek("QPR090    " + "05")) .And. SX1->X1_TAMANHO # SXG->XG_SIZE
		RecLock("SX1",.F.)
		Replace SX1->X1_GRPSXG  With "069"
		Replace SX1->X1_TAMANHO With SXG->XG_SIZE
		SX1->(MsUnLock())
		cTexto += STR0056 +"SX1 QPR090-05" +PULALINHA  //Atualizando 
	EndIf
	oMtParci:Set(++nAtuParci)
	
	If 	SX1->(dbSeek("QPR180    " + "02")) .And. SX1->X1_TAMANHO # SXG->XG_SIZE
		RecLock("SX1",.F.)
		Replace SX1->X1_GRPSXG  With "069"
		Replace SX1->X1_TAMANHO With SXG->XG_SIZE
		SX1->(MsUnLock())
		cTexto += STR0056 +"SX1 QPR180-02" +PULALINHA  //Atualizando 
	EndIf
	oMtParci:Set(++nAtuParci)
	
	If 	SX1->(dbSeek("QPR180    " + "05")) .And. SX1->X1_TAMANHO # SXG->XG_SIZE
		RecLock("SX1",.F.)
		Replace SX1->X1_GRPSXG  With "069"
		Replace SX1->X1_TAMANHO With SXG->XG_SIZE
		SX1->(MsUnLock())
		cTexto += STR0056 +"SX1 QPR180-05" +PULALINHA  //Atualizando 
	EndIf
	oMtParci:Set(++nAtuParci)
	
EndIf	


Return cTexto

/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDATUSX2  |Autor ³Leonardo Quintania    ³ Data ³ 25/10/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2 - Tabelas	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cTexto                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDEST48                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UpdAtuSX2()

Local cTexto  := ""
Local cPath   := ""

nAtuParci     	:= 0
oMtParci:nTotal := 1

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("SH6")
cPath := SX2->X2_PATH
If !dbSeek("SGR")
	RecLock("SX2",.T.)
	SX2->X2_CHAVE		:= "SGR"
	SX2->X2_PATH		:= cPath
	SX2->X2_ARQUIVO	:= "SGR"+SM0->M0_CODIGO+"0"
	SX2->X2_NOME		:= "Checklist Operação"
	SX2->X2_NOMESPA	:= "Checklist Operacion"
	SX2->X2_NOMEENG	:= "Operation Checklist"
	SX2->X2_MODO		:= "E"
	SX2->X2_MODOUN	:= "E"
	SX2->X2_MODOEMP	:= "E"
	SX2->X2_UNICO		:= "GR_FILIAL+GR_PRODUTO+GR_ROTEIRO+GR_OPERAC+GR_ITCHK"
	SX2->X2_DISPLAY	:= "GR_PRODUTO+GR_ROTEIRO+GR_OPERAC+GR_ITCHK"
	SX2->X2_PYME		:= "S"
	SX2->X2_MODULO	:= 10
	MsUnLock()

	cTexto += STR0048 +"SGR" +PULALINHA
EndIf
oMtParci:Set(++nAtuParci); SysRefresh()

Return cTexto
/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDATUSIX  |Autor ³Leonardo Quintania    ³ Data ³ 25/10/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX - Indices	    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cTexto                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDEST48                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UpdAtuSIX()

Local cTexto  := ""

nAtuParci     	:= 0
oMtParci:nTotal := 1

dbSelectArea("SIX")
dbSetOrder(1)
If !dbSeek("SGR")
	RecLock("SIX",.T.)
	SIX->INDICE	:= "SGR"
	SIX->ORDEM		:= "1"
	SIX->CHAVE		:= "GR_FILIAL+GR_PRODUTO+GR_ROTEIRO+GR_OPERAC+GR_ITCHK"
	SIX->DESCRICAO:= "Produto+Roteiro+Operação+Item Chk"
	SIX->DESCSPA	:= "Producto+Procedimient+Operacion+Item Chk"
	SIX->DESCENG	:= "Product+Route+Operation+Item Chk"
	SIX->PROPRI	:= "S"
	SIX->SHOWPESQ	:= "S"
	MsUnLock()
	cTexto += STR0049 +"SGR" +PULALINHA
EndIf

oMtParci:Set(++nAtuParci); SysRefresh()

Return cTexto

/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDATUSXG  |Autor ³ Leonardo Quintania   ³ Data ³25/10/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao SXG - Grupo de campos  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cTexto                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDEST48                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UpdAtuSXG()
Local aSXG   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local cAlias := ''
Local lSXG   := .F.

aEstrut:= { "XG_GRUPO","XG_DESCRI","XG_DESSPA","XG_DESENG","XG_SIZEMAX","XG_SIZEMIN","XG_SIZE","XG_PICTURE"}
			
AADD(aSXG,{"068","Lote - Rastreabilidade","Lote - Seguimiento","Lot - Tracking",40,10,10,""})     
AADD(aSXG,{"069","Lote - Qualidade"      ,"Lote - Calidad","Lot - Quality",46,6,6,""})

nAtuParci := 0
oMtParci:nTotal := Len(aSXG)

dbSelectArea("SXG")
dbSetOrder(1) // FUNCAO
For i:= 1 To Len(aSXG)
	oMtParci:Set(++nAtuParci); SysRefresh()
	If !Empty(aSXG[i][1])
		If !MsSeek(Padr(aSXG[i,1],Len(SXG->XG_GRUPO)))
			lSXG := .T.
			If !(aSXG[i,1]$cAlias)
				cAlias += aSXG[i,1]+"/"
			EndIf
			RecLock("SXG",.T.)
			For j:=1 To Len(aSXG[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXG[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()                  
			oAtuParc1:cCaption := STR0059 + aSXG[i,2]	//"Atualizando grupo de campos"
		EndIf
	EndIf
Next i

If lSXG                
	cTexto += STR0060 + cAlias + PULALINHA	//"Grupo de campos atualizados: "
EndIf

Return cTexto

/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDATUSX3  |Autor ³Leonardo Quintania    ³ Data ³25/10/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cTexto                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDEST48                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UpdAtuSX3()

Local aSX3     := {}
Local aEstrut  := {}
Local i        := 0    
Local j        := 0  
Local nI       := 0
Local cAlias   := ""
Local cOrdem   := "01"
Local cTexto   := ""
Local lRet 	   := .T.
Local aCposPad := {"ABA_LOTECT","CB0_LOTE","CB8_LOTECT","CB9_LOTECT","CBC_LOTECT","CBE_LOTECT","CBH_LOTCTL","CB9_LOTSUG",;
				"CBG_LOTE","CBL_LOTECT","CBM_LOTECT","CYP_CDLO","CYQ_CDLO","CYV_CDLOSR","CZP_CDLO","DCF_LOTECT","DCN_LOTECT","EE8_LOTECT","EI2_LOTECT",;
				"GAF_LOTECT","GAG_LOTECT","GAJ_LOTECT","GBE_LOTECT","GD5_LOTECT","GE5_LOTECT","GFI_LOTECT","GG5_LOTECT","GHJ_LOTECT","HB6_LOTECT",;
				"HD1_LOTECT","B7_LOTECTL","B8_LOTECTL","BC_LOTECTL","BF_LOTECTL","BJ_LOTECTL","BK_LOTECTL","C0_LOTECTL","C6_LOTECTL","C9_LOTECTL",;
				"D1_LOTECTL","D2_LOTECTL","D3_LOTECTL","D4_LOTECTL","D5_LOTECTL","D5_LOTEPRD","D7_LOTECTL","DA_LOTECTL","DB_LOTECTL","DC_LOTECTL",;
				"DD_LOTECTL","FN_LOTECTL","H6_LOTECTL","L2_LOTECTL","LN_LOTECTL","LR_LOTECTL","TL_LOTECTL","TT_LOTECTL",;
				"UB_LOTE","WN_LOTECTL","WV_LOTE","WW_LOTECTL","TB4_LOTECT","TBA_LOTECT","TNF_LOTECT","VE6_LOTECT","VEC_LOTECT","VO3_LOTECT",;
				"VS3_LOTECT","VSJ_LOTECT"}

Local aCposQual:= {"QEK_LOTE","QEL_LOTE","QEM_LOTE","QEP_LOTE","QER_LOTE","QEY_LOTE","QEZ_LOTE","QF2_LOTE","QF3_LOTE","QF7_LOTE","QPK_LOTE",;
				"QPL_LOTE","QPM_LOTE","QPR_LOTE","QPY_LOTE","QPZ_LOTE","QQ2_LOTE","QQG_LOTE","QQI_LOTE"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSX3 com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut := {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL"}
nAtuParci := 0

dbSelectArea("SX3")
dbSetOrder(2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Campos que serão adicionados na Tabela SGR  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(MsSeek("SGR"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SGR"
	cOrdem  := Soma1(SX3->X3_ORDEM)
	lRet 	:= .T.
EndIf               

SX3->(dbSetOrder(2))

If lRet
	If !SX3->(MsSeek("GR_FILIAL"))
		Aadd(aSX3,{	"SGR",;										//Arquivo
					cOrdem,;									//Ordem
					"GR_FILIAL",; 								//Campo
					"C",;										//Tipo
					FWGETTAMFILIAL,;   							//Tamanho
					0,;											//Decimal
					"Filial",;									//Titulo
					"Sucursal",;								//Titulo SPA
					"Branch",;		 							//Titulo ENG
					"Filial do Sistema",;    					//Descricao
					"Sucursal",;		     					//Descricao SPA
					"Branch of the System",; 					//Descricao ENG
					"@!",;										//Picture
					"",;										//VALID
					"€€€€€€€€€€€€€€€",;							//USADO
					"",;										//RELACAO
					"",;										//F3
					1,;											//NIVEL
					"þA",;										//RESERV
					"",;										//CHECK
					"",;										//TRIGGER
					"S",;										//PROPRI
					"N",;										//BROWSE
					"V",;										//VISUAL
					"R",;										//CONTEXT
					"",;										//OBRIGAT
					"",;										//VLDUSER
					"",;										//CBOX
					"",;										//CBOX SPA
					"",;										//CBOX ENG
					"",;										//PICTVAR
					"",;										//WHEN
					"",;										//INIBRW
					"033",;										//SXG
					"",;										//FOLDER			
					"S"})										//PYME   
					
		PutSX1Help("PGR_FILIAL",;
					{"Código que identifica a filial", "da empre-sa usuária do sistema."},;
					{"Code that identifies a company" ,"branch using the system."},;       
					{"Codigo que identifica la sucursal","de la empresa usuaria del sistema."},;
					.T.)                 
		cOrdem := Soma1(cOrdem) 
	EndIf               
	
	If !SX3->(MsSeek("GR_PRODUTO"))
		Aadd(aSX3,{	"SGR",;										//Arquivo
					cOrdem,;									//Ordem
					"GR_PRODUTO",; 								//Campo
					"C",;										//Tipo
					TamSx3("B1_COD")[1],;   					//Tamanho
					0,;											//Decimal
					"Produto",;									//Titulo
					"Producto",;								//Titulo SPA
					"Product",;		 							//Titulo ENG
					"Codigo do Produto",;    					//Descricao
					"Codigo del Producto",;		     			//Descricao SPA
					"Product Code",; 							//Descricao ENG
					"@!",;										//Picture
					"",;										//VALID
					"€€€€€€€€€€€€€€€",;							//USADO
					"",;										//RELACAO
					"",;										//F3
					1,;											//NIVEL
					"þA",;										//RESERV
					"",;										//CHECK
					"",;										//TRIGGER
					"S",;										//PROPRI
					"N",;										//BROWSE
					"V",;										//VISUAL
					"R",;										//CONTEXT
					"",;										//OBRIGAT
					"",;										//VLDUSER
					"",;										//CBOX
					"",;										//CBOX SPA
					"",;										//CBOX ENG
					"",;										//PICTVAR
					"",;										//WHEN
					"",;										//INIBRW
					"030",;										//SXG
					"",;										//FOLDER			
					"S"})										//PYME   
					
		PutSX1Help("PGR_PRODUTO",;
					{"Código do produto que identifica ", "o produto amarrado com o checklist."},;					
					{"Code of product that identifies the ","product linked to the checklist."},; 
					{"Codigo del producto que identifica ", "el producto vinculado al checklist."},;
					.T.)        
		cOrdem := Soma1(cOrdem) 
	EndIf               
	
	If !SX3->(MsSeek("GR_ROTEIRO"))
		Aadd(aSX3,{	"SGR",;										//Arquivo
					cOrdem,;									//Ordem
					"GR_ROTEIRO",; 							//Campo
					"C",;										//Tipo
					2,; 					  					//Tamanho
					0,;											//Decimal
					"Roteiro",;									//Titulo
					"Procedimient",;							//Titulo SPA
					"Route",;		 							//Titulo ENG
					"Roteiro de Operaçöes",;    				//Descricao
					"Proced. de Operaciones",;		     		//Descricao SPA
					"Operation Route",; 						//Descricao ENG
					"@!",;										//Picture
					"",;										//VALID
					"€€€€€€€€€€€€€€€",;							//USADO
					"",;										//RELACAO
					"",;										//F3
					1,;											//NIVEL
					"þA",;										//RESERV
					"",;										//CHECK
					"",;										//TRIGGER
					"S",;										//PROPRI
					"N",;										//BROWSE
					"V",;										//VISUAL
					"R",;										//CONTEXT
					"",;										//OBRIGAT
					"",;										//VLDUSER
					"",;										//CBOX
					"",;										//CBOX SPA
					"",;										//CBOX ENG
					"",;										//PICTVAR
					"",;										//WHEN
					"",;										//INIBRW
					"",;										//SXG
					"",;										//FOLDER			
					"S"})										//PYME   
					
		PutSX1Help("PGR_ROTEIRO",;
					{"Roteiro de Operaçöes utilizado ", "pela OP."},;
					{"Operation script used " ,"by PO."},;
					{"Procedimiento de Operaciones ", "utilizado por OP."},;
					.T.)        
		cOrdem := Soma1(cOrdem) 
	EndIf               	
	
	If !SX3->(MsSeek("GR_OPERAC"))
		Aadd(aSX3,{	"SGR",;										//Arquivo
					cOrdem,;									//Ordem
					"GR_OPERAC",; 								//Campo
					"C",;										//Tipo
					2,; 					  					//Tamanho
					0,;											//Decimal
					"Operação",;								//Titulo
					"Operacion",;								//Titulo SPA
					"Operation",;		 						//Titulo ENG
					"Numero da Operação",;	    				//Descricao
					"Numero de la Operacion",;		     		//Descricao SPA
					"Operation Number",; 						//Descricao ENG
					"@!",;										//Picture
					"",;										//VALID
					"€€€€€€€€€€€€€€ ",;							//USADO
					"",;										//RELACAO
					"",;										//F3
					1,;											//NIVEL
					"þA",;										//RESERV
					"",;										//CHECK
					"",;										//TRIGGER
					"S",;										//PROPRI
					"N",;										//BROWSE
					"V",;										//VISUAL
					"R",;										//CONTEXT
					"",;										//OBRIGAT
					"",;										//VLDUSER
					"",;										//CBOX
					"",;										//CBOX SPA
					"",;										//CBOX ENG
					"",;										//PICTVAR
					"",;										//WHEN
					"",;										//INIBRW
					"",;										//SXG
					"",;										//FOLDER			
					"S"})										//PYME   
					
		PutSX1Help("PGR_OPERAC",;
					{"Identifica o Numero da Operação", "cadastrada."},;
					{"Identifies the registered ","Operation Number. "},;
					{"Identifica el número de ","operación registrada. "},;
					.T.)        
		cOrdem := Soma1(cOrdem) 
	EndIf               	

	If !SX3->(MsSeek("GR_DESCOP"))
		Aadd(aSX3,{	"SGR",;																								      //Arquivo
					cOrdem,;																								  //Ordem
					"GR_DESCOP",; 																							  //Campo
					"C",;																									  //Tipo
					20,; 					  																				  //Tamanho
					0,;																										  //Decimal
					"Desc. Operac.",;																						  //Titulo
					"Desc. Operac.",;																						  //Titulo SPA
					"Desc. Operat.",;		 																				  //Titulo ENG
					"Descrição da Operação",;															    				  //Descricao
					"Descripcion del Recurso",;		     																	  //Descricao SPA
					"Resource description",; 																				  //Descricao ENG
					"@!",;																									  //Picture
					"",;																									  //VALID
					"€€€€€€€€€€€€€€ ",;																						  //USADO
					"IF(!INCLUI,POSICIONE('SG2',1,XFILIAL('SG2')+SGR->(GR_PRODUTO+GR_ROTEIRO+GR_OPERAC),'G2_DESCRI') , '')",; //RELACAO
					"",;																									  //F3
					1,;											                    										  //NIVEL
					"þA",;																									  //RESERV
					"",;																									  //CHECK
					"",;																									  //TRIGGER
					"S",;																									  //PROPRI
					"N",;																									  //BROWSE
					"V",;																									  //VISUAL
					"V",;																									  //CONTEXT
					"",;																									  //OBRIGAT
					"",;																									  //VLDUSER
					"",;																									  //CBOX
					"",;																									  //CBOX SPA
					"",;																									  //CBOX ENG
					"",;																									  //PICTVAR
					"",;																									  //WHEN
					"",;																									  //INIBRW
					"",;																									  //SXG
					"",;																									  //FOLDER			
					"S"})																									  //PYME   
					
		PutSX1Help("PGR_DESCOP",;
					{"Descrição da operação cadastrada ", "para geração de checklist."},;
					{"Description of the operation registered ","to generate the checklist."},;
					{"Descripcion de la operacion registrada ","para generacion de checklist."},;
					.T.)        
		cOrdem := Soma1(cOrdem) 
	EndIf  
	
	If !SX3->(MsSeek("GR_ITCHK"))
		Aadd(aSX3,{	"SGR",;																								      //Arquivo
					cOrdem,;																								  //Ordem
					"GR_ITCHK",; 																							  //Campo
					"C",;																									  //Tipo
					2,; 					  																				  //Tamanho
					0,;																										  //Decimal
					"Item Chk",;																						  	  //Titulo
					"Item Chk",;																						      //Titulo SPA
					"Item Chk",;		 																				      //Titulo ENG
					"Item do CheckList",;															    				  	  //Descricao
					"Item del CheckList",;		     																	      //Descricao SPA
					"CheckList Item",; 																				  		  //Descricao ENG
					"@!",;																									  //Picture
					"",;																									  //VALID
					"€€€€€€€€€€€€€€ ",;																						  //USADO
					"",; 																									  //RELACAO
					"",;																									  //F3
					1,;											                    										  //NIVEL
					"þA",;																									  //RESERV
					"",;																									  //CHECK
					"",;																									  //TRIGGER
					"S",;																									  //PROPRI
					"N",;																									  //BROWSE
					"V",;																									  //VISUAL
					"R",;																									  //CONTEXT
					"",;																									  //OBRIGAT
					"",;																									  //VLDUSER
					"",;																									  //CBOX
					"",;																									  //CBOX SPA
					"",;																									  //CBOX ENG
					"",;																									  //PICTVAR
					"",;																									  //WHEN
					"",;																									  //INIBRW
					"",;																									  //SXG
					"",;																									  //FOLDER			
					"S"})																									  //PYME   
					
		PutSX1Help("PGR_ITCHK",;
					{"Identifica o Item do checklist ", "cadastrado."},;
					{"Identifies the registered ","checklist item."},;
					{"Identifica el item del ","checklist registrado."},;
					.T.)        
		cOrdem := Soma1(cOrdem) 
	EndIf 
    
	If !SX3->(MsSeek("GR_DESC"))
		Aadd(aSX3,{	"SGR",;																								      //Arquivo
					cOrdem,;																								  //Ordem
					"GR_DESC",; 																							  //Campo
					"C",;																									  //Tipo
					100,; 					  																				  //Tamanho
					0,;																										  //Decimal
					"Descrição",;																						  	  //Titulo
					"Descripcion",;																						      //Titulo SPA
					"Description",;		 																				      //Titulo ENG
					"Descricao Item checklist",;															    			  //Descricao
					"Descripcion Item CheckList",;		     																  //Descricao SPA
					"Description CheckList Item",; 																			  //Descricao ENG
					"@!",;																									  //Picture
					"",;																									  //VALID
					"€€€€€€€€€€€€€€ ",;																						  //USADO
					"",; 																									  //RELACAO
					"",;																									  //F3
					1,;											                    										  //NIVEL
					"þA",;																									  //RESERV
					"",;																									  //CHECK
					"",;																									  //TRIGGER
					"S",;																									  //PROPRI
					"N",;																									  //BROWSE
					"A",;																									  //VISUAL
					"R",;																									  //CONTEXT
					"",;																									  //OBRIGAT
					"",;																									  //VLDUSER
					"",;																									  //CBOX
					"",;																									  //CBOX SPA
					"",;																									  //CBOX ENG
					"",;																									  //PICTVAR
					"",;																									  //WHEN
					"",;																									  //INIBRW
					"",;																									  //SXG
					"",;																									  //FOLDER			
					"S"})																									  //PYME   
					
		PutSX1Help("PGR_DESC",;
					{"Descrição do item de checklist inserido ", "a ser exibido no apontamento de produção."},;
					{"Description of checklist inserted to be ","displayed in production annotation."},;
					{"Descripcion del checklist ingresado que ","se mostrara en el apunte de produccion. "},;
					.T.)        
	EndIf

EndIf

nAtuParci := 0
oMtParci:nTotal := Len(aSX3)+Len(aCposPad)+Len(aCposQual)

For i:= 1 To Len(aSX3)
	oAtuParc1:cCaption := STR0050 + aSX3[i,1]	//"Atualizando a estrutura do arquivo: "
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
		cTexto += STR0051 + aSX3[i,1] + PULALINHA	//"Atualizada a estrutura do arquivo: "	
	EndIf
	oMtParci:Set(++nAtuParci); SysRefresh()
Next i              

//--Atualiza os campos para receber o novo grupo de campo SXG = 068
SX3->(dbSetOrder(2)) //X3_CAMPO
For nI := 1 To Len(aCposPad)
	If 	SX3->(dbSeek(aCposPad[nI])) .And. AllTrim(Upper(SX3->X3_GRPSXG)) # "068"   
		RecLock("SX3")
		SX3->X3_GRPSXG := "068"
		SX3->(MsUnlock())
		If At("_",aCposPad[nI]) == 3
			aAdd(aArqUpd,"S"+Substr(aCposPad[nI],1,2))
		Else
			aAdd(aArqUpd,Substr(aCposPad[nI],1,3))
		EndIf
		cTexto += STR0061 + aCposPad[nI] + STR0062 + PULALINHA	//"Atualizado propriedade do campo: " XXXXXXXX " com o grupo de campos 068"
	EndIf
	oMtParci:Set(++nAtuParci); SysRefresh()
Next nI

//--Atualiza os campos para receber o novo grupo de campo SXG = 069 - Quality
SX3->(dbSetOrder(2)) //X3_CAMPO
For nI := 1 To Len(aCposQual)
	If SX3->(dbSeek(aCposQual[nI])) .And. AllTrim(Upper(SX3->X3_GRPSXG)) # "069"   
		RecLock("SX3")
		SX3->X3_GRPSXG := "069"
		SX3->(MsUnlock())
		aAdd(aArqUpd,Substr(aCposQual[nI],1,3))
		cTexto += STR0061 + aCposPad[nI] + STR0063 + PULALINHA	//"Atualizado propriedade do campo: " XXXXXXXX " com o grupo de campos 069"
    EndIf
	oMtParci:Set(++nAtuParci); SysRefresh()
Next nI

Return cTexto

/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDATUSX6  |Autor ³ Leonardo Quintania   ³ Data ³25/10/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6 - Parametros	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDEST48                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UpdAtuSX6()
Local aAreaSX6	:= SX6->(GetArea())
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
//³MV_CHKOPER ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSx6,{Space(FWSizeFilial()),"MV_CHKOPER","L",; 
				"Define se utiliza o checklist de operações ",;
				"Define se utiliza el checklist de operaciones ",;
                "Sets using the checklist of operations ",;
                "no modulo de PCP.(T=Sim;F=Não)",;
                "en el modulo de PCP.(T=Sí;F=No)",;
                "the PCP module.(T=Yes;F=No)",;
                "",;
                "",;
                "",;
                "F",;
                "F",;
                "F",;
                "S","N"})

dbSelectArea("SX6")
dbSetOrder(1)

nAtuParci := 0
oMtParci:nTotal := Len(aSx6)

For i:= 1 To Len(aSX6)
	oMtParci:Set(++nAtuParci); SysRefresh()
	If !Empty(aSX6[i][2])
		If !dbSeek(aSX6[i,1]+aSX6[i,2])
			lSX6 := .T.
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
			cTexto += STR0055 + aSX6[i,2] + PULALINHA	//"Atualizando dicionario de parametros:"
			oAtuParc1:cCaption := STR0055 + aSX6[i,2]	//"Atualizando dicionario de parametros:"
		EndIf
	EndIf
Next i

RestArea(aAreaSX6)
Return cTexto