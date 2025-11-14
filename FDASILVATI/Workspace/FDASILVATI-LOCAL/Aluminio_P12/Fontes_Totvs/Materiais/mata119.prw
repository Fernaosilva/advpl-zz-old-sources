#INCLUDE "MATA119.CH"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MATA119  ³ Autor ³ Edson Maricate         ³ Data ³14.03.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Digitacao de Despesas de Importacao             ³±±
±±³          ³ Utiliza a funcao MATA103 p/ gerar a Nota Fiscal de Entrada  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Descri‡…o ³ PLANO DE MELHORIA CONTINUA        ³Programa    MATA119.PRW ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ITEM PMC  ³ Responsavel              ³ Data       	|BOPS             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³      01  ³                          ³           	|                 ³±±
±±³      02  ³ Ricardo Berti            ³ 16/05/2006	| 00000098663     ³±±
±±³      03  ³                          ³           	|                 ³±±
±±³      04  ³                          ³           	|                 ³±±
±±³      05  ³                          ³           	|                 ³±±
±±³      06  ³                          ³           	|                 ³±±
±±³      07  ³ Ricardo Berti            ³ 16/05/2006	| 00000098663     ³±±
±±³      08  ³                          ³           	|                 ³±±
±±³      09  ³                          ³           	|                 ³±±
±±³      10  ³                          ³           	|                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MATA119()

Local lInclui := .T.
&("M->F1_CHVNFE") := ""

While lInclui 
	Mata119A(@lInclui)
EndDo

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MATA119  ³ Autor ³ Edson Maricate         ³ Data ³14.03.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Digitacao de Despesas de Importacao             ³±±
±±³          ³ Utiliza a funcao MATA103 p/ gerar a Nota Fiscal de Entrada  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Mata119A(lInclui)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cFiltro    := ""
Local cQuery     := ""
Local nTipoOri   := 0
Local aIndexSF1  := {}
Local lContinua  := .T.
Local lGera      := .T.
Local lMT119FLT	:= (ExistBlock("MT119FLT"))
Local dDataIni	  := dDataBase
Local dDataFim	  := dDataBase   
Local aUsButtons := {}
Local aMT119FLT  := {}
If cPaisLoc <> "BRA"
	Aviso("",STR0001,{"OK"},2,STR0002) //"Use a rotina de inclusao de notas de entrada, selecionado o tipo FRETE, para incluir notas fiscais de despesa de importacao. "###"Rotina fora de uso"
	lContinua := .F.
EndIf
PRIVATE lAglutProd	 := .F.
PRIVATE bFiltraBrw	 := {|| Nil}
PRIVATE cCadastro	 := STR0003 //"Despesa de Importação"
PRIVATE oFoco103
PRIVATE dEmisOld     := ""
PRIVATE cCA100ForOld := ""
PRIVATE cCondicaoOld := ""
PRIVATE aTrocaF3	 := {}
PRIVATE aNFEDanfe    := {}
PRIVATE aDanfeComp   := {} 
PRIVATE lGeraComFi	 := .F.
PRIVATE cFornOri   := ""
PRIVATE cLojaOri   := ""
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
PRIVATE aRotina := {	{STR0004,"PesqBrw"		,0,1},; //"Pesquisar"
						{STR0005,"DespVisual"	,0,2} } //"Visualizar"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³   01 -  Data Inicial         mv_par01            ³
//³   02 -  Data Final           mv_par02            ³
//³   03 -  Quanto a Nota        mv_par03 GeraXExclui³
//³   04 -  Fornecedor/Cliente   mv_par04            ³
//³   05 -  Loja                 mv_par05            ³
//³   06 -  Considera Notas      mv_par06 DevXNormal ³
//³   07 -  Aglutina produtos    mv_par07 Sim x Nao  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1()
If lContinua .And. Pergunte("MTA114",.T.)
	dDataIni	:= mv_par01
	dDataFim	:= mv_par02
	lGera		:= mv_par03==2
	cFornOri	:= mv_par04
	cLojaOri	:= mv_par05
	nTipoOri	:= mv_par06
	lAglutProd	:= IIf(mv_par07==1,.T.,.F.)
	lGeraComFi  := Iif(mv_par08==1,.T.,.F.)    
	
	If ExistBlock( "MT119BUT" )
		If ValType( aUsButtons := ExecBlock( "MT119BUT", .F., .F. ) ) == "A"
			AEval( aUsButtons, { |x| AAdd( aRotina, x ) } ) 	 	
		EndIf 	
	EndIf 
              
	If !lGera
		aadd(aRotina, {STR0006,"A119Inclui"	,0,5}) //"Excluir"
		lInclui := .F.
	Else
		aadd(aRotina, {STR0007,"A119Inclui"		,0,6}) //"Gera Despesa."
	EndIf
	While lGera
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica os parametros                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		dbSelectArea("SF4")
		dbSetOrder(1)
		dbSelectArea("SF1")
		dbSetOrder(1)						
		dbSelectArea("SA2")
		dbSetOrder(1)

		If Pergunte("MTA119",.T.)
			Do Case
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Valida o codigo da TES utilizada.                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Case ( mv_par02==2 .And. Empty(mv_par03) )
				Help(" ",1,"F1_DOC")	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Valida o codigo da TES utilizada.                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Case Empty(mv_par07)
				Help(" ",1,"A115TES")
			Case !(SF4->(MsSeek(xFilial("SF4")+mv_par07)))
				Help(" ",1,".MTA11506.")						
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se a NF ja existe.                                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Case mv_par02==2 .And. lGera .And. SF1->(MsSeek(xFilial("SF1")+mv_par03+mv_par04+mv_par05+mv_par06))
				HELP(" ",1,"A100EXIST")
 			Case Empty(mv_par06) .And. !(SA2->(MsSeek(xFilial("SA2")+mv_par05)))
				HELP("  ",1,"REGNOIS")
 			Case !Empty(mv_par06) .And. !(SA2->(MsSeek(xFilial("SA2")+mv_par05+mv_par06)))
				HELP("  ",1,"REGNOIS")
			OtherWise       
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se os Registros estao Bloqueados.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If SA2->(RegistroOk("SA2")) .And. SF4->(RegistroOk("SF4"))
                   Exit
                EndIf                
			EndCase
		Else
			lContinua := .F.
			Exit
		EndIf	
	EndDo
	If lContinua
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa o filtro utilizando a funcao FilBrowse                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SF1")
		dbSetOrder(1)
		cFiltro	:= "F1_FILIAL=='"+xFilial("SF1")+"'.AND."
		cQuery  := "SF1.F1_FILIAL='"+xFilial("SF1")+"' AND "
		cFiltro	+= "DTOS(F1_DTDIGIT)>='"+DTOS(dDataIni)+"'.AND."
		cQuery  += "SF1.F1_DTDIGIT>='"+DTOS(dDataIni)+"' AND "
		cFiltro += "DTOS(F1_DTDIGIT)<='"+DTOS(dDataFim)+"'.AND."
		cQuery  += "SF1.F1_DTDIGIT<='"+DTOS(dDataFim)+"' AND "
		If !lGera 	// Exclusao
			cFiltro	+="F1_TIPO=='C'.AND.F1_ORIGLAN==' D'"
			cQuery  += "SF1.F1_TIPO='C' AND SF1.F1_ORIGLAN=' D'"
		Else			// Inclusao
			If nTipoOri==1
				cFiltro	+= "F1_TIPO=='N'"
				cQuery  += "SF1.F1_TIPO='N'"
			Else
				cFiltro	+="F1_TIPO$'DB'"
				cQuery	+="(F1_TIPO='D' OR F1_TIPO='B' ) "
			EndIf
		EndIf
		If !Empty(cFornOri).And.!Empty(cLojaOri)
			cFiltro	+= ".AND.F1_FORNECE=='"+cFornOri+"'.AND.F1_LOJA=='"+cLojaOri+"'"
			cQuery  += " AND SF1.F1_FORNECE='"+cFornOri+"' AND SF1.F1_LOJA='"+cLojaOri+"'"
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de Entrada para Verificar a existencia de Filtros na mBrowse ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lMT119FLT
			aMT119FLT := ExecBlock("MT119FLT",.F.,.F.,{cFiltro,cQuery})
				         						
			If valtype(aMT119FLT) == "A"
				if len(aMT119FLT) >= 1 .And. valtype(aMT119FLT[1]) == "C"
					cFiltro:= aMT119FLT[1]
				EndIf
				if len(aMT119FLT) >= 2 .And. valtype(aMT119FLT[2]) == "C"
					cQuery:= aMT119FLT[2]
				EndIf			
			EndIf
		EndIf


		bFiltraBrw 	:= {|x| IIf(x==Nil,FilBrowse("SF1",@aIndexSF1,@cFiltro),cQuery)}
		Eval(bFiltraBrw)
		SF1->(dbSeek(xFilial("SF1")))
		If SF1->(Eof())
			HELP(" ",1,"RECNO")
		Else
			If !lGera
				mBrowse( 6, 1,22,75,"SF1")
			Else
				MarkBrow("SF1","F1_OK","",,,GetMark(,"SF1","F1_OK"))
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ponto de Entrada apos a escolha das notas                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ExistBlock('MT115MRK')
				ExecBlock('MT115MRK', .F., .F.)
			EndIf			
		EndIf	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Finaliza o uso da funcao FilBrowse e retorna os indices padroes.       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		EndFilBrw("SF1",aIndexSF1)
	EndIf
Else
	lInclui := .F.
EndIf
Return .T.
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A119Inclui³ Autor ³Edson Maricate         ³ Data ³27.03.2000 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de inclusao de Despesa de importacao                  ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias do Arquivo                                      ³±±
±±³          ³ExpC2: Nome do campo utilizado como marca                    ³±±
±±³          ³ExpN3: Opcao selecionada no aRotina                          ³±±
±±³          ³ExpC4: Marca utilizada na Markbrowse                         ³±±
±±³          ³ExpL5: Flag de indicativo de inversao da marca               ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo efetuar o rateio das despesas  ³±±
±±³          ³de importacao sobre as notas de entrada.                     ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION A119Inclui(cAlias,cCampo,nOpcX,cMarca,lInverte)

Local lContinua	 := .T.
Local l119Inclui := .F.
Local l119Exclui := .F.
Local l119Visual := .F.
Local lQuery     := .F.
Local lDigita    := .F.
Local lAglutina  := .F.
Local lGeraLanc  := .F.
Local lMT119QRY	 := (ExistBlock("MT119QRY"))
Local lMT119FIL	 := (ExistBlock("MT119FIL"))
Local lM119ACOL	 := (ExistBlock("M119ACOL"))
Local lProcSD1	 := .T.
Local lAviso     := .T.
Local bCabOk     := {|| .T.}
Local bIPRefresh:= {|| MaFisToCols(aHeader,aCols,,"MT100"),Eval(bRefresh),Eval(bGdRefresh)}	// Carrega os valores da Funcao fiscal e executa o Refresh
Local cItemSDE	 := ""
Local cPrefixo 	 := If(Empty(SF1->F1_PREFIXO),&(GetMV("MV_2DUPREF")),SF1->F1_PREFIXO)
Local cItem		 := ""
Local cRatDesp	 := GetMV("MV_RATDESP")
Local cQuery     := ""
Local cAliasSF1  := "SF1"
Local cAliasSF3  := "SF3"
Local cAliasSF8  := "SF8"
Local cAliasSD1  := "SD1"
Local cAliasSDE  := "SDE"
Local cAliasSE2  := "SE2" 
Local cFiltraSD1 := ""
Local cIndex     := "" 
Local cCond      := "" 
Local cVarFoco   := "     "                
Local nTpRodape  := 0
Local nPClaFis   := 0
Local nPesoTotal := 0
Local nTotRateio := 0
Local nOpcA		 := 0
Local nUsado	 := 0
Local nVlrTotal	 := 0
Local nDifTotal	 := 0
Local nPItem     := 0
Local nPProduto  := 0
Local nPNumCQ    := 0
Local nPConta    := 0
Local nPItemCta  := 0
Local nPCCusto   := 0
Local nPPeso     := 0
Local nPLocal    := 0
Local nPTotal    := 0
Local nPVlUnit   := 0
Local nPTes      := 0
Local nPUM       := 0
Local nPSegum    := 0
Local nPicms     := 0
Local nPipi      := 0
Local nPClvl     := 0
Local nPosNfOri  := 0
Local nPosSeriOri:= 0
Local nPosItemOri:= 0
Local nPosCodlan := 0
Local nRatDesp   := Val(SubStr(cRatDesp,At("DESP=",cRatDesp)+5,1))
Local nRatFrete  := Val(SubStr(cRatDesp,At("FR=",cRatDesp)+3,1))
Local nRatSeg    := Val(SubStr(cRatDesp,At("SEG=",cRatDesp)+4,1))
Local nX         := 0
Local nY         := 0
Local nZ         := 0
Local nw         := 0
Local nMaxItem   := 0
Local nItemSDE   := 0
Local nIndexSE2  := 0 
Local nRecSF1	 := 0
Local nInfDiv    := 0
Local nPosGetLoja:= IIF(TamSX3("A2_COD")[1]< 10,(2.5*TamSX3("A2_COD")[1])+(110),(2.8*TamSX3("A2_COD")[1])+(100))
Local aRecSD1	 := {}
Local aRecSE2	 := {}
Local aRecSF3	 := {}
Local aRecSF8	 := {}
Local aRecSDE	 := {}
Local aRecSF1Ori := {}
Local aCPOS2     := {"D1_VUNIT","D1_TOTAL","D1_PICM","D1_IPI","D1_CONTA","D1_CC","D1_VALICM","D1_CF","D1_TES","D1_BASEICM","D1_BASEIPI","D1_VALIPI","D1_ITEMCTA","D1_CLVL","D1_CLASFIS","D1_ALIQISS","D1_BASEISS","D1_VALISS"}
Local aCpoUsr    := {"D1_OP"}
Local aChave 	 := Array(4)
Local aObjects	 := {}
Local aInfo 	 := {}
Local aPosGet	 := {}
Local aPosObj	 := {}
Local aAmarrAFN	 := {}
Local aInfForn	 := {"","",CTOD("  /  /  "),CTOD("  /  /  "),"","","",""}
Local aValores	 := {0,0,0,0,0,0,0,0,0}
Local aTitles	 := {	STR0008,; //"Totais"
						STR0009,; //"Inf. Fornecedor/Cliente"
						STR0010,; //"Descontos/Frete/Despesas"
						STR0011,; //"Impostos"
						STR0012,; //"Livros Fiscais"
						STR0013}	 //"Duplicatas"
