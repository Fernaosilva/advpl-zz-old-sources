#INCLUDE "APWEBEX.CH"
#include "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} PPLCHAALT
Função que preenche as guias para carregar na tela
@author Karine Riquena Limp
@since 20/06/2016
@version P12
/*/
//-------------------------------------------------------------------
Web Function PPLCHAALT()
LOCAL nI      	:= 0
LOCAL oObj	  	:= NIL
LOCAL lExibe  	:= .F.
LOCAL cResult 	:= "true|"
LOCAL cOpme   	:= ""
LOCAL cQuimio	:= ""
LOCAL lContValid:= .T.
LOCAL lFindLiber:= .F.
LOCAL cValGDExe	:= ""
LOCAL cTipGui 	:= HttpGet->cTipGui
LOCAL cMatric 	:= ""
LOCAL cNumGuia	:= ""
LOCAL lOdonto	:= IIF(cTipGui == "4", .T., .F.)
LOCAL lResInt	:= IIF(cTipGui == "5", .T., .F.)
LOCAL cHtml 	:= ""
Local nValor 
Local nVlApr	:= 0
WEB EXTENDED INIT cHtml START "InSite"

//-------------------------------------------------------------------
// Web Service															   
//-------------------------------------------------------------------
oObj := WSPLSGUIAS():New()
WsChgURL( @oObj, "PLSGUIAS.APW" )
//-------------------------------------------------------------------
// Parametros de entrada												   
//-------------------------------------------------------------------
oObj:cUserCode 		 := "MSALPHA"
oObj:cRecno   		 := AllTrim(HttpGet->cRecno)
oObj:lOdonto   		 := lOdonto
oObj:lResumoInt		 := lResInt
//-------------------------------------------------------------------
// Executa metodo para retorno da liberacao								   
//-------------------------------------------------------------------
If cTipGui == "1"
    If oObj:CarregaConsulta()   	
    	//-------------------------------------------------------------------
		//Cabecalho															   
		//-------------------------------------------------------------------
		cMatric := oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cOpeUsr
		cMatric += oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cCodEmp
		cMatric += oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cMatric
		cMatric += oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cTipReg
		cMatric += oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cDigito
		
	   	For nI:=1 To Len(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS) 
	   			cResult +=  	"cCodPro!" 	  	+ oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cCodPro +"|"+;
   				"dDtAtend!"		+ DToC(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:dDtPro)+"|"+;
   				"cCodPad!" 		+ oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cCodPad+"|"+;
   				"cVlrPro!" 		+ AllTrim( TransForm( oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nVlrApr,"@U 999,999,999.99" ) )+"|"   	
   		Next
			
		cResult +=	"cRegAns!"    +oObj:OWSCARREGACONSULTARESULT:cRegAns+"|"+;				
				   	"cNumPre!"    +oObj:OWSCARREGACONSULTARESULT:cNumImp+"|"+;					   					   
				   	"cNumeCart!"  +cMatric+"|"+;			   
				   	"cLibAte!"    +oObj:OWSCARREGACONSULTARESULT:cLibAte+"|"+;	
				   	"cAtendRN!"   +oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cAteRna+"|"+;
				   	"cNomeUsu!"   +oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cNomUsr+"|"+;
				   	"cCnpfCpf!"   +oObj:OWSCARREGACONSULTARESULT:oWSCONTEXEC:cCpfCnpjRda+"|"+;
				   	"cNomeRdaExe!"+oObj:OWSCARREGACONSULTARESULT:oWSCONTEXEC:cNomRda+"|"+;
				   	"cCodSigExe!" +oObj:OWSCARREGACONSULTARESULT:oWSPROFEXEC:cSigCr+"|"+;
				   	"cEstSigExe!" +oObj:OWSCARREGACONSULTARESULT:oWSPROFEXEC:cEstProf+"|"+;
                 	"cProSolDesc!"+oObj:OWSCARREGACONSULTARESULT:oWSPROFEXEC:cNomProf+"|"+;
                 	"cProSol!"    +oObj:OWSCARREGACONSULTARESULT:oWSPROFEXEC:cCdProf+"|"+;
				   	"cNumCrExe!"  +oObj:OWSCARREGACONSULTARESULT:oWSPROFEXEC:cNumCr+"|"				   	
				   	If !Empty(oObj:OWSCARREGACONSULTARESULT:oWSPROFEXEC:cEspProf)
				   		cResult +=	 "cCbosExe!"   +oObj:OWSCARREGACONSULTARESULT:oWSPROFEXEC:cEspProf+"|"  	
				   	Else
				   		cResult +=	 "cCbosExe!"   +oObj:OWSCARREGACONSULTARESULT:oWSCONTEXEC:cCodEsp+"|"	   	
				   	EndIf				   					   	
				   	cResult +=	"cIndAcid!"   +oObj:OWSCARREGACONSULTARESULT:cIndAci+"|"+;
				 	"cTpCon!"     +oObj:OWSCARREGACONSULTARESULT:cTipCon+"|"	
				 	If !Empty(oObj:OWSCARREGACONSULTARESULT:cObs)
				 		cResult +=	 "cObs!" + oObj:OWSCARREGACONSULTARESULT:cObs + "|"  					 		
				 	Else
				 	 	cResult +=	 "cObs!" +oObj:OWSCARREGACONSULTARESULT:cMsg01+ " " +oObj:OWSCARREGACONSULTARESULT:cMsg02+"|"  	
				 	EndIf
				 	cResult += "cOriMov!"    +oObj:OWSCARREGACONSULTARESULT:cOriMov+"|<" 
	Else
		cResult += "ERRO"			    
	EndIf
	
//-------------------------------------------------------------------
// Guia SADT
//-------------------------------------------------------------------
Elseif cTipGui == "2"

    if oObj:CarregaConsulta()
    	//-------------------------------------------------------------------
		//  Cabecalho															   
		//-------------------------------------------------------------------
		cMatric := oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cOpeUsr
		cMatric += oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cCodEmp
		cMatric += oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cMatric
		cMatric += oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cTipReg
		cMatric += oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cDigito
		
		cNumGuia := oObj:OWSCARREGACONSULTARESULT:cCodOpe
		cNumGuia += oObj:OWSCARREGACONSULTARESULT:cAnoPag
		cNumGuia += oObj:OWSCARREGACONSULTARESULT:cMesPag
		cNumGuia += oObj:OWSCARREGACONSULTARESULT:cNumAut
		
		cResult +=	"cRegAns!"    +oObj:OWSCARREGACONSULTARESULT:cRegAns+"|"+;		
				   	"cNumAut!"    + cNumGuia +"|"+;			
				   	"cNumPre!"    +oObj:OWSCARREGACONSULTARESULT:cNumImp+"|"+;					   					   
				   	"cNumeCart!"  +cMatric+"|"+;
					"cLibAte!"    +oObj:OWSCARREGACONSULTARESULT:cLibAte+"|"+;			   
				   	"cAtendRN!"   +oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cAteRna+"|"+;
				   	"cNomeUsu!"   +oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cNomUsr+"|"+;
				   	"cNumInt!"    +oObj:OWSCARREGACONSULTARESULT:cNrlBor+"|"+;
				   	"cCnpfCpf!"   +oObj:OWSCARREGACONSULTARESULT:oWSCONTEXEC:cCpfCnpjRda+"|"+;
				   	"cCnes!"      +oObj:OWSCARREGACONSULTARESULT:oWSCONTEXEC:cCnes+"|"+;
					"cCnesExe!"   +oObj:OWSCARREGACONSULTARESULT:oWSCONTEXEC:cCnes+"|"+;
				   	"cNomeRdaExe!"+oObj:OWSCARREGACONSULTARESULT:oWSCONTEXEC:cNomRda+"|"+;
				   	"cCnpjCpfExe!"+oObj:OWSCARREGACONSULTARESULT:oWSContExec:cCpfCnpjRda+"|"+; 
				   	"cCodSigExe!" +oObj:OWSCARREGACONSULTARESULT:oWSPROFEXEC:cSigCr+"|"+;
				   	"cEstSigExe!" +oObj:OWSCARREGACONSULTARESULT:oWSPROFEXEC:cEstProf+"|"+;
                 	"cProSol!"    +oObj:OWSCARREGACONSULTARESULT:oWSPROFSOL:cCdProf+"|"+;
                 	"cProSolDesc!"+oObj:OWSCARREGACONSULTARESULT:oWSPROFSOL:cNomProf+"|"+;
				   	"cNumCrExe!"  +oObj:OWSCARREGACONSULTARESULT:oWSPROFEXEC:cNumCr+"|"				   	
		
		If !Empty(oObj:OWSCARREGACONSULTARESULT:oWSPROFEXEC:cEspProf)
			cResult +=	 "cCbosExe!"   +oObj:OWSCARREGACONSULTARESULT:oWSPROFEXEC:cEspProf+"|"  	
		Else
			cResult +=	 "cCbosExe!"   +oObj:OWSCARREGACONSULTARESULT:oWSCONTEXEC:cCodEsp+"|"	   	
		EndIf
				   	
		cResult +=	"cIndAcid!"   +oObj:OWSCARREGACONSULTARESULT:cIndAci+"|"+;
				 	"cTpCon!"     +oObj:OWSCARREGACONSULTARESULT:cTipCon+"|"+;	
				 	"cCnpjCpfSol!"+oObj:OWSCARREGACONSULTARESULT:oWSCONTEXEC:cCpfCnpjRda+"|"+; 
				 	"cNomeRdaSol!"+oObj:OWSCARREGACONSULTARESULT:oWSCONTEXEC:cNomRda+"|"+;
				 	"cNomeSol!"	  +oObj:OWSCARREGACONSULTARESULT:oWSPROFSOL:cNomProf+"|"+; 		
					"cCodSigSol!" +oObj:OWSCARREGACONSULTARESULT:oWSPROFSOL:cSigCr+"|"+;  
					"cNumCrSol!"  +oObj:OWSCARREGACONSULTARESULT:oWSPROFSOL:cNumCr+"|"+;  					
					"cEstSigSol!" +oObj:OWSCARREGACONSULTARESULT:oWSPROFSOL:cEstProf+"|"+; 
					"cCbosSol!"   +oObj:OWSCARREGACONSULTARESULT:oWSPROFSOL:cEspProf+"|"+; 
					"cOpeSol!"    +oObj:OWSCARREGACONSULTARESULT:oWSPROFSOL:cCodOpe+"|"+; 
					"cIndCliSol!" +oObj:OWSCARREGACONSULTARESULT:cIndCli+"|"+;	
					"cTpAteExe!"  +oObj:OWSCARREGACONSULTARESULT:cTipAte+"|"+;
					"dDtSolicit!" +DToC(oObj:OWSCARREGACONSULTARESULT:dDatSol)+"|"+;
					"cTpSai!"     +oObj:OWSCARREGACONSULTARESULT:cTipSai+"|"+;
					"cTipCon!"    +oObj:OWSCARREGACONSULTARESULT:cTipCon+"|"+;
					"cCarSolicit!"+oObj:OWSCARREGACONSULTARESULT:cTipAdm+"|"
						 
	 	If !Empty(oObj:OWSCARREGACONSULTARESULT:cObs)
	 		cResult +=	 "cObs!" + oObj:OWSCARREGACONSULTARESULT:cObs + "|"  					 		
	 	Else
	 	 	cResult +=	 "cObs!" +oObj:OWSCARREGACONSULTARESULT:cMsg01+ " " +oObj:OWSCARREGACONSULTARESULT:cMsg02+"|"  	
	 	EndIf  
	 	
	 	If !Empty(oObj:OWSCARREGACONSULTARESULT:cProtoc)
	 		cResult +=	 "cProtoc!" + oObj:OWSCARREGACONSULTARESULT:cProtoc + "|"  					 		
	 	EndIf
	 			
	 	cResult += "cOriMov!"    +oObj:OWSCARREGACONSULTARESULT:cOriMov+"|<"
	 	//-------------------------------------------------------------------
		//  Procedimentos Executados															   
		//-------------------------------------------------------------------
	   	For nI:=1 To Len(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS)
				   	//Executados
			nValor := ( (oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nVlrApr * ;
	   	   	            oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nQtd) ) 
			if (oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nPrPrRl > 0)
				nVlApr	:= (oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nVlrApr /;
						  	oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nPrPrRl)	
			else
				nVlApr	:= (oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nVlrApr)			  		   
			EndIf
		   			
	    	cResult +="cTpServ!S@cExibe!S@"+;
		   			  "cSeqMov!"		+ oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cSeqMov			+"@"+;
		   			  "cCodPad!" 		+ alltrim(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cCodPad)	+"@"+;
		   			  "cCodPro!" 		+ oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cCodPro 			+"@"+;
		   			  "cDesPro!" 		+ oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cDesPro	 		+"@"+;
		   			  "nQtdSol!" 		+ AllTrim(STR(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nQtd))+"@"+;	
		   			  "nQtdAut!" 		+ AllTrim(STR(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nQtd))+"@"+;
		   			  "nVlrApr!" 		+ AllTrim( TransForm( nVlApr,"@U 999,999,999.99" )) +"@"+;					   			    
		   			  "cHorIni!" 		+ alltrim(transform(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cHorIni, "@R 99:99")) +"@"+;
		   			  "cHorFim!" 		+ alltrim(transform(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cHorFim, "@R 99:99")) +"@"+; 
		   			  "cViaAc!"		+ oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cCodVia  			+"@"+;
		   			  "dDtExePro!" 	+ DToC(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:dDtPro)		+"@"+;
		   			  "cTecUt!" 		+ alltrim(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cTecUti)	+"@"+;
		   			  "nRedAcre!"		+ AllTrim( TransForm( oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nPrPrRl,"@U 999,999,999.99" )) +"@"+;
		   			  "nVlrTAp!"		+ AllTrim( TransForm( nValor, "@U 999,999,999.99" ) ) +"~"
		   			  			  
	  	 	cValGDExe :="cTpServ$S;cExibe$S;"+;
		   			"cSeqMov$"			+ oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cSeqMov			+";"+;
		   			"cCodPadSExe$" 	+ alltrim(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cCodPad)	+";"+;
		   			"cCodProSExe$" 	+ oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cCodPro 			+";"+; 
		   			"cDesProSExe$" 	+ oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cDesPro	 		+";"+;
		   			"cQtdSExe$" 		+ AllTrim(STR(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nQtd))+";"+;
		   			"nVlrUni$" 		+ AllTrim( TransForm( nVlApr,"@U 999,999,999.99" ) )+";"+; 					   			 
		   			"nVlrApr$" 		+ AllTrim( TransForm( nVlApr,"@U 999,999,999.99" ) )+";"+; 					   			 
		   			"nVlrUniSExe$" 	+ AllTrim( TransForm( nVlApr,"@U 999,999,999.99" ) )+";"+; 
		   			"dDtExe$" 	    	+ DToC(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:dDtPro)	+";"+;
		   			"cHorIniSExe$"  	+ alltrim(transform(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cHorIni, "@R 99:99"))		+";"+;
		   			"cHorFimSExe$" 	+ alltrim(transform(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cHorFim, "@R 99:99"))		+";"+;
		   		    "cViaSExe$"		+ oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cCodVia  		+";"+;
		   			"cStatus$"			+ Iif(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cStatus=='1','S','N')		+";"+;  
		   			"dDtExePro$" 		+ DToC(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:dDtPro)	+";"+;
		   			"cTecSExe$" 		+ alltrim(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cTecUti) +";"+;
		   			'nRedAcreSExe$'	+ AllTrim( TransForm( oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nPrPrRl,"@U 999,999,999.99" ) )																				+";"+;
		   			"nVlrTotSExe$"	+ AllTrim( TransForm( nValor,"@U 999,999,999.99" ) )+";"+;
		   			"nVlrTAp$" 		+ AllTrim( TransForm( nValor,"@U 999,999,999.99" ) )+";"+;
		   			"nQtdUs$"			+ AllTrim(STR(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nQtd))+";"+;
		   			"cVlrPro$" 		+ AllTrim( TransForm( nVlApr,"@U 999,999,999.99" ) )	
	  
			If !Empty(cValGDExe)
				PTrGdLib(cValGDExe,"TabExeSer")
			EndIf			   
	    Next
	    					   	
		//GRID Executantes não será populada neste momento
		cResult += "|-|" 
		For nI:=1 To Len(oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7) 
			cResult +="cTpServ!S@cExibe!S@nSeqRef!" 	 	+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cSequen			+"@"+;
					  	"cGraPartExe!" 	+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cGrPart			+"@"+;
					   	"cCpfExe!" 		+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cDocPro			+"@"+;
						"cProExe!" 		+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cCdProf      +"@"+; 
					   	"cProExeDesc!" 		+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cNomProf      +"@"+; 
					   	"cCodSigExe!" 	+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cSigCr 			+"@"+;
					   	"cNumCrExe!" 		+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cNumCr 			+"@"+;
					   	"cEstSigExe!" 	+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cEstProf			+"@"+;
					   	"cCbosExe!" 		+ AllTrim(oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cEspProf) +"*" + oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cNomEsp +"$"


			cValGDExe := "cTpServ$S;cExibe$S;nSeqRef$" 	 	+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cSequen				+";"+;
		   			  "cGraPartExe$" 	+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cGrPart			+";"+;
		   			  "cCpfExe$" 		+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cDocPro			+";"+;
		   			  "cProExe!" 		+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cCdProf      +";"+;
		   			  "cProExeDesc$" 		+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cNomProf      +";"+;		   
		   			  "cCodSigExe$" 	+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cSigCr 			+";"+;
		   			  "cNumCrExe$" 		+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cNumCr 			+";"+;
		   			  "cEstSigExe$" 	+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cEstProf			+";"+;
		   			  "cCbosExe$" 		+ AllTrim(oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cEspProf)	+ "*" + oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cNomEsp +"$"
		   			  
		   If !Empty(cValGDExe)
				PTrGdLib(cValGDExe,"TabExe")
			EndIf	
		Next		
	EndIf
	
//-------------------------------------------------------------------
// Guia Odonto
//-------------------------------------------------------------------
elseIf lOdonto
    if oObj:CarregaConsulta()
    
    	//-------------------------------------------------------------------
		//  Cabecalho															   
		//-------------------------------------------------------------------
		cMatric := oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cOpeUsr
		cMatric += oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cCodEmp
		cMatric += oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cMatric
		cMatric += oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cTipReg
		cMatric += oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cDigito
		
		cResult +=	"cRegAns!"    +oObj:OWSCARREGACONSULTARESULT:cRegAns+"|"+;				
				   	"cNumPre!"    +oObj:OWSCARREGACONSULTARESULT:cNumImp+"|"+;					   					   
				   	"cNumeCart!"  +cMatric+"|"+;			   
				   	"cAtendRN!"   +oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cAteRna+"|"+;
				   	"cNomeUsu!"   +oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cNomUsr+"|"+;
				   	"cCnpfCpfExe!"   +oObj:OWSCARREGACONSULTARESULT:oWSCONTEXEC:cCpfCnpjRda+"|"+;
				   	"cCnes!"      +oObj:OWSCARREGACONSULTARESULT:oWSCONTEXEC:cCnes+"|"+;
				   	"cNomeRdaExe!"+oObj:OWSCARREGACONSULTARESULT:oWSCONTEXEC:cNomRda+"|"+;
				   	"cCodSigExe!" +oObj:OWSCARREGACONSULTARESULT:oWSPROFEXEC:cSigCr+"|"+;
				   	"cEstSigExe!" +oObj:OWSCARREGACONSULTARESULT:oWSPROFEXEC:cEstProf+"|"+;                 	
				   	"cNumCrExe!"  +oObj:OWSCARREGACONSULTARESULT:oWSPROFEXEC:cNumCr+"|"+;
				   	"cProExe!" 	+oObj:OWSCARREGACONSULTARESULT:oWSPROFEXEC:cCdProf+"|"+; 	
				   	"cIndAcid!"   +oObj:OWSCARREGACONSULTARESULT:cIndAci+"|"+;
				 	"cTpCon!"     +oObj:OWSCARREGACONSULTARESULT:cTipCon+"|"+;	 
				 	"cProSol!"    +oObj:OWSCARREGACONSULTARESULT:oWSPROFSOL:cCdProf+"|"+;
				 	"cNomeSol!"	+oObj:OWSCARREGACONSULTARESULT:oWSPROFSOL:cNomProf+"|"+; 		
					"cCodSigSol!" +oObj:OWSCARREGACONSULTARESULT:oWSPROFSOL:cSigCr+"|"+;  
					"cNumCrSol!"  +oObj:OWSCARREGACONSULTARESULT:oWSPROFSOL:cNumCr+"|"+;  				
					"cEstSigSol!" +oObj:OWSCARREGACONSULTARESULT:oWSPROFSOL:cEstProf+"|"+; 
					"cCbosSol!"   +oObj:OWSCARREGACONSULTARESULT:oWSPROFSOL:cEspProf+"|"+; 
					"cOpeSol!"    +oObj:OWSCARREGACONSULTARESULT:oWSPROFSOL:cCodOpe+"|"+; 
					"dDtEmissao!" +DToC(oObj:OWSCARREGACONSULTARESULT:dDatPro)+"|"+;
					"cCnpjCpfExe!"+oObj:OWSCARREGACONSULTARESULT:oWSContExec:cCpfCnpjRda+"|"+; 
					"cNumCrExe!"  +oObj:OWSCARREGACONSULTARESULT:oWSPROFEXEC:cNumCr+"|"+; 
					"cEstSigExe!" +oObj:OWSCARREGACONSULTARESULT:oWSPROFEXEC:cEstProf+"|"+;	
				 	"cCbosExe!"   +oObj:OWSCARREGACONSULTARESULT:oWSPROFEXEC:cEspProf +"|"+;
				 	"cTpAto!"     +oObj:OWSCARREGACONSULTARESULT:cTipAto +"|"+;
				 	"cTpFat!"     +oObj:OWSCARREGACONSULTARESULT:cTipFat +"|"+;
				 	"cObs!"       +oObj:OWSCARREGACONSULTARESULT:cMsg01+ " " +oObj:OWSCARREGACONSULTARESULT:cMsg02+"|"+;
				 	"cOriMov!"    +oObj:OWSCARREGACONSULTARESULT:cOriMov+"|<"  	

	   	//Procedimentos Executados
	   	For nI:=1 To Len(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS) 		   						   	
		   	cResult += "cTpServ!S@cExibe!S@"+;
		   				"cSeqMov!"			+ AllTrim(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cSeqMov)	+"@"+;
						"dDtExe!" 	   	+ DToC(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:dDtPro)			+"@"+;
			   			"cCodPadSE!" 	+ AllTrim(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cCodPad)		+"@"+;
			   			"cCodProSE!" 	+ AllTrim(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cCodPro)		+"@"+;
			   			"cDesProSE!" 	+ AllTrim(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cDesPro)		+"@"+;
			   			"cQtdSE!" 		+ AllTrim(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nQtd)			+"@"+;
			   			"cViaSExe!"		+ AllTrim(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cCodVia)	+"@"+;
			   			"cDentRegSE!" 	+ AllTrim(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cDenReg)	+"@"+;
			   			"cFaceSE!"		+ AllTrim(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cFadent) 		+"@"+;
			   			"nVlrUniSE!" 	+ AllTrim( TransForm( oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nVlrApr,"@U 999,999,999.99" ) )+"@"+;
			   			"nVlrTotSExe!" 	+ AllTrim(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cCodPad)	+"~" 
		Next
	EndIf
//-------------------------------------------------------------------	
// Outras despesas
//-------------------------------------------------------------------
elseif cTipGui == "12"

   oObj:cNumGuiRef := HttpGet->cNumGuiRef
   oObj:cTpGuiRef  := HttpGet->cTpGuiRef
   oObj:cRecGuiRef := HttpGet->cRecGuiRef
   
	if oObj:CarregaOutDesp()
		
    	//-------------------------------------------------------------------
		//  Cabecalho															   
		//-------------------------------------------------------------------
	    cResult += "cRegAns!"	  + oObj:oWSCarregaOutDespResult:cRegAns    +"|"+;
					 "cGuiRef!"	  + oObj:oWSCarregaOutDespResult:cNumGuiRef +"|"+;
					 "cCid!" 	  	  + oObj:oWSCarregaOutDespResult:cCid		  +"|"+;
					 "cAteRn!" 	  + oObj:oWSCarregaOutDespResult:cAteRn     +"|"+;					 
					 "cCodOpe!"	  + oObj:oWSCarregaOutDespResult:oWSContExec:cCodRda +"|"
					 
		if HttpGet->cTpGuiRef == '5'
			cResult += "cDatIniFat!" 	  + DTOC(oObj:oWSCarregaOutDespResult:ddtIniFat)     +"|"+;					 
			 		   "cDatFimFat!"	  + DTOC(oObj:oWSCarregaOutDespResult:ddtFimFat) +"|"
		endif
					 	
		cResult += "cNomeRdaExe!" + oObj:oWSCarregaOutDespResult:oWSContExec:cNomRda +"|"+;
				   "cAutCnes!" 	  + oObj:oWSCarregaOutDespResult:oWSContExec:cCnes   +"|<"
					 		 
					 	For nI:=1 To Len(oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos) 
					   	//Executados
							cResult +=		"cTpServ!E@cExibe!S@"
						   	cResult +=		"cSeqMov!"			+ oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:cSeqMov	+"@"
						   	cResult +=		"cCodDesp!"		+ oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:cCodDes	+"@"
							cResult +=		"dDtExe!"			+ dToC(oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:dDtPro)	+"@"
							cResult +=		"cHorIniSExe!"	+ alltrim( transform(oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:cHorIni, "@R 99:99"))	+"@"
							cResult +=		"cHorFimSExe!"	+ alltrim( transform(oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:cHorFim, "@R 99:99"))	+"@"
							cResult +=		"cCodPadSExe!"	+ alltrim( oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:cCodPad )	+"@"
							cResult +=		"cCodProSExe!"	+ oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:cCodPro	+"@"
							cResult +=		"cQtdSExe!"		+ alltrim( str(oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:nQtd))+"@"            
							cResult +=		"cUnMedidaSExe!"+ alltrim( oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:cUniMedida ) +"@"
							cResult +=		"nRedAcreSExe!"	+ alltrim( transform(oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:nPrPrRl,"@U 999,999,999.99" ) )	+"@"
							cResult +=		"nVlrUniSExe!"	+ alltrim( transform( oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:nVlrApr,"@U 999,999,999.99" ) )	+"@"
							cResult +=		"nVlrTotSExe!"	+ alltrim( transform((oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:nVlrApr * oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:nQtd),"@U 999,999,999.99"))	+"@"
							cResult +=		"cRegAnvisa!"	+ alltrim( oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:cRegAnvisa ) + "@"
							cResult +=		"cRefFabricante!"	+ alltrim( oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:cRefMatFab ) + "@"
							cResult +=		"cAutFuncEmp!"	+ alltrim( oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:cAutFun ) + "@"
							cResult +=		"cDesProSExe!"	+ oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:cDesPro	+"~" 
							
							cValGDExe :=	"cTpServ$E;cExibe$S;"	
							cValGDExe +=	"cSeqMov$"			+ oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:cSeqMov	+";"
							cValGDExe +=	"cCodDesp$"		+ oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:cCodDes	+";"                                                                                                                    
							cValGDExe +=	"dDtExe$"			+ dToC(oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:dDtPro)	+";"                                                                                                            
							cValGDExe +=	"cHorIniSExe$"	+ oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:cHorIni	+";"                                                                                                                    
							cValGDExe +=	"cHorFimSExe$"	+ oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:cHorFim	+";"                                                                                                                    
							cValGDExe +=	"cCodPadSExe$"	+ alltrim( oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:cCodPad )	+";"                                                                                                                    
							cValGDExe +=	"cCodProSExe$"	+ oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:cCodPro	+";"                                                                                                                    
							cValGDExe +=	"cQtdSExe$"		+ alltrim( str(oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:nQtd))+";"                                                                                                            
							cValGDExe +=	"cUnMedidaSExe$"+ alltrim( oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:cUniMedida ) +";"
							cValGDExe +=	"nRedAcreSExe$"	+ alltrim( transForm(oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:nPrPrRl,"@U 999,999,999.99" ) )	+";"                                                                                                        
							cValGDExe +=	"nVlrUniSExe$"	+ alltrim( transForm( oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:nVlrApr,"@U 999,999,999.99" ) )	+";"                                                                        
							cValGDExe +=	"nVlrTotSExe$"	+ alltrim( transForm((oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:nVlrApr * oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:nQtd),"@U 999,999,999.99"))	+";"
							cValGDExe +=	"cRegAnvisa$"	+ alltrim( oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:cRegAnvisa ) + ";"
							cValGDExe +=	"cRefFabricante$"	+ alltrim( oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:cRefMatFab ) + ";"
							cValGDExe +=	"cAutFuncEmp$"	+ alltrim( oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:cAutFun ) + ";"
							cValGDExe +=	"cDesProSExe$"	+ oObj:oWSCarregaOutDespResult:oWsProcedimentos:oWsProcedimentos[nI]:cDesPro	+";"                                                                                                                    
						  
						   If !Empty(cValGDExe)
						   		PTrGdLib(cValGDExe,"TabOutDesp")
						   EndIf
				   
				    Next
	Endif
	
//-------------------------------------------------------------------
// Guia Honorários
//-------------------------------------------------------------------
elseif cTipGui == "6"
	If oObj:CarregaConsulta()
		
		//Matricula
		cMatric := oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cOpeUsr
		cMatric += oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cCodEmp
		cMatric += oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cMatric
		cMatric += oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cTipReg
		cMatric += oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cDigito
		
		//Numero da guia
		cNumGuia := oObj:OWSCARREGACONSULTARESULT:cCodOpe
		cNumGuia += oObj:OWSCARREGACONSULTARESULT:cAnoPag
		cNumGuia += oObj:OWSCARREGACONSULTARESULT:cMesPag
		cNumGuia += oObj:OWSCARREGACONSULTARESULT:cNumAut
					
		//Campos do cabeçalho - Dados da Guia	
		cResult +=	"cRegAns!"    	+ AllTrim(oObj:OWSCARREGACONSULTARESULT:cRegAns) +"|"+;						
				   	"cGuiaInter!" 	+ AllTrim(oObj:OWSCARREGACONSULTARESULT:cGuiPri) +"|"+;
				 	"cSenha!" 			+ AllTrim(oObj:OWSCARREGACONSULTARESULT:cSenha)  +"|"+;
				 	"cGuiaOpe!"		+ AllTrim(cNumGuia)+"|"
				 	
		if !empty(AllTrim(oObj:OWSCARREGACONSULTARESULT:cGuiPri))
			cResult += "cGuiaInter!" 	+ AllTrim(oObj:OWSCARREGACONSULTARESULT:cGuiPri) +"|"
		else
			cResult += "cGuiaInter!" 	+ AllTrim(oObj:OWSCARREGACONSULTARESULT:cNrlBor) +"|"
		endif 
		
		cResult += "cNumMaxAux!" 	+ AllTrim(oObj:OWSCARREGACONSULTARESULT:cNumAux) +"|"
		
		//Dados do beneficiário
		cResult += "cNumeCart!"		+ AllTrim(cMatric)+"|"+;
					"cNomeUsu!"		+ AllTrim(oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cNomUsr) +"|"+;
					"cAtendRN!"		+ IIF(oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cAteRna=="0","2","1")+"|"
		
		//Dados do contratado
		cResult += "cCnpjCpfAut!"	+ AllTrim(oObj:OWSCARREGACONSULTARESULT:cCnpjRdaInt) +"|"+; 		
					"cNomeRdaAut!"	+ AllTrim(oObj:OWSCARREGACONSULTARESULT:cNomeRdaInt) +"|"+;  
					"cCnesAut!"		+ AllTrim(oObj:OWSCARREGACONSULTARESULT:cCnesRdaInt) +"|" 	
			
		//Dados do contratado executante	
		cResult += "cCnpjCpfExe!"	+ AllTrim(oObj:OWSCARREGACONSULTARESULT:oWSCONTEXEC:cCpfCnpjRda)+"|"+; 		
					"cNomeRdaExe!"	+ AllTrim(oObj:OWSCARREGACONSULTARESULT:oWSCONTEXEC:cCodRda)+"|"+;  
					"cCnesExe!"		+ AllTrim(oObj:OWSCARREGACONSULTARESULT:oWSCONTEXEC:cCnes)+"|" 
		
		//Dados da internação
		cResult += "dDataIniFat!"	+ DTOC(oObj:OWSCARREGACONSULTARESULT:ddtIniFat) +"|"+; 		
					"dDadaFimFat!"	+ DTOC(oObj:OWSCARREGACONSULTARESULT:ddtFimFat) +"|"
		
		//Dados de assinatura e observações
		cResult += "nVlrTotHor!"	+ AllTrim(TransForm(oObj:OWSCARREGACONSULTARESULT:nvalTotHon,"@U 999,999,999.99")) +"|"				
	 	cResult +=	 "cObs!" + AllTrim(oObj:OWSCARREGACONSULTARESULT:cObs) + "|"  					 			
	 	cResult += "dDtEmissao!"	+ DTOC(oObj:OWSCARREGACONSULTARESULT:dDtDigi) +"|<"				
		
		//Procedimentos Executados
	   	For nI:=1 To Len(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS) 	    
	    		   
	   	   	  nValor := ( (oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nVlrApr * ;
	   	   	            oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nQtd) )  	   
				if (oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nPrPrRl > 0)
					nVlApr	:= (oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nVlrApr /;
							  	oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nPrPrRl)	
				else
					nVlApr	:= (oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nVlrApr)			  		   
				EndIf
	   	   	    		   
		   cResult +="cTpServ!S@cExibe!S@"+;
				   			  "cSeqMov!"		+ oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cSeqMov			+"@"+;
				   			  "cCodPad!" 		+ Alltrim(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cCodPad)	+"@"+;
				   			  "cCodPro!" 		+ AllTrim(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cCodPro) 	+"@"+;
				   			  "cDesPro!" 		+ AllTrim(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cDesPro)	+"@"+;
				   			  "cQtd!" 			+ Alltrim(STR(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nQtd))													+"@"+;					   			 
				   			  "nQtdSol!" 		+ Alltrim(STR(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nQtd))													+"@"+;					   					  				
				   			  "dDtAtend!" 	+ DToC(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:dDtPro)	+"@"+;
				   			  "cHorIni!" 		+ alltrim(transform(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cHorIni, "@R 99:99"))							+"@"+;
				   			  "cHorFim!" 		+ alltrim(transform(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cHorFim, "@R 99:99"))							+"@"+; 
				   			  "cViaAc!"		+ oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cCodVia  		+"@"+;
				   			  "cStatus!"		+ Iif(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cStatus=='1','S','N') +"@"+;
				   			  "dDtExePro!" 	+ DToC(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:dDtPro)	+"@"+;
				   			  "cTecUt!" 		+ oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cTecUti																+"@"+;				   			
				   			  'nRedAcreSExe!'	+ AllTrim( TransForm( oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nPrPrRl,"@U 9.99" ) )							+"@"+;
				   			  'nVlrTAp!'		+ AllTrim( TransForm( nValor ,"@U 999,999,999.99" ) )	+"@"+;
				   			  'nVlrUniSExe!'	+ AllTrim( TransForm( nVlApr,"@U 999,999,999.99" ) )+"@"+;
				   			  "nVlrTotSExe!"	+ AllTrim( TransForm( nValor,"@U 999,999,999.99" ) )	+"@"+;				   			  				   			  
				   			  "cSeqBD6!"		+ oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cSeqMov 										+"@"+;   
				   			  "nVlrApr!" 		+ AllTrim( TransForm( nVlApr,"@U 999,999,999.99" ) )																		+"@"+;	
				   			  'nRedAcre!'	  	+ AllTrim( TransForm( oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nPrPrRl,"@U 9.99" ) )	+"~"				   			 			   	
		   			  	   			
			cValGDExe :="cTpServ$S;cExibe$S;"+;
				   			"cSeqMov$"		+ oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cSeqMov				+";"+;
				   			"cCodPadSExe$" 	+ Alltrim(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cCodPad)	+";"+;
				   			"cCodProSExe$" 	+ AllTrim(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cCodPro) 	+";"+; 
				   			"cDesProSExe$" 	+ AllTrim(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cDesPro)	+";"+;
				   			"cQtdSExe$" 		+ Alltrim(STR(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nQtd))	 												+";"+;
				   			"nVlrApr$" 		+ AllTrim( TransForm( nVlApr,"@U 999,999,999.99" ) )+";"+;					   			 
				   			"nVlrUniSExe$" 	+ AllTrim( TransForm( nVlApr,"@U 999,999,999.99" ) )	+";"+; 
				   			"dDtExe$" 	    + DToC(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:dDtPro)	+";"+;
				   			"cHorIniSExe$"  	+ alltrim(transform(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cHorIni, "@R 99:99"))				+";"+;
				   			"cHorFimSExe$" 	+ alltrim(transform(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cHorFim, "@R 99:99"))				+";"+;
				   		    "cViaSExe$"		+ oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cCodVia  	+";"+;
				   			"cStatus$"		+ Iif(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cStatus=='1','S','N')		+";"+;  
				   			"dDtExePro$" 	+ DToC(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:dDtPro)	+";"+;
				   			"cTecSExe$" 		+ oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cTecUti	   												+";"+;
				   			"nRedAcreSExe$"	+ AllTrim( TransForm( oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nPrPrRl,"@U 9.99" ) )				+";"+;
				   			"nVlrTotSExe$"	+ AllTrim( TransForm( nValor ,"@U 999,999,999.99" ) )																				+";"+;
				   			"nVlrTAp$" 		+ AllTrim( TransForm( nValor ,"@U 999,999,999.99" ) )																				+";"+;
				   			"nRedAcre$"	   	+ AllTrim( TransForm( oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nPrPrRl,"@U 9.99" ) )				+";"+;				   			
				   			"cTecUt$" 			+ oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cTecUti	   												+";"+;				   			
				   			"nQtdUs$"			+ STR(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nQtd)	    +";"+;
				   			"cVlrPro$" 		+ AllTrim( TransForm( nVlApr,"@U 999,999,999.99" ) )	+";"+;		
				   			"cSeqBD6$"			+ oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cSeqMov +";"    	
		   
			  
		  	If !Empty(cValGDExe)
		  		PTrGdLib(cValGDExe,"TabExeSer")
		  	EndIf					  
		Next
		
		//-------------------------------------------------------------------		   	
	    //GRID Executantes 
	    //-------------------------------------------------------------------
	    cResult += "|-|" 
	   	For nI:=1 To Len(oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7) 
	   		cResult +="nSeqRef!" 	 	+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cSequen			+"@"+;
		   			  "cGraPartExe!" 	+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cGrPart			+"@"+;
		   			  "cCpfExe!" 		+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cDocPro			+"@"+;
		   			  "cProExe!" 		+ /*oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cCdProf + "*" +*/ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cCdProf +"@"+;
		   			  "cProExeDesc!" 	+ /*oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cCdProf + "*" +*/ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cNomProf +"@"+;	   
		   			  "cCodSigExe!" 	+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cSigCr 			+"@"+;
		   			  "cNumCrExe!" 		+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cNumCr 			+"@"+;
		   			  "cEstSigExe!" 	+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cEstProf			+"@"+;
		   			  "cCbosExe!" 	+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cCbos				+"@"+;	
		   			  "cSeqBD7!" 	 	+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cSequen			+"$"
	    
	   		cValGDExe := "nSeqRef$" 	 	+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cSequen				+";"+;
		   			  "cGraPartExe$" 	+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cGrPart			+";"+;
		   			  "cCpfExe$" 		+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cDocPro			+";"+;
		   			  "cProExe$" 		+ /*oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cCdProf + "*" +*/ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cCdProf +";"+;
		   			  "cProExeDesc$" 		+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cNomProf          +";"+;	   
		   			  "cCodSigExe$" 	+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cSigCr 			+";"+;
		   			  "cNumCrExe$" 		+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cNumCr 			+";"+;
		   			  "cEstSigExe$" 	+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cEstProf			+";"+;
		   			  "cCbosExe$" 	+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cCbos				+";"+;
		   			  "cSeqBD7$" 	 	+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cSequen			+ ";"
	    
			If !Empty(cValGDExe)
				PTrGdLib(cValGDExe,"TabExe")
			EndIf				    
	    Next
	EndIf
	
