#INCLUDE "Protheus.ch"
#INCLUDE "APWEBSRV.CH"

User Function _WSCOMARCA ; Return  // "dummy" function - Internal Use 

/*/
________________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+--------------------------------------------------------------------------+¦¦
¦¦¦Funcao    ¦ WSComarca ¦ Autor ¦ Jorge Luis B M Junior ¦ Data ¦ 29/jul/16  ¦¦¦
¦¦+----------+---------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦ Métodos WS do Jurídico para indicação de comarca,             ¦¦¦
¦¦¦          ¦ localizações de 2º e 3º nível.                                ¦¦¦
¦¦+----------+---------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ Exclusivo TOTVS S/A.                                          ¦¦¦
¦¦+----------+---------------------------------------------------------------¦¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
/*/

// _______________________________________________________________________________________
//  Definicao da estrutura para lista de mascaras
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
	WSStruct StruMascara
		WsData Dados  As Array of StruDadosMascara
	EndWSStruct
// _______________________________________________________________________________________
//  Definicao da estrutura para mascaras
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯  
	WSStruct StruDadosMascara
		WSData Mascara     As String
		WSData CodComarca  As String
		WSData DesComarca  As String
		WSData CodLoc2N    As String
		WSData DesLoc2N    As String
		WSData CodLoc3N    As String
		WSData DesLoc3N    As String
		WSData UF          As String
	EndWSStruct

// _______________________________________________________________________________________
//  Definicao da estrutura para lista de comarcas
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
	WSStruct StruComarca
		WsData Dados  As Array of StruDadosComarca
	EndWSStruct
// _______________________________________________________________________________________
//  Definicao da estrutura para comarcas
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯  
	WSStruct StruDadosComarca
		WSData Codigo         As String
		WSData Descricao      As String
		WSData UF             As String
		WSData DadosLoc2N     As Array of StruDadosLoc2N Optional
	EndWSStruct

// _______________________________________________________________________________________
//  Definicao da estrutura para lista de localizações de 2º nível
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
	WSStruct StruLoc2N
		WsData Dados  As Array of StruDadosLoc2N
	EndWSStruct
// _______________________________________________________________________________________
//  Definicao da estrutura para localizações de 2º nível
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯  
	WSStruct StruDadosLoc2N
		WSData Codigo        As String
		WSData Descricao     As String
		WSData Endereco      As String
		WSData DadosLoc3N    As Array of StruDadosLoc3N Optional
	EndWSStruct

// _______________________________________________________________________________________
//  Definicao da estrutura para lista de localizações de 3º nível
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
	WSStruct StruLoc3N
		WsData Dados  As Array of StruDadosLoc3N
	EndWSStruct
// _______________________________________________________________________________________
//  Definicao da estrutura para localizações de 3º nível
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯  
	WSStruct StruDadosLoc3N
		WSData Codigo        As String
		WSData Descricao     As String
	EndWSStruct
	
// _______________________________________________________________________________________
//  Definicao da estrutura para lista de comarcas, localizações de 2º e 3º nível
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
	WSStruct StruComLoc2Loc3
		WsData Dados  As Array of StruDadosComLoc2Loc3
	EndWSStruct
// _______________________________________________________________________________________
//  Definicao da estrutura para comarcas, localizações de 2º e 3º nível
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯  
	WSStruct StruDadosComLoc2Loc3
		WSData CodComarca  As String
		WSData DescComarca As String
		WSData UF          As String
		WSData CodLoc2N    As String
		WSData DescLoc2N   As String
		WSData CodLoc3N    As String
		WSData DescLoc3N   As String
	EndWSStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} WSComarca
Métodos WS do Jurídico para atualização automática de comarcas, 
localizações de 2º e 3º nível

@author Jorge Luis Branco Martins Junior
@since 29/07/16
@version 1.0
@return 
@sample

