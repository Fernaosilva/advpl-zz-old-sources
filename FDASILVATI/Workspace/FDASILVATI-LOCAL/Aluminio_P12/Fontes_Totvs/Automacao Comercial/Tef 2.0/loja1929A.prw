#INCLUDE "MSOBJECT.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "DEFTOTAPI.CH"
#INCLUDE "LOJA1929A.CH"
#INCLUDE "DEFTEF.CH"

#DEFINE PG_ARQUIVO "pgncncnf.001"
#DEFINE _PG_STATUS 7
#DEFINE _PG_IDPENDENTE 8
#DEFINE INICIA_INTERFACE	"INICIA_INTERFACE"
#DEFINE INICIA_TRANSACAO	"INICIA_TRANSACAO"
#DEFINE REALIZA_TRANSACAO	"REALIZA_TRANSACAO"
#DEFINE CONFIRMA_TRANSACAO	"CONFIRMA_TRANSACAO"
#DEFINE ENTRADA_TRANSACAO	"ENTRADA_TRANSACAO"
#DEFINE SAIDA_TRANSACAO		"SAIDA_TRANSACAO"
#DEFINE STATUS_TRANSACAO	"STATUS_TRANSACAO"


#DEFINE SAIDA_TRANSACAO_CODIGOAUTORIZACAO			"OBTEMCODIGOAUTORIZACAO"
#DEFINE SAIDA_TRANSACAO_CODIGOAUTORIZACAOORIGINAL	"OBTEMCODIGOAUTORIZACAOORIGINAL"
#DEFINE SAIDA_TRANSACAO_CODIGOMOEDA					"OBTEMCODIGOMOEDA"
#DEFINE SAIDA_TRANSACAO_CODIGORESPOSTAPROVEDOR		"OBTEMCODIGORESPOSTAPROVEDOR"
#DEFINE SAIDA_TRANSACAO_DATAHORATRANSACAO			"OBTEMDATAHORATRANSACAO"
#DEFINE SAIDA_TRANSACAO_DATAHORATRANSACAOORIGINAL	"OBTEMDATAHORATRANSACAOORIGINAL"
#DEFINE SAIDA_TRANSACAO_DATAPREDATADO				"OBTEMDATAPREDATADO"
#DEFINE SAIDA_TRANSACAO_IDENTIFICADORCONFIRMACAO	"OBTEMIDENTIFICADORCONFIRMACAOTRANSACAO"
#DEFINE SAIDA_TRANSACAO_IDENTIFICADORPONTOCAPTURA	"OBTEMIDENTIFICADORPONTOCAPTURA"
#DEFINE SAIDA_TRANSACAO_INFORMACAOCONFIRMACAO		"OBTEMINFORMACAOCONFIRMACAO"
#DEFINE SAIDA_TRANSACAO_MENSAGEMRESULTADO			"OBTEMMENSAGEMRESULTADO"
#DEFINE SAIDA_TRANSACAO_NOMECARTAO					"OBTEMNOMECARTAO"
#DEFINE SAIDA_TRANSACAO_NSUHOST						"OBTEMNSUHOST"
#DEFINE SAIDA_TRANSACAO_NSUHOSTORIGINAL				"OBTEMNSUHOSTORIGINAL"
#DEFINE SAIDA_TRANSACAO_NSULOCAL					"OBTEMNSULOCAL"
#DEFINE SAIDA_TRANSACAO_NSULOCALORIGINAL			"OBTEMNSULOCALORIGINAL"
#DEFINE SAIDA_TRANSACAO_NUMEROPARCELAS				"OBTEMNUMEROPARCELAS"
#DEFINE SAIDA_TRANSACAO_OPERACAO					"OBTEMOPERACAO"
#DEFINE SAIDA_TRANSACAO_PROVEDOR					"OBTEMPROVEDOR"
#DEFINE SAIDA_TRANSACAO_RESULTADOTRANSACAO			"OBTEMRESULTADOTRANSACAO"
#DEFINE SAIDA_TRANSACAO_TIPOCARTAO					"OBTEMTIPOCARTAO"
#DEFINE SAIDA_TRANSACAO_VALORDESCONTO				"OBTEMVALORDESCONTO"
#DEFINE SAIDA_TRANSACAO_VALORORIGINAL				"OBTEMVALORORIGINAL"
#DEFINE SAIDA_TRANSACAO_VALORTOTAL					"OBTEMVALORTOTAL"
#DEFINE SAIDA_TRANSACAO_VALORTROCO					"OBTEMVALORTROCO"
#DEFINE SAIDA_TRANSACAO_VIASIMPRIMIR				"OBTEMVIASIMPRIMIR"
#DEFINE SAIDA_TRANSACAO_COMPROVANTECOMPLETO				"OBTEMCOMPROVANTECOMPLETO"
#DEFINE SAIDA_TRANSACAO_COMPROVANTEREDUZIDOPORTADOR				"OBTEMCOMPROVANTEREDUZIDOPORTADOR"
#DEFINE SAIDA_TRANSACAO_COMPROVANTEDIFERENCIADOLOJA				"OBTEMCOMPROVANTEDIFERENCIADOLOJA"
#DEFINE SAIDA_TRANSACAO_COMPROVANTEDIFERENCIADOPORTADOR				"OBTEMCOMPROVANTEDIFERENCIADOPORTADOR"




#DEFINE ERROR_UNDEFINED				-1
#DEFINE ERROR_TERMINAL_DISCONNECTED	-2
#DEFINE ERROR_TERMINAL_NOT_SET		-3
#DEFINE ERROR_APP_NOT_INSTALLED		-4

#DEFINE STATUS_PROCESSING			1
#DEFINE STATUS_FINISHED				0


Static lRunMessage := .F.

Function LOJA1929A ; Return  // "dummy" function - Internal Use 

//Tipo de mensagem
#DEFINE _INICIALIZACAO	1					//Inicializando sitef
#DEFINE _TRANSACAO 		2					//Efetuando transacao


/*
	PARA HOMOLOGACAO SOFTWARE EXPRESS E CERTIFIED  
	Atentar para:                                                           
	
	1 - Criar e habilitar o parametro:
	"MV_LJHMTEF" Boleano = .T.    
	Ao habilitar o parametro "MV_LJHMTEF" a impressao de 3 em 3 linhas sera habilitada.
	alguns sleeps serao habilitados em momentos como fechamento de venda etc...
	
	2 - Usar SIGALOJA.DLL pois eha unica (Ate o momento) que aceita o comando de envio do relatorio gerencial de 3 em 3 linhas
	pois isso eh exigido uma vez que nao pode bufferizar os comprovantes na impressora.
	Para isso basta criar uma chave no  SmartClient\Sigaloja.ini como segue:
		[HOMOLOGACAO]
		homolog = 1        
		
	3 - Para homologacao do TOTVS PDV necessario compilar uma nova SIGALOJA.DLL retirando a mensagem de erro.
	
	4 -	Pois no TOTVS PDV ao exibir essa mensagem o sitema perde o foco, parecendo que esta travado.
	Exemplo: Function TrataRetornoBematech; Comentar a linha //MessageDlg( sMsg, mtError,[mbOK],0);
	Isso resolve pois no TOTVS PDV eh capturado o retorno e tratado internamente , nao precisa de MsgBOx.
	
*/


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบClasse    ณLJCComClisitef   บAutor  ณVendas Clientes     บ Data ณ  18/05/15   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEnvia os dados de todas as operacoes para o sitef  				 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        		 บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class LJCComPayGoMbl
   	
   	Data oTotvsApi														//Objeto do tipo LJCTotvsApi
   	Data lIniciado														//Indica se o sitef ja foi iniciado
   	Data nProxComan														//Proximo comando
   	Data nTipoCampo														//Tipo do campo retornado do sitef
   	Data nTamMin														//Tamanho minimo do campo
   	Data nTamMax														//Tamanho maximo do campo
   	Data cBuffer														//Area de transferencia de dados entre aplicacao e clisitef
   	Data nMaxBuffer														//Tamanho maximo do buffer
   	Data nContinua														//Controla se o fluxo (troca de informacoes) vai continuar
	Data oRetorno														//Objeto do tipo LJCRetornoSitef
	Data oFrmTef														//Objeto do tipo LJCFrmTef
	Data oTransacao														//Objeto do tipo LJADadosTransacao
	Data oGlobal														//Objeto do tipo LJCGlobal
	Data cClisitef														//Versao da clisitef32
	Data cClisitefI														//Versao da clisitef32I
	Data cTitTran														//Titulo da transacao
	Data oRedes															//HashTable com os tipos de redes autorizadas
	Data oTiposCart														//HashTable com os tipos de cartoes
	Data lLeuCMC7														//Indica se o documento foi lido atraves do CMC7
	Data lLog                                                           //Grava o Log
	Data lCupomRed													//cupom reduzido   	
	Data lViasDif														//Vias diferenciadas
			
	Method New()
	Method EnviarCom()
	Method PrepParam()
	Method IniciaFunc()
	Method FinTrans()
	Method SetTrans()
	Method GetRetorno()
	Method Fechar()
	Method InicializaConf()

	
	//Metodos internos
	Method LogEnvio()
	Method LogRetorno()
	Method GravarLog()
	Method TratarRet()
	Method ExibirMsg()
	Method VerPend()
	Method TratarCmd()
	Method TrataCampo()
	Method RetTipoCartao(cFormaPagto)
	Method EntradaDados(cNomeDado, uValor)
	Method SaidaDados(cNomeDado, uValor)
	Method AguardaResp()
	Method ConfPend()
	Method DesfPend()
	Method GetComprovante()
	Method RetornaAdm(cAdmin, cForma, nParcelas)
	Method DesfConf()
	Method CriarBck(oArqRes)
	Method LerArqPend()
	Method GravarArqpend(aTransac)
	Method LocArqPend(aTransac, cNsu) 
	Method AtuStatus(aTransac, cNsu, cStatus)	
	

