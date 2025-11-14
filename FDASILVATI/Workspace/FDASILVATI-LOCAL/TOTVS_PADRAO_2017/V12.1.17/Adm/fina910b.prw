#INCLUDE "FINA910B.ch"
#Include "Protheus.ch"             
#Include "ApWizard.ch"
#include "fileio.ch"

//Tipos de Log
#Define LOG_ERRO STR0017 //"Erro"
#Define LOG_INFO STR0001 //"Informativo"

//Header do Arquivo de Conciliacao do Sitef
#Define HD_TPREG 1			//Tipo de Registro
#Define HD_DTARQ 2			//Data do Arquivo
#Define HD_HRARQ 3			//Hora do Arquivo
#Define HD_DTINI 4			//Data Inicial do Periodo
#Define HD_DTFIM 5			//Data Final do Periodo
#Define HD_VSARQ 6			//Versao do Arquivo
#Define HD_CODRD 7			//Codigo de Identificacao de Rede
#Define HD_SQARQ 8			//Numero sequencial do arquivo
#Define HD_SQREG 9			//Numero sequencial do registro
#Define HD_TOTRG 9			//Total de Campos do Heade

//Detalhes do Arquivo de Conciliacao do Sitef - Crédito
#Define DT_TPREG 01			//V01 - Tipo de Registro
#Define DT_IDTRA 02			//V02 - Identificador da Transação
#Define DT_ESTAB 03			//V03 - Código do Estabelecimento
#Define DT_DTVND 04			//V04 - Data da venda
#Define DT_NRESU 05			//V05 - Numero do Resumo
#Define DT_NCOMP 06			//V06 - Numero do Comprovante
#Define DT_NSUST 07			//V07 - NSU do SiTef
#Define DT_NCART 08			//V08 - Numero do Cartão
#Define DT_VLBRT 09			//V09 - Valor Bruto
#Define DT_TOTPA 10			//V10 - Total Parcelas
#Define DT_VLLIQ 11			//V11 - Valor Líquido
#Define DT_VLORG 12			//V12 - Valor Original
#Define DT_DTCRD 13			//V13 - Data Crédito	
#Define DT_DTORG 14			//V14 - Data Crédito	
#Define DT_NPARC 15			//V15 - Numero da Parcela
#Define DT_TPPRO 16			//V16 - Tipo Produto
#Define DT_CAPTU 17			//V17 - Captura
#Define DT_IDRED 18			//V18 - Código Ident. Rede
#Define DT_CDBCO 19			//V19 - Código do Banco
#Define DT_CDAGE 20 		//V20 - Código da Agencia
#Define DT_CDCC  21			//V21 - Numero da Conta Corrente
#Define DT_VLCOM 22			//V22 - Valor da Comissão
#Define DT_VLTXS 23			//V23 - Valor da Taxa de Serviço
#Define DT_LJSIT 24			//V24 - CodLojaSiTef
#Define DT_AUTOR 25			//V25 - Código de Autorização
#Define DT_CFISC 26			//V26 - Cupom fiscal
#Define DT_CBAND 27			//V27 - Codigo da bandeira
//Para versao 2.0
#Define DT_SQREG 28			//V28 - Seq. do Registro no Arquivo
#Define DT_TOTRG 28			//Total de Campos do Trailer
//Para versao 3.0
#Define DT_DTSIT 28			//V28 - Data Venda Sitef
#Define DT_HRSIT 29			//V29 - Hora Venda Sitef
#Define DT_SQRE3 30			//V28 - Seq. do Registro no Arquivo
                                                                                                                   
//Detalhes do Arquivo de Conciliacao do Sitef - Venda
#Define V_DT_TPREG 01			//V01 - Tipo de Registro
#Define V_DT_IDTRA 02			//V02 - Identificador da Transação
#Define V_DT_ESTAB 03			//V03 - Código do Estabelecimento
#Define V_DT_DTVND 04			//V04 - Data da venda
#Define V_DT_NRESU 05			//V05 - Numero do Resumo
#Define V_DT_NCOMP 06			//V06 - Numero do Comprovante
#Define V_DT_NSUST 07			//V07 - NSU do SiTef
#Define V_DT_NCART 08			//V08 - Numero do Cartão
#Define V_DT_VLBRT 09			//V09 - Valor Bruto
#Define V_DT_TOTPA 10			//V10 - Total Parcelas
#Define V_DT_VLLIQ 11			//V11 - Valor Líquido
//#Define V_DT_VLORG 12			//V12 - Valor Original
#Define V_DT_DTCRD 12			//V13 - Data Crédito	
//#Define V_DT_DTORG 14			//V14 - Data Crédito	
#Define V_DT_NPARC 13			//V15 - Numero da Parcela
#Define V_DT_TPPRO 14			//V16 - Tipo Produto
#Define V_DT_CAPTU 15			//V17 - Captura
#Define V_DT_IDRED 16			//V18 - Código Ident. Rede
#Define V_DT_CDBCO 17			//V19 - Código do Banco
#Define V_DT_CDAGE 18 		   //V20 - Código da Agencia
#Define V_DT_CDCC  19			//V21 - Numero da Conta Corrente
#Define V_DT_VLCOM 20			//V22 - Valor da Comissão
#Define V_DT_VLTXS 21			//V23 - Valor da Taxa de Serviço
#Define V_DT_LJSIT 22			//V24 - CodLojaSiTef
#Define V_DT_AUTOR 23			//V25 - Código de Autorização
#Define V_DT_CFISC 24			//V26 - Cupom fiscal
#Define V_DT_CBAND 25			//V25 - Código da Bandeira
//Para versao 2.0
#Define V_DT_SQREG 26			//V27 - Seq. do Registro no Arquivo
#Define V_DT_TOTRG 26			//Total de Campos do Trailer
//Para versao 3.0
#Define V_DT_DTSIT 26			//V26 - Data Venda Sitef
#Define V_DT_HRSIT 27			//V27 - Hora Venda Sitef
#Define V_DT_SQRE3 28			//V28 - Seq. do Registro no Arquivo


//Trailer do Arquivo de Conciliacao do Sitef
#Define TR_TPREG 1			//Tipo de Registro
#Define TR_SQREG 2			//Numero sequencial do registro
#Define TR_TOTRG 2			//Total de Campos do Trailer

//-------- Arquivo de Conciliacao Direcao

#Define DI_CODEST 	01		//01 - Codigo Empresa
#Define DI_CODLOJ 	02		//02 - Codigo Loja
#Define DI_CODRED 	03		//03 - Codigo Ident. Rede
#Define DI_DTTEF  	04		//04 - Data da venda
#Define DI_HRTEF  	05		//05 - Hora da venda
#Define DI_NSUTEF 	06		//06 - NSU do SiTef
#Define DI_NUCOMP 	07      //07 - NSU REDE
#Define DI_TPPROD 	08      //08 - Tipo Operacao   
#Define DI_DESCOP 	09		//09 - Descricao Operacao
#Define DI_CODPDV 	10		//10 - Codigo PDV
#Define DI_ESTTRA 	11		//11 - Estado da Transacao
#Define DI_RESPTRA 	12 		//12 - Codigo Resposta da Transacao
#Define DI_NUCART 	13		//13 - NRO Cartao 
#Define DI_VLRVND   14		//14 - Valor Venda
#Define DI_DTPREVL  15 		//15 - Data Prevista Pagto Loja
#Define DI_DTPREVR  16		//16 - Data Prevista Pagto Rede
#Define DI_PARCEL   17		//17 - Numero da Parcela
#Define DI_TOTPARC  18		//18 - Total Parcelas
#Define DI_VLRPARC  19		//19 - Valor da Parcela  
#Define DI_VLCOM	20		//20 - Valor Comissao
#Define DI_VLLIQ	21 		//21 - Valor Liquido
#Define DI_NURESU   22		//22 - Numero RO
#Define DI_CAPTUR	23		//23 - Capturada
#Define DI_DTANT	24		//24 - Data Antecipação
#Define DI_VLRANT   25		//25 - Valor Antecipacao
#Define DI_NROOA	26 		//26 - NRO_OA
#Define DI_DTDEP	27      //27 - Data Deposito Rede
#Define DI_TPARQ	28		//28 - Tipo de arquivo
#Define DI_ORIGEM	29		//29 - Origem da transação, cadastrada na tela de terminais
//Detalhes do Arquivo de Antecipacao do Sitef 
#Define 100_TPREG 01			//V01 - Tipo de Registro
#Define 100_ESTAB 02			//V02 - Código do Estabelecimento
#Define 100_LJSIT 03			//V03 - CodLojaSiTef
#Define 100_NRESU 04			//V04 - Numero do Resumo
#Define 100_DTANT 05			//V05 - Data de credito antecipada
#Define 100_VLPG	06			//V06 - Valor Liquido Pago
#Define 100_IDRED 07			//V07 - Código Ident. Rede
#Define 100_NPARC 08			//V08 - Numero da Parcela a ser antecipada 
#Define 100_DTCRE 09			//V09 - Data de Credito Original
#Define 100_VLLIQ 10			//V10 - Valor Líquido antes da antecipacao
#Define 100_CDBCO 11			//V11 - Código do Banco
#Define 100_CDAGE 12 			//V12 - Código da Agencia
#Define 100_CDCC  13			//V13 - Numero da Conta Corrente
#Define 100_RESUN 14			//V14 - Codigo Resumo Unico
#Define 100_SQREG 15			//V15 - Seq. do Registro no Arquivo

//Detalhes do Arquivo de Antecipacao do Sitef 
#Define 200_TPREG 01			//V01 - Tipo de Registro
#Define 200_IDTRA 02			//V02 - Identificador de Transacao
#Define 200_ESTAB 03			//V03 - Código do Estabelecimento 
#Define 200_DTVND 04			//V04 - Data da venda
#Define 200_NRESU 05			//V05 - Numero do Resumo
#Define 200_NCOMP 06			//V06 - Numero do Comprovante   
#Define 200_NSUST 07			//V07 - NSU do SiTef
#Define 200_NCART 08			//V08 - Numero do Cartão
#Define 200_VLBRT 09			//V09 - Valor Bruto
#Define 200_TOTPA 10			//V10 - Total Parcelas
#Define 200_TPPRO 11			//V11 - Tipo Produto
#Define 200_CAPTU 12			//V12 - Captura 
#Define 200_IDRED 13			//V13 - Código Ident. Rede    
#Define 200_LJSIT 14			//V14 - CodLojaSiTef
#Define 200_AUTOR 15			//V15 - Código de Autorização
#Define 200_CFISC 16			//V16 - Cupom fiscal
#Define 200_CBAND 17			//V17 - Código da Bandeira
#Define 200_SQREG 18			//V18 - Seq. do Registro no Arquivo
                                              
Static nTamEmis 	:= TamSX3("E1_EMISSAO")[1]
Static nTamParc 	:= TamSX3("E1_PARCELA")[1]
Static nTamTEF 		:= TamSX3("E1_NSUTEF")[1]
Static nTamTPE1 	:= TamSX3("E1_TIPO")[1]    
Static nFIFParc		:= TamSX3("FIF_PARCEL")[1]  
Static nTamNSU		:= TamSX3("FIF_NSUTEF")[1]
Static nTamDtVnd	:= TamSX3("FIF_DTTEF")[1]  

//---------------------------------------------------------------------------------------------------------------

//Detalhes do Arquivo de Conciliacao do Sitef - Crédito
Static nPosSqReg 	:= 0 		//Seq. do Registro no Arquivo
Static nPosToReg 	:= 0		//Total de Campos do Trailer

//Detalhes do Arquivo de Conciliacao do Sitef - Venda
Static nVPosSqReg 	:= 0		//Seq. do Registro no Arquivo
Static nVPosToReg 	:= 0		//Total de Campos do Trailer

Static cVerCon		:= ""
Static oParamFil    := Nil		//Objeto do tipo LJCHasheTable com as filiais cadastradas nos parametros 
Static aCompSA1		:= {}
Static aCompSA6		:= {} 

