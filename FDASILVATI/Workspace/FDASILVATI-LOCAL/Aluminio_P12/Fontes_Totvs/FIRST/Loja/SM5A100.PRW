
#INCLUDE "SM5A100.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM5A100  ³ Autor ³ Daniel / Sergio       ³ Data ³22/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao do cadastro de Estacoes                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³	MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³	                                      ³±±
±±³              ³        ³      ³	                                      ³±±
±±³              ³        ³      ³	                                      ³±±
±±³              ³        ³      ³	                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function SM5A100()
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
Local aRotina := {{STR0001, "AxPesqui", 1},;    // Pesquisar
	{STR0002, "M5A100Vis", 2},;    // Visualizar
	{STR0003, "M5A100Inc", 3},;    // Inclui
	{STR0004, "M5A100Alt", 4},;    // Alterar
	{STR0005, "M5A100Exc", 5},;    // 'Excluir'
	{STR0112, "M5A100Pos", 5},;    // 'Esta estacao' 
	{STR0048, "LJXRPL",   6} }    // Replicar ->Funcao Generica no LOJXFUNA.PRX
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCadastro := OemtoAnsi(STR0006)                // Cadastramanto de Estacao
PRIVATE cFoldEst:= "123"

Mbrowse("SLG","Estacao",aRotina,,,,,) //"Estacao

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M5A100Alt ³ Autor ³ Daniel / Sergio       ³ Data ³22/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inclusao de Estacoes                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M5A100Inc()
ManutEst("I")

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M5A100   ³ Autor ³ Daniel / Sergio       ³ Data ³22/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Visualizacao de Estacoes                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M5A100Vis()
ManutEst("V")
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M5A100Alt ³ Autor ³ Daniel / Sergio       ³ Data ³22/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Alteracao de Estacoes                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M5A100Alt()

if eof()
	return NIL
endif
ManutEst("A")
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M5A100Exc³ Autor ³ Daniel / Sergio       ³ Data ³22/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exclusao de Estacoes                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M5A100Exc() 

If Eof()
	Return NIL
endif
ManutEst("E")
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M5A100Alt ³ Autor ³ Sergio Silveira       ³ Data ³22/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao generica para manutencao nos registros do arquivos  ³±±
±±³          ³ de estacoes                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ManutEst(cTipo)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cTipo - tipo de operacao a ser efetuado, sendo :           ³±±
±±³          ³ I - Inclusao                                               ³±±
±±³          ³ A - Alteracao                                              ³±±
±±³          ³ E - Exclusao                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ManutEst(cTipo)

Local oDlgEst
Local oFolder
Local cRot     := OemToAnsi(STR0003)  // Incluir
Local lFlagCod := .T.
Local oCodEst
Local cCodigo  := Space(FieldDic("LG_CODEST" ,SD_FSIZE,"SLG"))
Local cEstacao := Space(FieldDic("LG_ESTACAO",SD_FSIZE,"SLG"))
Local oEstacao 
Local oNomeEst 
Local cNome    := Space(FieldDic("LG_NOME",SD_FSIZE,"SLG"))
Local oSerie
Local cSerie   := Space(FieldDic("LG_SERIE",SD_FSIZE,"SLG"))
Local oPdv
Local cPdv     := Space(FieldDic("LG_PDV",SD_FSIZE,"SLG"))
Local oTermTEF
Local nTermTEF := 0
Local cTEFCons := Replicate("S",FieldDic("LG_TEFCONS",SD_FSIZE,"SLG"))
Local cLista   := Space(2000)
Local cImpFisc := Space(FieldDic("LG_IMPFISC",SD_FSIZE,"SLG"))
Local aImpFisc := {cImpFisc}
Local aImpFiscAux := {}
Local oImpFisc
Local oBmp1    

Local cPortIF  := Space(FieldDic("LG_PORTIF",SD_FSIZE,"SLG"))
Local aPortIF  := {cPortIF, "COM1", "COM2", "COM3", "COM4", "COM5", "COM6"}
Local oPortIF

Local cJournal := Space(FieldDic("LG_JOURNAL",SD_FSIZE,"SLG"))
Local oJournal

Local cImpChq  := Space(FieldDic("LG_IMPCHQ",SD_FSIZE,"SLG"))
Local aImpChq  := {cImpChq}
Local aImpChqAux := {}

Local oImpChq

Local aPortChq := {cPortIF, "LPT1", "LPT2", "COM1", "COM2", "COM3", "COM4", "COM5", "COM6"}
Local cPortChq := cPortIF
Local oPortchq

Local cImpCup  := Space(FieldDic("LG_IMPCUP",SD_FSIZE,"SLG"))
Local aImpCup  := {cImpCup, "EPSON"}
Local aImpCupAux := {}
Local oImpCup

Local aPortICP := {cPortIF, "LPT1", "LPT2", "COM1", "COM2", "COM3", "COM4", "COM5", "COM6"}
Local cPortICP := cPortIF
Local oPortICP

Local cOptico := Space(FieldDic("LG_OPTICO",SD_FSIZE,"SLG"))
Local aLeitOpt := {cOptico}
Local oLeitOpt

Local aPortOpt := aClone(aPortIF)
Local cPortOpt := cPortIF
Local oPortOpt

Local cPinPad  := Space(FieldDic("LG_PINPAD",SD_FSIZE,"SLG"))
Local aPinPad  := {cPinPad}
Local oPinPad

Local aPortPad := aClone(aPortIF)
Local cPortPad := cPortIF
Local oPortPad

Local aCMC7Aux := {}
Local cCMC7    := Space(FieldDic("LG_CMC7",SD_FSIZE,"SLG"))
Local aCMC7    := {cCMC7}
Local oCMC7

Local aPortCMC7:= aClone(aPortIF)
Local cPortCMC7:= cPortIF
Local oPortMC7

Local cCartMag := Space(FieldDic("LG_CARTMAG",SD_FSIZE,"SLG"))
Local aCartMag := {cCartMag}
Local oCartMag

Local aPortMag := aClone(aPortIF)
Local cPortMag := cPortIF
Local oPortMag

Local aPortBal := aClone(aPortIF)
Local cBalanca := Space(FieldDic("LG_BALANCA",SD_FSIZE,"SLG"))
Local aBalanca := {cBalanca, "FILIZOLA BCSA R 15","FILIZOLA CS - R","FILIZOLA PLATINA"}
Local oBalanca                   
Local oPortBal 
Local cPortBal := Space(5)
Local nTimeOut := 0
Local oTimeOut 
Local cDirBal  := Space(FieldDic("LG_DIRBAL",SD_FSIZE,"SLG") )
Local oDirBal

Local cGaveta  := Space(FieldDic("LG_GAVETA",SD_FSIZE,"SLG"))
Local aGaveta  := {cGaveta}
Local oGaveta

Local oGavStat 
Local lGavStat := .F. 		

Local aPortGav := aClone(aPortICP)
Local cPortGav := cPortICP
Local oPortGav

Local cPortDis := cPortICP
Local oPortDis

// TEF
Local cImpTEF := OemToAnsi(STR0008)
Local aImpComp := {OemToAnsi(STR0008),OemToAnsi(STR0059),OemToAnsi(STR0060)} //  Nao Imprime/"Fiscal "/ "Cupom"
Local nImpTEFC := 2
Local cTEFVias    := "0"

Local aVias    := {'0','1','2'}
Local nTipTef  := 1
Local oDirTrans
Local cDirTTX  := Space(FieldDic("LG_DIRTTX",SD_FSIZE,"SLG"))
Local oDirRec
Local cDirTRX  := Space(FieldDic("LG_DIRTTX",SD_FSIZE,"SLG"))
Local oPadMsg
Local cPadMsg  := Space(FieldDic("LG_PADMSG",SD_FSIZE,"SLG"))
Local oChk1, oChk2, oChk3, oChk4, oChk5,oChk6
Local lVar1, lVar2, lVar3, lVar4, lVar5,lVar6
Local oImpTEFC
Local nPos               
Local nCorBox := RGB( 17, 31, 206 ) 

Local oTipoEmp  := Nil							 //Objeto do combobox da empresa que vai operar as transacoes TEF
Local cTipoEmp	:= Space(FieldDic("LG_TIPOATE",SD_FSIZE,"SLG"))//Empresa que vai operar as transacoes TEF 1-Sitef , 2-E-Financial
Local aTipoEmp  := {" ",STR0107,STR0108}   //"Sitef" / "E-Financial"

Local lUsaTef  := .F. // Padrao. O TEF esta desabilitado no loja

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Habilita os obejetos do folder TEF, quando selecionado opcao ³
//³ diferente de "Nao Utiliza" TEF                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local bTefEnab:={|| cImpTEF := ;
					IIF(!lCall,(if(!Empty(cImpFisc),aImpComp[2],IIf(Empty(cImpTEF),aImpComp[1],cImpTef))),""),;
					Iif(!lCall,oImpComp :Refresh(),""),;
					Iif(!lCall,oImpComp :Enable() ,""),;
					Iif(!lCall,oVias    :Enable() ,""),;
					Iif(!lCall,oImpTEFC :Enable() ,""),;
					Iif(lCall,oTipoEmp  :Enable() ,""),;
					oChk1    :Enable(),;
					oChk2    :Enable(),;
					oChk3    :Enable(),;
					oChk4    :Enable(),;
					oChk5    :Enable(),;
					oChk6    :Enable(),;
					oDirTrans:Enable(),;
					oDirRec  :Enable()}
					