EndClass

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบMetodo    ณNew   	       บAutor  ณVendas Clientes     บ Data ณ  18/05/15   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodo construtor da classe LJCComClisitef.  			    	     บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        		 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณEXPC1 (1 - oTotvsApi) - Objeto do tipo LJCTotvsApi   				 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณObjeto														     บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method New(oTotvsApi) Class LJCComPayGoMbl

	Default oTotvsApi := NIL          
	
	Self:oTotvsApi		:= oTotvsApi
   	Self:lIniciado		:= .F.
   	Self:nProxComan		:= 0
   	Self:nTipoCampo		:= 0
   	Self:nTamMin		:= 0
   	Self:nTamMax		:= 0
   	Self:cBuffer		:= ""
   	Self:nMaxBuffer		:= 0
   	Self:nContinua		:= 0
	Self:oRetorno		:= Nil
	Self:oFrmTef		:= Nil
	Self:oGlobal		:= LJCGlobal():Global()
	Self:cClisitef		:= ""
	Self:cClisitefI		:= ""
	Self:cTitTran		:= ""
   	Self:oRedes			:= Nil
   	Self:oTiposCart		:= Nil
   	Self:oTransacao		:= Nil
   	Self:lLeuCMC7		:= .F. 
   	Self:lLog			:= NIL
   	Self:lCupomRed	:= SuperGetMV("MV_LJCUPRE",,.F.) 
   	Self:lViasDif		:= .f.
	   	
   	
Return Self

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบMetodo    ณEnviarCom	       บAutor  ณVendas Clientes     บ Data ณ  18/05/15   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEnvia o comando para TotvsApi.dll/so.	    	     				 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        		 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณEXPO1 (1 - oParams) - Objeto do tipo LJCParamsApi.				 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณString														     บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method EnviarCom(oParams) Class LJCComPayGoMbl

	Local cRetorno 	:= ""					//Retorno do metodo  
	
	Default oParams := NIL    
	
	If ::lLog == Nil       
	   ::lLog := ::oGlobal:GravarArq():Log():Tef():lHabilitad
	EndIf 
	
	If ::lLog
		::LogEnvio(oParams)
    EndIf
    
	cRetorno := ::oTotvsAPI:EnviarCom(oParams)
	
	If Empty(cRetorno)
		cRetorno := "-999" //Dแ erro de comunica็ใo, estแ executando em totvsapi.dll
	EndIf

	If ::lLog
		::LogRetorno(cRetorno, oParams) 
	EndIf
		
Return cRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบMetodo    ณPrepParam	       บAutor  ณVendas Clientes     บ Data ณ  18/05/15   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPrepara os parametros de envio para TotvsApi.dll/so				 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        		 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณEXPA1 (1 - aDados) - Array com os parametros.     				 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณObjeto														     บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method PrepParam(aDados) Class LJCComPayGoMbl
	
	Local oParamsApi	:= Nil							//Objeto do tipo LJCParamsAPI
	Local nCount		:= 0                            //Variavel contador
	
	Default aDados := {}
	
	oParamsApi := LJCParamsAPI():New()
	
	For nCount := 1 To Len(aDados)
				
		oParamsApi:ADD(nCount, LJCParamAPI():New(aDados[nCount]), .T.)
	Next 
	
Return oParamsApi 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบMetodo    ณInicializaConf   บAutor  ณVendas Clientes     บ Data ณ  18/05/15   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInicializa o sitef				    									 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        		 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณEXPL1 (1 - lTroco) - Suporta Troco	     			                  บฑฑ
ฑฑบ			 ณEXPL2 (2 - lDesconto) - Suporta Desconto.			     		       บฑฑ
ฑฑบ			 ณEXPL3 (3 - lViasDif) - Suporta Vias Diferenciadas  				    บฑฑ
ฑฑบ			 ณEXPL4 (3 - lViasRed) - Suporta Via Reduzida				 				บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNumerico														     บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method InicializaConf(lTroco, lDesconto, lViasDif) Class LJCComPayGoMbl
	
	Local nRetorno		:= 0			//Retorno do metodo
	Local oParamsApi		:= Nil			//Objeto do tipo LJCParamsAPI
	Local cRetorno 		:= ""       	//Retorno do comando enviado
	Local cTroco 			:= "" //Troco
	Local cDesconto 		:= "" //Desconto
	Local cViasDif 		:= "" //Vias Diferenciadas 
	Local cViasRed 		:= "" //Via Reduzida
	
	Default lTroco := .F.
	Default lDesconto := .F. 
	Default lViasDif := .F.  
	
	cTroco := IIF(lTroco, "1", "0")
	cDesconto := IIf(lDesconto, "1", "0")
	If ::lCupomRed
		lViasDif := .F.
	EndIf
	::lViasDif := lViasDif
	cViasDif := IIF(lViasDif, "1", "0")
	cViasRed := IIf(	::lCupomRed , "1", "0")
	

	
	//Verifica se o sitef ja foi iniciado 
	If !::lIniciado
				 
		//Prepara os parametros de envio no Clisitef
				
		//Se usa Cielo Premia chama outro inicializador
		oParamsApi := ::PrepParam({PAYGOMOBILE, INICIA_INTERFACE , cTroco, cDesconto, cViasDif, cViasRed})

	    
	    cRetorno := ::EnviarCom(oParamsApi) 
	    
	    nRetorno := Val(cRetorno)
	    
	    oParamsApi:DesTroy()
	    
	   	oParamsApi := FreeObj(oParamsApi)

		
		If nRetorno != 0
	    	::TratarRet(nRetorno, INICIA_INTERFACE )	
		Else
			::lIniciado := .T.
			
			//Verificar se existe alguma transacao pendente
			::VerPend()
		EndIf
	EndIf
		
