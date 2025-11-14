#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FINXTIPOS ºAutor  ³Arnaldo R. Junior   º Data ³  23/07/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna os tipos de títulos que são considerados pelo      º±±
±±º          ³ sistema para situações como abatimentos, recebimento       º±±
±±º          ³ antecipado, pagamento antecipado e taxas					  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFIN (INTERNO INCLUDE PROTHEUS.CH)                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION FINXTIPOS(CMVTIPO)

STATIC __AFINTIPOS := {}

LOCAL cReturn		:= ""	
LOCAL nPosTipos		:= 0
LOCAL cMVABATIM		:= ""
LOCAL cMVABATOU		:= ""
LOCAL cMVABATMP		:= ""
LOCAL cMVCRNEG      := ""
LOCAL cMVCPNEG      := ""

IF LEN(__AFINTIPOS) == 0

	AADD(__AFINTIPOS,{"MVPROVIS"	,GetSESNew("PR ","3")})
	AADD(__AFINTIPOS,{"MVPAGANT"	,GetSESNew("PA ","2")})
	AADD(__AFINTIPOS,{"MVRECANT"	,GetSESNew("RA ","1")})
	AADD(__AFINTIPOS,{"MVNOTAFIS"	,GetSESNew("NF ","3")})
	AADD(__AFINTIPOS,{"MVDUPLIC"	,GetSESNew("DP ","3")})
	AADD(__AFINTIPOS,{"MVFATURA"	,GetSESNew("FT ","3")})
	AADD(__AFINTIPOS,{"MVCHEQUE"	,GetSESNew("CH ","3")})
	AADD(__AFINTIPOS,{"MVCHEQUES"	,GetSESNew("CH ","3")+"|"+GetSESNew("CHF","3")+"|"+GetSESNew("CHP","3")+"|"+GetSESNew("CHR","3")})
	AADD(__AFINTIPOS,{"MVRPA"		,GetSESNew("RPA","2")})
	AADD(__AFINTIPOS,{"MVTAXA"		,GetSESNew("TX ","3")})
	AADD(__AFINTIPOS,{"MVISS"		,GetSESNew("ISS","3")})
	AADD(__AFINTIPOS,{"MVTXA"		,GetSESNew("TXA","3")})
	AADD(__AFINTIPOS,{"MVIRF"		,GetSESNew("IRF","1")})
	AADD(__AFINTIPOS,{"MVINSS"		,GetSESNew("INS","2")})
	AADD(__AFINTIPOS,{"MVCOFINS"	,GetSESNew("COF","1")})
	AADD(__AFINTIPOS,{"MVPIS"		,GetSESNew("PIS","1")})
	AADD(__AFINTIPOS,{"MVFUABT"		,GetSESNew("FU-","1")})
	AADD(__AFINTIPOS,{"MVCS"		,GetSESNew("CSS","1")})
	AADD(__AFINTIPOS,{"MVENVBCOR"	,GetSESTipos({ || ES_TRANSFE == "2"},"1")})
	AADD(__AFINTIPOS,{"MVENVBCOP"	,GetSESTipos({ || ES_TRANSFE == "2"},"2")})
	AADD(__AFINTIPOS,{"MVFAMAD"		,GetSESNew("FAM","3")})
	AADD(__AFINTIPOS,{"MVFMPEQ"		,GetSESNew("FMP","3")})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ¿
	//³TRATAMENTO DOS TIPOS DE TITULOS DE ABATIMENTOS³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ Ù
	cMVABATMP := GetSESNew("FP-","3")
	cMVABATOU += '|'+cMVABATMP
	AADD(__AFINTIPOS,{"MVFPABT"		,cMVABATMP})
	
	cMVABATMP := GetSESNew("FM-","3")
	cMVABATOU += '|'+cMVABATMP
	AADD(__AFINTIPOS,{"MVFMABT"		,cMVABATMP})
	
	
	cMVABATMP := GetSESNew("IR-","3")
	cMVABATOU += '|'+cMVABATMP
	AADD(__AFINTIPOS,{"MVIRABT"		,cMVABATMP})

	cMVABATMP := GetSESNew("IN-","3")
	cMVABATOU += '|'+cMVABATMP
	AADD(__AFINTIPOS,{"MVINABT"		,cMVABATMP})

	cMVABATMP := GetSESNew("IS-","3")
	cMVABATOU += '|'+cMVABATMP
	AADD(__AFINTIPOS,{"MVISABT"		,cMVABATMP})

	cMVABATMP := GetSESNew("PI-","3")
	cMVABATOU += '|'+cMVABATMP
	AADD(__AFINTIPOS,{"MVPIABT"		,cMVABATMP})

	cMVABATMP := GetSESNew("CF-","3")
	cMVABATOU += '|'+cMVABATMP
	AADD(__AFINTIPOS,{"MVCFABT"		,cMVABATMP})

	cMVABATMP := GetSESNew("CS-","3")
	cMVABATOU += '|'+cMVABATMP
	AADD(__AFINTIPOS,{"MVCSABT"		,cMVABATMP})

	cMVABATMP := GetSESNew("FE-","3")
	cMVABATOU += '|'+cMVABATMP
	AADD(__AFINTIPOS,{"MVFEABT"		,cMVABATMP})

	cMVABATMP := GetSESNew("IV-","3")
	cMVABATOU += '|'+cMVABATMP
	AADD(__AFINTIPOS,{"MVIVABT"		,cMVABATMP})

	cMVABATIM := GetSESTipos({ || ES_ABATIM == "1"},"3")
	If cPaisLoc == "DOM"
		AADD(__AFINTIPOS,{"MVABATIM"	,If ( Empty(cMVABATIM), 'AB-|FB-|FC-|IT-', cMVABATIM ) + cMVABATOU})
	Else
		AADD(__AFINTIPOS,{"MVABATIM"	,If ( Empty(cMVABATIM), 'AB-|FB-|FC-|FU-', cMVABATIM ) + cMVABATOU})	
	EndIf
	
	If ! Empty(cMVABATIM)
	    cMVCRNEG := GetSESTipos({ || ES_SINAL == "-".AND. !ES_TIPO$cMVABATIM+cMVABATOU+"/"+MVRECANT},"1")
    	cMVCPNEG := GetSESTipos({ || ES_SINAL == "-".AND. !ES_TIPO$cMVABATIM+cMVABATOU+"/"+MVPAGANT},"2")
 	Else     
 		If cPaisLoc == "DOM"
	 		cMVCRNEG := GetSESTipos({ || ES_SINAL == "-".AND. !ES_TIPO$'AB-|FB-|FC-|IT-'+cMVABATOU+"/"+MVRECANT},"1")
		    cMVCPNEG := GetSESTipos({ || ES_SINAL == "-".AND. !ES_TIPO$'AB-|FB-|FC-|IT-'+cMVABATOU+"/"+MVPAGANT},"2")
		Else
			cMVCRNEG := GetSESTipos({ || ES_SINAL == "-".AND. !ES_TIPO$'AB-|FB-|FC-|FU-'+cMVABATOU+"/"+MVRECANT},"1")
		    cMVCPNEG := GetSESTipos({ || ES_SINAL == "-".AND. !ES_TIPO$'AB-|FB-|FC-|FU-'+cMVABATOU+"/"+MVPAGANT},"2")
		EndIf
 	EndIf
 	
	AADD(__AFINTIPOS,{"MV_CRNEG"	,If ( Empty(cMVCRNEG), 'NCC', cMVCRNEG) })
	
	If cPaisLoc == "BRA"
	   AADD(__AFINTIPOS,{"MV_CPNEG"	,If ( Empty(cMVCPNEG), 'NDF', cMVCPNEG) }) 
        Else
	   AADD(__AFINTIPOS,{"MV_CPNEG"	,If ( Empty(cMVCPNEG), 'NCP|NDI ', cMVCPNEG) })	
	EndIf
ENDIF

IF (nPosTipos := aScan(__AFINTIPOS,{|aTipo| aTipo[1] == CMVTIPO}))>0
	cReturn := __AFINTIPOS[nPosTipos][2]
ENDIF

RETURN cReturn 