//Guia de Resumo de Internação
Elseif cTipGui == "5"

    if oObj:CarregaConsulta()
    	//-------------------------------------------------------------------
		//  Cabecalho															   
		//-------------------------------------------------------------------
		cMatric := oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cOpeUsr
		cMatric += oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cCodEmp
		cMatric += oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cMatric
		cMatric += oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cTipReg
		cMatric += oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cDigito
		
		cNumGuia := oObj:OWSCARREGACONSULTARESULT:cCodOpe
		cNumGuia += oObj:OWSCARREGACONSULTARESULT:cAnoPag
		cNumGuia += oObj:OWSCARREGACONSULTARESULT:cMesPag
		cNumGuia += oObj:OWSCARREGACONSULTARESULT:cNumAut
		
		cResult +=	"cRegAns!"    +oObj:OWSCARREGACONSULTARESULT:cRegAns+"|"+;		
				   	"cNumAut!"    + cNumGuia +"|"+;			
				   	"cNumPre!"    +oObj:OWSCARREGACONSULTARESULT:cNumImp+"|"+;			
				   	"cGuiaInter!" + AllTrim(oObj:OWSCARREGACONSULTARESULT:cNrlBor) +"|"+;
				   	"dDtAut!" + DTOC(oObj:OWSCARREGACONSULTARESULT:dDatPro) +"|"+;
				 	"cSenha!" 		+ AllTrim(oObj:OWSCARREGACONSULTARESULT:cSenha)  +"|"+;
				 	"cGuiaOpe!"	+ AllTrim(cNumGuia)+"|"+;			   			   					   
				   	"cNumeCart!"  +cMatric+"|"+;
					"cLibAte!"    +oObj:OWSCARREGACONSULTARESULT:cLibAte+"|"+;			   
				   	"cAtendRN!"   +oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cAteRna+"|"+;
				   	"cNomeUsu!"   +oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cNomUsr+"|"+;
				   	"cVldCarteira!" + DTOC(oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:dValCar)+"|"+;
				   	"cNumInt!"    +oObj:OWSCARREGACONSULTARESULT:cNrlBor+"|"+;
				   	"cCnpfCpf!"   +oObj:OWSCARREGACONSULTARESULT:oWSCONTEXEC:cCpfCnpjRda+"|"+;
				   	"cCnes!"      +oObj:OWSCARREGACONSULTARESULT:oWSCONTEXEC:cCnes+"|"+;
				   	"cNomeRdaExe!"+oObj:OWSCARREGACONSULTARESULT:oWSCONTEXEC:cNomRda+"|"+;
				   	"cCnpjCpfExe!"+oObj:OWSCARREGACONSULTARESULT:oWSContExec:cCpfCnpjRda+"|"+; 	   	
				   	"cCodSigExe!" +oObj:OWSCARREGACONSULTARESULT:oWSPROFEXEC:cSigCr+"|"+;
				   	"cEstSigExe!" +oObj:OWSCARREGACONSULTARESULT:oWSPROFEXEC:cEstProf+"|"+;
				   	"cNumCrExe!"  +oObj:OWSCARREGACONSULTARESULT:oWSPROFEXEC:cNumCr+"|"+;
				   	"cCid!"  		+oObj:OWSCARREGACONSULTARESULT:cCid+"|"+;				   	
					"cCid2!"  		+oObj:OWSCARREGACONSULTARESULT:cCid2+"|"+;
					"cCid3!"  		+oObj:OWSCARREGACONSULTARESULT:cCid3+"|"+;
					"cCid4!"  		+oObj:OWSCARREGACONSULTARESULT:cCid4+"|"+;
					"cCidObt!"  	+oObj:OWSCARREGACONSULTARESULT:cCidObt+"|"+;
					"cNumDecVivo!"  	+oObj:OWSCARREGACONSULTARESULT:cNumDcViv+"|"+;
					"cNumDecObt!"  	+oObj:OWSCARREGACONSULTARESULT:cNumDcObt+"|"+;
					"cRegInt!"  	+oObj:OWSCARREGACONSULTARESULT:cRegInt+"|"+;
					"cTipFat!"  	+oObj:OWSCARREGACONSULTARESULT:cTipFat+"|"+;
					"cNumCarSau!" + oObj:OWSCARREGACONSULTARESULT:oWSDADBENEF:cNumCNS +"|"+;
					"cIndicRN!"  	+oObj:OWSCARREGACONSULTARESULT:cIndDORN+"|"+;
					"cObs!"  		+ AllTrim(oObj:OWSCARREGACONSULTARESULT:cMSG01)+"|"
					
					
		//Dados Faturamento
		cResult += "dDataIniFat!"	+ DTOC(oObj:OWSCARREGACONSULTARESULT:ddtIniFat) +"|"+; 		
					"dDataFimFat!"	+ DTOC(oObj:OWSCARREGACONSULTARESULT:ddtFimFat) +"|"	+;
					"cHorIniFat!"		+ oObj:OWSCARREGACONSULTARESULT:cHrInicFat+"|"+; 
					"cHorFimFat!"		+ oObj:OWSCARREGACONSULTARESULT:cHrFimcFat+"|"+;
					"cRegInter!"		+ oObj:OWSCARREGACONSULTARESULT:cRegInt+"|"+; 
					"cTpIntern!"		+ oObj:OWSCARREGACONSULTARESULT:cTipIntR+"|"

					 
		If !Empty(oObj:OWSCARREGACONSULTARESULT:oWSPROFEXEC:cEspProf)
			cResult +=	 "cCbosExe!"   +oObj:OWSCARREGACONSULTARESULT:oWSPROFEXEC:cEspProf+"|"  	
		Else
			cResult +=	 "cCbosExe!"   +oObj:OWSCARREGACONSULTARESULT:oWSCONTEXEC:cCodEsp+"|"	   	
		EndIf
				   	
		cResult +=	"cIndAcid!"   +oObj:OWSCARREGACONSULTARESULT:cIndAci+"|"+;
				 	"cTpCon!"     +oObj:OWSCARREGACONSULTARESULT:cTipCon+"|"+;	
					"cTpAteExe!"  +oObj:OWSCARREGACONSULTARESULT:cTipAte+"|"+;
					"cTpSai!"     +oObj:OWSCARREGACONSULTARESULT:cTipSai+"|"+;
					"cTipCon!"    +oObj:OWSCARREGACONSULTARESULT:cTipCon+"|"+;
					"cCarSolicit!"+oObj:OWSCARREGACONSULTARESULT:cTipAdm+"|"
						 	 	
	 	If !Empty(oObj:OWSCARREGACONSULTARESULT:cProtoc)
	 		cResult +=	 "cProtoc!" + oObj:OWSCARREGACONSULTARESULT:cProtoc + "|"  					 		
	 	EndIf
	 			
	 	cResult += "cOriMov!"    +oObj:OWSCARREGACONSULTARESULT:cOriMov+"|<"
	 	//-------------------------------------------------------------------
		//  Procedimentos Executados															   
		//-------------------------------------------------------------------
	   	For nI:=1 To Len(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS)
				   	//Executados
			    
			nValor := ( (oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nVlrApr * ;
	   	   	             oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nQtd) )  
			if (oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nPrPrRl > 0)
				nVlApr	:= (oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nVlrApr /;
						  	oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nPrPrRl)	
			else
				nVlApr	:= (oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nVlrApr)			  		   
			EndIf	   
		   			
	    	cResult +="cTpServ!S@cExibe!S@"+;
		   			  "cSeqMov!"		+ oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cSeqMov			+"@"+;
		   			  "cCodPad!" 		+ alltrim(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cCodPad)	+"@"+;
		   			  "cCodPro!" 		+ oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cCodPro 			+"@"+;
		   			  "cDesPro!" 		+ oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cDesPro	 		+"@"+;
		   			  "nQtdSol!" 		+ AllTrim(STR(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nQtd))+"@"+;	
		   			  "nQtdAut!" 		+ AllTrim(STR(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nQtd))+"@"+;
		   			  "nVlrApr!" 		+ AllTrim( TransForm( nVlApr,"@U 999,999,999.99" )) +"@"+;					   			    
		   			  "cHorIni!" 		+ alltrim(transform(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cHorIni, "@R 99:99")) +"@"+;
		   			  "cHorFim!" 		+ alltrim(transform(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cHorFim, "@R 99:99")) +"@"+; 
		   			  "cViaAc!"		+ oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cCodVia  			+"@"+;
		   			  "dDtExePro!" 	+ DToC(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:dDtPro)		+"@"+;
		   			  "cTecUt!" 		+ alltrim(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cTecUti)	+"@"+;
		   			  "nRedAcre!"		+ AllTrim( TransForm( oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nPrPrRl,"@U 999,999,999.99" )) +"@"+;
		   			  "nVlrTAp!"		+ AllTrim( TransForm( nValor, "@U 999,999,999.99" ) ) +"~"
		   			  			  
	  	 	cValGDExe :="cTpServ$S;cExibe$S;"+;
		   			"cSeqMov$"			+ oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cSeqMov			+";"+;
		   			"cCodPadSExe$" 	+ alltrim(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cCodPad)	+";"+;
		   			"cCodProSExe$" 	+ oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cCodPro 			+";"+; 
		   			"cDesProSExe$" 	+ oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cDesPro	 		+";"+;
		   			"cQtdSExe$" 		+ AllTrim(STR(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nQtd))+";"+;
		   			"nVlrUni$" 		+ AllTrim( TransForm( nVlApr,"@U 999,999,999.99" ) )+";"+; 					   			 
		   			"nVlrApr$" 		+ AllTrim( TransForm( nVlApr,"@U 999,999,999.99" ) )+";"+; 					   			 
		   			"nVlrUniSExe$" 	+ AllTrim( TransForm( nVlApr,"@U 999,999,999.99" ) )+";"+; 
		   			"dDtExe$" 	    	+ DToC(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:dDtPro)	+";"+;
		   			"cHorIniSExe$"  	+ alltrim(transform(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cHorIni, "@R 99:99"))		+";"+;
		   			"cHorFimSExe$" 	+ alltrim(transform(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cHorFim, "@R 99:99"))		+";"+;
		   		    "cViaSExe$"		+ oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cCodVia  		+";"+;
		   			"cStatus$"			+ Iif(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cStatus=='1','S','N')		+";"+;  
		   			"dDtExePro$" 		+ DToC(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:dDtPro)	+";"+;
		   			"cTecSExe$" 		+ alltrim(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:cTecUti) +";"+;
		   			'nRedAcreSExe$'	+ AllTrim( TransForm( oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nPrPrRl,"@U 999,999,999.99" ) )+";"+; 
		   			"nVlrTotSExe$"	+ AllTrim( TransForm( nValor,"@U 999,999,999.99" ) )+";"+;
		   			"nVlrTAp$" 		+ AllTrim( TransForm( nValor,"@U 999,999,999.99" ) )+";"+;
		   			"nQtdUs$"			+ AllTrim(STR(oObj:OWSCARREGACONSULTARESULT:oWSPROCEDIMENTOS:oWSPROCEDIMENTOS[nI]:nQtd))+";"+;
		   			"cVlrPro$" 		+ AllTrim( TransForm( nVlApr,"@U 999,999,999.99" ) )	
	  
			If !Empty(cValGDExe)
				PTrGdLib(cValGDExe,"TabExeSer")
			EndIf			   
	    Next
	    					   	
		//GRID Executantes não será populada neste momento
		cResult += "|-|" 
		For nI:=1 To Len(oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7) 
			cResult +="cTpServ!S@cExibe!S@nSeqRef!" 	 	+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cSequen			+"@"+;
					  	"cGraPartExe!" 	+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cGrPart			+"@"+;
					   	"cCpfExe!" 		+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cDocPro			+"@"+;
						"cProExe!" 		+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cCdProf      		+"@"+; 
					   	"cProExeDesc!" 		+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cNomProf      +"@"+; 
					   	"cCodSigExe!" 	+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cSigCr 			+"@"+;
					   	"cNumCrExe!" 		+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cNumCr 			+"@"+;
					   	"cEstSigExe!" 	+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cEstProf			+"@"+;
					   	"cCbosExe!" 		+ AllTrim(oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cEspProf) +"*" + oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cNomEsp +"$"


			cValGDExe := "cTpServ$S;cExibe$S;nSeqRef$" 	 	+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cSequen				+";"+;
		   			  "cGraPartExe$" 	+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cGrPart			+";"+;
		   			  "cCpfExe$" 		+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cDocPro			+";"+;
		   			  "cProExe!" 		+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cCdProf      		+";"+;
		   			  "cProExeDesc$" 		+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cNomProf      +";"+;		   
		   			  "cCodSigExe$" 	+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cSigCr 			+";"+;
		   			  "cNumCrExe$" 		+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cNumCr 		+";"+;
		   			  "cEstSigExe$" 	+ oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cEstProf			+";"+;
		   			  "cCbosExe$" 		+ AllTrim(oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cEspProf)	+ "*" + oObj:OWSCARREGACONSULTARESULT:OWSPROFISBD7:OWSSProfisBD7[nI]:cNomEsp +"$"
		   			  
		   If !Empty(cValGDExe)
				PTrGdLib(cValGDExe,"TabExe")
			EndIf	
		Next		
	EndIf

