#INCLUDE "Protheus.ch"
#INCLUDE "APWEBSRV.CH"

User Function _ZZZZZZ ; Return  // "dummy" function - Internal Use 

/*/
________________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+--------------------------------------------------------------------------+¦¦
¦¦¦Funcao    ¦ WSIndices ¦ Autor ¦ Jorge Luis B M Junior ¦ Data ¦ 08/abr/16  ¦¦¦
¦¦+----------+---------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦ Métodos WS do Jurídico para atualização de índices.           ¦¦¦
¦¦+----------+---------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ Exclusivo TOTVS S/A.                                          ¦¦¦
¦¦+----------+---------------------------------------------------------------¦¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
/*/

// _______________________________________________________________________________________
//  Definicao da estrutura para lista de índices
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
	WSStruct StruIndice
		WsData Dados  As Array of StruDadosIndice
	EndWSStruct
// _______________________________________________________________________________________
//  Definicao da estrutura para índices
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯  
	WSStruct StruDadosIndice
		WSData Codigo        As String  //Cliente+Loja
		WSData Descricao     As String
		WSData Tipo          As String
		WSData AtualizaTab   As String
	EndWSStruct
// _______________________________________________________________________________________
//  Definicao da estrutura para lista de valores de índices
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
	WSStruct StruValIndice
		WsData  Dados  As Array of StruDadosValIndice
	EndWSStruct
// _______________________________________________________________________________________
//  Definicao da estrutura para valores dos índices
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯  
	WSStruct StruDadosValIndice
		WSData Codigo        As String  //Cliente+Loja
		WSData Descricao     As String  
		WSData Data          As String
		WSData Valor         As String
	EndWSStruct

// _______________________________________________________________________________________
//	  Definicao da estrutura para cliente
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯  
	WSStruct StruCliente
		WSData Codigo        As String
		WSData Login         As String
		WSData Senha         As String
		WSData CodCliente    As String
		WSData RazaoSocial   As String
		WSData Ativo         As String
	EndWSStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} WSIndices
Métodos WS do Jurídico para atualização de índices

@author Jorge Luis Branco Martins Junior
@since 08/04/16
@version 1.0
@return 
@sample

/*/
//-------------------------------------------------------------------
WsService WSIndices Description "Serviço para métodos do WS do Jurídico para atualização automática de índices"

 // ____________________________________________________________________________
 //   Propriedades de Entrada e Saída
 // ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
   	WSDATA Indices                 AS StruIndice
   	WSDATA ValIndices              AS StruValIndice
   	WSDATA Usuario                 AS String
   	WSDATA Senha                   AS String
   	WSDATA CodIndice               AS String
   	WSDATA DesIndice               AS String

 // ____________________________________________________________________________
 //   Métodos
 // ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
	WSMETHOD MTIndices     DESCRIPTION "Método para obter a lista com os índices disponiveis"
	WSMETHOD MTValIndices  DESCRIPTION "Metodo para obter os índices disponíveis com suas informações."

EndWsService

// ____________________________________________________________________________
/*
{Protheus.doc} MTStatusFollowUp
Metodo para obter o status do Follow-UP.

@class   WSFluigJuridico
@param   FollowUp Codigo Follow-up.
@author  Antonio Carlos Ferreira
@version 1.0
@since   12/06/2015
@return  Status Status do Follow-up.
@sample                               
        ...
		oObj:FollowUp	:= cCodigo
		
		If  !( oObj:MTStatusFollowUp() )
			...
		EndIf	
		cStatus := oObj:MTStatusFollowUpResult
*/   
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯

WSMETHOD       MTIndices ;
    WSRECEIVE  Usuario, Senha ;
    WSSEND     Indices ;
    WSSERVICE  WSIndices
    
Local lRetorno := .T.

self:Indices:Dados := {}

DbSelectArea('Z01')
Z01->( DbSetOrder(1) ) //Z01_FILIAL+Z01_LOGIN
//Z01->( dbGoTop())

If !( Z01->( DbSeek(xFilial('Z01') + AllTrim(self:Usuario)) ) ) .Or. len(AllTrim(Z01->Z01_LOGIN)) != len(AllTrim(self:Usuario))
	SetSoapFault("MTIndices","Usuário de Login indicado no parâmetro MV_JINDUSR não existe!")
	lRetorno := .F.
ElseIf AllTrim(Z01->Z01_SENHA) != AllTrim(self:Senha) .Or. len(AllTrim(Z01->Z01_SENHA)) != len(AllTrim(self:Senha)) .Or. Z01->Z01_ATIVO <> "1"
	SetSoapFault("MTIndices","Usuário de Login indicado no parâmetro MV_JINDUSR não existe!")
	lRetorno := .F.
