#Include "Mata118.ch"
#INCLUDE "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MATA118  ³ Autor ³ Juan Jose Pereira      ³ Data ³ 21/03/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Digitacao de NF de Importacao                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Edson M.    ³30/11/98³18767A³Correcao para NF com mais de 100 itens.  ³±±
±±³Ana Claudia   ³22/12/98³XXXXXX³Inclusao de IFDEF SHELL.                 ³±±
±±³Fernando Joly ³08/02/99³XXXXXX³Permitir a  escolha do  Almoxarifado para³±±
±±³              ³        ³      ³Produtos Rejeitados pelo CQ (a118GravaD3)³±±
±±³Fernando Joly ³15/04/99³XXXXXX³Acerto de Macro para o PROTHEUS          ³±±
±±³Cesar Valadao ³22/11/99³25057A³Correcao de Duplicidade de Regs no SD3.  ³±±
±±³              ³        ³      ³Revisao de Entradas e Saidas no CQ.      ³±±
±±³Bruno Sobieski³13/12/99³Melhor³Correcao de valida‡”es para localiza‡”es,³±±
±±³              ³        ³      ³ considerar local quando mv_par08==1 .   ³±±
±±³Leonardo      ³18/02/00³xxxxxx³Substituir diretiva SPANISH por cPaisLoc ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MATA118

LOCAL cMarca
LOCAL cFiltraSF1
LOCAL aIndexSF1	:= {}

If cPaisLoc <> "BRA"
	Aviso('',STR0013,{'OK'},2,STR0014) //Use a rotina de inclusao de notas de entrada, selecionado o tipo DESPESAS, para incluir notas fiscais de DESPESAS. ### 'Rotina fora de uso'
	Return
Endif

PRIVATE bFiltraBrw := {|| Nil}
PRIVATE aSalvaBase[900] 				// Array utilizados em NFs com mais de 99 itens.
PRIVATE lMat118:=lAbandona:=.F.
PRIVATE nValDesp:=0
PRIVATE cTES:=""
PRIVATE aPar:=Array(6)
PRIVATE cCadastro:= OemToAnsi(STR0001)	//"Nota Fiscal de Importa‡„o"
PRIVATE lRefresh := .t.
PRIVATE lFormProp:=.F.	// verifica se form. proprio
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis usadas no MATA100.PRW                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cTipoNf	:='E'
PRIVATE lIntegracao := .F.
PRIVATE aNotas := {}
PRIVATE cCalcImpV:= GETMV("MV_GERIMPV")            // Internacionaliza‡„o
PRIVATE cMv_Par08
Private lA118Aglut := .F.
Private nMoedaCor := 1
PRIVATE aRotina   := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a existencia do parametro dos impostos variaveis.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄLucasÄÄÄÄÙ
If cPaisLoc != "BRA"
	PRIVATE aImpVarSF1 := {}, aImpVarSD1 := {0,0,0,0,0,{}}
	PRIVATE aImpVarDup := {}, aDescontos := {}
	PRIVATE cNFOri := Space(6), cSerieOri := Space(3)
	PRIVATE cCF := Space(3), nAliqImp := 0
	PRIVATE nValNeg := 0.00, nSeguro := 0.00
	PRIVATE aFieldTotais:={}, aHeadTotais:={}, aColsTotais:={}, aColsLbx1:={}
	PRIVATE aFieldImpostos:={}, aHeadImpostos:= {}, aColsImpostos:={}, aColsLbx2:={}
	PRIVATE aFieldLivros:={}, aHeadLivros:= {}, aColsLivros:={}, aColsLbx3:={}
	PRIVATE oLbx1, oLbx2, oLbx3
	PRIVATE aImps := {}, aRecnoSCM := {}
	PRIVATE l100 := .T.
	PRIVATE lFiltra:=.F.
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "BRA"
	aRotina := {	{ STR0002,"PesqBrw", 0 , 1},;			//"Pesquisar"
		{ STR0010,"A100Visual" ,0,2 } }		//"Visualizar"
Else
	aRotina := {	{ STR0002,"PesqBrw", 0 , 1},;			//"Pesquisar"
		{ STR0010,"A101Visual" ,0,2 } }		//"Visualizar"
Endif
If !(Pergunte("MTA114",.T.))
	Return
EndIf
aPar[1] := mv_par01
aPar[2] := mv_par02
aPar[3] := mv_par03
aPar[4] := mv_par04
aPar[5] := mv_par05
aPar[6] := mv_par06