// Servidor RPC
Local cRPCSrv  := Space(FieldDic("LG_RPCSRV",SD_FSIZE,"SLG"))
Local cRPCPort := Space(FieldDic("LG_RPCPORT",SD_FSIZE,"SLG"))
Local cRPCEnv  := Space(FieldDic("LG_RPCENV",SD_FSIZE,"SLG"))
Local cRPCEmp  := Space(FieldDic("LG_RPCEMP",SD_FSIZE,"SLG"))
Local cRPCFil  := Space(FieldDic("LG_RPCFIL",SD_FSIZE,"SLG"))
Local nRPCInt  := 5
Local cRMTEnv  := PadR(GetPvProfString("APFrontLoja", "Environment", "", GetAdv97()),20)
Local cRMTEmp  := PadR(GetPvProfString("APFrontLoja", "Parm1", "", GetAdv97()),2)
Local cRMTFil  := PadR(GetPvProfString("APFrontLoja", "Parm2", "", GetAdv97()),2)

Local oRPCSrv
Local oRPCPort
Local oRPCEnv
Local oRPCEmp
Local oRPCFil
Local oRPCInt
Local oRMTEnv
Local oRMTEmp
Local oRMTFil

// AP Terminal Services Client
Local cTSCSrv  := Space(FieldDic("LG_TSCSRV",SD_FSIZE,"SLG"))
Local cTSCPort := Space(FieldDic("LG_TSCPORT",SD_FSIZE,"SLG"))

Local oTSCSrv
Local oTSCPort

// Servidor de Consultas cheque-pre.com
Local lIntCns
Local oIntCns
Local cDirOri  := Space(FieldDic("LG_DIRORI",SD_FSIZE,"SLG"))
Local oDirOri
Local cDirDes  := Space(FieldDic("LG_DIRDES",SD_FSIZE,"SLG"))
Local oDirDes
Local cDirExec := Space(FieldDic("LG_DIREXEC",SD_FSIZE,"SLG"))
Local oDirExec
Local cRedeCns := Space(FieldDic("LG_REDECNS",SD_FSIZE,"SLG"))
Local oRedeCns
Local cLojaCns := Space(FieldDic("LG_LOJACNS",SD_FSIZE,"SLG"))
Local oLojaCns
Local cCtrCns  := Space(FieldDic("LG_CTRCNS",SD_FSIZE,"SLG"))
Local oCtrCns

// Servidor WebService de Recebimento e Fidelizacao
Local oWebSvc
Local cWebSvc := Space(FieldDic("LG_WSSRV",SD_FSIZE,"SLG"))

// Integração com o SIGACRD
Local oCrdImp
Local cCrdImp	:= Space(FieldDic("LG_CRDIMP",SD_FSIZE,"SLG"))
Local aCrdImp  	:= {} 
Local oCrdXInt
Local cCrdXInt	:= Space(FieldDic("LG_CRDXINT",SD_FSIZE,"SLG"))
Local aCrdXInt 	:= {} 

Local oCrdVias
Local nCrdVias	:= 0
Local nLoop		:= 0

//Variaveis para a criacao automatica dos folders.
Local aFolder := {}
Local aPrompts:= {}
Local nFolder := 0

//Variaveis para tela de cadastramento de mensagem do cupom fiscal.
Local oMsgCup 
Local cMsgCup := ''
Local oFnt0
                      
// Alimenta o array aCrdImp  // TROCADO DE RETSX3BOX p/ RETCBOX (exemplo abaixo)
//aEval( RetSx3Box( Posicione("SX3", 2, PadR("LG_CRDIMP",10), "X3CBox()" ),,, 1 ), {|x| aAdd(aCrdImp,x[3]) } )
  aEval( RetCBox( FieldDic("LG_CRDIMP",SD_FCOMBOBOX,"SLG"),,,.T. ), {|x| aAdd(aCrdImp,x[2]) } )
// Alimenta o array aCrdXInt
  aEval( RetCBox( FieldDic("LG_CRDXINT",SD_FCOMBOBOX,"SLG"),,,.T. ), {|x| aAdd(aCrdXInt,x[2]) } )

//Verifica quais os folder`s serao exibidos.
LjGetFolder(@aFolder,@aPrompts)

// Carregar variaveis
If cTipo $ "AVE"
	Do Case
		Case cTipo == "A"
			cRot       := OemtoAnsi(STR0004)      // Alterar
		Case cTipo == "V"
			cRot       := OemtoAnsi(STR0002)      // Visualizar
		Case cTipo == "E"
			cRot       := OemtoAnsi(STR0005)      // Excluir
	EndCase
	lFlagCod   := .F.
	cCodigo    := LG_CODEST
	cEstacao   := LG_ESTACAO 
	cNome      := LG_NOME
	cSerie     := LG_SERIE
	cPDV       := LG_PDV
	nTermTEF   := LG_TERMTEF
	cImpFisc   := LG_IMPFISC
	cPortIF    := LG_PORTIF
	cImpCup    := LG_IMPCUP
	cPortICP   := LG_PORTICP
	cImpChq    := LG_IMPCHQ
	cPortChq   := LG_PORTCHQ
	cOptico    := LG_OPTICO
	cPortOpt   := LG_PORTOPT
	cPinPad    := LG_PINPAD
	cPortPad   := LG_PORTPAD
	cPadMsg    := LG_PADMSG
	cCMC7      := LG_CMC7
	cPortCMC7  := LG_PORTMC7
	cCartMag   := LG_CARTMAG
	cPortMag   := LG_PORTMAG
	cBalanca   := LG_BALANCA
	cGaveta    := LG_GAVETA
	cPortGav   := LG_PORTGAV
	lGavStat   := LG_GAVSTAT
	If SLG->(FieldPos("LG_PORTBAL"))>0
		cPortBal := LG_PORTBAL
	EndIf
	If SLG->(FieldPos("LG_TIMEBAL"))>0
		nTimeOut := LG_TIMEBAL
	EndIf
	cDirBal    := LG_DIRBAL
	cImpTEF    := LG_IMPTEF
	cPortDis   := LG_PORTDIS
	nImpTEFC   := If(LG_IMPTEFC="S", 1, 2)
	cTEFVias   := STR(LG_TEFVIAS,1)
	nTipTef    := If(empty(LG_TIPTEF) .or. Val(LG_TIPTEF) == 0, 1, Val(LG_TIPTEF) )
	cDirTTX    := LG_DIRTTX
	cDirTRX    := LG_DIRTRX
	cTEFCons   := LG_TEFCONS
	cRPCSrv    := LG_RPCSRV
	cRPCPort   := LG_RPCPORT
	cRPCEnv    := LG_RPCENV
	cRPCEmp    := LG_RPCEmp
	cRPCFil    := LG_RPCFil
	nRPCInt    := LG_RPCINT
	cTSCSrv    := LG_TSCSRV
	cTSCPort   := LG_TSCPORT
	cJournal   := LG_JOURNAL
	lIntCns    := LG_INTCNS
	cDirOri    := LG_DIRORI
	cDirDes    := LG_DIRDES
	cDirExec   := LG_DIREXEC
	cRedeCns   := LG_REDECNS
	cLojaCns   := LG_LOJACNS
	cCtrCns    := LG_CTRCNS
	// Mensagem para impressao do cupom fiscal
	cMsgCup    := LG_MSGCUP
	cWebSvc    := LG_WSSRV
	cCrdImp    := RetCBox( FieldDic("LG_CRDIMP",SD_FCOMBOBOX,"SLG"),,,.T. )[If(LG_CRDIMP="0".Or.Empty(LG_CRDIMP),1,Val(LG_CRDIMP)),2]
	nCrdVias   := LG_CRDVIAS
	cTipoEmp   := LG_TIPOATE        
	
	aCombo     := RetCBox( FieldDic("LG_CRDXINT",SD_FCOMBOBOX,"SLG"),,,.T. )
	cCrdXInt   := aCombo[If(SLG->LG_CRDXINT $ " |0|2", 2, Val(SLG->LG_CRDXINT)),2]
	
	// cCrdXInt   := RetCBox( FieldDic("LG_CRDXINT",SD_FCOMBOBOX,"SLG"),,,.T. )[If(LG_CRDXINT="2".Or.Empty(LG_CRDXINT),2,Val(LG_CRDXINT)),2]
Else	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Traz como padrao o nome da estacao                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	cCodigo  := CriaVar( "SLG", "LG_CODEST", .T. ) 
	//cEstacao := PadR( GetComputerName(), Len( cEstacao ) )  	
endif                        

lVar1      := Subs(cTEFCons, 1, 1) == "S"
lVar2      := Subs(cTEFCons, 2, 1) == "S"
lVar3      := Subs(cTEFCons, 3, 1) == "S"
lVar4      := Subs(cTEFCons, 4, 1) == "S"
lVar5      := Subs(cTEFCons, 5, 1) == "S"
lVar6      := Subs(cTEFCons, 6, 1) == "S"
cImpTEF    := If(cImpTEF = "F", OemToAnsi(STR0059), If( cImpTEF = "C", OemToAnsi(STR0060), OemToAnsi(STR0008)))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variavel com a empresa que vai operar as transacoes TEF³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTipoEmp   := If(cTipoEmp == "1",STR0107,If (cTipoEmp == "2",STR0108," ")) 
	
DEFINE MSDIALOG oDlgEst TITLE OemtoAnsi(STR0011)+' - '+cRot FROM 0,0 TO 454,550 PIXEL // Estacao
DEFINE FONT oFnt0 NAME "Courier New"  SIZE 7,19	// Mensagem do Cupom Fiscal

@05,05 TO 45,270 PROMPT OemtoAnsi(STR0012)PIXEL COLOR RGB( 17,31,206 ) // Cadastro

@ 14, 10 SAY OemtoAnsi("Codigo") PIXEL SIZE 20,9     // Estacao
@ 12, 50 MSGET oCodigo   VAR cCodigo  PIXEL SIZE 30,9 PICTURE PesqPict("SLG","LG_CODEST") WHEN lFlagCod .and. cTipo $ "AI" VALID If(lFlagCod,M5A100VLE(cCodigo,"C"),.T.)

