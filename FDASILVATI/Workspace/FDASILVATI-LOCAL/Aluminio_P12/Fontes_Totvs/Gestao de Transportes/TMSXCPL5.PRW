#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

#DEFINE FONTE "TMSXCPL5"
#DEFINE IDMODELO "TMSXCPL5_DJU"
#DEFINE DESCRICAO "Rota para viagem CPL"
/*/{Protheus.doc} TMSXCPL5
	Modelo de negócio do de-para rota-viagem, para inserção em Modelo 1
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Function TMSXCPL5()
	Local oBrowse
	
	If !OMSXCPL1AT(.T.)
		Return
	EndIf

	NEW MODEL ;
	TYPE        	1    ;
	DESCRIPTION 	DESCRICAO ;
	BROWSE      	oBrowse          ;
	SOURCE      	FONTE    ;
	MENUDEF 		FONTE ;
	MODELID     	IDMODELO      ;
	MASTER      	"DJU"            ;
	PRIMARY KEY     {'DJU_SEQ'};
	COMMIT			{|oModel| TMSXCPL4CMT(oModel)}
	
Return