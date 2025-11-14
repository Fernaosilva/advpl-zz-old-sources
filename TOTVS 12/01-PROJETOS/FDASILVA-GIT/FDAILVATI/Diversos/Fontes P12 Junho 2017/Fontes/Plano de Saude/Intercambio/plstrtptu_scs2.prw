#INCLUDE "PROTHEUS.CH"
#INCLUDE "PLSMGER.CH"
#INCLUDE "PLSMCCR.CH"                                      
#INCLUDE "PLSA090.CH"     

#define __aCdCri104 {"705",STR0054}//"Rede de atendimento de Alto Custo"
#define __aCdCri106 {"907",STR0056}//"Data de atendimento informada na transacao de internacao (On-Line)"
#define __aCdCri200 {"580","Procedimento do tipo 'Pacote' em autorizaГЦo PTU On-line"}
#define __aCdCri202 {"578","Registro DS_OBSERVA informado, guia automaticamente enviada para Auditoria"}
#define __aCdCri203 {"579","Registro DS_OPME informado, serviГo nЦo existe na tabela de IntercБmbio Nacional"}
#define __aCdCri107 {"703","Processo de autorizacao On-Line (Cancelado)"}  

STATIC cPathSCS  :=  GetNewPar("MV_PTUSCS","c:\scs3") // preencher com LOCAL onde esta instalado o SCS3
STATIC cPathSCS2 :=  GetNewPar("MV_PTUSCS2","\cliente\client3.exe") // define caminho de acordo com a versao utilizada
STATIC lSemaforo := GetNewPar("MV_PTONSEM","1") == "1"

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSTRTPTU Ё Autor Ё Eduardo Motta         Ё Data Ё 12.02.04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё RDMAKE para tratamento do PTU online (RECEBIMENTO)         Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   ЁPLSTRTPTU()                                                 Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
User Function PlsTrtPtu()
LOCAL nFor
LOCAL aRetRda 
LOCAL cNomUsr
LOCAL cTpPessoa
LOCAL cOpeSol
LOCAL nPos
LOCAL cTmpPro
LOCAL cTranOri              
LOCAL cTranDes 
LOCAL cTpTran
LOCAL cTpIdeTra		     
LOCAL cTpResp            
LOCAL TpTab                             
LOCAL cOpeDes	                               
LOCAL cOpeInt               
LOCAL cCodPrfSol    := ""                        
LOCAL cRet 			:= ""
LOCAL lDtAten		:= .F.
LOCAL lUmAut		:= .F.                    
LOCAL lUmNeg		:= .F.                    
LOCAL lUmAud		:= .F.
LOCAL lFirst		:= .F.                    
LOCAL cDescTran		:= "CONSULTA OU SADT"
LOCAL cTipo 		:= "2"
LOCAL lIntern		:= .F.
LOCAL lAudito		:= .F.
LOCAL lAudEmp		:= .F.
LOCAL lCriticou		:= .F.
LOCAL lCriCab		:= .F.
LOCAL lPacote       := .F.
LOCAL lEvoSadt      := .F.
LOCAL nPosCri		:= 0
LOCAL nPosSeq		:= 0   
local nPosAnexo		:= 0
LOCAL aRetCri		:= {}
LOCAL aIte 	   		:= {}
LOCAL aRet 	   		:= {}
Local aRetBTU       := {}
LOCAL aRetGer		:= {}
LOCAL cCodInt  		:= ""
LOCAL cCodUsu  		:= ""
LOCAL cCodMed  		:= ""
LOCAL cCodMed2 		:= ""                              
LOCAL nTamObs   	:= (TamSX3("BEA_MSG01")[1])
LOCAL dData    		:= Date()
LOCAL dDataAt       := CtoD("")
LOCAL cCidPri  		:= ""
LOCAL cCodPad 		:= SubStr(GetNewPar("MV_PLSTBPD","01") ,1,2) 
LOCAL cCodPad2		:= GetNewPar("MV_PTUTAB2","02")
LOCAL cVerPtuOn     := GetNewPar("MV_PTUVEON","40")
LOCAL cCodPro  		:= ""
LOCAL cUniSol  		:= ""
LOCAL nI 			:= 0
LOCAL nJ 	   		:= 0
LOCAL nX			:= 0
LOCAL nItem 		:= 0
LOCAL nQtd	 		:= 0
LOCAL nOpme         := 0
LOCAL cAt			:= ""
LOCAL cAtIt			:= ""
LOCAL cTmpIni 		:= Time()                                   
LOCAL lRet			:= .T.	
LOCAL cAutori		:= ""
LOCAL cCodCri 		:= ""
LOCAL cDesCri 		:= ""
LOCAL cOldDesCri	:= ""
LOCAL cResRev		:= ""
LOCAL cTipInt 		:= "1"
LOCAL cSenhaAut     := ""
LOCAL cTextoMsg3    := ""
LOCAL cLastTran     := "" 
LOCAL cTranResp     := ""  
LOCAL cTipTra       := ""
LOCAL cRetA1100     := ""
LOCAL cTpCliente    := ""
LOCAL cAliasCab		:= ''
LOCAL cObsReturn    := ""
lOCAL aRetA1100     := {}
LOCAL aCriticas 	:= {}	                      
LOCAL aEventosNeg 	:= {}
LOCAL aOpme         := {}
LOCAL aRetPtu       := {}
LOCAL aObsReturn    := {}
LOCAL lNMonit		:= .f.     
LOCAL lGravaTran    := .t.
LOCAL lA1100        := .f.
LOCAL lAnexo 		:= .f.
local lConfOSInt	:= .f.
LOCAL lConverProc   := !Empty(GetNewPar("MV_PTUTAB2"," "))
LOCAL lFindSol      := .F.
LOCAL lVerPtu40     := IF(AllTrim(GETNEWPAR("MV_PTUVEON","35"))=="40",.T.,.F.)
LOCAL cCodMedGen    := GetNewPar("MV_PLMEDPT","")
LOCAL cCodMatGen    := GetNewPar("MV_PLMATPT","")  
LOCAL cCodTaxGen    := GetNewPar("MV_PLTAXPT","")   
LOCAL cCodOpmGen    := GetNewPar("MV_PLOPMPT","")
LOCAL lOpme         := .F.
LOCAL cNrTrol 		:= ""
LOCAL cOpeOri 		:= PlsPtuGet("CD_UNI_ORI",aDados)
LOCAL cTagOPME 		:= ""
LOCAL cOld		 	:= '0'
LOCAL cTpAnexo		:= '0'
LOCAL aIteAnexo		:= {}
LOCAL aDadosAux     := {}
LOCAL cTraPrest     := ""
LOCAL cTraOriBen    := ""
LOCAL cDtValOS      := ""
LOCAL cTraOriOS     := ""
LOCAL aIteOS        := {}
LOCAL l404Triang    := .F.
LOCAL lPTUOn60      := Alltrim(GetNewPar("MV_PTUVEON","35")) >= "60" 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Zera variavel privada													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cDelimit := ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Alimenta variavies														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cOpeSol   := AllTrim( PlsPtuGet("CD_UNI_ORI",aDados) )                        
cTpTran   := Upper(PlsPtuGet("CD_TRANS",aDados))
If lPTUOn60
	cTranOri := StrZero( Val( PlsPtuGet("NR_IDENT_O",aDados) ),10)  
	cNrTrol  := PADR(StrZero( Val( PlsPtuGet("NR_TRANS_R",aDados) ),10), TAMSX3("BEA_NRTROL")[1])  
Else
	cTranOri  := PlsPtuGet("NR_IDENT_O",aDados)   
	cNrTrol := PADR(PlsPtuGet("NR_TRANS_R",aDados), TAMSX3("BEA_NRTROL")[1])
EndIf

cTranDes  := PlsPtuGet("NR_IDENT_D",aDados)
cCodInt   := PlsIntPad()   
cUniSol	  := PlsPtuGet("CD_UNI",aDados)
cOpeDes   := PlsPtuGet("CD_UNI_ORI",aDados)
cCodMed   := PlsPtuGet("CD_PREST",aDados)
cCodMed2  := PlsPtuGet("CD_PRE_REQ",aDados)   				
cCidPri   := Iif( Empty( Upper(PlsPtuGet("CD_CID",aDados)) ),"Z000",Upper(PlsPtuGet("CD_CID",aDados)) )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ajusta variaveis de operadoras								 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cOpeOri := Strzero(Val(cOpeOri),4)
cOpeSol := Strzero(Val(cOpeSol),4)  
cOpeDes := Strzero(Val(cOpeDes),4)  
cUniSol := Strzero(Val(cUniSol),4)
cCodUsu   := cValToChar(cUniSol) + PadL(PlsPtuGet("ID_BENEF",aDados),13,"0")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se e uma transacao de monitoramento								 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If cOpeDes == GETNEWPAR("MV_PLOPEMO","0999")
	lNMonit := ( GetNewPar("MV_MONUNI","0") == "0" )
	PlsPtuLog("")                                      		   		 
	PlsPtuLog("Para ativar a checagem de regra no monitoramento, ative o parametro MV_MONUNI como o valor 1")                                      		   		 
	PlsPtuLog("")                                      		   		 
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se ha os indices										 			 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If cTpTran == "00600"
	SIX->( DbSetOrder(1) )
	If !SIX->( MsSeek("BEAM") )  
		cRet := "INDICE (M) NO BEA NAO EXISTE"
	EndIf

   	If !SIX->( MsSeek("BE4A") )
		cRet := "INDICE (A) NO BE4 NAO EXISTE"
	EndIf
	
	PlsPtuLog("")   
    If !Empty(cRet)                                   		   		 
    	PlsPtuLog("*** "+cRet+" ***")      	
    EndIf                                 		   		 