EndIf

WEB EXTENDED END

Return PLSDECODE(cResult)

//-------------------------------------------------------------------
/*/{Protheus.doc} PPLITODE
Validação de itens(procedimentos) de outras despesas

@author  Karine Riquena Limp
@version P12
@since   01.07.2016
/*/
//-------------------------------------------------------------------
Web Function PPLITODE()

LOCAL nI	  	:= 0
LOCAL nQtd		:= 0
LOCAL nPos	  	:= 0
LOCAL nPosRDA   := 0
LOCAL lPror		:= .F.
LOCAL cResult 	:= "true|"
LOCAL aMat 	  	:= {}
LOCAL oObj	  	:= Nil
LOCAL cString 	:= HttpGet->cString
LOCAL 	cHtml := ""
WEB EXTENDED INIT cHtml START "InSite"

//-------------------------------------------------------------------
//  Pega o conteudo														     
//-------------------------------------------------------------------
If !Empty(cString)
	While ( nPos := At( "|", cString ) ) > 0
	    AaDd( aMat,SubStr( cString, 1, nPos-1 ) )
	    cString := SubStr( cString, nPos+1, Len(cString) )
	EndDo
EndIf
//-------------------------------------------------------------------
//   Verifica se foi enviado algum registro para tratamento				     
//-------------------------------------------------------------------
If Len(aMat) >= 2
	//-------------------------------------------------------------------
	//   Registro no WS														     
	//-------------------------------------------------------------------
	oObj := WSPLSXFUN():New()
	WsChgURL( @oObj, "PLSXFUN.APW" )
	oObj:cUSERCODE := "MSALPHA"


	//-------------------------------------------------------------------
	//  Monta Matriz de itens ja executados									     
	//-------------------------------------------------------------------
	If Len(aMat) > 3

		oObj:oWSSAUTPROC:oWSAUTITEM := PLSXFUN_ARRAYOFAUTITEMVIEW():New()

	    For nI:=3 To Len(aMat)
	        If !Empty(aMat[nI])
		//-------------------------------------------------------------------
		//  Monta dados dos itens												     
		//-------------------------------------------------------------------
				aMatIte := PPLSALIMA(aMat[nI]+'||')
		//-------------------------------------------------------------------
		//  Alimenta a estrutura para envio dos procedimentos ja executados		     
		//-------------------------------------------------------------------
				AaDd( oObj:oWSSAUTPROC:oWSAUTITEM:oWSAUTITEMVIEW, PLSXFUN_AUTITEMVIEW():New() )
		//-------------------------------------------------------------------
		//  Quantidade de itens													     
		//-------------------------------------------------------------------
				nQtd := Len( oObj:oWSSAUTPROC:oWSAUTITEM:oWSAUTITEMVIEW )
		//-------------------------------------------------------------------
		//  Atribui dados ao obj													     
		//-------------------------------------------------------------------
				oObj:oWSSAUTPROC:oWSAUTITEM:oWSAUTITEMVIEW[nQtd]:cCODPAD 				:= AllTrim( PPLSERGET('cCodPadSExe',aMatIte[1]) )
				oObj:oWSSAUTPROC:oWSAUTITEM:oWSAUTITEMVIEW[nQtd]:cPROCEDURECODE 		:= AllTrim( PPLSERGET('cCodProSExe',aMatIte[1]) )
				oObj:oWSSAUTPROC:oWSAUTITEM:oWSAUTITEMVIEW[nQtd]:nPROCEDUREQUANTITY	:= Val( PPLSERGET('cQtdSExe',aMatIte[1]) )
				oObj:oWSSAUTPROC:oWSAUTITEM:oWSAUTITEMVIEW[nQtd]:cHORINI				:= AllTrim( PPLSERGET('cHorIniSExe',aMatIte[1]) )
				oObj:oWSSAUTPROC:oWSAUTITEM:oWSAUTITEMVIEW[nQtd]:cDENTE					:= ""
				oObj:oWSSAUTPROC:oWSAUTITEM:oWSAUTITEMVIEW[nQtd]:cFACE					:= ""
				oObj:oWSSAUTPROC:oWSAUTITEM:oWSAUTITEMVIEW[nQtd]:cSEQUENCE				:= aMat[1]
			EndIf
		Next
	EndIf
   	//-------------------------------------------------------------------
	//   Rda																	     
	//-------------------------------------------------------------------
	If ValType(HttpSession->RDAVIEW) == 'A'
		nPosRDA := aScan( HttpSession->RDAVIEW, { |x| x:cCODE == HttpGet->cRda .And. x:cCodLoc == HttpGet->cCodLoc} )
	EndIf
	//-------------------------------------------------------------------
	//   Verifica RDA														     
	//-------------------------------------------------------------------
	If nPosRDA > 0
	//-------------------------------------------------------------------
	//   Parametros de envio													     
	//-------------------------------------------------------------------
		oObj:oWSSAUTPROC:cRda		:= HttpGet->cRDA
		oObj:oWSSAUTPROC:cCodLoc		:= HttpGet->cCodLoc
		oObj:oWSSAUTPROC:cOpeRda 	:= HttpSession->RDAVIEW[nPosRDA]:cCodOpe
		oObj:oWSSAUTPROC:cTipPre 	:= HttpSession->RDAVIEW[nPosRDA]:cTipPE
		oObj:oWSSAUTPROC:cRegAte 	:= HttpSession->RDAVIEW[nPosRDA]:cRegAtend
		oObj:oWSSAUTPROC:cMatric 	:= HttpSession->aVldCartao[2]
		oObj:oWSSAUTPROC:cCodExe		:= HttpGet->cRDA //mudar aqui para pegar o CODIGO DO PROFISSIONAL EXECUTANTE DA SADT/RESUMO	
		oObj:oWSSAUTPROC:cCdpfSo 	:= ""
		oObj:oWSSAUTPROC:cTipGui 	:= StrZero( val(HttpGet->cTpGuiRef), 2)
		oObj:oWSSAUTPROC:cPadInt 	:= ""
		oObj:oWSSAUTPROC:cPadCon 	:= ""
		oObj:oWSSAUTPROC:cAreaAbr	:= HttpSession->aVldCartao[7]
		oObj:oWSSAUTPROC:dDatPro 	:= Date()
		oObj:oWSSAUTPROC:cHorPro 	:= HttpGet->cHorIniSExe
		oObj:oWSSAUTPROC:cSequen 	:= aMat[1]
		oObj:oWSSAUTPROC:cMatRet 	:= aMat[2]+"~"
		oObj:oWSSAUTPROC:cCodPad 	:= HttpGet->cCodPadSExe
		oObj:oWSSAUTPROC:cCodPro 	:= HttpGet->cCodProSExe
		oObj:oWSSAUTPROC:nQtdPro 	:= Val(HttpGet->cQtdSExe)
		oObj:oWSSAUTPROC:cCid	 	:= HttpGet->cCid
		oObj:oWSSAUTPROC:cAteRN 		:= HttpGet->cAteRN
		oObj:oWSSAUTPROC:cGrpInt 	:= ""
		oObj:oWSSAUTPROC:cDente  	:= ""
		oObj:oWSSAUTPROC:cFace  		:= ""
		oObj:oWSSAUTPROC:cChavLib	:= AllTrim(StrTran(StrTran(HttpGet->cNumGuiRef,".",""),"-",""))
		oObj:oWSSAUTPROC:cTipoProc	:= "E"
		oObj:oWSSAUTPROC:cCbos		:= ""
		oObj:oWSSAUTPROC:cEndCon		:= ""
		oObj:oWSSAUTPROC:cChvBD6		:= HttpGet->cChvBD6
		oObj:oWSSAUTPROC:cValorApr	:= HttpGet->cVlrUniSExe
		oObj:oWSSAUTPROC:cOutDesp	:= "1"
		//-------------------------------------------------------------------
		//  Executa o metodo pega o retorno										     
		//-------------------------------------------------------------------
		If oObj:AutProc()
			//-------------------------------------------------------------------
			//  Se foi autorizado ou negado											     
			//-------------------------------------------------------------------
		    If oObj:oWSAUTPROCRESULT:lPROAUT
			   cResult += "1|"
			Else
			   cResult += "Critica(s)|"
			EndIf
			//-------------------------------------------------------------------
			//  Matriz que retorna os resultados formatados campo a campo do formulario		   
			//-------------------------------------------------------------------
			cResult += oObj:oWSAUTPROCRESULT:cMatRetRes+"|"
			//-------------------------------------------------------------------
			//  Monta a string de retorno											     
			//-------------------------------------------------------------------
			cResult += oObj:oWSAUTPROCRESULT:cAUTORI+"|"+;
					   oObj:oWSAUTPROCRESULT:cCHAVE+"|"+;
					   oObj:oWSAUTPROCRESULT:cNIVEL+"|"
			//-------------------------------------------------------------------
			//  Monta as criticas												     
			//-------------------------------------------------------------------
			For nI:=1 To Len(oObj:oWSAUTPROCRESULT:oWSMATCRI:oWSGenericStruct)
				cResult += 	oObj:oWSAUTPROCRESULT:oWSMATCRI:oWSGenericStruct[nI]:cCode+" - "+;//0
							oObj:oWSAUTPROCRESULT:oWSMATCRI:oWSGenericStruct[nI]:cDescription//1
			Next
			cResult += "|"

			If ValType(oObj:oWSAUTPROCRESULT:cLembrete) <> 'U'
				cResult += oObj:oWSAUTPROCRESULT:cLembrete+"|" 
			EndIf
			
			For nI:=1 To Len(oObj:oWSAUTPROCRESULT:oWSALERTA:oWSGenericStruct)
				cResult += oObj:oWSAUTPROCRESULT:oWSALERTA:oWSGenericStruct[nI]:cCode+" - "+;//0
							 oObj:oWSAUTPROCRESULT:oWSALERTA:oWSGenericStruct[nI]:cDescription//1
			Next

			If Len(oObj:oWSAUTPROCRESULT:oWSALERTA:oWSGenericStruct) > 0

				If !oObj:oWSAUTPROCRESULT:lPROAUT
					cResult += "| e Alerta(s)|"
				Else
					cResult += "|Alerta(s)|"
				EndIf
				
			EndIf

		Else
			cResult := "false|"+StrTran(PWSGetWSError( "" ),":","")
		EndIf
	Else
		cResult := "false|RDA invalida"
	EndIf
