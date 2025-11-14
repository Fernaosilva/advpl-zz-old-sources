#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "STWCONFCASH.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} STWConfCash
Realiza a conferencia de caixa
@param 	cTpOpCl - 1 para abertura de caixa, 2 para fechamento de caixa
@author  	Vearejo
@version 	P11.8
@since   	04/04/2012
@return  	lRet - Retorna se realizou a conferencia
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STWConfCash(cTpOpCl)

Local lConfCaixa 	:= SuperGetMV( "MV_LJCONFF",,.F. )	//Parametro da conferencia de caixa
Local lRet			:= .T.							//Retorno da funcao

Default cTpOpCl 	:= ""

ParamType 1 Var cTpOpCl As Character Default ""

If cTpOpCl == "1"
	LjGrvLog( "Abertura de caixa", "[STWConfCash] - Fechamento de caixa habilitado? ", If(lConfCaixa,"Habilitado","Desabilitado") )  //Gera LOG
	LjGrvLog( "Abertura de caixa", "[STWConfCash] - Obrigatoriedade de fechamento habilitado? ", If(SuperGetMV( "MV_LJOBGCF",,.T.),"Habilitado","Desabilitado") )  //Gera LOG
Endif

If lConfCaixa
	If cTpOpCl == "1"
		If 	Empty(STBValOpCash())
			lRet := .T.
		Else
			LjGrvLog( "Abertura de caixa", STR0001 )  //Gera LOG
			STFMessage("STWConfCash","STOP",STR0001) //Existe(m) movimento(s) pendente(s) de conferência para este caixa!
			STFShowMessage("STWConfCash")
			lRet := .F.
		EndIf
	EndIf	
Else
	If cTpOpCl == "2"
		lRet := .F.
	EndIf
EndIf

Return lRet