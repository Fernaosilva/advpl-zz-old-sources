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
±±³ Funcao   ³ UPDVEIAA ³ Autor ³ Thiago                ³ Data ³ 15/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ CI / FNC ³ 001872 - Oportunidade de Negocios ( VDK / VDL / VDM / VDN )³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ VERSAO   ³ 11                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UPDVEIAA()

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

Aadd(aSX2,{'VDK','','VDK990','Cad.de Fases Oportunidades de Neg.','Cad.de Fases Oportunidades de Neg.','Cad.de Fases Oportunidades de Neg.','','E','E','E',0,'','VDK_FILIAL+VDK_CODFAS','S',11,''})
Aadd(aSX2,{'VDL','','VDL990','Oportunidades de Negócios','Oportunidades de Negócios','Oportunidades de Negócios','','E','E','E',0,'','VDL_FILIAL+VDL_CODOPO','S',11,''})
Aadd(aSX2,{'VDM','','VDM990','Interesses Oport. de Negócios','Interesses Oport. de Negócios','Interesses Oport. de Negócios','','E','E','E',0,'','VDM_FILIAL+VDM_CODOPO+VDM_CODINT','S',11,''})
Aadd(aSX2,{'VDN','','VDN990','Hist.de Oportunidades de Negócios','Hist.de Oportunidades de Negócios','Hist.de Oportunidades de Negócios','','E','E','E',0,'','VDN_FILIAL+VDN_CODHIS+VDN_CODINT','S',11,''})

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

Aadd(aSIX,{'VDK','1','VDK_FILIAL+VDK_CODFAS','Filial+Cod.Fase','Filial+Cod.Fase','Filial+Cod.Fase','S','','','S'})
Aadd(aSIX,{'VDL','1','VDL_FILIAL+VDL_CODOPO','Filial+Cod.Oportunidade','Filial+Cod.Oportunidade','Filial+Cod.Oportunidade','S','','','S'})
Aadd(aSIX,{'VDM','1','VDM_FILIAL+VDM_CODOPO+VDM_CODINT','Filial+Cod.Oportunidade+Cod.Interesse','Filial+Cod.Oportunidade+Cod.Interesse','Filial+Cod.Oportunidade+Cod.Interesse','S','','','S'})
Aadd(aSIX,{'VDN','1','VDN_FILIAL+VDN_CODHIS+VDN_CODINT','Filial+Cód.Histórico+Cod.Interesse','Filial+Cód.Histórico+Cod.Interesse','Filial+Cód.Histórico+Cod.Interesse','S','','','S'})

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

