#include "protheus.ch"
#include "report.ch"
#include "TURR061.ch"

/*/{Protheus.doc} TURR061
Relatório de divergência da conciliação de fatura  de cartão EBTA/CTA
 
@type Function
@author Simone Mie Sato Kakinoana
@since 11/03/2016
@version 12.1.8
/*/
Function TURR061()

Local oReport	:= nil
Local lTReport	:= TRepInUse()

Private cTitulo	:= STR0001//	"Relatório de conciliação de fatura de cartão"

If !lTReport
	Help("  ",1,"TURR061R4",,STR0002,1,0) //"Função disponível apenas TReport, verificar parametro MV_TREPORT"
	Return
EndIf

oReport := ReportDef() 
oReport:PrintDialog()

Return

/*/{Protheus.doc} ReportDef
Definição do Relatório.
 
@type Function
@author Simone Mie Sato Kakinoana
@since 11/03/2016
@version 12.1.8
/*/
Static Function ReportDef()

Local oReport := Nil
Local oG90 	:= Nil
Local oG91 	:= Nil
Local cDesc	:= STR0003//"Esse relatório tem o objetivo de imprimir as informações ref. a conciliação de fatura de cartão.
Local cAliasG90:= GetNextAlias()
Local cAliasG91:= GetNextAlias()

Local nX			:= 0
Local nDiferenca 	:= 0 


DEFINE REPORT oReport NAME "TURR061" TITLE cTitulo ACTION {|oReport| Tr061Report(oReport,cAliasG90,cAliasG91)} DESCRIPTION cDesc

DEFINE SECTION oG90 OF oReport TITLE STR0004 TABLES "G90","SA2" //"Dados da Fatura

	DEFINE CELL NAME "G90_CODIGO"	OF oG90 ALIAS "G90"   
	DEFINE CELL NAME "G90_NCARD"	  	OF oG90 ALIAS "G90"	SIZE 15 
	DEFINE CELL NAME "G90_CODFOR"	OF oG90 ALIAS "G90"    
	DEFINE CELL NAME "G90_LJFOR"		OF oG90 ALIAS "G90"	SIZE 10
	DEFINE CELL NAME "A2_NOME"		OF oG90 ALIAS "SA2" 	
	DEFINE CELL NAME "G90_NUMFAT"	OF oG90 ALIAS "G90" 
	DEFINE CELL NAME "G90_MOEDA"		OF oG90 ALIAS "G90"
	DEFINE CELL NAME "G90_FATINI"	OF oG90 ALIAS "G90" 
	DEFINE CELL NAME "G90_FATFIM	"	OF oG90 ALIAS "G90"
	DEFINE CELL NAME "G90_DTVENC"	OF oG90 ALIAS "G90" 
	DEFINE CELL NAME "G90_DTLANC"	OF oG90 ALIAS "G90"
	DEFINE CELL NAME "G90_TOLERA"	OF oG90 ALIAS "G90"