Local aButtons	 := { {'S4WB013N',{||NfeRatCC(aHeadSDE,aColsSDE,l119Inclui)},STR0015, STR0014} }
Local aUsButtons := {}
Local aSizeAut	 := MsAdvSize(,.F.,400)
Local aStruSD1   := {}
Local aStruSF1   := {}
Local aStruSF8   := {}
Local aStruSDE   := {}
Local aStruSF3   := {}
Local aStruSE2   := {}
Local aHeadSE2   := {}
Local aHeadSEV   := {}
Local aBackSDE   := {}
Local aHeadSDE	 := {}
Local aColsSDE   := {}
Local aColsSE2   := {}
Local aColsSEV   := {}
Local aNotas     := {}
Local aItIcm     := {}
Local aCtbInf    := {}	//Array contendo os dados para contabilizacao online:
						//		[1] - Arquivo (cArquivo)
						//		[2] - Handle (nHdlPrv)
						//		[3] - Lote (cLote)
						//      [4] - Habilita Digitacao (lDigita)
						//      [5] - Habilita Aglutinacao (lAglutina)
						//      [6] - Controle Portugal (aCtbDia)
						//		[7,x] - Campos flags atualizados na CA100INCL
						//		[7,x,1] - Descritivo com o campo a ser atualizado (FLAG)
						//		[7,x,2] - Conteudo a ser gravado na flag
						//		[7,x,3] - Alias a ser atualizado
						//		[7,x,4] - Recno do registro a ser atualizado

Local lTemICM    := .F.
Local aFldCBAtu  := Array(Len(aTitles))
Local oDlg
Local oGetDados
Local oLivro
Local cModRetPIS := GetNewPar( "MV_RT10925", "1" )
Local lPCCBaixa := SuperGetMv("MV_BX10925",.T.,"2") == "1"  .and. (!Empty( SE5->( FieldPos( "E5_VRETPIS" ) ) ) .And. !Empty( SE5->( FieldPos( "E5_VRETCOF" ) ) ) .And. ; 
				 !Empty( SE5->( FieldPos( "E5_VRETCSL" ) ) ) .And. !Empty( SE5->( FieldPos( "E5_PRETPIS" ) ) ) .And. ;
				 !Empty( SE5->( FieldPos( "E5_PRETCOF" ) ) ) .And. !Empty( SE5->( FieldPos( "E5_PRETCSL" ) ) ) .And. ;
				 !Empty( SE2->( FieldPos( "E2_SEQBX"   ) ) ) .And. !Empty( SFQ->( FieldPos( "FQ_SEQDES"  ) ) ) )
Local cFornIss		:= Space(Len(SE2->E2_FORNECE))
Local cLojaIss		:= Space(Len(SE2->E2_LOJA))
Local dVencISS		:= CtoD("")
Local aCodR			:=	{}
Local cRecIss		:=	"1"
Local oRecIss
Local aAUTOISS		:= &(GetNewPar("MV_AUTOISS",'{"","","",""}'))
Local oCombo
Local oCodRet
Local nCombo		:= 2
Local lMemo
Local aPages	 	:= {"HEADER"}
Local lNfeDanfe  	:= 	 FindFunction("NfeFldDiv")  .And. ; 
                    	(FindFunction("MATA103_V")  .And. MATA103_V()  >= 20120104) .And.;
	                    (FindFunction("MATA103X_V") .And. MATA103X_V() >= 20120104)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona a Aba Danfe                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lNfeDanfe .And. cPaisLoc == "BRA"
	Aadd(aTitles,"Informações DANFE")
	nInfDiv := 	Len(aTitles)
	A103CargaDanfe()
	If Len(aNfeDanfe)>0
		aNfeDanfe[1] :=if(SF1->(FieldPos("F1_TRANSP"))>0 ,CriaVar("F1_TRANSP") ,"")
		aNfeDanfe[2] :=if(SF1->(FieldPos("F1_PLIQUI"))>0 ,CriaVar("F1_PLIQUI") ,"")
		aNfeDanfe[3] :=if(SF1->(FieldPos("F1_PBRUTO"))>0 ,CriaVar("F1_PBRUTO") ,"")	
		aNfeDanfe[4] :=if(SF1->(FieldPos("F1_ESPECI1"))>0,CriaVar("F1_ESPECI1"),"")
		aNfeDanfe[5] :=if(SF1->(FieldPos("F1_VOLUME1"))>0,CriaVar("F1_VOLUME1"),"")
		aNfeDanfe[13]:=if(SF1->(FieldPos("F1_CHVNFE"))>0 ,CriaVar("F1_CHVNFE") ,"")
	EndIf 
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ CAT83 - Permite Manutenção no aCols  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction("V103CAT83") .And. V103CAT83()
    aaDD(aCpos2,"D1_CODLAN")
EndIf

If lPccBaixa
	cModRetPis := "3"
EndIf

Private lReajuste  := .F.
Private lAmarra    := .F.
Private lConsLoja  := .F.
Private lPrecoDes  := .F.
Private lDataUCOM  := .F.
Private lAtuAmarra := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as perguntas utilizadas no mata103              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("MTA103",.F.)
lDigita     := mv_par01==1
lAglutina   := mv_par02==1
lGeraLanc   := mv_par06==1
lReajuste   := mv_par04==1
lAmarra     := mv_par05==1
lConsLoja   := mv_par07==1
IsTriangular ( mv_par08==1 )
nTpRodape   := mv_par09
lPrecoDes   := mv_par10==1
lDataUcom   := mv_par11==1
lAtuAmarra  := mv_par12==1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as perguntas utilizadas no processamento.       ³
//³ mv_par01 - Valor Total do Frete                         ³
//³ mv_par02 - Formulario Proprio  1-Sim     2-Nao          ³
//³ mv_par03 - Numero da despesa de importacao              ³
//³ mv_par04 - Serie do Despesa                             ³
//³ mv_par05 - Cod. Fornecedor de Transp.                   ³
//³ mv_par06 - Loja do Fornecedor de Transp.                ³
//³ mv_par07 - TES da NF de Frete                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("MTA119",.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a funcao utilizada ( Incl.,Alt.,Visual.,Exclu.)  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private l103Visual := .F.
Private INCLUI     := .F.

Do Case
Case aRotina[nOpcx][4] == 6
	l119Inclui := .T.
	l103Visual := .F.
	INCLUI     := .T.
	SA2->(MsSeek(xFilial("SA2")+mv_par05+mv_par06))
Case aRotina[nOpcx][4] == 5
	l119Exclui := .T.
	l103Visual := .T.
	INCLUI     := .F.
	nRecSF1	  := SF1->(RecNo())
OtherWise
	l119Visual	       := .T.
	l103Visual := .T.
	INCLUI     := .F.
	nRecSF1    := SF1->(RecNo())
EndCase
PRIVATE	aCols		:= {}
PRIVATE	aHeader 	:= {}
PRIVATE	cTipo		:= IIf(l119Inclui,"C",SF1->F1_TIPO)
Private cTpCompl	:= ""
PRIVATE	cFormul		:= IIf(l119Inclui,IIf(mv_par02==1,"S","N"),SF1->F1_FORMUL)
PRIVATE	cNFiscal 	:= IIf(l119Inclui,IIf(cFormul=="S",CriaVar("F1_DOC",.F.),mv_par03),SF1->F1_DOC)
PRIVATE	cSerie		:= IIf(l119Inclui,IIf(cFormul=="S",CriaVar("F1_SERIE",.F.),mv_par04),SF1->F1_SERIE)
Private dDEmissao   := IIf(l119Inclui,dDataBase,SF1->F1_EMISSAO)
PRIVATE	cA100For	:= IIf(l119Inclui,mv_par05,SF1->F1_FORNECE)
PRIVATE	cLoja		:= IIf(l119Inclui,mv_par06,SF1->F1_LOJA)
PRIVATE	cEspecie	:= IIf(l119Inclui,CriaVar("F1_ESPECIE"),SF1->F1_ESPECIE)
PRIVATE	cCondicao  := IIf(l119Inclui,SA2->A2_COND,SF1->F1_COND)
PRIVATE n           := 1
PRIVATE nMoedaCor   := 1
PRIVATE aRatVei     := {}
PRIVATE aRatFro     := {}
PRIVATE aArraySDG   := {}
PRIVATE aRatAFN     := {}

PRIVATE bRefresh  := {|nX| NfeFldChg(nX,nY,,aFldCBAtu)}
PRIVATE bGDRefresh:= {|| IIf(oGetDados<>Nil,(oGetDados:oBrowse:Refresh()),.F.) }		// Efetua o Refresh da GetDados
PRIVATE oFisRod
PRIVATE cDirf		:= Space(Len(SE2->E2_DIRF))
PRIVATE cCodRet		:= Space(Len(SE2->E2_CODRET))
PRIVATE lMudouNum   := .F. 	

If SF1->(FieldPos("F1_TPCOMPL")) > 0
	cTpCompl	:= IIF(l119Inclui,"",SF1->F1_TPCOMPL)
EndIf

If ( Type("aNFEDanfe") == "U" )
	PRIVATE aNFEDanfe := {}
EndIf

If ( Type("aDanfeComp") == "U" )
	PRIVATE aDanfeComp:= {}
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preenche automaticamente o fornecedor/loja ISS atraves do parâmetro                   ³
//³MV_AUTOISS = {Fornecedor,Loja,Dirf,CodRet}                                            ³
//³Apenas efetua o processamento se todas as posicoes do parametro estiverem preenchidas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aAUTOISS <> NIL .And. Len(aAUTOISS) == 4	//Sempre vai entrar, o default eh todas as posicoes do array vazio, porem quando for 
		   										//	vazio temos de manter a qtd de caracteres definidas na declaracao LOCAL das variaveis cFornIss, 
												//	cLojaIss, cDirf e cCodRet, senao nao eh permitido a digitacao no rodape da NF devido ao tamanho 
												//	ser ZERO (declaracao LOCAL do aAUTOISS).
	cFornIss	:= Iif (Empty (aAUTOISS[01]), cFornIss, aAUTOISS[01])
	cLojaIss	:= Iif (Empty (aAUTOISS[02]), cLojaIss, aAUTOISS[02])
	cDirf		:= Iif (Empty (aAUTOISS[03]), cDirf, aAUTOISS[03])
	cCodRet		:= Iif (Empty (aAUTOISS[04]), cCodRet, aAUTOISS[04])
	
	If !Empty( cCodRet )
		If aScan( aCodR, {|aX| aX[4]=="IRR"})==0
			aAdd( aCodR, {99, cCodRet, 1, "IRR"} )
		Else
			aCodR[aScan( aCodR, {|aX| aX[4]=="IRR"})][2]	:=	cCodRet
		EndIf
	EndIf

	// Somente ira preencher se o cadastro no SA2 existir
	If !SA2->(MsSeek(xFilial("SA2")+cFornIss+cLojaIss))
		cFornIss := Space(Len(SE2->E2_FORNECE))
		cLojaIss := Space(Len(SE2->E2_LOJA))
	Endif         
	
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o numero maximo de itens da nota fiscal           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nMaxItem   := a460NumIt(cSerie,.T.)
If l119Inclui
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Validacoes para Inclusao/Classificacao de NF de Entrada    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCadastro := STR0003
	If !NfeVldIni(.F.,lGeraLanc)
		lContinua := .F.
	EndIf
