//Realizado ajuste de performace na rotina CTBXATU, função AtuFlgCmp no momento de reprocessar os saldos compostos

#INCLUDE "FileIO.CH"
#INCLUDE "PROTHEUS.CH"                                              
#INCLUDE "CTBXATU.CH"  
   
#DEFINE D_PRELAN	"9"

Static lBlind		:= IsBlind() 
Static lAS400	 	:= TcSrvType() == "AS/400"
Static lFWCodFil 	:= FindFunction("FWCodFil")
Static lCTxTABORI	:= Nil
Static lCTxRECORI 	:= Nil
Static lCTxRECDES 	:= Nil
Static lCTKRECCV3	:= Nil
Static lCTKRECDES	:= .F.

Static __cRetClean	:= "1"
Static __cCleanLA	:= Nil
Static __lClrFlag	:= ExistBlock( 'CTBCLRFLG' )
Static __cArqFlags	:= ""
Static __IsCtbJob	:= IIf( FindFunction( "IsCtbJob" ) , IsCtbJob() , .F. )
Static __lConOutR	:= FindFunction( "CONOUTR" 	  )
Static __lAgruSld	:= FindFunction( "CtAgrupSld" )
Static __CtbSerialI	:= FindFunction( "CtbSerialI" )
Static __nCTGRUPN	
Static __cCTGRUPF	
Static __Ct105CT2	// Ponto de entrada complementar CT2
Static __Ct105Sld	// Ponto de entrada que indica se atualiza saldos
Static __lExibeProc := Nil
Static _lDefTopCTB	:= IfDefTopCTB()
Static _lCtbGrv
Static _lGrvCT7
Static _lGrvCT3
Static _lGrvCT4
Static _lGrvCTI
Static _lCTBSEQDIA

Static _lAtSldCT7	:= .T.
Static _lAtSldCT3	:= .T.
Static _lAtSldCT4	:= .T.
Static _lAtSldCTI	:= .T.
Static _lAtSldBase  := .T.
Static _lReproc		
Static _lCTB150		:= .F.
Static _lCTB185		:= .F.
Static _lCTB153		:= .F.
Static _lFKInUse	:= .F.
Static _lCtbLanc

Static _cTipoDB		
Static _cSrvType	
Static _lOracle		
Static _lPostgres	
Static _lDB2		
Static _lInformix	
Static _lPostgres	

Static cDbsExt		:= GetDBExtension()
Static cIndExt		:= OrdBagExt()
Static nQtdEntid 				//Quantidade de entidades
Static _lCtbIsCube  := FindFunction("CtbIsCube")
Static oConjCubos
Static __lMoedFat	:= Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTBGrava  ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava dados da MSGETDB para CT2 - CTBA102 / CTBA105        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CTBGrava(nOpc,dDataLanc,cLote,cSubLote,cDoc,lAglut,cSequenc,³±±
±±³          ³lCusto,lItem,lCLVL,nTotInf,cProg)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Opcao do Menu (Inclusao)                           ³±±
±±³          ³ ExpD1 = Data do Lancamento                                 ³±±
±±³          ³ ExpC1 = Numero do Lote                                     ³±±
±±³          ³ ExpC2 = Numero do documento                                ³±±
±±³          ³ ExpL1 = Aglutina?                                          ³±±
±±³          ³ ExpC3 = Sequenciador                                       ³±±
±±³          ³ ExpL2 = Grava C.custo?                                     ³±±
±±³          ³ ExpL3 = Grava Item?                                        ³±±
±±³          ³ ExpL4 = Grava Classe de valor?                             ³±±
±±³          ³ ExpN2 = Valor Tota Informado                               ³±±
±±³          ³ ExpC4 = Nome do programa que chamou a funcao               ³±±
±±³          ³ ExpC5 = Indica o tipo de gravacao do pre-lancamento        ³±±
±±³          ³ dReproc = Parametro que indica que lancamentos nao atualiza³±±
±±³          ³           saldos e apos gravacao executa reprocessamento   ³±±
±±³          ³ cEmpOri                                                    ³±±
±±³          ³ cFilOri                                                    ³±±
±±³          ³ aFlagCTB                                                   ³±±
±±³          ³ cCTKxCT2                                                   ³±±
±±³          ³ aTpSaldo = Array para armazenar os tipos de saldos gerados ³±±
±±³          ³            no lancamento contabil                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Manutenção³ Renato - 06/12/2007                                        ³±±
±±³          ³        Foi movido o controle de semaforo para a ctbgrava p/³±±
±±³          ³        garantir que a rotina passe pelo desbloqueio do     ³±±
±±³          ³        semaforo                                            ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBGrava(nOpc,dDatalanc,cLote,cSubLote,cDoc,lAglut,cSequenc,lCusto,lItem,lCLVL,nTotInf,cProg,cPreLcto,dReproc,cEmpOri,cFilOri,aFlagCTB,aCTKxCT2,aTpSaldo,cModoClr,aSeqDiario,lMltSld,cSeqCorr,lSimula,cTabCTK,cTabCT2,;
					cHistLote,cMoedDoc,cCritDoc,dDatTaxDoc,cTipSldDoc,cLivDia,cNroDia)
Local lRet 		:= .T.
Local cSemaforo	:= 'ON' // controle do semaforo - OFF(bloqueia os outros processos)
Local lTemACTK		:= .F.
Local bCodeProc

DEFAULT cProg 		:= Alltrim( FunName() )
DEFAULT cModoClr	:= Alltrim( GetNewPar( "MV_CTBAPLA" , "1" ))	//"1"=Inativo,"2"=Pergunta,"3"=Automatico c/Alertas,"4"=Automático sem alertas
DEFAULT cSeqCorr  	:= ""
DEFAULT aFlagCTB 	:= {}
DEFAULT aCTKxCT2	:= {} 
DEFAULT aSeqDiario	:= {}
DEFAULT lMltSld		:= .F.

Default lSimula		:= .F.
Default cTabCTK		:= "CTK"
Default cTabCT2		:= "CT2"

Default cHistLote	:= ""
Default cMoedDoc	:= ""
Default cCritDoc	:= ""
Default dDatTaxDoc	:= STOD("") 
Default cTipSldDoc	:= ""
Default cLivDia		:= ""
Default cNroDia		:= ""
lTemACTK 			:= Len(aCTKxCT2) > 0

// em caso da rotina determinar que deve ser um pre-lancamento
// mas o parametro MV_PRELAN estiver como N, nao vai gravar lancamento
If cPreLcto == "S" .And. Upper(AllTrim(GetMV("MV_PRELAN", .T., "N"))) == "N"
	Return .F.
EndIf

CtbInVStatic(lTemACTK,lSimula,cTabCTK,cTabCT2)    //inicializa as variaveis Static utilizadas neste fonte

CtbIniSemaforo(@cSemaforo, cProg)  //inicializa semaforo de processamento do SIGACTB-variavel por referencia 

// executa o processamento de gravação do registro do CTB
bCodeProc := AuxCtbGrava(nOpc,dDatalanc,cLote,cSubLote,cDoc,lAglut,cSequenc,lCusto,lItem,lCLVL,nTotInf,cProg,cPreLcto,dReproc,cEmpOri,cFilOri,@aFlagCTB,@aCTKxCT2,@aTpSaldo,cModoClr,aSeqDiario,lMltSld,cSeqCorr,lSimula,cTabCTK,cTabCT2,;
						cHistLote,cMoedDoc,cCritDoc,dDatTaxDoc,cTipSldDoc,cLivDia,cNroDia)
If !lSimula
	lRet := If( __lExibeProc, Processa(bCodeProc), Eval(bCodeProc) )
EndIf

CtbFimSemaforo(cSemaforo, cProg)  //finaliza semaforo de processamento do SIGACTB

// se utilizar controle de flags do ctb --> pergunta se visualiza o log dos flags
CtbLogFlag(cModoClr)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBXATU   ºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inicializa as variaveis Static utilizadas no fonte          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CtbInVStatic(lTemACTK,lSimula,cTabCTK,cTabCT2)

Local cProcExec := SuperGetMV("MV_CTBSALD",.F.,"2")
Local cCTB150   := IIf(FindFunction("GetSPName"), GetSPName("CTB150","04"), "CTB150")
Local cCTB153   := IIf(FindFunction("GetSPName"), IIf(cProcExec ="2",GetSPName("CTB153","06"),GetSPName("CTB153","04")), "CTB153")
Local cCTB185   := IIf(FindFunction("GetSPName"), GetSPName("CTB185","06"), "CTB185")
Local lVldSld   := ExistBlock("CTBVldSld")
Local lRetSld   := .F.

DEFAULT lTemACTK := .F.
Default lSimula		:= .F.
Default cTabCTK		:= "CTK"
Default cTabCT2		:= "CT2"

If __lExibeProc == Nil
	__lExibeProc := GetNewpar( "MV_CTEXBPC" , .T. ) 
EndIf

If __lConOutR == Nil
	__lConOutR := FindFunction( "CONOUTR" )
EndIf

_lCtbGrv 	:= ExistBlock("CTBGRV")
_lGrvCT7	:= ExistBlock("GRVCT7")
_lGrvCT3	:= ExistBlock("GRVCT3")
_lGrvCT4	:= ExistBlock("GRVCT4")
_lGrvCTI	:= ExistBlock("GRVCTI")
_lCTBSEQDIA := ExistBlock("CTBSEQDIA")

If (__Ct105CT2 == Nil)
	__Ct105CT2 := ExistBlock("CT105CT2")
EndIf

If (__Ct105Sld == Nil) 
	If __Ct105CT2 
		__Ct105Sld := ExistBlock("CT105SLD")
	Else  
		__Ct105Sld := .F.
	EndIf 
EndIf

//Caso exista algum ponto de entrada de atualizacao de saldos, verificar se deve ou nao atualizar os saldos.
If _lGrvCT7 .And. !lSimula
	_lAtSldCT7	:= ExecBlock("GRVCT7",.F.,.F.)
EndIf

If _lGrvCT3 .And. !lSimula
	_lAtSldCT3	:= ExecBlock("GRVCT3",.F.,.F.)
EndIf

If _lGrvCT4 .And. !lSimula
	_lAtSldCT4	:= ExecBlock("GRVCT4",.F.,.F.)
EndIf

If _lGrvCTI .And. !lSimula
	_lAtSldCTI	:= ExecBlock("GRVCTI",.F.,.F.)
EndIf
   
//Verifica se os saldos basicos serao atualizados no momento da gravacao do lancamento
//contabil ou se sera gravado via rotina de atualizacao de saldos compostos(CTBA360).
_lAtSldBase	:= IIf(GetMv("MV_ATUSAL")== "S",.T.,.F.)

If _lAtSldBase .and. lVldSld 
	lRetSld := ExecBlock("CTBVldSld",.F.,.F., {_lAtSldCT7, _lAtSldCT3, _lAtSldCT4, _lAtSldCTI})
	If lRetSld
		_lAtSldBase := .F.
	EndIf
EndIf

//A variavel _lReproc, sera utilizada na gravacao de saldos. Caso nao seja para atualizar
//os saldos no momento da grav. dos lanc. contab., ira atualizar o saldo somente da DATA. 
//Analogo ao Reprocessamento.
_lReproc		:= IIf(_lAtSldBase,.F.,.T.)

If ( lCTxTABORI == Nil ) .Or. ( lCTxRECORI == Nil ) .Or. ( lCTxRECDES == Nil ) .Or. ( lCTKRECCV3 == Nil )
	// Funcao que verifica se existe configuracao para Rastreamento Automatico
	RastAutom()
EndIf

If _lDefTopCTB
	lCTKRECDES 		:= lTemACTK .And. CTK->(FieldPos("CTK_RECDES") > 0) .and. !lAs400	///NAO EXECUTA EM AS/400
Else
	lCTKRECDES 		:= .F.
EndIf

If _lDefTopCTB 
	_lCTB150		:= ExistProc(cCTB150,VerIDProc()) .And. _lAtSldBase .And. cProcExec == "1"
	_lCTB185		:= ExistProc(cCTB185,VerIDProc3()) .And. _lAtSldBase .And. cProcExec == "2"
	_lCTB153		:= (_lCTB150 .OR. _lCTB185) .And. ExistProc(cCTB153,VerIDProc2()) .and. _lAtSldBase
	_lFKInUse 		:= FkInUse() // se a integridade estiver ligada
EndIf

If __cCTGRUPF == Nil
	__cCTGRUPF	:= UPPER(ALLTRIM(GetNewPar("MV_CTGRUPF","*")))
EndIf

If __nCTGRUPN == Nil
	__nCTGRUPN := GetNewPar("MV_CTGRUPN",6)
EndIf

If (_lCtbLanc == Nil)		//CTBA101
	_lCtbLanc := ExistBlock("CTBLANC")
EndIf

//carrega as variaveis Static
#IFDEF TOP
	_cTipoDB	:= Alltrim(Upper(TCGetDB()))
	_cSrvType := Alltrim(Upper(TCSrvType()))
#Else
	_cTipoDB	:= ""
	_cSrvType := Alltrim(Upper(TCSrvType()))
#EndIf		
_lOracle	:= "ORACLE"   $ _cTipoDB
_lPostgres 	:= "POSTGRES" $ _cTipoDB
_lDB2		:= "DB2"      $ _cTipoDB
_lInformix 	:= "INFORMIX"   $ _cTipoDB

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBXATU   ºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inicializa semaforo de processamento CTB                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbIniSemaforo(cSemaforo,cProg)

// controle de semaforo do CTB, para gravações simultaneas
If __CtbSerialI	.And.  Alltrim( cProg ) <> "ATFA371" .And. !__IsCtbJob

	// se vier de integração com alguma rotina off-line, forço para que o flag do semaforo vire OFF
	// assim entrará no controle de semaforo, caso os outros falhem
	If ( Alltrim( cProg ) $ "CTBANFE,CTBANFS,CTBAFIN,FINA370,CTBAATF,ATFA370,MATA330,ATFA371" )
		cSemaforo	:= 'OFF'
	EndIf

	If __lConOutR
		ConOutR( STR0001 + ' - CTBSerialI' ) // "CTBGRAVA | Incializando a Serialização de processos."
	EndIf
	
	While ! CTBSerialI( "CTBPROC", cSemaforo)
		If __lConOutR
			ConOutR( STR0002 ) // "CTBGRAVA | Aguarde... Efetuando a tentativa de criação do Semaforo"
		EndIf        
	EndDo

	If __lConOutR
		ConOutR( STR0003 + ' - CTBSerialI' ) // "CTBGRAVA | Fim da inicialização da Serialização."
	EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBXATU   ºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Finaliza semaforo de processamento CTB                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbFimSemaforo(cSemaforo, cProg)

If __CtbSerialI	.And.  Alltrim( cProg ) <> "ATFA371" .And. !__IsCtbJob
	If __lConOutR
		ConOutR( STR0001 + ' - CTBSerialF' )  //"CTBGRAVA | Incializando a Serialização de processos."
	EndIf
   
	If ! CTBSerialF( "CTBPROC", cSemaforo )
		If __lConOutR
			ConOutR( STR0004 )  //"CTBGRAVA | Erro na liberação dos processos simultaneos."
		EndIf

		FreeUsedCode()  //libera codigos ainda travados
	EndIf
	
	If __lConOutR
		ConOutR( STR0003 + ' - CTBSerialF' )  //"CTBGRAVA | Fim da inicialização da Serialização."
	EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBXATU   ºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Pergunta se exibe o log dos flags de contabilização         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbLogFlag(cModoClr)

If ! Empty( __cArqFlags ) .AND. ! lBlind .and. cModoClr $ "23"	//"1"=Inativo,"2"=Pergunta,"3"=Automatico c/Alertas,"4"=Automático sem alertas
	If MsgYesNo( STR0005 , STR0006 )//"Visualizar Log dos Flags de Contabilização ?"#"Lançamento de Integração. - Exclusão efetuada."
		CTBShowFLG( __cArqFlags )
	EndIf
EndIf

Return

//--------------------------------------//
//funcoes Staticas usadas AuxCtbGrava   //
//--------------------------------------//

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbNumLoteºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Numero de Lote para operacoes inclusao/estorno/copia        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbNumLote(nOpc,dDataLanc,cLote,cSubLote,cDoc,CTF_LOCK,lSimula,cTabCTK,cTabCT2)
Local nIndCT2 := CT2->(IndexOrd())
Local nRecCT2 := CT2->(Recno())
Local cFilCT2 
Local cChaveCT2	:= ""

Default lSimula	:= .F.
Default cTabCTK	:= "CTK"
Default cTabCT2	:= "CT2"
				                                                                              		
If nOpc == 3 .or. nOpc == 6	.or. nOpc == 7		//// inclusao ou estorno ou copia
	dbSelectArea("CT2")
	If lSimula
		dbSelectArea("SIX")
		dbSetOrder(1)		//INDICE+ORDEM
		dbGoTop()
		If SIX->(dbSeek("CT21"))
			cChaveCT2 := AllTrim(SIX->CHAVE)
			IndRegua("CT2", cTabCT2, cChaveCT2, , , )
		EndIf
	Else
		dbSetOrder(1)
	EndIf
	cFilCT2 := xFilial("CT2")
	If dbSeek(cFilCT2+DtoS(dDataLanc)+cLote+cSubLote+cDoc)
		CtbDestrava(dDataLanc,cLote,cSubLote,cDoc,@CTF_LOCK,lSimula,cTabCTK,cTabCT2)			

		Do While !ProxDoc(dDataLanc,cLote,cSubLote,@cDoc,@CTF_LOCK,lSimula,cTabCTK,cTabCT2)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso o N§ do Doc estourou, incrementa o lote         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cLote := SOMA1(cLote)
			DbSelectArea("SX5")
			MsSeek(xFilial("SX5")+"09"+If(cModulo=="CTB","CON",cModulo))
			RecLock("SX5")
			SX5->X5_DESCRI := Substr(cLote,3,4)
			MsUnlock()
		Enddo
	EndIf				

	CT2->(dbSetOrder(nIndCT2))
	CT2->(MsGoTo(nRecCT2))
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbProc153ºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Executa a procedure CTB153 que cria arquivo de trabalho no  º±±
±±º          ³banco com o lancamento atual no caso de alteração/exclusao  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbProc153(nOpc, dDatalanc, cLote, cSubLote, cDoc)
Local lTrbProc := .T.
Local aResult  := {}
Local cProcExec := SuperGetMV("MV_CTBSALD",.F.,"2")
Local cCTB153   := IIf(FindFunction("GetSPName"), IIf(cProcExec ="2",GetSPName("CTB153","06"),GetSPName("CTB153","04")), "CTB153")

If _lDefTopCTB
	// grava em tabela temporaria no bancco o registro a alterar/excluir
	If (nOpc = 4 .or. nOpc = 5) .And. _lCTB153
			aResult := TCSPEXEC( xProcedures(cCTB153), cFilAnt, Dtos(dDatalanc),cLote, cSubLote, cDoc)
			If Empty(aResult)
	  			MsgAlert(STR0007+cCTB153)  //"Falha na chamada do processo - Gravacao de Saldos - Stored Procedure CTB153"
   	   			lTRBProc := .F.
			EndIf
	EndIf
EndIf

Return(lTrbProc)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbProc150ºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Executa a procedure CTB150 que atualiza os saldos nas tab.  º±±
±±º          ³ CT7/CT3/CT4/CTI                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbProc150(cLote,cSublote,cDoc,dDatalanc,nOpcProc,cMoeda, cLinha,lDeletado)
Local aResult := {}
Local cFilAux := IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL )
Local nSoma  		:= GetMv("MV_SOMA")
Local cCTB150   := IIf(FindFunction("GetSPName"), GetSPName("CTB150","04"), "CTB150")

If ! __IsCtbJob
	aResult := TCSPEXEC( xProcedures(cCTB150), cFilAux, cLote, cSublote,;
 				          cDoc, Dtos(dDatalanc), StrZero(nOpcProc,1), StrZero(nSoma,1), cLinha, cMoeda,;
 				          IIf(lDeletado,'1','0'), If(_lFKInUse, '1' , '0' ))

   	If Empty(aResult)
		MsgAlert(STR0007+cCTB150) //"Falha na chamada do processo - Gravacao de Saldos - Stored Procedure CTB150"
	EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbProc185ºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Executa a procedure CTB185 que atualiza os saldos nas tab.  º±±
±±º          ³ CT7/CT3/CT4/CTI                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbProc185(cLote,cSublote,cDoc,dDatalanc,nOpcProc)
Local aResult := {}
Local cFilAux := IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL )
Local nLenAtivDe := Len(CT2->CT2_ATIVDE) 
Local cCTB185    := IIf(FindFunction("GetSPName"), GetSPName("CTB185","06"), "CTB185")

If ! __IsCtbJob
	aResult := TCSPEXEC( xProcedures(cCTB185), cFilAux, Dtos(dDatalanc),  cLote, cSublote, cDoc, ;
 				          StrZero(nOpcProc,1), StrZero(ThreadID(),nLenAtivDe), If(_lFKInUse, '1' , '0' ))  
 				          
   	If Empty(aResult)
		MsgAlert(STR0007+cCTB185) //"Falha na chamada do processo - Gravacao de Saldos - Stored Procedure CTB150"
	EndIf
EndIf


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbAgluSldºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna se aglutina saldo                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbAgluSld(lAgruSld,cProg)
dbSelectArea("TMP") 
If lAgruSld				/// Se tem a funcao da aglutinação
	If __cCTGRUPF == "*"			/// Se MV_CTGRUPF igual * 
		lAgruSld := .T.						//Todos programas aglutinam
	ElseIf Empty(__cCTGRUPF)		/// Se MV_CTGRUPF estiver vazio
		lAgruSld := .F.						// Nenhum programa aglutina
	ElseIf cProg$__cCTGRUPF			/// Caso contrario, se o programa atual estiver no parâmetro 
		lAgruSld := .F.						// Se estiver indicado aglutina.
	EndIf
	If lAgruSld 		/// Se aglutina em memoria antes de atualizar os saldos.
		lAgruSld := TMP->(RecCount()) >= __nCTGRUPN 	/// Se a quantidade de linhas do DOC for maior que o parametro.
	EndIf
EndIf
Return(lAgruSld)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbCTFLinhºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava CTF com linha passada como parametro                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbCTFLinh(dDataLanc, cLote, cSubLote, cDoc,cCTFLINHA)

dbSelectArea("CTF")                    

If dbSeek(xFilial("CTF")+Dtos(dDataLanc)+cLote+cSubLote+cDoc)
	RecLock("CTF",.F.)
Else
	RecLock("CTF",.T.)
	Replace CTF_FILIAL 	With xFilial("CTF")
	Replace CTF_LOTE	With cLote
	Replace CTF_SBLOTE	With cSubLote
	Replace CTF_DOC		With cDoc
	Replace CTF_DATA	With dDataLanc
EndIf		
Replace CTF_LINHA With cCTFLINHA

CTF->(MsUnlock())

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbDsTrvCTF ºAutor  ³Microsiga         º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Destrava CTF e alimenta variavel CTF_LOCK com recno da tab. º±±
±±º          ³CTF                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbDsTrvCTF(dDataLanc,cLote,cSubLote,cDoc,CTF_LOCK)
Local cAliasAnt := Alias()

dbSelectArea("CTF")                    
dbSeek(xFilial("CTF")+Dtos(dDataLanc)+cLote+cSubLote+cDoc)
CTF_LOCK := CTF->(Recno())
CtbDestrava(dDataLanc,cLote,cSubLote,cDoc,@CTF_LOCK)			
dbSelectArea(cAliasAnt)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbExcLTmpºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Excluir linhas deletadas no temporario do CT2               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbExcLTmp()
// Força a exclusão das linhas deletadas no temporario no CT2
// Quando utiliza-se a rotina automatica, o mesmo exclui os registros com recno e recria sem os mesmo
SET DELETE OFF

TMP->( dbGotop() )
While ! TMP->( Eof() )

	If TMP->CT2_RECNO > 0 .and. TMP->( deleted() )
		CT2->( MsGoTo( TMP->CT2_RECNO ) )
		
		If CT2->( Recno() ) > 0
			CtbDelCT2()	//// E DA MESMA EMPRESA/FILIAL (CASO CONSOLIDADA)
		EndIf
	EndIf
	
	TMP->( dbSkip() )
ENDDO

SET DELETE ON

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbPosiCT2ºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Posiciona na tabela CT2 no registro relativo a gravado no   º±±
±±º          ³temporario no caso de alteracao / exclusao                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbPosiCT2(nOpc,lSimula,cTabCTK,cTabCT2)

Local nOpcAlt

Default lSimula	:= .F.
Default cTabCTK	:= "CTK"
Default cTabCT2	:= "CT2"

dbSelectArea("CT2")
If lSimula
	dbSelectArea("SIX")
	dbSetOrder(1)		//INDICE+ORDEM
	dbGoTop()
	If SIX->(dbSeek("CT21"))
		cChaveCTK := AllTrim(SIX->CHAVE)							
		IndRegua("CT2", cTabCT2, cChaveCTK, , , )
	EndIf
	dbSelectArea("CT2")
Else
	dbSetOrder(1)
EndIf

If TMP->CT2_FLAG
	nOpcAlt := 5
	If nOpc != 3					// Alteracao / Exclusao
		MsGoto(TMP->CT2_RECNO)		// Posiciono no RECNO ja gravado 
	EndIf	
Else	
	If TMP->CT2_RECNO = 0 			// Se o recno estiver zerado eh uma nova linha
		nOpcAlt := 3 
	Else	
		nOpcAlt := nOpc
		MsGoto(TMP->CT2_RECNO)		// Posiciono no RECNO ja gravado 
	EndIf	
EndIf

Return(nOpcAlt)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbPesqCT2ºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Pesquisa com MsSeek na tabela CT2 com a chave composta p/   º±±
±±º          ³parametros informados                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbPesqCT2(dDataLanc,cLote,cSubLote,cDoc,cLinha,cTpSld,cEmpOri,cFilOri,cMoeda,lSimula,cTabCTK,cTabCT2)

Local cChave
Local lRetorno 	:= .F.

Default lSimula	:= .F.
Default cTabCTK	:= "CTK"
Default cTabCT2	:= "CT2"

/*
If _lDefTopCtb

		cQuery := " SELECT "
		cQuery += " R_E_C_N_O_ CT2_RECNO "
		cQuery += " FROM " + RetSqlName("CT2")+" CT2 "
		cQuery += " WHERE "
		cQuery += " CT2.D_E_L_E_T_ = ' ' "
		cQuery += " AND CT2_FILIAL = '"+xFilial("CT2")+"' "
		cQuery += " AND CT2_DATA = '"+Dtos(dDataLanc)+"' "
		cQuery += " AND CT2_LOTE = '"+cLote+"' "
		cQuery += " AND CT2_SBLOTE = '"+cSubLote+"' "
		cQuery += " AND CT2_DOC = '"+cDoc+"' "
		cQuery += " AND CT2_LINHA = '"+cLinha+"' "
		cQuery += " AND CT2_TPSALD = '"+cTpSld+"' "
		cQuery += " AND CT2_EMPORI = '"+cEmpOri+"' "
		cQuery += " AND CT2_FILORI = '"+cFilOri+"' "
		cQuery += " AND CT2_MOEDLC = '"+cMoeda+"' "
		
		cQuery := ChangeQuery(cQuery)		   

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"CT2_QRY",.T.,.F.)

		If CT2_QRY->(! Eof() )
			dbSelectArea("CT2")
			dbGoto( CT2_QRY->CT2_RECNO )
			lRetorno := .T.
		Else	
			lRetorno := .F.
		EndIf

		dbSelectArea("CT2_QRY")
		dbCloseArea()
	
		dbSelectArea("CT2")
		dbSetOrder(1)       

Else
*/			
	dbSelectArea("CT2")
	If lSimula
		dbSelectArea("SIX")
		dbSetOrder(1)		//INDICE+ORDEM
		dbGoTop()
		If SIX->(dbSeek("CT21"))
			cChaveCT2 := AllTrim(SIX->CHAVE)
			IndRegua("CT2", cTabCT2, cChaveCT2, , , )
		EndIf
	Else
		dbSetOrder(1)       
	EndIf      
	cChave	:= xFilial("CT2")+dtos(dDataLanc)+cLote+cSubLote+cDoc+cLinha+cTpSld+cEmpOri+cFilOri+cMoeda
	
	If  FindFunction( "CtPrcPesq" ) .And. CtPrcPesq()
		lRetorno := CtCT2Psq( dDataLanc, cLote, cSubLote, cDoc, cLinha, cTpSld, cEmpOri, cFilOri, cMoeda )
	Else
		//lRetorno := MsSeek(cChave)
		lRetorno := dbSeek(cChave) //alterado para dbSeek por conta de performance
	EndIf

/*EndIf*/
			
Return(lRetorno)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbVOtMoedºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna se o valor em outras moedas é positivo              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbVOtMoed(nMoedas)
// VerIficacao para identIficar se grava na moeda 01 com Valor 0.00
Local lOutrMoeda   := .F.
Local nContMoeda
For nContMoeda 	:= 2 To nMoedas			//comecao o for a partir da segunda moeda
	If ! TMP->CT2_FLAG
		lOutrMoeda := &( "TMP->CT2_VALR" + StrZero( nContMoeda, 2 )) > 0
    	If lOutrMoeda
    		Exit
    	EndIf
	EndIf
Next

Return(loutrMoeda)	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbGetValorºAutor  ³Microsiga          º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o valor do lancamento a moeda informada  (tmp)      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbGetValor(cMoeda, cEmpOri, cFilOri)
Local nValor

If !TMP->CT2_FLAG						////// SE NAO ESTIVER DELETADO NO TMP
	If cMoeda == '01'
		nValor	:= TMP->CT2_VALOR
		//Se estiver na empresa consolidadora, ira considerar os campos CT2_EMPORI e CT2_FILORI
		//da moeda 01. Caso inclua algum registro novo em outra moeda, ira gravar com o mesmo
		//conteudo da moeda 01. 			
		If !Empty(TMP->CT2_EMPORI) .And. !Empty(TMP->CT2_FILORI)							
			cEmpOri	:= TMP->CT2_EMPORI                            	
			cFilOri	:= TMP->CT2_FILORI
		EndIf
	Else
		nValor	:= &("TMP->CT2_VALR"+cMoeda)   								
	EndIf
Else								// Quando a linha for deletada -> garantir valor 0!!
	nValor 	:= 0
EndIf				

Return(nValor)		

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbGetVlAnt ºAutor  ³Microsiga         º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna valor anterior ( gravado CT2 ) conforme parametros  º±±
±±º          ³informados                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbGetVlAnt(dDataLanc,cLote,cSubLote,cDoc,cTpSldAnt,cEmpOri,cFilOri,cMoeda,lSimula,cTabCTK,cTabCT2)

Local nValorAnt := 0
Local cAliasAnt	:= Alias()
Local nOrderTMP	:= IndexOrd()
Local nRecnoAnt	:= Recno() 	
Local cChave 	:= ""			

Default lSimula	:= .F.
Default cTabCTK	:= "CTK"
Default cTabCT2	:= "CT2"

dbSelectArea("CT2")
If lSimula
	dbSelectArea("SIX")
	dbSetOrder(1)
	dbGoTop()
	If SIX->(dbSeek("CT21"))
		cChaveCT2 := AllTrim(SIX->CHAVE)
		IndRegua("CT2", cTabCT2, cChaveCT2, , , )
	EndIf
	dbSelectArea("CT2")
Else
	dbSetOrder(1)
EndIf
          
cChave	:= xFilial("CT2")+dtos(dDataLanc)+cLote+cSubLote+cDoc+TMP->CT2_LINHA+cTpSldAnt+cEmpOri+cFilOri+cMoeda	
If dbSeek(cChave)						// LOCALIZA O REGISTRO DO VALOR NA MOEDA CORRESPONDENTE (02,03,04,ETC)
	nValorAnt := CT2->CT2_VALOR
EndIf                    

dbSelectArea(cAliasAnt)
dbSetOrder(nOrderTMP)
MsGoto(nRecnoAnt)
			
Return(nValorAnt)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbArmSaldºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Armazena o saldo a ser atualizado no array aAtuSaldo para   º±±
±±º          ³alimentar as tabelas de saldos CT7/CT3/CT4/CTI              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CtbArmSald(	nOpc, nOpcAlt, aAtuSaldos, nContMoeda, cMoeda, lPodeExc,	;
							aTpSaldo, lAgruSld, lTrbProc, lAtuProc, cModoClr, dReproc,	;
							nValor, nValorAnt, lSimula, cTabCTK, cTabCT2)
Local lContinua 	:= .T.
Local aOutrEntid   	:= {} 
Local aEntid, aEntidAnt
Local nMoedas		:= __nQuantas

Default lSimula	:= .F.
Default cTabCTK	:= "CTK"
Default cTabCT2	:= "CT2"

If _lDefTopCtb .And. _lCTB150 .and. lTrbProc    // Se não é AS/400 - TOP - Mas tem procedure e montou TRB da procedure

	/// As Procedures atualizam as tabelas de saldo - CTC e CT6 são atualizados pelo padrao.
	If (nOpc == 4 .Or. nOpc == 5) .And. ;
		dReproc = Nil .And. ;
		TMP->CT2_RECNO <> 0 

		lPodeExc := CanDelCt2(nOpc,,cModoClr)
		
		aOutrEntid 	:= CtbOutrEnt(.F.,Nil,lSimula,cTabCTK,cTabCT2)
		aEntid 		:= aOutrEntid[1]
		aEntidAnt 	:= aOutrEntid[2]
		
		If lPodeExc .or. (nOpc == 4 .and. !TMP->CT2_FLAG)	/// SE ALTERACAO E NAO DELETADO
			//// SE FOR ALTERACAO/EXCLUSAO E NAO FOR REPROCESSAMENTO E O REGISTRO JA EXISTIA NO CT2
			//// RETIRA O VALOR DAS TABELAS DE SALDOS
			//Bloco 3
			CtbAtuSld(lAgruSld,aAtuSaldos,"-",cMoeda,nOpcAlt,nValor,nValorAnt,CT2->CT2_DTLP/*dLucrPerda*/,nOpc,aEntid,aEntidAnt )

			lAtuProc	:= 	lAtuProc .Or. _lAtSldCT3 .Or. _lAtSldCT4 .Or. _lAtSldCT7 .Or. _lAtSldCTI
			_lAtSldCT7 	:= .F.	/// Chama funcoes de saldo, saldos pelas procedures
			_lAtSldCT3 	:= .F.	/// Chama funcoes de saldo, saldos pelas procedures
			_lAtSldCT4 	:= .F.	/// Chama funcoes de saldo, saldos pelas procedures
			_lAtSldCTI 	:= .F.	/// Chama funcoes de saldo, saldos pelas procedures
		Else
			nContMoeda 	:= nMoedas+1
			lContinua := .F. //Exit
		EndIf
	EndIf	

	// Gravacao dos Saldos de Entidades
	If lContinua .And. ;
		(nOpc == 3 .Or. nOpc == 4 .Or. nOpc == 6 .Or. nOpc == 7 ) .And. ;
		dReproc = Nil     

		aOutrEntid 	:= CtbOutrEnt(.F.,Nil,lSimula,cTabCTK,cTabCT2)
		aEntid 		:= aOutrEntid[1]
		aEntidAnt 	:= aOutrEntid[2]

		/// SE FOR INCLUSAO/ALTERACAO E NAO FOR REPROCESSAMENTO
		/// GRAVA O VALOR NAS TABELAS DE SALDOS
		//Bloco 4
		CtbAtuSld(lAgruSld,aAtuSaldos,"+",cMoeda,nOpcAlt,nValor,nValorAnt,TMP->CT2_DTLP/*dLucrPerda*/,nOpc,aEntid,aEntidAnt)						
		
		lAtuProc   := lAtuProc .Or. (_lAtSldCT3 .Or. _lAtSldCT4 .Or. _lAtSldCT7 .Or. _lAtSldCTI)
		_lAtSldCT7 := .F.	/// Chama funcoes de saldo, saldos pelas procedures
		_lAtSldCT3 := .F.	/// Chama funcoes de saldo, saldos pelas procedures
		_lAtSldCT4 := .F.	/// Chama funcoes de saldo, saldos pelas procedures
		_lAtSldCTI := .F.	/// Chama funcoes de saldo, saldos pelas procedures
	EndIf

	//	Se receber o array para os tipos de saldo e for uma Inclusao, armazenar os tipos de saldo a 
	//	serem reprocessados
	If lContinua
		CtbAdTpSld(nOpc, aTpSaldo)
	EndIf

Else

	If (nOpc == 4 .Or. nOpc == 5) .And. ; 
		dReproc = Nil .And. ;
		TMP->CT2_RECNO <> 0  .And.;
	    !(nOpc	== 4 .and. nValor == 0 .And. nValorAnt	== 0)

		lPodeExc := CanDelCt2(nOpc,,cModoClr)
		
		If TMP->CT2_DC == '4' .And. nOpc == 5 .And.  __cRetClean == "3"  // Se for continuação de histórico e o usuário cancelou a exclusão
			lPodeExc:= .F.
		EndIf
			
		If lPodeExc .or. (nOpc == 4 .and. !TMP->CT2_FLAG)	/// SE ALTERACAO E NAO DELETADO

			aOutrEntid 	:= CtbOutrEnt(.F.,Nil,lSimula,cTabCTK,cTabCT2)
			aEntid 		:= aOutrEntid[1]
			aEntidAnt 	:= aOutrEntid[2]
		
			//// SE FOR ALTERACAO/EXCLUSAO E NAO FOR REPROCESSAMENTO E O REGISTRO JA EXISTIA NO CT2
			//// RETIRA O VALOR DAS TABELAS DE SALDOS
			//Bloco 1
			CtbAtuSld(lAgruSld,aAtuSaldos,"-",cMoeda,nOpcAlt,nValor,nValorAnt,CT2->CT2_DTLP/*dLucrPerda*/,nOpc,aEntid,aEntidAnt )
			// Carrega array para atualizacao de saldos fora da transacao
		Else
			nContMoeda := nMoedas+1 //forca saida do for...next
			lContinua := .F.  // Exit //forca saida do for...next
		EndIf

	EndIf	

	// Gravacao dos Saldos de Entidades
	If lContinua .And. ;
		(nOpc == 3 .Or. nOpc == 4 .Or. nOpc == 6 .Or. nOpc == 7 ) .And. ;
		dReproc = Nil   .And.;
		!(nOpc	== 4 .and. nValor == 0 .And. nValorAnt	== 0)
	    //Se eh alteracao e os valores anteriores e atual sao ZERO, nao tem nada para atualiza

		aOutrEntid 	:= CtbOutrEnt(.F.,Nil,lSimula,cTabCTK,cTabCT2)
		aEntid 		:= aOutrEntid[1]
		aEntidAnt 	:= aOutrEntid[2]
	    
		/// SE FOR INCLUSAO/ALTERACAO E NAO FOR REPROCESSAMENTO
		/// GRAVA O VALOR NAS TABELAS DE SALDOS
		//Bloco 2
		CtbAtuSld(lAgruSld,aAtuSaldos,"+",cMoeda,nOpcAlt,nValor,nValorAnt,TMP->CT2_DTLP/*dLucrPerda*/,nOpc,aEntid,aEntidAnt )						
	EndIf
	
	If lContinua //	Se receber array p/tipos de saldo for uma Inclusao, armazenar tipos de saldo a serem reprocessados
		CtbAdTpSld(nOpc, aTpSaldo)
	EndIf

EndIf

Return(lContinua)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbAtuSld ºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Armazena o saldo a ser atualizado no array aAtuSaldo para   º±±
±±º          ³alimentar as tabelas de saldos CT7/CT3/CT4/CTI              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbAtuSld(lAgruSld,aAtuSaldos,cSinal,cMoeda,nOpcAlt,nValor,nValorAnt,dLucrPerda,nOpc,aEntid,aEntidAnt )
//CtbInVStatic()
// Carrega array para atualizacao de saldos fora da transacao 
Local aSaldos	:= {}

If __lMoedFat == Nil
	__lMoedFat := CT2->(FieldPos("CT2_MOEFDB")) > 0 .And. CT2->(FieldPos("CT2_MOEFCR")) > 0
EndIf

aSaldos := {cSinal,,,,,TMP->CT2_DC,;
			cMoeda,TMP->CT2_DEBITO,TMP->CT2_CREDIT,;
			TMP->CT2_CCD,TMP->CT2_CCC,TMP->CT2_ITEMD,TMP->CT2_ITEMC,;
			TMP->CT2_CLVLDB,TMP->CT2_CLVLCR,nValor,TMP->CT2_TPSALD,;
			nOpcAlt,CT2->CT2_DEBITO,CT2->CT2_CREDIT,CT2->CT2_CCD,CT2->CT2_CCC,;
			CT2->CT2_ITEMD,CT2->CT2_ITEMC,CT2->CT2_CLVLDB,CT2->CT2_CLVLCR,;
			nValorAnt,CT2->CT2_DC,CT2->CT2_TPSALD,cMoeda,;
			,,,,,,dLucrPerda,TMP->CT2_FLAG,nOpc,TMP->CT2_LINHA,aEntid,aEntidAnt}

If __lMoedFat
	Aadd(aSaldos,TMP->CT2_MOEFDB)
	Aadd(aSaldos,CT2->CT2_MOEFDB)
	Aadd(aSaldos,TMP->CT2_MOEFCR)
	Aadd(aSaldos,CT2->CT2_MOEFCR)
Else
	Aadd(aSaldos," ")
	Aadd(aSaldos," ")
	Aadd(aSaldos," ")
	Aadd(aSaldos," ")
Endif

If _lAtSldBase
If !lAgruSld .OR. _lCTB150
	aAdd(aAtuSaldos,Aclone(aSaldos))
Else
	CtAgrupSld(@aAtuSaldos,{ Aclone(aSaldos)})		///Soma chaves iguais no array de entidades /reduz quant. de atualizacoes de saldos
EndIf
EndIf
aSaldos := Asize(aSaldos,0)
aSaldos := Nil
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbAdTpSldºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Adiciona o tipo de saldo digitado na tabela TMP no array    º±±
±±º          ³aTpSaldo                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbAdTpSld(nOpc, aTpSaldo)

If aTpSaldo <> Nil .And. nOpc == 3 .And. !Empty(TMP->CT2_TPSALD)
	If Ascan( aTpSaldo,TMP->CT2_TPSALD ) == 0
		Aadd( aTpSaldo,TMP->CT2_TPSALD )
	EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbDelSqLcºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exclui a sequencia de lancamento conforme parametros infor- º±±
±±º          ³mados                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbDelSqLc(cTpSld,cMoedaDel,nContMoeda,aRecTmp,dDatalanc,cLote,cSubLote,cDoc,cLinha,cSeqLan01,cEmpOri,cFilOri,cSeqHis01,cTpLan01)
Local nMoedas		:= __nQuantas

If CtbPesqCT2(dDataLanc,cLote,cSubLote,cDoc,cLinha,cTpSld,TMP->CT2_EMPORI,TMP->CT2_FILORI,cMoeda)
	// SE ENCONTROU O REGISTRO NA MOEDA INDICADA (FOR)
	cEmpOri		:= TMP->CT2_EMPORI
	cFilOri		:= TMP->CT2_FILORI				
	cSeqLan01	:= CT2->CT2_SEQLAN				
	cSeqHis01	:= CT2->CT2_SEQHIS
	cTpLan01	:= CT2->CT2_DC

	/* Exclui os lancamentos complementares */
	If FindFunction("CTBLCUSO") .And. CTBLCUso()
		CTBLCDelLC(CT2->(Recno()),.T.)
	EndIf

	CtbExclCT2(aRecTmp)
	
EndIf

cMoedaDel	:= Left(cMoedaDel,nContMoeda-1)+"1"+Right(cMoedaDel,ABS(Len(cMoedaDel)-(nContMoeda)))

//Se esta for a a ultima moeda. // SO DELETA AS CONTINUACOES SE ERA REGISTRO DE LANCAMENTO (123)				      	         
If cTpLan01 <> "4" .and. cMoeda = StrZero(nMoedas,2) .And. At("2",cMoedaDel) <= 0
	CtbDElseqL(aRecTmp,dDatalanc,cLote,cSubLote,cDoc,cSeqLan01,cEmpOri,cFilOri, cSeqHis01)
EndIf

Return            

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbExclCT2ºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exclui o lancamento na tabela CT2 e armazena no array       º±±
±±º          ³passado como parametro o Recno do TMP e do CT2              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbExclCT2(aRecTmp)

aAdd(aRecTmp[Len(aRecTmp)], {TMP->(RECNO()), CT2->(RECNO()), 5, NIL})
CtbDelCT2()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbDelCT2 ºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exclui o lancamento da tabela CT2                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbDelCT2()

Reclock("CT2", .F., .T. )
CT2->( DbDelete() )
MsUnlock()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbExclCTCºAutor  ³Microsiga           º Data ³  17/01/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exclui a capa do lote dos lancamentos contabeis na tabela CTCº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbExclCTC(dDataLanc,cLote,cSubLote,cDoc)
Local aSaveArea	:= GetArea()
Local aSaveCTC		:= CTC->(GetArea())
Local aSaveCT2		:= CT2->(GetArea())

CT2->(DbSetOrder(1)) //CT2_FILIAL+DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC+CT2_LINHA+CT2_TPSALD+CT2_EMPORI+CT2_FILORI+CT2_MOEDLC
CTC->(DbSetOrder(1)) //CTC_FILIAL+DTOS(CTC_DATA)+CTC_LOTE+CTC_SBLOTE+CTC_DOC+CTC_MOEDA+CTC_TPSALD
If CTC->(DbSeek(xFilial("CTC")+DTOS(dDataLanc)+cLote+cSubLote+cDoc))		
	If !CT2->(DbSeek(xFilial("CTC")+DTOS(CTC->CTC_DATA)+CTC->CTC_LOTE+CTC->CTC_SBLOTE+CTC->CTC_DOC))
		While CTC->(CTC_FILIAL+DTOS(CTC_DATA)+CTC_LOTE+CTC_SBLOTE+CTC_DOC) ==  xFilial("CTC")+DTOS(dDataLanc)+cLote+cSubLote+cDoc .AND. CTC->(!EOF())
			Reclock("CTC",.F.)
			CTC->(DbDelete())
			CTC->(MsUnlock())
			CTC->(DbSkip())
		EndDo
	EndIf
EndIf

RestArea(aSaveCT2)
RestArea(aSaveCTC)
RestArea(aSaveArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbDElseqLºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exclui sequencia de lancamento da tabela CT2 relativo a     º±±
±±º          ³Historio ( CT2_DC == '4' )                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbDElseqL(aRecTmp,dDatalanc,cLote,cSubLote,cDoc,cSeqLan01,cEmpOri,cFilOri, cSeqHis01)
Local nOrderAnt, nRecnoAnt

dbSelectArea("CT2")     //salva ordem e recno corrente
nOrderAnt	:= IndexOrd()
nRecnoAnt	:= Recno()

If _lDefTopCtb
		
	dbSelectArea("CT2")
        
	cQuery := " SELECT "
	cQuery += " R_E_C_N_O_ CT2_RECNO "
	cQuery += " FROM " + RetSqlName("CT2")+" CT2 "
	cQuery += " WHERE "
	cQuery += " CT2.D_E_L_E_T_ = ' ' "
	cQuery += " AND CT2_FILIAL = '"+xFilial("CT2")+"' "
	cQuery += " AND CT2_DATA = '"+Dtos(dDatalanc)+"' "
	cQuery += " AND CT2_LOTE = '"+cLote+"' "
	cQuery += " AND CT2_SBLOTE = '"+cSubLote+"' "
	cQuery += " AND CT2_DOC = '"+cDoc+"' "
	cQuery += " AND CT2_SEQLAN  = '"+cSeqLan01+"' "
	cQuery += " AND CT2_EMPORI = '"+cEmpOri+"' "
	cQuery += " AND CT2_FILORI = '"+cFilOri+"' "
	cQuery += " AND CT2_DC = '4' "
	cQuery += " AND CT2_SEQHIS > '"+cSeqHis01+"' "
	//RETIRADO PARA PERFORMANCE - ANSI NAO HA NECESSIDADE DE PASSAR PELA CHANGEQUERY	
	If ! ( Alltrim(Upper(TCGetDB())) $ "MSSQL|MSSQL7" )
		cQuery := ChangeQuery(cQuery)
	EndIf

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"CT2_QRY",.F.,.F.)

	While CT2_QRY->(! Eof() )
		
		dbSelectArea("CT2")
		MsGoto( CT2_QRY->CT2_RECNO )
		CtbExclCT2(aRecTmp)
		
		dbSelectarea("TMP")
		dbSetOrder(2)
		If MsSeek(CT2->CT2_LINHA)
			TMP->CT2_FLAG	:= .T.						
		EndIf
		dbSetOrder(0)
		
		CT2_QRY->( dbSkip() )
		
	EndDo

	dbSelectArea("CT2_QRY")
	dbCloseArea()

Else
	dbSetOrder(10)
	If MsSeek(xFilial("CT2")+DTOS(dDatalanc)+cLote+cSubLote+cDoc+cSeqLan01,.F.)
		While CT2->( !Eof() .And.  CT2_FILIAL+CT2_LOTE+CT2_SBLOTE+CT2_DOC+CT2_SEQLAN == ;
							xFilial("CT2")+cLote+cSubLote+cDoc+cSeqLan01 ) 
			// DELETA SOMENTE AS CONT.HIST. MAIORES E DA MESMA EMPRESA/FILIAL (CASO CONSOLIDADA)
			If CT2->CT2_EMPORI==cEmpOri  .And.  CT2->CT2_FILORI== cFilOri	.and. ;	
				CT2->CT2_DC == "4" .AND. CT2->CT2_SEQHIS > cSeqHis01 	
				
				CtbExclCT2(aRecTmp)
	   			
			EndIf
			
			dbSelectarea("TMP")
			dbSetOrder(2)
			If MsSeek(CT2->CT2_LINHA)
				TMP->CT2_FLAG	:= .T.						
			EndIf
			dbSetOrder(0)
					
			dbSelectArea("CT2")                                          
			dbSkip()
		EndDo			
	EndIf
EndIf

dbSelectArea("CT2")
dbSetOrder(nOrderAnt)		//// RESTAURA ORDEM DO CT2
MsGoto(nRecnoAnt)			//// E POSICAO DO CT2

dbSelectArea("TMP")				

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbGrvCT2 ºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava registro ref. lancamento na tabela CT2                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbGrvCT2(nOpc, lInclui, dDataLanc, cLote, cSubLote, cDoc, cFilOri, cEmpOri, cSequenc, ;
							lAglut, nContMoeda, cMoeda, aHeader, lAltTpSld, cProg, cSeqLan, cSeqLan01, ;
							nSeqHis, cSeqHis01, lFirstSq, lSeqCorr, cSeqCorr, lCusto,lItem,lCLVL, 		;
							nTotInf, lSimula, cTabCTK, cTabCT2)

Local nCont
Local cQuery 	:= ""
Local lMudaTRT 	:= SuperGetMV("MV_MUDATRT",.F.,.T.)
Local nRecCT2
Local lCubo 	:= IIf(FindFunction('CTBISCUBE'), CTBISCUBE(), .F. )
Local cHoraLc	:= Time()

Default lSimula	:= .F.
Default cTabCTK	:= "CTK"
Default cTabCT2	:= "CT2"

Static nPosHora := CT2->( FieldPos( 'CT2_HORALC' ) )

dbSelectArea("CT2")

If lInclui					
	RecLock( "CT2", lInclui )
	CT2->CT2_FILIAL		:= xFilial("CT2")
	CT2->CT2_DATA		:= dDataLanc	
	CT2->CT2_LOTE		:= cLote
	CT2->CT2_SBLOTE		:= cSubLote
	CT2->CT2_DOC		:= cDoc
	CT2->CT2_FILORI		:= cFilOri
	CT2->CT2_EMPORI		:= cEmpOri
	CT2->CT2_LP			:= TMP->CT2_LP
	CT2->CT2_SEQUEN		:= cSequenc
	CT2->CT2_ROTINA		:= cProg
	CT2->CT2_ORIGEM		:= TMP->CT2_ORIGEM
	CT2->CT2_AGLUT		:= IIf(lAglut,"1","2")
	CT2->CT2_MOEDLC		:= cMoeda
	CT2->CT2_DTCV3		:= TMP->CT2_DTCV3					

	If nPosHora > 0
		CT2->CT2_HORALC	:= cHoraLc
	EndIf
Else
	/* Exclui os lancamentos complementares */
	If FindFunction("CTBLCUSO") .And. CTBLCUso()
		CTBLCDelLC(CT2->(Recno()),.T.)
	EndIf
EndIf

RecLock( "CT2", .F. )
nRecCT2 := CT2->(Recno())

For nCont := 1 To Len(aHeader)
	If (aHeader[nCont][10] != "V" )      
		// VerIfica se o campo existe na estrutura do CT2
		If FieldPos(aHeader[nCont][2]) != 0
			FieldPut( FieldPos(aHeader[nCont][2]), TMP->(FieldGet(FieldPos(aHeader[nCont][2]))) )
		EndIf	
	EndIf
Next nCont

If nOpc == 4 .And. !lInclui .And. lAltTpSld					
	CT2->CT2_TPSALD	:= TMP->CT2_TPSALD					
EndIf                                       

// Gravacao dados complementares
If Empty(CT2->CT2_SEQUEN)				// Lancamento manual
	CT2->CT2_MANUAL	:= "1" 
	// Agora grava a sequencia para tornar possivel a verIficacao do
	// drill down.
	CT2->CT2_SEQUEN	:= cSequenc
Else
	CT2->CT2_MANUAL	:= "2"
	CT2->CT2_KEY	:= TMP->CT2_KEY
EndIf				      

//Realiza a gravação do tipo de saldo para a rotina ctba103, pois o campo não está no aheader
If Alltrim(Upper(cProg)) == "CTBA103"
	CT2->CT2_TPSALD	:= TMP->CT2_TPSALD
EndIf

//Tratamento somente para a moeda 01
If cMoeda = '01'
	If cProg == 'CTBA101'
		If CT2->CT2_DC <> "4"
			cSeqLan := Soma1(cSeqLan)
			CT2->CT2_SEQHIS	:= "001"
			CT2->CT2_SEQLAN	:= cSeqLan
			nSeqHis	:= 1
		ElseIf CT2->CT2_DC == "4"
			nSeqHis++
			CT2->CT2_SEQLAN	:= cSeqLan
			CT2->CT2_SEQHIS	:= StrZero(nSeqHis,3)
		EndIf

	Else         //Se for CTBA105/CTBA102/CTBA103          
	
		//Os campos TMP->CT2_SEQLAN e TMP->CT2_SEQHIS estarao em branco qdo for incluido
		//linhas na GETDB do CTBA105.  						                               
		If CT2->CT2_LINHA == StrZero( 1, Len(CT2->CT2_LINHA) )//'001'
			cSeqLan	:= StrZero( 1, Len(CT2->CT2_SEQLAN) )// "001"
			nSeqHis	:= 1
			CT2->CT2_SEQLAN := cSeqLan
			CT2->CT2_SEQHIS := StrZero(nSeqHis,3)

		ElseIf CT2->CT2_DC <> "4" .And. CT2->CT2_LINHA !=  StrZero( 1,Len(CT2->CT2_LINHA) )//'001'
			CT2->CT2_SEQHIS	:= "001"
			nSeqHis := 1
			If !Empty(TMP->CT2_SEQLAN)
				CT2->CT2_SEQLAN	:= TMP->CT2_SEQLAN
				cSeqLan 		:= CT2->CT2_SEQLAN
			Else 
				cSeqLan := Soma1(cSeqLan)
				CT2->CT2_SEQLAN := cSeqLan
			EndIf

		ElseIf CT2->CT2_DC == "4" .And. CT2->CT2_LINHA !=  StrZero( 1,Len(CT2->CT2_LINHA) )//'001'
			If Empty(TMP->CT2_SEQLAN)             
				CT2->CT2_SEQLAN	:= cSeqLan
			Else
				CT2->CT2_SEQLAN	:= TMP->CT2_SEQLAN    
				cSeqLan 		:= CT2->CT2_SEQLAN
			EndIf

			If Empty(TMP->CT2_SEQHIS)  
				nSeqHis++
				CT2->CT2_SEQHIS	:= StrZero(nSeqHis,3) 
			Else                   
				CT2->CT2_SEQHIS	:= TMP->CT2_SEQHIS
				nSeqHis 		:= Val(CT2->CT2_SEQHIS)
			EndIf
		EndIf				
	EndIf

	CT2->CT2_CRCONV	:= Subs(TMP->CT2_CONVER,1,1)						

Else
	CT2->CT2_CRCONV	:= Subs(TMP->CT2_CONVER,nContMoeda,1)											
    	   	       	CT2->CT2_SEQLAN	:= cSeqLan01
        	       	CT2->CT2_SEQHIS	:= cSeqHis01
	CT2->CT2_VALOR	:= &("TMP->CT2_VALR"+cMoeda)               	   	
EndIf

If lSeqCorr 

	If lFirstSq .and. (nOpc == 3 .Or. nOpc == 7 .Or. nOpc == 6 )	
		// efetua a gravação do numero gerado, caso já exista o numero, ele  irá gerar um novo.
		cSeqCorr := CTBSQGrv( cSeqCorr ,dDataLanc )
	EndIf
	// Grava sequancia do correlativo
	CT2->CT2_SEGOFI	:= cSeqCorr
	CT2->CT2_NODIA 	:= cSeqCorr

	// Efetua a gravação do codigo do diario no ct2
	If CT2->( FieldPos( "CT2_DIACTB" ) > 0 ) .And. !Empty(cSeqCorr)
		CT2->CT2_DIACTB := Substr( cSeqCorr , 1 , 2)
	EndIf

	If lFirstSq
		FreeUsedCode()  //libera codigos de correlativos reservados pela MayIUseCode()
		lFirstSq := .F.
	EndIf	

EndIf

If CtbUso("CT2_DTTX"+cMoeda)					
	CT2->CT2_DATATX	:= &("TMP->CT2_DTTX"+cMoeda)               	   			
EndIf					
                     	
If !(cProg $ 'CTBA101,CTBA102,CTBA103') .And. __Ct105CT2 .And. !lSimula
	ExecBlock("CT105CT2", .F., .F., {__nQuantas, dDatalanc,cLote,cSubLote,cDoc,lCusto,lItem,lCLVL,nTotInf,_lAtSldBase,_lReproc })
EndIf    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³grava o status do lancamento contabil para que o mesmo seja³
//³validado na rotina de copia de saldos                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If CT2->( FieldPos( "CT2_MLTSLD" ) ) > 0 .AND. CT2->( FieldPos( "CT2_CTLSLD" ) ) > 0
	CT2->CT2_MLTSLD	:= TMP->CT2_MLTSLD
	CT2->CT2_CTLSLD	:= "0"
EndIf

If _lCtbGrv .And. !lSimula
	ExecBlock("CTBGRV",.f.,.f.,{nOpc,cProg})
EndIf

CT2->( MsUnlock() )

nRecCT2 := CT2->( Recno())

/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Lancamento de complementar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If cMoeda == "01" .And. CT2->CT2_DC <> "4"
	If FindFunction("CTBLCUSO") .And. CTBLCUso()
		CTBLCAdCT2(CT2->(Recno()))
	EndIf
EndIf

dbSelectArea("CT2")
MsGoto(nRecCT2)

//neste ponto deve ser colocado insert into na tabela trw para passar para a procedure 
//de atualizacao de saldos um codigo (transacao)
//nos casos de nOpc --->  3 = inclusao 6 = estorno  7 = copia
If ! __IsCtbJob .And. _lctb185 .And. ( nOpc == 3 .OR. nOpc == 6 .OR. nOpc == 7 ) .And. !lSimula 
	//popula a tabela TRW com os dados incluidos diretamente no banco de dados
	cQuery := " Insert Into TRW"+SM0->M0_CODIGO+"0" //RetSqlName("TRW")
    If lMudaTRT
		cQuery += "_SP "
    EndIf
	cQuery += "  ( CT2_FILIAL, CT2_DATA,   CT2_LOTE,   CT2_SBLOTE, CT2_DOC, "
	cQuery += "    CT2_MOEDLC, CT2_TPSALD, CT2_DC,     CT2_DEBITO, CT2_CREDIT, "
	cQuery += "    CT2_VALOR,  CT2_CCD,    CT2_CCC, CT2_ITEMD,  CT2_ITEMC, "
	cQuery += "    CT2_CLVLDB, CT2_CLVLCR, CT2_EMPORI, CT2_FILORI, CT2_LINHA, "
	cQuery += "    CT2_ATIVDE, R_E_C_N_O_  "
	If lCubo
		If FieldPos("CT2_EC05DB") > 0 .and. FieldPos("CT2_EC05CR") > 0
			cQuery += " ,CT2_EC05DB, CT2_EC05CR  "
		EndIf
		If FieldPos("CT2_EC06DB") > 0 .and. FieldPos("CT2_EC06CR") > 0
			cQuery += " ,CT2_EC06DB, CT2_EC06CR  "
		EndIf
		If FieldPos("CT2_EC07DB") > 0 .and. FieldPos("CT2_EC07CR") > 0
			cQuery += " ,CT2_EC07DB, CT2_EC07CR  "
		EndIf
		If FieldPos("CT2_EC08DB") > 0 .and. FieldPos("CT2_EC08CR") > 0
			cQuery += " ,CT2_EC08DB, CT2_EC08CR  "
		EndIf
		If FieldPos("CT2_EC09DB") > 0 .and. FieldPos("CT2_EC09CR") > 0
			cQuery += " ,CT2_EC09DB, CT2_EC09CR  "
		EndIf
	EndIf
	cQuery += " )"
	cQuery += " Values ( "
	cQuery += "  '"+CT2->CT2_FILIAL+"', '"+DTOS(CT2->CT2_DATA)+"', '"+CT2->CT2_LOTE+"', '"+CT2->CT2_SBLOTE+"', '"+CT2->CT2_DOC+"', "
	cQuery += "  '"+CT2->CT2_MOEDLC+"', '"+CT2->CT2_TPSALD+"', '"+CT2->CT2_DC+"', '"+CT2->CT2_DEBITO+"', '"+CT2->CT2_CREDIT+"', "
	cQuery += "  "+Str(CT2->CT2_VALOR,TamSX3('CT2_VALOR')[1],TamSX3('CT2_VALOR')[2])+", '"+CT2->CT2_CCD+"', '"+CT2->CT2_CCC+"', '"+CT2->CT2_ITEMD+"', '"+CT2->CT2_ITEMC+"', "
	cQuery += "  '"+CT2->CT2_CLVLDB+"', '"+CT2->CT2_CLVLCR+"', '"+CT2->CT2_EMPORI+"', '"+CT2->CT2_FILORI+"', '"+CT2->CT2_LINHA+"', "
	cQuery += "  '"+StrZero(ThreadID(),Len(CT2->CT2_ATIVDE))+"', "+CT2->(Str(Recno(),10))
	
	If lCubo
		If FieldPos("CT2_EC05DB") > 0 .and. FieldPos("CT2_EC05CR") > 0
			cQuery += " ,'" + CT2->CT2_EC05DB + "' , '" + CT2->CT2_EC05CR +"'"
		EndIf
		If FieldPos("CT2_EC06DB") > 0 .and. FieldPos("CT2_EC06CR") > 0
			cQuery += " ,'" + CT2->CT2_EC06DB + "' , '" + CT2->CT2_EC06CR +"'"
		EndIf
		If FieldPos("CT2_EC07DB") > 0 .and. FieldPos("CT2_EC07CR") > 0
			cQuery += " ,'" + CT2->CT2_EC07DB + "' , '" + CT2->CT2_EC07CR +"'"
		EndIf
		If FieldPos("CT2_EC08DB") > 0 .and. FieldPos("CT2_EC08CR") > 0
			cQuery += " ,'" + CT2->CT2_EC08DB + "' , '" + CT2->CT2_EC08CR +"'"
		EndIf
		If FieldPos("CT2_EC09DB") > 0 .and. FieldPos("CT2_EC09CR") > 0
			cQuery += " ,'" + CT2->CT2_EC09DB + "' , '" + CT2->CT2_EC09CR +"'"
		EndIf
	EndIf
	cQuery += " )"

	If TcSqlExec(cQuery) <> 0
		UserException("Erro na preparacao do arquivo de trabalho para procedure atualizar saldos. " + CRLF + "Efetuar o Reprocessamento dos saldos"+ CRLF + TCSqlError() )
	EndIf
EndIf

Return nRecCT2


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbGrvCV3 ºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava na tabela CV3 (rastreamento) dados referente ao lanca-º±±
±±º          ³tos gravados na tabela CTK                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbGrvCV3(lInclui,aRecTmp,aCTKxCT2,nPosATMP,cMoeda,cSeqLan01,cSeqHis01,lSimula,cTabCTK,cTabCT2)

Local cAliasAnt	:= Alias()					
Local nRecnoAnt	:= Recno() 	
Local nPosACTK

Default lSimula	:= .F.
Default cTabCTK	:= "CTK"
Default cTabCT2	:= "CT2"

If lInclui					
	aAdd(aRecTmp[Len(aRecTmp)], {TMP->(RECNO()), CT2->(RECNO()), 3, NIL})

	///////////////////////////////////////////////////////////////////////////////////
	/// CONTROLE DE RASTREAMENTO DOS LANCAMENTOS (SEM CTL) -> ARRAY ALIMENTADO NA CTB105GRV()
	///////////////////////////////////////////////////////////////////////////////////
	If lCTKRECDES .and. nPosATMP > 0 .And. Len(aCTKxCT2[nPosATMP]) > 0
		For nPosACTK	:= 1 TO Len(aCTKxCT2[nPosATMP][2])
			dbSelectArea("CTK")
			MsGoTo(aCTKxCT2[nPosATMP][2][nPosACTK])
			If CTK->(Recno()) == aCTKxCT2[nPosATMP][2][nPosACTK] .and. Empty(CTK->CTK_RECDES)
				RecLock("CTK",.F.)
				CTK->CTK_RECDES := ALLTRIM(STR(INT(CT2->(Recno()))))
				CTK->(MsUnlock())
				
				If lCTKRECCV3 
					dbSelectArea("CV3")
					If Empty(CTK->CTK_RECCV3) 			/// CTL NÃO CONFIGURADO - CRIA CV3 
						NewCV3byCTK(lSimula,cTabCTK,cTabCT2)
					Else
						CV3->( MsGoTo(int(val(CTK->CTK_RECCV3))) )
						If CV3->(Recno()) == int(val(CTK->CTK_RECCV3)) /// SE ENCONTROU O CV3 - ALIMENTA CAMPO
							RecLock("CV3",.F.)
							CV3->CV3_RECDES := CTK->CTK_RECDES
							CV3->(MsUnlock())
						Else
							NewCV3byCTK(lSimula,cTabCTK,cTabCT2)							   /// SE NÃO ENCONTROU O CV3 - CRIA CV3
						EndIf										
					EndIf

				EndIf									
			EndIf								
		Next
	EndIf											
Else
	aAdd(aRecTmp[Len(aRecTmp)], {TMP->(RECNO()), CT2->(RECNO()), 4, NIL})
EndIf

If cMoeda ='01'
	cSeqLan01	:= CT2->CT2_SEQLAN
	cSeqHis01	:= CT2->CT2_SEQHIS
EndIf      
                       
dbSelectArea(cAliasAnt)	 
MsGoto(nRecnoAnt)			

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbEftCorrºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava seuencia do correlativo                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbEftCorr(aFlagCTB,aCTKxCT2,lSeqCorr,cSeqCorr,aSeqDiario,cSeqDiario,aRecTmp)
Local nPosAFlag
Local nCtdASeq
Local cCodDia		:= "" // codigo do diario de portugal
Local x

Default aFlagCTB	:= {}
Default aCTKxCT2	:= {}
Default lSeqCorr	:= .F.
Default cSeqCorr	:= ""
Default aSeqDiario	:= {}
Default cSeqDiario	:= ""
Default aRecTmp		:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetua a atualização dos flags de contabilização                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nPosAFlag := 1 to Len(aFlagCTB)
	If aFlagCTB[nPosAFlag][4] <> 0
		dbSelectArea(aFlagCTB[nPosAFlag][3])
		MsGoTo(aFlagCTB[nPosAFlag][4])
		
		RecLock(aFlagCTB[nPosAFlag][3],.F.)
		&(aFlagCTB[nPosAFlag][1]) := aFlagCTB[nPosAFlag][2]
		MsUnlock()
	EndIf
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetua a gravacao na tabela de origiem do item para contabilizar    ³
//³ no Diario                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lSeqCorr .And. Len( aSeqDiario ) > 0 .AND. !empty(aRecTmp) //ultima condição inserida para verIficar se as linha do lancamento foram apagadas
	// limpo a variavel de sequencia para garatir a integridade do diario
	cSeqDiario 	:= cSeqCorr
	cCodDia		:= Substr( cSeqCorr , 1 , 2 )
	
	// efetua a gravação no documento de origem
	For nCtdASeq :=  1 to Len(aSeqDiario)
		// procurar o codigo do diario(aSeqDiario[nCtdASeq][2]) na tabela CVL
		// E procurar o ultimo numero sequencial(CVM_SEQULT)+1 conforme dDataLanc informado
		// E atualizar o campo CVM_SEQULT e CVM_DTSEQ
		If aSeqDiario[nCtdASeq][2] <> 0
			
			// efetuo o posicionamento a origem para atualização
			dbSelectArea(aSeqDiario[nCtdASeq][1])
			MsGoTo(aSeqDiario[nCtdASeq][2])

			// Grava apenas se o registro existir e o codigo do correlativo em branco
			If !( (aSeqDiario[nCtdASeq][1])->(Eof()) ) .And. Empty( &(aSeqDiario[nCtdASeq][4]) )
				
				RecLock(aSeqDiario[nCtdASeq][1],.F.)
				&(aSeqDiario[nCtdASeq][4]) := cSeqDiario
				//Se o Lançamento for dIferente de inclusao ele ira gravar o campo CTBDIA
				If Len(aSeqDiario[nCtdASeq]) == 5
					//VerIfica se o campo esta trazendo o nome do campo para gravar o campo DIACTB.
					If aSeqDiario[nCtdASeq][5] <> ""
						&(aSeqDiario[nCtdASeq][5]) := cCodDia
					EndIf
				EndIf
				
				MsUnlock()
				
				If _lCTBSEQDIA
					ExecBlock("CTBSEQDIA",.F.,.F.,{aSeqDiario[nCtdASeq],cCodDia,cSeqDiario})
				EndIf
			Else
				cSeqDiario := &(aSeqDiario[nCtdASeq][4])
			EndIf
		EndIf
		
	Next nCtdASeq
	
	// efetua a gravação no registro contabilizado CTB
	If ValType( cSeqDiario ) == "C" .And. ! Empty( cSeqDiario ) .And. CT2->( FieldPos( 'CT2_NODIA' ) ) > 0
		For nCtdASeq := 1 to Len(aRecTmp)
			For x := 1 to Len(aRecTmp[nCtdASeq])
				CT2->(MsGoTo(aRecTmp[nCtdASeq][x][2]))
				
				RecLock('CT2',.F.)
				CT2->CT2_NODIA  := cSeqDiario
				If CT2->( FieldPos( 'CT2_SEGOFI' ) ) > 0
					CT2->CT2_SEGOFI := cSeqCorr
				EndIf
				
				// Efetua a gravação do codigo do diario no ct2
				If CT2->( FieldPos( "CT2_DIACTB" ) > 0 )
					CT2->CT2_DIACTB := cCodDia
				EndIf
				
				MsUnlock()
			Next x
		NEXT
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ BOPS 00000125253 - Limpeza do array aFlagCTB após utilizacao        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aFlagCTB := {}
aCTKxCT2 := {}

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbShwMsgSq ºAutor  ³Microsiga         º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exibe a mensagem informando o sequencial numerico do diario º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbShwMsgSq(cSeqDiario)

If FindFunction( "UsaSeqCor" ) .And. ;
	UsaSeqCor() .And. ;
	ValType( cSeqDiario ) == "C" .And.;
	! Empty( cSeqDiario )
	If GetNewPar( "MV_MTRDIAR" , 2 ) == 1  // 1=exibe a mensagem para o usuario do numero da sequencia gerada
		ApMsgInfo( STR0042 + cSeqDiario, STR0042 ) // "O numero sequencial gerado foi " ## "Sequencial numerico do diario"
	EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbPrSaldoºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processa a atualizacao de saldos nas tabelas CT7/CT3/CT4/CTIº±±
±±º          ³a Base é o array aAtuSaldos (PADRAO)                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbPrSaldo(nOpc,cProg,aAtuSaldos,cLote,cSubLote,cDoc,dDataLanc,lCusto,lItem,lClVL,lTRBProc,;
							cHistLote,cMoedDoc,cCritDoc,dDatTaxDoc,cTipSldDoc,cLivDia,cNroDia)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetua a atualização dos saldos fora da transacao dos lancamentos   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aSldJaOk		:= {}
Local lUltCj		:= .F.
Local lPodeGrv		:= .T.	/// Permite gravar sem o semaforo de contas
Local lIntegraPre	:= .F.
Local nx
Local aTravas
Local nOpcProc   	:= nOpc
Local aLinhas		:=	{}
Local cFilAux		:= IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL )
Local nSoma  		:= GetMv("MV_SOMA")
Local cOperacao 	:= ""
Local nVlMo01		:= 0
Local nVlAntMo01	:= 0
Local nTxMoed		:= 0
Local nTxAntMoed	:= 0

Default cHistLote	:= ""
Default cMoedDoc	:= ""
Default cCritDoc	:= ""
Default dDatTaxDoc	:= STOD("")
Default cTipSldDoc	:= ""
Default cLivDia		:= ""
Default cNroDia		:= ""

lIntegraPre	:= ! cProg$'CTBA101,CTBA102,CTBA350,CTBA103' .and. GetMv("MV_PRELAN") == "S"	/// Indica lançamento de integração com Pré-lançamentos

nOpcProc 			:= IIf( nOpc == 6 .or. nOpc == 7 , 3, nOpc)

If __lMoedFat == Nil
	__lMoedFat := CT2->(FieldPos("CT2_MOEFDB")) > 0 .And. CT2->(FieldPos("CT2_MOEFCR")) > 0
EndIf

//Atualiza a tabela de saldos da variacao monetaria
If __lMoedFat
	For nx := 1 to Len(aAtuSaldos)

		If aAtuSaldos[nx,7] == "01"
			nVlMo01	:= aAtuSaldos[nx,16]
			nVlAntMo01	:= aAtuSaldos[nx,27]
		EndIf

			If aAtuSaldos[nx,1] == "-"
				If (aAtuSaldos[nx,7] == aAtuSaldos[nX,44] .And. !Empty(aAtuSaldos[nx,19])) .Or.  (aAtuSaldos[nx,7] == aAtuSaldos[nX,46] .And. !Empty(aAtuSaldos[nx,20]))

					If VldAltCQB(nOpc,aAtuSaldos[nx,8],aAtuSaldos[nx,9],aAtuSaldos[nx,10],aAtuSaldos[nx,11],aAtuSaldos[nx,12],aAtuSaldos[nx,13],aAtuSaldos[nx,14],aAtuSaldos[nx,15],aAtuSaldos[nx,41],;
						aAtuSaldos[nx,19],aAtuSaldos[nx,20],aAtuSaldos[nx,21],aAtuSaldos[nx,22],aAtuSaldos[nx,23],aAtuSaldos[nx,24],aAtuSaldos[nx,25],aAtuSaldos[nx,26],aAtuSaldos[nx,42],;
						aAtuSaldos[nx,16],aAtuSaldos[nx,27],;
						aAtuSaldos[nx,43],aAtuSaldos[nx,44],;
						aAtuSaldos[nx,45],aAtuSaldos[nx,46])
						//----------------------------------------------------------------
						// Diminui o saldo da chave anterior
						//----------------------------------------------------------------
						//Debito
						If (aAtuSaldos[nx,7] == aAtuSaldos[nX,44] .And. !Empty(aAtuSaldos[nx,19]))
							nTxAntMoed := nVlAntMo01/aAtuSaldos[nx,27]
							GravaCQB(1,"-",dDataLanc,aAtuSaldos[nX,44],nTxAntMoed,aAtuSaldos[nx,27],aAtuSaldos[nx,19],aAtuSaldos[nx,21],aAtuSaldos[nx,23],aAtuSaldos[nx,25],aAtuSaldos[nx,42])
						Endif
						
						//Credito
						If (aAtuSaldos[nx,7] == aAtuSaldos[nX,46] .And. !Empty(aAtuSaldos[nx,20]))
							nTxAntMoed := nVlAntMo01/aAtuSaldos[nx,27]
							GravaCQB(2,"-",dDataLanc,aAtuSaldos[nx,46],nTxAntMoed,aAtuSaldos[nx,27],aAtuSaldos[nx,20],aAtuSaldos[nx,22],aAtuSaldos[nx,24],aAtuSaldos[nx,26],aAtuSaldos[nx,42])
						Endif
					Endif
				Endif
			Else
				If (aAtuSaldos[nx,7] == aAtuSaldos[nX,43] .And. !Empty(aAtuSaldos[nx,8])) .Or.  (aAtuSaldos[nx,7] == aAtuSaldos[nX,45] .And. !Empty(aAtuSaldos[nx,9]))

					If VldAltCQB(nOpc,aAtuSaldos[nx,8],aAtuSaldos[nx,9],aAtuSaldos[nx,10],aAtuSaldos[nx,11],aAtuSaldos[nx,12],aAtuSaldos[nx,13],aAtuSaldos[nx,14],aAtuSaldos[nx,15],aAtuSaldos[nx,41],;
						aAtuSaldos[nx,19],aAtuSaldos[nx,20],aAtuSaldos[nx,21],aAtuSaldos[nx,22],aAtuSaldos[nx,23],aAtuSaldos[nx,24],aAtuSaldos[nx,25],aAtuSaldos[nx,26],aAtuSaldos[nx,42],;
						aAtuSaldos[nx,16],aAtuSaldos[nx,27],;
						aAtuSaldos[nx,43],aAtuSaldos[nx,44],;
						aAtuSaldos[nx,45],aAtuSaldos[nx,46])
					//----------------------------------------------------------------
					// Aumenta o saldo da chave nova
					//----------------------------------------------------------------
					//Debito
					If (aAtuSaldos[nx,7] == aAtuSaldos[nX,43] .And. !Empty(aAtuSaldos[nx,8]))
						nTxMoed := nVlMo01/aAtuSaldos[nx,16]
						GravaCQB(1,"+",dDataLanc,aAtuSaldos[nx,43],nTxMoed,aAtuSaldos[nx,16],aAtuSaldos[nx,8],aAtuSaldos[nx,10],aAtuSaldos[nx,12],aAtuSaldos[nx,14],aAtuSaldos[nx,41])
					Endif
					
					//Credito
					If (aAtuSaldos[nx,7] == aAtuSaldos[nX,45] .And. !Empty(aAtuSaldos[nx,9]))
						nTxMoed := nVlMo01/aAtuSaldos[nx,16]
						GravaCQB(2,"+",dDataLanc,aAtuSaldos[nx,45],nTxMoed,aAtuSaldos[nx,16],aAtuSaldos[nx,9],aAtuSaldos[nx,11],aAtuSaldos[nx,13],aAtuSaldos[nx,15],aAtuSaldos[nx,41])
					Endif
				Endif
			EndIf
		Endif
	Next
Endif

If __IsCtbJob  //se atualizacao dos saldos ocorre por Job
	// verifica se o reprocessamento de saldos está em execução. Caso estiver, não há a necessidade de adicionar os itens na fila
	If (FindFunction("CTBA192IsOn")) .and. !(CTBA192IsOn(cEmpAnt,.F.))
		/* TMP - CT2 anterior      -    CT2 - CT2 atual/gravado
		aAtuSados/aSaldos
		aAtusaldos[1]  = cSinal              
		aAtusaldos[2] a Atusaldos[5] = nil    
		aAtusaldos[6]  = TMP->CT2_DC        
		aAtusaldos[7]  = cMoeda;
		aAtusaldos[8]  = TMP->CT2_DEBITO;	 
		aAtusaldos[9]  = TMP->CT2_CREDIT,;	    
		aAtusaldos[10] = TMP->CT2_CCD,      
		aAtusaldos[11] = TMP->CT2_CCC,
		aAtusaldos[12] = TMP->CT2_ITEMD,	 
		aAtusaldos[13] = TMP->CT2_ITEMC,;	    
		aAtusaldos[14] = TMP->CT2_CLVLDB,   
		aAtusaldos[15] = TMP->CT2_CLVLCR,
		aAtusaldos[16] = nValor,            
		aAtusaldos[17] = CT2->CT2_TPSALD,;    
		aAtusaldos[18] = nOpcAlt,           
		aAtusaldos[19] = CT2->CT2_DEBITO,
		aAtusaldos[20] = CT2->CT2_CREDIT,	 
		aAtusaldos[21] = CT2->CT2_CCD,        
		aAtusaldos[22] = CT2->CT2_CCC,;     
		aAtusaldos[23] = CT2->CT2_ITEMD,
		aAtusaldos[24] = CT2->CT2_ITEMC,	 
		aAtusaldos[25] = CT2->CT2_CLVLDB,	    
		aAtusaldos[26] = CT2->CT2_CLVLCR,;  
		aAtusaldos[27] = nValorAnt,
		aAtusaldos[28] = CT2->CT2_DC,		 
		aAtusaldos[29] = TMP->CT2_TPSALD,     
		aAtusaldos[30] = cMoeda,            
		aAtuSaldos[31] a AtuSaldos[36]  = nil
		aAtuSaldos[37] = dLucrPerda         
		aAtuSaldos[38] = TMP->CT2_FLAG        
		aAtuSaldos[39] = nOpc,              
		aAtuSaldos[40] = TMP->CT2_LINHA,
		aAtuSaldos[41] = aEntid,            
		aAtuSaldos[42] = aEntidAnt
		
		If __lMoedFat
			AtuSaldos[43] = TMP->CT2_MOEFDB)				AtuSaldos[44] = CT2->CT2_MOEFDB)
			AtuSaldos[45] = TMP->CT2_MOEFCR)				AtuSaldos[46] = CT2->CT2_MOEFCR)
		endIf  
		*/
		For nx := 1 TO Len(aAtuSaldos)
			/* nOpc = 3/4/5 
                 Se não for Histórico Complementar 
                 se e valor é maior que 0,0000
                 Se Cta Debito ou Credito está preenchida
              nOpc = 4/5
                 Se CTB150 E CTB153 instalados -> procedure CTB153 pupula TRW com o dados antes da Alteração/Exclusão ( Todo o documento)
                 Se for alteração de pre-lancto para saldo diferente de pre-lanct			   
			*/
             
			If !lIntegraPre
	           	/* inclusão */
				If nOpcProc == 3
				   /* Não grava TRW */
					If (aAtuSaldos[nx,17] != '9' .and.;                 // Não é pre lancto 
					    aAtuSaldos[nx,6] != '4'  .and.;                 // Não é historico complem
	                   (Round(aAtuSaldos[nX][16],4) > 0.0000) .and.;    // valor maior que 0.000
	                   (!Empty(aAtuSaldos[nx,8]) .or. !Empty(aAtuSaldos[nx,9])))  // uma das ctas está preenchida
						Aadd(aLinhas,{ 	cFilAux                   , cLote                                          ,;
										cSublote                  , cDoc                                           ,;
										dDatalanc                 , StrZero(nOpcProc,1)                            ,;
						     			StrZero(nSoma,1)          , aAtuSaldos[nx,40]/*CT2->CT2_LINHA*/            ,;
						     			aAtuSaldos[nx,7]/*cMoeda*/, IIf(aAtuSaldos[nx,38]/*TMP->CT2_FLAG*/,'1','0'),;
						     			If(_lFKInUse, '1' , '0' ) , aAtuSaldos[nx][17]})
					EndIf
				EndIf
				
				/* Alteracao*/
				If nOpcProc == 4
					/* GRAVA TRW e o tipo de saldo não importa no CVO*/	
					If (aAtuSaldos[nx,6] != '4' .and.  ;                            // Não e histórico complemetar                          
				      (!Empty(aAtuSaldos[nx,8]) .Or. !Empty(aAtuSaldos[nx,9])))   // Conta Debito Ou Credio preenchida
				       /*e pré Lan alterado pra diferente de Pré lan */
						
						If (aAtuSaldos[nx,17] !='9' .and. aAtuSaldos[nx,29] ='9') .and. aAtuSaldos[nx,1] = '+'
							Aadd(aLinhas,{ cFilAux                   , cLote                                          ,;
	 				      				   cSublote                  , cDoc                                           ,;
	 				      				   dDatalanc                 , StrZero(nOpcProc,1)                            ,;
	                    				   StrZero(nSoma,1)          , aAtuSaldos[nx,40]/*TMP->CT2_LINHA*/            ,;
	                    				   aAtuSaldos[nx,7]/*cMoeda*/, IIf(aAtuSaldos[nx,38]/*TMP->CT2_FLAG*/,'1','0'),;
	                    				   If(_lFKInUse, '1' , '0' ) , aAtuSaldos[nx][17]})
						EndIf
	                 
						/*//Se # pré Lan alterado pra Pré lan*/                              
						If (aAtuSaldos[nx,17] ='9' .and. aAtuSaldos[nx,29] !='9') .and. aAtuSaldos[nx,1] = '+'  
							Aadd(aLinhas,{ 	cFilAux                   , cLote                                          ,;
								            cSublote                  , cDoc                                           ,;
								            dDatalanc                 , StrZero(nOpcProc,1)                            ,;
							 				StrZero(nSoma,1)          , aAtuSaldos[nx,40]/*CT2->CT2_LINHA*/            ,;
							 				aAtuSaldos[nx,7]/*cMoeda*/, IIf(aAtuSaldos[nx,38]/*TMP->CT2_FLAG*/,'1','0'),;
							 				If(_lFKInUse, '1' , '0' ) , aAtuSaldos[nx][17]})
						Endif
		 			   
						/*  Se # pré Lan alterado pra diferente de Pré lan ( CVO/aLinhas deve ter as mesmas linhas do TRW ) */
						If (aAtuSaldos[nx,17] !='9' .and. aAtuSaldos[nx,29] !='9')
							If ( aAtuSaldos[nx,38] .and. aAtuSaldos[nx,1] = '-') .or. ; //Linhas Excluidas
							(!aAtuSaldos[nx,38] .and. aAtuSaldos[nx,1] = '+')        //Linhas alteradas ou adicionadas na alteração
								Aadd(aLinhas,{ 	cFilAux                   , cLote                                         ,;
									   			cSublote                  , cDoc                                          ,;
									   			dDatalanc                 , StrZero(nOpcProc,1)                           ,;
						  	                	StrZero(nSoma,1)          , aAtuSaldos[nx,40]/*TMP->CT2_LINHA*/           ,;
						  	                	aAtuSaldos[nx,7]/*cMoeda*/,IIf(aAtuSaldos[nx,38]/*TMP->CT2_FLAG*/,'1','0'),;
						  	                	If(_lFKInUse, '1' , '0' ) , aAtuSaldos[nx][17]})
							EndIf
						EndIf
					EndIf
				EndIf
	 		
		 		/* exclusão*/
		 		If nOpcProc == 5
		 			/* GRAVA TRW */
				   If (aAtuSaldos[nx,6] != '4') .and.;
	                 (Round(aAtuSaldos[nX][16],4) > 0.0000) .and.(aAtuSaldos[nx,29] !='9') 
	     				Aadd(aLinhas,{ 	cFilAux                   , cLote                                          ,;
	     					            cSublote                  , cDoc                                           ,;
	     					            dDatalanc                 , StrZero(nOpcProc,1)                            ,;
							 	        StrZero(nSoma,1)          , aAtuSaldos[nx,40]/*TMP->CT2_LINHA*/            ,;
							 	        aAtuSaldos[nx,7]/*cMoeda*/, IIf(aAtuSaldos[nx,38]/*TMP->CT2_FLAG*/,'1','0'),;
							 	        If(_lFKInUse, '1' , '0' ) , aAtuSaldos[nx][29]})
	            EndIf
		 		EndIf
	 		EndIf
		Next
		
		// Inicializo o reprocessamento por fila
		// Processamento da fila de saldos
		CTBGrvCVO(aLinhas)	
	
		//Inicia os JOBS
		CtbJobsStart()
	Endif
	
	//se faz atualizacao dos saldos por job retorna	
	Return
Else
	If _lDefTopCTB .and. lTRBProc   //se atualizacao dos saldos ocorre por procedure
		If _lCTB150
			For nx := 1 TO Len(aAtuSaldos)
				If ( (!aAtuSaldos[nx,38] .and. aAtuSaldos[nx,39] != 4 ) .or.;                // nao deletado e nao é alteracao
					 ( aAtuSaldos[nx,39] = 4 .and. aAtuSaldos[nx,1] == "+"  )) .And.;	     //alteracao com sinal '+' pois passa apenas uma vez
				   ( aAtuSaldos[nx,6] <> '4' )                                 .And.;	     //	Se nao for Complemento de Historico
				 ! ( aAtuSaldos[nx,17]=='9' .And. (aAtuSaldos[nx,29]=='9'.Or. nOpc<>4) .And.;
				  	GetMv("MV_PRELAN") $ "SD" )									 .And.; 	 //	Se nao for Pre-Lançamento
		    			   ( !Empty(aAtuSaldos[nx,8]) .Or. !Empty(aAtuSaldos[nx,9]) )		 //	Conta Débito ou Crédito preenchida
					CtbProc150(cLote,cSublote,cDoc,dDatalanc,nOpcProc,aAtuSaldos[nx,7]/*cMoeda*/, aAtuSaldos[nx,40]/*linha*/, aAtuSaldos[nx,38]/*deletadas*/)
				EndIf
			Next
	
		    //se fez por procedur`e entao retorna
		    Return // - return retirado para que a rotina gere os saldos das tabelas CTC e CT6 que nao gerados por procedure
	    ElseIf _lCTB185 .and. _cSrvType != "ISERIES"
			CtbProc185(cLote,cSublote,cDoc,dDatalanc,nOpcProc)
			_lAtSldCT7	:= .F.	// para nao efetuar a gravação de saldos 2 vezes
			_lAtSldCT3	:= .F.	// para nao efetuar a gravação de saldos 2 vezes
			_lAtSldCT4	:= .F.	// para nao efetuar a gravação de saldos 2 vezes
			_lAtSldCTI	:= .F.	// para nao efetuar a gravação de saldos 2 vezes
		    //se fez por procedure entao retorna
		   // Return - return retirado para que a rotina gere os saldos das tabelas CTC e CT6 que nao gerados por procedure
	    EndIf	    
	EndIf
EndIf

//se nao atualizado por procedure ou por job faz pelo processo padrao
While Len(aSldJaOk) < Len(aAtuSaldos)

	If ( Len(aAtuSaldos) - Len(aSldJaOk) ) <= __nQuantas 
		lUltCj := .T.		///Determina o último conjunto para entrar em "loop" na CtbCanGrv()
	Else
		lUltCj := .F.
	EndIf 

	For nx := 1 to Len(aAtuSaldos)

		If aScan(aSldJaOk, {|x| x == nx }) >  0
			// se o item atual for um dos já processados passa para o próximo
			Loop
		EndIf

		If lIntegraPre	/// Se for integraçao gravando Pré-Lançamento//! cProg $ 'CTBA101,CTBA102' .and. mv_prelan = S
			lPodeGrv	:= .T.	/// Permite gravar sem o semaforo de contas
			_lAtSldCT7	:= .F.	/// e Sem atualização de saldos (atualizados pela efetivação)
			_lAtSldCT3	:= .F.	/// e Sem atualização de saldos (atualizados pela efetivação)
			_lAtSldCT4	:= .F.	/// e Sem atualização de saldos (atualizados pela efetivação)
			_lAtSldCTI	:= .F.	/// e Sem atualização de saldos (atualizados pela efetivação)
			// Nao mudar _lAtSldBase para .F. pois precisa atualizar CTC e CT6 para a efetivação.
		Else
			lPodeGrv := .F.	

			aTravas := {}
			If !Empty(aAtuSaldos[nx,8])
			   AADD(aTravas,aAtuSaldos[nx,8])	/// CONTA ATUAL A DEBITO
			EndIf
			
			If !Empty(aAtuSaldos[nx,9])
			   AADD(aTravas,aAtuSaldos[nx,9])	/// CONTA ATUAL A CREDITO
			EndIf
	
			If nOpc == 4		// NO CASO DE ALTERACAO MULTLOCK DAS CONTAS ANTERIORES TAMBEM
				If aAtuSaldos[nx,8] <> aAtuSaldos[nx,19] .and. !Empty(aAtuSaldos[nx,19]) 
				   AADD(aTravas,aAtuSaldos[nx,19])			/// CONTA ANTERIOR A DEBITO
				EndIf
				If aAtuSaldos[nx,9] <> aAtuSaldos[nx,20]  .and. !Empty(aAtuSaldos[nx,20]) 
				   AADD(aTravas,aAtuSaldos[nx,20])			/// CONTA ANTERIOR A CREDITO
				EndIf
			EndIf
	    	    			
			If CtbCanGrv(aTravas,@_lAtSldBase,@_lAtSldCT7,@_lAtSldCT3,@_lAtSldCT4,@_lAtSldCTI,.T.,lUltCj)
				lPodeGrv := .T.	
			EndIf
	 	EndIf
	    
	   	If lPodeGrv
			/// Adiciona posição atual aos itens já processados
		    aAdd(aSldJaOk,nX)   

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetua o travamento das contas a serem atualizadas                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cOperacao := aAtuSaldos[nx,1]
			
			If cOperacao == "-" // Desgrava							
				If __lConOutR
					ConOutR("*CTBGRV*|INI CTBDSGRAVA")          
				EndIf

				//CtbDsGrava(	cLote,cSubLote,cDoc,dDataLanc,aAtuSaldos[nx,6],aAtuSaldos[nx,7],aAtuSaldos[nx,8],aAtuSaldos[nx,9],aAtuSaldos[nx,10],;
				//				aAtuSaldos[nx,11],aAtuSaldos[nx,12],aAtuSaldos[nx,13],aAtuSaldos[nx,14],aAtuSaldos[nx,15],aAtuSaldos[nx,16],aAtuSaldos[nx,17],aAtuSaldos[nx,18],aAtuSaldos[nx,19],aAtuSaldos[nx,20],;
				//				aAtuSaldos[nx,21],aAtuSaldos[nx,22],aAtuSaldos[nx,23],aAtuSaldos[nx,24],aAtuSaldos[nx,25],aAtuSaldos[nx,26],aAtuSaldos[nx,27],aAtuSaldos[nx,28],aAtuSaldos[nx,29],aAtuSaldos[nx,30],;
				//				lCusto			 ,lItem			   ,lClVL			 ,				   ,_lReproc			 ,_lAtSldBase	   ,aAtuSaldos[nx,37],_lGrvCT7		   ,_lGrvCT3			 ,_lGrvCT4,;
				//				_lGrvCTI		 ,_lAtSldCT7	   ,_lAtSldCT3		 ,_lAtSldCT4	   ,_lAtSldCTI		, lTrbProc)
				CtbGravSaldo(cLote,cSubLote,cDoc,dDataLanc,aAtuSaldos[nx,6],aAtuSaldos[nx,7],aAtuSaldos[nx,8],aAtuSaldos[nx,9],aAtuSaldos[nx,10],;
								aAtuSaldos[nx,11],aAtuSaldos[nx,12],aAtuSaldos[nx,13],aAtuSaldos[nx,14],aAtuSaldos[nx,15],aAtuSaldos[nx,16],aAtuSaldos[nx,17],aAtuSaldos[nx,18],aAtuSaldos[nx,19],aAtuSaldos[nx,20],;
								aAtuSaldos[nx,21],aAtuSaldos[nx,22],aAtuSaldos[nx,23],aAtuSaldos[nx,24],aAtuSaldos[nx,25],aAtuSaldos[nx,26],aAtuSaldos[nx,27],aAtuSaldos[nx,28],aAtuSaldos[nx,29],aAtuSaldos[nx,30],;
								lCusto			 ,lItem			   ,lClVL			 ,				   ,_lAtSldBase		 ,_lReproc		   	,aAtuSaldos[nx,37],_lGrvCT7		       ,_lGrvCT3		  ,_lGrvCT4		   ,;
								_lGrvCTI			 ,_lAtSldCT7	   ,_lAtSldCT3	 ,_lAtSldCT4	   ,_lAtSldCTI		, lTrbProc			,cOperacao 		  ,aAtuSaldos[nx,41],aAtuSaldos[nx,42], cHistLote,;
								cMoedDoc,cCritDoc,dDatTaxDoc,cTipSldDoc,cLivDia,cNroDia)
				If __lConOutR
					ConOutR("*CTBGRV*|END CTBDSGRAVA")          								
				EndIf
			ElseIf cOperacao == "+" //Grava
				If __lConOutR
					ConOutR("*CTBGRV*|INI CTBGRAVSALDO")          
				EndIf

				CtbGravSaldo(cLote,cSubLote,cDoc,dDataLanc,aAtuSaldos[nx,6],aAtuSaldos[nx,7],aAtuSaldos[nx,8],aAtuSaldos[nx,9],aAtuSaldos[nx,10],;
								aAtuSaldos[nx,11],aAtuSaldos[nx,12],aAtuSaldos[nx,13],aAtuSaldos[nx,14],aAtuSaldos[nx,15],aAtuSaldos[nx,16],aAtuSaldos[nx,17],aAtuSaldos[nx,18],aAtuSaldos[nx,19],aAtuSaldos[nx,20],;
								aAtuSaldos[nx,21],aAtuSaldos[nx,22],aAtuSaldos[nx,23],aAtuSaldos[nx,24],aAtuSaldos[nx,25],aAtuSaldos[nx,26],aAtuSaldos[nx,27],aAtuSaldos[nx,28],aAtuSaldos[nx,29],aAtuSaldos[nx,30],;
								lCusto			 ,lItem			   ,lClVL			 ,				   ,_lAtSldBase		 ,_lReproc		   	,aAtuSaldos[nx,37],_lGrvCT7		       ,_lGrvCT3		  ,_lGrvCT4		   ,;
								_lGrvCTI			 ,_lAtSldCT7	   ,_lAtSldCT3	 ,_lAtSldCT4	   ,_lAtSldCTI		, lTrbProc			,cOperacao	 	   ,aAtuSaldos[nx,41],aAtuSaldos[nx,42], cHistLote,;
								cMoedDoc,cCritDoc,dDatTaxDoc,cTipSldDoc,cLivDia,cNroDia)
				If __lConOutR
					ConOutR("*CTBGRV*|END CTBGRAVSALDO")          
				EndIf
			EndIf

			MsUnLockAll()
			Ct1MUnLock()
			dbCommitAll()
		EndIf
	Next  //nX
EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbPcoLancºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Integracao da Contabilidade com Modulo SIGAPCO              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CtbPcoLanc(aRecTmp)
Local aRecCT2 := {}
Local lPcoLanc
Local nx, ny
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Integracao com o modulo SIGAPCO - geracao dos lcto.          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SuperGetMV("MV_PCOINTE",.T.,"2")=="1"
	// Fazer tratamento para o modulo PCO
	// Estrutura do Array aRecTmp
	// para cada recno do tmp ha um array com a estrutura a seguir
	// 1-Recno do TMP
	// 2-Recno do CT2
	// 3-Operacao (3-Inclusao 4-Alteracao 5-Exclusao)
	// 4-Conteudo do Recno CT2

	PcoIniLan("000082")

	For nx := 1 TO Len(aRecTmp)
	
	    //garantir que as exclusoes sejam processadas primeiro 
	    // depois alteracoes e por fim inclusao
	    aRecCT2 := aClone(aRecTmp[nx])
	    ASORT(aRecCT2,,, { |x, y| y[2] < x[2] })
	
		If Len(aRecCT2) > 0
			For ny := 1 TO Len(aRecCT2)
				
			   dbSelectArea("CT2")
			   MsGoto(aRecCT2[ny,2])

				lPcoLanc := .T.
			   
				If CT2->(! Deleted())

					If ExistBlock("CTBPCO")
						//Ponto de entrada para verIficar se entra na pcodetlan()
						lPcoLanc  := ExecBlock("CTBPCO",.f.,.f.,{ "000082","01","CTBA105" } )
					EndIf
			    
			    EndIf
			    
				If lPcolanc
        	    	lPcoLanc := ( CT2->CT2_DC != "4" ) //"4" eh continuacao do historico
            	EndIf
            
			   BEGIN TRANSACTION //Transacao linha a linha
	
				If lPcolanc
					PcoDetLan("000082","01","CTBA105",CT2->(Deleted()))
				EndIf	
	
	     		END TRANSACTION     
	
			Next
				
		EndIf
		
	Next
	
	PcoFinLan("000082")	

EndIf

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³AuxCTBGrava ³ Autor ³ Pilar S. Albaladejo ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Função de gravação disparado do CTBGRAVA                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AuxCtbGrava(nOpc,dDatalanc,cLote,cSubLote,cDoc,lAglut,cSequenc,lCusto,lItem,lCLVL, ;
							nTotInf,cProg,cPreLcto,dReproc,cEmpOri,cFilOri,aFlagCTB,aCTKxCT2,;
							aTpSaldo,cModoClr,aSeqDiario,lMltSld,cSeqCorr,lSimula,cTabCTK,cTabCT2,;
							cHistLote,cMoedDoc,cCritDoc,dDatTaxDoc,cTipSldDoc,cLivDia,cNroDia)
Local nCont
Local cSeqLan		:= StrZero( 0, Len(CT2->CT2_SEQLAN) ) // "000"
Local nSeqHis		:= 1
Local nValor		:= 0
Local nValorAnt 	:= 0
Local nOpcAlt		:= nOpc   
Local nContMoeda	:= 0

Local nMoedas		:= __nQuantas
Local cSeqLan01		:= ""													//// _SEQLAN (Sequencia de Lanc) do registro deletado
Local cSeqHis01		:= ""													//// _SEQHIS (Sequencia de Hist) do registro deletado
Local cTpLan01		:= ""													//// _DC (Tipo do Lancamento) do registro deletado
Local cMoedaDel		:= Replicate("2",nMoedas)								//// PARA CONTROLAR SE TODAS AS MOEDAS FORAM DELETADOS
Local cAliasAnt		:= ""
Local nRecnoAnt		:= 0
Local nRecnoTMP		:= 0       
Local nOrderAnt		:= 0
Local nOrderTMP		:= 0
Local lInclui		:= .T.
Local lOutrMoeda       
Local aAtuSaldos	:= {}
Local aTravas		:= {}  
Local lFirstSq 		:= .T.
Local lAltTpSld		:= .F.
Local lPodeGrv		:= .F.			/// INDICA SE PODE PROCEDER COM A GRAVAÇÃO / NÃO (TRATAMENTO NA MULTLOCK)
Local cTpSldAnt		:= ""
Local CTF_LOCK		:= CTF->(Recno())
Local lTRBProc		:= .T.
Local aRecTmp       := {}
Local nPosATMP		:= 0
Local lPodeExc		:= .T.

Local lAgruSld		:= __lAgruSld
Local lAtuProc		:= .F.

Local cSeqDiario	:= "" // sequencial utilizado em portugal
Local lSeqCorr		:= .F. 
Local aCntCVO		:= {}
Local lContinua		:= .T.
Local lMudaTRT      := SuperGetMV("MV_MUDATRT",.F.,.T.)
Local cDropTRW      := ""
Local cLinhaTRW     := ""
Local cTableTRW     := If(lMudaTRT, "TRW"+SM0->M0_CODIGO+"0"+"_SP", "TRW"+SM0->M0_CODIGO+"0")           
Local cHoraLc		:= Time()

Local nRecCT2		:= 0
Local nTmpRecno		:= 0
Local lUseProc   	:= If( FindFunction( "CtbVerTmpBD" ), CtbVerTmpBD(), .F.)

Default lSimula		:= .F.
Default cTabCTK		:= "CTK"
Default cTabCT2		:= "CT2"

Default cHistLote	:= ""
Default cMoedDoc	:= ""
Default cCritDoc	:= ""
Default dDatTaxDoc	:= STOD("")
Default cTipSldDoc	:= ""
Default cLivDia		:= ""
Default cNroDia		:= ""

If Type("lCt102Auto") == "U"
	lCt102Auto	:= .F.
EndIf

If Type("__aCT2LC")	<> "A"
	__aCT2LC := {}
EndIf

lSeqCorr			:= ( FindFunction( "UsaSeqCor" ) .And. UsaSeqCor()  )

CtbNumLote(nOpc,dDataLanc,@cLote,cSubLote,@cDoc,@CTF_LOCK,lSimula,cTabCTK,cTabCT2) //numero lote/sublote/documento

If _lDefTopCTB
	lTrbProc := CtbProc153(nOpc, dDatalanc, cLote, cSubLote, cDoc)
Else
	lTrbProc := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Determina o uso da funcao de aglutinacao dos saldos no doc atual    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lAgruSld := CtbAgluSld(lAgruSld,cProg)

/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ VerIficação da fila de atualização dos saldos                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If __IsCtbJob .And. (nOpc == 3 .or. nOpc == 6	.or. nOpc == 7)
	aCntCVO := CVORecs( xFilial( "CVO" ) )  //sempre retorna um array com posicao 1 numerico

	If aCntCVO[1] > 0 .And. ; //posicao 1 indica a quantidade de linhas a processar na tabela CVO
		FindFunction( "CTBA192IsOn" ) .And. CTBA192IsOn( cEmpAnt )
		cPreLcto := "S"	// Manda para pre-lancamento se esta sendo executado o reprocessamento
	EndIf
EndIf
*/

BEGIN TRANSACTION   //inicio da transacao para efetuar a gravacao dos lancamentos na tabela CT2

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetua a gravacao dos lancamentos no CT2                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea( "TMP" )
TMP->( DbGoTop() )
ProcRegua(LastRec()-1+Len(aFlagCTB))

If __lConOutR
	ConOutR("*CTBGRV*|INI LEITURA TMP")		
EndIf

If !lCt102Auto 
	CtbExcLTmp() // Força a exclusão das linhas deletadas no temporario no CT2
				// Quando utiliza-se a rotina automatica, o mesmo exclui os registros com recno e recria sem os mesmo
EndIf
// Efetua a gravação dos lançamentos
If  nOpc == 3 .And. lUseProc .And. FindFunction("CTBby_Proc")
	CTBby_Proc(nOpc, lInclui, dDataLanc, cLote, cSubLote, cDoc, cFilOri, cEmpOri, cSequenc, ;
									lAglut, nContMoeda, "01", aHeader, lAltTpSld, cProg, cSeqLan, cSeqLan01, ;
									nSeqHis, cSeqHis01, @lFirstSq, lSeqCorr, @cSeqCorr, lCusto,lItem,lCLVL, ;
									nTotInf, lSimula, cTabCTK, cTabCT2,_lCTB185,__nQuantas, aTpSaldo, __lAgruSld,lTrbProc,;
									cModoClr, cPreLcto, dReproc, cHoraLc )
									
Else

	TMP->( dbGotop() )
	While ! TMP->( Eof() )
	
		lPodeExc 	:= .T.
		lContinua 	:= .T.	
	
		//Se a linha estiver deletada e nao foi incluido nada avanca registro do tmp
		If (TMP->CT2_RECNO == 0 .And. TMP->CT2_FLAG)  .Or.;
			( nOpc ==4 .And. Alltrim(cProg) $ "CTBA101#CTBA102#CTBA103#CTBA104" .And. FieldPos('MODIfIED')>0 .And. TMP->MODIfIED==0 .And. TMP->CT2_RECNO > 0 .And. !TMP->CT2_FLAG .And. !lCt102Auto)
			/* Exclui as linas não alteradas do TRW na alteraçao com procedure ctb150*/
			Ctb_TRW_(nOpC, _lCTB153, _lCTB150, xFilial("CT2"),Dtos(dDataLanc), cLote, cSubLote, cDoc, cFilOri, cEmpOri, TMP->CT2_LINHA)
			TMP->( DbDelete() )							/// apaga a linha do temporario e do trw do banco
			dbSelectArea("TMP")
			TMP->( dbSkip() )
			Loop
		EndIf
		
		aAdd(aRecTmp, aClone({}))
		
		LanceiCtb	:= .F.							// Inicializado com Falso
		If cPreLcto # Nil .And. cPreLcto # "N"
			TMP->CT2_TPSALD := "9"
		EndIf
	
		//Posiciona na tabela CT2 se fora alteracao e exclusao e carrega variavel nOpcAlt
		nOpcAlt := CtbPosiCT2(nOpc,lSimula,cTabCTK,cTabCT2)
	
		If !(cProg $ 'CTBA101,CTBA102,CTBA103') .And. __Ct105CT2 .And. __Ct105Sld .And. !lSimula
		 	If ! ExecBlock("CT105SLD")
				nMoedas := 0
				lAltSldBase := .F.
			EndIf
		EndIf
	
		nRecnoTMP	:= TMP->(Recno())
	
		// VerIficacao para identIficar se grava na moeda 01 com Valor 0.00
		lOutrMoeda   := CtbVOtMoed(nMoedas)
	
		//Se for alteracao, verIficar se o tipo de saldo da linha de lancamento foi alterado.
		If nOpc == 4 .And. TMP->CT2_TPSALD <> CT2->CT2_TPSALD
			lAltTpSld	:= .T.
			cTpSldAnt	:= CT2->CT2_TPSALD
		Else
			cTpSldAnt	:= TMP->CT2_TPSALD
		EndIf			
	
		///////////////////////////////////
		/// ZERA VARIAVEIS DA DELECAO DC=4
		///////////////////////////////////
		cSeqLan01		:= TMP->CT2_SEQLAN										//// _SEQLAN (Sequencia de Lanc) do registro deletado
		cSeqHis01		:= TMP->CT2_SEQHIS										//// _SEQHIS (Sequencia de Hist) do registro deletado
		cTpLan01		:= TMP->CT2_DC											//// _DC (Tipo do Lancamento) do registro deletado
		cMoedaDel		:= Replicate("2",nMoedas)								//// PARA CONTROLAR SE TODAS AS MOEDAS FORAM DELETADOS
		nTmpRecno		:= TMP->(Recno())
	
		If lCTKRECDES
			nPosATMP := Ascan(aCTKxCT2,{|x| x[1] == nTmpRecno })			
		EndIf
		
		//Laco para gravacao do lancamento na tabela CT2 em todas as moedas   
		For nContMoeda := 1 To nMoedas
	
			cMoeda 	:= StrZero(nContMoeda,2)
			nValor := CtbGetValor(cMoeda, @cEmpOri, @cFilOri)
			If cMoeda = '01'
				nValorAnt:= CT2->CT2_VALOR
			Else                   
				//Se for historico complementar, so gravar na moeda 01
				If TMP->CT2_DC == '4' 			//// SE O REGISTRO NO TMP FOR CONTINUACAO DE HISTORICO
					dbSelectArea( "TMP" )
					dbSkip()
					Exit						//// SAI DO FOR DE MOEDAS POIS NAO HA VALOR PARA GRAVAR
				EndIf
				// LOCALIZA O REGISTRO DO VALOR NA MOEDA CORRESPONDENTE (02,03,04,ETC)			
				nValorAnt := CtbGetVlAnt(dDataLanc,cLote,cSubLote,cDoc,If(lAltTpSld, cTpSldAnt, TMP->CT2_TPSALD)/*cTpSldAnt*/,cEmpOri,cFilOri,cMoeda,lSimula,cTabCTK,cTabCT2)
			EndIf
	
	        //armazena no array aAtuSaldos para posterior a gravacao do CT2 proceder atualizacao de saldos
			lContinua := CtbArmSald(nOpc, nOpcAlt, aAtuSaldos, nContMoeda, cMoeda, lPodeExc, aTpSaldo, lAgruSld, ;
									lTrbProc, @lAtuProc, cModoClr, dReproc, nValor, nValorAnt, lSimula, cTabCTK, cTabCT2)
			
	        If ! lContinua
	        	Exit //forca saida do for......next nContMoeda
	        EndIf
	        	
			//Se for alteracao, e estiver zerando o valor nas outras moedas, deleta o registro do lancamento existente.		
		If ( nOpc	== 4 .and. nValor = 0 .And. nValorAnt	<> 0 .and. !TMP->CT2_FLAG ) .OR. ( lCt102Auto .And. nValor = 0 .And. nValorAnt	<> 0 )
				CtbDelSqLc( If(lAltTpSld, cTpSldAnt, TMP->CT2_TPSALD),@cMoedaDel,nContMoeda,aRecTmp,dDatalanc,cLote,cSubLote,cDoc,TMP->CT2_LINHA,@cSeqLan01,@cEmpOri,@cFilOri,@cSeqHis01,@cTpLan01)
	        EndIf
	        
			// Se nao for moeda 01 grava somente se for lancamento (123) ou 
			// Se for Moeda 01 com valor zerado e tiver valores em outras moedas 
			// e se for inclusao ou alteracao (e a linha nao estiver deletada).	
			If TMP->CT2_DC <> '4' .And. nValor <= 0 ;
				.And. ( (nOpc == 4 .And. !TMP->CT2_FLAG) .Or. nOpc = 3 .Or. nOpc == 6 .Or. nOpc == 7 ) ;
				.And. ( cMoeda <> "01" .Or. (cMoeda = "01" .And. ! lOutrMoeda))
				Loop
			EndIf				
		
			If ! TMP->CT2_FLAG								/// SE NAO ESTIVER DELETADO
				If nOpc <> 5								// Inclusao / Alteracao (dIferente de exclusao)
				
					lInclui := ! CtbPesqCT2(dDataLanc,cLote,cSubLote,cDoc,TMP->CT2_LINHA,If(lAltTpSld, cTpSldAnt, TMP->CT2_TPSALD)/*cTpSld*/,TMP->CT2_EMPORI,TMP->CT2_FILORI,cMoeda,lSimula,cTabCTK,cTabCT2)
	
					nRecCT2 := CtbGrvCT2(nOpc, lInclui, dDataLanc, cLote, cSubLote, cDoc, cFilOri, cEmpOri, cSequenc, ;
								lAglut, nContMoeda, cMoeda, aHeader, lAltTpSld, cProg, cSeqLan, cSeqLan01, ;
								nSeqHis, cSeqHis01, @lFirstSq, lSeqCorr, @cSeqCorr, lCusto,lItem,lCLVL, 	;
								nTotInf, lSimula, cTabCTK, cTabCT2)
					
					cSeqLan := CT2->CT2_SEQLAN
					nSeqHis := Val(CT2->CT2_SEQHIS)
								
					If !Empty(nRecCT2)
						CtbGrvCV3(lInclui,aRecTmp,aCTKxCT2,nPosATMP,cMoeda,@cSeqLan01,@cSeqHis01,lSimula,cTabCTK,cTabCT2)
					Else
						UserException("ERRO NA GERAÇÃO DA CT2 -> Não foi possivel efetuar a geração" )
					Endif
	
				ElseIf TMP->CT2_RECNO > 0 			// Se for Exclusao de lancamento e o registro existe no CT2
					/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
					//// BLOCO PARA TRATAMENTO DA OPERAÇÃO EXLUIR (DOCUMENTO) TMP->CT2_FLAG É MANTIDO COMO REGISTRO VALIDO NO TMP (.F.)
					/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
					If nOpc == 5			// Exclusao de lancamento
						If CtbPesqCT2(dDataLanc,cLote,cSubLote,cDoc,TMP->CT2_LINHA,TMP->CT2_TPSALD/*cTpSld*/,TMP->CT2_EMPORI,TMP->CT2_FILORI,cMoeda)
							lPodeExc := CanDelCt2(nOpc,,cModoClr)						
							If lPodeExc
								/* Exclui os lancamentos complementares */
								If FindFunction("CTBLCUSO") .And. CTBLCUso()
									CTBLCDelLC(CT2->(Recno()),.T.)
								EndIf
								CtbExclCT2(aRecTmp)
							Else
								nContMoeda := nMoedas+1
								Exit								
							EndIf							
						EndIf
					EndIf                  			
					If cMoeda = '01'
						CtbDsTrvCTF(dDataLanc,cLote,cSubLote,cDoc,@CTF_LOCK)
					EndIf
		   		EndIf  
	
	  			dbSelectArea( "TMP" )
				/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				//// BLOCO PARA TRATAMENTO DOS REGISTROS DELETADOS NO TMP->CT2_FLAG == .T.
				/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
			ElseIf TMP->CT2_RECNO > 0			//// SE A LINHA ESTIVER MARCADA COMO DELETADA E O REGISTRO JA EXISTIA NO CT2
	
				dbSelectArea("CT2")             
				dbSetOrder(1)
				nOrderAnt	:= IndexOrd()
				nRecnoAnt	:= Recno()
					
				If CtbPesqCT2(dDataLanc,cLote,cSubLote,cDoc,TMP->CT2_LINHA,TMP->CT2_TPSALD/*cTpSld*/,TMP->CT2_EMPORI,TMP->CT2_FILORI,cMoeda)
					lPodeExc := CanDelCt2(nOpc,,cModoClr)						
					If lPodeExc		                            
						cSeqLan01	:= CT2->CT2_SEQLAN				
						cSeqHis01	:= CT2->CT2_SEQHIS
						cTpLan01	:= CT2->CT2_DC
	
						/* Exclui os lancamentos complementares */
						If FindFunction("CTBLCUSO") .And. CTBLCUso()
							CTBLCDelLC(CT2->(Recno()),.T.)
						EndIf
						
						// DELETA A LINHA INDICADA NO TMP
						CtbExclCT2(aRecTmp)
					Else
						nContMoeda := nMoedas+1
						Exit								
					EndIf
				Else
					dbSetOrder(nOrderAnt)
					MsGoto(nRecnoAnt)				
				EndIf                 
	
				cMoedaDel	:= Left(cMoedaDel,nContMoeda-1)+"1"+Right(cMoedaDel,ABS(Len(cMoedaDel)-(nContMoeda)))
				        
				If cTpLan01 <> "4" .and. cMoeda = StrZero(nMoedas,2) .And. At("2",cMoedaDel) <= 0 //Se esta for a a ultima moeda. //// SO DELETA AS CONTINUACOES SE ERA REGISTRO DE LANCAMENTO (123)
					CtbDElseqL(aRecTmp,dDatalanc,cLote,cSubLote,cDoc,cSeqLan01,cEmpOri,cFilOri, cSeqHis01)				
				EndIf
			
			EndIf
	
			LanceiCtb := .T. 				// Flag indicativo de que contabilizou
			nOpcAlt	:= nOpc
		Next	//nContMoeda
	
		dbSelectArea("TMP")      
		MsGoto(nRecnoTMP)
		dbSkip()
		
		lAltTpSld	:= .F.
	
		//Alimenta as variaveis cEmpori e cFilori com a empresa/filial corrente. Se o proximo lancamento
		//for historico complementar, devera manter o empori/filori da empresa/filial origem. 
		If TMP->CT2_DC <> '4'
			cEmpOri	:= cEmpAnt  
			cFilOri	:= cFilAnt
		EndIf       	
	Enddo
	
Endif

If __lConOutR
	ConOutR("*CTBGRV*|INI FLAGS _LA")          
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetua a atualização dos flags de contabilização + Correlativo      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CtbEftCorr(aFlagCTB,aCTKxCT2,lSeqCorr,cSeqCorr,aSeqDiario,@cSeqDiario,aRecTmp)

If __lConOutR
	ConOutR("*CTBGRV*|END FLAGS _LA")
EndIf

END TRANSACTION

// deve estar fora da transação principal do ctb
CtbShwMsgSq(cSeqDiario) // exibe a mensagem para o usuario do numero da sequencia gerada

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetua a atualização dos flags de contabilização                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua(Len(aAtuSaldos))
If __lConOutR
	ConOutR("*CTBGRV*|INI ARRAY SLD")          
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetua a atualização dos saldos fora da transacao dos lancamentos   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lSimula
	CtbPrSaldo(nOpc,cProg,aAtuSaldos,cLote,cSubLote,cDoc,dDataLanc,lCusto,lItem,lClVL,lTrbProc,cHistLote,cMoedDoc,cCritDoc,dDatTaxDoc,cTipSldDoc,cLivDia,cNroDia)
EndIf

If __lConOutR                                           		
	ConOutR("*CTBGRV*|END ARRAY SLD")
EndIf

FreeUsedCode()  //libera codigos de correla7tivos reservados pela MayIUseCode()

// Gravo o valor informado no final pois eh em relacao ao documento
If nTotInf <> Nil .And. nTotInf > 0
	CtbGrvlInf(dDataLanc,cLote,cSubLote,cDoc,"01",nTotInf,nOpc)
EndIf

//Gravo o Historico da Capa do Lote - Alteração
If cPaisLoc == "ARG" .And. X3USADO("CTC_DOCHIS") .And. !Empty(cHistLote) .And. nOpc == 4
	CtbGrvHCP(dDataLanc,cLote,cSubLote,cDoc,"01",cHistLote)
EndIf

If (nOpc == 5 .OR. nOpc == 4) .and. !(_lCTB150 .and._lCTB153 )
	CtbExclCTC(dDataLanc,cLote,cSubLote,cDoc)
EndIf

dbSelectArea("TMP")
dbSelectArea("CT2")
If lSimula
	dbSelectArea("SIX")
	dbSetOrder(1)
	dbGoTop()
	If SIX->(dbSeek("CT21"))
		cChaveCT2 := AllTrim(SIX->CHAVE)
		IndRegua("CT2", cTabCT2, cChaveCT2, , , )
	EndIf
	dbSelectArea("CT2")
Else
	dbSetOrder(1)
EndIf

If !lSimula
	CtbPcoLanc(aRecTmp)
EndIf

__cCleanLA := Nil
__cRetClean	:= "1"

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³CtbGravSaldo³ Autor ³ Pilar S. Albaladejo 			³ Data ³ 27/11/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Gravacao de Saldos                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±					  
±±³Sintaxe	 ³CtbGravSaldo(cLote,cSubLote,cDoc,dData,cTipo,cMoeda,cDebito,cCredito,   ³±±
±±³       	 ³cCustoDeb,cCustoCrd,cItemDeb,cItemCrd,cClVlDeb,cClVlCrd,nValor,cTpSald, ³±±
±±³       	 ³nOpc,cDebitoAnt,cCreditoAnt,cCustoDAnt,cCustoCAnt,cItemDAnt,cItemCAnt,  ³±±
±±³       	 ³cCLVLDAnt,cCLVLCant,nValorAnt,cTipoant,cTpSaldAnt,cMoedaAnt,lCusto,	  ³±±
±±³       	 ³lItem,lClVl,nTotInf)                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³Nenhum                                                      			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Lote                             				 			  ³±±
±±³			 ³ ExpC2 = SubLote     													  ³±±
±±³			 ³ ExpC3 = Documento   													  ³±±
±±³			 ³ ExpD1 = Data        													  ³±±
±±³			 ³ ExpC4 = Tipo do lancamento											  ³±±
±±³			 ³ ExpC5 = Moeda              											  ³±±
±±³			 ³ ExpC6 = Conta debito        											  ³±±
±±³			 ³ ExpC7 = Conta credito       											  ³±±
±±³			 ³ ExpC8 = Centro de custo debito										  ³±±
±±³			 ³ ExpC9 = Centro de custo credito										  ³±±
±±³			 ³ ExpC10= Item Debito             										  ³±±
±±³			 ³ ExpC11= Item Credito            										  ³±±
±±³			 ³ ExpC12= Classe de Valor Debito  										  ³±±
±±³			 ³ ExpC13= Classe de Valor Credito 										  ³±±
±±³			 ³ ExpN1 = Valor														  ³±±
±±³			 ³ ExpC14= Tipo de Saldo           										  ³±±
±±³			 ³ ExpN2 = Numero da Opcao escolhida					   				  ³±±
±±³			 ³ ExpC15= Conta debito anterior										  ³±±
±±³			 ³ ExpC16= Conta credito anterior										  ³±±
±±³			 ³ ExpC17= Centro de custo debito anterior								  ³±±
±±³			 ³ ExpC18= Centro de custo credito	anterior							  ³±±
±±³			 ³ ExpC19= Item Debito anterior    										  ³±±
±±³			 ³ ExpC20= Item Credito anterior   										  ³±±
±±³			 ³ ExpC21= Classe de Valor Debito anterior								  ³±±
±±³			 ³ ExpC22= Classe de Valor Credito anterior								  ³±±
±±³			 ³ ExpN3 = Valor anterior												  ³±±
±±³			 ³ ExpC22= Tipo de lancamento anterior									  ³±±
±±³			 ³ ExpC23= Tipo de Saldo anterior  										  ³±±
±±³			 ³ ExpC24= Moeda Anterior          										  ³±±
±±³			 ³ ExpL1 = Indica se atualiza centro de custo							  ³±±
±±³			 ³ ExpL2 = Indica se atualiza item               						  ³±±
±±³			 ³ ExpL3 = Indica se atualiza classe de valor							  ³±±
±±³			 ³ ExpN4 = Valor Total informado              							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbGravSaldo(cLote,cSubLote,cDoc,dData,cTipo,cMoeda,cDebito,;
					  cCredito,cCustoDeb,cCustoCrd,cItemDeb,cItemCrd,;
					  cClVlDeb,cClVlCrd,nValor,cTpSald,nOpc,cDebitoAnt,;
					  cCreditoAnt,cCustoDAnt,cCustoCAnt,cItemDAnt,;
					  cItemCAnt,cCLVLDAnt,cCLVLCAnt,nValorAnt,;
					  cTipoAnt,cTpSaldAnt,cMoedaAnt,lCusto,lItem,lClVL,nTotInf,;
					  lAtSldBase,lReproc,dDataLP,lGrvCT7,lGrvCT3,lGrvCT4,lGrvCTI,;
					  lAtuSldCT7,lAtuSldCT3,lAtuSldCT4,lAtuSldCTI, lTrbProc, cOperacao,aEntid,aEntidAnt,;
					  cHistLote,cMoedDoc,cCritDoc,dDatTaxDoc,cTipSldDoc,cLivDia,cNroDia)

Local lAltDeb		:= .F.
Local lAltCrd		:= .F.
Local lAltValor  	:= .F.
Local lAltTpSald	:= .F.
Local lAltMoeda		:= .F.
Local lAltDC		:= .F.
Local lPartDob 		:= .F.
Local lMudouSld 	:= .F.
Local lCtDeb 		:= .F.
Local lCCDeb 		:= .F.
Local lITDeb 		:= .F.
Local lCLDeb 		:= .F.
		
Local lCtCrd 		:= .F.
Local lCCCrd 		:= .F.
Local lITCrd 		:= .F.
Local lCLCrd 		:= .F.
lReproc 			:= IIf(lReproc==Nil,.F.,lReproc)
lAtSldBase 			:= IIf(lAtSldBase==Nil,(If(GetMv("MV_ATUSAL")=="S",.T.,.F.)),lAtSldBase) 
dDataLP				:= IIf(dDataLP==Nil,CTOD("  /  /  "),dDataLP)

DEFAULT lGrvCT7		:= .F.
DEFAULT lGrvCT3		:= .F.
DEFAULT lGrvCT4		:= .F.
DEFAULT lGrvCTI		:= .F.
DEFAULT lAtuSldCT7	:= .T.
DEFAULT lAtuSLdCT3	:= .T.
DEFAULT lAtuSldCT4	:= .T.
DEFAULT lAtuSldCTI	:= .T.
DEFAULT cOperacao	:= "+"
DEFAULT lTrbProc	:= .F.
DEFAULT aEntid		:= {}
DEFAULT aEntidAnt	:= {}

DEFAULT cHistLote	:= ""
DEFAULT cMoedDoc	:= ""
DEFAULT cCritDoc	:= ""
DEFAULT dDatTaxDoc	:= STOD("")
DEFAULT cTipSldDoc	:= ""
DEFAULT cLivDia		:= ""
DEFAULT cNroDia		:= ""

// SE FOR CONTINUACAO DE HISTORICO NAO ATUALIZA OS SALDOS
// E SE FOR ATUALIZACAO DE SALDOS VIA JOB NAO ATUALIZA OS SALDOS
If ( (cOperacao == "+" .And. cTipo == "4") .OR. (cOperacao == "-"  .And. cTipoAnt == "4") ) .OR. __IsCtbJob 
	Return
EndIf

If __lConOutR
	ConOutR( 'CtbGravSaldo: Iniciando o processo de gravação de saldos sem procedure. Thread: ' + Strzero( ThreadId(), 10 ) + " Usuario: " + substr(cUsername,1,10) + " Chamada: " + FunName() )
Endif

// VerIfica o que ira Recalcular/Descalcular - comparando variaveis que irão afetar a gravação do
// saldo -> Tipo Lcto, Valor, Tipo do Saldo, Moeda do Lcto. Se não houve alteração
// NÃO PODERÁ REGRAVAR!!!!!
If cOperacao == "+"
	lCtDeb := !Empty(cDebito)
	lCCDeb := !Empty(cCustoDeb)
	lITDeb := !Empty(cItemDeb) 
	lCLDeb := !Empty(cCLVLDeb) 

	lCtCrd := !Empty(cCredito)
	lCCCrd := !Empty(cCustoCrd) 
	lITCrd := !Empty(cItemCrd) 
	lCLCrd := !Empty(cCLVLCrd)

	If cTipo == "3"    
		lPartDob := .T.
	EndIf

ElseIf cOperacao == "-"
	lCtDeb := !Empty(cDebitoAnt)
	lCCDeb := !Empty(cCustoDAnt)
	lITDeb := !Empty(cItemDAnt) 
	lCLDeb := !Empty(cCLVLDAnt) 

	lCtCrd := !Empty(cCreditoAnt)
	lCCCrd := !Empty(cCustoCAnt) 
	lITCrd := !Empty(cItemCAnt) 
	lCLCrd := !Empty(cCLVLCAnt)

	If cTipoAnt == "3"
		lPartDob	:= .T.
	EndIf	

EndIf
	
If nOpc == 5			/// SE FOR EXCLUSAO SEMPRE VAI ATUALIZAR OS SALDOS (APAGAR)

	If cTipoAnt $ "1/3"
		lAltDeb := .T.
	EndIf
	If cTipoAnt $ "2/3"
		lAltCrd := .T.
	EndIf
	
ElseIf nOpc == 3 .Or. nOpc == 6 .Or. nOpc == 7		/// SE FOR INCLUSAO OU COPIA SEMPRE VAI ATUALIZAR OS SALDOS (ADICIONAR)

	If cTipo $ "1/3"
		lAltDeb := .T.
	EndIf
	If cTipo $ "2/3"
		lAltCrd := .T.
	EndIf
	
ElseIf nOpc == 4						/// SE FOR ALTERACAO VERIfICA AS CONDICOES PARA ATUALIZAR (ADICIONAR)

	lAltValor 	:= nValor <> nValorAnt
	lAltTpSald	:= cTpSald <> cTpSaldAnt
	lAltMoeda	:= cMoeda <> cMoedaAnt
	lAltDC		:= cTipo <> cTipoAnt
	
	If lAltValor .or. lAltTpSald .or. lAltMoeda .or. lAltDC

		If cOperacao == "+"

			If cTipo $ "1/3"
				lAltDeb := .T.
			EndIf
			If cTipo $ "2/3"
				lAltCrd := .T.
			EndIf

		ElseIf cOperacao == "-"

			If cTipoAnt $ "1/3"
				lAltDeb := .T.
			EndIf
			If cTipoAnt $ "2/3"
				lAltCrd := .T.
			EndIf

		EndIf
	
	Else	

		lCtDeb := lCtDeb .and. cDebito	 	<> cDebitoAnt
		lCCDeb := lCCDeb .and. cCustoDeb 	<> cCustoDAnt
		lITDeb := lITDeb .and. cItemDeb	 	<> cItemDAnt
		lCLDeb := lCLDeb .and. cClVlDeb 	<> cCLVLDAnt
	
	    lCtCrd := lCtCrd .and. cCredito		<> cCreditoAnt
		lCCCrd := lCCCrd .and. cCustoCrd 	<> cCustoCAnt	
		lITCrd := lITCrd .and. cItemCrd		<> cItemCAnt
		lCLCrd := lCLCrd .and. cClVlCrd		<> cCLVLCAnt

		If cOperacao == "+"

			If cTipo $ "1/3" .and. (lCtDeb .or. lCcDeb .or. lItDeb .or. lClDeb )
				lAltDeb := .T.
			EndIf
			If cTipo $ "2/3" .and. (lCtCrd .or. lCcCrd .or. lItCrd .or. lClCrd )
				lAltCrd := .T.
			EndIf

		ElseIf cOperacao == "-"

			If cTipoAnt $ "1/3" .and. (lCtDeb .or. lCcDeb .or. lItDeb .or. lClDeb )
				lAltDeb := .T.
			EndIf
			If cTipoAnt $ "2/3" .and. (lCtCrd .or. lCcCrd .or. lItCrd .or. lClCrd )
				lAltCrd := .T.
			EndIf

		EndIf

	EndIf

EndIf

// Saldos de Lote
If lAtSldBase .And. cOperacao == "+"
	BEGIN TRANSACTION
	If cTipo $ "1/3"
		GravaCT6(cLote,cSubLote,"1",dData,cMoeda,nValor,cTpSald,lPartDob,cOperacao)
	EndIf
	
	If cTipo $ "2/3"
		GravaCT6(cLote,cSubLote,"2",dData,cMoeda,nValor,cTpSald,lPartDob,cOperacao)
	EndIf
	
	// Saldos de Documento
	If cTipo $ "1/3"
		GravaCTC(cLote,cSubLote,cDoc,"1",dData,cMoeda,nValor,cTpSald,lPartDob,cOperacao,,,cHistLote,cMoedDoc,cCritDoc,dDatTaxDoc,cTipSldDoc,cLivDia,cNroDia)
	EndIf
	
	If cTipo $ "2/3"
		GravaCTC(cLote,cSubLote,cDoc,"2",dData,cMoeda,nValor,cTpSald,lPartDob,cOperacao,,,cHistLote,cMoedDoc,cCritDoc,dDatTaxDoc,cTipSldDoc,cLivDia,cNroDia)
	EndIf

	END TRANSACTION
	
ElseIf lAtSldBase .And. cOperacao == "-"

	// Desgravacao de Saldos de Lote
	BEGIN TRANSACTION

	// subtrai o saldo atual da conta no ct6
	If cTipoAnt $ '1/3'
		//DsGravaCT6(cLote,cSubLote,"1",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lPartDob)
		GravaCT6(cLote,cSubLote,"1",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lPartDob, cOperacao)
	EndIf
	If cTipoAnt $ '2/3'
		//DsGravaCT6(cLote,cSubLote,"2",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lPartDob)
		GravaCT6(cLote,cSubLote,"2",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lPartDob,cOperacao)
	EndIf

	// subtrai o saldo atual da conta no ctc
	If cTipoAnt $ '1/3'
		//DsGravaCTC(cLote,cSubLote,cDoc,"1",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lPartDob)
		GravaCTC(cLote,cSubLote,cDoc,"1",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lPartDob,cOperacao,,,cHistLote,cMoedDoc,cCritDoc,dDatTaxDoc,cTipSldDoc,cLivDia,cNroDia)
	EndIf
	If cTipoAnt $ '2/3'
		//DsGravaCTC(cLote,cSubLote,cDoc,"2",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lPartDob)
		GravaCTC(cLote,cSubLote,cDoc,"2",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lPartDob,cOperacao,,,cHistLote,cMoedDoc,cCritDoc,dDatTaxDoc,cTipSldDoc,cLivDia,cNroDia)
	EndIf

	END TRANSACTION
EndIf	   

If	!__IsCtbJob .And. cOperacao == "+"

	If lPartDob .And. lAltDeb .And. lAltCrd .And. cTpSald != D_PRELAN
	
		If lAtuSldCT7 .And. lCtDeb .And. lCtCrd
			If lAtSldBase
				GRAVACT7(nOpc,cDebito,cCredito,cTipo,dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,/*lZera*/,dDataLP,lTrbProc,cOperacao)
			Else
				lMudouSld	:= .T.
			EndIf		
		EndIf		
	
		// Saldos de Centro de Custo
		If lCusto .And. lAtuSldCT3 .And. ( lCtDeb .or. lCCDeb )
			If lAtSldBase
				//GravaCT3(cDebito,cCustoDeb,"1",dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,,dDataLP,lTrbProc)
				GRAVACT3(cDebito,cCustoDeb,cCredito,cCustoCrd,cTipo,dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,,dDataLP,nOpc,lTrbProc,cOperacao)
		 		//Se nao existir nenhum dos pontos de entrada de atualizacao de saldos.
				If !lGrvCT7 .And. !lGrvCT3 .And. !lGrvCT4 .And. !lGrvCTI
					//Atualiza Flag de Saldos Compostos							
					AtuFlgCmp(dData,"CTT",cCustoDeb,cMoeda,cTpSald)
				EndIf					
			Else
				lMudouSld	:= .T.
			EndIf
		EndIf	
				// Saldos de Itens Contabeis
				If lItem .And. lAtuSldCT4
					If lCtDeb .or. lCCDeb .or. lItDeb
						If lAtSldBase
							//GravaCT4(cDebito,cCustoDeb,cItemDeb,"1",dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,,dDataLP,lTrbProc)
							GRAVACT4(cDebito,cCustoDeb,cItemDeb,cCredito,cCustoCrd,cItemCrd,cTipo,dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,,dDataLP,nOpc,lTrbProc,cOperacao)
			   				//Se nao existir nenhum dos pontos de entrada de atualizacao de saldos.
							If !lGrvCT7 .And. !lGrvCT3 .And. !lGrvCT4 .And. !lGrvCTI					
								//Atualiza Flag de Saldos Compostos			
								AtuFlgCmp(dData,"CTD",cItemDeb,cMoeda,cTpSald)					
							EndIf	
					Else
							lMudouSld	:= .T.
						EndIf
					EndIf
				EndIf	
				// Saldos Classe de Valor
				If lClvl .And. lAtuSldCTI
					If lCtDeb .or. lCCDeb .or. lItDeb .or. lClDeb
						If lAtSldBase
							//GravaCTI(cDebito,cCustoDeb,cItemDeb,cCLVLDeb,"1",dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,,dDataLP,lTrbProc)
							GRAVACTI(cDebito,cCustoDeb,cItemDeb,cClVlDeb,cCredito,cCustoCrd,cItemCrd,cClVlCrd,cTipo,dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,,dDataLP,nOpc,lTrbProc,cOperacao)		
			   				//Se nao existir nenhum dos pontos de entrada de atualizacao de saldos.
							If !lGrvCT7 .And. !lGrvCT3 .And. !lGrvCT4 .And. !lGrvCTI					
								//Atualiza Flag de Saldos Compostos		
								AtuFlgCmp(dData,"CTH",cCLVLDeb,cMoeda,cTpSald)					
							EndIf	
						Else				
							lMudouSld	:= .T.
						EndIf
					EndIf
				EndIf		

	Else
	
		If lAltDeb
			If cTpSald != D_PRELAN		// Pre-Lancamento nao controla saldos
				// Saldos de Conta
				If lAtuSldCT7 .and. lCtDeb
					If lAtSldBase
						//GravaCT7(nOpc,cDebito,"1",dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,,dDataLP,lTrbProc)
						GRAVACT7(nOpc,cDebito,""/*cContaCrd*/,"1"/*cTipo*/,dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,/*lZera*/,dDataLP,lTrbProc,cOperacao)					
					Else
						lMudouSld	:= .T.
					EndIf
				EndIf
				// Saldos de Centro de Custo
				If lCusto .And. lAtuSldCT3
					If lCtDeb .or. lCCDeb
						If lAtSldBase
							//GravaCT3(cDebito,cCustoDeb,"1",dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,,dDataLP,lTrbProc)
							GRAVACT3(cDebito,cCustoDeb,""/*cContaCrd*/,""/*cCustoCrd*/,"1"/*cTipo*/,dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,,dDataLP,nOpc,lTrbProc,cOperacao)
			
		   					//Se nao existir nenhum dos pontos de entrada de atualizacao de saldos.
							If !lGrvCT7 .And. !lGrvCT3 .And. !lGrvCT4 .And. !lGrvCTI
								//Atualiza Flag de Saldos Compostos							
								AtuFlgCmp(dData,"CTT",cCustoDeb,cMoeda,cTpSald)
							EndIf					
						Else
							lMudouSld	:= .T.
						EndIf
					EndIf
				EndIf	
				// Saldos de Itens Contabeis
				If lItem .And. lAtuSldCT4
					If lCtDeb .or. lCCDeb .or. lItDeb
						If lAtSldBase
							//GravaCT4(cDebito,cCustoDeb,cItemDeb,"1",dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,,dDataLP,lTrbProc)
							GRAVACT4(cDebito,cCustoDeb,cItemDeb,""/*cContaCrd*/,""/*cCustoCrd*/,""/*cItemCrd*/,"1"/*cTipo*/,dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,,dDataLP,nOpc,lTrbProc,cOperacao)
			   				//Se nao existir nenhum dos pontos de entrada de atualizacao de saldos.
							If !lGrvCT7 .And. !lGrvCT3 .And. !lGrvCT4 .And. !lGrvCTI					
								//Atualiza Flag de Saldos Compostos			
								AtuFlgCmp(dData,"CTD",cItemDeb,cMoeda,cTpSald)					
							EndIf	
					Else
							lMudouSld	:= .T.
						EndIf
					EndIf
				EndIf	
				// Saldos Classe de Valor
				If lClvl .And. lAtuSldCTI
					If lCtDeb .or. lCCDeb .or. lItDeb .or. lClDeb
						If lAtSldBase
							//GravaCTI(cDebito,cCustoDeb,cItemDeb,cCLVLDeb,"1",dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,,dDataLP,lTrbProc)
							GRAVACTI(cDebito,cCustoDeb,cItemDeb,cClVlDeb,""/*cCredito*/,""/*cCustoCrd*/,""/*cItemCrd*/,""/*cClVlCrd*/,"1"/*cTipo*/,dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,,dDataLP,nOpc,lTrbProc,cOperacao)		

			   				//Se nao existir nenhum dos pontos de entrada de atualizacao de saldos.
							If !lGrvCT7 .And. !lGrvCT3 .And. !lGrvCT4 .And. !lGrvCTI					
								//Atualiza Flag de Saldos Compostos		
								AtuFlgCmp(dData,"CTH",cCLVLDeb,cMoeda,cTpSald)					
							EndIf	
						Else				
							lMudouSld	:= .T.
						EndIf
					EndIf
				EndIf		
			EndIf   
		EndIf                     
		
		// Grava Saldos CREDORES
		If lAltCrd .And. cTpSald != D_PRELAN		// Pre-Lancamento nao controla saldos
			// Saldos de Conta       
			If lAtuSldCT7 .and. lCtCrd 
				If lAtSldBase			
					//GravaCT7(cCredito,"2",dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,,dDataLP,lTrbProc)
					GRAVACT7(nOpc,""/*cContaDeb*/,cCredito,"2"/*cTipo*/,dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,/*lZera*/,dDataLP,lTrbProc,cOperacao)
				Else		
					lMudouSld	:= .T.
				EndIf
			EndIf
			// Saldos de Centro de Custo
			If lCusto .And. lAtuSldCT3
				If lCtCrd .or. lCCCrd
					If lAtSldBase			
						//GravaCT3(cCredito,cCustoCrd,"2",dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,,dDataLP,lTrbProc)
						GRAVACT3(""/*cContaDeb*/,""/*cCustoDeb*/,cCredito,cCustoCrd,"2"/*cTipo*/,dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,,dDataLP,nOpc,lTrbProc,cOperacao)
						
		   				//Se nao existir nenhum dos pontos de entrada de atualizacao de saldos.
						If !lGrvCT7 .And. !lGrvCT3 .And. !lGrvCT4 .And. !lGrvCTI					
							//Atualiza Flag de Saldos Compostos		
							AtuFlgCmp(dData,"CTT",cCustoCrd,cMoeda,cTpSald)	
						EndIf				
					Else
						lMudouSld	:= .T.
					EndIf
				EndIf
			EndIf
			// Saldos de Item Contabil
			If lItem .And. lAtuSldCT4
				If lCtCrd .or. lCCCrd .or. lItCrd 
					If lAtSldBase
						//GravaCT4(cCredito,cCustoCrd,cItemCrd,"2",dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,,dDataLP,lTrbProc)
						GRAVACT4(""/*cContaDeb*/,""/*cCustoDeb*/,""/*cItemDeb*/,cCredito,cCustoCrd,cItemCrd,"2"/*cTipo*/,dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,,dDataLP,nOpc,lTrbProc,cOperacao)	
		   				//Se nao existir nenhum dos pontos de entrada de atualizacao de saldos.
						If !lGrvCT7 .And. !lGrvCT3 .And. !lGrvCT4 .And. !lGrvCTI					
							//Atualiza Flag de Saldos Compostos		
							AtuFlgCmp(dData,"CTD",cItemCrd,cMoeda,cTpSald)					
						EndIf
					Else
						lMudouSld	:= .T.
					EndIf
				EndIf
			EndIf
			// Saldos de Classe de Valor
			If lCLVL .And. lAtuSldCTI
				If lCtCrd .or. lCCCrd .or. lItCrd .or. lClCrd
					If lAtSldBase
						//GravaCTI(cCredito,cCustoCrd,cItemCrd,cCLVLCrd,"2",dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,,dDataLP,lTrbProc)
						GRAVACTI(""/*cDebito*/,""/*cCustoDeb*/,""/*cItemDeb*/,""/*cClVlDeb*/,cCredito,cCustoCrd,cItemCrd,cClVlCrd,"2"/*cTipo*/,dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,,dDataLP,nOpc,lTrbProc,cOperacao)		

		   				//Se nao existir nenhum dos pontos de entrada de atualizacao de saldos.
						If !lGrvCT7 .And. !lGrvCT3 .And. !lGrvCT4 .And. !lGrvCTI					
							//Atualiza Flag de Saldos Compostos		
							AtuFlgCmp(dData,"CTH",cCLVLCrd,cMoeda,cTpSald)					
						EndIf
		
					Else
						lMudouSld	:= .T.
					EndIf
				EndIf
			EndIf                             
		EndIf
	EndIf
	
	If lAtSldBase
		//Grava saldo do cubo
		If _lCtbIsCube .And. CtbIsCube() .And. (lAtuSldCT7 .or.lAtuSldCT3 .or. lAtuSldCT4 .or. lAtuSldCTI) .And. Len(aEntid) > 0
			CtbGravCub( nValor, cTipo, cTpSald, cMoeda, dData, cDebito, cCredito, cCustoDeb, cCustoCrd, cItemDeb, cItemCrd, cClVlDeb, cClVlCrd, aEntid)
		EndIf
	Else
		lMudouSld	:= .T.		
	EndIf			    	

ElseIf 	!__IsCtbJob .And. cOperacao == "-"

	// DesGravacao de Saldos de Contas
	If lAtuSldCT7
		If lAltDeb .and. lCtDeb 
			If lAtSldBase
				//DSGravaCT7(cDebitoAnt,"1",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,dDataLP,nOpc)
				GRAVACT7(nOpc,cDebitoAnt,""/*cContaCrd*/,"1"/*cTipo*/,dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,.F./*lZera*/,dDataLP,lTrbProc,"-"/*cOperacao*/)
			Else		
				lMudouSld	:= .T.
			EndIf
		EndIf
		If lAltCrd .and. lCtCrd
			If lAtSldBase
				//DSGravaCT7(cCreditoAnt,"2",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,dDataLP,nOpc)
				GRAVACT7(nOpc,""/*cContaDeb"*/,cCreditoAnt,"2"/*cTipo*/,dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,.F./*lZera*/,dDataLP,lTrbProc,"-"/*cOperacao*/)
			Else		
				lMudouSld	:= .T.
			EndIf
		EndIf
	EndIf
	
	// DesGravacao de Saldos de Centro de Custo
	If lCusto .And. lAtuSldCT3
	
		If lAltDeb .and. (lCtDeb .or. lCCDeb)
			If lAtSldBase
				//DSGravaCT3(cDebitoAnt,cCustoDAnt,"1",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,dDataLP,nOpc)
				GRAVACT3(cDebitoAnt,cCustoDAnt,""/*cContaCrd*/,""/*cCustoCrd*/,"1"/*cTipo*/,dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,,dDataLP,nOpc,lTrbProc,"-"/*cOperacao*/)	
		    	//Se nao existir nenhum dos pontos de entrada de atualizacao de saldos.
				If !lGrvCT7 .And. !lGrvCT3 .And. !lGrvCT4 .And. !lGrvCTI		
					If lCCDeb
						//Atualiza Flag de Saldos Compostos do Centro de Custo Debito                       		
						cChave	:= "CTT"+cMoedaAnt+cTpSaldAnt+cCustoDant+DTOS(dData)
						FlgSldComp("CTU",cChave)		
						#IfNDEF TOP	//Se for codebase atualiza o flag do CT2
							AtuFlgCmp(dData,"CTT",cCustoDAnt,cMoedaAnt,cTpSaldAnt)
						#EndIf
					EndIf
				EndIf		
			Else		
				lMudouSld	:= .T.		
			EndIf
		EndIf
			
		If lAltCrd .and. (lCtCrd .or. lCCCrd)
			If lAtSldBase
				//DSGravaCT3(cCreditoAnt,cCustoCAnt,"2",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,dDataLP,nOpc)
				GRAVACT3(""/*cContaDeb*/,""/*cCustoDeb*/,cCreditoAnt,cCustoCAnt,"2"/*cTipo*/,dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,,dDataLP,nOpc,lTrbProc,"-"/*cOperacao*/)
		    	//Se nao existir nenhum dos pontos de entrada de atualizacao de saldos.
				If !lGrvCT7 .And. !lGrvCT3 .And. !lGrvCT4 .And. !lGrvCTI		
					//Atualiza Flag de Saldos Compostos do Centro de Custo Credito		
					If lCCCrd
						cChave	:= "CTT"+cMoedaAnt+cTpSaldAnt+cCustoCant+DTOS(dData)
						FlgSldComp("CTU",cChave)				
						#IfNDEF TOP	//Se for codebase atualiza o flag do CT2
							AtuFlgCmp(dData,"CTT",cCustoCAnt,cMoedaAnt,cTpSaldAnt)
						#EndIf
					EndIf
				EndIf
		    Else
				lMudouSld	:= .T.
			EndIf		
		EndIf              	
	EndIf
	
	// DesGravacao de Saldos de Item Contabil
	If lItem .And. lAtuSldCT4
		If lAltDeb .and. (lCtDeb .or. lCCDeb .or. lItDeb) 
			If lAtSldBase
				//DSGravaCT4(cDebitoAnt,cCustoDAnt,cItemDAnt,"1",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,dDataLP,nOpc)
				GRAVACT4(cDebitoAnt,cCustoDAnt,cItemDAnt,""/*cContaCrd*/,""/*cCustoCrd*/,""/*cItemCrd*/,"1"/*cTipo*/,dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,,dDataLP,nOpc,lTrbProc,"-"/*cOperacao*/)
		    	//Se nao existir nenhum dos pontos de entrada de atualizacao de saldos.
				If !lGrvCT7 .And. !lGrvCT3 .And. !lGrvCT4 .And. !lGrvCTI			
					//Atualiza Flag de Saldos Compostos do Item Debito
					If lItDeb
						cChave	:= "CTD"+cMoedaAnt+cTpSaldAnt+cItemDAnt+DTOS(dData)
						FlgSldComp("CTU",cChave)		   
						#IfNDEF TOP	//Se for codebase atualiza o flag do CT2
							AtuFlgCmp(dData,"CTD",cItemDAnt,cMoedaAnt,cTpSaldAnt)						
						#EndIf
					EndIf
					
					//Atualiza Flag de Saldos Compostos Item/C.Custo Debito
					If lItDeb .or. lCCDeb
						cChave	:= cMoedaAnt+cTpSaldAnt+cItemDAnt+cCustoDAnt+DTOS(dData)
						FlgSldComp("CTV",cChave)				
					EndIf													
				EndIf               		
			Else
				lMudouSld	:= .T.			
			EndIf
		EndIf
			
		If lAltCrd .and. (lCtCrd .or. lCCCrd .or. lItCrd) 
			If lAtSldBase	
				//DSGravaCT4(cCreditoAnt,cCustoCAnt,cItemCAnt,"2",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,dDataLP,nOpc)
				GRAVACT4(""/*cContaDeb*/,""/*cCustoDeb*/,""/*cItemDeb*/,cCreditoAnt,cCustoCAnt,cItemCAnt,"2"/*cTipo*/,dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,,dDataLP,nOpc,lTrbProc,"-"/*cOperacao*/)
		
		    	//Se nao existir nenhum dos pontos de entrada de atualizacao de saldos.
				If !lGrvCT7 .And. !lGrvCT3 .And. !lGrvCT4 .And. !lGrvCTI			
					//Atualiza Flag de Saldos Compostos do Item Credito			
					If lItCrd
						cChave	:= "CTD"+cMoedaAnt+cTpSaldAnt+cItemCAnt+DTOS(dData)
						FlgSldComp("CTU",cChave)				            
						#IfNDEF TOP		//Se for codebase atualiza o flag do CT2
							AtuFlgCmp(dData,"CTD",cItemCAnt,cMoedaAnt,cTpSaldAnt)										
						#EndIf
					EndIf			
						//Atualiza Flag de Saldos Compostos Item/C.Custo Credito			
					If lItCrd .or. lCCCrd
						cChave	:= cMoedaAnt+cTpSaldAnt+cItemCAnt+cCustoCAnt+DTOS(dData)
						FlgSldComp("CTV",cChave)				
					EndIf		
				EndIf
			Else
				lMudouSld	:= .T.
			EndIf
		EndIf		
	EndIf
	
	// Desgravacao dos Saldos da Classe de Valor
	If lCLVL .And. lAtuSldCTI
		If lAltDeb .and. (lCtDeb .or. lCCDeb .or. lItDeb .or. lClDeb) 
			If lAtSldBase
				//DSGravaCTI(cDebitoAnt,cCustoDAnt,cItemDAnt,cCLVLDAnt,"1",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,dDataLP,nOpc)
				GRAVACTI(cDebitoAnt,cCustoDAnt,cItemDAnt,cCLVLDAnt,""/*cContaCrd*/,""/*cCustoCrd*/,""/*cItemCrd*/,""/*cClVlrCrd*/,"1"/*cTipo*/,dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,,dDataLP,nOpc,lTrbProc,"-"/*cOperacao*/)	
		    	//Se nao existir nenhum dos pontos de entrada de atualizacao de saldos.
				If !lGrvCT7 .And. !lGrvCT3 .And. !lGrvCT4 .And. !lGrvCTI
					//Atualiza Flag de Saldos Compostos da Clsse de Valor Debito
					If lClDeb
						cChave	:= "CTH"+cMoedaAnt+cTpSaldAnt+cCLVLDAnt+DTOS(dData)
						FlgSldComp("CTU",cChave)		
						#IfNDEF TOP
							AtuFlgCmp(dData,"CTH",cCLVLDAnt,cMoedaAnt,cTpSaldAnt)											
						#EndIf
					EndIf
					
					//Atualiza Flag de Saldos Compostos CL.Valor/C.Custo Debito
					If lClDeb .or. lCCDeb
						cChave	:= cMoedaAnt+cTpSaldAnt+cCLVLDAnt+cCustoDAnt+DTOS(dData)
						FlgSldComp("CTW",cChave)				
					EndIf						
				
					//Atualiza Flag de Saldos Compostos CL.Valor/Item Debito
					If lClDeb .or. lItDeb
						cChave	:= cMoedaAnt+cTpSaldAnt+cItemDAnt+cCLVLDAnt+DTOS(dData)
						FlgSldComp("CTX",cChave)				
					EndIf										
				
					//Atualiza Flag de Saldos Compostos CL.Valor/Item/C.Custo Debito
					If lClDeb .or. lItDeb .or. lCCDeb
						cChave	:= cMoedaAnt+cTpSaldAnt+cCLVLDAnt+cItemDAnt+cCustoDAnt+DTOS(dData)
						FlgSldComp("CTY",cChave)				
					EndIf									
				EndIf
			Else
				lMudouSld	:= .T.
			EndIf
		EndIf		
	
		If lAltCrd .and. (lCtCrd .or. lCCCrd .or. lItCrd .or. lClCrd) 
			If lAtSldBase
				//DSGravaCTI(cCreditoAnt,cCustoCAnt,cItemCAnt,cCLVLCAnt,"2",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,dDataLP,nOpc)
				GRAVACTI(""/*cContaDeb*/,""/*cCustoDeb*/,""/*cItemDeb*/,""/*cClVlrDeb*/,cCreditoAnt,cCustoCAnt,cItemCAnt,cCLVLCAnt,"2"/*cTipo*/,dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,,dDataLP,nOpc,lTrbProc,"-"/*cOperacao*/)
				
	   			//Se nao existir nenhum dos pontos de entrada de atualizacao de saldos.
				If !lGrvCT7 .And. !lGrvCT3 .And. !lGrvCT4 .And. !lGrvCTI
					//Atualiza Flag de Saldos Compostos da Clsse de Valor Credito
					If lClCrd
						cChave	:= "CTH"+cMoedaAnt+cTpSaldAnt+cCLVLCAnt+DTOS(dData)
						FlgSldComp("CTU",cChave)  
						#IfNDEF TOP
							AtuFlgCmp(dData,"CTH",cCLVLCAnt,cMoedaAnt,cTpSaldAnt)													
						#EndIf
					EndIf
					
					//Atualiza Flag de Saldos Compostos CL.Valor/C.Custo Credito
					If lClCrd .or. lCCCrd			
						cChave	:= cMoedaAnt+cTpSaldAnt+cCLVLCAnt+cCustoCAnt+DTOS(dData)
						FlgSldComp("CTW",cChave)				
					EndIf								
				
					//Atualiza Flag de Saldos Compostos CL.Valor/Item Credito
					If lClCrd .or. lItCrd							
						cChave	:= cMoedaAnt+cTpSaldAnt+cItemCAnt+cCLVLCAnt+DTOS(dData)
						FlgSldComp("CTX",cChave)				
					EndIf								
				
					//Atualiza Flag de Saldos Compostos CL.Valor/Item./C.Custo Credito
					If lClCrd .or. lItCrd .or. lCCCrd
						cChave	:= cMoedaAnt+cTpSaldAnt+cCLVLCAnt+cItemCAnt+cCustoCAnt+DTOS(dData)
						FlgSldComp("CTY",cChave)				
					EndIf			
				EndIf
			Else
				lMudouSld	:= .T.		
			EndIf			    	
		EndIf
	EndIf	

	If lAtSldBase
		//desgrava saldo do cubo
		If _lCtbIsCube .And. CtbIsCube() .And. (lAtuSldCT7 .or.lAtuSldCT3 .or. lAtuSldCT4 .or. lAtuSldCTI)
			CtbDsGrCub( nValorAnt, cTipoAnt, cTpSaldAnt, cMoedaAnt, dData, cDebitoAnt, cCreditoAnt, cCustoDAnt, cCustoCAnt, cItemDAnt, cItemCAnt, cCLVLDAnt, cCLVLCAnt, aEntidAnt)
		EndIf
	Else
		lMudouSld	:= .T.		
	EndIf			    	
EndIf

If  ( cOperacao == "+" .And. nTotInf <> Nil ) .OR. ;
	( cOperacao == "-" .And. nTotInf <> Nil .And. nOpc = 5 )
	BEGIN TRANSACTION
	CtbGrvlInf(dData,cLote,cSubLote,cDoc,cMoeda,nTotInf,nOpc)
	END TRANSACTION
EndIf

//Atualiza a ultima data de atualização do saldo
If lMudouSld .And. !lAtSldBase .And. !__IsCtbJob
	If cOperacao == "+"
		AtuCv7Date(cTpSald,cMoeda,dData)
	ElseIf cOperacao == "-"
		AtuCv7Date(cTpSaldAnt,cMoedaAnt,dData)
	EndIf	
EndIf

If __lConOutR
	ConOutR( 'CtbGravSaldo: Finalizando o processo de gravação de saldos sem procedure. Thread: ' + Strzero( ThreadId(), 10 ) + " Usuario: " + substr(cUsername,1,10) + " Chamada: " + FunName() )
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbGravCubºAutor  ³Microsiga           º Data ³  16/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava saldo do cubo (soma)                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CtbGravCub( nValor, cTipo, cTpSald, cMoeda, dData, cDebito, cCredito, cCustoDeb, cCustoCrd, cItemDeb, cItemCrd, cClVlDeb, cClVlCrd, aEntid)
Local cAliasAux := Alias()
Local cQuery 	:= ""
Local nEntid 

Local aEntidAux := {}

Default aEntid	:= {}

If _lDefTopCTB
	If nQtdEntid == NIL
		nQtdEntid:= If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor
	EndIf	 

	If oConjCubos == NIL
		oConjCubos := Ctb_Load_Cubes()
	EndIf	 

	aAdd( aEntidAux, { cDebito, "CT2_DEBITO", cCredito, "CT2_CREDIT" } )
	aAdd( aEntidAux, { cCustoDeb, "CT2_CCD", cCustoCrd, "CT2_CCC" } )
	aAdd( aEntidAux, { cItemDeb, "CT2_ITEMD",cItemCrd, "CT2_ITEMC" } )
	aAdd( aEntidAux, { cClVlDeb, "CT2_CLVLDB", cClVlCrd, "CT2_CLVLCR" } )

	If !Empty( aEntid )
		For nEntid := 1 TO ( nQtdEntid - 4 ) // quatro entidades sai padrao Conta/Centro Custo/Item Contabil/Classe de Valor
			aAdd(aEntidAux, { aEntid[nEntid, 1], "CT2_EC"+StrZero(nEntid+4,2)+"DB", aEntid[nEntid, 2], "CT2_EC"+StrZero(nEntid+4,2)+"CR"} )
		Next
	EndIf

	For nEntid := 1 TO Len( aEntidAux )
		cQuery += If( nEntid == 1, " SELECT ", "")
		cQuery += "'"+aEntidAux[nEntid, 1]+"' "+aEntidAux[nEntid, 2]+", "
		cQuery += "'"+aEntidAux[nEntid, 3]+"' "+aEntidAux[nEntid, 4]+", "		
	Next
	cQuery += Str(nValor,TamSX3('CT2_VALOR')[1],TamSX3('CT2_VALOR')[2]) + " CT2_VALOR, "
	cQuery += "'"+cTipo+"'" + " CT2_DC, "
	cQuery += "'"+cTpSald+"'" + " CT2_TPSALD, "
	cQuery += "'"+cMoeda+"'" + " CT2_MOEDLC, "
	cQuery += "'"+DTOS(dData)+"'" + " CT2_DATA, "
	cQuery += " MAX(R_E_C_N_O_) RECNO "  //para pegar soh um registro da CT0
	cQuery += " FROM "+RetSqlName("CT0")

	ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "_TMPCT2_", .T., .T. )
	TcSetField("_TMPCT2_","CT2_DATA","D",8,0)
	TcSetField("_TMPCT2_","CT2_VALOR","N",TamSX3('CT2_VALOR')[1],TamSX3('CT2_VALOR')[2])

	Ctb_Run_Cubes(oConjCubos,"_TMPCT2_"/*cAliasMov*/,"+"/*cOperacao*/)   //grava saldo nos cubos

	dbSelectArea("_TMPCT2_")
	dbCloseArea()

	dbSelectArea(cAliasAux)
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³GravaCtC  ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava Totais do Documento Contabil                        	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GRAVACTC(cLote,cSubLote,cDoc,cTipo,dData,cMoeda,nValor,cTpSald)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Lote do Lancamento Contabil                      	 ³±±
±±³          ³ ExpC2 = Sub-Lote do Lancamento Contabil              	     ³±±
±±³          ³ ExpC3 = Documento do Lancamento Contabil          	         ³±±
±±³          ³ ExpC4 = Tipo do Lancamento Contabil                  	     ³±± 
±±³          ³ ExpC5 = Tipo do Lancamento Contabil                  	     ³±±
±±³          ³ ExpD1 = Data do Lancamento Contabil              	         ³±±
±±³          ³ ExpN6 = Valor do Lancamento Contabil        		          	 ³±±
±±³          ³ ExpC7 = Tipo do saldo                                     	 ³±±
±±³          ³ 1 - Real = 2 - Orcado = 3 - Gerencial = 4 - Pre-Lancamento	 ³±±
±±³          ³ lPartDob = Indica se eh partida dobrada ou nao                ³±±
±±³          ³ ExpC8 = Operacao ("+" Soma "-" Subtrai do saldo)  	         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/              //  1      2      3     4    5     6       7      8       9         10      11  12
Function GRAVACTC(cLote,cSubLote,cDoc,cTipo,dData,cMoeda,nValor,cTpSald,lPartDob,cOperacao,cLp,cSeq,cHistLote,;
					cMoedDoc,cCritDoc,dDatTaxDoc,cTipSldDoc,cLivDia,cNroDia)

Local aSaveArea		:= GetArea()
Local lInclui		:= .F.
Local nMvSoma		:= Getmv("MV_SOMA") //Determina se o lancam. tipo 3 ira ser somado 1 ou 2 vezes

Default cOperacao	:= "+"                    
Default cLp			:= CT2->CT2_LP
Default cSeq		:= CT2->CT2_SEQLAN
Default cHistLote	:= ""
Default cMoedDoc	:= ""
Default cCritDoc	:= ""
Default dDatTaxDoc	:= STOD("")
Default cTipSldDoc	:= ""
Default cLivDia		:= ""
Default cNroDia		:= ""

If cOperacao == "+" .And. nValor <= 0
	Return
EndIf	

DbSelectArea( "CTC" )
DbSetOrder( 3 )

If ! dbSeek(xFilial("CTC")+cMoeda+cTpSald+cLote+cSubLote+cDoc+Dtos(dData))
	If cOperacao == "-"
		Return                                           	
	EndIf	
	lInclui := .T.
Else
	lInclui := .F.                           		
EndIf

If cOperacao == "+" 
	// Nao ha registro para o dia -> cria!!
	If lInclui
		RecLock( "CTC", .t. )
		CTC->CTC_FILIAL 	:= xFilial("CTC")
		CTC->CTC_DATA		:= dData
		CTC->CTC_LOTE		:= cLote
		CTC->CTC_SBLOTE		:= cSubLote
		CTC->CTC_DOC		:= cDoc
		CTC->CTC_MOEDA		:= cMoeda
		CTC->CTC_STATUS		:= "1"						// Periodo Aberto
		CTC->CTC_TPSALD		:= cTpSald					// Real / Orcado / Gerencial / Pre       
		If X3Usado("CTC_DOCHIS") .And. X3Usado("CT5_DOCHIS") .And. cPaisLoc == "EQU"
			CTC->CTC_DOCHIS	:= Posicione("CT5", 1, xFilial("CT5") + cLp + cSeq, "CT5_DOCHIS")   
		EndIf
		If cPaisLoc == "ARG"
			//Gravação das informacoes adicionais da capa do lote
			If(CTC->(FieldPos('CTC_MOEDDC')) > 0	,CTC->CTC_MOEDDC	:= cMoedDoc		,Nil) //Moeda do Documento Contabil
			If(CTC->(FieldPos('CTC_CRITDC')) > 0	,CTC->CTC_CRITDC	:= cCritDoc		,Nil) //Criterio de Conversao do Documento Contabil
			If(CTC->(FieldPos('CTC_DTTXDC')) > 0	,CTC->CTC_DTTXDC	:= dDatTaxDoc	,Nil) //Data da Taxa de Conversao do Documento Contabil
			If(CTC->(FieldPos('CTC_TPSADC')) > 0	,CTC->CTC_TPSADC	:= cTipSldDoc	,Nil) //Tipo de Saldo do Documento Contabil
			If(CTC->(FieldPos('CTC_DIACTB')) > 0	,CTC->CTC_DIACTB	:= cLivDia		,Nil) //Livro diario
			If(CTC->(FieldPos('CTC_NODIA')) > 0		,CTC->CTC_NODIA		:= cNroDia		,Nil) //Nro diario
		EndIf		
	Else
		RecLock( "CTC", .f. )
	EndIf
	
	
	// Grava valores atuais
	If cTipo == "1"
		CTC->CTC_DEBITO	:= (CTC->CTC_DEBITO + nValor)
	ElseIf cTipo == "2"
		CTC->CTC_CREDIT	:= (CTC->CTC_CREDIT + nValor)
	EndIf	      
	
	//Se o tipo do lancamento e 3, verIfica o parametro MV_SOMA:caso seja 1, soma 1 vez
	//Se for igual a 2, soma 2 vezes no valor digitado.
	
	If lPartDob
		If nMvSoma == 1 .And. cTipo == '1'        
		    CTC->CTC_DIG := CTC->CTC_DIG + nValor
		ElseIf nMvSoma == 2
			CTC->CTC_DIG := CTC->CTC_DIG + nValor
		EndIf 
	Else
	  	CTC->CTC_DIG := CTC->CTC_DIG + nValor
	EndIf

ElseIf cOperacao == "-" 

	RecLock( "CTC", .f. )
	
	// Descalcula - Subtrai valores aos ja existentes
	If cTipo == "1"
		If CTC->CTC_DEBITO < nValor
			CTC_DEBITO := 0
		Else	
			CTC->CTC_DEBITO	:= (CTC->CTC_DEBITO - nValor)
		EndIf	
	ElseIf cTipo == "2"
		If CTC->CTC_CREDIT < nValor
			CTC_CREDIT := 0
		Else
			CTC->CTC_CREDIT	:= (CTC->CTC_CREDIT - nValor)
		EndIf	
	EndIf
	
	//Se o tipo do lancamento e 3, verIfica o parametro MV_SOMA:caso seja 1, soma 1 vez
	//Se for igual a 2, soma 2 vezes no valor digitado.
	
	If lPartDob
		If nMvSoma == 1 .And. cTipo == '1'
		    CTC->CTC_DIG := CTC->CTC_DIG - nValor
		ElseIf nMvSoma == 2
			CTC->CTC_DIG := CTC->CTC_DIG - nValor
		EndIf 
	Else
	  	CTC->CTC_DIG := IIf(CTC->CTC_DIG >0,CTC->CTC_DIG - nValor,0)			
	EndIf
	     
	If CTC->CTC_DIG < 0
		CTC->CTC_DIG := 0
	EndIf
	
EndIf

If cPaisLoc == "ARG"
	//Gravação do historico da capa do lote
	If X3Usado("CTC_DOCHIS") .And. X3Usado("CT5_DOCHIS") .And. !Empty(cHistLote)
		
		//Tratamento para não exceder a capacidade de campo CTC_DOCHIS
		If Len(cHistLote) > TamSX3("CTC_DOCHIS")[1]
			cHistLote := SubStr(cHistLote,1,TamSX3("CTC_DOCHIS")[1])
		EndIf
	
		CTC->CTC_DOCHIS := cHistLote               
		
	EndIf
EndIf

MsUnlock()
FKCOMMIT()	

RestArea(aSaveArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³DsGravaCtC³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Desgrava Totais do Documento Contabil                        	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³DSGRAVACTC(cLote,cSubLote,cDoc,cTipo,dData,cMoeda,nValor,		 ³±±
±±³		 	 ³cTpSald)														 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Lote do Lancamento Contabil                      	 ³±±
±±³          ³ ExpC2 = Sub-Lote do Lancamento Contabil              	     ³±±
±±³          ³ ExpC3 = Documento do Lancamento Contabil          	         ³±±
±±³          ³ ExpC4 = Tipo do Lancamento Contabil                  	     ³±±
±±³          ³ ExpD1 = Data do Saldo                                	     ³±±
±±³          ³ ExpC5 = Moeda                                    	         ³±±
±±³          ³ ExpN6 = Valor do Lancamento Contabil        		          	 ³±±
±±³          ³ ExpC7 = Tipo do saldo                                     	 ³±±
±±³          ³ 1 - Real = 2 - Orcado = 3 - Gerencial = 4 - Pre-Lancamento	 ³±±
±±³          ³ lPartDob = Indica se eh partida dobrada ou nao                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function DSGRAVACTC(cLote,cSubLote,cDoc,cTipo,dData,cMoeda,nValor,cTpSald,lPartDob)

Local aSaveArea := GetArea()
Local nMvSoma	:= Getmv("MV_SOMA") //Determina se o lancam. tipo 3 ira ser somado 1 ou 2 vezes

DbSelectArea( "CTC" )
DbSetOrder( 3 )

If ! MsSeek(xFilial("CTC")+cMoeda+cTpSald+cLote+cSubLote+cDoc+Dtos(dData),.F.)
	// Neste caso, não há alteração de valores, pois não o documento
	Return                                                            
EndIf         
	
RecLock( "CTC", .f. )

// Descalcula - Subtrai valores aos ja existentes
If cTipo == "1"
	If CTC->CTC_DEBITO < nValor
		CTC_DEBITO := 0
	Else	
		CTC->CTC_DEBITO	:= (CTC->CTC_DEBITO - nValor)
	EndIf	
ElseIf cTipo == "2"
	If CTC->CTC_CREDIT < nValor
		CTC_CREDIT := 0
	Else
		CTC->CTC_CREDIT	:= (CTC->CTC_CREDIT - nValor)
	EndIf	
EndIf

//Se o tipo do lancamento e 3, verIfica o parametro MV_SOMA:caso seja 1, soma 1 vez
//Se for igual a 2, soma 2 vezes no valor digitado.

If lPartDob
	If nMvSoma == 1 .And. cTipo == '1'
	    CTC->CTC_DIG := CTC->CTC_DIG - nValor
	ElseIf nMvSoma == 2
		CTC->CTC_DIG := CTC->CTC_DIG - nValor
	EndIf 
Else
  	CTC->CTC_DIG := IIf(CTC->CTC_DIG >0,CTC->CTC_DIG - nValor,0)			
EndIf
     
If CTC->CTC_DIG < 0
	CTC->CTC_DIG := 0
EndIf 

MsUnlock()
FKCOMMIT()	

RestArea(aSaveArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³GravaCt6  ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava Totais do Lote Contabil                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GRAVACT6(cLote,cSubLote,cTipo,dData,cMoeda,nValor,cTpSald, ³±±
±±³			 | lPartDob)       						                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Lote do Lancamento Contabil                        ³±±
±±³          ³ ExpC2 = Sub-Lote do Lancamento Contabil                    ³±±
±±³          ³ ExpC3 = Tipo do Lancamento Contabil                        ³±±
±±³          ³ ExpD4 = Data do Lancamento Contabil                        ³±±	
±±³          ³ ExpC5 = Moeda do Lancamento Contabil                  	  ³±±
±±³          ³ ExpN1 = Valor do Lancamento Contabil                  	  ³±±
±±³          ³ ExpC6 = Tipo do saldo                                      ³±±
±±³          ³ 1 - Real = 2 - Orcado = 3 - Gerencial = 4 - Pre-Lancamento ³±±
±±³          ³ ExpL1 = Indica se eh partida dobrada ou nao                ³±±
±±³          ³ ExpC7 = cOperacao ("+" Soma "-" Subtrai do saldo           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GRAVACT6(cLote,cSubLote,cTipo,dData,cMoeda,nValor,cTpSald,lPartDob,cOperacao)

Local aSaveArea	:= GetArea()
Local lInclui		:= .F.
Local nMvSoma	  :=Getmv("MV_SOMA") //Determina se o lancam. tipo 3 ira ser somado 1 ou 2 vezes

Default cOperacao := "+"

If cOperacao == "+" .And. nValor <= 0
	Return
EndIf	

DbSelectArea( "CT6" )
DbSetOrder(3)
If !dbSeek(xFilial("CT6")+cMoeda+cTpSald+cLote+cSubLote+Dtos(dData))
	If cOperacao == "-"
		Return
	EndIf
	lInclui := .T.
Else
	lInclui := .F.
EndIf

If cOperacao == "+"

	// Nao ha registro para o dia -> cria!!
	If lInclui
		RecLock( "CT6", .t. )
		CT6->CT6_FILIAL	:= xFilial("CT6")
		CT6->CT6_DATA		:= dData
		CT6->CT6_LOTE		:= cLote
		CT6->CT6_SBLOTE		:= cSubLote
		CT6->CT6_MOEDA		:= cMoeda
		CT6->CT6_STATUS		:= "1"				// Periodo Aberto
		CT6->CT6_TPSALD		:= cTpSald			// Real / Orcado / Gerencial
	Else
		RecLock("CT6", .f.)
	EndIf
	
	If __lConOutR
		ConOutR( 'GRAVACT6: Registro da CT6 (+) travada pela thread:' + Strzero( ThreadId(), 10 ) + " Usuario: " + cUsername )
	EndIf

	// Grava valores atuais
	If cTipo == "1"
		CT6->CT6_DEBITO	:= (CT6->CT6_DEBITO + nValor)
	ElseIf cTipo == "2"
		CT6->CT6_CREDIT	:= (CT6->CT6_CREDIT + nValor)
	EndIf	                
             
	//Se o tipo do lancamento e 3, verIfica o parametro MV_SOMA:caso seja 1, soma 1 vez
	//Se for igual a 2, soma 2 vezes no valor digitado.
	If lPartDob
		If nMvSoma == 1 .And. cTipo == '1'        
		    CT6->CT6_DIG := CT6->CT6_DIG + nValor
		ElseIf nMvSoma == 2
			CT6->CT6_DIG := CT6->CT6_DIG + nValor
		EndIf 
	Else
  	  	CT6->CT6_DIG := CT6->CT6_DIG + nValor
	EndIf    

ElseIf cOperacao == "-"

	RecLock("CT6", .f.)
	// Descalcula - Subtrai valores aos ja existentes
	If cTipo == "1"
		If CT6->CT6_DEBITO < nValor
			CT6_DEBITO := 0
		Else
			CT6->CT6_DEBITO	:= (CT6->CT6_DEBITO - nValor)
		EndIf	
	ElseIf cTipo == "2"
		If CT6->CT6_CREDIT < nValor
			CT6_CREDIT := 0
		Else
			CT6->CT6_CREDIT	:= (CT6->CT6_CREDIT - nValor)
		EndIf	
	EndIf
	
	If __lConOutR
		ConOutR( 'GRAVACT6: Registro da CT6 (-) travada pela thread:' + Strzero( ThreadId(), 10 ) + " Usuario: " + cUsername )
	EndIf
	
	//Se o tipo do lancamento e 3, verIfica o parametro MV_SOMA:caso seja 1, soma 1 vez
	//Se for igual a 2, soma 2 vezes no valor digitado.
	
	If lPartDob
		If nMvSoma == 1 .And. cTipo == '1'
		    CT6->CT6_DIG := CT6->CT6_DIG - nValor
		ElseIf nMvSoma == 2
			CT6->CT6_DIG := CT6->CT6_DIG - nValor
		EndIf 
	Else
	  	CT6->CT6_DIG := IIf(CT6->CT6_DIG >0,CT6->CT6_DIG - nValor,0)			
	EndIf
	
	If CT6->CT6_DIG < 0
		CT6->CT6_DIG := 0
	EndIf

EndIf
   	
MsUnlock()        
FKCOMMIT()	

If __lConOutR
	ConOutR( 'GRAVACT6; Registro da CT6 destravada pela thread:' + Strzero( ThreadId(), 10 ) + " Usuario: " + cUsername )
EndIf
	
RestArea(aSaveArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³DsGravaCt6³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Desgrava Totais do Lote Contabil                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³DSGRAVACT6(cLote,cSubLote,cTipo,dData,cMoeda,nValor,cTpSald,³±±
±±³			 | lPartDob)       						                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Lote do Lancamento Contabil                        ³±±
±±³          ³ ExpC2 = Sub-Lote do Lancamento Contabil                    ³±±
±±³          ³ ExpC3 = Tipo do Lancamento Contabil                        ³±±
±±³          ³ ExpD4 = Data do Lancamento Contabil                        ³±±	
±±³          ³ ExpC5 = Moeda do Lancamento Contabil                  	  ³±±
±±³          ³ ExpN1 = Valor do Lancamento Contabil                  	  ³±±
±±³          ³ ExpC6 = Tipo do saldo                                      ³±±
±±³          ³ 1 - Real = 2 - Orcado = 3 - Gerencial = 4 - Pre-Lancamento ³±±
±±³          ³ ExpL1 = Indica se eh partida dobrada ou nao                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function DSGRAVACT6(cLote,cSubLote,cTipo,dData,cMoeda,nValor,cTpSald,lPartDob)

Local aSaveArea  := GetArea()
Local nMvSoma	  :=Getmv("MV_SOMA") //Determina se o lancam. tipo 3 ira ser somado 1 ou 2 vezes


DbSelectArea( "CT6" )
DbSetOrder(3)
If !dbSeek(xFilial("CT6")+cMoeda+cTpSald+cLote+cSubLote+Dtos(dData),.F.)
	Return
EndIf         
	
RecLock("CT6", .f.)

If __lConOutR
	ConOutR( 'DSGRAVACT6: Registro da CT6 travada pela thread:' + Strzero( ThreadId(), 10 ) + " Usuario: " + cUsername )
EndIf

// Descalcula - Subtrai valores aos ja existentes
If cTipo == "1"
	If CT6->CT6_DEBITO < nValor
		CT6_DEBITO := 0
	Else
		CT6->CT6_DEBITO	:= (CT6->CT6_DEBITO - nValor)
	EndIf	
ElseIf cTipo == "2"
	If CT6->CT6_CREDIT < nValor
		CT6_CREDIT := 0
	Else
		CT6->CT6_CREDIT	:= (CT6->CT6_CREDIT - nValor)
	EndIf	
EndIf

//Se o tipo do lancamento e 3, verIfica o parametro MV_SOMA:caso seja 1, soma 1 vez
//Se for igual a 2, soma 2 vezes no valor digitado.

If lPartDob
	If nMvSoma == 1 .And. cTipo == '1'
	    CT6->CT6_DIG := CT6->CT6_DIG - nValor
	ElseIf nMvSoma == 2
		CT6->CT6_DIG := CT6->CT6_DIG - nValor
	EndIf 
Else
  	CT6->CT6_DIG := IIf(CT6->CT6_DIG >0,CT6->CT6_DIG - nValor,0)			
EndIf

If CT6->CT6_DIG < 0
	CT6->CT6_DIG := 0
EndIf 
     
MsUnlock()         
FKCOMMIT()	

If __lConOutR
	ConOutR( 'DSGRAVACT6: Registro da CT6 destravada pela thread:' + Strzero( ThreadId(), 10 ) + " Usuario: " + cUsername )
EndIf

RestArea(aSaveArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³GravaCt7  ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava Saldos das Contas Contabeis e atualiza saldo dia dia ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GRAVACT7(cConta,cTipo,dData,cMoeda,nValor,cTpSald)         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Conta Contabil                                     ³±±
±±³          ³ ExpC2 = Tipo do Lancamento Contabil                        ³±±
±±³          ³ ExpD1 = Data do Lancamento Contabil                        ³±±
±±³          ³ ExpC3 = Moeda do Lancamento Contabil                       ³±±
±±³          ³ ExpN1 = Valor do Lancamento Contabil                  	  ³±±
±±³          ³ ExpC4 = Tipo do Saldo                                  	  ³±±
±±³          ³ ExpL1 = Define se foi chamado pelo Reprocessamento     	  ³±±
±±³          ³ ExpL2 = Define se o saldo basico eh atualizado na dig.lanc.³±±
±±³          ³ ExpL3 = Define se deve zerar os movimentos.            	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GRAVACT7(nOpc,cContaDeb,cContaCrd,cTipo,dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,lZera,dDataLP,lTrbProc,cOperacao)

Local aSaveArea	:= GetArea()
Local lInclui	:= .F.
Local nAntDeb	:= 0
Local nAntCrd	:= 0
Local aSldAntCT7:= {}
Local cChave	:= ""
Local aResult	:= {}
Local nX
Local cConta
Local cTipoAux
Local lDeletSald:= .F.
Local nRecCT7   := 0
Local lCposUsuCT7 := ExistBlock("CTBCT7USU")

Default cOperacao := "+"
Default lTrbProc  := .F.

lReproc 		:= IIf(lReproc==Nil,.F.,lReproc)
lAtSldBase 		:= IIf(lAtSldBase==Nil,.T.,lAtSldBase)                                                                               
lZera			:= IIf(lZera == Nil,.F.,lZera)
dDataLP		    := IIf(dDataLP == Nil, CTOD("  /  /  "), dDataLP)

If Empty(cContaDeb+cContaCrd) .Or. nValor <= 0
	Return
EndIf

DbSelectArea( "CT7" )
DbSetOrder( 1 )  

If lTrbProc .And. ExistProc("CTB180")

	aResult := TCSPEXEC( xProcedures("CTB180"), xFilial("CT7")/*cFilAux*/, cOperacao, cTipo, cContaDeb, cContaCrd, cMoeda,;
		          DTOS(dData), cTpSald, DTOS(dDataLP), nValor, IIf( _lFKInUse, '1' , '0' ) )
   	If Empty(aResult)
		MsgAlert(STR0007+"CTB180") //"Falha na chamada do processo - Gravacao de Saldos - Stored Procedure CTB180"
	EndIf

Else

	For nX := 1 TO If(cTipo=='3', 2, 1)
	
		If cTipo == '3'
		
			If nX == 1
				cConta := cContaDeb
				cTipoAux := '1'
			Else
				cConta := cContaCrd
				cTipoAux := '2'
			EndIf
			
		Else 
		
			If cTipo == '1'
				cConta := cContaDeb
				cTipoAux := '1'
			Else
				cConta := cContaCrd
				cTipoAux := '2'
			EndIf
				
		EndIf			

		If Empty(cConta)
			Loop
		EndIf

		If Empty(dDataLP)
			cChave	:= xFilial("CT7")+cMoeda+cTpSald+cConta+Dtos(dData)
		Else
			cChave	:= xFilial("CT7")+cMoeda+cTpSald+cConta+Dtos(dData)+"Z"	
		EndIf
			
		If !MsSeek(cChave,.T.)
			lInclui	:= .T.
		Else
			lInclui := .F.
			//Se nao for lancamento de zeramento e posicionar no saldo de zeramento.
			//Devera ser incluido um novo registro. 		
			If Empty(dDataLP) .And. CT7->CT7_LP == 'Z'
				lInclui := .T.			
			EndIf
		EndIf
		
		//Rotina para recuperar saldo anterior                  
		If !lInclui .And. lZera 	//Se for CTBA360.
			aSldAntCT7 := SldAntCT7(cConta,dData,cMoeda,cTpSald,,.T.)
		Else
			aSldAntCT7 := SldAntCT7(cConta,dData,cMoeda,cTpSald,,lInclui)
		EndIf                                                                 
		
		BEGIN TRANSACTION
			// Nao ha registro para o dia -> cria!!
			If lInclui
				RecLock( "CT7", .t. )
				CT7->CT7_FILIAL 	:= xFilial("CT7")
				CT7->CT7_CONTA		:= cConta
				CT7->CT7_MOEDA		:= cMoeda
				CT7->CT7_DATA		:= dData
				CT7->CT7_TPSALD		:= cTpSald					// Real / Orcado / Gerencial
				CT7->CT7_STATUS		:= "1"						// Periodo Aberto
				If !Empty(dDataLP)
					CT7->CT7_LP 	:= 'Z'						//Se for lancamento de zeramento
					CT7->CT7_DTLP	:= dDataLP
				Else
					CT7->CT7_LP			:= "N"					// Flag indicando que ainda nao foi zerado
				EndIf
			Else			
				RecLock( "CT7", .f. )
				//Se o programa for CTBA360, devo zerar os movimentos
				If lZera
					If cTipoAux == "1"
						CT7->CT7_DEBITO	:= 0
					ElseIf cTipoAux == "2"
						CT7->CT7_CREDIT	:= 0			
					EndIf
				EndIf
			EndIf
			
			nRecCT7 := CT7->(Recno())

			nAntDeb	:= aSldAntCT7[1]
			nAntCrd	:= aSldAntCT7[2]
		
			// Grava valores atuais
			// Soma valores aos ja existentes
			If cTipoAux == "1"
				If cOperacao == "-" .And. CT7->CT7_DEBITO < nValor    //se for tirar e o resultado for negativo zera
					CT7->CT7_DEBITO := 0
				Else
					CT7->CT7_DEBITO	:= (CT7->CT7_DEBITO + If(cOperacao=="+",nValor,nValor*-1) )
				EndIf
				#IfDEF TOP
					CT7->CT7_ANTDEB	:= nAntDeb
					CT7->CT7_ATUDEB	:= CT7->CT7_ANTDEB+CT7->CT7_DEBITO
					CT7->CT7_ANTCRD	:= nAntCrd
					CT7->CT7_ATUCRD	:= CT7->CT7_ANTCRD+CT7->CT7_CREDIT
				#EndIf		
			ElseIf cTipoAux == "2"
				If cOperacao == "-" .And. CT7->CT7_CREDIT < nValor    //se for tirar e o resultado for negativo zera
					CT7->CT7_CREDIT := 0
				Else	
					CT7->CT7_CREDIT	:= (CT7->CT7_CREDIT + If(cOperacao=="+",nValor,nValor*-1) )
				EndIf	
				#IfDEF TOP
					CT7->CT7_ANTCRD	:= nAntCrd
					CT7->CT7_ATUCRD	:= CT7->CT7_ANTCRD+CT7->CT7_CREDIT
					CT7->CT7_ANTDEB	:= nAntDeb
					CT7->CT7_ATUDEB	:= CT7->CT7_ANTDEB+CT7->CT7_DEBITO
				#EndIf		
			EndIf	            	
			
			//Atualiza flag de saldo basico.	
			#IfDEF TOP
				CT7->CT7_SLBASE	:= "S"
			#EndIf
			MsUnlock()
			If cOperacao == '-'
				CT7->(dbCommit())

				//Se na exclusao, zerar os valores de mov. debito e credito, deleta o registro no 
				//arquivo de saldos, pois no reprocessamento nao refaz os saldos que nao tenham 
				//lancamentos no CT2, e da dIferenca no balancete.
				If CT7->CT7_CREDIT == 0  .And. CT7->CT7_DEBITO == 0
					RecLock("CT7",.F.,.T.)
					CT7->(dbDelete())
					CT7->(MsUnlock())
					dbSelectArea("CT7")
					dbSkip()
					lDeletSald := .T.
				EndIf
			EndIf
			
		END TRANSACTION
		

		//Chama funcao que grava o saldo anterior e o saldo atual nas datas futuras
		If 		cOperacao == "+"
				GRVSLDCT7(cTipoAux,cConta,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,lReproc,lAtSldBase,,lZera,cOperacao)
				
		ElseIf 	cOperacao == "-"
							//A variavel latSldBase esta sendo passado como .T. para atualizar o flag		                               		
			If nOpc == 5	//No parametro lReproc esta sendo passado como .F. para atualizar os saldos da data para frente.
				GRVSLDCT7(cTipoAux,cConta,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,.F.,.T.,,,cOperacao)                       
			Else
				If lDeletSald
					GRVSLDCT7(cTipoAux,cConta,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,lReproc,.T.,,,cOperacao)                       		
		        Else
					GRVSLDCT7(cTipoAux,cConta,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,lReproc,lAtSldBase,,,cOperacao)                   		
		        EndIf
			EndIf
				
		EndIf
		
		If lCposUsuCT7 .And. nRecCT7 != 0
			dbSelectArea("CT7")
			MsGoto(nRecCT7)
			//ponto de entrada p/ usuario gravar campos especIficos
			ExecBlock("CTBCT7USU",.F.,.F.)
		EndIf

	Next //nX
	
EndIf

RestArea(aSaveArea)
Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³DsGravaCT7³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Desgrava Saldos das Contas Contabeis  					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³DSGRAVACT7(cConta,cTipo,dData,cMoeda,nValor,cTpSald)        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Conta Contabil                                     ³±±
±±³          ³ ExpC2 = Tipo do Lancamento Contabil                        ³±±
±±³          ³ ExpD1 = Data do Lancamento Contabil                        ³±±
±±³          ³ ExpC3 = Moeda do Lancamento Contabil                       ³±±
±±³          ³ ExpN1 = Valor do Lancamento Contabil                  	  ³±±
±±³          ³ ExpC4 = Tipo do Saldo                                  	  ³±±
±±³          ³ ExpL1 = Define se foi chamado pelo Reprocessamento     	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function DSGRAVACT7(cConta,cTipo,dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,dDataLP,nOpc)

Local aSaveArea := GetArea()
Local nAntDeb	:= 0
Local nAntCrd	:= 0
Local aSldAntCT7:= {}
Local cChave	:= ""
Local lDeletouSl:= .F.

If Empty(cConta) 
	Return
EndIf

lReproc 		:= IIf(lReproc==Nil,.F.,lReproc)
lAtSldBase		:= IIf(lAtSldBase==Nil,.T.,lAtSldBase) 

dDataLP			:= IIf(dDataLP == Nil,CTOD("  /  /  "),dDataLP )     
nOpc			:= IIf(nOpc == Nil,4,nOpc)

DbSelectArea( "CT7" )
DbSetOrder( 1 )  
If Empty(dDataLP)
	cChave	:= xFilial("CT7")+cMoeda+cTpSald+cConta+Dtos(dData)
Else
	cChave	:= xFilial("CT7")+cMoeda+cTpSald+cConta+Dtos(dData)+"Z"
EndIf                                                         

If !MsSeek(cChave,.F.)
	// Neste caso, não há alteração de valores, pois não achou a conta
	Return                                                            
Else
	//Se nao for lancamento de zeramento e posicionar no saldo de zeramento.
	//Devera ser incluido um novo registro. 		
	If Empty(dDataLP) .And. CT7->CT7_LP == 'Z'
		Return
	EndIf
EndIf	

//Rotina para recuperar saldo anterior
aSldAntCT7 := SldAntCT7(cConta,dData,cMoeda,cTpSald)

nAntDeb	:= aSldAntCT7[1]
nAntCrd	:= aSldAntCT7[2]

BEGIN TRANSACTION
// Descalcula - Subtrai valores aos ja existentes
	RecLock("CT7",.F.)
	If cTipo == "1"
		If CT7->CT7_DEBITO < nValor
			CT7->CT7_DEBITO := 0
		Else	
			CT7->CT7_DEBITO	:= (CT7->CT7_DEBITO - nValor)
			#IfDEF TOP
				CT7->CT7_ANTDEB	:= nAntDeb
				CT7->CT7_ATUDEB	:= CT7->CT7_ANTDEB+CT7->CT7_DEBITO
				CT7->CT7_ANTCRD	:= nAntCrd
				CT7->CT7_ATUCRD	:= CT7->CT7_ANTCRD+CT7->CT7_CREDIT
			#EndIf							
		EndIf	
	ElseIf cTipo == "2"
		If CT7->CT7_CREDIT < nValor
			CT7->CT7_CREDIT := 0
		Else	
			CT7->CT7_CREDIT	:= (CT7->CT7_CREDIT - nValor)
			#IfDEF TOP
				CT7->CT7_ANTCRD	:= nAntCrd
				CT7->CT7_ATUCRD	:= CT7->CT7_ANTCRD+CT7->CT7_CREDIT
				CT7->CT7_ANTDEB	:= nAntDeb
				CT7->CT7_ATUDEB	:= CT7->CT7_ANTDEB+CT7->CT7_DEBITO
			#EndIf										
		EndIf	
	EndIf
	MsUnLock()
	CT7->(dbCommit())
	//Se na exclusao, zerar os valores de mov. debito e credito, deleta o registro no 
	//arquivo de saldos, pois no reprocessamento nao refaz os saldos que nao tenham 
	//lancamentos no CT2, e da dIferenca no balancete.

	If CT7->CT7_CREDIT == 0  .And. CT7->CT7_DEBITO == 0
		RecLock("CT7",.F.,.T.)
		CT7->(dbDelete())
		CT7->(MsUnlock())
		dbSelectArea("CT7")
		dbSkip()
		lDeletouSl := .T.
	EndIf
	
END TRANSACTION
		
If lDeletouSl
	//Chama funcao que grava o saldo anterior e o saldo atual	  
	//A variavel latSldBase esta sendo passado como .T. para atualizar o flag		                               		
	If nOpc == 5	//No parametro lReproc esta sendo passado como .F. para atualizar os saldos da data para frente.
		GRVSLDCT7(cTipo,cConta,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,.F.,.T.,,,"-")                       
	Else
		GRVSLDCT7(cTipo,cConta,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,lReproc,.T.,,,"-")                       		
	EndIf
Else
	//Chama funcao que grava o saldo anterior e o saldo atual                                                           
	If nOpc == 5	//Se for exclusao de lancamento contabil, atualiza os saldos, pois o lancamento contabil eh deletado
		GRVSLDCT7(cTipo,cConta,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,.F.,.T.,,,"-")                   				
	Else
		GRVSLDCT7(cTipo,cConta,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,lReproc,lAtSldBase,,,"-")                   		
	EndIf
EndIf

RestArea(aSaveArea)

Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³GRVSLDCT7 ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava Saldo Anterior e Saldo Atual do CT7				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GRVSLDCT7(cConta,cMoeda,cTpSald,nAntDeb,nAntCrd,lReproc,	   ³±±                                                     
±±³          ³lAtSldBase,cFilX)                                       	   ³±±                                                     
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Conta Contabil                                      ³±±
±±³          ³ ExpC2 = Moeda do Lancamento Contabil                        ³±±
±±³          ³ ExpC3 = Tipo do Saldo                                       ³±±
±±³          ³ ExpN2 = Valor anterior debito                         	   ³±±
±±³          ³ ExpN3 = Valor anterioro credito                       	   ³±±
±±³          ³ ExpL1 = Define se ira atualizar os dias posteriores   	   ³±±
±±³          ³ ExpL2 = Define se devera preencher o flag de atualiz.saldos ³±±
±±³          ³ ExpC1 = Filial											   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GRVSLDCT7(cTipo,cConta,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,lReproc,lAtSldBase,cFilX,lZera,cOperacao)

Local aSaveArea		:= GetArea()
Local nRegCT7		:= Recno()

#IfDEF TOP
	Local cChave		:= ""
	Local cQuery		:= ""
	Local cGrvSldCT7	:= ""	
	Local nCountReg		:= 0               	
	Local nMax			:= 0
	Local nMin			:= 0
	Local nRecCT7		:= 0	
#EndIf

lReproc 	 		:= IIf(lReproc==Nil,.F.,lReproc)
lAtSldBase			:= IIf(lAtSldBase==Nil,.T.,lAtSldBase)                      
cFilX				:= IIf(cFilX==Nil,xFilial("CT7"),cFilX)
lZera				:= IIf(lZera == Nil,.F.,lZera)

DEFAULT cOperacao	:= "+"

// Recalcula valores
nRegCT7 := Recno()

If lReproc //Se for Reprocessamento, so deve atualizar o registro atual
	If !Eof() .And. CT7->CT7_FILIAL == cFilX .And. ;
			CT7->CT7_TPSALD == cTpSald .And. CT7->CT7_CONTA == cConta .And. ;
			CT7->CT7_MOEDA == cMoeda				
			RecLock("CT7")
			CT7->CT7_ANTDEB	:= nAntDeb 
			CT7->CT7_ANTCRD	:= nAntCrd
			CT7->CT7_ATUDEB	:= nAntDeb + CT7->CT7_DEBITO
			CT7->CT7_ATUCRD	:= nAntCrd + CT7->CT7_CREDIT                      
			//Se for Reprocessamento ou se for CTBA360, devera estar com flag de atualizado			
			//para nao precisar atualizar novamente. 
			If lAtSldBase .Or. lZera
				CT7->CT7_SLBASE	:= "S"
			Else 		   //Flag de Atualizacao de saldo,para identIficar que o
				CT7->CT7_SLBASE	:= "N"//saldo devera ser atualizado a partir desse reg.    
			EndIf
			MsUnlock()	
	EndIf
Else	
	#IfDEF TOP                             
		If !lAS400
			CT7->(dbCommit())
			cGrvSldCT7 := "cGrvSldCT7"   		
			cQuery   	:= "SELECT R_E_C_N_O_ RECNO "
			cQuery   	+=" FROM "+RetSqlName("CT7")+" CT7 "
			cQuery		+= "WHERE CT7.CT7_FILIAL = '"+cFilX+"' AND "
			cQuery   	+= "CT7.CT7_TPSALD = '"+cTpSald+"' AND "                  
			cQuery   	+= "CT7.CT7_CONTA ='"+cConta+"' AND "			
			cQuery   	+= "CT7.CT7_MOEDA ='"+cMoeda+"' AND "			
			cQuery 		+= "CT7_DATA > '"+Dtos(dData)+"' AND "		
			cQuery   	+= "D_E_L_E_T_<>'*'" 		
			cQuery   	+= "ORDER BY RECNO" 		
			cQuery		:= ChangeQuery(cQuery)   
		
			If ( Select ( cGrvSldCT7 ) <> 0 )
				dbSelectArea ( cGrvSldCT7 )
				dbCloseArea ()
			EndIf
			
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cGrvSldCT7,.T.,.F.)
			
			cQuery := "UPDATE "
			cQuery += RetSqlName("CT7")+" "				
			cQuery += "SET " 
			If cTipo = "1"
				cQuery += "CT7_ANTDEB = CT7_ANTDEB " + cOperacao + (Str(nValor,TAMSX3("CT7_ANTDEB")[1],TAMSX3("CT7_ANTDEB")[2])) +", "
				cQuery += "CT7_ATUDEB = CT7_ATUDEB " + cOperacao + (Str(nValor,TAMSX3("CT7_ATUDEB")[1],TAMSX3("CT7_ATUDEB")[2])) + " "   			
			ElseIf cTipo = "2"	
				cQuery += "CT7_ANTCRD =  CT7_ANTCRD " + cOperacao + (Str(nValor,TAMSX3("CT7_ANTCRD")[1],TAMSX3("CT7_ANTCRD")[2])) + ", "   			
				cQuery += "CT7_ATUCRD =  CT7_ATUCRD " + cOperacao + (Str(nValor,TAMSX3("CT7_ATUCRD")[1],TAMSX3("CT7_ATUCRD")[2])) + " "   			    
			EndIf
			cQuery += "WHERE CT7_FILIAL = '"+cFilX+"' AND "
			cQuery += "CT7_TPSALD = '"+cTpSald+"' AND "                           
			cQuery += "CT7_CONTA ='"+cConta+"' AND "			
			cQuery += "CT7_MOEDA ='"+cMoeda+"' AND "			
			cQuery += "CT7_DATA > '"+Dtos(dData)+"' AND "
			cQuery 	+= "D_E_L_E_T_<>'*' AND " 		
		
			While cGrvSldCT7->(!EOF())
		
				nMin := (cGrvSldCT7)->RECNO
				
				nCountReg := 0
				
				While cGrvSldCT7->(!EOF()) .and. nCountReg <= 4096
				
					nMax := (cGrvSldCT7)->RECNO
					nCountReg++
					cGrvSldCT7->(DbSkip())

				End
				
				cChave := "R_E_C_N_O_>="+Str(nMin,10,0)+" AND R_E_C_N_O_<="+Str(nMax,10,0)+""

				BEGIN TRANSACTION
				TcSqlExec(cQuery+cChave)
				END TRANSACTION
		
			End

			If ( Select ( cGrvSldCT7 ) <> 0 )
				dbSelectArea ( cGrvSldCT7 )
				dbCloseArea ()
			EndIf						

			dbSelectArea("CT7")
			nRecCT7	:= CT7->(Recno())
			dbGoto(0)
			dbGoto(nRecCT7)		
		
		Else			
	#EndIf
		While !Eof() .And. CT7->CT7_FILIAL == cFilX .And. ;
				CT7->CT7_TPSALD == cTpSald .And. CT7->CT7_CONTA == cConta .And. ;
				CT7->CT7_MOEDA == cMoeda
				RecLock("CT7")
				CT7->CT7_ANTDEB	:= nAntDeb 
				CT7->CT7_ANTCRD	:= nAntCrd
				CT7->CT7_ATUDEB	:= nAntDeb + CT7->CT7_DEBITO
				CT7->CT7_ATUCRD	:= nAntCrd + CT7->CT7_CREDIT
				CT7->CT7_SLBASE	:= "S"
				MsUnlock()
				nAntDeb 	:= CT7->CT7_ATUDEB
				nAntCrd		:= CT7->CT7_ATUCRD
				dbSkip()
		EndDo
	#IfDEF TOP
		EndIf
	#EndIf								
EndIf

RestArea(aSaveArea)

Return 


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³GravaCt3  ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava Saldos dos Centros de Custo e atualiza saldo dia dia ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GRAVACT3(cConta,cCusto,cTipo,dData,cMoeda,nValor,cTpSald)   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Conta Contabil                                     ³±±
±±³          ³ ExpC2 = Centro de Custo                                    ³±±
±±³          ³ ExpC3 = Tipo do Lancamento Contabil                        ³±±
±±³          ³ ExpD1 = Data do Lancamento Contabil                        ³±±
±±³          ³ ExpC4 = Moeda do Lancamento Contabil                       ³±±
±±³          ³ ExpN1 = Valor do Lancamento Contabil                  	  ³±±
±±³          ³ ExpC5 = Tipo do Saldo                                  	  ³±±
±±³          ³ ExpL1 = Define se foi chamado pelo Reprocessamento     	  ³±±
±±³          ³ ExpL2 = Define se Atualiza Saldo basico na dig. lancamento ³±±
±±³          ³ ExpL3 = Define se zera os movimentos.                  	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GRAVACT3(cContaDeb,cCustoDeb,cContaCrd,cCustoCrd,cTipo,dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,lZera,dDataLP,nOpc,lTrbProc,cOperacao)

Local aSaveArea	:= GetArea()
Local lInclui		:= .F.
Local nAntDeb		:= 0
Local nAntCrd		:= 0                                                    
Local aSldAntCT3	:= {}
Local cChave		:= ""
Local aResult 		:= {}
Local nX
Local cConta
Local cCusto
Local cTipoAux
Local lDeletSald:= .F.

Default cOperacao   := "+"
Default lTrbProc    := .F.

lReproc				:= IIf(lReproc == Nil,.F.,lReproc)
lAtSldBase 			:= IIf(lAtSldBase == Nil,.T.,lAtSldBase)
lZera				:= IIf(lZera == Nil,.F.,lZera)
dDataLP				:= IIf(dDataLp == Nil, CTOD("  /  /  "),dDAtaLP)

If Empty(cCustoDeb+cCustoCrd) .Or. nValor <= 0
	Return
EndIf	

DbSelectArea("CT3")
DbSetOrder(1)

If lTrbProc .And. ExistProc("CTB181")

	aResult := TCSPEXEC( xProcedures('CTB181'), xFilial("CT3")/*cFilAux*/, cOperacao, cTipo ,cContaDeb, cContaCrd, ;
						cCustoDeb, cCustoCrd, cMoeda, DTOS(dData), cTpSald, DTOS(dDataLP), nValor, IIf( _lFKInUse, '1' , '0' ) )

   	If Empty(aResult)
		MsgAlert(STR0007+"CTB181") //"Falha na chamada do processo - Gravacao de Saldos - Stored Procedure CTB181"
	EndIf

Else

	For nX := 1 TO If(cTipo == "3", 2, 1)

		If cTipo == '3'
		
			If nX == 1
				cConta := cContaDeb
				cCusto := cCustoDeb
				cTipoAux := '1'
			Else
				cConta := cContaCrd
				cCusto := cCustoCrd
				cTipoAux := '2'
			EndIf
			
		Else 
		
			If cTipo == '1'
				cConta := cContaDeb
				cCusto := cCustoDeb
				cTipoAux := '1'
			Else
				cConta := cContaCrd
				cCusto := cCustoCrd				
				cTipoAux := '2'
			EndIf
				
		EndIf			

		If Empty(cCusto)
			Loop
		EndIf
	
		If Empty(dDataLP)
			cChave	:= xFilial("CT3")+cMoeda+cTpSald+cConta+cCusto+Dtos(dData)
		Else
			cChave	:= xFilial("CT3")+cMoeda+cTpSald+cConta+cCusto+Dtos(dData)+"Z"	
		EndIf
		
		If !MsSeek(cChave)
			If cOperacao == "-"
				Return
			EndIf
			lInclui 	:= .T.
		Else
			lInclui		:= .F.
			//Se nao for lancamento de zeramento e posicionar no saldo de zeramento.
			//Devera ser incluido um novo registro. 		
			If Empty(dDataLP) .And. CT3->CT3_LP == 'Z'
				If cOperacao == "-"
					Return
				EndIf
				lInclui := .T.			
			EndIf		
		EndIf	
		
		If cOperacao == "-"
			//Rotina para recuperar saldo anterior
			aSldAntCT3 := SldAntCT3(cConta,cCusto,dData,cMoeda,cTpSald)
		Else
			//Rotina para recuperar saldo anterior
			If !lInclui .And. lZera 	//Se for CTBA360.
				aSldAntCT3 := SldAntCT3(cConta,cCusto,dData,cMoeda,cTpSald,,.T.)
			Else
				aSldAntCT3 := SldAntCT3(cConta,cCusto,dData,cMoeda,cTpSald,,lInclui)
			EndIf
		EndIf
	
		nAntDeb	:= aSldAntCT3[1]
		nAntCrd	:= aSldAntCT3[2]
		
		BEGIN TRANSACTION
			If cOperacao == "+"
				// Nao ha registro para o dia -> cria!!
				If lInclui
					RecLock("CT3",.t.)
					CT3->CT3_FILIAL	:= xFilial("CT3")
					CT3->CT3_CONTA		:= cConta
					CT3->CT3_CUSTO		:= cCusto
					CT3->CT3_MOEDA		:= cMoeda
					CT3->CT3_DATA		:= dData
					CT3->CT3_TPSALD		:= cTpSald                               
					CT3->CT3_STATUS		:= "1"					// Periodo Aberto
					If !Empty(dDataLP)
						CT3->CT3_LP			:= 'Z'				//Indica que eh saldo de zeramento
						CT3->CT3_DTLP		:= dDataLP			
					Else
						CT3->CT3_LP			:= 'N'				//Flag indicando que o saldo ainda nao foi zerado
					EndIf
				Else
					RecLock( "CT3", .f. )
					//Se for rotina de atualizacao de saldos compostos, ira zerar os saldos 
					If lZera
						If 		cTipoAux == "1"
							CT3->CT3_DEBITO	:= 0
						ElseIf 	cTipoAux == "2"
							CT3->CT3_CREDIT	:= 0			
						EndIf
					EndIf		
				EndIf
			Else
				RecLock( "CT3", .f. )
			EndIf
			
			// Grava valores atuais
			If cTipoAux == "1"
				If cOperacao == "-" .And. CT3->CT3_DEBITO < nValor
					CT3->CT3_DEBITO := 0
				Else
					CT3->CT3_DEBITO	:= CT3->CT3_DEBITO + If(cOperacao=="+", nValor, nValor*-1)
					#IfDEF TOP
					CT3->CT3_ANTDEB	:= nAntDeb
					CT3->CT3_ATUDEB	:= CT3->CT3_ANTDEB+CT3->CT3_DEBITO
					CT3->CT3_ANTCRD	:= nAntCrd
					CT3->CT3_ATUCRD	:= CT3->CT3_ANTCRD+CT3->CT3_CREDIT
					#EndIf				
				EndIf	
	
			ElseIf cTipoAux == "2"
				If cOperacao == "-" .And. CT3->CT3_CREDIT < nValor
					CT3->CT3_CREDIT := 0
				Else
					CT3->CT3_CREDIT	:= CT3->CT3_CREDIT + If(cOperacao=="+", nValor, nValor*-1) 
					#IfDEF TOP
						CT3->CT3_ANTDEB	:= nAntDeb
						CT3->CT3_ATUDEB	:= CT3->CT3_ANTDEB+CT3->CT3_DEBITO
						CT3->CT3_ANTCRD	:= nAntCrd
						CT3->CT3_ATUCRD	:= CT3->CT3_ANTCRD+CT3->CT3_CREDIT
					#EndIf				
				EndIf	
			EndIf
			
			If cOperacao == "+"	
				//Atualiza flag de saldo basico.	
				#IfDEF TOP
					CT3->CT3_SLBASE	:= "S"
				#EndIf
				MsUnlock()        			
			ElseIf cOperacao == "-"
				//Se na exclusao, zerar os valores de mov. debito e credito, deleta o registro no 
				//arquivo de saldos, pois no reprocessamento nao refaz os saldos que nao tenham 
				//lancamentos no CT2, e da dIferenca no balancete.
				If CT3->CT3_CREDIT == 0  .And. CT3->CT3_DEBITO == 0
					RecLock("CT3",.F.,.T.)
					CT3->(dbDelete())
					CT3->(MsUnlock())
					CT3->(dbCommit())
					dbSelectArea("CT3")
					dbSkip()
					lDeletSald	:= .T.
				EndIf
			
			EndIf	
		
		END TRANSACTION
		
		If cOperacao == "+"
			//Chama funcao que grava o saldo anterior e o saldo atual          
			GRVSLDCT3(cTipoAux,cConta,cCusto,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,lReproc,lAtSldBase,,lZera,"+")
		ElseIf cOperacao == "-"  
			//Chama funcao que grava o saldo anterior e o saldo atual		
			//A variavel lAtSldBase esta sendo passada como .T. para atualizar o flag
			If nOpc == 5 //Se for exclusao de lancamento contabil, atualiza os saldos da data para frente.
				GRVSLDCT3(cTipoAux,cConta,cCusto,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,.F.,.T.,,,"-")		
			Else
				If lDeletSald
					GRVSLDCT3(cTipoAux,cConta,cCusto,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,lReproc,.T.,,,"-")				
		        Else
					GRVSLDCT3(cTipoAux,cConta,cCusto,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,lReproc,lAtSldBase,,,"-")
				EndIf
			EndIf
		EndIf
    
	Next //nX
	
EndIf

RestArea(aSaveArea)

Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³DsGravaCt3³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Desgrava Saldos dos Centros de Custo 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³DSGRAVACT3(cConta,cCusto,cTipo,dData,cMoeda,nValor,cTpSald) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Conta Contabil                                     ³±±
±±³          ³ ExpC2 = Centro de Custo                                    ³±±
±±³          ³ ExpC3 = Tipo do Lancamento Contabil                        ³±±
±±³          ³ ExpD1 = Data do Lancamento Contabil                        ³±±
±±³          ³ ExpC4 = Moeda do Lancamento Contabil                       ³±±
±±³          ³ ExpN1 = Valor do Lancamento Contabil                  	  ³±±
±±³          ³ ExpC5 = Tipo do Saldo                                  	  ³±±
±±³          ³ ExpL1 = Define se foi chamado pelo Reprocessamento     	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function DSGRAVACT3(cConta,cCusto,cTipo,dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,dDataLP,nOpc)

Local aSaveArea		:= GetArea()
Local nAntDeb		:= 0
Local nAntCrd		:= 0
Local aSldAntCT3	:= {}                                                        
Local cChave		:= ""
Local lDeletouSl	:= .F.

If Empty(cCusto)
	Return
EndIf

lReproc 			:= IIf(lReproc==Nil,.F.,lReproc)
lAtSldBase			:= IIf(lAtSldBase==Nil,.T.,lAtSldBase) 
dDataLP				:= IIf(dDataLP==Nil,CTOD("  /  /  "),dDataLP)
nOpc			:= IIf(nOpc == Nil,4,nOpc)

DbSelectArea("CT3")
If Empty(dDataLP)
  cChave	:= xFilial("CT3")+cMoeda+ctpsald+cConta+cCusto+Dtos(dData)
Else
  cChave	:= xFilial("CT3")+cMoeda+ctpsald+cConta+cCusto+Dtos(dData)+"Z"
EndIf

DbSelectArea("CT3")
DbSetOrder(1)
If !MsSeek(cChave)
	Return                            
Else
	//Se nao for lancamento de zeramento e posicionar no saldo de zeramento.
	//Devera ser incluido um novo registro. 		
	If Empty(dDataLP) .And. CT3->CT3_LP == 'Z'
		Return
	EndIf		
EndIf	
    
//Rotina para recuperar saldo anterior
aSldAntCT3 := SldAntCT3(cConta,cCusto,dData,cMoeda,cTpSald)
                                                                 
nAntDeb	:= aSldAntCT3[1]
nAntCrd	:= aSldAntCT3[2]

BEGIN TRANSACTION
	// Descalcula
	RecLock("CT3")
	If cTipo == "1"
		If CT3->CT3_DEBITO < nValor
			CT3->CT3_DEBITO := 0
		Else
			CT3->CT3_DEBITO	:= (CT3->CT3_DEBITO - nValor)
			#IfDEF TOP
				CT3->CT3_ANTDEB	:= nAntDeb
				CT3->CT3_ATUDEB	:= CT3->CT3_ANTDEB+CT3->CT3_DEBITO			
				CT3->CT3_ANTCRD	:= nAntCrd
				CT3->CT3_ATUCRD	:= CT3->CT3_ANTCRD+CT3->CT3_CREDIT
			#EndIf			
		EndIf	
	ElseIf cTipo == "2"
		If CT3->CT3_CREDIT < nValor
			CT3->CT3_CREDIT := 0
		Else
			CT3->CT3_CREDIT	:= (CT3->CT3_CREDIT - nValor)
			#IfDEF TOP
				CT3->CT3_ANTCRD	:= nAntCrd
				CT3->CT3_ATUCRD	:= CT3->CT3_ANTCRD+CT3->CT3_CREDIT			
				CT3->CT3_ANTDEB	:= nAntDeb
				CT3->CT3_ATUDEB	:= CT3->CT3_ANTDEB+CT3->CT3_DEBITO
			#EndIf			
		EndIf	
	EndIf
	MsUnlock()        
	//Se na exclusao, zerar os valores de mov. debito e credito, deleta o registro no 
	//arquivo de saldos, pois no reprocessamento nao refaz os saldos que nao tenham 
	//lancamentos no CT2, e da dIferenca no balancete.
	If CT3->CT3_CREDIT == 0  .And. CT3->CT3_DEBITO == 0
		RecLock("CT3",.F.,.T.)
		CT3->(dbDelete())
		CT3->(MsUnlock())
		CT3->(dbCommit())
		dbSelectArea("CT3")
		dbSkip()
		lDeletouSl	:= .T.
	EndIf
	
END TRANSACTION

If lDeletouSl
	//Chama funcao que grava o saldo anterior e o saldo atual		
	//A variavel lAtSldBase esta sendo passada como .T. para atualizar o flag
	If nOpc == 5 //Se for exclusao de lancamento contabil, atualiza os saldos da data para frente.
		GRVSLDCT3(cTipo,cConta,cCusto,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,.F.,.T.,,,"-")		
	Else
		GRVSLDCT3(cTipo,cConta,cCusto,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,lReproc,.T.,,,"-")				
	EndIf
Else                                   
	//Chama funcao que grava o saldo anterior e o saldo atual
	If nOpc == 5//Se for exclusao de lancamento contabil, atualiza os saldos, pois o lancamento contabil eh deletado
		GRVSLDCT3(cTipo,cConta,cCusto,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,.F.,.T.,,,"-")				
	Else
		GRVSLDCT3(cTipo,cConta,cCusto,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,lReproc,lAtSldBase,,,"-")		
	EndIf
EndIf

RestArea(aSaveArea)

Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³GRVSLDCT3 ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava Saldo Anterior e Saldo Atual do CT3				    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GRVSLDCT3(cConta,cCusto,cMoeda,cTpSald,nAntDeb,nAntCrd,lReproc³±±
±±³          ³lAtSldBase,cFilX)												³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Conta Contabil                                       ³±±
±±³          ³ ExpC2 = Centro de Custo                                      ³±±
±±³          ³ ExpC3 = Moeda do Lancamento Contabil                         ³±±
±±³          ³ ExpC4 = Tipo do Saldo                                  	    ³±±
±±³          ³ ExpN1 = Valor Anterior debito                         	    ³±±
±±³          ³ ExpN2 = Valor Anterior Credito                        	    ³±±
±±³          ³ ExpL1 = Indica se deve atual.os saldos dos dias posteriores  ³±±
±±³          ³ ExpL2 = Define se devera preencher o flag de atualiz.saldos  ³±±
±±³          ³ ExpC5 = Filial                                         	    ³±±
±±³          ³ ExpL3 = Define se zera os movimentos debito/credito          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GRVSLDCT3(cTipo,cConta,cCusto,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,lReproc,lAtSldBase,cFilX,lZera,cOperacao)

Local aSaveArea		:= GetArea()
Local nRegCT3		:= Recno()                                                         

#IfDEF TOP
	Local cChave		:= ""
	Local cGrvSldCT3	:= ""
	Local cQuery		:= ""	
	Local nCountReg		:= 0	
	Local nMax			:= 0
	Local nMin			:= 0
	Local nRecCT3		:= 0	
#EndIf
lReproc 			:= IIf(lReproc==Nil,.F.,lReproc)
lAtSldBase			:= IIf(lAtSldBase==Nil,.T.,lAtSldBase) 
cFilX				:= IIf(cFilX==Nil,xFilial("CT3"),cFilX)
lZera				:= IIf(lZera == Nil,.F.,lZera)

DEFAULT cOperacao	:= "+"                                               	

nRegCT3 := Recno()
// Recalcula valores
If lReproc //Se for chamado pelo Reprocessamento so deve atualizar o registro atual.
	If !Eof() .And. CT3->CT3_FILIAL == cFilX .And. ;
			CT3->CT3_TPSALD == cTpSald .And. CT3->CT3_CONTA == cConta .And. ;
			CT3->CT3_MOEDA == cMoeda .And. CT3->CT3_CUSTO == cCusto
			RecLock("CT3")
			CT3->CT3_ANTDEB	:= nAntDeb 
			CT3->CT3_ANTCRD	:= nAntCrd
			CT3->CT3_ATUDEB	:= nAntDeb + CT3->CT3_DEBITO
			CT3->CT3_ATUCRD	:= nAntCrd + CT3->CT3_CREDIT                                  
			CT3->CT3_SLCOMP:= "N"
			//Se for Reprocessamento ou Atualizacao de Saldos compostos (CTBA360), 
			//devera estar com flag de atualizado para nao precisar atualizar novamente. 
			If lAtSldBase .Or.	lZera
				CT3->CT3_SLBASE	:= "S"
			Else 	   	   //Flag de Atualizacao de saldo,para identIficar que o
				CT3->CT3_SLBASE	:= "N"//saldo devera ser atualizado a partir desse reg.    
			EndIf	 
			MsUnlock()
	EndIf                                                                   	
Else	                                                                    
	#IfDEF TOP   
		If !lAS400
			CT3->(dbCommit())
			cGrvSldCT3 := "cGrvSldCT3"   		
			cQuery   	:= "SELECT R_E_C_N_O_ RECNO "
			cQuery   	+=" FROM "+RetSqlName("CT3")+" CT3 "
			cQuery		+= "WHERE CT3.CT3_FILIAL = '"+cFilX+"' AND "
			cQuery   	+= "CT3.CT3_TPSALD = '"+cTpSald+"' AND "        
			cQuery   	+= "CT3.CT3_CUSTO ='"+cCusto+"' AND "			          
			cQuery   	+= "CT3.CT3_CONTA ='"+cConta+"' AND "			
			cQuery   	+= "CT3.CT3_MOEDA ='"+cMoeda+"' AND "			
			cQuery 		+= "CT3_DATA > '"+Dtos(dData)+"' AND "		
			cQuery   	+= "D_E_L_E_T_<>'*' " 		
			cQuery   	+= "ORDER BY RECNO" 		
			cQuery		:= ChangeQuery(cQuery)   
		
			If ( Select ( cGrvSldCT3 ) <> 0 )
				dbSelectArea ( cGrvSldCT3 )
				dbCloseArea ()
			EndIf
			
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cGrvSldCT3,.T.,.F.)
			
			cQuery := "UPDATE "
			cQuery += RetSqlName("CT3")+" "				
			cQuery += "SET " 
			If cTipo = "1"
					cQuery += "CT3_ANTDEB = CT3_ANTDEB " + cOperacao + (Str(nValor,TAMSX3("CT3_ANTDEB")[1],TAMSX3("CT3_ANTDEB")[2])) +", "
				cQuery += "CT3_ATUDEB = CT3_ATUDEB " + cOperacao + (Str(nValor,TAMSX3("CT3_ATUDEB")[1],TAMSX3("CT3_ATUDEB")[2])) + " "   			
			ElseIf cTipo = "2"	
				cQuery += "CT3_ANTCRD =  CT3_ANTCRD " + cOperacao + (Str(nValor,TAMSX3("CT3_ANTCRD")[1],TAMSX3("CT3_ANTCRD")[2])) + ", "   			
				cQuery += "CT3_ATUCRD =  CT3_ATUCRD " + cOperacao + (Str(nValor,TAMSX3("CT3_ATUCRD")[1],TAMSX3("CT3_ATUCRD")[2])) + " "   			    
			EndIf
			cQuery += "WHERE CT3_FILIAL = '"+cFilX+"' AND "
			cQuery += "CT3_TPSALD = '"+cTpSald+"' AND "                           
			cQuery += "CT3_CONTA ='"+cConta+"' AND "			
			cQuery += "CT3_CUSTO ='"+cCusto+"' AND "			
			cQuery += "CT3_MOEDA ='"+cMoeda+"' AND "			
			cQuery += "CT3_DATA > '"+Dtos(dData)+"' AND "
			cQuery 	+= "D_E_L_E_T_<>'*' AND " 		
		
			While cGrvSldCT3->(!EOF())
		
				nMin := (cGrvSldCT3)->RECNO
				
				nCountReg := 0
				
				While cGrvSldCT3->(!EOF()) .and. nCountReg <= 4096
				
					nMax := (cGrvSldCT3)->RECNO
					nCountReg++
					cGrvSldCT3->(DbSkip())

				End
				
				cChave := "R_E_C_N_O_>="+Str(nMin,10,0)+" AND R_E_C_N_O_<="+Str(nMax,10,0)+""
				BEGIN TRANSACTION
				TcSqlExec(cQuery+cChave)
				END TRANSACTION
				
			End

			If ( Select ( cGrvSldCT3 ) <> 0 )
				dbSelectArea ( cGrvSldCT3 )
				dbCloseArea ()
			EndIf      			            

			dbSelectArea("CT3")
			nRecCT3	:= CT3->(Recno())
			dbGoto(0)
			dbGoto(nRecCT3)		
		
		Else			
	#EndIf
		While !Eof() .And. CT3->CT3_FILIAL == cFilX .And. ;
				CT3->CT3_TPSALD == cTpSald .And. CT3->CT3_CONTA == cConta .And. ;
				CT3->CT3_MOEDA == cMoeda .And. CT3->CT3_CUSTO == cCusto
			RecLock("CT3")
			CT3->CT3_ANTDEB	:= nAntDeb 
			CT3->CT3_ANTCRD	:= nAntCrd
			CT3->CT3_ATUDEB	:= nAntDeb + CT3->CT3_DEBITO
			CT3->CT3_ATUCRD	:= nAntCrd + CT3->CT3_CREDIT
			CT3->CT3_SLBASE	:= "S"
			CT3->CT3_SLCOMP := "N"
			MsUnlock()
			nAntDeb 	:= CT3->CT3_ATUDEB
			nAntCrd		:= CT3->CT3_ATUCRD
			dbSkip()
		EndDo
	#IfDEF TOP		
		EndIf
	#EndIf
EndIf
RestArea(aSaveArea)

Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³GravaCt4  ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava Saldos dos Itens Contabeis e atualiza saldo dia dia  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GRAVACT4(cConta,cCusto,cItem,cTipo,dData,cMoeda,nValor,	  ³±±
±±³			 ³cTpSald)                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Conta Contabil                                     ³±±
±±³          ³ ExpC2 = Centro de Custo                                    ³±±
±±³          ³ ExpC3 = Item Contabil                                      ³±±
±±³          ³ ExpC4 = Tipo do Lancamento Contabil                        ³±±
±±³          ³ ExpD1 = Data do Lancamento Contabil                        ³±±
±±³          ³ ExpC5 = Moeda do Lancamento Contabil                       ³±±
±±³          ³ ExpN1 = Valor do Lancamento Contabil                  	  ³±±
±±³          ³ ExpC6 = Tipo do Saldo                                  	  ³±±
±±³          ³ ExpL1 = Define se foi chamado pelo Reprocessamento     	  ³±±
±±³          ³ ExpL2 = Define se atualiza saldo basico na dig. lancamento ³±±
±±³          ³ ExpL3 = Define se zera os movimentos				     	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GRAVACT4(cContaDeb,cCustoDeb,cItemDeb,cContaCrd,cCustoCrd,cItemCrd,cTipo,dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,lZera,dDataLP,nOpc,lTrbProc,cOperacao)

Local aSaveArea		:= GetArea()
Local lInclui		:= .F.
Local nAntDeb		 := 0
Local nAntCrd	 	:= 0
Local aSldAntCT4	:= {}		
Local cChave		:= ""
Local aResult 		:= {}
Local nX
Local cConta
Local cCusto
Local cItem
Local cTipoAux
Local lDeletSald:= .F.

Default cOperacao   := "+"
Default lTrbProc    := .F.

lReproc 			:= IIf(lReproc==Nil,.F.,lReproc)
lAtSldBase			:= IIf(lAtSldBase==Nil,.T.,lAtSldBase) 
lZera				:= IIf(lZera == Nil,.F.,lZera)
dDataLP				:= IIf(dDataLP == Nil,CTOD("  /  /  "),dDataLP)

If Empty(cItemDeb+cItemCrd) .Or. nValor <= 0
	Return
EndIf	

DbSelectArea("CT4")
DbSetOrder(1)

If lTrbProc .And. ExistProc("CTB182")

	aResult := TCSPEXEC( xProcedures('CTB182'), xFilial("CT4")/*cFilAux*/, cOperacao, cTipo ,cContaDeb, cContaCrd, ;
						cCustoDeb, cCustoCrd, cItemDeb, cItemCrd, cMoeda, DTOS(dData), cTpSald, DTOS(dDataLP), ;
						nValor, IIf( _lFKInUse, '1' , '0' ) )

   	If Empty(aResult)
		MsgAlert(STR0007+"CTB182") //"Falha na chamada do processo - Gravacao de Saldos - Stored Procedure CTB182"		
	EndIf

Else

	FOR nX := 1 TO If(cTipo=="3", 2, 1)

		If cTipo == '3'
		
			If nX == 1
				cConta := cContaDeb
				cCusto := cCustoDeb
				cItem  := cItemDeb
				cTipoAux := '1'
			Else
				cConta := cContaCrd
				cCusto := cCustoCrd
				cItem  := cItemCrd				
				cTipoAux := '2'
			EndIf
			
		Else 
		
			If cTipo == '1'
				cConta := cContaDeb
				cCusto := cCustoDeb
				cItem  := cItemDeb				
				cTipoAux := '1'
			Else
				cConta := cContaCrd
				cCusto := cCustoCrd
				cItem  := cItemCrd				
				cTipoAux := '2'
			EndIf
				
		EndIf			

		If Empty(cItem)
			Loop
		EndIf

		If Empty(dDataLP)
			cChave	:= xFilial("CT4")+cMoeda+cTpSald+cConta+cCusto+cItem+Dtos(dData)
		Else
			cChave	:= xFilial("CT4")+cMoeda+cTpSald+cConta+cCusto+cItem+Dtos(dData)+"Z"	
		EndIf
		
		If !MsSeek(cChave)
			If cOperacao == "-"
				Return
			EndIf
			lInclui	:= .T.
		Else
			lInclui	:= .F.
			//Se nao for lancamento de zeramento e posicionar no saldo de zeramento.
			//Devera ser incluido um novo registro. 		
			If Empty(dDataLP) .And. CT4->CT4_LP == 'Z'
				If cOperacao == "-"
					Return
				EndIf
				lInclui := .T.			
			EndIf				
		EndIf

		If 		cOperacao == "-"
				//Rotina para recuperar saldo anterior
				aSldAntCT4 := SldAntCT4(cConta,cCusto,cItem,dData,cMoeda,cTpSald)
		ElseIf 	cOperacao == "+"
			//Rotina para recuperar saldo anterior
			If !lInclui .And. lZera 	//Se for CTBA360.
				aSldAntCT4 := SldAntCT4(cConta,cCusto,cItem,dData,cMoeda,cTpSald,,.T.)
			Else	
				aSldAntCT4 := SldAntCT4(cConta,cCusto,cItem,dData,cMoeda,cTpSald,,lInclui)
			EndIf
		EndIf
                                                                 
		nAntDeb	:= aSldAntCT4[1]
		nAntCrd	:= aSldAntCT4[2]

		BEGIN TRANSACTION

			If cOperacao == "+"		
				// Nao ha registro para o dia -> cria!!
				If lInclui
					RecLock( "CT4", .t. )
					CT4->CT4_FILIAL 	:= xFilial("CT4")
					CT4->CT4_CONTA		:= cConta
					CT4->CT4_CUSTO		:= cCusto
					CT4->CT4_ITEM		:= cItem
					CT4->CT4_MOEDA		:= cMoeda
					CT4->CT4_DATA		:= dData
					CT4->CT4_TPSALD		:= cTpSald
					CT4->CT4_STATUS		:= "1"					// Periodo Aberto
					If !Empty(dDataLP)
						CT4->CT4_LP 	:= 'Z'						//Se for lancamento de zeramento
						CT4->CT4_DTLP	:= dDataLP			
					Else
						CT4->CT4_LP		:= "N"					// Flag indicando que ainda nao foi zerado
					EndIf
				Else
					RecLock( "CT4", .f. )
					//Se for rotina de atualizacao de saldos compostos (CTBA360),
					// deve zerar os movimentos
					If lZera 
						If cTipo == "1"
							CT4->CT4_DEBITO	:= 0
						ElseIf cTipo == "2"
							CT4->CT4_CREDIT	:= 0			
						EndIf
					EndIf		
				EndIf
			ElseIf cOperacao == "-"
				RecLock( "CT4", .f. )
			EndIf
				
			// Grava valores atuais
			If cTipoAux == "1"
				If cOperacao == "-" .And. CT4->CT4_DEBITO < nValor
					CT4->CT4_DEBITO := 0
				Else
					CT4->CT4_DEBITO	:= CT4->CT4_DEBITO + If(cOperacao == "+", nValor, nValor*-1)
					#IfDEF TOP
						CT4->CT4_ANTDEB	:= nAntDeb
						CT4->CT4_ATUDEB	:= CT4->CT4_ANTDEB+CT4->CT4_DEBITO
						CT4->CT4_ANTCRD	:= nAntCrd
						CT4->CT4_ATUCRD	:= CT4->CT4_ANTCRD+CT4->CT4_CREDIT
					#EndIf
				EndIf
			ElseIf cTipoAux == "2"
				If cOperacao == "-" .And. CT4->CT4_CREDIT < nValor
					CT4->CT4_DEBITO := 0
				Else
					CT4->CT4_CREDIT	:= CT4->CT4_CREDIT + If(cOperacao=="+", nValor, nValor*-1)
					#IfDEF TOP
						CT4->CT4_ANTDEB	:= nAntDeb
						CT4->CT4_ATUDEB	:= CT4->CT4_ANTDEB+CT4->CT4_DEBITO
						CT4->CT4_ANTCRD	:= nAntCrd
						CT4->CT4_ATUCRD	:= CT4->CT4_ANTCRD+CT4->CT4_CREDIT
					#EndIf				
				EndIf
			EndIf

			If cOperacao == "+"	
				//Atualiza flag de saldo basico.	
				#IfDEF TOP
					CT4->CT4_SLBASE	:= "S"
				#EndIf	
				MsUnlock()
			ElseIf cOperacao == "-"
				//Se na exclusao, zerar os valores de mov. debito e credito, deleta o registro no 
				//arquivo de saldos, pois no reprocessamento nao refaz os saldos que nao tenham 
				//lancamentos no CT2, e da dIferenca no balancete.
				If CT4->CT4_CREDIT == 0  .And. CT4->CT4_DEBITO == 0
					RecLock("CT4",.F.,.T.)
					CT4->(dbDelete())
					CT4->(MsUnlock())
					CT4->(dbCommit())
					dbSelectArea("CT4")
					dbSkip()
					lDeletSald	:= .T.
				EndIf
			EndIf

		END TRANSACTION

		If cOperacao == "+"
			//Chama funcao que grava o saldo anterior e o saldo atual
			GRVSLDCT4(cTipoAux,cConta,cCusto,cItem,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,lReproc,lAtSldBase,,lZera,"+")
		ElseIf cOperacao == "-" 
			//Chama funcao que grava o saldo anterior e o saldo atual		
			//A variavel lAtSldBase esta sendo passada como .T. para atualizar o flag
			If nOpc == 5
				GRVSLDCT4(cTipo,cConta,cCusto,cItem,cMoeda,cTpSald,dData,nvAlor,nAntDeb,nAntCrd,.F.,.T.,,,"-")
			Else
				If lDeletSald
					GRVSLDCT4(cTipo,cConta,cCusto,cItem,cMoeda,cTpSald,dData,nvAlor,nAntDeb,nAntCrd,lReproc,.T.,,,"-")		
		    	Else
					GRVSLDCT4(cTipo,cConta,cCusto,cItem,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,lReproc,lAtSldBase,,,"-")		
				EndIf
			EndIf
		EndIf
		
	Next  //nX

EndIf

RestArea(aSaveArea)

Return                                    

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³DsGravaCt4| Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Desgrava Saldos dos Itens Contabeis.						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³DSGRAVACT4(cConta,cCusto,cItem,cTipo,dData,cMoeda,nValor,	  ³±±
±±³			 ³cTpSald)                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Conta Contabil                                     ³±±
±±³          ³ ExpC2 = Centro de Custo                                    ³±±
±±³          ³ ExpC3 = Item Contabil                                      ³±±
±±³          ³ ExpC4 = Tipo do Lancamento Contabil                        ³±±
±±³          ³ ExpD1 = Data do Lancamento Contabil                        ³±±
±±³          ³ ExpC5 = Moeda do Lancamento Contabil                       ³±±
±±³          ³ ExpN1 = Valor do Lancamento Contabil                  	  ³±±
±±³          ³ ExpC6 = Tipo do Saldo                                  	  ³±±
±±³          ³ ExpL1 = Define se foi chamado pelo Reprocessamento     	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function DSGRAVACT4(cConta,cCusto,cItem,cTipo,dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,dDataLP,nOpc)

Local aSaveArea	:= GetArea()
Local nAntDeb	 := 0
Local nAntCrd	 := 0
Local aSldAntCT4	:= {}                                                        
Local cChave		:= ""
Local lDeletouSl	:= .F.

If Empty(cItem)
	Return
EndIf

lReproc 			:= IIf(lReproc==Nil,.F.,lReproc)
lAtSldBase			:= IIf(lAtSldBase==Nil,.T.,lAtSldBase) 
dDataLP				:= IIf(dDataLP==Nil,CTOD("  /  /  "),dDataLP)
nOpc				:= IIf(nOpc==Nil,4,nOpc)
                   
DbSelectArea("CT4")
If Empty(dDataLP)
	cChave	:= xFilial("CT4")+cMoeda+cTpSald+cConta+cCusto+cItem+Dtos(dData)
Else
	cChave	:= xFilial("CT4")+cMoeda+cTpSald+cConta+cCusto+cItem+Dtos(dData)+"Z"	
EndIf

DbSelectArea("CT4")
DbSetOrder(1)
If !MsSeek(cChave)
	Return
Else
	//Se nao for lancamento de zeramento e posicionar no saldo de zeramento.
	//Devera ser incluido um novo registro. 		
	If Empty(dDataLP) .And. CT4->CT4_LP == 'Z'
		Return
	EndIf					
EndIf

//Rotina para recuperar saldo anterior
aSldAntCT4 := SldAntCT4(cConta,cCusto,cItem,dData,cMoeda,cTpSald)
                                                                 
nAntDeb	:= aSldAntCT4[1]
nAntCrd	:= aSldAntCT4[2]

BEGIN TRANSACTION

	// Descalcula
	RecLock("CT4")
	If cTipo == "1"
		If CT4->CT4_DEBITO < nValor
			CT4->CT4_DEBITO := 0
		Else
			CT4->CT4_DEBITO	:= (CT4->CT4_DEBITO - nValor)
			#IfDEF TOP
				CT4->CT4_ANTDEB	:= nAntdeb
				CT4->CT4_ATUDEB	:= CT4->CT4_ANTDEB+CT4->CT4_DEBITO			
				CT4->CT4_ANTCRD	:= nAntCrd
				CT4->CT4_ATUCRD	:= CT4->CT4_ANTCRD+CT4->CT4_CREDIT
			#EndIf			
		EndIf	
	ElseIf cTipo == "2"
		If CT4->CT4_CREDIT < nValor
			CT4->CT4_DEBITO := 0
		Else
			CT4->CT4_CREDIT	:= (CT4->CT4_CREDIT - nValor)
			#IfDEF TOP
				CT4->CT4_ANTCRD	:= nAntCrd
				CT4->CT4_ATUCRD	:= CT4->CT4_ANTCRD+CT4->CT4_CREDIT			
				CT4->CT4_ANTDEB	:= nAntdeb
				CT4->CT4_ATUDEB	:= CT4->CT4_ANTDEB+CT4->CT4_DEBITO
			#EndIf						
		EndIf	
	EndIf
	MsUnlock()

	//Se na exclusao, zerar os valores de mov. debito e credito, deleta o registro no 
	//arquivo de saldos, pois no reprocessamento nao refaz os saldos que nao tenham 
	//lancamentos no CT2, e da dIferenca no balancete.
	If CT4->CT4_CREDIT == 0  .And. CT4->CT4_DEBITO == 0
		RecLock("CT4",.F.,.T.)
		CT4->(dbDelete())
		CT4->(MsUnlock())
		CT4->(dbCommit())
		dbSelectArea("CT4")
		dbSkip()
		lDeletouSl	:= .T.
	EndIf
	
END TRANSACTION
	
If lDeletouSl
	//Chama funcao que grava o saldo anterior e o saldo atual		
	//A variavel lAtSldBase esta sendo passada como .T. para atualizar o flag
	If nOpc == 5
		GRVSLDCT4(cTipo,cConta,cCusto,cItem,cMoeda,cTpSald,dData,nvAlor,nAntDeb,nAntCrd,.F.,.T.,,,"-")
	Else
		GRVSLDCT4(cTipo,cConta,cCusto,cItem,cMoeda,cTpSald,dData,nvAlor,nAntDeb,nAntCrd,lReproc,.T.,,,"-")		
	EndIf
Else
	//Chama funcao que grava o saldo anterior e o saldo atual
	If nOpc == 5//Se for exclusao de lancamento contabil, atualiza os saldos, pois o lancamento contabil eh deletado
		GRVSLDCT4(cTipo,cConta,cCusto,cItem,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,.F.,.T.,,,"-")
	Else
		GRVSLDCT4(cTipo,cConta,cCusto,cItem,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,lReproc,lAtSldBase,,,"-")		
	EndIf
EndIf      

RestArea(aSaveArea)

Return                                    

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³GRVSLDCT4 ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava Saldo Anterior e Saldo Atual do CT4				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GRVSLDCT4(cConta,cCusto,cItem,cMoeda,cTpSald,nAntDeb,nAntCrd³±±
±±³			 ³	lAtSldBase,cFilX)        								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Conta Contabil                                     ³±±
±±³          ³ ExpC2 = Centro de Custo                                    ³±±
±±³          ³ ExpC3 = Item Contabil                                      ³±±
±±³          ³ ExpC4 = Moeda do Lancamento Contabil                       ³±±
±±³          ³ ExpC5 = Tipo do Saldo                                  	  ³±±
±±³          ³ ExpN1 = Valor Anterior debito                         	  ³±±
±±³          ³ ExpN2 = Valor Anterior Credito                        	  ³±±
±±³          ³ ExpL1 = Indica se deve atual.os saldos dos dias posteriores³±±
±±³          ³ ExpL2 = Define se devera preencher o flag de atualiz.saldos³±±
±±³          ³ ExpC6 = Filial                                         	  ³±±
±±³          ³ ExpL3 = Define se zera os movimentos debito/credito    	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GRVSLDCT4(cTipo,cConta,cCusto,cItem,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,lReproc,lAtSldBase,cFilX,lZera,cOperacao)

Local aSaveArea	:= GetArea()
Local nRegCT4	:= Recno()

#IfDEF TOP
	Local cChave		:= ""
	Local cGrvSldCT4    := ""
	Local cQuery		:= ""
	Local nCountReg		:= ""	
	Local nMax			:= 0
	Local nMin			:= 0	
#EndIf                     

lReproc 			:= IIf(lReproc==Nil,.F.,lReproc)
lAtSldBase			:= IIf(lAtSldBase==Nil,.T.,lAtSldBase) 
cFilX			:= IIf(cFilX==Nil,xFilial("CT4"),cFilX)
DEFAULT cOperacao	:= "+"

nRegCT4 := Recno()
If lReproc
	If !Eof() .And. CT4->CT4_FILIAL == cFilX .And. ;
			CT4->CT4_TPSALD == cTpSald .And. CT4->CT4_CONTA == cConta .And. ;
			CT4->CT4_CUSTO == cCusto .And. CT4->CT4_ITEM == cItem .And. ;
			CT4->CT4_MOEDA == cMoeda
			RecLock("CT4")
			CT4->CT4_ANTDEB	:= nAntDeb 
			CT4->CT4_ANTCRD	:= nAntCrd
			CT4->CT4_ATUDEB	:= nAntDeb + CT4->CT4_DEBITO
			CT4->CT4_ATUCRD	:= nAntCrd + CT4->CT4_CREDIT
			CT4->CT4_SLCOMP := "N"
			//Se for Reprocessamento ou Atualizacao de saldos Composts,
			// devera estar com flag de atualizadopara nao precisar atualizar novamente. 
			If lAtSldBase .Or. lZera
				CT4->CT4_SLBASE	:= "S"
			Else 		   //Flag de Atualizacao de saldo,para identIficar que o
				CT4->CT4_SLBASE	:= "N"//saldo devera ser atualizado a partir desse reg.    
			EndIf
			MsUnlock()
	EndIf                 	
Else	                  
	#IfDEF TOP   
		If !lAS400
			CT4->(dbCommit())
			cGrvSldCT4 := "cGrvSldCT4"   		
			cQuery   	:= "SELECT R_E_C_N_O_ RECNO"
			cQuery   	+=" FROM "+RetSqlName("CT4")+" CT4 "
			cQuery		+= "WHERE CT4.CT4_FILIAL = '"+cFilX+"' AND "
			cQuery   	+= "CT4.CT4_TPSALD = '"+cTpSald+"' AND "                  
			cQuery   	+= "CT4.CT4_ITEM ='"+cItem+"' AND "									
			cQuery   	+= "CT4.CT4_CUSTO ='"+cCusto+"' AND "						
			cQuery   	+= "CT4.CT4_CONTA ='"+cConta+"' AND "			
			cQuery   	+= "CT4.CT4_MOEDA ='"+cMoeda+"' AND "			
			cQuery 		+= "CT4_DATA > '"+Dtos(dData)+"' AND "		
			cQuery   	+= "D_E_L_E_T_<>'*' " 		
			cQuery   	+= "ORDER BY RECNO" 		
			cQuery		:= ChangeQuery(cQuery)   
		
			If ( Select ( cGrvSldCT4 ) <> 0 )
				dbSelectArea ( cGrvSldCT4 )
					dbCloseArea ()
			EndIf
			
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cGrvSldCT4,.T.,.F.)
			
			cQuery := "UPDATE "
			cQuery += RetSqlName("CT4")+" "				
			cQuery += "SET " 
			If cTipo = "1"
				cQuery += "CT4_ANTDEB = CT4_ANTDEB " + cOperacao + (Str(nValor,TAMSX3("CT4_ANTDEB")[1],TAMSX3("CT4_ANTDEB")[2])) +", "
				cQuery += "CT4_ATUDEB = CT4_ATUDEB " + cOperacao + (Str(nValor,TAMSX3("CT4_ATUDEB")[1],TAMSX3("CT4_ATUDEB")[2])) + " "   			
			ElseIf cTipo = "2"	
				cQuery += "CT4_ANTCRD =  CT4_ANTCRD " + cOperacao + (Str(nValor,TAMSX3("CT4_ANTCRD")[1],TAMSX3("CT4_ANTCRD")[2])) + ", "   			
				cQuery += "CT4_ATUCRD =  CT4_ATUCRD " + cOperacao + (Str(nValor,TAMSX3("CT4_ATUCRD")[1],TAMSX3("CT4_ATUCRD")[2])) + " "   			    
			EndIf
			cQuery += "WHERE CT4_FILIAL = '"+cFilX+"' AND "
			cQuery += "CT4_TPSALD = '"+cTpSald+"' AND "                           
			cQuery += "CT4_ITEM ='"+cItem+"' AND "									
			cQuery += "CT4_CUSTO ='"+cCusto+"' AND "						
			cQuery += "CT4_CONTA ='"+cConta+"' AND "			
			cQuery += "CT4_MOEDA ='"+cMoeda+"' AND "			
			cQuery += "CT4_DATA > '"+Dtos(dData)+"' AND "
			cQuery 	+= "D_E_L_E_T_<>'*' AND " 		
		
			While cGrvSldCT4->(!EOF())
		
				nMin := (cGrvSldCT4)->RECNO
				
				nCountReg := 0
				
				While cGrvSldCT4->(!EOF()) .and. nCountReg <= 4096
				
					nMax := (cGrvSldCT4)->RECNO
					nCountReg++
					cGrvSldCT4->(DbSkip())

				End
				
				cChave := "R_E_C_N_O_>="+Str(nMin,10,0)+" AND R_E_C_N_O_<="+Str(nMax,10,0)+""
				BEGIN TRANSACTION
				TcSqlExec(cQuery+cChave)
				END TRANSACTION
			End

			If ( Select ( cGrvSldCT4 ) <> 0 )
				dbSelectArea ( cGrvSldCT4 )
				dbCloseArea ()
			EndIf      			            

			dbSelectArea("CT4")
			nRecCT4	:= CT4->(Recno())
			dbGoto(0)
			dbGoto(nRecCT4)		
		
		Else			
	#EndIf
		While !Eof() .And. CT4->CT4_FILIAL == cFilX .And. ;
			CT4->CT4_TPSALD == cTpSald .And. CT4->CT4_CONTA == cConta .And. ;
			CT4->CT4_CUSTO == cCusto .And. CT4->CT4_ITEM == cItem .And. ;
			CT4->CT4_MOEDA == cMoeda
			RecLock("CT4")
			CT4->CT4_ANTDEB	:= nAntDeb 
			CT4->CT4_ANTCRD	:= nAntCrd
			CT4->CT4_ATUDEB	:= nAntDeb + CT4->CT4_DEBITO
			CT4->CT4_ATUCRD	:= nAntCrd + CT4->CT4_CREDIT                                  
			CT4->CT4_SLBASE	:= "S"
			CT4->CT4_SLCOMP:= "N"
			MsUnlock()                                                                     		
			nAntDeb 	:= CT4->CT4_ATUDEB
			nAntCrd		:= CT4->CT4_ATUCRD
			dbSkip()
		EndDo
	#IfDEF TOP		
		EndIf
	#EndIf
EndIf

RestArea(aSaveArea)

Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³GravaCtI  ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava Saldos da Classe de Valores  atualiza saldo dia dia  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GRAVACTI(cConta,cCusto,cItem,cClasseVlr,cTipo,dData,cMoeda, ³±±
±±³			 ³	nValor,cTpSald)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Conta Contabil                                     ³±±
±±³          ³ ExpC2 = Centro de Custo                                    ³±±
±±³          ³ ExpC3 = Item Contabil                                      ³±±
±±³          ³ ExpC3 = Classe de Valores                                  ³±±
±±³          ³ ExpC4 = Tipo do Lancamento Contabil                        ³±±
±±³          ³ ExpD1 = Data do Lancamento Contabil                        ³±±
±±³          ³ ExpC5 = Moeda do Lancamento Contabil                       ³±±
±±³          ³ ExpN1 = Valor do Lancamento Contabil                  	  ³±±
±±³          ³ ExpC6 = Tipo do Saldo                                  	  ³±±
±±³          ³ ExpL1 = Define se foi chamado pelo Reprocessamento     	  ³±±
±±³          ³ ExpL2 = Define se atualiza saldo basico na dig.lancamento  ³±±
±±³          ³ ExpL3 = Define se zera os movimentos debito/credito    	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GRAVACTI(cContaDeb,cCustoDeb,cItemDeb,cClVlrDeb,cContaCrd,cCustoCrd,cItemCrd,cClVlrCrd,cTipo,dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,lZera,dDataLP,nOpc,lTrbProc,cOperacao)

Local aSaveArea		:= GetArea()
Local lInclui		:= .F.
Local nAntDeb		:= 0
Local nAntCrd		:= 0                     
Local aSldAntCTI 	:= {}
Local cChave		:= ""
Local aResult 		:= {}
Local nX
Local cConta
Local cCusto
Local cItem
Local cClasseVlr
Local cTipoAux
Local lDeletSald:= .F.

Default cOperacao   := "+"
Default lTrbProc    := .F.

lReproc 			:= IIf(lReproc==Nil,.F.,lReproc)
lAtSldBase			:= IIf(lAtSldBase==Nil,.T.,lAtSldBase) 
lZera				:= IIf(lZera == Nil,.F.,lZera)
dDataLP				:= IIf(dDataLP == Nil,CTOD("  /  /  "),dDataLP)

If Empty(cClVlrDeb+cClVlrCrd) .Or. nValor <= 0
	Return
EndIf	

DbSelectArea("CTI")
DbSetOrder(1)

If lTrbProc .And. ExistProc("CTB183")

	aResult := TCSPEXEC( xProcedures('CTB183'), xFilial("CTI")/*cFilAux*/, cOperacao, cTipo ,cContaDeb, cContaCrd, ;
						cCustoDeb, cCustoCrd, cItemDeb, cItemCrd, cClVlrDeb, cClVlrCrd, cMoeda, DTOS(dData), cTpSald, ;
						DTOS(dDataLP), nValor, IIf( _lFKInUse, '1' , '0' ) )

   	If Empty(aResult)
		MsgAlert(STR0007+"CTB183") //"Falha na chamada do processo - Gravacao de Saldos - Stored Procedure CTB183"		
	EndIf

Else

	FOR nX := 1 TO If(cTipo=="3", 2, 1)

		If cTipo == '3'
		
			If nX == 1
				cConta 		:= cContaDeb
				cCusto 		:= cCustoDeb
				cItem  		:= cItemDeb
				cClasseVlr 	:= cClVlrDeb
				cTipoAux 	:= '1'
			Else
				cConta 		:= cContaCrd
				cCusto 		:= cCustoCrd
				cItem  		:= cItemCrd				
				cClasseVlr 	:= cClVlrCrd
				cTipoAux 	:= '2'
			EndIf
			
		Else 
		
			If cTipo == '1'
				cConta 		:= cContaDeb
				cCusto 		:= cCustoDeb
				cItem  		:= cItemDeb				
				cClasseVlr 	:= cClVlrDeb
				cTipoAux 	:= '1'
			Else
				cConta 		:= cContaCrd
				cCusto 		:= cCustoCrd
				cItem  		:= cItemCrd				
				cClasseVlr 	:= cClVlrCrd
				cTipoAux 	:= '2'
			EndIf
				
		EndIf			

		If Empty(cClasseVlr)
			Loop
		EndIf
	
		If Empty(dDataLP)
			cChave	:= xFilial("CTI")+cMoeda+cTpSald+cConta+cCusto+cItem+cClasseVlr+Dtos(dData)
		Else
			cChave	:= xFilial("CTI")+cMoeda+cTpSald+cConta+cCusto+cItem+cClasseVlr+Dtos(dData)+"Z"	
		EndIf
		
		If !MsSeek(cChave)
			If cOperacao == "-"
				Return
			EndIf
			lInclui := .T.
		Else
			lInclui	:= .F.
			//Se nao for lancamento de zeramento e posicionar no saldo de zeramento.
			//Devera ser incluido um novo registro. 		
			If Empty(dDataLP) .And. CTI->CTI_LP == 'Z'
				If cOperacao == "-"
					Return
				EndIf
				lInclui := .T.			
			EndIf
		EndIf

		If 		cOperacao == "-"
			//Rotina para recuperar saldo anterior
			aSldAntCTI := SldAntCTI(cConta,cCusto,cItem,cClasseVlr,dData,cMoeda,cTpSald)
		ElseIf 	cOperacao == "+"
			//Rotina para recuperar saldo anterior
			If !lInclui .And. lZera 	//Se for CTBA360.
				aSldAntCTI := SldAntCTI(cConta,cCusto,cItem,cClasseVlr,dData,cMoeda,cTpSald,,.T.)
			Else	
				aSldAntCTI := SldAntCTI(cConta,cCusto,cItem,cClasseVlr,dData,cMoeda,cTpSald,,lInclui)
			EndIf
		EndIf
                                                                 
		nAntDeb	:= aSldAntCTI[1]
		nAntCrd	:= aSldAntCTI[2]
		
		
		BEGIN TRANSACTION
			If cOperacao == "+"		
				// Nao ha registro para o dia -> cria!!
				If lInclui
					RecLock( "CTI", .t. )
					CTI->CTI_FILIAL 	:= xFilial("CTI")
					CTI->CTI_CLVL		:= cClasseVlr
					CTI->CTI_CONTA		:= cConta
					CTI->CTI_CUSTO		:= cCusto
					CTI->CTI_ITEM		:= cItem
					CTI->CTI_MOEDA		:= cMoeda
					CTI->CTI_DATA		:= dData
					CTI->CTI_TPSALD	:= cTpSald
					CTI->CTI_STATUS	:= "1"					// Periodo Aberto
					If !Empty(dDataLP)
						CTI->CTI_LP 	:= 'Z'						//Se for lancamento de zeramento
						CTI->CTI_DTLP	:= dDataLP			
					Else
						CTI->CTI_LP		:= "N"					// Flag indicando que ainda nao foi zerado
					EndIf
			
				Else
					RecLock( "CTI", .f. )
					//Se for chamado pela rotina de Atualizacao de Saldos Compostos, 
					// os movimentos devem ser zerados.
					If lZera      
						If cTipoAux == "1"
							CTI->CTI_DEBITO	:= 0
						ElseIf cTipoAux == "2"				
							CTI->CTI_CREDIT	:= 0			
						EndIf
					EndIf		
				EndIf
			ElseIf cOperacao == "-"
				RecLock( "CTI", .f. )
			EndIf
				
			// Grava valores atuais
			If cTipoAux == "1"
				If cOperacao == "-" .And. CTI->CTI_DEBITO < nValor
					CTI->CTI_DEBITO := 0
				Else
					CTI->CTI_DEBITO	:= CTI->CTI_DEBITO + If(cOperacao=="+", nValor, nValor*-1)
					#IfDEF TOP
					CTI->CTI_ANTDEB	:= nAntDeb	
					CTI->CTI_ATUDEB	:= CTI->CTI_ANTDEB+CTI->CTI_DEBITO		
					CTI->CTI_ANTCRD	:= nAntCrd		
					CTI->CTI_ATUCRD	:= CTI->CTI_ANTCRD+CTI->CTI_CREDIT
					#EndIf	
				EndIf
			ElseIf cTipoAux == "2"
				If cOperacao == "-" .And. CTI->CTI_CREDIT < nValor
					CTI->CTI_CREDIT := 0
				Else			                                   
					CTI->CTI_CREDIT	:= CTI->CTI_CREDIT + If(cOperacao=="+", nValor, nValor*-1)
					#IfDEF TOP
					CTI->CTI_ANTCRD	:= nAntCrd	
					CTI->CTI_ATUCRD	:= CTI->CTI_ANTCRD+CTI->CTI_CREDIT		
					CTI->CTI_ANTDEB	:= nAntDeb		
					CTI->CTI_ATUDEB	:= CTI->CTI_ANTDEB+CTI->CTI_DEBITO		
					#EndIf	
				EndIf	
			EndIf
			
			If cOperacao == "+"		
				//Atualiza flag de saldo basico.	
				#IfDEF TOP
					CTI->CTI_SLBASE	:= "S"
				#EndIf	
				MsUnlock()
			ElseIf cOperacao == "-"
				//Se na exclusao, zerar os valores de mov. debito e credito, deleta o registro no 
				//arquivo de saldos, pois no reprocessamento nao refaz os saldos que nao tenham 
				//lancamentos no CT2, e da dIferenca no balancete.
				If CTI->CTI_CREDIT == 0  .And. CTI->CTI_DEBITO == 0
					RecLock("CTI",.F.,.T.)
					CTI->(dbDelete())
					CTI->(MsUnlock())
					CTI->(dbCommit())
					dbSelectArea("CTI")
					dbSkip()
					lDeletSald	:= .T.
				EndIf
			EndIf

		END TRANSACTION
		
		If cOperacao == "+"
			//Chama funcao que grava o saldo anterior e o saldo atual
			GRVSLDCTI(cTipoAux,cConta,cCusto,cItem,cClasseVlr,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,lReproc,lAtSldBase,,lZera,"+")
		ElseIf cOperacao == "-"
			//Chama funcao que grava o saldo anterior e o saldo atual			
			//A variavel lAtSldBase esta sendo passada como .T. para atualizar o flag
			If nOpc == 5
				GRVSLDCTI(cTipo,cConta,cCusto,cItem,cClasseVlr,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,.F.,.T.,,,"-")	
			Else
				If lDeletSald
					GRVSLDCTI(cTipo,cConta,cCusto,cItem,cClasseVlr,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,lReproc,.T.,,,"-")	
				Else
					GRVSLDCTI(cTipo,cConta,cCusto,cItem,cClasseVlr,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,lReproc,lAtSldBase,,,"-")
				EndIf
			EndIf
		EndIf
		
	Next //nX
			
EndIf

RestArea(aSaveArea)

Return                                    

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³DSGravaCtI³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³DesGrava Saldos da Classe de Valores  atualiza saldo dia dia³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³DSGRAVACTI(cConta,cCusto,cItem,cClasseVlr,cTipo,dData,cMoeda³±±
±±³			 ³	nValor,cTpSald)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Conta Contabil                                     ³±±
±±³          ³ ExpC2 = Centro de Custo                                    ³±±
±±³          ³ ExpC3 = Item Contabil                                      ³±±
±±³          ³ ExpC3 = Classe de Valores                                  ³±±
±±³          ³ ExpC4 = Tipo do Lancamento Contabil                        ³±±
±±³          ³ ExpD1 = Data do Lancamento Contabil                        ³±±
±±³          ³ ExpC5 = Moeda do Lancamento Contabil                       ³±±
±±³          ³ ExpN1 = Valor do Lancamento Contabil                  	  ³±±
±±³          ³ ExpC6 = Tipo do Saldo                                  	  ³±±
±±³          ³ ExpL1 = Define se foi chamado pelo Reprocessamento     	  ³±±
±±³          ³ ExpL2 = Define se atualiza saldo basico na dig. lancamento ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function DSGRAVACTI(cConta,cCusto,cItem,cClasseVlr,cTipo,dData,cMoeda,nValor,cTpSald,lReproc,lAtSldBase,dDataLP,nOpc)

Local aSaveArea		:= GetArea()
Local nAntDeb	 	:= 0
Local nAntCrd	 	:= 0
Local aSldAntCTI 	:= {}
Local lDeletouSl	:= .F.

If Empty(cClasseVlr)
	Return
EndIf

lReproc 			:= IIf(lReproc==Nil,.F.,lReproc)
lAtSldBase			:= IIf(lAtSldBase==Nil,.T.,lAtSldBase) 
dDataLP				:= IIf(dDataLP==Nil,CTOD("  /  /  "),dDataLP)
nOpc				:= IIf(nOpc==Nil,4,nOpc)

DbSelectArea("CTI")
If Empty(dDataLP)
	cChave	:= xFilial("CTI")+cMoeda+cTpSald+cConta+cCusto+cItem+cClasseVlr+Dtos(dData)
Else
	cChave	:= xFilial("CTI")+cMoeda+cTpSald+cConta+cCusto+cItem+cClasseVlr+Dtos(dData)+"Z"	
EndIf
DbSelectArea("CTI")
DbSetOrder(1)
If !MsSeek(cChave)
	Return
Else
	//Se nao for lancamento de zeramento e posicionar no saldo de zeramento.
	//Devera ser incluido um novo registro. 		
	If Empty(dDataLP) .And. CTI->CTI_LP == 'Z'
		Return
	EndIf
EndIf

//Rotina para recuperar saldo anterior
aSldAntCTI := SldAntCTI(cConta,cCusto,cItem,cClasseVlr,dData,cMoeda,cTpSald)
                                                                 
nAntDeb	:= aSldAntCTI[1]
nAntCrd	:= aSldAntCTI[2]

BEGIN TRANSACTION

	// Descalcula
	RecLock("CTI")
	If cTipo == "1"
		If CTI->CTI_DEBITO < nValor
			CTI->CTI_DEBITO := 0
		Else
			CTI->CTI_DEBITO	:= (CTI->CTI_DEBITO - nValor)
			#IfDEF TOP
				CTI->CTI_ANTDEB	:= nAntDeb
				CTI->CTI_ATUDEB	:= CTI->CTI_ANTDEB+CTI->CTI_DEBITO			
				CTI->CTI_ANTCRD	:= nAntCrd
				CTI->CTI_ATUCRD	:= CTI->CTI_ANTCRD+CTI->CTI_CREDIT
			#EndIf						
		EndIf	
	ElseIf cTipo == "2"
		If CTI->CTI_CREDIT < nValor
			CTI->CTI_CREDIT := 0
		Else
			CTI->CTI_CREDIT	:= (CTI->CTI_CREDIT - nValor)
			#IfDEF TOP
				CTI->CTI_ANTCRD	:= nAntCrd
				CTI->CTI_ATUCRD	:= CTI->CTI_ANTCRD+CTI->CTI_CREDIT			
				CTI->CTI_ANTDEB	:= nAntDeb
				CTI->CTI_ATUDEB	:= CTI->CTI_ANTDEB+CTI->CTI_DEBITO
			#EndIf						
		EndIf	
	EndIf
	MsUnlock()

	//Se na exclusao, zerar os valores de mov. debito e credito, deleta o registro no 
	//arquivo de saldos, pois no reprocessamento nao refaz os saldos que nao tenham 
	//lancamentos no CT2, e da dIferenca no balancete.
	If CTI->CTI_CREDIT == 0  .And. CTI->CTI_DEBITO == 0
		RecLock("CTI",.F.,.T.)
		CTI->(dbDelete())
		CTI->(MsUnlock())
		CTI->(dbCommit())
		dbSelectArea("CTI")
		dbSkip()
		lDeletouSl	:= .T.
	EndIf
	
END TRANSACTION

If lDeletouSl
	//Chama funcao que grava o saldo anterior e o saldo atual			
	//A variavel lAtSldBase esta sendo passada como .T. para atualizar o flag
	If nOpc == 5
		GRVSLDCTI(cTipo,cConta,cCusto,cItem,cClasseVlr,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,.F.,.T.,,,"-")	
	Else
		GRVSLDCTI(cTipo,cConta,cCusto,cItem,cClasseVlr,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,lReproc,.T.,,,"-")			
	EndIf
Else
	//Chama funcao que grava o saldo anterior e o saldo atual
	If nOpc == 5 //	//Se for exclusao de lancamento contabil, atualiza os saldos, pois o lancamento contabil eh deletado		
		GRVSLDCTI(cTipo,cConta,cCusto,cItem,cClasseVlr,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,.F.,.T.,,,"-")
	Else
		GRVSLDCTI(cTipo,cConta,cCusto,cItem,cClasseVlr,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,lReproc,lAtSldBase,,,"-")		
	EndIf
EndIf

RestArea(aSaveArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³GRVSLDCTI ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava Saldo Anterior e Saldo Atual do CTI				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GRVSLDCTI(cConta,cCusto,cItem,cClasseVlr,cMoeda,cTpSald,   ³±±
±±³          ³  nAntDeb,nAntCrd,lReproc,lAtSldBase)	    		    	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Conta Contabil                                     ³±±
±±³          ³ ExpC2 = Centro de Custo			                          ³±±
±±³          ³ ExpC3 = Item Contabil			                          ³±±
±±³          ³ ExpC4 = Classe de Valor			                          ³±±
±±³          ³ ExpC5 = Moeda do Lancamento Contabil                       ³±±
±±³          ³ ExpC6 = Tipo do Saldo                                  	  ³±±
±±³          ³ ExpN1 = Valor Anterior Debito                         	  ³±±
±±³          ³ ExpN2 = Valor Anterior Credito                        	  ³±±
±±³          ³ ExpL1 = Indica se deve atual.os saldos dos dias posteriores³±±
±±³          ³ ExpL2 = Indica se devera preencher o flag de atual. saldos ³±±
±±³          ³ ExpC7 = Filial                                         	  ³±±
±±³          ³ ExpL3 = Define se zera os movimentos debito/credito        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GRVSLDCTI(cTipo,cConta,cCusto,cItem,cClasseVlr,cMoeda,cTpSald,dData,nValor,nAntDeb,nAntCrd,lReproc,lAtSldBase,cFilX,lZera,cOperacao)			

Local aSaveArea		:= GetArea()
Local nRegCTI		:= Recno()
#IfDEF TOP
	Local cChave		:= ""
	Local cGrvSldCTI    := ""	
	Local cQuery		:= ""	
	Local nCountReg		:= 0	
	Local nMax			:= 0
	Local nMin			:= 0
	Local nRecCTI		:= 0
#EndIf

lReproc 			:= IIf(lReproc==Nil,.F.,lReproc)
lAtSldBase			:= IIf(lAtSldBase==Nil,.T.,lAtSldBase) 
cFilX				:= IIf(cFilX==Nil,xFilial("CTI"),cFilX)                                                                     
DEFAULT cOperacao	:= "+"

// Recalcula valores
nRegCTI := Recno()
If lReproc
	If !Eof() .And. CTI->CTI_FILIAL == cFilX .And. ;
			CTI->CTI_TPSALD == cTpSald .And. CTI->CTI_CONTA == cConta .And. ;
			CTI->CTI_CUSTO == cCusto .And. CTI->CTI_ITEM == cItem .And. ;
			CTI->CTI_CLVL == cClasseVlr .And. CTI->CTI_MOEDA == cMoeda
			RecLock("CTI")
			CTI->CTI_ANTDEB	:= nAntDeb 
			CTI->CTI_ANTCRD	:= nAntCrd
			CTI->CTI_ATUDEB	:= nAntDeb + CTI->CTI_DEBITO
			CTI->CTI_ATUCRD	:= nAntCrd + CTI->CTI_CREDIT
			CTI->CTI_SLCOMP := "N"               
			//Se for Reprocessamento, devera estar com flag de atualizado
			//para nao precisar atualizar novamente. 
			If lAtSldBase .Or. lZera
				CTI->CTI_SLBASE	:= "S"
			Else 		 	  //Flag de Atualizacao de saldo,para identIficar que o
				CTI->CTI_SLBASE	:= "N"//saldo devera ser atualizado a partir desse reg.    
			EndIf
			MsUnlock()
	EndIf
Else
	#IfDEF TOP                             
		If !lAS400 // SE NAO FOR AS/400
			CTI->(dbCommit())
			cGrvSldCTI := "cGrvSldCTI"   		
			cQuery   	:= "SELECT R_E_C_N_O_ RECNO "
			cQuery   	+=" FROM "+RetSqlName("CTI")+" CTI "
			cQuery		+= "WHERE CTI.CTI_FILIAL = '"+cFilX+"' AND "
			cQuery   	+= "CTI.CTI_TPSALD = '"+cTpSald+"' AND "                  
			cQuery 		+= "CTI.CTI_CLVL ='"+cClasseVlr+"' AND "												
			cQuery   	+= "CTI.CTI_ITEM ='"+cItem+"' AND "									
			cQuery   	+= "CTI.CTI_CUSTO ='"+cCusto+"' AND "						
			cQuery   	+= "CTI.CTI_CONTA ='"+cConta+"' AND "			
			cQuery   	+= "CTI.CTI_MOEDA ='"+cMoeda+"' AND "			
			cQuery 		+= "CTI_DATA > '"+Dtos(dData)+"' AND "		
			cQuery   	+= "D_E_L_E_T_<>'*' " 		
			cQuery   	+= "ORDER BY RECNO" 					
			cQuery		:= ChangeQuery(cQuery)   
		
			If ( Select ( cGrvSldCTI ) <> 0 )
				dbSelectArea ( cGrvSldCTI )
				dbCloseArea ()
			EndIf
			
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cGrvSldCTI,.T.,.F.)
			
			cQuery := "UPDATE "
			cQuery += RetSqlName("CTI")+" "				
			cQuery += "SET " 
			If cTipo = "1"
				cQuery += "CTI_ANTDEB = CTI_ANTDEB " + cOperacao + (Str(nValor,TAMSX3("CTI_ANTDEB")[1],TAMSX3("CTI_ANTDEB")[2])) +", "
				cQuery += "CTI_ATUDEB = CTI_ATUDEB " + cOperacao + (Str(nValor,TAMSX3("CTI_ATUDEB")[1],TAMSX3("CTI_ATUDEB")[2])) + " "   			
			ElseIf cTipo = "2"	
				cQuery += "CTI_ANTCRD =  CTI_ANTCRD " + cOperacao + (Str(nValor,TAMSX3("CTI_ANTCRD")[1],TAMSX3("CTI_ANTCRD")[2])) + ", "   			
				cQuery += "CTI_ATUCRD =  CTI_ATUCRD " + cOperacao + (Str(nValor,TAMSX3("CTI_ATUCRD")[1],TAMSX3("CTI_ATUCRD")[2])) + " "   			    
			EndIf
			cQuery += "WHERE CTI_FILIAL = '"+cFilX+"' AND "
			cQuery += "CTI_TPSALD = '"+cTpSald+"' AND "                           
			cQuery += "CTI_CLVL ='"+cClasseVlr+"' AND "												
			cQuery += "CTI_ITEM ='"+cItem+"' AND "									
			cQuery += "CTI_CUSTO ='"+cCusto+"' AND "						
			cQuery += "CTI_CONTA ='"+cConta+"' AND "			
			cQuery += "CTI_MOEDA ='"+cMoeda+"' AND "			
			cQuery += "CTI_DATA > '"+Dtos(dData)+"' AND "
			cQuery 	+= "D_E_L_E_T_<>'*' AND " 		
		
			While cGrvSldCTI->(!EOF())
		
				nMin := (cGrvSldCTI)->RECNO
				
				nCountReg := 0
				
				While cGrvSldCTI->(!EOF()) .and. nCountReg <= 4096
				
					nMax := (cGrvSldCTI)->RECNO
					nCountReg++
					cGrvSldCTI->(DbSkip())

				End
				
				cChave := "R_E_C_N_O_>="+Str(nMin,10,0)+" AND R_E_C_N_O_<="+Str(nMax,10,0)+""
				BEGIN TRANSACTION
				TcSqlExec(cQuery+cChave)
				END TRANSACTION
			End

			If ( Select ( cGrvSldCTI ) <> 0 )
				dbSelectArea ( cGrvSldCTI )
				dbCloseArea ()
			EndIf						

			dbSelectArea("CTI")
			nRecCTI	:= CTI->(Recno())
			dbGoto(0)
			dbGoto(nRecCTI)		
		
		Else
	#EndIf
		While !Eof() .And. CTI->CTI_FILIAL == cFilX .And. ;
				CTI->CTI_TPSALD == cTpSald .And. CTI->CTI_CONTA == cConta .And. ;
				CTI->CTI_CUSTO == cCusto .And. CTI->CTI_ITEM == cItem .And. ;
				CTI->CTI_CLVL == cClasseVlr .And. CTI->CTI_MOEDA == cMoeda
			RecLock("CTI")
			CTI->CTI_ANTDEB	:= nAntDeb 
			CTI->CTI_ANTCRD	:= nAntCrd
			CTI->CTI_ATUDEB	:= nAntDeb + CTI->CTI_DEBITO
			CTI->CTI_ATUCRD	:= nAntCrd + CTI->CTI_CREDIT
			CTI->CTI_SLBASE	:= "S"
			CTI->CTI_SLCOMP := "N"		
			MsUnlock()
			nAntDeb 	:= CTI->CTI_ATUDEB
			nAntCrd		:= CTI->CTI_ATUCRD
			dbSkip()
		EndDo
	#IfDEF TOP		
		EndIf
	#EndIf
EndIf
RestArea(aSaveArea)

Return 

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³CtbDsGrava ³ Autor ³ Pilar S. Albaladejo 			   ³ Data ³ 27/11/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Desgravacao de Saldos                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³CtbDsGrava(cLote,cSubLote,cDoc,dData,cTipo,cMoeda,cDebito,cCredito, 	 ³±±
±±³       	 ³cCustoDeb,cCustoCrd,cItemDeb,cItemCrd,cClVlDeb,cClVlCrd,nValor,cTpSald,³±±
±±³       	 ³nOpc,cDebitoAnt,cCreditoAnt,cCustoDAnt,cCustoCAnt,cItemDAnt,cItemCAnt, ³±±
±±³       	 ³cCLVLDAnt,cCLVLCant,nValorAnt,cTipoant,cTpSaldAnt,cMoedaAnt,lCusto,	 ³±±
±±³       	 ³lItem,lClVl,nTotInf)                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³Nenhum                                                      			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												 			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Lote                             				 			 ³±±
±±³			 ³ ExpC2 = SubLote     													 ³±±
±±³			 ³ ExpC3 = Documento   													 ³±±
±±³			 ³ ExpD1 = Data        													 ³±±
±±³			 ³ ExpC4 = Tipo do lancamento											 ³±±
±±³			 ³ ExpC5 = Moeda              											 ³±±
±±³			 ³ ExpC6 = Conta debito        											 ³±±
±±³			 ³ ExpC7 = Conta credito       											 ³±±
±±³			 ³ ExpC8 = Centro de custo debito										 ³±±
±±³			 ³ ExpC9 = Centro de custo credito										 ³±±
±±³			 ³ ExpC10= Item Debito             										 ³±±
±±³			 ³ ExpC11= Item Credito            										 ³±±
±±³			 ³ ExpC12= Classe de Valor Debito  										 ³±±
±±³			 ³ ExpC13= Classe de Valor Credito 										 ³±±
±±³			 ³ ExpN1 = Valor														 ³±±
±±³			 ³ ExpC14= Tipo de Saldo           										 ³±±
±±³			 ³ ExpN2 = Numero da Opcao escolhida					   				 ³±±
±±³			 ³ ExpC15= Conta debito anterior										 ³±±
±±³			 ³ ExpC16= Conta credito anterior										 ³±±
±±³			 ³ ExpC17= Centro de custo debito anterior								 ³±±
±±³			 ³ ExpC18= Centro de custo credito	anterior							 ³±±
±±³			 ³ ExpC19= Item Debito anterior    										 ³±±
±±³			 ³ ExpC20= Item Credito anterior   										 ³±±
±±³			 ³ ExpC21= Classe de Valor Debito anterior								 ³±±
±±³			 ³ ExpC22= Classe de Valor Credito anterior								 ³±±
±±³			 ³ ExpN3 = Valor anterior												 ³±±
±±³			 ³ ExpC22= Tipo de lancamento anterior									 ³±±
±±³			 ³ ExpC23= Tipo de Saldo anterior  										 ³±±
±±³			 ³ ExpC24= Moeda Anterior          										 ³±±
±±³			 ³ ExpL1 = Indica se atualiza centro de custo							 ³±±
±±³			 ³ ExpL2 = Indica se atualiza item               						 ³±±
±±³			 ³ ExpL3 = Indica se atualiza classe de valor							 ³±±
±±³			 ³ ExpN4 = Valor Total informado              							 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbDSGrava(cLote,cSubLote,cDoc,dData,cTipo,cMoeda,;
					cDebito,cCredito,cCustoDeb,cCustoCrd,cItemDeb,cItemCrd,cClVlDeb,cClVlCrd,;
					nValor,cTpSald,nOpc,;
					cDebitoAnt,cCreditoAnt,cCustoDAnt,cCustoCAnt,cItemDAnt,cItemCAnt,cCLVLDAnt,cCLVLCAnt,;
					nValorAnt,cTipoAnt,cTpSaldAnt,cMoedaAnt,;
					lCusto,lItem,lClVL,;
					nTotInf,lReproc,lAtSldBase,dDataLP,;
					lGrvCT7,lGrvCT3,lGrvCT4,lGrvCTI,;
					lAtuSldCT7,lAtuSldCT3,lAtuSldCT4,lAtuSldCTI,lTrbProc,aEntidAnt)
					
Local lAltDeb		:= .F.
Local lAltCrd		:= .F.
Local lAltValor 	:= .F.
Local lAltTpSald	:= .F.
Local lAltMoeda		:= .F.
Local lAltDC		:= .F.
Local lPartDob		:= .F. 
Local lCtDeb 		:= .F.
Local lCCDeb 		:= .F.
Local lITDeb 		:= .F.
Local lCLDeb 		:= .F.
		
Local lCtCrd 		:= .F.
Local lCCCrd 		:= .F.
Local lITCrd 		:= .F.
Local lCLCrd 		:= .F.
Local cChave		:= ""    
Local lMudouSld	:= .F.

lAtSldBase 			:= IIf(lAtSldBase==Nil,.T.,lAtSldBase)                                                                               
lReproc				:= IIf(lAtSldBase,.F.,.T.)
dDataLP				:= IIf(dDataLP ==Nil,CTOD("  /  /  "),dDataLP)

DEFAULT lGrvCT7	:= .F.
DEFAULT lGrvCT3	:= .F.
DEFAULT lGrvCT4	:= .F.
DEFAULT lGrvCTI	:= .F.
DEFAULT lAtuSldCT7	:= .T.
DEFAULT lAtuSLdCT3	:= .T.
DEFAULT lAtuSldCT4	:= .T.
DEFAULT lAtuSldCTI	:= .T.
DEFAULT aEntidAnt 	:= {}

// VerIfica o que ira descalcular - comparando variaveis que irão afetar a gravação do
// saldo -> Tipo Lcto, Valor, Tipo do Saldo, Moeda do Lcto
lCtDeb := !Empty(cDebitoAnt)
lCCDeb := !Empty(cCustoDAnt)
lITDeb := !Empty(cItemDAnt) 
lCLDeb := !Empty(cCLVLDAnt) 

lCtCrd := !Empty(cCreditoAnt)
lCCCrd := !Empty(cCustoCAnt) 
lITCrd := !Empty(cItemCAnt) 
lCLCrd := !Empty(cCLVLCAnt)

If cTipoAnt == '4' // Continuação de historico não se considera para o saldos
	Return
EndIf

If nOpc == 5			/// SE FOR EXCLUSAO SEMPRE VAI ATUALIZAR OS SALDOS (APAGAR)
	If cTipoAnt $ "1/3"
		lAltDeb := .T.
	EndIf
	If cTipoAnt $ "2/3"
		lAltCrd := .T.
	EndIf
Else					/// SE FOR ALTERACAO VERIfICA AS CONDICOES PARA ATUALIZAR (APAGAR)
	lAltValor := nValor  <> nValorAnt
	lAltTpSald:= cTpSald <> cTpSaldAnt
	lAltMoeda := cMoeda  <> cMoedaAnt
	lAltDC	  := cTipo   <> cTipoAnt

	If lAltValor .or. lAltTpSald .or. lAltMoeda .or. lAltDC
		If cTipoAnt $ "1/3"
			lAltDeb := .T.
		EndIf
		If cTipoAnt $ "2/3"
			lAltCrd := .T.
		EndIf
	Else	
		lCtDeb := lCtDeb .and. cDebito	 	<> cDebitoAnt
		lCCDeb := lCCDeb .and. cCustoDeb 	<> cCustoDAnt
		lITDeb := lITDeb .and. cItemDeb	 	<> cItemDAnt
		lCLDeb := lCLDeb .and. cClVlDeb 	<> cCLVLDAnt
	
	    lCtCrd := lCtCrd .and. cCredito		<> cCreditoAnt
		lCCCrd := lCCCrd .and. cCustoCrd 	<> cCustoCAnt	
		lITCrd := lITCrd .and. cItemCrd		<> cItemCAnt
		lCLCrd := lCLCrd .and. cClVlCrd		<> cCLVLCAnt

		If cTipoAnt $ "1/3" .and. (lCtDeb .or. lCcDeb .or. lItDeb .or. lClDeb )
			lAltDeb := .T.
		EndIf
		If cTipoAnt $ "2/3" .and. (lCtCrd .or. lCcCrd .or. lItCrd .or. lClCrd )
			lAltCrd := .T.
		EndIf
	EndIf
EndIf

If cTipoAnt == '3'
	lPartDob	:= .T.
Else
	lPartDob	:= .F.
EndIf	

If lAtSldBase
	// Desgravacao de Saldos de Lote
	BEGIN TRANSACTION

	// subtrai o saldo atual da conta no ct6
	If cTipoAnt $ '1/3'
		//DsGravaCT6(cLote,cSubLote,"1",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lPartDob)
		GravaCT6(cLote,cSubLote,"1",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lPartDob, "-")		
	EndIf
	If cTipoAnt $ '2/3'
		//DsGravaCT6(cLote,cSubLote,"2",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lPartDob)
		GravaCT6(cLote,cSubLote,"2",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lPartDob, "-")
	EndIf

	// subtrai o saldo atual da conta no ctc
	If cTipoAnt $ '1/3'
		//DsGravaCTC(cLote,cSubLote,cDoc,"1",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lPartDob)
		GravaCTC(cLote,cSubLote,cDoc,"1",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lPartDob, "-")		
	EndIf
	If cTipoAnt $ '2/3'
		//DsGravaCTC(cLote,cSubLote,cDoc,"2",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lPartDob)
		GravaCTC(cLote,cSubLote,cDoc,"2",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lPartDob, "-")		
	EndIf

	END TRANSACTION
EndIf
					
If ! __IsCtbJob
	// DesGravacao de Saldos de Contas
	If lAtuSldCT7
		If lAltDeb .and. lCtDeb 
			If lAtSldBase
				//DSGravaCT7(cDebitoAnt,"1",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,dDataLP,nOpc)
				GRAVACT7(nOpc,cDebitoAnt,""/*cContaCrd*/,"1"/*cTipo*/,dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,.F./*lZera*/,dDataLP,lTrbProc,"-"/*cOperacao*/)
			Else		
				lMudouSld	:= .T.
			EndIf
		EndIf
		If lAltCrd .and. lCtCrd
			If lAtSldBase
				//DSGravaCT7(cCreditoAnt,"2",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,dDataLP,nOpc)
				GRAVACT7(nOpc,""/*cContaDeb"*/,cCreditoAnt,"2"/*cTipo*/,dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,.F./*lZera*/,dDataLP,lTrbProc,"-"/*cOperacao*/)
			Else		
				lMudouSld	:= .T.
			EndIf
		EndIf
	EndIf
	
	// DesGravacao de Saldos de Centro de Custo
	If lCusto .And. lAtuSldCT3
		If lAltDeb .and. (lCtDeb .or. lCCDeb)
			If lAtSldBase
				//DSGravaCT3(cDebitoAnt,cCustoDAnt,"1",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,dDataLP,nOpc)
				GRAVACT3(cDebitoAnt,cCustoDAnt,""/*cContaCrd*/,""/*cCustoCrd*/,"1"/*cTipo*/,dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,,dDataLP,nOpc,lTrbProc,"-"/*cOperacao*/)	
		    	//Se nao existir nenhum dos pontos de entrada de atualizacao de saldos.
				If !lGrvCT7 .And. !lGrvCT3 .And. !lGrvCT4 .And. !lGrvCTI		
					If lCCDeb
						//Atualiza Flag de Saldos Compostos do Centro de Custo Debito                       		
						cChave	:= "CTT"+cMoedaAnt+cTpSaldAnt+cCustoDant+DTOS(dData)
						FlgSldComp("CTU",cChave)		
						#IfNDEF TOP	//Se for codebase atualiza o flag do CT2
							AtuFlgCmp(dData,"CTT",cCustoDAnt,cMoedaAnt,cTpSaldAnt)
						#EndIf
					EndIf
				EndIf		
			Else		
				lMudouSld	:= .T.		
			EndIf
		EndIf
			
		If lAltCrd .and. (lCtCrd .or. lCCCrd)
			If lAtSldBase
				//DSGravaCT3(cCreditoAnt,cCustoCAnt,"2",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,dDataLP,nOpc)
				GRAVACT3(""/*cContaDeb*/,""/*cCustoDeb*/,cCreditoAnt,cCustoCAnt,"2"/*cTipo*/,dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,,dDataLP,nOpc,lTrbProc,"-"/*cOperacao*/)
		    	//Se nao existir nenhum dos pontos de entrada de atualizacao de saldos.
				If !lGrvCT7 .And. !lGrvCT3 .And. !lGrvCT4 .And. !lGrvCTI		
					//Atualiza Flag de Saldos Compostos do Centro de Custo Credito		
					If lCCCrd
						cChave	:= "CTT"+cMoedaAnt+cTpSaldAnt+cCustoCant+DTOS(dData)
						FlgSldComp("CTU",cChave)				
						#IfNDEF TOP	//Se for codebase atualiza o flag do CT2
							AtuFlgCmp(dData,"CTT",cCustoCAnt,cMoedaAnt,cTpSaldAnt)
						#EndIf
					EndIf
				EndIf
		    Else
				lMudouSld	:= .T.
			EndIf		
		EndIf              	
	EndIf
	
	// DesGravacao de Saldos de Item Contabil
	If lItem .And. lAtuSldCT4
		If lAltDeb .and. (lCtDeb .or. lCCDeb .or. lItDeb) 
			If lAtSldBase
				//DSGravaCT4(cDebitoAnt,cCustoDAnt,cItemDAnt,"1",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,dDataLP,nOpc)
				GRAVACT4(cDebitoAnt,cCustoDAnt,cItemDAnt,""/*cContaCrd*/,""/*cCustoCrd*/,""/*cItemCrd*/,"1"/*cTipo*/,dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,,dDataLP,nOpc,lTrbProc,"-"/*cOperacao*/)
		    	//Se nao existir nenhum dos pontos de entrada de atualizacao de saldos.
				If !lGrvCT7 .And. !lGrvCT3 .And. !lGrvCT4 .And. !lGrvCTI			
					//Atualiza Flag de Saldos Compostos do Item Debito
					If lItDeb
						cChave	:= "CTD"+cMoedaAnt+cTpSaldAnt+cItemDAnt+DTOS(dData)
						FlgSldComp("CTU",cChave)		   
						#IfNDEF TOP	//Se for codebase atualiza o flag do CT2
							AtuFlgCmp(dData,"CTD",cItemDAnt,cMoedaAnt,cTpSaldAnt)						
						#EndIf
					EndIf
					
					//Atualiza Flag de Saldos Compostos Item/C.Custo Debito
					If lItDeb .or. lCCDeb
						cChave	:= cMoedaAnt+cTpSaldAnt+cItemDAnt+cCustoDAnt+DTOS(dData)
						FlgSldComp("CTV",cChave)				
					EndIf													
				EndIf               		
			Else
				lMudouSld	:= .T.			
			EndIf
		EndIf
			
		If lAltCrd .and. (lCtCrd .or. lCCCrd .or. lItCrd) 
			If lAtSldBase	
				//DSGravaCT4(cCreditoAnt,cCustoCAnt,cItemCAnt,"2",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,dDataLP,nOpc)
				GRAVACT4(""/*cContaDeb*/,""/*cCustoDeb*/,""/*cItemDeb*/,cCredito,cCustoCAnt,cItemCAnt,"2"/*cTipo*/,dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,,dDataLP,nOpc,lTrbProc,"-"/*cOperacao*/)
		
		    	//Se nao existir nenhum dos pontos de entrada de atualizacao de saldos.
				If !lGrvCT7 .And. !lGrvCT3 .And. !lGrvCT4 .And. !lGrvCTI			
					//Atualiza Flag de Saldos Compostos do Item Credito			
					If lItCrd
						cChave	:= "CTD"+cMoedaAnt+cTpSaldAnt+cItemCAnt+DTOS(dData)
						FlgSldComp("CTU",cChave)				            
						#IfNDEF TOP		//Se for codebase atualiza o flag do CT2
							AtuFlgCmp(dData,"CTD",cItemCAnt,cMoedaAnt,cTpSaldAnt)										
						#EndIf
					EndIf			
						//Atualiza Flag de Saldos Compostos Item/C.Custo Credito			
					If lItCrd .or. lCCCrd
						cChave	:= cMoedaAnt+cTpSaldAnt+cItemCAnt+cCustoCAnt+DTOS(dData)
						FlgSldComp("CTV",cChave)				
					EndIf		
				EndIf
			Else
				lMudouSld	:= .T.
			EndIf
		EndIf		
	EndIf
	
	// Desgravacao dos Saldos da Classe de Valor
	If lCLVL .And. lAtuSldCTI
		If lAltDeb .and. (lCtDeb .or. lCCDeb .or. lItDeb .or. lClDeb) 
			If lAtSldBase
				//DSGravaCTI(cDebitoAnt,cCustoDAnt,cItemDAnt,cCLVLDAnt,"1",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,dDataLP,nOpc)
				GRAVACTI(cDebitoAnt,cCustoDAnt,cItemDAnt,cCLVLDAnt,""/*cContaCrd*/,""/*cCustoCrd*/,""/*cItemCrd*/,""/*cClVlrCrd*/,"1"/*cTipo*/,dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,,dDataLP,nOpc,lTrbProc,"-"/*cOperacao*/)	
		    	//Se nao existir nenhum dos pontos de entrada de atualizacao de saldos.
				If !lGrvCT7 .And. !lGrvCT3 .And. !lGrvCT4 .And. !lGrvCTI
					//Atualiza Flag de Saldos Compostos da Clsse de Valor Debito
					If lClDeb
						cChave	:= "CTH"+cMoedaAnt+cTpSaldAnt+cCLVLDAnt+DTOS(dData)
						FlgSldComp("CTU",cChave)		
						#IfNDEF TOP
							AtuFlgCmp(dData,"CTH",cCLVLDAnt,cMoedaAnt,cTpSaldAnt)											
						#EndIf
					EndIf
					
					//Atualiza Flag de Saldos Compostos CL.Valor/C.Custo Debito
					If lClDeb .or. lCCDeb
						cChave	:= cMoedaAnt+cTpSaldAnt+cCLVLDAnt+cCustoDAnt+DTOS(dData)
						FlgSldComp("CTW",cChave)				
					EndIf						
				
					//Atualiza Flag de Saldos Compostos CL.Valor/Item Debito
					If lClDeb .or. lItDeb
						cChave	:= cMoedaAnt+cTpSaldAnt+cItemDAnt+cCLVLDAnt+DTOS(dData)
						FlgSldComp("CTX",cChave)				
					EndIf										
				
					//Atualiza Flag de Saldos Compostos CL.Valor/Item/C.Custo Debito
					If lClDeb .or. lItDeb .or. lCCDeb
						cChave	:= cMoedaAnt+cTpSaldAnt+cCLVLDAnt+cItemDAnt+cCustoDAnt+DTOS(dData)
						FlgSldComp("CTY",cChave)				
					EndIf									
				EndIf
			Else
				lMudouSld	:= .T.
			EndIf
		EndIf		
	
		If lAltCrd .and. (lCtCrd .or. lCCCrd .or. lItCrd .or. lClCrd) 
			If lAtSldBase
				//DSGravaCTI(cCreditoAnt,cCustoCAnt,cItemCAnt,cCLVLCAnt,"2",dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,dDataLP,nOpc)
				GRAVACTI(""/*cContaDeb*/,""/*cCustoDeb*/,""/*cItemDeb*/,""/*cClVlrDeb*/,cCreditoAnt,cCustoCAnt,cItemCAnt,cCLVLCAnt,"2"/*cTipo*/,dData,cMoedaAnt,nValorAnt,cTpSaldAnt,lReproc,lAtSldBase,,dDataLP,nOpc,lTrbProc,"-"/*cOperacao*/)
				
	   			//Se nao existir nenhum dos pontos de entrada de atualizacao de saldos.
				If !lGrvCT7 .And. !lGrvCT3 .And. !lGrvCT4 .And. !lGrvCTI
					//Atualiza Flag de Saldos Compostos da Clsse de Valor Credito
					If lClCrd
						cChave	:= "CTH"+cMoedaAnt+cTpSaldAnt+cCLVLCAnt+DTOS(dData)
						FlgSldComp("CTU",cChave)  
						#IfNDEF TOP
							AtuFlgCmp(dData,"CTH",cCLVLCAnt,cMoedaAnt,cTpSaldAnt)													
						#EndIf
					EndIf
					
					//Atualiza Flag de Saldos Compostos CL.Valor/C.Custo Credito
					If lClCrd .or. lCCCrd			
						cChave	:= cMoedaAnt+cTpSaldAnt+cCLVLCAnt+cCustoCAnt+DTOS(dData)
						FlgSldComp("CTW",cChave)				
					EndIf								
				
					//Atualiza Flag de Saldos Compostos CL.Valor/Item Credito
					If lClCrd .or. lItCrd							
						cChave	:= cMoedaAnt+cTpSaldAnt+cItemCAnt+cCLVLCAnt+DTOS(dData)
						FlgSldComp("CTX",cChave)				
					EndIf								
				
					//Atualiza Flag de Saldos Compostos CL.Valor/Item./C.Custo Credito
					If lClCrd .or. lItCrd .or. lCCCrd
						cChave	:= cMoedaAnt+cTpSaldAnt+cCLVLCAnt+cItemCAnt+cCustoCAnt+DTOS(dData)
						FlgSldComp("CTY",cChave)				
					EndIf			
				EndIf
			Else
				lMudouSld	:= .T.		
			EndIf			    	
		EndIf
	EndIf	

	If lAtSldBase
		//desgrava saldo do cubo
		If _lCtbIsCube .And. CtbIsCube()
			CtbDsGrCub( nValorAnt, cTipoAnt, cTpSaldAnt, cMoedaAnt, dData, cDebitoAnt, cCreditoAnt, cCustoDAnt, cCustoCAnt, cItemDAnt, cItemCAnt, cCLVLDAnt, cCLVLCAnt, aEntidAnt)
		EndIf
	Else
		lMudouSld	:= .T.		
	EndIf			    	

EndIf

If nTotInf <> Nil .And. nOpc = 5
	BEGIN TRANSACTION
	CtbGrvlInf(dData,cLote,cSubLote,cDoc,cMoeda,nTotInf,nOpc)
	END TRANSACTION
EndIf

//Atualiza a ultima data de atualização do saldo
If lMudouSld .And. !lAtSldBase .And. !__IsCtbJob
	AtuCv7Date(cTpSaldAnt,cMoedaAnt,dData)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbDsGrCubºAutor  ³Microsiga           º Data ³  16/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Desgrava o saldo dos cubos (subtrai)                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function CtbDsGrCub( nValorAnt, cTipoAnt, cTpSaldAnt, cMoedaAnt, dData, cDebitoAnt, cCreditoAnt, cCustoDAnt, cCustoCAnt, cItemDAnt, cItemCAnt, cCLVLDAnt, cCLVLCAnt, aEntidAnt)
		
Local cAliasAux := Alias()
Local cQuery := ""
Local nEntid 
Local aEntidAux := {}

If _lDefTopCTB
	If nQtdEntid == NIL
		nQtdEntid:= If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor
	EndIf	 
	
	If oConjCubos == NIL
		If _lCtbIsCube .And. CtbIsCube()
			oConjCubos := Ctb_Load_Cubes()
		EndIf
	EndIf	 
	
	aAdd( aEntidAux, { cDebitoAnt, "CT2_DEBITO", cCreditoAnt, "CT2_CREDIT" } )
	aAdd( aEntidAux, { cCustoDAnt, "CT2_CCD", cCustoCAnt, "CT2_CCC" } )
	aAdd( aEntidAux, { cItemDAnt, "CT2_ITEMD",cItemCAnt, "CT2_ITEMC" } )
	aAdd( aEntidAux, { cCLVLDAnt, "CT2_CLVLDB", cCLVLCAnt, "CT2_CLVLCR" } )
	
	For nEntid := 1 TO ( nQtdEntid - 4 ) // quatro entidades sai padrao Conta/Centro Custo/Item Contabil/Classe de Valor
		aAdd(aEntidAux, { aEntidAnt[nEntid, 1], "CT2_EC"+StrZero(nEntid+4,2)+"DB", aEntidAnt[nEntid, 2], "CT2_EC"+StrZero(nEntid+4,2)+"CR"} )
	Next
	
	For nEntid := 1 TO nQtdEntid
		cQuery += If( nEntid == 1, " SELECT ", "")
		cQuery += "'"+aEntidAux[nEntid, 1]+"' "+aEntidAux[nEntid, 2]+", "
		cQuery += "'"+aEntidAux[nEntid, 3]+"' "+aEntidAux[nEntid, 4]+", "		
	Next
	cQuery += Str(nValorAnt,TamSX3('CT2_VALOR')[1],TamSX3('CT2_VALOR')[2]) + " CT2_VALOR, "
	cQuery += "'"+cTipoAnt+"'" + " CT2_DC, "
	cQuery += "'"+cTpSaldAnt+"'" + " CT2_TPSALD, "
	cQuery += "'"+cMoedaAnt+"'" + " CT2_MOEDLC, "
	cQuery += "'"+DTOS(dData)+"'" + " CT2_DATA, "
	cQuery += " MAX(R_E_C_N_O_) RECNO "  //para pegar soh um registro da CT0
	cQuery += " FROM "+RetSqlName("CT0")
	
	ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "_TMPCT2_", .T., .T. )
	TcSetField("_TMPCT2_","CT2_DATA","D",8,0)
	TcSetField("_TMPCT2_","CT2_VALOR","N",TamSX3('CT2_VALOR')[1],TamSX3('CT2_VALOR')[2])
	
	Ctb_Run_Cubes(oConjCubos,"_TMPCT2_"/*cAliasMov*/,"-"/*cOperacao*/)   //grava saldo nos cubos
	
	dbSelectArea("_TMPCT2_")
	dbCloseArea()
	
	dbSelectArea(cAliasAux)

EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbOutrEntºAutor  ³Microsiga           º Data ³  16/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna array com conteudo atual e da base das outras       º±±
±±º          ³entidades                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CtbOutrEnt( lMemory, cArqTmp, lSimula, cTabCTK, cTabCT2 )
Local aEntid := {}
Local aEntidAnt := {}
Local nEntid
Local cCpoDeb
Local cCpoCrd

Default lMemory := .F.
Default cArqTmp	:= "TMP"
Default lSimula	:= .F.
Default cTabCTK	:= "CTK"
Default cTabCT2	:= "CT2"

If _lDefTopCTB

	If nQtdEntid == NIL
		nQtdEntid:= If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor
	EndIf	 
	
	aEntid := {}
	aEntidAnt := {}
	For nEntid := 1 TO ( nQtdEntid - 4 ) //quatro entidades sao padrao Conta /CC / Item / Classe de Valor
	    cCpoDeb := CtbCposCrDb("", "D", StrZero(nEntid + 4,2)) 
		cCpoCrd := CtbCposCrDb("", "C", StrZero(nEntid + 4,2))  
		If lMemory
			aAdd(aEntid, { &("M->"+cCpoDeb), &("M->"+cCpoCrd) } )
		Else		
			aAdd(aEntid, { &(cArqTmp+ "->" +cCpoDeb), &(cArqTmp+ "->" +cCpoCrd) } )
		EndIf
		aAdd(aEntidAnt, { &("CT2->"+cCpoDeb), &("CT2->"+cCpoCrd) } )
	Next

EndIf
	
Return { aEntid, aEntidAnt }

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CtbGrvlInf ³ Autor ³ Simone Sato           ³ Data ³14.02.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava Valor Informado no  CT6_INF					          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CtbGrvlInf(dData,cLote,cSubLote,cMoeda,nTotInf,nOpc)		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTB		                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³dData    = Data                                             ³±±
±±³          ³cLote    = Numero do Lote                                   ³±±
±±³          ³cSubLote = Numero do SubLote                                ³±±
±±³          ³cDoc     = Numero do Documento                              ³±±
±±³          ³cMoeda   = Codigo da Moeda                                  ³±±
±±³          ³nTotInf  = Valor Total Informado para o documento           ³±±
±±³          ³nOpc     = Opcao atual em execucao                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbGrVlInf(dData,cLote,cSubLote,cDoc,cMoeda,nTotInf,nOpc)

Local aSaveArea	:= GetArea(), nDimLot := 0

// Saldo por Documento
dbSelectArea('CTC')
dbSetOrder(1)
If MsSeek(xFilial('CTC')+dtos(dData)+cLote+cSubLote+cDoc+cMoeda)

	// No caso de exclusao, caso ainda tenha valores digitados nao manipula o valor   
	// Tratamento necessario pois a exclusao do CTBA101 e por linha nao deletando o documento
	If nOpc = 5 .And. CTC->CTC_DIG > 0
		Return .T.
	EndIf
	
	RecLock( "CTC", .F. )
	
	// Valor informado a ser diminuido
	nDimLot := CTC->CTC_INF

	If nOpc # 5 .And. !(IsIncallStack("Ctb280Proc")) 		// Caso positivo altere para o valor recebido
		CTC->CTC_INF := nTotInf
	Else			// Caso contrario eh exclusao ou seja zero o documento
		CTC->CTC_INF := 0.00
	EndIf
	MsUnlock()	
EndIf

// Saldo por Lote
dbSelectArea('CT6')
dbSetOrder(1)
If MsSeek( xFilial('CT6') + dtos(dData) + cLote + cSubLote + cMoeda ) .And. CTC->(Found())

	RecLock( "CT6", .F. )

	If !(IsIncallStack("Ctb280Proc")) //Se não for oriundo de rateio CTBA280 
		If nOpc # 5 	// Caso positivo altere para o valor recebido
			CT6->CT6_INF -= nDimLot
			CT6->CT6_INF += nTotInf
		Else
			If nDimLot <> 0
				CT6->CT6_INF -= nDimLot
			Else
				CT6->CT6_INF -= nTotInf
			EndIf
		EndIf
	Else
		CT6->CT6_INF := nDimLot	
	EndIf
	MsUnlock()	
EndIf

RestArea(aSaveArea)

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CtGrVlMoed  ³ Autora³ Simone Mie Sato     ³ Data ³ 22.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava valor em outra moeda                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CtGrVlMoed()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ dData	  = Data do Lancamento                            ³±±
±±³          ³ cLote	  = Lote           	                              ³±±
±±³          ³ cSublote   = SubLote                                       ³±±
±±³          ³ cDoc       = Documento                                     ³±±
±±³          ³ cLinha     = Numero da Linha                               ³±±
±±³          ³ cTpSald    = Tipo do Saldo                                 ³±±
±±³          ³ cMoeda     = Moeda                                         ³±±
±±³          ³ cEmpOri    = Empresa Origem                                ³±±
±±³          ³ cFilOri    = Filial Origem                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtGrVlMoed(dData,cLote,cSubLote,cDoc,cLinha,cTpSald,cMoeda,cEmpOri,cFilOri,nValor,cDc,;
	cContaDeb,cDigDeb,cContaCrd,cDigCrd,cCustoDeb,cCustoCrd,cItemdeb,cItemCrd,cClVlDeb,cClVlCrd,;
	cLP,cSequenc,cOrigem,cAglut,cCriter,cHp,cHist,cSeqLan,cSeqHis,dDatalP,cSlBase,cKeyCT2,dDtCV3)

Local aSaveArea	:= GetArea()
DEFAULT cKeyCT2 := ""
DEFAULT dDtCV3	:= CTOD("  /  /  ")

dbSelectArea("CT2")
dbSetOrder(1)
If !MsSeek(xFilial("CT2")+dtos(dData)+cLote+cSubLote+cDoc+cLinha+cTpSald+cEmpOri+cFilOri+cMoeda)
	Reclock("CT2",.T.)
	CT2->CT2_FILIAL		:= xFilial("CT2")
	CT2->CT2_DATA		:= dData
	CT2->CT2_LOTE		:= cLote
	CT2->CT2_SBLOTE		:= cSubLote
	CT2->CT2_DOC		:= cDoc
	CT2->CT2_LINHA		:= cLinha
	CT2->CT2_FILORI		:= cFilOri
	CT2->CT2_EMPORI		:= cEmpOri                 
	CT2->CT2_DC			:= cDc
	CT2->CT2_DEBITO		:= cContaDeb
	CT2->CT2_DCD		:= cDigDeb
	CT2->CT2_CREDIT		:= cContaCrd
	CT2->CT2_DCC		:= cDigCrd
	CT2->CT2_CCD		:= cCustoDeb
	CT2->CT2_CCC		:= cCustoCrd	
	CT2->CT2_ITEMD		:= cItemDeb
	CT2->CT2_ITEMC		:= cItemCrd
	CT2->CT2_CLVLDB		:= cClVlDeb
	CT2->CT2_CLVLCR		:= cClVlCrd
	CT2->CT2_LP			:= cLP
	CT2->CT2_SEQUEN		:= cSequenc
	CT2->CT2_ROTINA		:= FUNNAME()
	CT2->CT2_ORIGEM		:= cOrigem
	CT2->CT2_AGLUT		:= cAglut
	CT2->CT2_MOEDLC		:= cMoeda
	CT2->CT2_TPSALD		:= cTpSald
	CT2->CT2_HP			:= cHP
	CT2->CT2_HIST		:= cHist
	CT2->CT2_SEQLAN		:= cSeqLan
	CT2->CT2_SEQHIS		:= cSeqHis
	CT2->CT2_MANUAL		:= "1"
	CT2->CT2_DTLP		:= dDataLp
	CT2->CT2_SLBASE		:= cSlBase
Else
	RecLock("CT2",.F.)	
EndIf
If Empty(CT2->CT2_KEY)
	CT2->CT2_KEY := cKeyCT2 
EndIf
If Empty(CT2->CT2_DTCV3)
	CT2->CT2_DTCV3 := dDtCV3
EndIf
CT2->CT2_VALOR	:= nValor              
CT2->CT2_CRCONV	:= cCriter
MsUnlock()

RestArea(aSaveArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NewCV3byCTºAutor  ³Marcos S. Lobo      º Data ³  01/26/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria registro no arquivo de rastreamento CV3 a partir do CTKº±±
±±º          ³posicionado.                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP - DetProva() - MATXFUNA e CTBGRAVA() - CTBXFUN		  º±±
±±º          ³ Gravação de lançamentos de integraçao              		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NewCV3byCTK(lSimula,cTabCTK,cTabCT2)
     
Local lExistGRVCV3 := ExistBlock("GRVCV3")

Default lSimula	:= .F.
Default cTabCTK := "CTK"
Default cTabCT2 := "CT2"

If ( lCTxTABORI == Nil ) .Or. ( lCTxRECORI == Nil ) .Or. ( lCTxRECDES == Nil ) .Or. ( lCTKRECCV3 == Nil )
	// Funcao que verIfica se existe configuracao para Rastreamento Automatico
	RastAutom(lSimula,cTabCTK,cTabCT2)
EndIf

RecLock("CV3",.T.)
CV3->CV3_FILIAL	:=	xFilial("CV3")
CV3->CV3_DTSEQ	:=	CTK->CTK_DATA
CV3->CV3_SEQUEN	:=	CTK->CTK_SEQUEN      
CV3->CV3_DC		:=	CTK->CTK_DC
CV3->CV3_LP		:= 	CTK->CTK_LP
CV3->CV3_LPSEQ	:=	CTK->CTK_LPSEQ
CV3->CV3_KEY	:=	CTK->CTK_KEY	
CV3->CV3_DEBITO	:=	CTK->CTK_DEBITO
CV3->CV3_CREDIT	:= 	CTK->CTK_CREDIT
CV3->CV3_VLR01	:=	CTK->CTK_VLR01
CV3->CV3_VLR02	:= 	CTK->CTK_VLR02
CV3->CV3_VLR03	:=	CTK->CTK_VLR03
CV3->CV3_VLR04	:= 	CTK->CTK_VLR04
CV3->CV3_VLR05	:=	CTK->CTK_VLR05
CV3->CV3_HIST	:=	CTK->CTK_HIST
CV3->CV3_CCC	:=	CTK->CTK_CCC
CV3->CV3_CCD	:=	CTK->CTK_CCD
CV3->CV3_ITEMC	:= 	CTK->CTK_ITEMC
CV3->CV3_ITEMD	:=	CTK->CTK_ITEMD
CV3->CV3_CLVLDB	:=	CTK->CTK_CLVLDB
CV3->CV3_CLVLCR	:= 	CTK->CTK_CLVLCR
CV3->CV3_MOEDLC	:=	CTK->CTK_MOEDLC

#IfDEF TOP		
If !lAS400				///SE NÃO FOR AS/400
	If lCTxTABORI
		CV3->CV3_TABORI	:= CTK->CTK_TABORI
	EndIf
	If lCTxRECORI 
		CV3->CV3_RECORI	:= CTK->CTK_RECORI
	EndIf				
	If lCTxRECDES 							/// NA CHAMADA PELA DETPROVA NAO VAI ESTAR PREENCHIDO
		CV3->CV3_RECDES := CTK->CTK_RECDES	/// NA CHAMADA PELA CTBGRAVA() JA ESTARA PREENCHIDO
	EndIf
EndIf
#EndIf

CV3->(MsUnlock())  

#IfDEF TOP		
If !lAS400				///SE NÃO FOR AS/400
	If lCTKRECCV3
		dbSelectArea("CTK")
		RecLock("CTK",.F.)
		CTK->CTK_RECCV3	:= alltrim(str(int(CV3->(Recno()))))/// GUARDA O CV3 CORRESP. NO CTK.
		CTK->(MsUnlock())									/// USADO CTBXFUN - CTBGRAVA()
	EndIf			
EndIf
#EndIf

dbSelectArea("CV3")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para complementar a gravacao da tabela CV3 - campos de usuário. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lExistGRVCV3 .And. !lSimula
	ExecBlock( "GRVCV3", .F., .F. )
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CT2ClearLAºAutor  ³Marcos S. Lobo      º Data ³  01/26/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Limpa o flag de contabilização (_LA / _DTLANC) nas tabelas  º±±
±±º          ³de origem de integração baseado no CT2 posicionado          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP - Exclusão de Lançamentos de Integração  				  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CT2ClearLA(cModoClr)

Local aAreaOri	:= GetArea()
Local aAreaCT2	:= CT2->(GetArea())

Local lCanProc	:= .F.				/// VERIfICACAO DOS CAMPOS QUE DEVEM SER CRIADOS CTK e CV3
Local cRetorno	:= "2"				/// RETORNO '1'=Excluir CT2 flags limpos, '2'=Excluir CT2 sem Flags, '3'=Cancelar Exclusao CT2
Local cRecCT2	:= ""				/// NUMERO DE RECNO() DO CT2 (CARACTER) PARA SEEK e WHILE NO CV3
Local cFilCV3	:= ""				/// xFilial() do CV3
Local lSemOrig	:= .F.				/// REGISTROS SEM ORIGEM PARA RASTREAMENTO

Local cTabAtu  := ""
Local cCpoFlag := ""  
Local cNoDia   := ""
Local cDiaCTB  := ""	
Local xInFlag  := ""
Local cAliasOrig := ""
Local nRecOrigem  := 0
Local lCtbGrvUsu  := ExistBlock("CtbGrvUsu")
Local aAreaSFX := {}
Local lF1_DtLanc := SF1->( FieldPos( "F1_DTLANC" ) > 0 )
Local lF2_DtLanc := SF2->( FieldPos( "F2_DTLANC" ) > 0 )
Local lAtLan := .T.
Local cFilOriLnc := ""
Local lLimpaFlag := .F.

Default cModoClr	:= Alltrim(GetNewPar("MV_CTBAPLA","1"))	//"1"=Inativo,"2"=Pergunta,"3"=Automatico c/Alertas,"4"=Automático sem alertas


If cModoClr == "1"					/// SE A LIMPEZA DE FLAG ESTIVER DESLIGADA
	RestArea(aAreaCT2)
	RestArea(aAreaOri)
	Return "2"					/// PODE EXCLUIR CT2 sem limpar flags
EndIf

If CT2->(Eof())
	Return "2"
EndIf

// Funcao que verIfica se existe configuracao para Rastreamento Automatico
If ( lCTxTABORI == Nil ) .Or. ( lCTxRECORI == Nil ) .Or. ( lCTxRECDES == Nil ) .Or. ( lCTKRECCV3 == Nil )
	// Funcao que verIfica se existe configuracao para Rastreamento Automatico
	RastAutom()
EndIf

dbSelectArea("CTK")
lCanProc := lCTxTABORI .and. lCTxRECORI .and. lCTxRECDES .and. lCTKRECCV3	
If !lCanProc
	If !lBlind
		nAviso := 4
		While nAviso >= 3
			nAviso := Aviso(STR0008+STR0009,; //"Lançamentos de integração."#" - ATENCAO ! Administrador."
							STR0010+CRLF+;    //"Campos de rastreamento e remarcação de flags na origem."
							STR0011+CRLF+;    //"VerIfique criacao dos campos: "
							"CTK_TABORI (Char - 3)"+CRLF+;
							"CTK_RECORI (Char - 17)"+CRLF+;
							"CTK_RECDES (Char - 17)"+CRLF+;
							"CTK_RECCV3 (Char - 17)"+CRLF+;
							"CV3_TABORI (Char - 3)"+CRLF+;
							"CV3_RECORI (Char - 17)"+CRLF+;
							"CV3_RECDES (Char - 17)."+CRLF+;
							STR0012,;         //"Não será possível remarcação automática de flags."
							{STR0013,STR0014},3,"")   //"Excluir"##"Manter Reg."
							
			If nAviso == 1			/// Excluir mesmo assim (apaga CT2 mesmo sem limpar flag.
				cRetorno := "2"							
				__cArqFlags := TRBFlags("5")	/// REMARCACAO CANCELADA P/ USUARIO (linha)				
			ElseIf nAviso == 2      /// Cancela a exclusão do lançamento no CT2.
				cRetorno := "3"		
			EndIf		
		EndDo	
	Else
		If __lConOutR
			ConoutR("CT2ClearLA-CTBXFUN-"+STR0011+"CTK_TABORI,CTK_RECORI,CTK_RECDES,CTK_RECCV3,CV3_TABORI,CV3_RECORI,CV3_RECDES - Recno. "+cRecCT2+STR0015)//"VerIfique criacao dos campos: "#" do CT2 excluído, flags nao limpos."
		EndIf
	EndIf				
	RestArea(aAreaCT2)
	RestArea(aAreaOri)
	Return cRetorno					/// 2 = EXCLUIR CT2 sem limpar flags / 3 = Mantem Registro
EndIf

dbSelectArea("CT2")
dbSelectArea("CV3")
//cFilCV3 := CT2->CT2_FILORI      
//cFilCV3 := xFilial("CV3")
cFilOriLnc := CT2->CT2_FILORI
cFilCV3 := xFilial( "CV3" , cFilOriLnc )

If dbNickOrder("CV3","CV3RECDES") == 0
	If !lBlind
		nAviso := 4
		While nAviso >= 3
			nAviso := Aviso(STR0008+STR0009,; //"Lançamentos de integração."#" - ATENCAO ! Administrador."
							STR0016+CRLF+;    //"Indices de rastreamento e remarcação de flags na origem."
							STR0017+CRLF+;    //"VerIfique criacao de indices: "
							"CV3_FILIAL+CV3_RECDES - NickName CV3RECDES "+CRLF+;
							STR0018,;         //"Não será possível remarcação automática de flags."
							{STR0013,STR0014},3,"")//"Excluir"#"Manter reg."

			If nAviso == 1			/// Excluir mesmo assim (apaga CT2 mesmo sem limpar flag.
				cRetorno := "2"			
				__cArqFlags := TRBFlags("5")	/// REMARCACAO CANCELADA P/ USUARIO (linha)				
			ElseIf nAviso == 2      /// Cancela a exclusão do lançamento no CT2.
				cRetorno := "3"		
			EndIf		
		EndDo		
    Else
		If __lConOutR
			ConoutR("CT2ClearLA-CTBXFUN-"+STR0017+CRLF+"CV3_FILIAL+CV3_RECDES - NickName CV3RECDES "+CRLF+" - Recno. "+cRecCT2+STR0015)  //"VerIfique criacao de indices: "#" do CT2 excluído, flags nao limpos."
		EndIf
    EndIf
    RestArea(aAreaCT2)
	RestArea(aAreaOri)
	Return cRetorno					/// 2 = EXCLUIR CT2 sem limpar flags / 3 = Mantem Registro
EndIf

If cModoClr == "2"
	If !lBlind
		If ValType(__cCleanLA) == Nil .or. __cCleanLA <> CT2->(CT2_FILIAL+DTOC(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC)
			nAviso := 1
			nAviso := Aviso("Doc: "+CT2->(DTOC(CT2_DATA)+" - "+CT2_LOTE+" - "+CT2_SBLOTE+" - "+CT2_DOC),;
							STR0019;  //"Limpar flags de contabilização nas tabelas de origem ?"
							,{STR0020,STR0021,STR0022},2,STR0008)  //"Sim"#"Não"#"Não Excluir"#"Lancamento de Integração."
							
			If nAviso == 1
				__cRetClean := "1"			///PODE DELECTAR CT2 - EFETUA REMARCAÇÃO DOS FLAGS 
			ElseIf nAviso == 2
				__cRetClean := "2"			///PODE PODE DELETAR CT2 - MAS NAO REMARCA (NAO PASSA PELA REMARCACAO)
				__cArqFlags := TRBFlags("4")	/// INCONSISTENTE REMARCACAO CANCELADA P/ USUARIO (DOC TODO).
			ElseIf nAviso == 3
				__cRetClean := "3"			///NAO PODE DELETAR CT2 - CANCELOU EXCLUSAO (NAO PASSA PELA REMARCACAO)
			EndIf
			
			__cCleanLA := CT2->(CT2_FILIAL+DTOC(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC)/// PARA NAO PERGUNTAR NOVAMENTE NO MESMO DOC.
			
			If __cRetClean >= "2"
				RestArea(aAreaCT2)
				RestArea(aAreaOri)
				Return __cRetClean					/// 1 = EXCLUI CT2 REMARCA FLAGS / 2 = EXCLUI CT2 SEM FLAGS / 3= NAO EXCLUI
			EndIf
		Else
			If __cRetClean >= "2"
				RestArea(aAreaCT2)
				RestArea(aAreaOri)
				Return __cRetClean					/// 1 = EXCLUI CT2 REMARCA FLAGS / 2 = EXCLUI CT2 SEM FLAGS / 3= NAO EXCLUI
			EndIf
		EndIf
	EndIf
EndIf

cRecCT2 := PADR( ALLTRIM(STR(INT( CT2->(Recno()) )) ),len(CV3->CV3_RECDES))

If _lDefTopCtb

	cQuery := " SELECT "
	cQuery += " CV3_TABORI, CV3_RECORI"
	cQuery += " FROM " + RetSqlName("CV3")+" CV3 "
	cQuery += " WHERE "
	cQuery += " CV3.D_E_L_E_T_ = ' ' "
	cQuery += " AND CV3_FILIAL = '"+cFilCV3+"' "
	cQuery += " AND CV3_RECDES = '"+cRecCT2+"' "
	cQuery += " AND CV3_DC != '4' "
	
	cQuery := ChangeQuery(cQuery)		   

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"CV3_QRY",.T.,.F.)

	If CV3_QRY->( Eof() )
		__cArqFlags := TRBFlags("3")					/// INCONSISTENTE NAO ENCONTRADO NO CV3
		lSemOrig := .T.
	Else
		While CV3_QRY->( ! Eof() )
			If Empty(CV3_QRY->CV3_TABORI) .or. Empty(CV3_QRY->CV3_RECORI)
				__cArqFlags := TRBFlags("1")					/// INCONSISTENTE TAB.REC. ORIGEM NAO GRAVADOS
				lSemOrig := .T.
			Else
				cAliasOrig := CV3_QRY->CV3_TABORI
				nRecOrigem := int(val(CV3_QRY->CV3_RECORI))
				dbSelectArea(cAliasOrig)
				MsGoTo(nRecOrigem)
				If (cAliasOrig)->(Eof()) .or. nRecOrigem <> (cAliasOrig)->(Recno())			/// SE NÃO ENCONTRAR NA ORIGEM
					__cArqFlags := TRBFlags("2")					/// INCONSISTENTE NAO ENCONTRADO NA ORIGEM
					lSemOrig := .T.
				EndIf
			EndIf
			CV3_QRY->( dbSkip() )
		EndDo	
	EndIf

	dbSelectArea("CV3_QRY")
	dbCloseArea()

Else

	If !MsSeek(cFilCV3+cRecCT2,.F.)
		__cArqFlags := TRBFlags("3")					/// INCONSISTENTE NAO ENCONTRADO NO CV3
		lSemOrig := .T.
	EndIf
	
	While CV3->(!Eof()) .and. CV3->CV3_FILIAL == cFilCV3 .and. CV3->CV3_RECDES == cRecCT2
		
		If CV3->CV3_DC == "4"		/// DESCONSIDERA CONTINUACOES DE HISTORICO
			CV3->(dbSkip())
			Loop
		EndIf
		
		If Empty(CV3->CV3_TABORI) .or. Empty(CV3->CV3_RECORI)
			__cArqFlags := TRBFlags("1")					/// INCONSISTENTE TAB.REC. ORIGEM NAO GRAVADOS
			lSemOrig := .T.
		Else
			cAliasOrig := CV3->CV3_TABORI
			nRecOrigem := int(val(CV3->CV3_RECORI))
			dbSelectArea(cAliasOrig)
			MsGoTo(nRecOrigem)
			If (cAliasOrig)->(Eof()) .or. nRecOrigem <> (cAliasOrig)->(Recno())			/// SE NÃO ENCONTRAR NA ORIGEM
				__cArqFlags := TRBFlags("2")					/// INCONSISTENTE NAO ENCONTRADO NA ORIGEM
				lSemOrig := .T.
				CV3->(dbSkip())
				Loop
			EndIf
		EndIf
	
		CV3->(dbSkip())
	EndDo

EndIf

If !lBlind .and. cModoCLR < "4" /// SE PERGUNTA AO USUÁRIO - DEMONSTRA SE HOUVER CV3 SEM RASTREAMENTO
	If ValType(__cCleanLA) == Nil .or. __cCleanLA <> CT2->(CT2_FILIAL+DTOC(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC)
		If lSemOrig 
			nAviso := 4
			While nAviso >= 3
				nAviso := 4
				nAviso := Aviso("Doc: "+CT2->(DTOC(CT2_DATA)+" - "+CT2_LOTE+" - "+CT2_SBLOTE+" - "+CT2_DOC),;
								STR0023+CT2->CT2_LINHA+STR0024+CRLF+;  //"Linha "##" no documento sem rastreamento."
								STR0025+CRLF+CRLF+;  	//"Excluir pode não remarcar todos flags na origem."
								STR0026+CRLF+;			//"Manter Reg. -> Cancela a Excluisão do Lancamento."
								STR0027+CRLF+;          //"Exc. + Flag -> Excluir Lancamentos e limpar flags possíveis."
								STR0028+CRLF,;          //"Exc. - Flag -> Excluir Lancamentos sem limpar flags."
								{STR0014,STR0029,STR0030,STR0031},3,STR0008)//"Manter Reg."#"Exc + Flag."#"Exc. - Flag."#"Ver Log"#"Lançamentos de integração."

				If nAviso == 1				/// REGISTROS NAO SERAO DELETADOS DO CT2
					cRetorno := "3"
					If MsgYesNo(STR0032,STR0033)//"Mesma resposta para todos no DOC ?"#"Manter Reg. -> Cancela a Excluisão do Lancamento."
						__cRetClean := "3"		/// 1 = EXCLUI CT2 REMARCA FLAGS / 2 = EXCLUI CT2 SEM FLAGS / 3= NAO EXCLUI
						__cCleanLA := CT2->(CT2_FILIAL+DTOC(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC)/// PARA NAO PERGUNTAR NOVAMENTE NO MESMO DOC.
					EndIf
					RestArea(aAreaCT2)
					RestArea(aAreaOri)
					Return cRetorno
				ElseIf nAviso == 2			/// REGISTROS SERAO DELETADOS DO CT2 LIMPANDO FLAGS POSSÍVEIS
					If MsgYesNo(STR0032,STR0034)//"Mesma resposta para todos no DOC ?"#"Exc. + Flag -> Excluir Lancamentos e limpar flags possíveis."
						__cRetClean := "1"		/// 1 = EXCLUI CT2 REMARCA FLAGS / 2 = EXCLUI CT2 SEM FLAGS / 3= NAO EXCLUI
						__cCleanLA := CT2->(CT2_FILIAL+DTOC(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC)/// PARA NAO PERGUNTAR NOVAMENTE NO MESMO DOC.
					EndIf
					Exit //SAI DO WHILE DE AVISO
				ElseIf nAviso == 3			/// REGISTROS SERAO DELETADOS DO CT2 SEM LIMPAR FLAGS
					cRetorno := "2"			
					If MsgYesNo(STR0032,STR0035)//"Mesma resposta para todos no DOC ?"#"Exc. - Flag -> Excluir Lancamentos e limpar flags possíveis."
						__cRetClean := "2"		/// 1 = EXCLUI CT2 REMARCA FLAGS / 2 = EXCLUI CT2 SEM FLAGS / 3= NAO EXCLUI
						__cCleanLA := CT2->(CT2_FILIAL+DTOC(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC)/// PARA NAO PERGUNTAR NOVAMENTE NO MESMO DOC.
						__cArqFlags := TRBFlags("4")	/// INCONSISTENTE REMARCACAO CANCELADA P/ USUARIO (TODO DOC).
					Else
						__cArqFlags := TRBFlags("5")	/// INCONSISTENTE REMARCACAO CANCELADA P/ USUARIO (LINHA).				
					EndIf
					RestArea(aAreaCT2)
					RestArea(aAreaOri)       
					Return cRetorno
				ElseIf nAviso == 4			/// EXIBE O LOG DE RASTREAMENTO E REGISTROS DELETADOS
					CTBShowFLG()		
				EndIf						
			EndDo
		EndIf
	Else            
		If __cRetClean >= "2"
			RestArea(aAreaCT2)
			RestArea(aAreaOri)
			Return __cRetClean					///1 = EXCLUI CT2 REMARCA FLAGS / 2 = EXCLUI CT2 SEM FLAGS / 3= NAO EXCLUI
		EndIf
	EndIf		
EndIf

///////////////////////////////////////////////////////////
/// LIMPEZA DOS FLAGS NAS TABELAS DE ORIGEM DOS LANÇAMENTOS
///////////////////////////////////////////////////////////

CV3->(MsSeek(cFilCV3+cRecCT2,.T.))

While CV3->(!Eof()) .and. CV3->CV3_FILIAL == cFilCV3 .and. CV3->CV3_RECDES == cRecCT2

	If Empty(CV3->CV3_TABORI) .or. Empty(CV3->CV3_RECORI) .or. CV3->CV3_DC == "4"
		CV3->(dbSkip())
		Loop
	EndIf
	
	cAliasOrig	:= CV3->CV3_TABORI
	nRecOrigem	:= Int(Val(CV3->CV3_RECORI))
	cCpoFlag 	:= ""
	xInFlag		:= ""
	cTabAtu  	:= ""

	dbSelectArea(cAliasOrig)
	MsGoTo(nRecOrigem)
	
	If (cAliasOrig)->(Eof()) .or. nRecOrigem <> (CV3->CV3_TABORI)->(Recno())			/// SE NÃO ENCONTRAR NA ORIGEM
		CV3->(dbSkip())
		Loop
	EndIf
	
	If cAliasOrig <> cTabAtu

		If __lClrFlag
			// Ponto de entrada de manipulação do campo de flag.
			// Utilizado pelo modulo de PLS.
			cCpoFlag := Execblock( "CTBCLRFLG" , .F., .F. , {cAliasOrig, nRecOrigem} )
			
			If ValType( cCpoFlag ) == 'C'
				If (cAliasOrig)->(FieldPos(cCpoFlag) > 0)
					If ValType( (cAliasOrig)->(cCpoFlag) ) == 'C'
						xInFlag := ''

					ElseIf ValType( (cAliasOrig)->(cCpoFlag) ) == 'N'
						xInFlag := 0
						
					ElseIf ValType( (cAliasOrig)->(cCpoFlag) ) == 'L'
						xInFlag := .F.
						
					ElseIf ValType( (cAliasOrig)->(cCpoFlag) ) == 'D'
						xInFlag  := CTOD("")
    				Else
						xInFlag  := Nil
					EndIf
				EndIf
			EndIf
		EndIf

		If Empty( cCpoFlag ) 
			cCpoFlag := PrefixoCpo(cAliasOrig) + "_LA"		/// CAMPO DO FLAG DE CONTABILIZACAO
			xInFlag  := ""							 			/// CONTEUDO PARA LIMPAR O FLAG DE CONTABILIZACAO
			
			If CV3->CV3_LP = '903'  //LANCAMENTO DO TMS - EMISSAO CUSTO TRANSPORTE (CAMPO DE FLAG ESPECIFICO DEVIDO O MESMO REGISTRO SER CONTABLIZADO 2X)
				cCpoFlag := PrefixoCpo(cAliasOrig) + "_DTLAEMI"		
				xInFlag  := CTOD("")							
			EndIf
	
			If (cAliasOrig)->(FieldPos(cCpoFlag) <= 0)
				cCpoFlag := PrefixoCpo(cAliasOrig) + "_DTLANC"		
				xInFlag  := CTOD("")							/// CONTEUDO PARA LIMPAR O FLAG DE CONTABILIZACAO
	
				If (cAliasOrig)->(FieldPos(cCpoFlag) <= 0)
					cCpoFlag := PrefixoCpo(cAliasOrig) + "_DCONTAB"		
					xInFlag  := CTOD("")							/// CONTEUDO PARA LIMPAR O FLAG DE CONTABILIZACAO

					/// VERIFICA REGISTROS DA SF1, POIS A FLAG CONTÁBIL ESTÁ SOMENTE NO CABEÇALHO
					If cAliasOrig == "SD1" .And. lF1_DtLanc
						cCpoFlag := "F1_DTLANC"		
						xInFlag  := CtoD("")
						aAreaSFX := SF1->( GetArea() )
						dbSelectArea( "SF1" )
						SF1->( dbSetOrder( 1 ) )
						SF1->( MsSeek( xFilial( "SF1" , cFilOriLnc ) + SD1->( D1_DOC + D1_SERIE + D1_FORNECE + D1_LOJA + D1_TIPO ) ) )						
					/// VERIFICA REGISTROS DA SF2, POIS A FLAG CONTÁBIL ESTÁ SOMENTE NO CABEÇALHO
					ElseIf cAliasOrig == "SD2" .And. lF2_DtLanc
						cCpoFlag := "F2_DTLANC"		
						xInFlag  := CtoD("")
						aAreaSFX := SF2->( GetArea() )
						dbSelectArea( "SF2" )
						SF2->( dbSetOrder( 1 ) )
						SF2->( MsSeek( xFilial( "SF2" , cFilOriLnc ) + SD2->( D2_DOC + D2_SERIE + D2_CLIENTE + D2_LOJA + D2_FORMUL + D2_TIPO ) ) )						
					ElseIf (cAliasOrig)->(FieldPos(cCpoFlag) <= 0)
						CV3->(dbSkip())								/// PROXIMO REGISTRO SEM ATUALIZA cTabAtu (DEVE VERIfICAR PROX. REG.)
						Loop
					EndIf
				EndIf
			EndIf
		EndIf

		If Empty( cCpoFlag ) .Or. xInFlag == Nil
			If __lConOutR
				ConoutR( 'Erro na limpeza dos Flags de contabilização. Origem: ' + cAliasOrig + " - Registro: " + Alltrim( Str( nRecOrigem ) ) )
			EndIf
		EndIf
		cTabAtu := cAliasOrig
	EndIf

	If !Empty(&(cCpoFlag))

		If cAliasOrig == "SD1" .And. lF1_DtLanc
			cAliasOrig := "SF1"
			SF1->( dbSetOrder( 1 ) )
			lAtLan := SF1->( MsSeek( xFilial( "SF1" , cFilOriLnc ) + SD1->( D1_DOC + D1_SERIE + D1_FORNECE + D1_LOJA + D1_TIPO ) ) )
		ElseIf cAliasOrig == "SD2" .And. lF2_DtLanc
			cAliasOrig := "SF2"
			SF2->( dbSetOrder( 1 ) )
			lAtLan := SF2->( MsSeek( xFilial( "SF2" , cFilOriLnc ) + SD2->( D2_DOC + D2_SERIE + D2_CLIENTE + D2_LOJA + D2_FORMUL + D2_TIPO ) ) )
		EndIf

		cNoDia  := PrefixoCpo(cAliasOrig) + "_NODIA"  
		cDiaCTB := PrefixoCpo(cAliasOrig) + "_DIACTB"  

		If lAtLan
			RecLock(cAliasOrig,.F.)							/// LIMPA O FLAG DE CONTABILIZACAO NA ORIGEM
			&(cCpoFlag) := xInFlag  
			
			If (cAliasOrig)->(FieldPos(cNoDia) > 0)   
				&(cNoDia) := ""
			EndIf
				
			If (cAliasOrig)->(FieldPos(cDiaCTB) > 0)   
				&(cDiaCTB) := ""
			EndIf
	
			(cAliasOrig)->(MsUnlock())
		EndIf	
		If lCtbGrvUsu 
			ExecBlock("CtbGrvUsu",.F.,.F.,alias())		
		EndIf
    EndIf    

	__cArqFlags := TRBFlags("0")				// REMARCAÇÃO DO RASTREAMENTO OK    
	
	CTBApLAMN(cAliasOrig)						// Limpa flags da tabelas nos cadastros de multiplas natureza (Rateio FIN)
		
	/// VERIfICA REGISTROS DO SE5 RELACIONADOS A BAIXA DE TITULOS (JUROS/MULTA/DESCONTO)
	If cAliasOrig == "SE5" .and. !Empty(SE5->E5_NUMERO)
		cKeySE5 := SE5->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIfOR+E5_LOJA+E5_SEQ)
		dbSelectArea("SE5")
		dbSetOrder(7)
		MsSeek(cKeySE5,.T.)
		While SE5->(!Eof()) .and. cKeySE5 == SE5->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIfOR+E5_LOJA+E5_SEQ)
		
			lLimpaFlag := !Empty(SE5->E5_LA)
		
			If lLimpaFlag
				If (CV3->CV3_LP == '531') .And. (SE5->(RecNo()) != Int(Val(CV3->CV3_RECORI)))
					lLimpaFlag := .F.
				EndIf
			EndIf	
			
		    If lLimpaFlag //!Empty(SE5->E5_LA) .AND. (SE5->(RecNo()) == Int(Val(CV3->CV3_RECORI)))
			    RecLock("SE5",.F.)
			    Field->E5_LA := ""
			    SE5->(MsUnlock())
			    
		    	CTBApLAMN(cAliasOrig)			/// Limpa flags da tabelas nos cadastros de multiplas natureza (Rateio FIN)
			EndIf
			dbSkip()
		EndDo
		
	EndIf

	CV3->(dbSkip())
EndDo

If !Empty( aAreaSFX )
	RestArea( aAreaSFX )
EndIf

RestArea(aAreaCT2)
RestArea(aAreaOri)

Return cRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBApLAMN ºAutor  ³Marcos S. Lobo      º Data ³  01/28/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Apaga flag de contabilizacao nos movimentos com Rateio de   º±±
±±º          ³Multiplas Naturezas ou Multiplas Naturezas por C.Custo      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTBApLAMN(cAliasPos)			/// Limpa flags da tabelas nos cadastros de multiplas natureza (Rateio FIN)

Local aAreaOri	:= GetArea()
Local aAreaMN
Local cFilSEV	:= xFilial("SEV")
Local cFilSEZ	:= xFilial("SEZ")
Local cAliasORI := ""

DEFAULT cAliasPos := ""

cAliasORI := cAliasPos

If !Empty(cAliasPos)
	aAreaMN := (cAliasPos)->(GetArea())
EndIf

If cAliasPos == "SEZ"			/// SE RASTREAMENTO ESTIVER PELO SEZ LOCALIZA O TÍTULO DE ORIGEM
	If SEZ->EZ_RECPAG == "R"	/// SE FOR REGISTRO DO CONTAS A RECEBER
		If SEZ->EZ_IDENT == "1" /// OPERACAO INCLUSAO
			dbSelectArea("SE1")
			dbSetorder(2)
			If MsSeek(xFilial("SE1")+SEZ->(EZ_CLIfOR+EZ_LOJA+EZ_PREFIXO+EZ_NUM+EZ_PARCELA+EZ_TIPO),.F.)
				If !Empty(SE1->E1_LA)
					RecLock("SE1",.F.)
					E1_LA := ""
					SE1->(MsUnlock())
				EndIf				
				cAliasPos := "SE1"	/// REMARCA TODOS REGISTROS DE MULT.NATUREZA RELACIONADOS AO TÍTULO
			EndIf			
			
		ElseIf SEZ->EZ_IDENT == "2"	/// OPERACAO DE BAIXA
			dbSelectArea("SE5")
			dbSetorder(7)
			cChaveE5 := xFilial("SE5")+SEZ->(EZ_PREFIXO+EZ_NUM+EZ_PARCELA+EZ_TIPO+EZ_CLIfOR+EZ_LOJA)
			If !Empty(SEZ->EZ_SEQ)
				cChaveE5+=SEZ->EZ_SEQ
			EndIf
			If MsSeek(cChaveE5,.F.)			/// FALTA RECPAG NA CHAVE SE5 (P/ NAO MISTURAR BX CP. E CR.)
				RecLock("SE5",.F.)
				E5_LA := ""
				SE5->(MsUnlock())
				cAliasPos := "SE5"	/// REMARCA TODOS REGISTROS DE MULT.NATUREZA RELACIONADOS AO TÍTULO
			EndIf
			
		EndIf
	Else
		If SEZ->EZ_IDENT == "1" /// OPERACAO INCLUSAO
			dbSelectArea("SE2")
			dbSetorder(1)	
			If MsSeek(xFilial("SE2")+SEZ->(EZ_PREFIXO+EZ_NUM+EZ_PARCELA+EZ_TIPO+EZ_CLIfOR+EZ_LOJA),.F.)
				RecLock("SE2",.F.)
				E2_LA := ""
				SE2->(MsUnlock())
				cAliasPos := "SE2"	/// REMARCA TODOS REGISTROS DE MULT.NATUREZA RELACIONADOS AO TÍTULO
			EndIf
	
		ElseIf SEZ->EZ_IDENT == "2"	/// OPERACAO DE BAIXA
			dbSelectArea("SE5")
			dbSetorder(7)
			cChaveE5 := xFilial("SE5")+SEZ->(EZ_PREFIXO+EZ_NUM+EZ_PARCELA+EZ_TIPO+EZ_CLIfOR+EZ_LOJA)
			If !Empty(SEZ->EZ_SEQ)
				cChaveE5+=SEZ->EZ_SEQ
			EndIf
			If MsSeek(cChaveE5,.F.)			/// FALTA RECPAG NA CHAVE SE5 (P/ NAO MISTURAR BX CP. E CR.)
				RecLock("SE5",.F.)
				E5_LA := ""
				SE5->(MsUnlock())
				cAliasPos := "SE5"	/// REMARCA TODOS REGISTROS DE MULT.NATUREZA RELACIONADOS AO TÍTULO
			EndIf
			
		EndIf
	EndIf
ElseIf cAliasPos == "SEV"			/// SE RASTREAMENTO ESTIVER PELO SEV LOCALIZA O TÍTULO DE ORIGEM
	If SEV->EV_RECPAG == "R"	/// SE FOR REGISTRO DO CONTAS A RECEBER
		If SEV->EV_IDENT == "1" /// OPERACAO INCLUSAO
			dbSelectArea("SE1")
			dbSetorder(2)
			If MsSeek(xFilial("SE1")+SEV->(EV_CLIfOR+EV_LOJA+EV_PREFIXO+EV_NUM+EV_PARCELA+EV_TIPO),.F.)
				RecLock("SE1",.F.)
				E1_LA := ""
				SE1->(MsUnlock())
				cAliasPos := "SE1"	/// REMARCA TODOS REGISTROS DE MULT.NATUREZA RELACIONADOS AO TÍTULO
			EndIf			
			
		ElseIf SEV->EV_IDENT == "2"	/// OPERACAO DE BAIXA
			dbSelectArea("SE5")
			dbSetorder(7)
			cChaveE5 := xFilial("SE5")+SEV->(EV_PREFIXO+EV_NUM+EV_PARCELA+EV_TIPO+EV_CLIfOR+EV_LOJA)
			If !Empty(SEV->EV_SEQ)
				cChaveE5+=SEV->EV_SEQ
			EndIf
			If MsSeek(cChaveE5,.F.)			/// FALTA RECPAG NA CHAVE SE5 (P/ NAO MISTURAR BX CP. E CR.)
				RecLock("SE5",.F.)
				E5_LA := ""
				SE5->(MsUnlock())
				cAliasPos := "SE5"	/// REMARCA TODOS REGISTROS DE MULT.NATUREZA RELACIONADOS AO TÍTULO
			EndIf
			
		EndIf
	Else
		If SEV->EV_IDENT == "1" /// OPERACAO INCLUSAO
			dbSelectArea("SE2")
			dbSetorder(1)	
			If MsSeek(xFilial("SE2")+SEV->(EV_PREFIXO+EV_NUM+EV_PARCELA+EV_TIPO+EV_CLIfOR+EV_LOJA),.F.)
				RecLock("SE2",.F.)
				E2_LA := ""
				SE2->(MsUnlock())
				cAliasPos := "SE2"	/// REMARCA TODOS REGISTROS DE MULT.NATUREZA RELACIONADOS AO TÍTULO
			EndIf
	
		ElseIf SEV->EV_IDENT == "2"	/// OPERACAO DE BAIXA
			dbSelectArea("SE5")
			dbSetorder(7)
			cChaveE5 := xFilial("SE5")+SEV->(EV_PREFIXO+EV_NUM+EV_PARCELA+EV_TIPO+EV_CLIfOR+EV_LOJA)
			If !Empty(SEV->EV_SEQ)
				cChaveE5+=SEV->EV_SEQ
			EndIf
			If MsSeek(cChaveE5)			/// FALTA RECPAG NA CHAVE SE5 (P/ NAO MISTURAR BX CP. E CR.)
				RecLock("SE5",.F.)
				E5_LA := ""
				SE5->(MsUnlock())
				cAliasPos := "SE5"	/// REMARCA TODOS REGISTROS DE MULT.NATUREZA RELACIONADOS AO TÍTULO <-|
			EndIf		                                                                                   // |
		EndIf                                                                                              // |
	EndIf                                                                                                  // |
EndIf		/// If DE MULTIPLA NATUREZA ESTA NA MESMA LINHA (CASO HABILITAR REMARCAÇÃO DE TODOS SEV E SEZ)----|
                                                                                                             
//////////////////////////////////////////////////////////////////////////////////////////////////////////
If cAliasPos == "SE1"				/// Rateio no Contas a Receber
//////////////////////////////////////////////////////////////////////////////////////////////////////////
	cChaveSev := RetChaveSev("SE1")
	cChaveSez := RetChaveSev("SE1",,"SEZ")
    
	DbSelectArea("SEV")
	// Se utiliza multiplas naturezas, contabiliza pelo SEV
	If SE1->E1_MULTNAT=="1" .And. SEV->(MsSeek(cChaveSev))
		DbSelectArea("SEV")
		dbSetOrder(2)                            
		While SEV->(!Eof()) .and.;
		 	cFilSEV+SEV->(EV_PREFIXO+EV_NUM+EV_PARCELA+EV_TIPO+EV_CLIfOR+EV_LOJA+EV_IDENT) == ;
		 	cChaveSev+"1" 

			If SEV->EV_RATEICC == "1" // Rateou multinat por c.custo
					
				dbSelectArea("SEZ")
				dbSetOrder(4)
				MsSeek(cChaveSeZ+SEV->EV_NATUREZ) // Posiciona no arquivo de Rateio C.Custo da MultiNat
			
				While SEZ->(!Eof()) .and.;
					cFilSEZ+SEZ->(EZ_PREFIXO+EZ_NUM+EZ_PARCELA+EZ_TIPO+EZ_CLIfOR+EZ_LOJA+EZ_NATUREZ+EZ_IDENT);
					 == cChaveSeZ+SEV->EV_NATUREZ+"1"
					
					If !Empty(SEZ->EZ_LA)
						RecLock("SEZ")
						SEZ->EZ_LA := ""
						SEZ->(MsUnlock())
					EndIf
					
					dbSkip()
				Enddo
				
				DbSelectArea("SEV")
				
			EndIf
			
			If !Empty(SEV->EV_LA)
				RecLock("SEV")
				SEV->EV_LA := ""
				SEV->(MsUnlock())
			EndIf				

			DbSelectArea("SEV")
			DbSkip()
		Enddo
	EndIf
//////////////////////////////////////////////////////////////////////////////////////////////////////////
ElseIf cAliasPos == "SE2"			/// Rateio no Contas a Pagar
//////////////////////////////////////////////////////////////////////////////////////////////////////////
	If SE2->E2_RATEIO != "S"
		cChaveSev := RetChaveSev("SE2")
		cChaveSeZ := RetChaveSev("SE2",,"SEZ")
		DbSelectArea("SEV")
		// Se utiliza multiplas naturezas, contabiliza pelo SEV
		If SE2->E2_MULTNAT == "1" .And. MsSeek(cChaveSev)
			DbSelectArea("SEV")
			dbSetOrder(2)
			While SEV->(!Eof()) .and.;
					cFilSEV+SEV->(EV_PREFIXO+EV_NUM+EV_PARCELA+EV_TIPO+EV_CLIfOR+EV_LOJA+EV_IDENT);
					== cChaveSev+"1"

				If SEV->EV_RATEICC == "1" // Rateou multinat por c.custo
						
					dbSelectArea("SEZ")
					dbSetOrder(4)
					MsSeek(cChaveSeZ+SEV->EV_NATUREZ) // Posiciona no arquivo de Rateio C.Custo da MultiNat
						
					While SEZ->(!Eof()) .and.;
						cFilSEZ+SEZ->(EZ_PREFIXO+EZ_NUM+EZ_PARCELA+EZ_TIPO+EZ_CLIfOR+EZ_LOJA+EZ_NATUREZ+EZ_IDENT);
						== cChaveSeZ+SEV->EV_NATUREZ+"1"

						If !Empty(SEZ->EZ_LA)
							RecLock("SEZ")
							SEZ->EZ_LA := ""
							SEZ->(MsUnlock())
						EndIf
						dbSkip()
					Enddo
				EndIf
					
				If !Empty(SEV->EV_LA)
					RecLock("SEV")
					SEV->EV_LA := ""
					SEV->(MsUnlock())
				EndIf
				
				dbSelectArea("SEV")
				DbSkip()
			Enddo
		EndIf
	EndIf
//////////////////////////////////////////////////////////////////////////////////////////////////////////
ElseIf cAliasPos == "SE5"			/// Rateio nas Baixas e Mov.Bancario
//////////////////////////////////////////////////////////////////////////////////////////////////////////
	If SE5->E5_MULTNAT == "1"

		cSeqSE5	:= SE5->E5_SEQ
	
		/////////////////////////////////////////////////////////////////////////////////////////////
		If SE5->E5_RECPAG == "R" 		/// Movimentos de Baixas e Mov. Bancario Receber
		/////////////////////////////////////////////////////////////////////////////////////////////
			lAdiant 	:= .f.
			lEstorno 	:= .F.
			lEstRaNcc 	:= .F.
			lCompens 	:= .F.
			
			If SE5->E5_TIPODOC == "ES"
				lEstorno := .T.
			EndIf
			If SE5->E5_TIPODOC == "ES" .and. SE5->E5_TIPO $ MVRECANT+"/"+MV_CRNEG
				lEstRaNcc := .T.
			EndIf
			If SE5->E5_TIPO $ MVPAGANT+"/"+MV_CPNEG
				lAdiant := .T.
			EndIf		
			If  SE5->E5_TIPODOC == "BA" .and. SE5->E5_MOTBX == "CMP"
				lCompens := .T.
			EndIf		
	
			If (lAdiant .or. lEstorno) .and. !lEstRaNcc		
				dbSelectArea("SE2")
				dbSetOrder(1)
				MsSeek(xFilial("SE2")+SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIfOR+E5_LOJA),.T.)
			Else
				dbSelectArea( "SE1" )
				dbSetOrder(2)			
				cFilorig := xFilial("SE1")
				If lCompens
					If !Empty(xFilial("SE5"))
						If !Empty(SE5->E5_FILORIG)
							cFilOrig := SE5->E5_FILORIG
						EndIf
					EndIf
				EndIf
				
				MsSeek(cFilOrig+SE5->(E5_CLIfOR+E5_LOJA+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO),.T.)
			EndIf
			
			If Found()  
				If lEstorno
					cChaveSev := RetChaveSev("SE2")+"2"+cSeqSE5
					cChaveSez := RetChaveSev("SE2",,"SEZ")
				Else
					cChaveSev := RetChaveSev("SE1")+"2"+cSeqSE5
					cChaveSez := RetChaveSev("SE1",,"SEZ")
				EndIf
				
				DbSelectArea("SEV")
				dbSetOrder(2)
				// Se utiliza multiplas naturezas, contabiliza pelo SEV
				If MsSeek(cChaveSev)
					
					DbSelectArea("SEV")						
					While SEV->(!Eof()) .and.;
						cFilSEV+SEV->(EV_PREFIXO+EV_NUM+EV_PARCELA+EV_TIPO+EV_CLIfOR+EV_LOJA+EV_IDENT+EV_SEQ);
						== cChaveSev
						
						//Se estou contabilizando um estorno, trata-se de um C. Pagar,
						//So contabiliza EV_SITUACA == E
						If (lEstorno .and. !(SEV->EV_SITUACA == "E")) .or. ;
							(!lEstorno .and. (SEV->EV_SITUACA == "E"))
							//Se nao for um estorno, nao devo contabilizar o registro se
							//EV_SITUACA == E
							dbSkip()
							Loop
						EndIf					
		
						If SEV->EV_RATEICC == "1" // Rateou multinat por c.custo
							
							dbSelectArea("SEZ")
							dbSetOrder(4)
							MsSeek(cChaveSeZ+SEV->EV_NATUREZ+"2"+cSeqSE5) // Posiciona no arquivo de Rateio C.Custo da MultiNat
							
							While SEZ->(!Eof()) .and.;
								cFilSEZ+SEZ->(EZ_PREFIXO+EZ_NUM+EZ_PARCELA+EZ_TIPO+EZ_CLIfOR+EZ_LOJA+EZ_NATUREZ+EZ_IDENT+EZ_SEQ);
								== cChaveSeZ+SEV->EV_NATUREZ+"2"+cSeqSE5
								
								//Se estou contabilizando um estorno, trata-se de um C. Pagar,
								//So vou contabilizar os EZ_SITUACA == E
								//Se nao for um estorno, nao devo contabilizar o registro se
								//EZ_SITUACA == E
								If (lEstorno .and. !(SEZ->EZ_SITUACA == "E")) .or. ;
									(!lEstorno .and. (SEZ->EZ_SITUACA == "E"))
									dbSkip()
									Loop
								EndIf
								
								If !Empty(SEZ->EZ_LA)
									RecLock("SEZ")
									SEZ->EZ_LA    := ""
									MsUnlock( )
								EndIf
						
								dbSkip()
							Enddo
						EndIf			/// Se Rateou Mult.Natur x C.Custo
		
						DbSelectArea("SEV")				
						If !Empty(SEV->EV_LA)
							RecLock("SEV")
							SEV->EV_LA := ""
							MsUnlock( )
						EndIf
		
						DbSelectArea("SEV")
						DbSkip()
					Enddo
				EndIf		/// Encontrou no SEV
			EndIf					
			
		/////////////////////////////////////////////////////////////////////////////////////////////
		ElseIf SE5->E5_RECPAG == "P" 	/// Movimentos de Baixas e Mov. Bancario Pagar
		/////////////////////////////////////////////////////////////////////////////////////////////		
			lAdiant 	:= .F.
			lEstorno 	:= .F.
			lEstPaNdf 	:= .F.
			lEstCart2 	:= .F.
			lCompens  	:= .F.
			
			If SE5->E5_TIPODOC == "ES"
				lEstorno := .T.
			EndIf
			
			If SE5->E5_TIPODOC == "E2"
				lEstCart2 := .T.
			EndIf
			
			If SE5->E5_TIPO $ MVPAGANT+"/"+MV_CPNEG .and. SE5->E5_TIPODOC == "ES"
				lEstPaNdf := .T.
			EndIf
			
			If SE5->E5_TIPO $ MVRECANT+"/"+MV_CRNEG
				lAdiant := .T.
			EndIf
			
			If SE5->E5_TIPODOC == "BA" .and. SE5->E5_MOTBX == "CMP"
				lCompens := .T.
			EndIf
	        
			
			If (lAdiant .or. lEstorno .or. lEstCart2) .and. !lEstPaNdf
				dbSelectArea("SE1")
				dbSetOrder(2)
				MsSeek(xFilial("SE1")+SE5->(E5_CLIfOR+E5_LOJA+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO),.T.)
			Else
				dbSelectArea( "SE2" )
				dbSetOrder(1)					
				cFilorig := xFilial("SE2")
				If lCompens
					If !Empty(xFilial("SE5"))
						If !Empty(SE5->E5_FILORIG)
							cFilOrig := SE5->E5_FILORIG
						EndIf
					EndIf
				EndIf
				
				MsSeek( cFilOrig +SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIfOR+E5_LOJA),.T.)
			EndIf

			If Found()
				
				//Contabilizando estorno de C.Receber
				If lEstorno
					cChaveSev := RetChaveSev("SE1")+"2"+cSeqSE5
					cChaveSez := RetChaveSev("SE1",,"SEZ")
				Else
					cChaveSev := RetChaveSev("SE2")+"2"+cSeqSE5
					cChaveSez := RetChaveSev("SE2",,"SEZ")
				EndIf
		
				DbSelectArea("SEV")
				dbSetOrder(2)
				If MsSeek(cChaveSev)				
		
					DbSelectArea("SEV")
					While SEV->(!Eof()) .and.;
						cFilSEV+SEV->(EV_PREFIXO+EV_NUM+EV_PARCELA+EV_TIPO+EV_CLIfOR+EV_LOJA+EV_IDENT+EV_SEQ);
						== cChaveSev
						
						//Se estou contabilizando um estorno, trata-se de um C. Pagar,
						//So vou contabilizar os EV_SITUACA == E
						//Se nao for um estorno, nao devo contabilizar o registro se
						//EV_SITUACA == E
						If (lEstorno .and. !(SEV->EV_SITUACA == "E")) .or. ;
							(!lEstorno .and. (SEV->EV_SITUACA == "E"))
							dbSkip()
							Loop
						EndIf
					
						dbSelectArea("SEV")
						
						If SEV->EV_RATEICC == "1"  // Rateou multinat por c.custo
						
							dbSelectArea("SEZ")
							dbSetOrder(4)
							MsSeek(cChaveSeZ+SEV->EV_NATUREZ+"2"+cSeqSE5) // Posiciona no arquivo de Rateio C.Custo da MultiNat
		
							While SEZ->(!Eof()) .and.;
								cFilSEZ+SEZ->(EZ_PREFIXO+EZ_NUM+EZ_PARCELA+EZ_TIPO+EZ_CLIfOR+EZ_LOJA+EZ_NATUREZ+EZ_IDENT+EZ_SEQ);
								== cChaveSeZ+SEV->EV_NATUREZ+"2"+cSeqSE5
								
								//Se estou contabilizando um estorno, trata-se de um C. Pagar,
								//So vou contabilizar os EZ_SITUACA == E
								//Se nao for um estorno, nao devo contabilizar o registro se
								//EZ_SITUACA == E
								If (lEstorno .and. !(SEZ->EZ_SITUACA == "E")) .or. ;
									(!lEstorno .and. (SEZ->EZ_SITUACA == "E"))
									dbSkip()
									Loop
								EndIf
		
								If !Empty(SEZ->EZ_LA)
									RecLock("SEZ")
									SEZ->EZ_LA    := ""
									MsUnlock( )
								EndIf
								
								dbSkip()
							Enddo
							
							DbSelectArea("SEV")
						EndIf
		
						If !Empty(SEV->EV_LA)
							RecLock("SEV")
							SEV->EV_LA := ""
							MsUnlock()   
						EndIf
						
						DbSelectArea("SEV")
						DbSkip()
					Enddo	
				EndIf	/// Se achou SEV
			EndIf
		/////////////////////////////////////////////////////////////////////////////////////////////
		EndIf
		/////////////////////////////////////////////////////////////////////////////////////////////
	EndIf	/// Fecha If do E5_MULTNAT == '1'
EndIf

RestArea(aAreaMN)
RestArea(aAreaOri)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TRBFlags  ºAutor  ³Marcos S. Lobo      º Data ³  01/27/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Adiciona registro de LOG em arquivo .FLG por empresa, baseadº±±
±±º          ³no CT2 e CV3 posicionados (cria .FLG se não existir)        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP - Rastreamento e Exclusão de Lançamentos de Integração  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TRBFlags(cTipoLog)

Local aAreaTRB	:= GetArea()
Local aStru		:= {}
Local cDBExt	:= GetdbExtension()
Local cArqTRB	:= "LOGCTB"+cEmpAnt+".FLG"
Local cTempName	:= ""

DEFAULT cTipoLog := ""
/* TIPOS DE REGISTRO NO LOG
0 = Exclusao CT2 efetuada, remarcacao flags OK
1 = INCONSISTENCIA - Tabela ou Registro de origem no CV3 em branco.
2 = INCONSISTENCIA - Registro não encontrado na tabela de origem.
3 = INCONSISTENCIA - Registro não encontrado na tabela CV3.
4 = INCONSISTENCIA - Registro apagado CT2 sem remarcar flags na origem     (cancelado pelo usuário -> MV_CTCLEAN = 2)
5 = INCONSISTENCIA - Registro apagado CT2 (LINHA) sem remarcar flags orig. (cancelado pelo usuário -> MV_CTCLEAN = 2)
*/

If Select("TRBFLAG") <= 0
	aadd(aStru,{"TIPOREG" 	 ,"C",01,0})
	aadd(aStru,{"USUARIO" 	 ,"C",25,0})
	aadd(aStru,{"DATAEXC" 	 ,"D",10,0})
	aadd(aStru,{"HORAEXC" 	 ,"C",08,0})
	aadd(aStru,{"CT2_RECNO"  ,"C",17,0})
	aadd(aStru,{"CT2_VALOR"  ,"N",17,2})      
	aadd(aStru,{"CT2_FILIAL" ,"C",IIf( lFWCodFil, FWGETTAMFILIAL, 2 ),0})
	aadd(aStru,{"CT2_DATA"	 ,"D",10,0})
	aadd(aStru,{"CT2_LOTE" 	 ,"C",06,0})
	aadd(aStru,{"CT2_SBLOTE" ,"C",03,0})	
	aadd(aStru,{"CT2_DOC" 	 ,"C",06,0})	
	aadd(aStru,{"CT2_LINHA"	 ,"C",LEN(CT2->CT2_LINHA),0})  //03	
	aadd(aStru,{"CT2_HIST"	 ,"C",40,0})	
	aadd(aStru,{"CV3_RECNO"  ,"C",17,0})
	aadd(aStru,{"CV3_TABORI" ,"C",03,0})
	aadd(aStru,{"CV3_RECORI" ,"C",17,0})
	aadd(aStru,{"CV3_VALOR"  ,"N",17,2})
	aadd(aStru,{"CV3_LP" 	 ,"C",03,0})	
	aadd(aStru,{"CV3_LPSEQ"  ,"C",03,0})		
	
	If !File(cArqTRB)
		cTempName := CriaTrab(aStru,.T.)	
		While FRename(cTempName+cDBExt,cArqTRB) < 0
			If !MsgYesNo(STR0036+" ("+cArqTRB+") "+STR0037+STR0038)//"Nao foi possivel criar log"#"com flags remarcados."#" Tentar novamente ?"
				RestArea(aAreaTRB)
				Return ""
			EndIf
		EndDo
	EndIf
	
	dbUseArea(.T.,,cArqTRB,"TRBFLAG",.T.,.F.)		
	If Select("TRBFLAG") <= 0
		MsgInfo(STR0039+"("+cArqTRB+") "+STR0037)//"Nao foi possivel abrir log "#"com flags remarcados."
		RestArea(aAreaTRB)
		Return ""
	EndIf		
	//NAO FECHAR ALIAS DURANTE GRAVAÇÃO///// TRBFLAG->(DbCloseArea())
EndIf

dbSelectArea("TRBFLAG")
RecLock("TRBFLAG",.T.)
TRBFLAG->TIPOREG	:= cTipoLog			/// "0"=Remarcado OK ,"1"=Inconsist. Tab/Rec.Origem,"2"=Ñ.encontrado origem
TRBFLAG->USUARIO	:= cUserName
TRBFLAG->DATAEXC	:= MsDate()
TRBFLAG->HORAEXC	:= Time()
TRBFLAG->CT2_RECNO	:= ALLTRIM(STR(INT(CT2->(Recno()))))
TRBFLAG->CT2_VALOR	:= CT2->CT2_VALOR
TRBFLAG->CT2_FILIAL := CT2->CT2_FILIAL
TRBFLAG->CT2_DATA	:= CT2->CT2_DATA
TRBFLAG->CT2_LOTE	:= CT2->CT2_LOTE
TRBFLAG->CT2_SBLOTE := CT2->CT2_SBLOTE
TRBFLAG->CT2_DOC 	:= CT2->CT2_DOC
If cTipoLog < "4"
	TRBFLAG->CT2_HIST 	:= CT2->CT2_HIST
	TRBFLAG->CT2_LINHA 	:= CT2->CT2_LINHA
	TRBFLAG->CV3_RECNO	:= ALLTRIM(STR(INT(CV3->(Recno()))))
	TRBFLAG->CV3_TABORI	:= CV3->CV3_TABORI
	TRBFLAG->CV3_RECORI := CV3->CV3_RECORI
	TRBFLAG->CV3_VALOR	:= CV3->CV3_VLR01			/// FIXADO MOEDA 01 (RASTREAMENTO ESTA BASEADO NA MOEDA 01- MESMO $ ZERADO)
	TRBFLAG->CV3_LP		:= CV3->CV3_LP
	TRBFLAG->CV3_LPSEQ  := CV3->CV3_LPSEQ
ElseIf cTipoLog >= "4"      
	TRBFLAG->CT2_HIST 	:= STR0040//"Flags cancelados pelo usuario."
	If  cTipoLog >= "5"
		TRBFLAG->CT2_LINHA 	:= CT2->CT2_LINHA
	EndIf
EndIf
TRBFLAG->(MsUnlock())

RestArea(aAreaTRB)	
Return cArqTRB

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³GravaCV8³ Autor ³ Edson Maricate                 ³ Data ³ 31.01.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava tabela CV8 - logs de Processamento                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GravaCV8(cType, cBatchProc, cMsg, cDetalhes, cSubProc, cMsgSubProc,³±±
±±³          ³lCabec,cIdCV8)                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GravaCV8(cType, cBatchProc, cMsg, cDetalhes, cSubProc, cMsgSubProc, lCabec, cIdCV8)
Local lCpoSub	:= CV8->(FieldPos("CV8_SBPROC")) > 0
Local lCpoId	:= CV8->(FieldPos("CV8_IDMOV")) > 0

Default lCabec	:= Nil
Default cIdCV8	:= ""

If 	(Valtype(lCabec) == "L" .And. lCabec ) .Or. Valtype(lCabec) == "U"
	dbSelectArea("CV8")
	RecLock("CV8",.T.)
	CV8->CV8_FILIAL:= xFilial("CV8")
	CV8->CV8_DATA 	:= MsDate()
	CV8->CV8_HORA 	:= SubStr(Time(),1,TamSx3("CV8_HORA")[1])
	CV8->CV8_PROC	:= cBatchProc
	CV8->CV8_USER	:= cUserName
	CV8->CV8_INFO   := cType
	CV8->CV8_MSG 	:= cMsg
	CV8->CV8_DET	:= cDetalhes
	If lCpoSub
		CV8->CV8_SBPROC := cSubProc
	EndIf
	If lCpoId
		CV8->CV8_IDMOV := cIdCV8
	EndIf
	MsUnlock()
EndIf

// Grava o Log do Sub-Processo
If (ValType(lCabec) == "L" .And. !lCabec) .Or. ValType(lCabec) == "U"
	If !Empty(cSubProc)
		//inverte na gravacao no caso do subprocesso
		GravaCV8(cType, cSubProc  , cMsgSubProc, cDetalhes, ""/*cSubProc*/,,.T.,cIdCV8)
	EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GravaCV9  ºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Inclusao de registro na tabela CV9 - Historico de rateios  º±±
±±º          ³ off-line                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function GravaCV9(cRevisao, cRotina, cLote, cSubLote, cDoc, dData, aCposEqv,nTotCpos,cAlias)
Local nCpo

RecLock("CV9",.T.)	

CV9->CV9_REVISA		:= cRevisao	
CV9->CV9_ROTINA		:= cRotina
CV9->CV9_STATUS		:= If( cRotina $ "CTBA270/CTBA277", "1", "2" )

If ! (cRotina $ "CTBA270/CTBA277")
	CV9->CV9_LOTE		:= cLote
	CV9->CV9_SBLOTE		:= cSubLote
	CV9->CV9_DOC		:= cDoc
	CV9->CV9_DATA		:= dData
EndIf
	
For nCpo := 1 To nTotCpos
	If aCposEqv[nCpo,1] == "CTQ_FILIAL"
		CV9->CV9_FILIAL := xFilial("CV9")
	Else			                                                              
		// CTQ e CV9 tem a mesma estrutura com excecao do campo CV9_REVISA gravado acima
		CV9->( FieldPut( FieldPos( aCposEqv[nCpo,2]), (cAlias)->(FieldGet(nCpo)) ) ) 
	EndIf
Next nCpo
	
CV9->( MsUnlock() )

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTBGrvCVO    ³ Autor ³ Totvs              ³ Data ³ 03.12.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ VerIfica se podera usar o JOB do CTB                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³  CTBGrvCVO()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBGrvCVO( aLinhas )
Local nX 		:= 1

DbSelectArea('CVO')
For nX := 1 To Len(aLinhas)
	RecLock('CVO',.T.)
	CVO_FILIAL	:=	xFilial( 'CVO' )
	CVO_CODFIL	:=	aLinhas[nX,01]
	CVO_LOTE	:=	aLinhas[nX,02]
	CVO_SBLOTE	:=	aLinhas[nX,03]
	CVO_DOC	:=	aLinhas[nX,04]
	CVO_DATA	:=	aLinhas[nX,05]
	CVO_OPCR	:=	aLinhas[nX,06]
	CVO_SOMA	:=	aLinhas[nX,07]
	CVO_LINHA	:=	aLinhas[nX,08]
	CVO_MOEDA	:=	aLinhas[nX,09]
	CVO_FLAG	:=	aLinhas[nX,10]
	CVO_FKINUS	:=	aLinhas[nX,11]
	CVO_TPSLDA	:=	aLinhas[nX,12]
	MsUnLock()
Next

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GravaCVM  ºAutor  ³Microsiga           º Data ³  09/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava tabela CVM - Sequencial de Diario                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºEstrutura ³aCVM[01]	=	CVM_FILIAL                                    º±±
±±º          ³aCVM[02]	=	CVM_COD	                                      º±±
±±º          ³aCVM[03]	=	CVM_DESCR                                     º±±
±±º          ³aCVM[04]	=	CVM_TIPOSE                                    º±±
±±º          ³aCVM[05]	=	CVM_DTINI	                                  º±±
±±º          ³aCVM[06]	=	CVM_DTFIM	                                  º±±
±±º          ³aCVM[07]	=	CVM_DTSEQ	                                  º±±
±±º          ³aCVM[08]	=	CVM_SEQINI                                    º±±
±±º          ³aCVM[09]	=	CVM_SEQULT                                    º±±
±±º          ³aCVM[10]	=	CVM_INCRE	                                  º±±
±±º          ³aCVM[11]	=	CVM_RAD		                                  º±±
±±º          ³aCVM[12]	=	CVM_CALEND	                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GravaCVM(aCVM)
	
Reclock( "CVM" , .T. )
CVM_FILIAL  := aCVM[01]
CVM_COD	    := aCVM[02]
CVM_DESCR   := aCVM[03]
CVM_TIPOSE  := aCVM[04]
CVM_DTINI	:= aCVM[05]
CVM_DTFIM	:= aCVM[06]
CVM_DTSEQ	:= aCVM[07]
CVM_SEQINI  := ALLTRIM(aCVM[08])
CVM_SEQULT  := ALLTRIM(aCVM[09])
CVM_INCRE	:= aCVM[10]
CVM_RAD		:= aCVM[11]
CVM_CALEND	:= aCVM[12]
MsUnlock()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GravaCVL ºAutor  ³Microsiga           º Data ³  09/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava Tabela CVL - Controle de Diario                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºEstrutura ³aCVM[01]	=	CVM_FILIAL                                    º±±
±±º          ³aCVM[02]	=	CVM_COD	                                      º±±
±±º          ³aCVM[03]	=	CVM_DESCR                                     º±±
±±º          ³aCVM[04]	=	CVM_TIPOSE                                    º±±
±±º          ³aCVM[05]	=	CVM_DTINI	                                  º±±
±±º          ³aCVM[06]	=	CVM_DTFIM	                                  º±±
±±º          ³aCVM[07]	=	CVM_DTSEQ	                                  º±±
±±º          ³aCVM[08]	=	CVM_SEQINI                                    º±±
±±º          ³aCVM[09]	=	CVM_SEQULT                                    º±±
±±º          ³aCVM[10]	=	CVM_INCRE	                                  º±±
±±º          ³aCVM[11]	=	CVM_RAD		                                  º±±
±±º          ³aCVM[12]	=	CVM_CALEND	                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GravaCVL( aCVM )

RecLock ( "CVL", .T.)
CVL_FILIAL	:= aCVM[1]
CVL_COD		:= aCVM[2]
CVL_DESCR	:= aCVM[3]
MsUnLock()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³VerIDProc ³ Autor ³ Marcelo Pimentel      ³ Data ³24.07.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³IdentIfica a sequencia de controle do fonte ADVPL com a     ³±±
±±³          ³stored procedure, qualquer alteracao que envolva diretamente³±±
±±³          ³a stored procedure a variavel sera incrementada.            ³±±
±±³          ³Procedure CTB150                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/         
Static Function VerIDProc()
Return '010'
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³VerIDProc2³ Autor ³ Marcelo Pimentel      ³ Data ³24.07.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³IdentIfica a sequencia de controle do fonte ADVPL com a     ³±±
±±³          ³stored procedure, qualquer alteracao que envolva diretamente³±±
±±³          ³a stored procedure a variavel sera incrementada.            ³±±
±±³          ³Procedure CTB153                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/         
Static Function VerIDProc2()
Return '010'

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³VerIDProc3³ Autor ³ Marcelo Pimentel      ³ Data ³24.07.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³IdentIfica a sequencia de controle do fonte ADVPL com a     ³±±
±±³          ³stored procedure, qualquer alteracao que envolva diretamente³±±
±±³          ³a stored procedure a variavel sera incrementada.            ³±±
±±³          ³Procedure CTB185                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/         
Static Function VerIDProc3()
Return '010'

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³RastAutom ³ Autor ³ Eduardo Nunes         ³ Data ³31.08.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³VerIfica na base se existe configuracao para rastreamento   ³±±
±±³          ³automatico de lancamentos de integreacao.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function RastAutom(lSimula,cTabCTK,cTabCT2)

Local aArea := GetArea()

Default lSimula	:= .F.
Default cTabCTK	:= "CTK"
Default cTabCT2	:= "CT2"

#IfNDEF TOP
	lCTxTABORI := .F.
	lCTxRECORI := .F.
	lCTxRECDES := .F.
	lCTKRECCV3 := .F.
#Else
	If lAS400
		lCTxTABORI := .F.
		lCTxRECORI := .F.
		lCTxRECDES := .F.
		lCTKRECCV3 := .F.
	EndIf
#EndIf

If Select("CV3") == 0
	DbSelectArea("CV3")
EndIf

If ( lCTxTABORI == Nil )
	lCTxTABORI	:= CV3->( FieldPos( "CV3_TABORI" )) > 0 .and. CTK->(FieldPos("CTK_TABORI") > 0)
EndIf

If ( lCTxRECORI == Nil )
	lCTxRECORI 	:= CV3->(FieldPos("CV3_RECORI")) > 0 .and. CTK->(FieldPos("CTK_RECORI") > 0)
EndIf

If ( lCTxRECDES == Nil )
	lCTxRECDES 	:= CV3->(FieldPos("CV3_RECDES")) > 0 .and. CTK->(FieldPos("CTK_RECDES") > 0)
EndIf

If Select("CTK") == 0
	DbSelectArea("CTK")
EndIf
If ( lCTKRECCV3 == Nil )
	lCTKRECCV3	:= CTK->(FieldPos("CTK_RECCV3") > 0)
	// Tratamento para o parametro MV_PROCCV3
	If lCTKRECCV3 .And. Type('lMATA330') == 'L' .And. lMATA330
		 If !SuperGetMV("MV_PROCCV3",.F.,.T.)
			lCTKRECCV3 := .F.
		 EndIf
	EndIf
EndIf

RestArea(aArea)

Return

/////////////////////////////////////////////////////////////////////////////////////////////////
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ctb101Grv ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava Lancamento Contabil do Folder                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctb101Grv(dData,cLote,cSubLote,cDoc,cLinha,cTipo,cMoeda,    ³±±
±±³          ³cHistPad,cDebito,cCredito,cCustoDeb,cCustoCrd,cItemDeb,     ³±±
±±³		     ³cItemCrd,cClVlDeb,cClVlCrd,nValor,cTexto,cTpSald,cSeqLan,	  ³±±
±±³          ³nOpc,aOutros,cDebitoAnt,cCreditoAnt,cCustoDAnt,cCustoCAnt,  ³±±
±±³          ³cItemDAnt,cItemCAnt,cCLVLDAnt,cCLVLCAnt,nValorAnt,cTipoAnt, ³±±
±±³	  		 ³cTpSaldAnt,cMoedaAnt,aColsAnt,nTotInf) 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 = Data do Lancamento Contabil                        ³±±
±±³          ³ ExpC1 = Lote do Lancamento Contabil                        ³±±
±±³          ³ ExpC2 = Sub-Lote do Lancamento Contabil                    ³±±
±±³          ³ ExpC3 = Documento do Lancamento Contabil                   ³±±
±±³          ³ ExpC4 = Linha Inicial do Lancamento Contabil               ³±±
±±³          ³ ExpC5 = Tipo do Lancamento Contabil                        ³±±
±±³          ³ ExpC6 = Moeda do Lancamento Contabil                  	  ³±±
±±³          ³ ExpC7 = Historico Padrao                                   ³±±
±±³          ³ ExpC8 = Conta debito                                       ³±±
±±³          ³ ExpC9 = Conta Credito                                      ³±±
±±³          ³ ExpC10= Centro Custo Debito                                ³±±
±±³          ³ ExpC11= Centro Custo Credito                               ³±±
±±³          ³ ExpC12= Item Debito                                        ³±±
±±³          ³ ExpC13= Item Credito                                       ³±±
±±³          ³ ExpC14= Classe de Valor Debito                             ³±±
±±³          ³ ExpC15= Classe de Valor Credito                            ³±±
±±³          ³ ExpN1 = Valor do Lancamento Contabil                       ³±±
±±³          ³ ExpC16= Conteudo do Historico                              ³±±
±±³          ³ ExpC17= Tipo do Saldo                                      ³±±
±±³          ³ ExpC18= Sequencia do Lancamento Contabil                   ³±±
±±³          ³ ExpN2 = Opcao do Menu (Inclusao/Alteracao/Exclusao )       ³±±
±±³          ³ ExpA1 = Matriz com outros campos -> de usuario             ³±±
±±³          ³ ExpC19= Conta debito anterior                              ³±±
±±³          ³ ExpC20= Conta Credito anterior                             ³±±
±±³          ³ ExpC21= Centro Custo Debito anterior                       ³±±
±±³          ³ ExpC22= Centro Custo Credito anterior                      ³±±
±±³          ³ ExpC23= Item Debito anterior                               ³±±
±±³          ³ ExpC24= Item Credito anterior                              ³±±
±±³          ³ ExpC25= Classe de Valor Debito anterior                    ³±±
±±³          ³ ExpC26= Classe de Valor Credito anterior                   ³±±
±±³          ³ ExpN3 = Valor do Lancamento Contabil anterior              ³±±
±±³          ³ ExpC27= Tipo do Lancamento Contabil anterior               ³±±
±±³          ³ ExpC28= Tipo do Saldo anterior                        	  ³±±
±±³          ³ ExpC29= Moeda anterior                                	  ³±±
±±³          ³ ExpA2 = Matriz Acols anterior                         	  ³±±
±±³          ³ ExpN4 = Valor Total informado na capa de lote              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb101Grv(	dData,cLote,cSubLote,cDoc,cLinha,cTipo,cMoeda,cHistPad,cDebito,;
					cCredito,cCustoDeb,cCustoCrd,cItemDeb,cItemCrd,;
					cClVlDeb,cClVlCrd,nValor,cTexto,cTpSald,;
					cSeqLan,nOpc,aOutros,cDebitoAnt,cCreditoAnt,cCustoDAnt,;
					cCustoCAnt,cItemDAnt,cItemCAnt,cCLVLDAnt,cCLVLCAnt,nValorAnt,;
					cTipoAnt,cTpSaldAnt,cMoedaAnt,aColsAnt,nTotInf,dDataAnt,;
					cLoteAnt,cSubLoteAnt,cDocAnt,cEmpOri,cFilOri,cDCD,cDCC,cDCDAnt,;
					cDCCAnt,cCodSeq,lSeqCorr,cSeqCorr,aEntid,aEntidAnt,lAtuCorr,;
					cHistLote,cMoFatDB,cMoAnFatDB,cMoFatCR,cMoAnFatCR)
		
Local aSaveArea		:= GetArea()
Local nVal			:= 0
Local nValAnt		:= 0
Local nRecnoAnt
Local cMoed
Local cMoedAnt
Local nCont            
Local cFilCTO		:= ""
Local nRegLan		:= 0

Local cLinMoeda		:= cLinha  
Local cAliasAnt		:= ""

Local lAltTpSld		:= .F. 
Local lPodeExc		:= .T.
Local lTrbProc      := .T.
Local lGrvCQB			:= .T.
Local nTxMoed		:= 0
Local nTxAntMoed	:= 0
Local nForaCols		:= 0

Private __aCT2LC	:= {}
Default lSeqCorr	:= ( FindFunction( "UsaSeqCor" ) .And. UsaSeqCor() )
Default lAtuCorr	:= .T.
Default cHistLote	:= ""
Default cMoFatDB	:= ""
Default cMoAnFatDB	:= ""
Default cMoFatCR	:= ""
Default cMoAnFatCR	:= ""

CtbInVStatic()

If _lDefTopCTB
	lTrbProc := CtbProc153(nOpc, dDatalanc, cLote, cSubLote, cDoc)
Else
	lTrbProc := .F.
EndIf

If lSeqCorr .And. ValType(cSeqCorr) == "U"
	cSeqCorr := space(TamSx3("CT2_NODIA")[1])
EndIf

dbSelectArea("CTO")
dbSetOrder(1)
cFilCTO := xFilial("CTO")
For nCont := 1 to Len(aCols)
	If MsSeek(cFilCTO+aCols[nCont][1])
		aCols[nCont][3]	:= Round(NoRound(aCols[nCont][3],CTO->CTO_DECIM),CTO->CTO_DECIM)
	EndIf
Next

//Se for alteracao, verIficar se o tipo de saldo da linha de lancamento foi alterado.
If nOpc == 4 .And. cTpSald <> cTpSaldAnt
	lAltTpSld	:= .T.
EndIf			

CtbIniSemaforo("ON"/*cSemaforo*/,"CTBA101"/*cProg*/)

//Chamar a multlock	
aTravas := {}
If !Empty(cDebito)
   AADD(aTravas,cDebito)
EndIf
If !Empty(cCredito)
   AADD(aTravas,cCredito)
EndIf

If nOpc == 4		// NO CASO DE ALTERACAO MULTLOCK DAS CONTAS ANTERIORES TAMBEM
	If cDebito <> CT2->CT2_DEBITO .and. !Empty(CT2->CT2_DEBITO) 
	   AADD(aTravas,CT2->CT2_DEBITO)		
	EndIf
	If cCredito <> CT2->CT2_CREDIT  .and. !Empty(CT2->CT2_CREDIT) 
 	   AADD(aTravas,CT2->CT2_CREDIT)		
	EndIf
EndIf

/// VERIfICA SE O SEMAFORO DE CONTAS PERMITE GRAVAÇÃO DOS LANÇAMENTOS/SALDOS
If CtbCanGrv(aTravas,@_lAtSldBase,@_lAtSldCT7,@_lAtSldCT3,@_lAtSldCT4,@_lAtSldCTI)
    BEGIN TRANSACTION
    
    nValAnt := 	If(nOpc==4 .Or. nOpc==5, CT2->CT2_VALOR, 0) // valor atual do lançamento p/ alterar/excluir
	
	// Desgrava Saldos no Caso de Alteracao / Exclusao
	If nOpc == 4 .Or. nOpc == 5
		///POSICIONA NO CT2 PARA VERIfICAR RASTREAMENTO NA EXCLUSAO
		lPodeExc := CtbPesqCT2(dData,cLote,cSubLote,cDoc,cLinha,cTpSaldAnt/*cTpSld*/,cEmpOri,cFilOri,cMoeda)
		lPodeExc := lPodeExc .And. CanDelCt2(nOpc,1)
		lPodeExc := lPodeExc .And. CtbP101EXC()
		
		If lPodeExc .or. nOpc == 4	/// SE ALTERACAO 
//			CtbDsGrava(	cLote,cSubLote,cDoc,dData,cTipo,cMoeda,cDebito,;
//						cCredito,cCustoDeb,cCustoCrd,cItemDeb,cItemCrd,;
//						cClVlDeb,cClVlCrd,nValor,cTpSald,nOpc,cDebitoAnt,;
//						cCreditoAnt,cCustoDAnt,cCustoCAnt,cItemDAnt,;
//						cItemCAnt,cCLVLDAnt,cCLVLCAnt,nValorAnt,;
//						cTipoAnt,cTpSaldAnt,cMoedaAnt,__lCusto,__lItem,__lClVL,nTotInf,;
//						_lReproc,_lAtSldBase,CT2->CT2_DTLP,_lGrvCT7,_lGrvCT3,;
//						_lGrvCT4,_lGrvCTI,_lAtSldCT7,_lAtSldCT3,_lAtSldCT4,_lAtSldCTI)

			CtbGravSaldo(cLote,cSubLote,cDoc,dData,cTipo,cMoeda,cDebito,;
						cCredito,cCustoDeb,cCustoCrd,cItemDeb,cItemCrd,;
						cClVlDeb,cClVlCrd,nValor,cTpSald,nOpc,cDebitoAnt,;
						cCreditoAnt,cCustoDAnt,cCustoCAnt,cItemDAnt,;
						cItemCAnt,cCLVLDAnt,cCLVLCAnt,nValorAnt,;
						cTipoAnt,cTpSaldAnt,cMoedaAnt,__lCusto,__lItem,__lClVL,nTotInf,;              
						_lAtSldBase,_lReproc,CT2->CT2_DTLP,_lGrvCT7,_lGrvCT3,;
						_lGrvCT4,_lGrvCTI,_lAtSldCT7,_lAtSldCT3,_lAtSldCT4,_lAtSldCTI,/*lTrbProc*/,"-"/*cOperacao*/,aEntid,aEntidAnt,;
						cHistLote)

			/* Apaga os lancamentos complementares (em todas as moedas */
			If FindFunction("CTBLCUSO") .And. CTBLCUso()
				CTBLCDelLC(CT2->(Recno()),.T.)
			EndIf
		EndIf
	EndIf		
	
	//Grava lancamento na moeda 01
	If lPodeExc
		GravaLanc(dData,cLote,cSubLote,cDoc,@cLinha,cTipo,'01',cHistPad,cDebito,cCredito,;
					cCustoDeb,cCustoCrd,cItemDeb,cItemCrd,cClVlDeb,cClVlCrd,nValor,cTexto,;
					cTpSald,cSeqLan,nOpc,_lAtSldBase,aCols,cEmpOri,cFilOri,,cDCD,cDCC,cDCDAnt,cDCCAnt,,;
					lAltTpSld,cTpSaldAnt,aOutros,,@nRegLan,cCodSeq,lSeqCorr,@cSeqCorr,lAtuCorr,;
					cMoFatDB,cMoFatCR)

		// Gravacao dos Saldos de Contas
		If nOpc == 3 .Or. nOpc == 4 .Or. nOpc == 6.Or. nOpc == 7  //3=Inclusao 4=Alteracao 6=Estorno 7-copia
			CtbGravSaldo(cLote,cSubLote,cDoc,dData,cTipo,'01',cDebito,;
						 cCredito,cCustoDeb,cCustoCrd,cItemDeb,cItemCrd,;
						 cClVlDeb,cClVlCrd,nValor,cTpSald,nOpc,cDebitoAnt,;
						 cCreditoAnt,cCustoDAnt,cCustoCAnt,cItemDAnt,;
						 cItemCAnt,cCLVLDAnt,cCLVLCAnt,nValAnt,;
						 cTipoAnt,cTpSaldAnt,cMoedaAnt,__lCusto,__lItem,__lClVL,;
						 ,_lAtSldBase,_lReproc,CT2->CT2_DTLP,_lGrvCT7,_lGrvCT3,;
						_lGrvCT4,_lGrvCTI,_lAtSldCT7,_lAtSldCT3,_lAtSldCT4,_lAtSldCTI,,"+"/*cOperacao*/,aEntid,aEntidAnt,;
						cHistLote)
		EndIf		
	EndIf

	lGrvCQB := VldAltCQB(	nOpc,;
								cDebito	,cCredito		,cCustoDeb		,cCustoCrd		,cItemDeb	,cItemCrd	,cClVlDeb	,cClVlCrd	,aEntid,;
								cDebitoAnt	,cCreditoAnt	,cCustoDAnt	,cCustoCAnt	,cItemDAnt	,cItemCAnt	,cCLVLDAnt	,cCLVLCAnt	,aEntidAnt,;
								nValor,nValAnt,;
								cMoFatDB,cMoAnFatDB,;
								cMoFatCR,cMoAnFatCR)


	// Grava demais moedas -> a partir de aCols
	For nCont 	 := 1 To Len(aCols)
		cMoed	 := aCols[nCont][1]
		nVal 	 := aCols[nCont][3]                           
		cMoedAnt := aColsAnt[nCont][1]
		nValAnt	 := aColsAnt[nCont][3]              
		
		If Empty(cMoed)  .Or. cMoed == cMoeda
			Loop
		EndIf
		
		If nOpc == 4 .And. nVal == 0 //Se o valor em outras moedas esta zerado
			nRecnoAnt	:= Recno()       
			cAliasAnt	:= Alias()

			If CtbPesqCT2(dData,cLote,cSubLote,cDoc,cLinMoeda,If(lAltTpSld, cTpSaldAnt, cTpSald)/*cTpSld*/,cEmpOri,cFilOri,cMoed)
				CtbDelCT2()
			EndIf                 

			dbSetOrder(10)

			dbSelectArea(cAliasAnt)
			MsGoto(nRecnoAnt)

		EndIf
		        
		// DesGravacao de Saldos
		If nOpc == 4 .Or. nOpc == 5 
//			CtbDsGrava(	cLote,cSubLote,cDoc,dData,cTipo,cMoed,cDebito,;
//						cCredito,cCustoDeb,cCustoCrd,cItemDeb,cItemCrd,;
//						cClVlDeb,cClVlCrd,nVal,cTpSald,nOpc,cDebitoAnt,;
//						cCreditoAnt,cCustoDAnt,cCustoCAnt,cItemDAnt,;
//						cItemCAnt,cCLVLDAnt,cCLVLCAnt,nValAnt,;
//						cTipoAnt,cTpSaldAnt,cMoedAnt,__lCusto,__lItem,__lClVL,,;
//						_lReproc,_lAtSldBase,CT2->CT2_DTLP,_lGrvCT7,_lGrvCT3,;
//						_lGrvCT4,_lGrvCTI,_lAtSldCT7,_lAtSldCT3,_lAtSldCT4,_lAtSldCTI)

			CtbGravSaldo(cLote,cSubLote,cDoc,dData,cTipo,cMoed,cDebito,;
						cCredito,cCustoDeb,cCustoCrd,cItemDeb,cItemCrd,;
						cClVlDeb,cClVlCrd,nVal,cTpSald,nOpc,cDebitoAnt,;
						cCreditoAnt,cCustoDAnt,cCustoCAnt,cItemDAnt,;
						cItemCAnt,cCLVLDAnt,cCLVLCAnt,nValAnt,;
						cTipoAnt,cTpSaldAnt,cMoedAnt,__lCusto,__lItem,__lClVL,,;
						_lAtSldBase,_lReproc,CT2->CT2_DTLP,_lGrvCT7,_lGrvCT3,;
						_lGrvCT4,_lGrvCTI,_lAtSldCT7,_lAtSldCT3,_lAtSldCT4,_lAtSldCTI,/*lTrbProc*/,"-"/*cOperacao*/,aEntid,aEntidAnt,;
						cHistLote)

			//----------------------------------------------------------------
			// Variacao Cambial - Diminui o saldo da chave anterior
			//----------------------------------------------------------------
			//Debito
			If lGrvCQB .And. !Empty(cDebitoAnt) .And. !Empty(cMoAnFatDB) .And. cMoedAnt == cMoAnFatDB
				nTxAntMoed	:= nValorAnt/nValAnt
				GravaCQB(1,"-",dData,cMoAnFatDB,nTxAntMoed,nValAnt,cDebitoAnt,cCustoDAnt,cItemDAnt,cCLVLDAnt,aEntidAnt)
			EndIf

			//Credito
			If lGrvCQB .And. !Empty(cCreditoAnt) .And. !Empty(cMoAnFatCR) .And. cMoedAnt == cMoAnFatCR
				nTxAntMoed	:= nValorAnt/nValAnt
				GravaCQB(2,"-",dData,cMoAnFatCR,nTxAntMoed,nValAnt,cCreditoAnt,cCustoCAnt,cItemCAnt,cCLVLCAnt,aEntidAnt)
			EndIf

		EndIf
	
		If nVal > 0	
			nForaCols := Val(cMoed) - nCont
			GravaLanc(dData,cLote,cSubLote,cDoc,cLinMoeda,cTipo,cMoed,cHistPad,cDebito,cCredito,;
						cCustoDeb,cCustoCrd,cItemDeb,cItemCrd,cClVlDeb,cClVlCrd,nValor,cTexto,;
						cTpSald,cSeqLan,nOpc,_lAtSldBase,aCols,cEmpOri,cFilOri,nForaCols,cDCD,cDCC,cDCDAnt,cDCCAnt,,;
						lAltTpSld,cTpSaldAnt,aOutros,,,cCodSeq,lSeqCorr,@cSeqCorr,.F.,cMoFatDB,cMoFatCR)

			// Gravacao dos Saldos de Contas
			If nOpc == 3 .Or. nOpc == 4 .Or. nOpc == 6    //3=Inclusao 4=Alteracao 6=Estorno
				CtbGravSaldo(cLote,cSubLote,cDoc,dData,cTipo,cMoed,cDebito,;
							 cCredito,cCustoDeb,cCustoCrd,cItemDeb,cItemCrd,;
							 cClVlDeb,cClVlCrd,nVal,cTpSald,nOpc,cDebitoAnt,;
							 cCreditoAnt,cCustoDAnt,cCustoCAnt,cItemDAnt,;
							 cItemCAnt,cCLVLDAnt,cCLVLCAnt,nValAnt,;
							 cTipoAnt,cTpSaldAnt,cMoedAnt,__lCusto,__lItem,__lClVL,;
							 ,_lAtSldBase,_lReproc,CT2->CT2_DTLP,_lGrvCT7,_lGrvCT3,;
							_lGrvCT4,_lGrvCTI,_lAtSldCT7,_lAtSldCT3,_lAtSldCT4,_lAtSldCTI,,"+"/*cOperacao*/,aEntid,aEntidAnt,;
							cHistLote)

				//----------------------------------------------------------------
				// Variacao Cambial - Aumenta o saldo da chave nova
				//----------------------------------------------------------------
				//Debito
				If lGrvCQB .And. !Empty(cDebito) .And. !Empty(cMoFatDB) .And. cMoed == cMoFatDB
					nTxMoed := nValor/nVal
					GravaCQB(1,"+",dData,cMoFatDB,nTxMoed,nVal,cDebito,cCustoDeb,cItemDeb,cClVlDeb,aEntid)
				EndIf

				//Credito
				If lGrvCQB .And. !Empty(cCredito) .And. !Empty(cMoFatCR) .And. cMoed == cMoFatCR
					nTxMoed := nValor/nVal
					GravaCQB(2,"+",dData,cMoFatCR,nTxMoed,nVal,cCredito,cCustoCrd,cItemCrd,cClVlCrd,aEntid)
				EndIf

			EndIf		
		EndIf	
	Next nCont

	/* Inclusão de lancamentos complementares, em todas as moedas disponiveis. */
	If nOpc <> 5
		If FindFunction("CTBLCUSO") .And. CTBLCUso()
			CTBLCGerLC(nRegLan,cTexto)
		EndIf
	EndIf

	END TRANSACTION
	Ct1MUnLock()	
	dbCommitAll()	
EndIf 

If _lCtbLanc	                              
	ExecBlock("CTBLANC",.F.,.F.,{	dData,cLote,cSubLote,cDoc,@cLinha,cTipo,cMoeda,;
									cHistPad,cDebito,cCredito,cCustoDeb,cCustoCrd,;
									cItemDeb,cItemCrd,cClVlDeb,cClVlCrd,nValor,cTexto,;
									cTpSald,cSeqLan,nOpc,aCols,cDCD,cDCC})
EndIf

CtbFimSemaforo("ON"/*cSemaforo*/, "CTBA101"/*cProg*/)  //finaliza semaforo de processamento do SIGACTB

RestArea(aSaveArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbP101EXCºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ponto de Entrada CTB101EXC utilizado na funcao Ctb101Grv    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbP101EXC()
Local lPodeExc := .T.

If ExistBlock("CTB101EXC")
	lPodeExc := ExecBlock("CTB101EXC",.F.,.F.)
	If ValType(lPodeExc) <> "L"
		lPodeExc := .T.
	EndIf
EndIf
        
Return(lPodeExc)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ GravaLanc³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava Lancamento Contabil  - CT2                           ³±±
±±³          ³ ROTINA CHAMADA EXTERNAMENTE - Atencao para criar parametros³±±
±±³          ³ e sempre tratar valor DEFAULT                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GravaLanc(dData,cLote,cSubLote,cDoc,cLinha,cTipo,cMoeda,    ³±±
±±³          ³cHistPad,cDebito,cCredito,cCustoDeb,cCustoCrd,cItemDeb,     ³±±
±±³          ³cItemCrd,cClVlDeb,cClVlCrd,nValor,cTexto,cTpSald,cSeqLan,   ³±±
±±³			 ³nOpc)                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 = Data do Lancamento Contabil                        ³±±
±±³          ³ ExpC1 = Lote do Lancamento Contabil                        ³±±
±±³          ³ ExpC3 = Sub_Lote do Lancamento Contabil                    ³±±
±±³          ³ ExpC4 = Documento do Lancamento Contabil                   ³±±
±±³          ³ ExpC5 = Linha Inicial do Lancamento Contabil               ³±±
±±³          ³ ExpC6 = Tipo do Lancamento Contabil                        ³±±
±±³          ³ ExpC7 = Moeda do Lancamento Contabil                  	  ³±±
±±³          ³ ExpC8 = Historico Padrao                                   ³±±
±±³          ³ ExpC9 = Conta debito                                       ³±±
±±³          ³ ExpC10= Conta Credito                                      ³±±
±±³          ³ ExpC11= Centro Custo Debito                                ³±±
±±³          ³ ExpC12= Centro Custo Credito                               ³±±
±±³          ³ ExpC13= Item Debito                                        ³±±
±±³          ³ ExpC14= Item Credito                                       ³±±
±±³          ³ ExpC15= Classe de Valor Debito                             ³±±
±±³          ³ ExpC16= Classe de Valor Credito                            ³±±
±±³          ³ ExpN1 = Valor do Lancamento Contabil                       ³±±
±±³          ³ ExpC17= Conteudo do Historico                              ³±±
±±³          ³ ExpC18= Tipo de Saldo                                      ³±±
±±³          ³ ExpC19= Sequencia do Lancamento Contabil                   ³±±
±±³          ³ ExpN2 = Opcao do Menu (Inclusao/Alteracao/Exclusao )       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GravaLanc(	dData, cLote, cSubLote, cDoc, cLinha, cTipo, cMoeda, cHistPad, cDebito,;
					cCredito, cCustoDeb, cCustoCrd, cItemDeb, cItemCrd, cClVlDeb,;
					cClVlCrd, nValor, cTexto, cTpSald, cSeqLan, nOpc, lAtSldBase, aCols,;
					cEmpOri, cFilOri, nForaCols, cDCD, cDCC, cDCDAnt, cDCCAnt, cRotina,;
					lAltTpSald, cTpSaldAnt, aOutros, dDataLP, nRecLan, cCodSeq, lSeqCorr, cSeqCorr, lAtuCorr, cInterc,;
					cMoFatDB,cMoFatCR)

Local aSaveArea		:= GetArea()
Local cDescricao	:= ""
Local lInclui		:= .F.
Local nPasso		:= 0
Local nLinTotal		:= 0
Local nLinhasAnt	:= 0
Local nTamHist		:= Len(CriaVar("CT2_HIST"))
Local nContaLinhas	:= 1		// Para o loop de gravacao de lancamento - Contador de linhas
Local lFirstHist	:= .T.
Local nRecCt1		:= CT1->(Recno()), nIndCt1	:= CT1->(IndexOrd())
Local nCont			:= 0
Local CTF_LOCK      := CTF->( Recno() )
#IfNDEF TOP
	Local nRecnoAnt		:= 0
#EndIf           

Local lDtTxUso		:= .F.
Local lMltSld		:= CT2->( FieldPos( "CT2_CTLSLD" ) ) > 0
Local aLinhas		:=	{}
Local cFilAux		:= IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL )
Local nSoma  		:= GetMv("MV_SOMA")

Default cCodSeq 	:= ''
Default lSeqCorr	:= ( FindFunction( "UsaSeqCor" ) .And. UsaSeqCor() )
Default lAtuCorr	:= .T.
DEFAULT nForaCols	:= 1
DEFAULT cRotina		:= "CTBA101"
DEFAULT lAltTpSald	:= .F.
DEFAULT cTpSaldAnt	:= cTpSald
DEFAULT aOutros		:= {}
DEFAULT dDataLP		:= CTOD("  /  /  ")
DEFAULT nRecLan		:= 0 		/// PASSADO POR REFERENCIA PARA RETORNAR O RECNO DO REG. DE LANCTO (CTBA211 C/CT.PONTE)
DEFAULT cInterc     := " "
DEFAULT cMoFatDB		:= ""
DEFAULT cMoFatCR		:= ""

CtbInVStatic()

If lSeqCorr .And. ValType(cSeqCorr) == "U"
	cSeqCorr := space(TamSx3("CT2_NODIA")[1])
EndIf

If cPaisLoc == "PER" .And. FunName()=="CTBA381"
	cCodSeq := CtbRdia()
EndIf
//****************************
// Controle do Correlativo   *
//****************************
If lSeqCorr .AND. Empty(cSeqCorr)
 	If (nOpc == 3 .Or. nOpc == 6 .Or. nOpc == 7) .AND. Val(cLinha) < 2  // a partir da segunda linha do lanc., o correlativo eh o mesmo
		If cPaisLoc == "PER" .And. FunName()=="CTBA381"
			cSeqCorr := CTBSQCor( "" , cCodSeq, dData )
		Else
			cSeqCorr := CTBSqCor( CTBSubToPad(cSubLote), cCodSeq, dData  )
		EndIf
	ElseIf nOpc <> 3;
	.Or. (funname()=="CTBA211" .And. Val(cLinha) > 1) .Or. (funname()=="CTBA381" .And. Val(cLinha) > 1 .And. cPaisLoc == "PER") // Condição utilizada na rotina de apuração de resultado para que a mesma não traga o correlativo em branco a partir da segunda linha do lançamento
		If funname()=="CTBA211" .and. Empty(CT2->CT2_SEGOFI)
			cSeqCorr := CTBSqCor( CTBSubToPad(cSubLote), cCodSeq, dData  )				
		Else
			cSeqCorr := CT2->CT2_SEGOFI			
		EndIf 
	EndIf	
EndIf


//inicio do lancamento para modulo SIGAPCO
PcoIniLan("000082")

For nCont	:= 2 to __nQuantas
	If CtbUso("CT2_DTTX"+StrZero(nCont,2))			
		lDtTxUso		:= .T.
		Exit		
	EndIf
Next   
	
cSeqCorr  := If(ValType(cSeqCorr) != "C","",cSeqCorr)

CT1->(DbSetOrder(1))
DbSelectArea( "CT2" )

// Conta numero de linhas do lancamento no caso de alteracao
If nOpc == 4 
	// Conta numero de linhas do lancamento no caso de alteracao
	CtbContLin(@nLinhasAnt, dData, cLote, cSubLote, cDoc, cSeqLan, cEmpOri, cFilOri, cMoeda)
		// Exclui as linhas do TRW  somente na exclusão pelo ctba101
	If __IsCtbJob
		Ctb101_TRW(nOpC, _lCTB153, _lCTB150, xFilial("CT2"), Dtos(dData), cLote, cSubLote, cDoc, cFilOri, cEmpOri, cLinha )
	EndIf
ElseIf nOpc == 5			// Exclusao de lancamento
	If __lConOutR
		ConoutR( 'Antes da Exclusão: ' + dtos(dData) + '|' + cLote + '|' + cSublote + '|' + cDoc + '|' + cLinha + '|TPSALD ' + cTpSald + '|' + cEmpOri + '|' + cFilOri + '|' + cMoeda ) 
	EndIf

	CtbExclLct(dData,cLote,cSublote,cDoc,cLinha,cTpSald,cEmpOri,cFilOri,cMoeda) 
		// Exclui as linhas do TRW  somente na exclusão pelo ctba101
	If __IsCtbJob
		Ctb101_TRW(nOpC, _lCTB153, _lCTB150, xFilial("CT2"), Dtos(dData), cLote, cSubLote, cDoc, cFilOri, cEmpOri, cLinha )
		If (Findfunction("CTBA192IsOn")) .and. !CTBA192IsOn(cEmpAnt,.F.)
			// Grava os registros no CVO para a atualizarem pelo job 
			Aadd(aLinhas,{ 	cFilAux                  , cLote                             ,;
				 			cSublote                 , cDoc                              ,;
				 			dData                    , StrZero(nOpc,1)                   ,;
						 	StrZero(nSoma,1)         , cLinha                            ,;
						 	cMoeda                   ,'0'/*1- deletado 0 - nao deletado*/,;
						 	If(_lFKInUse, '1' , '0' ), cTpSald})
			CTBGrvCVO(aLinhas)
		Endif
	EndIf
	If cMoeda = '01'
		If __lConOutR
			ConoutR( 'Limpa a CTF da Exclusão: ' + dtos(dData) + '|' + cLote + '|' + cSublote + '|' + cDoc + '|' + cLinha + '|TPSALD ' + cTpSald + '|' + cEmpOri + '|' + cFilOri + '|' + cMoeda ) 
		EndIf

		CtbDsTrvCTF(dData,cLote,cSubLote,cDoc,@CTF_LOCK)

		If __lConOutR
			ConoutR( 'Excluir os historicos' )
		EndIf
		CtbExcHist(2,dData, cLote, cSubLote, cDoc, cSeqLan, cEmpOri, cFilOri, cMoeda ,cTpSald)		// Exclui continuacao de historico		
	EndIf
EndIf

If nOpc != 5					// Inclusao / Alteracao
	DbSetOrder( 1 )
	nLintotal := If(cMoeda=="01", CtbQLinHis(@cTexto,nTamHist,@nPasso), 1)
		
	While nContaLinhas <= nLinTotal

		cDescricao := MemoLine(cTexto, nTamHist, nPasso)

		If Empty(cDescricao)
			nPasso++						//  Contador para leitura do Memoline		
			Loop
		EndIf

		If nContaLinhas == 1				// Grava primeira linha de informacoes -> debito/credito etc
		
			//No aCols nao tem a moeda 01. 
			If cMoeda <> '01' .And. aCols[Val(cMoeda)-nForaCols][4] = "5"		// Moeda do lancamento ou bloqueada nao tem conversao
				Return									
			EndIf			
			lInclui := CtbVeIncLc(nOpc,lAltTpSald,cTpSaldAnt,dData,cLote,cSubLote,cDoc,cLinha,cTpSald,cEmpOri,cFilOri,cMoeda)
            //1o. parametro da funcao (nTipo) indica 1 - Lct Normal 2 - continuacao historico
			CtbGrv101(1,lInclui,nOpc,dData,cLote,cSubLote,cDoc,cLinha,cFilOri,cEmpOri,cTipo,;
						cDebito,cCredito,cMoeda,nValor,cHistPad,cCustoDeb,cCustoCrd,;
						cItemDeb,cItemCrd,cClVlDeb,cClVlCrd,cDescricao,cTpSald,cSeqLan,;
						cRotina,dDataLP,aOutros,cDCD,cDCC,lSeqCorr,cSeqCorr,cCodSeq,lMltSld,;
						lDtTxUso,nContaLinhas,aCols,nForaCols,aLinhas,lAtuCorr, cInterc,;
						cMoFatDB,cMoFatCR)

			nRecLan	:= CT2->(Recno())  //nao tirar essa linha pois eh parametro passado por referencia
			
			CtbPcoLct(CT2->CT2_DC)
						
			//Chama rotina para atualizar os flags de saldos a partir da data para frente.

		Else		// Continuacao de historico
		
			If cMoeda = '01'//O historico complementar sera gravado somente e sempre na moeda 01!!! 
			
				If nOpc == 3             
					lInclui := .T.
				Else
					CtbLinSeq(@cLinha,@lInclui,@lFirstHist,nContaLinhas,nLinhasAnt,dData,cLote,cSubLote,cDoc,cSeqLan,cEmpOri,cFilOri)
				EndIf
    
            	//1o. parametro da funcao (nTipo) indica 1 - Lct Normal 2 - continuacao historico
            	If FindFunction("CTBLCUSO") .And. CTBLCUso()
					CtbGrv101(2,lInclui,nOpc,dData,cLote,cSubLote,cDoc,cLinha,cFilOri,cEmpOri,"4"/*cTipo*/,;
							/*cDebito*/,/*cCredito*/,cMoeda,/*nValor*/,/*cHistPad*/,/*cCustoDeb*/,/*cCustoCrd*/,;
							/*cItemDeb*/,/*cItemCrd*/,/*cClVlDeb*/,/*cClVlCrd*/,cDescricao,cTpSald,cSeqLan,;
							cRotina,dDataLP,/*aOutros*/,/*cDCD*/,/*cDCC*/,/*lSeqCorr*/,/*cSeqCorr*/,/*cCodSeq*/,/*lMltSld*/,;
							/*lDtTxUso*/,nContaLinhas,/*aCols*/,/*nForaCols*/,/*aLinhas*/)
				Else
				CtbGrv101(2,lInclui,nOpc,dData,cLote,cSubLote,cDoc,cLinha,cFilOri,cEmpOri,"4"/*cTipo*/,;
						/*cDebito*/,/*cCredito*/,cMoeda,/*nValor*/,/*cHistPad*/,/*cCustoDeb*/,/*cCustoCrd*/,;
						/*cItemDeb*/,/*cItemCrd*/,/*cClVlDeb*/,/*cClVlCrd*/,cDescricao,cTpSald,cSeqLan,;
						/*cRotina*/,dDataLP,/*aOutros*/,/*cDCD*/,/*cDCC*/,/*lSeqCorr*/,/*cSeqCorr*/,/*cCodSeq*/,/*lMltSld*/,;
						/*lDtTxUso*/,nContaLinhas,/*aCols*/,/*nForaCols*/,/*aLinhas*/)			
				EndIf
			EndIf
			
		EndIf
		
		nPasso++						//  Contador para leitura do Memoline		
		cLinha  := Soma1(cLinha)		

		//se for inclusao e rotina chamadora for apuracao de resultados incrementa com Soma1
		cSeqLan := If(nOpc==3.And.AllTrim(cRotina)=="CTBA211", Soma1(cSeqLan), cSeqLan)
		
		nContaLinhas++
		
	EndDo

	// Volta Numeracao da linha -> para que no proximo documento comece corretamente!
	nContaLinhas--

	// Deletar registros excedentes de historico
	If cMoeda = '01' .And. nContaLinhas < nLinhasAnt
		CtbExcHist(1,dData, cLote, cSubLote, cDoc, cSeqLan, cEmpOri, cFilOri, cMoeda,cTpSald)
	EndIf

	// posiciona o lançamento correto caso tenham sidos criadas linhas historicas
	Ct2->(DbGoTo(nRecLan))

	// AQUI - Outros campos de usuario
EndIf

// Grava numero da ultima linha no arquivo de controle (CTF)
// Registro já foi travado no início do lançamento.
If cMoeda == '01'
	CtbCTFLinh(dData, cLote, cSubLote, cDoc, CT2->CT2_LINHA)
EndIf

//finalizacao do lancamento no modulo SIGAPCO
PcoFinLan("000082")	

RestArea(aSaveArea)

CT1->(MsGoto(nRecCt1))
CT1->(DbSetOrder(nIndCt1))

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbExcHistºAutor  ³Microsiga           º Data ³  20/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exclusao de historico de lancamentos CT2_DC == "4"          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbExcHist(nTipo,dData, cLote, cSubLote, cDoc, cSeqLan, cEmpOri, cFilOri, cMoeda, cTpSald)
Local aArea
Local cQuery
Local nRecAux

If nTipo == 1

	If __lConOutR
		ConoutR('CtbExcHist: ' + str(nTipo) + '|' + dtos(dData) + '|' + cLote + '|' + cSubLote + '|' + cDoc + '|' + cSeqLan + '|' + cEmpOri + '|' + cFilOri + '|' + cMoeda + '|TPSALD ' + cTpSald)
	EndIf

	If _lDefTopCtb
		
		dbSelectArea("CT2")
		nRecAux := CT2->( Recno() )
        aArea := GetArea()
        
		cQuery := " SELECT "
		cQuery += " R_E_C_N_O_ CT2_RECNO "
		cQuery += " FROM " + RetSqlName("CT2")+" CT2 "
		cQuery += " WHERE "
		cQuery += " CT2.D_E_L_E_T_ = ' ' "
		cQuery += " AND CT2_FILIAL = '"+xFilial("CT2")+"' "
		cQuery += " AND CT2_DATA = '"+Dtos(dData)+"' "
		cQuery += " AND CT2_LOTE = '"+cLote+"' "
		cQuery += " AND CT2_SBLOTE = '"+cSubLote+"' "
		cQuery += " AND CT2_DOC = '"+cDoc+"' "
		cQuery += " AND CT2_SEQLAN  = '"+cSeqLan+"' "
		cQuery += " AND CT2_EMPORI = '"+cEmpOri+"' "
		cQuery += " AND CT2_FILORI = '"+cFilOri+"' "
		cQuery += " AND CT2_MOEDLC = '"+cMoeda+"' "
		cQuery += " AND CT2_DC = '4' "
//		cQuery += " AND R_E_C_N_O_ != "+Str(nRecAux,10)+" "
		cQuery += " AND CT2_LINHA > '"+CT2->CT2_LINHA+"' "

		
		cQuery := ChangeQuery(cQuery)		   

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"CT2_QRY",.T.,.F.)

		While CT2_QRY->(! Eof() )
			dbSelectArea("CT2")
			MsGoto( CT2_QRY->CT2_RECNO )
		
			If __lConOutR
				ConoutR( 'Hist. Posicionou: ' + StrZero( CT2_QRY->CT2_RECNO,10 ) + "|" + CT2->(  Strzero(Recno(),10) + "|" + Dtos( CT2_DATA ) + "|" + CT2_LOTE + "|" + CT2_SBLOTE + "|" + CT2_DOC + "|" + CT2_LINHA + "|" + CT2_DC + "|" + CT2_MOEDLC + "|TPSALD " + CT2_TPSALD + "|" + CT2_SEQLAN ) )
			EndIf

			CtbDelCT2()
			CT2_QRY->( dbSkip() )				
		EndDo

		dbSelectArea("CT2_QRY")
		dbCloseArea()
		RestArea(aArea)

	Else


		dbSelectArea("CT2")
		dbSetOrder(10)
		dbSkip()
		While !Eof() .And. CT2->CT2_FILIAL == xFilial("CT2")		.And.;
							DTOS(CT2->CT2_DATA) == Dtos(dData) 	.And.;
							CT2->CT2_LOTE == cLote 					.And.;
							CT2->CT2_SBLOTE == cSubLote 			.And.;
							CT2->CT2_DOC == cDoc 					.And.;
							CT2->CT2_SEQLAN == cSeqLan				.And.;
							CT2->CT2_EMPORI	== cEmpOri				.And.;
							CT2->CT2_FILORI	== cFilOri				.And.;
							CT2->CT2_MOEDLC == cMoeda	
			
			If CT2->CT2_DC == "4"
				CtbDelCT2()
			EndIf
			
			dbSelectArea("CT2")		
			dbSkip()
	
		EndDo
		DbSetOrder(1)
	
	EndIf

ElseIf nTipo == 2

	// Exclui continuacao de historico - aqui nao precisa testar CT2->CT2_DC == "4" pois lct ja excluido
	If _lDefTopCtb

        aArea := GetArea()
		cQuery := " SELECT "
		cQuery += " R_E_C_N_O_ CT2_RECNO "
		cQuery += " FROM " + RetSqlName("CT2")+" CT2 "
		cQuery += " WHERE "
		cQuery += " CT2.D_E_L_E_T_ = ' ' "
		cQuery += " AND CT2_FILIAL = '"+xFilial("CT2")+"' "
		cQuery += " AND CT2_DATA = '"+Dtos(dData)+"' "
		cQuery += " AND CT2_LOTE   = '"+cLote+"' "
		cQuery += " AND CT2_SBLOTE = '"+cSubLote+"' "
		cQuery += " AND CT2_DOC    = '"+cDoc+"' "
		cQuery += " AND CT2_SEQLAN = '"+cSeqLan+"' "
		cQuery += " AND CT2_EMPORI = '"+cEmpOri+"' "
		cQuery += " AND CT2_FILORI = '"+cFilOri+"' "
		cQuery += " AND CT2_MOEDLC = '01' "
		cQuery += " AND CT2_TPSALD = '" + cTpSald+"' "
		
		cQuery := ChangeQuery(cQuery)		   

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"CT2_QRY",.T.,.F.)

		While CT2_QRY->(! Eof() )
			dbSelectArea("CT2")
			MsGoto( CT2_QRY->CT2_RECNO )
			CtbDelCT2()
			CT2_QRY->( dbSkip() )				
		EndDo

		dbSelectArea("CT2_QRY")
		dbCloseArea()
		RestArea(aArea)

	Else
	
		dbSelectArea("CT2")
		dbSetOrder(10)
		If MsSeek( xFilial() + Dtos( dData ) + cLote + cSubLote + cDoc + cSeqLan +cEmpOri+cFilOri+'01' )
			While !Eof() .And. CT2->CT2_FILIAL == xFilial() 			.And.;
								DTOS(CT2->CT2_DATA) == Dtos(dData) 	.And.;
								CT2->CT2_LOTE == cLote 					.And.;
								CT2->CT2_SBLOTE == cSubLote 			.And.;
								CT2->CT2_DOC == cDoc 					.And.;
								CT2->CT2_SEQLAN == cSeqLan				.And.;
								CT2->CT2_EMPORI	== cEmpOri				.And.;
								CT2->CT2_FILORI	== cFilOri				.And.;
								CT2->CT2_MOEDLC == '01'							
				CtbDelCT2()
				dbSelectArea("CT2")
				dbSkip()
			EndDo
		EndIf

	EndIf

EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbExclLctºAutor  ³Microsiga           º Data ³  20/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exclusao de lancamentos                                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbExclLct(dData,cLote,cSublote,cDoc,cLinha,cTpSald,cEmpOri,cFilOri,cMoeda)
    
If CtbPesqCT2(dData,cLote,cSublote,cDoc,cLinha,cTpSald,cEmpOri,cFilOri,cMoeda)
	// Exclui lancamento principal
	CtbPcoLct(, .T.)
	CtbDelCT2()

EndIf	
    
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbContLinºAutor  ³Microsiga           º Data ³  20/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Conta quantas linhas possui o documento na moeda 01         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbContLin(nLinhas,dData,cLote,cSubLote,cDoc,cSeqLan,cEmpOri,cFilOri,cMoeda)
Local cQuery
Local aArea

If cMoeda = '01'
	If _lDefTopCtb
        aArea := GetArea()
		cQuery := " SELECT "

    	If _lOracle .Or. _lInformix
			cQuery += " NVL( COUNT(CT2_FILIAL), 0) CT2_QTLINH"
   		ElseIf  _lDB2 
    		cQuery += " COALESCE( COUNT(CT2_FILIAL), 0) CT2_QTLINH"
    	Else
			cQuery += " ISNULL( COUNT(CT2_FILIAL), 0) CT2_QTLINH"
		EndIf
		cQuery += " FROM " + RetSqlName("CT2")+" CT2 "
		cQuery += " WHERE "
		cQuery += " CT2.D_E_L_E_T_ = ' ' "
		cQuery += " AND CT2_FILIAL = '"+xFilial("CT2")+"' "
		cQuery += " AND CT2_DATA = '"+Dtos(dData)+"' "
		cQuery += " AND CT2_LOTE = '"+cLote+"' "
		cQuery += " AND CT2_SBLOTE = '"+cSubLote+"' "
		cQuery += " AND CT2_DOC = '"+cDoc+"' "
		cQuery += " AND CT2_SEQLAN  = '"+cSeqLan+"' "
		cQuery += " AND CT2_EMPORI = '"+cEmpOri+"' "
		cQuery += " AND CT2_FILORI = '"+cFilOri+"' "
		cQuery += " AND CT2_MOEDLC = '01' "
		
		cQuery := ChangeQuery(cQuery)		   

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"CT2_QRY",.T.,.F.)

		If CT2_QRY->(! Eof() )
			nLinhas	:= CT2_QRY->CT2_QTLINH
		EndIf

		dbSelectArea("CT2_QRY")
		dbCloseArea()
		RestArea(aArea)

	Else

		dbSetOrder(10)
		If MsSeek( xFilial() + Dtos( dData ) + cLote + cSubLote + cDoc + cSeqLan+cEmpOri+cFilOri+'01' )
			While !Eof() .And. CT2->CT2_FILIAL == xFilial() 			.And.;
								DTOS(CT2->CT2_DATA) == Dtos(dData) 	.And.;
								CT2->CT2_LOTE == cLote 					.And.;
								CT2->CT2_SBLOTE == cSubLote 			.And.;
								CT2->CT2_DOC == cDoc 					.And.;
								CT2->CT2_SEQLAN == cSeqLan				.And.;
								CT2->CT2_EMPORI	== cEmpOri				.And.;
								CT2->CT2_FILORI	== cFilOri				.And.;
								CT2->CT2_MOEDLC == '01'
				nLinhas++
				dbSkip()
			EndDo
		EndIf

	EndIf
	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbQLinHisºAutor  ³Microsiga           º Data ³  20/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna quantas linhas possui o historico do lancamento     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbQLinHis(cTexto,nTamHist,nPasso)
Local nLinTotal
Local nContador
// Conta numero total de linhas a serem gravadas
// o historico indica quantas linhas existirao
cTexto		:= strtran(cTexto, chr(13), '')
cTexto		:= strtran(cTexto, chr(10), '')
nLinTotal 	:= mlCount( cTexto , nTamHist)

For nContador := 1 To nLinTotal
	cDescricao := MemoLine(cTexto, nTamHist, nContador)
	If Empty(cDescricao)
		Loop
	EndIf
	nPasso++
Next nContador

nLinTotal 	:= nPasso		// Numero total de linhas do lancamento
nPasso		:= 1

Return(nLinTotal)

			
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbVeIncLcºAutor  ³Microsiga           º Data ³  20/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna se vai incluir um lancamento (CT2)                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbVeIncLc(nOpc,lAltTpSald,cTpSaldAnt,dData,cLote,cSubLote,cDoc,cLinha,cTpSald,cEmpOri,cFilOri,cMoeda)
Local lInclui := .F.

If nOpc == 3 .Or. nOpc == 6	// Inclusao
	lInclui := ! CtbPesqCT2(dData,cLote,cSubLote,cDoc,cLinha,cTpSald,cEmpOri,cFilOri,cMoeda)
Else
	If nOpc == 4  .And. lAltTpSald  //Se for alteracao de tipo de Saldo
		lInclui := ! CtbPesqCT2(dData,cLote,cSubLote,cDoc,cLinha,cTpSaldAnt,cEmpOri,cFilOri,cMoeda)
	Else
		lInclui := ! CtbPesqCT2(dData,cLote,cSubLote,cDoc,cLinha,cTpSald,cEmpOri,cFilOri,cMoeda)
	EndIf
EndIf

Return(lInclui)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbPcoLancºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Integracao da Contabilidade com Modulo SIGAPCO              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbPcoLct(cCt2_DC, lExcluir)
Local lPcoLanc := .T.

Default cCt2_DC := NIL
Default lExcluir := .F.

If lExcluir
	PcoDetLan("000082","01","CTBA101",.T.)
Else
	If ExistBlock("CTBPCO")
		//Ponto de entrada para verIficar se entra na pcodetlan()
		lPcoLanc  := ExecBlock("CTBPCO",.f.,.f.,{ "000082","01","CTBA101" } )
	EndIf
	
	If lPcolanc
		lPcoLanc := ( cCt2_DC != "4" ) //"4" eh continuacao do historico
	EndIf
            
	If lPcolanc
		PcoDetLan("000082","01","CTBA101")
	EndIf			
EndIf			
    
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbGrv101 ºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gravacao do registro na tabela CT2 - Lancamentos Contabeis  º±±
±±º          ³Chamada da funcao GravaLanc                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbGrv101(nTipo, lInclui,nOpc,dData,cLote,cSubLote,cDoc,cLinha,cFilOri,cEmpOri,cTipo,;
							cDebito,cCredito,cMoeda,nValor,cHistPad,cCustoDeb,cCustoCrd,;
							cItemDeb,cItemCrd,cClVlDeb,cClVlCrd,cDescricao,cTpSald,cSeqLan,;
							cRotina,dDataLP,aOutros,cDCD,cDCC,lSeqCorr,cSeqCorr,cCodSeq,lMltSld,;
							lDtTxUso,nContaLinhas,aCols,nForaCols,aLinhas,lAtuCorr, cInterc,;
							cMoFatDB,cMoFatCR)
Local aSaveSx3
Local nOutros
Local nSoma  		:= GetMv("MV_SOMA")
Local cFilAux		:= IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL )
Default lAtuCorr	:= (Val(cLinha) < 2)
Default cInterc     := " "
Default cMoFatDB	:= ""
Default cMoFatCR	:= ""

If __lMoedFat == Nil
	__lMoedFat := CT2->(FieldPos("CT2_MOEFDB")) > 0 .And. CT2->(FieldPos("CT2_MOEFCR")) > 0
EndIf

If nTipo == 1
	RecLock("CT2",lInclui)
	CT2->CT2_FILIAL		:= xFilial()
	CT2->CT2_DATA		:= dData
	CT2->CT2_LOTE		:= cLote
	CT2->CT2_SBLOTE		:= cSubLote
	CT2->CT2_DOC		:= cDoc
	CT2->CT2_LINHA		:= cLinha
	CT2->CT2_FILORI		:= cFilOri
	CT2->CT2_EMPORI		:= cEmpOri
	CT2->CT2_DC			:= cTipo
	CT2->CT2_DEBITO		:= cDebito
	CT2->CT2_CREDIT		:= cCredito
	CT2->CT2_MOEDLC		:= cMoeda
	If cMoeda = '01'
		CT2->CT2_VALOR		:= nValor
	Else
		CT2->CT2_VALOR		:= aCols[Val(cMoeda)-nForaCols][3]
	EndIf
	CT2->CT2_HP			:= cHistPad
	CT2->CT2_CCD		:= cCustoDeb
	CT2->CT2_CCC		:= cCustoCrd
	CT2->CT2_ITEMD		:= cItemDeb
	CT2->CT2_ITEMC		:= cItemCrd
	CT2->CT2_CLVLDB		:= cClVlDeb
	CT2->CT2_CLVLCR		:= cClVlCrd
	CT2->CT2_HIST		:= cDescricao
	CT2->CT2_SEQHIST	:= StrZero(nContaLinhas,3)
	CT2->CT2_TPSALD		:= cTpSald
	CT2->CT2_SEQLAN		:= cSeqLan
	CT2->CT2_ROTINA		:= cRotina			// Indica qual o programa gerador
	CT2->CT2_MANUAL		:= "1"				// Lancamento manual
	CT2->CT2_AGLUT		:= "2"				// Nao aglutina      
	If __lMoedFat
		CT2->CT2_MOEFDB	:= cMoFatDB		//Moeda do fato debito - Variação monetaria (CTBA382)
		CT2->CT2_MOEFCR	:= cMoFatCR		//Moeda do fato credito - Variação monetaria (CTBA382)
	Endif
	If Alltrim(Upper(cRotina)) == "CTBA280" .and. cInterc == '1'
		CT2->CT2_INTERC := "1"
    ElseIf Alltrim(Upper(cRotina)) == "CTBA281" .AND. ( CTQ->CTQ_INTERC == "1" )
		CT2->CT2_INTERC := "1"
	EndIf
	If !Empty(dDataLP)
		CT2->CT2_DTLP	:= dDataLP
	EndIf
	
	aSaveSx3 := SX3->(GetArea())
	If Len(aOutros) > 0 
		For nOutros	:= 1 to Len(aOutros)
			If Posicione("SX3",2,AllTrim(aoutros[nOutros]),"X3_CONTEXT") != "V"
				&("CT2->"+(aoutros[nOutros]))	:= &("M->"+(aoutros[nOutros]))
			EndIf									
		Next
	EndIf
	RestArea(aSaveSx3)
	
	If CtbUso("CT2_DCD")
		If cDCD = Nil
			If CT2->CT2_DC $ "13"
				CT1->(MsSeek(xFilial() + CT2->CT2_DEBITO))
				cDCD := CT1->CT1_DC
			Else
				cDCD := ""
			EndIf
		EndIf
		CT2->CT2_DCD	:= cDCD
	EndIf
	If CtbUso("CT2_DCC")
		If cDCC = Nil
			If CT2->CT2_DC $ "23"
				CT1->(MsSeek(xFilial() + CT2->CT2_CREDIT))
				cDCC := CT1->CT1_DC
			Else
				cDCD := ""
			EndIf
		EndIf
		CT2->CT2_DCC	:= cDCC
	EndIf
	
	If lSeqCorr			
	
		If lAtuCorr
			// Grava sequancia do correlativo
			If (funname()=="CTBA381" .And. cPaisLoc == "PER")
				If Val(cLinha) < 2
					cSeqCorr := CTBSQGrv( cSeqCorr, dData )
				EndIf 
			Else
				cSeqCorr := CTBSQGrv( cSeqCorr, dData ) // efetua a gravação do numero gerado, caso já exista o numero, ele  irá gerar um novo.
			EndIf
		EndIf
	
		CT2->CT2_SEGOFI	:= cSeqCorr
		CT2->CT2_NODIA 	:= cSeqCorr
	
		// Efetua a gravação do codigo do diario no ct2
		If CT2->( FieldPos( "CT2_DIACTB" ) > 0 ) .And. !Empty(cSeqCorr) 
			CT2->CT2_DIACTB := cCodSeq
		EndIf
	
		FreeUsedCode()  //libera codigos de correlativos reservados pela MayIUseCode()
	EndIf
	
	If cMoeda = '01' 
		If CT2->CT2_VALOR = 0 
			CT2->CT2_CRCONV := "5"
		Else
			CT2->CT2_CRCONV	:= "1"				
	    EndIf
	Else
		If (Empty(aCols[Val(cMoeda)-nForaCols][2]) .And. CT2->CT2_VALOR = 0)
			CT2->CT2_CRCONV		:= "5"
		Else			
			CT2->CT2_CRCONV		:= aCols[Val(cMoeda)-nForaCols][2]
		EndIf      
		
		If lDtTxUso .And. ValType(aCols[Val(cMoeda)-nForaCols][5]) == "D"
			CT2->CT2_DATATX	:= 	aCols[Val(cMoeda)-nForaCols][5]
		EndIf        
		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³grava o status do lancamento contabil para que o mesmo seja³
	//³validado na rotina de copia de saldos                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lMltSld
		CT2->CT2_CTLSLD	:= "0"
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³adiciona a fila o novo lancamento  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If __IsCtbJob .And. (FindFunction("CTBA192IsOn")) .And. !CTBA192IsOn(cEmpAnt,.F.)
		aAdd( aLinhas, { cFilAux                    , cLote                                                ,;
						 cSublote                   , cDoc                                                 ,;
						 dData                      , StrZero( IIf( nOpc == 6 .OR. nOpc == 7, 3, nOpc ) ,1),;
						 StrZero( nSoma, 1 )        , cLinha                                               ,;
						 cMoeda                     , '0'                                                  ,; 
		 				 IIf( _lFKInUse, '1' , '0' ), cTpSald } )
	
		CTBGrvCVO( aLinhas )
	EndIf

ElseIf nTipo == 2   //continuacao de historico

	RecLock("CT2",lInclui)
	CT2->CT2_FILIAL		:= xFilial()
	CT2->CT2_DATA		:= dData
	CT2->CT2_LOTE		:= cLote
	CT2->CT2_SBLOTE		:= cSubLote
	CT2->CT2_DOC		:= cDoc
	CT2->CT2_LINHA		:= cLinha
	CT2->CT2_FILORI		:= cFilOri
	CT2->CT2_EMPORI		:= cEmpOri
	CT2->CT2_HIST		:= cDescricao
	CT2->CT2_DC			:= "4"				// Continuacao de Historico
	CT2->CT2_SEQHIST	:= StrZero(nContaLinhas,3)
	CT2->CT2_SEQLAN		:= cSeqLan
	CT2->CT2_TPSALD		:= cTpSald			
	CT2->CT2_MOEDLC		:= cMoeda
	CT2->CT2_ROTINA		:= cRotina			// Indica qual o programa gerador
	CT2->CT2_MANUAL		:= "1"				// Lancamento manual
	CT2->CT2_AGLUT		:= "2"				// Nao aglutina
	CT2->CT2_SLBASE		:= "S"				// Flag de saldo basico
	
	If !Empty(dDataLP)
		CT2->CT2_DTLP	:= dDataLP
	EndIf

EndIf

//Ponto de Entrada para Gravacao de lancamentos contabeis
If _lCtbGrv
	ExecBlock("CTBGRV",.f.,.f.,{ nOpc,cRotina,dData,cLote,cSubLote,cDoc } )
EndIf

MsUnlock()

//neste ponto deve ser colocado insert into na tabela trw para passar para a procedure 
//de atualizacao de saldos um codigo (transacao)
//nos casos de nOpc --->  3 = inclusao 6 = estorno  7 = copia
//If ! __IsCtbJob .And. nTipo == 1 .And. ( nOpc == 3 .OR. nOpc == 6 .OR. nOpc == 7 )

//EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbLinSeq ºAutor  ³Microsiga           º Data ³  10/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a ultima linha gravada no lancamento e ja incrementaº±±
±±º          ³esta com a funcao Soma1()                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbLinSeq(cLinha,lInclui,lFirstHist,nContaLinhas,nLinhasAnt,dData,cLote,cSubLote,cDoc,cSeqLan,cEmpOri,cFilOri)
Local cQuery
Local aArea 
dbSelectArea("CT2")
dbSetOrder(10)   //CT2_FILIAL+DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC+CT2_SEQLAN+CT2_EMPORI+CT2_FILORI+CT2_MOEDLC+CT2_SEQHIS
dbSkip()
If  CT2->CT2_SEQLAN == cSeqLan .And. CT2->CT2_LOTE == cLote .And. ;
	CT2->CT2_SBLOTE == cSubLote .And. CT2->CT2_DOC == cDoc .And. ;
	DTOS(CT2_DATA) == DTOS(dData) .And. CT2->CT2_MOEDLC == '01' .And.; 
	CT2->CT2_EMPORI == cEmpOri .And. CT2->CT2_FILORI == cFilOri
	lInclui := .F.           
	cLinha	:= CT2->CT2_LINHA
Else     
	//Se o Seqlan for dIferente e ainda existir lancamentos gravados
	//com a mesma sequencia, pulo para o proximo lancamento. 
	If nContaLinhas <= nLinhasAnt 
		While CT2->CT2_SEQLAN <> cSeqLan .And. !Eof()
			dbSkip()
			Loop
		End     
        If CT2->CT2_LOTE == cLote .And. CT2->CT2_SBLOTE == cSubLote .And. CT2->CT2_DOC == cDoc .And. ;
			DTOS(CT2_DATA) == DTOS(dData) .And. CT2->CT2_MOEDLC == '01' .And.; 
			CT2->CT2_EMPORI == cEmpOri .And. CT2->CT2_FILORI == cFilOri
			cLinha := CT2->CT2_LINHA
		EndIf
	Else					 
		lInclui := .T.
		If lFirstHist //Se for a primeira linha de historico complementar
			If _lDefTopCtb
				aArea := GetArea()
				cQuery := " SELECT "
		    	If _lOracle .Or. _lInformix
					cQuery += " NVL ( MAX(CT2_LINHA), '"+Space(LEN(CT2->CT2_LINHA))+"') CT2_LINHA"
	    		ElseIf  _lDB2 
					cQuery += " COALESCE( MAX(CT2_LINHA), '"+Space(LEN(CT2->CT2_LINHA))+"') CT2_LINHA"
		    	Else
					cQuery += " ISNULL( MAX(CT2_LINHA), '"+Space(LEN(CT2->CT2_LINHA))+"') CT2_LINHA"
				EndIf
				cQuery += " FROM " + RetSqlName("CT2")+" CT2 "
				cQuery += " WHERE "
				cQuery += " CT2.D_E_L_E_T_ = ' ' "
				cQuery += " AND CT2_FILIAL = '"+xFilial("CT2")+"' "
				cQuery += " AND CT2_LOTE = '"+cLote+"' "
				cQuery += " AND CT2_SBLOTE = '"+cSubLote+"' "
				cQuery += " AND CT2_DOC = '"+cDoc+"' "
				
				cQuery := ChangeQuery(cQuery)		   
	
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"CT2_QRY",.T.,.F.)
		
				If CT2_QRY->(! Eof() ) .And. cLinha == CT2_QRY->CT2_LINHA
					cLinha	:= Soma1(CT2_QRY->CT2_LINHA)
				EndIf

				dbSelectArea("CT2_QRY")
				dbCloseArea()
				RestArea(aArea)
			Else
				dbSelectArea("CT2")
				dbSetOrder(1)
				MsSeek( xFilial()+Dtos(dData)+cLote+cSubLote+cDoc+'ZZZ',.T.)
				dbSkip(-1)
				cLinha	:= Soma1(CT2->CT2_LINHA)
			EndIf
			lFirstHist := .F.
		EndIf
	EndIf
EndIf

Return



///////////////////FUNCOES RETIRADO DO FONTE CTBXSAL.PRW E PASSADO PARA CTBXATU.PRW ////////////////////////

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³GRVSLDCTU ³ Autor ³ Simone Mie Sato       ³ Data ³ 06.11.01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava Saldo Anterior e Saldo Atual do CTU				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GRVSLDCTU(cIdent,cCodigo,cMoeda,cTpSald,nAntDeb,nAntCrd,	   ³±±                                                     
±±³          ³lReproc,lAtSldBase,cFilX)                               	   ³±±                                                     
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = IdentIficador                                       ³±±
±±³          ³ ExpC2 = Codigo do IdentIficador                             ³±±
±±³          ³ ExpC3 = Moeda do Lancamento Contabil                        ³±±
±±³          ³ ExpC4 = Tipo do Saldo                                       ³±±
±±³          ³ ExpN1 = Valor anterior debito                         	   ³±±
±±³          ³ ExpN2 = Valor anterioro credito                       	   ³±±
±±³          ³ ExpL1 = Indica se deve atual.os saldos dos dias posteriores ³±±
±±³          ³ ExpC5 = Filial                                         	   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GRVSLDCTU(cIdent,cCodigo,cMoeda,cTpSald,nAntDeb,nAntCrd,lReproc,cFilX)

Local aSaveArea		:= GetArea()
lReproc 	 		:= IIf(lReproc==Nil,.F.,lReproc)
cFilX				:= IIf(cFilX==Nil,xFilial("CTU"),cFilX)

If lReproc //Se for Reprocessamento, so deve atualizar o registro atual
	If !Eof() .And. CTU->CTU_FILIAL == cFilX .And. ;  	
			CTU->CTU_TPSALD == cTpSald .And. CTU->CTU_IDENT == cIdent .And. ;
			CTU->CTU_CODIGO == cCodigo .And. CTU->CTU_MOEDA == cMoeda				
			RecLock("CTU")
			CTU->CTU_ANTDEB	:= nAntDeb 
			CTU->CTU_ANTCRD	:= nAntCrd
			CTU->CTU_ATUDEB	:= nAntDeb + CTU->CTU_DEBITO
			CTU->CTU_ATUCRD	:= nAntCrd + CTU->CTU_CREDIT
			CTU->CTU_SLCOMP	:= "S"
			MsUnlock()	
	EndIf
Else	
	While !Eof() .And. CTU->CTU_FILIAL == cFilX .And. ;
			CTU->CTU_TPSALD == cTpSald .And. CTU->CTU_IDENT == cIdent .And. ;
			CTU->CTU_CODIGO == cCodigo .And. CTU->CTU_MOEDA == cMoeda
			RecLock("CTU")
			CTU->CTU_ANTDEB	:= nAntDeb 
			CTU->CTU_ANTCRD	:= nAntCrd
			CTU->CTU_ATUDEB	:= nAntDeb + CTU->CTU_DEBITO
			CTU->CTU_ATUCRD	:= nAntCrd + CTU->CTU_CREDIT
			CTU->CTU_SLCOMP	:= "S"	//Flag de Atualizacao de saldo
			
			If 	CTU_ANTDEB = 0 .AND. CTU_ANTCRD = 0 .AND.;
				CTU_ATUDEB = 0 .AND. CTU_ATUCRD = 0 .AND.;
				CTU_DEBITO = 0 .AND. CTU_CREDIT = 0
				DbDelete()
			EndIf
			
			MsUnlock()
			nAntDeb 	:= CTU->CTU_ATUDEB
			nAntCrd		:= CTU->CTU_ATUCRD
			dbSkip()
	EndDo
EndIf


RestArea(aSaveArea)

Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³GRVSLDCTV ³ Autor ³ Simone Mie Sato       ³ Data ³ 07.11.01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava Saldo Anterior e Saldo Atual do CTV				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GRVSLDCTV(cItem,cCusto,cMoeda,cTpSald,nAntDeb,nAntCrd,       ³±±                                                     
±±³          ³lReproc,cFilX)                                          	   ³±±                                                     
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Item                                                ³±±
±±³          ³ ExpC2 = Centro de Custo                                     ³±±
±±³          ³ ExpC3 = Moeda                                               ³±±
±±³          ³ ExpC4 = Tipo do Saldo                                       ³±±
±±³          ³ ExpN1 = Valor anterior debito                         	   ³±±
±±³          ³ ExpN2 = Valor anterioro credito                       	   ³±±
±±³          ³ ExpL1 = Indica se deve atual.os saldos dos dias posteriores ³±±
±±³          ³ ExpC5 = Filial                                         	   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GRVSLDCTV(cItem,cCusto,cMoeda,cTpSald,nAntDeb,nAntCrd,lReproc,cFilX)

Local aSaveArea		:= GetArea()
lReproc 	 		:= IIf(lReproc==Nil,.F.,lReproc)
cFilX				:= IIf(cFilX==Nil,xFilial("CTV"),cFilX)

If lReproc //Se for Reprocessamento, so deve atualizar o registro atual
	If !Eof() .And. CTV->CTV_FILIAL == cFilX .And. ;  	
			CTV->CTV_TPSALD == cTpSald .And. CTV->CTV_ITEM == cItem .And. ;
			CTV->CTV_CUSTO == cCusto .And. CTV->CTV_MOEDA == cMoeda				
			RecLock("CTV")
			CTV->CTV_ANTDEB	:= nAntDeb 
			CTV->CTV_ANTCRD	:= nAntCrd
			CTV->CTV_ATUDEB	:= nAntDeb + CTV->CTV_DEBITO
			CTV->CTV_ATUCRD	:= nAntCrd + CTV->CTV_CREDIT
			CTV->CTV_SLCOMP	:= "S"
			MsUnlock()	
	EndIf
Else	
	While !Eof() .And. CTV->CTV_FILIAL == cFilX .And. ;
			CTV->CTV_TPSALD == cTpSald .And. CTV->CTV_ITEM == cItem .And. ;
			CTV->CTV_CUSTO == cCusto .And. CTV->CTV_MOEDA == cMoeda
			RecLock("CTV")
			CTV->CTV_ANTDEB	:= nAntDeb 
			CTV->CTV_ANTCRD	:= nAntCrd
			CTV->CTV_ATUDEB	:= nAntDeb + CTV->CTV_DEBITO
			CTV->CTV_ATUCRD	:= nAntCrd + CTV->CTV_CREDIT
			CTV->CTV_SLCOMP	:= "S"	//Flag de Atualizacao de saldo

			If 	CTV_ANTDEB = 0 .AND. CTV_ANTCRD = 0 .AND.;
				CTV_ATUDEB = 0 .AND. CTV_ATUCRD = 0 .AND.;
				CTV_DEBITO = 0 .AND. CTV_CREDIT = 0
				DbDelete()
			EndIf
			
			MsUnlock()
			nAntDeb 	:= CTV->CTV_ATUDEB
			nAntCrd		:= CTV->CTV_ATUCRD
			dbSkip()
	EndDo
EndIf

RestArea(aSaveArea)

Return                               


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³GRVSLDCTW ³ Autor ³ Simone Mie Sato       ³ Data ³ 07.11.01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava Saldo Anterior e Saldo Atual do CTW				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GRVSLDCTW(cClVl,cCusto,cMoeda,cTpSald,nAntDeb,nAntCrd,       ³±±                                                     
±±³          ³lReproc,cFilX)                                          	   ³±±                                                     
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Classe de Valor                                     ³±±
±±³          ³ ExpC2 = Centro de Custo                                     ³±±
±±³          ³ ExpC3 = Moeda                                               ³±±
±±³          ³ ExpC4 = Tipo do Saldo                                       ³±±
±±³          ³ ExpN1 = Valor anterior debito                         	   ³±±
±±³          ³ ExpN2 = Valor anterioro credito                       	   ³±±
±±³          ³ ExpL1 = Indica se deve atual.os saldos dos dias posteriores ³±±
±±³          ³ ExpC5 = Filial                                         	   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GRVSLDCTW(cClVl,cCusto,cMoeda,cTpSald,nAntDeb,nAntCrd,lReproc,cFilX)

Local aSaveArea		:= GetArea()
lReproc 	 		:= IIf(lReproc==Nil,.F.,lReproc)
cFilX				:= IIf(cFilX==Nil,xFilial("CTW"),cFilX)

If lReproc //Se for Reprocessamento, so deve atualizar o registro atual
	If !Eof() .And. CTW->CTW_FILIAL == cFilX .And. ;  	
			CTW->CTW_TPSALD == cTpSald .And. CTW->CTW_CLVL == cClVl .And. ;
			CTW->CTW_CUSTO == cCusto .And. CTW->CTW_MOEDA == cMoeda				
			RecLock("CTW")
			CTW->CTW_ANTDEB	:= nAntDeb 
			CTW->CTW_ANTCRD	:= nAntCrd
			CTW->CTW_ATUDEB	:= nAntDeb + CTW->CTW_DEBITO
			CTW->CTW_ATUCRD	:= nAntCrd + CTW->CTW_CREDIT
			CTW->CTW_SLCOMP	:= "S"
			MsUnlock()	
	EndIf
Else	
	While !Eof() .And. CTW->CTW_FILIAL == cFilX .And. ;
			CTW->CTW_TPSALD == cTpSald .And. CTW->CTW_CLVL == cClVl .And. ;
			CTW->CTW_CUSTO == cCusto .And. CTW->CTW_MOEDA == cMoeda
			RecLock("CTW")
			CTW->CTW_ANTDEB	:= nAntDeb 
			CTW->CTW_ANTCRD	:= nAntCrd
			CTW->CTW_ATUDEB	:= nAntDeb + CTW->CTW_DEBITO
			CTW->CTW_ATUCRD	:= nAntCrd + CTW->CTW_CREDIT
			CTW->CTW_SLCOMP	:= "S"	//Flag de Atualizacao de saldo

			If 	CTW_ANTDEB = 0 .AND. CTW_ANTCRD = 0 .AND.;
				CTW_ATUDEB = 0 .AND. CTW_ATUCRD = 0 .AND.;
				CTW_DEBITO = 0 .AND. CTW_CREDIT = 0
				DbDelete()
			EndIf
			
			MsUnlock()
			nAntDeb 	:= CTW->CTW_ATUDEB
			nAntCrd		:= CTW->CTW_ATUCRD
			dbSkip()
	EndDo
EndIf

RestArea(aSaveArea)

Return                               

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³GRVSLDCTX ³ Autor ³ Simone Mie Sato       ³ Data ³ 07.11.01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava Saldo Anterior e Saldo Atual do CTX				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GRVSLDCTX(cClVl,cItem,cMoeda,cTpSald,nAntDeb,nAntCrd,        ³±±                                                     
±±³          ³lReproc,cFilX)                                          	   ³±±                                                     
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Classe de Valor                                     ³±±
±±³          ³ ExpC2 = Item                                                ³±±
±±³          ³ ExpC3 = Moeda                                               ³±±
±±³          ³ ExpC4 = Tipo do Saldo                                       ³±±
±±³          ³ ExpN1 = Valor anterior debito                         	   ³±±
±±³          ³ ExpN2 = Valor anterioro credito                       	   ³±±
±±³          ³ ExpL1 = Indica se deve atual.os saldos dos dias posteriores ³±±
±±³          ³ ExpC5 = Filial                                         	   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GRVSLDCTX(cClVl,cItem,cMoeda,cTpSald,nAntDeb,nAntCrd,lReproc,cFilX)

Local aSaveArea		:= GetArea()
lReproc 	 		:= IIf(lReproc==Nil,.F.,lReproc)
cFilX				:= IIf(cFilX==Nil,xFilial("CTX"),cFilX)

If lReproc //Se for Reprocessamento, so deve atualizar o registro atual
	If !Eof() .And. CTX->CTX_FILIAL == cFilX .And. ;  	
			CTX->CTX_TPSALD == cTpSald .And. CTX->CTX_CLVL == cClVl .And. ;
			CTX->CTX_ITEM == cItem .And. CTX->CTX_MOEDA == cMoeda				
			RecLock("CTX")
			CTX->CTX_ANTDEB	:= nAntDeb 
			CTX->CTX_ANTCRD	:= nAntCrd
			CTX->CTX_ATUDEB	:= nAntDeb + CTX->CTX_DEBITO
			CTX->CTX_ATUCRD	:= nAntCrd + CTX->CTX_CREDIT
			CTX->CTX_SLCOMP	:= "S"
			MsUnlock()	
	EndIf
Else	
	While !Eof() .And. CTX->CTX_FILIAL == cFilX .And. ;
			CTX->CTX_TPSALD == cTpSald .And. CTX->CTX_CLVL == cClVl .And. ;
			CTX->CTX_ITEM == cItem .And. CTX->CTX_MOEDA == cMoeda
			RecLock("CTX")
			CTX->CTX_ANTDEB	:= nAntDeb 
			CTX->CTX_ANTCRD	:= nAntCrd
			CTX->CTX_ATUDEB	:= nAntDeb + CTX->CTX_DEBITO
			CTX->CTX_ATUCRD	:= nAntCrd + CTX->CTX_CREDIT
			CTX->CTX_SLCOMP	:= "S"	//Flag de Atualizacao de saldo

			If 	CTX_ANTDEB = 0 .AND. CTX_ANTCRD = 0 .AND.;
				CTX_ATUDEB = 0 .AND. CTX_ATUCRD = 0 .AND.;
				CTX_DEBITO = 0 .AND. CTX_CREDIT = 0
				DbDelete()
			EndIf
			
			MsUnlock()
			nAntDeb 	:= CTX->CTX_ATUDEB
			nAntCrd		:= CTX->CTX_ATUCRD
			dbSkip()
	EndDo
EndIf

RestArea(aSaveArea)

Return                 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³GRVSLDCTY ³ Autor ³ Simone Mie Sato       ³ Data ³ 08.05.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava Saldo Anterior e Saldo Atual do CTY				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GRVSLDCTY(cClVl,cItem,cCusto,cMoeda,cTpSald,nAntDeb,nAntCrd, ³±±                                                     
±±³          ³lReproc,cFilX)                                          	   ³±±                                                     
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cClVl 	= Classe de Valor                                  ³±±
±±³          ³ cItem 	= Item                                             ³±±
±±³          ³ cCusto	= c.Custo              		                       ³±±
±±³          ³ cMoeda	= Moeda                     	                   ³±±
±±³          ³ cTpsald 	= Tipo do Saldo                   		       	   ³±±
±±³          ³ nAntDeb	= Valor anterior debito							   ³±±
±±³          ³ nAntCrd	= Valor anterior credito                       	   ³±±
±±³          ³ lReproc  = Indica se deve atual.saldos dos dias posteriores ³±±
±±³          ³ cFilX	= Filial                                      	   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GRVSLDCTY(cClVl,cItem,cCusto,cMoeda,cTpSald,nAntDeb,nAntCrd,lReproc,cFilX)

Local aSaveArea		:= GetArea()
lReproc 	 		:= IIf(lReproc==Nil,.F.,lReproc)
cFilX				:= IIf(cFilX==Nil,xFilial("CTY"),cFilX)

If lReproc //Se for Reprocessamento, so deve atualizar o registro atual
	If !Eof() .And. CTY->CTY_FILIAL == cFilX .And. ;  	
			CTY->CTY_TPSALD == cTpSald .And. CTY->CTY_CLVL == cClVl .And. ;
			CTY->CTY_ITEM == cItem .And. CTY->CTY_CUSTO == cCusto .And. ;
			CTY->CTY_MOEDA == cMoeda				
			RecLock("CTY")
			CTY->CTY_ANTDEB	:= nAntDeb 
			CTY->CTY_ANTCRD	:= nAntCrd
			CTY->CTY_ATUDEB	:= nAntDeb + CTY->CTY_DEBITO
			CTY->CTY_ATUCRD	:= nAntCrd + CTY->CTY_CREDIT
			CTY->CTY_SLCOMP	:= "S"
			MsUnlock()	
	EndIf
Else	
	While !Eof() .And. CTY->CTY_FILIAL == cFilX .And. ;
			CTY->CTY_TPSALD == cTpSald .And. CTY->CTY_CUSTO == cCusto .And. ;
			CTY->CTY_ITEM == cItem .And. CTY->CTY_CLVL == cClVl .And. ;
			CTY->CTY_MOEDA == cMoeda
			RecLock("CTY")
			CTY->CTY_ANTDEB	:= nAntDeb 
			CTY->CTY_ANTCRD	:= nAntCrd
			CTY->CTY_ATUDEB	:= nAntDeb + CTY->CTY_DEBITO
			CTY->CTY_ATUCRD	:= nAntCrd + CTY->CTY_CREDIT
			CTY->CTY_SLCOMP	:= "S"	//Flag de Atualizacao de saldo
			MsUnlock()
			nAntDeb 	:= CTY->CTY_ATUDEB
			nAntCrd		:= CTY->CTY_ATUCRD
			dbSkip()
	EndDo
EndIf

RestArea(aSaveArea)

Return                               


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³FlgSldComp³ Autor ³ Simone Mie Sato       ³ Data ³ 07.11.01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza flags das tabelas de saldos compostos.			   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FlgSldComp(cEntid,cChave)								       ³±±                                                     
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Entidade                                            ³±±
±±³          ³ ExpC2 = Chave                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FlgSldComp(cEntid,cChave)

Local aSaveArea	:= GetArea()

dbSelectArea(cEntid)
dbSetOrder(1)
If MsSeek(xFilial(cEntid)+cChave,.F.)
	Reclock(cEntid,.F.)
		&(cEntid+"->"+cEntid+"_SLCOMP")		:= "N"				
	MsUnlock()
EndIf

RestArea(aSaveArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³AtuFlgCMP ³ Autor ³ Simone Mie Sato       ³ Data ³ 07.11.01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza flags ref. saldos compostos.           			   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AtuFlgCMP(cFilX,dData,cConta,cCusto,cItem,cClvl,cTpSald)     ³±±                                                     
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 = Data                                                ³±±
±±³          ³ ExpC1 = IdentIficador                                       ³±±
±±³          ³ ExpC2 = Codigo                                              ³±±
±±³          ³ ExpC3 = Moeda                                               ³±±
±±³          ³ ExpC4 = Tipo de Saldo                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AtuFlgCmp(dData,cIdent,cCodigo,cMoeda,cTpsald)

Local aSaveArea		:= GetArea()
Local nArqs			:= 0
Local cAlias		:= ""
Local nOrder		:= 0
Local cChave		:= ""
Local bCond			:= {||.F.}
Local aArqs			:= {{"","",""},{"","",""},{"","",""},{"","",""},{"","",""}}	
#IfDEF TOP 
	Local cCond			:= ""
	Local cQuery		:= ""              	
	Local cRegs			:= ""
	Local nX			:= 0
	Local nMin			:= 0
	Local nMax			:= 0
#EndIf
Do Case
Case cIdent == 'CTT' 
	aArqs[1][1] := "CT3"
	aArqs[1][2] := "3"
	aArqs[1][3] := (DTOS(dData)+cCodigo+cMoeda+cTpSald)
	aArqs[2][1] := "CTU"
	aArqs[2][2] := "3"
	aArqs[2][3] := ("CTT"+cTpSald+cMoeda+DTOS(dData)+cCodigo)
	aArqs[3][1] := "CTV"
	aArqs[3][2] := "4"
	aArqs[3][3] := ("S"+cTpSald+cMoeda+DTOS(dData)+cCodigo)
	aArqs[4][1] := "CTW"
	aArqs[4][2] := "4"
	aArqs[4][3] := ("S"+cTpSald+cMoeda+DTOS(dData)+cCodigo)                    
	aArqs[5][1] := "CTY"
	aArqs[5][2] := "4"
	aArqs[5][3] := ("S"+cTpSald+cMoeda+DTOS(dData)+cCodigo)		
Case cIdent == 'CTD'
	aArqs[1][1] := "CT4"
	aArqs[1][2] := "3"
	aArqs[1][3] := (DTOS(dData)+cCodigo+cMoeda+cTpSald)
	aArqs[2][1] := "CTU"
	aArqs[2][2] := "3"
	aArqs[2][3] := ("CTD"+cTpSald+cMoeda+DTOS(dData)+cCodigo)
	aArqs[3][1] := "CTV"
	aArqs[3][2] := "3"
	aArqs[3][3] := ("S"+cTpSald+cMoeda+DTOS(dData)+cCodigo)
	aArqs[4][1] := "CTX"
	aArqs[4][2] := "3"
	aArqs[4][3] := ("S"+cTpSald+cMoeda+DTOS(dData)+cCodigo)   
	aArqs[5][1] := "CTY"
	aArqs[5][2] := "3"
	aArqs[5][3] := ("S"+cTpSald+cMoeda+DTOS(dData)+cCodigo)		
Case cIdent == 'CTH'                                          
	aArqs[1][1] := "CTI"
	aArqs[1][2] := "3"
	aArqs[1][3] := (DTOS(dData)+cCodigo+cMoeda+cTpSald)
	aArqs[2][1] := "CTU"
	aArqs[2][2] := "3"
	aArqs[2][3] := ("CTH"+cTpSald+cMoeda+DTOS(dData)+cCodigo)
	aArqs[3][1] := "CTW"
	aArqs[3][2] := "3"
	aArqs[3][3] := ("S"+cTpSald+cMoeda+DTOS(dData)+cCodigo)
	aArqs[4][1] := "CTX"
	aArqs[4][2] := "4"
	aArqs[4][3] := ("S"+cTpSald+cMoeda+DTOS(dData)+cCodigo)   
	aArqs[5][1] := "CTY"
	aArqs[5][2] := "2"
	aArqs[5][3] := ("S"+cTpSald+cMoeda+DTOS(dData)+cCodigo)	
EndCase


#IfDEF TOP

	If TcSrvType() != "AS/400"		
	   
		For nArqs	:= 1 to Len(aArqs)
		
			cAlias		:=	aArqs[nArqs][1]   
			cCond		:=	cAlias+"_FILIAL = '"+xFilial(cAlias)+"' AND "
			cCond		+=	cAlias+"_DATA >= '"+DTOS(dData)+"' AND "			
			cCond		+=	cAlias+"_TPSALD = '"+cTpSald+"' AND "
			cCond		+=	cAlias+"_MOEDA = '"+cMoeda+"' AND "							
		
			Do Case
			Case cIdent	== "CTT"
				If cAlias $ "CT3/CTV/CTY" 
					cCond	+=	cAlias+"_CUSTO = '"+cCodigo+"' AND "				
				ElseIf cAlias == "CTU"
					cCond	+=	cAlias+"_CODIGO = '"+cCodigo+"' AND "
					cCond	+=	cAlias+"_IDENT = 'CTT' AND "				
				EndIf
			Case cIdent	== "CTD"			
				If cAlias	$ "CT4/CTV/CTX/CTY"
					cCond	+=	cAlias+"_ITEM = '"+cCodigo+"' AND "						
				ElseIf cAlias == "CTU"
					cCond	+=	cAlias+"_CODIGO = '"+cCodigo+"' AND "
					cCond	+=	cAlias+"_IDENT = 'CTD' AND "				
				EndIf				
			Case cIdent	== "CTH"                        
				If 	cAlias $ "CTI/CTW/CTX/CTY"
					cCond	+=	cAlias+"_CLVL = '"+cCodigo+"' AND "										
				ElseIf cAlias == "CTU"
					cCond	+=	cAlias+"_CODIGO = '"+cCodigo+"' AND "
					cCond	+=	cAlias+"_IDENT = 'CTH' AND "											
				EndIf
			EndCase

			cRegs 		:= "cRegs"				                       		
			cQuery 		:= "SELECT MIN(R_E_C_N_O_) MINRECNO,"
			cQuery 		+= "       MAX(R_E_C_N_O_) MAXRECNO "
			cQuery 		+= " FROM "+ RetSqlName(cAlias) + " "
			cQuery 		+= " WHERE "
			cQuery		+= cCond		
			cQuery		+= " D_E_L_E_T_ = ' '"
			cQuery		+= " ORDER BY MINRECNO "
			
			//RETIRADO PARA PERFORMANCE - ANSI NAO HA NECESSIDADE DE PASSAR PELA CHANGEQUERY
			If ! ( Alltrim(Upper(TCGetDB())) $ "MSSQL|MSSQL7|ORACLE|INFORMIX" )
				cQuery := ChangeQuery(cQuery)
			EndIf
						
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cRegs,.T.,.F.)
			
			dbSelectArea(cAlias)
			
			nMax := cRegs->MAXRECNO
			nMin := cRegs->MINRECNO
		
			cQuery 	:= "UPDATE "
			cQuery 	+= RetSqlName(cAlias)
			cQuery 	+= " SET "
			cQuery 	+= cAlias + "_SLCOMP = 'N' "
			cQuery  += "WHERE "
			cQuery	+= cCond
			cQuery	+= "D_E_L_E_T_<>'*' AND " 
			
			If nMin > 0 .and. nMax > 0 
				//Executa a string de execucao no banco para os proximos 16384 registro a fim de nao estourar o log do SGBD
				For nX := nMin To nMax STEP 16384
					cChave := " R_E_C_N_O_>="+Str(nX,10,0)
					If nX+16384 < nMax
						cChave += " AND R_E_C_N_O_<="+Str(nX+16384,10,0)+""
					Else
						cChave += " AND R_E_C_N_O_<="+Str(nMax,10,0)+""
					EndIf				
					BEGIN TRANSACTION
					TcSqlExec(cQuery+cChave)
					END TRANSACTION
				Next nX
			EndIf
			If ( Select ( "cRegs" ) <> 0 )
				dbSelectArea( "cRegs" )
				dbCloseArea()
			EndIf

    	Next
	Else	
#EndIf	

	For nArqs := 1 to len(aArqs)
		cAlias		:=	aArqs[nArqs][1]   	
		nOrder		:=	Val(aArqs[nArqs][2])                   
		cChave		:= aArqs[nArqs][3]
		
		Do Case
		Case cIdent	== "CTT"
			If cAlias $ "CT3/CTV/CTY" 
				bCond		:= {||(&(cAlias+"->"+cAlias+"_CUSTO") == cCodigo )}
			ElseIf cAlias == "CTU"	
				bCond		:= {||(CTU->CTU_CODIGO == cCodigo .And. CTU->CTU_IDENT == 'CTT')}
			EndIf
		Case cIdent	== "CTD"			
			If cAlias	$ "CT4/CTV/CTX/CTY"
				bCond	:= {||(&(cAlias+"->"+cAlias+"_ITEM") == cCodigo )}
			ElseIf cAlias == "CTU"
				bCond	:= {||(CTU->CTU_CODIGO == cCodigo .And. CTU->CTU_IDENT == 'CTD')}
			EndIf				
		Case cIdent	== "CTH"                        
			If 	cAlias $ "CTI/CTW/CTX/CTY"
				bCond	:= {||(&(cAlias+"->"+cAlias+"_CLVL") == cCodigo )}
			ElseIf cAlias == "CTU"
				bCond	:=	 {||(CTU->CTU_CODIGO == cCodigo .And. CTU->CTU_IDENT == 'CTH')}
			EndIf
		EndCase
		
		dbSelectArea(cAlias)
		dbSetOrder(nOrder)
		cFilAlias := xFilial(cAlias)
		MsSeek(cFilAlias+cChave)
		cCpoFil 	:= cAlias+"->"+cAlias+"_FILIAL"
		cCpoData	:= cAlias+"->"+cAlias+"_DATA"
		cCpoMoeda	:= cAlias+"->"+cAlias+"_MOEDA"
		cCpoTpSald	:= cAlias+"->"+cAlias+"_TPSALD"
		cCpoFlg 	:= cAlias+"->"+cAlias+"_SLCOMP"
		While !Eof() .And.  &(cCpoFil)== cFilAlias .And. ;
			&(cCpoData) >= dData .And. ;
			&(cCpoMoeda) == cMoeda .And. ;
			&(cCpoTpSald) == cTpSald .And. Eval(bCond)
			If &(cCpoFlg) == "S"
				Reclock(cAlias,.F.)
				&(cCpoFlg) := "N"
			    MsUnlock()
			EndIf
			dbSkip()
		End
    Next

#IfDef TOP
	EndIf	
#EndIf

RestArea(aSaveArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbGrvHCP ºAutor  ³Marcos R. Pires     º Data ³  05/09/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gravação do Histórico na Capa do Lote na alteração         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGACTB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CtbGrvHCP(dData,cLote,cSubLote,cDoc,cMoeda,cHistLote)
Local aSaveArea	:= GetArea()
Local aSaveCTC	:= CTC->(GetArea())

DbSelectArea("CTC")
DbSetOrder(1)
If DbSeek(xFilial("CTC")+dtos(dData)+cLote+cSubLote+cDoc+cMoeda)
	RecLock( "CTC", .F. )
	CTC->CTC_DOCHIS := cHistLote
	MsUnlock()	
EndIf

RestArea(aSaveCTC)
RestArea(aSaveArea)

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBA102   ºAutor  ³Microsiga           º Data ³  08/11/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³   Exclui as linhas que ficaram no TRW na alteracao de      º±±
±±º          ³lancamentos por procedures                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ctb_TRW_(nOpC, _lCTB153, _lCTB150, cFil, cDataLanc, cLote, cSubLote, cDoc, cFilOri, cEmpOri, cLinha )
Local lMudaTRT      := SuperGetMV("MV_MUDATRT",.F.,.F.)
Local cTableTRW     := If(lMudaTRT, "TRW"+SM0->M0_CODIGO+"0"+"_SP", "TRW"+SM0->M0_CODIGO+"0")
/* Excluir as linhas não alteradas do TRW  COM OU SEM Job de atualização de saldos */
If  _lCTB153 .and. _lCTB150 .and. nOpc == 4

	cDropTRW := " Delete from "+cTableTRW
	cDropTRW += " Where CT2_FILIAL = '"+cFil+"'"
	cDropTRW += "   and CT2_DATA   = '"+cDataLanc+"'"
	cDropTRW += "   and CT2_LOTE   = '"+cLote+"'"
	cDropTRW += "   and CT2_SBLOTE = '"+cSubLote+"'"
	cDropTRW += "   and CT2_DOC    = '"+cDoc+"'"
	cDropTRW += "   and CT2_FILORI = '"+cFilOri+"'"
	cDropTRW += "   and CT2_EMPORI = '"+cEmpOri+"'"
	cDropTRW += "   and CT2_LINHA  = '"+cLinha+"'"
	cDropTRW += "   and D_E_L_E_T_ = ' '" 

	If TcSqlExec(cDropTRW) <> 0
		UserException("Erro na exclusao de linha do TRW " + CRLF + "Efetuar o Reprocessamento dos saldos"+ CRLF + TCSqlError() )
	EndIf
EndIf
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ctb101_TRWºAutor  ³Microsiga           º Data ³  08/11/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³   Exclui as linhas que ficaram no TRW na exclusao de lanca-º±±
±±º          ³mentos por procedures/job_ctb_sal                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ctb101_TRW(nOpC, _lCTB153, _lCTB150, cFil, cDataLanc, cLote, cSubLote, cDoc, cFilOri, cEmpOri, cLinha )
Local lMudaTRT      := SuperGetMV("MV_MUDATRT",.F.,.T.)
Local cTableTRW     := If(lMudaTRT, "TRW"+SM0->M0_CODIGO+"0"+"_SP", "TRW"+SM0->M0_CODIGO+"0")

If _lCTB153 .and. _lCTB150 .and. (nOpc == 5 .or. nOpc == 4)
	cDropTRW := " Delete from "+cTableTRW
	cDropTRW += " Where CT2_FILIAL = '"+cFil+"'"
	cDropTRW += "   and CT2_DATA   = '"+cDataLanc+"'"
	cDropTRW += "   and CT2_LOTE   = '"+cLote+"'"
	cDropTRW += "   and CT2_SBLOTE = '"+cSubLote+"'"
	cDropTRW += "   and CT2_DOC    = '"+cDoc+"'"
	cDropTRW += "   and CT2_FILORI = '"+cFilOri+"'"
	cDropTRW += "   and CT2_EMPORI = '"+cEmpOri+"'"
	cDropTRW += "   and CT2_LINHA != '"+cLinha+"'"
	cDropTRW += "   and D_E_L_E_T_ = ' '" 

	If TcSqlExec(cDropTRW) <> 0
		UserException("Erro na exclusao de linha do TRW " + CRLF + "Efetuar o Reprocessamento dos saldos"+ CRLF + TCSqlError() )
	EndIf
EndIf
Return()

//---------------------------------------------------------------------------------
/*/{Protheus.doc} CtbGrvCQB
Grava/Altera/Exclui os lançamentos na tabela CQB em que a moeda do fato é diferente
da moeda forte (01). Dados utilizados no cálculo da variação cambial (CTBA382).

@author Totvs
@since 18/11/2014
@version P11 R8

@param nTipoMov	,Numerico	,Indica o tipo de movimento (1=Debito,2=Credito)
@param cOperacao	,Caractere	,Indica a operação no saldo (+=Soma,-=Subtrai)
@param dData		,Data		,Data do lançamento
@param cMoeda		,Caractere	,Moeda do lançamento (moeda estrangeira)
@param nVal		,Numérico	,Valor do lançamento
@param cConta		,Caractere	,Conta contábil
@param cCCusto		,Caractere	,Centro de Custo
@param cItem		,Caractere	,Item Contábil
@param cCLVL		,Caractere	,Classe de Valor
@param cEnt05		,Caractere	,Entidade 05
@param cEnt06		,Caractere	,Entidade 06
@param cEnt07		,Caractere	,Entidade 07
@param cEnt08		,Caractere	,Entidade 08
@param cEnt09		,Caractere	,Entidade 09

@return Nil
/*/
//-----------------------------------------------------------------------------------
Function GravaCQB(nTipoMov,cOperacao,dData,cMoeda,nCotMoeda,nVal,cConta,cCCusto,cItem,cCLVL,aEntidAdc)
Local aArea		:= GetArea()
Local lIncluiCQB	:= .F.
Local lAlteraCQB	:= .F.
Local lExcluiCQB	:= .F.
Local cAliasQry	:= GetNextAlias()
Local cEnt05		:= CriaVar("CQB_ENT05",.F.)
Local cEnt06		:= CriaVar("CQB_ENT06",.F.)
Local cEnt07		:= CriaVar("CQB_ENT07",.F.)
Local cEnt08		:= CriaVar("CQB_ENT08",.F.)
Local cEnt09		:= CriaVar("CQB_ENT09",.F.)
Local nX			:= 0

Default nTipoMov	:= 0
Default cOperacao	:= ""
Default dData		:= CriaVar("CQB_DATA",.F.)
Default cMoeda		:= CriaVar("CQB_MOEDA",.F.)
Default nCotMoeda	:= 0
Default nVal		:= 0
Default cConta		:= CriaVar("CQB_CONTA",.F.)
Default cCCusto		:= CriaVar("CQB_CCUSTO",.F.)
Default cItem		:= CriaVar("CQB_ITEM",.F.)
Default cCLVL		:= CriaVar("CQB_CLVL",.F.)
Default aEntidAdc	:= {}

//Alimenta as variveis das entidades adicionais 
//Nao inseri uma atribuição dinamica pois a macro execução está falhando
For nX := 1 To Len(aEntidAdc)
	If nX == 1
		cEnt05 := aEntidAdc[nX][nTipoMov]
	ElseIf nX == 2
		cEnt06 := aEntidAdc[nX][nTipoMov]
	ElseIf nX == 3
		cEnt07 := aEntidAdc[nX][nTipoMov]
	ElseIf nX == 4
		cEnt08 := aEntidAdc[nX][nTipoMov]
	ElseIf nX == 5
		cEnt09 := aEntidAdc[nX][nTipoMov]
	EndIf
Next nX

//-------------------------------
// Verifica se o registro existe
//-------------------------------
BeginSQL Alias cAliasQry

SELECT
	CQB.R_E_C_N_O_
FROM
	%Table:CQB% CQB
WHERE
	CQB_FILIAL			= %XFilial:CQB%
	AND CQB_DATA		= %Exp:dData%
	AND CQB_MOEDA		= %Exp:cMoeda%
	AND CQB_CONTA		= %Exp:cConta%
	AND CQB_CCUSTO	= %Exp:cCCusto%
	AND CQB_ITEM		= %Exp:cItem%
	AND CQB_CLVL		= %Exp:cCLVL%
	AND CQB_ENT05		= %Exp:cEnt05%
	AND CQB_ENT06		= %Exp:cEnt06%
	AND CQB_ENT07		= %Exp:cEnt07%
	AND CQB_ENT08		= %Exp:cEnt08%
	AND CQB_ENT09		= %Exp:cEnt09%
	AND CQB_COTMOE	= %Exp:nCotMoeda%
	AND CQB.%NotDel%

EndSQL

If (cAliasQry)->(!Eof())

	DbSelectArea("CQB")
	CQB->(DbSetOrder(1))
	CQB->(DbGoTo((cAliasQry)->R_E_C_N_O_))

	//------------------------------------
	// Alteracao de registro
	// Aumentou o valor do saldo na data
	//------------------------------------
	If cOperacao == "+"
		lAlteraCQB := .T.

	//---------------------------------------------------------------
	// Alteração/Exclusão do registro de acordo com o saldo restante
	//---------------------------------------------------------------
	ElseIf cOperacao == "-"
		If nTipoMov == 1 //Debito
			If (CQB->CQB_DEBITO - nVal) == 0
				lExcluiCQB := .T.
			Else
				lAlteraCQB := .T.
			EndIf
		ElseIf nTipoMov == 2 //Credito
			If (CQB->CQB_CREDIT - nVal) == 0
				lExcluiCQB := .T.
			Else
				lAlteraCQB := .T.
			EndIf
		EndIf
	EndIf

//-------------------------------------------------------------
// Caso nao exista e seja inclusao/alteracao inclui o registro
//-------------------------------------------------------------
ElseIf cOperacao == "+"
	lIncluiCQB := .T.
EndIf

//-----------------------
// Atualiza a tabela CQB
//-----------------------
Do Case
	//-----------
	// Alteracao
	//-----------
	Case lAlteraCQB
		RecLock("CQB",.F.)
		If nTipoMov == 1 //Debito
			If cOperacao == "-"
				CQB->CQB_DEBITO := CQB->CQB_DEBITO - nVal
			ElseIf cOperacao == "+"
				CQB->CQB_DEBITO := CQB->CQB_DEBITO + nVal
			EndIf
		ElseIf nTipoMov == 2 //Credito
			If cOperacao == "-"
				CQB->CQB_CREDIT := CQB->CQB_CREDIT - nVal
			ElseIf cOperacao == "+"
				CQB->CQB_CREDIT := CQB->CQB_CREDIT + nVal
			EndIf
		EndIf
		CQB->(MsUnlock())

	//-----------
	// Exclusao
	//-----------
	Case lExcluiCQB
		RecLock("CQB",.F.)
		CQB->(DBDelete())
		CQB->(MsUnlock())

	//-----------
	// Inclusao
	//-----------
	Case lIncluiCQB
		RecLock("CQB",.T.)
		CQB->CQB_FILIAL	:= XFilial("CQB")
		CQB->CQB_IDSLD	:= FWUUIDV4()
		CQB->CQB_DATA	:= dData
		CQB->CQB_MOEDA	:= cMoeda
		If nTipoMov == 1 //Debito
			CQB->CQB_DEBITO := nVal
		ElseIf nTipoMov == 2 //Credito
			CQB->CQB_CREDIT := nVal
		EndIf
		CQB->CQB_CONTA	:= cConta
		CQB->CQB_CCUSTO	:= cCCusto
		CQB->CQB_ITEM	:= cItem
		CQB->CQB_CLVL	:= cCLVL
		CQB->CQB_ENT05	:= cEnt05
		CQB->CQB_ENT06	:= cEnt06
		CQB->CQB_ENT07	:= cEnt07
		CQB->CQB_ENT08	:= cEnt08
		CQB->CQB_ENT09	:= cEnt09
		CQB->CQB_COTMOE	:= nCotMoeda
		CQB->(MsUnlock())
EndCase

RestArea(aArea)

Return Nil

//---------------------------------------------------------------------------------
/*/{Protheus.doc} VldAltCQB
Funcao para indicar se houve alteracao nos dados que a CQB considera para composicao
do saldo

@author Totvs
@since 26/11/2014
@version P11 R8

/*/
//---------------------------------------------------------------------------------
Function VldAltCQB(	nOpc,;
						cDebito	,cCredito		,cCustoDeb		,cCustoCrd		,cItemDeb	,cItemCrd	,cClVlDeb	,cClVlCrd	,aEntid,;
						cDebitoAnt	,cCreditoAnt	,cCustoDAnt	,cCustoCAnt	,cItemDAnt	,cItemCAnt	,cCLVLDAnt	,cCLVLCAnt	,aEntidAnt,;
						nValor,nValAnt,;
						cMoFatDB,cMoAnFatDB,;
						cMoFatCR,cMoAnFatCR)
Local lRet	:= .F.
Local nX	:= 0

If nOpc == 4
	If cDebito+cCustoDeb+cItemDeb+cClVlDeb <> cDebitoAnt+cCustoDAnt+cItemDAnt+cCLVLDAnt
		lRet := .T.
	ElseIf cCredito+cCustoCrd+cItemCrd+cClVlCrd <> cCreditoAnt+cCustoCAnt+cItemCAnt+cCLVLCAnt
		lRet := .T.
	ElseIf nValor <> nValAnt
		lRet := .T.
	ElseIf cMoFatDB <> cMoAnFatDB
		lRet := .T.
	ElseIf cMoFatCR <> cMoAnFatCR
		lRet := .T.
	EndIf

	//---------------------------------------------------
	// Avalia se as entidades adicionais foram alteradas
	//---------------------------------------------------
	If lRet == .F.
		For nX := 1 To Len(aEntid)
			If aEntid[nX,1] <> aEntidAnt[nX,1] .Or. aEntid[nX,2] <> aEntidAnt[nX,2]
				lRet := .T.
				Exit
			EndIf
		Next nX
	EndIf
Else
	lRet	:= .T.
EndIf

Return lRet

//---------------------------------------------------------------------------------
/*/{Protheus.doc} CtbQLHis
Contagem de linhas do historico digitado para gravacao do tipo 4 - cont. historico
@author Totvs
@since 11/04/2016
@version P11 

/*/
//---------------------------------------------------------------------------------

Function CtbQLHis(cTexto,nTamHist,nPasso)
Default nPasso := 1
Return( CtbQLinHis(cTexto,nTamHist, @nPasso) )
