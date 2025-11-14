#INCLUDE "Protheus.ch"
#INCLUDE "ATFA010.CH" 
#Include "ApWizard.ch"   

#DEFINE OPC_CONVERSAO 4 

Static lA010Brow
Static lA010Brwt
Static aParamAuto := {}
// ******************************
// Controle de multiplas moedas  **
// ******************************
Static lMultMoed := FindFunction("AtfMoedas")
                                           

//Controle de AVP de Ativo
STATIC lAvpAtf := .F.
STATIC lAvpAtf2 := NIL

//Variaveis para importação da Classificação Contábil
Static __aEtapa   := {}     
Static __lExcImp  := .F.
Static __cProcPrinc := "ATFA010"

Static aDescExt := {}

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ATFA010    ³ Autor ³ Claudinei M. Benzi    ³ Data ³ 01/08/93 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de atualiza‡„o de Ativos Imobilizados               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gen‚rico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³  DATA  ³ BOPS ³Program.³               ALTERACAO                      ³±±
±±ÃÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³03.06.98³      ³Eduardo ³ Desenvolvimento do CIAP                      ³±±
±±³22.06.98³      ³Alice   ³ Incluir os STRs                              ³±±
±±³20.08.98³      ³Alice   ³ Nao gravar se os campos obrigatorios nao esti³±±
±±³        ³      ³        ³ res preenchidos.BOPS 17237 A                 ³±±
±±³02.09.98³      ³Alice   ³ Tratar o tipo N5_TIPO="O"                    ³±±
±±³09.09.98³12479A³Alice   ³Nao gerar lacto na Alteracao                  ³±±
±±³02.12.98³      ³Alice   ³Tratar as opcoes de repetir ou nao a chapa    ³±±
±±³29.12.98³18099a³Alice   ³Emitir help ("AF010CTVAZ") qdo as contas nao  ³±±
±±³        ³      ³        ³estiverem cadastradas e confirmar a aquisicao.³±±
±±³07.04.99³      ³Alice   ³Alteracao na funcao af010Comp.                ³±±
±±³12.04.99³      ³Alice   ³Alteracao de macro para PROTHEUS.             ³±±
±±³28.10.99³      ³Alice   ³Tratar GetSX8Num                              ³±±
±±³03.11.99³      ³Alice   ³Tratar GetSX8Num na copia                     ³±±
±±³17.01.00³      ³Alice   ³Verificar se fim de arquivo                   ³±±
±±³01.09.09³      ³William ³Alteracao da Funcao ATFMOD3() para permitir a ³±±
±±³        ³      ³        ³edicao dos campos das abas 'Saude' e 'Imoveis'³±±
±±³        ³      ³        ³ao alterar um bem.							  ³±±
±±ÀÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ATFA010(xAutoCab,xAutoItens,nOpcAuto,xParamAuto)

Local lDefTop 	:= .F.
Local lCond		:= !Empty(Alltrim(SuperGetMv("MV_N3TPNEG",.F.,"")))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restringe acesso somente  ³
//³ ao SIGAATF                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(AMIIn(1,19,39,42))
	Return
Endif

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Variaveis para rotina automatica    ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Private lAtfAuto  := ( ValType(xAutoCab) == "A"  .And. ValType(xAutoItens) == "A" )
Private aAutoCab  := {}
Private aAutoItens := {}    

aParamAuto := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variáveis utilizadas pela inclusao ³
//³ de bem pelo F3 do campo "Bem MNT"  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private lFrota    := .F.
Private lDestMS   := .F.
Private lDestMS2  := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Vari veis          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCodigo := ""
Private aPos    := {  8,  4, 11, 74 }
Private lCab    := .T.
Private nCampos	:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Estas vari veis informar„o se o processo de abertura e fechamento do   ³
//³  cprova ser„o feitos pelo atfa010 ou pelo programa externo que          ³
//³  chamou o atfa010. No programa chamador, lHeader e lTrailler ser„o      ³
//³  sinalizados com .F., informando que o programa chamador far  a         ³
//³  abertura e o fechamento do cprova.                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lContabiliza    := .T.
lHeader         := .T.
lTrailler       := .T.
cLoteAtf        := ""
cPadrao         := ""
lPadrao         := .F.
nTotal          := 0
cArquivo        := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Esta vari vel serve como sem foro para copia ou repeti‡„o de bens. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private lCopia  := .F.

Private lCprova := .F.     	// Controla a contabiliza‡„o
Private lClassifica := .F.		// Para compatibilizar com a Classificacao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Esta variavel armazena o valor original de nCnt para         ³
//³ permitir altera‡„o do campo tipo apenas em linhas novas.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nOriginal := 0
Private lCriaAuto := .F.     //Se .t. permitir a copia de varios bens

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa                   ³
//³ ----------- Elementos contidos por dimensao ------------                  ³
//³ 1. Nome a aparecer no cabecalho                                           ³
//³ 2. Nome da Rotina associada                                               ³
//³ 3. Usado pela rotina                                                      ³
//³ 4. Tipo de Transa‡„o a ser efetuada                                       ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados                          ³
//³    2 - Simplesmente Mostra os Campos                                      ³
//³    3 -Inclui registros no Bancos de Dados                                 ³
//³    4 - Altera o registro corrente                                         ³
//³    5 - Remove o registro corrente do Banco de Dados                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aRotina := MenuDef(.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Vari veis para filtro do browse ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aIndexFil		:= {}	
Private bFiltraBrw
Private cFilPad		:= ".T."
Private cFilEsp		:= ""
Private cFilter    := Nil

#IFDEF TOP
	lDefTop := !(TcSrvType() == "AS/400" .Or. TcSrvType() == "iSeries")
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada ao atualizador de help de campos                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetHelp()

AjustaSx1("AFA010")

//AVP
//Verifica se o AVP do ATF esta ativo
lAvpAtf := If(FindFunction("AFAvpAtf"),AFAvpAtf(),.f.)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa tecla F12 para ativar parametros de lan‡amentos contab.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetKey( VK_F12, { || Pergunte("AFA010",.T.) } )
		  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as perguntas selecionadas                                         ³
//³ mv_par01 - Se mostra ou n„o os lan‡amentos cont beis                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("AFA010",.F.)

Private cMoedaAtf := GetMV("MV_ATFMOEDA")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro := STR0007  //"Atualiza‡„o de Ativos Imobilizados"
Default lA010Brow := ExistBlock("A010BROW")
Default lA010Brwt := ExistBlock("A010BRWT")
cChave := IndexKey()

//PONTO DE ENTRADA - FILBROWSE
If lA010Brow
	cFilEsp := ExecBlock( "A010BROW", .F., .F. )
	cFilPad := IIF(ValType(cFilEsp) == "C", cFilEsp, cFilPad )
EndIf

//PONTO DE ENTRADA - MBROWSE
If lA010Brwt
	cFilter := ExecBlock( "A010BRWT", .F., .F. )
	cFilter := IIF(ValType(cFilter) == "C", cFilter, Nil )
Endif

//PONTO DE ENTRADA - ALTERAÇÃO INDICE
If ExistBlock("AF010BRO") 
	cChave := ExecBlock("AF010BRO",.F.,.F.,{cChave})
Endif  
AjustaSx3("N3_VORIG1", {{"X3_VALID",;
			 					{ || 'IIf(!aCols[n][1] $ "05,' + Alltrim(SuperGetMv("MV_N3TPNEG",.F.,"")) + '"' + If(!Empty(Alltrim(SuperGetMv("MV_N1TPNEG",.F.,""))),' .And. !M->N1_PATRIM $ "'+ Alltrim(SuperGetMv("MV_N1TPNEG",.F.,"")) + '"', "") + ",POSITIVO(),.T.) .AND. AF010VALOR() .AND. AF010CONV()"}}},;
			 { || !Empty(Alltrim(SuperGetMv("MV_N3TPNEG",.F.,""))) .And. !"N1_PATRIM" $ X3_VALID } )
			 
AjustaSx3("N3_VORIG2", {{"X3_VALID",;
			 					{ || 'IIf(!aCols[n][1] $ "05,' + Alltrim(SuperGetMv("MV_N3TPNEG",.F.,"")) + '"' + If(!Empty(Alltrim(SuperGetMv("MV_N1TPNEG",.F.,""))),' .And. !M->N1_PATRIM $ "'+ Alltrim(SuperGetMv("MV_N1TPNEG",.F.,"")) + '"', "") + ",POSITIVO(),.T.) .AND. AF010VALOR() .AND. AF010CONV()"}}},;
			 { || !Empty(Alltrim(SuperGetMv("MV_N3TPNEG",.F.,""))) .And. !"N1_PATRIM" $ X3_VALID } )

AjustaSx3("N3_VORIG3", {{"X3_VALID",;
			 					{ || 'IIf(!aCols[n][1] $ "05,' + Alltrim(SuperGetMv("MV_N3TPNEG",.F.,"")) + '"' + If(!Empty(Alltrim(SuperGetMv("MV_N1TPNEG",.F.,""))),' .And. !M->N1_PATRIM $ "'+ Alltrim(SuperGetMv("MV_N1TPNEG",.F.,"")) + '"', "") + ",POSITIVO(),.T.) .AND. AF010VALOR() .AND. AF010CONV()"}}},;
			 { || !Empty(Alltrim(SuperGetMv("MV_N3TPNEG",.F.,""))) .And. !"N1_PATRIM" $ X3_VALID } )

AjustaSx3("N3_VORIG4", {{"X3_VALID",;
			 					{ || 'IIf(!aCols[n][1] $ "05,' + Alltrim(SuperGetMv("MV_N3TPNEG",.F.,"")) + '"' + If(!Empty(Alltrim(SuperGetMv("MV_N1TPNEG",.F.,""))),' .And. !M->N1_PATRIM $ "'+ Alltrim(SuperGetMv("MV_N1TPNEG",.F.,"")) + '"', "") + ",POSITIVO(),.T.) .AND. AF010VALOR() .AND. AF010CONV()"}}},;
			 { || !Empty(Alltrim(SuperGetMv("MV_N3TPNEG",.F.,""))) .And. !"N1_PATRIM" $ X3_VALID } )

AjustaSx3("N3_VORIG5", {{"X3_VALID",;
			 					{ || 'IIf(!aCols[n][1] $ "05,' + Alltrim(SuperGetMv("MV_N3TPNEG",.F.,"")) + '"' + If(!Empty(Alltrim(SuperGetMv("MV_N1TPNEG",.F.,""))),' .And. !M->N1_PATRIM $ "'+ Alltrim(SuperGetMv("MV_N1TPNEG",.F.,"")) + '"', "") + ",POSITIVO(),.T.) .AND. AF010VALOR() .AND. AF010CONV()"}}},;
			 { || !Empty(Alltrim(SuperGetMv("MV_N3TPNEG",.F.,""))) .And. !"N1_PATRIM" $ X3_VALID } )

AjustaSx3("N3_TIPO", {	{"X3_VALID",;
			 			 		{ || 'ExistCpo("SX5","G1"+M->N3_TIPO) .AND. AF010TIPO().AND.AF010CHAV().AND.AF010AQUIS()' }}},;
			 { || ! "ExistCpo" $ X3_VALID } )
AjustaSx3( "N3_DINDEPR"	,	{{"X3_VALID",;
									 {|| 'M->N3_DINDEPR >= M->N1_AQUISIC'}}},;
			 {||! "ExistCpo" $ X3_VALID} )

AjustaSx3( "N1_TPCUSTD"	,	{{"X3_WHEN" , {|| '' }}},{|| ! "ExistCpo" $ X3_WHEN } )
AjustaSx3( "N1_TPCUSTD"	,	{{"X3_VALID", {|| '' }}},{|| ! "ExistCpo" $ X3_VALID } )

AjustaSx3( "N1_CODCUSD"	,	{{"X3_WHEN", {|| 'Empty( M->N1_TPCUSTD ) .Or. M->N1_TPCUSTD = "4"'}}},{|| ! "ExistCpo" $ X3_WHEN } )
AjustaSx3( "N1_TPBEM"	,	{{"X3_WHEN", {|| 'Empty( M->N1_TPCUSTD ) .Or. M->N1_TPCUSTD = "4"'}}},{|| ! "ExistCpo" $ X3_WHEN } )
AjustaSx3( "N1_TPOUTR"	,	{{"X3_WHEN", {|| 'Empty( M->N1_TPCUSTD ) .Or. M->N1_TPCUSTD = "4"'}}},{|| ! "ExistCpo" $ X3_WHEN } )
AjustaSx3( "N1_CODRGI"	,	{{"X3_WHEN", {|| 'Empty( M->N1_TPCUSTD ) .Or. M->N1_TPCUSTD = "4"'}}},{|| ! "ExistCpo" $ X3_WHEN } )
AjustaSx3( "N1_NOMCART"	,	{{"X3_WHEN", {|| 'Empty( M->N1_TPCUSTD ) .Or. M->N1_TPCUSTD = "4"'}}},{|| ! "ExistCpo" $ X3_WHEN } )
AjustaSx3( "N1_AREA"	,	{{"X3_WHEN", {|| 'Empty( M->N1_TPCUSTD ) .Or. M->N1_TPCUSTD = "4"'}}},{|| ! "ExistCpo" $ X3_WHEN } )
AjustaSx3( "N1_REDE"	,	{{"X3_WHEN", {|| 'Empty( M->N1_TPCUSTD ) .Or. M->N1_TPCUSTD = "4"'}}},{|| ! "ExistCpo" $ X3_WHEN } )
AjustaSx3( "N1_LOGIMOV"	,	{{"X3_WHEN", {|| 'Empty( M->N1_TPCUSTD ) .Or. M->N1_TPCUSTD = "4"'}}},{|| ! "ExistCpo" $ X3_WHEN } )
AjustaSx3( "N1_NRIMOV"	,	{{"X3_WHEN", {|| 'Empty( M->N1_TPCUSTD ) .Or. M->N1_TPCUSTD = "4"'}}},{|| ! "ExistCpo" $ X3_WHEN } )
AjustaSx3( "N1_COMIMOV"	,	{{"X3_WHEN", {|| 'Empty( M->N1_TPCUSTD ) .Or. M->N1_TPCUSTD = "4"'}}},{|| ! "ExistCpo" $ X3_WHEN } )
AjustaSx3( "N1_BAIIMOV"	,	{{"X3_WHEN", {|| 'Empty( M->N1_TPCUSTD ) .Or. M->N1_TPCUSTD = "4"'}}},{|| ! "ExistCpo" $ X3_WHEN } )
AjustaSx3( "N1_MUNIMOV"	,	{{"X3_WHEN", {|| 'Empty( M->N1_TPCUSTD ) .Or. M->N1_TPCUSTD = "4"'}}},{|| ! "ExistCpo" $ X3_WHEN } )
AjustaSx3( "N1_SIGLAUF"	,	{{"X3_WHEN", {|| 'Empty( M->N1_TPCUSTD ) .Or. M->N1_TPCUSTD = "4"'}}},{|| ! "ExistCpo" $ X3_WHEN } )
AjustaSx3( "N1_CEPIMOV"	,	{{"X3_WHEN", {|| 'Empty( M->N1_TPCUSTD ) .Or. M->N1_TPCUSTD = "4"'}}},{|| ! "ExistCpo" $ X3_WHEN } )

AjustaSx3( "N1_APOLICE"	,	{{"X3_VALID", {|| "Vazio() .Or. Iif(FindFunction('AF010AApol'),AF010AApol(),.T.)"}}},{|| ! "ExistCpo" $ X3_VALID } )
AjustaSx3( "N1_TPBEM"	,	{{"X3_VALID", {|| "Vazio() .Or. Iif(FindFunction('AF010ATpBm'),AF010ATpBm(),.T.)"}}},{|| ! "ExistCpo" $ X3_VALID } )
AjustaSx3( "N1_CODBEM"	,	{{"X3_VALID", {|| "Vazio() .Or. Iif(FindFunction('AF010ACMnt'),AF010ACMnt(),.T.)"}}},{|| ! "ExistCpo" $ X3_VALID } )

//Verifica se o Ativo está atualizado
If FindFunction('ATFXKERNEL')
	ATFXKERNEL()
Else
	Help(" ",1,"ATFNOKER",,STR0036,1,0)//"Modulo SIGAATF desatualizado, por favor atualizar o ultimo update"
	cHelp := STR0036 //"Modulo SIGAATF desatualizado, por favor atualizar o ultimo update"
	cHelp := replace(cHelp,CRLF,' ')
	Final(cHelp)	
EndIf 

//Utiliza FilBrowse somente quando o ambiente não for TOP.
If !lDefTop	
	bFiltraBrw := { || FilBrowse("SN1",@aIndexFil,@cFilPad) }
	dbSelectArea("SN1")
	Eval(bFiltraBrw)
Endif

If lAtfAuto
	aAutoCab := xAutoCab
	aAutoItens := xAutoItens
	aParamAuto := IIf(xParamAuto<>NIL,xParamAuto,{})
	//Carrega os paremetros passados pela execauto
	AF010PerAut()
	MBrowseAuto(nOpcAuto,Aclone(aAutoCab),"SN1")
Else
	mBrowse( 6, 1,22,75,"SN1",,"N1_BAIXA",22,,, AtfLegenda("SN1"),,,,,,,,Iif(lDefTop,cFilter,Nil))
EndIf

Set Key VK_F12 To

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza o filtro MBROWSE                              		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lDefTop
	EndFilBrw("SN1",aIndexFil)
Endif

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AF010Visua  ³ Autor ³ Claudinei M. Benzi    ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para visualiza‡„o dos Ativos Imobilizados           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void AF010Visua(ExpC1,ExpN1)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                     ³±±
±±³          ³ ExpN1 = Numero do registro                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010Visua(cAlias,nReg,nOpc)

Local nOpca := 0,bCampo,nCnt := 0
Local nBaixado:=0
Local nSaveSx8Len := GetSx8Len()
Local nI := 1

Local aRateio	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aTELA[0][0],aGETS[0],nUsado:=0,lTab := .F.
Private cSavScrVT,cSavScrVP,cSavScrHT,cSavScrHP,;
CurLen,nPosAtu:=0,nPosAnt:=9999,nColAnt:=9999

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³lClassifica deve ser Private.Esta rotina de visualizacao e chamada em ou-³
//³tros processos. Inicializa com "F" p/ nao acionar o botao de Cria Automa-³
//³tico na visualizacao do bem.                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private lClassifica := .F.
bCampo   := { |nCPO| Field(nCPO) }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva a integridade dos campos de Bancos de Dados            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cAlias)

IF Reccount() == 0
	Return (.T.)
End  

If SN1->N1_FILIAL != cFilial
	HELP(" ",1,"A000FI")
	Return (.T.)
End  