ElseIf l119Exclui
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Validacoes para Exclusao de NF de Entrada.                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !MaCanDelF1(nRecSF1,Nil,@aRecSE2,Nil,.T.)
		lContinua := .F.
	EndIf
EndIf	
If lContinua
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do aHeader                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SX3")
	dbSetOrder(1)
	MsSeek("SD1")
	While !Eof() .And. (SX3->X3_ARQUIVO == "SD1")
		IF X3Uso(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL .And. AllTrim(SX3->X3_CAMPO) <> "D1_GERAPV"
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ CAT83 - Nao adiciona campo ao aCols se parametro estiver desligado  | 
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Trim(SX3->X3_CAMPO)="D1_CODLAN" .And. !SuperGetMv("MV_CAT8309",.F.,.F.) 		
				dbSelectArea("SX3")
				dbSkip()
			EndIF
			
			nUsado++
			aadd(aHeader,{ TRIM(X3Titulo()),;
				SX3->X3_CAMPO,;
				SX3->X3_PICTURE,;
				SX3->X3_TAMANHO,;
				SX3->X3_DECIMAL,;
				SX3->X3_VALID,;
				SX3->X3_USADO,;
				SX3->X3_TIPO,;
				SX3->X3_ARQUIVO,;
				SX3->X3_CONTEXT})
			If SX3->X3_PROPRI =="U" .And. SX3->X3_VISUAL <> "V"
				aadd(aCpos2,Alltrim(SX3->X3_CAMPO))
				aadd(aCpoUsr,Alltrim(SX3->X3_CAMPO))
			EndIf
			If Subs(alltrim(SX3->X3_CAMPO),3) == "_ITEM"
				nPItem := nUsado
			ElseIf Subs(alltrim(SX3->X3_CAMPO),3) == "_COD"
				nPProduto := nUsado
			ElseIf Subs(alltrim(SX3->X3_CAMPO),3) == "_TOTAL"
				nPTotal := nUsado
			ElseIf Subs(alltrim(SX3->X3_CAMPO),3) == "_VUNIT"
				nPVlUnit  := nUsado
			ElseIf Subs(alltrim(SX3->X3_CAMPO),3) == "_TES"
				nPTes  := nUsado
			ElseIf Subs(alltrim(SX3->X3_CAMPO),3) == "_UM"
				nPUM  := nUsado
			ElseIf Subs(alltrim(SX3->X3_CAMPO),3) == "_SEGUM"
				nPSegum  := nUsado
			ElseIf Subs(alltrim(SX3->X3_CAMPO),3) == "_NUMCQ"
				nPNumCQ:= nUsado
			ElseIf Subs(alltrim(SX3->X3_CAMPO),3) == "_LOCAL"
				nPLocal  := nUsado
			ElseIf Subs(alltrim(SX3->X3_CAMPO),3) == "_PESO"
				nPPeso := nUsado
			ElseIf Subs(alltrim(SX3->X3_CAMPO),3) == "_CONTA"
				nPConta := nUsado
			ElseIf Subs(alltrim(SX3->X3_CAMPO),3) == "_ITEMCTA"
				nPItemCta := nUsado
			ElseIf Subs(alltrim(SX3->X3_CAMPO),3) == "_CC"
				nPCCusto := nUsado
			ElseIf Subs(alltrim(SX3->X3_CAMPO),3) == "_PICM"
				nPicms := nUsado
			ElseIf Subs(alltrim(SX3->X3_CAMPO),3) == "_IPI"
				nPipi := nUsado
			ElseIf Subs(alltrim(SX3->X3_CAMPO),3) == "_CLVL"	
				nPClvl:= nUsado
	        ElseIf Subs(alltrim(SX3->X3_CAMPO),3) == "_CLASFIS"
		 		nPClaFis := nUsado
			ElseIf Subs(alltrim(x3_campo),3) == "_NFORI"
		        nPosNfOri := nUsado				        
			ElseIf Subs(alltrim(x3_campo),3) == "_SERIORI"
		        nPosSeriOri := nUsado				        
			ElseIf Subs(alltrim(x3_campo),3) == "_ITEMORI"
		        nPosItemOri := nUsado				        
 	  		ElseIf Subs(alltrim(x3_campo),3) == "_CODLAN"
		        nPosCodLan := nUsado				        
			EndIf
		EndIf
		dbSelectArea("SX3")
		dbSkip()
	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Adiciona os campos de Alias e Recno ao aHeader para WalkThru.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ADHeadRec("SD1",aHeader)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica as notas de origem                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SF1")
	If l119Inclui
		#IFDEF TOP
			If Empty(aStruSF1)
				aStruSF1 := SF1->(dbStruct())
			EndIf
			lQuery := .T.
			cAliasSF1 := "SF1"
			cQuery := "SELECT SF1.*,SF1.R_E_C_N_O_ SF1RECNO "
			cQuery += "FROM "+RetSqlName("SF1")+" SF1 "
			cQuery += "WHERE "
			cQuery += Eval(bFiltrabrw,1)
			If ( lInverte )
				cQuery += " AND F1_OK<>'"+cMarca+"'"
			Else
				cQuery += " AND F1_OK='"+cMarca+"'"
			EndIf
			cQuery += " AND SF1.D_E_L_E_T_=' ' "
			cQuery += "ORDER BY "+SqlOrder(SF1->(IndexKey()))
			cQuery := ChangeQuery(cQuery)
			
			dbSelectArea("SF1")
			dbCloseArea()
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSF1,.T.,.T.)

			For nX := 1 To Len(aStruSF1)
				If aStruSF1[nX][2] <> "C"
					TcSetField(cAliasSF1,aStruSF1[nX][1],aStruSF1[nX][2],aStruSF1[nX][3],aStruSF1[nX][4])
				EndIf
			Next nX			
			
		#ELSE	
			MsSeek(xFilial("SF1"))
		#ENDIF
		
		While !Eof() .And. xFilial("SF1") == (cAliasSF1)->F1_FILIAL
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica os itens marcados                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If IsMark("F1_OK",ThisMark(),ThisInv())
				aadd(aRecSF1Ori,If(lQuery,(cAliasSF1)->SF1RECNO,SF1->(RecNo())))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica os itens da nota de origem                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("SD1")
				dbSetOrder(1)      
				If Empty(aStruSD1)
					aStruSD1 := SD1->(dbStruct()) 
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existe campo MEMO          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lMemo := aScan(aStruSD1,{|x| x[2]=="M"})>0
				If lQuery .And. !lMemo
					cAliasSD1 := "SD1"
					cQuery := "SELECT SD1.*,SD1.R_E_C_N_O_ SD1RECNO "
					cQuery += "FROM "+RetSqlName("SD1")+" SD1 "
					cQuery += "WHERE "
					cQuery += "SD1.D1_FILIAL='"+xFilial("SD1")+"' AND "
					cQuery += "SD1.D1_DOC='"+(cAliasSF1)->F1_DOC+"' AND "
					cQuery += "SD1.D1_SERIE='"+(cAliasSF1)->F1_SERIE+"' AND "
					cQuery += "SD1.D1_FORNECE='"+(cAliasSF1)->F1_FORNECE+"' AND "
					cQuery += "SD1.D1_LOJA='"+(cAliasSF1)->F1_LOJA+"' AND "
					cQuery += "SD1.D1_FORMUL='"+(cAliasSF1)->F1_FORMUL+"' AND "
					cQuery += "SD1.D_E_L_E_T_=' ' "
					If lMT119QRY					
						cFiltraSD1 := ExecBlock("MT119QRY",.F.,.F.)
						If ValType(cFiltraSD1) == "C"
							cQuery += cFiltraSD1
						EndIf
					EndIf
					cQuery += " ORDER BY "+SqlOrder(SD1->(IndexKey()))
					cQuery := ChangeQuery(cQuery)

					dbSelectArea("SD1")
					dbCloseArea()				 	
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSD1,.T.,.T.)
					For nX := 1 To Len(aStruSD1)
						If aStruSD1[nX][2] <> "C"
							TcSetField(cAliasSD1,aStruSD1[nX][1],aStruSD1[nX][2],aStruSD1[nX][3],aStruSD1[nX][4])
						EndIf
					Next nX					
				Else
					MsSeek(xFilial("SD1")+(cAliasSF1)->F1_DOC+(cAliasSF1)->F1_SERIE+(cAliasSF1)->F1_FORNECE+(cAliasSF1)->F1_LOJA)
				EndIf
				// Carrega o vetor aChave com as informacoes do documento processado				   
				aChave[1]:= (cAliasSF1)->F1_DOC
				aChave[2]:= (cAliasSF1)->F1_SERIE
				aChave[3]:= (cAliasSF1)->F1_FORNECE
				aChave[4]:= (cAliasSF1)->F1_LOJA				
				While !Eof() .And. (cAliasSD1)->D1_FILIAL==xFilial("SD1") .And.;
						(cAliasSD1)->D1_DOC == (cAliasSF1)->F1_DOC .And.;
						(cAliasSD1)->D1_SERIE == (cAliasSF1)->F1_SERIE .And.;
						(cAliasSD1)->D1_FORNECE == (cAliasSF1)->F1_FORNECE .And.;
						(cAliasSD1)->D1_LOJA == (cAliasSF1)->F1_LOJA

					If (cAliasSF1)->F1_FORMUL==(cAliasSD1)->D1_FORMUL 
					
						If lMT119FIL					
							lProcSD1 := ExecBlock("MT119FIL",.F.,.F.)
							If ValType(lProcSD1) == "L" .And. !lProcSD1
								dbSelectArea(cAliasSD1)
								dbSkip()
								Loop
							EndIf
						EndIf
						If (cAliasSD1)->D1_ORIGLAN $"FD|F | D" .And. lAviso
							Aviso("",STR0016,{"OK"},2) //"Entre os itens selecionados ja existe um documento de frete e ou despesa de importacao vinculado."
				   			lAviso := .F.
				        EndIf 
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica se deve aglutinar os itens da nota fiscal de entrada³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If !lAglutProd
							nX := 0
						Else
							nX	:= aScan(aCols, { |x| x[nPProduto] == (cAliasSD1)->D1_COD .And.;
								x[nPLocal] == (cAliasSD1)->D1_LOCAL .And.;
								x[nPNumCQ] == (cAliasSD1)->D1_NUMCQ })
						EndIf
						If nX == 0
							aAdd(aAmarrAFN,{})
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Faz a montagem de uma linha em branco no aCols.              ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
							aadd(aCols,	Array(Len(aHeader)+1))
							nX	:= Len(aCols)
							For nY := 1 to Len(aHeader)
					            If IsHeadRec(aHeader[nY][2])
								    aCols[nX][nY] := IIf(lQuery .And. !lMemo, (cAliasSD1)->SD1RECNO , SD1->(Recno())  )
					            ElseIf IsHeadAlias(aHeader[nY][2])
								    aCols[nX][nY] := "SD1"
								ElseIf aHeader[nY,10] <> "V" .And. aScan(aCpoUsr,{|x| x==AllTrim(aHeader[nY,2])})<>0
									aCols[nX][nY] := (cAliasSD1)->(FieldGet(FieldPos(AllTrim(aHeader[nY,2]))))
								Else
									aCols[nX][nY] := CriaVar(aHeader[nY][2])
								EndIf
							Next nY
							aCols[nX][Len(aHeader)+1] := .F.
						EndIf
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica os itens apontados ao SIGAPMS                    ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						dbSelectArea("AFN")
						dbSetOrder(2)
						MsSeek(xFilial()+(cAliasSD1)->D1_DOC+(cAliasSD1)->D1_SERIE+(cAliasSD1)->D1_FORNECE+(cAliasSD1)->D1_LOJA+(cAliasSD1)->D1_ITEM)
						While !Eof() .And. xFilial()+(cAliasSD1)->D1_DOC+(cAliasSD1)->D1_SERIE+(cAliasSD1)->D1_FORNECE+(cAliasSD1)->D1_LOJA+(cAliasSD1)->D1_ITEM==;
															AFN_FILIAL+AFN_DOC+AFN_SERIE+AFN_FORNEC+AFN_LOJA+AFN_ITEM
							If AFN->AFN_REVISA==PmsAF8Ver(AFN->AFN_PROJET)
								aAdd(aAmarrAFN[nx],{AFN->AFN_PROJET,AFN->AFN_REVISA,AFN->AFN_TAREFA,(cAliasSD1)->D1_TOTAL*(AFN->AFN_QUANT/(cAliasSD1)->D1_QUANT),(cAliasSD1)->D1_PESO*(AFN->AFN_QUANT/(cAliasSD1)->D1_QUANT),0,0,"",(cAliasSD1)->D1_COD})
							EndIf
							dbSelectArea("AFN")
							dbSkip()
						End
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Preenche os campos com base nas notas originais              ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						aCols[nX,nPProduto] := (cAliasSD1)->D1_COD
						aCols[nX,nPLocal]   := (cAliasSD1)->D1_LOCAL
						aCols[nX,nPTes]     := MV_PAR07
						If !lAglutProd
							aCols[nX,nPosNfOri]  := (cAliasSD1)->D1_DOC
							aCols[nX,nPosSeriOri]:= (cAliasSD1)->D1_SERIE
							aCols[nX,nPosItemOri]:= (cAliasSD1)->D1_ITEM
						EndIf	
						If nPNumCQ <> 0
							aCols[nX,nPNumCQ]   := (cAliasSD1)->D1_NUMCQ
						EndIf
						aCols[nX,nPUM]      := (cAliasSD1)->D1_UM
						If nPSegum <> 0
							aCols[nX,nPSegum]   := (cAliasSD1)->D1_SEGUM
						EndIf
						If nPConta >0
							aCols[nX,nPConta]:= (cAliasSD1)->D1_CONTA
						EndIf
						If nPItemCta >0
							aCols[nX,nPItemCta] := (cAliasSD1)->D1_ITEMCTA
						EndIf
						If nPCCusto >0
							aCols[nX,nPCCusto] := (cAliasSD1)->D1_CC
						EndIf
						aCols[nX,nPTotal] += (cAliasSD1)->D1_TOTAL
						If nPPeso <> 0
							aCols[nX,nPPeso]  += (cAliasSD1)->D1_PESO
						EndIf
						If nPLocal > 0 .And. (cAliasSD1)->D1_LOCAL == SuperGetMv("MV_CQ")
							aCols[nX][nPLocal] := SuperGetMv("MV_CQ")
						EndIf
						If nPicms >0
							aCols[nX,nPicms] := (cAliasSD1)->D1_PICM
					        If (cAliasSD1)->D1_PICM == 0
						        AAdd(aItIcm,nX)
							Else
								lTemIcm := .T.
				            Endif	
						EndIf
						If nPipi >0
							aCols[nX,nPipi] := (cAliasSD1)->D1_IPI
						EndIf
						If nPClvl >0
							aCols[nX,nPClvl] := (cAliasSD1)->D1_CLVL
						EndIf
    	                If nPClaFis >0
          		        	aCols[nX,nPClaFis] := Iif((cAliasSD1)->D1_TES == MV_PAR07, (cAliasSD1)->D1_CLASFIS, SubStr((cAliasSD1)->D1_CLASFIS,1,1)+SF4->F4_SITTRIB)
                		EndIf						
                		
        				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ CAT83	                  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ        
						If nPosCodLan >0 .And. FindFunction("A103CAT83")
							aCols[nX,nPosCodLan]:=A103CAT83(nX)    
						EndIf                                 
						
						If lM119ACOL
							ExecBlock("M119ACOL",.F.,.F.,{cAliasSD1,nX,aChave})
						EndIf
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Atualiza os acumuladores do rateio                           ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nPesoTotal += (cAliasSD1)->D1_PESO
						nVlrTotal  += (cAliasSD1)->D1_TOTAL
					EndIf
					dbSelectArea(cAliasSD1)
					dbSkip()
				EndDo
				If lQuery
					dbSelectArea(cAliasSD1)
					dbCloseArea()
					ChkFile("SD1")
					dbSelectArea("SD1")
				EndIf
			EndIf
			dbSelectArea(cAliasSF1)
			dbSkip()
		EndDo
		If lQuery
			dbSelectArea(cAliasSF1)
			dbCloseArea()
			ChkFile("SF1")
			dbSelectArea("SF1")
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz o rateio do frete nos itens                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX	:= 1 To Len(aCols)
			If nRatDesp == 2 .And. nPesoTotal > 0
				aCols[nX][nPTotal]	:= NoRound((aCols[nX][nPPeso]/nPesoTotal)*mv_par01,2,@nDifTotal)
				For nw := 1 to Len(aAmarrAFN[nx])
					aAmarrAFN[nx,nw][6] := NoRound((aAmarrAFN[nx,nw][5]/nPesoTotal)*mv_par01,2)
					aAmarrAFN[nx,nw][7]	 := aCols[nX][nPTotal]
				Next nw
				If NoRound(nDifTotal,2) >= 0.01
					aCols[nX][nPTotal]	+= NoRound(nDifTotal,2)
					nDifTotal -= NoRound(nDifTotal,2)
				EndIf
				aCols[nX][nPVlUnit]	:= aCols[nX][nPTotal]
				nTotRateio += aCols[nX][nPTotal]
			Else
				aCols[nX][nPTotal]	:= NoRound((aCols[nX][nPTotal]/nVlrTotal)*mv_par01,2,@nDifTotal)

				For nw := 1 to Len(aAmarrAFN[nx])
					aAmarrAFN[nx,nw][6] := NoRound((aAmarrAFN[nx,nw][4]/nVlrTotal)*mv_par01,2)
					aAmarrAFN[nx,nw][7]	 := aCols[nX][nPTotal]
				Next nw

				If NoRound(nDifTotal,2) >= 0.01
					aCols[nX][nPTotal]	+= NoRound(nDifTotal,2)
					nDifTotal -= NoRound(nDifTotal,2)
				EndIf
				aCols[nX][nPVlUnit]	:= aCols[nX][nPTotal]
				nTotRateio += aCols[nX][nPTotal]
			EndIf
			// Acerto se houver diferenca no total rateado, ajusta no ultimo
			If nX = Len(aCols) .And. nTotRateio < mv_par01
				aCols[nX][nPTotal] += NoRound(mv_par01 - nTotRateio,2)
			EndIf
		Next nX
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta um Array de Notas conforme o numero de itens      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cFormul=="S"
			nY := 0
			For nX := 1 To Len(aCols)
				If nY==0
					aadd(aNotas,{})
				EndIf
				aadd(aNotas[Len(aNotas)],aCols[nX])
				nY++
				If nY == nMaxItem
					nY := 0
				EndIf
			Next nX
		Else
			aadd(aNotas,aCols)
		EndIf
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Trava os registros do SF1 - Exclusao                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If l119Exclui
			If !SoftLock("SF1")
				lContinua := .F.
			EndIf
		EndIf
		If l119Visual .Or. l119Exclui
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Monta array contendo os registros fiscais SF3.          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SF3")
			dbSetOrder(4)
			#IFDEF TOP
				If TcSrvType()<>"AS/400"
					lQuery    := .T.
					cAliasSF3 := "A119INCLUI"
					aStruSF3  := SF3->(dbStruct())
					cQuery    := "SELECT SF3.*,SF3.R_E_C_N_O_ SF3RECNO "
					cQuery    += "FROM "+RetSqlName("SF3")+" SF3 "
					cQuery    += "WHERE SF3.F3_FILIAL='"+xFilial("SF3")+"' AND "
					cQuery    += "SF3.F3_CLIEFOR='"+SF1->F1_FORNECE+"' AND "
					cQuery    += "SF3.F3_LOJA='"+SF1->F1_LOJA+"' AND "
					cQuery    += "SF3.F3_NFISCAL='"+SF1->F1_DOC+"' AND "
					cQuery    += "SF3.F3_SERIE='"+SF1->F1_SERIE+"' AND "
					cQuery    += "SF3.F3_FORMUL='"+SF1->F1_FORMUL+"' AND "
					cQuery    += "SF3.D_E_L_E_T_=' ' "
					cQuery    += "ORDER BY "+SqlOrder(SF3->(IndexKey()))

					cQuery := ChangeQuery(cQuery)

					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSF3,.T.,.T.)
					For nX := 1 To Len(aStruSF3)
						If aStruSF3[nX,2]<>"C"
							TcSetField(cAliasSF3,aStruSF3[nX,1],aStruSF3[nX,2],aStruSF3[nX,3],aStruSF3[nX,4])
						EndIf
					Next nX
				Else
			#ENDIF						
				MsSeek(xFilial()+SF1->F1_FORNECE+SF1->F1_LOJA+SF1->F1_DOC+SF1->F1_SERIE)
				#IFDEF TOP
				EndIf
				#ENDIF
			While !Eof() .And. lContinua .And.;
					xFilial("SF3") == (cAliasSF3)->F3_FILIAL .And.;
					SF1->F1_FORNECE == (cAliasSF3)->F3_CLIEFOR .And.;
					SF1->F1_LOJA == (cAliasSF3)->F3_LOJA .And.;
					SF1->F1_DOC == (cAliasSF3)->F3_NFISCAL .And.;
					SF1->F1_SERIE == (cAliasSF3)->F3_SERIE
				If Substr((cAliasSF3)->F3_CFO,1,1) < "5" .And. (cAliasSF3)->F3_FORMUL == SF1->F1_FORMUL
					aadd(aRecSF3,If(lQuery,(cAliasSF3)->SF3RECNO,SF3->(RecNo())))
				EndIf
				dbSelectArea(cAliasSF3)
				dbSkip()
			EndDo
			If lQuery
				dbSelectArea(cAliasSF3)
				dbCloseArea()
				dbSelectArea("SF3")
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Monta o Array contendo as registros do SDE           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SDE")
			dbSetOrder(1)		
			#IFDEF TOP
				If TcSrvType()<>"AS/400"
					lQuery    := .T.
					aStruSDE  := SDE->(dbStruct())
					cAliasSDE := "A119INCLUI"
					cQuery    := "SELECT SDE.*,SDE.R_E_C_N_O_ SDERECNO "
					cQuery    += "FROM "+RetSqlName("SDE")+" SDE "
					cQuery    += "WHERE SDE.DE_FILIAL='"+xFilial("SDE")+"' AND "
					cQuery    += "SDE.DE_DOC='"+SF1->F1_DOC+"' AND "
					cQuery    += "SDE.DE_SERIE='"+SF1->F1_SERIE+"' AND "
					cQuery    += "SDE.DE_FORNECE='"+SF1->F1_FORNECE+"' AND "
					cQuery    += "SDE.DE_LOJA='"+SDE->DE_LOJA+"' AND "
					cQuery    += "SDE.D_E_L_E_T_=' ' "
					cQuery    += "ORDER BY "+SqlOrder(SDE->(IndexKey()))

					cQuery := ChangeQuery(cQuery)

					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSDE,.T.,.T.)
					For nX := 1 To Len(aStruSDE)
						If aStruSDE[nX,2]<>"C"
							TcSetField(cAliasSDE,aStruSDE[nX,1],aStruSDE[nX,2],aStruSDE[nX,3],aStruSDE[nX,4])
						EndIf
					Next nX
				Else
			#ENDIF
				MsSeek(xFilial("SDE")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
				#IFDEF TOP
				EndIf
				#ENDIF
			While ( !Eof() .And. lContinua .And.;
					xFilial('SDE') == (cAliasSDE)->DE_FILIAL .And.;
					SF1->F1_DOC == (cAliasSDE)->DE_DOC .And.;
					SF1->F1_SERIE == (cAliasSDE)->DE_SERIE .And.;
					SF1->F1_FORNECE == (cAliasSDE)->DE_FORNECE .And.;
					SF1->F1_LOJA == (cAliasSDE)->DE_LOJA )
				If Empty(aBackSDE)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Montagem do aHeader                                          ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					dbSelectArea("SX3")
					dbSetOrder(1)
					MsSeek("SDE")
					While ( !EOF() .And. SX3->X3_ARQUIVO == "SDE" )
						If X3USO(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL .And. !"DE_CUSTO"$SX3->X3_CAMPO
							aadd(aBackSDE,{ TRIM(X3Titulo()),;
								SX3->X3_CAMPO,;
								SX3->X3_PICTURE,;
								SX3->X3_TAMANHO,;
								SX3->X3_DECIMAL,;
								SX3->X3_VALID,;
								SX3->X3_USADO,;
								SX3->X3_TIPO,;
								SX3->X3_ARQUIVO,;
								SX3->X3_CONTEXT })
						EndIf
						dbSelectArea("SX3")
						dbSkip()
					EndDo
					aHeadSDE  := aBackSDE
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Adiciona os campos de Alias e Recno ao aHeader para WalkThru.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					ADHeadRec("SDE",aHeadSDE)
				EndIf
				aadd(aRecSDE,If(lQuery,(cAliasSDE)->SDERECNO,SDE->(RecNo())))					
				If cItemSDE <> 	(cAliasSDE)->DE_ITEMNF
					cItemSDE	:= (cAliasSDE)->DE_ITEMNF
					aadd(aColsSDE,{cItemSDE,{}})
					nItemSDE++
				EndIf
				aadd(aColsSDE[nItemSDE][2],Array(Len(aHeadSDE)+1))
				For nY := 1 to Len(aHeadSDE)
					If IsHeadRec(aHeadSDE[nY][2])
						aColsSDE[nItemSDE][2][Len(aColsSDE[nItemSDE][2])][nY] := IIf(lQuery , (cAliasSDE)->SDERECNO , SDE->(Recno())  )
					ElseIf IsHeadAlias(aHeadSDE[nY][2])
						aColsSDE[nItemSDE][2][Len(aColsSDE[nItemSDE][2])][nY] := "SDE"
					ElseIf ( aHeadSDE[nY][10] <> "V")
						aColsSDE[nItemSDE][2][Len(aColsSDE[nItemSDE][2])][nY] := (cAliasSDE)->(FieldGet(FieldPos(aHeadSDE[nY][2])))
					Else
						aColsSDE[nItemSDE][2][Len(aColsSDE[nItemSDE][2])][nY] := (cAliasSDE)->(CriaVar(aHeadSDE[nY][2]))
					EndIf
					aColsSDE[nItemSDE][2][Len(aColsSDE[nItemSDE][2])][Len(aHeadSDE)+1] := .F.
				Next nY
				dbSelectArea(cAliasSDE)
				dbSkip()
			EndDo
			If lQuery
				dbSelectArea(cAliasSDE)
				dbCloseArea()
				dbSelectArea("SDE")
			EndIf
		EndIf
		If l119Exclui .And. lContinua
			aRecSF8	:=	A119GetSF8()
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta o Array contendo as duplicatas SE2             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If l119Visual .Or. l119Exclui
			If Empty(aRecSE2)
				dbSelectArea("SE2")
				dbSetOrder(6)
				#IFDEF TOP
					If TcSrvType()<>"AS/400"
						lQuery    := .T.
						aStruSE2  := SE2->(dbStruct())
						cAliasSE2 := "A119INCLUI"
						cQuery    := "SELECT SE2.*,SE2.R_E_C_N_O_ SE2RECNO "
						cQuery    += "FROM "+RetSqlName("SE2")+" SE2 "
						cQuery    += "WHERE SE2.E2_FILIAL='"+xFilial("SE2")+"' AND "
						cQuery    += "SE2.E2_FORNECE='"+SF1->F1_FORNECE+"' AND "
						cQuery    += "SE2.E2_LOJA='"+SF1->F1_LOJA+"' AND "
						cQuery    += "SE2.E2_PREFIXO='"+cPrefixo+"' AND "
						cQuery    += "SE2.E2_NUM='"+SF1->F1_DUPL+"' AND "
						cQuery    += "SE2.E2_TIPO='NF ' AND "
						cQuery    += "SE2.D_E_L_E_T_=' ' "
						cQuery    += "ORDER BY "+SqlOrder(SE2->(IndexKey()))

						cQuery := ChangeQuery(cQuery)

						dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSE2,.T.,.T.)
						For nX := 1 To Len(aStruSE2)
							If aStruSE2[nX][2]<>"C"
								TcSetField(cAliasSE2,aStruSE2[nX][1],aStruSE2[nX][2],aStruSE2[nX][3],aStruSE2[nX][4])
							EndIf
						Next nX
					Else
				#ENDIF
					MsSeek(xFilial()+SF1->F1_FORNECE+SF1->F1_LOJA+cPrefixo+SF1->F1_DUPL)
					#IFDEF TOP
					EndIf
					#ENDIF
				While ( !Eof() .And. lContinua .And.;
						xFilial("SE2") == (cAliasSE2)->E2_FILIAL .And.;
						SF1->F1_FORNECE == (cAliasSE2)->E2_FORNECE .And.;
						SF1->F1_LOJA == (cAliasSE2)->E2_LOJA .And.;
						cPrefixo == (cAliasSE2)->E2_PREFIXO .And.;
						SF1->F1_DUPL == (cAliasSE2)->E2_NUM )
					If (cAliasSE2)->E2_TIPO == "NF "
						aadd(aRecSE2,If(lQuery,(cAliasSE2)->SE2RECNO,(cAliasSE2)->(RecNo())))
					EndIf
					dbSelectArea(cAliasSE2)
					dbSkip()
				EndDo
				If lQuery
					dbSelectArea(cAliasSE2)
					dbCloseArea()
					dbSelectArea("SE2")
				EndIf
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz a montagem do aCols com os dados do SD1                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SD1")
		dbSetOrder(1)
		#IFDEF TOP
			If TcSrvType()<>"AS/400"
				lQuery    := .T.
				cAliasSD1 := "A119INCLUI"
				aStruSD1  := SD1->(dbStruct())
				cQuery    := "SELECT SD1.*,SD1.R_E_C_N_O_ SD1RECNO "
				cQuery    += "FROM "+RetSqlName("SD1")+" SD1 "
				cQuery    += "WHERE SD1.D1_FILIAL='"+xFilial("SD1")+"' AND "
				cQuery    += "SD1.D1_DOC='"+SF1->F1_DOC+"' AND "
				cQuery    += "SD1.D1_SERIE='"+SF1->F1_SERIE+"' AND "
				cQuery    += "SD1.D1_FORNECE='"+SF1->F1_FORNECE+"' AND "
				cQuery    += "SD1.D1_LOJA='"+SF1->F1_LOJA+"' AND "
				cQuery    += "SD1.D1_FORMUL='"+SF1->F1_FORMUL+"' AND "
				cQuery    += "SD1.D_E_L_E_T_=' ' "
				cQuery    += "ORDER BY "+SqlOrder(SD1->(IndexKey()))

				cQuery := ChangeQuery(cQuery)

				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSD1,.T.,.T.)
				For nX := 1 To Len(aStruSD1)
					If aStruSD1[nX][2]<>"C"
						TcSetField(cAliasSD1,aStruSD1[nX][1],aStruSD1[nX][2],aStruSD1[nX][3],aStruSD1[nX][4])
					EndIf
				Next nX
			Else
		#ENDIF
			MsSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
			#IFDEF TOP
			EndIf
			#ENDIF

		While ( !Eof().And. lContinua .And. ;
				(cAliasSD1)->D1_FILIAL== xFilial("SD1") .And. ;
				(cAliasSD1)->D1_DOC == SF1->F1_DOC .And. ;
				(cAliasSD1)->D1_SERIE == SF1->F1_SERIE .And. ;
				(cAliasSD1)->D1_FORNECE == SF1->F1_FORNECE .And. ;
				(cAliasSD1)->D1_LOJA == SF1->F1_LOJA )

			aadd(aRecSD1,If(lQuery,{(cAliasSD1)->SD1RECNO,(cAliasSD1)->D1_ITEM},{(cAliasSD1)->(RecNo()),(cAliasSD1)->D1_ITEM}))

			aadd(aCols,Array(Len(aHeader)+1))

			For nY := 1 To Len(aHeader)
				If IsHeadRec(aHeader[nY][2])
					aCols[Len(aCols)][nY] := IIf(lQuery , (cAliasSD1)->SD1RECNO , SD1->(Recno())  )
				ElseIf IsHeadAlias(aHeader[nY][2])
					aCols[Len(aCols)][nY] := "SD1"
				ElseIf ( aHeader[nY][10] <> "V")
					aCols[Len(aCols)][nY] := FieldGet(FieldPos(aHeader[nY][2]))
				Else
					aCols[Len(aCols)][nY] := CriaVar(aHeader[nY][2])
				EndIf
				aCols[Len(aCols)][Len(aHeader)+1] := .F.
			Next nY
			dbSelectArea(cAliasSD1)
			dbSkip()
		EndDo
		
		If lQuery
			dbSelectArea(cAliasSD1)
			dbCloseArea()
			dbSelectArea("SD1")
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta um Array de Notas conforme o numero de itens      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aadd(aNotas,aCols)
	EndIf

	If lContinua .And. Len(aNotas)>0
		For nX := 1 To Len(aNotas)
			If nX >= 2 .And. cFormul == "S"
				If ExistBlock("MT119SX5")
					cNFiscal := ExecBlock("MT119SX5",.F.,.F.,{cSerie})
					If ValType(cNFiscal) <> "C" .Or. Empty(cNFiscal)
						nOpcA	 := 0
						cNFiscal := Space(Len(SF1->F1_DOC))
					EndIf
				Else
					cNFiscal := NxtSX5Nota(cSerie)
				EndIf
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Inicializa a funcao fiscal                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MaFisIni(cA100For,cLoja,"F","C","R",MaFisRelImp("MT100",{"SD1","SF1"}),"D",!l119Exclui)
			
			If l103Visual .Or. l119Exclui
				If !Empty( MaFisScan("NF_RECISS",.F.) )
					MaFisAlt("NF_RECISS",SF1->F1_RECISS)
					cRecIss	:=	MaFisRet(,"NF_RECISS")
				EndIf
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Recupera o acols desta nota e renumera os itens              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			aCols := aNotas[nX]
			If l119Inclui
				cItem := StrZero(0,Len(SD1->D1_ITEM))
				For nY := 1 To Len(aCols)
					cItem := Soma1(cItem,Len(SD1->D1_ITEM))
					aCols[nY][nPItem]   := cItem
					For nw := 1 to Len(aAmarrAFN[ny])
						aAmarrAFN[ny,nw][8]	 := cItem
					Next nw
				Next nY
			EndIf
			MaColsToFis(aHeader,aCols,,"MT100",.T.)

			If l119Inclui .And. lTemICM
			    For nZ := 1 to Len(aItIcm)             
			        MaFisAlt("IT_ALIQICM",0,aItIcm[nZ])
			    Next	    
			Endif	
		
			MaFisToCols(aHeader,aCols,,"MT100")

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Inicializa a gravacao dos lancamentos do SIGAPCO          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			PcoIniLan("000054")

			If nOpcA == 0     
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Avalia botoes do usuario                                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ExistBlock( "MA119BUT" )
					If ValType( aUsButtons := ExecBlock( "MA119BUT", .F., .F. ) ) == "A"
						AEval( aUsButtons, { |x| AAdd( aButtons, x ) } ) 	 	
					EndIf 	
				EndIf   			
				aObjects := {}
				aadd( aObjects, { 0,    41, .T., .F. } )
				aadd( aObjects, { 100, 100, .T., .T. } )
				aadd( aObjects, { 0,    75, .T., .F. } )

				aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }

				aPosObj := MsObjSize( aInfo, aObjects )

				aPosGet := MsObjGetPos(aSizeAut[3]-aSizeAut[1],310,;
					{{8,35,75,100,194,220,260,280},; 
					{8,35,75,100,nPosGetLoja,194,220},;
					{5,70,160,205,295},;
					{6,34,200,215},;
					{6,34,75,103,148,164,230,253},;
					{6,34,200,218,280},;
					{11,50,150,190},;
					{273,130,190,293,205},;
					{005,025,065,085,125,145,185,205,250,275}})

				DEFINE MSDIALOG oDlg FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] TITLE cCadastro Of oMainWnd PIXEL				
						
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Limpa a variavel dMudaEmi                              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If FindFunction("SetVar113")
					SetVar113(cToD(""))        
				EndIf 
										
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Objeto criado para receber o foco quando pressionado o botao confirma ³
				//³ da dialog. Usado para identificar quando foi pressionado o botao      ³
				//³ confirma, atraves do parametro passado ao lostfocus                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				@ 100000,100000 MSGET oFoco103 VAR cVarFoco SIZE 12,09 PIXEL OF oDlg 
				oFoco103:Cargo := {.T.,.T.}
				oFoco103:Disable()			

				NfeCabDoc(oDlg,{aPosGet[1],aPosGet[2],aPosObj[1]},@bCabOk,.F..Or.l103Visual,,,,,@nCombo,@oCombo,@cCodRet,@oCodRet,,@aCodR,@cRecIss)

				oGetDados := MSGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpcx,'A119LinOk','A119TudOk','+D1_ITEM',.T.,aCpos2,,,900,,,,'NfeDelItem')
				oGetDados:oBrowse:bGotFocus	:= bCabOk

				oFolder := TFolder():New(aPosObj[3,1],aPosObj[3,2],aTitles,{"AHEADER"},oDlg,,,, .T., .F.,aPosObj[3,4]-aPosObj[3,2],aPosObj[3,3]-aPosObj[3,1],)
				oFolder:bSetOption := {|nDst| NfeFldChg(nDst,oFolder:nOption,oFolder,aFldCBAtu)}
				bRefresh := {|nX| NfeFldChg(nX,oFolder:nOption,oFolder,aFldCBAtu)}
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Folder dos Totalizadores                                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oFolder:aDialogs[1]:oFont := oDlg:oFont
				NfeFldTot(oFolder:aDialogs[1],aValores,aPosGet[3],@aFldCBAtu[1])
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Folder dos Fornecedores                                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oFolder:aDialogs[2]:oFont := oDlg:oFont
				NfeFldFor(oFolder:aDialogs[2],aInfForn,{aPosGet[4],aPosGet[5],aPosGet[6]},@aFldCBAtu[2])
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Folder das Despesas acessorias e descontos                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oFolder:aDialogs[3]:oFont := oDlg:oFont
				NfeFldDsp(oFolder:aDialogs[3],aValores,{aPosGet[7],aPosGet[8]},@aFldCBAtu[3])
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Folder dos Livros Fiscais                                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oFolder:aDialogs[4]:oFont := oDlg:oFont	
				oLivro := MaFisBrwLivro(oFolder:aDialogs[4],{5,4,( aPosObj[3,4]-aPosObj[3,2] ) - 10,53},.T.,IIf(!.F.,aRecSF3,Nil),.T.)
				aFldCBAtu[4] := {|| oLivro:Refresh()}
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Folder dos Impostos                                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oFolder:aDialogs[5]:oFont := oDlg:oFont	
				oFisRod	:=	MaFisRodape(nTpRodape,oFolder:aDialogs[5],,{5,4,( aPosObj[3,4]-aPosObj[3,2] )-10,53},@bIPRefresh,l103Visual,@cFornIss,@cLojaIss,aRecSE2,@cDirf,@cCodRet,@oCodRet,@nCombo,@oCombo,@dVencIss,@aCodR,@cRecIss,@oRecIss)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Folder do Financeiro                                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
				oFolder:aDialogs[6]:oFont := oDlg:oFont
				NfeFldFin(oFolder:aDialogs[6],l103Visual,aRecSE2,( aPosObj[3,4]-aPosObj[3,2] ) - 101,,@aHeadSE2,@aColsSE2,@aHeadSEV,@aColsSEV,@aFldCbAtu[6],.T.,@cModRetPIS,lPccBaixa)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Montagem do Folder Informacoes Diversas                             |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oFolder:aDialogs[nInfDiv]:oFont := oDlg:oFont			
				NfeFldDiv(oFolder:aDialogs[nInfDiv],{aPosGet[9]})
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    			//³ Transfere o foco para a getdados - nao retirar                 ³
	   			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oFoco103:bGotFocus := { || oGetDados:oBrowse:SetFocus() }			
				
				ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,;
				{||Eval(bRefresh,IIf(oFolder:nOption==6,1,6)).And.oFoco103:Enable(),oFoco103:SetFocus(),oFoco103:Disable(),;
				If(oGetDados:TudoOk() .And. oFoco103:Cargo[1].And. If(l119Inclui,NfeTotFin(aHeadSE2,aColsSE2,.F.),.T.) .And. NfeVldSEV(oFoco103:Cargo[2],aHeader,aCols,aHeadSEV,aColsSEV) .And. IIf(FindFunction("A103ChamaHelp") .And. l119Inclui,A103ChamaHelp(),.T.) .And. NfeNextDoc(@cNFiscal,@cSerie,l119Inclui),(nOpcA:=1,oDlg:End()),Eval({||nOpcA:=0,oFoco103:Cargo[1] :=.T.}))},;
				{||nOpc:=0,oDlg:End()},,aButtons),Eval(bRefresh))
				
			EndIf
			If nOpcA == 1 .And. (l119Inclui.Or.l119Exclui)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Inicializa a gravacao atraves nas funcoes MATXFIS         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MaFisWrite()  
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Indregua para o PIS / COFINS / CSLL                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				                                                                  
				#IFNDEF TOP 
				
					cIndex := CriaTrab(,.f.)
					
					cCond  := "E2_FILIAL='"      + xFilial( "SE2" )   + "' .AND. "
					cCond  += "E2_FORNECE='"     + cA100For           + "' .AND. " 	
					cCond  += "E2_LOJA='"        + cLoja              + "'"
				
					IndRegua("SE2",cIndex,"DTOS(E2_VENCREA)",, cCond,OemToAnsi(""))	
					nIndexSE2 := RetIndex("SE2")+1 
				
					dbSetIndex(cIndex+OrdBagExt())
				
				#ENDIF
				
				Begin Transaction
					SF1->(dbClearFilter())
	            If nX >= 2 .And. cFormul == "S"
	           		// Para MultNotas (MV_NUMITEM) recalcular as parcelas por NF
						NfeFldFin(,.F.,@aRecSE2,0,.F.,@aHeadSE2,@aColsSE2,@aHeadSEV,@aColsSEV,,.T.)
						nRecSF1 := 0
	            EndIf
					A103Grava(l119Exclui,lGeraLanc,lDigita,lAglutina,aHeadSE2,aColsSE2,aHeadSEV,aColsSEV,@nRecSF1,aRecSD1,aRecSE2,aRecSF3,Nil,aHeadSDE,aColsSDE,aRecSDE,.F.,.T.,@aRecSF1Ori,Nil,Nil,cFornIss,cLojaIss,Nil,Nil,cDirf,cCodRet,Nil,nIndexSE2,,dVencIss,,,,,,,aCodR,cRecIss,Nil,aCtbInf,aNfeDanfe)
					A119Grava(l119Exclui,nRecSF1,aRecSF1Ori,aRecSF8,aAmarrAFN)
				End Transaction
				
				If !(Type("lGeraComFi") == "U")
			   		If lGeraComFi
			   			AtuCompImp(l119Exclui,lAglutProd,aRecSF1Ori,nRecSF1)
			   		Endif
			   	Endif       

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Executa gravacao da contabilidade     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Len(aCtbInf) != 0
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Cria nova transacao para garantir atualizacao do documento ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Begin Transaction
					If CtbInUse() // modulo CTB
						cA100Incl(aCtbInf[1],aCtbInf[2],3,aCtbInf[3],aCtbInf[4],aCtbInf[5],,,,aCtbInf[7],,aCtbInf[6])
					Else // modulo CON
						If cA100Incl(aCtbInf[1],aCtbInf[2],3,aCtbInf[3],aCtbInf[4],aCtbInf[5])
							If !SF1->(Deleted())
								RecLock("SF1",.F.)
								SF1->F1_DTLANC := dDataBase
								MsUnLock()
							EndIf
						EndIf
					Endif
					End Transaction
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Apaga o arquivo da Indregua                                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				#IFNDEF TOP				
					RetIndex( "SE2" )  
					FErase( cIndex+OrdBagExt() ) 
				#ENDIF		
				
				If ExistBlock("MT119AGR")
					ExecBlock("MT119AGR",.F.,.F.)
				EndIf
			Else
				nX := Len(aNotas)
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Finaliza a gravacao dos lancamentos do SIGAPCO e apaga lancamentos de bloqueio nao utilizados ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			PcoFinLan("000054")
			
			MaFisEnd()
		Next nX
	EndIf		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Destrava os registros na alteracao e exclusao          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsUnlockAll()
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona a area de trabalho 1 para manter uma chave de indice selecionada     ³
//³ Caso contrario ocorrera erro na funcao mbrowse                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SF1->( dbSetOrder( 1 ) ) 

