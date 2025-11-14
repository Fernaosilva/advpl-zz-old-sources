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
±±³ Funcao   ³ UPDVEIFS ³ Autor ³ Andre Luis Almeida    ³ Data ³ 15/09/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ CI / FNC ³ 003664 - ATIVACAO DE CONTRATO MANUAL DE RTK IGUAL CONS/SEG ³±±
±±³Descricao ³ VQM - SX2/SX3/SIX ( novo )                                 ³±±
±±³          ³ VQ7 - SX3 ( alteracao )                                    ³±±
±±³          ³ VQ8 - SX3 ( alteracao )                                    ³±±
±±³          ³ VQ9 - SX3 ( alteracao )                                    ³±±
±±³          ³ VV1TOT - SXB ( novo )                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ VERSAO   ³ 11                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UPDVEIFS()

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

If GETVERSAO(.F.) >= "12"
	MsgStop("Este UPDATE somente pode ser utilizado na VERSAO 11","Atenção")
	Return Nil // Desconsiderar versao 12 ou mais atual
EndIf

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

			// Consulta Padrao
			oAtuTotal:cCaption := STR0031 +"SXB" // "Atualizando o arquivo "
			cTexto += UpdAtuSXB()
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

Aadd(aSX2,{'VQM','','VQM990','Cad.Prestação de Srv.Diversos','Cad.Prestação de Srv.Diversos','Cad.Prestação de Srv.Diversos','','E','E','E',0,'','VQM_FILIAL+VQM_CODIGO','S',11,''})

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

Aadd(aSIX,{'VQM','1','VQM_FILIAL+VQM_CODIGO','Codigo','Codigo','Codigo','S','','','N'})
Aadd(aSIX,{'VQM','2','VQM_FILIAL+VQM_CODCLI+VQM_LOJCLI','Cliente + Loja','Cliente + Loja','Cliente + Loja','S','','','S'})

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

