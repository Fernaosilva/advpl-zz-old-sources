#include "WFSndRcv.ch"
#include "FiveWin.ch"
#include "SigaWF.CH"

/*
	WFSndFiles	-	Envio de emails com arquivos atachados (compacta).
	WFRcvFiles	-	Recebimeto de emails com arquivos atachados (descompacta).
	Obs:	As funcoes de usuario definidas, tanto para envio, quanto para recebimento de arquivos,
			sao INEVITAVELMENTE executadas, antes ou depois da conexao e "down ou up" load dos e-mails,
			E PORTANTO, devem tratar a possibilidade de erro na conexao e da operacao ser abortada.
			
			Para verificar o sucesso de uma operacao de envio ou recebimento durante a construcao da
			funcao de usuario, verifique o status das seguintes variaveis privadas:

			nSndRcvError( N ) 	=	0 - Sucesso total no envio ou recebimento.
								Erros que ocorrem no envio:
								=  11 - Erro nenhum arquivo foi encontrado.
								=  12 - Erro durante a conexão Dial-Up.
								=  13 - Erro na operação com SMTP.
								=  14 - Erro compactando os arquivos.
								=  15 - Erro falta de destinatários.
								Erros que ocorrem durante o recebimento:
								=  21 - Erro durante a conexão Dial-Up.
								=  22 - Erro na operação com POP.
								=  23 - Erro nada consta na caixa postal.
								=  24 - Erro nenhum arquivo CAB foi anexado.
								=  25 - Erro descompactando os arquivos..
			nTotalFiles	( N )  - Numero total de attachments.
			nTotalMsg	( N )  - Numero total de mensagens recebidas ou enviadas.
			nEMLTotalMsg( N )  - Numero total de mensagens salvas EML.
*/

Template Function WFRcvFiles( aParams )
	Local oTD

//	default aParams := { "99", "01" }
	
	if aParams == nil
		ConOut( "Erro: Nao foram passado os parametros necessarios para o envio de arquivos. " + "(WFRcvFiles)" )
		return
	end

	if Len( aParams ) >= 2
		WFPrepEnv( aParams[1], aParams[2], "WFRcvFiles" )

		oTD := TWFTransDados():New()
		ADel( aParams, 1 )
		ADel( aParams, 1 )
		ASize( aParams, Len( aParams ) -2 )
		oTD:Receive( aParams )
	else
		ConOut( "Erro: Parametros insuficientes para a execucao do envio de arquivos " + "(WFSndFiles)." )
	end
	
return

Template Function WFSndFiles( aParams )
	Local oTD

//	default aParams := { "99", "01", "000007" }
	
	if aParams == nil
		ConOut( "Erro: Nao foram passado os parametros necessarios para o envio de arquivos. " + "(WFSndFiles)" )
		return 
	end
	
	if Len( aParams ) >= 3

		if Select( "SX6" ) == 0
			PREPARE ENVIRONMENT EMPRESA aParams[1] FILIAL aParams[2] FUNNAME "WFSndFiles"
		end
	
		oTD := TWFTransDados():New()
		oTD:Send( aParams[ 3 ] )
	else
		ConOut( "Erro: Parametros insuficientes para a execucao do envio de arquivos " + "(WFSndFiles)." )
	end
	
return


Static Function WFSendEml( aParams )
	Local oTD

//	default aParams := { "99", "01" }
	
	if aParams == nil
		ConOut( "Erro: Nao foram passado os parametros necessarios para o envio de arquivos. " + "(WFSendEML)" )
		return 
	end
	
	if Len( aParams ) >= 2
		WFPrepEnv( aParams[1], aParams[2], "WFSndFiles" )
		oTD := TWFTransDados():New()
		oTD:SendEMLDir()
	else
		ConOut( "Erro: Parametros insuficientes para a execucao do envio de arquivos " + "(WFSendEML)." )
	end
	
return