Static lFin910Fil	:= (ExistBlock("FIN910FIL")) //PE para seleção de filiais.
Static lFinFif 		:= (ExistBlock("FINFIF")) //PE para Gravação de campos Extras na FIF 
Static _oFINA910B //Objeto para receber comandos da classe FwTemporaryTable
Static _oImp200B //Objeto para receber comandos da classe FwTemporaryTable, para registro do tipo 200

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³FINA910B  ³ Autor ³ Rafael Rosa da Silva  ³ Data ³05/08/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ CSA              ³Contato ³ 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Rotina que importa os Arquivos do SITEF e D-TEF   		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function FINA910B()

	Local oWizard	:= Nil		//Objeto matriz 
	Local oCamArq	:= Nil		//Objeto do caminho do arquivo
	Local cCamArq	:= ""		//variavel do caminho do arquivo
	Local lOk		:= .F.		//Variavel que verifica se o procedimento foi executado com um Finalizar

	Private lEnd 	:= .T.
	
	DEFINE WIZARD oWizard TITLE STR0002 HEADER STR0003;			//"STR0002 Conciliação TEF"	### STR0003 "Wizard utilizado para importacao de arquivos de conciliação TEF"                                                                                                                                                                                                                                                                                                                                                                                                                                                   
			MESSAGE "";
			TEXT STR0004;										//"Esta rotina tem por objetivo importar os arquivos de conciliação TEF" 
			PANEL NEXT {|| .T. } FINISH {|| .T. };

		// Painel da selecao do arquivo
		CREATE PANEL oWizard HEADER STR0005;					//"Dados conciliação"
			MESSAGE STR0006;									//"Selecione o arquivo de integração de conciliação do SITEF"
			PANEL BACK {|| .T. } NEXT {|| A910ExtArq(cCamArq) } FINISH {|| .T. } EXEC {|| .T. }

			@ C(005),C(005) Say STR0007 			  Size C(051),C(008) COLOR CLR_BLACK PIXEL OF oWizard:oMPanel[2]				//"Arquivo"
			@ C(004),C(055) MsGet oCamArq Var cCamArq Size C(105),C(009) COLOR CLR_BLACK PIXEL OF oWizard:oMPanel[2]

			@ C(004),C(162) Button STR0008 Size C(037),C(009) Action A910BscArq(@cCamArq,@oCamArq) PIXEL OF oWizard:oMPanel[2]	//"&Procurar"

		// Painel da importacao do arquivo e finalizacao do processo
		CREATE PANEL oWizard HEADER STR0009;					//"Finalizar"
			MESSAGE STR0010;									//"Para confirmar a importação do arquivo de conciliação do SITEF clique em Finalizar ou clique em Cancelar para sair da rotina"
			PANEL BACK {|| .T. } FINISH {|| lOk := .T. } EXEC {|| .T.}

	ACTIVATE WIZARD oWizard CENTERED

	If lOk
		//Ponto de Entrada para substituir a importacao do arquivo padrao de Conciliacao do SITEF
		If (ExistBlock("F910PROC"))
			Processa({|| U_F910PROC(cCamArq) },STR0011)				//"Processando..."
		Else
			Processa({|lEnd| A910VldArq(cCamArq,@lEnd) },STR0011, ,@lEnd)				//"Processando..."
		EndIf
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A910VldArqºAutor  ³Rafael Rosa da Silvaº Data ³  08/11/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function A910ExtArq(cCamArq)

	Local lRet := .T.

	If Empty(cCamArq)
		MsgInfo(STR0012)							//"Para continuar é necessario a pesquisa do arquivo"
		lRet := .F.
	ElseIf !File(cCamArq)
		MsgInfo(STR0013 + cCamArq + STR0014)		//"Arquivo "	### " nao encontrado!"
		lRet := .F.
	EndIf

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A910BscArqºAutor  ³Rafael Rosa da Silvaº Data ³  08/11/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A910BscArq(cCamArq,oCamArq)

	Local cType := OemToAnsi(STR0015) + "(*.csv) |*.csv|"													//"Arquivos CSV"

	cCamArq := Upper(Alltrim(cGetFile(cType ,STR0016,0,,.F.,GETF_LOCALHARD + GETF_NETWORKDRIVE)))			//"Selecione o Arquivo"
	oCamArq:Refresh()

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A910GrvArqºAutor  ³Rafael Rosa da Silvaº Data ³  08/11/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function A910VldArq(cCamArq, lEnd)

	Local lRet			:= .T.		//Variavel de controle do retorno 
	Local cLinha		:= ""		//variavel de leitura da linha
	Local nSeq			:= 1		//Variavel que verifica se a sequencia do arquivo esta correta
	Local aLinha		:= {}		//Array contendo todos os Registros ja desmembrados
	Local lTemHead		:= .F.		//Variavel que verifica se existe o registro Header
	Local lTemVnd		:= .F.		//Variavel que verifica se existe o registro Venda
	Local lIncVnd		:= .T.		//Variavel que verifica se inclue ou nao registro Venda
	Local lFirst		:= .T.		//Variavel que estancia a existencia de Detalhes da Venda somente uma vez
	Local lTemRod		:= .F.		//Variavel que verifica se existe o registro Trailer
	Local aDados		:= {}		//Variavel que guarda as informacoes de campos e os valores que deverao ser gravados nele
	Local aLog			:= {}		//Array contendo as mensagens de nao conformidade do arquivo
	Local nRegExist		:= 0		//Verifica se foi escolhida uma opcao para registros ja existentes no tratamento do Detalhes do Arquivo
	Local cNSUSitef		:= ""		//Variavel Auxiliar para montagem do indice com os espacos do tamanho do campo
	Local cParcela		:= ""		//Variavel Auxiliar para montagem do indice com os espacos do tamanho do campo
	Local _cConta   	:= ""       //Variavel _cConta
	Local cParc     	:= ""		//Variavel cParc
	Local cNPARC		:= ""       //Variavel cNPARC
	Local cEstab		:= ""       // Variavel para pesquisar o codigo do estabelecimento
	Local cIdRed		:= ""		// Variavel para pesquisar o codigo da operadora
	Local cCodLoj   	:= ""       //Variavel cCodLoj
	Local cCodBan		:= ""		//Codigo da bandeira 
	Local nFator 		:= 1
	Local dHoje			:= dTos(Date()) 
	Local cMsFilAnt 	:= ""
	Local cMsFil    	:= ""
	Local cParc     	:= ""       //Variavel cParc
	Local cCodBan		:= ""		//Codigo da bandeira
	Local aCampos		:= {}
	Local aTam     		:= {}
	Local cArqTrab		:=	""
	Local cIndTmp  		:=	""
	Local cNome			:= ""   
	Local cChave		:=	""
	Local cArqReg100	:= "TMP100"
	Local cArqReg200	:= "TMP200"
	Local aParc			:= {}
	Local nI			:= 0                      
	Local nEx1			:= 0
	Local nEx2			:= 0
	Local cFilFif    	:= ""
	Local cChaveTmp 	:= ""
	Local cChaveAnt 	:= ""
	Local aDfif 		:= {}
	Local cValliq		:= ""
	Local cChavNSUST	:= ""
	
	Private cSeqFIF  	:= ""		//Sequencial da tabela FIF
	Private nTamNSUTEF 	:=  TamSX3("FIF_NSUTEF")[1]
	Private nTamParcel 	:= TamSX3("FIF_PARCEL")[1]
	Private nTamCodEst 	:= TamSX3("FIF_CODEST")[1]
	Private nTAmCodRed 	:= TamSX3("FIF_CODRED")[1]
	Private nTAmCodFil 	:= TamSX3("FIF_CODFIL")[1]
	Private nDecTxServ 	:= TamSX3("FIF_TXSERV")[2]
	Private nDecVlBrut 	:= TamSX3("FIF_VLBRUT")[2]
	Private nDecVlliq  	:= TamSX3("FIF_VLLIQ")[2]
	Private nDecVlCom 	 := TamSX3("FIF_VLCOM")[2]
	
	aCampos := {}
	AADD(aCampos,{"CODEST"  ,"C",15,0})    
	AADD(aCampos,{"CODLOJ"  ,"C",8,0})    
	AADD(aCampos,{"NRORES"  ,"C",15,0})    
	aTam:=TamSX3("E1_EMISSAO")
	AADD(aCampos,{"DTANTEC" ,"C",8,0})
	aTam:=TamSX3("E1_VALOR")
	AADD(aCampos,{"VRANT"   ,"N",aTam[1],aTam[2]})
	AADD(aCampos,{"PARC"    ,"C",2,0})    
	AADD(aCampos,{"DTCRED" ,"C",8,0})
	aTam:=TamSX3("E1_VALOR")
	AADD(aCampos,{"VRORIG"   ,"N",aTam[1],aTam[2]})
	AADD(aCampos,{"CODBCO"  ,"C",6,0})    
	AADD(aCampos,{"CODAG"   ,"C",6,0})    
	AADD(aCampos,{"CODCTA"  ,"C",15,0})      			
	AADD(aCampos,{"RESUN"   ,"C",22,0})

	//Deleta a tabela temporária no banco, caso já exista
	If(_oFINA910B <> NIL)
		_oFINA910B:Delete()
		_oFINA910B := NIL
	EndIf
	
	//Cria tabela temporária no banco de dados 
	_oFINA910B := FwTemporaryTable():New(cArqReg100)
	_oFINA910B:SetFields(aCampos)
	_oFINA910B:AddIndex("1", {"CODEST","CODLOJ","NRORES"})
	_oFINA910B:Create()
	
	//Tabela temporária para o registro 200 
	
	aFields := {}
	aAdd( aFields, { "CODEST", "C", 15, 0 } )
	aAdd( aFields, { "CODLOJ", "C", 8, 0 } )	
	aAdd( aFields, { "NURESU", "C", 15, 0 } )
	aAdd( aFields, { "DTVEND", "C", 8, 0 } )
	aAdd( aFields, { "NSUTEF", "C", 12, 0 } )
	aAdd( aFields, { "VLR200", "N", TamSX3('FIF_VLBRUT')[1], TamSX3('FIF_VLBRUT')[2] } )
	aAdd( aFields, { "CUPOM", "C", 20, 0 } )
	aAdd( aFields, { "DTSITEF", "C", 8, 0 } )
	aAdd( aFields, { "PARC"	, "C", 2, 0 } )
	aAdd( aFields, { "KEYFIF", "C", TamSX3( "FIF_FILIAL" )[1] + TamSX3( "FIF_DTCRED" )[1] + TamSX3( "FIF_NSUTEF" )[1] + TamSX3( "FIF_PARCEL" )[1], 0 } )
	
	//Deleta a tabela temporária no banco, caso já exista
	If(_oImp200B <> NIL)
		_oImp200B:Delete()
		_oImp200B := NIL
	EndIf
	
	//Cria tabela temporária no banco de dados 
	_oImp200B := FwTemporaryTable():New(cArqReg200)
	_oImp200B:SetFields(aFields)
	_oImp200B:AddIndex("1", {"CODEST","CODLOJ","NURESU"})
	_oImp200B:Create()
	
	/*======================================\
	|Estrutura do Array aLog				|
	|---------------------------------------|
	|aLog[n][1] -> Linha da Ocorrencia		|
	|aLog[n][2] -> Tipo da Ocorrencia		|
	|aLog[n][1] -> Descricao da Ocorrencia	|
	\======================================*/
	ConoutR("Conciliador TEF - FINA910B - A910VldArq - INICIO IMPORTANDO ARQUIVO - " + DToC(Date()) + " - Hora: " + TIME())
	If !LockByName( "FINA910B"+cEmpAnt, .F. , .F. )
		MsgStop(STR0059,"FINA910B" )//"Esta rotina está sendo utilizada por outro usuário. Tente novamente mais tarde."
		Return
    EndIf

	//Carrega as filiais cadastradas no parametro MV_EMPTEF
	A910CarFil()

	dbSelectArea("FIF")
	dbSetOrder(5)	//FIF_FILIAL+FIF_DTTEF+FIF_NSUTEF+FIF_PARCEL+FIF_CODLOJ+FIF_DTCRED+FIF_SEQFIF

    nHdlFile := FT_FUse(cCamArq)
	nRecCount := FT_FLASTREC()
	fClose(nHdlFile)
	FT_FUSE()
	
	nHdlFile := fOpen(cCamArq)
	//se arquivo tiver mais de 2 mil registros realiza o commit e atualização de tela a cada 1000               
	If nRecCount > 2000
		nFator := 1000
	EndIf

	ProcRegua(nRecCount/nFator )
	nTam := 1000


	If !(nHdlFile == -1) 

		//inicia transacao  -- somente na leitura do arquivo texto eh permitido abortar
		//                     transacao existe pq em algum momento ele deleta registro na tabela FIF
		BeginTran()   
		While fReadLn(nHdlFile,@cLinha,nTam)

			If nSeq%nFator = 0
				IncProc(STR0060 + "(" + AllTrim(Str(nSeq)) + "/" + AllTrim(Str(nRecCount /*FT_FLASTREC()*/)) + ")")			//"Processando..."
		    EndIf			
			//caso usuario aborte pressionando botao cancelar
			If lEnd .And. Aviso( "Atencao","Abortar Processamento ?", {"Sim","Nao"} ) == 1 
				DisarmTransaction()
				MsUnLockAll() 
				Return
			Else
				lEnd := .F.
			EndIf

			If Empty(cLinha)
				Loop
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Retira as aspas duplas e troca por espaco em branco³
			//³senao a funcao strtokarr nao traz a coluna         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cLinha	:= StrTran(cLinha,'""'," ")

			//Retira os caracteres especiais, no caso o " que separa os registros
			cLinha	:= StrTran(cLinha,'"',"")

			//Transforma a linha em um array com todos os registros
			aLinha	:= StrToKArr(cLinha,";")

			If Alltrim(aLinha[1]) == "0"						//Cabeçalho do arquivo
				lTemHead := .T.

				If Len(aLinha) == HD_TOTRG
					//Verifico se as versoes dos arquivos sao homologadas
					If Alltrim(aLinha[HD_VSARQ]) <> "V2.0" .AND. Alltrim(aLinha[HD_VSARQ]) <> "V3.0" .AND. Alltrim(aLinha[HD_VSARQ]) <> "V3.6"
						aAdd(aLog,{	Alltrim(aLinha[HD_SQREG]),;
									LOG_INFO,;
									STR0018 + Alltrim(aLinha[HD_VSARQ]) + STR0019})			//"Versao do arquivo("	### ") divergente das homologadas(V2.0 e V3.0)"
					EndIf

					cVerCon := Alltrim(aLinha[HD_VSARQ])

					If cVerCon == "V2.0"
						//Detalhes do Arquivo de Conciliacao do Sitef - Crédito
						nPosSqReg 	:= 27 			//V27 - Seq. do Registro no Arquivo
						nPosToReg 	:= 27			//Total de Campos do Trailer
					Else
						//Detalhes do Arquivo de Conciliacao do Sitef - Crédito
						nPosSqReg 	:= 28 			//V28 - Seq. do Registro no Arquivo
						nPosToReg 	:= 28			//Total de Campos do Trailer

					EndIf
					If cVerCon == "V2.0"
						//Detalhes do Arquivo de Conciliacao do Sitef - Venda
						nVPosSqReg 	:= 25				//V27 - Seq. do Registro no Arquivo
						nVPosToReg 	:= 25				//Total de Campos do Trailer
					Else
						//Detalhes do Arquivo de Conciliacao do Sitef - Venda
						nVPosSqReg 	:= 26				//V27 - Seq. do Registro no Arquivo
						nVPosToReg 	:= 26				//Total de Campos do Trailer
					EndIf

					//Verifico se no Header o sequencial foi iniciado corretamente
					If Val(aLinha[HD_SQREG]) <> nSeq
						aAdd(aLog,{	Alltrim(aLinha[HD_SQREG]),;
									LOG_ERRO,;
									STR0020 + Alltrim(aLinha[HD_SQREG]) + STR0021 + StrZero(nSeq,6) + ")"})		//"Numero de Sequencia do arquivo ("	### ") errado para o Header ("
						lTemHead := .F.
					EndIf
				Else
					aAdd(aLog,{	"000000",;
								LOG_ERRO,;
								STR0022 + Alltrim(Str(Len(aLinha))) + STR0023 + Alltrim(Str(HD_TOTRG)) + ")"})		//"Header ("	### ") nao possui todos os campos que deveria ("
					lTemHead := .F.
				EndIf
			ElseIf Alltrim(aLinha[1]) == "10"					//Detalhes do arquivo							
	            lIncVnd := .T.
				If cVerCon == "V3.0" .and. Len(aLinha) > nPosSqReg
					// na versao 3.0 temos o tamanho 28 e 30				
					nPosSqReg 	:= 30				//V28 - Seq. do Registro no Arquivo
					nPosToReg 	:= 30				//Total de Campos do Trailer
				ElseIf cVerCon == "V3.6" .and. Len(aLinha) > nPosSqReg .and. Len(aLinha) <=34
					// na versao 3.0 temos o tamanho entre 28 e 34				
					nPosSqReg 	:= Len(aLinha)				//Ultima posicao - Seq. do Registro no Arquivo
					nPosToReg 	:= Len(aLinha)				//Total de Campos do Trailer
				EndIf	

				If Len(aLinha) == nPosToReg
					If Val(aLinha[nPosSqReg]) <> nSeq
						aAdd(aLog,{	Alltrim(aLinha[nPosSqReg]),;
									LOG_ERRO,;
									STR0024 + Alltrim(aLinha[nPosSqReg]) + STR0025 + StrZero(nSeq,6) + ")"})		//"Numero de Sequencia do arquivo ("	### ") errado para o Detalhe ("
						lIncVnd := .F.
					EndIf
				
					//Verifica se o registro ja existe na base de dados
					cNSUSitef	:= Alltrim(aLinha[DT_NSUST]) + Space(nTamNSUTEF - Len(Alltrim(aLinha[DT_NSUST])) )
					cParcela	:= Alltrim(aLinha[DT_NPARC]) + Space(nTamParcel - Len(Alltrim(aLinha[DT_NPARC])) )

					cEstab		:= Alltrim(aLinha[DT_ESTAB]) + Space(nTamCodEst - Len(Alltrim(aLinha[DT_ESTAB])) )								
					cIdRed		:= Alltrim(aLinha[DT_IDRED]) + Space(nTAmCodRed  - Len(Alltrim(aLinha[DT_IDRED])) )								
					cCodLoj     := Alltrim(aLinha[DT_LJSIT]) + Space(nTAmCodFil  - Len(Alltrim(aLinha[DT_LJSIT])) )								

					If Len(Alltrim(cParcela)) != nTamParcel
                     cParc:= cParcela
                 Else
					 If (Alltrim(cParcela) == '0') .Or. (Alltrim(cParcela) == '00')
						  cParc := StrZero(Val("01"),nTamParcel)
					 Else
						  cParc := STRZERO(VAL(Alltrim(cParcela)),nTamParcel)	
					 EndIf
				   Endif	
		
					If FIF->( MsSeek( xFilial("FIF") + aLinha[DT_DTVND] + cNSUSitef + cParc + cCodLoj ) )

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Se nao foi selecionada nenhuma opcao ainda e o registro ainda nao sofreu modificacao³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If nRegExist == 0 .AND. FIF->FIF_STATUS == "1"
							If Aviso(STR0026,STR0027,{STR0028,STR0029},2,STR0002) == 1		//"Atenção"	### "Existem registros no arquivo que ja constam como importados. Deseja que todos os registros nessa mesma situaçào sejam?"	### Substituir	### Pular Registro	"Conciliação SITEF"
								nRegExist := 1
							Else
								nRegExist := 2
							EndIf
						EndIf

						If FIF->FIF_STATUS == "1"
							If nRegExist == 1 //Foi Selecionado para sobrepor os registros
								aAdd(aLog,{	Alltrim(aLinha[nPosSqReg]),;
											LOG_INFO,;
											STR0030 + cUserName})			//"Ja gravado. Foi substituido o registro, conforme selecionado pelo usuario "
							
								RecLock("FIF",.F.)
	                			FIF->(DBDelete())
	                			FIF->(MsUnlock())

								lIncVnd := .T.
							ElseIf nRegExist == 2 //Foi selecionado para pular o registro
								aAdd(aLog,{	Alltrim(aLinha[nPosSqReg]),;
											LOG_INFO,;
											STR0031 + cUserName})			//"Ja gravado. Foi pulado o registro, conforme selecionado pelo usuario "
								lIncVnd := .F.			
							EndIf
						Else
							aAdd(aLog,{	Alltrim(aLinha[nPosSqReg]),;
										LOG_ERRO,;
										STR0032 + FIF->FIF_STATUS + STR0033})		//"Registro ja gravado e com status modificado ("	### ") do status original (1)"
							lIncVnd := .F.
						EndIf

					EndIf

					If((aLinha[DT_NPARC] == '0') .Or. (aLinha[DT_NPARC] == '00'))
						cNPARC := "01"
					Else
						cNPARC := STRZERO(VAL(aLinha[15]),2)
					EndIf
					If lIncVnd
					    _cConta := ALLTRIM(aLinha[DT_CDCC])
						cSeqFIF := A910SeqFIF(aLinha[DT_DTVND] ,aLinha[DT_NSUST], aLinha[DT_NPARC], aLinha[DT_LJSIT], ;
						  					  aLinha[DT_DTCRD])
						If cMsFilAnt <> cCodloj  	 
							// Busca a filial somente se mudar	   			                       
							cMsFil := A910MsFil(aLinha[DT_LJSIT])
							cMsFilAnt := cCodloj
						EndIf			   			  
						If cVerCon == "V2.0"
							cCodBan := ""
						Else
						    CCodBan := aLinha[DT_CBAND]
						EndIf
						
						If lFin910fil
						    cFilFif := ExecBlock("FIN910FIL",.F.,.F.,aLinha)
						Else
						    cFilFif := xFilial("FIF")
						Endif
						
						aAdd(aDados,{	{"FIF_FILIAL"	,cFilFif		   											,Nil},;
										{"FIF_TPREG"	,aLinha[DT_TPREG]											,Nil},;
										{"FIF_INTRAN"	,aLinha[DT_IDTRA]											,Nil},;
										{"FIF_CODEST"	,aLinha[DT_ESTAB]											,Nil},;
										{"FIF_DTTEF"	,sTod(aLinha[DT_DTVND])										,Nil},;
										{"FIF_NURESU"	,aLinha[DT_NRESU]											,Nil},;
										{"FIF_NUCOMP"	,aLinha[DT_NCOMP]											,Nil},;
										{"FIF_NSUTEF"	,aLinha[DT_NSUST]											,Nil},;
										{"FIF_NUCART"	,aLinha[DT_NCART]											,Nil},;
										{"FIF_VLBRUT"	,Round(Val(aLinha[DT_VLBRT])/100,nDecVlBrut)	,Nil},;
										{"FIF_TOTPAR"	,aLinha[DT_TOTPA]											,Nil},;
										{"FIF_VLLIQ"	,Round(Val(aLinha[DT_VLLIQ])/100,nDecVlliq )	,Nil},;
										{"FIF_DTCRED"	,sTod(aLinha[DT_DTCRD])										,Nil},;
										{"FIF_PARCEL"	,cNPARC														,Nil},;
										{"FIF_TPPROD"	,aLinha[DT_TPPRO]											,Nil},;
										{"FIF_CAPTUR"	,aLinha[DT_CAPTU]											,Nil},;
										{"FIF_CODRED"	,aLinha[DT_IDRED]											,Nil},;
										{"FIF_CODBCO"	,aLinha[DT_CDBCO]											,Nil},;
										{"FIF_CODAGE"	,aLinha[DT_CDAGE]											,Nil},;
										{"FIF_NUMCC"	,AllTrim(_cConta)											,Nil},;
										{"FIF_VLCOM"	,Round(Val(aLinha[DT_VLCOM])/100,nDecVlCom)	,Nil},;
										{"FIF_TXSERV"	,Round(Val(aLinha[DT_VLTXS])/100,nDecTxServ)	,Nil},;
										{"FIF_CODLOJ"	,aLinha[DT_LJSIT]											,Nil},;
										{"FIF_CODAUT"	,aLinha[DT_AUTOR]											,Nil},;	
										{"FIF_CUPOM"	,aLinha[DT_CFISC]										    ,Nil},;	
										{"FIF_SEQREG"	,aLinha[nPosSqReg]											,Nil},;
										{"FIF_STATUS"	,"1"														,Nil},;
										{"FIF_MSIMP"	,dHoje														,Nil},;
										{"FIF_CODFIL"	,cMsFil														,Nil},;
										{"FIF_CODBAN"	,cCodBan										            ,Nil},;
										{"FIF_SEQFIF"	,cSeqFIF        								            ,Nil},;
										{"FIF_PARALF"   ,Chr(64 + Val(cNPARC))										,Nil}})
										
						IF lFINFIF
							aDfif := ExecBlock("FINFIF",.F.,.F.,aDados)
							If Valtype(aDfif) == "A"
								aDados := Aclone(aDfif)
							EndIf
						Endif

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
						//³Tratamento para que somente uma vez seja estanciada a  ³
						//³variavel lTemVnd, que determina a existencia de um item³
						//³do tipo Detalhe                                        ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
						If lFirst
							lTemVnd := .T.
							lFirst	:= .F.
						EndIf

					EndIf
				Else
					aAdd(aLog,{	"000000",;
								LOG_ERRO,;
								STR0034 + Alltrim(Str(Len(aLinha))) + STR0023 + Alltrim(Str(nPosToReg)) + ")"})			//"Detalhes ("	### ") nao possui todos os campos que deveria ("
					lTemRod := .F.
					lIncVnd := .F.
				EndIf
				
			ElseIf Alltrim(aLinha[1]) == "100"			// Lote da Antecipacao 	         
	         (cArqReg100)->(DbAppend())
				(cArqReg100)-> CODEST	:=	Alltrim(aLinha[100_ESTAB])
				(cArqReg100)-> CODLOJ	:=	Alltrim(aLinha[100_LJSIT])
				(cArqReg100)-> NRORES	:=	Alltrim(aLinha[100_NRESU])
				(cArqReg100)-> DTANTEC	:= Alltrim(aLinha[100_DTANT])   //data credito da antecipacao
				(cArqReg100)-> VRANT		:= Round(Val(aLinha[100_VLPG])/100,nDecVlliq) //Valor liquido antecipado
				(cArqReg100)-> PARC		:= Alltrim(aLinha[100_NPARC]) + Space(nTamParcel - Len(Alltrim(aLinha[100_NPARC])) )				
				(cArqReg100)-> DTCRED	:= Alltrim(aLinha[100_DTCRE])   // data credito original
				(cArqReg100)-> VRORIG	:= Round(Val(aLinha[100_VLLIQ])/100,nDecVlliq) //Valor liquido antes da antecipacao
				(cArqReg100)-> CODBCO	:=	Alltrim(aLinha[100_CDBCO])
				(cArqReg100)-> CODAG		:= Alltrim(aLinha[100_CDAGE])
				(cArqReg100)-> CODCTA	:= Alltrim(aLinha[100_CDCC])
				(cArqReg100)-> RESUN		:=	Alltrim(aLinha[100_RESUN])					         			
         
			ElseIf Alltrim(aLinha[1]) == "200"			// Transação da Antecipacao 	         
	         
	         lIncVnd 		:= .T.
				If cVerCon == "V3.0" .and. Len(aLinha) > nPosSqReg
					// na versao 3.0 temos o tamanho 28 e 30				
					nPosSqReg 	:= 30				//V28 - Seq. do Registro no Arquivo
					nPosToReg 	:= 30				//Total de Campos do Trailer
				ElseIf cVerCon == "V3.6" .and. Len(aLinha) <=32
					// na versao 3.0 temos o tamanho entre 28 e 32				
					nPosSqReg 	:= Len(aLinha)				//Ultima posicao - Seq. do Registro no Arquivo
					nPosToReg 	:= Len(aLinha)				//Total de Campos do Trailer
				EndIf	
				
				If Len(aLinha) == nPosToReg
					//Tratamento incluído para não gerar divergência na chave de pesq do arq tmp que contém os tít de lote antecip, 
					//pois o arq tmp grava os valores com espaço mesmo com o tratamento alltrim na atribuiç dos valores
					If len(Alltrim(aLinha[200_ESTAB])) <> len((cArqReg100)->CODEST)
						cChaveTmp := Alltrim(aLinha[200_ESTAB]) + (space(len((cArqReg100)->CODEST) - len(Alltrim(aLinha[200_ESTAB])))) 	
					Else
						cChaveTmp := Alltrim(aLinha[200_ESTAB])
					EndIf
					
					If len(Alltrim(aLinha[200_LJSIT])) <> len((cArqReg100)->CODLOJ)
						cChaveTmp += Alltrim(aLinha[200_LJSIT]) + (space(len((cArqReg100)->CODLOJ) - len(Alltrim(aLinha[200_LJSIT]))))
					Else
						cChaveTmp += Alltrim(aLinha[200_LJSIT]) 	
					EndIf 
					
					If len(Alltrim(aLinha[200_NRESU])) <> len((cArqReg100)->NRORES)
						cChaveTmp += Alltrim(aLinha[200_NRESU]) + (space(len((cArqReg100)->NRORES) - len(Alltrim(aLinha[200_NRESU])))) 
					Else
						cChaveTmp += Alltrim(aLinha[200_NRESU]) 
					EndIf	
					//				
					aParc := {}
					If cChaveTmp <> cChaveAnt .Or. cChavNSUST <> aLinha[200_NSUST] //vld para n?o importar parcelas em duplicidade
						(cArqReg100)->(Dbgotop())//Procurar na tabela temporaria os registros que estao amarrados ao tipo 200.
						If (cArqReg100)->(Dbseek(cChaveTmp))
							cChaveAnt := cChaveTmp
							cChavNSUST	:= aLinha[200_NSUST]
							While !(cArqReg100)->(Eof()) .And. Alltrim((cArqReg100)->CODEST) + Alltrim((cArqReg100)->CODLOJ) + Alltrim((cArqReg100)->NRORES) ==;
																Alltrim(aLinha[200_ESTAB]) + Alltrim(aLinha[200_LJSIT]) + Alltrim(aLinha[200_NRESU]) 
								
								Aadd(aParc, {(cArqReg100)->DTANTEC,;  //1 data da antecipacao
													(cArqReg100)->VRANT,;  //2 valor liquido antecipado
													(cArqReg100)->PARC,;   //3 parcela que sera antecipada
													(cArqReg100)->DTANTEC,; //4 data da antecipacao
													(cArqReg100)->VRORIG,; //5 valor liquido antes da antecipacao
													(cArqReg100)->DTCRED,; //6 data credito original
													(cArqReg100)->CODBCO,;//7 codigo banco
													(cArqReg100)->CODAG,; //8 codigo agencia
													(cArqReg100)->CODCTA,; //9 codigo conta
													(cArqReg100)->RESUN})	 //10 resumo unico - exclusivo Cielo
							                                                                                            
								(cArqReg100)->(Dbskip())							
							Enddo
		            	Endif 
		          	Endif  
					If Len(aParc) > 0					  
					
						cNSUSitef	:= Alltrim(aLinha[200_NSUST]) + Space(nTamNSUTEF - Len(Alltrim(aLinha[200_NSUST])) )		
						cEstab		:= Alltrim(aLinha[200_ESTAB]) + Space(nTamCodEst - Len(Alltrim(aLinha[200_ESTAB])) )								
						cIdRed		:= Alltrim(aLinha[200_IDRED]) + Space(nTAmCodRed  - Len(Alltrim(aLinha[200_IDRED])) )								
						cCodLoj     := Alltrim(aLinha[200_LJSIT]) + Space(nTAmCodFil  - Len(Alltrim(aLinha[200_LJSIT])) )								

						For nI:= 1 to Len(aParc)						                  
							
							If (Alltrim(aParc[nI,3]) == '0') .Or. (Alltrim(aParc[nI,3]) == '00')
								cParc := "01"
							Else
								cParc := STRZERO(VAL(Alltrim(aParc[nI,3])),2)
							EndIf						   	   
					  
							If FIF->( MsSeek( xFilial("FIF") + aLinha[200_DTVND] + cNSUSitef + cParc + cCodLoj ) )
		
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Se nao foi selecionada nenhuma opcao ainda e o registro ainda nao sofreu modificacao³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If nRegExist == 0 .AND. FIF->FIF_STATUS == "1"
									If Aviso(STR0026,STR0027,{STR0028,STR0029},2,STR0002) == 1		//"Atenção"	### "Existem registros no arquivo que ja constam como importados. Deseja que todos os registros nessa mesma situaçào sejam?"	### Substituir	### Pular Registro	"Conciliação SITEF"
										nRegExist := 1
									Else
										nRegExist := 2
									EndIf
								EndIf
		
								If FIF->FIF_STATUS == "1"
									If nRegExist == 1 //Foi Selecionado para sobrepor os registros
										aAdd(aLog,{	Alltrim(aLinha[18]),;
													LOG_INFO,;
													STR0030 + cUserName})			//"Ja gravado. Foi substituido o registro, conforme selecionado pelo usuario "
									
										RecLock("FIF",.F.)
			                			FIF->(DBDelete())
			                			FIF->(MsUnlock())
		
										lIncVnd := .T.
									ElseIf nRegExist == 2 //Foi selecionado para pular o registro
										aAdd(aLog,{	Alltrim(aLinha[18]),;
													LOG_INFO,;
													STR0031 + cUserName})			//"Ja gravado. Foi pulado o registro, conforme selecionado pelo usuario "
										lIncVnd := .F.			
									EndIf
								Else
									aAdd(aLog,{	Alltrim(aLinha[18]),;
												LOG_ERRO,;
												STR0032 + FIF->FIF_STATUS + STR0033})		//"Registro ja gravado e com status modificado ("	### ") do status original (1)"
									lIncVnd := .F.
								EndIf		
							EndIf               	   	
					
							If((aParc[nI,3] == '0') .Or. (aParc[nI,3] == '00'))
								cNPARC := "01"
							Else
								cNPARC := STRZERO(VAL(aParc[nI,3]),2)
							EndIf
							
							If lIncVnd
							   _cConta := ALLTRIM(aParc[nI,10])
								cSeqFIF := A910SeqFIF(aLinha[200_DTVND] ,aLinha[200_NSUST], aParc[nI,3], aLinha[200_LJSIT], aParc[nI,3])
																	
								If cMsFilAnt <> aLinha[200_LJSIT]  		   			                       
									cMsFil := A910MsFil(aLinha[200_LJSIT])
									cMsFilAnt := aLinha[200_LJSIT] 
								EndIf	  		   			  					
					
								If cVerCon == "V2.0"
									cCodBan := ""
								Else
								    CCodBan := aLinha[200_CBAND]
								EndIf
								
								If lFin910fil
						    		cFilFif := ExecBlock("FIN910FIL",.F.,.F.,aLinha)
								Else
						    		cFilFif := xFilial("FIF")
								Endif
								
								If ValType(aLinha[09]) == "C"
									cValliq	:= SubStr(aLinha[09],1,Len(aLinha[09]) - 2)
									cValliq	+=  "." + SubStr(aLinha[09],Len(aLinha[09]) - 1,Len(aLinha[09]))
								EndIf

								aAdd(aDados,{	{"FIF_FILIAL"	,cFilFif							,Nil},;
												{"FIF_TPREG"	,aLinha[200_TPREG]					,Nil},;
												{"FIF_INTRAN"	,aLinha[200_IDTRA]					,Nil},;
												{"FIF_CODEST"	,aLinha[200_ESTAB]					,Nil},;
												{"FIF_DTTEF"	,Stod(aLinha[200_DTVND])			,Nil},;
												{"FIF_NURESU"	,aLinha[200_NRESU]					,Nil},;
												{"FIF_NUCOMP"	,aLinha[200_NCOMP]					,Nil},;
												{"FIF_NSUTEF"	,aLinha[200_NSUST]					,Nil},;
												{"FIF_NUCART"	,aLinha[200_NCART]					,Nil},;
												{"FIF_VLBRUT"	,Round(aParc[nI,5],nDecVlBrut)		,Nil},; //Valor antes da antecipacao
												{"FIF_TOTPAR"	,aLinha[200_TOTPA]					,Nil},;
												{"FIF_VLLIQ"	,Round(Val(cValliq),nDecVlliq)		,Nil},; //Valor antecipado
												{"FIF_DTCRED"	,Stod(aParc[nI,4])					,Nil},;
												{"FIF_PARCEL"	,cNPARC								,Nil},;
												{"FIF_TPPROD"	,aLinha[200_TPPRO]					,Nil},;
												{"FIF_CAPTUR"	,aLinha[200_CAPTU]					,Nil},;
												{"FIF_CODRED"	,aLinha[200_IDRED]					,Nil},;
												{"FIF_CODBCO"	,aParc[nI,8]						,Nil},;
												{"FIF_CODAGE"	,aParc[nI,9]						,Nil},;
												{"FIF_NUMCC"	,AllTrim(_cConta)					,Nil},;
												{"FIF_VLCOM"	,0									,Nil},;
												{"FIF_TXSERV"	,0									,Nil},;
												{"FIF_CODLOJ"	,aLinha[200_LJSIT]					,Nil},;
												{"FIF_CODAUT"	,aLinha[200_AUTOR]					,Nil},;		
												{"FIF_CUPOM"	,aLinha[200_CFISC]					,Nil},;	
												{"FIF_SEQREG"	,aLinha[18]							,Nil},;
												{"FIF_STATUS"	,"6"								,Nil},;
												{"FIF_MSIMP"	,dHoje								,Nil},;
												{"FIF_CODFIL"	,cMsFil								,Nil},;									
												{"FIF_CODBAN"	,cCodBan							,Nil},;									
												{"FIF_DTANT"	,Stod(aParc[nI,4])					,Nil},;														
												{"FIF_SEQFIF"	,cSeqFIF							,Nil},;					
												{"FIF_PARALF"	,Chr(64 + Val(cNPARC))				,Nil}})

								//Armazeno os registros 200 em tabela temporária para posterior tratamento
								(cArqReg200)->(DbAppend())
								(cArqReg200)->CODEST	:= aLinha[200_ESTAB]
								(cArqReg200)->CODLOJ	:= aLinha[200_LJSIT]
								(cArqReg200)->NURESU	:= aLinha[200_NRESU]
								(cArqReg200)->DTVEND	:= aLinha[200_DTVND]
								(cArqReg200)->NSUTEF	:= aLinha[200_NSUST]
								(cArqReg200)->VLR200	:= Round(Val(aLinha[200_VLBRT])/100,nDecVlliq)
								(cArqReg200)->CUPOM		:= aLinha[200_CFISC] 
								(cArqReg200)->DTSITEF	:= aLinha[200_SQREG]
								(cArqReg200)->PARC		:= aParc[ nI,3 ]
								(cArqReg200)->KEYFIF	:= cFilFif + aParc[nI,4] + PadR(aLinha[200_NSUST],TamSX3('FIF_NSUTEF')[1]) + cNPARC
										
								IF lFINFIF
									aDfif := ExecBlock("FINFIF",.F.,.F.,aDados)
									If Valtype(aDfif) == "A"
										aDados := Aclone(aDfif)
									EndIf
								Endif

								If Alltrim(cEstab) = '000000007948428'
								   If aLinha[200_NRESU] = '70529'
								   	nEx2	:=	nEx2 + 1
								   ElseIf  aLinha[200_NRESU] $ '20526_20527_20528'
								   	nEx1	:=	nEx1 + 1								   
								   Endif								
								Endif                                                                   
	
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
								//³Tratamento para que somente uma vez seja estanciada a  ³
								//³variavel lTemVnd, que determina a existencia de um item³
								//³do tipo Detalhe                                        ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
								If lFirst
									lTemVnd := .T.
									lFirst	:= .F.
								EndIf			
							EndIf
						Next																						
					Endif					
				Else
					aAdd(aLog,{	"000000",;
									LOG_ERRO,;
									STR0034 + Alltrim(Str(Len(aLinha))) + STR0023 + Alltrim(Str(nPosToReg)) + ")"})			//"Detalhes ("	### ") nao possui todos os campos que deveria ("
					lTemRod := .F.
					lIncVnd := .F.	
				EndIf
			ElseIf Alltrim(aLinha[1]) == "1" //Detalhes do arquivo							
	            lIncVnd := .T.               

				If cVerCon == "V3.0" .and. Len(aLinha) > nVPosToReg
					// na versao 3.0 temos o tamanho 26 e 28
					nVPosSqReg 	:= 28				//V28 - Seq. do Registro no Arquivo
					nVPosToReg 	:= 28				//Total de Campos do Trailer
				ElseIf cVerCon == "V3.6" .and. Len(aLinha) > nVPosToReg	.and. Len(aLinha) <=30
					// na versao 3.6 temos o tamanho entre 26 e 30
					nVPosSqReg 	:= Len(aLinha)				//Ultima posicao - Seq. do Registro no Arquivo
					nVPosToReg 	:= Len(aLinha)				//Total de Campos do Trailer
				EndIf	

				If Len(aLinha) == nVPosToReg
					If Val(aLinha[nVPosSqReg]) <> nSeq
						aAdd(aLog,{	Alltrim(aLinha[nVPosSqReg]),;
									LOG_ERRO,;
									STR0020 + Alltrim(aLinha[nVPosSqReg]) + STR0025 + StrZero(nSeq,6) + ")"})		//"Numero de Sequencia do arquivo ("	### ") errado para o Detalhe ("
						lIncVnd := .F.
					EndIf

					//Verifica se o registro ja existe na base de dados
					cNSUSitef	:= Alltrim(aLinha[V_DT_NSUST]) + Space(nTamNSUTEF - Len(Alltrim(aLinha[V_DT_NSUST])) )
					cParcela	:= Alltrim(aLinha[V_DT_NPARC]) + Space(nTamParcel - Len(Alltrim(aLinha[V_DT_NPARC])) )				
					cEstab		:= Alltrim(aLinha[V_DT_ESTAB])   + Space(nTamCodEst - Len(Alltrim(aLinha[V_DT_ESTAB])) )								
					cIdRed		:= Alltrim(aLinha[V_DT_IDRED])   + Space(nTAmCodRed  - Len(Alltrim(aLinha[V_DT_IDRED])) )												
					cCodLoj     := Alltrim(aLinha[V_DT_LJSIT]) + Space(nTAmCodFil  - Len(Alltrim(aLinha[V_DT_LJSIT])) )								

					If Len(Alltrim(cParcela)) != nTamParcel
                     cParc:= cParcela
                 Else
					  If (Alltrim(cParcela) == '0') .Or. (Alltrim(cParcela) == '00')
						  cParc := StrZero(Val("01"),nTamParcel)
					  Else
						  cParc := STRZERO(VAL(Alltrim(cParcela)),nTamParcel)	
					  EndIf
				   Endif	


					If FIF->( MsSeek( xFilial("FIF") + aLinha[V_DT_DTVND] + cNSUSitef + cParc + cCodLoj ) )

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Se nao foi selecionada nenhuma opcao ainda e o registro ainda nao sofreu modificacao³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If nRegExist == 0 .AND. FIF->FIF_STATUS == "1"
							If Aviso(STR0026,STR0027,{STR0028,STR0029},2,STR0002) == 1		//"Atenção"	### "Existem registros no arquivo que ja constam como importados. Deseja que todos os registros nessa mesma situação sejam?"	### Substituir	### Pular Registro	"Conciliação TEF"
								nRegExist := 1
							Else
								nRegExist := 2
							EndIf
						EndIf

						If FIF->FIF_STATUS == "1"
							If nRegExist == 1 //Foi Selecionado para sobrepor os registros
								aAdd(aLog,{	Alltrim(aLinha[nVPosSqReg]),;
											LOG_INFO,;
											STR0030 + cUserName})			//"Ja gravado. Foi substituido o registro, conforme selecionado pelo usuario "

								RecLock("FIF",.F.)
	                			FIF->(DBDelete())
	                			FIF->(MsUnlock())

								lIncVnd := .T.
							ElseIf nRegExist == 2 //Foi selecionado para pular o registro
								aAdd(aLog,{	Alltrim(aLinha[nVPosSqReg]),;
											LOG_INFO,;
											STR0031 + cUserName})			//"Ja gravado. Foi pulado o registro, conforme selecionado pelo usuario "
								lIncVnd := .F.			
							EndIf
						Else
							aAdd(aLog,{	Alltrim(aLinha[nVPosSqReg]),;
										LOG_ERRO,;
										STR0032 + FIF->FIF_STATUS + STR0033})		//"Registro ja gravado e com status modificado ("	### ") do status original (1)"
							lIncVnd := .F.
						EndIf

					EndIf

					If((aLinha[V_DT_NPARC] == '0') .OR. (aLinha[V_DT_NPARC] == '00'))
						cNPARC := StrZero(Val("01"),nTamParcel)
					Else
						cNPARC := STRZERO(VAL(aLinha[V_DT_NPARC]),nTamParcel)
					EndIf

					If lIncVnd                           
					    _cConta := ALLTRIM(aLinha[V_DT_CDCC]) 

						cSeqFIF := A910SeqFIF(aLinha[V_DT_DTVND] ,aLinha[V_DT_NSUST], aLinha[V_DT_NPARC], aLinha[V_DT_LJSIT], ;
						  					  aLinha[V_DT_DTCRD])
						If cMsFilAnt <> cCodloj   			                       
							cMsFil := A910MsFil(aLinha[V_DT_LJSIT])
							cMsFilAnt := cCodloj 
						EndIf	  		    		   			  
						If cVerCon == "V2.0"
							cCodBan := ""
						Else
						    CCodBan := aLinha[V_DT_CBAND]
						EndIf
						
						If lFin910fil
						    cFilFif := ExecBlock("FIN910FIL",.F.,.F.,aLinha)
						Else
						    cFilFif := xFilial("FIF")
						Endif
						aAdd(aDados,{	{"FIF_FILIAL"	,cFilFif		   										 		 ,Nil},;
										{"FIF_TPREG"	,aLinha[V_DT_TPREG]											 ,Nil},;
										{"FIF_INTRAN"	,aLinha[V_DT_IDTRA]											 ,Nil},;
										{"FIF_CODEST"	,aLinha[V_DT_ESTAB]											 ,Nil},;
										{"FIF_DTTEF"	,sTod(aLinha[V_DT_DTVND])									 ,Nil},;
										{"FIF_NURESU"	,aLinha[V_DT_NRESU]											 ,Nil},;
										{"FIF_NUCOMP"	,aLinha[V_DT_NCOMP]											 ,Nil},;
										{"FIF_NSUTEF"	,aLinha[V_DT_NSUST]											 ,Nil},;
										{"FIF_NUCART"	,aLinha[V_DT_NCART]											 ,Nil},;
										{"FIF_VLBRUT"	,Round(Val(aLinha[V_DT_VLBRT])/100,nDecVlBrut)	 ,Nil},;
										{"FIF_TOTPAR"	,aLinha[V_DT_TOTPA]								 			 ,Nil},;
										{"FIF_VLLIQ"	,Round(Val(aLinha[V_DT_VLLIQ])/100,nDecVlliq)	 ,Nil},;
										{"FIF_DTCRED"	,sTod(aLinha[V_DT_DTCRD])									 ,Nil},;
										{"FIF_PARCEL"	,cNPARC														 ,Nil},;
										{"FIF_TPPROD"	,aLinha[V_DT_TPPRO]											 ,Nil},;
										{"FIF_CAPTUR"	,aLinha[V_DT_CAPTU]											 ,Nil},;
										{"FIF_CODRED"	,aLinha[V_DT_IDRED]											 ,Nil},;
										{"FIF_CODBCO"	,aLinha[V_DT_CDBCO]											 ,Nil},;
										{"FIF_CODAGE"	,aLinha[V_DT_CDAGE]											 ,Nil},;
										{"FIF_NUMCC"	,AllTrim(_cConta)											 ,Nil},;
										{"FIF_VLCOM"	,Round(Val(aLinha[V_DT_VLCOM])/100,nDecVlCom)	 ,Nil},;
										{"FIF_TXSERV"	,Round(Val(aLinha[V_DT_VLTXS])/100,nDecTxServ)	 ,Nil},;
										{"FIF_CODLOJ"	,aLinha[V_DT_LJSIT]											 ,Nil},;
										{"FIF_CODAUT"	,aLinha[V_DT_AUTOR]											 ,Nil},;		
										{"FIF_CUPOM"	,aLinha[V_DT_CFISC]										     ,Nil},;	
										{"FIF_SEQREG"	,aLinha[nVPosSqReg]											 ,Nil},;
										{"FIF_STATUS"	,"1"														 ,Nil},;
										{"FIF_MSIMP"	,dHoje														 ,Nil},;
										{"FIF_CODFIL"	,cMsFil							   							 ,Nil},;									
										{"FIF_CODBAN"	,cCodBan            								         ,Nil},;									
										{"FIF_SEQFIF"	,cSeqFIF           								             ,Nil},;
										{"FIF_PARALF"   ,Chr(64 + Val(cNPARC))										 ,Nil}})
										
						IF lFINFIF
							aDfif := ExecBlock("FINFIF",.F.,.F.,aDados)
							If Valtype(aDfif) == "A"
								aDados := Aclone(aDfif)
							EndIf
						Endif	

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
						//³Tratamento para que somente uma vez seja estanciada a  ³
						//³variavel lTemVnd, que determina a existencia de um item³
						//³do tipo Detalhe                                        ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
						If lFirst
							lTemVnd := .T.
							lFirst	:= .F.
						EndIf
					EndIf
				Else
					aAdd(aLog,{	"000000",;
								LOG_ERRO,;
								STR0034 + Alltrim(Str(Len(aLinha))) + STR0023 + Alltrim(Str(nVPosToReg)) + ")"})		//"Detalhes ("	### ") nao possui todos os campos que deveria ("
					lTemRod := .F.						
					lIncVnd := .F.
				EndIf   
				
			ElseIf Alltrim(aLinha[1]) == "9"					//Trailler
				lTemRod := .T.
				If Len(aLinha) == TR_TOTRG
					If Val(aLinha[TR_SQREG]) <> nSeq
						aAdd(aLog,{	Alltrim(aLinha[HD_SQREG]),;
									LOG_ERRO,;
									STR0020 + Alltrim(aLinha[HD_SQREG]) + STR0021 + StrZero(nSeq,6) + ")"})		//"Numero de Sequencia do arquivo ("	### ") errado para o Trailer ("
						lTemHead := .F.
					EndIf
				Else
					aAdd(aLog,{	"000000",;
								LOG_ERRO,;
								STR0022 + Alltrim(Str(Len(aLinha))) + STR0023 + Alltrim(Str(TR_TOTRG)) + ")"})		//"Header ("	### ") nao possui todos os campos que deveria ("
					lTemRod := .F.
				EndIf
			EndIf



			//Soma um no sequenciador do arquivo
			nSeq++
		End
        
		EndTran()		//termino transacao
		MsUnlockAll()   //libera todos os registros lockados
		

		//Verifico se todos os dados do arquivo estao corretos e chamo a rotina para gravar as informacoes na tabela
		If lTemHead .AND. lTemVnd .AND. lTemRod .And. Len(aDados) > 0
			Processa({|| A910GrvArq(aDados) },STR0035)			//"Gravando os Registros..."
		EndIf
		ConoutR("Conciliador TEF - FINA910B - A910VldArq - FIM IMPORTANDO ARQUIVO - " + DToC(Date()) + " - Hora: " + TIME())

		If Len(aLog) > 0
			Processa({|| A910GrvLog(aLog) },STR0036)			//"Gravando os Log's..."
		EndIf
	Else
		MsgInfo(STR0007 + cCamArq + STR0037 )		//"Arquivo "	### " nao possui registros"
		lRet := .F.
	EndIf
	
	If Select( cArqReg100 ) > 0 .And. Select( cArqReg200 ) > 0
		MsAguarde( { || A910ATUFIF( cArqReg100, cArqReg200 ) }, STR0061 )
	EndIf

	//Deleta a tabela temporária no banco
	If(_oFINA910B <> NIL)
		_oFINA910B:Delete()
		_oFINA910B := NIL
	EndIf
	
	//Deleta a tabela temporária no banco
	If(_oImp200B <> NIL)
		_oImp200B:Delete()
		_oImp200B := NIL
	EndIf

	//limpa array	       
	aDados := aSize(aDados,0)
	aDados := nil
	fClose( nHdlFile)
	UnlockByName("FINA910B"+cEmpAnt, .F., .F. )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A910SeqFIFºAutor  ³Totvs               º Data ³  04/05/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o proximo numero do campo FIF_SEQFIF          	  º±±
