//////////////////
// versao 014  //
//////////////////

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
±±³ Funcao   ³ UPDDPM   ³ Autor ³ Luis Delorme          ³ Data ³ xx/xx/xx ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ CI / FNC ³ 000000 -                                                   ³±±
±±³Descricao ³ UPDATE PARA DPM                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ VERSAO   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UPDOFIN9()

Local lGravouLog := .F.
Local oOk        := LoadBitmap( GetResources(), "LBTIK" )
Local oNOk       := LoadBitmap( GetResources(), "LBNO"  )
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
//			oAtuTotal:cCaption := STR0031 +"SX2" // "Atualizando o arquivo "
			cTexto += UpdAtuSX2()
			oMtTotal:Set(++nAtuTotal)

			// Indices
			oAtuTotal:cCaption := STR0031 +"SIX" // "Atualizando o arquivo "
			cTexto += UpdAtuSIX()
			oMtTotal:Set(++nAtuTotal)

			// Campos
			oAtuTotal:cCaption := STR0031 +"SX3" // "Atualizando o arquivo "
			cTexto += UpdAtuSX3()
// Quando utilizar a funcao UpdAtuSX3, descomentar funcao FS_ALTORDX3 que esta no final do arquivo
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

AADD(aSx6,{space(FWSizeFilial()),"MV_MIL0028","C",;
			"Oper de Saída para importação de Transf. DPM/JD",;
			"Oper de Saída para importação de Transf. DPM/JD",;
			"Oper de Saída para importação de Transf. DPM/JD",;
			"","","","","","","","","","S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_MIL0029","C",;
			"Oper de Entrada para importação de Transf. DPM/JD",;
			"Oper de Entrada para importação de Transf. DPM/JD",;
			"Oper de Entrada para importação de Transf. DPM/JD",;
			"","","","","","","","","","S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_MIL0032","C",;
			"Código Motivo de Cancelamento por Estoque DPM/JD",;
			"Código Motivo de Cancelamento por Estoque DPM/JD",;
			"Código Motivo de Cancelamento por Estoque DPM/JD",;
			"","","","","","","","","","S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_MIL0054","C",;
			"Utiliza SB5/SBZ no DPM/JD",;
			"Utiliza SB5/SBZ no DPM/JD",;
			"Utiliza SB5/SBZ no DPM/JD",;
			"","","","","","","","","","S","S"})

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



/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDATUSX2  |Autor ³Leonardo Quintania    ³ Data ³ 25/10/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao de processamento da gravacao do SX2 - Tabelas	      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function UpdAtuSX2()

Local aSX2   := {}
Local aEstrut:= {}
Local nI      := 0
Local nJ      := 0
Local cTexto := ''

aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO","X2_DISPLAY"}