Return nRetorno
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบMetodo    ณIniciaFunc       บAutor  ณVendas Clientes     บ Data ณ  18/05/15   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInicia uma transacao de tef										       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        		บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณEXPN1 (1 - cFuncao) - Codigo da funcao.		     				    บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNumerico														           บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method IniciaFunc(cFuncao) Class LJCComPayGoMbl
	
	Local nRetorno		:= 0			//Retorno do metodo
	Local oParamsApi 		:= Nil		//Objeto do tipo LJCParamsAPI
	Local cParam 			:= ""		//Parโmetros de Envio
	Local cMensagem 		:= ""		//Mensagem
	Local cIdPend			:= ""		//Id de Transa็ใo Pendente
	
	Default cFuncao := ""
	
	::oRetorno := LJCRetornoPGMbl():New()
			
	//Prepara os parametros de envio
	
	Do While nRetorno == 0
	
		oParamsApi := ::PrepParam({PAYGOMOBILE, INICIA_TRANSACAO , cFuncao})
	
	    cRetorno := ::EnviarCom(oParamsApi)
	    nRetorno := Val(cRetorno)
	    
	    If nRetorno <> 0
	    	::TratarRet(nRetorno, INICIA_TRANSACAO)
			Loop
		EndIf
		
		
		If cFuncao <> "ADMINISTRATIVA"
		
			nRetorno := ::EntradaDados("informaModalidadePagamento", "PAGAMENTO_CARTAO")
			
			If nRetorno <> 0
				Loop
			EndIf
		
			nRetorno := ::EntradaDados("informaValorTotal", AllTrim(StrTran(TransForm(::oTransacao:nValor, "@E 999999.99"), ",", "")))
			
			If nRetorno <> 0
				Loop
			EndIf
		EndIf
					
		oParamsApi := ::PrepParam({PAYGOMOBILE, REALIZA_TRANSACAO , cParam})
							
	    cRetorno := ::EnviarCom(oParamsApi)
	    nRetorno := Val(cRetorno)
	    
	    If nRetorno <> 0
	    	::TratarRet(nRetorno, REALIZA_TRANSACAO)
	    	Loop
	    EndIf
								
		nRetorno := ::AguardaResp()
	    
	    If nRetorno <> 0
	    	::TratarRet(nRetorno, REALIZA_TRANSACAO)
	    	Loop
	    EndIf
	
		cParam := ""
		nRetorno := ::SaidaDados(SAIDA_TRANSACAO_RESULTADOTRANSACAO, @cParam)
	
		nRetorno := ::TrataCampo(cFuncao)
		If nRetorno <> 0
			Loop
		EndIf						
	
		//mENSAGEM
		cParam := ""
		nRetorno := ::SaidaDados(SAIDA_TRANSACAO_MENSAGEMRESULTADO, @cParam)
		
		cMensagem := cParam
										
		If nRetorno <> 0
			Loop
		EndIf	
	
		cParam := ""
		nRetorno := ::SaidaDados(SAIDA_TRANSACAO_RESULTADOTRANSACAO, @cParam)
																	
		::ExibirMsg("["+cParam+"]" + AllTrim(cMensagem))


		cParam := ""
		nRetorno := ::SaidaDados(SAIDA_TRANSACAO_INFORMACAOCONFIRMACAO, @cParam)
		
		::oTransacao:lPendente := (Val(cParam) == 1)
		
		If ::oTransacao:lPendente
			cParam := ""
			nRetorno := ::SaidaDados(SAIDA_TRANSACAO_IDENTIFICADORCONFIRMACAO, @cParam)
			
			If nRetorno <> 0
				::DesfPend()
				 ::oTransacao:lPendente := .F.
				::ExibirMsg("["+cValTocahr(nRetorno)+"] Falha ao obter identificador de transacao")
				Loop
			Else
				cIdPend := cParam
			EndIf 
			
			::oTransacao:cNsu  		:= ::oRetorno:cNsuSitef
			::oTransacao:cAutoriz	:=  ::oRetorno:cCodAuto
			::oTransacao:cNSUAuto	:=  ::oRetorno:cNSUAuto
			::oRetorno:lPendente 	:= .T.
		EndIf
		
		
		Exit

    
    EndDo
        

  	If (::oRetorno:lTransOK :=  nRetorno == 0)
  		If ::oTransacao:lPendente
  			Self:CriarBck( _DISCADO_PENDENTE ,  cIdPend) //codigo da confirma็ใo nsu local
  		Else
  			//Fun็ใo administrativa nใo grava arquivo de backup, somente cartใo
  			If cFuncao <> "ADMINISTRATIVA"
  				Self:CriarBck(_DISCADO_APROVADA, cIdPend )
  			EndIf
  		EndIf
  	EndIf 	
    oParamsApi:Destroy()  
	oParamsApi := FreeObj(oParamsApi) 	
  	