±±º          ³															  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³															  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function A910SeqFIF(cDtVend, cNsuTef, cParcela, cCodLoja, ;
						   cDtCred)

	Local aOrdFIF := FIF->(GetArea())    //Area FIF
    Local cQuery := ""

	cNsuTef		:= Alltrim(cNsuTef)  + Space(nTamNSUTEF - Len(Alltrim(cNsuTef)))
	cParcela	:= Alltrim(cParcela) + Space(nTamParcel - Len(Alltrim(cParcela)))				
	cCodLoja    := Alltrim(cCodLoja) + Space(nTAmCodFil - Len(Alltrim(cCodLoja)))

	// se cSeqFif em branco, ainda não buscou o ultimo sequencial
	If Empty(cSeqFIF)                                      
		cQuery := " SELECT MAX(FIF_SEQFIF) MAXFIF FROM " + RetSqlName("FIF") 
	   	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB")
        If TRB->(!Eof())                      
           	cSeqFIF := Soma1(TRB->MAXFIF) 
        Else                        
        	cSeqFIF := Soma1("000000")	   	
        EndIf   	
        TRB->(DbCloseArea())
    Else
    	//se já estiver preenchido o sequencial, só somar 1 
    	cSeqFIF := Soma1(cSeqFIF)
    EndIf

	RestArea(aOrdFIF)

