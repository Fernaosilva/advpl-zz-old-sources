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
#define STR0026 ">> Ajuste iniciado em "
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
±±³ Funcao   ³ UPDVEIFJ ³ Autor ³ Andre Luis Almeida    ³ Data ³ 09/09/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ CI / FNC ³ 002783 - ITEM 35 DA MIT - CRIAR ROTINAS PARA SOLICITACAO E ³±±
±±³          ³ LIBERACAO DE VENDA DE CONSORCIOS, QUANDO HOUVER PROBLEMA   ³±± 
±±³          ³ COM O CREDITO DO CLIENTE                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ SX2/SX3/SIX ( VQ7 / VQ8 / VQ9 / VQA / VQB )                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ VERSAO   ³ 11                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UPDVEIFJ()

Local lGravouLog := .F.
Local oOk        := LoadBitmap( GetResources(), "LBTIK" )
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
cApresenta := "A rotina de atualização irá compatibilizar as tabelas de gestão de concessionárias." + PULALINHA

cTerAceite := "Antes de iniciar a atualização, você deve ler e aceitar os termos e as condições a seguir. Após aceitá-los, você pode prosseguir com a atualização."
cTerAceite += PULALINHA + PULALINHA
cTerAceite += "AVISO:"
cTerAceite += PULALINHA + PULALINHA
cTerAceite += "Este compatibilizador irá processar atualizações nos dicionários de dados da(s) empresa(s) selecionada(s) criando assim tabelas, indices, campos e parametros."
cTerAceite += PULALINHA + PULALINHA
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
	IIf(oBtnCancelar:cCaption == STR0004 ,oDlgUpd:End(),GravaLog(.T.,cLogUpdate,@lGravouLog)) OF oDlgUpd PIXEL
// Botao Avancar
@ 155,210 BUTTON oBtnAvanca   PROMPT STR0005 SIZE 60,14 ACTION ; // "&Avançar >>"
	IIf(oBtnAvanca:cCaption == STR0006 ,(GravaLog(.F.,cLogUpdate,lGravouLog),oDlgUpd:End()),SelePanel(@nTela)) OF oDlgUpd PIXEL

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
		cFile := cNomPrg +"_"+ Right(CriaTrab(,.F.),5)+'.LOG'
		Do While File(cFile)
			cFile := cNomPrg +"_"+ Right(CriaTrab(,.F.),5)+'.LOG'
		EndDo
		nOcorr := 1
	ElseIf !(Upper(Right(cFile,4))=='.LOG')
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

Aadd(aSX2,{'VQ7','','VQ7990','Cadastro Consórcios','Cadastro Consórcios','Cadastro Consórcios','','E','E','E',0,'','VQ7_FILIAL+VQ7_CODIGO','S',11,''})
Aadd(aSX2,{'VQ8','','VQ8990','Cadastro Seguros','Cadastro Seguros','Cadastro Seguros','','E','E','E',0,'','VQ8_FILIAL+VQ8_CODIGO','S',11,''})
Aadd(aSX2,{'VQ9','','VQ9990','NF Comissão','NF Comissão','NF Comissão','','E','E','E',0,'','VQ9_FILIAL+VQ9_TIPO+VQ9_CODIGO+VQ9_NUMPAR','S',11,''})
Aadd(aSX2,{'VQA','','VQA990','Metas de Consórcio','Metas de Consórcio','Metas de Consórcio','','E','E','E',0,'','VQA_FILIAL+VQA_CODIGO','S',11,''})
Aadd(aSX2,{'VQB','','VQB990','Liberações p/gerar NF Comissão','Liberações p/gerar NF Comissão','Liberações p/gerar NF Comissão','','E','E','E',0,'','VQB_FILIAL+VQB_CODIGO','S',11,''})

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

Aadd(aSIX,{'VQ7','1','VQ7_FILIAL+VQ7_CODVEN+VQ7_REGIAO+VQ7_TIPVEI','Codigo Vendedor+Regiao+Tipo de Equipamento','Codigo Vendedor+Regiao+Tipo de Equipamento','Codigo Vendedor+Regiao+Tipo de Equipamento','S','','','S'})
Aadd(aSIX,{'VQ7','2','VQ7_FILIAL+VQ7_CODIGO','Codigo','Codigo','Codigo','S','','','N'})
Aadd(aSIX,{'VQ7','3','VQ7_FILIAL+VQ7_CODGRU+VQ7_CODQUO','Grupo + Quota','Grupo + Quota','Grupo + Quota','S','','','S'})
Aadd(aSIX,{'VQ7','4','VQ7_FILIAL+VQ7_CODCLI+VQ7_LOJCLI','Cliente + Loja','Cliente + Loja','Cliente + Loja','S','','','S'})
Aadd(aSIX,{'VQ8','1','VQ8_FILIAL+VQ8_CODIGO','Codigo','Codigo','Codigo','S','','','N'})
Aadd(aSIX,{'VQ8','2','VQ8_FILIAL+VQ8_NUMPRO','Proposta','Proposta','Proposta','S','','','S'})
Aadd(aSIX,{'VQ8','3','VQ8_FILIAL+VQ8_APOLIC','Apolice','Apolice','Apolice','S','','','S'})
Aadd(aSIX,{'VQ8','4','VQ8_FILIAL+VQ8_CODCLI+VQ8_LOJCLI','Cliente + Loja','Cliente + Loja','Cliente + Loja','S','','','S'})
Aadd(aSIX,{'VQ9','1','VQ9_FILIAL+VQ9_TIPO+VQ9_CODIGO+VQ9_NUMPAR','Tipo + Codigo + Parcela','Tipo + Codigo + Parcela','Tipo + Codigo + Parcela','S','','','N'})
Aadd(aSIX,{'VQ9','2','VQ9_FILIAL+VQ9_NUMNFI+VQ9_SERNFI','NF + Serie','NF + Serie','NF + Serie','S','','','N'})
Aadd(aSIX,{'VQA','1','VQA_FILIAL+VQA_CODVEN+VQA_REGIAO+VQA_TIPVEI','Codigo Vendedor+Regiao+Tipo de Equipamento','Codigo Vendedor+Regiao+Tipo de Equipamento','Codigo Vendedor+Regiao+Tipo de Equipamento','S','','','S'})
Aadd(aSIX,{'VQB','1','VQB_FILIAL+VQB_CODIGO','Código','Código','Código','S','','','S'})
Aadd(aSIX,{'VQB','2','VQB_FILIAL+VQB_CODCLI+VQB_LOJCLI+VQB_NUMPAR','Código Cliente + Loja Cliente + Parcela','Código Cliente + Loja Cliente + Parcela','Código Cliente + Loja Cliente + Parcela','S','','','S'})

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
			If SIX->PROPRI=="U"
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