EndIf	      
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se esta ok																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Empty(cRet)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Set Order																 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	BB0->(DbSetOrder(6))//BB0_FILIAL + BB0_CODOPE + BB0_CODIGO
	If BB0->( MsSeek( xFilial("BB0")+cOpeSol ) )
	   cCodPrfSol := BB0->BB0_CODIGO
	Else
	   BA0->(DbSetOrder(1))//BA0_FILIAL + BA0_CODIDE + BA0_CODINT
	   If BA0->( MsSeek( xFilial("BA0")+cOpeSol ) )
	      BB0->(RecLock("BB0",.T.))
	      BB0->BB0_FILIAL := xFilial("BB0")
	      BB0->BB0_VINC   := "1"
	      BB0->BB0_CODIGO := "999999"
	      BB0->BB0_NOME   := "SOLIC. PAD. OPER. "+cOpeSol
	      BB0->BB0_CODSIG := GETMV("MV_PLSIGLA")
	      BB0->BB0_NUMCR  := "OPE"+cOpeSol
	      BB0->BB0_ESTADO := BA0->BA0_EST
	      BB0->BB0_CGC    := ""
	      BB0->BB0_UF     := BA0->BA0_EST
	      BB0->BB0_CODOPE := cOpeSol
	      BB0->BB0_CODORI := cOpeSol+"999999"
	      BB0->(MsUnLock())
		  cCodPrfSol := BB0->BB0_CODIGO
	   Endif   
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Mostra Log o tipo de transacao que esta chegando						 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	PlsPtuLog("***********************************")
	PlsPtuLog("INICIO DA TRANSACAO")
	PlsPtuLog("***********************************")
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Para uso no plsxmov														 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	PlsPtuPut("TPGRV","5",aDados)
	PlsPtuPut("LVEIOCOMU",.T.,aDados)
	PlsPtuPut("INTERN",lIntern,aDados)
	PlsPtuPut("TIPOMAT","1",aDados)
	PlsPtuPut("CDPFSO",cCodPrfSol,aDados)     
	PlsPtuPut("AUDEMP",.T.,aDados)     
	PlsPtuPut("TIPO",cTipo,aDados)
	PlsPtuPut("ALTOCUS",Iif( PlsPtuGet("ID_ALTO_CU",aDados) $ "S1",.T.,.F.),aDados)
	If lPTUOn60
    	IIf (cTpTran <> "00605",PlsPtuPut("NRTRAN",cTranOri,aDados),PlsPtuPut("NRTRAN",StrZero( Val(PlsPtuGet("NR_TRANS_R",aDados) ),10) ,aDados))
    Else
    	IIf (cTpTran <> "00605",PlsPtuPut("NRTRAN",cTranOri,aDados),PlsPtuPut("NRTRAN",PlsPtuGet("NR_TRANS_R",aDados),aDados))
    Endif 
	
	IIf (cTpTran <> "00605",PlsPtuPut("NRTRAN",cTranOri,aDados),PlsPtuPut("NRTRAN",PlsPtuGet("NR_TRANS_R",aDados),aDados))
	If PlsPtuGet("TP_CLIENTE",aDados) == "A1100"
		PlsPtuPut("NRTRAN",PlsPtuGet("NR_IDENT_O",aDados),aDados)
		PlsPtuPut("NRAOPE1100",PlsPtuGet("NR_IDENT_D",aDados),aDados)
	EndIf
	PlsPtuPut("CDOPEX",PlsIntPad(),aDados)
	PlsPtuPut("CODLDP",GetNewPar("MV_PLSPEGE","0000"),aDados)
	PlsPtuPut("OPEMOV",cCodInt,aDados)
	PlsPtuPut("DVALSE",STOD(PlsPtuGet("DT_VALIDAD",aDados)),aDados)
	
	If !Empty(PlsPtuGet("DT_ATENDIM",aDados)) .and. PlsPtuGet("TP_CLIENTE",aDados) == "A1100"
		
		If lPTUOn60
			PlsPtuPut("DATPRO"	,ctod(Subs(PlsPtuGet("DT_ATENDIM",aDados),7,2)+"/"+Subs(PlsPtuGet("DT_ATENDIM",aDados),5,2)+"/"+Subs(PlsPtuGet("DT_ATENDIM",aDados),1,4)),aDados)
		Else
			PlsPtuPut("DATPRO"	,ctod(subs(PlsPtuGet("DT_ATENDIM",aDados),9,2)+"/"+subs(PlsPtuGet("DT_ATENDIM",aDados),6,2)+"/"+subs(PlsPtuGet("DT_ATENDIM",aDados),1,4)),aDados)
		EndIf	
		PlsPtuPut("HORAPRO"	,substr(PlsPtuGet("DT_ATENDIM",aDados),11,2)+ substr(PlsPtuGet("DT_ATENDIM",aDados),14,2),aDados)        

	Elseif !Empty(PlsPtuGet("DT_ATENDIM",aDados))
		
		PlsPtuPut("DATPRO",STOD(PlsPtuGet("DT_ATENDIM",aDados)),aDados)
		PlsPtuPut("HORAPRO",SubStr(StrTran(Time(),":",""),1,4),aDados) 
	
	Else 
		
		PlsPtuPut("DATPRO",dDataBase,aDados)
		PlsPtuPut("HORAPRO",SubStr(StrTran(Time(),":",""),1,4),aDados)
	EndIf	  
	
	PlsPtuPut("DATPRVINT",dDataAt,aDados)	
	PlsPtuPut("CIDPRI",cCidPri,aDados)
	PlsPtuPut("VIACAR",PlsPtuGet("NR_VIA_CAR",aDados),aDados)
	PlsPtuPut("TIPINT",GetNewPar("MV_PLTPINT","01"),aDados)
	PlsPtuPut("OPEINT",cOpeDes,aDados)
	PlsPtuPut("TIPSAI",GetNewPar("MV_TIPSAI","3"),aDados)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se a transacao esta sendo executada, retorna sem processar				 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If PlsAliasExi("B93") .And. !lNMonit
		If !RegTranB93(cOpeSol,cTpTran,cTranOri)
			Return()
		EndIf
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Posiciona no usuario													 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

	BA1->(DbSetOrder(2))
	If !BA1->(dbSeek(xFilial("BA1")+cCodUsu))
	    BA1->(DbSetOrder(5))
	    BA1->(dbSeek(xFilial("BA1")+cCodUsu))
	EndIf   
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Posiciona na familia													 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	BA3->(MsSeek(xFilial("BA3")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)))
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualiza variaveis														 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cNomUsr   := PadR(BA1->BA1_NOMUSR,25)  
	If Empty(cNomUsr) .And. !(BA1->(Found()))
	    cNomUsr := "BENEFICIARIO INEXISTENTE"
	EndIf
	cTpPessoa := If(BA3->BA3_TIPOUS=="1","2","1")
	cCodUsu   := BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Transacoes de solicitacao/auditoria alimenta campos						 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If cTpTran $ '00600-00605-00404'
		PlsPtuPut("NOMUSR",cNomUsr,aDados)      
		PlsPtuPut("USUARIO",cCodUsu,aDados)
		PlsPtuPut("TP_PESSOA",cTpPessoa,aDados)
		PlsPtuPut("NM_BENEF",cNomUsr,aDados) 
	EndIf	
	PlsPtuPut("PTUONLINE",.T.,aDados)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Requisicao de Consulta/Exame ENVIO DA RESPOSTA						     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Do Case
	   Case cTpTran == "00600" .or. cTpTran == "00605" 
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Mostra o Log																Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   PlsPtuLog("CD_TRANS   => "+Upper(PlsPtuGet("CD_TRANS",aDados)))
		   PlsPtuLog("TP_CLIENTE => "+PlsPtuGet("TP_CLIENTE",aDados))
		   PlsPtuLog("CD_UNI_ORI => "+PlsPtuGet("CD_UNI_ORI",aDados))
		   PlsPtuLog("CD_UNI_DES => "+PlsPtuGet("CD_UNI_DES",aDados))
		   PlsPtuLog("NR_IDENT_O => "+cTranOri)
		   PlsPtuLog("CD_UNI     => "+PlsPtuGet("CD_UNI",aDados))
		   PlsPtuLog("ID_BENEF   => "+PlsPtuGet("ID_BENEF",aDados))
		   PlsPtuLog("NR_VIA_CAR => "+PlsPtuGet("NR_VIA_CAR",aDados))
		   PlsPtuLog("CD_CID     => "+PlsPtuGet("CD_CID",aDados))
		   PlsPtuLog("ID_ALTO_CU => "+PlsPtuGet("ID_ALTO_CU",aDados))
		   PlsPtuLog("NM_PRESTAD => "+PlsPtuGet("NM_PRESTAD",aDados))
		   PlsPtuLog("DS_OBSERVA => "+PlsPtuGet("DS_OBSERVA",aDados))
		   PlsPtuLog("CD_UNI_PRE => "+PlsPtuGet("CD_UNI_PRE",aDados))
		   PlsPtuLog("CD_PRE_REQ => "+PlsPtuGet("CD_PRE_REQ",aDados))
		   PlsPtuLog("CD_UNI_PRE => "+PlsPtuGet("CD_UNI_PRE",aDados))
		   PlsPtuLog("CD_PREST   => "+PlsPtuGet("CD_PREST",aDados))
		   PlsPtuLog("CD_ESPEC   => "+PlsPtuGet("CD_ESPEC",aDados))
		   PlsPtuLog("ID_URG_EME => "+PlsPtuGet("ID_URG_EME",aDados))  
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Tratamento da Rda 														Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	       If !lNMonit
			   If GetNewPar("MV_PLESPTU","0") == "1"
			       aRetRda := PLSRTCRDAO( cOpeOri,cCodMed2,PlsPtuGet("CD_ESPEC",aDados),.T. )
			   Else
			       aRetRda := PLSRTCRDAO( cOpeOri,cCodMed2 )
			   EndIf     
	       Else
		       aRetRda := {.T.}
		   EndIf  	   
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Se a Rda e valida														Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   If aRetRDA[1]
		       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Se informado a data do atendimento diferente da atual, vai pra auditoria	    Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   If !empty(PlsPtuGet("DT_ATENDIM",aDados))
   			       dDataAt := STOD(PlsPtuGet("DT_ATENDIM",aDados))  //Data do atendimento                
   				   If dDataAt < dDataBase                 
       			       lDtAten := .T.  
       				   cTextoMsg3 := "Data Retroativa "+Substr(DtoS(dDataAt),7,2)+"/"+Substr(DtoS(dDataAt),5,2)+"/"+Substr(DtoS(dDataAt),1,4)
   				   EndIf    
			   EndIf    
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Se TP_TABELA do tipo pacote (4) envia diretamente para a auditoria           Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
  			   For nI := 1 to len(aItens)
                   If PlsPtuGet("TP_TABELA",aItens[nI]) == "4"
        		       lPacote := .T.   
        			   Exit
                   EndIf
			   Next    
               
               If !lNMonit
			       PlsPtuPut("CODRDA",aRetRda[3],aDados)  
			       PlsPtuPut("CODLOC",aRetRda[4],aDados)  
			       PlsPtuPut("CODESP",aRetRda[5],aDados)
		           PlsPtuPut("CDPFSO",aRetRda[6],aDados)  
		    	   PlsPtuPut("CDPFEX",aRetRda[6],aDados)  
		      	   PlsPtuPut("TPPRES",aRetRda[7],aDados)  
		      	   PlsPtuPut("TPRDA" ,aRetRda[8],aDados)   
		       EndIf
		       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		       //Ё Campos versao PTU 5.0 ou superior    									Ё
		       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		       If cVerPtuOn >= "50" 
		           If PlsPtuGet("ID_RN",aDados) == "S" 	
			           PlsPtuPut("ATENRN","1",aDados)
			       Else
			           PlsPtuPut("ATENRN","0",aDados)
			       EndIf    
		       EndIf    
		       
		       Do Case   
		           Case PlsPtuGet("ID_ACIDENT",aDados) == "1" //1 = Acidente de Trabalho
		               PlsPtuPut("INDACI","0",aDados)
   	               Case PlsPtuGet("ID_ACIDENT",aDados) == "2" //2 = Acidente de TrБnsito
		               PlsPtuPut("INDACI","1",aDados)    
  	               Case PlsPtuGet("ID_ACIDENT",aDados) == "3" //3 = Acidente √ Outros
		               PlsPtuPut("INDACI","2",aDados)  
		           OtherWise
	    		 	   PlsPtuPut("INDACI","9",aDados) //9 = NЦo acidente	         
		       EndCase 

		       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		       //Ё Verifica se o atendimento e de Urgencia									Ё
		       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
               If PlsPtuGet("ID_URG_EME",aDados) == "S"
                   PlsPtuPut("CARSOL","U",aDados)
               Endif
                                  
 			   If Val( PlsPtuGet("CD_PREST",aDados) ) <> 0	
			       PlsPtuPut("RDAEDI",PlsPtuGet("CD_PREST",aDados),aDados)  
			       PlsPtuPut("NOMEDI",PlsPtuGet("NM_PRESTAD",aDados),aDados)  
			   EndIf
			   
			   Iif( PlsPtuGet("ID_ALTO_CU",aDados) $ "S1",cTextoMsg3 += "Prest Alto Custo: "+ PlsPtuGet("NM_PRESTAD",aDados)+" ","")
			   			       
		       PlsPtuPut("OPESOL",cOpeSol,aDados)  
		   	   PlsPtuPut("MSG01",SubStr( PlsPtuGet("DS_OBSERVA",aDados),1,nTamObs),aDados)  
		   	   PlsPtuPut("MSG02",SubStr( PlsPtuGet("DS_OBSERVA",aDados),nTamObs+1,Len( PlsPtuGet("DS_OBSERVA",aDados) ) ),aDados)  
		   	   PlsPtuPut("MSG03",cTextoMsg3 + " " + PlsPtuGet("DS_LINHA_O",aDados),aDados)  
		   	   PlsPtuPut("INDCLI",PlsPtuGet("DS_IND_CLI",aDados),aDados)
		   	   PlsPtuPut("FORBLO",.T.,aDados)
		   	   		   	   
		   	   IF cTpTran == "00605" .And. BQV->( FieldPos("BQV_OBSER1") ) > 0 .And. !Empty(PlsPtuGet("DS_LINHA_O",aDados))
			   	  PlsPtuPut("OBSEVO",PlsPtuGet("DS_LINHA_O",aDados),aDados)	
			   EndIf
			      
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Quando tem obs nao precisa checar regra vai direto para auditoria	    Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   	   If !Empty( PlsPtuGet("DS_OBSERVA",aDados) )
		 	       PlsPtuPut("CHKREG",.F.,aDados)   // NAO CHECA REGRAS
		 	       PlsPtuPut("FORCAUD",.T.,aDados)  // MANDA DIRETO PARA AUDITORIA
		 	   EndIf    
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Data de atendimento diferente da atual, vai diretamente para auditoria   Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		 	   If lDtAten
		 	       PlsPtuPut("CHKREG",.F.,aDados)   // NAO CHECA REGRAS
		 	       PlsPtuPut("FAUDATE",.T.,aDados)  // MANDA DIRETO PARA AUDITORIA
		 	   EndIf        
		 	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Quando tem data de atendimento diferente da atual, ou procedimento do    Ё
			   //Ё tipo pacote, vai diretamente para auditoria                              Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		 	   If lPacote
		 	       PlsPtuPut("CHKREG",.F.,aDados)   // NAO CHECA REGRAS
		 	       PlsPtuPut("PACAUDI",.T.,aDados)  // MANDA DIRETO PARA AUDITORIA
		 	   EndIf    
		 	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Verifica se e processamento A1100                                        Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		 	   If  PlsPtuGet("TP_CLIENTE",aDados) == "A1100" 
		 	       lA1100 := .T.
		 	       PlsPtuPut("CHKREG",.F.,aDados)   // NAO CHECA REGRAS     
		 	       PlsPtuPut("PTUA1100",.T.,aDados) // INDICA UM ARQUIVO PTU A1100
		 	   EndIf
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Verifica se o ultima linha da matriz esta em branco						Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   If Empty(PlsPtuGet("CD_SERVICO",aItens[Len(aItens)],""))
			      aSize(aItens,Len(aItens)-1)
			   EndIf
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Pega o codigo e qtd e implementa a nova matriz aite						Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   PlsPtuLog("PROCEDIMENTOS SOLICITADOS")
			   PlsPtuLog("***********************************")
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Ordena																	Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   BR8->( DbSetOrder(1) ) //BR8_FILIAL + BR8_CODPAD + BR8_CODPSA + BR8_ANASIN
			   
			   //verifica se esta guia ja existe quando for ordem de servico
			   if cVerPtuOn >= "50" .And. PlsPtuGet("ID_ORDEM_S",aDados) == "S" 
				   
				   BEA->( dbSetOrder(22) )//BEA_FILIAL+BEA_NRTROL+BEA_OPESOL
				   If BEA->( msSeek( xFilial("BEA") + PADR(PlsPtuGet("NR_IDE_OS",aDados), TAMSX3("BEA_NRTROL")[1]) + PlsIntPad() ) )
				   		if cTpTran == "00600"
				   			PlsPtuPut("NUMLIB",BEA->(BEA_FILIAL+BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT),aDados)
				   			PlsPtuPut("EVOLU",.f.,aDados)
				   			PlsPtuPut("INTERN",.f.,aDados)
				   			PlsPtuPut("ORIGEM",'1',aDados)
				   		endIf
				   else
				       BE4->( dbSetOrder(10) )    
				       if BE4->( msSeek( xFilial("BE4") + PADR(PlsPtuGet("NR_IDE_OS",aDados), TAMSX3("BEA_NRTROL")[1]) + PlsIntPad() ) )
				       
					   		if cTpTran == "00600"
					   			lConfOSInt := .t.
					   		
								BEL->(dbSetOrder(1)) //BEL_FILIAL+BEL_CODOPE+BEL_ANOINT+BEL_MESINT+BEL_NUMINT+BEL_SEQUEN
					   			BEJ->(dbSetOrder(1)) //BEJ_FILIAL+BEJ_CODOPE+BEJ_ANOINT+BEJ_MESINT+BEJ_NUMINT+BEJ_SEQUEN
								if BEJ->( msSeek( xFilial('BEJ') + BE4_CODOPE + BE4_ANOINT + BE4_MESINT + BE4_NUMINT ) )
								
									while !BEJ->(eof()) .and. BE4->(BE4_FILIAL+BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT) == xFilial('BEJ') + BEJ->(BEJ_CODOPE+BEJ_ANOINT+BEJ_MESINT+BEJ_NUMINT)
										
										cSeqMov	:= BEJ->BEJ_SEQUEN
										cCodPad	:= BEJ->BEJ_CODPAD
										cCodPro	:= BEJ->BEJ_CODPRO
										cDescri	:= BEJ->BEJ_DESPRO
										nQtdSol	:= BEJ->BEJ_QTDSOL
										nQtdAut	:= BEJ->BEJ_QTDPRO
	
										//autorizado		
										if BEJ->BEJ_STATUS == '1'
					   		        		aadd(aEventosAut,{cSeqMov,cCodPad,cCodPro,nQtdSol,cDescri,nQtdAut,'','',"","",""})
										else
											aadd(aEventosNeg,{cSeqMov,cCodPad,cCodPro,nQtdSol,cDescri,nQtdAut,'','',"","",""})
											
											if BEL->( msSeek( xFilial('BEL') + BEJ->(BEJ_CODOPE+BEJ_ANOINT+BEJ_MESINT+BEJ_NUMINT+BEJ_SEQUEN) ) )
	
												while !BEL->(eof()) .and. BEJ->(BEJ_FILIAL+BEJ_CODOPE+BEJ_ANOINT+BEJ_MESINT+BEJ_NUMINT+BEJ_SEQUEN) == xFilial('BEL') + BEL->(BEL_CODOPE+BEL_ANOINT+BEL_MESINT+BEL_NUMINT+BEL_SEQUEN)
												
								   					aadd( aCriticas,{cSeqMov,BEL->BEL_CODGLO,BEL->BEL_DESGLO,cCodPad,cCodPro,'',''} )
								   					
												BEL->(dbSkip())
												endDo
																			
											endIf				   			
										
										endIf
									
									BEJ->(dbSkip())
									endDo
								endIf
								
					   			//devolve o aRet da inclusao 00806 e nao entra na PLSXAUTP logo abaixo.
								aRet := {	BE4->BE4_STATUS=='1',;									//1
											BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT),; 	//2
											BE4->BE4_SENHA,;									//3
											aCriticas,;                                             //4
											aEventosAut,;                                           //5
											aEventosNeg,;                                           //6
											0,;                                               		//7
											'',;                                             		//8
											'',;                                            		//9
											{},;                                               		//10
											.f.,;													//11
											ctod(""),;                                              //12
											'0',; 				                            		//13
											BE4->BE4_DATVAL }				  						//14
					   		
					   		endIf
				       endIf    
					endIf    
	           endIf   
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Verifica se e uma evolucao												Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   If cTpTran == "00605"

			      BEA->( dbSetOrder(22) )//BEA_FILIAL+BEA_NRTROL+BEA_OPESOL
			      If BEA->( msSeek( xFilial("BEA") + cNrTrol + cOpeSol ) ) .and. BEA->BEA_TIPGUI <> '03'
				      cDescTran := "COMPLEMENTO SADT"
			          PlsPtuPut("EVOSADT",.T.,aDados)
			          lEvoSadt := .T.
				  Else
			          cDescTran := "EVOLUCAO"
			          PlsPtuPut("EVOLU",.T.,aDados)
			      Endif    
				  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				  //Ё Pega os dados do cabecalho da internacao								   Ё
				  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				  aDadSeq := PlsGetBSA(cTranOri,cOpeSol)
				  For nI := 1 To Len(aDadSeq[1])
				  
				      nPos := aScan( aDados, { |x| AllTrim(x[1]) == AllTrim(aDadSeq[1,nI,1]) } )
				      
				      If nPos == 0 .or. ( ValType(aDados[nPos,2]) == "C" .And.  Empty(aDados[nPos,2]) )
				         PlsPtuPut(aDadSeq[1,nI,1],PlsPtuGet(aDadSeq[1,nI,1],aDadSeq[1]),aDados)
				   	  EndIf
				   	     
				  Next
				  
			   EndIf   
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Zera																	    Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   aIte := {}
			   For nI := 1 to Len(aItens) 
				  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				  //Ё Monta campos															   Ё
				  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
  			      cCodPro  	:= PlsPtuGet("CD_SERVICO",aItens[nI])	  
  			      cCodPad  	:= SubStr( GETMV("MV_PLSTBPD") ,1,2)

  			      //Verifica se na guia existe pelo menos um evento de anexo
  			      if !lAnexo  
  			      	lAnexo	:= PlsPtuGet("TP_ANEXO",aItens[nI]) $ "1,2,3"
  			      endIf	
  			      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				  //Ё Ponto de entrada para troca de procedimento							   Ё
				  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды     
				  If ExistBlock("PLPTUITE")
      			      aPlPtuIte := ExecBlock("PLPTUITE",.F.,.F.,{cCodPro,"RECENT","",PlsPtuGet("TP_TABELA",aItens[nI]),cCodPad,cTranOri,nil})
                  	  cCodPad := aPlPtuIte[1]
					  cCodPro := aPlPtuIte[2]
                  Else
					  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					  //Ё Realiza De/Para AMB/CBHPM      										   Ё
					  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				      If lConverProc
  				          PLBusProTab(cCodPro,.F.,,,lConverProc,,,cCodPad2,cCodPad)					
					      If BR8->(Found()) 				  
						      cCodPad := BR8->BR8_CODPAD
						      cCodPro := BR8->BR8_CODPSA					 	
						  EndIf				          	
		  			  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					  //Ё Realiza De/Para BR8_CODEDI ou tabela B1M 								   Ё
					  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды			          	
				      ElseIf GetNewPar("MV_PTDPION","0") == "1"
				      	  PLBusProTab(cCodPro,.F.,,dDataAt,,,,,) 
				          If BR8->(Found())
				   		      cCodPad := BR8->BR8_CODPAD
						      cCodPro := BR8->BR8_CODPSA		
						  Endif	    	
    				  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					  //Ё Realiza De/Para com a tabela de terminologias TISS BTU				   Ё
					  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды		  	    	
				      ElseIf GetNewPar("MV_PTDPION","0") == "2"    
				          aRetBTU := PTUDePaBTU(PlsPtuGet("TP_TABELA",aItens[nI]),cCodPro,nil,.T.)
				          If len(aRetBTU) > 0
				              cCodPad := aRetBTU[1]
						      cCodPro := aRetBTU[2]
				          EndIf
				      EndIf
	              EndIf
				   If cTpTran $ '00600-00605-00404' .And. !lNMonit
				   	  If (nPos := aScan(aDados,{|x|x[1] == "NM_BENEF"})) > 0
					  	 If Empty (aDados[nPos][2]) 
							aDados[nPos][2]:=cNomUsr
					  	 EndIf
					  EndIf 	
			  		EndIf				
	              //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				  //Ё Regra de descricao preenchida, em alguns casos o evento vai diretamente  Ё  
			  	  //Ё para a auditoria                                                         Ё
				  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				  iif(cVerPtuOn >= "50",cTagOPME:="DS_SERVICO",cTagOPME:="DS_OPME")
				  
				  //Descricao do procedimento de ortese/protese e material
				  If !Empty(PlsPtuGet(cTagOPME,aItens[nI]))   
				      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					  //Ё Material ou Medicament com descricao									   Ё
				  	  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				      If PlsPtuGet("TP_TABELA",aItens[nI]) $ "2/3"	 	      
				          lOpme := .T.
				      EndIf   
				      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					  //Ё Codigo de material generico informado     							   Ё
				  	  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				      If Alltrim(cCodPro) == cCodMedGen .Or.;
	                     Alltrim(cCodPro) == cCodMatGen .Or.;  
						 Alltrim(cCodPro) == cCodTaxGen .Or.;   
					     Alltrim(cCodPro) == cCodOpmGen 
                              
                         PlsPtuPut("DSEVENTO",'1',aItens[nI])
                      EndIf           
                      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					  //Ё Ortese/Protese                               							   Ё
				  	  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				  	  if lOpme
				  	  	  
				  	  	  lFound := BR8->( msSeek( xFilial("BR8") + cCodPad + cCodpro ) )
				  	  	  
	                      If  ( lFound .and. allTrim(BR8->BR8_DESCRI) <> allTrim(PlsPtuGet(cTagOPME,aItens[nI])) ) .or. !lFound 
	                          PlsPtuPut("DSEVENTO",'1',aItens[nI])
	                          PlsPtuPut("FAUDMOP",.T.,aItens[nI])
	                      EndIf
	                      
	                   endIf   
				  EndIf
	              //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				  //Ё Na versao 5.0 itens das tabelas 1, 2 e 3 utiliza 03 inteiros e 04 decimais   |
				  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				  If lPTUOn60
					  nQtd := Val(PlsPtuGet("QT_SERVICO",aItens[nI]) )
				  Else
				      nQtd := Val(Substr(PlsPtuGet("QT_SERVICO",aItens[nI]),1,4)+"."+Substr(PlsPtuGet("QT_SERVICO",aItens[nI]),5,4))
			      EndIf	
     			  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				  //Ё Verifica se e uma consulta ou sadt									   Ё
				  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			      If Len(aItens) == 1 .And. PLSISCON(cCodPad,cCodPro)
			         cTipo := "1"
	              EndIf  
	              //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   	  //Ё Verifica se o registro enviado e do tipo pacote    					   Ё
			  	  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			  	  If PlsPtuGet("TP_TABELA",aItens[nI]) == "4"
			          cSql := " SELECT BLD_CODPRO FROM "+RetSqlName("BLD")+" BLD, "+RetSqlName("BLE")+" BLE WHERE "
                      cSql += "     BLD_FILIAL = '"+xFilial("BLD")+"' " 
                      cSql += " AND BLE_FILIAL = '"+xFilial("BLE")+"' "
                      cSql += " AND BLD_CODPRO = BLE_CODPRO "
                      cSql += " AND BLE_CODOPC = '"+PlsPtuGet("CD_SERVICO",aItens[nI])+ "' "        
                      cSql += " AND BLE_PRINCI = '1' "
                      cSql += " AND BLD.D_E_L_E_T_ <> '*' " 
                      cSql += " AND BLE.D_E_L_E_T_ <> '*' "   
            
                      cSql := ChangeQuery(cSql)  
                      dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"TmpPac",.T.,.F.)   
    
                      TmpPac->(DbGotop())
                      While !TmpPac->( Eof() )
                          cCodPro := Alltrim(TmpPac->BLD_CODPRO)
                          TmpPac->( dbSkip() )
                      EndDo
                      TmpPac->( dbClosearea() )
	              EndIf
				  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				  //Ё Nova Matriz															   Ё
				  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			      AaDd(aIte,{})
			      AaDd(aIte[nI],{"SEQMOV",StrZero(nI,3) })
			      AaDd(aIte[nI],{"CODPAD",cCodPad })
			      AaDd(aIte[nI],{"CODPRO",cCodPro })
			      AaDd(aIte[nI],{"QTD",nQtd })
			      AaDd(aIte[nI],{"QTDAUT",nQtd }) 
				  AaDd(aIte[nI],{"DSEVENTO",PlsPtuGet("DSEVENTO",aItens[nI]) })
			      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				  //Ё Novos campos PTU 5.0 - Integra com a TISS 3.00.00     				   Ё
				  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			      AaDd(aIte[nI],{"TP_ORDEM",PlsPtuGet("TP_ORDEM",aItens[nI]) })
				  AaDd(aIte[nI],{"CD_ANVISA",PlsPtuGet("CD_ANVISA",aItens[nI]) })
				  AaDd(aIte[nI],{"CD_REF_FAB",PlsPtuGet("CD_REF_FAB",aItens[nI]) })
				  AaDd(aIte[nI],{"CD_VIA_ADM",PlsPtuGet("CD_VIA_ADM",aItens[nI]) })
				  AaDd(aIte[nI],{"QT_FREQUEN",Val(PlsPtuGet("QT_FREQUEN",aItens[nI])) })  
				  AaDd(aIte[nI],{"TP_ANEXO",PlsPtuGet("TP_ANEXO",aItens[nI]) })
				  If PlsPtuGet("ID_PACOTE",aItens[nI]) == "S"
				      AaDd(aIte[nI],{"PACOTE","1" }) 	
                  Endif 
                  
              	  // Novos campos PTU 6.0 - Integra com a TISS 3.03.00
			      AaDd(aIte[nI],{"SQ_ITEM",Strzero(Val(PlsPtuGet("SQ_ITEM",aItens[nI])),2) })  
			      
			      If lA1100
			          Aadd(aIte[nI],{"ID_RESPWSD",PlsPtuGet("ID_RESPWSD",aItens[nI])})  
			          Aadd(aIte[nI],{"CD_MENS_ER",PlsPtuGet("CD_MENS_ER",aItens[nI])})       
			      EndIf
				  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				  //Ё Seek																		   |
				  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				  BR8->(DbSetOrder(1))
				  If BR8->( MsSeek(xFilial("BR8")+cCodPad+cCodPro) )
					 //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					 //Ё0=Procedimento							(0=AMB)						 		  |
					 //Ё1=Material	    						(2=Material)				 		  |
					 //Ё2=Medicamento							(3=Medicamento)				 		  |
					 //Ё3=Taxas									(1=Hospitalar)				 		  |
					 //Ё4=Diarias								(1=Hospitalar)				 		  |
					 //Ё5=Ortese/Protese						(1=Hospitalar)				 	      |
					 //Ё6=Pacote 								(1=Hospitalar)				 		  |
					 //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				     TpTab := Iif(BR8->BR8_TPPROC=='0' .Or. BR8->BR8_TPPROC==' ','0',Iif(BR8->BR8_TPPROC=='1','2',Iif(BR8->BR8_TPPROC=='2','3',Iif(BR8->BR8_TPPROC=='6','4','1') ) ) )
					 //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					 //Ё Se for diraria e uma internacao											  |
					 //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					 If BR8->BR8_TPPROC == '4' .And. !lEvoSadt
						lIntern := .T.
						cTipo	:= "3"
					    cDescTran := "INTERNACAO"
	 				 EndIf   
				  EndIf   
				  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				  //Ё se e procedimento cirurgico											   Ё
				  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	  		      AaDd(aIte[nI],{"PROCCI",If(BR8->BR8_TIPEVE$"2,3","1","0") })
				  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				  //Ё Mostra o Log															   Ё
				  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				  PlsPtuLog("CD_SERVICO => "+PlsPtuGet("CD_SERVICO",aItens[nI])+' - '+PlsPtuGet("QT_SERVICO",aItens[nI]) )
				  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				  //Ё Tipo do evento 1=Clinico;2=Cirurgico;3=Ambos						       Ё
				  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				  If cVerPtuOn >= "50"
				      Do Case
				          Case PlsPtuGet("TP_INTERNA",aDados) == "1" //1 = InternaГЦo ClМnica
				              cTipInt := "1"	
					      Case PlsPtuGet("TP_INTERNA",aDados) == "2" //2 = InternaГЦo CirЗrgica 
				              cTipInt := "2"	
					      Case PlsPtuGet("TP_INTERNA",aDados) == "3" //3 = InternaГЦo ObstИtrica
				              cTipInt := "3"	
  				          Case PlsPtuGet("TP_INTERNA",aDados) == "6" //6 = InternaГЦo PediАtrica
				              cTipInt := "4"	
						  Case PlsPtuGet("TP_INTERNA",aDados) == "7" //7 = InternaГЦo PsiquiАtrica
				              cTipInt := "5"	
					  EndCase
				  Else
					  If BR8->BR8_TIPEVE == "2"
					     cTipInt := "2"
					  EndIf
				  EndIf
				  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				  //Ё Informa o codigo da transacao para tratativa de complemento		       Ё
				  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				  AaDd(aIte[nI],{"TRAITEPTU",cTranOri})      
				  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				  //Ё Decricao do OPME                                            		       Ё
				  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				  If !Empty(PlsPtuGet(cTagOPME,aItens[nI]))   //Descricao do procedimento de ortese/protese e material  
				     AaDd(aIte[nI],{"DESCOPME",PlsPtuGet(cTagOPME,aItens[nI])})                  
		 	         AaDd(aOpme,{PlsPtuGet("CD_SERVICO",aItens[nI]),PlsPtuGet(cTagOPME,aItens[nI])})        
				 	 AaDd(aIte[nI],{"VLRAPR", Val(PlsPtuGet("VL_SERVICO",aItens[nI]))/IIf(lPTUOn60,1,100) /nQtd})
				  EndIf
				  
	  		   Next                          
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Implementa qtd de diarias para internacao								Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   PlsPtuPut("TPEVEN",cTipInt,aDados)
			   PlsPtuPut("INTERN",lIntern,aDados)
			   PlsPtuPut("TIPO",cTipo,aDados)
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Verifica se a solicitando esta com o codigo de transacao repetido 		    Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
               If !lNMonit .And. VerReenvio(cTranOri+Space( TamSX3("B0S_NUMSEQ")[1]-Len(cTranOri) ),cTpTran,cOpeSol)
                   If PlsAliasExi("B93")
                       DelTranB93(cOpeSol,cTpTran,cTranOri) 
                   EndIf    
                   Return
	           EndIf
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Entra no processo de autorizacao 										Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   PlsPtuLog("***********************************")
			   PlsPtuLog("INICIO DA AUTORIZACAO - ( "+cDescTran+" )")
			   PlsPtuLog("***********************************")
			   PlsPtuLog("Processando.....")
			   
			   if !lNMonit
			   		PlsPtuLog("***********************************")
			   		PlsPtuLog("Gerando Resposta Monitoramento     ")
			   endIf	
			  
			   cTmpPro 	:= Time()
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Vai processar somente se nao for uma acao de monitoramento			    Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   if !lNMonit
			   	   
			   	   //somente se nao for uma order de servico de internacao
			   	   if !lConfOSInt	
			   	   		aRet := PLSXAUTP(aDados,aIte)
			   	   endIf		
			   	   
			   	   //Gera guia de anexo se houver
			       if lAnexo .and. PlsAliasExi("B4A")
			       	   
			       	   nPosAnexo := ascan(aIte[1], {|X|, X[1] == 'TP_ANEXO'})
				       aIte 	 := aSort(aIte,,, { |x, y|  x[nPosAnexo,2] < y[nPosAnexo,2] })
				       cOld		 := '0'
				       aIteAnexo := {}
				        
				       for nI := 1 to len(aIte)
				       
				        	cTpAnexo := PlsPtuGet("TP_ANEXO",aIte[nI])
				        	
				        	if cTpAnexo $ "1,2,3"
				        	
				        		if cTpAnexo <> cOld
				        			
				        			cOld := cTpAnexo
				        			
				        			if len(aIteAnexo)>0
				        				PLANEPTUON(aDados,aIteAnexo,aQuimio,aRadio,aRet[2],dDataAt)
				        			endIf	
				        			
				        			aIteAnexo := {}
				        		endIf
				        	
				        		aadd(aIteANexo,aIte[nI])
				        		
				            endIf
				            
		               next
		               
		               if len(aIteAnexo)>0
		               		PLANEPTUON(aDados,aIteAnexo,aQuimio,aRadio,aRet[2],dDataAt)
		               endIf
		               
				   endIf	   
			   else      
			       aCriticas 	:= {}	                      
			       aEventosNeg 	:= {}
			       
			       PLSPOSGLO(PLSINTPAD(),__aCdCri011[1],__aCdCri011[2])  
				   AaDd( aCriticas,{"001",__aCdCri011[1],PLSBCTDESC(),cCodPad,cCodPro} )
				   AaDd( aEventosNeg,{"001",cCodPad,cCodPro,0,"",0} )				   
				   
				   aRet := {	.F.,; 			// 1
								"",;   			// 2
								"",;			// 3
								aCriticas,; 	// 4
								{},;        	// 5
								aEventosNeg,;   // 6
								0,;             // 7
								"",;            // 8
								"",;            // 9
								{}}             // 10
			   endIf
			   	   
			   PlsPtuLog("***********************************")
			   PlsPtuLog("Tempo de processamento : "+ElapTime(cTmpPro,Time())+" (Inicio: "+cTmpPro+" Fim : "+Time()+" )")
			   PlsPtuLog("***********************************")
			   PlsPtuLog("INICIO DA RESPOSTA")
			   PlsPtuLog("***********************************")
				If lPTUOn60
					PlsPtuPut("CD_TRANS","00501",aDados)
				EndIf
		       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Gravacao do arquivo de solicitacoes de ptu online BSA					|
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   If !lNMonit
				   PLSGrvIEOL(aDados,aIte,AllTrim(cTranOri),cOpeSol)
				   PlsPtuPut("DT_VALIDAD",Dtos(aRet[14]),aDados) 
		   		   PlsPtuPut("NR_VERSAO",Iif(lPTUOn60,"060","050"),aDados)
				   PlsPtuPut("DT_NASC",DtoS(BA1->BA1_DATNAS),aDados)
			  	   PlsPtuPut("TP_SEXO",IIF(BA1->BA1_SEXO=="1","1","3"),aDados)				   
			   EndIf	   
			   
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Ponto de entrada para troca de procedimento							    Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды     
			   If ExistBlock("PLPTUITE")          
			       For nX := 1 to Len (aRet[4])   
      		           aPlPtuIte := ExecBlock("PLPTUITE",.F.,.F.,{aRet[4][nX][5],"RECSAI","",NIL,aRet[4][nX][4],cTranOri,nil})
                       aRet[4][nX][5] := aPlPtuIte[2]
                   Next    
               Else
               	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			       //Ё De-Para AMB/CBHPM para ajuste de criticas    							Ё
			       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	      
			       If lConverProc .And. len(aRet[4]) > 0
			           For nX := 1 to Len (aRet[4])   
			               PLBusProTab(aRet[4][nX][5],.F.,,,lConverProc,,,cCodPad,cCodPad2)					
					       If BR8->(Found()) 				  
					           aRet[4][nX][5] := Alltrim(BR8->BR8_CODPSA)
					       EndIf				          
			           Next
			       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   			   //Ё Utiliza o De/Para BR8_CODEDI ou tabela B1M							    Ё
	               //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды       
			       ElseIf GetNewPar("MV_PTDPION","0") == "1"
			           For nX := 1 to Len (aRet[4])   
			                aRet[4][nX][5] := PLDeParINT(cCodPad,aRet[4][nX][5],dDataAt,,"E") 						
			           Next
			       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   			   //Ё Realiza De/Para com a tabela de terminologias TISS BTU                   Ё
	               //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды           
			       ElseIf GetNewPar("MV_PTDPION","0") == "2"
			           For nX := 1 to Len (aRet[4])   
			               aRetBTU := PTUDePaBTU(nil,aRet[4][nX][5],aRet[4][nX][4],.F.,.T.)				
			               If len(aRetBTU) > 0
			                   aRet[4][nX][5] := aRetBTU[2]	
			               EndIf
			           Next 
			       EndIf
			   EndIf    
			If cTpTran $ '00600-00605-00404' .And. !lNMonit
			  If (nPos := aScan(aDados,{|x|x[1] == "NM_BENEF"})) > 0
				  If Empty (aDados[nPos][2]) 
						aDados[nPos][2]:=cNomUsr
				  EndIf
				EndIf 	
			EndIf				
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Retorna o numero da senha/transacao  									Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   If cTpTran == "00600"     
				PlsPtuPut("NR_IDENT_D",Strzero(Val(aRet[3]),10),aDados)
			  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Tipo de acomodacao														Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If !lNMonit
				   		PlsPtuPut("TP_ACOMODA",IIf(ValType(aRet[10])=="A",aRet[10][1],"X"),aDados)
					Else
						PlsPtuPut("TP_ACOMODA",Space(1)+"A",aDados)
					EndIf

			   ElseIf cTpTran == "00605" 
			   
					cSql := " SELECT BQV_NRAOPE FROM "+RetSqlName("BQV")
				   cSql += " WHERE BQV_FILIAL = '"+xFilial("BQV") +"' "
				   cSql += " AND BQV_NRTROL = '"+IIF(lPTUOn60,PadL(PlsPtuGet("NR_IDENT_O",aDados),10,"0"),PlsPtuGet("NR_IDENT_O",aDados))+"' "
                   cSql += " AND D_E_L_E_T_ <> '*' "    
                   
                   cSql := ChangeQuery(cSql)  
                   dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"TmpBQV",.T.,.F.)   
    
					TmpBQV->(DbGotop())
					While !TmpBQV->( Eof() )
						If !Empty(TmpBQV-> BQV_NRAOPE) .And. Val(TmpBQV-> BQV_NRAOPE) <> 0
							cSenhaAut := TmpBQV-> BQV_NRAOPE
							Exit
						EndIf
						TmpBQV->( DbSkip() )
					EndDo
					TmpBQV->( dbClosearea() )
                   
                   PlsPtuPut("NR_IDENT_D",Strzero(Val(cSenhaAut),10),aDados)
			       
               EndIf       
               //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Tipo de acomodacao														Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
               If !lNMonit
                   PlsPtuPut("TP_ACOMODA",IIf(ValType(aRet[10])=="A",aRet[10][1],"X"),aDados)
               Else
                   PlsPtuPut("TP_ACOMODA",Space(1)+"A",aDados) 
               EndIf
               PlsPtuPut("TP_AUTORIZ","1",aDados)      
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Se Autorizado ou Nao														Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   cAt := Iif(aRet[1],"2","1")
		 	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		       //Ё Ajusta Criticas															Ё
		       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   If Len(aRet[4]) > 0                                                         
			      For nI := 1 To Len(aRet[4])
			          If !Empty(aRet[4,nI,2])
					 	  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					      //Ё se nao existe a sequencia e a critica									   Ё
					      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				          If aScan( aRetCri, { |x| ( x[2]+x[4] ) == ( aRet[4,nI,2]+aRet[4,nI,5] ) } ) == 0 
						     AaDd( aRetCri,{aRet[4,nI,1],aRet[4,nI,2],aRet[4,nI,3],aRet[4,nI,5],IIf(len(aRet[4,ni])>7 .And. aRet[4,nI,8,1],aRet[4,nI,8,2],"") } )
						  EndIf    
				      EndIf    
			      Next
			   EndIf       
		 	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		       //Ё Novas regras PTU Online 3.5, casos que vao para auditoria:   			Ё  
		       //Ё - OPME preenchido                                                        Ё
		       //Ё - Procedimento de Alto Custo                                             Ё
		       //Ё - Data de atendimento diferente da Database                              Ё
		       //Ё - Procedimento do tipo pacote (TP_TABELA "4")                            Ё
		       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   If (aScan(aRetCri,{ |x| x[2] == __aCdCri203[1]} ) > 0  .Or. ;				//OPME
			       aScan(aRetCri,{ |x| x[2] == __aCdCri104[1]} ) > 0  .Or. ;				//Alto Custo  
			       aScan(aRetCri,{ |x| x[2] == __aCdCri106[1]} ) > 0  .Or. ;				//Data de Atendimento diferente
			       aScan(aRetCri,{ |x| x[2] == __aCdCri200[1]} ) > 0  .Or. ;				//Pacote
			       aScan(aRetCri,{ |x| x[2] == __aCdCri202[1]} ) > 0) .And. !lA1100//DS_OBSERVA informado
			      
			      lAudito := .T.
			      cAt 	  := "3"                                                                          
			   EndIf
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Verifico se tem alguma critica que manda para auditoria 					Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   If cAt <> "3" .And. Len(aRetCri) > 0 .And. BCT->( FieldPos("BCT_AUDITO") ) > 0 
				  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				  //Ё Ordena																   Ё
				  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
			      BCT->( DbSetOrder(1) ) //BCT_FILIAL + BCT_CODOPE + BCT_PROPRI + BCT_CODGLO
			      For nX := 1 To Len(aRetCri)
			      	 //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				  	 //Ё Verifica se ha resposta ja definida (solicitacao valor inferior a 6 cons.Ё
				  	 //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
			      	  If !Empty(aRetCri[nX,5] ) 
			      	  	  If aRetCri[nX,5] == "1"			
				   	          lAudito := .T.
							  cAt     := "3"
						      Exit  
						  EndIf    
					  Else
					  	  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		       			  //Ё Verifico se e Auditoria ou Empresa							 		   Ё
   	                      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   		      If (aRetCri[nX,2] == __aCdCri051[1] .Or. aRetCri[nX,2] == __aCdCri052[1]) .And. !lA1100
			                  If aScan(aRetCri,{ |x| x[2] == __aCdCri051[1]} ) > 0
		                          lAudito := .T.
		                      Else
					              lAudEmp := .T.
				              EndIf                  
				              cAt := "3"
			              EndIf
			   
					      If BCT->( MsSeek( xFilial("BCT")+PlsIntPad()+aRetCri[nX,2] ) ) .And. !lA1100 .And. !lAudEmp
					         If BCT->BCT_AUDITO == "1"
					            lAudito := .T.
								cAt 	:= "3"
					            Exit
					         EndIf
					      EndIf     
					  EndIf    
			      Next
			   EndIf
		 	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		       //Ё Limpa a critica															Ё
		       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   cCodCri := ""
		 	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		       //Ё Atualiza a critica do cabecalho											Ё
		       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		       If Len(aRetCri) > 0 .And. cAt <> "2"
			 	  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			      //Ё For de criticas														   Ё
			      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		          For nJ := 1 To 5
				 	  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				      //Ё Pega a Critica														   Ё
				      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					  If nJ <= Len(aRetCri)   
			             cCodCri := aRetCri[nJ,2]
			          EndIf   
				 	  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				      //Ё Verifica se e critica de outro procedimento							   Ё
				      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		              If nJ <= Len(aRetCri) .And. aScan( aRetGer , { |x| x == cCodCri } ) == 0 
					 	 //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					     //Ё Verifica se e auditoria ou autorizacao empresa							  Ё
					     //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			      	     If lAudito
					      	 cAt := "4"
					     ElseIf lAudEmp
					      	 cAt := "3"
					     Else
					      	 cAt := "1"
					     EndIf
					 	 //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					     //Ё Se for critica de cabecalho mostra										  Ё
					     //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						 If lCriCab
							PlsPtuLog( "CRITICA =>" + AllTrim( RetCodEdi(cCodCri) + " - " + AllTrim( Upper( aRetCri[nJ,3] ) ) ) )					 
							If RetCodEdi(cCodCri) == '0000'
							    PlsPtuLog("AJUSTE CRITICA => SISTEMA - " + AllTrim( cCodCri ) + " PTU - CAMPO BCT_CODED2 - " + RetCodEdi(cCodCri) )					 
							EndIf    
						 EndIf
		              EndIf
	   				  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				      //Ё Para nao repetir a critica											   Ё
				      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		              AaDd(aRetGer,cCodCri)
		          Next
			   EndIf  
		 	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		       //Ё Limpa para os itens														Ё
		       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   cCodCri := ""	                                
			   cAtIt   := ""	
		 	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		       //Ё For para atualizacao dos itens (procedimentos)						    Ё
		       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   	       If lAudito .Or. lAudEmp
	   	           If lAudito
	 			      cCodCri := __aCdCri051[1]
			 		  cDesCri := PLSBCTDESC()
					  cAt     := "4"
				   Else   
	     		  	  cCodCri := __aCdCri052[1]
				      cDesCri := PLSBCTDESC()
			      	  cAt     := "3"
	               EndIf
		 	       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		    	   //Ё Itens																	Ё
		      	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			       nOpme := 1
			       For nI := 1 to Len(aItens)  
			           //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				       //Ё Atualizo a descricao do servico								            Ё
				       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				       If Len(aOpme)>0 .And. Alltrim(aOpme[nOpme][1]) == Alltrim(PlsPtuGet("CD_SERVICO",aItens[nI]))
				           PlsPtuPut("DS_SERVICO",aOpme[nOpme][2],aItens[nI]) //Descricao do procedimento  
				      	   If nOpme <len(aOpme)
				      	       nOpme ++
				      	   Endif    
				       Else 
				           //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   			   //Ё Ponto de entrada para troca de procedimento							    Ё
			               //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды     
			               If ExistBlock("PLPTUITE")          
			           	       aPlPtuIte := ExecBlock("PLPTUITE",.F.,.F.,{PlsPtuGet("CD_SERVICO",aItens[nI]),"RECDES","",PlsPtuGet("TP_TABELA",aItens[nI]),nil,cTranOri,nil})
                               PlsPtuPut("DS_SERVICO",PadR(aPlPtuIte[3],80),aItens[nI])
                           Else
                           	   BR8->(DbSetOrder(1)) 
							   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   			   //Ё Utiliza o De/Para BR8_CODEDI ou tabela B1M							    Ё
				               //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды       
                           	   If GetNewPar("MV_PTDPION","0") == "1"  
                           	                                             
                           	   	   PLBusProTab(PlsPtuGet("CD_SERVICO",aItens[nI]),.F.,,dDataAt,,,,,)
                           	   	    
                           	       If BR8->(Found())
                           	           PlsPtuPut("DS_SERVICO",PadR(BR8->BR8_DESCRI,80),aItens[nI]) //Descricao do procedimento    	
                           	           If BR8->(FieldPos("BR8_OBSEDI")) > 0 .And. !Empty(BR8->BR8_OBSEDI)
				               		       aAdd(aObsReturn,Alltrim(BR8->BR8_OBSEDI))
				                       EndIf   	
                           	       Else  
                           	       	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					   			       //Ё Se nao achou o De/Para, faz a pesquisa normal do sistema        		    Ё
					                   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   		
                           	           If BR8->(DbSeek(xFilial("BR8")+IIf(lConverProc,cCodPad2,cCodPad)+PlsPtuGet("CD_SERVICO",aItens[nI]))) 	
				                  	       PlsPtuPut("DS_SERVICO",PadR(BR8->BR8_DESCRI,80),aItens[nI]) //Descricao do procedimento
				                  	       If BR8->(FieldPos("BR8_OBSEDI")) > 0 .And. !Empty(BR8->BR8_OBSEDI)
				                       	       aAdd(aObsReturn,Alltrim(BR8->BR8_OBSEDI))
				                   	       EndIf
				               		   Else
				               	           PlsPtuPut("DS_SERVICO",PadR("PROCEDIMENTO INEXISTENTE",80),aItens[nI]) //Descricao do procedimento
      				               	   EndIf    	
                           	       EndIf  
                           	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   			   //Ё Utiliza o De/Para BR8_CODEDI ou tabela BTU							    Ё
				               //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды       
                           	   ElseIf GetNewPar("MV_PTDPION","0") == "2"
                           	       aRetBTU := PTUDePaBTU(PlsPtuGet("TP_TABELA",aItens[nI]),PlsPtuGet("CD_SERVICO",aItens[nI]),,.T.)				
			               		   If len(aRetBTU) > 0
			                           PlsPtuPut("DS_SERVICO",PadR(Alltrim(aRetBTU[3]),80),aItens[nI]) //Descricao do procedimento 	
			                       Else
			                           //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					   			       //Ё Se nao achou o De/Para, faz a pesquisa normal do sistema        		    Ё
					                   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   		
                           	           If BR8->(DbSeek(xFilial("BR8")+IIf(lConverProc,cCodPad2,cCodPad)+PlsPtuGet("CD_SERVICO",aItens[nI]))) 	
				                  	       PlsPtuPut("DS_SERVICO",PadR(BR8->BR8_DESCRI,80),aItens[nI]) //Descricao do procedimento
				                  	       If BR8->(FieldPos("BR8_OBSEDI")) > 0 .And. !Empty(BR8->BR8_OBSEDI)
				                               aAdd(aObsReturn,Alltrim(BR8->BR8_OBSEDI))
				                   		   EndIf
				               		   Else
				               	           PlsPtuPut("DS_SERVICO",PadR("PROCEDIMENTO INEXISTENTE",80),aItens[nI]) //Descricao do procedimento
      				               	   EndIf    	
                           	       EndIf      
                           	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   			   //Ё Faz a pesquisa normal do sistema              						    Ё
				               //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды       
                           	   ElseIf BR8->(DbSeek(xFilial("BR8")+IIf(lConverProc,cCodPad2,cCodPad)+PlsPtuGet("CD_SERVICO",aItens[nI]))) 	
				                   PlsPtuPut("DS_SERVICO",PadR(BR8->BR8_DESCRI,80),aItens[nI]) //Descricao do procedimento
				                   If BR8->(FieldPos("BR8_OBSEDI")) > 0 .And. !Empty(BR8->BR8_OBSEDI)
				                       aAdd(aObsReturn,Alltrim(BR8->BR8_OBSEDI))
				                   EndIf
				               Else
				               	   PlsPtuPut("DS_SERVICO",PadR("PROCEDIMENTO INEXISTENTE",80),aItens[nI]) //Descricao do procedimento
				               EndIf    
				           EndIf
					   EndIf          
					 
			           lFirst := .T.
				  	   For nJ := 1 To 5 
					     //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					     //Ё Criticas do procedimento												  Ё
					     //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						 //NOVA REGRA -> SEGUNDO A UNIMED, NAO ENVIAR CODIGO DE CRITICA QUANDO FOR ENVIADO A GUIA A AUDITORIA
						 PlsPtuPut("CD_MENS_E"+AllTrim(Str(nJ)),'0000',aItens[nI])  //ANTIGA REGRA -> PlsPtuPut("CD_MENS_E"+AllTrim(Str(nJ)),RetCodEdi(cCodCri),aItens[nI])			Codigo da Critica   
						 				 
						 If RetCodEdi(cCodCri) == '0000'
						 	PlsPtuLog("AJUSTE CRITICA => SISTEMA - " + AllTrim( cCodCri ) + " PTU - CAMPO BCT_CODED2 - " + RetCodEdi(cCodCri) )					 
						 EndIf    
					     //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					     //Ё Mostra o log															  Ё
					     //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
					     If lFirst
						    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						    //Ё Se nao tiver na matriz de criticas 										 Ё
						    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  	
				 	   	    If aScan(aRetCri,{ |x| x[4] == PlsPtuGet( "CD_SERVICO",aItens[nI] ) } ) == 0
						 	   PlsPtuLog("SERVICO =>" + IIf(lConverProc,cCodPad2,cCodPad) + '-' + AllTrim( PlsPtuGet("CD_SERVICO",aItens[nI] ) ) + " - AUTORIZADO" ) 
					        Else
						 	   PlsPtuLog("SERVICO =>" + IIf(lConverProc,cCodPad2,cCodPad) + '-' + AllTrim( PlsPtuGet( "CD_SERVICO",aItens[nI] ) ) + " - " + Upper( AllTrim( PlsPtuGet("DS_SERVICO",aItens[nI] ) )+ " - NEGADO - " + AllTrim( PlsPtuGet( "CD_MENS_E"+AllTrim( Str(nJ) ),aItens[nI] ) ) ) )
						 	EndIf
					        lFirst := .F.
						 EndIf    
			       	   Next
				       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				       //Ё Se autorizou ou nao													    Ё
				       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			           PlsPtuPut("ID_AUTORIZ",cAt,aItens[nI])
			           If cAt <> '2' .And. !Empty(cAt)
					   	   PlsPtuPut("NR_IDENT_D","",aDados)
					   EndIf
			       Next
	   	       Else
			       nOpme := 1
			       For nI := 1 to Len(aItens)
			 	       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			    	   //Ё Pega a posicao do procedimento negado									Ё
			      	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			 	   	   nPosCri   := aScan(aRetCri,{ |x| Alltrim(x[4]) == Alltrim(PlsPtuGet( "CD_SERVICO",aItens[nI] )) } )
		      	       lCriticou := .F.
			 	       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			    	   //Ё Atualizo a descricao do servico								    		Ё
			      	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			      	   If Len(aOpme) >0 .And. Alltrim(aOpme[nOpme][1]) == Alltrim(PlsPtuGet("CD_SERVICO",aItens[nI]))
				           PlsPtuPut("DS_SERVICO",aOpme[nOpme][2],aItens[nI]) //Descricao do procedimento  
				      	   If nOpme <len(aOpme)
				      	       nOpme ++
				      	   Endif    
				       Else
				           If ExistBlock("PLPTUITE")          
			           	       aPlPtuIte := ExecBlock("PLPTUITE",.F.,.F.,{PlsPtuGet("CD_SERVICO",aItens[nI]),"RECDES","",nil,nil,cTranOri,nil})
                               PlsPtuPut("DS_SERVICO",PadR(aPlPtuIte[3],80),aItens[nI])
                           Else
                           	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   			   //Ё Utiliza o De/Para BR8_CODEDI ou tabela B1M							    Ё
				               //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды       
                           	   If GetNewPar("MV_PTDPION","0") == "1"                                            
                           	   	   PLBusProTab(PlsPtuGet("CD_SERVICO",aItens[nI]),.F.,,dDataAt,,,,,) 
                           	       If BR8->(Found())
                           	           PlsPtuPut("DS_SERVICO",PadR(BR8->BR8_DESCRI,80),aItens[nI]) //Descricao do procedimento    	
                           	           If BR8->(FieldPos("BR8_OBSEDI")) > 0 .And. !Empty(BR8->BR8_OBSEDI)
				                           aAdd(aObsReturn,Alltrim(BR8->BR8_OBSEDI))
				                   	   EndIf    	
                           	       Else  
                           	       	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					   			       //Ё Se nao achou o De/Para, faz a pesquisa normal do sistema        		    Ё
					                   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   		
                           	           If BR8->(DbSeek(xFilial("BR8")+IIf(lConverProc,cCodPad2,cCodPad)+PlsPtuGet("CD_SERVICO",aItens[nI]))) 	
				                  	       PlsPtuPut("DS_SERVICO",PadR(BR8->BR8_DESCRI,80),aItens[nI]) //Descricao do procedimento
				                  	       If BR8->(FieldPos("BR8_OBSEDI")) > 0 .And. !Empty(BR8->BR8_OBSEDI)
				                               aAdd(aObsReturn,Alltrim(BR8->BR8_OBSEDI))
				                   	       EndIf    	
				               		   Else
				               	           PlsPtuPut("DS_SERVICO",PadR("PROCEDIMENTO INEXISTENTE",80),aItens[nI]) //Descricao do procedimento
      				               	   EndIf    	
                           	       EndIf  
                           	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   			   //Ё Realiza De/Para com a tabela de terminologias TISS BTU                   Ё
				               //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды      
                           	   ElseIf GetNewPar("MV_PTDPION","0") == "2"
                           	       aRetBTU := PTUDePaBTU(PlsPtuGet("TP_TABELA",aItens[nI]),PlsPtuGet("CD_SERVICO",aItens[nI]),,.T.)				
			               		   If len(aRetBTU) > 0
			                           PlsPtuPut("DS_SERVICO",PadR(Alltrim(aRetBTU[3]),80),aItens[nI]) //Descricao do procedimento 	
			                       Else
			                           //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					   			       //Ё Se nao achou o De/Para, faz a pesquisa normal do sistema        		    Ё
					                   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   		
                           	           If BR8->(DbSeek(xFilial("BR8")+IIf(lConverProc,cCodPad2,cCodPad)+PlsPtuGet("CD_SERVICO",aItens[nI]))) 	
				                  	       PlsPtuPut("DS_SERVICO",PadR(BR8->BR8_DESCRI,80),aItens[nI]) //Descricao do procedimento
				                  	       If BR8->(FieldPos("BR8_OBSEDI")) > 0 .And. !Empty(BR8->BR8_OBSEDI)
				                               aAdd(aObsReturn,Alltrim(BR8->BR8_OBSEDI))
				                   	       EndIf    	
				               		   Else
				               	           PlsPtuPut("DS_SERVICO",PadR("PROCEDIMENTO INEXISTENTE",80),aItens[nI]) //Descricao do procedimento
      				               	   EndIf    	
                           	       EndIf      
                           	   Else  
                         	   	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   			       //Ё Busca a descricao do evento                                    		    Ё
				                   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
	                               BR8->(DbSetOrder(1)) 
	                           	   If BR8->(DbSeek(xFilial("BR8")+IIf(lConverProc,cCodPad2,cCodPad)+PlsPtuGet("CD_SERVICO",aItens[nI]))) 	
					                   PlsPtuPut("DS_SERVICO",PadR(BR8->BR8_DESCRI,80),aItens[nI]) //Descricao do procedimento
					                   If BR8->(FieldPos("BR8_OBSEDI")) > 0 .And. !Empty(BR8->BR8_OBSEDI)
				                           aAdd(aObsReturn,Alltrim(BR8->BR8_OBSEDI))
				                   	   EndIf    	
					               Else
					               	   PlsPtuPut("DS_SERVICO",PadR("PROCEDIMENTO INEXISTENTE",80),aItens[nI]) //Descricao do procedimento
					               EndIf    
					           EndIf    
				           EndIf
					   EndIf
			      	   
			 	       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			    	   //Ё Se nao tiver critica para o procedimento									Ё
			      	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					   If nPosCri == 0 .And. !lCriCab
					   	  cAt := "2" 
					   EndIf	  
			 	       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			    	   //Ё Alimenta criticas													    Ё
			      	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			      	   If nPosCri > 0 .Or. lCriCab
			      	       lCriticou := .T.
					  	   For nJ := 1 To 5 
					 	     //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					    	 //Ё Negado																	  Ё
					      	 //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					      	 If nPosCri > 0 .Or. lCriCab
			           	        cAt := "1"
					      	 EndIf
						     //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						     //Ё Criticas do procedimento												  Ё
						     //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						     If nPosCri > 0
							     PlsPtuPut("CD_MENS_E"+AllTrim(Str(nJ)),RetCodEdi(aRetCri[nPosCri,2]),aItens[nI])	//Codigo da Critica
								 If RetCodEdi(aRetCri[nPosCri,2]) == '0000'
									 PlsPtuLog("AJUSTE CRITICA => SISTEMA - " + AllTrim(aRetCri[nPosCri,2]) + " PTU - CAMPO BCT_CODED2 - " + RetCodEdi(aRetCri[nPosCri,2]) )					 
								 EndIf    
							 ElseIf lCriCab
							     If nJ <= Len(aRetCri)
								     PlsPtuPut("CD_MENS_E"+AllTrim(Str(nJ)),RetCodEdi(aRetCri[nJ,2]),aItens[nI])	//Codigo da Critica
									 If RetCodEdi(aRetCri[nJ,2]) == '0000'
	     								 PlsPtuLog("AJUSTE CRITICA => SISTEMA - " + AllTrim(aRetCri[nJ,2]) + " PTU - CAMPO BCT_CODED2 - " + RetCodEdi(aRetCri[nJ,2]) )					 
									 EndIf    
								 EndIf    
							 EndIf    
						     //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						     //Ё Mostra o log															  Ё
						     //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
						     If !Empty( PlsPtuGet( "CD_MENS_E"+AllTrim( Str(nJ) ),aItens[nI] ) ) .And. !lCriCab
						 	     PlsPtuLog("SERVICO =>" +IIf(lConverProc,cCodPad2,cCodPad)+ '-' + AllTrim( PlsPtuGet( "CD_SERVICO",aItens[nI] ) ) + " - " + Upper( AllTrim( PlsPtuGet("DS_SERVICO",aItens[nI] ) ) + " - NEGADO - " + AllTrim( PlsPtuGet( "CD_MENS_E"+AllTrim( Str(nJ) ),aItens[nI] ) ) ) )
							 EndIf    
						     //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						     //Ё Altera o codigo do procedimento para nao pegar novamente				  Ё
						     //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						     If nPosCri > 0
							     aRetCri[nPosCri,4] := aRetCri[nPosCri,4]+'*'
							     aRetCri[nPosCri,1] := aRetCri[nPosCri,1]+'*'
							 EndIf 	 
						     //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						     //Ё Adiciona msg de critica  												  Ё
						     //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						     If nPosCri > 0
					 	   	     PlsPtuPut("DS_MENS_ES",Padr(aRetCri[nPosCri][3],500),aItens[nI])
							 EndIf     
						     //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						     //Ё Pega outra critica														  Ё
						     //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						     If nPosCri > 0
					 	   	     nPosCri := aScan(aRetCri,{ |x| x[4] == PlsPtuGet( "CD_SERVICO",aItens[nI] ) } )
							 EndIf    
				       	   Next
					   EndIf
				       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				       //Ё Se autorizou ou nao													    Ё
				       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			           PlsPtuPut("ID_AUTORIZ",cAt,aItens[nI])
				       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   	   //Ё Mostra log de Autorizacao											 	Ё
				   	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				   	   If cAt == "2" .Or. !lCriticou
				 	      PlsPtuLog("SERVICO =>" + IIf(lConverProc,cCodPad2,cCodPad) + '-' + AllTrim( PlsPtuGet("CD_SERVICO",aItens[nI] ) ) + " - AUTORIZADO" ) 
				       EndIf
			       Next
			   EndIf    
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Informa observacao para PTU 5.0  									    Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   If cVerPtuOn >= "50" .And. len(aObsReturn) > 0  
				   For nJ := 1 to len(aObsReturn)
				      cObsReturn := cObsReturn + aObsReturn[nJ]
				   Next  
			 	   PlsPtuPut("DS_LINHA_O",cObsReturn,aDados)   
			   EndIf
  			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Mostra Log 															    Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		       PlsPtuLog("")                                         		      
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Mostra Log 															    Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   Do Case
			      Case Len( aRet[4] ) == 0
				       PlsPtuLog("*** AUTORIZADO ***")                                      
				       cRetA1100 := "Autorizado"                                 
			      Case Len( aRet[4] ) > 0 .And. Len( aRet[5] ) > 0 .And. !lAudito .And. !lAudEmp
				       PlsPtuLog("*** AUTORIZADO PARCIAL ***")                                      
				       cRetA1100 := "Autorizado Parcial"                                   
				  Case (Len( aRet[4] ) > 0 .And. Len( aRet[5] ) == 0) .Or. lAudito .Or. lAudEmp
				       If cAt == "3" .Or. cAt == "4"
					       PlsPtuLog("*** AUTORIZADO PENDENTE DE (AUDITORIA OU AUTORIZACAO DA EMPRESA) ***")      
					       cRetA1100 := "Autorizado Pendente (Auditoria)"   
					   Else    
					       PlsPtuLog("*** NAO AUTORIZADO ***")
					       cRetA1100 := "NЦo Autorizado" 
					   EndIf    
			   EndCase                                            
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Carrega array de retorno para A1100  								    Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   If lA1100 .And. len (aRet) > 2 .And. ValType(aRet[2]) <> 'U' 	                                           
			       Aadd(aRetA1100,{aRet[2],cRetA1100})
			   EndIf
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Mostra Log															    Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   If Len(aRet[4]) > 0
		   			 PlsPtuLog("***") 
		   			 For nI := 1 to len(aRet[4])   
		   			 	If !Empty(aRet[4,nI,2])
		   			 		PlsPtuLog("*** CRITICA BCT -> "+aRet[4,nI,2]+" - "+aRet[4,nI,3])                                       
		   			 	EndIf
		   			 Next
                     PlsPtuLog("***")
			   EndIf
		   Else
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Mostra Log															    Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		       PlsPtuLog("VERIFICAR A RDA")
		 	   PlsPtuLog("*** NAO AUTORIZADO ***")
		 	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Implementa na matriz adados numero da transacao de retorno (mesma da solic.) Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		       PlsPtuPut("NR_IDENT_D",cTranOri,aDados)
		 	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Log da Rda																	Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		 	   PlsPtuLog(aRetRDA[2])           
	 	       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	    	   //Ё Negada																    Ё
	      	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		       For nI := 1 to Len(aItens)    
		       		
		       		cCodPro  	:= PlsPtuGet("CD_SERVICO",aItens[nI])
					cCodPad  	:= SubStr( GETMV("MV_PLSTBPD") ,1,2)
					
					BR8->(DbSetOrder(1))
					If BR8->( MsSeek(xFilial("BR8")+cCodPad+cCodPro) )
						PlsPtuPut("DS_SERVICO",Alltrim(BR8->BR8_DESCRI),aItens[nI])
					Else	
						PlsPtuPut("DS_SERVICO","EVENTO NAO ENCONTRADO",aItens[nI])
					EndIf    
				
		           PlsPtuPut("ID_AUTORIZ","1",aItens[nI])
		 	       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		    	   //Ё Critica																	Ё
		      	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				   PlsPtuPut("CD_MENS_E1","2041",aItens[1])
		       Next    
			   aRet := {aRetRDA[1]}  
			   
			   lGravaTran := .F.  
		   	   PlsPtuPut("TP_ACOMODA","X",aDados)    
			
		   EndIf              
	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Pega a resposta da auditoria	e prepara para enviar a 00209/00309  			  Ё
	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   Case cTpTran == "00404"
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Plsxmov																	Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	       PlsPtuPut("CHKREG",.F.,aDados)  // NAO CHECA REGRAS, POIS ERA AUDITORIA E FOI AUTORIZADO
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Mostra o Log																Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   PlsPtuLog("CD_TRANS   => "+Upper(PlsPtuGet("CD_TRANS",aDados)))
		   PlsPtuLog("TP_CLIENTE => "+PlsPtuGet("TP_CLIENTE",aDados))
		   PlsPtuLog("CD_UNI_ORI => "+PlsPtuGet("CD_UNI_ORI",aDados))
		   PlsPtuLog("CD_UNI_DES => "+PlsPtuGet("CD_UNI_DES",aDados))
		   PlsPtuLog("NR_IDENT_O => "+cTranOri)
		   PlsPtuLog("NR_IDENT_D => "+PlsPtuGet("NR_IDENT_D",aDados))
		   PlsPtuLog("DS_MENS_LI => "+PlsPtuGet("DS_LINHA_O",aDados))
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Pega a Transacao original												Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   cResRev  := PlsPtuGet("DS_LINHA_O",aDados)
		   
		   //esta pegando da bsa e nao da B0T
		   aDadSeq  	:= PlsGetBSA(cTranOri,PlsIntPad())
		   aDadosAux := aClone(aDadSeq[1])

           //Envia 804 se nao for auditoria
		   If PlsPtuGet("ID_ORDEM_S",aDadosAux) == 'S'
	      
		        //Busca BSA do solicitacao de Ordem de Servico      
		        aDados806 := PlsGetB0T(PlsPtuGet("NR_IDE_OS",aDadosAux),"00806",PlsIntPad(),2,"1")[1]
		        
		        cOpeSol   := PlsPtuGet("CD_UNI_SOL",aDados806)
		        aIteOS    := aItens
		        cSenhaOS  := PlsPtuGet("NR_IDENT_D",aDados)  
		        cDtValOS  := PlsPtuGet("DT_VALIDAD",aDados)
		        
		        If cOpeSol != cOpeDes .and. cOpeSol != PlsIntPad() 
			   		cTraOriOS 	:= PlsPtuGet("NR_IDE_OS",aDadosAux)
			   		cTraPrest 	:= IIF(lPTUOn60,PadL(PlsPtuGet("NR_IDENT_O",aDadosAux),13,"0"),PlsPtuGet("NR_IDENT_O",aDadosAux))				
			   		cTraOriBen 	:= cSenhaOs 
			   		l404Triang  := .T.
			   		
			   		aThreads := {}
 			 		StartJob("PTUAUTOSV6",GetEnvServer(),.F.,cEmpAnt,cFilAnt,aThreads,aDadosAux,aIteOS,cTraOriOS,cTraPrest,cTraOriBen,cDtValOS,cOpeSol) 
			   	EndIf	
		   EndIf
		  
		   For nI := 1 To Len(aDadSeq[1])
		       If AllTrim(aDadSeq[1,nI,1]) <> "CD_TRANS"
			      PlsPtuPut(aDadSeq[1,nI,1],PlsPtuGet(aDadSeq[1,nI,1],aDadSeq[1]),aDados)
			   EndIf   
		   Next
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Verifica se a solicitando esta com o codigo de transacao repetido 		    Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	       If VerReenvio(cTranOri+Space( TamSX3("B0S_NUMSEQ")[1]-Len(cTranOri) ),cTpTran,PlsPtuGet("CD_UNI_DES",aDados),2)
	           If PlsAliasExi("B93")
	               DelTranB93(cOpeSol,cTpTran,cTranOri) 
	           EndIf    
	           Return
	       EndIf        
	       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Verifica nome do usario                                       		    Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	       BA1->(DbSetOrder(5))
	       If BA1->(dbSeek(xFilial("BA1")+PlsPtuGet("CD_UNI_DES",aDados)+PlsPtuGet("USUARIO",aDados)))
	           cNomUsr := BA1->BA1_NOMUSR
	       EndIf    
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Pega e Mostra os procedimentos para processamento da resposta		    Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   PlsPtuLog("PROCEDIMENTOS")
		   PlsPtuLog("***********************************")
		   aIte := {}
		   
		   For nI := 1 to Len(aItens)
			  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			  //Ё Monta campos															   Ё
			  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			  cOldDesCri := ""
			  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			  //Ё Verifica se o registro enviado e do tipo pacote    					   Ё
			  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			  If PlsPtuGet("TP_TABELA",aItens[nI]) == "4"
			      cSql := " SELECT BLD_CODPRO FROM "+RetSqlName("BLD")+" BLD, "+RetSqlName("BLE")+" BLE WHERE "
                  cSql += "     BLD_FILIAL = '"+xFilial("BLD")+"' " 
                  cSql += " AND BLE_FILIAL = '"+xFilial("BLE")+"' "
                  cSql += " AND BLD_CODPRO = BLE_CODPRO "
                  cSql += " AND BLE_CODOPC = '"+PlsPtuGet("CD_SERVICO",aItens[nI])+ "' "        
                  cSql += " AND BLE_PRINCI = '1' "
                  cSql += " AND BLD.D_E_L_E_T_ <> '*' " 
                  cSql += " AND BLE.D_E_L_E_T_ <> '*' "   
            
                  cSql := ChangeQuery(cSql)  
                  dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"TmpPac",.T.,.F.)   
    
                  TmpPac->(DbGotop())
                  While !TmpPac->( Eof() )
                      cCodPro := Alltrim(TmpPac->BLD_CODPRO)
                      TmpPac->( dbSkip() )
                  EndDo
                  TmpPac->( dbClosearea() )
			  Else
		          cCodPro := PlsPtuGet("CD_SERVICO",aItens[nI])
		      EndIf    
			 
			  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			  //Ё Ponto de entrada para troca de procedimento							   Ё
			  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды     
			  If ExistBlock("PLPTUITE")
	      	      aPlPtuIte := ExecBlock("PLPTUITE",.F.,.F.,{cCodPro,"RECENT","",nil,nil,cTranOri,nil})
	              cCodPro := aPlPtuIte[2]
              Else
                  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			      //Ё Realiza De/Para AMB/CBHPM                  							   |
		          //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды    
			      If lConverProc
			          PLBusProTab(cCodPro,.F.,,,.T.,,,cCodPad2,cCodPad )					
    			      If BR8->(Found())  
				          cCodPro:= Alltrim(BR8->BR8_CODPSA)
			 	      Endif					     
			      EndIf        
   		          //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				  //Ё Realiza De/Para BR8_CODEDI ou tabela B1M 								   Ё
				  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
			      If GetNewPar("MV_PTDPION","0") == "1"
			          PLBusProTab(cCodPro,.F.,,dDataBase,,,,,) 		
					  If BR8->(Found()) 				  
					      cCodPad := BR8->BR8_CODPAD
						  cCodPro := Alltrim(BR8->BR8_CODPSA)
					  EndIf				 
				  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				  //Ё Realiza De/Para com a tabela de terminologias TISS BTU                   Ё
				  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
				  ElseIf GetNewPar("MV_PTDPION","0") == "2"
				      aRet := PTUDePaBTU(PlsPtuGet("TP_TABELA",aItens[nI]),cCodPro,,.T.)
				      If len(aRet) > 0
				          cCodPad := aRet[1]
					      cCodPro := aRet[2]
				      EndIf
				  EndIf    
			  EndIf  
			 //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   		 //Ё Na versao 5.0 itens das tabelas 1, 2 e 3 utiliza 03 inteiros e 04 decimais   |
	   		 //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			 If lPTUOn60
			   	  nQtd := Val(PlsPtuGet("QT_SERVICO",aItens[nI]) )
			  Else
				  nQtd := Val(Substr(PlsPtuGet("QT_SERVICO",aItens[nI]),1,4)+"."+Substr(PlsPtuGet("QT_SERVICO",aItens[nI]),5,4))
		      EndIf 
		         
			  cAutori := PlsPtuGet("ID_AUTORIZ",aItens[nI])
			  cSeq    := Strzero(Val(PlsPtuGet("SQ_ITEM",aItens[nI])),2)
			  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			  //Ё Nova Matriz para ajuste no be2										   Ё
			  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		      AaDd(aIte,{cCodPro,cAutori,nQtd,{},Alltrim(PlsPtuGet("DS_SERVICO",aItens[nI])),nil, Alltrim(PlsPtuGet("DS_MENS_ES",aItens[nI])),cSeq } )
			  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			  //Ё Mostra o Log															   Ё
			  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			  PlsPtuLog("CD_SERVICO => "+PlsPtuGet("CD_SERVICO",aItens[nI]) )
			  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			  //Ё Checa se nao foi autorizado											   Ё
			  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		      If cAutori <> "2"
			     //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			     //Ё Mostra as criticas														  |
			     //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				 For nFor := 1 To 5
				     //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				     //Ё Pendente Auditoria ou autorizacao empresa								  |
				     //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				     If cAutori == "3" .Or. cAutori == "4"
	   					 lUmAud	 := .T.                    
			             If cAutori == "3"
			                If PLSPOSGLO(PLSINTPAD(),__aCdCri052[1],__aCdCri052[2])
						       cCodCri := __aCdCri052[1]
				 			   cDesCri := PLSBCTDESC()
			 			    EndIf
			 			 Else
			                If PLSPOSGLO(PLSINTPAD(),__aCdCri051[1],__aCdCri051[2])
				 			   cCodCri := __aCdCri051[1]
			 				   cDesCri := PLSBCTDESC()
			 			    EndIf
			 			 EndIf	   
					     //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					     //Ё Se a critica estiver disabled											  |
					     //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			 			 If Empty(cCodCri)
			 				cCodCri := "999"
			 				cDesCri := "CRITICA DESABILITADA"
			 			 EndIf
				     //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				     //Ё Negado																	  |
				     //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		             ElseIf cAutori == "1"                             
						 lUmNeg	 := .T.                    
		                 cCodCri := PlsPtuGet("CD_MENS_E"+AllTrim(Str(nFor)),aItens[nI])
		                 cDesCri := ""
		                 If cCodCri <> "0000"
						 	 cDesCri := PlsRtcdCed(PlsIntPad(),cCodCri,3)
						 	 cCodCri := PlsRtcdCed(PlsIntPad(),cCodCri,4)  
							 If !Empty(cDesCri)
								PLSPtuLog( "CRITICA " + cDesCri ) 
							 EndIf   
						 EndIf	 
					 EndIf  	 
				     //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				     //Ё Implementa as criticas													  Ё
				     //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
				     If !Empty(cDesCri) .And. cDesCri <> cOldDesCri
						AaDd( aIte[nI,4] ,{cCodCri,cDesCri,cAutori,PlsPtuGet("CD_MENS_E"+AllTrim(Str(nFor)),aItens[nI])} )
						cOldDesCri := cDesCri
					 EndIf 	
				 Next
			  Else
			     lUmAut	:= .T.                    
		      EndIf	
		   Next   
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Vai processar a resposta													Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   PlsPtuLog("***********************************")
		   PlsPtuLog("INICIO DO PROCESSAMENTO")
		   PlsPtuLog("***********************************")
		   PlsPtuLog("Processando.....")
		   cTmpPro := Time()                                                            
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Processa	alteracao no cabecalho,item e critica da guia (bea,be2 e beg)   Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   cRet := PLSACOMP(cTranOri,cTranDes,cResRev,aIte,cTpTran,cOpeSol,PlsPtuGet("DT_VALIDAD",aDados),nil,l404Triang)   
		   
		   If !Empty(cRet) .And. SubStr(cRet,1,13) $ "FALHA ARQUIVO"
	    	   PlsPtuLog(cRet) 
	    	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	           //Ё lTimeOut e acionado quando ha um problema na composicao do arquivo       Ё
	           //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
	    	   lTimeOut   := .T.
	    	   lGravaTran := .F.
	           PlsPtuLog("***************************************************************************************")
		       PlsPtuLog("FORAM ENCONTRADOS PROBLEMAS NO ARQUIVO PROCESSADO")     
		       PlsPtuLog("Nao foi possivel gerar arquivo 00309 de resposta")
		       PlsPtuLog("***************************************************************************************")
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Monta o 00309 com o TP_IDENTIF invalido "2"							     Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
				cOpeDes 	:= PlsPtuGet("CD_UNI_DES",aDados)
				aDados	:= {}
				aItens   := {}
				PlsPtuPut("CD_TRANS","00309",aDados)
				PlsPtuPut("CD_UNI_DES",cOpeDes,aDados)
				PlsPtuPut("NR_IDENT_O",cTranOri,aDados)
				PlsPtuPut("NR_IDENT_D",cTranDes,aDados)
				PlsPtuPut("TP_IDENTIF",IIF(Empty(cRet),"1","2"),aDados)
	       Else
		       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		       //Ё Mostra Log															    Ё
		       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
			   PlsPtuLog("")                                      		   		 
			   If !Empty(cRet) 
			       PlsPtuLog(cRet) 
			       lGravaTran := .F.
			   EndIf                                      		   		 
		       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		       //Ё Verifica se algum ficou na auditoria ainda							    Ё
		       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
			   If Empty(cRet)
			       Do Case
			          Case lUmAut .And. !lUmNeg .And. !lUmAud
				    	   PlsPtuLog("*** AUTORIZADO ***")                                      		   		 
				    	   cAutori := "1"
			          Case lUmAut .And. lUmNeg .And. !lUmAud
				    	   PlsPtuLog("*** AUTORIZADO PARCIALMENTE ***")                                      		   		 
				    	   cAutori := "2"
			          Case !lUmAut .And. lUmNeg .And. !lUmAud
				           PlsPtuLog("*** NAO AUTORIZADO ***")                                      		   		 
					       cAutori := "3"
			          Case !lUmAut .And. !lUmNeg .And. lUmAud
					       PlsPtuLog("*** AUTORIZADO PENDENTE DE (AUDITORIA OU AUTORIZACAO DA EMPRESA) ***")      
				    	   cAutori := "4"
			       EndCase    
			   EndIf		 
		       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		       //Ё Msg																		Ё
		       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		       PlsPtuLog("***********************************")
		       PlsPtuLog("Tempo de processamento : "+ElapTime(cTmpPro,Time())+" (Inicio: "+cTmpPro+" Fim : "+Time()+" )")
		       PlsPtuLog("***********************************")
		       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		       //Ё Mostra Log																  Ё
		       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
		       PlsPtuLog("")      
		       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		       //Ё Vou gerar a resposta para a operadora com o registro 00209/00309			Ё
		       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		       PlsPtuLog("***********************************")
		       PlsPtuLog("GERANDO RESPOSTA 00309")
		       PlsPtuLog("***********************************")
		       PlsPtuLog("Processando.....")  
		   
		       cOpeDes 	:= PlsPtuGet("CD_UNI_DES",aDados) 
		       aDados	:= {}
               aItens   := {} 
               PlsPtuPut("CD_TRANS","00309",aDados)
               PlsPtuPut("CD_UNI_DES",cOpeDes,aDados)   
               PlsPtuPut("NR_IDENT_O",cTranOri,aDados)  
               PlsPtuPut("NR_IDENT_D",cTranDes,aDados)  
               PlsPtuPut("TP_IDENTIF",IIF(Empty(cRet),"1","2"),aDados)     
               //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		       //Ё Mostra o Log																Ё
		       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		       PlsPtuLog("CD_TRANS   => 00309")
		       PlsPtuLog("CD_UNI_ORI => "+PlsIntPad())
		       PlsPtuLog("CD_UNI_DES => "+cOpeDes)
		       PlsPtuLog("NR_IDENT_O => "+cTranOri)
		       PlsPtuLog("NR_IDENT_D => "+cTranDes)
		       PlsPtuLog("TP_IDENTIF => "+IIF(Empty(cRet),"1","2"))
               PlsPtuLog("***********************************")
		       PlsPtuLog("GERADA RESPOSTA 00309")
		       PlsPtuLog("***********************************")
		   EndIf
	
	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Decurso de prazo																  Ё
	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   Case cTpTran == "00700"
	   	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Mostra o Log																Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   cTpCliente := PlsPtuGet("TP_CLIENTE",aDados)
           cTranOri   := allTrim(PlsPtuGet("NR_IDENT_E",aDados))
           If lPTUOn60 
		       cOpeSol    := allTrim(PlsPtuGet("CD_UNI_ORI",aDados))
			   cOpeOri    := allTrim(PlsPtuGet("CD_UNI_DES",aDados))
		   Else
	 		   cOpeSol    := allTrim(PlsPtuGet("CD_UNI_DES",aDados))
	 		   cOpeOri    := allTrim(PlsPtuGet("CD_UNI_ORI",aDados))
     	   EndIf
        
      	   cOpeSol  := Strzero(Val(cOpeSol),4)
      	   cOpeOri  := Strzero(Val(cOpeOri),4)
    	   cTranOri := StrZero(Val(cTranOri),10)  
		   
		   PlsPtuLog("CD_TRANS   => "+Upper(PlsPtuGet("CD_TRANS",aDados)))
		   PlsPtuLog("TP_CLIENTE => "+PlsPtuGet("TP_CLIENTE",aDados))
		   PlsPtuLog("CD_UNI_ORI => "+PlsPtuGet("CD_UNI_ORI",aDados))
		   PlsPtuLog("CD_UNI_DES => "+PlsPtuGet("CD_UNI_DES",aDados))
		   PlsPtuLog("NR_IDENT_E => "+cTranOri)
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Vai processar a resposta													Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   PlsPtuLog("***********************************")
		   PlsPtuLog("INICIO DO PROCESSAMENTO")
		   PlsPtuLog("***********************************")
		   PlsPtuLog("Processando.....")
		   cTmpPro := Time() 
		   
		   BEA->( dbSetOrder(22) )//BEA_FILIAL+BEA_NRTROL+BEA_OPESOL
		   If BEA->( msSeek( xFilial("BEA") + cTranOri + Space( TamSX3("BEA_NRTROL")[1]-Len(cTranOri)) + cOpeSol ) )
		       cAliasCab := 'BEA'
		   Else
		       BE4->( dbSetOrder(10) )    
		       If BE4->( msSeek( xFilial("BE4") + cTranOri + Space( TamSX3("BE4_NRTROL")[1]-Len(cTranOri)) + cOpeSol ) )
		       		cAliasCab := 'BE4'
		       EndIf    
           EndIf   
           
	       aDados   := {}
           aItens   := {}
           
           //montando resposta
           PlsPtuPut("CD_TRANS","00309",aDados)
      	   PlsPtuPut("CD_UNI_ORI",cOpeSol,aDados)
	  	   PlsPtuPut("CD_UNI_DES",cOpeOri,aDados)
           PlsPtuPut("NR_IDENT_O",cTranOri,aDados)  
           PlsPtuPut("NR_IDENT_D",cTranOri,aDados)

           //log
           lGravaTran := .F.        
           PlsPtuLog("GERANDO RESPOSTA 00309")
           PlsPtuLog("***********************************")  
		   
		   if !empty(cAliasCab)
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Processa	alteracao no cabecalho,item e critica da guia (bea,be2 e beg)   Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   cTranDes := ''
			   cRet := PLSA090Dec(cAliasCab,cTranOri,Iif(lPTUOn60,cOpeSol,cOpeOri),@cTranDes)

		       //montando resposta
               PlsPtuPut("TP_IDENTIF",cRet,aDados)
               if cRet == '1'
               		PlsPtuPut("NR_IDENT_D",StrZero( Val( cTranDes ),10) ,aDados)      
               endIf	
               
               //log
		       PlsPtuLog("***********************************")
		       PlsPtuLog("Tempo de processamento : "+ElapTime(cTmpPro,Time())+" (Inicio: "+cTmpPro+" Fim : "+Time()+" )")
		       PlsPtuLog("***********************************")
		       PlsPtuLog("")      
		       PlsPtuLog("CD_TRANS   => 00309")
		       PlsPtuLog("TP_IDENTIF => "+cRet )
               PlsPtuLog("***********************************")
		       PlsPtuLog("GERADA RESPOSTA 00309")
		       PlsPtuLog("***********************************")
		   else
               PlsPtuLog("SOLICITACAO NAO ENCONTRADA, TRANSACAO ->" + cTranOri)
               PlsPtuLog("")
               
               //montando resposta
               PlsPtuPut("TP_IDENTIF","2",aDados)
		   endIf                                                           
	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Pega a resposta conclusao													  Ё
	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   Case cTpTran == "00309"
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Mostra o Log																Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   PlsPtuLog("CD_TRANS   => "+Upper( PlsPtuGet("CD_TRANS",aDados) ) )
		   PlsPtuLog("NR_IDENT_O => "+Upper( cTranOri ) )
		   PlsPtuLog("NR_IDENT_D => "+Upper( cTranDes ) )       
		   cTpResp := PlsPtuGet("TP_IDENTIF",aDados)
		   PlsPtuLog("TP_IDENTIF => "+cTpResp )       
		   PlsPtuLog("TRANSACAO - "+ Iif(cTpResp=='1','CANCELADA','CONFIRMADA') )
		   PlsPtuLog("***********************************")
		   PlsPtuLog("RECEBIMENTO DA CONCLUSAO")
		   PlsPtuLog("***********************************")
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Atualiza a guia															Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   aRetPtu 	:= PLSACOMC(cTranOri,cTranDes,"",{},cTpTran,cTpResp,,,cOpeSol) 
		   cRet 	:= aRetPtu[1]
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Mostra no log															Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   If !Empty(cRet)
			   PlsPtuLog(cRet)
		   EndIf
	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Solicitacao de revisao														  Ё
	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   Case cTpTran == "00302"
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Pega variaveis															Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   cResRev := PlsPtuGet("DS_MENS_LI",aDados)
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Mostra o Log																Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   PlsPtuLog("CD_TRANS   => "+Upper( PlsPtuGet( "CD_TRANS",aDados ) ) )
		   PlsPtuLog("NR_IDENT_O => "+Upper( cTranOri ) )
		   PlsPtuLog("NR_IDENT_D => "+Upper( cTranDes ) )       
		   PlsPtuLog("DS_MENS_LI => "+Upper( cResRev ) )       
		   
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Verifica se e um reenvio													Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   If VerReenvio(cTranOri,cTpTran,PlsPtuGet( "CD_UNI_ORI",aDados ),1)    
		       If PlsAliasExi("B93")
		           DelTranB93(cOpeSol,cTpTran,cTranOri) 
		       EndIf    
		       Return
		   Endif 
		         
		   PlsPtuLog("***********************************")
		   PlsPtuLog("RECEBIMENTO DO PEDIDO DE REVISAO")
		   PlsPtuLog("***********************************")
		   
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Nome do beneficiario para armazenar B0S e B0T                     		Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   BEA->(DbSetOrder(22))//BEA_FILIAL+BEA_NRTROL+BEA_OPESOL
		   If BEA->(DbSeek(xFilial("BEA") + cTranOri+Space( TamSX3("BEA_NRTROL")[1]-Len(cTranOri)) + cOpeSol))
		       cNomUsr := BEA->BEA_NOMUSR  
		   Else
		       BE4->(DbSetOrder(10))    
		       If BE4->(DbSeek(xFilial("BE4") + cTranOri+Space( TamSX3("BE4_NRTROL")[1]-Len(cTranOri)) + cOpeSol))
		           cNomUsr := BEA->BEA_NOMUSR  
		       EndIf    
           EndIf   
           
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Atualiza a guia															Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   aRetPtu := PLSACOMC(cTranOri,cTranDes,cResRev,{},cTpTran,,,,cOpeSol) 
		   cRet      := aRetPtu[1]   
		   cSenhaAut := Strzero(Val(aRetPtu[2]),10)
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Mostra no log															Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   PlsPtuLog("PROCESSADO")
		   PlsPtuLog("***********************************")
		   If !Empty(cRet)
			   PlsPtuLog(cRet)
		   EndIf
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Vou gerar a resposta para a operadora com o registro 00209/00309  		Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   PlsPtuLog("***********************************")
		   PlsPtuLog("GERANDO RESPOSTA 00309")
		   PlsPtuLog("***********************************")
		   PlsPtuLog("Processando.....")  
		   
		   cOpeOri := PlsPtuGet("CD_UNI_ORI",aDados) 
		   aDados   := {}
           aItens   := {} 
           PlsPtuPut("CD_TRANS","00309",aDados) 
           PlsPtuPut("CD_UNI_ORI",cOpeDes,aDados) 
           PlsPtuPut("CD_UNI_DES",PlsIntPad(),aDados)   
           PlsPtuPut("NR_IDENT_O",cTranOri,aDados)
           PlsPtuPut("NR_IDENT_D",IIF(!Empty(cTranDes) .And. Val(cTranDes) <> 0,cTranDes,Replicate("0",10)),aDados)
           PlsPtuPut("TP_IDENTIF","1",aDados)    
           //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Mostra o Log																Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   PlsPtuLog("CD_TRANS   => 00309")
		   PlsPtuLog("CD_UNI_ORI => "+cOpeOri)
		   PlsPtuLog("CD_UNI_DES => "+PlsIntPad())
		   PlsPtuLog("NR_IDENT_O => "+cTranDes)
		   PlsPtuLog("NR_IDENT_D => "+cTranOri)
		   PlsPtuLog("TP_IDENTIF => 1 ")
           PlsPtuLog("***********************************")
		   PlsPtuLog("GERADA RESPOSTA 00309")
		   PlsPtuLog("***********************************")
	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Solicitacao de cancelamento					        						  Ё
	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   Case  cTpTran == "00311"
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Mostra o Log																Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   PlsPtuLog("CD_TRANS   => "+Upper( PlsPtuGet("CD_TRANS",aDados) ) )
		   PlsPtuLog("NR_IDENT_O => "+Upper( cTranOri ) )
		   PlsPtuLog("NR_IDENT_D => "+Upper( cTranDes ) )       
		   PlsPtuLog("TRANSACAO - CANCELADA")
		   PlsPtuLog("***********************************")
		   PlsPtuLog("RECEBIMENTO DE CANCELAMENTO")
		   PlsPtuLog("***********************************")
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Verifica se e um reenvio													Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   If VerReenvio(cTranOri,cTpTran,PlsPtuGet( "CD_UNI_ORI",aDados ),1)    
		       If PlsAliasExi("B93")
		           DelTranB93(cOpeSol,cTpTran,cTranOri) 
		       EndIf    
		       Return
		   Endif 
		         
    	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Nome do beneficiario para armazenar B0S e B0T                     		Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   BEA->(DbSetOrder(22))//BEA_FILIAL+BEA_NRTROL+BEA_OPESOL
		   If BEA->(DbSeek(xFilial("BEA") + cTranOri + cOpeSol))
		       cNomUsr := BEA->BEA_NOMUSR  
		   Else
		       BE4->(DbSetOrder(10))    
		       If BE4->(DbSeek(xFilial("BE4") + cTranOri + cOpeSol))
		           cNomUsr := BEA->BEA_NOMUSR  
		       EndIf    
           EndIf   
           //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Atualiza a guia															Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   aRetPtu := PLSACOMC(cTranOri,cTranDes,"",{},cTpTran,"1",,,cOpeSol,PlsPtuGet("DS_MOTIVO",aDados)) 
		   cRet := aRetPtu[1] 
		   cSenhaAut := Strzero(Val(aRetPtu[2]),10)
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Mostra no log															Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   If !Empty(cRet)
			   PlsPtuLog(cRet)
		   EndIf
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Vou gerar a resposta para a operadora com o registro 00209/00309 		Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   PlsPtuLog("GERANDO RESPOSTA 00309")
		   PlsPtuLog("***********************************")
		   PlsPtuLog("Processando.....")  
		   
		   cOpeOri := PlsPtuGet("CD_UNI_ORI",aDados) 
		   aDados   := {}
           aItens   := {} 
           PlsPtuPut("CD_TRANS","00309",aDados)
           PlsPtuPut("CD_UNI_ORI",cOpeOri,aDados)
           PlsPtuPut("CD_UNI_DES",PlsIntPad(),aDados)   
           PlsPtuPut("NR_IDENT_O",cTranOri,aDados)  
           PlsPtuPut("NR_IDENT_D",IIF(Empty(cSenhaAut) .Or. Val(cSenhaAut)==0,cTranDes,cSenhaAut),aDados)  
           Iif(Empty(cRet),PlsPtuPut("TP_IDENTIF","1",aDados),PlsPtuPut("TP_IDENTIF","2",aDados))
           //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Mostra o Log																Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   PlsPtuLog("CD_TRANS   => 00309")
		   PlsPtuLog("CD_UNI_ORI => "+cOpeOri)
		   PlsPtuLog("CD_UNI_DES => "+PlsIntPad())
		   PlsPtuLog("NR_IDENT_O => "+cTranOri)
		   PlsPtuLog("NR_IDENT_D => "+cTranDes)
		   Iif(Empty(cRet),PlsPtuLog("TP_IDENTIF => 1 "),PlsPtuLog("TP_IDENTIF => 2 "))
           PlsPtuLog("***********************************")
		   PlsPtuLog("GERADA RESPOSTA 00309")
		   PlsPtuLog("***********************************")
	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Solicitacao de dados de usuario             	                                Ё
	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
       Case  cTpTran == "00412" 
		   PtuRetUsuA(aDados) 
		   lGravaTran := .F.
       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Solicitacao de dados de prestador                                          	Ё
	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   Case cTpTran == "00418"
		   PtuRetPreA(aDados)
		   lGravaTran := .F.
	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©   
	   //Ё Requisicao de ordem de servico                                           	Ё
	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   Case cTpTran == "00606" .Or. (cVerPtuOn >= "50" .And. cTpTran == "00806")
	   
	       If VerReenvio(PlsPtuGet("NR_IDENT_S",aDados)+Space( TamSX3("B0S_NUMSEQ")[1]-Len(PlsPtuGet("NR_IDENT_S",aDados)) ),cTpTran,IIf(cVerPtuOn >= "50",PlsPtuGet("CD_UNI_SOL",aDados),PlsPtuGet("CD_UNI_BEN",aDados)))
	       
       	       If PlsAliasExi("B93")
		           DelTranB93(cOpeSol,cTpTran,cTranOri) 
		       EndIf
		           
		       Return
		   Else
		       PtuReqSerA(aDados,aItens,aQuimio,aRadio)
           EndIf
           
           lGravaTran := .f.
	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©   
	   //Ё Resposta do Status da Transacao                                           	Ё
	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   Case cTpTran == "00360"   
	       PlsPtuLog("00360 - STATUS DA TRANSACAO")
           PlsPtuLog("***********************************") 
           PlsPtuLog("CD_TRANS => "+Upper(PlsPtuGet("CD_TRANS",aDados)))
		   PlsPtuLog("TP_CLIENTE => "+PlsPtuGet("TP_CLIENTE",aDados))
		   PlsPtuLog("CD_UNI_EXE => "+PlsPtuGet("CD_UNI_EXE",aDados))
		   PlsPtuLog("CD_UNI_BEN => "+PlsPtuGet("CD_UNI_BEN",aDados))  
		   PlsPtuLog("NR_IDENT_E => "+PlsPtuGet("NR_IDENT_E",aDados))
  	       PlsPtuLog("***********************************")
           
           cTpCliente := PlsPtuGet("TP_CLIENTE",aDados)
           cTranOri   := Alltrim(PlsPtuGet("NR_IDENT_E",aDados))
           cOpeSol    := Alltrim(PlsPtuGet("CD_UNI_EXE",aDados))
           
           cTranOri := StrZero(Val(cTranOri),10)
	       cOpeSol  := Strzero(Val(cOpeSol),4)
	    
           lGravaTran := .F.        
           PlsPtuLog("GERANDO RESPOSTA 00361")
           PlsPtuLog("***********************************")  
           //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Verifica se transacao solicitada existe  								    Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
           B0S->(DbSetOrder(1))  
           If B0S->(DbSeek(xFilial("B0S")+cTranOri+"00600"+cOpeSol)) //Pedido de Autorizacao 
               lFindSol := .T.    
               cTipTra  := "00600"
           ElseIf B0S->(DbSeek(xFilial("B0S")+cTranOri+"00605"+cOpeSol)) //Pedido de Complemento de Autorizacao  
               lFindSol := .T.   
               cTipTra  := "00605"
           EndIf    
		   
		   If lFindSol
               //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	           //Ё Verifica se ja foi respondido, se e uma solicitacao ou complemento   		  Ё
               //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
               Do Case 
                   Case B0S->(DbSeek(xFilial("B0S")+cTranOri+"00404"+cOpeSol)) //Auditoria respondida 
                       cSql := " SELECT B0S_TIPTRA FROM " + RetSqlName("B0S")
					   cSql += " WHERE B0S_FILIAL = '"+xFilial("B0S")+"' " 
					   cSql += " AND B0S_NUMSEQ = '"+cTranOri+"' "
                       cSql += " AND B0S_OPESOL = '"+cOpeSol+"' "
                       cSql += " AND D_E_L_E_T_ <> '*'
                       cSql += " ORDER BY B0S_DATPRO DESC, B0S_HORPRO DESC, R_E_C_N_O_ DESC " 
                       
                       cSql := ChangeQuery(cSql)  
                       dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"TmpPac",.T.,.F.)   
    
                       TmpPac->(DbGotop())
                       If !TmpPac->( Eof() )
                           cLastTran := TmpPac->B0S_TIPTRA         
                       EndIf
                       TmpPac->( dbClosearea() )
                       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	                   //Ё Se ultima transacao foi uma insistencia, busca uma transacao qualquer para     Ё   
	                   //Ё montar as linhas de procedimento                                               Ё
                       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
                       If cLastTran == "00302" 
                           B0S->(DbSeek(xFilial("B0S")+cTranOri+cTipTra+cOpeSol))//Posiciona no registro para copia
                           cTranResp := cTipTra
                       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	                   //Ё Se ultima transacao nao foi uma insistencia, busca ultima transacao realizada  Ё   
	                   //Ё (B0S_NUMARQ) para gerar resposta                                               Ё
                       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
                       Else
                           cSql := " SELECT R_E_C_N_O_ FROM " + RetSqlName("B0S")
     				   	   cSql += " WHERE B0S_FILIAL = '"+xFilial("B0S")+"' " 
					       cSql += " AND B0S_NUMSEQ = '"+cTranOri+"' " 
					       cSql += " AND B0S_TIPTRA = '00404' "
                           cSql += " AND B0S_OPESOL = '"+cOpeSol+"' "
                           cSql += " AND D_E_L_E_T_ <> '*'
                           cSql += " ORDER BY B0S_NUMARQ DESC " 
                           
                           cSql := ChangeQuery(cSql)  
                           dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"TmpPac",.T.,.F.)   
                           
                           TmpPac->(DbGotop())
                       	   If !TmpPac->( Eof() )
                               B0S->(DbGoTo(TmpPac->R_E_C_N_O_))         
                           EndIf
                           TmpPac->( dbClosearea() )

                           cTranResp := "00404"
                       EndIf
                   
                   Case B0S->(DbSeek(xFilial("B0S")+cTranOri+"00600"+cOpeSol)) //Pedido de Autorizacao
                       cTranResp := "00600"
                   Case B0S->(DbSeek(xFilial("B0S")+cTranOri+"00605"+cOpeSol)) //Pedido de Complemento de Autorizacao        
                       cTranResp := "00605"
               EndCase
               
               aRet   := PlsGetB0T(cTranOri,cTranResp,cOpeSol,1,B0S->B0S_NUMARQ)
	           aDados := aRet[1]
	           aItens := aRet[2]    
	           //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	           //Ё Ajusta resposta quando ultima transacao for insistencia         				  Ё   
	           //Ё (nao foi gerada a resposta ainda )                                             Ё
               //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	           If cLastTran == "00302"
	               For nI := 1 to len(aItens)
	                   For nJ := 1 to len(aItens[nI])
	                       If Substr(aItens[nI][nJ][1],1,9) == "CD_MENS_E"
	                           aItens[nI][nJ][2] := "0000"
	                       EndIf 
	                       
	                       If aItens[nI][nJ][1] == "ID_AUTORIZ"
	                           aItens[nI][nJ][2] := "4"
	                       EndIf
	                   Next
	               Next
	           EndIf
               //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	           //Ё Monta arquivo de resposta 00361                                 				  Ё
               //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
               PlsPtuPut("CD_TRANS","00361",aDados)  
           	   PlsPtuPut("CD_UNI_EXE",cOpeSol,aDados)
           	   PlsPtuPut("CD_UNI_BEN",PlsIntPad(),aDados)
           	   PlsPtuPut("NR_IDENT_E",PlsPtuGet("NR_IDENT_O",aDados),aDados)
           	   PlsPtuPut("NR_IDENT_B",PlsPtuGet("NR_IDENT_D",aDados),aDados)
           	   PlsPtuPut("TP_IDENTIF","1",aDados)  
           	   PlsPtuPut("DS_OBSERVA",PlsPtuGet("DS_LINHA_O",aDados),aDados)    
           	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	           //Ё Utiliza TP_CLIENTE do arquivo TP_CLIENTE                        				  Ё
               //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
           	   If (nPos := aScan(aDados,{|x|x[1] == "TP_CLIENTE"})) > 0 
           	       aDados[nPos][2] := cTpCliente        
           	   EndIf
               //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	           //Ё Log Resposta 00361                                            				  Ё
               //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
               PlsPtuLog("CD_UNI_EXE => "+PlsPtuGet("CD_UNI_PRE",aDados))
           	   PlsPtuLog("CD_UNI_BEN => "+PlsPtuGet("CD_UNI_DES",aDados))
           	   PlsPtuLog("NR_IDENT_E => "+PlsPtuGet("NR_IDENT_O",aDados))
           	   PlsPtuLog("NR_IDENT_B => "+PlsPtuGet("NR_IDENT_D",aDados))
           	   PlsPtuLog("TP_IDENTIF => 1")
           	   PlsPtuLog("DS_OBSERVA => "+PlsPtuGet("DS_LINHA_O",aDados))      
           	   PlsPtuLog("")
           	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	           //Ё Processa itens da solicitacao                                   				  Ё
               //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
           	   For nI := 1 to len(aItens)
                   PlsPtuPut("QT_AUTORIZ",PlsPtuGet("QT_SERVICO",aItens[nI]),aItens[nI]) 
                   PlsPtuPut("ID_RESPOST",PlsPtuGet("ID_AUTORIZ",aItens[nI]),aItens[nI]) 
                   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	               //Ё Log itens                                                    				  Ё
                   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
                   PlsPtuLog("***********************************")
                   PlsPtuLog("PROCEDIMENTOS SOLICITADOS")
			       PlsPtuLog("***********************************")
                   Do Case
                       Case PlsPtuGet("ID_AUTORIZ",aItens[nI]) == "1"
                           cStatus := "1 - NEGADO"
                       Case PlsPtuGet("ID_AUTORIZ",aItens[nI]) == "2"
                           cStatus := "2 - AUTORIZADO"
                       Case PlsPtuGet("ID_AUTORIZ",aItens[nI]) == "3"
                           cStatus := "3 - PENDENTE EMPRESA"
                       Case PlsPtuGet("ID_AUTORIZ",aItens[nI]) == "4"   
                           cStatus := "4 - PENDENTE AUDITORIA"
                   EndCase
                       
                   PlsPtuLog("SERVICO =>" + AllTrim( PlsPtuGet("CD_SERVICO",aItens[nI] ) ) + " - " + ;
                                            AllTrim( PlsPtuGet("DS_SERVICO",aItens[nI] ) ) + " => " +cStatus ) 
           	   Next   
           Else
               //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	           //Ё Monta resposta 00361 para guia nao encontrada, utiliza layout "02360" que      Ё
               //Ё finaliza com FIM$ ao encerrar o cabecalho                 				      Ё
               //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
               PlsPtuPut("CD_TRANS","02361",aDados) 
               PlsPtuPut("TP_IDENTIF","2",aDados)    
                   
               PlsPtuLog("SOLICITACAO NAO ENCONTRADA, TRANSACAO ->" + cTranOri)
               PlsPtuLog("")
           EndIf     
	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©   
	   //Ё Contagem de beneficiarios                                        		   	Ё
	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   Case cTpTran == "00430" .And. PLSALIASEX("B0Z")   
	       
	       cOpeSol := PlsPtuGet("CD_UNI_REQ",aDados)
	       cOpeDes := PlsPtuGet("CD_UNI_DES",aDados)
	       PlsPtuLog("00430 - CONTAGEM DE BENEFICIARIOS")
           PlsPtuLog("***********************************") 
           PlsPtuLog("CD_TRANS => "+Upper(PlsPtuGet("CD_TRANS",aDados)))
		   PlsPtuLog("TP_CLIENTE => "+PlsPtuGet("TP_CLIENTE",aDados))
		   PlsPtuLog("CD_UNI_REQ => "+cOpeSol)
		   PlsPtuLog("CD_UNI_DES => "+cOpeDes)  
		   PlsPtuLog("ANO_REFERE => "+PlsPtuGet("ANO_REFERE",aDados)) 
		   PlsPtuLog("MES_REFERE => "+PlsPtuGet("MES_REFERE",aDados))
  	       PlsPtuLog("***********************************")        
  	       PlsPtuLog("GERANDO RESPOSTA 00431")
		   PlsPtuLog("***********************************")
  	       
	       B0Z->(DbSetOrder(1))//B0Z_FILIAL+B0Z_ANO+B0Z_MES
	       If B0Z->(DbSeek(xFilial("B0Z")+PlsPtuGet("ANO_REFERE",aDados)+PlsPtuGet("MES_REFERE",aDados))) 
	           aDados := {} 
	           PlsPtuPut("CD_TRANS","00431",aDados)  
	           PlsPtuPut("CD_UNI_REQ",cOpeSol,aDados)
	           PlsPtuPut("CD_UNI_DES",cOpeDes,aDados)
	           PlsPtuPut("ST_RETORNO","1",aDados)  
	         	          
	           PlsPtuPut("QT_PFCOLOC",StrZero(B0Z->B0Z_PFCOLO,10),aDados)
    	       PlsPtuPut("QT_PFPPLOC",StrZero(B0Z->B0Z_PFPPLO,10),aDados)   
	           PlsPtuPut("QT_PJCOLOC",StrZero(B0Z->B0Z_PJCOLO,10),aDados)
	           PlsPtuPut("QT_PJPPLOC",StrZero(B0Z->B0Z_PJPPLO,10),aDados)
    	       PlsPtuPut("QT_PFREPCO",StrZero(B0Z->B0Z_PFRPCO,10),aDados)
	           PlsPtuPut("QT_PFREPPP",StrZero(B0Z->B0Z_PFRPPP,10),aDados)
	           PlsPtuPut("QT_PJREPCO",StrZero(B0Z->B0Z_PJRPCO,10),aDados)
    	       PlsPtuPut("QT_PJREPPP",StrZero(B0Z->B0Z_PJRPPP,10),aDados)
	           PlsPtuPut("QT_PFRECCO",StrZero(B0Z->B0Z_PFRCCO,10),aDados)
	           PlsPtuPut("QT_PFRECPP",StrZero(B0Z->B0Z_PFRCPP,10),aDados)
    	       PlsPtuPut("QT_PJRECCO",StrZero(B0Z->B0Z_PJRCCO,10),aDados)
	           PlsPtuPut("QT_PJRECPP",StrZero(B0Z->B0Z_PJRCPP,10),aDados)  
	           //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	           //Ё Gera log para o console                                       				  Ё
	           //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
	           PlsPtuLog("CD_TRANS => 00431")  
	           PlsPtuLog("CD_UNI_REQ => "+cOpeSol)
	           PlsPtuLog("CD_UNI_DES => "+cOpeDes)
	           PlsPtuLog("ST_RETORNO => 1")
	         	          
	           PlsPtuLog("QT_PFCOLOC => "+StrZero(B0Z->B0Z_PFCOLO,10))
    	       PlsPtuLog("QT_PFPPLOC => "+StrZero(B0Z->B0Z_PFPPLO,10))   
	           PlsPtuLog("QT_PJCOLOC => "+StrZero(B0Z->B0Z_PJCOLO,10))
	           PlsPtuLog("QT_PJPPLOC => "+StrZero(B0Z->B0Z_PJPPLO,10))
    	       PlsPtuLog("QT_PFREPCO => "+StrZero(B0Z->B0Z_PFRPCO,10))
	           PlsPtuLog("QT_PFREPPP => "+StrZero(B0Z->B0Z_PFRPPP,10))
	           PlsPtuLog("QT_PJREPCO => "+StrZero(B0Z->B0Z_PJRPCO,10))
    	       PlsPtuLog("QT_PJREPPP => "+StrZero(B0Z->B0Z_PJRPPP,10))
	           PlsPtuLog("QT_PFRECCO => "+StrZero(B0Z->B0Z_PFRCCO,10))
	           PlsPtuLog("QT_PFRECPP => "+StrZero(B0Z->B0Z_PFRCPP,10))
    	       PlsPtuLog("QT_PJRECCO => "+StrZero(B0Z->B0Z_PJRCCO,10))
	           PlsPtuLog("QT_PJRECPP => "+StrZero(B0Z->B0Z_PJRCPP,10))  
	       Else 
	           aDados := {}     
	           PlsPtuPut("CD_TRANS","00431",aDados)  
	           PlsPtuPut("CD_UNI_REQ",cOpeSol,aDados)
	           PlsPtuPut("CD_UNI_DES",cOpeDes,aDados)
	           PlsPtuPut("ST_RETORNO","3",aDados)     
	        
	           PlsPtuPut("QT_PFCOLOC",Replicate("0",10),aDados)
    	       PlsPtuPut("QT_PFPPLOC",Replicate("0",10),aDados)   
	           PlsPtuPut("QT_PJCOLOC",Replicate("0",10),aDados)
	           PlsPtuPut("QT_PJPPLOC",Replicate("0",10),aDados)
    	       PlsPtuPut("QT_PFREPCO",Replicate("0",10),aDados)
	           PlsPtuPut("QT_PFREPPP",Replicate("0",10),aDados)
	           PlsPtuPut("QT_PJREPCO",Replicate("0",10),aDados)
    	       PlsPtuPut("QT_PJREPPP",Replicate("0",10),aDados)
	           PlsPtuPut("QT_PFRECCO",Replicate("0",10),aDados)
	           PlsPtuPut("QT_PFRECPP",Replicate("0",10),aDados)
    	       PlsPtuPut("QT_PJRECCO",Replicate("0",10),aDados)
	           PlsPtuPut("QT_PJRECPP",Replicate("0",10),aDados)  
	           //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	           //Ё Gera log para o console                                       				  Ё
	           //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
	           PlsPtuLog("QT_PFCOLOC => "+Replicate("0",10))
    	       PlsPtuLog("QT_PFPPLOC => "+Replicate("0",10))   
	           PlsPtuLog("QT_PJCOLOC => "+Replicate("0",10))
	           PlsPtuLog("QT_PJPPLOC => "+Replicate("0",10))
    	       PlsPtuLog("QT_PFREPCO => "+Replicate("0",10))
	           PlsPtuLog("QT_PFREPPP => "+Replicate("0",10))
	           PlsPtuLog("QT_PJREPCO => "+Replicate("0",10))
    	       PlsPtuLog("QT_PJREPPP => "+Replicate("0",10))
	           PlsPtuLog("QT_PFRECCO => "+Replicate("0",10))
	           PlsPtuLog("QT_PFRECPP => "+Replicate("0",10))
    	       PlsPtuLog("QT_PJRECCO => "+Replicate("0",10))
	           PlsPtuLog("QT_PJRECPP => "+Replicate("0",10))
	       EndIf
   	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё 00804 - Autorizacao de Ordem de Servico                           			  Ё
	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   Case cTpTran == "00804"
     	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   	   //Ё Plsxmov																	Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	       PlsPtuPut("CHKREG",.F.,aDados)  // NAO CHECA REGRAS, POIS ERA AUDITORIA E FOI AUTORIZADO
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Mostra o Log																Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   PlsPtuLog("CD_TRANS   => "+Upper(PlsPtuGet("CD_TRANS",aDados)))
		   PlsPtuLog("TP_CLIENTE => "+PlsPtuGet("TP_CLIENTE",aDados))
		   PlsPtuLog("CD_UNI_EXE => "+PlsPtuGet("CD_UNI_EXE",aDados))
		   PlsPtuLog("CD_UNI_BEN => "+PlsPtuGet("CD_UNI_BEN",aDados))
		   PlsPtuLog("CD_UNI_SOL => "+PlsPtuGet("CD_UNI_SOL",aDados))
		   PlsPtuLog("NR_IDENT_E => "+PlsPtuGet("NR_IDENT_E",aDados))
		   PlsPtuLog("NR_IDENT_B => "+PlsPtuGet("NR_IDENT_B",aDados))      
	       PlsPtuLog("NR_IDENT_S => "+PlsPtuGet("NR_IDENT_S",aDados))
		   PlsPtuLog("DT_VALIDAD => "+Substr(PlsPtuGet("DT_VALIDAD",aDados),7,2)+"/"+Substr(PlsPtuGet("DT_VALIDAD",aDados),5,2)+"/"+Substr(PlsPtuGet("DT_VALIDAD",aDados),1,4))
		   PlsPtuLog("NR_VERSAO  => "+PlsPtuGet("NR_VERSAO ",aDados))  
		   PlsPtuLog("DS_MENS_LI => "+Alltrim(PlsPtuGet("DS_MENS_LI",aDados)))
	       
	       cTranOri := PlsPtuGet("NR_IDENT_S",aDados)  
	       cTranDes := PlsPtuGet("NR_IDENT_B",aDados) 
	       cOpeSol  := PlsIntPad()      
           //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Verifica se a solicitando esta com o codigo de transacao repetido 		    Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	       If VerReenvio(cTranOri+Space( TamSX3("B0S_NUMSEQ")[1]-Len(cTranOri) ),cTpTran,PlsPtuGet("CD_UNI_DES",aDados),2)
	           If PlsAliasExi("B93")
	               DelTranB93(cOpeSol,cTpTran,cTranOri) 
	           EndIf    
	           Return
	       EndIf        
	       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Pega a Transacao original												Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   aDadSeq  := PlsGetBSA(cTranOri,PlsIntPad())
		   For nI := 1 To Len(aDadSeq[1])
		       If AllTrim(aDadSeq[1,nI,1]) <> "CD_TRANS"
			      PlsPtuPut(aDadSeq[1,nI,1],PlsPtuGet(aDadSeq[1,nI,1],aDadSeq[1]),aDados)
			   EndIf   
		   Next
	       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Verifica nome do usario                                       		    Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	       BA1->(DbSetOrder(5))
	       If BA1->(dbSeek(xFilial("BA1")+PlsPtuGet("CD_UNI_BEN",aDados)+PlsPtuGet("USUARIO",aDados)))
	           cNomUsr := BA1->BA1_NOMUSR
	       EndIf    
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Pega e Mostra os procedimentos para processamento da resposta		    Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   PlsPtuLog("PROCEDIMENTOS")
		   PlsPtuLog("***********************************")
		   aIte := {}
		   For nI := 1 to Len(aItens)
			  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			  //Ё Monta campos															   Ё
			  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			  cOldDesCri := ""
			  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			  //Ё Verifica se o registro enviado e do tipo pacote    					   Ё
			  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			  If PlsPtuGet("TP_TABELA",aItens[nI]) == "4"
			      cSql := " SELECT BLD_CODPRO FROM "+RetSqlName("BLD")+" BLD, "+RetSqlName("BLE")+" BLE WHERE "
                  cSql += "     BLD_FILIAL = '"+xFilial("BLD")+"' " 
                  cSql += " AND BLE_FILIAL = '"+xFilial("BLE")+"' "
                  cSql += " AND BLD_CODPRO = BLE_CODPRO "
                  cSql += " AND BLE_CODOPC = '"+PlsPtuGet("CD_SERVICO",aItens[nI])+ "' "        
                  cSql += " AND BLE_PRINCI = '1' "
                  cSql += " AND BLD.D_E_L_E_T_ <> '*' " 
                  cSql += " AND BLE.D_E_L_E_T_ <> '*' "   
            
                  cSql := ChangeQuery(cSql)  
                  dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"TmpPac",.T.,.F.)   
    
                  TmpPac->(DbGotop())
                  While !TmpPac->( Eof() )
                      cCodPro := Alltrim(TmpPac->BLD_CODPRO)
                      TmpPac->( dbSkip() )
                  EndDo
                  TmpPac->( dbClosearea() )
			  Else
		          cCodPro := PlsPtuGet("CD_SERVICO",aItens[nI])
		      EndIf    
			 
			  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			  //Ё Ponto de entrada para troca de procedimento							   Ё
			  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды     
			  If ExistBlock("PLPTUITE")
	      	      aPlPtuIte := ExecBlock("PLPTUITE",.F.,.F.,{cCodPro,"RECENT","",nil,nil,cTranOri,nil})
	              cCodPro := aPlPtuIte[2]
              Else
                  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			      //Ё Realiza De/Para AMB/CBHPM                  							   |
		          //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды    
			      If lConverProc
			          PLBusProTab(cCodPro,.F.,,,.T.,,,cCodPad2,cCodPad )					
    			      If BR8->(Found())  
				          cCodPro:= Alltrim(BR8->BR8_CODPSA)
			 	      Endif					     
			      EndIf        
   		          //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				  //Ё Realiza De/Para BR8_CODEDI ou tabela B1M 								   Ё
				  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
			      If GetNewPar("MV_PTDPION","0") == "1"
			          PLBusProTab(cCodPro,.F.,,dDataBase,,,,,) 		
					  If BR8->(Found()) 				  
					      cCodPad := BR8->BR8_CODPAD
						  cCodPro := Alltrim(BR8->BR8_CODPSA)
					  EndIf				 
				  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				  //Ё Realiza De/Para com a tabela de terminologias TISS BTU                   Ё
				  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
				  ElseIf GetNewPar("MV_PTDPION","0") == "2"
				      aRet := PTUDePaBTU(PlsPtuGet("TP_TABELA",aItens[nI]),cCodPro,,.T.)
				      If len(aRet) > 0
				          cCodPad := aRet[1]
					      cCodPro := aRet[2]
				      EndIf
				  EndIf    
			  EndIf  
			  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   		  //Ё Na versao 5.0 itens das tabelas 1, 2 e 3 utiliza 03 inteiros e 04 decimais   |
	   		  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			  If lPTUOn60  
				  nQtd 	:= Val(PlsPtuGet("QT_AUTORIZ",aItens[nI]) )
		 	  Else
		   	      nQtd 	:= Val(Substr(PlsPtuGet("QT_AUTORIZ",aItens[nI]),1,4)+"."+Substr(PlsPtuGet("QT_AUTORIZ",aItens[nI]),5,4))
		  	  EndIf	
			  cAutori   := PlsPtuGet("ID_AUTORIZ",aItens[nI])
			  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			  //Ё Nova Matriz para ajuste no be2										   Ё
			  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		      AaDd(aIte,{cCodPro,cAutori,nQtd,{},Alltrim(PlsPtuGet("DS_SERVICO",aItens[nI])),nil, Alltrim(PlsPtuGet("DS_MENS_ES",aItens[nI]))} )
			  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			  //Ё Mostra o Log															   Ё
			  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			  PlsPtuLog("CD_SERVICO => "+PlsPtuGet("CD_SERVICO",aItens[nI]) )
			  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			  //Ё Checa se nao foi autorizado											   Ё
			  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		      If cAutori <> "2"
			     //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			     //Ё Mostra as criticas														  |
			     //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				 For nFor := 1 To 5
				     //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				     //Ё Pendente Auditoria ou autorizacao empresa								  |
				     //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				     If cAutori == "3" .Or. cAutori == "4"
	   					 lUmAud	 := .T.                    
			             If cAutori == "3"
			                If PLSPOSGLO(PLSINTPAD(),__aCdCri052[1],__aCdCri052[2])
						       cCodCri := __aCdCri052[1]
				 			   cDesCri := PLSBCTDESC()
			 			    EndIf
			 			 Else
			                If PLSPOSGLO(PLSINTPAD(),__aCdCri051[1],__aCdCri051[2])
				 			   cCodCri := __aCdCri051[1]
			 				   cDesCri := PLSBCTDESC()
			 			    EndIf
			 			 EndIf	   
					     //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					     //Ё Se a critica estiver disabled											  |
					     //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			 			 If Empty(cCodCri)
			 				cCodCri := "999"
			 				cDesCri := "CRITICA DESABILITADA"
			 			 EndIf
				     //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				     //Ё Negado																	  |
				     //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		             ElseIf cAutori == "1"                             
						 lUmNeg	 := .T.                    
		                 cCodCri := PlsPtuGet("CD_MENS_E"+AllTrim(Str(nFor)),aItens[nI])
		                 cDesCri := ""
		                 If cCodCri <> "0000"
						 	 cDesCri := PlsRtcdCed(PlsIntPad(),cCodCri,3)
						 	 cCodCri := PlsRtcdCed(PlsIntPad(),cCodCri,4)  
							 If !Empty(cDesCri)
								PLSPtuLog( "CRITICA " + cDesCri ) 
							 EndIf   
						 EndIf	 
					 EndIf  	 
				     //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				     //Ё Implementa as criticas													  Ё
				     //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
				     If !Empty(cDesCri) .And. cDesCri <> cOldDesCri
						AaDd( aIte[nI,4] ,{cCodCri,cDesCri,cAutori} )
						cOldDesCri := cDesCri
					 EndIf 	
				 Next
			  Else
			     lUmAut	:= .T.                    
		      EndIf	
		   Next   
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Vai processar a resposta													Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   PlsPtuLog("***********************************")
		   PlsPtuLog("INICIO DO PROCESSAMENTO")
		   PlsPtuLog("***********************************")
		   PlsPtuLog("Processando.....")
		   cTmpPro := Time()                                                            
		   
		   //Ё Processa	alteracao no cabecalho,item e critica da guia (bea,be2 e beg)   Ё
		   cRet := PLSACOMP(cTranOri,cTranDes,cResRev,aIte,cTpTran,cOpeSol,PlsPtuGet("DT_VALIDAD",aDados))
		   
		   If !Empty(cRet) .And. SubStr(cRet,1,13) $ "FALHA ARQUIVO"
	    	   PlsPtuLog(cRet) 
	    	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	           //Ё lTimeOut e acionado quando ha um problema na composicao do arquivo       Ё
	           //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
	    	   lTimeOut   := .T.
	    	   lGravaTran := .F.
	           PlsPtuLog("***************************************************************************************")
		       PlsPtuLog("FORAM ENCONTRADOS PROBLEMAS NO ARQUIVO PROCESSADO")     
		       PlsPtuLog("Nao foi possivel gerar arquivo 00309 de resposta")
		       PlsPtuLog("***************************************************************************************")
	       Else
		       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		       //Ё Mostra Log															    Ё
		       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
			   PlsPtuLog("")                                      		   		 
			   If !Empty(cRet) 
			       PlsPtuLog(cRet) 
			       lGravaTran := .F.
			   EndIf                                      		   		 
		       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		       //Ё Verifica se algum ficou na auditoria ainda							    Ё
		       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
			   If Empty(cRet)
			       Do Case
			          Case lUmAut .And. !lUmNeg .And. !lUmAud
				    	   PlsPtuLog("*** AUTORIZADO ***")                                      		   		 
				    	   cAutori := "1"
			          Case lUmAut .And. lUmNeg .And. !lUmAud
				    	   PlsPtuLog("*** AUTORIZADO PARCIALMENTE ***")                                      		   		 
				    	   cAutori := "2"
			          Case !lUmAut .And. lUmNeg .And. !lUmAud
				           PlsPtuLog("*** NAO AUTORIZADO ***")                                      		   		 
					       cAutori := "3"
			          Case !lUmAut .And. !lUmNeg .And. lUmAud
					       PlsPtuLog("*** AUTORIZADO PENDENTE DE (AUDITORIA OU AUTORIZACAO DA EMPRESA) ***")      
				    	   cAutori := "4"
			       EndCase    
			   EndIf		 
		       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		       //Ё Msg																		Ё
		       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		       PlsPtuLog("***********************************")
		       PlsPtuLog("Tempo de processamento : "+ElapTime(cTmpPro,Time())+" (Inicio: "+cTmpPro+" Fim : "+Time()+" )")
		       PlsPtuLog("***********************************")
		       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		       //Ё Mostra Log																  Ё
		       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
		       PlsPtuLog("")      
		       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		       //Ё Vou gerar a resposta para a operadora com o registro 00209/00309			Ё
		       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		       PlsPtuLog("***********************************")
		       PlsPtuLog("GERANDO RESPOSTA 00309")
		       PlsPtuLog("***********************************")
		       PlsPtuLog("Processando.....")  
		   
		       cOpeDes := PlsPtuGet("CD_UNI_DES",aDados) 
		       aDados   := {}
               aItens   := {} 
               PlsPtuPut("CD_TRANS","00309",aDados)
               PlsPtuPut("CD_UNI_DES",cOpeDes,aDados)   
               PlsPtuPut("NR_IDENT_O",cTranOri,aDados)  
               PlsPtuPut("NR_IDENT_D",cTranDes,aDados)  
               PlsPtuPut("TP_IDENTIF",IIF(Empty(cRet),"1","2"),aDados)     
               //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		       //Ё Mostra o Log																Ё
		       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		       PlsPtuLog("CD_TRANS   => 00309")
		       PlsPtuLog("CD_UNI_ORI => "+PlsIntPad())
		       PlsPtuLog("CD_UNI_DES => "+cOpeDes)
		       PlsPtuLog("NR_IDENT_O => "+cTranOri)
		       PlsPtuLog("NR_IDENT_D => "+cTranDes)
		       PlsPtuLog("TP_IDENTIF => "+IIF(Empty(cRet),"1","2"))
               PlsPtuLog("***********************************")
		       PlsPtuLog("GERADA RESPOSTA 00309")
		       PlsPtuLog("***********************************")
		   EndIf
		   		   
	   	EndCase     
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Grava arquivo de resposta gerado para possivel reenvio      				   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If lGravaTran 
		    If cTpTran == "00404"
		        PLPTGRVREN(aDados,aItens,AllTrim(cTranOri),cTpTran,cCodInt,cOpeDes,"2",cNomUsr) 
		    Else
		        PLPTGRVREN(aDados,aItens,AllTrim(cTranOri),cTpTran,cOpeSol,cCodInt,"2",cNomUsr) 
		    Endif    
		EndIf
