#Include "Mata101.ch"   //LUCAS
#Include "TOTVS.ch"
#Include "Folder.ch"
#Include "RWMAKE.CH"
//#include "extra.prg"  // Jose Luis
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ FUNCAO     ³ MATA101    ³ AUTOR ³ Claudinei M. Benzi    ³ DATA ³ 14.07.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ DESCRICAO  ³ Entrada de Notas Fiscais de Compra                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ USO        ³ Generico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR    ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³BRUNO Sobieski  ³27.07.99³Melhor³Modificar nomes de função para A101.      ³±±
±±³Julio Wittwer   ³02.08.99³Meta  ³Interpretar MV_CRNEG                      ³±±
±±³BRUNO Sobieski  ³02.09.99³Melhor³Reemplazo de oQual:nAt pela var nQualnAt, ³±±
±±³                ³        ³      ³e da propiedade lAutoedit pela lReadOnly. ³±±
±±³                ³        ³      ³Adaptacao para PROTHEUS, la var nQualnAt, ³±±
±±³                ³        ³      ³e da propiedade lAutoedit pela lReadOnly. ³±±
±±³Bruno Sobieski  ³23.09.99³Melhor³Acerto parea apagar o SE2 na cancelacao.  ³±±
±±³Bruno Sobieski  ³01.10.99³Melhor³Acerto parea achar o registro certo no SD1³±±
±±³                ³        ³      ³ SF1 considerando a especie.              ³±±
±±³Bruno Sobieski  ³07.10.99³Melhor³Acertos para o tratamento da especie.     ³±±
±±³Bruno Sobieski  ³14.10.99³Melhor³Acertos para CHILE (Fernando Dourado).    ³±±
±±³Bruno Sobieski  ³15.10.99³Melhor³Inicializa‡Æo do cSerie com Criavar.      ³±±
±±³Denis Martins   ³01.12.99³      ³Acerto p/Local.COLOMBIA (Denis Martins)   ³±±
±±³Marcello Gabriel³20.12.99³oooooo³Acerto p/Local.MEXICO                     ³±±
±±³Marcello Gabriel³23.12.99³oooooo³Criacao de aRetenc para o tratamento das  ³±±
±±³                ³        ³      ³retencoes (ver estrutura em mata100c)     ³±±
±±³Denis Martins   ³23.12.99³xxxxxx³Acerto Labels de cabe‡alho                ³±±
±±³Jose Lucas      ³06.12.99³23522A³Get da data de registro da Factura, gera- ³±±
±±³                ³        ³      ³‡„o do Lote de Perguntas MTA101.          ³±±
±±³Bruno Sobieski  ³23.03.00³Melhor³Tratamento da digita‡~ao dos valores tota-³±±
±±³                ³        ³      ³ is no Rodape da Nota.                    ³±±
±±³Denis Martins   ³30.06.00³XXXXXX³Inclusao aImpVarSD1[7] para realizacao de ³±±
±±³                ³        ³      ³calculo valores de Terceiros-Colombia     ³±±
±±³Fernando M.     ³17.07.00³oooooo³Filtro para NC/ND.RUT no rodape(Loc.Chile)³±±
±±³Jose Lucas      ³26.08.00³Melhor³Tratamento para Comprar com Multi-moedas  ³±±
±±³                ³        ³      ³Inicializar array aImposEIC para integra- ³±±
±±³                ³        ³      ³com modulo SIGAEIC.					      ³±±
±±³Jose Lucas      ³01.09.00³Melhor³Incializar os array aHeaderNBM, aColsNBM  ³±±
±±³                ³        ³      ³o objeto oGetOld para integracao SIGAEIC  ³±±
±±³                ³        ³      ³x SIGACOM, inclusao do GET para o campo   ³±±
±±³                ³        ³      ³F1_IMPORT na rotinas de inclusao e Class. ³±±
±±³Marcello Gabriel³07.11.00³oooooo³Correcao na funcao A101Classi para que ela³±±
±±³                ³        ³      ³encerre a execucao apos a classificacao.  ³±±
±±³Paulo Augusto   ³05.12.00³oooooo³Correcao na funcao a101Bok para nao deixar³±±
±±³                ³        ³      ³incluir nota fiscal duplicada             ³±±
±±³Percy Horna     ³30/03/01³xxxxxx³Inclusao de Teste de Final de Arquivo na  ³±±
±±³                ³        ³      ³rotina de Integracao c/EIC na classifica- ³±±
±±³                ³        ³      ³cao de notas fiscais de importacao.       ³±±
±±³Rubens Pante    ³30/03/01³oooooo³Iniciada var. lFiltra nas funcoes internas³±±
±±³                ³        ³      ³para nao dar erro quando sao chamadas por ³±±
±±³                ³        ³      ³NF Frete e NF Importacao.                 ³±±
±±³Sergio Fuzinaka ³27.09.01³      ³Retirado a Rotina de Exclusao. (SDA e SDB)³±±
±±³Percy A. Horna  ³23/08/01³009826³Inclusao de funcao para preenchimento de  ³±±
±±³                ³        ³      ³Nro Correlativo de Entrada -Loc.Chile.    ³±±
±±³Paulo Augusto   ³19/09/01³      ³Criacao do ponto de entrada MT101E2 que e ³±±
±±³                ³        ³      ³exec. antes de verif.a mov. do tit no fin.³±±
±±³Jose Aurelio    ³11/10/01³      ³a101Inclui-Inclusao da variavel lConFrete ³±±
±±³                ³        ³      ³na MSGetDaDos para acionar array aCpos2   ³±±
±±³                ³        ³      ³quando for uma Nota Fiscal de Frete.      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MatA101
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo os campos do arquivo que sempre deverao³
//³ aparecer no browse. (funcao mBrouse)                         ³
//³ ----------- Elementos contidos por dimensao ---------------- ³
//³ 1. Titulo do campo (Este nao pode ter mais de 12 caracteres) ³
//³ 2. Nome do campo a ser editado                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aFixe:={}
LOCAL cQuery
LOCAL nIndex
LOCAL cIndSD1

if cPaisLoc $ "MEX|COL|POR|EUA"
   aFixe  := {{OemToAnsi(STR0001),"D1_DOC    " },;       //"Numero da NF"
              {OemToAnsi(STR0003),"D1_FORNECE" }}        //"Fornecedor  "
else
   aFixe  := {{OemToAnsi(STR0001),"D1_DOC    " },;       //"Numero da NF"
              {OemToAnsi(STR0002),"D1_SERIE  " },;       //"Serie da NF "
              {OemToAnsi(STR0003),"D1_FORNECE" }}        //"Fornecedor  "
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se Usuario definiu usar o Controle de Alcadas.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cColICMS := GETMV("mv_colicms")
PRIVATE lDigita, lAglutina,lGeraLanc, lAbandona := .F.
PRIVATE cIdentB6 	:= "",cSB6Ant:=""
Private l100		:=	.T. //Compatibilidade com a Mata103 . Bruno
PRIVATE lSD1100IT:= (ExistTemplate("SD1100I")) 
PRIVATE lSD1100I := (ExistBlock("SD1100I")) 
PRIVATE lSD1100ET:= (ExistTemplate("SD1100E"))
PRIVATE lSD1100E := (ExistBlock("SD1100E"))
PRIVATE lSF1100IT:= (ExistTemplate("SF1100I")) 
PRIVATE lSF1100I := (ExistBlock("SF1100I"))
PRIVATE lSF1100ET:= (ExistTemplate("SF1100E"))
PRIVATE lSF1100E := (ExistBlock("SF1100E"))
PRIVATE lGQ100T  := (ExistTemplate("GQREENTR"))         // Integracao CELERINA
PRIVATE lGQ100   := (ExistBlock("GQREENTR"))         // Integracao CELERINA
PRIVATE lSF3COMPL:= (ExistBlock("SF3COMPL"))
PRIVATE l100BD   := (ExistBlock("A100BD"))                 // Base Desp. Acessorias
PRIVATE lMT100DP := (ExistBlock("MT100DP"))
PRIVATE cCalcImpV:= GETMV("MV_GERIMPV")            // Internacionaliza‡„o
PRIVATE cMarca   := " ", lClikBotom := .F.


PRIVATE cTipoNF:='E' // Flag para AliqIcm() no Mata100x
PRIVATE lIntegracao := IF(GetMV("MV_EASY")=="S",.T.,.F.)

PRIVATE lConfrete2:=.f., lConImp2:=.f.

PRIVATE cBrowse:=" "
PRIVATE lFiltra:=GetNewPar("MV_FLTD1D2",.T.)
PRIVATE aRatAFN    := {}	//Variavel utilizada pela Funcao PMSDLGRQ - Gerenc. Projetos
Private aRatAFZ    := {}	//Variavel utilizada pela Funcao PMSDLGRQ - Gerenc. Projetos

If nModulo == 72
	__cExpF4 := KEXF860()
EndIf

If (ExistBlock("MT100F4"))
   __cExpF4 := ExecBlock("MT100F4",.F.,.F.)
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
PRIVATE aRotina := {{ STR0004,"AxPesqui"  , 0 , 1},;    //"Pesquisar"
                     { STR0005,"a101Visual", 0 , 2},;    //"Visualizar"
                     { STR0006,"a101Inclui", 0 , 3},;    //"Incluir"
                     { STR0007,"a101Classi", 0 , 3},;    //"Classificar"
                     { STR0008,"a101Deleta", 0 , 5} }    //"Excluir"

PRIVATE lRecebto:= .F., lReajuste := .T.,cArquivo:= ""
PRIVATE lLancPad40:=lLancPad50:=lLancPad95:=lLancPad60:=.F.
PRIVATE lLancPad55:=lLancPad65:=lLancPad61:=lLancPad67:=.F.
PRIVATE nHdlPrv:=1,nTotal:=0,cLoteCom,nLinha:=2,nMoedaCor:=1
PRIVATE cCadastro:= OemToAnsi(STR0009)          //"Notas Fiscais de Entrada"
PRIVATE cTit, cNome
if lFiltra
PRIVATE nSaveIndex
EndIf

Set Key VK_F12 To FAtiva()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as perguntas selecionadas                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 - Se mostra e permite alterar lancamentos contabeis ³
//³ mv_par02 - Se deve aglutinar os lancamentos contabeis        ³
//³ mv_par03 - Se deve verificar o arquivo de cotacoes           ³
//³ mv_par04 - Se deve aplicacar o reajuste                      ³
//³ mv_par05 - Incluir na Amarracao ProdxFornecedor              ³
//³ mv_par06 - Lancto Contabil On-Line                           ³
//³ mv_par07 - Considera Loja no PC          Sim Nao             ³
//³ mv_par08 - Utiliza Op. Triangular        Sim Nao             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

pergunte("MTA101",.F.)
lDigita  := (mv_par01==1)
lAglutina:= (mv_par02==1)
lReajuste:= (mv_par04==1)
lAmarra  := (mv_par05==1)
lGeraLanc:= (mv_par06==1)
//lAjustCom:= (mv_par07==1)
lConsLoja:= (mv_par07==1)
IsTriangular((mv_par08==1))

If lIntegracao
	cBrowse:='D1_TES<>"   "'
Else	
	cBrowse:='(D1_TIPO)$"D|C" .or. D1_TES<>"   "'
EndIf

If lFiltra
	cQuery := ""
	cIndSD1 := CriaTrab(,.f.)
	cQuery := "SD1->D1_FILIAL=='"+xFilial("SD1")+"'.And."
	If lIntegracao
		cQuery += "(SD1->D1_TIPO # 'D' .AND. SD1->D1_TIPO #'C') .OR. Empty(SD1->D1_TES)"
	Else
		cQuery += "(SD1->D1_TIPO # 'D' .AND. SD1->D1_TIPO #'C')"
	EndIf		
  IndRegua("SD1",cIndSD1,SD1->(IndexKey()),,cQuery)
  nIndex := RetIndex("SD1")
  dbSelectArea("SD1")
  dbSetOrder(nIndex+1)
  nSaveIndex := nIndex+1
  dbGotop()
endif

mBrowse( 6, 1,22,75,"SD1",aFixe,cBrowse )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera a Integridade dos dados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC7")
dbSetOrder(1)

dbSelectArea("SB8")
dbSetOrder(1)

dbSelectArea("SF3")
dbSetOrder(1)

if lFiltra
	dbSelectArea("SD1")
	DbCloseArea()
Endif