Return nRetorno


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบMetodo    ณTratarRet บAutor  ณVendas Clientes     บ Data ณ  18/05/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTrata o retorno do sitef.							          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpN1 (1 - nRetorno) - Retorno do tef.		    		  บฑฑ
ฑฑบ			 ณExpC1 (1 - cTipo) - Tipo de mensagem.			    		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ		                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method TratarRet(nRetorno, cFuncao) Class LJCComPayGoMbl

		Default nRetorno := 0
		Default cFuncao := ""
		
		If cFuncao == INICIA_INTERFACE .OR. cFuncao ==  INICIA_TRANSACAO .OR. cFuncao ==  REALIZA_TRANSACAO
			
			Do Case
		    
		    	Case nRetorno ==  ERROR_UNDEFINED		//		-1
		    		::ExibirMsg(AllTrim(Str(nRetorno)) + STR0001) //" : Erro indefinido")
				Case nRetorno ==   ERROR_TERMINAL_DISCONNECTED	//-2
					::ExibirMsg(AllTrim(Str(nRetorno)) + STR0002) //" : Terminal desconectado"
				Case nRetorno ==  ERROR_TERMINAL_NOT_SET	//	-3
					::ExibirMsg(AllTrim(Str(nRetorno)) + STR0003) //" : Terminal nใo configurado"
				Case nRetorno ==  ERROR_APP_NOT_INSTALLED	//	-4
		    		::ExibirMsg(AllTrim(Str(nRetorno)) + STR0004)//" : App nใo instalada"
		    	Case nRetorno == -999
					::ExibirMsg(AllTrim(Str(nRetorno)) + STR0005) //" : Fun็ใo inexistente na TotvsAPI"
				OtherWise
					::ExibirMsg(AllTrim(Str(nRetorno)) + STR0006)	 //" : Erro nใo previsto pelo PayGo"		
			EndCase		
	
		EndIf 

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบMetodo    ณSetTrans  บAutor  ณVendas Clientes     บ Data ณ  18/05/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRecebe o objeto com os dados da transacao   				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpO1 (1 - oTransacao) - Objeto do tipo LJADadosTransacao	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ		                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method SetTrans(oTransacao) Class LJCComPayGoMbl
	
	Default oTransacao := NIL

	::oTransacao := oTransacao
		
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบMetodo    ณGravarLog	       บAutor  ณVendas Clientes     บ Data ณ  18/11/08   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava o log do Tef									    	     บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        		 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณEXPC1 (1 - cTexto) - Mensagem do log.          				 	 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ																     บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method GravarLog(cTexto) Class LJCComPayGoMbl

	Default cTexto := ""	
	If ::lLog == Nil       
	   ::lLog := ::oGlobal:GravarArq():Log():Tef():lHabilitad
	EndIf  
	                                                
    If ::lLog
		::oGlobal:GravarArq():Log():Tef():Gravar(cTexto) 
	EndIf
		
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบMetodo    ณLogEnvio         บAutor  ณVendas Clientes     บ Data ณ  18/05/15   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGravar o log com os dados de envio.	    	     				 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        		 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณEXPO1 (1 - oParams) - Objeto do tipo LJCParamsApi.				 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ																     บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method LogEnvio(oParams) Class LJCComPayGoMbl
	
	Local cAux		:= ""									//Variavel para gravacao do log
	Local nCount	:= ""									//Variavel contador
	Local nParams	:= 0									//Parametros de envio

	Default oParams := Nil	

	If ValType(oParams) == "O" 
	
		nParams	:= oParams:Count()
	
		cAux := "Comando Enviado: "
		
		For nCount := 2 To nParams
			
			If nCount == 2 .AND. nCount == nParams
				cAux += oParams:Elements(nCount):cParametro + "()"
			
			ElseIf nCount == 2 .AND. nCount < nParams
				cAux += oParams:Elements(nCount):cParametro + "("		
			
			ElseIf nCount > 2
				cAux += oParams:Elements(nCount):cParametro + ","
				
			EndIf
		Next 
		
		If (nCount - 1) > 2 .AND. (nCount -1) == nParams
			cAux := Substr(cAux, 1, Len(cAux) - 1) + ")"
		EndIf
		
		::GravarLog(cAux)
		  
	EndIF	   
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบMetodo    ณLogRetorno       บAutor  ณVendas Clientes     บ Data ณ  18/05/15   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava o log com os dados de retorno.	    	     				 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        		 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณEXPC1 (1 - cRetorno) - Retorno da dll.							 บฑฑ
ฑฑบ			 ณEXPO1 (2 - oParams) - Objeto do tipo LJCParamsApi.				 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ																     บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method LogRetorno(cRetorno, oParams) Class LJCComPayGoMbl
	
	Local cAux		:= ""									//Variavel para gravacao do log
	Local nCount	:= ""									//Variavel contador
	Local nParams	:= oParams:Count()					//Numero de Parametros
   
   Default cRetorno := ""
   Default oParams := NIL
   
	cAux := "Retorno: " + cRetorno
	
	For nCount := 2 To nParams
		
		If nCount == 2 .AND. nCount < nParams
			cAux += " -> ("		

		ElseIf nCount > 2
			cAux += oParams:Elements(nCount):cParametro + ","
		EndIf
	Next
	
	If (nCount - 1) > 2 .AND. (nCount -1) == nParams
		cAux := Substr(cAux, 1, Len(cAux) - 1) + ")"
	EndIf
	
	::GravarLog(cAux)
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบMetodo    ณExibirMsg บAutor  ณVendas Clientes     บ Data ณ  18/05/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExibe a mensagem retornada pelo Tef.          			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1 (1 - cMensagem) - Mensagem.				    		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ		                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method ExibirMsg(cMensagem) Class LJCComPayGoMbl

	Default cMensagem := ""
	
	If !lRunMessage //Estแ dando erro de recurssividade
			
		STFMessage("Pay&GoMobile", "ALERT", cMensagem)
		STFShowMessage("Pay&GoMobile")
	Else
		LjGrvLog( "Pay&GoMobile", "ALERT " + cMensagem )  //Gera LOG	
	EndIf
		
Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบMetodo    ณVerPend   	   บAutor  ณVendas Clientes     บ Data ณ  18/05/15   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se existe transacao pendente				 				 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        		 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ																     บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method VerPend(lConfirma) Class LJCComPayGoMbl

	Local lRet 				:= .T.                            	// Retorno
	Local oArqDes			:= LJCArquivo():New("" + PG_ARQUIVO) 	// Objeto resp. p guarda resumo das trans
	Local nCount			:= 0								// contador
	Local cNsu    			:=	''								// numero nsu					
	Local cNomeRede    		:=	''								// numero da Rede					
	Local cFinalizacao    	:=	''								// numero da Finaliza					
	Local cTemp    			:=	''								// numero da Finaliza
	Local aTransac			:=  {}								// Dados da Transacao	  
	Local nC					:= 0                                //Contador
	Local oDados				:= NIL	   							//Objeto Dados
	Local oRetTran			:= NIL	   							//Objeto de Retorno
	Local cNSUTxt				:= ""								//NSU

	Default lConfirma := .F.
	
	aTransac := Self:LerArqPend()
	
	aSort(aTransac,, , {|a, b| a[_PG_STATUS] < b[_PG_STATUS]} )    

	For nCount := 1 To Len(aTransac) 

		lRet			:= .F.	
	
		//Criar uma transacao generica para fazer o desfazimento ou confirmacao
		::oTransacao := LJCDadosTransacaoGenerica():New(Val(aTransac[ncount, 06])/100, Val(aTransac[ncount, 01]) , Ctod(aTransac[ncount, 04]), aTransac[ncount, 05], ;
																aTransac[ncount, 02], aTransac[ncount, 03],/*lPendente*/, aTransac[ncount, 09])
		
		::oTransacao:lPendente := aTransac[nCount, _PG_STATUS] == _DISCADO_PENDENTE  
		
   		If (lConfirma .AND.  aTransac[nCount, _PG_STATUS] == _DISCADO_PENDENTE) .OR. ;
   		   (!lConfirma    .AND.  aTransac[nCount, _PG_STATUS] $ (_DISCADO_PENDENTE +";"+_DISCADO_CONFIRMADA))  
   			
   				
   			STFMessage("Pay&GoMobile2", "POPUP", IF(lConfirma, STR0022	, STR0023) + CRLF + ; //"Confirmando Transa็ใo TEF"#"Desfazento Transacao TEF"
   						STR0021 +::oTransacao:cNSUAuto  + STR0024 +DtoC(::oTransacao:dData)+ " " + ::oTransacao:cHora  + STR0025 + Transform(::oTransacao:nValor ,PesqPict("SL1","L1_VLRTOT"))) //" Compr: "#" Data/Hora: "#" Valor: "
   			STFShowMessage("Pay&GoMobile2")
   			
   			lRunMessage := .T.
   			STFMessage("Pay&GoMobile","FWMSGRUN",IF(lConfirma, STR0011	, STR0008), {|| lRet := ::FinTrans(IIF(lConfirma, 1, 0))})	//"Confirmando Transacao TEF. Aguarde..."#"Cancelando Transacao TEF. Aguarde..."				
			STFShowMessage("Pay&GoMobile")	
			LjGrvLog( "Pay&GoMobile", IF(lConfirma, STR0011	, STR0008), aTransac[ncount] )  //"Confirmando Transacao TEF. Aguarde..."#"Cancelando Transacao TEF. Aguarde..."		
			lRunMessage := .F.
		ElseIf lConfirma 
		
			If aTransac[nCount, _PG_STATUS] == _DISCADO_NAO_CONFIRMADA
				cNSUTxt += CRLF + STR0021 +::oTransacao:cNSUAuto  + STR0012 //" Compr: "#" Nใo pode ser confirmado pois jแ foi enviada a nใo-confirma็ใo"
			ElseIf aTransac[nCount, _PG_STATUS] == _DISCADO_CANCELADA 
				cNSUTxt += CRLF + STR0021 +::oTransacao:cNSUAuto  + STR0013 //" Compr: "#" Nใo pode ser confirmado pois jแ foi enviado o cancelamento"
			EndIf
			
		Else
			lRet := .T.
		EndIf
  		
  		
  		If lRet
			cNSUTxt += CRLF + STR0021 +aTransac[nCount, 9] + IF(lConfirma, STR0014, STR0015) //"Compr "#" Transa็ใo confirmada"#" Transacao Desfeita"
		Else
			cNSUTxt += CRLF + STR0021 +aTransac[nCount, 9] + STR0016 //"Compr "#" Erro na transa็ใo"
		EndIf
      		
		If !lRet 
			nCount++
			Exit			
		EndIf
   			

	Next nCount  

    
	If lRet
		If oArqDes:Existe()  
			oArqDes:Apagar()
		EndIf
	EndIf 
	
	
	If lRet
		If lConfirma
			If  Len(aTransac) > 0		
				STFMessage("TEF", "POPUP",STR0009  + cNSUTxt) //"Transa็ใo TEF foi confirmada. Favor reimprimir os comprovantes.""
				STFShowMessage( "TEF")		
			EndIf	
		Else
			If  Len(aTransac) > 0		
				STFMessage("TEF", "POPUP",STR0010  + cNSUTxt) //"Transa็ใo TEF nใo foi efetuada. Favor reter o Cupom."
				STFShowMessage( "TEF")		
			EndIf
		EndIf
	Else
	
		
		Do While nCount <=  Len(aTransac)
			cNSUTxt += CRLF + STR0021 +aTransac[nCount, 9] + STR0018 //"Compr "#"nao processada"
			nCount++ 
		EndDo
		
		If lConfirma
			If  Len(aTransac) > 0		
				STFMessage("TEF", "POPUP", STR0019  + cNSUTxt) //"Falha ao confirmar transa็๕es TEF"
				STFShowMessage( "TEF")		
			EndIf	
		Else
			If  Len(aTransac) > 0		
				STFMessage("TEF", "POPUP",STR0020  + cNSUTxt) //"Falha ao desfazer transa็๕es TEF"
				STFShowMessage( "TEF")		
			EndIf
		EndIf	
	EndIf
	
	FreeObj(oArqDes)
	
	
Return lRet



