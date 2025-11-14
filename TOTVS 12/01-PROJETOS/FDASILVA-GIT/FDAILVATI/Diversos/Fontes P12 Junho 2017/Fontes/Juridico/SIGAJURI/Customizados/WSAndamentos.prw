#INCLUDE "Protheus.ch"
#INCLUDE "APWEBSRV.CH"

User Function _ZZZNZ1 ; Return  // "dummy" function - Internal Use 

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
	WSStruct StruAcesso
		WSData NomeRelacional	As String  
		WSData Token			As String
		WSData CodEscritorio 	As String
	EndWSStruct
	

//-------------------------------------------------------------------
/*/{Protheus.doc} WSAndamentos
Métodos WS do Jurídico para atualização de índices

@author André Spirigoni Pinto
@since 26/07/16
@version 1.0
@return 

/*/
//-------------------------------------------------------------------
WsService WSAndamentos Description "Serviço para métodos do WS do Jurídico para atualização automática de andamentos"

 // ____________________________________________________________________________
 //   Propriedades de Entrada e Saída
 // ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
   	WSDATA Acesso                  AS StruAcesso
   	WSDATA Usuario                 AS String
   	WSDATA Senha                   AS String
   	WSDATA Processo	               AS String
   	WSDATA Retorno                 AS String

 // ____________________________________________________________________________
 //   Métodos
 // ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
	WSMETHOD MTAndamentos     DESCRIPTION "Método para obter os dados de acesso aos andamentos"
	WSMETHOD MTRecusados      DESCRIPTION "Método para enviar processos recusados"

EndWsService

// ____________________________________________________________________________
/*
{Protheus.doc} MTAndamentos
Método para obter os dados de acesso aos andamentos.

@class   WSFluigJuridico
@param   Usuário e senha
@author  André Spirigoni Pinto
@version 1.0
@since   26/07/2016
@return  Dados de acesso

*/   
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
WSMETHOD       MTAndamentos ;
    WSRECEIVE  Usuario, Senha ;
    WSSEND     Acesso ;
    WSSERVICE  WSAndamentos
    
Local lRetorno := .T.

self:Acesso := WSClassNew("StruAcesso")

DbSelectArea('Z01')
Z01->( DbSetOrder(1) ) //Z01_FILIAL+Z01_LOGIN

If !( Z01->( DbSeek(xFilial('Z01') + AllTrim(self:Usuario)) ) ) .Or. len(AllTrim(Z01->Z01_LOGIN)) != len(AllTrim(self:Usuario)) 
	SetSoapFault("MTAndamentos","Usuário de Login indicado no parâmetro MV_JINDUSR não existe!")
	lRetorno := .F.
ElseIf AllTrim(Z01->Z01_SENHA) != AllTrim(self:Senha) .Or. len(AllTrim(Z01->Z01_SENHA)) != len(AllTrim(self:Senha)) .Or. Z01->Z01_ATIVO <> "1"
	SetSoapFault("MTAndamentos","Usuário de Login indicado no parâmetro MV_JINDUSR não existe!")
	lRetorno := .F.
Else
	DbSelectArea("Z03")
	If !( Z03->( DbSeek(xFilial('Z03') + Z01->Z01_LOGIN) ) ) 
		SetSoapFault("MTAndamentos","Serviço não habilitado. Favor entrar em contato como suporte TOTVS.")
		lRetorno := .F.
	ElseIf Z03->Z03_ATIVO <> "1"
		SetSoapFault("MTAndamentos","Serviço não habilitado. Favor entrar em contato como suporte TOTVS.")
		lRetorno := .F.
	Else
		While Z03->(!Eof())
			if Z03->Z03_ATIVO=='1' .AND. Z03->Z03_LOGIN == Z01->Z01_LOGIN  
				self:Acesso:NomeRelacional 	:= Z03->Z03_NOMER
				self:Acesso:Token 			:= Z03->Z03_TOKEN
				self:Acesso:CodEscritorio 	:= Z03->Z03_CESCRI
			Endif
		
			Z03->(DbSkip())
		End
		
		JAZ04SetLog(AllTrim(self:Usuario),"MTAndamentos") //grava no log o acesso
		
	Endif

EndIf	

Return(lRetorno)

// ____________________________________________________________________________
/*
{Protheus.doc} MTRecusados
Método que recebe informações de processos recusados de clientes

@class   WSFluigJuridico
@param   Usuário e senha
@author  André Spirigoni Pinto
@version 1.0
@since   26/07/2016
@return  Dados de acesso

*/   
// ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
WSMETHOD       MTRecusados ;
    WSRECEIVE  Usuario, Senha, Processo ;
    WSSEND     Retorno ;
    WSSERVICE  WSAndamentos
    
Local lRetorno := .T.

DbSelectArea('Z01')
Z01->( DbSetOrder(1) ) //Z01_FILIAL+Z01_LOGIN

If !( Z01->( DbSeek(xFilial('Z01') + AllTrim(self:Usuario)) ) ) .Or. len(AllTrim(Z01->Z01_LOGIN)) != len(AllTrim(self:Usuario)) 
	SetSoapFault("MTRecusados","Usuário de Login indicado no parâmetro MV_JINDUSR não existe!")
	lRetorno := .F.
ElseIf AllTrim(Z01->Z01_SENHA) != AllTrim(self:Senha) .Or. len(AllTrim(Z01->Z01_SENHA)) != len(AllTrim(self:Senha)) .Or. Z01->Z01_ATIVO <> "1"
	SetSoapFault("MTRecusados","Usuário de Login indicado no parâmetro MV_JINDUSR não existe!")
	lRetorno := .F.
Else
	DbSelectArea("Z03")
	If !( Z03->( DbSeek(xFilial('Z03') + Z01->Z01_LOGIN) ) ) 
		SetSoapFault("MTRecusados","Serviço não habilitado. Favor entrar em contato como suporte TOTVS.")
		lRetorno := .F.
	ElseIf Z03->Z03_ATIVO <> "1"
		SetSoapFault("MTRecusados","Serviço não habilitado. Favor entrar em contato como suporte TOTVS.")
		lRetorno := .F.
	Else	
		//grava no log o processo recusado
		JAZ04SetLog(AllTrim(self:Usuario),"MTRecusados",I18N("Processo recusado #1",{self:Processo})) 
		
		self:Retorno := "OK"
	Endif

EndIf	

Return(lRetorno)