CloseBrowse()	
Return .T.
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A119LinOk ³ Autor ³Edson Maricate         ³ Data ³27.03.2000 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de validacao da Linha Ok da GetDados                  ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto da GetDados                                    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo efetuar a validacao do preenchi³±±
±±³          ³mento das linhas da getdados                                 ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A119LINOK()

Local aArea	   := GetArea()
Local lRet	   := .T.
Local nPCod    := aScan(aHeader,{|x| AllTrim(x[2])=="D1_COD"})
Local nPUm     := aScan(aHeader,{|x| AllTrim(x[2])=="D1_UM"})
Local nPQuant  := aScan(aHeader,{|x| AllTrim(x[2])=="D1_QUANT"})
Local nPVUnit  := aScan(aHeader,{|x| AllTrim(x[2])=="D1_VUNIT"})
Local nPTotal  := aScan(aHeader,{|x| AllTrim(x[2])=="D1_TOTAL"})
Local nPTes    := aScan(aHeader,{|x| AllTrim(x[2])=="D1_TES"})
Local nPCfo    := aScan(aHeader,{|x| AllTrim(x[2])=="D1_CF"})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica preenchimento dos campos da linha do acols      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If CheckCols(N,aCols)
	If !aCols[n][Len(aCols[n])]
		Do Case
		Case Empty(aCols[n][nPCod])   .Or. ;
				Empty(aCols[n][nPVUnit]) .Or. ;
				Empty(aCols[n][nPTotal]) .Or. ;
				Empty(aCols[n][nPCFO])   .Or. ;
				Empty(aCols[n][nPTES])
			Help("  ",1,"A100VZ")
		Case !ExistCpo('SF4',aCols[n][nPTes])
			lRet := .F.
		OtherWise
			lRet := .T.
		EndCase
	Else
		lRet := .T.
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pontos de Entrada									     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .And. (ExistTemplate("MT100LOK"))
		lRet := ExecTemplate("MT100LOK",.F.,.F.,{lRet})
		If ValType(lRet) <> "L"
			lRet := .T.			
		EndIf
	EndIf
	If lRet .And. (ExistBlock("MT100LOK"))
		lRet := ExecBlock("MT100LOK",.F.,.F.,{lRet})
		If ValType(lRet) <> "L"
			lRet := .T.			
		EndIf
	EndIf