Set Key VK_F12 To

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A101Visual³ Autor ³ Claudinei M. Benzi    ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de visualizacao das notas fiscais de entrada.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A100Visual(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function a101Visual(cAlias,nReg,nOpcx)
Local nX, i
Local cSeek ,cSeek1, cWhile, cAlias1
Local oDlg ,oGet
Local cConhecNBM := If(lintegracao,SD1->D1_CONHEC,"")
Local cCampo:=""
Local oFnt,oFnt1,oFnt2,cNombrePrv,cRodape
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis para tratamento dos impostos (MercoSul).    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄLucasÄÄÄÄÙ
Local oFont, oBrowse, oFolder
Local aTitles     := {}
Local aPages      := {}
Local cD1Esp		:=	""
Local oCbx,aMoeda	:=	{},cMoeda,nTaxa	:=	Criavar("M2_MOEDA1")
Local oCbx2, aSN := { OemToAnsi(STR0091),OemToAnsi(STR0092) }
Local nMoedaNF
Local bPMSDlgNF	:= {||PmsDlgNF(nOpcx,cNFiscal,cSerie,cA100For,cLoja,cTipo)} // Chamada da Dialog de Gerenc. Projetos
Local aButVisual := {}

aRatAFN    := {}
// Quando a chamada for pela rotina MATA118
// Sergio Fuzinaka - 24/08/01
If cAlias == "SF1"	
	cAlias := "SD1"
	dbSelectArea(cAlias)
	dbSeek( xFilial()+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA )
Endif
	
cConhecNBM := If(lintegracao,SD1->D1_CONHEC,"")
PRIVATE lFiltra := If(Type("lFiltra")<>"L", .f., lFiltra)
cBrowse := '(SD1->D1_TIPO)$"D|C|"'
IF &(cBrowse)
	MsgAlert(OemToAnsi(STR0096))
	Return
Endif


Set Key VK_F12 To
dbSelectArea(cAlias)
If SD1->D1_FILIAL != xFilial()
      HELP(" ",1,"A000FI")
      Return (.T.)
Endif

DEFINE FONT oFnt  NAME "Arial" SIZE 09,11 BOLD
DEFINE FONT oFnt1 NAME "Arial" SIZE 12,14 BOLD
DEFINE FONT oFnt2 NAME "MS Sans Serif" SIZE 0, -9 BOLD
PRIVATE dDatCont := dDataBase ,nUsado := 0 ,nOpcA

If IntePms()		// Integracao PMS 
	Aadd(aButVisual	, {'PROJETPMS',{||Eval(bPmsDlgNF)},OemToAnsi(STR0104)})	//'Gerenciamento de Projetos'
	SetKey( VK_F10, { || Eval(bPmsDlgNF)} )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE Continua:=.F.,nOpc:=3,aDUPL[0]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona ponteiro do arquivo cabeca e inicializa variaveis  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSeek := SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA
cD1Esp:=	SD1->D1_ESPECIE
dbSelectArea("SF1")
dbSetOrder(1)
dbSeek( xFilial()+cSeek )
While !EOF() .And. cSeek == F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA .AND. F1_FILIAL==xFilial() // Bruno 04/10/99
	If Alltrim(cD1ESP)==Alltrim(F1_ESPECIE)
		Exit
	Endif
	DbSkip()
Enddo
PRIVATE cTipo  :=F1_TIPO ,cNFiscal :=F1_DOC     ,cSerie   :=F1_SERIE,;
      dDEmissao:=F1_EMISSAO ,nTotNot  :=F1_VALBRUT ,cA100For :=F1_FORNECE,;
      cLoja    :=F1_LOJA    ,nTotMerc :=F1_VALMERC ,nValFrete:=F1_FRETE,;
      nValDesp :=F1_DESPESA ,nTotIcm  :=F1_VALICM  ,nTotIpi  :=F1_VALIPI,;
      nValDesc :=F1_DESCONT ,nBRetIcms:=F1_BRICMS  ,nIcmsRet :=F1_ICMSRET,;
      nBaseFrete :=F1_BASEFD,nTotBase2 :=F1_BASEICM ,nBaseItem:=0.00,;
      nlIcmsRet:=.F.        ,nValFun  :=F1_CONTSOC ,cFormul  :=F1_FORMUL,;
      dDigit      := F1_DTDIGIT ,cEspecie :=F1_ESPECIE,cModalidad := F1_NATUREZ
If cPaisLoc == "CHI"
	Private cSeqOficNFE := F1_SEQCOR
Endif
If cPaisLoc $ "PAR|POR"
	Private cFreteInc := IIF(F1_FRETINC == "S",OemToAnsi(STR0091),OemToAnsi(STR0092))
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a existencia do parametro dos impostos variaveis.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄLucasÄÄÄÄÙ
If cCalcImpV == "S"
      PRIVATE aImpVarSF1 := {}, aImpVarSD1 := {0,0,0,0,0,{},""}
      PRIVATE aImpVarDup := {}, aDescontos := {}
      PRIVATE cNFOri := Space(6), cSerieOri := SerieNfId("SF1",5,"F1_SERIE")
      PRIVATE cCF := Space(3), nAliqImp := 0
      PRIVATE nValNeg := 0.00, nSeguro := 0.00
      PRIVATE aFieldTotais:={}, aHeadTotais:={}, aColsTotais:={}, aColsLbx1:={}
      PRIVATE aFieldImpostos:={}, aHeadImpostos:= {}, aColsImpostos:={}, aColsLbx2:={}
      PRIVATE aFieldLivros:={}, aHeadLivros:= {}, aColsLivros:={}, aColsLbx3:={}
      PRIVATE oLbx1, oLbx2, oLbx3
EndIf
PRIVATE aLivro:={}, lDesc:=.F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do aHeader e aCols                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aHeader	:= {}
PRIVATE aCols 	:= {}
cAlias1		:= "SD1"
cWhile		:= "SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA"
cSeek1		:= xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA
FillGetDados(nOpcx,cAlias1,1,cSeek1,{|| &cWhile },{|| IIf(cD1ESP # SD1->D1_ESPECIE,.F.,.T.) },/*aNoFields*/,/*aYesFields*/,/*lOnlyYes*/,/*cQuery*/,/*bMontCols*/)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso nao ache nenhum item , abandona rotina.         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*
If nCnt == 0
	If IntePms()
		Set Key VK_F10 To
	EndIf
      dbSetOrder(1)
      Return .T.
EndIf
*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega array com as moedas ativs para o Combo.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX   := 1  To MoedFin()
      If(!(Empty(GetMv("MV_MOEDA"+Alltrim(STR(nX))))))
      AAdd(aMoeda,GetMV("MV_MOEDA"+Alltrim(STR(nX))))
   Else
      Exit
   Endif
Next

If SF1->F1_MOEDA <> 0 .And.  SF1->F1_MOEDA <= Len(aMoeda)
   nTaxa    := SF1->F1_TXMOEDA
   cMoeda   := aMoeda[SF1->F1_MOEDA]
ElseIf SF1->F1_MOEDA == 0
   nTaxa    := 1
   cMoeda   := aMoeda[1]
Else
   Help(" ",1,"NoMoeda")
Endif

//trata exibicao dos dados do fornecedor (ou cliente, se for tipo beneficiamento)
If SF1->F1_TIPO <> "B"
	SA2->(DbSetOrder(1))
	SA2->( dbSeek(xFilial("SA2")+SubStr(cA100for,1,Len(SA2->A2_COD))+cLoja) )
	cNombrePrv := SA2->A2_NOME
	SX3->(DbSetOrder(2))
	SX3->(DbSeek("A2_CGC"))
	cRodape	:=	TRIM(SX3->(X3Titulo())) +" : "+  SA2->A2_CGC
	
	If !Empty(Alltrim(SA2->A2_TEL))
		cRodape +=  "  " + STR0075 + Alltrim(SA2->A2_TEL)   //"TEL.:"
	Endif
	
	If !Empty(Alltrim(SA2->A2_FAX))
		cRodape +=  "  " + STR0076 + Alltrim(SA2->A2_TEL)   //"FAX :"
	Endif
	
	If !Empty(Alltrim(SA2->A2_CONTATO))
		cRodape += "  "+ STR0077 + SA2->A2_CONTATO // "Contacto"
	Endif
Else
	SA1->(DbSetOrder(1))
	SA1->( dbSeek(xFilial("SA1")+SubStr(cA100for,1,Len(SA1->A1_COD))+cLoja) )
	cNombrePrv := SA1->A1_NOME
	SX3->(DbSetOrder(2))
	SX3->(DbSeek("A1_CGC"))
	cRodape	:=	TRIM(SX3->(X3Titulo())) +" : "+  SA1->A1_CGC
	
	If !Empty(Alltrim(SA1->A1_TEL))
		cRodape +=  "  " + STR0075 + Alltrim(SA1->A1_TEL)   //"TEL.:"
	Endif
	
	If !Empty(Alltrim(SA1->A1_FAX))
		cRodape +=  "  " + STR0076 + Alltrim(SA1->A1_TEL)   //"FAX :"
	Endif
	
	If !Empty(Alltrim(SA1->A1_CONTATO))
		cRodape += "  "+ STR0077 + SA1->A1_CONTATO // "Contacto"
	Endif
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a Empresa utiliza  C lculo do Impostos Variaveis ³
//³ (MercoSul)                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄLucasÄÄÄÄÙ
A100GetIpXTes(@aLivro,cD1Esp)

AADD(aPages,"HEADER")
AADD(aPages,"DETAIL")
AADD(aPages,"TRAIL")

AADD(aTitles,OemToAnsi(STR0040))
AADD(aTitles,OemToAnsi(STR0041))
AADD(aTitles,OemToAnsi(STR0042))

a100WHeader(nOpc,.T.,.F.,.F.)
a100WHeader(nOpc,.F.,.T.,.F.)
a100WHeader(nOpc,.F.,.F.,.T.,@aLivro)

oBrowse	:=	GetMBrowse()
Setapilha()
DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0010) From 9,0 To 37.7,80 OF oBrowse //oMainWnd       //"Nota de Entrada de Mercadorias"

@ 11, 005 TO 60, 309 LABEL "" OF oDlg  PIXEL

@ 16, 010 SAY OemtoAnsi(STR0017) SIZE 40, 7 OF oDlg PIXEL         //"Fornecedor"

@ 16, 036 MSGET cA100For          SIZE 25, 10 OF oDlg PIXEL WHEN (.F.)
@ 16, 066 MSGET cLoja             SIZE 14, 10 OF oDlg PIXEL WHEN (.F.)

@ 16, 085 SAY cNombrePrv         SIZE 145,14 OF oDlg PIXEL;
                                    FONT oFnt COLOR CLR_HBLUE

@ 16, 250 SAY OemtoAnsi(STR0015) SIZE 16,7 OF oDlg PIXEL          //"Data"
@ 16, 270 MSGET dDEmissao       SIZE 32,10 OF oDlg PIXEL WHEN (.F.)

@ 31, 010 SAY OemtoAnsi(STR0013) SIZE 40, 7 OF oDlg PIXEL         //"Nota Fiscal"

If cPaisLoc == "ARG"
	@ 31, 036 MSGET cNFiscal        SIZE 45,10 OF oDlg PIXEL PICTURE "@R 9999-99999999";
	WHEN (.F.)
ElseIf cPaisLoc $ "COL|POR|EUA"  // Localizacao Colombia
	@ 31, 036 MSGET cNFiscal        SIZE 45,10 OF oDlg PIXEL WHEN (.F.)
Else
	@ 31, 036 MSGET cNFiscal        SIZE 45,10 OF oDlg PIXEL WHEN (.F.)
Endif

If !(cPaisLoc $ "COL|MEX")
	@ 31, 089 SAY OemtoAnsi(STR0014)SIZE 15,7 OF oDlg PIXEL           //"S‚rie"
	@ 31, 102 MSGET cSerie          SIZE 6,10 OF oDlg PIXEL WHEN (.F.)
Endif

If lIntegracao
   If SF1->F1_IMPORT == "S"
		@ 31,125 SAY OemtoAnsi(STR0018) SIZE 40, 7 OF oDlg PIXEL          //"Conhecimento :"
		@ 31,170 MSGET cConhecNBM     SIZE 40, 10 OF oDlg PIXEL WHEN (.F.)
   Endif
Endif

@ 31, 127 SAY OemtoAnsi(STR0049) SIZE 50,7 OF oDlg PIXEL
@ 31, 151 MSGET cModalidad SIZE 30,10 OF oDlg PIXEL WHEN (.F.)

@ 31, 200 SAY OemtoAnsi(STR0011) SIZE 50,7 OF oDlg PIXEL          //"Tipo"
@ 31, 214 MSGET cEspecie         SIZE 10,10 OF oDlg PIXEL   WHEN (.F.)

@ 31, 250 SAY OemtoAnsi(STR0053) SIZE 25, 07 OF oDlg PIXEL         //"Data"
@ 31, 270 MSGET dDigit           SIZE 32, 10 OF oDlg PIXEL	WHEN (.F.)
@ 46,	010 SAY OemtoAnsi(STR0052) SIZE 22, 07 OF oDlg PIXEL         //"Moeda"
@ 46,	036 COMBOBOX oCBX VAR cMoeda ITEMS aMoeda  SIZE 50,50 OF oDlg PIXEL When .F.

@ 46,	089 SAY OemtoAnsi(STR0087) SIZE 18, 07 OF oDlg PIXEL         //"Tasa"
@ 46,	102 MSGET nTaxa   OF oDlg Picture PesqPict("SF1","F1_TXMOEDA") PIXEL	When .F. //SIZE 32, 10

If cPaisLoc $ "PAR|POR"
	@ 46,	170 SAY OemtoAnsi(STR0089) SIZE 50, 07 OF oDlg PIXEL         //"Frete Incluso"
	@ 46,	214 COMBOBOX oCBX2 VAR cFreteInc ITEMS aSN SIZE 25,10 OF oDlg PIXEL When .F.
EndIf

If cPaisLoc == "CHI"
	@ 46, 215 SAY OemtoAnsi(STR0097) SIZE 50,7 OF oDlg PIXEL          //"Nro Correlativo"
	@ 46, 258 MSGET cSeqOficNFE         SIZE 32,10 OF oDlg PIXEL WHEN (.F.)
EndIf

@ 137, 005 TO 159, 215 LABEL "" OF oDlg  PIXEL
@ 137, 218 TO 159, 309 LABEL "" OF oDlg  PIXEL

@ 141,010 SAY cRodape SIZE 200,14 OF oDlg PIXEL FONT oFnt2

@ 141,221 SAY OemtoAnsi(STR0023) SIZE 45,7 OF oDlg PIXEL  FONT oFnt2              //'Total da Nota'

@ 147,219 SAY nTotNot PICTURE PesqPict("SF1","F1_VALBRUT",18,(oCbx:nAt)) SIZE 88,08 OF oDlg RIGHT PIXEL FONT oFnt1 COLOR CLR_RED

oGet := MSGetDados():New(62,5,135,310,nOpcx,"A100LinOk","A100TudOk","",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder para o rodape ( Totais, Impostos e Livro).             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFolder := TFolder():New(12.5,.7,aTitles, aPages,oDlg,,,, .F., .F.,305,52,)
For i:= 1 to Len(oFolder:aDialogs)
	 oFolder:aDialogs[i]:oFont := oDlg:oFont
Next
oFolder:aPrompts[1] := OemToAnsi(STR0040)
oFolder:aPrompts[2] := OemToAnsi(STR0041)
oFolder:aPrompts[3] := OemToAnsi(STR0042)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ListBox para exibicao e alteracao dos valores de Totais.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oLbx1 := TWBrowse():New( .2, .4, 300, 36,,aFieldTotais,{57,57,57,57,57}, oFolder:aDialogs[1],,,,,,,,,,,, .F.,, .T.,, .F.,,, )
oLbx1:SetArray(aColsTotais)
oLbx1:bLine:={ || A100bLine(1,oLbx1,oLbx2,oLbx3) }
oLbx1:lAutoEdit:=.F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ListBox para exibicao e alteracao dos valores dos Impostos.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oLbx2 := TWBrowse():New( .2, .4, 300, 36,,aFieldImpostos,{33,120,57,57,57}, oFolder:aDialogs[2],,,,,,,,,,,, .F.,, .T.,, .F.,,, )
oLbx2:SetArray(aColsImpostos)
oLbx2:bLine:={ || A100bLine(2,oLbx1,oLbx2,oLbx3) }
oLbx2:lAutoEdit:=.F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ListBox para exibicao do Livro Fiscal.                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oLbx3 := TWBrowse():New( .2, .4, 300, 36,,aFieldLivros,aColsLbx3, oFolder:aDialogs[3],,,,,,,,,,,, .F.,, .T.,, .F.,,, )
oLbx3:SetArray(aColsLivros)
oLbx3:bLine:={ || A100bLine(3,oLbx1,oLbx2,oLbx3) }
oLbx3:lAutoEdit:=.F.

/*
Bruno : Padroniza‡a~o da informacao do Rodape
If ( cPaisLoc=="CHI" )
	@ 129,010 SAY OemToAnsi(STR0055)+IIF(cTipo$'DB',SUBS(SA1->A1_CGC,1,8)+'-'+SUBS(SA1->A1_CGC,9,1),SUBS(SA2->A2_CGC,1,8)+'-'+SUBS(SA2->A2_CGC,9,1))+'  '+OemtoAnsi(cTit)+IIf(cTipo$'DB',SA1->A1_NOME,SA2->A2_NOME) SIZE 150,7 OF oDlg PIXEL            //"Rut: ","Dt Entr:"
Else
   @ 129,010 SAY OemToAnsi(STR0022)+DtoC(dDigit)+" "+OemtoAnsi(cTit)+IIf(cTipo$'DB',SA1->A1_NOME,SA2->A2_NOME) SIZE 150,7 OF oDlg PIXEL            //"Dt Entr:"
EndIf
*/
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpca:=1,oDlg:End()},{||oDlg:End()},,aButVisual) CENTERED
SetaPilha()
RELEASE OBJECTS oFolder
dbSelectArea(cAlias)
dbSeek(xFilial()+cSeek)
if lFiltra
  dbSetOrder(nSaveIndex)
EndIf
Set Key VK_F12 To FAtiva()
If IntePms()
	Set Key VK_F10 To
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³a101Inclui³ Autor ³ Claudinei M. Benzi    ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de inclusao de notas fiscai de entrada.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ a101Inclui(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function a101Inclui(cAlias,nReg,nOpcx,aCposx,lConFrete,lConImp)
Local i, nX
Local nCnt:=0,oDlg,nOpca, oGet  //,aCusto[0]  Bruno
Local nTotNot2,nDifIPI := 0,nDifIcm:=0
Local aCpos[0]
Local nTotMercTp:=0
Local bCHAVE:={ || x:=xFILIAL()+dtos(dDataBase)+cDipi+cCFOP+cPOSFIS+cUM }
Local dDataFec := MVUlmes(),lLanctOk:=.F.
Local dDataSav := dDataBase, aSema := {}, bOK, bVoltaIcm
Local oA100For, oLoja,  bGotAnt, cTipAnt, lRet
Local cCampo:=""
LOCAL l100Itens:= (ExistBlock("A100ITNF"))     // Pto de entrada - retorna nro itens da NF
LOCAL nItens:=200,nAuxItens:=0
LOCAL cSucProv:=Space(4)
LOCAL cNFProv :=Space(8) , oNfProv, oSucProv
Local oCbx,oCbx2,aMoeda	:=	{},cMoeda:=""
Local aSN:={}, aSNImport:={}
Local cSeekF3
Local cAreaAnt
Local cSeek1, cWhile, cAlias1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis para tratamento dos impostos (MercoSul).    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄLucasÄÄÄÄÙ
Local oFont,oFolder, oBrowse
Local aTitles     := {}
Local aPages      := {}
Local oRodape, cRodape	:=	""

Local oFnt,oFnt1,oNombrePrv,  cNombrePrv  := ""
Local cFreteInc := STR0092
Local cFacImport:= STR0092
Local bPMSDlgNF	:= {||PmsDlgNF(nOpcx,cNFiscal,cSerie,cA100For,cLoja,cTipo)} // Chamada da Dialog de Gerenc. Projetos
Local aButtons	:= {}
Local aCtbDia	:= {}

Private cSeqOficNFE := Space(10)
PRIVATE lFiltra := If(Type("lFiltra")<>"L", .f., lFiltra)

aRatAFN    := {}
If cPaisLoc = "ARG"
	IF ALLTRIM(FunName()) == "MATA115" 
		cSucProv := Left(mv_par03,4)
		cNFProv  := Right(mv_par03,8)  
	ElseIf ALLTRIM(FunName()) == "MATA118"
		cSucProv := Left(mv_par05,4)
		cNFProv  := Right(mv_par05,8)  
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se data digitada esta entre as datas validas        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "CHI"
	cSeqOficNFE := GetSX8Num("SF1","F1_SEQCOR")
EndIf

DEFINE FONT oFnt  NAME "Arial" SIZE 09,11 BOLD
DEFINE FONT oFnt1 NAME "MS Sans Serif" SIZE 0, -9 BOLD
if cPaisLoc=="MEX"
   aRetenc:={}
endif

Set Key VK_F12 To
//Control de compras em mais de uma moeda.

PRIVATE nTaxa		:=	Criavar("M2_MOEDA1")
PRIVATE nMoedaNF  :=	1
PRIVATE lGetFrete	:=	.F.
PRIVATE lFaCImport := .F.
Private lDetaClick := .F.
Private aImpCalcAnt := {}
PRIVATE nDetCols := 0
Private aCusto[0] //Bruno

If lAbandona
      lAbandona:=.F.
      Return
EndIf

lConFrete:=IIF(lConFrete==NIL,.F.,lConFrete)
lConImp     :=IIF(lConImp==NIL,.F.,lConImp)
lConfrete2:=lConfrete
lConImp2:=lConImp
lMat115:=.F.
lMat118:=.F.

//ARRAYs Para grabar os valores dos impostos.
PRIVATE aImposEIC := {}
Private aImps     := {}
Private aFaturas  := {}
Private lDetalhe  := .F.

PRIVATE nBaseISS:=0.00,nValISS := 0, lBaseISS  := .T.,nValFun:=0
PRIVATE cDipi:="", cPosFis:="", cUM:="",nDQuant:=0, cCFOP:="", nPorBase:=1
PRIVATE dDEmissao:=dDataBase  ,  nTotNot:= 0    ,;
      dDatCont :=dDataBase  , nFatConv:=0       , lDupl:=.F.     ,;
      nTotPeso :=0          , lRatValor:=.F.    , aFixos:=MatxAfixos() ,;
      cCondicao:="   "      , nValIcmAnt:=0     , nTotBase:=0.00 ,;
      nBaseItem:=0.00       , nBaseAnt:=0       , nBaseFrete:=0.00,;
      nBsFrete1:=0.00       , nTotbase1:=0      ,;
      nTotBase2:=0.00       , nBsFretG:=0       , nBaseIRRF := 0,;
		dDigit   := dDataBase , cEspecie:=CriaVar("F1_ESPECIE"),;
		cModalidad := Criavar("F1_NATUREZ")

PRIVATE aSalvaBase[200], aSalvaIpi[200], cNaturez := ""
PRIVATE aSavaCols

lRecebto:=.F.

nTotBaseISS:=0
nTotValISS:=0

Afill(aSalvaBase,0)
Afill(aSalvaIpi,0)

PRIVATE aRegLock := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lConFrete .and. !lConImp
      PRIVATE Continua,nOpc:=3,aDUPL[0],nUsado:=0
      PRIVATE cA100For:= Space(TAMSX3("A2_COD")[1]), cLoja:=Space(2)
Else
	SA2->(DbSetOrder(1))
	SA2->( dbSeek(xFilial("SA2")+SubStr(cA100for,1,Len(SA2->A2_COD))+cLoja) )
	cNombrePrv := SA2->A2_NOME
Endif

PRIVATE CurLen,nPosAtu:=0,nPosAnt:=9999,nColAnt:=9999,;
      nTotMerc:=0,nValFrete:=0,nValDesp:=0,nValDesc:=0,;
      nBaseDup:=0,nBaseIpi :=0,nBaseIcm:=0,nTotIcm:=0,nTotIpi:=0,;
      nAdiantamento:=0,cSeekAdto, nBRetIcms:=0, nIcmsRet:=0,;
      lIcmsRet:=.F.,nValTotItem:=0,nBIcmsRet:=0,nVlrIcmRet:=0,;
      nBaseIcmRet:=0,nBTotIcmRet:=0, aIcmsSolid:={},nElemLivro:=0 ,;
      nRatIpiFre:=0,nRatIpiDes:=0,nRatIpiCon:=0,nBaseDup2:=0,nTotServ:=0

PRIVATE nPosCod,nPosLocal,nPosTes,nPosLote,nPosLotCTL,nPosDValid

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa array para Header da GetDados dos Itens NBM       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lIntegracao
      PRIVATE aHeadNBM[0],lLancPad95:=.F.,nUsadoNBM:=0,lLancPad96:=.F.
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Abre arquivo SWN apenas nesta rotina                         ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      IF !ChkFile("SWN",.F.)
            HELP(" ",1,"SWNEmUso")
            Return .t.
      Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verificar data do ultimo fechamento em SX6.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If dDataFec >= dDataBase
      Help( " ", 1, "FECHTO" )
      Return
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica parametro MV_DATAFIS pela data de digitacao.        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !FisChkDt(dDatabase)
	Return
Endif

If !lConFrete .and. !lConImp
	PRIVATE cTipo:=Criavar("F1_TIPO",.T.)
	ca100For:=Space(TAMSX3("A2_COD")[1])
	cLoja   := "  "
	cFormul := " "
	PRIVATE cSerie := SerieNfId("SF1",5,"F1_SERIE")
	PRIVATE cNFiscal:=CriaVar("F1_DOC")       // Alteracao Argentina
Else
   SA2->(DbSetOrder(1))
	SA2->( dbSeek(xFilial("SA2")+SubStr(cA100for,1,Len(SA2->A2_COD))+cLoja) )
   cNombrePrv := SA2->A2_NOME
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a existencia do parametro dos impostos variaveis.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄLucasÄÄÄÄÙ
PRIVATE aImpVarSF1 := {}, aImpVarSD1 := {0,0,0,0,0,{},""}
PRIVATE aImpVarDup := {}, aDescontos := {}
PRIVATE cNFOri := Space(6), cSerieOri := SerieNfId("SF1",5,"F1_SERIE")
PRIVATE cCF := Space(3), nAliqImp := 0
PRIVATE nValNeg := 0.00, nSeguro := 0.00
PRIVATE aFieldTotais:={}, aHeadTotais:={}, aColsTotais:={}, aColsLbx1:={}
PRIVATE aFieldImpostos:={}, aHeadImpostos:= {}, aColsImpostos:={}, aColsLbx2:={}
PRIVATE aFieldLivros:={}, aHeadLivros:= {}, aColsLivros:={}, aColsLbx3:={}
PRIVATE oLbx1, oLbx2, oLbx3, nDescTotal:=0.00, aRecnoSCM:={}
PRIVATE aLivro:={}, lDesc:=.F.
PRIVATE nPercFrete := 0.00

If lConFrete
      If lForm115                   // Variavel usada pelo MATA115 p/definir
            cFormul := "S"          // se utiliza Formulario proprio
      Else
            cFormul := "N"
      Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as perguntas selecionadas para saber se deve verificar cotacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 - Se mostra e permite alterar lancamentos contabeis ³
//³ mv_par02 - Se deve aglutinar os lancamentos contabeis        ³
//³ mv_par03 - Se deve verificar o arquivo de cotacoes           ³
//³ mv_par04 - Se deve aplicacar o reajuste                      ³
//³ mv_par05 - Incluir na Amarracao ProdxFornecedor              ³
//³ mv_par06 - Lancto Contabil On-Line                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte("MTA101",.F.)

If __TTSInUse .And. mv_par06 == 1 .And. cPaisLoc <> "PTG"
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Nao e' permitido utilizar Lancamento On-Line com TTS ativado ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      Help(" ",1,"460TTSLANC")
      Return(.T.)
EndIf

lDigita  := IIF(mv_par01==1,.T.,.F.)
lAglutina:= IIF(mv_par02==1,.T.,.F.)
lReajuste:= IIF(mv_par04==1,.T.,.F.)
lAmarra  := IIF(mv_par05==1,.T.,.F.)
lGeraLanc:= IIF(mv_par06==1,.T.,.F.)
//lAjustCom:= IIF(mv_par07==1,.T.,.F.)
lConsLoja:= IIF(mv_par07==1,.T.,.F.)
IsTriangular((mv_par08==1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pto. de entrada que retorna o nro de itens da NF.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If l100Itens
      nAuxItens:= ExecBlock("A100ITNF",.F.,.F.)
      If Valtype(nAuxItens)=="N".And.nAuxItens>0
            nItens:=nAuxItens
		aSize(aSalvaBase,nItens)
		aSize(aSalvaIpi,nItens)
      Endif
Endif

If IntePms()		// Integracao PMS 
	Aadd(aButtons	, {'PROJETPMS',{||Eval(bPmsDlgNF)},OemToAnsi(STR0104)})	//'Gerenciamento de Projetos'
	SetKey( VK_F10, { || Eval(bPmsDlgNF)} )
EndIf


If !lConFrete .and. !lConImp
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do aHeader e aCols                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PRIVATE aHeader	:= {}
	PRIVATE aCols 	:= {}
	cAlias1		:= "SD1"
	cWhile		:= "SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA"
	cSeek1		:= xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA
	FillGetDados(nOpcx,cAlias1,1,cSeek1,{|| &cWhile },{|| .T. },/*aNoFields*/,/*aYesFields*/,/*lOnlyYes*/,/*cQuery*/,/*bMontCols*/,.T.)

	//Inicializando o primeiro o item do aCols
	aCols[1][Ascan(aHeader,{|x| AllTrim(x[2]) == "D1_ITEM"})] := StrZero(1,Len(SD1->D1_ITEM))
EndIf

Set Key VK_F12 To

aLivro:={}  // inicializa array do livro fiscal
aIcm  :={}
nTotIpi := 0
nTotIcm := 0
nValIcm := 0
nRatIpiFre:= 0
nRatIpiDes:= 0
nRatIpiCon:= 0
nValTotItem:= 0
nValFun := 0
Continua := .F.

dDataSav := dDataBase
aSema := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega array com as moedas ativs para o Combo.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nMoedaCor	:=	1
For nX	:=	1	To MoedFin()
	If(!(Empty(GetMV("MV_MOEDA"+Alltrim(STR(nX))))))
		AAdd(aMoeda,GetMV("MV_MOEDA"+Alltrim(STR(nX))))
	Else
		Exit
	Endif
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa tecla F4 para comunicacao com pedidos de compra em aberto³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nModulo == 2 .or. nModulo == 4 .or. nModulo == 12 .OR. nModulo == 72 // SIGALOJA //SIGAPHOTO
   If (ExistBlock("A100F4CP"))
      SetKey( VK_F4, { || ExecBlock("A100F4CP",.F.,.F.) } )
	Else
		SetKey( VK_F4, { || a101f4(,,,,,oGet),oGet:Refresh() } )
	EndIf
Else
	SetKey( VK_F4, { || a101f4() } )
EndIf

cF3     := "SA2"

nOpca   := 0
cTipAnt := cTipo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a Empresa utilizar C lculo do Impostos Variaveis ³
//³ (MercoSul)                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄLucasÄÄÄÄÙ
// Fernando 06/10/99,pois quando gera despesa de importacao o tipo = "C", ja
// esta definida no programa MATA118.PRW

If empty(cTipo)
   cTipo    := "N"
Endif
cFormul  := "N"

If Empty( cSerie )
	If ( cPaisLoc $ "CHI|VEN" )
		cSerie   := PADR(" " ,Len(SerieNfId("SF1",5,"F1_SERIE")))
	ElseIf !(cPaisLoc $ "COL|POR|EUA")  // Localizacoes Colombia, Porto Rico e EUA
		cSerie   := PADR("A" ,Len(SerieNfId("SF1",5,"F1_SERIE")))
	Endif
EndIf

If cPaisLoc $ "PAR|POR"
	aSN := { OemToAnsi(STR0091),OemToAnsi(STR0092) }
EndIf

cEspecie := PADR( MVNOTAFIS ,Len(CRIAVAR("F1_ESPECIE",.F.)))
AADD(aPages,"HEADER")
AADD(aPages,"DETAIL")
AADD(aPages,"TRAIL")

AADD(aTitles,OemToAnsi(STR0040))
AADD(aTitles,OemToAnsi(STR0041))
AADD(aTitles,OemToAnsi(STR0042))

A100WHeader(nOpc,.T.,.F.,.F.)
A100WHeader(nOpc,.F.,.T.,.F.)
A100WHeader(nOpc,.F.,.F.,.T.,@aLivro)
oBrowse	:=	GetMBrowse()
Setapilha()
DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0010) From 9,0 To 37.7,80 OF oBrowse //oMainWnd       //"Nota de Entrada de Mercadorias"

@ 11, 005 TO 60, 309 LABEL "" OF oDlg  PIXEL

@ 16, 010 SAY OemtoAnsi(STR0019) SIZE 15, 7 OF oDlg PIXEL         //"Tipo"
@ 16, 030 MSGET cTipo   PICTURE '!' ;
						WHEN (!lConFrete .And. !lConImp);
						VALID (a101SetaF3(oA100For));
						SIZE 9, 10 OF oDlg PIXEL

@ 16, 050 SAY OemtoAnsi(STR0024) SIZE 40, 7 OF oDlg PIXEL   //'Fornecedor'

@ 16, 076 MSGET oA100For VAR cA100For      PICTURE "@K!";
ON CHANGE ( ldetalhe:= .F.);
VALID A100Fornec(oLoja,@cLoja);
WHEN (!lConFrete .And. !lConImp);
F3 cF3 ;
SIZE 28, 10 OF oDlg PIXEL

@ 16, 106 MSGET oLoja   VAR cLoja PICTURE "@!";
VALID a101PosicFor(@cRodape,@oRodape,@cNombrePrv,@oNombrePrv);
WHEN (!lConFrete .And. !lConImp);
SIZE 10, 10 OF oDlg PIXEL

@ 16, 125 SAY oNombrePrv Var cNombrePrv         SIZE 145,14 OF oDlg PIXEL;
FONT oFnt COLOR CLR_HBLUE

@ 31, 010 SAY OemtoAnsi(STR0013) SIZE 40, 7 OF oDlg PIXEL         //"Nota Fiscal"


If cPaisLoc=="ARG"

	@ 31, 036 MSGET oSucProv VAR cSucProv      PICTURE "9999"; //PesqPict("SF1","F1_DOC");
	VALID (A100ZERTELA(@cSucProv).and.A100cNFis(cSucProv));
	WHEN (!lConFrete .And. !lConImp .And. !(cFormul=='S'));
	SIZE 15, 10 OF oDlg PIXEL
	@ 31, 051 SAY OemtoAnsi("-") SIZE 20, 7 OF oDlg PIXEL         //"Nota Fiscal"
	@ 31, 053 MSGET oNFProv VAR cNFProv      PICTURE "99999999";
	VALID (A100ZERTELA(@cNFProv).and.A100ActVar(@cNFiscal,cSucProv,cNFProv).and.A100cNFis(cNFProv));
	WHEN (!lConFrete .And. !lConImp .And. !(cFormul=='S'));
	SIZE 24, 10 OF oDlg PIXEL
ElseIf cPaisLoc == "COL"
	@ 31, 036 MSGET cNFiscal      PICTURE PesqPict("SF1","F1_DOC");
	VALID A100ZERTELA(@cNFiscal);
	SIZE 45, 10 OF oDlg PIXEL
ElseIf cPaisLoc $ "EUA|POR"
	@ 31, 036 MSGET cNFiscal      PICTURE PesqPict("SF1","F1_DOC");
	WHEN (!lConFrete .And. !lConImp);
	SIZE 45, 10 OF oDlg PIXEL
Else
	@ 31, 036 MSGET cNFiscal      PICTURE PesqPict("SF1","F1_DOC");
	VALID A100ZERTELA(@cNFiscal) .And. Iif(cPaisLoc=="CHI",a101GCorr(@cSeqOficNFE),.T.) ;
	WHEN (!lConFrete .And. !lConImp);
	SIZE 45, 10 OF oDlg PIXEL
Endif

If cPaisLoc<>"COL"
	@ 31, 089 SAY OemtoAnsi(STR0014) SIZE 12, 7 OF oDlg PIXEL         //"S‚rie"
	@ 31, 102 MSGET oSerie VAR cSerie   PICTURE "!!!";
	ON CHANGE ( ldetalhe:= .F.);
	WHEN (!lConFrete .And. !lConImp) .And.;
	cFormul $ " N" .And. cTipo $ "NCPIDB";
	SIZE 3, 10 OF oDlg PIXEL //bruno
EndIf

@ 31, 127 SAY OemtoAnsi(STR0049) SIZE 50,7 OF oDlg PIXEL
@ 31, 151 MSGET cModalidad PICTURE "@!" F3 "SED" VALID (Empty(cModalidad).Or.ExistCpo("SED",cModalidad));
SIZE 12,10 OF oDlg PIXEL

@ 31, 200 SAY OemtoAnsi(STR0011) SIZE 50,7 OF oDlg PIXEL          //"Tipo de Documento"
@ 31, 214 MSGET cEspecie      PICTURE "@!" VALID CheckSx3("F1_ESPECIE");
F3 "42";
SIZE 05,10 OF oDlg PIXEL WHEN .F.

@ 31, 250 SAY OemtoAnsi(STR0053) SIZE 25, 07 OF oDlg PIXEL         //"Data"
@ 31, 270 MSGET dDigit           SIZE 38, 10 OF oDlg PIXEL;
Valid (!Empty(dDigit).And.dDigit >= dDEmissao .And. dDigit <= dDatabase) 	WHEN (.F.)

@ 46,	010 SAY OemtoAnsi(STR0052) SIZE 22, 07 OF oDlg PIXEL         //"Moeda"
@ 46,	036 COMBOBOX oCBX VAR cMoeda ITEMS aMoeda   ON CHANGE (nTaxa:=RecMoeda(dDataBase,oCBX:nAt),nMoedaCor:=oCBX:nAt,nMoedaNF:=oCBX:nAt) SIZE 50,50 OF oDlg PIXEL

@ 46,	089 SAY OemtoAnsi(STR0087) SIZE 18, 07 OF oDlg PIXEL         //"Tasa"
@ 46, 102 MSGET nTaxa   OF oDlg Picture PesqPict("SM2","M2_MOEDA1") PIXEL  //SIZE 32, 10

If cPaisLoc $ "PAR|POR"
	@ 46,	170 SAY OemtoAnsi(STR0089) SIZE 50, 07 OF oDlg PIXEL         //"Frete Incluso"
	@ 46,	214 COMBOBOX oCBX2 VAR cFreteInc ITEMS aSN  ON CHANGE (lGetFrete := If(oCBX2:nAt==1,.T.,.F.)) SIZE 25,10 OF oDlg PIXEL
EndIf

@ 46, 250 SAY OemtoAnsi(STR0015) SIZE 16, 7 OF oDlg PIXEL         //"Data"
@ 46, 270 MSGET dDEmissao     VALID (!Empty(dDEmissao).And.A100dDEmissao());
SIZE 38, 10 OF oDlg PIXEL

@ 137,005 TO 159,271 LABEL "" OF oDlg  PIXEL

@ 141,010 SAY oRodape VAR cRodape SIZE 260,14 OF oDlg PIXEL  FONT oFnt1          //"Dt Entr:"

oGet := MSGetDados():New(62,5,135,310,nOpcx,"A100LinOk","A100TudOk","+D1_ITEM",.T.,IIF(lConImp.Or.lConFrete,aCPOS2,),,,nItens,'AFieldEtOk("E")')
Private oGetOld := oGet

@ 142,273 BUTTON OemToAnsi(STR0043)  SIZE 34,11 FONT oDlg:oFont ACTION (MsAguarde({|| A100Detalhe()},OemToAnsi(STR0073),OemToAnsi(STR0074)),oFolder:SetFocus(),oFolder:Refresh(),oGet:oBrowse:Refresh()) OF oDlg PIXEL  // "Por favor aguarde..."##"Prorrateando costos " +CHR(10)+CHR(13)+"Recalculando impuestos y totales..."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder para o rodape ( Totais, Impostos e Livro).             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFolder := TFolder():New(12.5,.7,aTitles, aPages,oDlg,,,, .F., .F.,305,52,)
For i:= 1 to Len(oFolder:aDialogs)
	 oFolder:aDialogs[i]:oFont := oDlg:oFont
Next
oFolder:aPrompts[1] := OemToAnsi(STR0040)
oFolder:aPrompts[2] := OemToAnsi(STR0041)
oFolder:aPrompts[3] := OemToAnsi(STR0042)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ListBox para exibicao e alteracao dos valores de Totais.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oLbx1 := TWBrowse():New( .2, .4, 300, 36,,aFieldTotais,{57,57,57,57,57}, oFolder:aDialogs[1],,,,,,,,,,,, .F.,, .T.,, .F.,,, )
oLbx1:SetArray(aColsTotais)
oLbx1:bLine:={ || A100bLine(1,oLbx1,oLbx2,oLbx3) }

oLbx1:bLDblClick  := {|| EditTots(oLbx1:nColPos,@oLbx1,@aColsTotais,@oGet)}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ListBox para exibicao e alteracao dos valores dos Impostos.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oLbx2 := TWBrowse():New( .2, .4, 300, 36,,aFieldImpostos,{33,120,57,57,57}, oFolder:aDialogs[2],,,,,,,,,,,, .F.,, .T.,, .F.,,, )
oLbx2:SetArray(aColsImpostos)
oLbx2:bLine:={ || A100bLine(2,oLbx1,oLbx2,oLbx3) }

oLbx2:bLDblClick  := {|| EditImp(oLbx2:nColPos,@oLbx2,@aColsImpostos,@oGet)}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ListBox para exibicao do Livro Fiscal.                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oLbx3 := TWBrowse():New( .2, .4, 300, 36,,aFieldLivros,aColsLbx3, oFolder:aDialogs[3],,,,,,,,,,,, .F.,, .T.,, .F.,,, )
oLbx3:SetArray(aColsLivros)
oLbx3:bLine:={ || A100bLine(3,oLbx1,oLbx2,oLbx3) }

bOK   := {||a101Bok(@nOpca,@oGet,lConFrete,lConImp,@lDesc,@aLivro,aCusto,@cCondicao,@lDupl,@bVoltaIcm,@oDlg,cModalidad)}   // Bruno tirei @aCusto

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,bOk,{||nOpca:=	0,oDlg:End()},,aButtons) CENTERED
SetaPilha()
RELEASE OBJECTS oFolder

/*
Bruno 10/02/00 08:43
O aCusto ja ‚ preenchido na ultima vez que executo A100Detalhe() dentro
da fun‡ao A100Bok(). Depois da a100Bok , nao muda mais o custo !.

If nOpca == 1
		aCusto:= A100Calc(@aLivro,lDesc,.T.,0.00,0.00)
EndIf
*/

If dDataSav != dDataBase
      Help( " ", 1, "ALTDATA" )
EndIf

Set Key VK_F4 To

If nOpca==0
	Set Key VK_F12 To FAtiva()
	If IntePms()
		Set Key VK_F10 To
	EndIf
	If __lSX8
		RollBackSX8()
	EndIf	
	Return
EndIf

If lAbandona
      lAbandona := .F.
EndIf

lGerou115 := .T.                            // Conhecimento de Frete
lMat115:=.T.
lMat118:=.T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a existencia de lanc. Padronizados p/ Compras       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lLancPad40:=VerPadrao("640")    // Devolucao de Vendas
lLancPad50:=VerPadrao("650")    // Debito de Estoque ou Debito de Despesas
lLancPad60:=VerPadrao("660")    // Credito de Forn. / Debito de IPI / Debito de ICMS
lLancPad61:=VerPadrao("661")    // Credito de DGI / Debito de Retencao de Frete
lLancPad67:=VerPadrao("667")    // Debito de Retencao de Frete / Credito de DGI

If cTipo $ "DB" .and. lLancPad40
      lLancPad50:=.F.
      lLancPad60:=.F.
Endif

If !lGeraLanc
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nao Gerar os lancamento Contabeis On-Line           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lLancPad40:=.F.
	lLancPad50:=.F.
	lLancPad60:=.F.
	lLancPad61:=.F.
	lLancPad67:=.F.
Endif

If (lLancPad40.Or.lLancPad50.Or.lLancPad60) .And. (!__TTSInUse .OR. cPaisLoc == "PTG")
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Posiciona numero do Lote para Lancamentos do Compras         ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      dbSelectArea("SX5")
      dbSeek(xFilial()+"09COM")
      cLoteCom:=IIF(Found(),Trim(X5_DESCRI),"COM ")
      nHdlPrv:=HeadProva(cLoteCom,"MATA100",Subs(cUsuario,7,6),@cArquivo)
      If nHdlPrv <= 0
            // Nao foi possivel criar o arquivo contra prova para esta nota,
            // para tal devera' ser utilizada a rotina de Lancto Off-Line.
            HELP(" ",1,"A100NOPRV")
      Endif
Endif

Begin Transaction
      cNaturez	:=	Iif(Empty(cNaturez), &(GetMV("MV_2DUPNAT")),cNaturez)
      //bRUNO
      MsAguarde({||A100Grava(cAlias,aCusto,aLivro,.F.,cCondicao,lConFrete,lConImp,nOpcx,cModalidad)},OemToAnsi(STR0067),OemToAnsi(STR0068))  // "Por favor aguarde...","Grabando Facturas..."

// Processa Gatilhos
EvalTrigger()
If __lSX8
	ConfirmSX8()
EndIf	
End Transaction
If IntePms()		// Integracao PMS
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza os arquivos de Gerenciamento de Projetos - SIGAPMS - 1:Inclusao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PmsWriteNF(1,"SD1")
EndIf

If mv_par10	==	1 .and. Upper(AllTrim(FunName())) == "MATA101"
	a101Caixinha()
Endif

If nHdlPrv > 0 .And. (lLancPad40.Or.lLancPad50.Or.lLancPad60) .And. (!__TTSInUse .OR. cPaisLoc == "PTG")
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Envia para Lancamento Contabil, se gerado arquivo   ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      RodaProva(nHdlPrv,nTotal)
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Envia para Lancamento Contabil, se gerado arquivo   ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If UsaSeqCor() 
        aCtbDia := {{"SF1",SF1->(RECNO()),SF1->F1_DIACTB,"F1_NODIA","F1_DIACTB"}}
      Else
        aCtbDia := {}
      EndIF    

      lLanctOk := cA100Incl(cArquivo,nHdlPrv,3,cLoteCom,lDigita,lAglutina,,,,,,aCtbDia)

      If lLanctOk
            RecLock("SF1",.F.)
            Replace F1_DTLANC With dDataBase            // Gravar a Dt.Lancto.Cont.
            MsUnLock()
      Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica no F3 se existe algum registro com a mesma chave    ³
//³ do registro que esta sendo incluido e que contenha o campo   |
//| F3_DTCANC preenchido . Se encontrar , marca como Deleted     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-----ÄÄÙ 
cAreaAnt:=ALIAS()
dbSelectArea("SF3")
dbSetOrder(4)
cSeekF3:=(SF1->F1_FORNECE+SF1->F1_LOJA+SF1->F1_DOC+SF1->F1_SERIE)
dbSeek(xFilial()+cSeekF3)
While !Eof() .And. xFilial()+cSeekF3 == (F3_FILIAL+F3_CLIEFOR+F3_LOJA+F3_NFISCAL+F3_SERIE)
	IF ALLTRIM(cEspecie)==ALLTRIM(F3_ESPECIE).And.F3_TIPOMOV=="C" 
		RecLock("SF3",.F.)
		If !Empty(F3_DTCANC)
			DbDelete()
		Endif	
		MsUnLock()
	Endif	
	dbSkip()
End                     
DbSelectArea(cAreaAnt)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa tecla F12 para ativar parametros de lancamentos contab.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lConImp .And. !lConFrete
      Set Key VK_F12 To FAtiva()
EndIf
dbSelectArea(cAlias)
if lFiltra
	dbSetOrder(nSaveIndex)
EndIf
Set Key VK_F12 To FAtiva()
If IntePms()
	Set Key VK_F10 To
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³a101Classi³ Autor ³ Claudinei M. Benzi    ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa para classificacao de notas ja' digitadas.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ a101Classi(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function a101Classi(cAlias,nReg,nOpcx)
Local nX, nI
Local nCnt:=0 ,i:=0,oDlg,nOpca,oGet  //,aCusto[0] Bruno-definir como Private
Local nTotNot2
Local bCHAVE:={ || x:=xFILIAL()+dtos(dDataBase)+cDipi+cCFOP+cPOSFIS+cUM }
Local nPosSort:=0,lLancOk:=.F.,nRegSD1
Local dDataFec := MVUlmes()
Local aCpos[0], nTotMercTp:=0, aSortCols:={},nDifIPI := 0,nDifICM:=0
Local dDataSav := dDataBase, aSema := {}, bOK, bVoltaIcm
Local lConFrete:=.f., lConImp:=.f.
Local cCampo:=""
Local cSucProv:= SPACE(4)
Local cNFProv  := SPACE(8), oNFProv , oSucProv //bruno
Local nBrancos
Local oCbx,oCbx2,oCbx3, aMoeda	:=	{},cMoeda:=""
Local aSN:={}, aSNImport:={}
Local aCtbDia := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis para tratamento dos impostos (MercoSul).    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄLucasÄÄÄÄÙ
Local oFont, oBrowse, oFolder
Local aTitles     := {}
Local aPages      := {}
Local cFreteInc := STR0083
Local cFacImport := STR0083
Local oFnt,oFnt1,cNombrePrv,cRodape
Local aButtons := {}                        
Local aColsAFZ :={}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa array para Header da GetDados dos Itens NBM       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lIntegracao
      PRIVATE aHeadNBM[0],lLancPad95:=.F.,nUsadoNBM:=0,lLancPad96:=.F.
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Abre arquivo SWN apenas nesta rotina                         ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      IF !ChkFile("SWN",.F.)
            HELP(" ",1,"SWNEmUso")
            Return .t.
      Endif
Endif

If __TTSInUse .And. mv_par06 == 1 .And. cPaisLoc <> "PTG"
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Nao e' permitido utilizar Lancamento On-Line com TTS ativado ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      Help(" ",1,"460TTSLANC")
      Return(.T.)
EndIf

DEFINE FONT oFnt  NAME "Arial" SIZE 09,11 BOLD
DEFINE FONT oFnt1 NAME "MS Sans Serif" SIZE 0, -9 BOLD

//Control de compras em mais de uma moeda.

PRIVATE nTaxa		:=	Criavar("M2_MOEDA1")
PRIVATE nMoedaNF  :=	1
PRIVATE nDetCols := 0
Private aCusto[0]
PRIVATE cTipo     := " "            ,cSerie := SerieNfId("SF1",5,"F1_SERIE"),cFormul:= " ",;
      dDEmissao:= dDataBase, nUsado   :=0              , nTotNot := 0,;
      dDatCont := dDataBase, nFatConv := 0,;
      lDupl:= .F. , nTotPeso := 0 ,lRatValor := .F.,aFixos:=MatxAfixos(),;
      nValIcmAnt:= 0 , nBaseAnt :=0, nValFun := 0,;
      nPorBase:=1, nBaseIRRF := 0, cEspecie:=CriaVar("F1_ESPECIE"), dDigit:=dDataBase //, cMarca
PRIVATE  cNFiscal := CriaVar("F1_DOC")
PRIVATE aRegLock := {}       && Registra Registros Locados p/ MsUnLock
PRIVATE cDipi:="", cPosFis:="", cUM:="",nDQuant:=0, cCFOP:=""
PRIVATE nPosCod,nPosLocal,nPosTes,nPosCF,nPosLote,nPosLotCTL,nPosDValid
PRIVATE aSalvaBase[200], aSalvaIpi[200], cNaturez := ""                                          

PRIVATE lFiltra := If(Type("lFiltra")<>"L", .f., lFiltra)
Private cSeqOficNFE := SPACE(10)
Private cModalidad := CriaVar("F1_NATUREZ")

If cPaisLoc == "CHI"
	cSeqOficNFE := GetSX8Num("SF1","F1_SEQCOR")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aTELA[0][0],aGETS[0],Continua,nOpc:=3,aDUPL[0]
PRIVATE CurLen,nPosAtu:=0,nPosAnt:=9999,nColAnt:=9999,cA100For:=Space(TAMSX3("A2_COD")[1]),;
      nTotMerc:=0,nValFrete:=0,nValDesp:=0,nValDesc:=0,cLoja:=Space(02),;
      nBaseDup:=0,nBaseIpi :=0,nBaseIcm:=0,nTotIcm:=0,nTotIpi:=0,;
      nAdiantamento:=0,cSeekAdto,nBRetIcms:=0, nIcmsRet:=0,;
      lIcmsRet:=.F.,nValTotItem:=0,nBIcmsRet:=0,nVlrIcmRet:=0,;
      nBaseIcmRet:=0,nBTotIcmRet:=0,aIcmsSolid:={},nElemLivro:=0 ,;
      nRatIpiFre:=0,nRatIpiDes:=0,nRatIpiCon:=0,nBaseDup2:=0, nTotServ:=0
PRIVATE nTotBase:=0.00   , nBaseItem:=0.00, nBaseFrete:=0.00,;
      nBsFrete1:=0.00, nTotbase1:=0, nTotBase2,nBsFretG:=0
      nBaseAnt:=0
PRIVATE aSavaCols

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a existencia do parametro dos impostos variaveis.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄLucasÄÄÄÄÙ
PRIVATE aImpVarSF1 := {}, aImpVarSD1 := {0,0,0,0,0,{},""}
PRIVATE aImpVarDup := {}, aDescontos := {}
PRIVATE cNFOri := Space(6), cSerieOri := SerieNfId("SF1",5,"F1_SERIE")
PRIVATE cCF := Space(3), nAliqImp := 0
PRIVATE nValNeg := 0.00, nSeguro := 0.00
PRIVATE aFieldTotais:={}, aHeadTotais:={}, aColsTotais:={}, aColsLbx1:={}
PRIVATE aFieldImpostos:={}, aHeadImpostos:= {}, aColsImpostos:={}, aColsLbx2:={}
PRIVATE aFieldLivros:={}, aHeadLivros:= {}, aColsLivros:={}, aColsLbx3:={}
PRIVATE oLbx1, oLbx2, oLbx3, nDescTotal:=0.00, aRecnoSCM:={}

PRIVATE aLivro:={} , lDesc:=.F.
PRIVATE lGetFrete	 := .F.
PRIVATE lFaCImport := .F.
PRIVATE aImposEIC := {}
Private aImps  := {}
Private aFaturas := {}
Private lDetalhe  := .F.
PRIVATE nQtdLin := 0

Private lDetaClick := .F.
Private aImpCalcAnt := {}

aRatAFN    := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Permitir classificar Facturas geradas pelo modulo de Importacao ³
//³ SIGAEIC da Average qdo o parametro MV_EASY estiver habilitado	  ³
//ÀÄLucasÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³           Identificacao da Notas geradas pela Average           ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ PRIMEIRA     F1_TIPO_NF == "1" Importacao  Brasil-Localizacoes  ³
//³ COMPLEMENTAR F1_TIPO_NF == "2" Despesas    Brasil-Localizacoes  ³
//³ UNICA        F1_TIPO_NF == "3" Nota Fiscal Brasil-Localizacoes  ³
//³ CUSTO REAL   F1_TIPO_NF == "4" Complemento Brasil-Localizacoes  ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ NFE FOB      F1_TIPO_NF == "5" Factura de Fob     Localizacoes  ³
//³ NFE FRETE    F1_TIPO_NF == "6" Factura de Frete   Localizacoes  ³
//³ NFE SEGURO   F1_TIPO_NF == "7" Factura de Seguro  Localizacoes  ³
//³ NFE CIF      F1_TIPO_NF == "8" Factura de CIF     Localizacoes  ³
//³ NFE FAA      F1_TIPO_NF == "9" Factura A. Aduana  Localizacoes  ³
//³ NFE DESPESAS F1_TIPO_NF == "A" Factura de Gastos  Localizacoes  ³
//³ NFE CUSTO    F1_TIPO_NF == "B" Factura de Costos  Localizacoes  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³So perguntar quando for "classificavel para importacao".         ³
//ÀÄBruno 11/05/01 16:52ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(SD1->D1_TES).And.!Empty(SD1->D1_CONHEC) .And. lIntegracao
   lFacImport := MsgYesNo(OemToAnsi(STR0094),OemToAnsi(STR0093))
EndIf
	
If lFacImport
	If !Empty(SD1->D1_TES)
		Help("",1,"NFCLAS")
		Return
	EndIf
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa array para Header da GetDados dos Itens NBM       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lFacImport )
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Abre arquivo SWN apenas nesta rotina                         ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      IF !ChkFile("SWN",.F.)
            HELP(" ",1,"SWNEmUso")
            Return .t.
      Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verificar data do ultimo fechamento em SX6.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If dDataFec >= dDataBase
      Help( " ", 1, "FECHTO" )
      Return
EndIf

Afill(aSalvaBase,0)
Afill(aSalvaIpi,0)
lRecebto := .T.
dbSelectArea("SD1")
nReg := Recno()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as perguntas selecionadas para saber se deve verificar cotacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 - Se mostra e permite alterar lancamentos contabeis ³
//³ mv_par02 - Se deve aglutinar os lancamentos contabeis        ³
//³ mv_par03 - Se deve verificar o arquivo de cotacoes           ³
//³ mv_par04 - Se deve aplicacar o reajuste                      ³
//³ mv_par05 - Incluir na Amarracao ProdxFornecedor              ³
//³ mv_par06 - Lancto Contabil On-Line                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte("MTA101",.F.)
lDigita  := IIF(mv_par01==1,.T.,.F.)
lAglutina:= IIF(mv_par02==1,.T.,.F.)
lReajuste:= IIF(mv_par04==1,.T.,.F.)
lAmarra  := IIF(mv_par05==1,.T.,.F.)
lGeraLanc:= IIF(mv_par06==1,.T.,.F.)
//lAjustCom:= IIF(mv_par07==1,.T.,.F.)
lConsLoja:= IIF(mv_par07==1,.T.,.F.)
IsTriangular((mv_par08==1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o aHeader da Nova GetDados dos Itens da NBM            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lFacImport )
	dbSelectArea("Sx2")
	dbSeek("SWN")
	dbSelectArea("Sx3")
	dbSetOrder(1)
	dbSeek("SWN")
	While !Eof() .And. (x3_arquivo == "SWN")
		IF X3USO(x3_usado) .AND. cNivel >= x3_nivel
			nUsadoNBM++
			AADD(aHeadNBM,{ OemToAnsi(TRIM(x3titulo())), x3_campo, x3_picture,;
			x3_tamanho, x3_decimal, x3_valid,;
			x3_usado, x3_tipo, x3_arquivo, x3_context } )
		Endif
		dbSkip()
	End
	PRIVATE aColsNBM:={}
Endif

lEditCab := .T.
lRecebto := .F.
aRecnoSCM := {}

If ( !lFacImport )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Quando for classificacao de Remitos, executar funcao M100CLAS   ³
	//³ para preencher Itens do aCols com dados do Remitos de Compras.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lRet := .F.
	lRet := m100clas(nReg)

	If ! lRet
		//Help("",1,"NOREMITO")
		Return( .F. )
	EndIf
	If cPaisLoc == "CHI"
		cSeqOficNFE := F1_SEQCOR
	EndIf
	Set Key VK_F12 To
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Quando for classificacao de Facturas para Importacacao, preencher ³
	//³ os elementos do aCols com os proprios registros de SD1 gerados a  ³
	//³ partir do m¢dulo SIGAEIC.														 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   lRecebto := .T.
	cSeek    := SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA
	cD1Esp	:=	SD1->D1_ESPECIE
	dbSelectArea("SF1")
	dbSetOrder(1)
	dbSeek(xFilial("SF1")+cSeek)
	If Eof()
		HELP(" ",1,"RECNO")
	    Return
	EndIf
	SoftLock("SF1")
	Aadd(aRegLock,{"SF1",Recno()})
   If SF1->F1_TIPO =="C"
      //Isto deve ser feito pois o SIGAEIC grava erroneamente os campos de
      //FRETE e DESPESA quando a nota e de complemento.
      //No padrao o erro nao acontece e estes campos sao zerados depois de
      //confirmar a nota, pois eles sao ignorados pela classificacao.
      //Bruno.
      RecLock("SF1",.F.)
      SF1->F1_FRETE  := 0
      SF1->F1_DESPESA:= 0
      MsUnLock()
	EndIf
	cTipo    :=F1_TIPO  ;  cNFiscal :=F1_DOC    ;cSerie  :=F1_SERIE
	dDEmissao:=F1_EMISSAO ;nTotNot  :=F1_VALBRUT ;cA100For:=F1_FORNECE
	nTotMerc :=F1_VALMERC ;nValFrete:=F1_FRETE   ;nValDesp:=F1_DESPESA
	nTotIcm  :=F1_VALICM  ;nTotIpi  :=F1_VALIPI  ;nValDesc:=F1_DESCONT
	cLoja    :=F1_LOJA    ;nBRetIcms:=F1_BRICMS  ;nIcmsRet :=F1_ICMSRET
	nBaseFrete:=F1_BASEFD ;nTotBase2 :=F1_BASEICM;nBaseItem:=0.00
	nlIcmsRet:=.F.        ;aCampos  :={}         ;nValFun:=F1_CONTSOC
	cFormul  :=F1_FORMUL ;dDigit   := F1_DTDIGIT; cEspecie:=F1_ESPECIE
	cModalidad := F1_NATUREZ

	If SF1->F1_IMPORT !="S"
	   RecLock("SF1",.F.)
       SF1->F1_IMPORT := "S"
       MsUnLock()
    EndIf
	If cPaisLoc == "ARG"
		cSucProv := Subs(SF1->F1_DOC,1,4)
		cNFProv  := Subs(SF1->F1_DOC,5,8)
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do aHeader e aCols                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PRIVATE aHeader	:= {}
	PRIVATE aCols 	:= {}
	cAlias1		:= "SD1"
	cWhile		:= "SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA"
	cSeek1		:= xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA
	FillGetDados(nOpcx,cAlias1,1,cSeek1,{|| &cWhile },{|| IIF(Empty(D1_TES),.T.,.F.) },/*aNoFields*/,/*aYesFields*/,/*lOnlyYes*/,/*cQuery*/,/*bMontCols*/)
	
	SYD->(DbSetOrder(1))
	SYD->(DbSeek(xFilial()+SD1->D1_TEC))
	If SYD->(Found())
		aCols[Len(aCols)][Ascan(aHeader,{|x| AllTrim(x[2]) == "D1_TES"})] := SYD->YD_TES
		SF4->(DbSetOrder(1))
		If SF4->(DbSeek(xFilial()+SYD->YD_TES))
			aCols[Len(aCols)][Ascan(aHeader,{|x| AllTrim(x[2]) == "D1_CF"})] := SF4->F4_CF
		EndIf
	Endif
	dbSelectArea(cAlias)
	dbSkip()

	/*
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso nao ache nenhum item , abandona rotina.         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nCnt == 0
		dbSetOrder(1)
      Return( .T. )
	EndIf
	// SetKey( VK_F4,{ || a101f4()} ) Desabilitado pois causa erro durante a classificacao. Armando P.W.
	*/
EndIf

aIcm  :={}
aLivro:={}
nTotIpi := 0
nTotIcm := 0
nValTotItem:=0
nValFun := 0
Continua := .F.

dDataSav := dDataBase
aSema := {}

//Ponto de entrada para modificar o aCols carregado pelos remitos
If ExistBlock("MTA101A")
	ExecBlock("MTA101A",.F.,.F.)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Utilizadas como parametro para consulta padrao F3            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// PRIVATE cArqF3 := "SF1",cCampoF3 := "F1_FORNECE"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega array com as moedas ativs para o Combo.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nMoedaCor	:=	1
For nX	:=	1	To MoedFin()
	If(!(Empty(GetMV("MV_MOEDA"+Alltrim(STR(nX))))))
		AAdd(aMoeda,GetMV("MV_MOEDA"+Alltrim(STR(nX))))
	Else
		Exit
	Endif
Next

If cPaisLoc $ "PAR|POR"
	aSN := { OemToAnsi(STR0091),OemToAnsi(STR0092) }
EndIf

aSNImport := { OemToAnsi(STR0091),OemToAnsi(STR0092) }
cFacImport := If(SF1->F1_IMPORT=="S",OemToAnsi(STR0065),OemToAnsi(STR0066))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa tecla F4 para comunicacao com pedidos de compra em aberto³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (!lConfrete.and.!lConImp)
      SetKey( VK_F4,{ || a101f4()} )
Endif
SA2->(DbSetOrder(1))
SA2->(dbSeek(xFilial("SA2")+cA100For+cLoja))

cCondicao:=SA2->A2_COND
cNombrePrv  := SA2->A2_NOME

SX3->(DbSetOrder(2))
SX3->(DbSeek("A2_CGC"))
cRodape	:=	TRIM(SX3->(X3Titulo())) +" : "+  SA2->A2_CGC
If !Empty(Alltrim(SA2->A2_TEL))
   cRodape +=  "  " + STR0075 + Alltrim(SA2->A2_TEL)   //"TEL.:"
Endif

If !Empty(Alltrim(SA2->A2_FAX))
   cRodape +=  "  " + STR0076 + Alltrim(SA2->A2_TEL)   //"FAX :"
Endif

If !Empty(Alltrim(SA2->A2_CONTATO))
  cRodape += "  "+STR0077 + SA2->A2_CONTATO // "Contacto : "
Endif

nOpca := 0
cEspecie := MVNOTAFIS //Bruno 13/12/99
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a Empresa utilizar C lculo do Impostos Variaveis ³
//³ (MercoSul)                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄLucasÄÄÄÄÙ
AADD(aPages,"HEADER")
AADD(aPages,"DETAIL")
AADD(aPages,"TRAIL")

AADD(aTitles,OemToAnsi(STR0040))
AADD(aTitles,OemToAnsi(STR0041))
AADD(aTitles,OemToAnsi(STR0042))

A100WHeader(nOpc,.T.,.F.,.F.)
A100WHeader(nOpc,.F.,.T.,.F.)
A100WHeader(nOpc,.F.,.F.,.T.,@aLivro)
oBrowse :=	GetMBrowse()
Setapilha()
DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0010) From 9,0 To 37.7,80 OF oBrowse //oMainWnd       //"Nota de Entrada de Mercadorias"

@ 11, 005 TO 60, 309 LABEL "" OF oDlg  PIXEL

@ 16, 010 SAY OemtoAnsi(STR0024) SIZE 40, 7 OF oDlg PIXEL   //'Fornecedor'
@ 16, 036 MSGET cA100For  PICTURE "@K!";
WHEN (.F.);
SIZE 28, 10 OF oDlg PIXEL

@ 16, 066 MSGET cLoja     PICTURE "@!";
WHEN (.F.);
SIZE 10, 10 OF oDlg PIXEL

@ 16, 085 SAY oNombrePrv Var cNombrePrv         SIZE 145,14 OF oDlg PIXEL;
FONT oFnt COLOR CLR_HBLUE

@ 16, 250 SAY OemtoAnsi(STR0015) SIZE 16, 7 OF oDlg PIXEL //"Data"
@ 16, 270 MSGET dDEmissao SIZE 38, 10 OF oDlg PIXEL


@ 31, 010 SAY OemtoAnsi(STR0013) SIZE 40, 7 OF oDlg PIXEL //"Nota Fiscal"

If cPaisLoc=="ARG"	  //bruno
	@ 31, 036 MSGET oSucProv VAR cSucProv      PICTURE "9999"; //PesqPict("SF1","F1_DOC");
	VALID A100ZERTELA(@cSucProv).and.A100cNFis(cSucProv); //VALID A100cNFis(cNFiscal);
	WHEN !lConFrete .And. !lConImp .And. !(cFormul=='S');
	SIZE 15, 10 OF oDlg PIXEL
	@ 31, 051 SAY OemtoAnsi("-") SIZE 20, 7 OF oDlg PIXEL         //"Nota Fiscal"

	@ 31, 053 MSGET oNFProv VAR cNFProv      PICTURE "99999999";
	VALID A100ZERTELA(@cNFProv).and.;
	A100ActVar(@cNFiscal,cSucProv,cNFProv);
	.and.A100cNFis(cNFProv);
	WHEN !lConFrete .And. !lConImp .And. !(cFormul=='S');
	SIZE 24, 10 OF oDlg PIXEL

ElseIf cPaisLoc == "COL"  // Localizacao Colombia
	@ 31, 036 MSGET cNFiscal      PICTURE PesqPict("SF1","F1_DOC");
	VALID A100ZERTELA(@cNFiscal) WHEN !lFacImport ;
	SIZE 45, 10 OF oDlg PIXEL
ElseIf cPaisLoc $ "EUA|POR"
	@ 31, 036 MSGET cNFiscal      PICTURE PesqPict("SF1","F1_DOC");
	SIZE 45, 10 OF oDlg PIXEL
Else
	@ 31, 036 MSGET cNFiscal      PICTURE PesqPict("SF1","F1_DOC");
	VALID A100ZERTELA(@cNFiscal) .And. Iif(cPaisLoc=="CHI",a101GCorr(@cSeqOficNFE),.T.) ;
	SIZE 45, 10 OF oDlg PIXEL
Endif


If !( cPaisLoc$"COL|POR") 
	@ 31, 089 SAY OemtoAnsi(STR0014) SIZE 15, 7 OF oDlg PIXEL //"S‚rie"
	@ 31, 102 MSGET cSerie  PICTURE "!!!" WHEN !lFacImport ;
                        SIZE 3, 10 OF oDlg PIXEL

EndIf

@ 31, 127 SAY OemtoAnsi(STR0049) SIZE 50,7 OF oDlg PIXEL
@ 31, 151 MSGET cModalidad PICTURE "@!" F3 "SED" WHEN ( lEditCab );
SIZE 16,10 OF oDlg PIXEL

@ 31, 200 SAY OemtoAnsi(STR0011) SIZE 50,7 OF oDlg PIXEL
@ 31, 214 MSGET cEspecie      PICTURE "@!" WHEN ( .F. ) SIZE 10,10 OF oDlg PIXEL


@ 31, 250 SAY OemtoAnsi(STR0053) SIZE 25, 07 OF oDlg PIXEL         //"Data"
@ 31, 270 MSGET dDigit           SIZE 38, 10 OF oDlg PIXEL 	WHEN (.F.)


@ 46,	010 SAY OemtoAnsi(STR0052) SIZE 22, 07 OF oDlg PIXEL         //"Moeda"
@ 46,	036 COMBOBOX oCBX VAR cMoeda ITEMS aMoeda   ON CHANGE (nTaxa:=RecMoeda(dDataBase,oCBX:nAt),nMoedaCor:=oCBX:nAt,nMoedaNF:=oCBX:nAt) SIZE 50,50 OF oDlg PIXEL

@ 46,	089 SAY OemtoAnsi(STR0087) SIZE 18, 07 OF oDlg PIXEL         //"Tasa"
@ 46, 102 MSGET nTaxa   OF oDlg Picture PesqPict("SM2","M2_MOEDA1") PIXEL //SIZE 32, 10

If cPaisLoc $ "PAR|POR"
	@ 46,	170 SAY OemtoAnsi(STR0089) SIZE 50, 07 OF oDlg PIXEL         //"Frete Incluso"
	@ 46,	214 COMBOBOX oCBX2 VAR cFreteInc ITEMS aSN  ON CHANGE (lGetFrete := If(oCBX2:nAt==1,.T.,.F.)) SIZE 23,30 OF oDlg PIXEL
EndIf

@ 46,	250 SAY OemtoAnsi(STR0093) SIZE 50, 07 OF oDlg PIXEL           //"Importacion"
@ 46,	277 COMBOBOX oCBX3 VAR cFacImport ITEMS aSNImport  ON CHANGE (lFacImport:= If(oCBX3:nAt==1,.T.,.F.)) SIZE 23,30 OF oDlg PIXEL

nQtdLin := Len(aCols)
oGet := MSGetDados():New(62,5,135,310,nOpcx,"A100LinOk","A100TudOk","+D1_ITEM",.T.,aCpos,,,,'AFieldEtOk("E") .And. A101ClassLinOK(nQtdLin)')
Private oGetOld := oGet
If lIntegracao
		If SF1->F1_IMPORT == "S"
				oGet:oBrowse:bKeyDown:={|nKey,nFlags|A101F4(,,,nKey,nFlags,oGet)}
		Endif
Endif

@ 137,005 TO 159, 271 LABEL "" OF oDlg  PIXEL

@ 141,010 SAY cRodape SIZE 260,14 OF oDlg PIXEL FONT oFnt1

@ 142,273 BUTTON OemToAnsi(STR0043)  SIZE 34,11 FONT oDlg:oFont ACTION (MsAguarde({|| A100Detalhe()},OemToAnsi(STR0073),OemToAnsi(STR0074)),oFolder:SetFocus(),oFolder:Refresh()) OF oDlg PIXEL // "Por favor aguarde..."##"Prorrateando costos " +CHR(10)+CHR(13)+"Recalculando impuestos y totales..."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder para o rodape ( Totais, Impostos e Livro).             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFolder := TFolder():New(12.5,.7,aTitles, aPages,oDlg,,,, .F., .F.,305,52,)
For i:= 1 to Len(oFolder:aDialogs)
	 oFolder:aDialogs[i]:oFont := oDlg:oFont
Next
oFolder:aPrompts[1] := OemToAnsi(STR0040)
oFolder:aPrompts[2] := OemToAnsi(STR0041)
oFolder:aPrompts[3] := OemToAnsi(STR0042)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ListBox para exibicao e alteracao dos valores de Totais.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oLbx1 := TWBrowse():New( .2, .4, 300, 36,,aFieldTotais,{57,57,57,57,57}, oFolder:aDialogs[1],,,,,,,,,,,, .F.,, .T.,, .F.,,, )
oLbx1:SetArray(aColsTotais)
oLbx1:bLine:={ || A100bLine(1,oLbx1,oLbx2,oLbx3) }

oLbx1:bLDblClick   := {|nRow,nCol,nFlag| EditTots(oLbx1:nColPos,@oLbx1,@aColsTotais,@oGet)}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ListBox para exibicao e alteracao dos valores dos Impostos.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oLbx2 := TWBrowse():New( .2, .4, 300, 36,,aFieldImpostos,{33,120,57,57,57}, oFolder:aDialogs[2],,,,,,,,,,,, .F.,, .T.,, .F.,,, )
oLbx2:SetArray(aColsImpostos)
oLbx2:bLine:={ || A100bLine(2,oLbx1,oLbx2,oLbx3) }

oLbx2:bLDblClick  := {|nRow,nCol,nFlag| EditImp(oLbx2:nColPos,@oLbx2,@aColsImpostos,@oGet)}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ListBox para exibicao do Livro Fiscal.                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oLbx3 := TWBrowse():New( .2, .4, 300, 36,,aFieldLivros,aColsLbx3, oFolder:aDialogs[3],,,,,,,,,,,, .F.,, .T.,, .F.,,, )
oLbx3:SetArray(aColsLivros)
oLbx3:bLine:={ || A100bLine(3,oLbx1,oLbx2,oLbx3) }

ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,{||a101Bok(@nOpca,@oGet,lConFrete,lConImp,@lDesc,@aLivro,aCusto,@cCondicao,@lDupl,@bVoltaIcm,@oDlg,cModalidad)},{||oDlg:End()})) CENTERED
SetaPilha()
RELEASE OBJECTS oFolder