Return cSeqFIF

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A910GrvArqºAutor  ³Rafael Rosa da Silvaº Data ³  08/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao que efetua a gravacao dos registrosn na tabela FIF	  º±±
±±º          ³(Conciliacao do SITEF)									  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³															  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function A910GrvArq(aDados)

	Local nI	:= 0			//Variavel para contador de registros
	Local nX	:= 0			//Variavel para contador de registros
    Local nFator := If(Len(aDados) > 2000, 1000, 1)

	dbSelectArea("FIF")

	CONOUTR("Conciliador TEF - FINA910B - A910GrvArq - INICIO GRAVANDO ARQUIVO - " + DToC(Date()) + " - Hora: " + TIME())


	ProcRegua(Len(aDados)/nFator)

	BeginTran()
		For nI := 1 to Len(aDados)
			If nI%nFator == 0  
				//Encerra uma transacao e inicia outra
				EndTran()
				BeginTran()
			IncProc(STR0035 + "(" + AllTrim(Str(nI)) + "/" + AllTrim(Str(Len(aDados))) + ")")		//"Gravando os Registros..."
			EndIf	 
			RecLock("FIF",.T.)
			For nX := 1 to Len(aDados[nI])
				FIF->&(aDados[nI][nX][1]) := aDados[nI][nX][2]
			Next nX

			FIF->( MsUnLock() )
		Next nI
	EndTran()

	CONOUTR("Conciliador TEF - FINA910B - A910GrvArq - FIM GRAVANDO ARQUIVO - " + DToC(Date()) + " - Hora: " + TIME())

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A910GrvLogºAutor  ³Rafael Rosa da Silvaº Data ³  08/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao que efetua a gravacao dos Logs						  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³															  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function A910GrvLog(aLog)

	Local cType := STR0038 + STR0039			//"Arquivos LOG"	### "(*.log) |*.log|"
	Local cDir	:= cGetFile(cType ,STR0040,0,,.F.,GETF_LOCALHARD + GETF_NETWORKDRIVE + GETF_RETDIRECTORY)			//"Selecione o diretorio para gravação do LOG"
	Local nHdl	:= 0                           //Handle do arquivo
	Local cDados:= ""                          //Descrição da Linha
	Local nI	:= 0                           //Variavel contadora de log
	Local cLin	:= ""                          //Variavel da linha do log
	Local cEOL	:= CHR(13)+CHR(10)            //Final de Linha
    Local nFator := If(Len(alog) > 2000, 1000, 1)

	//Incluo o nome do arquivo no caminho ja selecionado pelo usuario
	cDir := Upper(Alltrim(cDir)) + "LOG_FINA910_" + dTos(dDataBase) + StrTran(Time(),":","") + ".LOG"

	If (nHdl := FCreate(cDir)) == -1
	    MsgInfo(STR0041 + cDir + STR0042)			//"O arquivo de nome "	### " nao pode ser executado! Verifique os parametros."
	    Return
	EndIf

	cDados	:= STR0043								//"Linha da Ocorrencia;Tipo da Ocorrencia;Descricao da Ocorrencia"
	cLin	:= Space(Len(cDados)) + cEOL
	cLin	:= Stuff(cLin,01,Len(cDados),cDados)

	If FWrite(nHdl,cLin,Len(cLin)) != Len(cLin)
		If Aviso(STR0026,STR0044,{STR0045,STR0046}) == 2		//"Atencao"	### "Ocorreu um erro na gravacao do arquivo. Continua?"	### "Sim"	### "Não"
			FClose(nHdl)
			Return
		EndIf
	EndIf

	CONOUTR("Conciliador TEF - FINA910B - A910GrvLog - INICIO GRAVANDO LOG - " + DToC(Date()) + " - Hora: " + TIME())

	ProcRegua(Len(aLog)/nFator)                      

	For nI := 1 to Len(aLog)

		If nI%nFator == 0
			IncProc(STR0036 + "(" + AllTrim(Str(nI)) + "/" + AllTrim(Str(Len(aLog))) + ")")			//"Gravando os Log's..."
        EndIf
		cDados	:= aLog[nI][1] + ';' + aLog[nI][2] + ';' + aLog[nI][3]
		cLin	:= Space( Len(cDados) ) + cEOL
		cLin	:= Stuff(cLin,01,Len(cDados),cDados)

		If FWrite(nHdl,cLin,Len(cLin)) != Len(cLin)
			If Aviso(STR0026,STR0044,{STR0045,STR0046}) == 2		//"Atencao"	### "Ocorreu um erro na gravacao do arquivo. Continua?"	### "Sim"	### "Não"
				FClose(nHdl)
				Return
			EndIf
		EndIf
	Next nI

	FClose(nHdl)

	CONOUTR("Conciliador TEF - FINA910B - A910GrvLog - FIM GRAVANDO LOG - " + DToC(Date()) + " - Hora: " + TIME())

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A910CarFilº Autor ³ Alex Miranda       º Data ³  18/03/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carrega as filiais do parametro MV_EMPTEF mediante loja TEFº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A910CarFil()
	
	Local aArea	    := GetArea() //Variavel que armazenara WorkArea ativa
	Local cFiltro   := ''        //Variavel que armazenara o Filtro da SX6
	Local cIdioma   := ''        //Variavel que armazenara o Id do Idioma
	Local cFilSitef := ''        //Variavel que armazenara da filial SiTef
    
	oParamFil := LJCHashTable():New()

	DbSelectArea("SX6")
	
	cFiltro   := "X6_VAR = 'MV_EMPTEF '"
	
	SX6->(DbSetFilter({||&cFiltro},cFiltro))
	SX6->(DbGoTop())
	
	cIdioma := IIF(__Language == "PORTUGUESE", "1",IIF(__Language == "SPANISH", "2", "3"))
	
	While !SX6->(Eof())
		cFilSitef := AllTrim(IIF(cIdioma == "1",SX6->X6_CONTEUD,IIF(cIdioma == "2",SX6->X6_CONTSPA,SX6->X6_CONTENG)))
	    
	    oParamFil:Add(UPPER(ALLTRIM(cFilSitef)), SX6->X6_FIL)
	    
	    SX6->(DbSkip())
	End
	
	SX6->(DbClearFilter())
	
	RestArea(aArea)
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A910MsFil º Autor ³ Alex Miranda       º Data ³  18/03/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Pega filial do parametro MV_EMPTEF mediante loja TEF       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A910MsFil(cFifCodLoj)
	
	Local cRetorno  := ''  	//Variavel que armazenara o retorno da função
	
	If oParamFil:Count() > 0
		If oParamFil:Contains(UPPER(ALLTRIM(cFifCodLoj)))
	    	cRetorno := oParamFil:ElementKey(UPPER(ALLTRIM(cFifCodLoj)))
		Else
			cRetorno := Space(nTAmCodFil)
		EndIf
    Else
    	cRetorno := Space(nTAmCodFil)
    EndIf

