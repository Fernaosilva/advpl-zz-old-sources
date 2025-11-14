 #INCLUDE 'PROTHEUS.CH'
#INCLUDE "TBICONN.CH"
#INCLUDE "FILEIO.CH" 
#INCLUDE "UPDPTALNOM.CH"

#DEFINE PULALINHA CHR(13)+ CHR(10)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    |UPDPTALNOM³ Autor ³GPE SANTACRUZ          ³ Data ³ 06/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Update para creacion de tablas para Calzado                ³±±
±±³			 ³                  				 		  				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGPE         											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
//GSANTACRUZ   07/07/10  Se agrego el parametro PT_LISPRE y se corrigio el contenio del parametro PT_MAILAN
//GSANTACRUZ   24/09/10 Se agrego el parametro PT_VACPAG y el campo RA_SUPERVI
User Function UPDPTALNOM()
Local lGravouLog := .F.
Local oOk        := LoadBitmap( GetResources(), "LBOK" )
Local oNOk       := LoadBitmap( GetResources(), "LBNO" )
Local oList

PRIVATE aFathers 	:=	{}
PRIVATE aMenus		:=	{}

Private __cInterNet:= Nil
Private aArqUpd  := {}                                                       
Private aEmpr    := {}

Private cTitulo    :=  OemToAnsi(STR0001) //Update Multitalla (Calzado)
Private cAcao      := "" //Novas funcionalidades no configurador de produtos
Private cArqEmp    := 'SIGAMAT.EMP'
Private cApresenta := ''
Private cItemAju   :=  OemToAnsi(STR0003) //Andamento do ajuste de cada tabela:
Private cTerAceite := ''
Private cLogUpdate := ''
Private cEscEmp    :=  "Atencion: Para que pueda realizarse el Ajuste, Ningun usuario puede estar utilizando el sistema"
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
//Tablas especiales de las solicitudes de Prestamos, Vacaciones y Documentos
Private cSolPre:=''
Private cSolVac:=''
Private cSolDoc:=''


cApresenta :=  OemToAnsi(STR0005)+PULALINHA //A rotina de atualização irá criar os campos necessários para a utilização das novas funcionalidades existentes no Configurador de Produtos: vinculo à opcionais e substituição de componentes.

cTerAceite :=  OemToAnsi(STR0006)+PULALINHA //Antes de iniciar a atualização, você deve ler e aceitar os termos e as condições a seguir. Após aceitá-los, você pode prosseguir com a atualização.
cTerAceite += PULALINHA
cTerAceite +=  OemToAnsi(STR0007)+PULALINHA//"ATENÇÃO:"
cTerAceite += PULALINHA
cTerAceite +=  OemToAnsi(STR0008)+PULALINHA//Este update tem como objetivo criar os campos 'OK' (BU_OK), "Grupo Opc." (BU_GROPC), "Item Opc" (BU_OPC) e "Comp. Geram?" (BP_ESTRUT).
cTerAceite += PULALINHA
cTerAceite += ""+PULALINHA//Estes novos campos a serem criados no dicionário irão permitir a utilização dos novos recursos existentes na rotina de Configurador de Produtos que permitem o vinculo de opcionais nos componentes e também a substituição de componentes.
cTerAceite += PULALINHA
cTerAceite +=  OemToAnsi(STR0010)+PULALINHA//"IMPORTANTE: o parâmetro será criado de forma a não alterar o funcionamento atual do sistema. Caso deseje habilitar esta nova funcionalidade, deverá ser configurado o parâmetro via Configurador."

SET DELETED ON                                    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo de Empresas de forma compartilhada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !OpenSM0(.T.)
	Final( OemToAnsi(STR0012))//"SIGAMAT.EMP com problemas!" 
EndIf
SM0->(DbGotop())                             
Do While ! SM0->(Eof())
	If !Empty(SM0->M0_CODIGO) .And. aScan(aEmpr, {|x| x[2] == SM0->M0_CODIGO}) == 0
		aAdd(aEmpr, {.F.,SM0->M0_CODIGO,SM0->M0_NOME})
	EndIf
	SM0->(DbSkip())
EndDo



DEFINE DIALOG oDlgUpd TITLE  OemToAnsi(STR0013) FROM 0, 0 TO 22, 75 SIZE 550, 350 PIXEL//"SIGAPCP - Update"
@ 000,000 BITMAP oBmp RESNAME 'Login' OF oDlgUpd SIZE 095, oDlgUpd:nBottom NOBORDER WHEN .F. PIXEL
@ 005,070 SAY oTitulo         VAR cTitulo OF oDlgUpd PIXEL FONT (TFont():New('Arial',0,-13,.T.,.T.))
@ 015,070 SAY oAcao           VAR cAcao   OF oDlgUpd PIXEL
@ 155,140 BUTTON oBtnCancelar PROMPT  OemToAnsi(STR0014) SIZE 60,14 ACTION If(oBtnCancelar:cCaption ==  OemToAnsi(STR0014),oDlgUpd:End(),GravaLog(.T.,cLogUpdate,@lGravouLog)) OF oDlgUpd PIXEL//"Cancelar"
@ 155,210 BUTTON oBtnAvanca   PROMPT  OemToAnsi(STR0015) SIZE 60,14 ACTION If(oBtnAvanca:cCaption  ==  OemToAnsi(STR0029),(GravaLog(.F.,cLogUpdate,lGravouLog),oDlgUpd:End()),SelePanel(@nTela)) OF oDlgUpd PIXEL//"Avancar"
oDlgUpd:nStyle := nOR( DS_MODALFRAME, WS_POPUP, WS_CAPTION, WS_VISIBLE )