DEFINE SECTION oG91 OF oG90 TITLE STR0005 TABLES "G91" //Itens
 			
			DEFINE CELL NAME "G91_STATUS"	OF oG91 ALIAS "G91" Title STR0021 SIZE 50	BLOCK{|| Trr61Status((cAliasG91)->G91_ASSOCI, (cAliasG91)->G91_TIPO,(cAliasG91)->G91_CLASSI,(cAliasG91)->G91VALOR, (cAliasG91)->G4CVALOR )}//"Status"
			DEFINE CELL NAME "G91_ASSOCI"	OF oG91 ALIAS "G91"  SIZE 20			
			DEFINE CELL NAME "G91_ITEM"		OF oG91 ALIAS "G91" SIZE 20 
			DEFINE CELL NAME "G91_CHAVE"		OF oG91 ALIAS "G91"  SIZE 45 Title STR0012	//Documento
			DEFINE CELL NAME "G91ITEM"		OF oG91 ALIAS "G91"  SIZE 45 PICTURE PesqPict("G91","G91_VALOR", 20) Title STR0010	//"Vlr Item Fat"
			DEFINE CELL NAME "G91VALOR"		OF oG91 ALIAS "G91"  SIZE 45 PICTURE PesqPict("G91","G91_VALOR", 20) Title STR0011	//"Vlr Assoc.Fat" 
			DEFINE CELL NAME "G4CVALOR"		OF oG91 ALIAS "G91"  SIZE 45 PICTURE PesqPict("G4C","G4C_VALOR", 20) Title STR0015	//"Vlr Assoc.IF"
			DEFINE CELL NAME "DIFERENCA"		OF oG91 ALIAS "G91"  SIZE 45 Title STR0008 BLOCK{|| (cAliasG91)->G91VALOR -(cAliasG91)->G4CVALOR }PICTURE PesqPict("G4C","G4C_VALOR", 20)	//"Diferença"
			DEFINE CELL NAME "G91_DTEMIS"	OF oG91 ALIAS "G91"  
			DEFINE CELL NAME "G91_TIPO"		OF oG91 ALIAS "G91"  SIZE 30	 	 
			DEFINE CELL NAME "G91_FORNEC"	OF oG91 ALIAS "G91"  SIZE 20 Title STR0009	//"Forn.Prod."
			DEFINE CELL NAME "G91_CLASSI"	OF oG91 ALIAS "G91"	SIZE 30	 BLOCK{|| Trr61Classi((cAliasG91)->G91_CLASSI)}		  
			DEFINE CELL NAME "G91_DIVERG"	OF oG91 ALIAS "G91"
						
		oG90:SetAutoSize()
		oG90:SetHeaderPage(.T.)
		oG90:SetLinesBefore(2)
				
		For nX := 1 To Len(oG90:aCell)
			oG90:Cell(nX):SetBorder("BOTTOM")
		Next
	
	oG91:SetTotalText({|| " "})
	oG91:SetAutoSize()
	oG91:SetHeaderPage(.T.)
	oG91:SetLinesBefore(0)
	oG91:Cell("G91ITEM"):SetHeaderAlign("RIGHT")
	oG91:Cell("G91VALOR"):SetHeaderAlign("RIGHT")
	oG91:Cell("DIFERENCA"):SetHeaderAlign("RIGHT")
	oReport:DisableOrientation()
	oReport:SetLandScape()
	
Return oReport


/*/{Protheus.doc} TR061Report
Query dos dados.
 
@type Function
@author Simone Mie Sato Kakinoana
@since 11/03/2016
@version 12.1.8
/*/
Function TR061Report(oReport,cAliasG90,cAliasG91)

Local oG90		:= oReport:Section(1)
Local oG91		:= oReport:Section(1):Section(1)

Local cCodigo		:= G90->G90_CODIGO
Local cFatura		:= G90->G90_NUMFAT

//Seção de Dados da Fatura
BEGIN REPORT QUERY oG90	
	BeginSql Alias cAliasG90
		SELECT G90_CODIGO, G90_NCARD, G90_CODFOR, G90_LJFOR, G90_NUMFAT,G90_MOEDA, G90_FATINI, G90_FATFIM, G90_DTVENC, G90_DTLANC, G90_TOLERA 
		FROM %table:G90% G90
		WHERE G90_FILIAL = %xFilial:G90%
		AND G90.G90_CODIGO = %Exp:cCodigo%
		AND G90.G90_NUMFAT = %Exp:cFatura%
		AND G90.%NotDel% 
	EndSql	
END REPORT QUERY oG90

//Itens conciliados
	BEGIN REPORT QUERY oG91	
		BeginSql Alias cAliasG91

	
		SELECT G91_CODIGO, G91_NUMFAT, G91_ITEM, G91_ASSOCI , '' G4C_ASSOCI, G91_CHAVE, G91_DTEMIS, G91_TIPO, G91_FORNEC, G91_CLASSI, G91_OPERAC, G91_DIVERG,G91_VALOR G91ITEM, '0' G91VALOR , '0' G4CVALOR
		FROM %table:G90% G90
		JOIN  %table:G91% G91A ON G91A.G91_FILIAL = %xFilial:G91% AND G91A.G91_CODIGO = G90_CODIGO AND G91A.G91_NUMFAT = G90_NUMFAT 
		AND G91A.G91_ASSOCI = ' ' AND G91A.D_E_L_E_T_ = ' ' 
		WHERE G90.%NotDel%
		AND G90_FILIAL = %xFilial:G90%
		AND G90.G90_CODIGO =%Exp:cCodigo%
		AND G90.G90_NUMFAT =%Exp:cFatura%
		UNION
		SELECT DISTINCT G90_CODIGO, G90_NUMFAT, G91_ITEM, G91_ASSOCI, G4C_ASSOCI, G91_CHAVE, G91_DTEMIS, G91_TIPO, G91_FORNEC, G91_CLASSI, G91_OPERAC, G91_DIVERG,G91_VALOR G91ITEM,
			(SELECT (SUM(G91_VALOR) ) 
				FROM %table:G91% G91
				WHERE G91_FILIAL = %xFilial:G91%
				AND G91.G91_CODIGO = %Exp:cCodigo%
				AND G91.G91_NUMFAT= %Exp:cFatura%
				AND G91.G91_ASSOCI = G4C.G4C_ASSOCI 
				AND G91.%NotDel% 
			) G91VALOR, 		
			( SELECT SUM(G4C_VALOR) 
				FROM %table:G4C% G4C
				WHERE G4C_FILIAL = %xFilial:G4C% 
				AND G4C_CARTUR = %Exp:cCodigo% AND G4C_FATCAR= %Exp:cFatura%
				AND G91.G91_ASSOCI = G4C.G4C_ASSOCI 
				AND G4C.%NotDel%			
				)G4CVALOR
		FROM %table:G90% G90
		JOIN  %table:G91% G91 ON G91_FILIAL = %xFilial:G91% AND G91_CODIGO = G90_CODIGO AND G91_NUMFAT = G90_NUMFAT AND G91.%NotDel%
		JOIN %table:G4C% G4C ON G4C_FILIAL = %xFilial:G4C% AND G4C_CARTUR = G90_CODIGO AND G4C_FATCAR= G90_NUMFAT AND G91_ASSOCI = G4C_ASSOCI AND G91.%NotDel% 
		WHERE G4C.%NotDel% 
		AND G90.G90_CODIGO =%Exp:cCodigo%
		AND G90.G90_NUMFAT =%Exp:cFatura%
		ORDER BY G91_ASSOCI, G91_CHAVE, G91_ITEM
	EndSql	
	END REPORT QUERY oG91