Return cRetorno



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FINA910B  ºAutor  ³Microsiga           º Data ³  11/12/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Realiza importação do arquivo de conciliação bancária.    º±±
±±º          ³  Especificamente para Direção.  (D-TEF)                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function A910VldDRC(cCamArq)

	Local lRet		:= .T.		//Variavel de controle do retorno 
	Local cLinha	:= ""		//variavel de leitura da linha
	Local nSeq		:= 1		//Variavel que verifica se a sequencia do arquivo esta correta
	Local aLinha	:= {}		//Array contendo todos os Registros ja desmembrados
	Local lIncReg	:= .T. 		//Variavel que verifica se inclue ou nao registro Venda
	Local lFirst	:= .T.		//Variavel que estancia a existencia de Detalhes da Venda somente uma vez
	Local aDados	:= {}		//Variavel que guarda as informacoes de campos e os valores que deverao ser gravados nele
	Local aLog		:= {}		//Array contendo as mensagens de nao conformidade do arquivo
	Local aRetorno	:= {}       //Retorna dados do banco SA6 amarrado ao titulo SE1
	Local nRegExist	:= 0		//Verifica se foi escolhida uma opcao para registros ja existentes no tratamento do Detalhes do Arquivo
	Local cNSUSTef	:= ""		//Variavel Auxiliar para montagem do indice com os espacos do tamanho do campo
	Local cParcela	:= ""		//Variavel Auxiliar para montagem do indice com os espacos do tamanho do campo
	Local cParc     := ""       //Variavel CPARC
	Local cSeqFif   := ""		//Sequencial da tabela FIF
	Local cDtVnd	:= "" 		//Data da Venda   
	Local nTamRet   := 0        //Tamanho do array aRetorno
	Local cFilFif   := ""
	Local aDfif 	:= {}

	/*======================================\
	|Estrutura do Array aLog				|
	|---------------------------------------|
	|aLog[n][1] -> Linha da Ocorrencia		|
	|aLog[n][2] -> Tipo da Ocorrencia		|
	|aLog[n][1] -> Descricao da Ocorrencia	|
	\======================================*/

	//Carrega as filiais cadastradas no parametro MV_EMPTEF
	A910CarFil()

	dbSelectArea("FIF")
	dbSetOrder(5)	//FIF_FILIAL+FIF_DTTEF+FIF_NSUTEF+FIF_PARCEL+FIF_CODLOJ+FIF_DTCRED+FIF_SEQFIF

	FT_FUse(cCamArq)
	FT_FGotop()

	ProcRegua(FT_FLASTREC())

	CONOUTR("Conciliador TEF DIRECAO - FINA910B - A910VldDRC - INICIO IMPORTANDO ARQUIVO - " + AllTrim(Str(FT_FLASTREC())) + " - " + DToC(Date()) + " - Hora: " + TIME())

	If !FT_FEof()
		While ( !FT_FEof() )

			IncProc(STR0011 + "(" + AllTrim(Str(nSeq)) + "/" + AllTrim(Str(FT_FLASTREC())) + ")")	//"Processando..."
		
			//Efetua a leitura da linha do arquivo
			cLinha	:= FT_FREADLN()
		
			If Empty(cLinha)
				FT_FSkip()
				Loop
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Retira as aspas duplas e troca por espaco em branco³
			//³senao a funcao strtokarr nao traz a coluna         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cLinha	:= StrTran(cLinha,'""'," ")

			//Retira os caracteres especiais, no caso o " que separa os registros
			cLinha	:= StrTran(cLinha,'"',"")
			
			//Substitui ",," por ", ," para não dar problemas no StrToKArr
			cLinha	:= StrTran(cLinha,",,",", ,")
			
			//Substitui ",," por ", ," para não dar problemas no StrToKArr
			cLinha	:= StrTran(cLinha,",,",", ,")

			//Transforma a linha em um array com todos os registros
			aLinha	:= StrToKArr(cLinha,",")
			
			//Detalhes do arquivo							
   			If Len(aLinha) == 29 //Numero total de campos no aheader
            	lIncReg   := .T.         	 
			   
				If !(AllTrim(aLinha[DI_TPPROD]) $ "1;2;3;4;5;6;7")
					lIncReg   := .F.                                       						
					aAdd(aLog,{	Str(nSeq),;
						LOG_ERRO,;
						STR0051 + "[" + aLinha[DI_TPPROD] + "]"}) //"Conteudo do campo TIPO_OPERACAO desconsiderado: "
				EndIf
				       
				If !(AllTrim(aLinha[DI_ESTTRA]) $ "0" .Or. !aLinha[DI_ESTTRA] $ "00")
					lIncReg   := .F. 
					aAdd(aLog,{	Str(nSeq),;
						LOG_ERRO,;
						STR0052 + "[" + aLinha[DI_ESTTRA] + "]"}) //"Conteudo do campo ESTADO_TRANSACAO desconsiderado: "							
				EndIf   
				 
				If !(AllTrim(Upper(aLinha[DI_CAPTUR])) $ "T;R")
			   		lIncReg   := .F.               
					aAdd(aLog,{	Str( (nSeq) ),;
						LOG_ERRO,;
						STR0053 + "[" + aLinha[DI_CAPTUR] + "]"}) //"Conteudo do campo CAPTURADA desconsiderado: "
				EndIf
				               
    			cParcela 	:= PadR(Alltrim(aLinha[DI_PARCEL]), nFIFParc) 
                    					
				If Len(Alltrim(cParcela)) != nTamParcel
                     cParc:= cParcela
                Else
					 If (Alltrim(cParcela) == '0') .Or. (Alltrim(cParcela) == '00')
						  cParc := StrZero(Val("01"),nTamParcel)
					 Else
						  cParc := STRZERO(VAL(Alltrim(cParcela)),nTamParcel)	
					 EndIf
				Endif		
					                      
		
     			cNSUSTef 	:= PadR(Alltrim(aLinha[DI_NSUTEF]), nTamNSU)           	
                cNSUSTef	:= Alltrim(aLinha[DI_NSUTEF]) + Space(TamSX3("FIF_NSUTEF")[1] - Len(Alltrim(aLinha[DI_NSUTEF])) )
                cDtVnd 		:= PadR(Alltrim(aLinha[DI_DTTEF]), nTamDtVnd)    
                
				If FIF->( DbSeek( xFilial("FIF") + cDtVnd + cNSUSTef + cParc ) )
                        
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Se nao foi selecionada nenhuma opcao ainda e o registro ainda nao sofreu modificacao³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nRegExist == 0 .AND. FIF->FIF_STATUS == "1"
						If Aviso(STR0026,STR0027,{STR0028,STR0029},2,STR0002) == 1		//"Atenção"	### "Existem registros no arquivo que ja constam como importados. Deseja que todos os registros nessa mesma situaçào sejam?"	### Substituir	### Pular Registro	"Conciliação TEF
							nRegExist := 1
						Else
							nRegExist := 2
						EndIf
					EndIf

					If FIF->FIF_STATUS == "1"
						If nRegExist == 1 //Foi Selecionado para sobrepor os registros
							aAdd(aLog,{	Alltrim(Str(nSeq)),;
										LOG_INFO,;
										STR0030 + cUserName})			//"Ja gravado. Foi substituido o registro, conforme selecionado pelo usuario "
						
							RecLock("FIF",.F.)
                			FIF->(DBDelete())
                			FIF->(MsUnlock())

							lIncReg := .T.
						ElseIf nRegExist == 2 //Foi selecionado para pular o registro
							aAdd(aLog,{	Alltrim(Str(nSeq)),;
										LOG_INFO,;
										STR0031 + cUserName})			//"Ja gravado. Foi pulado o registro, conforme selecionado pelo usuario "
							lIncReg := .F.			
						EndIf
					Else
						aAdd(aLog,{Str(nSeq),;
									LOG_ERRO,;
									STR0032 + FIF->FIF_STATUS + STR0033})		//"Registro ja gravado e com status modificado ("	### ") do status original (1)"
						lIncReg := .F.
					EndIf

				EndIf

				If lIncReg .And.  (nTamRet := DadosTit(aLinha,@aRetorno,@aLog)) > 0 ;
						   .And. !Empty(aRetorno[nTamRet][7][2]) .And.  !Empty(aRetorno[nTamRet][8][2]) .And.  !Empty(aRetorno[nTamRet][9][2])
					
					cSeqFif := A910SeqFIF(aLinha[DI_DTTEF] ,aLinha[DI_NSUTEF], aLinha[DI_PARCEL], aLinha[DI_CODLOJ], aLinha[DI_DTDEP])                              
				
					 	If lFin910fil
						    cFilFif := ExecBlock("FIN910FIL",.F.,.F.,aLinha)
						Else
						    cFilFif := xFilial("FIF")
						Endif
						
					aAdd(aDados,{	{"FIF_FILIAL"	,cFilFif		   										       ,Nil},;
									{"FIF_CODEST"	,aLinha[DI_CODEST]											,Nil},;
									{"FIF_CODLOJ"	,aLinha[DI_CODLOJ]											,Nil},;                                
									{"FIF_CODRED"	,aLinha[DI_CODRED]											,Nil},;
									{"FIF_NSUTEF"	,aLinha[DI_NSUTEF]       									,Nil},;
									{"FIF_NUCOMP"	,aLinha[DI_NUCOMP]											,Nil},;
									{"FIF_TPPROD"	,DeParaArq(aLinha[DI_TPPROD],"FIF")							,Nil},;
									{"FIF_TOTPAR"	,aLinha[DI_TOTPARC]											,Nil},;
									{"FIF_DTTEF"	,sTod(AllTrim(aLinha[DI_DTTEF])) 							,Nil},;
									{"FIF_NUCART"	,aLinha[DI_NUCART]											,Nil},;
									{"FIF_PARCEL"	,cParc														,Nil},;
									{"FIF_VLBRUT"	,Round(Val(aLinha[DI_VLRPARC])/100,TamSX3("FIF_VLBRUT")[2])	,Nil},;
									{"FIF_VLCOM"	,Round(Val(aLinha[DI_VLCOM])/100,TamSX3("FIF_VLCOM")[2])	,Nil},;
									{"FIF_VLLIQ"	,Round(Val(aLinha[DI_VLLIQ])/100,TamSX3("FIF_VLLIQ")[2])	,Nil},;
									{"FIF_NURESU"	,aLinha[DI_NURESU]											,Nil},;
									{"FIF_CAPTUR"	,aLinha[DI_CAPTUR]											,Nil},;
									{"FIF_DTCRED"	,sTod(AllTrim(aLinha[DI_DTDEP]))							,Nil},;	
									{"FIF_CODFIL"	,A910MsFil(aLinha[DI_CODLOJ])								,Nil},; 
									{"FIF_MSIMP"	,dTos(Date())												,Nil},;
									{"FIF_STATUS"	,"1"														,Nil},;
									{"FIF_SEQFIF"	,cSeqFif        								            ,Nil},;
									{"FIF_PARALF"   ,Chr(64 + Val(cParc))										,Nil},;
									{"FIF_CODBCO"   ,aRetorno[nTamRet][7][2]									,Nil},;
									{"FIF_CODAGE"   ,aRetorno[nTamRet][8][2]									,Nil},;
									{"FIF_NUMCC"    ,aRetorno[nTamRet][9][2]									,Nil}})
									
					IF lFINFIF
						aDfif := ExecBlock("FINFIF",.F.,.F.,aDados)
						If Valtype(aDfif) == "A"
							aDados := Aclone(aDfif)
						EndIf
					Endif
	
				Else
					//Não encontrou Registro referente ao titulo
					aAdd(aLog,{	Alltrim(Str(nSeq)),;
								LOG_INFO,;
								STR0054 + " NSU[" + AllTrim(aLinha[DI_NSUTEF]) + "] " + ; //"Não localizado título a receber correspondente ao registro."                                                                                                                                                                                                                                                                                                                                                                                                                                                       
								STR0055 + "[" + AllTrim(aLinha[DI_DTTEF]) +  "] "+ STR0056 + "[" + A910MsFil(aLinha[DI_CODLOJ]) + "]" })  //Emissão ### Filial
								
				EndIf
			Else
				aAdd(aLog,{	Alltrim(Str(nSeq)),;
							LOG_ERRO,;
							STR0057 + "("+ Alltrim(Str(nSeq)) + STR0023 + Alltrim(Str(29)) + ")"})			//"O registro (" ### ") nao possui todos os campos que deveria ("
				lIncReg := .F.
			EndIf
            
			FT_FSkip()
			
			//Soma um no sequenciador do arquivo
			nSeq++
		End

		CONOUTR("Conciliador TEF Direcao - FINA910B - A910VldDRC - FIM IMPORTANDO ARQUIVO - " + DToC(Date()) + " - Hora: " + TIME())

		//Verifico se todos os dados do arquivo estao corretos e chamo a rotina para gravar as informacoes na tabela
		If Len(aDados) > 0 .And. lIncReg
			Processa({|| A910GrvArq(aDados) },STR0035)			//"Gravando os Registros..."
		EndIf

		If Len(aLog) > 0
			Processa({|| A910GrvLog(aLog) },STR0036)			//"Gravando os Log's..."
		EndIf
	Else
		MsgInfo(STR0007 + cCamArq + STR0037 )		//"Arquivo "	### " nao possui registros"
		lRet := .F.
	EndIf

	aCompSA1		:= {}
	aCompSA6		:= {}
	FT_FUse()

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FINA910B  ºAutor  ³Microsiga           º Data ³  11/22/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Busca informacoes do titulo relacionado com os parametros º±±
±±º          ³  (Arquivo conciliador)                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ AP                                                         º±±
±±ºaLinha    ³ Carrega os registro do arquivo conciliador.                º±±
±±ºaRetorno  ³ Retorna as informacoes do titulo relacionado.              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function DadosTit(aLinha,aRetorno)
	                              	
   //	Local lExcluSA1  := !Empty(xFilial("SA1"))			//Verifica se SA1 esta' compartilhada ou exclusiva
   //	Local lExcluSA6  := !Empty(xFilial("SA6"))			//Verifica se SA6 esta' compartilhada ou exclusiva
	Local lExcluMEP	 := !Empty(xFilial("MEP"))			//Verifica se MEP esta' compartilhada ou exclusiva        
	Local lMEP       := .T.								//Verifica se existe a tabela MEP	
	Local cQry	   	 := ""								//Instrucao de query no banco        
	Local nPos		 := 0                               //Numero de retorno do reg  
   //	Local aCompSA1 	 := {"E", "E", "E"} //Array de Compartilhamento do SA1
   //	Local aCompSA6	 := {"E", "E", "E"} //Array de Compartilhamento do SA6  
	Local cFilial	 := A910MsFil(aLinha[DI_CODLOJ]) 
	Local cFilSA1	:= ""
	Local cFilSA6    := ""
	
	
    If Len(aCompSA1) == 0 
    	If FWModeAccess("SA1",1) == "E"
    		aCompSA1 	 := {"E", "E", "E"} 
    	Else
    		aAdd(aCompSA1, "C")
    		If FWModeAccess("SA1",2) == "E" 
    			aAdd(aCompSA1, "E")
    			aAdd(aCompSA1, "E")
    		Else
    			aAdd(aCompSA1, "C")
    			aAdd(aCompSA1, FWModeAccess("SA1",2))
    		EndIf
    	EndIf
    EndIf
	
    If Len(aCompSA6) == 0 
    	If FWModeAccess("SA6",1) == "E"
    		aCompSA6 	 := {"E", "E", "E"} 
    	Else
    		aAdd(aCompSA6, "C")
    		If FWModeAccess("SA6",2) == "E" 
    			aAdd(aCompSA6, "E")
    			aAdd(aCompSA6, "E")
    		Else
    			aAdd(aCompSA6, "C")
    			aAdd(aCompSA6, FWModeAccess("SA6",2))
    		EndIf
    	EndIf
    EndIf    
    
    cFilSA1 := 	FWxFilial( "SA1", cFilial, aCompSA1[1], aCompSA1[2] , aCompSA1[3] )
    cFilSA6 := 	FWxFilial( "SA1", cFilial, aCompSA6[1], aCompSA6[2] , aCompSA6[3] )

	If  ( nPos := ASCAN(aRetorno, { |x| AllTrim(x[2][2]) == AllTrim(aLinha[DI_NSUTEF]) .AND. ;
									    AllTrim(x[3][2]) == AllTrim(DeParaArq(alinha[DI_TPPROD], "SE1")) .And. ;   
									    x[1][2] == alinha[DI_DTTEF] .And. ;
									    AllTrim(x[10][2]) == AllTrim(cFilial) } ) ) == 0
		
		If Select("TEMPDADOS") > 0
			TEMPDADOS->( DbCloseArea() )
		EndIf
	     
		CONOUTR("FINA910B - DadosTit - QUERY - Busca titulo relacionado ao arquivo TEF. - Data: " + DToC(Date()) + " - Hora: " + TIME())
				
		cQry := " SELECT SE1.E1_PREFIXO, SE1.E1_NUM,E1_EMISSAO, SE1.E1_TIPO, E1_NSUTEF, SE1.E1_MSFIL," 
		cQry +=	 "SE1.E1_VENCREA, SE1.E1_LOJA, SE1.E1_VALOR, SE1.E1_CLIENTE, SE1.E1_FILIAL, SE1.E1_SALDO," 
		cQry += " SA1.A1_COD, SA1.A1_NOME, SA1.A1_LOJA, SA1.A1_BCO1, "
		cQry += " SA6.A6_COD, SA6.A6_AGENCIA, SA6.A6_NUMCON "
		  	
		cQry +=	" FROM " + RetSQLName("SE1") + " SE1 " 
  
		cQry +=	" INNER JOIN " + RetSQLName("SA1") + " SA1 ON ( "
		
		cQry +=	"SA1.A1_FILIAL = '" +cFilSA1 + "' AND "
		
		cQry += "SA1.A1_COD    = SE1.E1_CLIENTE AND " 
		cQry += "SA1.A1_LOJA   = SE1.E1_LOJA AND "
		CqRY += "SA1.D_E_L_E_T_ = ' ' )
		cQry +=	"INNER JOIN " + RetSqlName("SA6") + " SA6 ON ("
		
		cQry += "SA6.A6_FILIAL = '" + cFilSA6 + "' AND "

		cQry += "SA6.A6_COD	  = SA1.A1_BCO1 AND "
		cQry += "SA6.D_E_L_E_T_ = ' '"  
		cQry +=	")" 
		
		
		cQry += " WHERE  E1_NSUTEF = '"+ AllTrim(aLinha[DI_NSUTEF]) +"' AND "
		

		cQry += " E1_EMISSAO=  '" +AllTrim(aLinha[DI_DTTEF])+ "' AND "		
                      
	  	
	   	cQry += " E1_TIPO = '"+ DeParaArq(aLinha[DI_TPPROD],"SE1") +"' AND  "
	   	cQry += " E1_MSFIL = '"+ A910MsFil(aLinha[DI_CODLOJ]) +"' AND "
	   	cQry += " SE1.D_E_L_E_T_ = ' '"		
				
		cQry := ChangeQuery(cQry)
		
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQry),"TEMPDADOS",.F.,.T.) 		
		
		If !TEMPDADOS->(Eof()) 					
			aAdd(aRetorno, {	{"E1_EMISSAO"	,TEMPDADOS->E1_EMISSAO			,Nil},;
								{"E1_NSUTEF"	,TEMPDADOS->E1_NSUTEF			,Nil},; 
								{"E1_TIPO"		,TEMPDADOS->E1_TIPO				,Nil},;
								{"A1_COD"		,TEMPDADOS->A1_COD				,Nil},;
								{"A1_NOME"		,TEMPDADOS->A1_NOME				,Nil},;
								{"A1_LOJA"		,TEMPDADOS->A1_LOJA				,Nil},;
								{"A6_COD"		,TEMPDADOS->A6_COD				,Nil},;
								{"A6_AGENCIA"	,TEMPDADOS->A6_AGENCIA			,Nil},;
								{"A6_NUMCON"	,TEMPDADOS->A6_NUMCON			,Nil},;
								{"E1_FILIAL"	,TEMPDADOS->E1_MSFIL			,Nil},;
								 })
			nPos := Len(aRetorno)                                                       
		Else				
			aAdd(aRetorno, {	{"E1_EMISSAO"	,alinha[DI_DTTEF]						,Nil},;
								{"E1_NSUTEF"	,AllTrim(aLinha[DI_NSUTEF])				,Nil},; 
								{"E1_TIPO"		,DeParaArq(alinha[DI_TPPROD],"SE1")		,Nil},;
								{"A1_COD"		,										,Nil},;
								{"A1_NOME"		,										,Nil},;
								{"A1_LOJA"		,			   							,Nil},;
								{"A6_COD"		,										,Nil},;
								{"A6_AGENCIA"	,										,Nil},;
								{"A6_NUMCON"	,		   								,Nil},;
								{"E1_FILIAL"	,AllTrim(cFilial)	,Nil},;
								})
			nPos := Len(aRetorno)	     
		EndIf
	EndIf

