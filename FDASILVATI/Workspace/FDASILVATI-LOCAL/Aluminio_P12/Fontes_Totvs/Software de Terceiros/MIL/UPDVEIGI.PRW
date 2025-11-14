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
±±³ Funcao   ³ UPDVEIGI ³ Autor ³ Andre Luis Almeida    ³ Data ³ 26/03/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ CI / FNC ³ 003568 - IMPLEMENTACAO DA ROTINA PEDIDO MAQUINAS JD        ³±±
±±³Descricao ³ Update geral para Pedidos/Incentivos JD                    ³±±
±±³          ³ Engloba todos os updates antigos                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ VERSAO   ³ 11                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UPDVEIGI()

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

			// Folder de Cadastro
			oAtuTotal:cCaption := STR0031 +"SXB" // "Atualizando o arquivo "
			cTexto += UpdAtuSXB()
			oMtTotal:Set(++nAtuTotal)

			// Tabelas genericas
			oAtuTotal:cCaption := STR0031 +"SX5" // "Atualizando o arquivo "
			cTexto += UpdAtuSX5()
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


////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////

cVV1Mod1 := "E"
cVV1Mod2 := "E"
cVV1Mod3 := "E"
dbSelectArea("SX2")
dbSetOrder(1)
If dbSeek("VV1") // Utilizar o mesmo MODO do VV1
	cVV1Mod1 := SX2->X2_MODO
	cVV1Mod2 := SX2->X2_MODOUN
	cVV1Mod3 := SX2->X2_MODOEMP
EndIf
Aadd(aSX2,{'VQ0','','VQ0990','Pedido de Veiculos','Pedido de Veiculos','Pedido de Veiculos','',cVV1Mod1,cVV1Mod2,cVV1Mod3,0,'','VQ0_FILIAL+VQ0_CODIGO+VQ0_CHAINT','S',11,''})

////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////

Aadd(aSX2,{'VQ1','','VQ1990','Incentivos de Ped. de Veiculos','Incentivos de Ped. de Veiculos','Incentivos de Ped. de Veiculos','','C','E','E',0,'','VQ1_FILIAL+VQ1_CODIGO+VQ1_SEQUEN','S',11,''})
Aadd(aSX2,{'VQ4','','VQ4990','Hist Env/Rec NFs Incentivos','Hist Env/Rec NFs Incentivos','Hist Env/Rec NFs Incentivos','','C','E','E',0,'','VQ4_FILIAL+VQ4_CODIGO','S',11,''})

////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////

Aadd(aSX2,{'VQC','','VQC990','Agrupador de Configuração do Veiculo','Agrupador de Configuração do Veiculo','Agrupador de Configuração do Veiculo','',cVV1Mod1,cVV1Mod2,cVV1Mod3,0,'','VQC_FILIAL+VQC_CODIGO','S',11,''})
Aadd(aSX2,{'VQD','','VQD990','Itens do Agrupador de Configuração do Veiculo','Itens do Agrupador de Configuração do Veiculo','Itens do Agrupador de Configuração do Veiculo','',cVV1Mod1,cVV1Mod2,cVV1Mod3,0,'','VQD_FILIAL+VQD_CODIGO','S',11,''})
Aadd(aSX2,{'VQE','','VQE990','Configuração do Veiculo','Configuração do Veiculo','Configuração do Veiculo','',cVV1Mod1,cVV1Mod2,cVV1Mod3,0,'','VQE_FILIAL+VQE_CODIGO','S',11,''})

////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////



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

////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////

Aadd(aSIX,{'VQ0','1','VQ0_FILIAL+VQ0_CODIGO+VQ0_CHAINT','Código + Chassi Interno','Código + Chassi Interno','Código + Chassi Interno','S','','','N'})
Aadd(aSIX,{'VQ0','2','VQ0_FILIAL+VQ0_NUMPED+VQ0_CHAINT','Nro Pedido + Chassi Interno','Nro Pedido + Chassi Interno','Nro Pedido + Chassi Interno','S','','','S'})
Aadd(aSIX,{'VQ0','3','VQ0_FILIAL+VQ0_CHAINT','Chassi Interno','Chassi Interno','Chassi Interno','S','','','S'})

////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////

Aadd(aSIX,{'VQ1','1','VQ1_FILIAL+VQ1_CODIGO+VQ1_SEQUEN','Filial + Código Interno + Sequência','Filial + Código Interno + Sequência','Filial + Código Interno + Sequência','S','','','S'})
Aadd(aSIX,{'VQ4','1','VQ4_FILIAL+VQ4_NUMPED','Filial + Nro Pedido','Filial + Nro Pedido','Filial + Nro Pedido','S','','','S'})

////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////

Aadd(aSIX,{'VQC','1','VQC_FILIAL+VQC_CODIGO','Codigo VQC','Codigo VQC','Codigo VQC','S','','','S'})
Aadd(aSIX,{'VQC','2','VQC_FILIAL+VQC_DESCRI','Descrição','Descrição','Descrição','S','','','S'})
Aadd(aSIX,{'VQD','1','VQD_FILIAL+VQD_CODIGO','Codigo VQD','Codigo VQD','Codigo VQD','S','','','S'})
Aadd(aSIX,{'VQD','2','VQD_FILIAL+VQD_CODVQC','Codigo VQC','Codigo VQC','Codigo VQC','S','','','S'})
Aadd(aSIX,{'VQD','3','VQD_FILIAL+VQD_DESCRI','Descrição','Descrição','Descrição','S','','','S'})
Aadd(aSIX,{'VQE','1','VQE_FILIAL+VQE_CHAINT','Chassi','Chassi','Chassi','S','','','S'})