Else
	lRet := .F.
EndIf
RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A119TudOk ³ Autor ³ Edson Maricate        ³ Data ³08.02.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Critica se as linhas digitadas estao OK.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA119                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A119Tudok()
Local lRet		:= .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a condicao de pagamento.           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If MaFisRet(,"NF_BASEDUP") > 0 .And. Empty(cCondicao)
	HELP("  ",1,"A100COND")
	lRet := .F.
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a natureza                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If MaFisRet(,"NF_BASEDUP") > 0 .And. Empty(MaFisRet(,"NF_NATUREZA")) .And. cTipo<>"D"
	If SuperGetMV("MV_NFENAT")
		Help("  ",1,"A103NATURE")
		If ( Type("l103Auto") == "U" .Or. !l103Auto )
			oFolder:nOption := 6
		EndIf
		lRet := .F.
	EndIf
EndIf


If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz chamada ao PE para permitir validar o aCols ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .And. (ExistTemplate("MT100LOK"))
		lRet := ExecTemplate("MT100LOK",.F.,.F.,{lRet})
		If ValType(lRet) <> "L"
			lRet := .T.			
		EndIf
	EndIf
	If lRet .And. (ExistBlock("MT100LOK"))
		lRet := ExecBlock("MT100LOK",.F.,.F.,{lRet})
		If ValType(lRet) <> "L"
			lRet := .T.			
		EndIf
	EndIf