return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบMetodo    ณFinTrans         บAutor  ณVendas Clientes     บ Data ณ  18/05/15   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณConfimar ou desfaz uma transacao					 				 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        		 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณEXPN1 (1 - nConfirma) - Identifica se a transacao deve ser confirmaบฑฑ
ฑฑบ			 ณ						  (1) ou desfeita(0)	     				 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ																     บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method FinTrans(nConfirma) Class LJCComPayGoMbl
	Local lRet := .T. //Retorno
	
	Default nConfirma := 0
	
    If nConfirma = 1
 		If  ::oTransacao:lPendente
		  	lRet := ::ConfPend()
	    EndIf   
    Else //Desfaz
  		If  ::oTransacao:lPendente
		  	lRet := ::DesfPend()
	   Else
	   		lRet :=  ::DesfConf()
	   EndIf   
    
    EndIf
    
      
	::oTransacao:lPendente := !lRet

	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบMetodo    ณGetRetornoบAutor  ณVendas Clientes     บ Data ณ  18/05/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o objeto do tipo LJCRetornoSitef.  				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ				                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method GetRetorno() Class LJCComPayGoMbl
Return ::oRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบMetodo    ณFechar   บAutor  ณVendas Clientes     บ Data ณ  26/02/2016  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEnvia o comando de encerramento da TotvsApi  				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ				                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method Fechar() Class LJCComPayGoMbl
	::oTotvsApi:FecharCom()
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบMetodo    ณRetTipoCartao บAutor  ณVendas Clientes บ Data ณ  26/02/2016 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o Tipo do Cartใo  				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณEXPC1 (1 - cFormaPagto) - Forma de Pagamento SX5 		    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ				                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method RetTipoCartao(cFormaPagto) Class  LJCComPayGoMbl
Local cFormaPagto := "CARTAO_DESCONHECIDO"

Default cFormaPagto := ""

Do Case 
	Case cFormaPagto == "CC"
		cFormaPagto := "CARTAO_CREDITO"
	Case cFormaPagto == "CD"
		cFormaPagto := "CARTAO_DEBITO"
EndCase

Return cFormaPagto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบMetodo    ณEntradaDados  บAutor  ณVendas Clientes บ Data ณ  26/02/2016 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEnvia os parโmetro da transa็ใo Pay&Go                 	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณEXPC1 (1 - cNomeDado) - Nome do Dado.	       				 บฑฑ
ฑฑบ			 ณEXPU2 (2 - uValorDado) - Valor do Dado		  		        	 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ				                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method EntradaDados(cNomeDado, uValorDado) Class  LJCComPayGoMbl
	Local nRetorno	:= 0			//Retorno do metodo
	Local oParamsApi 	:= Nil		//Objeto do tipo LJCParamsAPI
	
	Default cNomeDado := ""
	Default uValorDado := NIL
		
	//Prepara os parametros de envio
	
	oParamsApi := ::PrepParam({PAYGOMOBILE, ENTRADA_TRANSACAO , cNomeDado, uValorDado})

    cRetorno := ::EnviarCom(oParamsApi)
    nRetorno := Val(cRetorno)
    
   If nRetorno <> 0
   		::TratarRet(nRetorno, ENTRADA_TRANSACAO)
   		
   EndIf
    oParamsApi:Destroy()  
    oParamsApi := FreeObj(oParamsApi)

return nRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบMetodo    ณSaidaDados    บAutor  ณVendas Clientes บ Data ณ  26/02/2016 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRecebe os parโmetro da transa็ใo Pay&Go                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณEXPC1 (1 - cNomeDado) - Nome do Dado.	       				 บฑฑ
ฑฑบ			 ณEXPU2 (2 - uValorDado) - Valor do Dado		  		        	 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ				                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method SaidaDados(cNomeDado, uValorDado) Class  LJCComPayGoMbl
	Local nRetorno	:= 0			//Retorno do metodo
	Local oParamsApi 	:= Nil		//Objeto do tipo LJCParamsAPI
	
	Default cNomeDado := ""
	Default uValorDado := NIL	
		
	//Prepara os parametros de envio
	
	oParamsApi := ::PrepParam({PAYGOMOBILE, SAIDA_TRANSACAO , cNomeDado, uValorDado})

    cRetorno := ::EnviarCom(oParamsApi)
    nRetorno := Val(cRetorno)
    
   If nRetorno <> 0
   		::TratarRet(nRetorno, SAIDA_TRANSACAO)
   		
   Else
   		uValorDado :=  oParamsApi:Elements(3):cParametro
   EndIf
    oParamsApi:Destroy()  
    oParamsApi := FreeObj(oParamsApi)

return nRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบMetodo    ณConfPend  บAutor  ณVendas Clientes    บ Data ณ  26/02/2016  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณConfirma as trasa็๕es pendente               				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ				                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method ConfPend() Class  LJCComPayGoMbl

	Local nRetorno	:= 0			//Retorno do metodo
	Local oParamsApi 	:= Nil		//Objeto do tipo LJCParamsAPI
	Local cRetorno := ""			//Retorno do Pay&Go
	Local aTransac := {}			//Transa็oes
	
	//Prepara os parametros de envio
	
	aTransac := Self:LerArqPend(_DISCADO_PENDENTE)
	
	If Len(aTransac) == 1

		oParamsApi := ::PrepParam({PAYGOMOBILE, "CONFIRMA_TRANSACAO", aTransac[1, _PG_IDPENDENTE], "CONFIRMADO_AUTOMATICO"})
	
	    cRetorno := ::EnviarCom(oParamsApi)
	    sleep(5000) 
	    oParamsApi:Destroy()  
	    oParamsApi := FreeObj(oParamsApi)
	    nRetorno := Val(cRetorno) 
		SysRefresh()
	
	EndIf
	
	If nRetorno == 0
	    aTransac := Self:LerArqPend()
	    Self:AtuStatus(@aTransac, ::oTransacao:cNsu, _DISCADO_CONFIRMADA)
	    
	    Self:GravarArqpend(aTransac)
	EndIf
Return nRetorno == 0

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบMetodo    ณDesfPend  บAutor  ณVendas Clientes    บ Data ณ  26/02/2016  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณDesfaz as trasa็๕es pendente               				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ				                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method DesfPend() Class  LJCComPayGoMbl

	Local nRetorno	:= 0			//Retorno do metodo
	Local oParamsApi 	:= Nil		//Objeto do tipo LJCParamsAPI
	Local cRetorno 	:= ""			//Retorno
	Local aTransac 	:= {}			//Transacoes
	
	aTransac := Self:LerArqPend(_DISCADO_PENDENTE)
	
	//Prepara os parametros de envio
	If Len(aTransac) == 1
		oParamsApi := ::PrepParam({PAYGOMOBILE, CONFIRMA_TRANSACAO,aTransac[1, _PG_IDPENDENTE], "DESFEITO_MANUAL"})
	
	    cRetorno := ::EnviarCom(oParamsApi)
	    oParamsApi:Destroy()  
	    oParamsApi := FreeObj(oParamsApi)
	    nRetorno := Val(cRetorno)
    EndIf
    
   	If nRetorno == 0
	    aTransac := Self:LerArqPend()
	    Self:AtuStatus(@aTransac, ::oTransacao:cNsu, _DISCADO_NAO_CONFIRMADA)
	    
	    Self:GravarArqpend(aTransac)
	EndIf

