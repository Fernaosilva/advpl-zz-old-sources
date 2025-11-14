#INCLUDE "rwmake.ch"
#INCLUDE "ap5mail.ch"
#INCLUDE "protheus.ch"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE 'TOPCONN.CH'

// ##########################################################################################
// Projeto:
// Modulo : SIGAGFE
// Fonte  : ALUGFE05
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 11/11/16 | Ricardo (MRC)     | Baixa Mensagens de NF-e                    |
// ---------+-------------------+--------------------------------------------+---------------
// 13/01/17 | Andre (MRC)       | Renomeia e Move arquivo para \NeoGrid\In   |
// ---------+-------------------+--------------------------------------------+---------------
// 31/03/17 | Ricardo Lima(MRC) | Gera sequencial para o nome do arquivo XML |
// ---------+-------------------+--------------------------------------------+---------------
// 07/04/17 | Ricardo Lima(MRC) | Processa em lote de 10 arquivos            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function ALUGFE05()

Local oMessage
Local oPopServer
Local cPopServer	:= "pop.crownembalagens.com.br"						//"email-ssl.com.br"
Local cAccount		:= ""
Local cPwd			:= ""
Local nPortPop		:= 110
Local nPopResult	:= 0
Local nMessages		:= 0
Local nMessage		:= 0
Local lMessageDown	:= .F.
Local nCount		:= 0
Local nAtach		:= 0
Local nMessageDown 	:= 0
Local lSave			:= .F.

Local cFile			:= "\xmlnfe\new\"

Private aAttInfo
Private lWeb := .F.

//VERIFICA SE ESTA RODANDO VIA MENU OU SCHEDULE
If Select("SX6") == 0
	lWeb := .T.
	RpcSetType(3)
	RpcSetEnv("01", "01")
EndIf

dbSelectArea("SM0")

Private cIniFile	:= GetADV97()
Private cStartPath 	:= GetPvProfString( GetEnvServer(), "RootPath", "ERROR", cIniFile ) + "\XMLNFE\NEW\"

Private aContas		:= { {"nf-e_geral@crownembalagens.com.br" , "!@NFE.crown2016", "01" } }
//Private aContas		:= { {"alerta.ti@crownembalagens.com.br" , "!@NFE.crown2017", "01" } }

Private nPOSXML := 0

//VERIFICA SE O NOME DO ENSERVER É HOMOLOG
If !GetEnvServer() $ "HOMOLOG|ENV_COM|DESENV|DESENV_ANDRE|"
	For zX :=1 To Len(aContas)
		cAccount	:= aContas[zX][1] //CONTA
		cPwd		:= aContas[zX][2] //SENHA

		//Configura a pasta para receber o xml da filial correta    ?
		cStartPath 	:= GetPvProfString(GetEnvServer(), "RootPath", "ERROR", cIniFile ) + "\XMLNFE\NEW\"

		oPopServer := TMailManager():New()

		oPopServer:Init(cPopServer , "", cAccount, cPwd, nPortPop)

		If ( (nPopResult := oPopServer:PopConnect()) == 0)

			//Conta quantas mensagens ha no servidor
			oPopServer:GetNumMsgs(@nMessages)

			conout(" ")
			conout(Replicate("=",80))
			conout(OemtoAnsi(" A conta: " + cAccount + ", Contem " + StrZero(nMessages, 08) + " mensagem(s)" ) )
			conout(Replicate("=",80))

			If( nMessages > 0 )
				oMessage := TMailMessage():New()

				//Verifica todas mensagens no servidor
				For nMessage := 1 To nMessages
					oMessage:Clear()
					nPopResult := oMessage:Receive( oPopServer, nMessage)

					If (nPopResult == 0 ) //Recebido com sucesso?

						nCount			:= 0
						lMessageDown	:= .F.

						//Verifica todos anexos da mensagem e os salva
						For nAtach := 1 to oMessage:getAttachCount()

							aAttInfo	:= oMessage:getAttachInfo( nAtach )
							cMessage	:= oMessage:GetAttach(nAtach)

							IF "PROTCTE" $ UPPER(cMessage) .OR. "PROTNFE" $ UPPER(cMessage) // ".XML" $ UPPER(aAttInfo[1])
							    aAttInfo[1] := substr( cMessage , at( "Id=" , cMessage ) + 7 , 44 ) + ".XML"

								oMessage:SaveAttach(nAtach, cStartPath + aAttInfo[ 1 ] )

								lMessageDown := .T.

								ConOut(" ")
								ConOut(Replicate("=", 80) )
								ConOut("Recebido o arquivo " + aAttInfo[ 1 ] )
								ConOut(Replicate("=", 80 ) )

							Endif
					     Next

					Endif

					// apaga e-mail
					oPopServer:DeleteMsg( nMessage )
					ConOut(" ")
		     		ConOut(Replicate("=", 80 ) )
		     		ConOut("e-mail apagado .")
		     		ConOut(Replicate("=", 80 ) )

					If lMessageDown
						nMessageDown++
					Endif
				Next
			Endif

			oPopServer:PopDisconnect()

		Endif

	NEXT