oPanel1 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oApresenta VAR  OemToAnsi(STR0016) OF oPanel1                        FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL//"Bem-Vindo!"
@ 015,005 GET oMemo1     VAR cApresenta  OF oPanel1 MEMO PIXEL SIZE 180,100 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo1:lReadOnly := .T.

oPanel2 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oTerAceite VAR  OemToAnsi(STR0017) OF oPanel2                         FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL//"Leia com atencao!"
@ 015,005 GET oMemo2     VAR cTerAceite  OF oPanel2 MEMO PIXEL SIZE 180,90 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
@ 109,125 CheckBox oChkAceite VAR lConcordo PROMPT  OemToAnsi(STR0018) SIZE 80,10 Of oPanel2 PIXEL//"Sim, li e aceito o termo acima."
oMemo2:lReadOnly   := .T.
oChkAceite:bChange := {|| Concordo(lConcordo)}

oPanel3 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )

oList := TWBrowse():New( 10, 07, 150, 65,,{ "",  OemToAnsi(STR0019),  OemToAnsi(STR0020) },,oPanel3,,,,,,,,,,,,.F.,,.T.,,.F.,,,)//"Código"##"Empresa"
oList:SetArray(aEmpr)
oList:bLine      := { || { If( aEmpr[oList:nAT,1], oOk, oNOK ), aEmpr[oList:nAt,2], aEmpr[oList:nAT,3] } }
oList:bLDblClick := { || aEmpr[oList:nAt,1] := !aEmpr[oList:nAt,1] } 
@ 095,005 GET oMemo3 VAR cEscEmp OF oPanel3 MEMO PIXEL SIZE 180,20 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo3:lReadOnly := .T.
                              
oPanel4 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 010,000 SAY oSay       VAR  OemToAnsi(STR0021)                            OF oPanel4        PIXEL FONT (TFont():New('Arial',0,-11,.T.,.T.))//"Atualizações Realizadas:" 
@ 050,000 SAY oItemAju   VAR cItemAju                           OF oPanel4        PIXEL FONT (TFont():New('Arial',0,-11,.T.,.T.))
@ 037,000 SAY oAtuTotal  VAR Space(40)                          OF oPanel4        PIXEL
@ 077,000 SAY oAtuParc1  VAR Space(40)                          OF oPanel4        PIXEL
@ 087,000 SAY oAtuParc2  VAR Space(40)                          OF oPanel4        PIXEL
@ 097,000 SAY oAtuParc3  VAR Space(40)                          OF oPanel4        PIXEL
@ 020,000 METER oMtTotal VAR nAtuTotal TOTAL 1000  SIZE 190, 15 OF oPanel4 UPDATE PIXEL
@ 060,000 METER oMtParci VAR nAtuParci TOTAL 1000  SIZE 190, 15 OF oPanel4 UPDATE PIXEL

oPanel5 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oLogUpdate VAR  OemToAnsi(STR0023) OF oPanel5                         FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL//"Atualizações realizadas:"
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
			cAcao                   :=  OemToAnsi(STR0023); oAcao:Refresh()//"Execucao do ajuste"
			oPanel4:lVisibleControl := .T.
			oBtnCancelar:lActive    := .F. //-- A partir deste ponto nao pode mais ser cancelado
			oBtnAvanca:lActive      := .F.
			AjustaTabs()
			cItemAju                :=  OemToAnsi(STR0024); oItemAju:Refresh()//"Andamento do ajuste de cada tabela:" 
			oAtuTotal:cCaption      :=  OemToAnsi(STR0025); oAtuTotal:Refresh()//"Ajuste finalizado!"
			oAtuParc1:cCaption      :=  OemToAnsi(STR0026); oAtuParc1:Refresh()//"Ajuste das tabelas finalizado!"
			oAtuParc2:cCaption      := ''; oAtuParc2:Refresh()
			oAtuParc3:cCaption      := ''; oAtuParc3:Refresh()
			oBtnAvanca:lActive      := .T.
		Else
			lRet := .F.
			oPanel3:lVisibleControl := .T.
			Alert( OemToAnsi(STR0027))//"Selecione a empresa"
		EndIf
	Case nTela == 4
		cAcao                   :=  OemToAnsi(STR0025); oAcao:Refresh()//"Ajuste finalizado!"
		oPanel5:lVisibleControl := .T.
		oBtnCancelar:cCaption   :=  OemToAnsi(STR0028)//"&Salvar Log"
		oBtnCancelar:lActive    := .T.
		oBtnAvanca:cCaption     :=  OemToAnsi(STR0029)//"&Finalizar"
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
±±³ Uso      ³ UPDPCP12                                                   ³±±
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
Private nModulo    := 10 //-- SIGAPCP
Private oMemoLog         