Return nRetorno == 0


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบMetodo    ณTrataCampo   	   บAutor  ณVendas Clientes     บ Data ณ  12/11/08   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTratar o tipo campo retornado do sitef						        	 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        		 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณEXPC1 (1 - cFuncao) - Nome da fun็ใo TEF    	       				 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ													       			     บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method TrataCampo(cFuncao) Class LJCComPayGoMbl  
	Local nParcela 	:= 1 //Numero de Parcelas
	Local cRetorno 	:= "" //Retorno
	Local nRetorno 	:= 0 //Retorno
	
	Default cFuncao := ""
	
	Do While nRetorno == 0
		cRetorno := ""
		nRetorno := ::SaidaDados(SAIDA_TRANSACAO_DATAHORATRANSACAO, @cRetorno)
		
		If nRetorno <> 0
			Loop
		EndIf
		::oRetorno:dData := CTOD(SubStr(cRetorno, 7, 2) + "/" + SubStr(cRetorno, 5, 2) + "/" + SubStr(cRetorno, 1, 4))
		::oRetorno:cHora := SubStr(cRetorno, 10, 2) + ":" + SubStr(cRetorno, 12, 2) + ":" + SubStr(cRetorno, 14, 2)		
			
		cRetorno := ""
		nRetorno := ::GetComprovante(cFuncao)
		If nRetorno <> 0
			Loop
		EndIf
	
		cRetorno := ""
		nRetorno := ::SaidaDados(SAIDA_TRANSACAO_VALORTROCO, @cRetorno)
		If nRetorno <> 0
			Loop
		EndIf
		::oRetorno:nVlrSaque	:= Val(cRetorno)
			
		cRetorno := ""				
		//retorna o numero de parcelas
		nRetorno := ::SaidaDados(SAIDA_TRANSACAO_NUMEROPARCELAS, @cRetorno)
		
		
		If nRetorno <> 0
			Loop
		EndIf		
		Self:oTransacao:nParcela := Val(cRetorno)
		::oRetorno:nParcelas := Self:oTransacao:nParcela
		
			
		cRetorno := ""
		nRetorno := ::SaidaDados(SAIDA_TRANSACAO_NOMECARTAO, @cRetorno)
		
		
		If nRetorno <> 0
			Loop
		EndIf
		
		::oRetorno:cInstit := AllTrim(cRetorno)
	    If cFuncao == "VENDA"
	    
			cRetorno := ""
			nRetorno := ::SaidaDados(SAIDA_TRANSACAO_TIPOCARTAO, @cRetorno)
			If cRetorno == "CARTAO_DEBITO"
				::oTransacao:cFormaPgto := "CD"
			Else
				::oTransacao:cFormaPgto := "CC"
			EndIf
			
			::oRetorno:cFormaPgto := ::oTransacao:cFormaPgto
    			    
        	If ValType(Self:oTransacao:nParcela) == "N" .AND. Self:oTransacao:nParcela > 0 
        		nParcela := Self:oTransacao:nParcela
     		EndIf
        	
     		::oRetorno:aAdmin := Self:RetornaAdm(::oRetorno:cInstit, ::oTransacao:cFormaPgto, nParcela)
        	If Len(::oRetorno:aAdmin) == 1
            	::oRetorno:cAdmFin :=  ::oRetorno:aAdmin[1, 07]
            	::oRetorno:cRede   :=  ""
        	EndIf 	                 
	    EndIf
 		
		//nsu local
		cRetorno := ""
		nRetorno := ::SaidaDados(SAIDA_TRANSACAO_NSULOCAL, @cRetorno)
			
		If nRetorno <> 0
			Loop
		EndIf
		::oRetorno:cNsuSitef := AllTrim(cRetorno)
		
		//NSU Host
		cRetorno := ""
		nRetorno := ::SaidaDados(SAIDA_TRANSACAO_NSUHOST, @cRetorno)
			
		If nRetorno <> 0
			Loop
		EndIf
		::oRetorno:cNsuAuto := AllTrim(cRetorno)
	
		//CODIGO DE AUTORIZACAO
		cRetorno := ""
		nRetorno := ::SaidaDados(SAIDA_TRANSACAO_CODIGOAUTORIZACAO, @cRetorno)
			
		If nRetorno <> 0
			Loop
		EndIf
	
		::oRetorno:cCodAuto := AllTrim(cRetorno) 

		//VALOR DA VENDA COM  DESCONTO
		cRetorno := ""
		nRetorno := ::SaidaDados(SAIDA_TRANSACAO_VALORTOTAL, @cRetorno)
			
		If nRetorno <> 0
			Loop
		EndIf
	
		::oRetorno:nVlrVndcDesc := VAL(cRetorno) 
		::oRetorno:nValorPgto :=   VAL(cRetorno) 
		
		//VALOR DA VENDA COM  DESCONTO
		cRetorno := ""
		nRetorno := ::SaidaDados(SAIDA_TRANSACAO_VALORDESCONTO, @cRetorno)
			
		If nRetorno <> 0
			Loop
		EndIf
		
			
	Exit
	EndDo
				
		
Return nRetorno


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบMetodo    ณGetComprovante   บAutor  ณVendas Clientes     บ Data ณ  12/11/08   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณObt้m o comprovante                    					        	 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        		 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณEXPC1 (1 - cFuncao) - Nome da fun็ใo TEF    	       				 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ													       			     บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method GetComprovante(cFuncao) Class LJCComPayGoMbl
	Local nRetorno		:= 0			//Retorno do metodo
	Local oParamsApi 		:= Nil		//Objeto do tipo LJCParamsAPI
	Local cRetorno 		:= ""		//Retorno	
	Local cTipoVia 		:= ""		//Tipo da Via
	Local lViaCliente 	:= .F.		//Via do Cliente
	Local lViaCaixa 		:= .F.		//Via do Caixa
	
	Default cFuncao := ""


	//Vias a Imprimir
	cRetorno := ""
	nRetorno := ::SaidaDados(SAIDA_TRANSACAO_VIASIMPRIMIR, @cTipoVia)		
	cTipoVia := Upper(Alltrim(cTipoVia))
	//VIA_NENHUMA - nenhuma via
	
/*	"VIA_CLIENTE" 
	"VIA_CLIENTE_E_ESTABELECIMENTO"
	"VIA_ESTABELECIMENTO"*/

If nRetorno =  0 .AND. cTipoVia  <> "VIA_NENHUMA"
		
	//Prepara os parametros de envio
	cRetorno := ""
	
	lViaCliente := At("CLIENTE", cTipoVia) > 0
	lViaCaixa := At("ESTABELECIMENTO", cTipoVia) > 0
	
	If cFuncao == "VENDA" .and. ::lCupomRed
		If lViaCliente
			oParamsApi := ::PrepParam({PAYGOMOBILE, SAIDA_TRANSACAO, SAIDA_TRANSACAO_COMPROVANTEREDUZIDOPORTADOR, cRetorno})
	
	    	cRetorno := ::EnviarCom(oParamsApi)
	    	nRetorno := Val(cRetorno)
	    EndIf
	    
	   If nRetorno <> 0
	   		::TratarRet(nRetorno, SAIDA_TRANSACAO)
	   		
	   Else
	   			If lViaCliente
	   				cRetorno := oParamsApi:Elements(3):cParametro   			
	   				::oRetorno:cViaCliente := cRetorno
	   			EndIf
			   
			   If lViaCaixa
			   
					oParamsApi := ::PrepParam({PAYGOMOBILE, SAIDA_TRANSACAO, SAIDA_TRANSACAO_COMPROVANTECOMPLETO, cRetorno})
				
				    cRetorno := ::EnviarCom(oParamsApi)
				    nRetorno := Val(cRetorno)
				    
				   If nRetorno <> 0
				   		::TratarRet(nRetorno, SAIDA_TRANSACAO)
				   		
				   Else
				   			cRetorno := oParamsApi:Elements(3):cParametro
				   			::oRetorno:cViaCaixa := cRetorno
				   EndIf			   
			   EndIf
			   
	 

	   EndIf
	  
   Else
   		If ::lViasDif
   			nRetorno := 0
	 		
	 		If lViaCliente
	 			oParamsApi := ::PrepParam({PAYGOMOBILE, SAIDA_TRANSACAO, SAIDA_TRANSACAO_COMPROVANTEDIFERENCIADOPORTADOR, cRetorno	})
		
		   		cRetorno := ::EnviarCom(oParamsApi)
		    	nRetorno := Val(cRetorno)
		   EndIf
		    
		   If nRetorno <> 0
		   		::TratarRet(nRetorno, SAIDA_TRANSACAO)
		   		
		   Else
		   		If lViaCliente
		   			cRetorno := oParamsApi:Elements(3):cParametro
		   			::oRetorno:cViaCliente := cRetorno
		   		EndIf 
				If nRet = 0 .AND. lViaCaixa
		 			oParamsApi := ::PrepParam({PAYGOMOBILE, SAIDA_TRANSACAO, SAIDA_TRANSACAO_COMPROVANTEDIFERENCIADOLOJA, cRetorno	})
		
		    		cRetorno := ::EnviarCom(oParamsApi)
		    		nRetorno := Val(cRetorno)
		    
				   If nRetorno <> 0
				   		::TratarRet(nRetorno, SAIDA_TRANSACAO)
				   		
				   Else
				   		cRetorno := oParamsApi:Elements(3):cParametro
				   		::oRetorno:cViaCaixa := cRetorno
						
					EndIf
				EndIf
		   EndIf  
	   
	   Else
			oParamsApi := ::PrepParam({PAYGOMOBILE, SAIDA_TRANSACAO, SAIDA_TRANSACAO_COMPROVANTECOMPLETO, cRetorno})
		
		    cRetorno := ::EnviarCom(oParamsApi)
		    nRetorno := Val(cRetorno)
		    
		   If nRetorno <> 0
		   		::TratarRet(nRetorno, SAIDA_TRANSACAO)
		   		
		   Else
		   			
		   			cRetorno := oParamsApi:Elements(3):cParametro
		   			If lViaCliente
		   				::oRetorno:cViaCliente := cRetorno
		   			EndIf
		   			If lViaCaixa
		   				::oRetorno:cViaCaixa := cRetorno
		   			EndIf
		   EndIf
	   
	   	
	   EndIf
	EndIf
    oParamsApi:Destroy()  
    oParamsApi := FreeObj(oParamsApi)