Else
	cResult := "false|Nenhum registro para tratamento"
EndIf

WEB EXTENDED END
											
Return PLSDECODE(cResult)

//-------------------------------------------------------------------
/*/{Protheus.doc} PPLGROUDES
Função que grava itens das outras despesas

@author  Karine Riquena Limp
@version P12
@since   06.07.2016
/*/
//-------------------------------------------------------------------
Web Function PPLGROUDES()
local cResult := "true|"
local aAddedItems		:= HttpPost->cAddedItems
local aDeletedItems 	:= HttpPost->cDeletedItems
local aEditedItems 	:= HttpPost->cEditedItems

local cNumGuiRef 		:= HttpPost->cNumGuiRef
local cTpGuiRef 		:= HttpPost->cTpGuiRef
local cRecGuiRef 		:= HttpPost->cRecGuiRef
local oObj				:= nil
LOCAL 	cHtml := ""
WEB EXTENDED INIT cHtml START "InSite"

//-------------------------------------------------------------------
// Instância do Web Service															   
//-------------------------------------------------------------------
oObj := WSPLSGUIAS():New()
WsChgURL( @oObj, "PLSGUIAS.APW" )

//-------------------------------------------------------------------
// Parametros de entrada	 do WebService									   
//-------------------------------------------------------------------
oObj:cUserCode		:= "MSALPHA"
oObj:cNumGuiRef		:= cNumGuiRef
oObj:cTpGuiRef		:= cTpGuiRef
oObj:cRecGuiRef		:= cRecGuiRef 
oObj:cAddedItems		:= aAddedItems
oObj:cEditedItems		:= aEditedItems
oObj:cDeletedItems	:= aDeletedItems