@ 30, 10 SAY OemtoAnsi("Computador") PIXEL SIZE 30,9     // "Computador"
@ 28, 50 MSGET oEstacao VAR cEstacao PIXEL SIZE 100,9 PICTURE PesqPict("SLG","LG_ESTACAO") WHEN lFlagCod .and. cTipo $ "AI" VALID If(lFlagCod,M5A100VLE(cEstacao,"E"),.T.)

@ 30,162 SAY OemtoAnsi(STR0013)PIXEL SIZE 20,9      // Nome
@ 28,190 MSGET oNomeEst VAR cNome PIXEL SIZE 75,9 PICTURE "@!" WHEN cTipo $ "AI"  VALID If(lFlagCod,M5A100VLE(cNome,"N"),.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe o botao de carga apenas quando for inclusao / alteracao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFlagCod 

	oBmp1 := TBITMAP():Create(oDlgEst)
	oBmp1:cName := "oBmp1"
	oBmp1:cCaption := "oBmp1"
	oBmp1:nLeft := 297
	oBmp1:nTop := 56
	oBmp1:nWidth := 22
	oBmp1:nHeight := 22
	oBmp1:lShowHint := .F.
	oBmp1:lReadOnly := .F.
	oBmp1:Align := 0
	oBmp1:lVisibleControl := .T.
	oBmp1:lStretch := .T.
	oBmp1:lAutoSize := .F.
	oBmp1:cResName := "COMPUTADOR" 
	oBmp1:cToolTip := "Carrega o nome do computador" 
	oBmp1:bLClicked  := { || cEstacao := PadR( GetComputerName(), Len( cEstacao ) ), oEstacao:SetFocus() }  
	
EndIf 

oFolder := TFolder():New(50,5,aPrompts[1], aPrompts[2],oDlgEst,,,, .T., .F.,265,155,)

// Folder 1 - Impressoras
nFolder:= Ascan(aFolder,"1")
If (nFolder > 0)
	
	// Preparação do array das impressoras
	// Alimenta uma string com o nome de todas as impressoras, separadas por virgulas.
	cLista := Space(2000)
	lRet := IFListar(@cLista)
	// Alimenta o Vetor com o nome das impressoras recuperadas
	cLista := AllTrim(cLista)
	
	While Len(cLista)<>0
		If (nPos:=at(",",cLista))<>0
			aAdd(aImpFisc, Subs(cLista, 2, nPos-3))
			cLista := Subs(cLista, nPos+1 )
		Else
			If Left(cLista,1)=='"'
				aAdd(aImpFisc, Subs(cLista, 2, len(cLista)-2) )
			Else
				aAdd(aImpFisc, cLista )
			EndIf
			cLista := ""
		EndIf
	EndDo 

	// O FIRST utilizara apenas os modelos BEMATECH e DARUMA e ECF emulator
	// PARA O ECF EMULATOR deve ser criado um mecanismo de protecao para sua nao-utilizacao por clientes 
	
	For nLoop:=1 to len(aImpFisc)
		If Upper( Substr(aImpFisc[nLoop],1,12) ) == "ECF EMULATOR" .Or. Upper( Substr(aImpFisc[nLoop],1,8) )=="BEMATECH" .Or. Upper( Substr(aImpFisc[nLoop],1,6) ) =="DARUMA" .Or. nLoop==1 
			// Impressoras fora de linha
			If !( Upper( AllTrim(aImpFisc[nLoop]) )=="BEMATECH MP20FI I" .Or. Upper( AllTrim(aImpFisc[nLoop]) )=="BEMATECH MP40FI I" )
				aAdd( aImpFiscAux, aImpFisc[nLoop] )		
			EndIf
		EndIf		
	Next nLoop
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se nao encontrar a sigaloja.dll ou a funçao listar retornar vazio³
	//³deixa o array com um item em branco                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(aImpFiscAux)
		aAdd( aImpFiscAux, Space(10) )
	Endif
	
	// Preparação do array das impressoras de cheque
	// Alimenta uma string com o nome de todas as impressoras, separadas por virgulas.
	cLista := Space(2000)
	lRet := CHListar(@cLista)
	// Alimenta o Vetor com o nome das impressoras recuperadas
	cLista := AllTrim(cLista)
	While Len(cLista)<>0
		If (nPos:=at(",",cLista))<>0
			aAdd(aImpChq, Subs(cLista, 2, nPos-3))
			cLista := Subs(cLista, nPos+1 )
		Else
			If Left(cLista,1)=='"'
				aAdd(aImpChq, Subs(cLista, 2, len(cLista)-2) )
			Else
				aAdd(aImpChq, cLista )
			EndIf
			cLista := ""
		EndIf
	EndDo 

	// O FIRST utilizara apenas os modelos BEMATECH e DARUMA
	For nLoop:=1 to len(aImpChq)
		If Substr(aImpChq[nLoop],1,8)=="BEMATECH" .Or. Substr(aImpChq[nLoop],1,6)=="DARUMA" .Or. nLoop==1 
			// Impressora fora de linha
			If !( Upper( AllTrim(aImpChq[nLoop]) )=="BEMATECH MP40FI I" )
				aAdd( aImpChqAux, aImpChq[nLoop] )
			EndIf
		EndIf		
	Next nLoop

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se nao encontrar a sigaloja.dll ou a funçao listar retornar vazio³
	//³deixa o array com um item em branco                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(aImpChqAux)
		aAdd( aImpChqAux, Space(10) )
	Endif
	
	// Preparação do array das impressoras de cupom
	// Alimenta uma string com o nome de todas as impressoras, separadas por virgulas.
	cLista := Space(2000)
	lRet := ImpCupLis(@cLista)
	// Alimenta o Vetor com o nome das impressoras recuperadas
	cLista := AllTrim(cLista)
	
	While Len(cLista)<>0
		If (nPos:=at(",",cLista))<>0
			aAdd(aImpCup, Subs(cLista, 2, nPos-3))
			cLista := Subs(cLista, nPos+1 )
		Else
			If Left(cLista,1)=='"'
				aAdd(aImpCup, Subs(cLista, 2, len(cLista)-2) )
			Else
				aAdd(aImpCup, cLista )
			EndIf
			cLista := ""
		EndIf
	EndDo 

	// O FIRST utilizara apenas os modelos BEMATECH e DARUMA
	For nLoop:=1 to len(aImpCup)
		If Substr(aImpCup[nLoop],1,8)=="BEMATECH" .Or. Substr(aImpCup[nLoop],1,6)=="DARUMA" .Or. nLoop==1 
			aAdd( aImpCupAux, aImpCup[nLoop] )		
		EndIf		
	Next nLoop

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se nao encontrar a sigaloja.dll ou a funçao listar retornar vazio³
	//³deixa o array com um item em branco                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(aImpCupAux)
		aAdd( aImpCupAux, Space(10) )
	Endif
	
	If Len(aImpFiscAux) > 0

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz o tratamento para o estado de "MG" E "AM" para nao      ³
		//³ poder alterar a impressora fiscal depois de configurada.    ³
		//³ Foram incluidos os estados ES, MA e SC de acordo com legis- ³
		//³ lacao vigente em cada estado.                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty( cImpFisc )  .And. LJAnalisaLeg(1)[1]
			aImpFiscAux := { cImpFisc }
			aPortIF := { cPortIF }
		Endif
		
		@ 05,07 TO If(cPaisLoc $ "POR|EUA",90,65),125 PROMPT OemtoAnsi(STR0018) PIXEL OF oFolder:aDialogs[nFolder] COLOR nCorBox   // Fiscal
		@ 13,12 SAY OemtoAnsi(STR0019) PIXEL OF oFolder:aDialogs[nFolder]    // Modelo
		@ 23,12 COMBOBOX oImpFisc VAR cImpFisc ITEMS aImpFiscAux ON CHANGE M5A100VD2("IF",cImpFisc,@cPortIF,oPortIF,OemtoAnsi(StrTran(StrTran(STR0014,"&",""),"&",""))+ " - "+OemtoAnsi(STR0018),cImpChq,oImpChq,cPortChq,oPortChq ) WHEN cTipo $ "AI" OF oFolder:aDialogs[nFolder] PIXEL SIZE 70,50
		oImpFisc:bGotFocus := {|| If (!Empty(cImpFisc).and.LjAnalisaLeg(1)[1], LjMsgLeg(LjAnalisaLeg(1)), )}     		
		
		@ 13,90 SAY OemtoAnsi(STR0020)PIXEL SIZE 25,18 OF oFolder:aDialogs[nFolder]    // Porta
		@ 23,90 COMBOBOX oPortIF VAR cPortIF ITEMS aPortIF VALID M5A100VD2("PIF",cImpFisc,@cPortIF,oPortIF,OemtoAnsi(StrTran(STR0014,"&",""))+" - "+(STR0018),@cImpChq,oImpChq,@cPortChq,oPortChq ) WHEN If(Empty(cImpFisc),(cPortIF:=Space(Len(cPortIf)),.f.),.t.) .and. cTipo $ "AI" OF oFolder:aDialogs[nFolder] PIXEL SIZE 28,50
		oPortIF:bGotFocus := {|| If (!Empty(cPortIF).and.LjAnalisaLeg(1)[1], LjMsgLeg(LjAnalisaLeg(1)), )}     		
		@ 38,12 SAY OemToAnsi(STR0091) OF oFolder:aDialogs[nFolder] PIXEL SIZE 20,9 // PDV
		@ 48,12 MSGET oPDV VAR cPDV OF oFolder:aDialogs[nFolder] PIXEL SIZE 30,9 PICTURE PesqPict("SLG","LG_PDV") WHEN If(LJAnalisaLeg(1)[1].And.!Empty(cPDV),.F.,If(Empty(cImpFisc),(cPDV:=Space(Len(cPdv)),.f.),.t.) .and. cTipo $ "AI")
		
		@ 38,90 SAY OemToAnsi(STR0076) OF oFolder:aDialogs[nFolder] PIXEL SIZE 20,9 // Serie
		@ 48,90 MSGET oSerie VAR cSerie OF oFolder:aDialogs[nFolder] PIXEL SIZE 30,9 PICTURE "@!" WHEN If(Empty(cImpFisc),(cSerie:=Space(Len(cSerie)),.f.),.t.) .and. cTipo $ "AI"
		
		If cPaisLoc $ "POR|EUA"
			@ 60,12 SAY OemtoAnsi(STR0088) PIXEL SIZE 103,18 OF oFolder:aDialogs[nFolder]	// "Path e arquivo para gravação do cupom"
			@ 74,12 MSGET oJournal VAR cJournal PICTURE PesqPict("SLG","LG_JOURNAL") PIXEL SIZE 103,09 OF oFolder:aDialogs[nFolder] WHEN If(Empty(cImpFisc),(cJournal:=Space(Len(cJournal)),.f.),.t.)
		EndIf
		
		@ 85,135 TO 130,256 PROMPT OemtoAnsi(STR0101) PIXEL OF oFolder:aDialogs[1] COLOR nCorBox //'Mensagem no Cupom '
		@ 93,139 GET oMsgCup VAR cMsgCup FONT oFnt0 OF oFolder:aDialogs[1] MEMO size 112,32  PIXEL //160
	EndIf
	
	If Len(aImpChqAux) > 0
		
		@ 05,135 TO 40,256 PROMPT OemtoAnsi(STR0021)PIXEL OF oFolder:aDialogs[nFolder] COLOR nCorBox  // Cheque
		@ 13,140 SAY OemtoAnsi(STR0019) PIXEL SIZE 40,18 OF oFolder:aDialogs[nFolder]  // Modelo
		@ 23,140 COMBOBOX oImpchq VAR cImpChq ITEMS aImpChqAux ON CHANGE M5A100VD2("ICHQ",cImpChq,@cPortChq,oPortChq,,@cImpFisc,oImpFisc,@cPortIF,oPortIF ) WHEN cTipo $ "AI" OF oFolder:aDialogs[nFolder] PIXEL SIZE 70,50
		
		@ 13,222 SAY OemtoAnsi(STR0020) PIXEL SIZE 25,18 OF oFolder:aDialogs[nFolder]  // Porta
		@ 23,222 COMBOBOX oPortChq VAR cPortChq ITEMS aPortChq   VALID M5A100VD2("PCHQ",cImpChq,@cPortChq,oPortChq,OemtoAnsi(StrTran(STR0014,"&",""))+	" - "+(STR0021),@cImpFisc,oImpFisc,@cPortIF,oPortIF ) WHEN If(Empty(cImpChq),(cPortChq:=Space(Len(cPortChq)),.f.),.t.) .and. cTipo $ "AI" OF oFolder:aDialogs[nFolder] PIXEL SIZE 28,50
		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz o tratamento para o estado de "MG" e "AM"               ³
	//³ poder configurar impressora de cupom depois de selecionada  ³
	//³ uma impressora fiscal.                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !(LJAnalisaLeg(1)[1]) .Or. (Empty( cImpFisc ) .And. LJAnalisaLeg(1)[1])

		If Len(aImpCupAux) > 0
			
			@ 45,135 TO 80,256 PROMPT OemtoAnsi(STR0022) PIXEL OF oFolder:aDialogs[nFolder] COLOR nCorBox // Cupom
			@ 53,140 SAY OemtoAnsi(STR0019)PIXEL SIZE 40,18 OF oFolder:aDialogs[nFolder]    // Modelo
			@ 63,140 COMBOBOX oImpCup VAR cImpCup ITEMS aImpCupAux VALID M5A100VD2("IMP",cImpCup,@cPortICP,oPortICP) WHEN cTipo $ "AI" OF oFolder:aDialogs[nFolder] PIXEL SIZE 70,50
			
			@ 53,222 SAY OemtoAnsi(STR0020) PIXEL SIZE 25,18 OF oFolder:aDialogs[nFolder]   // Porta
			@ 63,222 COMBOBOX oPortICP VAR cPortICP ITEMS aPortICP VALID M5A100VD2("POR",cImpCup,cPortICP,,OemtoAnsi(StrTran(STR0014,"&",""))+" - "+(STR0022)) WHEN If(Empty(cImpCup),(cPortICP:=Space(Len(cPortICP)),.f.),.t.) .and. cTipo $ "AI" OF oFolder:aDialogs[nFolder] PIXEL SIZE 28,50
			
		EndIf
		
	Endif
EndIf

// Folder 2 - Leitores
nFolder:= Ascan(aFolder,"2")
If (nFolder > 0)
	
	// Preparação do array dos CMC7s
	// Alimenta uma string com o nome de todas os CMC7s, separados por virgulas.
	cLista := Space(2000)
	lRet   := CMC7Lis(@cLista)
	// Alimenta o Vetor com o nome dos CMC7s recuperados
	cLista := AllTrim(cLista)
	While Len(cLista)<>0
		If (nPos:=at(",",cLista))<>0
			aAdd(aCMC7, Subs(cLista, 2, nPos-3))
			cLista := Subs(cLista, nPos+1 )
		Else
			If Left(cLista,1)=='"'
				aAdd(aCMC7, Subs(cLista, 2, len(cLista)-2) )
			Else
				aAdd(aCMC7, cLista )
			EndIf
			cLista := ""
		EndIf
	End

	// O FIRST utilizara apenas o modelo CMC7 BEMATECH
	For nLoop:=1 to len(aCMC7)
		If Upper ( Substr(aCMC7[nLoop],1,13) )=="CMC7 BEMATECH" .Or. nLoop==1 
			aAdd( aCMC7Aux, aCMC7[nLoop] )		
		EndIf		
	Next nLoop

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se nao encontrar a sigaloja.dll ou a funçao listar retornar vazio³
	//³deixa o array com um item em branco                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(aCMC7Aux)
		aAdd( aCMC7Aux, Space(10) )
	Endif
	
	// Preparação do array dos PINPADs
	// Alimenta uma string com o nome de todas os Pinpads, separados por virgulas.
	cLista := Space(2000)
	lRet := PinPadLis(@cLista)
	// Alimenta o Vetor com o nome dos Pinpads recuperadas
	cLista := AllTrim(cLista)
	While Len(cLista)<>0
		If (nPos:=at(",",cLista))<>0
			aAdd(aPinPad, Subs(cLista, 2, nPos-3))
			aAdd(aCartMag, Subs(cLista, 2, nPos-3))
			cLista := Subs(cLista, nPos+1 )
		Else
			If Left(cLista,1)=='"'
				aAdd(aPinPad, Subs(cLista, 2, len(cLista)-2) )
				aAdd(aCartMag, Subs(cLista, 2, len(cLista)-2) )
			Else
				aAdd(aCartMag, cLista )
			EndIf
			cLista := ""
		EndIf
	End
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se nao encontrar a sigaloja.dll ou a funçao listar retornar vazio³
	//³deixa o array com um item em branco                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(aCartMag)
		aAdd( aCartMag, Space(10) )
	Endif

	// Preparação do array dos Leitores
	// Alimenta uma string com o nome de todas os leitores, separados por virgulas.
	cLista := Space(2000)
	lRet := LeitorLis(@cLista)
	// Alimenta o Vetor com o nome dos leitores recuperados
	cLista := AllTrim(cLista)
	While Len(cLista)<>0
		If (nPos:=at(",",cLista))<>0
			aAdd(aLeitOpt, Subs(cLista, 2, nPos-3))
			cLista := Subs(cLista, nPos+1 )
		Else
			If Left(cLista,1)=='"'
				aAdd(aLeitOpt, Subs(cLista, 2, len(cLista)-2) )
			Else
				aAdd(aLeitOpt, cLista )
			EndIf
			cLista := ""
		EndIf
	End

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se nao encontrar a sigaloja.dll ou a funçao listar retornar vazio³
	//³deixa o array com um item em branco                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(aLeitOpt)
		aAdd( aLeitOpt, Space(10) )
	Endif
	
	If Len(aLeitOpt) > 0
		
		@ 05,07 TO 40,125 PROMPT OemtoAnsi(STR0023) PIXEL OF oFolder:aDialogs[nFolder] COLOR nCorBox // Opticos Emulador de Teclado
		@ 13,12 SAY OemtoAnsi(STR0019) PIXEL SIZE 40,18 OF oFolder:aDialogs[nFolder]   // Modelo
		@ 23,12 COMBOBOX oLeitOpt VAR cOptico ITEMS aLeitOpt ON CHANGE M5A100VD2("IMP",cOptico,@cPortOpt,oPortOpt) WHEN cTipo $ "AI" OF oFolder:aDialogs[nFolder] PIXEL SIZE 70,50
		
		@ 13,90 SAY OemtoAnsi(STR0020) PIXEL SIZE 25,18 OF oFolder:aDialogs[nFolder]   // Porta
		@ 23,90 COMBOBOX oPortOpt VAR cPortOpt ITEMS aPortOpt VALID M5A100VD2("PORL",cOptico,cPortOpt,,OemtoAnsi(StrTran(STR0015,"&",""))+" - "+(STR0023)) WHEN If(Empty(cOptico),(cPortOpt:=Space(Len(cPortOpt)),.f.),.t.) .and. cTipo $ "AI" OF oFolder:aDialogs[nFolder] PIXEL SIZE 28,50
		
	EndIf
	
	If Len(aCMC7Aux) > 0
		
		@ 05,135 TO 40,256 PROMPT OemtoAnsi(STR0025) PIXEL OF oFolder:aDialogs[nFolder] COLOR nCorBox // CMC7
		@ 13,140 SAY OemtoAnsi(STR0019) PIXEL SIZE 40,18 OF oFolder:aDialogs[nFolder]   // Modelo
		@ 23,140 COMBOBOX oCMC7 VAR cCMC7 ITEMS aCMC7Aux ON CHANGE M5A100VD2("IMP",cCMC7,@cPortCMC7,oPortMC7) WHEN cTipo $ "AI" OF oFolder:aDialogs[nFolder] PIXEL SIZE 70,50
		
		@ 13,222 SAY OemtoAnsi(STR0020) PIXEL SIZE 20,18 OF oFolder:aDialogs[nFolder]   // Porta
		@ 23,222 COMBOBOX oPortMC7 VAR cPortCMC7 ITEMS aPortCMC7 VALID M5A100VD2("POR",cCMC7,cPortCMC7,,OemtoAnsi(StrTran(STR0015,"&",""))+" - "+(STR0025)) WHEN If(Empty(cCMC7),(cPortCMC7:=Space(Len(cPortCMC7)),.f.),.t.) .and. cTipo $ "AI" OF oFolder:aDialogs[nFolder] PIXEL SIZE 28,50
		
	EndIf
	
	If lUsaTEF
	
		If Len(aPinPad) > 0
			
			@ 45,07 TO 105,125 PROMPT OemtoAnsi(STR0024) PIXEL OF oFolder:aDialogs[nFolder] COLOR nCorBox // PinPad
			@ 53,12  SAY OemtoAnsi(STR0019) PIXEL SIZE 40,18 OF oFolder:aDialogs[nFolder]   // Modelo
			@ 63,12  COMBOBOX oPinPad VAR cPinPad ITEMS aPinPad ON CHANGE M5A100VD2("IMP",cPinPad,@cPortPad,oPortPad)WHEN cTipo $ "AI" OF oFolder:aDialogs[nFolder] PIXEL SIZE 70,50
			
			@ 53,90  SAY OemtoAnsi(STR0020) PIXEL SIZE 25,18 OF oFolder:aDialogs[nFolder]   // Porta
			@ 63,90  COMBOBOX oPortPad VAR cPortPad ITEMS aPortPad  VALID M5A100VD2("POR",cPinPad,cPortPad,,OemtoAnsi(StrTran(STR0015,"&",""))+" - "+(STR0024)) WHEN If(Empty(cPinPad),(cPortPad:=Space(Len(cPortPad)),.f.),.t.) .and. cTipo $ "AI" OF oFolder:aDialogs[nFolder] PIXEL SIZE 28,50
			
			@ 77,12 SAY OemtoAnsi(STR0047) PIXEL SIZE 80,18 OF oFolder:aDialogs[nFolder]    // Mensagem do Visor
			@ 87,12 MSGET oPadMsg VAR cPadMsg PICTURE "@!" WHEN If(Empty(cPinPad),(cPadMsg:=Space(Len(cPadMsg)),.f.),.t.) .and. cTipo $ "AI"OF oFolder:aDialogs[nFolder] PIXEL SIZE 100,09
			
		EndIf
		
		If Len(aCartMag) > 0
			
			@ 45,135 TO 80,256 PROMPT OemtoAnsi(STR0026) PIXEL OF oFolder:aDialogs[nFolder] COLOR nCorBox // Cartao Magnetico
			@ 53,140 SAY OemtoAnsi(STR0019) PIXEL SIZE 40,18 OF oFolder:aDialogs[nFolder]   // Modelo
			@ 63,140 COMBOBOX oCartMag VAR cCartMag ITEMS aCartMag ON CHANGE M5A100VD2("IMP",cCartMag,@cPortMag,oPortMag) WHEN cTipo $ "AI" OF oFolder:aDialogs[nFolder] PIXEL SIZE 70,50
			
			@ 53,222 SAY OemtoAnsi(STR0020) PIXEL SIZE 25,18 OF oFolder:aDialogs[nFolder]   // Porta
			@ 63,222 COMBOBOX oPortMag VAR cPortMag ITEMS aPortMag  VALID M5A100VD2("POR",cCartMag,cPortMag,,OemtoAnsi(StrTran(STR0015,"&",""))+" - "+(STR0026)) WHEN If(Empty(cCartMag),(cPortMag:=Space(Len(cPortMag)),.f.),.t.) .and. cTipo $ "AI" OF oFolder:aDialogs[nFolder] PIXEL SIZE 28,50
		EndIf
		
	EndIf		
		
EndIf

// Folder 3 - Outros
nFolder:= Ascan(aFolder,"3")
If (nFolder > 0)

	/*
	
	cLista := Space(2000)
	lRet := BalancaLis(@cLista)
	// Alimenta o Vetor com o nome dos leitores recuperados
	cLista := AllTrim(cLista)
	Do While Len(cLista)<>0
		If (nPos:=at(",",cLista))<>0
			aAdd(aBalanca, Subs(cLista, 2, nPos-3))
			cLista := Subs(cLista, nPos+1 )
		Else
			If Left(cLista,1)=='"'
				aAdd(aBalanca, Subs(cLista, 2, len(cLista)-2) )
			Else
				aAdd(aBalanca, cLista )
			EndIf
			cLista := ""
		EndIf
	EndDo
	
	If Len(aBalanca) > 0
		
		If SLG->(FieldPos("LG_PORTBAL")) > 0 .And. SLG->(FieldPos("LG_TIMEBAL")) > 0

			@ 05,07 TO 95,125 PROMPT OemtoAnsi(STR0027) PIXEL OF oFolder:aDialogs[nFolder] COLOR nCorBox  // Balanca
			@ 13,12 SAY OemtoAnsi(STR0019) PIXEL SIZE 40,18 OF oFolder:aDialogs[nFolder]    // Modelo
			@ 23,12 COMBOBOX oBalanca VAR cBalanca ITEMS aBalanca ON CHANGE M5A100VD2("IMP",cBalanca,@cDirBal,oDirBal) WHEN cTipo $ "AI" OF oFolder:aDialogs[nFolder] PIXEL SIZE 95,50
			
			@ 37,12 SAY OemtoAnsi(STR0043) PIXEL SIZE 40,18 OF oFolder:aDialogs[nFolder]   // Diretorio
			@ 47,12 MSGET oDirBal VAR cDirBal PICTURE "@!" WHEN (If(Empty(cBalanca),(cDirBal:=Space(Len(cDirBal)),.f.),.t.) .Or. Empty(cPortBal)) .and. cTipo $ "AI" OF oFolder:aDialogs[nFolder] PIXEL SIZE 95,09

			@ 62,12 SAY STR0020 PIXEL SIZE 40,18 OF oFolder:aDialogs[nFolder]    // Porta
			@ 72,12 COMBOBOX oPortBal VAR cPortBal ITEMS aPortBal VALID .T. PIXEL OF oFolder:aDialogs[nFolder] SIZE 28,50
		
			@ 62,82  SAY STR0111 PIXEL SIZE 40,18 OF oFolder:aDialogs[nFolder]//"TimeOut"
			@ 72,82  MSGET oTimeOut VAR nTimeOut PICTURE "9999" PIXEL OF oFolder:aDialogs[nFolder] VALID nTimeOut >= 0 SIZE 28,09
		Else
			@ 05,07 TO 65,125 PROMPT OemtoAnsi(STR0027) PIXEL OF oFolder:aDialogs[nFolder] COLOR nCorBox  // Balanca
			@ 13,12 SAY OemtoAnsi(STR0019) PIXEL SIZE 40,18 OF oFolder:aDialogs[nFolder]    // Modelo
			@ 23,12 COMBOBOX oBalanca VAR cBalanca ITEMS aBalanca ON CHANGE M5A100VD2("IMP",cBalanca,@cDirBal,oDirBal) WHEN cTipo $ "AI" OF oFolder:aDialogs[nFolder] PIXEL SIZE 95,50
			
			@ 37,12 SAY OemtoAnsi(STR0043) PIXEL SIZE 40,18 OF oFolder:aDialogs[nFolder]   // Diretorio
			@ 47,12 MSGET oDirBal VAR cDirBal PICTURE "@!" WHEN If(Empty(cBalanca),(cDirBal:=Space(Len(cDirBal)),.f.),.t.) .and. cTipo $ "AI" OF oFolder:aDialogs[nFolder] PIXEL SIZE 95,09
		EndIf
		
	EndIf 
	
	*/
	
	// Preparação do array das GAVETAS
	// Alimenta uma string com o nome de todas as gavetas, separadas por virgulas.
	cLista := Space(2000)
	lRet := GavetaLis(@cLista)
	// Alimenta o Vetor com o nome das gavetas recuperadas
	cLista := AllTrim(cLista)
	While Len(cLista)<>0
		If (nPos:=at(",",cLista))<>0
			aAdd(aGaveta, Subs(cLista, 2, nPos-3))
			cLista := Subs(cLista, nPos+1 )
		Else
			If Left(cLista,1)=='"'
				aAdd(aGaveta, Subs(cLista, 2, len(cLista)-2) )
			Else
				aAdd(aGaveta, cLista )
			EndIf
			cLista := ""
		EndIf
	End

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se nao encontrar a sigaloja.dll ou a funçao listar retornar vazio³
	//³deixa o array com um item em branco                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(aGaveta)
		aAdd( aGaveta, Space(10) )
	Endif

	If Len(aGaveta) > 0
		
		If SLG->(FieldPos("LG_PORTBAL")) > 0 .And. SLG->(FieldPos("LG_TIMEBAL")) > 0             
			@ 13, 12 SAY OemtoAnsi(STR0019) PIXEL SIZE 40,18 OF oFolder:aDialogs[nFolder]    // Modelo
			@ 23, 12 COMBOBOX oGaveta VAR cGaveta ITEMS aGaveta ON CHANGE M5A100VD2("IMP",cGaveta,@cPortGav,oPortGav) WHEN cTipo $ "AI" OF oFolder:aDialogs[nFolder] PIXEL SIZE 70,50
			
			@ 13, 94 SAY OemtoAnsi(STR0020) PIXEL SIZE 25,18 OF oFolder:aDialogs[nFolder]    // Porta
			@ 23, 94 COMBOBOX oPortGav VAR cPortGav ITEMS aPortGav VALID M5A100VD2("POR",cGaveta,cPortGav,,OemtoAnsi(STR0046)) WHEN If(Empty(cGaveta),(cPortGav:=Space(Len(cPortGav)),.f.),.t.) .and. cTipo $ "AI" OF oFolder:aDialogs[nFolder] PIXEL SIZE 28,50
			
			If SLG->(FieldPos("LG_GAVSTAT")) > 0
				@ 05, 07 TO 65,256 PROMPT OemtoAnsi(STR0046) PIXEL OF oFolder:aDialogs[nFolder] COLOR nCorBox  // Gaveta
				@ 43, 12 CHECKBOX oGavStat VAR lGavStat PROMPT OemToAnsi(STR0100) SIZE 100,10 WHEN If(Empty(cGaveta),(lGavStat:=.f.,.f.),.t.) .and. cTipo $ "AI" OF oFolder:aDialogs[nFolder] PIXEL	//"Controla o status da gaveta ?"
			Else
				@ 05, 07 TO 65,256 PROMPT OemtoAnsi(STR0046) PIXEL OF oFolder:aDialogs[nFolder] COLOR nCorBox  // Gaveta
			Endif
		Else
			@ 13,12 SAY OemtoAnsi(STR0019) PIXEL SIZE 40,18 OF oFolder:aDialogs[nFolder]    // Modelo
			@ 23,12 COMBOBOX oGaveta VAR cGaveta ITEMS aGaveta ON CHANGE M5A100VD2("IMP",cGaveta,@cPortGav,oPortGav) WHEN cTipo $ "AI" OF oFolder:aDialogs[nFolder] PIXEL SIZE 70,50
			
			@ 13,94 SAY OemtoAnsi(STR0020) PIXEL SIZE 25,18 OF oFolder:aDialogs[nFolder]    // Porta
			@ 23,94 COMBOBOX oPortGav VAR cPortGav ITEMS aPortGav VALID M5A100VD2("POR",cGaveta,cPortGav,,OemtoAnsi(STR0046)) WHEN If(Empty(cGaveta),(cPortGav:=Space(Len(cPortGav)),.f.),.t.) .and. cTipo $ "AI" OF oFolder:aDialogs[nFolder] PIXEL SIZE 28,50
			
			If SLG->(FieldPos("LG_GAVSTAT")) > 0
				@ 05,07 TO 65,128 PROMPT OemtoAnsi(STR0046) PIXEL OF oFolder:aDialogs[nFolder] COLOR nCorBox  // Gaveta
				@ 43,12 CHECKBOX oGavStat VAR lGavStat PROMPT OemToAnsi(STR0100) SIZE 100,10 WHEN If(Empty(cGaveta),(lGavStat:=.f.,.f.),.t.) .and. cTipo $ "AI" OF oFolder:aDialogs[nFolder] PIXEL	//"Controla o status da gaveta ?"
			Else
				@ 05,07 TO 65,128 PROMPT OemtoAnsi(STR0046) PIXEL OF oFolder:aDialogs[nFolder] COLOR nCorBox  // Gaveta
			Endif
		EndIf
		
	EndIf
	              
EndIf

@ 210,15 SAY LJDLLVER() PIXEL SIZE 70,09 COLOR CLR_HBLUE

DEFINE SBUTTON FROM	210,207 TYPE 1 ENABLE OF oDlgEst ACTION if(LJESTINC(cCodigo,cEstacao,cNome,cImpFisc,cPortIF,;
		cImpCup,cPortICP,cImpChq,cPortChq,;
		cOptico,cPortOpt,cPinPad,cPortPad,cPadMsg,;
		cCMC7,cPortCMC7,cCartMag,cPortMag,;
		cBalanca,cDirBal,cGaveta,cPortGav,lGavStat,;
		cImpTEF,nImpTEFC,cTEFVias,nTipTef,;
		cDirTTX,cDirTRX,lVar1,lVar2,lVar3,lVar4,lVar5,lVar6,cTipo,;
		cRPCSrv,cRPCPort,cRPCEnv,cRPCEmp,cRPCFil,nRPCInt,;
		cRMTEnv,cRMTEmp,cRMTFil,cSerie,;
		lintcns,cDirOri,cDirDes,cDirExec,cRedeCns,cLojaCns,cCtrCns,;
		cJournal,cPortDis,cPdv,nTermTEF,cTSCSrv,cTSCPort,;
		cMsgCup,cWebSvc,cCrdImp,nCrdVias,cCrdXInt,cPortBal,nTimeOut,cTipoEmp),;
		oDlgEst:End(),.F.)

DEFINE SBUTTON FROM 210,241 TYPE 2 ENABLE OF oDlgEst ACTION oDlgEst:End()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializar a Combo de Impressoras fiscais (TEF) como "Nao Imprimir", pois³
//³o mesmo nao podera inicializar nula.                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (cPaisLoc == "BRA")
	If cTipo == "I"
		cImpTEF            := STR0008
//		oImpComp:nAt       := 1
//		oImpComp:Refresh()
	EndIf
Endif

ACTIVATE MSDIALOG oDlgEst CENTERED

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ LJESTINC ³ Autor ³ Sergio / Daniel       ³ Data ³22/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inclusao/Alteracao dos dados na base SLG                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LJESTINC(cCodigo,cNome,cTipo)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCodigo  - Codigo da Estacao                               ³±±
±±³          ³ cNome - Nome da Estacao                                    ³±±
±±³          ³ cTipo    - tipo de operacao a ser efetuado, sendo :        ³±±
±±³          ³        I - Inclusao                                        ³±±
±±³          ³        A - Alteracao                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

*/
Function LJEstInc(cCodigo, cEstacao, cNome,cImpFisc,cPortIF,cImpCup,cPortICP,cImpChq,cPortChq,;
				  cOptico,cPortOpt,cPinPad,cPortPad,cPadMsg,cCMC7,cPortCMC7,cCartMag,cPortMag,;
				  cBalanca,cDirBal,cGaveta,cPortGav,lGavStat,cImpTEF,nImpTEFC,cTEFVias,nTipTef,;
				  cDirTTX,cDirTRX,lVar1,lVar2,lVar3,lVar4,lVar5,lVar6,cTipo,cRPCSrv,cRPCPort,cRPCEnv,;
				  cRPCEmp,cRPCFil,nRPCInt,cRMTEnv,cRMTEmp,cRMTFil,cSerie,lintcns,cDirOri,cDirDes,;
				  cDirExec,cRedeCns,cLojaCns,cCtrCns,cJournal,cPortDis,cPDV,nTermTEF,;
				  cTSCSrv,cTSCPort,cMsgCup,cWebSvc,cCrdImp,nCrdVias,cCrdXInt,cPortBal,nTimeOut,cTipoEmp)
Local i, cTEFCons
Local cStr

Local lRet := .T. 

If cTipo == "V"
	lRet := .T.
ElseIf cTipo == "E"
	SLG->(RecLock("SLG",.F.,.T.))
	SLG->(dbDelete())
	SLG->(MsUnLock())
Else 	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida codigo, estacao e nome                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .And. cTipo == "I"
		lRet := M5A100VLE( cCodigo, "C" ) 
	EndIf 	
	
	If lRet .And. cTipo == "I"
		lRet := M5A100VLE( cEstacao, "E" ) 
	EndIf 	
	
	If lRet 
		lRet := M5A100VLE( cNome, "N" ) 
	EndIf 	
	
	If lRet 
	
		if nTipTef=1
			cImpTEF :=STR0008
			nImpTEFC :=2
			cTEFVias    :="0"
			cDirTTX:=space(20)
			cDirTRX  :=space(20)
			lVar1    :=.F.
			lVar2    :=.F.
			lVar3    :=.F.
			lVar4    :=.F.
			lVar5    :=.F.
			lVar6    :=.F.
		else
			if !LJDirect(cDirTTX)
				cDirTTX:=space(20)
			endif
			if !LJDirect(cDirTRX)
				cDirTRX:=space(20)
			endif
		endif
		if !LJDirect(cDirBal)
			cDirBal:=space(20)
		endif
		cDirTTX := Alltrim(cDirTTX)
		cDirTRX   := Alltrim(cDirTRX)
		cDirBal   := Alltrim(cDirBal)
		cStr      := ""
		If !Empty(cImpFisc) .And. Empty(cPortIF)
			cStr := OemToAnsi(StrTran(STR0014,"&","")) + " " + OemToAnsi(STR0018) + " " + cImpFisc
			
		ElseIf !Empty(cImpCup) .And. Empty(cPortICP)
			cStr := OemToAnsi(StrTran(STR0014,"&","")) + " " + OemToAnsi(STR0022) + " " + cImpCup
			
		ElseIf !Empty(cImpChq) .And. Empty(cPortChq)
			cStr := OemToAnsi(StrTran(STR0014,"&","")) + " " + OemToAnsi(STR0021) + " " + cImpChq
			
		ElseIf !Empty(cCMC7) .And. Empty(cPortCMC7)
			cStr := OemToAnsi(StrTran(STR0015,"&","")) + " " + OemToAnsi(STR0025) + " " + cCMC7
			
		ElseIf !Empty(cPinPad) .And. Empty(cPinPad)
			cStr := OemToAnsi(StrTran(STR0015,"&","")) + " " + OemToAnsi(STR0024) + " " + cPinPad
			
		ElseIf !Empty(cCartMag) .And. Empty(cPortMag)
			cStr := OemToAnsi(StrTran(STR0015,"&","")) + " " + OemToAnsi(STR0026) + " " + cCartMag
			
		ElseIf !Empty(cBalanca) .And. Empty(cDirBal)
			cStr := OemToAnsi(STR0073)+OemToAnsi(STR0016) + " " + cBalanca
			
		ElseIf !Empty(cGaveta) .And. Empty(cPortGav)
			cStr := OemToAnsi(STR0046) + " " + cGaveta
			
		ElseIf Left(cImpTEF,1)="F" .And. Empty(cImpFisc)
			cStr := OemToAnsi(StrTran(STR0014,"&","")) + " " + OemToAnsi(STR0018) + " " + OemToAnsi(STR0028)
			
		ElseIf Left(cImpTEF,1)="C" .And. Empty(cImpCup)
			cStr := OemToAnsi(StrTran(STR0014,"&","")) + " " + OemToAnsi(STR0022) + " " + OemToAnsi(STR0028)
			
		ElseIf Left(cImpTEF,1)="N" .and. Val(cTEFVias)>0
			cStr := OemToAnsi(STR0049)
		EndIf
		
		If Len(cStr) <> 0
			MsgInfo( OemtoAnsi(STR0050)+" "+cStr)
			Return .f.
		EndIf
		
		If (Empty(cSerie) .or. Empty(cPdv) ).and. ! Empty(cImpFisc)
			MsgStop(OemToAnsi(STR0077))
			Return (.f.)
		EndIf
		
		cTEFCons := If(lVar1,"S","N")
		cTEFCons += If(lVar2,"S","N")
		cTEFCons += If(lVar3,"S","N")
		cTEFCons += If(lVar4,"S","N")
		cTEFCons += If(lVar5,"S","N")
		cTEFCons += If(lVar6,"S","N")
		If Right(cDirTTX,1)<>"\" .And. !Empty(cDirTTX)
			cDirTTX += "\"
		EndIf
		
		If Right(cDirTRX,1)<>"\".and.!empty(cDirTRX)
			cDirTRX += "\"
		EndIf
		
		If Right(cDirBal,1)<>"\" .And. !Empty(cDirBal)
			cDirBal += "\"
		EndIf
		
		dbselectarea("SLG")
		If cTipo = "I"
			Reclock( "SLG", .T. )
		Else
			Reclock( "SLG", .F. )
		EndIf
		
		Replace LG_CODEST     with cCodigo
		Replace LG_ESTACAO    with cEstacao 
		Replace LG_NOME	      with cNome
		Replace LG_SERIE      with cSerie
		Replace LG_PDV        with cPDV
		Replace LG_IMPFISC    with cImpFisc
		Replace LG_PORTIF     with cPortIF
		Replace LG_IMPCUP     with cImpCup
		Replace LG_PORTICP    with cPortICP
		Replace LG_IMPCHQ     with cImpChq
		Replace LG_PORTCHQ    with cPortChq
		Replace LG_OPTICO     with cOptico
		Replace LG_PORTOPT    with cPortOpt
		Replace LG_PINPAD     with cPinPad
		Replace LG_PORTPAD    with cPortPad
		Replace LG_PADMSG     with cPadMsg
		Replace LG_CMC7       with cCMC7
		Replace LG_PORTMC7    with cPortCMC7
		Replace LG_CARTMAG    with cCartMag
		Replace LG_PORTMAG    with cPortMag
		Replace LG_BALANCA    with cBalanca
		Replace LG_DIRBAL     with cDirBal
		Replace LG_GAVETA     with cGaveta
		Replace LG_PORTGAV    with cPortGav
		Replace LG_GAVSTAT    with lGavStat
		If SLG->( FieldPos("LG_PORTBAL")) > 0
			Replace LG_PORTBAL With Iif(empty(cBalanca),space(5),cPortBal)
		EndIf
		If SLG->( FieldPos("LG_TIMEBAL")) > 0
			Replace LG_TIMEBAL With Iif(empty(nTimeOut),0,nTimeOut)
		EndIf
		Replace LG_PORTDIS    with cPortDis
		Replace LG_IMPTEF     with Left(cImpTEF,1)
		Replace LG_IMPTEFC    with if(nImpTEFC=1,"S","N")
		Replace LG_TEFVIAS    with Val(cTEFVias)
		Replace LG_TIPTEF     with Str(nTipTEF,1)
		Replace LG_TERMTEF    with nTermTEF
		Replace LG_DIRTTX     with cDirTTX
		Replace LG_DIRTRX     with cDirTRX
		Replace LG_TEFCONS    with cTEFCons
		Replace LG_RPCSRV     with cRPCSrv
		Replace LG_RPCPORT    with cRPCPort
		Replace LG_RPCENV     with cRPCEnv
		Replace LG_RPCEmp     with cRPCEmp
		Replace LG_RPCFil     with cRPCFil
		Replace LG_RPCINT     with nRPCInt
		Replace LG_JOURNAL	  with cJournal
		Replace LG_INTCNS     with lIntCns
		Replace LG_DIRORI     with cDirOri
		Replace LG_DIRDES     with cDirDes
		Replace LG_DIREXEC    with cDirExec
		Replace LG_REDECNS    with cRedeCns
		Replace LG_LOJACNS    with cLojaCns
		Replace LG_CTRCNS     with cCtrCns
		Replace LG_TSCSRV     with cTSCSrv
		Replace LG_TSCPORT    with cTSCPort
		Replace LG_MSGCUP     with cMsgCup
		Replace LG_WSSRV      with cWebSvc
		Replace LG_CRDIMP 	  with Str(aScan( RetCBox( FieldDic("LG_CRDIMP",SD_FCOMBOBOX,"SLG"),,,.T. ), { |x| Alltrim(x[2])==Alltrim(cCrdImp) } ) ,1,0)
		Replace LG_CRDVIAS 	  with nCrdVias
		Replace LG_CRDXINT    with Str(aScan(  RetCBox( FieldDic("LG_CRDXINT",SD_FCOMBOBOX,"SLG"),,,.T. ), { |x| Alltrim(x[2])==Alltrim(cCrdXInt) } ) ,1,0)
		MsUnlock( )           
		
		ConfirmSX8() 
		
	EndIf 	
	
EndIf 	
		
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M5A100VLE³ Autor ³ Sergio Silveira       ³ Data ³11/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validar a existencia da uma estacao ja cadastrada          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ M5A100VLE(ExpC1,ExpC2)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 -> Dado a validar                                    ³±±
±±³          ³ ExpC2 -> Tipo - "C" - Codigo / "E" - Estacao / "N" - Nome  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M5A100VLE(cDado,cTipo)
Local lRet := .T.            

DEFAULT cTipo := "C"

If cTipo == "C" 

	SLG->( dbSetOrder( 1 ) ) 	

	If Empty(cDado)
		MsgInfo(OemtoAnsi( STR0113 )) //"O código identificador da estação nao pode ser branco"  
		lRet := .F.
	ElseIf SLG->( dbseek(cDado) ) 
		MsgInfo(OemToAnsi( STR0114 )) // "Codigo indentificador da estacao ja cadastrado"       
		lRet := .F.
	EndIf 
	
ElseIf cTipo == "E"  	      

	SLG->( dbSetOrder( 2 ) ) 	

	If Empty(cDado)
		MsgInfo(OemtoAnsi( STR0115 ))  //"O nome do computador nao pode ser branco"
		lRet := .F.
	ElseIf SLG->( dbseek(cDado) ) 
		MsgInfo(OemtoAnsi( STR0116 )) // "Computador invalido. Ja existe uma estacao com o mesmo nome de computador" 
		lRet := .F.
	EndIf 
	                                            
ElseIf cTipo == "N" 	

	If Empty(cDado)
		MsgInfo(OemtoAnsi( STR0117 ))  // "O nome da estacao nao pode ser branco" 
		lRet := .F.
	EndIf 	

EndIf 
	
Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M5A100VD2 ³ Autor ³ Marcos Alves         ³ Data ³22/07/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validar os objetos de configuracao das estacoes            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ M5A100VD2(cTip,cImp,cPorta,oPorta,cHard)                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cTip  - Tipo de validacao a ser feito sendo :              ³±±
±±³          ³       IF : Impresoora fiscal, caso o modelo seja BEMATECH  ³±±
±±³          ³            "BEMATECH MP40FI II", definir tambem como Imp.  ³±±
±±³          ³            de Chque.Caso nome seja branco desebilitar Porta³±±
±±³          ³      PIF : Porta da impressora fiscal, caso seja definido  ³±±
±±³          ³            impressora forcar o cadastro de uma porta.      ³±±
±±³          ³     ICHQ : Impresoora Chque , caso o modelo seja BEMATECH  ³±±
±±³          ³            "BEMATECH MP40FI II", definir tambem como Imp.  ³±±
±±³          ³            Fiscal  .Caso nome seja branco desebilitar Porta³±±
±±³          ³     PCHQ : Porta da impressora Cheque, caso seja definido  ³±±
±±³          ³            impressora forcar o cadastro de uma porta.      ³±±
±±³          ³     COMP : Impressao do comprovante de TEF seja na imp.    ³±±
±±³          ³            Fiscal ter impressora cadasrada, ou na de CUPOM ³±±
±±³          ³     VIAS : Numero de vias maior que zero sem impressoara   ³±±
±±³          ³            definida                                        ³±±
±±³          ³      IMP : Desabilita porta quando nome da imprssora em    ³±±
±±³          ³            branco                                          ³±±
±±³          ³      POR : forca entrada de uma porta  caso seja definido  ³±±
±±³          ³            impressora.                                     ³±±
±±³          ³ cImp  -   Periferico que esta sendo configurado            ³±±
±±³          ³ cPorta-   Porta do periferico que esta sendo configurado   ³±±
±±³          ³ oPorta-   Objeto da Porta do periferico que esta sendo     ³±±
±±³          ³           configurado                                      ³±±
±±³          ³ cHard-   Descicao do periferico que esta sendo configurado ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function M5A100VD2(cTip,cImp,cPorta,oPorta,cHard,cImp2,oImp2,cPorta2,oPorta2,cImp3)

Local lRet:=.T.
If cTip = "IF"
	If Empty(cImp)
		cPorta := Space(5)
		oPorta :Disable()
	Else
		oPorta :Enable()
	EndIf
	
	If !Upper(cImp) = "BEMATECH MP40FI II"
	   If ValType(oImp2) == "O"
		  oImp2:Enable()
	   EndIf
	   If ValType(oPorta2) == "O"	   	  
		  oPorta2:Enable()
	   EndIf	  
	EndIf
	
EndIf

If cTip = "PIF"
	If !Empty(cImp) .And. Empty(cPorta)
		MsgInfo( OemToAnsi(STR0054) + cHard + " " + cImp) // Definir porta de Comunicacao para
		lRet := .F.
	Else
		If ( Upper(cImp) = "BEMATECH MP40FI II") .OR. ( Upper(cImp) = "SIGTRON FS2000").OR. ( Upper(cImp) = "SWEDA IFS II V1.00")
			cImp2   := cImp
			cPorta2 := cPorta
			oImp2   :Disable()
			oPorta2 :Disable()
		EndIf
	EndIf
EndIf

If cTip = "ICHQ"
	
	If Empty(cImp)
		cPorta := Space(5)
		oPorta:Disable()
	Else
		oPorta:Enable()
	EndIf
	
	If !Upper(cImp) = "BEMATECH MP40FI II"
	   If ValType(oImp2) == "O"	
		  oImp2:Enable()
	   EndIf
	   If ValType(oPorta2) == "O"	   	  
		  oPorta2:Enable()
	   EndIf	  
	EndIf
	
EndIf

If cTip = "PCHQ"
	
	If !Empty(cImp) .And. Empty(cPorta)
		MsgInfo(OemtoAnsi(STR0055)+" "+cImp) //"Definir porta de Comunicacao para Impressora de Cheque "
		lRet := .F.
	Else
		If Upper(cImp) = "BEMATECH MP40FI II"
			cImp2 := cImp
			cPorta2  := cPorta
			oImp2:Disable()
			oPorta2 :Disable()
		EndIf
	EndIf
EndIf

If cTip=="COMP"
	oPorta:Enable() //oPorta->oVias
	If Left(cImp,1)="F".and.empty(cImp2)        // cImp->cImpTEF,cImp2->cImpFisc
		MsgInfo(OemToAnsi(STR0056))               // Impressora fiscal nao definida
	ElseIf Left(cImp,1)="C".and.empty(cImp3)    // cImp->cImpTEF,cImp3->cImpCup
		MsgInfo(OemToAnsi(STR0057))               // Impressora de cupom nao definida
	ElseIf Left(cImp,1)="N"                      // cImp->cImpTEF
		cPorta:= "0"  									    //cPorta->cTEFVias
		oPorta:Disable() 									 //oPorta->oVias
	EndIf
	oPorta:refresh()                             //oPorta->oVias
	lRet := .F.
EndIf

If cTip == "VIAS"
	If Left(cImp,1)$ "N" .And. Val(cPorta)>0  // cImp->cImpTEF,cPorta->cTEFVias
		Msginfo(OemToAnsi(STR0058))              // Definir Local de Impressao
	EndIf
EndIf

If cTip = "IMP"
	If Empty(cImp)
		cPorta := Space(len(cPorta)	)
		oPorta:Disable()
	Else
		oPorta:Enable()
	EndIf
EndIf

If cTip == "POR"
	If !Empty(cImp) .And. Empty(cPorta)
		MsgInfo(OemToAnsi(STR0054) + cHard + " " + cImp)
		lRet := .F.
	EndIf
EndIf

If cTip == "PORL" .and. cImp=="METROLOGIC MS700i"
	If !Empty(cImp) .And. Empty(cPorta)
		MsgInfo(OemToAnsi(STR0054) + cHard + " " + cImp)
		lRet := .F.
	EndIf
EndIf

If cTip == "CRDVIAS"
	If Alltrim(cImp) == Alltrim(RetCBox( FieldDic("LG_CRDIMP",SD_FCOMBOBOX,"SLG"),,,.T. )[1,2])
		cPorta := 0			// Utilizado aqui para informar o numero de vias do comprovante do SIGACRD
		oPorta:Refresh()
	Endif
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ LjGetFolder ³ Autor ³Fabio Rogerio Pereira  ³ Data ³08/06/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verificar quais os folders que serao exibidos                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function LjGetFolder(aFolder,aPrompts)
Local nFolder := 0
Local cDigits := "123"
Local cFolder := ""
Local aNames  := {{"1",STR0014}, {"2",STR0015}, {"3",STR0089},;
				  {"4",STR0017}, {"5",STR0074}, {"6",STR0079},;
				  {"7",STR0103}}	// Impressoras, Leitores, Outros, TEF, FrontLoja, Cheque-pre, Integracoes
Local aAux    := {}

cFoldEst:= IIf(Empty(cFoldEst),"123",cFoldEst)

If cPaisLoc != "BRA" .and. LEN(cFoldEst) == 6
   cFoldEst := Stuff( cFoldEst,6, 1, "")
   cFoldEst := Stuff( cFoldEst,4, 1, "")   
Endif

For nFolder:= 1 To Len(cFoldEst)
	cFolder:= SubStr(cFoldEst,nFolder,1)
	If (cFolder $ cDigits)
		Aadd(aFolder,cFolder)
		Aadd(aAux,aNames[Ascan(aNames,{|aFold| aFold[1] == cFolder})][2])
	EndIf
Next

If (Len(aAux) > 0)
	aPrompts:= Array(2,Len(aAux))
	For nFolder:= 1 To Len(aAux)
		aPrompts[1,nFolder]:= aAux[nFolder]
		aPrompts[2,nFolder]:= "HEADER"
	Next
	
EndIf
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ LJDirect   | Autor ³ Marcos Alves        ³ Data ³17/08/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica a existencia do diretorio e questiona se deseja   ³±±
±±³          ³ cria-lo                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LJDirect(cPath,lDrive)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cPath      - Caminho a ser verificado/criado diretorio     ³±±
±±³          ³ lDrive     - Flag para controlar a digitacao da unid. drive³±±
±±³          ³              .T. -> tera que informar a unidade de drive   ³±±
±±³          ³              .F. -> Nao contrala a unidade de drive        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function LJDirect(cPath,lDrive)
Local aDir
Local lRet:=.T.

if empty(cPath)
	Return lRet
endif
lDrive:=If(lDrive==Nil,.T.,lDrive)
cPath:=alltrim(cPath)
If subst(cPath,2,2)<>":\".and.lDrive
	MsgInfo(OemToAnsi(STR0095)) //"Unidade de drive n„o especificada"
	lRet:=.F.
else
	cPath:=if(Right(cPath,1)=="\",left(cPath,len(cPath)-1),cPath)
	aDir:=Directory(cPath,"D")
	if len(aDir)=0
		if msgYesNo(OemToAnsi(STR0043)+" - "+cPath+" - "+OemToAnsi(STR0094) ) //"Diretorio  -  nao encontrado, deseja cria-lo "
			if MakeDir(cPath)<>0
				Help(" ",1,"NOMAKEDIR")
				lRet:=.F.
			endif
		endif
	endif
endif
Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SrvCnsOk ³ Autor ³ Claudia Cabral        ³ Data ³10/10/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cheque-pre - Habilitar e desabilitar campos da configuracao ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SrvCnsOk(lIntsrv,odirOri,oDirDes,oDirExec,oRedeCns         ³±±
±±³          ³ ,oLojaCns,oCtrCns)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCodEst  - Codigo da Estacao                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function SrvCnsOk(lIntsrv,odirOri,oDirDes,oDirExec,oRedeCns,oLojaCns,oCtrCns)
If  lIntSrv
	oDirOri:Enable()
	oDirDes:Enable()
	oDirExec:Enable()
	oRedeCns:Enable()
	oLojaCns:Enable()
	oCtrCns:Enable()
Else
	oDirOri:Buffer:=space(50)
	oDirOri:cText:=space(50)
	oDirDes:Buffer:=space(50)
	oDirDes:cText:=space(50)
	oDirExec:Buffer:=space(50)
	oDirExec:cText:=space(50)
	oRedeCns:Buffer:=space(10)
	oRedeCns:cText:=space(10)
	oLojaCns:Buffer:=space(10)
	oLojaCns:cText:=space(10)
	oCtrCns:Buffer:=space(10)
	oCtrCns:cText:=space(10)
	
	oDirOri:Disable()
	oDirDes:Disable()
	oDirExec:Disable()
	oRedeCns:Disable()
	oLojaCns:Disable()
	oCtrCns:Disable()
EndIf
oDirOri:Refresh()
oDirDes:Refresh()
oDirExec:Refresh()
oRedeCns:Refresh()
oLojaCns:Refresh()
oCtrCns:Refresh()
Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SrvChlDir ³ Autor ³ Claudia Cabral        ³ Data ³20/11/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cheque-pre - Verifica a existencia do diretorio             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SrvChkDir(cdir)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cdir  - Diretorio                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function SrvChkDir(cdir,lRoot)
If Right(Alltrim(cdir),1) <> "\"
	cDir := Padr(Alltrim(cdir) + "\" ,len(cdir))
Endif
Return LjDirect(cDir)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M5A100Pos ³ Autor ³ Sergio Silveira       ³ Data ³24/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Posiciona na estacao de trabalho atual                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ M5A100Pos()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCodEst  - Codigo da Estacao                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M5A100Pos() 
   
LOCAL nRecOri   := SLG->( Recno() ) 
LOCAL nOrderOri := SLG->( IndexOrd() ) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona na estacao atual                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SLG->( dbSetOrder( 2 ) ) 
If !SLG->( MsSeek( PadR( GetComputerName(), FieldDic("LG_ESTACAO",SD_FSIZE,"SLG") ) ) )  
	Aviso( "Atencao !", "Nao foi possivel posicionar na estacao '" + AllTrim( GetComputerName() ) + "' pois a mesma nao esta cadastrada !", {"Ok"}, 2 )  
	SLG->( dbGoto( nRecOri ) ) 	       
EndIf 

SLG->( dbSetOrder( nOrderOri ) ) 

Return(.T.)                      