RegToMemory("SN1", .F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aHeader[0],Continua

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva a integridade dos campos de Bancos de Dados            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAlias1 := "SN3"

dbSelectArea("SX2")
dbSeek(cAlias1)

atfx3( cAlias1 , @aHeader)


dbSelectArea(cAlias1)
dbSetOrder( 1 )
dbSeek(cFilial+SN1->N1_CBASE+SN1->N1_ITEM)
nSavRegSN3 := Recno()

While !Eof() .And. xFilial("SN1") + SN1->N1_CBASE + SN1->N1_ITEM == SN3->N3_FILIAL + SN3->N3_CBASE + SN3->N3_ITEM
    IF Val( SN3->N3_BAIXA ) # 0
        nBaixado++
    End
    nCnt++
    dbSkip()
End

If nCnt == 0 .And. nBaixado == 0
	HELP(" ",1,"AF010NITEM")
	While GetSx8Len() > nSaveSx8Len
		RollBackSX8()
	End
	Return .T.
End

Private aCols[nCnt][Len(aHeader)+1]

dbSelectArea("SX3")
DbSetOrder(1)
SX3->(dbSeek( cAlias1 ))
nSavRegSX3 := SX3->(Recno())

dbSelectArea(cAlias1)
dbSetOrder( 1 )
dbGoTo(nSavRegSN3)

nCnt := 0

While !Eof() .And. xFilial("SN1") + SN1->N1_CBASE + SN1->N1_ITEM == SN3->N3_FILIAL + SN3->N3_CBASE + SN3->N3_ITEM
    nCnt++
    nUsado:=0

	For nI:=1 to Len(aHeader)
	    nUsado++
        If !(Alltrim(aHeader[nI][2]) $ "N3_REC_WT|N3_ALI_WT" )
		    If aHeader[nI][10] # "V" 
	    	     aCOLS[nCnt][nI] := &(cAlias1+"->"+ (aHeader[nI][2]))
	        Else
		         aCOLS[nCnt][nI] := CriaVar(AllTrim(aHeader[nI][2]))   
            EndIf
         Else
           	If aHeader[nI][2] == "N3_REC_WT"
    	        aCOLS[nCnt][nI] := SN3->(Recno())    
       		ElseIf aHeader[nI][2] == "N3_ALI_WT"
           		aCOLS[nCnt][nI] :="SN3"    
           	EndIf	
        Endif
        
        SX3->(dbSkip())
    Next
    
    aCOLS[nCnt][nUsado+1] := .F.
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Funcao para preencher array de rateio                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If FindFunction("AFXVerRat") .And. AFXVerRat()
	    If SN3->N3_RATEIO == "1" .and. !Empty(SN3->N3_CODRAT)  
	    	AF010LoadR(aRateio,SN3->N3_CODRAT,nCnt)
	    EndIf
    Endif
    
    DbSelectArea(cAlias1)
    DbSkip()
End  


Curlen := 70-nUsado
dbSelectArea(cAlias1)
dbGoTo(nSavRegSN3)

nOpca := AtfMod3(nReg,nOpc,,,,nSaveSx8Len,,,,,aRateio)

If Select("TRBSND") >= 1								/// SE MOVIMENTOU RESPONSAVEIS O ALIAS TRBSND ESTARA ABERTO
	Af190GrvSND(nOpc,nOpca,SN1->N1_CBASE,SN1->N1_ITEM)
Endif

Return(nOpca)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AF010Alter  ³ Autor ³ Claudinei M. Benzi    ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa exclusivo ao ATFA010 para altera‡„o                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ Void AF010Alter(ExpC1,ExpN1)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                     ³±±
±±³          ³ ExpN1 = Numero do registro                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ATFA010                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function af010Alter( cAlias,nReg,nOpc )
Local bCampo
Local nOpca := 0
Local nCnt := 0
Local nPosItem	:= 1
Local nSavRegSn3
Local nSavRegSx3
Local nBaixados	  :=0
Local nSaveSx8Len := GetSx8Len()
Local nI := 1 
Local lCcdp := GetMv("MV_ATFCCDP",.F.,.F.) 
Local lSCdp := GetMv("MV_ATFSCDP",.F.,.F.) 
Local lCVDP := GetMv("MV_ATFCVDP",.F.,.F.) 
Local lAF010Alt := ExistBlock("AF010ALT")
Local aRateio	:= {}  
Local aRecBaixa := {}

//Integração
Local lIntATFA10 		:= FindFunction("GETROTINTEG") .And. FindFunction("FwHasEAI") .And. FWHasEAI("ATFA010",.T.,,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aAlter:={}
Private aTELA[0][0],aGETS[0],nUsado:=0
Private nOldTam := ""
bCampo := { |nCPO| Field(nCPO) }
lCriaAuto := .F.
nHdlPrv		:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva a integridade dos campos de Bancos de Dados            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea(cAlias)
dbSetOrder(1)

IF Reccount() == 0
    Return (.T.)
End
IF N1_FILIAL != cFilial
    Help(" ",1,"A000FI")
    Return (.T.)
End  


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aHeader[0],Continua
Private cSavScrVT,cSavScrVP,cSavScrHT,cSavScrHP,;
CurLen,nPosAtu:=0,nPosAnt:=9999,nColAnt:=9999

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva a integridade dos campos de Bancos de Dados            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RegToMemory("SN1", .F.)

cAlias1 := "SN3"
dbSelectArea("SX2")
dbSeek( cAlias1 )

If Type('lAtfAuto')== "U" .Or. !lAtfAuto
	atfx3(cAlias1 , @aHeader)
Else   
	Atf010X3(cAlias1,@aHeader)
EndIf	

//Verifica se os campos N3_CCUSTO e N3_CCDESP terao o mesmo valor.
If lCcdp
	For nI := 1 to Len(aHeader)
		If		AllTrim(aHeader[nI][2]) == "N3_CCUSTO"
			//Adiciona a validação do Centro de Custo.
			aHeader[nI][6] := AllTrim(aHeader[nI][6])+ " .and. AF010ChkCc('N3_CCDESP')"
		ElseIf	AllTrim(aHeader[nI][2]) == "N3_CCDESP"
			//Adiciona a validação do Centro de Custo.
			aHeader[nI][6] := AllTrim(aHeader[nI][6])+ " .and. AF010ChkCc('N3_CCUSTO')"
		Endif 	
	Next nI  
Endif

//Verifica se os campos N3_SUBCTA e N3_SUBCDEP terao o mesmo valor.
If lSCDP
	For nI := 1 to Len(aHeader)
		If		AllTrim(aHeader[nI][2]) == "N3_SUBCTA"
			//Adiciona a validação do Item Contabil.
			aHeader[nI][6] := AllTrim(aHeader[nI][6])+ " .and. AF010AChSC('N3_SUBCDEP')"
		ElseIf	AllTrim(aHeader[nI][2]) == "N3_SUBCDEP"
			//Adiciona a validação do Item Contabil.
			aHeader[nI][6] := AllTrim(aHeader[nI][6])+ " .and. AF010AChSC('N3_SUBCTA')"
		Endif 	
	Next nI  
Endif

//Verifica se os campos N3_CLVL e N3_CLVLDEP terao o mesmo valor.
If lCVDP
	For nI := 1 to Len(aHeader)
		If		AllTrim(aHeader[nI][2]) == "N3_CLVL"
			//Adiciona a validação da Classe Valor.
			aHeader[nI][6] := AllTrim(aHeader[nI][6])+ " .and. AF010AChCV('N3_CLVLDEP')"
		ElseIf	AllTrim(aHeader[nI][2]) == "N3_CLVLDEP"
			//Adiciona a validação da Classe Valor.
			aHeader[nI][6] := AllTrim(aHeader[nI][6])+ " .and. AF010AChCV('N3_CLVL')"
		Endif 	
	Next nI  
Endif

bCampo   := { |nCPO| Field(nCPO) }

dbSelectArea(cAlias1)
dbSetOrder( 1 )
dbSeek(cFilial+SN1->N1_CBASE+SN1->N1_ITEM)

If Empty(SN3->N3_CCONTAB)
	//"Classificação não efetuada."###"Favor fazer a classificação pela rotina de"###"Classificação de Compras."
	Help(" ",1,"NAOCLASS",,STR0026+CRLF+STR0027+CRLF+STR0028,1,0)		
	Return .F.
EndIf

nSavRegSN3 := Recno()
While !Eof() .And. xFilial("SN1")+SN1->N1_CBASE+SN1->N1_ITEM == SN3->N3_FILIAL+SN3->N3_CBASE+SN3->N3_ITEM
    IF Val( SN3->N3_BAIXA ) # 0
        nBaixados ++
    Else
        nCnt++
    End
    dbSkip()
End

nOriginal := nCnt

If nCnt == 0 .And. nBaixados == 0
	Help( " ",1,"AF010NITEM" )
	While GetSx8Len() > nSaveSx8Len
		RollBackSX8()
	End
	Return .T.
End

// Nao altera bem totalmente baixado
IF nCnt == 0 .And. nBaixados > 0
	Help(" ",1,"AF010JABAI")
  	While GetSx8Len() > nSaveSx8Len
		RollBackSX8()
	End
	Return .T.
End

//Não Altera bens Bloqueados
If SN1->(FieldPos("N1_STATUS")) > 0
    If SN1->N1_STATUS $ '2/3'
		Help(" ",1,"AF010BLOQ")
	  	While GetSx8Len() > nSaveSx8Len
			RollBackSX8()
		End
		Return .T.
	EndIf
EndIf

If FindFunction("ATFXVerPrj") .And. ATFXVerPrj(SN1->N1_CBASE,SN1->N1_ITEM, .T. )
	Return .T.
EndIf

//AVP2 
//Verifica se o bem foi gerado por AVP Parcela
If Alltrim(SN1->N1_ORIGEM) == 'ATFA460'
	Help(" ",1,"AF010A460A",,STR0145 ,1,0)  //'Este ativo foi gerado a partir do processo de constituição de provisão. Este tipo de ativo não poderá ser alterado'
  	While GetSx8Len() > nSaveSx8Len
		RollBackSX8()
	Enddo
	Return .T.
Endif		


Private aCols[nCnt][Len(aHeader)+1]
nUsado:=Len(aHeader)

dbSelectArea("Sx3")
DbSetOrder(1)
dbSeek( cAlias1 )
nSavRegSX3 := Recno()

dbSelectArea(cAlias1)
dbSetOrder( 1 )
dbSeek(cFilial+SN1->N1_CBASE+SN1->N1_ITEM)
nCnt := 0
While !Eof() .And. xFilial("SN1")+SN1->N1_CBASE+SN1->N1_ITEM == SN3->N3_FILIAL+SN3->N3_CBASE+SN3->N3_ITEM
	// Baixas nao devem aparecer na tela
	IF Val( SN3->N3_BAIXA ) # 0  
		aAdd(aRecBaixa, SN3->(Recno()) )	
		dbSkip()
		Loop
	End
	nCnt++
    
  	For nI := 1 to Len(aHeader)
    	
		If Type('lAtfAuto') <> "U" .And. lAtfAuto //para rotina automatica carrega somente os campos que estao no aitens.
			nPosItem := Ascan(aAutoItens[1],{|aValorItem | Alltrim(aValorItem[1]) == AllTrim(aHeader[nI][2])})
		EndIf
			
		If nPosItem <> 0 .Or. (lAtfAuto .And. (Alltrim(aHeader[nI][2]) == "N3_SEQ"  .Or. Rtrim(aHeader[nI][2]) == "N3_CBASE" .Or. Rtrim(aHeader[nI][2])== "N3_ITEM"))
		
			If !(Alltrim(aHeader[nI][2]) $ "N3_REC_WT|N3_ALI_WT" )
				If aHeader[nI][10] # "V" 
   	     		aCOLS[nCnt][nI] := &(cAlias1+"->"+ (aHeader[nI][2]))
     			Else
         		aCOLS[nCnt][nI] := CriaVar(AllTrim(aHeader[nI][2]))   
	           	EndIf
    	 	Else
				If aHeader[nI][2] == "N3_REC_WT"
					aCOLS[nCnt][nI] := SN3->(Recno())
				ElseIf aHeader[nI][2] == "N3_ALI_WT"
					aCOLS[nCnt][nI] :="SN3"    
				EndIf	
			Endif
		
		End
			
  	Next
  
	aCOLS[nCnt][Len(aHeader)+1] := .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Funcao para preencher array de rateio                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	    
 	If FindFunction("AFXVerRat") .And. AFXVerRat()
	    If SN3->N3_RATEIO == "1" .and. !Empty(SN3->N3_CODRAT)  
	    	AF010LoadR(aRateio,SN3->N3_CODRAT,nCnt)
	    EndIf
    Endif
    
	DbSelectArea( cAlias1 )
	DbSkip()
End

If nCnt == 0
	HELP(" ",1,"AF010NITEM")
	While GetSx8Len() > nSaveSx8Len
		RollBackSX8()
	End

	Return .T.
End

Curlen := 70-Len(aHeader)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Verifica se o registro n„o est  em uso por outra esta‡„o. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SoftLock("SN1")
	While GetSx8Len() > nSaveSx8Len
		RollBackSX8()
	End

	Return .T.
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array contendo os campos que podem ser alterados pelo GetDados            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAlter:={}
AAdd(aAlter,"N3_TIPO")
AAdd(aAlter,"N3_HISTOR")
AAdd(aAlter,"N3_DINDEPR")
AAdd(aAlter,"N3_CCUSTO")
AAdd(aAlter,"N3_INDICE1")
AAdd(aAlter,"N3_INDICE2")
AAdd(aAlter,"N3_INDICE3")
AAdd(aAlter,"N3_INDICE4")
AAdd(aAlter,"N3_INDICE5")
AAdd(aAlter,"N3_TXDEPR1")
AAdd(aAlter,"N3_TXDEPR2")
AAdd(aAlter,"N3_TXDEPR3")
AAdd(aAlter,"N3_TXDEPR4")
AAdd(aAlter,"N3_TXDEPR5")
AAdd(aAlter,"N3_DEXAUST")
If SN3->(FieldPos("N3_PERDEPR")) > 0
	AAdd(aAlter,"N3_PERDEPR")
EndIf
If SN3->(FieldPos("N3_VLSALV1")) > 0
	AAdd(aAlter,"N3_VLSALV1")
EndIf
CposUsuario(aAlter,"SN3")
nOldTam := Len(aCols)

PcoIniLan("000154")

If ExistBlock("AF010ALT")
	ExecBlock("AF010ALT",.F.,.F.,{cAlias, nReg})
Endif

nOpca := AtfMod3(nReg,nOpc,,,,nSaveSx8Len,,,,,aRateio, aRecBaixa)

cCadastro := STR0007  //"Atualiza‡„o de Ativos Imobilizados" 

	If nOpcA == 1
		If FindFunction( "MDTA540AT" ) .And. SuperGetMv( "MV_NGMDTAT", .F., "2" ) == "1"
			MDTA540AT()
		Endif 
		// Condição para atualizar o Bem, no SIGAMNT.
		If FindFunction( "MNTA080AT" ) .And. (SuperGetMv( "MV_NGMNTAT", .F., "N" ) == "1" .Or.;
		SuperGetMv( "MV_NGMNTAT", .F., "N") == "3")
		    MNTA080AT()
		EndIf
	EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pto de entrada para gravacao de cpos de usu rio. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcA == 1 .And. ExistBlock("AF010GRV")
	ExecBlock("AF010GRV",.F.,.F.)
Endif

//Integração
If nOpcA == 1 .And. lIntATFA10
	FwIntegDef("ATFA010")
Endif

dbSelectarea("SN3")
dbGoTo( nSavRegSn3 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Este unlock libera o softlock acima deste While. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectarea("SN1")
MSUnlock()

PcoFinLan("000154")

If Select("TRBSND") >= 1								/// SE MOVIMENTOU RESPONSAVEIS O ALIAS TRBSND ESTARA ABERTO
	Af190GrvSND(nOpc,nOpca,SN1->N1_CBASE,SN1->N1_ITEM)
Endif

Return nOpca

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AF010Inclu³ Autor ³ Claudinei M. Benzi    ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa exclusivo para inclus„o no ATFA010                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ Void AF010Inclu(ExpC1,ExpN1)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010Inclu(cAlias,nReg,nOpc,aCampos,cNovo,cIdMov,aPadPCO,aRateio,lAutomato, aRetAuto)
Local bCampo,nOpca 	:= 0
Local nSaveSx8Len 	:= GetSx8Len()
Local nI 				:= 1
Local lAF010AIN		:= .F.
Local aSaveaSN1		:= {}
Local aSaveaCols		:= {}
Local aSaveaHeader	:= {}
Local lCcdp 			:= GetMv("MV_ATFCCDP",.F.,.F.)
Local lSCDP 			:= GetMv("MV_ATFSCDP",.F.,.F.)
Local lCVDP 			:= GetMv("MV_ATFCVDP",.F.,.F.)
Local cMoedaFisc		:= AllTrim(GetMV("MV_ATFMOEDA"))
Local cNomeTxSN3    	:= Subs("N3_TXDEPRn",1,10-len(cMoedaFisc) ) +cMoedaFisc
Local cNomeTxSNG    	:= Subs("NG_TXDEPRn",1,10-len(cMoedaFisc) ) +cMoedaFisc

//Integração
Local lIntATFA10 		:= FindFunction("GETROTINTEG") .And. FindFunction("FwHasEAI") .And. FWHasEAI("ATFA010",.T.,,.T.)
//MRG - Verifica implementacao da Margem Gerencial
Local lMargem := If(FindFunction("AFMrgAtf"),AFMrgAtf(),.F.)

DEFAULT cNovo := "S"
Default cIdMov:= ""
Default aPadPCO:= {} 
Default aRateio := {}
Default lAutomato := .F.
Default aRetAuto := {}

//Private aCols := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aTela[0][0],aGets[0],nUsado:=0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aHeader[0],Continua

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variáveis utilizadas pelo Ponto de Entrada AF010AINC         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private _aColsAF010 := {}
Private _aHeadAF010 := {}
Private _aCabSN1	:= {}
Private N           := 0

nHdlPrv		:= 0		// Crio sem usar a declaracao private para nao criar uma nova
nTotal 		:= 0		// estancia por ser chamada por outra rotina
bCampo  	:= { |nCPO| Field(nCPO) }
lCprova 	:= .F.
lCriaAuto 	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SALVA A INTEGRIDADE DOS CAMPOS DE BANCOS DE dADOS            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RegToMemory("SN1", .T.)

// Verifica se estes campos criados por outros programas existem
If Type("cBase") == "C"
	M->N1_CBASE := cBase
Endif
If Type("cItemAtivo") == "C"
	M->N1_ITEM := cItemAtivo
Endif
If Type("cDescr") == "C"
	M->N1_DESCRIC := cDescr
Endif
    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva a integridade dos campos de Bancos de Dados            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAlias1 := "SN3"
dbSelectArea("SX2")
dbSeek( cAlias1 )
atfx3( cAlias1 , @aHeader , Type('lAtfAuto')== "L" .And. lAtfAuto)

//Verifica se os campos N3_CCUSTO e N3_CCDESP terao o mesmo valor.
If lCcdp
	For nI := 1 to Len(aHeader)
		If	AllTrim(aHeader[nI][2]) == "N3_CCUSTO"
			//Adiciona a validação do Centro de Custo.
			aHeader[nI][6] := AllTrim(aHeader[nI][6])+ " .and. AF010ChkCc('N3_CCDESP')"
		ElseIf	AllTrim(aHeader[nI][2]) == "N3_CCDESP"
			//Adiciona a validação do Centro de Custo.
			aHeader[nI][6] := AllTrim(aHeader[nI][6])+ " .and. AF010ChkCc('N3_CCUSTO')"
		Endif
	Next nI
Endif

//Verifica se os campos N3_SUBCTA e N3_SUBCDEP terao o mesmo valor.
If lSCDP
	For nI := 1 to Len(aHeader)
		If	AllTrim(aHeader[nI][2]) == "N3_SUBCTA"
			//Adiciona a validação do Item Contabil.
			aHeader[nI][6] := AllTrim(aHeader[nI][6])+ " .and. AF010AChSC('N3_SUBCDEP')"
		ElseIf	AllTrim(aHeader[nI][2]) == "N3_SUBCDEP"
			//Adiciona a validação do Item Contabil.
			aHeader[nI][6] := AllTrim(aHeader[nI][6])+ " .and. AF010AChSC('N3_SUBCTA')"
		Endif
	Next nI
Endif

//Verifica se os campos N3_CLVL e N3_CLVLDEP terao o mesmo valor.
If lCVDP
	For nI := 1 to Len(aHeader)
		If	AllTrim(aHeader[nI][2]) == "N3_CLVL"
			//Adiciona a validação da Classe Valor.
			aHeader[nI][6] := AllTrim(aHeader[nI][6])+ " .and. AF010AChCV('N3_CLVLDEP')"
		ElseIf	AllTrim(aHeader[nI][2]) == "N3_CLVLDEP"
			//Adiciona a validação da Classe Valor.
			aHeader[nI][6] := AllTrim(aHeader[nI][6])+ " .and. AF010AChCV('N3_CLVL')"
		Endif
	Next nI
Endif

//Inicia o aHeader e aCols do AVP
If lAvpAtf
	AFStartAvp()
Endif

//MRG
//Inicia o aHeader e aCols da Margem Gerencial
If lMargem .and. !lCopia
	AFStartMrg()
Endif

bCampo   := { |nCPO| Field(nCPO) }


Private aCols[1][Len(aHeader)+1]

dbSelectArea("SX3")
DbSetOrder(1)
dbSeek( cAlias1 )
nUsado:=0
For nI:=1 to Len(aHeader)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta Array de 1 elemento ³
	//³ vazio. Se inclus†o.       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nUsado++
	IF nOpc == 3
		IF aHeader[nI][8] == "C"
			aCols[1,nI] := SPACE(aHeader[nI][4])
		ELSEIF aHeader[nI][8] == "N"
			aCols[1,nI] := 0
		ELSEIF aHeader[nI][8] == "D"
			aCols[1,nI] := CriaVar(aHeader[nI][2]) // InitPad(SX3->X3_RELACAO)
		ELSEIF aHeader[nI][8] == "C"
			aCols[1,nI] := ""
		ElseIf aHeader[nI][8] == "V" .And.  !(aHeader[nI][2]) $ "N3_REC_WT|N3_ALI_WT"
			aCols[1,nI]:= CriaVar(allTrim(aHeader[nI][2]))
		ELSEIf !(aHeader[nI][2]) $ "N3_REC_WT|N3_ALI_WT"
			aCols[1,nI] := .F.
		End

	End

	IF AllTrim(aHeader[nI][2]) == "N3_CBASE" .and. Type("cBase") == "C"
		aCols[1,nI] := cBase
	ElseIf AllTrim(aHeader[nI][2]) == "N3_ITEM" .and. Type("cItemAtivo") == "C"
		aCols[1,nI] := cItemAtivo
	ElseIf AllTrim(aHeader[nI][2]) == "N3_HISTOR" .and. Type("cDescr") == "C"
		aCols[1,nI] := "IMPLANTACAO " + cDescr
	ElseIf AllTrim(aHeader[nI][2]) == "N3_TIPO"  .and. Type("cTipo") == "C"
		aCols[1,nI] := cTipo
	ElseIf AllTrim(aHeader[nI][2]) == "N3_AQUISIC" .and. Type("dDataAqui") == "D"
		aCols[1,nI] := dDataAqui
	ElseIf AllTrim(aHeader[nI][2]) == "N3_DINDEPR" .and. Type("dIniDepr") == "D"
		aCols[1,nI] := dIniDepr
	ElseIf AllTrim(aHeader[nI][2]) == "N3_CCONTAB" .and. Type("cCContab") == "C"
		aCols[1,nI] := cCContab
	ElseIf AllTrim(aHeader[nI][2]) == "N3_CCORREC" .and. Type("cCCorrec") == "C"
		aCols[1,nI] := cCCorrec
	ElseIf AllTrim(aHeader[nI][2]) == "N3_CDEPREC" .and. Type("cDeprec") == "C"
		aCols[1,nI] := cDeprec
	ElseIf AllTrim(aHeader[nI][2]) == "N3_CDESP" .and. Type("cCdesp") == "C"
		aCols[1,nI] := cCdesp
	ElseIf AllTrim(aHeader[nI][2]) == "N3_CCDEPR" .and. Type("cCCDepr") == "C"
		aCols[1,nI] := cCCDepr
	ElseIf AllTrim(aHeader[nI][2]) == "N3_CCUSTO" .and. Type("cCusto") == "C"
		aCols[1,nI] := cCusto

	// *******************************
	// Controle de multiplas moedas  *
	// *******************************
	ElseIf "N3_VORIG" $ AllTrim(aHeader[nI][2]) .and. Type("aVlrTot") == "A"
		nPos	:= Val(SubStr(aHeader[nI][2],9))
		If nPos >= 1 .And. nPos <= 99 .and. Type("aVlrTot") == "A"
			aCols[1,nI]:= aVlrTot[nPos]
		EndIf
	// *******************************
	// Controle de multiplas moedas  *
	// *******************************
	ElseIf "N3_VRDAC" $ AllTrim(aHeader[nI][2]).and. Type("aValDepr") == "A"
		nPos	:= Val(StrTran(StrTran(aHeader[nI][2],"N3_VRDACM",""),"N3_VRDAC",""))
		aCols[1,nI]:= aValDepr[nPos]
	ElseIf AllTrim(aHeader[nI][2]) == "N3_REC_WT"
		aCols[1,nI] := SN3->(Recno())
	ElseIf AllTrim(aHeader[nI][2]) == "N3_ALI_WT"
		aCols[1,nI] :="SN3"
	ElseIf AllTrim(aHeader[nI][2]) == cNomeTxSN3 .And. !Empty(M->N1_GRUPO)
		aCols[1,nI] := GetAdvFval("SNG",cNomeTxSNG,xFilial("SNG") + M->N1_GRUPO ,1,"")
	Endif
End
dbSkip()

aCOLS[1][nUsado+1] := .F.
Curlen := 70-nUsado

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for copia de registro, acessa a rotina que espelha o SN1 e o SN3  ³
//³ na mem¢ria.                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCopia
	If ! af010LeReg()
		While GetSx8Len() > nSaveSx8Len
			RollBackSX8()
		End
		Return nOpca
	Endif
	cOldArea := Alias()
	cChaveSn2 := M->N1_FILIAL+M->N1_CBASE+M->N1_ITEM
	dbSelectArea("SN3")
	dbSeek(cChaveSn2)
	dbSelectArea(cOldArea)
Else
	nOriginal := 0
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PE - AF010AIN: EXECUTADO APENAS NA INCLUSAO   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF nOpc == 3
	IF ExistBlock("AF010AIN")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Protege a integridade das variaveis que poderiam ser alteradas sem critério pelo ponto de entrada  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		A010MN2ARR(@aSaveaSN1)
		aSaveaCols	:= AClone(aCols)
		aSaveaHeader:= AClone(aHeader)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Disponibiliza as variaveis private com os conteudos que poderao ser alterados pelo ponto de entrada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		_aColsAF010 := AClone(aCols)
		_aHeadAF010 := AClone(aHeader)
		_aCabSN1	:= AClone(aSaveaSN1)

		lAF010AIN := ExecBlock("AF010AIN",.F.,.F.)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Restaura a integridade das informacoes protegidas antes da execucao do ponto de entrada            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		A010ARR2MN(aSaveaSN1)
		aCols 	:= AClone(aSaveaCols)
		aHeader := AClone(aSaveaHeader)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Valida os arrays retornados pelo ponto de entrada para garantir a integridade dos dados a serem    ³
		//³ utilizados pela rotina de inclusao																   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF lAF010AIN
			AF010VLDIN(aSaveaSN1)
		ENDIF
	ENDIF
ENDIF

// O lançamento já deve ser preparado por outra rotina Exemplo (ATFA040)
If Len(aPadPCO) == 0
	PcoIniLan("000154")
EndIf

nN3_TIPO := AScan(aHeader, {|x| x[2] == "N3_TIPO"})
For nI := 1 To Len(aCols)

	// aloca um array com o tamanho correto
	If Len(aDescExt) < nI
		ASize(aDescExt, nI)
	EndIf

	// monta a chave buscando o tipo do acols
	cChave := SN3->(N3_FILIAL+N3_CBASE+N3_ITEM+aCols[nI][nN3_TIPO])
	cChave += PadL(nI, TamSX3("N3_SEQ")[1], "0")
	
	// recupera a informacao do sn2 para a chave montada
	aDescExt[nI] := AFA160TXT(cChave)
Next nI

nOpca := AtfMod3(nReg,nOpc,,,,nSaveSx8Len,cNovo,,@cIdMov,aPadPCO,aRateio,,lAutomato,aRetAuto)
cCadastro := STR0007 //"Atualiza‡„o de Ativos Imobilizados"
lCopia := .F.
dbSelectArea(cAlias)

IF nOpca == 1
	If ExistBlock("AF010INC") // Bops 59730
		ExecBlock("AF010INC",.F.,.F.)
	Endif

	//Integração
	If lIntATFA10
		FwIntegDef("ATFA010")
	Endif
Endif

If Len(aPadPCO) == 0
	PcoFinLan("000154")
EndIf

If Select("TRBSND") >= 1	 /// SE MOVIMENTOU RESPONSAVEIS O ALIAS TRBSND ESTARA ABERTO
	Af190GrvSND(nOpc,nOpca,SN1->N1_CBASE,SN1->N1_ITEM)
Endif

Return nOpca


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AF010Comp ³ Autor ³ Wagner Xavier         ³ Data ³ 10.01.94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Trata o complemento de um determinado ativo.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ATFA010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Af010Comp(nOpc, cChave, lCriAuto, cTexto, lDscEst, cTipoAtf, cTpSaldo)

	/**************************************************************************
	** !!!! NAO UTILIZAR! MANTIDO APENAS POR COMPATIBILIDADE COM OUTROS !!!! **
	** !!!! MODULOS! NAO EH MAIS UTILIZADO NO CTB, ATF, PCO E FIN       !!!! **
	** !!!!             UTILIZAR A FUNCAO AF160GRAV                     !!!! **
	**************************************************************************/
	
	Local aArea := GetArea()
	Local aSN3  := SN3->(GetArea())
	
	Default cTpSaldo := SN3->N3_TPSALDO
	
	// ajusta o ambiente
	SN3->(DbSetOrder(1))
	SN3->(DbFilter(cChave))
	
	// busca o tipo e saldo do ativo
	While !SN3->(Eof()) .And. SN3->(N3_FILIAL+N3_CBASE+N3_ITEM+N3_TIPO) == cChave
	
		// ajusta o sequencia da chave
		If SN3->N3_TPSALDO == cTpSaldo
			cChave += SN3->N3_SEQ
			Exit
		EndIf
		
		SN3->(DbSkip(1))
	EndDo
	
	// faz a gravacao
	AF010CMPG(lCriAuto)
	
	
	// restaurar o ambiente
	SN3->(RestArea(aSN3))
	RestArea(aArea)
Return .T.


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³af10CrAuto³ Autor ³ Alice Y Yamamoto      ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Criar bens automaticamente                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function af10CrAuto(oDlg,nOpc,nSaveSx8Len,aRateio)
Local aArea := { Alias(), IndexOrd() }
Local nOpca := 0 
Local oDlg1
Local nx       := 0
Local nBens    := 0
Local lUltReg  := .F.
Local lProva   := .T.
Local lGravaOk := .F.
Local lRet     := .T.
Local cTexto	:= ""
Local lResp := .F.
Local nTamCBase := TAMSX3("N1_CBASE")[1]
Local nTamItem  := TAMSX3("N1_ITEM")[1] 
Local nTamChapa := TAMSX3("N1_CHAPA")[1]
Local lN1TPCTRAT	:= SN1->(FieldPos("N1_TPCTRAT")) > 0
Local aCols14	:= {}		//AVP
Local lFirstAvp := .T.	//AVP

DEFAULT nSaveSx8Len := GetSx8Len()
 
If lN1TPCTRAT
	If M->N1_TPCTRAT $ "2/3"
		Help(" ",1,"NOMULTERC",,STR0104,1,0)//"Opção de Multiplo não disponível para bens em controle de terceiros"
		Return .F.
	EndIf
EndIf
 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao permitir criar varios bens na classificacao de ativos.              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (!lClassifica .And. nOpc==3 .And. lCopia) .Or. (!lClassifica .And. nOpc==3)
	lCriaAuto := .T.
Else
	lCriaAuto := .F.
Endif
If LCriaAuto
	If oGet:TudoOk()
		If ! AF010TudOk()
			Return .F.
		Endif
	Else
		Return .F.
	EndIf
	IF !Obrigatorio(aGets,aTela)
		Return .F.
	End
	If Type('lAtfAuto')== "U" .Or. !lAtfAuto
		DEFINE MSDIALOG oDlg1 TITLE STR0018 FROM 33,25 TO 110,349 PIXEL  //"Cria Autom tico"
		@ 01,05 TO 032, 128 OF oDlg1 PIXEL
		@ 08,08 SAY STR0019 SIZE 55, 7 OF oDlg1 PIXEL  //"N£mero de bens "
		@ 18,08 MSGET nBens SIZE 37, 11 OF oDlg1 PIXEL Picture "@E 9999" VALID IIf(nBens > 0, .T., .F.)
			
		DEFINE SBUTTON FROM 05, 132 TYPE 1 ACTION (nOpca := 1,oDlg1:End()) ENABLE OF oDlg1
		DEFINE SBUTTON FROM 18, 132 TYPE 2 ACTION (nOpca := 0,oDlg1:End()) ENABLE OF oDlg1
		ACTIVATE MSDIALOG oDlg1 CENTERED
	Else
		cAlias1 := "SN3"
		nBens 	:= 1
		nOpca	:= 1
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada permite ao cliente replicar os ativos ao pressionar    ³
	//³ o botao replicar variando o codigo base e mantando o item.              ³
	//³ para isso:                                                              ³
	//³ Quando lResp for igual a falso (.F.) o sistema usara a forma default    ³
	//³ Quando lResp for igual a verdadeiro (.T.) o sistema ira variar cod base ³	
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If ExistBlock("AT010RPA")
		lResp:=ExecBlock("AT010RPA",.F.,.F.)
	EndIf

	If  nOpca == 1
		If SN1->(FieldPos("N1_ICMSAPR"))>0
			M->N1_ICMSAPR	:= (M->N1_ICMSAPR / nBens)
		EndIf
		For nx := 1 to nBens
			If nx = nBens
				lUltReg := .T.
			End
			If mv_par02 = 2
				dbSelectArea("SN1") 
				dbSetOrder(2)
				While dbSeek(xFilial("SN1")+M->N1_CHAPA)
					M->N1_CHAPA  := PADR(Soma1(Alltrim(M->N1_CHAPA)),nTamChapa)
				Enddo
			EndIf
			dbSelectArea("SN1")
			dbSetOrder(1)
			If dbSeek(xFilial("SN1")+M->N1_CBASE+M->N1_ITEM)
				If ! lResp
					M->N1_ITEM  := PADR(Soma1(Alltrim(M->N1_ITEM)),nTamItem)
				Else
					M->N1_CBASE := PADR(Soma1(Alltrim(M->N1_CBASE)),nTamCBase)
				Endif
			EndIf

			//AVP
			//Gera Tipo 14 no aCols de multiplos (apenas uma vez)
			If nX == 1
				Af010AVPMul()
			Endif	
		
			//MRG
			//Gera Tipo 15 no aCols de multiplos (apenas uma vez)
			If nX == 1
				Af010MRGMul()
			Endif	


			lGravaOk := AF010Grava("SN1",cAlias1,lProva,lCriaAuto,lUltReg,,,,,,,aRateio)
			lProva := .F.
			While (GetSx8Len() > nSaveSx8Len)
				If lGravaOK
					ConfirmSX8()
				Else
					RollBackSX8()
				Endif
			End	
			dbSelectArea("SN2")
			dbSetOrder(1)
			If SN2->(dbSeek(cChave))		//Verifica se SN2 foi gravada pelo Acols
				lDscEstendida := .F.
			EndIf
			If !lGravaOk
				lCriaAuto := .F.
				lRet := .F.
			Else
				cChaveSn2 := M->N1_FILIAL+M->N1_CBASE+M->N1_ITEM
				If Type("mv_par03") == "N" .And. mv_par03 == 1 // Se a descricao estendida sera digitada
					// lCompleta esta como true entao ira perguntar
					// a descricao e completar as que nao foram informadas
					// manualmente, se nada informado aplica em tudo
					AF010CMPG(.T.)
				Endif
			EndIf

			//Acrescentado por Fernando Radu Muscalu em 20/04/2011
			//Finalidade: Apagar o codigo de rateio e revisao para nao dar chave duplicada no banco
			//Porque e uma inclusao, a criacao dos bens de forma automatica
			//x[1] => Codigo do Rateio
			//x[2] => Revisao do Rateio
			If FindFunction("AFXVerRat") .And. AFXVerRat()
				aEval(aRateio,{|x| x[1] := "", x[2] := ""})
			Endif

		Next
	Elseif nOpca == 0
		lRet := .F.
	Endif
Else
	lRet := .F.
EndIf

dbSelectArea( aArea[1] )
dbSetOrder( aArea[2] )
Return(lRet)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VldAtfa010³ Autor ³ Wilson                ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Realiza a validação do botão OK                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VldAtfa010(nOpc,oGet,cCodAnt,lClassifica,cNovo,lDscEstendida,cIdMov,aPadPCO,aRateio,aRecBaixa,nOpca,lAutomato)
Local lRet 		:= .T.
Local nInc		:= 0
Local nPosTipo	:= 0
Local lAquis	:= .F.
Local lCompl	:= .F.
Local lGravaOk
Local nPosDel	:= Len(aHeader) + 1
Local aCols14	:= {}		//AVP
Local lFirstAvp := .T.	//AVP

//MRG
//Verifica implementacao da Margem Gerencial
Local lMargem := If(FindFunction("AFMrgAtf"),AFMrgAtf(),.F.)
Local aCols15	:= {}	
Local lFirs15	:= .T.	
Local lFirstMrg := .T.
Local lGrvDscEst := .F.
Local lNotBlind := !IsBlind()

// Sera .T. se o parametro "Mostra descricao estendida" nao existir ou se for igual a SIM
DEFAULT lDscEstendida := (Type("mv_par03") != "N" .Or. mv_par03 == 1)
DEFAULT cIdMov := ""
DEFAULT aPadPCO:= {} 
Default aRecBaixa 		:= {}
Default nOpca:=0
Default lAutomato := .F.

IF nOpc == 3 .or. nOpc == 4   
	If !lAutomato .And. (Type('lAtfAuto')== "U" .Or. !lAtfAuto) //lAutomato := Se não for teste automatizado
		lGrvDscEst := lNotBlind
		lRet := oGet:TudoOk()
	Else
		If AF010TUDOK()
			lRet :=	AF010LinOk()
		Else
			lRet := .F.
		EndIf			
	Endif

	// Verifica se existe item do tipo 51..54 sem o item do tipo 01 e alerta.
	If lRet
		nPosTipo	:= aScan( aHeader, { |x| AllTrim( x[2] ) == "N3_TIPO" } )

		For nInc := 1 To Len( aCols )

			//Nao considera deletados
			If aCols[nInc][nPosDel]
				Loop
			EndIf

			If aCols[nInc][nPosTipo] $ "01*10"
				lAquis	:= .T.
			EndIf

			If aCols[nInc][nPosTipo] $ "12*16*17*51*52*53*54"
				lCompl	:= .T.			// Tipos Complementares
			EndIf

			//AVP
			//Gera as linhas do tipo 14 a partir do tipo 10 na Inclusao
			If lAvpAtf .and. nOpc == 3 .and. aCols[nInc][nPosTipo] == "10" .and. lFirstAvp
				//A rotina de geracao dos registros Tipo 14 sera executada apenas uma vez
				lFirstAvp := .F.
				AF010Grv14(aCols14)					
			Endif

			//MRG
			//Gera as linhas do tipo 15 a partir do tipo 10 na Inclusao
			If lMargem .and. (nOpc == 3 .or. nOpc == 4) .and. aCols[nInc][nPosTipo] $ "10#13" .and. lFirstMrg
				//A rotina de geracao dos registros Tipo 14 sera executada apenas uma vez
				lFirstMrg := .F.
				AF010Grv15(aCols15)					
			Endif

		Next

		If !lAquis .AND. lCompl
			Help( " ", 1, "AF010NOTP1",, STR0034, 1, 0 ) // "É necessário informar um tipo de ativo 01!"
			lRet := .F.
		EndIf
	EndIf	

	// Verifica se existe cadastro de terceiro para o bem
	If lRet
		If SN1->(FieldPos("N1_TPCTRAT")) > 0
				DBSelectArea("SNO")
				SNO->(DBSetOrder(2))
			
			If ( Empty(M->N1_TPCTRAT) .Or. AllTrim(M->N1_TPCTRAT) == "1" ) .And. nOpc == 4
				If SNO->(DBSeek(xFilial("SNO") + M->N1_CBASE + M->N1_ITEM)) .And. lNotBlind
					lRet := MsgYesNo(STR0106)//"A alteração do campo Tp Controle irá cancelar os registros de controle de terceiro do Bem, Confirma Operação?"
				EndIf 			
			EndIf
			
			
			If lRet 
				If M->N1_TPCTRAT $ "2"
				If !SNO->(DBSeek(xFilial("SNO") + M->N1_CBASE + M->N1_ITEM))
					Help( " ", 1, "AF010TERC",, STR0102, 1, 0 ) //"É Necessário cadastrar dados de terceiro!"
					lRet := .F.
					Else
						If Empty(M->N1_FORNEC) .And. Empty(M->N1_LOJA)  // Incluir
							M->N1_FORNEC := SNO->NO_FORNEC 
							M->N1_LOJA   := SNO->NO_LOJA 
						EndIf
				EndIf
				Else // Exclui o registro caso o usuario esteja na opcao Incluir 
					AF10CanTer(nOpc)
				EndIf

                
				If M->N1_TPCTRAT $ "3"
				If !SNP->(DBSeek(xFilial("SNP") + M->N1_CBASE + M->N1_ITEM))
					Help( " ", 1, "AF010TERC",, STR0112, 1, 0 ) //"É Necessário cadastrar dados de bens em terceiro!"
					lRet := .F.
					Else
						If Empty(M->N1_FORNEC) .And. Empty(M->N1_LOJA)  // Incluir
							M->N1_FORNEC := SNP->NP_FORNEC 
							M->N1_LOJA   := SNP->NP_LOJA 
						EndIf
				EndIf
				Else // Exclui o registro caso o usuario esteja na opcao Incluir 
					AF10CanTer(nOpc)
				EndIf

			EndIf
		EndIf
	EndIf

	IF lRet
		lRet := OBrigatorio(aGets,aTela)
		If lRet .And. SuperGetMV("MV_PCOINTE",.F.,"2")=="1"  //se integra com pco 
			If Len(aPadPCO) == 0
				lRet	:=	PcoVldLan('000154','01','ATFA010',/*lUsaLote*/,/*lDeleta*/, /*lVldLinGrade*/)
			EndIf
		EndIf
		If lRet
			//AVP
			//Incluir os registros tipo 14 + tipo saldo no aCols (SN3)
			//APENAS NA INCLUSAO
			If lAvpAtf .and. nOpc == 3
				For nInc := 1 to Len(aCols14)
					aadd(aCols, aCols14[nInc])
				Next
			Endif   

			//MRG
			//Incluir os registros tipo 15 + tipo saldo no aCols (SN3)
			//
			If lMargem .and. (nOpc == 3 .or. nOpc == 4)
				For nInc := 1 to Len(aCols15)
					aadd(aCols, aCols15[nInc])
				Next
			Endif   

			lGravaOk := AF010Grava("SN1" ,cAlias1,,lCriaAuto,,cCodAnt,@lClassifica,cNovo,,@cIdMov,aPadPCO,aRateio,aRecBaixa)
			If !lGravaOk
				lRet := .F.
			Else
				If ((!lCriaAuto .or. INCLUI) .or. ALTERA) .or. lClassifica 
					dbSelectArea("SN2")
					dbSetOrder(1)
					If !(IsIncallStack("AF240CLASS")) .and. SN2->(dbSeek(cChave))		//Verifica se SN2 foi gravada pelo Acols
						lDscEstendida := .F.
					EndIf
					
					// caso seja uma inclusao/alteracao e tenha tela grafica salva as descricoes
					// complementares baseado na configuracao do F12
					If (nOpc == 3 .Or. nOpc == 4) .And. lGrvDscEst
						// informa se cadastro sera completado ou nao
						AF010CMPG(lDscEstendida)
					
												
						
					EndIf
				EndIf
			EndIf
		EndIf
	Endif
Endif
If !lRet
	nOpca:=0
Endif
Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AtfMod3     ³ Autor ³ Vin¡cius Barreira     ³ Data ³ 22.12.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Enchoice + GetDados Padrao do Ativo                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ nOpca := AtfMod3() (Por Enquanto s¢ no Ativo Fixo)           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION AtfMod3(nReg,nOpc,lCriaAuto,cCodAnt,lClassifica,nSaveSx8Len,cNovo,lDscEstendida,cIdMov,aPadPCO,aRateio, aRecBaixa, lAutomato, aRetAuto)
LOCAL oDlg
Local nOpca := 0
Local aCpos	:= {}
Local aSX3	:= {}
Local aSize		:= MsAdvSize(,.F.,430)
Local aObjects 	:= {}
Local aPosObj  	:= {}
Local aSizeAut 	:= MsAdvSize()
Local nMovDep := 0
Local nCIAP   := 0
Local lCpBasePIS
Local nCont := 0

Private oGet

DEFAULT nSaveSx8Len 	:= GetSx8Len()
DEFAULT cNovo := "S"
DEFAULT cIdMov := ""
Default aPadPCO:= {}
Default aRateio 	:= {}
Default aRecBaixa 	:= {}
Default lAutomato := .F.
Default aRetAuto := {}

// desenhou a tela limpa as descricoes extendidas

If ! lCopia
	aDescExt := {}
EndIf

Aadd( aObjects, { 100, 100, .T., .T. } )
Aadd( aObjects, { 315,  70, .T., .T. } )

aInfo 		:= { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }

aPosObj 	:= MsObjSize( aInfo, aObjects, .F. )

lCriaAuto   := Iif(lCriaAuto  == NIL,.F.,lCriaAuto)
lClassifica := Iif(lClassifica== NIL,.F.,lClassifica)


If lClassifica
	//AVP
	//Verifica se o AVP do ATF esta ativo
	lAvpAtf := If(FindFunction("AFAvpAtf"),AFAvpAtf(),.f.)
Endif	

//Atualiza a tabela SN0 - Configurações do Ativo Fixo
If FindFunction("ATFXTabela")
	ATFXTabela()
EndIf

If cPaisLoc<>"BRA"
	aCpos:={}
	DbSelectArea("SX3")
	aSX3:=GetArea()
	DbSetOrder(1)
	DbSeek("SN1")
	While ( !Eof() .And. (SX3->X3_ARQUIVO == "SN1") )
		If	x3uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
			If !(AllTrim(SX3->X3_CAMPO)$"N1_CALCPIS")
				Aadd(aCpos,SX3->X3_CAMPO)
			EndIf
		EndIf
		DbSelectArea("SX3")
		DbSkip()
	EndDo
	RestArea(aSX3)
Endif

If Type("aCposSn1") = "U"
	aCposSn1 := {}
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Array contendo os campos que podem ser alterados pela Enchoice          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AAdd(aCposSN1,"N1_DESCRIC")
	AAdd(aCposSN1,"N1_QUANTD")
	AAdd(aCposSN1,"N1_CSEGURO")
	AAdd(aCposSN1,"N1_APOLICE")
	AAdd(aCposSN1,"N1_DTVENC")
	AAdd(aCposSN1,"N1_TIPOSEG")
	AAdd(aCposSN1,"N1_FORNEC")
	AAdd(aCposSN1,"N1_LOJA")
	AAdd(aCposSN1,"N1_LOCAL")
	AAdd(aCposSN1,"N1_NSERIE")
	AAdd(aCposSN1,"N1_NFISCAL")
	AAdd(aCposSN1,"N1_PROJETO")
	AAdd(aCposSN1,"N1_CHASSIS")
	AAdd(aCposSN1,"N1_PLACA")
	AAdd(aCposSN1,"N1_BITMAP")
	AAdd(aCposSN1,"N1_CODBAR")
	AAdd(aCposSN1,"N1_PENHORA")
	If Empty(SN1->N1_CODBEM)
		AAdd(aCposSN1,"N1_CODBEM")
	Endif

	//Aba Saude
	AAdd(aCposSN1,"N1_CODCUSD")
	AAdd(aCposSN1,"N1_TPBEM")
	AAdd(aCposSN1,"N1_TPCUSTD")
	AAdd(aCposSN1,"N1_TPOUTR")

	//Aba Imoveis
	AAdd(aCposSN1,"N1_CODRGI")
	AAdd(aCposSN1,"N1_NOMCART")
	AAdd(aCposSN1,"N1_AREA")
	AAdd(aCposSN1,"N1_REDE")
	AAdd(aCposSN1,"N1_LOGIMOV")
	AAdd(aCposSN1,"N1_NRIMOV")
	AAdd(aCposSN1,"N1_COMIMOV")
	AAdd(aCposSN1,"N1_BAIIMOV")
	AAdd(aCposSN1,"N1_MUNIMOV")
	AAdd(aCposSN1,"N1_SIGLAUF")
	AAdd(aCposSN1,"N1_CEPIMOV")
	AAdd(aCposSN1,"N1_DETPATR")
	AAdd(aCposSN1,"N1_UTIPATR")

	If SN1->(FieldPos("N1_CALCPIS"))>0
		AAdd(aCposSN1,"N1_CALCPIS")
	Endif
	If SN1->(FieldPos("N1_CODCIAP"))>0
		If Empty(SN1->N1_CODCIAP)
			AAdd(aCposSN1,"N1_CODCIAP")
		Endif
	EndIf
	If SN1->(FieldPos("N1_ICMSAPR"))>0
		If Empty(SN1->N1_ICMSAPR)
			AAdd(aCposSN1,"N1_ICMSAPR")
		EndIf
	EndIf
	If !lAutomato
		If Altera .And. !lClassifica
			Pergunte("AFA010",.F.)
			//Carrega os paremetros passados pela execauto
			AF010PerAut()
			If mv_par02==1
				AAdd(aCposSN1,"N1_CHAPA")
			Endif
		Endif
	EndIf
	If SN1->(FieldPos("N1_TPCTRAT")) > 0
		Aadd(aCposSN1,"N1_TPCTRAT")
	EndIf
	//verifica se existe o campo Considera Base Pis/Cofins ? 1=Normal;2=Cadastro do Bem
	lCpBasePIS := SN1->(FieldPos("N1_CBCPIS"))>0
	If lCpBasePIS
		AAdd(aCposSN1,"N1_CBCPIS")
	EndIf

	//MRG
	//Verifica se o campo N1_MARGEM eh alteravel
	If FindFunction('A010MrgWhen') .and. A010MrgWhen()
		AAdd(aCposSN1,"N1_MARGEM")
	Endif

	//PRV
	//Verifica se o campo N1_PROVIS eh alteravel
	If FindFunction('A010PrvWhen') .and. A010PrvWhen()
		AAdd(aCposSN1,"N1_PROVIS")
	Endif

	SD1->(DbSetOrder(1))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³verifico o documento original para avaliar a permissao de alterar os campos³
	//³  vindos do documento fiscal pelo Ativo ou nao.                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(SN1->(N1_NFISCAL+N1_NSERIE+N1_FORNEC+N1_LOJA)) .Or.;   //se nao preenchido nota serie forn loja
		!SD1->(MsSeek(xFilial("SD1")+SN1->(N1_NFISCAL+N1_NSERIE+N1_FORNEC+N1_LOJA))) .Or. ;  //se nao encontrou nota fiscal
		( lCpBasePIS .And. SN1->N1_CBCPIS == "2" ) //se tem o campo e esta com conteudo 2 permite editar os campos da aba fiscal

		If SN1->(FieldPos("N1_ORIGCRD"))>0
			AAdd(aCposSN1,"N1_ORIGCRD")
		Endif
		If SN1->(FieldPos("N1_CSTPIS"))>0
			AAdd(aCposSN1,"N1_CSTPIS")
		Endif
		If SN1->(FieldPos("N1_ALIQPIS"))>0
			AAdd(aCposSN1,"N1_ALIQPIS")
		Endif
		If SN1->(FieldPos("N1_CSTCOFI"))>0
			AAdd(aCposSN1,"N1_CSTCOFI")
		Endif
		If SN1->(FieldPos("N1_ALIQCOF"))>0
			AAdd(aCposSN1,"N1_ALIQCOF")
		Endif
	EndIf

	If SN1->(FieldPos("N1_CODBCC"))>0
		AAdd(aCposSN1,"N1_CODBCC")
	Endif
	//solicitado por caio.martins - N3_FISCAL, estes 2 campos sao criados no updfis.prw
	If SN1->(FieldPos("N1_NUMPRO"))>0
		AAdd(aCposSN1,"N1_NUMPRO")
	Endif
	If SN1->(FieldPos("N1_INDPRO"))>0
		AAdd(aCposSN1,"N1_INDPRO")
	Endif
	//inclido campo qualificação para alteração
	If  SN1->(FieldPos("N1_QUALIFI"))>0
		AAdd(aCposSN1,"N1_QUALIFI")
	Endif

	//Habilita o campo para alteracao somente se for Brasil
	If cPaisLoc == "BRA"
		AAdd(aCposSN1,"N1_MESCPIS")
	Endif
Endif
If ExistBlock("AT010SN1")
	aCposSN1:=ExecBlock("AT010SN1",.F.,.F.,{aCposSN1})
EndIf
CposUsuario(aCposSn1,"SN1")

If (Type('lAtfAuto')== "U" .Or. !lAtfAuto) .AND. !lAutomato
	DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL

	EnChoice("SN1",nReg,nOpc,,,,If(cPaisLoc<>"BRA",aCpos,), aPosObj[1],IIf(altera,aCposSN1,Nil), 3)
	lTab := .T.
	n	 := 1
	oGet := MsGetDados():New(	aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],;
		nOpc,"AF010LINOK","AF010TUDOK", "", nOpc = 3 .Or. nOpc = 4)
	If SN1->(FieldPos("N1_TAXAPAD")) > 0 .And. (nOpc = 3 .Or. nOpc = 4)
		oGet:oBrowse:bAdd := { || oGet:LCHGFIELD := .F., oGet:ADDLINE(), A010AtuTxR(M->N1_TAXAPAD, , n),AF010VLoc()}
	EndIf

	__oGet := oGet
	
	If nOpc == 3
		ACTIVATE MSDIALOG oDlg ON INIT Af010Bar(oDlg,{||nOpca:=1,oDlg:End()}, {||nOpca:=0,AF10CanTer(nOpc,.T.),oDlg:End()},{||nOpca:=2,IIf(Af10CrAuto(oDlg,nOpc,nSaveSx8Len,aRateio),oDlg:End(),.F.)},nOpc,aRateio) VALID IIf(nOpca==1,VldAtfa010(nOpc,oGet,cCodAnt,lClassifica,cNovo,lDscEstendida,@cIdMov,aPadPCO,aRateio,,@nOpca),.T.)
		
	ElseIf nOpc == 4
		ACTIVATE MSDIALOG oDlg ON INIT Af010Bar(oDlg,{||nOpca:=1,oDlg:End()}, {||nOpca:=0,AF10CanTer(nOpc,.F.),oDlg:End()},{||nOpca:=2,Af10CrAuto(oDlg,nOpc,nSaveSx8Len,aRateio)},nOpc,aRateio) VALID IIf(nOpca!=2,VldAtfa010(nOpc,oGet,cCodAnt,lClassifica,cNovo,lDscEstendida,@cIdMov,aPadPCO,aRateio,aRecBaixa),.T.)

	Else
		ACTIVATE MSDIALOG oDlg ON INIT Af010Bar(oDlg,{||nOpca:=1,oDlg:End()}, {||nOpca:=0,oDlg:End()},{||nOpca:=2,Af10CrAuto(oDlg,nOpc,nSaveSx8Len,aRateio)},nOpc,aRateio)
	Endif
Else
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Montagem do aCols                                            ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	n	 := 1
	
	If lAutomato
		RotAut()
		aAutoCab 	:= aClone(aCabecAut)
		aAutoItens 	:= aClone(aItensAut)
	EndIf
	
	//Preencher as variáveis de memória antes de entrar no EnchAuto que realiza as devidas validações
	
	For nCont := 1 to Len(aAutoCab)
		&("M->"+aAutoCab[nCont][1]):= aAutoCab[nCont][2]  
	Next
	
	If EnchAuto("SN1",aAutoCab,,nOpc)
		MsGetDAuto(aAutoItens,"AF010LINOK",{|| AF010TUDOK().And. VldAtfa010(nOpc,oGet,cCodAnt,lClassifica,cNovo,lDscEstendida,@cIdMov,aPadPCO,aRateio,,,lAutomato)},aAutoCab,nOpc)
		nOpcA := 1
	EndIf
EndIf
IF nOpc == 3 //Inclusao
	While GetSx8Len() > nSaveSx8Len
		IF nOpca == 1 .And. !lCopia
			ConfirmSX8()
		Else
			RollBackSX8()
		Endif
	End
Else
	While GetSx8Len() > nSaveSx8Len
		RollBackSX8()
	End
Endif

SET KEY VK_F4 TO
	
Return nOpca

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Af010Bar  ³ Autor ³ Alice                 ³ Data ³ 18.05.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ EnchoiceBar especifica do Atfa010                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oDlg: 	Objeto Dialog                                     ³±±
±±³          ³ bOk:  	Code Block para o Evento Ok                       ³±±
±±³          ³ bCancel: Code Block para o Evento Cancel                   ³±±
±±³          ³ nOpc:	nOpc transmitido pela mbrowse                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Af010Bar(oDlg,bOk,bCancel,bCria,nOpc,aRateio)

Local aButtons		:= {}
Local aUsButtons	:= {}
Local lCopia		:= IsIncallStack("AF010Copia")
Local lN1TPCTRAT	:= SN1->(FieldPos("N1_TPCTRAT")) > 0 .And. FindFunction("ATFA320") .And. AliasInDic("SNO")

//MRG
//Verifica implementacao da Margem Gerencial
Local lMargem := If(FindFunction("AFMrgAtf"),AFMrgAtf(),.F.)

If lN1TPCTRAT .AND. (nOpc == 2 .Or. nOpc == 3 .Or. nOpc == 4)
	Aadd(aButtons,{"CONTAINR",{||AF010CDTER(nOpc)},STR0075,STR0075})// "Contr. Terceiros"
EndIf

If lN1TPCTRAT .AND. (nOpc == 2 .Or. nOpc == 3 .Or. nOpc == 4)
	Aadd(aButtons,{"PMSCOLOR",{||AF010CETER(nOpc)},STR0113,STR0113})// "Cont. em Terceiros"
EndIf

//Exibe o botão de Multiplos somente na Inclusao/Copia.
If nOpc == 3 .And. FunName() # "ATFA240"
	Aadd(aButtons,{"SALARIOS",bCria,STR0018,STR0023})	// "Cria Automatico"#"Multiplos"
EndIf

If Ascan(aHeader, {|x| Alltrim(x[2]) == "N3_TIPO"}) > 0
	Aadd(aButtons, {"NOTE", { || AF010CMPE()}, STR0021, STR0024 })  //"Descricao Estendida"#"Extenso"
Endif
  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Manutenção dos responsaveis pelo Bem		                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aButtons,{"BMPUSER",{|| Af190N1xR0(nOpc,M->N1_CBASE,M->N1_ITEM) }, STR0022+" - <F4>", STR0025 })	//"Responsaveis"#"Resp."

//AVP
//Botao para editar dados do AVP - Inclusao apenas
If lAvpAtf .and. nOpc == 3 .and. !lCopia
	Aadd(aButtons,{"FORM",{|| Af010Avp() }, STR0143, STR0144 }) //"AVP"###"Cálculo AVP"
Endif

//MRG
//Botao para editar dados do MRG
If lMargem .and. (nOpc == 3 .or. nOpc == 4)  .and. !lCopia
	Aadd(aButtons,{"TABPRICE",{|| Af010Margem(nOpc) }, STR0163, STR0164})		//"Margem"###"Margem Gerencial"
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Botao para rateio dos itens da ficha de ativo                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction("AFXVerRat") .And. AFXVerRat()
	aAdd(aButtons,{"S4WB013N",{|| AF010RATEIO(aRateio,nOpc) },STR0131, STR0132}) //"Rateio Ficha de Ativo"###"Rateio"
EndIf
SetKey( VK_F4, {|| Af190N1xR0(nOpc,M->N1_CBASE,M->N1_ITEM)} )
             
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Avalia botoes do usuario                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock( "AF010BUT" ) 
	If ValType( aUsButtons := ExecBlock( "AF010BUT", .F., .F. ) ) == "A"
		AEval( aUsButtons, { |x| AAdd( aButtons, x ) } )
	EndIf 	               
EndIf 	

Return (EnchoiceBar(oDlg,bOk,bCancel,,aButtons))

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºProgram   ³Atf010X3  ºAuthor ³Alexandre Silva     º Date ³  07-08-03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta o a Header especifico para a rotina automatica.       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUse       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Atf010X3(cAlias,aHeader)

Local nPosItem := 0
Local nOrdSx3	:= SX3->(IndexOrd())

aHeader := {}
aCols	:= {}

//FillGetDados(nOpc,cAlias1,1,xFilial("SN3"),,,,,,,{||.T.})

dbSelectArea("SX3")
dbSetOrder(1)
SX3->(dbSeek(cAlias))              

While ! SX3->(Eof()) .And. (SX3->X3_arquivo == cAlias)
	nPosItem := Ascan(aAutoItens[1],{|aValorItem | Alltrim(aValorItem[1]) == AllTrim(SX3->X3_CAMPO)})
    If (nPosItem <> 0 .And. X3USO(SX3->X3_usado) .And. cNivel >= SX3->X3_NIVEL) .Or.;
	    Alltrim(SX3->X3_CAMPO) == "N3_SEQ" .Or. Rtrim(X3_CAMPO) == "N3_CBASE" .Or. Rtrim(X3_CAMPO) == "N3_ITEM"
        nUsado++
        AADD(aHeader,{ TRIM(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID ,SX3->X3_USADO ,SX3->X3_TIPO ,SX3->X3_ARQUIVO ,SX3->X3_CONTEXT})
    End
    Sx3->(dbSkip())
EndDo

SX3->(dbSetOrder(2))
SX3->(DbSeek("N3_FILIAL"))
AADD( aHeader, { "Alias WT","N3_ALI_WT", "", 09, 0,, SX3->X3_USADO, "C", "SN3", "V"} )
AADD( aHeader, { "Recno WT","N3_REC_WT", "", 09, 0,, SX3->X3_USADO, "N", "SN3", "V"} )
      
SX3->(dbSetOrder(nOrdSx3))

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A010MN2ARR³ Autor ³ARNALDO R. JUNIOR      ³ Data ³ 06.08.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ SALVA O ALIAS "M->" REFERENTE AOS CAMPOS DO SN1 EM ARRAY   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ATFA010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION A010MN2ARR(aSaveaSN1)

Local aArea 	:= GetArea()
Local aAreaSX3 	:= SX3->(GetArea())

DbSelectArea("SX3")
DbSetOrder(1)
SX3->(dbSeek("SN1"))
While ! SX3->(Eof()) .And. (SX3->X3_arquivo == "SN1")
    IF X3USO(SX3->X3_usado) .and. cNivel >= SX3->X3_NIVEL
        AADD(aSaveaSN1,{AllTrim(SX3->X3_CAMPO), SX3->X3_TIPO , &("M->"+AllTrim(SX3->X3_CAMPO))})
    ENDIF
    Sx3->(dbSkip())
End

RestArea(aAreaSX3)
RestArea(aArea)
RETURN
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A010ARR2MN³ Autor ³ ARNALDO R. JUNIOR     ³ Data ³ 06.08.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ RESTAURA O CONTEUDO DO ALIAS "M->" PARA OS CAMPOS DO SN1   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ATFA010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION A010ARR2MN(aSaveaSN1)
Local nX := 0

For nX := 1 TO Len(aSaveaSN1)
	&("M->"+aSaveaSN1[nX][1]):= aSaveaSN1[nX][3]
Next nX

RETURN
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AF010VLDIN³ Autor ³ ARNALDO R. JUNIOR     ³ Data ³ 06.08.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ VALIDA AS ALTERACOES DE CONTEUDO DOS CAMPOS DE CABECALHO   ³±±
±±³          ³ DA TELA DE CADASTRO - SN1 E DO ACOLS - SN3 CONFORME        ³±±
±±³          ³ PROCESSAMENTO DO PONTO DE ENTRADA AF010AIN()               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ATFA010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION AF010VLDIN(aSaveaSN1)

LOCAL nX,nY := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ VALIDACAO DOS CAMPOS DE CABEÇALHO - SN1                          ³
//³ 1. O ARRAY DE RETORNO DEVE TER MANTIDO AS POSICOES DOS CAMPOS    ³
//³ 2. O CONTEUDO DO ARRAY DE RETORNO DEVE TER O MESMO TIPO DO CAMPO ³
//³ 3. O CONTEUDO DO ARRAY DE RETORNO DEVE SER DIFERENTE DO INCIAL   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FOR nX := 1 TO LEN(_aCabSN1)
	IF 	_aCabSN1[nX][1] ==  aSaveaSN1[nX][1] .AND.;
		ValType(_aCabSN1[nX][3]) == aSaveaSN1[nX][2] .AND.;
		_aCabSN1[nX][3] !=  aSaveaSN1[nX][3] 

		&("M->"+_aCabSN1[nX][1]) := _aCabSN1[nX][3]

	ENDIF
NEXT nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ VALIDACAO DOS CAMPOS DO ACOLS - SN3                              ³
//³ 1. O CONTEUDO DO ARRAY DE RETORNO DEVE TER O MESMO TIPO DO CAMPO ³
//³ 2. O CONTEUDO DO ARRAY DE RETORNO DEVE SER DIFERENTE DO INCIAL   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FOR nX := 1 TO LEN(aCols)
	FOR nY := 1 TO LEN(aCols[nX])
		IF 	ValType(_aColsAF010[nX][nY]) ==  ValType(aCols[nX][nY]) .AND.;
			_aColsAF010[nX][nY] !=  aCols[nX][nY] 
	
	   		aCols[nX][nY] := _aColsAF010[nX][nY]
	
		ENDIF
	NEXT ny
NEXT nX

RETURN

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSX3    ³ Autor ³ Wagner Mobile Costa	³ Data ³ 21/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta campos do SX3 caso a condicao seja estabelecida         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AjustaCBOX( cCampo, cCombPor, cCombSpa, cCombEng, cCondicao )	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ CTBA160                                                    	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Campo para correcao do combo                       	  ³±±
±±³          ³ ExpA1 = Novo conteudo do combo em portugues                	  ³±±
±±³          ³ ExpA2 = Novo conteudo do combo em espanhol                 	  ³±±
±±³          ³ ExpA3 = Novo conteudo do combo em ingles                   	  ³±±
±±³          ³ ExpC2 = String que deve conter para atualizacao ser executada  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSx3(cCampo, aCpoPor, cCondicao)

Local aArea := GetArea(), nIndice, lCondicao

DbSelectArea("SX3")
DbSetOrder(2)
MsSeek(cCampo)

If ValType(cCondicao) = "B"
	lCondicao := Eval(cCondicao)
Else
	lCondicao := ! cCondicao $ AllTrim(&(aCpoPor[1][1]))
Endif
If Found() .And. lCondicao
	RecLock("SX3", .F.)
	For nIndice := 1 To Len(aCpoPor)
		Replace &(aCpoPor[nIndice][1]) With Eval(aCpoPor[nIndice][2])
	Next
	MsUnLock()
Endif

RestArea(aArea)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Ana Paula N. Silva    ³ Data ³08/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados         ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MenuDef(lVldDic) 

Local lAf010rot := ExistBlock("AF010ROT")  //P.E. para customização do menu aRotina

Local aSubRotCol	:= {{ OemtoAnsi(STR0031),"AF010CvCol" , 0, 4 },; //"Converte Depr."
						{ OemtoAnsi(STR0032), "AF010CvCol" , 0, 5 } } //"Cancela Conv." 
						
Local aSubRotTipo :={ { OemtoAnsi(STR0037),"AF010CVMet" , 0, 4 },; //"Converte Metodo"
						{ OemtoAnsi(STR0038), "AF010CVMet" , 0, 5 } } //"Cancela Conv. Metodo"

					
Local aRotina 		:= {{ STR0001, "AxPesqui"  , 0, 1 , ,.F.	},;     //"Pesquisar"
						{ STR0002, "AF010Visua", 0, 2			},;     //"Visualizar"
						{ STR0003, "AF010Inclu", 0, 3			},;     //"Incluir"
						{ STR0004, "AF010Alter", 0, 4, 43 },; 	//"Alterar"
						{ STR0005, "AF010Delet", 0, 5, 44 },; 	//"Excluir"
				 	   	{ STR0006, "AF010Copia", 0, 3, 45 },;	//"Copia"
				   		{ STR0020, "MSDOCUMENT", 0 , 4		},;     // "Conhecimento"
				   		{ STR0035, "AF010LAUDO", 0 , 4		}}      // "Laudo"

Default lVldDic := .F. // Realiza validações de menu após o carremento do MDI

If cPaisLoc == "BRA"
	Aadd(aRotina,{OemtoAnsi(STR0039),aClone(aSubRotTipo),0,6,46})//"Conversão"
EndIf
				       
If FindFunction("IfDefTop") .And. IfDefTop() 
	Aadd(aRotina, { STR0074, "Af010BlqDesb", 0, 3, 45 } )	//"Bloquear/desbloquear"
Endif

If cPaisLoc == "COL"				       
	Aadd(aRotina,{OemtoAnsi(STR0033),aClone(aSubRotCol),0,6,46}) // "Conversão"
Endif				    
				   					   
If FindFunction("ATFA320")
	Aadd(aRotina, { STR0075		, "ATFA320"	, 0, 6, 45 } )	//"Contr. Terceiros"
EndIf

If FindFunction("ATFA321")
	Aadd(aRotina, { STR0113		, "ATFA321"	, 0, 6, 45 } )
EndIf

If lVldDic
	If !Empty(SN3->(IndexKey(11))) //N3_FILIAL+N3_CBASE+N3_ITEM+N3_TIPO+N3_BAIXA+N3_TPSALDO
		aAdd(aRotina, {  STR0141,"AF010ImpCl",0,3} ) //"Import. Classificacao" 
		aAdd(aRotina, {  STR0142,"AFA010LOG",0,3} )//"Log Proc." 
	EndIf
EndIf
				   					   
If lAf010rot
	aRotina := ExecBlock("AF010ROT",.F.,.F.,{aRotina})
Endif				   					   

Return(aRotina)						


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SetHelp   ºAutor  ³Norberto M Melo     º Data ³  29/08/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualização de Help no dicionário                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SetHelp()
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}
				//1234567890123456789012345678901234567890   1234567890123456789012345678901234567890
	aHelpPor := {"Tipo de Depreciação Original igual ao   "," novo Tipo de Depreciação do Bem."}
	aHelpEng := {"Original Depreciation type equal to the "," new type of Good depreciation.  "}
	aHelpSpa := {"Tipo original Depreciación igual al nuev","o tipo de Buena depreciación.    "}
	PutHelp( "PAF010NOALT", aHelpPor, aHelpEng, aHelpSpa, .T. )
	//Tipo de Depreciação Original igual ao novo Tipo de Depreciação do Bem.

	// N3_VMXDEPR ------------------------------------------
	aHelpPor := {"Valor Maximo Depreciacao."}
	aHelpEng := {"Maximum of depreciation. "}
	aHelpSpa := {"Máximo de amortización.  "}
	PutHelp( "PN3_VMXDEPR", aHelpPor, aHelpEng, aHelpSpa, .T. )

	// N3_VLACTXP ------------------------------------------
	aHelpPor := {"Valor Acumulado de Perdas.  "}
	aHelpEng := {"Cumulative value of losses. "}
	aHelpSpa := {"Valor acumulado de pérdidas."}
	PutHelp( "PN3_VLACTXP", aHelpPor, aHelpEng, aHelpSpa, .T. )

	// N3_CTXPERD ------------------------------------------
	aHelpPor := {"Contabilização da Taxa Perdida."}
	aHelpEng := {"Accounting rate of Lost.       "}
	aHelpSpa := {"Accounting rate of Lost.       "}
	PutHelp( "PN3_CTXPERD", aHelpPor, aHelpEng, aHelpSpa, .T. )

	// N3_COEFICI ------------------------------------------
	aHelpPor := {"Coeficiente Depreciacao. "}
	aHelpEng := {"Coeficiente depreciación."}
	aHelpSpa := {"Coefficient depreciation."}
	PutHelp( "PN3_COEFICI", aHelpPor, aHelpEng, aHelpSpa, .T. )
    
	aHelpPor :=	{"Para o calculo pelo método Linear com   ",;
				"valor maximo de depreciacao é  " ,;
				" obrigatorio o valor maximo  ",;
				"  de depreciacao  "}
	aHelpEsp :=	{"Para calcular el método lineal, con  ",;
				"un importe máximo de amortización es   " ,;
				" obligatorio el valor máximo ",;
				" de amortización   "}
	aHelpEng :=	{"To calculate the linear method with a",;
				"  maximum amount of depreciation is  " ,;
				" mandatory the maximum value ",;
				"  of depreciation "}
	PutHelp("PAF010VMXD",aHelpPor,aHelpEng,aHelpEsp,.T.) 
	
                 	
aHelpPor := {"Determina qual o tipo de apropriação do","AVP:Total irá constituir o AVP na ficha","do imobilizado. Parcela irá constituir", "AVP nas fichas de provisão geradas","pela rotina de apropriação de provisão."}
aHelpEsp := {"Determina que tipo de apropiacion de "," AVP:El Total constituira el AVP en"," la ficha del fijoLa cuota se ","constituira AVP en las fichas de provision"," generadas por la rutina de apropiacion"," de provision"}
aHelpEng := {"Defines the AVP appropriation type.  "," Total will constitute the AVP in ","the fixed asset form and installment ","will constitute AVP in the provision"," generated by the routine of provision"," appropriation. "}

PutHelp( "PN1_TPAVP", aHelpPor, aHelpEng, aHelpSpa, .T. )

aHelpPor :=	{"Este Ativo esta associado a base instalada ",;
			"e não pode ser excluido.  "}
aHelpEsp :=	{"Este activo se asocia con esta base instalada ",;
			 "y no se pueden borrar. "}
aHelpEng :=	{"This Activity associated with this installed ",;
			"base, and can not be deleted."}

PutHelp( "PAF010BASE", aHelpPor, aHelpEng, aHelpSpa, .T. )
Return ( .T. ) //Function SetHelp()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AjustaSx1  ³ Autor ³ Arnaldo R. Junior     ³ Data ³ 29.08.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Adiciona novas perguntas utilizadas pela rotina              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AJUSTASX1(cPerg)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATFA010                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSx1(cPerg)

Local aHelpPor := {}
Local aHelpEsp := {}
Local aHelpEng := {}

aHelpPor :=	{"Indica se a nova ficha gerada na copia de"," um bem terá os mesmos valores e taxas ","da ficha original, considerando ou não  ","a depreciação acumulada."} 
aHelpEsp :=	{"Indica si la nueva ficha generada en la copia de"," un bien tendra los mismos valores y tasas ","de la ficha original, considerando o no  ","la depreciacion acumulada"}
aHelpEng :=	{"Indicates whether the new form generated when copying an"," asset will have the same values and rates ","as the original form, considering or not  ","the accumulated depreciation."}

PutSx1( cPerg, 	"04","Copiar Valores ?","Copiar Valores   ?","Copy Values     ?","mv_ch4","N",1,0,1,"C","","","","",;
				"mv_par04","Todos","Todos","All","","Sem Acumulados","Sin ingresos","Without Accrued",;
				"","","","","","","","","",aHelpPor,aHelpEng,aHelpEsp)
PutHelp( "P.AFA01004.", aHelpPor, aHelpEng, aHelpEsp, .T. )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A010AtuTxRºAutor  ³ Marcelo Akama      º Data ³  21/07/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza as taxas de depreciacao com taxa regulamentada    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±³Parametros³ExpC1 : Codigo Taxa Regulamentada -> Retorno para o gatilho ³±±
±±³          ³ExpN1 : Taxa                                                ³±±
±±³          ³ExpN1 : Linha                                               ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function A010AtuTxR(cTaxa, nTaxa, nLin)

Local aArea		:=GetArea()
Local aAreaSNH 
Local aAreaSN1 :=SN1->(GetArea())
Local nGet		:= IIf(Type("oFolder")=="O",oFolder:nOption,1)
// *******************************
// Controle de multiplas moedas  *
// *******************************
Local aPos := If(lMultMoed, AtfMultPos(aHeader,"N3_TXDEPR") , Array(5) )
Local nX, nIni, nFim

If (Type("aCols") == "A") .And. (Type("aHeader") == "A") .And. (nGet > 0) .And. AliasInDic("SNH") .and. !Empty(cTaxa)
	aAreaSNH	:=SNH->(GetArea())
	If nTaxa == nil
		dbSelectArea("SNH")
		SNH->(dbSetOrder(1))
		If !empty(cTaxa) .and. SNH->(dbSeek(xFilial("SNH")+cTaxa))
			nTaxa := SNH->NH_TAXA
		Else
			nTaxa := 0
		EndIf
	EndIf
	If nGet == 1
		nPos1:=aScan(aHeader,{|x| AllTrim(x[2]) == "N3_TXDEPR1"})
		nPos2:=aScan(aHeader,{|x| AllTrim(x[2]) == "N3_TXDEPR2"})
		nPos3:=aScan(aHeader,{|x| AllTrim(x[2]) == "N3_TXDEPR3"})
		nPos4:=aScan(aHeader,{|x| AllTrim(x[2]) == "N3_TXDEPR4"})
		nPos5:=aScan(aHeader,{|x| AllTrim(x[2]) == "N3_TXDEPR5"})
		If nLin == nil
			nIni := 1
			nFim := len(aCols)
		Else
			nIni := nLin
			nFim := nLin
		EndIf
		
		// *******************************
		// Controle de multiplas moedas  *
		// *******************************
		For nX := nIni to nFim
			If lMultMoed
				AtfMultMoe(,, {|x| aCols[nX,aPos[x]]	:= nTaxa } )			
			Else
				aPos[1]:=aScan(aHeader,{|x| AllTrim(x[2]) == "N3_TXDEPR1"})
				aPos[2]:=aScan(aHeader,{|x| AllTrim(x[2]) == "N3_TXDEPR2"})
				aPos[3]:=aScan(aHeader,{|x| AllTrim(x[2]) == "N3_TXDEPR3"})
				aPos[4]:=aScan(aHeader,{|x| AllTrim(x[2]) == "N3_TXDEPR4"})
				aPos[5]:=aScan(aHeader,{|x| AllTrim(x[2]) == "N3_TXDEPR5"})
				aCols[nX,aPos[1]]:=nTaxa
				aCols[nX,aPos[2]]:=nTaxa
				aCols[nX,aPos[3]]:=nTaxa
				aCols[nX,aPos[4]]:=nTaxa
				aCols[nX,aPos[5]]:=nTaxa

			EndIf
		Next
		If Type("oGet") == "O"
			oGet:oBrowse:Refresh()
		EndIf
	EndIf
	SN1->(RestArea(aAreaSN1))
	RestArea(aAreaSNH)
EndIf


RestArea(aArea)
Return cTaxa

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A010TxRAltºAutor  ³ Marcelo Akama      º Data ³  21/07/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se pode alterar a taxa regulamentada              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±³Parametros³ExpC1 : Codigo do grupo                                     ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function A010TxRAlt(cGrupo)

Local aArea		:= GetArea()
Local aAreaSNG	:= SNG->(GetArea())
Local lRet		:= INCLUI

If lRet .and. !empty(cGrupo) .And. SNG->(FieldPos("NG_TAXAPAD")) > 0 
	dbSelectArea("SNG")
	SNG->(dbSetOrder(1))
	If SNG->(dbSeek(xFilial("SNG")+cGrupo))
		lRet := Empty(SNG->NG_TAXAPAD)
	EndIf
EndIf

RestArea(aAreaSNG)
RestArea(aArea)

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A010VLZERO Autor  ³ Adilson Soeiro     º Data ³  08/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Não permite alteração no campo apos a inclusão dif de vazioº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±³Parametros³ExpC1 : Nome do campo existindo no aHeader                  ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A010VLZERO(cNomeField)
// Local aArea		:= GetArea()
Local lRet := .T.
Local nPos := 0
Default cNomeField := " "

if ALTERA .and. !Empty(cNomeField)
	nPos:=Ascan( aHeader, {|e| Trim(e[2]) == cNomeField } )
	if nPos > 0 
   		lRet := Empty(aCols[n,nPos] )
	Endif
Endif
// RestArea(aArea)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010LAUDOºAutor  ³ Marcos Hirakawa    º Data ³  05/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Laudo / Conhecimento                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±³Parametros³ExpC1 : Codigo do grupo                                     ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010LAUDO(cAlias,nReg,nOpc)

Local nI := 1
Local cCaption  
Local oDlgC
Local aSN3:= {"N3_CBASE", "N3_ITEM", "N3_TIPO" , "N3_SEQ" , "N3_HISTOR"}
Local nSN3:= 0
Local aSize := MsAdvSize(,.F.,430) // MsAdvSize()
Local aObjects := {} 
Local aInfo := {} 
Local aPosObj := {} 
Local nSavRegSN3 := 0
Local nANT := 0
Local aSavSN3 := {}
          
Private nUsado:=0
Private cAlias1 := "SN3"
Private aCOLS := {}
Private aHeader[0]
Private xSN1
Private xSN3

Aadd( aObjects, { 100, 100, .T., .T. } )
Aadd( aObjects, { 315,  70, .T., .T. } )
aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 } 
aPosObj := MsObjSize( aInfo, aObjects, .F. ) 
nSN3    := LEN(aSN3)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva a integridade dos campos de Bancos de Dados            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cAlias)
xSN1 := cFilial
IF Reccount() == 0
	Return (.T.)