cFiltraSF1	:= A118For()

If aPar[3] == 1
	AADD(aRotina, { OemToAnsi(STR0004),"A118Esto"  , 0 , 5})		//"Excluir NF Imp."
Else
	AADD(aRotina, { OemToAnsi(STR0005),"A118Nota"  , 0 , 6})		//"Gerar Nota Imp."
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa o filtro utilizando a funcao FilBrowse                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SF1")
dbSetOrder(1)
bFiltraBrw := {|| FilBrowse("SF1",@aIndexSF1,@cFiltraSF1) }
Eval(bFiltraBrw)

If BOF() .and. EOF()
	HELP(" ",1,"RECNO")
Else
	While .t.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Parametros do Grupo MTA118 no SX1                   ³
		//³ 01 TES?              mv_par01                       ³
		//³ 02 Valor Desp?       mv_par02                       ³
		//³ 03 Cod.Forn.Import.? mv_par03                       ³
		//³ 04 Loj.Forn.Import.? mv_par04                       ³
		//³ Numero NF Import.  ? mv_par05                       ³
		//³ Serie NF Import?     mv_par06                       ³
		//³ Form. Proprio  ?     mv_par07    Sim X Nao          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aPar[3]==2
			If !Pergunte("MTA118",.T.)
				Return
			Endif
		Else
			Pergunte("MTA118",.F.)
		Endif
		
		If Empty(mv_par01)
			Help(" ",1,"A118TES")
			Loop
		Endif
		
		If mv_par02<=0
			Help(" ",1,"A118VAL")
			Loop
		Endif
		
		If !(SF4->(dbSeek(xFilial("SF4")+mv_par01)))
			Help(" ",1,".MTA11801.")
			Loop
		Else
			If cPaisLoc <> "BRA".And.SF4->F4_ESTOQUE # "S"
				If !MsgYesNo(OemtoAnsi(STR0011),OemToAnsi(STR0012)) //"El TES ingresado no actualiza Stocks, lo que significa que " + CHR(10)+CHR(13)+"tampoco actualizar  costos. "+CHR(10)+CHR(13)+"¨ Desea continuar con este TES ? " # "Modifique el TES"
					Loop
				Endif
			Endif
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona arquivo de Fornecedores (Importadora)    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SA2")
		If !dbSeek(xFilial()+mv_par03+mv_par04)
			Help(" ",1,"NOIMPORT")
			Loop
		Endif
		
		nReducao  := 1
		cTES      := mv_par01
		nValDesp  := mv_par02
		cNFiscal  := mv_par05
		cSerie    := mv_par06
		ca100For  := mv_par03
		dDEmissao := dDataBase
		cLoja     := mv_par04
		lFormProp := (mv_par07==1)
		cMv_Par08 := MV_PAR08
		lA118Aglut := (mv_par08==1)
		
		If Empty(cNFiscal)
			Help(" ",1,"F1_DOC")
			Loop
		Endif
		
		If aPar[3] == 2
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Abre o arquivo SF1 sem filtros com outro Alias.              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ChkFile("SF1",.F.,"ARQF1")
			dbSelectArea("ARQF1")
			dbSetOrder(1)
			#IFDEF SHELL
				If !lFormProp.And.dbSeek(xFilial("SF1")+cNFiscal+cSerie+ca100For+cLoja,.F.) .And. ARQF1->F1_CANCEL != "S"
					HELP(" ",1,"A118EXIST")
					dbSelectArea("ARQF1")
					dbCloseArea()
					dbSelectArea("SF1")
					Loop
				Endif
			#ELSE
				If !lFormProp.And.dbSeek(xFilial("SF1")+cNFiscal+cSerie+ca100For+cLoja,.F.)
					If cPaisLoc == "BRA"
						HELP(" ",1,"A118EXIST")
						dbSelectArea("ARQF1")
						dbCloseArea()
						dbSelectArea("SF1")
						Loop
					Else
						While !EOF().And.xFilial("SF1")+cNFiscal+cSerie+ca100For+cLoja==;
								F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA
							If Alltrim(F1_ESPECIE) $ "NF!FT!  "
								Exit
							Endif
							DbSkip()
						Enddo
						If !EOF().And.xFilial("SF1")+cNFiscal+cSerie+ca100For+cLoja==;
								F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA.And.Alltrim(F1_ESPECIE) $ "NF!FT!  "
							HELP(" ",1,"A118EXIST")
							dbSelectArea("ARQF1")
							dbCloseArea()
							dbSelectArea("SF1")
							Loop
						Endif
					Endif
				Endif
			#ENDIF
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Restaura a integridade.                                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("ARQF1")
			dbCloseArea()
			dbSelectArea("SF1")
		EndIf
		
		cMarca := GetMark()
		lInverte:= .F.
		Altera:=.F.
		Inclui:=.F.
		#IFDEF SHELL
			If aPar[3] == 2
				MarkBrow("SF1","F1_OK","F1_CANCEL",,,cMarca)
			Else
				mBrowse( 6, 1,22,75,"SF1",,"F1_CANCEL")
			EndIf
		#ELSE
			If aPar[3] == 2
				If cPaisLoc != "BRA"
					Set Key VK_F12 To Pergunte("MTA101",.T.)
				EndIf
				MarkBrow("SF1","F1_OK","",,,cMarca)
			Else
				mBrowse( 6, 1,22,75,"SF1")
			EndIf
		#ENDIF
		Exit
	End
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza o uso da funcao FilBrowse e retorna os indices padroes.       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
EndFilBrw("SF1",aIndexSF1)