Aadd(aSX3,{'VDK','01','VDK_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'N',,,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVDK_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDK','02','VDK_CODFAS','C',6,0,'Cod.Fase','Cod.Fase','Cod.Fase','Cod.Fase','Cod.Fase','Cod.Fase','@!',,X3_USADO_EMUSO,'if(Inclui,GetSXENum("VDK","VDK_CODFAS"),VDK->VDK_CODFAS)',,1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o Codigo da Fase."}
aHelpSpa :=	{"Informe o Codigo da Fase."}
aHelpEng :=	{"Informe o Codigo da Fase."}
PutHelp("PVDK_CODFAS",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDK','03','VDK_DESFAS','C',30,0,'Descrição','Descrição','Descrição','Descrição','Descrição','Descrição','@!',,X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','A','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe a Descrição da Fase."}
aHelpSpa :=	{"Informe a Descrição da Fase."}
aHelpEng :=	{"Informe a Descrição da Fase."}
PutHelp("PVDK_DESFAS",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDK','04','VDK_FIMFAS','C',1,0,'Fase Final','Fase Final','Fase Final','Fase Final','Fase Final','Fase Final','@!','Pertence("01")',X3_USADO_EMUSO,'"0"',,1,X3_RESER,,,'S','S','A','R',,,'0=Não;1=Sim','0=Não;1=Sim','0=Não;1=Sim',,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe se a Fase é Final."}
aHelpSpa :=	{"Informe se a Fase é Final."}
aHelpEng :=	{"Informe se a Fase é Final."}
PutHelp("PVDK_FIMFAS",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDL','01','VDL_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'N',,,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVDL_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDL','02','VDL_CODOPO','C',6,0,'Cód. Oport.','Cód. Oport.','Cód. Oport.','Código da Oportunidade','Código da Oportunidade','Código da Oportunidade','@!',,X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o Código da Oportunidade."}
aHelpSpa :=	{"Informe o Código da Oportunidade."}
aHelpEng :=	{"Informe o Código da Oportunidade."}
PutHelp("PVDL_CODOPO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDL','03','VDL_CODCLI','C',6,0,'Cód. Cliente','Cód. Cliente','Cód. Cliente','Código do Cliente','Código do Cliente','Código do Cliente','@!','VCM680FOK()',X3_USADO_EMUSO,'','SA1',1,X3_RESER,,,'S','S','A','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o Código do Cliente."}
aHelpSpa :=	{"Informe o Código do Cliente."}
aHelpEng :=	{"Informe o Código do Cliente."}
PutHelp("PVDL_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDL','04','VDL_LOJCLI','C',2,0,'Loja Cliente','Loja Cliente','Loja Cliente','Loja do Cliente','Loja do Cliente','Loja do Cliente','@!','VCM680FOK()',X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','A','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe a loja do cliente."}
aHelpSpa :=	{"Informe a loja do cliente."}
aHelpEng :=	{"Informe a loja do cliente."}
PutHelp("PVDL_LOJCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDL','05','VDL_NOMCLI','C',30,0,'Nome Cliente','Nome Cliente','Nome Cliente','Nome do Cliente','Nome do Cliente','Nome do Cliente','@!','VCM680FOK()',X3_USADO_EMUSO,'',,1,X3_OBRIGATORIO,,,'S','S','A','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o nome do cliente."}
aHelpSpa :=	{"Informe o nome do cliente."}
aHelpEng :=	{"Informe o nome do cliente."}
PutHelp("PVDL_NOMCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDL','06','VDL_DDDCLI','C',3,0,'DDD Telefone','DDD Telefone','DDD Telefone','DDD Telefone','DDD Telefone','DDD Telefone','999','',X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','A','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o DDD do Telefone."}
aHelpSpa :=	{"Informe o DDD do Telefone."}
aHelpEng :=	{"Informe o DDD do Telefone."}
PutHelp("PVDL_DDDCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDL','07','VDL_TELCLI','C',15,0,'Telefone','Telefone','Telefone','Telefone','Telefone','Telefone','@R 999999999999999','',X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','A','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o número do Telefone."}
aHelpSpa :=	{"Informe o número do Telefone."}
aHelpEng :=	{"Informe o número do Telefone."}
PutHelp("PVDL_TELCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDL','08','VDL_EMACLI','C',200,0,'Email','Email','Email','Email','Email','Email','@S50','',X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','A','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o email."}
aHelpSpa :=	{"Informe o email."}
aHelpEng :=	{"Informe o email."}
PutHelp("PVDL_EMACLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDL','09','VDL_NIVIMP','C',2,0,'Nivel Import','Nivel Import','Nivel Import','Nível de Importância do Cliente','Nível de Importância do Cliente','Nível de Importância do Cliente','@!',,X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','A','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o Nível de Importância do"," Cliente."}
aHelpSpa :=	{"Informe o Nível de Importância do"," Cliente."}
aHelpEng :=	{"Informe o Nível de Importância do"," Cliente."}
PutHelp("PVDL_NIVIMP",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDL','10','VDL_PERFIL','C',6,0,'Perfil','Perfil','Perfil','Perfil do Cliente','Perfil do Cliente','Perfil do Cliente','@!','ExistCpo("VX5","025"+M->VDL_PERFIL)',X3_USADO_EMUSO,'','VX5',1,X3_RESER,,,'S','S','A','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o perfil do cliente"}
aHelpSpa :=	{"Informe o perfil do cliente."}
aHelpEng :=	{"Informe o perfil do cliente."}
PutHelp("PVDL_PERFIL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDM','01','VDM_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'N',,,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVDM_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDM','02','VDM_CODOPO','C',6,0,'Cód. Oport.','Cód. Oport.','Cód. Oport.','Código Oportunidade.','Código Oportunidade.','Código Oportunidade.','@!',,X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','A','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o Código de Oportunidade."}
aHelpSpa :=	{"Informe o Código de Oportunidade."}
aHelpEng :=	{"Informe o Código de Oportunidade."}
PutHelp("PVDM_CODOPO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDM','03','VDM_CODINT','C',6,0,'Interesse','Interesse','Interesse','Código do Interesse','Código do Interesse','Código do Interesse','@!',,X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o Código do Interesse."}
aHelpSpa :=	{"Informe o Código do Interesse."}
aHelpEng :=	{"Informe o Código do Interesse."}
PutHelp("PVDM_CODINT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDM','04','VDM_CAMPOP','C',6,0,'Campanha','Campanha','Campanha','Campanha da Oportunidade','Campanha da Oportunidade','Campanha da Oportunidade','@!','ExistCpo("VX5","026"+M->VDM_CAMPOP)',X3_USADO_EMUSO,'','VX5',1,X3_RESER,,,'S','S','A','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe a Campanha da Oportunidade."}
aHelpSpa :=	{"Informe a Campanha da Oportunidade."}
aHelpEng :=	{"Informe a Campanha da Oportunidade."}
PutHelp("PVDM_CAMPOP",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDM','05','VDM_CODMAR','C',3,0,'Marca','Marca','Marca','Marca','Marca','Marca','@!','',X3_USADO_EMUSO,'','VE1',1,X3_RESER,,,'S','S','A','R',,,,,,,'Empty(M->VDM_CODINT).or.Empty(VDM->VDM_CODMAR)',,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o código da marca."}
aHelpSpa :=	{"Informe o código da marca."}
aHelpEng :=	{"Informe o código da marca."}
PutHelp("PVDM_CODMAR",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDM','06','VDM_MODVEI','C',30,0,'Modelo','Modelo','Modelo','Modelo','Modelo','Modelo','@!','',X3_USADO_EMUSO,'','VV2',1,X3_OBRIGATORIO,,,'S','S','A','R',,,,,,,'Empty(M->VDM_CODINT).or.Empty(VDM->VDM_MODVEI)',,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o modelo do veículo."}
aHelpSpa :=	{"Informe o modelo do veículo."}
aHelpEng :=	{"Informe o modelo do veículo."}
PutHelp("PVDM_MODVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDM','07','VDM_CORVEI','C',6,0,'Cor','Cor','Cor','Cor','Cor','Cor','@!','',X3_USADO_EMUSO,'','VVC',1,X3_RESER,,,'S','S','A','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe a cor do veículo."}
aHelpSpa :=	{"Informe a cor do veículo."}
aHelpEng :=	{"Informe a cor do veículo."}
PutHelp("PVDM_CORVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDM','08','VDM_QTDINT','N',3,0,'Qtd Interess','Qtd Interess','Qtd Interess','Quantidade de Interesse','Quantidade de Interesse','Quantidade de Interesse','@E 999','positivo()',X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','A','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe a Quantidade de Interesse."}
aHelpSpa :=	{"Informe a Quantidade de Interesse."}
aHelpEng :=	{"Informe a Quantidade de Interesse."}
PutHelp("PVDM_QTDINT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDM','09','VDM_DATINT','D',8,0,'Dta Interess','Dta Interess','Dta Interess','Data de Interesse','Data de Interesse','Data de Interesse','','',X3_USADO_EMUSO,'dDataBase',,1,X3_RESER,,,'S','S','A','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe a data de interesse."}
aHelpSpa :=	{"Informe a data de interesse."}
aHelpEng :=	{"Informe a data de interesse."}
PutHelp("PVDM_DATINT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDM','10','VDM_DATLIM','D',8,0,'Data Limite','Data Limite','Data Limite','Data Limite','Data Limite','Data Limite','','M->VDM_DATLIM >= M->VDM_DATINT',X3_USADO_EMUSO,'dDataBase',,1,X3_RESER,,,'S','S','A','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe a data limite."}
aHelpSpa :=	{"Informe a data limite."}
aHelpEng :=	{"Informe a data limite."}
PutHelp("PVDM_DATLIM",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDM','11','VDM_OBSERV','M',70,0,'Observação','Observação','Observação','Observação','Observação','Observação','@!',,X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','A','V',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe a observação."}
aHelpSpa :=	{"Informe a observação."}
aHelpEng :=	{"Informe a observação."}
PutHelp("PVDM_OBSERV",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDM','12','VDM_CODVEN','C',6,0,'Vendedor','Vendedor','Vendedor','Vendedor','Vendedor','Vendedor','@!','vazio() .or. ExistCpo("SA3",M->VDM_CODVEN)',X3_USADO_EMUSO,'','SA3',1,X3_RESER,,,'S','S','A','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o código do vendedor."}
aHelpSpa :=	{"Informe o código do vendedor."}
aHelpEng :=	{"Informe o código do vendedor."}
PutHelp("PVDM_CODVEN",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDM','12','VDM_CODFAS','C',6,0,'Cód. Fase','Cód. Fase','Cód. Fase','Cód. Fase','Cód. Fase','Cód. Fase','@!','ExistCpo("VDK",M->VDM_CODFAS)',X3_USADO_EMUSO,'','VDKFAS',1,X3_RESER,,,'S','S','A','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o código da fase."}
aHelpSpa :=	{"Informe o código da fase."}
aHelpEng :=	{"Informe o código da fase."}
PutHelp("PVDM_CODFAS",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDM','13','VDM_TIPCON','C',1,0,'Tp Contato','Tp Contato','Tp Contato','Tipo de Contato','Tipo de Contato','Tipo de Contato','@!',,X3_USADO_EMUSO,'"1"',,1,X3_RESER,,,'S','S','A','R',,,'1=Ativo;2=Passivo','1=Ativo;2=Passivo','1=Ativo;2=Passivo',,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o tipo de contato."}
aHelpSpa :=	{"Informe o tipo de contato."}
aHelpEng :=	{"Informe o tipo de contato."}
PutHelp("PVDM_TIPCON",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDM','14','VDM_TIPMID','C',6,0,'Tp de Midia','Tp de Midia','Tipo de Midia','Tipo de Midia','Tipo de Midia','Tipo de Midia','@!','ExistCpo("VX5","027"+M->VDM_TIPMID)',X3_USADO_EMUSO,'','VX5',1,X3_RESER,,,'S','S','A','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o tipo de mídia."}
aHelpSpa :=	{"Informe o tipo de mídia."}
aHelpEng :=	{"Informe o tipo de mídia."}
PutHelp("PVDM_TIPMID",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDM','15','VDM_CODBCO','C',3,0,'Banco','Banco','Banco','Banco','Banco','Banco','@!',,X3_USADO_EMUSO,'','A62',1,X3_RESER,,,'S','S','A','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o codigo do banco."}
aHelpSpa :=	{"Informe o codigo do banco."}
aHelpEng :=	{"Informe o codigo do banco."}
PutHelp("PVDM_CODBCO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDM','16','VDM_FILATE','C',2,0,'Filial Atend','Filial Atend','Filial Atend','Filial de Atendimento','Filial de Atendimento','Filial de Atendimento','@!',,X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe a filial do atendimento."}
aHelpSpa :=	{"Informe a filial do atendimento."}
aHelpEng :=	{"Informe a filial do atendimento."}
PutHelp("PVDM_FILATE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDM','17','VDM_NUMATE','C',8,0,'Nro Atendto','Nro Atendto','Nro Atendto','Nro do Atendimento','Nro do Atendimento','Nro do Atendimento','@!',,X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o número do atendimento."}
aHelpSpa :=	{"Informe o número do atendimento."}
aHelpEng :=	{"Informe o número do atendimento."}
PutHelp("PVDM_NUMATE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDM','18','VDM_MOTCAN','C',6,0,'Mot. Cancel.','Mot. Cancel.','Mot. Cancel.','Motivo Cancelamento','Motivo Cancelamento','Motivo Cancelamento','@!','Vazio() .or. FG_SEEK("VS0","'+"'000011'"+'+M->VDM_MOTCAN",1,.f.)',X3_USADO_EMUSO,'','VS0',1,X3_RESER,,,'S','S','A','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o motivo de cancelamento."}
aHelpSpa :=	{"Informe o motivo de cancelamento."}
aHelpEng :=	{"Informe o motivo de cancelamento."}
PutHelp("PVDM_MOTCAN",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDN','01','VDN_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'N',,,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVDN_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDN','02','VDN_CODHIS','C',6,0,'Cód.Histórico','Cód.Histórico','Cód.Histórico','Código Histórico','Código Histórico','Código Histórico','@!',,X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o código do histórico."}
aHelpSpa :=	{"Informe o código do histórico."}
aHelpEng :=	{"Informe o código do histórico."}
PutHelp("PVDN_CODHIS",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDN','03','VDN_CODINT','C',6,0,'Cód. Interesse','Cód. Interesse','Cód. Interesse','Código Interesse','Código Interesse','Código Interesse','@!',,X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o código do interesse."}
aHelpSpa :=	{"Informe o código do interesse."}
aHelpEng :=	{"Informe o código do interesse."}
PutHelp("PVDN_CODINT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDN','04','VDN_CODFAS','C',6,0,'Cód. Fase','Cód. Fase','Cód. Fase','Código Fase','Código Fase','Código Fase','@!',,X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o código da fase."}
aHelpSpa :=	{"Informe o código da fase."}
aHelpEng :=	{"Informe o código da fase."}
PutHelp("PVDN_CODFAS",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDN','04','VDN_DESFAS','C',30,0,'Descr.Fase','Descr.Fase','Descr.Fase','Descrição da Fase','Descrição da Fase','Descrição da Fase','@!',,X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','V','V',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe a descrição fase."}
aHelpSpa :=	{"Informe a descrição fase."}
aHelpEng :=	{"Informe a descrição fase."}
PutHelp("PVDN_DESFAS",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDN','05','VDN_DATHIS','D',8,0,'Data','Data','Data','Data do histórico','Data do histórico','Data do histórico','',,X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe a data do histórico."}
aHelpSpa :=	{"Informe a data do histórico."}
aHelpEng :=	{"Informe a data do histórico."}
PutHelp("PVDN_DATHIS",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDN','06','VDN_HORHIS','N',4,0,'Hora','Hora','Hora','Hora do histórico','Hora do histórico','Hora do histórico','@R 99:99',,X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe a hora do histórico."}
aHelpSpa :=	{"Informe a hora do histórico."}
aHelpEng :=	{"Informe a hora do histórico."}
PutHelp("PVDN_HORHIS",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDN','06','VDN_TEMPO','C',25,0,'Tempo Fase','Tempo Fase','Tempo Fase','Tempo','Tempo','Tempo','','',X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','V','V',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o aqui o tempo da fase."}
aHelpSpa :=	{"Informe o aqui o tempo da fase."}
aHelpEng :=	{"Informe o aqui o tempo da fase."}
PutHelp("PVDN_TEMPO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDN','07','VDN_USUHIS','C',6,0,'Cód.Usuário','Cód.Usuário','Cód.Usuário','Usuário','Usuário','Usuário','@!',,X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o usuário."}
aHelpSpa :=	{"Informe o usuário."}
aHelpEng :=	{"Informe o usuário."}
PutHelp("PVDN_USUHIS",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDN','07','VDN_NOMUSU','C',30,0,'Usuario','Usuario','Usuario','Nome Usuario','Nome Usuario','Nome Usuario','@!','',X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','V','V',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o nome do usuário."}
aHelpSpa :=	{"Informe o nome do usuário."}
aHelpEng :=	{"Informe o nome do usuário."}
PutHelp("PVDN_NOMUSU",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDN','08','VDN_OBSERV','M',70,0,'Observação','Observação','Observação','Observação','Observação','Observação','@!',,X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe a observação."}
aHelpSpa :=	{"Informe a observação."}
aHelpEng :=	{"Informe a observação."}
PutHelp("PVDN_OBSERV",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDN','08','VDN_CODBCO','C',3,0,'Banco','Banco','Banco','Banco','Banco','Banco','@!',,X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o código do banco."}
aHelpSpa :=	{"Informe o código do banco."}
aHelpEng :=	{"Informe o código do banco."}
PutHelp("PVDN_CODBCO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDN','09','VDN_CODCLI','C',6,0,'Cód. Cliente','Cód. Cliente','Cód. Cliente','Código do Cliente','Código do Cliente','Código do Cliente','@!','',X3_USADO_EMUSO,'','SA1',1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o Código do Cliente."}
aHelpSpa :=	{"Informe o Código do Cliente."}
aHelpEng :=	{"Informe o Código do Cliente."}
PutHelp("PVDN_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDN','10','VDN_LOJCLI','C',2,0,'Loja Cliente','Loja Cliente','Loja Cliente','Loja do Cliente','Loja do Cliente','Loja do Cliente','@!','',X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe a loja do cliente."}
aHelpSpa :=	{"Informe a loja do cliente."}
aHelpEng :=	{"Informe a loja do cliente."}
PutHelp("PVDN_LOJCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDN','11','VDN_NOMCLI','C',30,0,'Nome Cliente','Nome Cliente','Nome Cliente','Nome do Cliente','Nome do Cliente','Nome do Cliente','@!','',X3_USADO_EMUSO,'',,1,X3_OBRIGATORIO,,,'S','S','V','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o nome do cliente."}
aHelpSpa :=	{"Informe o nome do cliente."}
aHelpEng :=	{"Informe o nome do cliente."}
PutHelp("PVDN_NOMCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDN','12','VDN_MOTCAN','C',6,0,'Mot.Cancel.','Mot.Cancel.','Mot.Cancel.','Motivo de Cancelamento','Motivo de Cancelamento','Motivo de Cancelamento','@!','',X3_USADO_EMUSO,'','VS0',1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o motivo de cancelamento."}
aHelpSpa :=	{"Informe o motivo de cancelamento."}
aHelpEng :=	{"Informe o motivo de cancelamento."}
PutHelp("PVDN_MOTCAN",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDN','12','VDN_DESMOT','C',30,0,'Descr.Motivo','Descr.Motivo','Descr.Motivo','Descr.Motivo','Descr.Motivo','Descr.Motivo','@!','',X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','V','V',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe a descrição do motivo."}
aHelpSpa :=	{"Informe a descrição do motivo."}
aHelpEng :=	{"Informe a descrição do motivo."}
PutHelp("PVDN_DESMOT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDN','13','VDN_CODVEN','C',6,0,'Cód.Vendedor','Cód.Vendedor','Cód.Vendedor','Vendedor','Vendedor','Vendedor','@!','',X3_USADO_EMUSO,'','SA3',1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o código do vendedor."}
aHelpSpa :=	{"Informe o código do vendedor."}
aHelpEng :=	{"Informe o código do vendedor."}
PutHelp("PVDN_CODVEN",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDN','13','VDN_NOMVEN','C',30,0,'Vendedor','Vendedor','Vendedor','Nome do Vendedor','Nome do Vendedor','Nome do Vendedor','@!','',X3_USADO_EMUSO,'',,1,X3_RESER,,,'S','S','V','V',,,,,,,,,,,,,'N','N','N',,})
aHelpPor :=	{"Informe o nome do vendedor."}
aHelpSpa :=	{"Informe o nome do vendedor."}
aHelpEng :=	{"Informe o nome do vendedor."}
PutHelp("PVDN_NOMVEN",aHelpPor,aHelpEng,aHelpSpa,.T.)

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
/*
Static Function UpdAtuSX6()
Local aSX6   := {}
Local aEstrut:= {}
Local nI      := 0
Local nJ      := 0
Local cTexto := ''

aEstrut:= { "X6_FIL"    ,"X6_VAR"    ,"X6_TIPO" ,"X6_DESCRIC","X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1"  ,;
            "X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA",;
			"X6_CONTENG","X6_PROPRI" ,"X6_PYME"}

//AADD(aSx6,{space(FWSizeFilial()),"MV_XXXXXXX","N",;
//			"Percentual de XXXXXXX de Veiculos Novos e Usados  ",;
//			"Percentual de XXXXXXX de Veiculos Novos e Usados  ",;
//			"Percentual de XXXXXXX de Veiculos Novos e Usados  ",;
//			"",;
//			"",;
//			"",;
//			"",;
//			"",;
//			"",;
//			"0",;
//			"0",;
//			"0",;
//			"S","S"})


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
*/

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UpdAtuSXA ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao de processamento da gravacao do SXA                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/                 
/*
Static Function UpdAtuSXA()

Local aSXA    := {}
Local aEstrut := {}
Local nI      := 0
Local nJ      := 0

aEstrut:= {"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"}

//AADD(aSXA,{"XXX","1","Dados do XXX","Dados do XXX","Dados do XXX" ,"S"})

if Len(aSXA) == 0
	Return ""
endif

nAtuParci     	:= 0
oMtParci:nTotal := Len(aSXA)

dbSelectArea("SXA")
dbSetOrder(1)
For nI:= 1 To Len(aSXA)

	oMtParci:Set(++nAtuParci)
	SysRefresh()

	If !Empty(aSXA[nI][1])
		If !dbSeek(aSXA[nI,1]+aSXA[nI,2])
			RecLock("SXA",.T.)
			For nJ:=1 To Len(aSXA[nI])
				If !Empty(FieldName(FieldPos(aEstrut[nJ])))
					FieldPut(FieldPos(aEstrut[nJ]),aSXA[nI,nJ])
				EndIf
			Next nJ
			dbCommit()
			MsUnLock()

		EndIf
	EndIf
Next nI

Return("")
*/

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UpdAtuSXB ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdAtuSXB()
Local aSXB   	:= {}
Local aEstrut	:= {}
Local cTexto	:= ""
Local i      	:= 0
Local j      	:= 0

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}


//Tipo 1 - Cabeçalho e Tabela
Aadd(aSXB,{'VDKFAS','1','01','DB','Cadastros de fases','Cadastros de fases','Cadastros de fases','VDK'})
//Tipo 2 - Campos da pesquisa
Aadd(aSXB,{'VDKFAS','2','01','01','Codigo','Codigo','Codigo',''})
Aadd(aSXB,{'VDKFAS','2','01','02','Descrição','Descrição','Descrição',''})
//Tipo 3 - Deixa incluir um novo
Aadd(aSXB,{'VDKFAS','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'})
//Tipo 4 - Campos do Browse
Aadd(aSXB,{'VDKFAS','4','01','01','Codigo','Codigo','Codigo' ,'VDK_CODFAS'})
Aadd(aSXB,{'VDKFAS','4','01','02','Nome','Nome','Nome','VDK_DESFAS'})
//Tipo 5 - Retorno
Aadd(aSXB,{'VDKFAS','5','01','01','Codigo','Codigo','Codigo','VDK->VDK_CODFAS'})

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
*/

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UpdAtuSX1 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao de processamento da gravacao dos SX1                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
/*
Static Function UpdAtuSX1()

Local aSX1   	:= {}
Local aEstrut	:= {}
Local nI      	:= 0
Local nJ      	:= 0
Local lSX1	 	:= .F.
Local cTexto 	:= ''
Local aHelpPor	:=	{}
Local aHelpEng	:=	{}
Local aHelpSpa	:=	{}

aEstrut:= {	"X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO"   ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL",;
			"X1_GSC"    ,"X1_VALID"  ,"X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01"  ,"X1_VAR02"  ,"X1_DEF02"  ,"X1_DEFSPA2",;
			"X1_DEFENG2","X1_CNT02"  ,"X1_VAR03" ,"X1_DEF03"  ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03"  ,"X1_VAR04"  ,"X1_DEF04"  ,"X1_DEFSPA4",;
			"X1_DEFENG4","X1_CNT04"  ,"X1_VAR05" ,"X1_DEF05"  ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05"  ,"X1_F3"     ,"X1_GRPSXG" ,"X1_PYME"}

aHelpPor :={}
aHelpEng :={}
aHelpSpa :={}

//aAdd(aSX1,{"XXX040",'01','Armazem inicial ?' ,'Armazem inicial ?' ,'Armazem inicial ?' ,'MV_CH1','C', 2,0,0,'G','','MV_PAR01',''   ,''   ,''   ,'','',''   ,''   ,''   ,'','','','','','','','','','','','','','','','','VV1','033','S'})
//aAdd(aSX1,{"XXX040",'02','Bloqueia Itens  ?' ,'Bloqueia Itens  ?' ,'Bloqueia Itens  ?' ,'MV_CH2','N', 1,0,1,'C','','MV_PAR02','Sim','Sim','Sim','','','Nao','Nao','Nao','','','','','','','','','','','','','','','','',''   ,''   ,'S'})

If Len(aSX1) == 0
	Return ""
Endif

nAtuParci     	:= 0
oMtParci:nTotal := Len(aSX1)

dbSelectArea("SX1")
dbSetOrder(1)
For nI:= 1 To Len(aSX1)

	oMtParci:Set(++nAtuParci)
	SysRefresh()

	If !Empty(aSX1[nI][1])
		If !dbSeek(aSX1[nI,1]+aSX1[nI,2])
			lSX1	:= .T.
			RecLock("SX1",.T.)

			For nJ:=1 To Len(aSX1[nI])
				If !Empty(FieldName(FieldPos(aEstrut[nJ]))) .and. aSX1[ni,nj] # NIL
					FieldPut(FieldPos(aEstrut[nJ]),aSX1[nI,nJ])
				EndIf
			Next nJ

			dbCommit()
			MsUnLock()

		EndIf
	EndIf
Next nI

Return cTexto
*/

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UpdAtuSX5 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao de processamento da gravacao do SX5                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdAtuSX5()
Local aSX5   	:= {}
Local aEstrut	:= {}
Local nI      	:= 0
Local nJ      	:= 0
Local lSX5	 	:= .F.

aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}

aAdd(aSX5,{space(FWSizeFilial()),'VM','000011','CANC.OPORTUNIDADE DE NEGÓCIO','CANC.OPORTUNIDADE DE NEGÓCIO','CANC.OPORTUNIDADE DE NEGÓCIO'})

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
*/

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UpdAtuSX7 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao de processamento da gravacao do SX7                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
/*
Static Function UpdAtuSX7()

Local aSX7   := {}
Local aEstrut:= {}
Local nI     := 0
Local nJ     := 0

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}

//aAdd(aSX7,{"XXX_CHASSI","001","Right(AllTrim(M->XXX_CHASSI),8)","XXX_CHARED","P","N","XXX",0,"","S",""})

if Len(aSX7) == 0
	Return ""
endif

nAtuParci     	:= 0
oMtParci:nTotal := Len(aSX7)

dbSelectArea("SX7")
dbSetOrder(1)
For nI:= 1 To Len(aSX7)

	oMtParci:Set(++nAtuParci)
	SysRefresh()

	If !Empty(aSX7[nI][1])
		If !dbSeek(aSX7[nI,1]+aSX7[nI,2])
			RecLock("SX7",.T.)

			For nJ:=1 To Len(aSX7[nI])
				If !Empty(FieldName(FieldPos(aEstrut[nJ])))
					FieldPut(FieldPos(aEstrut[nJ]),aSX7[nI,nJ])
				EndIf
			Next nJ
			dbCommit()
			MsUnLock()

			DbSelectArea("SX3")
			dbSetOrder(2)
			If MsSeek(aSX7[nI,1])
				RecLock("SX3")
				SX3->X3_TRIGGER := "S"
				dbCommit()
			    MsUnLock()
			EndIf
			DbSelectArea("SX3")
			dbSetOrder(1)


		EndIf
	EndIf
	dbSelectArea("SX7")
Next nI

Return("")
*/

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