End  

If SN1->N1_FILIAL != cFilial
	HELP(" ",1,"A000FI")
	Return (.T.)
End  

RegToMemory("SN1", .F.)

cAlias1 := "SN3"

dbSelectArea(cAlias1)
dbSetOrder( 1 )
xSN3 := cFilial
dbSeek( cFilial + SN1->N1_CBASE + SN1->N1_ITEM )

cCaption := "[ "+ SN1->N1_DESCRIC + " ]" 

DbSelectArea("SX3")
DbSetOrder(2)
FOR nI := 1 TO nSN3
	IF DbSeek( aSN3[nI] )
      nUsado++
      AADD(aHeader,{Trim(X3Titulo()),;
                    SX3->X3_CAMPO,;
                    SX3->X3_PICTURE,;
                    SX3->X3_TAMANHO,;
                    SX3->X3_DECIMAL,;
                    SX3->X3_VALID,;
                    "",;
                    SX3->X3_TIPO,;
                    "",;
                    "";
                   };
      )
	EndIf
NEXT

dbSelectArea(cAlias1)
dbSetOrder( 1 )
nI := 1
DO WHILE (xSN1 + SN1->(N1_CBASE + N1_ITEM )) == (xSN3 + SN3->(N3_CBASE + N3_ITEM )) .AND. (! SN3->(EOF()))
       // aCols=>{ 1-> N3_CBASE,  2-> N3_ITEM,    3-> N3_TIPO,  4-> N3_SEQ,  5-> N3_HISTOR, [nUsado+1]= .F.
   aadd( aCols , {SN3->N3_CBASE, SN3->N3_ITEM , SN3->N3_TIPO , SN3->N3_SEQ, SN3->N3_HISTOR, .F. })
   aadd( aSavSN3 ,SN3->(Recno()) )
   nI++
	dbSelectArea(cAlias1)
	DBSKIP()