/*
O aCusto ja ‚ preenchido na ultima vez que executo A100Detalhe() dentro
da fun‡ao A100Bok(). Depois da a100Bok , nao muda mais o custo !.

If nOpca == 1
		aCusto:= A100Calc(@aLivro,lDesc,.T.,0.00,0.00)
EndIf
*/

If dDataSav != dDataBase
      Help( " ", 1, "ALTDATA" )
End

Set Key VK_F4 To

If lAbandona
      lAbandona := .F.
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ libera os registros locados pelo softlock()          ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      LibLock(aRegLock)
      aRegLock := {}
      Set Key VK_F12 To FAtiva()
      Return .f.
EndIf

If nOpcA == 1                                   // Confirma a Tela de Duplicatas
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Verifica a existencia de lanc. Padronizados p/ Importacao    ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If lIntegracao
            lLancPad95:=VerPadrao("950")    // Itens de Importacao
      Endif

      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Verifica a existencia de lanc. Padronizados p/ Compras       ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      lLancPad40:=VerPadrao("640")    // Devolucao de Vendas
      lLancPad50:=VerPadrao("650")    // Debito de Estoque ou Debito de Despesas
      lLancPad60:=VerPadrao("660")    // Credito de Forn. / Debito de IPI / Debito de ICMS
	lLancPad61:=VerPadrao("661")    // Credito de DGI / Debito de Retencao de Frete
	lLancPad67:=VerPadrao("667")    // Debito de Retencao de Frete / Credito de DGI

	If !lGeraLanc
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Nao Gerar os lancamento Contabeis On-Line           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lLancPad40:=.F.
		lLancPad50:=.F.
		lLancPad60:=.F.
		lLancPad95:=.F.
		lLancPad61:=.F.
		lLancPad67:=.F.
	Endif

      If (lLancPad40.Or.lLancPad50.Or.lLancPad60) .And. (!__TTSInUse .Or. cPaisLoc == "PTG")
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Posiciona numero do Lote para Lancamentos do Compras         ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            dbSelectArea("SX5")
            dbSeek(xFilial()+"09COM")
            cLoteCom:=IIF(Found(),Trim(X5_DESCRI),"COM ")
            nHdlPrv:=HeadProva(cLoteCom,"MATA100",Subs(cUsuario,7,6),@cArquivo)
            If nHdlPrv <= 0
                  // Nao foi possivel criar o arquivo contra prova para esta nota,
                  // para tal devera' ser utilizada a rotina de Lancto Off-Line.
                  HELP(" ",1,"A100NOPRV")
            Endif
      Endif

	  Begin Transaction
	      cNaturez	:=	Iif(Empty(cNaturez), &(GetMV("MV_2DUPNAT")),cNaturez)
         MsAguarde({||A100Grava(cAlias,aCusto,aLivro,.T.,cCondicao,,,nOpcx,cModalidad) },OemToAnsi(STR0067),OemToAnsi(STR0068))  //"Por favor aguarde...","Grabando Facturas..."
         // Processa Gatilhos
         EvalTrigger()
			If __lSX8
				ConfirmSX8()
			EndIf	
      End Transaction

      If nHdlPrv > 0 .And. (lLancPad40.Or.lLancPad50.Or.lLancPad60) .And. (!__TTSInUse .Or. cPaisLoc == "PTG")

            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Envia para Lancamento Contabil, se gerado arquivo   ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            RodaProva(nHdlPrv,nTotal)

            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Envia para Lancamento Contabil, se gerado arquivo   ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	        If UsaSeqCor() 
    	      	aCtbDia := {{"SF1",SF1->(RECNO()),SF1->F1_DIACTB,"F1_NODIA","F1_DIACTB"}}
        		Else
	          	aCtbDia := {}
    	    	EndIF    

            lLanctOk := cA100Incl(cArquivo,nHdlPrv,3,cLoteCom,lDigita,lAglutina,,,,,,aCtbDia)

            If lLanctOk
                  RecLock("SF1",.F.)
                  Replace F1_DTLANC With dDataBase            // Gravar a Dt.Lancto.Cont.
                  MsUnLock()
            Endif
      Endif

      aRotina[4][4]:=4
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ libera os registros locados pelo softlock()          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LibLock(aRegLock)
	aRegLock := {}
	If __lSX8
		RollBackSX8()
	EndIf	
Endif

Set Key VK_F12 To FAtiva()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fechar o arq. de Itens da NBM se Integracao          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("SWN") > 0
   dbSelectArea("SWN")
   dbCloseArea()
Endif

If cPaisLoc <> "BRA"
//	aRotina[3][4] := 2
	dbSelectArea("SCM")
	dbSetOrder(2)
	SX3->(DbSetOrder(2))
	SX3->(DbSeek("CM_NFISCAL"))
	nBrancos	:=	SX3->X3_TAMANHO
	SX3->(DbSeek("CM_SERIENF"))
	nBrancos	:=	SX3->X3_TAMANHO + nBrancos
    dbSeek( xFilial("SCM")+Space(nBrancos)+ca100For+cLoja )
	While !Eof() .and. CM_FILIAL==xFilial("SCM") .and.;
		CM_NFISCAL + CM_SERIENF == Space(nBrancos).and.;
                        CM_FORNECE+CM_LOJA==ca100For+cLoja
		If Empty( CM_NFISCAL + CM_SERIENF )
			RecLock("SCM",.F.)
			Replace	CM_OK	With "  "
			MsUnLock()
		EndIf
		dbSkip()
	End
	dbSetOrder(1)
Endif
If lIntegracao
	For nI := 1 To Len(aCols)
	 	If aCols[nI][Len(aCols[nI])]
	 		nPosTes := Ascan(aHeader,{|x|AllTrim(x[2]) == "D1_TES"})
	 		If nPosTes > 0
		 		DbSelectArea("SD1")
		 		DbSetOrder(2)
	 			If DbSeek(xFilial("SD1")+cNFiscal+cSerie+ca100For+cLoja+StrZero(nI,2))
	 			   	RecLock("SD1",.F.)
	 		   		Replace D1_TES  With aCols[nI][nPosTes]
		 		   MsUnLock()
		 		EndIf
		 	EndIf	
	 	 EndIf	   
	Next nI
EndIf

dbSelectArea(cAlias)
if lFiltra
  dbSetOrder(nSaveIndex)