oG90:SetParentQuery()
oG90:SetParentFilter({|cParam| (cAliasG90)->( G90_CODIGO + G90_NUMFAT ) == cParam},{|| (cAliasG91)->( G91_CODIGO + G91_NUMFAT) })

TRPosition():New(oG90, "SA2", 1, {|| xFilial("SA2") + (cAliasG90)->(G90_CODFOR+G90_LJFOR) }) //A2_FILIAL+A2_COD+A2_LOJA 


oG90:Print()

Return


/*/{Protheus.doc} Trr61Classi()
Impressão da classificação adicional.
 
@type Function
@author Simone Mie Sato Kakinoana
@since 12/03/2016
@version 12.1.8
/*/
Static Function Trr61Classi(cClassAdic)

Local cRet			:= "" 

If !Empty(cClassAdic)
	DbSelectArea("SX5")
	DbSetOrder(1) 
	If DbSeek(xFilial("SX5")+"X6"+cClassAdic)
		cRet	:= cClassAdic + "-" + Alltrim(SX5->X5_DESCRI)
	EndIf
EndIf


Return(cRet)

/*/{Protheus.doc} Trr61Status()
Status 
 
@type Function
@author Simone Mie Sato Kakinoana
@since 12/03/2016
@version 12.1.8
/*/
Static Function Trr61Status(cAssoci, cTipo, cClassi, nVlrFat,nVlrFin)

Local aSaveArea	:= GetArea()
Local nTolera		:= G90->G90_TOLERA
Local cRet			:= ""

If Empty(cAssoci) .And. Empty(cClassi)
	If  cTipo == "1"
		cRet	:= STR0013	//"Desconhecido"
	Else 
		cRet	:= STR0017	//"Crédito Extra"
	Endif
ElseIf Empty(cAssoci) .And. !Empty(cClassi)
	If cTipo == "1"   
		cRet	:= STR0014	//"Adicional"
	Else
		cRet	:= STR0017	//"Crédito Extra"
	Endif 	
ElseIf !Empty(cAssoci)

	If nVlrFat == nVlrFin
		cRet	:= STR0016	//"Conciliado"
	Else	
		If cTipo == "1"		// Se for debito			
			If (nVlrFat - nVlrFin) > 0 
				If (nVlrFat - nVlrFin) <= nTolera
					cRet	:= STR0018 //"Tolerância"				
				Else
					cRet	:= STR0019 //"Divergente"
				EndIF
			ElseIf (nVlrFat - nVlrFin) < 0
				cRet	:= STR0020 //"Dif. Crédito"			
			EndIf		
		Else
			If (nVlrFat - nVlrFin) < 0
				cRet	:= STR0020 //"Dif. Crédito"
			Else			
				If ABS(nVlrFat - nVlrFin) <= nTolera
					cRet	:= STR0018 //"Tolerância"				
				Else
					cRet	:= STR0019 //"Divergente"
				EndIF					
			EndIf				
		EndIf	
	EndIf
	 
EndIf 


RestArea(aSaveArea)

Return(cRet)