/*/
//-------------------------------------------------------------------
WsService WSComarca Description "Serviço para métodos do WS do Jurídico para atualização automática de comarcas, localizações de 2º e 3º nível"

 // ____________________________________________________________________________
 //   Propriedades de Entrada e Saída
 // ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
   	WSDATA Mascaras                AS StruMascara
   	WSDATA Comarcas                AS StruComarca
   	WSDATA AllComarcas             AS Array Of StruDadosComarca
   	WSDATA Loc2N                   AS StruLoc2N
   	WSDATA Loc3N                   AS StruLoc3N
   	WSDATA ComLoc2Loc3             AS StruComLoc2Loc3
   	WSDATA cCod                    AS String
   	WSDATA cDesc                   AS String
   	WSDATA cComar                  AS String
   	WSDATA cLoc2N                  AS String
   	WSDATA cCodComar               AS String
   	WSDATA cDescComar              AS String
   	WSDATA cUF                     AS String
   	WSDATA cCodLoc2N               AS String
   	WSDATA cDescLoc2N              AS String
   	WSDATA cCodLoc3N               AS String
   	WSDATA cDescLoc3N              AS String
   	WSDATA Usuario                 AS String

 // ____________________________________________________________________________
 //   Métodos
 // ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
	WSMETHOD MTMascaras    DESCRIPTION "Método para obter as máscaras disponiveis com suas informações."
	WSMETHOD MTComarcas    DESCRIPTION "Metodo para obter as comarcas disponíveis com suas informações."
	WSMETHOD MTLoc2N       DESCRIPTION "Método para obter as localizações de 2º nível disponiveis com suas informações."
	WSMETHOD MTLoc3N       DESCRIPTION "Metodo para obter as localizações de 3º nível disponíveis com suas informações."
	WSMETHOD MTComLoc2Loc3 DESCRIPTION "Metodo para obter as comarcas, localizações de 2º nível e localizações de 3º nível disponíveis com suas informações."
	WSMETHOD MTAllComarcas DESCRIPTION "Metodo para obter as comarcas disponíveis com suas informações."

EndWsService

// ____________________________________________________________________________
/*
{Protheus.doc} MTMascaras
Método para obter as máscaras disponiveis com suas informações.

@class   WSComarca
@param   
@author  Jorge Luis Branco Martins Junior
@version 1.0
@since   29/07/2016
@return  Lista de máscaras

*/
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯

WSMETHOD       MTMascaras ;
    WSRECEIVE  Usuario ;
    WSSEND     Mascaras ;
    WSSERVICE  WSComarca
    
Local lRetorno := .T.

self:Mascaras:Dados := {}

	DbSelectArea("O00")
	O00->(DbGoTop())
	While O00->(!Eof())
		AAdd(self:Mascaras:Dados, WSClassNew("StruDadosMascara"))

		aTail(self:Mascaras:Dados):Mascara    := O00->O00_MASCAR
		aTail(self:Mascaras:Dados):CodComarca := O00->O00_CCOMAR
		aTail(self:Mascaras:Dados):DesComarca := O00->O00_DCOMAR
		aTail(self:Mascaras:Dados):CodLoc2N   := O00->O00_CLOC2N
		aTail(self:Mascaras:Dados):DesLoc2N   := O00->O00_DLOC2N
		aTail(self:Mascaras:Dados):CodLoc3N   := O00->O00_CLOC3N
		aTail(self:Mascaras:Dados):DesLoc3N   := O00->O00_DLOC3N
		aTail(self:Mascaras:Dados):UF         := O00->O00_UF
	
		O00->(DbSkip())
	End
	
	JAZ05SetLog(AllTrim(self:Usuario),"MTMascaras") // Grava no log de serviços

Return(lRetorno)

// ____________________________________________________________________________
/*
{Protheus.doc} MTComarcas
Método para obter as comarcas disponiveis com suas informações.

@class   WSComarca
@param   
@author  Jorge Luis Branco Martins Junior
@version 1.0
@since   29/07/2016
@return  Lista de comarcas

*/
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯

WSMETHOD       MTComarcas ;
    WSRECEIVE  cCod, cDesc, cUF ;
    WSSEND     Comarcas ;
    WSSERVICE  WSComarca

Local aArea    := GetArea()
Local cSQL     := ""
Local lRetorno := .T.
Local cNQ6Sql

Default cCod   := ""
Default cDesc  := ""
Default cUF    := ""

cDesc := AllTrim( StrTran( Lower( JurLmpCpo(cDesc) ), "#", " ") )

cSQL := " SELECT NQ6.NQ6_COD, NQ6.NQ6_DESC, NQ6.NQ6_UF "
cSQL +=  " FROM " + RetSqlName("NQ6") + " NQ6 "
cSQL += "  WHERE NQ6.D_E_L_E_T_ = ' ' "
cSQL +=    " AND NQ6.NQ6_FILIAL = '" + xFilial("NQ6") + "' "