Enddo
DEFINE MSDIALOG oDlgC TITLE cCaption FROM aSize[7]/2,aSize[1]/2 TO aSize[6]/2, (aSize[5]/2+30) OF oMainWnd PIXEL
oGetDB := MsGetDados():New( 5,;                    // 01 nTop
     	                     aPosObj[2,2]/2,;	      // 02 nLeft
        	                  aPosObj[2,3]/2 - 20 ,;	// 03 nBottom, 
           	               aPosObj[2,4]/2 + 10 ,;	// 04 nRight
            	            2,;				         // 05 nOpc 4
               	         ".T.",;                 // 06 cLinhaOk
                  	      ".T.",;	               // 07 cTudoOk
                     	   "+ITEM", ;	         	// 08 cIniCpos
                        	 .F.;                   // 09 lDelete , .T.
                           ) 
                          
@ (aPosObj[2,3]/2 - 10), (aPosObj[2,2]/2) BUTTON STR0035 PIXEL OF oDlgC ACTION (nANT := n,  MsDocumento("SN3", aSavSN3[nANT], 4 ) , n := nANT , oGetDB:oBROWSE:SETFOCUS())
ACTIVATE MSDIALOG oDlgC CENTER
return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Af010BlqDesbºAutor  ³ Marcos Hirakawa    º Data ³  30/07/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Bloqueia/Desbloqueia bens, atualizando campo N1_STATUS       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Atfa010                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Af010BlqDesb
Local cAliasTrb := GetNextAlias()
Local aParam	 := {}
Local cBemDe	 := Space(Len(SN1->N1_CBASE))
Local cBemAte   := cBemDe
Local cItemDe	 := Space(Len(SN1->N1_ITEM))
Local cItemAte	 := cItemDe
Local cGrupoDe	 := Space(Len(SN1->N1_GRUPO))
Local cGrupoAte := cGrupoDe
Local dAquisDe	 := Ctod("")
Local dAquisAte := Ctod("")
Local aTipos 	 := {"1-" + STR0148 , "2-" +STR0149 } //"Desbloqueia"##"Bloqueia"
Local cWhere	 := ""
Local cMsg		 := ""
Local lRet		 := .T.

//AVP2
//Verifica implementacao do AVP e AVP parcela
If lAvpAtf2 == NIL
	lAvpAtf2 := If(FindFunction("AFAvpAtf2"),AFAvpAtf2(),.F.)
Endif

//AVP2 
//Verifica se o bem foi gerado por AVP Parcela
If lAvpAtf2 .AND. SN1->N1_PATRIM = 'V' .and. Alltrim(SN1->N1_ORIGEM) == 'ATFA460'
	Help(" ",1,"AF010460BQ",,STR0145 ,1,0)  //'Este ativo foi gerado a partir do processo de constituição de provisão. Este tipo de ativo não poderá ser alterado'
	lRet  := .F.
Endif		

If lRet	

	SaveInter()
	cCadastro := STR0150 //"Parâmetros"
	
	
	
	If ParamBox( {		{ 1, STR0080, 		cBemDe  	,"@!",".T." ,"SN1",".T.",55,.F.	},; //"Do Código do Bem"
					 	{ 1, STR0081, 	cBemAte		,"@!",".T.","SN1",".T.",55,.T.	},; //"Até o Código do Bem"
					 	{ 1, STR0082, 				cItemDe		,"",".T.","",".T.",20,.F.		},; //"Do Item"
					 	{ 1, STR0083, 				cItemAte	,"",".T.","",".T.",20,.T.		},; //"Até o Item"
					 	{ 1, STR0084,				cGrupoDe	,"@!",".T.","SNG",".T.",25,.F.	},; //"Do Grupo"
					 	{ 1, STR0085,				cGrupoAte	,"@!",".T.","SNG",".T.",25,.T.	},; //"Até o Grupo"
					 	{ 1, STR0086,	dAquisDe	,"",".T.","",".T.",55,.F.		},; //"Da Data de Aquisição"
					 	{ 1, STR0087,	dAquisAte	,"",".T.","",".T.",55,.T.		},; //"Até a Data de Aquisição"
					 	{ 2, STR0088,		1			,aTipos,60,,.T.					}},STR0089,aParam,,,,,,,,.F.,.T.) //"Bloqueia/Desbloq"###"Bloqueio/Desbloqueio"
		
		// Ajusta parametro 09 (Bloqueia/Desbloq), pois a ParamBox hora retorna Caracter, hora retorna numerico, 
		// por ser um parametro tipo Combo
		mv_par09:= If(Type("mv_par09")=="N", mv_par09,Val(Left(mv_par09,1)))
		
		If mv_par09 == 1
			cWhere := "%N1_STATUS = '2'%"
			cMsg := STR0090 //"Desbloqueando"
		Else			
			cWhere := "%(N1_STATUS = '1' OR N1_STATUS = ' ')%"
			cMsg := STR0091 //"Bloqueando"
		Endif
		
		BeginSql Alias cAliasTrb
			SELECT R_E_C_N_O_ RECNOSN1
			  FROM %table:SN1%
		    WHERE N1_FILIAL = %xFilial:SN1%
		    		 AND N1_CBASE >= %exp:mv_par01%
		    		 AND N1_CBASE <= %exp:mv_par02%
		    		 AND N1_ITEM  >= %exp:mv_par03%
		    		 AND N1_ITEM  <= %exp:mv_par04%
		    		 AND N1_GRUPO >= %exp:mv_par05%
		     		 AND N1_GRUPO <= %exp:mv_par06%
		     		 AND N1_AQUISIC >= %exp:mv_par07%
		     		 AND N1_AQUISIC <= %exp:mv_par08%
		     		 AND %exp:cWhere%
		     		 AND %notDel%
		EndSql
	
		MsgRun( STR0092 + cMsg + STR0109 ,, { || ProcBlqDesb(cAliasTrb) } ) //"Aguarde " ## " ativos"
		
		(cAliasTrb)->(DbCloseArea())
	Endif
	
	RestInter()
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProcBlqDesb ºAutor  ³ Claudio Donizete   º Data ³  02/08/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Bloqueia/Desbloqueia bens, atualizando campo N1_STATUS       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Atfa010                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProcBlqDesb(cAliasTrb)

Local aArea     := GetArea()
Local nTam := Len(SN1->N1_STATUS)
Local cAtivo	:= ""
Local cBloq     := ""
Local cCabec	:= ""
Local cTexto	:= ""                   
Local lExitSNL  := AliasInDic("SNL")
Local cStatusLoc:= ""
Local cLocBloq  := ""
	
While (cAliasTrb)->(!Eof())
	SN1->(MsGoto((cAliasTrb)->RECNOSN1))
	
	If lExitSNL
    	cStatusLoc := GetAdvFval("SNL","NL_BLOQ",xFilial("SNL") + SN1->N1_LOCAL ,1,"")
    	If Alltrim(cStatusLoc) == '1'
    		cLocBloq += SN1->N1_FILIAL + " / " + SN1->N1_CBASE + " / " + SN1->N1_ITEM + " / " + SN1->N1_DESCRIC + " / " + STR0110 + SN1->N1_LOCAL + CRLF
    		(cAliasTrb)->(DbSkip())
    		Loop
    	EndIf
	EndIf
	
	RecLock("SN1",.F.)
	SN1->N1_STATUS := Str(If(mv_par09==1,1,2),nTam)
	SN1->N1_DTBLOQ := If(mv_par09==1,CTOD(""),dDataBase)
	cAtivo += SN1->N1_FILIAL + " / " + SN1->N1_CBASE + " / " + SN1->N1_ITEM + " / " + SN1->N1_DESCRIC + CRLF
	MsUnlock()
	(cAliasTrb)->(DbSkip())
End

//Monta o cabeçalho com os nomes dos campos chave da tabela SN1
dbSelectArea("SX3")
SX3->(dbSetOrder(2))		//X3_CAMPO
SX3->(dbSeek("N1_FILIAL"))
cCabec += AllTrim(X3Titulo())
SX3->(dbSeek("N1_CBASE"))
cCabec += " / " + AllTrim(X3Titulo())
SX3->(dbSeek("N1_ITEM"))
cCabec += " / " + AllTrim(X3Titulo())
SX3->(dbSeek("N1_DESCRIC"))
cCabec += " / " + AllTrim(X3Titulo())

//Resumo do bloqueio/desbloqueio de bens
DEFINE FONT oFont NAME "Mono AS" SIZE 005,012
DEFINE MSDIALOG oDlg TITLE STR0067 From 003,000 TO 340,417 PIXEL		//"Bloqueio / desbloqueio de bens"

If Empty(cAtivo)
	cAtivo += STR0066 + " " + IIF(MV_PAR09 == 1, STR0073, STR0072) + CRLF		//"Não foram encontrados bens de acordo com os parâmetros informados"##"ou os bens já encontram-se bloqueados/desbloqueados."
	cAtivo += CRLF + IIF(MV_PAR09 == 1, STR0069, STR0068)		//"Nenhum bem foi bloqueado/desbloqueado."
Else
	cTexto += IIF(MV_PAR09 == 1, STR0071, STR0070) + CRLF		//"Os seguintes bens foram bloqueados/desbloqueados:"
	cTexto += CRLF
	cTexto += cCabec + CRLF
EndIf 

cTexto += cAtivo + CRLF

If !Empty(cLocBloq)
	cTexto += STR0111 + CRLF //" Os seguintes ativos não foram efetivados porque os locais cadastrados estão bloqueados "
	cTexto += cLocBloq + CRLF   		
EndIf

@ 005,005 GET oMemo VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
oMemo:bRClicked := {||AllwaysTrue()}
oMemo:oFont := oFont
DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
ACTIVATE MSDIALOG oDlg CENTER
	
RestArea(aArea)
	
Return Nil	


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010CVMetºAutor  ³Alvaro Camillo Neto º Data ³  22/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Wizard de conversão de metodo de depreciação               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010CVMet(cAlias,nReg,nOpc)
Local nOpcRot := aRotina[nOpc][4]
Local nConfirma	:= 0 
Local aBens	:= {}
Local dUltDepr		:= GetMV("MV_ULTDEPR")+1
Local cCalcDep		:= SuperGetMv("MV_CALCDEP",.F.,"")
Local lRet		:= .T.

ALTERA := .F.

//AVP2
//Verifica implementacao do AVP e AVP parcela
If lAvpAtf2 == NIL
	lAvpAtf2 := If(FindFunction("AFAvpAtf2"),AFAvpAtf2(),.F.)
Endif


If !AliasIndic("SN0") .Or. SN3->(FieldPos("N3_VLSALV1")) <= 0 .Or. SN3->(FieldPos("N3_PERDEPR")) <= 0 .Or. SN3->(FieldPos("N3_PRODMES")) <= 0;
	.Or. SN3->(FieldPos("N3_PRODANO")) <= 0 .Or. SN3->(FieldPos("N3_TPDEPR")) <= 0 .Or. SN3->(FieldPos("N3_VMXDEPR")) <= 0
	Help(" ",1,"AF010CNOUPD",,STR0040,1,0) //"Dicionário de dados desatualizado, por favor executar a ultima versão do ATF.PRW"
	lRet := .F.
EndIf     

If lRet .and. (cCalcDep == "0" .and. !(dDataBase >= dUltDepr .and. dDataBase <= LastDay(dUltDepr))) .OR.;
	(cCalcDep == "1" .and. !(Year(dDataBase) == Year(dUltDepr)))
	Help(" ",1,"A010CONVDT",,STR0041,1,0) //"Periodo para conversao invalido."
	lRet := .F.
Endif   

//AVP2 
//Verifica se o bem foi gerado por AVP Parcela
If lRet .and. lAvpAtf2 .and. SN1->N1_PATRIM = 'V' .and. Alltrim(SN1->N1_ORIGEM) == 'ATFA460'
	Help(" ",1,"AF010460CV",,STR0147,1,0)  //'Este ativo foi gerado a partir do processo de constituição de provisão. Este tipo de ativo não poderá sofrer revisão de metodo de depreciação.'
	lRet := .F.
Endif   

If lRet
	//Atualiza a tabela SN0 - Configurações do Ativo Fixo
	If FindFunction("ATFXTabela") 
		ATFXTabela()
	EndIf
	
	If AF10SelConv(SN1->N1_CBASE,SN1->N1_ITEM,@aBens,nOpcRot)
	DEFINE WIZARD oWizard TITLE IIF(nOpcRot == OPC_CONVERSAO , STR0042,STR0043) ;//" Conversão de Método de Depreciação "##" Cancelamento da conversão de Método de Depreciação "
	       HEADER " " ; 			
	       MESSAGE STR0044;//" Apresentação "
	       TEXT IIF(nOpcRot == OPC_CONVERSAO,STR0045,STR0046) + CRLF + CRLF +;	//" Esse processo irá realizar a conversão dos métodos de depreciação do bem"##" Esse processo irá cancelar a conversão dos métodos de depreciação do bem"
	       		STR0047 + SN1->N1_CBASE + CRLF +;	//"Código Base: "
	       		STR0048 + SN1->N1_ITEM + CRLF +;	//"Item:        "
	       		STR0049 + SN1->N1_CHAPA + CRLF +;				//"Chapa:       "
	       		STR0050 + SN1->N1_DESCRIC + CRLF;				//"Descrição:   "
	       NEXT {||.T.} ;
	       FINISH {|| .T. } ;
	       PANEL
	
		//Segunda Pagina 
	   CREATE PANEL oWizard ;
	          HEADER  STR0051 ;//" Seleção dos bens" 
	          MESSAGE  ;
	          BACK {|| .T. } ;
	          NEXT {|| .T. } ;
	          FINISH {|| AF10VLMkCv(aBens,@nConfirma) } ;
	          PANEL
		
			AF10MkConv(oWizard:GetPanel(2),aBens,nOpcRot)
	
	ACTIVATE WIZARD oWizard CENTERED
	EndIf
	If nConfirma == 1
		AF010GdConv(aBens,nOpcRot)
	EndIf
Endif

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010GdConvºAutor  ³Alvaro Camillo Netoº Data ³  10/03/11    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Mostra a tela de seleção dos bens  para processamento      º±±
±±º          ³ da conversão                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ATFA010                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AF010GdConv(aBens,nOpcRot)
Local lRet 			:= .T.
Local nOpcA			:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis da MsNewGetDados()      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aHeader  		:= {} 
Local aCols		    	:= {}       
Local nOpcGet			   := GD_UPDATE							 			   	// GD_INSERT+GD_UPDATE+GD_DELETE					// Opção da MsNewGetDados
Local cLinhaOk     	:= "AF010CvLin()"  										// Funcao executada para validar o contexto da linha atual do aCols (Localizada no Fonte GS1008)
Local cTudoOk      	:= "AllwaysTrue"									   	// Funcao executada para validar o contexto geral da MsNewGetDados (todo aCols)
Local cIniCpos     	:= ""			               			  		  		// Nome dos campos do tipo caracter que utilizarao incremento automatico.
Local nFreeze      	:= 000              								   	// Campos estaticos na GetDados.
Local aAlter      	:= {}                                      		// Campos a serem alterados pelo usuario
Local cFieldOk     	:= "AllwaysTrue"						  				   // Funcao executada na validacao do campo
Local cSuperDel      := "AllwaysTrue"          			  			 		// Funcao executada quando pressionada as teclas <Ctrl>+<Delete>
Local cDelOk         := "AllwaysTrue"    					 				   // Funcao executada para validar a exclusao de uma linha do aCols
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis para a MsAdvSize e MsObjSize³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lEnchBar   		:= .F. // Se a janela de diálogo possuirá enchoicebar (.T.)
Local lPadrao    		:= .F. // Se a janela deve respeitar as medidas padrões do Protheus (.T.) ou usar o máximo disponível (.F.)
Local nMinY	    		:= 400 // Altura mínima da janela
Local aSize	   	   := MsAdvSize(lEnchBar, lPadrao, nMinY)
Local aInfo	 			:= {aSize[1],aSize[2],aSize[3],aSize[4],3,3} // Coluna Inicial, Linha Inicial
Local aObjects	  		:= {}
Local aPosObj	   	:= {}
Local aRecNo			:= {}
Local aCampos			:= {} 
Local __nQuantas	:= If(lMultMoed,AtfMoedas(),5)

Local oDlg		   	:= Nil
Local oPanelSup		:= Nil
Local oPanelInf		:= Nil
Local oPanelMed		:= Nil 
Local nX

Private oGetSN3 	:= Nil

cCadastro := STR0052 //"Conversão de Métodos de depreciação"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definição das posições dos objetos na tela³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aObjects,{100,100,.T.,.T.})// Definicoes para os dados Enchoice
aAdd(aObjects,{100,100,.T.,.T.})// Definicoes para a Getdados
aAdd(aObjects,{100,015,.T.,.F.}) 
aPosObj := MsObjSize(aInfo,aObjects) // Mantem proporcao - Calcula Horizontal


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem do acols da get de modificadores³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aAdd(aCampos,"N3_TIPO")
aAdd(aCampos,"N3_HISTOR")
aAdd(aCampos,"N3_TPDEORI") // Campo Virtual
aAdd(aCampos,"N3_TPDEPR")
aAdd(aAlter,"N3_TPDEPR")

For nX := 1 to __nQuantas 
	aAdd(aCampos,"N3_VORIG" + cValToChar(nX))
	aAdd(aCampos,IIf(nX>9,'N3_TXDEP','N3_TXDEPR') + cValToChar(nX))
	aAdd(aAlter,IIf(nX>9,'N3_TXDEP','N3_TXDEPR') + cValToChar(nX))
	aAdd(aCampos,IIf(nX>9,'N3_VRDAC','N3_VRDACM') + cValToChar(nX))
Next nX

If SN3->(FieldPos("N3_VMXDEPR")) > 0
	aAdd(aCampos,"N3_VMXDEPR")
	aAdd(aAlter ,"N3_VMXDEPR")