EndIf

return nRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบMetodo    ณRetornaAdm    บAutor  ณVendas Clientes บ Data ณ  26/02/2016 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o nome da Administradora Financeira              	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณEXPC1 (1 - cAdmin) - Nome da Administradora.	            	 บฑฑ
ฑฑบ			 ณEXPC2 (2 - cForma) - Forma de Pagamento		  		        	 บฑฑ
ฑฑบ			 ณEXPN1 (3 - nParcelas) - Numero de Parcelas  		        	 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ				                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method RetornaAdm(cAdmin, cForma, nParcelas) Class LJCComPayGoMbl
	Local aRetorno 		:= {}  //Retorno
	Local oTEF 			:= STBGetTef() //Objeto TEF
	Local aAdmin 			:= {} //Array de administradoras
	Local nPos 			:= 0 //Posicao
	
	
	Default cAdmin := ""
	Default cForma := ""
	Default nParcelas := ""
	
	If ValType(oTEF) == "O"
		aAdmin :=  oTEF:Administradoras() //Array de administradora
	EndIf
	
	aSort(aAdmin, , , { |a, b| a[7] +  a[2] + StrZero(a[4], 4) + StrZero(a[5], 4) < b[7] +  b[2] + StrZero(b[4], 4) + StrZero(b[5], 4)} )
	
	If  ( nPos := aScan( aAdmin, { |a|  cAdmin $  a[7] .AND. a[2] == cForma} ) )  > 0   
		Do While nPos <= Len(aAdmin)  .AND. cAdmin $ aAdmin[nPos, 7] .AND. aAdmin[nPos, 2] == cForma 
		 	If aAdmin[nPos, 4]  <= nParcelas .AND. aAdmin[nPos, 5] >=  nParcelas
				aAdd( aRetorno, aClone( aAdmin[nPos] ))     
		    EndIf
			nPos++
		EndDo
	Else
		//ordena pela SAE descri็ใo    
		aSort(aAdmin, , , { |a, b| a[3] +  a[2] + StrZero(a[4], 4) + StrZero(a[5], 4) < b[3] +  b[2] + StrZero(b[4], 4) + StrZero(b[5], 4)} )
		
		If  ( nPos := aScan( aAdmin, { |a|  cAdmin $  a[3] .AND. a[2] == cForma} ) )  > 0   
			Do While nPos <= Len(aAdmin)  .AND. cAdmin $ aAdmin[nPos, 3] .AND. aAdmin[nPos, 2] == cForma 
				If aAdmin[nPos, 4]  <= nParcelas .AND. aAdmin[nPos, 5] >=  nParcelas
					aAdd( aRetorno, aClone( aAdmin[nPos] ))
				EndIf
				nPos++
			EndDo
		EndIf
	EndIf   
	
	

Return aRetorno    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบMetodo    ณAguardaResp     บAutor  ณVendas Clientes     บ Data ณ  12/11/08   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAguarda a resposta do Pay&Go             					        	 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        		 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ													       			     บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method AguardaResp() Class LJCComPayGoMbl		    

	Local nRetorno	:= STATUS_PROCESSING			//Retorno do metodo
	Local oParamsApi 	:= Nil		//Objeto do tipo LJCParamsAPI
	Local cRetorno := ""		//Retorno da rotina

	Do While nRetorno == STATUS_PROCESSING 
			sleep(5000)
			oParamsApi := ::PrepParam({PAYGOMOBILE, STATUS_TRANSACAO, cRetorno})
		
		    cRetorno := ::EnviarCom(oParamsApi)
		    nRetorno := Val(cRetorno)
		    
	Enddo
	
	If nRetorno == 0

		oParamsApi := ::PrepParam({PAYGOMOBILE, SAIDA_TRANSACAO, SAIDA_TRANSACAO_NSULOCAL, cRetorno})
		
		cRetorno := ::EnviarCom(oParamsApi)
		nRetorno := Val(cRetorno)
	EndIf
	
    oParamsApi:Destroy()  
    oParamsApi := FreeObj(oParamsApi)
    
    
Return nRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบMetodo    ณDesfConf         บAutor  ณVendas Clientes     บ Data ณ  12/11/08   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAguarda a resposta do Pay&Go             					        	 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        		 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ													       			     บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method DesfConf() Class LJCComPayGoMbl
	Local nRetorno		:= 0		//Retorno do metodo
	Local oParamsApi 		:= Nil		//Objeto do tipo LJCParamsAPI
	Local cRetorno 		:= ""		//REtorno da rotina	
	Local cMensagem 		:= ""		//Mensagem da rotina
	Local aTransac 		:= {}		//Transacoes
	Local cParam 			:= ""		//Parametros

	Do While nRetorno == 0
	
		oParamsApi := ::PrepParam({PAYGOMOBILE, INICIA_TRANSACAO , "CANCELAMENTO"})
	
	    cRetorno := ::EnviarCom(oParamsApi)
	    nRetorno := Val(cRetorno)
	    
	    If nRetorno <> 0
	    	::TratarRet(nRetorno, INICIA_TRANSACAO)
			Loop
		EndIf
		
		If !Empty(::oTransacao:cAutoriz)
			nRetorno := ::EntradaDados("informaCodigoAutorizacaoOriginal",::oTransacao:cAutoriz )
			
			If nRetorno <> 0
				Loop
			EndIf
		EndIf

		//Nใo informa Data/Hora, pois nใo localiza a transa็ใo TEF
		::oTransacao:dData := CtoD("") 
		If !Empty(::oTransacao:dData)	

			If Empty(::oTransacao:dData)
				::oTransacao:dData := Date()
			EndIf
			nRetorno := ::EntradaDados("informaDataHoraTransacaoOriginal", DtoS(::oTransacao:dData) + " " + StrTran(::oTransacao:cHora, ":"))
			
			If nRetorno <> 0
				Loop
			EndIf
		EndIf
		
		If !Empty(::oTransacao:cNsuAuto)
	
			nRetorno := ::EntradaDados("informaNsuTransacaoOriginal",::oTransacao:cNsuAuto )
			
			If nRetorno <> 0
				Loop
			EndIf
		EndIf
	
		If ::oTransacao:nValor > 0	
			nRetorno := ::EntradaDados("informaValorTotal", AllTrim(StrTran(TransForm(::oTransacao:nValor, "@E 999999.99"), ",", "")))
			
			If nRetorno <> 0
				Loop
			EndIf
		EndIf
					
		oParamsApi := ::PrepParam({PAYGOMOBILE, REALIZA_TRANSACAO , cParam})
							
	    cRetorno := ::EnviarCom(oParamsApi)
	    nRetorno := Val(cRetorno)
	    
	    If nRetorno <> 0// DEU ERRO BLUETOOH E RETORNOU 0
	    	::TratarRet(nRetorno, REALIZA_TRANSACAO)
	    	Loop
	    EndIf
								
		nRetorno := ::AguardaResp()
		
	    If nRetorno <> 0
	    	::TratarRet(nRetorno, REALIZA_TRANSACAO)
	    	Loop
	    EndIf
	
		cParam := ""
		nRetorno := ::SaidaDados(SAIDA_TRANSACAO_RESULTADOTRANSACAO, @cParam)
	
		nRetorno := ::TrataCampo(cFuncao)
		If nRetorno <> 0
			Loop
		EndIf					
	
		//mENSAGEM
		cParam := ""
		nRetorno := ::SaidaDados(SAIDA_TRANSACAO_MENSAGEMRESULTADO, @cParam)
		
		cMensagem := cParam
										
		If nRetorno <> 0
			Loop
		EndIf	
	
	
		nRetorno := ::SaidaDados(SAIDA_TRANSACAO_RESULTADOTRANSACAO, @cParam)
																	
		::ExibirMsg(AllTrim(cMensagem) + "["+cParam+"]")
		
	  	If nRetorno == 0
		 	aTransac := Self:LerArqPend()
		    
		    Self:AtuStatus(@aTransac, ::oTransacao:cNsu, _DISCADO_CANCELADA)
		    Self:GravarArqpend(aTransac)
		EndIf

		
		Exit

    
    EndDo
    
    
    oParamsApi:Destroy()  
	oParamsApi := FreeObj(oParamsApi)
    	