Return .T.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A118Nota ³ Autor ³ Gilson do Nascimento  ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializa array's aHeader e aCols pelo arquivo SD1        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MatA118                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION A118Nota(cAlias,cCampo,nOpcE,cMarca,lInverte)
LOCAL dDataFec := If(FindFunction("MVUlmes"),MVUlmes(),GetMV("MV_ULMES"))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aTELA[0][0],aGETS[0],aHeader[0],Continua:=.F.,nOpc:=3
PRIVATE aDUPL[0],nUsado:=0

Afill(aSalvaBase,0)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verificar data do ultimo fechamento em SX6.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If dDataFec >= dDataBase
	Help ( " ", 1, "FECHTO" )
	Return .T.
EndIf

PRIVATE cTipo:="C",cES:="E",cFormul:="N",cEspecie:=Space(5)
PRIVATE cNumero
PRIVATE cArquivo:="", lLancPad50 := lLancPad60 := .F., nHdlPrv:=1, cLoteFat:=""
PRIVATE nTotal:=0,cLoteCom,nLinha:=2
If Type("nMoedaCor") == "U"
	PRIVATE nMoedaCor := 1
Endif
Processa({|lEnd| A118Monta(cMarca)})
CloseBrowse()

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A118Monta    ³ Autor ³ Cristina M. Ogura  ³ Data ³ 23/11/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta o aCols e aHeader do SF1                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MATA118                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A118Monta(cMarca)
LOCAL nOpcA:= 0,i,nReg
LOCAL nDif:=0,nDif1:=0,nDifT:=0
Local nY    := 0
Local x     := 0
Local nAux01:= 0
Local cLocCQ:=GetMV("MV_CQ"), nPosLoc:=0
Local nPosOP:=0,nPosProduto:=0,nPosTotal:=0,nPosUnit:=0,nPosVICM:=0,nPosNumCQ:=0
Local nPosICM:=0,nPosIPI:=0,nPosVIPI:=0,nPosTES:=0,nPosCFO:=0
Local nElem118:=0,aSaldoCQ:={}
Local cChaveD1:=""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis para o controle do parametro MV_NUMITEN            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aSavAcols:={},nMaxItem:=GetMV("MV_NUMITEN"),ncw:=1
Local nValor:=0
Local nPosREF := 0, nPosPRD := 0
Local nPosBase:=0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variavel usado para Pto.de Entrada apos gravacao.            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lMTA118I:=(ExistBlock("MTA118I"))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta aHeader para GetDados() SD1              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("Sx3")
dbSeek("SD1")
aCpos2:={"D1_TOTAL","D1_PICM","D1_IPI","D1_CONTA","D1_CC","D1_VALICM","D1_CF","D1_TES","D1_BASEICM","D1_BASEIPI","D1_VALIPI"}
While !Eof() .And. (x3_arquivo == "SD1")
	IF x3uso(x3_usado) .AND. cNivel >= x3_nivel
		nUsado++
		AADD(aHeader,{ TRIM(x3_titulo), x3_campo, x3_picture,;
			x3_tamanho, x3_decimal, x3_valid,;
			x3_usado, x3_tipo, x3_arquivo, x3_context } )
		If x3_propri =="U" .And. x3_visual != "V"
			AADD(aCpos2,Alltrim(x3_campo))
		EndIf
		
		If Subs(alltrim(x3_campo),3) == "_COD"
			nPosProduto := nUsado
		ElseIf Subs(alltrim(x3_campo),3) == "_OP"
			nPosOP	 := nUsado
		ElseIf Subs(alltrim(x3_campo),3) == "_TOTAL"
			nPosTotal := nUsado
		ElseIf Subs(alltrim(x3_campo),3) == "_VUNIT"
			nPosUnit  := nUsado
		ElseIf Subs(alltrim(x3_campo),3) == "_TES"
			nPosTES  := nUsado
		ElseIf Subs(alltrim(x3_campo),3) == "_VALIPI"
			nPosVIPI  := nUsado
		ElseIf Subs(alltrim(x3_campo),3) == "_IPI"
			nPosIPI  := nUsado
		ElseIf Subs(alltrim(x3_campo),3) == "_VALICM"
			nPosVICM  := nUsado
		ElseIf Subs(alltrim(x3_campo),3) == "_PICM"
			nPosICM  := nUsado
		ElseIf Subs(alltrim(x3_campo),3) == "_BASEICM"
			nPosBase := nUsado
		ElseIf Subs(alltrim(x3_campo),3) == "_CF"
			nPosCFO  := nUsado
		ElseIf Subs(alltrim(x3_campo),3) == "_LOCAL"
			nPosLoc  := nUsado
		ElseIf Subs(alltrim(x3_campo),3) == "_NUMCQ"
			nPosNumCQ  := nUsado
		Endif
	Endif
	dbSkip()