If !Empty(cCod)
	cSQL += "    AND NQ6.NQ6_COD = '" + cCod + "' "
endif

If !Empty(cDesc)
	cSQL += " AND " + JurFormat("NQ6_DESC", .T./*lAcentua*/, .T./*lPontua*/) + " = '" + cDesc + "' "
endif

If !Empty(cUF)
	cSQL += " AND NQ6.NQ6_UF = '" + cUF + "' "
endif

cSQL += "  ORDER BY NQ6.NQ6_COD "

cNQ6Sql := GetNextAlias()
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL),cNQ6Sql,.T.,.T.)

While (cNQ6Sql)->(!Eof())
	AAdd(self:Comarcas:Dados, WSClassNew("StruDadosComarca"))

	aTail(self:Comarcas:Dados):Codigo    := Alltrim((cNQ6Sql)->NQ6_COD)
	aTail(self:Comarcas:Dados):Descricao := Alltrim((cNQ6Sql)->NQ6_DESC)
	aTail(self:Comarcas:Dados):UF        := Alltrim((cNQ6Sql)->NQ6_UF)
	
	(cNQ6Sql)->(dbSkip())
End

(cNQ6Sql)->(dbCloseArea())

RestArea( aArea )

Return(lRetorno)

// ____________________________________________________________________________
/*
{Protheus.doc} MTLoc2N
Método para obter as localizações de 2º nível disponiveis com suas informações.

@class   WSComarca
@param   
@author  Jorge Luis Branco Martins Junior
@version 1.0
@since   29/07/2016
@return  Lista de localizações de 2º nível

*/
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯

WSMETHOD       MTLoc2N ;
    WSRECEIVE  cCod, cDesc, cComar ;
    WSSEND     Loc2N ;
    WSSERVICE  WSComarca

Local aArea    := GetArea()
Local cSQL     := ""
Local lRetorno := .T.
Local cNQCSql

Default cCod   := ""
Default cDesc  := ""
Default cComar := ""

cDesc  := AllTrim( StrTran( Lower( JurLmpCpo(cDesc)  ), "#", " ") )

cSQL := " SELECT NQC.NQC_COD, NQC.NQC_DESC, NQC.NQC_CCOMAR, NQC.NQC_ENDERE "
cSQL += "   FROM " + RetSqlName("NQC") + " NQC "
cSQL += "  WHERE NQC.D_E_L_E_T_ = ' ' "
cSQL += "    AND NQC.NQC_FILIAL = '" + xFilial("NQC") + "' "

If !Empty(cCod)
	cSQL += "    AND NQC.NQC_COD = '" + cCod + "' "
endif

If !Empty(cDesc)
	cSQL += " AND " + JurFormat("NQC_DESC", .T./*lAcentua*/, .T./*lPontua*/) + " = '" + cDesc + "' "
endif

If !Empty(cComar)
	cSQL += " AND NQC.NQC_CCOMAR = '" + cComar + "' "
endif

cSQL += "  ORDER BY NQC.NQC_COD "

cNQCSql := GetNextAlias()
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL),cNQCSql,.T.,.T.)

While (cNQCSql)->(!Eof())

	AAdd(self:Loc2N:Dados, WSClassNew("StruDadosLoc2N"))

	aTail(self:Loc2N:Dados):Codigo     := Alltrim((cNQCSql)->NQC_COD)
	aTail(self:Loc2N:Dados):Descricao  := Alltrim((cNQCSql)->NQC_DESC)
	aTail(self:Loc2N:Dados):CodComarca := Alltrim((cNQCSql)->NQC_CCOMAR)
	aTail(self:Loc2N:Dados):Endereco   := Alltrim((cNQCSql)->NQC_ENDERE)

	(cNQCSql)->(dbSkip())
End

(cNQCSql)->(dbCloseArea())

RestArea( aArea )

Return(lRetorno)

// ____________________________________________________________________________
/*
{Protheus.doc} MTLoc3N
Metodo para obter as localizações de 3º nível disponíveis com suas informações.

@class   WSComarca
@param   
@author  Jorge Luis Branco Martins Junior
@version 1.0
@since   29/07/2016
@return  Lista de localizações de 3º nível

*/
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯

WSMETHOD       MTLoc3N ;
    WSRECEIVE  cCod, cDesc, cLoc2N ;
    WSSEND     Loc3N ;
    WSSERVICE  WSComarca

Local aArea    := GetArea()
Local cSQL     := ""
Local lRetorno := .T.
Local cNQESql

Default cCod   := ""
Default cDesc  := ""
Default cLoc2N := ""

cDesc  := AllTrim( StrTran( Lower( JurLmpCpo(cDesc)  ), "#", " ") )

cSQL := " SELECT NQE.NQE_COD, NQE.NQE_DESC, NQE.NQE_CLOC2N "
cSQL += "   FROM " + RetSqlName("NQE") + " NQE "
cSQL += "  WHERE NQE.D_E_L_E_T_ = ' ' "
cSQL += "    AND NQE.NQE_FILIAL = '" + xFilial("NQE") + "' "

If !Empty(cCod)
	cSQL += "    AND NQE.NQE_COD = '" + cCod + "' "
endif

If !Empty(cDesc)
	cSQL += " AND " + JurFormat("NQE_DESC", .T./*lAcentua*/, .T./*lPontua*/) + " = '" + cDesc + "' "
endif

If !Empty(cLoc2N)
	cSQL += "    AND NQE.NQE_CLOC2N = '" + cLoc2N + "' "
endif

cSQL += "  ORDER BY NQE.NQE_COD "

cNQESql := GetNextAlias()
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL),cNQESql,.T.,.T.)

While (cNQESql)->(!Eof())
	
	AAdd(self:Loc3N:Dados, WSClassNew("StruDadosLoc3N"))

	aTail(self:Loc3N:Dados):Codigo    := Alltrim((cNQESql)->NQE_COD)
	aTail(self:Loc3N:Dados):Descricao := Alltrim((cNQESql)->NQE_DESC)
	aTail(self:Loc3N:Dados):CodLoc2N  := Alltrim((cNQESql)->NQE_CLOC2N)

	(cNQESql)->(dbSkip())
End

(cNQESql)->(dbCloseArea())

RestArea( aArea )

Return(lRetorno)

// ____________________________________________________________________________
/*
{Protheus.doc} MTComLoc2Loc3
Metodo para obter as comarcas, localizações de 2º nível e localizações de 3º 
nível disponíveis com suas informações.

@class   WSComarca
@param   
@author  Jorge Luis Branco Martins Junior
@version 1.0
@since   29/07/2016
@return  Lista de localizações de 3º nível

*/
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯

WSMETHOD       MTComLoc2Loc3 ;
    WSRECEIVE  cCodComar, cDescComar, cUF, cCodLoc2N, cDescLoc2N, cCodLoc3N, cDescLoc3N ;
    WSSEND     ComLoc2Loc3 ;
    WSSERVICE  WSComarca

Local aArea := GetArea()
Local cSQL := ""
Local lRetorno := .T.
Local cQrySql

Default cCodComar  := ""
Default cDescComar := ""
Default cUF        := ""
Default cCodLoc2N  := ""
Default cDescLoc2N := ""
Default cCodLoc3N  := ""
Default cDescLoc3N := ""

cDescComar  := AllTrim( StrTran( Lower( JurLmpCpo(cDescComar) ), "#", " ") )
cUF         := AllTrim( StrTran( Lower( JurLmpCpo(cUF)        ), "#", " ") )
cDescLoc2N  := AllTrim( StrTran( Lower( JurLmpCpo(cDescLoc2N) ), "#", " ") )
cDescLoc3N  := AllTrim( StrTran( Lower( JurLmpCpo(cDescLoc3N) ), "#", " ") )

cSQL := " SELECT NQ6.NQ6_COD, NQ6.NQ6_DESC, NQ6.NQ6_UF, NQC.NQC_COD, NQC.NQC_DESC, ISNULL(NQE.NQE_COD,'') NQE_COD, ISNULL(NQE.NQE_DESC,'') NQE_DESC "
cSQL +=   " FROM " + RetSqlName("NQ6") + " NQ6 "
cSQL += " LEFT JOIN " + RetSqlName("NQC") + " NQC ON ( "
cSQL +=   " NQ6.NQ6_FILIAL = NQC.NQC_FILIAL AND "
cSQL +=   " NQ6.NQ6_COD = NQC.NQC_CCOMAR AND "
cSQL +=   " NQ6.D_E_L_E_T_ = NQC.D_E_L_E_T_ ) "
	