EndIf

If lRet .And. ExistBlock("MT119TOK")
	lRet := ExecBlock("MT119TOK",.F.,.F.,{lRet})
	If ValType(lRet) <> "L"
		lRet := .T.	
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A119Grava ³ Autor ³ Edson Maricate        ³ Data ³08.02.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Complementa a gravacao da NF de Frete                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA119                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function  A119Grava(l119Exclui,nRecSF1,aRecSF1Ori,aRecSF8,aAmarrAFN)

Local aArea	:= GetArea()
Local nX    := 0
Local ny		:= 0
Local nw		:= 0
Local nDecAFN	:= TamSX3("AFN_QUANT")[2]
DEFAULT aAmarrAFN	:=	{}

If !l119Exclui
	dbSelectArea("SF1")
	MsGoto(nRecSF1)
	cNfFrete := SF1->F1_DOC
	cSeFrete := SF1->F1_SERIE
	cForFrete:= SF1->F1_FORNECE
	cLojFrete:= SF1->F1_LOJA
	For nX	:=  1 to Len(aRecSF1Ori)
		dbSelectArea("SF1")	
		MsGoto(aRecSF1Ori[nX])
		dbSelectArea("SF8")
		RecLock("SF8",.T.)
		SF8->F8_FILIAL	:= xFilial("SF8")
		SF8->F8_DTDIGIT := SF1->F1_DTDIGIT
		SF8->F8_NFDIFRE	:= cNfFrete
		SF8->F8_SEDIFRE	:= cSeFrete
		SF8->F8_TRANSP	:= cForFrete
		SF8->F8_LOJTRAN	:= cLojFrete
		SF8->F8_NFORIG	:= SF1->F1_DOC
		SF8->F8_SERORIG	:= SF1->F1_SERIE
		SF8->F8_FORNECE	:= SF1->F1_FORNECE
		SF8->F8_LOJA	:= SF1->F1_LOJA
		SF8->F8_TIPO	:= "D"
		MsUnlock()

		dbSelectArea("SF1")
		RecLock("SF1",.F.)
		SF1->F1_ORIGLAN	:= If(SF1->F1_ORIGLAN=="F ","FD"," D")
		SF1->F1_OK      := ""
		MsUnlock()

		dbSelectArea("SD1")
        dbClearFilter()        
        dbSetOrder(1)
		MsSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
        While ( !Eof() .And. SD1->D1_FILIAL == xFilial("SD1") .And.;
					            SD1->D1_DOC    == SF1->F1_DOC    .And.;
				 	            SD1->D1_SERIE  == SF1->F1_SERIE  .And.;
					            SD1->D1_FORNECE== SF1->F1_FORNECE.And.;
					            SD1->D1_LOJA   == SF1->F1_LOJA )
	
	      RecLock("SD1",.F.,.T.)
	      SD1->D1_ORIGLAN   := If(SD1->D1_ORIGLAN=="F ","FD"," D")
	      MsUnlock()		
	
	      dbSelectArea("SD1")
	      dbSkip()
		EndDo

	Next
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava a tabela de apontamento do SIGAPMS                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For ny := 1 to Len(aAmarrAFN)
		For nw := 1 to Len(aAmarrAFN[ny])
			If aAmarrAFN[ny][nw][6] > 0
				RecLock("AFN",.T.)
				AFN->AFN_FILIAL := xFilial("AFN")
				AFN->AFN_PROJET	:= aAmarrAFN[ny][nw][1]
				AFN->AFN_REVISA	:= aAmarrAFN[ny][nw][2]
				AFN->AFN_TAREFA	:= aAmarrAFN[ny][nw][3]
				AFN->AFN_QUANT	:= 1
				AFN->AFN_DOC		:= cNfFrete
				AFN->AFN_SERIE	:= cSeFrete
				AFN->AFN_FORNEC	:= cForFrete
				AFN->AFN_LOJA		:= cLojFrete
				AFN->AFN_ITEM		:= aAmarrAFN[ny][nw][8]
				AFN->AFN_TIPONF		:= SF1->F1_TIPO
				AFN->AFN_COD		:= aAmarrAFN[ny][nw][9]
				MsUnlock()
			EndIf
		Next nw
	Next ny
