#INCLUDE "plsxmov.ch"
#include "PROTHEUS.CH"
#include "PLSMGER.CH"
#include "PLSMCCR.CH"
#INCLUDE 'APWEBEX.CH'

#define __cTextoAll STR0001 		//"*** Todos ***"
#define __aCdCri065 {"934",STR0058}//"Time out.Operadora fora do Ar."
#define __aCdCri092 {"058",STR0051}//"Esta empresa nao pode emitir guias via POS."
#define __aCdCri096 {"060",STR0052}//"Operadora do usuario bloqueada para atendimento em intercambio."
#define __aCdCri103 {"911",STR0053}//"Operadora nao esta On-Line -> "
#define __aCdCri104 {"912",STR0054}//"Rede de atendimento de Alto Custo"
#define __aCdCri105 {"913",STR0055}//"Procedimento na cadastrado na tabela MAT/MED"
#define __aCdCri106 {"907",STR0056}//"Data de atendimento informada na transacao de internacao (On-Line)"
#define __aCdCri108 {"908",STR0057}//"Base de dados nao esta preparada para transacao On-Line"
#define __aCdCri116 {"550",STR0095} //"Nao foi possivel localizar o nivel de cobranca."
#define __aCdCri141 {"079",STR0061}//"Item da liberaГЦo nЦo solicitado"
#define __aCdCri142 {"080",STR0062}//"Lote de Guia jА importado"
#define __aCdCri143 {"081",STR0064}//"LiberaГЦo nЦo encontrada"
#define __aCdCri144 {"082",STR0065}//"Item da liberaГЦo jА executado"
#define __aCdCri145 {"083",STR0066}//"Item com quantidade maior que a solicitada"
#define __aCdCri147 {"555",STR0068}//"Hash informado no nome do arquivo diferente do contido no arquivo"
#define __aCdCri148 {"556",STR0069}//"Hash invalido na validaГЦo do arquivo"
#define __aCdCri152 {"560",STR0070}//"InternaГЦo com data de alta"
#define __aCdCri153 {"561",STR0071}//"Incompatibilidade de informaГЦo entre (Tipo de faturamento e data de alta)"
#define __aCdCri154 {"562",STR0072}//"HonorАrio prestador nЦo importador"
#define __aCdCri155 {"563",STR0073}//"Equipe informada no resumo de intrnaГЦo para guia com honorАrio prestador"
#define __aCdCri158 {"087",STR0074}//"Bloqueio de pagamento e cobranГa, evento nЦo Autorizado."
#define __aCdCri171 {"566",STR0085}//"Verificar informacao do Prestador,Operadora de Movimento e o Local"
#define __aCdCri172 {"098",STR0086}//"Obrigatorio a informacao do prestador executante para este tipo de guia"
#define __aCdCri173 {"099",STR0087}//"Guia jА processada com este de numero impresso"
#define __aCdCri197 {"09P",STR0092}//"Habilita checagem de regra para procedimentos incompatМveis!"
#define __aCdCri198 {"09Q",STR0093}//"Habilita checagem DE/PARA TUSS!"
#define __aCdCri199 {"09R",STR0096}//"NЦo foi possМvel criar usuАrio genИrico!"
#define __aCdCri091 {"057",STR0097}//"Usuario importado invalido. Deve ser alterado o usuario para o correto ou glosada a nota."
#define __aCdCri159 {"088",STR0075}//"Matricula nЦo existe ou invalida, criado usuАrio genИrico."
#define __aXMLCri23 {"X23",STR0098}//"Numero da senha de autorizacao enviada invalida"
#define __aCdCri099 {"063",STR0099}//"Participacao de servico informada invalida"
#define __aCdCri200 {"980",STR0100}//"Procedimento do tipo 'Pacote' em autorizaГЦo PTU On-line"
#define __aCdCri202 {"978",STR0101}//"Registro DS_OBSERVA informado, guia automaticamente enviada para Auditoria"
#define __aCdCri203 {"979",STR0102}//"Registro DS_OPME informado, serviГo nЦo existe na tabela de IntercБmbio Nacional"
#define __aCdCri107 {"910",STR0103}//"Processo de autorizacao On-Line (Cancelado)"
#define __aCdCri210 {"906",STR0104}//"MatrМcula intercБmbio invАlida, rever cadastro beneficiАrio"
#define __aCdCri228 {"986",STR0105}//"Erro na estrutura do arquivo PTU Online gerado."

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Abrangencia - "AREAABR"													 Ё
//Ё     1 = Nacional														 Ё
//Ё     2 = Regional A - Grupo de Estados									 Ё
//Ё     3 = Estadual														 Ё
//Ё     4 = Regional B - Grupo de Municipios							     Ё
//Ё     5 = Municipal														 Ё
//Ё Natureza Juridica da Contratacao - "NATJURI" 							 Ё
//Ё     2 = Fisica															 Ё
//Ё		3 = Empresarial                                                      Ё
//Ё     4 = Adesao															 Ё
//Ё     5 = Beneficente														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

STATIC nHoraBase
STATIC cHoraBase
STATIC lWLIO := ( GetNewPar("MV_PLCPXML",'0') == '1' ) .Or. ( GetNewPar("MV_PLCPWEB",'0') == '1' ) .Or. ( GetNewPar("MV_PLCPTON",'0') == '1' )
STATIC cCodMedGen 	:= AllTrim(GetNewPar("MV_PLMEDPT",""))
STATIC cCodMatGen 	:= AllTrim(GetNewPar("MV_PLMATPT",""))
STATIC cCodTaxGen 	:= AllTrim(GetNewPar("MV_PLTAXPT",""))
STATIC cCodOpmGen 	:= AllTrim(GetNewPar("MV_PLOPMPT",""))
STATIC cCodProGen 	:= AllTrim(GetNewPar("MV_PLPSPXM","99999994"))

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSXAUTP Ё Autor Ё Tulio Cesar           Ё Data Ё 15.09.03 Ё╠╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Tratamento para executar autorizacao via POS, Web, etc...  Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSXAUTP(aDados,aItens)

LOCAL lImpXml   	:= PLSRETDAD( aDados,"IMPXML",.f. )
LOCAL lImpTxt   	:= PLSRETDAD( aDados,"IMPTXT",.f. )
LOCAL cTipoGrv		:= PLSRETDAD( aDados,"TPGRV","1" )
LOCAL cNil 			:= Eval( { || Iif( lWLIO, PLSWLIO(aDados,aItens), NIL ) } )
LOCAL cNil2			:= Eval( { || PLXMVPR(@aDados,@aItens,lImpXml,cTipoGrv,lImpTxt) } )

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Define variaveis da rotina...
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
LOCAL _nInd			:= 0
LOCAL nFor3			:= 0
LOCAL nPosRet		:= 0
LOCAL nN          := 0
LOCAL nH			:= 0
LOCAL nFor			:= 0
LOCAL nFor2			:= 0
LOCAL nPos			:= 0
LOCAL nY			:= 0
LOCAL nX			:= 0
LOCAL nI			:= 0
LOCAL nLimCH		:= 0
LOCAL nRecBEALIB	:= 0
LOCAL nOrdBEATRB	:= 0
LOCAL nRecBEATRB	:= 0
LOCAL nQtdSol		:= 0
LOCAL nQtdIte       := 0
LOCAL nOrdBA0		:= 0
LOCAL nRecBA0		:= 0
LOCAL nSize			:= 0
LOCAL nVlrApr 	  	:= 0
LOCAL nVlrTPF     	:= 0
LOCAL nVAprTot		:= 0
LOCAL nQtdDiAut   	:= 0
LOCAL nQtdDiNeg   	:= 0
LOCAL nLastPos   	:= 0
LOCAL nPerVia 		:= 0
LOCAL nQtdSaldo     := 0
LOCAL nPosCodPad	:= 0
LOCAL nPosCodPro	:= 0
LOCAL nPosQtdPro	:= 0
LOCAL nRecBAU		:= 0
LOCAL nRecBE2		:= 0
LOCAL nPoX 			:= 1
LOCAL nRecBeaIni  	:= BEA->( Recno() )
LOCAL cEstCr		:= ""
LOCAL cNumCr		:= ""
LOCAL cDesOPM		:= ""
LOCAL cSigla		:= ""
LOCAL cMatUsa		:= ""
LOCAL cAno			:= ""
LOCAL cMes			:= ""
LOCAL cSeqMov		:= ""
LOCAL cCodPad		:= ""
LOCAL cCodPro		:= ""
LOCAL cCodGloSis	:= ""
LOCAL cDesGloSis	:= ""
LOCAL cHoraPro		:= ""
LOCAL cAlias		:= "BEA"
LOCAL cSQL			:= ""
LOCAL cPROCCI 		:= "0"
LOCAL cVia    		:= ""
LOCAL cRegAte     	:= ""
LOCAL cNivAut     	:= ""
LOCAL cChvAut     	:= ""
LOCAL cNivNeg     	:= ""
LOCAL cDente  		:= ""
LOCAL cFace   		:= ""
LOCAL cOpeOri     	:= PlsIntPad()
LOCAL cNomUsrIE   	:= ""
LOCAL cRetCriMv   	:= ""
LOCAL cSomInt     	:= ""
LOCAL cMsgClient  	:= ""
LOCAL cSenhaOpe   	:= ""
LOCAL cDesCri145 	:= ""
LOCAL cDesCri144 	:= ""
LOCAL cDesCri141 	:= ""
LOCAL cTpLibToAut	:= ""
LOCAL cGuiaOri 		:= ""
LOCAL cMsg			:= ""
LOCAL cHorIni		:= ""
LOCAL cHorFim		:= ""
LOCAL cCodCri		:= ""
LOCAL cDesLoc		:= ""
LOCAL cDesLocPro	:= ""
LOCAL cLocal		:= ""
LOCAL cAutRet		:= ""
LOCAL cNumGuiH		:= ""
LOCAL cLocalExec  	:= "1"
LOCAL cAuditoria  	:= "0"
LOCAL cLibEsp     	:= "0"
LOCAL cRetGui  	  	:= "0"
LOCAL cOperad		:= PLSRtCdUsr()
LOCAL dDPrAH		:= CtoD("")
LOCAL cFilBCT     	:= xFilial("BCT")
LOCAL cCodProCon  	:= Subs(GetNewPar("MV_PLSCDCO",""),3,16)
LOCAL cMVPLSRDAG 	:= GetNewPar("MV_PLSRDAG","999999")
LOCAL cVersao 		:= "13/08/2013 - 035"
LOCAL bBlockXml   	:= NIL
LOCAL cSenBSN       := ""
LOCAL lTrtExe		:= .F.
LOCAL lTrtCCl		:= .F.
LOCAL lNCir			:= .F.
LOCAL lConsulta		:= .F.
LOCAL lRetExe		:= .T.
LOCAL lOPMM			:= .F.
LOCAL lLogTro		:= .T.
LOCAL lTrtUsr     	:= .T.
LOCAL lContinua   	:= .T.
LOCAL lOnline  	  	:= .F.
LOCAL lIncUso 	  	:= .F.
LOCAL lAprovLib   	:= .F.
LOCAL lMatMed	  	:= .F.
LOCAL lFindRes		:= .F.
LOCAL lUsuGer		:= .F.
LOCAL lMatGer 		:= .F.
LOCAL lCirurgico    := .T.
LOCAL lOnTLine		:= .F.
LOCAL lAto			:= .F.
LOCAL lSaldo        := .F.
LOCAL lCriMatInv    := .F.
LOCAL aTrb			:= {}
LOCAL aRetFun		:= {}
LOCAL aValor	  	:= {}
LOCAL aRdas		  	:= {}
LOCAL aCriticas   	:= {}
LOCAL aRetorno    	:= {}
LOCAL aRetHon		:= {}
LOCAL aHeader     	:= {}
LOCAL aCols       	:= {}
LOCAL aVetTrab    	:= {}
LOCAL aDadCAB     	:= {}
LOCAL aDadBEA     	:= {}
LOCAL aDadBE4     	:= {}
LOCAL aArea		  	:= {}
LOCAL aEventosAut 	:= {}
LOCAL aEventosNeg 	:= {}
LOCAL aSlvAut		:= {}
LOCAL aRet		  	:= {}
LOCAL aHeaderLib  	:= {}
LOCAL aVetTrabLib 	:= {}
LOCAL aColsLib	  	:= {}
LOCAL aDadIte	  	:= {}
LOCAL aRetPri     	:= {}
LOCAL aDadCri     	:= {}
LOCAL aCabCri     	:= {}
LOCAL aTrbCri     	:= {}
LOCAL aRetExe		:= {}
LOCAL aMatOPMM		:= {}
LOCAL aAutItens  	:= {}
LOCAL aItensLOri 	:= {}
LOCAL aDadUsr       := {}
LOCAL aMatTroca		:= {}
LOCAL aTpPIte		:= {}
LOCAL aMatInf		:= {}
LOCAL aRetLib		:= {}
LOCAL aIndDelCols	:= {}
LOCAL aCloneCols	:= {}
LOCAL ACABDF 		:= {}
LOCAL ADADDF 		:= {}
LOCAL ATRBDF 		:= {}
LOCAL aRetOpe		:= {}
LOCAL aRetPerInt	:= {}
LOCAL aRetPto       := {}
LOCAL aDadRda		:= {}
LOCAL aRdaProf		:= {}
LOCAL aMatBd6		:= {}
LOCAL aDaSenPro		:= {}
LOCAL aRetTuss		:= {}
LOCAL aRetAbr	  	:= {"",""}
LOCAL aRetTrE	  	:= {.T.}
LOCAL aRetTrS	  	:= {.T.}
LOCAL aMatAlias   	:= {"BEA","BE2","BEG"}
LOCAL aRetPECab     := {}
LOCAL aHeaderB4B	:= {} 
LOCAL aColsB4B		:= {} 
LOCAL aAuxB4B		:= {} 
LOCAL aTpPart   	:= {} 
LOCAL nI1		 	:= 0 
LOCAL nI2		 	:= 0
LOCAL cNomExec   	:= ""
LOCAL cCodCbos		:= ""
LOCAL cGrauPar		:= ""
LOCAL aVetB4B		:= {}
LOCAL nPosSequen 	:= 0
LOCAL nPosOpemov 	:= 0
LOCAL nPosGraupa 	:= 0
LOCAL nPosSicons 	:= 0
LOCAL nPosNucons 	:= 0
LOCAL nPosUfcons 	:= 0
LOCAL nPosNomprf 	:= 0
LOCAL nPosCodCgc 	:= 0
LOCAL nPosCdpfpr 	:= 0
LOCAL nPosCodesp 	:= 0
Local nAut 			:= 0

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Vazio																	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL cTipSai    := PLSRETDAD( aDados,"TIPSAI","" )
LOCAL cHoraSol   := PLSRETDAD( aDados,"HORASOL","" )
LOCAL cCarSol    := PLSRETDAD( aDados,"CARSOL","" )
LOCAL cNumLib    := PLSRETDAD( aDados,"NUMLIB","" )
LOCAL cNumSol    := PLSRETDAD( aDados,"NUMSOL","" )
LOCAL cLotGui    := PLSRETDAD( aDados,"LOTGUI","" )
LOCAL cSeqTra    := PLSRETDAD( aDados,"SEQTRA","" )
LOCAL cPadCon	 := PLSRETDAD( aDados,"PADCON","" )
LOCAL cPadInt	 := PLSRETDAD( aDados,"PADINT",GetNewPar("MV_PLPADIN","01") )
LOCAL cMatric    := PLSRETDAD( aDados,"USUARIO","" )
LOCAL cOpeMov    := PLSRETDAD( aDados,"OPEMOV","" )
LOCAL cCidPri    := PLSRETDAD( aDados,"CIDPRI","" )
LOCAL cCodRda    := PLSRETDAD( aDados,"CODRDA","" )
LOCAL cRdaEdi    := PLSRETDAD( aDados,"RDAEDI","" )
LOCAL cNomEdi    := PLSRETDAD( aDados,"NOMEDI","" )
LOCAL cCodRdaPro := PLSRETDAD( aDados,"RDAPRO",cCodRda )
LOCAL cOpeSol    := PLSRETDAD( aDados,"OPESOL","" )
LOCAL cCDPFSO    := PLSRETDAD( aDados,"CDPFSO","" )
LOCAL cCodEsp    := PLSRETDAD( aDados,"CODESP","" )
LOCAL cNumImp    := PLSRETDAD( aDados,"NUMIMP","" )
LOCAL cCodLoc    := PLSRETDAD( aDados,"CODLOC","" )
LOCAL cCodLocPro := PLSRETDAD( aDados,"LOCPRO","" )
LOCAL cViaCartao := PLSRETDAD( aDados,"VIACAR","" )
LOCAL cTipoMat   := PLSRETDAD( aDados,"TIPOMAT","" )
LOCAL cCodPRFExe := PLSRETDAD( aDados,"CDPFEX","" )
LOCAL cCpfExe 	 := PLSRETDAD( aDados,"CPFEXE","" )
LOCAL cCnesExe 	 := PLSRETDAD( aDados,"CNESEXE","" )
LOCAL cOpeExe    := PLSRETDAD( aDados,"CDOPEX","" )
LOCAL cNomUsrCar := PLSRETDAD( aDados,"NOMUSR","" )
LOCAL cNrSeqTR   := PLSRETDAD( aDados,"NRTRAN","" )
LOCAL cTipPre    := PLSRETDAD( aDados,"TPPRES","" )
LOCAL cAreaAbr   := PLSRETDAD( aDados,"AREAABR","" )
LOCAL cNumAut    := PLSRETDAD( aDados,"NUMAUT","" )
LOCAL cNumPeg    := PLSRETDAD( aDados,"NUMPEG","" )
LOCAL cTipFat    := PLSRETDAD( aDados,"TIPFAT","" )
LOCAL cTipGui	 := PLSRETDAD( aDados,"TIPGUI","" )
LOCAL cTipInt    := PLSRETDAD( aDados,"TIPINT",GetNewPar("MV_PLTPINT","01") )
LOCAL cGrpInt 	 := PLSRETDAD( aDados,"TPEVEN","1" )
LOCAL cIndAci	 := PLSRETDAD( aDados,"INDACI","" )
LOCAL nQtNasV 	 := PLSRETDAD( aDados,"QTNASV",0 )
LOCAL nQtNasM	 := PLSRETDAD( aDados,"QTNASM",0 )
LOCAL nQtNasP	 := PLSRETDAD( aDados,"QTNASP",0 )
LOCAL nQtObtP	 := PLSRETDAD( aDados,"QTOBTP",0 )
LOCAL nQtObAR	 := PLSRETDAD( aDados,"QTOBAR",0 )
LOCAL cCidObt	 := PLSRETDAD( aDados,"CIDOBT","" )
LOCAL cNrdCob 	 := PLSRETDAD( aDados,"NRDCOB","" )
LOCAL cObtMul 	 := PLSRETDAD( aDados,"OBTMUL","" )
LOCAL cTipAlt 	 := PLSRETDAD( aDados,"TIPALT","" )
LOCAL cNrdCnv 	 := PLSRETDAD( aDados,"NRDCNV","" )
LOCAL cUndDoe    := PLSRETDAD( aDados,"UNDDOE","" )
LOCAL nTmpDoe    := PLSRETDAD( aDados,"TMPDOE",0 )
LOCAL cTipDoe    := PLSRETDAD( aDados,"TIPDOE","" )
LOCAL cTranOS    := PLSRETDAD( aDados,"TRANORDSERV","" )
LOCAL cOpeSolOS  := PLSRETDAD( aDados,"OPESOLOS","" )
LOCAL aUnMed     := PLSRETDAD( aDados,"AUNMED",{} )
LOCAL aTpParG    := PLSRETDAD( aDados,"ATPARG",{} )
LOCAL cTipo      := PLSRETDAD( aDados,"TIPO","1" )
LOCAL cCnpjSolT  := PLSRETDAD( aDados,"CGCSOLT","" )
LOCAL nValTot	 := PLSRETDAD( aDados,"VALTOT",0 )
LOCAL cIndCli    := PLSRETDAD( aDados,"INDCLI","" )
LOCAL cNumPre	 := PLSRETDAD( aDados,"NUMPRE","" )
LOCAL cArqImp	 := PLSRETDAD( aDados,"ARQIMP","" )
LOCAL cTipAdm  	:= PLSRETDAD( aDados,"TIPADM",Iif(cCarSol=="U",SubStr( GetNewPar("MV_PLSCDIU","4,5") ,1,1),GetNewPar("MV_PLSTPAD","CARSOL") ) )
LOCAL cRegint  	:= PLSRETDAD( aDados,"REGINT","" )
LOCAL cOpeInt   := PLSRETDAD( aDados,"OPEINT","" )
LOCAL cObsEvo   := PLSRETDAD( aDados,"OBSEVO","" )
LOCAL cNrOpe1100:= PLSRETDAD( aDados,"NRAOPE1100","" )  

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Logica
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
LOCAL lRegras    := PLSRETDAD( aDados,"CHKREG",.T. )
LOCAL lRegPagAto := PLSRETDAD( aDados,"LREGPAGATO",.T. )
LOCAL lReanaliza := PLSRETDAD( aDados,"LVALOR",.F. )
LOCAL lRetVPF    := PLSRETDAD( aDados,"LRETVPF",.F. )
LOCAL lIncAutIE  := PLSRETDAD( aDados,"INCAUTIE",.F. )
LOCAL lVeioComu  := PLSRETDAD( aDados,"LVEIOCOMU",.F. )
LOCAL lAudEmp    := PLSRETDAD( aDados,"AUDEMP",.F. )
LOCAL lForcAud   := PLSRETDAD( aDados,"FORCAUD",.F. )
LOCAL lFAudMOP   := PLSRETDAD( aDados,"FAUDMOP",.F. )
LOCAL lFAudAte   := PLSRETDAD( aDados,"FAUDATE",.F. )
LOCAL lPacAudi   := PLSRETDAD( aDados,"PACAUDI",.F.)
LOCAL lInter     := PLSRETDAD( aDados,"INTERN",.F. )
LOCAL lPtuOnline := PLSRETDAD( aDados,"PTUONLINE",.F.) //Recebendo uma Solicitacao PTU Online pelo PLSTRTPTUSCS2
LOCAL lEvolu     := PLSRETDAD( aDados,"EVOLU",.F. )
LOCAL lEvoSADT   := PLSRETDAD( aDados,"EVOSADT",.F. )
LOCAL lHonor     := PLSRETDAD( aDados,"HORIND",.F. )
LOCAL lResInt    := PLSRETDAD( aDados,"RESINT",.F. )
LOCAL lAutoCus   := PLSRETDAD( aDados,"ALTOCUS",.F. )
LOCAL lGerSenha  := PLSRETDAD( aDados,"GERSEN",.F. )
LOCAL lWeb 	   := PLSRETDAD( aDados,"RPC", ( PLSRETDAD( aDados,"TPGRV","1" ) == "2" ) )
LOCAL lNMudFase  := PLSRETDAD( aDados,"LNMUDF", ( GetNewPar("MV_PLMFSG",'1') == '0' )  )
LOCAL lUnimeds   := IiF( AllTrim( GETNEWPAR("MV_PLSUNI","1") )=="1", .T. , .F. )
LOCAL lIncNeg	   := NIL
LOCAL lLoadRda   := Iif( lImpXml .or. lImpTxt , IiF( AllTrim( GETNEWPAR("MV_PLSLDRD","0") )=="1",.T.,.F. ) , .F.)
LOCAL lPtuA1100  := PLSRETDAD( aDados,"PTUA1100",.F. )
LOCAL dDatPro    := PLSRETDAD( aDados,"DATPRO",CtoD("") )
LOCAL dDatNasUsr := PLSRETDAD( aDados,"DATNAS",CtoD("") )
LOCAL dDataSol   := PLSRETDAD( aDados,"DATASOL",CtoD("") )
LOCAL dDtAlta    := PLSRETDAD( aDados,"DTALTA",CtoD("") )
LOCAL cHrAlta    := PLSRETDAD( aDados,"HRALTA","" )
LOCAL dDtIniFat  := PLSRETDAD( aDados,"DTINIFAT",CtoD("") )
LOCAL cHrIniFat  := PLSRETDAD( aDados,"HRINIFAT","" )
LOCAL dDtFimFat  := PLSRETDAD( aDados,"DTFIMFAT",CtoD("") )
LOCAL cHrFimFat  := PLSRETDAD( aDados,"HRFIMFAT","" )
LOCAL cHora      := PLSRETDAD( aDados,"HORAPRO",StrTran(Time(),":","") )
LOCAL cMsg01     := PLSRETDAD( aDados,"MSG01","" )
LOCAL cMsg02	 := PLSRETDAD( aDados,"MSG02","" )
LOCAL cMsg03	 := PLSRETDAD( aDados,"MSG03","" )
LOCAL cTipoAte   := Iif(!empty(PLSRETDAD( aDados,"TIPATE","" )),StrZero( Val( PLSRETDAD( aDados,"TIPATE","" ) ),2 ),PLSRETDAD( aDados,"TIPATE","" ))
LOCAL cOrigem    := PLSRETDAD( aDados,"ORIGEM","1" )
LOCAL cCodLDP   	:= PLSRETDAD( aDados,"CODLDP",If(PLSOBRPRDA(cCodRda),iif(lImpTxt,PLSRETLDP(3),PLSRETLDP(9)),GetNewPar("MV_PLSPEGE","0000")) )
LOCAL cOriMov 	 := Iif( cTipo = "3", "2","1" )
LOCAL lSolicit	 := (cOrigem == "2")	//indica se eh solicitacao, na solicitacao nao valoriza a guia
LOCAL cCodEspPro := cCodEsp
LOCAL lRdaProf	 := ( cCodRda <> cCodRdaPro )
LOCAL lForBlo    := PLSRETDAD( aDados,"FORBLO",.F. )
LOCAL aTipPart   := PLSRETDAD( aDados,"TIPPAR",If(FindFunction('PlRConTPA'),PlRConTPA(),{}) )
LOCAL aCodProcs  := {}
LOCAL cEmgest 	 := PLSRETDAD( aDados,"EMGEST","0" )
LOCAL cAborto 	 := PLSRETDAD( aDados,"ABORTO","0" )
LOCAL cPrvQui 	 := PLSRETDAD( aDados,"PRVQUI","" )
LOCAL cPrvOpm 	 := PLSRETDAD( aDados,"PRVOPM","" )
LOCAL cTraGra 	 := PLSRETDAD( aDados,"TRAGRA","0" )
LOCAL cComurp 	 := PLSRETDAD( aDados,"COMURP","0" )
LOCAL cAtespa  	 := PLSRETDAD( aDados,"ATESPA","0" )
LOCAL cComnal 	 := PLSRETDAD( aDados,"COMNAL","0" )
LOCAL cBaipes 	 := PLSRETDAD( aDados,"BAIPES","0" )
LOCAL cPaareo 	 := PLSRETDAD( aDados,"PAAREO","0" )
LOCAL cPatnor 	 := PLSRETDAD( aDados,"PATNOR","0" )
LOCAL cEspSol 	 := PLSRETDAD( aDados,"ESPSOL","" )
LOCAL cTipCon 	 := PLSRETDAD( aDados,"TIPCON","" )
LOCAL dDatAcat	 := PLSRETDAD( aDados,"DATACA",dDataBase )
LOCAL cEspExe	 := PLSRETDAD( aDados,"ESPEXE","" )
LOCAL lGuiHoRe	 := lHonor .OR. lResInt
LOCAL cAteRN   	 := PLSRETDAD( aDados,"ATENRN","0" )
LOCAL cFase		 := PLSRETDAD( aDados,"FASE","1" )
LOCAL cSituac	 := PLSRETDAD( aDados,"SITUAC",If(IsInCallStack("proconline"),If(GetNewPar("MV_PLBQGUI",.F.),'3','1'),'1') ) // Determina que na importaГЦo do arquivo Tiss atraves de webservice(TISS on Line) se as guias entrarЦo bloqueadas.
LOCAL cGuiOri	 := PLSRETDAD( aDados,"GUIORI","" )
LOCAL cGuiPr	 := PLSRETDAD( aDados,"GUIPR","" )
LOCAL cCnes      := PLSRETDAD( aDados,"CNES","" )
LOCAL lPTUOnOS   := PLSRETDAD( aDados,"PTUONOS",.F. )
LOCAL cStProc	 := ""
LOCAL dDatRet	 := stod('')
LOCAL lOkVerPTU  := .T.
LOCAL lCriAutPTU := .F.
LOCAL cSituacPTU := ""
LOCAL lCriTime   := .F.
LOCAL lPTUOnSol  := .F. //Indica se e umA solicitacao do PTU Online no Portal do Prestador
LOCAL cAutori    := ""
LOCAL nIteLibPTU := 0
LOCAL dDtRlz     := PLSRETDAD( aDados,"DTRLZ",CtoD("") )
LOCAL dDtRlz2    := PLSRETDAD( aDados,"DTRLZ2",CtoD("") )
LOCAL dDtRlz3    := PLSRETDAD( aDados,"DTRLZ3",CtoD("") )
LOCAL dDtRlz4    := PLSRETDAD( aDados,"DTRLZ4",CtoD("") )
LOCAL dDtRlz5    := PLSRETDAD( aDados,"DTRLZ5",CtoD("") )
LOCAL dDtRlz6    := PLSRETDAD( aDados,"DTRLZ6",CtoD("") )
LOCAL dDtRlz7    := PLSRETDAD( aDados,"DTRLZ7",CtoD("") )
LOCAL dDtRlz8    := PLSRETDAD( aDados,"DTRLZ8",CtoD("") )
LOCAL dDtRlz9    := PLSRETDAD( aDados,"DTRLZ9",CtoD("") )
LOCAL dDtRlz1    := PLSRETDAD( aDados,"DTRLZ1",CtoD("") )
LOCAL dValSen    := PLSRETDAD( aDados,"DVALSE",CtoD("") )
LOCAL lFindNewUs := .F.
LOCAL aRetUsrInt := {}
LOCAL cNewAut    := PLSRETDAD( aDados,"NEWAUT","" )
LOCAL aCampCust  	:= {}
LOCAL aEspCbXML	:= PLSRETDAD( aDados,"ESPXML",{})
LOCAL cProtoc   	:= PLSRETDAD( aDados,"PROTOC","" )
LOCAL cGuiJur		:= PLSRETDAD( aDados,"ID_LIMINAR","" )
LOCAL cStatAut      := ""
LOCAL lProRadio 		:= .F. 
LOCAL aDadXAUT		:= GetAPOInfo("PLSXAUT.PRW")
LOCAL lBypGlo		:= GetNewPar("MV_PLBYGLO", .F.)
PRIVATE Inclui	 	:= .T.
PRIVATE cHshLib		:= ""

//Verifica as criticas que ja foram verificadas na liberaГЦo
if !lSolicit .And. lBypGlo .And. aDadXAUT[4] >= StoD("20170317")
	//Chamada para gravar quais os procedimentos estao liberados 
	PlsBypGlo(cTipGui,cNumLib,nil,nil,aItens)
endif

If FindFunction('PGetTisVer') .and. PGetTisVer() >= '3' .And. !Empty(cCarSol)
	cTipAdm := cCarSol
EndIf

// Tratamento para inclusЦo de procedimentos negados na guia
lIncNeg := getNewPar("MV_PLSINEG", .f.)
If ValType("lIncNeg") == "U"
	lIncNeg := Iif( lImpXml .or. lImpTxt , (PLSPOSGLO(PLSINTPAD(),__aCdCri158[1],__aCdCri158[2]) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri158[1]} ) ) , .F. )
Endif


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё PE para gravacao de campos customizados nas guias do portal		     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lWeb .and. ExistBlock("PPLMGCB2")
	aCampCust := ExecBlock("PPLMGCB2",.F.,.F.,{cTipGui,aDados,aItens} )
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicio																	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nHoraBase := Seconds()
cHoraBase := Time()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Tratamento Importacao XML sempre vai entrar aqui
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If lImpXml .or. lImpTxt
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Desabilita o log.
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	lWLIO	 := .f.
	lAtuPeg := iIf(lImpXml,.f.,lImpTxt) //quando eh importacao xml nao atualizo os totais

	///caso nЦo tem itens nЦo importa a guia
	If Len(aItens) == 0
		AaDd(aMatInf, {'NAO Hа PROCEDIMENTOS NA GUIA', 'NIL' } )
		AaDd(aMatInf, {'NUM. GUIA PRESTADOR ', cNumImp } )


		aRetorno := {.F.,;						//1
		cAutRet,; 								//2
		"",;									//3
		aCriticas,;                         	//4
		aEventosAut,;                       	//5
		aEventosNeg,;                       	//6
		nVlrTPF,;                           	//7
		cRetCriMv,;                         	//8
		cMsgClient,;                        	//9
		aMatInf,;                           	//10
		lAto,;									//11
		dDPrAH,;                            	//12
		AllTrim( Str(nQtdDiAut) ),;         	//13
		Iif(lGerSenha,dDatRet,CtoD("")),;		//14
		"" } 									//15  
		Return(aRetorno)
	endif

	If cTipGui $ "01#02#06#04"
		cNumGuiH := PLSICM(cOpeMov,cMatric,cTipoGrv,cLocalExec,cCDPFSO,cCodPRFExe,dDatPro,cHora,cNumImp,cCodRda,cCodLDP,;
			cTipo,cCodLoc,cCodEsp,cTipGui,cCidPri,nQtNasV,nQtNasM,nQtNasP,nQtObtP,nQtObAR,cTipFat,cCidObt,cNrdCob,;
			cObtMul,cTipAlt,cNrdCnv,cLotGui,aItens,cArqImp,cNumLib,aTipPart,"BD5",lHonor,'1',cNumSol,nil,lAtuPeg,;
			nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,cTipSai,cTipCon,cNomUsrCar,dDatAcat,cTipoAte,cGrpInt,;
			cTipInt,cIndAci,cUndDoe,nTmpDoe,cTipDoe,cMsg01,cMsg02,cEspSol,cEspExe,cTipAdm,cRegint,cCarSol,aItens,cAteRN,;
			lImpTxt,cFase,cSituac,cGuiOri,cCnes,aCriticas,nil,nil,nil,nil,aEspCbXML)
	Endif

	If cTipGui $ "03#05"
		cNumGuiH := PLSICM(cOpeMov,cMatric,cTipoGrv,cLocalExec,cCDPFSO,cCodPRFExe,dDatPro,cHora,cNumImp,cCodRda,cCodLDP,;
			cTipo,cCodLoc,cCodEsp,cTipGui,cCidPri,nQtNasV,nQtNasM,nQtNasP,nQtObtP,nQtObAR,cTipFat,cCidObt,cNrdCob,;
			cObtMul,cTipAlt,cNrdCnv,cLotGui,aItens,cArqImp,cNumLib,aTipPart,"BE4",.F.,'2',cNumSol,nil,lAtuPeg,;
			cPadCon,dDtAlta,cHrAlta,cEmgest,cAborto,cTraGra,cComurp,cAtespa,cComnal,cBaipes,cPaareo,cPatnor,cTipSai,;
			cTipCon,cNomUsrCar,dDatAcat,cTipoAte,cGrpInt,cTipInt,cIndAci,cUndDoe,nTmpDoe,cTipDoe,cMsg01,cMsg02,cEspSol,;
			cEspExe,cTipAdm,cRegint,cCarSol,aItens,cAteRN,lImpTxt,cFase,cSituac,cGuiOri,cCnes,aCriticas,dDtIniFat,cHrIniFat,dDtFimFat,cHrFimFat,aEspCbXML)
	Endif
Else
	BA1->( DbSetOrder(2) ) //BA1_FILIAL + BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO
	If  !BA1->( MsSeek( xFilial("BA1")+AllTrim(cMatric) ) )
		BA1->( DbSetOrder(5) )//BA1_FILIAL + BA1_MATANT + BA1_TIPANT
		If !BA1->( MsSeek( xFilial("BA1")+AllTrim(cMatric) ) )
		    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  		//Ё Verifico se cadastro usuario de intercambio								 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды     
			If lUnimeds .And. Substr(cMatric,1,4) <> PlsIntPad() .And. (lSolicit .Or. lPTUOnOS) .And. len(cMatric) == 17
			
				aRetUsrInt := PLSA235(.F./*lMsgNovaMat*/,cMatric,/*lInterGen*/,.T./*lIncAuto*/,cNomUsrCar,/*dDatNasUsr*/,.T./*lRPC*/,/*cSexo*/,.T./*lIncWeb*/,/*lChkCon*/,.T.)
		    	
				If aRetUsrInt[1]
					BA1->( DbSetOrder(2) )
					If BA1->(DbSeek(xFilial("BA1")+aRetUsrInt[2]))
						cMatric := BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)
						lFindNewUs := .T.
					EndIf
				EndIf
			EndIf
			If !lFindNewUs
				If PLSPOSGLO(PLSINTPAD(),__aCdCri159[1],__aCdCri159[2],cLocalExec,'1',cTipoGrv)
					PXMLUsrGe(cOpeMov)
				Else
					lContinua := .F.
					PLSMONCRI(aItens,{},.F.,__aCdCri159[1],PLSBCTDESC(),,aCriticas,aEventosNeg)
				Endif
			EndIf
		EndIf
	EndIf

If lContinua
		aRetFun := PLSDADUSR(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"1",.F.,dDataBase)
	    If aRetFun[1] .And. !cNomUsrCar =="BENEFICIARIO INEXISTENTE"
			cMatric := AllTrim(aRetFun[2])
		EndIf
		aDadUsr := PLSGETUSR()
	Endif  
	
	If FindFunction("PLLimpCCri")
		PLLimpCCri(.T.)
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Inicio da checagem														 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If ! lIncAutIE .And. GetNewPar("MV_PLSIAIE","0") == "1"
		lIncAutIE := .T.
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se for solicitacao														 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

	If cOrigem == "2"
		dDataSol := dDatPro
		cHoraSol := cHora
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se solicitacao de Ptu Online, inclui guia negada         				 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lPtuOnline
		lIncNeg := .t.
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Ordem do BR8															 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	BR8->( DbSetOrder(1) ) //BR8_FILIAL + BR8_CODPAD + BR8_CODPSA + BR8_ANASIN
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Ajusta a descricao e tpproc dos itens										Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

	For nFor := 1 To Len(aItens)
		cSeqMov := PLSRETDAD(aItens[nFor],"SEQMOV")
		cCodPad := PLSRETDAD(aItens[nFor],"CODPAD")
		cCodPro := PLSRETDAD(aItens[nFor],"CODPRO")
		nVlrApr	:= PLSRETDAD(aItens[nFor],"VLRAPR",0)
		nVAprTot+= nVlrApr
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Br8
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		BR8->(DbSetOrder(1))
		If BR8->( MsSeek(xFilial("BR8")+cCodPad+cCodPro) )
			If BR8->( FieldPos("BR8_DATINC") ) > 0
				PLSPUTDAD(aItens[nFor],"DATINC",BR8->BR8_DATINC,.T.)
			EndIf
			PLSPUTDAD(aItens[nFor],"NIVEL",BR8->BR8_NIVEL,.T.)

			If !Empty(PLSRETDAD(aItens[nFor],"DESCOPME")) // Retorno de alteraГЦo PTU
				PLSPUTDAD(aItens[nFor],"DESCRI",(PLSRETDAD(aItens[nFor],"DESCOPME")),.T.)
			Else
				PLSPUTDAD(aItens[nFor],"DESCRI",BR8->BR8_DESCRI,.T.)
			EndIf
			PLSPUTDAD(aItens[nFor],"TPPROC",BR8->BR8_TPPROC,.T.)
			PLSPUTDAD(aItens[nFor],"TIPEVE",BR8->BR8_TIPEVE,.T.)
		Else
			//o sistema somente vai entar aqui quando for TISSONLINE de um codigo que nao
			//existe na tabela padrao vou pegar o codigo de procedimento generico
			PLSPUTDAD(aItens[nFor],"DESCRI","PROCEDIMENTO INEXISTENTE",.T.)
			BR8->(DbSetOrder(3))
			If BR8->( MsSeek(xFilial("BR8")+alltrim(GetNewPar("MV_PLPSPXM","99999994"))) )
				If BR8->( FieldPos("BR8_DATINC") ) > 0
					PLSPUTDAD(aItens[nFor],"DATINC",dDataBase,.T.)
				EndIf
				PLSPUTDAD(aItens[nFor],"NIVEL",BR8->BR8_NIVEL,.T.)
				PLSPUTDAD(aItens[nFor],"TPPROC",BR8->BR8_TPPROC,.T.)
				PLSPUTDAD(aItens[nFor],"TIPEVE",BR8->BR8_TIPEVE,.T.)
			Endif
		Endif
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica se a tabela informada esta no parametro						 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If cCodPad $ GetNewPar("MV_PLSTRCO","ZZ")
			cCodPro := PLSRETDAD(aItens[nFor],"CODPRO")
			cDente  := PLSRETDAD(aItens[nFor],"DENTE","")
			cFace   := PLSRETDAD(aItens[nFor],"FACE","")
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Troca as informacoes													 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			BR8->( DbSetOrder(5) ) //BR8_FILIAL + BR8_CODEDI
			If BR8->( MsSeek(xFilial("BR8")+cCodPro) )
				AaDd(aMatTroca,{cSeqMov,cCodPad,cCodPro,BR8->BR8_CODPSA,cDente,cFace} )
				PLSPUTDAD(aItens[nFor],"CODPRO",BR8->BR8_CODPSA)
			EndIf
		EndIf
	Next
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Monta os dados solicitados em uma matriz que nao sera alterada.          Ё
	//Ё O objetivo e ter em uma unica matriz os procedimentos e suas respectivas Ё
	//Ё quantidades solicitadas e a partir disso trabalhar autorizacoes parciais Ё
	//Ё a partir de uma liberacao original.                                      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lContinua .And. !lResInt
		For nFor := 1 To Len(aItens)
			cSeqMov := PLSRETDAD(aItens[nFor],"SEQMOV")
			cCodPad := PLSRETDAD(aItens[nFor],"CODPAD")
			cCodPro := PLSRETDAD(aItens[nFor],"CODPRO")
			cDescri	:= PLSRETDAD(aItens[nFor],"DESCRI","")
			nQtdSol := PLSRETDAD(aItens[nFor],"QTD",0)
			nQtdAut := PLSRETDAD(aItens[nFor],"QTDAUT",0)
			cTpProc	:= PLSRETDAD(aItens[nFor],"TPPROC","")
			cDente  := PLSRETDAD(aItens[nFor],"DENTE","")
			cFace   := PLSRETDAD(aItens[nFor],"FACE","")
			cStProc := PLSRETDAD(aItens[nFor],"STPROC","")
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Itens																			  Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			AaDd( aAutItens,{cSeqMov,;	//[1]  cSeqMov  -> Sequencia do evento
			cCodPad,;	//[2]  cCodPad  -> Tipo Codigo Procedimento
			cCodPro,;	//[3]  cCodPro  -> Codigo do Procedimento
			nQtdSol,;	//[4]  nQtdSol  -> Quantidade do Procedimento
			0,;		//[5]  zero     -> Sera a diferenca entre qual quantidade tinha sido liberada (saldo) - a quantidade que foi solicitada na autorizacao corrente
			.T.,;		//[6]  Status(L)-> Valor logico se este item sera retirado da liberacao original ou nao
			0,;		//[7]  Recno    -> Recno do registro BE2 relacionado a liberacao original
			.F.,;		//[8]  lColsDel -> Indica se um item do aCols que foi solicitado nao podera ser autorizado ou nao
			nQtdAut,;	//[9]  nQtdAut	-> Quantidade Autorizada
			.F.,;		//[10] XXX 		-> Indica se um item ja foi executado anteriormente
			.F.,;		//[11] XXX 		-> Indica se um item existe na liberacao
			.F.,;		//[12] XXX 		-> Indica se o item pode ser executado pelo executante
			cTpProc,;	//[13] cTpProc	-> Tipo do procedimento
			cDescri,;  //[14] cDescri	-> Descricao do procedimento
			cDente,;   //[15] cDente	-> Dente
			cFace,;	//[16] cFace	-> Face
			cStProc} )	//[17] cStatus	-> Status

			If !lHonor .And. !lResInt .and. !Empty(cTpProc) .and. (AllTrim(cTpProc) $ AllTrim( GetNewPar("MV_PLSOPMM","0,1,2,3,4,5,6,7,8,9")))
				AaDd( aMatOPMM,{cSeqMov,cCodPad,cCodPro,nQtdSol,0,.T.,0,.T.,nQtdAut} )
				lOPMM := .T.
			Endif
		Next
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Tratamento para o usuario												 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If !lResInt
		If lContinua
			aRetFun := PLSUSUATE(@cMatric,cLocalExec,cHora,cViaCartao,cTipoMat,cNomUsrCar,cTipoGrv,aItens,;
				aCriticas,aEventosNeg,aMatInf,dDatPro,dDatNasUsr,lResInt,lHonor,lIncAutIE,.f.)
			lContinua := aRetFun[1]
			lMatGer   := aRetFun[2]
			lUsuGer   := aRetFun[3]
			cMatUsa   := aRetFun[4]
			cOpeOri	  := aRetFun[5]
			cRetGui	  := aRetFun[6]
			cSomInt	  := aRetFun[7]
			aDadUsr	  := aRetFun[8]
			lCriMatInv:= aRetFun[9]

			If lCriMatInv .And. lPtuOnline
				PlsPtuPut("MSG01","Matricula informada: "+PLSRETDAD( aDados,"CD_UNI","" )+PLSRETDAD( aDados,"ID_BENEF","" ),aDados)
			Endif
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Tratamento para rede de atendimento contratado e o profissional	         Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If lContinua
				aRetFun := PLSREDATE(cOpeMov,cCodRda,cCodRdaPro,@cCodLoc,@cCodLocPro,@cCodEsp,@cCodEspPro,dDatPro,;
					aItens,aDadIte,aCriticas,aEventosNeg,aDadUsr,cLibEsp,cAuditoria,cOrigem,;
					cNumImp,lLoadRda,lRdaProf,lIncNeg)
				lContinua 	:= aRetFun[1]
				cLocal  	:= aRetFun[2]
				cDesLoc  	:= aRetFun[3]
				cDesLocPro 	:= aRetFun[4]
				nRecBAU	    := aRetFun[5]
				aDadRda 	:= aRetFun[6]
				aRdaProf  	:= aRetFun[7]
				lTrtExe		:= aRetFun[8]
				lTrtCCl		:= Iif( lSolicit,.F.,Iif(Len(aDadRDA)>0,Iif(aDadRDA[23]!='1',.F.,.T.),.F.) )
			EndIf
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Identifica o primeiro item passado no aItens                             Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If lContinua
			If Len(aItens) > 0
				cSeqMov   := PLSRETDAD(aItens[1],"SEQMOV")
				cCodPad   := PLSRETDAD(aItens[1],"CODPAD")
				cCodPro   := PLSRETDAD(aItens[1],"CODPRO")
				nQtdSol   := PLSRETDAD(aItens[1],"QTD",0)
				nQtdAut   := PLSRETDAD(aItens[1],"QTDAUT",0)
				cDente    := PLSRETDAD(aItens[1],"DENTE","")
				cFace     := PLSRETDAD(aItens[1],"FACE","")
				cStProc   := PLSRETDAD(aItens[1],"STPROC","")

				lConsulta := PLSISCON(cCodPad,cCodPro) .And. Len(aItens) == 1
				If Empty(cTipGui)
					cTipGui   := If(!lConsulta,GetNewPar("MV_PLSTPGS","02"),GetNewPar("MV_PLSTPGC","01"))
				Endif
			Else
				lContinua := .F.
			EndIf
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё PTU Online carrega informacao pois precisa gerar a guia						Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		ElseIf lPtuOnline .And. Len(aItens) == 1
			lConsulta := PLSISCON(PLSRETDAD(aItens[1],"CODPAD"),PLSRETDAD(aItens[1],"CODPRO"))
		EndIf
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё PTU Online preciso forcar o TipGuia                      					Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If lPtuOnline .And. Empty(cTipGui)
			cTipGui  := If(!lConsulta,GetNewPar("MV_PLSTPGS","02"),GetNewPar("MV_PLSTPGC","01"))
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё 1=Autorizacao SADT;2=Liberacao;4=Autorizacao Odontologica
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		If lContinua .and. cOrigem <> "2" .and. !Empty(cNumLib) .and. Len(aDadUsr)>0 .and. !lEvolu .and. !lInter
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verficia se exite procedimento de liberacao 								Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aRetLib := PLSRETAULI(cMatric,cNumLib,Iif(cTipo=='2' .And. lWeb,'A','L'),cCodRdaPro,cCodLocPro,cCodEspPro,cCodPRFExe,cLocalExec,lWeb,aRdaProf,aDadUsr,cTipo,cEspSol,cEspExe)
			//se o parametro estiver igual a '0' significa que eu trato na execuГЦo de uma liberaГЦo somente se o profissional
			//executante complementar(se ele for uma rda) pode ou nao executar um procedimento.
		    //se o parametro estiver igual a '1' significa que eu trato na execuГЦo de uma liberaГЦo alem do profissional executante tambem se
		    //o contratado executante pode ou nao executar um procedimento
			aSlvRtLb := aClone(aRetLib)
			If GetNewPar('MV_PLTREXC','0') == '1' .and. !aRetLib[1]
				aRetLib := PLSRETAULI(cMatric,cNumLib,'L',cCodRda,cCodLoc,cCodEsp,cCodPRFExe,cLocalExec,lWeb,aDadRda,aDadUsr,cTipo,cEspSol,cEspExe)
				If !aRetLib[1]
					aRetLib := aClone(aSlvRtLb)
				Endif
			Endif
			BAU->( DbGoTo(nRecBAU) )
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Retorna o conteudo original da rda contratada para a aDadRDA statica			  Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			PLSCLORDA(aDadRda)

			If aRetLib[1]			
				PlAtuSald(aRetLib,aItens,aAutItens,aItensLOri,@lAprovLib,@nRecBEALIB,@cGuiaOri)
			ElseIf Len(aRetLib[5])>0
				PLSMONCRI(aItens,aRetLib[5],.T.,,,,aCriticas,aEventosNeg)
			EndIf
			
		EndIf

	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Monta calendario de pagamento...                                         Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lContinua
		aRetAux := PLSXVLDCAL(dDatPro,cOpeMov,.F.,cCodPad,cCodPro)
		cAno 		:= aRetAux[4]
		cMes 		:= aRetAux[5]
		lContinua  	:= aRetAux[1]
		aTrb 	   	:= aRetAux[2]
		If ! lContinua
			PLSMONCRI(aItens,aTrb,.T.,,,,aCriticas,aEventosNeg)
		Endif
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Preenche o PADINT para solicitacao de internacao XML                     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lSolicit .And. lInter .And. (lImpXml .or. lImpTxt) .And. Len(aDadUsr) > 10 // Trata aDadUsr por criticas ou por variavel em branco
		BI3->(DbSetOrder(1))//BI3_FILIAL + BI3_CODINT + BI3_CODIGO + BI3_VERSAO
		If BI3->(DbSeek(xFilial("BI3")+PlsIntPad()+aDadUsr[11]+aDadUsr[12]))
			cPadInt := BI3->BI3_CODACO
		EndIf
	EndIf
	lContinua := ( Len(aEventosNeg) <> Len(aItens) )

	If lContinua .And. lHonor
		lContinua  := .F.
		lReanaliza := .F.
		lFindRes   := .T.
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Alimenta a matriz para gravacao da guia de honorario					 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If lHonor
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Monta dados do executante no honorario pego somente o primeiro pq a informacao vem no cab  Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			For nFor2 := 1 To Len(aItens)
				PLSDADITE(aDadIte,aItens[nFor2],cOrigem,cLibEsp,cAuditoria,cNumImp,,dDatPro,,"B0E")
				aExec := PLSRETDAD(aItens[nFor2],"ATPPAR",{})
				If valType(aExec) == 'A'
					For nN := 1 To Len(aExec)
						aAdd(aTpPIte, aExec[nN])	
					Next
				Else
					aTpPIte	:= aExec
				EndIf
			Next

			aRetHon := PLSGRVHOR(cNumLib,cAno,cMes,cTipGui,lNMudFase,aDados,aDadIte,aTpPIte,aMatBd6,aUnMed,aCriticas,aItens,aEventosAut,aEventosNeg)
		EndIf
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Preenche o PADINT para solicitacao de internacao
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	If lSolicit .And. lInter .And. Len(aDadUsr) > 10 // Trata aDadUsr por criticas ou por variavel em branco
		BI3->(DbSetOrder(1))//BI3_FILIAL + BI3_CODINT + BI3_CODIGO + BI3_VERSAO
		If BI3->(DbSeek(xFilial("BI3")+PlsIntPad()+aDadUsr[11]+aDadUsr[12]))
			cPadInt := BI3->BI3_CODACO
		EndIf
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Tratamento do resumo de internacao							 			 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lContinua .And. lResInt
		lContinua  := .F.
		lReanaliza := .F.
		lFindRes   := .T.

		Begin Transaction

			PLSGRVHORE( cNumPeg,cLocalExec,cTipoGrv,dDatPro,cHora,aItens,aUnMed,'2',;
				cOpeMov,cMatric,cCDPFSO,cCodPRFExe,cNumImp,cTipPre,cCodRda,cCodLDP,;
				cTipo,cCodLoc,cCodEsp,'03',cCidPri,nQtNasV,nQtNasM,nQtNasP,nQtObtP,nQtObAR,cTipFat,;
				cCidObt,cNrdCob,cObtMul,cTipAlt,cNrdCnv,cLotGui,cArqImp,'',cNumLib,aTipPart)

			BE4->( RecLock("BE4",.F.) )
			If Empty(BE4->BE4_PADCON)
				BE4->BE4_PADCON := cPadCon
			Endif
			BE4->BE4_DATPRO := dDatPro
			BE4->BE4_HORPRO := cHora
			If Len(aCriticas) == 0
				BE4->BE4_DTALTA := dDtAlta
				BE4->BE4_HRALTA := cHrAlta
				BE4->BE4_TIPFAT := cTipFat
			EndIf

			If BE4->( FieldPos("BE4_EMGEST") ) > 0 .And. BE4->( FieldPos("BE4_EMGEST") ) > 0 .And. ;
					BE4->( FieldPos("BE4_EMGEST") ) > 0 .And. BE4->( FieldPos("BE4_EMGEST") ) > 0

				BE4->BE4_DTINIF := dDtIniFat
				BE4->BE4_HRINIF := cHrIniFat
				BE4->BE4_DTFIMF := dDtFimFat
				BE4->BE4_HRFIMF := cHrFimFat
			EndIf

			If BE4->( FieldPos("BE4_EMGEST") ) > 0
				BE4->BE4_EMGEST := PLSRETDAD( aDados,"EMGEST","0" )
			EndIf
			If BE4->( FieldPos("BE4_ABORTO") ) > 0
				BE4->BE4_ABORTO := PLSRETDAD( aDados,"ABORTO","0" )
			EndIf
			If BE4->( FieldPos("BE4_TRAGRA") ) > 0
				BE4->BE4_TRAGRA := PLSRETDAD( aDados,"TRAGRA","0" )
			EndIf
			If BE4->( FieldPos("BE4_COMURP") ) > 0
				BE4->BE4_COMURP := PLSRETDAD( aDados,"COMURP","0" )
			EndIf
			If BE4->( FieldPos("BE4_ATESPA") ) > 0
				BE4->BE4_ATESPA := PLSRETDAD( aDados,"ATESPA","0" )
			EndIf
			If BE4->( FieldPos("BE4_COMNAL") ) > 0
				BE4->BE4_COMNAL := PLSRETDAD( aDados,"COMNAL","0" )
			EndIf
			If BE4->( FieldPos("BE4_BAIPES") ) > 0
				BE4->BE4_BAIPES  := PLSRETDAD( aDados,"BAIPES","0" )
			EndIf
			If BE4->( FieldPos("BE4_PARCES") ) > 0
				BE4->BE4_PARCES  := PLSRETDAD( aDados,"PAAREO","0" )
			EndIf
			If BE4->( FieldPos("BE4_PATNOR") ) > 0
				BE4->BE4_PATNOR := PLSRETDAD( aDados,"PATNOR","0" )
			EndIf
			If BE4->( FieldPos("BE4_ARQIMP") ) > 0
				BE4->BE4_ARQIMP := cArqImp
			EndIf
			If BE4->( FieldPos("BE4_LOTGUI") ) > 0
				BE4->BE4_LOTGUI := cLotGui
			EndIf
			If BE4->( FieldPos("BE4_NRDCNV") ) > 0
				BE4->BE4_NRDCNV := cNrdCnv
			EndIf
			If BE4->( FieldPos("BE4_NASVIV") ) > 0
				BE4->BE4_NASVIV := nQtNasV
			EndIf
			If BE4->( FieldPos("BE4_NASMOR") ) > 0
				BE4->BE4_NASMOR := nQtNasM
			EndIf
			If BE4->( FieldPos("BE4_NASVPR") ) > 0
				BE4->BE4_NASVPR := nQtNasP
			EndIf
			If BE4->( FieldPos("BE4_OBTMUL") ) > 0
				BE4->BE4_OBTMUL := cObtMul
			EndIf
			If BE4->( FieldPos("BE4_TIPALT") ) > 0
				BE4->BE4_TIPALT := cTipAlt
			EndIf
			BE4->( MsUnLock() )

		End Transaction
	EndIf

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Inclui procedimentos que nao estao na liberacao original conforme parametro MV_PLSOPMM  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lContinua .And. lOPMM .And. !lSolicit .And. !lHonor .And. !lResInt
		For nFor:=1 To Len(aMatOPMM)
			If Ascan( aItensLOri,{|x| x[1] == aMatOPMM[nFor,1] } ) == 0
				nPos := Ascan( aAutItens,{|x| x[1] == aMatOPMM[nFor,1] } )
				If nPos > 0
					aAutItens[nPos,5] 	:= 0
					aAutItens[nPos,6] 	:= .F.
					aAutItens[nPos,8] 	:= .T.
					aAutItens[nPos,10] 	:= .F.
					aAutItens[nPos,11] 	:= .F.
					aAutItens[nPos,12] 	:= .F.
				EndIf
			EndIf
		Next
	EndIf

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Caso seja Autorizacao a partir de liberacao verifica se sera total ou parcial Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lContinua .And. lAprovLib
		cTpLibToAut := ""

		BEA->( DbGoTo(nRecBEALIB) )

		dDataSol := BEA->BEA_DATSOL
		cHoraSol := BEA->BEA_HORSOL
		cCidPri  := BEA->BEA_CID
		cCDPFSO  := BEA->BEA_CDPFSO
		cOpeSol  := BEA->BEA_OPESOL
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Busca dados da liberacao PTU Online                      				 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		IF Substr(PLSRETDAD( aDados,"USUARIO","" ),5,4) == GetNewPar("MV_PLSGEIN","0050") .And. ;
				PLSRETDAD( aDados,"TP_CLIENTE","" ) == 'WEB' .And.  !Empty(PLSRETDAD( aDados,"NUMLIB","" ))
			cSenhaOpe := BEA->BEA_NRAOPE
			cNrSeqTR  := BEA->BEA_NRTROL
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Se gera log caixa preta
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		If lWLIO
			PlsLogFil(Space(3)+"",__PLSFLOGX)
			PlsLogFil(Space(3)+"CONTEUDO ALTERADO PELA SOLICITACAO ORIGINAL",__PLSFLOGX)
			PlsLogFil(Space(3)+"",__PLSFLOGX)
			PlsLogFil(Space(3)+"DATA SOLICITACAO [" + DToC(dDataSol) + "]",__PLSFLOGX)
			PlsLogFil(Space(3)+"HORA SOLICITACAO [" + cHoraSol + "]",__PLSFLOGX)
			PlsLogFil(Space(3)+"PROF. SOLICIANTE [" + cCDPFSO + "]",__PLSFLOGX)
			PlsLogFil(Space(3)+"OPE. SOLICITANTE [" + cOpeSol + "]",__PLSFLOGX)
			PlsLogFil(Space(3)+"CID              [" + cCidPri + "]",__PLSFLOGX)
			PlsLogFil("",__PLSFLOGX)
		EndIf
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Caso existe no be2 e nao existe na matriz e o saldo for maior que zero e parcialЁ
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If BE2->(MsSeek(xFilial("BE2")+BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT)))
			While ! BE2->(Eof()) .And. BE2->(BE2_FILIAL+BE2_OPEMOV+BE2_ANOAUT+BE2_MESAUT+BE2_NUMAUT) == ;
					xFilial("BE2")+BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT)

				If Ascan(aItensLOri,{|x| AllTrim(x[1]+x[2]+x[3]+x[5]+x[6]) == BE2->(BE2_SEQUEN+BE2_CODPAD)+AllTrim( BE2->BE2_CODPRO )+AllTrim( BE2->BE2_DENREG )+AllTrim( BE2->BE2_FADENT ) } ) == 0 .And. BE2->BE2_SALDO > 0
					cTpLibToAut := "P"       //se tem algum item da pre-autorizacao(liberacao) que nao foi analisado e parcial
					Exit
				EndIf

				BE2->(DbSkip())
			EndDo
		EndIf
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifico se existe algum item para ser executado em outro momento			  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If Empty(cTpLibToAut)
			For nFor := 1 To Len(aAutItens)
				If !aAutItens[nFor,6]   		//pelo menos um NAO vai autorizar...
					cTpLibToAut := "P"       	//Parcial
					Exit
				ElseIf aAutItens[nFor,6]     	//autorizou
					If aAutItens[nFor,5] > 0 	//pelo menos um ainda tem saldo portando e parcial
						cTpLibToAut := "P"
						Exit
					Else                      	//por enquanto todos autorizam e nao tem mais saldo...
						cTpLibToAut := "T"
					Endif
				Endif
			Next
		Endif
	Endif

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Continua																		  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lContinua .Or. (lPtuOnline .And. !lCriMatInv)
		If Len(aDadUsr) == 0 .And. (lPtuOnline .And. !lContinua)
			aRetFun := PLSUSUATE(@cMatric,cLocalExec,cHora,cViaCartao,cTipoMat,cNomUsrCar,cTipoGrv,aItens,;
				aCriticas,aEventosNeg,aMatInf,dDatPro,dDatNasUsr,lResInt,lHonor,lIncAutIE,lImpXml,.T.)
			aDadUsr	  := aRetFun[8]
		EndIf
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё PLSUSRINTE																		  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cRegAte := Iif( PLSUSRINTE(aDadUsr[2],dDatPro,cHora) ,"1","2")
	Endif

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Valida cada evento se tem direito...                                     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lContinua .OR. lPtuOnline
        //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se Ptu Online e houveram criticas, carrega variaveis para criar a guia   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If lPtuOnline .And. !lContinua
			aRetFun := PLSUSUATE(@cMatric,cLocalExec,cHora,cViaCartao,cTipoMat,cNomUsrCar,cTipoGrv,aItens,;
				aCriticas,aEventosNeg,aMatInf,dDatPro,dDatNasUsr,lResInt,lHonor,lIncAutIE,lImpXml,.T.)
			lMatGer   := aRetFun[2]
			lUsuGer   := aRetFun[3]
			cMatUsa   := aRetFun[4]
			cOpeOri	  := aRetFun[5]
			cRetGui	  := aRetFun[6]
			cSomInt	  := aRetFun[7]
			aDadUsr	  := aRetFun[8]

			aRetFun := PLSREDATE(cOpeMov,cCodRda,cCodRdaPro,@cCodLoc,@cCodLocPro,@cCodEsp,@cCodEspPro,dDatPro,;
				aItens,aDadIte,aCriticas,aEventosNeg,aDadUsr,cLibEsp,cAuditoria,cOrigem,;
				cNumImp,lLoadRda,lRdaProf,lIncNeg)
			cLocal  	:= aRetFun[2]
			cDesLoc  	:= aRetFun[3]
			cDesLocPro 	:= aRetFun[4]
			nRecBAU	    := aRetFun[5]
			aDadRda 	:= aRetFun[6]
			aRdaProf  	:= aRetFun[7]
			lTrtExe		:= aRetFun[8]

			If Len(aDadRda) == 0
				aRetFun := PLSDADRDA(cOpeMov,cCodRda,"1",dDatPro,cCodLoc,cCodEsp)
				If aRetFun[1]
					aDadRDA := PLSGETRDA()
				Endif
			Endif

			aRetAux := PLSXVLDCAL(dDatPro,cOpeMov,.F.,cCodPad,cCodPro)
			cAno	:= aRetAux[4]
			cMes    := aRetAux[5]
			aTrb   	:= aRetAux[2]
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Monta o Cabecalho														 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		Store Header "BE2" TO aHeader For .T.

		If cTipo=="4"
			B04->(dbsetorder(1))
			Store Header "BYS" TO aCabDF For .T.
		EndIf
	   	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se e liberacao e vai virar autorizacao											  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If lAprovLib
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Posiciona na liberacao															  Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			BEA->( DbGoTo(nRecBEALIB) )
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Atualiza a liberacao															  Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aVetTrab := {}
			aCols    := {}
			PLSA090MDA(BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT),"",aHeader,aVetTrab,aCols)
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Grava os valores para fazer a exclusao da liberacao								  Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aHeaderLib  := aClone(aHeader)
			aVetTrabLib := aClone(aVetTrab)
			aColsLib	:= aClone(aCols)
			aCols    	:= {}
			aVetTrab 	:= {}
		EndIf

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Monta o aCols baseado no aHeader...                                      Ё
		//Ё REGRA DE UM USUARIO NORMAL...                                            Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If ( !lUnimeds ) .Or. ( (lUnimeds .And. cOpeOri == PLSINTPAD()) .Or. lCriMatInv )

			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Checar a regra do procedimento													  Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			PLSXMOVREG(aItens,lAprovLib,lTrtUsr,lRegras,lConsulta,cOrigem,cAno,cMes,dDatPro,cHora,aDadUsr,aDadRDA,cCidPri,;
				cLOCALExec,cOpeSol,cCDPFSO,cPadInt,cPadCon,cRegAte,cCodPRFExe,cOpeExe,lRegPagAto,cTipoGrv,cAreaAbr,;
				cCodEsp,cCodLoc,cFilBCT,cTipoGrv,cLibEsp,cNumImp,cOpeMov,@nQtdDiAut,;
				aDadIte,aCriticas,aEventosNeg,aEventosAut,lAudEmp,lFAudMOP,lFAudAte,lForcAud,lAutoCus,aRdaProf,;
				cCodEspPro,cCodLocPro,lTrtExe,aDadBea,@lAto,lWeb,lInter,lSolicit,.f.,lPacAudi,lPtuOnline,cRdaEDI,lPtuA1100,nil,cTipGui,;
				cEspSol,cEspExe,cNumLib,cCarSol,@cSenBSN,cAteRN)
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Usuario nao e da minha operadora (web,pos e xml)						 |
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		Else
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Abrir tabelas															 |
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aArea := GetArea()
			For nI := 1 To Len(aMatAlias)
				If Select(aMatAlias[nI]) == 0
					DbSelectArea(aMatAlias[nI])
				EndIf
			Next
			RestArea(aArea)
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Checa se a operadora esta online										 |
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			lOnLine  := BA0->(Posicione("BA0",1,xFilial("BA0")+cOpeOri,"BA0_ONLINE")) == "1"
			lOnTLine := lOnLine
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Se importacao XML, nao realiza comunicacao  							 |
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If lImpXml
				lOnLine  := .F.
				lOnTLine := .F.
			EndIf
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica campos necessarios											     |
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If lOnline .And. BE2->( FieldPos("BE2_AUDITO") ) == 0 .Or. BE2->( FieldPos("BE2_STATUS") ) == 0 .Or.;
					BE2->( FieldPos("BE2_SEQUEN") ) == 0 .Or. BE2->( FieldPos("BE2_CODPRO") ) == 0 .Or.;
					BEG->( FieldPos("BEG_SEQUEN") ) == 0 .Or. BEG->( FieldPos("BEG_CODGLO") ) == 0 .Or.;
					BEG->( FieldPos("BEG_DESGLO") ) == 0 .Or. BEA->( FieldPos("BEA_NRAOPE") ) == 0 .Or.;
					BEA->( FieldPos("BEA_COMUNI") ) == 0 .Or. BEA->( FieldPos("BEA_NRTROL") ) == 0 .Or.;
					BEA->( FieldPos("BEA_AUDITO") ) == 0 .Or. BEA->( FieldPos("BEA_TRACON") ) == 0 .Or.;
					BEA->( FieldPos("BEA_CANCEL") ) == 0 .Or. BEA->( FieldPos("BEA_VIACAR") ) == 0
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Critica	"Base de dados nao esta preparada para transacao On-Line"		 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If PLSPOSGLO(PLSINTPAD(),__aCdCri108[1],__aCdCri108[2],cLocalExec,,cTipoGrv) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri108[1]} )
					PLSMONCRI(aItens,{},.F.,__aCdCri108[1],PLSBCTDESC(),,aCriticas,NIL)
				EndIf
				lOnline := .F.
			EndIf
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica se a operadora esta on-line									 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If lOnline
				If GetNewPar("MV_PTUVEON","50") < "60" .And. !PlsPtuConn()
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Critica	"Gerenciador de comunicacao OnLine nao esta ativo."		 	     Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If PLSPOSGLO(PLSINTPAD(),__aCdCri064[1],__aCdCri064[2],cLocalExec,,cTipoGrv) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri064[1]} )
						PLSMONCRI(aItens,{},.F.,__aCdCri064[1],PLSBCTDESC(),,aCriticas,NIL)
					EndIf
					lOnline := .F.
				EndIf
			EndIf
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Regra para usuario de outra operadora									 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If cOpeOri <> PLSINTPAD()
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   		//Ё Indica solicitacao PTU Online                      						 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				lPTUOnSol := .T.
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   		//Ё Forco a minha operadora como Origem se OPESOL vazio						 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If Empty(cOpeSol)
					cOpeSol := PlsIntPad()
				EndIf
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   		//Ё Antes de realizar a comunicacao, verifico periodicidade interna de   	 Ё
		   		//Ё consulta                                                              	 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If len(aItens) == 1 .And. lOnline .And. lConsulta .And. Alltrim(PLSRETDAD(aItens[1],"CODPRO")) $ GetNewPar("MV_PTCELET","10101012")
					lOkVerPTU := VPerConPTU(aDados,aItens,aDadRDA,aDadUsr,aDadIte,aCriticas,aEventosNeg)
				EndIf
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Verifica se e PTU Online pelo Portal com Matricula sem 17 caracteres     Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If lOnline .And. len(Alltrim(aDadUsr[3])) <> 17 .And. PLSPOSGLO(PLSINTPAD(),__aCdCri210[1],__aCdCri210[2],cLOCALExec,"1","2",,.T.)
					lOkVerPTU := criMatPT17(aDados,aItens,aDadRDA,aDadUsr,aDadIte,aCriticas,aEventosNeg,cLOCALExec)
				EndIf
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Ordem de Servico PTU Online 5.0                                      	 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
				If lPTUOnOS
				    
					cOpeSol	 := cOpeSolOS
					  
					If BEA->( FieldPos("BEA_NRTROS") ) > 0
						AaDd(aDadBEA,{"BEA_NRTROS",cTranOS})
					EndIf
					
					If lInter .And. BE4->( FieldPos("BE4_NRTROS") ) > 0
						AaDd(aDadBE4,{"BE4_NRTROS",cTranOS})
					EndIf
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			  		//Ё Parametro de comunicacao automatica da guia 00600 ativado              	 Ё
			  		//Ё IMPORTANTE - Desabilitado temporariamente, necessario rever esta       	 Ё	  
		  			//Ё transacao no futuro                                                 	 Ё		
			  		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If .F. //GetNewPar("MV_PTOSAUT","0") == "1"
						lOnLine   := .T.
						lOkVerPTU := .T.
						PlsPtuLog("***********************************")
						PlsPtuLog("Montando dados para gerar Solicitacao 00600 da OS recebida. Transacao -> "+cTranOS)
						PlsPtuLog("***********************************")
		  			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			  		//Ё Parametro de comunicacao automatica da guia 00600 desativado           	 Ё 
			  		//Ё (a comunicacao deve ser realizada posteriormente atraves do Auto.On.Line Ё	
			  		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					Else
						lOnLine := .F.
						AaDd(aDadBEA,{"BEA_TRACON","0"})
		         
						lVeioComu := .F.
						PlsPtuLog("**********************************")
						PlsPtuLog("Gerando Guia referente a OS '"+cTranOS+"' para posterior solicitaГЦo manual.")
						PlsPtuLog("***********************************")
				   		
						If PLSALIASEX("BSN")
	                      
							lExitTran := .F.
							cNrSeqTR  := StrZero( Val( BSN->(GetSx8Num("BSN","BSN_SEQUEN") ) ),10)
							BSN->(ConfirmSX8())
							
							SIX->(DbSetOrder(1))
							If SIX->( MsSeek("BEAM") )
								BEA->(DbSetOrder(22))//BEA_FILIAL + BEA_NRTROL
								If BEA->(DbSeek(xFilial("BEA")+cNrSeqTR+Space( TamSX3("B0S_NUMSEQ")[1]-Len(cNrSeqTR))+PlsIntPad()))
							
									While !lExitTran
										cNrSeqTR := strZero(val(cNrSeqTR)+1,10)
									
										If !BEA->(DbSeek(xFilial("BEA")+cNrSeqTR))
											lExitTran := .T.
										EndIf
									EndDo
									
								EndIf
							EndIf
					
							BSN->(RecLock("BSN",.T.))
							BSN->BSN_FILIAL := xFilial("BSN")
							BSN->BSN_SEQUEN := cNrSeqTR
							BSN->(MsUnLock())
							
						EndIf
					EndIf
				EndIf
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Verifica se ha procedimentos liberados, caso nao exista, nao comunica	 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If lOkVerPTU .And. lOnLine
	
					For nFor :=1 to len(aItens)
						nIteLibPTU += PLSRETDAD(aItens[nFor],"QTDAUT",0)
					Next
	
					If nIteLibPTU == 0
						lOkVerPTU   := .F.
						lCriAutPTU  := .T.
					EndIf
					
				EndIf
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Ponto de entrada para definir se ira comunicar Online ou nao			 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If ExistBlock("PTXMOVPTON")
					lOnLine := ExecBlock("PTXMOVPTON",.F.,.F.,{aDadUsr,aDadRDA,aDados,aItens} )
				EndIf
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё A funcao abaixo processa online com outra operadora solicitacao do 		 Ё
				//Ё Portal/Xml ou POS														 Ё
				//Ё Se a operadora do usuario estiver online caso contrario segue regra de   Ё
				//Ё intercambio normalmente													 Ё
				//Ё -----------------------------------------------							 Ё
				//Ё Se tiver online 														 Ё
				//Ё Se nao encontra uma liberacao											 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If lOnLine .And. !lAprovLib .And. lOkVerPTU
				
					aRetFun := PLSXMOVONL(aItens,lAprovLib,lTrtUsr,lConsulta,cOrigem,cAno,cMes,dDatPro,cHora,aDadUsr,aDadRDA,cCidPri,;
						cLOCALExec,cOpeSol,cCDPFSO,cPadInt,cPadCon,cRegAte,cCodPRFExe,cOpeExe,lRegPagAto,cTipoGrv,cAreaAbr,;
						cCodEsp,cCodLoc,cFilBCT,cViaCartao,cOpeOri,cLibEsp,cCodRda,cNumImp,@nQtdDiAut,@nQtdDiNeg,;
						aDadIte,aCriticas,aEventosNeg,aEventosAut,aDadBEA,aDados,cOriMov,cCarSol,cIndCli,@lCriTime,;
						cTranOS,lInter,cIndAci,cAteRN,lEvolu)
				
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Dados da transacao online												 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					lOnLine 	:= aRetFun[1]
					cNrSeqTR 	:= aRetFun[2]
					cSenhaOpe 	:= aRetFun[3]
					cMsg03 		:= aRetFun[4]
					lVeioComu   := aRetFun[5]
					cAutori     := aRetFun[6]
					cDatValAut  := aRetFun[8]
				EndIf
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Processa regra de usuario de intercambio normalmente 					 Ё
				//Ё (Solicitacao via ptu online de outra operadora ou caso a operadora 		 Ё
				//Ё  nao esteja online)														 Ё
				//Ё  lCriAutPTU - todos itens estao criticados, preciso entrar aqui para     Ё
				//Ё  gerar a guia negada                                                     Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If !lOnLine .Or. lAprovLib .Or. lCriAutPTU
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Checar a regra do procedimento													  Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					PLSXMOVREG(aItens,lAprovLib,lTrtUsr,lRegras,lConsulta,cOrigem,cAno,cMes,dDatPro,cHora,aDadUsr,aDadRDA,cCidPri,;
						cLOCALExec,cOpeSol,cCDPFSO,cPadInt,cPadCon,cRegAte,cCodPRFExe,cOpeExe,lRegPagAto,cTipoGrv,cAreaAbr,;
						cCodEsp,cCodLoc,cFilBCT,cTipoGrv,cLibEsp,cNumImp,cOpeMov,@nQtdDiAut,;
						aDadIte,aCriticas,aEventosNeg,aEventosAut,lAudEmp,NIL,NIL,NIL,NIL,aRdaProf,cCodEspPro,cCodLocPro,lTrtExe,;
						aDadBea,@lAto,lWeb,lInter,lSolicit,lImpXml,nil,nil,nil,nil,nil,cTipGui,cEspSol,cEspExe,cNumLib)
				EndIf

			EndIf
		EndIf
		
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Checagem se e para incluir mesmo se for negado						     Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If lVeioComu .And. Empty(aEventosAut)
			lIncUso 	:= .T.
			aEventosAut := aEventosNeg
			nQtdDiAut   := nQtdDiNeg
			cSenhaOpe	:= REPLICATE("0",10)
		EndIF
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Grava demais campos...                                                   Ё
		//Ё Quando for falso segue o processo normal								 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If !lIncUso .And. !lInter
			If ( BAU->BAU_TIPPRE == GetNewPar("MV_PLSTPIN","OPE") )
				lGerSenha := .T.
			EndIf
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Para PTU Online preciso gerar a senha de internacao na criacao da guia   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If lPtuOnline .And. !lIncUso .And. ( BAU->BAU_TIPPRE == GetNewPar("MV_PLSTPIN","OPE") )
			lGerSenha := .T.
		EndIf
        
		BB0->(DbSetOrder(1))
		If ! Empty(AllTrim(cCDPFSO))
			If BB0->(MsSeek(xFilial("BB0")+cCDPFSO))
				AaDd(aDadBEA,{"BEA_CDPFSO",cCDPFSO})
				AaDd(aDadBEA,{"BEA_ESTSOL",BB0->BB0_ESTADO})
				AaDd(aDadBEA,{"BEA_OPESOL",cOpeSol})
				AaDd(aDadBEA,{"BEA_REGSOL",BB0->BB0_NUMCR})
				AaDd(aDadBEA,{"BEA_NOMSOL",BB0->BB0_NOME})
				AaDd(aDadBEA,{"BEA_SIGLA",BB0->BB0_CODSIG})
			EndIf
		ElseIf !Empty(cOpeSol) .And. cOpeOri <> PLSINTPAD() //Para intercambio preciso gravar o OPESOL
			AaDd(aDadBEA,{"BEA_OPESOL",cOpeSol})
		EndIf

		If BEA->(FieldPos("BEA_SOLORI")) > 0
			AaDd(aDadBEA,{"BEA_SOLORI",PLSRETDAD( aDados,"SOLORIG","" ) } )
		Endif

		BB0->(DbSetOrder(1))
		If ! Empty(AllTrim(cCodPRFExe))
			If BB0->(MsSeek(xFilial("BB0")+cCodPRFExe))
				AaDd(aDadBEA,{"BEA_ESTEXE",BB0->BB0_ESTADO})
				AaDd(aDadBEA,{"BEA_REGEXE",BB0->BB0_NUMCR})
				AaDd(aDadBEA,{"BEA_NOMEXE",BB0->BB0_NOME})
				AaDd(aDadBEA,{"BEA_SIGEXE",BB0->BB0_CODSIG})
				AaDd(aDadBEA,{"BEA_CDPFRE",cCodPRFExe})
				AaDd(aDadBEA,{"BEA_OPEEXE",cOpeExe})
			EndIf
		EndIf

		AaDd(aDadBEA,{"BEA_CANCEL","0"})
		AaDd(aDadBEA,{"BEA_TPGRV",cTipoGrv})
		AaDd(aDadBEA,{"BEA_HORSOL",cHoraSol})
		AaDd(aDadBEA,{"BEA_DATSOL",dDataSol})

		AaDd(aDadBEA,{"BEA_INDCLI",SubStr( cIndCli,1,250)  } )
		If BEA->(FieldPos("BEA_INDCL2")) > 0
			AaDd(aDadBEA,{"BEA_INDCL2",SubStr(cIndCli,251,500) } )
		EndIf

		If BEA->(FieldPos("BEA_ESPSOL")) > 0
			If !Empty(cNumLib)
				nOrdBEA := BEA->(IndexOrd())
				nRecBEA := BEA->(Recno())
				BEA->(DbSetOrder(1))
				If BEA->(MsSeek(xFilial('BEA')+cNumLib))
					AaDd(aDadBEA,{"BEA_ESPSOL",BEA->BEA_ESPSOL } )
				Endif
				BEA->(DbSetORder(nOrdBEA))
				BEA->(DbGoTo(nRecBEA))
			Else
				AaDd(aDadBEA,{"BEA_ESPSOL",cEspSol } )
			EndIf
		EndIf

		If BEA->(FieldPos("BEA_ESPEXE")) > 0
			AaDd(aDadBEA,{"BEA_ESPEXE",cEspExe } )
		EndIf

		If BEA->(FieldPos("BEA_GUIPRI")) > 0
			AaDd(aDadBEA,{"BEA_GUIPRI",PLSRETDAD( aDados,"GUIPRI","" ) } )
		EndIf
		
		If BEA->(FieldPos("BEA_GUIPRE")) > 0
			AaDd(aDadBEA,{"BEA_GUIPRE",PLSRETDAD( aDados,"GUIPRE","" ) } )
		EndIf

		If (nPos := Ascan(aDadBEA,{|x| x[1] == "BEA_TRACON"})) == 0
			AaDd(aDadBEA,{"BEA_TRACON","0"})
		Else
			aDadBEA[nPos,2] := "0"
		EndIf

		If (nPos := Ascan(aDadBEA,{|x| x[1] == "BEA_TIPATE"})) == 0
			AaDd(aDadBEA,{"BEA_TIPATE",cTipoAte})
		Else
			aDadBEA[nPos,2] := cTipoAte
		EndIf

		AaDd(aDadBEA,{"BEA_TIPDOE",cTipDoe } )
		AaDd(aDadBEA,{"BEA_TPODOE",nTmpDoe } )
		AaDd(aDadBEA,{"BEA_UTPDOE",cUndDoe } )
		AaDd(aDadBEA,{"BEA_INDACI",cIndAci } )
		If !lInter
			AaDd(aDadBEA,{"BEA_TIPCON",PLSRETDAD( aDados,"TIPCON","1" )  } )
		EndIf
		AaDd(ADADBEA,{"BEA_TIPATO",PLSRETDAD( aDados,"TIPATO","")})
		AaDd(ADADBEA,{"BEA_TIPFAT",PLSRETDAD( aDados,"TIPFAT","")})

		If (nPos := Ascan(aDadBEA,{|x| x[1] == "BEA_TIPSAI"})) == 0
			AaDd(aDadBEA,{"BEA_TIPSAI",cTipSai})
		Else
			aDadBEA[nPos,2] := cTipSai
		EndIf

		If lGerSenha
			If (nPos := Ascan(aDadBEA,{|x| x[1] == "BEA_VALSEN"})) == 0
				If GetNewPar("MV_PLSUNI","1") == "1" .And. (aDadUsr[45] <> PlsIntPad() .Or. (Type(BAU->BAU_TIPPRE) <> 'U' .And. BAU->BAU_TIPPRE == GetNewPar("MV_PLSTPIN","OPE"))) .Or. lPtuOnline .Or. lPTUOnSol
					AaDd(aDadBEA,{"BEA_VALSEN",dDatabase+GetNewPar("MV_PLPRZPT",30)})
				Else
					AaDd(aDadBEA,{"BEA_VALSEN",dDatabase+GetNewPar("MV_PLPRZLB",30)})
				EndIf
			Else
				If GetNewPar("MV_PLSUNI","1") == "1" .And. (aDadUsr[45] <> PlsIntPad() .Or. (Type(BAU->BAU_TIPPRE) <> 'U' .And. BAU->BAU_TIPPRE == GetNewPar("MV_PLSTPIN","OPE"))) .Or. lPtuOnline .Or. lPTUOnSol
					aDadBEA[nPos,2] := dDatabase+GetNewPar("MV_PLPRZPT",30)
				Else
					aDadBEA[nPos,2] := dDatabase+GetNewPar("MV_PLPRZLB",30)
				EndIf
			EndIf
		EndIf

		If (nPos := Ascan(aDadBEA,{|x| x[1] == "BEA_STALIB"})) == 0
			AaDd(aDadBEA,{"BEA_STALIB",If(Len(aEventosAut) > 0,"1","0")})
		Else
			aDadBEA[nPos,2] := If(Len(aEventosAut) > 0,"1","0")
		EndIf

		If (nPos := Ascan(aDadBEA,{|x| x[1] == "BEA_TIPATE"})) == 0
			AaDd(aDadBEA,{"BEA_TIPATE",If(lConsulta,"",cTipoAte)})
		Else
			aDadBEA[nPos,2] := If(lConsulta,"",cTipoAte)
		EndIf

		If (nPos := Ascan(aDadBEA,{|x| x[1] == "BEA_PAGATO"})) == 0
			AaDd(aDadBEA,{"BEA_PAGATO","0"})
		EndIf

		If (nPos := Ascan(aDadBEA,{|x| x[1] == "BEA_GUIACO"})) == 0
			AaDd(aDadBEA,{"BEA_GUIACO","0"})
		EndIf
		
		
		If (nPos := Ascan(aDadBEA,{|x| x[1] == "BEA_QUACOB"})) == 0
			AaDd(aDadBEA,{"BEA_QUACOB","0"})
		EndIf


		If (nPos := Ascan(aDadBEA,{|x| x[1] == "BEA_TIPPRE"})) == 0
			AaDd(aDadBEA,{"BEA_TIPPRE",aDadRda[27]})
		Else
			aDadBEA[nPos,2] := aDadRda[27]
		EndIf

		If BEA->(FieldPos("BEA_NRLBOR")) > 0
			If !Empty(cGuiaOri)
				AaDd(aDadBEA,{"BEA_NRLBOR",cGuiaOri})
			ElseIf cOrigem == '2' .And. !Empty(cGuiPr)//se for liberacao e o cara informou uma guia para vinculo
				AaDd(aDadBEA,{"BEA_NRLBOR",cGuiPr})
			EndIf
		EndIf

		If lIncUso
			AaDd(aDadBEA,{"BEA_STATUS","3"})
		Else
			AaDd(aDadBEA,{"BEA_STATUS","1"})
		EndIF
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Continua alimentanto dadbea											     Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		AaDd(aDadBEA,{"BEA_ORIMOV",cOriMov})
		AaDd(aDadBEA,{"BEA_TIPO",cTipo})
		AaDd(aDadBEA,{"BEA_NUMIMP",cNumImp})
		AaDd(aDadBEA,{"BEA_TIPPAC",GetNewPar("MV_PLSTPAA","1") } )
		AaDd(aDadBEA,{"BEA_OPEMOV",cOpeMov})
		AaDd(aDadBEA,{"BEA_CID",cCidPri})
		AaDd(aDadBEA,{"BEA_CIDSEC",PLSRETDAD( aDados,"CID2","" ) } )
		AaDd(aDadBEA,{"BEA_CID3",PLSRETDAD( aDados,"CID3","" ) } )
		AaDd(aDadBEA,{"BEA_CID4",PLSRETDAD( aDados,"CID4","" ) } )
		AaDd(aDadBEA,{"BEA_CID5",PLSRETDAD( aDados,"CID5","" ) } )

		If ! Empty(cCidPri)
			AaDd(aDadBEA,{"BEA_DESCID",Posicione("BA9",1,xFilial("BA9")+cCidPri,"BA9_DOENCA")})
		Endif

		AaDd(aDadBEA,{"BEA_MATUSA",cMatUsa})

		If Type("BEA->BEA_MSG01") == "C" .And. Type("BEA->BEA_MSG02") == "C" .And. Type("BEA->BEA_MSG03") == "C"
			AaDd(aDadBEA,{"BEA_MSG01",cMsg01})
			AaDd(aDadBEA,{"BEA_MSG02",cMsg02})
			AaDd(aDadBEA,{"BEA_MSG03",cMsg03})
		EndIf

		If Type("BEA->BEA_NRTROL") == "C"
			AaDd(aDadBEA,{"BEA_NRTROL",cNrSeqTR})
		Endif

		If Type("BEA->BEA_COMUNI") == "C"
			AaDd(aDadBEA,{"BEA_COMUNI",Iif(lVeioComu .And. !lCriTime,"1","0")})
		Endif

		If Type("BEA->BEA_VIACAR") == "N"
			AaDd(aDadBEA,{"BEA_VIACAR",Val(cViaCartao)} )
		EndIf

		AaDd(aDadBEA,{"BEA_DTDIGI",Date()})
		AaDd(aDadBEA,{"BEA_USUOPE", cOperad})
		AaDd(aDadBEA,{"BEA_DESOPE",If(Empty(PLRETOPE()),'ELETRONICA',cOperad)})
		AaDd(aDadBEA,{"BEA_LOCAL",cLocal})
		AaDd(aDadBEA,{"BEA_CODLOC",cCodLoc})
		AaDd(aDadBEA,{"BEA_DESLOC",aDadRda[19]})
		AaDd(aDadBEA,{"BEA_ENDLOC",aDadRda[20]})

		AaDd(aDadBEA,{"BEA_CODESP", aDadRda[15] })
		AaDd(aDadBEA,{"BEA_DESESP", aDadRda[17] })

		AaDd(aDadBEA,{"BEA_DATPRO",dDatPro})

		AaDd(aDadBEA,{"BEA_CODRDA",cCodRda})
		AaDd(aDadBEA,{"BEA_OPERDA",cOpeMov})

		AaDd(aDadBEA,{"BEA_RDAEDI",cRdaEdi})
		AaDd(aDadBEA,{"BEA_NOMEDI",cNomEdi})

		If Empty(cTipPre)
			cTipPre := BAU->BAU_TIPPRE
		Endif

		AaDd(aDadBEA,{"BEA_TIPPRE",cTipPre})
		AaDd(aDadBEA,{"BEA_NOMRDA",aDadRDA[6]})
		AaDd(aDadBEA,{"BEA_MATANT",aDadUsr[3]})
		AaDd(aDadBEA,{"BEA_NOMUSR",aDadUsr[6]})
		AaDd(aDadBEA,{"BEA_ATERNA",cAteRN})
		AaDd(aDadBEA,{"BEA_TIPUSR",aDadUsr[43]})
		AaDd(aDadBEA,{"BEA_CPFUSR",BA1->BA1_CPFUSR})
		AaDd(aDadBEA,{"BEA_IDUSR",BA1->BA1_DRGUSR})
		AaDd(aDadBEA,{"BEA_DATNAS",BA1->BA1_DATNAS})
		AaDd(aDadBEA,{"BEA_CONEMP",aDadUsr[9]})
		AaDd(aDadBEA,{"BEA_VERCON",aDadUsr[39]})
		AaDd(aDadBEA,{"BEA_SUBCON",aDadUsr[41]})
		AaDd(aDadBEA,{"BEA_VERSUB",aDadUsr[42]})
		AaDd(aDadBEA,{"BEA_MATVID",aDadUsr[5]})
		AaDd(aDadBEA,{"BEA_PACOTE","0"})
		AaDd(aDadBEA,{"BEA_OPEUSR",Subs(aDadUsr[2],atCodOpe[1],atCodOpe[2])})
		AaDd(aDadBEA,{"BEA_CODEMP",Subs(aDadUsr[2],atCodEmp[1],atCodEmp[2])})
		AaDd(aDadBEA,{"BEA_MATRIC",Subs(aDadUsr[2],atMatric[1],atMatric[2])})
		AaDd(aDadBEA,{"BEA_TIPREG",Subs(aDadUsr[2],atTipReg[1],atTipReg[2])})
		AaDd(aDadBEA,{"BEA_DIGITO",Subs(aDadUsr[2],atDigito[1],atDigito[2])})
		AaDd(aDadBEA,{"BEA_HORPRO",cHora})
		AaDd(aDadBEA,{"BEA_HHDIGI",StrTran(Time(),":","")})
		AaDd(aDadBEA,{"BEA_OPEINT",cOpeInt } )
		AaDd(aDadBEA,{"BEA_NOMTIT",aDadUsr[6]})
		AaDd(aDadBEA,{"BEA_ATEAMB","1"})
		AaDd(aDadBEA,{"BEA_ANOPAG",cAno})
		AaDd(aDadBEA,{"BEA_MESPAG",cMes})
		AaDd(aDadBEA,{"BEA_TIPADM",cTipAdm } )

		If BEA->( FieldPos("BEA_ARQIMP") ) > 0
			AaDd(aDadBEA,{"BEA_ARQIMP",cArqImp } )
		EndIf

		If BEA->( FieldPos("BEA_LOTGUI") ) > 0
			AaDd(aDadBEA,{"BEA_LOTGUI",cLotGui} )
		EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Vou priorizar o cSenhaOpe pois e o retorno da comunicacao online         Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If BEA->( FieldPos("BEA_NRAOPE") ) > 0
			If !lWeb .And. !lIncUso  
				cSenhaOpe:= cSenBSN
			EndIf	
			If !Empty(cNrOpe1100)
				AaDd(aDadBEA,{"BEA_NRAOPE",cNrOpe1100})
			ElseIf Empty(cSenhaOpe) .Or. (Val(cSenhaOpe) == 0 .And. !lIncUso) 
				AaDd(aDadBEA,{"BEA_NRAOPE",BEA->BEA_NRAOPE} )
			Else
				AaDd(aDadBEA,{"BEA_NRAOPE",cSenhaOpe})
			EndIf
		EndIf

		If BEA->( FieldPos("BEA_DTRLZ") ) > 0
			AaDd(aDadBEA,{"BEA_DTRLZ",dDtRlz})
		EndIf

		If BEA->( FieldPos("BEA_DTRLZ2") ) > 0
			AaDd(aDadBEA,{"BEA_DTRLZ2",dDtRlz2})
		EndIf

		If BEA->( FieldPos("BEA_DTRLZ3") ) > 0
			AaDd(aDadBEA,{"BEA_DTRLZ3",dDtRlz3})
		EndIf

		If BEA->( FieldPos("BEA_DTRLZ4") ) > 0
			AaDd(aDadBEA,{"BEA_DTRLZ4",dDtRlz4})
		EndIf

		If BEA->( FieldPos("BEA_DTRLZ5") ) > 0
			AaDd(aDadBEA,{"BEA_DTRLZ5",dDtRlz5})
		EndIf

		If BEA->( FieldPos("BEA_DTRLZ6") ) > 0
			AaDd(aDadBEA,{"BEA_DTRLZ6",dDtRlz6})
		EndIf

		If BEA->( FieldPos("BEA_DTRLZ7") ) > 0
			AaDd(aDadBEA,{"BEA_DTRLZ7",dDtRlz7})
		EndIf

		If BEA->( FieldPos("BEA_DTRLZ8") ) > 0
			AaDd(aDadBEA,{"BEA_DTRLZ8",dDtRlz8})
		EndIf

		If BEA->( FieldPos("BEA_DTRLZ9") ) > 0
			AaDd(aDadBEA,{"BEA_DTRLZ9",dDtRlz9})
		EndIf

		If BEA->( FieldPos("BEA_DTRLZ1") ) > 0
			AaDd(aDadBEA,{"BEA_DTRLZ1",dDtRlz1})
		EndIf
		If BEA->( FieldPos("BEA_PROATE") ) > 0
			AaDd(aDadBEA,{"BEA_PROATE",cProtoc})
		EndIf
		
		// AlteraГУes do PTU Online 6.0
		AaDd(aDadBEA,{"BEA_GUIJUR",Iif(cGuiJur == 'S', '1','0') } )
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se for internacao														 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If lInter

			cMsgClient := PLSRETDAD( aDados,"MSG01","" ) + PLSRETDAD( aDados,"MSG02","" )
			dDPrAH 	   := PLSRETDAD( aDados,"DATPRVINT",dDataBase )

			AaDd(aDadBE4,{"BE4_CGCRDA",cCnpjSolT})
			AaDd(aDadBE4,{"BE4_CID",cCidPri})

			If ! Empty(cCidPri) .and. BA9->(FieldPos('BA9_INTSIP')) > 0
				BA9->(DbSetOrder(1))
				If BA9->(MsSeek(xFilial("BA9")+cCidPri))
					AaDd(aDadBE4,{"BE4_INTSIP",BA9->BA9_INTSIP})
				Endif
			Endif
			If ! Empty(cCidPri)
				AaDd(aDadBE4,{"BE4_DESCID",Posicione("BA9",1,xFilial("BA9")+cCidPri,"BA9_DOENCA")})
			Endif

			AaDd(aDadBE4,{"BE4_DTDIG1",dDataBase})
			AaDd(aDadBE4,{"BE4_PODRFS",'1'})
			AaDd(aDadBE4,{"BE4_BLOPAG",'0'})
			AaDd(aDadBE4,{"BE4_STAFAT",'1'})

			If GetNewPar("MV_PLSUNI","1") == "1" .And. (aDadUsr[45] <> PlsIntPad() .Or. (Type(BAU->BAU_TIPPRE) <> 'U' .And. BAU->BAU_TIPPRE == GetNewPar("MV_PLSTPIN","OPE"))) .Or. lPtuOnline
				AaDd(aDadBE4,{"BE4_DATVAL",dDataBase+GetNewPar("MV_PLPRZPT",30)})
			Else
				AaDd(aDadBE4,{"BE4_DATVAL",dDataBase+GetNewPar("MV_PLPRZLB",30)})
			EndIf
			AaDd(aDadBE4,{"BE4_FASE","1"})
			AaDd(aDadBE4,{"BE4_SITUAC","1"})
			AaDd(aDadBE4,{"BE4_PADCON",cPadCon})
			AaDd(aDadBE4,{"BE4_PADINT",cPadInt})
			AaDd(aDadBE4,{"BE4_DTALTA",dDtAlta})
			AaDd(aDadBE4,{"BE4_HRALTA",cHrAlta})
			AaDd(aDadBE4,{"BE4_REGINT",cRegint } )

			If (nPos := Ascan(aDadBE4,{|x| x[1] == "BE4_PAGATO"})) == 0
				AaDd(aDadBE4,{"BE4_PAGATO","0"})
			EndIf

			If BE4->( FieldPos("BE4_LOTGUI") ) > 0
				AaDd(aDadBE4,{"BE4_LOTGUI",cLotGui})
			EndIf

			If BE4->( FieldPos("BE4_PREOPE") ) > 0
				AaDd(aDadBE4,{"BE4_PREOPE",cPrvOpm})
			EndIf

			If BE4->( FieldPos("BE4_PREQUI") ) > 0
				AaDd(aDadBE4,{"BE4_PREQUI",cPrvQui})
			EndIf

			If BE4->( FieldPos("BE4_ATERNA") ) > 0
				AaDd(aDadBE4,{"BE4_ATERNA",cAteRN})
			EndIf

			If BE4->( FieldPos("BE4_ESPSOL") ) > 0
				AaDd(aDadBE4,{"BE4_ESPSOL",cEspSol})
			EndIf

			If BE4->( FieldPos("BE4_ESPEXE") ) > 0
				AaDd(aDadBE4,{"BE4_ESPEXE",cEspExe})
			EndIf

			If BE4->( FieldPos("BE4_EMGEST") ) > 0
				AaDd(aDadBE4,{"BE4_EMGEST",PLSRETDAD( aDados,"EMGEST","0" ) } )
			EndIf

			If BE4->( FieldPos("BE4_ABORTO") ) > 0
				AaDd(aDadBE4,{"BE4_ABORTO",PLSRETDAD( aDados,"ABORTO","0" ) } )
			EndIf

			If BE4->( FieldPos("BE4_TRAGRA") ) > 0
				AaDd(aDadBE4,{"BE4_TRAGRA",PLSRETDAD( aDados,"TRAGRA","0" ) } )
			EndIf

			If BE4->( FieldPos("BE4_COMURP") ) > 0
				AaDd(aDadBE4,{"BE4_COMURP",PLSRETDAD( aDados,"COMURP","0" ) } )
			EndIf

			If BE4->( FieldPos("BE4_ATESPA") ) > 0
				AaDd(aDadBE4,{"BE4_ATESPA",PLSRETDAD( aDados,"ATESPA","0" ) } )
			EndIf

			If BE4->( FieldPos("BE4_COMNAL") ) > 0
				AaDd(aDadBE4,{"BE4_COMNAL",PLSRETDAD( aDados,"COMNAL","0" ) } )
			EndIf

			If BE4->( FieldPos("BE4_BAIPES") ) > 0
				AaDd(aDadBE4,{"BE4_BAIPES",PLSRETDAD( aDados,"BAIPES","0" ) } )
			EndIf

			If BE4->( FieldPos("BE4_PARCES") ) > 0
				AaDd(aDadBE4,{"BE4_PARCES",PLSRETDAD( aDados,"PAAREO","0" ) } )
			EndIf

			If BE4->( FieldPos("BE4_PATNOR") ) > 0
				AaDd(aDadBE4,{"BE4_PATNOR",PLSRETDAD( aDados,"PATNOR","0" ) } )
			EndIf
			AaDd(aDadBE4,{"BE4_NRDCNV",PLSRETDAD( aDados,"NRDCNV","" ) } )
			AaDd(aDadBE4,{"BE4_NASVIV",nQtNasV } )
			AaDd(aDadBE4,{"BE4_NASMOR",nQtNasM } )
			AaDd(aDadBE4,{"BE4_NASVPR",nQtNasP } )
			AaDd(aDadBE4,{"BE4_OBTMUL",cObtMul } )
			AaDd(aDadBE4,{"BE4_OBTPRE",nQtObtP } )
			AaDd(aDadBE4,{"BE4_OBTTAR",nQtObAR } )
			AaDd(aDadBE4,{"BE4_TIPALT",cTipAlt } )
			AaDd(aDadBE4,{"BE4_CIDOBT",cCidObt } )
			AaDd(aDadBE4,{"BE4_NRDCOB",cNrdCob } )
			AaDd(aDadBE4,{"BE4_TIPFAT",cTipFat } )
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Qtd diarias autorizadas / Solicitada								     Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If !lEvolu
				AaDd(aDadBE4,{"BE4_DIASSO",PLSRETDAD( aDados,"QDISOL",nQtdDiAut)  } )
				AaDd(aDadBE4,{"BE4_DIASIN",nQtdDiAut })
			Else
				If BE4->(FieldPos("BE4_DIASPR")) > 0
					AaDd(aDadBE4,{"BE4_DIASPR",nQtdDiAut})
				EndIf
			EndIf
			AaDd(aDadBE4,{"BE4_QTDEVE",Len(aItens)})
			AaDd(aDadBE4,{"BE4_GUIIMP","0"})
			AaDd(aDadBE4,{"BE4_GRPINT",cGrpInt } )
			AaDd(aDadBE4,{"BE4_TIPINT",cTipInt } )
			AaDd(aDadBE4,{"BE4_PADINT",IIf(!Empty(cPadInt),cPadInt,GetNewPar("MV_PLPADIN","01"))})
			AaDd(aDadBE4,{"BE4_PRVINT",PLSRETDAD( aDados,"DATPRVINT",dDataBase ) } )
			AaDd(aDadBE4,{"BE4_DATPRO",dDatPro})
			AaDd(aDadBE4,{"BE4_HORPRO",cHora})

			If BE4->( FieldPos("BE4_INDCLI") ) > 0
				AaDd(aDadBE4,{"BE4_INDCLI",cIndCli } )
			EndIf
			If BE4->( FieldPos("BE4_PROATE") ) > 0
				AaDd(aDadBE4,{"BE4_PROATE",cProtoc})
			EndIf
			
			// AlteraГУes do PTU Online 6.0
			AaDd(aDadBE4,{"BE4_GUIJUR",Iif(cGuiJur == 'S', '1','0') } )
			
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё PE para manipulacao dos dados que serao gravados no cabecalho da guia    Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If ExistBlock("PLCABXMOV")
			aRetPECab := ExecBlock("PLCABXMOV",.F.,.F.,{aDadBEA,aDadBE4} )
			If len(aRetPECab) > 0
				aDadBEA := aRetPECab[1]
				aDadBE4 := aRetPECab[2]
			EndIf
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Ajusta os Itens da matriz adadite para acos							     Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If Len(aCols) == 0
			aVetTrab := {}
			aTrbDF   := {}
			For nY := 1 To Len(aDadIte)
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Verifica se o procedimento existe										 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				AaDd(aCols, Array(Len(aHeader)+1) )
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Marca como nao deletado												     Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				aCols[ Len(aCols),Len(aCols[Len(aCols)]) ] := .F.
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Ajusta aCols															 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				For nX := 1 To Len(aDadIte[nY])
					nPos := PLRETPOS(aDadIte[nY,nX,1],aHeader,.F.)
					If nPos > 0
						aCols[Len(aCols),nPos] := aDadIte[nY,nX,2]
					EndIf
				Next
				AaDd(aVetTrab,0)

				If cTipo == "4"
					cSeq   := PLSRETDAD(aDadIte[nY],"BE2_SEQUEN")
					cDente := PLSRETDAD(aDadIte[nY],"BE2_DENREG")
					cFace  := PLSRETDAD(aDadIte[nY],"BE2_FADENT")
					cCodPad:= PLSRETDAD(aDadIte[nY],"BE2_CODPAD")
					cCodPro:= PLSRETDAD(aDadIte[nY],"BE2_CODPRO")
					AaDd(aDadDF,Array( Len(aCabDF)+1))

					aDadDF[ Len(aDadDF),Len(aDadDF[Len(aDadDF)]) ] := .F.

					If ( nPosRet := PLRETPOS("BYS_SEQUEN",aCabDF,.F.) ) > 0
						aDadDF[ Len(aDadDF),nPosRet ] := cSeq
					EndIf

					If ( nPosRet := PLRETPOS("BYS_CODIGO",aCabDF,.F.) ) > 0
						aDadDF[ Len(aDadDF),nPosRet ] := cDente
					Endif

					If B04->(MsSeek(XFILIAL("B04")+cDente))
						If ( nPosRet := PLRETPOS("BYS_DESCRI",aCabDF,.F.) ) > 0
							aDadDF[ Len(aDadDF),nPosRet ] := B04->B04_DESCRI
						EndIf
						If ( nPosRet := PLRETPOS("BYS_TIPO",aCabDF,.F.) ) > 0
							aDadDF[ Len(aDadDF),nPosRet ]   := B04->B04_TIPO
						EndIf
						If ( nPosRet := PLRETPOS("BYS_SEGMEN",aCabDF,.F.) ) > 0
							aDadDF[ Len(aDadDF),nPosRet ] := B04->B04_SEGMEN
						EndIf
						If ( nPosRet := PLRETPOS("BYS_DESSEG",aCabDF,.F.) ) > 0
							aDadDF[ Len(aDadDF),nPosRet ] := B04->B04_DESSEG
						EndIf
						If ( nPosRet := PLRETPOS("BYS_M_ARCO",aCabDF,.F.) ) > 0
							aDadDF[ Len(aDadDF),nPosRet ] := B04->B04_M_ARCO
						EndIf
						If ( nPosRet := PLRETPOS("BYS_DESARC",aCabDF,.F.) ) > 0
							aDadDF[ Len(aDadDF),nPosRet ] := B04->B04_DESARC
						EndIf
					EndIf

					If ( nPosRet := PLRETPOS("BYS_FACES",aCabDF,.F.) ) > 0
						aDadDF[ Len(aDadDF),nPosRet ] := cFace
					EndIf
					If ( nPosRet := PLRETPOS("BYS_CODPAD",aCabDF,.F.) ) > 0
						aDadDF[ Len(aDadDF),nPosRet ] := cCodPad
					EndIf
					If ( nPosRet := PLRETPOS("BYS_CODPSA",aCabDF,.F.) ) > 0
						aDadDF[ Len(aDadDF),nPosRet ] := cCodPro
					EndIf
					AaDd(aTrbDF,0)
				EndIf
			Next
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se tem algum procedimento												 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If Len(aCols) > 0
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Criticas																 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If Len(aCriticas) > 0
				PLSDADCRI("BEG",aCriticas,aCabCri,aDadCri,aTrbCri,"BEG_SEQUEN","BEG_CODGLO","BEG_DESGLO","BEG_INFGLO",IIF(lPtuOnline .And. BEG->( FieldPos("BEG_CODEDI") ) > 0,"BEG_CODEDI",NIL))
			EndIf
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Transacao online														 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If ! Empty(cNomUsrIE)
				BA1->(RecLock("BA1",.F.))
				BA1->BA1_NOMUSR := cNomUsrIE
				BA1->(MsUnLock())
			Endif
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Inicia a Transacao													     Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			Begin Transaction
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Exclui Liberacao													     Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If lAprovLib
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Posiciona na liberacao original											 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					BEA->( DbGoTo( nRecBEALIB ) )
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Se for total atualiza o cabecalho da liberacao tb						 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If cTpLibToAut == "T"
						PLSATUCS()
					EndIf
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Posiciona na liberacao											    			  Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					aIndDelCols:= {}
					nPosSeqMov := PLRETPOS("BE2_SEQUEN",aHeader,.F.)
					nPosCodPad := PLRETPOS("BE2_CODPAD",aHeader,.F.)
					nPosCodPro := PLRETPOS("BE2_CODPRO",aHeader,.F.)
					nPosQtdPro := PLRETPOS("BE2_QTDPRO",aHeader,.F.)
					nPosDenPro := PLRETPOS("BE2_DENREG",aHeader,.F.)
					nPosFacPro := PLRETPOS("BE2_FADENT",aHeader,.F.)

					If nPosCodPad > 0 .And. nPosCodPro > 0

						if len(aEventosAut) > 0
							
							//Cria um clone do array de itens autorizados para criaГЦo de um flag no mesmo 
							aSlvAut := aClone(aEventosAut) 
							
							//Adiciona o flag de leitura em cada item
							for nAut := 1 to Len(aSlvAut)
								aAdd(aSlvAut[nAut],.F.)
							next
							
							//Inicia a busca dos itens incluidos na BE2 para consumo de saldo
						For nFor := 1 To Len(aCols)

								//Zera o indice para a busca do proximo item
								nPos := 0
								
								/*
								aSlvAut:
								[01] - cSeqMov
								[02] - cCodPad
								[03] - cCodPro
								[04] - nQtdSol
								[05] - cDescri
								[06] - nQtdAut
								[07] - cDente
								[08] - cFace
								[09] - ""
								[10] - cSlvPad
								[11] - cSlvPro
								[12] - Processado?
								*/
								
								//Verifica se o procedimento atual do aCols esta contido nos itens autorizados e se o mesmo nЦo foi consumido
								nPos := Ascan(aSlvAut,{|x| (AllTrim(x[2]) + AllTrim(x[3]) + AllTrim(x[07]) + AllTrim(x[08]) == AllTrim(aCols[nFor,nPosCodPad]) + AllTrim(aCols[nFor,nPosCodPro]) + AllTrim(aCols[nFor,nPosDenPro]) + AllTrim(aCols[nFor,nPosFacPro]) .And. !x[12])})
	
								If nPos > 0
									//Marca como lido
									aSlvAut[nPos][12] := .T.
									
									//Retorna o indice do item no aAutItens
								nPos := Ascan(aAutItens,{|x| AllTrim(x[2])+AllTrim(x[3])+AllTrim(x[15])+AllTrim(x[16]) == AllTrim(aCols[nFor,nPosCodPad])+AllTrim(aCols[nFor,nPosCodPro])+AllTrim(aCols[nFor,nPosDenPro])+AllTrim(aCols[nFor,nPosFacPro])})
									
									If nPos > 0 .And. aAutItens[nPos,8] .And. aAutItens[nPos,7] > 0
									BE2->( DbGoTo(aAutItens[nPos,7]) )
									nRecBE2 := aAutItens[nPos,7]

									nSaldo  := aAutItens[nPos,5]
									cStaLib := Iif(nSaldo==0,"2","1")

										PLSATUSS(nil,.T.,.T.,nSaldo,cStaLib,,,,,nRecBE2,,,,)
									EndIf

									If nPos > 0 .And. !aAutItens[nPos,8]
									AaDd(aIndDelCols,nFor)
								EndIf
									
							EndIf
						Next
						endif
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Deleta cols																 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If Len(aIndDelCols) > 0
							aCloneCols := aClone(aCols)
							For nFor := 1 To Len(aCloneCols)
								If Ascan(aIndDelCols,nFor) > 0
									nSize := Len(aCols)
									If Len(aCols) >= nFor
										aDel(aCols,nFor)
									Endif
									If Len(aCols)+1 >= (nSize-1)
										aSize(aCols,nSize-1)
									Endif
									nSize := Len(aVetTrab)
									If Len(aVetTrab) >= nFor
										aDel(aVetTrab,nFor)
									Endif
									If Len(aVetTrab)+1 >= (nSize-1)
										aSize(aVetTrab,nSize-1)
									Endif
								Endif
							Next
						Endif
					Else
						Conout("PLSXMOV -> Erro controlado PLSXMOV - Campos BE2_CODPAD e BE2_CODPRO. Campos devem estar em uso no SX3.")
					Endif
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Exclui guia e o contas												     Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If cTpLibToAut == "T"
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Exclui guia																 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					aRet090 := PLSA090Grv( aColsLib,aHeaderLib,{},K_Excluir,aVetTrabLib,{},cMatric,dDatPro,cHora,"1",cAno,;
							cMes,cTipGui,.F.,/*aDadCri*/,/*aCabCri*/,/*aTrbCri*/,/*lAutori*/,/*cTipoRotEsp*/,;
							/*cCodLDP*/,/*lReanaliza*/,/*cFiltro*/,/*cKey*/,lforBlo,/*lVeioComu*/,lNMudFase,;
							/*cAliasIte*/,/*cAliasCri*/,/*lAjusta*/,/*lEvolu*/,/*aDadBE4*/,/*lGerSenha*/,lWeb,;
							/*aDadB43*/,/*aCabB43*/,/*aTrbB43*/,/*oBrwEven*/,.F.,/*oBrwB47*/,/*cAliasCab*/,;
							/*lReembolso*/,/*oBrwB46*/,/*oBrwB44*/,lIncNeg,/*cObsoleto*/,lSolicit,cTipoGrv,;
							aDadDF,aCabDF,aTrbDF,nil,nil,nil,nil,NIL,NIL,NIL,NIL,NIL,lEvoSADT,IIF(lPtuOnline,"3",nil),;
							/*lProtoc*/,/*aPartic*/,/*aColsB4B*/,/*aHeaderB4B*/,/*aVetB4B*/,/*cNumLibOd*/,/*lRecGlo*/,/*lPTUOnSol*/,/*cObsEvo*/,;
							/*nNrSeqTR*/,/*cSenhaOpe*/,/*cOpeSolPTU*/,/*cNewAut*/,/*lPtuOnline*/,/*aCampCust*/,dValSen)                       
					lProRadio := aRet090[12]	                    
				EndIf
			EndIf
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Quando for Total a acols de gravacao tem que ser a mesma da lib			 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If Len(aColsLib) > 0 .And. cTpLibToAut == "T"

				cCampos := PLSA090Fld(cTipo)
				nPosSeq := PLRETPOS("BE2_SEQUEN",aHeaderLib,.F.)
				nPosPad := PLRETPOS("BE2_CODPAD",aHeaderLib,.F.)
				nPosPro := PLRETPOS("BE2_CODPRO",aHeaderLib,.F.)
				nPosDen := PLRETPOS("BE2_DENREG",aHeaderLib,.F.)
				nPosFac := PLRETPOS("BE2_FADENT",aHeaderLib,.F.)

	            If nPosSeq>0 .And. nPosPad>0 .And. nPosPro>0
					For nI:=1 To Len(aCols)
						If ( nPosRet := PLRETPOS("BE2_SEQUEN",aHeader,.F.) ) > 0
							cSeq := aCols[nI,nPosRet]
						EndIf
						If ( nPosRet := PLRETPOS("BE2_CODPAD",aHeader,.F.) ) > 0
							cCodPad	:= aCols[nI,nPosRet]
						EndIf
						If ( nPosRet := PLRETPOS("BE2_CODPRO",aHeader,.F.) ) > 0
							cCodPro	:= aCols[nI,nPosRet]
						EndIf
						If ( nPosRet := PLRETPOS("BE2_DENREG",aHeader,.F.) ) > 0
							cCodDen	:= aCols[nI,nPosRet]
						EndIf
						If ( nPosRet := PLRETPOS("BE2_FADENT",aHeader,.F.) ) > 0
							cCodFac	:= aCols[nI,nPosRet]
						EndIf

						If Len(aRetLib[4]) ==  Len(aAutItens)
							nPosCol := Ascan(aColsLib,{|x| AllTrim(x[nPosSeq]+x[nPosPad]+x[nPosPro]) == AllTrim(cSeq+cCodPad+cCodPro) })
						Else
							nPosCol := Ascan(aColsLib,{|x| Alltrim(x[nPosPad])+Alltrim(x[nPosPro])+Alltrim(x[nPosDen])+Alltrim(x[nPosFac]) == AllTrim(cCodPad)+Alltrim(cCodPro)+Alltrim(cCodDen)+Alltrim(cCodFac) })
						EndIf
						If nPosCol>0
							For nY:=1 To Len(aHeader)
								If !( AllTrim(aHeader[nY,2]) $ cCampos)
									Loop
								EndIf

								nPos := PLRETPOS(AllTrim(aHeader[nY,2]),aHeaderLib,.F.)
								If nPos > 0 .and. AllTrim(aHeader[nY,2]) <> "BE2_QTDPRO" .and. AllTrim(aHeader[nY,2]) <> "BE2_VLRAPR" .and. AllTrim(aHeader[nY,2]) <> "BE2_VIA"
									aCols[nI,nY] := aColsLib[nPosCol,nPos]
								EndIf

							Next
						Endif
						//na execucao de uma sadt o saldo tem q ser zero, so tem q atualizar o saldo da liberacao
						If PLRETPOS("BE2_SALDO",aHeader,.F.) > 0 .And. PLRETPOS("BE2_QTDSOL",aHeader,.F.)> 0 .And. PLRETPOS("BE2_QTDPRO",aHeader,.F.) > 0
							aCols[nI,PLRETPOS("BE2_SALDO",aHeader,.F.)] := If(!Empty(cNumLib) .and. (lInter .or. lEvolu .or. lHonor),Acols[nI,PLRETPOS("BE2_QTDSOL",aHeader,.F.)]-Acols[nI,PLRETPOS("BE2_QTDPRO",aHeader,.F.)],0)
				    	EndIf
				    	
				    	//na execuГЦo, caso tenha sido incluМda a via de acesso, a porcentagem do valor da 
				    	//via tambИm deve ser atualizada de acordo com o cadastro (Tab. BGR)
				    	If PLRETPOS("BE2_VIA",aHeader,.F.) > 0 .And. PLRETPOS("BE2_PERVIA",aHeader,.F.) > 0 .And. !Empty(aCols[nI,PLRETPOS("BE2_VIA",aHeader,.F.)])
				    		aCols[nI,PLRETPOS("BE2_PERVIA",aHeader,.F.)] := 0
				    		BGR->( DbSetOrder(1) )//BGR_FILIAL + BGR_CODINT + BGR_CODVIA
				    		If BGR->(MsSeek(xFilial("BGR")+PlsIntPad()+aCols[nI,PLRETPOS("BE2_VIA",aHeader,.F.)]))
				    			aCols[nI,PLRETPOS("BE2_PERVIA",aHeader,.F.)] := BGR->BGR_PERC
				    		EndIf
				    	EndIf
					Next
				Else
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
					//Ё Se gera log caixa preta
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
					If lWLIO
						PlsLogFil(Space(03)+"CAMPOS NAO ENCONTRADOS PLRETPOS - BE2_SEQUEN,BE2_CODPAD,BE2_CODPRO" ,__PLSFLOGX)
					EndIf
				EndIf
			EndIf
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Fim da Transacao														 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			End Transaction
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Altera SITUAC para guia de PTU                                       	 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If !lOkVerPTU
				cSituacPTU := "3"
			EndIf

			If lOnLine .And. Empty(cSituacPTU) .And. !Empty(cAutori)
				If cAutori == "1" .Or. cAutori == "2"
					cSituacPTU := "1"
			    Else
				    cSituacPTU := "3"
			    EndIf
			EndIf
			
			//Preenche o aCols B4B para gravacao dos executantes da guia via portal.
			If cTipo == '2' .And. lWeb 
				
				For nFor2 := 1 To Len(aItens)
					aTpPar  := PLSRETDAD(aItens[nFor2],"ATPPAR",{})
					
					If Len(aTpPar) > 0
						aAdd(aTpPart, aTpPar)
					EndIf
				Next
				
				Store Header "B4B" TO aHeaderB4B For .T.
				
				// Retorna indice dos campos no aHeader
				nPosSequen	:= Ascan(aHeaderB4B,{|x| AllTrim(x[2]) == "B4B_SEQUEN"})
				nPosOpemov	:= Ascan(aHeaderB4B,{|x| AllTrim(x[2]) == "B4B_OPEMOV"})
				nPosGraupa	:= Ascan(aHeaderB4B,{|x| AllTrim(x[2]) == "B4B_GRAUPA"})
				nPosSicons	:= Ascan(aHeaderB4B,{|x| AllTrim(x[2]) == "B4B_SICONS"})
				nPosNucons	:= Ascan(aHeaderB4B,{|x| AllTrim(x[2]) == "B4B_NUCONS"})
				nPosUfcons	:= Ascan(aHeaderB4B,{|x| AllTrim(x[2]) == "B4B_UFCONS"})
				nPosNomprf	:= Ascan(aHeaderB4B,{|x| AllTrim(x[2]) == "B4B_NOMPRF"})
				nPosCodCgc	:= Ascan(aHeaderB4B,{|x| AllTrim(x[2]) == "B4B_CGC"})  
				nPosCdpfpr	:= Ascan(aHeaderB4B,{|x| AllTrim(x[2]) == "B4B_CDPFPR"})
				nPosCodesp	:= Ascan(aHeaderB4B,{|x| AllTrim(x[2]) == "B4B_CODESP"})
				
				For nI1 := 1 To LEN(aTpPart)
					
					For nI2 := 1 To Len(aTpPart[nI1])

						//Faz o De/Para
						
						//CBOS
						aAuxB4B := Array(Len(aHeaderB4B))
						if !Len(AllTrim(aTpPart[nI1][nI2][11])) > 3 
							cCodCbos := Posicione('BAQ',1,xFilial("BAQ") + PLSIntPad() + aTpPart[nI1][nI2][11],'BAQ_CBOS')
						else
							cCodCbos := aTpPart[nI1][nI2][11]
						endif
						
						//Grau de Participacao
						cGrauPar := AllTrim(PLSVARVINC("35","BWT",aTpPart[nI1][nI2][1]))
						if empty(cGrauPar)
							cGrauPar := aTpPart[nI1][nI2][1]
						endif
						
						aAuxB4B[nPosSequen] := aTpPart[nI1][nI2][10] 	
						aAuxB4B[nPosOpemov] := cOpeMov
						aAuxB4B[nPosGraupa] := cGrauPar
						aAuxB4B[nPosSicons] := aTpPart[nI1][nI2][5]
						aAuxB4B[nPosNucons] := aTpPart[nI1][nI2][4]
						aAuxB4B[nPosUfcons] := aTpPart[nI1][nI2][6]
						aAuxB4B[nPosNomprf] := aTpPart[nI1][nI2][9]
						aAuxB4B[nPosCodCgc] := aTpPart[nI1][nI2][2]
						aAuxB4B[nPosCdpfpr] := aTpPart[nI1][nI2][7]
						aAuxB4B[nPosCodesp] := cCodCbos
						
						aAdd(aAuxB4B, .F.)
				
						aAdd(aColsB4B, aClone(aAuxB4B))
						
						PlsFreArr(@aAuxB4B)
					Next
				Next
				aVetB4B := {0}
			EndIf 
			   
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Gravacao																 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aRet090 := PLSA090Grv(aClone(aCols),aClone(aHeader),aDadBEA,K_Incluir,aClone(aVetTrab),{},aDadUsr[2],dDatPro,cHora,"1",cAno,;
					cMes,cTipGui,lInter,aDadCri,aCabCri,aTrbCri,/*lAutori*/,cOrigem,cCodLDP,;
					iIf(len(aEventosNeg)>0 .And. lIncNeg,.T.,lReanaliza),/*cFiltro*/,/*cKey*/,lForBlo,lVeioComu,lNMudFase,;
					/*cAliasIte*/,/*cAliasCri*/,.T.,lEvolu,aDadBE4,lGerSenha,lWeb,/*aDadB43*/,/*aCabB43*/,/*aTrbB43*/,;
					/*oBrwEven*/,/*lExcluiAte*/,/*oBrwB47*/,/*cAliasCab*/,/*lReembolso*/,/*oBrwB46*/,/*oBrwB44*/,;
					lIncNeg,/*cObsoleto*/,lSolicit,cTipoGrv,aDadDF,aCabDF,aTrbDF,aDaSenPro,lGuiHoRe,/*aMatBd6*/,/*aMatCom*/,;
					/*lResInt*/,/*cAliasCmp*/,iIf(cTipo=="4",.T.,nil),cNumLib,cArqImp,lEvoSadt,IIF(!Empty(cSituacPTU),cSituacPTU,nil),/*lProtoc*/,;
					/*aPartic*/,aColsB4B,aHeaderB4B,aVetB4B,/*cNumLibOd*/,/*lRecGlo*/,lPTUOnSol,/*cObsEvo*/,/*nNrSeqTR*/,/*cSenhaOpe*/,;
					cOpeSol, cNewAut,lPtuOnline,aCampCust,dValSen)                                                            
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Fecha Semaforo														     Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			DbCommitAll()
			lProRadio := aRet090[12]
			//Conclui um protocolo    
   			If !Empty(cProtoc) 
   			
   				gerRegB00(cProtoc,,IIf(lInter,'BE4','BEA'),,,BEA->(BEA_OPEMOV + BEA_CODEMP + BEA_MATRIC + BEA_TIPREG + BEA_DIGITO),,,,,,,,,,,,,,.T.) // Gera registro na B00    				
   				If !Empty(cNrSeqTR)
	   				B00->(Reclock("B00",.F.))
					B00->B00_NRTROL := cNrSeqTR
					B00->(MsUnlock()) 
				Endif	
	   			P773AutCon(IIf(lInter,'BE4','BEA'),cProtoc,BEA->(BEA_OpeMov+BEA_AnoAut+BEA_MesAut+BEA_NumAut)) //Atualiza a guia com o nЗmero do protocolo
   		
  				//Complementa a guia em um job
	   			If GetNewPar("MV_PL395WS","0") == "1"  .And. !Empty(cNrSeqTR) .And. lOnLine .And. !lAprovLib .And. lOkVerPTU .And. PLSALIASEX("B4J")
					aThreads := {}
	   				StartJob("PLRCOMPRWB",GetEnvServer(),.F.,cEmpAnt,cFilAnt,aThreads,B00->(Recno()) ) 
	   			EndIf
  			EndIf
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Alimenta participacao para o hm quando na execucao do importacao xml 	   			   Ё
			//Ё Somente quando for raio-x o indicado para este tipo de evente vir em uma guia separada Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If Len(aTpParG) > 0 .And. cTipo == '2'

				cNumPeg := BEA->(BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI)

				BD6->( DbSetOrder(6) )//BD6_FILIAL + BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO + BD6_ORIMOV + BD6_CODPAD + BD6_CODPRO
				For nFor2 := 1 To Len(aItens)
					cCodPad := PLSRETDAD(aItens[nFor2],"CODPAD")
					cCodPro := PLSRETDAD(aItens[nFor2],"CODPRO")
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Posiciona no bd6														 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					BD6->( MsSeek(xFilial("BD6")+cNumPeg+"1"+cCodPad+cCodPro) )
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Define participacao no bd7												 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					PLSPARBD7(cNumPeg+BD6->(BD6_ORIMOV+BD6_SEQUEN),aUnMed,aTpParG,cLocalExec,cTipoGrv)
				Next
			EndIf

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Alimenta participacao para o hm quando na execucao do importacao xml 	   			   Ё
			//Ё Somente quando for raio-x o indicado para este tipo de evente vir em uma guia separada Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If cTipo == '2'

				cNumPeg := BEA->(BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI)

				BD6->( DbSetOrder(6) )//BD6_FILIAL + BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO + BD6_ORIMOV + BD6_CODPAD + BD6_CODPRO
				For nFor2 := 1 To Len(aItens)
					cCodPad := PLSRETDAD(aItens[nFor2],"CODPAD")
					cCodPro := PLSRETDAD(aItens[nFor2],"CODPRO")
					aTpPar  := PLSRETDAD(aItens[nFor2],"ATPPAR",{})
					If len(aTpPar) > 0
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Posiciona no bd6														 Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						BD6->( MsSeek(xFilial("BD6")+cNumPeg+"1"+cCodPad+cCodPro) )
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Define participacao no bd7												 Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						PLSPARBD7(cNumPeg+BD6->(BD6_ORIMOV+BD6_SEQUEN),aUnMed,aTpPar,cLocalExec,cTipoGrv)
					EndIf
				Next
			EndIf

		Else
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			//Ё Se gera log caixa preta
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			If lWLIO
				PlsLogFil(Space(03)+"NENHUM PROCEDIMENTO ENCONTRADO NA MATRIZ ACOLS" ,__PLSFLOGX)
				PlsLogFil("",__PLSFLOGX)
			EndIf
		EndIf
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Transacoes online														 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lIncUso
		aEventosAut := {}
	EndIF
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Reanaliza																 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lRetVPF .And. lReanaliza
		BD6->( DbSetOrder(1) )//BD6_FILIAL + BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO + BD6_ORIMOV + BD6_SEQUEN + BD6_CODPAD + BD6_CODPRO
		If BD6->(MsSeek(xFilial("BD6")+BEA->(BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI+BEA_ORIMOV)))
			While ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == ;
					xFilial("BD6")+BEA->(BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI+BEA_ORIMOV)

				If BD6->BD6_VLRTPF > 0 .And. BD6->BD6_BLOCPA <> "1" .And. Len(aEventosAut) > 0
					nPos := Ascan(aEventosAut,{|x| x[1] == BD6->BD6_SEQUEN })
					If nPos > 0
						nVlrTPF += BD6->BD6_VLRTPF
					EndIf
				EndIf

				nPos := Ascan(aItens,{|x| alltrim(PLSRETDAD(x,"CODPAD")) == alltrim(BD6->BD6_CODPAD) .AND. alltrim(PLSRETDAD(x,"CODPRO")) == alltrim(BD6->BD6_CODPRO) })
				If nPos > 0
					cSlvPad := PLSRETDAD(aItens[nPos],"SLVPAD",'')
					cSlvPro := PLSRETDAD(aItens[nPos],"SLVPRO",'')
					If !Empty(cSlvPad)
							BD6->(Reclock("BD6",.F.))
							BD6->BD6_SLVPAD := cSlvPad
							BD6->BD6_SLVPRO := cSlvPro
							BD6->(MsUnlock())
					Endif
				Endif
				BD6->(DbSkip())
			EndDo
			If nVlrTPF>0 .And. Len(aEventosAut) > 0
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				//Ё Se gera log caixa preta
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				If lWLIO
					PlsLogFil(Space(03)+ "",__PLSFLOGX)
					PlsLogFil(Space(03)+ "VALOR APRESENTADO DOS ITENS AUTORIZADOS, AJUSTADO COM BASE NO BD6_VLRTPF!",__PLSFLOGX)
				EndIf
			EndIf
		EndIf
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Na evolucao existe a necessidade da senha por procedimento				 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lEvolu
		For nI:=1 To Len(aDaSenPro)
			If ( nPos := Ascan(aEventosAut,{|x| x[1]+x[2]+x[3] == aDaSenPro[nI,1] }) ) > 0
				aEventosAut[nPos,9] := aDaSenPro[nI,2]
			EndIf
		Next
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Gravacao das criticas em um arquivo de controle...                       Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If !Len(aEventosAut) > 0 .And. GetNewPar("MV_PLSGRVC","1") == "1"
		cRetCriMv := PLSGRVAUN(.F.,"",cMatric,dDatPro,cHora,cOpeMov,cCidPri,cCodRda,cOpeSol,cCdPFSO,cCodEsp,aItens,aCriticas,cLocalExec,cTipoGrv)
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Monta retorno da funcao... quando for servico tb deve ser exibida        Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If cRetGui == "1" .And. cSomInt <> "1"
		cMsgClient := STR0027 //"Guia valida com autorizacao da empresa anexa"
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Coloca no procedimento original os procedimentos originais				 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If Len(aMatTroca) > 0
	   For nFor:=1 To Len(aMatTroca)
			If Len(aCriticas) > 0
				If ( nPos := Ascan(aCriticas,{|x| AllTrim(x[1]+x[4]+x[5]+x[6]+x[7]) == AllTrim(aMatTroca[nFor,1]+aMatTroca[nFor,2]+aMatTroca[nFor,4]+aMatTroca[nFor,5]+aMatTroca[nFor,6]) } ) ) > 0
					aCriticas[nPos,5] := aMatTroca[nFor,3]
				EndIf
			EndIf
			If Len(aEventosAut) > 0
				If ( nPos := Ascan(aEventosAut,{|x| AllTrim(x[1]+x[2]+x[3]+x[7]+x[8]) == AllTrim(aMatTroca[nFor,1]+aMatTroca[nFor,2]+aMatTroca[nFor,4]+aMatTroca[nFor,5]+aMatTroca[nFor,6]) } ) ) > 0
					aEventosAut[nPos,3] := aMatTroca[nFor,3]
				EndIf
			EndIf
			If Len(aEventosNeg) > 0
				If ( nPos := Ascan(aEventosNeg,{|x| AllTrim(x[1]+x[2]+x[3]+x[7]+x[8]) == AllTrim(aMatTroca[nFor,1]+aMatTroca[nFor,2]+aMatTroca[nFor,4]+aMatTroca[nFor,5]+aMatTroca[nFor,6]) } ) ) > 0
					aEventosNeg[nPos,3] := aMatTroca[nFor,3]
				EndIf
			EndIf
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			//Ё Se gera log caixa preta
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			If lWLIO
				If lLogTro
			   	   	lLogTro := .F.
				    PlsLogFil(Space(03)+"RETORNADO O CODIGO ORIGINAL ( MV_PLSTRCO REFERENTE AO BR8_CODEDI )" ,__PLSFLOGX)
				    PlsLogFil(Space(03),__PLSFLOGX)
				EndIf
			    PlsLogFil(Space(03)+"TROCA - "+aMatTroca[nFor,4]+" ORIGINAL - "+aMatTroca[nFor,3],__PLSFLOGX)
			EndIf
	   Next
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Numero de autorizacao de retorno										 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If (lImpXml .or. lImpTxt) .and. cTipGui $ "01#02#05#06#04"
	cAutRet := 	cNumGuiH
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Eventos Autorizados
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	AaDd(aEventosAut,{'001','00','000000',0,'',0,'','',""})
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Informacoes para importacao de HONORARIO
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	cDesc := ""
	BCL->(DbSetORder(1))
	If BCL->(MsSeek(xFilial('BCL')+cOpeMov+cTipGui))
		cDesc := BCL->BCL_DESCRI
	Endif

	AaDd(aMatInf,{"TIPO DE GUIA",cDesc})
	aaDd(aMatInf, {'ORIGEM' , Iif(cOrigem=='1','EXECUCAO','SOLICITACAO') } )

	AaDd(aMatInf, {Replicate('-',60) , "NIL" } )
	AaDd(aMatInf, {'CONTRATADO' , "NIL" } )
	AaDd(aMatInf, {'OPE. RDA' , cOpeMov } )
	AaDd(aMatInf, {'COD. RDA' , cCodRda } )

	AaDd(aMatInf, {'LOCAL ATENDIMENTO', cDesLocPro } )
	AaDd(aMatInf, {'LOCAL DIGITACAO', BD5->BD5_CODLDP } )
	AaDd(aMatInf, {'PROTOCOLO', BD5->BD5_CODPEG } )
	AaDd(aMatInf, {'GUIA', BD5->BD5_NUMERO } )
	AaDd(aMatInf, {'NUM. GUIA PRESTADOR ', cNumImp } )
	AaDd(aMatInf, {'NUM. SOLICITACAO ', cNumSol } )

	AaDd(aMatInf, {Replicate('-',60) , "NIL" } )

	AaDd(aMatInf, {'MATRICULA' , cMatric } )
	AaDd(aMatInf, {'NOME USU.' , Upper(cNomUsrCar) } )
	AaDd(aMatInf, {'VIA CARTцO' , cViaCartao } )

 	AaDd(aMatInf, {'CID' , cCidPri } )
	If !Empty(cCidPri)
		AaDd(aMatInf, {Replicate('-',60) , "NIL" } )
	EndIf

	nVAprTot := 0
	For nFor := 1 To Len(aItens)
		nVlrApr	:= PLSRETDAD(aItens[nFor],"VLRAPR",0)
		nVAprTot+= nVlrApr
	Next
	AaDd(aMatInf, {'VALOR TOTAL APR', AllTrim( Str(nVAprTot) ) } )

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Ponto de entrada para implementacao de mais informacoes para o log do xmlЁ
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  ExistBlock("PLSXMINF")
		aMatInf := ExecBlock("PLSXMINF",.F.,.F.,{aDados,aItens,aMatInf} )
	EndIf

ElseIf lHonor
	If Len(aRetHon)>0
		cAutRet := 	aRetHon[2]+aRetHon[3]+aRetHon[4]+aRetHon[5]
	EndIf
ElseIf nRecBeaIni <> BEA->(Recno()) .And. lInter
	cAutRet := BEA->(BEA_OPEMOV+BEA_ANOINT+BEA_MESINT+BEA_NUMINT)
ElseIf lEvolu
	cAutRet := BEA->(BEA_OPEMOV+BEA_ANOINT+BEA_MESINT+BEA_NUMINT)
ElseIf lFindRes
	cAutRet := BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT)
ElseIf nRecBeaIni <> BEA->(Recno())
	cAutRet := BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT)
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se Ptu Online verifica informacacoes adicionais							 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lPtuOnline
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Tipo de acomodacao que o beneficiario tem direito               		 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	AaDd(aMatInf,Space(1)+"C")//Padrao nao se aplica
	If len(aDadUsr) > 0
		BI3->(DbSetOrder(1))//BI3_FILIAL + BI3_CODINT + BI3_CODIGO + BI3_VERSAO
		If BI3->(DbSeek(xFilial("BI3")+PlsIntPad()+aDadUsr[11]+aDadUsr[12]))
			BI4->(DbSetOrder(1))//BI4_FILIAL + BI4_CODACO
			If BI4->(DbSeek(xFilial("BI4")+BI3->BI3_CODACO))
				If BI4->( FieldPos("BI4_CODEDI") ) > 0
					aMatInf[1] := IIF(BI4->BI4_CODEDI == "2",Space(1)+"A",Space(1)+"B")
				EndIf
			EndIf
		EndIf
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Informa Data de Internacao     					                		 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lInter .And. len(aEventosAut) > 0
		aArea := GetArea()
		PLSA92DtIn(.F.,Date(),Left(Time(),5),.T.)
		lGerSenha := .T.
		RestArea(aArea)
	EndIf
EndIf

If lGerSenha .And. len(aDadUsr) > 44 .And. GetNewPar("MV_PLSUNI","1") == "1" .And. (aDadUsr[45] <> PlsIntPad() .Or. BEA->BEA_TIPPRE == GetNewPar("MV_PLSTPIN","OPE"))
	dDatRet := dDatabase+GetNewPar("MV_PLPRZPT",30)
	If lInter .And. BE4->( FieldPos("BE4_DATVAL") ) > 0  .and. !Empty(BE4->BE4_DATVAL)
		dDatRet := BE4->BE4_DATVAL			
	elseIf BEA->( FieldPos("BEA_VALSEN") ) > 0  .and. !Empty(BEA->BEA_VALSEN)
   		dDatRet := BEA->BEA_VALSEN
	Endif 
Else
	dDatRet := dDatabase+GetNewPar("MV_PLPRZLB",30)
EndIf

aStatAut := RetSx3Box( X3CBox( Posicione('SX3',2,"BEA_STATUS",'X3_CBOX') ),,,1 )
If 	BEA->BEA_STATUS $ "4|5" // 4=Aguardando finalizacao atendimento;5=Aguardando Liq. Titulo a Receber
	cStatAut := aStatAut[aScan(aStatAut,{|x| x[2] == BEA->BEA_STATUS}),3]
ElseIf Len(aEventosAut)>0 .and.  Len(aEventosNeg)= 0 	// 1=Autorizada;
	cStatAut := aStatAut[aScan(aStatAut,{|x| x[2] == '1'}),3]
ElseIf Len(aEventosAut)>0 .and.  Len(aEventosNeg)> 0 // 2=Autorizada Parcialmente
	cStatAut := aStatAut[aScan(aStatAut,{|x| x[2] == '2'}),3]
ElseIf Len(aEventosAut)=0 .and.  Len(aEventosNeg)> 0 // 3=Nao Autorizada
	cStatAut := aStatAut[aScan(aStatAut,{|x| x[2] == '3'}),3]
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Retorno																	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aRetorno := {Len(aEventosAut)>0,;																//1
			 cAutRet,; 																			//2
			 Iif((nRecBeaIni<>BEA->(Recno()) .Or. lFindRes .Or. lEvolu) .And. !lHonor, IIF((lPTUONLINE),BEA->BEA_NRAOPE,BEA->BEA_SENHA),""),;//3
			 aCriticas,;                                                                 		//4
			 aEventosAut,;                                                               		//5
			 aEventosNeg,;                                                               		//6
			 nVlrTPF,;                                                                   		//7
			 cRetCriMv,;                                                                 		//8
			 cMsgClient,;                                                                		//9
			 aMatInf,;                                                                     		//10
			 lAto,;																				//11
			 dDPrAH,;                                                                    		//12
			 AllTrim( Str(nQtdDiAut) ),;                                                   		//13
			 Iif(lGerSenha,dDatRet,CtoD("")),; 			  									//14
			 AllTrim(cStatAut) ,;//15
			 lProRadio}	//16
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Se gera log caixa preta
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If lWLIO
	PlsLogFil(Space(03)+Replicate("-",60),__PLSFLOGX)
	PlsLogFil(Space(03)+"VERSAO"+Space(35-Len("VERSAO"))+"["+cVersao+"]" ,__PLSFLOGX) //"-> Inicio da Transacao                   -> Data : "###" Hora : "

	If Len(aEventosAut)>0
		If lResInt
		    cMsg := " ORIGINAL"
		EndIf
		PlsLogFil(Space(03)+"AUTORIZACAO/LIBERACAO"+cMsg+Space(35-Len("AUTORIZACAO/LIBERACAO"+cMsg))+"["+aRetorno[2]+"]",__PLSFLOGX)
		PlsLogFil(Space(03)+"CHAVE 1 C. MEDICAS"+Space(35-Len("CHAVE 1 C. MEDICAS"))+"["+BEA->(BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI+BEA_ORIMOV)+"]",__PLSFLOGX)

		PlsLogFil(Space(03)+"SENHA"+cMsg+Space(35-Len("SENHA"+cMsg))+"["+AllTrim(aRetorno[3])+"]",__PLSFLOGX)
	EndIf

	PlsLogFil(Space(03)+"TRANSACAO"+Space(35-Len("TRANSACAO"))+"["+Iif( cOrigem=='1','EXECUCAO','SOLICITACAO')+"]",__PLSFLOGX)
	PLSLOGFIL(space(3)+"TIPO DE GUIA"+space(35-len("TIPO DE GUIA"))+"["+iif(LEVOLU,"PRORROGACAO",iif(LHONOR,"HONORARIO INDIVIDUAL",iif(LRESINT,"RESUMO DE INTERNACAO",iif(LINTER,"INTERNACAO",iif(LCONSULTA,"CONSULTA",iif(CTIPO=="4","ODONTOLOGICO","SADT"))))))+"]",__PLSFLOGX)
	PlsLogFil(Space(03)+"OPERACAO"+Space(35-Len("OPERACAO"))+"["+Iif( cTipoGrv=='1','REMOTE',Iif(cTipoGrv=='2','WEB',Iif(cTipoGrv=='3','POS','IMPORTACAO' ) ) )+"]",__PLSFLOGX)
	PlsLogFil(Space(03)+"INCLUIR NEG"+Space(35-Len("INCLUIR NEG"))+"["+Iif( lIncNeg,'SIM','NAO')+"] (SOMENTE PARA ALGUMAS CRITICAS DE ITEM)",__PLSFLOGX)
	PlsLogFil(Space(03)+"LOAD DADRDA"+Space(35-Len("LOAD DADRDA"))+"["+Iif( lLoadRda,'SIM','NAO')+"]",__PLSFLOGX)
	PlsLogFil(Space(03)+"cTpLibToAut"+Space(35-Len("cTpLibToAut"))+"["+cTpLibToAut+"]",__PLSFLOGX)
	PlsLogFil(Space(03)+"cGuiaOri"+Space(35-Len("cGuiaOri"))+"["+cGuiaOri+"]",__PLSFLOGX)
	PlsLogFil(space(03)+"TipGui"+Space(35-len("TipGui"))+"["+cTipGui+"]",__PLSFLOGX)
	PlsLogFil(Space(03)+"lMatGer"+Space(35-Len("lMatGer"))+"["+if(lMatGer,"SIM","NAO")+"]",__PLSFLOGX)
	PlsLogFil(Space(03)+"lUsuGer"+Space(35-Len("lUsuGer"))+"["+if(lUsuGer,"SIM","NAO")+"]",__PLSFLOGX)
	PlsLogFil(Space(03)+"cMatUsa"+Space(35-Len("cMatUsa"))+"["+cMatUsa+"]",__PLSFLOGX)
	PlsLogFil(Space(03)+"cOpeOri"+Space(35-Len("cOpeOri"))+"["+cOpeOri+"]",__PLSFLOGX)
	PlsLogFil(Space(03)+"cRetGui"+Space(35-Len("cRetGui"))+"["+cRetGui+"]",__PLSFLOGX)
	PlsLogFil(Space(03)+"cSomInt"+Space(35-Len("cSomInt"))+"["+cSomInt+"]",__PLSFLOGX)
	PlsLogFil(Space(03)+"cLocal RDA"+Space(35-Len("cLocal RDA"))+"["+cLocal+"."+cCodLoc+"]",__PLSFLOGX)
	PlsLogFil(Space(03)+"nVlrTPF"+Space(35-Len("nVlrTPF"))+"["+AllTrim(Str(nVlrTPF))+"]",__PLSFLOGX)
	PlsLogFil(Space(03)+"cCodEsp"+Space(35-Len("cCodEsp"))+"["+cCodEsp+"]",__PLSFLOGX)
	PlsLogFil(Space(03)+"cOriMov"+Space(35-Len("cOriMov"))+"["+cOriMov+"]",__PLSFLOGX)

	If !Empty(cDesLocPro)
		PlsLogFil(Space(03)+"cLocal PROF"+Space(35-Len("cLocal PROF"))+"["+Left(cDesLocPro,7)+"]",__PLSFLOGX)
		PlsLogFil(Space(03)+"cCodEspPro"+Space(35-Len("cCodEspPro"))+"["+cCodEspPro+"]",__PLSFLOGX)
	EndIf

	If !lResInt
		PlsLogFil(Space(03)+"lAprovLib"+Space(35-Len("lAprovLib"))+"["+if(lAprovLib,"SIM","NAO")+"]",__PLSFLOGX)
	EndIf

	PlsLogFil(Space(03)+"lRdaProf"+Space(35-Len("lRdaProf"))+"["+IiF(lRdaProf,"SIM","NAO")+"]",__PLSFLOGX)
	PlsLogFil(Space(03)+"lTrtExe"+Space(35-Len("lTrtExe"))+"["+IiF(lTrtExe,"SIM","NAO")+"]",__PLSFLOGX)
	PlsLogFil(Space(03)+"lTrtCCl"+Space(35-Len("lTrtCCl"))+"["+IiF(lTrtCCl,"SIM","NAO")+"]",__PLSFLOGX)
	PlsLogFil(Space(03)+"lOpe"+Space(35-Len("lOpe"))+"["+IiF(lUnimeds,"SIM","NAO")+"]",__PLSFLOGX)
	PlsLogFil(Space(03)+"lOPMM"+Space(35-Len("lOPMM"))+"["+IiF(lOPMM,"SIM","NAO")+"]",__PLSFLOGX)
	PlsLogFil(Space(03)+"lInter"+Space(35-Len("lInter"))+"["+IiF(lInter,"SIM","NAO")+"]",__PLSFLOGX)
	PlsLogFil(Space(03)+"lResInt"+Space(35-Len("lResInt"))+"["+IiF(lResInt,"SIM","NAO")+"]",__PLSFLOGX)
	PlsLogFil(Space(03)+"lEvolu"+Space(35-Len("lEvolu"))+"["+IiF(lEvolu,"SIM","NAO")+"]",__PLSFLOGX)
	PlsLogFil(Space(03)+"lHonor"+Space(35-Len("lHonor"))+"["+IiF(lHonor,"SIM","NAO")+"]",__PLSFLOGX)
	PlsLogFil(Space(03)+"lConsulta"+Space(35-Len("lConsulta"))+"["+IiF(lConsulta,"SIM","NAO")+"]",__PLSFLOGX)
  PlsLogFil(Space(03)+"lOdonto"+Space(35-len("lOdonto"))+"["+Iif(cOriMov=="4","SIM","NAO")+"]",__PLSFLOGX)
	PlsLogFil(Space(03)+"lRetVPF"+Space(35-Len("lRetVPF"))+"["+IiF(lRetVPF,"SIM","NAO")+"]",__PLSFLOGX)
	PlsLogFil(Space(03)+"lReanaliza"+Space(35-Len("lReanaliza"))+"["+IiF(lReanaliza,"SIM","NAO")+"]",__PLSFLOGX)
	PlsLogFil(Space(03)+"lFindRes"+Space(35-Len("lFindRes"))+"["+IiF(lFindRes,"SIM","NAO")+"]",__PLSFLOGX)
	PlsLogFil(Space(03)+"lOnLine"+Space(35-Len("lOnLine"))+"["+IiF(lOnLine,"SIM","NAO")+"]",__PLSFLOGX)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Log da transacao online															  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If cOpeOri <> PLSINTPAD() .And. !Empty(cOpeOri)
		PlsLogFil(Space(03)+Replicate("-",60),__PLSFLOGX)
	  PlsLogFil(Space(03)+"TRANSACAO DE INTERCAMBIO ENTRE OPERADORAS" ,__PLSFLOGX)
	  PlsLogFil(Space(03)+"ON-LINE"+Space(35-Len("ON-LINE"))+"["+Iif( lOnTLine,'SIM','NAO')+"] " ,__PLSFLOGX)
	  PlsLogFil(Space(03)+"SUCESSO TRAN."+Space(35-Len("SUCESSO TRAN."))+"["+Iif( lOnLine,'SIM','NAO')+"]" ,__PLSFLOGX)
	  PlsLogFil(Space(03)+"VEIO COMUNI"+Space(35-Len("VEIO COMUNI"))+"["+Iif( lVeioComu,'SIM','NAO')+"]" ,__PLSFLOGX)
	  PlsLogFil(Space(03)+"TRAN ORIGEM"+Space(35-Len("TRAN ORIGEM"))+"["+cNrSeqTR+"]" ,__PLSFLOGX)
	  PlsLogFil(Space(03)+"TRAN RETORNO"+Space(35-Len("TRAN RETORNO"))+"["+cSenhaOpe+"]" ,__PLSFLOGX)
	  PlsLogFil(Space(03)+"MENSAGEM"+Space(35-Len("MENSAGEM"))+"["+cMsg03+"]" ,__PLSFLOGX)
		PlsLogFil(Space(03)+Replicate("-",60),__PLSFLOGX)
		PlsLogFil(Space(03)+"VALOR TOTAL PARTICIPACAO FINANCEIRA ["+AllTrim(Str(aRetorno[7],17,2))+"]",__PLSFLOGX)
		PlsLogFil(Space(03)+"NUMERO DE CONTROLE NO ARQUIVO DE CRITICAS (BXE/BXF) ["+cRetCriMv+"]",__PLSFLOGX)
		PlsLogFil(Space(03)+"MENSAGEM CLIENTE (OPCIONAL) ["+cMsgClient+"]",__PLSFLOGX)
		PlsLogFil("",__PLSFLOGX)
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Log																		 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If Len(aCols)>0
		PlsLogFil("",__PLSFLOGX)
		PlsLogFil(Space(03)+"ITENS NA MATRIZ ACOLS",__PLSFLOGX)
		For nI:=1 To Len(aCols)
			cSeqMov 	:= aCols[nI,Ascan(aHeader,{|x| AllTrim(x[2]) == "BE2_SEQUEN"})]
			cCodPad 	:= aCols[nI,Ascan(aHeader,{|x| AllTrim(x[2]) == "BE2_CODPAD"})]
			cCodPro 	:= aCols[nI,Ascan(aHeader,{|x| AllTrim(x[2]) == "BE2_CODPRO"})]
			cHoraPro	:= aCols[nI,Ascan(aHeader,{|x| AllTrim(x[2]) == "BE2_HORPRO"})]
     cDente 		:= aCols[nI,ascan(aHeader,{|X| ALLTRIM(x[2]) == "BE2_DENREG"})]
     cFace 		:= aCols[nI,ascan(aHeader,{|X| ALLTRIM(x[2]) == "BE2_FADENT"})]

			PlsLogFil( Space(03) + "SEQMOV ["+cSeqMov+"] CODPAD ["+cCodPad+"] CODPRO ["+cCodPro+"] HORPRO ["+cHoraPro+"] HORA ["+cHora+"] "+iif(cTipo=="4"," DENTE ["+cDente+"] FACE ["+cFace+"] ",""),__PLSFLOGX)
		Next
		PlsLogFil("",__PLSFLOGX)
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Log	eventos na acolslib												     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If Len(aColsLib)>0
		PlsLogFil(Space(03)+"ITENS NA MATRIZ ACOLSLIB",__PLSFLOGX)
		For nI := 1 To Len(aColsLib)
			cSeqMov 	:= aColsLib[nI,Ascan(aHeaderLib,{|x| AllTrim(x[2]) == "BE2_SEQUEN"})]
			cCodPad 	:= aColsLib[nI,Ascan(aHeaderLib,{|x| AllTrim(x[2]) == "BE2_CODPAD"})]
			cCodPro 	:= aColsLib[nI,Ascan(aHeaderLib,{|x| AllTrim(x[2]) == "BE2_CODPRO"})]
     cDente 		:= aColsLib[nI,ascan(aHeaderLib,{|X| AllTrim(x[2]) == "BE2_DENREG"})]
     cFace 		:= aColsLib[nI,ascan(aHeaderLib,{|X| AllTrim(x[2]) == "BE2_FADENT"})]

     PLSLOGFIL( space(3)+"SEQMOV ["+CSEQMOV+"] CODPAD ["+CCODPAD+"] CODPRO ["+ AllTrim(CCODPRO)+"] "+iif(CTIPO=="4"," DENTE ["+ AllTrim(CDENTE)+"] FACE ["+ AllTrim(CFACE)+"] ",""),__PLSFLOGX)
		Next
		PlsLogFil("",__PLSFLOGX)
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Log	eventos autorizados													 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If Len(aEventosAut) > 0
		If lResInt
			PlsLogFil(Space(03)+"EVENTOS ATUALIZADOS",__PLSFLOGX)
		Else
			PlsLogFil(Space(03)+"EVENTOS AUTORIZADOS",__PLSFLOGX)
		EndIf
		PlsLogFil(Space(03)+"SEQ  CODPAD  CODPRO    DESCRICAO                                               NQTDSOL",__PLSFLOGX)
		For nFor := 1 To Len(aEventosAut)
			PlsLogFil(	Space(03)+aEventosAut[nFor,1]+Space(02)+;
						aEventosAut[nFor,2]+Space(06)+;
						aEventosAut[nFor,3]+Space(02)+;
						PadR(aEventosAut[nFor,5],54)+Space(02)+;
						Alltrim(Str(aEventosAut[nFor,4],7,2)),__PLSFLOGX)
		Next
		PlsLogFil("",__PLSFLOGX)
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Log	Eventos negados														 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If Len(aEventosNeg) > 0
		PlsLogFil("",__PLSFLOGX)
		If lResInt
			PlsLogFil(Space(03)+"EVENTOS NAO ATUALIZADOS",__PLSFLOGX)
		Else
			PlsLogFil(Space(03)+"EVENTOS NEGADOS",__PLSFLOGX)
		EndIf
		PlsLogFil(Space(03)+"SEQ  CODPAD  CODPRO    DESCRICAO                                               NQTDSOL",__PLSFLOGX)
		For nFor := 1 To Len(aEventosNeg)
			PlsLogFil(	Space(03)+aEventosNeg[nFor,1]+Space(02)+;
						aEventosNeg[nFor,2]+Space(06)+;
						aEventosNeg[nFor,3]+Space(02)+;
						PadR(aEventosNeg[nFor,5],54)+Space(02)+;
						Alltrim(Str(aEventosNeg[nFor,4],7,2)),__PLSFLOGX)
		Next
		PlsLogFil("",__PLSFLOGX)
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Log de criticas															 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If Len(aCriticas) > 0
		PlsLogFil(Space(03)+"CRITICAS",__PLSFLOGX)
		PlsLogFil(Space(03)+"SEQ  PROCEDIMENTO  CODIGO  CRITICA",__PLSFLOGX)
		For nFor := 1 To Len(aCriticas)
			If ! Empty(aCriticas[nFor,2])
				PlsLogFil(Space(03)+aCriticas[nFor,1]+Space(02)+;
						  aCriticas[nFor,5]+Space(06)+;
						  aCriticas[nFor,2]+Space(05)+;
						  aCriticas[nFor,3]+Space(02),__PLSFLOGX)
			Else
				PlsLogFil(Space(30)+aCriticas[nFor,3]+Space(02),__PLSFLOGX)
			Endif
		Next
		PlsLogFil("",__PLSFLOGX)
	ElseIf Len(aEventosNeg) > 0 .And. Len(aCriticas) == 0
		PlsLogFil(Space(03)+"CRITICADO MAIS NAO FOI ENCONTRADO CRITICA(S)",__PLSFLOGX)
		PlsLogFil("",__PLSFLOGX)
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Log 																	 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If Len(aAutItens) > 0
		PlsLogFil(Space(03)+"aAutItens",__PLSFLOGX)
		PlsLogFil(Space(03)+"SEQ  CODPAD  CODPRO    NQTDSOL  (DIF. LIB - AUT)  RECNO  STATUS  LCOLSDEL  ITEJAEXECANT  ITEEXILIB  EXEC-PROF",__PLSFLOGX)
		For nFor := 1 To Len(aAutItens)
			PlsLogFil(Space(03) + aAutItens[nFor,1] 			+ Space(02) +;
						aAutItens[nFor,2] 						+ Space(06) +;
						aAutItens[nFor,3] 						+ Space(02) +;
						AllTrim( Str(aAutItens[nFor,4]) )		+ Space(08) +;
						AllTrim( Str(aAutItens[nFor,5],7,2) )	+ Space(14) +;
						AllTrim( Str(aAutItens[nFor,7],10) ) 	+ Space(06) +;
						IiF( aAutItens[nFor,6],"SIM","NAO" )	+ Space(05) +;
						IiF( aAutItens[nFor,8],"SIM","NAO" )	+ Space(07) +;
						IiF( aAutItens[nFor,10],"SIM","NAO" )	+ Space(11) +;
						IiF( aAutItens[nFor,11],"SIM","NAO" ) 	+ Space(08) +;
						IiF( aAutItens[nFor,12],"SIM","NAO" ) ,__PLSFLOGX )
		Next
		PlsLogFil("",__PLSFLOGX)
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Log 																	 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If Len(aMatOPMM) > 0
		PlsLogFil("",__PLSFLOGX)
		PlsLogFil(Space(03)+"ATENCAO INCLUSAO DE PROCEDIMENTOS SEM AUTORIZACAO",__PLSFLOGX)
		PlsLogFil(Space(03)+"aMatOPMM - PARAMETRO MV_PLSOPMM",__PLSFLOGX)
		PlsLogFil(Space(03)+"SEQ  CODPAD  CODPRO    NQTDSOL  (DIF. LIB - AUT)  RECNO  STATUS  LCOLSDEL",__PLSFLOGX)
		For nFor := 1 To Len(aMatOPMM)
			PlsLogFil(space(03)+aMatOPMM[nFor,1]			+Space(02)+;
					  aMatOPMM[nFor,2]			   			+Space(06)+;
					  aMatOPMM[nFor,3]						+Space(02)+;
					  AllTrim( Str(aMatOPMM[nFor,4]) )		+Space(08)+;
					  AllTrim( Str(aMatOPMM[nFor,5],7,2) )	+Space(14)+;
					  AllTrim( Str(aMatOPMM[nFor,7],10) )	+Space(06)+;
					  IiF(aMatOPMM[nFor,6],"SIM","NAO")		+Space(05)+;
					  IiF(aMatOPMM[nFor,8],"SIM","NAO"),__PLSFLOGX)
		Next
		PlsLogFil("",__PLSFLOGX)
	EndIf
	PlsLogFil("",__PLSFLOGX)
	PlsLogFil(Space(3)+"FIM DA TRANSAгцO. ( INICIO ["+DtoC(Date())+"-"+cHoraBase+"] DURAгцO ["+AllTrim(Str(Seconds()-nHoraBase,12,3))+"] SEGUNDOS )",__PLSFLOGX)
	PlsLogFil("",__PLSFLOGX)
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(aRetorno)
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSMONCRIЁ Autor Ё Alexander             Ё Data Ё 06.12.07 Ё╠╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Alimenta criticas										  Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSMONCRI(aItens,aTrb,lTp,cCodCri,cCritic,cDescAux,aCriticas,aEventosNeg)
LOCAL nFor,nFor2
LOCAL cSeqMov := ""
LOCAL cCodPad := ""
LOCAL cCodPro := ""
LOCAL cDescri := ""
LOCAL nQtdSol := 0
LOCAL nVlrApr := 0
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё For																		 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nFor2 := 1 To Len(aItens)
	cSeqMov := PLSRETDAD(aItens[nFor2],"SEQMOV")
	cCodPad := PLSRETDAD(aItens[nFor2],"CODPAD")
	cCodPro := PLSRETDAD(aItens[nFor2],"CODPRO")
	cDescri	:= PLSRETDAD(aItens[nFor2],"DESCRI","")
	nQtdSol := PLSRETDAD(aItens[nFor2],"QTD",0)
	nQtdAut := PLSRETDAD(aItens[nFor2],"QTDAUT",0)
	cDente 	:= PLSRETDAD(aItens[nFor2],"DENTE","")
	cFace  	:= PLSRETDAD(aItens[nFor2],"FACE","")
	cSlvPad := PLSRETDAD(aItens[nFor2],"SLVPAD","")
	cSlvPro := PLSRETDAD(aItens[nFor2],"SLVPRO","")
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Critica																	 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lTp
		If Len(aTrb)>0
			For nFor := 1 To Len(aTrb)
				AaDd( aCriticas,{cSeqMov,aTrb[nFor,1],aTrb[nFor,2]+Iif(Len(aTrb[nFor])>=3 .And. !Empty(aTrb[nFor,3]),' ( '+aTrb[nFor,3]+' ) ',''),cCodPad,cCodPro,cDente,cFace} )
			Next
		EndIf
	Else
		If !Empty(cDescAux)
			AaDd( aCriticas,{cSeqMov,cCodCri,cDescAux,cCodPad,cCodPro,cDente,cFace} )
		Else
			AaDd( aCriticas,{cSeqMov,cCodCri,cCritic,cCodPad,cCodPro,cDente,cFace} )
		Endif
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Eventos																	 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If ValType(aEventosNeg) == 'A'
		If Ascan(aEventosNeg,{|x| AllTrim(x[1]+x[2]+x[3]+x[7]+x[8]) == AllTrim(cSeqMov+cCodPad+cCodPro+cDente+cFace) } ) == 0
			AaDd(aEventosNeg,{cSeqMov,cCodPad,cCodPro,nQtdSol,cDescri,nQtdAut,cDente,cFace,"",cSlvPad,cSlvPro})
		EndIf
	EndIf
Next

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSXEXCA Ё Autor Ё Tulio Cesar           Ё Data Ё 06.02.04 Ё╠╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Exclui uma autorizacao a partir de seu numero              Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSXEXCA(cNumeroAut)
LOCAL nH       := 0
LOCAL nI       := 0
LOCAL aCols    := {}
LOCAL aHeader  := PLSA090Hea()
LOCAL aVetTrab := {}
LOCAL aCabCri  := {}
LOCAL aDadCri  := {}
LOCAL aTrbCri  := {}
LOCAL aRet     := {.F.,"","","","",.F.,"","",.F.}
LOCAL aMatExe  := {}
LOCAL cNumAut  := ""
PRIVATE inclui := .F.

If At(',',cNumeroAut) > 0
	While (nPos := At(',',cNumeroAut)) > 0
		cNumAut    := AllTrim(SubStr(cNumeroAut,1,nPos-1))
		cNumeroAut := AllTrim(SubStr(cNumeroAut,nPos+1,Len(cNumeroAut)))
		AaDd(aMatExe,cNumAut)
	EndDo
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Pega o ultimo ou o unico												 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AaDd(aMatExe,AllTrim(cNumeroAut))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BEA->(DbSetOrder(1))

For nI := 1 To Len(aMatExe)

	cNumeroAut := aMatExe[nI]

	If BEA->(MsSeek(xFilial("BEA")+cNumeroAut))

		Store Header "BEG" TO aCabCri For .T.

		BEG->(DbSetOrder(1))
		If ! BEG->(MsSeek(xFilial("BEG")+cNumeroAut))
			Store COLS Blank "BEG" TO aDadCri FROM aCabCri
		Else
			Store COLS "BEG" TO aDadCri FROM aCabCri VETTRAB aTrbCri While ;
			xFilial("BEG")+cNumeroAut == BEG->(BEG_FILIAL+BEG_OPEMOV+BEG_ANOAUT+BEG_MESAUT+BEG_NUMAUT)
		Endif
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Abre Semaforo														     Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Alimenta matriz														 	 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		PLSA090MDa(BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT),"1",aHeader,aVetTrab,aCols)
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Gravacao																 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aRet := PLSA090Grv(	aClone(aCols),aClone(aHeader),{},K_Excluir,aClone(aVetTrab),{},"",ctod(""),"","","","",BEA->BEA_TIPGUI,.F.,;
						    aDadCri,aCabCri,aTrbCri,nil,BEA->BEA_ORIGEM,BEA->BEA_CODLDP,/*lReanaliza*/,;
							/*cFiltro*/,/*cKey*/,/*lForBloq*/,/*lVeioComu*/,/*lNMudFase*/,/*cAliasIte*/,/*cAliasCri*/,/*lAjusta*/,/*lEvolu*/,/*aDadBE4*/,;
							/*lGerSenha*/,/*lWeb*/,/*aDadB43*/,/*aCabB43*/,/*aTrbB43*/,/*oBrwEven*/,/*lExcluiAte*/,/*oBrwB47*/,/*cAliasCab*/,;
							/*lReembolso*/,/*oBrwB46*/,/*oBrwB44*/,/*lIncNeg*/,/*cObsoleto*/,/*lSolicit*/,/*cTpGrv*/,/*aColsDF*/,/*aHeaderDF*/,;
							/*aVetDF*/,/*aDaSenPro*/,/*lGuiHoRe*/,/*aMatBd6*/,/*aMatCom*/,/*lResInt*/,/*cAliasCmp*/,/*lOdontoWeb*/,/*cNumLib*/,;
				   			/*cArqImp*/,/*lEvoSadt*/,/*cSituac*/,/*lProtoc*/,/*aPartic*/)
		lProRadio := aRet[12]
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Fecha semaforo															 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Endif
Next

Return aRet[1]
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSLISESTЁ Autor Ё Tulio Cesar           Ё Data Ё 02.07.04 Ё╠╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Devolve todos os estados a partir de uma operadora         Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSLISEST(cCodOpe)
LOCAL aRetorno 	:= {}
LOCAL lUnimeds	:= If( AllTrim(GETNEWPAR("MV_PLSUNI","1") )=="1",.T.,.F.)

If lUnimeds
	BA0->(DbSetOrder(1))
	If BA0->(MsSeek(xFilial("BA0")+cCodOpe))
		AaDd(aRetorno,BA0->BA0_EST)
	Endif
Else
	SX5->(DbSetOrder(1))
	If SX5->(MsSeek(xFilial("SX5")+"12"))
		While ! SX5->(Eof()) .And. SX5->(X5_FILIAL+X5_TABELA) == xFilial("SX5")+"12"
			AaDd(aRetorno,SX5->X5_CHAVE)
			SX5->(DbSkip())
		Enddo
	Endif
Endif

If Len(aRetorno) == 0
	aRetorno := {""}
Endif

Return(aRetorno)
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSLISESPЁ Autor Ё Tulio Cesar           Ё Data Ё 02.07.04 Ё╠╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Devolve todas as especialidades a partir de uma operadora  Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSLESP(cCodOpe,cEstado)
LOCAL aRetorno := {}
LOCAL cSQL := ""

cSQL += "SELECT DISTINCT BAQ.BAQ_CODESP, BAQ.BAQ_DESCRI "
cSQL += "FROM "+RetSQLName("BAQ")+" BAQ "

cSQL += "INNER JOIN "+RetSQLName("BAX")+" BAX "
cSQL += "ON BAQ_CODINT = BAX_CODINT "
cSQL += "AND BAQ_CODESP = BAX_CODESP "

cSQL += "WHERE BAQ_FILIAL = '"+xFilial("BAQ")+"' AND "
cSQL += "BAX_FILIAL = '"+xFilial("BAX")+"' AND "
cSQL += "BAX_CODINT = '"+cCodOpe+"' AND "
cSQL += "BAX.D_E_L_E_T_ = ' ' "

If ExistBLock("PLORDESP")
	cSQL += ExecBlock("PLORDESP",.F.,.F.)
Else
	cSQL += "ORDER BY BAQ.BAQ_CODESP "
EndIf

PLSQuery(cSQL,"TrbPls")

AaDd(aRetorno,__cTextoAll)

While ! TrbPls->(Eof())
	AaDd(aRetorno,TrbPls->BAQ_CODESP+"-"+TrbPls->BAQ_DESCRI)
	TrbPls->(DbSkip())
Enddo
TrbPls->(DbCloseArea())

If Len(aRetorno) == 1
	aRetorno := {""}
Endif

Return(aRetorno)
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSLISMUNЁ Autor Ё Tulio Cesar           Ё Data Ё 02.07.04 Ё╠╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Devolve todos os municipios a partir de uma espec. + estadoЁ╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSLISMUN(cCodOpe,cCodEsp,cEstado,cCodMun)
LOCAL aRetorno   := {}
LOCAL cSQL		 := ""
LOCAL cMVPLSRDAG := GetNewPar("MV_PLSRDAG","999999")
LOCAL lFlag      := .F.
DEFAULT cCodMun  := ""

If Empty(cCodMun)
	cSQL := "SELECT DISTINCT BB8_CODMUN FROM "+RetSQLName("BAX")+", "+RetSQLName("BB8")+" WHERE "
Else
	cSQL := "SELECT DISTINCT BB8_BAIRRO FROM "+RetSQLName("BAX")+", "+RetSQLName("BB8")+" WHERE "
Endif
cSQL += "BB8_FILIAL = '"+xFilial("BB8")+"' AND "
cSQL += "BB8_CODINT = '"+cCodOpe+"' AND "
cSQL += "BAX_FILIAL = '"+xFilial("BAX")+"' AND "
cSQL += "BAX_CODINT = '"+cCodOpe+"' AND "
If subs(cCodEsp,1,3) <> Subs(__cTextoAll,1,3)
	cSQL += "BAX_CODESP = '"+subs(cCodEsp,1,3)+"' AND "
Endif
cSQL += "BB8_EST    = '"+cEstado+"' AND "

If ! Empty(cCodMun)
	If subs(cCodMun,1,7) <> Subs(__cTextoAll,1,7)
		cSQL += "BB8_CODMUN = '"+cCodMun+"' AND "
	Endif
Endif

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё BOPS 97401 - So retorna Local de Atendimento que nao estiver bloqueado. Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSQL += "BB8_DATBLO = '"+Space(8)+"' AND "

cSQL += "BB8_CODIGO = BAX_CODIGO AND "
cSQL += "BB8_CODINT = BAX_CODINT AND "
cSQL += "BB8_CODIGO <> '"+cMVPLSRDAG+"' AND "
cSQL += RetSQLName("BB8")+".D_E_L_E_T_ = ' ' AND "
cSQL += RetSQLName("BAX")+".D_E_L_E_T_ = ' '"

PLSQuery(cSQL,"TrbPls")

AaDd(aRetorno,__cTextoAll)

While ! TrbPls->(Eof())

	lFlag := .T.

	If Empty(cCodMun)
		BID->(DbSetOrder(1))
		If BID->(MsSeek(xFilial("BID")+TrbPls->BB8_CODMUN))
			AaDd(aRetorno,BID->BID_CODMUN+"-"+BID->BID_DESCRI)
		Endif
	Else
		AaDd(aRetorno,TrbPls->BB8_BAIRRO)
	Endif

	TrbPls->(DbSkip())
Enddo
TrbPls->(DbCloseArea())

If ! lFlag
	aRetorno := {""}
Endif

Return(aRetorno)
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSLISRDAЁ Autor Ё Tulio Cesar           Ё Data Ё 02.07.04 Ё╠╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Devolve todas as RDAS...                                   Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSLISRDA(cCodOpe,cCodEsp,cEstado,cCodMun,cBairro,cProduto,cVersao,lFiltRDA)
LOCAL aRetorno   := {}
LOCAL cSQL
LOCAL lFlag      := .F.
LOCAL cMVPLSRDAG := GetNewPar("MV_PLSRDAG","999999")
LOCAL nPos
Local lGrava
DEFAULT cCodMun  := ""
DEFAULT cProduto := ""
DEFAULT cVersao  := ""
DEFAULT lFiltRDA := .F.

cSQL := "SELECT BB8_CODIGO, BB8_CODLOC, BAX_CODESP FROM "+RetSQLName("BAX")+", "+RetSQLName("BB8")+", "
cSql += RetSqlName("BAU") +" WHERE  "
cSQL += "BB8_FILIAL = '"+xFilial("BB8")+"' AND "
cSQL += "BB8_CODINT = '"+cCodOpe+"' AND "
cSQL += "BAX_FILIAL = '"+xFilial("BAX")+"' AND "
cSQL += "BAX_CODINT = '"+cCodOpe+"' AND "
If subs(cCodEsp,1,3) <> Subs(__cTextoAll,1,3)
	cSQL += "BAX_CODESP = '"+subs(cCodEsp,1,3)+"' AND "
Endif
cSQL += "BB8_EST    = '"+cEstado+"' AND "
If subs(cCodMun,1,7) <> Subs(__cTextoAll,1,7)
	cSQL += "BB8_CODMUN = '"+cCodMun+"' AND "
Endif
If AllTrim(cBairro) <> __cTextoAll
	cSQL += "BB8_BAIRRO = '"+cBairro+"' AND "
Endif

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё BOPS 97401 - So retorna Local de Atendimento que nao estiver bloqueado. Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSQL += "BB8_DATBLO = '" +Space(8)+ "' AND "
cSQL += "BB8_CODIGO = BAX_CODIGO AND "
cSQL += "BB8_CODINT = BAX_CODINT AND "
cSQL += "BB8_CODLOC= BAX_CODLOC AND "
cSQL += "BB8_GUIMED = '1' AND "
cSQL += "BAX_GUIMED = '1' AND "
cSQL += "BAU_FILIAL='"+xFilial("BAU")+"' AND "
cSQL += "BAU_CODIGO = BB8_CODIGO AND "
cSQL += "BAU_GUIMED <> '0' AND "
cSQL += "(BAU_CODOPE='"+cCodOpe+"' OR BAU_CODOPE='"+Space(Len(BAU->BAU_CODOPE))+"') AND "
cSQL += RetSQLName("BB8")+".D_E_L_E_T_ = ' ' AND "
cSQL += RetSQLName("BAX")+".D_E_L_E_T_ = ' ' AND "
cSQL += RetSQLName("BAU")+".D_E_L_E_T_ = ' '  "
PLSQuery(cSQL,"TrbPls")

While ! TrbPls->(Eof())

	If cMVPLSRDAG == TrbPls->BB8_CODIGO
		TrbPls->(DbSkip())
		Loop
	Endif

	BAU->(DbSetOrder(1))
	If BAU->(MsSeek(xFilial("BAU")+TrbPls->BB8_CODIGO)) .And. Empty(BAU->BAU_CODBLO)
		lGrava := .T.
		If lFiltRDA
			BBI->(DbSetOrder(1))

			If BBI->(FieldPos("BBI_VERSAO")) == 0
				lCond := BBI->(MsSeek(xFilial("BBI")+BAU->BAU_CODIGO+cCodOpe+TrbPLS->BB8_CODLOC+TrbPLS->BAX_CODESP+cProduto))
			Else
				lCond := BBI->(MsSeek(xFilial("BBI")+BAU->BAU_CODIGO+cCodOpe+TrbPLS->BB8_CODLOC+TrbPLS->BAX_CODESP+cProduto+cVersao))
			EndIf

			If BBI->(FieldPos("BBI_ATIVO")) > 0 .And. lCond
				If BBI->BBI_ATIVO == "0"
					lGrava := .F.
				EndIf
			EndIf
		EndIf

		If lGrava
			nPos := Ascan(aRetorno,{ |x| x[1] == BAU->BAU_CODIGO .and. x[3] == TrbPls->BB8_CODLOC .and. x[4] == TrbPls->BAX_CODESP})
			If  nPos == 0
				AaDd(aRetorno,{BAU->BAU_CODIGO,BAU->BAU_NOME,TrbPls->BB8_CODLOC,TrbPls->BAX_CODESP})
			Endif
		EndIf
	Endif

	TrbPls->(DbSkip())
Enddo
TrbPls->(DbCloseArea())

If Len(aRetorno) == 0
	aRetorno := {}
Endif

Return(aRetorno)
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSLISBAIЁ Autor Ё Tulio Cesar           Ё Data Ё 02.07.04 Ё╠╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Devolve todos os bairros...                                Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSLISBAI(cCodOpe,cCodEsp,cEstado,cMunicipio)
LOCAL aRetorno := {}

aRetorno := PLSLISMUN(cCodOpe,cCodEsp,cEstado,cMunicipio)

If Len(aRetorno) == 0
	aRetorno := {""}
Endif

Return(aRetorno)
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSGETERDA Ё Autor Ё Tulio Cesar         Ё Data Ё 06.07.04 Ё╠╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Valida a senha da rede de atendimento                      Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSGETERDA(cOpeRda,cCodRda,cAno,cMes,cFase)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis da rotina...                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL cSQL
LOCAL aRet   := {}
LOCAL nFor
LOCAL aStruc := {}
LOCAL cAux

LOCAL aHeaMv := {}
LOCAL aMovto := {}

LOCAL aHeaDCF := {}
LOCAL aDCFixo := {}

LOCAL aHeaDCV := {}
LOCAL aDCVar  := {}

LOCAL aHeaAP  := {}
LOCAL aAP     := {}
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis da rotina...                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DEFAULT cFase := "3"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Movimentos - BD7    ***     Movimentos - BD7    ***     Movimentos - BD7 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cAux   := ""
aStruc := BD7->(DbStruct())
For nFor := 1 To Len(aStruc)
	AaDd(aHeaMv,aStruc[nFor,1])
	cAux += aStruc[nFor,1]+","
Next
cAux := Subs(cAux,1,Len(cAux)-1)
cSQL := "SELECT "
cSQL += cAux
cSQL += " FROM "+RetSQLName("BD7")+" WHERE "
cSQL += "BD7_FILIAL = '"+xFilial("BD7")+"' AND "
cSQL += "BD7_CODOPE = '"+cOpeRda+"' AND "
cSQL += "BD7_ANOPAG = '"+cAno+"' AND "
cSQL += "BD7_MESPAG = '"+cMes+"' AND "
cSQL += "BD7_SITUAC = '1' AND "
cSQL += "BD7_FASE   = '"+cFase+"' AND "
cSQL += "BD7_CODRDA = '"+cCodRda+"' AND "
cSQL += "D_E_L_E_T_ = ' '"
cSQL += "ORDER BY BD7_FILIAL,BD7_CODOPE,BD7_CODLDP,BD7_CODPEG,BD7_NUMERO,BD7_ORIMOV"

PLSQuery(cSQL,"PlsTrb")

While ! PlsTrb->(Eof())

	AaDd(aMovto,{})
	For nFor := 1 To Len(aHeaMv)
		AaDd(aMovto[Len(aMovto)],&("PlsTrb->"+aHeaMv[nFor]))
	Next

	PlsTrb->(DbSkip())
Enddo

PlsTrb->(DbCloseArea())
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Debitos Creditos Mensais Fixos - BBC *** Debitos Creditos Mensais Fixos - BBC Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aStruc := BBC->(DbStruct())
For nFor := 1 To Len(aStruc)
	AaDd(aHeaDCF,aStruc[nFor,1])
Next

BBC->(DbSetOrder(2))
If BBC->(MsSeek(xFilial("BBC")+cCodRda+"11"))
	While ! BBC->(Eof()) .And. BBC->(BBC_FILIAL+BBC_CODIGO+BBC_STATUS+BBC_PROMED) == ;
		xFilial("BBC")+cCodRda+"11"

		If ! ( cAno + cMes + "01" >= DtoS(BBC->BBC_VLDINI) .And. ;
			(DtoS(LastDay(CtoD("01/"+cMes+"/"+cAno))) <= DtoS(BBC->BBC_VLDFIM) .Or. Empty(BBC->BBC_VLDFIM)) )
			BBC->(DbSkip())
			Loop
		EndIf

		AaDd(aDCFixo,{})
		For nFor := 1 To Len(aHeaDCF)
			AaDd(aDCFixo[Len(aDCFixo)],&("BBC->"+aHeaDCF[nFor]))
		Next
		BBC->(DbSkip())
	Enddo
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Debitos Creditos Mensais Variaveis - BGQ ***                                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aStruc := BGQ->(DbStruct())
For nFor := 1 To Len(aStruc)
	AaDd(aHeaDCV,aStruc[nFor,1])
Next

BGQ->(DbSetOrder(2))
If BGQ->(MsSeek(xFilial("BGQ")+cCodRda+cAno+cMes+cOpeRda))
	While ! BGQ->(Eof()) .And. BGQ->(BGQ_FILIAL+BGQ_CODIGO+BGQ_ANO+BGQ_MES+BGQ_CODOPE) == ;
		xFilial("BGQ")+cCodRda+cAno+cMes+cOpeRda

		If ( cFase == "3" .And. ! Empty(BGQ->BGQ_NUMCOB) ) .Or. ;
			( cFase == "4" .And. Empty(BGQ->BGQ_NUMCOB) )
			BGQ->(DbSkip())
			Loop
		Endif

		AaDd(aDCVar,{})
		For nFor := 1 To Len(aHeaDCV)
			AaDd(aDCVar[Len(aDCVar)],&("BGQ->"+aHeaDCV[nFor]))
		Next
		BGQ->(DbSkip())
	Enddo
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Apontamentos producao medica - BCE ***                                        Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aStruc := BCE->(DbStruct())
For nFor := 1 To Len(aStruc)
	AaDd(aHeaAP,aStruc[nFor,1])
Next

BCE->(DbSetOrder(2))
If BCE->(MsSeek(xFilial("BCE")+cCodRda+cOpeRda+cAno+cMes))
	While ! BCE->(Eof()) .And. BCE->(BCE_FILIAL+BCE_CODIGO+BCE_CODINT+BCE_ANOPAG+BCE_MESPAG) == ;
		xFilial("BCE")+cCodRda+cOpeRda+cAno+cMes

		If ( cFase == "3" .And. ! Empty(BCE->BCE_NUMLOT) ) .Or. ;
			( cFase == "4" .And. Empty(BCE->BCE_NUMLOT) )
			BCE->(DbSkip())
			Loop
		Endif

		AaDd(aAP,{})
		For nFor := 1 To Len(aHeaAP)
			AaDd(aAP[Len(aAP)],&("BCE->"+aHeaAP[nFor]))
		Next
		BCE->(DbSkip())
	Enddo
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona na RDA...                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BAU->(DbSetOrder(1))
BAU->(MsSeek(xFilial("BAU")+cCodRda))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta retorno da funcao...                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aRet := { {aMovto,aHeaMv} , {aDCFixo,aHeaDCF} , {aDCVar,aHeaDCV}, {aAP,aHeaAP} }
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(aRet)
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    ЁPLSVLDSUSRЁ Autor Ё Tulio Cesar           Ё Data Ё 15.07.04 Ё╠╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Valida a senha do beneficiario.                            Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSVLDSUSR(cMatricUsr,cSenhaPLS)
LOCAL lRet := .F.

BA1->(DbSetOrder(2))
If BA1->(MsSeek(xFilial("BA1")+cMatricUsr)) .And. Empty(BA1->BA1_MOTBLO)
	BA3->(DbSetOrder(1))
	If BA3->(DbSeek(xFilial("BA3")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC))) .And. Empty(BA3->BA3_MOTBLO)
		lRet := .T.
	Endif
Endif

Return(lRet)
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSGETMOV Ё Autor Ё Tulio Cesar          Ё Data Ё 20.07.04 Ё╠╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Retorna os movimentos do usuario com base em parametros    Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSGETMOV(cMatric,nPeriodo,aCampos,nLimite)
LOCAL cSQL
LOCAL aRet  := {}
LOCAL nCont := 0
LOCAL nFor
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define conteudos padroes dos campos...                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DEFAULT nPeriodo := 0
DEFAULT aCampos  := {}
DEFAULT nLimite  := {}
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se nao passou nenhum campo devolve vazio...                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Len(aCampos) == 0
	Return(aRet)
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca os eventos na base de dados...                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSQL := "SELECT * FROM "+RetSQLName("BD6")+" WHERE "
cSQL += "BD6_FILIAL = '"+xFilial("BD6")+"' AND "
cSQL += "BD6_OPEUSR = '"+Subs(cMatric,atCodOpe[1],atCodOpe[2])+"' AND "
cSQL += "BD6_CODEMP = '"+Subs(cMatric,atCodEmp[1],atCodEmp[2])+"' AND "
cSQL += "BD6_MATRIC = '"+Subs(cMatric,atMatric[1],atMatric[2])+"' AND "
cSQL += "BD6_TIPREG = '"+Subs(cMatric,atTipReg[1],atTipReg[2])+"' AND "
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se foi passado o periodo busca no periodo dos eventos...                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nPeriodo > 0
	cSQL += "BD6_DATPRO >= '"+dtos((dDataBase-nPeriodo))+"' AND "
Endif

cSQL += "( BD6_FASE = '3' OR BD6_FASE = '4' ) AND "
cSQL += "BD6_SITUAC = '1' AND "
cSQL += "D_E_L_E_T_ = '' "
cSQL += "ORDER BY BD6_FILIAL, BD6_DATPRO"

PLSQuery(cSQL,"PLSGETMOV")

While ! PLSGETMOV->(Eof())
	nCont ++

	AaDd(aRet,{})
	For nFor := 1 To Len(aCampos)
		AaDd(aRet[Len(aRet)],&("BD6->"+aCampos[nFor]))
	Next

	If nLimite > 0 .And. nCont > nLimite
		Exit
	Endif

	PLSGETMOV->(DbSkip())
Enddo
PLSGETMOV->(DbCloseArea())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(aRet)
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSRtLimCH Ё Autor Ё xxxxxx				 Ё Data Ё 26.05.2007 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё 																 Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSRtLimCH(cOpeOri,dDatPro)
LOCAL cGruOpe   := ""
LOCAL cCodTab   := ""
LOCAL nOrdBA0   := BA0->(IndexOrd())
LOCAL nRecBA0   := BA0->(Recno())
LOCAL nLimCH    := GetNewPar("MV_PLSLMCH",300)
LOCAL cTipLim   := GetNewPar("MV_PLSTPLM","1")
LOCAL cNivelVld := ""
LOCAL lContinua := .T.
DEFAULT dDatPro := dDataBase

BA0->(DbSetOrder(1))
BA0->(MsSeek(xFilial("BA0")+cOpeOri))
cGruOpe := BA0->BA0_GRUOPE
cCodTab := BA0->BA0_CODTAB

If BA0->(FieldPos("BA0_LIMCH")) > 0 .And. BA0->(FieldPos("BA0_NIVVAL")) > 0
	If ( BA0->BA0_LIMCH > 0 ) .Or. ( BA0->BA0_LIMCH == 0 .And. BA0->BA0_NIVVAL == "1" )
		nLimCH    := BA0->BA0_LIMCH
		cNivelVld := BA0->BA0_NIVVAL
		lContinua := .F.

		If BA0->(FieldPos("BA0_TIPLIM")) > 0 .And. ! Empty(BA0->BA0_TIPLIM)
			cTipLim := BA0->BA0_TIPLIM
		Endif
	Endif
Endif

BA0->(DbSetOrder(nOrdBA0))
BA0->(DbGoTo(nRecBA0))

If lContinua
	BGH->(DbSetOrder(1))
	If BGH->(MsSeek(xFilial("BGH")+cGruOpe))
		While ! BGH->(Eof()) .And. BGH->(BGH_FILIAL+BGH_GRUOPE) == xFilial("BGH")+cGruOpe

			If ( dtos(dDatPro) >= dtos(BGH->BGH_DATINI) ) .And. ;
				( dtos(dDatPro) <= dtos(BGH->BGH_DATFIN) .Or. Empty(BGH->BGH_DATFIN) )
				If BGH->(FieldPos("BGH_LIMCH")) > 0 .And. BGH->BGH_LIMCH > 0
					nLimCH := BGH->BGH_LIMCH

					If BGH->(FieldPos("BGH_TIPLIM")) > 0 .And. ! Empty(BGH->BGH_TIPLIM)
						cTipLim := BGH->BGH_TIPLIM
					Endif
				Endif
			Endif

			BGH->(DbSkip())
		Enddo
	Endif
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return({nLimCH,cCodTab,cNivelVld,cTipLim})
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSRtQtdCH Ё Autor Ё xxxxxx				 Ё Data Ё 26.05.2007 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё 																 Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSRtQtdCH(cCodTab,cCodPad,cCodPro,cOpeMov,dData,cProRel,nPrPrRl,lRetCoC,cAno,cMes)
LOCAL aCompo
LOCAL nQtdCH    := 0
LOCAL nQtdVlr   := 0
LOCAL nFor2
LOCAL nUSMensal := 0
LOCAL nOrdBFM   := BFM->(IndexOrd())
LOCAL nRecBFM   := BFM->(Recno())
LOCAL nOrdBW4   := BW4->(IndexOrd())
LOCAL nRecBW4   := BW4->(Recno())
LOCAL nVlrPad	:= 0
LOCAL bRest     := { || BFM->(DbGoTo(nRecBFM)), BFM->(DbSetOrder(nOrdBFM)), BW4->(DbGoTo(nRecBW4)), BW4->(DbSetOrder(nOrdBW4)) }
DEFAULT cCodTab := ""
DEFAULT lRetCoC := .F.
DEFAULT cProRel := ""
DEFAULT nPrPrRl := 0
DEFAULT cAno    := subs(dtos(dData),1,4)
DEFAULT cMes    := subs(dtos(dData),5,2)

If Type("dDatAnalise") == "U"
    dDatAnalise := dData
EndIf

BFM->(DbSetOrder(1))
If BFM->(DbSeek(xFilial("BFM")+cOpeMov+cAno+cMes))
	nUSMensal := BFM->BFM_VALRDA
Else
	Conout(STR0032+cOpeMov+STR0033+cAno+STR0034+cMes+STR0035) //"SIGAPLS - U.S mensal para a Operadora "###" Ano "###" Mes "###" nao encontrado."
Endif

If Empty(cProRel)
	aCompo := PLSCOMEVE(cCodTab,cCodPad,cCodPro,PLSINTPAD(),dData,nil,lRetCoC)
Else
	aCompo := PLSCOMEVE(cCodTab,cCodPad,cProRel,PLSINTPAD(),dData,nil,lRetCoC)
Endif

For nFor2 := 1 To Len(aCompo)
	If     AllTrim(aCompo[nFor2,6]) $ "PLSRETCH"

		If Empty(aCompo[nFor2,12]) // Nao e em porte medico (CBHPM)
			If nPrPrRl == 0
				nQtdCH  += aCompo[nFor2,3]
				nQtdVlr += Round(aCompo[nFor2,3]*nUSMensal,2)
			Else
				nQtdCH  += Round((Round(aCompo[nFor2,3]*nPrPrRl,2))/100,2)
				nQtdVlr += Round(((Round(aCompo[nFor2,3]*nUSMensal,2))*nPrPrRl)/100,2)
			Endif
		Else
			If Empty(cCodTab)
				If Len(aCompo[nFor2]) >= 15
					cCodTab := aCompo[nFor2,15]
				Else
					cCodTab := ""
					Conout("SIGAPLS - Solicitar atualizacao do fonte PLSVLRPRO.PRW")
				Endif
			Endif

			BW4->(DbSetOrder(1))
			If BW4->(DbSeek(xFilial("BW4")+cOpeMov+cCodTab+aCompo[nFor2,12]))

					While BW4->BW4_CODOPE == cOpeMov .And. BW4->BW4_CODTAB == cCodTab .And. BW4->BW4_PORTE == aCompo[nFor2,12]

						If ( ( dtos(dDatAnalise) >= dtos(BW4->BW4_VIGINI) ) .And. ;
			              ( dtos(dDatAnalise) <= dtos(BW4->BW4_VIGFIN) .Or. Empty(BW4->BW4_VIGFIN) ) ) .Or. ;
			              ( !Empty(BW4->BW4_VIGINI) .And. !Empty(BW4->BW4_VIGFIN) )

								If PLSINTVAL("BW4",'BW4_VIGINI','BW4_VIGFIN',dDatAnalise)

									If nPrPrRl == 0
										nQtdCH  += Round(BW4->BW4_VLRREA/nUSMensal,2)
										nQtdVlr += BW4->BW4_VLRREA
									Else
										nQtdCH  += Round(((Round(BW4->BW4_VLRREA/nUSMensal,2))*nPrPrRl)/100,2)
										nQtdVlr += Round((Round(BW4->BW4_VLRREA*nPrPrRl,2))/100,2)
									Endif

								Endif
						ElseIf  BW4->BW4_VIGINI == CTOD(" / / ") .And. BW4->BW4_VIGFIN == CTOD(" / / ") .And. nVlrPad == 0
							nVlrPad := BW4->BW4_VLRREA
						Endif
						BW4->(dbSkip())
					EndDo
			Endif
		Endif
	ElseIf AllTrim(aCompo[nFor2,6]) $ "PLSRETREA,PLSCALRCC"
		If nPrPrRl == 0
			nQtdCH  += Round(aCompo[nFor2,3]/nUSMensal,2)
			nQtdVlr += aCompo[nFor2,3]
		Else
			nQtdCH  += Round(((Round(aCompo[nFor2,3]/nUSMensal,2))*nPrPrRl)/100,2)
			nQtdVlr += Round(((aCompo[nFor2,3])*nPrPrRl)/100,2)
		Endif
	ElseIf AllTrim(aCompo[nFor2,6]) $ "PLSRETCRR,PLSCALDP,PLSRETIN,PLSRETTCR,PLSRETUCO,PLSRETM2,PLSRETPA,PLSRETAUX"
		//Nao foi elaborado ainda uma forma de achar a quantidade de CH a partir dessas unidades
	Endif
Next

Eval(bRest)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return({nQtdCH,nQtdVlr})
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSWLIO    Ё Autor Ё xxxxxx				 Ё Data Ё 26.05.2007 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Log Caixa Preta												 Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSWLIO(aDad,aIte)
LOCAL nI := 0
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Log
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
PlsLogFil(Space(03)+Replicate("*",90),__PLSFLOGX)
PlsLogFil(Space(03)+"CABEгALHO",__PLSFLOGX)
PlsLogFil(Space(03)+Replicate("*",90),__PLSFLOGX)
For nI:=1 To Len(aDad)
    If ValType(aDad[nI,2]) <> 'A'
	    cCampo 	  := aDad[nI,1]
	    cConteudo := aDad[nI,2]
	    Do Case
	    	Case ValType(cConteudo) == 'D'
		    	cConteudo := dtoc(cConteudo)
	    	Case ValType(cConteudo) == 'L'
		    	cConteudo :=  Iif(cConteudo,STR0004,STR0005) //"SIM"###"NAO"
	    	Case ValType(cConteudo) == 'N'
	    		cConteudo :=  AllTrim( Str(cConteudo) )
	    	OtherWise
	    		cConteudo :=  AllTrim( cConteudo )
	    EndCase

	    If Empty( AllTrim( StrTran( cConteudo,"/","" ) ) )
		    cConteudo := ""
	    EndIf

	    If !Empty(AllTrim(cConteudo))
			PlsLogFil(Space(03)+cCampo+Space(15-Len(cCampo))+"["+cConteudo+"]",__PLSFLOGX)
		EndIf
	EndIf
Next
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Itens																	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PlsLogFil("",__PLSFLOGX)
PlsLogFil(Space(03)+Replicate("*",80),__PLSFLOGX)
PlsLogFil(Space(03)+"ITENS DA GUIA (EVENTOS)",__PLSFLOGX)
PlsLogFil(Space(03)+Replicate("*",80),__PLSFLOGX)
For nI := 1 To Len(aIte)
	cSeqMov 	:= PLSRETDAD(aIte[nI],"SEQMOV")
	cCodPad 	:= PLSRETDAD(aIte[nI],"CODPAD")
	cCodPro 	:= PLSRETDAD(aIte[nI],"CODPRO")
	nQtdSol 	:= PLSRETDAD(aIte[nI],"QTD",0)
	nVlrApr		:= PLSRETDAD(aIte[nI],"VLRAPR",0)
	cTpProc  	:= PLSRETDAD(aIte[nI],"TPPROC","")
	dDtProIte	:= PLSRETDAD(aIte[nI],"DATPRO", PLSRETDAD( aDad,"DATPRO",CtoD("") ) )
    cDente 		:= PLSRETDAD(aIte[nI],"DENTE","")
    cFace 		:= PLSRETDAD(aIte[nI],"FACE","")

	PlsLogFil(Space(03)+"SEQMOV ["+cSeqMov+"] CODPAD ["+cCodPad+"] CODPRO ["+cCodPro+"] QTDSOL ["+AllTrim(Str(nQtdSol,7,2))+"] TPPROC ["+cTpProc+"] DTPROC ["+DToS(dDtProIte)+"] NVLRAPR ["+AllTrim(Str(nVlrApr))+"]"+iif(PLSRETDAD(ADAD,"TIPO","1")=="4"," DENTE ["+CDENTE+"] FACE ["+CFACE+"] ",""),__PLSFLOGX)
Next
PlsLogFil("",__PLSFLOGX)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSGRVAUN  Ё Autor Ё xxxxxx				 Ё Data Ё 26.05.2007 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё 																 Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSGRVAUN(lBaseadoAtend,cNumGuia,cMatric,dDatPro,cHora,cOpeMov,cCidPri,cCodRda,cOpeSol,cCdPFSO,cCodEsp,aItens,aCriticas,cLocalExec,cTipoGrv)
LOCAL nFor		  := 0
LOCAL cCodPad	  := ""
LOCAL cCodPro	  := ""
LOCAL nQtdSol	  := 0
LOCAL cSeqMov	  := ""
LOCAL cRet        := ""
DEFAULT aItens    := {}
DEFAULT aCriticas := {}
DEFAULT cNumGuia  := ""
DEFAULT cTipoGrv  := ""

If lBaseadoAtend
	BEA->(DbSetOrder(1))
	If BEA->(MsSeek(xFilial("BEA")+cNumGuia))
		cMatric := BEA->(BEA_OPEUSR+BEA_CODEMP+BEA_MATRIC+BEA_TIPREG+BEA_DIGITO)
		dDatPro := BEA->BEA_DATPRO
		cHora   := BEA->BEA_HORPRO
		cOpeMov := BEA->BEA_OPEMOV
		cCidPri := BEA->BEA_CID
		cCodRda := BEA->BEA_CODRDA
		cOpeSol := BEA->BEA_OPESOL
		cCdPFSO := BEA->BEA_CDPFSO
		cCodEsp := BEA->BEA_CODESP

		aCriticas := {}
		BEG->(DbSetOrder(1))
		BE2->(DbSetOrder(1))
		If BE2->(MsSeek(xFilial("BE2")+BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT)))
			While ! BE2->(Eof()) .And. BEA->(BEA_FILIAL+BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT) == ;
										xFilial("BE2")+BE2->(BE2_OPEMOV+BE2_ANOAUT+BE2_MESAUT+BE2_NUMAUT)

				AaDd(aItens, { {"SEQMOV",BE2->BE2_SEQUEN},{"CODPAD",BE2->BE2_CODPAD},{"CODPRO",BE2->BE2_CODPRO},{"QTD",BE2->BE2_QTDSOL},{"QTDAUT",BE2->BE2_QTDPRO} }  )

				If BEG->(DbSeek(xFilial("BEG")+BE2->(BE2_OPEMOV+BE2_ANOAUT+BE2_MESAUT+BE2_NUMAUT+BE2_SEQUEN)))
					While ! BEG->(Eof()) .And. BE2->(BE2_FILIAL+BE2_OPEMOV+BE2_ANOAUT+BE2_MESAUT+BE2_NUMAUT+BE2_SEQUEN) == ;
												xFilial("BEG")+BEG->(BEG_OPEMOV+BEG_ANOAUT+BEG_MESAUT+BEG_NUMAUT+BEG_SEQUEN)

						AaDd(aCriticas,{BE2->BE2_SEQUEN,BEG->BEG_CODGLO,BEG->BEG_DESGLO,BEG->BEG_INFGLO})
						BEG->(DbSkip())

					Enddo
				Endif

				BE2->(DbSkip())
			Enddo
		Endif
	Else
		Conout('Falha na identificacao da guia na funcao PLSGRVAUN')
		Return
	Endif
Endif
cHora := StrTran(cHora,":","")
cHora := SubStr(cHora,1,2)+SubStr(cHora,3,2)
BXE->(RecLock("BXE",.T.))
BXE->BXE_FILIAL := xFilial("BXE")
BXE->BXE_CODSEQ := GetSX8Num("BXE","BXE_CODSEQ")
BXE->BXE_MATRIC := cMatric
BXE->BXE_DATPRO := dDatPro
BXE->BXE_HORAPR := cHora
BXE->BXE_OPEMOV := cOpeMov
BXE->BXE_CIDPRI := cCidPri
BXE->BXE_CODRDA := cCodRda
BXE->BXE_OPESOL := cOpeSol
BXE->BXE_CDPFSO := cCdPFSO
BXE->BXE_CODESP := cCodEsp

If BXE->(FieldPos("BXE_TPGRV")) > 0
	BXE->BXE_TPGRV := cTipoGrv
EndIf

If BXE->(FieldPos("BXE_ORITRA")) > 0
	BXE->BXE_ORITRA := cTipoGrv
EndIf

If BXE->(FieldPos("BXE_NUMGUI")) > 0
	BXE->BXE_NUMGUI := cNumGuia
Endif

BXE->(MsUnLock())
cRet := BXE->BXE_CODSEQ
ConfirmSX8()

For nFor := 1 To Len(aItens)
	cSeqMov := PLSRETDAD(aItens[nFor],"SEQMOV")
	cCodPad := PLSRETDAD(aItens[nFor],"CODPAD")
	cCodPro := PLSRETDAD(aItens[nFor],"CODPRO")
	nQtdSol := PLSRETDAD(aItens[nFor],"QTD",0)
	nQtdAut := PLSRETDAD(aItens[nFor],"QTDAUT",0)

	BXF->(RecLock("BXF",.T.))
		BXF->BXF_FILIAL := xFilial("BXF")
		BXF->BXF_CODSEQ := BXE->BXE_CODSEQ
		BXF->BXF_SEQMOV := cSeqMov
		BXF->BXF_CODPAD := cCodPad
		BXF->BXF_CODPRO := cCodPro
		BXF->BXF_QTD    := nQtdSol
	BXF->(MsUnLock())
Next

For nFor := 1 To Len(aCriticas)
	BXG->(RecLock("BXG",.T.))
	BXG->BXG_FILIAL := xFilial("BXG")
	BXG->BXG_CODSEQ := BXE->BXE_CODSEQ
	BXG->BXG_SEQMOV := aCriticas[nFor,1]
	BXG->BXG_CODCRI := aCriticas[nFor,2]
	BXG->BXG_DESCRI := aCriticas[nFor,3]
	BXG->BXG_INFO   := aCriticas[nFor,4]
	BXG->(MsUnLock())
Next
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(cRet)
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSEXCAUN  Ё Autor Ё xxxxxx				 Ё Data Ё 26.05.2007 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё 																 Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSEXCAUN(cNumGuia,cCodSeq)
LOCAL lRet := .F.
LOCAL cMsg
LOCAL cChave  := ""
LOCAL nOrdem
DEFAULT cCodSeq := ""

If ! Empty(cNumGuia)
	nOrdem := 4
	cChave := cNumGuia
Else
	nOrdem := 1
	cChave := cCodSeq
Endif

If ! Empty(cChave)
	SIX->(DbSetOrder(1))
	If ! SIX->( MsSeek("BXE"+Str(nOrdem,1) ) )
		cMsg := STR0036+Str(nOrdem,1)+STR0037 //"Indice "###" no arquivo BXE"
	Else
		BXE->(DbSetOrder(nOrdem))
		If BXE->(MsSeek(xFilial("BXE")+cChave))
			BXF->(DbSetOrder(1))
			While BXF->(MsSeek(xFilial("BXF")+BXE->BXE_CODSEQ))
				BXF->(RecLock("BXF",.F.))
				BXF->(DbDelete())
				BXF->(MsUnLock())
			Enddo

			BXG->(DbSetOrder(1))
			While BXG->(MsSeek(xFilial("BXG")+BXE->BXE_CODSEQ))
				BXG->(RecLock("BXG",.F.))
				BXG->(DbDelete())
				BXG->(MsUnLock())
			Enddo
			BXE->(RecLock("BXE",.F.))
			BXE->(DbDelete())
			BXE->(MsUnLock())
			lRet := .T.
		Else
			cMsg := STR0038 //"Guia/Critica nao encontrada no arquivo de autorizacoes negadas"
		Endif
	Endif
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return( {lRet,cMsg} )
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSRETDAD  Ё Autor Ё Alexander Santos     Ё Data Ё 26.05.2007 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Retorna conteudo da matriz									 Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
function PLSRETDAD(aMat,cCampo,cDefault,lId)
LOCAL nPos  	 := 0
LOCAL cRet  	 := ""
DEFAULT cDefault := ""
DEFAULT lId		 := .f.
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Pega o conteudo
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
nPos := Ascan(aMat,{ |x| AllTrim( x[1] ) == AllTrim( cCampo ) } )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Se achou
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
if nPos > 0
	if lId
		cRet := aMat[nPos,3]
	else
		cRet := aMat[nPos,2]
	endIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Compatibiliza com o valor logico enviado pela importacao xml tiss
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	if valType(cRet) == 'C' .and. cRet $ 'true,false'
		cRet := iIf(cRet=='true',"1","0")
	endIf

	if valType(cRet) <> 'L' .and. empty(cRet)
		cRet := cDefault
	endIf
else
	cRet := cDefault
endIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Fim da rotina...
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
return iIf(valType(cRet)=="C",AllTrim(cRet),cRet)
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSPUTDAD  Ё Autor Ё Alexander Santos     Ё Data Ё 26.05.2007 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Coloca conteudo na matriz									 Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
function PLSPUTDAD(aMat,cCampo,cConteudo,lnew,lEmpty,cId)
LOCAL nPos 		:= 0
DEFAULT lnew 	:= .f.
DEFAULT lEmpty 	:= .t.
DEFAULT cId		:= ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Pega o conteudo															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nPos := Ascan(aMat,{ |x| AllTrim( x[1] ) == AllTrim( cCampo ) } )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se achou 																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
if nPos > 0
	if lEmpty
		aMat[nPos,2] := cConteudo
	else
		if !empty(cConteudo)
			aMat[nPos,2] := cConteudo
		endIf
	endIf
elseIf lnew
	if lEmpty
		aadd( aMat, {cCampo , cConteudo, upper(cId) } )
	elseIf !empty(cConteudo)
		aadd( aMat, {cCampo , cConteudo, upper(cId) } )
	endIf
endIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSPEGCON  Ё Autor Ё Alexander Santos     Ё Data Ё 26.05.2007 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Monta matriz dadite											 Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSDADITE(aDadIte,aItens,cOrigem,cLibEsp,cAuditoria,cNumImp,cStatus,dDatPro,aDadRda,cAlias)
LOCAL nI		:= 1
LOCAL cCdpDrc 	:= "01"
LOCAL cBloPag 	:= "0"
LOCAL cSolRev 	:= "0"
LOCAL cHora		:= StrTran(Time(),":","")
LOCAL cTipPe  	:= BAU->BAU_TIPPE
LOCAL nQtdSol   := PLSRETDAD(aItens,"QTD",0)
LOCAL cTipEve	:= PLSRETDAD(aItens,"TIPEVE","")
LOCAL cPROCCI 	:= Iif(cTipEve$"2,3","1","0")
LOCAL cVia    	:= PLSRETDAD(aItens,'VIAAC',"")
LOCAL nPerVia 	:= Iif(cPROCCI=="1",100,0)
LOCAL cDente 	:= AllTrim( PLSRETDAD(aItens,"DENTE","") )
LOCAL cFace 	:= PLSRETDAD(aItens,"FACE","")
LOCAL cCodPad 	:= AllTrim( PLSRETDAD(aItens,"CODPAD") )
LOCAL cCodPro 	:= AllTrim( PLSRETDAD(aItens,"CODPRO") )
LOCAL aMatCam	:= {}
DEFAULT cAlias	:= "BE2"
DEFAULT cStatus := iif( Empty( PLSRETDAD(aItens,"STATUS") ),"0",PLSRETDAD(aItens,"STATUS") )
DEFAULT aDadRda	:= {}
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё se existe a sequencia nao inclui novamente
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
if ascan( aDadIte,{|x| x[1,2] == PLSRETDAD(aItens,"SEQMOV") } ) > 0
	return(nil)
endIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Via de acesso															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cVia := Iif( !Empty(cVia),cVia,Iif(cPROCCI=="1",GetNewPar("MV_PLSVAPR","0"),"") )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define campos de tratamento e conteudo									     Ё
//Ё 3 posicao do aMatCam definine se nao vai .T.ou vai .F. fazer fieldpos   	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aMatCam :={ {cAlias+"_SEQUEN",PLSRETDAD(aItens,"SEQMOV"),.T.},;
			{cAlias+"_CODPAD",PLSRETDAD(aItens,"CODPAD"),.T.},;
			{cAlias+"_CODPRO",PLSRETDAD(aItens,"CODPRO"),.T.},;
			{cAlias+"_DESPRO",PLSRETDAD(aItens,"DESCRI",""),.T.},;
			{cAlias+"_QTDSOL","Eval({|| nQtdSol })",.F.},;
			{cAlias+"_QTDPRO","Eval({|| PLSRETDAD(aItens,'QTDAUT',nQtdSol) })",.T.},;
			{cAlias+"_SALDO","Eval({|| Iif(cOrigem=='1',0,nQtdSol) })",.F.},;
			{cAlias+"_CHVNIV",PLSRETDAD(aItens,"CHVNIV",""),.F.},;
			{cAlias+"_NIVAUT",PLSRETDAD(aItens,"NIVAUT",""),.F.},;
			{cAlias+"_NIVCRI",PLSRETDAD(aItens,"NIVCRI",""),.F.},;
			{cAlias+"_NIVEL",PLSRETDAD(aItens,"NIVEL",""),.F.},;
			{cAlias+"_TPPROC",PLSRETDAD(aItens,"TPPROC",""),.F.},;
			{cAlias+"_VLRAPR","Eval({|| PLSRETDAD(aItens,'VLRAPR',0) })",.F.},;
			{cAlias+"_VALOR","Eval({|| PLSRETDAD(aItens,'VLRAPR',0) })",.F.},;
			{cAlias+"_VALTOT","Eval({|| PLSRETDAD(aItens,'QTDAUT',nQtdSol)*PLSRETDAD(aItens,'VLRAPR',0) })",.F.},;
			{cAlias+"_DATPRO","Eval({|| PLSRETDAD(aItens,'DATPRO',dDatPro) })",.T.},;
			{cAlias+"_HORPRO",PLSRETDAD(aItens,"HORINI",cHora),.F.},;
			{cAlias+"_HORINI",PLSRETDAD(aItens,"HORINI",cHora),.F.},;
			{cAlias+"_HORFIM",PLSRETDAD(aItens,"HORFIM",cHora),.T.},;
			{cAlias+"_STATUS",cStatus,.T.},;
			{cAlias+"_TIPRDA",cTipPe,.F.},;
			{cAlias+"_LIBESP",cLibEsp,.F.},;
			{cAlias+"_AUDITO",cAuditoria,.F.},;
			{cAlias+"_PROCCI",cPROCCI,.F.},;
			{cAlias+"_CDPDRC",cCdpDrc,.F.},;
			{cAlias+"_BLOPAG",cBloPag,.F.},;
			{cAlias+"_SOLREV",cSolRev,.F.},;
			{cAlias+"_NUMIMP",cNumImp,.F.},;
			{cAlias+Iif(cAlias == "BE2","_VIA","_VIACES"),cVia,.T.},;
			{cAlias+"_PERVIA",'Eval({|| nPerVia })',.F.},;
			{cAlias+"_DENREG",cDente,.F.},;
			{cAlias+"_DESREG",PLSDESDF(cCodPad + cCodPro+Space(TamSx3("BE2_CODPRO")[1]-Len(cCodPro) ) + cDente + Space( TamSx3("B05_CODIGO")[1]-Len(cDente) ),0),.F.},;
			{cAlias+"_FADENT",cFace,.F.},;
			{cAlias+"_FACDES",PLSDESDF(cFace,1),.F.},;
			{cAlias+"_PRFATD",Iif(Len(aDadRDA)>0,aDadRDA[5],""),.F.},;
			{cAlias+"_RESAUT",PLSRETDAD(aItens,"RESAUT",""),.F.},;
			{cAlias+"_MEMO1" ,PLSRETDAD(aItens,"INDCLIEVO",""),.T.},;
			{cAlias+"_TECUTI",PLSRETDAD(aItens,"TECUT",""),.F.},;
			{cAlias+"_PRPRRL","Eval({|| PLSRETDAD(aItens,'REDAC',0) })",.F.},;
			{cAlias+"_REDACR","Eval({|| PLSRETDAD(aItens,'REDAC',0) })",.F.},;
			{cAlias+"_VLCOMP","Eval({|| PLSRETDAD(aItens,'VLCOMP',0) })",.F.},;
			{cAlias+"_NRTROL","Eval({|| PLSRETDAD(aItens,'TRAITEPTU','') })",.T.},;
			{cAlias+"_NRAOPE","Eval({|| PLSRETDAD(aItens,'NRAOPE','') })",.T.},;
			{cAlias+"_PACOTE","Eval({|| PLSRETDAD(aItens,'PACOTE','') })",.T.},;
			{cAlias+"_DIAGNO",PLSRETDAD(aItens,"DIAGNO","NAO INFORMADO"),.F.},;			
			{cAlias+"_SEQPTU",PLSRETDAD(aItens,"SQ_ITEM"),.T.},;
			{cAlias+"_REGANV",PLSRETDAD(aItens,"CD_ANVISA"),.T.},;
			{cAlias+"_GUIJUR",PLSRETDAD(aItens,"ID_LIMINAR"),.T.}}
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta matriz adadite													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
bMat := " {|| AaDd(aDadIte,{ "

For nI:=1 To Len(aMatCam)
	If aMatCam[nI,3] .Or. &( cAlias+"->( FieldPos('"+aMatCam[nI,1]+"') )" ) > 0

		If At('EVAL',Upper(aMatCam[nI,2])) == 0
			bMat += "{'"+aMatCam[nI,1]+"','"+aMatCam[nI,2]+"'},"
		Else
			bMat += "{'"+aMatCam[nI,1]+"'," + aMatCam[nI,2] + " },"
		EndIf
	EndIf
Next

bMat := Left(bMat,Len(bMat)-1) + " } ) } "

Eval(&bMat)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Fim da Rotina
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
return(nil)
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLVLDMATAN Ё Autor Ё Alexander Santos     Ё Data Ё 17.07.2008 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Valida Matricula												 Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLVLDMATAN(cMatric)
LOCAL lRet := .T.

BA1->( DbSetOrder(2) ) //BA1_FILIAL + BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO
lRet := !BA1->( MsSeek( xFilial("BA1")+cMatric ) )
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica matricula antiga													Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA1->( DbSetOrder(5) ) //BA1_FILIAL + BA1_MATANT + BA1_TIPANT
If lRet
	lRet := !BA1->( MsSeek( xFilial("BA1")+cMatric ) )
EndIf
If lRet
	lRet := !BA1->( MsSeek( xFilial("BA1")+Right(cMatric,16) ) )
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona na familia													    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA3->(DbSetOrder(1))
BA3->(DbSeek(xFilial("BA3")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return lRet
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSVLDPRO  Ё Autor Ё Alexander Santos     Ё Data Ё 17.07.2008 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё VerificaГao do procedimento									 Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSVLDPRO(aItens,cLocalExec,cTipoGrv,cCidPri,cOrigem,nTp,aEventosNeg,aCriticas)
LOCAL nY,nX	  := 0
LOCAL nQtdSol := 0
LOCAL cSeqMov := ""
LOCAL cCodPad := ""
LOCAL cCodPro := ""
LOCAL lRet    := .T.
LOCAL lFatal  := .F.
LOCAL aRetFun := {}
LOCAL aTrb	  := {}
LOCAL aOldCri := {}
DEFAULT nTp   := 1
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salvo a matriz aCodCri Statica											 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aOldCri := PLLimpCCri(.F.)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica todos os itens													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nY := 1 To Len(aItens)
	cSeqMov	:= PLSRETDAD(aItens[nY],"SEQMOV")
	cCodPad	:= PLSRETDAD(aItens[nY],"CODPAD")
	cCodPro	:= PLSRETDAD(aItens[nY],"CODPRO")
	cDescri	:= PLSRETDAD(aItens[nY],"DESCRI","")
	nQtdSol := PLSRETDAD(aItens[nY],"QTD",0)
	nQtdAut := PLSRETDAD(aItens[nY],"QTDAUT",0)
	cDente  := PLSRETDAD(aItens[nY],"DENTE","")
	cFace   := PLSRETDAD(aItens[nY],"FACE","")
	cSlvPad := PLSRETDAD(aItens[nY],"SLVPAD","")
	cSlvPro := PLSRETDAD(aItens[nY],"SLVPRO","")
	aTrb	:= {}
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Limpar outras criticas													 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	PLLimpCCri(.T.)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se o procedimento informado existente na tabela padrao...     	 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	aRetFun := PLSVLDPTP(cCodPad,cCodPro,cLocalExec,cTipoGrv)
	If !aRetFun[1]
		lRet	:= .F.
		lFatal 	:= !BR8->( Found() )
		aTrb   	:= aRetFun[2]
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se o procedimento informado e obrigatorio informar o Cid...     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If nTp == 1
		If aRetFun[1]
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica se o procedimento/Cid											 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aRetFun := PLSVLDOCD(cCodPad,cCodPro,cLocalExec,cCidPri,nQtdSol,IiF( cOrigem=="2",.T.,.F. ),IiF( cOrigem=="2",.F.,.T. ),cTipoGrv,NIL)
			If !aRetFun[1]
				lRet := .F.
				aTrb := aRetFun[2]
			Endif
		EndIf
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Inclui a critica e o evento negado										 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If !aRetFun[1]
		AaDd( aEventosNeg,{cSeqMov,cCodPad,cCodPro,nQtdSol,cDescri,nQtdAut,cDente,cFace,"",cSlvPad,cSlvPro} )
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Alimenta a critica														 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		For nX := 1 To Len(aTrb)
			AaDd( aCriticas,{cSeqMov,aTrb[nX,1],aTrb[nX,2]+Iif(Len(aTrb[nX])>=3 .And. !Empty(aTrb[nX,3]),' ( '+aTrb[nX,3]+' ) ',''),cCodPad,cCodPro,cDente,cFace} )
		Next
	EndIf
Next
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Retorna com o conteudo original											 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PLLimpCCri(.F.,.T.,aOldCri)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return( { lRet , lFatal } )
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  ЁPLSXMOVREG  Ё Autor Ё Alexander Santos     Ё Data Ё 17.07.2008 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Validacoes regras de usuario local e de intercambio 			 Ё╠╠
╠╠Ё          Ё Para intercambio somente se a operadora nao estiver online	 Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSXMOVREG(aItens,lAprovLib,lTrtUsr,lRegras,lConsulta,cOrigem,cAno,cMes,dDatPro,cHora,aDadUsr,aDadRDA,cCidPri,;
					cLocalExec,cOpeSol,cCDPFSO,cPadInt,cPadCon,cRegAte,cCodPRFExe,cOpeExe,lRegPagAto,cTipoGrv,cAreaAbr,;
					cCodEsp,cCodLoc,cFilBCT,cTipoGrv,cLibEsp,cNumImp,cOpeMov,nQtdDiAut,aDadIte,aCriticas,;
					aEventosNeg,aEventosAut,lAudEmp,lFAudMOP,lFAudAte,lForcAud,lAutoCus,aRdaProf,cCodEspPro,cCodLocPro,lTrtExe,;
					aDadBea,lAto,lWeb,lInter,lSolicit,lXMLLote,lPacAudi,lPtuOnline,cRdaEDI,lPtuA1100,lConPtuOn,cTipGui,;
					cEspSol,cEspExe,cNumLib,cCarSol,cSenBSN,cAteRN)
LOCAL nFor2,nFor	:= 0
LOCAL nRecBD6		:= 0
LOCAL nQtdSol 		:= 0
LOCAL nQtdAut 		:= 0
LOCAL cSeqMov 		:= ""
LOCAL cCodPad 		:= ""
LOCAL cCodPro 		:= ""
LOCAL cTpProc 		:= ""
LOCAL cDente 		:= ""
LOCAL cFace 		:= ""
LOCAL cAuditoria	:= "0"
LOCAL cIdRespWsd    := ""
LOCAL cCrRespWsd    := ""
LOCAL cDescGlo      := ""
LOCAL lContinua 	:= .T.
LOCAL lLogEx		:= .T.
LOCAL lAudTodos     := .F.
LOCAL lCriCab       := .F.
LOCAL lNegAllIte    := .F.
LOCAL aTrb 			:= {}
LOCAL aRetFun		:= {}
LOCAL aCliente		:= {}
LOCAL aOldCri		:= {}
LOCAL aRet          := {}
LOCAL nH            := 0
LOCAL nPoa			:= 0
LOCAL aQtdBrow		:= {}
LOCAL __cSeqMov 	:= ""
LOCAL __cCodPad 	:= ""
LOCAL __cCodPro 	:= ""
LOCAL __cDescri		:= ""
LOCAL __nQtdSol 	:= ""
LOCAL __nQtdAut 	:= ""
LOCAL __cTpProc		:= ""
LOCAL __cDente  	:= ""
LOCAL __cFace   	:= ""
LOCAL __cStProc 	:= ""
LOCAL aVldGen 		:= {}
LOCAL lTratExLib  := if(allTrim(getNewPar("MV_PLEXLB","0"))=="1",.T.,.F.)
LOCAL aRetAudPTU    := {}
LOCAL lVerAllAud    := GetNewPar("MV_PLAUDTO","0") == "1"
LOCAL cCriNegAll    := GetNewPar("MV_PTCRINE","")
LOCAL aAreaBR8      := {}    
LOCAL lPermAudBR    := .F.
LOCAL nCrit      := 0 
LOCAL aBCTArea      := {}   
LOCAL aRegCriDel    := {}
LOCAL nSizeTrb      := 0  
LOCAL lDelCriArr    := .F. 
LOCAL lPtuOnUr      := .F.
LOCAL lTmpAudTod    := .F.
LOCAL aPreValid     := {}
LOCAL lBaixoRisc    := .F.
LOCAL lImpedeAud		:= .F. // Se ocorreu critica que nЦo deve gerar demanda desnecessАria na auditoria
LOCAL nTraiTePTU    	:= 0
LOCAL lChkLib 			:= GetNewPar("MV_PLSCKLB", .T.) //Indica se as regras de periodicidade e quantidade serao avaliadas na liberacao

DEFAULT lFAudMOP	:= .F.
DEFAULT lFAudAte	:= .F.
DEFAULT lForcAud	:= .F.
DEFAULT lAutoCus	:= .F.
DEFAULT lAto		:= .F.
DEFAULT lXMLLote	:= .F.
DEFAULT lPacAudi    := .F.
DEFAULT lPtuOnline  := .F.
DEFAULT lConPtuOn   := .F.
DEFAULT cTipGui		:= ""
DEFAULT cEspSol    := ""
DEFAULT cEspExe    := ""
DEFAULT cNumLib		:= ""
DEFAULT cCarSol     := ""      
DEFAULT cSenBSN     := ""
DEFAULT cAteRN		:= "0"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salvo a matriz aCodCri Statica											 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !lXMLLote
	aOldCri := PLLimpCCri(.F.)
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se recebimento de Ptu Online com itens carregados pula verificacao          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Len(aDadIte) > 0 .And. lPtuOnline
    Return({})
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se ha criticas de cabecalho                                        Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Len(aCriticas) > 0 .And. lPtuOnline
    lCriCab := .T.
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza variavel para verificacao de Abrangencia                           Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Empty(cAreaAbr)  .And. len(aDadUsr)>=65
	cAreaAbr := aDadUsr[65]
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se PTU Online e Emergencia, nao verifica Abrangecia                         Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lPtuOnline .And. cCarSol == "U"
	aVldGen := {nil,nil,nil,nil,nil,nil,.T.,nil,nil,nil,nil}
	lPtuOnUr  := .T.
EndIf  
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Trato o aCriticas quando ha criticas de cabeГalho                           Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lPtuOnUr .And. lPtuOnline .And. Len(aCriticas) > 0 
	aRegCriDel := {}
	nSizeTrb   := 0  
							
	For nCrit := 1 to len(aCriticas)

		If !Empty(aCriticas[nCrit][2])
			If Alltrim(aCriticas[nCrit][2]) $ "011/032/038/050"
				lDelCriArr := .T.           
				PlsPtuLog("Removendo crМtica de abrangйncia "+aCriticas[nCrit][2]+". Atendimento de Urgйncia/Emergйncia.")
			Else
				lDelCriArr := .F. 
			EndIf   
		EndIf	
    	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   	//Ё Marca Posicoes do Array que serao deletadas                                 Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If lDelCriArr 
			Aadd(aRegCriDel,nCrit)  
		EndIf
	Next  
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Deleta posicoes marcadas do array                                           Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If len(aRegCriDel) >0     
		For nCrit := 1 to len(aRegCriDel)
			aDel(aCriticas,aRegCriDel[(len(aRegCriDel)+1)-nCrit])//Deleto a partir das ultimas posicoes para nao perder o ponteiro
			nSizeTrb ++
		Next 
						
		aSize(aCriticas,len(aCriticas)-nSizeTrb)
	EndIf
    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se nao restou criticas, autorizo o evento                                   Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If len(aCriticas) == 0 
	 	lContinua   := .T. 
	 	lCriCab     := .F.   
	 	aEventosNeg := {}
	EndIf	
				    
EndIf		    

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё MV_PLAUDTO - Ao processar uma solicitacao Ptu Online ha a opcao de enviar	Ё
//Ё todos os itens para auditoria quando um deles for marcado para auditar      Ё
//Ё 																		    Ё
//Ё MV_PTCRINE - Indica criticas que se apresentadas, irao suplantar todas que  Ё
//Ё estiverem parametrizadas para envio a auditoria                             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lPtuOnline .And. (lVerAllAud .Or. !Empty(cCriNegAll)) .And. !lPtuA1100
	For nFor := 1 To Len(aItens)
		lContinua 	:= .T.
		cLibEsp 	:= "0"
		cAuditoria 	:= "0"
		aRetAudPTU     := {}
		aVldGen     := {}    
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Alimenta variaveis														  	Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cSeqMov 	:= PLSRETDAD(aItens[nFor],"SEQMOV")
		cCodPad 	:= PLSRETDAD(aItens[nFor],"CODPAD")+Space(TamSx3("BD6_CODPAD")[1] - Len(PLSRETDAD(aItens[nFor],"CODPAD")))
		cCodPro 	:= PLSRETDAD(aItens[nFor],"CODPRO")+Space(TamSx3("BD6_CODPRO")[1] - Len(PLSRETDAD(aItens[nFor],"CODPRO")))
		cDescri		:= PLSRETDAD(aItens[nFor],"DESCRI","")
		nQtdSol 	:= PLSRETDAD(aItens[nFor],"QTD",0)
		nQtdAut 	:= PLSRETDAD(aItens[nFor],"QTDAUT",0)
		cTpProc		:= PLSRETDAD(aItens[nFor],"TPPROC","")
		cDente  	:= PLSRETDAD(aItens[nFor],"DENTE","")+Space(TamSx3("BD6_DENREG")[1] - Len(PLSRETDAD(aItens[nFor],"DENTE","")))
		cFace   	:= PLSRETDAD(aItens[nFor],"FACE","")
		cStProc   	:= PLSRETDAD(aItens[nFor],"STPROC","")
		cDiagno	    := PLSRETDAD(aItens[nFor],"DIAGNO","")    
		cDsEvento	:= PLSRETDAD(aItens[nFor],"DSEVENTO","0")
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Ordem no BD6																Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		BD6->( DbSetOrder(1) )
		nRecBD6 := 0
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se PTU Online e Emergencia, nao verifica Abrangecia                         Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If lPtuOnline .And. cCarSol == "U"
			aVldGen  := {nil,nil,nil,nil,nil,nil,.T.,nil,nil,nil,nil}      
			lPtuOnUr := .T.
		EndIf
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se tem uma liberacao														Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If lAprovLib .And. BD6->( MsSeek(xFilial("BD6")+BEA->(BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI+BEA_ORIMOV) ) )
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё ja foi liberada pela auditoria/esta autorizada e ainda nao virou uma autorizacao  Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If BEA->BEA_STATUS == "1" .and. BD6->BD6_SITUAC == "3"
				lTrtUsr := .F.
			Endif
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Para nao pegar a liberacao no tratamento de periodicidade e outros			      Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			nRecBD6 := BD6->( Recno() )
		Endif
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se PTU Online e Emergencia, nao verifica Abrangecia                         Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If cCarSol == "U"
			aVldGen := {nil,nil,nil,nil,nil,nil,.T.,nil,nil,nil,nil}
		EndIf
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Item de Baixo Risco nao vou realizar as criticas de auditoria   			Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
		If BR8->( FieldPos("BR8_RISCO") ) > 0
	   		lBaixoRisc	:= VBaixRisco(aItens)	
		EndIf
		
		If lBaixoRisc
     			If len(aVldGen) > 0
                	aVldGen[8]  := .F.
                	aVldGen[10] := .F.
        		Else
                	aVldGen := {nil,nil,nil,nil,nil,nil,nil,.F.,nil,.F.,nil}
        		EndIf
        EndIf
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Vai checar regra para todos os casos menos quando existir uma liberacao								Ё
		//Ё O lRegras somente sera false no caso de um processo do Ptu OnLine (Meu usuario em outra operadora)	Ё
		//Ё Isso esta no fonte plstrtptu_scs2																	Ё
		//Ё Sempre tem que entrar aqui caso nao exista uma liberacao											Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If !lAprovLib .And. lRegras .Or. ( cOrigem == "2" .And. nQtdAut == 0 )

			aQtdBrow := {}	// Reinicia array.
	   		For nH := 1 To Len(aItens)
				__cSeqMov 	:= PLSRETDAD(aItens[nH],"SEQMOV")
				__cCodPad 	:= PLSRETDAD(aItens[nH],"CODPAD")+Space(TamSx3("BD6_CODPAD")[1] - Len(PLSRETDAD(aItens[nH],"CODPAD")))
				__cCodPro 	:= PLSRETDAD(aItens[nH],"CODPRO")+Space(TamSx3("BD6_CODPRO")[1] - Len(PLSRETDAD(aItens[nH],"CODPRO")))
				__cDescri	:= PLSRETDAD(aItens[nH],"DESCRI","")
				__nQtdSol 	:= PLSRETDAD(aItens[nH],"QTD",0)
				__nQtdAut 	:= PLSRETDAD(aItens[nH],"QTDAUT",0)
				__lAutoriz	:= PLSRETDAD(aItens[nH],"STPROC")=="S"
				__cTpProc	:= PLSRETDAD(aItens[nH],"TPPROC","")
				__cDente  	:= PLSRETDAD(aItens[nH],"DENTE","")+Space(TamSx3("BD6_DENREG")[1] - Len(PLSRETDAD(aItens[nH],"DENTE")))
				__cFace   	:= PLSRETDAD(aItens[nH],"FACE","")
				__cSequen	:= PLSRETDAD(aItens[nH],"SEQMOV","")
				__cStProc	:= PLSRETDAD(aItens[nH],"STPROC","")

				If (__cCodPad + __cCodPro == cCodPad + cCodPro .and. __cDente + __cFace == cDente + cFace )	// Retira o registro atual da matriz que sera enviada ao PLSAUTP()
					Loop

				Elseif !__lAutoriz 	//	Se o registro atual nЦo estiver autorizado nЦo entra na matriz.
					Loop

				Endif
		   		AaDd(aQtdBrow,{	__cCodPad,;
		     					__cCodPro,;
		        				__nQtdSol,;
		        				dDatPro,;
		        				cHora,;
			        			__cDente,;
			           			__cFace,;
	        	       			__cSequen})
			Next

			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё PLSAUTP																		      Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aRetFun := PLSAUTP( 	dDatPro,;
									cHora,;
									cCodPad,;
									cCodPro,;
									If(nQtdSol==0,1,nQtdSol),;
									aDadUsr,;
									nRecBD6,;
									Iif(lTrtExe,aRdaProf,aDadRDA),;
									"1",;
									Iif(GetNewPar("MV_PLSMODA","1")=="0",.F.,.T.),;
									cCidPri,;
									lTrtUsr,;
									cLOCALExec,;
									lSolicit,;
									cOpeSol,;
									cCDPFSO,;
									cAno,;
									cMes,;
									cPadInt,;
									cPadCon,;
									cRegAte,;
									.T.,;
									cCodPRFExe,;
									nil,;
									nil,;
									cOpeExe,;
									nil,cAteRN,nil,nil,;
									cSeqMov,;
									cNumLib,;
									lRegPagAto,;
									cTipoGrv,;
									nil,nil,nil,nil,nil,nil,;
									iif(!Empty(cRdaEDI),cRdaEDI,nil),;
									cNumLib,;
									cAreaAbr,;
									nil,nil,;
									cDente,;
									nil,;
									.F.,;
									Iif(lTratExLib, lTratExLib, (!lSolicit .Or. !empty(cCodPRFExe))),;
									.t.,;
									cTpProc,;
									cCodEspPro,;
									aQtdBrow,;
									aVldGen,;
									Iif(!Empty(cCodLocPro),cCodLocPro,cCodLoc),;
									nil,;
									nil,;
									cTpProc,;
									lWeb,;
									nil,;
									nil,;
									nil,;
									nil,;
									nil,;
									nil,;
									nil,;
									nil,;
									nil,;
									nil,;
									cEspSol,;
									cEspExe,;
									nil,;
						  			nil,;
						   			nil,;
									cStProc,;
									nil,;
									nil,;
									nil,;
									lPtuOnline,;
									lInter,;
									@aRetAudPTU )

			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Retorno																		   	  Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			lContinua  	:= aRetFun[1]
			aTrb 		:= aRetFun[2]
			
			Aadd(aPreValid,aClone(aRetFun))
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Deleta criticas de abrangencia quando atendimento de Urg/Emerg. PTU Online   Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If lPtuOnUr .and. lPtuOnLine .and. !lContinua
				aRegCriDel := {}
				nSizeTrb   := 0  
								
				For nCrit := 1 to len(aTrb)
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   		//Ё BCT_ATIVBR - Verifica se exibo ou nao as criticas apresentadas no Baixo RiscoЁ
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If !Empty(aTrb[nCrit][1])
						If Alltrim(aTrb[nCrit][1]) $ "011/032/038/050"
							lDelCriArr := .T.           
							PlsPtuLog(cCodPad+"-"+Alltrim(cCodPro)+" -> Removendo crМtica de abrangйncia "+aTrb[nCrit][1]+". Atendimento de Urgйncia/Emergйncia.")
						Else
					   		lDelCriArr := .F. 
						EndIf   
					EndIf	
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   		//Ё Marca Posicoes do Array que serao deletadas                                 Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If lDelCriArr 
						Aadd(aRegCriDel,nCrit)  
					EndIf
				Next  
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   	//Ё Deleta posicoes marcadas do array                                           Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If len(aRegCriDel) >0     
					For nCrit := 1 to len(aRegCriDel)
						aDel(aTrb,aRegCriDel[(len(aRegCriDel)+1)-nCrit])//Deleto a partir das ultimas posicoes para nao perder o ponteiro
						nSizeTrb ++
					Next 
							
					aSize(aTrb,len(aTrb)-nSizeTrb)
				EndIf
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   	//Ё Se nao restou criticas, autorizo o evento                                   Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If len(aTrb) == 0 
				  	lContinua := .T.
				EndIf	
					    
			EndIf		    	
	
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica se o evento e de Baixo Risco, caso positivo, o mesmo nao pode ser        Ё
			//Ё enviado para estudo.  															  Ё	
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If lPtuOnline .And. lBaixoRisc .And. BCT->( FieldPos("BCT_ATIVBR") ) > 0 
				
				lPermAudBR := .F.
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Verifica criticas que permitem Auditoria no Baixo Risco:			  	 Ё
				//Ё 022 - Para este procedimento necessita Guia da Empresa. 			  	 Ё	
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If !lContinua .And. len(aTrb) > 0 
					For nFor2 := 1 To Len(aTrb)
						If aTrb[nFor2][1] == __aCdCri052[1]
							lPermAudBR := .T.
						EndIf
					Next		
				EndIf
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Verifica se o evento e de Baixo Risco                                        Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If lBaixoRisc .And. !lPermAudBR .And. !lContinua   
				    	                            
					aRegCriDel := {}
					nSizeTrb   := 0  
								
					For nCrit := 1 to len(aTrb)
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   			//Ё BCT_ATIVBR - Verifica se exibo ou nao as criticas apresentadas no Baixo RiscoЁ
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If !Empty(aTrb[nCrit][1])  
							
							aBCTArea := BCT->(GetArea()) 
							BCT->(DbSetOrder(1))//BCT_FILIAL + BCT_CODOPE + BCT_PROPRI + BCT_CODGLO
		                    If BCT->(DbSeek(xFilial("BCT")+PlsIntPad()+aTrb[nCrit][1])) .And. BCT->BCT_ATIVBR == "0"
						   		lDelCriArr := .T.    
						   	Else
						   		lDelCriArr := .F. 
						   	EndIf	
						   	RestArea(aBCTArea)
						EndIf
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   			//Ё Marca Posicoes do Array que serao deletadas                                 Ё
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If lDelCriArr 
							Aadd(aRegCriDel,nCrit)  
						EndIf
					Next  
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   		//Ё Deleta posicoes marcadas do array                                           Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If len(aRegCriDel) >0     
						For nCrit := 1 to len(aRegCriDel)
							aDel(aTrb,aRegCriDel[(len(aRegCriDel)+1)-nCrit])//Deleto a partir das ultimas posicoes para nao perder o ponteiro
							nSizeTrb ++
						Next 
						
						aSize(aTrb,len(aTrb)-nSizeTrb)
					EndIf
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   		//Ё Se restou criticas, aciona o Baixo Risco                                    Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If len(aTrb) == 0 
					   	lContinua := .T.
					EndIf	
			    	
			    EndIf
	        EndIf
		Endif
        
		If !lContinua
			For nFor2 := 1 To Len(aTrb)
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Coloca na auditoria													  	 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If aTrb[nFor2,1] == __aCdCri051[1]
					cAuditoria := "1"
				EndIf
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Quando for critica de guia da empresa tb vai para auditoria ptu-online	 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If lAudEmp
					If aTrb[nFor2,1] == __aCdCri052[1]
					   cAuditoria := "1"
					EndIf
				EndIf
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Se a critica coloca na auditoria										 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If cAuditoria <> "1"
				   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   //Ё Ponto de entrada para indicar se o procedimento vai para auditoria PTU OnЁ
				   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				   If  lPtuOnline .And. ExistBlock("PLAUPTON")
				       cAuditoria := ExecBlock("PLAUPTON",.F.,.F.,{aDadUsr,aTrb,cOpeSol,aRetAudPTU} )
				      aRetAudPTU := {.T.,cAuditoria}
				   Else
					   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					   //Ё Verifico se a critica dele colocar o procedimento em auditoria			Ё
					   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					   If BCT->( FieldPos("BCT_AUDITO") ) > 0 //.And. !lConsulta -> Removido pois no Baixo Risco, a parametrizacao que define se vai ou nao para auditoria
					      BCT->( DbSetOrder(1) ) //BCT_FILIAL + BCT_CODOPE + BCT_PROPRI + BCT_CODGLO
					      If BCT->( MsSeek( xFilial("BCT")+PlsIntPad()+aTrb[nFor2,1] ) )
						     cAuditoria := Iif(BCT->BCT_AUDITO == "1","1","0")
				    	  EndIf
					   EndIf
					    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		    			//Ё aRetAudPTU indica se o item pode ser enviado ou nao para auditoria     	 |
	   					//Ё Implementado para a regra de item com valor inferior a 6 consultas       |
	       				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If len(aRetAudPTU) > 1
							cAuditoria := aRetAudPTU[2]
						EndIf
					EndIf
				EndIf
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    			//Ё lNegAllIte - Indica se determinada critica for apresentada, ela deve  	       |
				//Ё negar todos os itens do PTU msm que existe itens parametrizados para auditoria |
   				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If aTrb[nFor2,1] $ cCriNegAll
					lNegAllIte := .T.
				EndIf       
		
		    Next
		    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    		//Ё Indica que um dos itens caiu para estudo e nao e baixo risco  		     Ё
    		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		    If cAuditoria == "1" .And. !lBaixoRisc
		    	lTmpAudTod := .T.
		    Endif 
        EndIf   
        
    	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	    //Ё Ha um item com descricao, precisa enviar para auditoria       		     Ё
   		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If cDsEvento == "1" .And. !lBaixoRisc
	   		lTmpAudTod := .T.
		EndIf
	Next
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Se algum item cai para auditoria, aborta verificacao           		     Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If (lTmpAudTod .Or. lFAudMOP .Or. lFAudAte .Or. lForcAud .Or. lAutoCus .Or. lPacAudi ) .And. lVerAllAud
	    lAudTodos := .T.
	EndIf
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento dos Itens														Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nFor := 1 To Len(aItens)
	lContinua 	:= .T.
	cLibEsp 	:= "0"
	cAuditoria 	:= "0"
	lImpedeAud	:= .F.
	aRetAudPTU     := {}
	aVldGen     := {}
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Alimenta variaveis														  	Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cSeqMov 	:= PLSRETDAD(aItens[nFor],"SEQMOV")
	cCodPad 	:= PLSRETDAD(aItens[nFor],"CODPAD")+Space(TamSx3("BD6_CODPAD")[1] - Len(PLSRETDAD(aItens[nFor],"CODPAD")))
	cCodPro 	:= PLSRETDAD(aItens[nFor],"CODPRO")+Space(TamSx3("BD6_CODPRO")[1] - Len(PLSRETDAD(aItens[nFor],"CODPRO")))
	cDescri		:= PLSRETDAD(aItens[nFor],"DESCRI","")
	nQtdSol 	:= PLSRETDAD(aItens[nFor],"QTD",0)
	nQtdAut 	:= PLSRETDAD(aItens[nFor],"QTDAUT",0)
	cTpProc		:= PLSRETDAD(aItens[nFor],"TPPROC","")
	cDente  	:= PLSRETDAD(aItens[nFor],"DENTE","")+Space(TamSx3("BD6_DENREG")[1] - Len(PLSRETDAD(aItens[nFor],"DENTE","")))
	cFace   	:= PLSRETDAD(aItens[nFor],"FACE","")
	cSlvPad     := PLSRETDAD(aItens[nFor],"SLVPAD","")
	cSlvPro		:= PLSRETDAD(aItens[nFor],"SLVPRO","")
	cStProc   	:= PLSRETDAD(aItens[nFor],"STPROC","")
	cDiagno	:= PLSRETDAD(aItens[nFor],"DIAGNO","")
	cDsEvento	:= PLSRETDAD(aItens[nFor],"DSEVENTO","0")
	
	If lPtuA1100
	    cIdRespWsd := PLSRETDAD(aItens[nFor],"ID_RESPWSD","")
	    cCrRespWsd := PLSRETDAD(aItens[nFor],"CD_MENS_ER","")
	EndIf

	// Ordem no BD6
	BD6->( DbSetOrder(1) )
	nRecBD6 := 0

	// Se tem uma liberacao	verifica-se novamente apenas quantidade e periodicidade
	If lAprovLib .And. BD6->( MsSeek(xFilial("BD6")+BEA->(BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI+BEA_ORIMOV) ) )

		// Ja foi liberada pela auditoria/esta autorizada e ainda nao virou uma autorizacao
		aVldGen := {.T.,.T.,.F.,.F.,.F.,.F.,.F.,.F.,.F.,.F.,.F.}
		
		// Para nao pegar a liberacao no tratamento de periodicidade e outros
		nRecBD6 := BD6->( Recno() )
	EndIf

	// Se for liberaГЦo o parametro MV_PLSCKLB estiver desativado, nao se verifica a periodicidade e quantidade. Demais verificacoes sao feitas normalmente.
	If cTipGui == '02' .and. lSolicit
		if !lChkLib		
			aVldGen := {.F.,.F.,nil,nil,nil,nil,nil,nil,nil,nil,nil}
		else
			aVldGen := {.T.,.T.,nil,nil,nil,nil,nil,nil,nil,nil,nil}
		endif
	EndIf 

	// Se eh guia de honorario individual nao checa qtd e periodicidade, sС carencia idade e sexo
	If cTipGui == '06'
		aVldGen := {.F.,.F.,.T.,.F.,.T.,.T.,.F.,.F.,.F.,.F.,.F.}
	EndIf
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se PTU Online e Emergencia, nao verifica Abrangecia                         Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lPtuOnline .And. cCarSol == "U"
		aVldGen  := {nil,nil,nil,nil,nil,nil,.T.,nil,nil,nil,nil}      
		lPtuOnUr := .T.
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Item de Baixo Risco nao vou realizar as criticas de auditoria   			Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
	If !lBaixoRisc .And. BR8->( FieldPos("BR8_RISCO") ) > 0
   		lBaixoRisc	:= VBaixRisco(aItens)	
	EndIf
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Item de Baixo Risco nao vou realizar as criticas de auditoria   			Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
	If lBaixoRisc .And. lPtuOnline
    		If len(aVldGen) > 0
               	aVldGen[8]  := .F.
               	aVldGen[10] := .F.
       		Else
               	aVldGen := {nil,nil,nil,nil,nil,nil,nil,.F.,nil,.F.,nil}
       		EndIf
    EndIf
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Vai checar regra para todos os casos menos quando existir uma liberacao								Ё
	//Ё O lRegras somente sera false no caso de um processo do Ptu OnLine (Meu usuario em outra operadora)	Ё
	//Ё Isso esta no fonte plstrtptu_scs2																	Ё
	//Ё Sempre tem que entrar aqui caso nao exista uma liberacao											Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

	//Mesmo quando jА existir uma liberaГЦo, as regras de quantidade e periodicidade devem ser verificadas novamente
	//jА que a quantidade de eventos sendo autorizados pode ser alterada durante a execuГЦo.
	If ( lRegras .or. ( cOrigem == "2" .and. nQtdAut == 0 ) ) .and. cDsEvento == '0'

		aQtdBrow := {}	// Reinicia array.

		For nH := 1 To Len(aItens)
		
			__cSeqMov 	:= PLSRETDAD(aItens[nH],"SEQMOV")
			__cCodPad 	:= PLSRETDAD(aItens[nH],"CODPAD")+Space(TamSx3("BD6_CODPAD")[1] - Len(PLSRETDAD(aItens[nH],"CODPAD")))
			__cCodPro 	:= PLSRETDAD(aItens[nH],"CODPRO")+Space(TamSx3("BD6_CODPRO")[1] - Len(PLSRETDAD(aItens[nH],"CODPRO")))
			__cDescri	:= PLSRETDAD(aItens[nH],"DESCRI","")
			__nQtdSol 	:= PLSRETDAD(aItens[nH],"QTD",0)
			__nQtdAut 	:= PLSRETDAD(aItens[nH],"QTDAUT",0)
			__lAutoriz	:= PLSRETDAD(aItens[nH],"STPROC")=="S"
			__cTpProc	:= PLSRETDAD(aItens[nH],"TPPROC","")
			__cDente  	:= PLSRETDAD(aItens[nH],"DENTE","")+Space(TamSx3("BD6_DENREG")[1] - Len(PLSRETDAD(aItens[nH],"DENTE")))
			__cFace   	:= PLSRETDAD(aItens[nH],"FACE","")
			__cSequen	:= PLSRETDAD(aItens[nH],"SEQMOV","")
			__cStProc	:= PLSRETDAD(aItens[nH],"STPROC","")

			If (__cCodPad + __cCodPro == cCodPad + cCodPro .and. __cDente + __cFace == cDente + cFace )	// Retira o registro atual da matriz que sera enviada ao PLSAUTP()
				Loop

			Elseif !__lAutoriz //	Se o registro atual nЦo estiver autorizado nЦo entra na matriz.
				Loop

			Endif
			
	   		AaDd(aQtdBrow,{	__cCodPad,__cCodPro,__nQtdSol,dDatPro,cHora,__cDente,__cFace,__cSequen})
		Next

		// Se ja fez pre validacao, nao precisa rodar novamente a PLSAUTP
		If nFor <= len(aPreValid)   
			aRetFun := aPreValid[nFor]
		Else

			// PLSAUTP
			aRetFun := PLSAUTP( dDatPro,;
								cHora,;
								cCodPad,;
								cCodPro,;
								If(nQtdSol==0,1,nQtdSol),;
								aDadUsr,;
								nRecBD6,;
								Iif(lTrtExe,aRdaProf,aDadRDA),;
								"1",;
								Iif(GetNewPar("MV_PLSMODA","1")=="0",.F.,.T.),;
								cCidPri,;
								lTrtUsr,;
								cLOCALExec,;
								lSolicit,;
								cOpeSol,;
								cCDPFSO,;
								cAno,;
								cMes,;
								cPadInt,;
								cPadCon,;
								cRegAte,;
								.T.,;
								cCodPRFExe,;
								nil,;
								nil,;
								cOpeExe,;
								nil,cAteRN,nil,nil,nil,nil,;
								lRegPagAto,;
								cTipoGrv,;
								nil,nil,nil,nil,nil,nil,;
								iif(!Empty(cRdaEDI),cRdaEDI,nil),;
								cNumLib,;
								cAreaAbr,;
								nil,;
								nil,;
								cDente,;
								nil,;
								.f.,;
								Iif(lTratExLib, lTratExLib, (!lSolicit .Or. !empty(cCodPRFExe))),;
								.t.,;
								cTpProc,;
								cCodEspPro,;
								aQtdBrow,;
								aVldGen,;
								Iif(!Empty(cCodLocPro),cCodLocPro,cCodLoc),;
								nil,;
								nil,;
								cTpProc,;
								lWeb,;
								nil,;
								nil,;
								nil,;
								nil,;
								nil,;
								nil,;
								nil,;
								nil,;
								nil,;
								nil,;
								cEspSol,;
								cEspExe,;
								nil,;
								nil,;
								nil,;
								cStProc,;
								nil,;
								nil,;
								nil,;
								lPtuOnline,;
								lInter,;
								@aRetAudPTU )
        EndIf
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Retorno																		   	  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		lContinua	:= aRetFun[1]
		aTrb		:= aRetFun[2]
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Deleta criticas de abrangencia quando atendimento de Urg/Emerg. PTU Online   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		if lPtuOnUr .And. lPtuOnLine .and. !lContinua
			aRegCriDel := {}
			nSizeTrb   := 0  
							
			For nCrit := 1 to len(aTrb)
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   		//Ё Removo as criticas de Abrangencia que nao podem ser exibidas                 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If !Empty(aTrb[nCrit][1])
					If Alltrim(aTrb[nCrit][1]) $ "011/032/038/050"
						lDelCriArr := .T.           
						PlsPtuLog(cCodPad+"-"+cCodPro+" -> Removendo crМtica de abrangЙncia "+aTrb[nCrit][1]+". Atendimento de UrgЙncia/EmergЙncia.")
					Else
				   		lDelCriArr := .F. 
					EndIf   
				EndIf	
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   		//Ё Marca Posicoes do Array que serao deletadas                                 Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If lDelCriArr 
					Aadd(aRegCriDel,nCrit)  
				EndIf
			Next  
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   	//Ё Deleta posicoes marcadas do array                                           Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If len(aRegCriDel) >0     
				For nCrit := 1 to len(aRegCriDel)
					aDel(aTrb,aRegCriDel[(len(aRegCriDel)+1)-nCrit])//Deleto a partir das ultimas posicoes para nao perder o ponteiro
					nSizeTrb ++
				Next 
						
				aSize(aTrb,len(aTrb)-nSizeTrb)
			EndIf
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   	//Ё Se nao restou criticas, autorizo o evento                                   Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If len(aTrb) == 0 
			  	lContinua := .T.
			EndIf	
				    
		endIf
   		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica se o evento e de Baixo Risco, caso positivo, o mesmo nao pode ser        Ё
		//Ё enviado para estudo.  															  Ё	
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If lPtuOnline .and. lBaixoRisc .and. BCT->( FieldPos("BCT_ATIVBR") ) > 0
		 
			lPermAudBR := .F.
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica criticas que permitem Auditoria no Baixo Risco:			  	 Ё
			//Ё 022 - Para este procedimento necessita Guia da Empresa. 			  	 Ё	
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If !lContinua .And. len(aTrb) > 0 
				For nFor2 := 1 To Len(aTrb)
					If aTrb[nFor2][1] == __aCdCri052[1]
						lPermAudBR := .T.
					EndIf
				Next		
			EndIf
			
				
				If !lPermAudBR .And. !lContinua 
					    	                            
					aRegCriDel := {}
					nSizeTrb   := 0  
							
					For nCrit := 1 to len(aTrb)
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   				//Ё BCT_ATIVBR - Verifica se exibo ou nao as criticas apresentadas no Baixo RiscoЁ
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If !Empty(aTrb[nCrit][1])  
						
							aBCTArea := BCT->(GetArea()) 
							BCT->(DbSetOrder(1))//BCT_FILIAL + BCT_CODOPE + BCT_PROPRI + BCT_CODGLO
	                        If BCT->(DbSeek(xFilial("BCT")+PlsIntPad()+aTrb[nCrit][1])) .And. BCT->BCT_ATIVBR == "0"
						   		lDelCriArr := .T.    
					   		PlsPtuLog(cCodPad+"-"+Alltrim(cCodPro)+" -> CrМtica "+aTrb[nCrit][1]+" nЦo serА apresentada devido ao campo BCT_ATIVBR.")
						   	Else
						   		lDelCriArr := .F. 
						   	EndIf	
						   	RestArea(aBCTArea)
						EndIf
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   				//Ё Marca Posicoes do Array que serao deletadas                                 Ё
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If lDelCriArr 
							Aadd(aRegCriDel,nCrit)  
						EndIf
					Next  
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   			//Ё Deleta posicoes marcadas do array                                           Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If len(aRegCriDel) >0     
						For nCrit := 1 to len(aRegCriDel)
							aDel(aTrb,aRegCriDel[(len(aRegCriDel)+1)-nCrit])//Deleto a partir das ultimas posicoes para nao perder o ponteiro
							nSizeTrb ++
						Next 
						
						aSize(aTrb,len(aTrb)-nSizeTrb)
					EndIf
				   	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   			//Ё Se restou criticas, aciona o Baixo Risco                                    Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If len(aTrb) > 0 
				    	aRetAudPTU := {.T.,"0"}	   
				    Else
				    	lContinua := .T.
				    EndIf	
		    	EndIf

        EndIf
   		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se for solicitacao de consulta PTU Online realizo a gravacao posteriormente Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If !lConPtuOn
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Utiliza as criticas de cabecalho se existirem								   	  Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If lCriCab
			    lContinua := .F.
			    aTrb      := {}
			    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Remove criticas de Baixo Risco se houver   								   	      Ё
		  		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   	If lPtuOnline .And. lBaixoRisc .And. BCT->( FieldPos("BCT_ATIVBR") ) > 0 
					lPermAudBR := .F.
		
					BR8->(DbSetOrder(1))//BR8_FILIAL + BR8_CODPAD + BR8_CODPSA + BR8_ANASIN  
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Verifica criticas que permitem Auditoria no Baixo Risco:			  	 Ё
					//Ё 022 - Para este procedimento necessita Guia da Empresa. 			  	 Ё	
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If len(aCriticas) > 0 
						For nFor2 := 1 To Len(aCriticas)
							If aCriticas[nFor2][1] == __aCdCri052[1]
								lPermAudBR := .T.
							EndIf
						Next		
					EndIf
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Verifica se o evento e de Baixo Risco                                        Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If !lPermAudBR 
					   	                            
						aRegCriDel := {}
						nSizeTrb   := 0  
									
						For nCrit := 1 to len(aCriticas)
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   			//Ё BCT_ATIVBR - Verifica se exibo ou nao as criticas apresentadas no Baixo RiscoЁ
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							If !Empty(aCriticas[nCrit][2])  
								
								aBCTArea := BCT->(GetArea()) 
								BCT->(DbSetOrder(1))//BCT_FILIAL + BCT_CODOPE + BCT_PROPRI + BCT_CODGLO
			                    If BCT->(DbSeek(xFilial("BCT")+PlsIntPad()+aCriticas[nCrit][2])) .And. BCT->BCT_ATIVBR == "0"
							   		lDelCriArr := .T.    
							   		PlsPtuLog(cCodPad+"-"+cCodPro+" -> CrМtica "+aCriticas[nCrit][2]+" nЦo serА apresentada devido ao campo BCT_ATIVBR.")
							   	Else
							   		lDelCriArr := .F. 
							   	EndIf	
							   	RestArea(aBCTArea)
							EndIf
							//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   			//Ё Marca Posicoes do Array que serao deletadas                                 Ё
							//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							If lDelCriArr 
								Aadd(aRegCriDel,nCrit)  
							EndIf
						Next  
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   		//Ё Deleta posicoes marcadas do array                                           Ё
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If len(aRegCriDel) >0     
							For nCrit := 1 to len(aRegCriDel)
								aDel(aCriticas,aRegCriDel[(len(aRegCriDel)+1)-nCrit])//Deleto a partir das ultimas posicoes para nao perder o ponteiro
								nSizeTrb ++
							Next 
								
							aSize(aCriticas,len(aCriticas)-nSizeTrb)
						EndIf
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   		//Ё Se restou criticas, aciona o Baixo Risco                                    Ё
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If len(aRetAudPTU) == 0 
						If len(aCriticas) > 0 
						   	aRetAudPTU := {.T.,"0"}	   
						Else
						   	lContinua := .T.
						EndIf
				    EndIf
				    EndIf

		        EndIf

			    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   		//Ё Se baixo risco nao posso auditar com criticas de cabecalho 	  					  Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			    If len(aRetAudPTU) > 1 .And. aRetAudPTU[1]
			    	cAuditoria := "0"
			    	For nPoa :=1 To Len(aCriticas)
			    		If len(aCriticas[nPoa]) == 7
			    			Aadd(aCriticas[nPoa],{.T.,cAuditoria})
			    		EndIf
				    Next
			    Else //If !lConsulta -> Removido pois no Baixo Risco, a parametrizacao que define se vai ou nao para auditoria
				    BCT->( DbSetOrder(1) )
				    For nPoa :=1 To Len(aCriticas)
					    If !Empty(aCriticas[nPoa,2])
						    If BCT->( MsSeek( xFilial("BCT")+PlsIntPad()+aCriticas[nPoa,2] ) )
								cAuditoria := Iif(BCT->BCT_AUDITO == "1","1","0")
								If cAuditoria == '1'
									exit
								Endif
							EndIf
						Endif
					NExt
				EndIf
			EndIf

			If lContinua .And. !lAudTodos
				PLSPUTDAD(aItens[nFor],"NIVAUT",aRetFun[3],.T.)
				PLSPUTDAD(aItens[nFor],"CHVNIV",aRetFun[4],.T.)
				PLSPUTDAD(aItens[nFor],"NIVCRI","",.T.)
			Else
				PLSPUTDAD(aItens[nFor],"NIVAUT","",.T.)
				PLSPUTDAD(aItens[nFor],"CHVNIV",aRetFun[4],.T.)
				PLSPUTDAD(aItens[nFor],"NIVCRI",aRetFun[3],.T.)
			Endif
		EndIf
		//Eu tenho que limpar as criticas pois caso isso nao seja feita o sistema 
		//pode pegar a critica de um procedimento e colocar no outro
		PLLimpCCri(.T.)
	Else

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Limpar outras criticas													 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		PLLimpCCri(.T.)
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Valida procedimento
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		aRetFun  	:= PLSVLDPTP(cCodPad,cCodPro,cLocalExec,cTipoGrv)
		lContinua	:= aRetFun[1]
		If !lContinua
			aTrb := aRetFun[2]
		EndIf
	EndIf
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se e uma importacao A1100												  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If lPtuA1100
        If cIdRespWsd == "2" //Autorizado
        	AaDd(aEventosAut,{cSeqMov,cCodPad,cCodPro,nQtdSol,cDescri,nQtdAut,cDente,cFace,"",cSlvPad,cSlvPro})
	  		PLSDADITE(aDadIte,aItens[nFor],cOrigem,cLibEsp,"0",cNumImp,"1",dDatPro,aDadRda)
        Else
            BCT->(DbSetOrder(4))//BCT_FILIAL+BCT_CODOPE+BCT_CODED2
            If BCT->(DbSeek(xFilial("BCT")+PlsIntPad()+cCrRespWsd))
                cCrRespWsd := BCT->(BCT_PROPRI+BCT_CODGLO)
                cDescGlo   := BCT->BCT_DESCRI
                PLSPOSGLO(PLSINTPAD(),cCrRespWsd,BCT->BCT_DESCRI)
            Else
                cCrRespWsd := "999"
                cDescGlo   := cCrRespWsd +" - CRITICA PTU ONLINE NAO ENCONTRADA"
            EndIf
            PLSDADITE(aDadIte,aItens[nFor],cOrigem,cLibEsp,"0",cNumImp,,dDatPro,aDadRda)
			AaDd( aCriticas,{cSeqMov,cCrRespWsd,cDescGlo,"01"/*01*/,cCodPro,"",""} )
	    EndIf
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se autorizou ou criticou                                    					  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	ElseIf !lContinua 
	
		//Se for solicitacao de consulta PTU Online realizo a gravacao posteriormente 
		If !lConPtuOn
			BCT->( DbSetOrder(1) ) //BCT_FILIAL + BCT_CODOPE + BCT_PROPRI + BCT_CODGLO
			For nFor2 := 1 To Len(aTrb)
			
				//somente verifica no codigo da critica e nao no detalhamento.			
				if !empty(aTrb[nFor2,1])

					//Se vai para liberacao especial											 
	            	cLibEsp := PLSLIBESP(cFilBCT+cOpeMov+aTrb[nFor2,1],cLibEsp,cOrigem,cCodPad,cCodPro)
	
					//Se a critica coloca na auditoria										 
					if cAuditoria <> "1"
					
				       //Ponto de entrada para indicar se o procedimento vai para auditoria PTU On
				       if  lPtuOnline .And. ExistBlock("PLAUPTON")
					       cAuditoria := ExecBlock("PLAUPTON",.F.,.F.,{aDadUsr,aTrb,cOpeSol,aRetAudPTU} )
					       aRetAudPTU := {.T.,cAuditoria}
				       else
						    //Verifico se a critica dele colocar o procedimento em auditoria
					   		 
						    if BCT->( MsSeek( xFilial("BCT")+PlsIntPad()+aTrb[nFor2,1] ) )
								cAuditoria := Iif(BCT->BCT_AUDITO == "1","1","0")
						    endIf
						   	
						   	
							//aRetAudPTU indica se o item pode ser enviado ou nao para auditoria     	 
	       					//Implementado para a regra de item com valor inferior a 6 consultas     	 
							if len(aRetAudPTU) > 1
								cAuditoria := aRetAudPTU[2]
								lAudTodos  := .F. //Se baixo risco, nao posso enviar registros para auditoria
							endIf
							
							//Nao posso enviar o item para estudo, devo forcar a negacao      		 
							if lNegAllIte
								if cAuditoria == "1"
									PlsPtuLog("Utilizado o parБmetro MV_PTCRINE para nao permitir o envio de eventos para Auditoria.")
								endIf
	
								if len(aRetAudPTU) > 1
									aRetAudPTU[2] := "0"
								else
									cAuditoria := "0"
									aRetAudPTU := {.T.,cAuditoria}
								endIf
							else
								//Coloca na auditoria													  	 
								if aTrb[nFor2,1] == __aCdCri051[1] .And. len(aRetAudPTU) < 2
									cAuditoria := "1"
								endIf
								//Quando for critica de guia da empresa tb vai para auditoria ptu-online
								if lAudEmp
									if aTrb[nFor2,1] == __aCdCri052[1] .And. len(aRetAudPTU) < 2
									   cAuditoria := "1"
									endIf
								endIf
							endif
					   endIf
					endIf
				endIf	
				//Aqui eu evito de gerar demanda desnecessАria na auditoria caso ocorra alguma critica absurda no portal (parametrizado no cadastro da critica), exemplo Sexo incompativel nЦo precisa ir pra auditoria, caso o procedimento tambИm esteja configurado pra auditar
				If BCT->(FieldPos("BCT_NAOAUD")) > 0					
					If BCT->BCT_NAOAUD == "1"
						cAuditoria := "0"
						lImpedeAud := .T.
					EndIf					 
				EndIf 
				AaDd( aCriticas,{cSeqMov,aTrb[nFor2,1],AllTrim(aTrb[nFor2,2])+Iif(Len(aTrb[nFor2])>=3 .And. !Empty(aTrb[nFor2,3]),' ( '+aTrb[nFor2,3]+' ) ',''),aTrb[nFor2,6],aTrb[nFor2,7],"","",Iif(len(aRetAudPTU) > 1,{.T.,cAuditoria},{.F.,""})} )
			Next
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Ajusta baixo risco quando houver critica de cabecalho					 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If len(aTrb) == 0 .And. lCriCab .And. len(aRetAudPTU) > 1 
				cAuditoria := aRetAudPTU[2] 
				lAudTodos  := .F. //Se baixo risco, nao posso enviar registros para auditoria
			EndIf
			//Aqui eu evito de gerar demanda desnecessАria na auditoria caso ocorra alguma critica absurda no portal (parametrizado no cadastro da critica), exemplo Sexo incompativel nЦo precisa ir pra auditoria, caso o procedimento tambИm esteja configurado pra auditar
			If lImpedeAud				
				cAuditoria := "0"
			EndIf
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Matriz																	 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды			
			If cAuditoria == "0" .And. Len(aCriticas) > 0  
				nPosNRAOPE := Ascan(aItens[nFor],{|x| x[1] == "NRAOPE"})	            
				If nPosNRAOPE > 0 
					aItens[nFor][nPosNRAOPE] := REPLICATE ("0",10) 
		        Else
					Aadd(aItens[nFor],{"NRAOPE",REPLICATE ("0",10)}) 
				Endif   			
			EndIf
			PLSDADITE(aDadIte,aItens[nFor],cOrigem,cLibEsp,IIf(lAudTodos,"1",cAuditoria),cNumImp,,dDatPro,aDadRda)

			AaDd(aEventosNeg,{cSeqMov,cCodPad,cCodPro,nQtdSol,cDescri,nQtdAut,cDente,cFace,"",cSlvPad,cSlvPro})
		Else
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Retorno para solicitacao de consulta PTU Online  					     Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aRet := {.F.}
		EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se for solicitacao online com descricao de mat/met que nao esta na tabelaЁ
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	ElseIf lFAudMOP .or. cDsEvento == '1'
		PLSPUTDAD(aItens[nFor],"NIVAUT","",.T.)
		PLSPUTDAD(aItens[nFor],"CHVNIV","",.T.)
		PLSPUTDAD(aItens[nFor],"NIVCRI","OLN",.T.)

      	cAuditoria := "1"
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica Critica														 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		PLSPOSGLO(PLSINTPAD(),__aCdCri203[1],__aCdCri203[2])
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Critica																  	 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
		nPosNRAOPE := Ascan(aItens[nFor],{|x| x[1] == "NRAOPE"})
            
		If Empty(cSenBSN)
  	   		cSenBSN:= PLSNRAOPE()
		EndIf
		If nPosNRAOPE > 0 
			aItens[nFor][nPosNRAOPE] := cSenBSN 
        Else
			Aadd(aItens[nFor],{"NRAOPE",cSenBSN}) 
		Endif   

		PLSDADITE(aDadIte,aItens[nFor],cOrigem,cLibEsp,cAuditoria,cNumImp,,dDatPro,aDadRda)

		AaDd(aCriticas,{cSeqMov,__aCdCri203[1],PLSBCTDESC(),cCodPad,cCodPro,cDente,cFace})
		AaDd(aEventosNeg,{cSeqMov,cCodPad,cCodPro,nQtdSol,cDescri,nQtdAut,cDente,cFace,"",cSlvPad,cSlvPro})
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se for solicitacao online com data de atendimento vai pra auditoria	   	 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	ElseIf lFAudAte
		PLSPUTDAD(aItens[nFor],"NIVAUT","",.T.)
		PLSPUTDAD(aItens[nFor],"CHVNIV","",.T.)
		PLSPUTDAD(aItens[nFor],"NIVCRI","OLN",.T.)

		cAuditoria := "1"
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica Critica														 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		PLSPOSGLO(PLSINTPAD(),__aCdCri106[1],__aCdCri106[2])
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Critica																  	 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nPosNRAOPE := Ascan(aItens[nFor],{|x| x[1] == "NRAOPE"})
            
		If Empty(cSenBSN)
  	   		cSenBSN:= PLSNRAOPE()
		EndIf
		If nPosNRAOPE > 0 
			aItens[nFor][nPosNRAOPE] := cSenBSN 
        Else
			Aadd(aItens[nFor],{"NRAOPE",cSenBSN}) 
		Endif   

		PLSDADITE(aDadIte,aItens[nFor],cOrigem,cLibEsp,cAuditoria,cNumImp,,dDatPro,aDadRda)

		AaDd(aCriticas,{cSeqMov,__aCdCri106[1],PLSBCTDESC(),cCodPad,cCodPro,cDente,cFace})
		AaDd(aEventosNeg,{cSeqMov,cCodPad,cCodPro,nQtdSol,cDescri,nQtdAut,cDente,cFace,"",cSlvPad,cSlvPro})
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se for solicitacao online com msg de observacao deve ir para auditoria   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	ElseIf lForcAud
		PLSPUTDAD(aItens[nFor],"NIVAUT","",.T.)
		PLSPUTDAD(aItens[nFor],"CHVNIV","",.T.)
		PLSPUTDAD(aItens[nFor],"NIVCRI","OLN",.T.)

		cAuditoria := "1"
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica Critica														 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		PLSPOSGLO(PLSINTPAD(),__aCdCri202[1],__aCdCri202[2])
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Critica																     Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nPosNRAOPE := Ascan(aItens[nFor],{|x| x[1] == "NRAOPE"})
            
		If Empty(cSenBSN)
  	   		cSenBSN:= PLSNRAOPE()
		EndIf
		If nPosNRAOPE > 0 
			aItens[nFor][nPosNRAOPE] := cSenBSN 
        Else
			Aadd(aItens[nFor],{"NRAOPE",cSenBSN}) 
		Endif   

		PLSDADITE(aDadIte,aItens[nFor],cOrigem,cLibEsp,cAuditoria,cNumImp,,dDatPro,aDadRda)

		AaDd(aCriticas,{cSeqMov,__aCdCri202[1],PLSBCTDESC(),cCodPad,cCodPro,cDente,cFace})
		AaDd(aEventosNeg,{cSeqMov,cCodPad,cCodPro,nQtdSol,cDescri,nQtdAut,cDente,cFace,"",cSlvPad,cSlvPro})
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se for solicitacao online com alto custo deve ir para auditoria   	     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	ElseIf lAutoCus
		PLSPUTDAD(aItens[nFor],"NIVAUT","",.T.)
		PLSPUTDAD(aItens[nFor],"CHVNIV","",.T.)
		PLSPUTDAD(aItens[nFor],"NIVCRI","OLN",.T.)

		cAuditoria := "1"
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica Critica														 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		PLSPOSGLO(PLSINTPAD(),__aCdCri104[1],__aCdCri104[2])
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Critica																     Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nPosNRAOPE := Ascan(aItens[nFor],{|x| x[1] == "NRAOPE"})
            
		If Empty(cSenBSN)
  	   		cSenBSN:= PLSNRAOPE()
		EndIf
		If nPosNRAOPE > 0 
			aItens[nFor][nPosNRAOPE] := cSenBSN 
        Else
			Aadd(aItens[nFor],{"NRAOPE",cSenBSN}) 
		Endif   

		PLSDADITE(aDadIte,aItens[nFor],cOrigem,cLibEsp,cAuditoria,cNumImp,,dDatPro,aDadRda)

		AaDd(aCriticas,{cSeqMov,__aCdCri104[1],PLSBCTDESC(),cCodPad,cCodPro,cDente,cFace})
		AaDd(aEventosNeg,{cSeqMov,cCodPad,cCodPro,nQtdSol,cDescri,nQtdAut,cDente,cFace,"",cSlvPad,cSlvPro})
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se solicitacao com pacote, envia para auditoria                 	     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	ElseIf lPacAudi
		PLSPUTDAD(aItens[nFor],"NIVAUT","",.T.)
		PLSPUTDAD(aItens[nFor],"CHVNIV","",.T.)
		PLSPUTDAD(aItens[nFor],"NIVCRI","OLN",.T.)

		cAuditoria := "1"
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica Critica														 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		PLSPOSGLO(PLSINTPAD(),__aCdCri200[1],__aCdCri200[2])
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Critica																     Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nPosNRAOPE := Ascan(aItens[nFor],{|x| x[1] == "NRAOPE"})
            
		If Empty(cSenBSN)
  	   		cSenBSN:= PLSNRAOPE()
		EndIf
		If nPosNRAOPE > 0 
			aItens[nFor][nPosNRAOPE] := cSenBSN 
        Else
			Aadd(aItens[nFor],{"NRAOPE",cSenBSN}) 
		Endif   

		PLSDADITE(aDadIte,aItens[nFor],cOrigem,cLibEsp,cAuditoria,cNumImp,,dDatPro,aDadRda)

		AaDd(aCriticas,{cSeqMov,__aCdCri200[1],PLSBCTDESC(),cCodPad,cCodPro,cDente,cFace})
		AaDd(aEventosNeg,{cSeqMov,cCodPad,cCodPro,nQtdSol,cDescri,nQtdAut,cDente,cFace,"",cSlvPad,cSlvPro})
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Envia todos itens a auditoria quando um unico for marcado para auditar   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	ElseIf lAudTodos
		PLSPUTDAD(aItens[nFor],"NIVAUT","",.T.)
		PLSPUTDAD(aItens[nFor],"CHVNIV","",.T.)
		PLSPUTDAD(aItens[nFor],"NIVCRI","OLN",.T.)

		cAuditoria := "1"
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica Critica														 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		PLSPOSGLO(PLSINTPAD(),__aCdCri107[1],__aCdCri107[2])
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Critica																     Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nPosNRAOPE := Ascan(aItens[nFor],{|x| x[1] == "NRAOPE"})
            
		If Empty(cSenBSN)
  	   		cSenBSN:= PLSNRAOPE()
		EndIf
		If nPosNRAOPE > 0 
			aItens[nFor][nPosNRAOPE] := cSenBSN 
        Else
			Aadd(aItens[nFor],{"NRAOPE",cSenBSN}) 
		Endif   

		PLSDADITE(aDadIte,aItens[nFor],cOrigem,cLibEsp,cAuditoria,cNumImp,,dDatPro,aDadRda)

		AaDd(aCriticas,{cSeqMov,__aCdCri107[1],PLSBCTDESC(),cCodPad,cCodPro,cDente,cFace})
		AaDd(aEventosNeg,{cSeqMov,cCodPad,cCodPro,nQtdSol,cDescri,nQtdAut,cDente,cFace,"",cSlvPad,cSlvPro})
	Else
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se for solicitacao de consulta PTU Online realizo a gravacao posteriormente Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If !lConPtuOn

			If Ascan(aEventosNeg,{|x| AllTrim(x[1]+x[2]+x[3]+x[7]+x[8]) == AllTrim(cSeqMov+cCodPad+cCodPro+cDente+cFace) } ) > 0
			   Loop
			EndIf

			If ( nPos := Ascan(aCriticas,{|x| x[2]+AllTrim(x[1]+x[4]+x[5]+x[6]+x[7]) == __aCdCri064[1]+AllTrim(cSeqMov+cCodPad+cCodPro+cDente+cFace) } )  ) > 0
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				//Ё Se gera log caixa preta
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				If lWLIO
		            If lLogEx
						PlsLogFil(Space(03)+"ATENгцO",__PLSFLOGX)
						lLogEx := .F.
					EndIf
					PlsLogFil(Space(03)+aCriticas[nPos,1]+Space(02)+aCriticas[nPos,5]+Space(06)+aCriticas[nPos,2]+Space(05)+aCriticas[nPos,3]+Space(02),__PLSFLOGX)
				EndIf

				nSize := Len(aCriticas)
				aDel(aCriticas,nPos)
				aSize(aCriticas,nSize-1)
			EndIf

	        If  Len(aRetFun) > 5 .And. aRetFun[5]
	            aValor := aRetFun[6]
				If aValor[1] .And. aValor[16] == "1" .And. If( Len(aValor)>=27, !aValor[27], .T. )

	                If  Len(aCliente)==0
	                    If BA3->BA3_TIPOUS=="1"
	                        aCliente := PLBUSCACLIEN("1","1",aDadUsr)
	                    Else
	                        aCliente := PLBUSCACLIEN("2","1",aDadUsr)
	                    EndIf
	                EndIf

	                If (!aCliente[1]) .Or. (aValor[12]==0 .And. BR8->BR8_PODDIG<>"1")

	                    PLSPOSGLO(PLSINTPAD(),__ACDCRI116[1],__ACDCRI116[2])

						PLSDADITE(aDadIte,aItens[nFor],cOrigem,cLibEsp,cAuditoria,cNumImp,,dDatPro,aDadRda)

						AaDd(aCriticas,{cSeqMov,__ACDCRI116[1],PLSBCTDESC(),cCodPad,cCodPro,cDente,cFace})
						AaDd(aEventosNeg,{cSeqMov,cCodPad,cCodPro,nQtdSol,cDescri,nQtdAut,cDente,cFace,"",cSlvPad,cSlvPro})
	                    Loop
	                Else
	                    If aScan(aDadBea,{|X| X[1] == "BEA_PAGATO"})==0
	                        AaDd(aDadBea,{"BEA_PAGATO","1"})
	                        AaDd(aDadBea,{"BEA_GUIACO","1"})
	                        AaDd(aDadBea,{"BEA_QUACOB","1"})
	                        AaDd(aDadBea,{"BEA_CODCLI",aCliente[3]})
	                        AaDd(aDadBea,{"BEA_LOJA",aCliente[4]})
	                    EndIf

						nPos := aScan(aDadBea,{|X| X[1] == "BEA_VALOR"})
	                    If nPos==0
	                        AaDd(aDadBea,{"BEA_VALOR",aValor[12]})
	                    Else
	                        aDadBea[nPos,2] += aValor[12]
	                    EndIf
	                    PLSPUTDAD(aItens[nFor],"VLCOMP",aValor[12], .T. )
	                    lAto :=  .T.
	                EndIf
	            EndIf
	        EndIf
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Critica																     Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды    
		 	If GetNewPar("MV_PTUVEON","50") >= "60" .Or. PlsPtuConn()
				If lAprovLib .And. lWeb .And. !Empty(BEA->BEA_NRTROL) 
				    nTraiTePTU := Ascan(aItens[nFor],{|x| x[1] == "TRAITEPTU"})    
					If nTraiTePTU > 0
						aItens[nFor][nTraiTePTU]:= BEA->BEA_NRTROL
					Else	
						Aadd(aItens[nFor],{"TRAITEPTU",BEA->BEA_NRTROL})
	                EndIf			   
	            EndIf      
		        
	        	nPosNRAOPE := Ascan(aItens[nFor],{|x| x[1] == "NRAOPE"})
				If Empty(cSenBSN)
		  	   		cSenBSN:= PLSNRAOPE()
				EndIf
				If nPosNRAOPE > 0 
					aItens[nFor][nPosNRAOPE] := cSenBSN 
		        Else
					Aadd(aItens[nFor],{"NRAOPE",cSenBSN}) 
				Endif          
			EndIf	
			PLSDADITE(aDadIte,aItens[nFor],cOrigem,cLibEsp,IIf(lAudTodos,"1",cAuditoria),cNumImp,'1',dDatPro,aDadRda)

			AaDd(aEventosAut,{cSeqMov,cCodPad,cCodPro,nQtdSol,cDescri,nQtdAut,cDente,cFace,"",cSlvPad,cSlvPro})
			Iif(cTpProc=='4',(nQtdDiAut += nQtdSol),Nil)
		Else
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Retorno para solicitacao de consulta PTU Online  					     Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
     		aRet := {.T.}
		EndIf
	EndIf
Next      
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Retorna com o conteudo original											 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !lXMLLote
	PLLimpCCri(.F.,.T.,aOldCri)
EndIf     
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(aRet)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбддддддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSXMOVONL Ё Autor Ё Alexander Santos     Ё Data Ё 17.07.2008    Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддаддддддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Validacoes regras de usuario de intercambio para operadora onlineЁ╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSXMOVONL(aItens,lAprovLib,lTrtUsr,lConsulta,cOrigem,cAno,cMes,dDatPro,cHora,aDadUsr,aDadRDA,cCidPri,;
					cLOCALExec,cOpeSol,cCDPFSO,cPadInt,cPadCon,cRegAte,cCodPRFExe,cOpeExe,lRegPagAto,cTipoGrv,cAreaAbr,;
					cCodEsp,cCodLoc,cFilBCT,cViaCartao,cOpeOri,cLibEsp,cCodRda,cNumImp,nQtdDiAut,nQtdDiNeg,aDadIte,;
					aCriticas,aEventosNeg,aEventosAut,aDadBEA,aDados,cOriMov,cCarSol,cIndCli,lCriTime,cTranOS,lInter,cIndAci,cAteRN,lEvolu)
LOCAL cNrSeqTR  	:= ""
LOCAL nPos 			:= 0
LOCAL nI,nY			:= 0
LOCAL nFor2,nFor	:= 0
LOCAL nQtdSol 		:= 0
LOCAL nQtdAut 		:= 0
LOCAL nPerVia 		:= 0
LOCAL cSeqMov 		:= ""
LOCAL cCodPad 		:= ""
LOCAL cCodPro 		:= ""
LOCAL cTpProc 		:= ""
LOCAL cPROCCI 		:= ""
LOCAL cVia    		:= ""
LOCAL cSigla  		:= ""
LOCAL cEstCr 		:= ""
LOCAL cNumCr 		:= ""
LOCAL cTpTab		:= ""
LOCAL cAuditoria	:= "0"
LOCAL cDesOPM 		:= ""
LOCAL cTipGui		:= ""
LOCAL cCodCri		:= ""
LOCAL cDesCri		:= ""
LOCAL cTpAut		:= ""
LOCAL cSenhaOpe 	:= ""
LOCAL cMsg03 	  	:= ""
LOCAL cAutori       := ""
LOCAL aProcAux    	:= {}
LOCAL aValor		:= {}
LOCAL aRdas			:= {}
LOCAL lCirurgico	:= .F.
LOCAL lOnLine		:= .T.
LOCAL lVeioComu		:= .F.
LOCAL cTipUrg       := ""
LOCAL cVerPtuOn     := GetNewPar("MV_PTUVEON","40")
LOCAL cDecItem      := ""
LOCAL cQtdItem      := ""
LOCAL cDatValid     := ""
LOCAL lTVBA0BAU		:= getNewPar("MV_PTUTIVE",.f.)
LOCAL cTVerPTU      := PlsTissVer()
LOCAL lPTUOn60      := GetNewPar("MV_PTUVEON","50") == "60"
LOCAL cRegAnv		:= ""
DEFAULT cCarSol     := ""
DEFAULT cIndCli     := ""
DEFAULT lCriTime    := .F.
DEFAULT cTranOS     := Replicate("0",10)
DEFAULT lInter      := .F.
DEFAULT cIndAci     := "9"
DEFAULT cAteRN      := "0"    
DEFAULT lEvolu      := .F.
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Executante																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BB0->( DbSetOrder(1) )
If ! Empty(AllTrim(cCodPRFExe))
	If BB0->(MsSeek(xFilial("BB0")+cCodPRFExe))
		cEstCr := BB0->BB0_ESTADO
		cNumCr := BB0->BB0_NUMCR
	Endif
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta a matriz de procedimentos											 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nFor := 1 To Len(aItens)
	cSeqMov := PLSRETDAD(aItens[nFor],"SEQMOV")
	cCodPad := PLSRETDAD(aItens[nFor],"CODPAD")
	cCodPro := PLSRETDAD(aItens[nFor],"CODPRO")
	cDescri	:= PLSRETDAD(aItens[nFor],"DESCRI","")
	nQtdSol := PLSRETDAD(aItens[nFor],"QTD",0)
	nQtdAut := PLSRETDAD(aItens[nFor],"QTDAUT",0)
	cTpProc	:= PLSRETDAD(aItens[nFor],"TPPROC","")
	cTipEve	:= PLSRETDAD(aItens[nFor],"TIPEVE","")
	dDatInc	:= PLSRETDAD(aItens[nFor],"DATINC",CtoD(""))
	cDente 	:= PLSRETDAD(aItens[nFor],"DENTE","")
	cFace  	:= PLSRETDAD(aItens[nFor],"FACE","")
	cRegAnv	:= PLSRETDAD(aItens[nFor],"CD_ANVISA","")
	cGuiJur	:= PLSRETDAD(aItens[nFor],"ID_LIMINAR","")
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se quantidade autorizada for igual a zero pulo pois nao posso envia-lo   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If nQtdAut == 0
		Loop
	EndIf  
	If lEvolu .And. cOrimov =="2" .And. Empty(cIndCli)
	
		cIndCli :=Alltrim(PLSRETDAD(aItens[nFor],"INDCLIEVO"))
		
	EndIf	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё0=Procedimento							(0=AMB)						 		 |
	//Ё1=Material	    						(2=Material)				 		 |
	//Ё2=Medicamento							(3=Medicamento)				 		 |
	//Ё3=Taxas									(1=Hospitalar)				 		 |
	//Ё4=Diarias								(1=Hospitalar)				 		 |
	//Ё5=Ortese/Protese							(1=Hospitalar)				 		 |
	//Ё6=Pacote 								(1=Hospitalar)				 		 |
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cTpTab := Iif(cTpProc=='0' .Or. Empty(cTpProc),'0',Iif(cTpProc=='1','2',Iif(cTpProc=='2','3',Iif(cTpProc=='6','4','1') ) ) )
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Vai na tde para verificar se o procedimento ja foi informado para unimed brasil	  |
	//Ё Somente se for ortese/protese ou material								 		  |
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If cTpProc $ '5,1,2,6' .And. Empty(dDatInc )
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Descricao do procedimento nao enviar para pacote						 |
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cDesOPM := Left(cDescri,80)
		cSigla  := GETNEWPAR("MV_PLSIGLA","CRM")
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se uma consulta ou exame											 	 |
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If lConsulta
			cTipGui := "01"
		Else
			cTipGui := "02"
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Monta matriz rdas														 |
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aRdas := PLS720IBD7("0",0,cCodPad,cCodPro,"",cOpeSol,cCodRda,cNumCr,cSigla,cEstCr,cCodPRFExe,;
							cCodEsp,cCodLoc,"3",cSeqMov,cOriMov,cTipGui)
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se e cirurgico ou nao 1=Clinico;2=Cirurgico;3=Ambos						 |
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cPROCCI 	:= Iif(cTipEve$"2,3","1","0")
		lCirurgico  := (cPROCCI == "1")
		cVia    	:= Iif(cPROCCI=="1",GetNewPar("MV_PLSVAPR","0"),"")
		nPerVia 	:= Iif(cPROCCI=="1",100,0)
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Calcula o valor do procedimento										     |
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aValor := PLSCALCEVE(cCodPad,cCodPro,cMes,cAno,PlsIntPad(),cCodRda,cCodEsp,Iif(Len(aDadRDA)>0,aDadRda[21],""),cCodLoc,nQtdSol,;
							  dDatPro,aDadUsr[48],cPadInt,cRegAte,0,aDadUsr,cPadCon,;
							  {},Nil,Nil,Nil,Nil,cHora,aRdas,Nil,Nil,Nil,{},Nil,dDatPro,cHora,{},cTipGui,.F.,0,{},Nil,;
							  lCirurgico,nPerVia,"","",nQtdSol,0)
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica se consegue pegar o valor do procedimento					     |
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		For nI := 1 To Len(aValor[1])
			If !Empty(aValor[1][nI][4])
				AaDd(aCriticas,{cSeqMov,aValor[1][nI][4],AllTrim(cCodPro)+"-> ( " + AllTrim(aValor[1][nI][4]) + " )","",""})
				lOnLine := .F.
			Endif
		Next
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Monta matriz															 |
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	AaDd( aProcAux,{} )
	
	PlsPtuPut("TP_TABELA"	,cTpTab	,aProcAux[Len(aProcAux)])			   	//Identifica o Tipo de Tabela utilizado no Servico Medico.
	PlsPtuPut("CD_SERVICO"	,cCodPro,aProcAux[Len(aProcAux)])	   	 		//Codigo do Servico.

	
	If cVerPtuOn >= "60"
		PlsPtuPut("QT_SERVICO"	,cValToChar(nQtdSol),aProcAux[Len(aProcAux)])	//Quantidade de um procedimento mзdico solicitado.
	ElseIf cVerPtuOn >= "50"
		cDecItem := cValToChar(nQtdSol - Int(nQtdSol)) 
		cDecItem := Padr(Substr(cDecItem,3,len(cDecItem)),4,"0")
		cQtdItem := Strzero(int(nQtdSol),4)+cDecItem  
		PlsPtuPut("QT_SERVICO"	,cQtdItem,aProcAux[Len(aProcAux)])	//Quantidade de um procedimento mзdico solicitado.
    Else
    	PlsPtuPut("QT_SERVICO"	,StrZero(nQtdSol,8),aProcAux[Len(aProcAux)])	//Quantidade de um procedimento mзdico solicitado.
    EndIf
    
	PlsPtuPut("CODPAD"	    ,cCodPad,aProcAux[Len(aProcAux)])	   	 		//CodPad para ponto de entrada PLPTUITE
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Campos PTU Online versao 5.0											 |
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If cVerPtuOn >= "50"
		PlsPtuPut("TP_ANEXO","9",aProcAux[Len(aProcAux)])//Anexo nao habilitado ainda para o Portal do Prestador	
		PlsPtuPut("QT_FREQUEN","00",aProcAux[Len(aProcAux)]) 
	EndIf	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Informar que o procedimento ainda nao foi cadastrado na unimed brasil  	 |
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If !Empty(cDesOPM)
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Alimenta a matriz obs. descricao somente para diferente de pacote		 |
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If cTpTab <> '4'
			PlsPtuPut("DS_OPME",cDesOPM,aProcAux[Len(aProcAux)])	    						   				//Descricao do procedimento de ortese/protese e material
		EndIf
		PlsPtuPut("VL_SERVICO" ,StrTran(StrZero(noRound(aValor[2],2),15,2),".",""),aProcAux[Len(aProcAux)])	//Valor do procedimento
	EndIf
	If lEvolu .And. cVerPtuOn >= "50" .And. cOrimov =="2"
		PlsPtuPut("DS_IND_CLI"	,cIndCli,aProcAux[Len(aProcAux)])	   	 		//Indicacao clinica da prorrogacao	
    EndIf
    PlsPtuPut("SQ_ITEM", StrZero(nFor,2), aProcAux[Len(aProcAux)])	      
    PlsPtuPut("CD_ANVISA", cRegAnv, aProcAux[Len(aProcAux)])	    
	PlsPtuPut("ID_PACOTE","N",aProcAux[Len(aProcAux)])
Next
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Mesmo padrao plsxmov desta forma o pos e web poderao usar				 |
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PlsPtuPut("VIACAR",StrZero(Val(cViaCartao),2),aDados)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Altera para trasancao Ptu Online                        				 |
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nPos := Ascan(aDados,{|x| x[1] == "TP_CLIENTE"})
If nPos > 0
    aDados[nPos][2] := "PRESTADOR"
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Consulta ou Exame														 |
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lConsulta
	PlsPtuPut("TP_ATENDIM","0",aDados)  //Nao se aplica
Else
	PlsPtuPut("TP_ATENDIM","1",aDados)  //Atendimento Ambulatorial
EndIf

If cGuiJur == 'N'
	PlsPtuPut("ID_LIMINAR","0",aDados)
Else
	PlsPtuPut("ID_LIMINAR","1",aDados)
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Indicador de Urgencia/Emergencia - S=Sim/N=Nao						     |
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If FindFunction('PGetTisVer') .and. PGetTisVer() >= '3'
	cTipUrg := alltrim(PLSVARVINC("23","BDR",GetNewPar("MV_PLURGTS","2") ) )
	IIF(Alltrim(cCarSol) == cTipUrg,PlsPtuPut("ID_URG_EME","S",aDados),PlsPtuPut("ID_URG_EME","N",aDados))	//Indicador de Urgencia
Else
	IIF(Alltrim(cCarSol) == "U",PlsPtuPut("ID_URG_EME","S",aDados),PlsPtuPut("ID_URG_EME","N",aDados))	//Indicador de Urgencia
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Remove quebra de linha da indicacao clinica    						     |
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cIndCli := StrTran(cIndCli,Chr(13)+Chr(10),Space(1))
cIndCli := StrTran(cIndCli,Chr(10),Space(1))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Genericos																 |
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PlsPtuPut("CTIPREQ","0",aDados)
PlsPtuPut("OPEMOV",PlsIntPad(),aDados)
PlsPtuPut("USUARIO",Subs(aDadUsr[3],Iif(Len(aDadUsr[3])=16,4,5)),aDados)
PlsPtuPut("CIDPRI",cCidPri,aDados)
PlsPtuPut("CODESP",cCodEsp,aDados)
PlsPtuPut("DS_IND_CLI",cIndCli,aDados)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Usadas na transacao diretamente											 |
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PlsPtuPut("CD_UNI_DES",cOpeOri,aDados)										//Codigo da Unimed Destino da transacao.
PlsPtuPut("CUNIDOM",cOpeOri,aDados)							 			    //Para qual operadora enviar
PlsPtuPut("CD_UNI",cOpeOri,aDados)										    //Codigo da Unimed
If Len(aDadRDA) > 0
	PlsPtuPut("ID_ALTO_CU",IiF(aDadRda[30]=="1","1","3"),aDados)			//Identifica se prestador da transacao de Alto Custo
	PlsPtuPut("NM_PRESTAD",Pad(aDadRda[6],25),aDados)						//Nome do prestador de Alto Custo.
	PlsPtuPut("CD_UNI_PRE",PlsIntPad(),aDados)                             //Codigo da Unimed do Prestador do Servico.
    PlsPtuPut("CD_PREST",Padl(aDadRda[2],8,"0"),aDados)                    //Codigo do Prestador
EndIf
If !lEvolu
	PlsPtuPut("CD_TRANS","00600",aDados)			    //Codigo da Transacao
Else	
	PlsPtuPut("CD_TRANS","00605",aDados)							//Envio de Complemento
	PlsPtuPut("NR_TRANS_R",BEA->BEA_NRTROL,aDados)            //Transacao original
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Campos da versao 50 do PTU Online    									 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If cVerPtuOn >= "50"

	PlsPtuPut("ID_RN",IIF(cAteRN=="1","S","N"),aDados)                                                   //21 ID_RN Indica se o beneficiАrio И recИm-nato 
	 
	If cIndAci == "0"		
		PlsPtuPut("ID_ACIDENT","1",aDados)                                              //23 Indicador de Acidente
	ElseIf cIndAci == "1"
		PlsPtuPut("ID_ACIDENT","2",aDados)                                              //23 Indicador de Acidente
	ElseIf cIndAci == "2"
		PlsPtuPut("ID_ACIDENT","3",aDados)                                              //23 Indicador de Acidente
	Else
		PlsPtuPut("ID_ACIDENT","9",aDados)                                              //23 Indicador de Acidente
	EndIf
	PlsPtuPut("CD_UNI_ATE",PlsIntPad(),aDados) 										//27 CD_UNI_ATEND - CСdigo da Unimed na qual o BeneficiАrio serА atendido
	PlsPtuPut("ID_ANEXO","N",aDados)                                                //28 ID_ANEXO - Indica a existЙncia de um anexo na transaГЦo
	PlsPtuPut("TP_SEXO",IIF(aDadUsr[25]=="2","3","1"),aDados) 						//29 TP_SEXO - Sexo do BeneficiАrio
	PlsPtuPut("NR_IDADE",Strzero(aDadusr[27],3),aDados) 							//30 NR_IDADE - Idade do BeneficiАrio

	if lTVBA0BAU 
		BA0->(dbSetOrder(1))
		if BA0->(FieldPos("BA0_TISVER")) > 0 .and. BA0->( dbSeek(xFilial("BA0")+PLSIntPad() ) ) 
			if !empty(BA0->BA0_TISVER)
				cTVerPTU := allTrim(BA0->BA0_TISVER)
			endIf
		endIf
	endIf
	
	PlsPtuPut("NR_VER_TIS",cTVerPTU,aDados)		 //34 NR_VER_TISS  - NЗmero de versЦo da TISS que o prestador enviou a transaГЦo

    If lInter   
    	PlsPtuPut("DT_SUG_INT",DtoS(dDataBase),aDados)
		Do Case
			Case cGrpInt == "1" //1 = InternaГЦo ClМnica
				PlsPtuPut("TP_INTERNA","1",aDados)
			Case cGrpInt  == "2" //2 = InternaГЦo CirЗrgica 
				PlsPtuPut("TP_INTERNA","2",aDados)	
			Case cGrpInt == "3" //3 = InternaГЦo ObstИtrica
				PlsPtuPut("TP_INTERNA","3",aDados)	
			Case cGrpInt == "4" //6 = InternaГЦo PediАtrica
				PlsPtuPut("TP_INTERNA","6",aDados)
			Case cGrpInt == "5" //7 = InternaГЦo PsiquiАtrica
				PlsPtuPut("TP_INTERNA","7",aDados)					
		EndCase
	EndIf
	
	If !Empty(cTranOS)
		PlsPtuPut("ID_ORDEM_S","S",aDados)										    //32 ID_ORDEM_SERVICO - Indica se o pedido de autorizaГЦo foi gerado atravИs de uma comunicaГЦo de Ordem de ServiГo
		PlsPtuPut("NR_IDE_OS",cTranOS,aDados)								     	//33 NR_IDENT_OS - NЗmero da TransaГЦo da Ordem de ServiГo
	Else
		PlsPtuPut("ID_ORDEM_S","N",aDados)											//32 ID_ORDEM_SERVICO - Indica se o pedido de autorizaГЦo foi gerado atravИs de uma comunicaГЦo de Ordem de ServiГo
		PlsPtuPut("NR_IDE_OS",Replicate("0",10),aDados)								//33 NR_IDENT_OS - NЗmero da TransaГЦo da Ordem de ServiГo
	EndIf
EndIf

If lPTUOn60

	BAU->(dbSetOrder(1))
	BAU->(dbSeek(xFilial('BAU') + cCodRda ))

	PlsPtuPut("TIPO_REDE_MIN", BAU->BAU_TIPRED, aDados)	
	PlsPtuPut("CD_IBGE", BAU->BAU_MUN, aDados)
	PlsPtuPut("ID_LIMINAR", "N", aDados)	
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento para retorno da solicitacao									 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	aRet := PLSANAINT(aDados,aProcAux,IIF(lEvolu,"BE4",))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Retorna o TP_CLIENTE para o padrao WEB                                   |
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nPos := Ascan(aDados,{|x| x[1] == "TP_CLIENTE"})
If nPos > 0
    aDados[nPos][2] := "PORTAL"
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Checa o retorno														     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ValType( aRet[1,2] ) == 'A'
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Retorno																     |
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cAutori   := aRet[1,1]
	cNrSeqTR  := aRet[1,4]
	cSenhaOpe := aRet[1,5]
	cMsg03 	  := aRet[1,6]
	cDatValid := aRet[1,8]
	lVeioComu := .T.
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё For dos procedimentos													 |
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For nFor2 := 1 To Len(aItens)
		cSeqMov 	:= PLSRETDAD(aItens[nFor2],"SEQMOV")
		cCodPad 	:= PLSRETDAD(aItens[nFor2],"CODPAD")
		cCodPro 	:= PLSRETDAD(aItens[nFor2],"CODPRO")
		cDescri		:= PLSRETDAD(aItens[nFor2],"DESCRI","")
		nQtdSol 	:= PLSRETDAD(aItens[nFor2],"QTD",0)
		nQtdAut 	:= PLSRETDAD(aItens[nFor2],"QTDAUT",0)
		cTpProc		:= PLSRETDAD(aItens[nFor2],"TPPROC","")
		cDente  	:= PLSRETDAD(aItens[nFor2],"DENTE","")
		cFace   	:= PLSRETDAD(aItens[nFor2],"FACE","")
		cSlvPad 	:= PLSRETDAD(aItens[nFor2],"SLVPAD","")
		cSlvPro 	:= PLSRETDAD(aItens[nFor2],"SLVPRO","")
		If lEvolu 
			PlsPtuPut("TRAITEPTU",cNrSeqTR,aItens[nFor2])
			PlsPtuPut("NRAOPE",cSenhaOpe,aItens[nFor2])
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se quantidade autorizada for igual a zero pulo pois nao posso envia-lo   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If nQtdAut == 0
			Loop
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Pega a posicao do acos de procedimentos	( 11 e comunicado e auditoria)   |
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		For nI := 1 To Len(aRet[1,2])
			nPos := Ascan( aRet[1,2,nI] , { |x| AllTrim(x[2]) == AllTrim(cCodPro) } )
			If nPos > 0 .And. AllTrim(aRet[1,2,nI,nPos,2]) == AllTrim(cCodPro)
				nPos := nI
				Exit
			EndIf
		Next
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se nao encontrar o procedimento erro no retorno						     |
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If nPos <> 0
			cAuditoria := "0"
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Atualizado																 |
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cTpAut := PlsPtuGet("ID_AUTORIZ",aRet[1,2,nPos])
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Atualiza o procedimento												     |
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If cTpAut == "2"
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Um autorizado finaliza a tranzacao										 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If (nPos := Ascan(aDadBEA,{|x| x[1] == "BEA_TRACON"})) == 0
					AaDd(aDadBEA,{"BEA_TRACON","1"})
				Else
					aDadBEA[nPos,2] := "1"
				Endif
				If !lEvolu
					PlsPtuPut("TRAITEPTU",cNrSeqTR,aItens[nFor2])
					PlsPtuPut("NRAOPE",cSenhaOpe,aItens[nFor2])
				EndIf
				PLSDADITE(aDadIte,aItens[nFor2],cOrigem,cLibEsp,cAuditoria,cNumImp,"1",dDatPro,aDadRda)

				AaDd(aEventosAut,{cSeqMov,cCodPad,cCodPro,nQtdSol,cDescri,nQtdAut,cDente,cFace,"",cSlvPad,cSlvPro})

				Iif(cTpProc=='4',nQtdDiAut++,Nil)
			Else
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Pega a posicao do acols de criticas									     |
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				For nY := 1 To 5
					cCodCri := ""
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Caso exista criticas											  	     |
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If Val(PlsPtuGet("CD_MENS_E"+AllTrim(Str(nY)),aRet[1,2,nPos]) ) > 0
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   		//Ё Posiciona Time-Out    											  	     |
				   		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
                        PLSPOSGLO(PLSINTPAD(),__aCdCri065[1],__aCdCri065[2])
                        //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   		//Ё Verifica se e critica de time-out								  	     |
				   		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
                        If Alltrim(PlsPtuGet("CD_MENS_E"+AllTrim(Str(nY)),aRet[1,2,nY])) == __aCdCri065[1]
					  		cCodCri  := __aCdCri065[1]
	 				     	cDesCri  := PLSBCTDESC()
	 				     	lCriTime := .T.
	 				   	ElseIf Alltrim(PlsPtuGet("CD_MENS_E"+AllTrim(Str(nY)),aRet[1,2,nY])) == __aCdCri228[1] 
							PLSPOSGLO(PLSINTPAD(),__aCdCri228[1],__aCdCri228[2])
							cCodCri := __aCdCri228[1]
							cDesCri := PLSBCTDESC()
							lCriTime  := .T.    		
	 				    Else
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Pega o codigo da critica 												 |
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							cCodCri := PlsRtcdCed(PlsIntPad(),PlsPtuGet("CD_MENS_E"+AllTrim(Str(nY)),aRet[1,2,nPos]),4)
							If Empty(cCodCri)
								If PLSPOSGLO(PLSINTPAD(),__aCdCri102[1],__aCdCri102[2],cLocalExec,,cTipoGrv)
									cCodCri := __aCdCri102[1]
									cDesCri := PLSBCTDESC()
								EndIf
							Else
								cDesCri := PlsRtcdCed(PlsIntPad(),PlsPtuGet("CD_MENS_E"+AllTrim(Str(nY)),aRet[1,2,nPos]),3)
							EndIf
						EndIf
					Else
						If cTpAut == "3"
							If PLSPOSGLO(PLSINTPAD(),__aCdCri052[1],__aCdCri052[2],cLocalExec,,cTipoGrv)
								cCodCri := __aCdCri052[1]
								cDesCri := PLSBCTDESC()
							EndIf
						ElseIf cTpAut == "4"
							If PLSPOSGLO(PLSINTPAD(),__aCdCri051[1],__aCdCri051[2],cLocalExec,,cTipoGrv)
								cCodCri := __aCdCri051[1]
								cDesCri := PLSBCTDESC()
							EndIf
						EndIf
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Marca como auditoria													 |
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If cTpAut $ "3,4"
							cAuditoria := "1"
						EndIf
						AaDd(aCriticas,{cSeqMov+cCodPro,cCodCri,cDesCri,"",""})
						Exit
					EndIf
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Atualiza																 |
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					AaDd(aCriticas,{cSeqMov+cCodPro,cCodCri,cDesCri,"",""})
				Next
				PlsPtuPut("TRAITEPTU",cNrSeqTR,aItens[nFor2])
				PlsPtuPut("NRAOPE","0000000000",aItens[nFor2])

				PLSDADITE(aDadIte,aItens[nFor2],cOrigem,cLibEsp,cAuditoria,cNumImp,,dDatPro,aDadRda)

				AaDd(aEventosNeg,{cSeqMov,cCodPad,cCodPro,nQtdSol,cDescri,nQtdAut,cDente,cFace,"",cSlvPad,cSlvPro})

				Iif(cTpProc=='4',(nQtdDiNeg += nQtdSol),Nil)

			EndIf
		Else
			AaDd(aCriticas,{cSeqMov,"000","Procedimento nao encontrado no retorno -> "+cCodPro,"",""})
		EndIf
	Next
Else

	lOnLine := .F.

	If Type("aRet[1][3][1][1]") == "C" .And. ! Empty(aRet[1][3][1][1])

		For nFor2 := 1 To Len(aItens)

			cSeqMov 	:= PLSRETDAD(aItens[nFor2],"SEQMOV")
			cCodPad 	:= PLSRETDAD(aItens[nFor2],"CODPAD")
			cCodPro 	:= PLSRETDAD(aItens[nFor2],"CODPRO")
			cDescri		:= PLSRETDAD(aItens[nFor2],"DESCRI","")
			nQtdSol 	:= PLSRETDAD(aItens[nFor2],"QTD",0)
			nQtdAut 	:= PLSRETDAD(aItens[nFor2],"QTDAUT",0)
			cTpProc		:= PLSRETDAD(aItens[nFor2],"TPPROC","")
			cDente  	:= PLSRETDAD(aItens[nFor2],"DENTE","")
			cFace   	:= PLSRETDAD(aItens[nFor2],"FACE","")
            cSlvPad 	:= PLSRETDAD(aItens[nFor2],"SLVPAD","")
            cSlvPro	 	:= PLSRETDAD(aItens[nFor2],"SLVPRO","")
			AaDd(aEventosNeg,{cSeqMov,cCodPad,cCodPro,nQtdSol,cDescri,nQtdAut,cDente,cFace,"",cSlvPad,cSlvPro})
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Se foi um time-out, gravo a guia para posterior consulta e reenvio       Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If aRet[1][3][1][1] == __aCdCri065[1] .And. len(aRet[1]) > 6
			    cNrSeqTR  := aRet[1,7]
				PLSDADITE(aDadIte,aItens[nFor2],cOrigem,cLibEsp,cAuditoria,cNumImp,,dDatPro,aDadRda)
	        EndIf
		Next nFor2

		AaDd(aCriticas,{cSeqMov,aRet[1][3][1][1],aRet[1][3][1][2],"","","",""})

	EndIf

EndIf

//Fim da rotina...                                                         
Return( { lOnLine,cNrSeqTR,cSenhaOpe,cMsg03,lVeioComu,cAutori,aRet,cDatValid } )
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбддддддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSLIBESP  Ё Autor Ё Alexander Santos     Ё Data Ё 17.07.2008    Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддаддддддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Se vai para liberacao especial									Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSLIBESP(cChave,cLibEsp,cOrigem,cCodPad,cCodPro)
DEFAULT cCodPad := ''
DEFAULT cCodPro := ''

BCT->( DbSetOrder(1) )
BCT->( MsSeek(cChave) )
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica procedimento														Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !Empty(AllTrim(cCodPad+cCodPro))
	BR8->( DbSetOrder(1) ) //BR8_FILIAL + BR8_CODPAD + BR8_CODPSA + BR8_ANASIN
	BR8->( MsSeek(xFilial("BR8")+cCodPad+cCodPro) )
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica critia e se o procedimento envia para libera especial				Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If cOrigem == "2" .And. cLibEsp <> "1" .And. BCT->( Found() ) .And. BR8->BR8_LIBESP == "1" .And. BCT->BCT_LIBESP == "1"
	cLibEsp := "1"
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(cLibEsp)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбддддддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSFINDESP Ё Autor Ё Alexander Santos     Ё Data Ё 17.07.2008    Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддаддддддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Acha a especialidade e o local									Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSFINDESP(cOpeMov,cCodRda,cCodLoc,cCodEsp,dDatPro,aDadUsr,cCodPad,cCodPro,lLoadRda,lProf,lRdaProf,lSolicit)
LOCAL aRetFun 	:= {.T.,{}}
LOCAL cLocal  	:= ""
LOCAL cEspAux	:= ""
LOCAL cDesLoc	:= ""
LOCAL lTrtPro	:= .F.
LOCAL lFirst	:= .T.
LOCAL lFiltPRF  := GetNewPar("MV_PLSPRFS",.T.)
DEFAULT lProf	:= .F.
DEFAULT lRdaProf:= .F.
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tratamento																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BB8->( DbSetOrder(1) )
If Empty(cCodLoc)
	If BB8->( MsSeek(xFilial("BB8")+cCodRda+cOpeMov) )
		While !BB8->( Eof() ) .And. BB8->(BB8_FILIAL+BB8_CODIGO+BB8_CODINT) == xFilial("BB8")+cCodRda+cOpeMov

			cLocal   := BB8->BB8_LOCAL
			cCodLoc  := BB8->BB8_CODLOC
			cDesLoc  := BB8->BB8_DESLOC
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё "1" Checar executante "0" Nao checar executante e sim na especialidade da RDA da guia... Ё
			//Ё lProf = .T. Estou tratando a rda do profissional										 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If !lProf
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Igual porque na solicitacao sempre tenho que checar o solicitante						 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				lTrtPro := (lSolicit .And. lRdaProf)
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Nao verifico o executante na solicitacao												 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			    If !lSolicit
					lTrtPro := Iif(BB8->BB8_TRTEXE=='1',.T.,.F.)
				EndIf
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Se contratado diferente de executante e a especialidade for do executante e nao existir  Ё
				//Ё no contratado e for para considerar o executante zera a especialidade				     Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If lFirst
					If !Empty(cCodEsp) .And. lTrtPro .And. lRdaProf
						cEspAux := cCodEsp
					    PLSCHKER(cOpeMov+cCodEsp+cCodRda,@cCodEsp)
						If lWLIO .And. Empty(cCodEsp)
						   PlsLogFil(Space(03)+"ESPECIALIDADE NAO ENCONTRADA NO CONTRATADO ["+cEspAux+"]" ,__PLSFLOGX)
						   PlsLogFil("",__PLSFLOGX)
						EndIf
					EndIf
					lFirst := .F.
				EndIf
			EndIf
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Valida a Rda																			 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aRetFun := PLSDADRDA(cOpeMov,cCodRda,"1",dDatPro,cCodLoc,cCodEsp,cCodPad,cCodPro,,(lTrtPro .Or. lLoadRda))

			If aRetFun[1]
	   			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				//Ё Se gera log caixa preta
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				If lWLIO
					PlsLogFil(Space(03)+"LOCAL ENCONTRADO ["+cLocal+"."+cCodLoc+"] - ( "+Iif(lProf,"PROFISSIONAL","RDA")+" )",__PLSFLOGX)
				EndIf
				Exit
			EndIf
			BB8->( DbSkip() )
		EndDo
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica se vai mostrar as criticas ou nao												 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If lTrtPro .And. lRdaProf
		   aRetFun := {.T.,{}}
		EndIf
	EndIf
Else
	BB8->( MsSeek(xFilial("BB8")+cCodRda+cOpeMov+cCodLoc) )
	cLocal  := BB8->BB8_LOCAL
	cDesLoc := BB8->BB8_DESLOC
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё "1" Checar executante "0" Nao checar executante e sim na especialidade da RDA da guia... Ё
	//Ё lProf = .T. Estou tratando a rda do profissional										 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If !lProf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Igualo porque na solicitacao sempre tenho que checar o solicitante						 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If  lFiltPRF
			lTrtPro := (lSolicit .And. lRdaProf)
		Endif
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Nao verifico o executante na solicitacao												 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If !lSolicit
			lTrtPro  := Iif(BB8->BB8_TRTEXE=='1',.T.,.F.)
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se contratado diferente de executante e a especialidade for do executante e nao existir  Ё
		//Ё no contratado e for para considerar o executante zera a especialidade				     Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If !Empty(cCodEsp) .And. lTrtPro .And. lRdaProf
			cEspAux := cCodEsp
		    PLSCHKER(cOpeMov+cCodEsp+cCodRda,@cCodEsp)
		    If Empty(cCodEsp) .And. lWLIO
			   PlsLogFil(Space(03)+"ESPECIALIDADE NAO ENCONTRADA NO CONTRATADO ["+cEspAux+"]" ,__PLSFLOGX)
			   PlsLogFil("",__PLSFLOGX)
			EndIf
		EndIf
    EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Valida a Rda																			 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	aRetFun := PLSDADRDA(cOpeMov,cCodRda,"1",dDatPro,cCodLoc,cCodEsp,cCodPad,cCodPro,,(lTrtPro .Or. lLoadRda))

	If aRetFun[1] .And. lWLIO
		PlsLogFil(Space(03)+"LOCAL UTILIZADO ["+cLocal+"."+cCodLoc+"] - ( "+Iif(lProf,"PROFISSIONAL","RDA")+" ) ",__PLSFLOGX)
		PlsLogFil("",__PLSFLOGX)
	ElseIf ( lTrtPro .And. lRdaProf )
		   aRetFun := {.T.,{}}
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Conforme a especialidade valida parametrizacao do tipo de rede de atendimento e produto.
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
if aRetFun[1]
	aRetFun := PLSVLDRDA()
endIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return( { cCodEsp,cLocal,cCodLoc,cDesLoc,lTrtPro,aRetFun} )
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбддддддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSREDATE  Ё Autor Ё Alexander Santos     Ё Data Ё 17.07.2008    Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддаддддддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Validacao da rede de atendimento									Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSREDATE(cOpeMov,cCodRda,cCodRdaPro,cCodLoc,cCodLocPro,cCodEsp,cCodEspPro,dDatPro,;
					aItens,aDadIte,aCriticas,aEventosNeg,aDadUsr,;
					cLibEsp,cAuditoria,cOrigem,cNumImp,lLoadRda,lRdaProf,lIncNeg)
LOCAL lContinua := .T.
LOCAL nRecBAU	:= 0
LOCAL nFor		:= 0
LOCAL cLocal  	:= ""
LOCAL cDesLoc 	:= ""
LOCAL cDesLocPro:= ""
LOCAL aTrb		:= {}
LOCAL aDadRDA	:= {}
LOCAL aRdaProf	:= {}
LOCAL aRetFun 	:= {}
LOCAL lTrtPro	:= .F.
LOCAL lSolicit	:= (cOrigem == "2")
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Caso seja solicitacao e a Rda do Solicitante eh diferente do contratado		  	  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lRdaProf .And. lWLIO
	PlsLogFil("",__PLSFLOGX)
	PlsLogFil(Space(03)+"RDA DO CONTRATADO ["+cCodRda+"] RDA DO PROFISSIONAL ["+cCodRdaPro+"]" ,__PLSFLOGX)
	PlsLogFil("",__PLSFLOGX)
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Local de Atendimento (Contratado) x Especialidade do Profissional 				  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aRetFun 	:= PLSFINDESP(cOpeMov,cCodRda,cCodLoc,cCodEsp,dDatPro,aDadUsr,"","",lLoadRda,.F.,lRdaProf,lSolicit)
cCodEsp		:= aRetFun[1]
cLocal  	:= aRetFun[2]
cCodLoc 	:= aRetFun[3]
cDesLoc 	:= aRetFun[4]
lTrtPro		:= aRetFun[5]
aRetFun 	:= aClone(aRetFun[6])
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Verifica resultado da checagem
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If Len(aRetFun) > 0
	lContinua  := aRetFun[1]
	aTrb 	   := aRetFun[2]
	If !lContinua
		PLSMONCRI(aItens,aTrb,.T.,,,,aCriticas,aEventosNeg)
	Else
		nRecBAU	:= BAU->( Recno() )
	EndIf
Else
	lContinua  := .F.
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё lIncNeg, lLoadRda, e nao validou a rda
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If lIncNeg .And. lLoadRda .And. !lContinua
	lContinua := .T.
	For nFor := 1 To Len(aItens)
		PLSDADITE(aDadIte,aItens[nFor],cOrigem,cLibEsp,cAuditoria,cNumImp,,dDatPro,aDadRda)
	Next
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados da rda, especialidade														  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lContinua
	aDadRDA  := PLSGETRDA()
	If Len(aDadRDA) == 0
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Se gera log caixa preta
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		If lWLIO
			PlsLogFil(Space(03)+"aDadRDA esta vazia" ,__PLSFLOGX)
			PlsLogFil(Space(03)+"Operadora"+Space(15-Len("Operadora"))+"["+cOpeMov+"]",__PLSFLOGX)
			PlsLogFil(Space(03)+"Rda"+Space(15-Len("Rda"))+"["+cCodRDA+"]",__PLSFLOGX)
			PlsLogFil(Space(03)+"DatPro"+Space(15-Len("DatPro"))+"["+DToS(dDatPro)+"]",__PLSFLOGX)
			PlsLogFil(Space(03)+"Matricula"+Space(15-Len("Matricula"))+"["+aDadUsr[2]+"]",__PLSFLOGX)
			PlsLogFil(Space(03)+"Local"+Space(15-Len("Local"))+"["+cLocal+"]",__PLSFLOGX)
			PlsLogFil(Space(03)+"CodLoc"+Space(15-Len("CodLoc"))+"["+cCodLoc+"]",__PLSFLOGX)
			PlsLogFil(Space(03)+"CodEsp"+Space(15-Len("CodEsp"))+"["+cCodEsp+"]",__PLSFLOGX)
			PlsLogFil(Space(03)+"CodEspPro"+Space(15-Len("CodEspPro"))+"["+cCodEspPro+"]",__PLSFLOGX)
		EndIf
		lContinua := .F.
	EndIf
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se ok com a Rda																	  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lContinua .And. Len(aDadRDA) > 0
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Buscou a especilidade sugerida no aDadRda										  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If Empty(cCodEsp)
			cCodEsp		:= aDadRda[15]
			cCodEspPro  := Iif(lRdaProf,cCodEspPro,cCodEsp)
		Else
			PLSPUTRDA(15,cCodEsp)
			BAQ->( DbSetOrder(1) )
			If BAQ->(MsSeek( xFilial("BAQ")+cOpeMov+cCodEsp) )
				PLSPUTRDA(17,BAQ->BAQ_DESCRI)
			EndIf
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Carrega dados da rda do profissional									 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If lRdaProf .And. lTrtPro
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Local de Atendimento x Especialidade do Profissional							  Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
  			aRetFun    := PLSFINDESP(cOpeMov,cCodRdaPro,cCodLocPro,cCodEspPro,dDatPro,aDadUsr,"","",lLoadRda,.T.,.F.,lSolicit)
			cCodEspPro := aRetFun[1]
			cCodLocPro := aRetFun[3]
			cDesLocPro := aRetFun[2]+"."+aRetFun[3]+" - "+aRetFun[4]
			aRetFun	   := aClone(aRetFun[6])
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica se tudo ok com a rda do profissional									  Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If Len(aRetFun) > 0
				lContinua  := aRetFun[1]
				aTrb 	   := aRetFun[2]
				If !lContinua
					PLSMONCRI(aItens,aTrb,.T.,,,,aCriticas,aEventosNeg)
				Else
					aRdaProf := PLSGETRDA()
					If Empty(cCodEspPro)
						cCodEspPro := aRdaProf[15]
					EndIf
				EndIf
			Else
				lContinua  := .F.
			EndIf
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Retorna para o BAU do contratado												  Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			BAU->( DbGoTo(nRecBAU) )
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Retorna o conteudo original da rda contratada para a aDadRDA statica			  Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			PLSCLORDA(aDadRda)
		Else
			aRdaProf := aDadRda
		EndIf
	Else
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Buscou a especilidade sugerida na aDadRda										  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		PLSPOSGLO(PLSINTPAD(),__aCdCri171[1],__aCdCri171[2])
		PLSMONCRI(aItens,{},.F.,__aCdCri171[1],PLSBCTDESC(),,aCriticas,aEventosNeg)
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return( { lContinua,cLocal,cDesLoc,cDesLocPro,nRecBAU,aDadRDA,aRdaProf,lTrtPro } )
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбддддддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSUSUATE  Ё Autor Ё Alexander Santos     Ё Data Ё 17.07.2008    Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддаддддддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Validacao do usuario												Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSUSUATE(cMatric,cLocalExec,cHora,cViaCartao,cTipoMat,cNomUsrCar,cTipoGrv,aItens,;
					aCriticas,aEventosNeg,aMatInf,dDatPro,dDatNasUsr,lResInt,lHonor,lIncAutIE,lImpXml,lPtuOnline)
LOCAL lContinua	 := .T.
LOCAL lUsuGer	 := .T.
LOCAL lMatGer	 := .F.
LOCAL lCriMatInv := .F.
LOCAL nFor		 := 0
LOCAL cDesCri159 := ""
LOCAL cMatUsa	 := ""
LOCAL cOpeOri 	 := ""
LOCAL cRetGui  	 := ""
LOCAL cSomInt  	 := ""
LOCAL cGuiPOS 	 := ""
LOCAL cCrGuiPOS  := ""
LOCAL cMatOri    := cMatric
LOCAL aRetFun	 := {}
LOCAL aDadUsr	 := {}
DEFAULT lPtuOnline := .F.
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se vai usar usuario generico										Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If PLSPOSGLO(PLSINTPAD(),__aCdCri159[1],__aCdCri159[2],cLocalExec,,cTipoGrv)
	cDesCri159 := PLSBCTDESC()
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica matricula antiga													Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	lMatGer := PLVLDMATAN(cMatric)
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Carrego o aDadUsr sem fazer algumas validacoes...						    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aRetFun := Iif(lMatGer,{.F.,{}},PLSA090USR(cMatric,dDatPro,cHora,"BE1",.F.,.T.,nil,nil,nil,nil,cViaCartao,cTipoMat,lIncAutIE,cNomUsrCar,dDatNasUsr,,.t.) )
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se houve critica de beneficiario invalido						    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nFor := 1 to len(aRetFun[2])
    If aRetFun[2][nFor][1] == "508"
        lCriMatInv := .T.
        Exit
    EndIf
Next

If aRetFun[1] .Or. (lPtuOnline .And. !lCriMatInv)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Monta a dadusr																Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aDadUsr := PLSGETUSR()
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Pega dados da dadusr e verifica regra do pos								Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cMatUsa := aRetFun[4]
	cOpeOri := aDadUsr[45]
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Ajusta para matricula siga													Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If	AllTrim(cMatric) <> AllTrim(aDadUsr[2])
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Se gera log caixa preta
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		If lWLIO
			PlsLogFil("",__PLSFLOGX)
			PlsLogFil(Space(03)+' Matricula Recebida ( '+cMatric+' ) - Matricula Usada ( '+AllTrim(aDadUsr[2])+' )' ,__PLSFLOGX)
			PlsLogFil("",__PLSFLOGX)
		EndIf

		cMatric := AllTrim(aDadUsr[2])
	Endif

	If Len(aDadUsr) >= 67
		cRetGui  := aDadUsr[67]
	Endif
	If Len(aDadUsr) >= 68
		cSomInt  := aDadUsr[68]
	Endif
	If Len(aDadUsr) >= 69
		cGuiPOS := aDadUsr[69]
		If Len(aDadUsr) >= 70
			cCrGuiPOS :=aDadUsr[70]
		Endif
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё POS																			Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If cGuiPOS == "0" .And. cTipoGrv == "3"
			lContinua  := .F.
			PLSPOSGLO(PLSINTPAD(),__aCdCri092[1],__aCdCri092[2])
			PLSMONCRI(aItens,{},.F.,__aCdCri092[1],PLSBCTDESC(),cCrGuiPOS,aCriticas,aEventosNeg)
		Endif
	Endif
Else
	lContinua := .F.
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Somente na importacao xml														  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lPtuOnline
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Criacao usuario generico caso nao exista ou invalido							  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    lUsuGer := PLSUsrGen( PLSINTPAD() )

	    If lUsuGer
			lContinua := .T.
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			//Ё Se gera log caixa preta
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			If lWLIO
				PlsLogFil(Space(03)+' Matricula ( '+cMatric+' ) - '+__aCdCri159[1]+' - '+cDesCri159 ,__PLSFLOGX)
				PlsLogFil("",__PLSFLOGX)
			EndIf

			aRetFun := PLSDADUSR(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"1"	,.F.,dDataBase)
		    If aRetFun[1]
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				//Ё Se gera log caixa preta
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				If lWLIO
					PlsLogFil(Space(03)+' Sendo utilizada a matricula do usuАrio genИrico',__PLSFLOGX)
				EndIf

		        cMatOri := cMatric
		        cMatric := AllTrim(aRetFun[2])
		        aDadUsr := PLSGETUSR()

				If Len(aDadUsr) >= 67
					cRetGui := aDadUsr[67]
				Endif
				If Len(aDadUsr) >= 68
					cSomInt := aDadUsr[68]
				Endif

		        If !lPtuOnline
					AaDd(aMatInf, { __aCdCri159[1]+' - '+cDesCri159 , "NIL" } )
					AaDd(aMatInf, { 'MATRICULA INVALIDA - NAO UTILIZADA NA IMPORTACAO ( '+cMatOri+' )' , "NIL"} )
					AaDd(aMatInf, { 'MATRICULA GENERICA - USADA NA IMPORTACAO         ( '+cMatric+' )' , "NIL"} )

					AaDd(aMatInf, { Replicate('-',60) , "NIL"} )
				EndIf
		    Else
				lContinua := .F.
				If !lPtuOnline
					AaDd(aMatInf, { 'CRITICAS DO USUARIO GENERICO' , "NIL"} )
                EndIf
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				//Ё Se gera log caixa preta
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				If lWLIO
					PlsLogFil(Space(03)+'CRITICAS DE USUARIO GENERICO',__PLSFLOGX)
					PlsLogFil("",__PLSFLOGX)
				EndIf

				For nFor := 1 To Len(aRetFun[2])
				    If !lPtuOnline
						AaDd(aMatInf, { Upper(aRetFun[2,nFor,1]+' - '+aRetFun[2,nFor,2]) , "NIL"} )
					EndIf
					PlsLogFil(Space(03)+aRetFun[2,nFor,1]+' - '+aRetFun[2,nFor,2],__PLSFLOGX)
				Next
				If !lPtuOnline
					AaDd(aMatInf, { Replicate('-',60) , "NIL"} )
				EndIf
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				//Ё Se gera log caixa preta
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				If lWLIO
					PlsLogFil("",__PLSFLOGX)
				EndIf
		    Endif
		Else
		    If !lPtuOnline
				AaDd(aMatInf, { 'NAO FOI POSSIVEL CRIAR USUARIO GENERICO' , "NIL"} )
			EndIf
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			//Ё Se gera log caixa preta
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			If lWLIO
				PlsLogFil(Space(03)+'NAO FOI POSSIVEL CRIAR USUARIO GENERICO',__PLSFLOGX)
				PlsLogFil("",__PLSFLOGX)
			EndIf
		EndIf
	EndIf
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Exibe as criticas																  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If !lContinua
		If lWLIO .And. Len(aDadUsr)==0
			PlsLogFil("",__PLSFLOGX)
			PlsLogFil(Space(03)+"<< aDadUsr esta vazia, parametros informados na PLSA090USR >>" ,__PLSFLOGX)
			PlsLogFil(Space(03)+"Matricula"+Space(15-Len("Matricula"))+"["+cMatric+"]",__PLSFLOGX)
			PlsLogFil(Space(03)+"Dat. Proc"+Space(15-Len("Dat. Proc"))+"["+DtoS(dDatPro)+"]",__PLSFLOGX)
			PlsLogFil(Space(03)+"Hor. Proc"+Space(15-Len("Hor. Proc"))+"["+cHora+"]",__PLSFLOGX)
			PlsLogFil(Space(03)+"Via Car."+Space(15-Len("Via Car."))+"["+cViaCartao+"]",__PLSFLOGX)
			PlsLogFil(Space(03)+"Tip Mat."+Space(15-Len("Tip Mat."))+"["+cTipoMat+"]",__PLSFLOGX)
			PlsLogFil(Space(03)+"lIncAutIE"+Space(15-Len("lIncAutIE"))+"["+Iif(lIncAutIE,"Sim","Nao")+"]",__PLSFLOGX)
			PlsLogFil(Space(03)+"Nom Usr"+Space(15-Len("Nom Usr"))+"["+cNomUsrCar+"]",__PLSFLOGX)
			PlsLogFil(Space(03)+"Dt. Nasc"+Space(15-Len("Dt. Nasc"))+"["+DtoS(dDatNasUsr)+"]",__PLSFLOGX)
			PlsLogFil("",__PLSFLOGX)
		EndIf
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Itens																			  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If !aRetFun[1] .Or. lCriMatInv
			PLSMONCRI(aItens,aRetFun[2],.T.,,,,aCriticas,aEventosNeg)
		EndIf
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return( { lContinua,lMatGer,lUsuGer,cMatUsa,cOpeOri,cRetGui,cSomInt,aDadUsr,lCriMatInv } )
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбддддддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSCHKER   Ё Autor Ё Alexander Santos     Ё Data Ё 17.07.2008    Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддаддддддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Se a especialidade existe para rda								Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSCHKER(cChave,cCodEsp)

BAX->( DbSetOrder(3) )//BAX_FILIAL + BAX_CODINT + BAX_CODESP + BAX_CODIGO
If !BAX->( MsSeek(xFilial("BAX")+cChave) )
	cCodEsp := ""
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбддддддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSDESDF   Ё Autor Ё Alexander Santos     Ё Data Ё 17.07.2008    Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддаддддддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Retorna a descricao de um dente ou face							Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSDESDF(cCont,cTp)
LOCAL cRet := ""

If !Empty(cCont)
	If cTp == 0
		B05->( DbSetOrder(1) )
		If B05->( MsSeek(xFilial("B05")+cCont) )
			cRet := B05->B05_DESCRI
		EndIf
	Else
		B09->( DbSetOrder(1) )
		If B09->( MsSeek(xFilial("B09")+cCont) )
			cRet := B09->B09_FACDES
		EndIf
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return cRet
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSGRVHORЁ Autor Ё Alexander Santos		Ё Data Ё 16.03.10 Ё╠╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Monta dados para gravacao da guia de honorario			  Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSGRVHOR(cNumLib,cAno,cMes,cTipGui,lNMudFase,aDados,aDadIte,aTpPIte,aMatBd6,aUnMed,;
						aCriticas,aItens,aEventosAut,aEventosNeg)
LOCAL nY		:= 0
LOCAL nX		:= 0
LOCAL nPos		:= 0
LOCAL nFor 		:= 1
LOCAL _nInd 	:=  1
LOCAL aDadInt 	:= PLSDADINT(cNumLib,.T.)[3]
LOCAL aDadCAB	:= {}
LOCAL aHeader	:= {}
LOCAL aCols	 	:= {}
LOCAL aVetTrab 	:= {}
LOCAL aTrbDF   	:= {}
LOCAL aRetorno  := {}
LOCAL aDadCri	:= {}
LOCAL aCabCri	:= {}
LOCAL aTrbCri	:= {}
LOCAL aPartic	:= {}
LOCAL cGraPar	:= aTpPIte[1,1]
LOCAL cCodPro	:= ''
LOCAL cCodPad	:= ''
LOCAL cSequen	:= ''
LOCAL cCRMExe	:= ''
LOCAL cNumExe	:= ''
LOCAL cEstExe	:= ''
LOCAL nVlrApr	:= 0

LOCAL aCabDFB4B := {}
LOCAL aDadDFB4B := {}
LOCAL aTrbDFB4B := {}

LOCAL cNewAut	:= PLSRETDAD( aDados,"NEWAUT","" )

DEFAULT aItens	:= {}
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Store do Iten															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
B0E->( DbSetOrder(1) )
Store Header "B0E" TO aHeader For .T.
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Matriz Cab																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

BE4->( DbSetOrder(2) )
BE4->( MsSeek(xFilial("BE4")+cNumLib))

/*
  ATENCAO ATENCAO SEMPRE EU TENHO QUE REFAZER TODAS AS VALIDACOES QUE FORAM FEITAS NA TELA.
  PROCEDIMENTO A PROCEDIMENTO, POIS A PESSOA PODE MEXER NO GRAU DE PARTICIPACAO OU NO NUMRO DA INTERNACAO
  DEPOIS CLICA EM CONFIRMAR
*/

aRetTmp := PLVLDRESHO(BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO),"1","2",;
		   			  BE4->BE4_DTALTA,BE4->BE4_TIPFAT,.T.,;
					  BE4->(BE4_CODOPE+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG+BE4_DIGITO),"2",;
				   	  "","","",CToD(""),aItens,aMatBD6,{},{},aCriticas,nil,nil,nil,BE4->BE4_CODRDA)

AaDd(aDadCAB,{"B0D_VIACAR"	,BE4->BE4_VIACAR})
AaDd(aDadCAB,{"B0D_CID"		,BE4->BE4_CID})
AaDd(aDadCAB,{"B0D_TIPPRE"	,BE4->BE4_TIPPRE})
AaDd(aDadCAB,{"B0D_NRLBOR"	,cNumLib})
AaDd(aDadCAB,{"B0D_FILIAL"	,xFilial("B0D")})


AaDd(aDadCAB,{"B0D_REGANS"	,aDadInt[2]})
AaDd(aDadCAB,{"B0D_CNES"	,aDadInt[5]})
AaDd(aDadCAB,{"B0D_DATGUI"	,aDadInt[16]})
AaDd(aDadCAB,{"B0D_NOME"	,aDadInt[40]})
AaDd(aDadCAB,{"B0D_TIPACO"	,aDadInt[60]})
AaDd(aDadCAB,{"B0D_PLANO"	,aDadInt[75]})
AaDd(aDadCAB,{"B0D_DATCAR"	,aDadInt[76]})
AaDd(aDadCAB,{"B0D_CODOPE"	,aDadInt[78]})
AaDd(aDadCAB,{"B0D_NUMCAR"	,aDadInt[81]})
AaDd(aDadCAB,{"B0D_NUMSOL"	,cNumLib})

AaDd(aDadCAB,{"B0D_NUMINT"	,BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO)})

AaDd(aDadCAB,{"B0D_CNESEX"	,PLSRETDAD( aDados,"CNESEXE","" ) })

AaDd(aDadCAB,{"B0D_RDACON"	,BE4->BE4_CODRDA})//campo 10
AaDd(aDadCAB,{"B0D_CODRDA"	,BE4->BE4_CODRDA})//campo 10
AaDd(aDadCAB,{"B0D_NOMCON"	,BE4->BE4_NOMRDA})//campo 11

BAU->(DbSetOrder(1))
BAU->(MsSeek(xFilial('BAU')+PLSRETDAD( aDados,"CDPFEX","" ) ))
AaDd(aDadCAB,{"B0D_RDAEXE"	,BAU->BAU_CODIGO}) //campo 13
AaDd(aDadCAB,{"B0D_NRDAEX"	,BAU->BAU_NOME})   //campo 14

AaDd(aDadCAB,{"B0D_DTFTIN"	,PLSRETDAD( aDados,"INIFAT","" ) }) //campo 15
AaDd(aDadCAB,{"B0D_DTFTFN"	,PLSRETDAD( aDados,"FIMFAT","" ) }) //campo 16

BB0->(DbSetOrder(1))
BB0->(MsSeek(xFilial('BB0')+aTpPIte[1,7]))
AaDd(aDadCAB,{"B0D_CODEXE"	,BB0->BB0_CODIGO }) //campo 18
AaDd(aDadCAB,{"B0D_NOMEXE"	,BB0->BB0_NOME })	//campo 18
AaDd(aDadCAB,{"B0D_CPFEXE"	,BB0->BB0_CGC }) 	//campo 22

AaDd(aDadCAB,{"B0D_SICONS"	,BB0->BB0_CODSIG }) //campo 19
cCRMExe := BB0->BB0_CODSIG
AaDd(aDadCAB,{"B0D_NUCONS"	,BB0->BB0_NUMCR }) 	//campo 20
cNumExe := BB0->BB0_NUMCR
AaDd(aDadCAB,{"B0D_UFCONS"	,BB0->BB0_ESTADO }) //campo 21
cEstExe := BB0->BB0_ESTADO

AaDd(aDadCAB,{"B0D_OBSERV"	,PLSRETDAD( aDados,"MSG01","" )+PLSRETDAD( aDados,"MSG02","" )})
AaDd(aDadCAB,{"B0D_VALTOT"	,PLSRETDAD( aDados,"VALTOT",0 )})
AaDd(aDadCAB,{"B0D_GRAPAR"	,aTpPIte[1,1]})
AaDd(aDadCAB,{"B0D_GUIORI"	,aDadInt[44]})
AaDd(aDadCAB,{"B0D_OPEUSR"	,substr(aDadInt[81],atCodOpe[1],atCodOpe[2])})
AaDd(aDadCAB,{"B0D_CODEMP"	,substr(aDadInt[81],atCodEmp[1],atCodEmp[2])})
AaDd(aDadCAB,{"B0D_MATRIC"	,substr(aDadInt[81],atMatric[1],atMatric[2])})
AaDd(aDadCAB,{"B0D_TIPREG"	,substr(aDadInt[81],atTipReg[1],atTipReg[2])})
AaDd(aDadCAB,{"B0D_DIGITO"	,substr(aDadInt[81],atDigito[1],atDigito[2])})
AaDd(aDadCAB,{"B0D_DATPRO"	,Date()})
AaDd(aDadCAB,{"B0D_HORPRO"	,Subs(StrTran(Time(),":",""),1,4)})

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Montando aCols															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nY := 1 To Len(aDadIte)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se o procedimento existe										 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	AaDd(aCols, Array(Len(aHeader)+1) )
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Marca como nao deletado												     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	aCols[ Len(aCols),Len(aCols[Len(aCols)]) ] := .F.
	  AaDd(aEventosAut,{''     ,''     ,''     ,0      ,''     ,0      ,'','',"",'',''})
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Ajusta aCols															 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For nX := 1 To Len(aDadIte[nY])
		nPos := PLRETPOS(aDadIte[nY,nX,1],aHeader,.F.)
		If nPos > 0
			If aDadIte[nY,nX,1] == "B0E_STATUS"
				aCols[Len(aCols),nPos] := '1'

			Elseif aDadIte[nY,nX,1] == "B0E_SEQUEN"
				aEventosAut[Len(aEventosAut)][1] := aDadIte[nY,nX,2]
				aCols[Len(aCols),nPos] := aDadIte[nY,nX,2]
				cSequen	:= aDadIte[nY,nX,2]

			Elseif aDadIte[nY,nX,1] == "B0E_CODPAD"
				aEventosAut[Len(aEventosAut)][2] := aDadIte[nY,nX,2]
				aCols[Len(aCols),nPos] := aDadIte[nY,nX,2]
			    cCodPad := aDadIte[nY,nX,2]

			Elseif aDadIte[nY,nX,1] == "B0E_CODPRO"
				aEventosAut[Len(aEventosAut)][3] := aDadIte[nY,nX,2]
				aCols[Len(aCols),nPos] := aDadIte[nY,nX,2]
			    cCodPro := aDadIte[nY,nX,2]

			Elseif aDadIte[nY,nX,1] == "B0E_DESPRO"
				aEventosAut[Len(aEventosAut)][5] := aDadIte[nY,nX,2]
				aCols[Len(aCols),nPos] := aDadIte[nY,nX,2]

			Elseif aDadIte[nY,nX,1] == "B0E_VALOR"
				aCols[Len(aCols),nPos] := aDadIte[nY,nX,2]
				nVlrApr	:= aDadIte[nY,nX,2]

			Elseif aDadIte[nY,nX,1] == "B0E_QTDPRO"
				aEventosAut[Len(aEventosAut)][4] := aDadIte[nY,nX,2]
				aEventosAut[Len(aEventosAut)][6] := aDadIte[nY,nX,2]
				aCols[Len(aCols),nPos] := aDadIte[nY,nX,2]

			Elseif aDadIte[nY,nX,1] == "B0E_VIACES"

				cSql := " select R_E_C_N_O_ rec from "+RetSqlName("BGR")
				cSql += " where BGR_FILIAL = '"+xFilial('BGR')+"' "
				cSql += " and BGR_CODINT = '"+aDadInt[78]+"' "
				cSql += " and BGR_VIATIS = '"+aDadIte[nY,nX,2]+"' "
				cSql += " and D_E_L_E_T_ = ' ' "
				PlsQuery(cSql,'trbBGR')
				If trbBGR->(!Eof()) .and. trbBGR->Rec > 0
					BGR->(DbGoTo(trbBGR->Rec))
					aCols[Len(aCols),nPos] := BGR->BGR_CODVIA
				Else
					aCols[Len(aCols),nPos] := ''
				Endif
				trbBGR->(DbCloseArea())
			Else
				aCols[Len(aCols),nPos] := aDadIte[nY,nX,2]
			Endif
		EndIf
	Next
	AaDd(aVetTrab,0)

	AaDd(aPartic, {	cGraPar, cSequen, cCodPad+cCodPro, nVlrApr,cCRMExe,cNumExe,cEstExe,0 } )

Next

If FindFunction('PGetTisVer') .and. PGetTisVer() >= '3' .and. PLSALIASEXI("B4B")
	//Carrega dados executante

	Store Header "B4B" TO aCabDFB4B For .T.
	Store COLS Blank "B4B" TO aDadDFB4B FROM aCabDFB4B //VETTRAB aTrbDFB4B
	aDadDFB4B:={}
	nLen := Len(aTpPIte)
	For nX := 1 to nLen
	    AaDd(aDadDFB4B,Array( Len(aCabDFB4B)+1))
		aDadDFB4B[ Len(aDadDFB4B),Len(aDadDFB4B[Len(aDadDFB4B)]) ] := .F.

		If ( nPosRet := PLRETPOS("B4B_FILIAL",aCabDFB4B,.F.) ) > 0
			aDadDFB4B[ Len(aDadDFB4B),nPosRet ] := xFilial("B4B")
		EndIf

		If ( nPosRet := PLRETPOS("B4B_SEQUEN",aCabDFB4B,.F.) ) > 0
			aDadDFB4B[ Len(aDadDFB4B),nPosRet ] := aTpPIte[nX,10]
		Endif

		If ( nPosRet := PLRETPOS("B4B_GRAUPA",aCabDFB4B,.F.) ) > 0
			aDadDFB4B[ Len(aDadDFB4B),nPosRet ] := aTpPIte[nX,1]
		Endif

		If ( nPosRet := PLRETPOS("B4B_SICONS",aCabDFB4B,.F.) ) > 0
			aDadDFB4B[ Len(aDadDFB4B),nPosRet ] := aTpPIte[nX,5]
		Endif

		If ( nPosRet := PLRETPOS("B4B_NUCONS",aCabDFB4B,.F.) ) > 0
			aDadDFB4B[ Len(aDadDFB4B),nPosRet ] := aTpPIte[nX,4]
		Endif

		If ( nPosRet := PLRETPOS("B4B_UFCONS",aCabDFB4B,.F.) ) > 0
			aDadDFB4B[ Len(aDadDFB4B),nPosRet ] := aTpPIte[nX,6]
		Endif

		If ( nPosRet := PLRETPOS("B4B_CODESP",aCabDFB4B,.F.) ) > 0
			aDadDFB4B[ Len(aDadDFB4B),nPosRet ] := aTpPIte[nX,11] /*CBOS*/
		Endif

		If ( nPosRet := PLRETPOS("B4B_CDPFPR",aCabDFB4B,.F.) ) > 0
			aDadDFB4B[ Len(aDadDFB4B),nPosRet ] := aTpPIte[nX,2]
		Endif

		If ( nPosRet := PLRETPOS("B4B_NOMPRF",aCabDFB4B,.F.) ) > 0
			aDadDFB4B[ Len(aDadDFB4B),nPosRet ] := aTpPIte[nX,3]
		Endif


		AaDd(aTrbDFB4B,0)
	Next nX
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Criticas																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Len(aCriticas) > 0
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Inicia Matriz															 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	aTrbCri := Array( Len(aCriticas) )
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Store header e cols														 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Store Header "B2D" TO aCabCri For alltrim(SX3->X3_CAMPO) $ "B2D_SEQUEN,B2D_CODGLO,B2D_DESGLO,B2D_INFGLO"
	Store COLS Blank "B2D"	TO aDadCri FROM aCabCri
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Monta criticas															 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For nFor := 1 To Len(aCriticas)

		nPos 			:= PLRETPOS('B2D_SEQUEN',aCabCri,.F.)
		aTrbCri[nFor] 	:= 0

		If nPos > 0
			If nFor > Len(aDadCri)
				AaDd(aDadCri,{})
				For _nInd :=  1 To Len(aCabCri)+1

					AaDd(aDadCri[Len(aDadCri)],_nInd)
					If _nInd <= Len(aCabCri)
						aDadCri[Len(aDadCri),_nInd] := CriaVar(aCabCri[_nInd,2],.T.)
					Else
						aDadCri[Len(aDadCri),_nInd] := .F.
					EndIf

				Next
			EndIf

			aDadCri[Len(aDadCri),nPos] := aCriticas[nFor,1]

			nPos := PLRETPOS('B2D_CODGLO',aCabCri,.F.)
			If nPos > 0
				aDadCri[Len(aDadCri),nPos] := aCriticas[nFor,1]
			EndIf

			nPos := PLRETPOS('B2D_CODGLO',aCabCri,.F.)
			If nPos > 0
				aDadCri[Len(aDadCri),nPos] := aCriticas[nFor,2]
			EndIf

			nPos := PLRETPOS('B2D_DESGLO',aCabCri,.F.)
			If nPos > 0
				aDadCri[Len(aDadCri),nPos] := aCriticas[nFor,3]
			EndIf

			nPos := PLRETPOS('B2D_INFGLO',aCabCri,.F.)
			If nPos > 0
				aDadCri[Len(aDadCri),nPos] := aCriticas[nFor,4]
			EndIf
		EndIf
	Next

EndIf

//marco aqui os itens que nao foram autorizados
nPos  := PLRETPOS('B2D_SEQUEN',aCabCri,.F.)
nPoI  := PLRETPOS('B0E_SEQUEN',aHeader,.F.)
nPoII := PLRETPOS('B0E_STATUS',aHeader,.F.)
If nPoI > 0 .and. nPos > 0 .and. nPoII > 0
	For nFor := 1 To Len(aDadCri)
		If (nI:= aScan(aCols,{|x| aDadCri[nFor][nPos] == x[nPoI] })) > 0
	   		aCols[nI][nPoII] := '0'
		Endif

		If (nI:=aScan(aEventosAut,{|x| x[1] == aDadCri[nFor][nPos]})) > 0
		     aadd(aEventosNeg,aClone(aEventosAut[nI]))
		     nSize := Len(aEventosAut)
			 aDel(aEventosAut,nI)
			 aSize(aEventosAut,nSize-1)
		Endif
	Next
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Grava Guia																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aRetorno :=  PLSA090Grv(aClone(aCols),aClone(aHeader),aDadCAB,K_Incluir,aClone(aVetTrab),{},;
						BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG),BE4->BE4_DATPRO,;
						BE4->BE4_HORPRO,BE4->BE4_MATUSA,cAno,cMes,cTipGui,;
						.F.,aDadCri,aCabCri,aTrbCri,/*lAutori*/,PLSRETDAD(aDados,"ORIGEM","1"),;
						PLSRETDAD(aDados,"CODLDP"),/*lReanaliza*/,/*cFiltro*/,/*cKey*/,/*lForBloq*/,PLSRETDAD(aDados,"LVEIOCOMU",.F.),;
						lNMudFase,"B0E","B2D",.F.,.F.,/*aDadBE4*/,.F.,PLSRETDAD(aDados,"RPC",(PLSRETDAD(aDados,"TPGRV","1")=="2" .or. PLSRETDAD(aDados,"TPGRV","1")== "4")),;
						/*aDadB43*/,/*aCabB43*/,/*aTrbB43*/,/*oBrwEven*/,/*lExcluiAte*/,/*oBrwB47*/,"B0D",.F.,;
						/*oBrwB46*/,/*oBrwB44*/,/*lIncNeg*/,/*cObsoleto*/,/*lSolicit*/,PLSRETDAD(aDados,"TPGRV","1"),/*aColsDF*/,;
						/*aHeaderDF*/,/*aVetDF*/,/*aDaSenPro*/,.T.,aMatBd6,aUnMed,/*lResInt*/,/*cAliasCmp*/,/*lOdontoWeb*/,;
						cNumLib,NIL,NIL,NIL,NIL,aPartic,aDadDFB4B,aCabDFB4B,aTrbDFB4B,/*cNumLibOd*/,/*lRecGlo*/,/*lPTUOnSol*/,/*cObsEvo*/,;
						/*nNrSeqTR*/,/*cSenhaOpe*/,/*cOpeSolPTU*/,cNewAut )

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Funcao															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(aRetorno)
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSDADCRIЁ Autor Ё Alexander Santos		Ё Data Ё 16.03.10 Ё╠╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Monta a dadcri											  Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSDADCRI(cAlias,aCriticas,aCabCri,aDadCri,aTrbCri,cSequen,cCodGlo,cDesGlo,cInfGlo,cCodEDI)
LOCAL nFor	:= 0
LOCAL _nInd := 0
DEFAULT cCodEDI := "" 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicia Matriz															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aTrbCri := Array( Len(aCriticas) )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Store header e cols														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Store Header cAlias TO aCabCri For .T.
Store COLS Blank cAlias	TO aDadCri FROM aCabCri
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta criticas															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nFor := 1 To Len(aCriticas)

	nPos 			:= PLRETPOS(cSequen,aCabCri,.F.)
	aTrbCri[nFor] 	:= 0

	If nPos > 0
		If nFor > Len(aDadCri)
			AaDd(aDadCri,{})
			For _nInd :=  1 To Len(aCabCri)+1

				AaDd(aDadCri[Len(aDadCri)],_nInd)
				If _nInd <= Len(aCabCri)
					aDadCri[Len(aDadCri),_nInd] := CriaVar(aCabCri[_nInd,2],.T.)
				Else
					aDadCri[Len(aDadCri),_nInd] := .F.
				EndIf

			Next
		EndIf

		aDadCri[Len(aDadCri),nPos] := aCriticas[nFor,1]

		nPos := PLRETPOS(cAlias+'_SEQCRI',aCabCri,.F.)
		If nPos > 0 
			aDadCri[Len(aDadCri),nPos] := StrZero(nFor, 3)
		Endif
		
		nPos := PLRETPOS(cCodGlo,aCabCri,.F.)
		If nPos > 0
			aDadCri[Len(aDadCri),nPos] := aCriticas[nFor,1]
		EndIf

		nPos := PLRETPOS(cCodGlo,aCabCri,.F.)
		If nPos > 0
			aDadCri[Len(aDadCri),nPos] := aCriticas[nFor,2]
		EndIf

		nPos := PLRETPOS(cDesGlo,aCabCri,.F.)
		If nPos > 0
			aDadCri[Len(aDadCri),nPos] := aCriticas[nFor,3]
		EndIf

		nPos := PLRETPOS(cInfGlo,aCabCri,.F.)
		If nPos > 0
			aDadCri[Len(aDadCri),nPos] := aCriticas[nFor,4]
		EndIf      
		
		If !Empty(cCodEDI) .And. (nPos := PLRETPOS(cCodEDI,aCabCri,.F.) )  > 0 .And. !Empty(aCriticas[nFor,2])  
			BCT->(DbSetOrder(1))//BCT_FILIAL+BCT_CODOPE+BCT_PROPRI+BCT_CODGLO
			If BCT->(DbSeek(xFilial("BCT")+PlsIntPad()+aCriticas[nFor,2]))	 .And. !Empty(BCT->BCT_CODED2)  
				aDadCri[Len(aDadCri),nPos] := BCT->BCT_CODED2
			EndIf
		EndIf
	EndIf
Next
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Funcao															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLXMVPR  Ё Autor Ё Alexander Santos		Ё Data Ё 16.03.10 Ё╠╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Log original executado no rdmake 						  Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function PLXMVPR(aDados,aItens,lImpXml,cTipoGrv,lImpTxt)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Se tem ponto de entrada executa e lista os dados originais no log
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If ExistBlock("PLSXMVPR")
	aRetPto := ExecBlock( "PLSXMVPR",.F.,.F.,{aDados,aItens,lImpXml,cTipoGrv,lImpTxt} )
	aDados  := aRetPto[1]
	aItens  := aRetPto[2]
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Se permiti log
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	If lWLIO
		PlsLogFil(STR0063,__PLSFLOGX)
		PLSWLIO(aDados,aItens)
	EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Fim da Funcao
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSLGPLS   Ё Autor Ё xxxxxx				 Ё Data Ё 26.05.2007 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Log															 Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSLGPLS()
STATIC lPLSLGPLS := NIL

If lPLSLGPLS == NIL
	lPLSLGPLS := (GetNewPar("MV_PLSXMOV","0")=="1")
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return lPLSLGPLS


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддддбдддддддбддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠Ё Programa  Ё PLSICM     Ё Autor Ё Totvs		        Ё Data Ё 24.04.2012 Ё╠╠
╠╠цдддддддддддеддддддддддддадддддддаддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠Ё Descri┤└o Ё Inclui conta medica								            Ё╠╠
╠╠юдддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSICM(cOpeMov,cMatric,cTipoGrv,cLocalExec,cCodPSol,cCodPExe,dDatPro,cHora,cNumImp,cCodRda,;
				cCodLDP,cTipo,cCodLoc,cCodEsp,cTipGui,cCid,nQtNasV,nQtNasM,nQtNasP,nQtObtP,nQtObAR,cTipFat,;
				cCidObt,cNrdCob,cObtMul,cTipAlt,cNrdCnv,cLotGui,aItens,cArqImp,cNumLib,aTipPart,;
				cAlias,lHonor,cOrimov,cNumSol,lObsoleto,lAtuPeg,cPadCon,dDtAlta,cHrAlta,cEmgest,cAborto,;
				cTraGra,cComurp,cAtespa,cComnal,cBaipes,cPaareo,cPatnor,cTipSai,cTipCon,cNomUsr,dDatAcat,cTipoAte,;
				cGrpInt,cTipInt,cIndAci,cUndDoe,nTmpDoe,cTipDoe,cMsg01,cMsg02,cEspSol,cEspExe,cTipAdm,cRegint,cCarSol,;
				aItens,cAteRN,lImpTxt,cFase,cSituac,cGuiOri,cCnes,aCriticas,dDtIniFat,cHrIniFat,dDtFimFat,cHrFimFat,aEspCbXML)
LOCAL nI			:= 0
LOCAL nPos			:= 0
LOCAL cNumGui		:= ""
LOCAL cMesBCI 		:= Iif( !Empty(dDatAcat),StrZero(Month(dDatAcat),2), StrZero(Month(dDataBase),2) )
LOCAL cAnoBCI		:= Iif( !Empty(dDatAcat),Str(Year(dDatAcat),4), Str(Year(dDataBase),4) )
LOCAL cMes 			:= StrZero(Month(dDatPro),2)
LOCAL cAno 			:= Str(Year(dDatPro),4)
LOCAL nQtdTotEve	:= 0
LOCAL nVlrTotGui	:= 0
LOCAL nRecExe 		:= 0
LOCAL nRecSol 		:= 0
LOCAL nInd1			:= 0
LOCAL lFoundUsr 		:= .T.
LOCAL lCriaPEG		:= .F.
LOCAL aRetFun  		:= {}
LOCAL aDadRDA			:= {}
LOCAL aDatPag 		:= {}
LOCAL cCodEmp 		:= GetNewPar("MV_PLSGEIN","0001")
LOCAL cModulo   		:= Modulo11(cOpeMov+cCodEmp+"99999999")
LOCAL cMatrAntGen	   	:= cOpeMov+cCodEmp+"99999999"+cModulo
LOCAL nIndUt			:=	0
LOCAL cMatricXml		:= ""
LOCAL nTamMat 		:= Len(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO))
LOCAL nTamAnt 		:= Len(BA1->BA1_MATANT)
LOCAL cSpaceUsuAtu	:= Iif(Len(AllTrim(cMatric)) == 16,"",Space(nTamMat - Len(AllTrim(cMatric))))
LOCAL cSpaceMatAnt	:= Space(nTamAnt - Len(AllTrim(cMatric)))
Local nRecBXX			:= 0		
Local lBusCBXX		:= .F.
DEFAULT cFase			:= '1'
DEFAULT cSituac		:= '1'
DEFAULT aTipPart		:= {}
DEFAULT cAlias		:= "BD5"
DEFAULT lHonor		:= .F.
DEFAULT cOrimov		:= '1'
DEFAULT cNumSol		:= ""
DEFAULT lObsoleto 	:= .F.
DEFAULT lAtuPeg		:= .T.
DEFAULT lImpTxt		:= .F.
DEFAULT cPadCon 		:= ''
DEFAULT dDtAlta 		:= ''
DEFAULT cHrAlta 		:= ''
DEFAULT cEmgest 		:= ''
DEFAULT cAborto 		:= ''
DEFAULT cTraGra 		:= ''
DEFAULT cComurp 		:= ''
DEFAULT cAtespa 		:= ''
DEFAULT cComnal 		:= ''
DEFAULT cBaipes 		:= ''
DEFAULT cPaareo 		:= ''
DEFAULT cPatnor 		:= ''
DEFAULT cTipSai 		:= ''
DEFAULT cTipCon 		:= ''
DEFAULT cNomUsr 		:= ''
DEFAULT dDatAcat		:= dDataBase
DEFAULT cTipoAte		:= ''
DEFAULT cGrpInt 		:= ''
DEFAULT cTipInt 		:= ''
DEFAULT cIndAci 		:= ''
DEFAULT cUndDoe 		:= ''
DEFAULT nTmpDoe 		:= 0
DEFAULT cTipDoe 		:= ''
DEFAULT cMsg01  		:= ''
DEFAULT cMsg02  		:= ''
DEFAULT cEspSol		:= ''
DEFAULT cEspExe 		:= ''
DEFAULT cTipAdm		:= ''
DEFAULT cRegint		:= ''
DEFAULT cCarSol 		:= ''
DEFAULT cAteRN		:= "0"
DEFAULT cCnes			:= ''
DEFAULT aCriticas		:= []
DEFAULT dDtIniFat 	:= CtoD("")
DEFAULT cHrIniFat 	:= ""
DEFAULT dDtFimFat  	:= CtoD("")
DEFAULT cHrFimFat  	:= ""
DEFAULT aEspCbXML		:= {}

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Validacao do usuario
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
BA1->( DbSetOrder(2) ) //BA1_FILIAL + BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO
BA1->( DbGotop() )


If  !BA1->( MsSeek( xFilial("BA1")+AllTrim(cMatric)+cSpaceUsuAtu))


    BA1->( DbSetOrder(5) )//BA1_FILIAL + BA1_MATANT + BA1_TIPANT
    BA1->( DbGotop() )


    If !BA1->( MsSeek( xFilial("BA1")+AllTrim(cMatric)+cSpaceMatAnt ) )
    	cMatricXML:= cMatric
		PXMLUsrGe(cOpeMov)
		aRetFun := PLSDADUSR(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"1",.F.,dDataBase)
    	If !aRetFun[1]
	    	For nI:=1 To Len(aRetFun[2])
				If !Empty(aRetFun[2,nI,1])
					PLSICRI(@aCriticas,aRetFun[2,nI,1],aRetFun[2,nI,2])
				EndIf
			Next
    	Endif
    EndIf
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Posiciona na familia
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
BA3->( DbSetOrder(1) )//BA3_FILIAL+BA3_CODINT+BA3_CODEMP+BA3_MATRIC+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB
BA3->( MsSeek( xFilial("BA3") + BA1->( BA1_CODINT+BA1_CODEMP+BA1_MATRIC ) ) )
aDadUsr := PLSDADUSR(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),'1',.F.,dDatPro,nil,nil,nil,nil,nil,.f.)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Verifica se o proficional de saude solicitante existe se nao cria
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If !Empty(cCodPExe)
	nRecExe := PLSIPRF(cOpeMov,cCodPExe)
Endif
If !Empty(cCodPSol)
	nRecSol := PLSIPRF(cOpeMov,cCodPSol)
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Verifica a RDA
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
aRetFun := PLSDADRDA(cOpeMov,cCodRda,"1",dDatPro,cCodLoc,cCodEsp,nil,nil,nil,nil,nil,nil,.T.)
If aRetFun[1]
   aDadRDA := PLSGETRDA()
Else
	For nI:=1 To Len(aRetFun[2])
		If !Empty(aRetFun[2,nI,1])
			PLSICRI(@aCriticas,aRetFun[2,nI,1],aRetFun[2,nI,2])
		EndIf
	Next
EndIf

//Para importacao de txt by mile
if lImpTxt
	if len(aCriticas)>0
		return('')
	endIf
endIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Criar PEG
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
cChaveBCI := UPPER(cOpeMov + cCodLDP + cTipGui + cCodRda + cArqImp)
cChaveB2  := LOWER(cOpeMov + cCodLDP + cTipGui + cCodRda + cArqImp)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Verifica se o PEG existe
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If nInd1 == 0
	nIndUt := PLSBUIND("BCI","BCI_FILIAL + BCI_CODOPE + BCI_CODLDP + BCI_TIPGUI + BCI_CODRDA + BCI_ARQUIV") /// Busca da Ordem do indice pela descriГЦo
	nInd1  := nIndUt
Endif
BCI->( DbSetOrder(nInd1) )//BCI_FILIAL + BCI_CODOPE + BCI_CODLDP + BCI_TIPGUI + BCI_CODRDA + BCI_ARQUIV
if !BCI->( MsSeek( xFilial("BCI")+cChaveBCI ) ) .AND. !BCI->( MsSeek( xFilial("BCI")+cChaveB2 ) )
	lCriaPEG := .t.
endIf
//VerificaГЦo a mais, para constatar que realmente nЦo existe PEG aberta para este XML, pois por algum motivo, o nome do arquivo ou caracter especial 
//pode ser gravado incorretamente, gerando uma nova BCI sem necessidade.
If lCriaPeg 
	Iif ( BXX->(RECNO()) > 0, nRecBXX := BXX->(RECNO()), nRecXX := 0)
	If nRecBXX > 0 .And. !Empty(BXX->BXX_CHVPEG)
		BCI->(dbSetOrder(1))//BCI_FILIAL + BCI_CODOPE + BCI_CODLDP + BCI_CODPEG + BCI_FASE + BCI_SITUAC
		If BCI->(msSeek(xFilial("BXX")+BXX->BXX_CHVPEG))  //Encontramos a PEG nЦo pelo nome de arquivo, mais pela PEG e chave existente
			lCriaPeg := .F.
			lBusCBXX := .T.
		EndIf
	EndIf
EndIf


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Total do valor apresentado
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
For nI:=1 to Len(aItens)
	nPos       := Ascan(aItens[nI],{ |x| AllTrim( x[1] ) == "VLRAPR" } )
	nPos2 	   := Ascan(aItens[nI],{ |x| AllTrim( x[1] ) == "QTDAUT" } )
	If nPos > 0
		nVlrTotGui += aItens[nI,nPos,2]
	Endif
	If nPos2 > 0
		nQtdTotEve += aItens[nI,nPos2,2]
	Endif
Next
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ёbegin transaction
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
begin transaction
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Verifica se cria peg
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If lCriaPEG
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Data de pagamento
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	If GetNewPar("MV_PLSDTPG",.F.)
		aDatPag := PLSXVLDCAL(dDataBase,cOpeMov,.T.,"","",NIL,cCodRda,.F.)
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Cria peg
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	BCI->(dbSetOrder(11))//BCI_FILIAL + BCI_CODOPE + BCI_CODLDP + BCI_TIPGUI + BCI_CODRDA + BCI_ARQUIV
	If !BCI->(msSeek(xFilial("BCI")+cOpeMov+cCodLDP+cTipGui+cCodRda+Upper(cArqImp))) .AND. !BCI->(msSeek(xFilial("BCI")+cOpeMov+cCodLDP+cTipGui+cCodRda+cArqImp))
		PLSIPP(cOpeMov,cCodLDP,cOpeMov,cCodRda,cMesBCI,cAnoBCI,dDataBase,cTipGui,cLotGui,aDatPag,cFase,cArqImp,nQtdTotEve,1,nVlrTotGui,,cSituac, Iif( !Empty(dDatAcat),dDatAcat, dDataBase))
	EndIf
Else
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Atualiza totais
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	If lAtuPeg
		PLSATUPP(nQtdTotEve,nVlrTotGui)
	Endif
	If !lAtuPeg //procuro a Peg existente para que eu possa preencher o campo BCI_LOTGUI
		if !lBusCBXX
			BCI->( DbSetOrder(nInd1) )
		Else
			BCI->( DbSetOrder(1) )
		EndIf
		//BCI_FILIAL + BCI_CODOPE + BCI_CODLDP + BCI_TIPGUI + BCI_CODRDA + BCI_ARQUIV
		If ( (!lBusCBXX .And. BCI->( MsSeek( xFilial("BCI")+cChaveBCI ) ) .OR. BCI->( MsSeek( xFilial("BCI")+cChaveB2 ) )) .Or. (lBusCBXX .And.; 
		     BCI->(msSeek(xFilial("BXX")+BXX->BXX_CHVPEG))) )  
			BCI->( recLock("BCI",.f.) )
			BCI->BCI_LOTGUI	:= cLotGui
			If ( Empty(BCI->BCI_ARQUIV) )
				BCI->BCI_ARQUIV	:= UPPER(BXX->BXX_ARQIN)
			EndIf
			BCI->( msUnLock() )
	   	Else // Esse tratamento se da para cliente que importam a Tiss com datas antigas
	   		BCI->( DbSetOrder(4) )
	    	If BCI->(msSeek(xFilial("BCI")+cOpeMov+cCodRda+StrZero(Year(ddatabase),4)+Strzero(Month(ddatabase),2)+"2"+cFase+cSituac+cTipGui+cCodLDP+Upper(cArqImp)))
				BCI->( recLock("BCI",.f.) )
				BCI->BCI_LOTGUI	:= cLotGui
				BCI->( msUnLock() )
			Endif
	   	EndIf
    Endif
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Gravar o cabecalho da guia
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
cNumGui := PLSICAB(	cTipGui,cOpeMov,cCodLDP,BCI->BCI_CODPEG,BCI->BCI_FASE,cSituac,dDatPro,;
					cHora,cMes,cAno,cNumImp,cCid,nQtNasV,nQtNasM,nQtNasP,nQtObtP,nQtObAR,cTipFat,cCidObt,cNrdCob,;
					cObtMul,cTipAlt,cNrdCnv,aDadRDA,aCriticas,cLotGui,cNumLib,lHonor,cNumSol,cPadCon,dDtAlta,;
					cHrAlta,cEmgest,cAborto,cTraGra,cComurp,cAtespa,cComnal,cBaipes,cPaareo,cPatnor,cArqImp,aItens,;
					cTipSai,cTipCon,cNomUsr,cMatrAntGen,nRecExe,nRecSol,cTipoAte,cGrpInt,cTipInt,cIndAci,cUndDoe,;
					nTmpDoe,cTipDoe,cMsg01,cMsg02,cEspSol,cEspExe,cTipAdm,cRegInt,BCI->BCI_MES,BCI->BCI_ANO,cCarSol,;
					aItens,cAteRN,lImpTxt,cGuiOri,cCnes,cMatricXml,dDtIniFat,cHrIniFat,dDtFimFat,cHrFimFat,aEspCbXML)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Grava itens da guia
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
PLSIITE(cLocalExec,cTipoGrv,aItens,aCriticas,cNumLib,aTipPart,cAlias,lHonor,dDatPro,cHora,cOrimov,cMatrAntGen,dDatAcat,lImpTxt,aDadUsr)
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ёend transaction
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
end transaction
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Fim da Rotina
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
return(cNumGui)

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддддддбдддддддбддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё PLSIPP        | Autor Ё Totvs 		     Ё Data Ё 22/03/12 Ё╠╠
╠╠цдддддддддддедддддддддддддддадддддддаддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  ЁCriacao do PEG											   Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
function PLSIPP(cOpeMov,cCodLDP,cOpeRda,cCodRda,cMesBCI,cAnoBCI,dDTRec,cTipGui,cLotGui,aDatPag,cFase,cArqImp,nQtdTotEve,nQtdGui,nVlrTotGui,cOrigem,cSituac,dDatPeg)
LOCAL nHP 			:= 0
LOCAL cNewPEG 		:= ""
LOCAL cCodIn	:= PLSINTPAD()

DEFAULT cSituac		:= '1'
DEFAULT nQtdTotEve 	:= 0
DEFAULT nQtdGui		:= 0
DEFAULT nVlrTotGui	:= 0
DEFAULT cOrigem	    := "0"
DEFAULT cOpeMov	:= PLSINTPAD()
DEFAULT cCodLDP	:= "9999"
DEFAULT dDatPeg := dDataBase
BCL->(DbSetOrder(1))
BCL->(MsSeek(xFilial("BCL")+cOpeMov+cTipGui))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Abre Semaforo
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
nHP := PLSAbreSem("PLSPEG.SMF")
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё cria PEG
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	cNewPEG  := PLSA175Cod(cOpeMov,cCodLDP)
	
	//pego mЙs, parametrizaГЦo do calendАrio.
	aDatPag  := PLSXVLDCAL(dDatPeg,cCodIn) 
	
	BCI->( RecLock("BCI",.T.) )
		BCI->BCI_FILIAL := xFilial("BCI")
		BCI->BCI_CODOPE := cOpeMov
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Arquivo de importacao
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		BCI->BCI_ARQUIV := UPPER(cArqImp)
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Grava restante do BCI
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		BCI->BCI_CODLDP := cCodLDP
		BCI->BCI_CODPEG := cNewPEG
		BCI->BCI_OPERDA := cOpeRda

		BCI->BCI_CODRDA := cCodRda
		if BCI->( FieldPos("BCI_CGCRDA") ) > 0
			BCI->BCI_CGCRDA := Posicione("BAU",1,xFilial("BAU")+cCodRda,"BAU_CPFCGC")
		endIf

		BCI->BCI_NOMRDA := BAU->( Posicione("BAU",1,xFilial("BAU")+cCodRda,"BAU_NOME") )

		if BCI->(FieldPos("BCI_TIPPRE")) > 0
			BCI->BCI_TIPPRE := BAU->BAU_TIPPRE
		endIf

		BCI->BCI_TIPSER := GetNewPar("MV_PLSTPSP","01")
		BCI->BCI_TIPGUI := cTipGui
		If IsInCallStack("PLSA974") .And. !Empty(BXX->BXX_DATMOV)
			BCI->BCI_DTDIGI 	:= BXX->BXX_DATMOV
    	Else
			BCI->BCI_DTDIGI 	:= date()
		EndIf	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Data de recebimento do PEG
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		if BCI->( FieldPos("BCI_DATREC") ) > 0
			BCI->BCI_DATREC := dDTRec
		endIf

		if BCI->( FieldPos("BCI_ORIGEM") ) > 0
			BCI->BCI_ORIGEM := cOrigem
		endIf

	   	BCI->BCI_CODCOR := BCL->BCL_CODCOR

		BCI->BCI_FASE   := cFase
		BCI->BCI_MES    := aDatPag[5]
		BCI->BCI_ANO    := aDatPag[4]
		BCI->BCI_SITUAC	:= cSituac
		BCI->BCI_STATUS := "1"
		BCI->BCI_TIPO   := "2"

		if BCI->(FieldPos("BCI_CODDAT")) > 0
			if Len(aDatPag) > 6
				BCI->BCI_CODDAT := aDatPag[6]
				BCI->BCI_DATPAG := aDatPag[7]
			endIf
		endIf

		if BCI->(FieldPos("BCI_LOTGUI")) > 0
			BCI->BCI_LOTGUI := cLotGui
		endIf

		if BCI->(FieldPos("BCI_GUIPAP")) > 0
			BCI->BCI_GUIPAP := IiF( PLSRETPAP( cOpeRda,cCodRda,cTipGui),"1","0" )
		endIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Vlr.Tt.Guias/Nr Guias Dig/Qt.Evt.Dig./Qtd Eventos
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		BCI->BCI_QTDEVE := nQtdTotEve
		BCI->BCI_QTDDIG := nQtdGui
		BCI->BCI_VLRGUI := nVlrTotGui
	BCI->( MsUnLock() )
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё DbCommit
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	BCI->( DbCommit() )
	
	If ExistBlock("PLDTDIGT") 
	   ExecBlock("PLDTDIGT",.F.,.F.,BCI->(Recno()))	
	EndIf			
	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Fecha semaforo
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
PLSFechaSem(nHP,"PLSPEG.SMF")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Fim da Rotina
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
return()

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддддддбдддддддбддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё PLSATUPP      | Autor Ё Totvs 		     Ё Data Ё 22/03/12 Ё╠╠
╠╠цдддддддддддедддддддддддддддадддддддаддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  ЁAtualiza peg												   Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
function PLSATUPP(nQtdTotEve,nVlrTotGui,nQtdGui,lBusQtd,cCodOpe,cCodLdp,cCodPeg,cChaveOri)
LOCAL nHp				:= 0
LOCAL aAreaBD6 		:= BD6->(getArea())
LOCAL aAreaBCI		:= BCI->(getArea())
LOCAL cSql			:= ""
DEFAULT nQtdTotEve 	:= 0
DEFAULT nVlrTotGui 	:= 0
DEFAULT nQtdGui 	:= 1
DEFAULT lBusQtd		:= .f.
DEFAULT cCodOpe		:= ""
DEFAULT cCodLdp		:= ""
DEFAULT cCodPeg		:= ""
DEFAULT cChaveOri	:= ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё se a chave foi informada posiciona na peg
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
nHP := PLSAbreSem("PLSPEG.SMF")

if !empty(cCodOpe + cCodLdp + cCodPeg)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Busca totais
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	if lBusQtd
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Query totais
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		cSql := " SELECT COUNT(BD6_CODPRO) AS QTDITET,SUM(BD6_VLRPAG) AS VLRAPRT "
		cSql += "   FROM " + retSQLName("BD6")
		cSql += "  WHERE BD6_FILIAL = '" + xFilial("BD6") + "' "
		cSql += "    AND BD6_CODOPE = '" + cCodOpe + "' "
		cSql += "    AND BD6_CODLDP = '" + cCodLdp + "' "
		cSql += "    AND BD6_CODPEG = '" + cCodPeg + "' "
		cSql += "    AND BD6_CODRDA = '" + BD6->BD6_CODRDA + "' "
		cSql += "    AND D_E_L_E_T_ = ' ' "
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ёabre a area
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		OPEN QUERY cSql ALIAS "PLSATUPP"
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё atualiza dados do peg
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		if !PLSATUPP->(eof())
			nQtdTotEve := PLSATUPP->QTDITET
			nVlrTotGui := PLSATUPP->VLRAPRT
		endIf

		CLOSE QUERY "PLSATUPP"
	endIf
endIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Posiciona na peg destino
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
BCI->( dbGoTop() )
BCI->( dbSetOrder(1) ) //BCI_FILIAL + BCI_CODOPE + BCI_CODLDP + BCI_CODPEG + BCI_FASE + BCI_SITUAC
if !empty(cCodOpe + cCodLdp + cCodPeg) .And. BCI->( msSeek(xFilial("BCI") + cCodOpe + cCodLdp + cCodPeg) )

	BCI->( recLock("BCI",.f.) )

		if !lBusQtd
			BCI->BCI_QTDEVE	:= BCI->BCI_QTDEVE + nQtdTotEve
			BCI->BCI_QTDDIG	:= BCI->BCI_QTDDIG + nQtdGui
			BCI->BCI_VLRGUI	:= BCI->BCI_VLRGUI + nVlrTotGui
		else
			BCI->BCI_QTDEVE	:= nQtdTotEve
			BCI->BCI_QTDDIG	:= nQtdGui
			BCI->BCI_VLRGUI	:= nVlrTotGui
		endIf

	BCI->( msUnLock() )
	BCI->( dbCommit() )
endIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё atualiza a peg origem
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
if !empty(cChaveOri)

	BCI->( dbGoTop() )
	BCI->( dbSetOrder(1) ) //BCI_FILIAL + BCI_CODOPE + BCI_CODLDP + BCI_CODPEG + BCI_FASE + BCI_SITUAC
	if BCI->( msSeek(xFilial("BCI") + cChaveOri) )

		BCI->( recLock("BCI",.F.) )
			if !lBusQtd
			BCI->BCI_QTDEVE	:= BCI->BCI_QTDEVE + nQtdTotEve
			BCI->BCI_QTDDIG	:= BCI->BCI_QTDDIG + nQtdGui
			BCI->BCI_VLRGUI	:= BCI->BCI_VLRGUI + nVlrTotGui
			Else

			nQtdTotEve 	:= iIf(BCI->BCI_QTDEVE < nQtdTotEve	, 0, BCI->BCI_QTDEVE - nQtdTotEve)
			nQtdGui 		:= iIf(BCI->BCI_QTDDIG < nQtdGui		, 0, BCI->BCI_QTDDIG - nQtdGui)
			nVlrTotGui 	:= iIf(BCI->BCI_VLRGUI < nVlrTotGui	, 0, BCI->BCI_VLRGUI - nVlrTotGui)

			BCI->BCI_QTDEVE	:= nQtdTotEve
			BCI->BCI_QTDDIG	:= nQtdGui
			BCI->BCI_VLRGUI	:= nVlrTotGui
			EndIf


		BCI->( msUnLock() )
		BCI->( DbCommit() )

	endIf
endif

PLSFechaSem(nHP,"PLSPEG.SMF")

restArea(aAreaBD6)
restArea(aAreaBCI)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Fim da Rotina
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
return(nil)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддддбдддддддбддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠Ё Programa  Ё PLSICAB    Ё Autor Ё Totvs		        Ё Data Ё 24.04.2012 Ё╠╠
╠╠цдддддддддддеддддддддддддадддддддаддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠Ё Descri┤└o Ё Inclui cabecalho da guia 									Ё╠╠
╠╠юдддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSICAB(cTipGui,cCodOpe,cCodLdp,cCodPeg,cFase,cSituac,dDatPro,cHora,cMes,cAno,cNumImp,;
						cCid,nQtNasV,nQtNasM,nQtNasP,nQtObtP,nQtObAR,cTipFat,cCidObt,cNrdCob,cObtMul,;
						cTipAlt,cNrdCnv,aDadRDA,aCriticas,cLotGui,cNumLib,lHonor,cNumSol,cPadCon,;
						dDtAlta,cHrAlta,cEmgest,cAborto,cTraGra,cComurp,cAtespa,cComnal,cBaipes,cPaareo,;
						cPatnor,cArqImp,aItens,cTipSai,cTipCon,cNomUsr,cMatrAntGen,nRecExe,nRecSol,cTipoAte,;
						cGrpInt,cTipInt,cIndAci,cUndDoe,nTmpDoe,cTipDoe,cMsg01,cMsg02,cEspSol,cEspExe,cTipAdm,;
						cRegInt,cMesPag,cAnoPag,cCarSol,aItens,cAteRN,lImpTxt,cGuiOri,cCnes,cMatricXml, ;
						dDtIniFat,cHrIniFat,dDtFimFat,cHrFimFat,aEspCbXML)

LOCAL 	cNumero := ""
LOCAL 	cOpeSol := ""
LOCAL 	cEstSol := ""
LOCAL 	cSigSol := ""
LOCAL 	cRegSol := ""
LOCAL 	cNomSol := ""
LOCAL 	cCdPfSo := ""
LOCAL 	lInterc := .f.
LOCAL   cGrpEmpInt:= GetNewPar("MV_PLSGEIN","0050")
LOCAL 	lUnimeds:= IiF( AllTrim( GETNEWPAR("MV_PLSUNI","1") )=="1", .T. , .F. )
LOCAL	nOrdBEA := 0
LOCAL	nRecBEA := 0
LOCAL   lTratGuiPre:= GetNewPar("MV_PLTRPRE",.F.)   // TRATA A GUIA DO PRESTADOR NA IMPORTAгцO DA TISS, Hа CLIENTES QUE NAO TEM ESSA INFORMAгцO NO SISTEMA ()
DEFAULT lHonor  := .F.
DEFAULT lImpTxt := .F.
DEFAULT cNumSol := ""
DEFAULT cPadCon := ""
DEFAULT dDtAlta := ""
DEFAULT cHrAlta := ""
DEFAULT cEmgest := ""
DEFAULT cAborto := ""
DEFAULT cTraGra := ""
DEFAULT cComurp := ""
DEFAULT cAtespa := ""
DEFAULT cComnal := ""
DEFAULT cBaipes := ""
DEFAULT cPaareo := ""
DEFAULT cPatnor := ""
DEFAULT cArqImp := ""
DEFAULT aItens  := {}
DEFAULT cTipSai := ""
DEFAULT cTipCon := ""
DEFAULT cNomUsr := ""
DEFAULT cMatrAntGen := ""
DEFAULT nRecExe := 0
DEFAULT nRecSol := 0
DEFAULT cTipoAte:= ''
DEFAULT cGrpInt := ''
DEFAULT cTipInt := ''
DEFAULT cIndAci := ''
DEFAULT cUndDoe := ''
DEFAULT nTmpDoe := 0
DEFAULT cTipDoe := ''
DEFAULT cMsg01  := ''
DEFAULT cMsg02  := ''
DEFAULT cEspSol := ''
DEFAULT cEspExe	:= ''
DEFAULT cTipAdm	:= ''
DEFAULT cRegInt	:= ""
DEFAULT cMesPag	:=	""
DEFAULT cAnoPag	:=	""
DEFAULT cAteRN	:= "0"
DEFAULT cGuiOri	:= ''
DEFAULT cCnes	:= ''
DEFAULT cMatricXml:= ' '
DEFAULT dDtIniFat  := CtoD("")
DEFAULT cHrIniFat  := ""
DEFAULT dDtFimFat  := CtoD("")
DEFAULT cHrFimFat  := ""
DEFAULT aEspCbXML	:= {}
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Verifica o tipo de guia
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If cTipGui $ "01#02#06#04"
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Inclui cabecalho da guia
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	nH       := PLSAbreSem(cCodOpe+cCodLdp+cCodPeg+".SMF")
	cNumero  := PLSA500NUM("BD5",cCodOpe,cCodLdp,cCodPeg)

	BA3->( DbSetOrder(1) )
	BA3->( MsSeek( xFilial("BA3") + BA1->( BA1_CODINT+BA1_CODEMP+BA1_MATRIC ) ) )
 	BI3->( DbSetOrder(1) )//BI3_FILIAL + BI3_CODINT + BI3_CODIGO + BI3_VERSAO
	BI3->(MsSeek(xFilial("BI3")+BA3->(BA3_CODINT+BA3_CODPLA+BA3_VERSAO) ) )
	
	BD5->( RecLock("BD5",.T.) )
		
	BD5->BD5_FILIAL := xFilial("BD5")
		
	//Chave da guia
	BD5->BD5_CODOPE := cCodOpe
	BD5->BD5_CODLDP := cCodLdp
	BD5->BD5_CODPEG := cCodPeg
	BD5->BD5_NUMERO := cNumero

	//Profissional solicitante
	If nRecSol > 0
		BB0->(DbGoTo(nRecSol))
		BD5->BD5_OPESOL := cCodOpe
		BD5->BD5_ESTSOL := BB0->BB0_ESTADO
		BD5->BD5_SIGLA  := BB0->BB0_CODSIG
		BD5->BD5_REGSOL := BB0->BB0_NUMCR
		BD5->BD5_NOMSOL := BB0->BB0_NOME
		BD5->BD5_CDPFSO := BB0->BB0_CODIGO
	Endif

	//Profissional executante
	If nRecExe > 0
		BB0->(DbGoTo(nRecExe))
		BD5->BD5_OPEEXE := cCodOpe
		BD5->BD5_ESTEXE := BB0->BB0_ESTADO
		BD5->BD5_SIGEXE := BB0->BB0_CODSIG
		BD5->BD5_REGEXE := BB0->BB0_NUMCR
		BD5->BD5_CDPFRE := BB0->BB0_CODIGO
	Endif
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Rede de Atendimento
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	BD5->BD5_OPERDA := cCodOpe
		
	If Len(aDadRDA) > 0
		BD5->BD5_CODRDA := aDadRDA[2]
		BD5->BD5_NOMRDA := aDadRDA[6]
		BD5->BD5_TIPRDA := aDadRDA[8]
		BD5->BD5_CODLOC := aDadRDA[12]
		BD5->BD5_LOCAL  := aDadRDA[13]
		BD5->BD5_CODESP := aDadRDA[15]
		BD5->BD5_CPFRDA := aDadRDA[16]
		BD5->BD5_DESLOC := aDadRDA[19]
		BD5->BD5_ENDLOC := aDadRDA[20]
		BD5->BD5_TIPPRE := aDadRDA[27]
	EndIf

	//Usuario
	BD5->BD5_OPEUSR := BA1->BA1_CODINT
	BD5->BD5_MATANT := BA1->BA1_MATANT

	If AllTrim(BA1->BA1_MATANT) == AllTrim(cMatrAntGen)
		BD5->BD5_NOMUSR := cNomUsr
	Else
		BD5->BD5_NOMUSR := BA1->BA1_NOMUSR
	Endif

	If BD5->(Fieldpos("BD5_MATXML")) > 0 .AND. !Empty(cMatricXml)
		BD5->BD5_MATXML := cMatricXml
	Endif

	If BA1->BA1_CODEMP == cGrpEmpInt
		lInterc := .t.
	Endif
		
	BD5->BD5_CODEMP := BA1->BA1_CODEMP
	BD5->BD5_MATRIC := BA1->BA1_MATRIC
	BD5->BD5_TIPREG := BA1->BA1_TIPREG
	BD5->BD5_CPFUSR := BA1->BA1_CPFUSR
	BD5->BD5_IDUSR  := BA1->BA1_DRGUSR
	BD5->BD5_DATNAS := BA1->BA1_DATNAS
	BD5->BD5_DIGITO := BA1->BA1_DIGITO
	BD5->BD5_CONEMP := BA1->BA1_CONEMP
	BD5->BD5_VERCON := BA1->BA1_VERCON
	BD5->BD5_SUBCON := BA1->BA1_SUBCON
	BD5->BD5_VERSUB := BA1->BA1_VERSUB
	BD5->BD5_MATVID := BA1->BA1_MATVID

	//Dados complementares
	BD5->BD5_FASE		:= cFase
	BD5->BD5_SITUAC	:= cSituac
	BD5->BD5_DATPRO	:= dDatPro
	BD5->BD5_HORPRO	:= cHora
	BD5->BD5_NUMIMP	:= cNumImp //Numero do impresso no PLS e sempre o Nro. da guia do prestador

	If lUnimeds
		nOrdBEA := BEA->(IndexOrd())
		nRecBEA := BEA->(Recno())
		BEA->(DbSetOrder(14))
		If  BEA->(MsSeek(xFilial("BEA")+cNumLib)) .And. !Empty(BEA->BEA_NRAOPE)
			BD5->BD5_NRAOPE := BEA->BEA_NRAOPE
		Else
			BD5->BD5_NRAOPE	:= cNumLib
		Endif
		BEA->(DbGoTo(nRecBEA))
		BEA->(DbSetOrder(nOrdBEA))
	Else
		BD5->BD5_NRAOPE	:= cNumLib
	Endif

	BD5->BD5_LOTGUI	:= cLotGui
	BD5->BD5_TIPGUI := cTipGui
	BD5->BD5_GUIORI	:= cGuiOri
	If IsInCallStack("PLSA974") .And. !Empty(BXX->BXX_DATMOV)
		BD5->BD5_DTDIGI 	:= BXX->BXX_DATMOV
    Else
		BD5->BD5_DTDIGI 	:= date()
	EndIf	
	BD5->BD5_MESPAG := cMesPag
	BD5->BD5_ANOPAG := cAnoPag
	BD5->BD5_TIPPAC := '1'
	BD5->BD5_MATUSA := "1"
	BD5->BD5_ATERNA := cAteRN
	BD5->BD5_PACOTE := "0"
	BD5->BD5_ORIMOV := "1"
	BD5->BD5_GUIACO := "0"
	BD5->BD5_LIBERA := "0"
	BD5->BD5_RGIMP  := "1"
	BD5->BD5_TPGRV  := "4"
	BD5->BD5_TIPATE	:= cTipoAte
	BD5->BD5_CID		:= cCid
	BD5->BD5_TIPFAT 	:= cTipFat

	If !Empty(cPadCon)
		BD5->BD5_PADCON := cPadCon
	Else
		BD5->BD5_PADCON := PLSACOMUSR(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG),'2')
	EndIf

	BD5->BD5_PADINT := BI3->BI3_CODACO
	BD5->BD5_QTDEVE := Len(aItens)
	BD5->BD5_TIPSAI := cTipSai
	BD5->BD5_TIPCON := cTipCon
	BD5->BD5_INDACI := cIndAci

	If BD5->( FieldPos("BD5_TIPADM") ) > 0
		If cTipAdm $ "E,1"
			BD5->BD5_TIPADM	:=  GetNewPar("MV_PLSCDEL","0")
		Else
			BD5->BD5_TIPADM	:=  GetNewPar("MV_PLSCDUR","0")
		Endif
	Endif

	If BD5->( FieldPos("BD5_MSG01") ) > 0
		BD5->BD5_MSG01 := cMsg01
	EndIf

	If BD5->( FieldPos("BD5_MSG02") ) > 0
		BD5->BD5_MSG02 := cMsg02
	EndIf

	If BD5->( FieldPos("BD5_ESPSOL") ) > 0
		BD5->BD5_ESPSOL := cEspSol
	EndIf

	If BD5->( FieldPos("BD5_ESPEXE") ) > 0
		If !Empty(cEspEXe)
			BD5->BD5_ESPEXE := cEspEXe
		Else
			BD5->BD5_ESPEXE := PLSRETDAD(aItens[1],"ESPPRO","")
		Endif
	EndIf

	If BD5->(FieldPos('BD5_UTPDOE')) > 0
		BD5->BD5_UTPDOE    := cUndDoe
	Endif

	If BD5->(FieldPos('BD5_TPODOE')) > 0
		BD5->BD5_TPODOE    := nTmpDoe
	Endif

	If BD5->(FieldPos('BD5_TIPDOE')) > 0
		BD5->BD5_TIPDOE    := cTipDoe
	Endif

	If BD5->( FieldPos("BD5_CNES") ) > 0 // Tratamento para alguns clientes И obrigatorio e tem que estar na Guia .
		BD5->BD5_CNES    := cCnes
	Endif

	If lHonor
		BD5->BD5_REGFOR := '1'
		BE4->(DbSetORder(2))
		If BE4->(MsSeek(xFilial("BE4")+padr(cNumSol,18)))
			BD5->BD5_GUIINT := BE4->BE4_CODOPE+BE4->BE4_CODLDP+BE4->BE4_CODPEG+BE4->BE4_NUMERO
			BD5->BD5_GUIPRI := BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT) //ESTE CAMPO AQUI EH O NRO DO GUIA PRINCIPAL, SERVE PARA FAZER A LIGACAO ENTRE GUIAS, NA PRATICA DEVE TER O NRO DA LIBERACAO
			If lInterc
				BD5->BD5_NRAOPE := BE4->BE4_NRAOPE
			Endif
			BD5->BD5_SENHA  := BE4->BE4_SENHA
		Else
			BE4->( DbSetOrder(7) )
			If BE4->(MsSeek(xFilial("BE4")+padr(cNumSol,9)))
				BD5->BD5_GUIINT := BE4->BE4_CODOPE+BE4->BE4_CODLDP+BE4->BE4_CODPEG+BE4->BE4_NUMERO
				BD5->BD5_GUIPRI := BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT) //ESTE CAMPO AQUI EH O NRO DO GUIA PRINCIPAL, SERVE PARA FAZER A LIGACAO ENTRE GUIAS, NA PRATICA DEVE TER O NRO DA LIBERACAO
				If lInterc
					BD5->BD5_NRAOPE := BE4->BE4_NRAOPE
				Endif
				BD5->BD5_SENHA  := BE4->BE4_SENHA
			Else
				If !Empty(cNumSol)
					PLSICRI(@aCriticas,__aXMLCri23[1],__aXMLCri23[2])
				Endif
			Endif
		Endif
	Else
		BEA->( DbSetOrder(1) )
		If BEA->( MsSeek(xFilial("BEA")+padr(alltrim(cNumLib),18)) )
			If BEA->BEA_LIBERA == '1' //se esta eh uma liberacao
				BD5->BD5_NRLBOR	:= BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT)
				BD5->BD5_GUIPRI := BD5->BD5_NRLBOR //ESTE CAMPO AQUI EH O NRO DO GUIA PRINCIPAL, SERVE PARA FAZER A LIGACAO ENTRE GUIAS, NA PRATICA DEVE TER O NRO DA LIBERACAO
				If lInterc
					BD5->BD5_NRAOPE := BEA->BEA_NRAOPE
				Endif
				BD5->BD5_SENHA  := BEA->BEA_SENHA
			Else//mas por engano o prestador pode ter enviado o nro da autorizacao ao invez do nro da liberacao
				BD5->BD5_NRLBOR	:= BEA->BEA_NRLBOR
				BD5->BD5_GUIPRI := BD5->BD5_NRLBOR //ESTE CAMPO AQUI EH O NRO DO GUIA PRINCIPAL, SERVE PARA FAZER A LIGACAO ENTRE GUIAS, NA PRATICA DEVE TER O NRO DA LIBERACAO
				If lInterc
					BD5->BD5_NRAOPE := BEA->BEA_NRAOPE
				Endif
				BD5->BD5_SENHA  := BEA->BEA_SENHA
			Endif
		Else
			BEA->( DbSetOrder(14) )
			If BEA->( MsSeek(xFilial("BEA")+padr(alltrim(cNumLib),20)) )
				If BEA->BEA_LIBERA == '1' //se esta eh uma liberacao
					BD5->BD5_NRLBOR	:= BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT)
					BD5->BD5_GUIPRI := BD5->BD5_NRLBOR //ESTE CAMPO AQUI EH O NRO DO GUIA PRINCIPAL, SERVE PARA FAZER A LIGACAO ENTRE GUIAS, NA PRATICA DEVE TER O NRO DA LIBERACAO
					If lInterc
						BD5->BD5_NRAOPE := BEA->BEA_NRAOPE
					Endif
					BD5->BD5_SENHA  := BEA->BEA_SENHA
				Else//mas por engano o prestador pode ter enviado o nro da autorizacao ao invez do nro da liberacao
					BD5->BD5_NRLBOR	:= BEA->BEA_NRLBOR
					BD5->BD5_GUIPRI := BD5->BD5_NRLBOR //ESTE CAMPO AQUI EH O NRO DO GUIA PRINCIPAL, SERVE PARA FAZER A LIGACAO ENTRE GUIAS, NA PRATICA DEVE TER O NRO DA LIBERACAO
					If lInterc
						BD5->BD5_NRAOPE := BEA->BEA_NRAOPE
					Endif
					BD5->BD5_SENHA  := BEA->BEA_SENHA
				Endif
			Else
				If lTratGuiPre
					If BEA->(FieldPos("BEA_GUIPRE"))> 0

						cAliasTrb	:= GetNextAlias()
						BeginSql Alias cAliasTrb
							SELECT BEA.R_E_C_N_O_ FROM %table:BEA% BEA
							WHERE BEA_FILIAL = %exp:xFilial("BEA")%
							AND BEA_GUIPRE 	= %exp:cNumLib%
							AND BEA.%NotDel%
						Endsql

						If (cAliasTrb)->(Eof())

							If !Empty(cNumLib)
								PLSICRI(@aCriticas,__aXMLCri23[1],__aXMLCri23[2])
							Endif
						Else
							BEA->(DbGoto((cAliasTrb)->R_E_C_N_O_))
							(cAliasTrb)->(DbCloseArea())
							If BEA->BEA_LIBERA == '1' //se esta eh uma liberacao
								BD5->BD5_NRLBOR	:= BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT)
								BD5->BD5_GUIPRI := BD5->BD5_NRLBOR //ESTE CAMPO AQUI EH O NRO DO GUIA PRINCIPAL, SERVE PARA FAZER A LIGACAO ENTRE GUIAS, NA PRATICA DEVE TER O NRO DA LIBERACAO
								If lInterc
									BD5->BD5_NRAOPE := BEA->BEA_NRAOPE
								Endif
								BD5->BD5_SENHA  := BEA->BEA_SENHA
							Else//mas por engano o prestador pode ter enviado o nro da autorizacao ao invez do nro da liberacao
								BD5->BD5_NRLBOR	:= BEA->BEA_NRLBOR
								BD5->BD5_GUIPRI := BD5->BD5_NRLBOR //ESTE CAMPO AQUI EH O NRO DO GUIA PRINCIPAL, SERVE PARA FAZER A LIGACAO ENTRE GUIAS, NA PRATICA DEVE TER O NRO DA LIBERACAO
								If lInterc
									BD5->BD5_NRAOPE := BEA->BEA_NRAOPE
								Endif
								BD5->BD5_SENHA  := BEA->BEA_SENHA
							Endif
						Endif
					Else

						If !Empty(cNumLib)
							PLSICRI(@aCriticas,__aXMLCri23[1],__aXMLCri23[2])
						Endif

					Endif
				Endif
			Endif
		Endif
	Endif
		
	//Ajuste nos dados de especialidade 
	If Len(aEspCbXML) > 0
		PlGrvEspXML("BD5",aEspCbXML)
	EndIf
	
	BD5->( MsUnLock() )
	cRet := BD5->(BD5_CODOPE+" - "+BD5_CODLDP+" - "+BD5_CODPEG+" - "+BD5_NUMERO)
	PLSFechaSem(nH,cCodOpe+cCodLdp+cCodPeg+".SMF")

ElseIf cTipGui $ '03#05' //internacao

	aAreaBEA := BEA->(GetArea())

	BEA->( DbSetOrder(14) )     //Ha Cliente que tem que comparar a senha com a matricula para saber se И o mesmo usuario
	If BEA->( MsSeek(xFilial("BEA")+padr(alltrim(cNumLib),18)) )
		If BEA->BEA_LIBERA == '1'
			If BA1->(BA1_MATRIC)<>BEA->(BEA_MATRIC)
				PLSICRI(@aCriticas,__aXMLCri23[1],__aXMLCri23[2])
			Endif
		Endif
	Endif
	RestArea(aAreaBEA)

	nH       := PLSAbreSem(cCodOpe+cCodLdp+cCodPeg+".SMF")
	cNumero  := PLSA500NUM("BE4",cCodOpe,cCodLdp,cCodPeg)
	cCC      := PLSUSRCC(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO))
	cNumInt  := PLNUMINT(cCodOpe,cAno,cMes)
	BA3->( DbSetOrder(1) )
	BA3->( MsSeek( xFilial("BA3") + BA1->( BA1_CODINT+BA1_CODEMP+BA1_MATRIC ) ) )
	BI3->( DbSetOrder(1) )//BI3_FILIAL + BI3_CODINT + BI3_CODIGO + BI3_VERSAO
	BI3->(MsSeek(xFilial("BI3")+BA3->(BA3_CODINT+BA3_CODPLA+BA3_VERSAO) ) )

	BE4->(RecLock("BE4",.T.))
	BE4->BE4_FILIAL := xFilial("BE4")
	BE4->BE4_CODOPE := cCodOpe
	BE4->BE4_CODLDP := cCodLdp
	BE4->BE4_CODPEG := cCodPeg
	BE4->BE4_NUMERO := cNumero
	BE4->BE4_NUMIMP := cNumImp//o numero do impresso no pls eh sempre o nro da guia no prestador
	BE4->BE4_GUIORI := cGuiOri
	BE4->BE4_GUIIMP := "1"
	BE4->BE4_DATPRO := dDatPro
	BE4->BE4_PRVINT := dDatPro
	BE4->BE4_DATVAL := BE4->BE4_DATPRO+GetNewPar("MV_PLPRZAI",30)
	BE4->BE4_TIPUSR := BA3->BA3_TIPOUS
	BE4->BE4_HORPRO := cHora
	BE4->BE4_OPEUSR := BA1->BA1_CODINT
	BE4->BE4_MATANT := BA1->BA1_MATANT
	If alltrim(BA1->BA1_MATANT) == alltrim(cMatrAntGen)
		BE4->BE4_NOMUSR := cNomUsr
	Else
		BE4->BE4_NOMUSR := BA1->BA1_NOMUSR
	Endif

	If BE4->(Fieldpos("BE4_MATXML"))> 0 .AND. !Empty(cMatricXml)
		BE4->BE4_MATXML := cMatricXml
	Endif
	BE4->BE4_OPERDA := cCodOpe

	If Len(aDadRDA) > 0
		BE4->BE4_CODRDA := aDadRDA[2]
		BE4->BE4_NOMRDA := aDadRDA[6]
		BE4->BE4_CODESP := aDadRda[15]
		BE4->BE4_LOCAL  := aDadRda[13]
		BE4->BE4_CODLOC := aDadRda[12]
		BE4->BE4_TIPPRE := aDadRda[27]
	Endif

	If BE4->(FieldPos('BE4_INDACI')) > 0
		BE4->BE4_INDACI    := cIndAci
	Endif

	If BE4->(FieldPos('BE4_UTPDOE')) > 0
		BE4->BE4_UTPDOE    := cUndDoe
	Endif

	If BE4->(FieldPos('BE4_TPODOE')) > 0
		BE4->BE4_TPODOE    := nTmpDoe
	Endif

	If BE4->(FieldPos('BE4_TIPDOE')) > 0
		BE4->BE4_TIPDOE    := cTipDoe
	Endif

	BE4->BE4_CID    := cCid
	If Empty(BE4->BE4_CID)
		BE4->BE4_CID:= xRetCidGe()
	Endif
	BE4->BE4_DESCID := BA9->(Posicione("BA9",1,xFilial("BA9")+BE4->BE4_CID,"BA9_DOENCA"))

	If ! Empty(BE4->BE4_CID) .and. BA9->(FieldPos('BA9_INTSIP')) > 0
		BE4->BE4_INTSIP := BA9->(Posicione("BA9",1,xFilial("BA9")+BE4->BE4_CID,"BA9_INTSIP"))
	Endif
	BE4->BE4_OPESOL := cCodOpe
	BE4->BE4_TIPGUI := BCI->BCI_TIPGUI
	BE4->BE4_CODEMP := BA1->BA1_CODEMP
	BE4->BE4_MATRIC := BA1->BA1_MATRIC

	If BA1->BA1_CODEMP == cGrpEmpInt
		lInterc := .t.
	Endif

	BE4->BE4_TIPREG := BA1->BA1_TIPREG
	BE4->BE4_CPFUSR := BA1->BA1_CPFUSR
	BE4->BE4_IDUSR  := BA1->BA1_DRGUSR
	BE4->BE4_DATNAS := BA1->BA1_DATNAS
	BE4->BE4_FASE   := BCI->BCI_FASE
	BE4->BE4_SITUAC := BCI->BCI_SITUAC
	BE4->BE4_DIGITO := BA1->BA1_DIGITO
	BE4->BE4_CONEMP := BA1->BA1_CONEMP
	BE4->BE4_VERCON := BA1->BA1_VERCON
	BE4->BE4_SUBCON := BA1->BA1_SUBCON
	BE4->BE4_VERSUB := BA1->BA1_VERSUB
	BE4->BE4_MATVID := BA1->BA1_MATVID      
	
	If IsInCallStack("PLSA974") .And. !Empty(BXX->BXX_DATMOV)
		BE4->BE4_DTDIGI 	:= BXX->BXX_DATMOV
    Else
		BE4->BE4_DTDIGI 	:= date()
	EndIf	            
	
	BE4->BE4_ANOINT := cAno
	BE4->BE4_MESINT := cMes
	BE4->BE4_NUMINT := cNumInt
	BE4->BE4_MATUSA := "1"
	BE4->BE4_PACOTE := "0"
	BE4->BE4_SENHA  := cNumSol  //NumSolicitaГЦo do Arquivo //SENHAAUTORIZACAO
	if BE4->(fieldpos("BE4_TPGRV")) > 0 
		BE4->BE4_TPGRV  := "4"
	endif
	BE4->BE4_ORIMOV := "2"
	BE4->BE4_MESPAG := cMesPag
	BE4->BE4_ANOPAG := cAnoPag
	BE4->BE4_CC     := cCC

	If cTipAdm $ "E,1"
		BE4->BE4_TIPADM	:=  getNewPar("MV_PLSCDEL","0")
	Else
		BE4->BE4_TIPADM	:=  getNewPar("MV_PLSCDUR","0")
	Endif

	BE4->BE4_PADINT := BI3->BI3_CODACO
	BE4->BE4_RGIMP  := "1"

	If nRecSol > 0
		BB0->(DbGoTo(nRecSol))
		BE4->BE4_OPESOL := cCodOpe
		BE4->BE4_ESTSOL := BB0->BB0_ESTADO
		BE4->BE4_SIGLA  := BB0->BB0_CODSIG
		BE4->BE4_REGSOL := BB0->BB0_NUMCR
		BE4->BE4_NOMSOL := BB0->BB0_NOME
		BE4->BE4_CDPFSO := BB0->BB0_CODIGO
	Endif

	If nRecExe > 0
		BB0->(DbGoTo(nRecExe))
		BE4->BE4_OPEEXE := cCodOpe
		BE4->BE4_ESTEXE := BB0->BB0_ESTADO
		BE4->BE4_SIGLA  := BB0->BB0_CODSIG
		BE4->BE4_REGEXE := BB0->BB0_NUMCR
		BE4->BE4_NOMEXE := BB0->BB0_NOME
		BE4->BE4_CDPFRE := BB0->BB0_CODIGO
	Endif

	BE4->BE4_STATUS := '1'

	If !Empty(cPadCon)
		BE4->BE4_PADCON := cPadCon
	Else
		BE4->BE4_PADCON := PLSACOMUSR(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG),'2')
	EndIf

	BE4->BE4_DTALTA := dDtAlta
	BE4->BE4_HRALTA := cHrAlta

	If BE4->( FieldPos("BE4_EMGEST") ) > 0 .And. BE4->( FieldPos("BE4_EMGEST") ) > 0 .And. ;
			BE4->( FieldPos("BE4_EMGEST") ) > 0 .And. BE4->( FieldPos("BE4_EMGEST") ) > 0
		BE4->BE4_DTINIF := dDtIniFat
		BE4->BE4_HRINIF := cHrIniFat
		BE4->BE4_DTFIMF := dDtFimFat
		BE4->BE4_HRFIMF := cHrFimFat
	EndIf

	BE4->BE4_TIPFAT := cTipFat
	If BE4->( FieldPos("BE4_QTDEVE") ) > 0
		BE4->BE4_QTDEVE := Len(aItens)
	Endif
	If BE4->( FieldPos("BE4_EMGEST") ) > 0
		BE4->BE4_EMGEST := cEmgest
	EndIf
	If BE4->( FieldPos("BE4_ABORTO") ) > 0
		BE4->BE4_ABORTO := cAborto
	EndIf
	If BE4->( FieldPos("BE4_TRAGRA") ) > 0
		BE4->BE4_TRAGRA := cTragra
	EndIf
	If BE4->( FieldPos("BE4_COMURP") ) > 0
		BE4->BE4_COMURP := cComurp
	EndIf
	If BE4->( FieldPos("BE4_ATESPA") ) > 0
		BE4->BE4_ATESPA := cAtespa
	EndIf
	If BE4->( FieldPos("BE4_COMNAL") ) > 0
		BE4->BE4_COMNAL := cComnal
	EndIf
	If BE4->( FieldPos("BE4_BAIPES") ) > 0
		BE4->BE4_BAIPES  := cBaipes
	EndIf
	If BE4->( FieldPos("BE4_PARCES") ) > 0
		BE4->BE4_PARCES  := cPaareo
	EndIf
	If BE4->( FieldPos("BE4_PATNOR") ) > 0
		BE4->BE4_PATNOR := cPatNor
	EndIf
	If BE4->( FieldPos("BE4_ARQIMP") ) > 0
		BE4->BE4_ARQIMP := cArqImp
	EndIf
	If BE4->( FieldPos("BE4_LOTGUI") ) > 0
		BE4->BE4_LOTGUI := cLotGui
	EndIf
	If BE4->( FieldPos("BE4_NRDCNV") ) > 0
		BE4->BE4_NRDCNV := cNrdCnv
	EndIf
	If BE4->( FieldPos("BE4_NASVIV") ) > 0
		BE4->BE4_NASVIV := nQtNasV
	EndIf
	If BE4->( FieldPos("BE4_NASMOR") ) > 0
		BE4->BE4_NASMOR := nQtNasM
	EndIf
	If BE4->( FieldPos("BE4_NASVPR") ) > 0
		BE4->BE4_NASVPR := nQtNasP
	EndIf
	If BE4->( FieldPos("BE4_OBTMUL") ) > 0
		BE4->BE4_OBTMUL := cObtMul
	EndIf

	If BE4->( FieldPos("BE4_MSG01") ) > 0
		BE4->BE4_MSG01 := cMsg01
	EndIf
	If BE4->( FieldPos("BE4_MSG02") ) > 0
		BE4->BE4_MSG02 := cMsg02
	EndIf

	If BE4->( FieldPos("BE4_ESPSOL") ) > 0
		BE4->BE4_ESPSOL := cEspSol
	EndIf

	If BE4->( FieldPos("BE4_ESPEXE") ) > 0
		BE4->BE4_ESPEXE := cEspExe
	EndIf

	If BE4->( FieldPos("BE4_CNES") ) > 0 // Tratamento para alguns clientes И obrigatorio e tem que estar na Guia .
		BE4->BE4_CNES    := cCnes
	Endif

	BE4->BE4_GRPINT := cGrpInt
	BE4->BE4_TIPINT := cTipInt

	BE4->BE4_TIPALT := cTipAlt
	BE4->BE4_REGINT := cRegInt

	//Ajuste nos dados de especialidade 
	If Len(aEspCbXML) > 0
		PlGrvEspXML("BE4",aEspCbXML)
	EndIf

	BE4->(MsUnLock())
	nRecBE4 := BE4->(Recno())

	BE4->(DbSetORder(2))
	If BE4->(MsSeek(xFilial("BE4")+padr(cNumSol,18)))
		cChave := BE4->BE4_CODOPE+BE4->BE4_CODLDP+BE4->BE4_CODPEG+BE4->BE4_NUMERO
		cTipAl1 := Posicione('BIY',1,xFilial('BIY')+cCodOpe+cTipAlt,'BIY_MOTSAI')

		//se o tipo de faturamento eh total eu tenho que fechar a guia de solicitacao
		If cTipFat $ "T,4" .and. alltrim(cTipAl1) <> '31' //se o tipo de alta nao eh por transferencia
			BE4->(RecLock("BE4",.F.))
			BE4->BE4_DTALTA := dDtAlta
			BE4->BE4_HRALTA := cHrAlta
			BE4->BE4_TIPFAT := cTipFat
			BE4->BE4_TIPALT := cTipAlt
			If Empty(BE4->BE4_DATPRO)
				BE4->BE4_DATPRO := dDatPro
			Endif
			If Empty(BE4->BE4_PRVINT)
				BE4->BE4_PRVINT := dDatPro
			Endif
			If Empty(BE4->BE4_DATVAL)
				BE4->BE4_DATVAL := BE4->BE4_DATPRO+GetNewPar("MV_PLPRZAI",30)
			Endif
			If Empty(BE4->BE4_HORPRO)
				BE4->BE4_HORPRO := cHora
			Endif
			BE4->(MsUnLock())

		Else
			BE4->(RecLock("BE4",.F.))
			If Empty(BE4->BE4_DATPRO)
				BE4->BE4_DATPRO := dDatPro
			Endif
			If Empty(BE4->BE4_PRVINT)
				BE4->BE4_PRVINT := dDatPro
			Endif
			If Empty(BE4->BE4_DATVAL)
				BE4->BE4_DATVAL := BE4->BE4_DATPRO+GetNewPar("MV_PLPRZAI",30)
			Endif
			If Empty(BE4->BE4_HORPRO)
				BE4->BE4_HORPRO := cHora
			Endif
			BE4->(MsUnLock())
		Endif
		cOpeSol := BE4->BE4_OPESOL
		cEstSol := BE4->BE4_ESTSOL
		cSigSol := BE4->BE4_SIGLA
		cRegSol := BE4->BE4_REGSOL
		cNomSol := BE4->BE4_NOMSOL
		cCdPfSo := BE4->BE4_CDPFSO
		cNraOpe := BE4->BE4_NRAOPE
		BE4->(DbGoTo(nRecBE4))

		//gravo na guia de resumo o nro da solicitacao
		BE4->(RecLock("BE4",.F.))
		BE4->BE4_GUIINT := cChave
			//se o solicitante nao foi informado eu pego o solicitante da solicitacao inicial
		If Empty(BE4->BE4_OPESOL) .or. Empty(BE4->BE4_SIGLA) .or. Empty(BE4->BE4_ESTSOL)
			BE4->BE4_OPESOL  := cOpeSol
			BE4->BE4_ESTSOL  := cEstSol
			BE4->BE4_SIGLA   := cSigSol
			BE4->BE4_REGSOL  := cRegSol
			BE4->BE4_NOMSOL  := cNomSol
			BE4->BE4_CDPFSO  := cCdPfSo
		Endif
		If !Empty(cNraOpe) .and. lInterc
			BE4->BE4_NRAOPE := cNraOpe
		Endif
		BE4->(MsUnLock())
	Else
		BE4->( DbSetOrder(7) )
		If BE4->(MsSeek(xFilial("BE4")+padr(cNumSol,9)))
			cTipAl1 := Posicione('BIY',1,xFilial('BIY')+cCodOpe+cTipAlt,'BIY_MOTSAI')

			cChave := BE4->BE4_CODOPE+BE4->BE4_CODLDP+BE4->BE4_CODPEG+BE4->BE4_NUMERO
			//se o tipo de faturamento eh total eu tenho que fechar a guia de solicitacao
			If cTipFat $ "T,4" .and. alltrim(cTipAl1) <> '31' //se o tipo de alta nao eh por transferencia
				BE4->(RecLock("BE4",.F.))
				BE4->BE4_DTALTA := dDtAlta
				BE4->BE4_HRALTA := cHrAlta
				BE4->BE4_TIPFAT := cTipFat
				BE4->BE4_TIPALT := cTipAlt
				If Empty(BE4->BE4_DATPRO)
					BE4->BE4_DATPRO := dDatPro
				Endif
				If Empty(BE4->BE4_PRVINT)
					BE4->BE4_PRVINT := dDatPro
				Endif
				If Empty(BE4->BE4_DATVAL)
					BE4->BE4_DATVAL := BE4->BE4_DATPRO+GetNewPar("MV_PLPRZAI",30)
				Endif
				If Empty(BE4->BE4_HORPRO)
					BE4->BE4_HORPRO := cHora
				Endif
				BE4->(MsUnLock())
			Endif

			cOpeSol := BE4->BE4_OPESOL
			cEstSol := BE4->BE4_ESTSOL
			cSigSol := BE4->BE4_SIGLA
			cRegSol := BE4->BE4_REGSOL
			cNomSol := BE4->BE4_NOMSOL
			cCdPfSo := BE4->BE4_CDPFSO
			cNraOpe := BE4->BE4_NRAOPE
			BE4->(DbGoTo(nRecBE4))

			//gravo na guia de resumo o nro da solicitacao
			BE4->(RecLock("BE4",.F.))
			BE4->BE4_GUIINT := cChave
				//se o solicitante nao foi informado eu pego o solicitante da solicitacao inicial
			If Empty(BE4->BE4_OPESOL) .or. Empty(BE4->BE4_SIGLA) .or. Empty(BE4->BE4_ESTSOL)
				BE4->BE4_OPESOL  := cOpeSol
				BE4->BE4_ESTSOL  := cEstSol
				BE4->BE4_SIGLA   := cSigSol
				BE4->BE4_REGSOL  := cRegSol
				BE4->BE4_NOMSOL  := cNomSol
				BE4->BE4_CDPFSO  := cCdPfSo
			Endif
			If !Empty(cNraOpe) .and. lInterc
				BE4->BE4_NRAOPE := cNraOpe
			Endif
			BE4->(MsUnLock())

		Else
			If !Empty(cNumSol)
				PLSICRI(@aCriticas,__aXMLCri23[1],__aXMLCri23[2])
			Endif
		Endif
	Endif

	BE4->(DbGoTo(nRecBE4))
	cRet := BE4->(BE4_CODOPE+" - "+BE4_CODLDP+" - "+BE4_CODPEG+" - "+BE4_NUMERO)

	PLSFechaSem(nH,cCodOpe+cCodLdp+cCodPeg+".SMF")

Endif

If Existblock('PLSICAB1')
		ExecBlock( 'PLSICAB1',.F.,.F.,{cTipGui,cCodOpe,cCodLdp,cCodPeg,cFase,cSituac,dDatPro,cHora,cMes,cAno,cNumImp,;
										cCid,nQtNasV,nQtNasM,nQtNasP,nQtObtP,nQtObAR,cTipFat,cCidObt,cNrdCob,cObtMul,;
										cTipAlt,cNrdCnv,aDadRDA,aCriticas,cLotGui,cNumLib,lHonor,cNumSol,cPadCon,;
										dDtAlta,cHrAlta,cEmgest,cAborto,cTraGra,cComurp,cAtespa,cComnal,cBaipes,cPaareo,;
										cPatnor,cArqImp} )
Endif

Return cRet
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддддбдддддддбддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠Ё Programa  Ё PLSIITE    Ё Autor Ё Totvs		        Ё Data Ё 24.04.2012 Ё╠╠
╠╠цдддддддддддеддддддддддддадддддддаддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠Ё Descri┤└o Ё Inclui item da guia											Ё╠╠
╠╠юдддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSIITE(cLocalExec,cTipoGrv,aItens,aCriticas,cNumLib,aTipPart,cAlias,lHonor,dDatPro,cHora,cOrimov,cMatrAntGen,dDatAcat,lImpTxt,aDadUsr)
LOCAL nI	  	:= 0
LOCAL nJk		:= 1
LOCAL nFor	  	:= 0
LOCAL nForY	  	:= 0
LOCAL nForCpo 	:= 0
LOCAL cSeqMov 	:= ""
LOCAL cCodPad 	:= ""
LOCAL cCodPro 	:= ""
LOCAL cDente 		:= ""
LOCAL cFace 		:= ""
LOCAL nQtd	  	:= 0
LOCAL nVlrApr	:= 0
LOCAL nVlrDif := 0
LOCAL nPerVia 	:= 0
LOCAL nVlrGlo 	:= 0
LOCAL nVlrPag 	:= 0
LOCAL nVlrTpf 	:= 0
LOCAL cCodVia 	:= ""
LOCAL cMacro  	:= ""
LOCAL cCampoOri	:= ""
LOCAL cCodGlo 	:= ""
LOCAL cDesGlo 	:= ""
LOCAL cSlvPad 	:= ""
LOCAL cSlvPro 	:= ""
LOCAL cSlvDes 	:= ""
LOCAL cSequen	:= ""
LOCAL cLibCer	:= ""
LOCAL cEspPro	:= ""
LOCAL aRetTuss	:= {}
LOCAL aCodTab	:= {}
LOCAL aCpoNiv 	:= {}
LOCAL aCposPad	:= {}
LOCAL aPartic	:= {}
LOCAL aTpPar	:= {}
LOCAL aUnds		:= {}
LOCAL aUndBd7  	:= {}
LOCAL aBD7		:= {}
LOCAL aEspLoc	:= {}
LOCAL lImpXml	:= FunName() == "PLSA974"
LOCAL lWeb		:= .F.
LOCAL lFirst 	:= .T.
LOCAL cGrpEmpInt := GetNewPar("MV_PLSGEIN","0050")
LOCAL aCompo 	:= {}
LOCAL nPac			:= 0
LOCAL aPacPro		:= {}
LOCAL aChvPac		:= {}
LOCAL cAli063		:= ""
LOCAL nRecBD7 	:= 0
LOCAL nRecBD6		:= 0
DEFAULT lHonor  	:= .F.
DEFAULT lImpTxt	:= .F.
DEFAULT dDatPro := ctod('')
DEFAULT cHora   := ''
DEFAULT cOrimov := '1'
DEFAULT cAlias  := "BD5"
DEFAULT cMatrAntGen := ""
DEFAULT dDatAcat:=dDataBase
DEFAULT aDadUsr := {}
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Indice
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
BR8->( DbSetOrder(1) ) //BR8_FILIAL + BR8_CODPAD + BR8_CODPSA + BR8_ANASIN
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Ajusta a descricao e tpproc dos itens
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
For nFor := 1 To Len(aItens)
	aPartic   := {}
	lAtuSaldo := .F.

	lWeb		:= PLSRETDAD(aItens[nFor],"RPC",(PLSRETDAD(aItens[nFor],"TPGRV","1") == "2" ))
	cSeqMov 	:= PLSRETDAD(aItens[nFor],"SEQMOV")
	cCodPad 	:= PLSRETDAD(aItens[nFor],"CODPAD")
	cCodPro 	:= PLSRETDAD(aItens[nFor],"CODPRO")
	cDesPro 	:= PLSRETDAD(aItens[nFor],"DESPRO")

	nVlrGlo 	:= PLSRETDAD(aItens[nFor],"VALGLO",0)
	nVlrPag 	:= PLSRETDAD(aItens[nFor],"VALPAG",0)
	nVlrTpf 	:= PLSRETDAD(aItens[nFor],"VALTPF",0)

	nVlrApr		:= PLSRETDAD(aItens[nFor],"VALOR",0)
	nVlrApr		:= PLSRETDAD(aItens[nFor],"VLRAPR",nVlrApr)
	nVlrDif		:= PLSRETDAD(aItens[nFor],"VLRDIF",nVlrDif)

	nQtd		:= PLSRETDAD(aItens[nFor],"QTD",0)
	aTpPar	 	:= PLSRETDAD(aItens[nFor],"ATPPAR",{})
	cHorIni 	:= PLSRETDAD(aItens[nFor],"HORINI",cHora)
	cHorFim 	:= PLSRETDAD(aItens[nFor],"HORFIM",cHora)
	dDtPro		:= PLSRETDAD(aItens[nFor],"DATPRO",dDatPro)
	cSlvPad 	:= PLSRETDAD(aItens[nFor],"SLVPAD",'')
	cSlvPro 	:= PLSRETDAD(aItens[nFor],"SLVPRO",'')
	cSlvDes 	:= PLSRETDAD(aItens[nFor],"SLVDES",'')
	nPerVia 	:= PLSRETDAD(aItens[nFor],"PERVIA",0)
	cCodVia 	:= PLSRETDAD(aItens[nFor],"VIAACE",'')
	cDente  	:= PLSRETDAD(aItens[nFor],"DENTE","")
	cFace   	:= PLSRETDAD(aItens[nFor],"FACE","")
	cEspPro 	:= PLSRETDAD(aItens[nFor],"ESPPRO","")
	cEspPe		:= PLSRETDAD(aItens[nFor],"ESPPE","") 
	aBD7		:= PLSRETDAD(aItens[nFor],"REGBD7",{})
	aEspItXML	:= PLSRETDAD(aItens[nFor],"ESPXML",{})
	aPacPro		:= PLSRETDAD(aItens[nFor],"PACPRO",{}) 

	For nJk:=1 To Len(aTpPar)
		aadd(aPartic, {	aTpPar[nJk,1],; 											//[01] Pariticipacao
								cSeqMov,;											//[02] Sequencial do procedimento
								cCodPad+cCodPro,;									//[03] Tp. Pad + Cod. Proc.
								nVlrApr,;											//[04] Valor Apresentado
								aTpPar[nJk,5],;										//[05] Sigla CRM RDA
								aTpPar[nJk,4],;										//[06] CRM RDA
								aTpPar[nJk,6],;										//[07] Estado RDA
								0,;																		//[08]
								Iif(Len(aTpPar[nJk]) >=9,aTpPar[nJk,9],''),;		//[09] Codigo da RDA
								aTpPar[nJk,2],;										//[10] Codigo do Profissional executante
								aTpPar[nJk,3],;										//[11] Nome da RDA
								Iif(Len(aTpPar[nJk]) >=10,aTpPar[nJk,10],''),;		//[12] Especialidade do Executante
								Iif(Len(aTpPar[nJk]) >=11,aTpPar[nJk,11],{})} )		//[13] Unidade que posso incluir, se vazio posso todas
	Next

	BR8->( DbSetOrder(1) )
	BR8->( MsSeek(xFilial("BR8")+cCodPad+cCodPro) )

	BT5->(DbSetOrder(1))
	BT5->(MsSeek(xFilial("BT5")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP)))
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Composicao do Nivel
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	aCpoNiv := PLSUpCpoNv(cCodPad,cCodPro,"BD6")
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Grava itens
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	BD6->( RecLock("BD6",.T.) )
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Nivel
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		For nForY := 1 To Len(aCpoNiv)
			&(aCpoNiv[nForY,1]) := (aCpoNiv[nForY,2])
		Next
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Detalhe
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		BD6->BD6_FILIAL := xFilial("BD6")
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Evento
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		BD6->BD6_SEQUEN := cSeqMov
		BD6->BD6_CODPAD := cCodPad
		If ExistBlock("PLTISESP") .And. !Empty(cEspPe) 
			BD6->BD6_CODESP := cEspPe 		
		Else
			BD6->BD6_CODESP := &(cAlias + "->" + cAlias + "_CODESP")
		Endif		
		BD6->BD6_ESPEXE	:= BD6->BD6_CODESP
		BD6->BD6_ESPSOL	:= BD6->BD6_CODESP
		
		If BD6->(FieldPos('BD6_SLVPAD')) > 0
			BD6->BD6_SLVPAD := cSlvPad
		Endif
		
		BD6->BD6_CODPRO := cCodPro
		
		If BD6->(FieldPos('BD6_SLVPRO')) > 0
			BD6->BD6_SLVPRO := cSlvPro
		Endif
		
		If !Empty(cDesPro) .And. AllTrim(cCodPro) $ cCodMedGen + '/' + cCodMatGen + '/' + cCodTaxGen + '/' + cCodOpmGen + '/' + cCodProGen    
			BD6->BD6_DESPRO := UPPER(cDesPro)
		Else
			BD6->BD6_DESPRO := BR8->BR8_DESCRI
		Endif
		
		If BD6->(FieldPos('BD6_SLVDES')) > 0
			BD6->BD6_SLVDES := cSlvDes
		Endif

	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	   //Ё Dente e face quando e procedimento de consulta no odontologico
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	   if !Empty(cDente)
			B04->( DbSetOrder(1) )//B04_FILIAL+B04_CODIGO+B04_TIPO
	      if B04->(MsSeek(XFILIAL("B04")+cDente))
		   		BD6->BD6_DENREG := cDente
		      	BD6->BD6_DESREG := B04->B04_DESCRI
		   endIf

	   endIf

	   if !Empty(cFace)
			B09->( DbSetOrder(1) )//B09_FILIAL+B09_FADENT
			if B09->( msSeek(xFilial("B09")+cFace) )
			   BD6->BD6_FADENT := cFace
				BD6->BD6_FACDES := B09->B09_FACDES
			endIf
	   endIf

		BD6->BD6_NIVEL  := BR8->BR8_NIVEL
		BD6->BD6_QTDPRO := nQtd
		BD6->BD6_QTDAPR := nQtd
		BD6->BD6_VLRAPR := nVlrApr

		BD6->BD6_VLRGLO := nVlrGlo
		BD6->BD6_VLRPAG := nVlrPag
		BD6->BD6_VLRTPF := nVlrTpf

		If nVlrDif > 0
			BD6->BD6_VLRDEC := nVlrDif
		Endif
		
		If nVlrDif < 0
			BD6->BD6_VLRDEC := -(nVlrDif)
		Endif

		BD6->BD6_PERVIA := nPerVia
		BD6->BD6_VIA 	:= cCodVia

		If !Empty(BD6->BD6_VIA) .and. BD6->BD6_VIA >= "1"
        	 BD6->BD6_PROCCI := "1"
   		Endif
		If !Empty(dDtPro)
			BD6->BD6_DATPRO := dDtPro
		Endif
		If !Empty(cHorIni)
			BD6->BD6_HORPRO := cHorIni
		Endif
		If !Empty(cHorFim)
			BD6->BD6_HORFIM := cHorFim
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё usuario
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		BD6->BD6_OPEORI := BA1->BA1_OPEORI
		BD6->BD6_MATANT := BA1->BA1_MATANT
		BD6->BD6_CODPLA := BA3->BA3_CODPLA
		BD6->BD6_MODCOB := BA3->BA3_MODPAG
		BD6->BD6_TIPUSR := BA3->BA3_TIPOUS
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Complemento
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		BD6->BD6_INCAUT := '1'
		BD6->BD6_STATUS := "1"
		BD6->BD6_CHVNIV := ""
		BD6->BD6_NIVAUT := ""
		BD6->BD6_INTERC := '0'
		BD6->BD6_NRAOPE := cNumLib
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Monta strutura de dados do bd5 para espelhar no bd6
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		aCposPad := (cAlias)->( DbStruct() )

		For nForCpo := 1 To Len(aCposPad)
			cMacro := ( "BD6->BD6_" + Subs( aCposPad[nForCpo,1],5,10 ) )

			If Type(cMacro) <> "U" .And. !(AllTrim("BD6_" + Subs(aCposPad[nForCpo,1],5,10) ) $ "BD6_DATPRO,BD6_HORPRO,BD6_CNPJED,BD6_VLRAPR,BD6_VLRTPF,BD6_VLRPAG,BD6_VLRGLO,BD6_TPRDAE,BD6_QTDAPR,BD6_TIPUSR,BD6_RDAEDI,BD6_NOMEDI,BD6_TRDAED,BD6_RPEDI,BD6_ESPEDI,BD6_VLRMAN,BD6_VLRBPR,BD6_CODESP")

				cCampoOri := (cAlias)->&( cAlias + "_" + Subs( aCposPad[nForCpo,1],5,10) )
				&(cMacro) := cCampoOri
			EndIf
		Next
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Retorna tabela
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		aCodTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_DATPRO,;
							 BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,BD6->BD6_SUBESP,BD6->(BD6_CODLOC+BD6_LOCAL),;
							 BD6->BD6_DATPRO,"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA,"2","1")

		If aCodTab[1]
			BD6->BD6_CODTAB := aCodTab[3]
			BD6->BD6_ALIATB := aCodTab[4]
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Verifica se envia para conferencia
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		cCodGlo := ""
        If Ascan( aCriticas,{|x| x[3]+x[4]+x[5] == BD6->(BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO) } ) > 0
			cCodGlo := aCriticas[nI,1]
			cDesGlo := aCriticas[nI,2]
        Else
			For nI:=1 To Len(aCriticas)
				If Empty(aCriticas[nI,3])
					cCodGlo := aCriticas[nI,1]
					cDesGlo := aCriticas[nI,2]
					Exit
				EndIf
			Next
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Envia para conferencia
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		If !Empty(cCodGlo)
			BD6->BD6_ENVCON := "1"
			BD6->BD6_BLOPAG := "1"
			BD6->BD6_MOTBPG := cCodGlo
			BD6->BD6_DESBPG := cDesGlo
		Else
			BD6->BD6_BLOPAG := "0"
       EndIf

      	If !lImpXml .and. !lWeb .and. !lImpTxt
        	BD6->BD6_CONMUS := '0'//desconsidero a guia para tratamento de qtd x periodicidade
       Endif

  	 	BD6->BD6_INTERC := If(BA3->BA3_CODEMP==cGrpEmpInt,"1","0")
   	 	BD6->BD6_TIPINT := If(BA3->BA3_CODEMP==cGrpEmpInt,BT5->BT5_TIPOIN,"0")

	BD6->( MsUnLock() )

	cTipGui := &(cAlias+'->'+cAlias+"_TIPGUI")

	If cTipGui $ "01#02#04#06"
		cLibCer := &(cAlias+'->'+cAlias+"_NRLBOR")
	ElseIf cTipGui $ "03#05"
		cLibCer := &(cAlias+'->'+cAlias+"_GUIINT")
	Endif
	
	// Crio novas unidades
	PLSCriaUnd()
	
	//Cria a B43 caso for pacote
	If Len(aPacPro) > 0
		aChvPac := {	BD6->BD6_SEQUEN,;
							BD6->BD6_CODOPE,;
							BD6->BD6_CODLDP,;
							BD6->BD6_CODPEG,;
							BD6->BD6_NUMERO,;
							BD6->BD6_ORIMOV}
							
		For nPac := 1 to Len(aPacPro)
			B43->(Reclock("B43",.T.))
				B43->B43_SEQUEN := aChvPac[1]
				B43->B43_CODOPE := aChvPac[2]
				B43->B43_CODLDP := aChvPac[3]
				B43->B43_CODPEG := aChvPac[4]
				B43->B43_NUMERO := aChvPac[5]
				B43->B43_ORIMOV := aChvPac[6]
				B43->B43_DESPRO := Posicione("BR8",1,xFilial("BR8") + aPacPro[nPac][1] + aPacPro[nPac][2], "BR8_DESCRI")
				B43->B43_CODPAD := aPacPro[nPac][1]
				B43->B43_CODPRO := aPacPro[nPac][2]
				B43->B43_TIPO   := aPacPro[nPac][3]
				B43->B43_VALCH  := aPacPro[nPac][4]
				B43->B43_VALFIX := aPacPro[nPac][5]
				B43->B43_PRINCI := aPacPro[nPac][6]
				B43->B43_NIVPAC := aPacPro[nPac][10]
			B43->( MsUnLock() )
		Next 
	EndIf
	

	//Complemento do evento
	If lImpTxt
		PLSICOP(cTipGui,aBD7)
	Else
		PLS720IBD7('',BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
					BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",BD6->BD6_SEQUEN,;
					cOrimov,cTipGui,BD6->BD6_DATPRO,NIL,NIL,NIL,NIL,NIL,NIL,NIL,NIL,aPartic,aTipPart,lHonor,dDatAcat,,,aEspItXml)
	
		//Cria "UNL" (UNIDADE NAO LOCALIZADA) caso a mesma nao tenha sido criada acima
		BD7->(DbSetOrder(1))
	 	If !BD7->(MsSeek(xFilial('BD6')+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
			//BD7
			PCrB7Gen("UNL")
			
			//BD6
			BD6->(Reclock("BD6",.f.))
				BD6->BD6_ENVCON := "1"
				BD6->BD6_BLOPAG := "1"
				BD6->BD6_MOTBPG := '063'
				BD6->BD6_DESBPG := 'Bloqueio administrativo. Nao foi possivel compor as unidades deste evento'
			BD6->( MsUnLock() )

			//Carrega a composiГЦo do Evento
			aCompo := PLSCOMEVE(BD6->BD6_CODTAB,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODOPE,BD6->BD6_DATPRO)
			
			//Ajusta as especialidades caso for importacao XML
			If Len(aEspItXML) > 0
				PlGrvEspXML("BD7",aEspItXML,aCompo)
			EndIf
			
			aAdd(aUndBd7,"UNL")
		Else
			
			//Carrega a composiГЦo do Evento
			aCompo := PLSCOMEVE(BD6->BD6_CODTAB,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODOPE,BD6->BD6_DATPRO)
			
			nRecBD7 := BD7->(Recno())
			//Ajusta as especialidades caso for importacao XML
			If (Len(aEspItXML) > 0 .Or. Len(aUndBD7) == 0)
				PlGrvEspXML("BD7",aEspItXML,aCompo,,,aUndBD7)
			EndIf
			BD7->(DbGoTo(nRecBD7))
			  
			If PLSPOSGLO(BD6->BD6_CODOPE,__aCdCri099[1],__aCdCri099[2],cLOCALExec)
				aUnds := {}
				While !BD7->(Eof()) .and. 	xFilial('BD6') + BD6->(	BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN) == ;
														BD7->(BD7_FILIAL +			BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
			
					
					nRecBD7 := BD7->(Recno())
					nRecBD6	:= BD6->(Recno())
					
					//Retorna a consulta de duplicidade de pagamento
					cAli063 := GetNextAlias() 								//Nome do Alias
					PlRt063Qry(cAli063,cTipGui,nRecBD6,nRecBD7)	//Executa a consulta
					
					If !(cAli063)->(Eof())
						BD6->(DbGoTo((cAli063)->RECBD6))
						aadd(aUnds,BD7->BD7_CODUNM)
						
						BD7->(RecLock("BD7",.F.))
							BD7->BD7_BLOPAG := "1"
							BD7->BD7_MOTBLO := '063'
							BD7->BD7_DESBLO := 'Bloqueio administrativo. Composicao ja foi informada no protocolo: ' + BD6->BD6_CODPEG + ' na guia: ' + BD6->BD6_NUMERO
						BD7->(MsUnLock())
						
						BD6->(DbGoTo(nRecBD6))
					Endif
					
					//Finaliza a consulta
					IF Select(cAli063) > 0
						(cAli063)->(DbCloseArea())
					Endif
					
					BD7->(DbSkip())
				
				EndDo
					
				If Len(aUnds) > 0
					BD6->( Reclock("BD6",.F.) )
						BD6->BD6_ENVCON := "1"
						BD6->BD6_BLOPAG := "1"
						BD6->BD6_MOTBPG := '063'
						BD6->BD6_DESBPG := 'Bloqueio administrativo. Composicoes ja pagas em outras guias'
					BD6->( MsUnLock() )
				Endif
			
			EndIf

		Endif
	
		If alltrim(BD6->BD6_MATANT) == alltrim(cMatrAntGen) //E usuario generico, vou glosar manualmente p ir para conferencia...
			 PLSPOSGLO(PLSINTPAD(),__aCdCri091[1],__aCdCri091[2],cLocalExec,'1',cTipoGrv)
	         BD6->(RecLock("BD6",.F.))
	         BD6->BD6_BLOPAG := "1"
	         BD6->BD6_MOTBPG := __aCdCri091[1]
	         BD6->BD6_DESBPG := PLSBCTDESC()
	         BD6->BD6_ENVCON := "1"
	         BD6->(MsUnLock())
	         If BD7->(DbSeek(xFilial('BD6')+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
	   	   		While !BD7->(Eof()) .and. xFilial('BD6')+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN) == ;
										BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
	
					 BD7->(RecLock("BD7",.F.))
		        	 BD7->BD7_BLOPAG := BD6->BD6_BLOPAG
		        	 BD7->BD7_MOTBLO := BD6->BD6_MOTBPG
		        	 BD7->BD7_DESBLO := BD6->BD6_DESBPG
		         	 BD7->(MsUnLock())
					BD7->(DbSkip())
				Enddo
			Endif
		Endif
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Atualizo saldo de uma liberacao
		//| Aqui tem a seguinte regra... se um evento tem HM e neste BD6 que eu acabei
		//| de criar nao existe o HM, eu nao atualizo o saldo.. o saldo sempre eh abatido
		//| quando se faz o honorario medico, pois podem ter 3 bd6 referentes a um mesmo
		//| evento e eu so tenho que abater o saldo 1 vez... senao fica com saldo negativo
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		If Len(aUndBd7) > 0
	
			cUndHM := "HM,HMR,PPM,RCC,CIR"
			If Existblock('PLSUNHMS')
				cUndHM := ExecBlock( 'PLSUNHMS',.F.,.F.,{cUndHM} )
			Endif
	
			If aScan(aCompo,{|x| alltrim(x[1]) $ cUndHM }) > 0//verifica se tem honorario no evento
				For nForY := 1 to Len(aUndBd7)
					If alltrim(aUndBd7[nForY]) $ cUndHM // no evento que eu acabei de criar tem o honorario
						lAtuSaldo := .T.
						exit
					Endif
				Next
			Else
				lAtuSaldo := .T.
			Endif
	
			If !lAtuSaldo
				BD6->( Reclock("BD6",.F.) )
					BD6->BD6_CONMUS := '0'//se nao vou atualizar o saldo significa que essa guia nao conta para quantidade/periodicidade
				BD6->( MsUnLock() )
			Endif
	
			If lAtuSaldo .and. !empty(cLibCer)
				PLSAtuLib(cLibCer,'',BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_QTDPRO,aPartic,cTipGui$"05",cTipGui$"06")
			Endif
		Endif
	EndIf

	If Existblock('PLSIITE1')
		ExecBlock( 'PLSIITE1',.F.,.F.,{cSeqMov,cCodPad,cCodPro,cDesPro,nVlrApr,nQtd,aTpPar,cHorIni,cHorFim,dDtPro,cSlvPad,cSlvPro,cSlvDes} )
	Endif

Next
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Fim da Rotina
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддддбдддддддбддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠Ё Programa  Ё PLSICOP    Ё Autor Ё Totvs		        Ё Data Ё 24.04.2012Ё╠╠
╠╠цдддддддддддеддддддддддддадддддддаддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠Ё Descri┤└o Ё Composicao da guia BD7								             Ё╠╠
╠╠юдддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
static function PLSICOP(cTipoGuia,aCompo)
local nInd		:= 0
local cNoSeApli 	:= getNewPar("MV_PLSNAPL","O")

default aCompo := {}

BR8->(dbSetOrder(1))
BR8->(msSeek(xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO)))

BD7->(dbSetOrder(1)) //BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODUNM+BD7_NLANC

for nInd := 1 to len(aCompo)

	if BD7->( msSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)+aCompo[nInd,2]+aCompo[nInd,3]) )
		loop
	endif

	BD7->(recLock("BD7",.t.))
		BD7->BD7_FILIAL 	:= xFilial("BD7")
		BD7->BD7_CODOPE 	:= BD6->BD6_CODOPE
		BD7->BD7_CODLDP 	:= BD6->BD6_CODLDP
		BD7->BD7_CODPEG 	:= BD6->BD6_CODPEG
		BD7->BD7_NUMERO 	:= BD6->BD6_NUMERO
		BD7->BD7_SEQUEN 	:= BD6->BD6_SEQUEN
		BD7->BD7_CODPRO 	:= BD6->BD6_CODPRO
		BD7->BD7_CODPAD 	:= BD6->BD6_CODPAD
		BD7->BD7_LIBERA 	:= BD6->BD6_LIBERA
		BD7->BD7_CC     	:= BD6->BD6_CC
		BD7->BD7_NUMIMP 	:= BD6->BD6_NUMIMP
		BD7->BD7_TIPUSR 	:= BD6->BD6_TIPUSR
		BD7->BD7_PERHES 	:= BD6->BD6_PERHES
		BD7->BD7_LOTGUI 	:= BD6->BD6_LOTGUI
		BD7->BD7_NOMUSR 	:= BD6->BD6_NOMUSR
		BD7->BD7_INTERC 	:= BD6->BD6_INTERC
		BD7->BD7_SEQIMP 	:= BD6->BD6_SEQIMP
		BD7->BD7_ESPSOL 	:= BD6->BD6_ESPSOL
		BD7->BD7_TIPGUI 	:= BD6->BD6_TIPGUI
		BD7->BD7_CID		:= BD6->BD6_CID
		BD7->BD7_OPEUSR 	:= BD6->BD6_OPEUSR
		BD7->BD7_TIPREG 	:= BD6->BD6_TIPREG
		BD7->BD7_MATRIC 	:= BD6->BD6_MATRIC
		BD7->BD7_CODEMP 	:= BD6->BD6_CODEMP
		BD7->BD7_CONEMP 	:= BD6->BD6_CONEMP
		BD7->BD7_SUBCON 	:= BD6->BD6_SUBCON
		BD7->BD7_VERSUB 	:= BD6->BD6_VERSUB
		BD7->BD7_VERCON 	:= BD6->BD6_VERCON
		BD7->BD7_BLOPAG 	:= BD6->BD6_BLOPAG
		BD7->BD7_MOTBLO 	:= BD6->BD6_MOTBPG
		BD7->BD7_DESBLO 	:= BD6->BD6_DESBPG
		BD7->BD7_TPGRV  	:= BD6->BD6_TPGRV
		BD7->BD7_CODPLA 	:= BD6->BD6_CODPLA
		BD7->BD7_ANOPAG 	:= BD6->BD6_ANOPAG
		BD7->BD7_MESPAG 	:= BD6->BD6_MESPAG
		BD7->BD7_DATPRO 	:= BD6->BD6_DATPRO
		BD7->BD7_ORIMOV 	:= BD6->BD6_ORIMOV
		BD7->BD7_CODESP 	:= BD6->BD6_CODESP
		BD7->BD7_DESESP 	:= BAQ->(posicione("BAQ",1,xFilial("BAQ")+BD6->(BD6_OPERDA+BD6_CODESP),"BAQ_DESCRI"))
		BD7->BD7_MODCOB 	:= BA3->BA3_MODPAG
		BD7->BD7_CONMFT 	:= BR8->BR8_CONMFT
		BD7->BD7_DTDIG1 	:= BD6->BD6_DTDIG1
		BD7->BD7_LOCATE 	:= BD6->(BD6_CODLOC+BD6_LOCAL)
		BD7->BD7_LOCAL  	:= BD6->BD6_LOCAL
		BD7->BD7_CODLOC 	:= BD6->BD6_CODLOC
		BD7->BD7_FASE		:= BD6->BD6_FASE
		BD7->BD7_SITUAC 	:= BD6->BD6_SITUAC
		BD7->BD7_DESLOC 	:= BD1->(Posicione("BD1",1,xFilial("BD1")+BD6->(BD6_CODOPE+BD6_CODLOC),"BD1_DESLOC"))
		BD7->BD7_PROCCI 	:= if(BR8->BR8_TIPEVE $ "2,3","1","0")
		BD7->BD7_PROBD7 	:= "1"

		//Considera o BD6 posicionado!!!
		if findFunction("PLSCLAINS")
			BD7->BD7_CLAINS := PLSCLAINS()
	   endif

		BD7->BD7_CODTPA 	:= aCompo[nInd,1]
		BD7->BD7_CODUNM 	:= aCompo[nInd,2]
		BD7->BD7_NLANC  	:= iIf(alltrim(BD7->BD7_CODUNM) $ getNewPar("MV_PLSCAUX","AUX"),strZero(val(aCompo[nInd,3]),2),"")
		BD7->BD7_REFTDE 	:= aCompo[nInd,4]
		BD7->BD7_UNITDE 	:= aCompo[nInd,5]
		BD7->BD7_PERPRO 	:= aCompo[nInd,6]//percentual de provisionamento contabil
		BD7->BD7_SIGLA	:= aCompo[nInd,7]
		BD7->BD7_REGPRE	:= aCompo[nInd,8]
		BD7->BD7_ESTPRE	:= aCompo[nInd,9]
		BD7->BD7_NOMPRE	:= BB0->( Posicione("BB0",4,xFilial("BB0")+BD7->(BD7_ESTPRE+BD7_REGPRE+BD7_SIGLA),"BB0_NOME") )
		BD7->BD7_CDPFPR 	:= aCompo[nInd,10]
		BD7->BD7_CODRDA 	:= aCompo[nInd,11]
		BD7->BD7_NOMRDA 	:= aCompo[nInd,12]
		BD7->BD7_ESPEXE 	:= aCompo[nInd,13]
		BD7->BD7_VLRGLO	:= aCompo[nInd,14]
		BD7->BD7_VLRPAG	:= aCompo[nInd,15]
		BD7->BD7_VLRTPF	:= aCompo[nInd,16]
		BD7->BD7_VLRAPR	:= aCompo[nInd,17]

		if allTrim(BD7->BD7_CODTPA) <> cNoSeApli .and. (cTipoGuia $ '03,05' .or. BD6->BD6_LIBERA == '1')
			BD7->BD7_SALDO := BD6->BD6_QTDPRO
		endif

	BD7->(msUnLock())
next

return()
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддддбдддддддбддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠Ё Programa  Ё PLSICRI    Ё Autor Ё Totvs		        Ё Data Ё 24.04.2012 Ё╠╠
╠╠цдддддддддддеддддддддддддадддддддаддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠Ё Descri┤└o Ё Inclusao de critica								            Ё╠╠
╠╠юдддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function PLSICRI(aCriticas,cCodCri,cDescri,cSequen,cCodPad,cCodPro)

LOCAL aArea 		:= BCT->(getArea())
LOCAL lAtivo		:= .T.
LOCAL lUpdLoad		:= .T.
DEFAULT cSequen	:= ""
DEFAULT cCodPad := ""
DEFAULT cCodPro := ""

If BCT->(MSSeek(xFilial("BCT")+PlsIntPad()+cCodCri))
	If BCT->( Fieldpos("BCT_ATIVO"))>0
		If BCT->BCT_ATIVO="0"
			lAtivo:=.F. //Critica n/ao esta ativa
		Endif
	Endif

	If BCT->( Fieldpos("BCT_ENVCOX"))>0
		If BCT->BCT_ENVCOX="0"
			lUpdLoad:=.F. // Critica n/ao esta ativa UPLOAD
		Endif
	Endif

	If !lAtivo  .and.  !lUpdLoad
		Return // Critica n/ao esta ativa
	Endif

EndIf
RestArea(aArea)


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Se nao existe inclui
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If Ascan( aCriticas,{|x| x[1]+x[3]+x[4]+x[5] == cCodCri+cSequen+cCodPad+cCodPro } ) == 0
	AaDd( aCriticas,{cCodCri,cDescri,cSequen,cCodPad,cCodPro} )
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Fim da Rotina
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддддбдддддддбддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠Ё Programa  Ё PLSIPRF    Ё Autor Ё Totvs		        Ё Data Ё 24.04.2012 Ё╠╠
╠╠цдддддддддддеддддддддддддадддддддаддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠Ё Descri┤└o Ё Verifica se o profissional existe e cria		            Ё╠╠
╠╠юдддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function PLSIPRF(cOpeMov,cCodPSol)
local cEst	:= BA0->( Posicione("BA0",1, xFilial("BA0") + cOpeMov,"BA0_EST") )
local nRecBB0	:= 0
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Verifica se existe o profissional
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
if !empty( allTrim(cCodPSol) ) .and. len(cCodPSol)<=6
BB0->( DbSetOrder(1) )//BB0_FILIAL+BB0_CODIGO
elseIf !empty( allTrim(cCodPSol) ) .and. len(cCodPSol)>=6
	BB0->(dbSetOrder(4))//BB0_FILIAL+BB0_ESTADO+BB0_NUMCR+BB0_CODSIG+BB0_CODOPE
endIf
		 //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		 //Ё Cria profissional de saude
		 //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
if !BB0->(msSeek( xFilial("BB0")+cCodPSol ) )
         BB0->( RecLock("BB0",.T.) )
	         BB0->BB0_FILIAL := xFilial("BB0")
	         BB0->BB0_VINC   := "1"
	         BB0->BB0_CODIGO := BB0->(GetSx8Num("BB0","BB0_CODIGO"))
	         BB0->( ConfirmSx8() )
	         BB0->BB0_NOME   := "PROFISSIONAL PAD. OPER. " + cOpeMov
	         BB0->BB0_CODSIG := GETMV("MV_PLSIGLA")
	         BB0->BB0_NUMCR  := "OPE" + cOpeMov
	         BB0->BB0_ESTADO := cEst
	         BB0->BB0_UF     := cEst
	         BB0->BB0_CODOPE := cOpeMov
	         BB0->BB0_CODORI := cOpeMov
	         BB0->BB0_CGC    := ""
         BB0->( MsUnLock() )
	EndIf
	nRecBB0 := BB0->(Recno())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Fim da Funcao
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
Return nRecBB0
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSRETLDP  Ё Autor Ё Totvs			     Ё Data Ё 17.07.2008 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Retorna o local de digitacao									 Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
function PLSRETLDP(nLoc)
LOCAL cCodLdp := "0000"

do case
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё inclusao manual. nao esta sendo mais utilizado  "MV_PLSLDPAD"
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	case nLoc == 1
		cCodLdp := GETNewPar("MV_PLSLDPAD","0001")
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё importacao xml tiss. nao esta sendo mais utilizado  "MV_PLSXMLP"
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	case nLoc == 2
		cCodLdp := GetNewPar("MV_PLSXMLP","0002")
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё importacao txt - movimentacao
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	case nLoc == 3
		cCodLdp := GetNewPar("MV_PLSTXTP","0003")
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Local Generico
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	case nLoc == 9
		cCodLdp := "9999"
endCase
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Fim da rotina...
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд

return(cCodLdp)
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSDELMOV  Ё Autor Ё Totvs			     Ё Data Ё 17.07.2008 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Delete registro de movimento de um peg contas e atendimento	 Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
function PLSDELMOV(cChave,cFase,lTudoOk,cTpGuEx)
LOCAL lRet  := .f.
LOCAL lEntrou := .f.
LOCAL aArea := getArea()
Local cGuiInt := ''
Local cTpFat := ''
Local aUndBd7 := {}
Local nForY := 1    
Default cTpGuEx   := ""
Default lTudoOk   :=.T.
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ёdeleta bea,be2 e beg
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
BCI->(dbSetOrder(1))//BCI_FILIAL + BCI_CODOPE + BCI_CODLDP + BCI_CODPEG + BCI_FASE + BCI_SITUAC
if BCI->(msSeek(xFilial("BCI")+cChave)) .and. empty(BCI->BCI_PROCES)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ёatualiza status do peg
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	PLSM190Pro(,,,,,,,,,,,.f.,.t.,BCI->(Recno()))
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ёverifica se esta em digitacao
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	if BCI->BCI_FASE == cFase
		lRet := .t.
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ёbegin transaction
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		begin transaction

		BEA->(dbSetOrder(12))//BEA_FILIAL + BEA_OPEMOV + BEA_CODLDP + BEA_CODPEG + BEA_NUMGUI + BEA_ORIMOV
		if BEA->(msSeek(xFilial("BEA")+cChave))
			while BEA->(msSeek(xFilial("BEA")+cChave))
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				//Ёdeleta be2
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				BE2->(dbSetOrder(1))//BE2_FILIAL + BE2_OPEMOV + BE2_ANOAUT + BE2_MESAUT + BE2_NUMAUT + BE2_SEQUEN
				if BE2->(msSeek(xFilial("BE2")+BEA->(BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT)))
					while BE2->(msSeek(xFilial("BE2")+BEA->(BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT)))
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
						//Ёdeleta beg
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
						BEG->(dbSetOrder(1))//BEG_FILIAL + BEG_OPEMOV + BEG_ANOAUT + BEG_MESAUT + BEG_NUMAUT + BEG_SEQUEN
						if BEG->(msSeek(xFilial("BEG")+BE2->(BE2_OPEMOV + BE2_ANOAUT + BE2_MESAUT + BE2_NUMAUT)))
							while BEG->(msSeek(xFilial("BEG")+BE2->(BE2_OPEMOV + BE2_ANOAUT + BE2_MESAUT + BE2_NUMAUT)))
								BEG->( recLock("BEG",.f.) )
								BEG->(dbDelete())
								BEG->( msUnLock() )
							endDo
						endIf
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
						//Ёdeleta be2
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
						BE2->( recLock("BE2",.f.) )
						BE2->(dbDelete())
						BE2->( msUnLock() )
					endDo
				endIf
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				//Ёdeleta bea
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				BEA->( recLock("BEA",.f.) )
				BEA->(dbDelete())
				BEA->( msUnLock() )
			endDo
		endIf
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ёdeleta be4,bej e bel
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		BE4->(dbSetOrder(1))//BE4_FILIAL + BE4_CODOPE + BE4_CODLDP + BE4_CODPEG + BE4_NUMERO + BE4_SITUAC + BE4_FASE
		if BE4->(msSeek(xFilial("BE4")+cChave))
			cGuiInt := BE4->BE4_GUIINT
			while BE4->(msSeek(xFilial("BE4")+cChave))
				///зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				//Ёdeleta bej
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				BEJ->(dbSetOrder(1))//BEJ_FILIAL + BEJ_CODOPE + BEJ_ANOINT + BEJ_MESINT + BEJ_NUMINT + BEJ_SEQUEN
				if BEJ->(msSeek(xFilial("BEJ")+BE4->(BE4_CODOPE + BE4_ANOINT + BE4_MESINT + BE4_NUMINT)))
					while BEJ->(msSeek(xFilial("BEJ")+BE4->(BE4_CODOPE + BE4_ANOINT + BE4_MESINT + BE4_NUMINT)))
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
						//Ёdeleta bel
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
						BEL->(dbSetOrder(1))//BEL_FILIAL + BEL_CODOPE + BEL_ANOINT + BEL_MESINT + BEL_NUMINT + BEL_SEQUEN
						if BEL->(msSeek(xFilial("BEL")+BEJ->(BEJ_FILIAL + BEJ_CODOPE + BEJ_ANOINT + BEJ_MESINT + BEJ_NUMINT)))
							while BEL->(msSeek(xFilial("BEL")+BEJ->(BEJ_FILIAL + BEJ_CODOPE + BEJ_ANOINT + BEJ_MESINT + BEJ_NUMINT)))
								BEL->( recLock("BEL",.f.) )
								BEL->(dbDelete())
								BEL->( msUnLock() )
							endDo
						endIf
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
						//Ёdeleta bej
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
						BEJ->( recLock("BEJ",.f.) )
						BEJ->(dbDelete())
						BEJ->( msUnLock() )
					endDo
				endIf
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				//Ёdeleta bqv, bqz
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				BQV->(dbSetOrder(1))//BQV_FILIAL + BQV_CODOPE + BQV_ANOINT + BQV_MESINT + BQV_NUMINT + BQV_SEQUEN
				if BQV->(msSeek(xFilial("BQV")+BE4->(BE4_CODOPE + BE4_ANOINT + BE4_MESINT + BE4_NUMINT)))
					while BQV->(msSeek(xFilial("BQV")+BE4->(BE4_CODOPE + BE4_ANOINT + BE4_MESINT + BE4_NUMINT)))
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
						//Ёdeleta bqz
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
						BQZ->(dbSetOrder(1))//BQZ_FILIAL + BQZ_CODOPE + BQZ_ANOINT + BQZ_MESINT + BQZ_NUMINT + BQZ_SEQUEN
						if BQZ->(msSeek(xFilial("BQZ")+BQV->(BQV_CODOPE + BQV_ANOINT + BQV_MESINT + BQV_NUMINT + BQV_SEQUEN)))
							while BQZ->(msSeek(xFilial("BQZ")+BQV->(BQV_CODOPE + BQV_ANOINT + BQV_MESINT + BQV_NUMINT + BQV_SEQUEN)))
								BQZ->( recLock("BQZ",.f.) )
								BQZ->(dbDelete())
								BQZ->( msUnLock() )
							endDo
						endIf
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
						//Ёdeleta bqv
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
						BQV->( recLock("BQV",.f.) )
						BQV->(dbDelete())
						BQV->( msUnLock() )
					endDo
				endIf
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				//Ёdeleta be4
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				cTpFat := BE4->BE4_TIPFAT

				BE4->( recLock("BE4",.f.) )
				BE4->(dbDelete())
				BE4->( msUnLock() )
			endDo
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			//Ёlimpa as informacoes de alta na solicitacao da internacao
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			lExiste := .F.
			cSql := "SELECT * FROM "+RetSqlName("BE4")
			cSql += " WHERE BE4_FILIAL = '"+xFilial("BE4")+"' "
			cSql += " AND BE4_GUIINT = '"+cGuiInt+"' "
			cSql += " AND D_E_L_E_T_ <> '*' "
			PlsQuery(cSql,'TrbS1')
			If !TrbS1->(Eof())
				lExiste := .T.
			Endif
			TrbS1->(DbCloseArea())
			BE4->(dbSetOrder(1))//BE4_FILIAL + BE4_CODOPE + BE4_CODLDP + BE4_CODPEG + BE4_NUMERO + BE4_SITUAC + BE4_FASE
			if !EMPTY(cGuiInt) .AND. BE4->(msSeek(xFilial("BE4")+cGuiInt))
				BE4->(RecLock("BE4",.F.))
			    BE4->BE4_DTALTA := ctod('')
			    BE4->BE4_HRALTA := ""
		    	BE4->BE4_TIPFAT := ""

				If cTpFat == "T" .or. !lExiste//se estou excluindo uma guia de resumo cujo faturamento eh do tipo total eu limpo a data de internacao
										//ou se nao existe mais nenhuma guia de resumo para esta solicitacao
					BE4->BE4_DATPRO := CTOD('')
					BE4->BE4_HORPRO := ''
				Endif
				BE4->(MsUnLock())
			endIf
		endIf
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ёdeleta bd7
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		BD7->(dbSetOrder(1))//BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV + BD7_SEQUEN + BD7_CODUNM + BD7_NLANC
		if BD7->(msSeek(xFilial("BD7")+cChave))
			while BD7->(msSeek(xFilial("BD7")+cChave))

				If (nO:=aScan(aUndBd7,{|x| alltrim(x[1]) == alltrim(BD7->(BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO))  })) > 0
					aadd(aUndBd7[nO][2],BD7->BD7_CODUNM)
				Else
					aadd(aUndBd7,{BD7->(BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO),{BD7->BD7_CODUNM}})
				Endif
				BD7->( recLock("BD7",.f.) )
				BD7->(dbDelete())
				BD7->( msUnLock() )
			endDo
		endIf
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ёdeleta bd5
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		aRecBE2 := {}
		BD5->(dbSetOrder(1))//BD5_FILIAL + BD5_CODOPE + BD5_CODLDP + BD5_CODPEG + BD5_NUMERO + BD5_SITUAC + BD5_FASE + dtos(BD5_DATPRO) + BD5_OPERDA + BD5_CODRDA
		if BD5->(msSeek(xFilial("BD5")+cChave))
			while BD5->(msSeek(xFilial("BD5")+cChave))
				nRecBD5 := BD5->(Recno())
				nOrdBD5	:= BD5->(IndexOrd())
				If !Empty(BD5->BD5_NRLBOR) .and. BD5->BD5_TIPGUI $ "02"//ainda nao trato saldo para honorario individual, so SPSDAT - daher 23/04/2013
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Se e uma excluao de autorizacao baseada em uma liberacao refaz saldo     Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					BD6->(DbSetORder(1))
					if BD6->(msSeek(xFilial("BD6")+cChave+BD5->BD5_NUMERO))
						while !BD6->(Eof()) .and. xFilial("BD6")+cChave+BD5->BD5_NUMERO == BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)
							//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
							//Ё Atualizo saldo de uma liberacao
							//| Aqui tem a seguinte regra... se um evento tem HM e neste BD6 que eu acabei
							//| de criar nao existe o HM, eu nao atualizo o saldo.. o saldo sempre eh abatido
							//| quando se faz o honorario medico, pois podem ter 3 bd6 referentes a um mesmo
							//| evento e eu so tenho que abater o saldo 1 vez... senao fica com saldo negativo
							//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
							lAtuSaldo := .F.
							aCompo := PLSCOMEVE(BD6->BD6_CODTAB,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODOPE,BD6->BD6_DATPRO)
							If Len(aUndBd7) > 0

								nO := aScan(aUndBd7,{|x| alltrim(x[1]) == alltrim(BD6->(BD6_FILIAL + BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO))  })

								cUndHM := "HM,HMR,PPM,RCC,CIR"
								If Existblock('PLSUNHMS')
									cUndHM := ExecBlock( 'PLSUNHMS',.F.,.F.,{cUndHM} )
								Endif

								If aScan(aCompo,{|x| alltrim(x[1]) $ cUndHM }) > 0 .and. nO > 0//verifica se tem honorario no evento
									For nForY := 1 to Len(aUndBd7[nO][2])
										If alltrim(aUndBd7[nO][2][nForY]) $ cUndHM // no evento que eu acabei de criar tem o honorario
											lAtuSaldo := .T.
											exit
										Endif
									Next
								Else
									lAtuSaldo := .T.
								Endif

								If !lAtuSaldo
									BD6->(DbSkip())
									loop
								Endif
							Endif

							//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
							//Ё Seleciona todos os registros da execucao que esta sendo deletada
							//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
							cSQL := "SELECT BE2_SEQUEN, BE2_CODPAD, BE2_CODPRO, BE2_QTDPRO, BE2_SALDO, R_E_C_N_O_ FROM " + BE2->( RetSQLName("BE2") )
							cSQL += " WHERE BE2_FILIAL = '" + xFilial('BE2')				+"' "
							cSQL += " 	AND BE2_OPEMOV = '" + Subs(BD5->BD5_NRLBOR,1,4)		+"' "
							cSQL += " 	AND BE2_ANOAUT = '" + Subs(BD5->BD5_NRLBOR,5,4)		+"' "
							cSQL += " 	AND BE2_MESAUT = '" + Subs(BD5->BD5_NRLBOR,9,2)		+"' "
							cSQL += " 	AND BE2_NUMAUT = '" + Subs(BD5->BD5_NRLBOR,11,8)	+"' "
							cSQL += " 	AND BE2_CODPAD = '" + BD6->BD6_CODPAD				+"' "
							cSQL += " 	AND BE2_CODPRO = '" + BD6->BD6_CODPRO				+"' "
							cSQL += " 	AND BE2_STATUS = '1' AND BE2_LIBERA = '1' "
							cSQL += " 	AND D_E_L_E_T_ = ' '"
							//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
							//Ё Cria area de trabalho
							//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
							cSQL := ChangeQuery(cSQL)
							dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TrbBE2",.F.,.T.)
							//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
							//Ё While nos itens da execucao
							//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
							While !TrbBE2->( Eof() )
								//aqui eu garanto que um mesmo be2 nunca vai ser reprocessado
																						   //aqui eu garanto que se ele ainda tem saldo para abeter
								If aScan(aRecBE2,{|x| x == TrbBE2->R_E_C_N_O_}) <> 0 .and. TrbBE2->BE2_SALDO == 0
									TrbBE2->(DbSkip())
									loop
								Endif

								aadd(aRecBE2,TrbBE2->R_E_C_N_O_)
								//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
								//Ё Quantidade do procedimento na execucao
								//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
								nQtdPro := BD6->BD6_QTDPRO
								cSequen := TrbBE2->BE2_SEQUEN
								PLSATUSS( nil ,.F.,nil,nil,"1",.F.,BD5->BD5_NRLBOR + cSequen,6,nil,nil,1,nQtdPro )
								lEntrou := .T.

								TrbBE2->( DbSkip() )
							EndDo
							TrbBE2->( DbCloseArea() )
							//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
							//Ё CloseArea
							//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
							BD6->(DbSkip())
						Enddo
					Endif
					If PLSSALDO(BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_ORIMOV),BD5->BD5_NRLBOR)
						BEA->(dbSetOrder(1))
						If BEA->(msSeek(xFilial("BEA")+BD5->BD5_NRLBOR))
							PLSATUCS('1')
						Endif
					EndIf
				EndIf
				BD5->(DbGoTo(nRecBD5))
				BD5->(DbSetORder(nOrdBD5))

				BD5->( recLock("BD5",.f.) )
				BD5->(dbDelete())
				BD5->( msUnLock() )
			endDo
		endIf

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ёdeleta bd6
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		BD6->(dbSetOrder(1))//BD6_FILIAL + BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO + BD6_ORIMOV + BD6_SEQUEN + BD6_CODPAD + BD6_CODPRO
		if BD6->(msSeek(xFilial("BD6")+cChave))
			while BD6->(msSeek(xFilial("BD6")+cChave))
				BD6->( recLock("BD6",.f.) )
				BD6->(dbDelete())
				BD6->( msUnLock() )
			endDo
		endIf
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ёdeleta B43
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		B43->(dbSetOrder(1))//B43_FILIAL+B43_CODOPE+B43_CODLDP+B43_CODPEG+B43_NUMERO+B43_ORIMOV+B43_SEQUEN
		if B43->(msSeek(xFilial("B43")+cChave))
			while B43->(msSeek(xFilial("B43")+cChave))
				B43->( recLock("B43",.f.) )
				B43->(dbDelete())
				B43->( msUnLock() )
			endDo
		endif
		
		If lTudoOk 
			BCI->( recLock("BCI",.f.) )
			BCI->(dbDelete())
			BCI->( msUnLock() )
		EndIf
		
		If	!lTudoOk .And. PLSALIASEX("B0Y")
			If cTpGuEx $ "03"
				cCampo := "BE4_NUMERO"
			 Else
			 	cCampo := "BD5_NUMERO"
			Endif
			
		    DBSelectArea("B0Y")
		    B0Y->( DbSetOrder(1) )  //B0Y_FILIAL + B0Y_CAMPO + B0Y_CHAVE                                           
		    If B0Y->( MsSeek( xFilial("B0Y")+cCampo+cChave ) )
				B0Y->( recLock("B0Y",.F.) )
				B0Y->(dbDelete())
				B0Y->( msUnLock() )                           
			EndIf	
		EndIf
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ёend transaction
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		end transaction
	endIf
endIf

restArea(aArea)
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ёfim da rotina
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
return(lret)
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSATUPEG  Ё Autor Ё Totvs			     Ё Data Ё 17.07.2008 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Atualiza dados da peg										 Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
function PLSATUPEG(cOpeOri,cLdpOri,cPegOri,cGuiOri,cOpeDes,cLdpDes,cPegDes,cAliCab)
LOCAL aArea 	:= getArea()
LOCAL nI		:= 0
LOCAL cSql		:= ""
LOCAL cNumGuia	:= ""
LOCAL lErro		:= .f.
LOCAL lMudComp	:= .t.
LOCAL aAlias	:= {}
LOCAL aIndices  := {}
LOCAL nInd      := 0
DEFAULT cAliCab := ""
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ёalias tratados
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
aadd(aAlias,"BD5") ; aadd(aIndices,1)
aadd(aAlias,"BD7") ; aadd(aIndices,1)
aadd(aAlias,"BD6") ; aadd(aIndices,1)
aadd(aAlias,"BDX") ; aadd(aIndices,1)
aadd(aAlias,"BE2") ; aadd(aIndices,13)
aadd(aAlias,"BEA") ; aadd(aIndices,12)
aadd(aAlias,"BE4") ; aadd(aIndices,13)


If !Empty(cAliCab)
	cNumGuia := PLSA500NUM(cAliCab,cOpeDes,cLdpDes,cPegDes)
Endif

cAno:= BCI->BCI_ANO
cMes:= BCI->BCI_MES
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ёmonta update da bd7
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
for nI:=1 to len(aAlias)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ёalias
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	cAlias 	:= aAlias[nI]
	nInd    := aIndices[nI]
	lErro 	:= .f.
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ёverifica se o alias nЦo esta disponivel (exemplo nova funcionalidade que nЦo esta no ambiente do cliente)
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	If ! PLSALIASEX(cAlias)
	   Loop
	Endif
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Se nao tem registro para a chave ignora...
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	DbSelectArea(cAlias)
	DbSetorder(nInd)
	If ! DbSeek(xFilial(cAlias)+cOpeOri+cLdpOri+cPegOri)
	   Loop
	Endif
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ёselect
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	cSql := " SELECT R_E_C_N_O_ REC "
	cSql += "   FROM "+retSQLName(cAlias)
	cSql += "  WHERE "+cAlias+"_FILIAL = '"+xFilial(cAlias)+"' "
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ёverifica se e codope ou opemov
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	if (cAlias)->( fieldPos(cAlias+"_CODOPE") ) > 0
		cSql += "    AND "+cAlias+"_CODOPE = '"+cOpeOri+"' "
	elseIf (cAlias)->( fieldPos(cAlias+"_OPEMOV") ) > 0
		cSql += "    AND "+cAlias+"_OPEMOV = '"+cOpeOri+"' "
	else
		lErro := .t.
	endIf

	if (cAlias)->( fieldPos(cAlias+"_CODLDP") ) > 0
	   cSql += "    AND "+cAlias+"_CODLDP = '"+cLdpOri+"' "
	Endif

	if (cAlias)->( fieldPos(cAlias+"_CODPEG") ) > 0
	   cSql += "    AND "+cAlias+"_CODPEG = '"+cPegOri+"' "
	Endif
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ёverifica se e numero ou numgui
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	if (cAlias)->( fieldPos(cAlias+"_NUMERO") ) > 0
		cSql += "    AND "+cAlias+"_NUMERO = '"+cGuiOri+"' "
	elseIf (cAlias)->( fieldPos(cAlias+"_NUMGUI") ) > 0
		cSql += "    AND "+cAlias+"_NUMGUI = '"+cGuiOri+"' "
	else
		lErro := .t.
	endIf

	cSql += "    AND D_E_L_E_T_ = ' ' "

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ёse nao tem erro
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	if !lErro
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ёabre a area
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		PlsQuery(cSql,"PLSATUPEG")
		while !PLSATUPEG->(eof())
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			//Ёposiciona no registro
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
			(cAlias)->(dbGoTo(PLSATUPEG->REC))

			if !(cAlias)->(eof())

				(cAlias)->(recLock(cAlias,.f.))

					(cAlias)->&(cAlias+"_CODOPE") := cOpeDes
					(cAlias)->&(cAlias+"_CODLDP") := cLdpDes
					(cAlias)->&(cAlias+"_CODPEG") := cPegDes
					If ExistBLock("PLMDCPTR")
						lMudComp := ExecBlock("PLMDCPTR",.F.,.F.)
					Endif

					If lMudComp
						(cAlias)->&(cAlias+"_MESPAG") := cMes
						(cAlias)->&(cAlias+"_ANOPAG") := cAno
					Endif

					If !empty(cNumGuia)
						if (cAlias)->( fieldPos(cAlias+"_NUMERO") ) > 0
							(cAlias)->&(cAlias+"_NUMERO") := cNumGuia
						elseIf (cAlias)->( fieldPos(cAlias+"_NUMGUI") ) > 0
							(cAlias)->&(cAlias+"_NUMGUI") := cNumGuia
						endIf
                    endif
				(cAlias)->(msUnLock())

		    endIf
		    PLSATUPEG->(DbSkip())
        enddo
        PLSATUPEG->(DbCloseArea())
	endIf
next

restArea(aArea)
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ёfim da rotina
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
return(nil)


/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PCrB7Gen   Ё Autor Ё Totvs			     Ё Data Ё 28.01.2013 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё 																 Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
//esta funcao eh necessaria pois eventualmente eh necessario se criar um bd7 pois o cara pode mandar uma participacao tipo ANESTESISTA,
//que nao consta no procedimento, em uma GHI, dai a guia fica sem BD7
function PCrB7Gen(cCodUnm)
LOCAL cProBD7Ori := ""
LOCAL cCodEsp	 := ""
LOCAL cCodInt	 := PLSINTPAD()
BR8->(DbSetOrder(1))
BR8->(MsSeek(xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO)))
BAU->(DbSetOrder(1))
BAU->(MsSeek(xFilial("BAU")+BD6->BD6_CODRDA))

	BD7->(RecLock("BD7",.T.))
	BD7->BD7_FILIAL := xFilial("BD7")
	BD7->BD7_CODOPE := BD6->BD6_CODOPE
	BD7->BD7_CODLDP := BD6->BD6_CODLDP
	BD7->BD7_CODPEG := BD6->BD6_CODPEG
	BD7->BD7_NUMERO := BD6->BD6_NUMERO
	BD7->BD7_SEQUEN := BD6->BD6_SEQUEN
	BD7->BD7_CODUNM := cCodUnm
	BD7->BD7_CODPRO := BD6->BD6_CODPRO
	BD7->BD7_CODPAD := BD6->BD6_CODPAD
	BD7->BD7_LIBERA := BD6->BD6_LIBERA
	BD7->BD7_CC     := BD6->BD6_CC
	BD7->BD7_NUMIMP := BD6->BD6_NUMIMP
	BD7->BD7_NLANC  := ""
	BD7->BD7_ORIMOV := BD6->BD6_ORIMOV
	BD7->BD7_FASE   := BD6->BD6_FASE
	BD7->BD7_SITUAC := BD6->BD6_SITUAC
	BD7->BD7_MODCOB := BD6->BD6_MODCOB
	BD7->BD7_TIPUSR := BD6->BD6_TIPUSR

	BD7->BD7_LOTGUI := BD6->BD6_LOTGUI
	BD7->BD7_CLAINS := PLSCLAINS() //Considera o BD6 posicionado!!!
	BD7->BD7_NOMUSR := BD6->BD6_NOMUSR
	BD7->BD7_INTERC := BD6->BD6_INTERC
	BD7->BD7_SEQIMP := BD6->BD6_SEQIMP
	If Empty(BD7->BD7_PROBD7)
		cProBD7Ori      := "0"
		BD7->BD7_PROBD7 := "1"
	Else
		cProBD7Ori := BD7->BD7_PROBD7
	Endif
	BD7->BD7_TIPGUI := BD6->BD6_TIPGUI
	BD7->BD7_CID    := BD6->BD6_CID
	BD7->BD7_OPEUSR := BD6->BD6_OPEUSR
	BD7->BD7_CODESP := BD6->BD6_CODESP
	BD7->BD7_DESESP := BAQ->(Posicione("BAQ",1,xFilial("BAQ")+BD6->(BD6_OPERDA+BD6_CODESP),"BAQ_DESCRI"))
	BD7->BD7_TIPREG := BD6->BD6_TIPREG
	BD7->BD7_MATRIC := BD6->BD6_MATRIC
	BD7->BD7_CODEMP := BD6->BD6_CODEMP
	BD7->BD7_CONMFT := BR8->BR8_CONMFT
	BD7->BD7_PROCCI := If(BR8->BR8_TIPEVE$"2,3","1","0")
	BD7->BD7_CONEMP := BD6->BD6_CONEMP
	BD7->BD7_SUBCON := BD6->BD6_SUBCON
	BD7->BD7_VERSUB := BD6->BD6_VERSUB
	BD7->BD7_VERCON := BD6->BD6_VERCON
	BD7->BD7_FASE   := BD6->BD6_FASE
	BD7->BD7_SITUAC := BD6->BD6_SITUAC
	BD7->BD7_TPGRV  := BD6->BD6_TPGRV
	BD7->BD7_CODPLA := BD6->BD6_CODPLA
	BD7->BD7_ANOPAG := BD6->BD6_ANOPAG
	BD7->BD7_MESPAG := BD6->BD6_MESPAG
	BD7->BD7_DATPRO := BD6->BD6_DATPRO
	BD7->BD7_INTERC := BD6->BD6_INTERC
	BD7->BD7_MODCOB := BD6->BD6_MODCOB
	BD7->BD7_CONMFT := BR8->BR8_CONMFT

	BD7->BD7_CODRDA := BAU->BAU_CODIGO
	BD7->BD7_LOCATE := BD6->(BD6_CODLOC+BD6_LOCAL)
	BD7->BD7_CODLOC := BD6->BD6_CODLOC
	BD7->BD7_LOCAL  := BD6->BD6_LOCAL
	BD7->BD7_DATPRO := BD6->BD6_DATPRO
	BD7->BD7_DESLOC := BD1->(Posicione("BD1",1,xFilial("BD1")+BD6->(BD6_CODOPE+BD6_CODLOC+BD6_LOCAL),"BD1_DESLOC"))

	If cProBD7Ori <> "1"
		BD7->BD7_NOMRDA := BAU->BAU_NOME
	Endif

	If !Empty(BD6->BD6_CDPFRE)
		BD7->BD7_REGPRE := BD6->BD6_REGEXE
		BD7->BD7_SIGLA  := BD6->BD6_SIGEXE
		BD7->BD7_ESTPRE := BD6->BD6_ESTEXE
		BD7->BD7_NOMPRE := BR8->( Posicione("BB0",1,xFilial("BB0")+BD6->BD6_CDPFRE,"BB0_NOME") )
	EndIf
	BD7->BD7_CDPFPR := BD6->BD6_CDPFRE

	aRetEspec := PLSGTESPP(BD7->BD7_CODRDA)

	If Empty(BD6->BD6_CODESP)
		cCodEsp := aRetEspec[1]
	Else
		cCodEsp := BD6->BD6_CODESP
	EndIf

	BD7->BD7_CODESP := cCodEsp
	BD7->BD7_DESESP := BAQ->(Posicione("BAQ",1,xFilial("BAQ")+cCodInt+cCodEsp,"BAQ_DESCRI"))
	BD7->BD7_ESPSOL := BD6->BD6_ESPSOL 

	BD7->(MsUnLock())

Return

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё PlRetCidGeЁ Autor Ё Daher				 Ё Data Ё 03.07.05 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Retorna um codigo de cid Generico                          Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/

static function xRetCidGe()
LOCAL cCodCid := GetNewPar("MV_PLCDGEN","00000000")
BA9->(DbSetOrder(1))
If !BA9->(MsSeek(xFilial("BA9")+cCodCid))
	BA9->(RecLock("BA9",.T.))
	BA9->BA9_CODDOE := cCodCid
	BA9->BA9_DOENCA := "CID GENERICO PARA USO NO XML IMPORTACAO"
	BA9->BA9_ABREVI := "CID GENERICO"
	BA9->(MsUnlock())
endif
return cCodCid

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLBLD6D7   Ё Autor Ё Totvs			     Ё Data Ё 17.07.2008 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Bloqueio do bd6 e bd7										 Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function XPLBLD6D7(cChave,cCodCri,cDesCri)
LOCAL lBloq := .T.

If BD7->( IndexOrd() ) <> 1
	BD7->( DbSetOrder(1) ) //BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV + BD7_SEQUEN + BD7_CODUNM + BD7_NLANC
EndIf

If BD7->( MsSeek( xFilial("BD7")+cChave ) )

    While !BD7->( Eof() ) .And. xFilial("BD7")+cChave == BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)

        If AllTrim(BD7->BD7_CODTPA) <> ''
	        lBloq := .F.
	        Exit
        EndIf

        If lBloq
			BD7->( RecLock("BD7",.F.) )
				BD7->BD7_BLOPAG := "1"
				BD7->BD7_MOTBLO := cCodCri
				BD7->BD7_DESBLO := cDesCri
		    BD7->( MsUnLock() )
		EndIf

	BD7->( DbSkip() )
	EndDo

EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Bloqueio de pagamento e cobranca para itens nao encontrados				 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lBloq
	BD6->( RecLock("BD6",.F.) )
		BD6->BD6_BLOPAG := "1"
		BD6->BD6_MOTBPG := cCodCri
		BD6->BD6_DESBPG := cDesCri
		BD6->BD6_BLOCPA := "1"
		BD6->BD6_MOTBPF := cCodCri
		BD6->BD6_DESBPF := cDesCri
	BD6->( MsUnLock() )
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Log do procedimento bloqueado											 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PlsLogFil(Space(03)+"PROCEDIMENTO [ "+BD6->BD6_CODPAD+" - "+AllTrim(BD6->BD6_CODPRO)+" ] BLOQUEADO NA CONTA MEDICA" ,__PLSFLOGX)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return


/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PXMOVTISS  Ё Autor Ё Rogerio Tabosa	     Ё Data Ё 20.01.2014 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Atualiza os dados dos vetores de aDados e aItens do XMOV      Ё╠╠
╠╠Ё com os valores das terminologias TISS										    Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PXMOVTISS(aDados, aItens, aCpoTermo)
Local nI 			:= 0 // Variavel de contador
Local nJ 			:= 0 // Variavel de contador
Local nP 			:= 0 // Variavel de posiГЦo do array
Local cVarVinc	:= "" // Guardo valor retornado do vinculo
Local cSlvPad		:= "" // Guardo valor retornado do vinculo
//Array com os campos do XMOV e a tabela correspondente
Default aCpoTermo := {		{ "TIPSAI", "39", "BEA"},; //Tipo de Saida
							{ "TIPATE", "50", ""   },; //Tipo de atendimento
							{ "TIPFAT", "55", ""   },; //Tipo de faturamento
							{ "INDACI", "36", "BEA"},; //Indicador de acidente
							{ "CARSOL", "23", "BDR"   },; //Carater da solicitaГao//
							{ "TIPCON", "52", ""   },; //Tipo de consulta
							{ "AUNMED", "60", ""   },; //Unidade de medida
							{ "CODPAD", "87", "BR4"},; //Tabela padrao
							{ "CODPRO", "",   "BR8"},; //procedimento
							{ "TECUT" , "48", ""   },; //Tecnica utilizada
							{ "CODESP", "24", "BAQ"}}  //Tecnica utilizada
PRIVATE aErrVarVin := {.F., "", "", ""}
	
//PLSRETDAD( aDados,"IMPXML",.F. ) //PLSRETDAD(aItens[nFor],"SEQMOV") //cCodPad := PLSVARVINC('87', 'BR4', cCodPad)
// BUSCO OS CAMPOS NO ADADOS E ATUALIZO ELES COM PLSVARVINC
If Len(aCpoTermo) > 0
	For nI := 1 to Len(aCpoTermo)
		If (nP:= Ascan( aDados,{|x| x[1] == aCpoTermo[nI,1] } )) > 0 // Busco no aDados
			cVarVinc := PLSVARVINC(aCpoTermo[nI,2], IIf(!Empty(aCpoTermo[nI,3]),aCpoTermo[nI,3],"") , aDados[nP,2])
			If !Empty(cVarVinc)
				aDados[nP,2] := cVarVinc
			EndIf
		EndIf
	Next nI
EndIf
For nJ := 1 To Len(aItens)
	If Len(aCpoTermo) > 0
		For nI := 1 to Len(aCpoTermo)                               
			If (nP:= Ascan( aItens[nJ],{|x| x[1] == aCpoTermo[nI,1] } )) > 0 // Busco no aDados
				If aItens[nJ,nP,1] == "CODPAD"
					cSlvPad := PLSRETDAD( aItens[nJ],"CODPAD",.F. )
				Endif
				If aItens[nJ,nP,1] == "CODPRO"
					If Empty(cSlvPad)
						cSlvPad := PLSRETDAD( aItens[nJ],"CODPAD",.F. )
					EndIf
					cVarVinc := PLSVARVINC(cSlvPad, IIf(!Empty(aCpoTermo[nI,3]),aCpoTermo[nI,3],"") , aItens[nJ,nP,2])
					If PChkTabDup(@cSlvPad,cVarVinc,cSlvPad,.T.)
						PLSPUTDAD( aItens[nJ],"CODPAD",cSlvPad,.T. )
					Endif
					If !Empty(cVarVinc)
						aItens[nJ,nP,2] := cVarVinc
					EndIf
				Else
					cVarVinc := PLSVARVINC(aCpoTermo[nI,2], IIf(!Empty(aCpoTermo[nI,3]),aCpoTermo[nI,3],"") , aItens[nJ,nP,2])
					If !Empty(cVarVinc)
						aItens[nJ,nP,2] := cVarVinc
					EndIf
				EndIf
			EndIf
		Next nI
	EndIf
Next nJ


Return()


/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё VPerConPTU Ё Autor Ё Totvs			     Ё Data Ё 12.03.2014 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Verifica periodicidade para atendimento de intercambio Portal Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function VPerConPTU(aDados,aItens,aDadRDA,aDadUsr,aDadIte,aCriticas,aEventosNeg)
Local nFor      := 0
Local aRetFun   := {}
Local aTrb      := {}
Local cLibEsp   := "0"
Local cAuditoria:= "0"
Local lContinua := .F.
Local cMatrUsr  := PLSRETDAD(aDados,"USUARIO")
Local dData     := PLSRETDAD(aDados,"DATPRO")
Local cHora     := PLSRETDAD(aDados,"HORAPRO")
Local cCid      := PLSRETDAD(aDados,"CIDPRI","")
Local cCodPad	:= PLSRETDAD(aItens[1],"CODPAD")
Local cCodPro   := PLSRETDAD(aItens[1],"CODPRO")
Local cSeqMov   := PLSRETDAD(aItens[1],"SEQMOV")
Local nQtdSol   := PLSRETDAD(aItens[1],"QTD",0)
Local cOrigem   := PLSRETDAD( aDados,"ORIGEM","1" )
Local cNumImp   := PLSRETDAD( aDados,"NUMIMP","" )
Local nQtdAut   := PLSRETDAD(aItens[1],"QTDAUT",0)
Local cDescri	:= PLSRETDAD(aItens[1],"DESCRI","")
Local cSlvPad	:= PLSRETDAD(aItens[1],"SLVPAD","")
Local cSlvPro	:= PLSRETDAD(aItens[1],"SLVPRO","")

aRetFun := PLSTratPer(cMatrUsr,dData,cHora,cCodPad,cCodPro,nQtdSol,nil, nil,"1",aDadRDA,nil,;
		cCid,.T.,"1"/*cNivel*/,aDadUsr,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,cSeqMov ,nil)

lContinua := aRetFun[1]
aTrb 	  := aRetFun[2]

If !lContinua
	For nFor := 1 to len(aTrb)
		AaDd( aCriticas,{cSeqMov,aTrb[nFor,1],AllTrim(aTrb[nFor,2])+Iif(Len(aTrb[nFor])>=3 .And. !Empty(aTrb[nFor,3]),' ( '+aTrb[nFor,3]+' ) ',''),aTrb[nFor,6],aTrb[nFor,7],"",""} )
	Next
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Matriz																	 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	PLSDADITE(aDadIte,aItens[1],cOrigem,cLibEsp,cAuditoria,cNumImp,,dData,aDadRda)
	AaDd(aEventosNeg,{cSeqMov,cCodPad,cCodPro,nQtdSol,cDescri,nQtdAut,"","","",cSlvPad,cSlvPro})
EndIf

Return(lContinua)


/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё criMatPT17 Ё Autor Ё Totvs			     Ё Data Ё 28.05.2014 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Critica itens da solicitacao pois a matricula do usuario de   Ё╠╠
╠╠Ё          Ё intercambio nao tem 17 caracteres                             Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function criMatPT17(aDados,aItens,aDadRDA,aDadUsr,aDadIte,aCriticas,aEventosNeg,cLOCALExec)
LOCAL nFor := 0
LOCAL nX   := 0
LOCAL bRetErrPTU  := { |cNivCri,cChaveAut| {.F.,aCodCri,cNivCri,cChaveAut} }
LOCAL dData
LOCAL cHora
LOCAL cCid
LOCAL cCdTbPd
LOCAL cCodPro
LOCAL cSeqMov
LOCAL nQtdSolaCodCri
LOCAL cOrigem
LOCAL cNumImp
LOCAL nQtdAut
LOCAL cDescri
LOCAL aCodCri := {}
LOCAL aTrb    := {}
LOCAL cLibEsp   := "0"
LOCAL cAuditoria:= "0"

For nX := 1 to len(aItens)
	aCodCri   := {}
	dData     := PLSRETDAD(aDados,"DATPRO")
	cHora     := PLSRETDAD(aDados,"HORAPRO")
	cCid      := PLSRETDAD(aDados,"CIDPRI","")
	cCdTbPd   := PLSRETDAD(aItens[nX],"CODPAD")
	cCodPro   := PLSRETDAD(aItens[nX],"CODPRO")
	cSeqMov   := PLSRETDAD(aItens[nX],"SEQMOV")
	nQtdSol   := PLSRETDAD(aItens[nX],"QTD",0)
	cOrigem   := PLSRETDAD(aDados,"ORIGEM","1" )
	cNumImp   := PLSRETDAD(aDados,"NUMIMP","" )
	nQtdAut   := PLSRETDAD(aItens[nX],"QTDAUT",0)
	cDescri   := PLSRETDAD(aItens[nX],"DESCRI","")
    cSlvPad   := PLSRETDAD(aItens[nX],"SLVPAD","")
    cSlvPro   := PLSRETDAD(aItens[nX],"SLVPRO","")
	AaDd(aCodCri,{__aCdCri210[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Alias e caminho da critica												 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	PLSCOMPCRI(aCodCri,"BA1")

	aTrb := {}
	aTrb := (eval(bRetErrPTU,"BA1",cCdTbPd + cCodPro))
	aTrb := aTrb[2]

	For nFor := 1 to len(aTrb)
		AaDd( aCriticas,{cSeqMov,aTrb[nFor,1],AllTrim(aTrb[nFor,2])+Iif(Len(aTrb[nFor])>=3 .And. !Empty(aTrb[nFor,3]),' ( '+aTrb[nFor,3]+' ) ',''),aTrb[nFor,6],aTrb[nFor,7],"",""} )
	Next
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Matriz																	 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	PLSDADITE(aDadIte,aItens[nX],cOrigem,cLibEsp,cAuditoria,cNumImp,,dData,aDadRda)
	AaDd(aEventosNeg,{cSeqMov,cCdTbPd,cCodPro,nQtdSol,cDescri,nQtdAut,"","","",cSlvPad,cSlvPro})

Next

Return(.F.)
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё VBaixRisco Ё Autor Ё Totvs			     Ё Data Ё 19.08.2015 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Verifica se todos os eventos da guia sao de baixo risco       Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function VBaixRisco(aItens)
Local lRet     := .T.
Local nFor     := 0
Local aAreaBR8 := BR8->(GetArea()) 
Local cCodPad  := ""
Local cCodPro  := ""

BR8->(DbSetOrder(1))//BR8_FILIAL + BR8_CODPAD + BR8_CODPSA + BR8_ANASIN  
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se todos os itens sao de baixo risco 							 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nFor:=1 to len(aItens)     
	
	cCodPad  := PLSRETDAD(aItens[nFor],"CODPAD")+Space(TamSx3("BD6_CODPAD")[1] - Len(PLSRETDAD(aItens[nFor],"CODPAD")))
	cCodPro  := PLSRETDAD(aItens[nFor],"CODPRO")+Space(TamSx3("BD6_CODPRO")[1] - Len(PLSRETDAD(aItens[nFor],"CODPRO")))
	
	If !(BR8->(DbSeek(xFilial("BR8")+cCodPad+cCodPro)) .And. BR8->BR8_RISCO == "1")
		lRet := .F.
		Exit	
	EndIf
Next    
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se itens de baixo risco, gero o log no console PTU Online				 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lRet
	For nFor:=1 to len(aItens)     
		cCodPad  := PLSRETDAD(aItens[nFor],"CODPAD")+Space(TamSx3("BD6_CODPAD")[1] - Len(PLSRETDAD(aItens[nFor],"CODPAD")))
		cCodPro  := PLSRETDAD(aItens[nFor],"CODPRO")+Space(TamSx3("BD6_CODPRO")[1] - Len(PLSRETDAD(aItens[nFor],"CODPRO")))
		PlsPtuLog(cCodPad+"-"+Alltrim(cCodPro)+" -> Evento de Baixo Risco.")
	Next    
EndIf

RestArea(aAreaBR8)

Return lRet

/*/{Protheus.doc} PlGrvEspXML
Gravacao das especialidades de arquivos XML

@type Function
@author victor.silva
@since 12/04/2016
@version 1.0
/*/
Function PlGrvEspXML(cAlias,aEspXML,aCompo,_cEspExe,_cCodEsp,aUndBD7)
Local nI 			:= 1
Local nBkpPri 	:= 0
Local nBkpRec 	:= 0  
Local nPos			:= 0
Local nPosEsp 	:= 0
Local aPriori		:= {}
Local aEspUnic	:= {}

Default aCompo	:= {}
Default _cEspExe	:= ""
Default _cCodEsp	:= ""
Default aUndBD7		:= NIL

/*
	Estrutura do aEspXML definido no PLSA973
		[1] - Especialidade do Executante (Utilizada para estabelecer a prioridade)
		[2] - CBO do Executante
		[3] - Especialidade do Prestador (Utilizada para ajuste do campo BD6_CODESP)
		[4] - Codigo da unidade de medida (Posicionar na especialidade referente a unidade em edicao)
		
*/

Do Case
Case cAlias $ "BE4/BD5"

	//Para o cabecalho, eh utilizada a especialidade com maior ocorrencia na guia.
	For nI:= 1 to Len(aEspXML)
		nPos := aScan(aEspUnic,{|x| AllTrim(x[2]) == aEspXML[nI][1][3]})
		If nPos  == 0
			aAdd(aEspUnic,{1,aEspXML[nI][1][3]})
			If nBkpRec == 0
				nBkpRec := aEspUnic[Len(aEspUnic)][1]
				_cCodEsp:= aEspUnic[Len(aEspUnic)][2]
			ElseIf nBkpRec < aEspUnic[Len(aEspUnic)][1]
				nBkpRec := aEspUnic[Len(aEspUnic)][1]
				_cCodEsp:= aEspUnic[Len(aEspUnic)][2]
			EndIf
		Else
			aEspUnic[nPos][1]++
			If nBkpRec < aEspUnic[nPos][1]
				nBkpRec := aEspUnic[nPos][1]
				_cCodEsp:= aEspUnic[nPos][2]
			EndIf
		EndIf
	Next
	
	(cAlias)->&(cAlias+"_CODESP") := _cCodEsp 
	
	Return

Case cAlias == "BD6"

	BD6->(RecLock("BD6",.F.))
		BD6->BD6_ESPEXE := _cEspExe
		BD6->BD6_CODESP := _cCodEsp
	BD6->(MsUnLock())
	
	Return

Case cAlias == "BD7"
	/*
		Estrutura do aPriori
			[1] - Unidade do procedimento
			[2] - Prioridade da Unidade segundo cadastro da tabela BD3
	*/
	For nI := 1 to Len(aCompo)
		aAdd(aPriori,{Val(aCompo[nI][2]),aCompo[nI][1]})
	Next
	
	//Estabelecendo a prioridade da especialidade que vai para o campo BD6_ESPEXE com base na composicao do item.
	While !BD7->(Eof()) .And. 	xFilial('BD6')+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN) == ;
											BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
	
		//Se o array com a especialidade dos membros esta vazio,
		//devo apenas salvar as composicoes para atualizar o controle de saldo
		If Len(aEspXML) == 0 .And. aUndBd7 <> NIL  
			aAdd(aUndBd7,BD7->BD7_CODUNM)
			BD7->(DbSkip())
			Loop
		EndIf
		
		//Localiza a especialidade da Composicao em edicao
		nPosEsp	:= aScan(aEspXML,{|x| Len(x) >= 4 .And. AllTrim(x[4]) == AllTrim(BD7->BD7_CODTPA)})
		
		//Atualiza a especialidade do Prestador
		If nPosEsp > 0
			BD7->(RecLock("BD7",.F.))
			BD7->BD7_ESPEXE := aEspXML[nPosEsp][1]
			BD7->BD7_CODESP := aEspXML[nPosEsp][3]
			BD7->(MsUnLock())
		ElseIf Len(aEspXML) >= 0
			BD7->(RecLock("BD7",.F.))
			BD7->BD7_ESPEXE := aEspXML[Len(aEspXML)][1]
			BD7->BD7_CODESP := aEspXML[Len(aEspXML)][3]
			BD7->(MsUnLock())
		EndIf
		
		//Se for UNL nao precisa buscar a prioridade
		If AllTrim(BD7->BD7_CODUNM) == "UNL"
			_cEspExe := aEspXML[1][1]
			_cCodEsp := aEspXML[1][3]
		Else
			//Verifica qual a posicao da Unidade atual no array de prioridades
			nPosPri := aScan(aPriori,{|x| AllTrim(x[2]) == AllTrim(BD7->BD7_CODUNM)})
			
			If nPosPri > 0 .And. nPosEsp > 0
				
				//Se estiver vazia, armazena a primeira
				If Empty(_cCodEsp)
					_cEspExe 	:= aEspXML[nPosEsp][1]
					_cCodEsp 	:= aEspXML[nPosEsp][3]
					nBkpPri 	:= aPriori[nPosPri][1]
				//Se ja estiver preenchida, verifica se a prioridade anterior eh menor do que a atual
				ElseIf nBkpPri > aPriori[nPosPri][1]
					_cEspExe 	:= aEspXML[nPosEsp][1]
					_cCodEsp 	:= aEspXML[nPosEsp][3]
					nBkpPri 	:= aPriori[nPosPri][1]
				EndIf
			EndIf
		EndIf
		
		If aUndBd7 <> NIL
			aAdd(aUndBd7,BD7->BD7_CODUNM)
		EndIf
		BD7->(DbSkip())
		
	EndDo
	
	//Chamada recursiva para atualizacao das especialidades da BD6
	If Len(aEspXML) > 0
		PlGrvEspXML("BD6",aEspXML,aCompo,_cEspExe,_cCodEsp)
	EndIf

	Return

EndCase

Return


/*/{Protheus.doc} PlAtuSald
FunГЦo para atualizar o saldo do procedimento solicitado.

@type Function
@author caio.maciente
@since 24/11/2016
@version 1.0
/*/
Function PlAtuSald(aRetLib,aItens,aAutItens,aItensLOri,lAprovLib,nRecBEALIB,cGuiaOri)
Local nFor,nI 	:= 0

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Ajusta os niveis na matriz item												Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For nFor := 1 To Len(aItens)
		cSeqMov := PLSRETDAD(aItens[nFor],"SEQMOV")
		cCodPad := PLSRETDAD(aItens[nFor],"CODPAD")
		cCodPro := PLSRETDAD(aItens[nFor],"CODPRO")
		cDente  := PLSRETDAD(aItens[nFor],"DENTE","")
		cFace   := PLSRETDAD(aItens[nFor],"FACE","")
		If ( nPos := Ascan( aRetLib[4],{|x| x[2]+x[3]+x[4]+x[24]+x[25] == cSeqMov+cCodPad+cCodPro+cDente+cFace } ) ) > 0
			PLSPUTDAD(aItens[nFor],"NIVAUT",aRetLib[4,nPos,15],.T.)
			PLSPUTDAD(aItens[nFor],"NIVCRI",aRetLib[4,nPos,16],.T.)
			PLSPUTDAD(aItens[nFor],"CHVNIV",aRetLib[4,nPos,17],.T.)
		EndIf
	Next
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Se for liberacao														    Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For nFor := 1 To Len(aAutItens)
		cSeqMov   := aAutItens[nFor,1]
		cCodPad   := aAutItens[nFor,2]
		cCodPro   := aAutItens[nFor,3]
		nQtdSol   := aAutItens[nFor,4]
		nQtdAut   := aAutItens[nFor,9]
		cDente    := aAutItens[nFor,15]
		cFace     := aAutItens[nFor,16]
		cStProc   := aAutItens[nFor,17]
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Verifica se o procedimento foi encontrado e se e permitido para o executanteЁ
					//Ё So e possivel a verificacao da sequancia quando o array de itens nao foi al-Ё
					//Ё rado no portal.                                                             Ё
					//Ё Caso seja necessario a verificacao da sequencia qdo o procedimento e exclui-Ё
					//Ё sera necessario alteracao no java script que faz a exclusao no portal.      Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If Len(aRetLib[4]) ==  Len(aAutItens) .and. Len(aAutItens) != 1
			nPos := Ascan( aRetLib[4],{|x| x[2]+x[3]+x[4]+x[24]+x[25] == cSeqMov+cCodPad+cCodPro+cDente+cFace } )
		Else
			nPos := Ascan( aRetLib[4],{|x| x[3]+x[4]+x[24]+x[25] == cCodPad+cCodPro+cDente+cFace } )
		EndIf

		If nPos > 0 .And. aRetLib[4,nPos,10] == "1"
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Se for um procedimento de solicitacao de internacao							Ё
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If aRetLib[4,nPos,13] > 0 .And. Empty(aRetLib[4,nPos,11])

				AaDd(aItensLOri,{cSeqMov,cCodPad,cCodPro,0,cDente,cFace})
							//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
							//Ё Comun a todos os casos
							//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				nLastPos			:= Len(aItensLOri)

				aAutItens[nFor,7] 	:= aRetLib[4,nPos,12] //Recno
				aAutItens[nFor,8]	:= .T.	//Se a quantidade for maior que a solicitada
				lAprovLib         	:= .T.
				nRecBEALIB        	:= aRetLib[7]
				cGuiaOri          	:= aRetLib[8]
							//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Verificando o saldo															Ё
							//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If nQtdSol > aRetLib[4,nPos,13]
					aAutItens[nFor,5] := 0
					aAutItens[nFor,6] := .T. 		//Item nao sera excluido da liberacao original

					If aRetLib[4,nPos,13] == 0
						aAutItens[nFor,10] := .T. 	//Para controlar se o item ja foi executado anteriormente
					EndIf
				Else
								//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Quantidade e a mesma														Ё
								//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If nQtdSol == aRetLib[4,nPos,13]
						aAutItens[nFor,5] := 0 		//nao existe mais saldo na liberacao original
						aAutItens[nFor,6] := .T. 	//Item sera retirado da liberacao original

						aItensLOri[nLastPos,4] 	:= 0
					Else
						aAutItens[nFor,5] 		:= aRetLib[4,nPos,13] - nQtdSol 	//Saldo que ficou na liberacao original
						aAutItens[nFor,6] 		:= .F. 									//Item nao sera excluido da liberacao original

						aItensLOri[nLastPos,4] 	:= aRetLib[4,nPos,13] - nQtdSol 	//Saldo que ficou na liberacao original
					Endif
				EndIf
			Else
				lAprovLib			:= .T.
				aAutItens[nFor,10]	:= .T. 	//Para controlar se o item ja foi executado anteriormente
				nRecBEALIB          := aRetLib[7]
				cGuiaOri            := aRetLib[8]
			EndIf
		Else
			lAprovLib 	:= .T.
			nRecBEALIB	:= aRetLib[7]
			cGuiaOri  	:= aRetLib[8]

			If nPos <> 0 .And. Len(aRetLib[4,nPos,14]) >= 2
				For nI:=1 To Len(aRetLib[4,nPos,14,2])
					If !Empty(aRetLib[4,nPos,14,2,nI,1])
						AaDd(aRetExe,{aRetLib[4,nPos,14,2,nI,1],aRetLib[4,nPos,14,2,nI,2]+Iif(Len(aRetLib[4,nPos,14,2,nI])>=3 .And. !Empty(aRetLib[4,nPos,14,2,nI,3]),' ( '+aRetLib[4,nPos,14,2,nI,3]+' ) ',''),aRetLib[4,nPos,14,2,nI,6],aRetLib[4,nPos,14,2,nI,7] } )
					EndIf
				Next
				aAutItens[nFor,12]	:= .T. 	//Se o item pode ser executado pelo executante
			Else
				aAutItens[nFor,11]	:= .T. 	//Para controlar se o item existe na liberacao
			EndIf
		EndIf
	Next

		
Return


/*/{Protheus.doc} PLSDELMOVZ
Deleta o registro de movimento de PEGs e ajusta eventuais efeitos no atendimento.
FunГЦo feita com base na PLSDELMOV, mas para uso na importaГЦo XML.
Downgrade para funcioanmento na VersЦo 11, para maior fluidez.
@type function
@author Oscar Zanin
@since 07/2017
@version 1.0
/*/
Function PLSDELMOVZ(cChave,cFase,lTudoOk,cTpGuEx)
	LOCAL lRet  := .f.
	LOCAL lEntrou := .f.
	LOCAL aArea := getArea()
	Local cGuiInt := ''
	Local cTpFat := ''
	Local aUndBd7 := {}
	Local nForY := 1
	Local cSqlUPDBE4 := ""
	Local cSqlUPDB43 := ""
	Local cSqlUPDBD6 := ""
	Local cSqlUPDBD5 := ""
	Local cSqlUPDBD7 := ""
	Local aDadBE4		:= {}
	Local nI	:= 1
	
	Default cTpGuEx   := ""
	Default lTudoOk   :=	.T.

	BCI->(dbSetOrder(1))//BCI_FILIAL + BCI_CODOPE + BCI_CODLDP + BCI_CODPEG + BCI_FASE + BCI_SITUAC
	if BCI->(msSeek(xFilial("BCI")+cChave)) .and. empty(BCI->BCI_PROCES)
	//atualiza status do peg
		PLSM190Pro(,,,,,,,,,,,.f.,.t.,BCI->(Recno()))
	//verifica se esta em digitacao
		if BCI->BCI_FASE == cFase
			lRet := .t.

			BD7->(dbSetOrder(1))//BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV + BD7_SEQUEN + BD7_CODUNM + BD7_NLANC
			if BD7->(msSeek(xFilial("BD7")+cChave))
				while !(BD7->(EoF())) .AND. BD7->(BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG) == xFilial("BD7")+cChave//BD7->(msSeek(xFilial("BD7")+cChave))

					If (nO:=aScan(aUndBd7,{|x| alltrim(x[1]) == alltrim(BD7->(BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO))  })) > 0
						aadd(aUndBd7[nO][2],BD7->BD7_CODUNM)
					Else
						aadd(aUndBd7,{BD7->(BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO),{BD7->BD7_CODUNM}})
					Endif
					
					BD7->(DbSkip())
				endDo
			endIf

			BE4->(dbSetOrder(1))//BE4_FILIAL + BE4_CODOPE + BE4_CODLDP + BE4_CODPEG + BE4_NUMERO + BE4_SITUAC + BE4_FASE
			if BE4->(msSeek(xFilial("BE4")+cChave))
				//cGuiInt := BE4->BE4_GUIINT
				while !(BE4->(Eof())) .AND. BE4->(BE4_FILIAL + BE4_CODOPE + BE4_CODLDP + BE4_CODPEG) == xFilial("BE4")+cChave//BE4->(msSeek(xFilial("BE4")+cChave))
					cGuiInt := BE4->BE4_GUIINT
					cTpFat := BE4->BE4_TIPFAT
					Aadd(aDadBE4, {cGuiInt, cTpFat})

					BE4->(DbSkip())
				EndDo
				//BE4
				cSqlUPDBE4 := " UPDATE " + RetSqlName("BE4") + " SET "
				cSqlUPDBE4 += " D_E_L_E_T_ = '*', R_E_C_D_E_L_ = R_E_C_N_O_ "
				cSqlUPDBE4 += " Where "
				cSqlUPDBE4 += " BE4_FILIAL = '" + xFilial("BE4") + "' AND "
				cSqlUPDBE4 += " BE4_CODOPE = '" + SubStr(cChave, 1, 4) + "' AND "
				cSqlUPDBE4 += " BE4_CODLDP = '" + SubStr(cChave, 5, 4) + "' AND "
				cSqlUPDBE4 += " BE4_CODPEG = '" + SubStr(cChave, 9, 8) + "' AND "
				cSqlUPDBE4 += " D_E_L_E_T_ = ' '  "
			endIf

			//B43
			cSqlUPDB43 := " UPDATE " + RetSqlName("B43") + " SET "
			cSqlUPDB43 += " D_E_L_E_T_ = '*', R_E_C_D_E_L_ = R_E_C_N_O_ "
			cSqlUPDB43 += " Where "
			cSqlUPDB43 += " B43_FILIAL = '" + xfilial("B43") + "' AND "
			cSqlUPDB43 += " B43_CODOPE = '" + SubStr(cChave, 1, 4) + "' AND "
			cSqlUPDB43 += " B43_CODLDP = '" + SubStr(cChave, 5, 4) + "' AND "
			cSqlUPDB43 += " B43_CODPEG = '" + SubStr(cChave, 9, 8) + "' AND "
			cSqlUPDB43 += " D_E_L_E_T_ = ' '  "
			
			//BD7
			cSqlUPDBD7 := " UPDATE " + RetSqlName("BD7") + " SET "
			cSqlUPDBD7 += " D_E_L_E_T_ = '*', R_E_C_D_E_L_ = R_E_C_N_O_ "
			cSqlUPDBD7 += " Where "
			cSqlUPDBD7 += " BD7_FILIAL = '" + xFilial("BD7") + "' AND "
			cSqlUPDBD7 += " BD7_CODOPE = '" + SubStr(cChave, 1, 4) + "' AND "
			cSqlUPDBD7 += " BD7_CODLDP = '" + SubStr(cChave, 5, 4) + "' AND "
			cSqlUPDBD7 += " BD7_CODPEG = '" + SubStr(cChave, 9, 8) + "' AND "		
			cSqlUPDBD7 += " D_E_L_E_T_ = ' '  "
			
			//BD6
			cSqlUPDBD6 := " UPDATE " + RetSqlName("BD6") + " SET "
			cSqlUPDBD6 += " D_E_L_E_T_ = '*', R_E_C_D_E_L_ = R_E_C_N_O_ "
			cSqlUPDBD6 += " Where "
			cSqlUPDBD6 += " BD6_FILIAL = '" + xFilial("BD6") + "' AND "
			cSqlUPDBD6 += " BD6_CODOPE = '" + SubStr(cChave, 1, 4) + "' AND "
			cSqlUPDBD6 += " BD6_CODLDP = '" + SubStr(cChave, 5, 4) + "' AND "
			cSqlUPDBD6 += " BD6_CODPEG = '" + SubStr(cChave, 9, 8) + "' AND "
			cSqlUPDBD6 += " D_E_L_E_T_ = ' '  "
		
			begin transaction

				For nI := 1 To Len(aDadBE4)
				//limpa as informacoes de alta na solicitacao da internacao
					lExiste := .F.
					cSql := "SELECT * FROM "+RetSqlName("BE4")
					cSql += " WHERE BE4_FILIAL = '"+xFilial("BE4")+"' "
					cSql += " AND BE4_GUIINT = '"+aDadBE4[nI][1]+"' "
					cSql += " AND D_E_L_E_T_ <> '*' "
					PlsQuery(cSql,'TrbS1')
					If !TrbS1->(Eof())
						lExiste := .T.
					Endif
					TrbS1->(DbCloseArea())

					if !EMPTY(cGuiInt) .AND. BE4->(msSeek(xFilial("BE4")+aDadBE4[nI][1]))
						BE4->(RecLock("BE4",.F.))
							BE4->BE4_DTALTA := ctod('')
							BE4->BE4_HRALTA := ""
							BE4->BE4_TIPFAT := ""
	
							If aDadBE4[nI][2] == "T" .or. !lExiste//se estou excluindo uma guia de resumo cujo faturamento eh do tipo total eu limpo a data de internacao
											//ou se nao existe mais nenhuma guia de resumo para esta solicitacao
								BE4->BE4_DATPRO := CTOD('')
								BE4->BE4_HORPRO := ''
							Endif
						BE4->(MsUnLock())
					endIf
				Next

		//deleta bd5
				aRecBE2 := {}
				BD5->(dbSetOrder(1))//BD5_FILIAL + BD5_CODOPE + BD5_CODLDP + BD5_CODPEG + BD5_NUMERO + BD5_SITUAC + BD5_FASE + dtos(BD5_DATPRO) + BD5_OPERDA + BD5_CODRDA
				if BD5->(msSeek(xFilial("BD5")+cChave))
					while BD5->(msSeek(xFilial("BD5")+cChave))
						nRecBD5 := BD5->(Recno())
						nOrdBD5	:= BD5->(IndexOrd())
						If !Empty(BD5->BD5_NRLBOR) .and. BD5->BD5_TIPGUI $ "02"//ainda nao trato saldo para honorario individual, so SPSDAT - daher 23/04/2013
					// Se e uma excluao de autorizacao baseada em uma liberacao refaz saldo
							BD6->(DbSetORder(1))
							if BD6->(msSeek(xFilial("BD6")+cChave+BD5->BD5_NUMERO))
								while !BD6->(Eof()) .and. xFilial("BD6")+cChave+BD5->BD5_NUMERO == BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)
							// Atualizo saldo de uma liberacao
							// Aqui tem a seguinte regra se um evento tem HM e neste BD6 que eu acabei
							// de criar nao existe o HM, eu nao atualizo o saldo.. o saldo sempre eh abatido
							// quando se faz o honorario medico, pois podem ter 3 bd6 referentes a um mesmo
							// evento e eu so tenho que abater o saldo 1 vez senao fica com saldo negativo
									lAtuSaldo := .F.
									aCompo := PLSCOMEVE(BD6->BD6_CODTAB,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODOPE,BD6->BD6_DATPRO)
									If Len(aUndBd7) > 0

										nO := aScan(aUndBd7,{|x| alltrim(x[1]) == alltrim(BD6->(BD6_FILIAL + BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO))  })

										cUndHM := "HM,HMR,PPM,RCC,CIR"
										If Existblock('PLSUNHMS')
											cUndHM := ExecBlock( 'PLSUNHMS',.F.,.F.,{cUndHM} )
										Endif

										If aScan(aCompo,{|x| alltrim(x[1]) $ cUndHM }) > 0 .and. nO > 0//verifica se tem honorario na composiГЦo do evento
											For nForY := 1 to Len(aUndBd7[nO][2])
												If alltrim(aUndBd7[nO][2][nForY]) $ cUndHM // no evento que eu estou excluindo, tem nonorАrio?
													lAtuSaldo := .T.
													exit
												Endif
											Next
										Else
											lAtuSaldo := .T.
										Endif

										If !lAtuSaldo
											BD6->(DbSkip())
											loop
										Endif
									Endif

							// Seleciona todos os registros da execucao que esta sendo deletada
									cSQL := "SELECT BE2_SEQUEN, BE2_CODPAD, BE2_CODPRO, BE2_QTDPRO, BE2_SALDO, R_E_C_N_O_ FROM " + BE2->( RetSQLName("BE2") )
									cSQL += " WHERE BE2_FILIAL = '" + xFilial('BE2')				+"' "
									cSQL += " 	AND BE2_OPEMOV = '" + Subs(BD5->BD5_NRLBOR,1,4)		+"' "
									cSQL += " 	AND BE2_ANOAUT = '" + Subs(BD5->BD5_NRLBOR,5,4)		+"' "
									cSQL += " 	AND BE2_MESAUT = '" + Subs(BD5->BD5_NRLBOR,9,2)		+"' "
									cSQL += " 	AND BE2_NUMAUT = '" + Subs(BD5->BD5_NRLBOR,11,8)	+"' "
									cSQL += " 	AND BE2_CODPAD = '" + BD6->BD6_CODPAD				+"' "
									cSQL += " 	AND BE2_CODPRO = '" + BD6->BD6_CODPRO				+"' "
									cSQL += " 	AND BE2_STATUS = '1' AND BE2_LIBERA = '1' "
									cSQL += " 	AND D_E_L_E_T_ = ' '"
							// Cria area de trabalho
									cSQL := ChangeQuery(cSQL)
									dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TrbBE2",.F.,.T.)
							// While nos itens da execucao
									While !TrbBE2->( Eof() )
								//aqui eu garanto que um mesmo be2 nunca vai ser reprocessado
																						   //aqui eu garanto que se ele ainda tem saldo para abeter
										If aScan(aRecBE2,{|x| x == TrbBE2->R_E_C_N_O_}) <> 0 .and. TrbBE2->BE2_SALDO == 0
											TrbBE2->(DbSkip())
											loop
										Endif

										aadd(aRecBE2,TrbBE2->R_E_C_N_O_)
								// Quantidade do procedimento na execucao
										nQtdPro := BD6->BD6_QTDPRO
										cSequen := TrbBE2->BE2_SEQUEN
										PLSATUSS( nil ,.F.,nil,nil,"1",.F.,BD5->BD5_NRLBOR + cSequen,6,nil,nil,1,nQtdPro )
										lEntrou := .T.

										TrbBE2->( DbSkip() )
									EndDo
									TrbBE2->( DbCloseArea() )

									BD6->(DbSkip())
								Enddo
							Endif
							If PLSSALDO(BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_ORIMOV),BD5->BD5_NRLBOR)
								BEA->(dbSetOrder(1))
								If BEA->(msSeek(xFilial("BEA")+BD5->BD5_NRLBOR))
									PLSATUCS('1')
								Endif
							EndIf
						EndIf
						BD5->(DbGoTo(nRecBD5))
						BD5->(DbSetORder(nOrdBD5))

						BD5->( recLock("BD5",.f.) )
						BD5->(dbDelete())
						BD5->( msUnLock() )
					endDo
				endIf
				
				TcSqlExec(cSqlUPDBD6)				
				
				TcSqlExec(cSqlUPDBD7)

				TcSqlExec(cSqlUPDB43)
				
				TcSqlExec(cSqlUPDBE4)
				
				If lTudoOk
					BCI->( recLock("BCI",.f.) )
					BCI->(dbDelete())
					BCI->( msUnLock() )
				else
					If cTpGuEx $ "03"
						cCampo := "BE4_NUMERO"
					Else
						cCampo := "BD5_NUMERO"
					Endif

					DBSelectArea("B0Y")
					B0Y->( DbSetOrder(1) )  //B0Y_FILIAL + B0Y_CAMPO + B0Y_CHAVE
					If B0Y->( MsSeek( xFilial("B0Y")+cCampo+cChave ) )
						B0Y->( recLock("B0Y",.F.) )
						B0Y->(dbDelete())
						B0Y->( msUnLock() )
					EndIf
				EndIf

			end transaction
		endIf
	endIf

	restArea(aArea)
return(lret)