EndIf	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tempo total do processo													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PlsPtuLog("****")
PlsPtuLog("**** Tempo de processamento : "+ElapTime(cTmpIni,Time())+" (Inicio: "+cTmpIni+" Fim : "+Time()+" )")
PlsPtuLog("****")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza registro de controle 											 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !lNMonit .And. PlsAliasExi("B93")
	DelTranB93(cOpeSol,cTpTran,cTranOri) 
EndIf	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return({aRetA1100})
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPlsEndPtu Ё Autor Ё Eduardo Motta         Ё Data Ё 23.08.04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё 															  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   ЁPLS                                                         Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
User Function PlsEndPtu()
LOCAL nI
LOCAL aFilesP
LOCAL cDriveProc := PLSMUDSIS( ParamIxb[1] )
LOCAL cPathOut 	 := PLSMUDSIS( ParamIxb[2] )
LOCAL cPathIn  	 := PLSMUDSIS( ParamIxb[3] )
LOCAL cCmd 		 := ""
LOCAL cFile      := "" 

aFilesP := Directory(cDriveProc+cPathOut+'*.*')
If MakeDir( PLSMUDSIS( cPathOut+"\out" ) ) == 3
   Return
EndIF   
For nI := 1 to len(aFilesP)
   
   cFile := Lower(aFilesP[nI][1])
   
   fErase( PLSMUDSIS( cPathIn+cFile ) )
   fErase( PLSMUDSIS( cPathOut+"out\"+cFile ) )
   PlsPtuLog( PLSMUDSIS( "copy file de => "+cPathOut+cFile ) )
   PlsPtuLog( PLSMUDSIS( "copy file para => "+cPathOut+"out\"+cFile ) )
   
   __CopyFile( PLSMUDSIS( cPathOut+cFile ) ,PLSMUDSIS( cPathOut+"out\"+cFile ) )
   
   If fREname( PLSMUDSIS( cDriveProc+cPathOut+cFile ) , PLSMUDSIS( cPathIn+cFile ) )#-1
      PlsPtuLog("renomeado para "+ PLSMUDSIS( cPathIn+cFile ) )
   EndIf   
Next

aFilesP := Directory( PLSMUDSIS( '\ptu_run\*.cmd' ) )
For nI := 1 to len(aFilesP)
   
   cFile := Lower(aFilesP[nI,1])
   
   cCmd := MemoRead( PLSMUDSIS( '\ptu_run\'+cFile ) )
   If Empty(cCmd)
      Loop
   EndIf
   PlsPtuLog("Comando : "+cCmd)
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Se nao utiliza semaforo, nao precisa aguardar o termino do processamento Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If !lSemaforo
       WinExec(cCmd)
   Else
       cRet := WaitRun(cCmd,0) //"SW_HIDE"
   EndIf    
   
   FErase( PLSMUDSIS( '\ptu_run\'+cFile ) )
Next

Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPlsArqPtu Ё Autor Ё Eduardo Motta         Ё Data Ё 23.08.04 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   ЁPLS                                                         Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
user function PlsArqPtu()
local nI		:= 0
local aFilPro	:= {}
local aFiles 	:= {}
local cPathIn 	:= PLSMUDSIS( ParamIxb[1] )
local cBytes 	:= ""
local cResposta := ""

cResposta := "00501-00413-00419-00607-00310-00361-02361-00807"

aFilPro := directory( cPathIn + '*.*' )

if !empty(cPathSCS)

   aFiles := {}
   for nI := 1 to len(aFilPro)
   	  
   	  aFilPro[nI,1]	:= lower(aFilPro[nI,1])
      cBytes 		:= memoRead(cPathIn+aFilPro[nI,1])
      
      if !empty(cBytes) .and. subStr(cBytes,21,4) # subStr(PlsIntPad(),1,4) .and. at(subStr(cBytes,1,5),cResposta) > 0
   		  
   		  //Para Resposta de Ordem de Servico posso ter o CD_UNI_BENEF diferente  
   		  //da Operadora Padrao, pois pode ser uma Transacao de Triangulacao          
          if !subStr(cBytes,1,5) == "00807"
              loop
          endIf
              
      endIf
         
      aadd(aFiles,aClone(aFilPro[nI]))
   next
else
   aFiles := aClone(aFilPro)   
endIf

return aFiles
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSPTUENV Ё Autor Ё Eduardo Motta         Ё Data Ё 23.08.04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Ponto de entrada executado apos geracao do arquivo de envioЁ╠╠
╠╠Ё          Ё do PTU ONLINE.                                             Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   ЁPLS                                                         Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
User Function PlsPtuEnv()           
LOCAL cUniDom
LOCAL cCodTran   
LOCAL cNameFile := LOWER( PLSMUDSIS( ParamIxb[1] ) )
LOCAL cPathOut 	:= PLSMUDSIS( ParamIxb[2] )
LOCAL lWeb 	    := ParamIxb[3]
LOCAL nCont 	:= 0
LOCAL cSystem   := Upper( AllTrim( GetPvProfString( GetEnvServer(), "RpoInterface", "", GetADV97() ) ) )
LOCAL lVerPtu50 := IF(AllTrim(GETNEWPAR("MV_PTUVEON","40"))=="50",.T.,.F.)
LOCAL cVersao   := ""               

IIf(lVerPtu50,cVersao := " 050 ",cVersao :=" 040 ")

If PlsSCS2()
   While nCont <= 10
      PlsPtuLog("aguardando arquivo "+cPathOut+cNameFile)
      If !File(cPathOut+cNameFile)
         Exit
      EndIf
      nCont++
      Sleep(100)
   EndDo      

   cUniDom  := PlsPtuGet("CUNIDOM",aDados)
   cCodTran := "000"+PlsPtuGet("CD_TRANS",aDados)
   PlsPtuLog("executando PlsPtuRun")                                                  
                                                              	
   If GetMv("MV_PTUSCS2",.T.) //Utiliza o caminho informado no parametro MV_PTUSCS2
   		PlsPtuLog(cPathSCS+cPathSCS2+" -a UNI"+cUniDom+" -u "+cUniDom+cVersao+cCodTran+" "+cNameFile+" "+cNameFile)
		PlsPtuRun(cPathSCS+cPathSCS2+" -a UNI"+cUniDom+" -u "+cUniDom+cVersao+cCodTran+" "+cNameFile+" "+cNameFile,lWeb,cNameFile)
   Else //Utiliza o tratamento caminho padrao definido no fonte 
   
      If  cSystem == 'WINDOWS' .Or. !Empty(cSystem)
      	PlsPtuLog(cPathSCS+"\cliente\client3.exe -a UNI"+cUniDom+" -u "+cUniDom+cVersao+cCodTran+" "+cNameFile+" "+cNameFile)
	    PlsPtuRun(cPathSCS+"\cliente\client3.exe -a UNI"+cUniDom+" -u "+cUniDom+cVersao+cCodTran+" "+cNameFile+" "+cNameFile,lWeb,cNameFile)
      Else
	    PlsPtuLog(cPathSCS+"/cliente/./client3 -a UNI"+cUniDom+" -u "+cUniDom+cVersao+cCodTran+" "+cNameFile+" "+cNameFile)
	    PlsPtuRun(cPathSCS+"/cliente/./client3 -a UNI"+cUniDom+" -u "+cUniDom+cVersao+cCodTran+" "+cNameFile+" "+cNameFile,lWeb,cNameFile)
      EndIf    
      
   EndIf
EndIf   

Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPlsPtuRun Ё Autor Ё Microsiga             Ё Data Ё 26.10.11 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Realiza comunicacao                                        Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   ЁPLS                                                         Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/ 
Static Function PlsPtuRun(cComando,lWeb,cNameFile)
LOCAL nH
LOCAL nHRun
LOCAL cDirRun 	:= PLSMUDSIS( "\ptu_run" )
LOCAL nSegundos := GetNewPar("MV_PTUTIME",60) * 10
LOCAL cRunFile := "plsrun.cmd"
DEFAULT lWeb    := .T.
DEFAULT cNameFile := ""

If MakeDir(cDirRun) == 3
   Return
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Implementada opcao de remover semaforo pois travava na Vale dos Sinos	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lSemaforo
	nHRun := PLSAbreSem("plspturun.smf")
Else
	cRunFile := Alltrim(PLSDELIM(cNameFile))+".cmd" 	
EndIf

nH := FCreate( PLSMUDSIS( cDirRun+"\"+cRunFile ) ,2)
FWrite(nH,cComando)
FClose(nH)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё nCont e privada															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While File( PLSMUDSIS( cDirRun+"\"+cRunFile ) ) .And. nContT < nSegundos //padrao 1 minuto
   If !lWeb
       If nSegundos == 600 	
           MsProcTxt( 'Aguardando comunicaГЦo  [ 00:00:'+StrZero( INT((600-nContT)/10),2)+' ]' )    
	   Else
	       MsProcTxt( 'Aguardando comunicaГЦo '+StrZero( INT((nSegundos-nContT)/10),3)+' segundos' )
	   EndIf    
   Else                                  
	  If (nContW/nContT) == 1
	       nContW+=100
	       If nSegundos == 600
	           ConOut( 'Aguardando comunicaГЦo  [ 00:00:'+StrZero( INT((600-nContT)/10),2)+' ]' )
	       Else     	
	           ConOut( 'Aguardando comunicaГЦo '+StrZero( INT((nSegundos-nContT)/10),3)+' segundos' )
	       EndIf    
	  EndIf    
   EndIf	   
   ProcessMessages()
   nContT++                                                                           
   Sleep(100)
   lAguard := .T.
EndDo

If lSemaforo
	PLSFechaSem(nHRun,"plspturun.smf")
EndIf

Return
 
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁVerReenvioЁ Autor Ё Microsiga             Ё Data Ё 26.10.11 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Grava montagem de uma transacao Ptu Online para            Ё╠╠
╠╠Ё          Ё posterior  reenvio                                         Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/  
Static Function VerReenvio(cTranOri,cTpTran,cCodOpe,nInd)   
LOCAL lRet       := .F.                     
LOCAL cHorAud    := "0000"   
LOCAL dDatResAud := Stod("20010101")  
LOCAL cHorIns    := "0000"   
LOCAL dDatResIns := Stod("20010101")
LOCAL cKeyAud    := ""      
LOCAL cNumArq    := "1"
DEFAULT nInd := 1 

DbSelectArea("B0S")
B0S->(DbSetOrder(nInd))  

If B0S->(DbSeek(xFilial("B0S")+cTranOri+cTpTran+cCodOpe))     
    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica ultimo                                                           Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If cTpTran == "00404" .Or. cTpTran == "00302"     

        IIf(cTpTran == "00404",cPesq := "00302",cPesq := "00404")  
        //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
     	//Ё Verifica horario da ultima resposta de auditoria recebida                 Ё
     	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        cKeyAud := xFilial("B0S")+B0S->(B0S_NUMSEQ+B0S_TIPTRA+B0S_OPESOL)
        While cKeyAud == B0S->(B0S_FILIAL+B0S_NUMSEQ+B0S_TIPTRA+B0S_OPESOL) .And. !B0S->(Eof())
            If B0S->B0S_DATPRO >= dDatResAud
                If B0S->B0S_HORPRO >= cHorAud
                    dDatResAud := B0S->B0S_DATPRO
                    cHorAud    := B0S->B0S_HORPRO
                    cNumArq    := B0S->B0S_NUMARQ
                EndIf
            EndIf
            B0S->(DbSkip())    
        EndDo
        //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
     	//Ё Procura ultima insistencia realizada                                      Ё
     	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        B0S->(DbSetOrder(2)) 
        If B0S->(DbSeek(xFilial("B0S")+cTranOri+cPesq+IIf(cTpTran=="00404",cCodOpe,PlsIntPad())))      
            cKeyAud := xFilial("B0S")+B0S->(B0S_NUMSEQ+B0S_TIPTRA+B0S_OPESOL)
            While cKeyAud == B0S->(B0S_FILIAL+B0S_NUMSEQ+B0S_TIPTRA+B0S_OPESOL) .And. !B0S->(Eof())  
            	If B0S->B0S_DATPRO >= dDatResIns
                	If B0S->B0S_HORPRO >= cHorIns
                    	dDatResIns := B0S->B0S_DATPRO
                    	cHorIns    := B0S->B0S_HORPRO
                	EndIf
            	EndIf
                B0S->(DbSkip()) 
            EndDo 
        EndIf
        //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
     	//Ё Verifica se ha insistencia com horario posterior a ultima resp. auditoria Ё
     	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        If !(dDatResIns >= dDatResAud .And. cHorIns >= cHorAud)    
        	lRet := .T.
        EndIf
    Else 
        cNumArq := B0S->B0S_NUMARQ
        lRet := .T.
    EndIf          
EndIf       

If lRet
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se a transacao ja foi processada, realiza o reenvio com primeira resposta Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	PlsPtuLog("******************************************************")
	PlsPtuLog("PROCESSANDO O REENVIO - "+cTpTran   )
	PlsPtuLog("OPERADORA SOLIC -> "+cCodOpe   )
	PlsPtuLog("TRANSACAO -> "+cTpTran   )
	PlsPtuLog("******************************************************")
	
	aRet := PlsGetB0T(cTranOri,cTpTran,cCodOpe,nInd,cNumArq)
	aDados := aRet[1]
	aItens := aRet[2]
EndIf

Return(lRet)


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPtuRetUsuAЁ Autor Ё Microsiga             Ё Data Ё 15.12.10 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Processa solicitacao 00312/00412 (consulta dados usuarios) Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PtuRetUsuA(aDados)  
Local nI         := 0
Local cUniSol    := "" 
Local cUniOrig   := ""
Local cMatric    := ""
Local cFirstName := ""  
Local cLastName  := ""  
Local cCodPla    := ""   
Local cSql       := ""  
Local cTranOri   := ""  
Local cTranDes   := ""
Local cCPF       := ""
Local cCNS       := ""
Local aUsuarios  := {}   
Local aCabRet    := {}
Local aIteRet    := {}
Local cDataNasc 
Local lPTUOn60   := Alltrim(GetNewPar("MV_PTUVEON","35")) >= "60" 
Local lDtNas     := .T.
Local lLastN     := .T.
Local lCpf       := .T.
Local lCns       := .T.
Default aDados   := {}
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Armazena dados enviados pelo 00312/00412 de outra Unimed        		 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
cUniSol    := Strzero(Val(PlsPtuGet("CD_UNI_EXE",aDados)),4) 
cUniOrig   := Strzero(Val(PlsPtuGet("CD_UNI_BEN",aDados)),4) 

cMatric    := PadL(PlsPtuGet("ID_BENEF",aDados),13,"0")
cFirstName := PlsPtuGet("NM_BENEF",aDados)
cLastName  := PlsPtuGet("SB_NM_BENE",aDados)
cDataNasc  := PlsPtuGet("DT_NASC",aDados)   
cTranOri   := PlsPtuGet("NR_IDENT_E",aDados)
cCPF       := PlsPtuGet("NR_CPF",aDados)
cCNS       := PlsPtuGet("NR_CNS",aDados)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Primeira verificacao e por matricula                					 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды    
If Val(Alltrim(cMatric)) > 0
    cMatric:= cUniOrig+cMatric
    DbSelectArea("BA1")
    DbSetOrder(2)//BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO
    If BA1->(DbSeek(xFilial("BA1")+cMatric))
        Aadd(aUsuarios,BA1->(Recno()))
    EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se a matricula nao estiver preenchida e realizada a verificacao secundariaЁ
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
Else
    cSql := " SELECT BA1.R_E_C_N_O_ FROM "+RetSqlName("BA1") + " BA1, " + RetSqlName("BTS") + " BTS " 
    cSql += " WHERE BA1_FILIAL = '"+xFilial("BA1")+"' "   
    cSql += " AND   BTS_FILIAL = '"+xFilial("BTS")+"' "  
    cSql += " AND BA1_MATVID = BTS_MATVID "
     
    If !Empty(cDataNasc)
        cSql += " AND BA1_DATNAS = '"+cDataNasc+"' "          
    Else
    	lDtNas := .F.   
    EndIf           
    
    If !Empty(cFirstName) .And. !Empty(cLastName)
        cSql += " AND BA1_NOMUSR LIKE '%"+Upper(Alltrim(cFirstName))+"%"+Upper(Alltrim(cLastName))+"%' "
    ElseIf !Empty(cFirstName)                
        cSql += " AND BA1_NOMUSR LIKE '"+Upper(Alltrim(cFirstName))+"%' "   
    ElseIf !Empty(cLastName)               
        cSql += " AND BA1_NOMUSR LIKE '%"+Upper(Alltrim(cFirstName))+"' "    
    Else
        lLastN := .F.
    EndIf    

	If lPTUOn60
	    //Novos PTU 6.0, CPF e CNS   
	    If !Empty(cCPF) 
	    	cSql += " AND BA1_CPFUSR = '"+cCPF+"' "  
	    Else
	    	lCpf := .F.
	    EndIf
	    If !Empty(cCNS)
	    	cSql += " AND BTS_NRCRNA = '"+cCNS+"' "   
	    Else
	    	lCns := .F.	
	    EndIf                      
	EndIf    
	
    cSql += " AND BA1.D_E_L_E_T_ <> '*' " 
   	cSql += " AND BTS.D_E_L_E_T_ <> '*' " 
    
    cSql := ChangeQuery(cSql)  
    dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"TmpUsu",.T.,.F.)   
    
    TmpUsu->(DbGotop())
    While !TmpUsu->( Eof() ) .And. lDtNas .And. lLastN 
    	IF lPTUOn60
    		If lCpf .And. lCns
		        Aadd(aUsuarios,TmpUsu->R_E_C_N_O_)
			    TmpUsu->( dbSkip() )
            EndIf
	    Else
	        Aadd(aUsuarios,TmpUsu->R_E_C_N_O_)
		    TmpUsu->( dbSkip() )
        EndIf
    EndDo
    TmpUsu->( dbClosearea() )

EndIf      
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define codigo da transacao na Unimed Destino                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If PLSALIASEX("BSN")
    DbSelectArea("BSN")
    cTranDes := StrZero( Val( BSN->(GetSx8Num("BSN","BSN_SEQUEN") ) ),10)
    BSN->(RecLock("BSN",.T.))
        BSN->BSN_FILIAL := xFilial("BSN")
      	BSN->BSN_SEQUEN := cTranDes
    BSN->(MsUnLock())        
    ConfirmSX8()
Endif  
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se encontrou usuarios, utiliza o layout 00313 que chama o 01313 onde e 	 Ё
//Ё gerado as linhas de usuarios. Caso nao encontre usuarios, utiliza layout Ё
//Ё 02313 que finaliza com FIM$ ao encerrar o cabecalho                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta cabecalho de retorno                          					 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
If len(aUsuarios) > 0  .Or. lPTUOn60
    PlsPtuPut("CD_TRANS","00413",aCabRet) 
Else
    PlsPtuPut("CD_TRANS","02413",aCabRet) 
EndIf         

PlsPtuPut("CD_UNI_EXE",cUniSol,aCabRet) 
PlsPtuPut("CD_UNI_BEN",PlsIntPad(),aCabRet)  
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se nao ha usuarios, busca cСd da critica correspondente no BCT  		 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If len(aUsuarios) > 0  
    PlsPtuPut("ID_CONFIRM","S",aCabRet)  
Else
    PlsPtuPut("ID_CONFIRM","N",aCabRet)   
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Critica, nao encontrou o usuario    									 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	PLSPOSGLO(PLSINTPAD(),__aCdCri199[1],__aCdCri199[2])   
	If Empty(RetCodEdi(__aCdCri199[1])) .Or. RetCodEdi(__aCdCri199[1]) == "0000"
		PlsPtuPut("CD_MENS_ER","5001",aCabRet) 
	Else
    	PlsPtuPut("CD_MENS_ER",RetCodEdi(__aCdCri199[1]),aCabRet)   
    EndIf	
EndIf                   
PlsPtuPut("NR_IDENT_E",cTranOri,aCabRet)
PlsPtuPut("NR_IDENT_B",cTranDes,aCabRet)       

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Log de Retorno -> Cabecalho                                      	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
PlsPtuLog("***********************************************")
PlsPtuLog("RECEBIDO TRANS. 00412 - CONS. DADOS USUARIO")
PlsPtuLog("GERANDO RETORNO -> TRANSACAO 00413")
PlsPtuLog("***********************************************")
PlsPtuLog("CD_TRANS => 00413")
PlsPtuLog("CD_UNI_EXE => "+PlsPtuGet("CD_UNI_EXE",aCabRet)) 
PlsPtuLog("CD_UNI_BEN => "+PlsPtuGet("CD_UNI_BEN",aCabRet))
PlsPtuLog("ID_CONFIRM => "+PlsPtuGet("ID_CONFIRM",aCabRet))
PlsPtuLog("CD_MENS_ER => "+PlsPtuGet("CD_MENS_ER",aCabRet))    
PlsPtuLog("NR_IDENT_E => "+PlsPtuGet("NR_IDENT_E",aCabRet))    
PlsPtuLog("NR_IDENT_B => "+PlsPtuGet("NR_IDENT_B",aCabRet))    
If len(aUsuarios)==0  
    PlsPtuLog("") 
    PlsPtuLog("NAO FOI ENCONTRADO USUARIO COM OS DADOS INFORMADOS") 	
EndIf    
PlsPtuLog("") 		   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Achou usuario, monta bloco com usuarios que atendem a condicao        	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
If len(aUsuarios) > 0  
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Monta matriz                                         					 Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    For nI := 1 to len(aUsuarios) 
        
        AaDd(aIteRet,{})   
        BA1->(DbGoto(aUsuarios[nI])) 
        PlsPtuPut("NM_BENEF",Substr(BA1->BA1_NOMUSR,1,25),aIteRet[Len(aIteRet)])//Nome do BeneficiАrio
        PlsPtuLog("GERANDO INFORMACOES -> "+Substr(BA1->BA1_NOMUSR,1,25))//Gera Log
        PlsPtuPut("DT_NASC",Dtos(BA1->BA1_DATNAS),aIteRet[Len(aIteRet)]) //Data de Nascimento do BeneficiАrio
        //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
        //Ё Posiciona na empresa                                   					 Ё
        //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        BG9->(DbSelectArea(1))//BG9_FILIAL+BG9_CODINT+BG9_CODIGO+BG9_TIPO 
	    If BG9->(DbSeek(xFilial("BG9")+BA1->(BA1_CODINT+BA1_CODEMP)))
            PlsPtuPut("M_EMPR_ABR",Substr(BG9->BG9_NREDUZ,1,19),aIteRet[Len(aIteRet)])//Nome da Empresa Abreviado  
        EndIf
        
        PlsPtuPut("CD_UNI",BA1->BA1_CODINT,aIteRet[Len(aIteRet)])//CСdigo da Unimed
        PlsPtuPut("ID_BENEF",BA1->(BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),aIteRet[Len(aIteRet)])//CСdigo de identificaГЦo do beneficiАrio
        PlsPtuPut("NM_COMPL_B",Substr(BA1->BA1_NOMUSR,1,120),aIteRet[Len(aIteRet)])//Nome Completo do beneficiАrio
        //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
        //Ё Posiciona Produto, se o BA1_CODPLA nao estiver preenchido verifica familiaЁ
        //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды    
        BA3->(DbSetOrder(1))//BA3_FILIAL+BA3_CODINT+BA3_CODEMP+BA3_MATRIC+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB
        If BA3->(DbSeeK(xFilial("BA3")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))  
            If BA3->BA3_TIPOUS == "1" 	//Pessoa Fisica  
        		IIf(!Empty(BA1->BA1_CODPLA),cCodPla := BA1->(BA1_CODPLA+BA1_VERSAO),cCodPla := BA3->(BA3_CODPLA+BA3_VERSAO))
            Else //Pessoa Juridica
            	IIf(!Empty(BA1->BA1_CODPLA),cCodPla := BA1->(BA1_CODPLA+BA1_VERCON),cCodPla := BA3->(BA3_CODPLA+BA3_VERCON))
        	Endif
        EndIf
        
        BI3->(DbSetOrder(1))//BI3_FILIAL+BI3_CODINT+BI3_CODIGO+BI3_VERSAO 
        If BI3->(DbSeeK(xFilial("BI3")+BA1->BA1_CODINT+cCodPla)) 
            PlsPtuPut("NM_PLANO",BI3->BI3_NREDUZ,aIteRet[Len(aIteRet)])//Nome Plano BeneficiАrio
            //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Verifica abrangencia                                                      Ё
            //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды    
            If !Empty(BI3->BI3_ABRANG)
                DbSelectArea("BF7")
                DbSetOrder(1)//BF7_FILIAL+BF7_CODORI
                If BF7->(DbSeeK(xFilial("BF7")+BI3->BI3_ABRANG))
                    PlsPtuPut("TP_ABRANGE",BF7->BF7_CODEDI,aIteRet[Len(aIteRet)])//AbrangЙncia do Plano
                EndIf
            EndIf    
        EndIf      
        //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
        //Ё Verifica acomodaГЦo do plano                                              Ё
        //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды      
        BI4->(DbSetOrder(1))//BI4_FILIAL+BI4_CODACO  
        If lPTUOn60
        	If BI4->(DbSeek(xFilial("BI4")+BI3->BI3_CODACO)) .And. BI4->BI4_CODEDI == "1" //Apartamento
       			PlsPtuPut("TP_ACOMOD","B",aIteRet[Len(aIteRet)])
        	ElseIf BI4->(DbSeek(xFilial("BI4")+BI3->BI3_CODACO)) .And. BI4->BI4_CODEDI == "2" //Enfermaria	      
        		PlsPtuPut("TP_ACOMOD","A",aIteRet[Len(aIteRet)])
        	Else	
        	 	PlsPtuPut("TP_ACOMOD","C",aIteRet[Len(aIteRet)]) //Nao se aplica
        	EndIf
        Else
	        If BI4->(DbSeek(xFilial("BI4")+BI3->BI3_CODACO)) 
            	PlsPtuPut("NM_ACOMOD",Substr(BI4->BI4_DESCRI,1,20),aIteRet[Len(aIteRet)])//Tipo de AcomodaГЦo
	        EndIf
	    EndIf      
        
        PlsPtuPut("CD_LCAT",PlsIntPad(),aIteRet[Len(aIteRet)])//Local de cobranГa 
        PlsPtuPut("DT_INCL_UN",Dtos(BA1->BA1_DATINC),aIteRet[Len(aIteRet)])//Data InclusЦo do beneficiАrio na Unimed 
        
        If !Empty(BA1->BA1_DATBLO)
            PlsPtuPut("DT_EXCL_UN",Dtos(BA1->BA1_DATBLO),aIteRet[Len(aIteRet)])//Data ExclusЦo do beneficiАrio da Unimed
        Endif      
        
        PlsPtuPut("DT_VAL_CAR",Dtos(BA1->BA1_DTVLCR),aIteRet[Len(aIteRet)])//Data da Validade da carteira 
        
        If BA1->BA1_SEXO == "1"
            PlsPtuPut("TP_SEXO","1",aIteRet[Len(aIteRet)])//Sexo do BeneficiАrio - Masculino 
        ElseIf BA1->BA1_SEXO == "2"   
            PlsPtuPut("TP_SEXO","3",aIteRet[Len(aIteRet)])//Sexo do BeneficiАrio - Feminino
        EndIf 
        
        PlsPtuPut("NR_VIA_CAR",StrZero(BA1->BA1_VIACAR,2),aIteRet[Len(aIteRet)])//Via de cartЦo vАlida  
        Do Case
        	Case Alltrim(BI3->BI3_APOSRG) == "0"  
        		PlsPtuPut("ID_PLANO","1",aIteRet[Len(aIteRet)])//1 - Plano NЦo Regulamentado
        	Case Alltrim(BI3->BI3_APOSRG) == "1" 
        		PlsPtuPut("ID_PLANO","3",aIteRet[Len(aIteRet)])//3 - Plano Regulamentado
        	Case Alltrim(BI3->BI3_APOSRG) == "2"
        		PlsPtuPut("ID_PLANO","2",aIteRet[Len(aIteRet)])//2 - Plano Adaptado
        EndCase
        
        PlsPtuPut("CD_REDE",Substr(BI3->BI3_REDEDI,1,4),aIteRet[Len(aIteRet)])//Rede de Atendimento *** Levantar conteudo 
    Next
EndIf  		 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Clona as matrizes para geracao do arquivo              					 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
aDados := aClone(aCabRet)
aItens := aClone(aIteRet)
PlsPtuLog("***********************************************") 
PlsPtuLog("FINALIZANDO TRANSACAO 00413") 
PlsPtuLog("***********************************************")

Return 
          
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPtuRetPreAЁ Autor Ё Microsiga             Ё Data Ё 20.12.10 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Processa solicitacao 00318/00418 (consulta dados prestador)Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PtuRetPreA(aDados)
Local nI         := 0
Local cUniSol    := "" 
Local cUniOrig   := ""
Local cNomePres  := ""  
Local cTranOri   := ""   
Local cCNPJ      := ""  
Local cConselho  := ""
Local cRegistro  := "" 
Local cUf        := ""
Local cTranDes   := ""
LOCAL lPTUOn60   := Alltrim(GetNewPar("MV_PTUVEON","35")) >= "60" 
Local aPrest     := {}   
Local aCabRet    := {}
Local aIteRet    := {}
Default aDados   := {}
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Armazena dados enviados pelo 00318/00418 de outra Unimed    			 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
cUniSol    := Strzero(Val(PlsPtuGet("CD_UNI_EXE",aDados)),4) 
cUniOrig   := Strzero(Val(PlsPtuGet("CD_UNI_BEN",aDados)),4) 
cTranOri   := PlsPtuGet("NR_IDENT_E",aDados)
cNomePres  := PlsPtuGet("NM_PREST",aDados)
cCNPJ      := PlsPtuGet("CD_CGC_CPF",aDados)
cConselho  := PlsPtuGet("SG_CONS_PR",aDados)
cRegistro  := PlsPtuGet("NR_CONS_PR",aDados)
cUf        := PlsPtuGet("UF_CONS_PR",aDados) 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica a existencia do prestador                  					 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
cSql := " SELECT R_E_C_N_O_ FROM "+RetSqlName("BAU") 
cSql += " WHERE BAU_FILIAL = '"+xFilial("BAU")+"' " 
cSql += " AND (BAU_NOME LIKE '%"+Upper(Alltrim(cNomePres))+"%' " 
cSql += " OR BAU_NREDUZ LIKE '%"+Upper(Alltrim(cNomePres))+"%' "    
cSql += " OR BAU_NFANTA LIKE '%"+Upper(Alltrim(cNomePres))+"%' )"   
cSql += " AND D_E_L_E_T_ <> '*' " 
    
cSql := ChangeQuery(cSql)  
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"TmpPres",.T.,.F.)   
    
TmpPres->(DbGotop())
While !TmpPres->( Eof() )
    Aadd(aPrest,TmpPres->R_E_C_N_O_)
	TmpPres->( dbSkip() )
EndDo
TmpPres->( dbClosearea() )   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define codigo da transacao na Unimed Destino                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If PLSALIASEX("BSN")  
    DbSelectArea("BSN")
    cTranDes := StrZero( Val( BSN->(GetSx8Num("BSN","BSN_SEQUEN") ) ),10)
    BSN->(RecLock("BSN",.T.))
        BSN->BSN_FILIAL := xFilial("BSN")
      	BSN->BSN_SEQUEN := cTranDes
    BSN->(MsUnLock())        
    ConfirmSX8()
Endif    
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se encontrou prestador, utiliza o layout 00319 que chama o 01319 onde e  Ё
//Ё gerado as linhas de prestadores. Caso nao encontre usuarios, utiliza     Ё
//Ё layout 02319 que finaliza com FIM$ ao encerrar o cabecalho               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta cabecalho de retorno                          					 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
If len(aPrest) > 0 .Or. lPTUOn60  
    PlsPtuPut("CD_TRANS","00419",aCabRet) 
Else
    PlsPtuPut("CD_TRANS","02419",aCabRet) 
EndIf         

PlsPtuPut("CD_UNI_EXE",cUniSol,aCabRet) 
PlsPtuPut("CD_UNI_BEN",PlsIntPad(),aCabRet)  
PlsPtuPut("NR_IDENT_E",cTranOri,aCabRet)
PlsPtuPut("NR_IDENT_B",cTranDes,aCabRet) 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se nao ha prestadores, busca cСd da critica correspondente no BCT  		 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If len(aPrest) > 0  
    PlsPtuPut("ID_CONFIRM","S",aCabRet)  
Else
    PlsPtuPut("ID_CONFIRM","N",aCabRet)   
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Critica, nao encontrou o prestador   									 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    PLSPOSGLO(PLSINTPAD(),__aCdCri201[1],__aCdCri201[2])   
	If Empty(RetCodEdi(__aCdCri201[1])) .Or. RetCodEdi(__aCdCri201[1]) == "0000"
		PlsPtuPut("CD_MENS_ER","5001",aCabRet) 
	Else
    	PlsPtuPut("CD_MENS_ER",RetCodEdi(__aCdCri201[1]),aCabRet)   
    EndIf	
EndIf    
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Log de Retorno -> Cabecalho                                      	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
PlsPtuLog("***********************************************")
PlsPtuLog("RECEBIDO TRANS. 00418 - CONS. DADOS PRESTADOR")
PlsPtuLog("GERANDO RETORNO -> TRANSACAO 00419")
PlsPtuLog("***********************************************")
PlsPtuLog("CD_TRANS => 00419")
PlsPtuLog("CD_UNI_EXE => "+PlsPtuGet("CD_UNI_EXE",aCabRet)) 
PlsPtuLog("CD_UNI_BEN => "+PlsPtuGet("CD_UNI_BEN",aCabRet))
PlsPtuLog("NR_IDENT_E => "+PlsPtuGet("NR_IDENT_E",aCabRet))    
PlsPtuLog("NR_IDENT_B => "+PlsPtuGet("NR_IDENT_B",aCabRet))    
PlsPtuLog("ID_CONFIRM => "+PlsPtuGet("ID_CONFIRM",aCabRet))
PlsPtuLog("CD_MENS_ER => "+PlsPtuGet("CD_MENS_ER",aCabRet)) 
If len(aPrest)==0  
    PlsPtuLog("") 
    PlsPtuLog("NAO FOI ENCONTRADO PRESTADOR COM OS DADOS INFORMADOS") 	
EndIf    
PlsPtuLog("")                
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Achou prestador, monta bloco com prestadores que atendem a condicao   	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
If len(aPrest) > 0  
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Monta matriz                                         					 Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    For nI := 1 to len(aPrest) 
        AaDd(aIteRet,{})   
        BAU->(DbGoto(aPrest[nI]))
        PlsPtuPut("CD_UNI_PRE",PlsIntPad(),aIteRet[Len(aIteRet)])
        PlsPtuPut("NM_PREST",Substr(BAU->BAU_NOME,1,40),aIteRet[Len(aIteRet)])//Nome do Prestador.
        PlsPtuPut("CD_PREST",Strzero(Val(BAU->BAU_CODIGO),8),aIteRet[Len(aIteRet)])//Codigo do Prestador
        PlsPtuLog("GERANDO INFORMACOES -> "+Substr(BAU->BAU_NOME,1,25))//Gera Log 
        //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
        //Ё Verifica especialidade                                 					 Ё
        //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        BBF->(DbSetOrder(1))//BBF_FILIAL+BBF_CODIGO+BBF_CODINT+BBF_CDESP

        If BBF->(DbSeeK(xFilial("BBF")+BAU->BAU_CODIGO+cUniOrig)) 
            BAQ->(DbSetOrder(1))//BAQ_FILIAL+BAQ_CODINT+BAQ_CODESP

            If BAQ->(DbSeeK(xFilial("BAQ")+BBF->(BBF_CODINT+BBF_CDESP)))
                PlsPtuPut("CD_ESPEC",BAQ->BAQ_INTERC,aIteRet[Len(aIteRet)])//CСdigo da Especialidade MИdica.
            EndIf
        EndIF 
        IIf(BAU->BAU_ALTCUS == "1",PlsPtuPut("ID_ALTO_CU","1",aIteRet[Len(aIteRet)]),PlsPtuPut("ID_ALTO_CU","3",aIteRet[Len(aIteRet)]))//Identifica se prestador da transaГЦo И de Alto Custo
        PlsPtuPut("TP_REDE_MIN",BAU->BAU_TIPRED,aIteRet[Len(aIteRet)])//Tipo de Rede
    Next
EndIf  
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Clona as matrizes para geracao do arquivo              					 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
aDados := aClone(aCabRet)
aItens := aClone(aIteRet)
PlsPtuLog("***********************************************") 
PlsPtuLog("FINALIZANDO TRANSACAO 00419") 
PlsPtuLog("***********************************************")
Return          

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPtuReqSerAЁ Autor Ё Microsiga             Ё Data Ё 23.12.10 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Processa solicitacao 00806(req. de ordem de servico)       Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PtuReqSerA(aDados,aItens,aQuimio,aRadio)    
LOCAL nI        := 0
LOCAL cUniPrest := ""
LOCAL cTranOri  := ""     
LOCAL cTranDes  := ""
LOCAL cMatric   := ""     
LOCAL aCabRet   := {}
LOCAL aIteRet   := {}
LOCAL aRetRda   := {}
LOCAL aThreads  := {}
LOCAL cNomUsr   := AllTrim( PlsPtuGet(" NM_BENEF",aDados) )     
LOCAL cVerPtuOn := GetNewPar("MV_PTUVEON","40")       
LOCAL cUniSol   := ""
LOCAL cCodPad   := SubStr( GETMV("MV_PLSTBPD") ,1,2) 
LOCAL cCodMed   := PlsPtuGet("CD_PREST",aDados)
LOCAL lNaoPode  := .F.
LOCAL lItern    := .F.
LOCAL lOSAutori := .F. 
LOCAL nPosIDIte := 0
Local lPTUOn60  := Alltrim(GetNewPar("MV_PTUVEON","35")) >= "60" 

LOCAL aDadosOS  := {} 
LOCAL aItensOS  := {} 
LOCAL aQuimioOS := {}
LOCAL aRadioOS  := {}  
Default aQuimio := {}
Default aRadio  := {}
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Armazena dados enviados pelo 00318/00418 de outra Unimed        		 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
PLGRVORDSE(aDados,aItens)

aDadosOS   := aDados     
aItensOS   := aItens
aQuimioOS  := aQuimio
aRadioOS   := aRadio

cUniPrest := PlsPtuGet("CD_UNI",aDados) 
cTranOri  := PlsPtuGet("NR_IDENT_B",aDados)
cMatric   := PlsPtuGet("ID_BENEF",aDados)   
cUniSol   := PlsPtuGet("CD_UNI_SOL",aDados)   
cTranSol  := PlsPtuGet("NR_IDENT_S",aDados)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Codigo do prestador   					                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
cCodPrest := PlsPtuGet("CD_UNI_PRE",aDados) + PlsPtuGet("CD_PREST",aDados)  
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta cabecalho de retorno                          					 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
PlsPtuPut("CD_TRANS",IIF(cVerPtuOn >= "50","00807","00607"),aCabRet) 
PlsPtuPut("CD_UNI_BEN",cUniPrest,aCabRet)   
PlsPtuPut("CD_UNI_EXE",PlsIntPad(),aCabRet)
PlsPtuPut("NR_IDENT_B",PlsPtuGet("NR_IDENT_S",aDados),aCabRet)  
PlsPtuPut("CD_UNI_SOL",cUniSol,aCabRet)   

If PLSALIASEX("BSN")

    cTranDes := StrZero( Val( BSN->(GetSx8Num("BSN","BSN_SEQUEN") ) ),10)
    
    BSN->(RecLock("BSN",.T.))
	  	BSN->BSN_FILIAL := xFilial("BSN")
	   	BSN->BSN_SEQUEN := cTranDes
    BSN->(MsUnLock())        
    ConfirmSX8()
    
Endif
   
PlsPtuPut("NR_IDENT_E",cTranDes,aCabRet)
PlsPtuPut("CD_UNI",cUniPrest,aCabRet)    
PlsPtuPut("ID_BENEF",cMatric,aCabRet)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Log de Retorno -> Cabecalho                                      	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
PlsPtuLog("***********************************************")
PlsPtuLog("RECEBIDO TRANS. "+IIF(cVerPtuOn >= "50","00807","00607")+" - REQ. ORDEM SERVICO")
PlsPtuLog("GERANDO RETORNO -> TRANSACAO "+IIF(cVerPtuOn >= "50","00807","00607"))
PlsPtuLog("***********************************************")
PlsPtuLog("CD_TRANS => "+IIF(cVerPtuOn >= "50","00807","00607"))
PlsPtuLog("CD_UNI_BEN => "+PlsPtuGet("CD_UNI_BEN",aCabRet))
PlsPtuLog("NR_IDENT_E => "+PlsPtuGet("NR_IDENT_E",aCabRet))    
PlsPtuLog("NR_IDENT_B => "+PlsPtuGet("NR_IDENT_B",aCabRet))    
PlsPtuLog("CD_UNI =>     "+PlsPtuGet("CD_UNI",aCabRet))
PlsPtuLog("ID_BENEF =>   "+PlsPtuGet("ID_BENEF",aCabRet)) 
PlsPtuLog("")

DbSelectArea("BR8")
BR8->(DbSetOrder(1))//BR8_FILIAL+BR8_CODPAD+BR8_CODPSA    
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifico se tem item de internacao                 		     			 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
For nI := 1 to len(aItens)
	If BR8->(DbSeek(xFilial("BR8")+cCodPad+Alltrim(PlsPtuGet("CD_SERVICO",aItens[nI])))) .And. BR8->BR8_TPPROC == '4'
		lItern := .T.
		Exit
	EndIf	
Next  
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifico se enviou uma RDA valida                		     			 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
If lItern  
	aRetRda := PLSRTPREST( Substr(cCodMed,len(cCodMed) - len(BAU->BAU_CODIGO)+1,len(cCodMed)),.T.,PlsIntPad() )  
   	If !aRetRda[1]
      	lNaoPode := .T.    
    Endif
EndIf      	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta itens de retorno                          		     			 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
For nI := 1 to len(aItens)
    AaDd(aIteRet,{})   
    PlsPtuLog("GERANDO INFORMACOES -> "+PlsPtuGet("CD_SERVICO",aItens[nI]))//Gera Log 
    
    PlsPtuPut("TP_TABELA",PlsPtuGet("TP_TABELA",aItens[nI]),aIteRet[Len(aIteRet)])
    PlsPtuPut("CD_SERVICO",PlsPtuGet("CD_SERVICO",aItens[nI]),aIteRet[Len(aIteRet)])
    PlsPtuPut("QT_AUTORIZ",PlsPtuGet("QT_AUTORIZ",aItens[nI]),aIteRet[Len(aIteRet)])
    
    If BR8->(DbSeek(xFilial("BR8")+cCodPad+Alltrim(PlsPtuGet("CD_SERVICO",aItens[nI])))) .And. BR8->BR8_PROBLO <> "1" .And. !lNaoPode
        PlsPtuPut("ID_STATUS ","2",aIteRet[Len(aIteRet)])
    Else
        PlsPtuPut("ID_STATUS ","1",aIteRet[Len(aIteRet)])
        PlsPtuPut("CD_MENS_E1","2010",aIteRet[Len(aIteRet)])
    EndIf   
    If lPTUOn60
    	PlsPtuPut("SQ_ITEM",PlsPtuGet("SQ_ITEM",aItens[nI]),aIteRet[Len(aIteRet)])
    EndIf
Next      
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Clona as matrizes para geracao do arquivo              					 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
aDados := aClone(aCabRet)
aItens := aClone(aIteRet)

PlsPtuLog("***********************************************") 
PlsPtuLog("FINALIZANDO TRANSACAO "+IIF(cVerPtuOn >= "50","00807","00607")) 
PlsPtuLog("***********************************************")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Versao 6.0 gera aqui a guia de solicitacao            					 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды                                                                
If lPTUOn60     
	
	For nI := 1 to len(aItens)
		nPosIDIte := Ascan(aItens[nI],{|x|Alltrim(x[1]) == "ID_STATUS"})
		
		If Alltrim(aItens[nI][nPosIDIte][2]) == "2"
			lOSAutori := .t.
			Exit
		EndIf
	Next
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se houve pelo menos um item autorizado gera guia para posterior          Ё
	//Ё solicitacao                                          					 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lOSAutori

		StartJob("PTUOSV60",GetEnvServer(),.F.,cEmpAnt,cFilAnt,aThreads,aDadosOS,aItensOS,aQuimioOS,aRadioOS)  
		
		aDadosOS := {}
		aItensOS := {}
	Endif
EndIf

PLPTGRVREN(aDados,aItens,AllTrim(cTranSol),IIF(cVerPtuOn >= "50","00806","00606"),IIF(cVerPtuOn >= "50",cUniSol,cUniPrest),AllTrim( PlsPtuGet(" CD_UNI_EXE",aDados) ),"2",cNomUsr  )
			
Return    

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSPREPTUA Ё Autor ЁMicrosiga       		Ё Data Ё 17.12.10 Ё╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Consulta de Dados do Prestador no Ptu Online (00318/00418) Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSPREPTUA()  
LOCAL cTitulo := STR0456//"Consulta Prestador"   
LOCAL oFontTit	:= nil
LOCAL oListBox	:= nil
LOCAL bOKFor    := {|| IIF(VldConsPTU("2",cCodUnimed,,,,,cNomePrest),(nOpca := 1, oDlg:End()),nOpca := 0) } 
LOCAL bCancel   := {|| nOpca := 0, oDlg:End() }    
LOCAL nOpca     := 0 
LOCAL nFor      := 0
LOCAL cCodUnimed := Space(4)
LOCAL cNomePrest := Space(40)
LOCAL cCNPJ      := Space(15)  
LOCAL cSigla     := Space(12) 
LOCAL cNumConsel := Space(15)
LOCAL cUF        := Space(2)
LOCAL aDados     := {}   
LOCAL aRetOln    := {}   
LOCAL aLog       := {}   
LOCAL aRet       := {}
LOCAL cMsgXsdErr := ""
LOCAL lPTUOn60      := Alltrim(GetNewPar("MV_PTUVEON","35")) >= "60" 

DEFINE FONT oFontTit NAME "Arial" SIZE 000,-011 

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis que serao utilizadas                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If PLSALIASEX("BSN")
    cTranOri := StrZero( Val( BSN->(GetSx8Num("BSN","BSN_SEQUEN") ) ),10)
    BSN->(RecLock("BSN",.T.))
        BSN->BSN_FILIAL := xFilial("BSN")
      	BSN->BSN_SEQUEN := cTranOri
    BSN->(MsUnLock())        
    ConfirmSX8()
Endif       
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define dialogo...                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DEFINE MSDIALOG oDlg TITLE cTitulo FROM 008.0,010.3 TO 034.4,100.3

   @ 020,005 SAY oSay PROMPT STR0457  SIZE 330,010 OF oDlg PIXEL  COLOR CLR_RED //"Consulta dados de prestador atravИs da transaГЦo on-line"  
   
   @ 050,005 SAY oSay PROMPT STR0420  SIZE 080,010 OF oDlg PIXEL COLOR CLR_RED //"CСdigo Unimed"
   @ 050,100 MSGET cCodUnimed SIZE 080,006 OF oDlg PIXEL FONT oFontTit COLOR CLR_BLACK 
   
   @ 065,005 SAY oSay PROMPT STR0458  SIZE 080,010 OF oDlg PIXEL COLOR CLR_RED//"Nome Prestador"
   @ 065,100 MSGET cNomePrest SIZE 080,006 OF oDlg PIXEL FONT oFontTit COLOR CLR_BLACK 
   
   @ 080,005 SAY oSay PROMPT STR0459  SIZE 080,010 OF oDlg PIXEL COLOR CLR_RED//"CNPJ/CPF Prestador"
   @ 080,100 MSGET cCNPJ SIZE 080,006 OF oDlg PIXEL FONT oFontTit COLOR CLR_BLACK 
   
   @ 095,005 SAY oSay PROMPT STR0460  SIZE 080,010 OF oDlg PIXEL COLOR CLR_RED//"Sigla Conselho"
   @ 095,100 MSGET cSigla SIZE 080,006 OF oDlg PIXEL FONT oFontTit COLOR CLR_BLACK      
   
   @ 110,005 SAY oSay PROMPT STR0461  SIZE 080,010 OF oDlg PIXEL COLOR CLR_RED//""NЗmero Conselho""
   @ 110,100 MSGET cNumConsel SIZE 080,006 OF oDlg PIXEL FONT oFontTit COLOR CLR_BLACK 
   
   @ 125,005 SAY oSay PROMPT STR0462  SIZE 080,010 OF oDlg PIXEL COLOR CLR_RED//"UF"
   @ 125,100 MSGET cUF SIZE 080,006 OF oDlg PIXEL FONT oFontTit COLOR CLR_BLACK 

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ativa dialogo....                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
ACTIVATE MSDIALOG oDlg CENTERED ON INIT Eval( { || EnChoiceBar(oDlg,bOKFor,bCancel,.F.) } )

If nOpca == 1  
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Verifica se a variavel existe											 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
    If Type('lComunica') == "U"
       lComunica := .T.
    EndIf
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Checa se tem comunicacao												 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
    If GetNewPar("MV_PTUVEON","50") < "60" .And. !PlsPtuConn()
        lComunica := .F.
        If PLSPOSGLO(PLSINTPAD(),__aCdCri064[1],__aCdCri064[2])          
	        PlsPtuLog(__aCdCri064[1]+" - "+PLSBCTDESC())
	        MsgAlert(__aCdCri064[1]+" - "+PLSBCTDESC())
        Else
	        MsgAlert(STR0389)//"Critica desabilitada!"
        EndIf
        Return()
    EndIf 
 
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Monta array com dados para gerar a transacao 00318/00418                 Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    PlsPtuPut("CD_TRANS","00418",aDados)    
    PlsPtuPut("CUNIDOM",cCodUnimed,aDados)
    PlsPtuPut("CD_UNI_BEN",cCodUnimed,aDados)
    PlsPtuPut("NR_IDENT_E",cTranOri,aDados)
    PlsPtuPut("NM_PREST",cNomePrest,aDados)
    PlsPtuPut("CD_CGC_CPF",cCNPJ,aDados)
    PlsPtuPut("SG_CONS_PR",cSigla,aDados)
    If lPTUOn60    
    	PlsPtuPut("NR_CONS_PR",cNumConsel,aDados)
    Else
    	PlsPtuPut("NR_CONS_PR",StrZero(0,(Len(cNumConsel)-Len(Alltrim(cNumConsel))))+Alltrim(cNumConsel),aDados)
    EndIf	
    PlsPtuPut("UF_CONS_PR",cUF,aDados)
  
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Comunicacao e tratamento												 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    MsAguarde( {|| aRetOln := PlsPtuOln(aDados,nil,AllTrim(cTranOri)+"."+Subs(PLSINTPAD(),2,3),,.F.,nil,nil,nil,@cMsgXsdErr ) }, 'Comunicando' , STR0177, .F.) //"Aguarde..."
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Verifica se houve retorno 00210/00310 (falha na transacao)     			 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
    If Len(aRetOln) > 0 .And. PlsPtuGet("CD_TRANS",aRetOln[1]) == "00310"
        BCT->(DbSetOrder(4))//BCT_FILIAL+BCT_CODOPE+BCT_CODED2
        If BCT->(DbSeek(xFilial("BCT")+PlsIntPad()+PlsPtuGet("CD_MENS_EX",aRetOln[1])))
            Aviso( STR0120, BCT->(BCT_PROPRI+BCT_CODGLO)+" - "+BCT->BCT_DESCRI,{ STR0146 }, 2 )	//"Atencao" //"Time out.Operadora fora do Ar." //"Ok"
        Else 
            PLSPOSGLO(PLSINTPAD(),__aCdCri065[1],__aCdCri065[2])       
            Aviso( STR0120,__aCdCri065[1]+" - "+PLSBCTDESC(),{ STR0146 }, 2 )	//"Atencao" //"Time out.Operadora fora do Ar." //"Ok"
        EndIf 
        Return	  
    EndIf 
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Trata o Retorno da Comunicacao											 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If Len(aRetOln) > 0
        If PlsPtuGet("ID_CONFIRM",aRetOln[1]) == "S" .And. Len(aRetOln[2]) == 0
            Aviso( STR0120,STR0179,{ STR0146 }, 2 )  			   			    //"Atencao" //"Inconsistencia no retorno!" //"Ok"
	    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
        //Ё Verifica se foi enviada a transacao correta na resposta       			 |
        //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        ElseIf PlsPtuGet("CD_TRANS ",aRetOln[1]) <> "00419"
            AaDd(aLog,{STR0425,STR0426+"00419"})//"TransaГЦo de Resposta Incorreta"#"Diferente de"	
            PLSCRIGEN(aLog,{ {STR0243,"@C",90} , {STR0244,"@C",80 } },STR0245) //"Campo"###"Conteudo"###"Resumo da Comunicacao"		     
        //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
        //Ё Verifica se foi enviada uma critica na resposta 00419					 |
        //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        ElseIf  PlsPtuGet("CD_TRANS ",aRetOln[1]) == "00419" .And. ;
        	( (PlsPtuGet("CD_MENS_ER ",aRetOln[1]) <> "0000" .And. !lPTUOn60) .Or. ; 
        	   (!Empty(PlsPtuGet("CD_MENS_ER ",aRetOln[1]))  .And. lPTUOn60) )
            Do Case
            	Case PlsPtuGet("CD_MENS_ER ",aRetOln[1]) == "5001"
        			cDescCri := " -> Nenhum registro encontrado"		 
                Case PlsPtuGet("CD_MENS_ER ",aRetOln[1]) == "5002"
        	    	cDescCri := " -> Problemas no processamento"	
        	    Case PlsPtuGet("CD_MENS_ER ",aRetOln[1]) == "5003" 
        	    	cDescCri := " -> Unimed Offline nЦo responde esta transaГЦo"	 
            EndCase
            
        	If PlsPtuGet("ID_CONFIRM ",aRetOln[1]) == "X"  
        		Aviso( STR0120,"RequisiГЦo Negada. CrМtica: " +PlsPtuGet("CD_MENS_ER ",aRetOln[1])+cDescCri,{ STR0146 }, 2 ) 
            ElseIf PlsPtuGet("ID_CONFIRM ",aRetOln[1]) == "N"  
	            Aviso( STR0120,"RequisiГЦo apresentou erro(s). CrМtica: " +PlsPtuGet("CD_MENS_ER ",aRetOln[1])+cDescCri,{ STR0146 }, 2 )  
	        EndIf     
        //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
        //Ё Processa resposta                                    					 |
        //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        Else  
            BA0->(DbSetOrder(1))
            BA0->(MsSeek(xFilial("BA0")+cCodUnimed)) 
            cNomOpe := BA0->BA0_NOMINT
            //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Exibe dados parametros informados pelo usuario	    					 |
            //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
            AaDd(aLog,{STR0427,""})//"Parametros da Pesquisa" 
            AaDd(aLog,{"",""})
            AaDd(aLog,{STR0237,cCodUnimed+" - "+cNomOpe})//"Operadora Origem	
            AaDd(aLog,{STR0458,cNomePrest})//"Nome Prestador" 	   									
            AaDd(aLog,{STR0458,cCNPJ})//"CNPJ/CPF Prestador" 
            AaDd(aLog,{STR0460,cSigla})//"Sigla Conselho"	
            AaDd(aLog,{STR0461,cNumConsel})//"NЗmero Conselho" 							
            AaDd(aLog,{STR0462,cUF})//"UF" 							
            AaDd(aLog,{STR0241,cTranOri})//Transacao Origem 
            //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Se a resposta veio negativa, finaliza o log e apresenta a critica        |
            //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
            If PlsPtuGet("ID_CONFIRM",aRetOln[1]) == "N"  
                AaDd(aLog,{"----------------------------","------------------------------------"})	  
                If PlsPtuGet("CD_MENS_ER",aRetOln[1]) <> "0000"
                    BCT->(DbSetOrder(4))//BCT_FILIAL+BCT_CODOPE+BCT_CODED2
                    If BCT->(DbSeek(xFilial("BCT")+PlsIntPad()+PlsPtuGet("CD_MENS_ER",aRetOln[1])))   
                        AaDd(aLog,{STR0432,PlsPtuGet("CD_MENS_ER",aRetOln[1])})//"CСdigo Mensagem Erro"
                        AaDd(aLog,{STR0433,BCT->(BCT_PROPRI+BCT_CODGLO)+" - "+BCT->BCT_DESCRI})//"CrМtica Sistema"    
                    Else    
                        AaDd(aLog,{STR0432,PlsPtuGet("CD_MENS_ER",aRetOln[1])})//"CСdigo Mensagem Erro"
                        AaDd(aLog,{STR0433,STR0434})//"CrМtica Sistema"#"NЦo foi encontrada a crМtica correspondente na tabela BCT"   
                    EndIf 
                Else
                    AaDd(aLog,{STR0432,PlsPtuGet("CD_MENS_ER",aRetOln[1])})//"CСdigo Mensagem Erro"
                EndIf 
            //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Exibe prestadores retornados pela Unimed                                 |
            //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды          
            Else 
                AaDd(aLog,{"",""}) 
                AaDd(aLog,{"----------------------------","------------------------------------"})
                AaDd(aLog,{STR0463,""})//"Prestadores Encontrados"
                AaDd(aLog,{"----------------------------","------------------------------------"})
                For nFor := 1 to len(aRetOln[2])
                    AaDd(aLog,{STR0458,PlsPtuGet("NM_PREST",aRetOln[2][nFor])})//Nome Prestador
                    AaDd(aLog,{STR0464,PlsPtuGet("CD_UNI_PRE",aRetOln[2][nFor])})//"Unimed Prestador" 
                    AaDd(aLog,{STR0135,PlsPtuGet("CD_PREST",aRetOln[2][nFor])})//"CСdigo Prestador"
                    
                    BAQ->(DbSetOrder(5))//BAQ_FILIAL+BAQ_INTERC
	                If BAQ->(DbSeek(xFilial("BAQ")+PlsPtuGet("CD_ESPEC",aRetOln[2][nFor]))) .And. BAQ->(FieldPos("BAQ_INTERC")) > 0  
		                AaDd(aLog,{STR0465,PlsPtuGet("CD_ESPEC",aRetOln[2][nFor])+" - "+BAQ->BAQ_DESCRI})//"Especialidade"  
		            Else
                        AaDd(aLog,{STR0465,PlsPtuGet("CD_ESPEC",aRetOln[2][nFor])})//"Especialidade"  
                    EndIf
                    
                    If PlsPtuGet("ID_ALTO_CU",aRetOln[2][nFor]) == "1"
                        AaDd(aLog,{STR0466,STR0326})//"Alto Custo"#"Sim"  
                    ElseIf PlsPtuGet("ID_ALTO_CU",aRetOln[2][nFor]) $ "2"
                        AaDd(aLog,{STR0466,"Tabela Propria"})//"Alto Custo"#"Tabela Propria"       
                    ElseIf PlsPtuGet("ID_ALTO_CU",aRetOln[2][nFor]) $ "3"
                        AaDd(aLog,{STR0466,"Basico"})//"Alto Custo"#"Basico"    
                    EndIf  

                    If PlsPtuGet("TP_REDE_MIN",aRetOln[2][nFor]) == "1"
                        AaDd(aLog,{"Tipo de Rede","BАsica"})
                    ElseIf PlsPtuGet("TP_REDE_MIN",aRetOln[2][nFor]) $ "2"
                        AaDd(aLog,{"Tipo de Rede","Especial (Tabela PrСpria)"})//"Alto Custo"#"Tabela Propria"       
                    ElseIf PlsPtuGet("TP_REDE_MIN",aRetOln[2][nFor]) $ "3"
                        AaDd(aLog,{"Tipo de Rede","Master (Alto Custo)"})//"Alto Custo"#"Basico"    
                    EndIf  
                    AaDd(aLog,{"----------------------------","------------------------------------"})
               Next
	        EndIf   
	        //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Apresenta o resultado da transacao                                       |
            //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
            PLSCRIGEN(aLog,{ {STR0243,"@C",90} , {STR0244,"@C",80 } },STR0245) //"Campo"###"Conteudo"###"Resumo da Comunicacao"
	    EndIf    
	Else
	   	PLSPOSGLO(PLSINTPAD(),__aCdCri065[1],__aCdCri065[2])
		If !Empty(cMsgXsdErr)
			MsgInfo(cMsgXsdErr)
		Else	
			Aviso( STR0120,__aCdCri065[1]+" - "+PLSBCTDESC(),{ STR0146 }, 2 )	//"Atencao" //"Time out.Operadora fora do Ar." //"Ok"
		EndIf  
		AaDd(aRet,{"3" ,"000",{ { __aCdCri065[1],PLSBCTDESC(),"" } } ,"","",""} )  
	EndIf    
EndIf	

Return  

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSUSRPTUA Ё Autor ЁMicrosiga       		Ё Data Ё 14.12.10 Ё╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Consulta de Dados do BeneficiАrio no Ptu Online (00302)    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSUSRPTUA()
LOCAL cTitulo := STR0418 //"Consulta Dados do Beneficiario"    
LOCAL oFontTit     
LOCAL oListBox                       
LOCAL bOKFor    := {|| IIF(VldConsPTU("1",cCodUnimed,cMatric,cFirstName,cLastName,dDataNasc,nil),(nOpca := 1, oDlg:End()),nOpca := 0) } 
LOCAL bCancel   := {|| nOpca := 0, oDlg:End() }    
LOCAL nOpca     := 0  
LOCAL nFor      := 0
LOCAL nLin      := 050
LOCAL cCodUnimed := Space(4)
LOCAL cMatric    := Space(17)
LOCAL cFirstName := Space(25)  
LOCAL cLastName  := Space(10) 
LOCAL cCPF       := Space(11)   
LOCAL cCNS       := Space(15) 
LOCAL dDataNasc  := Ctod(Space(8))  
LOCAL aDados     := {} 
LOCAL aLog       := {}    
LOCAL aRetOln    := {}  
LOCAL aRet       := {}

LOCAL cDescCri   := ""
LOCAL cMsgXsdErr := ""
LOCAL cAcomod    := ""
LOCAL cAbrang    := ""
LOCAL cData      := ""
LOCAL lPTUOn60   := Alltrim(GetNewPar("MV_PTUVEON","35")) >= "60" 

DEFINE FONT oFontTit NAME "Arial" SIZE 000,-011 

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis que serao utilizadas                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If PLSALIASEX("BSN")
    cTranOri := StrZero( Val( BSN->(GetSx8Num("BSN","BSN_SEQUEN") ) ),10)
    BSN->(RecLock("BSN",.T.))
        BSN->BSN_FILIAL := xFilial("BSN")
      	BSN->BSN_SEQUEN := cTranOri
    BSN->(MsUnLock())        
    ConfirmSX8()
Endif       
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define dialogo...                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DEFINE MSDIALOG oDlg TITLE cTitulo FROM 008.0,010.3 TO 034.4,100.3

   @ 020,005 SAY oSay PROMPT STR0419  SIZE 330,010 OF oDlg PIXEL  COLOR CLR_RED //"Consulta dados de beneficiАrios atravИs da transaГЦo on-line"
   
   @ nLin,005 SAY oSay PROMPT STR0420  SIZE 080,010 OF oDlg PIXEL COLOR CLR_RED//"CСdigo Unimed"
   @ nLin,100 MSGET cCodUnimed SIZE 080,006 OF oDlg PIXEL FONT oFontTit COLOR CLR_BLACK 
   
   nLin += 15
   @ nLin,005 SAY oSay PROMPT STR0421  SIZE 080,010 OF oDlg PIXEL COLOR CLR_RED //"MatrМcula"
   @ nLin,100 MSGET cMatric SIZE 080,006 OF oDlg PIXEL FONT oFontTit COLOR CLR_BLACK WHEN {||Empty(cCPF) .And. Empty(cCNS) .And. Empty(dDataNasc) .And. Empty(cFirstName) .And. Empty(cLastName)} 
   
   nLin += 15
   @ nLin,005 SAY oSay PROMPT STR0422  SIZE 080,010 OF oDlg PIXEL COLOR CLR_RED //"Data Nascimento"
   @ nLin,100 MSGET dDataNasc SIZE 080,006 OF oDlg PIXEL FONT oFontTit COLOR CLR_BLACK WHEN {||Empty(cMatric) .And. Empty(cCPF) .And. Empty(cCNS) }
   
   nLin += 15
   @ nLin,005 SAY oSay PROMPT STR0423  SIZE 080,010 OF oDlg PIXEL COLOR CLR_RED //"Primeiro Nome do BeneficiАrio"
   @ nLin,100 MSGET cFirstName SIZE 080,006 OF oDlg PIXEL FONT oFontTit COLOR CLR_BLACK WHEN {||Empty(cMatric) .And. Empty(cCPF) .And. Empty(cCNS)}     
   
   nLin += 15
   @ nLin,005 SAY oSay PROMPT STR0424  SIZE 080,010 OF oDlg PIXEL COLOR CLR_RED //"зltimo Nome do BeneficiАrio"
   @ nLin,100 MSGET cLastName SIZE 080,006 OF oDlg PIXEL FONT oFontTit COLOR CLR_BLACK WHEN {||Empty(cMatric) .And. Empty(cCPF) .And. Empty(cCNS)}    
   
   If lPTUOn60 
		nLin += 15
		@ nLin,005 SAY oSay PROMPT "Cadastro Pessoa FМsica - CPF" SIZE 080,010 OF oDlg PIXEL COLOR CLR_RED //"Cadastro Pessoa FМsica - CPF"
		@ nLin,100 MSGET cCPF SIZE 080,006 OF oDlg PIXEL FONT oFontTit COLOR CLR_BLACK WHEN {||Empty(cMatric) .And. Empty(cCNS) .And. Empty(dDataNasc) .And. Empty(cFirstName) .And. Empty(cLastName)} 
   
		nLin += 15
		@ nLin,005 SAY oSay PROMPT "CartЦo Nacional de SaЗde - CNS"  SIZE 080,010 OF oDlg PIXEL COLOR CLR_RED //"CartЦo Nacional de SaЗde - CNS"
		@ nLin,100 MSGET cCNS SIZE 080,006 OF oDlg PIXEL FONT oFontTit COLOR CLR_BLACK WHEN {||Empty(cMatric) .And. Empty(cCPF) .And. Empty(dDataNasc) .And. Empty(cFirstName) .And. Empty(cLastName)} 
   EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ativa dialogo....                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
ACTIVATE MSDIALOG oDlg CENTERED ON INIT Eval( { || EnChoiceBar(oDlg,bOKFor,bCancel,.F.) } )

If nOpca == 1     
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Verifica se a variavel existe											 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
    If Type('lComunica') == "U"
       lComunica := .T.
    EndIf
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Checa se tem comunicacao												 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
    If GetNewPar("MV_PTUVEON","50") < "60" .And. ! PlsPtuConn()
        lComunica := .F.
        If PLSPOSGLO(PLSINTPAD(),__aCdCri064[1],__aCdCri064[2])          
	        PlsPtuLog(__aCdCri064[1]+" - "+PLSBCTDESC())
	        MsgAlert(__aCdCri064[1]+" - "+PLSBCTDESC())
        Else
	        MsgAlert(STR0389)//"Critica desabilitada!"
        EndIf
        Return()
    EndIf 
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Monta array com dados para gerar a transacao 00312                       Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    PlsPtuPut("CD_TRANS","00412",aDados)  
    PlsPtuPut("CUNIDOM",cCodUnimed,aDados)
    PlsPtuPut("CD_UNI_BEN",cCodUnimed,aDados)
    PlsPtuPut("NR_IDENT_E",cTranOri,aDados)
    PlsPtuPut("CD_UNI",cCodUnimed,aDados)
    PlsPtuPut("ID_BENEF",Substr(cMatric,5,13),aDados)
    PlsPtuPut("DT_NASC",DtoS(dDataNasc),aDados)  
    PlsPtuPut("NM_BENEF",cFirstName,aDados)
    PlsPtuPut("SB_NM_BENE",cLastName,aDados)     
    If lPTUOn60 
		PlsPtuPut("NR_CPF",cCPF,aDados)
		PlsPtuPut("NR_CNS",cCNS,aDados)
    EndIf    
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Comunicacao e tratamneto												 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    MsAguarde( {|| aRetOln := PlsPtuOln(aDados,nil,AllTrim(cTranOri)+"."+Subs(PLSINTPAD(),2,3),,.F.,nil,nil,nil,@cMsgXsdErr ) }, 'Comunicando' , STR0177, .F.) //"Aguarde..."

    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Verifica se houve retorno 00210/00310 (falha na transacao)       		 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
    If Len(aRetOln) > 0 .And. PlsPtuGet("CD_TRANS",aRetOln[1]) == "00310"
        BCT->(DbSetOrder(4))//BCT_FILIAL+BCT_CODOPE+BCT_CODED2
        If BCT->(DbSeek(xFilial("BCT")+PlsIntPad()+PlsPtuGet("CD_MENS_EX",aRetOln[1])))
            Aviso( STR0120, BCT->(BCT_PROPRI+BCT_CODGLO)+" - "+BCT->BCT_DESCRI,{ STR0146 }, 2 )	//"Atencao" //"Time out.Operadora fora do Ar." //"Ok"
        Else  
            PLSPOSGLO(PLSINTPAD(),__aCdCri065[1],__aCdCri065[2])      
            Aviso( STR0120,__aCdCri065[1]+" - "+PLSBCTDESC(),{ STR0146 }, 2 )	//"Atencao" //"Time out.Operadora fora do Ar." //"Ok"
        EndIf 
        Return	  
    EndIf 
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Trata o Retorno da Comunicacao											 |
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If Len(aRetOln) > 0
        If PlsPtuGet("ID_CONFIRM",aRetOln[1]) == "S" .And. Len(aRetOln[2]) == 0  
            Aviso( STR0120,STR0179,{ STR0146 }, 2 )  			   			    //"Atencao" //"Inconsistencia no retorno!" //"Ok"
        //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
        //Ё Verifica se foi enviada a transacao correta na resposta					 |
        //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        ElseIf PlsPtuGet("CD_TRANS ",aRetOln[1]) <> "00413"
            AaDd(aLog,{STR0425,STR0426+"00413"})//"Transacao de Resposta Incorreta"##"Diferente de "
            PLSCRIGEN(aLog,{ {STR0243,"@C",90} , {STR0244,"@C",80 } },STR0245) //"Campo"###"Conteudo"###"Resumo da Comunicacao"		
        //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
        //Ё Verifica se foi enviada uma critica na resposta 00413					 |
        //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        ElseIf  PlsPtuGet("CD_TRANS ",aRetOln[1]) == "00413" .And. ;
        ( (!lPTUOn60 .And. PlsPtuGet("CD_MENS_ER ",aRetOln[1]) <> "0000") .Or. ;
           (lPTUOn60 .And. !Empty(PlsPtuGet("CD_MENS_ER ",aRetOln[1]))  )  )
        
            Do Case
            	Case PlsPtuGet("CD_MENS_ER ",aRetOln[1]) == "5001"
        			cDescCri := " -> Nenhum registro encontrado"		 
                Case PlsPtuGet("CD_MENS_ER ",aRetOln[1]) == "5002"
        	    	cDescCri := " -> Problemas no processamento"	
        	    Case PlsPtuGet("CD_MENS_ER ",aRetOln[1]) == "5003" 
        	    	cDescCri := " -> Unimed Offline nЦo responde esta transaГЦo"	 
            EndCase
            
        	If PlsPtuGet("ID_CONFIRM ",aRetOln[1]) == "X"  
        		Aviso( STR0120,"RequisiГЦo Negada. CrМtica: " +PlsPtuGet("CD_MENS_ER ",aRetOln[1])+cDescCri,{ STR0146 }, 2 ) 
            ElseIf PlsPtuGet("ID_CONFIRM ",aRetOln[1]) == "N"  
	            Aviso( STR0120,"RequisiГЦo apresentou erro(s). CrМtica: " +PlsPtuGet("CD_MENS_ER ",aRetOln[1])+cDescCri,{ STR0146 }, 2 )  
	        EndIf     
        //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
        //Ё Processa resposta                                   					 |
        //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        Else
            BA0->(DbSetOrder(1))
            BA0->(MsSeek(xFilial("BA0")+cCodUnimed)) 
            cNomOpe := BA0->BA0_NOMINT
            //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Exibe parametros informados pelo usuario			    				 |
            //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
            AaDd(aLog,{STR0427,""})//Parametros da Pesquisa   
            AaDd(aLog,{"",""}) 	
            AaDd(aLog,{STR0237,cCodUnimed+" - "+cNomOpe})//"Operadora Origem   
            AaDd(aLog,{STR0428,cMatric})//"MatrМcula" 
            cData := DtoS(dDataNasc)
            cData := Substr(cData,7,2)+"/"+Substr(cData,5,2)+"/" +Substr(cData,1,4)
            AaDd(aLog,{STR0429,cData})//"Data Nascimento"
            AaDd(aLog,{STR0430,cFirstName})//""Primeiro Nome" 	   									
            AaDd(aLog,{STR0431,cLastName})//"зltimo Nome" 						
            AaDd(aLog,{STR0241,cTranOri})//Transacao Origem 
            //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Se a resposta veio negativa, finaliza o log e apresenta a critica        |
            //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
            If PlsPtuGet("ID_CONFIRM",aRetOln[1]) == "N"  
                AaDd(aLog,{"----------------------------","------------------------------------"})	  
                If PlsPtuGet("CD_MENS_ER",aRetOln[1]) <> "0000"
                    BCT->(DbSetOrder(4))//BCT_FILIAL+BCT_CODOPE+BCT_CODED2
                    If BCT->(DbSeek(xFilial("BCT")+PlsIntPad()+PlsPtuGet("CD_MENS_ER",aRetOln[1])))   
                        AaDd(aLog,{STR0432,PlsPtuGet("CD_MENS_ER",aRetOln[1])})//"CСdigo Mensagem Erro"
                        AaDd(aLog,{STR0433,BCT->(BCT_PROPRI+BCT_CODGLO)+" - "+BCT->BCT_DESCRI})//"CrМtica Sistema"    
                    Else    
                        AaDd(aLog,{STR0432,PlsPtuGet("CD_MENS_ER",aRetOln[1])})////"CСdigo Mensagem Erro"
                        AaDd(aLog,{STR0433,STR0434})//"CrМtica Sistema"##"NЦo foi encontrada a crМtica correspondente na tabela BCT"  
                    EndIf 
                Else
                    AaDd(aLog,{STR0432,PlsPtuGet("CD_MENS_ER",aRetOln[1])})////"CСdigo Mensagem Erro"
                EndIf 
            //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Exibe usuarios enviados pela Unimed                                      |
            //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды          
            Else 
                AaDd(aLog,{"",""}) 
                AaDd(aLog,{"----------------------------","------------------------------------"})
                AaDd(aLog,{STR0435,""})//"BeneficiАrios Encontrados"
                AaDd(aLog,{"----------------------------","------------------------------------"})
                For nFor := 1 to len(aRetOln[2])
                    AaDd(aLog,{STR0436,PlsPtuGet("NM_BENEF",aRetOln[2][nFor])})//"Nome"
                    
                    cData := PlsPtuGet("DT_NASC",aRetOln[2][nFor])
                    cData := Substr(cData,7,2)+"/"+Substr(cData,5,2)+"/" +Substr(cData,1,4)
                    AaDd(aLog,{STR0429,cData})//Data Nascimento 
                      
                    AaDd(aLog,{STR0437,PlsPtuGet("M_EMPR_ABR",aRetOln[2][nFor])})//"Empresa Abreviada"
                    AaDd(aLog,{STR0438,PlsPtuGet("CD_UNI",aRetOln[2][nFor])})//"Unimed BeneficiАrio"  
                    AaDd(aLog,{STR0428,PlsPtuGet("CD_UNI",aRetOln[2][nFor])+PlsPtuGet("ID_BENEF",aRetOln[2][nFor])})//"MatrМcula"
                    AaDd(aLog,{STR0439,PlsPtuGet("NM_COMPL_B",aRetOln[2][nFor])})//"Nome Completo
                    AaDd(aLog,{STR0440,PlsPtuGet("NM_PLANO",aRetOln[2][nFor])})//"Plano"         
                    
                    cAcomod := Alltrim(PlsPtuGet("TP_ACOMOD",aRetOln[2][nFor]))
                    Do Case           
                        Case Upper(cAcomod) == "A"
                        	cAcomod := STR0619 //"A=Coletiva"
                        Case Upper(cAcomod) == "B"
                        	cAcomod := STR0620 //"B=Individual" 
                        Case Upper(cAcomod) == "C"
                        	cAcomod := STR0621 //"C=NЦo Se Aplica" 
                    EndCase    				
                    AaDd(aLog,{STR0441,cAcomod})//"AcomodaГЦo"   
                    
                    cAbrang := PlsPtuGet("TP_ABRANGE",aRetOln[2][nFor])
                    Do Case           
                        Case cAbrang == "1"
                            AaDd(aLog,{STR0442,STR0443})//"AbrangЙncia"#"1=Nacional"     
                        Case cAbrang == "2"
                            AaDd(aLog,{STR0442,STR0444})//"AbrangЙncia"#"2=Regional A - Grupo de Estados"          
                        Case cAbrang == "3"
                            AaDd(aLog,{STR0442,STR0445})//"AbrangЙncia"#"3=Estadual"          
                        Case cAbrang == "4"
                            AaDd(aLog,{STR0442,STR0446})//"AbrangЙncia"#"4=Regional B - Grupo de MunicМpios"          
                        Case cAbrang == "5"
                            AaDd(aLog,{STR0442,STR0447})//"AbrangЙncia"#"5=Municipal"                               
                    EndCase 
                    AaDd(aLog,{STR0448,PlsPtuGet("CD_LCAT",aRetOln[2][nFor])})//"Local CobranГa" 
                     
                    cData := PlsPtuGet("DT_INCL_UN",aRetOln[2][nFor])
                   	If !Empty(cData)
                    	cData := Substr(cData,7,2)+"/"+Substr(cData,5,2)+"/" +Substr(cData,1,4)    
                    EndIf
                    AaDd(aLog,{STR0449,cData})//"Data InclusЦo"
                    
                    cData := PlsPtuGet("DT_EXCL_UN",aRetOln[2][nFor])
                    cData := Substr(cData,7,2)+"/"+Substr(cData,5,2)+"/" +Substr(cData,1,4)    
                    AaDd(aLog,{STR0450,cData})//"Data ExclusЦo" 
                    
                    cData := PlsPtuGet("DT_VAL_CAR",aRetOln[2][nFor])
                    cData := Substr(cData,7,2)+"/"+Substr(cData,5,2)+"/" +Substr(cData,1,4) 
                    AaDd(aLog,{STR0451,cData})//"Data Validade CartЦo"
                    
                    If PlsPtuGet("TP_SEXO",aRetOln[2][nFor])$ "Mm"  
                        AaDd(aLog,{STR0452,STR0453})//Sexo#Masculino  
                    ElseIf PlsPtuGet("TP_SEXO",aRetOln[2][nFor])$ "Ff"
                        AaDd(aLog,{STR0452,STR0454})//Sexo#Feminino    
                    EndIf  
                    AaDd(aLog,{STR0455,PlsPtuGet("NR_VIA_CAR",aRetOln[2][nFor])})//Via CartЦo 
                              
                   	AaDd(aLog,{"Rede de Atendimento",PlsPtuGet("CD_REDE",aRetOln[2][nFor])})//Rede de Atendimento
                   	Do Case
                   		Case PlsPtuGet("ID_PLANO",aRetOln[2][nFor]) == "1"
                   			AaDd(aLog,{"Identificador do plano","1 - Plano NЦo Regulamentado"})//1 - Plano NЦo Regulamentado
                   		Case PlsPtuGet("ID_PLANO",aRetOln[2][nFor]) == "2"  
                   			AaDd(aLog,{"Identificador do plano","2 - Plano Adaptado"})//2 - Plano Adaptado
                   		Case PlsPtuGet("ID_PLANO",aRetOln[2][nFor]) == "3"
                   			AaDd(aLog,{"Identificador do plano","3 - Plano Regulamentado"})//3 - Plano Regulamentado
                   	EndCase
             

                    AaDd(aLog,{"----------------------------","------------------------------------"})        
                Next
            EndIf
            //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Apresenta o resultado da transacao                                       |
            //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
            PLSCRIGEN(aLog,{ {STR0243,"@C",90} , {STR0244,"@C",80 } },STR0245) //"Campo"###"Conteudo"###"Resumo da Comunicacao"
        EndIf    
    Else    
    	PLSPOSGLO(PLSINTPAD(),__aCdCri065[1],__aCdCri065[2]) 
        AaDd(aRet,{"3" ,"000",{ { __aCdCri065[1],PLSBCTDESC(),"" } } ,"","",""} )
    	If !Empty(cMsgXsdErr)
    		MsgInfo(cMsgXsdErr)
    	Else
	        Aviso( STR0120,__aCdCri065[1]+" - "+PLSBCTDESC(),{ STR0146 }, 2 )	//"Atencao" //"Time out.Operadora fora do Ar." //"Ok"
	    EndIf    
    EndIf    
EndIf	
    
Return          


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁVldConsPTU Ё Autor ЁMicrosiga       		Ё Data Ё 14.12.10 Ё╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Valida o preenchimento das consultas de dados do PTU OnLineЁ╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function VldConsPTU(cTipo,cCodUnimed,cMatric,cFirstName,cLastName,dDataNasc,cNomePres) 
LOCAL lRet := .T.                                                  

If Empty(cCodUnimed) .Or. cCodUnimed == PlsIntPad() .Or. (Val(cCodUnimed) < 1 .Or. Val(cCodUnimed) > 999) .Or. len(Alltrim(cCodUnimed)) <> 4
    Aviso( STR0120,STR0476,{ STR0146 }, 2 ) //"Atencao" //"CСdigo de operadora informado invАlido" //"Ok"
    lRet := .F.  
ElseIf cTipo == "1" .And. Empty(cMatric) .And. ((Empty(cFirstName) .And. Empty(cLastName) ) .Or. Empty(dDataNasc))
    Aviso( STR0120,STR0477,{ STR0146 }, 2 ) //"Atencao" //"NecessАrio informar a matrМcula OU primeiro/Зltimo nome e data de nascimento do beneficiАrio" //"Ok"
    lRet := .F.
ElseIf cTipo == "2" .And. Empty(cNomePres) 
    Aviso( STR0120,STR0478,{ STR0146 }, 2 ) //"Atencao" //"ObrigatСrio o preechimento do nome do prestador" //"Ok"
    lRet := .F.
ElseIf cTipo == "1" .And. !Empty(cMatric) .And. Empty(cFirstName) .And. Empty(cLastName) .And. len(Alltrim(cMatric)) <> 17
    Aviso( STR0120,"NecessАrio preencher a matrМcula completa (17 caracteres)",{ STR0146 }, 2 ) //"Atencao" //"NecessАrio preencher a matrМcula completa (17 caracteres)" //"Ok"
    lRet := .F.
EndIf

Return(lRet)   

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё RegTranB93 Ё Autor Ё Microsiga      		Ё Data Ё 11.08.14 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Registra transacao em processamento para evitar duplicidadeЁ╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function RegTranB93(cOpeSol,cTipTra,cNrTrol) 
Local lRet := .T.
Local cSql := ""
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё A cada meia hora limpa a tabela dos registros ja processados/deletados          |
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
If Substr(Time(),4,2) $ "00/30"
	cSql := " DELETE FROM " + RetSQLName("B93")
	cSql += " WHERE B93_FILIAL = '"+xFilial("B93")+"' AND D_E_L_E_T_ = '*' " 
	TCSqlExec(cSql)
EndIf 
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Deleta registros pendentes caso algum processamento nao foi finalizado por erro |
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
B93->(DbSetOrder(1))//B93_FILIAL+B93_OPESOL+B93_NRTROL+B93_TIPTRA
B93->(DbGoTop())
While !B93->(Eof())
	If Val(Substr(Time(),4,2)) - Val(Substr(B93->B93_HORA,3,2)) > 5 .Or. ;  
		( Val(Substr(Time(),1,2)) > Val(Substr(B93->B93_HORA,1,2)) .And. (Val(Substr(Time(),4,2)) +60) - Val(Substr(B93->B93_HORA,3,2)) > 5 ) .Or. ;
		dDataBase > B93->B93_DATA   
		 
		B93->(RecLock("B93",.F.))
		B93->(DbDelete())
		B93->(MsUnLock())
	
	EndIf
	B93->(DbSkip())
EndDo
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se a transacao esta em processamento                                   |
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
If B93->(DbSeek(xFilial("B93")+cOpeSol+cNrTrol+Space(TamSX3("B93_NRTROL")[1]-len(cNrTrol))+cTipTra))  
	PlsPtuLog(" ATENгцO")
	PlsPtuLog("******************************************************")  
	PlsPtuLog("A transacao '"+cNrTrol+"' da Operadora '"+cOpeSol+"' ainda esta em processamento." )
	PlsPtuLog("******************************************************")  
	PlsPtuLog("")   
	lRet := .F.	
Else
	B93->(RecLock("B93",.T.))
    B93->B93_FILIAL := xFilial("B93") 
    B93->B93_OPESOL := cOpeSol
    B93->B93_NRTROL := cNrTrol
    B93->B93_TIPTRA := cTipTra
    B93->B93_DATA   := dDataBase
    B93->B93_HORA   := Substr(Time(),1,2)+Substr(Time(),4,2)  
	B93->(MsUnLock())
EndIf

Return(lRet)  

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё DelTranB93 Ё Autor Ё Microsiga     		Ё Data Ё 11.08.14 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Finaliza processamento de uma transaco liberando a mesma   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function DelTranB93(cOpeSol,cTipTra,cNrTrol)     

B93->(DbSetOrder(1))//B93_FILIAL+B93_OPESOL+B93_NRTROL+B93_TIPTRA
If B93->(DbSeek(xFilial("B93")+cOpeSol+cNrTrol+Space(TamSX3("B93_NRTROL")[1]-len(cNrTrol))+cTipTra))    
	B93->(RecLock("B93",.F.))
	B93->(DbDelete())
	B93->(MsUnLock())
EndIf
 
Return

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё PTUDePaBTU Ё Autor Ё Microsiga     		Ё Data Ё 11.08.14 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Realiza De/Para de codigos procedimentos atraves da BTU    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PTUDePaBTU(cTipTab,cCodPro,cCodPad,lReceb,lEnvio)
Local lOk  := .F.
Local aRet := {}
Default lEnvio := .F.
Default lReceb := .F.

If lReceb
	BTU->(DbSetOrder(6))//BTU_FILIAL+BTU_ALIAS+BTU_CDTERM+BTU_CODTAB
	If BTU->(DbSeek(xFilial("BTU")+"BR8"+cCodPro))    
		
		While BTU->(BTU_FILIAL+BTU_ALIAS)+Alltrim(BTU->BTU_CDTERM) == xFilial("BTU")+"BR8"+Alltrim(cCodPro) .And. !BTU->(Eof())
			
			BR8->(DbSetOrder(1))	
	    	If BR8->(DbSeek(Rtrim(BTU->BTU_VLRSIS))) 

	    		Do Case
	    			Case cTipTab == "0" //ROL Unimed/AMB/CBHPM
	    				If Empty(BR8->BR8_TPPROC) .Or. BR8->BR8_TPPROC == "0"     
	    					lOk := .T.
	    				EndIf         
	    			Case cTipTab == "1" //ServiГos Hospitalares / Taxas / Complementos (CСdigos da Tabela C - Anexo 01)	  
	    				If BR8->BR8_TPPROC $ "34"
	    					lOk := .T.
	    				EndIf         
	    			Case cTipTab == "2" //Materiais (CСdigos da Tabela E - Anexo 01)
	    		   		If BR8->BR8_TPPROC $ "15"
	    					lOk := .T.
	    				EndIf     
	    			Case cTipTab == "3" //3 = Medicamentos (CСdigos da Tabela D - Anexo 01)
	    		   		If BR8->BR8_TPPROC $ "2"
	    					lOk := .T.
	    				EndIf      
	   				Case cTipTab == "4" //4 = ServiГo com Custo Fechado / Pacote (ainda sem cСdigos definidos)
	    		   		If BR8->BR8_TPPROC $ "678"
	    					lOk := .T.
	    				EndIf     	
	    		EndCase
	    	EndIf    
	    	If lOk
	    		Exit
	    	EndIf
	    	BTU->(DbSkip())
	    Enddo
	EndIf 
	If lOk       
		aRet := {BR8->BR8_CODPAD,Alltrim(BR8->BR8_CODPSA),BR8->BR8_DESCRI}      
	EndIf      

ElseIf lEnvio
	BR8->(DbSetOrder(1))	
	If BR8->(DbSeek(xFilial("BR8")+cCodPad+cCodPro)) 
		BTU->(DbSetOrder(7))//BTU_FILIAL+BTU_ALIAS+BTU_VLRSIS+BTU_CODTAB	
		If BTU->(DbSeek(xFilial("BTU")+"BR8"+BR8->(BR8_FILIAL+BR8_CODPAD+BR8_CODPSA)))
			lOk := .T.	
		EndIf
	EndIf
	If lOk                   
		aRet := {BR8->BR8_CODPAD,Alltrim(BTU->BTU_CDTERM),BR8->BR8_DESCRI}      
	EndIf      
	
EndIf

Return(aRet)

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё PLANEPTUON Ё Autor Ё Microsiga     		Ё Data Ё 13.10.14 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Cria guia de anexo para TISS 3.00.00                       Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLANEPTUON(aDados,aItens,aQuimio,aRadio,cGuiaRef,dDataAt)  
Local cSexo      := ""
Local cTipGui    := ""  
Local cNomSol    := ""
Local cTelSol    := ""
Local cEmailSol  := ""
Local cTpAnexo   := ""
Local cCidPri    := ""
Local cCidSec    := ""
Local cCidTer    := ""
Local cCidQua    := ""
Local cDiagHisPa := ""
Local cInfRelev  := ""
Local cDescCirur := ""       
Local cFinali    := ""    
Local cEstadi    := "" 
Local cEcog      := ""
Local cObserv    := ""
Local nI         := 0
Local nFor       := 0
Local aDadUsr    := PLSDADUSR(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1->BA1_TIPREG+BA1->BA1_DIGITO),"1", .F., dDataAt)
Local cSequen    := ""
Local cCodPad    := ""
Local cCodPro    := ""
Local cCodGloAud := '025'
Local nQtdPro    := 0
Local dDatPro 	 := ctod("")
Local dDataCirur := ctod("")
Local aRetAux    := PLSXVLDCAL(dDataBase,PLSINTPAD(),.F.,"","")
Local aRet       := {}
Local aHisCri  	 := {}    
Local aDadCri    := {}
Local aCabCri    := {}
Local aVetCri    := {}
Local aDadB4A    := {}
Local aChaveGen  := {}
Local lAuditoria := .F.          
Local cCodGlo    := ""
Local cDesGlo    := ""
Local cCodMot    := ""
Local cObsMot    := ""
Local cPartci    := ""
Local cUniMed    := ""   
Local cTotDosag  := ""
Local cNivAutCri := ""    
Local cChaveNiv  := ""   
Local cAliasPro  := ""
Local cAliasCri  := ""
Local cAliasAut  := ""     
Local cNodulo    := ""
Local cTumor     := ""
Local cMetastase := ""
Local cUnMedida  := "" 
Local cDiaCiclAt := ""
Local nSeqMov    := 1 
Local nSeqCri    := 1
Local cSeqB4C    := ""
Local dDatDia	 := ctod("")
Local dDatPre  	 := ctod("")
Local lRet       := .F.
Local lPTUOn60   := Alltrim(GetNewPar("MV_PTUVEON","35")) >= "60" 
PRIVATE aAutForAnx := {} 

//Coleta dados para o cabecalho
If PlsPtuGet("TP_SEXO",aDados) == "1" //Masculino
	cSexo := "1"
ElseIf PlsPtuGet("TP_SEXO",aDados) == "3" //Feminino
	cSexo := "2"  	
EndIf    
  
//Quimio
If PlsPtuGet("TP_ANEXO",aItens[1]) == "1" 
	cTipGui		:= '07' 
	cTpAnexo   	:= "2"  
	cNomSol    	:= PlsPtuGet("NM_SOL_QUI",aQuimio)
	cTelSol    	:= PlsPtuGet("NR_TEL_QUI",aQuimio)
	cEmailSol  	:= PlsPtuGet("END_EM_QUI",aQuimio)
	cCidPri    	:= PlsPtuGet("CD_CID1",aQuimio) 
	cCidSec    	:= PlsPtuGet("CD_CID2",aQuimio) 
	cCidTer    	:= PlsPtuGet("CD_CID3",aQuimio) 
	cCidQua    	:= PlsPtuGet("CD_CID4",aQuimio)   
	dDataCirur 	:= Stod(PlsPtuGet("DT_CIRURGI",aQuimio))  
	dDatDia    	:= StoD(PlsPtuGet("DT_DIAG",aQuimio))      
	cFinali    	:= PlsPtuGet("CD_FINALID",aQuimio)  
	cEstadi    	:= PlsPtuGet("CD_ESTADIA",aQuimio)
	cEcog      	:= PlsPtuGet("CD_ECOG",aQuimio)  
	dDatPre    	:= Stod(PlsPtuGet("DT_IRRAD",aQuimio))
    
	If lPTUOn60 
		cObserv    	:= PlsPtuGet("DS_QUIMIO",aQuimio)
		cDiagHisPa 	:= PlsPtuGet("DS_DIAG_QU",aQuimio)
		cInfRelev  	:= PlsPtuGet("DS_INF_QUI",aQuimio)    
	Else
		cObserv    	:= PlsPtuGet("DS_QUIMIO",aDados)
		cDiagHisPa 	:= PlsPtuGet("DS_DIAG_QU",aDados)
		cInfRelev  	:= PlsPtuGet("DS_INF_QUI",aDados)    
	EndIf
	
	cDescCirur 	:= PlsPtuGet("DS_CIRURGI",aQuimio)  
	// VersЦo 6.0
	cNodulo    := PlsPtuGet("CL_NODULO",aQuimio)
	cTumor     := PlsPtuGet("CL_TUMOR",aQuimio)
	cMetastase := PlsPtuGet("CL_METASTASE",aQuimio)
	cDiaCiclAt := PlsPtuGet("QT_DIAS_CICLO",aQuimio)
//Radio
ElseIf PlsPtuGet("TP_ANEXO",aItens[1]) == "2"
	cTipGui 	:= '08'
	cTpAnexo   	:= "1"      
	cNomSol    	:= PlsPtuGet("NM_SOL_RAD",aRadio)
	cTelSol    	:= PlsPtuGet("NR_TEL_RAD",aRadio)
	cEmailSol  	:= PlsPtuGet("END_EM_RAD",aRadio)                                 
	cCidPri    	:= PlsPtuGet("CD_CID1",aRadio) 
	cCidSec    	:= PlsPtuGet("CD_CID2",aRadio) 
	cCidTer    	:= PlsPtuGet("CD_CID3",aRadio) 
	cCidQua    	:= PlsPtuGet("CD_CID4",aRadio)  
	cDescCirur 	:= PlsPtuGet("DS_CIRURGI",aRadio)      
	dDataCirur 	:= Stod(PlsPtuGet("DT_CIRURGI",aRadio))  
	dDatDia    	:= StoD(PlsPtuGet("DT_DIAG",aRadio))       
	cFinali    	:= PlsPtuGet("CD_FINALID",aRadio) 
	cEstadi    	:= PlsPtuGet("CD_ESTADIA",aRadio)  
	cEcog      	:= PlsPtuGet("CD_ECOG",aRadio)   
	dDatPre    	:= Stod(PlsPtuGet("DT_PREV_AD",aRadio))
    
	If lPTUOn60     
		cDiagHisPa 	:= PlsPtuGet("DS_DIAG_RA",aRadio) 
		cInfRelev  	:= PlsPtuGet("DS_INF_RAD",aRadio) 
		cObserv    	:= PlsPtuGet("DS_RADIO",aRadio)       
	Else
		cDiagHisPa 	:= PlsPtuGet("DS_DIAG_RA",aDados) 
		cInfRelev  	:= PlsPtuGet("DS_INF_RAD",aDados) 
		cObserv    	:= PlsPtuGet("DS_RADIO",aDados)         
	EndIf
	
// OPME
ElseIf PlsPtuGet("TP_ANEXO",aItens[1]) == "3"
	cTipGui  	:= '09'
	cTpAnexo   	:= "3"
	cNomSol    	:= PlsPtuGet("NM_SOL_OPM",aQuimio) 
	cTelSol    	:= PlsPtuGet("NR_TEL_OPM",aQuimio)  
	cEmailSol  	:= PlsPtuGet("END_EM_OPM",aQuimio)  
	 		   
	cObserv    	:= PlsPtuGet("DS_SERVICO",aDados) 
	cNomSol    	:= PlsPtuGet("NM_SOL_OPM",aDados)
	cTelSol    	:= PlsPtuGet("NR_TEL_OPM",aDados)
	cEmailSol  	:= PlsPtuGet("END_EM_OPM",aDados)  
	dDatPre    	:= ctod("") 
Endif 	 
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona indices    															|
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
BEA->(DbSetOrder(1))//BEA_FILIAL + BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT + DTOS(BEA_DATPRO) + BEA_HORPRO 
BEG->(DbSetOrder(1))//BEG_FILIAL + BEG_OPEMOV + BEG_ANOAUT + BEG_MESAUT + BEG_NUMAUT + BEG_SEQUEN
BE2->(DbSetOrder(1))//BE2_FILIAL + BE2_OPEMOV + BE2_ANOAUT + BE2_MESAUT + BE2_NUMAUT + BE2_SEQUEN  
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona na Operadora															|
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
BA0->(DbSetOrder(1))//BA0_FILIAL+BA0_CODIDE+BA0_CODINT
BA0->(DbSeek(xFilial("BA0")+PlsIntPad()))
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta cabecalho B4A																|
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aadd(aDadB4A,{"B4A_OPEMOV",PlsIntPad() })
aadd(aDadB4A,{"B4A_REGANS",Alltrim(BA0->BA0_SUSEP) })
aadd(aDadB4A,{"B4A_GUIREF",cGuiaRef })
aadd(aDadB4A,{"B4A_DATPRO",dDataAt })
aadd(aDadB4A,{"B4A_DATSOL",dDataAt })
aadd(aDadB4A,{"B4A_GUIOPE",'' })
aadd(aDadB4A,{"B4A_MATANT",BA1->BA1_MATANT })
aadd(aDadB4A,{"B4A_OPEUSR",BA1->BA1_CODINT })
aadd(aDadB4A,{"B4A_CODEMP",BA1->BA1_CODEMP })
aadd(aDadB4A,{"B4A_CONEMP",BA1->BA1_CONEMP })
aadd(aDadB4A,{"B4A_SUBCON",BA1->BA1_SUBCON })
aadd(aDadB4A,{"B4A_VERCON",BA1->BA1_VERCON })
aadd(aDadB4A,{"B4A_VERSUB",BA1->BA1_VERSUB })
aadd(aDadB4A,{"B4A_MATRIC",BA1->BA1_MATRIC })
aadd(aDadB4A,{"B4A_TIPREG",BA1->BA1_TIPREG })
aadd(aDadB4A,{"B4A_DIGITO",BA1->BA1_DIGITO })
aadd(aDadB4A,{"B4A_NOMUSR",BA1->BA1_NOMUSR })
aadd(aDadB4A,{"B4A_CANCEL",'0' })
aadd(aDadB4A,{"B4A_PESO"  ,Iif(lPTUOn60, Val(PlsPtuGet("NR_PESOBEN",aQuimio)), Val(PlsPtuGet("NR_PESOBEN",aQuimio))/100)}) 
aadd(aDadB4A,{"B4A_ALTURA",Val(PlsPtuGet("NR_ALTBENE",aQuimio))/100}) 
aadd(aDadB4A,{"B4A_SUPCOR",Iif(lPTUOn60, Val(PlsPtuGet("NR_SUPCORP",aQuimio)), Val(PlsPtuGet("NR_SUPCORP",aQuimio))/100)}) 
aadd(aDadB4A,{"B4A_IDADE" ,Val(PlsPtuGet("NR_IDADE",aDados))  })
aadd(aDadB4A,{"B4A_SEXO"  ,cSexo })
aadd(aDadB4A,{"B4A_NOMSOL",cNomSol })
aadd(aDadB4A,{"B4A_TELSOL",cTelSol })
aadd(aDadB4A,{"B4A_EMASOL",cEmailSol })
aadd(aDadB4A,{"B4A_TIPANE",cTpAnexo})
aadd(aDadB4A,{"B4A_TIPGUI",cTipGui})
aadd(aDadB4A,{"B4A_DATDIA",IIf(!Empty(dDatDia),dDatDia,Stod('')) })
aadd(aDadB4A,{"B4A_CIDPRI",cCidPri })
aadd(aDadB4A,{"B4A_CIDSEC",cCidSec })
aadd(aDadB4A,{"B4A_CIDTER",cCidTer })
aadd(aDadB4A,{"B4A_CIDQUA",cCidQua })
aadd(aDadB4A,{"B4A_DIAIMG",PlsPtuGet("CD_DIAG_IM",aRadio) })
aadd(aDadB4A,{"B4A_ESTADI",cEstadi  })
aadd(aDadB4A,{"B4A_TIPQUI",PlsPtuGet("TP_QUIMIO",aQuimio) })
aadd(aDadB4A,{"B4A_ECOG"  ,cEcog })
aadd(aDadB4A,{"B4A_FINALI",cFinali })
aadd(aDadB4A,{"B4A_PLATER",PlsPtuGet("DS_PL_TERA",aQuimio) }) 
aadd(aDadB4A,{"B4A_DIAGCH",cDiagHisPa })
aadd(aDadB4A,{"B4A_INFREL",cInfRelev })
aadd(aDadB4A,{"B4A_CIRURG",cDescCirur})
aadd(aDadB4A,{"B4A_DATCIR",dDataCirur })
aadd(aDadB4A,{"B4A_DATIRR",Stod(PlsPtuGet("DT_IRRAD",aQuimio)) })
aadd(aDadB4A,{"B4A_QUIMIO",PlsPtuGet("DS_QUIMIOT",aRadio) })
aadd(aDadB4A,{"B4A_DATQUI",Stod(PlsPtuGet("DT_QUIMIOT",aRadio)) })
aadd(aDadB4A,{"B4A_ANOPAG",aRetAux[4] })
aadd(aDadB4A,{"B4A_MESPAG",aRetAux[5] })
aadd(aDadB4A,{"B4A_JUSTTE",PlsPtuGet("DS_JUST_TE",aDados)  })
aadd(aDadB4A,{"B4A_OBSERV",cObserv })
aadd(aDadB4A,{"B4A_NROCAM",Val(PlsPtuGet("QT_CAMPOS",aRadio)) })
aadd(aDadB4A,{"B4A_DOSDIA",Val(PlsPtuGet("QT_DOSE_DI",aRadio)) })
aadd(aDadB4A,{"B4A_DOSTOT",Val(PlsPtuGet("QT_DOSE_TO",aRadio)) })
aadd(aDadB4A,{"B4A_NRODIA",Val(PlsPtuGet("QT_DIAS_TR",aRadio)) })
aadd(aDadB4A,{"B4A_ESPMAT",PlsPtuGet("DS_MAT_SOL",aDados) })
aadd(aDadB4A,{"B4A_NROCIC",Val(PlsPtuGet("NR_CICLOS",aQuimio)) })
aadd(aDadB4A,{"B4A_CICATU",Val(PlsPtuGet("NR_CL_ATUA",aQuimio)) })
aadd(aDadB4A,{"B4A_INTCIC",Val(PlsPtuGet("NR_INTERV",aQuimio)) })
aadd(aDadB4A,{"B4A_AREA",PlsPtuGet("DS_AREA_IR",aQuimio) })
aadd(aDadB4A,{"B4A_DATPRE",IIf(!Empty(dDatPre),dDatPre,ctod('')) })      

//PTU 6.0 + TISS 3.03.00(Campos criados no UPDPLSHG referente a TISS 3.03.00)
If B4A->( FieldPos("B4A_METAST") ) > 0
	aadd(aDadB4A,{"B4A_METAST",cMetastase  })
	aadd(aDadB4A,{"B4A_NODULO",cNodulo  })
	aadd(aDadB4A,{"B4A_TUMOR",cTumor  })
	aadd(aDadB4A,{"B4A_DCICAT",Val(cDiaCiclAt)  })
EndIf
//      
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca dados da Guia Origem														|
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
If BEA->(DbSeek(xFilial("BEA")+cGuiaRef)) .And. B4A->( FieldPos("B4A_NRTROL") ) > 0 .And. B4A->( FieldPos("B4A_NRAOPE") ) > 0   
	aadd(aDadB4A,{"B4A_NRAOPE",BEA->BEA_NRAOPE })
	aadd(aDadB4A,{"B4A_NRTROL",BEA->BEA_NRTROL }) 
	aadd(aDadB4A,{"B4A_COMUNI","1" })
EndIf   				   
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Carrega aHeaders															    |
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 			   
aCabProc := PLSA09AHea(cTipGui,'1')//PLSA09AHea(strzero(::AutType,2),'1')
aDadProc := PLSA09AClB(aCabProc)
aVetProc := {0}  
cAliasPro:= "B4C"
  
aCabCri  := PLSA09HCHe()  
aDadCri  := PLSA09HClB(aCabCri) 
aVetCri  := {0}               
cAliasCri:= "BEG"    
cAliasAut:= "BE2"
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta array de itens 															|
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды		     
For nI:=1 to Len(aItens) 
  
	If PlsPtuGet("TP_ANEXO",aItens[nI]) $ "09"
		Loop
	EndIf
	
	cSequen := PlsPtuGet("SEQMOV",aItens[nI])    
	cSeqB4C := StrZero(nSeqMov,3)
  	cCodPad := PlsPtuGet("CODPAD",aItens[nI])
	cCodPro := PlsPtuGet("CODPRO",aItens[nI])
   	nQtdPro := PlsPtuGet("QTD",aItens[nI])							 
	dDatPro := dDataAt        
	cUnMedida := PlsPtuGet("UNI_MEDIDA",aItens[nI])     
	cTotDosag := PlsPtuGet("TOT_DOSAGE",aItens[nI]) 
    
	If BE2->(DbSeek(xFilial("BE2")+cGuiaRef+cSequen))   
		lRet       := .T.	
		cNivAutCri := &(cAliasAut+"->"+cAliasAut+"_NIVAUT")
		cChaveNiv  := &(cAliasAut+"->"+cAliasAut+"_CHVNIV")
	EndIf
	
	If BEA->(DbSeek(xFilial("BEA")+cGuiaRef)) .And. BEG->(DbSeek(xFilial("BEG")+cGuiaRef+cSequen)) //.And. BEA->BEA_TIPGUI $ "01/02"
		
		While BEG->(BEG_FILIAL+BEG_OPEMOV+BEG_ANOAUT+BEG_MESAUT+BEG_NUMAUT+BEG_SEQUEN) == BEG->(BEG_FILIAL)+cGuiaRef+cSequen .And. !BEG->(Eof()) 
			lRet := .F. //Indica que o item foi negado
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Adiciona uma linha em branco para Criticas 										|
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If nSeqCri<>1
				P09ABlank(aDadCri,aCabCri,aVetCri)
			Endif 
			nSeqCri++
			
			aDadCri[Len(aDadCri)][PLRETPOS(cAliasCri+"_SEQUEN",aCabCri)] := cSeqB4C//&(cAliasCri+"->"+cAliasCri+"_SEQUEN")
			aDadCri[Len(aDadCri)][PLRETPOS(cAliasCri+"_CODGLO",aCabCri)] := &(cAliasCri+"->"+cAliasCri+"_CODGLO")
			aDadCri[Len(aDadCri)][PLRETPOS(cAliasCri+"_DESGLO",aCabCri)] := &(cAliasCri+"->"+cAliasCri+"_DESGLO")
			aDadCri[Len(aDadCri)][PLRETPOS(cAliasCri+"_CODMOT",aCabCri)] := &(cAliasCri+"->"+cAliasCri+"_CODMOT")
			aDadCri[Len(aDadCri)][PLRETPOS(cAliasCri+"_OBSMOT",aCabCri)] := &(cAliasCri+"->"+cAliasCri+"_OBSMOT")
			aDadCri[Len(aDadCri)][PLRETPOS(cAliasCri+"_PARTIC",aCabCri)] := &(cAliasCri+"->"+cAliasCri+"_PARTIC")
			aDadCri[Len(aDadCri)][PLRETPOS(cAliasCri+"_UNIMED",aCabCri)] := &(cAliasCri+"->"+cAliasCri+"_UNIMED")
			If &(cAliasCri)->( FieldPos(cAliasCri+"_SEQCRI") ) > 0
				aDadCri[Len(aDadCri)][PLRETPOS(cAliasCri+"_SEQCRI",aCabCri)] := P09ASEQCRI(1)			
			Endif
			cNivAutCri :=  &(cAliasAut+"->"+cAliasAut+"_NIVCRI")
			BEG->(DbSkip())
		EndDo
	EndIf
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Adiciona uma linha em branco para Procedimentos									|
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If nSeqMov<>1
		P09ABlank(aDadProc,aCabProc,aVetProc)
	Endif

	BR8->(DbSetOrder(1))
	BR8->(MsSeek(xFilial("BR8")+cCodPad+cCodPro))
           
	aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_SEQUEN",aCabProc)] := cSeqB4C
	aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_CODPAD",aCabProc)] := cCodPad
	aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_CODPRO",aCabProc)] := cCodPro
	aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_DESPRO",aCabProc)] := BR8->BR8_DESCRI
	
	If(PLRETPOS(cAliasPro+"_OPCAO",aCabProc )>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_OPCAO",aCabProc)]  := PlsPtuGet("TP_ORDEM",aItens[nI]),nil)
	If(PLRETPOS(cAliasPro+"_QTDSOL",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_QTDSOL",aCabProc)] := nQtdPro,nil)
	If(PLRETPOS(cAliasPro+"_VLRUNT",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_VLRUNT",aCabProc)] := 0,nil)
	If(PLRETPOS(cAliasPro+"_QTDPRO",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_QTDPRO",aCabProc)] := nQtdPro,nil)
	If(PLRETPOS(cAliasPro+"_VLRUNA",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_VLRUNA",aCabProc)] := 0,nil)
	If(PLRETPOS(cAliasPro+"_REGANV",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_REGANV",aCabProc)] := PlsPtuGet("CD_ANVISA",aItens[nI]),nil)
	If(PLRETPOS(cAliasPro+"_REFMAF",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_REFMAF",aCabProc)] := PlsPtuGet("CD_REF_FAB",aItens[nI]),nil)
	If(PLRETPOS(cAliasPro+"_AUTFUN",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_AUTFUN",aCabProc)] := "",nil)
	If(PLRETPOS(cAliasPro+"_VIAADM",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_VIAADM",aCabProc)] := PlsPtuGet("CD_VIA_ADM",aItens[nI]),nil)
	If(PLRETPOS(cAliasPro+"_FREQUE",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_FREQUE",aCabProc)] := PlsPtuGet("QT_FREQUEN",aItens[nI]),nil)		
	If(PLRETPOS(cAliasPro+"_DATPRO",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_DATPRO",aCabProc)] := dDataAt,nil)
	If(PLRETPOS(cAliasPro+"_IMGSTA",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_IMGSTA",aCabProc)] := If(lRet,"ENABLE","DISABLE"),nil)
	If(PLRETPOS(cAliasPro+"_STATUS",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_STATUS",aCabProc)] := If(lRet,"1","0"),nil)
	If(PLRETPOS(cAliasPro+"_AUDITO",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_AUDITO",aCabProc)] := If(lAuditoria,'1','0'),nil)
	If(PLRETPOS(cAliasPro+"_SALDO",aCabProc )>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_SALDO",aCabProc)]  := nQtdPro,nil)
	If(PLRETPOS(cAliasPro+"_NIVEL",aCabProc )>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_NIVEL",aCabProc)]  := BR8->BR8_NIVEL,nil)
	If(PLRETPOS(cAliasPro+"_NIVAUT",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_NIVAUT",aCabProc)] := If(lRet,cNivAutCri,Space(03)),nil)
	If(PLRETPOS(cAliasPro+"_NIVCRI",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_NIVCRI",aCabProc)] := If(!lRet,cNivAutCri,Space(03)),nil)
	If(PLRETPOS(cAliasPro+"_CHVNIV",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_CHVNIV",aCabProc)] := cChaveNiv,nil) 
	If(PLRETPOS(cAliasPro+"_NRAOPE",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_NRAOPE",aCabProc)] := BEA->BEA_NRAOPE,nil)
	If(PLRETPOS(cAliasPro+"_NRTROL",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_NRTROL",aCabProc)] := BEA->BEA_NRTROL,nil)
	If(PLRETPOS(cAliasPro+"_COMUNI",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_COMUNI",aCabProc)] := "1",nil)   
	If PlsPtuGet("TP_ANEXO",aItens[1]) == "1" 
		If(PLRETPOS(cAliasPro+"_UNMED",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_UNMED",aCabProc)]   := cUnMedida ,nil)   
		If(PLRETPOS(cAliasPro+"_DOSTOT",aCabProc)>0,aDadProc[Len(aDadProc)][PLRETPOS(cAliasPro+"_DOSTOT",aCabProc)] := cTotDosag ,nil)  
	EndIf
	nSeqMov++        
Next    

PlsPtuLog("***********************************")                                      		   		 
PlsPtuLog("Gerando Guia de anexo para a autorizaГЦo -> "+cGuiaRef)                                      		   		 
	
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chama funcao para gravar a guia													|
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aRetorno := PLSA09AGRV(3,PlsIntPad(),'B4C','B4A','BEG',aDadB4A,aCabProc,aDadProc,aVetProc,aCabCri,aDadCri,aVetCri,;
						   cTipGui,dDataBase,aRetAux[4],aRetAux[5],aChaveGen)
If aRetorno[1]
	PlsPtuLog("Guia de anexo criada -> "+aRetorno[2]+aRetorno[3]+aRetorno[4]+aRetorno[5]) 
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                													|
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды    			   
Return()

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё PTUOSV50   Ё Autor Ё Microsiga     		Ё Data Ё 13.10.14 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Processa Ordem de Servico para a versao 50                 Ё╠╠   
╠╠Ё          Ё Gera uma guia e faz uma solicitacao (00600) para a         Ё╠╠  
╠╠Ё          Ё Operadora Origem do beneficiario                           Ё╠╠ 
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/  
Function PTUOSV50(cEmp,cFil,aThreads,aDados,aItens)    
Local aRet      	:= {} 
Local aIte      	:= {}
Local aPlPtuIte 	:= {}
Local cTipo     	:= "2"      
Local lIntern  	 	:= .F.
Local cSql      	:= ""    
Local nI        	:= 0
Local nPos      	:= 0
Local cCodUsu   	:= ""
LOCAL lConverProc	:= .F.
LOCAL cCodMed   	:= ""
LOCAL aRetRDA   	:= {}
LOCAL dData
Default aThreads    := {}


RpcSetType(3)
RpcSetEnv(cEmp,cFil,,,'PLS')     

lConverProc	:= !Empty(GetNewPar("MV_PTUTAB2"," "))
cCodMed   	:= PlsPtuGet("CD_PREST",aDados)
dData    	:= date()

cIdUsuResp := GetNewPar( "MV_PLRESRN" , "" )  

For nI := 1 to Len(aItens) 

	//Monta campos															 
	cCodPro  := PlsPtuGet("CD_SERVICO",aItens[nI])	  
	cCodPad  := SubStr( GETMV("MV_PLSTBPD") ,1,2)  
  			      			  
	//Ponto de entrada para troca de procedimento							   
	If ExistBlock("PLPTUITE")
		aPlPtuIte := ExecBlock("PLPTUITE",.F.,.F.,{cCodPro,"RECENT","",PlsPtuGet("TP_TABELA",aItens[nI]),cCodPad,cTranOri,nil})
		cCodPad := aPlPtuIte[1]
		cCodPro := aPlPtuIte[2]
	Else
		//Realiza De/Para AMB/CBHPM      										     
		If lConverProc
		
			PLBusProTab(cCodPro,.F.,,,lConverProc,,,,cCodPad)					
		
			If BR8->(Found()) 				  
				cCodPad := BR8->BR8_CODPAD
				cCodPro := BR8->BR8_CODPSA					 	
			EndIf				          	
		//Realiza De/Para BR8_CODEDI ou tabela B1M 							     
		ElseIf GetNewPar("MV_PTDPION","0") == "1"
			
			PLBusProTab(cCodPro,.F.,,dDataAt,,,,,) 
			
			If BR8->(Found())
				cCodPad := BR8->BR8_CODPAD
				cCodPro := BR8->BR8_CODPSA		
			Endif	    	
		//Realiza De/Para com a tabela de terminologias TISS BTU				   
		ElseIf GetNewPar("MV_PTDPION","0") == "2"    
			
			aRetBTU := PTUDePaBTU(PlsPtuGet("TP_TABELA",aItens[nI]),cCodPro,nil,.T.)
			
			If len(aRetBTU) > 0
				cCodPad := aRetBTU[1]
				cCodPro := aRetBTU[2]
			EndIf
		EndIf
    EndIf

   	nQtd := Val(Substr(PlsPtuGet("QT_AUTORIZ",aItens[nI]),1,4)+"."+Substr(PlsPtuGet("QT_AUTORIZ",aItens[nI]),5,4))   
	
	//Verifica se e uma consulta ou sadt									   
	If Len(aItens) == 1 .And. PLSISCON(cCodPad,cCodPro)
  		cTipo := "1"
	EndIf  
	
	//Verifica se o registro enviado e do tipo pacote    					   
	If PlsPtuGet("TP_TABELA",aItens[nI]) == "4"
	
		cSql := " SELECT BLD_CODPRO FROM "+RetSqlName("BLD")+" BLD, "+RetSqlName("BLE")+" BLE WHERE "
		cSql += "     BLD_FILIAL = '"+xFilial("BLD")+"' " 
		cSql += " AND BLE_FILIAL = '"+xFilial("BLE")+"' "
		cSql += " AND BLD_CODPRO = BLE_CODPRO "
		cSql += " AND BLE_CODOPC = '"+PlsPtuGet("CD_SERVICO",aItens[nI])+ "' "        
		cSql += " AND BLE_PRINCI = '1' "
		cSql += " AND BLD.D_E_L_E_T_ <> '*' " 
		cSql += " AND BLE.D_E_L_E_T_ <> '*' "   
            
		cSql := ChangeQuery(cSql)  
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"TmpPac",.T.,.F.)   
		    
		TmpPac->(DbGotop())
		While !TmpPac->( Eof() )
			cCodPro := Alltrim(TmpPac->BLD_CODPRO)
 			TmpPac->( dbSkip() )
		EndDo
		TmpPac->( dbClosearea() )
		
	EndIf

	//Nova Matriz															     
	AaDd(aIte,{})
	AaDd(aIte[nI],{"SEQMOV",StrZero(nI,3) })
	AaDd(aIte[nI],{"CODPAD",cCodPad })
	AaDd(aIte[nI],{"CODPRO",cCodPro })     
	AaDd(aIte[nI],{"QTD",nQtd })
	AaDd(aIte[nI],{"QTDAUT",nQtd }) 

	BR8->(DbSetOrder(1))
	If BR8->( MsSeek(xFilial("BR8")+cCodPad+cCodPro) )

		//Ё0=Procedimento	(0=AMB)						 		  
		//Ё1=Material	    (2=Material)				 		  
		//Ё2=Medicamento	(3=Medicamento)				 		  
		//Ё3=Taxas			(1=Hospitalar)				 		  
		//Ё4=Diarias		(1=Hospitalar)				 		  
		//Ё5=Ortese/Protese	(1=Hospitalar)				 	      
		//Ё6=Pacote 		(1=Hospitalar)				 		  
		TpTab := Iif(BR8->BR8_TPPROC=='0' .Or. BR8->BR8_TPPROC==' ','0',Iif(BR8->BR8_TPPROC=='1','2',Iif(BR8->BR8_TPPROC=='2','3',Iif(BR8->BR8_TPPROC=='6','4','1') ) ) )

		//Se for diraria e uma internacao											  
		If BR8->BR8_TPPROC == '4' .And. !lEvoSadt
			lIntern := .T.
			cTipo	:= "3"
		EndIf
 		//se e procedimento cirurgico											     
 		AaDd(aIte[nI],{"PROCCI",If(BR8->BR8_TIPEVE$"2,3","1","0") })
	   
	EndIf   
Next  

//Vou buscar o Solicitante 													 
aRetRda := PLSRTCRDAO( PlsPtuGet("CD_UNI_SOL",aDados),cCodMed )   
If aRetRDA[1]
	PlsPtuPut("CDPFSO",aRetRda[6],aDados)  
	PlsPtuPut("CDPFEX",aRetRda[6],aDados)  
Else
	PlsPtuLog("VERIFICAR A RDA")
	PlsPtuLog("*** NAO AUTORIZADO ***")
	PlsPtuLog(aRetRDA[2])           
EndIf	

aRetRda := PLSRTPREST( Substr(cCodMed,len(cCodMed) - len(BAU->BAU_CODIGO)+1,len(cCodMed)) )   
If aRetRDA[1]
	PlsPtuPut("CODRDA",aRetRda[3],aDados)  
	PlsPtuPut("CODLOC",aRetRda[4],aDados)  
	PlsPtuPut("CODESP",aRetRda[5],aDados)
	PlsPtuPut("TPPRES",aRetRda[6],aDados)  
	PlsPtuPut("TPRDA" ,aRetRda[7],aDados)  
Else
	PlsPtuLog("VERIFICAR A RDA")
	PlsPtuLog("*** NAO AUTORIZADO ***")
	PlsPtuLog(aRetRDA[2])           
EndIf	

BA1->(DbSetOrder(5)) //BA1_FILIAL + BA1_MATANT + BA1_TIPANT
If BA1->(DbSeek(xFilial("BA1")+PlsPtuGet("CD_UNI",aDados)+PlsPtuGet("ID_BENEF",aDados)))
	PlsPtuPut("USUARIO",BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),aDados)  
Else
	PlsPtuPut("USUARIO",PlsPtuGet("CD_UNI",aDados)+PlsPtuGet("ID_BENEF",aDados),aDados)  
Endif

PlsPtuPut("INTERN",lIntern,aDados)	  		   
PlsPtuPut("TIPO",cTipo,aDados)       
If cTipo <> "3"
	PlsPtuPut("ORIGEM","2",aDados)
EndIf      
PlsPtuPut("PTUONOS",.T.,aDados) 
PlsPtuPut("NOMUSR",PlsPtuGet("NM_BENEF",aDados),aDados)  
PlsPtuPut("TRANORDSERV",StrZero(Val(PlsPtuGet("NR_IDENT_S",aDados)),10),aDados)         
PlsPtuPut("DATPRO",dData,aDados)
PlsPtuPut("OPEMOV",PlsIntPad(),aDados)
PlsPtuPut("OPESOLOS",PlsPtuGet("CD_UNI_SOL",aDados),aDados) 

If (nPos := aScan(aDados,{|x|x[1] == "PTUONLINE" })) > 0  
	aDados[nPos][2] := .F.
EndIf

//Grava a guia e envia a transacao 00600, apos o retorno 00501 na orderm de servico/triangulacao tenho que enviar o 00804. 	
//Neste momento dentro do xmov a funcao PLSXMOVONL sera acionada que por sua vez aciona a PLSANAINT que
//faz a comunicacao enviando 00600 e trata o retorno 00501.
										   
aRet := PLSXAUTP(aDados,aIte) 

return

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё PTUAUTOSV5 Ё Autor Ё Microsiga     		Ё Data Ё 13.10.14 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Processa triangulacao para a versao 50  		              Ё╠╠   
╠╠Ё          Ё Envia a confirmacao 00804								  Ё╠╠  
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PTUAUTOSV5(aDadosCab,aItens,cTraOrig,cTraPrest,cTraOriBen,cDatValAut,cOpeSol) 
Local aDados     := {}  
Local aGrvTraPTU := {}  
Local lWeb       := .T.  
Local nCont      := 0 
local nY		 := 0
Local cMsgXsdErr := ""
local dDataAt    := stod(PlsPtuGet("DT_ATENDIM",aDados))
LOCAL cCodPad    := SubStr( GETMV("MV_PLSTBPD") ,1,2) 

PlsPtuLog("***********************************")
PlsPtuLog("GERANDO TRANSACAO 00804")
PlsPtuLog("***********************************")

PlsPtuLog("CD_TRANS => 00804")
PlsPtuLog("CD_UNI_EXE => "+PlsIntPad())
PlsPtuLog("CD_UNI_BEN => "+PlsPtuGet("CD_UNI_DES",aDadosCab))
PlsPtuLog("CD_UNI_SOL => "+cOpeSol)   
PlsPtuLog("NR_IDENT_E => "+cTraPrest) 
PlsPtuLog("NR_IDENT_B => "+cTraOriBen) 
PlsPtuLog("NR_IDENT_S => "+cTraOrig)     
PlsPtuLog("DT_VALIDAD => "+cDatValAut)    
PlsPtuLog("CUNIDOM => "+cOpeSol)
PlsPtuLog("")
 
PlsPtuPut("CD_TRANS","00804",aDados)
PlsPtuPut("CD_UNI_EXE",PlsIntPad(),aDados)
PlsPtuPut("CD_UNI_BEN",PlsPtuGet("CD_UNI_DES",aDadosCab),aDados)
PlsPtuPut("CD_UNI_SOL",cOpeSol,aDados)        
PlsPtuPut("NR_IDENT_E",cTraPrest,aDados)   
PlsPtuPut("NR_IDENT_B",cTraOriBen,aDados) 
PlsPtuPut("NR_IDENT_S",cTraOrig,aDados)       
PlsPtuPut("DT_VALIDAD",cDatValAut,aDados)    
PlsPtuPut("CUNIDOM",cOpeSol,aDados)

//procedimentos
for nCont := 1 to len(aItens)

	cTpAut 	:= PlsPtuGet( "ID_AUTORIZ",aItens[nCont] )
	cTpTab  := PlsPtuGet( "TP_TABELA",aItens[nCont] )
	cCodPro	:= PlsPtuGet( "CD_SERVICO",aItens[nCont] )
	nQtd	:= PlsPtuGet( "QT_SERVICO",aItens[nCont] )
	
    PlsPtuPut("TP_TABELA",  cTpTab , aItens[nCont])
    PlsPtuPut("CD_SERVICO", cCodPro, aItens[nCont])
    PlsPtuPut("ID_AUTORIZ", cTpAut, aItens[nCont])
    PlsPtuPut("QT_AUTORIZ", nQtd ,aItens[nCont])

	if existBlock("PLPTUITE")          
       aPlPtuIte := ExecBlock("PLPTUITE",.F.,.F.,{cCodPro,"RECDES","",nil,nil,cTraOrig,nil})
       PlsPtuPut("DS_SERVICO",PadR(aPlPtuIte[3],80),aItens[nCont])
    else
	   
	   //Utiliza o De/Para BR8_CODEDI ou tabela B1M		
   	   if GetNewPar("MV_PTDPION","0") == "1"
   	                                               
   	   	   PLBusProTab(cCodPro,.F.,,dDataAt,,,,,) 
   	   	   
   	       if BR8->(found())
   	       	   
   	       	   //Descricao do procedimento
   	           PlsPtuPut("DS_SERVICO",PadR(BR8->BR8_DESCRI,80),aItens[nCont])     	
           	       	
   	       else  
		       //Se nao achou o De/Para, faz a pesquisa normal do sistema        		   
   	           if BR8->( dbSeek(xFilial("BR8") + cCodPad + cCodPro ) )
          	       PlsPtuPut("DS_SERVICO",PadR(BR8->BR8_DESCRI,80),aItens[nCont])
       		   else
       	           PlsPtuPut("DS_SERVICO",PadR("PROCEDIMENTO INEXISTENTE",80),aItens[nCont] ) 
           	   endIf    	
   	       endIf  
   	       
	   //Realiza De/Para com a tabela de terminologias TISS BTU                   
   	   elseIf GetNewPar("MV_PTDPION","0") == "2"
   	   
   	       aRetBTU := PTUDePaBTU(cCodPad,cCodPro,,.T.)
   	       				
   		   if len(aRetBTU) > 0
               PlsPtuPut("DS_SERVICO",PadR(Alltrim(aRetBTU[3]),80),aItens[nCont]) 	
           else
		       //Se nao achou o De/Para, faz a pesquisa normal do sistema        		    
   	           if BR8->( DbSeek(xFilial("BR8") + cCodPad + cCodPro ) )
          	       PlsPtuPut("DS_SERVICO",PadR(BR8->BR8_DESCRI,80),aItens[nCont] ) 
       		   else
       	           PlsPtuPut("DS_SERVICO",PadR("PROCEDIMENTO INEXISTENTE",80),aItens[nCont] )
           	   endIf    	
   	       endIf   
   	          
   	   else  
	       //Busca a descricao do evento                                    		    
           BR8->(DbSetOrder(1)) 
       	   if BR8->( DbSeek( xFilial("BR8")+ cCodPad + cCodPro ) ) 	
               PlsPtuPut("DS_SERVICO",PadR(BR8->BR8_DESCRI,80),aItens[nCont] )
           else
           	   PlsPtuPut("DS_SERVICO",PadR("PROCEDIMENTO INEXISTENTE",80),aItens[nCont] )
           endIf
       endIf    
   	endIf	
	
	//Atualiza o procedimento
	if cTpAut != "2"
	
		for nY := 1 to 5

			//Caso exista criticas	
			cCodCri := PlsPtuGet( "CD_MENS_E" + allTrim( str(nY) ) ,aItens[nCont] )
			
			if val(cCodCri) > 0
		    	PlsPtuPut( "CD_MENS_E" + allTrim( str(nY) ), cCodCri ,aItens[nCont] )
		    endIf	

		next
		
	endIf
next

aGrvTraPTU := {AllTrim(cTraOrig),PlsPtuGet("CD_TRANS",aDados),PlsIntPad(),cOpeSol,PlsPtuGet("NM_BENEF",aDadosCab)}

PlsPtuOln(aDados,aItens,AllTrim(cTraOrig)+"."+Subs(PLSINTPAD(),2,3),,lWeb,aGrvTraPTU,nil,nil,@cMsgXsdErr)        

Return


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠Ё Objeto     Ё PLSRTPREST Ё Autor Ё Tulio Cesar          Ё Data Ё 01.04.2005 Ё╠╠
╠╠цддддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠Ё Descri┤└o  Ё Retorna o prestador que vai executar a Ordem de Servico       Ё╠╠
╠╠юддддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSRTPREST(cCodRda,lIntern,cOper)
LOCAL cMsg    	 := ""
LOCAL cCodLoc 	 := ""
LOCAL cCodEsp 	 := ""
LOCAL cCodSol 	 := ""
LOCAL cTipPre  	 := ""
LOCAL cTipRda 	 := ""
LOCAL lOK     	 := .F.
LOCAL bRet    	 := { || {lOK,cMsg,cCodRda,cCodLoc,cCodEsp,cTipPre,cTipRda} }
LOCAL cMVPLSRDAG := GetNewPar("MV_PLSRDAG","999999")
DEFAULT lIntern  := .F.
DEFAULT cOper    := ""

BAU->( DbSetOrder(1) )//BAU_FILIAL + BAU_CODOPE
If BAU->( MsSeek(xFilial("BAU")+cCodRda) )
   cTipPre := BAU->BAU_TIPPRE 
   cTipRda := BAU->BAU_TIPPE
   BB8->( DbSetOrder(1) )//BB8_FILIAL + BB8_CODIGO + BB8_CODINT + BB8_CODLOC + BB8_LOCAL
   If BB8->( MsSeek(xFilial("BB8")+BAU->BAU_CODIGO) )
      cCodLoc := BB8->BB8_CODLOC
      BAX->( DbSetOrder(1) )//BAX_FILIAL + BAX_CODIGO + BAX_CODINT + BAX_CODLOC + BAX_CODESP + BAX_CODSUB
      If BAX->( MsSeek(xFilial("BAX")+BAU->BAU_CODIGO+BB8->BB8_CODINT+BB8->BB8_CODLOC) )
         cCodEsp := BAX->BAX_CODESP
         lOk := .T.
      Else                                                                                
         cMsg := "Prestador ["+cCodRda+STR0049 //"Unimed Destino ["###"] cadastrada como RDA sem especialidade."
      Endif   
   Else
      cMsg := "Prestador ["+cCodRda+STR0050 //"Unimed Destino ["###"] cadastrada como RDA sem local de atendimento."
   Endif      
Else
   cMsg    := "Prestador ["+cCodRda+STR0051 //"Unimed Destino ["###"] nao cadastrada como RDA."
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se nao for internacao, busca RDA Generica 							     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !lIntern .And. !lOk       
	BAU->( DbSetOrder(1) )//BAU_FILIAL + BAU_CODOPE
	If BAU->( MsSeek(xFilial("BAU")+cMVPLSRDAG) ) 
	   cCodRda := cMVPLSRDAG
	   cTipPre := BAU->BAU_TIPPRE 
	   cTipRda := BAU->BAU_TIPPE
	   BB8->( DbSetOrder(1) )//BB8_FILIAL + BB8_CODIGO + BB8_CODINT + BB8_CODLOC + BB8_LOCAL
	   If BB8->( MsSeek(xFilial("BB8")+BAU->BAU_CODIGO+cOper) )
	      cCodLoc := BB8->BB8_CODLOC
	      BAX->( DbSetOrder(1) )//BAX_FILIAL + BAX_CODIGO + BAX_CODINT + BAX_CODLOC + BAX_CODESP + BAX_CODSUB
	      If BAX->( MsSeek(xFilial("BAX")+BAU->BAU_CODIGO+BB8->BB8_CODINT+BB8->BB8_CODLOC) )
	         cCodEsp := BAX->BAX_CODESP
	         lOk := .T.
	      Endif   
	   Endif      
	Endif   
EndIf
   
Return(Eval(bRet))