Endif

//CHAMANDO FUNCAO PARA RENOMEAR E MOVER ARQUIVO ENTRE PASTA DO NEOGRID
U_fProcGFE05()

If lWeb
	RpcClearEnv()
EndIf

Return



// ##########################################################################################
// Projeto:
// Modulo : SIGAGFE
// Fonte  : fProcGFE05
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 13/01/17 | Andre (MRC)       | Renomeia e Move arquivo para \NeoGrid\In   |
// ---------+-------------------+--------------------------------------------+---------------
// 10/03/17 | Andre (MRC)       | Antes de gravar o arquivo na parta         |\NeoGrid\In
//          |                   | \NeoGrid\In estou verificando se o mesmo   |
//          |                   | existe na tabela CKOCOL para evitar        |
//          |                   | error.log                                  |
// ---------+-------------------+--------------------------------------------+---------------
// 10/04/17 | Andre (MRC)       | Retirado validação com base na versão do   |
//          |                   | TOTVS Colaboração 2.0                      |
//          |                   | Deixado apenas função para renomear arquivo|
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function fProcGFE05()

	Local _oXML			:= Nil
	Local _cDiretorio	:= "\xmlnfe\new\"
	Local cError		:= ""
	Local cWarning		:= ""
	Local _aArquivos	:= {}
	Local _nX			:= 1
	Local cNomeArq		:= ""
	Local cArqCKO		:= ""
	Local cQuery		:= ""
	Local cSeqXML		:= "0"

	_aArquivos	:= DIRECTORY( _cDiretorio + "*.xml" )

	For _nX := 1 to LEN( _aArquivos )

		cNomeArq	:= _cDiretorio + _aArquivos[ _nX ][ 01 ]

		_oXml 		:= XmlParserFile( cNomeArq, "_", @cError, @cWarning )

		ConOut("Processando o arquivo: " + _aArquivos[ _nX ][ 01 ] )

		If !Empty( _oXml )

			If XmlChildEx( _oXml, "_NFEPROC" ) <> Nil

				If AllTrim( _oXml:_NFeProc:REALNAME ) == "nfeProc"

					cArqCKO := ""
					cArqCKO	:= "109_" + _oXml:_NFeProc:_NFe:_infNFe:_emit:_CNPJ:text + _oXml:_NFeProc:_NFe:_infNFe:_ide:_nNf:text + _oXml:_NFeProc:_NFe:_infNFe:_ide:_serie:text

					If SELECT("TRBGFE") > 0
						dbSelectArea("TRBGFE")
						dbCloseArea()
					Endif

					//VERIFICANDO SE ARQUIVO JA EXISTE NA TABELA CKOCOL ANTES DE EXECUTAR FUNCAO DE COPIA ENTRE PASTAS
					cQuery	:= ""
					cQuery  := " SELECT "
					cQuery	+= "     COUNT( * ) CKOOK "
					cQuery	+= " FROM " + RetSQLName("CKO") + " CKO"
					cQuery	+= " WHERE "
					cQuery	+= "     CKO.CKO_ARQUIV LIKE '" + cArqCKO + "%'"
					cQuery	+= " AND CKO.D_E_L_E_T_  = ' '"
					cQuery	:= ChangeQuery( cQuery )

					MemoWrite("ALUGFE05.SQL", cQuery )
					dbUseArea(.T., "TopConn", TCGenQry(, , cQuery), "TRBGFE", .F., .F. )
					dbSelectArea("TRBGFE")

					If TRBGFE->CKOOK = 0
						//RENOMEIA O ARQUIVO E MOVE PARA PASTA \NEOGRIG\IN
						__CopyFile( cNomeArq , "\xmlnfe\new\copia\109_" + _oXml:_NFeProc:_NFe:_infNFe:_emit:_CNPJ:text + _oXml:_NFeProc:_NFe:_infNFe:_ide:_nNf:text + _oXml:_NFeProc:_NFe:_infNFe:_ide:_serie:text + "1.XML")			//__CopyFile( cNomeArq , "\xmlnfe\new\copia\109_" + DTOS( dDatabase ) + StrTran( Time(), ":", "" ) + _aArquivos[ _nX ][ 01 ] )

						FRename( cNomeArq, GetMV("MV_NGINN") + "\109_" + _oXml:_NFeProc:_NFe:_infNFe:_emit:_CNPJ:text + _oXml:_NFeProc:_NFe:_infNFe:_ide:_nNf:text + _oXml:_NFeProc:_NFe:_infNFe:_ide:_serie:text + "1.XML" )			//FRename( cNomeArq, GetMV("MV_NGINN") + "\109_" + DTOS( dDatabase ) + StrTran( Time(), ":", "" ) + _aArquivos[ _nX ][ 01 ] )

						ConOut(" ")
						ConOut(Replicate("=", 80) )
						ConOut("Movendo arquivo para diretorio " + GetMV("MV_NGINN") + " " + _aArquivos[ _nX ][ 01 ] )
						ConOut(Replicate("=", 80 ) )
					Else
						If SELECT("TRBGFE") > 0
							dbSelectArea("TRBGFE")
							dbCloseArea()
						Endif

						//VERIFICANDO SE ARQUIVO JA EXISTE NA TABELA CKOCOL ANTES DE EXECUTAR FUNCAO DE COPIA ENTRE PASTAS
						cQuery	:= ""
						cQuery  := " SELECT MAX(SUBSTR(CKO_ARQUIV,26,1)) CKOSEQ "
						cQuery	+= " FROM " + RetSQLName("CKO") + " CKO"
						cQuery	+= " WHERE "
						cQuery	+= "     CKO.CKO_ARQUIV LIKE '" + cArqCKO + "%'"
						cQuery	+= " AND CKO.D_E_L_E_T_  = ' '"
						cQuery	:= ChangeQuery( cQuery )

						MemoWrite("ALUGFE05.SQL", cQuery )
						dbUseArea(.T., "TopConn", TCGenQry(, , cQuery), "TRBGFE", .F., .F. )
						dbSelectArea("TRBGFE")

						If TRBGFE->CKOSEQ = "."
							cSeqXML := "1"
						Else
							cSeqXML := SOMA1(TRBGFE->CKOSEQ)
						Endif

						__CopyFile( cNomeArq , "\xmlnfe\new\copia\109_" + _oXml:_NFeProc:_NFe:_infNFe:_emit:_CNPJ:text + _oXml:_NFeProc:_NFe:_infNFe:_ide:_nNf:text + _oXml:_NFeProc:_NFe:_infNFe:_ide:_serie:text + cSeqXML + ".XML")			//__CopyFile( cNomeArq , "\xmlnfe\new\copia\109_" + DTOS( dDatabase ) + StrTran( Time(), ":", "" ) + _aArquivos[ _nX ][ 01 ] )

						FRename( cNomeArq, GetMV("MV_NGINN") + "\109_" + _oXml:_NFeProc:_NFe:_infNFe:_emit:_CNPJ:text + _oXml:_NFeProc:_NFe:_infNFe:_ide:_nNf:text + _oXml:_NFeProc:_NFe:_infNFe:_ide:_serie:text + cSeqXML + ".XML" )			//FRename( cNomeArq, GetMV("MV_NGINN") + "\109_" + DTOS( dDatabase ) + StrTran( Time(), ":", "" ) + _aArquivos[ _nX ][ 01 ] )

						ConOut(" ")
						ConOut(Replicate("=", 80) )
						ConOut("Movendo arquivo para diretorio " + GetMV("MV_NGINN") + " " + _aArquivos[ _nX ][ 01 ] )
						ConOut(Replicate("=", 80 ) )

						//ConOut(" ")
						//ConOut(Replicate("=", 80) )
						//ConOut("Aquivo XML encontrado na Tabela CKO. Por isso nao sera importado pelo TOTVS Colaboracao")
						//ConOut("Movendo arquivo para diretorio " + GetMV("MV_NGINN") + " " + _aArquivos[ _nX ][ 01 ] )
						//ConOut(Replicate("=", 80 ) )

					Endif

					dbSelectArea("TRBGFE")
					dbCloseArea()

				Endif

			ElseIf XmlChildEx( _oXml, "_CTEPROC" ) <> Nil

				If AllTrim( _oXml:_CteProc:REALNAME ) == "cteProc"

					//RETIRADO TRATAMENTO DA VERSÃO TOTVS COLABORACAO 2.0
					//SERA UTILIZADO CONFIGURACAO DA VERSAO 1.0
					//AJUSTES EM 10/04/17
					/*
					cArqCKO := ""
					cArqCKO	:= "214_" + _oXml:_CteProc:_CTe:_infCTe:_emit:_CNPJ:text + _oXml:_CteProc:_CTe:_infCTe:_ide:_nCt:text + _oXml:_CteProc:_CTe:_infCTe:_ide:_serie:text

					If SELECT("TRBGFE") > 0
						dbSelectArea("TRBGFE")
						dbCloseArea()
					Endif

					//VERIFICANDO SE ARQUIVO JA EXISTE NA TABELA CKOCOL ANTES DE EXECUTAR FUNCA DE COPIA ENTRE PASTAS
					cQuery	:= ""
					cQuery  := " SELECT "
					cQuery	+= "     COUNT( * ) CKOOK "
					cQuery	+= " FROM " + RetSQLName("CKO") + " CKO"
					cQuery	+= " WHERE "
					cQuery	+= "     CKO.CKO_ARQUIV LIKE '" + cArqCKO + "%'"
					cQuery	+= " AND CKO.D_E_L_E_T_  = ' '"
					cQuery	:= ChangeQuery( cQuery )

					MemoWrite("ALUGFE05.SQL", cQuery )
					dbUseArea(.T., "TopConn", TCGenQry(, , cQuery), "TRBGFE", .F., .F. )
					dbSelectArea("TRBGFE")

					If TRBGFE->CKOOK = 0
						//RENOMEIA O ARQUIVO E MOVE PARA PASTA \GFE
						__CopyFile( cNomeArq , "\xmlnfe\new\copia\214_" + _oXml:_CteProc:_CTe:_infCTe:_emit:_CNPJ:text + _oXml:_CteProc:_CTe:_infCTe:_ide:_nCt:text + _oXml:_CteProc:_CTe:_infCTe:_ide:_serie:text + "1.XML" )			//__CopyFile( cNomeArq , "\xmlnfe\new\copia\214_" + DTOS( dDatabase ) + StrTran( Time(), ":", "" ) + _aArquivos[ _nX ][ 01 ] )

						//FRename( cNomeArq, GetMV("MV_XMLDIR") + "\214_" + _oXml:_CteProc:_CTe:_infCTe:_emit:_CNPJ:text + _oXml:_CteProc:_CTe:_infCTe:_ide:_nCt:text + _oXml:_CteProc:_CTe:_infCTe:_ide:_serie:text + "1.XML" )

						ConOut(" ")
						ConOut(Replicate("=", 80) )
						ConOut("Movendo arquivo para diretorio " + GetMV("MV_XMLDIR") + " " + _aArquivos[ _nX ][ 01 ] )
						ConOut(Replicate("=", 80 ) )
					Else
						//
						If SELECT("TRBGFE") > 0
							dbSelectArea("TRBGFE")
							dbCloseArea()
						Endif

						//VERIFICANDO SE ARQUIVO JA EXISTE NA TABELA CKOCOL ANTES DE EXECUTAR FUNCAO DE COPIA ENTRE PASTAS
						cQuery	:= ""
						cQuery  := " SELECT MAX(SUBSTR(CKO_ARQUIV,26,1)) CKOSEQ "
						cQuery	+= " FROM " + RetSQLName("CKO") + " CKO"
						cQuery	+= " WHERE "
						cQuery	+= "     CKO.CKO_ARQUIV LIKE '" + cArqCKO + "%'"
						cQuery	+= " AND CKO.D_E_L_E_T_  = ' '"
						cQuery	:= ChangeQuery( cQuery )

						MemoWrite("ALUGFE05.SQL", cQuery )
						dbUseArea(.T., "TopConn", TCGenQry(, , cQuery), "TRBGFE", .F., .F. )
						dbSelectArea("TRBGFE")

						If TRBGFE->CKOSEQ = "."
							cSeqXML := "1"
						Else
							cSeqXML := SOMA1(TRBGFE->CKOSEQ)
						Endif

						//RENOMEIA O ARQUIVO E MOVE PARA PASTA \GFE
						__CopyFile( cNomeArq , "\xmlnfe\new\copia\214_" + _oXml:_CteProc:_CTe:_infCTe:_emit:_CNPJ:text + _oXml:_CteProc:_CTe:_infCTe:_ide:_nCt:text + _oXml:_CteProc:_CTe:_infCTe:_ide:_serie:text + cSeqXML + ".XML" )			//__CopyFile( cNomeArq , "\xmlnfe\new\copia\214_" + DTOS( dDatabase ) + StrTran( Time(), ":", "" ) + _aArquivos[ _nX ][ 01 ] )

						//FRename( cNomeArq, GetMV("MV_XMLDIR") + "\214_" + _oXml:_CteProc:_CTe:_infCTe:_emit:_CNPJ:text + _oXml:_CteProc:_CTe:_infCTe:_ide:_nCt:text + _oXml:_CteProc:_CTe:_infCTe:_ide:_serie:text + cSeqXML + ".XML" )

						ConOut(" ")
						ConOut(Replicate("=", 80) )
						ConOut("Movendo arquivo para diretorio " + GetMV("MV_XMLDIR") + " " + _aArquivos[ _nX ][ 01 ] )
						ConOut(Replicate("=", 80 ) )

						//ConOut(" ")
						//ConOut(Replicate("=", 80) )
						//ConOut("Aquivo XML encontrado na Tabela CKO. Por isso nao sera importado pelo TOTVS Colaboracao")
						//ConOut("Movendo arquivo para diretorio " + GetMV("MV_XMLDIR") + " " + _aArquivos[ _nX ][ 01 ] )
						//ConOut(Replicate("=", 80 ) )

					Endif

					dbSelectArea("TRBGFE")
					dbCloseArea()
					*/

					FRename( cNomeArq, "\xmlnfe\new\214_" + _oXml:_CteProc:_CTe:_infCTe:_emit:_CNPJ:text + _oXml:_CteProc:_CTe:_infCTe:_ide:_nCt:text + _oXml:_CteProc:_CTe:_infCTe:_ide:_serie:text + ".XML" )

					ConOut(" ")
					ConOut(Replicate("=", 80) )
					ConOut("Renomeando arquivo " + _aArquivos[ _nX ][ 01 ] + ". Para Importação do CTE utilizar rotina Importar-CTe do SIGAGFE")
					ConOut(Replicate("=", 80 ) )

				Endif

			Else
				FRename( cNomeArq, _cDiretorio + "NPRO\" + _aArquivos[ _nX ][ 01 ] )
				ConOut(" ")
				ConOut(Replicate("=", 80) )
				ConOut("Movendo arquivo para diretorio \XMLNFE\NEW\NPRO\" + " " + _aArquivos[ _nX ][ 01 ] )
				ConOut(Replicate("=", 80 ) )
			Endif
		Else
		 	FRename( cNomeArq, _cDiretorio + "NPRO\" + _aArquivos[ _nX ][ 01 ] )
			ConOut(" ")
			ConOut(Replicate("=", 80) )
			ConOut("Movendo arquivo para diretorio \XMLNFE\NEW\NPRO\" + " " + _aArquivos[ _nX ][ 01 ] )
			ConOut(Replicate("=", 80 ) )
		Endif
	Next

Return