cSQL += " LEFT JOIN " + RetSqlName("NQE") + " NQE ON ( "
cSQL +=   " NQE.NQE_FILIAL = NQC.NQC_FILIAL AND "
cSQL +=   " NQE.NQE_CLOC2N = NQC.NQC_COD AND "
cSQL +=   " NQE.D_E_L_E_T_ = NQC.D_E_L_E_T_ ) "
	
cSQL += " WHERE NQ6.D_E_L_E_T_ = ' ' "
cSQL +=   " AND NQ6.NQ6_FILIAL = '" + xFilial("NQ6") + "' "

If !Empty(cCodComar)
	cSQL +=   " AND NQ6.NQ6_COD = '"+cCodComar+"' "
EndIf
If !Empty(cDescComar)
	cSQL +=   " AND " + JurFormat("NQ6_DESC", .T./*lAcentua*/, .T./*lPontua*/) + " = '" + cDescComar + "' "
EndIf
If !Empty(cUF)
	cSQL +=   " AND " + JurFormat("NQ6_UF", .T./*lAcentua*/, .T./*lPontua*/) + " = '" + cUF + "' "
EndIf
If !Empty(cCodLoc2N)
	cSQL +=   " AND NQC.NQC_COD = '"+cCodLoc2N+"' "
EndIf
If !Empty(cDescLoc2N) 
	cSQL +=   " AND " + JurFormat("NQC_DESC", .T./*lAcentua*/, .T./*lPontua*/) + " = '" + cDescLoc2N + "' "
EndIf
If !Empty(cCodLoc3N)
	cSQL +=   " AND NQE.NQE_COD = '"+cCodLoc3N+"' "
EndIf
If !Empty(cDescLoc3N) 
	cSQL +=   " AND " + JurFormat("NQE_DESC", .T./*lAcentua*/, .T./*lPontua*/) + " = '" + cDescLoc3N + "' "
EndIf

cQrySql := GetNextAlias()
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL),cQrySql,.T.,.T.)

While (cQrySql)->(!Eof())
	AAdd(self:ComLoc2Loc3:Dados, WSClassNew("StruDadosComLoc2Loc3"))

	aTail(self:ComLoc2Loc3:Dados):CodComarca  := Alltrim((cQrySql)->NQ6_COD)
	aTail(self:ComLoc2Loc3:Dados):DescComarca := Alltrim((cQrySql)->NQ6_DESC)
	aTail(self:ComLoc2Loc3:Dados):UF          := Alltrim((cQrySql)->NQ6_UF)
	aTail(self:ComLoc2Loc3:Dados):CodLoc2N    := Alltrim((cQrySql)->NQC_COD)
	aTail(self:ComLoc2Loc3:Dados):DescLoc2N   := Alltrim((cQrySql)->NQC_DESC)
	aTail(self:ComLoc2Loc3:Dados):CodLoc3N    := Alltrim((cQrySql)->NQE_COD)
	aTail(self:ComLoc2Loc3:Dados):DescLoc3N   := Alltrim((cQrySql)->NQE_DESC)

	(cQrySql)->(dbSkip())
End

(cQrySql)->(dbCloseArea())

RestArea( aArea )

Return(lRetorno)

// ____________________________________________________________________________
/*
{Protheus.doc} MTAllComarcas
Método para obter as comarcas disponiveis com suas informações.

@class   WSComarca
@param   
@author  Jorge Luis Branco Martins Junior
@version 1.0
@since   29/07/2016
@return  Lista de comarcas

*/
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯

WSMETHOD       MTAllComarcas ;
    WSRECEIVE  Usuario ;
    WSSEND     AllComarcas ;
    WSSERVICE  WSComarca

Local aArea    := GetArea()
Local cSQL     := ""
Local lRetorno := .T.
Local cNQ6Sql
Local cCodComar := ""
Local cCodLoc2N := ""
Local cCodLoc3N := ""

