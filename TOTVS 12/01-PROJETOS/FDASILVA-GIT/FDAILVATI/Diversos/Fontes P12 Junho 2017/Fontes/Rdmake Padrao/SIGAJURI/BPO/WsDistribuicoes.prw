#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

User Function _LCSPHTO ; Return  // "dummy" function - Internal Use 

// _______________________________________________________________________________________
//  Definicao da estrutura para acesso
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯  
	WSStruct StruAcessoDis
		WSData NomeRelacional	As String
		WSData CodEscritorio	As String
		WSData Url				As String
		WSData Token			As String
		WSData Agrupador		As String     
	EndWSStruct
	

//-------------------------------------------------------------------
/*/{Protheus.doc} WSDistribuicoes
Serviço para acesso ao recebimento de distribuições do Jurídico

@author  Rafael Tenorio da Costa
@since 	 05/10/16
@version 1.0
/*/
//-------------------------------------------------------------------
WsService WSDistribuicoes Description "Serviço para acesso ao recebimento de distribuições do Jurídico"

 // ____________________________________________________________________________
 //   Propriedades de Entrada e Saída
 // ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
   	WSDATA Acesso                  AS Array OF StruAcessoDis
   	WSDATA Usuario                 AS String
   	WSDATA Senha                   AS String
   	WSDATA Retorno                 AS String

 // ____________________________________________________________________________
 //   Métodos
 // ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
	WSMETHOD MTDistribuicoes     DESCRIPTION "Método para obter os dados de acesso as distribuições"

EndWsService

// ____________________________________________________________________________
/*
{Protheus.doc} MTDistribuicoes
Método para obter os dados de acesso aos andamentos.

@param   Usuário e senha
@return  Acesso - Dados de acesso
@author  Rafael Tenorio da Costa
@version 1.0
@since   05/10/2016
*/   
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
WSMETHOD       MTDistribuicoes ;
    WSRECEIVE  Usuario, Senha ;
    WSSEND     Acesso ;
    WSSERVICE  WSDistribuicoes
    
	Local lRetorno 	:= .T.
	
	self:Acesso 	:= {}
	
	DbSelectArea('Z01')
	Z01->( DbSetOrder(1) ) //Z01_FILIAL+Z01_LOGIN
	
	If !( Z01->( DbSeek(xFilial('Z01') + AllTrim(self:Usuario)) ) ) .Or. len(AllTrim(Z01->Z01_LOGIN)) != len(AllTrim(self:Usuario)) 
		SetSoapFault("MTDistribuicoes","Usuário de Login indicado no parâmetro MV_JINDUSR não existe!")
		lRetorno := .F.
	ElseIf AllTrim(Z01->Z01_SENHA) != AllTrim(self:Senha) .Or. len(AllTrim(Z01->Z01_SENHA)) != len(AllTrim(self:Senha))
		SetSoapFault("MTDistribuicoes","Senha de Login indicado no parâmetro MV_JINDPSW não existe!")
		lRetorno := .F.
	ElseIf Z01->Z01_ATIVO <> "1"	
		SetSoapFault("MTDistribuicoes","Usuário inativo. Favor entrar em contato com o suporte TOTVS.")
		lRetorno := .F.
	Else
		DbSelectArea("Z09")
		If !( Z09->( DbSeek(xFilial('Z09') + Z01->Z01_LOGIN) ) ) 
			SetSoapFault("MTDistribuicoes","Serviço não habilitado. Favor entrar em contato com o suporte TOTVS.")
			lRetorno := .F.
		ElseIf Z09->Z09_ATIVO <> "1"
			SetSoapFault("MTDistribuicoes","Serviço não habilitado. Favor entrar em contato com o suporte TOTVS.")
			lRetorno := .F.
		Else
			While Z09->(!Eof())
				if Z09->Z09_ATIVO=='1'
					AAdd(self:Acesso, WSClassNew("StruAcessoDis"))
					
					aTail(self:Acesso):Token		  := AllTrim(Z09->Z09_LOGVIS)
					aTail(self:Acesso):CodEscritorio  := AllTrim(Z09->Z09_CODESC)
					aTail(self:Acesso):Url			  := AllTrim( GetMv("MV_ZURVIDI",.F.,"http://acessows.brasilia.me:9090/WebServiceDistribuicao/WebServiceSolucionare.asmx?WSDL") )
					aTail(self:Acesso):NomeRelacional := AllTrim(Z09->Z09_NOMER)
					aTail(self:Acesso):Agrupador	  := AllTrim(Z09->Z09_AGRUPA)
				Endif
			
				Z09->(DbSkip())
			End
			
			JAZ10SetLog(AllTrim(self:Usuario),"MTDistribuicoes") //grava no log o acesso
		Endif
	
	EndIf

Return lRetorno