For nEmp:=1 to len(aEmpr)
	If aEmpr[nEmp,1]//Verifica se a empresa deve ser atualizada
		cEmpAtu := aEmpr[nEmp,2]

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Abre o arquivo de Empresas de forma exclusiva e alimenta array com todas as Filiais que terao o ajuste processado ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !OpenSM0(.F.)
			Final( OemToAnsi(STR0030))//"SIGAMAT.EMP em uso!"
		EndIf

		SM0->(dbGotop())
		Do While !SM0->(Eof())
			If SM0->M0_CODIGO == SubStr(cEmpAtu,1,2)
				Exit
			EndIf
			SM0->(dbSkip())
		EndDo
		
		If !Empty(SM0->M0_CODIGO)

			         
			
		
			oAtuParc3:cCaption :=  OemToAnsi(STR0031)+AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)//"Executando compatibilizador para a empresa: "  
		
			MsgRun( OemToAnsi(STR0032)+AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)+'...', OemToAnsi(STR0033),{|| CursorWait(), AbreEmpre(SM0->M0_CODIGO, SM0->M0_CODFIL, cModulo) ,CursorArrow()})	
			
			cFilAnt := SM0->M0_CODFIL //-- Seta para a filial atual a variavel utilizada pela funcao xFilial()
			
			cSolPre:=UPPER(GetNewPar("PT_SOLPRE","X"))
			cSolVac:=UPPER(GetNewPar("PT_SOLVAC","X"))
			cSolDoc:=UPPER(GetNewPar("PT_SOLDOC","X"))
			
			IF cSolPre=='X' .or.  cSolVac=='X' .or.  cSolDoc=='X'
			   MsgAlert("Los parametros PT_SOLPRE, PT_SOLVAC y PT_SOLDOC, no existen, por favor registrelos junto con sus contenidos y vuelva a intentar")
			   msgInfo("Actualización Cancelada!! para Filial "+cFilAnt)
			   exit
			endif                   
			
			IF empty(cSolPre) .or.  empty(cSolVac) .or.  empty(cSolDoc)
			   MsgAlert("Los parametros PT_SOLPRE, PT_SOLVAC y PT_SOLDOC, estan vacios, por favor registre los nombres de las tablas en ellos y vuelva a intentar")
			   msgInfo("Actualización Cancelada!! para Filial "+cFilAnt)
			   exit
			endif          
			
			
			lMsHelpAuto := .F. //-- Seta variavel para forcar a exibicao dos HELPs na tela
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza variaveis da janela principal ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nAtuTotal := 0
			oMtTotal:nTotal := 8
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ LOG - Secao inicial ³          
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lFirst
				cTexto +=  OemToAnsi(STR0035)+DtoC(Date())+ OemToAnsi(STR0036)+SubStr(Time(), 1, 5)+PULALINHA
				cTexto += PULALINHA
				cTexto +=  OemToAnsi(STR0037) +"UPDPTALNOM" +PULALINHA//"LOG do update " 
				lFirst := .F.
			EndIf
			cTexto += '======================'+PULALINHA
			cTexto +=  OemToAnsi(STR0038) + AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)
			cTexto += PULALINHA+PULALINHA
			cTexto +=  OemToAnsi(STR0039)
			cTexto += PULALINHA+PULALINHA
									
			oAtuTotal:cCaption :=  OemToAnsi(STR0040) +"SX3"//"Atualizando o arquivo "
			cTexto += UPDSX3()                                            
			oMtTotal:Set(++nAtuTotal)		
			oAtuTotal:cCaption :=  OemToAnsi(STR0040) +"SX2"//"Atualizando o arquivo "			
			cTexto += UPDSX2()
			oMtTotal:Set(++nAtuTotal)		
			oAtuTotal:cCaption :=  OemToAnsi(STR0040) +"SIX"//"Atualizando o arquivo "			
			cTexto += UPDSIX()                 
			oMtTotal:Set(++nAtuTotal)		
			oAtuTotal:cCaption :=  OemToAnsi(STR0040) +"SX6"//"Atualizando o arquivo "			
			cTexto += UPDSX6()                 
			oMtTotal:Set(++nAtuTotal)					
//			oAtuTotal:cCaption :=  OemToAnsi(STR0040 +"SX7"//"Atualizando o arquivo "			
//			cTexto += UPDSX7()                 
			oMtTotal:Set(++nAtuTotal)					
//			oAtuTotal:cCaption :=  OemToAnsi(STR0040 +"SXB"//"Atualizando o arquivo "			
//			cTexto += UPDSXB()			       
			oMtTotal:Set(++nAtuTotal)					
//			oAtuTotal:cCaption :=  OemToAnsi(STR0040 +"SX1"//"Atualizando o arquivo "			
//			cTexto += UPDSX1()                 
			oMtTotal:Set(++nAtuTotal)					
			oAtuTotal:cCaption :=  OemToAnsi(STR0040) +"SX5"//"Atualizando o arquivo "			
			cTexto += UPDSX5()
			oMtTotal:Set(++nAtuTotal)					
		
						

			
			If Len(aArqUpd) > 0
				nAtuParci := 0
				oMtParci:nTotal := Len(aArqUpd)
			EndIf
		
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				If !(aArqUpd[nX] $ cJaProc)
					If nX == 1
						cTexto +=  OemToAnsi(STR0051)//"Atualizada a estrutura física dos arquivos:"
					EndIf
					oMtParci:Set(++nAtuParci)
					oAtuParc1:cCaption :=  OemToAnsi(STR0052)+PULALINHA+aArqUpd[nX]//"Atualizando estrutura física do arquivo "  
					cTexto += aArqUpd[nX]+PULALINHA

				   //	If Select(aArqUpd[nX])>0 
						dbSelecTArea(aArqUpd[nX])
						dbCloseArea()
					//EndIf
					X31UpdTable(aArqUpd[nX])
					If __GetX31Error()
						Alert(__GetX31Trace())
						cTexto +=  OemToAnsi(STR0053)+aArqUpd[nX]+PULALINHA//"Falha ao atualizar estrutura física do arquivo "
					Else
						cJaProc += aArqUpd[nX]+"*"
					EndIf
				Else
					oMtParci:Set(++nAtuParci)
				EndIf
			Next nY
					
			oMtTotal:Set(++nAtuTotal)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza menu                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