Aadd(aSX3,{'VQM','01','VQM_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,'','N',,,,,,,,,,,'033',,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe a Filial."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"02",'VQM_CODIGO','C',6,0,'Cód.Srv.Div.','Cód.Srv.Div.','Cód.Srv.Div.','Cód. Serviço Diverso','Cód. Serviço Diverso','Cód. Serviço Diverso','@!', ,X3_USADO_EMUSO,'If(Inclui,GetSXENum("VQM","VQM_CODIGO"),VQM->VQM_CODIGO)',,1,X3_RESER,,,'','S','V','R',,,,,,,,' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o código do Serviço Diverso."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_CODIGO",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"03",'VQM_NUMPED','C',8,0,'Nro.Pedido','Nro.Pedido','Nro.Pedido','Nro. da Pedido','Nro. da Pedido','Nro. da Pedido','@!','',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','A','R',,,,,,,'M->VQM_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o número do Pedido."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_NUMPED",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"04",'VQM_DATPED','D',8,0,'Data Pedido','Data Pedido','Data Pedido','Data da Pedido','Data da Pedido','Data da Pedido','','VCA110MES(1)',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','A','R',,,,,,,'M->VQM_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a Data do Pedido."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_DATPED",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"05",'VQM_CODCLI','C',6,0,'Cód.Cliente','Cód.Cliente','Cód.Cliente','Código Cliente','Código Cliente','Código Cliente','@!','vazio() .or. FG_Seek("SA1","M->VQM_CODCLI+Alltrim(M->VQM_LOJCLI)",1,.f.,"VQM_NOMCLI","A1_NOME")',X3_USADO_EMUSO,,'SA1',1,X3_RESER,,,'','S','A','R',,,,,,,'M->VQM_GEROUP=="0"',' ','001',,,,'N','N','N',,})
	aHelpPor :=	{"Informe o código do Cliente."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"06",'VQM_LOJCLI','C',2,0,'Loja Cliente','Loja Cliente','Loja Cliente','Loja Cliente','Loja Cliente','Loja Cliente','@!','vazio() .or. FG_Seek("SA1","M->VQM_CODCLI+M->VQM_LOJCLI",1,.f.,"VQM_NOMCLI","A1_NOME")',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','A','R',,,,,,,'M->VQM_GEROUP=="0"',' ','002',,,,'N','N','N',,})
	aHelpPor :=	{"Informe a loja do Cliente."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_LOJCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"07",'VQM_NOMCLI','C',30,0,'Nome Cliente','Nome Cliente','Nome Cliente','Nome Cliente','Nome Cliente','Nome Cliente','@!',,X3_USADO_EMUSO,'if(!Inclui,Posicione("SA1",1,xFilial("SA1")+VQM->VQM_CODCLI+VQM->VQM_LOJCLI,"A1_NOME"),"")',,1,X3_RESER,,,'','S','V','V',,,,,,,,'Posicione("SA1",1,xFilial("SA1")+VQM->VQM_CODCLI+VQM->VQM_LOJCLI,"A1_NOME")',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o nome do Cliente."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_NOMCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"08",'VQM_PRODB1','C',15,0,'Cód.Produto','Cód.Produto','Cód.Produto','Código Produto','Código Produto','Código Produto','@!','vazio() .or. FG_Seek("SB1","M->VQM_PRODB1",1,.f.,"VQM_DESCB1","B1_DESC")',X3_USADO_EMUSO,,'SB1',1,X3_RESER,,,'','S','A','R',,,,,,,'M->VQM_GEROUP=="0"',' ','030',,,,'N','N','N',,})
	aHelpPor :=	{"Informe o código do Produto."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_PRODB1",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"09",'VQM_DESCB1','C',30,0,'Descrição','Descrição','Descrição','Descrição','Descrição','Descrição','@!',,X3_USADO_EMUSO,'if(!Inclui,Posicione("SB1",1,xFilial("SB1")+VQM->VQM_PRODB1,"B1_DESC"),"")',,1,X3_RESER,,,'','S','V','V',,,,,,,,'Posicione("SB1",1,xFilial("SB1")+VQM->VQM_PRODB1,"B1_DESC")',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a descrição do Produto."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_DESCB1",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"10",'VQM_NROREF','C',26,0,'Referência','Referência','Referência','Referência','Referência','Referência','@!','',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','A','R',,,,,,,'M->VQM_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o número de referência."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_NROREF",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM','11','VQM_TIPSER','C',10,,'Tipo Serviço','Tipo Serviço','Tipo Serviço','Tipo de Serviço','Tipo de Serviço','Tipo de Serviço','@!','FG_Seek("VX5","'+"'043'"+'+M->VQM_TIPSER",1,.f.,)',X3_USADO_EMUSO,,'VX5AUX',1,X3_RESER,,,,'S',,,,,,,,,'M->VQM_GEROUP=="0"',,,,'S',,'N','N','N',,})
	aHelpPor :=	{"Informe aqui o Tipo de Serviço."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_TIPSER",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"12",'VQM_MESVIG','N',3,0,'Meses Vigenc','Meses Vigenc','Meses Vigenc','Meses de Vigencia','Meses de Vigencia','Meses de Vigencia','@E 999','VCA110MES(1)',X3_USADO_EMUSO,,,1,X3_RESER,,,'','S','A','R',,,,,,,'M->VQM_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a Quantidade de Meses","de Vigencia do Serviço."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_MESVIG",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"13",'VQM_DATVIG','D',8,0,'Dt.Vigencia','Dt.Vigencia','Dt.Vigencia','Data de Vigencia','Data de Vigencia','Data de Vigencia','',,X3_USADO_EMUSO,'If(!Inclui,VCA110MES(2),ctod(""))',,1,X3_RESER,,,'','S','V','V',,,,,,,,'VCA110MES(2)',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a Data de Vigencia","do Serviço."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_DATVIG",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM','14','VQM_TPNVRN','C',1,0,'Novo/Renovaç','Novo/Renovaç','Novo/Renovaç','Tipo Novo/Renovação','Tipo Novo/Renovação','Tipo Novo/Renovação','@!','Pertence("01")',X3_USADO_EMUSO,'"0"',,1,X3_RESER,'','','','N','','','','','0=Novo;1=Renovação','0=Novo;1=Renovação','0=Novo;1=Renovação','','M->VQM_GEROUP=="0"','','','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe o estado do equipamento:","0=Novo","1=Usado"}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_TPNVRN",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"15",'VQM_CHAINT','C',6,0,'ChaInt','ChaInt','ChaInt','ChaInt','ChaInt','ChaInt','@!','VCA110VV1()',X3_USADO_EMUSO,,'VV1TOT',1,X3_RESER,,,'','S','A','R',,,,,,,'M->VQM_GEROUP=="0"',' ','',,,,'N','N','N',,})
	aHelpPor :=	{"Informe o ChaInt do Veiculo."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_CHAINT",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"16",'VQM_CHASSI','C',25,0,'Chassi','Chassi','Chassi','Chassi','Chassi','Chassi','@!',,X3_USADO_EMUSO,'if(!Inclui,Posicione("VV1",1,xFilial("VV1")+VQM->VQM_CHAINT,"VV1_CODMAR"),"")',,1,X3_RESER,,,'','S','V','V',,,,,,,,'Posicione("VV1",1,xFilial("VV1")+VQM->VQM_CHAINT,"VV1_CHASSI")',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a Chassi."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_CHASSI",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"17",'VQM_CODMAR','C',3,0,'Marca','Marca','Marca','Marca','Marca','Marca','@!',,X3_USADO_EMUSO,'if(!Inclui,Posicione("VV1",1,xFilial("VV1")+VQM->VQM_CHAINT,"VV1_CODMAR"),"")',,1,X3_RESER,,,'','S','V','V',,,,,,,,'Posicione("VV1",1,xFilial("VV1")+VQM->VQM_CHAINT,"VV1_CODMAR")',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a Marca."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_CODMAR",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"18",'VQM_MODVEI','C',30,0,'Modelo','Modelo','Modelo','Modelo','Modelo','Modelo','@!',,X3_USADO_EMUSO,'if(!Inclui,Posicione("VV1",1,xFilial("VV1")+VQM->VQM_CHAINT,"VV1_MODVEI"),"")',,1,X3_RESER,,,'','S','V','V',,,,,,,,'Posicione("VV1",1,xFilial("VV1")+VQM->VQM_CHAINT,"VV1_MODVEI")',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o Modelo."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_MODVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"19",'VQM_CODVEN','C',6,0,'Cód.Vendedor','Cód.Vendedor','Cód.Vendedor','Código Vendedor','Código Vendedor','Código Vendedor','@!','vazio() .or. FG_Seek("SA3","M->VQM_CODVEN",1,.f.)',X3_USADO_EMUSO,,'SA3',1,X3_RESER,,,'','S','A','R',,,,,,,'M->VQM_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o código do vendedor."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_CODVEN",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"20",'VQM_VALTOT','N',12,2,'Vlr.Total','Vlr.Total','Vlr.Total','Vlr.Total','Vlr.Total','Vlr.Total','@E 999,999,999.99','Positivo().and.VCA110VLD()',X3_USADO_EMUSO,,,1,X3_RESER,,,'','S','A','R',,'',,,,,'M->VQM_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o Valor Total."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_VALTOT",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"21",'VQM_QTDPAR','N',3,0,'Qtd.Parc.Srv','Qtd.Parc.Srv','Qtd.Parc.Srv','Qtd.Parcela Srv.Diverso','Qtd.Parcela Srv.Diverso','Qtd.Parcela Srv.Diverso','@E 999','VCA110VLD()',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','A','R',,'',,,,,'M->VQM_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a quantidade de parcelas","do Serviço Diverso."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_QTDPAR",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"22",'VQM_VALPAR','N',12,2,'Vlr.Parc.Srv','Vlr.Parc.Srv','Vlr.Parc.Srv','Vlr.Parcela Srv.Diverso','Vlr.Parcela Srv.Diverso','Vlr.Parcela Srv.Diverso','@E 999,999,999.99','Positivo()',X3_USADO_EMUSO,,,1,X3_RESER,,,'','S','V','R',,,,,,,,' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o Valor da Parcela do","Serviço Diverso."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_VALPAR",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"23",'VQM_PERCOM','N',7,4,'% Comissão','% Comissão','% Comissão','% Comissão Consórcio','% Comissão Consórcio','% Comissão Consórcio','@E 99.9999','Positivo().and.VCA110VLD()',X3_USADO_EMUSO,,,1,X3_RESER,,,'','S','A','R',,'',,,,,'M->VQM_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o % de comissão do","Serviço Diverso."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_PERCOM",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"24",'VQM_COMTOT','N',12,2,'Vlr.Comissão','Vlr.Comissão','Vlr.Comissão','Vlr.Comissão','Vlr.Comissão','Vlr.Comissão','@E 999,999,999.99','Positivo().and.VCA110VLD()',X3_USADO_EMUSO,,,1,X3_RESER,,,'','S','A','R',,'',,,,,'M->VQM_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o Valor Total da Comissão."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_COMTOT",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"25",'VQM_QTDPCM','N',3,0,'Qtd.Parc.Com','Qtd.Parc.Com','Qtd.Parc.Com','Qtd.Parcela Comissão','Qtd.Parcela Comissão','Qtd.Parcela Comissão','@E 999','VCA110VLD()',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','A','R',,'',,,,,'M->VQM_GEROUP=="0"',' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a quantidade de parcelas","da Comissão."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_QTDPCM",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"26",'VQM_VALPCM','N',12,2,'Vlr.Parc.Com','Vlr.Parc.Com','Vlr.Parc.Com','Vlr.Parcela Comissão','Vlr.Parcela Comissão','Vlr.Parcela Comissão','@E 999,999,999.99','Positivo()',X3_USADO_EMUSO,,,1,X3_RESER,,,'','S','V','R',,,,,,,,' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o Valor da Parcela da Comissão."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_VALPCM",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"27",'VQM_SALDO','N',12,2,'Saldo','Saldo','Saldo','Saldo','Saldo','Saldo','@E 999,999,999.99','Positivo()',X3_USADO_EMUSO,,,1,X3_RESER,,,'','S','V','R',,,,,,,,' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe o saldo."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_SALDO",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"28",'VQM_OBSERV','M',47,0,'Observação','Observacion','Notes','Observação','Observacion','Notes','@!',,X3_USADO_EMUSO,'E_MSMM(VQM->VQM_OBSMEM,47)',,1,X3_RESER,,,'','S',,'V',,,,,,,' ',,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe a observação."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp('PVQM_OBSERV',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"29",'VQM_OBSMEM','C',6,0,'Memo-Observ','Memo-Observ','Memo-Note','Memo-Observacao','Memo-Observacion','Memo-Note','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,'',,,,,,,,,,' ',,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe a observação."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp('PVQM_OBSMEM',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"30",'VQM_GEROUP','C',1,0,'Gerou Parc','Gerou Parc','Gerou Parc','Gerou Parcela','Gerou Parcela','Gerou Parcela','@!','Pertence("01")',X3_USADO_EMUSO,'"0"',,1,X3_RESER,,,'',,'V','R',,,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,,,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe se gerou parcela."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp('PVQM_GEROUP',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM','31','VQM_STATUS','C',1,0,'Indicador','Indicador','Indicador','Indicador','Indicador','Indicador','@!','Pertence("012")',X3_USADO_EMUSO,'"0"',,1,X3_RESER,'','','','N','','','','','0=Digitado;1=Fechado;2=Venda Perdida','0=Digitado;1=Fechado;2=Venda Perdida','0=Digitado;1=Fechado;2=Venda Perdida','','','','','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe:","0=Srv.Diverso digitado","1=Srv.Diverso fechado","2=Venda Perdida"}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_STATUS",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"32",'VQM_DATALT','D',8,0,'Dt.Alteração','Dt.Alteração','Dt.Alteração','Data de Alteração','Data de Alteração','Data de Alteração','','',X3_USADO_EMUSO,,'',1,X3_RESER,,,'','S','A','R',,,,,,,,' ',,,,,'N','N','N',,})
	aHelpPor :=	{"Informe a data da ultima","alteração."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQM_DATALT",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"33",'VQM_OBSERA','M',47,0,'Alterações','Alterações','Alterações','Alterações','Alterações','Alterações','@!',,X3_USADO_EMUSO,'E_MSMM(VQM->VQM_OBSMEA,47)',,1,X3_RESER,,,'','S','V','V',,,,,,,,,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe a alteração."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp('PVQM_OBSERA',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VQM',"34",'VQM_OBSMEA','C',6,0,'Memo-Alterac','Memo-Alterac','Memo-Alterac','Memo-Alterações','Memo-Alterações','Memo-Alterações','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,'',,,,,,,,,,,,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe a alteração."}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp('PVQM_OBSMEA',aHelpPor,aHelpEng,aHelpSpa,.T.)
//
Aadd(aSX3,{'VQ9',,'VQ9_TIPO',,,,,,,,,,,'Pertence("234")',,,,,,,,,,,,,,'2=Consórcio;3=Seguro;4=Srv.Diverso','2=Consórcio;3=Seguro;4=Srv.Diverso','2=Consórcio;3=Seguro;4=Srv.Diverso',,,,,,,,,,,,})
	aHelpPor :=	{"Informe:","2=Consórcio","3=Seguro","4=Serviço Diverso"}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ9_TIPO",aHelpPor,aHelpEng,aHelpSpa,.T.)
//
Aadd(aSX3,{'VQ7',,'VQ7_CODMAR',,,,,,,,,,,'VCA650VLD()'               ,,,,,,,,,,,,,'',,,,,,,,,,,,,,,}) // VALID / VLDUSER
Aadd(aSX3,{'VQ7',,'VQ7_VLRVEN',,,,,,,,,,,'Positivo().and.VCA650VLD()',,,,,,,,,,,,,'',,,,,,,,,,,,,,,}) // VALID / VLDUSER
Aadd(aSX3,{'VQ7',,'VQ7_QTDPAR',,,,,,,,,,,'VCA650VLD()'               ,,,,,,,,,,,,,'',,,,,,,,,,,,,,,}) // VALID / VLDUSER
Aadd(aSX3,{'VQ7',,'VQ7_PERCOM',,,,,,,,,,,'Positivo().and.VCA650VLD()',,,,,,,,,,,,,'',,,,,,,,,,,,,,,}) // VALID / VLDUSER
Aadd(aSX3,{'VQ7',,'VQ7_COMTOT',,,,,,,,,,,'Positivo().and.VCA650VLD()',,,,,,,,,,,,,'',,,,,,,,,,,,,,,}) // VALID / VLDUSER
Aadd(aSX3,{'VQ7',,'VQ7_QTDPCM',,,,,,,,,,,'VCA650VLD()'               ,,,,,,,,,,,,,'',,,,,,,,,,,,,,,}) // VALID / VLDUSER
//
Aadd(aSX3,{'VQ8',,'VQ8_CODMAR',,,,,,,,,,,'VCA660VLD()'               ,,,,,,,,,,,,,'',,,,,,,,,,,,,,,}) // VALID / VLDUSER
Aadd(aSX3,{'VQ8',,'VQ8_VALTOT',,,,,,,,,,,'Positivo().and.VCA660VLD()',,,,,,,,,,,,,'',,,,,,,,,,,,,,,}) // VALID / VLDUSER
Aadd(aSX3,{'VQ8',,'VQ8_QTDPAR',,,,,,,,,,,'VCA660VLD()'               ,,,,,,,,,,,,,'',,,,,,,,,,,,,,,}) // VALID / VLDUSER
Aadd(aSX3,{'VQ8',,'VQ8_PERCOM',,,,,,,,,,,'Positivo().and.VCA660VLD()',,,,,,,,,,,,,'',,,,,,,,,,,,,,,}) // VALID / VLDUSER
Aadd(aSX3,{'VQ8',,'VQ8_COMTOT',,,,,,,,,,,'Positivo().and.VCA660VLD()',,,,,,,,,,,,,'',,,,,,,,,,,,,,,}) // VALID / VLDUSER
Aadd(aSX3,{'VQ8',,'VQ8_QTDPCM',,,,,,,,,,,'VCA660VLD()'               ,,,,,,,,,,,,,'',,,,,,,,,,,,,,,}) // VALID / VLDUSER
//

If Len(aSX3) == 0
	Return cTexto
Endif
cCpoErr := ""

nAtuParci := 0
oMtParci:nTotal := Len(aSX3)

nPosSXG := aScan(aEstrut,'X3_GRPSXG')
nPosTAM := aScan(aEstrut,'X3_TAMANHO')

DbSelectArea("SX3")
DbSetOrder(2)
For ni:= 1 To Len(aSX3)

	If aSX3[ni,1] <> "UPDATE"
	
		oAtuParc1:cCaption := "Atualizando a estrutura do arquivo: " + aSX3[ni,1]
		oMtParci:Set(++nAtuParci)
		SysRefresh()
	
		If !Empty(aSX3[ni,1])
		
			If len(aSX3[ni]) >= nPosSXG .and. aSX3[ni,nPosSXG] # NIL
				If !Empty(aSX3[ni,nPosSXG]) .and. SXG->(DbSeek(aSX3[ni,nPosSXG]))
					aSX3[ni,nPosTAM] := SXG->XG_SIZE
				EndIf
			EndIf
		
			DbSelectArea("SX3")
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

	Else
	
		oAtuParc1:cCaption := "Atualizando a estrutura do campo: " + aSX3[ni,2]
		oMtParci:Set(++nAtuParci)
		SysRefresh()
		DbSeek(aSX3[ni,2])
		If !Found()
		   cCpoErr += aSx3[ni,2]+" / "
		   Loop
		Endif
		lSX3 := .T.
		RecLock("SX3",.f.)
			FieldPut(FieldPos(aSX3[ni,3]),aSX3[ni,4])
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


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UpdAtuSXB ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UpdAtuSXB()
Local aSXB   	:= {}
Local aEstrut	:= {}
Local cTexto	:= ""
Local i      	:= 0
Local j      	:= 0

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

Aadd(aSXB,{'VV1TOT','1','01','DB','Cadastro de Veiculos','Cadastro de Veiculos','Cadastro de Veiculos','VV1'})
Aadd(aSXB,{'VV1TOT','2','02','02','Chassi','Chassi','Chassi',''})
Aadd(aSXB,{'VV1TOT','4','01','01','Chassi','Chassi','Chassi','VV1_CHASSI'})
Aadd(aSXB,{'VV1TOT','4','01','02','Marca','Marca','Marca','VV1_CODMAR'})
Aadd(aSXB,{'VV1TOT','4','01','03','Modelo','Modelo','Modelo','VV1_MODVEI'})
Aadd(aSXB,{'VV1TOT','4','01','04','Descrição','Descrição','Descrição','POSICIONE("VV2",1,xFilial("VV2")+VV1->VV1_CODMAR+VV1->VV1_MODVEI,"VV2_DESMOD")'})
Aadd(aSXB,{'VV1TOT','5','01','  ','ChaInt','ChaInt','ChaInt','VV1->VV1_CHAINT'})
Aadd(aSXB,{'VV1TOT','6','01','  ','Filtro VV1','Filtro VV1','Filtro VV1','!Empty(VV1->VV1_CHASSI)'})

if Len(aSXB) != 0

	nAtuParci     	:= 0
	oMtParci:nTotal := Len(aSXB)

	dbSelectArea("SXB")
	dbSetOrder(1)
	For i:= 1 To Len(aSXB)

		oMtParci:Set(++nAtuParci)
		SysRefresh()

		If !Empty(aSXB[i][1])
			If !dbSeek(Left(aSXB[i,1]+SPACE(10),len(SXB->XB_ALIAS))+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])

				RecLock("SXB",.T.)

				//ConOut(aSXB[i,1]+"-"+aSXB[i,2]+"-"+aSXB[i,3])

				For j:=1 To Len(aSXB[i])
					If ( FieldPos(aEstrut[j]) > 0 .and. aSXB[i,j] # NIL )
						FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
					EndIf
				Next j
				dbCommit()
				MsUnLock()

				If !(aSXB[i,1] $ cTexto)
					cTexto += aSXB[i,1] + PULALINHA
				EndIf

			EndIf
		EndIf
	Next i

Endif

If !Empty(cTexto)
	cTexto := 'Foram incluídas as seguintes consultas padrão : '+cTexto+PULALINHA
EndIf

Return(cTexto)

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