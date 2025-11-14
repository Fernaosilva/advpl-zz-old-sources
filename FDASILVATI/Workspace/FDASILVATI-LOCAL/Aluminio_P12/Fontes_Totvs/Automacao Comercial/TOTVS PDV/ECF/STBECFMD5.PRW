#INCLUDE "PROTHEUS.CH"
#INCLUDE "AUTODEF.CH"
#INCLUDE "PARMTYPE.CH"

#DEFINE TEF_DISCADO          "4"
#DEFINE CRLF						Chr(10)
#DEFINE F_NAME					1
#DEFINE EQUIP_DLL_NENHUM		0							// O equipamento nao foi configurado 
#DEFINE EQUIP_DLL_AUTOCOM		1							// O equipamento foi configurado para utilizar a AUTOCOM
#DEFINE EQUIP_DLL_SIGALOJA		2							// O equipamento foi configurado para utilizar a SIGALOJA
Static cMD5 		:= ""
Static lHomolPAF 	:= STBHomolPaf()   		//Sinaliza processo de Homologacao

//--------------------------------------------------------
/*/{Protheus.doc}STBECFMD5
STBECFMD5
@author  	Varejo
@version 	P11.8
@since   	03/05/2012
@return  	Nil
@obs     
@sample
/*/
//--------------------------------------------------------
Function STBECFMD5(); Return
Return Nil  