Return nPos
                               

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FINA910B  ºAutor  ³Microsiga           º Data ³  11/23/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Objetivo de retornar dados especifico da tabela SE1 e FIF º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function DeParaArq(cCampo,cTab)

Local cTPTit  := ""

cCampo	:= AllTrim(cCampo)

If Upper(cTab) == "SE1"   //De Arquivo Para SE1   
	If cCampo $ "1;2;3"   	
		cTPTit := "CC"    //Cartao Credito
	ElseIf cCampo $ "4;5;6;7"  
		cTPTit := "CD"   //Cartao Debito
	EndIf               
ElseIf Upper(cTab) == "FIF" //De Arquivo para FIF
	If cCampo $ "1;2;3"   	
		cTPTit := "C"    //Cartao Credito
	ElseIf cCampo $ "4;5;6;7"  
		cTPTit := "D"   //Cartao Debito
	EndIf
EndIf


Return(cTPTit)

//-------------------------------------------------------------------
/*/{Protheus.doc} A910ATUFIF
Função para atualizar os registros da tabela FIF após o processamento
do arquivo SiTef, adequando os valores de parcela dos registros de
antecipação

@type Function

@author Pedro Pereira Lima
@since 09/06/2017
@version 11.80

/*/
//-------------------------------------------------------------------
Static Function A910ATUFIF( cArqReg100, cArqReg200 )
Local nPercAnt	:= 0
Local nValOrig	:= 0
Local nValAnt	:= 0
Local nValTot	:= 0
Local aArea		:= GetArea()

