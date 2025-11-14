////////////////
// Versao 001 //
////////////////

#include "protheus.ch"
#include "ap5mail.ch"


Function VEICLSAE()
Return()

/*/{Protheus.doc} DMS_EstoqueConfig
	Classe criada para encapsular dados de configuracoes do estoque, referentes a parametros ou não
	
	@author Vinicius Gati
	@since  30/07/2014
/*/
Class DMS_EstoqueConfig
	Method New() Constructor
	Method getEstoqueReserva()
EndClass

/*/{Protheus.doc} New
	Construtor simples DMS_EstoqueConfig
	
	@author Vinicius Gati
	@since  30/07/2014
/*/
Method New() Class DMS_EstoqueConfig
Return Self

/*/{Protheus.doc} EstoqueReserva
	Retorna o codigo do estoque de reserva

	@author Vinicius Gati
	@since  30/07/2014
/*/
Method getEstoqueReserva() Class DMS_EstoqueConfig
Return GetNewPar("MV_RESITE", "")


/*/{Protheus.doc} DMS_EmailHelper
	Classe criada facilitar envio de emails
	
	@author Vinicius Gati
	@since  30/07/2014
/*/
CLASS DMS_EmailHelper
	DATA nSecMax
	DATA cTimeMax

	Method New() CONSTRUCTOR
	Method Send()
	Method SendNew()
EndClass

/*/{Protheus.doc} New
	Inicia dados base do email

	@author Vinicius Gati
	@since  07/08/2014

/*/
Method New() Class DMS_EmailHelper
Return SELF

/*/{Protheus.doc} Send
	Atualiza o grupo do produto e propaga a atualização por todos os modulos de concessionária

	@author Vinicius Gati
	@since  21/05/2014
/*/
Method Send(aData) Class DMS_EmailHelper
	Local nIdx     := 1
	Local lEnviado := .F.
	Local cError   := "nenhum"

	oData    := DMS_DataContainer():New(aData)
	cSubject := oData:GetValue('assunto'  , '')
	cBody    := oData:GetValue('mensagem' , '')
	cOrigem  := oData:GetValue('origem'   , '')
	cDestino := oData:GetValue('destino'  , '')
	cArquivo := oData:GetValue('arquivo'  , '')
	
	self:cTimeMax := ( Val(Substr(Time(),1,2))*60*60 ) + ( Val(Substr(Time(),4,2))*60 ) + Val(Substr(Time(),7,2)) + 60 // um minuto pra enviar o email

	CONNECT SMTP SERVER "smtp.itmil.com.br:587" ACCOUNT "dpm_info@itmil.com.br" PASSWORD "DPM_qwe123!@#" RESULT lEnviado

	If lEnviado
		For nIdx := 1 To 15 // 15 é o numero de tentativas maximo
			If EMPTY(cArquivo)
				SEND MAIL FROM cOrigem TO cDestino SUBJECT cSubject BODY cBody                     FORMAT TEXT RESULT lEnviado
			Else
				SEND MAIL FROM cOrigem TO cDestino SUBJECT cSubject BODY cBody ATTACHMENT cArquivo FORMAT TEXT RESULT lEnviado
			EndIf

			If lEnviado .Or. self:cTimeMax <= ( Val(Substr(Time(),1,2))*60*60 ) + ( Val(Substr(Time(),4,2))*60 ) + Val(Substr(Time(),7,2))
				EXIT // enviou
			Else
				GET MAIL ERROR cError
			EndIf
		Next
	Else
		Return lEnviado
	EndIf

	DISCONNECT SMTP SERVER
Return lEnviado

/*/{Protheus.doc} SendNew
	Atualiza o grupo do produto e propaga a atualização por todos os modulos de concessionária

	@author Vinicius Gati
	@since  21/05/2014
/*/
Method SendNew(aData) Class DMS_EmailHelper
	Local oServer
	Local oMessage
	Local xRet
	Local oData   := DMS_DataContainer():New(aData)

	//Cria a conexão com o server STMP ( Envio de e-mail )
	oServer := TMailManager():New()
	oServer:SetUseSSL( .T. )
	oServer:SetUseTLS( .F. )
	xRet := oServer:Init( "", "smtp.itmil.com.br", "dpm_info@itmil.com.br", "DPM_qwe123!@#",, 587 )

	if xRet != 0
		cMsg := "Could not initialize SMTP server: " + oServer:GetErrorString( xRet )
		conout( cMsg )
		return
	endif


	//seta um tempo de time out com servidor de 1min
	xRet := oServer:SetSmtpTimeOut( 200 )
	If xRet != 0
		Conout( oServer:GetErrorString(xRet) )
		Return .F.
	EndIf

	//realiza a conexão SMTP
	xRet := oServer:SmtpConnect()
	If xRet != 0
		Conout( oServer:GetErrorString(xRet) )
		Return .F.
	EndIf

	//Apos a conexão, cria o objeto da mensagem
	oMessage := TMailMessage():New()
	//Limpa o objeto
	oMessage:Clear()
	//Popula com os dados de envio
	oMessage:cFrom              := oData:GetValue('origem'  , '')
	oMessage:cTo                := oData:GetValue('destino' , '')
	//oMessage:cCc                := ""
	//oMessage:cBcc               := ""
	oMessage:cSubject           := oData:GetValue('assunto'  , '')
	oMessage:cBody              := oData:GetValue('mensagem' , '')

	//Envia o e-mail
	xRet := oMessage:Send( oServer )
	If xRet != 0
		Conout( oServer:GetErrorString( oMessage:Send( oServer ) ) )
		Return .F.
	EndIf

	//Desconecta do servidor
	If oServer:SmtpDisconnect() != 0
		Conout( "Erro ao disconectar do servidor SMTP" )
		Return .F.
	EndIf
Return .F.