EndIf
If SN3->(FieldPos("N3_PERDEPR")) > 0
	aAdd(aCampos,"N3_PERDEPR")
	aAdd(aAlter ,"N3_PERDEPR")
EndIf
If SN3->(FieldPos("N3_VLSALV1")) > 0
	aAdd(aCampos,"N3_VLSALV1")
	aAdd(aAlter ,"N3_VLSALV1")
EndIf
If SN3->(FieldPos("N3_PRODMES")) > 0
	aAdd(aCampos,"N3_PRODMES")
	aAdd(aAlter ,"N3_PRODMES")
EndIf
If SN3->(FieldPos("N3_PRODANO")) > 0
	aAdd(aCampos,"N3_PRODANO")
	aAdd(aAlter ,"N3_PRODANO")
EndIf
If SN3->(FieldPos("N3_CODIND")) > 0
	aAdd(aCampos,"N3_CODIND")
	aAdd(aAlter ,"N3_CODIND")
EndIf

aHeader := AF010CvHeader(aCampos) 
aCols   := AF010CvAcols( aHeader, aBens, @aRecNo,nOpcRot )

If lRet 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Definiçãod dos Objetos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oDlg := MSDIALOG():New(aSize[7],aSize[2],aSize[6],aSize[5],cCadastro,,,,,,,,,.T.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Estrutura de Panels³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPanelSup 			:= TPanel():New(0,0,'',oDlg,, .T., .T.,, ,20,20,.T.,.T. )
	oPanelSup:Align 	:= CONTROL_ALIGN_TOP
	oPanelMed 			:= TPanel():New(0,0,'',oDlg,, .T., .T.,, ,100,100,.T.,.T. )
	oPanelMed:Align 	:= CONTROL_ALIGN_ALLCLIENT
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³MsNewGetDados³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpcRot == OPC_CONVERSAO
		nOpcGet 			:= GD_UPDATE
		cLinhaOk     	:= "AF010CvLin()" 
	Else
		nOpcGet := 0
		cLinhaOk := ""
	EndIf
	
	oGetSN3	:= 	MsNewGetDados():New(0,0,100,100,nOpcGet,;
	cLinhaOk ,cTudoOk,cIniCpos,aAlter,nFreeze,999,cFieldOk,cSuperDel,cDelOk,oPanelMed,aHeader,aCols)
	oGetSN3:obrowse:align:= CONTROL_ALIGN_ALLCLIENT
	
	oDlg:bInit 		:= EnchoiceBar(oDlg,{||nOpca:=1,If(AF010CvOk(nOpcRot),oDlg:End(),nOpca:=0)},{||oDlg:End()})
	oDlg:lCentered	:= .T.
	oDlg:Activate()
			
EndIf

If nOpcA == 1
	If nOpcRot == OPC_CONVERSAO
		MsgRun( STR0053,, {||	lRet := AF010CvGrv(oGetSN3,aRecNo) } )//"Processando Conversão..."
	Else
		MsgRun( STR0054,, {||	lRet := AF010CvCan(aRecNo) } )	//"Processando Cancelamento da Conversão..."
	EndIf
EndIf

Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF10SelConvºAutor ³Alvaro Camillo Neto º Data ³  22/02/11    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de montagem do ListBox da seleção os tipo a serem   º±±
±±º          ³ convertidos                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AF10SelConv(cBase,cItem,aBens,nOpcRot)
Local aArea := GetArea()
Local aAreaSN3 := SN3->(GetArea())
Local aAreaSN4 := SN4->(GetArea())
Local aAreaSX5 := SX5->(GetArea())
Local cDescMet	:= ""
Local cTipDepr	:= ""
Local lRet := .T.
Local dDtMovto	:= dDataBase
Local cTipoConv	:= '01/10/12/16/17' // Tipo que podem ser convertidos
Local cTipOri		:= ""
Local cDescTipo	:= ""

SN3->(dbSetOrder(1)) //N3_FILIAL+N3_CBASE+N3_ITEM+N3_TIPO+N3_BAIXA+N3_SEQ
If nOpcRot == OPC_CONVERSAO //Conversão
	// Faz o Seek dos tipo de bens não baixados
	If SN3->(MsSeek( xFilial("SN3") + cBase + cItem ))
		While SN3->(!EOF()) .And. SN3->(N3_FILIAL+N3_CBASE+N3_ITEM) == xFilial("SN3") + cBase + cItem
			If SN3->N3_BAIXA == '0' .And. (SN3->N3_TIPO $ cTipoConv) .And. Empty(SN3->N3_FIMDEPR)
				cTipDepr := IIF(Empty(SN3->N3_TPDEPR), '1', SN3->N3_TPDEPR)
				cDescMet := AllTrim(GetAdvFVal("SN0","N0_DESC01", xFilial("SN0") +'04'+ cTipDepr ,1))
				SX5->(MsSeek(xFilial("SX5") + "G1"+ SN3->N3_TIPO ))
				cDescTipo :=  Alltrim(SX5->(X5Descri()))
				aAdd(aBens,{.F., SN3->N3_FILIAL, SN3->N3_CBASE, SN3->N3_ITEM,SN3->N3_TIPO,SN3->N3_BAIXA,SN3->N3_SEQ,cTipDepr,cDescMet,cDescTipo,"",SN3->N3_AQUISIC,""} )
			EndIf
			SN3->(dbSkip())
		EndDo
	EndIf
Else //Cancelamento
	If SN3->(MsSeek( xFilial("SN3") + cBase + cItem ))
		While SN3->(!EOF()) .And. SN3->(N3_FILIAL+N3_CBASE+N3_ITEM) == xFilial("SN3") + cBase + cItem
			If SN3->N3_BAIXA == '0' .And. (SN3->N3_TIPO $ cTipoConv) .And.  SN3->N3_AQUISIC >= FirstDay(dDtMovto) .And. SN3->N3_AQUISIC <= LastDay(dDtMovto)
				SN4->(dbSetOrder(1)) //N4_FILIAL+N4_CBASE+N4_ITEM+N4_TIPO+DTOS(N4_DATA)+N4_OCORR+N4_SEQ
				//Busca o registro de aquisição do SN3
				If SN4->(dbSeek( xFilial("SN4") + SN3->(N3_CBASE+N3_ITEM+N3_TIPO) + DTOS(SN3->N3_AQUISIC)+ "05" + SN3->N3_SEQ))
					SN4->(dbSetOrder(6)) //N4_FILIAL+N4_IDMOV+N4_OCORR
					// Busca um registro de baixa com o mesmo IDMOV
					If SN4->(dbSeek( xFilial("SN4") + SN4->N4_IDMOV + "01" ) )
						cTipDepr := IIF(Empty(SN3->N3_TPDEPR), '1', SN3->N3_TPDEPR)
						cDescMet := AllTrim(GetAdvFVal("SN0","N0_DESC01", xFilial("SN0") +'04'+ cTipDepr ,1))
						cTipOri := GetAdvFVal("SN3","N3_TPDEPR", xFilial("SN3") + SN4->(N4_CODBAIX+N4_CBASE+N4_ITEM+N4_TIPO+N4_SEQ) ,8)
						SX5->(MsSeek(xFilial("SX5") + "G1"+ SN3->N3_TIPO ))
						cDescTipo :=  Alltrim(SX5->(X5Descri()))
						aAdd(aBens,{.F., SN3->N3_FILIAL, SN3->N3_CBASE, SN3->N3_ITEM,SN3->N3_TIPO,SN3->N3_BAIXA,SN3->N3_SEQ,cTipDepr,cDescMet,cDescTipo,SN4->N4_IDMOV,SN3->N3_AQUISIC,cTipOri} )
					EndIf
				EndIf
			EndIf
			SN3->(dbSkip())
		EndDo
	EndIf
EndIf

If Len(aBens) <= 0
	lRet := .F.
	Help( " ", 1, "AF010CONVE",, STR0058, 1, 0 )
EndIf

RestArea(aAreaSX5)
RestArea(aAreaSN4)
RestArea(aAreaSN3)
RestArea(aArea)
Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF10MkConvºAutor ³Alvaro Camillo Neto º Data ³  22/02/11    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de montagem do ListBox da seleção os tipo a serem   º±±
±±º          ³ convertidos                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AF10MkConv(oPanel,aBens,nOpcRot)
Local aArea := GetArea()
Local aAreaSN3 := SN3->(GetArea())
Local aAreaSN4 := SN4->(GetArea())
Local aAreaSX5 := SX5->(GetArea())
Local oCheck  	:= LoadBitmap( GetResources(), "CHECKED" )      // Legends : CHECKED  / LBOK  /LBTIK
Local oNoCheck	:= LoadBitmap( GetResources(), "UNCHECKED" )    // Legends : UNCHECKED /LBNO  
Local cDescMet	:= ""
Local cTipDepr	:= ""
Local aHeader 		:= {"", STR0055,STR0056, STR0057 } 
Local lRet := .T.
Local oMarkBem := Nil
Local dDtMovto	:= dDataBase
Local cTipoConv	:= '01/10/12/16/17' // Tipo que podem ser convertidos
Local cTipOri		:= ""   
Local cDescTipo	:= ""

SN3->(dbSetOrder(1)) //N3_FILIAL+N3_CBASE+N3_ITEM+N3_TIPO+N3_BAIXA+N3_SEQ
If Len(aBens) > 0
	oMarkBem := TwBrowse():New(005,3,200,100,,aHeader,,oPanel,,,,,,,,,,,,.T.,,.T.,,.F.,,,)
	oMarkBem:SetArray( aBens )
	oMarkBem:bLine := {|| {If(aBens[oMarkBem:nAt,1], oCheck , oNoCheck ),;
	                   aBens[oMarkBem:nAt,5],; // SN3->N3_TIPO
	                   aBens[oMarkBem:nAt,10],; //  cDescTipo - Descrição do tipo de depreciação
	                   aBens[oMarkBem:nAt,09]}} //  cDescMet  - Descrição do método de depreciação 
	oMarkBem:BLDBLCLICK := { || IIf(A010vCanCv(aBens[oMarkBem:nAt],nOpcRot), aBens[ oMarkBem:nAt , 1 ] := !aBens[ oMarkBem:nAt , 1 ], aBens[ oMarkBem:nAt , 1 ] := .F. ) , oMarkBem:Refresh() }
	oMarkBem:Align := CONTROL_ALIGN_ALLCLIENT
EndIf

RestArea(aAreaSX5)
RestArea(aAreaSN4)
RestArea(aAreaSN3)
RestArea(aArea)
Return 
                 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF10VLMkCvºAutor ³Alvaro Camillo Neto º Data ³  22/02/11    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida os bens marcados para conversao de metodos deprecia º±±
±±º          ³ção                                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF10VLMkCv(aBens,nConfirma)
Local lRet := .F.
Local nX	:= 1

For nX := 1 to Len(aBens)
	If aBens[nX][1]
		lRet := .T.
		Exit
	EndIf  
Next nX

If lRet
	nConfirma := 1
Else
	Help( " ", 1, "AF010CONV",, STR0059, 1, 0 ) 	 	//"Por favor, marque um tipo de bem "
EndIf 

Return lRet    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010CvHeaderºAutor  ³Alvaro Camillo Neto º Data ³  10/03/10º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria o Aheader da getdados                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GENERICO                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AF010CvHeader(aCampos)
Local aArea	  		:= GetArea()
Local aAreaSX3	  		:= SX3->(GetArea())
Local aHeader 		:= {}
Local nX				:= 0

SX3->(dbSetOrder(2)) // X3_CAMPO

For nX := 1 to Len(aCampos)
	If Alltrim(aCampos[nX]) == "N3_TPDEORI"		
		Aadd( aHeader, {STR0060, ;//	"Tipo Deprec Ori"
						"N3_TPDEORI",; 
						"",;
						30,;
						0,;
						"", 	;
						"€€€€€€€€€€€€€€ ",	;
						"C", 	;
						"",;
						"V" ;
						} )
	Else  
		SX3->(dbSeek(aCampos[nX])) 
				
		Aadd( aHeader, {	Rtrim( SX3->(X3Titulo())), ;
						SX3->X3_CAMPO,; 
						SX3->X3_PICTURE,;
						SX3->X3_TAMANHO,;
						SX3->X3_DECIMAL,;
						SX3->X3_VALID, 	;
						SX3->X3_USADO,	;
						SX3->X3_TIPO, 	;
						SX3->X3_F3,;
						SX3->X3_CONTEXT ;
						} )
	EndIf	
Next nX

RestArea(aAreaSX3)
RestArea(aArea)
Return(aHeader)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010CvAcolsºAutor³Alvaro Camillo Neto º Data ³  10/03/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta o aCols da getdados de conversão                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AF010CvAcols( aHeader, aBens ,aRecNo ,nOpcRot)
Local nX			:= 0 
Local nY			:= 0
Local nCols		    := 0
Local aArea			:= GetArea()
Local aCols			:= {}
Local cTipDepr   := ""
Local cDescMet   := ""    
Local cTipOri		:= ""

SN3->(dbSetOrder(1)) //N3_FILIAL+N3_CBASE+N3_ITEM+N3_TIPO+N3_BAIXA+N3_SEQ

For nY := 1 to Len(aBens)
	If aBens[nY][1] .And. SN3->(DbSeek( aBens[nY][2] + aBens[nY][3] + aBens[nY][4] + aBens[nY][5] + aBens[nY][6] + aBens[nY][7] ))
		cTipOri := IIF(Empty(aBens[nY][13]),'1',aBens[nY][13])
		aAdd(aCols,Array(Len(aHeader)+1))
		nCols ++
		For nX := 1 To Len(aHeader)
			If Alltrim(aHeader[nX][2]) == "N3_TPDEORI"
				cTipDepr := IIF(Empty(SN3->N3_TPDEPR), '1', SN3->N3_TPDEPR)
	 	   		cDescMet := AllTrim(GetAdvFVal("SN0","N0_DESC01", xFilial("SN0") +'04'+ cTipDepr ,1))
				aCols[nCols][nX] := cDescMet
			ElseIf Alltrim(aHeader[nX][2]) $ "N3_TPDEPR/N3_VMXDEPR/N3_PERDEPR/N3_VLSALV1/N3_PRODMES/N3_PRODANO" .And. nOpcRot == OPC_CONVERSAO
				aCols[nCols][nX] := CriaVar( aHeader[nX][2] , .T. )
			ElseIf Alltrim(aHeader[nX][2]) == "N3_TPDEPR"
				aCols[nCols][nX] := cTipOri 	
			Else
				aCols[nCols][nX] := SN3->( FieldGet( FieldPos( aHeader[nX][2]  ) ) )
			EndIf
		Next nX
		aCols[nCols][Len(aHeader)+1] := .F.
		aAdd( aRecNo, SN3->(Recno()) )
		/*
		Inclui os bens de tipo 11 */
		If aBens[nY,5] == "01"
			If SN3->(DbSeek(aBens[nY][2] + aBens[nY][3] + aBens[nY][4] + '11' + "0"))
				While SN3->N3_FILIAL == aBens[nY][2] .And. SN3->N3_CBASE == aBens[nY][3] .And. SN3->N3_ITEM == aBens[nY][4] .And. SN3->N3_TIPO == "11" .And. SN3->N3_BAIXA == "0"
					//Busca o registro de aquisição do SN3
					SN4->(dbSetOrder(1)) //N4_FILIAL+N4_CBASE+N4_ITEM+N4_TIPO+DTOS(N4_DATA)+N4_OCORR+N4_SEQ
					If SN4->(dbSeek( xFilial("SN4") + SN3->(N3_CBASE+N3_ITEM+N3_TIPO) + DTOS(SN3->N3_AQUISIC)+ "09" + SN3->N3_SEQ))
						SN4->(dbSetOrder(6)) //N4_FILIAL+N4_IDMOV+N4_OCORR
						// Busca um registro de baixa com o mesmo IDMOV
						If SN4->(dbSeek( xFilial("SN4") + SN4->N4_IDMOV + "01" ) )
							Aadd(aRecno,SN3->(Recno()))
						Endif
					Endif
					SN3->(DBSkip())
				Enddo
			Endif
		Endif
	EndIf
Next nY

RestArea( aArea )
Return aCols

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010CvOk ºAutor  ³Microsiga           º Data ³  03/10/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Realiza a validação de da grid de conversão de bens        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010CvOk(nOpcRot)
Local lRet := .T.
Local aCols	  := oGetSN3:aCols
Local nX		  := 0

If nOpcRot == OPC_CONVERSAO
	For nX := 1 to Len(aCols)
		lRet := AF010CvLin(nX)
		If !lRet
			Exit
		EndIf 
	Next nX
EndIf

	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010CvLin ºAutor  ³Microsiga           º Data ³ 10/03/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Realiza a validação de linha da get de conversão de bens   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010CvLin(nLinha)
Local lRet 			:= .T.
Local aHeader 		:= oGetSN3:aHeader
Local aCols	  		:= oGetSN3:aCols
Local nPosSalv		:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_VLSALV1"} )
Local nPosViUtil	:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_PERDEPR"} )
Local nPosPrdMes	:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_PRODMES"} )
Local nPosPrdAno	:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_PRODANO"} )
Local nPosTpDepr	:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_TPDEPR"} )
Local nPosValMax	:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_VMXDEPR"} ) 
Local nMoedaVMax	:= Iif(Val(GetMv("MV_ATFMDMX",.F.," "))>0, Val(GetMv("MV_ATFMDMX")), Val(cMoedaAtf))
Local nPosVlDpMax 	:= aScan(aHeader, {|x| AllTrim(x[2]) == IIf(nMoedaVMax>9,'N3_VRDAC','N3_VRDACM') + cValToChar(nMoedaVMax) } ) 
Local nPosVlDepSav	:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_VRDACM1" } ) 
Local nPosVlOriSav	:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_VORIG1" }) 
Local nPosTipo		:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_TIPO"}) 
Local nPosTpSaldo	:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_TPSALDO"})
Local nPosCodInd	:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_CODIND"})
Local nI 			:= 0  
Local aSN0 			:= {}
Local nPos 			:= 0
Local cCodOri 		:= ''

Default nLinha := oGetSN3:nAt  

//---------------------------------------------------------
//Carrega os códigos de metodo de depreciação
//---------------------------------------------------------
dbSelectArea('SN0')
aAreaSN0 := SN0->(GetArea())
SN0->(dbSetOrder(1))		//N0_FILIAL+N0_TABELA+N0_CHAVE
If SN0->(MsSeek(xFilial('SN0') + '04'))
	Do While !SN0->(Eof()) .And. xFilial("SN0") + '04' == SN0->N0_FILIAL + SN0->N0_TABELA
		aAdd( aSN0, {SN0->N0_CHAVE, SN0->N0_DESC01} )
		SN0->(dbSkip())
	EndDo
EndIf*

//Verifica qual o codigo baseado na descrição 
nPos := AsCan(aSN0,{|aX| AllTrim(aX[2]) == aCols[nLinha][3]})
cCodOri := AllTrim(aSN0[nPos][1])

RestArea(aAreaSN0)

If lRet .And. nPosTpDepr > 0 .AND. cCodOri ==  aCols[nLinha][nPosTpDepr]
	HELP("",1,"AF010NOALT")  //Tipo de Depreciação Original igual ao novo Tipo de Depreciação do Bem.
	lRet := .F.
EndIf

If lRet .And. nPosTpDepr > 0 .And. nPosViUtil > 0
	If !aCols[nLinha][Len(aHeader)+1] .And. aCols[nLinha][nPosTpDepr] == "6" .And. aCols[nLinha][nPosViUtil] == 0
		HELP("",1,"AF010VDUTI") // " O campo de vida util é obrigatório para esse tipo de depreciação "
		lRet := .F.
	EndIf
EndIf

If lRet .And. nPosTpDepr > 0 .And. nPosSalv > 0 .And. nPosViUtil > 0
	If !aCols[nLinha][Len(aHeader)+1] .And. aCols[nLinha][nPosTpDepr] == "2" .And. (aCols[nLinha][nPosSalv] == 0 .Or. aCols[nLinha][nPosViUtil] == 0)
		HELP("",1,"AF010NOSAL")  // "Os campos de vida util do bem e valor de salvamento sao obrigatorios para esse tipo de depreciação"
		lRet := .F.
	EndIf
EndIf

If lRet .And. nPosTpDepr > 0 .And. nPosViUtil > 0
	If !aCols[nLinha][Len(aHeader)+1] .And. aCols[nLinha][nPosTpDepr] == "3" .And. aCols[nLinha][nPosViUtil] == 0
		HELP("",1,"AF010VDUTI")// " O campo de vida util é obrigatório para esse tipo de depreciação "
		lRet := .F.
	EndIf
EndIf

If lRet .And. nPosTpDepr > 0 .And. nPosPrdMes > 0 .And. nPosPrdAno > 0
	If !aCols[nLinha][Len(aHeader)+1] .And. aCols[nLinha][nPosTpDepr] $ "4/5" .And. (aCols[nLinha][nPosPrdMes] == 0 .OR.  aCols[nLinha][nPosPrdAno] == 0)
		HELP("",1,"AF010FPROD")//Para calculo pelo método de produção de ativos é necessário informar o fator de produção.
		lRet := .F.
	EndIf  
	If !aCols[nLinha][Len(aHeader)+1] .And. aCols[nLinha][nPosTpDepr] $ "4/5" .And. aCols[nLinha][nPosPrdMes] > aCols[nLinha][nPosPrdAno]
	  	Help( " ", 1, "AF010FPRA",, STR0061, 1, 0 ) //"Para calculo pelo método de produção de ativos a produção do periodo deve ser menor ou igual a produção prevista"
		lRet := .F.
	EndIf  	
EndIf

If lRet .And. nPosTpDepr > 0 .And. nPosValMax > 0
	If !aCols[nLinha][Len(aHeader)+1] .And. aCols[nLinha][nPosTpDepr] == "7" .And. aCols[nLinha][nPosValMax] == 0
		HELP("",1,"AF010VMXD")//Para o calculo pelo método Linear com valor maximo de depreciacao é obrigatorio o valor maximo de depreciacao
		lRet := .F.
	EndIf
EndIf

If lRet .And. nPosTpDepr > 0 .And. nPosValMax > 0 .And. nPosVlDpMax > 0
	If !aCols[nLinha][Len(aHeader)+1] .And. aCols[nLinha][nPosTpDepr] == "7" .And.  aCols[nLinha][nPosValMax] < aCols[nLinha][nPosVlDpMax] 
		Help( " ", 1, "AF010CVVMX",,STR0062, 1, 0 ) // "Para o calculo desse método de depreciação o valor máximo não pode ser menor que o valor depreciação acumulada atual "
		lRet := .F.
	EndIf
EndIf

If lRet .And. nPosTpDepr > 0 .And. nPosSalv > 0 .And. nPosVlDepSav > 0 .And. nPosVlOriSav > 0
	If !aCols[nLinha][Len(aHeader)+1] .And. aCols[nLinha][nPosTpDepr] == "2" .And. aCols[nLinha][nPosSalv] > aCols[nLinha][nPosVlOriSav] - aCols[nLinha][nPosVlDepSav]  
		Help( " ", 1, "AF010CVSALV",,STR0063, 1, 0 ) // "Para o calculo desse método de depreciação, o valor de salvamento não pode ser maior que o valor contábil do bem "
		lRet := .F.
	EndIf
EndIf

If lRet .And. nPosTpSaldo > 0  .And. nPosTipo > 0 .and. M->N3_TIPO $ "10/16/17"
	For nI := 1 To Len(aCols)
		If nI != nLinha
			If (aCols[nI,nPosTipo] == aCols[nLinha,nPosTipo]) .and. (aCols[nI,nPosTpSaldo] == aCols[nLinha,nPosTpSaldo]) .and. !GDDeleted(nI,aHeader,aCols) .and. !GDDeleted(nLinha,aHeader,aCols)
				Help(" ",1,"AF010TP10",,STR0103,1,0)  //"Tipo de Ativo com Depreciacao Gerencial e Tipo de Saldo duplicado"
		   		lRet := .F.
		   		Exit
			EndIf
		EndIf
	Next nI
EndIf

If lRet .And. nPosTipo > 0 .And. nPosTpDepr > 0 .And. nPosCodInd > 0
	If !aCols[nLinha][Len(aHeader)+1] .And. aCols[nLinha][nPosTipo] == "10" .And. aCols[nLinha][nPosTpDepr] == "A" .And. Empty(aCols[nLinha][nPosCodInd])
		HELP("",1,"AF010CODIN") // "Código do índice não informado."##"Informe o código do índice para bens com tipo de depreciação cálculo por índice."
		lRet := .F.
	EndIf
EndIf



Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010CvGrvPºAutor  ³TOTVS			    º Data ³  13/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Realiza a conversão, realizando a baixa de um              º±±
±±º          ³ tipo e criando o novo                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010CvGrv(oGetSN3,aRecNo)

Local nTaxa			:= 0
Local nPeriodo 	:= 1
Local aStru			:= {}
Local cCalcDep		:= SuperGetMv("MV_CALCDEP",.F.,"")
Local aDados		:= {}
Local aArea			:= GetArea()
Local aAreaSN3		:= SN3->(GetArea())
Local nQtdOrig 		:= IIF(SN1->N1_QUANTD == 0,1,SN1->N1_QUANTD)
Local __nQuantas	:= If(lMultMoed,AtfMoedas(),5)
Local cMoed			:= ""
Local aRecAtf 		:= {}
Local cIDMOV	:= ""
Local cTpSaldo	:= ""
Local lSN3Saldo := SN3->(FieldPos("N3_TPSALDO")) > 0
Local cOcorr 	:= ""
Local aDadosComp :={}
Local aValores   := {}
Local aCols := oGetSN3:aCols
Local aHeader := oGetSN3:aHeader
Local nCampo 	:= 0
Local nLinha 	:= 0
Local dDtMovto := dDataBase
Local lOpenHdl	:= .T.
Local cPadrao	:= ""
Local lMostra	:= .T.

//AVP
//Arrays de recnos dos registros do tipo 14 
//que forma incluidos ou baixados
Local aRec14Bxd := {}
Local aRec14New := {}
Local aRecCtb   := {}

//MRG
//Verifica implementacao da Margem Gerencial
Local lMargem := If(FindFunction("AFMrgAtf"),AFMrgAtf(),.F.)

// Verificação da classificação de Ativo se sofre depreciação
Local lAtClDepr := .F.

Private dBaixa030	:= dDataBase
Private nValCorr	:= 0
Private aVlrAtual	:= IIf(lMultMoed, AtfMultMoe(,,{|x| 0}) , {0,0,0,0,0} )
Private aVlResid 	:= IIf(lMultMoed, AtfMultMoe(,,{|x| 0}) , {0,0,0,0,0} )
Private aValBaixa	:= IIf(lMultMoed, AtfMultMoe(,,{|x| 0}) , {0,0,0,0,0} )
Private aValDepr 	:= IIf(lMultMoed, AtfMultMoe(,,{|x| 0}) , {0,0,0,0,0} )
Private aDepr 		:= IIf(lMultMoed, AtfMultMoe(,,{|x| 0}) , {0,0,0,0,0} )
Private dDindepr
Private lUmaVez		:= .T.
Private lAuto		:= .T.
Private nValCorDep	:= 0
Private lSN7      	:= .F.
Private lUsaMntAt	:= .F.
Private cMotivo		:= "13"
Private nPercBaixa	:= 100
Private lQuant		:= .F.
Private lPrim		:= .T.
Private cLoteAtf 	:= LoteCont("ATF")
Private nTotal 		:= 0
Private nHdlPrv		:= 0

aStru := SN3->(dbStruct())
dbSelectArea("SN3")
dbSetOrder( 1 )

Pergunte("AFA010",.F.)
//Carrega os paremetros passados pela execauto
AF010PerAut()
lMostra := MV_PAR01 == 1

//AVP
//Inclui os bens do tipo 14 no acols
If lAvpAtf
	AF010CV14(aCols,aHeader,aRecNo)
Endif	

//MRG
//Inclui os bens do tipo 15 no acols
If lMargem
	AF010CV15(aCols,aHeader,aRecNo)
Endif	

/* Inclui os bens do tipo 11 no acols */
AF010CV11(aCols,aHeader,aRecNo)

For nLinha := 1 to Len(aCols)
	SN3->(dbGoto(aRecNo[nLinha]))
	dDinDepr := SN3->N3_DINDEPR
	cIDMOV := ""
	
	//Salva os dados do SN3 atual
	For nCampo := 1 to Len(aStru)
		AAdd(aDados,{ aStru[nCampo,1] , SN3->&(aStru[nCampo,1]) })
	Next
	
	For nCampo := 1 to __nQuantas
		cMoed := Alltrim(Str(nCampo))
		aValBaixa[nCampo] := Abs(SN3->&("N3_VORIG"+cMoed))
		aVlrAtual[nCampo] := aValBaixa[nCampo]
	Next
	
	//AVP
	//Inclui os bens do tipo 14
	If lAvpAtf .and. SN3->N3_TIPO == '14'
 	  	aadd(aRec14Bxd,SN3->(RECNO()))
	Endif

	//Realiza a Baixa e cria o nHdlPrv
	Af030Calc("SN3", "", "",.F.,0,nQtdOrig,.F. ,@cIDMOV,.F.,"81C")
	
	//Cria o novo item no SN3 com as mesmas informações do N3 original, exceto pelas informações da grid
	cSeq	 := AtfxUltSeq(SN3->N3_CBASE,SN3->N3_ITEM)
	cSeq := Soma1(cSeq)
	Reclock("SN3",.T.)
	For nCampo := 1 to Len(aDados)
		SN3->(&(aDados[nCampo][1])) := aDados[nCampo][2]
	Next nCampo
	
	SN3->N3_DINDEPR	:= dDinDepr
	SN3->N3_AQUISIC	:= dDtMovto
	SN3->N3_SEQ		:= cSeq
	
	For nCampo := 1 To Len( aHeader )
		If aHeader[ nCampo, 10 ] <> "V"
			FieldPut( FieldPos( aHeader[ nCampo, 2 ] ), aCOLS[ nLinha, nCampo ] )
		Endif
	Next nCampo
	
	MsUnlock()
	
	//AVP
	//Inclui AVP para a nova sequencia.
	If lAvpAtf .and. SN3->N3_TIPO == '14'
  	 	aadd(aRec14New,SN3->(RECNO()))
	Endif
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Movimento de Aquisição³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cOcorr 	   := 	If(SN3->N3_TIPO == "11","09","05")
	aDadosComp := ATFXCompl( 0 , &(If(Val(cMoedaAtf)>9,'SN3->N3_TXDEP','SN3->N3_TXDEPR')+cMoedaAtf),/*cMotivo*/,/*cCodBaix*/,/*cFilOrig*/,/*cSerie*/,/*cNota*/,/*nVenda*/,/*cLocal*/, IIf(SN3->(FieldPos("N3_PRODMES"))>0,SN3->N3_PRODMES,0) )
	aValorMoed := AtfMultMoe(,,{|x| SN3->&("N3_VORIG" + Alltrim(Str(x)) ) })
	If lSN3Saldo
		cTpSaldo := SN3->N3_TPSALDO
	EndIf
	ATFXMOV(cFilAnt,@cIDMOV,dDtMovto,cOcorr,SN3->N3_CBASE,SN3->N3_ITEM,SN3->N3_TIPO,SN3->N3_BAIXA,SN3->N3_SEQ,SN3->N3_SEQREAV,"1",SN1->N1_QUANTD,cTpSaldo,,aValorMoed,aDadosComp,,.T.)
	
	Pco_aRecno(aRecAtf, "SN4", 2)  //inclusao ou alteracao
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza arquivo movimenta‡„o (Corre‡„o)                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF SN3->N3_VRCACM1 > 0
		cOcorr 	   := "07"
		aDadosComp := ATFXCompl( /*nTaxaMedia*/, &(If(Val(cMoedaAtf)>9,'SN3->N3_TXDEP','SN3->N3_TXDEPR')+cMoedaAtf),/*cMotivo*/,/*cCodBaix*/,/*cFilOrig*/,/*cSerie*/,/*cNota*/,/*nVenda*/,/*cLocal*/, IIf(SN3->(FieldPos("N3_PRODMES"))>0,SN3->N3_PRODMES,0) )
		aValorMoed   := If(lMultMoed, AtfMultMoe(,,{|x| 0}) , {0,0,0,0,0} )
		aValorMoed[1] := Round(SN3->N3_VRCACM1 , X3Decimal("N4_VLROC1") )
		If lSN3Saldo
			cTpSaldo := SN3->N3_TPSALDO
		EndIf
		ATFXMOV(cFilAnt,@cIDMOV,dDtMovto,cOcorr,SN3->N3_CBASE,SN3->N3_ITEM,SN3->N3_TIPO,SN3->N3_BAIXA,SN3->N3_SEQ,SN3->N3_SEQREAV,"1",0,cTpSaldo,,aValorMoed,aDadosComp)
		
		Pco_aRecno(aRecAtf, "SN4", 2)  //inclusao ou alteracao
	EndIF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza arquivo movimenta‡„o (Corre‡„o)                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF SN3->N3_VRCACM1 > 0
		cOcorr 	   := "07"
		aDadosComp := ATFXCompl( /*nTaxaMedia*/, &(If(Val(cMoedaAtf)>9,'SN3->N3_TXDEP','SN3->N3_TXDEPR')+cMoedaAtf),/*cMotivo*/,/*cCodBaix*/,/*cFilOrig*/,/*cSerie*/,/*cNota*/,/*nVenda*/,/*cLocal*/, IIf(SN3->(FieldPos("N3_PRODMES"))>0,SN3->N3_PRODMES,0) )
		aValorMoed   := If(lMultMoed, AtfMultMoe(,,{|x| 0}) , {0,0,0,0,0} )
		aValorMoed[1] := Round(SN3->N3_VRCACM1 , X3Decimal("N4_VLROC1") )
		If lSN3Saldo
			cTpSaldo := SN3->N3_TPSALDO
		EndIf
		ATFXMOV(cFilAnt,@cIDMOV,dDtMovto,cOcorr,SN3->N3_CBASE,SN3->N3_ITEM,SN3->N3_TIPO,SN3->N3_BAIXA,SN3->N3_SEQ,SN3->N3_SEQREAV,"2",0,cTpSaldo,,aValorMoed,aDadosComp)
		
		Pco_aRecno(aRecAtf, "SN4", 2)  //inclusao ou alteracao
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza arquivo Movimenta‡”es (Corre‡„o da Deprecia‡„o)               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF SN3->N3_VRCDA1 > 0
		cOcorr 	   := "08"
		aDadosComp := ATFXCompl( /*nTaxaMedia*/, &(If(Val(cMoedaAtf)>9,'SN3->N3_TXDEP','SN3->N3_TXDEPR')+cMoedaAtf),/*cMotivo*/,/*cCodBaix*/,/*cFilOrig*/,/*cSerie*/,/*cNota*/,/*nVenda*/,/*cLocal*/, IIf(SN3->(FieldPos("N3_PRODMES"))>0,SN3->N3_PRODMES,0) )
		aValorMoed   := If(lMultMoed, AtfMultMoe(,,{|x| 0}) , {0,0,0,0,0} )
		aValorMoed[1] := Round(SN3->N3_VRCDA1 , X3Decimal("N4_VLROC1") )
		If lSN3Saldo
			cTpSaldo := SN3->N3_TPSALDO
		EndIf
		ATFXMOV(cFilAnt,@cIDMOV,dDtMovto,cOcorr,SN3->N3_CBASE,SN3->N3_ITEM,SN3->N3_TIPO,SN3->N3_BAIXA,SN3->N3_SEQ,SN3->N3_SEQREAV,"5",0,cTpSaldo,,aValorMoed,aDadosComp)
		
		Pco_aRecno(aRecAtf, "SN4", 2)  //inclusao ou alteracao
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza arquivo Movimenta‡”es (Deprecia‡„o)                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF &('SN3->N3_VRDACM'+cMoedaAtf) > 0
		cOcorr 	   := IIF( SN3->N3_TIPO $ "10,12,16,17,50,51,52,53,54", "20", IIF(SN3->N3_TIPO == "07","10",IIF(SN3->N3_TIPO=="08","12",IIF(SN3->N3_TIPO == "09","11","06"))))
		aDadosComp := ATFXCompl( SN3->N3_VRDACM1 / &(If(Val(cMoedaAtf)>9,'SN3->N3_VRDAC','SN3->N3_VRDACM')+cMoedaAtf) , &(If(Val(cMoedaAtf)>9,'SN3->N3_TXDEP','SN3->N3_TXDEPR')+cMoedaAtf),/*cMotivo*/,/*cCodBaix*/,/*cFilOrig*/,/*cSerie*/,/*cNota*/,/*nVenda*/,/*cLocal*/, IIf(SN3->(FieldPos("N3_PRODMES"))>0,SN3->N3_PRODMES,0) )
		aValorMoed := AtfMultMoe(,,{|x| SN3->&(IIf(x>9,"N3_VRDAC","N3_VRDACM") + Alltrim(Str(x)) ) })
		If lSN3Saldo
			cTpSaldo := SN3->N3_TPSALDO
		EndIf
		ATFXMOV(cFilAnt,@cIDMOV,dDtMovto,cOcorr,SN3->N3_CBASE,SN3->N3_ITEM,SN3->N3_TIPO,SN3->N3_BAIXA,SN3->N3_SEQ,SN3->N3_SEQREAV,"4",0,cTpSaldo,,aValorMoed,aDadosComp,,Inclui)
		
		Pco_aRecno(aRecAtf, "SN4", 2)  //inclusao ou alteracao
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza arquivo Movimenta‡”es (Corre‡„o da Deprecia‡„o)               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF SN3->N3_VRCDA1 > 0
		cOcorr 	   := "08"
		aDadosComp := ATFXCompl( 0 , &(If(Val(cMoedaAtf)>9,'SN3->N3_TXDEP','SN3->N3_TXDEPR')+cMoedaAtf),/*cMotivo*/,/*cCodBaix*/,/*cFilOrig*/,/*cSerie*/,/*cNota*/,/*nVenda*/,/*cLocal*/, IIf(SN3->(FieldPos("N3_PRODMES"))>0,SN3->N3_PRODMES,0) )
		aValorMoed := AtfMultMoe(,,{|x| SN3->&(IIf(x>9,"N3_VRDAC","N3_VRDACM") + Alltrim(Str(x)) ) })
		If lSN3Saldo
			cTpSaldo := SN3->N3_TPSALDO
		EndIf
		ATFXMOV(cFilAnt,@cIDMOV,dDtMovto,cOcorr,SN3->N3_CBASE,SN3->N3_ITEM,SN3->N3_TIPO,SN3->N3_BAIXA,SN3->N3_SEQ,SN3->N3_SEQREAV,"4",0,cTpSaldo,,aValorMoed,aDadosComp,,Inclui)
		
		Pco_aRecno(aRecAtf, "SN4", 2)  //inclusao ou alteracao
	EndIf
	
	//Grava os Saldos
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava no SN5 o tipo da Imobiliza‡„o.                    ³
	//³ Se for imobiliza‡„o normal             = 1              ³
	//³ Se                  Reavali‡„o         = 3              ³
	//³ Se                  Capital            = A              ³
	//³ Se                  Capital Prejuizo   = B              ³
	//³ Se Baixa Capital                       = C              ³
	//³ Se ""               Capital Prejuizo   = D              ³
	//³ Se ""               Correcao de Capital= P              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lAtClDepr := Iif(FindFunction("AtClssVer"),AtClssVer(SN1->N1_PATRIM),SN1->N1_PATRIM $ "NID")
	IF lAtClDepr .OR. EMPTY(SN1->N1_PATRIM)
		cTipoImob := Iif(SN3->N3_TIPO$"02/05","3","1")
		cTipoCorr := "6"
	Elseif SN1->N1_PATRIM $ "CSA"
		cTipoImob := "A"
		cTipoCorr := "O"
	Else
		cTipoImob := "B"
		cTipoCorr := "6"
	End
	
	If !(SN3->N3_TIPO $ "07,08,09")
		// *******************************
		// Controle de multiplas moedas  *
		// *******************************
		If lMultMoed
			aValorMoed := AtfMultMoe("SN3","N3_VORIG")
		EndIf
		ATFSaldo(	SN3->N3_CCONTAB,dDtMovto,cTipoImob,SN3->N3_VORIG1,SN3->N3_VORIG2,SN3->N3_VORIG3,;
		SN3->N3_VORIG4,SN3->N3_VORIG5,"+",,SN3->N3_SUBCCON,,SN3->N3_CLVLCON,SN3->N3_CUSTBEM,"1", aValorMoed )
		// *******************************
		// Controle de multiplas moedas  *
		// *******************************
		If lMultMoed
			aValorMoed := AtfMultMoe(,,{|x| If(x=1,SN3->N3_VRCACM1,0) })
		EndIf
		ATFSaldo(	SN3->N3_CCONTAB,dDtMovto,cTipoCorr, SN3->N3_VRCACM1,0,0,0,0 ,;
		"+",,SN3->N3_SUBCCON,,SN3->N3_CLVLCON,SN3->N3_CUSTBEM,"1", aValorMoed )
	Endif
	// *******************************
	// Controle de multiplas moedas  *
	// *******************************
	If lMultMoed
		aValorMoed := AtfMultMoe(,,{|x| If(x=1,SN3->N3_VRCACM1,0) })
	EndIf
	ATFSaldo(	SN3->N3_CCORREC,dDtMovto,cTipoCorr, SN3->N3_VRCACM1,0,0,0,0 ,;
	"+",,SN3->N3_SUBCCOR,,SN3->N3_CLVLCOR,SN3->N3_CCCORR,"2", aValorMoed )
	
	lAtClDepr := Iif(FindFunction("AtClssVer"),AtClssVer(SN1->N1_PATRIM),SN1->N1_PATRIM $ "NID")
	If lAtClDepr .OR. EMPTY(SN1->N1_PATRIM)
		
		cTipoImob := If( !SN3->N3_TIPO $ "08,09,10,12,16,17,50,51,52,53,54", "4", If(SN3->N3_TIPO $ "10,12,16,17,50,51,52,53,54","Y",If(SN3->N3_TIPO=="09","L","K")))
		// *******************************
		// Controle de multiplas moedas  *
		// *******************************
		If lMultMoed
			aValorMoed := AtfMultMoe("SN3","N3_VRDACM")
		EndIf
		ATFSaldo(	SN3->N3_CCDEPR ,dDtMovto,cTipoImob, SN3->N3_VRDACM1,SN3->N3_VRDACM2  ,;
		SN3->N3_VRDACM3,SN3->N3_VRDACM4,SN3->N3_VRDACM5 ,"+",,SN3->N3_SUBCCDE,,SN3->N3_CLVLCDE,SN3->N3_CCCDEP,"4", aValorMoed )
		// *******************************
		// Controle de multiplas moedas  *
		// *******************************
		If lMultMoed
			aValorMoed := AtfMultMoe(,,{|x| If(x=1,SN3->N3_VRCDA1,0) })
		EndIf
		ATFSaldo(	SN3->N3_CCDEPR ,dDtMovto,"7", SN3->N3_VRCDA1,0,0,0,0 ,;
		"+",,SN3->N3_SUBCCDE,,SN3->N3_CLVLCDE,SN3->N3_CCCDEP,"4", aValorMoed )
		// *******************************
		// Controle de multiplas moedas  *
		// *******************************
		If lMultMoed
			aValorMoed := AtfMultMoe(,,{|x| If(x=1,SN3->N3_VRCDA1,0) })
		EndIf
		ATFSaldo(	SN3->N3_CDESP  ,dDtMovto,"7", SN3->N3_VRCDA1,0,0,0,0 ,;
		"+",,SN3->N3_SUBCDES,,SN3->N3_CLVLDES,SN3->N3_CCCDES,"5", aValorMoed )
	Endif
	
	// Contabiliza a criação do novo tipo SN3
	cPadrao := "80C"	
	If nHdlPrv > 0 .And. VerPadrao(cPadrao)
		nTotal += DetProva(nHdlPrv,cPadrao,AllTrim("ATFA010"),cLoteAtf)
	Endif
	
Next nLinha

//AVP
If lAvpAtf

	//Gravacao do AVP da Conversao do metodo de depreciacao
	If Len(aRec14Bxd) > 0 .and. Len(aRec14New) > 0 
		aRecCtb :=	AF010AVPCV(aRec14Bxd,aRec14New,cIdMov) 
	Endif

	//Contabilizacao do AVP da Conversao do metodo de depreciacao
	If lAvpAtf .and. Len(aRecCtb) > 0             
		//Contabiliza os movimentos de AVP gerados pela baixa
		AF450CtbAvp (aRecCTB,.F.,@nTotal,@nHdlPrv,@cArquivo,"ATFA010")
		aRecCtb := {}
	Endif
Endif

If nHdlPrv > 0 .And. ( nTotal > 0 )
	RodaProva(nHdlPrv, nTotal)
	cA100Incl(cArquivo,nHdlPrv,3,cLoteAtf,lMostra,.F.)
Endif

//integracao com modulo de planejamento e controle orcamentario
If SuperGetMV("MV_PCOINTE",.F.,"2")=="1"
	Atf_IntPco(aRecAtf)
EndIf

RestArea(aAreaSN3)
RestArea(aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010CvCanºAutor  ³Microsiga           º Data ³  03/17/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Realiza o cancelamento da conversão, realizando o cancela  º±±
±±º          ³ mento da baixa e excluindo o tipo atual                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010CvCan(aRecNo)

Local aArea			:= GetArea()
Local aAreaSN3		:= SN3->(GetArea())
Local aAreaSN4		:= SN4->(GetArea())
Local nLinha 	:= 0
Local dDtMovto := dDataBase
Local lCtbPrim	:= .T.
Local cPadrao	:= ""  
Local cBase	:= ""
Local cItem	:= ""
Local cTipo	:= ""
Local cSeq	:= ""   
Local nRecSn3	:= 0
Local lMostra	:= .T.


Private dBaixa030	:= dDataBase
Private nValCorr	:= 0
Private aVlrAtual	:= IIf(lMultMoed, AtfMultMoe(,,{|x| 0}) , {0,0,0,0,0} )
Private aVlResid 	:= IIf(lMultMoed, AtfMultMoe(,,{|x| 0}) , {0,0,0,0,0} )
Private aValBaixa	:= IIf(lMultMoed, AtfMultMoe(,,{|x| 0}) , {0,0,0,0,0} )
Private aValDepr 	:= IIf(lMultMoed, AtfMultMoe(,,{|x| 0}) , {0,0,0,0,0} )
Private aDepr 		:= IIf(lMultMoed, AtfMultMoe(,,{|x| 0}) , {0,0,0,0,0} )
Private dDindepr
Private lUmaVez		:= .T.
Private lAuto	 		:= .T.
Private nValCorDep	:= 0
Private lSN7      	:= .F.
Private lUsaMntAt		:= .F.
Private cMotivo		:= "13"
Private nPercBaixa	:= 100
Private lQuant	  		:= .F.
Private lPrimlPad 	:= .F.
Private cLoteAtf 		:= LoteCont("ATF")
Private nTotal 		:= 0
Private nHdlPrv		:= 0    
Private lAtfCont     := AllTrim(GetMv("MV_ATFCONT",.F.,"O")) == "O"

Pergunte("AFA010",.F.)
//Carrega os paremetros passados pela execauto
AF010PerAut()
lMostra := MV_PAR01 == 1

SN3->(dbSetOrder(8)) //N3_FILIAL+N3_CODBAIX+N3_CBASE+N3_ITEM+N3_TIPO+N3_SEQ


For nLinha := 1 to Len(aRecNo)
	Begin TRANSACTION
	
	SN3->(dbGoto(aRecNo[nLinha]))
	
	cBase	:= SN3->N3_CBASE
	cItem	:= SN3->N3_ITEM
	cTipo	:= SN3->N3_TIPO
	cSeq	:= SN3->N3_SEQ
	cIdMov := GetAdvFVal("SN4","N4_IDMOV", xFilial("SN4") + SN3->(N3_CBASE+N3_ITEM+N3_TIPO) + DTOS(SN3->N3_AQUISIC)+ If(SN3->N3_TIPO == "11","09","05") + SN3->N3_SEQ ,1)
	cPadrao := "80D"

	If lCtbPrim .And. VerPadrao(cPadrao)
		nHdlPrv := HeadProva(cLoteAtf,"ATFA010",Substr(cUsername,1,6),@cArquivo)  
		lCtbPrim := .F.
	EndIf
	
	If nHdlPrv > 0 .And. VerPadrao(cPadrao)
		nTotal += DetProva(nHdlPrv,cPadrao,AllTrim("ATFA010"),cLoteAtf)
	Endif
	
	//Exclui os movimentos do Bem
	SN4->(dbSetOrder(5)) //N4_FILIAL+N4_CODBAIX+N4_CBASE+N4_ITEM+N4_TIPO+N4_SEQ
   If SN4->(dbSeek(xFilial("SN4") + SN3->(N3_CODBAIX+N3_CBASE+N3_ITEM+N3_TIPO+N3_SEQ) ))
   	While SN4->(!EOF()) .And. SN4->(N4_FILIAL+N4_CODBAIX+N4_CBASE+N4_ITEM+N4_TIPO+N4_SEQ) == xFilial("SN4") + SN3->(N3_CODBAIX+N3_CBASE+N3_ITEM+N3_TIPO+N3_SEQ)
   		RecLock("SN4",.F.)
   		SN4->(dbDelete())
   		MsUnLock() 
   		SN4->(dbSkip())
   	EndDo
   EndIf
 	
 	//Exclui o SN3
 	RecLock("SN3",.F.)
 	SN3->(dbDelete())
  	MsUnLock() 
  	
  	//Busco o Movimento de Baixa para cancelar a Baixa
	SN4->(dbSetOrder(6)) //N4_FILIAL+N4_IDMOV+N4_OCORR
	If SN4->(dbSeek( xFilial("SN4") + cIdMov + "01" ))
		If SN3->(dbSeek(xFilial("SN3") + SN4->(N4_CODBAIX+N4_CBASE+N4_ITEM+N4_TIPO+N4_SEQ) ))
			nRecSn3 := SN3->(Recno())
		EndIf
	EndIf	
		
	//Cancela a Baixa do Bem
	If nRecSn3 > 0
		SN3->(dbGoto(nRecSn3))
		A030AtuArq("SN3",.F.,dDtMovto, , , ,.F.,"81D")
	Else                  
		Help( " ", 1, "AF010CONV",, STR0064, 1, 0 ) 
		DisarmTransaction()
		Return()
	EndIf 
	
	End Transaction
	
Next nLinha

If nHdlPrv > 0 .And. ( nTotal > 0 )
	RodaProva(nHdlPrv, nTotal)
	cA100Incl(cArquivo,nHdlPrv,3,cLoteAtf,lMostra,.F.)
Endif


RestArea(aAreaSN4)
RestArea(aAreaSN3)
RestArea(aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A010vCanCvºAutor  ³Microsiga           º Data ³  03/18/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o cancelamento da conversão verificando se foi      º±±
±±º          ³ realizada alguma operação após a conversão                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A010vCanCv(aBensLinha,nOpcRot)
Local lRet		 := .T.
Local aArea 	:= GetArea()
Local aAreaSN4 := SN4->(GetArea())
Local cBase := aBensLinha[3] 
Local cItem := aBensLinha[4] 
Local cTipo := aBensLinha[5] 
Local cIdMov:= aBensLinha[11] 
Local dDataConv:= aBensLinha[12] 

SN4->(dbSetOrder(1)) //N4_FILIAL+N4_CBASE+N4_ITEM+N4_TIPO+DTOS(N4_DATA)+N4_OCORR+N4_SEQ
If nOpcRot != OPC_CONVERSAO
	If SN4->(dbSeek( xFilial("SN4") + cBase + cItem + cTipo + DTOS(dDataConv)  ) )
		While SN4->(!EOF()) .And. SN4->(N4_FILIAL+N4_CBASE+N4_ITEM+N4_TIPO ) == xFilial("SN4") + cBase + cItem + cTipo .And. SN4->N4_DATA >= dDataConv
			// Se tiver um movimento com IDMOV diferente da conversão, não será possivel cancelar a conversão
			If Alltrim(SN4->N4_IDMOV) > Alltrim(cIdMov)  
				lRet := .F.
				Help( " ", 1, "AF010CANCV",, STR0065, 1, 0 ) //"Não é possível cancelar a conversão, pois existe movimentação após a operação"
				Exit
			EndIf
			SN4->(dbSkip())
		EndDo
	EndIf

	//AVP
	//Caso seja um tipo 10
	//Verifico se o mesmo possui tipo 14 (AVP)
	//Nesta caso nao se pode cancelar a conversao, mas deve ser feita uma nova conversao
	If lAvpAtf .and. cTipo == '10'
		FNF->(DbSetOrder(4))  //FNF_FILIAL+FNF_CBASE+FNF_ITEM+FNF_TPMOV+FNF_STATUS
		If FNF->(MsSeek(xFilial("FNF")+ cBase + cItem + "1"))
			lRet := .F.
			Help( " ", 1, "AF010CANCV2",, STR0133+CRLF+STR0134, 1, 0 )//"Não é possível cancelar a conversão, pois existe movimentação de AVP para este bem"##"Para desfazer a operação para este tipo de bem, recomenda-se a realização de nova conversão"
													
		Endif
	Endif		
EndIf

RestArea(aAreaSN4)
RestArea(aArea)
Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010RATEIOºAutor  ³Jair Ribeiro		   º Data ³  04/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Prepara array para chamada da tela de rateio via getdados   	º±±
±±º          ³                                                            	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAATF                                                    	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010RATEIO(aRateio,nOpc)	
Local bFuncPanel	:= {|oWnd| FA010GetPn(oWnd)}
Local aArea			:= GetArea() 
Local aAxRat		:= {}

Local cCodRat		:= ""
Local cRev			:= ""
Local cStatus		:= ""

Local nLin	   		:= __oGet:obrowse:nAt
Local lCont			:= .F.

If FindFunction("AFXVerRat") .And. AFXVerRat() .AND. FindFunction("AF011FRAT")

	If nOpc == 3
		AF011FRAT(aRateio,nLin,nOpc,bFuncPanel)
	ElseIf (GdFieldGet("N3_RATEIO",nLin) == "1")
		cCodRat := GdFieldGet("N3_CODRAT",nLin)
		
		If AsCan(aRateio,{|aX| aX[1] == cCodRat}) == 0
			lCont:= .T.
		EndIf 				
		If lCont
			AF010LoadR(aRateio,cCodRat,nLin)
			AF011FRAT(aRateio,nLin,nOpc,bFuncPanel)
		Else
			AF011FRAT(aRateio,nLin,nOpc,bFuncPanel)	
		EndIf
	Else
		AF011FRAT(aRateio,nLin,nOpc,bFuncPanel)		
	EndIf
Endif

Return   
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010CDTERº Autor ³ Arnaldo Raymundo Jrº Data ³  05/12/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tratamento da chamada do cadastro de bens de terceiros     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AF010CDTER(nOpc)

Local aAutoCab		:= {}
Local nOpcx			:= IIF(nOpc == 2, 2, 3)
Local nOpcA			:= 0
Local aArea			:= GetArea()   
Local lContinua		:= .T.
Local lFound		:= .F.

// Valida a utilizacao do controle de terceiros para o bem
IF M->N1_TPCTRAT != "2"
	lContinua := .F.
	Help(" ",1,"AF010CDTER",,STR0093+CRLF+STR0094,1,0)	 //"Controle de terceiros nao disponivel para este bem."###"Avaliar as configuracao do campo Tipo de Controle."
ENDIF

IF Empty(M->N1_CBASE) .OR. Empty(M->N1_ITEM)
	lContinua := .F.
	Help(" ",1,"AF010CDBAS",,STR0105,1,0) //"Campo de código base ou Item não preenchido, por favor verifique."
ENDIF

IF lContinua 
	// Valida a existencia do controle de terceiros
	DbSelectArea("SNO")
	DbSetOrder(2)
	IF DbSeek(M->N1_FILIAL+M->N1_CBASE+M->N1_ITEM)
		While SNO->(!EOF()) .AND. 	SNO->NO_FILIAL 	== SN1->N1_FILIAL .AND.;
									SNO->NO_CBASE 	== SN1->N1_CBASE .AND.;
									SNO->NO_ITEM	== SN1->N1_ITEM
									
			IF SNO->NO_STATUS == "1" // Controle Ativo
				lFound := .T.
				Exit
			ENDIF	
			SNO->(DbSkip())	
		End
	ENDIF
	
	IF lFound .AND. nOpcx == 3
		
		nOpcA := Aviso(STR0095,	STR0096+CRLF+; //"Controle de bens de terceiros"###"Ja existe um controle de terceiros ativo para este bem."
												STR0097+CRLF+; //"Manutencoes devem ser realizadas pelo cadastro de controle de terceiros."
												STR0098,{STR0002,STR0099}) //"Opcoes disponiveis pelo cadastro do bem: Visualizar."###"Visualizar"###"Sair"

		IF nOpcA == 1
			nOpcx := 2 // Visualizar
		ELSE
			lContinua := .F.
		ENDIF
		
	ELSEIF !lFound .AND. nOpcx == 2
		Help(" ",1,"AF010NOTER",,STR0100+CRLF+STR0101,1,0) //"Nao existe controle de terceiros para este bem."###"Efetuar manutencao pelo cadastro de controle de terceiros."
		lContinua := .F.
	ENDIF
	
	IF lContinua
		
		IF nOpcx == 3
			AADD(aAutoCab,{"NO_CBASE"	,M->N1_CBASE	,NIL})
			AADD(aAutoCab,{"NO_ITEM"	,M->N1_ITEM		,NIL})
			AADD(aAutoCab,{"NO_FORNEC"	,M->N1_FORNEC	,NIL})
			AADD(aAutoCab,{"NO_LOJA"	,M->N1_LOJA		,NIL})
		ENDIF
	
		SaveInter()
		ATF320Cad("SNO",IIF(nOpcx==2,SNO->(RECNO()),0),nOpcx,aAutoCab,,.T.)
		RestInter()
	ENDIF
ENDIF

RestArea(aArea)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010CETERº Autor ³ Microsiga  º Data ³  05/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tratamento da chamada do cadastro de bens em terceiros     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AF010CETER(nOpc)

Local aAutoCab		:= {}
Local nOpcx			:= IIF(nOpc == 2, 2, 3)
Local nOpcA			:= 0
Local aArea			:= GetArea()   
Local lContinua		:= .T.
Local lFound		:= .F.

// Valida a utilizacao do controle de terceiros para o bem
IF M->N1_TPCTRAT != "3"
	lContinua := .F.
	Help(" ",1,"AF010CETER",,STR0114+CRLF+STR0115,1,0)	 
ENDIF

IF Empty(M->N1_CBASE) .OR. Empty(M->N1_ITEM)
	lContinua := .F.
	Help(" ",1,"AF010CEBAS",,STR0116,1,0) 
ENDIF

IF lContinua 
	// Valida a existencia do controle em terceiros
	DbSelectArea("SNP")
	DbSetOrder(2)
	IF DbSeek(xFilial("SN1")+M->N1_CBASE+M->N1_ITEM)
		While SNP->(!EOF()) .AND. 	SNP->NP_FILIAL 	== xFilial("SN1") .AND.;
									SNP->NP_CBASE 	== M->N1_CBASE .AND.;
									SNP->NP_ITEM	== M->N1_ITEM
									
			IF SNP->NP_STATUS == "1" // Controle Ativo
				lFound := .T.
				Exit
			ENDIF	
			SNP->(DbSkip())	
		End
	ENDIF
	
	IF lFound .AND. nOpcx == 3
		
		nOpcA := Aviso(STR0117,	STR0118+CRLF+; 
		               STR0119+CRLF+; 
		               STR0120,{STR0002,STR0099}) 

		IF nOpcA == 1
			nOpcx := 2 // Visualizar
		ELSE
			lContinua := .F.
		ENDIF
		
	ELSEIF !lFound .AND. nOpcx == 2
		Help(" ",1,"AF010NOTER",,STR0121+CRLF+STR0122,1,0) 
		lContinua := .F.
	ENDIF
	
	IF lContinua
		
		IF nOpcx == 3
			AADD(aAutoCab,{"NP_CBASE"	,M->N1_CBASE	,NIL})
			AADD(aAutoCab,{"NP_ITEM"	,M->N1_ITEM		,NIL})
			AADD(aAutoCab,{"NP_FORNEC"	,M->N1_FORNEC	,NIL})
			AADD(aAutoCab,{"NP_LOJA"	,M->N1_LOJA		,NIL})
		ENDIF
	
		SaveInter()
		ATF321Cad("SNP",IIF(nOpcx==2,SNP->(RECNO()),0),nOpcx,aAutoCab,,.T.)
		RestInter()
	ENDIF
ENDIF

RestArea(aArea)
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA010GetPnºAutor  ³Jair Ribeiro        º Data ³  04/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria objeto panel com say para tela de rateio              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAATF                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FA010GetPn(oWnd) 
Local oTPanel	:= Nil
Local oSay1		:= Nil
Local oSay2		:= Nil
Local oSay3		:= Nil
Local oSay4		:= Nil
Local oSay5		:= Nil
Local oSay6		:= Nil
Local oSay7		:= Nil
Local oSay8		:= Nil
Local oAriaN	:= tFont():New("Arial",,-12,,.T.)
Local oAriaI	:= tFont():New("Arial",,-12,,.F.,,,,.T.)
Local nLin		:= __oGet:obrowse:nAt
Local cTpS		:= ""


#IFDEF SPANISH
	cTpS:= GetAdvFVal("SX5","X5_DESCSPA",xFilial("SX5")+"SL"+GdFieldGet('N3_TPSALDO',nLin)) 
#ELSE
	#IFDEF ENGLISH
	   cTpS:= GetAdvFVal("SX5","X5_DESCENG",xFilial("SX5")+"SL"+GdFieldGet('N3_TPSALDO',nLin)) 
	#ELSE
		cTpS:= GetAdvFVal("SX5","X5_DESCRI",xFilial("SX5")+"SL"+GdFieldGet('N3_TPSALDO',nLin)) 
	#ENDIF
#ENDIF   

oTPanel:= TPanel():New(10,10,"",oWnd,,,,,,20,20)
oTPanel:Align := CONTROL_ALIGN_TOP	       

oSay1 := TSay():New(05,005,{|| Iif(FindFunction("ATF010X3TITULO"),Atf010x3titulo("N1_CBASE"),"") + ": "},oTPanel,,oAriaN,,,,.T.) 
oSay2 := TSay():New(05,050,{|| M->N1_CBASE}  	  		,oTPanel,,oAriaI,,,,.T.)

oSay3 := TSay():New(05,105,{|| Iif(FindFunction("ATF010X3TITULO"),Atf010x3titulo("N1_ITEM"),"") + ": "},oTPanel,,oAriaN,,,,.T.)
oSay4 := TSay():New(05,135,{|| M->N1_ITEM}	 			,oTPanel,,oAriaI,,,,.T.)

oSay5 := TSay():New(05,160,{|| Iif(FindFunction("ATF010X3TITULO"),Atf010x3titulo("N3_TIPO"),"") + ": "},oTPanel,,oAriaN,,,,.T.)
oSay6 := TSay():New(05,195,{|| GdFieldGet('N3_TIPO',nLin)}	,oTPanel,,oAriaI,,,,.T.)

oSay7 := TSay():New(05,215,{|| Iif(FindFunction("ATF010X3TITULO"),Atf010x3titulo("N3_TPSALDO"),"") + ": "},oTPanel,,oAriaN,,,,.T.) 
oSay8 := TSay():New(05,260,{|| cTpS},oTPanel,,oAriaI,,,,.T.)

Return oTPanel
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010LoadRºAutor  ³Jair Ribeiro        º Data ³  04/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carrega array de rateio						              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAATF                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010LoadR(aRateio,cCodRat,nLin)
Local aAreaSnv	:= {}//SNV->(GetArea()) 
Local cRev		:= ""
Local cStatus	:= ""
Local aAxRat	:= {}
Local aHdrSNV	:= {}
Local nJ		:= 0

Default cCodRat	:= ""
Default	nLin	:= 0 

If FindFunction("AF011HEADSNV") .AND. FindFunction("AFXVerRat") .And. AFXVerRat()

	aAreaSnv := SNV->(GetArea()) 
	
	If !Empty(cCodRat) .and. nLin != 0
		
		aHdrSNV:=AF011HeadSNV()
		
		cRev :=  AF011GETREV(cCodRat)		
		
		SNV->(DbSetOrder(1))
		
		If SNV->(DbSeek(xFilial("SNV")+PadR(cCodRat,TamSx3("NV_CODRAT")[1])+PadR(cRev,TamSx3("NV_REVISAO")[1]))) .and. AsCan(aRateio,{|aX| aX[1] == cCodRat}) == 0
			cStatus	:= SNV->NV_STATUS
			While SNV->(!EOF()) .and. PadR(SNV->NV_CODRAT,TamSx3("NV_CODRAT")[1]) == PadR(cCodRat,TamSx3("NV_CODRAT")[1])
			 	aAdd(aAxRat,Array(Len(aHdrSNV)+1))
			 	For nJ := 1 To Len(aHdrSNV)
					If SNV->(FieldPos(aHdrSNV[nJ][2]))> 0
						aAxRat[Len(aAxRat),nJ] := SNV->(FieldGet(FieldPos(aHdrSNV[nJ][2])))
					Else
						aAxRat[Len(aAxRat),nJ] := CriaVar(aHdrSNV[nJ][2])
					Endif
				Next nJ
				aAxRat[Len(aAxRat),Len(aHdrSNV)+1]:=.F.
				SNV->(DbSkip())
			EndDo	
			aAdd(aRateio,{;
							cCodRat,;
							cRev,;
							cStatus,;
					   		nLin,;
							aAxRat,;
							.F.})
		
		EndIf		
	EndIf
	SNV->(RestArea(aAreaSnv))  
Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010PerAutºAutor  ³Alvaro Camillo Neto º Data ³  07/22/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Carrega as variaveis com os parametros da execauto          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010PerAut()
Local nX 		:= 0
Local cVarParam := ""

If ValType(aParamAuto) != "U"
	For nX := 1 to Len(aParamAuto)
		cVarParam := Alltrim(Upper(aParamAuto[nX][1]))
		If "MV_PAR" $ cVarParam
			&(cVarParam) := aParamAuto[nX][2]
		EndIf
	Next nX
EndIf

Return

/*

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF10CanTerºAutor  ³Microsiga           º Data ³  07/18/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exclui o Bem de terceiro caso o usuário cancele a operação º±±
±±º          ³ ou altere o controle de terceiros antes de confirmar       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF10CanTer(nOpc,lCancela)
Local aArea := GetArea()
Local lN1TPCTRAT	:= SN1->(FieldPos("N1_TPCTRAT")) > 0

Default nOpc 		:= 3
Default lCancela 	:= .F.

If lN1TPCTRAT
	
	// Inserido por Carlos Queiroz em 04/08/11
	If M->N1_TPCTRAT $ "2"
		
		SNO->(dbSetOrder(2))//NO_FILIAL+NO_CBASE+NO_ITEM+NO_CODIGO+NO_SEQ
		If SNO->(dbSeek(xFilial("SNO") + M->(N1_CBASE + N1_ITEM ) ) )
			While SNO->(!Eof()) .And. Alltrim(SNO->(NO_FILIAL+NO_CBASE+NO_ITEM)) == Alltrim(xFilial("SNO") + M->(N1_CBASE + N1_ITEM ))
				RecLock("SNO",.F.)
				If ((nOpc == 3 .AND. lCancela) .Or. nOpc == 5) .Or. (nOpc == 4 .And. lCancela)
					SNO->(DbDelete())
				EndIf
				MsUnLock()
				SNO->(dbSkip())
			EndDo
		EndIf
		
		// Inserido por Carlos Queiroz em 04/08/11
	ElseIf M->N1_TPCTRAT $ "3"
		
		SNP->(dbSetOrder(2))//NP_FILIAL+NP_CBASE+NP_ITEM+NP_CODIGO+NP_SEQ
		If SNP->(dbSeek(xFilial("SNP") + M->(N1_CBASE + N1_ITEM ) ) )
			While SNP->(!Eof()) .And. Alltrim(SNP->(NP_FILIAL+NP_CBASE+NP_ITEM)) == Alltrim(xFilial("SNP") + M->(N1_CBASE + N1_ITEM ))
				RecLock("SNP",.F.)
				If ((nOpc == 3 .AND. lCancela) .Or. nOpc == 5) .Or. (nOpc == 4 .And. lCancela /*.And. SN1->N1_TPCTRAT != '3'*/)
					SNP->(DbDelete())
//				ElseIF SN1->N1_TPCTRAT != '3'
//					SNP->NP_STATUS := '2'
				EndIf
				MsUnLock()
				SNP->(dbSkip())
			EndDo
		EndIf
		
	EndIf
	
EndIf

RestArea(aArea)
Return .T.



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ATFA010   ºAutor  ³Microsiga           º Data ³  08/28/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ATF010WHEN()
Local lRet := .T.

If SN1->(FieldPos("N1_TPCTRAT")) > 0
	If !Inclui
		If !empty(SN1->N1_TPCTRAT) .and. SN1->N1_TPCTRAT <> "1"
			lRet := .F.
		EndIf
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³AF010CV14	 ³ Autor ³ Mauricio Pequim Jr      ³ Data ³01/12/11  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Inclui o Tipo 14 referente ao Tipo 10 para a conversao         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AF010CV14()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 - Array dos bens a sofrerem conversao                   ³±±
±±³          ³ ExpA2 - Array dos recnos bens a sofrerem conversao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAFIN                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010CV14(aCols,aHeader,aRecNo)

Local nX 		:= 0
Local nY 		:= 0
Local aCols14	:= {}		//Acols dos Tipos 14
Local aTip14	:= {}		//Auxiliar do Acols
Local aRecno14	:= {}		//ARecno dos Tipos 14
Local aArea		:= GetArea()
Local cCampos	:= "N3_TIPO/N3_HISTOR/N3_ITEM/N3_SEQ/N3_CCONTAB/N3_CUSTBEM/N3_SUBCCON/N3_CLVLCON/N3_VMXDEPR/N3_VLSALV1"
local aCampos	:= STRTOKARR(cCampos,"/")
Local aPosCpos	:= {}
Local nPosVlr01:= aScan( aHeader, { |x| AllTrim( x[2] ) == "N3_VORIG1" } )
Local nPosVMax := aScan( aHeader, { |x| AllTrim( x[2] ) == "N3_VMXDEPR" } )
Local nPosVSav := aScan( aHeader, { |x| AllTrim( x[2] ) == "N3_VLSALV1" } )
Local nPosTipo := aScan( aHeader, { |x| AllTrim( x[2] ) == "N3_TIPO" } )
Local nPosTpDp := aScan( aHeader, { |x| AllTrim( x[2] ) == "N3_TPDEPR" } )
Local nPropM 	:= 0
Local nPropS 	:= 0


// *******************************
// Controle de multiplas moedas  *
// *******************************
Local __nQuantas := If(lMultMoed,AtfMoedas(),5)
Local aPosVOrigX:= If(lMultMoed,AtfMultPos(aHeader,"N3_VORIG"),;
{ 	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG1" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG2" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG3" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG4" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG5" } ) })

//Monto array com posicao dos campos a serem atualizados no Tipo14
For nX := 1 to Len(aCampos)
	aadd(aPosCpos,Ascan(aHeader	, {|e| Alltrim(e[2]) == Alltrim(aCampos[nX]) } ))
Next

//Gero a linha de Tipo 14
For nY := 1 to Len(aCols)
	
	//Caso seja um bem do tipo 10 esteja selecionado para conversao
	If aCols[nY][nPosTipo] == '10'
		
		//Posiciono no SN3 - Tipo 10
		SN3->(dbGoto(aRecno[nY]))
		
		//Esse proporcao sera aplicada ao valor maximo de depreciacao e de salvamento
		nPropM 	:= aCols[nY][nPosVMax] / aCols[nY][nPosVlr01]
		nPropS 	:= aCols[nY][nPosVSav] / aCols[nY][nPosVlr01]
		
		SN3->(dbSetOrder(11)) //N3_FILIAL+N3_CBASE+N3_ITEM+N3_TIPO+N3_BAIXA+N3_TPSALDO+N3_SEQ+N3_SEQREAV
		//Acho o TIPO 14 referente ao tipo 10
		If SN3->(MsSeek( xFilial("SN3")+SN3->(N3_CBASE+N3_ITEM)+'14'+"0"+SN3->N3_TPSALDO))
			
			//Copio os dados do Tipo 10
			aTip14 := aClone(aCols[nY])
			
			//Atualizo os dados do tipo 14
			For nX := 1 to Len(aCampos)
				If aPosCpos[nX] > 0
					aTip14[aPosCpos[nX]] := &(allTrim(aCampos[nX]))
				Endif
			Next
			
			//Atualizo os dados de valores do tipo 14
			For nX := 1 to __nQuantas
				If aPosVOrigX[nX] > 0
					aTip14[aPosVOrigX[nX]] := &("N3_VORIG"+AllTrim(Str(nX)))
				Endif
			Next
			
			//Atualizo os valores de valor maximo de depreciacao e valor de salvamento
			//Mas apenas se os mesmos foram alterados
			If aTip14[nPosVMax] > 0
				aTip14[nPosVMax] := aTip14[nPosVlr01] * If(nPropM > 0, nPropM, 1)
			Endif
			If aTip14[nPosVSav] > 0
				aTip14[nPosVSav] := aTip14[nPosVlr01] * If(nPropS > 0, nPropS, 1)
			Endif
			
			//Guardo os dados para repassar ao array de bens
			aadd(aCols14, aTip14)
			aadd(aRecno14, SN3->(RECNO()))
			
		Endif
	Endif
	
Next

//Adiciono os Bens do tipo 14 no aCols
If Len(aCols14) > 0
	For nY := 1 to Len(aCols14)
		aadd(aCols , aCols14[nY])
		aadd(aRecno, aRecno14[nY])
	Next
Endif

RestArea(aArea)

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ AF010AVPCV³ Autor ³ Mauricio Pequim Jr	  ³ Data ³ 05.12.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera a constituicao de AVP para conversao de metodo de 	  ³±±
±±³          ³ depreciacao					                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aRec14Bxd = Array contendo recno dos bens baixados         ³±±
±±³          ³ aRec14Bxd = Array contendo recno dos bens gerados          ³±±
±±³          ³ cIdMov = Id do movimento do bem (SN4->N4_IDMOV)            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ ATFA010																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AF010AVPCV(aRec14Bxd,aRec14New,cIdMov)

Local nX			:= 0
Local nValAvp		:= 0
Local nValVp		:= 0
Local aRecFNF		:= {}
Local aRecCtb		:= {}
Local aArea			:= GetArea()
Local cIdProcAVP	:= GetSxeNum('FNF','FNF_IDPROC','FNF_IDPROC'+cEmpAnt,3)

//AVP
//Gero baixas de AVP - Conversao de metodo de depreciacao
For nX := 1 to Len(aRec14Bxd)
	
	SN3->(dbGoto(aRec14Bxd[nX]))
	
	//Posiciono no SN1
	If SN1->(MsSeek( xFilial("SN1") + SN3->( N3_CBASE + N3_ITEM ) ))
		
		//Posiciono tabela FNF no registro de constituicao ativo
		dbSelectArea("FNF")
		FNF->(dbSetOrder(4)) //FNF_FILIAL+FNF_CBASE+FNF_ITEM+FNF_TPMOV+FNF_STATUS
		If MsSeek(xFilial("FNF")+SN3->(N3_CBASE+N3_ITEM)+"1"+"1")
			
			//Obtenho os valores
			nValAvp	:= FNF->(FNF_VALOR - FNF_ACMAVP)
			nValVP	:= FNF->FNF_AVPVLP
			aadd(aRecFNF,{FNF->FNF_TPSALDO,FNF->(RECNO()),nValVP})
			
			//Gravo a realizacao por transferencia
			AfGrvAvp(cFilAnt,"9",dDataBase,FNF->FNF_CBASE,FNF->FNF_ITEM,FNF->FNF_TIPO,FNF->FNF_TPSALDO,SN3->N3_BAIXA,FNF->FNF_SEQ,,nValAvp,.F.,,,,SN3->(RECNO()),cIdProcAVP,aRecCTB,,cIdMov,nValVP)
			
		Endif
	Endif
Next


//AVP
//Gero constituicao de AVP
//Novos registros gerados pela Conversao de metodo de depreciacao
For nX := 1 to Len(aRec14New)
	
	//Posiciono no novo SN3 Tipo 14
	SN3->(dbGoto(aRec14New[nX]))
	
	//Posiciono no SN1
	If SN1->(MsSeek( xFilial("SN1") + SN3->( N3_CBASE + N3_ITEM ) ))
		
		nPos := Ascan(aRecFNF	, {|e| Alltrim(e[1]) == SN3->N3_TPSALDO } )
		
		If nPos > 0
			//Gravo o movimento de constituicao do AVP pela inclusao do bem na filial destino
			AfGrvAvp(cFilAnt,"1",dDatabase,SN3->N3_CBASE,SN3->N3_ITEM,SN3->N3_TIPO,SN3->N3_TPSALDO,;
			SN3->N3_BAIXA,SN3->N3_SEQ,SN3->N3_SEQREAV,SN3->N3_VORIG1,.F.,,,,SN3->(RECNO()),;
			cIdProcAVP,aRecCtb,/*lBxTotal*/,@cIdMov,aRecFNF[nX,3],/*cRotina*/,/*cArquivo*/,;
			aRecFNF[nX,2],.T.)
		Endif
		
	Endif
	
Next

//Confirmo o ID do processo nas tabelas de controle
ConfirmSX8()

RestArea(aArea)

Return aRecCtb


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Af010AVPMul³ Autor ³ Mauricio Pequim Jr	  ³ Data ³ 05.12.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera a constituicao de AVP para inclusão de multiplos bens ³±±
±±³          ³ (botao multiplos da inclusao)		                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ ATFA010																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function Af010AVPMul()

Local nInc		:= 0
Local aCols14	:= {}
Local nPosTipo := aScan( aHeader, { |x| AllTrim( x[2] ) == "N3_TIPO" } )

//AVP
//Gera as linhas do tipo 14 a partir do tipo 10 na Inclusao
If lAvpAtf
	
	//Verifico se o tipo 14 ja esta presente na aCols (multiplos na copia de bens)
	nPos := aScan( aCols, { |x| AllTrim( x[nPosTipo] ) == "14" } )
	
	//Caso nao exista nenhum Tipo 14 (multiplos na inclusao manual)
	//Gero o Tipo 14 de acordo com os dados da pasta AVP
	If nPos == 0
		AF010Grv14(aCols14)
		
		//Incluir os registros tipo 14 + tipo saldo no aCols (SN3)
		//APENAS NA INCLUSAO
		For nInc := 1 to Len(aCols14)
			aadd(aCols, aCols14[nInc])
		Next
	Endif
Endif

Return

// ----------
// Importação da classificação do ativo
//-----------
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010ImpClºAutor  ³Ramon Prado         º Data ³  19/10/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Importa um arquivo para classificação gerencial do ativo   º±±
±±º          ³ fixo                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAATF                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010ImpCl(cAlias,nReg,nOpc)
Local aArea		:= GetArea()
Local aRet		:= {}			//Conteudo de retorno da ParamBox
Local aPerg		:= {}			//Array de parametros a serem passados para a ParamBox
Local nX		:= 0
Local nY		:= 0
Local aLogAux	:= {}
Local lRet		:= .T.
Local cIdCV8	:= ""

If lRet
	lRet := CtbInTran( 1, .F. )
EndIf

If lRet

	__aEtapa := {}

	ProcLogIni( {},__cProcPrinc+"Imp",,@cIdCV8)
	ProcLogAtu( "INICIO", STR0125,,,.T.) //"Log de processamento de Imp. CSV"

	aCfgImp  := {	{"SN3", , {||MSExecAuto({|x| AF010IClas(x)},xAutoCab )}} }

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Array a ser passado para ParamBox³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aPerg,{6,STR0123,PadR("",150),"","","",90,.T.,STR0146,"",GETF_LOCALHARD+GETF_LOCALFLOPPY+GETF_NETWORKDRIVE}) //"Nome do arquivo para importação"###"Arquivos .CSV |*.CSV"
	aAdd(aPerg,{2,STR0135,STR0136,{STR0137, STR0136 },60,"",.T.})//"Exclui classificação anterior"##"Não"##"Sim"##"Não"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso confirme a tela de parametros processa a rotina de exportacao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ParamBox(aPerg,STR0124,@aRet) //"Importar Classificação Ativo"
		aRet := AjRetParam(aRet,aPerg)
		__lExcImp := aRet[2] == 1
		oProcess:= MsNewProcess():New( {|lEnd| CTBImpCSV( lEnd, oProcess, aRet[1], aCfgImp)} )
		oProcess:Activate()
	EndIf

	If Len(aRet) > 0
		For nX := 1 to Len(__aEtapa)
			cDetalhe := ""
			aLogAux  := __aEtapa[nX][3]
			For nY := 1 to Len(aLogAux)
				cDetalhe += aLogAux[nY]
			Next nY

			If Len(cDetalhe) > 0
				ProcLogAtu( "ERRO", STR0138+ Alltrim(__aEtapa[nX][1]) + STR0139 + Alltrim(__aEtapa[nX][2]) ,cDetalhe,,.T.)//"Classificacao do Codigo "##" Item:"
			Else
				ProcLogAtu( "MENSAGEM", STR0138 + Alltrim(__aEtapa[nX][1]) + STR0139 + Alltrim(__aEtapa[nX][2]) ,cDetalhe,,.T.)//"Classificacao do Codigo "##" Item:"
			Endif

		Next nX

		ProcLogAtu( "FIM",,,,.T. )
		ProcLogView(cFilAnt,'AF010Imp',,cIdCV8 )

	Endif
EndIf

__aEtapa := {}

RestArea(aArea)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010IClasºAutor  ³Ramon Neves         º Data ³  18/11/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz a  classificação contábil gerencial de ativos por meio º±±
±±º          ³ da MsExecAuto                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ATF010Imp                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AF010IClas(xAutoCab) //recebe o array já montado pela CTBIMPCSV
Local aArea				:= GetArea()
Local aAreaSN3	   		:= SN3->(GetArea())
Local aAreaSN1	   		:= SN1->(GetArea())
Local lRet		   		:= .T.
Local aAtfCab	   		:= {}
Local aAtfItens	   		:= {}
Local aStruSN1	   		:= CarregStru("SN1")
Local aStruSN3	   		:= CarregStru("SN3")
Local nPosBem			:= aScan(xAutoCab, {|x| AllTrim(x[1]) == "N3_CBASE"} )
Local nPosItem			:= aScan(xAutoCab, {|x| AllTrim(x[1]) == "N3_ITEM"} )
Local nPosSeq			:= aScan(xAutoCab, {|x| AllTrim(x[1]) == "N3_SEQ"} )
Local nPosTipo			:= aScan(xAutoCab, {|x| AllTrim(x[1]) == "N3_TIPO"} )
Local nPosTpSld			:= aScan(xAutoCab, {|x| AllTrim(x[1]) == "N3_TPSALDO"} )
Local nZ				:= 0
Local nX				:= 0
Local ncontItens		:= 1
Local nAchou			:= 0
Local nSeq				:= 0
Local aLog				:= {}
Local aParam			:= {}
Local lExcImp			:= __lExcImp  // Variavel static
Local cCodAtv			:= ""
Local cItemAtv			:= ""
Local cTipoAtv			:= ""
Local cTpSldAtv			:= ""

Private lMsErroAuto		:= .F.
Private lMsHelpAuto		:= .T.
Private lAutoErrNoFile	:= .T.

dbSelectArea("SN1")
dbSetOrder(1) //FILIAL+CBASE+ITEM

//--------------------------------------------------------
// Trata as informações que serão utilizadas em pesquisas
//--------------------------------------------------------
cCodAtv		:= If(nPosBem > 0 .And. ValType(xAutoCab[nPosBem][2]) <> "U",PadR(xAutoCab[nPosBem][2],TamSX3("N3_CBASE")[1]),CriaVar("N3_CBASE",.F.))
cItemAtv	:= If(nPosItem > 0 .And. ValType(xAutoCab[nPosItem][2]) <> "U",PadR(xAutoCab[nPosItem][2],TamSX3("N3_ITEM")[1]),CriaVar("N3_ITEM",.F.))
cTipoAtv	:= If(nPosTipo > 0 .And. ValType(xAutoCab[nPosTipo][2]) <> "U",PadR(xAutoCab[nPosTipo][2],TamSX3("N3_TIPO")[1]),CriaVar("N3_TIPO",.F.))
cTpSldAtv	:= If(nPosTpSld > 0 .And. ValType(xAutoCab[nPosTpSld][2]) <> "U",PadR(xAutoCab[nPosTpSld][2],TamSX3("N3_TPSALDO")[1]),CriaVar("N3_TPSALDO",.F.))

Begin Transaction

If !Empty(cCodAtv) .And. !Empty(cItemAtv) .And. !Empty(cTipoAtv) .And. !Empty(cTpSldAtv)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Preparacao do array dos itens que ja EXISTAM.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SN1->(DbSeek(XFilial("SN1")+cCodAtv+cItemAtv))   //FILIAL+CBASE+ITEM
		
		If lRet
			lRet := AF10VLClas(cCodAtv,cItemAtv,cTipoAtv,cTpSldAtv,lExcImp)
		EndIf
		
		If lRet
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Preparacao do cabecalho SN1.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nZ := 1 To Len(aStruSN1)
				AADD(aAtfCab,{aStruSN1[nZ,2],&(aStruSN1[nZ,2]),NIL})
			Next nZ
			dbSelectArea("SN3")
			dbSetOrder(1) //FILIAL+CBASE+ITEM+TIPO+BAIXA+SEQ
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Preparacao dos itens SN3.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AADD(aAtfItens,{})
	
			For nX := 1 to Len(aStruSN3)
				For nZ := 1 to Len(xAutoCab)
					If AllTrim(aStruSN3[nX,2]) == AllTrim(xAutoCab[nZ][1])
						nAchou := nZ
						Exit
					Endif
				Next nZ
				
				If nAchou != 0
					AADD(aAtfItens[ncontItens],{xAutoCab[nAchou,1],xAutoCab[nAchou,2],NIL})
					nAchou := 0
				Endif
			Next nX
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Para utilizacao da rotina automatica e necessario a inclusao do campo N3_SEQ.  ³
			//³O Campo N3_SEQ serve para enumerar o tanto de linhas da grid(aCols)            ³
			//³Grava a sequencia de aquisição do bem.Cada vez que um novo tipo é gerado no SN3³
			//³a sequencia e acresida de um. Este nro e gerado qdo um tipo e incluido no SN3. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SN3")
			dbSetOrder(1) //FILIAL+CBASE+ITEM+TIPO+BAIXA+SEQ
			
			If SN3->(DbSeek(xFilial("SN3")+cCodAtv+cItemAtv))
				While SN3->(!EOF()) .AND. SN3->N3_FILIAL+SN3->N3_CBASE+SN3->N3_ITEM == xFilial("SN3")+cCodAtv+cItemAtv
					nSeq += 1         //incrementa de acordo com o total de linhas encontradas na "SN3"
					dbSkip()
				Enddo
			Endif
			
			nPosSeq := Ascan(aAtfItens[Len(aAtfItens)],{|aItens| Alltrim(aItens[1]) == "N3_SEQ" })
			If nPosSeq > 0
				aAtfItens[Len(aAtfItens),nPosSeq,2]	:= STRZERO(nSeq+1,3)
			Else
				AADD(aAtfItens[ncontItens],{"N3_SEQ",STRZERO(nSeq+1,3),NIL})
			EndIf
			
			nPosDIn := Ascan(aAtfItens[Len(aAtfItens)],{|aItens| Alltrim(aItens[1]) == "N3_DINDEPR" })
			If nPosDIn <= 0
				AADD(aAtfItens[ncontItens],{"N3_DINDEPR",dDataBase,NIL})
			EndIf
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Este item foi adicionado para compatibilizacao da rotina automatica. MsGetDAuto.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AADD(aAtfItens,{})
			AADD(aAtfItens[Len(aAtfItens)],{"LINPOS","N3_TIPO",xAutoCab[nPosTipo][2]})
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Regras de importacao                     ³
			//³Execucao da rotina automatica 4 Alteracao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aAdd( aParam, {"MV_PAR01", 2} )
			aAdd( aParam, {"MV_PAR02", 1} )
			aAdd( aParam, {"MV_PAR03", 2} )
			MSExecAuto({|a,b,c,d| Atfa010(a,b,c,d)},aAtfCab,aAtfItens,4,aParam)
			aAtfCab 	:= 	{}
			aAtfItens	:= 	{}
		EndIf
	Else
		Help( " ", 1, "AF010NOREG",, STR0129, 1, 0 ) //'Não encontrou registros'
	Endif
Else
	Help( " ", 1, "AF010ICLAS",, STR0167, 1, 0 ) //"Há campos obrigatórios utilizados para identificação do ativo não preenchidos."
EndIf

If lMsErroAuto
	aLog := GETAUTOGRLOG()
	lMsErroAuto := .F.
	lRet := .F.
Endif

aAdd(__aEtapa, {cCodAtv,cItemAtv,aLog} )

If !lRet
	DisarmTransaction()
EndIf

End Transaction

RestArea(aAreaSN1)
RestArea(aAreaSN3)
RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CarregStruºAutor  ³Ramon Neves         º Data ³  18/11/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta o a Header especifico para a rotina automatica.      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AF010Exec                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CarregStru(cAlias,aStru)
Local aAreaAnt		:= GetArea()
Local cCampoZero	:= "Zero"

Default aStru		:= {}

dbSelectArea("SX3")
dbSetOrder(1)
SX3->(dbSeek(cAlias))

While ! SX3->(Eof()) .And. (SX3->X3_ARQUIVO == cAlias)
	If  X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .Or.;
		Rtrim(X3_CAMPO) == "N3_SEQ" .Or. Rtrim(X3_CAMPO) == "N3_CBASE" .Or. Rtrim(X3_CAMPO) == "N3_ITEM".Or. Rtrim(X3_CAMPO) == "N3_TIPREAV" .Or. Rtrim(X3_CAMPO) == "N3_SEQREAV"
		If cAlias == "SN1"
			If Alltrim(X3_CAMPO) == "N1_CBASE" .Or. Alltrim(X3_CAMPO) == "N1_ITEM"
				AADD(aStru,{TRIM(X3TITULO()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID ,SX3->X3_USADO ,SX3->X3_TIPO ,SX3->X3_ARQUIVO ,SX3->X3_CONTEXT})
			EndIF
		Else
			// Alterado para conter parte do nome do campo "N3_VORIG" ou nome do arquivo "SN3" .Procura se o nome finaliza com numeros
			If !( SX3->X3_CAMPO $ "N3_CRIDEPR/N3_CALDEPR")
				cCampoZero := SX3->X3_ARQUIVO
				if Subs(X3_CAMPO, Len(Trim(X3_CAMPO)),1) $ "0123456789"
					cCampoZero := "Zero"
				Endif
				AADD(aStru,{TRIM(X3TITULO()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID ,SX3->X3_USADO ,SX3->X3_TIPO ,cCampoZero ,SX3->X3_CONTEXT})
			EndIf
		EndIf
	EndIf
	SX3->(dbSkip())
EndDo

RestArea(aAreaAnt)

Return aStru

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjRetParamºAutor  ³Alvaro Camillo Neto º Data ³  17/12/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta as repostas do aParambox                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ 		                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjRetParam(aRet,aParamBox)
Local nX := 0

If ValType(aRet) == "A" .And. Len(aRet) == Len(aParamBox)
	For nX := 1 To Len(aParamBox)
		If aParamBox[nX][1] == 2 .AND. ValType(aRet[nX]) == "C"
			aRet[nX] := aScan(aParamBox[nX][4],{|x| Alltrim(x) == aRet[nX]})
		Endif
	Next nX
EndIf

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF10VLClas ºAutor  ³Alvaro Camillo Netoº Data ³  19/01/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Função que verifica se a classificação já existe no bem     º±±
±±º          ³Caso exista rotina irá realizar a baixa/exclusao do tipo    º±±
±±º          ³se o usuário optar por baixar classificação anterior        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AF010Imp                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AF10VLClas(cCodBase,cItem,cTipo,cTpSld,lExcImp)
Local lRet 		:= .T.
Local aArea		:= GetArea()
Local aAreaSN3  := SN3->(GetArea())

SN3->(dbSetOrder(11)) // N3_FILIAL+N3_CBASE+N3_ITEM+N3_TIPO+N3_BAIXA+N3_TPSALDO

// Busca se a classificacao a ser importada já existe na ficha do bem
If SN3->(MsSeek( xFilial("SN3") + cCodBase + cItem + cTipo + "0" + cTpSld ))
	
	If lExcImp
		If !ATFVDEPRAC(cCodBase,cItem,cTipo,cTpSld) //Se o bem já possui movimentação faz a baixa do tipo
			lRet := AF010ExClas(cCodBase,cItem,cTipo,cTpSld)
		Else
			Help(" ",1, "AF010DEL")
			lRet := .F.
		EndIf
	Else
		Help( " ", 1, "AF010CLASIMP",, STR0140, 1, 0 )//"Já existe essa classificação para o bem. Verifique o tipo do bem e o tipo de saldo"
		lRet := .F.
	EndIf
	
EndIf

RestArea(aAreaSN3)
RestArea(aArea)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010ExClas ºAutor  ³Alvaro Camillo Neto º Data ³19/01/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza a exclusao da ficha do ativo para a importacao      º±±
±±º          ³de classificacao de ativo                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AF010ExClas(cCodBase,cItem,cTipo,cTpSld)
Local aArea				:= GetArea()
Local aAreaSN3			:= SN3->(GetArea())
Local aAreaSN1			:= SN1->(GetArea())
Local lRet				:= .T.
Local aAtfCab			:= {}
Local aAtfItens			:= {}
Local aStruSN1			:= CarregStru("SN1")
Local aStruSN3			:= CarregStru("SN3")
Local nZ				:= 0
Local nA				:= 0
Local aLog				:= {}
Local aParam			:= {}

Private lMsErroAuto		:= .F.
Private lMsHelpAuto		:= .T.
Private lAutoErrNoFile	:= .T.

dbSelectArea("SN1")
dbSelectArea("SN3")

SN1->(dbSetOrder(1)) //N1_FILIAL+N1_CBASE+N1_ITEM
SN3->(dbSetOrder(11)) // N3_FILIAL+N3_CBASE+N3_ITEM+N3_TIPO+N3_BAIXA+N3_TPSALDO

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Preparacao do array dos itens que ja EXISTAM.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If SN1->(dbSeek(xFilial("SN1")+cCodBase+cItem ))   //FILIAL+CBASE+ITEM
	
	If SN3->(MsSeek(xFilial("SN3") + cCodBase + cItem + cTipo +"0"+cTpSld ))

		/*/ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³Preparacao do cabecalho SN1                            ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
		For nZ := 1 To Len(aStruSN1)
			AADD(aAtfCab,{aStruSN1[nZ,2],SN1->(&(aStruSN1[nZ,2])),NIL})
		Next nZ
		
		SN3->(dbSeek(SN1->N1_FILIAL+SN1->N1_CBASE+SN1->N1_ITEM+ "01"))
		
		Do While SN3->(!Eof()) .And. SN1->(N1_FILIAL+N1_CBASE+N1_ITEM) == SN3->(N3_FILIAL+N3_CBASE+N3_ITEM)
			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³Preparacao dos itens  SN3                                ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			AADD(aAtfItens,{})
			For nZ := 1 To Len(aStruSN3)
				AADD(aAtfItens[Len(aAtfItens)],{aStruSN3[nZ,2], SN3->(&(aStruSN3[nZ,2])) ,NIL})
			Next nZ
			SN3->(dbSkip())
		EndDo
		
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³Localizar a ultima reavalicao para exclusao.             |
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		nPosTipo := Ascan(aAtfItens[Len(aAtfItens)],{|aItens| Alltrim(aItens[1]) == "N3_TIPO" })
		nPosTpSLD:= Ascan(aAtfItens[Len(aAtfItens)],{|aItens| Alltrim(aItens[1]) == "N3_TPSALDO" })
		
		For nA := 1 To Len(aAtfItens)
			If Alltrim(aAtfItens[nA,nPosTipo,2]) == cTipo .And. Alltrim(aAtfItens[nA,nPosTpSLD,2]) ==  cTpSld
				AADD(aAtfItens[nA] ,{"AUTDELETA","S",NIL})
				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				³Este item foi adicionado para compatibilizacao da rotina automatica. MsGetDAuto.³
				ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
				nPosSeq := Ascan(aAtfItens[nA] ,{|aItens| Alltrim(aItens[1]) == "N3_SEQ" })
				cSequen := aAtfItens[nA ,nPosSeq,2]
				AADD(aAtfItens[nA] ,{"LINPOS","N3_SEQ",cSequen})
				aAtfItens	:= {aAtfItens[nA]}
				Exit
			EndIf
		Next nA
		
		aAdd( aParam, {"MV_PAR01", 2} )
		aAdd( aParam, {"MV_PAR02", 1} )
		aAdd( aParam, {"MV_PAR03", 2} )
		MSExecAuto({|a,b,c,d| Atfa010(a,b,c,d)},aAtfCab,aAtfItens,4,aParam)
		aAtfCab 	:= 	{}
		aAtfItens	:= 	{}
	EndIf
Else
	Help( " ", 1, "AF010NOREG",, STR0129, 1, 0 ) //'Não encontrou registros'
Endif

If lMsErroAuto
	aLog := GETAUTOGRLOG()
	lMsErroAuto := .F.
	lRet := .F.
	aAdd(__aEtapa, {cCodBase,cItem,aLog} )
Endif

RestArea(aAreaSN1)
RestArea(aAreaSN3)
RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AFA430LOGºAutor  ³Alvaro Camillo Neto º Data ³  10/27/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Mostra o Log de processamento da rotina                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AFA010LOG()

ProcLogView(,__cProcPrinc)

Return

//----------------------------------------------------------------
//MRG - Margem Gerencial
//----------------------------------------------------------------
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³AF010CV15	 ³ Autor ³ Mauricio Pequim Jr      ³ Data ³01/12/11  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Inclui o Tipo 15 referente ao Tipo 10 para a conversao         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AF010CV15()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 - Array dos bens a sofrerem conversao                   ³±±
±±³          ³ ExpA2 - Array dos recnos bens a sofrerem conversao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAFIN                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010CV15(aCols,aHeader,aRecNo)

Local nX 		:= 0
Local nY 		:= 0
Local aCols15	:= {}		//Acols dos Tipos 15
Local aTip15	:= {}		//Auxiliar do Acols
Local aRecno15	:= {}		//ARecno dos Tipos 15
Local aArea		:= GetArea()
Local cCampos	:= "N3_TIPO/N3_HISTOR/N3_ITEM/N3_SEQ/N3_CCONTAB/N3_CUSTBEM/N3_SUBCCON/N3_CLVLCON/N3_VMXDEPR/N3_VLSALV1"
local aCampos	:= STRTOKARR(cCampos,"/")
Local aPosCpos	:= {}
Local nPosVlr01:= aScan( aHeader, { |x| AllTrim( x[2] ) == "N3_VORIG1" } )
Local nPosVMax := aScan( aHeader, { |x| AllTrim( x[2] ) == "N3_VMXDEPR" } )
Local nPosVSav := aScan( aHeader, { |x| AllTrim( x[2] ) == "N3_VLSALV1" } )
Local nPosTipo := aScan( aHeader, { |x| AllTrim( x[2] ) == "N3_TIPO" } )
Local nPosTpDp := aScan( aHeader, { |x| AllTrim( x[2] ) == "N3_TPDEPR" } )
Local nPropM 	:= 0
Local nPropS 	:= 0


// *******************************
// Controle de multiplas moedas  *
// *******************************
Local __nQuantas := If(lMultMoed,AtfMoedas(),5)
Local aPosVOrigX:= If(lMultMoed,AtfMultPos(aHeader,"N3_VORIG"),;
{ 	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG1" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG2" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG3" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG4" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG5" } ) })

//Monto array com posicao dos campos a serem atualizados no Tipo14
For nX := 1 to Len(aCampos)
	aadd(aPosCpos,Ascan(aHeader	, {|e| Alltrim(e[2]) == Alltrim(aCampos[nX]) } ))
Next

//Gero a linha de Tipo 15
For nY := 1 to Len(aCols)
	
	//Caso seja um bem do tipo 10 esteja selecionado para conversao
	If aCols[nY][nPosTipo] == '10'
		
		//Posiciono no SN3 - Tipo 10
		SN3->(dbGoto(aRecno[nY]))
		
		//Esse proporcao sera aplicada ao valor maximo de depreciacao e de salvamento
		nPropM 	:= aCols[nY][nPosVMax] / aCols[nY][nPosVlr01]
		nPropS 	:= aCols[nY][nPosVSav] / aCols[nY][nPosVlr01]
		
		SN3->(dbSetOrder(11)) //N3_FILIAL+N3_CBASE+N3_ITEM+N3_TIPO+N3_BAIXA+N3_TPSALDO+N3_SEQ+N3_SEQREAV
		//Acho o TIPO 14 referente ao tipo 10
		If SN3->(MsSeek( xFilial("SN3")+SN3->(N3_CBASE+N3_ITEM)+'15'+"0"+SN3->N3_TPSALDO))
			
			//Copio os dados do Tipo 10
			aTip15 := aClone(aCols[nY])
			
			//Atualizo os dados do tipo 15
			For nX := 1 to Len(aCampos)
				If aPosCpos[nX] > 0
					aTip15[aPosCpos[nX]] := &(allTrim(aCampos[nX]))
				Endif
			Next
			
			//Atualizo os dados de valores do tipo 15
			For nX := 1 to __nQuantas
				If aPosVOrigX[nX] > 0
					aTip15[aPosVOrigX[nX]] := &("N3_VORIG"+AllTrim(Str(nX)))
				Endif
			Next
			
			//Atualizo os valores de valor maximo de depreciacao e valor de salvamento
			//Mas apenas se os mesmos foram alterados
			If aTip15[nPosVMax] > 0
				aTip15[nPosVMax] := aTip15[nPosVlr01] * If(nPropM > 0, nPropM, 1)
			Endif
			If aTip15[nPosVSav] > 0
				aTip15[nPosVSav] := aTip15[nPosVlr01] * If(nPropS > 0, nPropS, 1)
			Endif
			
			//Guardo os dados para repassar ao array de bens
			aadd(aCols15, aTip15)
			aadd(aRecno15, SN3->(RECNO()))
			
		Endif
	Endif
	
Next

//Adiciono os Bens do tipo 15 no aCols
If Len(aCols15) > 0
	For nY := 1 to Len(aCols15)
		aadd(aCols , aCols15[nY])
		aadd(aRecno, aRecno15[nY])
	Next
Endif

RestArea(aArea)

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Af010MRGMul³ Autor ³ Mauricio Pequim Jr	³ Data ³ 10.09.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera as informacoes de margem gerencial na inclusao  de    ³±±
±±³          ³ multiplos bens (botao multiplos da inclusao)	              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ ATFA010													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function Af010MRGMul()

Local nInc		:= 0
Local aCols15	:= {}
Local nPosTipo := aScan( aHeader, { |x| AllTrim( x[2] ) == "N3_TIPO" } )
//MRG
//Verifica implementacao da Margem Gerencial
Local lMargem := If(FindFunction("AFMrgAtf"),AFMrgAtf(),.F.)

//MRG
//Gera as linhas do tipo 15 a partir do tipo 10 na Inclusao
If lMargem
	
	//Verifico se o tipo 15 ja esta presente na aCols (multiplos na copia de bens)
	nPos := aScan( aCols, { |x| AllTrim( x[nPosTipo] ) == "15" } )
	
	//Caso nao exista nenhum Tipo 15 (multiplos na inclusao manual)
	//Gero o Tipo 15 de acordo com as informacoes de margem
	If nPos == 0
		AF010Grv15(aCols15)
		
		//Incluir os registros tipo 14 + tipo saldo no aCols (SN3)
		//APENAS NA INCLUSAO
		For nInc := 1 to Len(aCols15)
			aadd(aCols, aCols15[nInc])
		Next
	Endif
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³AF010CV11  ³ Autor ³                         ³ Data ³28/06/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Inclui o Tipo 11 para conversao                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AF010CV11()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 - Array dos bens a sofrerem conversao                   ³±±
±±³          ³ ExpA2 - Array dos recnos bens a sofrerem conversao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAFIN                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010CV11(aCols,aHeader,aRecNo)

Local nX		:= 0
Local nY		:= 0
Local aCols11	:= {}		//Acols dos Tipos 11
Local aTip11	:= {}		//Auxiliar do Acols
Local aRecno11	:= {}		//ARecno dos Tipos 11
Local aArea		:= GetArea()
Local cCampos	:= "N3_TIPO/N3_HISTOR/N3_ITEM/N3_SEQ/N3_CCONTAB/N3_CUSTBEM/N3_SUBCCON/N3_CLVLCON/N3_VMXDEPR/N3_VLSALV1"
local aCampos	:= STRTOKARR(cCampos,"/")
Local aPosCpos	:= {}
Local nPosVlr01	:= aScan( aHeader, { |x| AllTrim( x[2] ) == "N3_VORIG1" } ) 
Local nPosVMax	:= aScan( aHeader, { |x| AllTrim( x[2] ) == "N3_VMXDEPR" } )
Local nPosVSav	:= aScan( aHeader, { |x| AllTrim( x[2] ) == "N3_VLSALV1" } )
Local nPosTipo	:= aScan( aHeader, { |x| AllTrim( x[2] ) == "N3_TIPO" } )
Local nPosTpDp	:= aScan( aHeader, { |x| AllTrim( x[2] ) == "N3_TPDEPR" } )
Local nPropM	:= 0
Local nPropS	:= 0
Local cFilSN3	:= ""
Local cBase		:= ""
Local cItem		:= ""
Local cTpSaldo	:= ""


// *******************************
// Controle de multiplas moedas  *
// *******************************
Local __nQuantas	:= If(lMultMoed,AtfMoedas(),5)
Local aPosVOrigX	:= If(lMultMoed,AtfMultPos(aHeader,"N3_VORIG"),;
{ 	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG1" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG2" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG3" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG4" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG5" } ) })

//Monto array com posicao dos campos a serem atualizados no Tipo11
For nX := 1 to Len(aCampos)
	aadd(aPosCpos,Ascan(aHeader	, {|e| Alltrim(e[2]) == Alltrim(aCampos[nX]) } ))
Next

//Gero a linha de Tipo 11
cFilSN3 := xFilial("SN3")
For nY := 1 to Len(aCols)
	
	//Caso seja um bem do tipo 01 esteja selecionado para conversao
	If aCols[nY][nPosTipo] == '01'
		
		//Posiciono no SN3 - Tipo 11
		SN3->(dbGoto(aRecno[nY]))
		
		//Esse proporcao sera aplicada ao valor maximo de depreciacao e de salvamento
		nPropM 	:= aCols[nY][nPosVMax] / aCols[nY][nPosVlr01]
		nPropS 	:= aCols[nY][nPosVSav] / aCols[nY][nPosVlr01]
		
		SN3->(dbSetOrder(11)) //N3_FILIAL+N3_CBASE+N3_ITEM+N3_TIPO+N3_BAIXA+N3_TPSALDO+N3_SEQ+N3_SEQREAV
		//Acho o TIPO 11 referente ao tipo 01
		cBase := SN3->N3_CBASE
		cItem := SN3->N3_ITEM
		cTpSaldo := SN3->N3_TPSALDO
		If SN3->(DbSeek( cFilSN3 + cBase + cItem + '11' + "0" + cTpSaldo))
			While SN3->N3_FILIAL == cFilSN3 .And. SN3->N3_CBASE == cBase .And. SN3->N3_ITEM == cItem .And. SN3->N3_TIPO == "11" .And. SN3->N3_BAIXA == "0"
				//Copio os dados do Tipo 01
				aTip11 := aClone(aCols[nY])
			
				//Atualizo os dados do tipo 11
				For nX := 1 to Len(aCampos)
					If aPosCpos[nX] > 0
						aTip11[aPosCpos[nX]] := &(allTrim(aCampos[nX]))
					Endif
				Next
			
				//Atualizo os dados de valores do tipo 11
				For nX := 1 to __nQuantas
					If aPosVOrigX[nX] > 0
						aTip11[aPosVOrigX[nX]] := &("N3_VORIG"+AllTrim(Str(nX)))
					Endif
				Next
			
				//Atualizo os valores de valor maximo de depreciacao e valor de salvamento
				aTip11[nPosVMax] := aTip11[nPosVlr01] * nPropM
				aTip11[nPosVSav] := aTip11[nPosVlr01] * nPropS
			
				//Guardo os dados para repassar ao array de bens
				aadd(aCols11, aTip11)
				aadd(aRecno11, SN3->(RECNO()))
				SN3->(DbSkip())
			Enddo
		Endif
	Endif
	
Next

//Adiciono os Bens do tipo 11 no aCols
If Len(aCols11) > 0
	For nY := 1 to Len(aCols11)
		aadd(aCols , aCols11[nY])
		aadd(aRecno, aRecno11[nY])
	Next
Endif

RestArea(aArea)

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Function  ³ IntegDef º Autor ³ Rodrigo M. Pontes    º Data ³  20/02/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao ³ Funcao de tratamento para o recebimento/envio de mensagem    º±±
±±º           ³ unica de Ativos                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       ³ ATFA010                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function IntegDef( cXML, nTypeTrans, cTypeMessage, cVersion)

Local aRet := {}

	aRet := ATFI010(cXml, nTypeTrans, cTypeMessage, cVersion)

Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Function  ³ RotAut      º Autor ³ Andre.Luiz   º Data ³  18/10/2016      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao ³ Preenche array para execução de Casos de Testes              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       ³ ATFA010                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RotAut()

Local lAtf240Cl := IsIncallStack("AF240Class")
Local lAtfBx040 := IsIncallStack("AF040Baix")

If lAtf240Cl
	aCabecAut := { {'N1_FILIAL'			, aRetAuto[1][1][2]   	, NIL},;
							{'N1_CBASE'  	, aRetAuto[1][2][2]   	, NIL},;
							{'N1_ITEM'   	, aRetAuto[1][3][2]   	, NIL},;
							{'N1_AQUISIC'	, aRetAuto[1][4][2]   	, NIL},;
							{'N1_DESCRIC'	, aRetAuto[1][5][2]   	, NIL},;
							{'N1_QUANTD' 	, aRetAuto[1][6][2]   	, NIL},;
							{'N1_GRUPO'  	, aRetAuto[1][7][2]   	, NIL},;
							{'N1_DTVENC' 	, aRetAuto[1][8][2]		, NIL},; 
							{'N1_CHAPA'  	, aRetAuto[1][9][2]		, NIL}}
							
							
	aItensAut := { {{'N3_TIPO' 				, aRetAuto[2][1][1][2]	, NIL},;
							  {'N3_HISTOR' 	, aRetAuto[2][1][2][2] 	, NIL},;						
							  {'N3_TPSALDO'  	, aRetAuto[2][1][3][2]	, NIL},;
							  {'N3_TPDEPR'	, aRetAuto[2][1][4][2]	, NIL},;
							  {'N3_CCONTAB' 	, aRetAuto[2][1][5][2]	, NIL},;
							  {'N3_CDEPREC' 	, aRetAuto[2][1][6][2]	, NIL},;
							  {'N3_CCDEPR'  	, aRetAuto[2][1][7][2]	, NIL},;
							  {'N3_BAIXA'   	, aRetAuto[2][1][8][2]	, NIL},;
							  {'N3_VORIG1'  	, aRetAuto[2][1][9][2]	, NIL},;
							  {'N3_VMXDEPR' 	, aRetAuto[2][1][10][2]	, NIL},;
							  {'N3_VLSALV1' 	, aRetAuto[2][1][11][2]	, NIL},;
							  {'N3_PERDEPR' 	, aRetAuto[2][1][12][2]	, NIL},;
							  {'N3_PRODMES' 	, aRetAuto[2][1][13][2]	, NIL},;
							  {'N3_PRODANO' 	, aRetAuto[2][1][14][2]	, NIL},;
							  {'N3_TXDEPR1' 	, aRetAuto[2][1][15][2]	, NIL},;
							  {'N3_DINDEPR' 	, aRetAuto[2][1][16][2]	, NIL}}}
							  
	aAdd (aItensAut,{{'N3_TIPO' 			, aRetAuto[2][2][1][2]	, NIL},;
							  {'N3_HISTOR' 	, aRetAuto[2][2][2][2] 	, NIL},;						
							  {'N3_TPSALDO'  	, aRetAuto[2][2][3][2]	, NIL},;
							  {'N3_TPDEPR'	, aRetAuto[2][2][4][2]	, NIL},;
							  {'N3_CCONTAB' 	, aRetAuto[2][2][5][2]	, NIL},;
							  {'N3_CDEPREC' 	, aRetAuto[2][2][6][2]	, NIL},;
							  {'N3_CCDEPR'  	, aRetAuto[2][2][7][2]	, NIL},;
							  {'N3_BAIXA'   	, aRetAuto[2][2][8][2]	, NIL},;
							  {'N3_VORIG1'  	, aRetAuto[2][2][9][2]	, NIL},;
							  {'N3_VMXDEPR' 	, aRetAuto[2][2][10][2]	, NIL},;
							  {'N3_VLSALV1' 	, aRetAuto[2][2][11][2]	, NIL},;
							  {'N3_PERDEPR' 	, aRetAuto[2][2][12][2]	, NIL},;
							  {'N3_PRODMES' 	, aRetAuto[2][2][13][2]	, NIL},;
							  {'N3_PRODANO' 	, aRetAuto[2][2][14][2]	, NIL},;
							  {'N3_TXDEPR1' 	, aRetAuto[2][2][15][2]	, NIL},;
							  {'N3_DINDEPR' 	, aRetAuto[2][2][16][2]	, NIL}})

ElseIf lAtfBx040
	aCabecAut := { 	{'N1_FILIAL' , aRetAuto[1]   , NIL},;
						{'N1_CBASE'  , '22331110  '  , NIL},;
						{'N1_ITEM'   , '01  '        , NIL},;
						{'N1_AQUISIC', aRetAuto[4]   , NIL},;
						{'N1_DESCRIC', 'Novo Item'   , NIL},;
						{'N1_QUANTD' , 1             , NIL},;
						{'N1_CHAPA'  , '0001'        , NIL}}
						
						
	aItensAut := {{	{'N3_HISTOR'	  , 'Novo Ativo', NIL},;
						  {'N3_TPSALDO' , aRetAuto[8] , NIL},;						
						  {'N3_TPDEPR'  , aRetAuto[9] , NIL},;
						  {'N3_CCONTAB' , aRetAuto[10], NIL},;
						  {'N3_VORIG1'  , aRetAuto[11], NIL},;
						  {'N3_TIPO'    , '01'		  , NIL},;
						  {'N3_DINDEPR' , dDataBase   , NIL}}}
EndIf

Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AF010CMPE ³ Autor ³ Daniel Fonseca Lira  ³ Data ³ 22/12/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao que edita a descricao extendida de um determinado   ³±±
±±³          ³ ativo / item / tiposaldo granvando imediatamente na altera ³±±
±±³          ³ cao e apenas registrando para inclusao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cChave - chave do SN3 e SN2 que deve ser utilizada         ³±±
±±³          ³ cTexto - texto que sera exibido / gravado                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AF010CMPE(cChave, cTexto)
	Local nN3_TIPO   := 0
	Local cN3_FILIAL := ""
	Local cN3_CBASE  := ""
	Local cN3_ITEM   := ""
	Local cN3_TIPO   := ""
	Local cN3_SEQ    := ""
	Local aArea      := GetArea()
	Local aSN3       := SN3->(GetArea())
		
	// texto em branco
	Default cTexto := ""
	
	// pega a posicao do campo no grid
	nN3_TIPO    := AScan(aHeader, {|X| X[2] == "N3_TIPO"   })
	
	// pega as informacoes para a construcao da chave
	cN3_FILIAL  := xFilial("SN2", cFilAnt)
	cN3_CBASE   := M->N1_CBASE
	cN3_ITEM    := M->N1_ITEM
	cN3_TIPO    := aCols[N][nN3_TIPO]
	cN3_SEQ     := PadL(N, TamSX3("N3_SEQ")[1], "0")
	
	// monta a chave
	If Empty(cChave)
		cChave := cN3_FILIAL + cN3_CBASE + cN3_ITEM + cN3_TIPO + cN3_SEQ
	EndIf
	
	// aloca um array com o tamanho correto
	If Len(aDescExt) < N
		ASize(aDescExt, N)
	EndIf
	
	// recupera a descricao atual
	If Empty(cTexto) .And. !Empty(aDescExt[N])
		cTexto := aDescExt[N]
	EndIf
	
	// caso nao tenha nem descricao atual pega do banco
	// isso apenas ocorre na primeira vez 
	If Empty(cTexto)
		cTexto := AFA160TXT(cChave)
	EndIf
	
	// caso alterar o texto atualiza a variavel
	If AF10ESTENDIDA(@cTexto) == 1
		aDescExt[N] := cTexto
	EndIf
	
		
Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AF010CMPG ³ Autor ³ Daniel Fonseca Lira  ³ Data ³ 22/12/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava todas as descricoes que estao carregadas na memoria  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lCompleta - caso seja true pergunta a descricao que        ³±±
±±³          ³             sera utilizada nos itens que nao foram infor_  ³±±
±±³          ³             mados manualmente                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AF010CMPG(lCompleta)
	Local nN3_TIPO   := 0
	Local cN3_FILIAL := ""
	Local cN3_CBASE  := ""
	Local cN3_ITEM   := ""
	Local cN3_TIPO   := ""
	Local cN3_SEQ    := ""
	Local cTexto     := ""
	Local cChave     := ""
	Local nI         := 0
	
	Default lCompleta := .F.
	
	// pega a posicao do campo no grid
	nN3_TIPO    := AScan(aHeader, {|X| X[2] == "N3_TIPO"   })
	
	// pegando o texto padrao para os itens
	If lCompleta
		AF10ESTENDIDA(@cTexto)
	EndIf

	// ajusta o tamanho das descricoes com a
	// quantidade de tipos de ativos
	ASize(aDescExt, Len(aCols))
	
	// percorre todas as descricoes
	// construindo as chaves
	For nI := 1 To Len(aDescExt)
	
		// pega as informacoes para a construcao da chave
		cN3_FILIAL  := xFilial("SN2", cFilAnt)
		cN3_CBASE   := M->N1_CBASE
		cN3_ITEM    := M->N1_ITEM
		cN3_TIPO    := aCols[nI][nN3_TIPO]
		cN3_SEQ     := PadL(nI, TamSX3("N3_SEQ")[1], "0")
		
		// monta a chave
		cChave := cN3_FILIAL + cN3_CBASE + cN3_ITEM + cN3_TIPO + cN3_SEQ
		
		// nao tem descricao propria
		If Empty(aDescExt[nI])
			aDescExt[nI] := cTexto
		EndIf
		
		// grava apenas se tiver alguma descricao para gravar
		If ! Empty(aDescExt[nI])
			AF160GRAV(/*cAlias*/, aDescExt[nI], /*lAltera*/, cChave)
		EndIf
	Next nI

Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AF10ESTENDIDA ³ Autor ³ Daniel F. Lira   ³ Data ³ 20/01/17 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se tem um ponto de entrada com a descrição padrao ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cTexto - texto que sera apresentado apresentado, caso      ³±±
±±³          ³          caso exista o ponto de entrada e nao tiver texto  ³±±
±±³          ³          ja cadastrado, chama o ponto para gerar a         ³±±
±±³          ³          descriação inicial do campo                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AF10ESTENDIDA(cTexto)

	If Empty(cTexto) .And. Len(aDescExt) == N .And. !Empty(aDescExt[N])
		cTexto := aDescExt[N]
	EndIf

	If Inclui .And. ExistBlock("AF10DESC")
		cTexto := ExecBlock("AF10DESC",.F.,.F., {cTexto})
	EndIf

Return AF160ESTENDIDA(@cTexto)