Aadd(aSX3,{'VQ7','01','VQ7_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,'','N',,,,,,,,,,,'033',,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe a Filial."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ7_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7',"02",'VQ7_CODIGO','C',6,0,'Cd.Consórcio','Cd.Consórcio','Cd.Consórcio','Código Consórcio','Código Consórcio','Código Consórcio','@!', ,X3_USADO_EMUSO,'If(Inclui,GetSXENum("VQ7","VQ7_CODIGO"),VQ7->VQ7_CODIGO)',,1,X3_RESER,,,'','S','V','R',,,,,,,,' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o código do Consórcio."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ7_CODIGO",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7',"03",'VQ7_CODGRU','C',6,0,'Grupo','Grupo','Grupo','Grupo Consórcio','Grupo Consórcio','Grupo Consórcio','@!','',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','A','R',,,,,,,'M->VQ7_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o grupo do consórcio."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ7_CODGRU",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7',"04",'VQ7_CODQUO','C',10,0,'Quota','Quota','Quota','Quota Consórcio','Quota Consórcio','Quota Consórcio','@!','',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','A','R',,,,,,,'M->VQ7_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a quota do consórcio."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ7_CODQUO",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7',"05",'VQ7_DATVDA','D',8,0,'Dt.Venda','Dt.Venda','Dt.Venda','Data de Venda','Data de Venda','Data de Venda','','',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','A','R',,,,,,,'M->VQ7_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a data de venda","do consórcio."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ7_DATVDA",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7',"06",'VQ7_REGIAO','C',3,0,'Região','Região','Região','Região','Região','Região','@!','',X3_USADO_EMUSO,,"VCB",1,X3_RESER,,,'','S','A','R',,,,,,,'M->VQ7_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a região."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ7_REGIAO",aHelpPor,aHelpEng,aHelpSpa,.T.) 
Aadd(aSX3,{'VQ7','07','VQ7_TIPVEI','C',2,0,'Tipo Veiculo','Tipo Veiculo','Tipo Veiculo','Tipo Veiculo','Tipo Veiculo','Tipo Veiculo','@!','',X3_USADO_EMUSO,'','VV8',1,X3_RESER,'','','','N','','','','','','','','','M->VQ7_GEROUP=="0"','','','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe o Tipo de Veiculo."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ7_TIPVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7',"08",'VQ7_CODVEN','C',6,0,'Cód.Vendedor','Cód.Vendedor','Cód.Vendedor','Código Vendedor','Código Vendedor','Código Vendedor','@!','vazio() .or. FG_Seek("SA3","M->VQ7_CODVEN",1,.f.)',X3_USADO_EMUSO,,'SA3',1,X3_RESER,,,'','S','A','R',,,,,,,'M->VQ7_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o código do vendedor","do consórcio."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ7_CODVEN",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7',"09",'VQ7_VLRVEN','N',12,2,'Vlr.Venda','Vlr.Venda','Vlr.Venda','Vlr.Venda Consórcio','Vlr.Venda Consórcio','Vlr.Venda Consórcio','@E 999,999,999.99','Positivo()',X3_USADO_EMUSO,,,1,X3_RESER,,,'','S','A','R',,'VCA650VLD()',,,,,'M->VQ7_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o valor da venda do","consórcio."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ7_VLRVEN",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7',"10",'VQ7_CODCLI','C',6,0,'Cód.Cliente','Cód.Cliente','Cód.Cliente','Código Cliente','Código Cliente','Código Cliente','@!','vazio() .or. FG_Seek("SA1","M->VQ7_CODCLI+Alltrim(M->VQ7_LOJCLI)",1,.f.,"VQ7_NOMCLI","A1_NOME")',X3_USADO_EMUSO,,'SA1',1,X3_RESER,,,'','S','A','R',,,,,,,'M->VQ7_GEROUP=="0"',' ','001',,,,'N','N','N',,})
	aHelpPor :=	{"Informe o código do Cliente."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ7_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7',"11",'VQ7_LOJCLI','C',2,0,'Loja Cliente','Loja Cliente','Loja Cliente','Loja Cliente','Loja Cliente','Loja Cliente','@!','vazio() .or. FG_Seek("SA1","M->VQ7_CODCLI+M->VQ7_LOJCLI",1,.f.,"VQ7_NOMCLI","A1_NOME")',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','A','R',,,,,,,'M->VQ7_GEROUP=="0"',' ','002',,,,'N','N','N',,})
	aHelpPor :=	{"Informe a loja do Cliente."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ7_LOJCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7',"12",'VQ7_NOMCLI','C',30,0,'Nome Cliente','Nome Cliente','Nome Cliente','Nome Cliente','Nome Cliente','Nome Cliente','@!',,X3_USADO_EMUSO,'if(!Inclui,Posicione("SA1",1,xFilial("SA1")+VQ7->VQ7_CODCLI+VQ7->VQ7_LOJCLI,"A1_NOME"),"")',,1,X3_RESER,,,'','S','V','V',,,,,,,,'Posicione("SA1",1,xFilial("SA1")+VQ7->VQ7_CODCLI+VQ7->VQ7_LOJCLI,"A1_NOME")',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o nome do Cliente."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ7_NOMCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7',"13",'VQ7_CODADM','C',2,0,'Administrad','Administrad','Administrad','Administradora Consórcio','Administradora Consórcio','Administradora Consórcio','@!','vazio() .or. FG_Seek("VV4","M->VQ7_CODADM",1,.f.)',X3_USADO_EMUSO,,'VV4',1,X3_RESER,,,'','S','A','R',,,,,,,'M->VQ7_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a administradora do consórcio."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ7_CODADM",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7',"14",'VQ7_CODMAR','C',3,0,'Marca','Marca','Marca','Marca','Marca','Marca','@!','vazio() .or. FG_Seek("VE1","M->VQ7_CODMAR",1,.f.)',X3_USADO_EMUSO,"",'VE1',1,X3_RESER,,,'','S','A','R',,'VCA650VLD()',,,,,'M->VQ7_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a Marca."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ7_CODMAR",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7',"15",'VQ7_MODVEI','C',30,0,'Modelo','Modelo','Modelo','Modelo','Modelo','Modelo','@!','vazio() .or. FG_Seek("VV2","M->VQ7_CODMAR+M->VQ7_MODVEI",1,.f.)',X3_USADO_EMUSO,,'VX3',1,X3_RESER,,,'','S','A','R',,,,,,,'M->VQ7_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o Modelo."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ7_MODVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7',"16",'VQ7_QTDPAR','N',3,0,'Qtd.Parc.Con','Qtd.Parc.Con','Qtd.Parc.Con','Qtd.Parcela Consórcio','Qtd.Parcela Consórcio','Qtd.Parcela Consórcio','@E 999','',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','A','R',,'VCA650VLD()',,,,,'M->VQ7_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a quantidade de parcelas","do Consórcio."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ7_QTDPAR",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7',"17",'VQ7_VALPAR','N',12,2,'Vlr.Parc.Con','Vlr.Parc.Con','Vlr.Parc.Con','Vlr.Parcela Consórcio','Vlr.Parcela Consórcio','Vlr.Parcela Consórcio','@E 999,999,999.99','Positivo()',X3_USADO_EMUSO,,,1,X3_RESER,,,'','S','V','R',,,,,,,,' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o valor da parcela","do Consórcio."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ7_VALPAR",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7',"18",'VQ7_PERCOM','N',7,4,'% Comissão','% Comissão','% Comissão','% Comissão Consórcio','% Comissão Consórcio','% Comissão Consórcio','@E 99.9999','Positivo()',X3_USADO_EMUSO,,,1,X3_RESER,,,'','S','A','R',,'VCA650VLD()',,,,,'M->VQ7_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o % de comissão do","consórcio."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ7_PERCOM",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7',"19",'VQ7_COMTOT','N',12,2,'Vlr.Comissão','Vlr.Comissão','Vlr.Comissão','Vlr.Comissão Consórcio','Vlr.Comissão Consórcio','Vlr.Comissão Consórcio','@E 999,999,999.99','Positivo()',X3_USADO_EMUSO,,,1,X3_RESER,,,'','S','A','R',,'VCA650VLD()',,,,,'M->VQ7_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o valor de comissão","do consórcio."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ7_COMTOT",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7',"20",'VQ7_QTDPCM','N',3,0,'Qtd.Parc.Com','Qtd.Parc.Com','Qtd.Parc.Com','Qtd.Parcela Comissão','Qtd.Parcela Comissão','Qtd.Parcela Comissão','@E 999','',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','A','R',,'VCA650VLD()',,,,,'M->VQ7_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a quantidade de parcelas","da Comissão."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ7_QTDPCM",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7',"21",'VQ7_VALPCM','N',12,2,'Vlr.Parc.Com','Vlr.Parc.Com','Vlr.Parc.Com','Vlr.Parcela Comissão','Vlr.Parcela Comissão','Vlr.Parcela Comissão','@E 999,999,999.99','Positivo()',X3_USADO_EMUSO,,,1,X3_RESER,,,'','S','V','R',,,,,,,,' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o valor da parcela","da Comissão."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ7_VALPCM",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7',"22",'VQ7_COMVEN','N',12,2,'Vlr.Com.Vend','Vlr.Com.Vend','Vlr.Com.Vend','Vlr.Comissão Vendedor','Vlr.Comissão Vendedor','Vlr.Comissão Vendedor','@E 999,999,999.99','Positivo()',X3_USADO_EMUSO,,,1,X3_RESER,,,'','S','A','R',,'',,,,,'M->VQ7_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o valor de comissão","do vendedor do consórcio."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ7_COMVEN",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7',"23",'VQ7_COMGER','N',12,2,'Vlr.Com.Ger.','Vlr.Com.Ger.','Vlr.Com.Ger.','Vlr.Comissão Gerente','Vlr.Comissão Gerente','Vlr.Comissão Gerente','@E 999,999,999.99','Positivo()',X3_USADO_EMUSO,,,1,X3_RESER,,,'','S','A','R',,'',,,,,'M->VQ7_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o valor de comissão","do gerente do consórcio."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ7_COMGER",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7',"24",'VQ7_SALDO','N',12,2,'Saldo','Saldo','Saldo','Saldo','Saldo','Saldo','@E 999,999,999.99','Positivo()',X3_USADO_EMUSO,,,1,X3_RESER,,,'','S','V','R',,,,,,,,' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o saldo."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ7_SALDO",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7',"25",'VQ7_OBSERV','M',47,0,'Observação','Observacion','Notes','Observação','Observacion','Notes','@!',,X3_USADO_EMUSO,'E_MSMM(VQ7->VQ7_OBSMEM,47)',,1,X3_RESER,,,'','S',,'V',,,,,,,' ',,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe a observação."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp('PVQ7_OBSERV',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7',"26",'VQ7_OBSMEM','C',6,0,'Memo-Observ','Memo-Observ','Memo-Note','Memo-Observacao','Memo-Observacion','Memo-Note','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,'',,,,,,,,,,' ',,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe a observação."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp('PVQ7_OBSMEM',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7',"27",'VQ7_GEROUP','C',1,0,'Gerou Parc','Gerou Parc','Gerou Parc','Gerou Parcela','Gerou Parcela','Gerou Parcela','@!','Pertence("01")',X3_USADO_EMUSO,'"0"',,1,X3_RESER,,,'',,'V','R',,,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,,,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe se gerou parcela."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp('PVQ7_GEROUP',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7','28','VQ7_STATUS','C',1,0,'Indicador','Indicador','Indicador','Indicador','Indicador','Indicador','@!','Pertence("012")',X3_USADO_EMUSO,'"0"',,1,X3_RESER,'','','','N','','','','','0=Quota cancelada;1=Quota ativa;2=Inadimplente','0=Quota cancelada;1=Quota ativa;2=Inadimplente','0=Quota cancelada;1=Quota ativa;2=Inadimplente','','','','','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe:","0=Quota cancelada","1=Quota ativa","2=Inadimplente"}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ7_STATUS",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7',"29",'VQ7_DATALT','D',8,0,'Dt.Alteração','Dt.Alteração','Dt.Alteração','Data de Alteração','Data de Alteração','Data de Alteração','','',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','A','R',,,,,,,,' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a data da ultima","alteração."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ7_DATALT",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7',"30",'VQ7_OBSERA','M',47,0,'Alterações','Alterações','Alterações','Alterações','Alterações','Alterações','@!',,X3_USADO_EMUSO,'E_MSMM(VQ7->VQ7_OBSMEA,47)',,1,X3_RESER,,,'','S','V','V',,,,,,,,,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe a alteração."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp('PVQ7_OBSERA',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ7',"31",'VQ7_OBSMEA','C',6,0,'Memo-Alterac','Memo-Alterac','Memo-Alterac','Memo-Alterações','Memo-Alterações','Memo-Alterações','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,'',,,,,,,,,,,,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe a alteração."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp('PVQ7_OBSMEA',aHelpPor,aHelpEng,aHelpSpa,.T.)
//
Aadd(aSX3,{'VQ8','01','VQ8_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,'','N',,,,,,,,,,,'033',,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe a Filial."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ8_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8',"02",'VQ8_CODIGO','C',6,0,'Cód.Seguro','Cód.Seguro','Cód.Seguro','Código Seguro','Código Seguro','Código Seguro','@!', ,X3_USADO_EMUSO,'If(Inclui,GetSXENum("VQ8","VQ8_CODIGO"),VQ8->VQ8_CODIGO)',,1,X3_RESER,,,'','S','V','R',,,,,,,,' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o código do Seguro."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ8_CODIGO",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8',"03",'VQ8_NUMPRO','C',20,0,'Nro.Proposta','Nro.Proposta','Nro.Proposta','Nro. da Proposta','Nro. da Proposta','Nro. da Proposta','@!','',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','A','R',,,,,,,'M->VQ8_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o número da proposta","da seguradora."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ8_NUMPRO",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8',"04",'VQ8_CODCLI','C',6,0,'Cód.Cliente','Cód.Cliente','Cód.Cliente','Código Cliente','Código Cliente','Código Cliente','@!','vazio() .or. FG_Seek("SA1","M->VQ8_CODCLI+Alltrim(M->VQ8_LOJCLI)",1,.f.,"VQ8_NOMCLI","A1_NOME")',X3_USADO_EMUSO,,'SA1',1,X3_RESER,,,'','S','A','R',,,,,,,'M->VQ8_GEROUP=="0"',' ','001',,,,'N','N','N',,})
	aHelpPor :=	{"Informe o código do Cliente."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ8_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8',"05",'VQ8_LOJCLI','C',2,0,'Loja Cliente','Loja Cliente','Loja Cliente','Loja Cliente','Loja Cliente','Loja Cliente','@!','vazio() .or. FG_Seek("SA1","M->VQ8_CODCLI+M->VQ8_LOJCLI",1,.f.,"VQ8_NOMCLI","A1_NOME")',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','A','R',,,,,,,'M->VQ8_GEROUP=="0"',' ','002',,,,'N','N','N',,})
	aHelpPor :=	{"Informe a loja do Cliente."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ8_LOJCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8',"06",'VQ8_NOMCLI','C',30,0,'Nome Cliente','Nome Cliente','Nome Cliente','Nome Cliente','Nome Cliente','Nome Cliente','@!',,X3_USADO_EMUSO,'if(!Inclui,Posicione("SA1",1,xFilial("SA1")+VQ8->VQ8_CODCLI+VQ8->VQ8_LOJCLI,"A1_NOME"),"")',,1,X3_RESER,,,'','S','V','V',,,,,,,,'Posicione("SA1",1,xFilial("SA1")+VQ8->VQ8_CODCLI+VQ8->VQ8_LOJCLI,"A1_NOME")',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o nome do Cliente."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ8_NOMCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8',"07",'VQ8_APOLIC','C',20,0,'Apólice','Apólice','Apólice','Nro. da Apólice','Nro. da Apólice','Nro. da Apólice','@!','',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','A','R',,,,,,,'M->VQ8_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o número da apólice","do seguro."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ8_APOLIC",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8',"08",'VQ8_DATVIG','D',8,0,'Dt.Vigência','Dt.Vigência','Dt.Vigência','Data de Vigência','Data de Vigência','Data de Vigência','','',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','A','R',,,,,,,'M->VQ8_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a data de vigência","do seguro."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ8_DATVIG",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8','09','VQ8_TIPSEG','C',1,0,'Tipo Seguro','Tipo Seguro','Tipo Seguro','Tipo Seguro','Tipo Seguro','Tipo Seguro','@!','Pertence("12")',X3_USADO_EMUSO,'"1"',,1,X3_RESER,'','','','N','','','','','1=Novo;2=Renovação','1=Novo;2=Renovação','1=Novo;2=Renovação','','M->VQ8_GEROUP=="0"','','','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe o Tipo de Seguro:","1=Novo","2=Renovação"}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ8_TIPSEG",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8',"10",'VQ8_CLABON','N',2,0,'Classe Bônus','Classe Bônus','Classe Bônus','Classe Bônus','Classe Bônus','Classe Bônus','@E 99','',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','A','R',,,,,,,'M->VQ8_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a classe de Bônus","do seguro."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ8_CLABON",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8',"11",'VQ8_CORRET','C',2,0,'Corretora','Corretora','Corretora','Corretora','Corretora','Corretora','@!','vazio() .or. FG_Seek("VCG","M->VQ8_CORRET",1,.f.)',X3_USADO_EMUSO,,'VCG',1,X3_RESER,,,'','S','A','R',,,,,,,'M->VQ8_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a corretora do seguro."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ8_CORRET",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8',"12",'VQ8_SEGURA','C',2,0,'Seguradora','Seguradora','Seguradora','Seguradora','Seguradora','Seguradora','@!','vazio() .or. FG_Seek("VC9","M->VQ8_SEGURA",1,.f.)',X3_USADO_EMUSO,,'VC9',1,X3_RESER,,,'','S','A','R',,,,,,,'M->VQ8_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a seguradora responsavel","pelo seguro."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ8_SEGURA",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8',"13",'VQ8_CODVEN','C',6,0,'Cód.Vendedor','Cód.Vendedor','Cód.Vendedor','Código Vendedor','Código Vendedor','Código Vendedor','@!','vazio() .or. FG_Seek("SA3","M->VQ8_CODVEN",1,.f.)',X3_USADO_EMUSO,,'SA3',1,X3_RESER,,,'','S','A','R',,,,,,,'M->VQ8_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o código do vendedor","da apólice."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ8_CODVEN",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8','14','VQ8_ESTADO','C',1,0,'Estado','Estado','Estado','Estado equipamento','Estado equipamento','Estado equipamento','@!','Pertence("01")',X3_USADO_EMUSO,'"0"',,1,X3_RESER,'','','','N','','','','','0=Novo;1=Usado','0=Novo;1=Usado','0=Novo;1=Usado','','M->VQ8_GEROUP=="0"','','','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe o estado do equipamento:","0=Novo","1=Usado"}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ8_ESTADO",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8',"15",'VQ8_CODMAR','C',3,0,'Marca','Marca','Marca','Marca','Marca','Marca','@!','vazio() .or. FG_Seek("VE1","M->VQ8_CODMAR",1,.f.)',X3_USADO_EMUSO,"",'VE1',1,X3_RESER,,,'','S','A','R',,'VCA660VLD()',,,,,'M->VQ8_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a Marca."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ8_CODMAR",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8',"16",'VQ8_MODVEI','C',30,0,'Modelo','Modelo','Modelo','Modelo','Modelo','Modelo','@!','vazio() .or. FG_Seek("VV2","M->VQ8_CODMAR+M->VQ8_MODVEI",1,.f.)',X3_USADO_EMUSO,,'VX3',1,X3_RESER,,,'','S','A','R',,,,,,,'M->VQ8_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o Modelo."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ8_MODVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8',"17",'VQ8_VALTOT','N',12,2,'Vlr.Total','Vlr.Total','Vlr.Total','Vlr.Total Seguro','Vlr.Total Seguro','Vlr.Total Seguro','@E 999,999,999.99','Positivo()',X3_USADO_EMUSO,,,1,X3_RESER,,,'','S','A','R',,'VCA660VLD()',,,,,'M->VQ8_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o Valor Total do Seguro."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ8_VALTOT",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8',"18",'VQ8_QTDPAR','N',3,0,'Qtd.Parc.Seg','Qtd.Parc.Seg','Qtd.Parc.Seg','Qtd.Parcela Seguro','Qtd.Parcela Seguro','Qtd.Parcela Seguro','@E 999','',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','A','R',,'VCA660VLD()',,,,,'M->VQ8_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a quantidade de parcelas","do Seguro."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ8_QTDPAR",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8',"19",'VQ8_VALPAR','N',12,2,'Vlr.Parc.Seg','Vlr.Parc.Seg','Vlr.Parc.Seg','Vlr.Parcela Seguro','Vlr.Parcela Seguro','Vlr.Parcela Seguro','@E 999,999,999.99','Positivo()',X3_USADO_EMUSO,,,1,X3_RESER,,,'','S','V','R',,,,,,,,' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o Valor da Parcela do Seguro."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ8_VALPAR",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8',"20",'VQ8_PERCOM','N',7,4,'% Comissão','% Comissão','% Comissão','% Comissão Consórcio','% Comissão Consórcio','% Comissão Consórcio','@E 99.9999','Positivo()',X3_USADO_EMUSO,,,1,X3_RESER,,,'','S','A','R',,'VCA660VLD()',,,,,'M->VQ8_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o % de comissão do","seguro."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ8_PERCOM",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8',"21",'VQ8_COMTOT','N',12,2,'Vlr.Comissão','Vlr.Comissão','Vlr.Comissão','Vlr.Comissão','Vlr.Comissão','Vlr.Comissão','@E 999,999,999.99','Positivo()',X3_USADO_EMUSO,,,1,X3_RESER,,,'','S','A','R',,'VCA660VLD()',,,,,'M->VQ8_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o Valor Total da Comissão."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ8_COMTOT",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8',"22",'VQ8_QTDPCM','N',3,0,'Qtd.Parc.Com','Qtd.Parc.Com','Qtd.Parc.Com','Qtd.Parcela Comissão','Qtd.Parcela Comissão','Qtd.Parcela Comissão','@E 999','',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','A','R',,'VCA660VLD()',,,,,'M->VQ8_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a quantidade de parcelas","da Comissão."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ8_QTDPCM",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8',"23",'VQ8_VALPCM','N',12,2,'Vlr.Parc.Com','Vlr.Parc.Com','Vlr.Parc.Com','Vlr.Parcela Comissão','Vlr.Parcela Comissão','Vlr.Parcela Comissão','@E 999,999,999.99','Positivo()',X3_USADO_EMUSO,,,1,X3_RESER,,,'','S','V','R',,,,,,,,' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o Valor da Parcela da Comissão."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ8_VALPCM",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8',"24",'VQ8_SALDO','N',12,2,'Saldo','Saldo','Saldo','Saldo','Saldo','Saldo','@E 999,999,999.99','Positivo()',X3_USADO_EMUSO,,,1,X3_RESER,,,'','S','V','R',,,,,,,,' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o saldo."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ8_SALDO",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8',"25",'VQ8_OBSERV','M',47,0,'Observação','Observacion','Notes','Observação','Observacion','Notes','@!',,X3_USADO_EMUSO,'E_MSMM(VQ8->VQ8_OBSMEM,47)',,1,X3_RESER,,,'','S',,'V',,,,,,,' ',,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe a observação."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp('PVQ8_OBSERV',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8',"26",'VQ8_OBSMEM','C',6,0,'Memo-Observ','Memo-Observ','Memo-Note','Memo-Observacao','Memo-Observacion','Memo-Note','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,'',,,,,,,,,,' ',,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe a observação."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp('PVQ8_OBSMEM',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8',"27",'VQ8_GEROUP','C',1,0,'Gerou Parc','Gerou Parc','Gerou Parc','Gerou Parcela','Gerou Parcela','Gerou Parcela','@!','Pertence("01")',X3_USADO_EMUSO,'"0"',,1,X3_RESER,,,'',,'V','R',,,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,,,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe se gerou parcela."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp('PVQ8_GEROUP',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8','28','VQ8_STATUS','C',1,0,'Indicador','Indicador','Indicador','Indicador','Indicador','Indicador','@!','Pertence("012")',X3_USADO_EMUSO,'"0"',,1,X3_RESER,'','','','N','','','','','0=Digitado;1=Fechado;2=Venda Perdida','0=Digitado;1=Fechado;2=Venda Perdida','0=Digitado;1=Fechado;2=Venda Perdida','','','','','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe:","0=Seguro digitado","1=Seguro fechado","2=Venda Perdida"}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ8_STATUS",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8',"29",'VQ8_DATALT','D',8,0,'Dt.Alteração','Dt.Alteração','Dt.Alteração','Data de Alteração','Data de Alteração','Data de Alteração','','',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','A','R',,,,,,,,' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a data da ultima","alteração."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ8_DATALT",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8',"30",'VQ8_OBSERA','M',47,0,'Alterações','Alterações','Alterações','Alterações','Alterações','Alterações','@!',,X3_USADO_EMUSO,'E_MSMM(VQ8->VQ8_OBSMEA,47)',,1,X3_RESER,,,'','S','V','V',,,,,,,,,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe a alteração."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp('PVQ8_OBSERA',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ8',"31",'VQ8_OBSMEA','C',6,0,'Memo-Alterac','Memo-Alterac','Memo-Alterac','Memo-Alterações','Memo-Alterações','Memo-Alterações','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,'',,,,,,,,,,,,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe a alteração."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp('PVQ8_OBSMEA',aHelpPor,aHelpEng,aHelpSpa,.T.)
//
Aadd(aSX3,{'VQ9','01','VQ9_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,'','N',,,,,,,,,,,'033',,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe a Filial."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ9_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ9','02','VQ9_TIPO','C',1,0,'Tipo','Tipo','Tipo','Tipo','Tipo','Tipo','@!','Pertence("23")',X3_USADO_EMUSO,'',,1,X3_RESER,'','','','S','V','R','','','2=Consórcio;3=Seguro','2=Consórcio;3=Seguro','2=Consórcio;3=Seguro','','','','','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe:","2=Consórcio","3=Seguro"}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ9_TIPO",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ9',"03",'VQ9_CODIGO','C',6,0,'Código','Código','Código','Código','Código','Código','@!', ,X3_USADO_EMUSO,'',,1,X3_RESER,,,'','S','V','R',,,,,,,,' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o código do Seguro","ou Consórcio."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ9_CODIGO",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ9',"04",'VQ9_NUMPAR','C',6,0,'Parcela','Parcela','Parcela','Parcela','Parcela','Parcela','@R 999/999','',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','V','R',,,,,,,,' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a Parcela."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ9_NUMPAR",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ9',"05",'VQ9_DATVEN','D',8,0,'Dt.Vencto','Dt.Vencto','Dt.Vencto','Data de Vencimento','Data de Vencimento','Data de Vencimento','','',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','V','R',,,,,,,,' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a data de vencimento."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ9_DATVEN",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ9',"06",'VQ9_VALCOM','N',12,2,'Vlr.Parcela','Vlr.Parcela','Vlr.Parcela','Vlr.Parcela','Vlr.Parcela','Vlr.Parcela','@E 999,999,999.99','Positivo()',X3_USADO_EMUSO,,,1,X3_RESER,,,'','S','V','R',,,,,,,,' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o valor da parcela."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ9_VALCOM",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ9',"07",'VQ9_NUMNFI','C',9,0,'Nro. NF','Nro. NF','Nro. NF','Número da NF','Número da NF','Número da NF','@!','',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','V','R',,,,,,,,'  ','018',,,,'N','N','N',,})
	aHelpPor :=	{"Informe o número da NF."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ9_NUMNFI",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ9',"08",'VQ9_SERNFI','C',3,0,'Serie NF','Serie NF','Serie NF','Serie da NF','Serie da NF','Serie da NF','@!!!','',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','V','R',,,,,,,,'  ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a serie interna."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ9_SERNFI",aHelpPor,aHelpEng,aHelpSpa,.T.)

//Campo nao existe nos fontes , verificar se é necessario sua criacao
//Aadd(aSX3,{'VQ9',"09",'VQ9_SDOC','C',3,0,'Serie NF','Serie NF','Serie NF','Serie da NF','Serie da NF','Serie da NF','@!','',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','V','R',,,,,,,,'  ',,,,,'N','N','N',,})
//	aHelpPor :=	{"Informe a serie da NF."}
//	aHelpSpa :=	aHelpEng := aHelpPor
//	PutHelp("PVQ9_SDOC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ9',"10",'VQ9_TITPAG','C',10,0,'Titulos Pago','Titulos Pago','Titulos Pago','Titulos ja Pagos','Titulos ja Pagos','Titulos ja Pagos','@!','',X3_USADO_EMUSO,'IIf(!Inclui,VCM700TPG(),"")','',1,X3_RESER,,,'','S','V','V',,,,,,,,'VCM700TPG()',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe se os Titulos ja estão","pagos."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ9_TITPAG",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ9','11','VQ9_COMLIB','C',1,0,'Comissão Lib','Comissão Lib','Comissão Lib','Comissão Liberada','Comissão Liberada','Comissão Liberada','@!','Pertence("01")',X3_USADO_EMUSO,'"0"',,1,X3_RESER,'','','','S','V','R','','','0=Não;1=Sim','0=Não;1=Sim','0=Não;1=Sim','','','','','','S','','','N','N','N',''})
	aHelpPor :=	{"Comissão liberada?","1=Sim","0=Não"}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ9_COMLIB",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ9',"12",'VQ9_DATLIB','D',8,0,'Dt.Liberação','Dt.Liberação','Dt.Liberação','Data de Liberação','Data de Liberação','Data de Liberação','','',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','V','R',,,,,,,,' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a data de liberação da","comissão."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ9_DATLIB",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ9',"13",'VQ9_DATPAG','D',8,0,'Dt.Pagamento','Dt.Pagamento','Dt.Pagamento','Data de Pagamento','Data de Pagamento','Data de Pagamento','','',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','V','R',,,,,,,,' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a data de pagamento da","comissão."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ9_DATPAG",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ9',"14",'VQ9_OBSERV','M',80,0,'Observação','Observação','Observação','Observação','Observação','Observação','@!',,X3_USADO_EMUSO,'E_MSMM(VQ9->VQ9_OBSMEM,80)',,1,X3_RESER,,,'','N','','V',,,,,,,,,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe aqui a observação de emissão de ","NF de consorcio e seguro."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp('PVQ9_OBSERV',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQ9',"15",'VQ9_OBSMEM','C',6,0,'Oco-MEMO','Oco-MEMO','Oco-MEMO','Memo','Memo','Memo','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,'',,,,,,,,,,,,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe a observação."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp('PVQ9_OBSMEM',aHelpPor,aHelpEng,aHelpSpa,.T.)


Aadd(aSX3,{'VQA','01','VQA_FILIAL','C',FWSizeFilial(),            ,'Filial'         ,'Sucursal'       ,'Branch'         ,'Filial'                      ,'Sucursal'                    ,'Branch'                      ,'@!'             ,           ,X3_USADO_NAOUSADO,            ,       ,1         ,X3_RESER   ,          ,            ,''           ,'N'        ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,'S',            ,           ,'N'        ,'N'         ,'N'        ,         })
	aHelpPor :=	{"Informe aqui a Filial."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQA_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQA',"02",'VQA_CODIGO','C',6,0,'Código','Código','Código','Código','Código','Código','@!', ,X3_USADO_EMUSO,'If(Inclui,GetSXENum("VQA","VQA_CODIGO"),VQA->VQA_CODIGO)',,1,X3_RESER,,,'','S','V','R',,,,,,,,' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o código."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQA_CODIGO",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQA','03','VQA_DATINI','D',8             ,            ,'Dt Inicial'     ,'Dt Inicial'     ,'Dt Inicial'     ,'Data Inicial para a Meta'    ,'Data Inicial para a Meta'    ,'Data Inicial para a Meta'    ,''               ,           ,X3_USADO_EMUSO   ,            ,       ,1         ,X3_RESER   ,          ,            ,''           ,'S'        ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,'S',            ,           ,'N'        ,'N'         ,'N'        ,         })
	aHelpPor :=	{"Informe a data inicial."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQA_DATINI",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQA','04','VQA_DATFIN','D',8             ,            ,'Dt Final','Dt Final','Dt Final','Data Final para a Meta','Data Final para a Meta','Data Final para a Meta',''               ,           ,X3_USADO_EMUSO   ,            ,       ,1         ,X3_RESER   ,          ,            ,''           ,'S'        ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,'S',            ,           ,'N'        ,'N'         ,'N'        ,         })
	aHelpPor :=	{"Informe a data final."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQA_DATFIN",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQA','05','VQA_CODVEN','C',6             ,            ,'Cod.Vendedor'   ,'Cod.Vendedor'   ,'Cod.Vendedor'   ,'Código do Vendedor'          ,'Código do Vendedor'          ,'Código do Vendedor'          ,'@!'             ,           ,X3_USADO_EMUSO   ,            ,"SA3"  ,1         ,X3_OBRIGATORIO,          ,            ,''           ,'S'        ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,'S',            ,           ,'N'        ,'N'         ,'N'        ,         })                                                                               
	aHelpPor :=	{"Informe o código do vendedor."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQA_CODVEN",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQA','06','VQA_REGIAO','C',3             ,            ,'Cod.Regiao'     ,'Cod.Regiao'     ,'Cod.Regiao'     ,'Código da Regiao'            ,'Código da Regiao'            ,'Código da Regiao'            ,'@!'             ,           ,X3_USADO_EMUSO   ,            ,"VCB"  ,1         ,X3_RESER   ,          ,            ,''           ,'S'        ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,'S',            ,           ,'N'        ,'N'         ,'N'        ,         })                                                                               
	aHelpPor :=	{"Informe o código da região."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQA_REGIAO",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQA','07','VQA_TIPVEI','C',2             ,            ,'Tipo Veiculo'   ,'Tipo Veiculo'   ,'Tipo Veiculo'   ,'Tipo do Veiculo'             ,'Tipo do Veiculo'             ,'Tipo do Veiculo'             ,'@!S2'           ,           ,X3_USADO_EMUSO   ,            ,"VV8"  ,1         ,X3_RESER   ,          ,            ,''           ,'S'        ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,'S',            ,           ,'N'        ,'N'         ,'N'        ,         })                                                                               
	aHelpPor :=	{"Informe o tipo do veículo."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQA_TIPVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQA','08','VQA_QTDVEN','N',6             ,            ,'Qtde Quotas'    ,'Qtde Quotas'    ,'Qtde Quotas'    ,'Quantidade de Quotas da Meta','Quantidade de Quotas da Meta','Quantidade de Quotas da Meta','@E 999999'             ,           ,X3_USADO_EMUSO   ,            ,       ,1         ,X3_RESER   ,          ,            ,''           ,'S'        ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,'S',            ,           ,'N'        ,'N'         ,'N'        ,         })                                                                               
	aHelpPor :=	{"Informe a quantidade de quotas da meta."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQA_QTDVEN",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQA','09','VQA_VLRVEN','N',12            ,2           ,'Vlr da Meta'    ,'Vlr da Meta'    ,'Vlr da Meta'    ,'Valor da Meta'               ,'Valor da Meta'               ,'Valor da Meta'               ,'@E 999,999,999.99',           ,X3_USADO_EMUSO   ,            ,       ,1         ,X3_RESER   ,          ,            ,''           ,'S'        ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,'S',            ,           ,'N'        ,'N'         ,'N'        ,         })
	aHelpPor :=	{"Informe o valor da meta."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQA_VLRVEN",aHelpPor,aHelpEng,aHelpSpa,.T.)
//
Aadd(aSX3,{'VQB','01','VQB_FILIAL','C',FWSizeFilial(),            ,'Filial'         ,'Sucursal','Branch'         ,'Filial'                      ,'Sucursal'                    ,'Branch'                      ,'@!'             ,           ,X3_USADO_NAOUSADO,            ,       ,1         ,X3_RESER   ,          ,            ,''           ,'N'        ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,'S',            ,           ,'N'        ,'N'         ,'N'        ,         })
	aHelpPor :=	{"Informe aqui a Filial."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQB_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQB',"02",'VQB_CODIGO','C',6,0,'Cd.Liberação','Cd.Liberação','Cd.Liberação','Código Liberação','Código Liberação','Código Liberação','@!', ,X3_USADO_EMUSO,'If(Inclui,GetSXENum("VQB","VQB_CODIGO"),VQB->VQB_CODIGO)',,1,X3_RESER,,,'','S','V','R',,,,,,,,' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o código da Liberação."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQB_CODIGO",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQB',"03",'VQB_CODCLI','C',6,0,'Cód.Cliente','Cód.Cliente','Cód.Cliente','Código Cliente','Código Cliente','Código Cliente','@!','vazio() .or. FG_Seek("SA1","M->VQB_CODCLI+Alltrim(M->VQB_LOJCLI)",1,.f.,"VQB_NOMCLI","A1_NOME")',X3_USADO_EMUSO,,'SA1',1,X3_RESER,,,'','S','A','R',,,,,,,'',' ','001',,,,'N','N','N',,})
	aHelpPor :=	{"Informe o código do Cliente."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQB_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)
 Aadd(aSX3,{'VQB',"04",'VQB_LOJCLI','C',2,0,'Loja Cliente','Loja Cliente','Loja Cliente','Loja Cliente','Loja Cliente','Loja Cliente','@!','vazio() .or. FG_Seek("SA1","M->VQB_CODCLI+M->VQB_LOJCLI",1,.f.,"VQB_NOMCLI","A1_NOME")',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','A','R',,,,,,,'',' ','002',,,,'N','N','N',,})
	aHelpPor :=	{"Informe a loja do Cliente."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQB_LOJCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQB',"05",'VQB_NOMCLI','C',30,0,'Nome Cliente','Nome Cliente','Nome Cliente','Nome Cliente','Nome Cliente','Nome Cliente','@!',,X3_USADO_EMUSO,'if(!Inclui,Posicione("SA1",1,xFilial("SA1")+VQB->VQB_CODCLI+VQB->VQB_LOJCLI,"A1_NOME"),"")',,1,X3_RESER,,,'','S','V','V',,,,,,,,'Posicione("SA1",1,xFilial("SA1")+VQB->VQB_CODCLI+VQB->VQB_LOJCLI,"A1_NOME")',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o nome do Cliente."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQB_NOMCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQB','06','VQB_VALOR','N',12,2,'Valor','Valor','Valor','Valor','Valor','Valor','@E 999,999,999.99',           ,X3_USADO_EMUSO   ,            ,       ,1         ,X3_RESER   ,          ,            ,''           ,'S'        ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,'S',            ,           ,'N'        ,'N'         ,'N'        ,         })
	aHelpPor :=	{"Informe o valor."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQB_VALOR",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQB','07','VQB_STATUS','C',1,0,'Status','Status','Status','Status','Status','Status','@!','Pertence("012")',X3_USADO_EMUSO,'',,1,X3_RESER,'','','','S','V','R','','','0=Pendente Limite de Credito;1=Liberado p/Faturar;2=Faturado','0=Pendente Limite de Credito;1=Liberado p/Faturar;2=Faturado','0=Pendente Limite de Credito;1=Liberado p/Faturar;2=Faturado','','','','','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe:","0=Pendente Limite de Credito","1=Liberado p/Faturar","2=Faturado"}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQB_STATUS",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQB','08','VQB_NUMPAR','C',6,0,'Parcela','Parcela','Parcela','Parcela','Parcela','Parcela','@!',,X3_USADO_EMUSO,'',,1,X3_RESER,'','','','S','A','R','','',,,,'','','','','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe aqui o numero de parcelas"}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQB_NUMPAR",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQB','09','VQB_TIPLIB','C',6,0,'Tp Liberacao','Tp Liberacao','Tipo Liberacao','Tipo Liberacao','Tipo Liberacao','Tipo Liberacao','@!',,X3_USADO_EMUSO,'',,1,X3_RESER,'','','','S','A','R','','',,,,'','','','','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe aqui o tipo de liberação"}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQB_TIPLIB",aHelpPor,aHelpEng,aHelpSpa,.T.)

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
			"X6_CONTENG","X6_PROPRI" ,"X6_PYME"}

AADD(aSx6,{space(FWSizeFilial()),"MV_MIL0041","C",;
			"Dados p/geração NF de Comissao Consórcio/Seguro   ",;
			"Dados p/geração NF de Comissao Consórcio/Seguro   ",;
			"Dados p/geração NF de Comissao Consórcio/Seguro   ",;
			"CCCTTTPPPPPPPPPPPPPPPBBBNNNNNNNNNN                ",;
			"CCCTTTPPPPPPPPPPPPPPPBBBNNNNNNNNNN                ",;
			"CCCTTTPPPPPPPPPPPPPPPBBBNNNNNNNNNN                ",;
			"C-ond. T-ES P-roduto B-anco N-atureza             ",;
			"C-ond. T-ES P-roduto B-anco N-atureza             ",;
			"C-ond. T-ES P-roduto B-anco N-atureza             ",;
			"",;
			"",;
			"",;
			"S","S"})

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
		If !dbSeek(aSX6[nI,1]+aSX6[nI,2])
			cTexto += aSX6[nI,2] + PULALINHA
			RecLock("SX6",!Found())
			For nJ:=1 To Len(aSX6[nI])
				If !Empty(FieldName(FieldPos(aEstrut[nJ])))
					FieldPut(FieldPos(aEstrut[nJ]),aSX6[nI,nJ])
				EndIf
			Next nJ
			dbCommit()
			MsUnLock()
		EndIf

	EndIf
Next nI

If !Empty(cTexto)
	cTexto := 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+PULALINHA+cTexto+PULALINHA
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
Next
For nx := 1 to len(cABC) // AA a ZZ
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