Aadd(aSX2,{'VQL','','VQL990','Informacoes genericas','Informacoes genericas','Informacoes genericas','','C','C','C',0,'','VQL_FILIAL+VQL_CODIGO','S',41,''})
Aadd(aSX2,{'VQG','','VQG990','Demanda Mensal','Demanda Mensal','Demanda Mensal','','E','E','E',0,'','VQG_FILIAL + VQG_PRODUT + VQG_ANO + VQG_MES','S',11,''})
Aadd(aSX2,{'VQH','','VQH990','Back Order GC','Back Order GC','Back Order GC','','E','E','E',0,'','VQH_FILIAL + VQH_NUMORC + VQH_PRODUT','S',11,''})
Aadd(aSX2,{'VQ3','\DATA\','VQ3990','Compl. Demanda','Compl. Demanda','Compl. Demanda',' ','E','E','E',0,' ','VQ3_FILIAL+VQ3_PRODUT+VQ3_ANO+VQ3_MES+VQ3_DIA+VQ3_STOCK','S',14,'N'}) // '
Aadd(aSX2,{'VQ5','\DATA\','VQ5990','Agendamento JD','Agendamento JD','Agendamento JD',' ','E','E','E',0,' ','VQ5_FILIAL+VQ5_CODIGO','S',14,'N'}) // '
Aadd(aSX2,{'VQ6','\DATA\','VQ6990','Log Integração JD' ,'Log Integração JD','Log Integração JD',' ','E','E','E',0,' ','VQ6_FILIAL+VQ6_CODIGO','S',14,'N'}) // '
Aadd(aSX2,{'V09','','V09990','Códigos Situação de Demanda','Códigos Situação de Demanda','Códigos Situação de Demanda','','C','C','C',0,'','V09_FILIAL+V09_CODSIT','S',41,''})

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
		dbSeek(aSX2[nI,1])

		RecLock("SX2",!found())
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
Next i

Return cTexto



/* ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDATUSIX  |Autor ³Leonardo Quintania    ³ Data ³ 25/10/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao de processamento da gravacao do SIX - Indices       ³±±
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

Aadd(aSIX,{'VQL','1','VQL_FILIAL+VQL_CODIGO'                                          ,'Codigo VQL'                    ,'Codigo VQL'                    ,'Codigo VQL'                    ,'S','','','S'})
Aadd(aSIX,{'VQL','2','VQL_FILIAL+VQL_AGROUP+VQL_TIPO+DTOS(VQL_DATAI)+STR(VQL_HORAI)'  ,'Agrupador + Tipo + Data + Hora','Agrupador + Tipo + Data + Hora','Agrupador + Tipo + Data + Hora','S','','','S'})
Aadd(aSIX,{'VQG','1','VQG_FILIAL+VQG_PRODUT+VQG_ANO+VQG_MES','Filial + Produto + ANO + MES','Filial + Produto + ANO + MES','Filial + Produto + ANO + MES','S','','','S'})
Aadd(aSIX,{'VQH','1','VQH_FILIAL+VQH_NUMORC+VQH_PRODUT','Filial + Orçamento + Produto','Filial + Orçamento + Produto','Filial + Orçamento + Produto','S','','','S'})
Aadd(aSIX,{'VQ3','1','VQ3_FILIAL+VQ3_PRODUT+VQ3_ANO+VQ3_MES+VQ3_DIA','Filial + Produto + Ano + Mes + Dia','Filial + Produto + Ano + Mes + Dia','Filial + Produto + Ano + Mes + Dia','S','','','S'})
Aadd(aSIX,{'VQ3','2','VQ3_FILIAL+VQ3_ANO+VQ3_MES+VQ3_PRODUT','Filial + Ano + Mes + Produto','Filial + Ano + Mes + Produto','Filial + Ano + Mes + Produto','S','','','S'})
Aadd(aSIX,{'VQ5','1','VQ5_FILIAL+VQ5_CODIGO','Código','Código','Código','S','','','S'})
Aadd(aSIX,{'VQ6','1','VQ6_FILIAL+VQ6_CODIGO','Código','Código','Código','S','','','S'})
Aadd(aSIX,{'V09','1','V09_FILIAL+V09_CODSIT','Código da Situação','Código da Situação','Código da Situação','S','','','S'})
Aadd(aSIX,{'SB1','M', 'B1_FILIAL+B1_CODFAB'                                   , 'Filial + Codigo da Fabrica'                      ,'Filial + Codigo da Fabrica'                         , 'Filial + Codigo da Fabrica'                     , 'S', '',   'CODFAB', 'S'})
Aadd(aSIX,{'SB1','N', 'B1_FILIAL+B1_COD+B1_GRUPO+B1_CRICOD'                   , 'Filial + Produto + Grupo + Cod. Crit'            , 'Filial + Produto + Grupo + Cod. Crit'              , 'Filial + Produto + Grupo + Cod. Crit'           , 'S', '',         '', 'N'})
Aadd(aSIX,{'SBZ','M', 'BZ_FILIAL+BZ_COD+DTOS(BZ_PRIENT)+DTOS(BZ_ULTVDA)'      , 'Filial + Produto + Prim. Ent. + Ult. Vda.'       , 'Filial + Produto + Prim. Ent. + Ult. Vda.'         , 'Filial + Produto + Prim. Ent. + Ult. Vda.'      , 'S', '',         '', 'N'})
Aadd(aSIX,{'SB5','M', 'B5_FILIAL+B5_COD+DTOS(B5_DTADDED)+DTOS(B5_ULTVDA)'     , 'Filial + Produto + Prim. Ent. + Ult. Vda.'       , 'Filial + Produto + Prim. Ent. + Ult. Vda.'         , 'Filial + Produto + Prim. Ent. + Ult. Vda.'      , 'S', '',         '', 'N'})
Aadd(aSIX,{'SD1','M', 'D1_FILIAL+D1_COD+DTOS(D1_DTDIGIT)'                     , 'Filial + Produto + Data Dig.'                    , 'Filial + Produto + Data Dig.'                      , 'Filial + Produto + Data Dig.'                   , 'S', '',         '', 'N'})
Aadd(aSIX,{'SD2','M', 'D2_FILIAL+D2_COD+DTOS(D2_DTDIGIT)'                     , 'Filial + Produto + Data Dig.'                    , 'Filial + Produto + Data Dig.'                      , 'Filial + Produto + Data Dig.'                   , 'S', '',         '', 'N'})
Aadd(aSIX,{'SD2','N', 'D2_FILIAL+D2_COD+D2_LOCAL+D2_NUMSEQ'                   , 'Filial + Produto + Local + Sequencia'            , 'Filial + Produto + Local + Sequencia'              , 'Filial + Produto + Local + Sequencia'           , 'S', '',         '', 'N'})
Aadd(aSIX,{'SD3','M', 'D3_FILIAL+D3_COD+D3_LOCAL+DTOS(D3_EMISSAO)+D3_NUMSEQ'  , 'Filial + Produto + Local + Emissao + Sequencia'  , 'Filial + Produto + Local + Emissao + Sequencia'    , 'Filial + Produto + Local + Emissao + Sequencia' , 'S', '',         '', 'N'})
Aadd(aSIX,{'SD3','N', 'D3_FILIAL+D3_COD+D3_OP+D3_LOCAL'                       , 'Filial + Produto + OP + Local'                   , 'Filial + Produto + OP + Local'                     , 'Filial + Produto + OP + Local'                  , 'S', '',         '', 'N'})
//
If Len(aSIX) == 0
	Return ""
Endif
// Verifica se ja existe o Indice por Codigo da Fabrica
DbSelectArea("SIX")
DbSetOrder(1)
For nI := 1 To LEN(aSIX)
	aEl := aSIX[nI]
	if aEl[2] == 'LAST'
		dbSeek( aEl[1] )
		cTbl := aEl[1]
		Do While SIX->INDICE == cTbl
			cOrder := SIX->ORDEM
			dbSkip()
		End Do
		aEl[2] := SOMA1(cOrder, 1)
	Endif
Next

nAtuParci     	:= 0

dbSelectArea("SIX")
SIX->(DbSetOrder(1))
For nI := 1 To Len(aSIX)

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
			lDelInDd := .F.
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
Local cOrdem   := "ZZ"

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


dbSelectArea("SX3")
SX3->(DbSetOrder(2))
If SX3->(MsSeek("FJ_TIPPRC")) 
   cOrdem := SX3->X3_ORDEM
Endif

aEstrut:= {'X3_ARQUIVO','X3_ORDEM','X3_CAMPO','X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO','X3_TITSPA','X3_TITENG','X3_DESCRIC','X3_DESCSPA','X3_DESCENG','X3_PICTURE','X3_VALID','X3_USADO','X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV','X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'}


// VS1
Aadd(aSX3,{'VS1','B9','VS1_TIPMID','C',3,,'Tp de Mídia','Tp de Mídia','Tp de Mídia','Tipo de Mídia','Tipo de Mídia','Tipo de Mídia','@!','FG_Seek("VX5","' + "'027'" + '+M->VS1_TIPMID",1,.F.,"VS1_DESMID","VX5_DESCRI")',X3_USADO_EMUSO,,'VX5',1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o tipo de mídia."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVS1_TIPMID",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VS1','C0','VS1_DESMID','C',30,,'Descr.Mídia','Descr.Mídia','Descr.Mídia','Descricao da Mídia','Descricao da Mídia','Descricao da Mídia','@!',,X3_USADO_EMUSO,'POSICIONE("VX5",1,xFilial("VX5")+"027"+VS1->VS1_TIPMID,"VX5_DESCRI")',,1,X3_RESER,,,,'S','V','V',,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a descrição do tipo de ","mídia."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVS1_DESMID",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VS1','AJ','VS1_RESLOG','C',99,0,'Log Reserva','Log Reserva','Log Reserva','Log Reserva','Log Reserva','Log Reserva','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','V','R',,,,,,,,,,,,,'N','N','N',})
aHelpPor :=	{"Log de Reserva do", "orçamento."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVS1_RESLOG",aHelpPor,aHelpEng,aHelpSpa,.T.)

//V09 - Situação de Demanda
Aadd(aSX3,{'V09','01','V09_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PV09_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'V09','02','V09_CODSIT','C',2,0,'Código Sit','Código Sit','Código Sit','Código Situação','Código Situação','Código Situação','@!','ExistChav("V09")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','A','R',,,,,,,,,,,,,'N','N','N',})
aHelpPor :=	{"Informe o Código da Situação"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PV09_CODSIT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'V09','03','V09_DESSIT','C',30,0,'Desc Situação','Desc Situação','Desc Situação','Descrição da Situação','Descrição da Situação','Descrição da Situação','@!',,X3_USADO_EMUSO,'',,1,X3_RESER,,,,'S','A','R',,,,,,,,,,,,,'N','N','N',})
aHelpPor :=	{"Informe o Código da Situação"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PV09_DESSIT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'V09','04','V09_LEVDEM','C',1,0,'Demanda','Demanda','Demanda','Leva para Demanda','Leva para Demanda','Leva para Demanda','@!','Pertence("01")',X3_USADO_EMUSO,'',,1,X3_RESER,,,,'S','A','R',,,"0=Não;1=Sim","0=Não;1=Sim","0=Não;1=Sim",,,,,,,,'N','N','N',})
aHelpPor :=	{"Informe se vai para Demanda"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PV09_LEVDEM",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'SFJ','05','FJ_HORPED','C',5,,'Hora do Pedido','Hora do Pedido','Hora do Pedido','Hora do Pedido','Hora do Pedido','Hora do Pedido','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V','R',,,,,,,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe Hora do Pedido."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PFJ_HORPED",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'SFJ','03','FJ_DATVAL','D',8,,'Validade','Validade','Validade','Data de Validade','Data de Validade','Data de Validade','@D',,X3_USADO_EMUSO,'dDatabase + 2',,1,X3_RESER,,,,'S','V','R',,,,,,,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe Data de Validade"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PFJ_DATVAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'SFJ','08','FJ_VALTOT','N',14,2,'Valor Total','Valor Total','Valor Total','Valor Total','Valor Total','Valor Total','@E 99,999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N',,})
aHelpPor :=	{"Informe o Valor Total da Sugestão."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PFJ_VALTOT',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'SFJ','15','FJ_NUMORC','C',8,0,'Orçamento','Orçamento','Orçamento','Orçamento','Orçamento','Orçamento','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N',,})
aHelpPor :=	{"Informe o número do orçamento"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PFJ_NUMORC',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'SFJ','15','FJ_FILORC','C',6,0,'Fil.Orcam.','Fil.Orcam.','Fil.Orcam.','Filial do Orçamento','Filial do Orçamento','Filial do Orçamento','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N',,})
aHelpPor :=	{"Informe a Filial do Orçamento"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PFJ_FILORC',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'SFJ',,'FJ_TIPPRC',,,,,,,,,,,,,,,,,,,,,,,,,,,,,'Empty(M->FJ_FORMUL)',,,,,,,,,,})

Aadd(aSX3,{'SFJ',cOrdem,'FJ_FORMUL','C',6,0,'Formula','Formula','Formula','Formula do Calculo Valor','Formula do Calculo Valor','Formula do Calculo Valor','@!','MT297FML()',X3_USADO_EMUSO,,"EG2",1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N',,})
aHelpPor :=	{"Informe a Formula da sugestão de ","compra."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PFJ_FORMUL',aHelpPor,aHelpEng,aHelpSpa,.T.)


Aadd(aSX3,{'VQ3','01','VQ3_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S',,,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_FILIAL',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','02','VQ3_PRODUT','C',15,,'Produto','Producto','Product','Produto','Producto','Product','@!','vazio() .and. existcpo("SB1")',X3_USADO_EMUSO,,'SB1',1,X3_RESER,,,,'S',,,,,,,,,,,'030',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o produto."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_PRODUT',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','03','VQ3_ANO','C',4,,'Ano','Ano','Year','Ano','Ano','Year','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Ano do Movimento"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_ANO',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','04','VQ3_MES','C',2,,'Mes','Mes','Month','Mes','Mes','Month','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Mês do Movimento"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_MES',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','05','VQ3_DIA','C',2,,'Dia','Dia','Day','Dia','Dia','Dia','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Dia do Movimento"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_DIA',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','06','VQ3_HITSB','N',7,,'Hits Balcao','Hits Balcao','Hits Balcao','Hits Balcao','Hits Balcao','Hits Balcao','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Total Hits Balcão"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_HITSB',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','07','VQ3_IMEDB','N',7,,'NA Imediato Bal','NA Imediato Bal','NA Imediato Bal','NA Imediato Bal','NA Imediato Bal','NA Imediato Bal','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"N.A.Imed.Balcão"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_IMEDB',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','08','VQ3_8HRDB','N',7,,'NA 8H Dealer Bal','NA 8H Dealer Bal','NA 8H Dealer Bal','NA 8H Dealer Bal','NA 8H Dealer Bal','NA 8H Dealer Bal','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"N.A.8h Dealer Bal"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_8HRDB',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','09','VQ3_8HROB','N',7,,'NA 8H Outros Bal','NA 8H Outros Bal','NA 8H Outros Bal','NA 8H Outros Bal','NA 8H Outros Bal','NA 8H Outros Bal','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"N.A.8h Outros Bal"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_8HROB',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','10','VQ3_24HRB','N',7,,'NA 24h Balcao','NA 24h Balcao','NA 24h Balcao','NA 24h Balcao','NA 24h Balcao','NA 24h Balcao','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"N.A. 24h Balcão"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_24HRB',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','11','VQ3_VDPERB','N',7,,'Vda.Perd.Balcao','Vda.Perd.Balcao','Vda.Perd.Balcao','Vda.Perd.Balcao','Vda.Perd.Balcao','Vda.Perd.Balcao','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Total Vda.Per.Balcão"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_VDPERB',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','12','VQ3_HITSO','N',7,,'Hits Oficina','Hits Oficina','Hits Oficina','Hits Oficina','Hits Oficina','Hits Oficina','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Total Hits Oficina"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_HITSO',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','13','VQ3_IMEDO','N',7,,'NA Imediato Ofi','NA Imediato Ofi','NA Imediato Ofi','NA Imediato Ofi','NA Imediato Ofi','NA Imediato Ofi','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"N.A.Imed.Ofcina"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_IMEDO',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','14','VQ3_8HRDO','N',7,,'NA 8H Dealer Ofi','NA 8H Dealer Ofi','NA 8H Dealer Ofi','NA 8H Dealer Ofi','NA 8H Dealer Ofi','NA 8H Dealer Ofi','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"N.A.8h Dealer Ofi"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_8HRDO',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','15','VQ3_8HROO','N',7,,'NA 8H Outros Ofi','NA 8H Outros Ofi','NA 8H Outros Ofi','NA 8H Outros Ofi','NA 8H Outros Ofi','NA 8H Outros Ofi','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"N.A.8h Outros Ofi"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_8HROO',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','16','VQ3_24HRO','N',7,,'NA 24h Oficina','NA 24h Oficina','NA 24h Oficina','NA 24h Oficina','NA 24h Oficina','NA 24h Oficina','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"N.A. 24h Oficina"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_24HRO',aHelpPor,aHelpEng,aHelpSpa,.T.)  

Aadd(aSX3,{'VQ3','17','VQ3_VDPERO','N',7,,'Vda.Perd.Ofi.','Vda.Perd.Ofi.','Vda.Perd.Ofi.','Vda.Perd.Ofi.','Vda.Perd.Ofi.','Vda.Perd.Ofi.','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Total Vda.Per.Oficina"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_VDPERO',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','18','VQ3_HITSI','N',7,,'Hits Interno','Hits Interno','Hits Interno','Hits Interno','Hits Interno','Hits Interno','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Total Hits Interno"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_HITSI',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','19','VQ3_IMEDI','N',7,,'NA Imediato Int','NA Imediato Int','NA Imediato Int','NA Imediato Int','NA Imediato Int','NA Imediato Int','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"N.A.Imed.Interno"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_IMEDI',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','20','VQ3_8HRDI','N',7,,'NA 8H Dealer Int','NA 8H Dealer Int','NA 8H Dealer Int','NA 8H Dealer Int','NA 8H Dealer Int','NA 8H Dealer Int','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"N.A.8h Dealer Int"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_8HRDI',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','21','VQ3_8HROI','N',7,,'NA 8H Outros Int','NA 8H Outros Int','NA 8H Outros Int','NA 8H Outros Int','NA 8H Outros Int','NA 8H Outros Int','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"N.A.8h Outros Int"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_8HROI',aHelpPor,aHelpEng,aHelpSpa,.T.)
                   
Aadd(aSX3,{'VQ3','22','VQ3_24HRI','N',7,,'NA 24h Interno','NA 24h Interno','NA 24h Interno','NA 24h Interno','NA 24h Interno','NA 24h Interno','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"N.A. 24h Interno"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_24HRI',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','23','VQ3_VDPERI','N',7,,'Vda.Perd.Int.','Vda.Perd.Int.','Vda.Perd.Int.','Vda.Perd.Int.','Vda.Perd.Int.','Vda.Perd.Int.','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Total Vda.Per.Interno"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_VDPERI',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','24','VQ3_DEVBAL','N',15,4,'Devolução Balcão','Devolução Balcão','Devolução Balcão','Devolução Balcão','Devolução Balcão','Devolução Balcão','@E 9,999,999,999.9999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Total de Devoluções Bal"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_DEVBAL',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','25','VQ3_DEVOFI','N',15,4,'Devolução Oficina','Devolução Oficina','Devolução Oficina','Devolução Oficina','Devolução Oficina','Devolução Oficina','@E 9,999,999,999.9999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Total de Devoluções Ofi"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_DEVOFI',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','26','VQ3_DEVINT','N',15,4,'Devolução Inteno','Devolução Inteno','Devolução Inteno','Devolução Inteno','Devolução Inteno','Devolução Inteno','@E 9,999,999,999.9999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Total de Devoluções Int"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_DEVINT',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','27','VQ3_VALINV','N',15,4,'Valor Inventário','Valor Inventário','Valor Inventário','Valor Inventário','Valor Inventário','Valor Inventário','@E 9,999,999,999.9999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Valor de Inventário no Mês"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_VALINV',aHelpPor,aHelpEng,aHelpSpa,.T.)
                    
Aadd(aSX3,{'VQ3','28','VQ3_CUSBAL','N',15,4,'Custo Balcão','Custo Balcão','Custo Balcão','Custo Balcão','Custo Balcão','Custo Balcão','@E 9,999,999,999.9999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Total de Custo Bal"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_CUSBAL',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','29','VQ3_CUSOFI','N',15,4,'Custo Oficina','Custo Oficina','Custo Oficina','Custo Oficina','Custo Oficina','Custo Oficina','@E 9,999,999,999.9999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Total de Custo Ofi"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_CUSOFI',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','30','VQ3_CUSFAB','N',15,4,'Custo Fabrica','Custo Fabrica','Custo Fabrica','Custo Fabrica','Custo Fabrica','Custo Fabrica','@E 9,999,999,999.9999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Total de Custo Fab"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_CUSFAB',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','31','VQ3_CUSDEV','N',15,4,'Custo Devolução','Custo Devolução','Custo Devolução','Custo Devolução','Custo Devolução','Custo Devolução','@E 9,999,999,999.9999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Total de Custo Dev"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_CUSDEV',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','32','VQ3_TOTBAL','N',15,4,'Total Balcão','Total Balcão','Total Balcão','Total Balcão','Total Balcão','Total Balcão','@E 9,999,999,999.9999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Total de Venda Bal"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_TOTBAL',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','33','VQ3_TOTOFI','N',15,4,'Total Oficina','Total Oficina','Total Oficina','Total Oficina','Total Oficina','Total Oficina','@E 9,999,999,999.9999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Total de Venda Ofi"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_TOTOFI',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','34','VQ3_TOTINT','N',15,4,'Total Interno','Total Interno','Total Interno','Total Interno','Total Interno','Total Interno','@E 9,999,999,999.9999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Total de Venda Int"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_TOTINT',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','35','VQ3_TOTFAB','N',15,4,'Total Fabrica','Total Fabrica','Total Fabrica','Total Fabrica','Total Fabrica','Total Fabrica','@E 9,999,999,999.9999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Total de Vda. Fab"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_TOTFAB',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','36','VQ3_DULTVD','D',8,0,'Data Ult.Venda','Data Ult.Venda','Data Ult.Venda','Data Ult.Venda','Data Ult.Venda','Data Ult.Venda',' ',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Data Última Venda"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_DULTVD',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','37','VQ3_LOCAL','C',2,0,'Armazem JD','Armazem JD','Armazem JD','Armazem JD','Armazem JD','Armazem JD','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Código do Armazém JD"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_LOCAL',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','38','VQ3_TIPLOC','C',1,0,'Tipo Arm.JD','Tipo Arm.JD','Tipo Arm.JD','Tipo Arm.JD','Tipo Arm.JD','Tipo Arm.JD','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Tipo do Armazém JD"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_TIPLOC',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','39','VQ3_STOCK','C',1,0,'Peça Estocada?','Peça Estocada?','Peça Estocada?','Peça Estocada?','Peça Estocada?','Peça Estocada?','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe se a peça é estocada"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_STOCK',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','40','VQ3_VDAB','N',7,,'Vendas Balcao','Vendas Balcao','Vendas Balcao','Vendas Balcao','Vendas Balcao','Vendas Balcao','@E 9999999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Total Vendas Balcão"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_VDAB',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','41','VQ3_VDAO','N',7,,'Vendas Oficina','Vendas Oficina','Vendas Oficina','Vendas Oficina','Vendas Oficina','Vendas Oficina','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Total Vendas Oficina"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_VDAO',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','42','VQ3_CRICOD','C',2,,'Cod Critic.','Cod Critic.','Cod Critic.','Codigo Crítico','Codigo Crítico','Codigo Crítico','@!','NaoVazio()',X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R','N',,,,,,,,,'1','S',,,'N','N','N',})
aHelpPor :=	{"Código Crítico"}
aHelpSpa :=	{"Código Crítico"}
aHelpEng :=	{"Código Crítico"}
PutHelp("PVQ3_CRICOD",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','17','VQ3_HIPERB','N',7,,'Hit.Perd.Bal','Hit.Perd.Bal','Hit.Perd.Bal','Hit.Perd.Bal.','Hit.Perd.Bal.','Hit.Perd.Bal','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Hits Perdidos Balcão"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_HIPERB',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','17','VQ3_HIPERO','N',7,,'Hit.Perd.Ofi','Hit.Perd.Ofi','Hit.Perd.Ofi','Hit.Perd.Ofi.','Hit.Perd.Ofi.','Hit.Perd.Ofi.','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Hits Perdidos Oficina"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_HIPERO',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','17','VQ3_HIPERI','N',7,,'Hit.Perd.Int','Hit.Perd.Int','Hit.Perd.Int','Hit.Perd.Int.','Hit.Perd.Int.','Hit.Perd.Int.','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Hits Perdidos Interno"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_HIPERI',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','42','VQ3_VDAI','N',7,,'Vendas Int.','Vendas Int.','Vendas Int.','Vendas Interno','Vendas Interno','Vendas Interno','@E 9999999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Vendas Interno"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_VDAI',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','34','VQ3_TOTBAN','N',15,4,'Total Bal.N','Total Bal.N','Total Bal.N','Total Balcão N','Total Balcão N','Total Balcão N','@E 9,999,999,999.9999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Total balcão sem demanda"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_TOTBAN',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','30','VQ3_CUSBAN','N',15,4,'Custo Bal.N','Custo Bal.N','Custo Bal.N','Custo Bal.N','Custo Balcão','Custo Balcão','@E 9,999,999,999.9999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Custo Balcão sem demanda"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_CUSBAN',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','42','VQ3_VDABN','N',7,,'Vendas Bal.N','Vendas Bal.N','Vendas Bal.N','Vendas Balcão.N','Vendas Balcão.N','Vendas Balcão','@E 9999999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Vda Balcão sem demanda"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_VDABN',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','34','VQ3_TOTOFN','N',15,4,'Total Ofi.N','Total Ofi.N','Total Ofi.N','Total Balcão.N','Total Balcão.N','Total Balcão.N','@E 9,999,999,999.9999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Total oficina sem demanda"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_TOTOFN',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','30','VQ3_CUSOFN','N',15,4,'Custo Ofi.N','Custo Ofi.N','Custo Ofi.N','Custo Ofi.N','Custo Ofi.N','Custo Ofi.N','@E 9,999,999,999.9999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Custo Oficina sem Demanda"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_CUSOFN',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','42','VQ3_VDAON','N',7,,'Vendas Ofi.N','Vendas Ofi.N','Vendas Ofi.N','Vendas Oficina N','Vendas Oficina N','Vendas Oficina N','@E 9999999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Venda Oficina sem Demanda"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_VDAON',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','43','VQ3_HITSBN','N',7,,'Hits Bal.N','Vendas Bal.N','Vendas Bal.N','Vendas Balcão N','Vendas Balcão N','Vendas Balcão N','@E 9999999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Hits Balcão sem Demanda"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_HITSBN',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','44','VQ3_HITSON','N',7,,'Hits Ofi.N','Hits Ofi.N','Hits Ofi.N','Hits Oficina N','Hits Oficina N','Hits Oficina N','@E 9999999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Hits Oficina sem Demanda"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_HITSON',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','45','VQ3_IMEDBN','N',7,,'Imed.Bal.N','Imed.Bal.N','Imed.Bal.N','NA Imed. Balcão N','NA Imed. Balcão N','NA Imed. Balcão N','@E 9999999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"NA Balcão sem Demanda"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_IMEDBN',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','46','VQ3_IMEDON','N',7,,'Imed.Ofi.N','Imed.Ofi.N','Imed.Ofi.N','Imed.Oficina N','Imed.Oficina N','Imed.Oficina N','@E 9999999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"NA Oficina sem Demanda"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_IMEDON',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ3','ZZ','VQ3_PROCES','C',1,,'Processado','Processado','Processado','Processado','Processado','Processado','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','V','R',,,'S=Sim;N=Não',,,,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Registro Processado?"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_PROCES',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'SBZ','50','BZ_PRIENT','D',8,,'Prim.Entrada','Prim.Entrada','Prim.Entrada','Data 1a.Entrada','Data 1a.Entrada','Data da Prim.Entrada','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','A',,,,,,,,,,,,'S',,,'N','N',,})
aHelpPor :=	{"Data da primeira entrada"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PBZ_PRIENT',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'SFJ','11','FJ_TIPPED','C',2,,'Tp.Pedido','Tp.Pedido','Tp.Pedido','Tipo de Pedido','Tipo de Pedido','Tipo de Pedido','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','A',,,,,,,,,,,,'S',,,'N','N',,})
aHelpPor :=	{"Tipo de Pedido"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PFJ_TIPPED',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'SFJ','12','FJ_ORIPED','C',1,,'Ori.Pedido','Ori.Pedido','Ori.Pedido','Origem do Pedido','Origem do Pedido','Origem do Pedido','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','A',,,,'1=DPMORD;2=DPMXFER;0=Outros',,,,,,,,'S',,,'N','N',,})
aHelpPor :=	{"Origem do Pedido"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PFJ_ORIPED',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'SBZ','20','BZ_ULTVDA','D',8,,'Ult.Venda','Ult.Venda','Ult.Venda','Data da Ult.Venda','Data da Ult.Venda','Data da Ult.Venda','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','A',,,,,,,,,,,,'S',,,'N','N',,})
aHelpPor :=	{"Data da Última Venda"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PBZ_ULTVDA',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'SB5','20','B5_ULTVDA','D',8,,'Ult.Venda','Ult.Venda','Ult.Venda','Data da Ult.Venda','Data da Ult.Venda','Data da Ult.Venda','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','A',,,,,,,,,,,,'S',,,'N','N',,})
aHelpPor :=	{"Data da Última Venda"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PB5_ULTVDA',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VOO','ZZ','VOO_FLGNAT','C',1,,'Flag Niv Ate','Flag Niv Ate','Flag Niv Ate','Flag do Nivel de Atendime','Flag do Nivel de Atendime','Flag do Nivel de Atendime','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','V','R',,,'0=Não Lido;1=Lido',,,,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Registro Processado?"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVOO_FLGNAT',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'SD2','ZZ','D2_FLGNAT','C',1,,'Flag Niv Ate','Flag Niv Ate','Flag Niv Ate','Flag do Nivel de Atendime','Flag do Nivel de Atendime','Flag do Nivel de Atendime','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','V','R',,,'0=Não Lido;1=Lido',,,,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Registro Processado?"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PD2_FLGNAT',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'SD1','ZZ','D1_FLGNAT','C',1,,'Flag Niv Ate','Flag Niv Ate','Flag Niv Ate','Flag do Nivel de Atendime','Flag do Nivel de Atendime','Flag do Nivel de Atendime','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','V','R',,,'0=Não Lido;1=Lido',,,,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Registro Processado?"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PD1_FLGNAT',aHelpPor,aHelpEng,aHelpSpa,.T.)


Aadd(aSX3,{'VQ3','ZZ','VQ3_TIPREG','C',1,,'Flag Tipo','Flag Tipo','Flag Tipo','Flag Tipo','Flag Tipo','Flag Tipo','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','V','R',,,'C=Carga;N=Normal',,,,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Flag Tipo de registro"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ3_TIPREG',aHelpPor,aHelpEng,aHelpSpa,.T.)


Aadd(aSX3,{'VQ5','01','VQ5_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S',,,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ5_FILIAL',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ5','02','VQ5_CODIGO','C',6,,'Código','Código','Código','Código','Código','Código','999999',' ',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Código Interno Sequencial"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ5_CODIGO',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ5','03','VQ5_TIPO','C',2,,'Tipo Ext.','Tipo Ext.','Tipo Ext.','Tipo Extração','Tipo Extração','Tipo Extração','@!',' ',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Tipo de Extração"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ5_TIPO',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ5','04','VQ5_DIA','C',1,,'Dia Semana','Dia Semana','Dia Semana','Dia Semana','Dia Semana','Dia Semana','@!',' ',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Dia da Semana"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ5_DIA',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ5','05','VQ5_HORA','C',8,,'Hr.Extração','Hr.Extração','Hr.Extração','Hr.Extração','Hr.Extração','Hr.Extração','@!',' ',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Hora da Extração"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ5_HORA',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ5','06','VQ5_DIAULT','D',8,,'Ult.Extração','Ult.Extração','Ult.Extração','Ult.Extração','Ult.Extração','Ult.Extração','@D',' ',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Dia Ultima Extração"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ5_DIAULT',aHelpPor,aHelpEng,aHelpSpa,.T.)


Aadd(aSX3,{'VQ6','01','VQ6_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S',,,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ6_FILIAL',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ6','02','VQ6_CODIGO','C',6,,'Código','Código','Código','Código','Código','Código','999999',' ',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Código Interno Sequencial"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ6_CODIGO',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ6','03','VQ6_TIPO','C',12,,'Tipo Ext.','Tipo Ext.','Tipo Ext.','Tipo Extração','Tipo Extração','Tipo Extração','@!',' ',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Tipo de Extração"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ6_TIPO',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ6','04','VQ6_DATA','D',8,,"Data Ocorrência","Data Ocorrência","Data Ocorrência","Data Ocorrência","Data Ocorrência","Data Ocorrência",'',' ',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Data Ocorrência"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ6_DATA',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ6','05','VQ6_HORA','C',5,,'Hr.Extração','Hr.Extração','Hr.Extração','Hr.Extração','Hr.Extração','Hr.Extração','@!',' ',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Hora da Extração"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ6_HORA',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ6','06','VQ6_OBS','C',250,,'Observação','Observação','Observação','Observação','Observação','Observação','@!',' ',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Observação"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp('PVQ6_OBS',aHelpPor,aHelpEng,aHelpSpa,.T.)

/* 004583 Mensagens  */
Aadd(aSX3,{'VAI','ZZ','VAI_ADMDPM', 'C', 1,0,'Adm DPM?','Adm DPM?','Adm DPM?','Administra DPM?','Administra DPM?','Administra DPM?',,,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N',,,,,"0=Não;1=Sim",,,,,,,'2','S',,,'N','N','N',})
aHelpPor :=	{"Receberá mensagens relacionadas."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVAI_ADMDPM",aHelpPor,aHelpEng,aHelpSpa,.T.)

dbSelectArea('SX3')
dbSetOrder(2)
dbSeek("VS3_SEQUEN")

/* 004171 backorder */
Aadd(aSX3,{'VE6','ZZ','VE6_ITEORC', SX3->X3_TIPO, SX3->X3_TAMANHO,SX3->X3_DECIMAL,'Item Orc.','Item Orc.','Item Orc.','Item Orc.','Item Orc.','Item Orc.',SX3->X3_PICTURE,,SX3->X3_USADO,"",,1,X3_NAOOBRIGAT,,,,'N',,,,,,,,,,,SX3->X3_GRPSXG,,'S',,,'N','N','N',})
aHelpPor :=	{"Item do orcamento(VS3) BackOrder."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVE6_ITEORC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VAI','ZZ','VAI_CANCBO', 'C', 1,0,'Cancela BO?','Cancela BO?','Cancela BO?','Cancela BackOrder?','Cancela BackOrder?','Cancela BackOrder?',,,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N',,,,,"0=Não;1=Sim",,,,,,,'2','S',,,'N','N','N',})
aHelpPor :=	{"Pode cancelar pedidos?"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVAI_CANCBO",aHelpPor,aHelpEng,aHelpSpa,.T.)

/* 004758 */
Aadd(aSX3,{'SC7','ZZ','C7_DDATCRI','D',8,,'Data Criado','Data Criado','Data Criado','Data Criado','Data Criado','Data Criado','@D',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','R','R',,,,,,,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Dt criação por DPMORD"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PC7_DDATCRI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'SC7','ZZ','C7_DDATALT','D',8,,'Data Alter.','Data Alter.','Data Alter.','Data Alter.','Data Alter.','Data Alter.','@D',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','R','R',,,,,,,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Dt alterado por DPMORD"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PC7_DDATALT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'SC7','ZZ','C7_DLINORI','C',17,,'Linha Or.','Linha Or.','Linha Or.','Linha Original','Linha Original','Linha Original',"@!",,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','R','R',,,,,,,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Linha original no DPMORD"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PC7_DLINORI",aHelpPor,aHelpEng,aHelpSpa,.T.)

/* 004586 004135 */
Aadd(aSX3,{'V09','ZZ','V09_DEMDPM', 'C', 1,0,'Demanda DPM','Demanda DPM','Demanda DPM','Conf. da Demanda do DPM','Conf. da Demanda do DPM','Conf. da Demanda do DPM',,,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,"1=Considerar;2=Recompra;3=Especial;4=Não Cons.",,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Configuração da demanda usada no DPM."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PV09_DEMDPM",aHelpPor,aHelpEng,aHelpSpa,.T.)

cSizeFil := FWSizeFilial()
Aadd(aSX3,{'VQL','01','VQL_FILIAL','C',cSizeFil,,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'N',,,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor := {"Informe aqui a Filial."}
aHelpSpa := aHelpEng := aHelpPor
PutHelp("PVQL_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQL','02','VQL_CODIGO','C', 6,0,'Codigo','Codigo','Codigo','Codigo','Codigo','Codigo',,,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Chave unica."}
aHelpSpa := aHelpEng := aHelpPor
PutHelp("PVQL_CODIGO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQL','03','VQL_CODVQL','C', 6,0,'Codigo VQL','Codigo VQL','Codigo VQL','Codigo VQL','Codigo VQL','Codigo VQL',,,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Chave de relacao com outro log"}
aHelpSpa := aHelpEng := aHelpPor
PutHelp("PVQL_CODVQL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQL','04','VQL_AGROUP','C', 15,0,'Agrupador','Agrupador','Agrupador','Agrupador','Agrupador','Agrupador',,,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Digite o agrupador."}
aHelpSpa := aHelpEng := aHelpPor
PutHelp("PVQL_AGROUP",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQL','05','VQL_TIPO'  ,'C', 15,0,'Tipo','Tipo','Tipo','Tipo','Tipo','Tipo',,,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Digite o tipo."}
aHelpSpa := aHelpEng := aHelpPor
PutHelp("PVQL_TIPO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQL','06','VQL_DADOS' ,'C',240,0,'Dados','Dados','Dados','Dados','Dados','Dados',,,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Dados genericos."}
aHelpSpa := aHelpEng := aHelpPor
PutHelp("PVQL_DADOS",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQL','07','VQL_FILORI','C',cSizeFil,0,'Filial Orig.','Filial Orig.','Filial Orig.','Filial Orig.','Filial Orig.','Filial Orig.',,,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor := {"Filial origem registro."}
aHelpSpa := aHelpEng := aHelpPor
PutHelp("PVQL_FILORI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQL','08','VQL_DATAI' ,'D',  8,0,'Dt. Inicio','Dt. Inicio','Dt. Inicio','Dt. Inicio','Dt. Inicio','Dt. Inicio',,,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Data inicial."}
aHelpSpa := aHelpEng := aHelpPor
PutHelp("PVQL_DATAI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQL','09','VQL_HORAI' ,'N',  4,0,'Hr. Inicio','Hr. Inicio','Hr. Inicio','Hr. Inicio','Hr. Inicio','Hr. Inicio','@E 9999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Hora de inicio."}
aHelpSpa := aHelpEng := aHelpPor
PutHelp("PVQL_HORAI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQL','10','VQL_DATAF' ,'D',  8,0,'Dt. Final','Dt. Final','Dt. Final','Dt. Final','Dt. Final','Dt. Final',,,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Data Final."}
aHelpSpa := aHelpEng := aHelpPor
PutHelp("PVQL_DATAF",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQL','11','VQL_HORAF' ,'N',  4,0,'Tipo','Tipo','Tipo','Tipo','Tipo','Tipo','@E 9999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Hora Inicial."}
aHelpSpa := aHelpEng := aHelpPor
PutHelp("PVQL_HORAF",aHelpPor,aHelpEng,aHelpSpa,.T.)


Aadd(aSX3,{'VQG','01','VQG_FILIAL','C',2,,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S',,,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQG_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQG','02','VQG_PRODUT','C',15,,'Produto','Producto','Product','Produto','Producto','Product','@!','vazio() .and. existcpo("SB1")',X3_USADO_EMUSO,,'SB1',1,X3_RESER,,,,'S',,,,,,,,,,,'030',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Produto."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQG_PRODUT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQG','03','VQG_ANO','C',4,,'Ano','Ano','Year','Ano','Ano','Year','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Ano."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQG_ANO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQG','04','VQG_MES','C',2,,'Mes','Mes','Month','Mes','Mes','Month','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Mês."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQG_MES",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQG','05','VQG_VDABAL','N',7,,'Vendas Balca','Vendas Balca','Vendas Balca','Vendas Balcao','Vendas Balcao','Vendas Balcao','@E 9999999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Venda Balcão."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQG_VDABAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQG','06','VQG_HITBAL','N',7,,'Hits Balcao','Hits Balcao','Hits Balcao','Hits Balcao','Hits Balcao','Hits Balcao','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Hits Balcão"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQG_HITBAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQG','07','VQG_VPEBAL','N',7,,'Vda.Perd.Bal','Vda.Perd.Bal','Vda.Perd.Bal','Vda.Perd.Balcao','Vda.Perd.Balcao','Vda.Perd.Balcao','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Venda Perdida Balcão"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQG_VPEBAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQG','08','VQG_HPEBAL','N',7,,'Hit.Perd.Bal','Hit.Perd.Bal','Hit.Perd.Bal','Hit.Perd.Bal.','Hit.Perd.Bal.','Hit.Perd.Bal','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Hits Perdidos Balcão"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQG_HPEBAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQG','09','VQG_VDAOFI','N',7,,'Vendas Ofici','Vendas Ofici','Vendas Ofici','Vendas Oficina','Vendas Oficina','Vendas Oficina','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Total Vendas Oficina"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQG_VDAOFI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQG','10','VQG_HITOFI','N',7,,'Hits Oficina','Hits Oficina','Hits Oficina','Hits Oficina','Hits Oficina','Hits Oficina','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Hits Oficina"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQG_HITOFI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQG','11','VQG_VPROFI','N',7,,'Vda.Perd.Ofi','Vda.Perd.Ofi','Vda.Perd.Ofi','Vda.Perd.Ofi.','Vda.Perd.Ofi.','Vda.Perd.Ofi.','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Venda Perdida Oficina"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQG_VPROFI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQG','12','VQG_HPEOFI','N',7,,'Hit.Perd.Ofi','Hit.Perd.Ofi','Hit.Perd.Ofi','Hit.Perd.Ofi.','Hit.Perd.Ofi.','Hit.Perd.Ofi.','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Hits Perdidos Oficina"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQG_HPEOFI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQG','13','VQG_VDAINT','N',7,,'Vendas Ofici','Vendas Ofici','Vendas Ofici','Vendas Oficina','Vendas Oficina','Vendas Oficina','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Venda Interno"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQG_VDAINT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQG','14','VQG_HITINT','N',7,,'Hits Interno','Hits Interno','Hits Interno','Hits Interno','Hits Interno','Hits Interno','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Hits Interno"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQG_HITINT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQG','15','VQG_VPEINT','N',7,,'Vda.Perd.Int','Vda.Perd.Int','Vda.Perd.Int','Vda.Perd.Int.','Vda.Perd.Int.','Vda.Perd.Int.','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Venda Perdida Interno"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQG_VPEINT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQG','16','VQG_HPEINT','N',7,,'Hit.Perd.Ofi','Hit.Perd.Ofi','Hit.Perd.Ofi','Hit.Perd.Ofi.','Hit.Perd.Ofi.','Hit.Perd.Ofi.','@E 9,999,999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Hits Perdidos Interno"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQG_HPEINT",aHelpPor,aHelpEng,aHelpSpa,.T.)


Aadd(aSX3,{'VQH','01','VQH_FILIAL','C',2,,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S',,,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Digita e Filial"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQH_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)


Aadd(aSX3,{'VQH','02','VQH_NUMORC','C',8,,'Nro Orcam/o','N¦Presupuest','Budget Nr.','Numero do Orcamento','Numero de Presupuesto','Budget Number','@E 99999999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Número do Orçamento"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQH_NUMORC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQH','03','VQH_PRODUT','C',15,,'Produto','Producto','Product','Produto','Producto','Product','@!',,X3_USADO_EMUSO,,'SB1',1,X3_RESER,,,,'S',,,,,,,,,,,'030',,'S',,,'N','N','N',})
aHelpPor :=	{"Código do Produto"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQH_PRODUT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQH','04','VQH_QUANT','N',10,4,'Qtd Requisit','Ctd Solicita','Amt. Request','Qtde Requisitada','Cantidad Solicitada','Amt. Requested','@E 99999.9999',,X3_USADO_EMUSO,,,1,X3_RESER,,'S',,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Quantidade"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQH_QUANT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'SB5','99','B5_DTADDED','D',8,0,'Dt.Prim.Carga','Dt.Prim.Carga','Dt.Prim.Carga','Dt.Prim.Carga','Dt.Prim.Carga','Dt.Prim.Carga','',,X3_USADO_EMUSO,,,1,X3_RESER,,,'U','S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Data da Primeira Carga"}
aHelpSpa :=	{"Data da Primeira Carga"}
aHelpEng :=	{"Data da Primeira Carga"}
PutHelp("PB5_DTADDED",aHelpPor,aHelpEng,aHelpSpa,.T.) 

Aadd(aSX3,{'SB1','99','B1_GROUPC','C',20,,'Group Code','Group Code','Group Code','Dealer Group Code','Dealer Group Code','Dealer Group Code','@!',' ',X3_USADO_EMUSO,,,1,X3_RESER,,,'U','N','A','R','N',,,,,,,,,'1','S',,,'N','N','N',})
aHelpPor :=	{"Dealer G.Code"}
aHelpSpa :=	{"Dealer G.Code"}
aHelpEng :=	{"Dealer G.Code"}
PutHelp("PB1_GROUPC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'SFJ',,'FJ_TIPGER',,,,,,,,,,,'Pertence("123")',,,,,,,,,,,,,,'1=Solicitacao;2=Pedido;3=Transferencia',,,,,,,,'S',,,'N','N','N',})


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