cSQL := " SELECT NQ6.NQ6_COD, NQ6.NQ6_DESC, NQ6.NQ6_UF, NQC.NQC_COD, NQC.NQC_DESC, NQC.NQC_ENDERE, ISNULL(NQE.NQE_COD,'') NQE_COD, ISNULL(NQE.NQE_DESC,'') NQE_DESC "
cSQL +=   " FROM " + RetSqlName("NQ6") + " NQ6 "
cSQL += " LEFT JOIN " + RetSqlName("NQC") + " NQC ON ( "
cSQL +=   " NQ6.NQ6_FILIAL = NQC.NQC_FILIAL AND "
cSQL +=   " NQ6.NQ6_COD = NQC.NQC_CCOMAR AND "
cSQL +=   " NQ6.D_E_L_E_T_ = NQC.D_E_L_E_T_ ) "
	
cSQL += " LEFT JOIN " + RetSqlName("NQE") + " NQE ON ( "
cSQL +=   " NQE.NQE_FILIAL = NQC.NQC_FILIAL AND "
cSQL +=   " NQE.NQE_CLOC2N = NQC.NQC_COD AND "
cSQL +=   " NQE.D_E_L_E_T_ = NQC.D_E_L_E_T_ ) "

cSQL += " WHERE NQ6.D_E_L_E_T_ = ' ' "
cSQL +=   " AND NQ6.NQ6_FILIAL = '" + xFilial("NQ6") + "' "

cSQL += "  ORDER BY NQ6.NQ6_COD, NQC.NQC_COD, NQE.NQE_COD "

cNQ6Sql := GetNextAlias()
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL),cNQ6Sql,.T.,.T.)

self:AllComarcas := {}

While (cNQ6Sql)->(!Eof())
	
	If cCodComar <> Alltrim((cNQ6Sql)->NQ6_COD) .and. Alltrim((cNQ6Sql)->NQ6_COD) <> cCodComar
	
		cCodComar := Alltrim((cNQ6Sql)->NQ6_COD)

		AAdd(self:AllComarcas, WSClassNew("StruDadosComarca"))
	
		aTail(self:AllComarcas):Codigo    := cCodComar
		aTail(self:AllComarcas):Descricao := Alltrim((cNQ6Sql)->NQ6_DESC)
		aTail(self:AllComarcas):UF        := Alltrim((cNQ6Sql)->NQ6_UF)
		aTail(self:AllComarcas):DadosLoc2N := {}
	EndIf
	
	If !Empty(Alltrim((cNQ6Sql)->NQC_COD)) .And. cCodLoc2N <> Alltrim((cNQ6Sql)->NQC_COD) .and. Alltrim((cNQ6Sql)->NQC_COD) <> cCodLoc2N
	
		cCodLoc2N := Alltrim((cNQ6Sql)->NQC_COD)

		AAdd(aTail(self:AllComarcas):DadosLoc2N, WSClassNew("StruDadosLoc2N"))
		
		aTail(aTail(self:AllComarcas):DadosLoc2N):Codigo    := Alltrim((cNQ6Sql)->NQC_COD)
		aTail(aTail(self:AllComarcas):DadosLoc2N):Descricao := Alltrim((cNQ6Sql)->NQC_DESC)
		aTail(aTail(self:AllComarcas):DadosLoc2N):Endereco  := Alltrim((cNQ6Sql)->NQC_ENDERE)
		aTail(aTail(self:AllComarcas):DadosLoc2N):DadosLoc3N := {}

	EndIf
			
	If !Empty(Alltrim((cNQ6Sql)->NQE_COD)) .And. cCodLoc3N <> Alltrim((cNQ6Sql)->NQE_COD) .and. Alltrim((cNQ6Sql)->NQE_COD) <> cCodLoc3N

		cCodLoc3N := Alltrim((cNQ6Sql)->NQE_COD)
		
		AAdd(aTail(aTail(self:AllComarcas):DadosLoc2N):DadosLoc3N, WSClassNew("StruDadosLoc3N"))

		aTail(aTail(aTail(self:AllComarcas):DadosLoc2N):DadosLoc3N):Codigo    := Alltrim((cNQ6Sql)->NQE_COD)
		aTail(aTail(aTail(self:AllComarcas):DadosLoc2N):DadosLoc3N):Descricao := Alltrim((cNQ6Sql)->NQE_DESC)

	EndIf
	
	(cNQ6Sql)->(dbSkip())
	
End

(cNQ6Sql)->(dbCloseArea())

JAZ05SetLog(AllTrim(self:Usuario),"MTAllComarcas") // Grava no log de serviços

RestArea( aArea )

Return(lRetorno)