(cArqReg100)->(DbGoTop())
(cArqReg200)->(DbGoTop())

While !(cArqReg100)->(Eof())

	If (cArqReg100)->PARC == "00" //Lote "aglutinado"  
		
		nValTot := 0
		
		nValAnt100 := (cArqReg100)->VRANT
		
		If (cArqReg200)->( DbSeek( (cArqReg100)->( CODEST + CODLOJ + NRORES ) ) ) // CODEST + CODLOJ + NURESU
			
			While !(cArqReg200)->( Eof() ) .And. (cArqReg100)->( CODEST + CODLOJ + NRORES ) == (cArqReg200)->( CODEST + CODLOJ + NURESU )
				FIF->( DbSetOrder(1) )
				FIF->( DbSeek( (cArqReg200)->KEYFIF ) )
				nValTot += FIF->FIF_VLLIQ
				(cArqReg200)->( DbSkip() )
			EndDo
		
			(cArqReg200)->( DbGoTop() )
			
			(cArqReg200)->( DbSeek( (cArqReg100)->( CODEST + CODLOJ + NRORES ) ) )
			
			While !(cArqReg200)->( Eof() ) .And. (cArqReg100)->( CODEST + CODLOJ + NRORES ) == (cArqReg200)->( CODEST + CODLOJ + NURESU )
				
				FIF->( DbSetOrder(1) )
				If FIF->( DbSeek( (cArqReg200)->KEYFIF ) )
					
					nValOrig	:= FIF->FIF_VLLIQ //Valor "bruto"
					nValAnt		:= Round( ( nValOrig * nValAnt100 ) / nValTot , nDecVlliq ) //Valor "antecipado"
					
					RecLock('FIF',.F.)
						FIF->FIF_VLBRUT	:= nValOrig
						FIF->FIF_VLLIQ	:= nValAnt
					MsUnlock()
				EndIf
				
				(cArqReg200)->( DbSkip() )
			EndDo
		
		EndIf
	
	Else //Lote de parcelas normais, apenas acerto o valor já existente no registro 100
		
		If (cArqReg200)->( DbSeek( (cArqReg100)->( CODEST + CODLOJ + NRORES ) ) ) // CODEST + CODLOJ + NURESU
			
			While !(cArqReg200)->( Eof() ) .And. (cArqReg100)->( CODEST + CODLOJ + NRORES ) == (cArqReg200)->( CODEST + CODLOJ + NURESU )
				
				If (cArqReg100)->PARC == (cArqReg200)->PARC
					
					FIF->( DbSetOrder(1) )
					FIF->( DbSeek( (cArqReg200)->KEYFIF ) )
					
					RecLock('FIF',.F.)
						FIF->FIF_VLBRUT	:= (cArqReg100)->VRORIG
						FIF->FIF_VLLIQ	:= (cArqReg100)->VRANT
					MsUnlock()

				EndIf
				
				(cArqReg200)->( DbSkip() )
			EndDo
		
		EndIf
	
	EndIf

	(cArqReg100)->(DbSkip())

EndDo

RestArea( aArea )
Return