if oObj:grvOutDes()
	cResult := oObj:cGrvOutDesResult
endIf

WEB EXTENDED END

return PLSDECODE(cResult)

//-------------------------------------------------------------------
/*/{Protheus.doc} PPLGRODO
Função que grava itens da guia odontologica quando é alteracao.

@author  Rodrigo Morgon
@version P12
@since   08.07.2016
/*/
//-------------------------------------------------------------------
Web Function PPLGRODO()

local nI      		:= 0
local oObj	  			:= NIL
local cResult 		:= "true|"
local cEditedCab		:= HttpPost->cCabecalhoEdited
local cAddedItems		:= HttpPost->cAddedItems
local cDeletedItems 	:= HttpPost->cDeletedItems
local cEditedItems 	:= HttpPost->cEditedItems
local cTipoConfirm	:= IIF(Valtype(HttpGet->cTipoConfirm)== "U", "", HttpGet->cTipoConfirm)
LOCAL 	cHtml := ""
WEB EXTENDED INIT cHtml START "InSite"

//-------------------------------------------------------------------
// Instância do Web Service															   
//-------------------------------------------------------------------
oObj := WSPLSGUIAS():New()
WsChgURL( @oObj, "PLSGUIAS.APW" )

//-------------------------------------------------------------------
// Parametros de entrada	 do WebService									   
//-------------------------------------------------------------------
oObj:cUserCode		:= "MSALPHA"
oObj:cAddedItems		:= cAddedItems
oObj:cEditedItems		:= cEditedItems
oObj:cDeletedItems	:= cDeletedItems
oObj:cEditedCab		:= cEditedCab
oObj:cRecno 			:= AllTrim(HttpGet->cRecno)