Else
	For nX := 1 to Len(aRecSF8)
		dbSelectArea("SF8")
		MsGoto(aRecSF8[nX])
		dbSelectArea("SF1")
		dbClearFilter()        
		dbSetOrder(1)
		If SF1->(dbSeek(xFilial("SF1")+SF8->F8_NFORIG+SF8->F8_SERORIG+SF8->F8_FORNECE+SF8->F8_LOJA+"N"))
			Reclock("SF1",.F.,.T.)
			SF1->F1_ORIGLAN   := If(SF1->F1_ORIGLAN=="FD","F ","  ")
			MsUnlock()
			dbSelectArea("SD1")
			dbClearFilter()        
			dbSetOrder(1)
			MsSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
			While ( !Eof() .And. SD1->D1_FILIAL == xFilial("SD1") .And.;
					            SD1->D1_DOC    == SF1->F1_DOC    .And.;
				 	            SD1->D1_SERIE  == SF1->F1_SERIE  .And.;
					            SD1->D1_FORNECE== SF1->F1_FORNECE.And.;
					            SD1->D1_LOJA   == SF1->F1_LOJA )
	
				RecLock("SD1",.F.,.T.)
				SD1->D1_ORIGLAN   := IIF(SD1->D1_ORIGLAN=="FD","F ","  ")
				MsUnlock()		
				dbSelectArea("SD1")
				dbSkip()
			EndDo
		EndIf
		dbSelectArea("SF8")
		RecLock("SF8",.F.,.T.)
		dbDelete()
		MsUnlock()
	Next
EndIf
RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A119GetSF8³ Autor ³ Bruno Sobieski        ³ Data ³22.07.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Pega os registros do SF8 referentes a nota fiscal atual     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MATA119,LOCXNF (NAO DEFINIR COMO STATIC!!!)                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function a119GetSF8()
Local aRet		:=	{}
Local lQuery	:=	.F.
Local	cAliasSF8 := "SF8"
#IFDEF TOP
	Local	aStruSF8 :=	{}
	Local cQuery   := ""
	Local nX       := 0
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega os itens do SF8                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
dbSelectArea("SF8")
dbSetOrder(1)
#IFDEF TOP
	If TcSrvType()<>"AS/400"
		lQuery := .T.
		cAliasSF8 := "A119INCLUI"
		aStruSF8  := SF8->(dbStruct())
		cQuery    := "SELECT SF8.*,SF8.R_E_C_N_O_ SF8RECNO "
		cQuery    += "FROM "+RetSqlName("SF8")+" SF8 "
		cQuery    += "WHERE SF8.F8_FILIAL = '"+xFilial("SF8")+"' AND "
		cQuery    += "SF8.F8_NFDIFRE = '"+SF1->F1_DOC+"' AND "
		cQuery    += "SF8.F8_SEDIFRE = '"+SF1->F1_SERIE+"' AND "
		cQuery    += "SF8.F8_TRANSP = '"+SF1->F1_FORNECE+"' AND "
		cQuery    += "SF8.F8_LOJTRAN = '"+SF1->F1_LOJA+"' AND "
		cQuery    += "SF8.D_E_L_E_T_= ' ' "
		cQuery    += "ORDER BY "+SqlOrder(SF8->(IndexKey()))

		cQuery    := ChangeQuery(cQuery)

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSF8,.T.,.T.)
		For nX := 1 To Len(aStruSF8)
			If aStruSF8[nX][2]<>"C"
				TcSetField(cAliasSF8,aStruSF8[nX][1],aStruSF8[nX][2],aStruSF8[nX][3],aStruSF8[nX][4])
			EndIf
		Next nX
	Else
#ENDIF
	MsSeek(xFilial()+SF1->F1_DOC+SF1->F1_SERIE)
	#IFDEF TOP
	EndIf
	#ENDIF
While !Eof() .And. xFilial("SF8") == F8_FILIAL .And.;
		SF1->F1_DOC == F8_NFDIFRE .And.;
		SF1->F1_SERIE == F8_SEDIFRE

	If SF1->F1_FORNECE == F8_TRANSP .And.;
			SF1->F1_LOJA == F8_LOJTRAN

		Aadd(aRet,If(lQuery,(cAliasSF8)->SF8RECNO,(cAliasSF8)->(RecNo())))

	EndIf
	dbSelectArea(cAliasSF8)
	dbSkip()
EndDo
If lQuery
	dbSelectArea(cAliasSF8)
	dbCloseArea()
	dbSelectArea("SF8")
EndIf

Return aRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³Alexandre Lemes     º Data ³ 21/02/2003  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATA119 AP6                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()

Local aArea   := GetArea() 
Local nTamSX1 := Len(SX1->X1_GRUPO)
Local aHelpPor:= {}
Local aHelpEng:= {}
Local aHelpSpa:= {}

dbSelectArea("SX1")
dbSetOrder(1)

If dbSeek(PADR("MTA119",nTamSX1)+"05")
	RecLock("SX1")
	Replace X1_VALID with 'A119Forn()'	
	MsUnlock()
EndIf

If dbSeek(PADR("MTA119",nTamSX1)+"06")
	RecLock("SX1")
	Replace X1_VALID with 'A119Forn()'	
	MsUnlock()
EndIf

If dbSeek(PADR("MTA114",nTamSX1)+"04")
	RecLock("SX1")
	Replace X1_VALID with 'A119VldF()'	
	MsUnlock()
EndIf

If dbSeek(PADR("MTA114",nTamSX1)+"05")
	RecLock("SX1")
	Replace X1_VALID with 'A119VldF()'
	MsUnlock()
EndIf

If dbSeek(PADR("MTA114",nTamSX1)+"01")
	RecLock("SX1")
	Replace X1_VALID with 'AltConF3("MV_PAR01")'
	MsUnlock()
EndIf

If dbSeek(PADR("MTA114",nTamSX1)+"06")
	RecLock("SX1")
	Replace X1_VALID with 'AltConF3("MV_PAR06")'
	MsUnlock()
EndIf

If dbSeek(PADR("MTA114",nTamSX1)+"04")
	RecLock("SX1")
	Replace X1_VALID with 'A114Forn()'
	MsUnlock()
EndIf

If dbSeek(PADR("MTA114",nTamSX1)+"05")
	RecLock("SX1")
	Replace X1_VALID with 'A114Forn()'
	MsUnlock()
EndIf