EndDo

If cPaisLoc <> "BRA"  // somente consiste campos que nao sao de impostos Brasileiros
	If nPosOP==0.or.nPosProduto==0.or.nPosTotal==0.or.nPosUnit==0.or.nPosLoc==0 .or.nPosTES==0.or.nPosCFO==0.Or.nPosNumCQ==0
		Return .T.
	EndIf
Else
	If nPosOP==0.or.nPosProduto==0.or.nPosTotal==0.or.nPosUnit==0.or.nPosLoc==0 ;
			.or.nPosVICM==0.or.nPosICM==0.or.nPosIPI==0.or.nPosVIPI==0.or.nPosTES==0.or.nPosCFO==0.Or.nPosNumCQ==0
		Return .T.
	Endif
EndIf

nCnt := 0
nD1Total:=0
aPosSD1 := {}
aPosSF1 := {}

dbSelectArea("SF1")
dbSeek(xFilial())
ProcRegua(RecCount())

While !Eof() .And. xFilial("SF1") == F1_FILIAL
	
	IncProc()
	
	IF !IsMark("F1_OK",cMarca,lInverte)
		dbSkip()
		Loop
	Endif
	If cPaisLoc <> "BRA" //Bruno
		If !(Alltrim(SF1->F1_ESPECIE) $ "FT!NF!  ")
			DbSkip()
			Loop
		Endif
	Endif
	
	#IFDEF SHELL
		If ( F1_CANCEL == "S" )
			DbSkip()
			Loop
		EndIf
	#ENDIF
	
	AADD(aPosSF1,Recno())
	
	cSeek := F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA
	
	dbSelectArea("SD1")
	cAlias:=alias()
	dbSetOrder(1)
	dbSeek(xFilial()+cSeek)
	While !Eof() .And. xFilial()==D1_FILIAL .And. ;
			D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA == cSeek
		
		IncProc()
		If !Empty(D1_ORIGLAN)
			dbSkip()
			Loop
		Endif
		If cPaisLoc <> "BRA" //Bruno
			If Alltrim(SF1->F1_ESPECIE) <> Alltrim(SD1->D1_ESPECIE)
				DbSkip()
				Loop
			Endif
		Endif
		
		#IFDEF SHELL
			If ( D1_CANCEL == "S" )
				DbSkip()
				Loop
			EndIf
		#ENDIF
		
		AADD(aNotas,SF1->F1_DOC+SF1->F1_SERIE)
		AADD(aPosSD1,Recno())
		
		nCnt++
		nD1Total += D1_TOTAL
		dbSkip()
	EndDo
	
	dbSelectArea("SF1")
	dbSkip()
EndDo

If nCnt == 0
	cAlias := "SF1"
	Return .T.
Endif