//-------------------------------------------------------------------
// Executa método para gravação da alteração								   
//-------------------------------------------------------------------
if oObj:GrvOdonto()
	cResult := oObj:cGrvOdontoResult
endIf

WEB EXTENDED END

return PLSDECODE(cResult)

//-------------------------------------------------------------------
/*/{Protheus.doc} PPLGRSADT
Função que grava itens da guia sadt quando é alteracao.

@author  Karine Riquena Limp
@version P12
@since   26.08.2016
/*/
//-------------------------------------------------------------------
Web Function PPLGRSADT()

local nI      		:= 0
local oObj	  			:= NIL
local cResult 		:= "true|"
local cEditedCab		:= HttpPost->cCabecalhoEdited
local cAddedItems		:= HttpPost->cAddedItems
local cDeletedItems 	:= HttpPost->cDeletedItems
local cEditedItems 	:= HttpPost->cEditedItems
local cTipoConfirm	:= IIF(Valtype(HttpGet->cTipoConfirm)== "U", "", HttpGet->cTipoConfirm)
LOCAL 	cHtml := ""
WEB EXTENDED INIT cHtml START "InSite"

//-------------------------------------------------------------------
// Instância do Web Service															   
//-------------------------------------------------------------------
oObj := WSPLSGUIAS():New()
WsChgURL( @oObj, "PLSGUIAS.APW" )