Else
	DbSelectArea("NW5")
	NW5->(DbGoTop())
	While NW5->(!Eof())
		AAdd(self:Indices:Dados, WSClassNew("StruDadosIndice"))

		aTail(self:Indices:Dados):Codigo      := NW5->NW5_COD
		aTail(self:Indices:Dados):Descricao   := NW5->NW5_DESC
		aTail(self:Indices:Dados):Tipo        := NW5->NW5_TIPO
		aTail(self:Indices:Dados):AtualizaTab := NW5->NW5_ATUTAB
	
		NW5->(DbSkip())
	End

EndIf	

Return(lRetorno)

// ____________________________________________________________________________
/*
{Protheus.doc} MTAssuntosJuridicos
Metodo para obter os Assuntos Juridicos.

@class   WSFluigJuridico
@param   TiposAssuntosJuridicos Lista de Tipos de Assuntos Juridicos.
@author  Antonio Carlos Ferreira
@version 1.0
@since   12/06/2015
@return  Status Status do Follow-up.
@sample                               
        ...
		If  !( oObj:MTAssuntosJuridicos() )
			...
		EndIf	
		aAssuntos := oObj:MTAssuntosJuridicosResult
*/   
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯

WSMETHOD        MTValIndices ;
    WSRECEIVE   Usuario, Senha, CodIndice, DesIndice ;
    WSSEND      ValIndices ;
    WSSERVICE   WSIndices
    
Local lRetorno := .T.
Local cIndice  := ""
Local aIndice  := {}
Local aValores := {}

self:ValIndices:Dados := {}

IF Empty(self:Usuario) .Or. Empty(Senha) .Or. Empty(CodIndice)
	SetSoapFault("MTValIndices","Parâmetros obrigatórios não informados!")
	lRetorno := .F.
Endif

if lRetorno
	DbSelectArea('Z01')
	Z01->( DbSetOrder(1) ) //Z01_FILIAL+Z01_LOGIN
	Z01->( dbGoTop())
	
	If !( Z01->( DbSeek(xFilial('Z01') + AllTrim(self:Usuario)) ) ) .Or. len(AllTrim(Z01->Z01_LOGIN)) != len(AllTrim(self:Usuario))
		SetSoapFault("MTValIndices","Usuário não encontrado!") //"Usuário não encontrado!"
		lRetorno := .F.
	ElseIf AllTrim(Z01->Z01_SENHA) != AllTrim(self:Senha) .Or. len(AllTrim(Z01->Z01_SENHA)) != len(AllTrim(self:Senha)) .Or. Z01->Z01_ATIVO <> "1"
		SetSoapFault("MTValIndices","Usuário não encontrado!") //""Usuário não encontrado!""
		lRetorno := .F.
	Else
		DbSelectArea("NW6")
		NW6->(dbSetOrder(2))
		NW6->( dbGoTop())
	
		If NW6->(dbSeek(xFilial("NW6") + AllTrim(self:CodIndice)))
			DbSelectArea("NW5")
			cIndice := JurGetDados("NW5", 1, xFilial("NW5") + self:CodIndice, "NW5_DESC")
			if AllTrim(cIndice) != AllTrim(self:DesIndice)
				SetSoapFault("MTValIndices",I18N("Índice #1 / #2 desconhecido!",{self:CodIndice,self:DesIndice})) //"ìndice #1 desconhecido!"
				lRetorno := .F.
			Else
				While NW6->(!Eof())
				If NW6->NW6_CINDIC == AllTrim(self:CodIndice)
					AAdd(self:ValIndices:Dados, WSClassNew("StruDadosValIndice"))
		
					aTail(self:ValIndices:Dados):Codigo    := self:CodIndice
					aTail(self:ValIndices:Dados):Descricao := cIndice
					aTail(self:ValIndices:Dados):Data      := DTOS(NW6->NW6_DTINDI)
					aTail(self:ValIndices:Dados):Valor     := cValToChar(NW6->NW6_PVALOR)
				EndIf
				NW6->(DbSkip())
			End
			
			JAZ02SetLog(self:Usuario, Time(), self:CodIndice)
			
			Endif
		Else
			SetSoapFault("MTValIndices",I18N("Índice #1 desconhecido!",{self:CodIndice})) //"ìndice #1 desconhecido!"
			lRetorno := .F.
		EndIf
	EndIf

Endif	

Return(lRetorno)