Return  ( nRetorno == 0)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLerArqPend	 บAutor  ณVendas CRM       บ Data ณ  28/01/2013    บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLer Arquivo de Transacoes Pendentes                           บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณEXPC1 (1 - cStatus) - Status da Transacao .	            	   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณEXPA1  - Transacoes                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Method LerArqPend(cStatus) Class LJCComPayGoMbl
	Local oArqNcncnf		:= LJCArquivo():New("" + PG_ARQUIVO) 	// Objeto resp. p guarda resumo das trans
	Local aTransac		:= {} 	//Array de transacoes
	Local nCount			:= 0   //contador
	Local nLinhas			:= 0   //Linhas
	Local oArquivo		:= NIL //Objeto Arquivo 
	Local aTmp				:= {}	//Array Temporario
    
	Default cStatus := ""
	
				
	// caso nao existi arquivo, cria
	If oArqNcncnf:Existe()
	
		oArqNcncnf:Abrir()
		oArquivo := oArqNcncnf:Ler()

	    nLinhas	    :=  oArquivo:Count()
	
		For nCount := 1 To nLinhas
		
			If !Empty(oArquivo:Elements(nCount):cLinha) 
			
				aTmp :=  StrTokArr(AllTrim(oArquivo:Elements(nCount):cLinha ), ";")  
				
				If Empty(cStatus) .OR. aTmp[_PG_STATUS] == cStatus
		    		aAdd(aTransac, aTmp)
		    		
		    		::GravarLog("Arquivo de controle lido com sucesso " + oArquivo:Elements(nCount):cLinha)
		    		
		    	EndIf
				
			ElseIf Empty(cStatus) 
				aAdd(aTransac, aTmp)
			EndIf
						
					
		Next nCount
		
		oArqNcncnf:Fechar()  
		
		FreeObj(oArquivo)    
		                   
    EndIf 
    
    FreeObj(oArqNcncnf)
    
Return aTransac 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCriaBck		 บAutor  ณVendas CRM       บ Data ณ  29/10/09   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria Back de resposta 	                                      บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณEXPC1 (1 - cStatus) - Status do Backup.	              	   บฑฑ
ฑฑบ			 ณEXPC2 (2 - cIdPend) - Id da Transa็ใo    		  	  	      	 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method CriarBck(cStatus, cIdPend)	Class LJCComPayGoMbl

	Local oArqNcncnf	:= LJCArquivo():New("" + PG_ARQUIVO) 	// Objeto resp. p guarda resumo das trans
	Local aTransac		:= {} //Array de transacoes
	
	Default cStatus := ""
	Default cIdPend := ""
	
	//Ler arquivos com transacoes pendentes
	aTransac := Self:LerArqPend()
	
	If !Self:AtuStatus(@aTransac, ::oRetorno:cNsuSitef, cStatus)
		aAdd( aTransac, {  ALLTRIM(STR(Self:oTransacao:nCupom)) ,;   //1
		 				 ::oRetorno:cNsuSitef,;    //2
		 				 ::oRetorno:cCodAuto,;    //3
		 				 DtoC(::oRetorno:dData),;    //4
		 				 ::oRetorno:cHora,;    //5
		 				 AllTrim(StrTran(TransForm(::oTransacao:nValor, "@E 999999.99"), ",", "")),;    //6  
					     cStatus			 ,; //7
					     cIdPend,; //8
					     ::oRetorno:cNsuAuto})  //9
	EndIf
		
    Self:GravarArqpend(aTransac)
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณApaga arquivo de respostasณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
	FreeObj(oArqNcncnf)


Return .T.



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLocArqPend	 บAutor  ณVendas CRM       บ Data ณ  28/01/2013    บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLocaliza Arquivo de Transacoes Pendentes                      บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณEXPA1 (1 - aTransac) - Array de Transacoes.	            	   บฑฑ
ฑฑบ			 ณEXPC1 (2 - cNsu) - NSU da Transa็ใo    		  	     	        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณEXPN1  - Posicao do Arquivo                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 

Method LocArqPend(aTransac, cNsu) Class LJCComPayGoMbl  

	Local nPos :=  0
		
	Default aTransac := {}
	Default cNsu := ""
	
	nPos :=  aSCan(aTransac, {|c| c[2] == cNsu})

Return nPos     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAtuStatus   	 บAutor  ณVendas CRM       บ Data ณ  28/01/2013 บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza o Status de Transacoes Pendentes                     บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณEXPA1 (1 - aTransac) - Array de Transacoes.	            	   บฑฑ
ฑฑบ			 ณEXPC1 (2 - cNsu) - NSU da Transa็ใo    		  	     	        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณEXPL1  - Atualizado                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Method AtuStatus(aTransac, cNsu, cStatus) Class LJCComPayGoMbl
	Local lAtu := .F.
	Local nPos := Self:LocArqPend(aTransac, cNsu)
	
	Default aTransac := {}
	Default cNsu := ""
	Default cStatus := ""
	
	If nPos > 0
		aTransac[nPos, _PG_STATUS] := cStatus 
		lAtu := .T.
	EndIf

Return lAtu


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGravarArqpend()บAutor  ณVendas CRM       บ Data ณ  28/01/2013 บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava o arquivo de Transacoes Pendentes                     บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณEXPA1 (1 - aTransac) - Array de Transacoes.	            	   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Method GravarArqpend(aTransac) Class LJCComPayGoMbl      

	Local oArqNcncnf	:= LJCArquivo():New("" + PG_ARQUIVO) 	// Objeto resp. p guarda resumo das trans
	Local nCount		:= 0   //Contador
	Local nLinhas		:= 0  //Linhas
	Local cTemp			:= ""  //temporario
	Local nLinha		:= 0   //Linha
	Local nC			:= 0  //contador
	Local cVirgula		:= ";" //Delimitador
	

	Default aTransac := {}
	
	If oArqNcncnf:Existe()   
		oArqNcncnf:Apagar()
	EndIf 
	
	nLinhas := Len(aTransac)
	
	oArqNcncnf:Criar()  
	
	For nCount := 1 to nLinhas
		
		nLinha := Len(aTransac[nCount])   
		
		cTemp := ""
		
		For nC := 1 to nLinha
			cTemp := cTemp + IIF(Empty(aTransac[nCount, nC]), space(1), aTransac[nCount, nC])  + cVirgula
		Next nC  
		
	
		oArqNcncnf:Escrever(cTemp)
		
		::GravarLog("Arquivo de controle gravado com sucesso (Cupom: " + aTransac[nCount, 01] + " ; Data: " + aTransac[nCount, 04] + " ; Hora: " + aTransac[nCount, 05] + " ; NSU: " + aTransac[nCount, 02] + " ; Autoriz: " + aTransac[nCount, 03] + ")")
		
	
	Next nCount
	
	oArqNcncnf:Fechar()

	
	FreeObj(oArqNcncnf)
	
Return 
