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

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ UPDVEIG7 ³ Autor ³ Thiago                ³ Data ³ 23/05/13  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ CI / FNC ³ 001783 -                                                    ³±±
±±³ Descricao ³ Criacao das tabelas VMD, VME, VMF, VMG, VMH, VMI, VMJ, VMK,³±±
±±³ VML, VMM,VMN, VMO, VMP, VMQ, VMR, VMS, VMT, VMU, VMV, VMW		  	   ³±±
Ä±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ VERSAO   ³                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UPDVEIG7()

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

			// Parametros
			oAtuTotal:cCaption := STR0031 +"SX6" // "Atualizando o arquivo "
			cTexto += UpdAtuSX6()
			oMtTotal:Set(++nAtuTotal)

			// Indices
			oAtuTotal:cCaption := STR0031 +"SIX" // "Atualizando o arquivo "
			cTexto += UpdAtuSIX()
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function UpdAtuSX2()

Local aSX2   := {}
Local aEstrut:= {}
Local nI      := 0
Local nJ      := 0
Local cTexto := ''

aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO","X2_DISPLAY"}
Aadd(aSX2,{'VMD','','VMD990','Base Clientes-Dependentes','Base Clientes-Dependentes','Base Clientes-Dependentes','','E','E','E',0,'','VMD_FILIAL+VMD_CODCLI+VMD_CODSEQ','S',14,''})
Aadd(aSX2,{'VME','','VME990','Base Clientes-Pessoais','Base Clientes-Pessoais','Base Clientes-Pessoais','','E','E','E',0,'','VME_FILIAL+VME_CODCLI','S',14,''})
Aadd(aSX2,{'VMF','','VMF990','Base Clientes-Profissionais','Base Clientes-Profissionais','Base Clientes-Profissionais','','E','E','E',0,'','VMF_FILIAL+VMF_CODCLI','S',14,''})
Aadd(aSX2,{'VMG','','VMG990','Base Clientes-Cônjuge','Base Clientes-Cônjuge','Base Clientes-Cônjuge','','E','E','E',0,'','VMG_FILIAL+VMG_CODCLI','S',14,''})
Aadd(aSX2,{'VMH','','VMH990','Base Clientes-Ref.Comerciais','Base Clientes-Ref.Comerciais','Base Clientes-Ref.Comerciais','','E','E','E',0,'','VMH_FILIAL+VMH_CODCLI+VMH_CODSEQ','S',14,''})
Aadd(aSX2,{'VMI','','VMI990','Base Clientes-Ref.Bancárias','Base Clientes-Ref.Bancárias','Base Clientes-Ref.Bancárias','','E','E','E',0,'','VMI_FILIAL+VMI_CODCLI+VMI_CODSEQ','S',14,''})
Aadd(aSX2,{'VMJ','','VMJ990','Base Clientes-Propr.Agricolas','Base Clientes-Propr.Agricolas','Base Clientes-Propr.Agricolas','','E','E','E',0,'','VMJ_FILIAL+VMJ_CODCLI+VMJ_CODSEQ','S',14,''})
Aadd(aSX2,{'VMK','','VMK990','Base Clientes-Culturas','Base Clientes-Culturas','Base Clientes-Culturas','','E','E','E',0,'','VMK_FILIAL+VMK_CODCLI+VMK_PAISEQ+VMK_CODSEQ+VMK_CODCUL+VMK_ANO','S',14,''})
Aadd(aSX2,{'VML','','VML990','Base Clientes-Pecuária','Base Clientes-Pecuária','Base Clientes-Pecuária','','E','E','E',0,'','VML_FILIAL+VML_CODCLI+VML_CODSEQ+VML_ESPECI+VML_ANO','S',14,''})
Aadd(aSX2,{'VMM','','VMM990','Base Clientes-Reg.Exploração','Base Clientes-Reg.Exploração','Base Clientes-Reg.Exploração','','E','E','E',0,'','VMM_FILIAL+VMM_CODCLI+VMM_CODSEQ','S',14,''})
Aadd(aSX2,{'VMN','','VMN990','Base Clientes-Endividamento','Base Clientes-Endividamento','Base Clientes-Endividamento','','E','E','E',0,'','VMN_FILIAL+VMN_CODCLI+VMN_CODSEQ','S',14,''})
Aadd(aSX2,{'VMO','','VMO990','Base Clientes-Dív-Aquisições','Base Clientes-Dív-Aquisições','Base Clientes-Dív-Aquisições','','E','E','E',0,'','VMO_FILIAL+VMO_CODCLI+VMO_CODSEQ','S',14,''})
Aadd(aSX2,{'VMP','','VMP990','Base Clientes-Princ Prod-Serv','Base Clientes-Princ Prod-Serv','Base Clientes-Princ Prod-Serv','','E','E','E',0,'','VMP_FILIAL+VMP_CODCLI+VMP_CODSEQ','S',14,''})
Aadd(aSX2,{'VMQ','','VMQ990','Base Clientes-Prestação Servs','Base Clientes-Prestação Servs','Base Clientes-Prestação Servs','','E','E','E',0,'','VMQ_FILIAL+VMQ_CODCLI+VMQ_PAISEQ+VMQ_CODSEQ','S',14,''})
Aadd(aSX2,{'VMR','','VMR990','Base Clientes-Participações','Base Clientes-Participações','Base Clientes-Participações','','E','E','E',0,'','VMR_FILIAL+VMR_CODCLI+VMR_CODSEQ','S',14,''})
Aadd(aSX2,{'VMS','','VMS990','Base Clientes-Outras Rendas','Base Clientes-Outras Rendas','Base Clientes-Outras Rendas','','E','E','E',0,'','VMS_FILIAL+VMS_CODCLI+VMS_CODSEQ+VMS_ANO','S',14,''})
Aadd(aSX2,{'VMT','','VMT990','Base Clientes-Pecuária Integr','Base Clientes-Pecuária Integr','Base Clientes-Pecuária Integr','','E','E','E',0,'','VMT_FILIAL+VMT_CODCLI+VMT_CODSEQ+VMT_ESPECI','S',14,''})
Aadd(aSX2,{'VMU','','VMU990','Base Clientes-Outras Informaç','Base Clientes-Outras Informaç','Base Clientes-Outras Informaç','','E','E','E',0,'','VMU_FILIAL+VMU_CODCLI','S',14,''})
Aadd(aSX2,{'VMV','','VMV990','Base Clientes-Benfeit-Instal','Base Clientes-Benfeit-Instal','Base Clientes-Benfeit-Instal','','E','E','E',0,'','VMV_FILIAL+VMV_CODCLI+VMV_TIPINS','S',14,''})
Aadd(aSX2,{'VMW','','VMW990','Base Clientes-Instalações','Base Clientes-Instalações','Base Clientes-Instalações','','E','E','E',0,'','VMW_FILIAL+VMW_CODCLI+VMW_PAISEQ+VMW_CODSEQ','S',14,''})
Aadd(aSX2,{'VMX','','VMX990','Base Clientes-Atividades','Base Clientes-Atividades','Base Clientes-Atividades','','E','E','E',0,'','VMX_FILIAL+VMX_CODCLI+VMX_CODSEQ+VMX_ATIVID','S',14,''})
Aadd(aSX2,{'VMZ','','VMZ990','Base Clientes-Sócios/Administradores','Base Clientes-Sócios/Administradores','Base Clientes-Sócios/Administradores','','E','E','E',0,'','VMZ_FILIAL+VMZ_CODCLI+VMZ_CODSEQ+VMZ_NOME','S',14,''})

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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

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

Aadd(aSIX,{'VMD','1','VMD_FILIAL+VMD_CODCLI+VMD_CODSEQ','Filial+Cód.Cliente+Sequencia','Filial+Cód.Cliente+Sequencia','Filial+Cód.Cliente+Sequencia','S','','','S'})
Aadd(aSIX,{'VME','1','VME_FILIAL+VME_CODCLI','Filial+Cód.Cliente','Filial+Cód.Cliente','Filial+Cód.Cliente','S','','','S'})
Aadd(aSIX,{'VMF','1','VMF_FILIAL+VMF_CODCLI','Filial+Cód.Cliente','Filial+Cód.Cliente','Filial+Cód.Cliente','S','','','S'})
Aadd(aSIX,{'VMG','1','VMG_FILIAL+VMG_CODCLI','Filial+Cód.Cliente','Filial+Cód.Cliente','Filial+Cód.Cliente','S','','','S'})
Aadd(aSIX,{'VMH','1','VMH_FILIAL+VMH_CODCLI+VMH_CODSEQ','Filial+Cód.Cliente+Sequencia','Filial+Cód.Cliente+Sequencia','Filial+Cód.Cliente+Sequencia','S','','','S'})
Aadd(aSIX,{'VMI','1','VMI_FILIAL+VMI_CODCLI+VMI_CODSEQ','Filial+Cód.Cliente+Sequencia','Filial+Cód.Cliente+Sequencia','Filial+Cód.Cliente+Sequencia','S','','','S'})
Aadd(aSIX,{'VMJ','1','VMJ_FILIAL+VMJ_CODCLI+VMJ_CODSEQ','Filial+Cód.Cliente+Sequencia','Filial+Cód.Cliente+Sequencia','Filial+Cód.Cliente+Sequencia','S','','','S'})
Aadd(aSIX,{'VMK','1','VMK_FILIAL+VMK_CODCLI+VMK_PAISEQ+VMK_CODSEQ+VMK_CODCUL+VMK_ANO','Filial+Propr.Agric.+Cód.Cliente+Sequencia+Cód.Cultura+Ano produção','Filial+Cód.Cliente+Propr.Agric.+Sequencia+Cód.Cultura+Ano produção','Filial+Cód.Cliente+Propr.Agric.+Sequencia+Cód.Cultura+Ano produção','S','','','S'})
Aadd(aSIX,{'VML','1','VML_FILIAL+VML_CODCLI+VML_CODSEQ+VML_ESPECI+VML_ANO','Filial+Cód.Cliente+Sequencia+Especie+Ano','Filial+Cód.Cliente+Sequencia+Especie+Ano','Filial+Cód.Cliente+Sequencia+Especie+Ano','S','','','S'})
Aadd(aSIX,{'VMM','1','VMM_FILIAL+VMM_CODCLI+VMM_CODSEQ','Filial+Cód.Cliente+Sequencia','Filial+Cód.Cliente+Sequencia','Filial+Cód.Cliente+Sequencia','S','','','S'})
Aadd(aSIX,{'VMN','1','VMN_FILIAL+VMN_CODCLI+VMN_CODSEQ','Filial+Cód.Cliente+Sequencia','Filial+Cód.Cliente+Sequencia','Filial+Cód.Cliente+Sequencia','S','','','S'})
Aadd(aSIX,{'VMO','1','VMO_FILIAL+VMO_CODCLI+VMO_CODSEQ','Filial+Cód.Cliente+Sequencia','Filial+Cód.Cliente+Sequencia','Filial+Cód.Cliente+Sequencia','S','','','S'})
Aadd(aSIX,{'VMP','1','VMP_FILIAL+VMP_CODCLI+VMP_CODSEQ','Filial+Cód.Cliente+Sequencia','Filial+Cód.Cliente+Sequencia','Filial+Cód.Cliente+Sequencia','S','','','S'})
Aadd(aSIX,{'VMQ','1','VMQ_FILIAL+VMQ_CODCLI+VMQ_PAISEQ+VMQ_CODSEQ','Filial+Cód.Cliente+Princ.Prod.+Sequencia+Contratante','Filial+Cód.Cliente+Princ.Prod.+Sequencia+Contratante','Filial+Cód.Cliente+Princ.Prod.+Sequencia+Contratante','S','','','S'})
Aadd(aSIX,{'VMR','1','VMR_FILIAL+VMR_CODCLI+VMR_CODSEQ','Filial+Cód.Cliente+Sequencia','Filial+Cód.Cliente+Sequencia','Filial+Cód.Cliente+Sequencia','S','','','S'})
Aadd(aSIX,{'VMS','1','VMS_FILIAL+VMS_CODCLI+VMS_CODSEQ+VMS_ANO','Filial+Cód.Cliente+Sequencial+Ano','Filial+Cód.Cliente+Sequencial+Ano','Filial+Cód.Cliente+Sequencial+Ano','S','','','S'})
Aadd(aSIX,{'VMT','1','VMT_FILIAL+VMT_CODCLI+VMT_CODSEQ+VMT_ESPECI','Filial+Cód.Cliente+Sequencia+Especie','Filial+Cód.Cliente+Sequencia+Especie','Filial+Cód.Cliente+Sequencia+Especie','S','','','S'})
Aadd(aSIX,{'VMU','1','VMU_FILIAL+VMU_CODCLI','Filial+Cód.Cliente','Filial+Cód.Cliente','Filial+Cód.Cliente','S','','','S'})
Aadd(aSIX,{'VMV','1','VMV_FILIAL+VMV_CODCLI+VMV_CODSEQ+VMV_TIPINS','Filial+Cód.Cliente+Sequencia+Tipo Infra','Filial+Cód.Cliente+Sequencia+Tipo Infra','Filial+Cód.Cliente+Sequencia+Tipo Infra','S','','','S'})
Aadd(aSIX,{'VMW','1','VMW_FILIAL+VMW_CODCLI+VMW_PAISEQ+VMW_CODSEQ','Filial+Cód.Cliente+Benfeit.Instal+Sequencial','Filial+Cód.Cliente+Benfeit.Instal+Sequencial','Filial+Cód.Cliente+Benfeit.Instal+Sequencial','S','','','S'})
Aadd(aSIX,{'VMX','1','VMX_FILIAL+VMX_CODCLI+VMX_CODSEQ+VMX_ATIVID','Filial+Cód.Cliente+Sequencial+Atividade','Filial+Cód.Cliente+Sequencial+Atividade','Filial+Cód.Cliente+Sequencial+Atividade','S','','','S'})
Aadd(aSIX,{'VMZ','1','VMZ_FILIAL+VMZ_CODCLI+VMZ_CODSEQ+VMZ_NOME','Filial+Cód.Cliente+Sequencial+Nome','Filial+Cód.Cliente+Sequencial+Nome','Filial+Cód.Cliente+Sequencial+Nome','S','','','S'})
Aadd(aSIX,{'VP6','1','VP6_FILIAL+VP6_CODCLI+VP6_CODSEQ','Filial+Cód.Cliente+Sequencial','Filial+Cód.Cliente+Sequencial','Filial+Cód.Cliente+Sequencial','S','','','S'})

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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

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