//		cTexto += NewMenu()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                          
			//³ LOG - Secao referente a filial ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cTexto +=  OemToAnsi(STR0042) +AllTrim(SM0->M0_CODFIL+' - '+SM0->M0_FILIAL) +PULALINHA//"*Ajuste feito nas tabelas da filial"
			cTexto += PULALINHA
				
			MsgRun( OemToAnsi(STR0043)+AllTrim(SM0->M0_CODIGO+'-'+SM0->M0_NOME), OemToAnsi(STR0033),{|| RpcClearEnv()})//"Aguarde... Finalizando Ambiente da Empresa "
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
Local cMask	 :=  OemToAnsi(STR0044)//"Arquivos de Log (*.LOG) |*.log|"
Local nOcorr := 0

If !lRet
	If lSalvaUsu
		cFile := cGetFile(cMask, '')
	EndIf	
	If Empty(cFile)
		cFile := 'UPDPTALNOM'+Right(CriaTrab(, .F.), 3)+'.LOG'
		Do While File(cFile)
			cFile := 'UPDPTALNOM'+Right(CriaTrab(, .F.), 3)+'.LOG'
		EndDo
		nOcorr := 1
	ElseIf !(Upper(Right(cFile, 3))=='.LOG')	
		cFile += '.LOG'
		nOcorr := 2
	EndIf
	
	lRet := MemoWrite(cFile, cTexto)
	
	If nOcorr == 1
		Aviso('UPDPTALNOM',  OemToAnsi(STR0045)+cFile+ OemToAnsi(STR0046), {'Ok'})//"Este LOG foi salvo automaticamente como "##" no diretorio dos SXs."
	ElseIf nOcorr == 2
		Aviso('UPDPTALNOM', OemToAnsi(STR0047)+cFile+').', {'Ok'})//"A extencao '.LOG' foi adicionada ao arquivo, que foi salvo do diretorio escolhido ("
	EndIf
EndIf	

Return Nil