//"Gera Compl Fis."
aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}	
Aadd(aHelpPor,"Gera Complemento de Importação para a   ")
Aadd(aHelpPor,"tabela de Complementos Fiscais          ")
aHelpSpa := aHelpEng := aHelpPor
PutSx1(	"MTA114","08","Gera Compl Fis.","Gera Compl Fis.","Gera Compl Fis.",;
		"mv_ch8","N",1,0,0,"C","","","","","mv_par08","Sim","Si","Yes","","Nao","No","No",;
		"","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)


RestArea( aArea ) 

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A119FORN ³ Autor ³Aline Sebrian          ³ Data ³ 01/07/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Validacao do Fornecedor Padrao.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void A119FORN(boolean)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SX1->X1_VALID				                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A119Forn()

Local lRet  := .T.

If !Empty(mv_par06)
	lRet  := ExistCpo("SA2",mv_par05+mv_par06)
EndIf

If !lRet
	mv_par06 := Space(Len(SA2->A2_LOJA))
EndIF

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A119VldF ³ Autor ³ TOTVS                 ³ Data ³ 09/08/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validação do código do fornecedor na tela de parâmetros.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A119VldF()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A119VldF()

Local aArea		:= GetArea()
Local aAreaSA2	:= SA2->(GetArea())
Local cForn		:= MV_PAR04
Local cLoja		:= MV_PAR05
Local lRet		:= .T.

If !Empty(cForn)
	dbSelectArea("SA2")
	If Empty(cLoja) .Or. cLoja == Nil
		dbSetOrder(1)
		lRet := MsSeek(xFilial("SA2")+cForn)
		If !lRet
			HELP("  ",1,"REGNOIS")
		EndIf
	Else
		dbSetOrder(1)
		lRet := MsSeek(xFilial("SA2")+cForn+cLoja)
		If !lRet
			HELP("  ",1,"REGNOIS")
		EndIf
	EndIf
EndIf

RestArea(aAreaSA2)
RestArea(aArea)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³AltConF3     ³ Autor ³ TOTVS                   ³ Data ³09/12/11       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Altera a consulta padrao do Fornecedor/Cliente na tela de parâmetros  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AltConF3()                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                      ³±±
±±³          |                         										        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MATA119	                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function AltConF3(cVar)

If cVar=="MV_PAR01"
	If MV_PAR06==2			// Nota de Devolução/Beneficiamento
		aTrocaF3 := {{"MV_PAR04","SA1"}}
	EndIf
Else 
	If MV_PAR06==1			// Nota Normal
		aTrocaF3 := {{"MV_PAR04","SA2"}}
	Else					// MV_PAR06==2 - Nota de Devolução/Beneficiamento
		aTrocaF3 := {{"MV_PAR04","SA1"}}
	EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³AltConF3     ³ Autor ³ TOTVS                     ³ Data ³09/12/11     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Altera a consulta padrao do Fornecedor/Cliente na tela de parâmetros  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AltConF3()                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                      ³±±
±±³          |                         										        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MATA119	                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A114Forn()

Local lRet  := .T.

If MV_PAR06==1			// Nota Normal
	If mv_par05 <> SA2->A2_LOJA
		mv_par05 := SA2->A2_LOJA
	EndIf
Else					// MV_PAR06==2 - Nota de Devolução/Beneficiamento
	If mv_par05 <> SA1->A1_LOJA
		mv_par05 := SA1->A1_LOJA
	EndIF
EndIf

Return(lRet)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |AtuCompImp| Autor ³Luccas Curcio                 ³ Data ³15.08.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualizacao do Complemento Fiscal de Importacao                   ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ExpL1 := AtuCompImp (lExclusao, lAglutProd, aRecSF1Ori, nRecSF1)   ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros|lExclusao  -> Indica se eh Exclusao ou Inclusao                    ³±±
±±³          ³lAglutProd -> Indica se existe aglutinacao por produto             ³±±
±±³          ³aRecSF1Ori -> RecNo da Nota Fiscal Original                        ³±± 
±±³          ³nRecSF1    -> RecNo da Nota Fiscal que esta sendo gerada           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1 - Nil                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACOM - SIGAFIS                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuCompImp(lExclusao,lAglutProd,aRecSF1Ori,nRecSF1)
Local	cChvCD5		:=	""
Local	cChvCDB		:=	""
Local	cChvSFT		:=	""
Local	cItemCDB	:=	""
Local	cCodCDB		:=	""
Local   cDtEntrada  :=  ""
Local	aAreaSF1	:=	SF1->(GetArea())
Local	aItens		:=	{}
Local	aItens2		:=	{}
Local	aCabec		:=	{}
Local	aCmpsCD5	:=	{}
Local	aCmpsNum	:=	{}
Local	nX			:=	0
Local	nI			:=	0
Local	nPos		:=	0
Local	nPos2		:=	0
Local	nPosItem	:=	0
Local   lCD5        := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gravo as informacoes da nota que esta sendo gerada no array aCabec³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SF1->(dbGoTo(nRecSF1))
aCabec	:=	{SF1->F1_FILIAL, SF1->F1_DOC, SF1->F1_SERIE, SF1->F1_ESPECIE, SF1->F1_FORNECE, SF1->F1_LOJA}

//ÚÄÄÄÄÄÄÄÄ¿
//³Inclusao³
//ÀÄÄÄÄÄÄÄÄÙ
If !lExclusao
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciono a nota fiscal de origem, para buscar os dados originais³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SF1->(dbGoTo(aRecSF1Ori[1]))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Crio chave para as tabelas CD5 (Compl Importacao), CDB (Log auditoria de Complementos) e SFT (Itens do Livro)  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cChvCD5	:=	SF1->(F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA)
	cChvCDB	:=	SF1->(F1_FILIAL+"E"+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA)
	cChvSFT	:=	SF1->(F1_FILIAL+"E"+F1_SERIE+F1_DOC+F1_FORNECE+F1_LOJA)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Abro a tabela CDB	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    DbSelectArea("CDB")
    CDB->(dbSetOrder(1))
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona a tabela CD5³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("CD5")
	CD5->(DbSetOrder(4))
	If CD5->(MsSeek(cChvCD5))

		lCD5 := .T. 

	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Procuro no dicionario quais campos numericos de valor que serao utilizados em situacao de aglutinacao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SX3")
		dbSetOrder(1)
		MsSeek("CD5")
		While !Eof() .And. (SX3->X3_ARQUIVO == "CD5")
			If SX3->X3_TIPO == "N" .And. SX3->X3_TAMANHO > 7
				aAdd(aCmpsNum,Alltrim(SX3->X3_CAMPO))
			Endif
			SX3->(DbSkip())
		Enddo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Construo o array a CmpsCD5 com a estrutura da tabela CD5, com todos os campos presentes no dicionario ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCmpsCD5	:=	CD5->(DbStruct())
        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Faco um laco na tabela CD5, utilizando como chave a nota original, buscando os registros relacionados a ela ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While !CD5->(Eof()) .And. cChvCD5 == CD5->(CD5_FILIAL+CD5_DOC+CD5_SERIE+CD5_FORNECE+CD5_LOJA)
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciono a tabela SFT para buscar o codigo do produto do registro na CD5.				³
			//³Guardo o codigo no array aItens2 e relaciono com a posicao do array, pois caso a rotina	³
			//³aglutinar por produto, irei somar os valores na posicao correto do array aItens.			³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPos := 0
			DbSelectArea("SFT")
			SFT->(DbSetOrder(1))
			If SFT->(MsSeek(cChvSFT+CD5->CD5_ITEM))
				If (nPos := aScan(aItens2, {|z| z[2] == SFT->FT_PRODUTO})) == 0
					aAdd(aItens2, {Len(aItens2),SFT->FT_PRODUTO})
				Endif	
			Endif
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se utilizo aglutinacao e o codigo ja foi utilizado em outro registro, vou varrer a estrutura		³
			//³da tabela CD5 procurando pelos campos numericos ja informados em aCmpsNum, e entao irei somar	³
			//³os valores para o array aItens, que sera gravado nos novos registro da tabela CD5				³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lAglutProd .And. nPos > 0
				For nX := 1 To Len(aCmpsCD5)
					If aScan(aCmpsNum,{|x| x==aCmpsCD5[nX][1]}) > 0
						If (nPos2 := aScan(aItens[nPos],{|a| a[1]==aCmpsCD5[nX][1]})) > 0
							aItens[nPos][nPos2][2] += CD5->(&(aCmpsCD5[nX][1]))
						Endif
					Endif
				Next nX
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Construo nova posicao no array a Itens e gravo os valores originais, exceto para os campos do 	³
			//³cabecalho, que devo utilizar as informacoes da nota que esta sendo gerada						³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Else
				aAdd(aItens, {})
				nPos := Len(aItens)	
					
				For nX := 1 To Len(aCmpsCD5)
				    If aCmpsCD5[nX][1]$"CD5_ITEM"
				    	aAdd(aItens[nPos],{aCmpsCD5[nX][1],{CD5->(&(aCmpsCD5[nX][1])),StrZero(nPos,4)}})	 
					Elseif !(aCmpsCD5[nX][1]$"CD5_FILIAL/CD5_DOC/CD5_SERIE/CD5_FORNECE/CD5_LOJA/CD5_ESPEC")
						aAdd(aItens[nPos],{aCmpsCD5[nX][1],CD5->(&(aCmpsCD5[nX][1]))})
					Endif
				Next nX
			Endif
			CD5->(DbSkip())
		Enddo
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Efetua gravacao das tabelas CD5 e CDB³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 To Len(aItens)
		
			CD5->(RecLock("CD5",.T.))
		
			CD5->CD5_FILIAL		:=	aCabec[1]
			CD5->CD5_DOC		:=	aCabec[2]
			CD5->CD5_SERIE		:=	aCabec[3]
			CD5->CD5_ESPEC		:=	aCabec[4]
			CD5->CD5_FORNECE	:=	aCabec[5]
			CD5->CD5_LOJA		:=	aCabec[6]
		
			For nI := 1 To Len(aItens[nX])
				If (nPos := aScan(aCmpsCD5, {|x| x[1] == aItens[nX][nI][1]})) > 0
					If aItens[nX][nI][1]$"CD5_ITEM"
						nPosItem := nI
						If lAglutProd
							CD5->(&(aCmpsCD5[nPos][1])) := aItens[nX][nI][2][2]
						Else
							CD5->(&(aCmpsCD5[nPos][1])) := aItens[nX][nI][2][1]
						Endif	
					Else 
						CD5->(&(aCmpsCD5[nPos][1])) := aItens[nX][nI][2]
					Endif
				Endif
			Next nI
			
			CD5->(MsUnLock())
			FkCommit()
			
			If CDB->(MsSeek(cChvCDB+aItens[nX][nPosItem][2][1]))
				cItemCDB	:=	aItens[nX][nPosItem][2][2]
				cCodCDB		:=	CDB->CDB_COD	
				If !(CDB->(MsSeek(xFilial("CDB")+"E"+aCabec[2]+aCabec[3]+aCabec[5]+aCabec[6]+CDB->CDB_ITEM+CDB->CDB_COD+"7")))
					RecLock("CDB",.T.)
					CDB->CDB_FILIAL	:= xFilial("CDB")
					CDB->CDB_TPMOV	:= "E"
					CDB->CDB_DOC	:= aCabec[2]
			  		CDB->CDB_SERIE	:= aCabec[3]
					CDB->CDB_ESPEC	:= aCabec[4]
					CDB->CDB_CLIFOR	:= aCabec[5]
					CDB->CDB_LOJA	:= aCabec[6]
					CDB->CDB_ITEM	:= cItemCDB
					CDB->CDB_COD	:= cCodCDB
					CDB->CDB_COMPL	:= "7"
					MsUnLock()
					FkCommit()
				Endif
			Endif
		Next nX
	Endif
//ÚÄÄÄÄÄÄÄÄ¿
//³Exclusao³
//ÀÄÄÄÄÄÄÄÄÙ
Else
	cChvCD5	:=	SF1->(F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA)
	
	DbSelectArea("CD5")
	CD5->(dbSetOrder(4))
		
	If CD5->(MsSeek(cChvCD5))

		lCD5 := .T. 
		
		Begin Transaction
			While !CD5->(Eof()) .And. cChvCD5 == CD5->(CD5_FILIAL+CD5_DOC+CD5_SERIE+CD5_FORNECE+CD5_LOJA)

				RecLock("CD5",.F.)
				CD5->(dbDelete())
				MsUnLock()

				CD5->(DbSkip())
			Enddo
		End Transaction
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Integracao NATIVA PROTHEUS x TAF    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( cPaisLoc == "BRA" .And. GetNewPar( "MV_INTTAF", "N" ) == "S") .And. (SFT->(FieldPos("FT_TAFKEY")) > 0 )
			
	If lCD5 .And. FindFunction("TAFVldAmb") .And. TAFVldAmb("1") .And. FindFunction("DocFisxTAF")
		
		dbSelectArea("SFT")
		SFT->(dbSetOrder(1))
		SFT->(dbSeek(aCabec[1]+"E"+aCabec[3]+aCabec[2]+aCabec[5]+aCabec[6]))
		cDtEntrada := SFT->FT_ENTRADA
		Do While (SFT->(!Eof())           .And.;
		  	SFT->FT_FILIAL  == aCabec[1]  .And.;
			SFT->FT_TIPOMOV == "E" 		   .And.;
			SFT->FT_SERIE   == aCabec[3]  .And.;
			SFT->FT_NFISCAL == aCabec[2]  .And.;
			SFT->FT_CLIEFOR == aCabec[5]  .And.;
			SFT->FT_LOJA    == aCabec[6] )
			
			RecLock("SFT",.F.)
			SFT->FT_TAFKEY := ""
			SFT->(MsUnLock())
			FkCommit()
			
			SFT->(dbSkip())
			
		EndDo
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Chama Job para intregacao NATIVA do documento fiscal do Protheus no TAF³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		StartJob( "DocFisxTAF",GetEnvServer(),.F., cEmpAnt,cFilAnt , {aCabec[2],aCabec[3],aCabec[5],aCabec[6],"E",cDtEntrada} )
		
	EndIf
	
EndIf
 

RestArea(aAreaSF1)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³DespVisual³ Autor ³Aline S Damasceno      ³ Data ³23.01.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Botao para visualizar documentos de entrada                 ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACOM			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function DespVisual()
PRIVATE cCadastro	 := STR0003 + " - " + STR0005 //"Despesa de Importação"

A103NFiscal( "SF1", SF1->( RecNo() ), 2 )
Return