Aadd(aSX3,{'VMD','01','VMD_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMD_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMD','02','VMD_CODCLI','C',6,,'Cliente','Cliente','Cliente','Código do Cliente','Código do Cliente','Código do Cliente','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o código do cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMD_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMD','03','VMD_CODSEQ','C',3,,'Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a sequencia."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMD_CODSEQ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMD','04','VMD_NOME','C',30,,'Nome','Nome','Nome','Nome','Nome','Nome','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o nome do dependente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMD_NOME",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMD','05','VMD_SEXO','C',1,,'Sexo','Sexo','Sexo','Sexo','Sexo','Sexo','@!','Pertence("01")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0=Masculino;1=Feminino','0=Masculino;1=Feminino','0=Masculino;1=Feminino',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o sexo do dependente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMD_SEXO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMD','06','VMD_DTNASC','D',8,,'Data Nasc','Data Nasc','Data Nasc','Data de Nasicmento','Data de Nasicmento','Data de Nasicmento','',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe a data de nascimento."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMD_DTNASC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMD','07','VMD_RELACA','C',1,,'Relação','Relação','Relação','Relação','Relação','Relação','@!','Pertence("01234")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0=Conjuge;1=Filho;2=Mãe;3=Pai;4=Outro','0=Conjuge;1=Filho;2=Mãe;3=Pai;4=Outro','0=Conjuge;1=Filho;2=Mãe;3=Pai;4=Outro',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o tipo de relação."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMD_RELACA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMD','08','VMD_LOGALT','C',40,,'Log Alter','Log Alter','Log Alter','Log de Alteração','Log de Alteração','Log de Alteração','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Log de Alteração."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMD_LOGALT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VME','01','VME_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVME_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VME','02','VME_CODCLI','C',6,,'Cliente','Cliente','Cliente','Código do Cliente','Código do Cliente','Código do Cliente','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o código do cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVME_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VME','03','VME_NOMPAI','C',30,,'Nome do Pai','Nome do Pai','Nome do Pai','Nome do Pai','Nome do Pai','Nome do Pai','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o nome do pai."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVME_NOMPAI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VME','04','VME_NOMMAE','C',30,,'Nome da Mãe','Nome da Mãe','Nome da Mãe','Nome da Mãe','Nome da Mãe','Nome da Mãe','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o nome da mãe."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVME_NOMMAE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VME','05','VME_NACION','C',20,,'Nacionalidade','Nacionalidade','Nacionalidade','Nacionalidade','Nacionalidade','Nacionalidade','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a nacionalidade."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVME_NACION",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VME','06','VME_NATURA','C',20,,'Naturalidade','Naturalidade','Naturalidade','Naturalidade','Naturalidade','Naturalidade','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a naturalidade."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVME_NATURA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VME','07','VME_UF','C',2,,'UF','UF','UF','UF','UF','UF','@!','ExistCpo("SX5","12"+M->VME_UF)',X3_USADO_EMUSO,,'12',1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a UF."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVME_UF",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VME','09','VME_ESTCIV','C',1,,'Est.Civil','Est.Civil','Est.Civil','Estado Civil','Estado Civil','Estado Civil','@!','Pertence("01234")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0=Solteiro;1=Casado;2=Separado Judicialmente;3=Divorciado;4=Viuvo','0=Solteiro;1=Casado;2=Separado Judicialmente;3=Divorciado;4=Viuvo','0=Solteiro;1=Casado;2=Separado Judicialmente;3=Divorciado;4=Viuvo',,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o estado civil."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVME_ESTCIV",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VME','08','VME_REGIME','C',1,,'Regime Bens','Regime Bens','Regime Bens','Regime de Bens','Regime de Bens','Regime de Bens','@!','Pertence("01234")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0=Nenhum;1=Comunhão Universão de Bens;2=Comunhão Parcial de Bens;3=Separação Total de Bens;4=União estável','0=Nenhum;1=Comunhão Universão de Bens;2=Comunhão Parcial de Bens;3=Separação Total de Bens;4=União estável','0=Nenhum;1=Comunhão Universão de Bens;2=Comunhão Parcial de Bens;3=Separação Total de Bens;4=União estável',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o regime de bens."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVME_REGIME",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VME','10','VME_MORADA','C',1,,'Moradia','Moradia','Moradia','Moradia','Moradia','Moradia','@!','Pertence("012")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0=Alugada;1=Própria;2=Outras','0=Alugada;1=Própria;2=Outras','0=Alugada;1=Própria;2=Outras',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o tipo de moradia."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVME_MORADA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VME','11','VME_OUTMOR','C',30,,'Outra Morad','Outra Morad','Outra Morad','Outro Tipo Moradia','Outro Tipo Moradia','Outro Tipo Moradia','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,'M->VME_MORADA == "2"',,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o tipo de moradia."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVME_OUTMOR",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VME','12','VME_TMPMOR','N',2,,'Tpo Moradia','Tpo Moradia','Tpo Moradia','Tempo na Moradia','Tempo na Moradia','Tempo na Moradia','@E 99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o tempo na moradia."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVME_TMPMOR",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VME','13','VME_LOGALT','C',40,,'Log Alter','Log Alter','Log Alter','Log de Alteração','Log de Alteração','Log de Alteração','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Log de Alteração."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVME_LOGALT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMF','01','VMF_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMF_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMF','02','VMF_CODCLI','C',6,,'Cliente','Cliente','Cliente','Código do Cliente','Código do Cliente','Código do Cliente','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código do cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMF_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMF','03','VMF_CARGO','C',15,,'Cargo','Cargo','Cargo','Cargo','Cargo','Cargo','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o cargo DO cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMF_CARGO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMF','04','VMF_DATADM','D',8,,'Admissão','Admissão','Admissão','Admissão','Admissão','Admissão','',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a data de admissão."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMF_DATADM",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMF','04','VMF_REMUNE','N',12,2,'Remuneração','Remuneração','Remuneração','Remuneração','Remuneração','Remuneração','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o valor da remuneração."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMF_REMUNE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMF','05','VMF_OUTREN','C',30,,'Out. Rendas','Out. Rendas','Out. Rendas','Outras Rendas','Outras Rendas','Outras Rendas','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui outras rendas."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMF_OUTREN",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMF','06','VMF_EMPREG','C',30,,'Empregador','Empregador','Empregador','Empregador','Empregador','Empregador','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o nome do empregador."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMF_EMPREG",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMF','07','VMF_ENDEMP','C',30,,'End.Empreg.','End.Empreg.','End.Empreg.','Endereço Empregador','Endereço Empregador','Endereço Empregador','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o endereço do empregador."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMF_ENDEMP",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMF','08','VMF_NUMERO','N',5,,'Numero','Numero','Numero','Numero','Numero','Numero','@E 99999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o número do endereço do ","empregador."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMF_NUMERO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMF','09','VMF_CXPOST','C',6,,'Cx Postal','Cx Postal','Cx Postal','Caixa Postal','Caixa Postal','Caixa Postal','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a caixa postal."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMF_CXPOST",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMF','10','VMF_CEP','C',8,,'CEP','CEP','CEP','Cep','Cep','Cep','@R 99999-999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o CEP."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMF_CEP",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMF','11','VMF_COMPLE','C',20,,'Complemento','Complemento','Complemento','Complemento','Complemento','Complemento','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o complemento do endereço."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMF_COMPLE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMF','12','VMF_BAIRRO','C',30,,'Bairro','Bairro','Bairro','Bairro','Bairro','Bairro','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o bairro."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMF_BAIRRO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMF','13','VMF_CIDADE','C',30,,'Cidade','Cidade','Cidade','Cidade','Cidade','Cidade','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a cidade."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMF_CIDADE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMF','14','VMF_UF','C',2,,'UF','UF','UF','UF','UF','UF','@!','ExistCpo("SX5","12"+M->VMF_UF)',X3_USADO_EMUSO,,'12',1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a UF."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMF_UF",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMF','15','VMF_TELEFO','C',15,,'Telefone','Telefone','Telefone','Telefone','Telefone','Telefone','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o número do telefone."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMF_TELEFO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMF','16','VMF_RAMAL','N',5,,'Ramal','Ramal','Ramal','Ramal','Ramal','Ramal','@E 99999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o número do telefone."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMF_RAMAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMF','17','VMF_LOGALT','C',40,,'Log Alter','Log Alter','Log Alter','Log de Alteração','Log de Alteração','Log de Alteração','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Log de Alteração."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMF_LOGALT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMG','01','VMG_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMG_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMG','02','VMG_CODCLI','C',6,,'Cliente','Cliente','Cliente','Código do Cliente','Código do Cliente','Código do Cliente','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código do cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMG_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMG','03','VMG_NOME','C',30,,'Nome','Nome','Nome','Nome','Nome','Nome','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o nome do dependente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMG_NOME",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMG','04','VMG_ESCOLA','C',1,,'Escolaridade','Escolaridade','Escolaridade','Escolaridade','Escolaridade','Escolaridade','@!','Pertence("012345")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0=1o grau;1=1o Grau Incompleto;2=2o Grau;3=2o Grau Incompleto;4=Superior;5=Pós-Graduado','0=1o grau;1=1o Grau Incompleto;2=2o Grau;3=2o Grau Incompleto;4=Superior;5=Pós-Graduado','0=1o grau;1=1o Grau Incompleto;2=2o Grau;3=2o Grau Incompleto;4=Superior;5=Pós-Graduado',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o grau de escolaridade."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMG_ESCOLA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMG','05','VMG_CURSOS','C',60,,'Cursos','Cursos','Cursos','Cursos (texto Livre)','Cursos (texto Livre)','Cursos (texto Livre)','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui os cursos realizados."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMG_CURSOS",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMG','06','VMG_ENDERE','C',30,,'Endereço','Endereço','Endereço','Endereço','Endereço','Endereço','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o endereço do Cônjuge."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMG_ENDERE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMG','07','VMG_ESTCIV','C',1,,'Est.Civil','Est.Civil','Est.Civil','Estado Civil','Estado Civil','Estado Civil','@!','Pertence("01234")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0=Solteiro;1=Casado;2=Separado Judicialmente;3=Divorciado;4=Viuvo','0=Solteiro;1=Casado;2=Separado Judicialmente;3=Divorciado;4=Viuvo','0=Solteiro;1=Casado;2=Separado Judicialmente;3=Divorciado;4=Viuvo',,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o estado civil."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMG_ESTCIV",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMG','08','VMG_NOMPAI','C',30,,'Nome do Pai','Nome do Pai','Nome do Pai','Nome do Pai','Nome do Pai','Nome do Pai','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o nome do pai."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMG_NOMPAI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMG','09','VMG_NOMMAE','C',30,,'Nome da Mãe','Nome da Mãe','Nome da Mãe','Nome da Mãe','Nome da Mãe','Nome da Mãe','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o nome da mãe."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMG_NOMMAE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMG','10','VMG_RG','C',15,,'RG','RG','RG','RG','RG','RG','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o número do RG."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMG_RG",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMG','11','VMG_ORGEXP','C',10,,'Orgão Exp.','Orgão Exp.','Orgão Exp.','Orgão Expedidor','Orgão Expedidor','Orgão Expedidor','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o orgão expedidor."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMG_ORGEXP",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMG','12','VMG_EMISSA','D',8,,'Emissão','Emissão','Emissão','Emissão','Emissão','Emissão','',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a data de expedição do ","documento."} 
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMG_EMISSA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMG','13','VMG_CPF','C',14,,'CPF','CPF','CPF','CPF','CPF','CPF','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o CPF."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMG_CPF",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMG','14','VMG_NACION','C',20,,'Nacionalidade','Nacionalidade','Nacionalidade','Nacionalidade','Nacionalidade','Nacionalidade','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a nacionalidade."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMG_NACION",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMG','15','VMG_NATURA','C',20,,'Naturalidade','Naturalidade','Naturalidade','Naturalidade','Naturalidade','Naturalidade','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a naturalidade."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMG_NATURA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMG','16','VMG_UF','C',2,,'UF','UF','UF','UF','UF','UF','@!','ExistCpo("SX5","12"+M->VMG_UF)',X3_USADO_EMUSO,,'12',1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Unidade Federativa."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMG_UF",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMG','17','VMG_DTNASC','D',8,,'Data  Nasc','Data  Nasc','Data  Nasc','Data de Nascimento','Data de Nascimento','Data de Nascimento','',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui data de nascimento."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMG_DTNASC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMG','18','VMG_EMPREG','C',30,,'Empregador','Empregador','Empregador','Empregador','Empregador','Empregador','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o nome do empregador."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMG_EMPREG",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMG','19','VMG_ATIVID','C',6,,'Atividade','Atividade','Atividade','Atividade','Atividade','Atividade','@!','ExistCpo("SX5","T3"+M->VMG_ATIVID)',X3_USADO_EMUSO,,'T3',1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o ramo de atividade."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMG_ATIVID",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMG','20','VMG_DATADM','D',8,,'Admissão','Admissão','Admissão','Admissão','Admissão','Admissão','',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a data de inicio do ramo ","de atividade."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMG_DATADM",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMG','21','VMG_RENDA','C',1,,'Renda','Renda','Renda','Renda','Renda','Renda','@!','Pertence("0123456")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0=0 a 5.000;1=5.001 a 10.000;2=10.001 a 20.000;3=20.001 a 30.000;4=30.001 a 50.000;5=50.001 a 200.000;6=acima de 200.001','0=0 a 5.000;1=5.001 a 10.000;2=10.001 a 20.000;3=20.001 a 30.000;4=30.001 a 50.000;5=50.001 a 200.000;6=acima de 200.001','0=0 a 5.000;1=5.001 a 10.000;2=10.001 a 20.000;3=20.001 a 30.000;4=30.001 a 50.000;5=50.001 a 200.000;6=acima de 200.001',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a renda mensal."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMG_RENDA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMG','22','VMG_LOGALT','C',40,,'Log Alter','Log Alter','Log Alter','Log de Alteração','Log de Alteração','Log de Alteração','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Log de Alteração."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMG_LOGALT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMH','01','VMH_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMH_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMH','02','VMH_CODCLI','C',6,,'Cliente','Cliente','Cliente','Código do Cliente','Código do Cliente','Código do Cliente','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código do cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMH_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMH','03','VMH_CODSEQ','C',3,,'Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código da sequencia."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMH_CODSEQ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMH','04','VMH_ESTABE','C',40,,'Estabelec.','Estabelec.','Estabelec.','Estabelecimento','Estabelecimento','Estabelecimento','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o nome do estabelecimento."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMH_ESTABE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMH','05','VMH_REFERE','C',1,,'Referência','Referência','Referência','Referência','Referência','Referência','@!','Pertence("01")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0=Cliente;1=Fornecedor','0=Cliente;1=Fornecedor','0=Cliente;1=Fornecedor',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a referência do ","estabelecimento."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMH_REFERE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMH','06','VMH_CONTAT','C',20,,'Contato','Contato','Contato','Contato','Contato','Contato','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o nome de contato."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMH_CONTAT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMH','07','VMH_TELEFO','C',15,,'Telefone','Telefone','Telefone','Telefone','Telefone','Telefone','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o telefone de contato."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMH_TELEFO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMH','08','VMH_CIDADE','C',30,,'Cidade','Cidade','Cidade','Cidade','Cidade','Cidade','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Cidade do contato."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMH_CIDADE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMH','09','VMH_ENDERE','C',30,,'Endereço','Endereço','Endereço','Endereço','Endereço','Endereço','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Endereço."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMH_ENDERE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMH','10','VMH_PRODUT','C',60,,'Produtos','Produtos','Produtos','Produtos','Produtos','Produtos','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o nome do produto."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMH_PRODUT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMH','11','VMH_DATABE','D',8,,'Dt Abertura','Dt Abertura','Dt Abertura','Data de Abertura','Data de Abertura','Data de Abertura','',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a data de abertura."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMH_DATABE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMH','12','VMH_PARCEL','N',4,,'Parcelas','Parcelas','Parcelas','Parcelas','Parcelas','Parcelas','@E 9999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o número de parcela."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMH_PARCEL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMH','13','VMH_MAIOCR','N',12,2,'Maior Créd','Maior Créd','Maior Créd','Maior Crédito','Maior Crédito','Maior Crédito','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o valor do maior crédito."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMH_MAIOCR",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMH','14','VMH_VENREA','D',8,,'Vencto Final','Vencto Final','Vencto Final','Vencimento Final','Vencimento Final','Vencimento Final','',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a data do vencimento ","final."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMH_VENREA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMH','15','VMH_PERREC','N',6,2,'% Sobre Rec','% Sobre Rec','% Sobre Rec','% Sobre Receita','% Sobre Receita','% Sobre Receita','@E 999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o percentual sobre a ","receita."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMH_PERREC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMH','16','VMH_OBSERV','M',70,,'Observação','Observação','Observação','Observação','Observação','Observação','@!',,X3_USADO_EMUSO,'',,1,X3_RESER,,,,'S',,'R',,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a observação."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMH_OBSERV",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMH','17','VMH_LOGALT','C',40,,'Log Alter','Log Alter','Log Alter','Log de Alteração','Log de Alteração','Log de Alteração','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Log de Alteração."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMH_LOGALT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMI','01','VMI_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMI_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMI','02','VMI_CODCLI','C',6,,'Cliente','Cliente','Cliente','Código do Cliente','Código do Cliente','Código do Cliente','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui código do cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMI_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMI','03','VMI_CODSEQ','C',3,,'Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui código sequencial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMI_CODSEQ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMI','04','VMI_CODBCO','C',3,,'Código Banco','Código Banco','Código Banco','Código do Banco','óodigo do Banco','Código do Banco','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui Código do banco."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMI_CODBCO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMI','05','VMI_NOME','C',40,,'Nome','Nome','Nome','Nome do Banco','Nome do Banco','Nome do Banco','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui nome do banco."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMI_NOME",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMI','06','VMI_CODAGE','C',5,,'Cod. Agência','Cod. Agência','Cod. Agência','Código da Agência','Código da Agência','Código da Agência','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Código da Agência."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMI_CODAGE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMI','07','VMI_NOMAGE','C',20,,'Nome Agência','Nome Agência','Nome Agência','Nome da Agência','Nome da Agência','Nome da Agência','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o nome da Agência."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMI_NOMAGE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMI','08','VMI_CONTAC','C',10,,'Cta Corrente','Cta Corrente','Cta Corrente','Conta Corrente','Conta Corrente','Conta Corrente','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Numero da Conta Corrente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMI_CONTAC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMI','08','VMI_CIDADE','C',30,,'Cidade','Cidade','Cidade','Cidade','Cidade','Cidade','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a cidade."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMI_CIDADE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMI','09','VMI_UF','C',2,,'UF','UF','UF','UF','UF','UF','@!','ExistCpo("SX5","12"+M->VMI_UF)',X3_USADO_EMUSO,,'12',1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a UF."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMI_UF",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMI','10','VMI_ENDERE','C',30,,'Endereço','Endereço','Endereço','Endereço','Endereço','Endereço','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o endereço."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMI_ENDERE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMI','11','VMI_DATCAD','D',8,,'Dt Cadastro','Dt Cadastro','Dt Cadastro','Data de Cadastro','Data de Cadastro','Data de Cadastro','',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a data do cadastro."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMI_DATCAD",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMI','12','VMI_TELEFO','C',15,,'Telefone','Telefone','Telefone','Telefone','Telefone','Telefone','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o número do telefone."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMI_TELEFO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMI','13','VMI_MAIORC','N',12,2,'Maior Créd','Maior Créd','Maior Créd','Maior Crédito','Maior Crédito','Maior Crédito','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o valor do maior ","credito."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMI_MAIORC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMI','14','VMI_SDODEV','N',12,2,'Sdo Devedor','Sdo Devedor','Sdo Devedor','Saldo Devedor','Saldo Devedor','Saldo Devedor','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o valor do saldo ","devedor."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMI_SDODEV",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMI','15','VMI_GERRES','C',20,,'Gerente Res','Gerente Res','Gerente Res','Gerente Responável pela Conta','Gerente Responável pela Conta','Gerente Responável pela Conta','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o nome do Gerente ","Responsável pela Conta."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMI_GERRES",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMI','16','VMI_LOGALT','C',40,,'Log Alter','Log Alter','Log Alter','Log de Alteração','Log de Alteração','Log de Alteração','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Log de Alteração."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMI_LOGALT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMJ','01','VMJ_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMJ_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMJ','02','VMJ_CODCLI','C',6,,'Cliente','Cliente','Cliente','Código do Cliente','Código do Cliente','Código do Cliente','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código do cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMJ_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMJ','03','VMJ_CODSEQ','C',3,,'Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código sequencial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMJ_CODSEQ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMJ','04','VMJ_NOME','C',40,,'Nome','Nome','Nome','Nome da Propriedade','Nome da Propriedade','Nome da Propriedade','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o nome da propriedade."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMJ_NOME",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMJ','05','VMJ_REGIAO','C',3,,'Cód Região','Cód Região','Cód Região','Código da Região','Código da Região','Código da Região','@!','ExistCpo("VCB")',X3_USADO_EMUSO,,'VCB',1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a região da propriedade."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMJ_REGIAO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMJ','06','VMJ_DESREG','C',30,,'Região','Região','Região','Região','Região','Região','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o nome da região."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMJ_DESREG",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMJ','07','VMJ_AREPRO','N',7,2,'Area Própria','Area Própria','Area Própria','Area Própria','Area Própria','Area Própria','@E 9,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a quantidade de area ","propria."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMJ_AREPRO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMJ','08','VMJ_AREARR','N',7,2,'Area Arrend','Area Arrend','Area Arrend','Area Arrendada','Area Arrendada','Area Arrendada','@E 9,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a quantidade de area ","arrendada."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMJ_AREARR",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMJ','09','VMJ_ARETOT','N',7,2,'Area total','Area total','Area total','Area total','Area total','Area total','@E 9,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a quantidade de area ","total."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMJ_ARETOT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMJ','10','VMJ_CUSARR','N',12,2,'Custo Arrend','Custo Arrend','Custo Arrend','Custo de Arrendamento','Custo de Arrendamento','Custo de Arrendamento','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o valor do custo de ","arrendamento."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMJ_CUSARR",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMJ','11','VMJ_PERAGR','N',6,2,'%Agricultura','%Agricultura','%Agricultura','%Agricultura','%Agricultura','%Agricultura','@E 999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o percentual de agricultura."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMJ_PERAGR",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMJ','12','VMJ_PERPEC','N',6,2,'%Pecuário','%Pecuário','%Pecuário','%Pecuário','%Pecuário','%Pecuário','@E 999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o percentual pecuário."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMJ_PERPEC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMJ','13','VMJ_PERPLA','N',6,2,'%Plantio Dir','%Plantio Dir','%Plantio Dir','% Plantio Direto','% Plantio Direto','% Plantio Direto','@E 999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o percentual de plantio direto."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMJ_PERPLA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMJ','14','VMJ_PERCON','N',6,2,'%PlantioConv','%PlantioConv','%PlantioConv','% Plantio Convencional','% Plantio Convencional','% Plantio Convencional','@E 999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o percentual de plantio ","convencional."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMJ_PERCON",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMJ','15','VMJ_AREPTT','N',7,2,'Area Plan TT','Area Plan TT','Area Plan TT','Area Plantada total','Area Plantada total','Area Plantada total','@E 9,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui quantidade de area ","plantado total."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMJ_AREPTT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMJ','16','VMJ_MATRIC','C',20,,'Matrícula','Matrícula','Matrícula','Matrícula','Matrícula','','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o número da matrícula."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMJ_MATRIC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMJ','17','VMJ_PERARR','C',30,,'Periodo Arre','Periodo Arre','Periodo Arre','Periodo de Arrendamento','Periodo de Arrendamento','Periodo de Arrendamento','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o periodo de arrendamento."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMJ_PERARR",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMJ','18','VMJ_CORRSL','C',1,,'CorreçãoSolo','CorreçãoSolo','CorreçãoSolo','Faz Correção de Solo','Faz Correção de Solo','Faz Correção de Solo','@!','Pertence("01")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0=Não;1=Sim','0=Não;1=Sim','0=Não;1=Sim',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui se a propriedade faz ","correção de solo."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMJ_CORRSL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMJ','19','VMJ_ASSTEC','C',1,,'AssTécAgron','AssTécAgron','AssTécAgron','Possui Assist Técnica Agronômica','Possui Assist Técnica Agronômica','Possui Assist Técnica Agronômica','@!','Pertence("01")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0=Não;1=Sim','0=Não;1=Sim','0=Não;1=Sim',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui se possui assistencia ","técnica agronômica."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMJ_ASSTEC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMJ','20','VMJ_QUALAT','C',20,,'Qual AssTec?','Qual AssTec?','Qual AssTec?','Assistência Técnica Utilizada','Assistência Técnica Utilizada','Assistência Técnica Utilizada','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,'M->VMJ_ASSTEC == "1"',,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui qual a assistência tecnica ","utilizada."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMJ_QUALAT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMJ','21','VMJ_PRESMC','C',1,,'PrestSrvMeca','PrestSrvMeca','PrestSrvMeca','Possui Prestad de Serviços Mecanizados','Possui Prestad de Serviços Mecanizados','Possui Prestad de Serviços Mecanizados','@!','Pertence("01")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0=Não;1=Sim','0=Não;1=Sim','0=Não;1=Sim',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui se possui prestador de ","serviço mecanizados."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMJ_PRESMC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMJ','22','VMJ_QUALSM','C',20,,'Nome Prestad','Nome Prestad','Nome Prestad','Nome do Prestador de Serviço Mecanizado','Nome do Prestador de Serviço Mecanizado','Nome do Prestador de Serviço Mecanizado','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,'M->VMJ_PRESMC == "1"',,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o nome do prestador de ","serviços mecanizados."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMJ_QUALSM",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMJ','23','VMJ_LOGALT','C',40,,'Log Alter','Log Alter','Log Alter','Log de Alteração','Log de Alteração','Log de Alteração','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Log de Alteração."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMJ_LOGALT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMK','01','VMK_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMK_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMK','02','VMK_CODCLI','C',6,,'Cliente','Cliente','Cliente','Código do Cliente','Código do Cliente','Código do Cliente','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código do cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMK_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMK','03','VMK_PAISEQ','C',3,,'Propr.Agric.','Propr.Agric.','Propr.Agric.','Propriedade Agricola','Propriedade Agricola','Propriedade Agricola','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a propriedade ","agricola."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMK_PAISEQ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMK','04','VMK_CODSEQ','C',3,,'Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código sequencial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMK_CODSEQ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMK','05','VMK_CODCUL','C',10,,'Cód Cultura','Cód Cultura','Cód Cultura','Código da Cultura','Código da Cultura','Código da Cultura','@!','vazio() .or. FG_Seek("VX5","'+"'003'"+'+M->VMK_CODCUL",1,.f.,"VMK_DESCUL","VX5_DESCRI")',X3_USADO_EMUSO,,'VX5AUX',1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código da cultura."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMK_CODCUL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMK','06','VMK_DESCUL','C',20,,'Cultura','Cultura','Cultura','Cultura','Cultura','Cultura','@!',,X3_USADO_EMUSO,'if(!Inclui,Posicione("VX5",1,xFilial("VX5")+'+'"003"'+'+VMK->VMK_CODCUL,"VX5_DESCRI"),"")',,1,X3_RESER,,,,'S','V','V',,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a descrição da cultura."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMK_DESCUL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMK','07','VMK_ANO','C',4,,'Ano Produção','Ano Produção','Ano Produção','Ano Produção','Ano Produção','Ano Produção','@E 9999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o ano de produção."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMK_ANO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMK','08','VMK_SAFRA','C',1,,'Safra','Safra','Safra','Safra','Safra','Safra','@E 9',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a safra."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMK_SAFRA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMK','09','VMK_INIPLA','D',8,,'Iníc Plantio','Iníc Plantio','Iníc Plantio','Início do Plantio','Início do Plantio','Início do Plantio','',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a data de inicio do ","plantio."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMK_INIPLA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMK','10','VMK_FIMPLA','D',8,,'Fim Plantio','Fim Plantio','Fim Plantio','Fim Plantio','Fim Plantio','Fim Plantio','',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a data de final do ","plantio."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMK_FIMPLA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMK','11','VMK_UNIDAD','C',2,,'Unidades','Unidades','Unidades','Unidades','Unidades','Unidades','@!','ExistCpo("SAH")',X3_USADO_EMUSO,,'SAH',1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o valor da unidade."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMK_UNIDAD",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMK','12','VMK_PRODUC','N',9,,'Produção','Produção','Produção','Produção','Produção','Produção','@E 999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o valor da produção."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMK_PRODUC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMK','13','VMK_INICOL','D',8,,'InicColheita','InicColheita','InicColheita','Inicio Colheita','Inicio Colheita','Inicio Colheita','',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a data de inicio ","da colheita."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMK_INICOL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMK','14','VMK_FIMCOL','D',8,,'Fim Colheita','Fim Colheita','Fim Colheita','Fim Colheita','Fim Colheita','Fim Colheita','',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a data de final ","da colheita."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMK_FIMCOL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMK','15','VMK_ESTOQU','N',9,,'Estoque','Estoque','Estoque','Estoque','Estoque','Estoque','@E 999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a quantidade em ","estoque."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMK_ESTOQU",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMK','16','VMK_CUSPRV','N',12,2,'Custo Previs','Custo Previs','Custo Previs','Custo Previsto','Custo Previsto','Custo Previsto','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o valor do custo ","previsto"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMK_CUSPRV",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMK','17','VMK_VUNIVD','N',12,2,'Vlr Unit Vda','Vlr Unit Vda','Vlr Unit Vda','Valor Unit Venda','Valor Unit Venda','Valor Unit Venda','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o valor unitário da venda."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMK_VUNIVD",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMK','18','VMK_LOGALT','C',40,,'Log Alter','Log Alter','Log Alter','Log de Alteração','Log de Alteração','Log de Alteração','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Log de Alteração."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMK_LOGALT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMK','19','VMK_ARECUL','N',7,2,'Area Cultivada','Area Cultivada','Area Cultivada','Area Cultivada','Area Cultivada','Area Cultivada','@E 9,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a quantidade de area ","cultivada."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMK_ARECUL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VML','01','VML_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVML_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VML','02','VML_CODCLI','C',6,,'Cliente','Cliente','Cliente','Código do Cliente','Código do Cliente','Código do Cliente','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código do cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVML_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VML','03','VML_CODSEQ','C',3,,'Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código sequencial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVML_CODSEQ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VML','04','VML_ESPECI','C',1,,'Espécie','Espécie','Espécie','Espécie','Espécie','Espécie','@!','Pertence("0123456789")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0=Corte;1=Leite;2=Suíno;3=Aves;4=Equinos;5=Ovinos;6=Caprinos;7=Bufalinos;8=Peixes;9=outros','0=Corte;1=Leite;2=Suíno;3=Aves;4=Equinos;5=Ovinos;6=Caprinos;7=Bufalinos;8=Peixes;9=outros','0=Corte;1=Leite;2=Suíno;3=Aves;4=Equinos;5=Ovinos;6=Caprinos;7=Bufalinos;8=Peixes;9=outros',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o tipo de espécie."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVML_ESPECI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VML','05','VML_ANO','C',4,,'Ano','Ano','Ano','Ano','Ano','Ano','@E 9999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o ano."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVML_ANO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VML','06','VML_PRMDVD','N',12,2,'Prç Méd Vda','Prç Méd Vda','Prç Méd Vda','Preço Médio de Venda','Preço Médio de Venda','Preço Médio de Venda','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o preço médio de venda."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVML_PRMDVD",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VML','07','VML_CUSANO','N',12,2,'Custo Anual','Custo Anual','Custo Anual','Custo Anual','Custo Anual','Custo Anual','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o valor do custo anual."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVML_CUSANO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VML','08','VML_QTDANI','N',5,,'Qtd Animais','Qtd Animais','Qtd Animais','Qtd de Animais','Qtd de Animais','Qtd de Animais','@E 99999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a quantidade de animais."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVML_QTDANI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VML','09','VML_CUSPRO','N',12,2,'Custo Produc','Custo Produc','Custo Produc','Custo de Produção','Custo de Produção','Custo de Produção','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o valor do custo de ","produção."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVML_CUSPRO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VML','10','VML_ANIVDA','N',5,,'AnimVend/Ano','AnimVend/Ano','AnimVend/Ano','Animais Vendidos/Ano','Animais Vendidos/Ano','Animais Vendidos/Ano','@E 99999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui quantidade de animais ","vendidos."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVML_ANIVDA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VML','11','VML_OUTREC','N',12,2,'Outras Receit','Outras Receit','Outras Receit','Outras Receitas','Outras Receitas','Outras Receitas','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o valor de outras ","receitas."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVML_OUTREC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VML','12','VML_PMDCAB','N',7,2,'Peso Méd/Cab','Peso Méd/Cab','Peso Méd/Cab','Peso Médio/Cabeça','Peso Médio/Cabeça','Peso Médio/Cabeça','@E 9,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o peso médio por ","cabeça."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVML_PMDCAB",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VML','13','VML_QTDMAT','N',5,,'Qtd Matrizes','Qtd Matrizes','Qtd Matrizes','Qtd de Matrizes','Qtd de Matrizes','Qtd de Matrizes','@E 99999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a quantidade de matrizes."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVML_QTDMAT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VML','14','VML_QTDLTD','N',3,,'QtdLtCab/Dia','QtdLtCab/Dia','QtdLtCab/Dia','Qtde Litros Cabeça/Dia','Qtde Litros Cabeça/Dia','Qtde Litros Cabeça/Dia','@E 999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a quantidade litros ","por cabeça/dia."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVML_QTDLTD",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VML','15','VML_PRVDKG','N',12,2,'Prç Vd Kg/Ar','Prç Vd Kg/Ar','Prç Vd Kg/Ar','Preço Vda Kg/Arroba','Preço Vda Kg/Arroba','Preço Vda Kg/Arroba','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o preço de venda por ","Kg/Arroba."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVML_PRVDKG",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VML','16','VML_VUNMAT','N',12,2,'Vl Un Matriz','Vl Un Matriz','Vl Un Matriz','Valor Unitário Matriz','Valor Unitário Matrizes','Valor Unitário Matrizes','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a valor unitário da matriz."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVML_VUNMAT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VML','17','VML_PMDLIT','N',5,2,'Prç MédLitro','Prç MédLitro','Prç MédLitro','Preço Médio Litro','Preço Médio Litro','Preço Médio Litro','@E 99.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o preço médio por litro."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVML_PMDLIT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VML','18','VML_SISCRI','C',1,,'Sist Criação','Sist Criação','Sist Criação','Sistema de Criação','Sistema de Criação','Sistema de Criação','@!','Pertence("12")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'1=Confinamento;2=Extensivo','1=Confinamento;2=Extensivo','1=Confinamento;2=Extensivo',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o sistema de criação."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVML_SISCRI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VML','19','VML_INTEGR','C',1,,'Integração?','Integração?','Integração?','Integração','Integração','Integração','@!','Pertence("01")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'1=Sim;0=Não','1=Sim;0=Não','1=Sim;0=Não',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui se é uma integração."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVML_INTEGR",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VML','20','VML_PRMDKG','N',7,2,'PrçMédKg/Arr','PrçMédKg/Arr','PrçMédKg/Arr','Preço Médio Kg/Arroba','Preço Médio Kg/Arroba','Preço Médio Kg/Arroba','@E 9,999.99	',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o preço médio por ","Kg/Arroba."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVML_PRMDKG",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VML','21','VML_RACA','C',30,,'Raça','Raça','Raça','Raça do Animal','Raça do Animal','Raça do Animal','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a raça do animal."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVML_RACA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VML','22','VML_VACLAC','N',5,,'Lactação','Lactação','Lactação','Animais em Lactação','Animais em Lactação','Animais em Lactação','@E 99999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,'M->VML_ESPECI $ "167"',,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a quantidade de animais ","em lactação."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVML_VACLAC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VML','23','VML_LOGALT','C',40,,'Log Alter','Log Alter','Log Alter','Log de Alteração','Log de Alteração','Log de Alteração','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Log de Alteração."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVML_LOGALT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMM','01','VMM_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMM_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMM','02','VMM_CODCLI','C',6,,'Cliente','Cliente','Cliente','Código do Cliente','Código do Cliente','Código do Cliente','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código do cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMM_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMM','03','VMM_CODSEQ','C',3,,'Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código sequencial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMM_CODSEQ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMM','04','VMM_PARTIC','C',40,,'Participante','Participante','Participante','Participante','Participante','Participante','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o participante."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMM_PARTIC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMM','05','VMM_TIPO','C',1,,'Tipo','Tipo','Tipo','Tipo','Tipo','Tipo','@!','Pertence("01")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0=Físico;1=Jurídico','0=Físico;1=Jurídico','0=Físico;1=Jurídico',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o tipo de pessoa."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMM_TIPO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMM','06','VMM_CGC','C',14,,'CPF/CNPJ','CPF/CNPJ','CPF/CNPJ','CPF/CNPJ','CPF/CNPJ','CPF/CNPJ','@!','CGC(M->VMM_CGC)',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o CPF ou CGC."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMM_CGC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMM','07','VMM_PERPAR','N',6,2,'% Participação','% Participação','% Participação','% Participação','% Participação','% Participação','@E 999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o percentual de ","participação."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMM_PERPAR",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMM','08','VMM_REGEXP','C',1,0,'Reg. Explor.','Reg. Explor.','Reg. Explor.','Regime de exploração','Regime de exploração','Regime de exploração','@!','Pertence("123")',X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R',,,'1=Individual;2=Familiar;3=Parceria/Condominio','1=Individual;2=Familiar;3=Parceria/Condominio','1=Individual;2=Familiar;3=Parceria/Condominio',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o regime de","exploração."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMM_REGEXP",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMM','09','VMM_LOGALT','C',40,,'Log Alter','Log Alter','Log Alter','Log de Alteração','Log de Alteração','Log de Alteração','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Log de Alteração."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMM_LOGALT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMN','01','VMN_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMN_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMN','02','VMN_CODCLI','C',6,,'Cliente','Cliente','Cliente','Código do Cliente','Código do Cliente','Código do Cliente','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código do cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMN_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMN','03','VMN_CODSEQ','C',3,,'Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código sequencial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMN_CODSEQ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMN','04','VMN_NOMCRE','C',20,,'Nome','Nome','Nome','Nome do Credor','Nome do Credor','Nome do Credor','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o nome do credor."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMN_NOMCRE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMN','05','VMN_MODEND','C',10,,'Modalidade','Modalidade','Modalidade','Modalidade de Dívida','Modalidade de Dívida','Modalidade de Dívida','@!','FG_Seek("VX5","'+"'001'"+'+M->VMN_MODEND",1,.f.,"VMN_DESMDE","VX5_DESCRI")',X3_USADO_EMUSO,,'VX5AUX',1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o modelo de endividamento."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMN_MODEND",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMN','06','VMN_DESMDE','C',20,,'Descrição','Descrição','Descrição','Descrição do Compromisso','Descrição do Compromisso','Descrição do Compromisso','@!',,X3_USADO_EMUSO,'if(!Inclui,Posicione("VX5",1,xFilial("VX5")+'+'"001"'+'+VMN->VMN_MODEND,"VX5_DESCRI"),"")',,1,X3_RESER,,,,'S','V','V',,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a descrição ","do modelo do endividamento."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMN_DESMDE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMN','07','VMN_SDODEV','N',12,2,'Sdo Devedor','Sdo Devedor','Sdo Devedor','Saldo Devedcor','Saldo Devedcor','Saldo Devedcor','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui valor do saldo devedor."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMN_SDODEV",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMN','08','VMN_PARRES','N',5,,'Parc Restant','Parc Restant','Parc Restant','Parcelas Restantes','Parcelas Restantes','Parcelas Restantes','@E 99999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a quantidade de parcelas ","restantes."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMN_PARRES",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMN','09','VMN_VALPAR','N',12,2,'Vlr  Parcela','Vlr  Parcela','Vlr  Parcela','Valor da Parcela','Valor da Parcela','Valor da Parcela','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o valor da parcela."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMN_VALPAR",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMN','10','VMN_VENDIV','D',8,,'Venc Fin Dív','Venc Fin Dív','Venc Fin Dív','Vencimento Final da Dívida','Vencimento Final da Dívida','Vencimento Final da Dívida','',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a data de vencimento final ","da dívida."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMN_VENDIV",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMN','11','VMN_GARANT','C',30,,'Garantia','Garantia','Garantia','Garantia','Garantia','Garantia','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a garantia."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMN_GARANT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMN','12','VMN_LOGALT','C',40,,'Log Alter','Log Alter','Log Alter','Log de Alteração','Log de Alteração','Log de Alteração','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Log de Alteração."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMN_LOGALT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMO','01','VMO_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMO_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMO','02','VMO_CODCLI','C',6,,'Cliente','Cliente','Cliente','Código do Cliente','Código do Cliente','Código do Cliente','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código do cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMO_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMO','03','VMO_CODSEQ','C',3,,'Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código sequencial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMO_CODSEQ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMO','04','VMO_LOCFAZ','C',30,,'Localização','Localização','Localização','Localização/Fazenda','Localização/Fazenda','Localização/Fazenda','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a localização da Fazenda."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMO_LOCFAZ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMO','05','VMO_ARETOT','N',7,2,'Area total','Area total','Area total','Area total','Area total','Area total','@E 9,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a quantidade total da ","area."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMO_ARETOT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMO','06','VMO_MATRIC','C',20,,'Matrícula','Matrícula','Matrícula','Matrícula','Matrícula','Matrícula','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o número da matrícula."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMO_MATRIC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMO','07','VMO_VALTOT','N',12,2,' Valor Total','Valor Total','Valor Total','Valor Total','Valor Total','Valor Total','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o número da matrícula."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMO_VALTOT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMO','08','VMO_VENFIN','D',8,,' Vencto Final','Vencto Final','Vencto Final','Vencto Final','Vencto Final','Vencto Final','',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a data do vencimento final."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMO_VENFIN",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMO','09','VMO_FORPAG','C',40,,'Forma Pagto','Forma Pagto','Forma Pagto','Forma Pagto','Forma Pagto','Forma Pagto','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a forma de pagamento."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMO_FORPAG",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMO','10','VMO_LOGALT','C',40,,'Log Alter','Log Alter','Log Alter','Log de Alteração','Log de Alteração','Log de Alteração','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Log de Alteração."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMO_LOGALT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMP','01','VMP_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMP_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMP','02','VMP_CODCLI','C',6,,'Cliente','Cliente','Cliente','Código do Cliente','Código do Cliente','Código do Cliente','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código do cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMP_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMP','03','VMP_CODSEQ','C',3,,'Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código sequencial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMP_CODSEQ",aHelpPor,aHelpEng,aHelpSpa,.T.)

//Aadd(aSX3,{'VMP','04','VMP_ANO','C',4,,'Ano','Ano','Ano','Ano','Ano','Ano','@E 9999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
//aHelpPor :=	{"Informe ano de referência"}
//aHelpSpa :=	aHelpEng := aHelpPor
//PutHelp("PVMP_ANO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMP','05','VMP_DESPRS','C',30,,'Descrição','Descrição','Descrição','Descrição do Produto','Descrição do Produto','Descrição do Produto','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a descrição do produto."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMP_DESPRS",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMP','06','VMP_TIPPRS','C',30,,'Tipo','Tipo','Tipo','Tipo','Tipo','Tipo','@!','Pertence("01")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0=Produto;1=Serviço','0=Produto;1=Serviço','0=Produto;1=Serviço',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o tipo do produto."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMP_TIPPRS",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMP','07','VMP_PERFAT','N',6,2,'%Faturamento','%Faturamento','%Faturamento','%Faturamento','%Faturamento','%Faturamento','@E 999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o percentual de ","faturamento."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMP_PERFAT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMP','08','VMP_LOGALT','C',40,,'Log Alter','Log Alter','Log Alter','Log de Alteração','Log de Alteração','Log de Alteração','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Log de Alteração."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMP_LOGALT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMQ','01','VMQ_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMQ_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMQ','02','VMQ_CODCLI','C',6,,'Cliente','Cliente','Cliente','Código do Cliente','Código do Cliente','Código do Cliente','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código do cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMQ_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMQ','03','VMQ_PAISEQ','C',3,,'Princ.Prod.','Princ.Prod.','Princ.Prod.','Principais Produto/Serviço','Principais Produto/Serviço','Principais Produto/Serviço','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código ","principal produto e serviço."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMQ_PAISEQ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMQ','04','VMQ_CODSEQ','C',3,,'Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código sequencial"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMQ_CODSEQ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMQ','06','VMQ_NOMCON','C',40,,'Nome','Nome','Nome','Nome do Contratante','Nome do Contratante','Nome do Contratante','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o nome do contratante."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMQ_NOMCON",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMQ','07','VMQ_AREA','N',7,2,'Area (ha)','Area (ha)','Area (ha)','Area (ha)','Area (ha)','Area (ha)','@E 9,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a quantidade de area."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMQ_AREA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMQ','08','VMQ_HORAS','N',9,,'horas','horas','horas','horas','horas','horas','@E 999999:99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a quantidade de horas ","prestadas."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMQ_HORAS",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMQ','09','VMQ_CIDADE','C',30,,'Cidade','Cidade','Cidade','Cidade','Cidade','Cidade','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o nome cidade."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMQ_CIDADE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMQ','10','VMQ_RECTTA','N',12,2,'Rec  Anual','Rec  Anual','Rec  Anual','Receita Total Anual','Receita Total Anual','Receita Total Anual','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o valor de receita total ","anual."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMQ_RECTTA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMQ','11','VMQ_CUSTTA','N',12,2,'Cus Anual','Cus Anual','Cus Anual','Custo Total Anual','Custo Total Anual','Custo Total Anual','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o valor do custo total ","anual."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMQ_CUSTTA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMQ','12','VMQ_LOGALT','C',40,,'Log Alter','Log Alter','Log Alter','Log de Alteração','Log de Alteração','Log de Alteração','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Log de Alteração."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMQ_LOGALT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMR','01','VMR_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMR_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMR','02','VMR_CODCLI','C',6,,'Cliente','Cliente','Cliente','Código do Cliente','Código do Cliente','Código do Cliente','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código do cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMR_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMR','03','VMR_CODSEQ','C',3,,'Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código sequencial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMR_CODSEQ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMR','04','VMR_NOME','C',40,,'Razão Social','Razão Social','Razão Social','Razão Social','Razão Social','Razão Social','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a razão social."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMR_NOME",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMR','05','VMR_PATLIQ','N',12,2,'PatrimonioLq','PatrimonioLq','PatrimonioLq','Patrimonio Líquido','Patrimonio Líquido','Patrimonio Líquido','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o valor do patrimôni ","líquido."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMR_PATLIQ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMR','06','VMR_PPACAP','N',6,2,'%PartCapital','%PartCapital','%PartCapital','% Participação no Capital','% Participação no Capital','% Participação no Capital','@E 999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o % de Participação no ","capital."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMR_PPACAP",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMR','07','VMR_CNPJ','C',14,,'CNPJ','CNPJ','CNPJ','CNPJ','CNPJ','CNPJ','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o CNPJ da empresa."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMR_CNPJ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMR','08','VMR_DATFUN','D',8,,'Dt Fundação','Dt Fundação','Dt Fundação','Data Fundação','Data Fundação','Data Fundação','',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a data de fundação"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMR_DATFUN",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMR','09','VMR_ATIVID','C',6,,'Atividade','Atividade','Atividade','Atividade','Atividade','Atividade','@!','FG_Seek("SX5","'+"'T3'"+'+M->VMR_ATIVID",1,.f.,"VMR_DESCRI","X5_DESCRI")',X3_USADO_EMUSO,,'T3',1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o ramo de atividade."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMR_ATIVID",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMR','10','VMR_DESCRI','C',30,,'Descrição','Descrição','Descrição','Descrição','Descrição','Descrição','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a descrição."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMR_DESCRI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMR','11','VMR_FATANU','N',12,2,'Fatur Anual','Fatur Anual','Fatur Anual','Faturamento Anual','Faturamento Anual','Faturamento Anual','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o faturamento anual ","da empresa"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMR_FATANU",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMR','12','VMR_TIPPAR','C',1,,'TpParticipa','TpParticipa','TpParticipa','Tipo de Participação','Tipo de Participação','Tipo de Participação','@!','Pertence("01")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0=Coligada;1=Participação','0=Coligada;1=Participação','0=Coligada;1=Participação',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o tipo de ","participação."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMR_TIPPAR",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMR','13','VMR_LOGALT','C',40,,'Log Alter','Log Alter','Log Alter','Log de Alteração','Log de Alteração','Log de Alteração','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Log de Alteração."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMR_LOGALT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMS','01','VMS_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMS_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMS','02','VMS_CODCLI','C',6,,'Cliente','Cliente','Cliente','Código do Cliente','Código do Cliente','Código do Cliente','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código do cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMS_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMS','03','VMS_CODSEQ','C',3,,'Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código sequencial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMS_CODSEQ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMS','04','VMS_ANO','C',4,,'Ano','Ano','Ano','Ano','Ano','Ano','!!!!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o ano."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMS_ANO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMS','04','VMS_NOME','C',30,,'Fte Pagadora','Fte Pagadora','Fte Pagadora','Fonte Pagadora','Fonte Pagadora','Fonte Pagadora','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui qual a fonte ","pagadora."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMS_NOME",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMS','05','VMS_TIPO','C',1,,'Tipo','Tipo','Tipo','Tipo','Tipo','Tipo','@!','Pertence("01")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0=Físico;1=Jurídico','0=Físico;1=Jurídico','0=Físico;1=Jurídico',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o tipo de pessoa."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMS_TIPO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMS','06','VMS_CGC','C',14,,'CPF/CNPJ','CPF/CNPJ','CPF/CNPJ','CPF/CNPJ','CPF/CNPJ','CPF/CNPJ','@!','CGC(M->VMS_CGC)',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o CPF ou CPNJ."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMS_CGC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMS','07','VMS_RECANO','N',12,2,'Rec Anual','Rec Anual','Rec Anual','Receita Anual','Receita Anual','Receita Anual','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o valor da receita anual."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMS_RECANO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMS','08','VMS_LOGALT','C',40,,'Log Alter','Log Alter','Log Alter','Log de Alteração','Log de Alteração','Log de Alteração','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Log de Alteração."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMS_LOGALT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMT','01','VMT_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMT_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMT','02','VMT_CODCLI','C',6,,'Cliente','Cliente','Cliente','Código do Cliente','Código do Cliente','Código do Cliente','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código do cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMT_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMT','03','VMT_CODSEQ','C',3,,'Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código sequencial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMT_CODSEQ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMT','04','VMT_ESPECI','C',1,,'Espécie','Espécie','Espécie','Espécie','Espécie','Espécie','@!','Pertence("0123456789")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0=Corte;1=Leite;2=Suíno;3=Aves;4=Equinos;5=Ovinos;6=Caprinos;7=Bufalinos;8=Peixes;9=outros','0=Corte;1=Leite;2=Suíno;3=Aves;4=Equinos;5=Ovinos;6=Caprinos;7=Bufalinos;8=Peixes;9=outros','0=Corte;1=Leite;2=Suíno;3=Aves;4=Equinos;5=Ovinos;6=Caprinos;7=Bufalinos;8=Peixes;9=outros',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui qual a espécie."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMT_ESPECI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMT','05','VMT_VALLIQ','N',12,2,'Vlr Líquido','Vlr Líquido','Vlr Líquido','Vlr Líquido','Vlr Líquido','Vlr Líquido','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o valor líquido."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMT_VALLIQ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMT','06','VMT_CONTRA','C',40,,'Contratante','Contratante','Contratante','Contratante','Contratante','Contratante','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o nome do contratante."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMT_CONTRA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMT','07','VMT_QTDANI','N',5,,'Qtd Animais','Qtd Animais','Qtd Animais','Quantidade de  Animais','Quantidade de  Animais','Quantidade de  Animais','@E 99999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a quantidade de animais."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMT_QTDANI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMT','08','VMT_LOGALT','C',40,,'Log Alter','Log Alter','Log Alter','Log de Alteração','Log de Alteração','Log de Alteração','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Log de Alteração."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMT_LOGALT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMU','01','VMU_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMU_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMU','02','VMU_CODCLI','C',6,,'Cliente','Cliente','Cliente','Código do Cliente','Código do Cliente','Código do Cliente','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código do cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMU_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMU','03','VMU_ECLIEN','C',1,,'É cliente','É cliente','É cliente','É cliente','É cliente','É cliente','@!','Pertence("01")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'1=Sim;0=Não','1=Sim;0=Não','1=Sim;0=Não',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui se é um cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMU_ECLIEN",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMU','04','VMU_PAGPON','C',1,,'Pontual','Pontual','Pontual','Paga pontualmente','Paga pontualmente','Paga pontualmente','@!','Pertence("01")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'1=Sim;0=Não','1=Sim;0=Não','1=Sim;0=Não',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui se o cliente paga ","pontualmente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMU_PAGPON",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMU','05','VMU_EXPAGR','C',1,,'Exp Agricult','Exp Agricult','Exp Agricult','Experiência na agricultura','Experiência na agricultura','Experiência na agricultura','@!','Pertence("012")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0=menos de 5;1=de 5 a 10 anos;2=acima de 10 anos','0=menos de 5;1=de 5 a 10 anos;2=acima de 10 anos','0=menos de 5;1=de 5 a 10 anos;2=acima de 10 anos',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui se qual a experiência ","na agricultura."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMU_EXPAGR",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMU','06','VMU_CONCEI','C',20,,'Conceito','Conceito','Conceito','Conceito','Conceito','Conceito','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a quantidade de conceito"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMU_CONCEI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMU','07','VMU_DTPRCP','D',8,,'Primeira Cpa','Primeira Cpa','Primeira Cpa','Data da Primeira Compra','Data da Primeira Compra','Data da Primeira Compra','',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a data da primeiro compra."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMU_DTPRCP",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMU','08','VMU_POLEXP','C',1,,'Polit Expost','Polit Expost','Polit Expost','Politicamente Exposto - BACEN 3339/06','Politicamente Exposto - BACEN 3339/06','Politicamente Exposto - BACEN 3339/06','@!','Pertence("01")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'1=Sim;0=Não','1=Sim;0=Não','1=Sim;0=Não',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe se é politicamente exposto."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMU_POLEXP",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMU','09','VMU_MOTOBS','M',70,,'Motivo','Motivo','Motivo','Motivo','Motivo','Motivo','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o motivo."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMU_MOTOBS",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMU','10','VMU_IREOBS','M',70,,'Informações Relevantes','Informações Relevantes','Informações Relevantes','Informações Relevantes','Informações Relevantes','Informações Relevantes','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui as informações relevantes."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMU_IREOBS",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMU','11','VMU_PCOOBS','M',70,,'Parecer Concessionário','Parecer Concessionário','Parecer Concessionário','Parecer Concessionário','Parecer Concessionário','Parecer Concessionário','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o parecer do concessionário."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMU_PCOOBS",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMU','12','VMU_LOGALT','C',40,,'Log Alter','Log Alter','Log Alter','Log de Alteração','Log de Alteração','Log de Alteração','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Log de Alteração."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMU_LOGALT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMV','01','VMV_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMV_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMV','02','VMV_CODCLI','C',6,,'Cliente','Cliente','Cliente','Código do Cliente','Código do Cliente','Código do Cliente','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código do cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMV_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMV','03','VMV_CODSEQ','C',3,,'Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código sequencial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMV_CODSEQ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMV','04','VMV_TIPINS','C',10,,'Tipo Infra','Tipo Infra','Tipo Infra','Tipo de Infra','Tipo de Infra','Tipo de Infra','@!','FG_Seek("VX5","'+"'002'"+'+M->VMV_TIPINS",1,.f.,"VMN_DESINF","VX5_DESCRI")',X3_USADO_EMUSO,,'VX5AUX',1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código sequencial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMV_TIPINS",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMV','05','VMV_DESINF','C',20,,'Descrição','Descrição','Descrição','Descrição do tipo de infra','Descrição do tipo de infra','Descrição do tipo de infra','@!',,X3_USADO_EMUSO,'if(!Inclui,Posicione("VX5",1,xFilial("VX5")+'+'"002"'+'+VMV->VMV_TIPINS,"VX5_DESCRI"),"")',,1,X3_RESER,,,,'S','V','V',,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a descrição ","do tipo de infra."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMV_DESINF",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMV','06','VMV_SITUAC','C',1,,'Situação','Situação','Situação','Situação','Situação','Situação','@!','Pertence("01")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0=Livre;1=Onerado','0=Livre;1=Onerado','0=Livre;1=Onerado',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a situação."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMV_SITUAC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMV','07','VMV_VALMER','N',12,2,'Vlr Mercado','Vlr Mercado','Vlr Mercado','Valor de mercado','Valor de mercado','Valor de mercado','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o valor da ","mercadoria."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMV_VALMER",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMV','08','VMV_CAPACI','N',9,2,'Capacid (Um)','Capacid (Um)','Capacid (Um)','Capacidade (Um)','Capacidade (Um)','Capacidade (Um)','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a capacidade (Unidade ","de medida)."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMV_CAPACI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMV','09','VMV_PRODUT','C',20,,'Produto','Produto','Produto','Produto','Produto','Produto','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o produto."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMV_PRODUT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMV','10','VMV_LOGALT','C',40,,'Log Alter','Log Alter','Log Alter','Log de Alteração','Log de Alteração','Log de Alteração','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Log de Alteração."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMV_LOGALT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMW','01','VMW_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMW_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMW','02','VMW_CODCLI','C',6,,'Cliente','Cliente','Cliente','Código do Cliente','Código do Cliente','Código do Cliente','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código do cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMW_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMW','03','VMW_PAISEQ','C',3,,'Benf.Instal','Benf.Instal','Benf.Instal','Benfeitoria e Instalações','Benfeitoria e Instalações','Benfeitoria e Instalações','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código Benfeitoria ","e Instalações"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMW_PAISEQ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMW','04','VMW_CODSEQ','C',3,,'Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código sequencial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMW_CODSEQ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMW','05','VMW_DESCRI','C',30,,'Descrição','Descrição','Descrição','Descrição','Descrição','Descrição','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a descrição."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMW_DESCRI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMW','06','VMW_VALMER','N',12,2,'Vlr mercado','Vlr mercado','Vlr mercado','Valor de mercado','Valor de mercado','Valor de mercado','@E 999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o valor de mercado."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMW_VALMER",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMW','07','VMW_LOGALT','C',40,,'Log Alter','Log Alter','Log Alter','Log de Alteração','Log de Alteração','Log de Alteração','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Log de Alteração."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMW_LOGALT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VC3','22','VC3_SITUAC','C',1,,'Situação','Situação','Situação','Situação','Situação','Situação','@!','Pertence("01")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0=Livre;1=Onerado','0=Livre;1=Onerado','0=Livre;1=Onerado',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a situação da frota."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVC3_SITUAC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VC3','23','VC3_VALMER','N',12,2,'V Mercadoria','V Mercadoria','V Mercadoria','Valor da Mercadoria','Valor da Mercadoria','Valor da Mercadoria','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o valor da mercadoria."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVC3_VALMER",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VC3','24','VC3_VALAQU','N',12,2,'Vlr Aquisição','Vlr Aquisição','Vlr Aquisição','Valor de Aquisição','Valor de Aquisição','Valor de Aquisição','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o valor de aquisição."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVC3_VALAQU",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VC3','25','VC3_ESTGER','C',1,,'Estado geral','Estado geral','Estado geral','Estado geral','Estado geral','Estado geral','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0=Bom;1=Medio;2=Ruim','0=Bom;1=Medio;2=Ruim','0=Bom;1=Medio;2=Ruim',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o estado geral."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVC3_ESTGER",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VC3','25','VC3_ESTGER','C',1,,'Estado geral','Estado geral','Estado geral','Estado geral','Estado geral','Estado geral','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0=Bom;1=Medio;2=Ruim','0=Bom;1=Medio;2=Ruim','0=Bom;1=Medio;2=Ruim',,,,,,'S',,,'N','N','N',})

Aadd(aSX3,{'VC3','26','VC3_FINANC','C',1,,'Financiado','Financiado','Financiado','Financiado','Financiado','Financiado','@!','pertence("01")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'1=Sim;0=Não','1=Sim;0=Não','1=Sim;0=Não',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui se é financiado."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVC3_FINANC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VC3','27','VC3_FORNEC','C',30,,'Fornecedor','Fornecedor','Fornecedor','Fornecedor','Fornecedor','Fornecedor','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o nome do fornecedor."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVC3_FORNEC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VC3','28','VC3_PERPAR','N',6,2,'% Parceria','% Parceria','% Parceria','% Parceria','% Parceria','% Parceria','@E 999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o percentual ","da parceria."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVC3_PERPAR",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VC3','29','VC3_PLAVEI','C',10,0,'Placa Veiculo','Placa Veiculo','Placa Veiculo','Placa Veiculo','Placa Veiculo','Placa Veiculo','@R! AAA-9999',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a placa do veículo."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVC3_PLAVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VC3','30','VC3_LOGALT','C',40,,'Log Alter','Log Alter','Log Alter','Log de Alteração','Log de Alteração','Log de Alteração','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Log de Alteração."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVC3_LOGALT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VP6','01','VP6_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVP6_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VP6','02','VP6_CODCLI','C',6,,'Cliente','Cliente','Cliente','Código do Cliente','Código do Cliente','Código do Cliente','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código do cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVP6_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VP6','03','VP6_CODSEQ','C',3,,'Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código sequencial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVP6_CODSEQ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VP6','04','VP6_CODBEM',,3,,,,,,,,'@!',,,,,,,,,,,,,,,,,,,,,,,,,,,,,})

Aadd(aSX3,{'VP6','05','VP6_DESBEM','C',40,,'Descrição','Descrição','Descrição','Descrição','Descrição','Descrição','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a descrição do bem."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVP6_DESBEM",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VP6','06','VP6_VALBEM','N',12,,'Valor Atual','Valor Atual','Valor Atual','Valor Atual','Valor Atual','Valor Atual','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',"A",,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o valor do bem."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVP6_VALBEM",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VP6','07','VP6_CARTOR','C',30,,'Cartório-Mun','Cartório-Mun','Cartório-Mun','Cartório (municipio)','Cartório (municipio)','Cartório (municipio)','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o municipo do ","cartorio."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVP6_CARTOR",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VP6','08','VP6_MATRIC','C',20,,'Matricula','Matricula','Matricula','Matricula','Matricula','Matricula','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a matrícula."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVP6_MATRIC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VP6','09','VP6_SITUAC','C',1,,'Situação','Situação','Situação','Situação','Situação','Situação','@!','Pertence("012")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0=Arrendado;1=Livre;2=Onerado','0=Arrendado;1=Livre;2=Onerado','0=Arrendado;1=Livre;2=Onerado',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a situação."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVP6_SITUAC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VP6','10','VP6_FAVORE','C',30,,'Favorecido','Favorecido','Favorecido','Favorecido','Favorecido','Favorecido','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o nome do ","favorecido."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVP6_FAVORE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VP6','10','VP6_PROPRI','C',30,,'Proprietario','Proprietario','Proprietario','Proprietario','Proprietario','Proprietario','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o nome do ","favorecido."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVP6_FAVORE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VP6','11','VP6_AREA','N',10,2,'Area (há)','Area (há)','Area (há)','Area (há)','Area (há)','Area (há)','@E 9,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a area."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVP6_AREA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VP6','12','VP6_CUSARR','N',12,2,'Cus Arrend','Cus Arrend','Cus Arrend','Custo de arrendamento','Custo de arrendamento','Custo de arrendamento','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o custo de ","arrendamento."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVP6_CUSARR",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VP6','13','VP6_PROPRI','C',30,,'Proprietário','Proprietário','Proprietário','Proprietário','Proprietário','Proprietário','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o nome do ","proprietário."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVP6_PROPRI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VP6','14','VP6_VENCTO','D',8,,'Vencimento','Vencimento','Vencimento','Vencimento','Vencimento','Vencimento','',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a data de vencimento."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVP6_VENCTO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VP6','15','VP6_TIPIMO','C',1,,'Tipo de Imovel','Tipo de Imovel','Tipo de Imovel','Tipo de Imovel','Tipo de Imovel','Tipo de Imovel','@!','Pertence("012")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0=Arrendado/Comodato;1=Rural;2=urbano','0=Arrendado/Comodato;1=Rural;2=urbano','0=Arrendado/Comodato;1=Rural;2=urbano',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o tipo de imovel."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVP6_TIPIMO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VP6','16','VP6_ARCULT','N',7,2,'Area Cultivada','Area Cultivada','Area Cultivada','Area Cultivada','Area Cultivada','Area Cultivada','@E 9,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a quantidade de ","area cultivada."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVP6_ARCULT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VP6','17','VP6_TITPRO','C',20,,'Tit Propried','Tit Propried','Tit Propried','Titulo de Propriedade','Titulo de Propriedade','Titulo de Propriedade','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o titulo de ","propriedade."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVP6_TITPRO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VP6','18','VP6_ARPAST','N',7,2,'Area Pastag','Area Pastag','Area Pastag','Area de Pastagem','Area de Pastagem','Area de Pastagem','@E 9,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a quantidade de ","area de pastagem."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVP6_ARPAST",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VP6','19','VP6_LOGALT','C',40,,'Log Alter','Log Alter','Log Alter','Log de Alteração','Log de Alteração','Log de Alteração','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Log de Alteração."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVP6_LOGALT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMX','01','VMX_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMX_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMX','02','VMX_CODCLI','C',6,,'Cliente','Cliente','Cliente','Código do Cliente','Código do Cliente','Código do Cliente','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código do cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMX_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMX','03','VMX_CODSEQ','C',3,,'Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código sequencial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMX_CODSEQ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMX','04','VMX_ATIVID','C',6,,'Atividade','Atividade','Atividade','Atividade','Atividade','Atividade','@!','FG_Seek("SX5","'+"'T3'"+'+M->VMX_ATIVID",1,.f.,"VMX_DESCRI","X5_DESCRI")',X3_USADO_EMUSO,,'T3',1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o ramo de ","atividade."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMX_ATIVID",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMX','05','VMX_DESCRI','C',30,,'Descrição','Descrição','Descrição','Descrição','Descrição','Descrição','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a descrição."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMX_DESCRI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMX','06','VMX_DATINI','D',8,,'Dt Inic Ativ','Dt Inic Ativ','Dt Inic Ativ','Data Início Atividade','Data Início Atividade','Data Início Atividade','',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a data de ","inicio de atividade."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMX_DATINI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMX','07','VMX_TIPATI','C',1,,'Tp Atividade','Tp Atividade','Tp Atividade','Tipo de Atividade','Tipo de Atividade','Tipo de Atividade','@!','Pertence("01")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0=Primária;1=Secundária','0=Primária;1=Secundária','0=Primária;1=Secundária',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o tipo de ","atividade."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMX_TIPATI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMX','08','VMX_LOGALT','C',40,,'Log Alter','Log Alter','Log Alter','Log de Alteração','Log de Alteração','Log de Alteração','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Log de Alteração."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMX_LOGALT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMZ','01','VMZ_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMZ_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMZ','02','VMZ_CODCLI','C',6,,'Cliente','Cliente','Cliente','Código do Cliente','Código do Cliente','Código do Cliente','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código do cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMZ_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMZ','03','VMZ_CODSEQ','C',3,,'Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o código sequencial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMZ_CODSEQ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMZ','04','VMZ_NOME','C',30,,'Sócio/Admin','Sócio/Admin','Sócio/Admin','Sócio/Administrador','Sócio/Administrador','Sócio/Administrador','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o nome do Sócio","/Administrador"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMZ_NOME",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMZ','05','VMZ_CAPITA','N',12,2,'Capital','Capital','Capital','Capital','Capital','Capital','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o valor do Capital","da Empresa"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMZ_CAPITA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMZ','06','VMZ_CGC','C',14,,'CPF/CNPJ','CPF/CNPJ','CPF/CNPJ','CPF/CNPJ','CPF/CNPJ','CPF/CNPJ','@!','CGC(M->VMZ_CGC)',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o CPF ou CGC."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMZ_CGC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMZ','07','VMZ_CARGO','C',20,,'Cargo','Cargo','Cargo','Cargo','Cargo','Cargo','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Cargo"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMZ_CARGO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMZ','08','VMZ_TIPO','C',1,,'Tipo','Tipo','Tipo','Tipo','Tipo','Tipo','@!','Pertence("01")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0=Sócio;1=Administrador','0=Sócio;1=Administrador','0=Sócio;1=Administrador',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Tipo"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMZ_TIPO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMZ','09','VMZ_PPACAP','N',6,2,'% Particip','% Particip','% Particip','% Participação no Capital','% Participação no Capital','% Participação no Capital','@E 999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o percentual de ","Participação no Capital."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMZ_PPACAP",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMZ','10','VMZ_FINMAN','C',10,,'Fim Mandato','Fim Mandato','Fim Mandato','Fim do Mandato','Fim do Mandato','Fim do Mandato','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Fim do Mandato."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMZ_FINMAN",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMZ','11','VMZ_LOGALT','C',40,,'Log Alter','Log Alter','Log Alter','Log de Alteração','Log de Alteração','Log de Alteração','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o Log de Alteração."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVMZ_LOGALT",aHelpPor,aHelpEng,aHelpSpa,.T.)


Aadd(aSX3,{'VC3',,'VC3_MODVEI',,30,,,,,,,,,'Empty(M->VC3_CODMAR) .OR. If(FG_VALIDA(,"VV2TM->VC3_CODMAR+VC3_MODVEI*","M->VC3_DESMOD:=VV2->VV2_DESMOD",.F.),.t.,.t.)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VC3',,'VC3_CODMAR',,,,,,,,,,,'Vazio() .OR. If(FG_VALIDA(,"VE1TM->VC3_CODMAR*","M->VC3_DESMAR:=VE1->VE1_DESMAR"),.t.,.t.)',X3_USADO_EMUSO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VC3',,'VC3_AQUNOS',,,,,,,,,,,,X3_USADO_EMUSO,,,,X3_RES,,,,,,,,,'0=Não;1=Sim','0=Não;1=Sim','0=Não;1=Sim',,,,,,,,,,,,})

dbSelectArea("SX3")
dbSetOrder(2)
cOrd := "ZZ"
if dbSeek("A1_RG")
	cOrd := SX3->X3_ORDEM
Endif

Aadd(aSX3,{'SA1',cOrd,'A1_MORGEXP','C',10,,'Orgão Exp.','Orgão Exp.','Orgão Exp.','Orgão Expedidor','Orgão Expedidor','Orgão Expedidor','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S','1',,'N','N','N',})
aHelpPor :=	{"Informe aqui o orgão expedidor."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PA1_MORGEXP",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'SA1',cOrd,'A1_MDTEXRG','D',8,,'Dt Expedic','Dt Expedic','Dt Expedic','Data de Expedição do Documento','Data de Expedição do Documento','Data de Expedição do Documento','@D',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S','1',,'N','N','N',})
aHelpPor :=	{"Informe a data de expedição do documento."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PA1_MDTEXRG",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'SA1',cOrd,'A1_MDATCAD','D',8,,'Dt Cadastro','Dt Cadastro','Dt Cadastro','Data de Cadastro','Data de Cadastro','Data de Cadastro','@D',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S','1',,'N','N','N',})
aHelpPor :=	{"Informe aqui a data do cadastro do ","Cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PA1_MDATCAD",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'SA1',cOrd,'A1_MNRJCOM','C',30,,'Rg Junta Com','Rg Junta Com','Rg Junta Com','Registro na Junta Comercial','Registro na Junta Comercial','Registro na Junta Comercial','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S','1',,'N','N','N',})
aHelpPor :=	{"Informe aqui o Número de Registro ","na Junta Comercial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PA1_MNRJCOM",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'SA1',cOrd,'A1_MDRJCOM','C',30,,'Dt Junta Com','Dt Junta Com','Dt Junta Com','Data do Registro na Junta Comercial','Data do Registro na Junta Comercial','Data do Registro na Junta Comercial','@D',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S','1',,'N','N','N',})
aHelpPor :=	{"Informe aqui a Data de Registro ","na Junta Comercial."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PA1_MDRJCOM",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'SA1',cOrd,'A1_MTIPCLI','C',1,,'Tp Cliente','Tp Cliente','Tp Cliente','Tipo do Cliente','Tipo do Cliente','Tipo do Cliente','@!','Pertence("01")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,'0=Fazenda;1=Filial;2=Matriz','0=Fazenda;1=Filial;2=Matriz','0=Fazenda;1=Filial;2=Matriz',,,,,,'S','1',,'N','N','N',})
aHelpPor :=	{"Informe aqui o Tipo do Cliente"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PA1_MTIPCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'SA1',cOrd,'A1_MSITE','C',30,,'Site','Site','Site','Site do Cliente','Site do Cliente','Site do Cliente','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S','1',,'N','N','N',})
aHelpPor :=	{"Informe aqui o Site do Cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PA1_MSITE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'SA1',cOrd,'A1_MSUCDE','C',30,,'Sucessora de','Sucessora de','Sucessora de','Sucessora de','Sucessora de','Sucessora de','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S','1',,'N','N','N',})
aHelpPor :=	{"Informe aqui a Sucessora."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PA1_MSUCDE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'SA1',cOrd,'A1_MGRUEMP','C',30,,'Grupo Empr','Grupo Empr','Grupo Empr','Grupo Empresarial','Grupo Empresarial','Grupo Empresarial','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S','1',,'N','N','N',})
aHelpPor :=	{"Informe aqui o nome Grupo Empresarial"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PA1_MGRUEMP",aHelpPor,aHelpEng,aHelpSpa,.T.)




dbSelectArea("SX3")
dbSetOrder(2)
if dbSeek("VP6_ULTATU")
	reclock("SX3",.f.,.t.)
	dbdelete()
	msunlock()
Endif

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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function UpdAtuSX6()
Local aSX6   := {}
Local aEstrut:= {}
Local nI      := 0
Local nJ      := 0
Local cTexto := ''

aEstrut:= { "X6_FIL"    ,"X6_VAR"    ,"X6_TIPO" ,"X6_DESCRIC","X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1"  ,;
            "X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA",;
			"X6_CONTENG","X6_PROPRI" ,"X6_PYME"}

AADD(aSx6,{space(FWSizeFilial()),"MV_MIL0008","C",;
			"Tipos de armazenagens",;
			"Tipos de armazenagens",;
			"Tipos de armazenagens",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_MIL0009","C",;
			"Tipos de Benef/Estufas",;
			"Tipos de Benef/Estufas",;
			"Tipos de Benef/Estufas",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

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