//**************************************FUNCIONES DE ACTUALIZACION DEL AS SX'S*************************************
Static Function UPDSX2()
Local aSX2   	 := {}
Local aEstrut	 := {}
Local i      	 := 0 
Local j      	 := 0
Local cTexto     := ""
Local lSX2	 := .F.
Local cAlias := ""
Local cPath	 := ""
Local cNome	 := ""
SX2->(dbSetOrder(1))
SX2->(dbSeek("SA1"))
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)
aEstrut := {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_MODO","X2_PYME"}
If !SX2->(dbSeek(cSolPre))
     aAdd(aSx2,{cSolPre,'',cSolPre+SM0->M0_CODIGO+'0','SOLICITUD DE PRESTAMOS','SOLICITUD DE PRESTAMOS','SOLICITUD DE PRESTAMOS','E',''})
EndIf

If !SX2->(dbSeek(cSolVac))
     aAdd(aSx2,{cSolVac,'',cSolVac+SM0->M0_CODIGO+'0','SOLICITUD DE VACACIONES','SOLICITUD DE VACACIONES','SOLICITUD DE VACACIONES','E',''})
EndIf

If !SX2->(dbSeek(cSolDoc))
     aAdd(aSx2,{cSolDoc,'',cSolDoc+SM0->M0_CODIGO+'0','SOLICITUD DE DOCUMENTOS','SOLICITUD DE DOCUMENTOS','SOLICITUD DE DOCUMENTOS','E',''})
EndIf
SX2->(dbSetOrder(1))
SX2->(DBGOTOP())
nAtuParci := 0
oMtParci:nTotal := Len(aSX2)
For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !sx2->(dbSeek(aSX2[i,1]))
			lSX2	:= .T.
			If Ascan(aArqUpd,{|x| ALLTRIM(x) == ALLTRIM(aSX2[i,1])}) == 0 
				aAdd(aArqUpd,aSX2[i,1])
			EndIf
			If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"-"+aSX2[i,4]+Chr(13)+Chr(10) 
			EndIf  
			RecLock("SX2",.T.)
			For j:=1 To Len(aSX2[i])
				If FieldPos(aEstrut[j]) > 0
					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
				EndIf
			Next j
			SX2->X2_PATH 	:= cPath
			SX2->X2_ARQUIVO	:= aSX2[i,1]+cNome
			dbCommit()   
			MsUnLock()
		EndIf
	EndIf
	oMtParci:Set(++nAtuParci); SysRefresh()
Next i
If lSX2
	cTexto +=  OemToAnsi(STR0055)+CRLF+cAlias+CHR(13)+CHR(10) + PULALINHA
EndIf
Return cTexto                          

Static Function UPDSX3()
Local aSX3   	 := {}
Local aEstrut	 := {}
Local i      	 := 0 
Local j      	 := 0
Local cAlias 	 := "" 
Local cOrdem     := "01"
Local cTexto     := ""
aEstrut := {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL"}
cOrdem := "01"
SX3->(dbSetOrder(2))
If !SX3->(dbSeek(cSolPre+"_FILIAL"))
     aAdd(aSx3,{cSolPre,cOrdem ,cSolPre+'_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal','Branch of the System','@!','','€€€€€€€€€€€€€€€','','',1,'þÀ','','',"" ,'N','','','','','','','','','','','033','','','',''})
     cOrdem := Soma1(cOrdem)
EndIf

If !SX3->(dbSeek(cSolPre+"_MAT   "))
     aAdd(aSx3,{cSolPre,cOrdem ,cSolPre+'_MAT','C',6,0,'Matricula','Matricula','Matricula','Matricula','Matricula','Matricula','','','€€€€€€€€€€€€€€ ','','',0,'þÀ','','',"" ,'N','A','R',' ','','','','','','','','','','','',''})
     cOrdem := Soma1(cOrdem)
EndIf

If !SX3->(dbSeek(cSolPre+"_FECSOL"))
     aAdd(aSx3,{cSolPre,cOrdem ,cSolPre+'_FECSOL','D',8,0,'Fecha Solici','Fecha Solici','Fecha Solici','Fecha Solici','Fecha Solici','Fecha Solici','','','€€€€€€€€€€€€€€ ','','',0,'þÀ','','',"" ,'N','A','R',' ','','','','','','','','','','','',''})
     cOrdem := Soma1(cOrdem)
EndIf

If !SX3->(dbSeek(cSolPre+"_PD    "))
     aAdd(aSx3,{cSolPre,cOrdem ,cSolPre+'_PD','C',3,0,'Concepto','Concepto','Concepto','Concepto','Concepto','Concepto','','','€€€€€€€€€€€€€€ ','','',0,'þÀ','','',"" ,'N','A','R',' ','','','','','','','','','','','',''})
     cOrdem := Soma1(cOrdem)
EndIf

If !SX3->(dbSeek(cSolPre+"_MOTREC"))
     aAdd(aSx3,{cSolPre,cOrdem ,cSolPre+'_MOTREC','C',40,0,'Motivo Recha','Motivo Recha','Motivo Recha','Motivo Rechazo','Motivo Rechazo','Motivo Rechazo','','','€€€€€€€€€€€€€€ ','','',0,'þÀ','','',"" ,'N','A','R',' ','','','','','','','','','','','',''})
     cOrdem := Soma1(cOrdem)
EndIf

If !SX3->(dbSeek(cSolPre+"_IMPORT"))
     aAdd(aSx3,{cSolPre,cOrdem ,cSolPre+'_IMPORT','N',14,2,'Importe','Importe','Importe','Importe','Importe','Importe','999,999,999.99','','€€€€€€€€€€€€€€ ','','',0,'þÀ','','',"" ,'N','A','R',' ','','','','','','','','','','','',''})
     cOrdem := Soma1(cOrdem)
EndIf

If !SX3->(dbSeek(cSolPre+"_FECRES"))
     aAdd(aSx3,{cSolPre,cOrdem ,cSolPre+'_FECRES','D',8,0,'Fch Respuest','Fch Respuest','Fch Respuest','Fch Respuesta','Fch Respuesta','Fch Respuesta','','','€€€€€€€€€€€€€€ ','','',0,'þÀ','','',"" ,'N','A','R',' ','','','','','','','','','','','',''})
     cOrdem := Soma1(cOrdem)
EndIf

If !SX3->(dbSeek(cSolPre+"_SUPERV"))
     aAdd(aSx3,{cSolPre,cOrdem ,cSolPre+'_SUPERV','C',6,0,'Supervisor','Supervisor','Supervisor','Supervisor','Supervisor','Supervisor','','','€€€€€€€€€€€€€€ ','','',0,'þÀ','','',"" ,'N','A','R',' ','','','','','','','','','','','',''})
     cOrdem := Soma1(cOrdem)
EndIf

If !SX3->(dbSeek(cSolPre+"_DIRSUP"))
     aAdd(aSx3,{cSolPre,cOrdem ,cSolPre+'_DIRSUP','C',40,0,'e-Mail Super','e-Mail Super','e-Mail Super','e-Mail Supervisor','e-Mail Supervisor','e-Mail Supervisor','','','€€€€€€€€€€€€€€ ','','',0,'þÀ','','',"" ,'N','A','R',' ','','','','','','','','','','','',''})
     cOrdem := Soma1(cOrdem)
EndIf

If !SX3->(dbSeek(cSolPre+"_STATUS"))
     aAdd(aSx3,{cSolPre,cOrdem ,cSolPre+'_STATUS','C',1,0,'Status','Status','Status','Status','Status','Status','','','€€€€€€€€€€€€€€ ','','',0,'þÀ','','',"" ,'N','A','R',' ','','','','','','','','','','','',''})
     cOrdem := Soma1(cOrdem)
EndIf

cOrdem := "01"
SX3->(dbSetOrder(2))
If !SX3->(dbSeek(cSolVac+"_FILIAL"))
     aAdd(aSx3,{cSolVac,cOrdem ,cSolVac+'_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal','Branch of the System','@!','','€€€€€€€€€€€€€€€','','',1,'þÀ','','',"" ,'N','','','','','','','','','','','033','','','',''})
     cOrdem := Soma1(cOrdem)
EndIf

If !SX3->(dbSeek(cSolVac+"_MAT   "))
     aAdd(aSx3,{cSolVac,cOrdem ,cSolVac+'_MAT','C',6,0,'Matricula','Matricula','Matricula','Matricula','Matricula','Matricula','','','€€€€€€€€€€€€€€ ','','',0,'þÀ','','',"" ,'N','A','R',' ','','','','','','','','','','','',''})
     cOrdem := Soma1(cOrdem)
EndIf

If !SX3->(dbSeek(cSolVac+"_FECSOL"))
     aAdd(aSx3,{cSolVac,cOrdem ,cSolVac+'_FECSOL','D',8,0,'Fch Solicitu','Fch Solicitu','Fch Solicitu','Fch Solicitud','Fch Solicitud','Fch Solicitud','','','€€€€€€€€€€€€€€ ','','',0,'þÀ','','',"" ,'N','A','R',' ','','','','','','','','','','','',''})
     cOrdem := Soma1(cOrdem)
EndIf

If !SX3->(dbSeek(cSolVac+"_PD    "))
     aAdd(aSx3,{cSolVac,cOrdem ,cSolVac+'_PD','C',3,0,'Concepto','Concepto','Concepto','Concepto','Concepto','Concepto','','','€€€€€€€€€€€€€€ ','','',0,'þÀ','','',"" ,'N','A','R',' ','','','','','','','','','','','',''})
     cOrdem := Soma1(cOrdem)
EndIf

If !SX3->(dbSeek(cSolVac+"_FECINI"))
     aAdd(aSx3,{cSolVac,cOrdem ,cSolVac+'_FECINI','D',8,0,'Fch Inicio','Fch Inicio','Fch Inicio','Fch Inicio','Fch Inicio','Fch Inicio','','','€€€€€€€€€€€€€€ ','','',0,'þÀ','','',"" ,'N','A','R',' ','','','','','','','','','','','',''})
     cOrdem := Soma1(cOrdem)
EndIf

If !SX3->(dbSeek(cSolVac+"_FECFIN"))
     aAdd(aSx3,{cSolVac,cOrdem ,cSolVac+'_FECFIN','D',8,0,'Fch Final','Fch Final','Fch Final','Fch Final','Fch Final','Fch Final','','','€€€€€€€€€€€€€€ ','','',0,'þÀ','','',"" ,'N','A','R',' ','','','','','','','','','','','',''})
     cOrdem := Soma1(cOrdem)
EndIf

If !SX3->(dbSeek(cSolVac+"_MOTREC"))
     aAdd(aSx3,{cSolVac,cOrdem ,cSolVac+'_MOTREC','C',40,0,'Motivo Recha','Motivo Recha','Motivo Recha','Motivo Rechazo','Motivo Rechazo','Motivo Rechazo','','','€€€€€€€€€€€€€€ ','','',0,'þÀ','','',"" ,'N','A','R',' ','','','','','','','','','','','',''})
     cOrdem := Soma1(cOrdem)
EndIf

If !SX3->(dbSeek(cSolVac+"_STATUS"))
     aAdd(aSx3,{cSolVac,cOrdem ,cSolVac+'_STATUS','C',1,0,'Status','Status','Status','Status','Status','Status','','','€€€€€€€€€€€€€€ ','','',0,'þÀ','','',"" ,'N','A','R',' ','','','','','','','','','','','',''})
     cOrdem := Soma1(cOrdem)
EndIf

If !SX3->(dbSeek(cSolVac+"_FECRES"))
     aAdd(aSx3,{cSolVac,cOrdem ,cSolVac+'_FECRES','D',8,0,'Fch Respuest','Fch Respuest','Fch Respuest','Fch Respuesta','Fch Respuesta','Fch Respuesta','','','€€€€€€€€€€€€€€ ','','',0,'þÀ','','',"" ,'N','A','R',' ','','','','','','','','','','','',''})
     cOrdem := Soma1(cOrdem)
EndIf

If !SX3->(dbSeek(cSolVac+"_SUPERV"))
     aAdd(aSx3,{cSolVac,cOrdem ,cSolVac+'_SUPERV','C',6,0,'Mat del Supe','Mat del Supe','Mat del Supe','Matricula del supervisor','Matricula del supervisor','Matricula del supervisor','','','€€€€€€€€€€€€€€ ','','',0,'þÀ','','',"" ,'N','A','R',' ','','','','','','','','','','','',''})
     cOrdem := Soma1(cOrdem)
EndIf

If !SX3->(dbSeek(cSolVac+"_DIRSUP"))
     aAdd(aSx3,{cSolVac,cOrdem ,cSolVac+'_DIRSUP','C',40,0,'Mail del Sup','Mail del Sup','Mail del Sup','Mail del Supervisor','Mail del Supervisor','Mail del Supervisor','','','€€€€€€€€€€€€€€ ','','',0,'þÀ','','',"" ,'N','A','R',' ','','','','','','','','','','','',''})
     cOrdem := Soma1(cOrdem)
EndIf

cOrdem := "01"
SX3->(dbSetOrder(2))
If !SX3->(dbSeek(cSolDoc+"_FILIAL"))
     aAdd(aSx3,{cSolDoc,cOrdem ,cSolDoc+'_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal','Branch of the System','@!','','€€€€€€€€€€€€€€€','','',1,'þÀ','','',"" ,'N','','','','','','','','','','','033','','','',''})
     cOrdem := Soma1(cOrdem)
EndIf

If !SX3->(dbSeek(cSolDoc+"_MAT   "))
     aAdd(aSx3,{cSolDoc,cOrdem ,cSolDoc+'_MAT','C',6,0,'Matricula','Matricula','Matricula','Matricula','Matricula','Matricula','','','€€€€€€€€€€€€€€ ','','',0,'þÀ','','',"" ,'N','A','R',' ','','','','','','','','','','','',''})
     cOrdem := Soma1(cOrdem)
EndIf

If !SX3->(dbSeek(cSolDoc+"_FECSOL"))
     aAdd(aSx3,{cSolDoc,cOrdem ,cSolDoc+'_FECSOL','D',8,0,'Fch Solicitu','Fch Solicitu','Fch Solicitu','','','','','','€€€€€€€€€€€€€€ ','','',0,'þÀ','','',"" ,'N','A','R',' ','','','','','','','','','','','',''})
     cOrdem := Soma1(cOrdem)
EndIf

If !SX3->(dbSeek(cSolDoc+"_DOCTO "))
     aAdd(aSx3,{cSolDoc,cOrdem ,cSolDoc+'_DOCTO','C',40,0,'Documento','Documento','Documento','Nombre del Documento','Nombre del Documento','Nombre del Documento','','','€€€€€€€€€€€€€€ ','','',0,'þÀ','','',"" ,'N','A','R',' ','','','','','','','','','','','',''})
     cOrdem := Soma1(cOrdem)
EndIf

If !SX3->(dbSeek(cSolDoc+"_INTERE"))
     aAdd(aSx3,{cSolDoc,cOrdem ,cSolDoc+'_INTERE','C',50,0,'Interesado','Interesado','Interesado','Nombre del Interesado','Nombre del Interesado','Nombre del Interesado','','','€€€€€€€€€€€€€€ ','','',0,'þÀ','','',"" ,'N','A','R',' ','','','','','','','','','','','',''})
     cOrdem := Soma1(cOrdem)
EndIf

cOrdem := "01"
SX3->(dbSetOrder(1))
If !SX3->(dbSeek("RBC"))
   DO WHILE !SX3->(EOF()) .AND. X3_ARQUIVO=="RBC"
	   cOrdem := X3_ORDEM
	   SX3->(DBSKIP())
   ENDDO
ENDIF

SX3->(dbSetOrder(2))
If !SX3->(dbSeek("RBC_DESCME"))
     aAdd(aSx3,{'RBC',cOrdem ,'RBC_DESCME','C',100,0,'Desc Menu','Desc Menu','Desc Menu','Desc Menu','Desc Menu','Desc Menu','','','€€€€€€€€€€€€€€ ','','',0,'þÀ','','',"" ,'N','A','R',' ','','','','','','','','','','','',''})
     cOrdem := Soma1(cOrdem)
EndIf

SX3->(dbSetOrder(2))
If !SX3->(dbSeek("RA_SUPERVI"))
     aAdd(aSx3,{'SRA',cOrdem ,'RA_SUPERVI','C',6,0,'Supervisor','Supervisor','Supervisor','Supervisor','Supervisor','Supervisor','','','€€€€€€€€€€€€€€ ','','',0,'þÀ','','',"" ,'N','A','R',' ','','','','','','','','','','','',''})
     cOrdem := Soma1(cOrdem)
EndIf


nAtuParci := 0
oMtParci:nTotal := Len(aSX3)
For i:= 1 To Len(aSX3)
	cAlias+= "Tabla "+aSX3[i,1] + " se agrego el Campo " + aSX3[i,3] + PULALINHA	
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
		If Ascan(aArqUpd,{|x| ALLTRIM(x) == ALLTRIM(aSX3[i,1])}) == 0  
			aAdd(aArqUpd,aSX3[i,1])
		EndIf
	oMtParci:Set(++nAtuParci); SysRefresh()     
	
Next i       

SX3->(dbSetOrder(2))
If SX3->(dbSeek("RBC_ROTINA"))
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO:=50
	dbCommit() 
	MsUnLock()        
	cAlias+= "Tabla RBC  Campo RBC_DESCRI cambio X3_TAMANHO a 50"+ PULALINHA	
ENDIF
IF !EMPTY(calias) 
  cTexto:= OemToAnsi(STR0054) + PULALINHA+ calias + PULALINHA + PULALINHA
endif                              


Return cTexto
Static Function UPDSIX()
Local cTexto := ""
Local lSIX	 := .F.
Local lNew	 := .F.
Local aSIX   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cAlias := ""
aEstrut :={"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","SHOWPESQ"}
aAdd(aSIX,{cSolPre,'1',cSolPre+'_FILIAL+'+cSolPre+'_MAT+DTOS('+cSolPre+'_FECSOL)','Matricula+Fecha Solici','Matricula+Fecha Solici','Matricula+Fecha Solici',"",'N'})
aAdd(aSIX,{cSolVac,'1',cSolVac+'_FILIAL+'+cSolVac+'_MAT+DTOS('+cSolVac+'_FECSOL)','Matricula+Fch Solicitu','Matricula+Fch Solicitu','Matricula+Fch Solicitu',"",'N'})
aAdd(aSIX,{cSolDoc,'1',cSolDoc+'_FILIAL+'+cSoldoc+'_MAT+DTOS('+cSoldoc+'_FECSOL)','Matricula+Fch Solicitu','Matricula+Fch Solicitu','Matricula+Fch Solicitu',"",'N'})
aAdd(aSIX,{"SR8",'9','R8_FILIAL+R8_MAT+R8_PD','Matricula+Cod. Verba','Matricula+Cod. Concept','Registration+Cod. Concept',"",'N'})
nAtuParci := 0
oMtParci:nTotal := Len(aSIX)
dbSelectArea("SIX")
dbSetOrder(1)
For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !dbSeek(aSIX[i,1]+aSIX[i,2])
			lNew:= .T.
		Else
			lNew:= .F.
		EndIf
	    if lNew 
			lSIX := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"-"+aSIX[i,4]+Chr(13)+Chr(10)
			EndIf
		EndIf
		RecLock("SIX",lNew)
		For j:=1 To Len(aSIX[i])
			If FieldPos(aEstrut[j])>0
				FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
	EndIf
	oMtParci:Set(++nAtuParci); SysRefresh()
Next i
If lSIX
	cTexto +=  OemToAnsi(STR0056)+CRLF+cAlias + CHR(13)+CHR(10)+CRLF
EndIf 
Return cTexto
Static Function UPDSX6()
Local aSX6   := {} 
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ""
Local cAlias := ""
aEstrut := {"X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
aAdd(aSX6,{'','PT_CONVAC','C','Concepto de vacaciones','Concepto de vacaciones','Concepto de vacaciones','','','','','','','102','102','102',"",''})
aAdd(aSX6,{'','PT_ENVAUT','C','S si enviara correo del autorizacion al administra','S si enviara correo del autorizacion al administra','S si enviara correo del autorizacion al administra','dor de nomina','dor de nomina','dor de nomina','','','','S','S','S',"",''})
aAdd(aSX6,{'','PT_LISVAC','C','Concepto de vacaciones','Concepto de vacaciones','Concepto de vacaciones','','','','','','','122,300,301,379,404','122,300,301,379,404','122,300,301,379,404',"",''})
aAdd(aSX6,{'','PT_MAILAN','C','Dreccion de correo electronico del Administrador d','Dreccion de correo electronico del Administrador d','Dreccion de correo electronico del Administrador d','Nomina','Nomina','Nomina','','','','direcc@totvs.com.br','direcc@totvs.com.br','direcc@totvs.com.br',"",''})
aAdd(aSX6,{'','PT_NOTPOR','C','URL de la ubicacion de Noticias para el Portal de','URL de la ubicacion de Noticias para el Portal de','URL de la ubicacion de Noticias para el Portal de','Nomina','Nomina','Nomina','','','','http://news.google.com.mx/news?pz=1&cf=all&ned=es_mx&hl=es&output=rss','http://news.google.com.mx/news?pz=1&cf=all&ned=es_mx&hl=es&output=rss','http://news.google.com.mx/news?pz=1&cf=all&ned=es_mx&hl=es&output=rss',"",''})
aAdd(aSX6,{'','PT_TELNOM','C','Telefono del soporte al Portal de Nomina','Telefono del soporte al Portal de Nomina','Telefono del soporte al Portal de Nomina','','','','','','','','','',"",''})
aAdd(aSX6,{'','PT_SEQSRA','C','Secuencia para los gatillos del portal de Nomina','Secuencia para los gatillos del portal de Nomina','Secuencia para los gatillos del portal de Nomina','','','','','','','020','020','020',"",''})
aAdd(aSX6,{'','PT_LISPRE','C','Concepto de Prestamos','Concepto de Prestamos','Concepto de Prestamos','','','','','','','122,300,301,379,404','122,300,301,379,404','122,300,301,379,404',"",''})
aAdd(aSX6,{'','PT_VACPAG','C','Concepto de Vacaciones Pagadas','Concepto de Vacaciones Pagadas','Concepto de Vacaciones Pagadas','','','','','','','','','',"",''})
nAtuParci := 0
oMtParci:nTotal := Len(aSX6)
dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek("  "+aSX6[i,2]) .And. !dbSeek(cFilAnt+aSX6[i,2])
			lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2] 
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j
			dbCommit()  
			MsUnLock()
			cTexto +=  OemToAnsi(STR0057) + aSX6[i,2] + Chr(13) + Chr(10)
		Else
			cTexto += "El parametro " + aSX6[i,2] + " ya existe y no fué alterado." + Chr(13) + Chr(10)
		EndIf
	EndIf
	oMtParci:Set(++nAtuParci); SysRefresh()
Next i
Return cTexto


Static Function UPDSX5()
Local aSX5   := {}  
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local	cTexto := ""
aEstrut := { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
aAdd(aSX5,{'','00','W1','TIPOS DE DOCUMENTO PARA PORTAL DE NOMINA','TIPOS DE DOCUMENTO PARA PORTAL DE NOMINA','TIPOS DE DOCUMENTO PARA PORTAL DE NOMINA'})
aAdd(aSX5,{'','W1','000001','CARTA DE RECOMENDACION','CARTA DE RECOMENDACION','CARTA DE RECOMENDACION'})
aAdd(aSX5,{'','W1','000002','CARTA DE RETENCION','CARTA DE RETENCION','CARTA DE RETENCION'})
aAdd(aSX5,{'','W1','000003','CARTA PATRONAL','CARTA PATRONAL','CARTA PATRONAL'})
aAdd(aSX5,{'','W1','000004','CARTA PARA EMBAJADA','CARTA PARA EMBAJADA','CARTA PARA EMBAJADA'})
nAtuParci := 0
oMtParci:nTotal := Len(aSX5)
dbSelectArea("SX5")
dbSetOrder(1)
lSX5:=.f.
cAlias:=""
For i:= 1 To Len(aSX5)
	If !Empty(aSX5[i][2])
		If !dbSeek(PADR(aSX5[i,1],2)+aSX5[i,2]+aSX5[i,3])
          lSX5:=.t.
          cAlias+= "Tabla "+aSX5[i,2]+" Item "+aSX5[i,3]+chr(13)+chr(10)
			RecLock("SX5",.T.)
			For j:=1 To Len(aSX5[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX5[i,j])
				EndIf
			Next j
			dbCommit()  
			MsUnLock()
		EndIf
	EndIf
	oMtParci:Set(++nAtuParci); SysRefresh()
Next i
If lSX5
	cTexto :=  OemToAnsi(STR0060)+CRLF+cAlias+CRLF+CRLF 
EndIf
Return(cTexto)