////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////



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


////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////

Aadd(aSX3,{'VQ0','01','VQ0_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'N',,,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	{"Informe aqui a Filial."}
aHelpEng :=	{"Informe aqui a Filial "}
PutHelp("PVQ0_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','02','VQ0_CODIGO','C',8,0,'Código','Código','Código','Código','Código','Código','@!','',X3_USADO_EMUSO,'',,1,X3_RESER,,,,'N','V','R','  ',,'','','',,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe o Código."}
aHelpSpa :=	{"Informe o Código."}
aHelpEng :=	{"Informe o Código."}
PutHelp("PVQ0_CODIGO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','03','VQ0_NUMPED','C',10,0,'Nro.Pedido','Nro.Pedido','Nro.Pedido','Nro. do Pedido','Nro. do Pedido','Nro. do Pedido','@!','',X3_USADO_EMUSO,'',,1,X3_RESER,,,,'S','A','R','  ',,'','','',,'Inclui',,,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe o Número do Pedido."}
aHelpSpa :=	{"Informe o Número do Pedido."}
aHelpEng :=	{"Informe o Número do Pedido."}
PutHelp("PVQ0_NUMPED",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','04','VQ0_DATPED','D',8,0,'Dt.Pedido','Dt.Pedido','Dt.Pedido','Data do Pedido','Data do Pedido','Data do Pedido','','',X3_USADO_EMUSO,'',,1,X3_RESER,,,,'N','A','R','  ',,'','','',,'Inclui',,,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe a Data do Pedido."}
aHelpSpa :=	{"Informe a Data do Pedido."}
aHelpEng :=	{"Informe a Data do Pedido."}
PutHelp("PVQ0_DATPED",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','05','VQ0_DATCON','D',8,0,'Dt.Confirmac','Dt.Confirmac','Dt.Confirmac','Data confirmação Pedido','Data confirmação Pedido','Data confirmação Pedido','','',X3_USADO_EMUSO,'',,1,X3_RESER,,,,'N','A','R','  ',,'','','',,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe a Data de confirmação do Pedido."}
aHelpSpa :=	{"Informe a Data de confirmação do Pedido."}
aHelpEng :=	{"Informe a Data de confirmação do Pedido."}
PutHelp("PVQ0_DATCON",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','06','VQ0_DATPRE','D',8,0,'Dt.Previsão','Dt.Previsão','Dt.Previsão','Data de Previsão','Data de Previsão','Data de Previsão','','',X3_USADO_EMUSO,'',,1,X3_RESER,,,,'N','A','R','  ',,'','','',,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe a Data de previsão."}
aHelpSpa :=	{"Informe a Data de previsão."}
aHelpEng :=	{"Informe a Data de previsão."}
PutHelp("PVQ0_DATPRE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','07','VQ0_CHAINT','C',6,0,'ChaInt','ChaInt','ChaInt','ChaInt','ChaInt','ChaInt','@!','',X3_USADO_EMUSO,'',,1,X3_RESER,,,,'S','V','R','  ',,'','','',,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe o CHAINT do Veiculo."}
aHelpSpa :=	{"Informe o CHAINT do Veiculo."}
aHelpEng :=	{"Informe o CHAINT do Veiculo."}
PutHelp("PVQ0_CHAINT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','08','VQ0_CHASSI','C',25,0,'Chassi','Chassi','Chassi','Chassi','Chassi','Chassi','@!','',X3_USADO_EMUSO,'Posicione("VV1",1,xFilial("VV1")+VQ0->VQ0_CHAINT,"VV1_CHASSI")',,1,X3_RESER,,,,'S','A','V',,,'','','',,'VX050ALTCHA()','Posicione("VV1",1,xFilial("VV1")+VQ0->VQ0_CHAINT,"VV1_CHASSI")',,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe o CHASSI do Veiculo."}
aHelpSpa :=	{"Informe o CHASSI do Veiculo."}
aHelpEng :=	{"Informe o CHASSI do Veiculo."}
PutHelp("PVQ0_CHASSI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','09','VQ0_CODMAR','C',3,0,'Marca','Marca','Marca','Marca','Marca','Marca','@!','VX050MARCA()',X3_USADO_EMUSO,'','VE1',1,X3_RESER,,,,'S','A','R',,,'','','',,'Inclui','',,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe o Código da Marca do Veiculo."}
aHelpSpa :=	{"Informe o Código da Marca do Veiculo."}
aHelpEng :=	{"Informe o Código da Marca do Veiculo."}
PutHelp("PVQ0_CODMAR",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','10','VQ0_MODVEI','C',30,0,'Modelo','Modelo','Modelo','Modelo do Veiculo','Modelo do Veiculo','Modelo do Veiculo','@!','',X3_USADO_EMUSO,'Posicione("VV1",1,xFilial("VV1")+VQ0->VQ0_CHAINT,"VV1_MODVEI")','MCV',1,X3_RESER,,,,'S','A','V',,,'','','',,'Inclui','Posicione("VV1",1,xFilial("VV1")+VQ0->VQ0_CHAINT,"VV1_MODVEI")',,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe o Modelo do Veiculo."}
aHelpSpa :=	{"Informe o Modelo do Veiculo."}
aHelpEng :=	{"Informe o Modelo do Veiculo."}
PutHelp("PVQ0_MODVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','11','VQ0_DESMOD','C',30,0,'Descr.Modelo','Descr.Modelo','Descr.Modelo','Descrição do Modelo','Descrição do Modelo','Descrição do Modelo','@!','',X3_USADO_EMUSO,'Posicione("VV2",1,xFilial("VV2")+M->VQ0_CODMAR+M->VQ0_MODVEI,"VV2_DESMOD")','',1,X3_RESER,,,,'N','V','V',,,'','','',,'','',,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe a Descrição do Modelo do","Veiculo."}
aHelpSpa :=	{"Informe a Descrição do Modelo do","Veiculo."}
aHelpEng :=	{"Informe a Descrição do Modelo do","Veiculo."}
PutHelp("PVQ0_DESMOD",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','12','VQ0_CORVEI','C',6,0,'Cor','Cor','Cor','Cor do Veiculo','Cor do Veiculo','Cor do Veiculo','@!','',X3_USADO_EMUSO,'Posicione("VV1",1,xFilial("VV1")+VQ0->VQ0_CHAINT,"VV1_CORVEI")','VVC',1,X3_RESER,,,,'S','A','V',,,'','','',,'Inclui','Posicione("VV1",1,xFilial("VV1")+VQ0->VQ0_CHAINT,"VV1_CORVEI")',,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe a Cor do Veiculo."}
aHelpSpa :=	{"Informe a Cor do Veiculo."}
aHelpEng :=	{"Informe a Cor do Veiculo."}
PutHelp("PVQ0_CORVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','13','VQ0_DESCOR','C',20,0,'Descr.Cor','Descr.Cor','Descr.Cor','Descrição da Cor','Descrição da Cor','Descrição da Cor','@!','',X3_USADO_EMUSO,'Posicione("VVC",1,xFilial("VVC")+M->VQ0_CODMAR+M->VQ0_CORVEI,"VVC_DESCRI")','',1,X3_RESER,,,,'N','V','V',,,'','','',,'','',,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe a Descrição da Cor do","Veiculo."}
aHelpSpa :=	{"Informe a Descrição da Cor do","Veiculo."}
aHelpEng :=	{"Informe a Descrição da Cor do","Veiculo."}
PutHelp("PVQ0_DESCOR",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','14','VQ0_QTDVEI','N',4,0,'Qtde','Qtde','Qtde','Qtde','Qtde','Qtde','@E 9999','M->VQ0_QTDVEI > 0',X3_USADO_EMUSO,'',,1,X3_RESER,,,,'N','A','V',,,'','','',,'Inclui','',,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe a Qtde de Veiculos da","mesma Marca/Modelo/Cor."}
aHelpSpa :=	{"Informe a Qtde de Veiculos da","mesma Marca/Modelo/Cor."}
aHelpEng :=	{"Informe a Qtde de Veiculos da","mesma Marca/Modelo/Cor."}
PutHelp("PVQ0_QTDVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)

////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////

cOrdSX3 := "ZZ"
SX3->(DbSetOrder(2))
If SX3->(DbSeek("VQ0_CHAINT"))
	cOrdSX3 := SX3->X3_ORDEM
EndIf
Aadd(aSX3,{'VQ0',cOrdSX3,'VQ0_CHASSI',,,,,,,,,,,,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,'R',,,,,,,,,,,'S',,,'N','N','N',})
If SX3->(DbSeek("VQ0_DESMOD"))
	cOrdSX3 := SX3->X3_ORDEM
EndIf
Aadd(aSX3,{'VQ0',cOrdSX3,'VQ0_MODVEI',,,,,,,,,,,,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,'R',,,,,,,,,,,'S',,,'N','N','N',})
If SX3->(DbSeek("VQ0_DESCOR"))
	cOrdSX3 := SX3->X3_ORDEM
EndIf
Aadd(aSX3,{'VQ0',cOrdSX3,'VQ0_CORVEI',,,,,,,,,,,,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,'R',,,,,,,,,,,'S',,,'N','N','N',})

Aadd(aSX3,{'VQ0','ZZ','VQ0_DATVEN','D',8,,'Vendido em ','Vendido em ','Vendido em ','Vendido em ','Vendido em ','Vendido em ',,,X3_USADO_EMUSO,'dDataBase',,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe a Data da Venda."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ0_DATVEN",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','ZZ','VQ0_DATENT','D',8,,'Entregue em','Entregue em','Entregue em','Entregue em','Entregue em','Entregue em',,,X3_USADO_EMUSO,'dDataBase',,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe a Data da Entrega."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ0_DATENT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','ZZ','VQ0_FILATE','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe a Filial do Atendimento."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ0_FILATE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','ZZ','VQ0_NUMATE','C',10,,'Nro do Atendto','Nro do Atendto','Nro do Atendto','Nro do Atendimento','Nro do Atendimento','Nro do Atendimento','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o Número do Atendimento."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ0_NUMATE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','ZZ','VQ0_FATDIR','C',1,,'Fat.Direto','Fat.Direto','Fat.Direto','Faturamento Direto','Faturamento Direto','Faturamento Direto','@!','PERTENCE("01")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0-Sim;1-Nao',,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe se é um Faturamento Direto."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ0_FATDIR",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','ZZ','VQ0_VALCUS','N',12,2,'Vlr.Custo','Vlr.Custo','Vlr.Custo','Valor Custo','Valor Custo','Valor Custo','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o valor do custo."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ0_VALCUS",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','ZZ','VQ0_VALINI','N',12,2,'Vlr.Inicial','Vlr.Inicial','Vlr.Inicial','Valor Inicial','Valor Inicial','Valor Inicial','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o valor inicial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ0_VALINI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','ZZ','VQ0_DATFDD','D',8,0,'Data FDD','Data FDD','Data FDD','Data FDD','Data FDD','Data FDD','',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe a data FDD."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ0_DATFDD",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','ZZ','VQ0_CONFIG','C',254,0,'Config.Básica','Config.Básica','Config.Basica','Configuração Básica','Configuração Básica','Configuração Básica','',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe a configuração básica."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ0_CONFIG",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','ZZ','VQ0_DESNEG','N',8,2,'% Desc.Negoc.','% Desc.Negoc.','% Desc.Negoc.','% Desconto Negociação','% Desconto Negociação','% Desconto Negociação','@E 99,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o percentual de desconto de ","negociação."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ0_DESNEG",aHelpPor,aHelpEng,aHelpSpa,.T.)

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

Aadd(aSX3,{'VQ1','01','VQ1_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S',,,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o código da Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ1_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ1','02','VQ1_CODIGO','C',8,,'Código','Código','Código','Código','Código','Código','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o código do Pedido."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ1_CODIGO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ1','03','VQ1_SEQUEN','C',3,,'Sequência','Sequência','Sequência','Sequência','Sequência','Sequência','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe a sequência do Pedido."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ1_SEQUEN",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ1','04','VQ1_STATUS','C',1,,'Status','Status','Status','Status','Status','Status','@!','Pertence("1234")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,'1=Gravado;2=A faturar;3=NF gerada;4=Cancelado','1=Gravado;2=A faturar;3=NF gerada;4=Cancelado','1=Gravado;2=A faturar;3=NF gerada;4=Cancelado',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o Status do Bônus."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ1_STATUS",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ1','05','VQ1_CODBON','C',10,,'Código Bônus','Código Bônus','Código Bônus','Código Bônus','Código Bônus','Código Bônus','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',' ',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o código do Bônus."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ1_CODBON",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ1','06','VQ1_VLRINI','N',12,2,'Valor Inicial','Valor Inicial','Valor Inicial','Valor Inicial','Valor Inicial','Valor Inicial','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o Valor Inicial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ1_VLRINI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ1','07','VQ1_DESCON','N',06,2,'Desc Concessão','Desc Concessão','Desc Concessão','Desconto de Concessão','Desconto de Concessão','Desconto de Concessão','@E 999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o Desconto de Concessão."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ1_DESCON",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ1','08','VQ1_DESTRI','N',06,2,'Desc Tributação','Desc Tributação','Desc Tributação','Desconto de Tributação','Desconto de Tributação','Desconto de Tributação','@E 999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o Desconto de Tributação."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ1_DESTRI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ1','09','VQ1_DESCDC','N',06,2,'Desc Condição','Desc Condição','Desc Condição','Desconto de Condição','Desconto de Condição','Desconto de Condição','@E 999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o Desconto de Condição."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ1_DESCDC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ1','10','VQ1_DESTAT','N',06,2,'Desc Tático','Desc Tático','Desc Tático','Desconto Tático','Desconto Tático','Desconto Tático','@E 999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o Desconto Tático."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ1_DESTAT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ1','11','VQ1_VLRBAS','N',12,2,'Valor Base','Valor Base','Valor Base','Valor Base','Valor Base','Valor Base','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o Valor Base."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ1_VLRBAS",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ1','12','VQ1_PERVLR','N',06,2,'% Vlr Base','% Vlr Base','% Vlr Base','% sobre Valor Base','% sobre Valor Base','% sobre Valor Base','@E 999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o % sobre o Valor Base."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ1_PERVLR",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ1','13','VQ1_VLRTOT','N',12,2,'Valor Total','Valor Total','Valor Total','Valor Total','Valor Total','Valor Total','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o Valor Total."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ1_VLRTOT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ1','14','VQ1_PERIMP','N',6,2,'% Prev Impos','% Prev Impos','% Prev Impos','% Previsto Impostos','% Previsto Impostos','% Previsto Impostos','@E 999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o % previsto de Impostos."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ1_PERIMP",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ1','15','VQ1_VLRLIQ','N',12,2,'Vlr Líq Prev','Vlr Líq Prev','Vlr Líq Prev','Vlr Líquido previsto','Valor Líquido previsto','Valor Líquido previsto','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o valor líquido previsto."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ1_VLRLIQ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ1','16','VQ1_FILNFI','C',FWSizeFilial(),,'Filial NF','Filial NF','Filial NF','Filial NF','Filial NF','Filial NF','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R',,,,,,,,,'033',,,,'N','N','N',,})
aHelpPor :=	{"Informe a filial da NF."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ1_FILNFI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ1','17','VQ1_NUMNFI','C',9,,'Nro. NF','Nro. NF','Nro. NF','Nro. NF','Nro. NF','Nro. NF','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R',,,,,,,,,'018',,,,'N','N','N',,})
aHelpPor :=	{"Informe o número da NF."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ1_NUMNFI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ1','18','VQ1_SERNFI','C',3,,'Série NF','Série NF','Série NF','Série NF','Série NF','Série NF','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R',,,,,,,,,'',,,,'N','N','N',,})
aHelpPor :=	{"Informe a serie da NF."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ1_SERNFI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ1','19','VQ1_DATNFI','D',8,0,'Data NF','Data NF','Data NF','Data da NF','Data da NF','Data da NF','',,X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe a data da NF."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ1_DATNFI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ1','20','VQ1_OBSNFC','C',6,0,'Obj-MEMO','Obj-MEMO','Obj-MEMO','Obj-MEMO','Obj-MEMO','Obj-MEMO','',,X3_USADO_NAOUSADO,,,1,X3_RES,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe a observação da NF."}
aHelpSpa :=	aHelpEng :=	aHelpPor
PutHelp("PVQ1_OBSNFC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ1','21','VQ1_OBSNFM','M',47,0,'Obsevação NF','Obsevação NF','Obsevação NF','Obsevação NF','Obsevação NF','Obsevação NF','@!',,X3_USADO_EMUSO,'E_MSMM(VQ1->VQ1_OBSNFC,47)',,1,X3_RESER,,,,'N','A','V',,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe a observação da NF."}
aHelpSpa :=	aHelpEng :=	aHelpPor
PutHelp("PVQ1_OBSNFM",aHelpPor,aHelpEng,aHelpSpa,.T.)

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

Aadd(aSX3,{'VQ4','01','VQ4_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S',,,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o código da Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ4_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ4','02','VQ4_CODIGO','C',8,,'Código','Código','Código','Código','Código','Código','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o código do histórico."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ4_CODIGO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ4','03','VQ4_NUMPED','C',10,,'Nro.Pedido','Nro.Pedido','Nro.Pedido','Nro.Pedido','Nro.Pedido','Nro.Pedido','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o número do pedido."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ4_NUMPED",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ4','04','VQ4_DATREG','D',8,0,'Dt Registro','Dt Registro','Dt Registro','Dt Registro','Dt Registro','Dt Registro','',,X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe a data atual."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ4_DATREG",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ4','05','VQ4_TIPREG','C',1,,'Trans/Recep','Trans/Recep','Trans/Recep','Transmissão/Recepção','Transmissão/Recepção','Transmissão/Recepção','@!','Pertence("12")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,'1=Transmissão;2=Recepção','1=Transmissão;2=Recepção','1=Transmissão;2=Recepção',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o Tipo de Registro. Se é","de Transmissão ou Recepção."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ4_TIPREG",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ4','06','VQ4_TIPNFI','C',1,,'Tipo de NF','Tipo de NF','Tipo de NF','Tipo de NF','Tipo de NF','Tipo de NF','@!','Pertence("123456")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,'1=NF Venda;2=NF Bonus;3=Ok NF Venda;4=Ok NF Bonus;5=Erro NF Venda;6=Erro NF Bonus','1=NF Venda;2=NF Bonus;3=Ok NF Venda;4=Ok NF Bonus;5=Erro NF Venda;6=Erro NF Bonus','1=NF Venda;2=NF Bonus;3=Ok NF Venda;4=Ok NF Bonus;5=Erro NF Venda;6=Erro NF Bonus',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o Tipo de NF."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ4_TIPNFI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ4','07','VQ4_FILNFI','C',FWSizeFilial(),,'Filial NF','Filial NF','Filial NF','Filial NF','Filial NF','Filial NF','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R',,,,,,,,,'033',,,,'N','N','N',,})
aHelpPor :=	{"Informe a filial da NF."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ4_FILNFI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ4','08','VQ4_NUMNFI','C',9,,'Nro. NF','Nro. NF','Nro. NF','Nro. NF','Nro. NF','Nro. NF','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R',,,,,,,,,'018',,,,'N','N','N',,})
aHelpPor :=	{"Informe o número da NF."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ4_NUMNFI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ4','09','VQ4_SERNFI','C',3,,'Série NF','Série NF','Série NF','Série NF','Série NF','Série NF','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R',,,,,,,,,'',,,,'N','N','N',,})
aHelpPor :=	{"Informe a serie da NF."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ4_SERNFI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ4','10','VQ4_VLRTOT','N',12,2,'Valor Total','Valor Total','Valor Total','Valor Total','Valor Total','Valor Total','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o Valor Total."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ4_VLRTOT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ4','11','VQ4_VLRLIQ','N',12,2,'Valor Líquido','Valor Líquido','Valor Líquido','Valor Líquido','Valor Líquido','Valor Líquido','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o Valor Líquido."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ4_VLRLIQ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ4','12','VQ4_CHASSI','C',25,,'Chassi','Chassi','Chassi','Chassi','Chassi','Chassi','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R',,,,,,,,,'',,,,'N','N','N',,})
aHelpPor :=	{"Informe o Chassi."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ4_CHASSI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ4','13','VQ4_OBSERV','C',254,,'Observação','Observação','Observação','Observação','Observação','Observação','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','A','R',,,,,,,,,'',,,,'N','N','N',,})
aHelpPor :=	{"Informe a Observação."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ4_OBSERV",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ4','14','VQ4_CIACGC','C',14,,'CNPJ da CIA','CNPJ da CIA','CNPJ da CIA','CNPJ da CIA','CNPJ da CIA','CNPJ da CIA','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','A','R',,,,,,,,,'',,,,'N','N','N',,})
aHelpPor :=	{"Informe o CNPJ da companhia que","irá pagar a comissão."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ4_CIACGC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ4','15','VQ4_RETUID','C',5,,'ReturnID','ReturnID','ReturnID','ReturnID','ReturnID','ReturnID','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','A','R',,,,,,,,,'',,,,'N','N','N',,})
aHelpPor :=	{"Informe o número do returnID."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ4_RETUID",aHelpPor,aHelpEng,aHelpSpa,.T.)

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

Aadd(aSX3,{'VVA','ZZ','VVA_CODPED','C',8,,'Cod Int Ped','Cod Int Ped','Cod Int Ped','Código Interno Pedido','Código Interno Pedido','Código Interno Pedido','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,'',,,,'N','N','N',,})
aHelpPor :=	{"Informe o código interno do Pedido ","Fabrica."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVVA_CODPED",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VVA','ZZ','VVA_NUMPED','C',10,,'Num Ped Fabr','Num Ped Fabr','Num Ped Fabr','Número do Pedido Fabrica','Número do Pedido Fabrica','Número do Pedido Fabrica','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,'',,,,'N','N','N',,})
aHelpPor :=	{"Informe o número do Pedido Fabrica."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVVA_NUMPED",aHelpPor,aHelpEng,aHelpSpa,.T.)

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

Aadd(aSX3,{'VAI','ZZ','VAI_BOTPED','C',11,0,'Botões Pedid','Botões Pedid','Botões Pedid','Botões Central Pedido','Botões Central Pedido','Botões Central Pedido','99999999999','',X3_USADO_EMUSO,'"00000000000"',,1,X3_RESER,,,,'N','A','R',,,,,,,,,,'4','N',,,'N','N','N',})
aHelpPor :=	{"Informe se o usuário tem permissão",;
			"para executar os Botões da rotina",;
			"Central de Pedidos.",;
			"0 = Usuário sem permissão",;
			"1 = Usuário com permissão",;
			"",;
			"ABCDEFGHIJK - Cada posição é ",;
			"correspondente a um botão:",;
			"A = Incluir Pedido (1a.posição)",;
			"B = Alterar Pedido (2a.posição)",;
			"C = Excluir Pedido (3a. posição)",;
			"D = Gerar NF Bonus (4a.posição)",;
			"E = Incluir Bonus (5a.posição)",;
			"F = Alterar Bonus (6a.posição)",;
			"G = Excluir Bonus (7a.posição)",;
			"H = Libera p/Gerar NF (8a.posição)",;
			"I = Cancelar (9a.posição)",;
			"J = Levantar Bonus (10a.posição)",;
			"K = Relaciona Chassi (11a.posição)"}
aHelpSpa := aHelpEng := aHelpPor
PutHelp("PVAI_BOTPED",aHelpPor,aHelpEng,aHelpSpa,.T.)

////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////


Aadd(aSX3,{'VQ0','ZZ','VQ0_FILPED','C',FWSizeFilial(),,'Filial Pedid','Filial Pedid','Filial Pedid','Filial Pedido','Filial Pedido','Filial Pedido','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','A','R',,,,,,,,,'033',,,,'N','N','N',,})
aHelpPor :=	{"Informe a filial do Pedido."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ0_FILPED",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ1','ZZ','VQ1_RETUID','C',6,0,'ReturnID','ReturnID','ReturnID','ReturnID','ReturnID','ReturnID','@!',,X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','A','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o número do ReturnID."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ1_RETUID",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ4',,'VQ4_RETUID',,6,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,})


////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////


Aadd(aSX3,{'VQ1','23','VQ1_MOTIVO','C',6,,'Motivo','Motivo','Motivo','Codigo do Motivo','Codigo do Motivo','Codigo do Motivo','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o motivo de cancelamento."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ1_MOTIVO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDT',,'VDT_TIPORI',,,,,,,,,,,'PERTENCE("12345678")',,,,,,,,,,,,,,'1=Atendimento;2=OS;3=Agendamento;4=Orcamento;5=CEV;6=Oportunidade;7=Comissao Fat.Direto;8=Bônus de Veículos','1=Atendimento;2=OS;3=Agendamento;4=Orcamento;5=CEV;6=Oportunidade;7=Comissao Fat.Direto;8=Bônus de Veículos','1=Atendimento;2=OS;3=Agendamento;4=Orcamento;5=CEV;6=Oportunidade;7=Comissao Fat.Direto;8=Bônus de Veículos',,,,,,,,,,,,})


////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////


Aadd(aSX3,{'VQ0','99','VQ0_OBSMEM','M',70,,'Obs.Pedido','Obs.Pedido','Obs.Pedido','Observação do pedido','Observação do pedido','Observação do pedido','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a observação do pedido."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQ0_OBSMEM",aHelpPor,aHelpEng,aHelpSpa,.T.)


////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////


Aadd(aSX3,{'VQC','ZZ','VQC_FILIAL','C',FwSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'N','V','R',,,,,,,,,'033',,'N',,,'N','N','N',})
Aadd(aSX3,{'VQC','ZZ','VQC_CODIGO','C',6,,'Código','Código','Código','Codigo da tabela','Codigo de la tabla','Table code','@!',,X3_USADO_EMUSO,'GetSXENum("VQC","VQC_CODIGO")',,1,X3_OBRIGATORIO,,,,'N','V','R',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VQC','ZZ','VQC_DESCRI','C',30,,'Descrição','Descrição','Descrição','Descrição do Grupo','Descrição do Grupo','Descrição do Grupo','@!',,X3_USADO_EMUSO,,,1,X3_OBRIGATORIO,,,,'S','A','R',,,,,,,,,,,'S',,,'N','N',,})
Aadd(aSX3,{'VQC','ZZ','VQC_CODMAR','C',3,,'Marca','Marca','Trademark','Codigo da Marca','Codigo de Marca','Trademark Code','@!','FG_Seek("VE1","M->VQC_CODMAR",1,.f.,)' ,X3_USADO_EMUSO,,'VE1',1,X3_OBRIGATORIO,,,,'S','A','R',,,,,,,"INCLUI","",,,'S',,,'S','N',,})
Aadd(aSX3,{'VQC','ZZ','VQC_GRUMOD','C',6,,'Grupo modelo','Grupo modelo','Model group','Grupo do modelo','Grupo del modelo','Model group','@!','FG_Seek("VVR","M->VQC_CODMAR+M->VQC_GRUMOD",2,.f.,)',X3_USADO_EMUSO,,'VVRGCF',1,X3_OBRIGATORIO,,,,'S','A','R',,,,,,,"INCLUI","",,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQC_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpPor :=	{"Código único agrupador"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQC_CODIGO",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpPor :=	{"Descrição do Agrup. de Config."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQC_DESCRI",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpPor :=	{"Código Marca"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQC_CODMAR",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpPor :=	{"Código Grupo De Modelo"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQC_GRUMOD",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQD','ZZ','VQD_FILIAL','C',FwSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'N','V','R',,,,,,,,,'033',,'N',,,'N','N','N',})
Aadd(aSX3,{'VQD','ZZ','VQD_CODIGO','C',6,,'Código','Código','Código','Codigo da tabela','Codigo de la tabla','Table code','@!',,X3_USADO_EMUSO,'GetSXENum("VQD","VQD_CODIGO")',,1,X3_OBRIGATORIO,,,,'S','V','R',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VQD','ZZ','VQD_CODVQC','C',6,,'Cód. Grupo','Cód. Grupo','Cód. Grupo','Codigo do Grupo de Conf.','Codigo do Grupo de Conf.','Codigo do Grupo de Conf.','@!',,X3_USADO_EMUSO,'M->VQC_CODIGO',,1,X3_OBRIGATORIO,,,,'S','V','R',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VQD','ZZ','VQD_DESCRI','C',30,,'Descrição','Descrição','Descrição','Descrição do Grupo','Descrição do Grupo','Descrição do Grupo','@!',,X3_USADO_EMUSO,,,1,X3_OBRIGATORIO,,,,'S','A','R',,,,,,,,,,,'S',,,'N','N',,})
Aadd(aSX3,{'VQD','ZZ','VQD_VALCON','N',12,2,'Valor','Valor','Valor','Valor da config.','Valor da config.','Valor da config.','@E 999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','A',,,'Positivo()',,,,,,,,,'S',,,'N','N',,})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVQD_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpPor :=	{"Código do Item"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("P" + "VQD_CODIGO",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpPor :=	{"Código do Agrupador"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("P" + "VQD_CODVQC",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpPor :=	{"Descrição do Item"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("P" + "VQD_DESCRI",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpPor :=	{"Valor do Item"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("P" + "VQD_VALCON",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQE','ZZ','VQE_FILIAL','C',FwSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,'GetSXENum("VQE","VQE_CODIGO")',,1,X3_RESER,,,,'N','V','R',,,,,,,,,'033',,'N',,,'N','N','N',})
Aadd(aSX3,{'VQE','ZZ','VQE_CODIGO','C',6,,'Código','Código','Código','Codigo da tabela','Codigo de la tabla','Table code','@!',,X3_USADO_EMUSO,'GetSXENum("VQE","VQE_CODIGO")',,1,X3_OBRIGATORIO,,,,'N','A','R',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VQE','ZZ','VQE_CODVQD','C',6,,'Cód. Item','Cód. Item','Cód. Item','Código do Item da Conf.','Código do Item da Conf.','Código do Item da Conf.','@!',,X3_USADO_EMUSO,,,1,X3_OBRIGATORIO,,,,'N','A','R',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VQE','ZZ','VQE_CHAINT','C',6,,'Chassi Int.','Chasis Int.','Intern.Chas.','Chassi Interno','Chasis Interno','Internal Chassis','',,X3_USADO_EMUSO,,,1,X3_OBRIGATORIO,,,,'S','A','R',,,,,,,,,,,'S',,,'N','N',,})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("P" + "VQE_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpPor :=	{"Código único da Configuracao"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("P" + "VQE_CODIGO",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpPor :=	{"Código Item"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("P" + "VQE_CODVQD",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpPor :=	{"Chassi interno"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("P" + "VQE_CHAINT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VV1','ZZ','VV1_VALTAB','N',12,2,'Valor Tabela','Valor Tabela','Valor Tabela','Valor Tabela','Valor Tabela','Valor Tabela','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','A','R',,'Positivo()',,,,,,,,,'S',,,'N','N',,})
Aadd(aSX3,{'VV1','ZZ','VV1_VALCON','N',12,2,'Valor Conf.','Valor Conf.','Valor Conf.','Valor Configuracao','Valor Configuracao','Valor Configuracao','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','A','R',,'Positivo()',,,,,,,,,'S',,,'N','N',,})
Aadd(aSX3,{'VV1','ZZ','VV1_CFGBAS','C',254,0,'Cfg. Basica','Cfg. Basica','Cfg. Basica','Configuração Básica','Configuração Básica','Configuração Básica','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','A','R',,,,,,,,,,,'S',,,'N','N',,})
aHelpPor :=	{"Valor total de Tabela"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("P" + "VV1_VALTAB",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpPor :=	{"Valor Total da Config."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("P" + "VV1_VALCON",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpPor :=	{"Configuração Básica"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("P" + "VV1_CFGBAS",aHelpPor,aHelpEng,aHelpSpa,.T.)

////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////

Aadd(aSX3,{'VQ0','ZZ','VQ0_BASCFD','N',12,2,'Base Com. FD','Base Com. FD','Base Com. FD','Vlr.Base Comissão FD','Vlr.Base Comissão FD','Vlr.Base Comissão FD','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','A','R',,'Positivo()',,,,,,,,,'S',,,'N','N',,})
	aHelpPor :=	{"Valor Base Comissão Faturamento Direto"}
	aHelpSpa :=	aHelpEng := aHelpPor
	PutHelp("PVQ0_BASCFD",aHelpPor,aHelpEng,aHelpSpa,.T.)

////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////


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
/*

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

AADD(aSx6,{space(FWSizeFilial()),"MV_MIL0014","C",;
			"Utiliza Central de Pedido de Veículos(0=Não;1=Sim)",;
			"Utiliza Central de Pedido de Veículos(0=Não;1=Sim)",;
			"Utiliza Central de Pedido de Veículos(0=Não;1=Sim)",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"0",;
			"0",;
			"0",;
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


////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////

Aadd(aSXB,{'VQ0','1','01','DB','Pedidos','Pedidos','Pedidos','VQ0'})
Aadd(aSXB,{'VQ0','2','01','02','Pedido + ChaInt','Pedido + ChaInt','Pedido + ChaInt',''})
Aadd(aSXB,{'VQ0','4','01','01','Pedido','Pedido','Pedido','VQ0_NUMPED'})
Aadd(aSXB,{'VQ0','4','01','02','ChaInt','ChaInt','ChaInt','VQ0_CHAINT'})
Aadd(aSXB,{'VQ0','4','01','03','Chassi','Chassi','Chassi','VQ0_CHASSI'})
Aadd(aSXB,{'VQ0','4','01','04','Marca' ,'Marca' ,'Marca' ,'VQ0_CODMAR'})
Aadd(aSXB,{'VQ0','4','01','05','Modelo','Modelo','Modelo','VQ0_MODVEI'})
Aadd(aSXB,{'VQ0','5','01','01','Codigo','Codigo','Codigo','VQ0->VQ0_CODIGO'})

////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////

Aadd(aSXB,{'VV2SQL','1','01','DB','Modelo'          ,'','','VV2'})
Aadd(aSXB,{'VV2SQL','2','01','01','Marca + Modelo'  ,'','',''})
Aadd(aSXB,{'VV2SQL','2','02','06','Descricao Modelo','','',''})
Aadd(aSXB,{'VV2SQL','4','01','01','Marca'           ,'','','VV2_CODMAR'})
Aadd(aSXB,{'VV2SQL','4','01','02','Modelo'          ,'','','VV2_MODVEI'})
Aadd(aSXB,{'VV2SQL','4','01','03','Descricao'       ,'','','VV2_DESMOD'})
Aadd(aSXB,{'VV2SQL','4','02','04','Marca'           ,'','','VV2_CODMAR'})
Aadd(aSXB,{'VV2SQL','4','02','05','Modelo'          ,'','','VV2_MODVEI'})
Aadd(aSXB,{'VV2SQL','4','02','06','Descricao'       ,'','','VV2_DESMOD'})
Aadd(aSXB,{'VV2SQL','5','01','  ',''                ,'','','VV2->VV2_MODVEI'})
Aadd(aSXB,{'VV2SQL','6','01','  ',''                ,'','','VV2->VV2_CODMAR==@#cFilCodMar'})

////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////

Aadd(aSXB,{'VQC1','1','01','DB','Grupo de Confs.','Grupo de Confs.','Grupo de Confs.','VQC'})
Aadd(aSXB,{'VQC1','2','01','01','Marca','Marca','Marca','VQC_CODMAR'})
Aadd(aSXB,{'VQC1','2','01','01','Modelo','Modelo','Modelo','VQC_GRUMOD'})
Aadd(aSXB,{'VQC1','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'})
Aadd(aSXB,{'VQC1','4','01','01','Marca','Marca','Marca' ,'VQC_CODMAR'})
Aadd(aSXB,{'VQC1','4','01','02','Modelo','Modelo','Modelo','VQC_GRUMOD'})
Aadd(aSXB,{'VQC1','5','01','01','Codigo','Codigo','Codigo','VQC->VQC_CODIGO'})

Aadd(aSXB,{'VVRGCF','1','01','DB','Modelo','Modelo','Modelo','VVR'})
Aadd(aSXB,{'VVRGCF','2','01','01','Descrição','Descrição','Descrição','VVR_DESCRI'})
Aadd(aSXB,{'VVRGCF','4','01','01','G. Modelo','G. Modelo','G. Modelo','VVR_GRUMOD'})
Aadd(aSXB,{'VVRGCF','4','01','02','Descrição','Descrição','Descrição','VVR_DESCRI'})
Aadd(aSXB,{'VVRGCF','5','01','01','Codigo','Codigo','Codigo','VVR->VVR_GRUMOD'})
Aadd(aSXB,{'VVRGCF','6','01','01','Filtro GMOD','Filtro GMOD','Filtro GMOD','VVR->VVR_CODMAR == M->VQC_CODMAR'})

////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////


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

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UpdAtuSX5 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao de processamento da gravacao do SX5                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UpdAtuSX5()
Local aSX5   	:= {}
Local aEstrut	:= {}
Local nI      	:= 0
Local nJ      	:= 0
Local lSX5	 	:= .F.

aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}

DbSelectArea("SX5")
DbSetOrder(1)
cFilSX5 := xFilial("SX5")
If !DbSeek( cFilSX5 + "VM" + "000014" )
	aAdd(aSX5,{cFilSX5,'VM','000014','BÔNUS DE VEÍCULOS','BÔNUS DE VEÍCULOS','BÔNUS DE VEÍCULOS' })
EndIf

if Len(aSX5) == 0
	Return ""
endif

nAtuParci     	:= 0
oMtParci:nTotal := Len(aSX5)

dbSelectArea("SX5")
dbSetOrder(1)
For nI:= 1 To Len(aSX5)

	oMtParci:Set(++nAtuParci)
	SysRefresh()

	If !Empty(aSX5[nI][2])
		If !dbSeek(aSX5[nI,1]+aSX5[nI,2]+aSX5[nI,3])
			lSX5	:= .T.
			RecLock("SX5",.T.)

			For nJ:=1 To Len(aSX5[nI])
				If !Empty(FieldName(FieldPos(aEstrut[nJ])))
					FieldPut(FieldPos(aEstrut[nJ]),aSX5[nI,nJ])
				EndIf
			Next nJ

			dbCommit()
			MsUnLock()

		EndIf
	EndIf
Next nI

Return("")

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