EndIf
dbGoTo(nReg)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³a101Deleta³ Autor ³ Claudinei M. Benzi    ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de exclusao de notas fiscai de entrada.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ a101Deleta(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA100                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function a101Deleta(cAlias,nReg,nOpcx,lImpFrete)
Local cSeek, nCnt, oDlg,nOpca,oGet
LOCAL cSeek1,cChave,cCompara
Local nMultiplic := -1, cPref, nResiduo,lLanctOk:=.F., nOrdSB8, nRecSB8
Local nOrdSD7, nRecSD7, nOrdSD3, nRecSD3
Local nOrdSD5, nRecSD5, nRegSD1
Local cSaveArea:="" , nSaveOrd:=0
Local nQtPD3 :=0, nSaldo := 0, aSaldo:= {}
Local dDataFec := MVUlmes()
LOCAL aQtd:= {0,0,0,0,0,0}
LOCAL lExit:=.F.,zi:=0,nPosCod:=0,nPosLocal:=0
LOCAL cConhecNBM := If(lintegracao,SD1->D1_CONHEC,"")
LOCAL cCampo:="",i, nX
Local cSucProv:=Space(4)      //bruno
Local cNFProv :=Space(8)
Local oCbx,aMoeda	:=	{},cMoeda:=""
Local aAreaSD1
Local aCtbDia := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis para tratamento dos impostos (MercoSul).    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄLucasÄÄÄÄÙ
Local oFont, oBrowse, oFolder
Local aTitles   	:= {}
Local aPages    	:= {}
Local cD1Esp	    := ""
Local aInfoIRRF		:= {},;
      cMVUniao		:= GetMV( "MV_UNIAO" ),;
      nAux01	    := 0
Local oFnt,oFnt1,oFnt2,cNombrePrv,cRodape
Local cPrefixo
Local aAreaAtu
Local aButVisual 	:= {}    
Local bPMSDlgNF		:= {||PmsDlgNF(nOpcx,cNFiscal,cSerie,cA100For,cLoja,cTipo)} // Chamada da Dialog de Gerenc. Projetos
Local lDclNew 	:= SuperGetMv("MV_DCLNEW",.F.,.F.)


aRatAFN    := {}
lFiltra := If(Type("lFiltra")<>"L", .f., lFiltra)
cBrowse := '(D1_TIPO)$"D|C|"'
IF &(cBrowse)
	MsgAlert(OemToAnsi(STR0096))
	Return
Endif

DEFINE FONT oFnt  NAME "Arial" SIZE 09,11 BOLD
DEFINE FONT oFnt1 NAME "Arial" SIZE 12,14 BOLD
DEFINE FONT oFnt2 NAME "MS Sans Serif" SIZE 0, -9 BOLD

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variavel usada para informar se a rotina foi chamada do MATA115/MATA118.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lImpFrete:=IIF(lImpFrete==NIL,.f.,lImpFrete)
lImpFrete:=IIF(ValType(lImpFrete) != "L",.F.,lImpFrete)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verificar data do ultimo fechamento em SX6.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nMoedaNF	:=	1
Private nTaxa	:=	Criavar("M2_MOEDA1")
If dDataFec >= dDataBase  .Or.;
            dDataFec >= D1_DTDIGIT
      Help( " ", 1, "FECHTO" )
      Return (.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica ultima data para operacoes fiscais                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !FisChkExc(D1_SERIE,D1_DOC,D1_FORNECE,D1_LOJA)
      Return(.T.)
Endif

Set Key VK_F12 To

dbSelectArea(cAlias)
IF D1_FILIAL != xFilial()
      HELP(" ",1,"A000FI")
      Return (.T.)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 - Se mostra e permite alterar lancamentos contabeis ³
//³ mv_par02 - Se deve aglutinar os lancamentos contabeis        ³
//³ mv_par03 - Se deve verificar o arquivo de cotacoes           ³
//³ mv_par04 - Se deve aplicacar o reajuste                      ³
//³ mv_par05 - Incluir na Amarracao ProdxFornecedor              ³
//³ mv_par06 - Lancto Contabil On-Line                           ³
//³ mv_par07 - Considera Loja no PC          Sim Nao             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte("MTA101",.F.)

If __TTSInUse .And. mv_par06 == 1 .And. cPaisLoc <> "PTG"
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Nao e' permitido utilizar Lancamento On-Line com TTS ativado ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      Set Key VK_F12 To FAtiva()
	If IntePms()
		Set Key VK_F10 To
	EndIf
      Help(" ",1,"460TTSLANC")
      Return(.T.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao excluir nota de recebimento para nao dar get na cabeca   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF Empty(D1_TES)
	If IntePms()
		Set Key VK_F10 To
	EndIf
      HELP(" ",1,"A100NOCLAS")
      Return (.T.)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao excluir nota de Conhecimento de Frete / Desp. Importacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If D1_TIPO == "C" .And. (D1_ORIGLAN == "FR" .Or. D1_ORIGLAN == "DP") .And. !lImpFrete
      If D1_ORIGLAN == "FR"
            HELP(" ",1,"A100NDELFR")
      Else
            HELP(" ",1,"A100NDELDP")
      EndIf
      Set Key VK_F12 To FAtiva()
	If IntePms()
		Set Key VK_F10 To
	EndIf
      Return (.T.)
EndIf

PRIVATE dDatCont := dDataBase ,nUsado := 0,  aRegLock := {}

If IntePms()		// Integracao PMS 
	Aadd(aButVisual	, {'PROJETPMS',{||Eval(bPmsDlgNF)},OemToAnsi(STR0104)})	//'Gerenciamento de Projetos'
	SetKey( VK_F10, { || Eval(bPmsDlgNF)} )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE Continua,nOpc:=3,aDUPL[0]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona ponteiro do arquivo cabeca e inicializa variaveis  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSeek    := SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA
cD1Esp	:=	SD1->D1_ESPECIE
dbSelectArea("SF1")
dbSetOrder(1)
dbSeek(xFilial()+cSeek)
WHILE ALLTRIM(F1_ESPECIE) <> ALLTRIM(SD1->D1_ESPECIE) .And.F1_FILIAL==xFilial()
	DbSkip()
Enddo
SoftLock("SF1")
Aadd(aRegLock,{"SF1",Recno()})
PRIVATE cTipo    :=F1_TIPO  ,cNFiscal :=F1_DOC     ,cSerie  :=F1_SERIE,;
      dDEmissao:=F1_EMISSAO ,nTotNot  :=F1_VALBRUT ,cA100For:=F1_FORNECE,;
      nTotMerc :=F1_VALMERC ,nValFrete:=F1_FRETE   ,nValDesp:=F1_DESPESA,;
      nTotIcm  :=F1_VALICM  ,nTotIpi  :=F1_VALIPI  ,nValDesc:=F1_DESCONT,;
      cLoja    :=F1_LOJA    ,nBRetIcms:=F1_BRICMS  ,nIcmsRet :=F1_ICMSRET,;
      nBaseFrete:=F1_BASEFD ,nTotBase2 :=F1_BASEICM ,nBaseItem:=0.00,;
      nlIcmsRet:=.F.        ,aCampos  :={}         ,nValFun:=F1_CONTSOC,;
      cFormul  :=F1_FORMUL ,dDigit   := F1_DTDIGIT, cEspecie:=F1_ESPECIE,;
      cModalidad := F1_NATUREZ
If cPaisLoc == "CHI"
	cSeqOficNFE := F1_SEQCOR
EndIf       

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a existencia do parametro dos impostos variaveis.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄLucasÄÄÄÄÙ
PRIVATE aImpVarSF1 := {}, aImpVarSD1 := {0,0,0,0,0,{},""}
PRIVATE aImpVarDup := {}, aDescontos := {}
PRIVATE cNFOri := Space(6), cSerieOri := SerieNfId("SF1",5,"F1_SERIE")
PRIVATE cCF := Space(3), nAliqImp := 0
PRIVATE nValNeg := 0.00, nSeguro := 0.00
PRIVATE aFieldTotais:={}, aHeadTotais:={}, aColsTotais:={}, aColsLbx1:={}
PRIVATE aFieldImpostos:={}, aHeadImpostos:= {}, aColsImpostos:={}, aColsLbx2:={}
PRIVATE aFieldLivros:={}, aHeadLivros:= {}, aColsLivros:={}, aColsLbx3:={}
PRIVATE oLbx1, oLbx2, oLbx3
PRIVATE aLivro:={}, lDesc:=.F.
PRIVATE aImposEIC := {}

dbSelectArea(cAlias)
dbSetOrder(1)
dbSeek(xFilial()+cSeek)
nRegSD1 := Recno()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do aHeader e aCols                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aHeader	:= {}
PRIVATE aCols 	:= {}
cAlias1		:= "SD1"
cWhile		:= "SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA"
cSeek1		:= xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA
FillGetDados(nOpcx,cAlias1,1,cSeek1,{|| &cWhile },{|| IIf(cD1ESP # SD1->D1_ESPECIE,.F.,.T.) },/*aNoFields*/,/*aYesFields*/,/*lOnlyYes*/,/*cQuery*/,/*bMontCols*/)

While !Eof() .And. D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA == xFilial("SD1")+cSeek
	If cD1Esp	==	SD1->D1_ESPECIE //Bruno 01-10-99
      SoftLock("SD1")
      Aadd(aRegLock,{"SD1",Recno()})

      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Locar todos os registros pertinentes a cada item da NF       ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If !Empty(SD1->D1_PEDIDO+SD1->D1_ITEMPC)
            dbSelectArea("SC7")
            dbSetOrder(1)
            dbSeek(xFilial()+SD1->D1_PEDIDO+SD1->D1_ITEMPC)
            If Found()
                  SoftLock("SC7")
                  Aadd(aRegLock,{"SC7",Recno()})
            Endif
      Endif

      // Transferencia para CQ
      dbSelectArea("SD7")
      dbSetOrder(1)
      dbSeek(xFilial()+SD1->D1_NUMCQ+SD1->D1_COD+SD1->D1_LOCAL)
      While !Eof() .And.      xFilial()+SD1->D1_NUMCQ+SD1->D1_COD+SD1->D1_LOCAL == ;
                  D7_FILIAL+D7_NUMERO+D7_PRODUTO+D7_LOCAL

            If D7_NUMLOTE == SD1->D1_NUMLOTE
                  SoftLock("SD7")
                  Aadd(aRegLock,{"SD7",Recno()})

                  // Movimentacoes Internas
                  dbSelectArea("SD3")
                  dbSetOrder(2)
                  dbSeek(xFilial()+SD7->D7_NUMERO+SD7->D7_PRODUTO)
                  While !Eof() .And. xFilial()+SD7->D7_NUMERO+SD7->D7_PRODUTO == ;
                              D3_FILIAL+D3_DOC+D3_COD
                        SoftLock("SD3")
                        Aadd(aRegLock,{"SD3",Recno()})
                        dbSkip()
                  End
            EndIf
            dbSelectArea("SD7")
            dbSkip()
      End

      // Rastreabilidade
      If Rastro(SD1->D1_COD)
            // Saldo por Lote
            dbSelectArea("SB8")
            If Rastro(SD1->D1_COD,"S")
                  dbSetOrder(2)
                  If dbSeek(xFilial()+SD1->D1_NUMLOTE+SD1->D1_LOTECTL+SD1->D1_COD+SD1->D1_LOCAL)
                        SoftLock("SB8")
                        Aadd(aRegLock,{"SB8",Recno()})
                  EndIf
            Else
                  SD5->(dbSetOrder(3))
                  SD5->(dbSeek(xFilial("SD5")+SD1->D1_NUMSEQ+SD1->D1_COD+SD1->D1_LOCAL))
                  dbSetOrder(3)
                  cChave := xFilial("SB8")+SD1->D1_COD+SD1->D1_LOCAL+SD5->D5_LOTECTL
                  cCompara:="B8_FILIAL+B8_PRODUTO+B8_LOCAL+B8_LOTECTL"
                  dbSeek(cChave)
                  Do While !Eof() .And. cChave == &(cCompara)
                        SoftLock("SB8")
                        Aadd(aRegLock,{"SB8",Recno()})
                        dbSkip()
                  EndDo
            EndIf
            // Requisicao por Lote
            dbSelectArea("SD5")
            dbSeek(xFilial()+SD1->D1_NUMSEQ+SD1->D1_COD+SD1->D1_LOCAL+SD1->D1_LOTECTL+IF(Rastro(SD1->D1_COD,"S"),SD1->D1_NUMLOTE,""))
            While !Eof() .And. xFilial()+SD1->D1_NUMSEQ+SD1->D1_COD+SD1->D1_LOCAL+SD1->D1_LOTECTL+IF(Rastro(SD1->D1_COD,"S"),SD1->D1_NUMLOTE,"") == D5_FILIAL+D5_NUMSEQ+D5_PRODUTO+D5_LOCAL+D5_LOTECTL+IF(Rastro(SD1->D1_COD,"S"),D5_NUMLOTE,"")
                  SoftLock("SD5")
                  Aadd(aRegLock,{"SD5",Recno()})
                  dbSkip()
            EndDo
      EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se algum produto ja foi distribuido                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea('SDA')
		dbSetOrder(1)
		If !lExit .And. dbSeek(xFilial()+SD1->D1_COD+SD1->D1_LOCAL+SD1->D1_NUMSEQ+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA)
			If !(SDA->DA_QTDORI == SDA->DA_SALDO)
				HELP(" ",1,"SDAJADISTR")
				lExit := .T.
			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se exsite alguma OP encerrada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    If !Empty(SD2->D2_OP) .and. Empty(SD2->D2_REMITO)
    		aAreaAtu:=GetArea()
	    	dbSelectArea("SC2")
	    	dbSetOrder(1)
	    	If dbSeek(xFilial("SC2")+SD2->D2_OP)
	    		If SC2->C2_QUANT <= SC2->C2_QUJE
	    			MSGStop(OemToAnsi(STR0100) + SD2->D2_OP,OemToAnsi(STR0071)) //  "Hay una orden de producion cerrada para esta factura. Cancele la producion de la OP. :" ## Atencion
					lExit := .T.
				EndIf
			EndIf
			RestArea(aAreaAtu)
		EndIf			


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o Servico do WMS.                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lExit
		   If !LocIntDCF('SD1',.F.)
				lExit := .T.
			EndIF
		EndIf
      dbSelectArea("SA5")
      dbSetOrder(1)
      dbSeek(xFilial()+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_COD)
      If Found()
            SoftLock("SA5")
            Aadd(aRegLock,{"SA5",Recno()})
      Endif

      aInfoIRRF := {}

      dbSelectArea("SE2")
      dbSetOrder(1)
      dbSeek( xFilial()+SD1->D1_SERIE+SD1->D1_DOC )
      IF cPaisLoc <> "BRA"  // 12/05/99 Jose Luis
         While !Eof() .And. xFilial()+SD1->D1_SERIE+SD1->D1_DOC == E2_FILIAL+E2_PREFIXO+E2_NUM
            If SD1->D1_FORNECE+SD1->D1_LOJA == E2_FORNECE+E2_LOJA .And. Alltrim(E2_TIPO) == Alltrim(cEspecie)
                  SoftLock("SE2")
                  Aadd(aRegLock,{"SE2",Recno()})
					If (SE2->E2_PARCIR # " ")
                     AAdd( aInfoIRRF,{ SE2->E2_PREFIXO,;
                              SE2->E2_NUM,;
                              SE2->E2_PARCIR,;
						PadR( "TX",Len( SE2->E2_TIPO ))} )
                  EndIf
            Endif
            dbSkip()
         EndDo
      Else
         While !Eof() .And. xFilial()+SD1->D1_SERIE+SD1->D1_DOC == E2_FILIAL+E2_PREFIXO+E2_NUM
            If SD1->D1_FORNECE+SD1->D1_LOJA == E2_FORNECE+E2_LOJA .And. Alltrim(E2_TIPO) ==Alltrim( MVNOTAFIS )
                  SoftLock("SE2")
                  Aadd(aRegLock,{"SE2",Recno()})
                  If (SE2->E2_IRRF # 0)

                        AAdd( aInfoIRRF,{ SE2->E2_PREFIXO,;
                              SE2->E2_NUM,;
                              SE2->E2_PARCIR,;
                              PadR( "TX",Len( SE2->E2_TIPO ) ),;
                              PadR( cMVUniao,Len( SE2->E2_FORNECE ) ),;
                              "00" } )
                  EndIf
            Endif
            dbSkip()
         EndDo
      Endif
      For nAux01 := 1 To Len( aInfoIRRF )
            If cPaisLoc<>"BRA"
				If DbSeek( xFilial( "SE2" )+aInfoIRRF[ nAux01,1 ];
					+aInfoIRRF[ nAux01,2 ];
					+aInfoIRRF[ nAux01,3 ];
					+aInfoIRRF[ nAux01,4 ],.F. )
                	SoftLock( "SE2" )
					AAdd( aRegLock,{ "SE2",Recno() } )
	            Endif
			else
				If DbSeek( xFilial( "SE2" )+aInfoIRRF[ nAux01,1 ];
					+aInfoIRRF[ nAux01,2 ];
					+aInfoIRRF[ nAux01,3 ];
					+aInfoIRRF[ nAux01,4 ];
					+aInfoIRRF[ nAux01,5 ];
					+aInfoIRRF[ nAux01,6 ],.F. )
					SoftLock( "SE2" )
					AAdd( aRegLock,{ "SE2",Recno() } )
	            Endif
            EndIf
      Next

	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Verifica a existencia do CIAP                                ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If ( !Empty(SD1->D1_CODCIAP ) )
            dbSelectArea("SF9")
            dbSetOrder(1)
            If ( dbSeek(xFilial("SF9")+SD1->D1_CODCIAP) )
                  If ( SF9->F9_ICMIMOB != 0 .Or. SF9->F9_BXICMS != 0 .Or. SF9->F9_MOTIVO != " ")
                        Help(" ",1,"A100CIAPDE")
                        dbSelectArea(cAlias)
                        dbGoto(nReg)
					If IntePms()
						Set Key VK_F10 To
					EndIf
                        Return(.F.)
                  EndIf
            EndIf
      EndIf
	EnDif
	dbSelectArea(cAlias)
	dbSkip()
End
dbGoto(nRegSD1)

/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso nao ache nenhum item , abandona rotina.         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nCnt == 0
      dbSetOrder(1)
      Set Key VK_F12 To FAtiva()
	If IntePms()
		Set Key VK_F10 To
	EndIf
      Return .T.
EndIf
*/
dbGoto(nRegSD1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se algum produto est  sendo inventariado.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( nPosLocal > 0 .and. nPosCod > 0 )
	For zi:=1 to Len(aCols)
		If BlqInvent(aCols[zi,nPosCod],aCols[zi,nPosLocal])
			Help(" ",1,"BLQINVENT",,aCols[zi,nPosCod]+" Dep. : "+aCols[zi,nPosLocal],1,11)
			lExit:=.T.
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Analisa se o tipo do armazem permite a movimentacao |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lExit .And. AvalBlqLoc(aCols[zi,nPosCod],aCols[zi,nPosLocal],aCols[zi,nPosTes])
	 		lExit := .T.
		EndIf
	Next i
EndIf
If lExit
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Restaura a integridade da janela. Nao Processar a Exclusao.  ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      dbSelectArea(cAlias)
      dbGoto(nReg)
      Set Key VK_F12 To FAtiva()
	If IntePms()
		Set Key VK_F10 To
	EndIf
      Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as perguntas selecionadas                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 - Se mostra e permite alterar lancamentos contabeis ³
//³ mv_par02 - Se deve aglutinar os lancamentos contabeis        ³
//³ mv_par03 - Se deve verificar o arquivo de cotacoes           ³
//³ mv_par04 - Se deve aplicacar o reajuste                      ³
//³ mv_par05 - Incluir na Amarracao ProdxFornecedor              ³
//³ mv_par06 - Lancto Contabil On-Line                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte("MTA101",.F.)
lDigita  := IIF(mv_par01==1,.T.,.F.)
lAglutina:= IIF(mv_par02==1,.T.,.F.)
lReajuste:= IIF(mv_par04==1,.T.,.F.)
lAmarra  := IIF(mv_par05==1,.T.,.F.)
lGeraLanc:= IIF(mv_par06==1,.T.,.F.)
//lAjustCom:= IIF(mv_par07==1,.T.,.F.)
lConsLoja:= IIF(mv_par07==1,.T.,.F.)
IsTriangular((mv_par08==1))


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega array com as moedas ativs para o Combo.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX   := 1  To MoedFin()
   If(!(Empty(GetMV("MV_MOEDA"+Alltrim(STR(nX))))))
      AAdd(aMoeda,GetMV("MV_MOEDA"+Alltrim(STR(nX))))
   Else
      Exit
   Endif
Next

If SF1->F1_MOEDA <> 0 .And.  SF1->F1_MOEDA <= Len(aMoeda)
   nTaxa    := SF1->F1_TXMOEDA
   cMoeda   := aMoeda[SF1->F1_MOEDA]
   nMoedaNF := SF1->F1_MOEDA
ElseIf SF1->F1_MOEDA == 0
   nMoedaNF := SF1->F1_MOEDA
   nTaxa    := 1
   cMoeda   := aMoeda[1]
Else
   Help(" ",1,"NoMoeda")
Endif

nopca := 0
//trata exibicao dos dados do fornecedor (ou cliente, se for tipo beneficiamento)
If SF1->F1_TIPO <> "B"
	SA2->(DbSetOrder(1))
	SA2->( dbSeek(xFilial("SA2")+cA100for+cLoja) )
	
	cNombrePrv := SA2->A2_NOME
	SX3->(DbSetOrder(2))
	SX3->(DbSeek("A2_CGC"))
	cRodape	:=	TRIM(SX3->(X3Titulo())) +" : "+  SA2->A2_CGC
	If !Empty(Alltrim(SA2->A2_TEL))
		cRodape +=  "  " + STR0075 + Alltrim(SA2->A2_TEL)   //"TEL.:"
	Endif
	
	If !Empty(Alltrim(SA2->A2_FAX))
		cRodape +=  "  " + STR0076 + Alltrim(SA2->A2_TEL)   //"FAX :"
	Endif
	
	If !Empty(Alltrim(SA2->A2_CONTATO))
		cRodape += "  "+STR0077 + SA2->A2_CONTATO // "Contacto :"
	Endif
Else
	SA1->(DbSetOrder(1))
	SA1->( dbSeek(xFilial("SA1")+cA100for+cLoja) )
	
	cNombrePrv := SA1->A1_NOME
	SX3->(DbSetOrder(2))
	SX3->(DbSeek("A1_CGC"))
	cRodape	:=	TRIM(SX3->(X3Titulo())) +" : "+  SA1->A1_CGC
	If !Empty(Alltrim(SA1->A1_TEL))
		cRodape +=  "  " + STR0075 + Alltrim(SA1->A1_TEL)   //"TEL.:"
	Endif
	
	If !Empty(Alltrim(SA1->A1_FAX))
		cRodape +=  "  " + STR0076 + Alltrim(SA1->A1_TEL)   //"FAX :"
	Endif
	
	If !Empty(Alltrim(SA1->A1_CONTATO))
		cRodape += "  "+STR0077 + SA1->A1_CONTATO // "Contacto :"
	Endif
EndIf	
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a Empresa utilizar C lculo do Impostos Variaveis ³
//³ (MercoSul)                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄLucasÄÄÄÄÙ
A100GetIpXTes(@aLivro,cD1Esp)

AADD(aPages,"HEADER")
AADD(aPages,"DETAIL")
AADD(aPages,"TRAIL")

AADD(aTitles,OemToAnsi(STR0040))
AADD(aTitles,OemToAnsi(STR0041))
AADD(aTitles,OemToAnsi(STR0042))

A100WHeader(nOpc,.T.,.F.,.F.)
A100WHeader(nOpc,.F.,.T.,.F.)
A100WHeader(nOpc,.F.,.F.,.T.,@aLivro)
oBrowse	:=	GetMBrowse()
Setapilha()
DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0010) From 9,0 To 37.7,80 OF oBrowse       //"Nota de Entrada de Mercadorias"

@ 11, 005 TO 60, 309 LABEL "" OF oDlg  PIXEL

@ 16, 010 SAY OemtoAnsi(STR0017) SIZE 40, 7 OF oDlg PIXEL         //"Fornecedor"

@ 16, 036 MSGET cA100For          SIZE 25, 10 OF oDlg PIXEL WHEN (.F.)
@ 16, 066 MSGET cLoja             SIZE 14, 10 OF oDlg PIXEL WHEN (.F.)

@ 16, 085 SAY cNombrePrv         SIZE 145,14 OF oDlg PIXEL;
FONT oFnt COLOR CLR_HBLUE

@ 16, 250 SAY OemtoAnsi(STR0015) SIZE 16,7 OF oDlg PIXEL          //"Data"
@ 16, 270 MSGET dDEmissao       SIZE 32,10 OF oDlg PIXEL WHEN (.F.)

@ 31, 010 SAY OemtoAnsi(STR0013) SIZE 40, 7 OF oDlg PIXEL         //"Nota Fiscal"

If cPaisLoc == "ARG"
	@ 31, 036 MSGET cNFiscal        SIZE 45,10 OF oDlg PIXEL PICTURE "@R 9999-99999999";
	WHEN (.F.)
ElseIf cPaisLoc $ "COL|POR|EUA"  // Localizacao Colombia
	@ 31, 036 MSGET cNFiscal        SIZE 45,10 OF oDlg PIXEL WHEN (.F.)
Else
	@ 31, 036 MSGET cNFiscal        SIZE 35,10 OF oDlg PIXEL WHEN (.F.)
Endif

If !(cPaisLoc $"COL|MEX")
	@ 31, 089 SAY OemtoAnsi(STR0014)SIZE 15,7 OF oDlg PIXEL           //"S‚rie"
	@ 31, 102 MSGET cSerie          SIZE 6,10 OF oDlg PIXEL WHEN (.F.)
Endif

If lIntegracao
	If SF1->F1_IMPORT == "S"
		@ 31,125 SAY OemtoAnsi(STR0018) SIZE 40, 7 OF oDlg PIXEL          //"Conhecimento :"
		@ 31,170 MSGET cConhecNBM     SIZE 40, 10 OF oDlg PIXEL WHEN (.F.)
	Endif
Endif

@ 31, 127 SAY OemtoAnsi(STR0049) SIZE 50,7 OF oDlg PIXEL
@ 31, 151 MSGET cModalidad SIZE 30,10 OF oDlg PIXEL WHEN (.F.)

@ 31, 200 SAY OemtoAnsi(STR0011) SIZE 50,7 OF oDlg PIXEL          //"Tipo"
@ 31, 214 MSGET cEspecie         SIZE 10,10 OF oDlg PIXEL   WHEN (.F.)

@ 31, 250 SAY OemtoAnsi(STR0053) SIZE 25, 07 OF oDlg PIXEL         //"Data"
@ 31, 270 MSGET dDigit           SIZE 32, 10 OF oDlg PIXEL	WHEN (.F.)

@ 46,	010 SAY OemtoAnsi(STR0052) SIZE 22, 07 OF oDlg PIXEL         //"Moeda"
@ 46,	036 COMBOBOX oCBX VAR cMoeda ITEMS aMoeda  SIZE 50,50 OF oDlg PIXEL When .F.

@ 46,	089 SAY OemtoAnsi(STR0087) SIZE 18, 07 OF oDlg PIXEL         //"Tasa"
@ 46, 102 MSGET nTaxa  OF oDlg Picture PesqPict("SM2","M2_MOEDA1") PIXEL  When .F. //SIZE 32, 10

If cPaisLoc == "CHI"
	@ 46, 215 SAY OemtoAnsi(STR0097) SIZE 50,7 OF oDlg PIXEL          //"Nro Correlativo"
	@ 46, 258 MSGET cSeqOficNFE         SIZE 32,10 OF oDlg PIXEL WHEN (.F.)
EndIf

@ 137, 005 TO 159, 215 LABEL "" OF oDlg  PIXEL
@ 137, 218 TO 159, 309 LABEL "" OF oDlg  PIXEL

@ 141,010 SAY cRodape SIZE 200,14 OF oDlg PIXEL FONT oFnt2

@ 141,221 SAY OemtoAnsi(STR0023) SIZE 45,7 OF oDlg PIXEL  FONT oFnt2              //'Total da Nota'

@ 147,219 SAY nTotNot PICTURE PesqPict("SF1","F1_VALBRUT",18,(oCbx:nAt)) SIZE 88,08 OF oDlg RIGHT PIXEL FONT oFnt1 COLOR CLR_RED

oGet := MSGetDados():New(62,5,135,310,nOpcx,"A100LinOk","A100TudOk","",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder para o rodape ( Totais, Impostos e Livro).             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFolder := TFolder():New(12.5,.7,aTitles, aPages,oDlg,,,, .F., .F.,305,52,)
For i:= 1 to Len(oFolder:aDialogs)
	oFolder:aDialogs[i]:oFont := oDlg:oFont
Next
oFolder:aPrompts[1] := OemToAnsi(STR0040)
oFolder:aPrompts[2] := OemToAnsi(STR0041)
oFolder:aPrompts[3] := OemToAnsi(STR0042)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ListBox para exibicao e alteracao dos valores de Totais.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oLbx1 := TWBrowse():New( .2, .4, 300, 36,,aFieldTotais,{57,57,57,57,57}, oFolder:aDialogs[1],,,,,,,,,,,, .F.,, .T.,, .F.,,, )
oLbx1:SetArray(aColsTotais)
oLbx1:bLine:={ || A100bLine(1,oLbx1,oLbx2,oLbx3) }
oLbx1:lAutoEdit:=.F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ListBox para exibicao e alteracao dos valores dos Impostos.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oLbx2 := TWBrowse():New( .2, .4, 300, 36,,aFieldImpostos,{33,120,57,57,57}, oFolder:aDialogs[2],,,,,,,,,,,, .F.,, .T.,, .F.,,, )
oLbx2:SetArray(aColsImpostos)
oLbx2:bLine:={ || A100bLine(2,oLbx1,oLbx2,oLbx3) }
oLbx2:lAutoEdit:=.F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ListBox para exibicao do Livro Fiscal.                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oLbx3 := TWBrowse():New( .2, .4, 300, 36,,aFieldLivros,aColsLbx3, oFolder:aDialogs[3],,,,,,,,,,,, .F.,, .T.,, .F.,,, )
oLbx3:SetArray(aColsLivros)
oLbx3:bLine:={ || A100bLine(3,oLbx1,oLbx2,oLbx3) }
oLbx3:lAutoEdit:=.F.
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpca:=1,oDlg:End()},{||oDlg:End()},,aButVisual) CENTERED
SetaPilha()
RELEASE OBJECTS oFolder

If nOpcA == 1
	  If lIntegracao
	    If SF1->F1_IMPORT == "S"
			If CloseOpen({"SC5","SC6"},{"SWN","SW6","SWD"})
				dbSelectArea(cAlias)
				dbGoto(nReg)
				If IntePms()
					Set Key VK_F10 To
				EndIf
				Return
			Endif
		Endif
	  Endif
      lmat115:=.T.
      lmat118:=.T.
      If A100Lote()
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Restaura a integridade da janela. Nao Processar a Exclusao.  ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            dbSelectArea(cAlias)
            dbGoTo( nReg )
		If IntePms()
			Set Key VK_F10 To
		EndIf
            Return .F.
      Endif

      dbSelectArea("SF1")    // cabecalho das notas de entrada
      dbSeek(xFilial()+cSeek)
      Do While Alltrim(SF1->F1_ESPECIE)<>Alltrim(cD1Esp) .And. !EOF() //Bruno 01-10-99
			DbSkip()
		Enddo
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Verifica a existencia de lanc. no contas a Pagar             ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      IF cPaisLoc	<> "BRA"
			cPref	:=	SD1->D1_SERIE
		Else
         cPref:=&(GetMV("mv_2dupref"))
		Endif
      cPref+=Space(Len(SE2->E2_PREFIXO) - Len(cPref))
      dbSelectArea("SE2")
      dbSetOrder(1)
      dbSeek( xFilial()+cPref+cNFiscal )
      While !Eof() .And. xFilial()+cPref+cNFiscal == E2_FILIAL+E2_PREFIXO+E2_NUM
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Posicionar no Titulo referente ao Fornecedor, Loja.          ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF cPaisLoc <> "BRA"  // 12/05/99 Jose Luis
               IF E2_FORNECE+E2_LOJA+Alltrim(E2_TIPO) # SF1->F1_FORNECE+SF1->F1_LOJA+Alltrim(cEspecie)
                  dbSkip()
                  Loop
               Endif
		Else
               IF E2_FORNECE+E2_LOJA+Alltrim(E2_TIPO) # SF1->F1_FORNECE+SF1->F1_LOJA+MVNOTAFIS
                  dbSkip()
                  Loop
               Endif

		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de Entrada para verificar SE2  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		
		If (ExistBlock("MT101E2"))
			ExecBlock("MT101E2",.F.,.F.)
		EndIf

            If SE2->E2_SALDO # SE2->E2_VALOR
                  HELP(" ",1,"A100FINBX")
                  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                  //³ Restaura a integridade da janela. Nao Processar a Exclusao.  ³
                  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                  dbSelectArea(cAlias)
                  dbGoto(nReg)
			If IntePms()
				Set Key VK_F10 To
			EndIf
                  Return .F.
            ElseIf !Empty(SE2->E2_NUMBOR)
                  Help(" ",1,"A100JABOR",,SE2->E2_NUMBOR,02,25)
                  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                  //³ Restaura a integridade da janela. Nao Processar a Exclusao.  ³
                  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                  dbSelectArea(cAlias)
                  dbGoto(nReg)
			If IntePms()
				Set Key VK_F10 To
			EndIf
                  Return .F.
            Endif
            dbSkip()
      End

	/*
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Verifica a existencia de  Titulo de Credito Cliente     ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If cTipo == "D"                // Devolucao de Venda
            dbSelectArea("SE1")
            dbSetOrder(2)
            dbSeek(xFilial()+ca100For+cLoja+cPref+cNFiscal)
            While !Eof() .And. xFilial()+ca100For+cLoja+cPref+cNFiscal+Alltrim(cD1Esp) ==; //Bruno 01-10-99
                        E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+Alltrim(E1_TIPO)

                  If !(SE1->E1_TIPO $ MV_CRNEG)
                        dbSelectArea("SE1")
                        dbSkip()
                  Else
                        If E1_SALDO != E1_VALOR
                              HELP(" ",1,"A100FINBX")
                              //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                              //³ Restaura a integridade da janela. Nao Processar a Exclusao.  ³
                              //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                              dbSelectArea(cAlias)
                              dbGoto(nReg)
                              Return .F.
                        EndIf
                        Exit
                  EndIf
            End
      Endif
  */
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Verifica a existencia de Poder de Terceiro       ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      dbSelectArea("SD1")
      dbSeek(xFilial()+cNFiscal+cSerie+ca100For+cLoja)
      While !Eof() .And. D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA ==;
                  xFilial()+cNFiscal+cSerie+ca100For+cLoja

         If cD1ESP  # D1_ESPECIE  //Bruno 01-10-99
            DbSkip()
            Loop
         Endif

         If D1_QTDEDEV # 0 .Or. D1_VALDEV # 0
               Help(" ",1,"NAOEXCL")
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //³ Restaura a integridade da janela. Nao Processar a Exclusao.  ³
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               dbSelectArea(cAlias)
               dbGoto(nReg)
			If IntePms()
				Set Key VK_F10 To
			EndIf
               Return .F.
         EndIf

         If Empty( SD1->D1_REMITO)   // somente quando nÆo utiliza Remito
            dbSelectArea("SD7")
            dbSetOrder(1)
            dbSeek( xFilial()+SD1->D1_NUMCQ+SD1->D1_COD+SD1->D1_LOCAL )
            While !Eof() .And. D7_FILIAL+D7_NUMERO+D7_PRODUTO+D7_LOCAL ==;
                        xFilial()+SD1->D1_NUMCQ+SD1->D1_COD+SD1->D1_LOCAL

                  If SD7->D7_TIPO == 0
                        aQtd[1] := SD7->D7_SALDO            // Original
                  ElseIf SD7->D7_TIPO == 1
                        aQtd[2] += SD7->D7_QTDE             // Liberada
                  ElseIf SD7->D7_TIPO == 2
                        aQtd[3] += SD7->D7_QTDE             // Rejeitada
                  ElseIf SD7->D7_TIPO == 6
                        aQtd[4] += SD7->D7_QTDE             // Estorno Liberacao
                  ElseIf SD7->D7_TIPO == 7
                        aQtd[5] += SD7->D7_QTDE             // Estorno Rejeicao
                  EndIf
                  dbSkip()
            End

            aQtd[6] := aQtd[1] - aQtd[2] - aQtd[3] + aQtd[4] + aQtd[5]        // Saldo

            If ( aQtd[1] # aQtd[6] ) .And. !lImpFrete
                  Help(" ",1,"A100CQ")
                  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                  //³ Restaura a integridade da janela. Nao Processar a Exclusao.  ³
                  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                  dbSelectArea(cAlias)
                  dbGoto(nReg)
				If IntePms()
					Set Key VK_F10 To
				EndIf
                  Return .F.
            EndIf

            dbSelectArea("SF4")
            dbSeek(xFilial()+SD1->D1_TES)
            If Found() .and. SF4->F4_PODER3 == 'R'
                  dbSelectArea("SB6")
                  dbSetOrder(3)
                  dbGotop()
                  If dbSeek(xFilial()+SD1->D1_IDENTB6+SD1->D1_COD+"R",.F.)
                        nQtPD3 := B6_QUANT
                        nSaldo := B6_SALDO
                        IF nSaldo # nQtPd3
                              Help(" ",1,"A520NPODER")
                              //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                              //³ Restaura a integridade da janela. Nao Processar a Exclusao.  ³
                              //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                              dbSelectArea(cAlias)
                              dbGoto(nReg)
						If IntePms()
							Set Key VK_F10 To
						EndIf
                              Return .F.
                        Endif
                        Exit
                  Endif
            Endif

         EndIf
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Atualiza SCM.                                    ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         DbSelectArea("SCM")
         DbSetOrder(4)
         DbSeek(xFilial("SCM")+SD1->D1_REMITO+SD1->D1_ITEMREM+SD1->D1_FORNECE)
         While !EOF().And.  CM_FILIAL    +     CM_FORNECE+     CM_REMITO+     CM_ITEM;
                        == xFilial("SCM")+SD1->D1_FORNECE +SD1->D1_REMITO+SD1->D1_ITEMREM
			If CM_NFISCAL + CM_SERIENF + CM_PRODUTO == SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_COD
               RecLock("SCM",.F.)
               Replace CM_NFISCAL With Space(Len(CM_NFISCAL))
				Replace CM_SERIENF		With Space(Len(CM_SERIENF))		
				If cPaisLoc <> "CHI"
					Replace CM_QTDACLA With CM_QTDACLA + SD1->D1_QUANT
    			Endif
               MsUnlock()
               Exit
            Endif
            dbSkip()
         Enddo

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Deleta a Integracao com o Ativo Fixo                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ( !Empty(SD1->D1_CBASEAF) )                     
			dbSelectArea("SN1")
			dbSetOrder(1)
			dbSeek(xFilial("SN1")+SD1->D1_CBASEAF)
   			If Af010VldDel("SN3",.T.)
				Af010DelAtu("SN3")
			EndIf
		Endif

         dbSelectArea("SD1")
         dbSkip()
      End
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Verifica a existencia de lanc. Padronizados p/ Compras       ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      lLancPad55:=VerPadrao("655")    // Debito de Estoque ou Debito de Despesas para exclusao
      lLancPad65:=VerPadrao("665")    // Credito de Forn. / Debito de IPI / Debito de ICMS para exclusao
      lLancPad95:=VerPadrao("955")    // Lancamento de Importacao

      If Empty(SF1->F1_DTLANC) .Or. !lGeraLanc
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Nao Gerar os lancamento Contabeis On-Line           ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            lLancPad55:=.F.
            lLancPad65:=.F.
            lLancPad95:=.F.
      Endif

      If (lLancPad55.Or.lLancPad65) .And. (!__TTSInUse .Or. cPaisLoc == "PTG")
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Posiciona numero do Lote para Lancamentos do Compras         ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            dbSelectArea("SX5")
            dbSeek(xFilial()+"09COM")
            cLoteCom:=IIF(Found(),Trim(X5_DESCRI),"COM ")
            nHdlPrv:=HeadProva(cLoteCom,"MATA100",Subs(cUsuario,7,6),@cArquivo)
            If nHdlPrv <= 0
                  // Nao foi possivel criar o arquivo contra prova para esta nota,
                  // para tal devera' ser utilizada a rotina de Lancto Off-Line.
                  HELP(" ",1,"A100NOPRV")
            Endif
      Endif

      Begin Transaction

            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Registro de cancelamento no Livro Fiscal                ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            dbSelectArea("SF3")
            dbSetOrder(4)
            cSeek1:=(SF1->F1_FORNECE+SF1->F1_LOJA+SF1->F1_DOC+SF1->F1_SERIE)
            dbSeek(xFilial()+cSeek1)
            // Deletar todos os registros no livro pois foi um lancamento errado.
            While !Eof() .And. xFilial()+cSeek1 == (F3_FILIAL+F3_CLIEFOR+F3_LOJA+F3_NFISCAL+F3_SERIE)
				If ALLTRIM(cEspecie)==ALLTRIM(F3_ESPECIE).And.F3_TIPOMOV=="C" //Bruno 01-10-99
					RecLock("SF3",.F.)
					If Empty(F3_DTCANC)
						Replace  F3_DTCANC   With dDataBase
					Else
					    DbDelete()
					Endif	
					MsUnLock()
				Endif
                dbSkip()
            End

//            cPref:=&(GetMV("mv_2dupref"))
//            cPref+=Space(Len(SE2->E2_PREFIXO) - Len(cPref))
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Gera lancamento Contab. a nivel de total         ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            If lLancPad65
                  nTotal+=DetProva(nHdlPrv,"665","MATA100",cLoteCom,@nLinha)
            Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Cancela,no caso de Devolucao o Titulo de Credito Cliente³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            If cTipo == "D"                // Devolucao de Venda
					dbSelectArea("SE1")
               dbSetOrder(2)
               dbSeek(xFilial()+ca100For+cLoja+cPref+cNFiscal)
               While !Eof() .And. xFilial()+ca100For+cLoja+cPref+cNFiscal+Alltrim(cD1Esp) ==;
											E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+Alltrim(E1_TIPO)  //Bruno 01-10-99
						If !(E1_TIPO $ MV_CRNEG)
							dbSelectArea("SE1")
                     dbSkip()
						Else
                     dbSelectArea("SA1")
                     dbSetOrder(1)
                     dbSeek(xFilial()+SE1->E1_CLIENTE+SE1->E1_LOJA)
							If Found()
					AtuSalDup("+",SE1->E1_VALOR,SE1->E1_MOEDA,SE1->E1_TIPO,IIf(SE1->E1_MOEDA==nMoedaNF,nTaxa,0),SE1->E1_EMISSAO)
								dbSelectArea("SE1")
							Endif
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Estorna os valores comissionados pela NCC                              ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							Fa440DeleE("MATA100")
							RecLock("SE1",.F.,.T.)
							dbDelete()
							dbSelectArea("SX2")    // atualiza numero de deletados no SX2
							dbSeek("SE1")
							RecLock("SX2",.F.)
							Replace x2_delet With x2_delet+1
							Exit
                  EndIf
               EndDo
            Endif
            RecLock("SF1",.F.,.t.)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Integracao com o ACD - Faz ajuste do CB0 apos a exclusao da Nota - Somente Protheus 	   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If SuperGetMV("MV_INTACD",.F.,"0") == "1"
					CBSF1100E()				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-Ä¿
				//³ Pontos de Entrada 											 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÄÙ
	            ElseIf lSF1100ET
					ExecTemplate("SF1100E",.f.,.f.)
    	        Endif

        	    IF lSF1100E
					ExecBlock("SF1100E",.f.,.f.)
            	Endif

				dbDelete()

            dbSelectArea("Sx2")    // atualiza numero de deletados no SX2
            dbSeek("SF1")
            RecLock("SX2",.F.)
            Replace x2_delet With x2_delet+1

            dbSelectArea(cAlias)   // itens das notas de entrada
            dbSeek(xFilial()+cSeek)
            nCnt := 0
            While !Eof() .And. D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA +cD1Esp == xFilial()+cSeek+cD1Esp //Bruno 01-10-99
                  nCnt++

                  IF !Empty(D1_PEDIDO+D1_ITEMPC) .And. Empty( SD1->D1_REMITO)
                        dbSelectArea("SC7")          // Atualiza Qtde entregue do Ped.
                        dbSetOrder(1)
                        dbSeek(xFilial()+SD1->D1_PEDIDO+SD1->D1_ITEMPC)
                        IF Found()
                              RecLock("SC7",.F.)
                              Replace C7_QUJE With (C7_QUJE - SD1->D1_QUANT)
                              Replace C7_ENCER with IIF(C7_QUANT-C7_QUJE>0," ","E")
                        Endif
                  Endif

                  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                  //³ Estornar este lancamento no arquivo de Resumo da DIPI ³
                  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                  aCampos:={ SD1->D1_CF,SD1->D1_COD,SD1->D1_TOTAL,0,nTotMerc,;
                        SD1->D1_TES,(nValFrete+nValDesp),SD1->D1_QUANT,;
                        SD1->D1_PESO,SD1->D1_DTDIGIT,SD1->D1_IPI,SD1->D1_VALIPI}

                  dbSelectArea("SF4")
                  dbSeek( xFilial()+SD1->D1_TES )

                  If F4_ESTOQUE != "N" .And. Empty( SD1->D1_REMITO)
                        dbSelectArea("SB2")
                        dbSeek(xFilial()+SD1->D1_COD+SD1->D1_LOCAL)
                        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                        //³ Elimina  lancto no SB6 (Poder de/em Terceiros)   ³
                        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                        dbSelectArea("SB6")
                        dbSetOrder(3)
                        dbGotop()
                        If dbSeek(xFilial()+SD1->D1_IDENTB6+SD1->D1_COD+"R",.F.)
                              If SF4->F4_PODER3=='R'
                                    RecLock("SB6",.F.,.T.)
                                    dbDelete()
                                    dbSelectArea("SB2")
                                    RecLock("SB2",.F.)
                                    Replace B2_QTNP With B2_QTNP-SD1->D1_QUANT
                              ElseIf SF4->F4_PODER3=='D'
                                    RecLock("SB2",.F.)
                                    Replace B2_QNPT With B2_QNPT+SD1->D1_QUANT
                                    RecLock("SB6",.F.)
                                    Replace B6_UENT   With cTod('  /  /  ')
                                    Replace B6_SALDO  With B6_SALDO + SD1->D1_QUANT
                                    If B6_SALDO <= 0
                                          Replace B6_ATEND With "S"
                                    Else
                                          Replace B6_ATEND With "N"
                                    Endif
                                    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                                    //³ Reposiciona ponteiro no primeiro registro        ³
                                    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                                    dbSeek(xFilial()+SD1->D1_IDENTB6+SD1->D1_COD,.F.)
                                    While !Eof() .And. B6_IDENT == SD1->D1_IDENTB6
                                          If SD1->D1_DOC+SD1->D1_SERIE == B6_DOC+B6_SERIE
                                                RecLock("SB6",.F.,.T.)
                                                dbDelete()
                                                Exit
                                          Endif
                                          dbSkip()
                                    End

                              Endif
                              MsUnlock()
                        Endif
                        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                        //³ Inverter o TES para que a funcao B2AtuComD1 entenda que ³
                        //³ este movimento deve retirar do estoque e nao adicionar  ³
                        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                        dbSelectArea(cAlias)
                        RecLock(cAlias,.F.)
                        Replace D1_TES With Str(IIF((Val(D1_TES)+500)>=1000,999,Val(D1_TES)+500),LEN(D1_TES))
                        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                        //³ Atualiza o saldo atual (VATU) com os dados do SD1     ³
                        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                        B2AtuComD1(nMultiplic,SD1->D1_SKIPLOT)
                        nResiduo := 0
                        If !Empty(SD1->D1_PEDIDO).And. Empty( SD1->D1_REMITO)
                              //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                              //³ Estorna o Residuo eliminado na Opcao de El. de Res.   ³
                              //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                              If !Empty(SC7->C7_RESIDUO)
                                    nResiduo := SC7->C7_QUANT - (SC7->C7_QUJE + SD1->D1_QUANT)
                                    RecLock("SC7",.F.)
                                    Replace C7_RESIDUO With " "
                              Endif
                              dbSelectArea("SB2")
                              Replace B2_SALPEDI With B2_SALPEDI + SD1->D1_QUANT + nResiduo
                              If cPaisLoc != "BRA"
				   				Replace B2_SALPED2 With B2_SALPED2 + SD1->D1_QTSEGUM 
							  Endif
                        EndIf
                  Endif


                  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                  //³ Estornar Poder Terceiro quando nao Afeta Estoque      ³
                  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                  If SF4->F4_ESTOQUE = "N"
                        dbSelectArea("SB6")
                        dbSetOrder(3)
                        dbGotop()
                        dbSeek(xFilial()+SD1->D1_IDENTB6+SD1->D1_COD+"R")
                        If SF4->F4_PODER3=='R'
                              dbSelectArea("SB2")
                              dbSeek(xFilial()+SD1->D1_COD+SD1->D1_LOCAL)
                              RecLock("SB2",.F.)
                              Replace B2_QTER With B2_QTER-SD1->D1_QUANT
                              RecLock("SB6",.F.,.T.)
                              dbDelete()
                        Elseif SF4->F4_PODER3=='D'
                              //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                              //³ Estorno de Devolucao de Beneficiamento                  ³
                              //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                              dbSelectArea("SB2")
                              dbSeek(xFilial()+SD1->D1_COD+SD1->D1_LOCAL)
                              RecLock("SB2",.F.)
                              Replace B2_QTER With B2_QTER+SD1->D1_QUANT

                              RecLock("SB6",.F.)
                              Replace B6_UENT   With cTod('  /  /  ')
                              Replace B6_SALDO  With B6_SALDO + SD1->D1_QUANT
                              If B6_SALDO <= 0
                                    Replace B6_ATEND With "S"
                              Else
                                    Replace B6_ATEND With "N"
                              Endif
                              //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                              //³ Reposiciona ponteiro no primeiro registro        ³
                              //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                              dbSeek(xFilial()+SD1->D1_IDENTB6+SD1->D1_COD,.F.)
                              While !Eof() .And. B6_IDENT == SD1->D1_IDENTB6
                                    If SD1->D1_DOC+SD1->D1_SERIE == B6_DOC+B6_SERIE
                                          RecLock("SB6",.F.,.T.)
                                          dbDelete()
                                          Exit
                                    Endif
                                    dbSkip()
                              End
                        Endif
                  Endif

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Estorna os arquivos de Gerenciamento de Projetos - 2:Estorno,3:Exclusao ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If IntePms()		// Integracao PMS
					PmsWriteNF(2,"SD1")
					PMsWriteNF(3,"SD1")
				EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estorna o Servico do WMS (DCF)                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		LocIntDCF('SD1',.T.)

		If Empty(SD1->D1_REMITO)
			// Atualiza os dados para o CQ
			LxA103AtuQuali(SD1->D1_COD, SD1->D1_DOC, SD1->D1_SERIE, SD1->D1_FORNECE, SD1->D1_LOJA, SD1->D1_ITEM, cTipo   ,.F.      ,2)				
    	EndIf
/* //----------------------------// Transferencia para CQ
                  dbSelectArea("SD7")
                  nOrdSD7 := IndexOrd()
                  nRecSD7 := RecNo()
                  If !lImpFrete
                        dbSetOrder(1)
                        dbSeek(xFilial()+SD1->D1_NUMCQ+SD1->D1_COD+SD1->D1_LOCAL)
                        While !Eof() .And. xFilial()+SD1->D1_NUMCQ+SD1->D1_COD+SD1->D1_LOCAL == ;
                                    D7_FILIAL+D7_NUMERO+D7_PRODUTO+D7_LOCAL

                              If D7_NUMLOTE == SD1->D1_NUMLOTE
                                    // Movimentacoes Internas
                                    dbSelectArea("SD3")
                                    nOrdSD3 := IndexOrd()
                                    nRecSD3 := RecNo()
                                    dbSetOrder(2)
                                    dbSeek(xFilial()+SD7->D7_NUMERO+SD7->D7_PRODUTO)
                                    While !Eof() .And. xFilial()+SD7->D7_NUMERO+SD7->D7_PRODUTO == ;
                                                D3_FILIAL+D3_DOC+D3_COD

                                          RecLock("SD3",.F.,.T.)
                                          dbDelete()
                                          dbSkip()
                                    End
                              EndIf

                              RecLock("SD7",.F.,.T.)
                              dbDelete()
                              dbSelectArea("SD7")
                              dbSkip()
                        End
                  Endif

                  If !Empty(nOrdSD3)
                        dbSelectArea("SD3")
                        dbSetOrder(nOrdSD3)
                        dbGoto(nRecSD3)
                  EndIf

                  If !Empty(nOrdSD7)
                        dbSelectArea("SD7")
                        dbSetOrder(nOrdSD7)
                        dbGoto(nRecSD7)
                  EndIf
//----------------------------------- */

                  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                  //³ Estornar este lancamento nos arquivos de Importacao³
                  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                  A100DelConhe()

                  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                  //³ Apagar Preco, Quant., Cond. Pgto e Data da Compra do    ³
                  //³ registro de ProdutoxFornecedores SA5.                   ³
                  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                  A100DelSA5(SD1->D1_COD,dDEmissao)

                  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                  //³ Estornar lancamento no arquivo SD3  (RE5)             ³
                  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                  If !Empty(SD1->D1_OP) .And. SF4->F4_ESTOQUE == "S"
                        A100EstRE5()
                  Endif

                  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                  //³ Gera lancamento Contab. a nivel de Itens         ³
                  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                  IF lLancPad55 .And. (!__TTSInUse .Or. cPaisLoc == "PTG")
                        nTotal+=DetProva(nHdlPrv,"655","MATA100",cLoteCom,@nLinha)
                  Endif

                  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                  //³ Grava manutencao no Arquivo de Comissoes         ³
                  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//                If cTipo == "D"
//                      If !Empty(SD1->D1_NFORI)
//                            A100Comis(SD1->D1_NFORI,SD1->D1_SERIORI,"E")
//                      EndIf
//                EndIf

                  If !Empty(SD1->D1_NFORI)
                        If cTipo == "D"
                              cSaveArea:= Alias()
                              nSaveOrd  := IndexOrd()
                              dbSelectArea("SD2")
                              dbSetOrder(3)
                              dbSeek(xFilial()+SD1->D1_NFORI+SD1->D1_SERIORI+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_COD)

                              While !Eof() .And. (xFilial()+SD1->D1_NFORI+SD1->D1_SERIORI+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_COD) == ;
                                          D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD

                                    If !Empty(SD1->D1_ITEMORI) .AND. SD1->D1_ITEMORI != D2_ITEM
                                       dbSkip()
                                       Loop
                                    Endif
                                    RecLock("SD2",.F.)
                                    Replace D2_QTDEDEV With IIf( D2_QTDEDEV - SD1->D1_QUANT > 0 , D2_QTDEDEV - SD1->D1_QUANT , 0 )
                                    Replace D2_VALDEV  With IIf( D2_VALDEV  - SD1->D1_TOTAL > 0 , D2_VALDEV  - SD1->D1_TOTAL , 0 )
                                    Exit
                              End
                              dbSelectArea(cSaveArea)
                              dbSetOrder(nSaveOrd)
                        Endif
                  Endif

                  dbSelectArea(cAlias)
                  RecLock(cAlias,.F.,.t.)
		   		   If GetNewPar("MV_NGMNTES","N") == "S"
							NGSD1100E()
                  Endif
				  
				  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-Ä¿
				  //³ Conforme situacao do parametro abaixo, integra com o SIGAGSP ³
				  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÄÙ
				  If lDclNew
						DCLSD1100E()
				  ElseIF lSD1100ET
				    	ExecTemplate("SD1100E",.f.,.f.)
				  Endif
				  
				  IF lSD1100E
				    	ExecBlock("SD1100E",.f.,.f.)
				  Endif       
				  
                  dbDelete()
                  MsUnlock()
                  dbSkip()

            End                         // While no SD1 (itens da N.F. Entrada)

            dbSelectArea("SX2")    // atualiza numero de deletados no SX2
            dbSeek(cAlias)
            RecLock("SX2",.F.)
            Replace x2_delet With x2_delet+nCnt

            If Rastro(SD1->D1_COD)
                  dbSeek("SB8")
                  RecLock("SX2")
                  Replace X2_DELET With X2_DELET + nCnt
            Endif
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Deleta as Duplicatas no arquivo SE2                  ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            dbSelectArea("SE2")
            dbSetOrder(1)
            dbSeek( xFilial()+cPref+cNFiscal )
            nCnt := 0
            While !Eof() .And. xFilial()+cPref+cNFiscal == E2_FILIAL+E2_PREFIXO+E2_NUM.and.!cTipo$"DB"
               If cPaisLoc <> "BRA"
                  If (cA100For+cLoja+Alltrim(cEspecie) == E2_FORNECE+E2_LOJA+Alltrim(E2_TIPO))
                        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                        //³ Atualizacao do campo A2_SALDUPM e A2_SALDUP             ³
                        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                        dbSelectArea("SA2")
                        dbSetOrder(1)
                        dbSeek( xFilial() + cA100For + cLoja )
                        If Found()
                           RecLock("SA2", .F.)
					       SA2->A2_SALDUP -= xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,1,SE2->E2_EMISSAO,,Iif(Type("nMoedaNF")=="N".And.Type("nTaxa")=="N".And.nMoedaNF==SE2->E2_MOEDA,nTaxa,0))
					       SA2->A2_SALDUPM-= xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,Val(GetMv("MV_MCUSTO")),SE2->E2_EMISSAO,,Iif(Type("nMoedaNF")=="N".And.Type("nTaxa")=="N".And.nMoedaNF==SE2->E2_MOEDA,nTaxa,0))
                           SA2->A2_NROCOM-= If(nCnt==0,1,0)
                        EndIf
                        dbSelectArea("SE2")
				        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				        //³ Estornar lancamento contabil das Retencoes registradasGera³
			          	//³ en favor do FISCO/DGI									  			  ³
				        //ÀÄLucasÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				        If cPaisLoc == "PAR"
					       If AllTrim(SE2->E2_FORNECE) == AllTrim(GetMV("MV_MUNIC"))
						   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					   	   //³ Gera Lancamento Contab. para Totais da N.Fiscal  ³
						   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						      If lLancPad67
							     nTotal+=DetProva(nHdlPrv,"667","MATA100",cLoteCom,@nLinha)
						      EndIf
					       EndIf
				        EndIf
                        nCnt++
                        RecLock("SE2",.F.,.t.)
                        dbDelete()
                  Endif
                  dbSkip()
               Else
                  If (cA100For+cLoja+Alltrim(MVNOTAFIS) == E2_FORNECE+E2_LOJA+Alltrim(E2_TIPO)).or.;
                              (nValFun>0.and.Alltrim(E2_FORNECE)=="UNIAO".and.E2_TIPO=="TX ")
                        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                        //³ Atualizacao do campo A2_SALDUPM e A2_SALDUP             ³
                        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                        dbSelectArea("SA2")
                        dbSetOrder(1)
                        dbSeek( xFilial() + cA100For + cLoja )
                        If Found()
                           RecLock("SA2", .F.)
					       SA2->A2_SALDUP -= xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,1,SE2->E2_EMISSAO,,Iif(Type("nMoedaNF")=="N".And.Type("nTaxa")=="N".And.nMoedaNF==SE2->E2_MOEDA,nTaxa,0))
					       SA2->A2_SALDUPM-= xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,Val(GetMv("MV_MCUSTO")),SE2->E2_EMISSAO,,Iif(Type("nMoedaNF")=="N".And.Type("nTaxa")=="N".And.nMoedaNF==SE2->E2_MOEDA,nTaxa,0))
                           SA2->A2_NROCOM-= If(nCnt==0,1,0)
                        EndIf
                        dbSelectArea("SE2")
                        nCnt++
                        RecLock("SE2",.F.,.t.)
                        dbDelete()
                  Endif

               Endif
		       dbSelectArea("SE2")
		       dbSkip()

            End

            cPrefixo := &(GetMV("MV_2DUPREF"))
	        dbSelectArea("SE2")
	        dbSetOrder(1)
	        dbSeek( xFilial()+cPrefixo+cNFiscal)
            While !Eof() .And. xFilial()+cPrefixo+cNFiscal == E2_FILIAL+E2_PREFIXO+E2_NUM .and. !cTipo$"DB"
               RecLock("SE2",.F.)
	           dbDelete()
	           dbSkip()
            End

            For nAux01 := 1 To Len( aInfoIRRF )

		       If cPaisLoc<>"BRA"
			      If DbSeek( xFilial( "SE2" )+aInfoIRRF[ nAux01,1 ];
                   +aInfoIRRF[ nAux01,2 ];
				   +aInfoIRRF[ nAux01,3 ];
				   +aInfoIRRF[ nAux01,4 ],.F.);
				   .And. Empty(SE2->E2_BAIXA) .And. SE2->E2_SALDO == SE2->E2_VALOR
				      RecLock( "SE2",.F.,.T. )
				      DbDelete()
			       EndIf
		       Else
                  If DbSeek( xFilial( "SE2" )+aInfoIRRF[ nAux01,1 ];
                              +aInfoIRRF[ nAux01,2 ];
                              +aInfoIRRF[ nAux01,3 ];
                              +aInfoIRRF[ nAux01,4 ];
                              +aInfoIRRF[ nAux01,5 ];
                              +aInfoIRRF[ nAux01,6 ],.F. ) .And. ;
                              Empty(SE2->E2_BAIXA) .And. SE2->E2_SALDO == SE2->E2_VALOR

                     RecLock( "SE2",.F.,.T. )
                     DbDelete()
                  EndIf
		       EndIf
            Next
      End Transaction

      aRotina[4][4]:=4

      If lIntegracao
            If SF1->F1_IMPORT == "S"
                  CloseOpen({"SWN","SW6","SWD"},{"SC5","SC6"})
            Endif
      Endif
Else
      LibLock(aRegLock)
      aRegLock:={}

      dbSelectArea(cAlias)
      dbSeek(xFilial()+cSeek)
Endif

IF nHdlPrv > 0 .And. (lLancPad55.Or.lLancPad65) .And. (!__TTSInUse .Or. cPaisLoc == "PTG")
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Envia para Lancamento Contabil, se gerado arquivo   ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      RodaProva(nHdlPrv,nTotal)
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Envia para Lancamento Contabil, se gerado arquivo   ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If UsaSeqCor() 
        aCtbDia := {{"SF1",SF1->(RECNO()),SF1->F1_DIACTB,"F1_NODIA","F1_DIACTB"}}
      Else
        aCtbDia := {}
      EndIF    

      cA100Incl(cArquivo,nHdlPrv,3,cLoteCom,lDigita,lAglutina,,,,,,aCtbDia)

Endif

dbSelectArea(cAlias)
if lFiltra
  dbSetOrder(nSaveIndex)
EndIf

Set Key VK_F12 To FAtiva()
If IntePms()
	Set Key VK_F10 To
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³                                                                       ³±±
±±³                                                                       ³±±
±±³                   ROTINAS DE CRITICA DE CAMPOS                        ³±±
±±³                                                                       ³±±
±±³                                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ a101f4   ³ Autor ³ Claudinei M. Benzi    ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a consulta aos pedidos de compra em aberto.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ a101f4(a,b,c)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ a,b,c = parametros padroes quando utiliza-se o Set Key     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function a101F4(a,b,c,nKey,nFlags,oGet)
Local aArrayF4[0],aArrSldo[0]
Local nQuant := nPercIPI := nPercICM := nValTotal := nValUnit := 0
Local nOpt1 := 1,nX,cQual := ReadVar()
Local cVar, cSeek,cProd,cLocal,cTes,cAreaAnt, cVar1
Local oDlg, nOpca:= 0, cCadastro, oQual, bLine, cCond
Local lContinue   := .F.,cAlias:=""
Local nQualnAt    := 0
Local nFreeQT := 0,;
      nPosPRD := 0,;
      nPosPDD := 0,;
      nPosITM := 0,;
      nPosQTD := 0,;
      nAuxCNT := 0

Local bKeyF4  := SetKey( VK_F4 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se foi pressionado F4 sobre o Fornecedor                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
A100ForF4()

//oGet:ForceRefresh()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisar Itens de Importacao para esta NBM                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lIntegracao
	If SF1->F1_IMPORT == "S"
		A100NBMItens(oGet)
		SetKey(VK_F4,bKeyF4)
		Return
	Endif
Endif

If !(Alltrim(cQual)$"M->D1_NFORI/M->D1_NUMLOTE/M->D1_COD/M->D1_QUANT")
      SetKey(VK_F4,bKeyF4)
      Return
Endif

cCpoQtd := Alltrim(ReadVar())
cPedido := &(ReadVar())
cVar  := &(ReadVar())
cCpoPrc := "M->D1_VUNIT"

For nx:=1 to Len(aHeader)
      Do Case
            Case Trim(aHeader[nX][2]) == "D1_COD"
                  cProd:=aCols[n][nx]
                  nPosPRD := nX
            Case Trim(aHeader[nX][2]) == "D1_LOCAL"
                  cLocal:=aCols[n][nx]
            Case Trim(aHeader[nX][2]) == "D1_TES"
                  cTES  :=aCols[n][nx]
            Case Trim(aHeader[nX][2]) == "D1_PEDIDO"
                  nPosPDD := nX
            Case Trim(aHeader[nX][2]) == "D1_ITEMPC"
                  nPosITM := nX
            Case Trim(aHeader[nX][2]) == "D1_QUANT"
                  nPosQTD := nX
      EndCase
Next

cAlias:=Alias()
dbSelectArea("SF4")
dbSeek(xFilial("SF4")+cTes)

If (SF4->F4_PODER3=="D")
      lContinue := .T.
EndIf

If (cTipo=="D")
      lContinue := .T.
EndIf

If lRecebto .And. !lContinue
      Return
Endif
dbSelectArea(cAlias)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisar Notas Fiscais de Saida quando Devolucao de Venda            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF cCpoQtd == "M->D1_NFORI"
      If cTipo == "D"
      		SetKey( VK_F4,Nil )
            F4NFORI(,,,ca100For,cLoja,cProd,"A100")
            SetKey( VK_F4,bKeyF4 )
            Return
      Endif
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Pesquisar Notas Fiscais de Entrada quando Complemento IPI   .         ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If cTipo $ "PI"
            SetKey( VK_F4,Nil )
            F4Compl(,,,ca100For,cLoja,cProd,"A100")
            SetKey( VK_F4,bKeyF4 )
            Return
      Endif

      If (cTipo $ "NB") .And. lRecebto
            dbSelectArea("SF4")
            If DbSeek( xFilial()+cTes ) .And. (SF4->F4_PODER3 == "D")
                  SetKey( VK_F4,Nil )
                  M->D1_NFORI := A440F4( "SB6",cProd,cLocal,"B6_PRODUTO","E",ca100For,cLoja,Altera,lRecebto)
                  SetKey( VK_F4,bKeyF4 )
            EndIf
      EndIf
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisar pelo Lote somente se Devolucao de Venda e Usa Rastreamento  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF cCpoQtd=="M->D1_NUMLOTE" .Or. cCpoQtd=="M->D1_LOTECTL"
      If cTipo == "D"
            SetKey( VK_F4,Nil )
                  F4Lote(,,,"A100",cProd,cLocal)
            SetKey( VK_F4,bKeyF4 )
            Return
            Endif
Endif

If cCpoQtd == "M->D1_QUANT" .And. !lRecebto
      cAreaAnt:=Alias()
      dbSelectArea("SF4")

      If dbSeek(xFilial()+cTes) .and. SF4->F4_PODER3=="D" .And. cTipo $ ("NB")
            SetKey( VK_F4,Nil )
            M->D1_QUANT := A440F4( "SB6",cProd,cLocal,"B6_PRODUTO","E",ca100For,cLoja,Altera,lRecebto)
      Endif
      SetKey(VK_F4,bKeyF4)
      Return
Endif

IF Empty(cVar)
      SetKey(VK_F4,bKeyF4)
      Return
Endif

SetKey( VK_F4,Nil )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o arquivo a ser pesquisado                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC7")
dbSetOrder(6)     // Filial de Entrega
If lConsLoja
      cSeek := cVar+SA2->A2_COD+SA2->A2_LOJA
      dbSeek(xFilEnt(cFilial)+cSeek)
Else
      cSeek := cVar+SA2->A2_COD
      dbSeek(xFilEnt(cFilial)+cSeek)
EndIf

If Eof()
      HELP(" ",1,"a101f4")
      dbSetOrder(1)
      SetKey( VK_F4,bKeyF4 )
      Return
Endif

If lConsLoja
      cCond := "C7_FILENT+C7_PRODUTO+C7_FORNECE+C7_LOJA"
Else
      cCond := "C7_FILENT+C7_PRODUTO+C7_FORNECE"
EndIf

While !Eof() .And. xFilEnt(cFilial)+cSeek == &(cCond)
      If Empty(C7_RESIDUO)
            nFreeQT := 0
            For nAuxCNT := 1 To Len( aCols )
                  If (nAuxCNT # n) .And. ;
                              (aCols[ nAuxCNT,nPosPRD ] == C7_PRODUTO) .And. ;
                              (aCols[ nAuxCNT,nPosPDD ] == C7_NUM) .And. ;
                              (aCols[ nAuxCNT,nPosITM ] == C7_ITEM) .And. ;
                              !ATail( aCols[ nAuxCNT ] )

                        nFreeQT += aCols[ nAuxCNT,nPosQTD ]
                  EndIf
            Next
            If ((nFreeQT := (C7_QUANT-C7_QUJE-C7_QTDACLA-nFreeQT)) > 0)
                  AAdd( aArrayF4,{C7_LOJA,C7_NUM,C7_ITEM,PADR(nFreeQT,11),Dtoc(C7_DATPRF),Substr(C7_DESCRI,1,20),IIF(C7_TIPO==2,"AE","PC")})
                  AAdd( aArrSldo,nFreeQT )
            EndIf
      Endif
      dbSkip()
End

If !Empty(aArrayF4)
      cCadastro:= OemToAnsi(STR0032)      //"Pedidos de Compras"
      nOpca := 0
      DEFINE MSDIALOG oDlg TITLE cCadastro From 9,0 To 15,50 OF oMainWnd

      @ 0,.7 LISTBOX oQual VAR cVar1 Fields HEADER OemToAnsi(STR0033),OemToAnsi(STR0034),OemToAnsi(STR0035),OemToAnsi(STR0036),OemToAnsi(STR0037),OemToAnsi(STR0038),OemToAnsi(STR0039) SIZE 150,42 ON DBLCLICK (nOpca := 1,nQualnAt:=oQual:nAt,oDlg:End())         //"Loja"###"Pedido"###"Item"###"Saldo"###"Entrega"###"Descri‡„o"###"Tipo"
      oQual:SetArray(aArrayF4)
      oQual:bLine := { || {aArrayF4[oQual:nAT][1],aArrayF4[oQual:nAT][2],aArrayF4[oQual:nAT][3],aArrayF4[oQual:nAT][4],aArrayF4[oQual:nAT][5],aArrayF4[oQual:nAT][6],aArrayF4[oQual:nAT][7]}}

      DEFINE SBUTTON FROM 5   ,166  TYPE 1 ACTION (nOpca := 1,nQualnAt:=oQual:nAt,oDlg:End()) ENABLE OF oDlg
      DEFINE SBUTTON FROM 17.5,166  TYPE 2 ACTION oDlg:End() ENABLE OF oDlg

      ACTIVATE MSDIALOG oDlg

      If nOpca == 1
            dbSelectArea("SC7")
            dbSetOrder(1)
            //Remplazo de oQual:nAt por nQualnAt
				dbSeek(xFilial()+aArrayF4[nQualnAT][2]+aArrayF4[nQualnAT][3])
            // Verificar tambem a Filial de Entrega
            If !Found()
                  dbSetOrder(6)     // Filial de Entrega
                  dbSeek(xFilEnt(cFilial)+cVar+ca100For+cLoja+aArrayF4[nQualnAT][2])
                  While !Eof() .And. xFilEnt(cFilial)+cVar+ca100For+cLoja+aArrayF4[nQualnAT][2] == ;
                              C7_FILENT+C7_PRODUTO+C7_FORNECE+C7_LOJA+C7_NUM
                        If C7_ITEM # aArrayF4[nQualnAT][3]
                              dbSkip()
                              Loop
                        EndIf
                        Exit
                  End
            EndIf
            SoftLock("SC7")
            Aadd(aRegLock,{"SC7",Recno()})
            For nX := 1 To Len(aHeader)
                  Do Case
                        Case Trim(aHeader[nX][2]) == "D1_PEDIDO"
                              aCols[n][nX] := SC7->C7_NUM
                        Case Trim(aHeader[nX][2]) == "D1_ITEMPC"
                              aCols[n][nX] := SC7->C7_ITEM
                        Case Trim(aHeader[nX][2]) == "D1_LOCAL"
                              aCols[n][nX] := SC7->C7_LOCAL
                        Case Trim(aHeader[nX][2]) == "D1_IPI" .And. SF4->F4_IPI == "S"
                              nPercIPI := aCols[n][nX] := SC7->C7_IPI
                        Case Trim(aHeader[nX][2]) == "D1_QUANT"
                              nQuant   := aCols[n][nX] := aArrSldo[ nQualnAT ]
                        Case Trim(aHeader[nX][2]) == "D1_VUNIT"
                              nValUnit := aCols[n][nX] := A100CReaj(SC7->C7_REAJUST,lReajuste)
                        Case Trim(aHeader[nX][2]) == "D1_PICM"
                              nPercICM := aCols[n][nX] := aliqicms(cTipo,cTipoNF)
                        Case Trim(aHeader[nX][2]) == "D1_CC"
                              aCols[n][nX] := SC7->C7_CC
                        Case Trim(aHeader[nX][2]) == "D1_CONTA"
                              aCols[n][nX] := Iif( Empty(SC7->C7_CONTA), SB1->B1_CONTA, SC7->C7_CONTA )
                        Case Trim(aHeader[nX][2]) == "D1_VALDESC"
                              aCols[n][nX] := IIF(SC7->C7_VLDESC==0,CalcDesc(SC7->C7_TOTAL,SC7->C7_DESC1,SC7->C7_DESC2,SC7->C7_DESC3),SC7->C7_VLDESC)
				Case Trim(aHeader[nX][2]) == "D1_TES"
					aCols[n][nX] := SC7->C7_TES
                  EndCase
            Next nX
            For nX := 1 To Len(aHeader)
                  If Trim(aHeader[nX][2]) == "D1_TOTAL"
                        nValTotal := aCols[n][nX] := nQuant * nValUnit
                  Endif
            Next nX
            For nX := 1 To Len(aHeader)
                  Do Case
                        Case Trim(aHeader[nX][2]) == "D1_VALIPI"
                              aCols[n][nX] := (nPercIPI * nValTotal)/100
                        Case Trim(aHeader[nX][2]) == "D1_VALICM"
                              aCols[n][nX] := (nPercICM * nValTotal)/100
                  EndCase
            Next nX
      Endif
Else
      HELP(" ",1,"a101f4")
Endif

SetKey( VK_F4,bKeyF4 )

Return

/*
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAtiva   ³ Autor ³ Cristina Ogura        ³ Data ³ 18.10.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chama a&pergunte                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA100                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FAtiva()
pergunte("MTA101",.T.)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³a100Dupl  ³ Autor ³ Cristina Ogura        ³ Data ³ 18.10.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta os dados da Duplicata                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA100                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function a101Dupl(oGet)
Local nTotVenc := 0,i
Local aVencAux := {}
Local la100cnd2:= (ExistBlock("A100CND2"))
Local lRet:=.T.
Local aRetorno:=NIL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Converte para Moeda Corrente o Valor do Titulo (URV) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nBaseDup2:= xMoeda(nBaseDup,1,nMoedaCor,dDEmissao)
nTotIpi2 := xMoeda(nTotIpi,1,nMoedaCor,dDEmissao)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Quando impostos variaveis acrescentar o Array de impostos Variaveis ³
//³ para a chamada fun‡„o Condicao                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄLucasÄÙ
If cCalcImpV == "S"
      aVenc := Condicao(nBaseDup2,cCondicao,0.00,dDEmissao,0.00,aImpVarDup)
Else
      aVenc := Condicao(nBaseDup2,cCondicao,nTotIpi2,dDEmissao,nIcmsret)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para alterar condicao de pagamento  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If la100Cnd2
      a100Cnd2:=Aclone(aVenc)
      a100Cnd2:=ExecBlock("A100CND2",.F.,.F.)
      If Valtype(a100Cnd2)=="A"
            aVenc:=Aclone(a100Cnd2)
      Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se condicao de pagamento e' valida          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aVenc)==0
      aVenc:={{ctod("  /  /  "),0}}
      HELP(" ",1,"A100COND")
      lRet:=.F.
Endif

nCondPag := Len(aVenc)

Asize(aDupl,nCondPag)

nDup := nCondPag

If !Empty(Len(aVenc))
   For i:=1 to Len(aVenc)-1
      aVenc[i][2] := Round(aVenc[i][2],2)
      nTotVenc    += aVenc[i][2]
   Next i
   aVenc[Len(aVenc)][2] := Round(nBaseDup2 - nTotVenc,2)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o Array de Duplicatas a Pagar                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nMaxDupl:= GetMV("mv_maxd")
cPrefixo:= cSerie
cNumero := cNFiscal
cParcela:= IIF(nDup > 1,GetMV("mv_1dup"),SPACE(1))
cVencmto:= dDEmissao
nDup    := IIF(nDup > nMaxDupl, nMaxDupl, nDup)
nTotDup := 0

If lMT100DP
      aRetorno := ExecBlock("MT100DP",.F.,.F.,{ cPrefixo,cNumero })
      If (ValType(aRetorno) == "A") .And. (Len( aRetorno ) == 2)
            cPrefixo := If( (ValType(aRetorno[1]) == "C"),aRetorno[1],cPrefixo)
            cNumero  := If( (ValType(aRetorno[2]) == "C"),aRetorno[2],cNumero)
      EndIf
EndIf

For i:=1 TO nDup
      cValor   := aVenc[i][2]
      cVencmto := aVenc[i][1]
      nTotDup += cValor
		If ! ( cPaisLoc $ "CHI|PAR" ) //Fernando 06/10/99 ,pois para o Chile nao tem casas decimais
         aDUPL[i] := cPrefixo+"³"+cNumero+"³ "+cParcela+" ³";
            +DTOC(cVencmto)+"³ "+Transform(cValor,"@E 9,999,999,999,999.99")
		Else
	      aDUPL[i] := cPrefixo+"³"+cNumero+"³ "+cParcela+" ³";
   	         +DTOC(cVencmto)+"³ "+Transform(cValor,"@E 999,999,999,999,999")

		Endif
      AADD(aVencAux,{cPrefixo,cNumero,cParcela,cVencmto,cValor})
      cParcela := IIF(cParcela==" ","A",CHR(ASC(cParcela)+1))
Next i

a100Header(aVencAux)

IF oGet != Nil
      oGet:ForceRefresh()
Endif
If Abs(nBaseDup2-nTotDup) > Iif(nMoedaCor==1,0.09,0.05)
      HELP(" ",1,"A100VALDUP",,Str(Abs(nBaseDup2-nTotDup)),3,4)
      lRet:=.F.
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ a100Header ³ Autor ³ Cristina M. Ogura   ³ Data ³28.11.95  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Monta o aHeader e o aCols da Nova GetDados                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Mata100                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function a101Header(aVenc)
Local nI, nX, i
Local cPrefixo,cNumero,cParcela,cVencmto,cValor
Local aHeadDupl:= {}
Local aColsDupl[If(Len(aVenc) > 0,Len(aVenc),1)][6]
Local nTamACols:=If(Len(aVenc) > 0,Len(aVenc),1)
Local nTamNum:=Len(CriaVar("E1_NUM"))           // Argentina

Aadd(aHeadDupl,{STR0044,"PREFIXO","@!",3,0,;
      IIF(!Empty(cPrefixo),&(Trim(cPrefixo)),"AllwaysTrue()"),;
      "û","C"," "," "})
Aadd(aHeadDupl,{STR0045,"NUMERO","@!",nTamNum,0,;
      IIF(!Empty(cNumero),&(Trim(cNumero)),"AllwaysTrue()"),;
      "û","C"," "," "})
Aadd(aHeadDupl,{STR0046,"ORDEM","@!",1,0,;
      IIF(!Empty(cParcela),&(Trim(cParcela)),"AllwaysTrue()"),;
      "û","C"," "," "})
Aadd(aHeadDupl,{STR0047,"VENCTO","99/99/99",8,0,;
      IIF(!Empty(cVencmto),&(Trim(cVencmto)),"AllwaysTrue()"),;
      "û","D"," "," "})
//Fernando 06/10/99, pois para o Chile nao tem casas decimais.
If !(cPaisLoc $ "CHI|PAR|COL") //Denis - Colombia - 30/06
   Aadd(aHeadDupl,{STR0048,"VL_DUPL","@E 9,999,999,999,999.99",;
   	   14,2,IIF(!Empty(cValor),&(cValor),"AllwaysTrue()"),;
      	"û","N"," "," "})
Else
	Aadd(aHeadDupl,{STR0048,"VL_DUPL","@E 999,999,999,999,999",;
      14,2,IIF(!Empty(cValor),&(cValor),"AllwaysTrue()"),;
      "û","N"," "," "})

Endif
For i:=1 to nTamACols
      aColsDupl[i][1] := CriaVar("E1_PREFIXO")
      aColsDupl[i][2] := CriaVar("E1_NUM")
      aColsDupl[i][3] := Space(1)
      aColsDupl[i][4] := CriaVar("E1_VENCTO")
      aColsDupl[i][5] := CriaVar("E1_VALOR")
      aColsDupl[i][6] := .F.
Next i

aHeader  := Aclone(aHeadDupl)
aCols       := Aclone(aColsDupl)

For nI := 1 To Len(aVenc)
      For nX := 1 To 5
            Do Case
                  Case Trim(aHeader[nX][2]) == "PREFIXO"
                        aCols[nI][1] := aVenc[nI][1]
                  Case Trim(aHeader[nX][2]) == "NUMERO"
                        aCols[nI][2] := aVenc[nI][2]
                  Case Trim(aHeader[nX][2]) == "ORDEM"
                        aCols[nI][3] := aVenc[nI][3]
                  Case Trim(aHeader[nX][2]) == "VENCTO"
                        aCols[nI][4] := aVenc[nI][4]
                  Case Trim(aHeader[nX][2]) == "VL_DUPL"
                        aCols[nI][5] := aVenc[nI][5]
            EndCase
      Next nX
      aCols[nI][6] := .F.
Next nI
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ a101Bok    ³ Autor ³   Marcos Simidu     ³ Data ³ 07.04.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Controla Telas de Notas e Duplicacatas do MATA100.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Mata100                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTIOn a101BOk(nOpca,oGet,lConFrete,lConImp,lDesc,aLivro,aCusto,cCondicao,lDupl,bVoltaIcm,oDlg,cMod)
Local lRet	:=	.T.
Local cAlias:=Alias()
Local cAliasVld

// Define o Alias no qual ira efetuar as validacoes
IF cTipo$"DB"
	cAliasVld:="SA1"
Else
	cAliasVld:="SA2"
EndIf
                   
If !lDetalhe
   MsgAlert(OemToAnsi(STR0069),OemToAnsi(STR0071)) //'Presione "Detalles" para calcular costos e impuestos...' ##"Atenci¢n ! "
   Return .F.
Endif
aSavaCols := aClone(aCols)
If oGet:TudoOk()
   nOpca := 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida que esteja tudo ok com as variaveis do cabecalho.      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄBrunoÙ

	IF Empty(ca100For)
		lRet := .f.
	Endif
	If Empty(cNfiscal) .and. (nModulo <> 12 .OR. nModulo <> 72)
		lRet:=.f.
	EndIf

		// alteracao para validar existencia da NF.  05/12/2000  Paulo Augusto

	dbSelectArea("SF1")
	dbSetOrder(1)
	If dbSeek(xFilial()+cNfiscal+cSerie+Subs(cA100For,1,6)+cLoja) .And. Inclui
		If SF1->F1_IMPORT != "S"
			If cPaisLoc<>"BRA"
				While !EOF() .And. xFilial()+cNfiscal+cSerie+Subs(cA100For,1,6)+cLoja==;
						F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA
					If Alltrim(cEspecie)==Alltrim(F1_ESPECIE)
						HELP(" ",1,"A100EXIST")
						lRet:=.f.
					EndIf
					dbSkip()
				End
			Else
				Help(" ",1,"A100EXIST")
				lRet:=.f.
			Endif
		Endif
	EndIf

	dbSelectArea(cAliasVld)
	dbSetOrder(1)
	dbSeek( xFilial(cAliasVld) + Subs(cA100FOr,1,6)+cLoja)
	If !Found()
		lRet:=.f.
	Endif
	IF Len(aCols) < 1
		lRet := .f.
	Endif
	If Len(aCols) == 1
		If Empty(aCols[1][1])
			lRet := .f.
		Endif
		//Verifica se esta deletado
		If aCols[1][Len(aHeader)+1]
			lRet := .f.
		Endif
	Endif
	dbSelectARea(cAlias)
	IF !lRet .and. !lIntegracao
		Help(" ",1,"A100FALTA")
		nOpca	:=	0
		Return .f.
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Passagem obrigatoria na rotina de Detalhes para processar o   ³
	//³ o Roteiro de Calculo e Totais da Nota Fiscal.                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄLucasÙ
	nOpca := 1
	If lFacImport 
		If GetMV("MV_EASYFIN") == "N"
			If DoContabil(@cCondicao,lDupl,cTipo,oGet,oDlg,cMod)
				oDlg:End()
				If cPaisLoc=="CHI"
					aFaturas := A101ShowNFImp()
				Endif
			Else
				nOpca := 0
			EndIf
		Else
			oDlg:End()
			If cPaisLoc=="CHI"
				aFaturas := A101ShowNFImp()
			Endif
		Endif
	ElseIf (cFormul<>"S".Or.lRecebto)
		If DoContabil(@cCondicao,lDupl,cTipo,oGet,oDlg,cMod)
			oDlg:End()
		Else
			nOpca := 0
		EndIf
	Endif
Else
   nOpca:=0
Endif

Return(.T.)



Function A101PosicFor(cRodape,oRodape,cFor,oFor)

Local cAlias,cPrefixo
ldetalhe:= .F.
// Verifica o tipo da NF para efetuar as validaçoes
If cTipo$"DB"
	cAlias:="SA1"
	cPrefixo:=cAlias+"->A1_"
Else
	cAlias:="SA2"
	cPrefixo:=cAlias+"->A2_"
Endif

dbSelectArea(cAlias)
DbSetOrder(1)
dbSeek(xFilial()+cA100For+cLoja)
If FOUND()
	If ( cPaisLoc =="CHI" )
	   cRodape := STR0055 + Substr(&(cPrefixo+"CGC"),1,9) +"   "+STR0021+ " " +&(cPrefixo+"NOME") //"RUT: " ###'Cliente: '###'Fornecedor: '
	Else
		SX3->(DbSetOrder(2))
		SX3->(DbSeek(cPrefixo+"CGC"))
		cRodape	:=	TRIM(SX3->(X3Titulo())) +" : "+  &(cPrefixo+"CGC")

   		If !Empty(Alltrim(&(cPrefixo+"TEL")))
	      	cRodape +=  "  " + STR0075 + Alltrim(&(cPrefixo+"TEL"))   //"TEL.:"
	   	Endif

   		If !Empty(Alltrim(&(cPrefixo+"FAX")))
	      	cRodape +=  "  " + STR0076 + Alltrim(&(cPrefixo+"TEL"))   //"FAX :"
	   	Endif

	   	If !Empty(Alltrim(&(cPrefixo+"CONTATO")))
   	   	cRodape += "  "+STR0077 + &(cPrefixo+"CONTATO") // "Contacto"
	   	Endif
	Endif
	If Type("lDetalhe") <> "U"
		lDetalhe	:= .F.
	EndIf
	lRet	:=	.T.
	cFor  :=  &(cPrefixo+"NOME")
	oFor:Refresh()
	oRodape:Refresh()
Else
	HELP(" ",1,"F1_LOJA")
	lRet	:=	.F.
Endif


Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ EditImp   ³ Autor ³ Bruno Sobieski       ³ Data ³ 20/03/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Get para os impostos do rodape.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MATA101	                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function EditImp(nCol,oBrw,aImp,oGet)
Local nClick := 0, nTemp := 0
Local nP := 0
Local nX
Local cImp := ""

nClick := oBrw:nAtCol(nCol)

If lDetaClick                
	aImpCalcAnt :={}
	For nX := 1 To Len(aImp)
	    cImp := aImp[nX][1]
		nP := Ascan(aImpVarSF1,{|x| x[1] == cImp .AND. "F1_VALIMP" $ x[2]})
		If nP > 0
			Aadd(aImpCalcAnt,aImpVarSF1[nP][3])
		EndIf
	Next
	lDetaClick := .F.
Endif

If nClick == 5 .And. lDetalhe
   nTemp := aImp[oBrw:nAt][nClick]
   While .T.
		lEditCell(@aImp,oBrw,PesqPict("SF1","F1_VALBRUT",14,nMoedaCor),nCol)
      If Empty(aImpCalcAnt) // Calculo do imposto executado com os itens da nota em branco
			aImp[oBrw:nAt][nClick]	:=	nTemp
			Exit
      ElseIf aImp[oBrw:nAt][nClick] < 0 .or. LastKey() ==   27
			aImp[oBrw:nAt][nClick]	:=	aImpCalcAnt[oBrw:nAt]
			Exit
      ElseIf A100Valimp(@oGet,@aCusto,aImpCalcAnt,oBrw,nTemp)
			Exit
		Endif
	   oBrw:SetFocus()
	Enddo
ElseIf nClick == 5
   MsgAlert(OemToAnsi(STR0070),OemToAnsi(STR0071))   //"Ejecutar Detalles..."#"Atenci¢n ! "
   Return .F.
EndIf

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ EditTots  ³ Autor ³ Bruno Sobieski       ³ Data ³ 20/03/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Get para os totais do rodape.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MATA101	                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function EditTots(nCol,oBrw,aTots,oGet)
Local nClick := 0, nTemp := 0
Local bValid

nClick := oBrw:nColPos

Do case
   Case nClick == 1
      bValid   := { |x| A100ValMerc(@oGet,x)}
   Case nClick == 2
      bValid   := { |x| A100Frete(x)}
   Case nClick == 3
      bValid   := { |x| A100Despesa(x)  }
   Case nClick == 4
      bValid   := { |x| A100Desc(x)     }
EndCase

If nClick <> 5 .And. lDetalhe
   	nTemp := aTots[oBrw:nAt][nClick]
	While .T.
		lEditCell(@aTots,oBrw,PesqPict("SF1","F1_VALBRUT",14,nMoedaCor),nClick)
		If aTots[oBrw:nAt][nClick] < 0 .or. LastKey() ==   27
			aTots[oBrw:nAt][nClick]	:=	nTemp
			Exit
   	ElseIf Eval(bValid,aTots[oBrw:nAt][nClick])
			Exit
		Endif
	   	oBrw:SetFocus()
	Enddo
ElseIf nClick == 5
   	MsgAlert(OemToAnsi(STR0072),OemToAnsi(STR0071)) //'Para actualizar el valor bruto, ejecutar "Detalles"...' ##"Atenci¢n ! "
   	Return .F.
EndIf

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A101Caixinha³ Autor ³ Bruno Sobieski       ³ Data ³ 10.07.00³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Integracao com Caixinha.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MATA101	                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A101Caixinha()

Local oDlg
Local cBenef   := Criavar("EU_BENEF")
Local cHistor  := Criavar("EU_HISTOR")
Local cAdian   := Space(Len(Criavar("EU_NUM")))
Local nValor   := SF1->F1_VALBRUT
Local oValor,oNomcaix,oFnt,oFnt1
Local cNomcaix	:=	""
Local bNomCxa	:=	{ |x,y | x	:=	SET->ET_NOME, y:Refresh(),.T.}
Local nOpca		:=	0

SetKey( VK_F4, { || A101AdianF4(nValor,@cAdian,@oDlg) } )

DEFINE FONT oFnt   NAME "Arial" SIZE 09,11 BOLD
DEFINE FONT oFnt1  NAME "Arial" SIZE 12,15 BOLD

//Definida Private pela ExistCPO, senão da erro.
Private cCaixa := Criavar("EU_CAIXA")

DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0078) From 81,107 To 315,585 OF oMainWnd PIXEL
@ 13 ,3   TO 115 ,237 LABEL '' OF oDlg PIXEL

@ 23,010 Say OemToAnsi(STR0081)  PIXEL of oDlg // "Valor"
@ 23,040 Say oValor VAR nValor FONT oFnt1 COLOR CLR_HBLUE Picture PesqPict("SEU","EU_VALOR")  PIXEL of oDlg

@ 41,010 SAY OemToAnsi(STR0079)   COLOR CLR_HBLUE SIZE 40,10  PIXEL of oDlg
@ 41,040 MSGET cCaixa F3 "SET" SIZE 25,9 PICTURE "!!!" VALID (ExistCpo("SET") .And. Eval(bNomCxa,@cNomCaix,@oNomCaix)) ;
         PIXEL of oDlg
@ 41,070 Say oNomCaix VAR cNomCaix FONT oFnt SIZE 160,13  PIXEL of oDlg


@ 59,010 SAY OemToAnsi(STR0080) COLOR CLR_HBLUE PIXEL of oDlg // "Beneficiado"
@ 59,040 MSGET cBenef  SIZE 100,9 PIXEL of oDlg
@ 77,010 SAY OemToAnsi(STR0083) COLOR CLR_HBLUE PIXEL of oDlg // "Historial"
@ 77,040 MSGET cHistor  SIZE 170,9 PIXEL of oDlg

@ 95,010 SAY OemToAnsi(STR0084) PIXEL of oDlg // "Anticipo"
@ 95,040 MSGET cAdian   SIZE 30,9 Picture PesqPict("SEU","EU_NROADIA") PIXEL of oDlg

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| a101VldCxa(@nOpca,cBenef,nValor,cCaixa,cAdian,cHistor,@oDlg)},{||oDlg:End()})

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A101VldCxa³ Autor ³ Bruno Sobieski       ³ Data ³ 10.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida o OK dos dados de integracao com caixinha.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MATA101	                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function a101VldCxa(nOpca,cBenef,nValor,cCaixa,cAdia,cHistor,oDlg)
Local lRet		:=	.T.
Local	lAdia		:=	.F.
Local	nRecAdia	:=	0

DEFAULT cAdia	:=	""

If Empty(cBenef).Or.Empty(nValor).Or.Empty(cCaixa)
   Help("  ",1, "Obrigat" )
   Return .F.
Else
	If !Empty(cAdia)
		DbSelectArea("SEU")
		DbSetOrder(6)
		If DbSeek(xFilial()+cCaixa+"01"+cAdia) .And. nValor <= SEU->EU_SLDADIA
			RecLock("SEU",.F.)
			Replace EU_SLDADIA	With EU_SLDADIA-nValor
			MsUnlock()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se sobrou saldo no registro de adiantamento,                ³
			//³ pergunta-se se deseja REPASSAR O REMANESCENTE para o saldo  ³
			//³ do caixinha e com isso o adiantamento ficara com saldo zero,³
			//³ o que permitira que o mesmo seja baixado/rendido.           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If EU_SLDADIA> 0
				lAdia		:=	.T.
				nRecAdia	:=	RECNO()
			EndIf
		ELSE
			Help(" ",1,"FA560SALDO")
			lRet	:=	.F.
		Endif
	Else
		SET->(DbSetOrder(1))
		If SET->(DbSeek(xFilial()+cCaixa)) .And. SET->ET_SALDO >= nValor
			Reclock("SET",.F.)
			Replace ET_SALDO	With ET_SALDO - nValor
			MsUnLock()
		Else
			Help(" ",1,"FA560SALDO")
			lRet	:=	.F.
    	Endif
	Endif
	If lRet
		SA2->(DbSetOrder(1))
		SA2->(DbSeek(xFilial()+SF1->(F1_FORNECE+F1_LOJA)))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Insere ou altera comprovantes do adiantamento   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("SEU",.T.)
		Replace 	EU_FILIAL  	With 	xFilial()
		Replace 	EU_NUM     	With 	GetSXENum("SEU","EU_NUM")
		Replace 	EU_CAIXA   	With 	SET->ET_CODIGO
		Replace 	EU_VALOR   	With 	nValor
		Replace 	EU_BENEF   	With 	cBenef
		Replace 	EU_HISTOR  	With 	cHistor
		Replace 	EU_DTDIGIT 	With 	dDataBase
		Replace 	EU_TIPO    	With 	"00"         	// Reembolso
		Replace 	EU_NROADIA 	With 	cAdia     		// informa a que adiantamento se refere
		Replace 	EU_SEQCXA  	With 	SET->ET_SEQCXA
		Replace	EU_FORNECE	With	SF1->F1_FORNECE
		Replace	EU_LOJA		With	SF1->F1_LOJA
		Replace	EU_NRCOMP	With	SF1->F1_DOC
		Replace	EU_CGC		With	SA2->A2_CGC

		If __lSX8
			ConfirmSX8()
		EndIf
	   nOpca := 1
	   lRet	:=	.T.
	Endif
Endif
If lAdia	.And.	(MsgYesNo(OemToAnsi(STR0085),OemToAnsi(STR0086)))
	SEU->(DbGoTo(nRecAdia))
	//"¨Deseja transferir o saldo remanescente para o caixinha?","Adiantamento com saldo remanescente"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza informacoes do registro de adiantamento            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	Fa560FcAdi(SEU->(Recno()),SEU->(EU_SLDADIA))
Endif

If lRet
	oDlg:End()
Endif
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A101AdianF4³ Autor ³ Bruno Sobieski       ³ Data ³ 10.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta uma tela com os adiantamentos em aberto.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MATA101	                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function a101AdianF4(nValor,cAdian,oDlgPai)
Local cCadAnt	:=	cCadastro
Local aArea,aArrayF4	:=	{}
Local oDlg1,oQual
Local cVar1,lConfirmo
Local nQualnAt	:=	1
Local aTits	:=	{}
If Upper(ReadVar()) == "CADIAN"
	aArea	:=	GetArea()
	DbSelectArea("SEU")
	DbSetOrder(6)
	DbSeek(xFilial()+SET->ET_CODIGO+"01") //Procuro adiantamentos
	While !EOF() .And. SET->ET_CODIGO == EU_CAIXA .And. EU_TIPO == "01"
		If (EU_SLDADIA-SF1->F1_VALBRUT) >= 0
			Aadd(aArrayF4,{EU_NUM,Dtoc(EU_DTDIGIT),TransForm(EU_VALOR,PesqPict("SEU","EU_VALOR")),TransForm(EU_SLDADIA,PesqPict("SEU","EU_SLDADIA")),EU_BENEF,EU_HISTOR})
		Endif
		DbSkip()
	Enddo
	If Len(aArrayF4) > 0
		SX3->(DbSetOrder(2))
		SX3->(DbSeek("EU_NUM"))
		AAdd(aTits,	OemToAnsi(X3Titulo()))
		SX3->(DbSeek("EU_DTDIGIT"))
		AAdd(aTits,	OemToAnsi(X3Titulo()))
		SX3->(DbSeek("EU_VALOR"))
		AAdd(aTits,	OemToAnsi(X3Titulo()))
		SX3->(DbSeek("EU_SLDADIA"))
		AAdd(aTits,	OemToAnsi(X3Titulo()))
		SX3->(DbSeek("EU_BENEF"))
		AAdd(aTits,	OemToAnsi(X3Titulo()))
		SX3->(DbSeek("EU_HISTOR"))
		AAdd(aTits,	OemToAnsi(X3Titulo()))

      cCadastro:= OemToAnsi(STR0084) // "Anticipos"
		lConfirmo	:=	.F.
      DEFINE MSDIALOG oDlg1 TITLE cCadastro From 9,20 To 19,80 OF oDlgPai

      @ 0.1,.7 LISTBOX oQual VAR cVar1 Fields HEADER aTits[1],aTits[2],aTits[3],aTits[4],aTits[5],aTits[6] SIZE 190,73 ON DBLCLICK (lConfirmo := .T.,nQualnAt:=oQual:nAt,oDlg1:End())
      oQual:SetArray(aArrayF4)
      oQual:bLine := { || {aArrayF4[oQual:nAT][1],aArrayF4[oQual:nAT][2],aArrayF4[oQual:nAT][3],aArrayF4[oQual:nAT][4],aArrayF4[oQual:nAT][5],aArrayF4[oQual:nAT][6]}}

      DEFINE SBUTTON FROM 5   ,200  TYPE 1 ACTION (lConfirmo	:=	.T. ,nQualnAt:=oQual:nAt,oDlg1:End()) ENABLE OF oDlg1
      DEFINE SBUTTON FROM 17.5,200  TYPE 2 ACTION oDlg1:End() ENABLE OF oDlg1

      ACTIVATE MSDIALOG oDlg1
		If lConfirmo
			cAdian	:=	aArrayF4[nQualnAt][1]
		Endif
		cCadastro	:=	cCadAnt
		RestArea(aArea)
	Endif
Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºProgram   ³a100SetaF3ºAuthor ³Armando P. Waiteman º Date ³  04/24/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Define a consulta padrao a ser utilizado no campo de clientes±±
±±º          ³de acordo com o tipo da Nota Fiscal                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUse       ³ MATA101                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function a101SetaF3(oForn)

If !(cTipo$"NB")
	MsgAlert(OemToAnsi(STR0099))
	Return .F.
ElseIf cTipo == "B"
	cF3:="SA1"
Else
	cF3:="SA2"
EndIf

oForn:cF3:=cF3
oForn:Refresh()
SysRefresh()

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºProgram   ³a101GCorr()   ºAuthor ³Percy Arias Horna   º Date ³  22/08/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera numero correlativo para faturas de entrada, inicialmente   º±±
±±º          ³para o Chile.                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUse       ³ MATA101                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function a101GCorr(cSeqOficNFE)
Local nArea := GetArea()
Local nOp   := 0
Local oDlg
Local cSeqCorAnt := cSeqOficNFE

If cPaisLoc == "CHI"

DEFINE MSDIALOG oDlg TITLE STR0097 From 15,5 To 25,35 OF oDlg
@ 1,2   SAY STR0097   SIZE 30,7
@ 1.8,2 GET cSeqOficNFE Picture PesqPict("SF1","F1_SEQCOR") SIZE 90,15
DEFINE SBUTTON FROM 50,50  TYPE 1 ACTION (nOp := 1,oDlg:End()) ENABLE OF oDlg
DEFINE SBUTTON FROM 50,80  TYPE 2 ACTION oDlg:End() ENABLE OF oDlg
ACTIVATE DIALOG oDlg CENTERED

If nOp <> 1
	cSeqOficNFE := cSeqCorAnt
Else
	If Empty(cSeqOficNFE)
		If MsgYesNo(OemToAnsi(STR0097)+OemToAnsi(STR0098),OemToAnsi(STR0097))
			cSeqOficNFE := CriaVar("F1_SEQCOR")
		Else
			cSeqOficNFE := cSeqCorAnt
		Endif
	Endif
EndIf

RestArea(nArea)	
EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºProgram   ³ A101ShowNFImp ºAuthor ³ José Lucas		 º Date ³   04/03/01  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescrição ³ Mostra todas as facturas envolvidas no processo de importação  º±±
±±º          ³ e solicita ao Usuário a execução da geração dos Remitos.       º±±                                                º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A101ShowNFImp()				                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 			      												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A101ShowNFImp()
LOCAL nI
LOCAL aArea := GetArea()
LOCAL lRet  := .T.
LOCAL aCab  := {}
LOCAL aPicture := {}
LOCAL aCampos  := {"FATURA","F1_DOC","F1_SERIE"}
LOCAL oLbx
LOCAL cProcesso := SF1->F1_HAWB
LOCAL cNFImp    := SF1->F1_DOC
LOCAL cSerieImp := SF1->F1_SERIE
LOCAL nOpc		:= 0

If cPaisLoc == "CHI"
	
	aFaturas := {}
	
	DbSelectArea("SX3")
	DbSetOrder(2)
	For nI := 1 To Len(aCampos)
		If nI == 1
			AADD(aCab,"Tipo")
			AADD(aPicture,"@!")
		Else
			DbSeek(aCampos[nI])
			AADD(aCab,X3Titulo())
			AADD(aPicture,SX3->X3_PICTURE)
		EndIf
	Next nI
	DbSetOrder(1)
	
	DbSelectArea("SF1")
	DbSetOrder(5)
	If DbSeek(xFilial("SF1")+cProcesso)
		While !Eof() .and. SF1->F1_HAWB == cProcesso
			SD1->(DbSetOrder(1))
			SD1->(DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
			If ! Empty(SD1->D1_TES)
				AADD(aFaturas,{TypeNFImp(SF1->F1_TIPO_NF),SF1->F1_DOC,SF1->F1_SERIE,SF1->F1_FORNECE,SF1->F1_LOJA})
			ElseIf SF1->F1_DOC == cNFImp .and. SF1->F1_SERIE == cSerieImp
				AADD(aFaturas,{TypeNFImp(SF1->F1_TIPO_NF),SF1->F1_DOC,SF1->F1_SERIE,SF1->F1_FORNECE,SF1->F1_LOJA})
			EndIf
			DbSkip()
		End
	EndIf
	
	If Len(aFaturas) > 0
		
		DEFINE MSDIALOG oDlgShow TITLE Oemtoansi(STR0101);
		FROM 10,30 To 25,92 OF GetWndDefault()
		
		@ 8.9, 005 SAY OemToAnsi(STR0102) OF oDlgShow PIXEL
		@ 8.5, 035 GET cProcesso  OF oDlgShow PIXEL WHEN .F.
		
		oLbx := RDListBox(1.9, .5, 235 , 55.5, aFaturas, aCab,,aPicture,,{||DetDblclk("F")} )
		
		@ 91, 085 SAY OemToAnsi(STR0103) OF oDlgShow PIXEL
		
		DEFINE SBUTTON oButton FROM 89.4 ,179 TYPE 1 ACTION (nOpc:=1,oDlgShow:End()) ENABLE OF oDlgShow
		DEFINE SBUTTON oButton FROM 89.4 ,212 TYPE 2 ACTION (nOpc:=2,oDlgShow:End()) ENABLE OF oDlgShow
		
		ACTIVATE MSDIALOG oDlgShow
	EndIf
EndIf
RestArea(aArea)
Return( If(nOpc==1,aFaturas,{}) )

/*
______________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+------------------------------------------------------------------------+¦¦
¦¦¦Funcion   ¦ M100Clas ¦ Autor ¦ José Lucas            ¦ Fecha¦ 13/05/98  ¦¦¦
¦¦+----------+-------------------------------------------------------------¦¦¦
¦¦¦Descripc. ¦ Inicializar aHeader e aCOLS a partir do Remito.             ¦¦¦
¦¦¦          ¦ Utilizada na Classificacao de Factura (Argentina)           ¦¦¦
¦¦+----------+-------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ MATA101.PRW - chamado pelo ponto de entrada.                ¦¦¦
¦¦+------------------------------------------------------------------------¦¦¦
¦¦¦         ACTUALIZACIONES EFECTUADAS DESDE LA CODIFICACION INICIAL       ¦¦¦
¦¦+------------------------------------------------------------------------¦¦¦
¦¦¦Programador ¦ Data   ¦ BOPS ¦  Motivo da Alteracao                      ¦¦¦
¦¦+------------+--------+------+-------------------------------------------¦¦¦
¦¦¦Jose Otermin¦11/05/99¦xxxxxx¦Toma de Precios para Factura de Entrada.   ¦¦¦
¦¦¦            ¦        ¦      ¦Por preferencia toma de SCM o SC7 o SB1.   ¦¦¦
¦¦¦            ¦09/06/99¦XXXXXX¦Actualizacion con control por Arch.Vacio   ¦¦¦
¦¦¦Heverson    ¦22/06/99¦Melhor¦Inicializar campo D1_SEGUM e D1_QTSEUM.    ¦¦¦
¦¦¦Lucas       ¦17/08/99¦Melhor¦Criar Perguntas para filtrar Remitos por   ¦¦¦
¦¦¦            ¦        ¦      ¦Proveedor e Sucursal...                    ¦¦¦
¦¦¦Lucas       ¦24/08/99¦Melhor¦Criacao do array aRecnoSCM para atualizar  ¦¦¦
¦¦¦            ¦        ¦      ¦os Remitos.                                ¦¦¦
¦¦¦Bruno       ¦24/08/99¦Melhor¦Considerar cancelamento na pergunta.       ¦¦¦
¦¦¦Bruno       ¦25/08/99¦Melhor¦Control de IndRegua Vazio.                 ¦¦¦
¦¦¦Paulo       ¦30/08/99¦Melhor¦Alteracao nas perguntas para pegar a Rut   ¦¦¦
¦¦¦Bruno       ¦30/08/99¦Melhor¦Tamanho de Nfiscal e serio pegado do SX3.  ¦¦¦
¦¦¦Bruno       ¦21/12/99¦Melhor¦Tratamento de CM_QTDACLA.                  ¦¦¦
¦¦¦Marcello    ¦20/01/00¦oooooo¦Unificacao                                 ¦¦¦
¦¦¦Bruno       ¦28/01/00¦oooooo¦Reestrtura‡Æo para melhorar performance.   ¦¦¦
¦¦¦Ronny       ¦02/08/00¦oooooo¦Localizacao Porto Rico e USA.              ¦¦¦
¦¦¦Fernando M. ¦11/08/00¦oooooo¦Preenche aCols com conta contabil e criacao¦¦¦
¦¦¦            ¦        ¦      ¦do ponto de entrada M100CL001              ¦¦¦
¦¦¦Fernando M. ¦18/12/00¦oooooo¦Preenche aCols com imposto especifico/comb.¦¦¦
¦¦¦Leandro M S ¦09/10/01¦Melhor¦Substituicao dos MV_PAR?? por variaveis   .¦¦¦
¦¦¦Rubens Pante¦09/10/01¦oooooo¦Inclusao do campo CM_QTDACLA na Query     .¦¦¦
¦¦¦Rubens Pante¦30/10/01¦AC1547¦Alteracao da M100CLAS para nao ser sensivel¦¦¦
¦¦¦            ¦        ¦      ¦a posicao dos campos no SCM em TOP.       .¦¦¦
¦¦+------------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Static Function M100clas(nReg)
Local aInit := {}
Local nK, nJ, nL
Local cNomeArq := ""
Local cAux
Local cRut
Local cFornecedor
Local cLojaFor
Local dInicial    
Local dFinal     
Local nClassifica

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("LRET,_NRECNO,NTOTREC,ACPOS,ACAMPOS,_XPERG01")
SetPrvt("_XPERG02,_XPERG03,_XPERG04,_CARQIDX,_CIDXKEY,_CCONDICAO")
SetPrvt("CTITLE,CMSG,LINVERTE,CMARCA,NOPCMARK,MV_PAR01")
SetPrvt("MV_PAR02,MV_PAR03,MV_PAR04,NBRANCOS,ARECNO,CTIPO")
SetPrvt("CNFISCAL,CSERIE,DDEMISSAO,CA100FOR,CLOJA,DDIGIT")
SetPrvt("CFORMUL,CESPECIE,NI,NCNT,AREGS,NPOS")
SetPrvt("NUSADO,ACOLS,_ALIAS,CCHAVE,NPRECIO,_CPERG")
SetPrvt("_SALIAS,I,J,NINDEX,")
SetPrvt("_XPERG05")

Private nDescri  := 0
Private nItem    := 0
Private nUm      := 0
Private nSegum   := 0
Private nCod     := 0
Private nLocal   := 0
Private nQuant   := 0
Private nRemito  := 0
Private nItemRem := 0
Private nTes     := 0
Private nCF      := 0
Private nLOTEFOR := 0
Private nLOTECTL := 0
Private nNUMLOTE := 0
Private nDTVALID := 0
Private nIPI     := 0
Private nQtSegUm := 0
Private nVunit   := 0
Private nTotal   := 0
Private nConta   := 0
Private nFepp    := 0
Private nIE      := 0
Private nDesc    := 0
Private cRetTitle:= RTrim(RetTitle("CM_REMITO"))

lRet := .T.
_nRecno := nReg
cTextoP := ""

nTotRec := SCM->( LastRec() )
If nTotRec == 0
	lRet := .F.
	Return( lRet )
EndIf

aCpos:={}
aCampos := {}
aCpoQuery := {}
AADD(aCampos,{"CM_OK",""," "})

SX3->( dbSetOrder(2) )
SX3->( dbSeek("CM_REMITO") )
AADD(aCampos,{SX3->X3_CAMPO,"",SX3->(X3Titulo())})
SX3->( dbSeek("CM_FORNECE") )
AADD(aCampos,{SX3->X3_CAMPO,"",SX3->(X3Titulo())})
SX3->( dbSeek("CM_LOJA") )
AADD(aCampos,{SX3->X3_CAMPO,"",SX3->(X3Titulo())})
SX3->( dbSeek("CM_ITEM") )
AADD(aCampos,{SX3->X3_CAMPO,"",SX3->(X3Titulo())})
SX3->( dbSeek("CM_PRODUTO") )
AADD(aCampos,{SX3->X3_CAMPO,"",SX3->(X3Titulo())})
SX3->( dbSeek("CM_UM") )
AADD(aCampos,{SX3->X3_CAMPO,"",SX3->(X3Titulo())})
SX3->( dbSeek("CM_QUANT") )
AADD(aCampos,{SX3->X3_CAMPO,"",SX3->(X3Titulo())})
SX3->( dbSeek("CM_QTDACLA") )
AADD(aCampos,{SX3->X3_CAMPO,"",SX3->(X3Titulo())})
SX3->( dbSeek("CM_SEGUM") )
AADD(aCampos,{SX3->X3_CAMPO,"",SX3->(X3Titulo())})
SX3->( dbSeek("CM_QTSEGUM") )
AADD(aCampos,{SX3->X3_CAMPO,"",SX3->(X3Titulo())})
SX3->( dbSeek("CM_LOCAL") )
AADD(aCampos,{SX3->X3_CAMPO,"",SX3->(X3Titulo())})
SX3->( dbSeek("CM_PEDIDO") )
AADD(aCampos,{SX3->X3_CAMPO,"",SX3->X3_TITULO})
If cPaisLoc == "CHI"
	SX3->( dbSeek("CM_FEPP") )
	AADD(aCampos,{SX3->X3_CAMPO,"",SX3->(X3Titulo())})
	SX3->( dbSeek("CM_IE") )
	AADD(aCampos,{SX3->X3_CAMPO,"",SX3->(X3Titulo())})
EndIf	

SX3->( dbSetOrder(1) )

//+--------------------------------------------------------------+
//¦ Salvar as perguntas do Padrao, antes do filtro...            ¦
//+--------------------------------------------------------------+
_xPerg01 := mv_par01
_xPerg02 := mv_par02
_xPerg03 := mv_par03
_xPerg04 := mv_par04
_xPerg05 := mv_par05

//+--------------------------------------------------------------+
//¦ Carrega as perguntas selecionadas                            ¦
//+--------------------------------------------------------------+
//+--------------------------------------------------------------+
//¦ CHILE                                                        ¦
//¦ mv_par01 - RUT		                                         ¦
//¦ mv_par02 - Proveedor                                         ¦
//¦ mv_par03 - Sucursal                                          ¦
//¦ mv_par04 - Da Fecha Emissao                                  ¦
//¦ mv_par05 - Ate Fecha emissao                                 ¦
//+--------------------------------------------------------------+

//+--------------------------------------------------------------+
//¦ OUTROS                                                       ¦
//¦ mv_par01 - Proveedor                                         ¦
//¦ mv_par02 - Sucursal                                          ¦
//¦ mv_par03 - Da Fecha Emissao                                  ¦
//¦ mv_par04 - Ate Fecha emissao                                 ¦
//¦ mv_par05 - Classificar                                       ¦
//+--------------------------------------------------------------+

M100Perg()

IF !Pergunte("M100CL",.T.)
	lRet	:=	.F.
Else
	If cPaisLoc == "CHI"
		cRut        := mv_par01
		cFornecedor := mv_par02
		cLojaFor    := mv_par03
		dInicial    := mv_par04
		dFinal      := mv_par05
	Else
		cFornecedor := mv_par01
		cLojaFor       := mv_par02
		dInicial    := mv_par03
		dFinal      := mv_par04
		nClassifica := mv_par05
	EndIf
	dbSelectArea("SCM")
	dbSetOrder(1)
	_cArqIdx := Criatrab(,.F.)
	
	_cIdxKey := IndexKey()
	
	_cCondicao := 'CM_FORNECE=="'+cFornecedor+'".and.CM_LOJA=="'+cLojaFor+'".and.CM_FILIAL=="'+xFIlial("SCM")
	_cCondicao := _cCondicao + '".And.DTOS(CM_EMISSAO)>="'+DTOS(dInicial)+'".and.DTOS(CM_EMISSAO)<="'+DTOS(dFinal)+'"'
	_cCondicao := _cCondicao + '.and.CM_NFISCAL=="'+Replicate(" ",Len(SCM->CM_NFISCAL))+'"'
	_cCondicao := _cCondicao + '.And.CM_QTDACLA > 0 '
	
	cTitle := cRetTitle + OemToAnsi(STR0108)  //cRetTitle +" de Compras"
	cMsg   := OemToAnsi(STR0106) + cRetTitle  //"Seleccionando "+ cRetTitle
	cTextoP:= OemToAnsi(STR0107) + cRetTitle  //"Preparando "+ cRetTitle
	
	dbSetOrder(5)
	
	If Select("SCMTMP") <> 0
		dbSelectArea("SCMTMP")
		dbCloseArea()
	EndIf	
	
	cMarca := GetMark()
	
	DbSelectArea("SCM")
	
	cAliasSCM := "SCMTMP"
	
	aStruSCM:= DbStruct()
	cQuery := "SELECT CM_FORNECE, CM_LOJA, CM_PRODUTO, CM_ITEM, CM_UM, CM_QUANT, CM_VUNIT, CM_TOTAL, CM_LOCAL, "
	cQuery += "CM_EMISSAO, CM_TES, CM_PEDIDO, CM_ITEMPED, CM_SEGUM, CM_REMITO, CM_CF, CM_LOTEFOR, CM_LOTECTL,"
    cQuery += "CM_NUMLOTE, CM_DTVALID, CM_QTSEGUM, CM_CONTA, CM_QTDACLA, "
	cQuery += "CM_OP, "
	cAux   := cQuery
	If cPaisLoc == "CHI"
		cQuery += "R_E_C_N_O_ RECNO"
		cQuery += " FROM "+ RetSqlName("SCM") + " SCM "
		cQuery += " WHERE CM_FILIAL = '" + xFilial('SCM') + "'"
		cQuery += " AND CM_RUTPRO = '"+mv_par01+"'"
		cQuery += " AND CM_FORNECE = '"+mv_par02+"'"
		cQuery += " AND CM_LOJA = '"+mv_par03+"'"
		cQuery += " AND CM_EMISSAO BETWEEN '"+DTOS(mv_par04)+"' AND '"+DTOS(mv_par05)+"'"
		cQuery += " AND CM_NFISCAL ='"+Space(Len(SCM->CM_NFISCAL))+"'"
	Else
		cQuery += "R_E_C_N_O_ RECNO"
		cQuery += " FROM "+ RetSqlName("SCM") + " SCM "
		cQuery += " WHERE CM_FILIAL = '" + xFilial('SCM') + "'"
		cQuery += " AND CM_FORNECE = '"+mv_par01+"'"
		cQuery += " AND CM_LOJA = '"+mv_par02+"'"
		cQuery += " AND CM_EMISSAO BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"'"
		cQuery += " AND CM_NFISCAL ='"+Space(Len(SCM->CM_NFISCAL))+"'"
		If nClassifica == 2
			cQuery += "	 AND CM_QTDACLA > 0"
		EndIf
	EndIf
	cQuery += " AND D_E_L_E_T_ <> '*' "
	cQuery += " ORDER BY "+ SqlOrder(SCM->(IndexKey()))
	
	Aadd(aStruSCM,{"RECNO","N",10,0})
	
	cQuery := ChangeQuery(cQuery)
	
	MsAguarde({|| dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),'SCMTRB', .F., .T.)},"Seleccionado registros")
	
	For nj := 1 to Len(aStruSCM)
		If aStruSCM[nj,2] != 'C' .and. aStruSCM[nj,1] $ cAux
			TCSetField('SCMTRB', aStruSCM[nj,1], aStruSCM[nj,2],aStruSCM[nj,3],aStruSCM[nj,4])
		Endif
	Next
	
	Processa( {|lEnd| M100CriaTmp(@cNomeArq, aStruSCM, cAliasSCM, "SCMTRB")},,OemToAnsi("Organizando registros...") )
	
	IndRegua(cAliasSCM,cNomeArq,_cIdxKey,,,"Organizando registros...")
	
	aCampos:={ {"CM_OK"		," " ,""},;
		{"CM_REMITO"	," " ,"Remito"},;
		{"CM_ITEM" 		," " ,"Item"},;
		{"CM_FORNECE"	," " ,"Fornece"},;
		{"CM_LOJA" 		," " ,"Loja"},;
		{"CM_PRODUTO"	," " ,"Produto"},;
		{"CM_UM"		," " ,"UM"},;
		{"CM_QUANT"		," " ,"Cantidad"},;
		{"CM_QTDACLA"	," " ,"Cant. Class"},;
	    {"CM_TES"		," " ,"TES"},;
	    {"CM_CF"	    ," " ,"Cod. Fiscal"},;						
		{"CM_SEGUM"     ," " ,"Seg. UM"},;
		{"CM_QTSEGUM"	," " ,"Cant. SegUM"},;
		{"CM_LOCAL"		," " ,"Deposito"},;
		{"CM_PEDIDO"	," " ,"Ord. Compra"}}
	If cPaisLoc == "CHI"
		AADD(aCampos,{"CM_FEPP"	," " ,"FEPP"})
		AADD(aCampos,{"CM_IE"	," " ,"IE"})
	EndIf
	
	cMarca := GetMark()
	nOpcMark := RDSelect(cAliasSCM,"CM_OK","CM_NFISCAL",aCampos,cTitle,cMsg,,cMarca,lInverte)
	dbSelectArea("SCM")
	
	nDescri  := 0
	nItem    := 0
	nUm      := 0
	nSegum   := 0
	nCod     := 0
	nLocal   := 0
	nQuant   := 0
	nRemito  := 0
	nItemRem := 0
	nTes     := 0
	nCF      := 0
	nLOTEFOR := 0
	nLOTECTL := 0
	nNUMLOTE := 0
	nDTVALID := 0
	nIPI     := 0
	nQtSegUm := 0
	nVunit   := 0
	nTotal   := 0
	nConta   := 0
	nFEPP    := 0
	nIE      := 0
	nDesc    := 0
	
	//+--------------------------------------------------------------+
	//¦ Recuperar as perguntas do Padrao, depois do filtro...        ¦
	//+--------------------------------------------------------------+
	mv_par01 := _xPerg01
	mv_par02 := _xPerg02
	mv_par03 := _xPerg03
	mv_par04 := _xPerg04
	mv_par05 := _xPerg05
	
	SX3->(DbSetOrder(2))
	SX3->(DbSeek("CM_NFISCAL"))
	nBrancos    :=  SX3->X3_TAMANHO
	SX3->(DbSeek("CM_SERIE"))
	nBrancos    :=  SX3->X3_TAMANHO + nBrancos
	aRecno := {}
	
	If nOpcMark == 1
		dbSelectArea(cAliasSCM)
		dbGoTOp()
		//+--------------------------------------------------------------+
		//¦ Bruno, melhora performance passando so pelos remitos		 ¦
		//¦ ja filtrados pelo IndRegua()								 ¦
		//+--------------------------------------------------------------+		
		While !Eof()
			If IsMark("CM_OK",cMarca,lInverte)
				If cPaisLoc=="CHI"
					AAdd(aRecno,{Recno(),CM_PRODUTO,CM_QUANT})//Bruno
				Else
					If nClassifica == 2
						AAdd(aRecno,{Recno(),CM_PRODUTO,CM_QTDACLA})//Bruno
					Else
						AAdd(aRecno,{Recno(),CM_PRODUTO,CM_QUANT})//Bruno
					EndIf
				EndIf	
				If cAliasSCM == "SCM"
					AAdd(aRecnoSCM,Recno())
				Else
					AAdd(aRecnoSCM,RECNO)
				EndIf	
			EndIf
			dbSkip()
		End
		
		dbSelectArea( cAliasSCM )
		If Len(aRecno) > 0
			dbGoto( aRecno[1][1] )
			cTipo    := "N"
			cNFiscal := CriaVar("F1_DOC")
			cSerie   := SerieNfId("SF1",5,"F1_SERIE")
			dDEmissao:= dDataBase
			cA100For := (cAliasSCM)->CM_FORNECE
			cLoja    := (cAliasSCM)->CM_LOJA
			dDigit   := dDataBase
			cFormul  := "N"
			cEspecie := PAD("NF",5)				
			If cPaisLoc=="CHI"
				cRutpro  := ( cAliasSCM )->CM_RUTPRO
			Endif
		EndIf
	Else
		Retindex("SCM")
		If cAliasSCM <> "SCM"
			dbSelectArea( cAliasSCM )
			dbCloseArea()
			Ferase(cNomeArq+GetDBExtension())
			Ferase(cNomeArq+OrdBagExt())
		Endif
		Return( .F. )
	EndIf
	
	nCnt   := 0
	If Len(aRecno) > 0
		aRegs := {}
		aRegs := aClone(aRecno)
		dbSelectArea("SX2")
		dbSeek("SD1")
		dbSelectArea("SX3")
		DbSetOrder(1)
		dbSeek("SD1")
		
		nUsado  := 0
		While !Eof() .And. (x3_arquivo == "SD1")
			IF x3uso(x3_usado) .AND. cNivel >= x3_nivel.And.;
					Trim(X3_CAMPO)<>"D1_PEDIDO".And.Trim(X3_CAMPO)<>"D1_ITEMPC"
				nUsado := nUsado + 1
				AADD(aHeader,{ OEmtoAnsi(TRIM(X3Titulo())), x3_campo, x3_picture,;
					x3_tamanho, x3_decimal, x3_valid,;
					x3_usado, x3_tipo, x3_arquivo, x3_context } )
				IF ! Trim(x3_campo) $ "D1_QUANT/D1_QTSEGUM/D1_COD"
					AADD(aCpos,x3_campo)
				Endif
				Do Case
				Case  Alltrim(x3_campo) == "D1_DESCRI"
					nDescri  := nUsado
				Case  Alltrim(x3_campo) == "D1_ITEMREM"
					nItemRem := nUsado
				Case  Alltrim(x3_campo) == "D1_UM"
					nUm      := nUsado
				Case  Alltrim(x3_campo) == "D1_SEGUM"
					nSegum   := nUsado
				Case  Alltrim(x3_campo) == "D1_COD"
					nCod     := nUsado
				Case  Alltrim(x3_campo) == "D1_LOCAL"
					nLocal   := nUsado
				Case  Alltrim(x3_campo) == "D1_QUANT"
					nQuant   := nUsado
				Case  Alltrim(x3_campo) == "D1_REMITO"
					nRemito  := nUsado
				Case  Alltrim(x3_campo) == "D1_ITEM"
					nItem    := nUsado
				Case  Alltrim(x3_campo) == "D1_TES"
					nTes     := nUsado
				Case  Alltrim(x3_campo) == "D1_CF"
					nCf      := nUsado
				Case  Alltrim(x3_campo) == "D1_LOTEFOR"
					nLoteFor := nUsado
				Case  Alltrim(x3_campo) == "D1_LOTECTL"
					nLoteCtl := nUsado
				Case  Alltrim(x3_campo) == "D1_NUMLOTE"
					nNumLote := nUsado
				Case  Alltrim(x3_campo) == "D1_DTVALID"
					nDtValid := nUsado
				Case  Alltrim(x3_campo) == "D1_IPI"
					nIpi     := nUsado
				Case  Alltrim(x3_campo) == "D1_VUNIT"
					nVunit   := nUsado
				Case  Alltrim(x3_campo) == "D1_TOTAL"
					nTotal   := nUsado
				Case  Alltrim(x3_campo) == "D1_QTSEGUM"
					nQTSegum := nUsado
				Case  Alltrim(x3_campo) == "D1_CONTA"
					nConta := nUsado							
				Case  Alltrim(x3_campo) == "D1_FEPP"
					nFepp := nUsado														
				Case  Alltrim(x3_campo) == "D1_IE"
					nIE   := nUsado																					
				Case  Alltrim(x3_campo) == "D1_VALDESC"
					nDesc := nUsado
				Case  Alltrim(x3_campo) == "D1_OP"
				    nOP   := nUsado
				Endcase
				Aadd(aInit,{Alltrim(X3_CAMPO),nUsado})
			Endif
			dbSkip()
		End
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o tamanho do aCols                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCOLS    := Array(Len(aRegs),nUsado+1)
		For nK := 1 To Len(aInit)
			aCols[1][aInit[nK][2]] := CriaVar(aInit[nK][1])
		Next nK
		aCols[1][Len(aCols[1])] := .F.
		
		For nL := 2 To Len(aRegs)
			aCols[nL]   := aClone(aCols[1])
		Next nL
		
		SB1->(DBSetOrder(1)) // B1_FILIAL+B1_COD
		Processa({ || Cargar()},,OemToAnsi(STR0105))  //"Cargando la factura"
		
	Else
		lRet :=.F.
	EndIf
	
	If File(_cArqIdx)
		FErase(_cArqIdx+OrdBagExt())
	EndIf
	If cAliasSCM <> "SCM"
		dbSelectArea( cAliasSCM )
		dbCloseArea()
		Ferase(cNomeArq+GetDBExtension())
		Ferase(cNomeArq+OrdBagExt())
	Endif
	dbSelectArea("SCM")
EndIf
Return( lRet )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Cargar     ³ Autor ³Bruno Sobieski    	 ³ Data ³ 11/09/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Carrega o aCols da Fatura de compras a partir dos dados do   ³±±
±±³          ³remito                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³M100CLAS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CARGAR 

Local nA
Local cPedido,cItem

ProcRegua(Len(aRegs))

For nA := 1 To Len(aRegs)
	
	IncProc()
	
	dbSelectArea( cAliasSCM )
	dbGoto( aRegs[nA][1] )
	
	SB1->(DBSeek(xFilial("SB1")+(cAliasSCM)->CM_PRODUTO))
	
	dbSelectArea("SC7")
	dbSetOrder(1) // C7_FILIAL+C7_NUM+C7_ITEM
	dbSeek(xFilial("SC7")+(cAliasSCM)->CM_PEDIDO+(cAliasSCM)->CM_ITEMPED)
	
	dbSelectArea( cAliasSCM )
	If nDescri  >  0  ;  aCOLS[nA][nDescri ] := (cAliasSCM)->CM_DESCRI ;  Endif
	If nItemRem >  0  ;  aCOLS[nA][nItemRem] := (cAliasSCM)->CM_ITEM   ;  Endif
	If nUm      >  0  ;  aCOLS[nA][nUm     ] := (cAliasSCM)->CM_UM     ;  Endif
	If nSegum   >  0  ;  aCOLS[nA][nSegum  ] := (cAliasSCM)->CM_SEGUM  ;  Endif
	If nCod     >  0  ;  aCOLS[nA][nCod    ] := aRegs[nA][2]			 ;  Endif
	If nLocal   >  0  ;  aCOLS[nA][nLocal  ] := (cAliasSCM)->CM_LOCAL  ;  Endif
	If nQuant   >  0  ;  aCOLS[nA][nQuant  ] := aRegs[nA][3]   		 ;  Endif
	If nRemito  >  0  ;  aCOLS[nA][nRemito ] := (cAliasSCM)->CM_REMITO ;  Endif
	If nItem    >  0  ;  aCOLS[nA][nItem   ] := StrZero(nA,2)  		 ;  Endif
	If nTes     >  0  ;  aCOLS[nA][nTes    ] := (cAliasSCM)->CM_TES    ;  Endif
	If nCF      >  0  ;  aCOLS[nA][nCF     ] := (cAliasSCM)->CM_CF     ;  Endif
	If nLOTEFOR >  0  ;  aCOLS[nA][nLOTEFOR] := (cAliasSCM)->CM_LOTEFOR;  Endif
	If nLOTECTL >  0  ;  aCOLS[nA][nLOTECTL] := (cAliasSCM)->CM_LOTECTL;  Endif
	If nNUMLOTE >  0  ;  aCOLS[nA][nNUMLOTE] := (cAliasSCM)->CM_NUMLOTE;  Endif
	If nDTVALID >  0  ;  aCOLS[nA][nDTVALID] := (cAliasSCM)->CM_DTVALID;  Endif
	If nIPI     >  0  ;  aCOLS[nA][nIPI    ] := SB1->B1_IPI		     ;  Endif
	If nQtSegUm >  0  ;  aCOLS[nA][nQtSegUm] := (cAliasSCM)->CM_QTSEGUM;  Endif
	If nConta   >  0  ;  aCOLS[nA][nConta  ] := If(!Empty((cAliasSCM)->CM_CONTA),(cAliasSCM)->CM_CONTA,SB1->B1_CONTA);  Endif	
	If nOP      >  0  ;  aCOLS[nA][nOP     ] := (cAliasSCM)->CM_OP;  Endif
	If cPaisLoc == "CHI"
		If nFEPP    >  0  ;  aCOLS[nA][nFEPP   ] := (cAliasSCM)->CM_FEPP   ;  Endif	
		If nIE      >  0  ;  aCOLS[nA][nIE     ] := (cAliasSCM)->CM_IE     ;  Endif	
	EndIf	
	If nVUnit   >  0
		If (cAliasSCM)->CM_VUNIT <> 0
			nPrecio := (cAliasSCM)->CM_VUNIT
		Else
			If ! Empty((cAliasSCM)->CM_PEDIDO)
				nPrecio := SC7->C7_PRECO
			Else
				nPrecio := RetFldProd(SB1->B1_COD,"B1_UPRC")
			EndIf
		EndIf
		aCOLS[nA][nVunit] := nPrecio
	EndIf
	
	If nTotal > 0
		IF (cAliasSCM)->CM_VUNIT <> 0
			nPrecio := (cAliasSCM)->CM_VUNIT
		ELSE
			IF .NOT. EMPTY((cAliasSCM)->CM_PEDIDO)
				nPrecio := SC7->C7_PRECO
			ELSE
				nPrecio := RetFldProd(SB1->B1_COD,"B1_UPRC")
			ENDIF
		ENDIF
		aCOLS[nA][nTotal] := (nPrecio * aRegs[nA][3])
	Endif
	
	If nDesc > 0
		cPedido := (cAliasSCM)->CM_PEDIDO 
		cItem   := (cAliasSCM)->CM_ITEM
		dbSelectArea("SC7")
		dbSetOrder(1)
		If SC7->(dbSeek(xFilial("SC7")+cPedido+cItem,.F.))
			aCols[nA][nDesc] := SC7->C7_VLDESC
		EndIf
	EndIf
	
	If ExistBlock("M100CL001")
		ExecBlock("M100CL001",.F.,.F.)
	EndIf
Next nA
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³M100CriaTmp³ Autor ³Jose Lucas			 		³ Data ³ 11/09/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria temporario a partir da consulta corrente (TOP)          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³M100CLAS (TOPCONNECT)                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function M100CriaTmp(cArqTmp, aStruTmp, cAliasTmp, cAlias)
Local oTempTable	:= NIL
Local nI, nF, nPosOrig, nPosDest
Local nTotalRec := 0

nTotalRec := SCM->(RecCount())

nF := (cAlias)->(Fcount())

oTempTable := FWTemporaryTable():New( cAliasTmp )
oTempTable:SetFields( aStruTmp )
oTempTable:AddIndex("indice1", {"CM_REMITO"} )
oTempTable:Create()

(cAlias)->(DbGoTop())

ProcRegua( nTotalRec )

While ! (cAlias)->(Eof())
	
	IncProc()
	
	(cAliasTmp)->(DbAppend())
      For nI := 1 To Len(aStruTmp)
      	nPosDest := (cAliasTmp)->(FieldPos(aStruTmp[nI,1]))
      	nPosOrig := (cAlias)->(FieldPos(aStruTmp[nI,1]))
		(cAliasTmp)->(FieldPut(nPosDest,(cAlias)->(FieldGet(nPosOrig)))) 
	Next nI
	(cAlias)->(DbSkip())
End
(cAlias)->(dbCloseArea())
DbSelectArea(cAliasTmp)
Return( NIL )

/*/
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ M100Perg ¦ Autor ¦ Jose Lucas            ¦ Data ¦ 09/05/99 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Verifica as perguntas incluíndo-as caso näo existam.       ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ M100CLAS - Generacion de Facturas (Localizacoes)...        ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
/*/
Static Function M100Perg()
Local aGetArea := GetArea()
Local aPerg := {}
Local cPerg := "M100CL"
Local nI := 0
Local nTamSX1 := Len(SX1->X1_GRUPO)

If cPaisLoc=="CHI"
	AADD(aPerg,{cPerg,"01","Rut               ","Rut               ","Rut               ","mv_ch1",;
	            "C",14,0,0,"G","","mv_par01","","","","XXXXXX","","","","","","CHP"})
	AADD(aPerg,{cPerg,"02","Proveedor         ","Fornecedor        ","Supplier          ","mv_ch2",;
	            "C",06,0,0,"S","","mv_par02","","","","000001","","","","","","SA2"})
	AADD(aPerg,{cPerg,"03","Sucursal          ","Loja              ","Unit              ","mv_ch3",;
				"C",02,0,0,"S","","mv_par03","","","","00","","","","","",""})
	AADD(aPerg,{cPerg,"04","De Fecha Emision   ","De Data Emissao    ","From Issue Date   ","mv_ch4",;
				"D",08,0,0,"G","","mv_par04","","","","01/01/01","","","","","",""})
	AADD(aPerg,{cPerg,"05","Hasta F. Emision  ","Ate Data Emissao  ","To Issue Date     ","mv_ch5",;
	            "D",08,0,0,"G","","mv_par05","","","","31/12/01","","","","","",""})
Else
	AADD(aPerg,{cPerg,"01","Proveedor         ","Fornecedor        ","Supplier          ","mv_ch1",;
	            "C",06,0,0,"G","","mv_par01","","","","000001","","","","","","SA2"})
	AADD(aPerg,{cPerg,"02","Sucursal          ","Loja              ","Unit              ","mv_ch2",;
				"C",02,0,0,"G","","mv_par02","","","","00","","","","","",""})
	AADD(aPerg,{cPerg,"03","De Fecha Emision   ","De Data Emissao    ","From Issue Date   ","mv_ch3",;
				"D",08,0,0,"G","","mv_par03","","","","01/01/01","","","","","",""})
	AADD(aPerg,{cPerg,"04","Hasta F. Emision  ","Ate Data Emissao  ","To Issue Date     ","mv_ch4",;
	            "D",08,0,0,"G","","mv_par04","","","","31/12/01","","","","","",""})
	AADD(aPerg,{cPerg,"05","Clasificar        ","Classificar       ","Classificar       ","mv_ch5",;
				"N",01,0,0,"C","","mv_par05","Total          ","Total          ","Total          ","","","Total-Dev      ","Total-Dev      ","Total-Dev      ","",""})	            
EndIf

dbSelectArea("SX1")
dbSetOrder(1)
For nI := 1 To Len(aPerg)
	If !dbSeek(PADR(cPerg,nTamSX1)+aPerg[nI,2])
		RecLock("SX1",.T.)
		Replace X1_GRUPO		With cPerg
		Replace X1_ORDEM		With aPerg[nI,02]
		Replace X1_PERSPA		With aPerg[nI,03]		
		Replace X1_PERGUNT	    With aPerg[nI,04]
		Replace X1_PERENG		With aPerg[nI,05]
		Replace X1_VARIAVL	    With aPerg[nI,06]
		Replace X1_TIPO		    With aPerg[nI,07]
		Replace X1_TAMANHO	    With aPerg[nI,08]
		Replace X1_DECIMAL	    With aPerg[nI,09]		
		Replace X1_PRESEL	    With aPerg[nI,10]		
		Replace X1_GSC			With aPerg[nI,11]
		Replace X1_VALID		With aPerg[nI,12]		
		Replace X1_VAR01		With aPerg[nI,13]
		Replace X1_DEFSPA1	    With aPerg[nI,14]				
		Replace X1_DEF01		With aPerg[nI,15]
		Replace X1_DEFENG1	    With aPerg[nI,16]
		Replace X1_CNT01		With aPerg[nI,17]		
		Replace X1_VAR02		With aPerg[nI,18]
		Replace X1_DEFSPA2	    With aPerg[nI,19]						
		Replace X1_DEF02		With aPerg[nI,20]
		Replace X1_DEFENG2	    With aPerg[nI,21]
		Replace X1_CNT02		With aPerg[nI,22]				
		Replace X1_F3			With aPerg[nI,23]
		MsUnlock()
	EndIf
Next

RestArea(aGetArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun??o    ³ DetDblclk()³ Autor ³ Leonardo Ruben      ³ Data ³ 08/11/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri??o ³ Detalhes (double click no ListBox da deuda do cli/for)     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function DetDblClk( cCliFor)
Local cTipo
Local cPrefNum
Local cCuota
Local aHeaderRC := {}
Local aColsRC   := {}
Local nZ        := 0
Local nVlrTot   := 0
Local nMoedaBco := 1
Local nPosIni   := 0
Local oDialogRC

If (Subs( AllTrim(aCols[oLbx:nAt][2]), 1, 2) = "RC" .and. cCliFor = "C") .or.;
        (Subs( AllTrim(aCols[oLbx:nAt][2]), 1, 2) = "OP" .and. cCliFor = "F")
    If( cCliFor = "C", DetRecCli(), DetRecFor() )
Else
    //Identifica posicao inicial para considerar o numero do titulo dentro do aCols
    nPosIni := Iif( Subs(aCols[oLbx:nAt][2],1,3)="   ",9,6)
    //Generase un aColsRC para informar las bajas (SE5)
    cTipo    := Subs( aCols[oLbx:nAt][2] , nPosIni-5, 3 )
    cPrefNum := Subs( aCols[oLbx:nAt][2] , nPosIni, TamSx3("E5_NUMERO")[1]+3 )
    cCuota   := Right( aCols[oLbx:nAt][2] , 1)
    
    aHeaderRC := {}
    aColsRC   := {}
    nZ        := 0
    nVlrTot   := 0
    
    AADD(aHeaderRC, OemToAnsi(STR0109)) // "Fecha"
    AADD(aHeaderRC, OemToAnsi(STR0110)) // "Valor"
    AADD(aHeaderRC, OemToAnsi(STR0052)) // "Moneda"
    AADD(aHeaderRC, OemToAnsi(STR0111)) // "Historico"
    AADD(aHeaderRC, OemToAnsi(STR0112)+MV_MOEDA1) // "Valor en "
    
    DbSelectArea("SE5")
    DbSetOrder(7)
    DbSeek( xFilial("SE5")+ cPrefNum+cCuota+cTipo+MV_PAR01+MV_PAR02)
    If !Found()
        Return
    EndIf
    While !SE5->(EOF()) .AND. ;
            E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO == cPrefNum+cCuota+cTipo .AND.;
            E5_CLIFOR+E5_LOJA == MV_PAR01+MV_PAR02
        If (cCliFor == "C" .and. E5_RECPAG <> "R") .or.;
                (cCliFor == "F" .and. E5_RECPAG <> "P").Or. (E5_TIPODOC $ MVPAGANT+","+MVRECANT)
            SE5->(DbSkip())
            Loop
        EndIf
        SA6->(DbSetOrder(1))
        SA6->(DbSeek(xFilial("SA6")+SE5->E5_BANCO+SE5->E5_AGENCIA+SE5->E5_CONTA))
        nMoedaBco := Max(SA6->A6_MOEDA,1)
        
        If cCliFor=="C"
            SE1->(DbSetOrder(1))
               SE1->(MsSeek(xFilial("SE1")+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO))
        Else
            SE2->(DbSetOrder(1))
            SE2->(MsSeek(xFilial("SE2")+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_CLIFOR+SE5->E5_LOJA))
        EndIf
        Aadd(aColsRC,Array(Len(aHeaderRC)))
        nVlrMd1 := SE5->E5_VALOR
        nVlrTot := nVlrTot + xMoeda(SE5->E5_VALOR,1,If(cCliFor=="C",SE1->E1_MOEDA,SE2->E2_MOEDA),SE5->E5_DATA )
        nZ      += 1
        aColsRC[nZ][1] := DtoC( SE5->E5_DATA)
        aColsRC[nZ][2] := TRANSform( xMoeda(SE5->E5_VALOR,1,If(cCliFor=="C",SE1->E1_MOEDA,SE2->E2_MOEDA),SE5->E5_DATA ),cPict)
        aColsRC[nZ][3] := SE5->E5_MOEDA
        aColsRC[nZ][4] := Alltrim( SE5->E5_HISTOR)
        aColsRC[nZ][5] := TRANSform( SE5->E5_VALOR,cPict)
        SE5->(DbSkip())
    Enddo
    
    @ 114,153 To 295,606 Dialog oDialogRC Title OemToAnsi( STR0113)+" "+AllTrim(aCols[oLbx:nAt][2])  // "Detalles baja "
    
    If Len(aColsRC) == 0
        aColsRC := Array(1,Len(aHeaderRC))
        Afill( aColsRC[1], " ") // para nao dar erro no listbox, qdo o aColsRC contem so NIL's.
    Endif
    oLbxRC := RDListBox(0.5, 0.5, 220, 70, aColsRC, aHeaderRC )
    
    If  Val(aCols[oLbx:nAt][6]) <> 0
        @ 82,010 SAY OemToAnsi(STR0036)  + Trans(aCols[oLbx:nAt][6],cPict) SIZE 80,10 // "Saldo: "
    Else
        //Bru
        @ 82,010 SAY OemToAnsi(STR0036)  SIZE 80,10 //"Saldado "
    Endif
    
    
    Activate Dialog oDialogRC CENTERED
    
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun??o    ³ DetRecCli()³ Autor ³ Leonardo Ruben      ³ Data ³ 08/11/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri??o ³ Detalhes (double click no ListBox da deuda do cliente)     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function DetRecCli()

//Generase un aColsRC para informar los cheques del recibo
Local aHeaderRC := {}
Local aColsRC   := {}
Local nZ        := 0
Local nVlrFin   := 0
Local nVlrAcr   := 0
Local cRcAnt
Local cSerAnt
Local cStr

AADD(aHeaderRC, OemToAnsi(STR0114)) // "Cheque"
AADD(aHeaderRC, OemToAnsi(STR0081)) // "Valor"
AADD(aHeaderRC, OemToAnsi(STR0052)) // "Moneda"
AADD(aHeaderRC, OemToAnsi(STR0115)) // "Situacao"
AADD(aHeaderRC, OemToAnsi(STR0112)+MV_MOEDA1) // "Valor en "

DbSelectArea("SEL")
DbSetOrder(8)                                   
cSerAnt := Subs( AllTrim(aCols[oLbx:nAt][2]), 9,Len(TRB->SERIE))
cRcAnt  := Subs( AllTrim(aCols[oLbx:nAt][2]),12,Len(TRB->NUMERO))
DbSeek( xFilial("SEL")+cSerAnt+cRcAnt)
While SEL->EL_RECIBO==cRcAnt.and.SEL->EL_SERIE==cSerAnt.and.SEL->EL_CLIENTE==mv_par01.and.SEL->EL_LOJA==MV_PAR02
    If ALLTRIM(SEL->EL_TIPODOC)$ ALLTRIM(MVCHEQUES)
        SE1->(DbSetOrder(1))
        SE1->(DbSeek( xFilial("SE1")+SEL->EL_PREFIXO+SEL->EL_NUMERO+SEL->EL_PARCELA+SEL->EL_TIPO ))
        If SE1->(Found()) .And. SE1->E1_SALDO > 0.00
            Aadd(aColsRC,Array(len(aHeaderRC)))
            nVlrFin += SEL->EL_VLMOED1
            nZ      := nZ + 1
            aColsRC[nZ][1] := AllTrim(SEL->EL_TIPODOC)+"  "+SEL->EL_PREFIXO+SEL->EL_NUMERO
            aColsRC[nZ][2] := TRANSform(SEL->EL_VALOR,cPict)
            aColsRC[nZ][3] := SEL->EL_MOEDA
            //SITCOB
            aColsRC[nZ][4] := AllTrim( FN022SITCB( SE1->E1_SITUACA )[9] )
            If FN022SITCB( SE1->E1_SITUACA )[1]        // CARTERA
                aColsRC[nZ][4] := aColsRC[nZ][4] + " ("+OemToAnsi(STR0116)+DTOC(SEL->EL_DTVCTO)+")"  //"dep. en "
            ElseIf FN022SITCB( SE1->E1_SITUACA )[2] // COBRANZA SIMPLE
                aColsRC[nZ][4] := aColsRC[nZ][4] + " ("+OemToAnsi(STR0117)+DTOC(SE1->E1_DTACRED)+")" //"clearing "
            EndIf
            aColsRC[nZ][5] := TRANSform( SEL->EL_VLMOED1,cPict)
        Else
            If SE1->(Found())
                If AllTrim( SE1->E1_ORDPAGO) <> "" // cheque usado en una OP
                    cStr  := OemToAnsi(STR0118) +AllTrim( SE1->E1_ORDPAGO)
                ElseIf SE1->E1_STATUS <> "R"
                    cStr  := OemToAnsi(STR0119)+Dtoc(SE1->E1_BAIXA) //"Acreditado el "
                Else
                    cStr  := OemToAnsi(STR0120)+Dtoc(SE1->E1_BAIXA) //"Rechazado el "
                Endif
            Else
                cStr  := OemToAnsi(STR0121)//"Desconocida"
            Endif
            Aadd(aColsRC,Array(len(aHeaderRC)))
            nZ      := nZ + 1
            aColsRC[nZ][1] := AllTrim(SEL->EL_TIPO)+"  "+SEL->EL_PREFIXO+SEL->EL_NUMERO
            aColsRC[nZ][2] := TRANSform(SEL->EL_VALOR,cPict)
            aColsRC[nZ][3] := SEL->EL_MOEDA
            aColsRC[nZ][4] := cStr
            aColsRC[nZ][5] := TRANSform( SEL->EL_VLMOED1,cPict)
            nVlrAcr += SEL->EL_VLMOED1
        EndIf
    ElseIf (ALLTRIM(SEL->EL_TIPO) $ "TF,EF") .or. ;
            (ALLTRIM(SEL->EL_TIPO) $ MV_CRNEG+","+MVRECANT .And. ALLTRIM(SEL->EL_TIPODOC)="TB")
        Aadd(aColsRC,Array(len(aHeaderRC)))
        nZ      := nZ + 1
        aColsRC[nZ][1] := AllTrim(SEL->EL_TIPO)+"  "+SEL->EL_PREFIXO+SEL->EL_NUMERO
        aColsRC[nZ][2] := TRANSform(SEL->EL_VALOR,cPict)
        aColsRC[nZ][3] := SEL->EL_MOEDA
        aColsRC[nZ][4] := OemToAnsi(STR0119)+Dtoc(SEL->EL_DTDIGIT) //"Acreditado el
        aColsRC[nZ][5] := TRANSform( SEL->EL_VLMOED1,cPict)
        nVlrAcr += SEL->EL_VLMOED1
    EndIf
    SEL->(DbSkip())
Enddo

@ 114,153 To 295,606 Dialog oDialogRC Title OemToAnsi( STR0122)+" "+AllTrim(aCols[oLbx:nAt][2])  // "Detalles"

If Len(aColsRC) == 0
    aColsRC := Array(1,Len(aHeaderRC))
    Afill( aColsRC[1], " ") // para nao dar erro no listbox, qdo o aColsRC contem so NIL's.
Endif
oLbxRC := RDListBox(0.5, 0.5, 220, 70, aColsRC, aHeaderRC )

@ 82,010 SAY OemToAnsi(STR0123) + Trans(nVlrFin,cPict) SIZE 80,10 // "Deuda Financiera: "
@ 82,110 SAY OemToAnsi(STR0124) + Trans(nVlrAcr,cPict) SIZE 80,10 // "Acreditado: "

Activate Dialog oDialogRC CENTERED

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun??o    ³ DetRecFor()³ Autor ³ Leonardo Ruben      ³ Data ³ 08/11/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri??o ³ Detalhes (double click no ListBox da deuda do fornecedor)  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function DetRecFor()

//Generase un aColsRC para informar los cheques de la orden de pago
Local aHeaderRC := {}
Local aColsRC   := {}
Local nZ        := 0
Local nVlrVen   := 0
Local nVlraVe   := 0
Local nVlrDeb   := 0
Local nVlrAcr   := 0
Local cStr
Local cPagAnt

AADD(aHeaderRC, OemToAnsi(STR0114)) // "Cheque"
AADD(aHeaderRC, OemToAnsi(STR0081)) // "Valor"
AADD(aHeaderRC, OemToAnsi(STR0052)) // "Moneda"
AADD(aHeaderRC, OemToAnsi(STR0115)) // "Situacao"
AADD(aHeaderRC, OemToAnsi(STR0112)+MV_MOEDA1) // "Valor en "

DbSelectArea("SEK")
DbSetOrder(1)
cPagAnt := Subs( AllTrim(aCols[oLbx:nAt][2]), 9)
DbSeek( xFilial("SEK")+cPagAnt)
While SEK->EK_ORDPAGO == cPagAnt .And. &cCondSEK
    
    //Verifica se agregou por Fornecedor
    If If(lAgregSEK .and. !Empty(SEK->EK_FORNEPG), ;
            SEK->EK_FORNEPG == mv_par01 .And. SEK->EK_LOJAPG == mv_par02, ;
            SEK->EK_FORNECE == mv_par01 .And. SEK->EK_LOJA   == mv_par02  ) .And. ;
            ( AllTrim(SEK->EK_TIPO) $ MVCHEQUES + ",TF,EF"  .OR. ;
            ( AllTrim(SEK->EK_TIPO) $ MV_CPNEG + "," + MVPAGANT .And. ;
            Alltrim(SEK->EK_TIPODOC)=="TB") )   
        
        SE2->(DbSetOrder(1))
        SE2->(DbSeek( xFilial("SE2")+SEK->EK_PREFIXO+SEK->EK_NUM+SEK->EK_PARCELA+SEK->EK_TIPO ))
        Aadd(aColsRC,Array(len(aHeaderRC)))
        nZ++
        aColsRC[nZ,1] := AllTrim(SEK->EK_TIPO)+"  "+SEK->EK_PREFIXO+SEK->EK_NUM
        aColsRC[nZ,2] := TRANSform(SEK->EK_VALOR,cPict)
        aColsRC[nZ,3] := SEK->EK_MOEDA
        aColsRC[nZ,5] := TRANSform( SEK->EK_VLMOED1,cPict)
        IF SE2->(Found()) .And. SE2->E2_SALDO > 0.00
            If SE2->E2_VENCTO >= dDataBase
                nVlraVe += SEK->EK_VLMOED1
                cStr    := OemToAnsi(STR0125)+Dtoc(SE2->E2_BAIXA) //"Debito"
            Else
                nVlrVen += SEK->EK_VLMOED1
                cStr    := OemToAnsi(STR0126)+Dtoc(SE2->E2_VENCTO) //"Sin Debitar "
            EndIf
            aColsRC[nZ,4] := cStr
        ELSEIF SE2->(Found())
            nVlrAcr := nVlrAcr + SEK->EK_VLMOED1
            aColsRC[nZ,4] := OemToAnsi(STR0127)+Dtoc(SE2->E2_BAIXA) //"Debitado el "
        Else
            nVlrDeb += SEK->EK_VLMOED1
            aColsRC[nZ,4] := OemToAnsi(STR0119)+Dtoc(SEK->EK_DTDIGIT) //"Acreditado el
        Endif
    Endif
    
    SEK->(DbSkip())
Enddo

@ 114,153 To 302,606 Dialog oDialogRC Title OemToAnsi( STR0122)+" "+AllTrim(aCols[oLbx:nAt][2])  // "Detalles"

If Len(aColsRC) == 0
    aColsRC := Array(1,Len(aHeaderRC))
    Afill( aColsRC[1], " ") // para nao dar erro no listbox, qdo o aColsRC contem so NIL's.
Endif
oLbxRC := RDListBox(0.5, 0.5, 220, 70, aColsRC, aHeaderRC )

@ 80,010 SAY OemToAnsi(STR0128) + Trans(nVlrVen,cPict) SIZE 80,10 // "Vencido: "
@ 87,010 SAY OemToAnsi(STR0129) + Trans(nVlraVe,cPict) SIZE 80,10 // "A vencer: "
@ 80,110 SAY OemToAnsi(STR0130) + Trans(nVlrDeb,cPict) SIZE 80,10 // "Debitado: "

Activate Dialog oDialogRC CENTERED

Return