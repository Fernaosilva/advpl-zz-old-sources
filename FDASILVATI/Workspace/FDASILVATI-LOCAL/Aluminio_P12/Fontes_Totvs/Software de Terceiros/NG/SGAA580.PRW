#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "SGAA580.CH"

#DEFINE _nVERSAO 2 //Versao do fonte
//---------------------------------------------------------------------
/*/{Protheus.doc} SGAA580
MANUTENCAO DO CADASTRO DE REVISOES

@author LUCIANO CAMPOS DE SANTANA
@since 27/03/2013
@version MP10/11
/*/
//---------------------------------------------------------------------
FUNCTION SGAA580()

	// ---------------------------------------------
	//³ Guarda conteudo e declara variaveis padroes ³
	// ---------------------------------------------
	LOCAL aNGBEGINPRM := NGBEGINPRM(_nVERSAO,"SGAA580")
	PRIVATE cCADASTRO,aROTINA,cDELFUNC
	*
	//valida se update foi aplicado
	IF !NGCADICBASE('TDR_REVISA','A','TDR',.F.)
	   NGINCOMPDIC("UPDSGA21","THYYMI")
		// ---------------------------------------
		//| Retorna conteudo de variaveis padroes 
		// ---------------------------------------
		NGRETURNPRM(aNGBEGINPRM)
	   RETURN
	ENDIF
	cCADASTRO	:= STR0006 // "Revisoes"
	aROTINA	:= MenuDef()  
	cDELFUNC 	:= "FLCSExc()" 
	DBSELECTAREA("TDR")
	TDR->(DBSETORDER(1))
	MBROWSE(06,01,22,75,"TDR")
	// ---------------------------------------
	//| Retorna conteudo de variaveis padroes 
	// ---------------------------------------
	NGRETURNPRM(aNGBEGINPRM)

RETURN(NIL)
//---------------------------------------------------------------------
/*/{Protheus.doc} FLCSEXC
MANUTENCAO DO CADASTRO DE REVISOES

@author LUCIANO CAMPOS DE SANTANA
@since 27/03/2013
@version MP10/11
/*/
//---------------------------------------------------------------------                   
FUNCTION FLCSEXC()
	LOCAL lRET,cQRYA,cOALIAS

	cOALIAS := ALIAS()
	lRET    := .F.
	cQRYA   := "SELECT TOP 1 * "+;
	            " FROM "+RETSQLNAME("TAB")+;
	           " WHERE D_E_L_E_T_ = '' AND "+;
	                  "TAB_FILIAL = '"+XFILIAL("TAB")+"' AND "+;
	                  "TAB_REVISA = '"+TDR->TDR_REVISA+"' "
	DBUSEAREA(.T.,"TOPCONN",TCGENQRY(,,CHANGEQUERY(cQRYA)),"QRYA",.F.,.T.)
	IF QRYA->(EOF()) .AND. QRYA->(BOF())
	   lRET := .T.
	ELSE
	   MSGINFO(STR0007,STR0008) //"Exclusao nao permitida. Revisao possui vinculo com Desempenho !" ##"Atencao"
	ENDIF
	QRYA->(DBCLOSEAREA())
	IF ! EMPTY(cOALIAS)
	   DBSELECTAREA(cOALIAS)
	ENDIF
RETURN(lRET)		
//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef


@author LUCIANO CAMPOS DE SANTANA
@since 27/03/2013
@version MP10/11
/*/
//---------------------------------------------------------------------  
STATIC FUNCTION MenuDef()
	LOCAL aROTINA   := {{STR0001,"AxPesqui",0,1} ,; // "Pesquisar"
			              {STR0002,"AxVisual",0,2} ,; //"Visualizar"
			              {STR0003,"AxInclui",0,3} ,; //"Incluir"
			              {STR0004,"AxAltera",0,4} ,; //"Alterar"
			              {STR0005,"AxDeleta",0,5} }  //"Excluir"
Return aROTINA