PRIVATE aCOLS:={},aREFs:={}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a aCols com os dados do SD1                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nDif:=0
nDif1:=0
nDifT:=0
For x:=1 to Len(aPosSD1)
	dbSelectArea("SD1")
	dbGoTo(aPosSd1[x])					// Posiciona no SD1
	nElem118 := aScan(aCols, {|x| x[nPosProduto]+x[nPosLoc]+x[nPosOP]+x[nPosNumCQ]==D1_COD+D1_LOCAL+D1_OP+D1_NUMCQ})
	If lFormProp
		//
		//-> Esta Estrutura de Controle, Tambem e utilizada no MATA115.
		//-> Caso Alterada, Verificar Funcao A118GrSF8 no fonte MATA118X.
		//
		If ((nPosREF :=aScan(aREFs,{ |aItem| aItem[1]+aItem[2] == D1_COD+D1_OP })) == 0)
			// 1) Codigo do Produto
			// 2) Codigo da OP
			// 3) Array de NFs Originais no formato { Numero,Serie,Fornecdor,Loja,Tipo }
			// 4) Numero da Nota Fiscal Gerada
			// 5) Serie  da Nota Fiscal Gerada
			aAdd(aREFs,aClone({ D1_COD,D1_OP,{ { D1_DOC,D1_SERIE,D1_FORNECE,D1_LOJA } },"","" }))
		Else
			If ((nPosPRD := aScan(aREFs[nPosREF,3],{ |aItem| aItem[1]+aItem[2] == D1_DOC+D1_SERIE})) == 0)
				aAdd(aREFs[nPosREF,3],{ D1_DOC,D1_SERIE,D1_FORNECE,D1_LOJA } )
			EndIf
		EndIf
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se nao existir no Acols, inclui registro em branco           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nElem118 == 0 .Or. !lA118Aglut
		AADD(aCols,ARRAY(nUsado+1))
		
		nElem118:=Len(aCols)
		For ny:=1 to Len(aHeader)
			If aHeader[ny][10] # "V"
				aCols[nElem118][ny] := &(cAlias+'->'+Alltrim(aHeader[ny][2]))
			ElseIf aHeader[ny][10] == "V"
				aCols[nElem118][ny] := CriaVar(AllTrim(aHeader[ny][2]))
			Endif
			
			If Subs(AllTrim(aHeader[ny][2]),3) $ "_QUANT/_DESC/_VALDESC/_BASEICM/_ICM/_VALICM/_TOTAL/_VUNIT/_QTSEGUM"
				aCols[nElem118][ny]:=0
			Endif
			
			If Subs(AllTrim(aHeader[ny][2]),3) $ "_PEDIDO/_ITEMPC"
				aCols[nElem118][ny]:=""
			Endif
			
			aCOLS[nElem118][ny+1] := .F.
		Next
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza itens no Acols.           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nValor:=Noround(D1_TOTAL/nD1Total,8)
	If x < Len(aPosSD1)
		aCols[nElem118][nPosTotal] += NoRound((nValor*mv_par02),2)
	Else
		aCols[nElem118][nPosTotal] += Noround(mv_par02-nDif,2)
	Endif
	nDif += NoRound((nValor*mv_par02),2)
	aCols[nElem118][nPosTES]:=cTES
	
	dbSelectArea("SF4")
	dbSeek(xFilial()+cTes)
	aCols[nElem118][nPosCFO] :=SF4->F4_CF
	aCols[nElem118][nPosUnit]:=aCols[nElem118][nPosTotal]
	
	If cPaisLoc == "BRA"
		IF SF4->F4_ICM == "S"
			aCols[nElem118][nPosVICM]:= NoRound(aCols[nElem118][nPosTotal] * (aCols[nElem118][nPosICM] / 100),2,@nDIf1)
			aCols[nElem118][nPosBase]:= NoRound(aCols[nElem118][nPosTotal] * (IIf(F4_BASEICM>0,F4_BASEICM/100,1)),2,@nDIf1)
			nDifT+=nDif1
			nDif1:=0
			aSalvaBase[nElem118]:=aCols[nElem118][nPosTotal]
		Else
			aCols[nElem118][nPosVICM]:=0
			aSalvaBase[nElem118]:=0
			aCols[nElem118][nPosICM]:=0
		Endif
		IF SF4->F4_IPI == "S"
			aCols[nElem118][nPosVIPI]:= NoRound(aCols[nElem118][nPosTotal] * (aCols[nElem118][nPosIPI] / 100),2)
		Else
			aCols[nElem118][nPosVIPI]:=0
			aCols[nElem118][nPosIPI]:=0
		Endif
	EndIf
	//-- Corrige Local a ser valorizado - NFs CQ
	If nPosLoc > 0 .And. SD1->D1_LOCAL == cLocCQ
		aCols[nElem118, nPosLoc] := cLocCQ
	Endif
	
