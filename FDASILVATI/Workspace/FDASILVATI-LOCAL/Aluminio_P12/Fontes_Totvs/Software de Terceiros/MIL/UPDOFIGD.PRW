#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "FILEIO.CH"

#DEFINE X3_USADO_EMUSO 			"€€€€€€€€€€€€€€ "	// TORNA USADO POR TODOS OS MODULOS
#DEFINE X3_USADO_USADOKEY 		"€€€€€€€€€€€€€€°"	// PERMITE ALTERAR SOMENTE O FORMATO E O BROWSE DO USO
#DEFINE X3_USADO_NAOUSADO 		"€€€€€€€€€€€€€€€"	// TORNA NAO USADO PELOS MODULOS
#DEFINE X3_RES					"€€"               	// PERMITE ALTERAR OBRIGATORIO, BROWSE E FORMATO
#DEFINE X3_RESER				"þÀ"				// PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS
#DEFINE X3_RESER_ALTERA_TAM 	"–À"				// PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS E TAMANHO DO CAMPO
#DEFINE X3_RESER_ALT_TAM_DEC	"Ü+"				// PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS E TAMANHO DO CAMPO E DECIMAL
#DEFINE X3_RESER_NUMERICO 		"øÇ" 				// PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS E TAMANHO DO CAMPO E DECIMAL
#DEFINE X3_RESERKEY 			"ƒ€"				// PERMITE ALTERAR SOMENTE O BROWSE DO USO
#DEFINE X3_RESNAO				"›€"               	// PERMITE ALTERAR SOMENTE O FORMATO E O BROWSE DO USO
#DEFINE X3_OBRIGATORIO 	   		"Á€"				// TORNA OBRIGATORIO
#DEFINE X3_NAOOBRIGAT 			"šÀ" 				// TORNA NAO OBRIGATORIO

#DEFINE STR0001 "Andamento do ajuste de cada tabela:"
#DEFINE STR0002 "Atenção: para que o ajuste possa ser efetuado NENHUM usuário pode estar utilizando o sistema!"
#DEFINE STR0003 "SIGAMAT.EMP com problemas!"
#DEFINE STR0004 "&Cancelar"
#DEFINE STR0005 "&Avançar >>"
#DEFINE STR0006 "&Finalizar"
#DEFINE STR0007 "Bem-Vindo!"
#DEFINE STR0008 "Leia com atenção!"
#DEFINE STR0009 "Li e estou ciente."
#DEFINE STR0010 "Código"
#DEFINE STR0011 "Empresa"
#DEFINE STR0012 "Processamento total do ajuste:"
#DEFINE STR0013 "Atualizações realizadas:"
#DEFINE STR0014 "Execução do ajuste"
#DEFINE STR0015 "Processamento parcial do ajuste:"
#DEFINE STR0016 "Ajuste finalizado!"
#DEFINE STR0017 "Ajuste das tabelas finalizado!"
#DEFINE STR0018 "Selecione a empresa"
#DEFINE STR0019 "Ajuste finalizado!"
#DEFINE STR0020 "&Salvar Log"
#DEFINE STR0021 "&Finalizar"
#DEFINE STR0022 "SIGAMAT.EMP em uso!"
#DEFINE STR0023 "Executando compatibilizador para a empresa: "
#DEFINE STR0024 "Inicializando ambiente para a empresa "
#DEFINE STR0025 "Aguarde..."
#DEFINE STR0026 ">> Ajuste iniciado em "
#DEFINE STR0027 ", as "
#DEFINE STR0028 "LOG do update "
#DEFINE STR0029 "Empresa: "
#DEFINE STR0030 "Resultado final da execução do UPD:"
#DEFINE STR0031 "Atualizando o arquivo "
#DEFINE STR0032 "Atualizando estrutura do banco de dados"
#DEFINE STR0033 "Atualizada a estrutura física dos arquivos: "
#DEFINE STR0034 "Atualizando estrutura física do arquivo: "
#DEFINE STR0035 "Falha ao atualizar estrutura física do arquivo: "
#DEFINE STR0036 "*Ajuste feito nas tabelas da empresa "
#DEFINE STR0037 "Finalizando Ambiente da Empresa "
#DEFINE STR0038 "Criada nova tabela: "

#DEFINE PULALINHA CHR(13)+CHR(10)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ UPDOFIGD ³ Autor ³ Andre Luis / Rubens   ³ Data ³ 09/05/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ CI / FNC ³ 002048 - GARANTIA JOHN DEERE                               ³±±
±±³Descricao ³ VMB - cabecalho                                            ³±±
±±³          ³ VMC - itens                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ VERSAO   ³ 11                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UPDOFIGD()

Local lGravouLog := .F.
Local oOk        := LoadBitmap( GetResources(), "LBOK" )
Local oNOk       := LoadBitmap( GetResources(), "LBNO" )
Local oList

Private __cInterNet	:= Nil
Private aArqUpd  	:= {}
Private aEmpr    	:= {}

Private cNomPrg     := substr(procname(0),3)
Private cTitulo    	:= "Update"
Private cAcao      	:= "Compatibilização das tabelas de Gestão de Concessionárias"
Private cArqEmp    	:= 'SIGAMAT.EMP'
Private cApresenta 	:= ''
Private cItemAju   	:= STR0001 // "Andamento do ajuste de cada tabela:"
Private cTerAceite 	:= ''
Private cLogUpdate 	:= ''
Private cEscEmp    	:= STR0002 // "Atenção: para que o ajuste possa ser efetuado NENHUM usuário pode estar utilizando o sistema!"
Private cEmpAtu    	:= ''
Private lConcordo  	:= .F.
Private nTela      	:= 0
Private nAtuTotal  	:= 0
Private nAtuParci  	:= 0
Private lTik        := .f.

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

cApresenta := "A rotina de atualização irá compatibilizar as tabelas de gestão de concessionárias" + PULALINHA
cApresenta += "para implementação da Garantia John Deere."

cTerAceite := "Antes de iniciar a atualização, você deve ler e aceitar os termos e as condições a seguir. Após aceitá-los, você pode prosseguir com a atualização."
cTerAceite += PULALINHA
cTerAceite += PULALINHA
cTerAceite += "AVISO:"
cTerAceite += PULALINHA
cTerAceite += PULALINHA
cTerAceite += "Este compatibilizador irá processar atualizações nos dicionários de dados da(s) empresa(s) selecionada(s) criando assim tabelas, indices, campos e parametros."
cTerAceite += PULALINHA
cTerAceite += PULALINHA
cTerAceite += "OBSERVAÇÃO: A atualização será processada de forma a não impactar nas funcionalidades já existentes no sistema."

SET DELETED ON

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo de Empresas de forma compartilhada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !OpenSM0(.T.)
	Final(STR0003)	// "SIGAMAT.EMP com problemas!"
EndIf
SM0->(DbGotop())
Do While ! SM0->(Eof())
	If !Empty(SM0->M0_CODIGO) .And. aScan(aEmpr, {|x| x[2] == SM0->M0_CODIGO}) == 0
		aAdd(aEmpr, {.F.,SM0->M0_CODIGO,SM0->M0_NOME})
	EndIf
	SM0->(DbSkip())
EndDo
//

DEFINE DIALOG oDlgUpd TITLE "Gestão de Concessionárias - Update" FROM 0, 0 TO 22, 75 SIZE 550, 350 PIXEL

@ 000,000 BITMAP oBmp RESNAME 'Login' OF oDlgUpd SIZE 095, oDlgUpd:nBottom NOBORDER WHEN .F. PIXEL
@ 005,070 SAY oTitulo         VAR cTitulo OF oDlgUpd PIXEL FONT (TFont():New('Arial',0,-13,.T.,.T.))
@ 015,070 SAY oAcao           VAR cAcao   OF oDlgUpd PIXEL
// Botao Cancelar
@ 155,140 BUTTON oBtnCancelar PROMPT STR0004 SIZE 60,14 ACTION ; // "&Cancelar"
	IIf(oBtnCancelar:cCaption == STR0004 ,oDlgUpd:End(),GravaLog(.T.,cLogUpdate,@lGravouLog)) ;
	OF oDlgUpd PIXEL
// Botao Avancar
@ 155,210 BUTTON oBtnAvanca   PROMPT STR0005 SIZE 60,14 ACTION ; // "&Avançar >>"
	IIf(oBtnAvanca:cCaption == STR0006 ,(GravaLog(.F.,cLogUpdate,lGravouLog),oDlgUpd:End()),SelePanel(@nTela)) ;
	OF oDlgUpd PIXEL

oDlgUpd:nStyle := nOR( DS_MODALFRAME, WS_POPUP, WS_CAPTION, WS_VISIBLE )

oPanel1 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oApresenta VAR STR0007 OF oPanel1                        FONT (TFont():New('Arial',0,-13,.T.,.T.)) PIXEL // "Bem-Vindo!"
@ 015,005 GET oMemo1     VAR cApresenta  OF oPanel1 MEMO PIXEL SIZE 180,100 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo1:lReadOnly := .T.

oPanel2 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oTerAceite VAR STR0008     OF oPanel2                        FONT (TFont():New('Arial',0,-13,.T.,.T.)) PIXEL	// "Leia com atenção!"
@ 015,005 GET oMemo2     VAR cTerAceite  OF oPanel2 MEMO PIXEL SIZE 180,90 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
@ 109,125 CheckBox oChkAceite VAR lConcordo PROMPT STR0009 SIZE 80,10 Of oPanel2 PIXEL // "Li e estou ciente."
oMemo2:lReadOnly   := .T.
oChkAceite:bChange := {|| Concordo(lConcordo)}

oPanel3 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )

oList := TWBrowse():New( 10, 07, 150, 65,,{ "", STR0010 , STR0011 },,oPanel3,,,,,,,,,,,,.F.,,.T.,,.F.,,,) // "Código", "Empresa"
oList:SetArray(aEmpr)
oList:bLine      := { || { If( aEmpr[oList:nAT,1], oOk, oNOK ), aEmpr[oList:nAt,2], aEmpr[oList:nAT,3] } }
oList:bLDblClick := { || aEmpr[oList:nAt,1] := !aEmpr[oList:nAt,1] }
oList:bHeaderClick := {|oObj,nCol| IIf( nCol==1 , ( lTik := !lTik , aEval( aEmpr , {|x| x[1] := lTik } ) , oList:Refresh() ) , .t. ) , }

@ 095,005 GET oMemo3 VAR cEscEmp OF oPanel3 MEMO PIXEL SIZE 180,20 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo3:lReadOnly := .T.

oPanel4 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 010,000 SAY oSay       VAR STR0012   OF oPanel4        PIXEL FONT (TFont():New('Arial',0,-11,.T.,.T.)) // "Processamento total do ajuste:"
@ 050,000 SAY oItemAju   VAR cItemAju  OF oPanel4        PIXEL FONT (TFont():New('Arial',0,-11,.T.,.T.))
@ 037,000 SAY oAtuTotal  VAR Space(40) OF oPanel4        PIXEL
@ 077,000 SAY oAtuParc1  VAR Space(40) OF oPanel4        PIXEL
@ 087,000 SAY oAtuParc2  VAR Space(40) OF oPanel4        PIXEL
@ 097,000 SAY oAtuParc3  VAR Space(40) OF oPanel4        PIXEL
@ 020,000 METER oMtTotal VAR nAtuTotal TOTAL 1000  SIZE 190, 15 OF oPanel4 UPDATE PIXEL
@ 060,000 METER oMtParci VAR nAtuParci TOTAL 1000  SIZE 190, 15 OF oPanel4 UPDATE PIXEL

oPanel5 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oLogUpdate VAR STR0013    OF oPanel5                        FONT (TFont():New('Arial',0,-13,.T.,.T.)) PIXEL // "Atualizações realizadas:"
@ 015,005 GET oMemo4     VAR cLogUpdate	OF oPanel5 MEMO PIXEL SIZE 180,90 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo4:lReadOnly   := .T.

ACTIVATE DIALOG oDlgUpd CENTER ON INIT SelePanel(@nTela)

Return Nil

/* ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SelePanel ³ Autor ³  Leonardo Quintania   ³ Data ³ 25/10/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao utilizada para selecao atraves de painel            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function SelePanel(nTela)

Local lRet := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza variaveis da janela principal ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oTitulo:nLeft           := 120
oTitulo:Refresh()
oAcao:nLeft             := 120
oAcao:Refresh()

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
			cAcao                   := STR0014 ; oAcao:Refresh() // "Execução do ajuste"
			oPanel4:lVisibleControl := .T.
			oBtnCancelar:lActive    := .F. //-- A partir deste ponto nao pode mais ser cancelado
			oBtnAvanca:lActive      := .F.
			AjustaTabs()
			cItemAju                := STR0015 ; oItemAju:Refresh() // "Processamento parcial do ajuste:"
			oAtuTotal:cCaption      := STR0016 ; oAtuTotal:Refresh() // "Ajuste finalizado!"
			oAtuParc1:cCaption      := STR0017 ; oAtuParc1:Refresh() // "Ajuste das tabelas finalizado!"
			oAtuParc2:cCaption      := ''; oAtuParc2:Refresh()
			oAtuParc3:cCaption      := ''; oAtuParc3:Refresh()
			oBtnAvanca:lActive      := .T.
		Else
			lRet := .F.
			oPanel3:lVisibleControl := .T.
			Alert(STR0018)
		EndIf
	Case nTela == 4
		cAcao                   := STR0019 ; oAcao:Refresh()//"Ajuste finalizado!"
		oPanel5:lVisibleControl := .T.
		oBtnCancelar:cCaption   := STR0020 //"&Salvar Log"
		oBtnCancelar:lActive    := .T.
		oBtnAvanca:cCaption     := STR0021 //"&Finalizar"
EndCase

If lRet
	nTela ++
EndIf

Return Nil

/* ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaTabs³ Autor ³Leonardo Quintania     ³ Data ³25/10/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao de processamento do ajuste das tabelas              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDATE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function AjustaTabs()

Local cTexto     := ''
Local lRet       := .T.
Local nX         := 0
Local nEmp       := 0
Local lFirst     := .T.
Local cJaProc    := ""

Private __LPYME    := .F.
Private cModulo    := 'VEI'
Private lMsFinalAut:= .F.
Private nModulo    := 11 //-- SIGAVEI
Private oMemoLog

For nEmp:=1 to len(aEmpr)

	// Verifica se a empresa deve ser atualizada
	If aEmpr[nEmp,1]
		cEmpAtu := aEmpr[nEmp,2]

		cJaProc := ""
		aArqUpd := {}

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Abre o arquivo de Empresas de forma exclusiva e alimenta array com todas as Filiais que terao o ajuste processado ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !OpenSM0(.F.)
			Final(STR0022) // "SIGAMAT.EMP em uso!"
		EndIf

		SM0->(dbGotop())
		Do While !SM0->(Eof())
			If SM0->M0_CODIGO == SubStr(cEmpAtu,1,2)
				Exit
			EndIf
			SM0->(dbSkip())
		EndDo
		//

		If !Empty(SM0->M0_CODIGO)

			oAtuParc3:cCaption := STR0023 + AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME) //"Executando compatibilizador para a empresa: "

			MsgRun(STR0024 + AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)+'...',STR0025,{|| CursorWait(), AbreEmpre(SM0->M0_CODIGO, SM0->M0_CODFIL, cModulo) ,CursorArrow()}) // "Inicializando ambiente para a empresa "

			cFilAnt := SM0->M0_CODFIL //-- Seta para a filial atual a variavel utilizada pela funcao xFilial()
			lMsHelpAuto := .F. //-- Seta variavel para forcar a exibicao dos HELPs na tela

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza variaveis da janela principal ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nAtuTotal := 0
			oMtTotal:nTotal := 10

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ LOG - Secao inicial ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lFirst
				cTexto += STR0026 + DtoC(Date()) + STR0027 + SubStr(Time(), 1, 5) + PULALINHA // ">> Ajuste iniciado em " ", as "
				cTexto += PULALINHA
				cTexto += STR0028 + cNomPrg + PULALINHA //"LOG do update "
				lFirst := .F.
			EndIf
			cTexto += '======================'+PULALINHA
			cTexto += STR0029 + AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)	// "Empresa: "
			cTexto += PULALINHA+PULALINHA
			cTexto += STR0030 // "Resultado final da execução do UPD:"
			cTexto += PULALINHA+PULALINHA

			// Tabelas
			oAtuTotal:cCaption := STR0031 +"SX2" // "Atualizando o arquivo "
			cTexto += UpdAtuSX2()
			oMtTotal:Set(++nAtuTotal)

			// Campos
			oAtuTotal:cCaption := STR0031 +"SX3" // "Atualizando o arquivo "
			cTexto += UpdAtuSX3()
// Quando utilizar a funcao UpdAtuSX3, descomentar funcao FS_ALTORDX3 que esta no final do arquivo
			oMtTotal:Set(++nAtuTotal)

			// Indices
			oAtuTotal:cCaption := STR0031 +"SIX" // "Atualizando o arquivo "
			cTexto += UpdAtuSIX()
			oMtTotal:Set(++nAtuTotal)

			// Parametros
			oAtuTotal:cCaption := STR0031 +"SX6" // "Atualizando o arquivo "
			cTexto += UpdAtuSX6()
			oMtTotal:Set(++nAtuTotal)

			oAtuParc1:cCaption := STR0032 //"Atualizando estrutura do banco de dados"

			If Len(aArqUpd) > 0
				nAtuParci := 0
				oMtParci:nTotal := Len(aArqUpd)
			EndIf
			SysRefresh()
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				oMtParci:Set(++nAtuParci)
				If !(aArqUpd[nX] $ cJaProc)

					If nX == 1
						cTexto += STR0033 //"Atualizada a estrutura física dos arquivos: "
					EndIf

					oAtuParc1:cCaption := STR0034 + aArqUpd[nX] // "Atualizando estrutura física do arquivo: "

					cTexto += aArqUpd[nX] + PULALINHA

					If Select(aArqUpd[nX])>0
						dbSelectArea(aArqUpd[nX])
						dbCloseArea()
					EndIf

					X31UpdTable(aArqUpd[nX])
					If __GetX31Error()
						Alert(__GetX31Trace())
						cTexto += STR0035 + aArqUpd[nX] + PULALINHA // "Falha ao atualizar estrutura física do arquivo "
					Else
						cJaProc += aArqUpd[nX]+"*"
					EndIf
				EndIf
			Next nX

			oMtTotal:Set(10)
			SysRefresh()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ LOG - Secao referente a filial ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cTexto += STR0036 + AllTrim(SM0->M0_CODFIL+' - '+SM0->M0_FILIAL) + PULALINHA // "*Ajuste feito nas tabelas da filial"
			cTexto += PULALINHA

			MsgRun(STR0037 + AllTrim(SM0->M0_CODIGO+'-'+SM0->M0_NOME) , STR0025 , {|| RpcClearEnv()})//"Aguarde... Finalizando Ambiente da Empresa "
		EndIf
	EndIf
Next nEmp

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe o LOG do ajuste ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cLogUpdate := cTexto

Return Nil

/* ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³OpenSM0    ³ Autor ³Leonardo Quintania    ³ Data ³25/10/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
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

/* ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AbreEmpre  ³ Autor ³Leonardo Quintania    ³ Data ³ 25/10/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Efetua a abertura da Empresa                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function AbreEmpre(cCodEmp, cCodFil, cModulo)

RpcSetType(3) //-- Nao consome licensas
RpcSetEnv(cCodEmp, cCodFil,,,cModulo) //-- Inicializa as variaveis genericas e abre a empresa/filial

Return Nil

/* ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Concordo   ³ Autor ³Leonardo Quintania    ³ Data ³25/10/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Termo de Aceite                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function Concordo(lConcordo)

If lConcordo
	oBtnAvanca:lActive := .T.
Else
	oBtnAvanca:lActive := .F.
EndIf

Return Nil

/* ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³GravaLog   ³ Autor ³Leonardo Quintania    ³ Data ³25/10/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao utilizada para gravacao do Log                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function GravaLog(lSalvaUsu, cTexto, lRet)
Local cFile  := ''
Local cMask	 := "Arquivos de Log (*.LOG) |*.log|" //"Arquivos de Log (*.LOG) |*.log|"
Local nOcorr := 0

If !lRet
	If lSalvaUsu
		cFile := cGetFile(cMask, '')
	EndIf
	If Empty(cFile)
		cFile := cNomPrg +"_"+ Right(CriaTrab(,.F.),4)+'.LOG'
		Do While File(cFile)
			cFile := cNomPrg +"_"+ Right(CriaTrab(,.F.),4)+'.LOG'
		EndDo
		nOcorr := 1
	ElseIf !(Upper(Right(cFile,3))=='.LOG')
		cFile += '.LOG'
		nOcorr := 2
	EndIf

	lRet := MemoWrite(cFile, cTexto)

	If nOcorr == 1
		Aviso(cNomPrg, "Este LOG foi salvo automaticamente como " + cFile + " no diretorio dos SXs.", {'Ok'}) //"Este LOG foi salvo automaticamente como "##" no diretorio dos SXs."
	ElseIf nOcorr == 2
		Aviso(cNomPrg, "A extencao '.LOG' foi adicionada ao arquivo, que foi salvo do diretorio escolhido (" + cFile + ').', {'Ok'}) //"A extencao '.LOG' foi adicionada ao arquivo, que foi salvo do diretorio escolhido ("
	EndIf
EndIf

Return Nil

/* ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDATUSX2  |Autor ³Leonardo Quintania    ³ Data ³ 25/10/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao de processamento da gravacao do SX2 - Tabelas	      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function UpdAtuSX2()

Local aSX2   := {}
Local aEstrut:= {}
Local nI      := 0
Local nJ      := 0
Local cTexto := ''

aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO","X2_DISPLAY"}

Aadd(aSX2,{'VMB','','VMB990','Garantia JD cabecalho','Garantia JD cabecalho','Gatantia JD cabecalho','','E','E','E',0,'','VMB_FILIAL+VMB_CODGAR'           ,'S',14,''})
Aadd(aSX2,{'VMC','','VMC990','Garantia JD itens'    ,'Garantia JD itens'    ,'Gatantia JD itens'    ,'','E','E','E',0,'','VMC_FILIAL+VMC_CODGAR+VMC_SEQGAR','S',14,''})

Aadd(aSX2,{'VMY','','VMY990','Registro de Produto JD','Registro de Produto JD','Registro de Produto JD','','E','E','E',0,'','VMY_FILIAL+VMY_NUMERO','S',14,''})


If Len(aSX2) == 0
	Return ""
Endif

nAtuParci     	:= 0
oMtParci:nTotal := len(aSX2)

For nI := 1 To Len(aSX2)

	oMtParci:Set(++nAtuParci)
	SysRefresh()

	If !Empty(aSX2[nI,1])
		dbSelectArea("SX2")
		dbSetOrder(1)
		If !dbSeek(aSX2[nI,1])

			RecLock("SX2",.T.)
			For nJ:=1 To Len(aSX2[nI])
				If FieldPos(aEstrut[nJ]) > 0
					FieldPut(FieldPos(aEstrut[nJ]),aSX2[nI,nJ])
				EndIf
			Next j
			SX2->X2_ARQUIVO := aSX2[nI,1] + SM0->M0_CODIGO + "0"
			dbCommit()
			MsUnLock()

			cTexto += STR0038 + aSX2[nI,1] + PULALINHA // "Criada nova tabela: "

		EndIf

	EndIf
Next i

Return cTexto


/* ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDATUSIX  |Autor ³Leonardo Quintania    ³ Data ³ 25/10/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao de processamento da gravacao do SIX - Indices	      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function UpdAtuSIX()

Local cTexto  := ""
Local aSix    := {}
Local aEstrut := {}
Local aOld    := {}
Local nOld    := 0
Local nI      := 0
Local nJ      := 0
Local lDelInd := .F.

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

Aadd(aSIX,{'VMB','1','VMB_FILIAL+VMB_CODGAR'           ,'Codigo Garantia'       ,'Codigo Garantia'       ,'Codigo Garantia'       ,'S','','','S'})
Aadd(aSIX,{'VMB','2','VMB_FILIAL+VMB_NUMOSV+VMB_REPARO','Ord.Serviço + N. Reparo','Ord.Serviço + N. Reparo','Ord.Serviço + N. Reparo','S','','','S'})
Aadd(aSIX,{'VMB','3','VMB_FILIAL+VMB_CLAIM','Num. S.G. JD','Num. S.G. JD','Num. S.G. JD','S','','','S'})
Aadd(aSIX,{'VMB','4','VMB_FILIAL+VMB_CHASSI+VMB_TIPGAR+VMB_SUBGAR','Chassi + Tipo Garant + Subtipo Gar.','Chassi + Tipo Garant + Subtipo Gar.','Chassi + Tipo Garant + Subtipo Gar.','S','','','S'})


Aadd(aSIX,{'VMC','1','VMC_FILIAL+VMC_CODGAR+VMC_SEQGAR','Codigo Garantia + Item','Codigo Garantia + Item','Codigo Garantia + Item','S','','','S'})
Aadd(aSIX,{'VMC','2','VMC_FILIAL+VMC_CODGAR+VMC_TIPTRA+VMC_LOCTRA+VMC_ORIGEM','Codigo Garantia + Tp Trabalho + Local Trab + Origem Reg.','Codigo Garantia + Tp Trabalho + Local Trab + Origem Reg.','Codigo Garantia + Tp Trabalho + Local Trab + Origem Reg.','S','','','S'})
Aadd(aSIX,{'VMC','3','VMC_FILIAL+VMC_CODGAR+VMC_TIPOPS+VMC_GRUITE+VMC_CODITE+VMC_ORIGEM','Cod.Garantia + Tipo Reg. + Grupo Peça + Codigo Peca + Origem Reg.','Cod.Garantia + Tipo Reg. + Grupo Peça + Codigo Peca + Origem Reg.','Cod.Garantia + Tipo Reg. + Grupo Peça + Codigo Peca + Origem Reg.','S','','','S'})
Aadd(aSIX,{'VMC','4','VMC_FILIAL+VMC_CODGAR+VMC_TIPOPS+VMC_CODSER','Cod.Garantia + Tipo Reg. + Cod. Serviço','Cod.Garantia + Tipo Reg. + Cod. Serviço','Cod.Garantia + Tipo Reg. + Cod. Serviço','S','','','S'})
Aadd(aSIX,{'VMC','5','VMC_FILIAL+VMC_CODGAR+VMC_TIPOPS+VMC_PARTNO+VMC_ORIGEM','Cod.Garantia + Tipo Reg. + Cod. Peça F. + Origem Reg.','Cod.Garantia + Tipo Reg. + Cod. Peça F. + Origem Reg.','Cod.Garantia + Tipo Reg. + Cod. Peça F. + Origem Reg.','S','','','S'})

Aadd(aSIX,{'VMY','1','VMY_FILIAL+VMY_NUMERO','Número','Número','Número','S','','','S'})


If Len(aSIX) == 0
	Return ""
Endif

nAtuParci     	:= 0
oMtParci:nTotal := Len(aSIX)

dbSelectArea("SIX")
SIX->(DbSetOrder(1))
For nI := 1 To Len(aSIX)

	oMtParci:Set(++nAtuParci)
	SysRefresh()

	If !Empty(aSIX[nI,1])
		If MsSeek(aSIX[nI,1]+aSIX[nI,2])
			If SIX->PROPRI<>"S"
				aOld := {}
				While !Eof() .And. SIX->INDICE==aSIX[nI,1]
					aadd(aOld,SIX->(RecNo()))
					dbSelectArea("SIX")
					dbSkip()
				EndDo
				For nOld := 1 To Len(aOld)
					SIX->(MsGoto(aOld[nOld]))
					RecLock("SIX")
					SIX->ORDEM := Soma1(SIX->ORDEM,Len(SIX->ORDEM))
					MsUnLock()
				Next nOld
		    EndIf
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		Else
			lDelInd := .F.
	    EndIf
		If !MsSeek(aSIX[nI,1]+aSIX[nI,2])
			RecLock("SIX",.T.)
		Else
			RecLock("SIX",.F.)
		EndIf

		If "["+UPPER(AllTrim(CHAVE))+"]" != "["+UPPER(Alltrim(aSIX[nI,3]))+"]"

			If aScan(aArqUpd,aSIX[nI,1]) == 0
				aAdd(aArqUpd,aSIX[nI,1])
			EndIf

			For nJ:=1 To Len(aSIX[nI])
				If FieldPos(aEstrut[nJ])>0
					FieldPut(FieldPos(aEstrut[nJ]),aSIX[nI,nJ])
				EndIf
			Next nJ
			dbCommit()
			MsUnLock()

			cTexto += aSix[nI,1] + " - " + aSix[nI,3] + PULALINHA

			If lDelInd
				TcInternal(60,RetSqlName(aSix[nI,1]) + "|" + RetSqlName(aSix[nI,1]) + aSix[nI,2]) //Exclui sem precisar baixar o TOP
			Endif
		EndIf

	EndIf
Next i

If !Empty(cTexto)
	cTexto := "Indices atualizados: " + PULALINHA + cTexto + PULALINHA
EndIf

Return cTexto


/* ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDATUSX3  |Autor ³Leonardo Quintania    ³ Data ³25/10/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao de processamento da gravacao do SX3 - Campos		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function UpdAtuSX3()

Local aSX3     := {}
Local aHelps   := {}
Local aHelpPor := {}
Local aHelpEng := {}
Local aHelpSpa := {}
Local nJ       := 0
Local nI       := 0
Local lSX3	   := .F.
Local cTexto   := ""
Local cAlias   := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posicoes a serem consideradas na definicao dos campos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Titulo 		= 12 caracteres
// Descricao 	= 25 caracteres
// Help			= 40 caracteres por linha de help

// Para campos do tipo COMBO (X3_CBOX) utilizar numero como codigo. Ex.:
// 0=Não Permitido;1=Permite Visualização;3=Permite Alteração

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

aEstrut:= {'X3_ARQUIVO','X3_ORDEM','X3_CAMPO','X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO','X3_TITSPA','X3_TITENG','X3_DESCRIC','X3_DESCSPA','X3_DESCENG','X3_PICTURE','X3_VALID','X3_USADO','X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV','X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'}


/////////////////////
// VMB - cabecalho //
/////////////////////

//Aadd(aSX3,{'VMB','12','VMB_MODELO','C',30,,'Modelo','Modelo','Modelo','Modelo','Modelo','Modelo','@!','',X3_USADO_EMUSO,,'',1,X3_RESER,,,,'S',,,,,'','','',,,,'',,'S',,,'N','N','N',})
//aHelpPor :=	{"Informe o Modelo."}
//aHelpSpa :=	aHelpEng := aHelpPor
//PutHelp("PVMB_MODELO",aHelpPor,aHelpEng,aHelpSpa,.T.)
//
//Aadd(aSX3,{'VMB','13','VMB_SERMOD','C',18,,'Serial Model','Serial Model','Serial Model','Serial Model','Serial Model','Serial Model','@!','',X3_USADO_EMUSO,,'',1,X3_RESER,,,,'S',,,,,'','','',,,,'',,'S',,,'N','N','N',})
//aHelpPor :=	{"Informe o serial do Modelo."}
//aHelpSpa :=	aHelpEng := aHelpPor
//PutHelp("PVMB_SERMOD",aHelpPor,aHelpEng,aHelpSpa,.T.)
//
//Aadd(aSX3,{'VMB','27','VMB_NROREF','C',10,,'Nro Referenc','Nro Referenc','Nro Referenc','Nro de Referencia','Nro de Referencia','Nro de Referencia','@!',,X3_USADO_EMUSO,,'',1,X3_RESER,,,,'S',,,,,,,,,,,'',,'S',,,'N','N','N',})
//aHelpPor :=	{"Informe o numero de referencia."}
//aHelpSpa :=	aHelpEng := aHelpPor
//PutHelp("PVMB_NROREF",aHelpPor,aHelpEng,aHelpSpa,.T.)
//
//Aadd(aSX3,{'VMB','29','VMB_NROLOJ','C',10,,'Nro Loja','Nro Loja','Nro Loja','Nro da Loja','Nro da Loja','Nro da Loja','@!',,X3_USADO_EMUSO,,'',1,X3_RESER,,,,'S',,,,,,,,,,,'',,'S',,,'N','N','N',})
//aHelpPor :=	{"Informe o numero da Loja."}
//aHelpSpa :=	aHelpEng := aHelpPor
//PutHelp("PVMB_NROLOJ",aHelpPor,aHelpEng,aHelpSpa,.T.)
//

Aadd(aSX3,{'VMY','01','VMY_FILIAL','C',FWSizeFilial(),0,'Filial','Filial','Filial','Filial','Filial','Filial','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,'S',,,,,,,,,,,,'033',,'S',,,'N','N','N',})
Aadd(aSX3,{'VMY','02','VMY_NUMERO','C',8,0,'Número','Número','Número','Número de Registro','Número de Registro','Número de Registro','@!','NaoVazio().And.ExistChav("VMY")',X3_USADO_EMUSO,'Iif(INCLUI,GetSXENum("VMY","VMY_NUMERO"),VMY_NUMERO)',,1,X3_OBRIGATORIO,,,'S','S','V','R','N',,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMY','03','VMY_BUSIND','C',1,0,'Utilização','Utilização','Utilização','Indicação de Uso','Indicação de Uso','Indicação de Uso','@!','Pertence("BI").and.OFNJD17VLD()',X3_USADO_EMUSO,,,1,X3_OBRIGATORIO,,,'S','N','A','R','N',,'B=Negocio;I=Particular','B=Negocio;I=Particular','B=Negocio;I=Particular',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMY','04','VMY_GETKEY','C',25,0,'Chv Veic','Chv Veic','Chv Veic','Chave do Veículo','Chave do Veículo','Chave do Veículo','@!25','OFNJD17VLD()',X3_USADO_EMUSO,,'V14',1,X3_OBRIGATORIO,,,'S','S','A','R','N',,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMY','05','VMY_CHAINT','C',6,0,'Chassi Int.','Chassi Int.','Chassi Int.','Chassi Interno','Chassi Interno','Chassi Interno','@!',,X3_USADO_EMUSO,,,1,X3_OBRIGATORIO,,,'S','N','V','R','N',,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMY','06','VMY_CLIENT','C',6,0,'Cliente','Cliente','Cliente','Código do Cliente','Código do Cliente','Código do Cliente','@!','ExistCpo("SA1",M->VMY_CLIENTE,,,,.F.)',X3_USADO_EMUSO,,'VSA   ',1,X3_OBRIGATORIO,,,'S','S','A','R','N',,,,,,,,'001',,'S',,,'N','N','N',})
Aadd(aSX3,{'VMY','07','VMY_LOJA'  ,'C',2,0,'Loja','Loja','Loja','Código da Loja','Código da Loja','Código da Loja','@!','Vazio() .or. Existcpo("SA1",M->VMY_CLIENTE+M->VMY_LOJA) ',X3_USADO_EMUSO,,,1,X3_OBRIGATORIO,,,'S','S','A','R','N',,,,,,,,'002',,'S',,,'N','N','N',})
Aadd(aSX3,{'VMY','08','VMY_SNOME' ,'C',40,0,'Sob/Neg Nome','Sob/Neg Nome','Sob/Neg Nome','Sobrenome / Nome do Neg.','Sobrenome / Nome do Neg.','Sobrenome / Nome do Neg.','@!',,X3_USADO_EMUSO,,,1,X3_OBRIGATORIO,,,'S','S','A','R','N',,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMY','09','VMY_NOME'  ,'C',40,0,'Nome / Nome2','Nome / Nome2','Nome','Nome','Nome','Nome','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','A','R','N',,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMY','10','VMY_MNOME' ,'C',40,0,'Nome do Meio','Nome do Meio','Nome do Meio','Nome do meio','Nome do meio','Nome do meio','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','A','R','N',,,,,,'M->VMY_BUSIND=="I"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMY','11','VMY_CONTAT','C',40,0,'Contato','Contato','Contato','Contato do Cliente','Contato do Cliente','Contato do Cliente','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','A','R','N',,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMY','12','VMY_CTYPE' ,'C',2,0,'Tp. Cliente','Tp. Cliente','Tp. Cliente','Tipo do Cliente','Tipo do Cliente','Tipo do Cliente','@!','Vazio() .or. FG_Seek("VX5","' + "'004'" + '+M->VMY_CTYPE",1,.F.,"M->VMY_CTYPED","VX5_DESCRI")',X3_USADO_EMUSO,,'VX5',1,X3_OBRIGATORIO,,,'S','N','A','R','N',,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMY','13','VMY_CTYPED','C',50,0,'Desc. Tp.Cli','Desc. Tp.Cli','Desc. Tp.Cli','Descrição do tipo do cli.','Descrição do tipo do cli.','Descrição do tipo do cli.','@!',,X3_USADO_EMUSO,'IIf(!INCLUI,Posicione("VX5",1,xFilial("VX5")+"004"+VMY->VMY_CTYPE,"VX5_DESCRI"),"")',,1,X3_RESER,,,'S','N','V','V','N',,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMY','14','VMY_STATUS','C',1,0,'Status','Status','Status','Status','Status','Status','@!','Pertence("123")',X3_USADO_EMUSO,,,1,X3_OBRIGATORIO,,,'S','N','A','R','N',,'1=Novo;2=Usado;3=Alugado','1=Novo;2=Usado;3=Alugado','1=Novo;2=Usado;3=Alugado',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMY','15','VMY_MKTCOD','C',2,0,'Finalidade','Finalidade','Finalidade','Código da Finalidade','Código da Finalidade','Código da Finalidade','@!','Vazio() .or. FG_Seek("VX5","' + "'007'" + '+M->VMY_MKTCODE",1,.F.,"M->VMY_MKTDES","VX5_DESCRI")',X3_USADO_EMUSO,,'VX5',1,X3_OBRIGATORIO,,,'S','N','A','R','N',,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMY','16','VMY_MKTDES','C',50,0,'Desc. Final.','Desc. Final.','Desc. Final.','Descrição da Finalidade','Descrição da Finalidade','Descrição da Finalidade','@!',,X3_USADO_EMUSO,'IIf(!INCLUI,Posicione("VX5",1,xFilial("VX5")+"007"+VMY->VMY_MKTCOD,"VX5_DESCRI"),"")',,1,X3_RESER,,,'S','N','V','V','N',,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMY','17','VMY_DTENTR','D',8,0,'Data Entrega','Data Entrega','Data Entrega','Data de Entrega','Data de Entrega','Data de Entrega','@!',,X3_USADO_EMUSO,,,1,X3_OBRIGATORIO,,,'S','S','A','R','N',,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMY','18','VMY_DTFUSE','D',8,0,'Dt. Prim. Uso','Dt. Prim. Uso','Dt. Prim. Uso','Dt. prevista do prim. uso','Dt. prevista do prim. uso','Dt. prevista do prim. uso','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','A','R','N',,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMY','19','VMY_UN1'   ,'C',6,0,'Un. Med 1','Un. Med 1','Un. Med 1','Unidade de Medida 1','Unidade de Medida 1','Unidade de Medida 1','@','Vazio() .or. ExistCPO("VX5","005"+M->VMY_UN1) ',X3_USADO_EMUSO,,'VX5',1,X3_OBRIGATORIO,,,'S','N','A','R','N',,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMY','20','VMY_USO1'  ,'N',10,0,'Qtd. Util. 1','Qtd. Util. 1','Qtd. Util. 1','Quantidade utilizada 1','Quantidade utilizada 1','Quantidade utilizada 1','@E 9999999999','Positivo()',X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R','N',,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMY','21','VMY_UN2'   ,'C',6,0,'Un. Med 2','Un. Med 2','Un. Med 2','Unidade de Medida 2','Unidade de Medida 2','Unidade de Medida 2','@','Vazio() .or. ExistCPO("VX5","005"+M->VMY_UN2) ',X3_USADO_EMUSO,,'VX5',1,X3_RESER,,,'S','N','A','R','N',,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMY','22','VMY_USO2'  ,'N',10,0,'Qtd. Util. 2','Qtd. Util. 2','Qtd. Util. 2','Quantidade utilizada 2','Quantidade utilizada 2','Quantidade utilizada 2','@E 9999999999','Positivo()',X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R','N',,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMY','23','VMY_DTTRAN','D',8,0,'Dt. Transm.','Dt. Transm.','Dt. Transm.','Data de transmissão WS','Data de transmissão WS','Data de transmissão WS','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R','N',,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMY','24','VMY_DRNO'  ,'N',6,0,'Nr. Registro','Nr. Registro','Nr. Registro','Numero de Registro','Numero de Registro','Numero de Registro','@E 999999',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R','N',,,,,,,,,,'S',,,'N','N','N',})

aHelps := {}
Aadd( aHelps , {'VMY_FILIAL' , { "Informe a Filial." } } )
Aadd( aHelps , {'VMY_NUMERO' , { "Informe o número do registro." } } )
Aadd( aHelps , {'VMY_BUSIND' , { "Informe o tipo de utilização." } } )
Aadd( aHelps , {'VMY_GETKEY' , { "Informe o número de série do equipamento." } } )
Aadd( aHelps , {'VMY_CHAINT' , { "Informe o número do chassi interno do","equipamento." } } )
Aadd( aHelps , {'VMY_CLIENT' , { "Informe o código do cliente." } } )
Aadd( aHelps , {'VMY_LOJA'   , { "Informe o número da loja do cliente." } } )
Aadd( aHelps , {'VMY_SNOME'  , { "Informe o sobrenome/nome do negócio." } } )
Aadd( aHelps , {'VMY_NOME'   , { "Informe o nome/nome2." } } )
Aadd( aHelps , {'VMY_MNOME'  , { "Informe o nome do meio." } } )
Aadd( aHelps , {'VMY_CONTAT' , { "Informe o contado do cliente." } } )
Aadd( aHelps , {'VMY_CTYPE'  , { "Informe o tipo do cliente." } } )
Aadd( aHelps , {'VMY_CTYPED' , { "Descrição do tipo do cliente." } } )
Aadd( aHelps , {'VMY_STATUS' , { "Informe o status do equipamento." } } )
Aadd( aHelps , {'VMY_MKTCOD' , { "Informe a finalidade." } } )
Aadd( aHelps , {'VMY_MKTDES' , { "Descrição da finalidade" } } )
Aadd( aHelps , {'VMY_DTENTR' , { "Informe a data de entrega." } } )
Aadd( aHelps , {'VMY_DTFUSE' , { "Informe a data da primeira utilização." } } )
Aadd( aHelps , {'VMY_UN1'    , { "Informe a unidade de medida de","utilização 1." } } )
Aadd( aHelps , {'VMY_USO1'   , { "Informe a quantidade de utilização 1." } } )
Aadd( aHelps , {'VMY_UN2'    , { "Informe a unidade de medida de","utilização 2." } } )
Aadd( aHelps , {'VMY_USO2'   , { "Informe a quantidade de utilização 2." } } )
Aadd( aHelps , {'VMY_DTTRAN' , { "Informe a data de transmissão do","registro." } } )
Aadd( aHelps , {'VMY_DRNO'   , { "Número do registro retornado pela ","John Deere." } } )
For nI := 1 to Len(aHelps)
	PutHelp("P"+AllTrim(aHelps[nI,1]),aHelps[nI,2],aHelps[nI,2],aHelps[nI,2],.T.)
Next nI


//Aadd(aSX3,{'VMB','44','VMB_ORDCPA','C',35,,'Ordem Compra','Ordem Compra','Ordem Compra','Ordem de Compra','Ordem de Compra','Ordem de Compra','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
//Aadd(aSX3,{'VMB','45','VMB_NROREF','C',10,,'Nro Referenc','Nro Referenc','Nro Referenc','Nro de Referencia','Nro de Referencia','Nro de Referencia','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
//Aadd(aSX3,{'VMB','46','VMB_RETNAM','C',35,,'Ret Name','Ret Name','Ret Name','Retailer Name','Retailer Name','Retailer Name','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
//Aadd(aSX3,{'VMB','47','VMB_NROLOJ','C',10,,'Nro Loja','Nro Loja','Nro Loja','Nro da Loja','Nro da Loja','Nro da Loja','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
//Aadd(aSX3,{'VMB','86','VMB_BOAINS','C',1,,'Boa Instalac','Boa Instalac','Boa Instalac','Boa Instalação','Boa Instalação','Boa Instalação','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})

Aadd(aSX3,{'VMB','01','VMB_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,'S','N',,,,,,,,,,,'033',,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','02','VMB_CODGAR','C',8,,'Cod.Garantia','Cod.Garantia','Cod.Garantia','Cod.Garantia','Cod.Garantia','Cod.Garantia','@!',,X3_USADO_EMUSO,'If(Inclui,GetSXENum("VMB","VMB_CODGAR"),VMB->VMB_CODGAR)',,1,X3_OBRIGATORIO,,,'S','S','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','03','VMB_DEALER','C',6,,'Dealer Accou','Dealer Accou','Dealer Accou','Dealer Account','Dealer Account','Dealer Account','@!',,X3_USADO_EMUSO,'GetMV("MV_MIL0005")',,1,X3_OBRIGATORIO,,,'S','S','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','04','VMB_TIPGAR','C',4,,'Tipo Garant','Tipo Garant','Tipo Garant','Tipo Garantia','Tipo Garantia','Tipo Garantia','@!','ExistCPO("VX5","006"+M->VMB_TIPGAR)',X3_USADO_EMUSO,,'VX5',1,X3_OBRIGATORIO,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','05','VMB_DTPGAR','C',25,,'Desc. TP.Gar','Desc. TP.Gar','Desc. TP.Gar','Descrição do tp. Garantia','Descrição do tp. Garantia','Descrição do tp. Garantia','@!',,X3_USADO_EMUSO,'IIf(!INCLUI,Posicione("VX5",1,xFilial("VX5")+"006"+VMB->VMB_TIPGAR,"VX5_DESCRI"),"")',,1,X3_RESER,,,'S','S','V','V',,,,,,,,'Posicione("VX5",1,xFilial("VX5")+"006"+VMB->VMB_TIPGAR,"VX5_DESCRI")',,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','06','VMB_SUBGAR','C',3,,'Subtipo Gar.','Subtipo Gar.','Subtipo Gar.','SubTipo Garantia','SubTipo Garantia','SubTipo Garantia','@!','ExistCPO("VX5","010"+M->VMB_SUBGAR)',X3_USADO_EMUSO,,'VX5',1,X3_RESER,,,'S','S','A','R',,,,,,,'M->VMB_TIPGAR="ZZMK"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','07','VMB_DSBGAR','C',25,,'Desc. Subtip','Desc. Subtipo','Desc. Subtipo','Descr do Subtp. Garantia','Descr do Subtp. Garantia','Descr do Subtp. Garantia','@!',,X3_USADO_EMUSO,'IIf(!INCLUI,Posicione("VX5",1,xFilial("VX5")+"010"+VMB->VMB_SUBGAR,"VX5_DESCRI"),"")',,1,X3_RESER,,,'S','N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','08','VMB_LIFTIM','C',1,,'Life Time','Life Time','Life Time','Garantia para vida toda','Garantia para vida toda','Garantia para vida toda','@!','Percente("01")',X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R',,,'0=Não;1=Sim','0=Não;1=Sim','0=Não;1=Sim',,'M->VMB_TIPGAR="ZPAR"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','09','VMB_NUMOSV','C',8,,'Ord.Serviço','Ord.Serviço','Ord.Serviço','Ordem de Serviço','Ordem de Serviço','Ordem de Serviço','@!','OFNJD15VLD()',X3_USADO_EMUSO,,'VO1',1,X3_OBRIGATORIO,,,'S','S','A','R',,,,,,,'INCLUI',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','10','VMB_REPARO','C',2,,'N. Reparo','N. Reparo','N. Reparo','Número do Reparo','Número do Reparo','Número do Reparo','@!',,X3_USADO_EMUSO,,,1,X3_OBRIGATORIO,,,'S','S','A','R',,,,,,,'INCLUI',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','11','VMB_NREFE2','C',12,,'N. Refer. 2','N. Refer. 2','N. Refer. 2','Numero de Referencia 2','Numero de Referencia 2','Numero de Referencia 2','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','12','VMB_CLAIM','C',12,,'Num. S.G. JD','Num. S.G. JD','Num. S.G. JD','Num. da SG na John Deere','Num. da SG na John Deere','Num. da SG na John Deere','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','13','VMB_CRMEMO','C',10,,'Credit Memo','Credit Memo','Credit Memo','Credit Memo','Credit Memo','Credit Memo','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','14','VMB_STATUS','C',2,,'Status J.D.','Status J.D.','Status J.D.','Status da Garantia (J.D.)','Status da Garantia (J.D.)','Status da Garantia (J.D.)','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R',,,'#OFIOA560CB("016",2)',,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','15','VMB_MEMTYP','C',1,,'Tipo do WM','Tipo do WM','Tipo do WM','Tipo do Warranty Memo','Tipo do Warranty Memo','Tipo do Warranty Memo','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R',,,'1=Pagamento Efetuado;2=Debitado;4=Aguardando NF','1=Pagamento Efetuado;2=Debitado;4=Aguardando NF','1=Pagamento Efetuado;2=Debitado;4=Aguardando NF',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','16','VMB_STATSG','C',1,,'Status S.G.','Status S.G.','Status S.G.','Status da Garantia','Status da Garantia','Status da Garantia','@!','Vazio().or.Pertence("12345")',X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R',,,'1=Pendente NF;2=NF Enviada;3=Pendente Atualizacao NF;4=Pendente Atual. O.S.;5=Pagto Efetuado','1=Pendente NF;2=NF Enviada;3=Pendente Atualizacao NF;4=Pendente Atual. O.S.;5=Pagto Efetuado','1=Pendente NF;2=NF Enviada;3=Pendente Atualizacao NF;4=Pendente Atual. O.S.;5=Pagto Efetuado',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','17','VMB_DTABER','D',8,,'Dt. Abertura','Dt. Abertura','Dt. Abertura','Data de Abertura','Data de Abertura','Data de Abertura','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','18','VMB_DTENVI','D',8,,'Dt. Envio','Dt. Envio','Dt. Envio','Data de Envio da Solicit.','Data de Envio da Solicit.','Data de Envio da Solicit.','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','19','VMB_DTRETO','D',8,,'Dt. Retorno','Dt. Retorno','Dt. Retorno','Data de Retorno da Sol.','Data de Retorno da Sol.','Data de Retorno da Sol.','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','20','VMB_DTATUA','D',8,,'Dt. Atualiz.','Dt. Atualiz.','Dt. Atualiz.','Dt. Ultima Atualização','Dt. Ultima Atualização','Dt. Ultima Atualização','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','21','VMB_CHASSI','C',25,,'Chassi','Chassi','Chassi','Chassi','Chassi','Chassi','@!','OFNJD15VLD()',X3_USADO_EMUSO,,'VV1',1,X3_RESER,,,'S','S','A','R',,,,,,,'INCLUI',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','22','VMB_CHAINT','C',6,,'Chassi Inter','Chassi Inter','Chassi Inter','Numero Interno do Chassi','Numero Interno do Chassi','Numero Interno do Chassi','@!','OFNJD15VLD()',X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','A','R',,,,,,,'INCLUI',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','23','VMB_TIPMAQ','C',5,,'Tp Maquina','Tp Maquina','Tp Maquina','Tp Maquina','Tp Maquina','Tp Maquina','@!','Vazio() .or. ExistCPO("VX5","015"+M->VMB_TIPMAQ) ',X3_USADO_EMUSO,,'VX5',1,X3_RESER,,,'S','S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','24','VMB_APLICA','C',4,,'Aplicação','Aplicação','Aplicação','Aplicação','Aplicação','Aplicação','@!','Vazio().or.FG_Seek("VX5","IF(M->VMB_TIPGAR='+"'ZZBT'"+','+"'008'"+','+"'009'"+')+M->VMB_APLICA",1,.F.,"M->VMB_APLICD","VX5_DESCRI")',X3_USADO_EMUSO,,'VX5',1,X3_RESER,,,'S','N','A','R',,,,,,,'M->VMB_TIPGAR$"ZZTK/ZZBT"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','25','VMB_APLICD','C',50,,'Desc. Aplic.','Desc. Aplic.','Desc. Aplic.','Descrição da aplicação','Descrição da aplicação','Descrição da aplicação','@!',,X3_USADO_EMUSO,'IIf(!INCLUI,Posicione("VX5",1,xFilial("VX5")+IIF(VMB->VMB_TIPGAR="ZZBT","008","009")+VMB->VMB_APLICA,"VX5_DESCRI"),"")',,1,X3_RESER,,,'S','N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','26','VMB_NROAUT','C',20,,'Nro.Autoriz','Nro.Autoriz','Nro.Autoriz','Nro da Autorização','Nro da Autorização','Nro da Autorização','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','A','R',,,,,,,'M->VMB_TIPGAR="ZZTK"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','27','VMB_INSPOR','C',1,,'Instalad por','Instalad por','Instalad por','Instalado por','Instalado por','Instalado por','@!','OFNJD15VLD()',X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R',,,'C=Cliente;D=Concessionário;F=Fábrica;R=Concessionária/Cliente','C=Cliente;D=Concessionário;F=Fábrica;R=Concessionária/Cliente','C=Cliente;D=Concessionário;F=Fábrica;R=Concessionária/Cliente',,'M->VMB_TIPGAR$"ZZPAR/ZPTK/ZZBT"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','28','VMB_MODELO','C',30,,'Modelo','Modelo','Modelo','Modelo','Modelo','Modelo','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','29','VMB_SERMOD','C',18,,'Serial Model','Serial Model','Serial Model','Serial Model','Serial Model','Serial Model','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','30','VMB_NROPIP','C',40,,'Nro.PIP','Nro.PIP','Nro.PIP','Nro PIP','Nro PIP','Nro PIP','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','A','R',,,,,,,'M->VMB_TIPGAR="ZPIP"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','31','VMB_INSDAT','D',8,,'Dt.Instalac','Dt.Instalac','Dt.Instalac','Dt.Instalação','Dt.Instalação','Dt.Instalação','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','32','VMB_QTDUTI','N',8,0,'Uso da Maq.','Uso da Maq.','Uso da Maq.','Uso da Máquina','Uso da Máquina','Uso da Máquina','@E 99,999,999','OFNJD15UH()',X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','33','VMB_UNIMED','C',6,,'Unid.Medida','Unid.Medida','Unid.Medida','Unidade de Medida','Unidade de Medida','Unidade de Medida','@!','Vazio() .or. ExistCPO("VX5","005"+M->VMB_UNIMED) ',X3_USADO_EMUSO,,'VX5',1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','34','VMB_CODSTA','C',1,,'Status Prop.','Status Prop.','Status Prop.','Codigo Status Propriet.','Codigo Status Propriet.','Codigo Status Propriet.','@!','Vazio() .or. Pertence("1234")',X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','A','R',,,'1=Vendido;2=Em Estoque;3=Alugado;4=Demonstração','1=Vendido;2=Em Estoque;3=Alugado;4=Demonstração','1=Vendido;2=Em Estoque;3=Alugado;4=Demonstração',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','35','VMB_GRUITE','C',4,,'Grupo Peça','Grupo Peça','Grupo Peça','Grupo da Peça','Grupo da Peça Falha','Grupo da Peça Falha','@!','OFNJD15VLD()',X3_USADO_EMUSO,,'BM1',1,X3_RESER,,,'S','N','A','R',,,,,,,'M->VMB_TIPGAR#"ZZMK"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','36','VMB_CODITE','C',27,,'Codigo Peça','Codigo Peça','Codigo Peça','Codigo da Peça','Codigo da Peça','Codigo da Peça','@!','OFNJD15VLD()',X3_USADO_EMUSO,,'B16',1,X3_RESER,,,'S','N','A','R',,,,,,,'M->VMB_TIPGAR#"ZZMK"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','37','VMB_KEYPAR','C',18,,'Peça Chave','Peça Chave','Peça Chave','Peça Chave','Peça Chave','Peça Chave','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','38','VMB_SERCOM','C',18,,'Serial Comp','Serial Comp','Serial Comp','Serial do Componente','Serial do Componente','Serial do Componente','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','39','VMB_PLAMAN','C',18,,'Plano Manut','Plano Manut','Plano Manut','Plano de Manutenção','Plano de Manutenção','Plano de Manutenção','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','40','VMB_INTSRV','C',4,,'Interv. Srvc','Interv. Srvc','Interv. Srvc','Intervalo do Serviço','Intervalo do Serviço','Intervalo do Serviço','@!','Vazio() .or. FG_Seek("VX5","' + "'014'" + '+M->VMB_INTSRV",1,.F.,"M->VMB_INTSRD","VX5_DESCRI")',X3_USADO_EMUSO,,'VX5',1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','41','VMB_INTSRD','C',30,,'Descrição','Descrição','Descrição','Descrição','Descrição','Descrição','@!',,X3_USADO_EMUSO,'IIf(!INCLUI,Posicione("VX5",1,xFilial("VX5")+"014"+VMB->VMB_INTSRV,"VX5_DESCRI"),"")',,1,X3_RESER,,,'S','N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','42','VMB_USOPEC','N',22,,'Uso da Peça','Uso da Peça','Uso da Peça','Uso da Peça','Uso da Peça','Uso da Peça','@E 9999999999',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','43','VMB_UNUSPC','C',6,,'Un. Uso Peça','Un. Uso Peça','Un. Uso Peça','Un. de Medida do Uso Peça','Un. de Medida do Uso Peça','Un. de Medida do Uso Peça','@!','Vazio() .or. ExistCPO("VX5","005"+M->VMB_UNUSPC) ',X3_USADO_EMUSO,,'VX5',1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','44','VMB_TESRES','C',20,,'Result. Test','Result. Test','Result. Test','Resultado de testes','Resultado de testes','Resultado de testes','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,'M->VMB_TIPGAR="ZZBT"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','45','VMB_DTFALH','D',8,,'Dt. da Falha','Dt. da Falha','Dt. da Falha','Data da Falha','Data da Falha','Data da Falha','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','46','VMB_FALHA','C',2,,'Cod. Falha','Cod. Falha','Cod. Falha','Codigo da Falha','Codigo da Falha','Codigo da Falha','@!','Vazio() .or. OFNJD15VLD()',X3_USADO_EMUSO,,'VX5',1,X3_RESER,,,'S','S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','47','VMB_FALHAD','C',30,,'Desc. Falha','Desc. Falha','Desc. Falha','Descrição da Falha','Descrição da Falha','Descrição da Falha','@!',,X3_USADO_EMUSO,'IIf(!INCLUI,Posicione("VX5",1,xFilial("VX5")+IIF(VMB->VMB_TIPGAR="ZZBT","024","011")+VMB->VMB_FALHA,"VX5_DESCRI"),"")',,1,X3_RESER,,,'S','S','V','V',,,,,,,,'OFIOA560DS(IIF(VMB->VMB_TIPGAR="ZZBT","024","011"),VMB->VMB_FALHA)',,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','48','VMB_FALCOM','C',40,,'Coment Falha','Coment Falha','Coment Falha','Comentário da Falha','Comentário da Falha','Comentário da Falha','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','49','VMB_ALTMED','N',5,3,'Alt.M. Talao','Alt.M. Talao','Alt.M. Talao','Altura Media do Talão','Altura Media do Talão','Altura Media do Talão','@E 9.999',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','50','VMB_UNIALT','C',6,,'Unid. Altura','Unid. Altura','Unid. Altura','Unid de medida da Altura','Unid de medida da Altura','Unid de medida da Altura','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','51','VMB_FALARE','C',40,,'Area Falha','Area Falha','Area Falha','Area da Falha','Area da Falha','Area da Falha','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','52','VMB_MAQPAR','C',2,,'Tempo Parada','Tempo Parada','Tempo Parada','Tempo de Maq. Parada','Tempo de Maq. Parada','Tempo de Maq. Parada','@!','Vazio() .or. FG_Seek("VX5","' + "'012'" + '+M->VMB_MAQPAR",1,.F.,"M->VMB_MAQPAD","VX5_DESCRI")',X3_USADO_EMUSO,,'VX5',1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','53','VMB_MAQPAD','C',30,,'Descrição','Descrição','Descrição','Descrição Tempo M. Parada','Descrição Tempo M. Parada','Descrição Tempo M. Parada','@!',,X3_USADO_EMUSO,'IIf(!INCLUI,Posicione("VX5",1,xFilial("VX5")+"012"+VMB->VMB_MAQPAR,"VX5_DESCRI"),"")',,1,X3_RESER,,,'S','N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','54','VMB_DTACCS','C',20,,'Caso DTAC','Caso DTAC','Caso DTAC','Caso DTAC','Caso DTAC','Caso DTAC','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','55','VMB_DTACSL','C',10,,'Solução DTAC','Solução DTAC','Solução DTAC','Solução DTAC','Solução DTAC','Solução DTAC','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','56','VMB_OSANTE','C',8,,'OS Anterior','OS Anterior','OS Anterior','OS Anterior','OS Anterior','OS Anterior','@!','Vazio() .or. OFNJD15VLD()',X3_USADO_EMUSO,,'VO1',1,X3_RESER,,,'S','N','A','R',,,,,,,'M->VMB_INSPOR $ "D/R"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','57','VMB_SRANTE','C',3,,'Série NF Ant','Série NF Ant','Série NF Ant','Série Nota Fiscal Ant.','Série Nota Fiscal Ant.','Série Nota Fiscal Ant.','@!','Vazio() .or. OFNJD15VLD()',X3_USADO_EMUSO,,' ',1,X3_RESER,,,'S','N','A','R',,,,,,,'M->VMB_INSPOR == "C"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','58','VMB_NFANTE','C',9,,'NF Anterior','NF Anterior','NF Anterior','Nota Fiscal Anterior','Nota Fiscal Anterior','Nota Fiscal Anterior','@!','Vazio() .or. OFNJD15VLD()',X3_USADO_EMUSO,,' ',1,X3_RESER,,,'S','N','A','R',,,,,,,'M->VMB_INSPOR == "C"',,'018',,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','59','VMB_DATMAN','D',8,,'Data Reparo','Data Reparo','Data Reparo','Data do Reparo','Data do Reparo','Data do Reparo','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','60','VMB_TIPESP','C',2,,'Tp. Especial','Tp. Especial','Tp. Especial','Tipo Especial','Tipo Especial','Tipo Especial','@!','Vazio() .or. FG_Seek("VX5","' + "'013'" + '+M->VMB_TIPESP",1,.F.,"M->VMB_TIPESD","VX5_DESCRI")',X3_USADO_EMUSO,,'VX5',1,X3_RESER,,,'S','N','A','R',,,,,,,'M->VMB_TIPGAR="ZSPA"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','61','VMB_TIPESD','C',30,,'Descrição','Descrição','Descrição','Descrição Tipo Especial','Descrição Tipo Especial','Descrição Tipo Especial','@!',,X3_USADO_EMUSO,'IIf(!INCLUI,Posicione("VX5",1,xFilial("VX5")+"013"+VMB->VMB_TIPESP,"VX5_DESCRI"),"")',,1,X3_RESER,,,'S','N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','62','VMB_TOTALG','N',11,2,'Total S.G.','Total S.G.','Total S.G.','Total da Garantia','Total da Garantia','Total da Garantia','@E 99,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','63','VMB_TOTALD','N',11,2,'Total Distr.','Total Distr.','Total Distr.','Total distribuido da Gar.','Total distribuido da Gar.','Total distribuido da Gar.','@E 99,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','64','VMB_CLIVAL','N',11,2,'Cliente (R$)','Cliente (R$)','Cliente (R$)','Valor da Contr. Cliente','Valor da Contr. Cliente','Valor da Contr. Cliente','@E 99,999,999.99','Vazio() .or. OFNJD15VLD()',X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,'M->VMB_TIPGAR="ZSPA"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','65','VMB_CLIPER','N',6,2,'Cliente (%)','Cliente (%)','Cliente (%)','Perc. da Contr. Cliente','Perc. da Contr. Cliente','Perc. da Contr. Cliente','@E 999.99','Vazio() .or. OFNJD15VLD()',X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,'M->VMB_TIPGAR="ZSPA"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','66','VMB_CLIVAR','N',11,2,'Cli. Ret (R$)','Cli. Ret (R$)','Cli. Ret (R$)','Vl. Contr. Cliente (Ret)','Vl. Contr. Cliente (Ret)','Vl. Contr. Cliente (Ret)','@E 99,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','67','VMB_CONVAL','N',11,2,'Conces. (R$)','Conces. (R$)','Conces. (R$)','Valor da Contr. Conces.','Valor da Contr. Conces.','Valor da Contr. Conces.','@E 99,999,999.99','Vazio() .or. OFNJD15VLD()',X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,'M->VMB_TIPGAR="ZSPA"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','68','VMB_CONPER','N',6,2,'Conces. (%)','Conces. (%)','Conces. (%)','Perc. da Contr. Conces.','Perc. da Contr. Conces.','Perc. da Contr. Conces.','@E 999.99','Vazio() .or. OFNJD15VLD()',X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,'M->VMB_TIPGAR="ZSPA"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','69','VMB_CONVAR','N',11,2,'Con. Ret(R$)','Con. Ret(R$)','Con. Ret(R$)','Vl. Contr. Conces.(Ret)','Vl. Contr. Conces.(Ret)','Vl. Contr. Conces.(Ret)','@E 99,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','70','VMB_JDVAL','N',11,2,'J. Deere (R$)','J. Deere (R$)','J. Deere (R$)','Valor da Contr. Montadora','Valor da Contr. Montadora','Valor da Contr. Montadora','@E 99,999,999.99','Vazio() .or. OFNJD15VLD()',X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,'M->VMB_TIPGAR="ZSPA"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','71','VMB_JDPER','N',6,2,'J. Deere (%)','J. Deere (%)','J. Deere (%)','Perc. da Contr. Montadora','Perc. da Contr. Montadora','Perc. da Contr. Montadora','@E 999.99','Vazio() .or. OFNJD15VLD()',X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,'M->VMB_TIPGAR="ZSPA"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','72','VMB_JDVAR','N',11,2,'J.D. Ret(R$)','J.D. Ret(R$)','J.D. Ret(R$)','Vl Contr. Montadora (Ret)','Vl Contr. Montadora (Ret)','Vl Contr. Montadora (Ret)','@E 99,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','73','VMB_QUEOBS','M',47,0,'Rec Operador','Rec Operador','Rec Operador','Reclamação do Operador','Reclamação do Operador','Reclamação do Operador','@!',,X3_USADO_EMUSO,'E_MSMM(VMB->VMB_QUEMEM,47)',,1,X3_RESER,,,'S','N','A','V',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VMB','74','VMB_QUEMEM','C',6,0,'Rec Operador','Rec Operador','Rec Operador','Reclamação do Operador','Reclamação do Operador','Reclamação do Operador','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','75','VMB_CAUOBS','M',47,0,'Causa Falha','Causa Falha','Causa Falha','Causa da Falha','Causa da Falha','Causa da Falha','@!',,X3_USADO_EMUSO,'E_MSMM(VMB->VMB_CAUMEM,47)',,1,X3_RESER,,,'S','N','A','V',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VMB','76','VMB_CAUMEM','C',6,0,'Causa Falha','Causa Falha','Causa Falha','Causa da Falha','Causa da Falha','Causa da Falha','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','77','VMB_COROBS','M',47,0,'Correção','Correção','Correção','Correção','Correção','Correção','@!',,X3_USADO_EMUSO,'E_MSMM(VMB->VMB_CORMEM,47)',,1,X3_RESER,,,'S','N','A','V',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VMB','78','VMB_CORMEM','C',6,0,'Correção','Correção','Correção','Correção','Correção','Correção','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','79','VMB_ESPOBS','M',47,0,'Reg. Acordo','Reg. Acordo','Reg. Acordo','Regulamento do Acordo','Regulamento do Acordo','Regulamento do Acordo','@!',,X3_USADO_EMUSO,'E_MSMM(VMB->VMB_ESPMEM,47)',,1,X3_RESER,,,'S','N','A','V',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VMB','80','VMB_ESPMEM','C',6,0,'Reg. Acordo','Reg. Acordo','Reg. Acordo','Regulamento do Acordo','Regulamento do Acordo','Regulamento do Acordo','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','81','VMB_NOTRAV','C',1,,'Deslocamento','Deslocamento','Deslocamento','Deslocamento','Deslocamento','Deslocamento','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R',,,'0=Não;1=Sim','0=Não;1=Sim','0=Não;1=Sim',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','82','VMB_CODDBS','C',10,,'Código DBS','Código DBS','Código DBS','Código DBS','Código DBS','Código DBS','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','83','VMB_DTWMEM','D',8,,'Dt. Proc. WM','Dt. Proc. WM','Dt. Proc. WM','Data de Proc. Do Warr Mem','Data de Proc. Do Warr Mem','Data de Proc. Do Warr Mem','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','84','VMB_WARRME','C',70,,'Warranty M.','Warranty M.','Warranty M.','Ult. Warranty Memo proc.','Ult. Warranty Memo proc.','Ult. Warranty Memo proc.','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','85','VMB_SRVSNF','C',3,,'Serie NF Srv','Serie NF Srv','Serie NF Srv','Serie da NF de Servico','Serie da NF de Servico','Serie da NF de Servico','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','86','VMB_SRVNNF','C',9,,'Num. NF Srv','Num. NF Srv','Num. NF Srv','Num. da NF de Servico','Num. da NF de Servico','Num. da NF de Servico','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R',,,,,,,,,'018',,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','87','VMB_WAROBS','M',80,0,'Obs. WM','Obs. WM','Obs. WM','Obs. Warranty Memo','Obs. Warranty Memo','Obs. Warranty Memo','@!',,X3_USADO_EMUSO,'E_MSMM(VMB->VMB_WARMEM,47)',,1,X3_RESER,,,'S','N','V','V',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VMB','88','VMB_WARMEM','C',6,0,'Obs. WM','Obs. WM','Obs. WM','Obs. Warranty Memo','Obs. Warranty Memo','Obs. Warranty Memo','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','89','VMB_STOTPC','N',11,2,'Sub-Tot Pç','Sub-Tot Pç','Sub-Tot Pç','Sub-Total de Peças','Sub-Total de Peças','Sub-Total de Peças','@E 99,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','90','VMB_ADITPC','N',11,2,'Aditivo Pç','Aditivo Pç','Aditivo Pç','Aditivo de Peças','Aditivo de Peças','Aditivo de Peças','@E 99,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','91','VMB_RETEPC','N',11,2,'Retenção Pç','Retenção Pç','Retenção Pç','Retenção de Peças','Retenção de Peças','Retenção de Peças','@E 99,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','92','VMB_TOTAPC','N',11,2,'Total Pç','Total Pç','Total Pç','Total de Peças','Total de Peças','Total de Peças','@E 99,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','93','VMB_STOTSV','N',11,2,'Sub-Tot Srv','Sub-Tot Srv','Sub-Tot Srv','Sub-Total de Serviços','Sub-Total de Serviços','Sub-Total de Serviços','@E 99,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','94','VMB_ADITSV','N',11,2,'Aditivo Srv','Aditivo Srv','Aditivo Srv','Aditivo de Serviços','Aditivo de Serviços','Aditivo de Serviços','@E 99,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','95','VMB_RETESV','N',11,2,'Retenção Srv','Retenção Srv','Retenção Srv','Retenção de Serviços','Retenção de Serviços','Retenção de Serviços','@E 99,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','96','VMB_TOTASV','N',11,2,'Total Srv','Total Srv','Total Srv','Total de Serviços','Total de Serviços','Total de Serviços','@E 99,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','97','VMB_DESLOC','N',11,2,'Deslocamento','Deslocamento','Deslocamento','Deslocamento','Deslocamento','Deslocamento','@E 99,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','98','VMB_OUTRAS','N',11,2,'Outras Desp.','Outras Desp.','Outras Desp.','Outras Despesas','Outras Despesas','Outras Despesas','@E 99,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','99','VMB_TOTALW','N',11,2,'Total Gar.','Total Gar.','Total Gar.','Valor total da Garantia','Valor total da Garantia','Valor total da Garantia','@E 99,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','A0','VMB_REMPEC','C',1,0,'Remessa Peca','Remessa Peca','Remessa Peca','Gerar Remessa de Peça','Gerar Remessa de Peça','Gerar Remessa de Peça','@!','Vazio() .or. Pertence("01")',X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R',,,'0=Nao;1=Sim',,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','A1','VMB_MREEMP','N',11,2,'M. Reem Peca','M. Reem Peca','M. Reem Peca','Matriz Reembolso Peca','Matriz Reembolso Peca','Matriz Reembolso Peca','@E 99,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMB','A2','VMB_MREEMS','N',11,2,'M. Reem Srvc','M. Reem Srvc','M. Reem Srvc','Matriz Reembolso Srvc','Matriz Reembolso Srvc','Matriz Reembolso Srvc','@E 99,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})

aHelps := {}
AADD( aHelps,{'VMB_CODGAR',{"Informe o Código da Garantia."}})
AADD( aHelps,{'VMB_DEALER',{"Informe o Código do Dealer na John","Deere."}})
AADD( aHelps,{'VMB_TIPGAR',{"Informe o Tipo da Garantia."}})
AADD( aHelps,{'VMB_DTPGAR',{"Descrição do tipo da garantia."}})
AADD( aHelps,{'VMB_SUBGAR',{"Informe o SubTipo da Garantia."}})
AADD( aHelps,{'VMB_DSBGAR',{"Descrição do subtipo da garantia."}})
AADD( aHelps,{'VMB_LIFTIM',{"Informe se a Garantia para a Vida Toda."}})
AADD( aHelps,{'VMB_NUMOSV',{"Informe a Ordem de Serviço."}})
AADD( aHelps,{'VMB_REPARO',{"Informe o número do reparo."}})
AADD( aHelps,{'VMB_NREFE2',{"Informe o número do referência 2."}})
AADD( aHelps,{'VMB_CLAIM' ,{"Número da solicitação da garantia","no portal da John Deere."}})
AADD( aHelps,{'VMB_CRMEMO',{"Número do Memo Credito."}})
AADD( aHelps,{'VMB_STATUS',{"Status da solicitação de garantia","no portal da John Deere."}})
AADD( aHelps,{'VMB_MEMTYP',{"Código do último arquivo de retorno","processado."}})
AADD( aHelps,{'VMB_STATSG',{"Status da solicitação de garantia."}})
AADD( aHelps,{'VMB_DTABER',{"Informe data de abertura da solicitação","de garantia."}})
AADD( aHelps,{'VMB_DTENVI',{"Informe data de envio da solicitação","de garantia."}})
AADD( aHelps,{'VMB_DTRETO',{"Informe data de retorno da solicitação","de garantia."}})
AADD( aHelps,{'VMB_DTATUA',{"Informe data da última atualização da","solicitação de garantia no portal da","John Deere."}})
AADD( aHelps,{'VMB_CHASSI',{"Informe o número de série/chassi do","equipamento."}})
AADD( aHelps,{'VMB_CHAINT',{"Informe o número do chassi interno do","equipamento."}})
AADD( aHelps,{'VMB_TIPMAQ',{"Informe o tipo da máquina."}})
AADD( aHelps,{'VMB_APLICA',{"Informe a Aplicação."}})
AADD( aHelps,{'VMB_APLICD',{"Descrição da aplicação."}})
AADD( aHelps,{'VMB_NROAUT',{"Informe o Número da Autorização."}})
AADD( aHelps,{'VMB_INSPOR',{"Informe se foi instalado por:","C=Cliente","D=Concessionário","F=Fábrica","R=Concessionária/Cliente"}})
AADD( aHelps,{'VMB_MODELO',{"Informe o modelo do equipamento quando","se tratar de uma solicitação de garantia","de outra marca."}})
AADD( aHelps,{'VMB_SERMOD',{"Informe o número de série do equipamento","quando se tratar de uma solicitação de","garantia de outra marca."}})
AADD( aHelps,{'VMB_NROPIP',{"Informe o número do PMP."}})
AADD( aHelps,{'VMB_INSDAT',{"Informe a data de instalação."}})
AADD( aHelps,{'VMB_QTDUTI',{"Informe a quantidade de utilização."}})
AADD( aHelps,{'VMB_UNIMED',{"Informe a unidade de medida da","utilização."}})
AADD( aHelps,{'VMB_CODSTA',{"Informe o código do status do ","proprietário."}})
AADD( aHelps,{'VMB_GRUITE',{"Informe o grupo da peça falha."}})
AADD( aHelps,{'VMB_CODITE',{"Informe o código da peça falha."}})
AADD( aHelps,{'VMB_KEYPAR',{"Informe o código John Deere da","peça falha."}})
AADD( aHelps,{'VMB_SERCOM',{"Informe o número de série da peça","falha."}})
AADD( aHelps,{'VMB_PLAMAN',{"Informe o Plano de Manutenção."}})
AADD( aHelps,{'VMB_INTSRV',{"Informe o intervalo de serviço."}})
AADD( aHelps,{'VMB_INTSRD',{"Descrição do intervalo do serviço"}})
AADD( aHelps,{'VMB_USOPEC',{"Informe o uso da peça."}})
AADD( aHelps,{'VMB_UNUSPC',{"Informe a unidade de medida do uso da","peça"}})
AADD( aHelps,{'VMB_TESRES',{"Informe o resultado de testes (códigos)."}})
AADD( aHelps,{'VMB_DTFALH',{"Informe a data da falha."}})
AADD( aHelps,{'VMB_FALHA' ,{"Informe o código da falha."}})
AADD( aHelps,{'VMB_FALHAD',{"Descrição do código da falha."}})
AADD( aHelps,{'VMB_FALCOM',{"Informe o comentário da falha."}})
AADD( aHelps,{'VMB_ALTMED',{"Informe a altura média do talão."}})
AADD( aHelps,{'VMB_UNIALT',{"Informe a unidade de medida do talão."}})
AADD( aHelps,{'VMB_FALARE',{"Informe a área da falha."}})
AADD( aHelps,{'VMB_MAQPAR',{"Informe o tempo de máquina parada."}})
AADD( aHelps,{'VMB_MAQPAD',{"Descrição do tempo de máquina parada."}})
AADD( aHelps,{'VMB_DTACCS',{"Informe o caso DTAC."}})
AADD( aHelps,{'VMB_DTACSL',{"Informe a solução DTAC."}})
AADD( aHelps,{'VMB_OSANTE',{"Informe a OS anterior."}})
AADD( aHelps,{'VMB_SRANTE',{"Informe a série da nota fiscal anterior."}})
AADD( aHelps,{'VMB_NFANTE',{"Informe o número da nota fiscal","anterior."}})
AADD( aHelps,{'VMB_DATMAN',{"Informe a Data de manutenção."}})
AADD( aHelps,{'VMB_TIPESP',{"Informe o tipo especial."}})
AADD( aHelps,{'VMB_TIPESD',{"Descrição do tipo especial."}})
AADD( aHelps,{'VMB_TOTALG',{"Total da solicitação de garantia."}})
AADD( aHelps,{'VMB_TOTALD',{"Total distribuído da solicitação de","garantia."}})
AADD( aHelps,{'VMB_CLIVAL',{"Informe o valor da contribuição","do Cliente."}})
AADD( aHelps,{'VMB_CLIPER',{"Informe o percentual da contribuição","do Cliente."}})
AADD( aHelps,{'VMB_CLIVAR',{"Valor da contribuição do Cliente","retornada pela John Deere."}})
AADD( aHelps,{'VMB_CONVAL',{"Informe o valor da contribuição","do Concessionário."}})
AADD( aHelps,{'VMB_CONPER',{"Informe o percentual da contribuição","do Concessionário."}})
AADD( aHelps,{'VMB_CONVAR',{"Valor da contribuição do Concessionário","retornada pela John Deere."}})
AADD( aHelps,{'VMB_JDVAL' ,{"Informe o valor da contribuição","da John Deere."}})
AADD( aHelps,{'VMB_JDPER' ,{"Informe o percentual da contribuição","da John Deere."}})
AADD( aHelps,{'VMB_JDVAR' ,{"Valor da contribuição da John Deere","retornada pela John Deere."}})
AADD( aHelps,{'VMB_QUEOBS',{"Informe a reclamação do operador."}})
AADD( aHelps,{'VMB_QUEMEM',{"Informe a reclamação do operador."}})
AADD( aHelps,{'VMB_CAUOBS',{"Informe a causa da falha."}})
AADD( aHelps,{'VMB_CAUMEM',{"Informe a causa da falha."}})
AADD( aHelps,{'VMB_COROBS',{"Informe a correção."}})
AADD( aHelps,{'VMB_CORMEM',{"Informe a correção."}})
AADD( aHelps,{'VMB_ESPOBS',{"Informe o regulamento de acordo."}})
AADD( aHelps,{'VMB_ESPMEM',{"Informe o regulamento de acordo."}})
AADD( aHelps,{'VMB_NOTRAV',{"Informe se houve deslocamento."}})
AADD( aHelps,{'VMB_CODDBS',{"Informe o Código DBS."}})
AADD( aHelps,{'VMB_DTWMEM',{"Data do último processamento de arquivo","de retorno."}})
AADD( aHelps,{'VMB_WARRME',{"Nome do arquivo de retorno processado."}})
AADD( aHelps,{'VMB_SRVSNF',{"Informe a série da nota fiscal do","serviço da garantia."}})
AADD( aHelps,{'VMB_SRVNNF',{"Informe o número da nota fiscal do","serviço da garantia."}})
AADD( aHelps,{'VMB_WAROBS',{"Observação retornada pela John Deere."}})
AADD( aHelps,{'VMB_WARMEM',{"Observação retornada pela John Deere."}})
AADD( aHelps,{'VMB_STOTPC',{"Valor do Sub-total de peças."}})
AADD( aHelps,{'VMB_ADITPC',{"Valor do Aditivo de peças."}})
AADD( aHelps,{'VMB_RETEPC',{"Valor da Retenção de peças."}})
AADD( aHelps,{'VMB_TOTAPC',{"Valor total de peças."}})
AADD( aHelps,{'VMB_STOTSV',{"Valor do sub-total de serviços."}})
AADD( aHelps,{'VMB_ADITSV',{"Valor do aditivo de serviços."}})
AADD( aHelps,{'VMB_RETESV',{"Valor da retenção de serviços."}})
AADD( aHelps,{'VMB_TOTASV',{"Valor total de serviços."}})
AADD( aHelps,{'VMB_DESLOC',{"Valor de deslocamento."}})
AADD( aHelps,{'VMB_OUTRAS',{"Valor de outros créditos."}})
AADD( aHelps,{'VMB_TOTALW',{"Valor total da solicitação de garantia."}})
AADD( aHelps,{'VMB_REMPEC',{"Informe se a peça foi solicitada para","análise."}})
AADD( aHelps,{'VMB_MREEMP',{"Valor de matriz de reembolso de peças."}})
AADD( aHelps,{'VMB_MREEMS',{"Valor de matriz de reembolso de serviços."}})

For nI := 1 to Len(aHelps)
	PutHelp("P"+AllTrim(aHelps[nI,1]),aHelps[nI,2],aHelps[nI,2],aHelps[nI,2],.T.)
Next nI


/////////////////////
// VMC - itens     //
/////////////////////
Aadd(aSX3,{'VMC','01','VMC_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,'S','N',,,,,,,,,,,'033',,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','02','VMC_CODGAR','C',8,,'Cod.Garantia','Cod.Garantia','Cod.Garantia','Cod.Garantia','Cod.Garantia','Cod.Garantia','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','03','VMC_SEQGAR','C',3,,'Seq Item Gar','Seq Item Gar','Seq Item Gar','Seq Item Garantia','Seq Item Garantia','Seq Item Garantia','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','04','VMC_TIPOPS','C',1,,'Tipo Reg.','Tipo Reg.','Tipo Reg.','Tipo do Registro','Tipo do Registro','Tipo do Registro','@!','Pertence("PSO")',X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N',,'R',,,'P=Peças;S=Serviços;O=Outros Créditos','P=Peças;S=Serviços;O=Outros Créditos','P=Peças;S=Serviços;O=Outros Créditos',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','05','VMC_TIPTEM','C',4,,'Tipo Tempo','Tipo Tempo','Tipo Tempo','Tipo de Tempo','Tipo de Tempo','Tipo de Tempo','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N',,'R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','06','VMC_LIBVOO','C',8,,'Num. Lib. TT','Num. Lib. TT','Num. Lib. TT','Numero da Liberacao do TT','Numero da Liberacao do TT','Numero da Liberacao do TT','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','07','VMC_GRUITE','C',4,,'Grupo Peça','Grupo Peça','Grupo Peça','Grupo da Peça','Grupo da Peça','Grupo da Peça','@!','OFNJD15VLG()',X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N',,'R',,,,,,,'M->VMC_TIPOPS=="P"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','08','VMC_CODITE','C',27,,'Código Peça','Código Peça','Código Peça','Código Peça','Código Peça','Código Peça','@!','OFNJD15VLG()',X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N',,'R',,,,,,,'M->VMC_TIPOPS=="P"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','09','VMC_DESCRI','C',30,,'Descrição','Descrição','Descrição','Descrição do Produto','Descrição do Produto','Descrição do Produto','@!',,X3_USADO_EMUSO,'IIf(!INCLUI .AND. VMC->VMC_TIPOPS=="P",Posicione("SB1",7,xFilial("SB1")+VMC->VMC_GRUITE+VMC->VMC_CODITE,"B1_DESC"),"")',,1,X3_RESER,,,'S','N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','10','VMC_PARTNO','C',18,,'Cod. Peça F.','Cod. Peça F.','Cod. Peça F.','Codigo de Fabrica da Peça','Codigo de Fabrica da Peça','Codigo de Fabrica da Peça','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','11','VMC_UM'   ,'C',2,,'Unidade','Unidade','Unidade','Unidade de Medida','Unidade de Medida','Unidade de Medida','@!','ExistCpo("SAH")',X3_USADO_EMUSO,,'SAH',1,X3_RESER,,,'S','N',,'R',,,,,,,'M->VMC_TIPOPS=="P"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','12','VMC_QTDPEC','N',15,3,'Qtde','Qtde','Qtde','Qtde','Qtde','Qtde','@E 99,999,999,999.999',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N',,'R',,,,,,,'M->VMC_TIPOPS=="P"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','13','VMC_QPCRET','N',15,3,'Qtde Ret.','Qtde Ret.','Qtde Ret.','Qtde (Retorno)','Qtde (Retorno)','Qtde (Retorno)','@E 99,999,999,999.999',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','14','VMC_VUPECE','N',15,4,'Vl. Unit.','Vl. Unit.','Vl. Unit.','Valor unitário','Valor unitário','Valor unitário','@E 9,999,999,999.9999',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N',,'R',,,,,,,'M->VMC_TIPOPS=="P"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','15','VMC_VUPECR','N',15,4,'Vl. Unit. Re','Vl. Unit. Re','Vl. Unit. Re','Valor unitário (Retorno)','Valor unitário (Retorno)','Valor unitário (Retorno)','@E 9,999,999,999.9999',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','16','VMC_VTPECE','N',15,2,'Vl. Total','Vl. Total','Vl. Total','Valor total','Valor total','Valor total','@E 999,999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N',,'R',,,,,,,'M->VMC_TIPOPS=="P"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','17','VMC_VTPECR','N',15,2,'Vl. Total Re','Vl. Total Re','Vl. Total Re','Valor total (Retorno)','Valor total (Retorno)','Valor total (Retorno)','@E 999,999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','18','VMC_ADITIV','N',15,2,'Vl. Aditivo','Vl. Aditivo','Vl. Aditivo','Valor de aditivo','Valor de aditivo','Valor de aditivo','@E 999,999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','19','VMC_SERINO','C',18,,'Serial No','Serial No','Serial No','Serial Number','Serial Number','Serial Number','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N',,'R',,,,,,,'M->VMC_TIPOPS=="P"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','20','VMC_MEDALT','C',4,,'Un. Med. Alt','Un. Med. Alt','Un. Med. Alt','Un. de Medida Alternativa','Un. de Medida Alternativa','Un. de Medida Alternativa','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N',,'R',,,,,,,'M->VMC_TIPOPS=="P"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','21','VMC_EXCODE','C',1,,'Cod. Troca','Cod. Troca','Cod. Troca','Código de Troca','Código de Troca','Código de Troca','@!','Vazio() .or. ExistCPO("VX5","029"+M->VMB_EXCODE) ',X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','22','VMC_EXCODD','C',30,,'Descr. Troca','Descr. Troca','Descr. Troca','Descrição Cod. Troca','Descrição Cod. Troca','Descrição Cod. Troca','@!',,X3_USADO_EMUSO,'Iif(!INCLUI,Posicione("VX5",1,xFilial("VX5")+"028"+VMC->VMC_EXCODE,"VX5_DESCRI"),"")',,1,X3_RESER,,,'S','N',,'V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','23','VMC_GRUSER','C',2,,'Grupo Serv.','Grupo Serv.','Grupo Serv.','Grupo do Serviço','Grupo do Serviço','Grupo do Serviço','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N',,'R',,,,,,,'M->VMC_TIPOPS $ "S/O"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','24','VMC_CODSER','C',15,,'Cod. Serviço','Cod. Serviço','Cod. Serviço','Código do Serviço','Código do Serviço','Código do Serviço','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N',,'R',,,,,,,'M->VMC_TIPOPS $ "S/O"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','25','VMC_TIPTRA','C',18,,'Tp Trabalho','Tp Trabalho','Tp Trabalho','Tp Trabalho','Tp Trabalho','Tp Trabalho','@!','OFNJD15VLG()',X3_USADO_EMUSO,,'VX5',1,X3_RESER,,,'S','N',,'R',,,,,,,'M->VMC_TIPOPS=="S"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','26','VMC_TIPTRD','C',30,,'Descrição','Descrição','Descrição','Descrição Tp Trabalho','Descrição Tp Trabalho','Descrição Tp Trabalho','@!',,X3_USADO_EMUSO,'IIf(!INCLUI,Posicione("VX5",1,xFilial("VX5")+"017"+VMC->VMC_TIPTRA,"VX5_DESCRI"),"")',,1,X3_RESER,,,'S','N',,'V',,,,,,,'M->VMC_TIPOPS=="S"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','27','VMC_LOCTRA','C',4,,'Local Trab','Local Trab','Local Trab','Local Trabalho','Local Trabalho','Local Trabalho','@!','Vazio() .or. FG_Seek("VX5","' + "'018'" + '+M->VMC_LOCTRA",1,.F.)',X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N',,'R',,,'#OFIOA560CB("018",4)',,,,'M->VMC_TIPOPS=="S"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','28','VMC_QTDTRA','N',15,3,'Horas Trab.','Horas Trab.','Horas Trab.','Horas Trabalhadas','Horas Trabalhadas','Horas Trabalhadas','@E 99,999,999,999.999',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N',,'R',,,,,,,'M->VMC_TIPOPS=="S"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','29','VMC_QSRRET','N',15,3,'Horas Ret.','Horas Ret.','Horas Ret.','Horas Trab. (Retorno)','Horas Trab. (Retorno)','Horas Trab. (Retorno)','@E 99,999,999,999.999',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','30','VMC_VALHRE','N',6,2,'Vl. Hora','Vl. Hora','Vl. Hora','Valor da Hora','Valor da Hora','Valor da Hora','@E 999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N',,'R',,,,,,,'M->VMC_TIPOPS=="S"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','31','VMC_VALHRR','N',6,2,'Vl. Hora Re.','Chave SPG','Chave SPG','Chave SPG','Chave SPG','Chave SPG','@E 999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','32','VMC_VTSERE','N',10,2,'Vl. Total','Vl. Total','Vl. Total','Valor total','Valor total','Valor total','@E 99,999,999,999.999',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N',,'R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','33','VMC_VTSERR','N',10,2,'Vl. Total Re','Vl. Total Re','Vl. Total Re','Valor total (Retorno)','Valor total (Retorno)','Valor total (Retorno)','@E 99,999,999,999.999',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N',,'R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','34','VMC_SPGKEY','C',40,,'Chave SPG','Chave SPG','Chave SPG','Chave SPG','Chave SPG','Chave SPG','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N',,'R',,,,,,,'M->VMC_TIPOPS=="S"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','35','VMC_TECHID','C',20,,'Tech ID','Tech ID','Tech ID','Tech ID','Tech ID','Tech ID','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N',,'R',,,,,,,'M->VMC_TIPOPS=="S"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','36','VMC_CODMAT','C',18,,'Cod Material','Cod Material','Cod Material','Cod Material','Cod Material','Cod Material','@!','OFNJD15VLG()',X3_USADO_EMUSO,,'VX5',1,X3_RESER,,,'S','N',,'R',,,,,,,'M->VMC_TIPOPS=="O"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','37','VMC_CODMAD','C',30,,'Descrição','Descrição','Descrição','Descrição Material','Descrição Material','Descrição Material','@!',,X3_USADO_EMUSO,'IIf(!INCLUI,Posicione("VX5",1,xFilial("VX5")+"022"+VMC->VMC_CODMAT,"VX5_DESCRI"),"")',,1,X3_RESER,,,'S','N',,'V',,,,,,,'M->VMC_TIPOPS=="O"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','38','VMC_CUSMAT','N',15,2,'Custo','Custo','Custo','Custo Material','Custo Material','Custo Material','@E 999,999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N',,'R',,,,,,,'M->VMC_TIPOPS=="O"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','39','VMC_CUSMAR','N',15,2,'Custo Ret.','Custo Ret.','Custo Ret.','Custo Material (Retorno)','Custo Material (Retorno)','Custo Material (Retorno)','@E 999,999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','40','VMC_COMENT','C',254,,'Comentário','Comentário','Comentário','Comentário','Comentário','Comentário','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N',,'R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VMC','41','VMC_ORIGEM','C',1,0,'Origem Reg.','Origem Reg.','Origem Reg.','Origem do Registro','Origem do Registro','Origem do Registro','@!','Vazio() .or. Pertence("123")',X3_USADO_EMUSO,'"2"',,1,X3_RESER,,,'S','N','V','R',,,'1=Fabrica;2=Manual;3=Proc. Retorno','1=Fabrica;2=Manual;3=Proc. Retorno','1=Fabrica;2=Manual;3=Proc. Retorno',,,,,,'S',,,'N','N','N',})

// Ajusta help de campo 
aHelps := {}
Aadd( aHelps , {'VMC_FILIAL',{"Informe a Filial."}})
Aadd( aHelps , {'VMC_CODGAR',{"Informe o código da garantia."}})
Aadd( aHelps , {'VMC_SEQGAR',{"Informe a sequencia do item da Garantia."}})
Aadd( aHelps , {'VMC_TIPOPS',{"Informe o tipo do registro:","P=Peças","S=Serviços","O=Outros créditos"}})
Aadd( aHelps , {'VMC_TIPTEM',{"Informe o tipo de tempo utilizado na","requisição do registro."}})
Aadd( aHelps , {'VMC_LIBVOO',{"Informe o número da liberação gerada","para o tipo de tempo."}})
Aadd( aHelps , {'VMC_GRUITE',{"Informe o grupo do item."}})
Aadd( aHelps , {'VMC_CODITE',{"Informe o código do item."}})
Aadd( aHelps , {'VMC_DESCRI',{"Descrição da peça."}})
Aadd( aHelps , {'VMC_PARTNO',{"Informe o código John Deere da peça."}})
Aadd( aHelps , {'VMC_UM'    ,{"Informe a unidade de medida."}})
Aadd( aHelps , {'VMC_QTDPEC',{"Informe a quantidade da peça."}})
Aadd( aHelps , {'VMC_QPCRET',{"Quantidade da peça autorizada pela","John Deere."}})
Aadd( aHelps , {'VMC_VUPECE',{"Informe o valor unitário da peça."}})
Aadd( aHelps , {'VMC_VUPECR',{"Valor unitário da peça retornada pela","John Deere."}})
Aadd( aHelps , {'VMC_VTPECE',{"Informe o valor total da peça."}})
Aadd( aHelps , {'VMC_VTPECR',{"Valor total da peça retornada pela ","John Deere."}})
Aadd( aHelps , {'VMC_ADITIV',{"Valor total do aditivo da peça."}})
Aadd( aHelps , {'VMC_SERINO',{"Informe o número de série da peça."}})
Aadd( aHelps , {'VMC_MEDALT',{"Informe a unidade de medida alterantiva."}})
Aadd( aHelps , {'VMC_EXCODE',{"Código de troca de peça para análise."}})
Aadd( aHelps , {'VMC_EXCODD',{"Descrição do código de troca de peça","para análise."}})
Aadd( aHelps , {'VMC_GRUSER',{"Informe o grupo de serviço."}})
Aadd( aHelps , {'VMC_CODSER',{"Informe o código de serviço."}})
Aadd( aHelps , {'VMC_TIPTRA',{"Informe o tipo de trabalho."}})
Aadd( aHelps , {'VMC_TIPTRD',{"Descrição do tipo de trabalho."}})
Aadd( aHelps , {'VMC_LOCTRA',{"Informe o local de trabalho."}})
Aadd( aHelps , {'VMC_QTDTRA',{"Informe a quantidade trabalhada."}})
Aadd( aHelps , {'VMC_QSRRET',{"Quantidade de trabalho retornada pela","John Deere."}})
Aadd( aHelps , {'VMC_VALHRE',{"Informe o valor da hora."}})
Aadd( aHelps , {'VMC_VALHRR',{"Valor da hora de trabalho retornada","pela John Deere."}})
Aadd( aHelps , {'VMC_VTSERE',{"Informe o valor total do serviço."}})
Aadd( aHelps , {'VMC_VTSERR',{"Valor total do serviço retornado pela","John Deere."}})
Aadd( aHelps , {'VMC_SPGKEY',{"Informe o SPG."}})
Aadd( aHelps , {'VMC_TECHID',{"Informe o RACF ID do técnico."}})
Aadd( aHelps , {'VMC_CODMAT',{"Informe o código do material."}})
Aadd( aHelps , {'VMC_CODMAD',{"Descrição do código do material."}})
Aadd( aHelps , {'VMC_CUSMAT',{"Informe o valor de outros créditos"}})
Aadd( aHelps , {'VMC_CUSMAR',{"Valor do registro de outros créditos","retornado pela John Deere."}})
Aadd( aHelps , {'VMC_COMENT',{"Informe observação do registro."}})
Aadd( aHelps , {'VMC_ORIGEM',{"Informe a origem do registro."}})
For nI := 1 to Len(aHelps)
	PutHelp("P"+AllTrim(aHelps[nI,1]),aHelps[nI,2],aHelps[nI,2],aHelps[nI,2],.T.)
Next nI


//Atualização de Clientes JD (OFINJD20)
Aadd(aSX3,{'SA1','ZZ','A1_CDJDCLI','C',10,0,'Cod. Cli JD ','Cod. Cli JD ','Cod. Cli JD ','Codigo Cliente J. Deere','Codigo Cliente J. Deere','Codigo Cliente J. Deere','@!',,X3_USADO_EMUSO,,,,X3_RESER,,,,'N','V','R',,,,,,,,,,'1','S',,,'N','N','N',})
Aadd(aSX3,{'SA1','ZZ','A1_CDJDEND','C',10,0,'Cod. End JD ','Cod. End JD ','Cod. End JD ','Codigo Endereço J. Deere','Codigo Endereço J. Deere','Codigo Endereço J. Deere','@!',,X3_USADO_EMUSO,,,,X3_RESER,,,,'N','V','R',,,,,,,,,,'1','S',,,'N','N','N',})
Aadd(aSX3,{'SA1','ZZ','A1_CDJDTIP','C',1,0,'Tipo Cli JD','Tipo Cli JD','Tipo Cli JD','Tipo Cliente J. Deere','Tipo Cliente J. Deere','Tipo Cliente J. Deere','@!','Pertence("123")',X3_USADO_EMUSO,,,,X3_RESER,,,,'N','V','R',,,'1=Produtor Agricola;2=Governamental;3=Grupo Especial','1=Produtor Agricola;2=Governamental;3=Grupo Especial','1=Produtor Agricola;2=Governamental;3=Grupo Especial',,,,,'1','S',,,'N','N','N',})

aHelpPor :=	{"Código do Cliente na John Deere."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PA1_CDJDCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Código do Endereço Cliente na John","Deere."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PA1_CDJDEND",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Tipo do Cliente na John Deere."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PA1_CDJDTIP",aHelpPor,aHelpEng,aHelpSpa,.T.)
//

If Len(aSX3) == 0
	Return cTexto
Endif
cCpoErr := ""

nAtuParci := 0
oMtParci:nTotal := Len(aSX3)

DbSelectArea("SX3")
DbSetOrder(2)
For ni:= 1 To Len(aSX3)
	
	oAtuParc1:cCaption := "Atualizando a estrutura do arquivo: " + aSX3[ni,1]
	oMtParci:Set(++nAtuParci)
	SysRefresh()

	If !Empty(aSX3[ni,1])

		DbSeek(aSX3[ni,3])

		If !Found()
			If Empty(aSX3[ni,1]) .or. Empty(aSX3[ni,2]) .or. Empty(aSX3[ni,3]) .or. Empty(aSX3[ni,4]) .or. Empty(aSX3[ni,5]) .or. Empty(aSX3[ni,7])
			   cCpoErr += aSx3[ni,3]+" / "
			   Loop
			Endif
		Endif

		lSX3	:= .T.
		If !(aSX3[ni,1]$cAlias)
			cAlias += aSX3[ni,1]+"/"
			aAdd(aArqUpd,aSX3[ni,1])
		EndIf

		RecLock("SX3",!Found())
		For nJ := 1 To Len(aSX3[ni])
			If ( FieldPos(aEstrut[nJ]) > 0 .And. aSX3[ni,nJ] # NIL )
				FieldPut(FieldPos(aEstrut[nJ]),aSX3[ni,nJ])
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()

	EndIf
Next ni

If !Empty(cCpoErr)
	ConOut("Problema na atualização dos seguintes campos: " + cCpoErr)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica entre os campos que nao sao novos, quais tiveram alteracao de tamanho         ³
//³O parametro passado em aAlterTb é o nome da tabela que contem o campo que foi alterado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
FS_ALTORDX3(cAlias)

If lSX3
	cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+PULALINHA
	If !Empty(cCpoErr)
		cTexto += PULALINHA + "Problema na atualização dos seguintes campos: " + cCpoErr + PULALINHA
	EndIf
EndIf

Return cTexto

/* ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FS_ALTORDX3³ Autor ³ Andre Luis Almeida   ³ Data ³25/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Altera a Ordem de todos os campos no SX3 referente a tabela³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FS_ALTORDX3(_cTab)
Local cAliasTab := ""
Local nT := (len(_cTab)/4)
Local ny := 0
Local nx := 0
Local cABC := "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
Local aOrd := {}
Local aCpo := {}
For nx := 1 to 99 // 01 a 99
	aadd(aOrd,strzero(nx,2))
Next
For nx := 1 to len(cABC) // A0 a Z9
	For ny := 0 to 9
		aadd(aOrd,substr(cABC,nx,1)+strzero(ny,1))
	Next
	For ny := 1 to len(cABC)
		aadd(aOrd,substr(cABC,nx,1)+substr(cABC,ny,1))
	Next
Next
For nx := 1 to nT
	cAliasTab := substr(_cTab,(nx*4)-3,3)
	aCpo := {}
	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek( cAliasTab )
	While !Eof() .and. SX3->X3_ARQUIVO == cAliasTab
		aadd(aCpo,SX3->X3_CAMPO)
		dbSkip()
	EndDo
	nOrd := 0
	For ny := 1 to len(aCpo)
		DbSelectArea("SX3")
		DbSetOrder(2)
		If DbSeek( aCpo[ny] )
			nOrd++
			RecLock("SX3",.f.)
				SX3->X3_ORDEM := aOrd[nOrd]
			MsUnLock()
		EndIf
	Next
Next
DbSelectArea("SX3")
DbSetOrder(1)
Return




/* ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDATUSX6  |Autor ³ Leonardo Quintania   ³ Data ³25/10/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao de processamento da gravacao do SX6 - Parametros	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function UpdAtuSX6()
Local aSX6   := {}
Local aEstrut:= {}
Local nI      := 0
Local nJ      := 0
Local cTexto := ''

aEstrut:= { "X6_FIL"    ,"X6_VAR"    ,"X6_TIPO" ,"X6_DESCRIC","X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1"  ,;
            "X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA",;
			"X6_CONTENG","X6_PROPRI" ,"X6_PYME" ,"X6_VALID", "X6_INIT", "X6_DEFPOR", "X6_DEFSPA", "X6_DEFENG" }

Aadd(aSX6,{Space(FWSizeFilial()),'MV_MIL0022','C','Endereço do portal de atualização do','Endereço do portal de atualização do','Endereço do portal de atualização do','cadastro de clientes na John Deere','cadastro de clientes na John Deere','cadastro de clientes na John Deere','(WebService)','(WebService)','(WebService)',,,,'S','S',,,,,})

If Len(aSX6) == 0
	Return ""
Endif

nAtuParci := 0
oMtParci:nTotal := Len(aSX6)

dbSelectArea("SX6")
dbSetOrder(1)
For nI:= 1 To Len(aSX6)

	oAtuParc1:cCaption := "Criando parametro: " + aSX6[nI,2]
	oMtParci:Set(++nAtuParci)
	SysRefresh()

	If !Empty(aSX6[nI][2])
		dbSeek(aSX6[nI,1]+aSX6[nI,2])
		
		cTexto += aSX6[nI,2] + PULALINHA
		RecLock("SX6",!Found())
		For nJ:=1 To Len(aSX6[nI])
//			If !Empty(FieldName(FieldPos(aEstrut[nJ])))
			If ( FieldPos(aEstrut[nJ]) > 0 .And. aSX6[ni,nJ] # NIL )
				FieldPut(FieldPos(aEstrut[nJ]),aSX6[nI,nJ])
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
		

	EndIf
Next nI

If !Empty(cTexto)
	cTexto := 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+PULALINHA+cTexto+PULALINHA
EndIf

Return cTexto