//-------------------------------------------------------------------
// Parametros de entrada	 do WebService									   
//-------------------------------------------------------------------
oObj:cUserCode		:= "MSALPHA"
oObj:cAddedItems		:= cAddedItems
oObj:cEditedItems		:= cEditedItems
oObj:cDeletedItems	:= cDeletedItems
oObj:cEditedCab		:= cEditedCab
oObj:cRecno 			:= AllTrim(HttpGet->cRecno)
oObj:cTipoConfirm		:= cTipoConfirm //Z

//-------------------------------------------------------------------
// Executa método para gravação da alteração								   
//-------------------------------------------------------------------
if oObj:GrvSADT()
	cResult := oObj:cGrvSADTResult
endIf

WEB EXTENDED END

return PLSDECODE(cResult)

//-------------------------------------------------------------------
/*/{Protheus.doc} PPLGRHON
Função que grava itens da guia de honorários quando é alteracao.

@author  Karine Riquena Limp
@version P12
@since   26.08.2016
/*/
//-------------------------------------------------------------------
Web Function PPLGRHON()

local nI      		:= 0
local oObj	  			:= NIL
local cResult 		:= "true|"
local cEditedCab		:= HttpPost->cCabecalhoEdited	
local cAddedItems		:= HttpPost->cAddedItems
local cDeletedItems 	:= HttpPost->cDeletedItems
local cEditedItems 	:= HttpPost->cEditedItems
local cAddedExec 		:= HttpPost->cAddedExec
local cDeletedExec 	:= HttpPost->cDeletedExec
local cEditedExec 	:= HttpPost->cEditedExec
local cTipoConfirm	:= IIF(Valtype(HttpGet->cTipoConfirm)== "U", "", HttpGet->cTipoConfirm)

local cTipGui			:= IIF(Valtype(HttpGet->cTipGui)== "U", "", HttpGet->cTipGui)

local cNumGuiRes    	:= IIF(Valtype(HttpGet->cNumGuiRes)== "U", "", HttpGet->cNumGuiRes)
local cNumGuiRef    	:= IIF(Valtype(HttpGet->cNumGuiRef)== "U", "", HttpGet->cNumGuiRef)

LOCAL 	cHtml := ""
WEB EXTENDED INIT cHtml START "InSite"

