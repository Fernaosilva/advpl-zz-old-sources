#INCLUDE "Protheus.ch"
#INCLUDE "APWEBSRV.CH"

User Function _ZZXNZ1 ; Return  // "dummy" function - Internal Use 

/*/
________________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+--------------------------------------------------------------------------+¦¦
¦¦¦Funcao    ¦ WSAndamentos ¦ Autor ¦ Jorge Luis B M Junior ¦ Data ¦ 08/abr/16  ¦¦¦
¦¦+----------+---------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦ Métodos WS do Jurídico para atualização de índices.           ¦¦¦
¦¦+----------+---------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ Exclusivo TOTVS S/A.                                          ¦¦¦
¦¦+----------+---------------------------------------------------------------¦¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
/*/

// _______________________________________________________________________________________
//  Definicao da estrutura para acesso
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯  
	WSStruct StruAcessoPub
		WSData Url			 	As String
		WSData NomeRelacional	As String  
		WSData Token			As String
		WSData CodGrupo		 	As String
		WSData Agrupador	 	As String
	EndWSStruct
	

//-------------------------------------------------------------------
/*/{Protheus.doc} WSPublicacoes
Métodos WS do Jurídico para atualização de índices

@author André Spirigoni Pinto
@since 26/07/16
@version 1.0
@return 

/*/
//-------------------------------------------------------------------
WsService WSPublicacoes Description "Serviço para métodos do WS do Jurídico para atualização automática de andamentos"

 // ____________________________________________________________________________
 //   Propriedades de Entrada e Saída
 // ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
   	WSDATA Acesso                  AS Array OF StruAcessoPub
   	WSDATA Usuario                 AS String
   	WSDATA Senha                   AS String
   	WSDATA Retorno                 AS String

 // ____________________________________________________________________________
 //   Métodos
 // ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
	WSMETHOD MTPublicacoes     DESCRIPTION "Método para obter os dados de acesso as publicações"

EndWsService

// ____________________________________________________________________________
/*
{Protheus.doc} MTPublicacoes
Método para obter os dados de acesso aos andamentos.

@class   WSFluigJuridico
@param   Usuário e senha
@author  André Spirigoni Pinto
@version 1.0
@since   26/07/2016
@return  Dados de acesso

*/   
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
WSMETHOD       MTPublicacoes ;
    WSRECEIVE  Usuario, Senha ;
    WSSEND     Acesso ;
    WSSERVICE  WSPublicacoes
    
Local lRetorno := .T.

self:Acesso := {}

DbSelectArea('Z01')
Z01->( DbSetOrder(1) ) //Z01_FILIAL+Z01_LOGIN

If !( Z01->( DbSeek(xFilial('Z01') + AllTrim(self:Usuario)) ) ) .Or. len(AllTrim(Z01->Z01_LOGIN)) != len(AllTrim(self:Usuario)) 
	SetSoapFault("MTPublicacoes","Usuário de Login indicado no parâmetro MV_JINDUSR não existe!")
	lRetorno := .F.
ElseIf AllTrim(Z01->Z01_SENHA) != AllTrim(self:Senha) .Or. len(AllTrim(Z01->Z01_SENHA)) != len(AllTrim(self:Senha)) .Or. Z01->Z01_ATIVO <> "1"
	SetSoapFault("MTPublicacoes","Usuário de Login indicado no parâmetro MV_JINDUSR não existe!")
	lRetorno := .F.
Else
	DbSelectArea("Z06")
	If !( Z06->( DbSeek(xFilial('Z06') + Z01->Z01_LOGIN) ) ) 
		SetSoapFault("MTPublicacoes","Serviço não habilitado. Favor entrar em contato como suporte TOTVS.")
		lRetorno := .F.
	ElseIf Z06->Z06_ATIVO <> "1"
		SetSoapFault("MTPublicacoes","Serviço não habilitado. Favor entrar em contato como suporte TOTVS.")
		lRetorno := .F.
	Else
		While Z06->(!Eof())
			if Z06->Z06_ATIVO=='1' .AND. Z06->Z06_LOGIN == Z01->Z01_LOGIN  
				AAdd(self:Acesso, WSClassNew("StruAcessoPub"))
				
				aTail(self:Acesso):NomeRelacional 	:= Z06->Z06_NOMER
				aTail(self:Acesso):Token 			:= Z06->Z06_TOKEN
				aTail(self:Acesso):CodGrupo		 	:= Z06->Z06_CGRUP
				aTail(self:Acesso):Agrupador	 	:= Z06->Z06_AGRUPA
				aTail(self:Acesso):Url				:= GetMv("MV_ZURVIST",.F.,"http://acessows.brasilia.me:9090")
			Endif
		
			Z06->(DbSkip())
		End
		
		JAZ07SetLog(AllTrim(self:Usuario),"MTPublicacoes") //grava no log o acesso
		
	Endif

EndIf	

Return(lRetorno)