Next x

If cPaisLoc == "BRA"
	For x := 1 to Len(aCols)
		IF aCols[x][nPosVicm] > 0
			aCols[x][nPosVicm]+=nDifT
			aCols[x][nPosVicm]:=Noround(aCols[x][nPosVicm],2)
			Exit
		Endif
	Next x
EndIf

Inclui:=.F.
Altera:=.F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retira o filtro do SF1 para gravacao.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SF1")
dbClearFilter()
RetIndex("SF1")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta acols para NF de acordo com MV_NUMITEN ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFormProp
	cFormul:="S"
Endif
If lFormProp .And. Len(aCols)>nMaxItem
	ProcRegua(Len(aCols))
	aSavAcols:=aClone(aCols)
	aCols:={}
	
	For ncw:=1 To Len(aSavACols)
		AADD(aCols,aClone(aSavAcols[ncw]))
		IncProc()
		If Mod(ncw,nMaxItem)==0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Chama funcao de NF de Entrada        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cPaisLoc == "BRA"
				A100Inclui("SD1",1,3,,.F.,.T.)
			Else
				A101Inclui("SD1",1,3,,.F.,.T.)
			EndIf
			For nAux01 := 1 To Len(aCols)
				If ((nPosREF := aScan(aREFs,{ |aItem| aItem[1]+aItem[2] == aCols[nAux01,nPosProduto]+aCols[nAux01,nPosOP] })) # 0)
					aREFs[nPosREF,4] := cNFiscal
					aREFs[nPosREF,5] := cSerie
				EndIf
			Next
			aCols:={}
		Endif
	Next
	If Len(aCols)>0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Chama funcao de NF de Entrada        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cPaisLoc == "BRA"
			A100Inclui("SD1",1,3,,.F.,.T.)
		Else
			A101Inclui("SD1",1,3,,.F.,.T.)
		EndIf
		For nAux01 := 1 To Len(aCols)
			If ((nPosREF := aScan(aREFs,{ |aItem| aItem[1]+aItem[2] == aCols[nAux01,nPosProduto]+aCols[nAux01,nPosOP] })) # 0)
				aREFs[nPosREF,4] := cNFiscal
				aREFs[nPosREF,5] := cSerie
			EndIf
		Next
		aCols:={}
	Endif
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chama funcao de NF de Entrada        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc == "BRA"
		A100Inclui("SD1",1,3,,.F.,.T.)
	Else
		A101Inclui("SD1",1,3,,.F.,.T.)
	EndIf
Endif

If cPaisLoc == "BRA"
	dbSelectArea("SD1")
	dbSetOrder(1)
	cSeek := SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA
	dbSeek(xFilial()+cSeek)
	While !Eof() .And. xFilial()+cSeek == D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA
		fGeraCQ8(SD1->D1_DOC, SD1->D1_SERIE, SD1->D1_FORNECE, SD1->D1_LOJA, SD1->D1_COD, SD1->D1_ITEM, 'CP', SD1->D1_LOCAL,aPosSF1)
		dbSelectArea("SD1")
		dbSkip()
	End
EndIf

If cPaisLoc != "BRA"
	dbSelectArea("SD1")
	dbSetOrder(1)
	cSeek := SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA
	dbSeek(xFilial()+cSeek)
	While !Eof() .And. xFilial()+cSeek == D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA
		RecLock("SD1",.F.)
		Replace D1_REMITO 	With ""
		Replace D1_ITEMREM	With ""
		MsUnLock()
		dbSkip()
	End
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera SF8 e termina processamento     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAlias:="SF1"
dbSelectArea("SF1")

Pergunte("MTA118",.F.)

A118GrSF8(aREFs,aPosSF1,lFormProp.And.(Len(aSavaCols)>nMaxItem))

If lMat118
	For x:=1 to Len(aPosSF1)
		dbGoTo(aPosSF1[x])
		If SF1->F1_TIPO == "N"
			RecLock("SF1",.F.)
			Replace F1_ORIGLAN With IIF(SUBSTR(F1_ORIGLAN,1,1) == "F","FD"," D")
			MsUnLock()
		EndIf
	Next x
Endif
MsUnLockAll()
dbSeek(xFilial())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de Entrada apos gravacao da Nota.                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lMTA118I
	ExecBlock("MTA118I",.f.,.f.)
Endif

Return .T.