//-------------------------------------------------------------------
// Instância do Web Service															   
//-------------------------------------------------------------------
oObj := WSPLSGUIAS():New()
WsChgURL( @oObj, "PLSGUIAS.APW" )

//-------------------------------------------------------------------
// Parametros de entrada	 do WebService									   
//-------------------------------------------------------------------
oObj:cUserCode		:= "MSALPHA"
oObj:cEditedCab		:= cEditedCab
oObj:cAddedItems		:= cAddedItems
oObj:cEditedItems		:= cEditedItems
oObj:cDeletedItems	:= cDeletedItems
oObj:cAddedExec		:= cAddedExec
oObj:cDeletedExec		:= cDeletedExec
oObj:cRecno 			:= AllTrim(HttpGet->cRecno)
oObj:cTipoConfirm		:= cTipoConfirm //Z
oObj:cTipGui			:= cTipGui //Z
oObj:cNumGuiRes			:= cNumGuiRes //Z
oObj:cNumGuiRef			:= cNumGuiRef //Z

//-------------------------------------------------------------------
// Executa método para gravação da alteração								   
//-------------------------------------------------------------------
if oObj:GrvHON()
	cResult := oObj:cGrvHONResult
endIf

WEB EXTENDED END

return PLSDECODE(cResult)

//-------------------------------------------------------------------
/*/{Protheus.doc} PPLGRDEX
Atualiza grid de executantes sempre que um procedimento é excluido e tem executantes vinculados a ele

@author  Karine Riquena Limp
@version P12
@since   01.11.2016
/*/
//-------------------------------------------------------------------
Web Function PPLGRDEX()
local cResult     := "true|" 
local cLinhas     := ""
local cSeqDelExec := httpget->cSeqDelExec
local cGrid	    := "TabExe"
local nPos        := 0
local nPosGrd     := 0
local nI          := 1
local nJ          := 1
local nQtdReg     := 1
local nQtdPag     := 1
local nRegPagina  := 1
local nNumAux     := 0
local nLen        := 0
local nLenHeader  := 0
local nLenCols    := 0
local aHeader     := {}
local aCols       := {}
LOCAL xHeader     := "[{}]"
local xCols       := ""
LOCAL 	cHtml := ""
local cfim			:= ""
WEB EXTENDED INIT cHtml START "InSite"

//-------------------------------------------------------------------
//Encontra o grid na session
//-------------------------------------------------------------------
nPosGrd := aScan( HttpSession->aCmpGuia, { |x| x:cNome == cGrid } )

If nPosGrd > 0

	aHeader	:= HttpSession->aCmpGuia[nPosGrd]:OWSAHEADER:CSTRING
	aCols		:= HttpSession->aCmpGuia[nPosGrd]:OWSACOLS:CSTRING
	
	//-------------------------------------------------------------------
	//Verifica se o aCols e aHeader estão vazios
	//-------------------------------------------------------------------
	If ValType(aHeader) <> 'A'
		aHeader := {}
		HttpSession->aCmpGuia[nPosGrd]:OWSAHEADER:CSTRING := {}
	EndIf
	
	If ValType(aCols) <> 'A'
		aCols := {}
		HttpSession->aCmpGuia[nPosGrd]:OWSACOLS:CSTRING := {}
	EndIf
	
	nLenCols := Len(aCols)
	
	xCols += "[{"
	
	while nI <= nLenCols
		
		nPos := aScan(aHeader[nI], {|x| x == "nSeqRef"})
		if  nPos > 0 .and. aCols[nI][nPos] == cSeqDelExec
			aDel(aCols,nI)
			aSize(aCols,Len(aCols)-1)
			aDel(aHeader,nI)
			aSize(aHeader,Len(aHeader)-1)
			nLenCols := Len(aCols)
			nI = iif(nLenCols > 0, nI - 1, nI)
		else
		
			nPos := aScan(aHeader[nI], {|x| x == "nSeqRef"})
			if  nPos > 0 .and. val(aCols[nI][nPos]) > val(cSeqDelExec)
				aCols[nI][nPos] := strZero((val(aCols[nI][nPos])-1),3)
			endIf
		
			nNumAux := -1
			nNumAux++
			xCols += cValToChar(nNumAux) + ":{field:'RECNO', value:'0#" + AllTrim(Str(nI)) + "," + cGrid + ".id,2'}," //Botão Alterar
			
			nNumAux++
			xCols += cValToChar(nNumAux) + ":{field:'RECNO', value:'1#" + AllTrim(Str(nI)) + "," + cGrid + ".id,5,true," + '""' + " ," + '""' + " ,cCampoDefault,true,true,false'}," //Botão Excluir
		
			nLenHeader := Len(aHeader[nI])-1
			For nJ := 1 to nLenHeader
				nNumAux++
				xCols += cValToChar(nNumAux) + ":{field:'"+ aHeader[nI][nJ]+ "', value:'" + aCols[nI][nJ] + "'} " + Iif( nLenHeader != nJ ,",","}" )
			Next nJ
			
			xCols += Iif( nLenCols != nI ,",{","]" )
		endIf
		
		nI++
		
	endDo
	
	//se não tem nenhum executante restante
	if xCols == "[{"
		xCols := "[]"
	elseif RIGHT(xCols, 1) <> "]"   
		xCols += "]"
	endIf	
	
	nQtdReg		:= 1
	nQtdPag 		:= 1
	nRegPagina 	:= 1
	
	if right(xCols,3) == ",{]"
		cfim := len(xCols)
		xCols := substr(xCols, 1, (cfim - 3)) + "]"
	endif
	
	//Indica que a linha deve ser marcada
	nLenCols := len(aCols)
	nLen     := len(HttpSession->aCmpGuia[nPosGrd]:OWSCMPGRID:OWSSCMPGRID)
	For nI := 1 to nLenCols
		If aCols[nI][nLen+1] <> "1"
			cLinhas += AllTrim(str(nI))+"&"
		EndIf
	Next nI
	
	//Verifica se não houve problemas na montagem e caso haja, fecha o xHeader
	If RAT(xHeader,",") == 0
		xHeader := Left(xHeader,Len(xHeader)-1)+"]"
	EndIf

	HttpSession->aCmpGuia[nPosGrd]:CXHEADER := iif(len(aCols) <= 0,xHeader,HttpSession->aCmpGuia[nPos]:CXHEADER)
	HttpSession->aCmpGuia[nPosGrd]:CXCOLS   := xCols
	HttpSession->aCmpGuia[nPosGrd]:OWSAHEADER:CSTRING := aClone(aHeader)
	HttpSession->aCmpGuia[nPosGrd]:OWSACOLS:CSTRING := aClone(aCols)
	
	cResult := "true|" +;
				 cValToChar(nI-1) + "|" + ; 
				 cValToChar(nQtdPag) + "|" + ;
				 cValToChar(nRegPagina) + "|" + ;
				 xHeader + "|" +	;
				 xCols + "|" + ;
				 "" + "|" + ;
				 "true" + "|" + ;
				 "1" + "|" + ;
				 "" + "|" + ;
				 "true" + "|" + ;
				 cGrid + "|" + ;
				 "5" + "|" +;
				  "" + "|" +;
				 "true" + "|" +;
				 "" + "|" +;
				 cLinhas + "|"+;
				 "true" + "|"+;
				 "true" + "|"+;
				 "false" + "|"+;
				 "" + "|"+;
				 "" + "|"+;
				 "000" + "|"

Else

	cResult := "false|Não foi encontrado o grid especificado!"
	
EndIf

WEB EXTENDED END

return PLSDECODE(cResult)

//-------------------------------------------------------------------
/*/{Protheus.doc} PPLVLDEX
Função que valida a inclusão de executante na guia.

@author  Francisco Edcarlo
@version P12
@since   17.02.2017
/*/
//-------------------------------------------------------------------
Web Function PPLVLDEX()

local nI      		:= 0
local oObj	  			:= NIL
local cResult 		:= "true|"
local nRecno			:= HttpGet->nRecno
local cTable			:= HttpGet->cTable
local nOpc				:= HttpGet->nOpc
local cCodPad			:= HttpGet->cCodPad
local cCodPro			:= HttpGet->cCodPro
local dDatPro			:= HttpGet->dDatPro
local cCodRda			:= HttpGet->cCodRda
local cCodEsp			:= HttpGet->cCodEsp
local cGrPart			:= HttpGet->cGrPart
local nQtGrPart		:= HttpGet->nQtGrPart
local cCodLoc		:= HttpGet->cCodLoc
LOCAL 	cHtml := ""
WEB EXTENDED INIT cHtml START "InSite"

//-------------------------------------------------------------------
// Instância do Web Service															   
//-------------------------------------------------------------------
oObj := WSPLSGUIAS():New()
WsChgURL( @oObj, "PLSGUIAS.APW" )

//-------------------------------------------------------------------
// Parametros de entrada	 do WebService									   
//-------------------------------------------------------------------
oObj:cUserCode		:= "MSALPHA"

oObj:oWSExecutante	:= PLSGUIAS_SEXECUTANTE():New()
oObj:oWSExecutante:oWSProfissional	:= PLSGUIAS_SProfisBD7():New()
oObj:oWSExecutante:oWSProcedimento	:= PLSGUIAS_Procedimentos():New()
oObj:oWSExecutante:cCodRda := cCodRda
oObj:oWSExecutante:cQtGrPart := nQtGrPart
oObj:oWSExecutante:cCodLoc := cCodLoc


oObj:oWSExecutante:oWSProfissional:cCbos := cCodEsp
oObj:oWSExecutante:oWSProfissional:cGrPart := cGrPart

oObj:oWSExecutante:oWSProcedimento:cCodPad := cCodPad
oObj:oWSExecutante:oWSProcedimento:cCodPro := cCodPro
oObj:oWSExecutante:oWSProcedimento:dDtPro := ctod(dDatPro)

//-------------------------------------------------------------------
// Executa método para validação de executante								   
//-------------------------------------------------------------------
oObj:VldExe()
if Empty(oObj:cVldExeResult)
	cResult := "true|"+nRecno+"|"+cTable+"|"+nOpc
else
	cResult := "true|grau_invalido|" + oObj:cVldExeResult
endIf

WEB EXTENDED END

return PLSDECODE(cResult)