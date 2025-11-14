#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "GFEXCONV.CH"
#INCLUDE "FWMVCDEF.CH"

#DEFINE _CDEMIT TamSx3("GU3_CDEMIT")[1]
#DEFINE _FILIAL TamSX3("GW1_FILIAL")[1]
#DEFINE SIMPLES Chr( 39 )
#DEFINE DUPLAS Chr( 34 )

Static Function ConfigServidor()

	Local oServIP
	Local cServIP := "localhost      "
	Local oODBCCad
	Local cODBCCad := "MGTRP               "
	Local oODBCMov
	Local cODBCMov := "MOVTRP              "
	Local oButton1
	Local oButton2
	Local oSay1
	Local oSay2
	Local oSay3
	Local oSay4
	Local oSay5
	Local oSay6
	Local lRet := .F.
	Static oDlg

	  DEFINE MSDIALOG oDlg TITLE "Configuração da conexão" FROM 000, 000  TO 200, 320 COLORS 0, 16777215 PIXEL

	    @ 020, 015 SAY oSay1 PROMPT "Servidor:" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	    @ 016, 080 MSGET oServIP VAR cServIP SIZE 060, 010 OF oDlg COLORS 0, 16777215 PIXEL
	    @ 041, 015 SAY oSay2 PROMPT "ODBC Cadastros:" SIZE 053, 007 OF oDlg COLORS 0, 16777215 PIXEL
	    @ 037, 080 MSGET oODBCCad VAR cODBCCad SIZE 060, 010 OF oDlg COLORS 0, 16777215 PIXEL
	    @ 060, 015 SAY oSay3 PROMPT "ODBC Movimentação:" SIZE 055, 009 OF oDlg COLORS 0, 16777215 PIXEL
	    @ 057, 080 MSGET oODBCMov VAR cODBCMov SIZE 060, 010 OF oDlg COLORS 0, 16777215 PIXEL
	    @ 028, 012 SAY oSay4 PROMPT "Ip do servidor Progress com o driver ODBC configurado" SIZE 144, 007 OF oDlg COLORS 8421504, 16777215 PIXEL
	    @ 048, 012 SAY oSay5 PROMPT "Nome do Driver ODBC da base de Cadastros do TMS" SIZE 147, 007 OF oDlg COLORS 8421504, 16777215 PIXEL
	    @ 068, 012 SAY oSay6 PROMPT "Nome do Driver ODBC da base de Movimentação do TMS" SIZE 152, 007 OF oDlg COLORS 8421504, 16777215 PIXEL
	    @ 079, 063 BUTTON oButton1 PROMPT "Ok" SIZE 037, 012 OF oDlg PIXEL ACTION {||lRet := .T. , oDlg:End()}
	    @ 079, 103 BUTTON oButton2 PROMPT "Cancelar" SIZE 037, 012 OF oDlg PIXEL  ACTION {||oDlg:End()}

	  ACTIVATE MSDIALOG oDlg CENTERED

	  If lRet
	  	cServerIP := Alltrim(cServIP)
	  	cODBCC := Alltrim(cODBCCad)
	  	cODBCM := Alltrim(cODBCMov)
	  EndIf

Return lRet

Static Function Processtab()

	Local nI := 0
	Local nX := 0
	Local nBase := 0
	//MELHORIA: Estas variáveis podem ser solicitadas por uma tela de programa ou lidas de um arquivo de configuração
	/*Local cEmpresa  := "99"
	Local cCodFil   := "01" - Não é utilizado no programa. Ele utiliza a filial e empresa logados.*/
	Local cDriver   := "ODBC"
	Local aDatabase := {}
	Local cServidor := cServerIP
	Local aTabelas  := {}
	Local aArea     := GetArea()
	Local cGerarLog
	//Private cArqLog    := NewLogFile()
	Private oDBCnx
	//Private lGravaLog  := .T.
	Private nQtdTabReg := 1
	Private nContTab   := 1
	Private aEmitentetr := {}
	Private aRedespacho := {}
	Private aNfTr       := {}
	Private aVeiculo    := {}
	Private aProprie    := {}
	Private aCidade     := {}
	Private aProdCli    := {}
	Private aParamFrete := {}
	Private nRelTimeIni
	Private ConvLog
	Private ResultLog
	//Grava no app server a data de início da conversão.
	ProcRegua(0)
	IncProc("Carregando tabelas do TMS.")
	

	cGerarLog := If(lCheckHLog == .T., "2", "1")

	ConvLog := GFELog():New("Conversao_tms_x_gfe", "Conversão TMS 4.01 x GFE", cGerarLog)
	ConvLog:Add( Time() + " - " + "Iniciando processo de Conversão")
	
	ResultLog := GFELog():New("Relatorio_TMS_X_GFE", "Relatório de Conversão TMS x GFE", "2")
	ResultLog:Add("Processo               GFE Descrição                                 Tempo        Registros  Total")
	ResultLog:Add("---------------------- --- ----------------------------------------- ------------ ---------- ----------")

	cAlias := GetNextAlias()

	oDBCnx := connectDB(cDriver, cODBCC, cServidor, .F.)
	If oDBCnx == NIL
		Return NIL
	EndIf

	aCampos := getDbFields( "cidade-tr", oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf
	TabCidade("cidade-tr")

	If lCkEstTr
		aCampos := getDbFields( "emitente-tr", oDBCnx )
		If aCampos == NIL
			Return NIL
		EndIf
		TabEstr("emitente-tr")
	EndIf

	aCampos := getDbFields( "redespachante", oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf
	TabRedes("redespachante")

	aCampos := getDbFields( "veiculo", oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf
	TabVeiculo("veiculo")

	aCampos := getDbFields( "proprietario", oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf
	TabProprie("proprietario")

	If lCkProCli
		aCampos := getDbFields( "prod-cliente", oDBCnx )
		If aCampos == NIL
			Return NIL
		EndIf
		TabProdCli("prod-cliente")
	EndIf
	
	aCampos := getDbFields( "param-ctrl-frete", oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf
	TabParamFr("param-ctrl-frete")

	oDBCnx:CloseConnection()
	oDBCnx:Finish()

	RestArea( aArea )

	//Movimentações
	If lCkTabFr
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "tf-cliente"  , cODBCC } )
		aadd( aTabelas , { "tf-cli-prod" , cODBCC } )
	Endif

	If lCkDocCa
		aadd( aDatabase , cODBCM)
		aadd( aTabelas  , { "nota-fiscal-tr" , cODBCM } )
	Endif

	If lCkRoman
		If aScan( aDatabase , {|x| x ==  cODBCM }) == 0
			aadd( aDatabase , cODBCM)
		Endif
		aadd( aTabelas  , { "romaneio"        , cODBCM })
		aadd( aTabelas  , { "romaneio-ajuste" , cODBCM })
	Endif

	If lCkCalcs
		If aScan( aDatabase , {|x| x ==  cODBCM }) == 0
			aadd( aDatabase , cODBCM)
		Endif
		aadd( aTabelas  , { "pre-con"      , cODBCM })
	Endif

	If lCkDocFr
		If aScan( aDatabase , {|x| x ==  cODBCM }) == 0
			aadd( aDatabase , cODBCM)
		Endif
		aadd( aTabelas  , { "docto-frete"      , cODBCM })
	Endif

	If lCkFatFr
		If aScan( aDatabase , {|x| x ==  cODBCM }) == 0
			aadd( aDatabase , cODBCM)
		Endif
		aadd( aTabelas  , { "fatura-frete"      , cODBCM })
	Endif

	If lCkPreFa
		If aScan( aDatabase , {|x| x ==  cODBCM }) == 0
			aadd( aDatabase , cODBCM)
		Endif
		aadd( aTabelas  , { "pre-fatura"      , cODBCM })
	Endif

	If lCkMovCt
		If aScan( aDatabase , {|x| x ==  cODBCM }) == 0
			aadd( aDatabase , cODBCM)
		Endif
		//aadd( aTabelas  , { "rateio-nf-contabil"  , cODBCM }) //rateio está sendo gerado no GFE. Função GFEGerRat()
		aadd( aTabelas  , { "movct-tr1"  , cODBCM })
		aadd( aTabelas  , { "movct-tr2"  , cODBCM })
	Endif

	IF lCkConTr
		If aScan( aDatabase , {|x| x ==  cODBCM }) == 0
			aadd( aDatabase , cODBCM)
		Endif
		aadd( aTabelas  , { "contrato"  , cODBCM })
		aadd( aTabelas  , { "movct-tr3"  , cODBCM })
	Endif

	IF lCkOcorr
		If aScan( aDatabase , {|x| x ==  cODBCM }) == 0
			aadd( aDatabase , cODBCM)
		Endif
		aadd( aTabelas  , { "ocorrencia"  , cODBCM })
	Endif

	//Parâmetros
	If lCkIntErp
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "integracao-erp"   , cODBCC } )
	EndIf

	If lCkParVen
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "param-vendas"     , cODBCC } )
	EndIf

	If lCkParCtFr
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "param-ctrl-frete" , cODBCC } )
	EndIf

	If lCkPConEmb
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "param-contab-emb" , cODBCC } )
	EndIf

	If lCkParTrib
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "param-tributacao" , cODBCC } )
	EndIf

	If lCkParCont
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "param-contrato"   , cODBCC } )
	EndIf

	//Tabelas de Cadastro

	If lCkProCli
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "prod-cliente"       , cODBCC } )
	EndIf

	If lCkCidTr
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "cidade-tr"       , cODBCC } )
	EndIf

	If lCkCdMot
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "motorista"       , cODBCC } )
	EndIf

	If lCkCdEmb
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "embalagem"       , cODBCC } )
	EndIf

	If lCkMotOco
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "mot-ocor"        , cODBCC } )
	EndIf

	If lCkTpOco
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "tipo-ocorrencia" , cODBCC } )
	EndIf

	If lCkTpMOco
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "tp-mot-ocor"     , cODBCC } )
	EndIf

	If lCkCalCom
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "calen-coml-tr"   , cODBCC } )
	EndIf

	If lCkFxIr
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "faixas-ir"       , cODBCC } )
	EndIf

	If lCkGrCli
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "gr-cli-tr"       , cODBCC } )
	EndIf

	If lCkRegCep
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "regiao-cep"      , cODBCC } )
	EndIf

	If lCkRegCid
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "regiao-cidade"   , cODBCC } )
	EndIf

	If lCkRegTr
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "regiao-tr"       , cODBCC } )
	EndIf

	If lCkTabIr
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "tabela-ir"       , cODBCC } )
	EndIf

	If lCkTpVei
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "tipo-veiculo"    , cODBCC } )
	EndIf

	If lCkUsuEst
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "usuario-estabel" , cODBCC } )
	EndIf

	If lCkCdVei
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "veiculo"         , cODBCC } )
	EndIf

	If lCkConEmi
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "cont-emit-tr"    , cODBCC } )
	EndIf

	If lCkTpNf
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "tipo-nf"         , cODBCC } )
	EndIf

	If lCkTpOp
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "tipo-operacao"   , cODBCC } )
	EndIf

	If lCkTFProd
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "tf-produto"      , cODBCC } )
	EndIf

	If lCkTfTpProd
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "tf-tp-produto"   , cODBCC } )
	EndIf

	If lCkUfTr
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "uf-tr"           , cODBCC } )
	EndIf

	If lCkEmitTr
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "emitente-tr"     , cODBCC } )
		aadd( aTabelas , { "negoc-embarcador"     , cODBCC } )
		aadd( aTabelas , { "proprietario"     , cODBCC } )
	EndIf

	If lCkEstTr
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "estabelec-tr"    , cODBCC } )
	EndIf

	If lCkConCon
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "conta-contab-tr" , cODBCC } )
	EndIf

	If lCkConEmb
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "conta-embarc"    , cODBCC } )
	EndIf

	If lCkTabSuf
		If aScan( aDatabase , {|x| x ==  cODBCC}) == 0
			aadd( aDatabase , cODBCC)
		Endif
		aadd( aTabelas , { "tab-suframa"     , cODBCC } )
	EndIf
	//Fim

	ConvLog:Add( Time() + " - " + "Iniciando conversão de dados...")
	ConvLog:Add( Time() + " - " + "Tabelas selecionadas para conversão:")

	For nX := 1 to Len(aTabelas)
		ConvLog:Add( Time() + " - " + "Tabela: " + aTabelas[nX][1])
	Next

	ProcRegua(Len(aTabelas))

	// Conexão com o banco de dados do tms 4.01
		For nBase := 1 to len(aDatabase)
		aArea := GetArea()
		oDBCnx := connectDB(cDriver, aDatabase[nBase], cServidor, .F.)
		If oDBCnx == NIL
			Return NIL
		EndIf
		ConvLog:Add( Time() + " - " + "Iniciando conexão com a base de dados do TMS 4.01...")
		ConvLog:Add( Time() + " - " + "Driver: " + cDriver)
		ConvLog:Add( Time() + " - " + "Servidor: " + cServidor)
		ConvLog:Add( Time() + " - " + "Base de dados: " + aDatabase[nBase])


			For nI := 1 to len( aTabelas )
				If aTabelas[nI][2] == aDatabase[nBase]
					/*oDBCnx := connectDB(cDriver, aDatabase[nBase], cServidor)
					If oDBCnx == NIL
						Return NIL
					EndIf*/
					IncProc("Tabela: " + Alltrim(Str(nContTab)) + " de " + Alltrim(Str(Len(aTabelas))) + ". Tabela: " + aTabelas[nI][1])
					convTable( aTabelas[nI][1], oDBCnx )
					/*oDBCnx:CloseConnection()
					oDBCnx:Finish()*/

					nContTab ++
				Endif
			Next nI
		// finalizacao da conexao
		ConvLog:Add( Time() + " - " + "Finalizando conexão com a base de dados" + aDatabase[nBase] + "do TMS 4.01...")
		// Finaliza a conexão com o banco de dados
		//conout( Time() + " - " + "Fechou CNX 2" )
		oDBCnx:CloseConnection()
		oDBCnx:Finish()
		RestArea( aArea )
	Next nBase
	//Finaliza o ambiente
	//RpcClearEnv()
	ConvLog:Add( Time() + " - " + "Fim do processo de conversão.")
	ConvLog:EndLog()
	ResultLog:EndLog()
Return NIL

/*----------------------------------------------------------------------------
Executa o processo de conversao para a tabela fornecida
----------------------------------------------------------------------------*/
Static Function convTable( cNomeTab, oDBCnx )

	//leitura da tabela do banco de dados conectado
	ConvLog:Add( Time() + " - " + "Iniciando leitura dos dados da base...")

	// Pega uma alias, que será usada nas funções subsequentes
	cAlias := GetNextAlias()

	aCampos := getDbFields( cNomeTab, oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	Do Case
		Case cNomeTab == "nota-fiscal-tr"
			readDtNfC( "nota-fiscal-tr", aCampos, oDBCnx)
		Case cNomeTab == "romaneio"
			readDtRom( "romaneio", aCampos, oDBCnx )
		Case cNomeTab == "pre-con"
			readDtPreC( "pre-con", aCampos, oDBCnx)
		Case cNomeTab == "docto-frete"
			readDtCte( "docto-frete", aCampos, oDBCnx)
		Case cNomeTab == "fatura-frete"
			readDtFat( "fatura-frete", aCampos, oDBCnx)
		Case cNomeTab == "pre-fatura"
			readDtPreF( "pre-fatura", aCampos, oDBCnx)
		Case cNomeTab == "contrato"
			readDtCon( "contrato", aCampos, oDBCnx)
		Case cNomeTab == "rateio-nf-contabil"
			readDtRat( "rateio-nf-contabil", aCampos, oDBCnx)
		Case cNomeTab == "movct-tr1"
			readDtMov( "Pre", aCampos, oDBCnx)
		Case cNomeTab == "movct-tr2"
			readDtMov( "Doc", aCampos, oDBCnx)
		Case cNomeTab == "movct-tr3"
			readDtMov( "Con", aCampos, oDBCnx)
		Case cNomeTab == "romaneio-ajuste"
			ReadDtRomA("romaneio-ajuste", aCampos, oDBCnx)
		Otherwise
			readData( cNomeTab, aCampos, oDBCnx )
	EndCase

	//Chama as funções que fazem a gravação no GFE, primeiramente as tabelas de cadastro e em seguida
	//as tabelas de movimentação.

	ConvLog:Add( Time() + " - " + "Iniciando gravação dos dados no Frete Embarcador...")
	ConvLog:Add( Time() + " - " + "Gravando tabela " + cNomeTab)
	ConvLog:Save()

	Do Case
		Case cODBCC $ oDBCnx:CDBMSALIAS
			Do Case
				Case cNomeTab == "cidade-tr"         //1
					writeGU7( cNomeTab, aCampos )
				Case cNomeTab == "motorista"         //2
					writeGUU( cNomeTab, aCampos )
				Case cNomeTab == "embalagem"         //3
					writeGUG( cNomeTab, aCampos )
				Case cNomeTab == "mot-ocor"	         //4
					writeGU6( cNomeTab, aCampos )
				Case cNomeTab == "tipo-ocorrencia"   //5
					writeGU5( cNomeTab, aCampos )
				Case cNomeTab == "tp-mot-ocor"    	 //6
					writeGU4( cNomeTab, aCampos )
			 	Case cNomeTab == "integracao-erp"    //7
			 		writeCadErp( cNomeTab, aCampos )
			 	Case cNomeTab == "param-vendas"      //8
			 		writeAprtab( cNomeTab, aCampos )
				Case cNomeTab == "param-ctrl-frete"  //9
					writectrl( cNomeTab, aCampos )
				Case cNomeTab == "param-contab-emb"  //10
					writeCtb( cNomeTab, aCampos )
				Case cNomeTab == "param-tributacao"  //11
					writeTrib( cNomeTab, aCampos )
				Case cNomeTab == "param-contrato"    //12
					writeCont( cNomeTab, aCampos )
				Case cNomeTab == "calen-coml-tr"     //13
					writeCalen( cNomeTab, aCampos )
				Case cNomeTab == "faixas-ir"         //14
					writeFxir( cNomeTab, aCampos )
				Case cNomeTab == "gr-cli-tr"         //15
					writeGrCli( cNomeTab, aCampos )
				Case cNomeTab == "regiao-cep"        //16
					writeReCep( cNomeTab, aCampos )
				Case cNomeTab == "regiao-cidade"     //17
					writeReCid( cNomeTab, aCampos )
				Case cNomeTab == "regiao-tr"         //18
					writeReTr( cNomeTab, aCampos )
				Case cNomeTab == "tabela-ir"        // 19
					writeTabIr( cNomeTab, aCampos )
				Case cNomeTab == "tipo-veiculo"     // 20
					writeTpVei( cNomeTab, aCampos )
				Case cNomeTab == "usuario-estabel"   //21
					writeUsuEsb( cNomeTab, aCampos )
				Case cNomeTab == "veiculo"           //22
					writeVeiculo( cNomeTab, aCampos )
				Case cNomeTab == "cont-emit-tr"      //23
					writeContEmi( cNomeTab, aCampos )
				Case cNomeTab == "tipo-nf"           //24
					writeTipNf( cNomeTab, aCampos )
				Case cNomeTab == "tipo-operacao"     //25
					writeTpOpe( cNomeTab, aCampos )
				Case cNomeTab == "tf-produto"	     //26
					writeTfPro( cNomeTab, aCampos )
				Case cNomeTab == "tf-tp-produto"     //27
					writeTfTpPr( cNomeTab, aCampos )
				Case cNomeTab == "uf-tr"             //28
					writeUfTr( cNomeTab, aCampos )
				Case cNomeTab == "emitente-tr"       // 29
					If lCkEmitTr
						writeEmit( cNomeTab, aCampos )
					EndIf
				Case cNomeTab == "negoc-embarcador"
					NegocEmbarc( cNomeTab , aCampos )
				Case cNomeTab == "proprietario"
					Proprietario( cNomeTab , aCampos )
				Case cNomeTab == "estabelec-tr"      // 30
					writeEstab( cNomeTab, aCampos )
				Case cNomeTab == "conta-contab-tr"   // 31
					writeContCb( cNomeTab, aCampos )
				Case cNomeTab == "conta-embarc"      // 32
					writeCtbEm( cNomeTab, aCampos )
				Case cNomeTab == "tf-cliente"        // 33
					writetfCli( cNomeTab, aCampos )
				Case cNomeTab == "tf-cli-prod"       // 34
					writeCliPro( cNomeTab, aCampos )
				Case cNomeTab == "tab-suframa"
					writeTabSuf( cNomeTab, aCampos )
				Case cNomeTab == "prod-cliente"
					If lCkProCli
						writeProCli( cNomeTab, aCampos )
					Endif
			EndCase
		Case cODBCM $ oDBCnx:CDBMSALIAS
			Do Case
				Case cNomeTab == "nota-fiscal-tr"
					writeNfCli( cNomeTab, aCampos )
				Case cNomeTab == "romaneio"           //36
					writeRoman( cNomeTab, aCampos )
				Case cNomeTab == "romaneio-ajuste"    //37
					writeRomAj( cNomeTab, aCampos )
				Case cNomeTab == "pre-con"    //38
					writePreco( cNomeTab, aCampos )
				Case cNomeTab == "docto-frete"
					writeDocFr( cNomeTab, aCampos )
				Case cNomeTab == "fatura-frete"
					writeFarFr( cNomeTab, aCampos )
				Case cNomeTab == "pre-fatura"
					writePreFat( cNomeTab, aCampos )
				//Case cNomeTab == "rateio-nf-contabil"
				//	writeRatNf( cNomeTab, aCampos )
				Case cNomeTab == "movct-tr1"
					writeMovct( cNomeTab, "Pre" )
				Case cNomeTab == "movct-tr2"
					writeMovct( cNomeTab, "Doc" )
				Case cNomeTab == "movct-tr3"
					writeMovct( cNomeTab, "Con" )
				Case cNomeTab == "contrato"
					writeContra( cNomeTab, aCampos )
				Case cNomeTab == "ocorrencia"
					readDtOcor( "ocorrencia", aCampos, oDBCnx, "NF")
					writeOcorr( cNomeTab, aCampos )
					readDtOcor( "ocorrencia", aCampos, oDBCnx, "ROM")
					writeOcorr( cNomeTab, aCampos )
			EndCase
	EndCase

Return NIL

/*-----------------------------------------------------------------------------
//Função para gravar os dados provenientes da tabela prod-cliente do TMS - GUK
//----------------------------------------------------------------------------*/
Static Function writeProCli ( cNomeTab, aCampos )

	Local cItem
	Local cProTrc
	Local cValPadrao := GetMv("MV_CDCLFR")

	ProcRegua(Len(cAlias)) //Barra de progressão.

	dbSelectArea("GUK")
	dbSetOrder(1)
	While !(cAlias)->( EOF() )

		cItem := getContent( cNomeTab , "cd-produto-cliente")
		cProTrc := getContent( cNomeTab , "cd-produto-trc")

		IncProc("Gravando Tabela GUK - prod-cliente")

		If cValToChar(cProTrc) != cValToChar(cValPadrao)
			If 	(dbSeek(xFilial("GUK") + PadR(Alltrim(cItem), TamSX3("GUK_ITEM")[1] )) != .T.) .AND. ;
				(dbSeek(xFilial("GUK") + PadR(Alltrim(Upper(cItem)), TamSX3("GUK_ITEM")[1] )) != .T.) .AND. ;
				(dbSeek(xFilial("GUK") + PadR(Alltrim(Lower(cItem)), TamSX3("GUK_ITEM")[1] )) != .T.)

				RecLock ("GUK", .T.)
					GUK->GUK_FILIAL := xFilial("GUK")
					GUK->GUK_ITEM   := Alltrim(cItem)
					GUK->GUK_DSITEM := getContent( cNomeTab , "ds-produto")
					GUK->GUK_CDCLFR := cValToChar(cProTrc)
					GUK->GUK_TPITEM := ""
				MsUnlock("GUK")

				ConvLog:Add( Time() + " - " +  "Valores gravados: " )
				ConvLog:Add( Time() + " - " +  Space(4) + "GUK_FILIAL: " + GUK->GUK_FILIAL )
				ConvLog:Add( Time() + " - " +  Space(4) + "GUK_ITEM:   " + GUK->GUK_ITEM   )
				ConvLog:Add( Time() + " - " +  Space(4) + "GUK_DSITEM: " + GUK->GUK_DSITEM )
				ConvLog:Add( Time() + " - " +  Space(4) + "GUK_CDCLFR: " + GUK->GUK_CDCLFR )
				ConvLog:Add( Time() + " - " +  Space(4) + "GUK_TPITEM: " + GUK->GUK_TPITEM )
			Else
		   	   ConvLog:Add( Time() + " - " +  "CHAVE DUPLICADA: Item já está cadastrado com código " + AllTrim( cItem ) )
			EndIf
		Else
	   		ConvLog:Add( Time() + " - " +  "Item cadastrado no TMS com a Classificação de Frete Padrão: " + AllTrim( cValToChar(cValPadrao) ) + " . Registro não importado para o GFE." )
		EndIf

	(cAlias)->( dbSkip() )
	EndDo

	GUK->(dbCloseArea())

Return cAlias

/*-----------------------------------------------------------------------------
//Grava os dados obtidos na tabela GU7 - cidades
//----------------------------------------------------------------------------*/
Static Function writeGU7( cNomeTab, aCampos )
	Local cNrCid
	Local cNmCidade
	Local cCodPais
	Local nCountRecNo := 0
	Local nCountGU7 := 0

	ProcRegua(0)
	IncProc("Gravando GU7 [Cidades]")
	AddLogHeader("Gravando GU7 [Cidades]")
	RelInicio()

	dbSelectArea("GU7")
	dbSetOrder(01)

	While !(cAlias)->( EOF() )
		nCountRecNo++
		cNrCid := Alltrim(Str(getContent( cNomeTab, "nr-cidade" )))
		cNmCidade := Acento(UPPER(getContent( cNomeTab, "nm-completo" ) ) )
		conout("NrCid...: " + cNrCid)
		conout("NmCidade: " + cNmCidade)
		
		If Empty(cNmCidade)
			cNmCidade := ""
		EndIf
		
		
		If !Empty(cNrCid)
			If !dbSeek(xFilial("GU7") + cNrCid )
				nCountGU7++
				IncProc("Gravando GU7 [Cidades]. Reg: " + AllTrim(Str(nCountGU7)))
				
				cCodPais := getContent( cNomeTab, "ds-pais" )
				
				RecLock( "GU7", .T. )
					GU7->GU7_FILIAL := xFilial( "GU7" )
					GU7->GU7_NRCID  := cNrCid
					GU7->GU7_NMCID  := cNmCidade
					GU7->GU7_CDUF   := getContent( cNomeTab, "cd-uf" )
					GU7->GU7_CDPAIS := getContent( cNomeTab, "ds-pais" )
					GU7->GU7_SIGLA  := getContent( cNomeTab, "ds-sigla" )
					GU7->GU7_SUFRAM := getContent( cNomeTab, "id-tb-suframa" )
					GU7->GU7_CEPINI := getContent( cNomeTab, "nr-cep-inicial" )
					GU7->GU7_CEPFIM := getContent( cNomeTab, "nr-cep-final" )
					GU7->GU7_PCISS  := getContent( cNomeTab, "pc-iss" )
					GU7->GU7_SIT    := "1"
				MsUnLock( "GU7" )
				ConfirmSX8()
				
				AddLogRecord("GU7", {"GU7_NRCID","GU7_NMCID","GU7_CDUF","GU7_CDPAIS"}, 1)
				
				If Empty(cCodPais)
					// AddLogError("País não encontrado: " + getContent(cNomeTab, "ds-pais2") + ". Cidade cadastrada com país em branco.")
					AddLogError("País não encontrado. Cidade '" + AllTrim(cNrCid) + "' cadastrada com país em branco.", 1)
				EndIf
			Else
				AddLogError("CHAVE DUPLICADA: Cidade já está cadastrada com código " + AllTrim(cNrCid))
			EndIf
		Else
			AddLogError("Cidade com código em branco: " + AllTrim(cNmCidade))
		Endif
			
		(cAlias)->( dbSkip() )
	EndDo

	GU7->(dbCloseArea())
	
	RelAdd("cidade-tr", "GU7", "Cidades", nCountGU7, nCountRecNo)

Return NIL

/*-----------------------------------------------------------------------------
//Grava os dados obtidos na tabela GUU - Motoristas e ajudantes
//----------------------------------------------------------------------------*/
Static Function writeGUU( cNomeTab, aCampos )
	Local cCdMtr := ""
	Local nCountRecNo := 0
	Local nCountGUU := 0
	
	ProcRegua(0)
	IncProc("Gravando GUU [Motoristas]")
	AddLogHeader("Gravando GUU [Motoristas]")
	RelInicio()	
	
	dbSelectArea( "GUU" )
	dbSetOrder(01)

	While !(cAlias)->( EOF() )
		nCountRecNo++
		cCdMtr := getContent( cNomeTab, "cd-motorista" )

		If !dbSeek( xFilial("GUU") + cCdMtr )
			nCountGUU++
			IncProc("Gravando GUU [Motoristas]. Registro: " + AllTrim(Str(nCountGUU)))
			
			RecLock( "GUU", .T. )
				GUU->GUU_FILIAL := xFilial( "GUU" )
				GUU->GUU_CDMTR  := cCdMtr
				GUU->GUU_NMMTR  := getContent( cNomeTab, "nm-motorista" )
			   	GUU->GUU_PSEUD  := ""  // Campo inexistente no TMS 4.01
				GUU->GUU_TPMTR  := "1" // Campo tem finalidade diferente do campo id-tipo-motorista (1-proprio, 2-agregado, 3-carreteiro)
				GUU->GUU_IDFED  := getContent( cNomeTab, "nr-cgc-cpf" )
				GUU->GUU_RG     := getContent( cNomeTab, "nr-identidade" )
				GUU->GUU_ORGEXP := getContent( cNomeTab, "ds-orgao-exp" )
				GUU->GUU_CDTRP  := ""  // Campo inexistente no TMS 4.01, depende de outra tabela - GU3
				GUU->GUU_SIT    := getContent( cNomeTab, "cd-situacao" )
				GUU->GUU_DTSIT  := getContent( cNomeTab, "dt-situacao" )
				GUU->GUU_DSSIT  := getContent( cNomeTab, "ds-situacao" )
				//GUU->GUU_OBS    := getContent( cNomeTab, "ds-observacao" )
			MsUnlock( "GUU" )
			
			AddLogRecord("GUU", {"GUU_FILIAL","GUU_CDMTR","GUU_NMMTR","GUU_IDFED"}, 1)
		Else
			AddLogError(STR0014 + AllTrim( cCdMtr ), 1) //"CHAVE DUPLICADA: Motorista já está cadastrado com código "
		EndIf

		(cAlias)->( dbSkip() )
	EndDo

	GUU->(dbCloseArea())
	
	RelAdd("motoristas", "GUU", "Motoristas", nCountGUU, nCountRecNo)

Return NIL

Static Function writeGUG( cNomeTab, aCampos )
	Local cCdUnit
	Local nCountRecNo := 0
	Local nCountGUG := 0

	ProcRegua(0)
	AddLogHeader("Gravando GUG [Embalagens]")
	RelInicio()
	
	dbSelectArea("GUG")
	dbSetOrder(01)

	While !(cAlias)->( EOF() )
		nCountRecNo++

		If !dbSeek(xFilial("GUG") + Upper(PadR(cCdUnit, 12)))
			nCountGUG++
			IncProc("Gravando GUG [Embalagens]. Reg: " + AllTrim(Str(nCountGUG)))
			
			RecLock("GUG",.T.)
				GUG->GUG_FILIAL  := xFilial("GUG")
				GUG->GUG_CDUNIT  := cCdUnit
				GUG->GUG_DSUNIT  := getContent( cNomeTab, "des-embalagem")
				GUG->GUG_TARA    := 0
				GUG->GUG_VOLUME  := 0
				GUG->GUG_VOLOCU  := 0
				GUG->GUG_SIT     := "1"
			MsUnlock("GUG")
			
			AddLogRecord("GUG", {"GUG_CDUNIT","GUG_DSUNIT"}, 1)
		Else
			AddLogError(STR0015 + AllTrim( cCdUnit ) ) //"CHAVE DUPLICADA: Unitilizador já está cadastrado com código "
		EndIf

		(cAlias)->( dbSkip() )
	EndDo

	GUG->(dbCloseArea())
	
	RelAdd("embalagem", "GUG", "Embalagens", nCountGUG, nCountRecNo)

Return Nil

/*-----------------------------------------------------------------------------
//Grava os dados obtidos na tabela GU6 - Motivo da ocorrência
//----------------------------------------------------------------------------*/
Static Function writeGU6( cNomeTab, aCampos )
	Local cCodMot
	Local nCountRecNo := 0
	Local nCountGU6 := 0
                     
	ProcRegua(0)
	IncProc("Gravando GU6 [Mot. Ocorren]")
	AddLogHeader("Gravando GU6 [Mot. Ocorren]")
	RelInicio()

	dbSelectArea("GU6")
	dbSetOrder(1)

	While !(cAlias)->( EOF() )
		nCountRecNo++
		cCodMot := getContent( cNomeTab, "cd-motivo" )

		IncProc("Gravando tabela GU6 - motivo ocor.")

		If !dbSeek(xFilial("GU6") + cCodMot )
          	nCountGU6++
          	IncProc("Gravando GU6 [Mot. Ocorren]. Reg: " + AllTrim(Str(nCountGU6)))
          	
			RecLock("GU6",.T.)
				GU6->GU6_FILIAL := xFilial("GU6")
				GU6->GU6_CDMOT  := cCodMot
				GU6->GU6_PROVOC := getContent( cNomeTab, "cd-provocado-por")
				GU6->GU6_DESC   := getContent( cNomeTab, "ds-motivo"       )
				GU6->GU6_APRAUT := getContent( cNomeTab, "log-1"           )
				GU6->GU6_SIT    := "1"
			MsUnlock("GU6")
			
			AddLogRecord("GU6", {"GU6_CDMOT","GU6_DESC"}, 1)
		Else
			AddLogError(STR0016 + AllTrim( cCodMot ) )//"CHAVE DUPLICADA: Motivo já está cadastrado com código "
		Endif

		(cAlias)->( dbSkip() )
	EndDo

	GU6->(dbCloseArea())
	
	RelAdd("mot-ocor", "GU6", "Motivo Ocorrência", nCountGU6, nCountRecNo)

Return Nil

/*-----------------------------------------------------------------------------
//Grava os dados obtidos na tabela GU5 - Tipo da ocorrência
//----------------------------------------------------------------------------*/
Static Function writeGU5( cNomeTab, aCampos )
	Local cCdTipo
	Local cDescon
	Local nCountRecNo := 0
	Local nCountGU5 := 0
	
	ProcRegua(0)
	IncProc("Gravando GU5 [Tipo Ocorrência]")
	AddLogHeader("Gravando GU5 [Tipo Ocorrência]")
	RelInicio()
	
	dbSelectArea("GU5")
	dbSetOrder(1)
	
	While !(cAlias)->( EOF() )
		nCountRecNo++
		cDescon := getContent( cNomeTab, "id-tipo-ocorrencia")
		cCdTipo := getContent( cNomeTab, "cd-tipo")
	
		If cDescon != "4"
	
			If !dbSeek(xFilial("GU5") + cCdTipo )
	      		nCountGU5++
	      		IncProc("Gravando GU5 [Tp. Ocorrên]. Reg: " + AllTrim(Str(nCountGU5)))
	      		
				RecLock("GU5",.T.)
					GU5->GU5_FILIAL := xFilial("GU5")
					GU5->GU5_CDTIPO := cCdTipo
					GU5->GU5_DESC   := getContent( cNomeTab, "ds-tp-ocor")
					GU5->GU5_EVENTO := getContent( cNomeTab, "id-tipo-ocorrencia")
					GU5->GU5_TPCALC := getContent( cNomeTab, "GU5_TPCALC",.T.)
					GU5->GU5_CANCDC := "2"
					GU5->GU5_RATPER := getContent( cNomeTab, "log-2")
					GU5->GU5_ACAODF := getContent( cNomeTab, "int-2")
					GU5->GU5_SIT    := "1"
				MsUnLock("GU5")
				
				AddLogRecord("GU5", {"GU5_CDTIPO","GU5_DESC"}, 1)
	
				/*ConvLog:Add( Time() + " - " +  STR0012 ) //"Valores gravados: "
				ConvLog:Add( Time() + " - " +  Space(4) + "GU5_FILIAL: " + GU5->GU5_FILIAL )
				ConvLog:Add( Time() + " - " +  Space(4) + "GU5_CDTIPO: " + GU5->GU5_CDTIPO )
				ConvLog:Add( Time() + " - " +  Space(4) + "GU5_DESC: "   + GU5->GU5_DESC   )
				ConvLog:Add( Time() + " - " +  Space(4) + "GU5_EVENTO: " + GU5->GU5_EVENTO )
				ConvLog:Add( Time() + " - " +  Space(4) + "GU5_TPCALC: " + GU5->GU5_TPCALC )
				ConvLog:Add( Time() + " - " +  Space(4) + "GU5_CANCDC: " + GU5->GU5_CANCDC )
				ConvLog:Add( Time() + " - " +  Space(4) + "GU5_RATPER: " + GU5->GU5_RATPER )
				ConvLog:Add( Time() + " - " +  Space(4) + "GU5_ACAODF: " + GU5->GU5_ACAODF )
				ConvLog:Add( Time() + " - " +  Space(4) + "GU5_SIT: "    + GU5->GU5_SIT    )
				*/
	
			Else
				AddLogError(STR0017 + AllTrim( cCdTipo ) )//"CHAVE DUPLICADA: Tipo ocorrencia já está cadastrado com código "
			Endif
		Else
			AddLogerror(STR0018 + AllTrim( cCdTipo ) ) //"REGISTRO DECONSIDERADO: Tipo ocorrencia inexistente para o Frete Embarcador "
		Endif
	
		(cAlias)->( dbSkip() )
	EndDo
	
	GU5->(dbCloseArea())
	
	RelAdd("tipo-ocorrencia", "GU5", "Tipo Ocorrencia", nCountGU5, nCountRecNo)
	
Return Nil

/*-----------------------------------------------------------------------------
//Grava os dados obtidos na tabela GU4 - Tipo x Motivo da ocorrência
//----------------------------------------------------------------------------*/
Static Function writeGU4( cNomeTab, aCampos )
	Local cCdMot
	Local cCdTipo
	Local nCountRecNo := 0
	Local nCountGU4 := 0
	
	ProcRegua(Len(cAlias))
	IncProc("Gravando GU4 [Tp x Mot Ocor]")
	AddLogHeader("Gravando GU4 [Tipo x Motivo da Ocorrência]")
	RelInicio()
	

	dbSelectArea("GU4")
	dbSetOrder(1)

	While !(cAlias)->( EOF() )
		nCountRecNo++
		
		cCdMot  := getContent( cNomeTab, "cd-motivo" )
		cCdTipo := getContent( cNomeTab, "cd-tipo"   )

		If !dbSeek(xFilial("GU4") + PadR(cCdMot, TamSX3("GU4_CDMOT")[1]) + PadR(cCdTipo, TamSX3("GU4_CDTIPO")[1]) )
  			nCountGU4++
    		IncProc("Gravando GU4 [Tp x Mot Ocor]. Reg: " + AllTrim(Str(nCountGU4)))
    		
			RecLock("GU4",.T.)
				GU4->GU4_FILIAL := xFilial("GU4")
				GU4->GU4_CDMOT  := cCdMot
				GU4->GU4_CDTIPO := cCdTipo
			MsUnLock("GU4")
			
			AddLogRecord("GU4", {"GU4_CDMOT","GU4_CDTIPO"}, 1)
		Else
			AddLogError(STR0019 + AllTrim( cCdMot ) ) //"CHAVE DUPLICADA: Tipo X Motivo Ocorrencia já está cadastrado com código "
		Endif

		(cAlias)->( dbSkip() )
	EndDo

	GU4->(dbCloseArea())
	
	RelAdd("tp-mot-ocor", "GU4", "Tipo x Motivo da Ocorrência", nCountGU4, nCountRecNo)

Return Nil

/*-----------------------------------------------------------------------------
// Início gravação dos Parâmetros
//----------------------------------------------------------------------------*/
Static Function writeCadErp( cNomeTab, aCampos )

	////conout( Time() + " - " + 'writeCadERP ' + cNomeTab )

	PUTMV("MV_CADERP", getContent( cNomeTab, "cod-modulo" ))

	ConvLog:Add( Time() + " - " +  STR0012 ) //"Valores gravados: "
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_CADERP: " + GetMv("MV_CADERP"))

Return Nil

Static Function writeAprTab( cNomeTab, aCampos )

	PUTMV("MV_APRTAB" , getContent( cNomeTab, "char-1" ))
	PUTMV("MV_UMPESO" , getContent( cNomeTab, "cd-unidade-peso" ))

	ConvLog:Add( Time() + " - " +  STR0012 ) //"Valores gravados: "
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_APRTAB: " + GetMv("MV_APRTAB"))

Return Nil

Static Function writectrl( cNomeTab, aCampos )
////conout( Time() + " - " + 'writeCTRL ' + cNomeTab )

	PUTMV("MV_ESCTAB", 	getContent( cNomeTab, "id-selecao-frete"       				))
	PUTMV("MV_CRIRAT", 	getContent( cNomeTab, "id-rateio-frete"        				))
	PUTMV("MV_CALSER", 	getContent( cNomeTab, "char-1"        ,, 1  ,1 					))
	PUTMV("MV_CALREN", 	getContent( cNomeTab, "char-1"        ,, 2  ,1 					))
	PUTMV("MV_CALDEV", 	getContent( cNomeTab, "char-1"        ,, 3  ,1 					))
	PUTMV("MV_OBCOMP", 	getContent( cNomeTab, "char-1"        ,, 11 ,1 					))
	PUTMV("MV_OBSERV", 	getContent( cNomeTab, "char-1"        ,, 11 ,1 					))
	PUTMV("MV_OBREEN", 	getContent( cNomeTab, "char-1"        ,, 12 ,1 					))
	PUTMV("MV_OBDEV",  	getContent( cNomeTab, "char-1"        ,, 13 ,1 					))
	PUTMV("MV_OBNENT", 	getContent( cNomeTab, "char-1"        ,, 14 ,1 					))
	PUTMV("MV_PFENTR", 	getContent( cNomeTab, "char-1"        ,, 15 ,1 					))
	PUTMV("MV_DCNEG" , 	getContent( cNomeTab, "char-1"        ,, 17 ,1 					))
	PUTMV("MV_CFAGRUP", getContent( cNomeTab, "id-conf-fatura",,    ,  ,"MV_CFAGRUP"	))
	PUTMV("MV_CFVLFAT", getContent( cNomeTab, "id-conf-fatura",,    ,  ,"MV_CFVLFAT"	))
	PUTMV("MV_CFCONPG", getContent( cNomeTab, "id-conf-fatura",,    ,  ,"MV_CFCONPG"	))
	PUTMV("MV_DCOUT" , 	getContent( cNomeTab, "id-conf-ctrc"  ,,    ,  ,"MV_DCOUT" 	))
	PUTMV("MV_DCABE" , 	getContent( cNomeTab, "id-conf-ctrc"  ,,    ,  ,"MV_DCABE" 	))
	PUTMV("MV_DCTOT" , 	getContent( cNomeTab, "id-conf-ctrc"  ,,    ,  ,"MV_DCTOT" 	))
	PUTMV("MV_CFVLVA", 	getContent( cNomeTab, "val-max-tolerancia"						))
	PUTMV("MV_CFPCVA", 	getContent( cNomeTab, "val-pct-tolerancia"						))
	PUTMV("MV_DCVAL" , 	getContent( cNomeTab, "dec-1"									))
	PUTMV("MV_DCPERC", 	getContent( cNomeTab, "dec-2"									))

	ConvLog:Add( Time() + " - " +  STR0012 ) //"Valores gravados: "
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_ESCTAB: "  + GetMv("MV_ESCTAB" 		))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_CRIRAT: "  + GetMv("MV_CRIRAT" 		))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_CALSER: "  + GetMv("MV_CALSER" 		))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_CALREN: "  + GetMv("MV_CALREN" 		))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_CALDEV: "  + GetMv("MV_CALDEV" 		))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_OBCOMP: "  + GetMv("MV_OBCOMP" 		))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_OBSERV: "  + GetMv("MV_OBSERV" 		))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_OBREEN: "  + GetMv("MV_OBREEN" 		))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_OBDEV: "   + GetMv("MV_OBDEV"  		))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_OBNENT: "  + GetMv("MV_OBNENT" 		))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_PFENTR: "  + GetMv("MV_PFENTR" 		))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_CFAGRUP: " + GetMv("MV_CFAGRUP"		))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_CFVLFAT: " + GetMv("MV_CFVLFAT"		))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_CFCONPG: " + GetMv("MV_CFCONPG"		))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_DCOUT: "   + GetMv("MV_DCOUT"  		))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_DCABE: "   + GetMv("MV_DCABE"  		))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_DCTOT: "   + GetMv("MV_DCTOT"  		))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_CFVLVA: "  + STR(GetMv("MV_CFVLVAR" )	))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_CFPCVA: "  + STR(GetMv("MV_CFPCVAR" )	))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_DCVAL: "   + STR(GetMv("MV_DCVAL"   )	))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_DCPERC: "  + STR(GetMv("MV_DCPERC"  )	))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_DCNEG: "   + GetMv("MV_DCNEG"  		))

	Return Nil

Static Function writeCtb( cNomeTab, aCampos )

	////conout( Time() + " - " + 'writeCTB ' + cNomeTab )

	PUTMV("MV_PSGRP1", getContent( cNomeTab, "val-peso-grp-1" ))
	PUTMV("MV_PSGRP2", getContent( cNomeTab, "val-peso-grp-2" ))
	PUTMV("MV_PSGRP3", getContent( cNomeTab, "val-peso-grp-3" ))
	PUTMV("MV_PSGRP4", getContent( cNomeTab, "val-peso-grp-4" ))
	PUTMV("MV_PSGRP5", getContent( cNomeTab, "val-peso-grp-5" ))
	PUTMV("MV_PSGRP6", getContent( cNomeTab, "vli-peso-grp-6" ))
	PUTMV("MV_PSGRP7", getContent( cNomeTab, "vli-peso-grp-7" ))
	PUTMV("MV_TPGRP1", ActGrupo( getContent( cNomeTab, "char-1" ,, 1 ,2 )))
	PUTMV("MV_TPGRP2", ActGrupo( getContent( cNomeTab, "char-1" ,, 3 ,2 )))
	PUTMV("MV_TPGRP3", ActGrupo( getContent( cNomeTab, "char-1" ,, 5 ,2 )))
	PUTMV("MV_TPGRP4", ActGrupo( getContent( cNomeTab, "char-1" ,, 7 ,2 )))
	PUTMV("MV_TPGRP5", ActGrupo( getContent( cNomeTab, "char-1" ,, 9 ,2 )))
	PUTMV("MV_TPGRP6", ActGrupo( getContent( cNomeTab, "char-1" ,, 11 ,2 )))
	PUTMV("MV_TPGRP7", ActGrupo( getContent( cNomeTab, "char-1" ,, 13 ,2 )))
	PUTMV("MV_DTULFE", getContent( cNomeTab, "data-1"))
	PUTMV("MV_TPGERA", getContent( cNomeTab, "char-2" ,, 2  ,1))
	//PUTMV("MV_TABPRO", getContent( cNomeTab, "char-2" ,, 4  ,4))
	//PUTMV("MV_NEGPRO", getContent( cNomeTab, "char-2" ,, 8  ,4))
	//PUTMV("MV_EMIPRO", getContent( cNomeTab, "MV_EMIPRO",.T.))
	PUTMV("MV_DSOFIT", getContent( cNomeTab, "cod-item"))
	PUTMV("MV_DSOFDT", getContent( cNomeTab, "char-2" ,, 13 ,1))

	//Provisao("estabelec-tr")

	ConvLog:Add( Time() + " - " +  STR0012 ) //"Valores gravados: "
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_PSGRP1: " + Alltrim(STR(GetMv("MV_PSGRP1"))))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_PSGRP2: " + Alltrim(STR(GetMv("MV_PSGRP2"))))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_PSGRP3: " + Alltrim(STR(GetMv("MV_PSGRP3"))))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_PSGRP4: " + Alltrim(STR(GetMv("MV_PSGRP4"))))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_PSGRP5: " + Alltrim(STR(GetMv("MV_PSGRP5"))))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_PSGRP6: " + Alltrim(STR(GetMv("MV_PSGRP6"))))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_PSGRP7: " + Alltrim(STR(GetMv("MV_PSGRP7"))))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_TPGRP1: " + GetMv("MV_TPGRP1"))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_TPGRP2: " + GetMv("MV_TPGRP2"))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_TPGRP3: " + GetMv("MV_TPGRP3"))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_TPGRP4: " + GetMv("MV_TPGRP4"))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_TPGRP5: " + GetMv("MV_TPGRP5"))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_TPGRP6: " + GetMv("MV_TPGRP6"))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_TPGRP7: " + GetMv("MV_TPGRP7"))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_DTULFE: " + DTOS(GetMv("MV_DTULFE")))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_TPGERA: " + GetMv("MV_TPGERA"))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_TABPRO: " + GetMv("MV_TABPRO"))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_NEGPRO: " + GetMv("MV_NEGPRO"))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_EMIPRO: " + Alltrim(GetMv("MV_EMIPRO" )))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_DSOFIT: " + GetMv("MV_DSOFIT"))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_DSOFDT: " + GetMv("MV_DSOFDT"))

Return Nil

Static Function writeTrib( cNomeTab, aCampos )
////conout( Time() + " - " + 'writeTRIB ' + cNomeTab )

	PUTMV("MV_PCPIS"  , getContent( cNomeTab, "pc-pis"     ))
	PUTMV("MV_PCCOFI" , getContent( cNomeTab, "pc-confins" ))
	PUTMV("MV_ISSBAPI", getContent( cNomeTab, "log-1"      ))

	ConvLog:Add( Time() + " - " +  STR0012 ) //"Valores gravados: "
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_PCPIS: "   + Alltrim(STR(GetMv("MV_PCPIS" ))))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_PCCOFI: "  + Alltrim(STR(GetMv("MV_PCCOFI"))))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_ISSBAPI: " + GetMv("MV_ISSBAPI"))

Return Nil

Static Function writeCont( cNomeTab, aCampos )
////conout( Time() + " - " + 'writeCont ' + cNomeTab )

	PUTMV("MV_BASIRF"  , getContent( cNomeTab, "pc-base-ir"     	  ))
	PUTMV("MV_MINIRF"  , getContent( cNomeTab, "vl-min-desc-ir" 	  ))
	PUTMV("MV_PCSEST"  , getContent( cNomeTab, "pc-sest-senat"  	  ))
	PUTMV("MV_DEDSES"  , getContent( cNomeTab, "id-deduz-sest-senat"  ))
	PUTMV("MV_PCINEM"  , getContent( cNomeTab, "pc-inss-emp"          ))
	PUTMV("MV_PCINAU"  , getContent( cNomeTab, "pc-inss-terc"         ))
	PUTMV("MV_DEDINS"  , getContent( cNomeTab, "log-1"			      ))
	PUTMV("MV_VLMXRE"  , getContent( cNomeTab, "vl-lim-ret-inss-terc" ))
	PUTMV("MV_BASINS"  , getContent( cNomeTab, "char-1" ,,   67,6     ))
	PUTMV("MV_APRTAB"  , getContent( cNomeTab, "log-2"	              ))
	PUTMV("MV_CADFRO"  , "") //Campo inexistente no TMS 4.01 Valor default sera branco
	PUTMV("MV_MOTOR"   , "") //Campo inexistente no TMS 4.01 Valor default sera branco
	PUTMV("MV_CDCLFR"  , "") //Campo inexistente no TMS 4.01 Valor default sera branco
	PUTMV("MV_ESPDF1"  , "") //Campo inexistente no TMS 4.01 Valor default sera branco
	PUTMV("MV_ESPDF2"  , "") //Campo inexistente no TMS 4.01 Valor default sera branco
	PUTMV("MV_GETDADE" , "") //Campo inexistente no TMS 4.01 Valor default sera branco
	PUTMV("MV_GETDADL" , "") //Campo inexistente no TMS 4.01 Valor default sera branco
	PUTMV("MV_MOTCAN"  , "") //Campo inexistente no TMS 4.01 Valor default sera branco
	PUTMV("MV_RELACNT" , "") //Campo inexistente no TMS 4.01 Valor default sera branco
	PUTMV("MV_RELPSW"  , "") //Campo inexistente no TMS 4.01 Valor default sera branco
	PUTMV("MV_RELSERV" , "") //Campo inexistente no TMS 4.01 Valor default sera branco
	PUTMV("MV_TIPREG"  , "") //Campo inexistente no TMS 4.01 Valor default sera branco
	PUTMV("MV_CFOFR1"  , "") //Campo inexistente no TMS 4.01 Valor default sera branco
	PUTMV("MV_CFOFR2"  , "") //Campo inexistente no TMS 4.01 Valor default sera branco

	ConvLog:Add( Time() + " - " +  STR0012 ) //"Valores gravados: "
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_BASIRF: "  + Alltrim(STR(GetMv("MV_BASIRF" ))))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_MINIRF: "  + Alltrim(STR(GetMv("MV_MINIRF" ))))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_PCSEST: "  + Alltrim(STR(GetMv("MV_PCSEST" ))))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_DEDSES: "  + Alltrim(    GetMv("MV_DEDSES" )))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_PCINEM: "  + Alltrim(STR(GetMv("MV_PCINEM" ))))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_PCINAU: "  + Alltrim(STR(GetMv("MV_PCINAU" ))))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_DEDINS: "  + Alltrim(    GetMv("MV_DEDINS" )))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_VLMXRE: "  + Alltrim(STR(GetMv("MV_VLMXRE" ))))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_BASINS: "  + Alltrim(STR(GetMv("MV_BASINS" ))))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_APRTAB: "  + Alltrim(    GetMv("MV_APRTAB" )))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_CADFRO: "  + Alltrim(    GetMv("MV_CADFRO" )))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_MOTOR: "   + Alltrim(    GetMv("MV_MOTOR"   )))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_CDCLFR: "  + Alltrim(    GetMv("MV_CDCLFR"  )))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_ESPDF1: "  + Alltrim(    GetMv("MV_ESPDF1"  )))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_ESPDF2: "  + Alltrim(    GetMv("MV_ESPDF2"  )))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_GETDADE: " + Alltrim(    GetMv("MV_GETDADE" )))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_GETDADL: " + Alltrim(    GetMv("MV_GETDADL" )))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_MOTCAN: "  + Alltrim(    GetMv("MV_MOTCAN"  )))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_RELACNT: " + Alltrim(    GetMv("MV_RELACNT" )))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_RELPSW: "  + Alltrim(    GetMv("MV_RELPSW"  )))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_RELSERV: " + Alltrim(    GetMv("MV_RELSERV" )))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_TIPREG: "  + Alltrim(    GetMv("MV_TIPREG"  )))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_UMPESO: "  + Alltrim(    GetMv("MV_UMPESO"  )))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_CFOFR1: "  + Alltrim(    GetMv("MV_CFOFR1"  )))
	ConvLog:Add( Time() + " - " +  Space(4) + "MV_CFOFR2: "  + Alltrim(    GetMv("MV_CFOFR2"  )))

Return Nil
// Fim gravação dos Parâmetros

Static Function writeCalen( cNomeTab, aCampos )
	Local dData
	Local nCountRecNo := 0
	Local nCountGUW := 0
	
	ProcRegua(0)
	IncProc("Gravando GUW [Calend. Com.]")
	AddLogHeader("Gravando GUW [Calend. Com.]")
	RelInicio()

	dbSelectArea("GUW")
	dbSetOrder(1)
	While !(cAlias)->( EOF() )

		dData  := getContent( cNomeTab, "data" )

		If !dbSeek(xFilial("GUW") + dData )
			nCountGUW++
			IncProc("Gravando GUW [Calend. Com.]. Reg: " + AllTrim(Str(nCountGUW)))
			RecLock("GUW",.T.)
				GUW->GUW_FILIAL := xFilial("GUW") //aColsFil
				GUW->GUW_DATA   := Stod(dData)
				GUW->GUW_TPDIA  := getContent( cNomeTab, "tipo-dia" )
				GUW->GUW_DSDNU  := ""
			MsUnLock("GUW")
			
			// AddLogRecord("GUW", {"GUW_DATA","GUW_TPDIA","GUW_DSDNU"}, 1)
		Else
			AddLogError(STR0020 + AllTrim( dData ) ) // "CHAVE DUPLICADA: Data informada já está cadastrado com a data "
		Endif

		(cAlias)->( dbSkip() )
	EndDo

	GUW->(dbCloseArea())
	
	RelAdd("calen-coml-tr", "GUW", "Calendário Comercial", nCountGUW, nCountRecNo)
Return Nil

/*-----------------------------------------------------------------------------
// Grava GUI - Faixas de IRRF
//----------------------------------------------------------------------------*/
Static Function writeFxir( cNomeTab, aCampos )
	Local dInival
	Local nBaIrIn
	Local nBaIrFn
	Local nSeq  := 1
	Local nCountRecNo := 0
	Local nCountGUI := 0
	
	ProcRegua(0)
	IncProc("Gravando GUI [Faixa IRRF]")
	AddLogHeader("Gravando GUI [Faixa IRRF]")
	RelInicio()

	dbSelectArea("GUI")
	dbSetOrder(1)
	While !(cAlias)->( EOF() )
		nCountRecNo++
		
		dInival := getContent( cNomeTab, "dt-validade-de" )
		nBaIrIn := getContent( cNomeTab, "vl-base-calc-de"  )
		nBaIrFn := getContent( cNomeTab, "vl-base-calc-ate" )

		dbSelectArea("GUI")
		dbSetFilter({|| GUI->GUI_FILIAL == xFilial("GUI") .And. GUI->GUI_INIVAL == Stod(dInival)},"")
		dbSetOrder(1)
		dbGoBottom()
		If nBaIrIn != GUI->GUI_BAIRIN .And. nBaIrFn != GUI->GUI_BAIRFN
			nSeq += Val(GUI->GUI_SEQ)
		Endif

		If !dbSeek(xFilial("GUI") + dInival + StrZero(nSeq,3))
			nCountGUI++
			IncProc("Gravando GUI [Faixa IRRF]. Registro: " + AllTrim(Str(nCountGUI)))

			RecLock("GUI",.T.)
				GUI->GUI_FILIAL := xFilial("GUI")
				GUI->GUI_INIVAL := Stod(dInival)
				GUI->GUI_BAIRIN := nBaIrIn
				GUI->GUI_BAIRFN := nBaIrFn
				GUI->GUI_VLDEDZ := getContent( cNomeTab, "vl-deduzir" 		)
				GUI->GUI_PCALIR := getContent( cNomeTab, "pc-aliquota" 		)
				GUI->GUI_SEQ    := StrZero(nSeq,3)
			MsUnlock("GUI")
			                                        
			/*
			ConvLog:Add( Time() + " - " +  STR0012 )
			ConvLog:Add( Time() + " - " +  Space(4) + "GUI_FILIAL: " + GUI->GUI_FILIAL)
			ConvLog:Add( Time() + " - " +  Space(4) + "GUI_INIVAL: " + DTOS(GUI->GUI_INIVAL))
			ConvLog:Add( Time() + " - " +  Space(4) + "GUI_BAIRIN: " + Alltrim(Str(GUI->GUI_BAIRIN)))
			ConvLog:Add( Time() + " - " +  Space(4) + "GUI_BAIRFN: " + Alltrim(Str(GUI->GUI_BAIRFN)))
			ConvLog:Add( Time() + " - " +  Space(4) + "GUI_VLDEDZ: " + Alltrim(Str(GUI->GUI_VLDEDZ)))
			ConvLog:Add( Time() + " - " +  Space(4) + "GUI_PCALIR: " + Alltrim(Str(GUI->GUI_PCALIR)))
			ConvLog:Add( Time() + " - " +  Space(4) + "GUI_SEQ: "    + GUI->GUI_SEQ)
			*/

			nSeq := 1
		Else
			AddLogError( Time() + " - " +  STR0021 + AllTrim( dInival ) ) // "CHAVE DUPLICADA: Faixa informada já está cadastrado com o código "
		Endif

		(cAlias)->( dbSkip() )
	EndDo

	GUI->(dbClearFilter())
	GUI->(dbCloseArea())
	
	RelAdd("faixas-ir", "GUI", "Faixa IRRF", nCountGUI, nCountRecNo)
Return Nil

/*-----------------------------------------------------------------------------
// Grava GU1 - Grupos de Emitentes
//----------------------------------------------------------------------------*/
Static Function writeGrCli( cNomeTab, aCampos )
	Local cCdGrem       
	Local nCountRecNo := 0
	Local nCountGU1 := 0
	
	ProcRegua(0)
	IncProc("Gravando GU1 [Grupo Emit.].")
	AddLogHeader("Gravando GU1 [Grupo Emit.]")
	RelInicio()

	dbSelectArea("GU1")
	dbSetOrder(1)
	While !(cAlias)->( EOF() )
		nCountRecNo++
		cCdGrem := getContent( cNomeTab, "cod-gr-cli")

		If !dbSeek(xFilial("GU1") + cCdGrem )
			nCountGU1++
			IncProc("Gravando GU1 [Grupo Emit.]. Registro: " + AllTrim(Str(nCountGU1)))
			RecLock("GU1",.T.)
				GU1->GU1_FILIAL := xFilial("GU1")
				GU1->GU1_CDGREM := cCdGrem
				GU1->GU1_DSGREM := getContent( cNomeTab, "descricao")
				GU1->GU1_SIT    := "1" // Campo inexistente no TMS 4.01
			MsUnLock("GU1")
			
			AddLogRecord("GU1", {"GU1_CDGREM","GU1_DSGREM"}, 1)
		Else
			AddLogError(STR0022 + AllTrim( cCdGrem ) )//"CHAVE DUPLICADA: Grupo de Cliente já está cadastrado com o código "
		Endif

		(cAlias)->( dbSkip() )
	EndDo

	GU1->(dbCloseArea())
	
	RelAdd("gr-cli-t", "GU1", "Grupo Emitente", nCountGU1, nCountRecNo)
	
Return Nil

/*-----------------------------------------------------------------------------
// Grava GUL - Região x Faixas de CEP
//----------------------------------------------------------------------------*/
Static Function writeReCep( cNomeTab, aCampos )
	Local cNrReg
	Local cCepIni
	Local nCountRecNo := 0
	Local nCountGUL := 0
	
	ProcRegua(0)
	IncProc("Gravando GUL [Região x Faixas CEP]")
	AddLogHeader("Gravando GUL [Região x Faixas CEP]")
	RelInicio()

	dbSelectArea("GUL")
	dbSetOrder(1)
	While !(cAlias)->( EOF() )
		nCountRecNo++
		cNrReg  := getContent( cNomeTab, "nr-regiao")
		cCepIni := getContent( cNomeTab, "nr-cep-inicial")

		If !dbSeek(xFilial("GUL") + cNrReg + cCepIni)
			nCountGUL++
			IncProc("Gravando GUL [Região x Faixas CEP]. Reg: " + AllTrim(Str(nCountGUL)))

			RecLock("GUL",.T.)
				GUL->GUL_FILIAL := xFilial("GUL")
				GUL->GUL_NRREG  := cNrReg
				GUL->GUL_CEPINI := cCepIni
				GUL->GUL_CEPFIM := getContent( cNomeTab, "nr-cep-final")
			MsUnlock("GUL")
			
			AddLogRecord("GUL", {"GUL_NRREG","GUL_CEPINI","GUL_CEPFIM"}, 1)
		Else
			AddLogError(STR0023 + AllTrim( cNrReg ) + STR0024 + cCepIni) 	// "CHAVE DUPLICADA: Região X Cep já está cadastrado com o código "###" Cep Inicial "
		Endif

		(cAlias)->( dbSkip() )
	EndDo

	GUL->(dbCloseArea())
	
	RelAdd("regiao-cep", "GUL", "Região x Faixas CEP", nCountGUL, nCountRecNo)

Return Nil

/*-----------------------------------------------------------------------------
// Grava GUA - Região x Cidade
//----------------------------------------------------------------------------*/
Static Function writeReCid( cNomeTab, aCampos )
	Local cNrCid
	Local cNrReg
	Local nCountRecNo := 0
	Local nCountGUA := 0
	
	ProcRegua(0)
	IncProc("Gravando GUA [Região x Cidade]")
	AddLogHeader("Gravando GUA [Região x Cidade]")
	RelInicio()

	dbSelectArea("GUA")
	dbSetOrder(1)
	While !(cAlias)->( EOF() )
		nCountRecNo++
		cNrCid  := getContent( cNomeTab, "nr-cidade")
		cNrReg  := getContent( cNomeTab, "nr-regiao")

		If !dbSeek(xFilial("GUA") + PadR( cNrReg , TamSX3("GUA_NRREG")[1] ,) + PadR( cNrCid , TamSX3("GUA_NRCID")[1] , ) )
			nCountGUA++
			IncProc("Gravando GUA [Região x Cidade]. Registro: " + AllTrim(Str(nCountGUA)))

			RecLock("GUA",.T.)
				GUA->GUA_FILIAL := xFilial("GUA")
				GUA->GUA_NRREG  := cNrReg
				GUA->GUA_NRCID  := cNrCid
			MsUnlock("GUA")
			
			AddLogRecord("GUA", {"GUA_NRCID","GUA_NRREG"}, 1)

		Else
			AddLogError(STR0025 + AllTrim( cNrCid ) + STR0026 + cNrReg) //"CHAVE DUPLICADA: Região X Cidade já está cadastrado com o código da cidade "###" Região "
		Endif

		(cAlias)->( dbSkip() )
	EndDo

	GUA->(dbCloseArea())
	
	RelAdd("regiao-cidade", "GUA", "Região x Cidade", nCountGUA, nCountRecNo)

Return Nil

/*-----------------------------------------------------------------------------
// Grava GU9 - Regiões
//----------------------------------------------------------------------------*/
Static Function writeReTr( cNomeTab, aCampos )
	Local cNrReg
	Local nCountRecNo := 0
	Local nCountGU9 := 0
	
	ProcRegua(0)
	IncProc("Gravando GU9 [Região]")
	AddLogHeader("Gravando GU9 [Região]")
	RelInicio()

	dbSelectArea("GU9")
	dbSetOrder(1)

	While !(cAlias)->( EOF() )
		nCountRecNo++
		cNrReg  := getContent( cNomeTab, "nr-regiao")

	   	If !dbSeek(xFilial("GU9") + cNrReg )
	   		nCountGU9++
	   		IncProc("Gravando GU9 [Região]. Registro: " + AllTrim(Str(nCountGU9)))

			RecLock("GU9",.T.)
				GU9->GU9_FILIAL  := xFilial("GU9")
				GU9->GU9_NRREG   := cNrReg
				GU9->GU9_NMREG   := getContent( cNomeTab, "ds-longa"         )
				GU9->GU9_CDUF    := getContent( cNomeTab, "cd-uf"            )
				// GU9->GU9_CDPAIS  := getContent( cNomeTab, "GU9_CDPAIS",.T.   )
				GU9->GU9_CDPAIS  := getContent( cNomeTab, "char-2"           )
				GU9->GU9_SIGLA   := getContent( cNomeTab, "ds-sigla"         )
				GU9->GU9_DEMCID  := getContent( cNomeTab, "id-demais-cidades")
				GU9->GU9_SIT     := "1"
			MsUnlock("GU9")
			
			AddLogRecord("GU9", {"GU9_NRREG","GU9_NMREG","GU9_CDUF","GU9_CDPAIS"}, 1)
		Else
			AddLogError(STR0027 + AllTrim( cNrReg ) ) //"CHAVE DUPLICADA: Região já está cadastrado com o código "
		Endif

		(cAlias)->( dbSkip() )
	EndDo

	GU9->(dbCloseArea())
	
	RelAdd("regiao-tr", "GU9", "Região", nCountGU9, nCountRecNo)
	
Return Nil

/*-----------------------------------------------------------------------------
// Grava GUP - Tabela de IRRF
//----------------------------------------------------------------------------*/
Static Function writeTabIr( cNomeTab, aCampos )
	Local dDataIni
	Local nCountRecNo := 0
	Local nCountGUP := 0

	ProcRegua(0)
	IncProc("Gravando GUP [Tabela de IRRF]")
	AddLogHeader("Gravando GUP [Tabela de IRRF]")
	RelInicio()

	dbSelectArea("GUP")
	dbSetOrder(1)
	While !(cAlias)->( EOF() )
		nCountRecNo++
		dDataIni  := getContent( cNomeTab, "dt-validade-de")

		If !dbSeek(xFilial("GUP") + dDataIni)
          	nCountGUP++
          	IncProc("Gravando GUP [Tabela de IRRF]. Reg: " + AllTrim(Str(nCountGUP)))
          	
			RecLock("GUP",.T.)
				GUP->GUP_FILIAL := xFilial("GUP")
				GUP->GUP_DSTAB  := getContent( cNomeTab, "ds-tabela"           )
				GUP->GUP_INIVAL := Stod(dDataIni)
				GUP->GUP_FINVAL := Stod(getContent( cNomeTab, "dt-validade-ate"))
			MsUnlock("GUP")
			
			// AddLogRecord("GUP", {"GUP_DSTAB"}, 1)
            
			/*
			ConvLog:Add( Time() + " - " +  STR0012 ) //"Valores gravados: "
			ConvLog:Add( Time() + " - " +  Space(4) + "GUP_FILIAL: " + GUP->GUP_FILIAL)
	   		ConvLog:Add( Time() + " - " +  Space(4) + "GUP_DSTAB: "  + GUP->GUP_DSTAB )
			ConvLog:Add( Time() + " - " +  Space(4) + "GUP_INIVAL: " + DTOS(GUP->GUP_INIVAL))
			ConvLog:Add( Time() + " - " +  Space(4) + "GUP_FINVAL: " + DTOS(GUP->GUP_FINVAL))
			*/
		Else
			AddLogError("CHAVE DUPLICADA: Tabela de Ir já está cadastrada com a data " + AllTrim( dDataIni ) ) //"CHAVE DUPLICADA: Tabela de Ir já está cadastrada com a data "
		Endif

		(cAlias)->( dbSkip() )
	EndDo

	GUP->(dbCloseArea())
	
	RelAdd("tabela-ir", "GUP", "Tabela IRRF", nCountGUP, nCountRecNo)

Return Nil

/*-----------------------------------------------------------------------------
// Grava GV3 - Tipos de Veículo
//----------------------------------------------------------------------------*/
Static function writeTpVei( cNomeTab, aCampos )
	Local cTpVeic
	Local nCargaUt
	Local cCampo := "GV3_CARGUT"
	Local nCountRecNo := 0
	Local nCountGV3 := 0

	ProcRegua(0)
	IncProc("Gravando GV3 [Tp Veículo]")
	AddLogHeader("Gravando GV3 [Tp Veículo]")
	RelInicio()

	dbSelectArea("GV3")
	dbSetOrder(1)
	While !(cAlias)->( EOF() )
		nCountRecNo++
		cTpVeic  := getContent( cNomeTab, "cd-tipo-veiculo")
		nCargaUt := getContent( cNomeTab, "val-carga-util")

		//GV3_FILIAL+GV3_CDTPVC
		If !dbSeek(xFilial("GV3") + cTpVeic)
			nCountGV3++
			IncProc("Gravando GV3 [Tp Veículo]. Reg: " + AllTrim(Str(nCountGV3)))
			
			RecLock("GV3",.T.)
				GV3->GV3_FILIAL := xFilial("GV3")
				GV3->GV3_CDTPVC := cTpVeic
				GV3->GV3_ALTURA := getContent( cNomeTab, "altura"           )
				GV3->GV3_COMPRI := getContent( cNomeTab, "comprimento"      )
				GV3->GV3_DSTPVC := getContent( cNomeTab, "ds-longa"         )
				GV3->GV3_POSCOM := getContent( cNomeTab, "id-posicao"       )
				GV3->GV3_LARGUR := getContent( cNomeTab, "largura"          )
		 		GV3->GV3_CARGUT := TratValor ( cCampo, nCargaUt)
				GV3->GV3_EIXOS  := getContent( cNomeTab, "val-fator-pedagio")
				GV3->GV3_VOLUT  := getContent( cNomeTab, "val-volume-util"  )
				GV3->GV3_SIT 	:= "1"
			MsUnlock("GV3")

			AddLogRecord("GV3", {"GV3_FILIAL","GV3_CDTPVC"}, 1)
			// AddLogDetail("> GV3_FILIAL: " + GV3->GV3_FILIAL + ", GV3_CDTPVC: " + AllTrim(GV3->GV3_CDTPVC), 1)
		Else
			AddLogError(STR0029 + AllTrim(cTpVeic), 1) //"CHAVE DUPLICADA: Tipo de Veículo já está cadastrado com o código "
		Endif

		(cAlias)->( dbSkip() )
	EndDo

	GV3->(dbCloseArea())
	
	RelAdd("tipo-veiculo", "GV3", "Tipo de Veículos", nCountGV3, nCountRecNo)

Return Nil

/*-----------------------------------------------------------------------------
// Grava GUX - Usuários aprov. Tabela de frete
//----------------------------------------------------------------------------*/
Static function writeUsuEsb( cNomeTab, aCampos )
	Local cUsuApr
	Local nCountRecNo := 0
	Local nCountGUX := 0
	
	ProcRegua(0)
	IncProc("Gravando GUX [Aprov. Tab. Frete].")
	AddLogHeader("Gravando GUX [Aprov. Tab. Frete].")
	RelInicio()

	dbSelectArea("GUX")
	dbSetOrder(1)
	While !(cAlias)->( EOF() )
		nCountRecNo++
		cUsuApr  := getContent( cNomeTab, "cd-usuario")

		PswOrder(1)
		If PswSeek(cUsuApr)
			If !dbSeek(xFilial("GUX") + cUsuApr)
				nCountGUX++
				IncProc("Gravando GUX [Aprov. Tab. Frete]. Reg: " + AllTrim(Str(nCountGUX)))
				RecLock("GUX",.T.)
					GUX->GUX_FILIAL := xFilial("GUX")//getContent( cNomeTab, "cod-estabel" )
					GUX->GUX_USUAPR := cUsuApr
					GUX->GUX_EMAUSR := ""
				MsUnLock("GUX")
				
				AddLogRecord("GUX", {"GUX_USUAPR"}, 1)
			Else
				AddLogError(STR0030 + AllTrim( cUsuApr ) )// "CHAVE DUPLICADA: Usuario já está cadastrado com o código "
			Endif
		Else
			AddLogError(STR0031 + AllTrim( cUsuApr ) ) //"ERRO: Usuario não está cadastrado no Frete Embarcador "
		Endif
		PswOrder(1)

		(cAlias)->( dbSkip() )
	EndDo

	GUX->(dbCloseArea())
	
	RelAdd("usuario-estabel", "GUX", "Aprov. Tabela de Frete", nCountGUX, nCountRecNo)
	
Return Nil

/*-----------------------------------------------------------------------------
// Grava GU8 - Veículos
//----------------------------------------------------------------------------*/
Static function writeVeiculo( cNomeTab, aCampos )
	Local cCdVeic
	Local nCountRecNo := 0
	Local nCountGU8 := 0	

	ProcRegua(0)
	AddLogHeader("Gravando GU8 [Veículos]")
	IncProc("Gravando GU8 [Veículos]")
	RelInicio()	

	dbSelectArea("GU8")
	dbSetOrder(1)

	While !(cAlias)->( EOF() )
		nCountRecNo++
		cCdVeic  := getContent( cNomeTab, "cd-veiculo")

		If !dbSeek(xFilial("GU8") + cCdVeic)
			nCountGU8++
			IncProc("Gravando GU8 [Veículos]. Reg: " + AllTrim(Str(nCountGU8)))
			
			RecLock("GU8",.T.)
				GU8->GU8_FILIAL := xFilial("GU8")
				GU8->GU8_CDVEIC := cCdVeic
				GU8->GU8_ALTUR  := getContent( cNomeTab, "altura"                 )
				GU8->GU8_CDPROP := getContent( cNomeTab, "cd-proprietario"        )
				GU8->GU8_SIT    := getContent( cNomeTab, "cd-situacao"            )
				GU8->GU8_CDTPVC := getContent( cNomeTab, "cd-tipo-veiculo"        )
				GU8->GU8_UFPLAC := getContent( cNomeTab, "cd-uf-cert-propriedade" )
				GU8->GU8_COMPRI := getContent( cNomeTab, "comprimento"            )
				GU8->GU8_PLACA  := getContent( cNomeTab, "ds-placa"               )
				GU8->GU8_DTIMPL := Stod(getContent( cNomeTab, "dt-implantacao"    ))
				GU8->GU8_DTSIT  := Stod(getContent( cNomeTab, "dt-situacao"       ))
				GU8->GU8_LARGUR := getContent( cNomeTab, "largura"                )
				GU8->GU8_CARGUT := getContent( cNomeTab, "qt-carga-util"          )
				GU8->GU8_VOLUT  := getContent( cNomeTab, "qt-pbt"		          )
				GU8->GU8_TPACES := "1"
				GU8->GU8_TPPROP := getContent( cNomeTab, "GU8_TPPROP",.T.   )
				GU8->GU8_OBS    := ""
			MsUnlock("GU8")
			
			AddLogRecord("GU8", {"GU8_CDVEIC", "GU8_CDTPVC", "GU8_SIT"}, 1)

		Else
	   		AddLogError(STR0032 + AllTrim( cCdVeic ), 1)//"CHAVE DUPLICADA: Usuario já está cadastrado com o código "
		Endif

		(cAlias)->( dbSkip() )
	EndDo

	GU8->(dbCloseArea())
	
	RelAdd("veiculos", "GU8", "Veículos", nCountGU8, nCountRecNo)

Return Nil

/*-----------------------------------------------------------------------------
// Grava GU2 - Contatos dos Emitentes
//----------------------------------------------------------------------------*/
Static Function writeContEmi( cNomeTab, aCampos )
	Local cUltCdemit
	Local cCdemit
	Local nSeq := 1
	Local cNome
	Local nCountGU2 := 0
	
	conout("GFEXCONV.GU2 [Contatos Emit.].Inicio: " + DToC(Date()) + " : " + Time())

	ProcRegua(0)
	IncProc("Gravando GU2 [Contatos Emitentes].")

	dbSelectArea("GU2")
	dbSetOrder(1)

	While !(cAlias)->( EOF() )
		cCdemit  := PadR(Alltrim(Str(getContent( cNomeTab, "cod-emitente"))),_CDEMIT)
		cNome    := PadR(getContent( cNomeTab, "nome"       ),50)

		If cCdemit == cUltCdemit
			nSeq := nSeq + 1
		Else
			nSeq := 1
		EndIf

		/*
	   	dbSelectArea("GU2")
		dbSetFilter({|| GU2->GU2_FILIAL == xFilial("GU2") .And. GU2->GU2_CDEMIT == cCdemit},"")
		dbSetOrder(1)
		dbGoBottom()
		nSeq += Val(GU2->GU2_SEQ)

		If Empty(nSeq)
			nSeq := 1
		EndIf
		*/
		
		If !dbSeek(xFilial("GU2") + cCdemit + StrZero(nSeq,3) )
			nCountGU2++
			IncProc("Gravando GU2 [Contatos Emitentes]. Registro: " + AllTrim(Str(nCountGU2)))
			
			RecLock("GU2",.T.)
				GU2->GU2_FILIAL := xFilial("GU2")
				GU2->GU2_CDEMIT  := cCdemit
				GU2->GU2_SEQ     := StrZero(nSeq,3)
				GU2->GU2_SIT	 := "1" //Ativo
				GU2->GU2_NOME    := cNome
				GU2->GU2_PSEUD   := ""
				GU2->GU2_SETOR   := getContent( cNomeTab, "area"	   )
				GU2->GU2_CARGO   := getContent( cNomeTab, "cargo"	   )
				GU2->GU2_EMAIL   := getContent( cNomeTab, "e-mail"     )
				GU2->GU2_FONE1   := getContent( cNomeTab, "telefone"   )
				GU2->GU2_RAMAL1  := getContent( cNomeTab, "ramal"      )
				GU2->GU2_FONE2   := ""
				GU2->GU2_RAMAL2  := 0000
				GU2->GU2_FAX     := getContent( cNomeTab, "telefax"    )
				GU2->GU2_RAMALF  := getContent( cNomeTab, "ramal-fax"  )
				GU2->GU2_RECPRE  := "1"
				//GU2->GU2_OBS     := getContent( cNomeTab, "observacao" )
		 	MsUnLock("GU2")

			ConvLog:Add( Time() + " - " +  STR0012 ) //"Valores gravados: "
			ConvLog:Add( Time() + " - " +  Space(4) + "GU2_FILIAL: " + GU2->GU2_FILIAL )
			ConvLog:Add( Time() + " - " +  Space(4) + "GU2_CDEMIT: " + GU2->GU2_CDEMIT )
			ConvLog:Add( Time() + " - " +  Space(4) + "GU2_SEQ: "    + GU2->GU2_SEQ    )
			ConvLog:Add( Time() + " - " +  Space(4) + "GU2_SIT: "    + GU2->GU2_SIT    )
			ConvLog:Add( Time() + " - " +  Space(4) + "GU2_SETOR: "  + GU2->GU2_SETOR  )
			ConvLog:Add( Time() + " - " +  Space(4) + "GU2_CARGO: "  + GU2->GU2_CARGO  )
			ConvLog:Add( Time() + " - " +  Space(4) + "GU2_EMAIL: "  + GU2->GU2_EMAIL  )
			ConvLog:Add( Time() + " - " +  Space(4) + "GU2_NOME: "   + GU2->GU2_NOME   )
			ConvLog:Add( Time() + " - " +  Space(4) + "GU2_OBS: "    + GU2->GU2_OBS    )
			ConvLog:Add( Time() + " - " +  Space(4) + "GU2_RAMAL1: " + Alltrim(Str(GU2->GU2_RAMAL1 )))
			ConvLog:Add( Time() + " - " +  Space(4) + "GU2_RAMALF: " + Alltrim(Str(GU2->GU2_RAMALF )))
			ConvLog:Add( Time() + " - " +  Space(4) + "GU2_FAX: "    + GU2->GU2_FAX    )
			ConvLog:Add( Time() + " - " +  Space(4) + "GU2_FONE1: "  + GU2->GU2_FONE1  )
			ConvLog:Add( Time() + " - " +  Space(4) + "GU2_RECPRE: " + GU2->GU2_RECPRE )
			ConvLog:Add( Time() + " - " +  Space(4) + "GU2_FONE2: "  + GU2->GU2_FONE2  )
			ConvLog:Add( Time() + " - " +  Space(4) + "GU2_RAMAL2: " + Alltrim(Str(GU2->GU2_RAMAL2 )))
			ConvLog:Add( Time() + " - " +  Space(4) + "GU2_PSEUD: "  + GU2->GU2_PSEUD  )
			ConvLog:Add( Time() + " - " +  Space(4) + "GU2_SIT: "    + GU2->GU2_SIT    )

		Else
			ConvLog:Add( Time() + " - " +  STR0033 + AllTrim( cCdemit ) + STR0034 + StrZero(nSeq,3) + STR0035)//"CHAVE DUPLICADA: Contato "###" com a sequência "###" já está cadastrado."
		Endif

		cUltCdemit := cCdemit

		(cAlias)->( dbSkip() )
	EndDo

	//GU2->(dbClearFilter())
	GU2->(dbCloseArea())
	
	conout("GFEXCONV.GU2 [Contatos Emitentes].Termino: " + DToC(Date()) + " : " + Time())

Return Nil

/*-----------------------------------------------------------------------------
// Grava GV5 - Tipos de Documentos de Carga
//----------------------------------------------------------------------------*/
Static Function writeTipNf( cNomeTab, aCampos )
	Local nCountRecNo := 0
	Local nCountGV5 := 0
	Local cCdTpDc
	Local cSentid

	IncProc("Gravando GV5 [Tp. Doc. Carga]")
	AddLogHeader("Gravando GV5 [Tp. Doc. Carga]")
	RelInicio()

	dbSelectArea("GV5")
	dbSetOrder(1)
	While !(cAlias)->( EOF() )
		nCountRecNo++
		cCdTpDc  := getContent( cNomeTab, "cod-tipo"    )
		cSentid  := getContent( cNomeTab, "ind-tipo-nf" )

		If cSentid != "3"
			If !dbSeek(xFilial("GV5") + cCdTpDc )
				nCountGV5++
				IncProc("Gravando GV5 [Tp. Doc. Carga]. Reg: " + AllTrim(Str(nCountGV5)))
				
				RecLock("GV5",.T.)
					GV5->GV5_FILIAL := xFilial("GV5")
					GV5->GV5_CDTPDC := cCdTpDc
					GV5->GV5_DSTPDC := getContent( cNomeTab, "ds-tipo" )
					GV5->GV5_SENTID := cSentid
					GV5->GV5_TPTRP  := "1"
					GV5->GV5_FRCTB  := "1"
					GV5->GV5_EDI    := "1"
					GV5->GV5_SIT    := "1"
				MsUnLock("GV5")
				
				AddLogRecord("GV5", {"GV5_CDTPDC","GV5_DSTPDC","GV5_SENTID"}, 1)
			Else
				AddLogError(STR0036 + AllTrim( cCdTpDc ))//"CHAVE DUPLICADA: Tipo de Nota Fiscal já cadastrada com o código "
			Endif
		Endif

		(cAlias)->( dbSkip() )
	EndDo

	GV5->(dbCloseArea())
	
	RelAdd("tipo-nf", "GV5", "Tipo de Veículo", nCountGV5, nCountRecNo)

Return Nil

/*-----------------------------------------------------------------------------
// Grava GV4 - Tipos de Operação
//----------------------------------------------------------------------------*/
Static Function writeTpOpe( cNomeTab, aCampos )
	Local cCdTpDc
	Local nCountRecNo := 0
	Local nCountGV4 := 0
	

	////conout( Time() + " - " + 'writeTpOpe ' + cNomeTab )
	ProcRegua(0)
	IncProc("Gravando GV4 [Tp. Operacao]")
	AddLogHeader("Gravando GV4 [Tp. Operacao]")
	RelInicio()

	dbSelectArea("GV4")
	dbSetOrder(1)
	While !(cAlias)->( EOF() )
		nCountRecNo++
		cCdTpDc  := getContent( cNomeTab, "cd-tp-operacao" )

		If !dbSeek(xFilial("GV4") + cCdTpDc )
			nCountGV4++
			IncProc("Gravando GV4 [Tp. Operacao]. Reg: " + AllTrim(Str(nCountGV4)))
			RecLock("GV4",.T.)
				GV4->GV4_FILIAL := xFilial("GV4")
				GV4->GV4_CDTPOP := cCdTpDc
		 		GV4->GV4_DSTPOP := getContent( cNomeTab, "ds-tp-operacao")
				GV4->GV4_SENTID := "0"
				GV4->GV4_SIT    := "1"
			MsUnLock("GV4")
			
			AddLogRecord("GV4", {"GV4_CDTPOP", "GV4_DSTPOP", "GV4_SENTID"}, 1)
		Else
			AddLogError(STR0037 + AllTrim( cCdTpDc ), 1) // "CHAVE DUPLICADA: Tipo de operação já cadastrada com o código "
		Endif

		(cAlias)->( dbSkip() )
	EndDo

	GV4->(dbCloseArea())
	
	RelAdd("tipo-operacao", "GV4", "Tipo de Operação", nCountGV4, nCountRecNo)

Return Nil

/*-----------------------------------------------------------------------------
// Grava GUB - Classificações de Frete
//----------------------------------------------------------------------------*/
Static Function writeTfPro ( cNomeTab, aCampos )
	Local nCountRecNo := 0
	Local nCountGUB := 0
	Local cCdProd

	IncProc("Gravando GUB [Class. Frete]")
	AddLogHeader("Gravando GUB [Class. Frete]")
	RelInicio()

	dbSelectArea("GUB")
	dbSetOrder(1)
	While !(cAlias)->( EOF() )
		nCountRecNo++
		cCdProd  := getContent( cNomeTab, "cd-produto" )

		If !dbSeek(xFilial("GUB") + cCdProd )
			nCountGUB++
			IncProc("Gravando GUB [Class. Frete]. Reg:" + AllTrim(Str(nCountGUB)))
			
			RecLock("GUB",.T.)
				GUB->GUB_FILIAL := xFilial("GUB")
				GUB->GUB_CDCLFR := cCdProd
				GUB->GUB_DSCLFR := getContent( cNomeTab, "ds-produto" )
				GUB->GUB_SIT    := "1"
			MsUnLock("GUB")
			
			AddLogRecord("GUB", {"GUB_CDCLFR","GUB_DSCLFR"}, 1)
		Else
	   		AddLogError( Time() + " - " +  STR0038 + AllTrim( cCdProd )) //"CHAVE DUPLICADA: Classificação de Frete já cadastrada com o código "
		Endif

		(cAlias)->( dbSkip() )
	EndDo

	GUB->(dbCloseArea())
	
	RelAdd("tf-produto", "GUB", "Class. de Frete", nCountGUB, nCountRecNo)

Return Nil

/*-----------------------------------------------------------------------------
// Grava GUQ - Tipos de Itens
//----------------------------------------------------------------------------*/
Static Function writeTfTpPr ( cNomeTab, aCampos )
	Local nCountRecNo := 0
	Local nCountGUQ := 0
	Local cTpItem

	IncProc("Gravando GUQ [Tp. Item]")
	AddLogHeader("Gravando GUQ [Tp. Item]")
	RelInicio()

	dbSelectArea("GUQ")
	dbSetOrder(1)
	While !(cAlias)->( EOF() )
		nCountRecNo++
		
		cTpItem  := getContent( cNomeTab, "cd-tp-produto" )

		If !dbSeek(xFilial("GUQ") + cTpItem )
			nCountGUQ++
			
			IncProc("Gravando GUQ [Tp. Item]. Reg: " + AllTrim(Str(nCountGUQ)))
			
			RecLock("GUQ",.T.)
				GUQ->GUQ_FILIAL := xFilial("GUQ")
				GUQ->GUQ_TPITEM := cTpItem
				GUQ->GUQ_DSTPIT := getContent( cNomeTab, "ds-tp-produto" )
				GUQ->GUQ_SIT    := "1"
			MsUnLock("GUQ")
			
			AddLogRecord("GUQ", {"GUQ_TPITEM","GUQ_DSTPIT"}, 1)
		Else
	   		AddLogError(STR0039 + AllTrim( cTpItem )) // "CHAVE DUPLICADA: Tipo de item já cadastrado com o código "
		Endif

		(cAlias)->( dbSkip() )
	EndDo

	GUQ->(dbCloseArea())
	
	RelAdd("tf-tp-produto", "GUQ", "Tipo de Item", nCountGUQ, nCountRecNo)

Return Nil

/*-----------------------------------------------------------------------------
// Grava GUT - Alíquota de ICMS por UF
//----------------------------------------------------------------------------*/
Static Function writeUfTr ( cNomeTab, aCampos )
	Local cCdUf
	Local cCdPais
	Local lSkip := .F.
	Local nCountRecNo := 0
	Local nCountGUT := 0
	
	ProcRegua(0)
	IncProc("Gravando GUT [Tributação por UF]")
	AddLogHeader("Gravando GUT [Tributação por UF]")
	RelInicio()

	dbSelectArea("GUT")
	dbSetOrder(1)
	While !(cAlias)->( EOF() )
		nCountRecNo++
		cCdUf := getContent( cNomeTab, "cd-uf" )
		
		If lCkUfTrBrasil
			lSkip   := .F.
			cCdPais := getContent( cNomeTab, "ds-pais" )
			cCdPais := AllTrim(Upper(cCdPais))
			
			If cCdPais != "BRASIL"
				lSkip := .T.
			EndIf
		EndIf

		If !dbSeek(xFilial("GUT") + Upper(cCdUf) ) .AND. lSkip == .F.
			nCountGUT++
			IncProc("Gravando GUT [Tributação por UF]. Reg: " + AllTrim(Str(nCountGUT)))
			
			RecLock("GUT",.T.)
				GUT->GUT_FILIAL := xFilial("GUT")
				GUT->GUT_UF     := Upper(cCdUf)
			 	GUT->GUT_TREC   := getContent(cNomeTab, "cd-trib-est-cont-cif" )
			 	GUT->GUT_TRENC  := getContent(cNomeTab, "cd-trib-est-ncont-cif")
			 	GUT->GUT_TRIC   := getContent(cNomeTab, "cd-trib-int-cont-cif" )
			 	GUT->GUT_TRINC  := getContent(cNomeTab, "cd-trib-int-ncont-cif")
				GUT->GUT_PCEC   := getContent(cNomeTab, "pc-icms-est-cont-cif" )
		 		GUT->GUT_PCENC	:= getContent(cNomeTab, "pc-icms-est-ncont-cif")
				GUT->GUT_PCIC 	:= getContent(cNomeTab, "pc-icms-int-cont-cif" )
				GUT->GUT_PCINC  := getContent(cNomeTab, "pc-icms-int-ncont-cif")
				GUT->GUT_ICMPRE := 0
			MsUnLock("GUT")

			AddLog("> GUT_FILIAL: " + GUT->GUT_FILIAL + ", " + ;
				     "GUT_UF: "     + GUT->GUT_UF, 2)

		Else
			If lSkip
				AddLogError("UF estrangeira: " + AllTrim( cCdUf ) +", País: " + cCdPais) //"CHAVE DUPLICADA: Tributação por UF já cadastrado com o código "
			Else
				AddLogError(STR0040 + AllTrim( cCdUf )) //"CHAVE DUPLICADA: Tributação por UF já cadastrado com o código "
			EndIf
		Endif

		(cAlias)->( dbSkip() )
	EndDo
	GUT->(dbCloseArea())
	
	RelAdd("uf-tr", "GUT", "Tributação por UF", nCountGUT, nCountRecNo)

Return Nil

/*-----------------------------------------------------------------------------
// Grava GU3 - Emitentes
//----------------------------------------------------------------------------*/
Static Function writeEmit( cNomeTab, aCampos )
	Local cCdEmit
	Local cCgc
	Local cCodCidade
	Local nCountRecNo := 0
	Local nTotalGU3 := 0
	Local cTipoEmit
	
	ProcRegua(0)
	IncProc("Gravando tabela GU3 [Emitentes]")
	AddLogHeader("Gravando tabela GU3 [Emitentes]")
	RelInicio()	
	
	(cAlias)->( dbGoTop() )

	While !(cAlias)->( EOF() )
		nCountRecNo++
		cCdEmit  := getContent( cNomeTab, "cod-emitente" )
		cCgc     := getContent( cNomeTab, "cgc")

	   	dbSelectArea("GU3")
		dbSetOrder(1)
		If !dbSeek(xFilial("GU3") +  cCdEmit )
			nTotalGU3++
			IncProc("Gravando GU3 [Emitentes]. Reg: " + AllTrim(Str(nTotalGU3)))
			
			cCodCidade := ""
			dbSelectArea("GU7")
			dbSetOrder(2)
			If dbSeek(xFilial( "GU7" ) + PadR(Acento(UPPER(getContent( cNomeTab, "cidade"))), 50))
				cCodCidade := GU7->GU7_NRCID
			ElseIf dbSeek(xFilial( "GU7" ) + PadR(UPPER(getContent( cNomeTab, "cidade")), 50))
				cCodCidade := GU7->GU7_NRCID
			ElseIf dbSeek(xFilial( "GU7" ) + PadR(getContent( cNomeTab, "cidade"), 50))
				cCodCidade := GU7->GU7_NRCID
			ElseIf dbSeek(xFilial( "GU7" ) + PadR(Acento(getContent( cNomeTab, "cidade")), 50))
				cCodCidade := GU7->GU7_NRCID
			Else
				AddLogError("Cidade não encontrada: '" + getContent( cNomeTab, "cidade")  + "'")
			EndIf

			GU7->(dbCloseArea())
			
			dbSelectArea("GU3")
			dbSetOrder(1)
			RecLock("GU3",.T.)
				GU3->GU3_FILIAL := xFilial("GU3")
				GU3->GU3_CDEMIT := cCdEmit
				GU3->GU3_CDGREM := getContent( cNomeTab, "cod-gr-cli")
				GU3->GU3_COMPL  := getContent( cNomeTab, "ds-complemento")
				GU3->GU3_EMAIL 	:= getContent( cNomeTab, "ds-email")
				GU3->GU3_OBS    := getContent( cNomeTab, "ds-inf-comp")
				GU3->GU3_DTNASC := getContent( cNomeTab, "dt-fundacao")
				GU3->GU3_DTIMPL := getContent( cNomeTab, "dt-implantacao")
				GU3->GU3_NRCID  := cCodCidade
				GU3->GU3_ENDER  := getContent( cNomeTab, "endereco")
				GU3->GU3_TPTRIB := getContent( cNomeTab, "id-regime-trib")
				GU3->GU3_SIT    := getContent( cNomeTab, "id-situacao")
				GU3->GU3_CLIEN  := getContent( cNomeTab, "identific",,,,"GU3_CLIEN")
				GU3->GU3_FORN   := getContent( cNomeTab, "identific",,,,"GU3_FORN" )
				GU3->GU3_IE     := getContent( cNomeTab, "ins-estadual")
				GU3->GU3_IM     := getContent( cNomeTab, "ins-municipal")
				GU3->GU3_NATUR  := getContent( cNomeTab, "natureza")
				GU3->GU3_NMFAN  := getContent( cNomeTab, "nm-fantasia")
				GU3->GU3_NMABRV := getContent( cNomeTab, "nome-abrev")
				GU3->GU3_NMEMIT := getContent( cNomeTab, "nome-emit")
				GU3->GU3_RAMAL1 := getContent( cNomeTab, "ramal")
				GU3->GU3_RAMAL2 := 0 //O campo ramal é numérico
				GU3->GU3_RAMALF := getContent( cNomeTab, "ramal-fax")
				GU3->GU3_FAX    := getContent( cNomeTab, "telefax")
				GU3->GU3_FONE1  := getContent( cNomeTab, "telefone")
				GU3->GU3_FONE2  := ""
				GU3->GU3_CTE    := getContent( cNomeTab, "log-1")
				GU3->GU3_AUTON  := getContent( cNomeTab, "GU3_AUTON" , .T.  )
				GU3->GU3_ORIGEM := "1"
				GU3->GU3_APUICM := "1"//getContent( cNomeTab, "GU3_APUICM" , .T. )
				GU3->GU3_APUISS := "1"
				GU3->GU3_CONICM := Iif(GU3->GU3_NATUR == 'j' .Or. GU3->GU3_NATUR == 'J', "1", "2")//getContent( cNomeTab, "GU3_CONICM" , .T. )
				GU3->GU3_CONISS := Iif(GU3->GU3_NATUR == 'j' .Or. GU3->GU3_NATUR == 'J', "1", "2")//getContent( cNomeTab, "GU3_CONISS" , .T. )
				GU3->GU3_CXEDI  := ""
				GU3->GU3_EMFIL  := getContent( cNomeTab, "GU3_EMFIL" , .T. )
				GU3->GU3_PFSERV := 0
				GU3->GU3_SBTRIB := ""
				GU3->GU3_WSITE  := ""
				GU3->GU3_IDFED  := cCgc
				GU3->GU3_BAIRRO := getContent( cNomeTab, "bairro")
				GU3->GU3_CXPOS  := getContent( cNomeTab, "caixa-postal")
				GU3->GU3_CEP    := getContent( cNomeTab, "cep")

				//Grava os valores padrões da Função NegocEmbarc.
				GU3->GU3_CDEMFT := ""
				GU3->GU3_ENTOBR := "2"
				GU3->GU3_PFFIL  := "2"
				GU3->GU3_PFCLAS := "2"
				GU3->GU3_PFTPFR := "2"
				GU3->GU3_PFUF   := "2"
				GU3->GU3_PFCPIC := 1
				GU3->GU3_PFCPVL := 1
				GU3->GU3_PFDEV  := 1
				GU3->GU3_PFNORM := 1
				GU3->GU3_PFREEN := 1
				GU3->GU3_ICMPRE := "2"
				GU3->GU3_FRCOMB := "2"
				GU3->GU3_AGRDOC := "2"
				GU3->GU3_MAXDOC := 999
				GU3->GU3_PFREDE := 1
				GU3->GU3_ACOCO  := "1"
				GU3->GU3_TRANSP := "2"

				//Grava os campos padrões de autonomo.
				GU3->GU3_ORGEXP := ""
				GU3->GU3_MVTERC := "2"
				GU3->GU3_NRDEP  := 0
				GU3->GU3_INSS   := ""
				GU3->GU3_ANTT   := ""
			MsUnlock("GU3")

			cTipoEmit := ""
			If GU3->GU3_EMFIL == "1"
				cTipoEmit += "Filial"
			Endif
			
			If GU3->GU3_TRANSP == "1"
				If !Empty(cTipoEmit); cTipoEmit += ", " ; EndIf
				cTipoEmit += "Transportador"
			Endif
			If GU3->GU3_CLIEN == "1"
				If !Empty(cTipoEmit); cTipoEmit += ", " ; EndIf
				cTipoEmit += "Cliente"
			Endif
			If GU3->GU3_FORN == "1"
				If !Empty(cTipoEmit); cTipoEmit += ", " ; EndIf
				cTipoEmit += "Fornecedor"
			Endif
			If GU3->GU3_AUTON == "1"
				If !Empty(cTipoEmit); cTipoEmit += ", " ; EndIf
				cTipoEmit += "Autonomo"
			Endif
			
			AddLogRecord("GU3", {"GU3_CDEMIT","GU3_NMEMIT","GU3_IDFED"}, 1, cTipoEmit)
		Else
			AddLogError(STR0041 + Alltrim(cCdEmit)) //"CHAVE DUPLICADA: Emitente já cadastrado com o código: "
		Endif

		(cAlias)->( dbSkip() )

	EndDo
	
	GU3->(dbCloseArea())
	
	RelAdd("emitente-tr", "GU3", "Emitentes", nTotalGU3, nCountRecNo)

Return Nil

/*-----------------------------------------------------------------------------
// Grava GU3 - Emitentes (informação da negoc-embarcador)
//----------------------------------------------------------------------------*/
Static Function NegocEmbarc( cNomeTab, aCampos )

	Local cCgc
	Local nPfDev
	Local nPfReen
	Local cCampo := "GU3_PFDEV"
	Local cCampo1 := "GU3_PFREEN"
	Local cCdCondPag
	Local nPos
	Local nCont
	
	Private aCondPagam := {}

	ProcRegua(0)

	TabCondPag    ( "condicao-pagto-tr" )

		dbSelectArea("GU3")
		dbSetOrder(11)
		
		(cAlias)->( dbGoTop() )

		While !(cAlias)->( EOF() )
			IncProc("Gravando Cond. Pagto dos Emitentes")
			
			cCgc := Alltrim(getContent( cNomeTab, "cgc-transportador" ))
			nPfDev := getContent( cNomeTab , "id-tp-devolucao"      )
			nPfReen := getContent( cNomeTab , "id-tp-reentrega"      )
			cCdCondPag := getContent( cNomeTab , "cd-condicao-pagto" )

			If dbSeek(xFilial("GU3") + cCgc )

				RecLock("GU3",.F.)

					GU3->GU3_CDEMFT := getContent( cNomeTab , "cnpj-faturamento"     )
					GU3->GU3_ENTOBR := getContent( cNomeTab , "id-ocorr-obrig"       )
					GU3->GU3_PFFIL  := getContent( cNomeTab , "id-quebra-estab"      )
					GU3->GU3_PFCLAS := getContent( cNomeTab , "id-quebra-produto"    )
					GU3->GU3_PFTPFR := getContent( cNomeTab , "id-quebra-tipo-frete" )
					GU3->GU3_PFUF   := getContent( cNomeTab , "id-quebra-uf"		   )
					GU3->GU3_PFCPIC := getContent( cNomeTab , "id-tp-comp-icms"      )
					GU3->GU3_PFCPVL := getContent( cNomeTab , "id-tp-comp-valor"     )
					GU3->GU3_PFDEV  := TratValor( cCampo , nPfDev )
					GU3->GU3_PFNORM := getContent( cNomeTab , "id-tp-normal"         )
					GU3->GU3_PFREEN := TratValor( cCampo1 , nPfReen )
					GU3->GU3_ICMPRE := getContent( cNomeTab , "log-1"                )
					GU3->GU3_FRCOMB := getContent( cNomeTab , "char-1" ,, 2  ,1      )
					GU3->GU3_AGRDOC := getContent( cNomeTab , "char-1" ,, 3  ,1      )
					GU3->GU3_MAXDOC := Val(getContent( cNomeTab , "char-1" ,, 4  ,3  ))
					GU3->GU3_PFREDE := getContent( cNomeTab , "int-1"                )
					GU3->GU3_ACOCO  := getContent( cNomeTab , "int-2"                )
					GU3->GU3_TRANSP := "1"

					For nCont = 1 to Len(aCondPagam)
		       			If aCondPagam[nCont][11] == cValToChar(cCdCondPag)
		       				nPos := nCont
		       			EndIf
			        Next nCont
					//Chama a função para gravar a condição de pagamento. Alterado para que
					//o programa faça a gravação a partir do array aCondPag.
					CondPagTr(cCdCondPag)

			   		If !Empty(nPos)

						GU3->GU3_TPFREQ := aCondPagam[nPos][1]
						GU3->GU3_ACAOVC := aCondPagam[nPos][2]
					   	GU3->GU3_SEGUN  := aCondPagam[nPos][3]
						GU3->GU3_TERCA  := aCondPagam[nPos][4]
						GU3->GU3_QUARTA := aCondPagam[nPos][5]
						GU3->GU3_QUINTA := aCondPagam[nPos][6]
						GU3->GU3_SEXTA  := aCondPagam[nPos][7]
						GU3->GU3_CALCVC := aCondPagam[nPos][8]
						GU3->GU3_DBAS1  := Val(SubStr(aCondPagam[nPos][9], 1, 2))  //getContent( "condicao-pagto-tr" , "nr-dia-mes-base" ,, 1  ,2      )
						GU3->GU3_DBAS2  := Val(SubStr(aCondPagam[nPos][9], 3, 2))  //getContent( "condicao-pagto-tr" , "nr-dia-mes-base" ,, 3  ,2      )
						GU3->GU3_DBAS3  := Val(SubStr(aCondPagam[nPos][9], 5, 2))  //getContent( "condicao-pagto-tr" , "nr-dia-mes-base" ,, 5  ,2      )
						GU3->GU3_DBAS4  := Val(SubStr(aCondPagam[nPos][9], 7, 2))  //getContent( "condicao-pagto-tr" , "nr-dia-mes-base" ,, 7  ,2      )
						GU3->GU3_DBAS5  := Val(SubStr(aCondPagam[nPos][9], 9, 2))  //getContent( "condicao-pagto-tr" , "nr-dia-mes-base" ,, 9  ,2      )
						GU3->GU3_PRAZO  := Val(aCondPagam[nPos][10])
						// GU3->GU3_WSITE  := "1"
	   				EndIf
	   				
	   			MsUnlock("GU3")
			EndIf
			
			(cAlias)->( dbSkip() )
		EndDo

	GU3->(dbCloseArea())

Return Nil

Static Function CondPagTr(cCdCondPag)

	Local cAliasRes  := cAlias
	Local aCamposRes := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'CondPagTr ' + Str(cCdCondPag) )

	cAlias := GetNextAlias()
	aCampos := getDbFields( "condicao-pagto-tr" , oDBCnx )
	If aCampos == NIL
		cAlias  := cAliasRes
		aCampos := aCamposRes
		RestArea( aAreaAtu )
		Return NIL
	EndIf
	
	readData( "condicao-pagto-tr" , aCampos, oDBCnx )

		While !(cAlias)->( EOF() )
			If getContent( "condicao-pagto-tr" , "cd-condicao-pagto" ) == cCdCondPag
				GU3->GU3_TPFREQ := getContent( "condicao-pagto-tr" , "id-base"       )
				GU3->GU3_ACAOVC := getContent( "condicao-pagto-tr" , "id-dt-venc"    )
				GU3->GU3_QUARTA := getContent( "condicao-pagto-tr" , "id-quarta"     )
				GU3->GU3_QUINTA := getContent( "condicao-pagto-tr" , "id-quinta"     )
				GU3->GU3_SEGUN  := getContent( "condicao-pagto-tr" , "id-segunda"    )
				GU3->GU3_TERCA  := getContent( "condicao-pagto-tr" , "id-terca"      )
				GU3->GU3_SEXTA  := getContent( "condicao-pagto-tr" , "id-sexta"      )
				GU3->GU3_CALCVC := getContent( "condicao-pagto-tr" , "id-tipo-pagto" )
				GU3->GU3_DBAS1  := getContent( "condicao-pagto-tr" , "nr-dia-mes-base" ,, 1  ,2      )
				GU3->GU3_DBAS2  := getContent( "condicao-pagto-tr" , "nr-dia-mes-base" ,, 3  ,2      )
				GU3->GU3_DBAS3  := getContent( "condicao-pagto-tr" , "nr-dia-mes-base" ,, 5  ,2      )
				GU3->GU3_DBAS4  := getContent( "condicao-pagto-tr" , "nr-dia-mes-base" ,, 7  ,2      )
				GU3->GU3_DBAS5  := getContent( "condicao-pagto-tr" , "nr-dia-mes-base" ,, 9  ,2      )
				GU3->GU3_PRAZO  := getContent( "condicao-pagto-tr" , "pz-vencimento" )
				Exit
			Else
				GU3->GU3_TPFREQ := "0"
				GU3->GU3_ACAOVC := "2"
				GU3->GU3_QUARTA := "2"
				GU3->GU3_QUINTA := "2"
				GU3->GU3_SEGUN  := "2"
				GU3->GU3_TERCA  := "2"
				GU3->GU3_SEXTA  := "2"
				GU3->GU3_CALCVC := "2"
				GU3->GU3_DBAS1  := 0
				GU3->GU3_DBAS2  := 0
				GU3->GU3_DBAS3  := 0
				GU3->GU3_DBAS4  := 0
				GU3->GU3_DBAS5  := 0
				GU3->GU3_PRAZO  := 0
			Endif
			(cAlias)->( dbSkip() )
		EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := cAliasRes
	aCampos := aCamposRes

	RestArea( aAreaAtu )

Return Nil

Static Function proprietario( cNomeTab, aCampos )

	Local cCgc
	ProcRegua(Len(cAlias))

		dbSelectArea("GU3")
		dbSetOrder(11)

		While !(cAlias)->( EOF() )
			IncProc("Gravando tabela GU3 - Emitente - Proprietário")
			cCgc := Alltrim(getContent( "proprietario" , "nr-cgc-cpf" ))

				If dbSeek(xFilial("GU3") + cCgc )
					RecLock("GU3",.F.)
						GU3->GU3_ORGEXP := getContent( "proprietario" , "ds-org-exp"    )
						GU3->GU3_MVTERC := getContent( "proprietario" , "id-gera-movto" )
						GU3->GU3_NRDEP  := getContent( "proprietario" , "nr-dep-ir"     )
						GU3->GU3_INSS   := getContent( "proprietario" , "nr-inss"       )
						GU3->GU3_ANTT   := getContent( "proprietario" , "nr-rtb"        )
					MsUnlock("GU3")
				EndIf
			(cAlias)->( dbSkip() )
		EndDo

	GU3->(dbCloseArea())

Return Nil

/*-----------------------------------------------------------------------------
// Grava GUS - Contas Contábeis x Filiais
//----------------------------------------------------------------------------*/
Static Function writeEstab( cNomeTab, aCampos )
	Local cCodEstab
	Local nCountRecNo := 0
	Local nCountGUS := 0
	
	ProcRegua(0)
	IncProc("Gravando GUS [Contas x Filiais]")
	AddLogHeader("Gravando GUS [Contas x Filiais]")
	RelInicio()

	dbSelectArea("GUS")
	dbSetOrder(1)
		While !(cAlias)->( EOF() )
			nCountRecNo++
		    cCodEstab := getContent( cNomeTab , "cod-estabel")

		    If !Empty(cCodEstab)
				If !dbSeek( xFilial("GUS") + PadR(cCodEstab, TamSX3("GUS_FILCTB")[1]) )
					nCountGUS++
					IncProc("Gravando GUS [Contas x Filiais]. Registro: " + AllTrim(Str(nCountGUS)))
					
			        RecLock("GUS",.T.)
				        GUS->GUS_FILIAL := xFilial("GUS")
						GUS->GUS_FILCTB := cCodEstab
					 //	GUS->GUS_CTCOFI := getContent( cNomeTab , "conta-fins-pg"          )
					 //	GUS->GUS_CTFRET := getContent( cNomeTab , "conta-frete-a-pagar"    )
					 //	GUS->GUS_CTICMS := getContent( cNomeTab , "conta-icms-ft"          )
					 //	GUS->GUS_CTPIS  := getContent( cNomeTab , "conta-pis" 			   )
					 // GUS->GUS_CTTRCO := getContent( cNomeTab , "conta-transit-cofins"   )
					 // GUS->GUS_CTTRIC := getContent( cNomeTab , "conta-transit-icms"     )
					 // GUS->GUS_CTTRPI := getContent( cNomeTab , "conta-transit-pis"      )
						GUS->GUS_CTCOFI := getContent( cNomeTab , "char-2" ,, 121  ,20     )
						GUS->GUS_CCCOFI := getContent( cNomeTab , "char-2" ,, 141  ,20     )
						GUS->GUS_CTFRET := getContent( cNomeTab , "char-2" ,, 1    ,20     )
					  	GUS->GUS_CCFRET := getContent( cNomeTab , "char-2" ,, 21   ,20     )
					 	GUS->GUS_CTICMS := getContent( cNomeTab , "char-2" ,, 41   ,20     )
					 	GUS->GUS_CCICMS := getContent( cNomeTab , "char-2" ,, 61   ,20     )
					 	GUS->GUS_CTPIS  := getContent( cNomeTab , "char-2" ,, 81   ,20     )
					 	GUS->GUS_CCPIS  := getContent( cNomeTab , "char-2" ,, 101  ,20     )
					 	GUS->GUS_CTTRCO := getContent( cNomeTab , "char-1" ,,  61  ,20     )
					 	GUS->GUS_CCTRCO := getContent( cNomeTab , "char-1" ,,  81  ,20     )
					 	GUS->GUS_CTTRIC := getContent( cNomeTab , "char-2" ,, 161  ,20     )
					 	GUS->GUS_CCTRIC := getContent( cNomeTab , "char-2" ,, 181  ,20     )
						GUS->GUS_CTTRPI := getContent( cNomeTab , "char-1" ,, 21   ,20     )
						GUS->GUS_CCTRPI := getContent( cNomeTab , "char-1" ,, 41   ,20     )
					MsUnlock("GUS")
					
					AddLogRecord("GUS", {"GUS_FILCTB"}, 1)
					
					/*
			   		ConvLog:Add( Time() + " - " +  STR0012 )
					ConvLog:Add( Time() + " - " +  Space(4) + "GUS_FILIAL: "  + GUS->GUS_FILIAL )
					ConvLog:Add( Time() + " - " +  Space(4) + "GUS_FILCTB: "  + GUS->GUS_FILCTB )
					ConvLog:Add( Time() + " - " +  Space(4) + "GUS_CTCOFI: "  + GUS->GUS_CTCOFI )
					ConvLog:Add( Time() + " - " +  Space(4) + "GUS_CTFRET: "  + GUS->GUS_CTFRET )
					ConvLog:Add( Time() + " - " +  Space(4) + "GUS_CTICMS: "  + GUS->GUS_CTICMS )
					ConvLog:Add( Time() + " - " +  Space(4) + "GUS_CTINSS: "  + GUS->GUS_CTINSS )
					ConvLog:Add( Time() + " - " +  Space(4) + "GUS_CTIRRF: "  + GUS->GUS_CTIRRF )
					ConvLog:Add( Time() + " - " +  Space(4) + "GUS_CTISS: "   + GUS->GUS_CTISS  )
					ConvLog:Add( Time() + " - " +  Space(4) + "GUS_CTPIS: "   + GUS->GUS_CTPIS  )
					ConvLog:Add( Time() + " - " +  Space(4) + "GUS_CTPROV: "  + GUS->GUS_CTPROV )
					ConvLog:Add( Time() + " - " +  Space(4) + "GUS_CTSEST: "  + GUS->GUS_CTSEST )
					ConvLog:Add( Time() + " - " +  Space(4) + "GUS_CTTRCO: "  + GUS->GUS_CTTRCO )
					ConvLog:Add( Time() + " - " +  Space(4) + "GUS_CTTRIC: "  + GUS->GUS_CTTRIC )
					ConvLog:Add( Time() + " - " +  Space(4) + "GUS_CTTRIN: "  + GUS->GUS_CTTRIC )
					ConvLog:Add( Time() + " - " +  Space(4) + "GUS_CTTRPI: "  + GUS->GUS_CTTRIC )
					*/
				Else
					AddLogError(STR0042 + Alltrim(cCodEstab)) // "CHAVE DUPLICADA: Conta Contábil já está cadastrada com o código: "
				Endif
			Else
			   AddLogError("Não foi preenchida a Filial Equivalente no GFE" + Alltrim(cCodEstab))
			EndIf

			(cAlias)->( dbSkip() )
		EndDo

	GUS->(dbCloseArea())
	
	RelAdd("estabelec-tr", "GUS", "Contas x Filiais", nCountGUS, nCountRecNo)

Return Nil

/*-----------------------------------------------------------------------------
// Grava GUE - Contas Contábil
//----------------------------------------------------------------------------*/
Static Function	writeContCb( cNomeTab, aCampos )
	Local cCtaCtb := ""
	Local cCCCtb := ""
	Local nCountRecNo := 0
	Local nCountGUE := 0
	Local nCountGUH := 0
	
	RelInicio()
	
	ProcRegua(0)
	IncProc("Gravando GUE [Contas Contábeis]")
	AddLogHeader("Gravando GUE [Contas Contábeis]")
	
	dbSelectArea("GUE")
	dbSetOrder(1)
		While !(cAlias)->( EOF() )
			nCountRecNo++
			
			cCtaCtb := getContent( cNomeTab , "char-2" ,, 1 , 20 )
			
			If !Empty(cCtaCtb)
				If !dbSeek(xFilial("GUE") +  cCtaCtb )
					nCountGUE++
					IncProc("Gravando GUE [Contas Contábeis]. Registro: " + AllTrim(Str(nCountGUE)))
					
			        RecLock("GUE",.T.)
				        GUE->GUE_FILIAL := xFilial("GUE")
						GUE->GUE_CTACTB := cCtaCtb
						GUE->GUE_TITULO := getContent( cNomeTab , "titulo" )
					MsUnlock("GUE")
					
					AddLogDetail("GUE_FILIAL: "  + GUE->GUE_FILIAL + ;
					             ", GUE_CTACTB: "  + AllTrim(GUE->GUE_CTACTB) + ;
					             ", GUE_TITULO: "  + AllTrim(GUE->GUE_TITULO), 2)
	
				Else
					AddLog("**" + STR0043 + Alltrim(cCtaCtb), 1) //"CHAVE DUPLICADA: Conta Contábil já está cadastrada com o código: "
				Endif
			Else
				AddLog("** Conta Contábil em branco", 1)
			EndIf
	
			(cAlias)->( dbSkip() )
		EndDo
	GUE->(dbCloseArea())
	RelAdd("conta-contab-tr", "GUE", "Contas Contábeis", nCountGUE, nCountRecNo)
	
	IncProc("Gravando GUH [Centro Custo]." )
	AddLogHeader("Gravando GUH [Centro Custo]")
	RelInicio()
	nCountRecNo := 0
		
	dbSelectArea("GUH")
	dbSetOrder(1)
	(cAlias)->(dbGoTop())
	While !(cAlias)->( EOF() )
		nCountRecNo++
		cCCCtb := getContent( cNomeTab , "char-2" ,, 21 , 20 )

		If !Empty(cCCCtb)
			If !dbSeek(xFilial("GUH") +  cCCCtb )
				nCountGUH++
				IncProc("Gravando GUH [Centro Custo]. Registro: " + AllTrim(Str(nCountGUH)))
					
		        RecLock("GUH",.T.)
			        GUH->GUH_FILIAL := xFilial("GUH")
					GUH->GUH_CCUSTO := cCCCtb
					GUH->GUH_DESC   := getContent( cNomeTab , "titulo" )
				MsUnlock("GUH")
	
				AddLogDetail("> GUH_FILIAL: " + GUH->GUH_FILIAL + ", GUH_CCUSTO: "  + AllTrim(GUH->GUH_CCUSTO) + ", GUH_DESC: " + AllTrim(GUH->GUH_DESC),   2)
			Else
				ConvLog:Add("** Centro de custo já está cadastrado com o código: " + Alltrim(cCCCtb), 1)
			Endif
		Else
			AddLog("** Centro de Custo em branco", 1)
		Endif
		(cAlias)->( dbSkip() )
	EndDo
	GUH->(dbCloseArea())
	RelAdd("conta-contab-tr", "GUH", "Centro de Custo", nCountGUH, nCountRecNo)
	
Return Nil

Static Function writeCtbEm( cNomeTab, aCampos )
	Local cGrp1   := ""
	Local cGrp2   := ""
	Local cGrp3   := ""
	Local cGrp4   := ""
	Local cGrp5   := ""
	Local cGrp6   := ""
	Local cGrp7   := ""
	Local nPos
	Local nCountRecNo := 0
	Local nCountGUF := 0
	
	ProcRegua(0)
	IncProc("Gravando GUF [Grupos Contábeis]")
	AddLogHeader("Gravando GUF [Grupos Contábeis]")
	RelInicio()
	
	dbSelectArea("GUF")
	dbSetOrder(1)
	While !(cAlias)->( EOF() )
		nCountRecNo++
		cGrp1   := PadR(getContent( cNomeTab , "cod-grp-1" ),20)
		cGrp2   := PadR(getContent( cNomeTab , "cod-grp-2" ),20)
		cGrp3   := PadR(getContent( cNomeTab , "cod-grp-3" ),20)
		cGrp4   := PadR(getContent( cNomeTab , "cod-grp-4" ),20)
		cGrp5   := PadR(getContent( cNomeTab , "cod-grp-5" ),20)
		cGrp6   := PadR(getContent( cNomeTab , "cod-grp-6" ),20)
		cGrp7   := PadR(getContent( cNomeTab , "cod-grp-7" ),20)
		nPos := aScan( aColsFil , { |x| x[1] == Alltrim( Upper(cGrp1) ) } )
		IIf( nPos > 0 , cGrp1 := PadR(aColsFil[nPos][2],20) ,  )

		cGrp1 := ActGrupo( cGrp1 )
		cGrp2 := ActGrupo( cGrp2 )
		cGrp3 := ActGrupo( cGrp3 )
		cGrp4 := ActGrupo( cGrp4 )
		cGrp5 := ActGrupo( cGrp5 )
		cGrp6 := ActGrupo( cGrp6 )
		cGrp7 := ActGrupo( cGrp7 )

		If !dbSeek(xFilial("GUF") + cGrp1 +  cGrp2 + cGrp3 + cGrp4 + cGrp5 + cGrp6 + cGrp7 )
			nCountGUF++
			IncProc("Gravando GUF [Grupos Contábeis]. Reg: " + AllTrim(Str(nCountGUF)))
			
	        RecLock("GUF",.T.)
		        GUF->GUF_FILIAL := xFilial("GUF")
			    GUF->GUF_GRP1   := cGrp1
		        GUF->GUF_GRP2   := cGrp2
		        GUF->GUF_GRP3   := cGrp3
		        GUF->GUF_GRP4   := cGrp4
		        GUF->GUF_GRP5   := cGrp5
		        GUF->GUF_GRP6   := cGrp6
		        GUF->GUF_GRP7   := cGrp7
		        GUF->GUF_CTFRET := getContent( cNomeTab , "conta-despesa-frete"  )
		        GUF->GUF_USO    := getContent( cNomeTab , "log-1"  				 )
			MsUnlock("GUF")
            
			// AddLogRecord("GUF", {"GUF_FILIAL","GUF_GRP1","GUF_GRP2","GUF_GRP3","GUF_GRP4","GUF_GRP5","GUF_GRP6","GUF_GRP7"}, 1)
		Else
			AddLogError(STR0044 + cGrp1 +  cGrp2 + cGrp3 + cGrp4 + cGrp5 + cGrp6 + cGrp7 ) //"CHAVE DUPLICADA: Grupo Contábil já está cadastrado com o código: "
		Endif

		(cAlias)->( dbSkip() )
	EndDo

	GUF->(dbCloseArea())
	
	RelAdd("conta-embarc", "GUF", "Grupos Contábeis", nCountGUF, nCountRecNo)

Return Nil

/*-----------------------------------------------------------------------------
// Grava GVA - Grava Tabela de Frete
//----------------------------------------------------------------------------*/
Static Function writetfCli( cNomeTab, aCampos )

	Local cCdEmit
	Local cNrTab
	Local dDtCria
	Local dDtAtua

	////conout( Time() + " - " + 'writetfCli ' + cNomeTab )
	ProcRegua(Len(cAlias))

	While !(cAlias)->( EOF() )

		IncProc("Gravando tabela GVA - Tabela de Frete")
		//cCdEmit := getContent( cNomeTab , "cgc" )
		cCdEmit := getContent( cNomeTab , "cd-cliente" )
		cNrTab  := getContent( cNomeTab , "nr-tabela-frete" )
		dDtCria := getContent( cNomeTab , "dt-criacao"   )

		If dDtCria >= dDataIniTF .And. dDtCria <= dDataFimTF
		    dbSelectArea("GVA")
			dbSetOrder(1)
			If dbSeek(xFilial("GVA") + PadR(cCdEmit,_CDEMIT) + PadR(cNrTab,6) )
				/*Deleta Cálculo*/
				dbSelectArea("GWG")
				dbSetOrder(2)
				dbSeek(xFilial("GWG") + GVA->GVA_CDEMIT + GVA->GVA_NRTAB )
				While !Eof() .And. xFilial("GWG") == GWG->GWG_FILIAL .And. GWG->GWG_CDEMIT == GVA->GVA_CDEMIT .And. GWG->GWG_NRTAB == GVA->GVA_NRTAB
					dbSelectArea("GWF")
					dbSetOrder(1)
					If dbSeek(xFilial("GWF") + GWG->GWG_NRCALC )
					    /*Deleta GWH*/
						dbSelectArea("GWH")
						dbSetOrder(1)
						dbSeek(xFilial("GWH") + GWF->GWF_NRCALC )
						While !Eof() .And. xFilial("GWH") == GWH->GWH_FILIAL .And. GWF->GWF_NRCALC == GWH->GWH_NRCALC
						    RecLock("GWH",.F.)
						    	dbDelete()
						    MsUnLock("GWH")
							dbSelectArea("GWH")
							dbSkip()
						EndDo
						/*Deleta GWI*/
						dbSelectArea("GWI")
						dbSetOrder(1)
						dbSeek(xFilial("GWI") + GWF->GWF_NRCALC )
						While !Eof() .And. xFilial("GWI") == GWI->GWI_FILIAL .And. GWF->GWF_NRCALC == GWI->GWI_NRCALC
						    RecLock("GWI",.F.)
						    	dbDelete()
						    MsUnLock("GWI")
							dbSelectArea("GWI")
							dbSkip()
						EndDo
						RecLock("GWF",.F.)
							dbDelete()
						MsUnLock("GWF")
					Endif
					RecLock("GWG",.F.)
				   		dbDelete()
					MsUnLock("GWG")
					dbSelectArea("GWG")
					dbSkip()
				EndDo
				/*Deleta Negociações*/
				dbSelectArea("GV9")
				dbSetOrder(1)
				dbSeek(xFilial("GV9") + GVA->GVA_CDEMIT + GVA->GVA_NRTAB )
				While !Eof() .And. xFilial("GV9") == GV9->GV9_FILIAL .And. GVA->GVA_CDEMIT == GV9->GV9_CDEMIT .And. GVA->GVA_NRTAB == GV9->GV9_NRTAB
					/*Deleta GV8*/
					dbSelectArea("GV8")
					dbSetOrder(1)
					dbSeek(xFilial("GV8") + GV9->GV9_CDEMIT + GV9->GV9_NRTAB + GV9->GV9_NRNEG )
					While !Eof() .And. xFilial("GV8") == GV8->GV8_FILIAL .And. GV9->GV9_CDEMIT == GV8->GV8_CDEMIT .And. GV9->GV9_NRTAB == GV8->GV8_NRTAB .And. GV9->GV9_NRNEG == GV8->GV8_NRNEG
						RecLock("GV8",.F.)
					    	dbDelete()
					    MsUnLock("GV8")
						dbSelectArea("GV8")
						dbSkip()
					EndDo
					/*Deleta GV7*/
					dbSelectArea("GV7")
					dbSetOrder(1)
					dbSeek(xFilial("GV7") + GV9->GV9_CDEMIT + GV9->GV9_NRTAB + GV9->GV9_NRNEG )
					While !Eof() .And. xFilial("GV7") == GV7->GV7_FILIAL .And. GV9->GV9_CDEMIT == GV7->GV7_CDEMIT .And. GV9->GV9_NRTAB == GV7->GV7_NRTAB .And. GV9->GV9_NRNEG == GV7->GV7_NRNEG
						RecLock("GV7",.F.)
					    	dbDelete()
					    MsUnLock("GV7")
						dbSelectArea("GV7")
						dbSkip()
					EndDo
					/*Deleta GV6*/
					dbSelectArea("GV6")
					dbSetOrder(1)
					dbSeek(xFilial("GV6") + GV9->GV9_CDEMIT + GV9->GV9_NRTAB + GV9->GV9_NRNEG )
					While !Eof() .And. xFilial("GV6") == GV6->GV6_FILIAL .And. GV9->GV9_CDEMIT == GV6->GV6_CDEMIT .And. GV9->GV9_NRTAB == GV6->GV6_NRTAB .And. GV9->GV9_NRNEG == GV6->GV6_NRNEG
						RecLock("GV6",.F.)
					    	dbDelete()
					    MsUnLock("GV6")
						dbSelectArea("GV6")
						dbSkip()
					EndDo
					/*Deleta GUY*/
					dbSelectArea("GUY")
					dbSetOrder(1)
					dbSeek(xFilial("GUY") + GV9->GV9_CDEMIT + GV9->GV9_NRTAB + GV9->GV9_NRNEG )
					While !Eof() .And. xFilial("GUY") == GUY->GUY_FILIAL .And. GV9->GV9_CDEMIT == GUY->GUY_CDEMIT .And. GV9->GV9_NRTAB == GUY->GUY_NRTAB .And. GV9->GV9_NRNEG == GUY->GUY_NRNEG
						RecLock("GUY",.F.)
					    	dbDelete()
					    MsUnLock("GUY")
						dbSelectArea("GUY")
						dbSkip()
					EndDo
					/*Deleta GUZ*/
					dbSelectArea("GUZ")
					dbSetOrder(1)
					dbSeek(xFilial("GUZ") + GV9->GV9_CDEMIT + GV9->GV9_NRTAB + GV9->GV9_NRNEG )
					While !Eof() .And. xFilial("GUZ") == GUZ->GUZ_FILIAL .And. GV9->GV9_CDEMIT == GUZ->GUZ_CDEMIT .And. GV9->GV9_NRTAB == GUZ->GUZ_NRTAB .And. GV9->GV9_NRNEG == GUZ->GUZ_NRNEG
						RecLock("GUZ",.F.)
					    	dbDelete()
					    MsUnLock("GUZ")
						dbSelectArea("GUZ")
						dbSkip()
					EndDo
					RecLock("GV9",.F.)
				    	dbDelete()
				    MsUnLock("GV9")
					dbSelectArea("GV9")
					dbSkip()
				EndDo
				/*Deleta GVB*/
				dbSelectArea("GVB")
				dbSetOrder(1)
				dbSeek(xFilial("GVB") + GVA->GVA_CDEMIT + GVA->GVA_NRTAB )
				While !Eof() .And. xFilial("GVB") == GVB->GVB_FILIAL .And. GVA->GVA_CDEMIT == GVB->GVB_CDEMIT .And. GVA->GVA_NRTAB == GVB->GVB_NRTAB
					RecLock("GVB",.F.)
						dbDelete()
					MsUnLock("GVB")
					dbSelectArea("GVB")
					dbSkip()
				EndDo
				RecLock("GVA",.F.)
					dbDelete()
				MsUnLock("GVA")
			Endif

	        dbSelectArea("GVA")
			dbSetOrder(1)
			If !dbSeek(xFilial("GVA") + PadR(cCdEmit,_CDEMIT) + PadR(cNrTab,6) )
		        RecLock("GVA",.T.)
			        GVA->GVA_FILIAL := xFilial("GVA")
					GVA->GVA_CDEMIT := cCdEmit
					GVA->GVA_NRTAB  := cNrTab
					GVA->GVA_EMIVIN := getContent( cNomeTab , "cgc-link"           )
					//GVA->GVA_OBS    := getContent( cNomeTab , "ds-observacoes"     )
					GVA->GVA_DSTAB  := getContent( cNomeTab , "ds-tabela-frete"    )
					GVA->GVA_DTCRIA := dDtCria
					GVA->GVA_DTNEG  := getContent( cNomeTab , "dt-negociacao"      )
					GVA->GVA_HRCRIA := getContent( cNomeTab , "hr-criacao"         )
					dDtAtua         := getContent( cNomeTab , "dt-ult-atualizacao" )
					If Empty( dDtAtua )
						GVA->GVA_DTATU := dDtCria
					Else
						GVA->GVA_DTATU := dDtAtua
					Endif
					GVA->GVA_HRATU  := TIME()
					GVA->GVA_NMCONT := getContent( cNomeTab , "nm-contato"         )
					GVA->GVA_NMPROF := getContent( cNomeTab , "nm-prof-neg"        )
					GVA->GVA_USUATU := getContent( cNomeTab , "nm-usu-alt"         )
					GVA->GVA_USUCRI := getContent( cNomeTab , "nm-usuario"         )
					GVA->GVA_TABVIN := getContent( cNomeTab , "nr-tabela-link"     )
			        If Empty(GVA->GVA_TABVIN)
						GVA->GVA_TPTAB  := "1"
					Else
						GVA->GVA_TPTAB  := "2"
					Endif
					GVA->GVA_VLMULT := 0
					GVA->GVA_VLADIC := 0
					GVA->GVA_USUAPR := getContent( cNomeTab , "char-1" ,, 46  ,10      )
					GVA->GVA_ENVAPR := getContent( cNomeTab , "log-1")
					GVA->GVA_SITVIN := getContent( cNomeTab , "int-2")
					If GVA->GVA_SITVIN == "1"
						GVA->GVA_DTAPR  := DDATABASE
						GVA->GVA_HRAPR  := TIME()
					Endif
					GVA->GVA_MTVRPR := Space(10)
					GVA->GVA_TPARRE := "2"
				MsUnLock("GVA")

				If GVA->GVA_TPTAB == "2"
					If !Empty(cCompFrMin)
						GravaGVB( cCdemit , cNrtab , cCompFrMin  , getContent( cNomeTab , "pc-mult-min-frete"     ) , getContent( cNomeTab , "vl-ad-min-frete"	   ) )
					Endif
					If !Empty(cCompFrUn)
						GravaGVB( cCdemit , cNrtab , cCompFrUn   , getContent( cNomeTab , "pc-mult-frete-unidade" ) , getContent( cNomeTab , "vl-ad-frete-unidade" ) )
					Endif
					If !Empty(cCompPcVl)
						GravaGVB( cCdemit , cNrtab , cCompPcVl   , getContent( cNomeTab , "mult-frete-valor"      ) , getContent( cNomeTab , "vl-ad-frete-valor"   ) )
					Endif
					If !Empty(cCompTxSf)
						GravaGVB( cCdemit , cNrtab , cCompTxSf   , getContent( cNomeTab , "pc-mult-suframa"       ) , getContent( cNomeTab , "vl-ad-suframa"	   ) )
					Endif
					If !Empty(cCompTxItr)
						GravaGVB( cCdemit , cNrtab , cCompTxItr  , getContent( cNomeTab , "pc-mult-itr"           ) , getContent( cNomeTab , "vl-ad-itr"		   ) )
					Endif
					If !Empty(cCompTxDe)
						GravaGVB( cCdemit , cNrtab , cCompTxDe   , getContent( cNomeTab , "pc-mult-despacho"      ) , getContent( cNomeTab , "vl-ad-despacho"	   ) )
					Endif
					If !Empty(cCompTxCrtc)
						GravaGVB( cCdemit , cNrtab , cCompTxCrtc , getContent( cNomeTab , "pc-mult-tx-conhec"     ) , getContent( cNomeTab , "vl-ad-tx-conhec"	   ) )
					Endif
					If !Empty(cCompTxCol)
						GravaGVB( cCdemit , cNrtab , cCompTxCol  , getContent( cNomeTab , "pc-mult-tx-coleta"     ) , getContent( cNomeTab , "vl-ad-tx-coleta"	   ) )
					Endif
					If !Empty(cCompGris)
						GravaGVB( cCdemit , cNrtab , cCompGris   , getContent( cNomeTab , "pc-mult-ademe"         ) , getContent( cNomeTab , "vl-ad-ademe"		   ) )
					Endif
					If !Empty(cCompPeda)
						GravaGVB( cCdemit , cNrtab , cCompPeda   , getContent( cNomeTab , "pc-mult-pedagio"       ) , getContent( cNomeTab , "vl-ad-pedagio"	   ) )
					Endif
					If !Empty(cCompEntr)
						GravaGVB( cCdemit , cNrtab , cCompEntr   , getContent( cNomeTab , "pc-mult-tx-entrega"    ) , getContent( cNomeTab , "vl-ad-tx-entrega"    ) )
					Endif
					If !Empty(cCompVlVei)
						GravaGVB(cCdemit , cNrtab  , cCompVlVei  , getContent( cNomeTab , "pc-mult-diaria"        ) , getContent( cNomeTab , "vl-ad-diaria "	   ) )
					Endif

				Endif

		   		ConvLog:Add( Time() + " - " +  STR0012 ) //"Valores gravados: "
				ConvLog:Add( Time() + " - " +  Space(4) + "GVA_FILIAL: " + GVA->GVA_FILIAL )
				ConvLog:Add( Time() + " - " +  Space(4) + "GVA_CDEMIT: " + GVA->GVA_CDEMIT )
				ConvLog:Add( Time() + " - " +  Space(4) + "GVA_NRTAB: "  + GVA->GVA_NRTAB  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GVA_TPTAB: "  + GVA->GVA_TPTAB  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GVA_EMIVIN: " + GVA->GVA_EMIVIN )
				ConvLog:Add( Time() + " - " +  Space(4) + "GVA_OBS: "    + GVA->GVA_OBS    )
				ConvLog:Add( Time() + " - " +  Space(4) + "GVA_DSTAB: "  + GVA->GVA_DSTAB  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GVA_DTCRIA: " + DTOS(GVA->GVA_DTCRIA ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GVA_DTNEG: "  + DTOS(GVA->GVA_DTNEG  ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GVA_DTATU: "  + DTOS(GVA->GVA_DTATU  ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GVA_HRCRIA: " + GVA->GVA_HRCRIA )
				ConvLog:Add( Time() + " - " +  Space(4) + "GVA_HRATU: "  + GVA->GVA_HRATU  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GVA_NMCONT: " + GVA->GVA_NMCONT )
				ConvLog:Add( Time() + " - " +  Space(4) + "GVA_NMPROF: " + GVA->GVA_NMPROF )
				ConvLog:Add( Time() + " - " +  Space(4) + "GVA_USUATU: " + GVA->GVA_USUATU )
				ConvLog:Add( Time() + " - " +  Space(4) + "GVA_USUCRI: " + GVA->GVA_USUCRI )
				ConvLog:Add( Time() + " - " +  Space(4) + "GVA_TABVIN: " + GVA->GVA_TABVIN )
				ConvLog:Add( Time() + " - " +  Space(4) + "GVA_VLMULT: " + Alltrim(Str(GVA->GVA_VLMULT )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GVA_VLADIC: " + Alltrim(Str(GVA->GVA_VLADIC )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GVA_USUAPR: " + GVA->GVA_USUAPR )
				ConvLog:Add( Time() + " - " +  Space(4) + "GVA_ENVAPR: " + GVA->GVA_ENVAPR )
				ConvLog:Add( Time() + " - " +  Space(4) + "GVA_SITVIN: " + GVA->GVA_SITVIN )
				ConvLog:Add( Time() + " - " +  Space(4) + "GVA_DTAPR: "  + DTOS(GVA->GVA_DTAPR  ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GVA_HRAPR: "  + GVA->GVA_HRAPR  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GVA_MTVRPR: " + GVA->GVA_MTVRPR )
				ConvLog:Add( Time() + " - " +  Space(4) + "GVA_TPARRE: " + GVA->GVA_TPARRE )
			Endif
		Endif

		(cAlias)->( dbSkip() )
	EndDo

	GVA->(dbCloseArea())

Return Nil

//Grava a negociação da tabela de frete - GV9
Static Function writeCliPro( cNomeTab, aCampos )

	Local cCdEmit
	Local cNrTab
	Local nNrNeg := 1
	Local aAreaAlias
	//Local aArea - Não usado.
	Local cCdClFr
	Local cCdTpOp
	Local cDtVali
	Local cIdPedagio
	Local cSitTab

	////conout( Time() + " - " + 'writeCliPro ' + cNomeTab )

	Private aTfValores  := {}
	Private aTfProdVei  := {}
	Private aTfProdFai  := {}
	Private aTfValVei   := {}
	Private aNegocEmb   := {}
	Private aTfCliente  := {}
	Private aAdicClien  := {}
	Private aGenerica   := {}
	Private aTfProdFx   := {}
	Private aTfProdVe   := {}
	//Private aTfCliProR  := {}

	ProcRegua(Len(cAlias))

	TabTfVal    ( "tf-valores"         )
	TabTfProdV  ( "tf-prod-veiculo"    )
	TabTfProdF  ( "tf-prod-faixa"      )
	TabTfValVe  ( "tf-valores-veiculo" )
	TabNegocEmb ( "negoc-embarcador"   )
	TabTfClient ( "tf-cliente"         )
	TabAdicClie ( "adic-cliente"       )
	TabGeneri   ( "tab-generica"       )
	TabTfFx     ( "tf-prod-faixa"      )
	TabTfVe     ( "tf-prod-veiculo"    )
	//TabTfCliRo  ( "tf-cli-prod-rota"   )

	While !(cAlias)->( EOF() )

		////conout( Time() + " - " + 'writeCliPro - While ' + cNomeTab )
		IncProc("Gravando tabela GV9 - Negociação tab. Frete")

		cCdEmit := getContent( cNomeTab , "cgc" )
		cNrTab  := getContent( cNomeTab , "nr-tabela-frete"   )
		cCdClFr := getContent( cNomeTab , "cd-produto"        )
		cCdTpOp := ""
		cDtVali := getContent( cNomeTab , "dt-validade"       )
		cSitTab := getContent( cNomeTab , "id-situacao"       )

		dbSelectArea("GV9")
		dbSetOrder(1)
		dbSeek(xFilial("GV9") + PadR(cCdEmit,TamSx3("GU3_CDEMIT")[1]) + PadR(cNrTab,6))
			If !Empty(cCdEmit) .And. !Empty(cNrTab)
				While (GV9->GV9_FILIAL == xFilial("GV9") .And. Alltrim(GV9->GV9_CDEMIT) == Alltrim(cCdEmit);
				.And. Alltrim(GV9->GV9_NRTAB) == Alltrim(cNrTab))
					If Val(GV9->GV9_NRNEG) > nNrNeg
						nNrNeg := Val(GV9->GV9_NRNEG) + 1
					Else
					    nNrNeg++
					EndIf
					GV9 -> ( dbSkip() )
				EndDo
			EndIf


		/*dbSelectArea("GV9")
		dbSetOrder(1)
		GV9->(dbClearFilter())
		dbSetFilter({|| GV9->GV9_FILIAL == xFilial("GV9") .And. Alltrim(GV9->GV9_CDEMIT) == Alltrim(cCdEmit) .And. Alltrim(GV9->GV9_NRTAB) == Alltrim(cNrTab)},"")
		dbGoBottom()
		nNrNeg += Val(GV9->GV9_NRNEG)*/


		dbSelectArea("GV9")
		dbSetOrder(2)
		If !Empty(cCdEmit) .And. !Empty(cNrTab)
			If !dbSeek(xFilial("GV9") + PadR(cCdEmit,TamSx3("GU3_CDEMIT")[1]) + PadR(cNrTab,6) + PadR(cCdClFr,4) + PadR(cCdTpOp,10) + DtoS(cDtVali))
		        RecLock("GV9",.T.)
			        GV9->GV9_FILIAL := xFilial("GV9")
			        GV9->GV9_CDEMIT := cCdEmit
			        GV9->GV9_NRTAB  := cNrTab
			        GV9->GV9_NRNEG  := Alltrim(Str(nNrNeg))
			        GV9->GV9_CDCLFR := cCdClFr
			        GV9->GV9_CDTPOP := cCdTpOp // Campo novo
			        GV9->GV9_UNIFAI := getContent( cNomeTab , "cd-unidade"        )
			        GV9->GV9_ATRFAI := "1"
			        GV9->GV9_DTCRIA := getContent( cNomeTab , "dt-criacao"        )
			        GV9->GV9_HRCRIA := getContent( cNomeTab , "hr-criacao"        )
			        GV9->GV9_ADICMS := getContent( cNomeTab , "id-icms"           )
			        GV9->GV9_RATIMP := getContent( cNomeTab , "id-rateia-imposto" )
			        If GV9->GV9_ADICMS == "1" .And. GV9->GV9_RATIMP == "2"
					    GV9->GV9_COMIMP := cCompImpo
			    	   	GravaGUY( GV9->GV9_FILIAL , GV9->GV9_CDEMIT , GV9->GV9_NRTAB , GV9->GV9_NRNEG , GV9->GV9_COMIMP )
			        Else
			        	GV9->GV9_COMIMP := ""
			        Endif
			        GV9->GV9_COMMIN := cCompFrMin
			        GV9->GV9_DIFMIN := getContent( cNomeTab , "id-dif-frete-min"  )
					//Tratamento para a situação da tabela. No TMS a tabela podia estar inativa, porém
					//este conceito não existe no GFE. Na validação ele trata as tabelas inativas.
					//TMS: 1 - Em Negociação; 2 - Liberada; 3 - Inativa
					//GFE: 1 - Em Negociação; 2 - Liberada


			       //Situação da Tabela de Frete incorreta (APARENTEMENTE ESTA INVERTIDO A LÓGICA)
			       //Em negociação / Liberada
			        If cDtVali >= DDATABASE .And. cSitTab == "3"
			        	GV9->GV9_SIT    := "1"
			        	GV9->GV9_DTVALI := cDtVali
			       		GV9->GV9_DTVALF := getContent( cNomeTab , "dt-validade-ate"   )
			        ElseIf cDtVali <= DDATABASE .And. cSitTab == "3"
			        	GV9->GV9_SIT    := "2"
			        	GV9->GV9_DTVALI := cDtVali
			       		GV9->GV9_DTVALF := cDtVali
			       	ElseIf cSitTab == "1"
			        	GV9->GV9_SIT    := "1"
			        	GV9->GV9_DTVALI := cDtVali
			       		GV9->GV9_DTVALF := getContent( cNomeTab , "dt-validade-ate"   )
			       	ElseIf cSitTab == "2"
			        	GV9->GV9_SIT    := "2"
			        	GV9->GV9_DTVALI := cDtVali
			       		GV9->GV9_DTVALF := getContent( cNomeTab , "dt-validade-ate"   )
			        EndIf
			        GV9->GV9_USUCRI := getContent( cNomeTab , "nm-usuario"        )
			        GV9->GV9_QTKGM3 := getContent( cNomeTab , "qt-quilos-m3")
			        GV9->GV9_TPLOTA := getContent( cNomeTab, "GV9_TPLOTA" , .T.   )
			        GV9->GV9_FREROM := getContent( cNomeTab, "log-1"              )
			        GV9->GV9_ADISS  := getContent( cNomeTab, "log-2"              )
			        GV9->GV9_ENVAPR := getContent( cNomeTab, "GV9_ENVAPR" , .T.   )
			        GV9->GV9_USUAPR := getContent( cNomeTab , "char-1" ,, 1  ,12  )
			        If GV9->GV9_SIT == "2"
			    	    GV9->GV9_DTAPR  := DDATABASE
				        GV9->GV9_HRAPR  := TIME()
			        Endif
			        GV9->GV9_FREVIA := getContent( cNomeTab , "char-1" ,, 13  ,1  )
			        GV9->GV9_TIPVAL := cCombo3
			        GV9->GV9_QTDCAL := cCombo4
			        GV9->GV9_MTVRPR := ""
			        GV9->GV9_COMFXE := getContent( cNomeTab, "GV9_COMFXE" , .T.   )
			        GV9->GV9_PEDROM := getContent( cNomeTab , "id-pedagio-emb" )

					If aParamFrete[1][2] $ "1|2"
						If SubStr( aParamFrete[1][1] , 22 , 1 ) == "1"
				   	        GV9->GV9_PESPED := "1"
						Else
		   	    		    GV9->GV9_PESPED := "2"
						Endif
					Else
		    		    GV9->GV9_PESPED := "1"
					Endif

		   	   		cIdPedagio      := getContent( cNomeTab , "id-pedagio")

	   			MsUnlock("GV9")

	   			//conout( Time() + " - " + 'Emitente: ' + cCdEmit + ' Tabela: ' + cNrTab + ' Negociacao: ' + Str(nNrNeg))

		   		GravaGv8( GV9->GV9_FILIAL , GV9->GV9_CDEMIT , GV9->GV9_NRTAB , GV9->GV9_NRNEG, cCdClFr, cDtVali )
		   		////conout( Time() + " - " + 'writeCliPro - Grava Gv8 ' + cNomeTab )
		   		GravaGv7( GV9->GV9_FILIAL , GV9->GV9_CDEMIT , GV9->GV9_NRTAB , GV9->GV9_NRNEG , GV9->GV9_TPLOTA , GV9->GV9_CDCLFR)
		   		////conout( Time() + " - " + 'writeCliPro - Grava Gv7 ' + cNomeTab )
				GravaGv6( GV9->GV9_FILIAL , GV9->GV9_CDEMIT , GV9->GV9_NRTAB , GV9->GV9_NRNEG , GV9->GV9_TPLOTA , GV9->GV9_CDCLFR , cIdPedagio , GV9->GV9_DTVALI)
			   	////conout( Time() + " - " + 'writeCliPro - Grava Gv6 ' + cNomeTab )

		   		aAreaAlias := cAlias

		   		If !Empty(cCompFrMin  )
			   		GravaGUY( GV9->GV9_FILIAL , GV9->GV9_CDEMIT , GV9->GV9_NRTAB , GV9->GV9_NRNEG , cCompFrMin  )
	   			Endif
	   			If !Empty(cCompFrUn   )
		   		   	GravaGUY( GV9->GV9_FILIAL , GV9->GV9_CDEMIT , GV9->GV9_NRTAB , GV9->GV9_NRNEG , cCompFrUn   )
		   		Endif
		   		If !Empty(cCompPcVl   )
		   		   	GravaGUY( GV9->GV9_FILIAL , GV9->GV9_CDEMIT , GV9->GV9_NRTAB , GV9->GV9_NRNEG , cCompPcVl   )
		   		Endif
		   		If !Empty(cCompTxSf   )
		   		   	GravaGUY( GV9->GV9_FILIAL , GV9->GV9_CDEMIT , GV9->GV9_NRTAB , GV9->GV9_NRNEG , cCompTxSf   )
		   		Endif
		   		If !Empty(cCompTxItr  )
		   		   	GravaGUY( GV9->GV9_FILIAL , GV9->GV9_CDEMIT , GV9->GV9_NRTAB , GV9->GV9_NRNEG , cCompTxItr  )
		   		Endif
		   		If !Empty(cCompEntr   )
		   		   	GravaGUY( GV9->GV9_FILIAL , GV9->GV9_CDEMIT , GV9->GV9_NRTAB , GV9->GV9_NRNEG , cCompEntr   )
		   		Endif
		   		If !Empty(cCompGrnt   )
		   		   	GravaGUY( GV9->GV9_FILIAL , GV9->GV9_CDEMIT , GV9->GV9_NRTAB , GV9->GV9_NRNEG , cCompGrnt   )
		   		Endif
		   		If !Empty(cCompTxDe   )
		   		   	GravaGUY( GV9->GV9_FILIAL , GV9->GV9_CDEMIT , GV9->GV9_NRTAB , GV9->GV9_NRNEG , cCompTxDe   )
		   		Endif
		   		If !Empty(cCompTxCrtc )
		   		   	GravaGUY( GV9->GV9_FILIAL , GV9->GV9_CDEMIT , GV9->GV9_NRTAB , GV9->GV9_NRNEG , cCompTxCrtc )
		   		Endif
		   		If !Empty(cCompTxCol  )
		   		   	GravaGUY( GV9->GV9_FILIAL , GV9->GV9_CDEMIT , GV9->GV9_NRTAB , GV9->GV9_NRNEG , cCompTxCol  )
		   		Endif
		   		If !Empty(cCompGris   )
		   		   	GravaGUY( GV9->GV9_FILIAL , GV9->GV9_CDEMIT , GV9->GV9_NRTAB , GV9->GV9_NRNEG , cCompGris   )
		   		Endif
		   		If !Empty(cCompPeda   )
		   		   	GravaGUY( GV9->GV9_FILIAL , GV9->GV9_CDEMIT , GV9->GV9_NRTAB , GV9->GV9_NRNEG , cCompPeda , .T.  )
		   		Endif
		   		If !Empty(cCompTxEnt  )
		   			GravaGUY( GV9->GV9_FILIAL , GV9->GV9_CDEMIT , GV9->GV9_NRTAB , GV9->GV9_NRNEG , cCompTxEnt  )
		   		Endif
		   		If !Empty(cCompTxPer  )
					GravaGUY( GV9->GV9_FILIAL , GV9->GV9_CDEMIT , GV9->GV9_NRTAB , GV9->GV9_NRNEG , cCompTxPer  )
				Endif
		   		If !Empty(cCompVlVei  )
			   		GravaGUY( GV9->GV9_FILIAL , GV9->GV9_CDEMIT , GV9->GV9_NRTAB , GV9->GV9_NRNEG , cCompVlVei  )
				Endif
				If !Empty(cCompOutro  )
					If getContent( cNomeTab , "id-campo-imposto") == "3" .Or. getContent( cNomeTab , "id-campo-minimo") == "3"
				   		GravaGUY( GV9->GV9_FILIAL , GV9->GV9_CDEMIT , GV9->GV9_NRTAB , GV9->GV9_NRNEG , cCompOutro  )
			   		Endif
				Endif

				GravaGuz( GV9->GV9_FILIAL , GV9->GV9_CDEMIT , GV9->GV9_NRTAB , GV9->GV9_CDCLFR , GV9->GV9_DTVALI , GV9->GV9_NRNEG )

		   		cAlias := aAreaAlias

		   		ConvLog:Add( Time() + " - " +  STR0012 ) //"Valores gravados: "
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_FILIAL: " + GV9->GV9_FILIAL )
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_CDEMIT: " + GV9->GV9_CDEMIT )
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_NRTAB: "  + GV9->GV9_NRTAB  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_NRNEG: "  + GV9->GV9_NRNEG  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_CDCLFR: " + GV9->GV9_CDCLFR )
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_CDTPOP: " + GV9->GV9_CDTPOP )
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_DTVALI: " + DTOS(GV9->GV9_DTVALI ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_UNIFAI: " + GV9->GV9_UNIFAI )
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_ATRFAI: " + GV9->GV9_ATRFAI )
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_DTCRIA: " + DTOS(GV9->GV9_DTCRIA ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_DTVALF: " + DTOS(GV9->GV9_DTVALF ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_HRCRIA: " + GV9->GV9_HRCRIA )
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_COMIMP: " + GV9->GV9_COMIMP )
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_COMMIN: " + GV9->GV9_COMMIN )
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_DIFMIN: " + GV9->GV9_DIFMIN )
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_ADICMS: " + GV9->GV9_ADICMS )
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_PEDROM: " + GV9->GV9_PEDROM )
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_RATIMP: " + GV9->GV9_RATIMP )
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_SIT: "    + GV9->GV9_SIT    )
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_USUCRI: " + GV9->GV9_USUCRI )
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_QTKGM3: " + Alltrim(Str(GV9->GV9_QTKGM3 )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_TPLOTA: " + GV9->GV9_TPLOTA )
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_FREROM: " + GV9->GV9_FREROM )
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_ADISS: "  + GV9->GV9_ADISS  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_ENVAPR: " + GV9->GV9_ENVAPR )
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_USUAPR: " + GV9->GV9_USUAPR )
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_DTAPR: "  + DTOS(GV9->GV9_DTAPR  ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_HRAPR: "  + GV9->GV9_HRAPR  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_FREVIA: " + GV9->GV9_FREVIA )
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_TIPVAL: " + GV9->GV9_TIPVAL )
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_QTDCAL: " + GV9->GV9_QTDCAL )
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_MTVRPR: " + GV9->GV9_MTVRPR )
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_PESPED: " + GV9->GV9_PESPED )
				ConvLog:Add( Time() + " - " +  Space(4) + "GV9_COMFXE: " + GV9->GV9_COMFXE )

	  			cAlias := aAreaAlias
			Else
				ConvLog:Add( Time() + " - " +  STR0047 + Alltrim(cCdEmit) + STR0048 + Alltrim(cNrTab) + STR0049 + Alltrim(nNrNeg) )//"CHAVE DUPLICADA: Já existe uma Negociação de frete com o Emitente: "###" e número de Tabela: "###" e seguência: "
			Endif
		Endif
		nNrNeg := 1

		GV9->(dbCloseArea())
		(cAlias)->( dbSkip() )

	EndDo

Return Nil

/*-----------------------------------------------------------------------------
// Grava GW1 - Documento de Carga
//----------------------------------------------------------------------------*/
Static Function writeNfCli( cNomeTab, aCampos )

	Local cEmisDc
	Local cNrDc
	Local cSerDc
	Local cCdTpDc
	Local dDtEmis
	/*Local nY := 0
	Local nZ := 0
	Local nW := 0
	Local nPos - Variaveis não usadas.*/
	Local cCidTrecho
	Local cTranspTre
	Local cRedesp
	Local cTrecho2
	Local cTrecho3
	Local cTrecho4
	Local cTrecho5
	Local cTrecho6

	Private cCgcRemNf
	Private cNrDcNf
	Private cSerieDcRom

	Private aRomanDoc := {}
	Private aItensCli := {}
	//Private aItensNf  := {} Não está sendo usado.
	//Private aNrFisEmb := {}
	Private cCodEstab
	Private aCamposEmb
	Private aCamposRom
	Private aCamposIte

	ProcRegua(Len(cAlias))
	//TabItemNf("itens-nf") Não está sendo usado

	While !(cAlias)->( EOF() )

		IncProc("Gravando tabela GW1 - Doc. Carga")
		cEmisDc := getContent( cNomeTab , "cgc-rem"     )
		cSerDc  := getContent( cNomeTab , "cd-serie"    )
		cNrDc   := getContent( cNomeTab , "nr-nf"       )
		cCdTpDc := getContent( cNomeTab , "cod-tipo-nf" )

		cCodEstab := getContent( cNomeTab , "cod-estabel")

		dDtEmis := getContent( cNomeTab , "dt-emissao")

		If Empty(cCodEstab)
			cCodEstab := xFilial()
		Endif

		//If dDtEmis >= dDataIni .And. dDtEmis <= dDataFim

		    //	nPos := aScan( aEmitentetr, {|x| x[2] == Alltrim( cEmisDc ) } )
			//If !Empty(nPos) .Or. nPos <> 0
			//	cCgcRemNf := aEmitentetr[nPos][1]
			//EndIf
			cCgcRemNf := verifCdE(Alltrim( cEmisDc ))
			cNrDcNf := cNrDc
			cSerDcRom := cSerDc

			//TabRomDoc("romaneio-docto")

			dbSelectArea("GW1")
			dbSetOrder(1)
			If !dbSeek( PadR(cCodEstab, _FILIAL) + PadR(cCdTpDc,5) + PadR(cEmisDc,_CDEMIT) + PadR(cSerDc,5) + PadR(cNrDc,16) )
				RecLock("GW1",.T.)
					GW1->GW1_FILIAL := cCodEstab
					GW1->GW1_EMISDC := cEmisDc
					GW1->GW1_NRDC   := padNrDc(cNrDc) //Chama a função para ajustar o numero da nota
					GW1->GW1_SERDC  := cSerDc
					GW1->GW1_CDTPDC := cCdTpDc
					GW1->GW1_ORISER := getContent( cNomeTab , "cd-serie-orig"      )
					GW1->GW1_REPRES := getContent( cNomeTab , "cod-repres"         )
					GW1->GW1_ENTBAI := getContent( cNomeTab , "ds-bairro-ent"      )
					GW1->GW1_ENTNRC := getContent( cNomeTab, "nr-cidade-ent" )
					GW1->GW1_ENTEND := getContent( cNomeTab , "ds-ender-ent"       )
					GW1->GW1_DSESP  := getContent( cNomeTab , "ds-especie"	       )
					GW1->GW1_DTCAN  := getContent( cNomeTab , "dt-cancelamento"    )
					GW1->GW1_DTIMPL := getContent( cNomeTab , "dt-criacao"		   )
					GW1->GW1_DTEMIS := dDtEmis
					GW1->GW1_DTPENT := getContent( cNomeTab , "dt-prev-entrega"    )
					GW1->GW1_DTPSAI := getContent( cNomeTab , "dt-prev-saida"      )
					GW1->GW1_DTSAI  := getContent( cNomeTab , "dt-saida"		   )
					GW1->GW1_DTALT  := getContent( cNomeTab , "dt-ult-alt"         )
					GW1->GW1_HRCAN  := getContent( cNomeTab , "hr-cancelamento"    )
					GW1->GW1_HRIMPL := getContent( cNomeTab , "hr-criacao"		   )
					GW1->GW1_HRPSAI := getContent( cNomeTab , "hr-prev-saida"	   )
					GW1->GW1_HRSAI  := getContent( cNomeTab , "hr-saida"           )
					GW1->GW1_HRALT  := getContent( cNomeTab , "hr-ult-alt"		   )
					GW1->GW1_USO	  := getContent( cNomeTab , "id-comercializacao" )
					GW1->GW1_ORIGEM := getContent( cNomeTab , "id-origem"          )
					GW1->GW1_SIT    := getContent( cNomeTab , "id-situacao-emb"    )
					GW1->GW1_TPFRET	:= getContent( cNomeTab , "id-tipo-frete"	   )
					GW1->GW1_ENVEDI	:= getContent( cNomeTab , "log-edi"			   )
					GW1->GW1_USUIMP	:= getContent( cNomeTab , "nm-usuario"		   )
					GW1->GW1_USUALT	:= getContent( cNomeTab , "nm-usuario-alt" 	   )
					GW1->GW1_CARREG	:= getContent( cNomeTab , "nr-bordero"		   )
					GW1->GW1_ENTCEP	:= getContent( cNomeTab , "nr-cep-ent"		   )
					GW1->GW1_ORINR	:= getContent( cNomeTab , "nr-nf-orig"		   )
					GW1->GW1_NRREG	:= getContent( cNomeTab , "nr-regiao" 		   )
					GW1->GW1_QTVOL	:= getContent( cNomeTab , "qt-volumes"		   )
					GW1->GW1_CDREM  := cEmisDc
					GW1->GW1_CDDEST	:= getContent( cNomeTab , "cgc-dest"		   )
			 		GW1->GW1_NRROM  := getContent( cNomeTab , "Nrrom" , .T.        )
			 		GW1->GW1_DTLIB  := getContent( cNomeTab , "dt-criacao"		   )
			 		GW1->GW1_HRLIB  := getContent( cNomeTab , "hr-criacao"		   )
			 		GW1->GW1_ICMSDC := "1"
				MsUnLock("GW1")

	            If GW1->GW1_TPFRETE $ "246"
					cCidTrecho := getContent( cNomeTab , "nr-cidade-redes"   )
					cTranspTre := getContent( cNomeTab , "cgc-transportador" )
				Else
					cCidTrecho := getContent( cNomeTab , "nr-cidade-dest"    )
					cTranspTre := getContent( cNomeTab , "cgc-transportador" )
				Endif

				GravaGwu( GW1->GW1_FILIAL ,;
						  GW1->GW1_EMISDC ,;
						  GW1->GW1_NRDC   ,;
						  GW1->GW1_SERDC  ,;
					      GW1->GW1_CDTPDC ,;
		  				  cCidTrecho      ,;
				          cTranspTre      ,;
						  getContent( cNomeTab , "dt-prev-entrega" ) ,;
						  getContent( cNomeTab , "hr-prev-entrega" ) ,;
						  getContent( cNomeTab , "dt-entrega"      ) ,;
						  getContent( cNomeTab , "hr-entrega"      ) ,;
						  "01")

				cRedesp  := getContent( cNomeTab , "cd-redes"         )
				cTrecho2 := getContent( cNomeTab , "char-1" ,, 43 , 4 )
	//			cTrecho2 := getContent( cNomeTab , "nr-cidade-redes" )
				/*Verificar como tratar a partir do segundo trecho qual será a cidade utilizada para o redespacho*/

				If Empty(cTrecho2)
					cTrecho2 := getContent( cNomeTab , "nr-cidade-dest"    )
				Endif

				If (!Empty(cRedesp) .And. Alltrim(cRedesp) <> "0") .And. (!Empty(cTrecho2) .And. Alltrim(cTrecho2) <> "0")
					GravaGwu( GW1->GW1_FILIAL ,;
							  GW1->GW1_EMISDC ,;
							  GW1->GW1_NRDC   ,;
							  GW1->GW1_SERDC  ,;
						      GW1->GW1_CDTPDC ,;
		  					  cTrecho2        ,;
							  cRedesp 		  ,;
							  getContent( cNomeTab , "dt-prev-entrega") ,;
							  getContent( cNomeTab , "hr-prev-entrega") ,;
							  getContent( cNomeTab , "dt-entrega")      ,;
							  getContent( cNomeTab , "hr-entrega")      ,;
							  "02" ,;
						  	  getContent( cNomeTab , "log-2"           ))
				Endif

				cRedesp  := getContent( cNomeTab , "char-1" ,, 18 , 5 )
				cTrecho3 := getContent( cNomeTab , "char-1" ,, 73 , 4 )
	//			cTrecho3 := getContent( cNomeTab , "char-1" ,, 43 , 4 )

				If Empty(cTrecho3)
					cTrecho3 := getContent( cNomeTab , "nr-cidade-dest"    )
				Endif

			  	If (!Empty(cRedesp) .And. Alltrim(cRedesp) <> "0") .And. (!Empty(cTrecho3) .And. Alltrim(cTrecho3) <> "0")
					GravaGwu( GW1->GW1_FILIAL ,;
							  GW1->GW1_EMISDC ,;
							  GW1->GW1_NRDC   ,;
							  GW1->GW1_SERDC  ,;
						      GW1->GW1_CDTPDC ,;
		  					  cTrecho3        ,;
							  cRedesp		  ,;
							  getContent( cNomeTab , "dt-prev-entrega")  ,;
							  getContent( cNomeTab , "hr-prev-entrega")  ,;
							  getContent( cNomeTab , "dt-entrega")       ,;
							  getContent( cNomeTab , "hr-entrega")       ,;
							  "03" ,;
						  	  getContent( cNomeTab , "log-2"           ))
				Endif

				cRedesp  := getContent( cNomeTab , "char-1" ,, 48 , 5 )
				cTrecho4 := getContent( cNomeTab , "char-2" ,, 26 , 4 )
	//			cTrecho4 := getContent( cNomeTab , "char-1" ,, 73 , 4 )

				If Empty(cTrecho4) .Or. Alltrim(cTrecho4) == "0"
					cTrecho4 := getContent( cNomeTab , "nr-cidade-dest"    )
				Endif

				If (!Empty(cRedesp) .And. Alltrim(cRedesp) <> "0") .And. (!Empty(cTrecho4) .And. Alltrim(cTrecho4) <> "0")
					GravaGwu( GW1->GW1_FILIAL ,;
							  GW1->GW1_EMISDC ,;
							  GW1->GW1_NRDC   ,;
							  GW1->GW1_SERDC  ,;
						      GW1->GW1_CDTPDC ,;
		  					  cTrecho4        ,;
		  					  cRedesp         ,;
							  getContent( cNomeTab , "dt-prev-entrega")  ,;
							  getContent( cNomeTab , "hr-prev-entrega")  ,;
							  getContent( cNomeTab , "dt-entrega")       ,;
							  getContent( cNomeTab , "hr-entrega")       ,;
							  "04" ,;
						  	  getContent( cNomeTab , "log-2"           ))
				Endif

				cRedesp  := getContent( cNomeTab , "char-2" ,, 1  , 5  )
				cTrecho5 := getContent( cNomeTab , "char-2" ,, 56  , 4 )
	//			cTrecho5 := getContent( cNomeTab , "char-2" ,, 26 , 4 )

				If Empty(cTrecho5) .Or. Alltrim(cTrecho5) == "0"
					cTrecho5 := getContent( cNomeTab , "nr-cidade-dest"    )
				Endif

				If (!Empty(cRedesp) .And. Alltrim(cRedesp) <> "0") .And. (!Empty(cTrecho5) .And. Alltrim(cTrecho5) <> "0")
					GravaGwu( GW1->GW1_FILIAL ,;
							  GW1->GW1_EMISDC ,;
							  GW1->GW1_NRDC   ,;
							  GW1->GW1_SERDC  ,;
						      GW1->GW1_CDTPDC ,;
		  					  cTrecho5        ,;
							  cRedesp         ,;
							  getContent( cNomeTab , "dt-prev-entrega")  ,;
							  getContent( cNomeTab , "hr-prev-entrega")  ,;
							  getContent( cNomeTab , "dt-entrega")       ,;
							  getContent( cNomeTab , "hr-entrega")       ,;
							  "05" ,;
						  	  getContent( cNomeTab , "log-2"           ))
				Endif

				cRedesp  := getContent( cNomeTab , "char-2" ,, 31  , 5 )
				cTrecho6 := getContent( cNomeTab , "nr-cidade-dest"    )

				If (!Empty(cRedesp) .And. Alltrim(cRedesp) <> "0") .And. (!Empty(cTrecho6) .And. Alltrim(cTrecho6) <> "0")
					GravaGwu( GW1->GW1_FILIAL ,;
							  GW1->GW1_EMISDC ,;
							  GW1->GW1_NRDC   ,;
							  GW1->GW1_SERDC  ,;
						      GW1->GW1_CDTPDC ,;
							  cTrecho6        ,;
							  cRedesp         ,;
							  getContent( cNomeTab , "dt-prev-entrega")  ,;
							  getContent( cNomeTab , "hr-prev-entrega")  ,;
							  getContent( cNomeTab , "dt-entrega")       ,;
							  getContent( cNomeTab , "hr-entrega")       ,;
							  "06"  ,;
						  	  getContent( cNomeTab , "log-2"           ))
				Endif

				GW1->(dbCloseArea())

				//TabItemCli("itens-cliente-tr")
				//TabNfFisEm("nota-fiscal-embal")

				//GravaGw8( GW1->GW1_FILIAL , GW1->GW1_EMISDC , GW1->GW1_SERDC , GW1->GW1_NRDC , GW1->GW1_CDTPDC )
				//GravaGwb( GW1->GW1_FILIAl , GW1->GW1_EMISDC , GW1->GW1_SERDC , GW1->GW1_NRDC , GW1->GW1_CDTPDC )

				ConvLog:Add( Time() + " - " +  STR0012 ) //"Valores gravados: "
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_FILIAL: " + GW1->GW1_FILIAL )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_EMISDC: " + GW1->GW1_EMISDC )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_NRDC  : " + GW1->GW1_NRDC   )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_SERDC : " + GW1->GW1_SERDC  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_CDTPDC: " + GW1->GW1_CDTPDC )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_ORISER: " + GW1->GW1_ORISER )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_REPRES: " + GW1->GW1_REPRES )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_ENTBAI: " + GW1->GW1_ENTBAI )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_ENTEND: " + GW1->GW1_ENTEND )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_DSESP : " + GW1->GW1_DSESP  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_DTCAN : " + Dtos(GW1->GW1_DTCAN  ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_DTIMPL: " + Dtos(GW1->GW1_DTIMPL ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_DTEMIS: " + Dtos(GW1->GW1_DTEMIS ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_DTPENT: " + Dtos(GW1->GW1_DTPENT ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_DTPSAI: " + Dtos(GW1->GW1_DTPSAI ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_DTSAI : " + Dtos(GW1->GW1_DTSAI  ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_DTALT : " + Dtos(GW1->GW1_DTALT  ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_HRCAN : " + GW1->GW1_HRCAN  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_HRIMPL: " + GW1->GW1_HRIMPL )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_HRSAI : " + GW1->GW1_HRSAI  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_HRALT : " + GW1->GW1_HRALT  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_USO   : " + GW1->GW1_USO	  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_ORIGEM: " + GW1->GW1_ORIGEM )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_SIT   : " + GW1->GW1_SIT	  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_TPFRET: " + GW1->GW1_TPFRET )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_ENVEDI: " + GW1->GW1_ENVEDI )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_USUIMP: " + GW1->GW1_USUIMP )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_USUALT: " + GW1->GW1_USUALT )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_CARREG: " + GW1->GW1_CARREG )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_ENTCEP: " + GW1->GW1_ENTCEP )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_ORINR : " + GW1->GW1_ORINR  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_NRREG : " + GW1->GW1_NRREG  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_QTVOL : " + Alltrim(Str(GW1->GW1_QTVOL  )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_CDREM : " + GW1->GW1_CDREM  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_CDDEST: " + GW1->GW1_CDDEST )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW1_NRROM : " + GW1->GW1_NRROM  )
			Else
				ConvLog:Add( Time() + " - " +  STR0050 + cCdTpDc + STR0051 + cEmisDc + STR0052 + cSerDc + STR0053 + cNrDc )//"CHAVE DUPLICADA: Já existe documento de carga o Código Tipo de Documento: "###" Emissor: "###" Série: "###"Número Documento: "
			Endif

		//Elimina o que foi carregado no array para o registro.
		aRomanDoc := {}
		aItensCli := {}
		aNrFisEmb := {}

		//Conout(Time() + " - Importada Nota: " + GW1->GW1_NRDC)

		(cAlias)->( dbSkip() )
	EndDo

	ConvLog:Save()

	createItens()
	createEmb()

Return Nil

Static Function createItens()

	Local cEmisDC
	Local xAux
	Local nSeq := 0

	ProcRegua(Len(cAlias))
	cAlias := GetNextAlias()

	readDtItem( "itens-cliente-tr", oDBCnx )

	While !(cAlias)->( EOF() )

		cEmisDC := verifEmit(Alltrim( (cAlias)->CGCREM ))
	   	//nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( (cAlias)->CGCREM ) } )
		//IIf(nNovoPos > 0 , cEmisDC := aEmitentetr[nNovoPos][2] , cEmisDC := "")
		IncProc("Gravando tabela GW8 - Itens Doc. Carga")

	 	dbSelectArea("GW1")
	  	dbSetOrder(13)
	  	If dbSeek( Padr( Alltrim(cEmisDc), 14) + Padr(Alltrim((cAlias)->CDSERIE), 5) + PadR(Alltrim(Str((cAlias)->NRNF)), 16 ) )
	   		dbSelectArea("GW8")
	   		dbSetOrder(1)
	   		If !dbSeek( GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC + PadR( Alltrim((cAlias)->CDPRODUTO), 16) )

				If Len(Alltrim(Str((cAlias)->qtunidade))) > 7 .And. !("." $ Alltrim(Str((cAlias)->qtunidade)))
					xAuxQt := SubStr(Alltrim(Str((cAlias)->qtunidade)),2,7)
				Else
					xAuxQt := Alltrim(Str((cAlias)->qtunidade))
				Endif

				If Len(Alltrim(Str((cAlias)->vlitem))) > 7 .And. !("." $ Alltrim(Str((cAlias)->vlitem)))
					xAuxVl := SubStr(Alltrim(Str((cAlias)->vlitem)),2,7)
				Else
					xAuxVl := Alltrim(Str((cAlias)->vlitem))
				Endif

				nPosItem := aScan( aProdCli, { |x| x[2] == Alltrim((cAlias)->cdproduto) } )
				nSeq++

				RecLock("GW8",.T.)
					GW8->GW8_FILIAL := GW1->GW1_FILIAL
					GW8->GW8_EMISDC := GW1->GW1_EMISDC
					GW8->GW8_SERDC  := GW1->GW1_SERDC
					GW8->GW8_NRDC   := GW1->GW1_NRDC
					GW8->GW8_ITEM   := (cAlias)->cdproduto
					GW8->GW8_DSITEM := (cAlias)->dsproduto
			 		GW8->GW8_VOLUME := TratValor("GW8_VOLUME", (cAlias)->qtm3 )
			 		GW8->GW8_PESOR  := (cAlias)->qtpeso
			 		GW8->GW8_PESOC  := (cAlias)->qtpesocub
			 		GW8->GW8_QTDE   := Val(xAuxQt)
					GW8->GW8_VALOR  := TratValor("GW8_VALOR", Val(xAuxVl))
					GW8->GW8_INFO1  := SubStr((cAlias)->char2,1,5)
					GW8->GW8_TRIBP  := SubStr((cAlias)->char2,7,1)
					GW8->GW8_INFO2  := ""
					GW8->GW8_INFO3  := ""
					GW8->GW8_INFO4  := ""
					GW8->GW8_INFO5  := ""
					GW8->GW8_CDTPDC := GW1->GW1_CDTPDC
					GW8->GW8_RATEIO := "1"
					GW8->GW8_SEQ    := StrZero(nSeq,5)
					GW8->GW8_TPITEM := ""
					GW8->GW8_CDCLFR := If(nPosItem > 0 , aProdCli[nPosItem][3] , "")
				MsUnlock("GW8")

				GW1->(dbCloseArea())
				GW8->(dbCloseArea())

				ConvLog:Add( Time() + " - " +  Space(4) + "GW8_FILIAL: " + GW8->GW8_FILIAL )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW8_EMISDC: " + GW8->GW8_EMISDC )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW8_SERDC: " + GW8->GW8_SERDC )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW8_NRDC: " + GW8->GW8_NRDC )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW8_ITEM: " + GW8->GW8_ITEM )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW8_DSITEM: " + GW8->GW8_DSITEM )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW8_VOLUME: " + Str(GW8->GW8_VOLUME) )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW8_PESOR: " + Str(GW8->GW8_PESOR) )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW8_PESOC: " + Str(GW8->GW8_PESOC) )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW8_QTDE: " + Str(GW8->GW8_QTDE) )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW8_VALOR: " + Str(GW8->GW8_VALOR) )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW8_INFO1: " + GW8->GW8_INFO1 )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW8_TRIBP: " + GW8->GW8_TRIBP )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW8_INFO2: " + GW8->GW8_INFO2 )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW8_INFO3: " + GW8->GW8_INFO3 )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW8_INFO4: " + GW8->GW8_INFO4 )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW8_INFO5: " + GW8->GW8_INFO5 )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW8_CDTPDC: " + GW8->GW8_CDTPDC )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW8_RATEIO: " + GW8->GW8_RATEIO )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW8_SEQ: " + GW8->GW8_SEQ )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW8_TPITEM: " + GW8->GW8_TPITEM )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW8_CDCLFR: " + GW8->GW8_CDCLFR )
	   		Else
	   			ConvLog:Add( Time() + " - " +  Space(4) + "Já existe Item cadastrado para a nota." )
	   		EndIf
	  	EndIf
  		(cAlias)->( dbSkip() )
 	EndDo

return Nil

Static Function createEmb()

	Local cEmisDC
	//Local xAux

	ProcRegua(Len(cAlias))
	cAlias := GetNextAlias()

	readDtEmb( "nota-fiscal-embal", oDBCnx )
	//conout(Time() + ' Pos readdtItem ')

	While !(cAlias)->( EOF() )

		IncProc("Gravando tabela GWB - Unitizadores")
		//conout(Time() + ' Inicio while ')

		cEmisDC := verifEmit(Alltrim((cAlias)->CGC_REM ))
		//nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( (cAlias)->CGC_REM ) } )
		//IIf(nNovoPos > 0 , cEmisDC := aEmitentetr[nNovoPos][2] , cEmisDC := "")

	 	dbSelectArea("GW1")
	  	dbSetOrder(13)
	  	If dbSeek( Padr( Alltrim(cEmisDc), 14) + Padr(Alltrim((cAlias)->CD_SERIE), 5) + PadR(Alltrim(Str((cAlias)->NR_NF)), 16 ) )
	   		dbSelectArea("GWB")
	   		dbSetOrder(2)
	   		If !dbSeek( GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC + Padr(Alltrim((cAlias)->COD_EMBAL ), 12))
	    		RecLock("GWB",.T.)
	     			GWB->GWB_FILIAL := GW1->GW1_FILIAL
	     			GWB->GWB_EMISDC := GW1->GW1_EMISDC
	     			GWB->GWB_NRDC   := GW1->GW1_NRDC
	     			GWB->GWB_SERDC  := GW1->GW1_SERDC
	     			GWB->GWB_CDTPDC := GW1->GW1_CDTPDC
	     			GWB->GWB_CDUNIT := (cAlias)->COD_EMBAL
	     			GWB->GWB_QTDE   := (cAlias)->QUANTIDADE
	    		MsUnlock("GWB")

	    		GW1->(dbCloseArea())
	    		GWB->(dbCloseArea())

	    		ConvLog:Add( Time() + " - " +  Space(4) + "GWB_FILIAL: " + GWB->GWB_FILIAL )
	    		ConvLog:Add( Time() + " - " +  Space(4) + "GWB_EMISDC: " + GWB->GWB_EMISDC )
	    		ConvLog:Add( Time() + " - " +  Space(4) + "GWB_NRDC: " + GWB->GWB_NRDC )
	    		ConvLog:Add( Time() + " - " +  Space(4) + "GWB_SERDC: " + GWB->GWB_SERDC )
	    		ConvLog:Add( Time() + " - " +  Space(4) + "GWB_CDTPDC: " + GWB->GWB_CDTPDC )
	    		ConvLog:Add( Time() + " - " +  Space(4) + "GWB_CDUNIT: " + GWB->GWB_CDUNIT )
	    		//ConvLog:Add( Time() + " - " +  Space(4) + "GWB_QTDE: " + GWB->GWB_QTDE )

	    	Else

	    		ConvLog:Add( Time() + " - " +  Space(4) + "Já existe unitizador cadastrado para a nota fiscal." )

	   		EndIf
	  	EndIf
	  	//conout(Time() + ' Fim While ')
  		(cAlias)->( dbSkip() )
 	EndDo

//conout(Time() + ' Fim createItens ')
Return Nil


/*-----------------------------------------------------------------------------
// Grava GWN - Romaneio de Carga
//----------------------------------------------------------------------------*/
Static Function writeRoman( cNomeTab, aCampos )

	Local cNrrom
	Local cFil
	Local cCodTransp
	Local dDtImpl
	Local cMotor
	//Local nNovoPos - Não usado.
	Local cEmisDc

	ProcRegua(Len(cAlias))

	While !(cAlias)->( EOF() )

		IncProc("Gravando tabela GWN - Romaneios")
		cNrrom  := StrZero(getContent( cNomeTab , "nr-romaneio" ),8)
		cFil    := getContent( cNomeTab , "cod-estabel"        )
		dDtImpl := getContent( cNomeTab , "dt-criacao"         )
		cCodTransp := getContent( cNomeTab , "cod-transp" )
		cMotor := getContent( cNomeTab , "ds-motorista-emb"       )

		//If dDtImpl >= dDataIni .And. dDtImpl <= dDataFim
		    If  !Empty(cNrrom) .And. !Empty(cFil)
				dbSelectArea("GWN")
				dbSetOrder(1)
				If !dbSeek( PadR(cFil, TamSX3("GWN_FILIAL")[1]) +  PadR(cNrrom, TamSX3("GWN_NRROM")[1]))
			        RecLock("GWN",.T.)
				        GWN->GWN_FILIAL := cFil
						GWN->GWN_NRROM  := cNrrom
						GWN->GWN_CDCLFR := getContent( cNomeTab , "cd-produto-trc"     )
						GWN->GWN_CDTPVC := getContent( cNomeTab , "cd-tipo-veiculo"    )
						GWN->GWN_CDTPOP := getContent( cNomeTab , "cd-tp-operacao"     )
						GWN->GWN_CDTRP  := getContent( cNomeTab , "cod-transp" 		   )
						//GWN->GWN_OBS    := getContent( cNomeTab , "ds-observacao"      )
						GWN->GWN_DTIMPL := dDtImpl
						GWN->GWN_DTSAI  := getContent( cNomeTab , "dt-saida"           )
						GWN->GWN_HRIMPL := getContent( cNomeTab , "hr-criacao"         )
						GWN->GWN_HRSAI  := getContent( cNomeTab , "hr-saida"           )
						GWN->GWN_CALC   := getContent( cNomeTab , "id-calculado"       )
						GWN->GWN_ORI    := getContent( cNomeTab , "id-origem"          )
						GWN->GWN_SIT    := getContent( cNomeTab , "id-situacao-emb"    )
						GWN->GWN_USUIMP := getContent( cNomeTab , "nm-usuario-criacao" )
						GWN->GWN_DISTAN := getContent( cNomeTab , "nr-km-chegada"      )
						GWN->GWN_PRIOR  := getContent( cNomeTab , "val-prioridade"     )
						GWN->GWN_BLOQPF := getContent( cNomeTab , "log-1"			   )
						GWN->GWN_NRCIDD := ""
						GWN->GWN_AGRUP  := "2"
						GWN->GWN_DTCALC := Stod("  /  /  ")
						GWN->GWN_HRCALC := ""
						GWN->GWN_CEPD   := ""

					MsUnlock("GWN")

						//Verifica se o Romaneio é de transportadora ou autônomo para indicar
						//o motorista correto do Romaneio.

						//se o campo romaneio.cod-transp vir com valor 0 ou vazio do TMS quer dizer que o transportador é autônomo.
						If Alltrim(cCodTransp) == "0" .Or. Empty(cCodTransp)

							RecLock("GWN", .F.)
								GWN->GWN_CDMTR  := getContent( cNomeTab , "cd-motorista"       )
								//O campo existe no TMS mas não há nenhuma informação nele.
								//GWN->GWN_CDMTR2 := getContent( cNomeTab , "cd-motorista-2"     )
								GWN->GWN_PLACAD := getContent( cNomeTab , "ds-placa-1"         )
								GWN->GWN_PLACAT := getContent( cNomeTab , "ds-placa-2"         )
								GWN->GWN_PLACAM := getContent( cNomeTab , "ds-placa-3"         )
							MsUnlock("GWN")
							ConvLog:Add( Time() + " - " +  "Foram gravadas as informações de Motorista e Placa de Autônomo no Romaneio" )
						Else

							DbSelectArea("GUU")
							GUU->(DbSetOrder(3))
							If GUU->(DbSeek(xFilial("GUU" + PadR(Upper(cMotor), 50))))

								RecLock("GWN", .F.)
									GWN->GWN_CDMTR := GUU->GUU_CDMTR
								MsUnlock("GWN")

							EndIf

							RecLock("GWN", .F.)
								GWN->GWN_PLACAD	:= getContent( cNomeTab , "ds-placa-emb" )
							MsUnlock("GWN")
							ConvLog:Add( Time() + " - " +  "Foram gravadas as informações de Motorista e Placa de Transportador no Romaneio" )
						EndIf
						
						dbSelectArea("GW1")
						dbSetOrder(9)
						If dbSeek(GWN->GWN_FILIAL+GWN->GWN_NRROM)
							While GW1->GW1_NRROM == GWN->GWN_NRROM
								dbSelectArea("GWU")
								dbSetOrder(1)
								If dbSeek(GW1->GW1_FILIAL+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC+"01")	
									RecLock("GWU", .F.)
										GWU->GWU_CDTRP := GWN->GWN_CDTRP
									MsUnlock("GWU")
								EndIf
							GW1->( dbSkip() )
							EndDo
						EndIf
						
						GWU->( dbCloseArea() )
						GW1->( dbCloseArea() )
						GWN->( dbCloseArea() )

				   		ConvLog:Add( Time() + " - " +  STR0012 ) //"Valores gravados: "
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_FILIAL : "  + GWN->GWN_FILIAL )
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_FILIAL : "  +	GWN->GWN_FILIAL )
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_NRROM  : "  +	GWN->GWN_NRROM  )
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_CDCLFR : "  +	GWN->GWN_CDCLFR )
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_CDTPVC : "  +	GWN->GWN_CDTPVC )
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_CDTPOP : "  +	GWN->GWN_CDTPOP )
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_CDTRP	 : "  +	GWN->GWN_CDTRP  )
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_OBS	 : "  +	GWN->GWN_OBS    )
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_PLACAD : "  +	GWN->GWN_PLACAD )
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_PLACAT : "  +	GWN->GWN_PLACAT )
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_PLACAM : "  +	GWN->GWN_PLACAM )
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_CDMTR  : "  +	GWN->GWN_CDMTR  )
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_CDMTR2 : "  +	GWN->GWN_CDMTR2 )
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_DTIMPL : "  +	Dtos(GWN->GWN_DTIMPL ))
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_DTSAI	 : "  +	Dtos(GWN->GWN_DTSAI  ))
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_HRIMPL : "  +	GWN->GWN_HRIMPL )
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_HRSAI	 : "  +	GWN->GWN_HRSAI  )
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_CALC	 : "  +	GWN->GWN_CALC   )
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_ORI	 : "  +	GWN->GWN_ORI    )
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_SIT	 : "  +	GWN->GWN_SIT    )
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_USUIMP : "  +	GWN->GWN_USUIMP )
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_DISTAN : "  +	Alltrim(Str(GWN->GWN_DISTAN )))
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_PRIOR	 : "  +	Alltrim(Str(GWN->GWN_PRIOR  )))
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_BLOQPF : "  +	GWN->GWN_BLOQPF )
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_NRCIDD : "  +	GWN->GWN_NRCIDD )
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_AGRUP	 : "  +	GWN->GWN_AGRUP  )
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_DTCALC : "  +	Dtos(GWN->GWN_DTCALC ))
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_HRCALC : "  +	GWN->GWN_HRCALC )
						ConvLog:Add( Time() + " - " +  Space(4) + "GWN_CEPD	 : "  +	GWN->GWN_CEPD   )
				Else
					ConvLog:Add( Time() + " - " +  STR0054 + Alltrim(cNrrom))//"CHAVE DUPLICADA: Já existe Romaneio cadastrado com o número: "
				Endif
			Endif
		//Endif

	    //	nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( (cAlias)->cgcrem ) } )
		//IIf(nNovoPos > 0 , cEmisDC := aEmitentetr[nNovoPos][2] , cEmisDC := "")
		cEmisDC := verifEmit(Alltrim( (cAlias)->CGCREM ))

		dbSelectArea("GW1")
		dbSetOrder(13)
		If dbSeek( Padr( Alltrim(cEmisDc), 14) + Padr(Alltrim((cAlias)->cdserie), 5) + PadR(Alltrim(Str((cAlias)->nrdocto)), 16 ) )
			RecLock("GW1", .F.)
				GW1->GW1_NRROM := cNrrom
			MsUnlock("GW1")
		EndIf

		//Conout(Time() + " - Importado Romaneio: " + GWN->GWN_NRROM)

		GW1->(dbCloseArea())

		(cAlias)->( dbSkip() )
	EndDo

Return

/*-----------------------------------------------------------------------------
// Grava GWO - Ajuste do Romaneio
//----------------------------------------------------------------------------*/
Static Function writeRomAj( cNomeTab, aCampos )

	Local cNrCalc
	Local cDtAjus
	Local cHrAjus

	////conout( Time() + " - " + 'writeRomAj ' + cNomeTab )

	While !(cAlias)->( EOF() )

		cNrCalc := getContent( cNomeTab , "char-1"/*,, 7, 6*/ )
		cDtAjus := getContent( cNomeTab , "dt-ajuste" )
		cHrAjus := getContent( cNomeTab , "hr-ajuste" )

		dbSelectArea("GWO")
		dbSetOrder(1)
		If !dbSeek(xFilial("GWO") +  cNrCalc + Dtos(cDtAjus) + cHrAjus )
	        RecLock("GWO",.T.)
		        GWO->GWO_FILIAL := getContent( cNomeTab , "cod-estabel"       )
				GWO->GWO_NRROM  := getContent( cNomeTab , "nr-romaneio"       )
				GWO->GWO_DTAJUS := cDtAjus
				GWO->GWO_HRAJUS := cHrAjus
				GWO->GWO_USRAJU := getContent( cNomeTab , "user-ajuste"       )
				GWO->GWO_VLFRET := getContent( cNomeTab , "val-frete"         )
				GWO->GWO_VLAJUS := getContent( cNomeTab , "val-ajuste"        )
				GWO->GWO_MOTAJU := getContent( cNomeTab , "des-motivo-ajuste" )
				GWO->GWO_MOTREP := getContent( cNomeTab , "des-motivo-reprov" )
				GWO->GWO_SITAJU := getContent( cNomeTab , "id-situacao"       )
				GWO->GWO_DTAPRP := getContent( cNomeTab , "dt-aprov-reprov"   )
				GWO->GWO_HRAPRP := getContent( cNomeTab , "hr-aprov-reprov"   )
				GWO->GWO_USAPRP := getContent( cNomeTab , "user-aprov-reprov" )
				GWO->GWO_NRCALC := cNrCalc
			MsUnlock("GWO")

			GWO->(dbCloseArea())

	   		ConvLog:Add( Time() + " - " +  STR0012 ) //"Valores gravados: "
			ConvLog:Add( Time() + " - " +  Space(4) + "GWO_FILIAL : "  + GWO->GWO_FILIAL )
			ConvLog:Add( Time() + " - " +  Space(4) + "GWO_NRROM  : "  + GWO->GWO_NRROM  )
			ConvLog:Add( Time() + " - " +  Space(4) + "GWO_DTAJUS : "  + Dtos( GWO->GWO_DTAJUS ))
			ConvLog:Add( Time() + " - " +  Space(4) + "GWO_HRAJUS : "  + GWO->GWO_HRAJUS )
			ConvLog:Add( Time() + " - " +  Space(4) + "GWO_USRAJU : "  + GWO->GWO_USRAJU )
			ConvLog:Add( Time() + " - " +  Space(4) + "GWO_VLFRET : "  + Alltrim( Str( GWO->GWO_VLFRET )))
			ConvLog:Add( Time() + " - " +  Space(4) + "GWO_VLAJUS : "  + Alltrim( Str( GWO->GWO_VLAJUS )))
			ConvLog:Add( Time() + " - " +  Space(4) + "GWO_MOTAJU : "  + GWO->GWO_MOTAJU )
			ConvLog:Add( Time() + " - " +  Space(4) + "GWO_MOTREP : "  + GWO->GWO_MOTREP )
			ConvLog:Add( Time() + " - " +  Space(4) + "GWO_SITAJU : "  + GWO->GWO_SITAJU )
			ConvLog:Add( Time() + " - " +  Space(4) + "GWO_DTAPRP : "  + Dtos( GWO->GWO_DTAPRP ))
			ConvLog:Add( Time() + " - " +  Space(4) + "GWO_HRAPRP : "  + GWO->GWO_HRAPRP )
			ConvLog:Add( Time() + " - " +  Space(4) + "GWO_USAPRP : "  + GWO->GWO_USAPRP )
			ConvLog:Add( Time() + " - " +  Space(4) + "GWO_NRCALC : "  + GWO->GWO_NRCALC )

		Else
			ConvLog:Add( Time() + " - " +  STR0055 + Alltrim(cNrCalc)) //"CHAVE DUPLICADA: Já existe Ajuste para o Romaneio cadastrado com o número: "
		Endif

		(cAlias)->( dbSkip() )
	EndDo

Return

/*-----------------------------------------------------------------------------
// Grava GWF - Pré Cálculo
//----------------------------------------------------------------------------*/
Static Function writePreco( cNomeTab, aCampos )

	Local cFil
	Local cFil2
	Local dDtCria
	Local xAux
	Local cNrPref
	Local cFilPref
	Local nSeq := 0
	Local cTranspR := ""
	Local cNrCalc
	Local cCodEstab
	Local cSerie
	Local cEmisDC
	Local aPreFat := {}

	Private cNrCalcCal
	Private cCodEstabC
	Private cSerieCalc
	Private cCgcNfCalc

	////conout( Time() + " - " + 'writePreco ' + cNomeTab )
	//Private aPreConNf := {}
	Private aPreFatnf := {}
	Private aPreConCa := {}

	ProcRegua(Len(cAlias))

	While !(cAlias)->( EOF() )

		IncProc("Gravando Cálculo de Frete")

		cNrCalc := getContent( cNomeTab , "nr-calculo"  )
		cFil    := getContent( cNomeTab , "cod-estabel" )
		cFil2 := cFil
		dDtCria := getContent( cNomeTab , "dt-criacao"  )
		cCgcNfCalc := getContent( cNomeTab , "cgc-rem"  )
		cNrCalcCal := cNrCalc
		cCodEstabC := getContent( cNomeTab , "cod-estabel",, 1)
		cCodEstab := getContent( cNomeTab , "cod-estabel")
		cSerieCalc := getContent( cNomeTab , "cd-serie")
		cSerie := cSerieCalc

	//	TabPreCon("pre-con-nf")
		TabPreFat("pre-fatura-nf")

	//	If dDtCria >= dDataIni .And. dDtCria <= dDataFim
			If !Empty(cFil) .And. !Empty(cNrCalc)
				dbSelectArea("GWF")
				dbSetOrder(1)
				If !dbSeek( PadR(cFil, TamSX3("GWF_FILIAL")[1]) + StrZero(cNrCalc,8) )
			        RecLock("GWF",.T.)
				        GWF->GWF_FILIAL := cFil //cod-estabel
				   		GWF->GWF_NRCALC := StrZero(cNrCalc,8)
				        //GWF->GWF_EMIRED := getContent( cNomeTab , "cd-redes" 		 )
						GWF->GWF_EMIDES := getContent( cNomeTab , "cgc-dest" 		 )
						GWF->GWF_EMIPAG := getContent( cNomeTab , "cgc-pagador"      )
						GWF->GWF_EMIREM := cCgcNfCalc
						GWF->GWF_BASICM := getContent( cNomeTab , "char-1" ,, 4   ,9 )
						GWF->GWF_BAPICO := getContent( cNomeTab , "char-1" ,, 14  ,9 )
						GWF->GWF_ICMRET := getContent( cNomeTab , "dec-1"            )
						GWF->GWF_BAIENT := getContent( cNomeTab , "ds-bairro-ent"	 )
						GWF->GWF_ENDENT := getContent( cNomeTab , "ds-ender-ent"	 )
						//GWF->GWF_OBS    := getContent( cNomeTab , "ds-observacoes"   )
						GWF->GWF_DTCRIA := dDtCria
						GWF->GWF_DTPREN := getContent( cNomeTab , "dt-prev-entrega"  )
						GWF->GWF_HRCRIA := getContent( cNomeTab , "hr-criacao"       )
						GWF->GWF_HRPREN := getContent( cNomeTab , "hr-prev-entrega"  )
						//Campo que grava se o cálculo é normal ou frete combinado.
						GWF->GWF_ORIGEM := getContent( cNomeTab , "id-origem"        )
						//-----------------------------------------------------------//
						GWF->GWF_TPCALC := getContent( cNomeTab , "id-tipo"          )
						GWF->GWF_TPFRET := getContent( cNomeTab , "id-tipo-frete")
						GWF->GWF_FINCAL := getContent( cNomeTab , "id-tp-docto")
				  		GWF->GWF_TPTRIB := getContent( cNomeTab , "id-tributacao")
						GWF->GWF_IDFRVI := getContent( cNomeTab , "log-2")
						GWF->GWF_USUCRI := getContent( cNomeTab , "nm-usuario")
						GWF->GWF_CARREG := getContent( cNomeTab , "nr-bordero")
						GWF->GWF_CIDORI := getContent( cNomeTab , "nr-cidade-coleta")
						GWF->GWF_CIDDES := getContent( cNomeTab , "nr-cidade-calculo")
						GWF->GWF_CIDENT := getContent( cNomeTab , "nr-cidade-ent")
						GWF->GWF_NRROM  := getContent( cNomeTab , "nr-embarque" )
						GWF->GWF_PCREIC := getContent( cNomeTab , "pc-red-icms")
						GWF->GWF_VLAJUS := getContent( cNomeTab , "vl-ajuste")
						GWF->GWF_VLCOFI := getContent( cNomeTab , "vl-cofins")
						GWF->GWF_VLICMS := getContent( cNomeTab , "vl-icms")
						GWF->GWF_VLISS  := getContent( cNomeTab , "vl-iss")
						GWF->GWF_VLPIS  := getContent( cNomeTab , "vl-pis")

						nPos2 := aScan( aCampos, {|x| x[1] == "cod-estabel"} )

						If nPos2 > 0
							cFil := (cAlias)->&( aCampos[nPos2,2] )
						Else
							cFil := ""
						Endif

						If !Empty(GWF->GWF_VLCOFI)
							GWF->GWF_CRDPC := "1"
						Else
							GWF->GWF_CRDPC := "2"
						EndIf

						aPreFat := PreFatCalc( cFil , cNrCalc)

					   //	cNrPref  := PreFatCalc( cFil , cNrCalc , 4 )
		    		   //	cFilPref := PreFatCalc( cFil , cNrCalc , 5 )

						If !Empty(aPreFat)
							GWF->GWF_NRPREF := StrZero(Val(aPreFat[1]),8)
							GWF->GWF_FILPRE := aPreFat[2]
						Endif

						//IIf("Agrupamento" $ getContent( cNomeTab , "ds-observacoes" ) , GWF->GWF_AGRUP := "1" , GWF->GWF_AGRUP  := "2" )

						If GWF->GWF_VLICMS > 0
							GWF->GWF_IMPOST := "1"
						Else
							GWF->GWF_IMPOST := "2"
						Endif
						If GWF->GWF_IMPOST == "2"
							GWF->GWF_BASISS := getContent( cNomeTab , "char-1" ,, 4  ,13 )
							//GWF->GWF_PCISS  := GWF->GWF_VLISS / GWF->GWF_BASISS
						Endif

						//Se o valor de ISS for maior do que zero, o percentual se refere ao valor de ISS, e não ao de ICMS.
						//No TMS o campo pc-icms pode armazenar o percentual de ICMS ou de ISS.
						If GWF->GWF_VLISS > 0
							GWF->GWF_PCISS := getContent( cNomeTab , "pc-icms")
						Else
							GWF->GWF_PCICMS := getContent( cNomeTab , "pc-icms")
						EndIf

						GWF->GWF_NRCONT := ""

						If GWF->GWF_IMPOST == "1"
							GWF->GWF_CRDICM := "1"
						Else
							GWF->GWF_CRDICM := "2"
						EndIf

						If !Empty(GWF->GWF_VLISS) .Or. !Empty(GWF->GWF_VLICMS)
							GWF->GWF_ADICIS := "1"
						Else
							GWF->GWF_ADICIS := "2"
						EndIf

					MsUnlock("GWF")

					//Cria o array para o calculo que está sendo gravado.
				   //	TabNftr("nota-fiscal-tr")
					TabPreCalc("pre-con-calc")

					GravaGWG( cCodEstab , cNrCalc , cSerie )
					//GravaGWH( cCodEstab , cNrCalc )

					nVlSuframa := getContent( cNomeTab , "vl-suframa"         )
					nVlItr     := getContent( cNomeTab , "vl-itr"             )
					nVlDespach := getContent( cNomeTab , "vl-despacho"        )
					nVlConheci := getContent( cNomeTab , "vl-tx-conhecimento" )
					nVlTxColet := getContent( cNomeTab , "vl-tx-coleta"       )
					nVlAdeme   := getContent( cNomeTab , "vl-ademe"           )
					nVlPedagio := getContent( cNomeTab , "vl-pedagio"         )
					nVlTxEntre := getContent( cNomeTab , "vl-tx-entrega"      )
					nVlFrtUnCb := getContent( cNomeTab , "vl-frete-unid-comb" )
					nVlOutComb := getContent( cNomeTab , "vl-outros-comb"     )
					nVlOutros  := getContent( cNomeTab , "vl-outros"          )

					/*O terceiro parametro indica qual a posição do array deve ser retornada*/
					//nTcPernoi  := ReturnVl( cNrCalc , cSerie , 16 )
					nVlVeicul  := ReturnVl( cNrCalc , cSerie , 16 )
					nFretUnid  := ReturnVl( cNrCalc , cSerie , 17 )
					nPcValor   := ReturnVl( cNrCalc , cSerie , 18 )

					If nVlSuframa > 0
						GravaGWI(cCodEstab , cNrCalc , cSerie , nVlSuframa , cCompTxSf  )
					Endif
					If nVlItr     > 0
						GravaGWI(cCodEstab , cNrCalc , cSerie , nVlItr     , cCompTxItr )
					Endif
					If nVlDespach > 0
						GravaGWI(cCodEstab , cNrCalc , cSerie , nVlDespach , cCompTxDe   )
					Endif
					If nVlConheci > 0
						GravaGWI(cCodEstab , cNrCalc , cSerie , nVlConheci , cCompTxCrtc )
					Endif
					If nVlTxColet > 0
						GravaGWI(cCodEstab , cNrCalc , cSerie , nVlTxColet , cCompTxCol  )
					Endif
					If nVlAdeme   > 0
						GravaGWI(cCodEstab , cNrCalc , cSerie , nVlAdeme   , cCompGris   )
					Endif
					If nVlPedagio > 0
						GravaGWI(cCodEstab , cNrCalc , cSerie , nVlPedagio , cCompPeda   )
					Endif
					If nVlTxEntre > 0
						GravaGWI(cCodEstab , cNrCalc , cSerie , nVlTxEntre , cCompTxEnt  )
					Endif
					If nVlOutros  > 0 .Or. nVlOutComb > 0
						If nVlOutros > 0
							xAux := nVlOutros
						ElseIf nVlOutComb > 0
							xAux := nVlOutComb
						Endif

						If nVlOutros  > 0 .And. nVlOutComb > 0
							xAux := nVlOutros + nVlOutComb
						Endif

						GravaGWI(cCodEstab , cNrCalc , cSerie , xAux , cCompOutro  )
					Endif
					If nVlFrtUnCb > 0
						GravaGWI(cCodEstab , cNrCalc , cSerie , nVlFrtUnCb , cCompTxEnt  )
					Endif
					If /*nTcPernoi  > 0 .Or.*/ nVlVeicul > 0
						/*If nTcPernoi > 0
							xAux := nTcPernoi
						ElseIf nVlVeicul > 0
							xAux := nVlVeicul
						Endif

						If nTcPernoi  > 0 .And. nVlVeicul > 0
							xAux := nTcPernoi + nVlVeicul
						Endif */

						GravaGWI(cCodEstab , cNrCalc , cSerie , nVlVeicul , cCompVlVei     )
					Endif
					If nFretUnid > 0
						GravaGWI(cCodEstab , cNrCalc , cSerie , nFretUnid , cCompFrUn  )
					Endif
					If nPcValor > 0
						GravaGWI(cCodEstab , cNrCalc , cSerie , nPcValor , cCompPcVl   )
					Endif

					GWF->(dbCloseArea())

			   		ConvLog:Add( Time() + " - " +  STR0012 ) //"Valores gravados: "
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_FILIAL : "  + GWF->GWF_FILIAL )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_NRCALC : "  + GWF->GWF_NRCALC )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_EMIRED : "  + GWF->GWF_EMIRED )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_EMIDES : "  + GWF->GWF_EMIDES )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_EMIPAG : "  + GWF->GWF_EMIPAG )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_EMIREM : "  + GWF->GWF_EMIREM )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_BASICM : "  + Alltrim(Str(GWF->GWF_BASICM )))
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_BAPICO : "  + Alltrim(Str(GWF->GWF_BAPICO )))
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_ICMRET : "  + Alltrim(Str(GWF->GWF_ICMRET )))
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_BAIENT : "  + GWF->GWF_BAIENT )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_ENDENT : "  + GWF->GWF_ENDENT )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_OBS    : "  + GWF->GWF_OBS    )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_DTCRIA : "  + Dtos(GWF->GWF_DTCRIA ))
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_DTPREN : "  + Dtos(GWF->GWF_DTPREN ))
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_HRCRIA : "  + GWF->GWF_HRCRIA )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_HRPREN : "  + GWF->GWF_HRPREN )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_ORIGEM : "  + GWF->GWF_ORIGEM )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_TPCALC : "  + GWF->GWF_TPCALC )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_TPFRET : "  + GWF->GWF_TPFRET )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_FINCAL : "  + GWF->GWF_FINCAL )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_TPTRIB : "  + GWF->GWF_TPTRIB )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_IDFRVI : "  + GWF->GWF_IDFRVI )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_USUCRI : "  + GWF->GWF_USUCRI )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_CARREG : "  + GWF->GWF_CARREG )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_CIDDES : "  + GWF->GWF_CIDDES )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_CIDORI : "  + GWF->GWF_CIDORI )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_CIDENT : "  + GWF->GWF_CIDENT )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_NRROM  : "  + GWF->GWF_NRROM  )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_PCICMS : "  + Alltrim(Str(GWF->GWF_PCICMS )))
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_PCREIC : "  + Alltrim(Str(GWF->GWF_PCREIC )))
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_VLAJUS : "  + Alltrim(Str(GWF->GWF_VLAJUS )))
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_VLCOFI : "  + Alltrim(Str(GWF->GWF_VLCOFI )))
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_VLICMS : "  + Alltrim(Str(GWF->GWF_VLICMS )))
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_VLISS  : "  + Alltrim(Str(GWF->GWF_VLISS  )))
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_VLPIS  : "  + Alltrim(Str(GWF->GWF_VLPIS  )))
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_FILPRE : "  + GWF->GWF_FILPRE )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_NRPREF : "  + GWF->GWF_NRPREF )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_AGRUP  : "  + GWF->GWF_AGRUP  )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_TRANSP : "  + GWF->GWF_TRANSP )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_SEQTRE : "  + GWF->GWF_SEQTRE )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_IMPOST : "  + GWF->GWF_IMPOST )
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_BASISS : "  + Alltrim(Str(GWF->GWF_BASISS )))
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_PCISS  : "  + Alltrim(Str(GWF->GWF_PCISS  )))
					ConvLog:Add( Time() + " - " +  Space(4) + "GWF_NRCONT : "  + GWF->GWF_NRCONT )
				Else
					ConvLog:Add( Time() + " - " +  STR0056 + Alltrim(cNrCalc)) //"CHAVE DUPLICADA: Já existe Cálculo de frete informado com o número: "
				Endif
			Endif
		//Endif
		// Vincula as Notas Fiscais nos cálculos
		dbSelectArea("GWF")
		dbSetOrder(1)
		If dbSeek(PadR(cFil2, TamSX3("GWF_FILIAL")[1]) + StrZero(cNrCalc,8) )

			//nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( (cAlias)->CGCREM ) } )
			//IIf(nNovoPos > 0 , cEmisDC := aEmitentetr[nNovoPos][2] , cEmisDC := "")
			cEmisDC := verifEmit(Alltrim( (cAlias)->CGCREM ))

		 	dbSelectArea("GW1")
		  	dbSetOrder(13)
		  	If dbSeek( PadR(Alltrim(cEmisDc), 14) + PadR(Alltrim((cAlias)->cdserienf), 5) + PadR(Alltrim(Str((cAlias)->NRNF)), 16 ))

				dbSelectArea("GWH")
				dbSetOrder(1)
				If !dbSeek(xFilial("GWH") + StrZero(cNrCalc,8) + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC)
					RecLock("GWH",.T.)
						GWH->GWH_FILIAL := xFilial("GWH")
						GWH->GWH_SERDC  := GW1->GW1_SERDC
						GWH->GWH_EMISDC := GW1->GW1_EMISDC
						GWH->GWH_NRCALC := StrZero(cNrCalc,8)
						GWH->GWH_NRDC   := GW1->GW1_NRDC
						GWH->GWH_CDTPDC := GW1->GW1_CDTPDC
					MsUnLock("GWH")
				Endif

	   			// Se o tipo do cálculo for Normal, atribui a data de criação do cálculo para o romaneio
				If GWF->GWF_TPCALC = "1"
					dbSelectArea("GWH")
					dbSetOrder(1)
					If dbSeek(xFilial("GWH") + StrZero(cNrCalc, 8) )
						dbSelectArea("GW1")
						dbSetOrder(1)
						If dbSeek(xFilial("GW1") + GWH->GWH_CDTPDC + GWH->GWH_EMISDC + GWH->GWH_SERDC + GWH->GWH_NRDC)
							dbSelectArea("GWN")
							dbSetOrder(1)
							If dbSeek(xFilial("GWN") + GW1->GW1_NRROM)
								RecLock("GWN",.F.)
								   GWN->GWN_DTCALC := GWF->GWF_DTCRIA
								   GWN->GWN_HRCALC := GWF->GWF_HRCRIA
								MsUnLock("GWN")
							Endif
						Endif
					EndIf
				EndIf

				//Busca do transportador caso seja frete combinado.
				//Atualmente é buscado da tabela de frete, mas como no frete combinado não
				//há tabela de frete, será feita a busca pelo transportador do trecho.
				If GWF->GWF_ORIGEM == "2"
					dbSelectArea("GWH")
					dbSetOrder(1)
					If dbSeek(xFilial("GWH") + GWF->GWF_NRCALC)
						dbSelectArea("GW1")
						dbSetOrder(1)
						If dbSeek(xFilial("GW1") + GWH->GWH_CDTPDC + GWH->GWH_EMISDC + GWH->GWH_SERDC + GWH->GWH_NRDC )
							dbSelectArea("GWU")
							dbSetOrder(1)
							If dbSeek(xFilial("GWU") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC )
								While !GWU->(EOF())
							 		If GWU->GWU_NRCIDD == GWF->GWF_CIDDES
							        	RecLock("GWF", .F.)
							        		GWF->GWF_TRANSP := GWU->GWU_CDTRP
							        	MsUnlock("GWF")
							        EndIf
								    GWU->(dbSkip())
							    EndDo
							EndIf
						EndIf
					EndIf
				Else
					RecLock("GWF", .F.)
						GWF->GWF_TRANSP := PreConCalc( cNrCalc )
					MsUnlock("GWF")
				EndIf
		    EndIf
		EndIf

		dbSelectArea("GWU")
		dbSetOrder(1)
		dbSeek(xFilial("GWU") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC )
		While !Eof() .And. xFilial("GWU") == GWU->GWU_FILIAL .And. GWU->GWU_CDTPDC == GW1->GW1_CDTPDC .And. GWU->GWU_EMISDC == GW1->GW1_EMISDC .And. GW1->GW1_SERDC == GWU->GWU_SERDC .And. GWU->GWU_NRDC == GW1->GW1_NRDC
			If GWF->GWF_TRANSP == GWU->GWU_CDTRP
				RecLock("GWF",.F.)
					GWF->GWF_SEQTRE := GWU->GWU_SEQ
				MsUnLock("GWF")
			Endif
			dbSelectArea("GWU")
			dbSkip()
		EndDo

		//Preenchimento do campo Redesp. (GWF_EMIRED)
		If GWF->GWF_TPCALC == "1"
			DbSelectArea("GWH")
			DbSetOrder(1)
			DbSeek(xFilial("GWH") + GWF->GWF_NRCALC)
				DbSelectArea("GW1")
				DbSetOrder(1)
				If DbSeek( xFilial("GW1") + GWH->GWH_CDTPDC + GWH->GWH_EMISDC + GWH->GWH_SERDC + GWH->GWH_NRDC )
					DbSelectArea("GWU")
					DbSetOrder(1)
					DbSeek(xFilial("GWU") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC + "02" )

							cTranspR := GWU->GWU_CDTRP

							RecLock("GWF", .F.)
								GWF->GWF_EMIRED := cTranspR
							MsUnlock("GWF")
					EndIf
				ElseIf GWF->GWF_TPCALC == "6"

					DbSelectArea("GU3")
					DbSetOrder(1)
					If DbSeek(xFilial("GU3") + GWF->GWF_EMIDES)
						If GU3->GU3_TRANSP == "1"
							RecLock("GWF", .F.)
								GWF->GWF_EMIRED := GWF->GWF_EMIDES
							MsUnlock("GWF")
						EndIf
					EndIf

							/*DbSelectArea("GWH")
							DbSetOrder(1)
							DbSeek(xFilial("GWH") + GWF->GWF_NRCALC)
								DbSelectArea("GW1")
								DbSetOrder(1)
								If DbSeek( xFilial("GW1") + GWH->GWH_CDTPDC + GWH->GWH_EMISDC + GWH->GWH_SERDC + GWH->GWH_NRDC )
									DbSelectArea("GWU")
									DbSetOrder(4)
									If DbSeek( xFilial("GWU") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC )
										While GWU->( !EOF())
											If (GWU->GWU_CDTRP == GWF_TRANSP) .And. (GWU->GWU_NRCIDD == GWF->GWF_CIDDES)

											 	nSeq := GWU_SEQ + 1

									        EndIf

									  		GWU-> ( DbSkip() )
									  	EndDo
									EndIf
								EndIf

								DbSelectArea("GWU")
								DbSetOrder(4)
								DbSeek( xFilial("GWU") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC + cValToChar(nSeq) )

								cTranspR := GWU->GWU_CDTRP

								RecLock("GWF", .F.)
									GWF->GWF_EMIRED := cTranspR
								MsUnlock("GWF")
								*/

			EndIf


		GFERatCal(.F., GWF->GWF_NRCALC)
		DelMovCt(GWF->GWF_NRCALC)

		//Conout(Time() + " - Importado Cálculo: " + GWF->GWF_NRCALC)

		//	aPreConNf := {}
		aPreFatnf := {}
		aPreConCa := {}
		(cAlias)->( dbSkip() )
	EndDo

Return

Static Function DelMovCt(cNrCalc)

	dbSelectArea("GWA")
	dbSetOrder(1)
	If dbSeek(xFilial("GWA")+Space(TamSX3("GWA_TPDOC")[1])+Space(TamSX3("GWA_CDESP")[1])+Space(TamSX3("GWA_CDEMIT")[1]);
	+Space(TamSX3("GWA_SERIE")[1])+cNrCalc)

		While !Eof() .AND.;
			GWA->GWA_FILIAL       == xFilial("GWA") .AND.;
			GWA->GWA_TPDOC        == Space(TamSX3("GWA_TPDOC")) .AND.;
			GWA->GWA_CDESP        == Space(TamSX3("GWA_CDESP"))   .AND.;
			GWA->GWA_CDEMIT       == Space(TamSX3("GWA_CDEMIT"))  .AND.;
			GWA->GWA_SERIE        == Space(TamSX3("GWA_SERIE"))   .AND.;
			GWA->GWA_NRDOC        == cNrCalc

			// Não elimina movimentos contabeis pendentes (2) ou atualizados (4) no ERP
			If GWA->GWA_SITCTB $ "2,4"
				Loop
			EndIf

			RecLock("GWA",.F.)
				dbDelete()
			MsUnLock()

			iCont++

			GWA->( dbSkip() )
		EndDo

		ConvLog:Add( Time() + " - " + Space(6) + STR0142 + cValToChar(iCont) + STR0143) //"Foram eliminados " ### " movimentos."
	EndIf

	GWA->(dbCloseArea())

Return

Static Function ReturnVl( cNrCalc , cSerie , cNumCampo )

	Local nPos
	Local nValor
	Local nPos2

	nPos2 := aScan( aCampos, {|x| x[1] == "cod-estabel"} )
	If nPos2 > 0
		cFil := (cAlias)->&( aCampos[nPos2,2] )
	Else
		cFil := ""
	Endif

	nPos := aScan( aPreConCa , {|x| x[14] == Alltrim(cFil) .And.  x[1] == Alltrim(Str(cNrCalc)) .And. x[15] == Alltrim(cSerie)})

	If nPos > 0
		nValor := aPreConCa[nPos][cNumCampo]
	Else
		nValor := 0
	Endif

Return nValor

/*-----------------------------------------------------------------------------
// Grava GW3 - Documento de Frete
//----------------------------------------------------------------------------*/
Static Function writeDocFr( cNomeTab, aCampos )

	Local cCdEsp
	Local cEmisDf
	Local cSerDf
	Local cNrDf
	Local dDtEmis
	Local cFil
	Local cCredPC
	//Local nPos - Não usado.
	Local cEmisDC
	//Busca o valor diretamente nos parametros do TMS para gravar nos campos.
	//Local cParamDt :=  getContent( "param-contab-emb" , "char-2" )
	//Local cParamCod := getContent( "param-contab-emb" , "cod-item" )
	Private cIdTipoDf
	Private cCnpjEmitD
	Private cSerieDf
	Private cNrDocDf
	Private dDtEmisDf

	Private aFatDocFrt := {}
	Private aDocFrtNf  := {}

	ProcRegua(Len(cAlias))

	While !(cAlias)->( EOF() )

		IncProc("Gravando GW3 - Doc. Frete")

		cEmisDf := getContent( cNomeTab , "cnpj-emit"    	 )
		cCdEsp  := getContent( cNomeTab , "id-tp-docto"  	 )
		cSerDf  := getContent( cNomeTab , "serie"        	 )
		cNrDf   := getContent( cNomeTab , "nr-documento"     )
		dDtEmis := getContent( cNomeTab , "dt-emissao-docto" )
		cFil    := getContent( cNomeTab , "cod-estabel"      )
		cIdTipoDf  := cCdEsp
	 	//	nPos := aScan( aEmitentetr, {|x| x[2] == Alltrim( cEmisDf ) } )
	 	//	If !Empty(nPos) .Or. nPos <> 0
	 	//		cCnpjEmitD := aEmitentetr[nPos][1]
	 	//	EndIf
		cSerieDf   := cSerDf
		cNrDocDf   := cNrDf
		dDtEmisDf  := dDtEmis
		//	TabFatDocFr( "fatura-docto-frete" )
		//	TabDocFrtNf( "docto-frete-nf"     )

		dbSelectArea( "GW3" )
		dbSetOrder(10)
		If !dbSeek(cFil + PadR(cEmisDf,_CDEMIT) + PadR(cSerDf,5) + PadR(cNrDf,16) )
			RecLock( "GW3", .T. )
				GW3->GW3_FILIAL := cFil
				GW3->GW3_EMISDF := cEmisDf
				GW3->GW3_SERDF  := cSerDf
				GW3->GW3_NRDF   := cNrDf
				GW3->GW3_DTEMIS := dDtEmis
				GW3->GW3_CDESP  := IIf(cCdEsp == 1, cDocFrIcms , cDocFrIss)
				GW3->GW3_CFOP   := getContent( cNomeTab , "cd-nat-oper"          )
				GW3->GW3_CDCONS := getContent( cNomeTab , "cnpj-cons"            )
				GW3->GW3_CDDEST := getContent( cNomeTab , "cnpj-dest"            )
				GW3->GW3_CDREM  := getContent( cNomeTab , "cnpj-rem"             )
				GW3->GW3_MOTBLQ := getContent( cNomeTab , "ds-bloqueio"          )
				GW3->GW3_MOTAPR := getContent( cNomeTab , "ds-liberacao"         )
				//GW3->GW3_OBS    := getContent( cNomeTab , "ds-observacao"        )
				GW3->GW3_DTBLQ  := getContent( cNomeTab , "dt-bloqueio"          )
				GW3->GW3_DTENT  := getContent( cNomeTab , "dt-criacao"           )
				GW3->GW3_DTFIS  := getContent( cNomeTab , "dt-integr-of"         )
				GW3->GW3_DTAPR  := getContent( cNomeTab , "dt-liberacao"         )
				GW3->GW3_SITFIS := getContent( cNomeTab , "id-integr-of"         )
				GW3->GW3_PDGFRT := getContent( cNomeTab , "id-pedagio-frete"     )
				GW3->GW3_ICMPDG := getContent( cNomeTab , "id-pedagio-icms"      )
				GW3->GW3_SIT    := getContent( cNomeTab , "id-situacao-docto"    )
				GW3->GW3_TPDF   := getContent( cNomeTab , "id-tipo"              )
				GW3->GW3_USUBLQ := getContent( cNomeTab , "nm-usuario-bloqueio"  )
				GW3->GW3_USUIMP := getContent( cNomeTab , "nm-usuario-criacao"   )
				GW3->GW3_USUAPR := getContent( cNomeTab , "nm-usuario-liberacao" )
				GW3->GW3_PESOC  := getContent( cNomeTab , "peso-total-cubado-nf" )
				GW3->GW3_PESOR  := getContent( cNomeTab , "peso-total-real-nf"   )
				GW3->GW3_VOLUM  := getContent( cNomeTab , "qt-m3-total-nf"       )
				GW3->GW3_QTDCS  := getContent( cNomeTab , "qt-nf-transp"         )
				GW3->GW3_QTVOL  := getContent( cNomeTab , "qt-total-nf"          )
				GW3->GW3_VLDF   := getContent( cNomeTab , "vl-conhecimento"      )
				GW3->GW3_FRPESO := getContent( cNomeTab , "vl-frete-unidade"     )
				GW3->GW3_FRVAL  := getContent( cNomeTab , "vl-frete-valor"       )
				GW3->GW3_PEDAG  := getContent( cNomeTab , "vl-pedagio"           )
				GW3->GW3_TAXAS  := getContent( cNomeTab , "vl-taxas-frete"       )
				GW3->GW3_VLCARG := getContent( cNomeTab , "vl-total-nf"          )
				GW3->GW3_ORISER := getContent( cNomeTab , "char-1" ,, 32  , 4    )
				GW3->GW3_ORINR  := getContent( cNomeTab , "char-1" ,, 37  , 15   )
				IIf(!Empty(getContent( cNomeTab , "char-1" ,, 53  , 10 ) ) , GW3->GW3_ORIDTE := STOD(getContent( cNomeTab , "char-1" ,, 53  , 9 ) ) , GW3->GW3_ORIDTE := STOD("  /  /  "))
				GW3->GW3_BASPIS := Val(getContent( cNomeTab , "char-2" ,, 11  , 14   ))
				GW3->GW3_VLPIS  := Val(getContent( cNomeTab , "char-2" ,, 25  , 14   ))
				GW3->GW3_BASCOF := Val(getContent( cNomeTab , "char-2" ,, 36  , 14   ))
				GW3->GW3_VLCOF  := Val(getContent( cNomeTab , "char-2" ,, 53  , 14   ))
				GW3->GW3_CTE    := getContent( cNomeTab , "char-2" ,, 123 , 166  )
		  		GW3->GW3_SITREC := getContent( cNomeTab , "log-1"				 )
				GW3->GW3_PDGPIS := getContent( cNomeTab , "int-1"				 )
				GW3->GW3_PCRET  := getContent( cNomeTab , "dec-1"               )
				GW3->GW3_IMPRET := getContent( cNomeTab , "dec-2"				 )

				//Atribui os valores de ICMS ou ISS no Documento de Frete.
				//No TMS haviam campos separados para ICMS ou ISS, já no GFE
				//devemos verificar o Código da Especie para buscar os valores.
				If GW3->GW3_CDESP == "ICMS "
					GW3->GW3_TRBIMP := getContent( cNomeTab , "id-trib-icms"         )
					GW3->GW3_PCIMP  := getContent( cNomeTab , "aliquota-icms"        )
					GW3->GW3_VLIMP  := getContent( cNomeTab , "vl-icms"              )
					GW3->GW3_BASIMP := getContent( cNomeTab , "vl-base-calc-icms"    )
				ElseIf GW3->GW3_CDESP == "ISS  "
					GW3->GW3_TRBIMP := getContent( cNomeTab , "id-trib-iss"         )
					GW3->GW3_PCIMP  := getContent( cNomeTab , "aliquota-iss"        )
					GW3->GW3_VLIMP  := getContent( cNomeTab , "vl-iss"              )
					GW3->GW3_BASIMP := getContent( cNomeTab , "vl-base-calc-iss"    )
				EndIf

				//Campo virtual do GFE, não pode ser importado.
				//GW3->GW3_ACINT := getContent ( cNomeTab, "GW3_ACINT" )

				//DadosFatura( GW3->GW3_FILIAL , cCdEsp , cEmisDf , cSerDf , cNrDf , Dtos(dDtEmis), cCnpjEmitD )

				//Removido pois as informações da GW4 já são trazidas no select da tabela Docto-frete do TMS.
			   //GravaGW4( GW3->GW3_FILIAL , cCdEsp , cEmisDf , cSerDf , cNrDf , Dtos(dDtEmis) )

				GW3->GW3_DTREC  := Stod("  /  /  ")

			MsUnlock("GW3")


			RecLock("GW3", .F.)
				//Grava os campos de Credito pis/cofins e Natureza Sped
				If GW3->GW3_TRBIMP == "1" .Or. GW3->GW3_TRBIMP == "3" .Or. GW3->GW3_TRBIMP == "4"
					GW3->GW3_CRDICM := "1"
				Else
			   		GW3->GW3_CRDICM := "2"
				EndIf

				If !EMPTY(GW3->GW3_BASPIS)
			 		GW3->GW3_CRDPC := "1"
				Else
					cCredPC := GetNewPar("MV_GFEPC", "1")

					If Empty(cCredPC)
						cCredPC := "1"
					EndIf

		 			If cCredPC == "1" .And. (!Posicione("GU3", 1, xFilial("GU3") + GW3->GW3_CDREM, "GU3->GU3_EMFIL") == "1" .Or. ;
				 	   !Posicione("GU3", 1, xFilial("GU3") + GW3->GW3_CDDEST, "GU3->GU3_EMFIL") == "1")
				 		GW3->GW3_CRDPC = "1"
				 	Else
				 		GW3->GW3_CRDPC = "2"
				 	EndIf
				EndIf

			MsUnlock("GW3")

			ConvLog:Add( Time() + " - " +  STR0012 ) //"Valores gravados: "
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_FILIAL : " + GW3->GW3_FILIAL )
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_EMISDF : " + GW3->GW3_EMISDF )
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_SERDF  : " + GW3->GW3_SERDF  )
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_NRDF   : " + GW3->GW3_NRDF   )
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_DTEMIS : " + Dtos(GW3->GW3_DTEMIS ))
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_CDESP  : " + GW3->GW3_CDESP  )
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_PCIMP  : " + Alltrim(Str(GW3->GW3_PCIMP  )))
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_CFOP   : " + GW3->GW3_CFOP   )
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_CDCONS : " + GW3->GW3_CDCONS )
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_CDDEST : " + GW3->GW3_CDDEST )
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_CDREM  : " + GW3->GW3_CDREM  )
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_MOTBLQ : " + GW3->GW3_MOTBLQ )
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_MOTAPR : " + GW3->GW3_MOTAPR )
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_OBS    : " + GW3->GW3_OBS    )
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_DTBLQ  : " + Dtos(GW3->GW3_DTBLQ  ))
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_DTENT  : " + Dtos(GW3->GW3_DTENT  ))
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_DTFIS  : " + Dtos(GW3->GW3_DTFIS  ))
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_DTAPR  : " + Dtos(GW3->GW3_DTAPR  ))
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_SITFIS : " + GW3->GW3_SITFIS )
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_PDGFRT : " + GW3->GW3_PDGFRT )
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_ICMPDG : " + GW3->GW3_ICMPDG )
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_SIT    : " + GW3->GW3_SIT    )
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_TPDF   : " + GW3->GW3_TPDF   )
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_TRBIMP : " + GW3->GW3_TRBIMP )
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_USUBLQ : " + GW3->GW3_USUBLQ )
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_USUIMP : " + GW3->GW3_USUIMP )
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_USUAPR : " + GW3->GW3_USUAPR )
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_PESOC  : " + Alltrim(Str(GW3->GW3_PESOC  )))
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_PESOR  : " + Alltrim(Str(GW3->GW3_PESOR  )))
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_VOLUM  : " + Alltrim(Str(GW3->GW3_VOLUM  )))
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_QTDCS  : " + Alltrim(Str(GW3->GW3_QTDCS  )))
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_QTVOL  : " + Alltrim(Str(GW3->GW3_QTVOL  )))
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_BASIMP : " + Alltrim(Str(GW3->GW3_BASIMP )))
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_VLDF   : " + Alltrim(Str(GW3->GW3_VLDF   )))
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_FRPESO : " + Alltrim(Str(GW3->GW3_FRPESO )))
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_FRVAL  : " + Alltrim(Str(GW3->GW3_FRVAL  )))
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_VLIMP  : " + Alltrim(Str(GW3->GW3_VLIMP  )))
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_PEDAG  : " + Alltrim(Str(GW3->GW3_PEDAG  )))
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_TAXAS  : " + Alltrim(Str(GW3->GW3_TAXAS  )))
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_VLCARG : " + Alltrim(Str(GW3->GW3_VLCARG )))
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_ORISER : " + GW3->GW3_ORISER )
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_ORINR  : " + GW3->GW3_ORINR  )
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_ORIDTE : " + Dtos(GW3->GW3_ORIDTE ))
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_BASPIS : " + Alltrim(Str(GW3->GW3_BASPIS )))
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_VLPIS  : " + Alltrim(Str(GW3->GW3_VLPIS  )))
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_BASCOF : " + Alltrim(Str(GW3->GW3_BASCOF )))
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_VLCOF  : " + Alltrim(Str(GW3->GW3_VLCOF  )))
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_CTE    : " + GW3->GW3_CTE    )
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_SITREC : " + GW3->GW3_SITREC )
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_PDGPIS : " + GW3->GW3_PDGPIS )
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_PCRET  : " + Alltrim(Str(GW3->GW3_PCRET  )))
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_IMPRET : " + Alltrim(Str(GW3->GW3_IMPRET )))
			ConvLog:Add( Time() + " - " +  Space(4) + "GW3_DTREC  : " + Dtos(GW3->GW3_DTREC  ))

		Else
			ConvLog:Add( Time() + " - " +  STR0057 + PadR(cCdEsp,5) + STR0058 + PadR(cEmisDf,_CDEMIT) + STR0059 + PadR(cSerDf,5) + STR0060 + PadR(cNrDf,16) + STR0061 + Dtos(dDtEmis) )//"CHAVE DUPLICADA: Já existe Documento de Frete cadastrado com a chave Espécie: "###", Emissor: "###", Série: "###",Número: "###", Data Emissão: "
		EndIf
	//	Endif

	// 	Vincula as notas fiscais nos documentos de fretes
		dbSelectArea( "GW3" )
		dbSetOrder(10)
		If dbSeek(cFil + PadR(cEmisDf,_CDEMIT) + PadR(cSerDf,5) + PadR(cNrDf,16) )

			//nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( (cAlias)->CGCREM ) } )
			//IIf(nNovoPos > 0 , cEmisDC := aEmitentetr[nNovoPos][2] , cEmisDC := "")
			cEmisDC := verifEmit(Alltrim( (cAlias)->CGCREM ))

		 	dbSelectArea("GW1")
		  	dbSetOrder(13)
		  	If dbSeek( PadR(cEmisDc, TamSx3("GU3_CDEMIT")[1]) + Padr((cAlias)->CDSERNF, TamSx3("GW1_SERDC")[1]) + StrZero((cAlias)->NRNF,TamSx3("GW1_NRDC")[1]))

				dbSelectArea("GW4")
				dbSetOrder(2)
				If !dbSeek(GW3->GW3_FILIAL + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC + GW1->GW1_CDTPDC)

				  	RecLock("GW4" , .T.)
						GW4->GW4_FILIAL := GW3->GW3_FILIAL
						GW4->GW4_EMISDF := GW3->GW3_EMISDF
						GW4->GW4_SERDF  := GW3->GW3_SERDF
						GW4->GW4_NRDF   := GW3->GW3_NRDF
						GW4->GW4_DTEMIS := GW3->GW3_DTEMIS
						GW4->GW4_CDESP  := GW3->GW3_CDESP
						GW4->GW4_EMISDC := GW1->GW1_EMISDC
						GW4->GW4_NRDC   := GW1->GW1_NRDC
						GW4->GW4_SERDC  := GW1->GW1_SERDC
						GW4->GW4_TPDC	:= GW1->GW1_CDTPDC
					MsUnlock("GW4")
				Endif
			Endif

			If (Posicione("GU3", 1, xFilial("GU3") + GW3->GW3_CDREM , "GU3_EMFIL") == "1" .And. ;
					 	   Posicione("GU3", 1, xFilial("GU3") + GW3->GW3_CDDEST, "GU3_EMFIL") == "1" )

			  	RecLock("GW3" , .F.)
					GW3->GW3_NATFRE := "4"
				MsUnlock("GW3")

		 	ElseIf (Posicione("GV5", 1, xFilial("GV5") + GW4->GW4_TPDC, "GV5_SENTID") != "1")

			  	RecLock("GW3" , .F.)
			 		GW3->GW3_NATFRE := "0"
				MsUnlock("GW3")
		 	Else
		 		If GW3->GW3_CRDPC == "1"
				  	RecLock("GW3" , .F.)
				 		GW3->GW3_NATFRE := "2"
					MsUnlock("GW3")
			 	Else
				  	RecLock("GW3" , .F.)
				 		GW3->GW3_NATFRE := "3"
					MsUnlock("GW3")
			 	EndIf
		 	EndIf
		EndIf

		//Conout(Time() + " - Importado Documento de Frete: " + GW3->GW3_NRDF)

		GW3->(dbCloseArea())

		(cAlias)->( dbSkip() )
	EndDo

	Asize(aFatDocFrt , 0)
	aFatDocFrt := nil

	//Asize(aDocFrtNf , 0)
	//aDocFrtNf := nil

Return NIL

/*-----------------------------------------------------------------------------
// Grava GW6 - Fatura de Frete
//----------------------------------------------------------------------------*/
Static Function writeFarFr( cNomeTab, aCampos )

	Local cEmiFat
	Local cSerFat
	Local cNrFat
	Local cFil
	Local dDtCria
	Local cEmisdf
	//Local nPosi - Não usado.

	ProcRegua(Len(cAlias))
	////conout( Time() + " - " + 'writeFarFr ' + cNomeTab )

	While !(cAlias)->( EOF() )

		IncProc("Gravando GW6 - Fatura de Frete")
		cEmiFat := getContent( cNomeTab , "cgc-transp"  )
		cSerFat := getContent( cNomeTab , "serie"       )
		cNrFat  := getContent( cNomeTab , "nr-fatura"   )
		cFil    := getContent( cNomeTab , "cod-estabel" )
		dDtCria := getContent( cNomeTab , "dt-criacao"  )

	//	If dDtCria >= dDataIni .And. dDtCria <= dDataFim
		    dbSelectArea( "GW6" )
			dbSetOrder(1)
			If !dbSeek(cFil +  PadR(cEmiFat,_CDEMIT) + PadR(cSerFat,5) + PadR(cNrFat,16))
				RecLock( "GW6", .T. )
					GW6->GW6_FILIAL := cFil
					GW6->GW6_EMIFAT := cEmiFat
					GW6->GW6_SERFAT := cSerFat
					GW6->GW6_NRFAT  := cNrFat
					GW6->GW6_DTEMIS := getContent( cNomeTab , "dt-emissao"        )
					GW6->GW6_DTAPR  := getContent( cNomeTab , "dt-aprov"          )
					GW6->GW6_DTCRIA := dDtCria
					GW6->GW6_DTFIN  := getContent( cNomeTab , "dt-integr-ap"      )
					GW6->GW6_DTVENC := getContent( cNomeTab , "dt-vencto"         )
					GW6->GW6_HRAPR  := getContent( cNomeTab , "hr-aprov"          )
					GW6->GW6_HRFIN  := getContent( cNomeTab , "hr-integr-ap"      )
					GW6->GW6_ORIGEM := getContent( cNomeTab , "idi-origem"        )
					//GW6->GW6_OBS    := getContent( cNomeTab , "observacao"        )
					GW6->GW6_USUFIN := getContent( cNomeTab , "user-integr-ap"    )
					If Empty(GW6->GW6_DTFIN)
						GW6->GW6_SITFIN := "1"
					Else
						GW6->GW6_SITFIN := "4"
					Endif
					GW6->GW6_USUAPR := getContent( cNomeTab , "usuario-aprov"     )
					GW6->GW6_VLDESC := getContent( cNomeTab , "vl-desconto"       )
					GW6->GW6_VLFATU := getContent( cNomeTab , "vl-fatura"         )
					GW6->GW6_VLICMS := getContent( cNomeTab , "vl-icms"           )
					GW6->GW6_VLJURO := getContent( cNomeTab , "vl-juro-dia"       )
					GW6->GW6_SITAPR := getContent( cNomeTab , "int-1"             )
					GW6->GW6_VLICRE := getContent( cNomeTab , "dec-1"             )
					GW6->GW6_DTBLOQ := STOD((cAlias)->DATA_1) //getContent( cNomeTab , "data-1"            )
					GW6->GW6_HRBLOQ := getContent( cNomeTab , "char-1" ,, 1  , 4  )
					GW6->GW6_USUBLO := getContent( cNomeTab , "char-1" ,, 5  , 11 )
					GW6->GW6_MOTBLO := getContent( cNomeTab , "char-1" ,, 17 , 79 )
					GW6->GW6_MOTDES := getContent( cNomeTab , "char-1" ,, 97 , 79 )
				MsUnlock( "GW6" )

				GW6->(dbCloseArea())

				ConvLog:Add( Time() + " - " +  STR0012 ) //"Valores gravados: "
				ConvLog:Add( Time() + " - " +  Space(4) + "GW6_FILIAL : " + GW6->GW6_FILIAL )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW6_EMIFAT : " + GW6->GW6_EMIFAT )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW6_SERFAT : " + GW6->GW6_SERFAT )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW6_NRFAT  : " + GW6->GW6_NRFAT  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW6_DTEMIS : " + Dtos(GW6->GW6_DTEMIS ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW6_DTAPR  : " + Dtos(GW6->GW6_DTAPR  ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW6_DTCRIA : " + Dtos(GW6->GW6_DTCRIA ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW6_DTFIN  : " + Dtos(GW6->GW6_DTFIN  ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW6_DTVENC : " + Dtos(GW6->GW6_DTVENC ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW6_HRAPR  : " + GW6->GW6_HRAPR  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW6_HRFIN	 : " + GW6->GW6_HRFIN  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW6_ORIGEM : " + GW6->GW6_ORIGEM )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW6_OBS    : " + GW6->GW6_OBS    )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW6_USUFIN : " + GW6->GW6_USUFIN )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW6_SITFIN : " + GW6->GW6_SITFIN )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW6_USUAPR : " + GW6->GW6_USUAPR )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW6_VLDESC : " + Alltrim(Str(GW6->GW6_VLDESC )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW6_VLFATU : " + Alltrim(Str(GW6->GW6_VLFATU )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW6_VLICMS : " + Alltrim(Str(GW6->GW6_VLICMS )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW6_VLISS  : " + Alltrim(Str(GW6->GW6_VLISS  )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW6_VLJURO : " + Alltrim(Str(GW6->GW6_VLJURO )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW6_SITAPR : " + GW6->GW6_SITAPR )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW6_VLICRE : " + Alltrim(Str(GW6->GW6_VLICRE )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW6_DTBLOQ : " + Dtos(GW6->GW6_DTBLOQ ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW6_HRBLOQ : " + GW6->GW6_HRBLOQ )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW6_USUBLO : " + GW6->GW6_USUBLO )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW6_MOTBLO : " + GW6->GW6_MOTBLO )
			//GW6->GW6_MOTDES
		Else
			ConvLog:Add( Time() + " - " +  STR0062 + PadR(cEmiFat,_CDEMIT) + STR0063 + PadR(cSerFat,5) + STR0064 + PadR(cNrFat,16))//"CHAVE DUPLICADA: Já existe uma 'Fatura de Frete' cadastrada para o Emitente: "###" Série: "###" e Número: "
		EndIf
	//	Endif

		dbSelectArea( "GW6" )
		dbSetOrder(1)
		If dbSeek(cFil +  PadR(cEmiFat,_CDEMIT) + PadR(cSerFat,5) + PadR(cNrFat,16))

			//nPosi := aScan( aEmitentetr, {|x| x[1] == Alltrim( (cAlias)->cnpj_emit ) } )
			//IIf(nPosi > 0 ,	cEmisdf := aEmitentetr[nPosi][2] , cEmisdf := "")
			cEmisdf := verifEmit(Alltrim( (cAlias)->cnpj_emit  ))

			//Faz a gravação da data de vencimento da Fatura no documento de frete correspondente.
			DbSelectArea("GW3")
			DbSetOrder(1)
			If DbSeek(xFilial("GW3") + IIf((cAlias)->id_tp_doct == 1, Padr(upper(cDocFrIcms), TamSX3("GW3_CDESP")[1]) , Padr(upper(cDocFrIss), TamSX3("GW3_CDESP")[1])) + Padr(cEmisdf, TamSX3("GW3_EMISDF")[1]) + PADR((cAlias)->serie_df,TamSX3("GW3_SERDF")[1]) + PADR((cAlias)->nr_docto,TamSX3("GW3_NRDF")[1]) + (cAlias)->dt_emis_df )

				RecLock("GW3", .F.)
					GW3->GW3_FILFAT := GW6->GW6_FILIAL
					GW3->GW3_EMIFAT := GW6->GW6_EMIFAT
					GW3->GW3_SERFAT := GW6->GW6_SERFAT
					GW3->GW3_NRFAT  := GW6->GW6_NRFAT
					GW3->GW3_DTEMFA := GW6->GW6_DTEMIS
					GW3->GW3_DTVNFT := GW6->GW6_DTVENC
				MsUnlock("GW3")

				RecLock("GW6", .F.)
					GW6->GW6_VLISS  := BuscaIss( GW6->GW6_FILIAL , GW6->GW6_EMIFAT , GW6->GW6_SERFAT , GW6->GW6_NRFAT , GW6->GW6_DTEMIS )
				MsUnlock("GW6")

			EndIf

		endif

		//Conout(Time() + " - Importada Fatura de Frete: " + GW6->GW6_NRFAT )

		GW3->(dbCloseArea())
		GW6->(dbCloseArea())

		(cAlias)->( dbSkip() )
	EndDo

Return NIL

/*-----------------------------------------------------------------------------
// Grava GWJ - Pré-Fatura
//----------------------------------------------------------------------------*/
Static Function writePreFat( cNomeTab, aCampos )

	Local cNrPref
	Local cFil
	Local dDtImpl
	Local cTransp

	Private aFatFrPrFa := {}
	ProcRegua(Len(cAlias))
	////conout( Time() + " - " + 'writePreFat ' + cNomeTab )

	TabFatPreFat("fatura-frete-pre-fatura")

	While !(cAlias)->( EOF() )

		IncProc("Gravando GWJ - Pré-fatura")
		cNrPref := getContent( cNomeTab , "nr-pre-fatura"  )
		cFil    := getContent( cNomeTab , "cod-estabel"    )
		dDtImpl := getContent( cNomeTab , "dt-criacao"     )
		cTransp := getContent( cNomeTab , "cgc-transp"     )

	//	If dDtImpl >= dDataIni .And. dDtImpl <= dDataFim
		    dbSelectArea( "GWJ" )
			dbSetOrder(1)
			If !dbSeek(cFil + cNrPref )
				RecLock( "GWJ", .T. )
					GWJ->GWJ_FILIAL := cFil
					GWJ->GWJ_NRPF   := cNrPref
					GWJ->GWJ_CDTRP  := cTransp
					GWJ->GWJ_DTAPR  := getContent( cNomeTab , "dat-aprovacao"  )
					GWJ->GWJ_DTENV  := getContent( cNomeTab , "dat-envio"      )
					GWJ->GWJ_MOTCAN := getContent( cNomeTab , "des-motivo"     )
					GWJ->GWJ_DTCANC := getContent( cNomeTab , "dt-cancel"      )
					GWJ->GWJ_DTIMPL := dDtImpl
					GWJ->GWJ_DTVCTO := getContent( cNomeTab , "dt-vencto"      )
					GWJ->GWJ_HRAPR  := getContent( cNomeTab , "hr-aprovacao"   )
					GWJ->GWJ_HRCAN  := getContent( cNomeTab , "hr-cancel"      )
					GWJ->GWJ_HRIMPL := getContent( cNomeTab , "hr-criacao"     )
					GWJ->GWJ_HRENV  := getContent( cNomeTab , "hr-envio"       )
					GWJ->GWJ_SIT    := getContent( cNomeTab , "idi-situacao"   )
					GWJ->GWJ_USUAPR := getContent( cNomeTab , "user-aprovacao" )
					GWJ->GWJ_USUCAN := getContent( cNomeTab , "user-cancel"    )
					GWJ->GWJ_USUIMP := getContent( cNomeTab , "user-criacao"   )
					GWJ->GWJ_USUENV := getContent( cNomeTab , "user-envio"     )
					BuscaFat( cFil , cNrPref, cTransp )
			MsUnLock( "GWJ" )

			GWJ->(dbCloseArea())

				ConvLog:Add( Time() + " - " +  STR0012 ) //"Valores gravados: "
				ConvLog:Add( Time() + " - " +  Space(4) + "GWJ_FILIAL : " + GWJ->GWJ_FILIAL )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWJ_NRPF   : " + GWJ->GWJ_NRPF   )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWJ_CDTRP  : " + GWJ->GWJ_CDTRP  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWJ_DTAPR  : " + Dtos(GWJ->GWJ_DTAPR  ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GWJ_DTENV  : " + Dtos(GWJ->GWJ_DTENV  ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GWJ_MOTCAN : " + GWJ->GWJ_MOTCAN )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWJ_DTCANC : " + Dtos(GWJ->GWJ_DTCANC ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GWJ_DTIMPL : " + Dtos(GWJ->GWJ_DTIMPL ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GWJ_DTVCTO : " + Dtos(GWJ->GWJ_DTVCTO ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GWJ_HRAPR  : " + GWJ->GWJ_HRAPR  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWJ_HRCAN  : " + GWJ->GWJ_HRCAN  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWJ_HRIMPL : " + GWJ->GWJ_HRIMPL )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWJ_HRENV  : " + GWJ->GWJ_HRENV  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWJ_SIT    : " + GWJ->GWJ_SIT    )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWJ_USUAPR : " + GWJ->GWJ_USUAPR )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWJ_USUCAN : " + GWJ->GWJ_USUCAN )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWJ_USUIMP : " + GWJ->GWJ_USUIMP )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWJ_USUENV : " + GWJ->GWJ_USUENV )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWJ_EMIFAT : " + GWJ->GWJ_EMIFAT )
			Else
		   		ConvLog:Add( Time() + " - " +  STR0065 + cNrPref ) //"CHAVE DUPLICADA: Já existe uma 'Pré-Fatura ' cadastrada com o número: "
			EndIf
	//	Endif

		//Conout(Time() + " - Importado Pré-fatura: " + GWJ->GWJ_NRPF)

		(cAlias)->( dbSkip() )
	EndDo

	Asize(aFatFrPrFa , 0)
	aFatFrPrFa := nil

Return NIL

Static Function writeRatNf( cNomeTab, aCampos )

	/*Local cTpDoc
	Local cCdEsp
	Local cCdtrp
	Local cSerDoc
	Local cNrDoc
	Local dDtEmis
	Local cCdTpDc
	Local cGrpCtb
	Local nVlImp
	Local cGrupo1
	Local cGrupo2
	Local cGrupo3
	Local cGrupo4
	Local cGrupo5
	Local cGrupo6
	Local cGrupo7
	Local cCodEstab
	Local xAuxNrDoc
	Local cFil
	Local nPos
	Local cont := 0
	Local nJ
	Local xAux*/
	Private cEmisDc
	Private cSerDc
	Private cNrDc
	Private aMovctTr := {}

	dbSelectArea("GWF")
	dbSetOrder(1)

	While !GWF->(Eof())

		GFERatCal(.F., GWF->GWF_NRCALC)
		//Conout(Time() + " - Gerado Rateio ref. ao Cálculo: " + GWF->GWF_NRCALC)

	GWF->(dbSkip())
	EndDo

	/*
	TabMovctTr("movct-tr")

	While !(cAlias)->( EOF() )

			dDtEmis := getContent( cNomeTab , "data-1" )

			//If dDtEmis >= dDataIni .And. dDtEmis <= dDataFim

			nVlImp  := getContent( cNomeTab , "val-icms" )

			cTpDoc  := getContent( cNomeTab , "id-tp-docto" )

			If nVlImp > 0
				cCdEsp  := cDocFrIcms
			Else
				cCdEsp  := cDocFrIss
			Endif

			cCodEstab := getContent( cNomeTab , "cod-estabel" )

			cSerDoc := getContent( cNomeTab , "cd-serie" )

			If cTpDoc == "1"
				xAuxNrDoc := getContent( cNomeTab , "nr-docto" )
				cNrDoc    := StrZero(xAuxNrDoc,8)
				cCdtrp    := ""
			Else
				cNrDoc  := Alltrim(Str(getContent( cNomeTab , "nr-docto" )))
				cCdtrp  := getContent( cNomeTab , "cnpj-transportador" )
			Endif

			cEmisDc := getContent( cNomeTab , "cgc-rem" )
			cSerDc  := getContent( cNomeTab , "cd-serie-nf" )
			cNrDc   := getContent( cNomeTab , "nr-nf" )

			cCdTpDc := getContent( cNomeTab , "cCdTpDc" , .T. )

			cGrupo1 := getContent( cNomeTab , "cod-grp-1" )
			cGrupo2 := getContent( cNomeTab , "cod-grp-2" )
			cGrupo3 := getContent( cNomeTab , "cod-grp-3" )
			cGrupo4 := getContent( cNomeTab , "cod-grp-4" )
			cGrupo5 := getContent( cNomeTab , "cod-grp-5" )
			cGrupo6 := getContent( cNomeTab , "cod-grp-6" )
			cGrupo7 := getContent( cNomeTab , "cod-grp-7" )

			cFil    := getContent( cNomeTab , "cod-estabel" )

			nPos := aScan( aColsFil , { |x| x[1] == Alltrim( Upper(cGrupo1) ) } )

			IIf( nPos > 0 , cGrupo1 := PadR(aColsFil[nPos][2],20) ,  )

			cGrpCtb	:= cGrupo1 + cGrupo2 + cGrupo3 + cGrupo4 + cGrupo5 + cGrupo6 + cGrupo7

			dbSelectArea("GW3")
			dbSetOrder(10)
			If dbSeek(xFilial("GW3") + PadR(cCdtrp,_CDEMIT) + PadR(cSerDoc,5) + PadR(cNrDoc,16) )
				cCdEsp := GW3->GW3_CDESP
			Else
				cCdEsp := ""
			Endif

			If cTpDoc == "1"
				cSerDoc := ""
			Endif

		    dbSelectArea( "GWM" )
			dbSetOrder(1)
			If !dbSeek( PadR(cFil, TamSX3("GWM_FILIAL")[1]) + PadR(cTpDoc,1) + PadR(cCdEsp,5) + PadR(cCdtrp,_CDEMIT) + PadR(cSerDoc,5) + PadR(cNrDoc,16) + Dtos(dDtEmis) + PadR(cCdTpDc,5) + PadR(cEmisDc,_CDEMIT) + PadR(cSerDc,5) + PadR(Alltrim(Str(cNrDc)),16) + PadR(cGrpCtb,140))
				RecLock( "GWM", .T. )
					GWM->GWM_FILIAL := cFil
					GWM->GWM_SERDOC := cSerDoc
					GWM->GWM_SERDC  := cSerDc
					GWM->GWM_EMISDC := cEmisDc
					GWM->GWM_CDTRP  := cCdtrp
					GWM->GWM_GRP1   := cGrupo1
					GWM->GWM_GRP2   := cGrupo2
					GWM->GWM_GRP3   := cGrupo3
					GWM->GWM_GRP4   := cGrupo4
					GWM->GWM_GRP5   := cGrupo5
					GWM->GWM_GRP6   := cGrupo6
					GWM->GWM_GRP7   := cGrupo7
					GWM->GWM_DTEMIS := dDtEmis
					GWM->GWM_TPDOC  := cTpDoc
					GWM->GWM_NRDOC  := cNrDoc
					GWM->GWM_NRDC   := Alltrim(Str(cNrDc))
					GWM->GWM_CDESP  := cCdEsp
					GWM->GWM_GRPCTB	:= cGrpCtb
					GWM->GWM_CDTPDC := cCdTpDc
					GWM->GWM_VLINAU := getContent( cNomeTab , "char-1" ,, 1   , 20   )
					GWM->GWM_VLSEST := getContent( cNomeTab , "char-1" ,, 21  , 20   )
					GWM->GWM_VLIRRF := getContent( cNomeTab , "char-1" ,, 41  , 20   )
					GWM->GWM_VLISS  := getContent( cNomeTab , "char-1" ,, 61  , 20   )
				//	GWM->GWM_CTINEM := getContent( cNomeTab , "conta-desp-inss-empresa" )
				//	GWM->GWM_CTFRET := getContent( cNomeTab , "conta-despesa" )

					GWM->GWM_CTINEM := getContent( cNomeTab , "char-2" ,, 91  , 20 )
					GWM->GWM_CCINEM := getContent( cNomeTab , "char-2" ,, 111 , 20 )
					GWM->GWM_CTFRET := getContent( cNomeTab , "char-2" ,, 131  , 20 )
					GWM->GWM_CCFRET := getContent( cNomeTab , "char-2" ,, 151  , 20 )

					GWM->GWM_VLCOFI := getContent( cNomeTab , "val-cofins" )
					GWM->GWM_VLFRET := getContent( cNomeTab , "val-despesa" )
					GWM->GWM_VLICMS := getContent( cNomeTab , "val-icms" )
					GWM->GWM_VLINEM := getContent( cNomeTab , "val-inss-empresa" )
					GWM->GWM_PCRAT  := getContent( cNomeTab , "val-pct-grupo" )
					GWM->GWM_VLPIS  := getContent( cNomeTab , "val-pis" )
				MsUnlock( "GWM" )

				//GravaGWA( cCodEstab , dDtEmis , GWM->GWM_TPDOC , If( cTpDoc == "1" , xAuxNrDoc , cNrDoc ) , GWM->GWM_CDESP , cFil , GWM->GWM_CDTRP )

				ConvLog:Add( Time() + " - " +  STR0012 ) //"Valores gravados: "
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_FILIAL : " + GWM->GWM_FILIAL )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_SERDOC : " + GWM->GWM_SERDOC )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_SERDC  : " + GWM->GWM_SERDC  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_EMISDC : " + GWM->GWM_EMISDC )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_CDTRP  : " + GWM->GWM_CDTRP  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_GRP1   : " + GWM->GWM_GRP1   )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_GRP2   : " + GWM->GWM_GRP2   )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_GRP3   : " + GWM->GWM_GRP3   )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_GRP4   : " + GWM->GWM_GRP4   )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_GRP5   : " + GWM->GWM_GRP5   )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_GRP6   : " + GWM->GWM_GRP6   )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_GRP7   : " + GWM->GWM_GRP7   )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_DTEMIS : " + Dtos(GWM->GWM_DTEMIS ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_TPDOC  : " + GWM->GWM_TPDOC  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_NRDOC  : " + GWM->GWM_NRDOC  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_NRDC   : " + GWM->GWM_NRDC   )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_CDESP  : " + GWM->GWM_CDESP  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_GRPCTB : " + GWM->GWM_GRPCTB )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_CDTPDC : " + GWM->GWM_CDTPDC )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_VLINAU : " + Alltrim(Str(GWM->GWM_VLINAU )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_VLSEST : " + Alltrim(Str(GWM->GWM_VLSEST )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_VLIRRF : " + Alltrim(Str(GWM->GWM_VLIRRF )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_VLISS  : " + Alltrim(Str(GWM->GWM_VLISS  )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_CTINAU : " + GWM->GWM_CTINAU )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_CTIRRF : " + GWM->GWM_CTIRRF )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_CTSEST : " + GWM->GWM_CTSEST )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_CTISS  : " + GWM->GWM_CTISS  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_CTCOFI : " + GWM->GWM_CTCOFI )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_CTICMS : " + GWM->GWM_CTICMS )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_CTPIS  : " + GWM->GWM_CTPIS  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_CTINEM : " + GWM->GWM_CTINEM )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_CTFRET : " + GWM->GWM_CTFRET )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_VLCOFI : " + Alltrim(Str(GWM->GWM_VLCOFI )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_VLFRET : " + Alltrim(Str(GWM->GWM_VLFRET )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_VLICMS : " + Alltrim(Str(GWM->GWM_VLICMS )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_VLINEM : " + Alltrim(Str(GWM->GWM_VLINEM )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_PCRAT  : " + Alltrim(Str(GWM->GWM_PCRAT  )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GWM_VLPIS  : " + Alltrim(Str(GWM->GWM_VLPIS  )))
			Else
				ConvLog:Add( Time() + " - " +  STR0066 + PadR(cTpDoc,1) + STR0067 + PadR(cCdEsp,5) + STR0068 + PadR(cCdtrp,_CDEMIT) + STR0069 + PadR(cSerDoc,5) + STR0070 + PadR(cNrDoc,16) + STR0071 + Dtos(dDtEmis) + STR0072 + PadR(cCdTpDc,5) + STR0073 + PadR(cEmisDc,_CDEMIT) + STR0074 + PadR(cSerDc,5) + STR0075 + PadR(Alltrim(Str(cNrDc)),16) + STR0076 + PadR(cGrpCtb,140))
				//"CHAVE DUPLICADA: Já existe um 'Movimento Contábil' cadastrado com Tipo Doc.: "###", Código Esp.: "###", Transp.: "###", Serie Doc.: "###", Número Doc.: "###", Data Emissão: "###", Código Tipo Doc. Carga: "###", Emissor Doc. Carga: "###", Serie Doc. Carga: "###", Número Doc. Carga: "###", Grupo Contábil: "
			EndIf
		//Endif

		(cAlias)->( dbSkip() )
	EndDo

	For nJ := 1 to Len(aMovctTr)
		If aMovctTr[nJ][3] == "3"

			xAux := aScan( aColsFil , { |x| x[1] == Alltrim( Upper( aMovctTr[nJ][2] ) ) } )

			If xAux > 0
				cFil := aColsFil[xAux][2]
			Endif

			GravaGWA( aMovctTr[nJ][2] , Stod( aMovctTr[nJ][1] ) , aMovctTr[nJ][3] , aMovctTr[nJ][4] , "" , cFil , aMovctTr[nJ][6] )
		Endif
	Next nPos

	Asize(aMovctTr , 0)
	aMovctTr := nil*/

Return NIL

Static Function writeMovct(cNomeTab, cTipo)

	Local cEmisDfb
	Local cEmisDf
	Local cFilCalc
	Local nPos

	While !(cAlias)->( EOF() )

		nPos := aScan( aColsFil , { |x| x[1] == Alltrim(Upper(Alltrim((cAlias)->codestabel))) } )
		If nPos > 0
			cFilCalc := aColsFil[nPos][2]
		Endif

		If cTipo == "Pre"
			cEmisDf := verifEmit(Alltrim((cAlias)->CNPJEMISSo))
			dbSelectArea("GWA")
			dbSetOrder(1)
			If !dbSeek( PadR( cFilCalc, TamSX3("GW1_FILIAL")[1]) + "1" + Space(5) + Space(14) + PadR((cAlias)->CDSERIE, 5) ;
			+ Padr(Alltrim(Str((cAlias)->NRDOCTO)),16) + (cAlias)->DTEMISSAO + PadR(Alltrim(Str((cAlias)->NRTRANSACA)), 10) ;
			+ StrZero((cAlias)->NRSEQUENCI, 3) )
		  		RecLock("GWA",.T.)
			  		GWA->GWA_SERIE  := Alltrim((cAlias)->CDSERIE)
					GWA->GWA_CDEMIT := cEmisDf
					GWA->GWA_FILIAL := cFilCalc
				    //GWA->GWA_CTACRE := Alltrim((cAlias)->CONTACREDI)
					GWA->GWA_CTADEB := Alltrim(SubStr((cAlias)->char1,21,20))
					GWA->GWA_CCDEB  := Alltrim(substr((cAlias)->char1,41,20))
					//GWA->GWA_DSHIST := Alltrim((cAlias)->DSHISTORIC)
					GWA->GWA_DTEMIS := Stod((cAlias)->DTEMISSAO)
					GWA->GWA_DTMOV  := Stod((cAlias)->DTMOVIMENT)
					GWA->GWA_DEMONS := (cAlias)->IDDEMONSTR
					GWA->GWA_TPMOV  := Alltrim(Str((cAlias)->IDTIPOMOVT))
					GWA->GWA_NRDOC  := Alltrim(Str((cAlias)->NRDOCTO))
					GWA->GWA_SEQ    := StrZero((cAlias)->NRSEQUENCI,3)
					GWA->GWA_CDTRAN := Alltrim(Str((cAlias)->NRTRANSACA))
					GWA->GWA_TPDOC  := "1"
					GWA->GWA_VLMOV  := (cAlias)->VLMOVIMENT
					IIf((cAlias)->IDCONTABIL == "1", GWA->GWA_SITCTB := "4", GWA->GWA_SITCTB := "1")
					GWA->GWA_CODLOT := ""
					GWA->GWA_CDESP  := ""
				MsUnLock("GWA")
			Endif
		ElseIf cTipo == "Doc"
			cEmisDfb := verifEmit(Alltrim((cAlias)->CNPJEMISSo))
			dbSelectArea("GWA")
			dbSetOrder(1)
			If !dbSeek(PadR( cFilCalc, TamSX3("GW1_FILIAL")[1]) + "2" + If( Alltrim(Str((cAlias)->TPDOCTO)) == "1", cDocFrIcms, cDocFrIss ) + ;
			PadR(cEmisDfb, 14) + PadR(Alltrim((cAlias)->CDSERIE),5) + Padr(Alltrim(str((cAlias)->NRDOCTO)), 16) + (cAlias)->DTEMISSAO + ;
			PadR(Alltrim(Str((cAlias)->NRTRANSACA)),10) + StrZero((cAlias)->NRSEQUENCI,3))
		  		RecLock("GWA",.T.)
			  		GWA->GWA_SERIE  := Alltrim((cAlias)->CDSERIE)
					GWA->GWA_CDEMIT := cEmisDfb
					GWA->GWA_FILIAL := cFilCalc
				    //GWA->GWA_CTACRE := Alltrim((cAlias)->CONTACREDI)
					GWA->GWA_CTADEB := Alltrim(substr((cAlias)->char1,21,20))
					GWA->GWA_CCDEB  := Alltrim(substr((cAlias)->char1,41,20))
					//GWA->GWA_DSHIST := Alltrim((cAlias)->DSHISTORIC)
					GWA->GWA_DTEMIS := Stod((cAlias)->DTEMISSAO)
					GWA->GWA_DTMOV  := Stod((cAlias)->DTMOVIMENT)
					GWA->GWA_DEMONS := (cAlias)->IDDEMONSTR
					GWA->GWA_TPMOV  := Alltrim(Str((cAlias)->IDTIPOMOVT))
					GWA->GWA_NRDOC  := Alltrim(Str((cAlias)->NRDOCTO))
					GWA->GWA_SEQ    := StrZero((cAlias)->NRSEQUENCI,3)
					GWA->GWA_CDTRAN := Alltrim(Str((cAlias)->NRTRANSACA))
					GWA->GWA_TPDOC  := "2"
					GWA->GWA_VLMOV  := (cAlias)->VLMOVIMENT
					IIf((cAlias)->IDCONTABIL == "1", GWA->GWA_SITCTB := "4", GWA->GWA_SITCTB := "1")
					GWA->GWA_CODLOT := ""
					GWA->GWA_CDESP  := If( Alltrim(Str((cAlias)->TPDOCTO)) == "1", cDocFrIcms, cDocFrIss )
				MsUnLock("GWA")
			Endif
		ElseIf cTipo == "Con"
			cEmisDf	:= verifEmit(Alltrim((cAlias)->CNPJEMISSo))
			dbSelectArea("GWA")
			dbSetOrder(1)
			If !dbSeek(PadR( cFilCalc, TamSX3("GW1_FILIAL")[1]) + "3" + Space(5) + Space(14) + PadR(Alltrim((cAlias)->CDSERIE),5) + ;
			PadR(Alltrim((cAlias)->NRDOCTO),16) + (cAlias)->DTEMISSAO + PadR(Alltrim(Str((cAlias)->NRTRANSACA)),10) + ;
			StrZero((cAlias)->NRSEQUENCI,3) )
		  		RecLock("GWA",.T.)
			  		GWA->GWA_SERIE  := Alltrim((cAlias)->CDSERIE)
					GWA->GWA_CDEMIT := cEmisDf
					GWA->GWA_FILIAL := cFilCalc
				    //GWA->GWA_CTACRE := Alltrim((cAlias)->CONTACREDI)
					GWA->GWA_CTADEB := Alltrim(substr((cAlias)->char1,21,20))
					GWA->GWA_CCDEB  := Alltrim(substr((cAlias)->char1,41,20))
					//GWA->GWA_DSHIST := Alltrim((cAlias)->DSHISTORIC)
					GWA->GWA_DTEMIS := Stod((cAlias)->DTEMISSAO)
					GWA->GWA_DTMOV  := Stod((cAlias)->DTMOVIMENT)
					GWA->GWA_DEMONS := (cAlias)->IDDEMONSTR
					GWA->GWA_TPMOV  := Alltrim(Str((cAlias)->IDTIPOMOVT))
					GWA->GWA_NRDOC  := Alltrim(Str((cAlias)->NRDOCTO))
					GWA->GWA_SEQ    := StrZero((cAlias)->NRSEQUENCI,3)
					GWA->GWA_CDTRAN := Alltrim(Str((cAlias)->NRTRANSACA))
					GWA->GWA_TPDOC  := "3"
					GWA->GWA_VLMOV  := (cAlias)->VLMOVIMENT
					IIf((cAlias)->IDCONTABIL == "1", GWA->GWA_SITCTB := "4", GWA->GWA_SITCTB := "1")
					GWA->GWA_CODLOT := ""
					GWA->GWA_CDESP  := ""
				MsUnLock("GWA")
			Endif
		Endif

		GWA->(dbCloseArea())
		// Verifcar Contrato
		(cAlias)->( dbSkip() )
	EndDo
Return Nil

//Corigir SQL para trazer a data conforme a nota fiscal.
Static Function writeContra( cNomeTab, aCampos )

	Local nNrCont
	Local cFil
	Local dDataCria

	//Private aNfTr    := {}
	Private aMovTerc := {}

	//TabNftr("nota-fiscal-tr")
	//TabMovTerc("mov-con-terc")

	While !(cAlias)->( EOF() )

		nNrCont   := getContent( cNomeTab , "nr-contrato" )
	    cFil      := getContent( cNomeTab , "cod-estabel" )
	    dDataCria := getContent( cNomeTab , "dt-criacao"  )

		//If dDataCria >= dDataIni .And. dDataCria <= dDataFim
		    dbSelectArea( "GW2" )
			dbSetOrder(1)
			If !dbSeek( cFil + PadR(nNrCont,8) )
				RecLock( "GW2", .T. )
					GW2->GW2_FILIAL := cFil
					GW2->GW2_NRCONT := nNrCont
					GW2->GW2_CDMTR  := getContent( cNomeTab , "cd-motorista"            )
					GW2->GW2_CDPROP := getContent( cNomeTab , "nr-cgc-cpf-prop"         )
					GW2->GW2_CDVEI1 := getContent( cNomeTab , "cd-veiculo-1"            )
					GW2->GW2_CDVEI2 := getContent( cNomeTab , "cd-veiculo-2"            )
					GW2->GW2_CDVEI3 := ""
					IIf(!Empty(getContent( cNomeTab , "char-1" ,, 66 , 10 ) ) , GW2->GW2_DTRH  := STOD(getContent( cNomeTab , "char-1" ,, 66 , 10 )) , GW2->GW2_DTRH := STOD("  /  /  "))
					GW2->GW2_HRRH   := getContent( cNomeTab , "char-1" ,, 76 , 4        )
					GW2->GW2_USURH  := getContent( cNomeTab , "char-1" ,, 81 , 10       )
					GW2->GW2_USUCAN := getContent( cNomeTab , "char-1" ,, 92 , 11       )
					GW2->GW2_DTVENC := getContent( cNomeTab , "data-2"                  )
					GW2->GW2_VLREIR := getContent( cNomeTab , "dec-1"                   )
					GW2->GW2_VLISS  := getContent( cNomeTab , "dec-2"                   )
					GW2->GW2_LOCCAR := getContent( cNomeTab , "ds-local-carga"          )
					GW2->GW2_LOCDES := getContent( cNomeTab , "ds-local-descarga"       )
					//GW2->GW2_OBS    := getContent( cNomeTab , "ds-observacoes"          )
					GW2->GW2_PZCARG := getContent( cNomeTab , "ds-prazo-carga"          )
					GW2->GW2_PZDESC := getContent( cNomeTab , "ds-prazo-descarga"       )
					GW2->GW2_PZENTR := getContent( cNomeTab , "ds-prazo-entrega"        )
					GW2->GW2_TEST1  := getContent( cNomeTab , "ds-testemunha-1"         )
					GW2->GW2_TEST2  := getContent( cNomeTab , "ds-testemunha-2"         )
					GW2->GW2_DTCANC := getContent( cNomeTab , "dt-cancelamento"         )
					GW2->GW2_DTCRIA := dDataCria
					GW2->GW2_DTIMPR := getContent( cNomeTab , "dt-impressao"            )
					GW2->GW2_SITRH  := getContent( cNomeTab , "log-2"                   )
					GW2->GW2_RESCAR := getContent( cNomeTab , "nm-resp-carga"           )
					GW2->GW2_RESDES := getContent( cNomeTab , "nm-resp-descarga"        )
					GW2->GW2_USUCRI := getContent( cNomeTab , "nm-usuario"              )
					GW2->GW2_CIDORI := getContent( cNomeTab , "nr-cidade-origem"        )
					GW2->GW2_CIDDES := getContent( cNomeTab , "nr-cidade-termino"       )
					GW2->GW2_QTDEIR := getContent( cNomeTab , "nr-dep-ir"               )
					GW2->GW2_QTENTR := getContent( cNomeTab , "nr-entregas"             )
					GW2->GW2_QTDIST := getContent( cNomeTab , "qt-distancia"            )
					GW2->GW2_QTPESO := getContent( cNomeTab , "qt-peso-total"           )
					GW2->GW2_VLBAIR := getContent( cNomeTab , "vl-base-ir"              )
					GW2->GW2_VLDEDP := getContent( cNomeTab , "vl-desc-dep"             )
					GW2->GW2_VLADIC := getContent( cNomeTab , "vl-descarga"             )
					GW2->GW2_VLFRET := getContent( cNomeTab , "vl-frete"                )
					GW2->GW2_VLINSS := getContent( cNomeTab , "vl-inss-terc"            )
					GW2->GW2_VLINOE := getContent( cNomeTab , "vl-inss-terc-outras-emp" )
					GW2->GW2_VLIRRF := getContent( cNomeTab , "vl-irrf"                 )
					GW2->GW2_VLMUDE := getContent( cNomeTab , "vl-multa-descarga"       )
					GW2->GW2_VLMUEN := getContent( cNomeTab , "vl-multa-entrega"        )
					GW2->GW2_VLSEST := getContent( cNomeTab , "vl-sest-senat"           )
					GW2->GW2_VLIMP  := GW2->GW2_VLIRRF + GW2->GW2_VLISS + GW2->GW2_VLSEST
					GW2->GW2_VLLIQ  := ( GW2->GW2_VLFRET + GW2->GW2_VLADIC ) - ( GW2->GW2_VLIRRF + GW2->GW2_VLISS + GW2->GW2_VLSEST + GW2->GW2_VLINSS )
					GW2->GW2_SITFIN := getContent( cNomeTab , "id-atualizou-ap"         )
					GW2->GW2_SITREC := getContent( cNomeTab , "log-1"                   )
					GW2->GW2_INSSPE := 0
					GW2->GW2_VLDESC := 0
					GW2->GW2_VLINEM := 0
					GW2->GW2_VLBAIN := 0
					GW2->GW2_SITCON := getContent( cNomeTab , "GW2_SITCON" , .T.        )
					IIf(!Empty(getContent( cNomeTab , "char-1" ,, 1 , 10 ) ) , GW2->GW2_DTFIN  := STOD(getContent( cNomeTab , "char-1" ,, 1 , 10 )) , GW2->GW2_DTFIN := STOD("  /  /  "))
					GW2->GW2_HRFIN  := getContent( cNomeTab , "char-1" ,, 11 , 4        )
					GW2->GW2_USUFIN := getContent( cNomeTab , "nm-usuario"              )
					IIf(!Empty(getContent( cNomeTab , "char-1" ,, 1 , 10 ) ) , GW2->GW2_DTREC  := STOD(getContent( cNomeTab , "char-1" ,, 1 , 10 )) , GW2->GW2_DTREC := STOD("  /  /  "))
					GW2->GW2_HRREC  := getContent( cNomeTab , "char-1" ,, 11 , 4        )
					GW2->GW2_USUREC	:= getContent( cNomeTab , "nm-usuario"              )

				MsUnlock( "GW2" )

				//GravaDocs( GW2->GW2_NRCONT ) - Já gravou as notas antes, não é necessario gravar novamente.

				ConvLog:Add( Time() + " - " +  STR0012 ) //"Valores gravados: "
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_FILIAL : " + GW2->GW2_FILIAL )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_CDMTR  : " + GW2->GW2_CDMTR  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_CDPROP : " + GW2->GW2_CDPROP )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_CDVEI1 : " + GW2->GW2_CDVEI1 )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_CDVEI2 : " + GW2->GW2_CDVEI2 )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_CDVEI3 : " + GW2->GW2_CDVEI3 )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_DTRH   : " + Dtos(GW2->GW2_DTRH   ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_HRRH   : " + GW2->GW2_HRRH   )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_USURH  : " + GW2->GW2_USURH  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_USUCAN : " + GW2->GW2_USUCAN )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_DTVENC : " + Dtos(GW2->GW2_DTVENC ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_VLREIR : " + Alltrim(Str(GW2->GW2_VLREIR )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_VLISS  : " + Alltrim(Str(GW2->GW2_VLISS  )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_LOCCAR : " + GW2->GW2_LOCCAR )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_LOCDES : " + GW2->GW2_LOCDES )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_OBS    : " + GW2->GW2_OBS    )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_PZCARG : " + GW2->GW2_PZCARG )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_PZDESC : " + GW2->GW2_PZDESC )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_PZENTR : " + GW2->GW2_PZENTR )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_TEST1  : " + GW2->GW2_TEST1  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_TEST2  : " + GW2->GW2_TEST2  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_DTCANC : " + Dtos(GW2->GW2_DTCANC ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_DTCRIA : " + Dtos(GW2->GW2_DTCRIA ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_DTIMPR : " + Dtos(GW2->GW2_DTIMPR ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_SITRH  : " + GW2->GW2_SITRH  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_RESCAR : " + GW2->GW2_RESCAR )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_RESDES : " + GW2->GW2_RESDES )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_USUCRI : " + GW2->GW2_USUCRI )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_CIDORI : " + GW2->GW2_CIDORI )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_CIDDES : " + GW2->GW2_CIDDES )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_NRCONT : " + GW2->GW2_NRCONT )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_QTDEIR : " + Alltrim(Str(GW2->GW2_QTDEIR )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_QTENTR : " + Alltrim(Str(GW2->GW2_QTENTR )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_QTDIST : " + Alltrim(Str(GW2->GW2_QTDIST )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_QTPESO : " + Alltrim(Str(GW2->GW2_QTPESO )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_VLBAIR : " + Alltrim(Str(GW2->GW2_VLBAIR )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_VLDEDP : " + Alltrim(Str(GW2->GW2_VLDEDP )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_VLADIC : " + Alltrim(Str(GW2->GW2_VLADIC )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_VLFRET : " + Alltrim(Str(GW2->GW2_VLFRET )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_VLINSS : " + Alltrim(Str(GW2->GW2_VLINSS )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_VLINOE : " + Alltrim(Str(GW2->GW2_VLINOE )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_VLIRRF : " + Alltrim(Str(GW2->GW2_VLIRRF )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_VLMUDE : " + Alltrim(Str(GW2->GW2_VLMUDE )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_VLMUEN : " + Alltrim(Str(GW2->GW2_VLMUEN )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_VLSEST : " + Alltrim(Str(GW2->GW2_VLSEST )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_VLIMP  : " + Alltrim(Str(GW2->GW2_VLIMP  )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_VLLIQ  : " + Alltrim(Str(GW2->GW2_VLLIQ  )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_SITFIN : " + GW2->GW2_SITFIN )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_SITREC : " + GW2->GW2_SITREC )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_INSSPE : " + Alltrim(Str(GW2->GW2_INSSPE )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_VLDESC : " + Alltrim(Str(GW2->GW2_VLDESC )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_VLINEM : " + Alltrim(Str(GW2->GW2_VLINEM )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_VLBAIN : " + Alltrim(Str(GW2->GW2_VLBAIN )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_SITCON : " + GW2->GW2_SITCON )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_DTFIN  : " + Dtos(GW2->GW2_DTFIN  ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_HRFIN  : " + GW2->GW2_HRFIN  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_USUFIN : " + GW2->GW2_USUFIN )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_DTREC  : " + Dtos(GW2->GW2_DTREC  ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_HRREC  : " + GW2->GW2_HRREC  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GW2_USUREC : " + GW2->GW2_USUREC )
			Else
				ConvLog:Add( Time() + " - " +  STR0077 + nNrCont ) //"CHAVE DUPLICADA: Já existe uma 'Número de Contrato' cadastrado com o número: "
			EndIf
		//Endif

		(cAlias)->( dbSkip() )
	EndDo

	Asize(aMovTerc , 0)
	aMovTerc := nil

Return NIL

Static Function writeOcorr( cNomeTab, aCampos )

	Local cNrOcorr
	Local cFil
	Local dDtCria
	Local cNrDC
	//Local cFilDC
	Local cEmitDC
	Local cSerDC
	//Local cTpDC
	Local cCdTipo
	Local cRecOco := 0
	//Local bCondicao
	/* Variaveis utilizadas no vinculo da Ocorrencia com o Cálculo. */
	Local nNrCalcRee := 0
	Local nNrCalcSer := 0
	Local nNrCalcRet := 0
	Local nNrCalc := 0

	//Local cRecCalc
	////conout( Time() + " - " + 'writeOcorr ' + cNomeTab )
	ProcRegua(Len(cAlias))

	While !(cAlias)->( EOF() )

		IncProc("Gravando GWD - Ocorrências")
		cNrOcorr := getContent( cNomeTab , "nr-ocorrencia" )
		cFil     := getContent( cNomeTab , "cod-estabel"   )
		dDtCria  := getContent( cNomeTab , "dt-criacao"    )

		If dDtCria >= dDataIni .And. dDtCria <= dDataFim
		    dbSelectArea( "GWD" )
			dbSetOrder(1)
			//GWD_FILIAL+GWD_NROCO
			If !dbSeek(cFil + PadR((cNrOcorr),8) )
				cNrDC   := getContent( cNomeTab , "nr-docto"        )
				//As variaveis comentadas se referem a campos do tms que não
				//tem a mesma informação do campo do GFE.
				//cFilDC  := getContent( cNomeTab , "cod-estab-docto" )
				cEmitDC := getContent( cNomeTab , "cgc-rem"         )
				cSerDC  := getContent( cNomeTab , "cd-serie"        )
				//cTpDC   := getContent( cNomeTab , "cd-tp-docto"     )
			   	cCdTipo := getContent( cNomeTab , "cd-tipo"          )

				dbSelectArea("GW1")
				dbSetOrder(13)
				dbSeek(PadR(cEmitDC, 14) + PadR(cSerDC, 5) + PadR(cNrDC, 6))
					dbSelectArea("GWU")
					GWU->( dbSetOrder(1) )
					GWU->( dbSeek(xFilial("GWU") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC) )
					While !GWU->( Eof() ) .And. GWU->GWU_FILIAL == GW1->GW1_FILIAL .And. GWU->GWU_CDTPDC == GW1->GW1_CDTPDC .And. GWU->GWU_EMISDC == GW1->GW1_EMISDC;
						  .And. GWU->GWU_SERDC == GW1->GW1_SERDC .And. GWU->GWU_NRDC == GW1->GW1_NRDC

						cRecOco := GWU->( RecNo() )

						GWU->( dbSkip() )
					EndDo

				GWU->( dbGoTo(cRecOco) )

				RecLock("GWD", .T.)
					GWD->GWD_FILIAL := cFil
					GWD->GWD_NROCO  := cNrOcorr
					GWD->GWD_CDTRP  := GWU->GWU_CDTRP
					GWD->GWD_ACAODF := Posicione('GU5', 1, xFilial('GU5') + cCdTipo, 'GU5_ACAODF')
					GWD->GWD_ACAODC := "2" //Posicione('GU5', 1, xFilial('GU5') + cCdTipo, 'GU5_CANCDC')
					GWD->GWD_CDMOT  := getContent( cNomeTab , "cd-motivo"        )
					GWD->GWD_CDTIPO := cCdTipo
					GWD->GWD_DSOCOR := getContent( cNomeTab , "ds-ocorrencia"    )
					GWD->GWD_DSPROB := getContent( cNomeTab , "ds-problema"      )
					GWD->GWD_DSSOLU := getContent( cNomeTab , "ds-solucao"       )
					GWD->GWD_DTBAI  := getContent( cNomeTab , "dt-baixa"         )
					GWD->GWD_DTCRIA := dDtCria
					GWD->GWD_DTOCOR := getContent( cNomeTab , "dt-ocorrencia"    )
					GWD->GWD_HRBAI  := getContent( cNomeTab , "hr-baixa"         )
					GWD->GWD_HRCRIA := getContent( cNomeTab , "hr-criacao"       )
					GWD->GWD_HROCOR := getContent( cNomeTab , "hr-ocorrencia"    )
					GWD->GWD_SIT    := getContent( cNomeTab , "id-situacao"      )
					GWD->GWD_NMCONT := getContent( cNomeTab , "nm-conferente"    )
					GWD->GWD_NMCLI  := getContent( cNomeTab , "nm-rem"           )
					GWD->GWD_USUCRI := getContent( cNomeTab , "nm-usuario"       )
					GWD->GWD_USUBAI := getContent( cNomeTab , "nm-usuario-baixa" )
					GWD->GWD_QTPERN := getContent( cNomeTab , "qt-pernoites"     )
					GWD->GWD_NRMOV  := ""
					GWD->GWD_CDPTCT := ""
				MsUnlock("GWD")

				RecLock("GWL", .T.)
					GWL->GWL_FILIAL := GWD->GWD_FILIAL
					GWL->GWL_NROCO  := GWD->GWD_NROCO
					GWL->GWL_NRDC   := GW1->GW1_NRDC
					GWL->GWL_FILDC  := GW1->GW1_FILIAL
					GWL->GWL_EMITDC := GW1->GW1_EMISDC
					GWL->GWL_SERDC  := GW1->GW1_SERDC
					GWL->GWL_TPDC   := GW1->GW1_CDTPDC
				MsUnlock("GWL")

				// Gravar o número da ocorrência no cálculo do frete.
				// No TMS não há este vínculo, por isso é necessário verificar quantas ocorrências/cálculo há para a nota fiscal

				//GU5_EVENTO
				//1=Calculo Adicional
				//2=Cancelamento Frete
				//3=Simples Registro

				//GU5_TPCALC
				//1=Reentrega
				//2=Retorno
				//3=Servico

				dbSelectArea("GU5")
				GU5->( dbSetOrder(1) )
				GU5->( dbSeek(xFilial("GU5") + GWD->GWD_CDTIPO) )

				If GU5->GU5_EVENTO == '1'

					dbSelectArea("GWH")
					GWH->( dbSetOrder(2) )
					If GWH->( dbSeek(xFilial("GWH") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC ) )

					      While (GW1->GW1_FILIAL == xFilial("GW1")) .And. (GW1->GW1_NRDC == GWH->GWH_NRDC) ;
					      .And. (GW1->GW1_CDTPDC == GWH->GWH_CDTPDC) .And. (GW1->GW1_SERDC == GWH->GWH_SERDC) ;
					      .And. (GW1->GW1_EMISDC == GWH->GWH_EMISDC)

							   dbSelectArea("GWF")
							   GWF->( dbSetOrder(1) )
							   If GWF->( dbSeek(xFilial("GWF") + GWH->GWH_NRCALC) )

								//Calculo de Reentrega
								If GWF->GWF_TPCALC == '4' .And. GU5->GU5_TPCALC == '1'

									If Empty(GWF->GWF_NROCO)

										If nNrCalcRee == 0
											nNrCalcRee := Val(GWF->GWF_NRCALC)
								    	ElseIf nNrCalcRee >= Val(GWF->GWF_NRCALC)
								    		nNrCalcRee := Val(GWF->GWF_NRCALC)
								    	EndIf

								   	EndIf

								    nNrCalc := nNrCalcRee

								//Calculo de Serviço
								ElseIf GWF->GWF_TPCALC == '4' .And. GU5->GU5_TPCALC == '2'

									If Empty(GWF->GWF_NROCO)

										If nNrCalcSer == 0
											nNrCalcSer := Val(GWF->GWF_NRCALC)
								    	ElseIf nNrCalcSer >= Val(GWF->GWF_NRCALC)
								    		nNrCalcSer := Val(GWF->GWF_NRCALC)
								    	EndIf

								   	EndIf

								    nNrCalc := nNrCalcSer

								//Calculo de Retorno
								ElseIf GWF->GWF_TPCALC == '4' .And. GU5->GU5_TPCALC == '3'

									If Empty(GWF->GWF_NROCO)

										If nNrCalcRet == 0
											nNrCalcRet := Val(GWF->GWF_NRCALC)
								    	ElseIf nNrCalcRet >= Val(GWF->GWF_NRCALC)
								    		nNrCalcRet := Val(GWF->GWF_NRCALC)
								    	EndIf

								   	EndIf

								   	nNrCalc := nNrCalcRet

								EndIf

							  EndIf

							GWH->( dbSkip() )
							EndDo

							dbSelectArea("GWF")
							GWF->( dbSetOrder(1) )
							If GWF->( dbSeek(xFilial("GWF") + StrZero(nNrCalc, 8)) )
								//cRecCalc := GWF->( RecNo() )

								RecLock("GWF", .F.)
									GWF->GWF_NROCO := cNrOcorr
								MsUnlock("GWF")

							EndIf
					EndIf

				EndIf

				nNrCalcRee := 0
				nNrCalcRet := 0
				nNrCalcSer := 0
				nNrCalc := 0

				ConvLog:Add( Time() + " - " +  STR0012 ) //"Valores gravados: "
				ConvLog:Add( Time() + " - " +  Space(4) + "GWD_FILIAL : " + GWD->GWD_FILIAL )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWD_NROCO  : " + GWD->GWD_NROCO  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWD_CDMOT  : " + GWD->GWD_CDMOT  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWD_CDTIPO : " + GWD->GWD_CDTIPO )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWD_DSOCOR : " + GWD->GWD_DSOCOR )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWD_DSPROB : " + GWD->GWD_DSPROB )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWD_DSSOLU : " + GWD->GWD_DSSOLU )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWD_DTBAI  : " + Dtos(GWD->GWD_DTBAI  ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GWD_DTCRIA : " + Dtos(GWD->GWD_DTCRIA ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GWD_DTOCOR : " + Dtos(GWD->GWD_DTOCOR ))
				ConvLog:Add( Time() + " - " +  Space(4) + "GWD_HRBAI  : " + GWD->GWD_HRBAI  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWD_HRCRIA : " + GWD->GWD_HRCRIA )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWD_HROCOR : " + GWD->GWD_HROCOR )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWD_SIT    : " + GWD->GWD_SIT    )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWD_NMCONT : " + GWD->GWD_NMCONT )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWD_NMCLI  : " + GWD->GWD_NMCLI  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWD_USUCRI : " + GWD->GWD_USUCRI )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWD_USUBAI : " + GWD->GWD_USUBAI )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWD_QTPERN : " + Alltrim(Str(GWD->GWD_QTPERN )))
				ConvLog:Add( Time() + " - " +  Space(4) + "GWD_NRMOV  : " + GWD->GWD_NRMOV  )
				ConvLog:Add( Time() + " - " +  Space(4) + "GWD_CDPTCT : " + GWD->GWD_CDPTCT )
			Else
			   	ConvLog:Add( Time() + " - " +  STR0078 + cNrOcorr ) //"CHAVE DUPLICADA: Já existe 'Ocorrência' cadastrada com o número: "
			EndIf
		Endif

		//Conout(Time() + " - Importada Ocorrência: " + GWD->GWD_NROCO)

		(cAlias)->( dbSkip() )
	EndDo

Return NIL

Static Function writeTabSuf(cNomeTab, aCampos )
	Local cCodTabSuf
	Local nCountRecNo := 0
	Local nCountGVN := 0
	Private aTabSufFx := {}
	
	ProcRegua(0)
	IncProc("Gravando GVN [Tab. Suframa]")
	AddLogHeader("Gravando GVN [Tab. Suframa]")
	RelInicio()

	TabSufFaix("tab-suframa-faixa")
	
	(cAlias)->(dbGoTop())
	While !(cAlias)->( EOF() )
		nCountRecNo++
		cCodTabSuf := getContent( cNomeTab , "cod-tab-suframa")

	    dbSelectArea( "GVN" )
		dbSetOrder(1)
		If !dbSeek( xFilial( "GVN" ) + cCodTabSuf )
			nCountGVN++

			RecLock("GVN", .T.)
				GVN_FILIAL := xFilial("GVN")
				GVN_TABSUF := cCodTabSuf
				GVN_DESSUF := getContent( cNomeTab , "des-tab-suframa" )
				GVN_INIVIG := getContent( cNomeTab , "dat-ini-vigencia")
				GVN_FINVIG := getContent( cNomeTab , "dat-fim-vigencia")
			MsUnlock("GVN")

			GravaGVO( cCodTabSuf )

			AddLogRecord("GVN", {"GVN_FILIAL", "GVN_TABSUF", "GVN_DESSUF"}, 2)
		Else
			AddLogError("CHAVE DUPLIADA. Já existe 'Tabela Suframa' com o código: " + cCodTabSuf )
		EndIf

		GVN->(dbCloseArea())
		(cAlias)->( dbSkip() )
	EndDo

	Asize(aTabSufFx, 0)
	aTabSufFx := nil
	
	RelAdd("tab-suframa", "GVN", "Tabela Suframa", nCountGVN, nCountRecNo)

Return NIL

/*-----------------------------------------------------------------------------
// Grava GVO - Faixa Tabela Suframa
//----------------------------------------------------------------------------*/
Static Function GravaGVO( cCodTabSuf )

	Local nI   := 0
	Local nSeq := 0

	////conout( Time() + " - " + 'GravaGVO ' +  cCodTabSuf )

	For nI := 1 to Len(aTabSufFx)
		If 	aTabSufFx[nI][1] == cCodTabSuf
			nSeq ++

			dbSelectArea("GVO")
			dbSetOrder(1)
			If !dbSeek(xFilial("GVO") + cCodTabSuf + StrZero(nSeq,3) )
				RecLock("GVO",.T.)
					GVO->GVO_TABSUF := aTabSufFx[nI][1]
					GVO->GVO_SEQ    := StrZero(nSeq,3)
					GVO->GVO_VALINI := aTabSufFx[nI][2]
					GVO->GVO_VALFIN := aTabSufFx[nI][3]
					GVO->GVO_VALTAX := aTabSufFx[nI][4]
				MsUnLock("GVO")
			Endif
			GVO->(dbCloseArea())
		Endif
	Next nI

Return

/*-----------------------------------------------------------------------------
// Grava GWA - Movimento Contábil
//----------------------------------------------------------------------------*/
Static Function GravaGWA( cCodEstab , dDtEmis , cTpDoc , cNrDoc , cCdEsp , cFil , cEmisDf )

	Local nI
	Local nPos
	Local xAux
	Local cNumDoc
	Local nPos2
	Local nPos3
	Local cCgc := ""

	////conout( Time() + " - " + 'GravaGwa ' +  cCodEstab )

	If cTpDoc != "3"
		nPos2 := aScan( aCampos, {|x| x[1] == "cod-estabel"} )
		if nPos2 > 0
			cCodEstab := (cAlias)->&( aCampos[nPos2,2] )
		Else
			cCodEstab := ""
		Endif

		nPos3 := aScan(aEmitenteTr , {|x| x[2] == Alltrim(cEmisDf) })

		If nPos3 > 0
			cCgc := aEmitenteTr[nPos3][1]
		Endif
	Else
		cCgc := cEmisDf
	Endif

	IIf( ValType(cNrDoc) == "N" , cNrDoc := Str(cNrDoc) , )

	For nI := 1 to Len(aMovctTr)
		If aMovctTr[nI][1] == Dtos(dDtEmis) .And. aMovctTr[nI][2] == Alltrim(cCodEstab) .And. Alltrim(aMovctTr[nI][6]) == Alltrim(cCgc) .And. aMovctTr[nI][4] == Alltrim(cNrDoc)
			nPos := aScan(aEmitenteTr , {|x| x[1] == Alltrim(aMovctTr[nI][6])})

			If nPos > 0
				xAux := aEmitenteTr[nPos][1]
			Else
				xAux := ""
			Endif

			If cTpDoc == "1"
				If ValType(cNrDoc) == "C"
					cNumDoc := StrZEro(Val(cNrDoc),8)
				Else
					cNumDoc := StrZEro(cNrDoc,8)
				Endif
			Else
				cNumDoc := Alltrim(cNrDoc)
			Endif

	 		If cTpDoc == "1"
		 		aMovctTr[nI][5] := ""
		 	Endif

			dbSelectArea("GWA")
			dbSetOrder(1)
			If !dbSeek(xFilial("GWA") + PadR(cTpDoc,1) + PadR(cCdEsp,5) + PadR(cEmisDf,_CDEMIT) + PadR(aMovctTr[nI][5],5) + PadR(cNumDoc,16) + PadR(aMovctTr[nI][10],8) + PadR(Alltrim(Str(aMovctTr[nI][15])),10) + PadR(StrZero(aMovctTr[nI][14],3),3) )
		  		RecLock("GWA",.T.)
			  		GWA->GWA_SERIE  := aMovctTr[nI][5]
					GWA->GWA_CDEMIT := cEmisDf
					GWA->GWA_FILIAL := cFil
					GWA->GWA_CTACRE := aMovctTr[nI][7]
					GWA->GWA_CTADEB := aMovctTr[nI][8]
					GWA->GWA_DSHIST := aMovctTr[nI][9]
					GWA->GWA_DTEMIS := Stod(aMovctTr[nI][10])
					GWA->GWA_DTMOV  := dDtEmis
					GWA->GWA_DEMONS := aMovctTr[nI][12]
					GWA->GWA_TPMOV  := Alltrim(Str(aMovctTr[nI][13]))
					GWA->GWA_NRDOC  := cNumDoc
					GWA->GWA_SEQ    := StrZero(aMovctTr[nI][14],3)
					GWA->GWA_CDTRAN := Alltrim(Str(aMovctTr[nI][15]))
					GWA->GWA_TPDOC  := cTpDoc
					GWA->GWA_VLMOV  := aMovctTr[nI][16]
					IIf(aMovctTr[nI][17] == "1", GWA->GWA_SITCTB := "4", GWA->GWA_SITCTB := "1")
					GWA->GWA_CODLOT := ""
					GWA->GWA_CDESP  := cCdEsp
				MsUnLock("GWA")
			Endif
		Endif
		GWA->(dbCloseArea())

	Next nI
Return

/*-----------------------------------------------------------------------------
// Grava GWI - Componente do Cálculo do Frete
//----------------------------------------------------------------------------*/
Static Function GravaGWI( cCodEstab , cNrCalc , cSerie , nValor , cComp )

	Local nPos
	Local nPos2
	Local nPos3

	////conout( Time() + " - " + 'GravaGwi ' +  cCodEstab )

	nPos3 := aScan( aCampos, {|x| x[1] == "cod-estabel"} )
	if nPos3 > 0
		cFil := (cAlias)->&( aCampos[nPos3,2] )
	Else
		cFil := ""
	Endif

	nPos := aScan( aPreConCa , {|x| x[14] == Alltrim(cFil) .And.  x[1] == Alltrim(Str(cNrCalc)) .And. x[15] == Alltrim(cSerie)})

	If cNrCalc == 108
		nPos3 := 0
	Endif

	If nPos > 0
		nPos2 := aScan(aEmitentetr , {|x| x[1] == aPreConCa[nPos][3] })
		dbSelectArea("GWG")
		dbSetOrder(1)
		If dbSeek(xFilial("GWG") +  StrZero(Val(aPreConCa[nPos][1]),8) + aPreConCa[nPos][5] )
			dbSelectArea("GWI")
			dbSetOrder(1)
			If !dbSeek(xFilial("GWI") + StrZero(Val(aPreConCa[nPos][1]),8) + GWG->GWG_CDCLFR + GWG->GWG_CDTPOP + cComp )
				RecLock("GWI",.T.)
					GWI->GWI_FILIAL := cCodEstab
					GWI->GWI_NRCALC := StrZero(Val(aPreConCa[nPos][1]),8)
					GWI->GWI_CDCLFR := GWG->GWG_CDCLFR
					GWI->GWI_CDTPOP := GWG->GWG_CDTPOP
					GWI->GWI_CDCOMP := cComp
					GWI->GWI_VLFRET := nValor
					GWI->GWI_IDMIN  := POSICIONE("GUY",1,XFILIAL("GUY")+GWG->GWG_CDEMIT+GWG->GWG_NRTAB+GWG->GWG_NRNEG+cComp,"GUY_FREMIN")
					GWI->GWI_TOTFRE := "1"
				MsUnLock("GWI")
			Endif
		Endif
	Endif

Return


Static Function BuscaFat( cFilFat , cNrPref, cTranspFat )

	Local nPos
	Local nPos2

	nPos2 := aScan( aCampos, {|x| x[1] == "cod-estabel"} )
	if nPos2 > 0
		cFil := (cAlias)->&( aCampos[nPos2,2] )
	Else
		cFil := ""
	Endif

	////conout( Time() + " - " + 'BuscaFat ' +  cNrPref )

	nPos := aScan( aFatFrPrFa , {|x| x[1] == Alltrim(cFil) .And. x[2] == cNrPref } )

	If nPos > 0
		dbSelectArea("GW6")
		dbSetOrder(1)
		If dbSeek( xFilial("GW6") + PadR(cTranspFat, 14) + PadR( Upper( aFatFrPrFa[nPos][4] ) , 5 ) + PadR(Alltrim(aFatFrPrFa[nPos][5]), 16) + aFatFrPrFa[nPos][6] )

			GWJ->GWJ_EMIFAT := GW6->GW6_EMIFAT//getContent( cNomeTab , "cgc-transp"     )
			GWJ->GWJ_SERFAT := GW6->GW6_SERFAT
			GWJ->GWJ_NRFAT  := GW6->GW6_NRFAT
			GWJ->GWJ_DTEMFA := GW6->GW6_DTEMIS
			GWJ->GWJ_FILFAT := cFilFat

		Else
			dbSetOrder(1)
			If dbSeek( xFilial("GW6") + PadR(cTranspFat, 14) + PadR( Lower( aFatFrPrFa[nPos][4] ) , 5 ) + PadR(Alltrim(aFatFrPrFa[nPos][5]), 16) + aFatFrPrFa[nPos][6] )

				GWJ->GWJ_EMIFAT := GW6->GW6_EMIFAT//getContent( cNomeTab , "cgc-transp"     )
				GWJ->GWJ_SERFAT := GW6->GW6_SERFAT
				GWJ->GWJ_NRFAT  := GW6->GW6_NRFAT
				GWJ->GWJ_DTEMFA := GW6->GW6_DTEMIS
				GWJ->GWJ_FILFAT := cFilFat

			Endif
		Endif
	Endif

	GW6->(dbCloseArea())

Return

Static Function BuscaIss( cFilPreF , cEmiFat , cSerFat , cNrFat , dDtEmFa )
	Local nVlIss := 0

	////conout( Time() + " - " + 'BuscaIss ' +  cNrFat )

	dbSelectArea("GW3")
	dbSetOrder(8)
	dbSeek(xFilial("GW3") + cFilPreF + cEmiFat + cSerFat + cNrFat + Dtos(dDtEmFa) )
	While !Eof() .And. xFilial("GW3") == GW3->GW3_FILIAL .And. GW3->GW3_FILFAT == cFilPreF .And. GW3->GW3_EMIFAT == cEmiFat .And. GW3->GW3_SERFAT == cSerFat .And. GW3->GW3_NRFAT == cNrFat .And. Dtos(GW3->GW3_DTEMFA) == Dtos(dDtEmFa)
		If POSICIONE("GVT",1,XFILIAL("GVT")+GW3->GW3_CDESP,"GVT_TPIMP") == "2"
			nVlIss += GW3->GW3_VLIMP
		Endif
		dbSelectArea("GW3")
		dbSkip()
	EndDo
Return nVlIss

/*-----------------------------------------------------------------------------
// Grava GW4 - Relacionamento entre Documento de Frete e Documento de Carga
Não usado - Apenas consulta
//----------------------------------------------------------------------------*/
/*Static Function GravaGW4( cFil , cCdEsp , cEmisDf , cSerDf , cNrDf , dDtEmis )
Local nI
Local nPos
Local cCgc    := ""
Local xAux
Local nPosEmit

////conout( Time() + " - " + 'GravaGW4 ' +  cNrDf )

	/*If cCdEsp == cDocFrIcms
		xAux := "1"
	Else
		xAux := "2"
	Endif

	nPos := aScan(aEmitenteTr , {|x| x[2] == Alltrim(cEmisDf) })

	If nPos > 0
		cCgc := aEmitenteTr[nPos][1]
	Endif

	For nI := 1 to Len(aDocFrtNf)
		If aDocFrtNf[nI][1] == cCdEsp /*Val(xAux) .And. aDocFrtNf[nI][2] == cCgc .And. Upper(aDocFrtNf[nI][3]) == Upper(cSerDf) .And. aDocFrtNf[nI][4] == cNrDf .And. aDocFrtNf[nI][5] == dDtEmis
			nPosEmit := aScan(aEmitenteTr , {|x| x[1] == Alltrim(aDocFrtNf[nI][6]) })
			If nPosEmit > 0
			    dbSelectArea("GW1")
			    dbSetOrder(11)
			    If dbSeek(xFilial("GW1") + PadR(aDocFrtNf[nI][8],5) + Alltrim(Str(aDocFrtNf[nI][7])))
			    	RecLock("GW4" , .T.)
						GW4->GW4_FILIAL := cFil
						GW4->GW4_EMISDF := cEmisDf
						GW4->GW4_SERDF  := cSerDf
						GW4->GW4_NRDF   := cNrDf
						GW4->GW4_DTEMIS := Stod(dDtEmis)
						GW4->GW4_CDESP  := cDocFrIcms
						GW4->GW4_EMISDC := GW1->GW1_EMISDC
						GW4->GW4_NRDC   := GW1->GW1_NRDC
						GW4->GW4_SERDC  := GW1->GW1_SERDC
						GW4->GW4_TPDC	  := GW1->GW1_CDTPDC
					MsUnlock("GW4")
				Else
					If dbSeek(xFilial("GW1") + Upper(PadR(aDocFrtNf[nI][8],5)) + Alltrim(Str(aDocFrtNf[nI][7])))
				    	RecLock("GW4" , .T.)
							GW4->GW4_FILIAL := cFil
							GW4->GW4_EMISDF := cEmisDf
							GW4->GW4_SERDF  := cSerDf
							GW4->GW4_NRDF   := cNrDf
							GW4->GW4_DTEMIS := Stod(dDtEmis)
							GW4->GW4_CDESP  := cCdEsp
							GW4->GW4_EMISDC := GW1->GW1_EMISDC
							GW4->GW4_NRDC   := GW1->GW1_NRDC
							GW4->GW4_SERDC  := GW1->GW1_SERDC
							GW4->GW4_TPDC	:= GW1->GW1_CDTPDC
						MsUnlock("GW4")
					Endif
				Endif
			Endif
		Endif
	Next nI

	If (Posicione("GU3", 1, xFilial("GU3") + GW3->GW3_CDREM , "GU3_EMFIL") == "1" .And. ;
			 	   Posicione("GU3", 1, xFilial("GU3") + GW3->GW3_CDDEST, "GU3_EMFIL") == "1" )

		GW3->GW3_NATFRE := "4"

 	ElseIf (Posicione("GV5", 1, xFilial("GV5") + GW4->GW4_TPDC, "GV5_SENTID") != "1")

 		GW3->GW3_NATFRE := "0"

 	Else
 		If GW3->GW3_CRDPC == "1"
	 		GW3->GW3_NATFRE := "2"
	 	Else
	 		GW3->GW3_NATFRE := "3"
	 	EndIf
 	EndIf

Return*/

/*-----------------------------------------------------------------------------
// Grava GW3 - Dados da Fatura (GW6) no documento de frete - Não usado - Apenas consulta
//----------------------------------------------------------------------------*/
/*Static Function DadosFatura( cFil , cCdEsp , cEmisDf , cSerDf , cNrDf , dDtEmis, cCgc )

Local nPos
Local nPosEmi

////conout( Time() + " - " + 'DadosFAtura ' +  cNrDf )

/*If cCdEsp == cDocFrIcms
	cCdEsp := 1
Else
	cCdEsp := 2
Endif

//nPosEmi := aScan(aEmitenteTr , {|x| x[2] == Alltrim(cEmisDf) })

//If nPosEmi > 0
//	cCgc := aEmitenteTr[nPosEmi][1]
//Endif

nPos := aScan( aFatDocFrt , {|x| x[7] == cCdEsp .And. x[1] == cCgc .And. x[2] == cSerDf  .And. x[6] == cNrDf .And. x[5] == dDtEmis })

If nPos > 0
	GW3->GW3_FILFAT := cFil
	GW3->GW3_EMIFAT := cEmisDf
	GW3->GW3_SERFAT := aFatDocFrt[nPos][8]
	GW3->GW3_NRFAT  := aFatDocFrt[nPos][3]
	GW3->GW3_DTEMFA := Stod(aFatDocFrt[nPos][4])
Endif

Return*/

/*-----------------------------------------------------------------------------
// Grava GWH - relacionamento entre Pré Cálculo e Documento de Carga
 Não usado - Apenas consulta
//----------------------------------------------------------------------------*/
/*Static Function GravaGWH( cFil , cNrCalc )
Local nPos
Local nPos1
Local nPos2
Local cCdEmit
Local nI
Local nPos3

////conout( Time() + " - " + 'GravaGWH ' + Str( cNrCalc ) )

nPos3 := aScan( aCampos, {|x| x[1] == "cod-estabel"} )
if nPos3 > 0
	cFil := (cAlias)->&( aCampos[nPos3,2] )
Else
	cFil := ""
Endif

For nI := 1 to len(aPreConNf)
	If aPreConNf[nI][1] == Alltrim(cFil) .And. aPreConNf[nI][2] == Alltrim(Str(cNrCalc))
		nPos1 := aScan( aNfTr , {|x| x[1] == aPreConNf[nI][5] .And. x[2] == aPreConNf[nI][4] .And. x[3] == aPreConNf[nI][6]})
		If nPos1 > 0
			cCdEmit := verifEmit(aNfTr[nPos1][3])
		   //	nPos2 := aScan( aEmitentetr , {|x| x[1] ==  aNfTr[nPos1][3] } )
			//If nPos2 > 0
			  //	cCdEmit := aEmitentetr[nPos2][2]
				dbSelectArea("GW1")
				dbSetOrder(1)
				If dbSeek(xFilial("GW1") + PadR(aNfTr[nPos1][4],5) + PadR(cCdEmit,_CDEMIT) + PadR(aNfTr[nPos1][1],5) + PadR(aNfTr[nPos1][2],16) )
					dbSelectArea("GWH")
					dbSetOrder(1)
					If !dbSeek(xFilial("GWH") + StrZero(cNrCalc,8) + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC)
						RecLock("GWH",.T.)
							GWH->GWH_FILIAL := xFilial("GWH")
							GWH->GWH_SERDC  := GW1->GW1_SERDC
							GWH->GWH_EMISDC := GW1->GW1_EMISDC
							GWH->GWH_NRCALC := StrZero(cNrCalc,8)
							GWH->GWH_NRDC   := GW1->GW1_NRDC
							GWH->GWH_CDTPDC := GW1->GW1_CDTPDC
						MsUnLock("GWH")
					Endif
				Endif
			//Endif
		Endif
	Endif
Next nI

Return*/

/*-----------------------------------------------------------------------------
// Grava GWG - Tabela do Pré Cálculo
//----------------------------------------------------------------------------*/
Static Function GravaGWG( cFil , cNrCalc , cSerie )

	Local nI
	Local nPos
	Local nPos2
	Local nPos3
	Local cNrNeg
	Local nVlMerc := 0
	Local xAux

	////conout( Time() + " - " + 'GravaGWG ' +  Str( cNrCalc ) )

	nPos3 := aScan( aCampos, {|x| x[1] == "cod-estabel"} )
	If nPos3 > 0
		xAux := (cAlias)->&( aCampos[nPos3,2] )
	Else
		xAux := ""
	Endif

	nPos := aScan( aPreConCa , {|x| x[14] == Alltrim(xAux) .And.  x[1] == Alltrim(Str(cNrCalc)) .And. x[15] == Alltrim(cSerie)})

	If nPos > 0
		nPos2 := aScan(aEmitentetr , {|x| x[1] == aPreConCa[nPos][3] })
		If nPos2 > 0
		  	dbSelectArea("GV9")
			dbSetOrder(2)
			If dbSeek(xFilial("GV9") + PadR(aEmitentetr[nPos2][2],_CDEMIT) + PadR(aPreConCa[nPos][2],6) + PadR(aPreConCa[nPos][5],4) + PadR("",10) + aPreConCa[nPos][7])
				If !("." $ aPreConCa[nPos][13])
					If Len(aPreConCa[nPos][13]) > 9
						If Len(aPreConCa[nPos][13]) == 10
							nVlMerc	:= SubStr(aPreConCa[nPos][13],2,9)
						ElseIf Len(aPreConCa[nPos][13]) == 11
							nVlMerc	:= SubStr(aPreConCa[nPos][13],3,9)
						Endif
					Else
						nVlMerc	:= aPreConCa[nPos][13]
					Endif
				Else
					nVlMerc	:= aPreConCa[nPos][13]
				Endif

				dbSelectArea("GWG")
				dbSetOrder(1)
				If !dbSeek(xFilial("GWG") +  StrZero(Val(aPreConCa[nPos][1]),8) + aPreConCa[nPos][5] )
				    RecLock("GWG",.T.)
					    GWG->GWG_FILIAL := cFil//Filial
						GWG->GWG_CDFXTV := StrZero(Val(aPreConCa[nPos][4]),4)
						GWG->GWG_NRNEG  := GV9->GV9_NRNEG
						GWG->GWG_CDCLFR := aPreConCa[nPos][5]
						GWG->GWG_CDTPVC := aPreConCa[nPos][6]
						GWG->GWG_CDEMIT := aEmitentetr[nPos2][2]
						GWG->GWG_DTVALI := Stod(aPreConCa[nPos][7])
						GWG->GWG_NRCALC := StrZero(Val(aPreConCa[nPos][1]),8)
						GWG->GWG_NRROTA := StrZero(Val(aPreConCa[nPos][8]),3)
						GWG->GWG_NRTAB  := aPreConCa[nPos][2]
						GWG->GWG_QTM3   := Val(aPreConCa[nPos][ 9])
						GWG->GWG_QTPESO := Val(aPreConCa[nPos][10])
						GWG->GWG_PESCUB := Val(aPreConCa[nPos][11])
						GWG->GWG_QTITEM := Val(aPreConCa[nPos][12])
						GWG->GWG_VLMERC := Val(nVlMerc)
						GWG->GWG_CDTPOP := ""
					MsUnlock("GWG")
				Endif
			Else
				dbSelectArea("GVA")
				dbSetOrder(1)
				If dbSeek(xFilial("GVA") + PadR(aEmitentetr[nPos2][2],_CDEMIT) + PadR(aPreConCa[nPos][2],6) )
					dbSelectArea("GWG")
					dbSetOrder(1)
					If !dbSeek(xFilial("GWG") + StrZero(Val(aPreConCa[nPos][1]),8) + aPreConCa[nPos][5] )
					    RecLock("GWG",.T.)
						    GWG->GWG_FILIAL := cFil
							GWG->GWG_CDFXTV := StrZero(Val(aPreConCa[nPos][4]),4)
							GWG->GWG_NRNEG  := GV9->GV9_NRNEG
							GWG->GWG_CDCLFR := aPreConCa[nPos][5]
							GWG->GWG_CDTPVC := aPreConCa[nPos][6]
							GWG->GWG_CDEMIT := aEmitentetr[nPos2][2]
							GWG->GWG_DTVALI := Stod(aPreConCa[nPos][7])
							GWG->GWG_NRCALC := StrZero(Val(aPreConCa[nPos][1]),8)
							GWG->GWG_NRROTA := StrZero(Val(aPreConCa[nPos][8]),3)
							GWG->GWG_NRTAB  := aPreConCa[nPos][2]
							GWG->GWG_QTM3   := Val(aPreConCa[nPos][ 9])
							GWG->GWG_QTPESO := Val(aPreConCa[nPos][10])
							GWG->GWG_PESCUB := Val(aPreConCa[nPos][11])
							GWG->GWG_QTITEM := Val(aPreConCa[nPos][12])
							GWG->GWG_VLMERC := 0
							GWG->GWG_CDTPOP := ""
						MsUnlock("GWG")
					Endif
				ElseIf GWF->GWF_ORIGEM == "2"
					dbSelectArea("GWG")
					dbSetOrder(1)
					If !dbSeek(xFilial("GWG") + StrZero(Val(aPreConCa[nPos][1]),8) + aPreConCa[nPos][5] )
					    RecLock("GWG",.T.)
						    GWG->GWG_FILIAL := cFil
							GWG->GWG_CDFXTV := StrZero(Val(aPreConCa[nPos][4]),4)
							GWG->GWG_NRNEG  := "000000"
							GWG->GWG_CDCLFR := aPreConCa[nPos][5]
							GWG->GWG_CDTPVC := aPreConCa[nPos][6]
							GWG->GWG_CDEMIT := aEmitentetr[nPos2][2]
							GWG->GWG_DTVALI := Stod(aPreConCa[nPos][7])
							GWG->GWG_NRCALC := StrZero(Val(aPreConCa[nPos][1]),8)
							GWG->GWG_NRROTA := StrZero(Val(aPreConCa[nPos][8]),3)
							GWG->GWG_NRTAB  := aPreConCa[nPos][2]
							GWG->GWG_QTM3   := Val(aPreConCa[nPos][ 9])
							GWG->GWG_QTPESO := Val(aPreConCa[nPos][10])
							GWG->GWG_PESCUB := Val(aPreConCa[nPos][11])
							GWG->GWG_QTITEM := Val(aPreConCa[nPos][12])
							GWG->GWG_VLMERC := 0
							GWG->GWG_CDTPOP := ""
						MsUnlock("GWG")
					Endif
				Endif
			Endif
		Endif
	Endif

GWG->(dbCloseArea())

Return

/*Static Function SeqTrecho( cCodEstab , cNrCalc , cTransp )
 Não usado - Apenas consulta
/*Local nI
Local nPos
Local nPos1
Local nPos2
Local cCdEmit

////conout( Time() + " - " + 'SeqTrecho ' +  Str( cNrCalc ) )
nPos := aScan( aPreConNf , {|x| x[1] == cCodEstab .And. x[2] == Alltrim(Str(cNrCalc)) })
If nPos > 0
	nPos1 := aScan( aNfTr , {|x| x[1] == aPreConNf[nPos][5] .And. x[2] == aPreConNf[nPos][4] .And. x[3] == aPreConNf[nPos][6]})
	If nPos1 > 0
		nPos2 := aScan( aEmitentetr , {|x| x[1] ==  aNfTr[nPos1][3] } )

		If nPos2 > 0
			cCdEmit := aEmitentetr[nPos2][2]
			dbSelectArea("GW1")
			dbSetOrder(1)
			If dbSeek(xFilial("GW1") + PadR(aNfTr[nPos1][4],5) + PadR(cCdEmit,_CDEMIT) + PadR(aNfTr[nPos1][1],5) + PadR(aNfTr[nPos1][2],16) )

				dbSelectArea("GWU")
				dbSetOrder(1)
				dbSeek(xFilial("GWU") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC )
				While !Eof() .And. xFilial("GWU") == GWU->GWU_FILIAL .And. GWU->GWU_CDTPDC == GW1->GW1_CDTPDC .And. GWU->GWU_EMISDC == GW1->GW1_EMISDC .And. GW1->GW1_SERDC == GWU->GWU_SERDC .And. GWU->GWU_NRDC == GW1->GW1_NRDC
					If GWF->GWF_TRANSP == GWU->GWU_CDTRP
						return GWU->GWU_SEQ
					Endif
					dbSelectArea("GWU")
					dbSkip()
				EndDo
			/*Endif
		Endif
	Endif
Endif

Return ""*/

/*-----------------------------------------------------------------------------
// Grava GUZ - Faixa Entrega Tabela de Frete
//----------------------------------------------------------------------------*/
Static Function GravaGuz( cFil , cCdEmit , cNrTab , cCdClFr , cDtVali , cNeg )

	Local nPos := aScan( aEmitentetr , {|x| x[2] ==  Alltrim(cCdEmit) } )
	Local nI
	Local cCgc

	////conout( Time() + " - " + 'GravaGUZ ' +  cNrTab )

	If nPos > 0
	cCgc := aEmitentetr[nPos][1]

		For nI := 1 to Len(aGenerica)
			If Alltrim(aGenerica[nI][1]) == Alltrim(cCgc) .And. aGenerica[nI][2] == Alltrim(cNrTab) .And. aGenerica[nI][3] == Alltrim(cCdClFr) //.And. Stod(aGenerica[nI][4]) == cDtVali
				dbSelectArea("GUZ")
				dbSetOrder(1)
				If !dbSeek(xFilial("GUZ") + cCdEmit + cNrTab + cNeg + StrZero(Val(aGenerica[nI][5]),4) )
					RecLock("GUZ",.T.)
						GUZ->GUZ_FILIAL := cFil
						GUZ->GUZ_CDEMIT := cCdEmit
						GUZ->GUZ_NRTAB  := cNrTab
						GUZ->GUZ_NRNEG  := cNeg
						GUZ->GUZ_SEQFAI := StrZero(Val(aGenerica[nI][5]),4)
						GUZ->GUZ_VLFXFI := Val(aGenerica[nI][6])
						GUZ->GUZ_PCENTR := Val(aGenerica[nI][7])
						GUZ->GUZ_VLENTR	:= Val(aGenerica[nI][8])
					MsUnlock("GUZ")
				Endif
				GUZ->(dbCloseArea())
			Endif
		Next nI
	Endif

Return

Static Function PreConCalc( cNrCalc )

	Local nI
	Local nPos
	Local nPos2

	////conout( Time() + " - " + 'PreConCalc ' +  Str( cNrCalc )  )

	nPos := aScan( aPreConCa , {|x| x[1] == Alltrim(Str(cNrCalc)) })

	If nPos > 0
		nPos2 := aScan( aEmitentetr , {|x| x[1] ==  aPreConCa[nPos][3] })
		If nPos2 > 0
			dbSelectArea("GVA")
			dbSetOrder(1)
			If dbSeek(xFilial("GVA") + PadR(aEmitentetr[nPos2][2],_CDEMIT) + PadR(aPreConCa[nPos][2],6) )
				Return GVA->GVA_CDEMIT
			Endif
		Endif
	Endif

Return ""

Static Function PreFatCalc( cCodEstab , cNrCalc )

	Local nPos
	Local nPos2
	Local aPreFat := {}
	Local nI
	////conout( Time() + " - " + 'PreFatCalc ' +  Str( cNrCalc )  )


	For nI := 1 to len(aPreFatnf)
		If aPreFatnf[nI][1] == Alltrim(cCodEstab) .And. aPreFatnf[nI][2] == Alltrim(Str(cNrCalc))
			AAdd( aPreFat, aPreFatnf[nI][5])

			xAux1 := aScan( aColsFil , { |x| x[1] == Alltrim( aPreFatnf[nI][4] ) } )
			If xAux1 > 0
				AAdd( aPreFat, aColsFil[xAux1][2] )
			Else
			    AAdd( aPreFat, "" )
			Endif
		endif
	next nI

/*	nPos := aScan( aPreConNf , {|x| x[1] == Alltrim(cCodEstab) .And. x[2] == Alltrim(Str(cNrCalc)) })

	If nPos > 0
		nPos2 := aScan( aPreFatnf , {|x| x[1] == aPreConNf[nPos][1] .And. x[2] == aPreConNf[nPos][2] })
		If nPos2 > 0
			If nPosVetor == 4
				Return aPreFatnf[nPos2][5]
			Else
				xAux1 := aScan( aColsFil , { |x| x[1] == Alltrim( aPreFatnf[nPos2][4] ) } )

				If xAux1 > 0
					Return aColsFil[xAux1][2]
				Else
					Return ""
				Endif
			Endif
		Else
			Return ""
		Endif
	Else
		Return ""
	Endif */

Return aPreFat

/*-----------------------------------------------------------------------------
// Grava GW8 - Itens do Documento de Carga - Não usado - Apenas consulta
//----------------------------------------------------------------------------*/
/*Static Function GravaGw8( cFil , cEmisDc , cSerDc , cNrDc , cCdTpDc)
Local nI
//Local cCgc := ""
Local nPos
Local nSeq := 0
Local xAuxVl
Local xAuxQt
Local nPosItem
Local cCampo := "GW8_VALOR"

////conout( Time() + " - " + 'GravaGW8 ' +  cNrDc )

/*nPos := aScan( aEmitentetr , {|x| x[2] ==  Alltrim(cEmisDc) })

If nPos > 0
	cCgc := aEmitentetr[nPos][1]
Endif

For nI := 1 to Len(aItensCli)
	If aItensCli[nI][1] + aItensCli[nI][2] + aItensCli[nI][3] == Alltrim(cCgcRemNf) + Alltrim(cSerDc) + Alltrim(cNrDc)

		////conout( Time() + " - " + 'Incremento ' +  cNrDc )
		nSeq ++

		nPosItem := aScan( aProdCli, { |x| x[2] ==  aItensCli[nI][4]  } )

		dbSelectArea("GW8")
		dbSetOrder(2)
		If !dbSeek(cFil + cCdTpDc + cEmisDc + cSerDc + cNrDc + StrZero(nSeq,5))

			//conout( Time() + " - " + 'DbSeek ' +  cNrDc )
			If Len(aItensCli[nI][09]) > 7 .And. !("." $ aItensCli[nI][09])
				xAuxQt := SubStr(aItensCli[nI][09],2,7)
			Else
				xAuxQt := aItensCli[nI][09]
			Endif

			If Len(aItensCli[nI][10]) > 7 .And. !("." $ aItensCli[nI][10])
				xAuxVl := SubStr(aItensCli[nI][10],2,7)
			Else
				xAuxVl := aItensCli[nI][10]
			Endif

			////conout( Time() + " - " + 'RecLock ' +  cNrDc )
			RecLock("GW8",.T.)
				GW8->GW8_FILIAL := cFil
				GW8->GW8_EMISDC := cEmisDc
				GW8->GW8_SERDC  := cSerDc
				GW8->GW8_NRDC   := cNrDc
				GW8->GW8_ITEM   := aItensCli[nI][4]
				GW8->GW8_DSITEM := aItensCli[nI][5]
		 		GW8->GW8_VOLUME := Val(aItensCli[nI][6])
		 		GW8->GW8_PESOR  := Val(aItensCli[nI][7])
		 		GW8->GW8_PESOC  := Val(aItensCli[nI][8])
		 		GW8->GW8_QTDE   := Val(xAuxQt)
				GW8->GW8_VALOR  := TratValor(cCampo, Val(xAuxVl))
				GW8->GW8_INFO1  := SubStr(aItensCli[nI][11],1,5)
				GW8->GW8_TRIBP  := SubStr(aItensCli[nI][11],7,1)
				GW8->GW8_INFO2  := ""
				GW8->GW8_INFO3  := ""
				GW8->GW8_INFO4  := ""
				GW8->GW8_INFO5  := ""
				GW8->GW8_CDTPDC := cCdTpDc
				GW8->GW8_RATEIO := "1"
				GW8->GW8_SEQ    := StrZero(nSeq,5)
				GW8->GW8_TPITEM := ""
				GW8->GW8_CDCLFR := If(nPosItem > 0 , aProdCli[nPosItem][3] , "")
			MsUnlock("GW8")
		Endif
	Endif
Next nI
////conout( Time() + " - " + 'Retorno - Fim ' +  cNrDc )

Return*/

/*-----------------------------------------------------------------------------
// Grava GWB - Unitizadores do Documento de Carga - Não usado - Apenas consulta
//----------------------------------------------------------------------------*/
/*Static Function GravaGwb( cFil , cEmisDc , cSerDc , cNrDc, cCdTpDc )
Local nI
//Local cCgc
//Local nPos

////conout( Time() + " - " + 'GravaGWB ' +  cNrDc )

/*nPos := aScan( aEmitentetr , {|x| x[2] ==  Alltrim(cEmisDc) })

If nPos > 0
	cCgc := aEmitentetr[nPos][1]
Endif

For nI := 1 to Len(aNrFisEmb)
	If aNrFisEmb[nI][1] + aNrFisEmb[nI][2] + aNrFisEmb[nI][3] == Alltrim(cCgcRemNf) + Alltrim(cNrDc) + Alltrim(cSerDc)
		dbSelectArea("GWB")
		dbSetOrder(2)
		If !dbSeek( cFil + cCdTpDc + cEmisDc + cSerDc + cNrDc + aNrFisEmb[nI][4] )
			RecLock("GWB",.T.)
				GWB->GWB_FILIAL := cFil
				GWB->GWB_EMISDC := cEmisDc
				GWB->GWB_NRDC   := cNrDc
				GWB->GWB_SERDC  := cSerDc
				GWB->GWB_CDTPDC := cCdTpDc
				GWB->GWB_CDUNIT := aNrFisEmb[nI][4]
				GWB->GWB_QTDE   := Val(aNrFisEmb[nI][5])
			MsUnlock("GWB")
		Endif
	Endif
Next nI

Return*/

/*-----------------------------------------------------------------------------
// Grava GWU - Trechos do documento de carga
//----------------------------------------------------------------------------*/
Static Function GravaGwu( cFil , cEmisDc , cNrDc , cSerDc , cCdTpDc , cNrCid , cTransp , dDtPrev , cHrPrev , dDtEntre , cHrEntre , cSeq , nFrtPago)

////conout( Time() + " - " + 'GravaGWU ' +  cNrDc )

    dbSelectArea("GWU")
    dbSetOrder(1)
    If !dbSeek(cFil + cCdTpDc + cEmisDc + cSerDc + cNrDc + cSeq )
		RecLock("GWU",.T.)
			GWU->GWU_FILIAL := cFil
			GWU->GWU_CDTPDC := cCdTpDc
			GWU->GWU_EMISDC := cEmisDc
			GWU->GWU_SEQ    := cSeq
			GWU->GWU_SERDC  := cSerDc
			GWU->GWU_NRDC   := padNrDc(cNrDc)
			GWU->GWU_CDTRP  := cTransp
			IIf(ValType(cNrCid) == "N" , GWU->GWU_NRCIDD := Alltrim(Str(cNrCid)) , GWU->GWU_NRCIDD := cNrCid )
			GWU->GWU_CDTPVC := ""
			GWU->GWU_PAGAR  := "1"
			GWU->GWU_DTPENT := dDtPrev
			GWU->GWU_HRPENT := cHrPrev
			GWU->GWU_DTENT  := dDtEntre
			GWU->GWU_HRENT  := cHrEntre

			If Alltrim(nFrtPago) == "2"
				GWU->GWU_PAGAR  := "2"
			EndIf
		MsUnlock("GWU")

		GWU->(dbCloseArea())

		ConvLog:Add( Time() + " - " +  Space(4) + "GWU_FILIAL: " + GWU->GWU_FILIAL )
		ConvLog:Add( Time() + " - " +  Space(4) + "GWU_CDTPDC: " + GWU->GWU_CDTPDC )
		ConvLog:Add( Time() + " - " +  Space(4) + "GWU_EMISDC: " + GWU->GWU_EMISDC )
		ConvLog:Add( Time() + " - " +  Space(4) + "GWU_SEQ: " + GWU->GWU_SEQ )
		ConvLog:Add( Time() + " - " +  Space(4) + "GWU_SERDC: " + GWU->GWU_SERDC )
		ConvLog:Add( Time() + " - " +  Space(4) + "GWU_NRDC: " + GWU->GWU_NRDC )
		ConvLog:Add( Time() + " - " +  Space(4) + "GWU_CDTRP: " + GWU->GWU_CDTRP )
		ConvLog:Add( Time() + " - " +  Space(4) + "GWU_CDTPVC: " + GWU->GWU_CDTPVC )
		ConvLog:Add( Time() + " - " +  Space(4) + "GWU_PAGAR: " + GWU->GWU_PAGAR )
		ConvLog:Add( Time() + " - " +  Space(4) + "GWU_DTPENT: " + DToS(GWU->GWU_DTPENT) )
		ConvLog:Add( Time() + " - " +  Space(4) + "GWU_NRCIDD: " + GWU->GWU_NRCIDD )
		ConvLog:Add( Time() + " - " +  Space(4) + "GWU_HRPENT: " + GWU->GWU_HRPENT )
		ConvLog:Add( Time() + " - " +  Space(4) + "GWU_DTENT: " + DToS(GWU->GWU_DTENT) )
		ConvLog:Add( Time() + " - " +  Space(4) + "GWU_HRENT: " + GWU->GWU_HRENT )

	Else
		ConvLog:Add( Time() + " - " +  Space(4) + "Já existe trecho cadastrado na nota." )
	Endif

Return

/*-----------------------------------------------------------------------------
// Grava GVB - Componente da Tabela Vínculo
//----------------------------------------------------------------------------*/
Static Function GravaGVB( cCdemit , cNrtab , cCdcomp , nVlmult , nVladic )

	If(nVlmult == Nil , nVlmult := 0 , nVlmult := Val(nVlmult))
	If(nVladic == Nil , nVladic := 0 , nVladic := Val(nVladic))

	 ////conout( Time() + " - " + 'GravaGVB ' +  cNrtab )

	dbSelectArea("GVB")
	dbSetOrder(1)
	If !dbSeek(xFilial("GVB") + PadR(cCdemit,_CDEMIT) + PadR(cNrtab,6) + PadR(cCdcomp,20) )
		RecLock("GVB",.T.)
			GVB->GVB_FILIAL := xFilial("GVB")
			GVB->GVB_CDEMIT := cCdemit
			GVB->GVB_NRTAB  := cNrtab
			GVB->GVB_CDCOMP := cCdcomp
			GVB->GVB_VLMULT := nVlmult
			GVB->GVB_VLADIC := nVladic
		MsUnlock("GVB")

		GVB->(dbCloseArea())

	Endif

Return

/*-----------------------------------------------------------------------------
// Grava GV6 - Tarifa da Tabela de Frete
//----------------------------------------------------------------------------*/
Static Function GravaGv6( cFil , cCdEmit , cNrTab , cNrNeg , cTpLota , cCdClFr , cIdPedagio , dDataValid )
	Local nI, nK
	Local cCgc
	Local cCdFxTv
	Local aSalvaAlias := cAlias
	Local nConsUn //Tf-prod-faixa.id-faixa-unid

	////conout( Time() + " - " + 'GravaGV6 ' +  cCdEmit )

	IIf(aScan( aCampos, {|x| x[1] ==  "cgc"}) > 0 , cCgc := AllTrim((cAlias)->&( aCampos[ aScan( aCampos, {|x| x[1] ==  "cgc"} ) ,2] )) , cCgc := "" )

	If cTpLota == "1"
		For nI := 1 To Len(aTfValores)
			If aTfValores[nI][1] + aTfValores[nI][2] + aTfValores[nI][3] + aTfValores[nI][4] == Alltrim(cCgc) + Alltrim(cNrTab) + Alltrim(cCdClFr) + Dtos(dDataValid)
				dbSelectArea("GV6")
				dbSetOrder(1)
				If !dbSeek(xFilial("GV6") + cCdEmit + cNrTab + cNrNeg + StrZero(Val(aTfValores[nI][8]),4) +  StrZero(Val(aTfValores[nI][9]),3)  )
					RecLock("GV6",.T.)
						GV6->GV6_FILIAL := cFil
						GV6->GV6_CDEMIT := cCdEmit
						GV6->GV6_NRTAB  := cNrTab
						GV6->GV6_NRNEG  := cNrNeg
						GV6->GV6_CDFXTV := StrZer(Val(aTfValores[nI][8]),4)
						GV6->GV6_NRROTA := StrZer(Val(aTfValores[nI][9]),3)
						IIf(!Empty(aTfValores[nI][10]) , GV6->GV6_DTATU := STOD(aTfValores[nI][10]) , GV6->GV6_DTATU := STOD("  /  /  "))
						GV6->GV6_HRATU  :=aTfValores[nI][11]
						IIf(aTfValores[nI][12] == "1", GV6->GV6_CONSPZ := "1" , GV6->GV6_CONSPZ := "2" )
						IIf(aTfValores[nI][13] == "1", GV6->GV6_TPPRAZ := "2" , GV6->GV6_TPPRAZ := "1" )
				   		GV6->GV6_USUATU := aTfValores[nI][14]
						GV6->GV6_QTPRAZ := Val(aTfValores[nI][15])
						GV6->GV6_QTMIN  := Val(aTfValores[nI][16])
						GV6->GV6_FRMIN  := Val(aTfValores[nI][5] )
						If Val(aTfValores[nI][18]) > 0
							GV6->GV6_COMFRG := cCompGrnt
						Else
							GV6->GV6_COMFRG := ""
						Endif
						IIf(aTfValores[nI][17] == "1", GV6->GV6_CONTPZ := "2" , GV6->GV6_CONTPZ := "1" )

					MsUnlock("GV6")

					For nK := 1 To Len(aTfProdFai)

						If aTfProdFai[nK][1] + aTfProdFai[nK][2] + aTfProdFai[nK][3] + aTfProdFai[nK][4] + aTfProdFai[nK][5] == Alltrim(cCgc) + Alltrim(cNrTab) + Alltrim(cCdClFr) + Dtos(dDataValid) + aTfValores[nI][8]

							nConsUn := aTfProdFai[nK][6]

						EndIf

					Next nK

			  			If aTfValores[nI][19] > 0
				   			If !Empty(cCompFrUn)
				   				If Alltrim(nConsUn) == '1'
									GravaGv1( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompFrUn , aTfValores[nI][19])
								Else
									GravaGv1( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompFrUn , 0 , 0 , aTfValores[nI][19])
								EndIf

								GravaGuc( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompFrUn )

					   		Endif
				   		Endif

				   		If aTfValores[nI][20] > 0
					   		If !Empty(cCompPcVl   )
								GravaGv1( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompPcVl , , aTfValores[nI][20])
								GravaGuc( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompPcVl)
					   		Endif
				   		Endif

				   		If aTfValores[nI][21] > 0
					   		If !Empty(cCompTxSf   )
						   		GravaGv1( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompTxSf , , , aTfValores[nI][21])
								GravaGuc( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompTxSf)
					   		Endif
				   		Endif

				   		If aTfValores[nI][22] > 0
					   		If !Empty(cCompTxItr  )
						   		GravaGv1( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompTxItr , , , aTfValores[nI][22])
								GravaGuc( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompTxItr)
					   		Endif
				   		Endif

				   		If aTfValores[nI][23] > 0
					   		If !Empty(cCompTxDe   )
						   		GravaGv1( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompTxDe  , , , aTfValores[nI][23])
								GravaGuc( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompTxDe)
					   		Endif
				   		Endif

				   		If aTfValores[nI][24] > 0
					   		If !Empty(cCompTxCrtc )
						   		GravaGv1( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompTxCrtc  , , , aTfValores[nI][24])
								GravaGuc( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompTxCrtc)
					   		Endif
				   		Endif

				   		If aTfValores[nI][25] > 0
					   		If !Empty(cCompTxCol  )
						   		GravaGv1( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompTxCol  , , , aTfValores[nI][25])
								GravaGuc( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompTxCol)
					   		Endif
				   		Endif

				   		If aTfValores[nI][26] > 0 .Or. aTfValores[nI][27] > 0
				   			If !Empty(cCompGris   )
						   		GravaGv1( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompGris  , , aTfValores[nI][26] , , aTfValores[nI][27])
								GravaGuc( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompGris)
					   		Endif
				   		Endif

				   		If aTfValores[nI][28] > 0 .Or. aTfValores[nI][29] > 0
					   		If !Empty(cCompPeda   )
					   			//3 Pedágio por fração de peso //Pedagio variável
								//4 Pedágio por unidade //Pedagio Fixo
						   		//Pedágio por fração de peso
					   			If cIdPedagio == "3" .Or. (Alltrim(Str(aTfValores[nI][28])) != "0" .And. Alltrim(Str(aTfValores[nI][31])) != "0")
							   		//GravaGv1( cFil          , cCdemit         , cNrtab        , cNrneg         , cCdfxtv         , cNrrota        , cCdcomp    , nVlunin            , nPcnorm , nVlFixn , nVlMinn            , nVlFrac )
							   		GravaGv1( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompPeda  , aTfValores[nI][28] ,           ,          , aTfValores[nI][29] , aTfValores[nI][31] )
									GravaGuc( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompPeda)
									conout("CdEmit - " + GV6->GV6_CDEMIT + " - NrTab " + GV6->GV6_NRTAB +  " - NrNeg " + GV6->GV6_NRNEG + " - CdFxTv " + GV6->GV6_CDFXTV + " - NrRota " + GV6->GV6_NRROTA )
									conout("VLPEDAGIO" + str(aTfValores[nI][28]))
									conout("VLPEDAGIOM" + str(aTfValores[nI][29]))
									conout("VLTXENTREG" + str(aTfValores[nI][30]))
									conout("QTFAIXA" + str(aTfValores[nI][31]))
						   		
						   		//Pedágio por unidade - Fixo
					   			Elseif cIdPedagio == "4" .Or. (Alltrim(Str(aTfValores[nI][29])) == "0" .And. Alltrim(Str(aTfValores[nI][31])) == "0")
					   				//GravaGv1( cFil          , cCdemit         , cNrtab        , cNrneg         , cCdfxtv         , cNrrota        , cCdcomp    , nVlunin , nPcnorm , nVlFixn                                                               , nVlMinn , nVlFrac )
					   				GravaGv1( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompPeda  ,          ,           ,IIf( aTfValores[nI][28] > 0 , aTfValores[nI][28] , aTfValores[nI][29] ))
									GravaGuc( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompPeda)
									conout("CdEmit - " + GV6->GV6_CDEMIT + " - NrTab " + GV6->GV6_NRTAB +  " - NrNeg " + GV6->GV6_NRNEG + " - CdFxTv " + GV6->GV6_CDFXTV + " - NrRota " + GV6->GV6_NRROTA )
									conout("VLPEDAGIO" + str(aTfValores[nI][28]))
									conout("VLPEDAGIOM" + str(aTfValores[nI][29]))
									conout("VLTXENTREG" + str(aTfValores[nI][30]))
									conout("QTFAIXA" + str(aTfValores[nI][31]))								
								
								Endif
					   		Endif
				   		Endif

				   		If aTfValores[nI][30] > 0
					   		If !Empty(cCompTxEnt  )
								GravaGv1( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompTxEnt  , , , aTfValores[nI][30])
								GravaGuc( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompTxEnt)
					   		Endif
				   		Endif

				Endif
			Endif
		Next nI
	Else
		For nI := 1 to Len(aTfValVei)
			If aTfValVei[nI][1] + aTfValVei[nI][2] + aTfValVei[nI][3] == Alltrim(cCgc) + Alltrim(cNrTab) + Alltrim(cCdClFr)
				dbSelectArea("GV7")
				dbSetOrder(2)
				If dbSeek(xFilial("GV7") + PadR(cCdEmit,_CDEMIT) + PadR(cNrTab,6) + PadR(cNrNeg,6) + PadR(aTfValVei[nI][16],10) )
					cCdFxTv := GV7->GV7_CDFXTV
				Else
					cCdFxTv := ""
				Endif

				dbSelectArea("GV6")
				dbSetOrder(1)
				If !dbSeek(xFilial("GV6") + PadR(cCdEmit,_CDEMIT) + PadR(cNrTab,6) + PadR(cNrNeg,6) + PadR(cCdFxTv,4) + PadR(StrZer(Val(aTfValVei[nI][13]),3),9) )
					RecLock("GV6",.T.)
						GV6->GV6_FILIAL := cFil
						GV6->GV6_NRTAB  := cNrTab
						GV6->GV6_CDEMIT := cCdEmit
						GV6->GV6_NRNEG  := cNrNeg
						IIf(aTfValVei[nI][6] == "1", GV6->GV6_CONSPZ := "1" , GV6->GV6_CONSPZ := "2" )
						IIf(aTfValVei[nI][6] == "1", GV6->GV6_TPPRAZ := "1"  , GV6->GV6_TPPRAZ := "2" )
						GV6->GV6_QTPRAZ := Val(aTfValVei[nI][7])
						IIf(aTfValVei[nI][9] == "1", GV6->GV6_CONTPZ := "2" , GV6->GV6_CONTPZ := "1" )
						IIf(!Empty(aTfValVei[nI][10]) , GV6->GV6_DTATU := STOD(aTfValVei[nI][10]) , GV6->GV6_DTATU := STOD("  /  /  "))
						GV6->GV6_HRATU  := aTfValVei[nI][11]
						GV6->GV6_USUATU := aTfValVei[nI][12]
						GV6->GV6_NRROTA := StrZer(Val(aTfValVei[nI][13]),3)
						GV6->GV6_CDFXTV := cCdFxTv
						If Val(aTfValVei[nI][17]) > 0
							GV6->GV6_COMFRG := cCompGrnt
						Else
							GV6->GV6_COMFRG :=  ""
						Endif
						GV6->GV6_QTMIN := Val(SubStr(aTfValVei[nI][15],25,15))
						GV6->GV6_FRMIN := Val(SubStr(aTfValVei[nI][15],81,16))
					MsUnlock("GV6")

				   	If aTfValVei[nI][18] > 0
			   			If !Empty(cCompFrUn   )
							GravaGv1( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompFrUn  , aTfValVei[nI][18] )
							GravaGuc( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompFrUn )
				   		Endif
			   		Endif

				   	If aTfValVei[nI][19] > 0
				   		If !Empty(cCompPcVl   )
							GravaGv1( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompPcVl , , aTfValVei[nI][19] )
							GravaGuc( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompPcVl )
				   		Endif
			   		Endif

			   		If aTfValVei[nI][20] > 0
				   		If !Empty(cCompTxSf )
					   		GravaGv1( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompTxSf , , , aTfValVei[nI][20])
							GravaGuc( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompTxSf )
				   		Endif
			   		Endif

			   		If aTfValVei[nI][21] > 0
				   		If !Empty(cCompTxEnt  )
							GravaGv1( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompTxEnt  , , , aTfValVei[nI][21])
							GravaGuc( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompTxEnt )
				   		Endif
			   		Endif
			   	  	If aTfValVei[nI][22] > 0
				   		If !Empty(cCompTxPer  )
							GravaGv1( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompTxPer  , , , aTfValVei[nI][22] )
							GravaGuc( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompTxPer )
						Endif
					Endif
	   				If aTfValVei[nI][23] > 0
				   		If !Empty(cCompVlVei  )
							GravaGv1( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompVlVei  , , , aTfValVei[nI][23] )
							GravaGuc( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompVlVei )
						Endif
					Endif

					If aTfValVei[nI][24] > 0 .Or. aTfValVei[nI][25] > 0
						If !Empty( cCompPeda )
							If cIdPedagio == "3"
						   		GravaGv1( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompPeda  , aTfValVei[nI][24] ,  ,  , aTfValVei[nI][25] , aTfValVei[nI][26] )
								GravaGuc( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompPeda)
				   			Elseif cIdPedagio == "4"
						   		GravaGv1( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompPeda  , IIf( aTfValVei[nI][24] > 0 , aTfValVei[nI][24] , aTfValVei[nI][25] ))
								GravaGuc( GV6->GV6_FILIAL , GV6->GV6_CDEMIT , GV6->GV6_NRTAB , GV6->GV6_NRNEG , GV6->GV6_CDFXTV , GV6->GV6_NRROTA , cCompPeda)
							Endif
						Endif
					Endif
					//conout( Time() + " - " + 'Emitente: ' + cCdEmit + ' Tabela: ' + cNrTab + ' Negociacao: ' + cNrNeg + ' Faixa: ' + GV6->GV6_CDFXTV + ' Rota: ' +  GV6->GV6_NRROTA )

				Endif
			Endif

		Next nI
	Endif

	cAlias := aSalvaAlias

Return

/*-----------------------------------------------------------------------------
// Grava GUC - Tarifa x Emitente
//----------------------------------------------------------------------------*/
Static Function GravaGuc(cFil , cCdemit , cNrtab , cNrneg , cCdfxtv , cNrrota , cCdComp )

	Local cCgc
	Local nI
	Local xValue := ""

	////conout( Time() + " - " + 'GravaGUC ' +  cCdEmit )

	IIf(aScan( aCampos, {|x| x[1] ==  "cgc"}) > 0 , cCgc := AllTrim((cAlias)->&( aCampos[ aScan( aCampos, {|x| x[1] ==  "cgc"} ) ,2] )) , cCgc := "" )

	For nI := 1 to Len(aAdicClien)
		If aAdicClien[nI][1] == cCgc

			nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( aAdicClien[nI][2] ) } )

			IIf(nNovoPos > 0 ,	xValue := aEmitentetr[nNovoPos][2] , xValue := "")

			dbSelectArea("GUC")
			dbSetOrder(1)
			If !dbSeek(xFilial("GUC") + cCdemit + cNrtab + cNrneg + cCdfxtv + cNrrota + cCdComp + xValue )
				RecLock("GUC",.T.)
					GUC->GUC_FILIAL := cFil
					GUC->GUC_CDEMIT := cCdemit
					GUC->GUC_NRTAB  := cNrtab
					GUC->GUC_NRNEG  := cNrneg
					GUC->GUC_CDFXTV := cCdfxtv
					GUC->GUC_NRROTA := cNrrota
					GUC->GUC_CDCOMP := cCdComp
					GUC->GUC_EMICOM := xValue
					GUC->GUC_VLFIXN := aAdicClien[nI][3]
					GUC->GUC_PCNORM := aAdicClien[nI][4]
					GUC->GUC_VLUNIN := 0
					GUC->GUC_VLFRAC := 0
					GUC->GUC_VLMINN := 0
					GUC->GUC_PCLIM  := 0
					GUC->GUC_VLLIM  := 0
					GUC->GUC_VLFIXE := 0
					GUC->GUC_PCEXTR := 0
					GUC->GUC_VLUNIE := 0
					GUC->GUC_CALCEX := "1"
				MsUnlock("GUC")
				//conout( Time() + " - " + 'Emitente: ' + cCdEmit + ' Tabela: ' + cNrTab + ' Negociacao: ' + cNrNeg + ' Faixa: ' + cCdfxtv + ' Rota: ' +  cNrrota + ' Componente: ' + cCdcomp)

			Endif

		Endif

	Next nI

	GUC->(dbCloseArea())

Return

/*-----------------------------------------------------------------------------
// Grava GV1 - Componente Tarifa Tabela de Frete
//----------------------------------------------------------------------------*/
Static Function GravaGv1( cFil , cCdemit , cNrtab , cNrneg , cCdfxtv , cNrrota , cCdcomp , nVlunin , nPcnorm , nVlFixn , nVlMinn , nVlFrac )

	Default nVlunin  := 0
	Default nPcnorm  := 0
	Default nVlFixn  := 0
	Default nVlMinn  := 0
	Default nVlFrac  := 0

	////conout( Time() + " - " + 'GravaGV1 ' +  cCdEmit )

	dbSelectArea("GV1")
	dbSetOrder(1)
	If !dbSeek(xFilial("GV1") + cCdemit + cNrtab + cNrneg + cCdfxtv + cNrrota + cCdcomp )
		RecLock("GV1",.T.)
			GV1->GV1_FILIAL := cFil
			GV1->GV1_CDEMIT := cCdemit
			GV1->GV1_NRTAB  := cNrtab
			GV1->GV1_NRNEG  := cNrneg
			GV1->GV1_CDFXTV := cCdfxtv
			GV1->GV1_NRROTA := cNrrota
			GV1->GV1_CDCOMP := cCdcomp
			GV1->GV1_VLFIXN := nVlFixn
			GV1->GV1_PCNORM := nPcnorm
			GV1->GV1_VLUNIN := nVlunin
			GV1->GV1_VLFRAC := nVlFrac
			GV1->GV1_VLMINN := nVlMinn
			GV1->GV1_VLLIM  := 0
			GV1->GV1_VLFIXE := 0
			GV1->GV1_PCEXTR := 0
			GV1->GV1_VLUNIE := 0
			GV1->GV1_CALCEX := "1"
		MsUnlock("GV1")
	Endif

	GV1->(dbCloseArea())

Return

/*-----------------------------------------------------------------------------
// Grava GV7 - Faixa\Tipo Veículo Tabela de Frete
//----------------------------------------------------------------------------*/
Static Function GravaGv7(cFil , cCdEmit , cNrTab , cNrNeg , cTpLota , cCdProd)

	Local cCgc
	Local aSalvaAlias := cAlias
	Local nI
	Local nSeq := 1

	IIf(aScan( aCampos, {|x| x[1] ==  "cgc"}) > 0 , cCgc := AllTrim((cAlias)->&( aCampos[ aScan( aCampos, {|x| x[1] ==  "cgc"} ) ,2] )) , cCgc := "" )

	If cTpLota == "1"
		For nI := 1 to Len(aTfProdFx)
			If aTfProdFx[nI][5]	== cCgc .And. aTfProdFx[nI][8] == Alltrim(cNrTab) .And. aTfProdFx[nI][3] == Alltrim(cCdProd)
				dbSelectArea("GV7")
				dbSetOrder(1)
				If !dbSeek(xFilial("GV7") + cCdEmit + cNrTab + cNrNeg + StrZero(Val(aTfProdFx[nI][1]),4))
					RecLock("GV7",.T.)
						GV7->GV7_FILIAL := cFil
						GV7->GV7_CDEMIT := cCdEmit
						GV7->GV7_NRTAB  := cNrTab
						GV7->GV7_NRNEG  := cNrNeg
						GV7->GV7_CDFXTV := StrZero(Val(aTfProdFx[nI][1]),4)
						GV7->GV7_FXSOMA := aTfProdFx[nI][2]
						GV7->GV7_UNICAL := UPPER(aTfProdFx[nI][4])
						GV7->GV7_QTFXFI := Val(aTfProdFx[nI][9])
					MsUnlock("GV7")
					DBRUNLOCK()
				Endif
			Endif

		Next nI
	Else
		For nI := 1 to Len(aTfProdVe)
			If aTfProdVe[nI][3]	== cCgc .And. aTfProdVe[nI][5] == Alltrim(cNrTab) .And. aTfProdVe[nI][1] == Alltrim(cCdProd)
				dbSelectArea("GV7")
				dbSetOrder(1)
				If !dbSeek(xFilial("GV7") + cCdEmit + cNrTab + cNrNeg + StrZero(nSeq,4))
					RecLock("GV7",.T.)
						GV7->GV7_FILIAL := cFil
						GV7->GV7_CDEMIT := cCdEmit
						GV7->GV7_NRTAB  := cNrTab
						GV7->GV7_NRNEG  := cNrNeg
						GV7->GV7_CDFXTV := StrZero(nSeq,4)
						GV7->GV7_CDTPVC := aTfProdVe[nI][2]
					DBRUNLOCK()
					MsUnlock("GV7")
					nSeq++
				Else
					nSeq := 1
				Endif
			Endif
		Next nI
	Endif

	GV7->(dbCloseArea())

	cAlias := aSalvaAlias
Return

/*-----------------------------------------------------------------------------
// Grava GV8 - Rota da Tabela de Frete
//----------------------------------------------------------------------------*/
Static Function GravaGv8(cFil , cCdEmit , cNrTab , cNrNeg, cdProduto, dtValid)

Local cCgc
Local nI
Local nPosOri
Local nPosDes
Local cCliRota
Local aNovoCampo := aCampos
Local cQuery := ""
Local cMsg   := ""

	cCliRota  := GetNextAlias()

	cQuery := 'SELECT PUB."tf-cli-prod-rota"."cgc" CGC, PUB."tf-cli-prod-rota"."nr-tabela-frete" NRTABELAFR, '
	cQuery += ' PUB."tf-cli-prod-rota"."ds-pais-destino" DSPAISDEST, PUB."tf-cli-prod-rota"."cod-estab-destino" '
	cQuery += ' BDESTINO, PUB."tf-cli-prod-rota"."cd-uf-origem" CDUFORIGEM, PUB."tf-cli-prod-rota"."cd-uf-destino"'
	cQuery += ' CDUFDESTIN, PUB."tf-cli-prod-rota"."cd-prioridade" CDPRIORIDA, PUB."tf-cli-prod-rota"."nr-rota" NRROTA,'
	cQuery += ' PUB."tf-cli-prod-rota"."ds-pais-origem" DSPAISORIG, PUB."tf-cli-prod-rota"."id-origem" IDORIGEM, '
	cQuery += ' PUB."tf-cli-prod-rota"."id-duplo-sentido" SENTIDO, PUB."tf-cli-prod-rota"."id-destino" IDDESTINO,'
	cQuery += ' PUB."tf-cli-prod-rota"."nr-cidade-destino" EDESTINO, PUB."tf-cli-prod-rota"."nr-cidade-origem" EORIGEM,'
	cQuery += ' PUB."tf-cli-prod-rota"."nr-regiao-destino" ODESTINO, PUB."tf-cli-prod-rota"."nr-regiao-origem" OORIGEM,'
	cQuery += ' PUB."tf-cli-prod-rota"."val-max-reentrega" AXREENTREG, PUB."tf-cli-prod-rota"."qt-distancia-dest-de"'
	cQuery += ' IADESTDE, PUB."tf-cli-prod-rota"."qt-distancia-dest-ate" IADESTATE, PUB."tf-cli-prod-rota"."qt-distancia-de"'
	cQuery += ' IADE, PUB."tf-cli-prod-rota"."qt-distancia-ate" IAATE, PUB."tf-cli-prod-rota"."val-pc-reentrega" CREENTREGA,'
	cQuery += ' PUB."tf-cli-prod-rota"."val-pc-devolucao" VOLUCAO, PUB."tf-cli-prod-rota"."cod-estab-origem" BORIGEM'
	cQuery += ' FROM PUB."tf-cli-prod-rota"'
	cQuery += ' WHERE PUB."tf-cli-prod-rota"."cgc" = ' + SIMPLES + verifCdE(Alltrim(cCdEmit)) + SIMPLES
	cQuery += ' AND PUB."tf-cli-prod-rota"."nr-tabela-frete" = ' + SIMPLES + Alltrim(cNrTab) + SIMPLES
	cQuery += ' AND PUB."tf-cli-prod-rota"."cd-produto" = ' + SIMPLES + Alltrim(cdProduto) + SIMPLES
	cQuery += ' AND PUB."tf-cli-prod-rota"."dt-validade" = ' + SIMPLES + convDt(dtValid) + SIMPLES

	oDBCnx:NewAlias( cQuery, cCliRota )
	If oDBCnx:HasError()
		cMsg  := STR0089 + AllTrim( Str( oDBCnx:SqlError() ) ) + ']' + ' Message: [' + AllTrim( oDBCnx:ErrorMessage() ) + ']
		//"Erro na selecao dos dados - Erro: ["
		MsgStop( cMsg )
	EndIf

	aCampos := aNovoCampo

//IIf(aScan( aCampos, {|x| x[1] ==  "cgc"}) > 0 , cCgc := AllTrim((cAlias)->&( aCampos[ aScan( aCampos, {|x| x[1] ==  "cgc"} ) ,2] )) , cCgc := "" )

While !(cCliRota)->( EOF() )

		dbSelectArea("GV8")
		dbSetOrder(1)
		If !dbSeek(xFilial("GV8") + PadR( Alltrim(cCdEmit), TamSX3("GV8_CDEMIT")[1]) + PadR( Alltrim(cNrTab), TamSX3("GV8_NRTAB")[1]) + PadR( Alltrim(cNrNeg), TamSX3("GV8_NRNEG")[1]) + StrZero(Val(Alltrim(Str((cCliRota)->NRROTA))),3) )
			RecLock("GV8",.T.)
				GV8->GV8_FILIAL := cFil
				GV8->GV8_CDEMIT := cCdEmit
				GV8->GV8_NRTAB  := cNrTab
				GV8->GV8_NRNEG  := cNrNeg
				GV8->GV8_PRIROT := Val(Alltrim(Str((cCliRota)->CDPRIORIDA )))
				GV8->GV8_NRROTA := StrZero(Val(Alltrim(Str((cCliRota)->NRROTA))),3)

				Do Case
					Case Alltrim(Str((cCliRota)->IDORIGEM)) == "1"
						GV8->GV8_TPORIG := "1"
						GV8->GV8_NRCIOR := Alltrim(Str((cCliRota)->EORIGEM))
					Case Alltrim(Str((cCliRota)->IDORIGEM)) == "2"
						GV8->GV8_TPORIG := "2"
						GV8->GV8_DSTORI := Val(Alltrim(Str((cCliRota)->IADE )))
						GV8->GV8_DSTORF := Val(Alltrim(Str((cCliRota)->IAATE )))
					Case Alltrim(Str((cCliRota)->IDORIGEM)) == "3"
						GV8->GV8_TPORIG := "3"
						GV8->GV8_NRREOR := Alltrim(Str((cCliRota)->OORIGEM    ))
					Case Alltrim(Str((cCliRota)->IDORIGEM)) == "4"
						GV8->GV8_TPORIG := "4"
						GV8->GV8_CDUFOR := (cCliRota)->CDUFORIGEM
						GV8->GV8_CDPAOR := Posicione( "SYA", 2, xFilial( "SYA" ) + UPPER( Alltrim((cCliRota)->DSPAISORIG ) ), "YA_CODGI" )
					Case Alltrim(Str((cCliRota)->IDORIGEM)) == "5"
						nPosOri := aScan( aColsFil , { |x| x[1] == Alltrim( Upper( Alltrim((cCliRota)->BORIGEM ) ) ) } )

						If nPosOri > 0
			           		GV8->GV8_TPORIG := "5"
			           		GV8->GV8_CDREM  := aColsFil[nPosOri][3]
						Endif
					OtherWise
						GV8->GV8_TPORIG := "1"
				EndCase

				IIF(Alltrim((cCliRota)->SENTIDO ) != "1" , GV8->GV8_DUPSEN := "2" , GV8->GV8_DUPSEN := "1")

				Do Case
					Case Alltrim(Str((cCliRota)->IDDESTINO))  == "1"
						GV8->GV8_TPDEST := "1"
						GV8->GV8_NRCIDS := Alltrim(Str((cCliRota)->EDESTINO   ))
					Case Alltrim(Str((cCliRota)->IDDESTINO))  == "2"
						GV8->GV8_TPDEST := "2"
						GV8->GV8_DSTDEI := Val(Alltrim(Str((cCliRota)->IADESTDE   )) )
						GV8->GV8_DSTDEF := Val(Alltrim(Str((cCliRota)->IADESTATE)))
					Case Alltrim(Str((cCliRota)->IDDESTINO))  == "3"
						GV8->GV8_TPDEST := "3"
						GV8->GV8_NRREDS := Alltrim(Str((cCliRota)->ODESTINO   ))
					Case Alltrim(Str((cCliRota)->IDDESTINO))  == "4"
						GV8->GV8_TPDEST := "4"
						GV8->GV8_CDUFDS := Alltrim((cCliRota)->CDUFDESTIN )
						GV8->GV8_CDPADS := Posicione( "SYA", 2, xFilial( "SYA" ) + UPPER( Alltrim((cCliRota)->DSPAISDEST ) ), "YA_CODGI" )
					Case Alltrim(Str((cCliRota)->IDDESTINO))  == "5"
						nPosOri := aScan( aColsFil , { |x| x[1] == Alltrim( Upper( Alltrim((cCliRota)->BDESTINO   ) )) } )

						If nPosOri > 0
			           		GV8->GV8_TPDEST := "5"
			           		GV8->GV8_CDDEST := aColsFil[nPosOri][3]
						Endif
					OtherWise
						GV8->GV8_TPDEST := "1"
				EndCase

				GV8->GV8_VLMXRE := Val(Alltrim(Str((cCliRota)->AXREENTREG )))
				GV8->GV8_PCDEV  := Val(Alltrim(Str((cCliRota)->VOLUCAO    )))
				GV8->GV8_PCREEN := Val(Alltrim(Str((cCliRota)->CREENTREGA )))
			MsUnlock("GV8")
			//conout( Time() + " - " + 'Emitente: ' + cCdEmit + ' Tabela: ' + cNrTab + ' Negociacao: ' + cNrNeg + ' Rota: ' + GV8->GV8_NRROTA )

		Endif


(cCliRota)->( dbSkip() )
EndDo

(cCliRota)->(dbCloseArea())
GV8->(dbCloseArea())

Return

/*-----------------------------------------------------------------------------
// Grava GUY - Componente da Tabela de Frete
//----------------------------------------------------------------------------*/
Static Function GravaGUY( cFil , cCdEmit , cNrTab , cNrNeg , cCdComp , lPedagio )

	Local aSalvaAlias

	Default lPedagio := .F.

	////conout( Time() + " - " + 'GravaGUY ' +  cCdEmit )

	aSalvaAlias := cAlias

	If !Empty(cCdComp)
		dbSelectArea("GUY")
		dbSetOrder(1)
		If !dbSeek(xFilial("GUY") + cCdEmit + cNrTab + cNrNeg + cCdComp )
			RecLock("GUY",.T.)
				GUY->GUY_FILIAL := cFil
				GUY->GUY_CDEMIT := cCdEmit
				GUY->GUY_NRTAB  := cNrTab
				GUY->GUY_NRNEG  := cNrNeg
				GUY->GUY_CDCOMP := cCdComp
				GUY->GUY_TOTFRE := IIf( lPedagio , BuscaGv2( cCdComp , "4" , "GUY_TOTFRE") , "1")
				GUY->GUY_BASIMP := IIf( lPedagio , BuscaGv2( cCdComp , "4" , "GUY_BASIMP") , "1")
				GUY->GUY_BAPICO := IIf( lPedagio , BuscaGv2( cCdComp , "4" , "GUY_BAPICO") , "1")
				GUY->GUY_FREMIN := IIf( lPedagio , BuscaGv2( cCdComp , "4" , "GUY_FREMIN") , "1")
			MsUnlock("GUY")
			DBRUnlock()
		Endif
	Endif

	GUY->(dbCloseArea())

	cAlias := aSalvaAlias

Return cAlias



/*-----------------------------------------------------------------------------
// Grava GV2 - Componente de Frete
//----------------------------------------------------------------------------*/
Static Function BuscaGv2( cCdcomp , cCatVal , cCampo )

	Local lRet := "2"
	Local nPos
	Local nPos1
	Local xAux
	Local xAux1
	Local nI
	Local nI1
	Local dData := ""

	////conout( Time() + " - " + 'GravaGV2 ' +  cCdcomp )

	dbSelectArea("GV2")
	dbSetOrder(1)
	If dbSeek(xFilial("GVA") + cCdcomp ) //posiciona no componente pedágio.

		//Será verificado na negociação com transportadores do TMS se o valor do pedágio
		//fará parte do valor total do frete, da base ICMS e da base PIS/COFINS
		//GV2_CATVAL = "4" = Pedágio
		If GV2->GV2_CATVAL == cCatVal
			/*nPos  := aScan( aCampos, {|x| x[1] ==  "cgc"} )
			nPos1 := aScan( aCampos, {|x| x[1] ==  "nr-tabela-frete"} )

			If nPos  > 0
				xAux  := (cAlias)->&( aCampos[nPos,2 ] )
			Endif
			If nPos1 > 0
				xAux1 := (cAlias)->&( aCampos[nPos1,2] )
			Endif*/

			//If !Empty(xAux) .Or. !Empty(xAux1)
			//	For nI := 1 To Len(aTfCliente)
			//		If aTfCliente[nI,1] + aTfCliente[nI,2] == Alltrim(xAux) + Alltrim(Str(xAux1))
						For nI1 := 1 to Len(aNegocEmb)
							If (aNegocEmb[nI1,2] == Alltrim(xAux)) .And. (Empty(aNegocEmb[nI1,7]) .Or. StoD(aNegocEmb[nI1,7]) >= Date())

								If Empty(dData)
									dData := aNegocEmb[nI1,3]
								ElseIf aNegocEmb[nI1,3] > dData
									dData := aNegocEmb[nI1,3]
								EndIf

							EndIf

						Next NI1

						For nI1 := 1 to Len(aNegocEmb)
							If ((aNegocEmb[nI1,2] == Alltrim(xAux)) .And. (aNegocEmb[nI1,3] == dData)) .And. ;
							 (Empty(aNegocEmb[nI1,7]) .Or. aNegocEmb[nI1,7] >= DtoS(Date())) .And. ;
							 (aNegocEmb[nI1, 1] == GUY->GUY_CDEMIT)

					 		    Do Case
							    	Case cCampo == "GUY_TOTFRE"
										If aNegocEmb[nI1,4] == "1"
											lRet := "1"
											Exit
										Else
											lRet := "2"
											Exit
										Endif
									Case cCampo == "GUY_BASIMP"
										If aNegocEmb[nI1,5] == "1"
											lRet := "1"
											Exit
										Else
											lRet := "2"
											Exit
										Endif
									Case cCampo == "GUY_BAPICO"
										If aNegocEmb[nI1,6] == "1"
											lRet := "1"
											Exit
										Else
											lRet := "2"
											Exit
										Endif
									Case cCampo == "GUY_FREMIN"
										Do Case
											Case GV2->GV2_CATVAL == "1"
												//nPos := aScan( aCampos, {|x| x[1] ==  "id-min-percent"} )
												//If nPos  > 0 ; xAux  := (cAlias)->&( aCampos[nPos,2 ] ) ; Endif
												IIF((cAlias)->idminperce == "2" , lRet := "2" , lRet := "1")

											Case GV2->GV2_CATVAL == "2"
												//nPos := aScan( aCampos, {|x| x[1] ==  "id-min-valor"} )
												//If nPos  > 0 ; xAux  := (cAlias)->&( aCampos[nPos,2 ] ) ; Endif

												IIF((cAlias)->idminvalor == "2" , lRet := "2" , lRet := "1")

											Case GV2->GV2_CATVAL == "3" .Or. GV2->GV2_CATVAL == "4"
												//nPos := aScan( aCampos, {|x| x[1] ==  "id-min-taxas"} )
												//If nPos  > 0 ; xAux  := (cAlias)->&( aCampos[nPos,2 ] ) ; Endif

												IIF((cAlias)->idmintaxas == "2" , lRet := "2" , lRet := "1")

										EndCase
								EndCase
							Endif
						Next nI1
				//	Endif
				//Next nI
			//Endif
		Else
			Do Case
				Case cCampo == "GUY_TOTFRE"	.Or. cCampo == "GUY_BASIMP"
					lRet := "1"
				Case cCampo == "GUY_BASIMP"
					If GV9->GV9_ADICMS == "1"
						lRet := "1"
					Else
						lRet := "2"
					Endif
			EndCase
		Endif
	Endif

Return lRet

Static Function GravaDocs( cContrato )

	Local nPosCont
	Local nPosNfTr


	////conout( Time() + " - " + 'GravaDocs ' + cContrato  )

	nPosCont := aScan( aMovTerc , {|x|x[4] == Val(cContrato) } )

	/*If nPosCont > 0
		DocsContr( aMovTerc[nPosCont][4] , "nota-fiscal-tr" )
	Endif*/

Return

/*Static Function DocsContr( nNrDc , cTabela )
	Local cEmisDc
	Local cNrDc
	Local cSerDc
	Local cCdTpDc
	Local dDtEmis

	Local cCidTrecho
	Local cTranspTre

	Local cRedesp
	Local cTrecho2
	Local cTrecho3
	Local cTrecho4
	Local cTrecho5
	Local cTrecho6
	Local cNomeTab := cTabela
	Local bBloco := {||}

	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'DocsContr ' + Str( nNrDc)   )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	//Comentado os arrays pois eles já foram criados e carregados
	//anteriormente em outras funções.
	//Private aRomanDoc := {}
	//Private aItensCli := {}
	//Private aItensNf  := {}
	//Private aNrFisEmb := {}
	Private cCodEstab

	//TabRomDoc("romaneio-docto")
	//TabItemCli("itens-cliente-tr")
	//TabItemNf("itens-nf")
	//TabNfFisEm("nota-fiscal-embal")

	dbSelectArea(cAlias)
	////conout( Time() + " - " + 'cAlias' + cAlias )
	////conout( Time() + " - " + '{ || (cAlias)->NRNF == ' + AllTRim( Str( nNrDc) ) + ' }' )

//bBloco :=  &( "{ || (cAlias)->NRNF == " + AllTrim(Str(nNrDc)) + " }" )
//dbSetFilter( bBloco, "")

	//dbSetFilter( { || (cAlias)->NRNF == nNrDc}, "")
	While !(cAlias)->( EOF() )

		cEmisDc := getContent( cNomeTab , "cgc-rem"     )
		cSerDc  := getContent( cNomeTab , "cd-serie"    )
		cNrDc   := getContent( cNomeTab , "nr-nf"       )
		cCdTpDc := getContent( cNomeTab , "cod-tipo-nf" )

		cCodEstab := getContent( cNomeTab , "cod-estabel")

		dDtEmis := getContent( cNomeTab , "dt-emissao"		   )

		If dDtEmis >= dDataIni .And. dDtEmis <= dDataFim
			dbSelectArea("GW1")
			dbSetOrder(1)
			If !dbSeek( cCodEstab + PadR(cCdTpDc,5) + PadR(cEmisDc,_CDEMIT) + PadR(cSerDc,5) + PadR(cNrDc,16) )

					ConvLog:Add( Time() + " - " +  STR0011 ) //"Valores origem: "
					valuesToLog( aCampos )
				EndIf
				RecLock("GW1",.T.)
					GW1->GW1_FILIAL := cCodEstab
					GW1->GW1_EMISDC := cEmisDc
					GW1->GW1_NRDC   := cNrDc
					GW1->GW1_SERDC  := cSerDc
					GW1->GW1_CDTPDC := cCdTpDc
					GW1->GW1_ORISER := getContent( cNomeTab , "cd-serie-orig"      )
					GW1->GW1_REPRES	:= getContent( cNomeTab , "cod-repres"         )
					GW1->GW1_ENTBAI := getContent( cNomeTab , "ds-bairro-ent"      )
					GW1->GW1_ENTEND := getContent( cNomeTab , "ds-ender-ent"       )
					GW1->GW1_ENTNRC := getContent( cNomeTab , "nr-cidade-ent"       )
					GW1->GW1_ENTCEP	:= getContent( cNomeTab , "nr-cep-ent"		   )
					GW1->GW1_DSESP	:= getContent( cNomeTab , "ds-especie"	       )
					GW1->GW1_DTCAN  := getContent( cNomeTab , "dt-cancelamento"    )
					GW1->GW1_DTIMPL := getContent( cNomeTab , "dt-criacao"		   )
					GW1->GW1_DTEMIS := dDtEmis
					GW1->GW1_DTPENT := getContent( cNomeTab , "dt-prev-entrega"    )
					GW1->GW1_DTPSAI := getContent( cNomeTab , "dt-prev-saida"      )
					GW1->GW1_DTSAI	:= getContent( cNomeTab , "dt-saida"		   )
					GW1->GW1_DTALT	:= getContent( cNomeTab , "dt-ult-alt"         )
					GW1->GW1_HRCAN	:= getContent( cNomeTab , "hr-cancelamento"    )
					GW1->GW1_HRIMPL	:= getContent( cNomeTab , "hr-criacao"		   )
					GW1->GW1_HRSAI	:= getContent( cNomeTab , "hr-saida"           )
					GW1->GW1_HRALT	:= getContent( cNomeTab , "hr-ult-alt"		   )
					GW1->GW1_USO	:= getContent( cNomeTab , "id-comercializacao" )
					GW1->GW1_ORIGEM	:= getContent( cNomeTab , "id-origem"          )
					GW1->GW1_SIT	:= getContent( cNomeTab , "id-situacao-emb"    )
					GW1->GW1_TPFRET	:= getContent( cNomeTab , "id-tipo-frete"	   )
					GW1->GW1_ENVEDI	:= getContent( cNomeTab , "log-edi"			   )
					GW1->GW1_USUIMP	:= getContent( cNomeTab , "nm-usuario"		   )
					GW1->GW1_USUALT	:= getContent( cNomeTab , "nm-usuario-alt" 	   )
					GW1->GW1_CARREG	:= getContent( cNomeTab , "nr-bordero"		   )
					GW1->GW1_ORINR	:= getContent( cNomeTab , "nr-nf-orig"		   )
					GW1->GW1_NRREG	:= getContent( cNomeTab , "nr-regiao" 		   )
					GW1->GW1_QTVOL	:= getContent( cNomeTab , "qt-volumes"		   )
					GW1->GW1_CDREM  := cEmisDc
					GW1->GW1_CDDEST	:= getContent( cNomeTab , "cgc-dest"		   )
					GW1->GW1_NRROM  := getContent( cNomeTab , "Nrrom" , .T.        )
				MsUnlock("GW1")

			If GW1->GW1_TPFRETE $ "246"
					cCidTrecho := getContent( cNomeTab , "nr-cidade-redes"   )
					cTranspTre := getContent( cNomeTab , "cgc-transportador" )
				Else
					cCidTrecho := getContent( cNomeTab , "nr-cidade-dest"    )
					cTranspTre := getContent( cNomeTab , "cgc-transportador" )
				Endif

				GravaGwu( GW1->GW1_FILIAL ,;
						  GW1->GW1_EMISDC ,;
						  GW1->GW1_NRDC   ,;
						  GW1->GW1_SERDC  ,;
					      GW1->GW1_CDTPDC ,;
		  				  cCidTrecho      ,;
				          cTranspTre      ,;
						  getContent( cNomeTab , "dt-prev-entrega"   ) ,;
						  getContent( cNomeTab , "hr-prev-entrega"   ) ,;
						  getContent( cNomeTab , "dt-entrega"        ) ,;
						  getContent( cNomeTab , "hr-entrega"        ) ,;
						  "01")

				cRedesp  := getContent( cNomeTab , "cd-redes"         )
				cTrecho2 := getContent( cNomeTab , "char-1" ,, 43 , 4 )
				//cTrecho2 := getContent( cNomeTab , "nr-cidade-redes" )
				/*Verificar como tratar a partir do segundo trecho qual será a cidade utilizada para o redespacho
				If Empty(cTrecho2)
					cTrecho2 := getContent( cNomeTab , "nr-cidade-dest"    )
				Endif

				If !Empty(cRedesp) .And. !Empty(cTrecho2)
					GravaGwu( GW1->GW1_FILIAL ,;
							  GW1->GW1_EMISDC ,;
							  GW1->GW1_NRDC   ,;
							  GW1->GW1_SERDC  ,;
						      GW1->GW1_CDTPDC ,;
		  					  cTrecho2        ,;
							  cRedesp 		  ,;
							  getContent( cNomeTab , "dt-prev-entrega") ,;
							  getContent( cNomeTab , "hr-prev-entrega") ,;
							  getContent( cNomeTab , "dt-entrega")      ,;
							  getContent( cNomeTab , "hr-entrega")      ,;
							  "02")
				Endif

				cRedesp  := getContent( cNomeTab , "char-1" ,, 18 , 5 )
				cTrecho3 := getContent( cNomeTab , "char-1" ,, 73 , 4 )
				//cTrecho3 := getContent( cNomeTab , "char-1" ,, 43 , 4 )

				If Empty(cTrecho3)
					cTrecho3 := getContent( cNomeTab , "nr-cidade-dest"    )
				Endif

			  	If !Empty(cRedesp) .And. !Empty(cTrecho3)
					GravaGwu( GW1->GW1_FILIAL ,;
							  GW1->GW1_EMISDC ,;
							  GW1->GW1_NRDC   ,;
							  GW1->GW1_SERDC  ,;
						      GW1->GW1_CDTPDC ,;
		  					  cTrecho3        ,;
							  cRedesp		  ,;
							  getContent( cNomeTab , "dt-prev-entrega")  ,;
							  getContent( cNomeTab , "hr-prev-entrega")  ,;
							  getContent( cNomeTab , "dt-entrega")       ,;
							  getContent( cNomeTab , "hr-entrega")       ,;
							  "03")
				Endif

				cRedesp  := getContent( cNomeTab , "char-1" ,, 48 , 5 )
				cTrecho4 := getContent( cNomeTab , "char-2" ,, 26 , 4 )
				//cTrecho4 := getContent( cNomeTab , "char-1" ,, 73 , 4 )

				If Empty(cTrecho4) .Or. Alltrim(cTrecho4) == "0"
					cTrecho4 := getContent( cNomeTab , "nr-cidade-dest"    )
				Endif

				If !Empty(cRedesp) .And. !Empty(cTrecho4)
					GravaGwu( GW1->GW1_FILIAL ,;
							  GW1->GW1_EMISDC ,;
							  GW1->GW1_NRDC   ,;
							  GW1->GW1_SERDC  ,;
						      GW1->GW1_CDTPDC ,;
		  					  cTrecho4        ,;
		  					  cRedesp         ,;
							  getContent( cNomeTab , "dt-prev-entrega")  ,;
							  getContent( cNomeTab , "hr-prev-entrega")  ,;
							  getContent( cNomeTab , "dt-entrega")       ,;
							  getContent( cNomeTab , "hr-entrega")       ,;
							  "04")
				Endif

				cRedesp  := getContent( cNomeTab , "char-2" ,, 1  , 5  )
				cTrecho5 := getContent( cNomeTab , "char-2" ,, 56  , 4 )
				//cTrecho5 := getContent( cNomeTab , "char-2" ,, 26 , 4 )

				If Empty(cTrecho5) .Or. Alltrim(cTrecho5) == "0"
					cTrecho5 := getContent( cNomeTab , "nr-cidade-dest"    )
				Endif

				If (!Empty(cRedesp) .And. Alltrim(cTrecho5) <> "0") .And. (!Empty(cTrecho5) .And. Alltrim(cTrecho5) <> "0")
					GravaGwu( GW1->GW1_FILIAL ,;
							  GW1->GW1_EMISDC ,;
							  GW1->GW1_NRDC   ,;
							  GW1->GW1_SERDC  ,;
						      GW1->GW1_CDTPDC ,;
		  					  cTrecho5        ,;
							  cRedesp         ,;
							  getContent( cNomeTab , "dt-prev-entrega")  ,;
							  getContent( cNomeTab , "hr-prev-entrega")  ,;
							  getContent( cNomeTab , "dt-entrega")       ,;
							  getContent( cNomeTab , "hr-entrega")       ,;
							  "05")
				Endif

				cRedesp  := getContent( cNomeTab , "char-2" ,, 31  , 5 )
				cTrecho6 := getContent( cNomeTab , "nr-cidade-dest"    )

				If (!Empty(cRedesp) .And. Alltrim(cRedesp) <> "0") .And. (!Empty(cTrecho6) .And. Alltrim(cTrecho6) <> "0")
					GravaGwu( GW1->GW1_FILIAL ,;
							  GW1->GW1_EMISDC ,;
							  GW1->GW1_NRDC   ,;
							  GW1->GW1_SERDC  ,;
						      GW1->GW1_CDTPDC ,;
							  cTrecho6        ,;
							  cRedesp         ,;
							  getContent( cNomeTab , "dt-prev-entrega")  ,;
							  getContent( cNomeTab , "hr-prev-entrega")  ,;
							  getContent( cNomeTab , "dt-entrega")       ,;
							  getContent( cNomeTab , "hr-entrega")       ,;
							  "06")
				Endif

				//GravaGw8( GW1->GW1_FILIAl , GW1->GW1_EMISDC , GW1->GW1_SERDC , GW1->GW1_NRDC , GW1->GW1_CDTPDC )
				GravaGwb( GW1->GW1_FILIAl , GW1->GW1_EMISDC , GW1->GW1_SERDC , GW1->GW1_NRDC , GW1->GW1_CDTPDC )


					ConvLog:Add( Time() + " - " +  STR0012 ) //"Valores gravados: "
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_FILIAL: " + GW1->GW1_FILIAL )
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_EMISDC: " + GW1->GW1_EMISDC )
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_NRDC  : " + GW1->GW1_NRDC   )
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_SERDC : " + GW1->GW1_SERDC  )
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_CDTPDC: " + GW1->GW1_CDTPDC )
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_ORISER: " + GW1->GW1_ORISER )
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_REPRES: " + GW1->GW1_REPRES )
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_ENTBAI: " + GW1->GW1_ENTBAI )
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_ENTEND: " + GW1->GW1_ENTEND )
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_DSESP : " + GW1->GW1_DSESP  )
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_DTCAN : " + Dtos(GW1->GW1_DTCAN  ))
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_DTIMPL: " + Dtos(GW1->GW1_DTIMPL ))
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_DTEMIS: " + Dtos(GW1->GW1_DTEMIS ))
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_DTPENT: " + Dtos(GW1->GW1_DTPENT ))
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_DTPSAI: " + Dtos(GW1->GW1_DTPSAI ))
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_DTSAI : " + Dtos(GW1->GW1_DTSAI  ))
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_DTALT : " + Dtos(GW1->GW1_DTALT  ))
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_HRCAN : " + GW1->GW1_HRCAN  )
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_HRIMPL: " + GW1->GW1_HRIMPL )
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_HRSAI : " + GW1->GW1_HRSAI  )
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_HRALT : " + GW1->GW1_HRALT  )
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_USO   : " + GW1->GW1_USO	  )
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_ORIGEM: " + GW1->GW1_ORIGEM )
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_SIT   : " + GW1->GW1_SIT	  )
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_TPFRET: " + GW1->GW1_TPFRET )
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_ENVEDI: " + GW1->GW1_ENVEDI )
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_USUIMP: " + GW1->GW1_USUIMP )
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_USUALT: " + GW1->GW1_USUALT )
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_CARREG: " + GW1->GW1_CARREG )
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_ENTCEP: " + GW1->GW1_ENTCEP )
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_ORINR : " + GW1->GW1_ORINR  )
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_NRREG : " + GW1->GW1_NRREG  )
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_QTVOL : " + Alltrim(Str(GW1->GW1_QTVOL  )))
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_CDREM : " + GW1->GW1_CDREM  )
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_CDDEST: " + GW1->GW1_CDDEST )
					ConvLog:Add( Time() + " - " +  Space(4) + "GW1_NRROM : " + GW1->GW1_NRROM  )
				EndIf

			Else

					ConvLog:Add( Time() + " - " +  STR0050 + cCdTpDc + STR0051 + cEmisDc + STR0052 + cSerDc + STR0053 + cNrDc )//"CHAVE DUPLICADA: Já existe documento de carga o Código Tipo de Documento: "###" Emissor: "###" Série: "###"Número Documento: "
				EndIf
			Endif
		Endif

		(cAlias)->( dbSkip() )
	EndDo

    (cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo

	RestArea( aAreaAtu )
Return */

// Início Criação dos Arrays
Static Function TabSufFaix(cTabela)
	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'TabSufFaix ' + cTabela  )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )

		aadd(aTabSufFx	 ,{ ;
		Alltrim(Str((cAlias)->CODTABSUFR)) 	,;
		(cAlias)->VALINICIAL ,;
		(cAlias)->VALFINAL	 ,;
		(cAlias)->VALTAXA    })
		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return

Static Function TabProdCli(cTabela)
	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'TabProprie ' + cTabela  )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )

		aadd(aProdCli	 ,{    		   ;
		Alltrim((cAlias)->CGCCLIENTE) ,;
		Alltrim((cAlias)->CDPRODUTOC) ,;
		Alltrim(Str((cAlias)->CDPRODUTOT ))})
		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return

Static Function TabProprie(cTabela)

	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'TabProprie ' + cTabela  )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )

		aadd(aProprie	 ,{    		       ;
		Alltrim(Str((cAlias)->ETARIO))    ,;
		Alltrim(    (cAlias)->NR_CGC_CPF) })
		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return

Static Function TabParamFr(cTabela)

	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'TabProprie ' + cTabela  )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )

		aadd( aParamFrete ,{  ;
		(cAlias)->CHAR_1     ,;
		Alltrim(Str((cAlias)->ID_PEDAGIO ))})
		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return

//Cria o array com as condições de pagamento para complemento da
//gravação dos emitentes (GU3)
Static Function TabCondPag(cTabela)

	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'TabProprie ' + cTabela  )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )

		aadd( aCondPagam ,{  ;
		Alltrim((cAlias)->ID_BASE ) ,;              //1
		Alltrim(Str((cAlias)->ID_DT_VENC )) ,;      //2
		Alltrim((cAlias)->ID_SEGUNDA ) ,;           //3
		Alltrim((cAlias)->ID_TERCA ) ,;             //4
		Alltrim((cAlias)->ID_QUARTA ) ,;            //5
		Alltrim((cAlias)->ID_QUINTA ) ,;            //6
		Alltrim((cAlias)->ID_SEXTA ) ,;             //7
		Alltrim(Str((cAlias)->ID_TIPO_PAGTO )) ,;      //8
		Alltrim((cAlias)->NR_DIA_MES_BASE ) ,;           //9 -> Este campo equivale aos campos GU3_DBAS1, GU3_DBAS2, GU3_DBAS3, GU3_DBAS4 e GU3_DBAS5 do GFE
		Alltrim((cAlias)->PZ_VENCIMENTO ) ,;           //10
        Alltrim(Str((cAlias)->CD_CONDICAO_PAGTO )) })           //11
		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )

Return

Static Function TabVeiculo(cTabela)
	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'TabVeiculo ' + cTabela  )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )

		aadd(aVeiculo	 ,{    		        ;
		Alltrim((cAlias)->DS_PLACA)        ,;
		Alltrim(Str((cAlias)->CD_PROPRIERARIO))})
		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return

Static Function TabMovctTr(cTabela)

	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'TabMovCTTR ' + cTabela  )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )

		aadd(aMovctTr	 ,{    		        ;
		Alltrim(	(cAlias)->DTMOVIMENT)  ,; //1
		Alltrim(	(cAlias)->CODESTABEL)  ,; //2
		Alltrim(Str((cAlias)->TPDOCTO   )) ,; //3
		Alltrim(Str((cAlias)->NRDOCTO   )),;  //4
		(cAlias)->CDSERIE,;					  //5
		(cAlias)->CNPJEMISSo,;    			  //6
		(cAlias)->CONTACREDI,;				  //7
		(cAlias)->CONTADEBIT,;				  //8
		" ",;//(cAlias)->DSHISTORIC,;				  //9
		(cAlias)->DTEMISSAO ,;  			  //10
		(cAlias)->DTMOVIMENT,;				  //11
		(cAlias)->IDDEMONSTR,;				  //12
		(cAlias)->IDTIPOMOVT,;				  //13
		(cAlias)->NRSEQUENCI,;				  //14
		(cAlias)->NRTRANSACA,;				  //15
		(cAlias)->VLMOVIMENT,;				  //16
		(cAlias)->IDCONTABIL			})    //17
		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return

Static Function TabGeneri(cTabela)

	Local aArea      := cAlias
	Local aNovoCampo := aCampos
	Local aChar1 	 := {}
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'TabGeneric ' + cTabela  )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )

		If "AdicEmb" $ Alltrim((cAlias)->UTILIZACAO)

			aChar1 := STRTOKARR((cAlias)->CHAR_1,";")

			aadd(aGenerica , { ;
				aChar1[1] ,;
				aChar1[2] ,;
				aChar1[3] ,;
				aChar1[4] ,;
				aChar1[5] ,;
				SubStr((cAlias)->CHAR_2, 1,6) ,;
				SubStr((cAlias)->CHAR_2, 7,6) ,;
				SubStr((cAlias)->CHAR_2,13,8) ,;
				SubStr((cAlias)->CHAR_2,21,6) } )

			aChar1 := {}

		Endif

		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )

Return

Static Function TabFatPreFat(cTabela)

	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()
	Local cQuery := ""
	Local cMsg   := ""

	////conout( Time() + " - " + 'readData ' + cNomeTab )

	cAlias  := GetNextAlias()

	cQuery := 'SELECT "PUB"."fatura-frete-pre-fatura"."cod-estabel-pre-fatura" odestabelp, "PUB"."fatura-frete-pre-fatura"."nr-pre-fatura" rprefatura, '
	cQuery += ' "PUB"."fatura-frete-pre-fatura"."cgc-transp-fatura" gctranspfa, "PUB"."fatura-frete-pre-fatura"."serie-fatura" eriefatura,'
	cQuery += ' "PUB"."fatura-frete-pre-fatura"."nr-fatura" nr_fatura, TO_CHAR("PUB"."fatura-frete-pre-fatura"."dt-emissao", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') dt_emissao '
	cQuery += ' FROM "PUB"."fatura-frete-pre-fatura" '
	cQuery += ' INNER JOIN "PUB"."pre-fatura" ON '
	cQuery += ' "PUB"."fatura-frete-pre-fatura"."cod-estabel-pre-fatura" = "PUB"."pre-fatura"."cod-estabel" AND '
	cQuery += ' "PUB"."fatura-frete-pre-fatura"."nr-pre-fatura" = "PUB"."pre-fatura"."nr-pre-fatura"'

	ConvLog:Add( Time() + " - " +  STR0088 ) //"Query SQL para obtenção dos dados:"
	ConvLog:Add( Time() + " - " +  Space(4) + cQuery )

	oDBCnx:NewAlias( cQuery, cAlias )
	If oDBCnx:HasError()
		cMsg  := STR0089 + AllTrim( Str( oDBCnx:SqlError() ) ) + ']' + ' Message: [' + AllTrim( oDBCnx:ErrorMessage() ) + ']
		//"Erro na selecao dos dados - Erro: ["
		ConvLog:Add( Time() + " - " +  cMsg )
		MsgStop( cMsg )
	EndIf

	While !(cAlias)->( EOF() )

		aadd(aFatFrPrFa	 ,{               ;
			Alltrim((cAlias)->ODESTABELP),;                         //01
			Alltrim(StrZero((cAlias)->RPREFATURA,8))        ,;	    //02
			(cAlias)->GCTRANSPFA         ,;                         //03
			(cAlias)->ERIEFATURA         ,;                         //04
			(cAlias)->NR_FATURA     	 ,;                         //05
			(cAlias)->DT_EMISSAO   		})	                        //06
		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return

/*Static Function TabDocFrtNf(cTabela) - Não usado - Apenas consulta

	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'TabDocFrtNf ' + cTabela  )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readDataDocF( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )

		aadd(aDocFrtNf	 ,{               ;
			(cAlias)->IDTPDOCTO   		 ,;
			Alltrim((cAlias)->CGCTRANSP) ,;
			(cAlias)->SERIE 	         ,;
			(cAlias)->NRDOCUMENTO        ,;
			(cAlias)->DTEMISSAOD    	 ,;
			(cAlias)->CGCREM             ,;
			(cAlias)->NRNF               ,;
			(cAlias)->CDSERIE   		})
		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return */

/*Static Function TabFatDocFr(cTabela) - Não usado - Apenas consulta

	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'TabFatDocFr ' + cTabela  )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readDataDocF( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )

		aadd(aFatDocFrt	 ,{	  		       ;
			Alltrim((cAlias)->CGCTRANSP)  ,;  //01
			(cAlias)->SERIE       	  ,;      //02
			(cAlias)->NRFATURA            ,;  //03
			(cAlias)->DTEMISSAO           ,;  //04
			(cAlias)->DTEMISSAOD          ,;  //05
			(cAlias)->NRDOCUMENTO         ,;  //06
			(cAlias)->IDTPDOCTO			  ,;  //07
			(cAlias)->SERIEFAT 	          })  //08
		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return*/

/*Static Function TabMovTerc(cTabela)
 - Não usado - Apenas consulta

	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'TabMovTerc ' + cTabela  )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )

		aadd(aMovTerc	 ,{   ;
		(cAlias)->NRCONTRATO ,;
		(cAlias)->CODESTABEL ,;
		(cAlias)->CDSERIE    ,;
		(cAlias)->NRDOCUMENT })
		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return*/

/*Static Function TabNftr(cTabela)
	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'TabNftr ' + cTabela  )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )

	If aCampos == NIL
		Return NIL
	EndIf

	readDataNC( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )

		aadd(aNfTr	 ,{	  			 	       ;
			Alltrim(	(cAlias)->CDSERIE   )  ,;
			Alltrim(Str((cAlias)->NRNF	    )) ,;
			Alltrim(	(cAlias)->CGCREM    )  ,;
			Alltrim(Str((cAlias)->CODTIPONF )) ,;
			(cAlias)->CODESTABEL			})
		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return*/

Static Function TabPreCalc(cTabela)
	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'TabPreCalc ' + cTabela  )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readDataPrec( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )

		aadd(aPreConCa	 ,{	  			 	     ;
			Alltrim(Str((cAlias)->NRCALCULO  )) ,; //1
			Alltrim(Str((cAlias)->NRTABELAFR )) ,; //2
			Alltrim(	(cAlias)->CGCTABELA  )  ,; //3
			Alltrim(Str((cAlias)->CDFAIXA	 ))	,; //4
			Alltrim(Str((cAlias)->CDPRODUTO	 ))	,; //5
			Alltrim(	(cAlias)->CDTIPOVEIC )	,; //6
			Alltrim(	(cAlias)->DTVALIDADE )	,; //7
			Alltrim(Str((cAlias)->NRROTA	 ))	,; //8
			Alltrim(Str((cAlias)->QTM3		 ))	,; //9
			Alltrim(Str((cAlias)->QTPESO	 ))	,; //10
			Alltrim(Str((cAlias)->QTPESOCUBA ))	,; //11
			Alltrim(Str((cAlias)->QTQTDE	 ))	,; //12
			Alltrim(Str((cAlias)->VLNF		 )) ,; //13
			Alltrim(	(cAlias)->CODESTABEL )  ,; //14
			Alltrim(	(cAlias)->CDSERIE 	 )  ,; //15
			(cAlias)->VLDIARIA 					,; //16
			(cAlias)->VLFRETEUNI                ,; //17
			(cAlias)->VLFRETEVAL                }) //18
		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return

Static Function TabPreFat(cTabela)
	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'TabPreFat ' + cTabela  )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readDataPrec( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )

		aadd(aPreFatnf	 ,{	  			 	  ;
			Alltrim(	(cAlias)->STABELPREC )  ,;
			Alltrim(Str((cAlias)->NR_CALCULO )) ,;
			Alltrim(	(cAlias)->CD_SERIE   )  ,;
			Alltrim(	(cAlias)->STABELPREC )  ,;
			Alltrim(Str((cAlias)->EFATURA 	 ))	})
		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return

/*Static Function TabPreCon(cTabela)
 - Não usado - Apenas consulta

	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'TabPreCon ' + cTabela  )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readDataPrec( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )

		aadd(aPreConNf ,{	  			 	    ;
			Alltrim(	(cAlias)->CODESTABEL )  ,;
			Alltrim(Str((cAlias)->NRCALCULO  )) ,;
			Alltrim(	(cAlias)->CDSERIE    )  ,;
			Alltrim(Str((cAlias)->NRNF       )) ,;
			Alltrim(	(cAlias)->CDSERIENF  )  ,;
			Alltrim(	(cAlias)->CGCREM     )	})
		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return

/*Static Function TabNfFisEm(cTabela)
 - Não usado - Apenas consulta

	Local aArea := cAlias
	//Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()
	//Local nCont
	////conout( Time() + " - " + 'TabNfFisE ' + cTabela  )

	cAlias  := GetNextAlias()

	If Empty(aCamposEmb)
		aCamposEmb := getDbFields( cTabela , oDBCnx )
		If aCamposEmb == NIL
			Return NIL
		EndIf
	EndIf

	readDataNf( cTabela , aCamposEmb, oDBCnx )
	//readData( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )

		aadd(aNrFisEmb ,{	  			 	    ;
			Alltrim(	(cAlias)->CGC_REM   )  ,;
			Alltrim(Str((cAlias)->NR_NF     )) ,;
			Alltrim(	(cAlias)->CD_SERIE  )  ,;
			Alltrim(	(cAlias)->COD_EMBAL ) ,;
			Alltrim(Str((cAlias)->QUANTIDADE))})
		(cAlias)->( dbSkip() )
		//nCont++
		////conout( Time() + " - " + 'TabNfFisE - Registro ' + cValToChar(nCont)  )

	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)
	////conout( Time() + " - " + 'TabNfFisE - Total ' + cValToChar(nCont)  )

	cAlias  := aArea
	//aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return*/

/*Função não é chamada em nenhum lugar.
Static Function TabItemNf(cTabela)

	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()
	Local nCont

	//conout( Time() + " - " + 'TabItemNF ' + cTabela  )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )

		aadd(aItensNf ,{	  			 	    ;
			Alltrim(Str((cAlias)->NR_NF     )) ,;
			Alltrim((cAlias)->CD_SERIE  )      ,;
			Alltrim((cAlias)->CGC_REM   )      ,;
			Alltrim(Str((cAlias)->CD_PRODUTO)) ,;
			Alltrim((cAlias)->DS_PRODUTO       )})
		(cAlias)->( dbSkip() )
		nCont++
	//conout( Time() + " - " + 'TabItemNF - registro ' + nCont  )
	EndDo

	//conout( Time() + " - " + 'TabItemNF - total ' + nCont  )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return */

/*Static Function TabItemCli(cTabela) - Não usado - Apenas consulta

	Local aArea := cAlias
	//Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()
	Local nCont
	Local cQuery := ""
	Local cMsg   := ""

	//conout( Time() + " - " + 'TabItemCli ' + cTabela  )

	cAlias  := GetNextAlias()

	If Empty(aCamposIte)
		aCamposIte := getDbFields( cTabela , oDBCnx )
		If aCamposIte == NIL
			Return NIL
		EndIf
	EndIf

	//Chama a query para carregar as informações da tabela do TMS.
	//Alteração para que no próprio SQL seja feita a restrição para trazer
	//apenas as informaçoes da nota que está sendo gravada.
	readDataNf( cTabela , aCamposIte, oDBCnx )

	While !(cAlias)->( EOF() )

		aadd(aItensCli ,{	  		;
		Alltrim(	(cAlias)->CGCREM     )   ,;
		Alltrim(	(cAlias)->CDSERIE    )   ,;
		Alltrim(Str((cAlias)->NRNF       ))  ,;
		Alltrim(	(cAlias)->CDPRODUTOC )   ,;
		Alltrim(	(cAlias)->DSPRODUTOC )   ,;
		Alltrim(Str((cAlias)->QTM3       ))  ,;
		Alltrim(Str((cAlias)->QTPESO     ))  ,;
		Alltrim(Str((cAlias)->QTPESOCUBA ))  ,;
		Alltrim(Str((cAlias)->QTUNIDADE  ))  ,;
		Alltrim(Str((cAlias)->VLITEM     ))  ,;
				(cAlias)->CHAR2      })
		nCont++

		//conout( Time() + " - " + 'nCont ' + cValToChar(nCont)  )

		(cAlias)->( dbSkip() )
	EndDo

	//conout( Time() + " - " + 'nCont ' + cValToChar(nCont)  )

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	//aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return*/

/*Static Function TabRomDoc(cTabela) - Não usado - Apenas consulta

	Local aArea := cAlias
	//Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()
	//Local nCont := 0
	////conout( Time() + " - " + 'TabRomDoc ' + cTabela  )


	cAlias  := GetNextAlias()
	If Empty(aCamposRom)
		aCamposRom := getDbFields( cTabela , oDBCnx )
		If aCamposRom == NIL
			Return NIL
		EndIf
	EndIf

	readDataRo( cTabela , aCamposRom, oDBCnx )

	////conout( Time() + " - " + 'cSerie ' + cSerie  )
	////conout( Time() + " - " + 'cNrdc ' + cNrdc  )

	While !(cAlias)->( EOF() )

		aadd(aRomanDoc ,{	  			           ;
			Alltrim(Str((cAlias)->IDDOCTO    ))   ,;
			Alltrim(	(cAlias)->CODESTABOC )	  ,;
			Alltrim(	(cAlias)->CDSERIE    )    ,;
			Alltrim(Str((cAlias)->NRDOCTO    ))   ,;
			Alltrim(	(cAlias)->CODESTABEL )    ,;
			Alltrim(Str((cAlias)->NRROMANEIO ))   })
		//nCont++

		////conout( Time() + " - " + 'TabRomDOc - nCont ' + cValToChar(nCont)  )
		(cAlias)->( dbSkip() )
	EndDo

	////conout( Time() + " - " + 'TabRomDOc nCont - pos while' + cValToChar(nCont)  )

	(cAlias)->( dbCloseArea())
	GFEDelTab(cAlias)

	cAlias  := aArea
	//aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return*/

Static Function TabRedes(cTabela)

	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'TabReDes ' + cTabela  )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )

		aadd(aRedespacho ,{	  			  ;
			Alltrim(Str((cAlias)->CD_REDESP)) ,;
			Alltrim((cAlias)->CGC	   ) })
		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return

Static Function TabAdicClie(cTabela)

	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'TabAdicClie ' + cTabela  )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )

		aadd(aAdicClien ,{	  			   ;
			Alltrim((cAlias)->CGCCLIENTE) ,;
			Alltrim((cAlias)->CGCTRANSPO) ,;
			(cAlias)->VALPCSERVI 		  ,;
			(cAlias)->VALSERVICO 		  })
		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return

Static Function TabTfVe(cTabela)

	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'TabTfVe ' + cTabela  )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )

		aadd(aTfProdVe ,{	  				     ;
			Alltrim(Str((cAlias)->CDPRODUTO  )) ,;
			Alltrim((cAlias)->CDTIPOVEIC     )  ,;
			Alltrim((cAlias)->CGC            )  ,;
			Alltrim((cAlias)->DTVALIDADE     )  ,;
			Alltrim(Str((cAlias)->NRTABELAFR ))})
		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return

Static Function TabTfFx(cTabela)

	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'TabTfFx ' + cTabela  )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )

		aadd(aTfProdFx ,{	  				 ;
		Alltrim(Str((cAlias)->CDFAIXA    )) ,;
		Alltrim(Str((cAlias)->CDFAIXASOM )) ,;
		Alltrim(Str((cAlias)->CDPRODUTO  )) ,;
		Alltrim(    (cAlias)->CDUNIDCALC )  ,;
		Alltrim(    (cAlias)->CGC		 )  ,;
		Alltrim(    (cAlias)->DTVALIDADE )  ,;
		Alltrim(Str((cAlias)->IDFAIXAUNI )) ,;
		Alltrim(Str((cAlias)->NRTABELAFR )) ,;
		Alltrim(Str((cAlias)->QTFIM		 )) ,;
		Alltrim(Str((cAlias)->QTMINIMADE )) 		})

		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return

Static Function TabTfCliRo(cTabela)

	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'TabTfCliro ' + cTabela  )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	//aStrucAlia := dbStruct(cAlias)

	While !(cAlias)->( EOF() )
		aadd(aTfCliProR,{		   			      ;
			Alltrim((cAlias)->CGC) 				 ,;	//cgc
			Alltrim(Str((cAlias)->NRTABELAFR ))  ,; //nr-tabela-frete
			Alltrim((cAlias)->DSPAISDEST )  	 ,; //ds-pais-destino
			Alltrim((cAlias)->BDESTINO   )		 ,; //cod-estab-destino
			Alltrim((cAlias)->BORIGEM    )  	 ,; //cod-estab-origem
			Alltrim((cAlias)->CDUFORIGEM )  	 ,;	//cd-uf-origem
			Alltrim((cAlias)->CDUFDESTIN )  	 ,; //cd-uf-destino
			Alltrim(Str((cAlias)->CDPRIORIDA ))  ,; //cd-prioridade
			Alltrim(Str((cAlias)->NRROTA     ))  ,; //nr-rota
			Alltrim((cAlias)->DSPAISORIG     )   ,; //ds-pais-origem
			Alltrim(Str((cAlias)->IDORIGEM   ))  ,; //id-origem
			Alltrim((cAlias)->SENTIDO        )   ,; //id-duplo-sentido
			Alltrim(Str((cAlias)->IDDESTINO  ))  ,; //id-destino
			Alltrim(Str((cAlias)->EDESTINO   ))  ,; //nr-cidade-destino
			Alltrim(Str((cAlias)->EORIGEM    ))  ,; //nr-cidade-origem
			Alltrim(Str((cAlias)->ODESTINO   ))  ,; //nr-regiao-destino
			Alltrim(Str((cAlias)->OORIGEM    ))  ,; //nr-regiao-origem
			Alltrim(Str((cAlias)->AXREENTREG ))  ,; //val-max-reentrega
			Alltrim(Str((cAlias)->IADESTDE   ))  ,; //qt-distancia-dest-de
			Alltrim(Str((cAlias)->IADESTATE	 ))  ,;	//qt-distancia-dest-ate
			Alltrim(Str((cAlias)->IADE       ))  ,; //qt-distancia-de
			Alltrim(Str((cAlias)->IAATE      ))  ,; //qt-distancia-ate
			Alltrim(Str((cAlias)->CREENTREGA ))  ,; //val-pc-reentrega
			Alltrim(Str((cAlias)->VOLUCAO    ))})   //val-pc-devolucao

		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return

Static Function TabTfClient(cTabela)

	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'TabTfClient ' + cTabela  )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )
		aadd(aTfCliente ,{                    ;
		Alltrim((cAlias)->CGC)               ,;
		Alltrim(Str((cAlias)->(NRTABELAFR))) ,;
		Alltrim((cAlias)->(DTNEGOCIAC))})
		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return

Static Function TabNegocEmb(cTabela)

	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'TabNegocEmb ' + cTabela  )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )
		aadd(aNegocEmb ,{                     	;
		Alltrim((cAlias)->GCCLIENTE)         	,;
		Alltrim((cAlias)->(GCTRANSPOR))      	,;
		Alltrim((cAlias)->(ATINIVIGEN))      	,;
		Alltrim(sTR((cAlias)->(DPEDAGIOFR))) 	,;
		Alltrim(sTR((cAlias)->(DPEDAGIOIC))) 	,;
		Alltrim(SubStr((cAlias)->(CHAR_1),1,1)),;
		Alltrim((cAlias)->(ATFIMVIGEN))			} )
		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return

Static Function TabTfValVe(cTabela)

	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'TabTfValVe ' + cTabela  )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )
		aadd(aTfValVei ,{ 					  ;
		Alltrim((cAlias)->CGC) 				 ,; //1
		Alltrim(Str((cAlias)->(NRTABELAFR))) ,; //2
		Alltrim(Str((cAlias)->(CDPRODUTO)))  ,; //3
		Alltrim((cAlias)->(DTVALIDADE))      ,; //4
		Alltrim(Str((cAlias)->(PCENTREGA)))  ,; //5
		Alltrim(Str((cAlias)->IDPRAZO	 ))  ,; //6
		Alltrim((cAlias)->HRPRAZO		 )   ,; //7
		Alltrim(Str((cAlias)->NRDIASPRAZ ))  ,; //8
		Alltrim(Str((cAlias)->INT1       ))  ,; //9
		Alltrim((cAlias)->DTULTALTER     )   ,; //10
		Alltrim((cAlias)->HRULTALTER  	 )   ,; //11
		Alltrim((cAlias)->NMUSUARIOA  	 )   ,; //12
		Alltrim(Str((cAlias)->NRROTA  	 ))  ,; //13
		Alltrim(Str((cAlias)->QTFAIXA 	 ))  ,; //14
		Alltrim((cAlias)->CHAR1		  	 )	 ,; //15
		Alltrim((cAlias)->CDTIPOVEIC 	 )   ,; //16
		Alltrim(Str((cAlias)->VALFRETEPE ))  ,; //17
		(cAlias)->VLFRETEUNI 			     ,; //18
		(cAlias)->PCFRETEVAL				 ,;	//19
		Val(SubStr( (cAlias)->CHAR1 ,166,16 )),;//20
		(cAlias)->PCENTREGA                   ,;//21
		(cAlias)->VALPERNOIT                  ,;//22
		(cAlias)->VALDIARIA				      ,;//23
		(cAlias)->VLPEDAGIO                   ,;//24
		(cAlias)->VLPEDAGIOM                  ,;//25
		(cAlias)->QTFAIXA                     })//26

		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return

Static Function TabTfProdV(cTabela)

	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'TabTfProdV ' + cTabela  )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )
		aadd(aTfProdVei ,{ Alltrim((cAlias)->CGC) ,;
		 Alltrim(Str((cAlias)->(NRTABELAFR))),;
		 Alltrim(Str((cAlias)->(CDPRODUTO))),;
		 Alltrim((cAlias)->(DTVALIDADE))} )
		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return

Static Function TabTfProdF(cTabela)
	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'TabTfProdF ' + cTabela  )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )
		aadd(aTfProdFai ,{ ;
			Alltrim((cAlias)->CGC) , ;
			Alltrim(Str((cAlias)->(NRTABELAFR))) , ;
			Alltrim(Str((cAlias)->(CDPRODUTO))) , ;
			Alltrim((cAlias)->(DTVALIDADE)) , ;
			Alltrim(Str((cAlias)->(CDFAIXA))) , ;
			Alltrim(Str((cAlias)->(IDFAIXAUNI)))} )
		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return

Static Function TabTfVal(cTabela)
	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'TabTfVal ' + cTabela  )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )
		aadd(aTfValores , {			;
			Alltrim( (cAlias)->CGC ) ,;                     //1
			Alltrim(Str((cAlias)->NRTABELAFR  )) ,;         //2
			Alltrim(Str((cAlias)->CDPRODUTO   )) ,;			//3
			Alltrim(	(cAlias)->DTVALIDADE  )  ,;	  		//4
			Alltrim(Str((cAlias)->VLFRETEMIN  )) ,;			//5
			Alltrim(	(cAlias)->CHAR1       )  ,;			//6
			Alltrim(Str((cAlias)->VLTXENTREG  )) ,;	 		//7
			Alltrim(Str((cAlias)->CDFAIXA 	  )) ,;			//8
			Alltrim(Str((cAlias)->NRROTA  	  )) ,;			//9
			Alltrim((cAlias)->DTULTALTER      )  ,;	  		//10
			Alltrim((cAlias)->HRULTALTER      )  ,;			//11
			Alltrim((cAlias)->IDCONSPRAZ      )  ,;			//12
			Alltrim(Str((cAlias)->IDPRAZO	  )) ,;			//13
			Alltrim((cAlias)->NMUSUARIOA      )	 ,;			//14
			Alltrim(Str((cAlias)->NRDIASPRAZ  )) ,;			//15
			Alltrim(Str((cAlias)->QTUNIDADEM  )) ,;			//16
			Alltrim(Str((cAlias)->INT1        )),;			//17
			Alltrim(Str((cAlias)->VALFRETEPE  )),;			//18
			(cAlias)->VLFRETEUNI                ,;			//19
			(cAlias)->PCFRETEVAL				,;    		//20
			(cAlias)->VLSUFRAMA                 ,;          //21
			(cAlias)->VLITR                     ,;          //22
			(cAlias)->VLDESPACHO			    ,;          //23
			(cAlias)->VLTXCONHEC                ,;			//24
			(cAlias)->VLTXCOLETA                ,;  		//25
			(cAlias)->PCADEME                   ,;			//26
			(cAlias)->VLMINIMOAD                ,;			//27
			(cAlias)->VLPEDAGIO                 ,;          //28
			(cAlias)->VLPEDAGIOM                ,;          //29
			(cAlias)->VLTXENTREG                ,;			//30
			(cAlias)->QTFAIXA                   })			//31

		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return

Static Function TabCidade(cTabela)

	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'TabCidade ' + cTabela  )
	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )
		aadd(aCidade , { ;
		Alltrim((cAlias)->NM_COMPLETO) ,;
		(cAlias)->NR_CIDADE	} )
		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return

Static Function TabEstr(cTabela)

	Local aArea := cAlias
	Local aNovoCampo := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'TabEstr ' + cTabela  )

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )
	//	//conout( Time() + " - " + ' Emitente ' + cTabela + 'CGC ' + Alltrim(    (cAlias)->CGC            ) + 'Cod Emit.' + Alltrim(Str((cAlias)->COD_EMITENTE   )) +	'Cidade' + Alltrim(    (cAlias)->CIDADE         ) )
		aadd(aEmitentetr,{ ;
		Alltrim(    (cAlias)->CGC            )  ,;
		Alltrim(Str((cAlias)->COD_EMITENTE   )) ,;
		Alltrim(    (cAlias)->CIDADE         )	})
		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias  := aArea
	aCampos := aNovoCampo
	RestArea( aAreaAtu )
Return

Static Function BuscaTabEst(cTabela,xNovoCampo,CampoBusca,cCampoRetor)

	Local nPos       := 0
	Local xValue     := ""
	Local cAliasRes  := cAlias
	Local aCamposRes := aCampos
	Local aAreaAtu := GetArea()

	////conout( Time() + " - " + 'BuscaTabEst '  + cTabela )

	lGravaLog  := .F.

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )
		If Valtype((cAlias)->&(CampoBusca)) == "N"
			If (cAlias)->&(CampoBusca) == xNovoCampo
				xValue := (cAlias)->&(cCampoRetor)
				Exit
			Endif
		Else
			If Alltrim((cAlias)->&(CampoBusca)) == Upper(Alltrim(xNovoCampo))     //CampoBusca
				xValue := (cAlias)->&(cCampoRetor)//cCampoRetor
				Exit
			Endif
		Endif
		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	cAlias     := cAliasRes
	aCampos    := aCamposRes
	RestArea( aAreaAtu )
	lGravaLog := .T.
Return xValue
// Fim Criação dos Arrays


// Fim Criação dos Arrays


/*----------------------------------------------------------------------------
Obter o conteudo apropriado do campo da tabela fornecida
Mapeamento dos tipos de dado:
Progress	Protheus
--------	--------
Character   Caracter
Integer     Numérico
Decimal     Numérico
Date        Data (está apresentando problemas)
Logical     Character (no -> "0", yes -> "1")

----------------------------------------------------------------------------*/
Static Function getContent( cNmTabela, cNmCampo, lNovo , nCasaIni , nCasaFim , cNmParam )
	Local xValue := NIL
	Local xAux
	Local nPos     := 0
	Local nPosnovo := 0
	Local xNovoCampo
	Local nI

	Local xAux1
	Local xAux2
	Local xAux3
	Local xAux4
	Local i, j

	Default lNovo := .F. //Variavel para tratamento de campos novos, que podem não existir no TMS 4.01 mas devem ser tratados com referencias de campos de la

	nPos := aScan( aCampos, {|x| x[1] == cNmCampo} )
	
	/*If cNmTabela == "estabelec-tr"
		If cNmCampo == "cod-estabel"
			nPos := 1
		EndIf
	EndIf
	
	conout("getContent.nPos: " + AllTrim(Str(nPos)))
	*/
	
	If nPos > 0 .Or. lNovo

		If !lNovo
			xAux := (cAlias)->&( aCampos[nPos,2] )
		Endif
		
		Do Case
			Case cNmTabela == "estabelec-tr"
				Do Case
					Case cNmCampo == "cod-estabel"
						xAux1 := aScan( aColsFil , { |x| x[1] == Alltrim(Upper(xAux)) } )
						If xAux1 > 0
							xValue := aColsFil[xAux1][2]
						Endif
					Otherwise
						xValue := xAux
				EndCase
			Case cNmTabela == "cidade-tr"
				Do Case
					Case cNmCampo == "ds-pais"
						xValue := Posicione( "SYA", 2, xFilial( "SYA" ) + AllTrim(UPPER( xAux )), "YA_CODGI" )
					Case cNmCampo == "ds-pais2"
						nPos := aScan( aCampos, {|x| x[1] == "ds-pais"} )
						xAux := (cAlias)->&( aCampos[nPos,2] )
						xValue := AllTrim(Upper(xAux))
					Case cNmCampo == "id-tb-suframa"
						xValue := if( AllTrim( xAux ) == "0" /* 0=Não */, "2", "1" )
					Otherwise
						xValue := xAux
				EndCase

			Case cNmTabela == "motorista"
				Do Case
					Case cNmCampo == "dt-situacao"
						// Todo campo data no TMS virá como caracter, por isso a conversão novamente para data
						xValue := STOD( xAux )
					Case cNmCampo == "cd-motorista"
						// No TMS 4.01 é Integer, no FEM é caracter
						xValue := cValToChar( xAux )
					Case cNmCampo == "cd-situacao"
						// No TMS 4.01 é Integer, no FEM é caracter
						xValue := cValToChar( xAux )
					Otherwise
						xValue := xAux
				EndCase

			Case cNmTabela == "tabela-401"
				Do Case
					Case cNmCampo == "campo-a-converter" // TODO: Trocar pelo nome do campo do TMS que necessita de tratamento
						xValue := "valor-convertido" // TODO: Escrever o tratamento necessário para conversão do campo
					Otherwise
						xValue := xAux
				EndCase
			Case cNmTabela == "embalagem"
				Do Case
					Case cNmCampo == "cod-embalagem"
						xValue := SubStr(xAux,1,12)
					Case cNmCampo == "des-embalagem"
						xValue := SubStr(xAux,1,50)
					Otherwise
						xValue := xAux
				EndCase
			Case cNmTabela == "mot-ocor"
			    Do Case
			    	Case cNmCampo == "cd-motivo"
				    	xValue := cValToChar(xAux)
			    	Case cNmCampo == "cd-provocado-por"
			    		Do Case
			    			Case xAux == 1
			    				xValue := "1"
			    			Case xAux == 2
			    				xValue := "2"
			    			Case xAux == 3
			    				xValue := "4"
			    			Case xAux == 4
			    				xValue := "3"
		    				Otherwise
								xValue := xAux
			    		EndCase
			    	Case cNmCampo == "ds-motivo"
				    	xValue := SubStr(xAux,1,50)
			    	Case cNmCampo == "log-1"
				    	IIf(xAux == "1", xValue := "1", xValue := "2")
					Otherwise
						xValue := xAux
			    EndCase
			Case cNmTabela == "tipo-ocorrencia"
				Do Case
					Case cNmCampo == "cd-tipo"
				    	xValue := cValToChar(xAux)
					Case cNmCampo == "ds-tp-ocor"
						xValue := SubStr(xAux,1,50)
					Case cNmCampo == "id-tipo-ocorrencia"
					    //Númeração do sistema TMS 4.01
						//1 - Entrega
						//2 - Reentrega
						//3 - Devolução
						//4 - Anulação
						//5 - Sinistro
						//6 - Pernoite
						//7 - Outros

						//Númeração Protheus
						//1 - Calculo Adicional
						//2 - Cancelamento Frete
						//3 - Simples Registro
						Do Case
							Case xAux == 1
								xValue := "4"
			    			Case xAux == 5 .Or. xAux == 7
				    			xValue := "3"
		    		   		Case xAux == 2 .Or. xAux == 3 .Or. xAux == 4 .Or. xAux == 6
			    		   		xValue := "1"
			    		   	Otherwise
								xValue := xAux
			    		EndCase
					Case cNmCampo == "GU5_TPCALC" //Tratamento para campo inexistente no TMS 4.01
						nPosnovo := aScan( aCampos, {|x| x[1] == "id-tipo-ocorrencia"} )
						if nPosnovo > 0
							xNovoCampo := (cAlias)->&( aCampos[nPosnovo,2] )

							//Tipo Cálculo
							//1 - Reentrega
							//2 - Devolução
							//3 - Serviço
							Do Case
			    				Case xNovoCampo == 2 .Or. xNovoCampo == 5 .Or. xNovoCampo == 7
					    			xValue := "1"
			    		   		Case xNovoCampo == 3 .Or. xNovoCampo == 4
				    		   		xValue := "2"
			    		   		Case xNovoCampo == 6
			    		   			xValue := "3"
					   			Otherwise
									xValue := xAux
				    		EndCase
						Endif

					Case cNmCampo == "log-2"
						IIf(xAux == "1", xValue := "1", xValue := "2")
					Case cNmCampo == "int-2"
						//Númeração do sistema TMS 4.01
						//0 - Nenhuma
						//2 - Alerta
						//3 - Bloquear Documento
						Do Case
							Case xAux == 0 .Or. xAux == 1
								xValue := "1"
							Case xAux == 2
								xValue := "2"
							Case xAux == 3
								xValue := "3"
							Otherwise
								xValue := xAux
						EndCase

					Otherwise
						xValue := xAux
				EndCase
			Case cNmTabela == "tp-mot-ocor"
				Do Case
					Case cNmCampo == "cd-motivo"
						xValue := cValToChar(xAux)
					Case cNmCampo == "cd-tipo"
						xValue := cValToChar(xAux)
					Otherwise
					xValue := xAux
				EndCase
			Case cNmTabela == "integracao-erp"
				If cNmCampo == "cod-modulo"
					IIf(Alltrim(xAux) == "1", xValue := "1", xValue := "2")
				Endif
			Case cNmTabela == "param-vendas"
				If cNmCampo == "char-1"
					IIf(SubStr(xAux,1,1) == "Y", xValue := "1", xValue := "2")
				Endif
				If cNmCampo == "cd-unidade-peso"
					xValue := xAux
				Else
					xValue := ""
				Endif
			Case cNmTabela == "param-ctrl-frete"
				Do Case
					Case cNmCampo == "id-selecao-frete"
						//TMS 4.01
						//1 - Menor valor de frete
						//2 - Menor prazo de entrega
						//3 - Seleção manual

						//FE
						//1 - Usuario
						//2 - Menor valor de Frete
						//3 - Menor Prazo de entrega
						Do Case
							Case xAux == 1
								xValue := "2"
							Case xAux == 2
								xValue := "3"
							Case xAux == 3
								xValue := "1"
							Otherwise
								xValue := ""
						EndCase
					Case cNmCampo == "id-rateio-frete"
						//TMS 4.01
						//1 - Peso
						//2 - Valor
						//3 - Cubagem
						//4 - Quantidade

						//FE
						//1 - Peso mercadoria
						//2 - Valor mercadoria
						//3 - Volume
						//4 - Quantidade
						Do Case
							Case xAux == 1
								xValue := "1"
							Case xAux == 2
								xValue := "2"
							Case xAux == 3
								xValue := "3"
							Case xAux == 4
								xValue := "4"
							Otherwise
								xValue := ""
						EndCase
					Case cNmCampo == "char-1"
						IIf( SubStr(xAux,nCasaIni,nCasaFim) == "y" , xValue := "1" , xValue := "2")
					Case cNmCampo == "id-conf-fatura"
						Do Case
							Case xAux == 2 .Or. xAux == 3
								Do Case
									Case cNmParam == "MV_CFAGRUP"
										xValue := "1"
									Case cNmParam == "MV_CFVLFAT"
										xValue := "2"
		       						Case cNmParam == "MV_CFCONPG"
			       						xValue := "2"
		   						Otherwise
									xValue := "2"
		       					EndCase
							Case xAux == 4 .Or. xAux == 5
								Do Case
									Case cNmParam == "MV_CFAGRUP"
										xValue := "2"
									Case cNmParam == "MV_CFVLFAT"
										xValue := "1"
		       						Case cNmParam == "MV_CFCONPG"
			       						xValue := "2"
							    Otherwise
									xValue := "2"
	       				 		EndCase
							Case xAux == 6 .Or. xAux == 7
								Do Case
							   		Case cNmParam == "MV_CFAGRUP"
										xValue := "1"
							 		Case cNmParam == "MV_CFVLFAT"
										xValue := "1"
	       							Case cNmParam == "MV_CFCONPG"
		       							xValue := "2"
		       					Otherwise
									xValue := "2"
		       					EndCase
							Case xAux == 8 .Or. xAux == 9
								Do Case
									Case cNmParam == "MV_CFAGRUP"
										xValue := "2"
									Case cNmParam == "MV_CFVLFAT"
										xValue := "2"
	       							Case cNmParam == "MV_CFCONPG"
		       							xValue := "1"
		    					Otherwise
									xValue := "2"
	       						EndCase
							Case xAux == 10 .Or.  xAux == 11
								Do Case
									Case cNmParam == "MV_CFAGRUP"
										xValue := "1"
									Case cNmParam == "MV_CFVLFAT"
										xValue := "2"
	       							Case cNmParam == "MV_CFCONPG"
		       							xValue := "1"
		       					Otherwise
									xValue := "2"
	       						EndCase
							Case xAux == 12 .Or. xAux == 13
								Do Case
									Case cNmParam == "MV_CFAGRUP"
										xValue := "2"
									Case cNmParam == "MV_CFVLFAT"
										xValue := "1"
	       							Case cNmParam == "MV_CFCONPG"
		       							xValue := "1"
		       					Otherwise
									xValue := "2"
		       					EndCase
							Case xAux == 14 .Or. xAux == 15
								Do Case
									Case cNmParam == "MV_CFAGRUP"
										xValue := "1"
									Case cNmParam == "MV_CFVLFAT"
										xValue := "1"
	       							Case cNmParam == "MV_CFCONPG"
		       							xValue := "1"
		       					Otherwise
									xValue := "2"
	       						EndCase
	   						Otherwise
								xValue := "2"
	       				EndCase
	       			Case cNmCampo == "id-conf-ctrc"
		       			Do Case
							Case xAux == 0
								Do Case
									Case cNmParam == "MV_DCOUT"
										xValue := "2"
									Case cNmParam == "MV_DCABE"
										xValue := "2"
		       						Case cNmParam == "MV_DCTOT"
			       						xValue := "2"
	   	       					Otherwise
									xValue := "2"
		       					EndCase
		       				Case xAux == 1
								Do Case
									Case cNmParam == "MV_DCOUT"
										xValue := "1"
									Case cNmParam == "MV_DCABE"
										xValue := "2"
		       						Case cNmParam == "MV_DCTOT"
			       						xValue := "2"
		       					Otherwise
									xValue := "2"
		       					EndCase
		       				Case xAux == 2
								Do Case
									Case cNmParam == "MV_DCOUT"
										xValue := "2"
									Case cNmParam == "MV_DCABE"
										xValue := "1"
		       						Case cNmParam == "MV_DCTOT"
			       						xValue := "2"
	   	       					Otherwise
									xValue := "2"
		       					EndCase
		       				Case xAux == 3
								Do Case
									Case cNmParam == "MV_DCOUT"
										xValue := "1"
									Case cNmParam == "MV_DCABE"
										xValue := "1"
		       						Case cNmParam == "MV_DCTOT"
			       						xValue := "2"
		       					Otherwise
									xValue := "2"
		       					EndCase
		       				Case xAux == 4
								Do Case
									Case cNmParam == "MV_DCOUT"
										xValue := "2"
									Case cNmParam == "MV_DCABE"
										xValue := "2"
		       						Case cNmParam == "MV_DCTOT"
			       						xValue := "1"
	   	       					Otherwise
									xValue := "2"
		       					EndCase
		       				Case xAux == 5
								Do Case
									Case cNmParam == "MV_DCOUT"
										xValue := "2"
									Case cNmParam == "MV_DCABE"
										xValue := "1"
		       						Case cNmParam == "MV_DCTOT"
			       						xValue := "2"
	   	       					Otherwise
									xValue := "2"
		       					EndCase
		       				Case xAux == 6
								Do Case
									Case cNmParam == "MV_DCOUT"
										xValue := "2"
									Case cNmParam == "MV_DCABE"
										xValue := "1"
		       						Case cNmParam == "MV_DCTOT"
			       						xValue := "1"
	 	       					Otherwise
									xValue := "2"
		       					EndCase
		       				Case xAux == 7
								Do Case
									Case cNmParam == "MV_DCOUT"
										xValue := "1"
									Case cNmParam == "MV_DCABE"
										xValue := "1"
		       						Case cNmParam == "MV_DCTOT"
			       						xValue := "1"
			   					Otherwise
									xValue := "2"
		       					EndCase
		   					Otherwise
								xValue := ""
			       		EndCase
					Case cNmCampo == "val-max-tolerancia"
						xValue := xAux
					Case cNmCampo == "val-pct-tolerancia"
						xValue := xAux
					Case cNmCampo == "dec-1"
						xValue := xAux
					Case cNmCampo == "dec-2"
						xValue := xAux
					Otherwise
						xValue := ""
				EndCase

			Case cNmTabela == "param-contab-emb"
				Do Case
					Case cNmCampo == "val-peso-grp-1"
						xValue := xAux
					Case cNmCampo == "val-peso-grp-2"
						xValue := xAux
					Case cNmCampo == "val-peso-grp-3"
						xValue := xAux
					Case cNmCampo == "val-peso-grp-4"
						xValue := xAux
					Case cNmCampo == "val-peso-grp-5"
						xValue := xAux
					Case cNmCampo == "vli-peso-grp-6"
						xValue := xAux
					Case cNmCampo == "vli-peso-grp-7"
						xValue := xAux
					Case cNmCampo == "char-1"
						//TMS 4.01 - Somente os campos que ainda são utilizados para contabilização
						//1 - Tipo Operação
						//2 - Região de Vendas
						//3 - Item
						//7 - Estabelecimento
						//8 - Grupo Cliente
						//11 - Serie
						//12 - Produto de Frete
						//13 - Tipo Documento

						//FE
						//1 - Filial
						//2 - Tipo Operação
						//3 - Item
						//4 - Região Comercial
						//5 - Grupo Clientes
						//6 - Serie
						//7 - Classificação Frete
						//8 - Tipo Operação

						Do Case
							Case SubStr(xAux,nCasaIni,nCasaFim) == "01"
								xValue := "02"
							Case SubStr(xAux,nCasaIni,nCasaFim) == "02"
								xValue := "04"
							Case SubStr(xAux,nCasaIni,nCasaFim) == "03"
								xValue := "03"
							Case SubStr(xAux,nCasaIni,nCasaFim) == "07"
								xValue := "01"
							Case SubStr(xAux,nCasaIni,nCasaFim) == "08"
								xValue := "05"
							Case SubStr(xAux,nCasaIni,nCasaFim) == "11"
								xValue := "06"
							Case SubStr(xAux,nCasaIni,nCasaFim) == "12"
								xValue := "07"
							Case SubStr(xAux,nCasaIni,nCasaFim) == "13"
								xValue := "08"
							Otherwise
								xValue := "  "
						EndCase
					Case cNmCampo == "data-1"
						xValue := xAux
					Case cNmCampo == "char-2"
						If nCasaIni == 13
							IIf(SubStr(xAux,nCasaIni,nCasaFim) == "1" , xValue := "1" ,IIf(SubStr(xAux,nCasaIni,nCasaFim) == "2",xValue := "2", xValue := "3" ))
						ElseIf nCasaFim == 4
							IIf(SubStr(xAux,nCasaIni,nCasaFim) != "0" , xValue := SubStr(xAux,nCasaIni,nCasaFim), xValue := "")
						Else
							IIf(SubStr(xAux,nCasaIni,nCasaFim) == "1" , xValue := "1" ,IIf(SubStr(xAux,nCasaIni,nCasaFim) == "3",xValue := "3", xValue := "2" ))
						Endif
					Case cNmCampo == "cod-item"
						xValue := xAux
					Otherwise
						xValue := 0
				EndCase
			Case cNmTabela == "param-tributacao"
				Do Case
					Case cNmCampo == "pc-pis"
						xValue := xAux
					Case cNmCampo == "pc-confins"
						xValue := xAux
					Case cNmCampo == "log-1"
						IIf(xAux == "1", xValue := "1" , xValue := "2" )
				EndCase
			Case cNmTabela == "param-contrato"
				Do Case
					Case cNmCampo == "pc-base-ir"
						xValue := xAux
					Case cNmCampo == "vl-min-desc-ir"
						xValue := xAux
					Case cNmCampo == "pc-sest-senat"
						xValue := xAux
					Case cNmCampo == "id-deduz-sest-senat"
						IIf(xAux == "1", xValue := "1" , xValue := "2" )
					Case cNmCampo == "pc-inss-emp"
						xValue := xAux
					Case cNmCampo == "pc-inss-terc"
						xValue := xAux
					Case cNmCampo == "log-1"
						IIf(xAux == "1", xValue := "1" , xValue := "2" )
					Case cNmCampo == "vl-lim-ret-inss-terc"
						xValue := xAux
					Case cNmCampo == "char-1"
						xValue := SubStr(xAux,nCasaIni,nCasaFim)
					Case cNmCampo == "log-2"
						IIf(xAux == "1", xValue := "1" , xValue := "2" )
				EndCase
			Case cNmTabela == "calen-coml-tr"
				Do Case
					Case cNmCampo == "cod-estabel"
						xAux1 := aScan( aColsFil , { |x| x[1] == Alltrim( Upper(xAux) ) } )

						If xAux1 > 0
							xValue := aColsFil[xAux1][2]
						Endif
					Case cNmCampo == "tipo-dia"
						xValue := Alltrim(Str(xAux))
	    			OtherWise
						xValue := xAux
				EndCase
			Case cNmTabela == "faixas-ir"
				Do Case
					Case cNmCampo == "vl-base-calc-de"
						xValue := NoRound(xAux,2)
					Case cNmCampo == "vl-base-calc-ate"
						IIf( Len(Alltrim(Str(xAux))) > 12, xValue := Val(SubStr(Alltrim(Str(xAux)),3,12)), xValue := Val(SubStr(Alltrim(Str(xAux)),1,12)))
					Case cNmCampo == "vl-deduzir"
						IIf( Len(Alltrim(Str(xAux))) > 12, xValue := Val(SubStr(Alltrim(Str(xAux)),3,12)), xValue := Val(SubStr(Alltrim(Str(xAux)),1,12)))
					Otherwise
						xValue := xAux
				EndCase
			Case cNmTabela == "gr-cli-tr"
				Do Case
					Case cNmCampo == "cod-gr-cli"
						xValue := cValToChar(xAux)
					Case cNmCampo == "descricao"
						xValue := SubStr(xAux,1,50)
					Otherwise
						xValue := xAux
				EndCase
			Case cNmTabela == "regiao-cep"
				Do Case
					Case cNmCampo == "nr-regiao"
						xValue := cValToChar(xAux)
					Case cNmCampo == "nr-cep-inicial"
						xValue := xAux
					Case cNmCampo == "nr-cep-final"
						xValue := xAux
					Otherwise
						xValue := xAux
				EndCase

			Case cNmTabela == "regiao-cidade"
				Do Case
					Case cNmCampo == "nr-cidade"
						xValue := cValToChar(xAux)
					Case cNmCampo == "nr-regiao"
						xValue := cValToChar(xAux)
					Otherwise
						xValue := xAux
				EndCase

			Case cNmTabela == "regiao-tr"
				Do Case
					Case cNmCampo == "nr-regiao"
						xValue := cValToChar(xAux)
					Case cNmCampo == "cd-uf"
						xValue := AllTrim(xAux)
					Case cNmCampo == "ds-longa"
						xValue := SubStr(xAux,1,50)
					Case cNmCampo == "char-2" // Pais
						xAux := AllTrim(Upper(xAux))
						If Empty(xAux)
							nPosnovo := aScan( aCampos, {|x| x[1] == "cd-uf"} )
	
							If nPosnovo > 0
								xNovoCampo := (cAlias)->&( aCampos[nPosnovo,2] )
							Endif
	
						    xAux := BuscaTabEst("uf-tr",xNovoCampo,"CD_UF","DS_PAIS")
						EndIf
						
						xValue := Posicione( "SYA", 2, xFilial( "SYA" ) + UPPER(xAux), "YA_CODGI" )
					Case cNmCampo == "ds-sigla"
						xValue := SubStr(xAux,1,5)
					Case cNmCampo == "id-demais-cidades"
						IIf(xAux == "1", xValue := "1", xValue := "2")
					Otherwise
						xValue := xAux
				EndCase
			Case cNmTabela == "tabela-ir"
				Do Case
					Case cNmCampo == "dt-validade-de"
						xValue := xAux
					Case cNmCampo == "ds-tabela"
						xValue := SubStr(xAux,1,50)
					Case cNmCampo == "dt-validade-ate"
						xValue := xAux
					Case cNmCampo == "vl-dep-ir"
						IIf( Len(Alltrim(Str(xAux))) > 12, xValue := Val(SubStr(Alltrim(Str(xAux)),3,12)), xValue := Val(SubStr(Alltrim(Str(xAux)),1,12)))
					Otherwise
						xValue := xAux
				EndCase
			Case cNmTabela == "tipo-veiculo"
				Do Case
					Case cNmCampo == "cd-tipo-veiculo"
						xValue := Alltrim(xAux)
					Case cNmCampo == "altura"
						xValue := xAux
					Case cNmCampo == "comprimento"
						xValue := xAux
					Case cNmCampo == "ds-longa"
						xValue := SubStr(xAux,1,50)
					Case cNmCampo == "id-posicao"
						IIf(xAux == 1, xValue := "1", xValue := "2")
					Case cNmCampo == "largura"
						xValue := xAux
					Case cNmCampo == "val-carga-util"
						xAux := Alltrim(Str(xAux))

						If "." $ xAux
							If Len(SubStr(xAux,RAT("." , xAux ) , 3)) == 2
								xAux += "0"
							Else
								xAux := STUFF( xAux , ( RAT( "." , xAux ) + 3 ) , 3 , "" )
							Endif
						Else
							xAux += ".00"
						Endif

						xAux := PadL(xAux,17,"0")
					    xValue := Val(SubStr(xAux,6,17))
					Case cNmCampo == "val-fator-pedagio"
					   	xAux := Alltrim(Str(xAux))

						If "." $ xAux
							xAux := STUFF( xAux , ( RAT( "." , xAux )  ) , 5 , "" )
						Endif

						xAux := PadL(xAux,5,"0")

						xValue := Val(SubStr(xAux,4,5))

					Case cNmCampo == "val-volume-util"
						xAux := Alltrim(Str(xAux))

						If "." $ xAux
							If Len(SubStr(xAux,RAT("." , xAux ) , 3)) == 2
								xAux += "0"
							Else
								xAux := STUFF( xAux , ( RAT( "." , xAux ) + 3 ) , 3 , "" )
							Endif
						Else
							xAux += ".00"
						Endif

						xAux := PadL(xAux,17,"0")
					    xValue := Val(SubStr(xAux,12,17))
					Otherwise
						xValue := xAux
				EndCase
			Case cNmTabela == "usuario-estabel"
				Do Case
					Case cNmCampo == "cod-estabel"
						xAux1 := aScan( aColsFil , { |x| x[1] == Alltrim( Upper(xAux) ) } )

						If xAux1 > 0
							xValue := aColsFil[xAux1][2]
						Endif
					Case cNmCampo == "cd-usuario"
						xValue := SubStr(xAux,1,6)
					Otherwise
						xValue := xAux
				EndCase

			Case cNmTabela == "veiculo"
				Do Case
					Case cNmCampo == "cd-veiculo"
						xValue := SubStr(xAux,1,16)
					Case cNmCampo == "altura"
						xValue := Val(StrZero(xAux,5))
					Case cNmCampo == "cd-proprietario"
						xAux := BuscaTabEst("proprietario",xAux,"ETARIO","NR_CGC_CPF")

						dbSelectArea("GU3")
						dbSetOrder(11)
						If dbSeek(xFilial("GU3") + xAux )
							xValue := GU3->GU3_CDEMIT
						Else
							xValue := ""
						Endif

					Case cNmCampo == "cd-situacao"
						xValue := Alltrim(Str(xAux))
					Case cNmCampo == "cd-tipo-veiculo"
						xValue := StrZero(Val(xAux),10)
					Case cNmCampo == "cd-uf-cert-propriedade"
						xValue := xAux
					Case cNmCampo == "comprimento"
						xValue := xAux
					Case cNmCampo == "ds-placa"
						xValue := Alltrim(xAux)
					Case cNmCampo == "qt-carga-util"
						xAux := Alltrim(Str(xAux))

						If "." $ xAux
							If Len(SubStr(xAux,RAT("." , xAux ) , 3)) == 2
								xAux += "0"
							Else
								xAux := STUFF( xAux , ( RAT( "." , xAux ) + 3 ) , 3 , "" )
							Endif
						Else
							xAux += ".00"
						Endif

						xAux := PadL(xAux,9,"0")
					    xValue := Val(SubStr(xAux,1,9))
				    Case cNmCampo == "qt-pbt"
						xAux := Alltrim(Str(xAux))

						If "." $ xAux
							If Len(SubStr(xAux,RAT("." , xAux ) , 3)) == 2
								xAux += "0"
							Else
								xAux := STUFF( xAux , ( RAT( "." , xAux ) + 3 ) , 3 , "" )
							Endif
						Else
							xAux += ".00"
						Endif

						xAux := PadL(xAux,9,"0")
					    xValue := Val(SubStr(xAux,4,6))

				    Case cNmCampo == "GU8_TPPROP"
					    nPosnovo := aScan( aCampos, {|x| x[1] == "cd-proprietario"} )

						If nPosnovo > 0
							xNovoCampo := (cAlias)->&( aCampos[nPosnovo,2] )
						Endif

					    xAux := BuscaTabEst("proprietario",xNovoCampo,"ETARIO","NR_CGC_CPF")
					  IIf(Empty(BuscaTabEst("estabelec-tr",xAux      ,"CGC"   ,"CGC"       )),xValue := "1",xValue := "2")

					Otherwise
						xValue := xAux
				EndCase
			Case cNmTabela == "cont-emit-tr"
				Do Case
					Case cNmCampo == "cod-emitente"
						xValue := xAux
					Case cNmCampo == "area"
						xValue := SubStr(xAux,1,50)
					Case cNmCampo == "cargo"
						xValue := SubStr(xAux,1,30)
					Case cNmCampo == "e-mail"
						xValue := SubStr(xAux,1,50)
					Case cNmCampo == "nome"
						xValue := SubStr(xAux,1,50)
					Case cNmCampo == "observacao"
						xValue := SubStr(xAux,1,200)
					Case cNmCampo == "ramal"
						xAux := SubStr(xAux,2,4)
						 xValue := Val(xAux)
					Case cNmCampo == "ramal-fax"
						xAux := SubStr(xAux,2,4)
						xValue := Val(xAux)
					Case cNmCampo == "telefax"
						xValue := xAux
					Case cNmCampo == "telefone"
						xValue := xAux
					Otherwise
						xValue := xAux
				EndCase
			Case cNmTabela == "tipo-nf"
				Do Case
					Case cNmCampo == "cod-tipo"
						xValue := Alltrim(Str(xAux))
					Case cNmCampo == "ds-tipo"
						xValue := SubStr(xAux,1,50)
					Case cNmCampo == "ind-tipo-nf"
						If Alltrim(Str(xAux)) $ "2367"
							xValue := "1"
						ElseIf Alltrim(Str(xAux)) $ "458"
							xValue := "2"
						ElseIf Alltrim(Str(xAux)) $ "1"
							xValue := "3"
						Endif
					Otherwise
						xValue := xAux
				EndCase
			Case cNmTabela == "tipo-operacao"
				Do Case
					Case cNmCampo == "cd-tp-operacao"
						xValue := Alltrim(Str(xAux))
					Case cNmCampo == "ds-tp-operacao"
						xValue := SubStr(xAux,1,50)
					Otherwise
						xValue := xAux
				EndCase
			Case cNmTabela == "tf-produto"
				Do Case
					Case cNmCampo == "cd-produto"
						xValue := Alltrim(Str(xAux))
					Case cNmCampo == "ds-produto"
						xValue := SubStr(xAux,1,50)
					Otherwise
						xValue := xAux
				EndCase

			Case cNmTabela == "tf-tp-produto"
				Do Case
					Case cNmCampo == "cd-tp-produto"
						xValue := cValToChar(xAux)
					Case cNmCampo == "ds-tp-produto"
						xValue := SubStr(xAux,1,50)
					Otherwise
						xValue := xAux
				EndCase
			Case cNmTabela == "uf-tr"
				Do Case
					Case cNmCampo == "cd-uf"
						xValue := xAux
					Case cNmCampo == "cd-trib-est-cont-cif" .Or. cNmCampo == "cd-trib-est-ncont-cif" .Or. cNmCampo == "cd-trib-int-cont-cif" .Or. cNmCampo == "cd-trib-int-ncont-cif"
						Do Case
							Case xAux == 1 .Or. xAux == 7
								xValue := "1"
							Case xAux == 2 .Or. xAux == 5 .Or. xAux == 8
								xValue := "2"
							Case xAux == 3
								xValue := "3"
							Case xAux == 4
								xValue := "4"
							Case xAux == 6
								xValue := "6"
						EndCase
					Case cNmCampo == "pc-icms-est-cont-cif" .Or. cNmCampo == "pc-icms-est-ncont-cif" .Or. cNmCampo == "pc-icms-int-cont-cif" .Or. cNmCampo == "pc-icms-int-ncont-cif"
						xValue := xAux
					Otherwise
						xValue := xAux
				EndCase
			Case cNmTabela == "emitente-tr"
				Do Case
					Case cNmCampo == "cod-emitente"
						xValue := Alltrim(Str(xAux))
					Case cNmCampo == "cgc"
						xValue := Alltrim(xAux)
					Case cNmCampo == "cod-gr-cli"
						xValue := StrZero(xAux,4)
					Case cNmCampo == "ds-complemento"
						xValue := SubStr(xAux,1,50)
					Case cNmCampo == "ds-email"
						xValue := SubStr(xAux,1,50)
					Case cNmCampo == "ds-inf-comp"
						xValue := SubStr(xAux,1,10)
					Case cNmCampo == "dt-fundacao"
						xValue := Stod(xAux)
					Case cNmCampo == "dt-implantacao"
						xValue := Stod(xAux)
					Case cNmCampo == "endereco"
						xValue := SubStr(xAux,1,50)
					Case cNmCampo == "id-regime-trib"
						//TMS 4.01
						//1 Normal
						//2 Simplificado
						//3 Estimativa
						//4 Não Contribuinte

						//FE
						//1 Normal
						//2 Simplificado
						//3 Especial
						//4 Imune

						Do Case
							Case xAux == 1 .Or. xAux == 3
								xValue := "1"
							Case xAux == 2
								xValue := "2"
							Case xAux == 4
								xValue := "4"
						EndCase
					Case cNmCampo == "id-situacao"
						//TMS 4.01
						//1 Ativo
						//2 Em negociação
						//3 Inativa

						//FE
						//1 Em negociação
						//2 Liberada
						Do Case
							Case xAux == 1
								xValue := "1"
							Case xAux == 2
								xValue := "2"
							Otherwise
								xValue := "3"
						EndCase
					Case cNmCampo == "id-transportador"
						IIf(xAux == "1", xValue := "1", xValue := "2")
					Case cNmCampo == "identific"
						//TMS 4.01
						//1 Cliente
						//2 Fornecedor
						//3 Ambos
						If cNmParam == "GU3_CLIEN"
							If xAux == 1 .Or. xAux == 3
								xValue := "1"
							Else
								xValue := "2"
							Endif
						ElseIf cNmParam == "GU3_FORN"
							If xAux == 2 .Or. xAux == 3
								xValue := "1"
							Else
								xValue := "2"
							Endif
						Endif
					Case cNmCampo == "ins-estadual"
					    xValue := SubStr(xAux,1,19)
					Case cNmCampo == "ins-municipal"
					    xValue := SubStr(xAux,1,19)
					Case cNmCampo == "natureza"
		                Do Case
		                	Case xAux == 1
		                		xValue := "F"
		                	Case xAux == 2
		                		xValue := "J"
							OtherWise
								xValue := "X"
						EndCase
					Case cNmCampo == "nm-fantasia"
						xValue := SubStr(xAux,1,50)
					Case cNmCampo == "nome-abrev"
						xValue := SubStr(xAux,1,12)
					Case cNmCampo == "nome-emit"
						xValue := SubStr(xAux,1,50)
					Case cNmCampo == "ramal"
						xAux := SubStr(xAux,2,4)
						xValue := Val(xAux)
					Case cNmCampo == "ramal-fax"
						xAux := SubStr(xAux,2,4)
						xValue := Val(xAux)
					Case cNmCampo == "telefax"
				 		xValue := SubStr(xAux,1,15)
					Case cNmCampo == "telefone"
						xAux1 := StrToKarr(xAux,';')
						xValue := xAux1[1]
				 		//xValue := SubStr(xAux,1,14)
			 		Case cNmCampo == "log-1"
			 			IIf(xAux == "1", xValue := "1", xValue := "2")
		 			Case cNmCampo == "GU3_AUTON"
			 			nPosnovo := aScan( aCampos, {|x| x[1] == "cgc"} )
						if nPosnovo > 0
							xNovoCampo := (cAlias)->&( aCampos[nPosnovo,2] )
						Endif
			 			xValue := "" //BuscaTabEst("proprietario",xNovoCampo,"NR_CGC_CPF","NR_CGC_CPF")

			 			If !Empty(xValue)
			 				If xNovoCampo == xValue
				 				xValue := "1"
			 				Else
				 				xValue := "2"
			 				Endif
			 			Else
			 				xValue := "2"
			 			Endif
			 		//Não é mais utilizado, pois apenas passa a valer se a Natureza é Juridica o campo
			 		//será sim, caso contrário será não.
					/*Case cNmCampo == "GU3_CONICM" .Or. cNmCampo == "GU3_CONISS"
				   		nPosnovo := aScan( aCampos, {|x| x[1] == "id-regime-trib"} )
						If nPosnovo > 0
							xNovoCampo := (cAlias)->&( aCampos[nPosnovo,2] )
						Endif
						If xNovoCampo == 4 .Or. GU3->GU3_TPTRIB == "4"
							xValue := "2"
						Else
							xValue := "1"
						Endif*/
					//Case cNmCampo == "GU3_APUICM"
						//BuscaTabEst("negoc-embarcador",0,"LOG_1","LOG_1")
					Case cNmCampo == "GU3_EMFIL"
						nPosnovo := aScan( aCampos, {|x| x[1] == "cgc"} )
						if nPosnovo > 0
							xNovoCampo := (cAlias)->&( aCampos[nPosnovo,2] )
						Endif
						//If !Empty(BuscaTabEst("estabelec-tr",xNovoCampo,"CGC","CGC"))
						//	xValue := "1"
						//Else
							xValue := "2"
						//Endif
					Otherwise
						xValue := xAux
				EndCase
			Case cNmTabela == "negoc-embarcador"
				Do Case
					Case cNmCampo == "cgc-transportador"
						xValue := xAux
					Case cNmCampo == "cnpj-faturamento"
					  	nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( xAux ) } )

						IIf(nNovoPos > 0 ,	xValue := aEmitentetr[nNovoPos][2] , xValue := "")
					Case cNmCampo == "id-ocorr-obrig"
						IIf(xAux == "1", xValue := "1", xValue := "2")
					Case cNmCampo == "id-quebra-estab"
						IIf(xAux == "1", xValue := "1", xValue := "2")
					Case cNmCampo == "id-quebra-produto"
	   					IIf(xAux == "1", xValue := "1", xValue := "2")
					Case cNmCampo == "id-quebra-tipo-frete"
						IIf(xAux == "1", xValue := "1", xValue := "2")
					Case cNmCampo == "id-quebra-uf"
						IIf(xAux == "1", xValue := "1", xValue := "2")
					Case cNmCampo == "id-tp-comp-icms"
						xValue := xAux
					Case cNmCampo == "id-tp-comp-valor"
						xValue := xAux
					Case cNmCampo == "id-tp-devolucao"
						xValue := xAux
					Case cNmCampo == "id-tp-normal"
						xValue := xAux
					Case cNmCampo == "id-tp-reentrega"
						xValue := xAux
					Case cNmCampo == "log-1"
						IIf(xAux == "1", xValue := "1", xValue := "2")
					Case cNmCampo == "char-1"
						xValue := SubStr(xAux,nCasaIni,nCasaFim)
					Case cNmCampo == "int-1"
						xValue := xAux
					Case cNmCampo == "int-2"
						xValue := Alltrim(Str(xAux))
					Case cNmCampo == "cd-condicao-pagto"
						xValue := xAux
					OtherWise
						xValue := xAux
				EndCase
			Case cNmTabela == "condicao-pagto-tr"
			 	Do Case
					Case cNmCampo == "cd-condicao-pagto"
						xValue := xAux
					Case cNmCampo == "id-base"
						IIf(xAux == "1", xValue := "1", xValue := "2")
					Case cNmCampo == "id-dt-venc"
						xValue := Alltrim(Str(xAux))
					Case cNmCampo == "id-quarta"
						IIf(xAux == "1", xValue := "1", xValue := "2")
					Case cNmCampo == "id-terca"
						IIf(xAux == "1", xValue := "1", xValue := "2")
					Case cNmCampo == "id-segunda"
						IIf(xAux == "1", xValue := "1", xValue := "2")
					Case cNmCampo == "id-sexta"
						IIf(xAux == "1", xValue := "1", xValue := "2")
					Case cNmCampo == "id-quinta"
						IIf(xAux == "1", xValue := "1", xValue := "2")
					Case cNmCampo == "nr-dia-mes-base"
						xValue := Val(SubStr(xAux,nCasaIni,nCasaFim))
					Case cNmCampo == "id-tipo-pagto"
						IIf(xAux == 1, xValue := "1", xValue := "2")
					Case cNmCampo == "pz-vencimento"
						xValue := xAux
				EndCase
			Case cNmTabela == "proprietario"
				Do Case
					Case cNmCampo == "nr-cgc-cpf"
						xValue := xAux
					Case cNmCampo == "ds-org-exp"
						xValue := xAux
					Case cNmCampo == "id-gera-movto"
						IIf(xAux == 1, xValue := "1", xValue := "2")
					Case cNmCampo == "nr-dep-ir"
						xValue := xAux
					Case cNmCampo == "nr-inss"
						xValue := xAux
					Case cNmCampo == "nr-rtb"
						xValue := xAux
				EndCase
			Case cNmTabela == "conta-embarc"
				Do Case
					Case cNmCampo == "log-1"
						IIf(xAux == "1", xValue := "1", xValue := "2")
					OtherWise
						IIf( Empty(xAux) , xValue := "*" , xValue := xAux )
				Endcase
			Case cNmTabela == "tf-cliente"
				Do Case
					Case cNmCampo == "cgc"
						//nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( xAux ) } )
						//IIf(nNovoPos > 0 ,	xValue := aEmitentetr[nNovoPos][2] , xValue := "")
						xValue := verifEmit(xAux)
					Case cNmCampo == "cgc-link"
						//nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( xAux ) } )
						//IIf(nNovoPos > 0 ,	xValue := aEmitentetr[nNovoPos][2] , xValue := "")
						xValue := verifEmit(xAux)
					Case cNmCampo == "dt-criacao" .Or. cNmCampo == "dt-negociacao" .Or. cNmCampo == "dt-ult-atualizacao"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "char-1"
						xValue := SubStr(xAux,nCasaIni , nCasaFim)
					Case cNmCampo == "log-1"
				    	IIf(xAux == "1", xValue := "1", xValue := "2")
				 	Case cNmCampo == "nr-tabela-link"
				 		IIf(xAux > 0 , xValue := Alltrim(Str(xAux)) , xValue := "")
				 	Case cNmCampo == "int-2"
				    	IIf(xAux == 1, xValue := "2", xValue := "1")
					OtherWise
						IIf(Valtype(xAux) == "C" , xValue := xAux , xValue := Alltrim(Str(xAux)))
				EndCase
			Case cNmTabela == "tf-cli-prod"
				Do Case
					Case cNmCampo == "cgc"

						xValue := verifEmit(xAux)
						/*nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( xAux ) } )
						////conout( Time() + " - " + 'NNovoPos ' + cValtoChar(nNovoPos) )
						If(nNovoPos > 0)
							xValue := aEmitentetr[nNovoPos][2]
						Else
							xValue := ""
						EndIf*/
						////conout( Time() + " - " + 'CGC Emitente ' + xValue  )

					Case cNmCampo == "dt-validade" .Or. cNmCampo == "dt-validade-ate" .Or. cNmCampo == "dt-criacao"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "cd-unidade"
						nNovoPos := aScan(aColsUni , {|x| x[1] == Upper(Alltrim(xAux))})

						If nNovoPos > 0
							xValue := aColsUni[nNovoPos][2]
						Else
							xValue := ""
						Endif

					Case cNmCampo == "id-icms"
						IIf(xAux == "1", xValue := "1", xValue := "2")
					Case cNmCampo == "id-rateia-imposto"
						IIf(xAux == "1", xValue := "1", xValue := "2")
					Case cNmCampo == "id-dif-frete-min"
						IIf(xAux == 1, xValue := "1", xValue := "2")
					Case cNmCampo == "id-pedagio-emb"
						If xAux == "0"
							xValue := "1"
						Else
							xValue := "2"
						Endif

					Case cNmCampo == "id-situacao"
						IIf(xAux == 2, xValue := "1", xValue := "2")
					Case cNmCampo == "GV9_TPLOTA"
						nPos := aScan( aCampos, {|x| x[1] == "cgc" } )
						If nPos > 0
								xAux1 := (cAlias)->&( aCampos[nPos,2] )
							nPos := aScan( aCampos, {|x| x[1] == "nr-tabela-frete" } )
								xAux2 := (cAlias)->&( aCampos[nPos,2] )
							nPos := aScan( aCampos, {|x| x[1] == "cd-produto"      } )
								xAux3 := (cAlias)->&( aCampos[nPos,2] )
							nPos := aScan( aCampos, {|x| x[1] == "dt-validade" } )
								xAux4 := (cAlias)->&( aCampos[nPos,2] )

							For nI := 1 to Len(aTfProdFai)
								If aTfProdFai[nI][1] + aTfProdFai[nI][2] + aTfProdFai[nI][3] + aTfProdFai[nI][4] == Alltrim(xAux1) + Alltrim(Str(xAux2)) + Alltrim(Str(xAux3)) + Alltrim(xAux4)
									xValue := "1"
									Exit
								Endif
							Next nI

							For nI := 1 to Len(aTfProdVei)
								If aTfProdVei[nI][1] + aTfProdVei[nI][2] + aTfProdVei[nI][3] + aTfProdVei[nI][4] == Alltrim(xAux1) + Alltrim(Str(xAux2)) + Alltrim(Str(xAux3)) + Alltrim(xAux4)
									xValue := "2"
									Exit
								Endif
							Next nI

							If Empty(xValue)
								xValue := "1"
							Endif
						Endif
					Case cNmCampo == "log-1"
				    	IIf(xAux == "1", xValue := "1", xValue := "2")
		   			Case cNmCampo == "log-2"
				    	IIf(xAux == "1", xValue := "1", xValue := "2")
		   			Case cNmCampo == "GV9_ENVAPR"
		   				dbSelectArea("GVA")
		   				dbSetOrder(1)
		   				If dbSeek(xFilial("GVA")+GV9->GV9_CDEMIT+GV9->GV9_NRTAB)
		   					xValue := GVA->GVA_ENVAPR

		   				Endif
		   			Case cNmCampo == "char-1"
		   				If nCasaIni == 13
			   				If SubStr(xAux,13,1) == "y"
				   				xValue := "1"
			   				Else
		   						xValue := "2"
			   				Endif
			   			Else
			   				xValue := SubStr(xAux,nCasaIni,nCasaFim)
		   				Endif
		   			Case cNmCampo == "GV9_COMFXE"
			   			nPos := aScan( aCampos, {|x| x[1] == "cgc"             } )
			   			If nPos > 0
							xAux1 := (cAlias)->&( aCampos[nPos,2] )
							nPos := aScan( aCampos, {|x| x[1] == "nr-tabela-frete" } )
							xAux2 := (cAlias)->&( aCampos[nPos,2] )
							nPos := aScan( aCampos, {|x| x[1] == "cd-produto"      } )
							xAux3 := (cAlias)->&( aCampos[nPos,2] )
							nPos := aScan( aCampos, {|x| x[1] == "dt-validade-ate" } )
							xAux4 := (cAlias)->&( aCampos[nPos,2] )

							For nI := 1 to Len(aTfValVei)
								If aTfValVei[nI][1] + aTfValVei[nI][2] + aTfValVei[nI][3] + aTfValVei[nI][4] == Alltrim(xAux1) + Alltrim(Str(xAux2)) + Alltrim(Str(xAux3)) + Alltrim(xAux4)
									If Val(aTfValVei[nI][1]) > 0
										xValue := cCompEntr
										Exit
									Endif
								Endif
							Next nI

							For nI := 1 to Len(aTfValores)
								If aTfValores[nI][1] + aTfValores[nI][2] + aTfValores[nI][3] + aTfValores[nI][4] == Alltrim(xAux1) + Alltrim(Str(xAux2)) + Alltrim(Str(xAux3)) + Alltrim(xAux4)
									If Val(aTfValores[nI][7]) > 0
										xValue := cCompEntr
										Exit
									Endif
								Endif
							Next nI

							If Empty(xValue)
								xValue := ""
							Endif
						Endif
					Case cNmCampo == "qt-quilos-m3"
						xValue := xAux
					Case cNmCampo == "id-campo-imposto"
						xValue := Alltrim(Str(xAux))
					Case cNmCampo == "id-campo-minimo"
						xValue := Alltrim(Str(xAux))
					Case cNmCampo == "id-pedagio"
						//1 Não cobra
						//2 Tabela padrão
						//3 Pedágio por fração de peso //Pedagio variável
						//4 Pedágio por unidade //Pedagio Fixo
						//5 Pedágio pela tabela de distância
						//6 Pedágio de maior valor - Tabela padrão
						Do Case
							Case xAux == 1
								xValue := "1"
							Case xAux == 2
								xValue := "2"
							Case xAux == 3
								xValue := "3"
							Case xAux == 4
								xValue := "4"
							Case xAux == 5
								xValue := "5"
							Case xAux == 6
								xValue := "6"
						EndCase
					OtherWise
						IIf(Valtype(xAux) == "C" , xValue := xAux , xValue := Alltrim(Str(xAux)))
				EndCase
			Case cNmTabela == "nota-fiscal-tr"
				Do Case
					Case cNmCampo == "cod-estabel"
						xAux1 := aScan( aColsFil , { |x| x[1] == Alltrim( Upper(xAux) ) } )

						If xAux1 > 0
							xValue := aColsFil[xAux1][2]
						Else
							xValue := ""
						Endif
					Case cNmCampo == "nr-cidade-ent"
						If Valtype(xAux) == "N"
							IIf( Alltrim(Str(xAux)) == "0", "", Alltrim(Str(xAux)))
						Else
							xValue := Alltrim(xAux)
						Endif
					Case cNmCampo == "cgc-rem"
						//nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( xAux ) } )
						//IIf(nNovoPos > 0 ,	xValue := aEmitentetr[nNovoPos][2] , xValue := "")

						xValue := verifEmit(Alltrim( xAux ))
					Case cNmCampo == "nr-nf"
						xValue := Alltrim(Str(xAux))
					Case cNmCampo == "cod-tipo-nf"
					//Coloca o tipo da nota de acordo com o que foi informado no array aColsTpNf
						nNovoPos := aScan( aColsTpNf, {|x| x[1] == Alltrim(Str( xAux )) } )
						IIf(nNovoPos > 0 ,	xValue := aColsTpNf[nNovoPos][3] , xValue := "")
					Case cNmCampo == "cod-repres"
						xValue := Alltrim(Str(xAux))
					Case cNmCampo == "dt-cancelamento"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "dt-criacao"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "dt-emissao"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "dt-prev-entrega"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "dt-prev-saida"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "dt-saida"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "dt-ult-alt"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "hr-cancelamento"
						xValue := xAux
					Case cNmCampo == "hr-criacao"
						xValue := xAux
					Case cNmCampo == "hr-saida"
						xValue := xAux
					Case cNmCampo == "hr-ult-alt"
						xValue := xAux
					Case cNmCampo == "hr-prev-saida"
						xValue := xAux
					Case cNmCampo == "id-comercializacao"
						//TMS 4.01
						//1 Indústria/Comércio
						//2 Uso/Consumo

						//FE
						//1 Industrializacao/Venda
						//2=Uso/Consumo

						IIf(xAux == 1 , xValue := "1" , xValue := "2")
					Case cNmCampo == "id-origem"
						//TMS 4.01
						//1 No Depósito
						//2 Por Coleta
						//3 EDI
						//4 Importação
						//5 Sistema

						//FE
						//1 Usuario 5
						//2 ERP     4
						//3 Outros


						xValue := "3"
					Case cNmCampo == "id-situacao-emb"
						//TMS
						//1 Digitada
						//2 Liberada
						//3 Embarcada
						//4 Entregue
						//5 Cancelada
						//6 Anulada
						//7 Bloqueada

						//FE
						//1=Digitado;
						//2=Bloqueado;
						//3=Autorizado;
						//4=Embarcado;
						//5=Entregado;
						//6=Retornado;
						//7=Anulado;
						//8=Sinistrado

						Do Case
							Case xAux == 1
								xValue := "1"
							Case xAux == 2
								xValue := "3"
							Case xAux == 3
								xValue := "4"
							Case xAux == 4
								xValue := "5"
							Case xAux == 5
								xValue := "7"
							Case xAux == 6
								xValue := "7"
							Case xAux == 7
								xValue := "2"
						EndCase
					Case cNmCampo == "id-tipo-frete"
						//TMS 4.01
						//1 CIF
						//2 CIF com Redespacho
						//3 FOB
						//4 FOB com Redespacho

						//FE
						//1 CIF
						//2 CIF Redesp.
						//3 FOB
						//4 FOB Redesp.
						//5 Consignado
						//6 Consig. Redesp.

						Do Case
							Case xAux == 1
								xValue := "1"
							Case xAux == 2
								xValue := "2"
							Case xAux == 3
								xValue := "3"
							Case xAux == 4
								xValue := "4"
						EndCase
					Case cNmCampo == "log-edi"
						IIf(xAux == "1", xValue := "1", xValue := "2")
					Case cNmCampo == "log-2"
						IIf(xAux == "1", xValue := "1", xValue := "2")
					Case cNmCampo == "nm-usuario"
						xValue := xAux
					Case cNmCampo == "nm-usuario-alt"
						xValue := xAux
					Case cNmCampo == "nr-bordero"
						xValue := Alltrim(Str(xAux))
					Case cNmCampo == "nr-nf-orig"
						xValue := Alltrim(Str(xAux))
					Case cNmCampo == "nr-regiao"
						xValue := Alltrim(Str(xAux))
					Case cNmCampo == "qt-volumes"
						xValue := xAux
					Case cNmCampo == "cgc-dest"
						//nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( xAux ) } )

						//IIf(nNovoPos > 0 ,	xValue := aEmitentetr[nNovoPos][2] , xValue := "")
						xValue := verifEmit(Alltrim( xAux ))
					Case cNmCampo == "cgc-transportador"
						//nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( xAux ) } )

						//IIf(nNovoPos > 0 ,	xValue := aEmitentetr[nNovoPos][2] , xValue := "")
						xValue := verifEmit(Alltrim( xAux ))
					Case cNmCampo == "dt-prev-entrega"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "hr-prev-entrega"
						xValue := xAux
					Case cNmCampo == "dt-entrega"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "hr-entrega"
						xValue := xAux
					Case cNmCampo == "cd-redes"
						nNovoPos := aScan( aRedespacho , {|x| x[1] == Alltrim(Str( xAux )) } )

						IIf(nNovoPos > 0 ,	xAux := aRedespacho[nNovoPos][2] , xAux := "")

						xValue := verifEmit(Alltrim( xAux ))

						//nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( xAux ) } )

						//IIf(nNovoPos > 0 ,	xValue := aEmitentetr[nNovoPos][2] , xValue := "")
					Case cNmCampo == "char-1"
						xValue := SubStr(xAux,nCasaIni,nCasaFim)
					Case cNmCampo == "cTrecho3"
						xAux := SubStr(getContent( "redespachante" , "char-1" ),18,5)

						nNovoPos := aScan( aRedespacho , {|x| x[1] == Alltrim( xAux ) } )

						IIf(nNovoPos > 0 ,	xAux := aRedespacho[nNovoPos][2] , xAux := "")

						xValue := verifEmit(Alltrim( xAux ))

						//nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( xAux ) } )

						//IIf(nNovoPos > 0 ,	xValue := aEmitentetr[nNovoPos][2] , xValue := "")
					Case cNmCampo == "cTrecho4"
						xAux := SubStr(getContent( "redespachante" , "char-1" ),48,5)

						nNovoPos := aScan( aRedespacho , {|x| x[1] == Alltrim( xAux ) } )

						IIf(nNovoPos > 0 ,	xAux := aRedespacho[nNovoPos][2] , xAux := "")

						xValue := verifEmit(Alltrim( xAux ))
						//nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( xAux ) } )

						//IIf(nNovoPos > 0 ,	xValue := aEmitentetr[nNovoPos][2] , xValue := "")
					Case cNmCampo == "char-2"
						xValue := SubStr(xAux,nCasaIni,nCasaFim)
					Case cNmCampo == "cTrecho5"
						xAux := SubStr(getContent( "redespachante" , "char-2" ),1,5)

						nNovoPos := aScan( aRedespacho , {|x| x[1] == Alltrim( xAux ) } )

						IIf(nNovoPos > 0 ,	xAux := aRedespacho[nNovoPos][2] , xAux := "")

						xValue := verifEmit(Alltrim( xAux ))

						//nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( xAux ) } )

						//IIf(nNovoPos > 0 ,	xValue := aEmitentetr[nNovoPos][2] , xValue := "")
					Case cNmCampo == "cTrecho6"
						xAux := SubStr(getContent( "redespachante" , "char-2" ),31,5)

						nNovoPos := aScan( aRedespacho , {|x| x[1] == Alltrim( xAux ) } )

						IIf(nNovoPos > 0 ,	xAux := aRedespacho[nNovoPos][2] , xAux := "")

						xValue := verifEmit(Alltrim( xAux ))

						//nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( xAux ) } )

						//IIf(nNovoPos > 0 ,	xValue := aEmitentetr[nNovoPos][2] , xValue := "")
					Case cNmCampo == "Nrrom"
						xAux1 := aScan(aRomanDoc , {|x| x[3] == Alltrim(Upper(GW1->GW1_SERDC)) .And. x[4] == Alltrim(GW1->GW1_NRDC ) })
						xAux2 := aScan(aRomanDoc , {|x| x[4] == Alltrim(GW1->GW1_NRDC ) })

						nPos := aScan( aCampos, {|x| x[1] == "cod-estabel"} )
						if nPos > 0
							xAux3 := (cAlias)->&( aCampos[nPos,2] )
						Else
							xAux3 := ""
						Endif

						For nI := 1 to Len(aRomanDoc)
							If Upper(aRomanDoc[nI][3]) + aRomanDoc[nI][4] + Upper(aRomanDoc[nI][5]) == Alltrim(Upper(GW1->GW1_SERDC)) + Alltrim(GW1->GW1_NRDC) + Alltrim(Upper(xAux3))
								xValue := StrZero(Val(aRomanDoc[nI][6]),8)
								Exit
							Endif
						Next nI
					Case cNmCampo == "nr-cid-calc-ate"
						xValue := Alltrim(Str(xAux))
					Case cNmCampo == "nr-cidade-redes"
						If Valtype(xAux) == "N"
							xValue := Alltrim(Str(xAux))
						Else
							xValue := Alltrim(xAux)
						Endif
						/*nPos := aScan( aCidade , {|x|x[1] == Alltrim(xAux) })
						If nPos > 0
							xValue := aCidade[nPos][2]
						Endif*/
					Case cNmCampo == "nr-cidade-dest"
						If Valtype(xAux) == "N"
							xValue := Alltrim(Str(xAux))
						Else
							xValue := Alltrim(xAux)
						Endif
						/*nPos := aScan( aCidade , {|x|x[1] == Alltrim(xAux) })
						If nPos > 0
							xValue := aCidade[nPos][2]
						Endif*/
					Otherwise
						xValue := xAux
				EndCase
			Case cNmTabela == "romaneio"
				Do Case
					Case cNmCampo == "cod-estabel"
						xAux1 := aScan( aColsFil , { |x| x[1] == Alltrim( Upper(xAux) ) } )
						If xAux1 > 0
							xValue := aColsFil[xAux1][2]
						Endif
					Case cNmCampo == "cd-motorista"
						xValue := IIf( Alltrim(Str(xAux)) == "0", "", Alltrim(Str(xAux)))
					//O campo existe no TMS mas não há nenhuma informação nele.
					/*Case cNmCampo == "cd-motorista-2"
						xValue := IIf( Alltrim(Str(xAux)) == "0", "", Alltrim(Str(xAux)))*/
					Case cNmCampo == "cd-produto-trc"
						xValue := IIf( xAux > 4 , Alltrim(SubStr(Str(xAux),1,4)) ,  IIf( Alltrim(Str(xAux)) == "0", "", Alltrim(Str(xAux))) )
					Case cNmCampo == "cd-tipo-veiculo"
						xValue := xAux
					Case cNmCampo == "cd-tp-operacao"
						xValue := Alltrim(Str(xAux))
					Case cNmCampo == "cod-transp"
						xValue := IIf( Alltrim(Str(xAux)) == "0", "", Alltrim(Str(xAux)))
						/*If xAux == 0
							xAux1 := getContent( "romaneio" , "ds-placa-1" )
							xAux1 := aScan( aVeiculo , { |x| x[1] == Alltrim(xAux1) } )

							If xAux1 > 0
								xAux2 := aScan( aProprie , { |x| x[1] == aVeiculo[xAux1][2] } )
								If xAux2 > 0
									nNovoPos := aScan( aEmitentetr, {|x| x[1] == aProprie[xAux2][2] } )

									IIf(nNovoPos > 0 ,	xValue := aEmitentetr[nNovoPos][2] , xValue := "")
								Else
									xValue := Alltrim(Str(xAux))
								Endif
							Else
								xValue := Alltrim(Str(xAux))
							Endif
						Else
							xValue := Alltrim(Str(xAux))
						Endif*/
					Case cNmCampo == "ds-observacao"
						xValue := xAux
					Case cNmCampo == "ds-placa-1"
						xValue := xAux
					Case cNmCampo == "ds-placa-2"
						xValue := xAux
					Case cNmCampo == "ds-placa-3"
						xValue := xAux
					Case cNmCampo == "ds-placa-emb"
						xValue := xAux
					Case cNmCampo == "ds-motorista-emb"
						xValue := xAux
					Case cNmCampo == "dt-criacao"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "dt-saida"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "hr-criacao"
						xValue := xAux
					Case cNmCampo == "hr-saida"
						xValue := xAux
					Case cNmCampo == "id-calculado"
						IIf(xAux == "1", xValue := "1", xValue := "2")
					Case cNmCampo == "id-origem"
						//TMS 4.01
						//1 Manual
						//2 Externa

						//FE
						//1 Usuario
						//2 ERP
						//3 Outros
						IIf(xAux == 1, xValue := "1", xValue := "2")
					Case cNmCampo == "id-situacao-emb"
						//TMS 4.01
						//1 Digitado
						//2 Impresso
						//3 Liberado
						//4 Encerrado
						//5 Cancelado

						//FE
						//1 Digitado
						//2 Impresso
						//3 Liberado
						//4 Encerrado

						Do Case
							Case xAux == 1
								xValue := "1"
							Case xAux == 2
								xValue := "2"
							Case xAux == 3
								xValue := "3"
							Case xAux == 4
								xValue := "4"
						EndCase

					Case cNmCampo == "nm-usuario-criacao"
						xValue := xAux
					Case cNmCampo == "nr-km-chegada"
						xValue := xAux
					Case cNmCampo == "val-prioridade"
						xValue := xAux
					Case cNmCampo == "log-1"
						IIf(xAux == "1", xValue := "1", xValue := "2")
					OtherWise
						xValue := xAux
				EndCase
			Case cNmTabela == "romaneio-ajuste"
				Do Case
					Case cNmCampo == "cod-estabel"
						xAux1 := aScan( aColsFil , { |x| x[1] == Alltrim( Upper(xAux) ) } )

						If xAux1 > 0
							xValue := aColsFil[xAux1][2]
						Endif
					Case cNmCampo == "char-1"
						//xValue := StrZero(Val(SubStr(xAux,nCasaIni,nCasaFim)),8)
						xAux1 := StrToKarr(xAux,';')
						xValue := Iif( Len(xAux1) > 2, StrZero(Val(xAux1[3]),8), StrZero(Val(xAux1[2]),8) )
					Case cNmCampo == "dt-ajuste"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "hr-ajuste"
						xValue := SubStr(xAux,1,5)
					Case cNmCampo == "nr-romaneio"
						xValue := StrZero(xAux,8)
					Case cNmCampo == "user-ajuste"
						xValue := xAux
					Case cNmCampo == "val-frete"
						xValue := xAux
					Case cNmCampo == "val-ajuste"
						xValue := xAux
					Case cNmCampo == "des-motivo-ajuste"
						xValue := xAux
					Case cNmCampo == "des-motivo-reprov"
						xValue := xAux
					Case cNmCampo == "id-situacao"
						//TMS 4.01
						//1 Solicitado
						//2 Aprovado
						//3 Reprovado

						//FE
						//1 Solicitado
						//2 Aprovado
						//3 Reprovado

						Do Case
							Case xAux == 1
								xValue := "1"
							Case xAux == 2
								xValue := "2"
							Case xAux == 3
								xValue := "3"
						EndCase
					Case cNmCampo == "dt-aprov-reprov"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "hr-aprov-reprov"
						xValue := SubStr(xAux,1,5)
					Case cNmCampo == "user-aprov-reprov"
						xValue := xAux
					OtherWise
						xValue := xAux
				EndCase
			Case cNmTabela == "pre-con"
				Do Case
					Case cNmCampo == "cod-estabel"
						If nCasaIni == 1
							xValue := xAux
						Else
							xAux1 := aScan( aColsFil , { |x| x[1] == Alltrim( Upper(xAux) ) } )

							If xAux1 > 0
								xValue := aColsFil[xAux1][2]
							Endif
						EndIf
					Case cNmCampo == "nr-calculo"
						xValue := xAux
					Case cNmCampo == "nr-embarque"
						xValue := StrZero(xAux,8)
					Case cNmCampo == "cgc-dest"
						//nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( xAux ) } )

						//IIf(nNovoPos > 0 ,	xValue := aEmitentetr[nNovoPos][2] , xValue := "")
						xValue := verifEmit(Alltrim( xAux ))
					Case cNmCampo == "cgc-pagador"
						//nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( xAux ) } )

						//IIf(nNovoPos > 0 ,	xValue := aEmitentetr[nNovoPos][2] , xValue := "")
						xValue := verifEmit(Alltrim( xAux ))
					Case cNmCampo == "cgc-rem"
					   //	nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( xAux ) } )

						//IIf(nNovoPos > 0 ,	xValue := aEmitentetr[nNovoPos][2] , xValue := "")
						xValue := verifEmit(Alltrim( xAux ))
					Case cNmCampo == "char-1"
						xValue := Val(StrTran(SubStr(xAux,nCasaIni,nCasaFim), ",", "."))
					Case cNmCampo == "dec-1"
						xValue := xAux
					Case cNmCampo == "ds-bairro-ent"
						xValue := xAux
					Case cNmCampo == "ds-ender-ent"
						xValue := xAux
					/*Case cNmCampo == "ds-observacoes"
						xValue := xAux*/
					Case cNmCampo == "dt-criacao"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "dt-prev-entrega"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "hr-criacao"
						xValue := SubStr(xAux,1,5)
					Case cNmCampo == "hr-prev-entrega"
						xValue := SubStr(xAux,1,5)
					Case cNmCampo == "id-origem"
						//TMS 4.01
						//1 Nota Fiscal
						//2 Sistema
						//3 Manual
						//4 Externo

						//FE
						//1 Calculado
						//2 Informado

						If Alltrim(Str(xAux)) $ "124"
							xValue := "1"
						Else
							xValue := "2"
						Endif

					Case cNmCampo == "id-tipo"
						//TMS 4.01
						//1 Normal
						//2 Complementar Valor
						//3 Complementar ICMS
						//4 Reentrega
						//5 Devolução
						//6 Redespacho
						//7 Anulação
						//8 Diária
						//9 Provisão

						//FE
						//1 Normal
						//2 Compl Valor
						//3 Compl Imposto
						//4 Reentrega
						//5 Devolucao
						//6 Redespacho
						//7 Servico
						//8 Provisao

						Do Case
							Case xAux == 1
								xValue := "1"
							Case xAux == 2
								xValue := "2"
							Case xAux == 3
								xValue := "3"
							Case xAux == 4
								xValue := "4"
							Case xAux == 5
								xValue := "5"
							Case xAux == 6
								xValue := "6"
							Case xAux == 7
								xValue := "5"
							Case xAux == 8
								xValue := "7"
							Case xAux == 9
								xValue := "8"
							OtherWise
						EndCase
					Case cNmCampo == "id-tipo-frete"
						//TMS 4.01
						//1 CIF
						//2 CIF com Redespacho
						//3 FOB
						//4 FOB com Redespacho

						//FE
						//1 CIF
						//2 CIF Redesp.
						//3 FOB
						//4 FOB Redesp.
						//5 Consignado
						//6 Consig. Redesp.

						Do Case
							Case xAux == 1
								xValue := "1"
							Case xAux == 2
								xValue := "2"
							Case xAux == 3
								xValue := "3"
							Case xAux == 4
								xValue := "4"
						EndCase
					Case cNmCampo == "id-tp-docto"
						//TMS 4.01
						//1 Conhecimento
						//2 Nota Fiscal de Serviço

						//1 CTRC
						//2 NFS
						//3 Contrato

						If xAux == 1
							xValue := "1"
						Else
							xValue := "2"
						Endif
					Case cNmCampo == "id-tributacao"
						//TMS 4.01
						//1 Tributado
						//2 Não Tributado
						//3 Substituição Tributária
						//4 Diferido
						//5 Isento
						//6 Outros

						//FE
						//1 Tributado
						//2 Isento/Não-tributado
						//3 Subs Tributária
						//4 Diferido
						//5 Reduzido
						//6 Outros
						//7 Presumido

						Do Case
							Case xAux == 1
								xValue := "1"
							Case xAux == 2
								xValue := "2"
							Case xAux == 3
								xValue := "3"
							Case xAux == 4
								xValue := "4"
							Case xAux == 5
								xValue := "2"
							Case xAux == 6
								xValue := "6"
						EndCase
					Case cNmCampo == "log-2"
						IIf(xAux == "1", xValue := "1", xValue := "2")
					Case cNmCampo == "nm-usuario"
						xValue := xAux
					Case cNmCampo == "nr-bordero"
						xValue := Alltrim(Str(xAux))
					Case cNmCampo == "nr-cidade-calculo"
						xValue := IIf( Alltrim(Str(xAux)) == "0", "", Alltrim(Str(xAux)))
					Case cNmCampo == "nr-cidade-coleta"
						xValue := IIf( Alltrim(Str(xAux)) == "0", "", Alltrim(Str(xAux)))
					Case cNmCampo == "nr-cidade-ent"
						xValue := IIf( Alltrim(Str(xAux)) == "0", "", Alltrim(Str(xAux)))
					Case cNmCampo == "pc-icms"
		   				xValue := xAux
					Case cNmCampo == "pc-red-icms"
						xValue := xAux
					Case cNmCampo == "vl-ajuste"
						xValue := xAux
					Case cNmCampo == "vl-cofins"
						xValue := xAux
					Case cNmCampo == "vl-icms"
						xValue := xAux
					Case cNmCampo == "vl-iss"
						xValue := xAux
					Case cNmCampo == "vl-pis"
						xValue := xAux
					Case cNmCampo == "cd-serie"
						xValue := xAux
					Case cNmCampo == "vl-suframa"
						xValue := xAux
					Case cNmCampo == "vl-itr"
						xValue := xAux
					Case cNmCampo == "vl-despacho"
						xValue := xAux
					Case cNmCampo == "vl-tx-conhecimento"
						xValue := xAux
					Case cNmCampo == "vl-tx-coleta"
						xValue := xAux
					Case cNmCampo == "vl-ademe"
						xValue := xAux
					Case cNmCampo == "vl-pedagio"
						xValue := xAux
					Case cNmCampo == "vl-tx-entrega"
						xValue := xAux
					Case cNmCampo == "vl-outros-comb"
						xValue := xAux
					Case cNmCampo == "vl-frete-unid-comb"
						xValue := xAux
					Case cNmCampo == "vl-outros"
						xValue := xAux
					EndCase
			Case cNmTabela == "docto-frete"
				Do Case
					Case cNmCampo == "cod-estabel"
						xAux1 := aScan( aColsFil , { |x| x[1] == Alltrim( Upper(xAux) ) } )

						If xAux1 > 0
							xValue := aColsFil[xAux1][2]
						Endif
					Case cNmCampo == "cnpj-emit"
						//nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( xAux ) } )

						//IIf(nNovoPos > 0 ,	xValue := aEmitentetr[nNovoPos][2] , xValue := "")

						xValue := verifEmit(Alltrim( xAux ))
					Case cNmCampo == "id-tp-docto"
						xValue := xAux
					Case cNmCampo == "serie"
						xValue := xAux
					Case cNmCampo == "nr-documento"
						xValue := xAux
					Case cNmCampo == "dt-emissao-docto"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "aliquota-icms"
						xValue := xAux
					Case cNmCampo == "aliquota-iss"
						xValue := xAux
					Case cNmCampo == "cd-nat-oper"
						xValue := xAux
					Case cNmCampo == "cnpj-cons"
					   //	nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( xAux ) } )

					   //	IIf(nNovoPos > 0 ,	xValue := aEmitentetr[nNovoPos][2] , xValue := "")
						xValue := verifEmit(Alltrim( xAux ))
					Case cNmCampo == "cnpj-dest"
					   //	nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( xAux ) } )

					//	IIf(nNovoPos > 0 ,	xValue := aEmitentetr[nNovoPos][2] , xValue := "")
						xValue := verifEmit(Alltrim( xAux ))
					Case cNmCampo == "cnpj-rem"
					  //	nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( xAux ) } )

						//IIf(nNovoPos > 0 ,	xValue := aEmitentetr[nNovoPos][2] , xValue := "")
						xValue := verifEmit(Alltrim( xAux ))
					Case cNmCampo == "ds-bloqueio"
						xValue := xAux
					Case cNmCampo == "ds-liberacao"
						xValue := xAux
					Case cNmCampo == "ds-observacao"
						xValue := xAux
					Case cNmCampo == "dt-bloqueio"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "dt-criacao"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "dt-integr-of"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "dt-liberacao"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "id-integr-of"
						IIf(xAux == 1, xValue := "4", xValue := "1")
					Case cNmCampo == "id-pedagio-frete"
						IIf(xAux == 1, xValue := "1", xValue := "2")
					Case cNmCampo == "id-pedagio-icms"
						IIf(xAux == 1, xValue := "1", xValue := "2")
					Case cNmCampo == "id-situacao-docto"
						//TMS 4.01
						//1 Recebido
						//2 Bloqueado
						//3 Aprov Sistema
						//4 Aprov Usuário

						//FE
						//1 Recebido
						//2 Bloqueado
						//3 Aprov.Sistema
						//4 Aprov.Usuario

						Do Case
							Case xAux == 1
								xValue := "1"
							Case xAux == 2
								xValue := "2"
							Case xAux == 3
								xValue := "3"
							Case xAux == 4
								xValue := "4"
						EndCase
					Case cNmCampo == "id-tipo"
						//TMS 4.01
						//1 Normal
						//2 Complementar Valor
						//3 Complementar ICMS
						//4 Reentrega
						//5 Devolução
						//6 Redespacho
						//7 Anulação
						//8 Diária

						//FE
						//1 Normal
						//2 Complementar Valor
						//3 Complementar Imposto
						//4 Reentrega
						//5 Devolucao
						//6 Redespacho
						//7 Servico

						Do Case
							Case xAux == 1
								xValue := "1"
							Case xAux == 2
								xValue := "2"
							Case xAux == 3
								xValue := "3"
							Case xAux == 4
								xValue := "4"
							Case xAux == 5
								xValue := "5"
							Case xAux == 6
								xValue := "6"
							Case xAux == 7
								xValue := "5"
							Case xAux == 8
								xValue := "7"
							OtherWise
								xValue := "1"
						EndCase
					Case cNmCampo == "id-trib-icms"
						//TMS 4.01
						//1 Tributado
						//2 Não Tributado
						//3 Substituição Tributária
						//4 Diferido
						//5 Isento
						//6 Outros

						//FE
						//1=Tributado
						//2=Isento/Não-tributado
						//3=Subs Tributária
						//4=Diferido
						//5=Reduzido
						//6=Outros
						//7=Presumido

						Do Case
							Case xAux == 1
								xValue := "1"
							Case xAux == 2
								xValue := "2"
							Case xAux == 3
								xValue := "3"
							Case xAux == 4
								xValue := "4"
							Case xAux == 5
								xValue := "2"
							Case xAux == 6
								xValue := "6"
						EndCase
					Case cNmCampo == "id-trib-iss"
						//TMS 4.01
						//1 Tributado
						//2 Não Tributado
						//3 Substituição Tributária
						//4 Diferido
						//5 Isento
						//6 Outros

						//FE
						//1=Tributado
						//2=Isento/Não-tributado
						//3=Subs Tributária
						//4=Diferido
						//5=Reduzido
						//6=Outros
						//7=Presumido

						Do Case
							Case xAux == 1
								xValue := "1"
							Case xAux == 2
								xValue := "2"
							Case xAux == 3
								xValue := "3"
							Case xAux == 4
								xValue := "4"
							Case xAux == 5
								xValue := "2"
							Case xAux == 6
								xValue := "6"
						EndCase
					Case cNmCampo == "nm-usuario-bloqueio"
						xValue := xAux
					Case cNmCampo == "nm-usuario-criacao"
						xValue := xAux
					Case cNmCampo == "nm-usuario-liberacao"
						xValue := xAux
					Case cNmCampo == "peso-total-cubado-nf"
						xValue := xAux
					Case cNmCampo == "peso-total-real-nf"
						xValue := xAux
					Case cNmCampo == "qt-m3-total-nf"
						xValue := xAux
					Case cNmCampo == "qt-nf-transp"
						xValue := xAux
					Case cNmCampo == "qt-total-nf"
						xValue := xAux
					Case cNmCampo == "vl-base-calc-icms"
						xValue := xAux
					Case cNmCampo == "vl-base-calc-iss"
						xValue := xAux
					Case cNmCampo == "vl-conhecimento"
						xValue := xAux
					Case cNmCampo == "vl-frete-unidade"
						xValue := xAux
					Case cNmCampo == "vl-frete-valor"
						xValue := xAux
					Case cNmCampo == "vl-icms"
						xValue := xAux
					Case cNmCampo == "vl-iss"
						xValue := xAux
					Case cNmCampo == "vl-pedagio"
						xValue := xAux
					Case cNmCampo == "vl-taxas-frete"
						xValue := xAux
					Case cNmCampo == "vl-total-nf"
						xValue := xAux
					Case cNmCampo == "char-1"
						xValue := SubStr(xAux,nCasaIni,nCasaFim)
					Case cNmCampo == "char-2"
						If nCasaIni < 123
							IIf(Empty(SubStr(xAux,nCasaIni,nCasaFim)) , xValue := "0" , xValue := (SubStr(xAux,nCasaIni,nCasaFim)))
						Else
							xValue := SubStr(xAux,nCasaIni,nCasaFim)
						Endif
					Case cNmCampo == "log-1"
						IIf(xAux == "1", xValue := "4", xValue := "1")
					Case cNmCampo == "int-1"
						IIf(xAux == 1 , xValue := "1", xValue := "2")
					Case cNmCampo == "dec-1"
						xValue := xAux
					Case cNmCampo == "dec-2"
						xValue := xAux
					Case cNmCampo == "GW3_ACINT"
						xAux1 := getContent( "docto-frete" , "id-integr-of" )
						xAux2 := getContent( "docto-frete" , "log-1"        )

						If xAux1 == "1"
		   					xValue := "2"
						ElseIf xAux2 == "1"
		   					xValue := "1"
						Endif

					OtherWise
						xValue := xAux
				EndCase
			Case cNmTabela == "fatura-frete"
				Do Case
					Case cNmCampo == "cod-estabel"
						xAux1 := aScan( aColsFil , { |x| x[1] == Alltrim( Upper(xAux) ) } )

						If xAux1 > 0
							xValue := aColsFil[xAux1][2]
						Endif
					Case cNmCampo == "cgc-transp"
						//nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( xAux ) } )

						//IIf(nNovoPos > 0 ,	xValue := aEmitentetr[nNovoPos][2] , xValue := "")

						xValue := verifEmit(Alltrim( xAux ))

					Case cNmCampo == "hr-aprov"
						xValue := Transform(xAux, X3Picture("GW6_HRAPR"))

					Case cNmCampo == "serie"
						xValue := xAux
					Case cNmCampo == "nr-fatura"
						xValue := xAux
					Case cNmCampo == "dt-emissao"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "dt-aprov"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "dt-criacao"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "dt-integr-ap"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "dt-vencto"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "idi-origem"
						//TMS 4.01
						//1 EDI
						//2 Manual

						//FE
						//1 Importacao
						//2 Manual

						If xAux == 1
							xValue := "1"
						Else
							xValue := "2"
						Endif
					Case cNmCampo == "observacao"
						xValue := xAux
					Case cNmCampo == "user-integr-ap"
						xValue := xAux
					Case cNmCampo == "usuario-aprov"
						xValue := xAux
					Case cNmCampo == "vl-desconto"
						xValue := xAux
					Case cNmCampo == "vl-fatura"
						xValue := xAux
					Case cNmCampo == "vl-icms"
						xValue := xAux
					Case cNmCampo == "vl-juro-dia"
						xValue := xAux
					Case cNmCampo == "int-1"
						xValue := Alltrim(Str(xAux))
					Case cNmCampo == "dec-1"
						xValue := xAux
					Case cNmCampo == "data-1"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "char-1"
						xValue := SubStr(xAux,nCasaIni,nCasaFim)
					OtherWise
						xValue := xAux
				EndCase
			Case cNmTabela == "pre-fatura"
				Do Case
					Case cNmCampo == "cod-estabel"
						xAux1 := aScan( aColsFil , { |x| x[1] == Alltrim( Upper(xAux) ) } )

						If xAux1 > 0
							xValue := aColsFil[xAux1][2]
						Endif
					Case cNmCampo == "nr-pre-fatura"
						xValue := StrZero(xAux,8)
					Case cNmCampo == "cgc-transp"
					  //	nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( xAux ) } )

						//IIf(nNovoPos > 0 ,	xValue := aEmitentetr[nNovoPos][2] , xValue := "")
						xValue := verifEmit(Alltrim( xAux ))
					Case cNmCampo == "dat-aprovacao"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "dat-envio"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "des-motivo"
						xValue := xAux
					Case cNmCampo == "dt-cancel"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "dt-criacao"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "dt-vencto"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "hr-aprovacao"
						xValue := xAux
					Case cNmCampo == "hr-cancel"
						xValue := xAux
					Case cNmCampo == "hr-criacao"
						xValue := xAux
					Case cNmCampo == "hr-envio"
						xValue := xAux
					Case cNmCampo == "idi-situacao"
						//TMS 4.01
						//1 Criada
						//2 Enviada
						//3 Aprovada
						//4 Cancelada

						//FE
						//1 Pendente
						//2 Enviada
						//3 Confirmada
						//4 Cancelada

						Do Case
							Case xAux == 1
								xValue := "1"
							Case xAux == 2
								xValue := "2"
							Case xAux == 3
								xValue := "3"
							Case xAux == 4
								xValue := "4"
						EndCase
					Case cNmCampo == "user-aprovacao"
						xValue := xAux
					Case cNmCampo == "user-cancel"
						xValue := xAux
					Case cNmCampo == "user-criacao"
						xValue := xAux
					Case cNmCampo == "user-envio"
						xValue := xAux
					Case cNmCampo == "cgc-transp"
						nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( xAux ) } )

						IIf(nNovoPos > 0 ,	xValue := aEmitentetr[nNovoPos][2] , xValue := "")
					OtherWise
						xValue := xAux
				EndCase
			Case cNmTabela == "rateio-nf-contabil"
				Do Case
					Case cNmCampo == "cod-estabel"
						xAux1 := aScan( aColsFil , { |x| x[1] == Alltrim( Upper(xAux) ) } )

						If xAux1 > 0
							xValue := aColsFil[xAux1][2]
						Endif
					Case cNmCampo == "cd-serie"
						xValue := xAux

					Case cNmCampo == "id-tp-docto"
						//TMS 4.01
						//1 Pré-cálculo
						//2 Conhecimento
						//3 Movto Contrato
						//4 Contrato
						//5 Nota Fiscal de Serviço

						//FE
						//1 Calculo Frete
						//2 CTRC/NFS
						//3 Contrato Autonomo

						Do Case
							Case xAux == 1
								xValue := "1"
							Case xAux == 2
								xValue := "2"
							Case xAux == 3
								xValue := "1"
							Case xAux == 4
								xValue := "3"
							Case xAux == 5
								xValue := "2"
						EndCAse
					Case cNmCampo == "val-icms"
						xValue := xAux
					Case cNmCampo == "cnpj-transportador"
					   //	nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( xAux ) } )

						//IIf(nNovoPos > 0 ,	xValue := aEmitentetr[nNovoPos][2] , xValue := "")
						xValue := verifEmit(Alltrim( xAux ))
					Case cNmCampo == "nr-docto"
						xValue := xAux
					Case cNmCampo == "data-1"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "cgc-rem"
						//nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( xAux ) } )

						//IIf(nNovoPos > 0 ,	xValue := aEmitentetr[nNovoPos][2] , xValue := "")
						xValue := verifEmit(Alltrim( xAux ))
					Case cNmCampo == "cd-serie-nf"
						xValue := xAux
					Case cNmCampo == "nr-nf"
						xValue := xAux
					Case cNmCampo == "cCdTpDc"

						nNovoPos := aScan( aEmitentetr, {|x| x[2] == Alltrim( cEmisDc ) } )

						IIf(nNovoPos > 0 ,	xAux1 := aEmitentetr[nNovoPos][1] , xAux1 := "")

					    If !Empty(xAux1)
							xAux := aScan(aNfTr, {|x| x[1] == Alltrim(cSerDc) .And. x[2] == Alltrim(Str(cNrDc)) .And. x[3] == xAux1} )
						    If xAux > 0
								xValue := aNfTr[xAux][4]
						    Endif
						Endif
					Case cNmCampo == "cod-grp-1"
						Iif(!Empty(xAux) , xValue := PadR(xAux,20) , xValue := PadR("*",20)  )
					Case cNmCampo == "cod-grp-2"
						Iif(!Empty(xAux) , xValue := PadR(xAux,20) , xValue := PadR("*",20)  )
					Case cNmCampo == "cod-grp-3"
						Iif(!Empty(xAux) , xValue := PadR(xAux,20) , xValue := PadR("*",20)  )
					Case cNmCampo == "cod-grp-4"
						Iif(!Empty(xAux) , xValue := PadR(xAux,20) , xValue := PadR("*",20)  )
					Case cNmCampo == "cod-grp-5"
						Iif(!Empty(xAux) , xValue := PadR(xAux,20) , xValue := PadR("*",20)  )
					Case cNmCampo == "cod-grp-6"
						Iif(!Empty(xAux) , xValue := PadR(xAux,20) , xValue := PadR("*",20)  )
					Case cNmCampo == "cod-grp-7"
						Iif(!Empty(xAux) , xValue := PadR(xAux,20) , xValue := PadR("*",20)  )
					Case cNmCampo == "char-1"
						xValue := Val(SubStr(xAux,nCasaIni,nCasaFim))
					Case cNmCampo == "char-2"
						xValue := SubStr(xAux,nCasaIni,nCasaFim)
					Case cNmCampo == "conta-credito-cofins"
						xValue := xAux
					Case cNmCampo == "conta-credito-icms"
						xValue := xAux
					Case cNmCampo == "conta-credito-pis"
						xValue := xAux
					Case cNmCampo == "conta-desp-inss-empresa"
						xValue := xAux
					Case cNmCampo == "conta-despesa"
						xValue := xAux
					Case cNmCampo == "val-cofins"
						xValue := xAux
					Case cNmCampo == "val-despesa"
						xValue := xAux
					Case cNmCampo == "val-inss-empresa"
						xValue := xAux
					Case cNmCampo == "val-pct-grupo"
						xValue := xAux
					Case cNmCampo == "val-pis"
						xValue := xAux
					Case cNmCampo == "cod-estabel"
						xValue := xAux
				EndCase
			Case cNmTabela == "contrato"
				Do Case
					Case cNmCampo == "cod-estabel"
						xAux1 := aScan( aColsFil , { |x| x[1] == Alltrim( Upper(xAux) ) } )

						If xAux1 > 0
							xValue := aColsFil[xAux1][2]
						Endif
					Case cNmCampo == "nr-contrato"
						xValue := Alltrim(Str(xAux))
					Case cNmCampo == "cd-motorista"
						xValue := Alltrim(Str(xAux))
					Case cNmCampo == "nr-cgc-cpf-prop"
						dbSelectArea("GU3")
						dbSetOrder(11)
						If dbSeek(xFilial("GU3") + xAux )
							xValue := GU3->GU3_CDEMIT
						Else
							xValue := ""
						Endif
					Case cNmCampo == "cd-veiculo-1"
						xValue := Alltrim(Upper(xAux))
					Case cNmCampo == "cd-veiculo-2"
						xValue := Alltrim(Upper(xAux))
					Case cNmCampo == "char-1"
						xValue := SubStr(xAux,nCasaIni,nCasaFim)
					Case cNmCampo == "data-2"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "dec-1"
						xValue := xAux
					Case cNmCampo == "dec-2"
						xValue := xAux
					Case cNmCampo == "ds-local-carga"
						xValue := xAux
					Case cNmCampo == "ds-local-descarga"
						xValue := xAux
					Case cNmCampo == "ds-observacoes"
						xValue := xAux
					Case cNmCampo == "ds-prazo-carga"
						xValue := xAux
					Case cNmCampo == "ds-prazo-descarga"
						xValue := xAux
					Case cNmCampo == "ds-prazo-entrega"
						xValue := xAux
					Case cNmCampo == "ds-testemunha-1"
						xValue := xAux
					Case cNmCampo == "ds-testemunha-2"
						xValue := xAux
					Case cNmCampo == "dt-cancelamento"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "dt-criacao"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "dt-impressao"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "log-2"
						IIf(xAux == "1", xValue := "4", xValue := "1")
					Case cNmCampo == "nm-resp-carga"
						xValue := xAux
					Case cNmCampo == "nm-resp-descarga"
						xValue := xAux
					Case cNmCampo == "nm-usuario"
						xValue := xAux
					Case cNmCampo == "nr-cidade-origem"
						If Valtype(xAux) == "N"
							xValue := Alltrim(Str(xAux))
						Else
							xValue := Alltrim(xAux) //Posicione( "GU7" , 2 , xFilial( "GU7" ) + Alltrim(xAux) , "GU7_NRCID" )
						Endif
					Case cNmCampo == "nr-cidade-termino"
						If Valtype(xAux) == "N"
							xValue := Alltrim(Str(xAux))
						Else
							xValue := Alltrim(xAux) //Posicione( "GU7" , 2 , xFilial( "GU7" ) + Alltrim(xAux) , "GU7_NRCID" )
						Endif
					Case cNmCampo == "nr-dep-ir"
						xValue := xAux
					Case cNmCampo == "nr-entregas"
						xValue := xAux
					Case cNmCampo == "qt-distancia"
						xValue := xAux
					Case cNmCampo == "qt-peso-total"
						xValue := xAux
					Case cNmCampo == "vl-base-ir"
						xValue := xAux
					Case cNmCampo == "vl-desc-dep"
						xValue := xAux
					Case cNmCampo == "vl-descarga"
						xValue := xAux
					Case cNmCampo == "vl-frete"
						xValue := xAux
					Case cNmCampo == "vl-inss-terc"
						xValue := xAux
					Case cNmCampo == "vl-inss-terc-outras-emp"
						xValue := xAux
					Case cNmCampo == "vl-irrf"
						xValue := xAux
					Case cNmCampo == "vl-multa-descarga"
						xValue := xAux
					Case cNmCampo == "vl-multa-entrega"
						xValue := xAux
					Case cNmCampo == "vl-sest-senat"
						xValue := xAux
					Case cNmCampo == "id-atualizou-ap"
						xValue := xAux //IIf(xAux == "1", xValue := "4", xValue := "1")
					Case cNmCampo == "log-1"
						xValue := xAux //IIf(xAux == "1", xValue := "4", xValue := "1")
					Case cNmCampo == "id-baixado"
						xValue := xAux
					Case cNmCampo == "id-cancelado"
						xValue := xAux //IIf(xAux == "1", xValue := "4", xValue := "1")
					Case cNmCampo == "id-impresso"
						xValue := xAux //IIf(xAux == "1", xValue := "4", xValue := "1")
					Case cNmCampo == "GW2_SITCON"
						If getContent( "contrato" , "id-atualizou-ap") == "1"
							xValue := "2"
						ElseIf getContent( "contrato" , "id-impressao") == "1" .Or. getContent( "contrato" , "id-baixado") == "1"
							xValue := "3"
						ElseIf getContent( "contrato" , "id-cancelado") == "1"
							xValue := "4"
						ElseIf Empty(xValue)
							xValue := "1"
						Endif
				EndCase
			Case cNmTabela == "ocorrencia"
				Do Case
					Case cNmCampo == "cod-estabel"
						xAux1 := aScan( aColsFil , { |x| x[1] == Alltrim( Upper(xAux) ) } )
						If xAux1 > 0
							xValue := aColsFil[xAux1][2]
						Endif
					Case cNmCampo == "nr-ocorrencia"
						xValue := StrZero(xAux,8)
					Case cNmCampo == "cd-motivo"
						xValue := cValToChar(xAux)
					Case cNmCampo == "cd-tipo"
						xValue := cValToChar(xAux)
					Case cNmCampo == "ds-ocorrencia"
						xValue := xAux
					Case cNmCampo == "ds-problema"
						xValue := xAux
					Case cNmCampo == "ds-solucao"
						xValue := xAux
					Case cNmCampo == "dt-baixa"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "dt-criacao"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "dt-ocorrencia"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "hr-baixa"
						xValue := xAux
					Case cNmCampo == "hr-criacao"
						xValue := xAux
					Case cNmCampo == "hr-ocorrencia"
						xValue := xAux
					Case cNmCampo == "id-situacao"
						//TMS 4.01
						//1 Pendente
						//2 Aprovada
						//3 Reprovada

						//FE
						//1 Pendente
						//2 Aprovada
						//3 Reprovada

						Do Case
							Case xAux == 1
								xValue := "1"
							Case xAux == 2
								xValue := "2"
							Case xAux == 3
								xValue := "3"
						EndCase
					Case cNmCampo == "nm-conferente"
						xValue := xAux
					Case cNmCampo == "nm-rem"
						xValue := xAux
					Case cNmCampo == "nm-usuario"
						xValue := xAux
					Case cNmCampo == "nm-usuario-baixa"
						xValue := xAux
					Case cNmCampo == "qt-pernoites"
						xValue := xAux
					Case cNmCampo == "nr-docto"
						xValue := Alltrim(Str(xAux))
					Case cNmCampo == "cod-estab-docto"
						xAux1 := aScan( aColsFil , { |x| x[1] == Alltrim( Upper(xAux) ) } )

						If xAux1 > 0
							xValue := aColsFil[xAux1][2]
						Endif
					Case cNmCampo == "cgc-rem"
				   	  //	nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( xAux ) } )

					  //	IIf(nNovoPos > 0 ,	xValue := aEmitentetr[nNovoPos][2] , xValue := "")
						xValue := verifEmit(Alltrim( xAux ))
					Case cNmCampo == "cd-serie"
						xValue := xAux
					Case cNmCampo == "cd-tp-docto"
						xValue := Alltrim(Str(xAux))
				EndCase
			Case cNmTabela == "tab-suframa"
				Do Case
					Case cNmCampo == "cod-tab-suframa"
						xValue := Alltrim(Str(xAux))
					Case cNmCampo == "des-tab-suframa"
						xValue := xAux
					Case cNmCampo == "dat-ini-vigencia"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Case cNmCampo == "dat-fim-vigencia"
						IIf(!Empty(xAux) , xValue := STOD(xAux) , xValue := STOD("  /  /  "))
					Otherwise
						xValue := xAux
				EndCase
			Case cNmTabela == "prod-cliente"
				Do Case
					Case cNmCampo == "cd-produto-cliente"
				 		xValue := xAux
				 	Case cNmCampo == "ds-produto"
				 		xValue := xAux
				 	Case cNmCampo == "cd-produto-trc"
				 		xValue := xAux
					Otherwise
						xValue := xAux
				EndCase
			Otherwise
				xValue := xAux
		EndCase
	EndIf

Return xValue


/*----------------------------------------------------------------------------
Retorna um novo nome de arquivo de log
----------------------------------------------------------------------------*/
Static Function NewLogFile()

Return "ConvTMSxFEM" + "_" + Dtos( Date() ) + "_" + StrTran( Time(), ":", "" ) + ".LOG"


/*----------------------------------------------------------------------------
Grava o texto no arquivo de log
----------------------------------------------------------------------------*/
Static Function AddToLog(cTxtLog)
Local nHandle := 0

	If lGravaLog

		cTxtLog := "[" + cValToChar( DATE() ) + " - " + Time() + "]" + Space(2) + cTxtLog + CRLF

		if !File(cArqLog)  // Arquivo não existe
			// Cria o arquivo de log
			nHandle := FCreate(cArqLog,FC_NORMAL)
			FSeek(nHandle, 0)	// Posiciona no inicio do arquivo de log
		Else	// Arquivo existe
			nHandle := FOpen(cArqLog,FO_READWRITE+FO_EXCLUSIVE)
			FSeek(nHandle, 0, FS_END)	// Posiciona no fim do arquivo de log
		EndIf

		FWrite(nHandle,cTxtLog,len(cTxtLog)) // Grava o conteudo da variavel no arquivo de log

		FClose(nHandle) // Fecha o arquivo de log
	Endif

Return NIL


/*----------------------------------------------------------------------------
Estabelece uma conexão ao banco de dados do TMS 4.01
----------------------------------------------------------------------------*/
Static Function connectDB( cDriver, cDatabase, cServer, lLoad )

	Local oCnx := NIL
	Local cMsg := ""

	// Instancia a Classe

	oCnx := FwDBAccess():New( cDriver + "/" + cDatabase, cServer  )
	oCnx :SetConsoleError( .T. )

	// Conecta na Base
	If !oCnx:OpenConnection()
		cMsg  := STR0084 + AllTrim( Str( oCnx:Handle() ) ) + ' Message: [' + AllTrim( oCnx:ErrorMessage() ) + ']
		//"Falha em conexão com a base - Erro: "
		MsgStop( cMsg )
		Return NIL
	EndIf

Return oCnx

/*----------------------------------------------------------------------------
Retorna os campos da tabela do TMS 4.01
----------------------------------------------------------------------------*/
Static Function getDbFields( cTabela, oCnx )

	Local aArea := GetArea()
	Local aCampos := {}
	Local cMsg := ""
	Local cCol

	// Obtem os campos da tabela
	Local cQuery := "SELECT COL, COLTYPE FROM SYSCOLUMNS, SYSTABLES WHERE SYSCOLUMNS.TBL = SYSTABLES.TBL AND SYSTABLES.TBL = '" + cTabela + "'"
	
	oCnx:NewAlias( cQuery, cAlias )
	If oCnx:HasError()
		cMsg  := STR0086 + AllTrim( Str( oCnx:SqlError() ) ) + ']' + ' Message: [' + AllTrim( oCnx:ErrorMessage() ) + ']
		//"Erro na obtenção dos campos da tabela - Erro: ["
		MsgStop( cMsg )
		Return NIL
	EndIf

	If cTabela == "contrato"
		cTabela := ",contrato"
	Endif

	// Por limitações do Protheus, trata os nomes dos campos, trocando hifen (-) por sublinhado (_)
	dbSelectArea(cAlias)
	dbGoTop()
	While !Eof()
		Do Case
			Case cTabela == "nota-fiscal-embal"
				cCol := SubStr(StrTran(Alltrim((cAlias)->COL), "-" , "_"),1,10)
			Case cTabela == "uf-tr"
				IIf(Len(Alltrim((cAlias)->COL )) > 15 , cCol := SubStr(Alltrim((cAlias)->COL),4,10) , cCol := SubStr(Alltrim((cAlias)->COL),1,10)   )
			Case cTabela $ "negoc-embarcador,fatura-frete-pre-fatura,param-contab-emb"
				IIf(Len(Alltrim((cAlias)->COL )) > 10 , cCol := SubStr(StrTran(Alltrim((cAlias)->COL), "-" , ""),2,10) , cCol := SubStr(Alltrim((cAlias)->COL),1,10)   )
			Case cTabela $ "estabelec-tr,pre-fatura-nf"
				IIf(Len(Alltrim((cAlias)->COL )) > 10 , cCol := SubStr(StrTran(Alltrim((cAlias)->COL), "-" , ""),5,10) , cCol := SubStr(Alltrim((cAlias)->COL),1,10)   )
			Case "prod-rota" $ cTabela
				If "distancia" $ (cAlias)->COL
					IIf(Len(Alltrim((cAlias)->COL )) > 10 , cCol := SubStr(StrTran(Alltrim((cAlias)->COL), "-" , ""),10,10) , cCol := SubStr(StrTran(Alltrim((cAlias)->COL), "-" , ""),1,10)   )
				Elseif "reentrega" $ (cAlias)->COL
					IIf(Len(Alltrim((cAlias)->COL )) > 15 , cCol := SubStr(StrTran(Alltrim((cAlias)->COL), "-" , ""),5,10) , cCol := SubStr(StrTran(Alltrim((cAlias)->COL), "-" , ""),1,10)   )
				Else
					IIf(Len(Alltrim((cAlias)->COL )) > 15 , cCol := SubStr(StrTran(Alltrim((cAlias)->COL), "-" , ""),8,10) , cCol := SubStr(StrTran(Alltrim((cAlias)->COL), "-" , ""),1,10)   )
				Endif
			Case cTabela $ "tf-cliente,tf-cli-prod,tf-valores,tf-prod-veiculo,tf-prod-faixa,tf-valores-veiculo,negoc-embarcador,adic-cliente,romaneio-docto,itens-cliente-tr,docto-frete,docto-frete-nf,fatura-docto-frete,rateio-nf-contabil,movct-tr,contrato,mov-con-terc,tab-suframa,tab-suframa-faixa,prod-cliente"
				If "vl-inss-terc" $ (cAlias)->COL
					cCol := SubStr(StrTran(Alltrim((cAlias)->COL), "-" , ""),3,10)
				ElseIf "id-situacao" $ (cAlias)->COL .Or. "cidade" $ (cAlias)->COL
					cCol := SubStr(StrTran(Alltrim((cAlias)->COL), "-" , ""),5,10)
				ElseIf "tf-cli-prod" $ cTabela .And. "dt-validade" $ (cAlias)->COL
					cCol := SubStr(StrTran(Alltrim((cAlias)->COL), "-" , ""),5,10)
				Else
					cCol := SubStr(StrTran(Alltrim((cAlias)->COL), "-" , ""),1,10)
				Endif
			Case cTabela $ ",contrato"
			    If "vl-inss-terc" $ (cAlias)->COL
					cCol := SubStr(StrTran(Alltrim((cAlias)->COL), "-" , ""),3,10)
				ElseIf "id-situacao" $ (cAlias)->COL
					cCol := SubStr(StrTran(Alltrim((cAlias)->COL), "-" , ""),5,10)
				ElseIf "ds-testemunha" $ (cAlias)->COL
					cCol := SubStr(StrTran(StrTran(Alltrim((cAlias)->COL), "testemunha", "testemu"), "-" , ""),1,10)
				ElseIf "cidade" $ (cAlias)->COL
					cCol := SubStr(StrTran(StrTran(Alltrim((cAlias)->COL),"cidade","cid"), "-" , ""),1,10)
				Else
					cCol := SubStr(StrTran(Alltrim((cAlias)->COL), "-" , ""),1,10)
				Endif

			Case cTabela == "ocorrencia"
				If "vl-inss-terc" $ (cAlias)->COL
					cCol := SubStr(StrTran(Alltrim((cAlias)->COL), "-" , ""),3,10)
				ElseIf "id-situacao" $ (cAlias)->COL .Or. "cidade" $ (cAlias)->COL
					cCol := SubStr(StrTran(Alltrim((cAlias)->COL), "-" , ""),5,10)
				ElseIf "tf-cli-prod" $ cTabela .And. "dt-validade" $ (cAlias)->COL
					cCol := SubStr(StrTran(Alltrim((cAlias)->COL), "-" , ""),5,10)
				ElseIf "nm-usuario" $ (cAlias)->COL
					cCol := SubStr(StrTran(StrTran(Alltrim((cAlias)->COL), "usuario", "user"), "-" , ""),1,10)
				Else
					cCol := SubStr(StrTran(Alltrim((cAlias)->COL), "-" , ""),1,10)
				Endif
			Case cTabela $ "pre-con,pre-con-nf,pre-con-calc,nota-fiscal-tr"
				If "vl-inss-terc" $ (cAlias)->COL
					cCol := SubStr(StrTran(Alltrim((cAlias)->COL), "-" , ""),3,10)
				ElseIf "id-situacao" $ (cAlias)->COL
					cCol := SubStr(StrTran(Alltrim((cAlias)->COL), "-" , ""),5,10)
				ElseIf "cidade" $ (cAlias)->COL
					cCol := SubStr(StrTran(StrTran(Alltrim((cAlias)->COL),"cidade","cid"), "-" , ""),1,10)
				ElseIf "tf-cli-prod" $ cTabela .And. "dt-validade" $ (cAlias)->COL
					cCol := SubStr(StrTran(Alltrim((cAlias)->COL), "-" , ""),5,10)
				Else
					cCol := SubStr(StrTran(Alltrim((cAlias)->COL), "-" , ""),1,10)
				Endif
			OtherWise
				IIf(Len(Alltrim((cAlias)->COL )) > 10 , cCol := SubStr(Alltrim((cAlias)->COL),10,10) , cCol := SubStr(Alltrim((cAlias)->COL),1,10)   )
		EndCase

		If cTabela == "fatura-frete"
			If Alltrim((cAlias)->COL) == "dt-emissao"
				cCol := "dt_emis"
			ElseIf Alltrim((cAlias)->COL) == "dt-emissao-df"
				cCol := "dt_emis_df"
			EndIf
		ElseIf cTabela == "romaneio-ajuste"
			cCol := SubStr(StrTran(Alltrim((cAlias)->COL), "-" , "_"),1,10)
		ElseIf cTabela == "tipo-ocorrencia"
			cCol := SubStr(StrTran(Alltrim((cAlias)->COL), "-" , "_"),1,10)
		EndIf

		aAdd( aCampos, { AllTrim( (cAlias)->COL ),; // Nome do campo na base Progress
		                 AllTrim( IIf( Alltrim((cAlias)->COL) == "area",'"area"',;
		                 		  IIf(cTabela $ "regiao-tr,tipo-veiculo,cidade-tr,motorista,embalagem,param-vendas,param-ctrl-frete,param-tributacao,param-contrato,cont-emit-tr,tipo-operacao,tf-produto,tf-tp-produto,emitente-tr,condicao-pagto-tr,redespachante", StrTran( (cAlias)->COL, "-" , "_"), StrTran( cCol, "-" , "_")))   ),; // Nome do campo adaptado para o Protheus. Atenção para o limite de 10 caracteres
		                 AllTrim( (cAlias)->COLTYPE ) } ) // Tipo de dado do campo (padrão SQL)

		// Mapeamento dos tipos de dados (Progress X SQL)
		// Progress     SQL
		// ---------    -------
		// Character -> Varchar
		// Integer   -> Integer
		// Date      -> Date
		// Logical   -> Bit
		// Decimal   -> Numeric
		dbSkip()
	EndDo

	(cAlias)->( dbCloseArea() )
	GFEDelTab(cAlias)

	RestArea( aArea )
Return aCampos

/*----------------------------------------------------------------------------
Carrega os dados da tabela do TMS 4.01 para uso no Frete Embarcador
----------------------------------------------------------------------------*/
Static Function readData( cNomeTab, aCampos, oDBCnx )

	Local cQuery := ""
	Local cMsg   := ""
	
	IncProc("Carregando tabelas do TMS. Tabela: " + cNomeTab)

	cQuery := 'SELECT '
	aEval( aCampos , {|x| cQuery += getSQLField(x) } )
	cQuery := Left( cQuery, Len( cQuery ) - 1 )
	cQuery += ' FROM "PUB"."' + cNomeTab + '"'
	
	/*
	If cNomeTab == "emitente-tr"
		cQuery += ' WHERE "PUB"."emitente-tr"."cod-emitente" >= ' + SIMPLES + "32870" + SIMPLES + ' AND '
		cQuery += '"PUB"."emitente-tr"."cod-emitente" <= ' + SIMPLES + "32886" + SIMPLES
	Endif
	*/
	
	/*
	If cNomeTab == "condicao-pagto-tr"
		cQuery += ' WHERE "PUB"."emitente-tr"."cod-emitente" >= ' + SIMPLES + "32870" + SIMPLES + ' AND '
		cQuery += '"PUB"."emitente-tr"."cod-emitente" <= ' + SIMPLES + "32886" + SIMPLES
	EndIf
	*/

	oDBCnx:NewAlias( cQuery, cAlias )
	If oDBCnx:HasError()
		cMsg  := STR0089 + AllTrim( Str( oDBCnx:SqlError() ) ) + ']' + ' Message: [' + AllTrim( oDBCnx:ErrorMessage() ) + ']
		//"Erro na selecao dos dados - Erro: ["
		MsgStop( cMsg )
	EndIf

Return NIL

/*Read data da tabela de itens vinculados a faixa de notas*/
Static Function readDtItem( cNomeTab, oDBCnx )

	Local cQuery := ""
	Local cMsg   := ""

	cQuery := 'SELECT "PUB"."itens-cliente-tr"."cd-produto-cliente" cdproduto, "PUB"."itens-cliente-tr"."cd-serie" cdserie, "PUB"."itens-cliente-tr"."cgc-rem" cgcrem,'
	cQuery += ' "PUB"."itens-cliente-tr"."char-2" char2, "PUB"."itens-cliente-tr"."ds-produto-cliente" dsproduto, "PUB"."itens-cliente-tr"."nr-nf" nrnf,'
	cQuery += ' "PUB"."itens-cliente-tr"."qt-m3" qtm3, "PUB"."itens-cliente-tr"."qt-peso" qtpeso, "PUB"."itens-cliente-tr"."qt-peso-cubado" qtpesocub,'
	cQuery += ' "PUB"."itens-cliente-tr"."qt-unidade" qtunidade, "PUB"."itens-cliente-tr"."vl-item" vlitem'
	cQuery += ' FROM "PUB"."itens-cliente-tr" INNER JOIN "PUB"."nota-fiscal-tr" ON'
	cQuery += ' "PUB"."itens-cliente-tr"."cgc-rem" = "PUB"."nota-fiscal-tr"."cgc-rem"'
	cQuery += ' AND "PUB"."itens-cliente-tr"."cd-serie" = "PUB"."nota-fiscal-tr"."cd-serie"'
	cQuery += ' AND "PUB"."itens-cliente-tr"."nr-nf" = "PUB"."nota-fiscal-tr"."nr-nf"'
	cQuery += ' WHERE "PUB"."nota-fiscal-tr"."dt-emissao" >= ' + SIMPLES + convDt(dDataIni) + SIMPLES
	cQuery += ' AND "PUB"."nota-fiscal-tr"."dt-emissao" <= ' + SIMPLES + convDt(dDataFim) + SIMPLES

	////conout( Time() + " - " + 'select progress' + cQuery)

	ConvLog:Add( Time() + " - " +  STR0088 ) //"Query SQL para obtenção dos dados:"
	ConvLog:Add( Time() + " - " +  Space(4) + cQuery )

	oDBCnx:NewAlias( cQuery, cAlias )
	If oDBCnx:HasError()
		cMsg  := STR0089 + AllTrim( Str( oDBCnx:SqlError() ) ) + ']' + ' Message: [' + AllTrim( oDBCnx:ErrorMessage() ) + ']
		//"Erro na selecao dos dados - Erro: ["
		ConvLog:Add( Time() + " - " +  cMsg )
		MsgStop( cMsg )
	EndIf

Return NIL

Static Function readDtEmb( cNomeTab, oDBCnx )

	Local cQuery := ""
	Local cMsg   := ""

	////conout( Time() + " - " + 'readData ' + cNomeTab )

	cQuery := 'SELECT "PUB"."nota-fiscal-embal"."cd-serie" cd_serie, "PUB"."nota-fiscal-embal"."cgc-rem" cgc_rem, '
	cQuery += ' "PUB"."nota-fiscal-embal"."cod-embal" cod_embal, "PUB"."nota-fiscal-embal"."nr-nf" nr_nf,'
	cQuery += ' "PUB"."nota-fiscal-embal"."peso" peso, "PUB"."nota-fiscal-embal"."quantidade" quantidade, "PUB"."nota-fiscal-embal"."volume" volume '
	cQuery += ' FROM "PUB"."nota-fiscal-embal" INNER JOIN "PUB"."nota-fiscal-tr" ON'
	cQuery += ' "PUB"."nota-fiscal-embal"."cgc-rem" = "PUB"."nota-fiscal-tr"."cgc-rem"'
	cQuery += ' AND "PUB"."nota-fiscal-embal"."cd-serie" = "PUB"."nota-fiscal-tr"."cd-serie"'
	cQuery += ' AND "PUB"."nota-fiscal-embal"."nr-nf" = "PUB"."nota-fiscal-tr"."nr-nf"'
	cQuery += ' WHERE "PUB"."nota-fiscal-tr"."dt-emissao" >= ' + SIMPLES + convDt(dDataIni) + SIMPLES
	cQuery += ' AND "PUB"."nota-fiscal-tr"."dt-emissao" <= ' + SIMPLES + convDt(dDataFim) + SIMPLES

	////conout( Time() + " - " + 'select progress' + cQuery)

	ConvLog:Add( Time() + " - " +  STR0088 ) //"Query SQL para obtenção dos dados:"
	ConvLog:Add( Time() + " - " +  Space(4) + cQuery )

	oDBCnx:NewAlias( cQuery, cAlias )
	If oDBCnx:HasError()
		cMsg  := STR0089 + AllTrim( Str( oDBCnx:SqlError() ) ) + ']' + ' Message: [' + AllTrim( oDBCnx:ErrorMessage() ) + ']
		//"Erro na selecao dos dados - Erro: ["
		ConvLog:Add( Time() + " - " +  cMsg )
		MsgStop( cMsg )
	EndIf

Return NIL



/*Carrega as informaçoes do TMS e faz o select já com a limitação de data
para não carregar informações de balde.*/
Static Function readDtNfC( cNomeTab, aCampos, oDBCnx )

	Local cQuery := ""
	Local cMsg   := ""

	////conout( Time() + " - " + 'readData ' + cNomeTab )

	cQuery := 'SELECT '
	aEval( aCampos , {|x| cQuery += getSQLField(x) } )
	cQuery := Left( cQuery, Len( cQuery ) - 1 )
	cQuery += ' FROM "PUB"."' + cNomeTab + '"'
	cQuery += ' WHERE "PUB"."' + cNomeTab + '"."dt-emissao" >= ' + SIMPLES + convDt(dDataIni) + SIMPLES
	cQuery += ' AND "PUB"."' + cNomeTab + '"."dt-emissao" <= ' + SIMPLES + convDt(dDataFim) + SIMPLES
	////conout( Time() + " - " + 'select progress' + cQuery)

	ConvLog:Add( Time() + " - " +  STR0088 ) //"Query SQL para obtenção dos dados:"
	ConvLog:Add( Time() + " - " +  Space(4) + cQuery )

	oDBCnx:NewAlias( cQuery, cAlias )
	If oDBCnx:HasError()
		cMsg  := STR0089 + AllTrim( Str( oDBCnx:SqlError() ) ) + ']' + ' Message: [' + AllTrim( oDBCnx:ErrorMessage() ) + ']
		//"Erro na selecao dos dados - Erro: ["
		ConvLog:Add( Time() + " - " +  cMsg )
		MsgStop( cMsg )
	EndIf

Return NIL

Static Function readDtPreC(cNomeTab, aCampos, oDBCnx)
	Local cQuery := ""
	Local cMsg   := ""

	////conout( Time() + " - " + 'readData ' + cNomeTab )

	cQuery := 'SELECT "PUB"."pre-con"."nr-calculo" nrcalculo, "PUB"."pre-con"."cod-estabel" codestabel,'
	cQuery += ' TO_CHAR("PUB"."pre-con"."dt-criacao",' + SIMPLES + 'yyyymmdd' + SIMPLES + ') dtcriacao, "PUB"."pre-con"."cgc-rem" cgcrem,'
	cQuery += ' "PUB"."pre-con"."cd-serie" cdserie, "PUB"."pre-con"."cgc-dest" cgcdest,'
	cQuery += ' "PUB"."pre-con"."cgc-pagador" cgcpagador, "PUB"."pre-con"."char-1" char1,'
	cQuery += ' "PUB"."pre-con"."dec-1" dec1, "PUB"."pre-con"."ds-bairro-ent" dsbairroen,'
	cQuery += ' "PUB"."pre-con"."ds-ender-ent" dsenderent,'
	cQuery += ' TO_CHAR("PUB"."pre-con"."dt-prev-entrega",' + SIMPLES + 'yyyymmdd' + SIMPLES + ') dtpreventr, "PUB"."pre-con"."hr-criacao" hrcriacao,'
	cQuery += ' "PUB"."pre-con"."hr-prev-entrega" hrpreventr, "PUB"."pre-con"."id-origem" idorigem,'
	cQuery += ' "PUB"."pre-con"."id-tipo" idtipo, "PUB"."pre-con"."id-tipo-frete" idtipofret,'
	cQuery += ' "PUB"."pre-con"."id-tp-docto" idtpdocto, "PUB"."pre-con"."id-tributacao" idtributac,'
	cQuery += ' "PUB"."pre-con"."log-2" log2, "PUB"."pre-con"."nm-usuario" nmusuario,'
	cQuery += ' "PUB"."pre-con"."nr-bordero" nrbordero, "PUB"."pre-con"."nr-cidade-coleta" nrcidcolet,'
	cQuery += ' "PUB"."pre-con"."nr-cidade-calculo" nrcidcalcu, "PUB"."pre-con"."nr-cidade-ent" NRCIDENT,'
	cQuery += ' "PUB"."pre-con"."nr-embarque" nrembarque, "PUB"."pre-con"."pc-red-icms" pcredicms,'
	cQuery += ' "PUB"."pre-con"."vl-ajuste" vlajuste, "PUB"."pre-con"."vl-cofins" vlcofins,'
	cQuery += ' "PUB"."pre-con"."vl-icms" vlicms, "PUB"."pre-con"."vl-iss" vliss, "PUB"."pre-con"."vl-pis" vlpis,'
	cQuery += ' "PUB"."pre-con"."pc-icms" pcicms, "PUB"."pre-con"."vl-suframa" vlsuframa,'
	cQuery += ' "PUB"."pre-con"."vl-itr" vlitr, "PUB"."pre-con"."vl-despacho" vldespacho,'
	cQuery += ' "PUB"."pre-con"."vl-tx-conhecimento" vltxconhec, "PUB"."pre-con"."vl-tx-coleta" vltxcoleta,'
	cQuery += ' "PUB"."pre-con"."vl-ademe" vlademe, "PUB"."pre-con"."vl-pedagio" vlpedagio,'
	cQuery += ' "PUB"."pre-con"."vl-tx-entrega" vltxentreg, "PUB"."pre-con"."vl-frete-unid-comb" vlfreteuni,'
	cQuery += ' "PUB"."pre-con"."vl-outros-comb" vloutrosco, "PUB"."pre-con"."vl-outros" vloutros,'
	cQuery += ' "PUB"."pre-con-nf"."cgc-rem" cgcrem, "PUB"."pre-con-nf"."cd-serie-nf" cdserienf, "PUB"."pre-con-nf"."nr-nf" nrnf'
	cQuery += ' FROM "PUB"."pre-con" INNER JOIN "PUB"."pre-con-nf" ON'
	cQuery += ' "PUB"."pre-con"."cod-estabel" = "PUB"."pre-con-nf"."cod-estabel"'
	cQuery += ' AND "PUB"."pre-con"."cd-serie" = "PUB"."pre-con-nf"."cd-serie"'
	cQuery += ' AND "PUB"."pre-con"."nr-calculo" = "PUB"."pre-con-nf"."nr-calculo" '
	cQuery += ' INNER JOIN "PUB"."nota-fiscal-tr" ON'
	cQuery += ' "PUB"."pre-con-nf"."cgc-rem" = "PUB"."nota-fiscal-tr"."cgc-rem"'
	cQuery += ' AND "PUB"."pre-con-nf"."cd-serie-nf" = "PUB"."nota-fiscal-tr"."cd-serie"'
	cQuery += ' AND "PUB"."pre-con-nf"."nr-nf" = "PUB"."nota-fiscal-tr"."nr-nf"'
	cQuery += ' WHERE "PUB"."nota-fiscal-tr"."dt-emissao" >= ' + SIMPLES + convDt(dDataIni) + SIMPLES
	cQuery += ' AND "PUB"."nota-fiscal-tr"."dt-emissao" <= ' + SIMPLES + convDt(dDataFim) + SIMPLES
	////conout( Time() + " - " + 'select progress' + cQuery)

	ConvLog:Add( Time() + " - " +  STR0088 ) //"Query SQL para obtenção dos dados:"
	ConvLog:Add( Time() + " - " +  Space(4) + cQuery )

	oDBCnx:NewAlias( cQuery, cAlias )
	If oDBCnx:HasError()
		cMsg  := STR0089 + AllTrim( Str( oDBCnx:SqlError() ) ) + ']' + ' Message: [' + AllTrim( oDBCnx:ErrorMessage() ) + ']
		//"Erro na selecao dos dados - Erro: ["
		ConvLog:Add( Time() + " - " +  cMsg )
		MsgStop( cMsg )
	EndIf

Return Nil

Static Function readDtCte(cNomeTab, aCampos, oDBCnx)
	Local cQuery := ""
	Local cMsg   := ""

	////conout( Time() + " - " + 'readData ' + cNomeTab )

//	cQuery := 'SELECT '
//	aEval( aCampos , {|x| cQuery += getSQLField(x) } )
//	cQuery := Left( cQuery, Len( cQuery ) - 1 )

	cQuery := 'SELECT "PUB"."DOCTO-FRETE"."cnpj-emit" cnpjemit, "PUB"."DOCTO-FRETE"."id-tp-docto" idtpdocto, '
	cQuery += '	"PUB"."DOCTO-FRETE"."serie" serie, "PUB"."DOCTO-FRETE"."nr-documento" nrdocumento, '
	cQuery += '	TO_CHAR("PUB"."docto-frete"."dt-emissao-docto",' + SIMPLES + 'yyyymmdd' + SIMPLES + ') dtemissaodocto, "PUB"."DOCTO-FRETE"."cod-estabel" codestabel, '
	cQuery += '	"PUB"."DOCTO-FRETE"."cd-nat-oper" cdnatoper, "PUB"."DOCTO-FRETE"."cnpj-cons" cnpjcons, '
	cQuery += '	"PUB"."DOCTO-FRETE"."cnpj-dest" cnpjdest, "PUB"."DOCTO-FRETE"."cnpj-rem" cnpjrem, '
	cQuery += '	"PUB"."DOCTO-FRETE"."ds-bloqueio" dsbloqueio, "PUB"."DOCTO-FRETE"."ds-liberacao" dsliberacao, '
	cQuery += '	TO_CHAR("PUB"."docto-frete"."dt-bloqueio",' + SIMPLES + 'yyyymmdd' + SIMPLES + ') dtbloqueio, '
	cQuery += ' TO_CHAR("PUB"."docto-frete"."dt-criacao",' + SIMPLES + 'yyyymmdd' + SIMPLES + ') dtcriacao, TO_CHAR("PUB"."docto-frete"."dt-integr-of",' + SIMPLES + 'yyyymmdd' + SIMPLES + ') dtintegrof, '
	cQuery += ' TO_CHAR("PUB"."docto-frete"."dt-liberacao",' + SIMPLES + 'yyyymmdd' + SIMPLES + ') dtliberaca, "PUB"."DOCTO-FRETE"."id-integr-of" idintegrof, '
	cQuery += '	"PUB"."DOCTO-FRETE"."id-pedagio-frete" idpedagiof, "PUB"."DOCTO-FRETE"."id-pedagio-icms" idpedagioi, '
	cQuery += '	"PUB"."DOCTO-FRETE"."id-situacao-docto" tuacaodoct, "PUB"."DOCTO-FRETE"."id-tipo" idtipo, '
	cQuery += '	"PUB"."DOCTO-FRETE"."nm-usuario-bloqueio" nmusuariob, "PUB"."DOCTO-FRETE"."nm-usuario-criacao" nmusuarioc, '
	cQuery += '	"PUB"."DOCTO-FRETE"."nm-usuario-liberacao" nmusuariol, "PUB"."DOCTO-FRETE"."peso-total-cubado-nf" pesototalcub, '
	cQuery += '	"PUB"."DOCTO-FRETE"."peso-total-real-nf" pesototalreal, "PUB"."DOCTO-FRETE"."qt-m3-total-nf" QTM3TOTALN, '
	cQuery += '	"PUB"."DOCTO-FRETE"."qt-nf-transp" qtnftransp, "PUB"."DOCTO-FRETE"."qt-total-nf"  qttotalnf, '
	cQuery += '	"PUB"."DOCTO-FRETE"."vl-conhecimento" VLCONHECIM, "PUB"."DOCTO-FRETE"."vl-frete-unidade" vlfreteunid, '
	cQuery += '	"PUB"."DOCTO-FRETE"."vl-frete-valor" vlfretevalor, "PUB"."DOCTO-FRETE"."vl-pedagio" vlpedagio, '
	cQuery += '	"PUB"."DOCTO-FRETE"."vl-taxas-frete" vltaxasfrete, "PUB"."DOCTO-FRETE"."vl-total-nf" vltotalnf, '
	cQuery += '	"PUB"."DOCTO-FRETE"."char-1" char1, "PUB"."DOCTO-FRETE"."char-2" char2, '
	cQuery += '	"PUB"."DOCTO-FRETE"."log-1"	log1, "PUB"."DOCTO-FRETE"."int-1"	int1, '
	cQuery += '	"PUB"."DOCTO-FRETE"."dec-1" dec1, "PUB"."DOCTO-FRETE"."dec-2"	dec2, '
	cQuery += '	"PUB"."DOCTO-FRETE"."id-trib-icms" idtribicms, "PUB"."DOCTO-FRETE"."aliquota-icms" aliquotaicms, '
	cQuery += '	"PUB"."DOCTO-FRETE"."vl-icms" vlicms, "PUB"."DOCTO-FRETE"."vl-base-calc-icms" vlbasecalc, '
	cQuery += '	"PUB"."DOCTO-FRETE"."id-trib-iss" idtribiss, "PUB"."DOCTO-FRETE"."aliquota-iss" aliquotaiss, '
	cQuery += '	"PUB"."DOCTO-FRETE"."vl-iss" vliss, "PUB"."DOCTO-FRETE"."vl-base-calc-iss" vlbasecalciss, '
	cQuery += ' "PUB"."docto-frete-nf"."cgc-rem" cgcrem, "PUB"."docto-frete-nf"."cd-serie" cdsernf, "PUB"."docto-frete-nf"."nr-nf" nrnf '
	cQuery += ' from "PUB"."DOCTO-FRETE" INNER JOIN "PUB"."docto-frete-nf" ON "PUB"."docto-frete"."id-tp-docto" = "PUB"."docto-frete-nf"."id-tp-docto" and'
	cQuery += ' "PUB"."docto-frete"."cnpj-emit" = "PUB"."docto-frete-nf"."cnpj-emit" and '
	cQuery += ' "PUB"."docto-frete"."serie" = "PUB"."docto-frete-nf"."serie" and '
	cQuery += ' "PUB"."docto-frete"."nr-documento" = "PUB"."docto-frete-nf"."nr-documento" and '
	cQuery += ' "PUB"."docto-frete"."dt-emissao-docto" = "PUB"."docto-frete-nf"."dt-emissao-docto" '
	cQuery += ' INNER JOIN "PUB"."nota-fiscal-tr" ON '
	cQuery += ' "PUB"."docto-frete-nf"."cgc-rem" = "PUB"."nota-fiscal-tr"."cgc-rem" and '
	cQuery += ' "PUB"."docto-frete-nf"."cd-serie" = "PUB"."nota-fiscal-tr"."cd-serie" and '
	cQuery += ' "PUB"."docto-frete-nf"."nr-nf" = "PUB"."nota-fiscal-tr"."nr-nf"'
	cQuery += ' WHERE "PUB"."nota-fiscal-tr"."dt-emissao" >= ' + SIMPLES + convDt(dDataIni) + SIMPLES
	cQuery += ' AND "PUB"."nota-fiscal-tr"."dt-emissao" <= ' + SIMPLES + convDt(dDataFim) + SIMPLES

	ConvLog:Add( Time() + " - " +  STR0088 ) //"Query SQL para obtenção dos dados:"
	ConvLog:Add( Time() + " - " +  Space(4) + cQuery )

	oDBCnx:NewAlias( cQuery, cAlias )
	If oDBCnx:HasError()
		cMsg  := STR0089 + AllTrim( Str( oDBCnx:SqlError() ) ) + ']' + ' Message: [' + AllTrim( oDBCnx:ErrorMessage() ) + ']
		//"Erro na selecao dos dados - Erro: ["
		ConvLog:Add( Time() + " - " +  cMsg )
		MsgStop( cMsg )
	EndIf

Return Nil

Static Function readDtFat(cNomeTab, aCampos, oDBCnx)

	Local cQuery := ""
	Local cMsg   := ""

	////conout( Time() + " - " + 'readData ' + cNomeTab )
	 //	cQuery := 'SELECT '
	 //	aEval( aCampos , {|x| cQuery += getSQLField(x) } )
	 //	cQuery := Left( cQuery, Len( cQuery ) - 1 )
	cQuery += 'SELECT "PUB"."fatura-frete"."cgc-transp" CGC_TRANSP, "PUB"."fatura-frete"."serie" serie, '
	cQuery += '"PUB"."fatura-frete"."nr-fatura" nr_fatura, "PUB"."fatura-frete"."cod-estabel" ODESTABEL, '
	cQuery += 'TO_CHAR("PUB"."fatura-frete"."dt-criacao",' + SIMPLES + 'yyyymmdd' + SIMPLES + ')  dt_criacao, '
	cQuery += 'TO_CHAR("PUB"."fatura-frete"."dt-emissao",' + SIMPLES + 'yyyymmdd' + SIMPLES + ') dt_emis, '
	cQuery += 'TO_CHAR("PUB"."fatura-frete"."dt-aprov",' + SIMPLES + 'yyyymmdd' + SIMPLES + ')  dt_aprov, '
	cQuery += 'TO_CHAR("PUB"."fatura-frete"."dt-integr-ap",' + SIMPLES + 'yyyymmdd' + SIMPLES + ') TINTEGRAP, '
	cQuery += 'TO_CHAR("PUB"."fatura-frete"."dt-vencto",' + SIMPLES + 'yyyymmdd' + SIMPLES + ') dt_vencto, "PUB"."fatura-frete"."hr-aprov" hr_aprov , '
	cQuery += '"PUB"."fatura-frete"."hr-integr-ap" RINTEGRAP, "PUB"."fatura-frete"."idi-origem" idi_origem, '
	cQuery += '"PUB"."fatura-frete"."user-integr-ap" SERINTEGRA, '
	cQuery += '"PUB"."fatura-frete"."usuario-aprov" SUARIOAPRO, "PUB"."fatura-frete"."vl-desconto" LDESCONTO , '
	cQuery += '"PUB"."fatura-frete"."vl-fatura" VL_FATURA, "PUB"."fatura-frete"."vl-icms" vl_icms, '
	cQuery += '"PUB"."fatura-frete"."vl-juro-dia" LJURODIA , "PUB"."fatura-frete"."int-1" int_1, '
	cQuery += '"PUB"."fatura-frete"."dec-1" dec_1, TO_CHAR("PUB"."fatura-frete"."data-1",' + SIMPLES + 'yyyymmdd' + SIMPLES + ') DATA_1, '
	cQuery += '"PUB"."fatura-frete"."char-1" char_1, '
	cQuery += '"PUB"."fatura-docto-frete"."id-tp-docto" id_tp_doct, "PUB"."fatura-docto-frete"."cnpj-emit" cnpj_emit, '
	cQuery += '"PUB"."fatura-docto-frete"."serie" serie_df, '
	cQuery += '"PUB"."fatura-docto-frete"."nr-documento" nr_docto, '
	cQuery += 'TO_CHAR("PUB"."fatura-docto-frete"."dt-emissao-docto",' + SIMPLES + 'yyyymmdd' + SIMPLES + ') dt_emis_df '
	cQuery += 'FROM "PUB"."fatura-frete" INNER JOIN "PUB"."fatura-docto-frete" ON '
	cQuery += '"PUB"."fatura-frete"."cgc-transp" = "PUB"."fatura-docto-frete"."cgc-transp" AND '
	cQuery += '"PUB"."fatura-frete"."serie" = "PUB"."fatura-docto-frete"."serie-fat" and '
	cQuery += '"PUB"."fatura-frete"."nr-fatura" = "PUB"."fatura-docto-frete"."nr-fatura" and '
	cQuery += '"PUB"."fatura-frete"."dt-emissao" = "PUB"."fatura-docto-frete"."dt-emissao" '
	cQuery += 'INNER JOIN "PUB"."docto-frete-nf" ON '
	cQuery += '"PUB"."fatura-docto-frete"."id-tp-docto" = "PUB"."docto-frete-nf"."id-tp-docto" AND '
	cQuery += '"PUB"."fatura-docto-frete"."cnpj-emit" = "PUB"."docto-frete-nf"."cnpj-emit" and '
	cQuery += '"PUB"."fatura-docto-frete"."serie" = "PUB"."docto-frete-nf"."serie" and '
	cQuery += '"PUB"."fatura-docto-frete"."nr-documento" = "PUB"."docto-frete-nf"."nr-documento" and '
	cQuery += '"PUB"."fatura-docto-frete"."dt-emissao-docto" = "PUB"."docto-frete-nf"."dt-emissao-docto" '
	cQuery += 'INNER JOIN "PUB"."nota-fiscal-tr" ON '
	cQuery += '"PUB"."docto-frete-nf"."cgc-rem" = "PUB"."nota-fiscal-tr"."cgc-rem" and '
	cQuery += '"PUB"."docto-frete-nf"."cd-serie" = "PUB"."nota-fiscal-tr"."cd-serie" and '
	cQuery += '"PUB"."docto-frete-nf"."nr-nf" = "PUB"."nota-fiscal-tr"."nr-nf" '
	cQuery += ' WHERE "PUB"."nota-fiscal-tr"."dt-emissao" >= ' + SIMPLES + convDt(dDataIni) + SIMPLES
	cQuery += ' AND "PUB"."nota-fiscal-tr"."dt-emissao" <= ' + SIMPLES + convDt(dDataFim) + SIMPLES

	ConvLog:Add( Time() + " - " +  STR0088 ) //"Query SQL para obtenção dos dados:"
	ConvLog:Add( Time() + " - " +  Space(4) + cQuery )

	oDBCnx:NewAlias( cQuery, cAlias )
	If oDBCnx:HasError()
		cMsg  := STR0089 + AllTrim( Str( oDBCnx:SqlError() ) ) + ']' + ' Message: [' + AllTrim( oDBCnx:ErrorMessage() ) + ']
		//"Erro na selecao dos dados - Erro: ["
		ConvLog:Add( Time() + " - " +  cMsg )
		MsgStop( cMsg )
	EndIf

return Nil

Static Function readDtPreF(cNomeTab, aCampos, oDBCnx)

	Local cQuery := ""
	Local cMsg   := ""

	cQuery += 'SELECT "PUB"."pre-fatura"."nr-pre-fatura" nrprefatura, "PUB"."pre-fatura"."cod-estabel" codestabel,'
	cQuery += 'TO_CHAR("PUB"."pre-fatura"."dt-criacao", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') dtcriacao,"PUB"."pre-fatura"."cgc-transp" cgctransp, '
	cQuery += 'TO_CHAR("PUB"."pre-fatura"."dat-aprovacao", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') dataprovac, TO_CHAR("PUB"."pre-fatura"."dat-envio", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') datenvio,'
	cQuery += 'TO_CHAR("PUB"."pre-fatura"."dt-cancel", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') dtcancel, '
	cQuery += 'TO_CHAR("PUB"."pre-fatura"."dt-vencto", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') dtvencto, "PUB"."pre-fatura"."hr-aprovacao" hraprovaca, '
	cQuery += '"PUB"."pre-fatura"."hr-cancel" hrcancel, "PUB"."pre-fatura"."hr-criacao" hrcriacao, '
	cQuery += '"PUB"."pre-fatura"."hr-envio" hrenvio, "PUB"."pre-fatura"."idi-situacao" idisituaca, '
	cQuery += '"PUB"."pre-fatura"."user-aprovacao"  useraprova, "PUB"."pre-fatura"."user-cancel" usercancel, '
	cQuery += '"PUB"."pre-fatura"."user-criacao" usercriaca, "PUB"."pre-fatura"."user-envio" userenvio '
	cQuery += 'FROM "PUB"."pre-fatura" INNER JOIN "PUB"."pre-fatura-nf" ON '
	cQuery += '"PUB"."pre-fatura"."cod-estabel" = "PUB"."pre-fatura-nf"."cod-estabel" and '
	cQuery += '"PUB"."pre-fatura"."nr-pre-fatura" = "PUB"."pre-fatura-nf"."nr-pre-fatura"'
	cQuery += ' INNER JOIN "PUB"."pre-con-nf" ON '
	cQuery += ' "PUB"."pre-fatura-nf"."cod-estabel-pre-con" = "PUB"."pre-con-nf"."cod-estabel" and '
	cQuery += ' "PUB"."pre-fatura-nf"."nr-calculo" = "PUB"."pre-con-nf"."nr-calculo" and '
	cQuery += ' "PUB"."pre-fatura-nf"."cd-serie" = "PUB"."pre-con-nf"."cd-serie"'
	cQuery += ' INNER JOIN "PUB"."nota-fiscal-tr" ON '
	cQuery += ' "PUB"."pre-con-nf"."cgc-rem" = "PUB"."nota-fiscal-tr"."cgc-rem" and '
	cQuery += ' "PUB"."pre-con-nf"."cd-serie" = "PUB"."nota-fiscal-tr"."cd-serie" and '
	cQuery += ' "PUB"."pre-con-nf"."nr-nf" = "PUB"."nota-fiscal-tr"."nr-nf"'
	cQuery += ' WHERE "PUB"."nota-fiscal-tr"."dt-emissao" >= ' + SIMPLES + convDt(dDataIni) + SIMPLES
	cQuery += ' AND "PUB"."nota-fiscal-tr"."dt-emissao" <= ' + SIMPLES + convDt(dDataFim) + SIMPLES
	////conout( Time() + " - " + 'select progress' + cQuery)

	ConvLog:Add( Time() + " - " +  STR0088 ) //"Query SQL para obtenção dos dados:"
	ConvLog:Add( Time() + " - " +  Space(4) + cQuery )

	oDBCnx:NewAlias( cQuery, cAlias )
	If oDBCnx:HasError()
		cMsg  := STR0089 + AllTrim( Str( oDBCnx:SqlError() ) ) + ']' + ' Message: [' + AllTrim( oDBCnx:ErrorMessage() ) + ']
		//"Erro na selecao dos dados - Erro: ["
		ConvLog:Add( Time() + " - " +  cMsg )
		MsgStop( cMsg )
	EndIf
return Nil

Static Function readDtOcor(cNomeTab, aCampos, oDBCnx, cControl)
	Local cQuery := ""
	Local cMsg   := ""

	/*SELECT * FROM ocorrencia
	WHERE ocorrencia.cd-tp-docto = 2 // Nota Fiscal
	INNER JOIN nota-fiscal-tr ON
	ocorrencia.cgc-rem = nota-fiscal-tr.cgc-rem AND
	ocorrencia.cd-serie = nota-fiscal-tr.cd-serie AND
	ocorrencia.nr-docto = nota-fiscal-tr.nr-nf
	WHERE nota-fiscal-tr.dt-emissao >=
	AND nota-fiscal-tr.dt-emissao <=

	 SELECT * FROM ocorrencia
	 WHERE ocorrencia.cd-tp-docto = 6 // Romaneio
	 INNER JOIN romaneio ON
	 romaneio.cod-estabel = ocorrencia.cod-estabel AND
	 romaneio.nr-romaneio = ocorrencia.nr-docto
	 INNER JOIN nota-fiscal-tr ON
	 ocorrencia.cgc-rem = nota-fiscal-tr.cgc-rem AND
	 ocorrencia.cd-serie = nota-fiscal-tr.cd-serie AND
	 ocorrencia.nr-docto = nota-fiscal-tr.nr-nf
	 WHERE nota-fiscal-tr.dt-emissao >=
	 AND nota-fiscal-tr.dt-emissao <=	*/

	// Quando o campo cd-tp-docto = 2 a nota fiscal foi informada diretamente na ocorrencia
	// Quando o campo cd-tp-docto = 6 o romaneio foi informado
	If cControl == 'NF'
		cQuery := 'SELECT "PUB"."OCORRENCIA"."nr-ocorrencia" nrocorrenc, "PUB"."OCORRENCIA"."cod-estabel" codestabel, '
		cQuery += 'TO_CHAR("PUB"."OCORRENCIA"."dt-criacao", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') dtcriacao, "PUB"."OCORRENCIA"."nr-docto" nrdocto, '
		cQuery += '"PUB"."OCORRENCIA"."cd-tipo" cdtipo, "PUB"."OCORRENCIA"."cgc-rem"  cgcrem, '
		cQuery += '"PUB"."OCORRENCIA"."cd-serie" cdserie, "PUB"."OCORRENCIA"."cd-motivo" cdmotivo, '
		cQuery += '"PUB"."OCORRENCIA"."ds-ocorrencia" dsocorrenc, "PUB"."OCORRENCIA"."ds-problema" dsproblema, '
		cQuery += '"PUB"."OCORRENCIA"."ds-solucao" dssolucao, TO_CHAR("PUB"."OCORRENCIA"."dt-baixa", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') dtbaixa, '
		cQuery += 'TO_CHAR("PUB"."OCORRENCIA"."dt-ocorrencia", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') dtocorrenc, "PUB"."OCORRENCIA"."hr-baixa" hrbaixa, '
		cQuery += '"PUB"."OCORRENCIA"."hr-criacao" hrcriacao, "PUB"."OCORRENCIA"."hr-ocorrencia" hrocorrenc, '
		cQuery += '"PUB"."OCORRENCIA"."id-situacao" tuacao, "PUB"."OCORRENCIA"."nm-conferente" nmconferen, '
		cQuery += '"PUB"."OCORRENCIA"."nm-rem" nmrem, "PUB"."OCORRENCIA"."nm-usuario" nmusuario, '
		cQuery += '"PUB"."OCORRENCIA"."nm-usuario-baixa" nmusuariob, "PUB"."OCORRENCIA"."qt-pernoites" qtpernoite '
		cQuery += 'FROM "PUB"."ocorrencia" INNER JOIN "PUB"."nota-fiscal-tr" ON '
		cQuery += '"PUB"."ocorrencia"."cgc-rem" = "PUB"."nota-fiscal-tr"."cgc-rem" AND '
		cQuery += '"PUB"."ocorrencia"."cd-serie" = "PUB"."nota-fiscal-tr"."cd-serie" AND '
		cQuery += '"PUB"."ocorrencia"."nr-docto" = "PUB"."nota-fiscal-tr"."nr-nf" '
		cQuery += 'WHERE "PUB"."ocorrencia"."cd-tp-docto" = ' + SIMPLES + '2' + SIMPLES
		cQuery += 'AND "PUB"."nota-fiscal-tr"."dt-emissao" >= ' + SIMPLES + convDt(dDataIni) + SIMPLES
		cQuery += 'AND "PUB"."nota-fiscal-tr"."dt-emissao" <= ' + SIMPLES + convDt(dDataFim) + SIMPLES

	ElseIf cControl == 'ROM'
		cQuery := 'SELECT "PUB"."OCORRENCIA"."nr-ocorrencia" nrocorrenc, "PUB"."OCORRENCIA"."cod-estabel" codestabel, '
		cQuery += 'TO_CHAR("PUB"."OCORRENCIA"."dt-criacao", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') dtcriacao, "PUB"."OCORRENCIA"."nr-docto" nrdocto, '
		cQuery += '"PUB"."OCORRENCIA"."cd-tipo" cdtipo, "PUB"."OCORRENCIA"."cgc-rem"  cgcrem, '
		cQuery += '"PUB"."OCORRENCIA"."cd-serie" cdserie, "PUB"."OCORRENCIA"."cd-motivo" cdmotivo, '
		cQuery += '"PUB"."OCORRENCIA"."ds-ocorrencia" dsocorrenc, "PUB"."OCORRENCIA"."ds-problema" dsproblema, '
		cQuery += '"PUB"."OCORRENCIA"."ds-solucao" dssolucao, TO_CHAR("PUB"."OCORRENCIA"."dt-baixa", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') dtbaixa, '
		cQuery += 'TO_CHAR("PUB"."OCORRENCIA"."dt-ocorrencia", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') dtocorrenc, "PUB"."OCORRENCIA"."hr-baixa" hrbaixa, '
		cQuery += '"PUB"."OCORRENCIA"."hr-criacao" hrcriacao, "PUB"."OCORRENCIA"."hr-ocorrencia" hrocorrenc, '
		cQuery += '"PUB"."OCORRENCIA"."id-situacao" tuacao, "PUB"."OCORRENCIA"."nm-conferente" nmconferen, '
		cQuery += '"PUB"."OCORRENCIA"."nm-rem" nmrem, "PUB"."OCORRENCIA"."nm-usuario" nmusuario, '
		cQuery += '"PUB"."OCORRENCIA"."nm-usuario-baixa" nmusuariob, "PUB"."OCORRENCIA"."qt-pernoites" qtpernoite '
		cQuery += 'FROM "PUB"."ocorrencia" INNER JOIN "PUB"."romaneio" ON '
		cQuery += '"PUB"."ocorrencia"."cod-estabel" = "PUB"."romaneio"."cod-estabel" AND '
		cQuery += '"PUB"."ocorrencia"."nr-docto" = "PUB"."romaneio"."nr-romaneio" '
		cQuery += 'INNER JOIN "PUB"."nota-fiscal-tr" ON '
		cQuery += '"PUB"."ocorrencia"."cgc-rem" = "PUB"."nota-fiscal-tr"."cgc-rem" AND '
		cQuery += '"PUB"."ocorrencia"."cd-serie" = "PUB"."nota-fiscal-tr"."cd-serie" AND '
		cQuery += '"PUB"."ocorrencia"."nr-docto" = "PUB"."nota-fiscal-tr"."nr-nf" '
		cQuery += 'WHERE "PUB"."ocorrencia"."cd-tp-docto" = ' + SIMPLES + '6' + SIMPLES
		cQuery += 'AND "PUB"."nota-fiscal-tr"."dt-emissao" >= ' + SIMPLES + convDt(dDataIni) + SIMPLES
		cQuery += 'AND "PUB"."nota-fiscal-tr"."dt-emissao" <= ' + SIMPLES + convDt(dDataFim) + SIMPLES
		////conout( Time() + " - " + 'select progress' + cQuery)
	EndIf

	ConvLog:Add( Time() + " - " +  STR0088 ) //"Query SQL para obtenção dos dados:"
	ConvLog:Add( Time() + " - " +  Space(4) + cQuery )

	oDBCnx:NewAlias( cQuery, cAlias )
	If oDBCnx:HasError()
		cMsg  := STR0089 + AllTrim( Str( oDBCnx:SqlError() ) ) + ']' + ' Message: [' + AllTrim( oDBCnx:ErrorMessage() ) + ']
		//"Erro na selecao dos dados - Erro: ["
		ConvLog:Add( Time() + " - " +  cMsg )
		MsgStop( cMsg )
	EndIf

return Nil

Static Function readDtCon(cNomeTab, aCampos, oDBCnx)
	Local cQuery := ""
	Local cMsg   := ""

	 /*SELECT * FROM contrato
	 INNER JOIN mov-con-terc ON
	 contrato.cod-estabel = mov-con-ter.cod-estab-contrato AND
	 contrato.nr-contrato = mov-con-terc.nr-contrato
	 INNER JOIN romaneio ON
	 mov-con-ter.cod-estabel = romaneio.cod-estabel AND
	 mov-con-terc.nr-documento = romaneio.nr-romaneio
	 INNER JOIN romaneio-docto ON
	 romaneio.cod-estabel = romaneio-docto.cod-estabel AND
	 romaneio.nr-romaneio = romaneio-docto.nr-romaneio
	 INNER JOIN nota-fiscal-tr ON
	 romaneio-docto.cgc-rem = nota-fiscal-tr.cgc-rem AND
	 romaneio-docto.cd-serie = nota-fiscal-tr.cd-serie AND
	 romaneio-docto.nr-docto = nota-fiscal-tr.nr-nf
	 WHERE mov-con-terc.id-documento = 3 */

	cQuery := 'SELECT "PUB"."contrato"."nr-contrato" nrcontrato, "PUB"."contrato"."cod-estabel" codestabel,'
	cQuery += ' TO_CHAR("PUB"."contrato"."dt-criacao", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') dtcriacao, "PUB"."contrato"."cd-motorista" cdmotorist, '
	cQuery += ' "PUB"."contrato"."cd-veiculo-1" cdveiculo1, "PUB"."contrato"."cd-veiculo-2" cdveiculo2, "PUB"."contrato"."char-1" char1,'
	cQuery += ' TO_CHAR("PUB"."contrato"."data-2", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') data2, "PUB"."contrato"."dec-1" dec1, "PUB"."contrato"."dec-2" dec2,'
	cQuery += ' "PUB"."contrato"."ds-local-carga" dslocalcar, "PUB"."contrato"."ds-local-descarga" dslocaldes,'
	cQuery += ' "PUB"."contrato"."ds-prazo-carga" dsprazocar, "PUB"."contrato"."ds-prazo-descarga" dsprazodes,'
	cQuery += ' "PUB"."contrato"."ds-prazo-entrega" dsprazoent, "PUB"."contrato"."ds-testemunha-1" dstestemun,'
	cQuery += ' "PUB"."contrato"."ds-testemunha-2" dstestemu2, TO_CHAR("PUB"."contrato"."dt-cancelamento", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') dtcancelam,'
	cQuery += ' TO_CHAR("PUB"."contrato"."dt-impressao", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') dtimpressa, "PUB"."contrato"."log-2" log2,'
	cQuery += ' "PUB"."contrato"."nm-resp-carga" nmrespcarg, "PUB"."contrato"."nm-resp-descarga" nmrespdesc,'
	cQuery += ' "PUB"."contrato"."nm-usuario" nmusuario, "PUB"."contrato"."nr-cidade-origem" dadeorigem,'
	cQuery += ' "PUB"."contrato"."nr-cidade-termino" dadetermin, "PUB"."contrato"."nr-dep-ir" nrdepir,'
	cQuery += ' "PUB"."contrato"."nr-entregas" nrentregas, "PUB"."contrato"."qt-distancia" qtdistancia,'
	cQuery += ' "PUB"."contrato"."qt-peso-total" qtpesotota, "PUB"."contrato"."vl-base-ir" vlbaseir,'
	cQuery += ' "PUB"."contrato"."vl-desc-dep" vldescdep,  "PUB"."contrato"."vl-descarga" vldescarga,'
	cQuery += ' "PUB"."contrato"."vl-frete" vlfrete, "PUB"."contrato"."vl-inss-terc" inssterc, "PUB"."contrato"."nr-cgc-cpf-prop" nrcgccpfpr,'
	cQuery += ' "PUB"."contrato"."vl-inss-terc-outras-emp" insstercou, "PUB"."contrato"."vl-irrf" vlirrf,'
	cQuery += ' "PUB"."contrato"."vl-multa-descarga" vlmultades, "PUB"."contrato"."vl-multa-entrega" vlmultaent,'
	cQuery += ' "PUB"."contrato"."vl-sest-senat" vlsestsena, "PUB"."contrato"."id-atualizou-ap" idatualizo,'
	cQuery += ' "PUB"."contrato"."log-1" log1,'
	cQuery += ' "PUB"."contrato"."id-cancelado" idcancelad, "PUB"."contrato"."id-baixado" idbaixado, "PUB"."contrato"."id-impresso" idimpresso'
	cQuery += ' FROM "PUB"."contrato"'
	cQuery += ' INNER JOIN "PUB"."mov-con-terc" ON'
	cQuery += ' "PUB"."contrato"."cod-estabel" = "PUB"."mov-con-terc"."cod-estabel" AND'
	cQuery += ' "PUB"."contrato"."nr-contrato" = "PUB"."mov-con-terc"."nr-contrato"'
	cQuery += ' INNER JOIN "PUB"."romaneio" ON'
	cQuery += ' "PUB"."mov-con-terc"."cod-estabel" = "PUB"."romaneio"."cod-estabel" AND'
	cQuery += ' "PUB"."mov-con-terc"."nr-documento" = "PUB"."romaneio"."nr-romaneio"'
	cQuery += ' INNER JOIN "PUB"."romaneio-docto" ON'
	cQuery += ' "PUB"."romaneio"."cod-estabel" = "PUB"."romaneio-docto"."cod-estabel" AND'
	cQuery += ' "PUB"."romaneio"."nr-romaneio" = "PUB"."romaneio-docto"."nr-romaneio"'
	cQuery += ' INNER JOIN "PUB"."nota-fiscal-tr" ON'
	cQuery += ' "PUB"."romaneio-docto"."cgc-rem" = "PUB"."nota-fiscal-tr"."cgc-rem" AND'
	cQuery += ' "PUB"."romaneio-docto"."cd-serie" = "PUB"."nota-fiscal-tr"."cd-serie" AND'
	cQuery += ' "PUB"."romaneio-docto"."nr-docto" = "PUB"."nota-fiscal-tr"."nr-nf"''
	cQuery += ' WHERE "PUB"."mov-con-terc"."id-documento" = ' + SIMPLES + '3' + SIMPLES
	cQuery += ' AND "PUB"."nota-fiscal-tr"."dt-emissao" >= ' + SIMPLES + convDt(dDataIni) + SIMPLES
	cQuery += ' AND "PUB"."nota-fiscal-tr"."dt-emissao" <= ' + SIMPLES + convDt(dDataFim) + SIMPLES

	ConvLog:Add( Time() + " - " +  STR0088 ) //"Query SQL para obtenção dos dados:"
	ConvLog:Add( Time() + " - " +  Space(4) + cQuery )

	oDBCnx:NewAlias( cQuery, cAlias )
	If oDBCnx:HasError()
		cMsg  := STR0089 + AllTrim( Str( oDBCnx:SqlError() ) ) + ']' + ' Message: [' + AllTrim( oDBCnx:ErrorMessage() ) + ']
		//"Erro na selecao dos dados - Erro: ["
		ConvLog:Add( Time() + " - " +  cMsg )
		MsgStop( cMsg )
	EndIf

return Nil

Static Function readDtRat(cNomeTab, aCampos, oDBCnx)
	Local cQuery := ""
	Local cMsg   := ""

	cQuery := 'SELECT TO_CHAR("PUB"."rateio-nf-contabil"."data-1", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') , "PUB"."rateio-nf-contabil"."val-icms" , '
	cQuery += '"PUB"."rateio-nf-contabil"."id-tp-docto" idtpdocto , "PUB"."rateio-nf-contabil"."cod-estabel" codestabel ,'
    cQuery += '"PUB"."rateio-nf-contabil"."cd-serie" cdserie , "PUB"."rateio-nf-contabil"."nr-docto" nrdocto , '
	cQuery += '"PUB"."rateio-nf-contabil"."cnpj-transportador" cnpjtransp , "PUB"."rateio-nf-contabil"."cgc-rem" cgcrem ,'
	cQuery += '"PUB"."rateio-nf-contabil"."cd-serie-nf" cdserienf , "PUB"."rateio-nf-contabil"."nr-nf" nrnf , '
	cQuery += '"PUB"."rateio-nf-contabil"."cod-grp-1" codgrp1 , "PUB"."rateio-nf-contabil"."cod-grp-2" codgrp2 ,'
	cQuery += '"PUB"."rateio-nf-contabil"."cod-grp-3" codgrp3 , "PUB"."rateio-nf-contabil"."cod-grp-4" codgrp4, '
	cQuery += '"PUB"."rateio-nf-contabil"."cod-grp-5" codgrp5 , "PUB"."rateio-nf-contabil"."cod-grp-6" codgrp6 ,'
	cQuery += '"PUB"."rateio-nf-contabil"."cod-grp-7" codgrp7 , '
	cQuery += '"PUB"."rateio-nf-contabil"."char-1" char1 , "PUB"."rateio-nf-contabil"."char-2" char2 ,'
	cQuery += '"PUB"."rateio-nf-contabil"."val-cofins" valcofins , "PUB"."rateio-nf-contabil"."val-despesa" valdespesa,'
	cQuery += '"PUB"."rateio-nf-contabil"."val-icms" valicms , "PUB"."rateio-nf-contabil"."val-inss-empresa" valinssemp ,'
	cQuery += '"PUB"."rateio-nf-contabil"."val-pct-grupo" valpctgrup , "PUB"."rateio-nf-contabil"."val-pis" valpis, TO_CHAR("PUB"."rateio-nf-contabil"."data-1", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') Data1 '
	cQuery += 'FROM "PUB"."rateio-nf-contabil" INNER JOIN "PUB"."nota-fiscal-tr" ON '
	cQuery += '"PUB"."rateio-nf-contabil"."cgc-rem" = "PUB"."nota-fiscal-tr"."cgc-rem" AND'
	cQuery += '"PUB"."rateio-nf-contabil"."cd-serie-nf" = "PUB"."nota-fiscal-tr"."cd-serie" AND'
	cQuery += '"PUB"."rateio-nf-contabil"."nr-nf" = "PUB"."nota-fiscal-tr"."nr-nf" '
	cQuery += ' WHERE "PUB"."nota-fiscal-tr"."dt-emissao" >= ' + SIMPLES + convDt(dDataIni) + SIMPLES
	cQuery += ' AND "PUB"."nota-fiscal-tr"."dt-emissao" <= ' + SIMPLES + convDt(dDataFim) + SIMPLES

	ConvLog:Add( Time() + " - " +  STR0088 ) //"Query SQL para obtenção dos dados:"
	ConvLog:Add( Time() + " - " +  Space(4) + cQuery )

	oDBCnx:NewAlias( cQuery, cAlias )
	If oDBCnx:HasError()
		cMsg  := STR0089 + AllTrim( Str( oDBCnx:SqlError() ) ) + ']' + ' Message: [' + AllTrim( oDBCnx:ErrorMessage() ) + ']
		//"Erro na selecao dos dados - Erro: ["
		ConvLog:Add( Time() + " - " +  cMsg )
		MsgStop( cMsg )
	EndIf

return Nil

Static Function readDtMov(cTipo, aCampos, oDBCnx)
	Local cQuery := ""
	Local cMsg   := ""

	If cTipo == "Pre"
		cQuery := 'SELECT TO_CHAR("PUB"."MOVCT-TR"."dt-movimento", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') DTMOVIMENT,'
		cQuery += ' "PUB"."MOVCT-TR"."cod-estabel" CODESTABEL, "PUB"."MOVCT-TR"."tp-docto" TPDOCTO,'
		cQuery += ' "PUB"."MOVCT-TR"."nr-docto" NRDOCTO, "PUB"."MOVCT-TR"."cd-serie" CDSERIE,'
		cQuery += ' "PUB"."MOVCT-TR"."cnpj-emissor" CNPJEMISSo, "PUB"."MOVCT-TR"."conta-credito" CONTACREDI,'
		cQuery += ' "PUB"."MOVCT-TR"."conta-debito" CONTADEBIT,'
		cQuery += ' TO_CHAR("PUB"."MOVCT-TR"."dt-emissao", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') DTEMISSAO,'
		cQuery += ' TO_CHAR("PUB"."MOVCT-TR"."dt-movimento", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') DTMOVIMENT,'
		cQuery += ' "PUB"."MOVCT-TR"."id-demonstrativo" IDDEMONSTR, "PUB"."MOVCT-TR"."id-tipo-movto" IDTIPOMOVT,'
		cQuery += ' "PUB"."MOVCT-TR"."nr-sequencia" NRSEQUENCI, "PUB"."MOVCT-TR"."nr-transacao" NRTRANSACA,'
		cQuery += ' "PUB"."MOVCT-TR"."vl-movimento" VLMOVIMENT, "PUB"."MOVCT-TR"."id-contabilizacao" IDCONTABIL,'
		cQuery += ' "PUB"."MOVCT-TR"."char-1" char1, "PUB"."MOVCT-TR"."char-2" char2'
		cQuery += ' FROM "PUB"."MOVCT-TR" '
		cQuery += ' INNER JOIN "PUB"."pre-con-nf" ON '
		cQuery += ' "PUB"."MOVCT-TR"."cod-estabel" = "PUB"."pre-con-nf"."cod-estabel" AND '
		cQuery += ' "PUB"."MOVCT-TR"."cd-serie" = "PUB"."pre-con-nf"."cd-serie" AND '
		cQuery += ' "PUB"."MOVCT-TR"."nr-docto" = "PUB"."pre-con-nf"."nr-calculo" '
		cQuery += ' INNER JOIN "PUB"."nota-fiscal-tr" ON '
		cQuery += ' "PUB"."pre-con-nf"."cgc-rem" = "PUB"."nota-fiscal-tr"."cgc-rem" AND '
		cQuery += ' "PUB"."pre-con-nf"."cd-serie-nf" = "PUB"."nota-fiscal-tr"."cd-serie" AND '
		cQuery += ' "PUB"."pre-con-nf"."nr-nf" = "PUB"."nota-fiscal-tr"."nr-nf" '
		cQuery += ' WHERE "PUB"."movct-tr"."nr-transacao" >= ' + SIMPLES + '300' + SIMPLES
		cQuery += ' AND "PUB"."movct-tr"."nr-transacao" <= ' + SIMPLES + '309' + SIMPLES
		cQuery += ' AND "PUB"."nota-fiscal-tr"."dt-emissao" >= ' + SIMPLES + convDt(dDataIni) + SIMPLES
		cQuery += ' AND "PUB"."nota-fiscal-tr"."dt-emissao" <= ' + SIMPLES + convDt(dDataFim) + SIMPLES
	ElseIf cTipo == "Doc"
		cQuery := 'SELECT TO_CHAR("PUB"."MOVCT-TR"."dt-movimento", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') DTMOVIMENT, '
		cQuery += '"PUB"."MOVCT-TR"."cod-estabel" CODESTABEL, '
		cQuery += '"PUB"."MOVCT-TR"."tp-docto" TPDOCTO, '
		cQuery += '"PUB"."MOVCT-TR"."nr-docto" NRDOCTO, '
		cQuery += '"PUB"."MOVCT-TR"."cd-serie" CDSERIE, '
		cQuery += '"PUB"."MOVCT-TR"."cnpj-emissor" CNPJEMISSo, '
		cQuery += '"PUB"."MOVCT-TR"."conta-credito" CONTACREDI, '
		cQuery += '"PUB"."MOVCT-TR"."conta-debito" CONTADEBIT, '
		cQuery += 'TO_CHAR("PUB"."MOVCT-TR"."dt-emissao", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') DTEMISSAO, '
		cQuery += 'TO_CHAR("PUB"."MOVCT-TR"."dt-movimento", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') DTMOVIMENT, '
		cQuery += '"PUB"."MOVCT-TR"."id-demonstrativo" IDDEMONSTR, '
		cQuery += '"PUB"."MOVCT-TR"."id-tipo-movto" IDTIPOMOVT, '
		cQuery += '"PUB"."MOVCT-TR"."nr-sequencia" NRSEQUENCI, '
		cQuery += '"PUB"."MOVCT-TR"."nr-transacao" NRTRANSACA, '
		cQuery += '"PUB"."MOVCT-TR"."vl-movimento" VLMOVIMENT, '
		cQuery += '"PUB"."MOVCT-TR"."id-contabilizacao" IDCONTABIL, '
		cQuery += '"PUB"."MOVCT-TR"."char-1"char1, '
		cQuery += '"PUB"."MOVCT-TR"."char-2" char2 '
		cQuery += 'FROM "PUB"."MOVCT-TR" '
		cQuery += 'INNER JOIN "PUB"."docto-frete-nf" ON '
		cQuery += '"PUB"."movct-tr"."tp-docto" = "PUB"."docto-frete-nf"."id-tp-docto" AND '
		cQuery += '"PUB"."movct-tr"."cnpj-emissor" = "PUB"."docto-frete-nf"."cnpj-emit" AND '
		cQuery += '"PUB"."movct-tr"."cd-serie" = "PUB"."docto-frete-nf"."serie" AND '
		cQuery += '"PUB"."movct-tr"."nr-docto" = "PUB"."docto-frete-nf"."nr-documento"AND '
		cQuery += '"PUB"."movct-tr"."dt-emissao" = "PUB"."docto-frete-nf"."dt-emissao-docto" '
		cQuery += 'INNER JOIN "PUB"."nota-fiscal-tr" ON '
		cQuery += '"PUB"."docto-frete-nf"."cgc-rem" = "PUB"."nota-fiscal-tr"."cgc-rem" AND '
		cQuery += '"PUB"."docto-frete-nf"."cd-serie" = "PUB"."nota-fiscal-tr"."cd-serie" AND '
		cQuery += '"PUB"."docto-frete-nf"."nr-nf" = "PUB"."nota-fiscal-tr"."nr-nf" '
		cQuery += ' WHERE ("PUB"."movct-tr"."nr-transacao" >= ' + SIMPLES + '310' + SIMPLES
		cQuery += ' AND "PUB"."movct-tr"."nr-transacao" <= ' + SIMPLES + '314' + SIMPLES + ')'
		cQuery += ' AND ("PUB"."nota-fiscal-tr"."dt-emissao" >= ' + SIMPLES + convDt(dDataIni) + SIMPLES
		cQuery += ' AND "PUB"."nota-fiscal-tr"."dt-emissao" <= ' + SIMPLES + convDt(dDataFim) + SIMPLES + ')'
	ElseIf cTipo == "Con"
		cQuery := 'SELECT TO_CHAR("PUB"."MOVCT-TR"."dt-movimento", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') DTMOVIMENT,'
		cQuery += ' "PUB"."MOVCT-TR"."cod-estabel" CODESTABEL,'
		cQuery += ' "PUB"."MOVCT-TR"."tp-docto" TPDOCTO, "PUB"."MOVCT-TR"."conta-debito" CONTADEBIT,'
		cQuery += ' "PUB"."MOVCT-TR"."nr-docto" NRDOCTO, "PUB"."MOVCT-TR"."conta-credito" CONTACREDI,'
		cQuery += ' "PUB"."MOVCT-TR"."cd-serie" CDSERIE, "PUB"."MOVCT-TR"."cnpj-emissor" CNPJEMISSo,'
		cQuery += ' TO_CHAR( "PUB"."MOVCT-TR"."dt-emissao", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') DTEMISSAO,'
		cQuery += ' TO_CHAR( "PUB"."MOVCT-TR"."dt-movimento", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') DTMOVIMENT,'
		cQuery += ' "PUB"."MOVCT-TR"."id-demonstrativo" IDDEMONSTR, "PUB"."MOVCT-TR"."id-contabilizacao" IDCONTABIL,'
		cQuery += ' "PUB"."MOVCT-TR"."id-tipo-movto" IDTIPOMOVT, "PUB"."MOVCT-TR"."vl-movimento" VLMOVIMENT, '
		cQuery += ' "PUB"."MOVCT-TR"."nr-sequencia" NRSEQUENCI, "PUB"."MOVCT-TR"."char-1" char1,'
		cQuery += ' "PUB"."MOVCT-TR"."nr-transacao" NRTRANSACA, "PUB"."MOVCT-TR"."char-2" char2 '
		cQuery += ' FROM "PUB"."MOVCT-TR" '
		cQuery += ' INNER JOIN "PUB"."mov-con-terc" ON'
		cQuery += ' "PUB"."movct-tr"."cod-estabel" = "PUB"."mov-con-terc"."cod-estabel" AND'
		cQuery += ' "PUB"."movct-tr"."nr-docto" = "PUB"."mov-con-terc"."nr-contrato" '
		cQuery += ' INNER JOIN "PUB"."romaneio" ON '
		cQuery += ' "PUB"."mov-con-terc"."cod-estabel" = "PUB"."romaneio"."cod-estabel" AND'
		cQuery += ' "PUB"."mov-con-terc"."nr-documento" = "PUB"."romaneio"."nr-romaneio" '
		cQuery += ' INNER JOIN "PUB"."romaneio-docto" ON '
		cQuery += ' "PUB"."romaneio"."cod-estabel" = "PUB"."romaneio-docto"."cod-estabel" AND'
		cQuery += ' "PUB"."romaneio"."nr-romaneio" = "PUB"."romaneio-docto"."nr-romaneio" '
		cQuery += ' INNER JOIN "PUB"."nota-fiscal-tr" ON '
		cQuery += ' "PUB"."romaneio-docto"."cgc-rem" = "PUB"."nota-fiscal-tr"."cgc-rem" AND'
		cQuery += ' "PUB"."romaneio-docto"."cd-serie" = "PUB"."nota-fiscal-tr"."cd-serie" AND'
		cQuery += ' "PUB"."romaneio-docto"."nr-docto" = "PUB"."nota-fiscal-tr"."nr-nf"'
		cQuery += ' WHERE "PUB"."movct-tr"."nr-transacao" >= ' + SIMPLES + '100' + SIMPLES
		cQuery += ' AND "PUB"."movct-tr"."nr-transacao" <= ' + SIMPLES + '130' + SIMPLES
		cQuery += ' AND "PUB"."nota-fiscal-tr"."dt-emissao" >= ' + SIMPLES + convDt(dDataIni) + SIMPLES
		cQuery += ' AND "PUB"."nota-fiscal-tr"."dt-emissao" <= ' + SIMPLES + convDt(dDataFim) + SIMPLES
	EndIf

	////conout( Time() + " - " + 'select progress' + cQuery)
	ConvLog:Add( Time() + " - " +  STR0088 ) //"Query SQL para obtenção dos dados:"
	ConvLog:Add( Time() + " - " +  Space(4) + cQuery )

	oDBCnx:NewAlias( cQuery, cAlias )
	If oDBCnx:HasError()
		cMsg  := STR0089 + AllTrim( Str( oDBCnx:SqlError() ) ) + ']' + ' Message: [' + AllTrim( oDBCnx:ErrorMessage() ) + ']
		//"Erro na selecao dos dados - Erro: ["
		ConvLog:Add( Time() + " - " +  cMsg )
		MsgStop( cMsg )
	EndIf

Return Nil

Static Function convDt(dData)

	Local cData := ""
	Local xAux1 := ""
	Local xAux2 := ""
	Local xAux3 := ""

	If ValType(dData) == 'D'
		dData := DtoS(dData)
	EndIf

	xAux1 := SubStr(dData, 5, 2)
	xAux2 := SubStr(dData, 7, 2)
	xAux3 := SubStr(dData, 1, 4)

	cData := xAux1 + "/" + xAux2  + "/" + xAux3

Return cData

Static Function readDtRom( cNomeTab, aCampos, oDBCnx )

	Local cQuery := ""
	Local cMsg   := ""

	//cQuery := 'SELECT '
	//aEval( aCampos , {|x| cQuery += DUPLAS + "PUB" + DUPLAS + "." + DUPLAS + "romaneio" + DUPLAS + "." + getSQLField(x) } )
	//cQuery := Left( cQuery, Len( cQuery ) - 1 )
	cQuery := ' SELECT "PUB"."ROMANEIO"."cd-motorista" cdmotorist, "PUB"."ROMANEIO"."ds-placa-1" dsplaca1, "PUB"."ROMANEIO"."ds-placa-2" dsplaca2,'
	cQuery += ' "PUB"."ROMANEIO"."ds-placa-3" dsplaca3, "PUB"."ROMANEIO"."ds-placa-emb" dsplacaemb, "PUB"."ROMANEIO"."cd-produto-trc" cdprodutot,'
	cQuery += ' "PUB"."ROMANEIO"."cd-tipo-veiculo" cdtipoveic, "PUB"."ROMANEIO"."cd-tp-operacao" cdtpoperac, "PUB"."ROMANEIO"."cod-transp" codtransp,'
	cQuery += ' TO_CHAR("PUB"."ROMANEIO"."dt-saida",' + SIMPLES + 'yyyymmdd' + SIMPLES + ') dtsaida, "PUB"."ROMANEIO"."hr-criacao" hrcriacao, "PUB"."ROMANEIO"."hr-saida" hrsaida,'
	cQuery += ' "PUB"."ROMANEIO"."id-calculado" idcalculad, "PUB"."ROMANEIO"."id-origem" idorigem, "PUB"."ROMANEIO"."id-situacao-emb" TUACAOEMB,'
	cQuery += ' "PUB"."ROMANEIO"."nm-usuario-criacao" NMUSUARIOC, "PUB"."ROMANEIO"."nr-km-chegada" nrkmchegad, "PUB"."ROMANEIO"."val-prioridade" valpriorid,'
	cQuery += ' "PUB"."ROMANEIO"."log-1" log1, "PUB"."ROMANEIO"."nr-romaneio" nrromaneio, "PUB"."ROMANEIO"."cod-estabel" codestabel, TO_CHAR("PUB"."ROMANEIO"."dt-criacao",' + SIMPLES + 'yyyymmdd' + SIMPLES + ') dtcriacao,'
	cQuery += ' "PUB"."ROMANEIO"."ds-motorista-emb" dsmotorist,'
	cQuery += ' "PUB"."romaneio-docto"."cgc-rem" cgcrem, "PUB"."romaneio-docto"."cd-serie" cdserie, "PUB"."romaneio-docto"."nr-docto" nrdocto'
	cQuery += ' FROM "PUB"."romaneio" INNER JOIN "PUB"."romaneio-docto" ON'
	cQuery += ' "PUB"."romaneio"."cod-estabel" = "PUB"."romaneio-docto"."cod-estabel" '
	cQuery += ' AND "PUB"."romaneio"."nr-romaneio" = "PUB"."romaneio-docto"."nr-romaneio" '
	cQuery += ' INNER JOIN "PUB"."nota-fiscal-tr" ON'
	cQuery += ' "PUB"."romaneio-docto"."cgc-rem" = "PUB"."nota-fiscal-tr"."cgc-rem"'
	cQuery += ' AND "PUB"."romaneio-docto"."cd-serie" = "PUB"."nota-fiscal-tr"."cd-serie"'
	cQuery += ' AND "PUB"."romaneio-docto"."nr-docto" = "PUB"."nota-fiscal-tr"."nr-nf"'
	cQuery += ' WHERE "PUB"."nota-fiscal-tr"."dt-emissao" >= ' + SIMPLES + convDt(dDataIni) + SIMPLES
	cQuery += ' AND "PUB"."nota-fiscal-tr"."dt-emissao" <= ' + SIMPLES + convDt(dDataFim) + SIMPLES

	ConvLog:Add( Time() + " - " +  STR0088 ) //"Query SQL para obtenção dos dados:"
	ConvLog:Add( Time() + " - " +  Space(4) + cQuery )

	oDBCnx:NewAlias( cQuery, cAlias )
	If oDBCnx:HasError()
		cMsg  := STR0089 + AllTrim( Str( oDBCnx:SqlError() ) ) + ']' + ' Message: [' + AllTrim( oDBCnx:ErrorMessage() ) + ']
		//"Erro na selecao dos dados - Erro: ["
		ConvLog:Add( Time() + " - " +  cMsg )
		MsgStop( cMsg )
	EndIf

Return NIL

Static Function ReadDtRomA( cNomeTab, aCampos, oDBCnx )

	Local cQuery := ""
	Local cMsg   := ""

	cQuery := 'SELECT DISTINCT "PUB"."romaneio-ajuste"."cod-estabel" cod_estabe, "PUB"."romaneio-ajuste"."nr-romaneio" nr_romanei,'
	cQuery += ' "PUB"."romaneio-ajuste"."hr-ajuste" hr_ajuste, "PUB"."romaneio-ajuste"."hr-aprov-reprov" hr_aprov_r,'
	cQuery += ' "PUB"."romaneio-ajuste"."user-aprov-reprov" user_aprov_, "PUB"."romaneio-ajuste"."cod-transp" cod_transp,'
	cQuery += ' "PUB"."romaneio-ajuste"."user-ajuste" user_ajust, "PUB"."romaneio-ajuste"."val-frete" val_frete, '
	cQuery += ' "PUB"."romaneio-ajuste"."id-situacao" id_situaca,'
	cQuery += ' TO_CHAR("PUB"."romaneio-ajuste"."dt-aprov-reprov", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') dt_aprov_r, TO_CHAR("PUB"."romaneio-ajuste"."dt-ajuste", ' + SIMPLES + 'yyyymmdd' + SIMPLES + ') dt_ajuste, '
	cQuery += ' "PUB"."romaneio-ajuste"."char-1" char_1, "PUB"."romaneio-ajuste"."val-ajuste" val_ajuste'
	cQuery += ' FROM "PUB"."romaneio-ajuste"'
	cQuery += ' INNER JOIN "PUB"."romaneio-docto" ON'
	cQuery += ' "PUB"."romaneio-ajuste"."cod-estabel" = "PUB"."romaneio-docto"."cod-estabel" AND'
	cQuery += ' "PUB"."romaneio-ajuste"."nr-romaneio" = "PUB"."romaneio-docto"."nr-romaneio" '
	cQuery += ' INNER JOIN "PUB"."nota-fiscal-tr" ON'
	cQuery += ' "PUB"."romaneio-docto"."cgc-rem" = "PUB"."nota-fiscal-tr"."cgc-rem" AND '
	cQuery += ' "PUB"."romaneio-docto"."cd-serie" = "PUB"."nota-fiscal-tr"."cd-serie" AND '
	cQuery += ' "PUB"."romaneio-docto"."nr-docto" = "PUB"."nota-fiscal-tr"."nr-nf"'
	cQuery += ' WHERE "PUB"."nota-fiscal-tr"."dt-emissao" >= ' + SIMPLES + convDt(dDataIni) + SIMPLES
	cQuery += ' AND "PUB"."nota-fiscal-tr"."dt-emissao" <= ' + SIMPLES + convDt(dDataFim) + SIMPLES

	////conout( Time() + " - " + 'select progress' + cQuery)

	ConvLog:Add( Time() + " - " +  STR0088 ) //"Query SQL para obtenção dos dados:"
	ConvLog:Add( Time() + " - " +  Space(4) + cQuery )

	oDBCnx:NewAlias( cQuery, cAlias )
	If oDBCnx:HasError()
		cMsg  := STR0089 + AllTrim( Str( oDBCnx:SqlError() ) ) + ']' + ' Message: [' + AllTrim( oDBCnx:ErrorMessage() ) + ']
		//"Erro na selecao dos dados - Erro: ["
		ConvLog:Add( Time() + " - " +  cMsg )
		MsgStop( cMsg )
	EndIf

Return NIL


Static Function readDataPrec( cNomeTab, aCampos, oDBCnx )

	Local cQuery := ""
	Local cMsg   := ""

	////conout( Time() + " - " + 'readData ' + cNomeTab )

	cQuery := 'SELECT '
	aEval( aCampos , {|x| cQuery += getSQLField(x) } )
	cQuery := Left( cQuery, Len( cQuery ) - 1 )
	cQuery += ' FROM "PUB"."' + cNomeTab + '"'
	cQuery += ' WHERE "PUB"."' + cNomeTab + '"."cod-estabel" = ' + SIMPLES + cCodEstabC + SIMPLES
	cQuery += ' AND "PUB"."' + cNomeTab + '"."nr-calculo" = ' + Str(cNrCalcCal)
	cQuery += ' AND "PUB"."' + cNomeTab + '"."cd-serie" = ' + SIMPLES + cSerieCalc + SIMPLES

	////conout( Time() + " - " + 'select progress' + cQuery)
	ConvLog:Add( Time() + " - " +  STR0088 ) //"Query SQL para obtenção dos dados:"
	ConvLog:Add( Time() + " - " +  Space(4) + cQuery )

	oDBCnx:NewAlias( cQuery, cAlias )
	If oDBCnx:HasError()
		cMsg  := STR0089 + AllTrim( Str( oDBCnx:SqlError() ) ) + ']' + ' Message: [' + AllTrim( oDBCnx:ErrorMessage() ) + ']
		//"Erro na selecao dos dados - Erro: ["
		ConvLog:Add( Time() + " - " +  cMsg )
		MsgStop( cMsg )
	EndIf

Return NIL
/*----------------------------------------------------------------------------
Carrega os dados da tabela do TMS 4.01 para uso no Frete Embarcador - Não usado - Apenas consulta
----------------------------------------------------------------------------*/
	//Função que faz a query para carregar as informações da tabela do TMS.
	//Alteração para que no próprio SQL seja feita a restrição para trazer
	//apenas as informaçoes da nota que está sendo gravada.

/*Static Function readDataNf( cNomeTab, aCampos, oDBCnx )

Local cQuery := ""
Local cMsg   := ""

////conout( Time() + " - " + 'readData ' + cNomeTab )

cQuery := 'SELECT '
aEval( aCampos , {|x| cQuery += getSQLField(x) } )
cQuery := Left( cQuery, Len( cQuery ) - 1 )
cQuery += ' FROM "PUB"."' + cNomeTab + '"'
cQuery += ' WHERE "PUB"."' + cNomeTab + '"."cgc-rem" = ' + cCgcRemNf
cQuery += ' AND "PUB"."' + cNomeTab + '"."nr-nf" = ' + cNrDcNf
cQuery += ' AND "PUB"."' + cNomeTab + '"."cd-serie" = ' + SIMPLES + Alltrim(cSerDcRom) + SIMPLES

////conout( Time() + " - " + 'select progress' + cQuery)


	ConvLog:Add( Time() + " - " +  STR0088 ) //"Query SQL para obtenção dos dados:"
	ConvLog:Add( Time() + " - " +  Space(4) + cQuery )
EndIf

oDBCnx:NewAlias( cQuery, cAlias )
If oDBCnx:HasError()
	cMsg  := STR0089 + AllTrim( Str( oDBCnx:SqlError() ) ) + ']' + ' Message: [' + AllTrim( oDBCnx:ErrorMessage() ) + ']
	//"Erro na selecao dos dados - Erro: ["

		ConvLog:Add( Time() + " - " +  cMsg )
	EndIf
	MsgStop( cMsg )
EndIf

Return NIL*/

/*----------------------------------------------------------------------------
Carrega os dados da tabela do TMS 4.01 para uso no Frete Embarcador - Não usado - Apenas consulta
----------------------------------------------------------------------------*/
	//Função que faz a query para carregar as informações da tabela do TMS.
	//Alteração para que no próprio SQL seja feita a restrição para trazer
	//apenas as informaçoes da nota que está sendo gravada.

/*Static Function readDataNC( cNomeTab, aCampos, oDBCnx )

Local cQuery := ""
Local cMsg   := ""
Local cCgcNfCal2 := ""
Local nPos

nPos := aScan( aEmitentetr, {|x| x[2] == Alltrim( cCgcNfCalc ) } )
If !Empty(nPos) .Or. nPos <> 0
	cCgcNfCal2 := aEmitentetr[nPos][1]
EndIf

////conout( Time() + " - " + 'readData ' + cNomeTab )

cQuery := 'SELECT '
aEval( aCampos , {|x| cQuery += getSQLField(x) } )
cQuery := Left( cQuery, Len( cQuery ) - 1 )
cQuery += ' FROM "PUB"."' + cNomeTab + '"'
cQuery += ' WHERE "PUB"."' + cNomeTab + '"."cgc-rem" = ' + cCgcNfCal2
//cQuery += ' AND "PUB"."' + cNomeTab + '"."nr-nf" = ' + cNrDcNf
//cQuery += ' AND "PUB"."' + cNomeTab + '"."cd-serie" = ' + SIMPLES + Alltrim(cSerDcRom) + SIMPLES

////conout( Time() + " - " + 'select progress' + cQuery)


	ConvLog:Add( Time() + " - " +  STR0088 ) //"Query SQL para obtenção dos dados:"
	ConvLog:Add( Time() + " - " +  Space(4) + cQuery )
EndIf

oDBCnx:NewAlias( cQuery, cAlias )
If oDBCnx:HasError()
	cMsg  := STR0089 + AllTrim( Str( oDBCnx:SqlError() ) ) + ']' + ' Message: [' + AllTrim( oDBCnx:ErrorMessage() ) + ']
	//"Erro na selecao dos dados - Erro: ["

		ConvLog:Add( Time() + " - " +  cMsg )
	EndIf
	MsgStop( cMsg )
EndIf

Return NIL*/

/*Static Function readDataRo( cNomeTab, aCampos, oDBCnx )
 - Não usado - Apenas consulta

Local cQuery := ""
Local cMsg   := ""

////conout( Time() + " - " + 'readData ' + cNomeTab )

cQuery := 'SELECT '
aEval( aCampos , {|x| cQuery += getSQLField(x) } )
cQuery := Left( cQuery, Len( cQuery ) - 1 )
cQuery += ' FROM "PUB"."' + cNomeTab + '"'
cQuery += ' WHERE "PUB"."' + cNomeTab + '"."cgc-rem" = ' + cCgcRemNf
cQuery += ' AND "PUB"."' + cNomeTab + '"."nr-docto" = ' + cNrDcNf
cQuery += ' AND "PUB"."' + cNomeTab + '"."cd-serie" = ' + SIMPLES + Alltrim(cSerDcRom) + SIMPLES

////conout( Time() + " - " + 'select progress' + cQuery)


	ConvLog:Add( Time() + " - " +  STR0088 ) //"Query SQL para obtenção dos dados:"
	ConvLog:Add( Time() + " - " +  Space(4) + cQuery )
EndIf

oDBCnx:NewAlias( cQuery, cAlias )
If oDBCnx:HasError()
	cMsg  := STR0089 + AllTrim( Str( oDBCnx:SqlError() ) ) + ']' + ' Message: [' + AllTrim( oDBCnx:ErrorMessage() ) + ']
	//"Erro na selecao dos dados - Erro: ["

		ConvLog:Add( Time() + " - " +  cMsg )
	EndIf
	MsgStop( cMsg )
EndIf

Return NIL*/

/*Static Function readDataDocF( cNomeTab, aCampos, oDBCnx )
 - Não usado - Apenas consulta

Local cQuery := ""
Local cMsg   := ""

////conout( Time() + " - " + 'readData ' + cNomeTab )

cQuery := 'SELECT '
aEval( aCampos , {|x| cQuery += getSQLField(x) } )
cQuery := Left( cQuery, Len( cQuery ) - 1 )
cQuery += ' FROM "PUB"."' + cNomeTab + '"'
cQuery += ' WHERE "PUB"."' + cNomeTab + '"."nr-documento" = ' + cNrDocDf
cQuery += ' AND "PUB"."' + cNomeTab + '"."cnpj-emit" = ' + cCnpjEmitD
cQuery += ' AND "PUB"."' + cNomeTab + '"."id-tp-docto" = ' + Str(cIdTipoDf)
cQuery += ' AND "PUB"."' + cNomeTab + '"."serie" = ' + SIMPLES + cSerieDf + SIMPLES
//cQuery += ' AND "PUB"."' + cNomeTab + '"."dt-emissao-docto" = ' + dDtEmisDf

////conout( Time() + " - " + 'select progress' + cQuery)


	ConvLog:Add( Time() + " - " +  STR0088 ) //"Query SQL para obtenção dos dados:"
	ConvLog:Add( Time() + " - " +  Space(4) + cQuery )
EndIf

oDBCnx:NewAlias( cQuery, cAlias )
If oDBCnx:HasError()
	cMsg  := STR0089 + AllTrim( Str( oDBCnx:SqlError() ) ) + ']' + ' Message: [' + AllTrim( oDBCnx:ErrorMessage() ) + ']
	//"Erro na selecao dos dados - Erro: ["

		ConvLog:Add( Time() + " - " +  cMsg )
	EndIf
	MsgStop( cMsg )
EndIf

Return NIL*/

/*----------------------------------------------------------------------------
Retorna a string do campo para ser usada no comando SQL
----------------------------------------------------------------------------*/
Static Function getSQLField( aCampo )

	Local cAux
	Local cFormat := "'yyyymmdd'"

	////conout( Time() + " - " + 'getSQLField ')

	If !("cod-unid-negoc" $ aCampo[1])
		If aCampo[3] == "date"
			// O TopConnect não lê campos Date diretamente. É necessário converter para caracter usando a função SQL "TO_CHAR()"
			// Exemplo de resultado => TO_CHAR("dt-criacao",'yyyymmdd'),
			cAux := ( 'TO_CHAR("' + aCampo[1] + '",' + cFormat + ') ' + aCampo[2] + ',' )
		Else
			cAux := ( '"' + aCampo[1] + '" ' + aCampo[2] + ',' )
		EndIf
	Else
		cAux := ""
	Endif

Return cAux

//-------------------------------------------------------------------

/*/{Protheus.doc} GFEXCONV

Conversão de dados do TMS 4.01 para o Frete Embarcador

@author  Equipe Frete Embarcador
@since   19/01/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEXCONV()

	Local lConfigIp := .F.
	Local lZeraTab := .F. //Variável de controle da função ZeraTab().
	Private lGravaLog := .F. //Variável de Controle do Log do Programa.
	Private oDePara
	Private oPanelTop
	Private oPanelTpNf
	Private lCheckPar
	Private lCheckCad
	Private oPar
	Private oCad
	Private oHabLog
	Private lCheckHLog
	Private lCkTabFr
	Private lCkDocCa
	Private lCkRoman
	Private lCkCalcs
	Private oTabFr
	Private oDocCa
	Private oRoman
	Private oCalcs
	Private lCkDocFr
	Private lCkFatFr
	Private lCkPreFa
	Private lCkMovCt
	Private oDocFr
	Private oFatFr
	Private oPreFa
	Private oMovCt
	Private lCkOcorr
	Private lCkConTr
	Private oOcorr
	Private oConTr
	Private lCkIntErp
	Private lCkParVen
	Private lCkParCtFr
	Private lCkPConEmb
	Private lCkParTrib
	Private lCkParCont
	Private lCkCidTr
	Private lCkCdMot
	Private lCkCdEmb
	Private lCkMotOco
	Private lCkTpOco
	Private lCkTpMOco
	Private lCkCalCom
	Private lCkFxIr
	Private lCkGrCli
	Private lCkRegCep
	Private lCkRegCid
	Private lCkRegTr
	Private lCkTabIr
	Private lCkTpVei
	Private lCkUsuEst
	Private lCkCdVei
	Private lCkConEmi
	Private lCkTpNf
	Private lCkTpOp
	Private lCkTFProd
	Private lCkTfTpProd
	Private lCkUfTr
	Private lCkUfTrBrasil
	Private lCkEmitTr
	Private lCkEstTr
	Private lCkConCon
	Private lCkConEmb
	Private lCkTabSuf
	Private lCkProCli
	Private oBrwFil
	Private oBrwTpNf
	/*-- Variaveis com a data de inicio e fim das movimentações --*/
	Private dDataIni    := StoD("20120101")
	Private dDataFim    := StoD("20140101")
	/*-- Variaveis com a data de inicio e fim das tabelas de frete --*/
	Private dDataIniTF    := StoD("20120101")
	Private dDataFimTF    := StoD("20140101")
	Private cDocFrIcms  := Space(5)
	Private cDocFrIss   := Space(5)
	/*-------------------------------------------------------------*/
	/*- Variaveis dos componentes de frete da aba Tabela de Frete -*/
	Private cTrataDec   := Space(20)
	Private cPesoPedg   := Space(20)
	Private cCompFrMin  := Space(20)
	Private cCompImpo   := Space(20)
	Private cCompFrUn   := Space(20)
	Private cCompPcVl   := Space(20)
	Private cCompTxSf   := Space(20)
	Private cCompTxItr  := Space(20)
	Private cFrTpVl     := Space(20)
	Private cFrQtCalc   := Space(20)
	Private cCompEntr   := Space(20)
	Private cCompGrnt   := Space(20)
	Private cCompTxDe   := Space(20)
	Private cCompTxCrtc := Space(20)
	Private cCompTxCol  := Space(20)
	Private cCompGris   := Space(20)
	Private cCompPeda   := Space(20)
	Private cCompTxEnt  := Space(20)
	Private cCompTxPer  := Space(20)
	Private cCompVlVei  := Space(20)
	Private cCompOutro  := Space(20)
	/*-------------------------------------------------------------*/
	Private cF3 := "GVTFRT"
	Private oCombo1
	Private cCombo1
	Private aCmbItems := { STR0090 , STR0091 } //"1=Truncar"###"2=Arredondar"
	Private oCombo2
	Private cCombo2
	Private aCmbItems2 := { STR0092 , STR0093 } //"1=Negociação"###"2=Entrega"
	Private oCombo3
	Private cCombo3
	Private aCmbItems3 := { STR0094 , STR0095 } //"1=Maior Cálculo"###"2=Maior Tarifa"
	Private oCombo4
	Private cCombo4
	Private aCmbItems4 := { STR0096 , STR0097 } //"1=Um por Romaneio"###"2=Um por Entrega"
	Private aHeadBrwFil   := {}
	Private aHeadBrwUni   := {}
	Private aHeadBrwTpNf   := {}
	Private aColsUni      := {}	// Browse do de/para das unidades de medida
	Private aColsFil      := {}  // Browse do de/para das filiais/estabelecimentos
	Private aColsTpNf		:= {}  // Browse do de/para dos tipos de notas fiscais
	/*- Configurações de servidor e bancos do TMS -*/
	Private cServerIP 	:= ""
	Private cODBCC			:= ""
	Private cODBCM			:= ""
	Private cParamNF 		:= "0"
	
	/*---------------------------------------------*/
	//Setado diretamente no programa apenas para teste. Seta o nome dos componentes de frete no GFE.
	//os componentes já devem estar cadastrados no GFE.
	/*cCompFrMin  := "FRETE MINIMO     "
	cCompImpo   := "IMPOSTO          "
	cCompFrUn   := "FRETE UNIDADE    "
	cCompPcVl   := "FRETE VALOR      "
	cCompTxSf   := "TAXA SUFRAMA     "
	cCompTxItr  := "TAXA ITR         "
	cCompEntr   := "FRETE ENTREGA    "
	cCompGrnt   := "FRETE GARANTIA   "
	cCompTxDe   := "TAXA DESPACHO    "
	cCompTxCrtc := "TAXA CTRC        "
	cCompTxCol  := "TAXA COLETA      "
	cCompGris   := "TAXA GRIS        "
	cCompPeda   := "PEDAGIO          "
	cCompTxEnt  := "TAXA ENTREGA     "
	cCompTxPer  := "TAXA PERNOITE    "
	cCompVlVei  := "FRETE VEICULO    "
	cCompOutro  := "OUTROS VALORES   "
	cCompFrMin  := "FRETE-MIN-UNID   "
	cCompImpo   := "IMPOSTO          "
	cCompFrUn   := "UNIDADE          "
	cCompPcVl   := "333              "
	cCompTxSf   := "SUFRAMA          "
	cCompTxItr  := "ITR              "
	cCompEntr   := "VALOR-ENTREGA    "
	cCompGrnt   := "GARANTIA         "
	cCompTxDe   := "DESPACHO         "
	cCompTxCrtc := "CTRC             "
	cCompTxCol  := "COLETA           "
	cCompGris   := "GRIS             "
	cCompPeda   := "PEDAGIO          "
	cCompTxEnt  := "TAXA-ENTREGA     "
	cCompTxPer  := "PERNOITE         "
	cCompVlVei  := "VEICULO          "
	cCompOutro  := "OUTROS           "*/
	
	conout("GFEXCONV.Begin - " + DToC(Date()) + " - " + Time())

	//Chama a tela de configurações do servidor e bancos do TMS.
	lConfigIp := ConfigServidor()
	If lConfigIp == .F.
		Return
	EndIf

	//Cria o Ambiente
	//RpcSetType( 3 )
	//RpcSetEnv( "99", "01" )	// Empresa e filial onde serão importados os dados

	//Chama função para zerar os registros das tabelas
	lZeraTab := ZeraReg()
	If lZeraTab == .F.
		Return
	EndIf

	/* Faz a criação da tela principal do programa de conversão. */
	DEFINE MsDialog oDlg TITLE STR0098 FROM 200,200 TO 688,1272 PIXEL //"Programa de Conversão"

	aHeadBrwFil  := DefBrwFil()
	aHeadBrwUni  := DefBrwUni()
	aHeadBrwTpNf  := DefBrwTpDc()

	oPanel   := tPanel():New(8,100,"",oDlg,,,,,,160,60 )
	oPanelDp := tPanel():New(8,272,"",oDlg,,,,,,154,60 )
	oPanelFol := tPanel():New(70,10,"",oDlg,,,,,,519,158)

	oTFolder := TFolder():New( 01 ,01 ,{ "Parâmetros", "Cadastros", STR0100, STR0099 },,oPanelFol,,,,.T.,,518,156 ) //"Movimentação"###"Tabela de Frete"
	oPanel1 := tPanel():New(01,01,"",oTFolder:aDialogs[1],,,,,,510,140)
	oPanel2 := tPanel():New(01,01,"",oTFolder:aDialogs[2],,,,,,510,140)
	oPanel3 := tPanel():New(01,01,"",oTFolder:aDialogs[3],,,,,,510,140)
	oPanel4 := tPanel():New(01,01,"",oTFolder:aDialogs[4],,,,,,510,140)

	//---------------------------------------Agrupador Cadastro------------------------------------------------------
	oGroupCads := tGroup():New(5,10,30,70, "Geração de Log" ,oDlg,,CLR_BLACK,.T.) //"Log"
	oHabLog := TCheckBox():Create( oDlg,{|u|if( pcount()>0,lCheckHLog:=u,lCheckHLog)},15,22, "Habilitar" ,160,12,,,,,,,,.T.,,,) //Habilita Gravação de Log.

	//------------------------------ Aba Parâmetros ---------------------------------
	@ 10 , 10  Say "Selecione os Parâmetros que serão convertidos para o GFE" Of oPanel1 COLOR CLR_BLACK Pixel
	oIntERP := TCheckBox():Create( oPanel1,{|u|if( pcount()>0,lCkIntErp:=u,lCkIntErp)},23,10, "integracao-erp" ,75,12,,,,,,,,.T.,,,)
	oParVen := TCheckBox():Create( oPanel1,{|u|if( pcount()>0,lCkParVen:=u,lCkParVen)},33,10, "param-vendas" ,75,12,,,,,,,,.T.,,,)
	oParCtFr := TCheckBox():Create( oPanel1,{|u|if( pcount()>0,lCkParCtFr:=u,lCkParCtFr)},43,10, "param-ctrl-frete" ,75,12,,,,,,,,.T.,,,)
	oParConEmb := TCheckBox():Create( oPanel1,{|u|if( pcount()>0,lCkPConEmb:=u,lCkPConEmb)},53,10, "param-contab-emb" ,75,12,,,,,,,,.T.,,,)
	oParTrib := TCheckBox():Create( oPanel1,{|u|if( pcount()>0,lCkParTrib:=u,lCkParTrib)},63,10, "param-tributacao" ,75,12,,,,,,,,.T.,,,)
	oParCont := TCheckBox():Create( oPanel1,{|u|if( pcount()>0,lCkParCont:=u,lCkParCont)},73,10, "param-contrato" ,75,12,,,,,,,,.T.,,,)

	//------------------------------------- Aba Cadastros ----------------------------------------
	@ 10 , 10  Say "Selecione os Cadastros que serão convertidos para o GFE" Of oPanel2 COLOR CLR_BLACK Pixel
	oUfTr := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkUfTr:=u,lCkUfTr)},23,10, "uf-tr" ,75,12,,,,,,,,.T.,,,)
	oUfTrBrasil := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkUfTrBrasil:=u,lCkUfTrBrasil)},23,40, "Apenas Brasil" ,75,12,,,,,,,,.T.,,,)
	oCidTr := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkCidTr:=u,lCkCidTr)},33,10, "cidade-tr" ,75,12,,,,,,,,.T.,,,)
	oRegCep := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkRegCep:=u,lCkRegCep)},43,10, "regiao-cep" ,75,12,,,,,,,,.T.,,,)
	oRegCid := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkRegCid:=u,lCkRegCid)},53,10, "regiao-cidade" ,75,12,,,,,,,,.T.,,,)
	oRegTr := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkRegTr:=u,lCkRegTr)},63,10, "regiao-tr" ,75,12,,,,,,,,.T.,,,)
	oConEmi := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkConEmi:=u,lCkConEmi)},73,10, "cont-emit-tr" ,75,12,,,,,,,,.T.,,,)
	oGrCli := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkGrCli:=u,lCkGrCli)},83,10, "gr-cli-t" ,75,12,,,,,,,,.T.,,,)
	oEmitTr := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkEmitTr:=u,lCkEmitTr)},93,10, "emitente-tr" ,75,12,,,,,,,,.T.,,,)
	oEstTr := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkEstTr:=u,lCkEstTr)},103,10, "estabelec-tr" ,75,12,,,,,,,,.T.,,,)
	oUsuEst := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkUsuEst:=u,lCkUsuEst)},113,10, "usuario-estabel" ,75,12,,,,,,,,.T.,,,)
	oCalCom := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkCalCom:=u,lCkCalCom)},23,92, "calen-coml-tr" ,75,12,,,,,,,,.T.,,,)
	oFxIr := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkFxIr:=u,lCkFxIr)},33,92, "faixas-ir" ,75,12,,,,,,,,.T.,,,)
	oTabIr := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkTabIr:=u,lCkTabIr)},43,92, "tabela-ir" ,75,12,,,,,,,,.T.,,,)
	oConCon := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkConCon:=u,lCkConCon)},53,92, "conta-contab-tr" ,75,12,,,,,,,,.T.,,,)
	oConEmb := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkConEmb:=u,lCkConEmb)},63,92, "conta-embarc" ,75,12,,,,,,,,.T.,,,)
	oTabSuf := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkTabSuf:=u,lCkTabSuf)},73,92, "tab-suframa" ,75,12,,,,,,,,.T.,,,)
	oCdMot := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkCdMot:=u,lCkCdMot)},83,92, "motorista" ,75,12,,,,,,,,.T.,,,)
	oTpVei := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkTpVei:=u,lCkTpVei)},93,92, "tipo-veiculo" ,75,12,,,,,,,,.T.,,,)
	oCdVei := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkCdVei:=u,lCkCdVei)},103,92, "veiculo" ,75,12,,,,,,,,.T.,,,)
	oTpOp := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkTpOp:=u,lCkTpOp)},113,92, "tipo-operacao" ,75,12,,,,,,,,.T.,,,)
	oCdEmb := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkCdEmb:=u,lCkCdEmb)},23,185, "embalagem" ,75,12,,,,,,,,.T.,,,)
	oProdCli := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkProCli:=u,lCkProCli)},33,185, "prod-cliente",75,12,,,,,,,,.T.,,,)
	oTpNf := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkTpNf:=u,lCkTpNf)},43,185, "tipo-nf" ,75,12,,,,,,,,.T.,,,)
	oTFProd := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkTFProd:=u,lCkTFProd)},53,185, "tf-produto" ,75,12,,,,,,,,.T.,,,)
	oTfTpProd := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkTfTpProd:=u,lCkTfTpProd)},63,185, "tf-tp-produto" ,75,12,,,,,,,,.T.,,,)
	oMotOco := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkMotOco:=u,lCkMotOco)},73,185, "mot-ocor " ,75,12,,,,,,,,.T.,,,)
	oTpOco := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkTpOco:=u,lCkTpOco)},83,185, "tipo-ocorrencia" ,75,12,,,,,,,,.T.,,,)
	oTpMOco := TCheckBox():Create( oPanel2,{|u|if( pcount()>0,lCkTpMOco:=u,lCkTpMOco)},93,185, "tp-mot-ocor" ,75,12,,,,,,,,.T.,,,)

	//---------------------------------------------Agrupador Tabela de Frete---------------------------------------------------

	oTabFr := TCheckBox():Create( oPanel3,{|u|if( pcount()>0,lCkTabFr:=u,lCkTabFr)},5,10, "Importar Tabela de Frete? " ,75,12,,{||},,,,,,.T.,,,)

	@ 16 , 10  Say "Período de Conversão da Tabela de Frete: " Of oPanel3 COLOR CLR_BLACK Pixel //"Período de Conversão: "
	@ 16 , 130  MsGet dDataIniTF When .T. SIZE 50,7 PIXEL OF oPanel3
	@ 14 , 200 MsGet dDataFimTF When .T. SIZE 50,7 PIXEL OF oPanel3

	@ 31  , 10 Say STR0126 Of oPanel3 COLOR CLR_BLACK Pixel //"Fr. Viagem - Tipo Valor: "
	cCombo3 := aCmbItems3[1]
	oCombo3 := tComboBox():New(29,74,{|u|if(PCount()>0,cCombo3:=u,cCombo3)},aCmbItems3,60,20,oPanel3,,,,,,.T.,,,,{||},,,,,'cCombo1')
	@ 44  , 10 Say STR0127 Of oPanel3 COLOR CLR_BLACK Pixel //"Fr. Viagem - Qtdo Cálculo:"
	cCombo4 := aCmbItems4[1]
	oCombo4 := tComboBox():New(42,74,{|u|if(PCount()>0,cCombo4:=u,cCombo4)},aCmbItems4,60,20,oPanel3,,,,,,.T.,,,,{||},,,,,'cCombo1')
	@ 33 , 173 Say "Comp. Outros: " Of oPanel3 COLOR CLR_BLACK Pixel
	@ 31 , 238 MsGet cCompOutro When .T. SIZE 100,7 Picture "@!" PIXEL OF oPanel3 F3 "GV2FRT"  VALID ValidComp( cCompOutro , "CompOutro" )

	@ 59  , 10 Say STR0120 Of oPanel3 COLOR CLR_BLACK Pixel //"Comp. Frete Mínimo: "
	@ 57  , 65 MsGet cCompFrMin When .T. SIZE 100,7 Picture "@!" PIXEL OF oPanel3 F3 "GV2FRT" VALID ValidComp( cCompFrMin )
	@ 72  , 10 Say STR0121 Of oPanel3 COLOR CLR_BLACK Pixel //"Comp. Imposto: "
	@ 70  , 65 MsGet cCompImpo  When .T. SIZE 100,7 Picture "@!" PIXEL OF oPanel3 F3 "GV2FRT" VALID ValidComp( cCompImpo )
	@ 85  , 10 Say STR0122 Of oPanel3 COLOR CLR_BLACK Pixel //"Comp. Frete Unidade: "
	@ 83  , 65 MsGet cCompFrUn  When .T. SIZE 100,7 Picture "@!" PIXEL OF oPanel3 F3 "GV2FRT" VALID ValidComp( cCompFrUn  , "CompFrUn"  )
	@ 98  , 10 Say STR0123 Of oPanel3 COLOR CLR_BLACK Pixel //"Comp. % Frete Valor: "
	@ 96  , 65 MsGet cCompPcVl  When .T. SIZE 100,7 Picture "@!" PIXEL OF oPanel3 F3 "GV2FRT" VALID ValidComp( cCompPcVl  , "CompPcVl"  )
	@ 111 , 10 Say STR0124 Of oPanel3 COLOR CLR_BLACK Pixel //"Comp. Taxa Suframa: "
	@ 109 , 65 MsGet cCompTxSf  When .T. SIZE 100,7 Picture "@!" PIXEL OF oPanel3 F3 "GV2FRT" VALID ValidComp( cCompTxSf  , "CompTxSf"  )
	@ 124 , 10 Say STR0125 Of oPanel3 COLOR CLR_BLACK Pixel //"Comp. Taxa ITR: "
	@ 122 , 65 MsGet cCompTxItr When .T. SIZE 100,7 Picture "@!" PIXEL OF oPanel3 F3 "GV2FRT" VALID ValidComp( cCompTxItr , "CompTxItr" )

	@ 59  , 173 Say STR0128 Of oPanel3 COLOR CLR_BLACK Pixel //"Comp. Entrega: "
	@ 57  , 238 MsGet cCompEntr   When .T. SIZE 100,7 Picture "@!" PIXEL OF oPanel3 F3 "GV2FRT" VALID ValidComp( cCompEntr )
	@ 72  , 173 Say STR0129 Of oPanel3 COLOR CLR_BLACK Pixel //"Comp. Garantia: "
	@ 70  , 238 MsGet cCompGrnt   When .T. SIZE 100,7 Picture "@!" PIXEL OF oPanel3 F3 "GV2FRT" VALID ValidComp( cCompGrnt )
	@ 85  , 173 Say STR0130 Of oPanel3 COLOR CLR_BLACK Pixel //"Comp. Taxa Despacho: "
	@ 83  , 238 MsGet cCompTxDe   When .T. SIZE 100,7 Picture "@!" PIXEL OF oPanel3 F3 "GV2FRT" VALID ValidComp( cCompTxDe   , "CompTxDe"   )
	@ 98  , 173 Say STR0131 Of oPanel3 COLOR CLR_BLACK Pixel //"Comp. Taxa CTRC: "
	@ 96  , 238 MsGet cCompTxCrtc When .T. SIZE 100,7 Picture "@!" PIXEL OF oPanel3 F3 "GV2FRT" VALID ValidComp( cCompTxCrtc , "CompTxCrtc" )
	@ 111 , 173 Say STR0132 Of oPanel3 COLOR CLR_BLACK Pixel //"Comp. Taxa Coleta: "
	@ 109 , 238 MsGet cCompTxCol  When .T. SIZE 100,7 Picture "@!" PIXEL OF oPanel3 F3 "GV2FRT" VALID ValidComp( cCompTxCol  , "CompTxCol"  )
	@ 124 , 173 Say STR0133 Of oPanel3 COLOR CLR_BLACK Pixel //"Comp. GRIS: "
	@ 122 , 238 MsGet cCompGris   When .T. SIZE 100,7 Picture "@!" PIXEL OF oPanel3 F3 "GV2FRT" VALID ValidComp( cCompGris   , "CompGris"   )

	@ 85  , 347 Say STR0134 Of oPanel3 COLOR CLR_BLACK Pixel //"Comp. Pedágio: "
	@ 83  , 401 MsGet cCompPeda  When .T. SIZE 100,7 Picture "@!" PIXEL OF oPanel3 F3 "GV2FRT"  VALID ValidComp( cCompPeda   , "CompPeda"   )
	@ 98  , 347 Say STR0135 Of oPanel3 COLOR CLR_BLACK Pixel //"Comp. Taxa Entrega: "
	@ 96  , 401 MsGet cCompTxEnt When .T. SIZE 100,7 Picture "@!" PIXEL OF oPanel3 F3 "GV2FRT"  VALID ValidComp( cCompTxEnt  , "CompTxEnt"  )
	@ 111 , 347 Say STR0136 Of oPanel3 COLOR CLR_BLACK Pixel //"Comp. Taxa Pernoite: "
	@ 109 , 401 MsGet cCompTxPer When .T. SIZE 100,7 Picture "@!" PIXEL OF oPanel3 F3 "GV2FRT"  VALID ValidComp( cCompTxPer  , "CompTxPer"  )
	@ 124 , 347 Say STR0137 Of oPanel3 COLOR CLR_BLACK Pixel //"Comp. Valor Veículo: "
	@ 122 , 401 MsGet cCompVlVei When .T. SIZE 100,7 Picture "@!" PIXEL OF oPanel3 F3 "GV2FRT"  VALID ValidComp( cCompVlVei  , "CompVlVei"  )

	//---------------------------------- Aba Movimentação --------------------------------------

	//----------- Periodo de Conversão --------------------------------------

	@ 8 , 5  Say "Período de Conversão: " Of oPanel4 COLOR CLR_BLACK Pixel //"Período de Conversão: "
	@ 4 , 130  MsGet dDataIni When .T. SIZE 50,7 PIXEL OF oPanel4
	@ 4 , 200 MsGet dDataFim When .T. SIZE 50,7 PIXEL OF oPanel4

	//
	//---------- Agrupador Movimentação---------------------------------------

	oGroupMovs := tGroup():New(70,5,130,255, STR0104 ,oPanel4,,CLR_BLACK,.T.) //"Movimentação"
	oDocCa := TCheckBox():Create( oPanel4,{|u|if( pcount()>0,lCkDocCa:=u,lCkDocCa)},80,10, STR0106 ,75,12,,,,,,,,.T.,,,) //"Documentos de Carga"
	oRoman := TCheckBox():Create( oPanel4,{|u|if( pcount()>0,lCkRoman:=u,lCkRoman)},90,10, STR0107 ,75,12,,,,,,,,.T.,,,) //"Romaneio"
	oCalcs := TCheckBox():Create( oPanel4,{|u|if( pcount()>0,lCkCalcs:=u,lCkCalcs)},100,10, STR0108 ,75,12,,{||ValidCalcs(lCkCalcs)},,,,,,.T.,,,) //"Cálculos"
	oDocFr := TCheckBox():Create( oPanel4,{|u|if( pcount()>0,lCkDocFr:=u,lCkDocFr)},110,10, STR0109 ,75,12,,{||ValidDocFr(lCkDocFr)},,,,,,.T.,,,) //"Documento de Frete"
	oPreFa := TCheckBox():Create( oPanel4,{|u|if( pcount()>0,lCkPreFa:=u,lCkPreFa)},120,10, STR0110 ,75,12,,{||ValidPrefat(lCkPreFa)},,,,,,.T.,,,) //"Pré-faturas"
	oFatFr := TCheckBox():Create( oPanel4,{|u|if( pcount()>0,lCkFatFr:=u,lCkFatFr)},80,92, STR0111 ,75,12,,{||ValidFatFr(lCkFatFr)},,,,,,.T.,,,)  //"Fatura de Frete"
	oMovCt := TCheckBox():Create( oPanel4,{|u|if( pcount()>0,lCkMovCt:=u,lCkMovCt)},90,92, STR0112 ,75,12,,{||ValidMovCtb(lCkMovCt)},,,,,,.T.,,,) //"Movimentos Contábeis"
	oOcorr := TCheckBox():Create( oPanel4,{|u|if( pcount()>0,lCkOcorr:=u,lCkOcorr)},100,92, STR0113 ,75,12,,{||ValidOcorr(lCkOcorr)},,,,,,.T.,,,)  //"Ocorrências"
	oConTr := TCheckBox():Create( oPanel4,{|u|if( pcount()>0,lCkConTr:=u,lCkConTr)},110,92, STR0114 ,75,12,,{||ValidContr(lCkConTr)},,,,,,.T.,,,)  //"Contratos Terceiros"
	//------------ Documento de Frete ---------------------------------------

	oGroupDFrt := tGroup():New(1,260,40,510, "Documento de Frete" ,oPanel4,,CLR_BLACK,.T.)
	@ 10 , 265 Say STR0116 Of oPanel4 COLOR CLR_BLACK Pixel  //"Espécie Docto. Frete ICMS: "
	@ 8 , 340 MsGet cDocFrIcms When .T. SIZE 35,7 Picture "@!"PIXEL OF oPanel4 F3 cF3
	@ 25 , 265 Say STR0117  Of oPanel4 COLOR CLR_BLACK Pixel //"Espécie Docto. Frete ISS: "
	@ 23 , 340 MsGet cDocFrIss When .T. SIZE 35,7 Picture "@!"PIXEL OF oPanel4 F3 cF3

	//----------- Documento de Carga ------------------------------------------

	oGroupDFrt := tGroup():New(40,260,130,510, "Documentos de Carga" ,oPanel4,,CLR_BLACK,.T.)
	oPanelTpNf := tPanel():New(50,263,"",oPanel4,,,,,,245,87 )

	//----------- Browses -----------------------

	oBrwFil := MsNewGetDados():New( 00, 00, 60, 160, GD_UPDATE, "AllwaysTrue", "AllwaysTrue",/*[ cIniCpos]*/, {'FILFE','EMIFIL'}	,/* [ nFreeze]*/,/*[ nMax]*/,"AllwaysTrue",/*[ cSuperDel]*/,/*[ cDelOk]*/, oPanel, aHeadBrwFil, aColsFil,,/*[ cTela]*/)
	oBrwUni := MsNewGetDados():New( 00, 00, 60, 154, GD_UPDATE, "AllwaysTrue", "AllwaysTrue",/*[ cIniCpos]*/, {'UNIFE'}          	,/* [ nFreeze]*/,/*[ nMax]*/,"AllwaysTrue",/*[ cSuperDel]*/,/*[ cDelOk]*/, oPanelDp, aHeadBrwUni, aColsUni,,/*[ cTela]*/)
	oBrwTpNf := MsNewGetDados():New( 00, 00, 80, 245, GD_UPDATE, "AllwaysTrue", "AllwaysTrue",/*[ cIniCpos]*/, {'CDTPDCGFE'}    	,/* [ nFreeze]*/,/*[ nMax]*/,"AllwaysTrue",/*[ cSuperDel]*/,/*[ cDelOk]*/, oPanelTpNf, aHeadBrwTpNf, aColsTpNf,,/*[ cTela]*/)

	oBrwFil:refresh()
	oBrwUni:refresh()
	oBrwTpNf:refresh()

	@ 231 , 423 BUTTON "Ok"    SIZE 50,10 Pixel OF oDlg ACTION {||IIf(BtOk() == .T. , oDlg:End() ,Nil)}
	@ 231 , 479 BUTTON "Sair" SIZE 50,10 Pixel OF oDlg ACTION {||oDlg:End()} //"Cancelar"

	CursorArrow()

	LoadUni("unidade-tr")
	LoadEstab("estabelec-tr")
	LoadTpNf("tipo-nf")

	ACTIVATE MSDIALOG oDlg CENTERED

	//RpcClearEnv()

Return

Static Function ValidComp( cCompe , cCompTela )

	Default cCompTela := ""

	If !Empty(cCompe)
		dbSelectArea("GV2")
		dbSetOrder(1)
		If !dbSeek(xFilial("GV2") + cCompe )
			Help( ,, 'Help',, STR0139 ,1,0) //"Componente não existe."
			Return .F.
		Else
			Do Case
				Case cCompTela == "CompOutro"
					If GV2->GV2_ATRCAL <> "8 " .Or. GV2->GV2_CATVAL <> "1" .Or. GV2->GV2_SERVI <> "2"
						Help( ,, 'Help' ,, "Este componente deve ter 'Calc Sobre' igual a 'Val Fixo' e 'Categoria' igual a 'Frete Unidade' e 'Serviço' deve ser igual a 'Não'"  ,1,0)//"Este componente deve ter 'Calc Sobre' igual a 'Valor Inform.' e 'Categoria' igual a 'Frete Unidade' e não pode ser 'Cálculo de Serviço'"
						Return .F.
					Endif
				Case cCompTela == "CompFrUn"
					If GV2->GV2_ATRCAL <> "1 " .Or. GV2->GV2_CATVAL <> "1" .Or. GV2->GV2_SERVI <> "2"
						Help( ,, 'Help' ,, "Este componente deve ter 'Calc Sobre' igual a 'Peso Carg' e 'Categoria' igual a 'Frete Unidade' e 'Serviço' deve ser igual a 'Não'" ,1,0)//"Este componente deve ter 'Calc Sobre' igual a 'Peso Merc.' e 'Categoria' igual a 'Frete Unidade' e não pode ser 'Cálculo de Serviço'"
						Return .F.
					Endif
				Case cCompTela == "CompPcVl"
					If GV2->GV2_ATRCAL <> "2 " .Or. GV2->GV2_CATVAL <> "2" .Or. GV2->GV2_SERVI <> "2"
						Help( ,, 'Help' ,, "Este componente deve ter 'Calc Sobre' igual a 'Valor Carga' e 'Categoria' igual a 'Frete Valor' e 'Serviço' deve ser igual a 'Não'" ,1,0)//"Este componente deve ter 'Calc Sobre' igual a 'Valor Merc.' e 'Categoria' igual a 'Frete Valor' e não pode ser 'Cálculo de Serviço'"
						Return .F.
					Endif
				Case cCompTela == "CompTxSf"  .Or. cCompTela == "CompTxItr"
					If GV2->GV2_ATRCAL <> "8 " .Or. GV2->GV2_CATVAL <> "3" .Or. GV2->GV2_SERVI <> "2"
						Help( ,, 'Help' ,, "Este componente deve ter 'Calc Sobre' igual a 'Val Fixo' e 'Categoria' igual a 'Taxas' e 'Serviço' deve ser igual a 'Não'" ,1,0) //"Este componente deve ter 'Calc Sobre' igual a 'Valor Inform.' e 'Categoria' igual a 'Taxa' e não pode ser 'Cálculo de Serviço'"
						Return .F.
					Endif
				Case cCompTela == "CompPeda"
					If !(GV2->GV2_ATRCAL $ "1 3 ") .Or. GV2->GV2_CATVAL <> "4" .Or. GV2->GV2_SERVI <> "2"
						Help( ,, 'Help' ,, "Este componente deve ter 'Calc Sobre' igual a 'Peso Carg' ou 'Qtd Itens', e 'Categoria' igual a 'Pedágio' e 'Serviço' deve ser igual a 'Não'" ,1,0) //"Este componente deve ter 'Calc Sobre' igual a 'Peso Merc' ou 'Qtd Itens', e 'Categoria' igual a 'Pedágio' e 'Serviço' deve ser igual a 'Não'"
						Return .F.
					Endif
				Case cCompTela == "CompTxPer"
					If GV2->GV2_ATRCAL <> "8 " .Or. GV2->GV2_CATVAL <> "3" .Or. GV2->GV2_SERVI <> "1"
						Help( ,, 'Help' ,, "Este componente deve ter 'Calc Sobre' igual a 'Val Fixo' e 'Categoria' igual a 'Taxas' e 'Serviço' deve ser igual a 'Sim'" ,1,0) //"Este componente deve ter 'Calc Sobre' igual a 'Valor Inform.' e 'Categoria' igual a 'Taxa' e deve ser 'Cálculo de Serviço'"
						Return .F.
					Endif
				Case cCompTela == "CompTxDe" .Or. cCompTela == "CompTxCrtc" .Or. cCompTela == "CompTxCol" .Or. cCompTela == "CompTxEnt"
					If GV2->GV2_ATRCAL <> "8 " .Or. GV2->GV2_CATVAL <> "3" .Or. GV2->GV2_SERVI <> "2"
						Help( ,, 'Help' ,, "Este componente deve ter 'Calc Sobre' igual a 'Val Fixo' e 'Categoria' igual a 'Taxas' e 'Serviço' deve ser igual a 'Não'" ,1,0) //"Este componente deve ter 'Calc Sobre' igual a 'Valor Inform.' e 'Categoria' igual a 'Taxa' e não pode ser 'Cálculo de Serviço'"
						Return .F.
					Endif
				Case cCompTela == "CompGris"
					If GV2->GV2_ATRCAL <> "2 " .Or. GV2->GV2_CATVAL <> "3" .Or. GV2->GV2_SERVI <> "2"
						Help( ,, 'Help' ,, "Este componente deve ter 'Calc Sobre' igual a 'Val Carga' e 'Categoria' igual a 'Taxas' e 'Serviço' deve ser igual a 'Não'" ,1,0) //"Este componente deve ter 'Calc Sobre' igual a 'Valor Inform.' e 'Categoria' igual a 'Taxa' e não pode ser 'Cálculo de Serviço'"
						Return .F.
					Endif

				Case cCompTela == "CompVlVei"
					If GV2->GV2_ATRCAL <> "8 " .Or. GV2->GV2_CATVAL <> "1" .Or. GV2->GV2_SERVI <> "2"
						Help( ,, 'Help' ,, "Este componente deve ter 'Calc Sobre' igual a 'Val Fixo' e 'Categoria' igual a 'Frete Unidade' e 'Serviço' deve ser igual a 'Não'" ,1,0) //"Este componente deve ter 'Calc Sobre' igual a 'Valor Inform.' e 'Categoria' igual a 'Frete Unidade' e não pode ser 'Cálculo de Serviço'"
						Return .F.
					Endif
				OtherWise
					Return .T.
			EndCase
		Endif
	Endif

Return .T.

//---------------------------------------------------------------------------
//Validação Check Box Cálculos
//---------------------------------------------------------------------------
Static Function ValidCalcs(lCkCalcs)

	If lCkCalcs
		//lCkTabFr := .T.
		lCkDocCa := .T.
		lCkRoman := .T.

		//oTabFr:Disable ( )
		oDocCa:Disable ( )
		oRoman:Disable ( )
	Else
		//lCkTabFr := .F.
		lCkDocCa := .F.
		lCkRoman := .F.

		//oTabFr:Enable ( )
		oDocCa:Enable ( )
		oRoman:Enable ( )
	Endif

	//oTabFr:Refresh()
	oDocCa:Refresh()
	oRoman:Refresh()

Return .T.

//---------------------------------------------------------------------------
//Validação Check Box Documento de Frete
//---------------------------------------------------------------------------
Static Function ValidDocFr(lCkDocFr)

	If lCkDocFr
		//lCkTabFr := .T.
		lCkDocCa := .T.
		lCkRoman := .T.
		lCkCalcs := .T.

		//oTabFr:Disable ( )
		oDocCa:Disable ( )
		oRoman:Disable ( )
		oCalcs:Disable ( )
	Else
		//lCkTabFr := .F.
		lCkDocCa := .F.
		lCkRoman := .F.
		lCkCalcs := .F.

		//oTabFr:Enable ( )
		oDocCa:Enable ( )
		oRoman:Enable ( )
		oCalcs:Enable ( )
	Endif

	//oTabFr:Refresh()
	oDocCa:Refresh()
	oRoman:Refresh()
	oCalcs:Refresh()

Return .T.

//---------------------------------------------------------------------------
//Validação Check Box Fatura de Frete
//---------------------------------------------------------------------------
Static Function ValidFatFr(lCkFatFr)

	If lCkFatFr
		//lCkTabFr := .T.
		lCkDocCa := .T.
		lCkRoman := .T.
		lCkCalcs := .T.
		lCkDocFr := .T.
		lCkPreFa := .T.

		//oTabFr:Disable ( )
		oDocCa:Disable ( )
		oRoman:Disable ( )
		oCalcs:Disable ( )
		oDocFr:Disable ( )
		oPreFa:Disable ( )
	Else
		//lCkTabFr := .F.
		lCkDocCa := .F.
		lCkRoman := .F.
		lCkCalcs := .F.
		lCkDocFr := .F.
		lCkPreFa := .F.

		//oTabFr:Enable ( )
		oDocCa:Enable ( )
		oRoman:Enable ( )
		oCalcs:Enable ( )
		oDocFr:Enable ( )
		oPreFa:Enable ( )
	Endif

	//oTabFr:Refresh ( )
	oDocCa:Refresh ( )
	oRoman:Refresh ( )
	oCalcs:Refresh ( )
	oDocFr:Refresh ( )
	oPreFa:Refresh ( )

Return .T.

//---------------------------------------------------------------------------
//Validação Check Box Pré-Fatura
//---------------------------------------------------------------------------
Static Function ValidPrefat(lCkPreFa)

	If lCkPreFa
		//lCkTabFr := .T.
		lCkDocCa := .T.
		lCkRoman := .T.
		lCkCalcs := .T.
		lCkDocFr := .T.
		lCkFatFr := .T.

		//oTabFr:Disable ( )
		oDocCa:Disable ( )
		oRoman:Disable ( )
		oCalcs:Disable ( )
		oDocFr:Disable ( )
		oFatFr:Disable ( )
	Else
		//lCkTabFr := .F.
		lCkDocCa := .F.
		lCkRoman := .F.
		lCkCalcs := .F.
		lCkDocFr := .F.
		lCkFatFr := .F.

		//oTabFr:Enable ( )
		oDocCa:Enable ( )
		oRoman:Enable ( )
		oCalcs:Enable ( )
		oDocFr:Enable ( )
		oFatFr:Enable ( )
	Endif

	//oTabFr:Refresh ( )
	oDocCa:Refresh ( )
	oRoman:Refresh ( )
	oCalcs:Refresh ( )
	oDocFr:Refresh ( )
	oFatFr:Refresh ( )

Return .T.

//---------------------------------------------------------------------------
//Validação Check Box Movimento Contábil
//---------------------------------------------------------------------------
Static Function ValidMovCtb(lCkMovCt)

	If lCkMovCt
		//lCkTabFr := .T.
		lCkDocCa := .T.
		lCkRoman := .T.
		lCkCalcs := .T.
		lCkDocFr := .T.
		//oTabFr:Disable ( )
		oDocCa:Disable ( )
		oRoman:Disable ( )
		oCalcs:Disable ( )
		oDocFr:Disable ( )
	Else
		//lCkTabFr := .F.
		lCkDocCa := .F.
		lCkRoman := .F.
		lCkCalcs := .F.
		lCkDocFr := .F.

		//oTabFr:Enable ( )
		oDocCa:Enable ( )
		oRoman:Enable ( )
		oCalcs:Enable ( )
		oDocFr:Enable ( )
	Endif

	//oTabFr:Refresh ( )
	oDocCa:Refresh ( )
	oRoman:Refresh ( )
	oCalcs:Refresh ( )
	oDocFr:Refresh ( )

Return .T.

//---------------------------------------------------------------------------
//Validação Check Box Ocorrências
//---------------------------------------------------------------------------
Static Function ValidOcorr(lCkOcorr)

	If lCkOcorr
		//lCkTabFr := .T.
		lCkDocCa := .T.
		lCkRoman := .T.
		lCkCalcs := .T.

		//oTabFr:Disable ( )
		oDocCa:Disable ( )
		oRoman:Disable ( )
		oCalcs:Disable ( )
	Else
		//lCkTabFr := .F.
		lCkDocCa := .F.
		lCkRoman := .F.
		lCkCalcs := .F.

		//oTabFr:Enable ( )
		oDocCa:Enable ( )
		oRoman:Enable ( )
		oCalcs:Enable ( )
	Endif

	//oTabFr:Refresh()
	oDocCa:Refresh()
	oRoman:Refresh()
	oCalcs:Refresh()

Return .T.

//---------------------------------------------------------------------------
//Validação Check Box Contrato
//---------------------------------------------------------------------------
Static Function ValidContr(lCkConTr)

	If lCkConTr
		lCkRoman := .T.
		oRoman:Disable ( )
	Else
		lCkRoman := .F.
		oRoman:Enable ( )
	Endif
	oRoman:Refresh()

Return .T.

//---------------------------------------------------------------------------

Static Function DefBrwFil()

	Local aHead    := {}	// Campos da temp-table de Tabela de Frete

	aAdd( aHead, { ;
		STR0159   		   , ;    // 01 - Titulo //'Do Estab. TMS'
		'ESTTMS'           , ;    // 02 - Campo
		'@!'               , ;    // 03 - Picture
		3                  , ;    // 04 - Tamanho
		0                  , ;    // 05 - Decimal
		''                 , ;    // 06 - Valid
		''                 , ;    // 07 - Usado
		'C'                , ;    // 08 - Tipo
		''                 , ;    // 09 - F3
		'R'                , ;    // 10 - Contexto
		''                 , ;    // 11 - ComboBox
		''                 , ;    // 12 - Relacao
		'.F.'              , ;    // 13 - Alterar
		''                 , ;    // 14 - Visual
		''                 } )    // 15 - Valid Usuario

	aAdd( aHead, { ;
		STR0160            , ;    // 01 - Titulo //'Filial FE'
		'FILFE'            , ;    // 02 - Campo
		'@!'               , ;    // 03 - Picture
		2                  , ;    // 04 - Tamanho
		0                  , ;    // 05 - Decimal
		'ExistFil()'       , ;    // 06 - Valid
		''				   , ;    // 07 - Usado
		'C'                , ;    // 08 - Tipo
		'SM0'              , ;    // 09 - F3
		'R'                , ;    // 10 - Contexto
		''                 , ;    // 11 - ComboBox
		''                 , ;    // 12 - Relacao
		''                 , ;    // 13 - Alterar
		''                 , ;    // 14 - Visual
		''                 } )    // 15 - Valid Usuario

	aAdd( aHead, { ;
		"Cod. Emit."       , ;    // 01 - Titulo
		'EMIFIL'           , ;    // 02 - Campo
		'@!'               , ;    // 03 - Picture
		14                 , ;    // 04 - Tamanho
		0                  , ;    // 05 - Decimal
		'ExistEmit()'      , ;    // 06 - Valid
		''				   , ;    // 07 - Usado
		'C'                , ;    // 08 - Tipo
		'GU3'              , ;    // 09 - F3
		'R'                , ;    // 10 - Contexto
		''                 , ;    // 11 - ComboBox
		''                 , ;    // 12 - Relacao
		''                 , ;    // 13 - Alterar
		''                 , ;    // 14 - Visual
		''                 } )    // 15 - Valid Usuario

Return aHead

Static Function DefBrwUni()

	Local aHead    := {}	// Campos da temp-table de Tabela de Frete

	aAdd( aHead, { ;
		STR0161             , ;    // 01 - Titulo //'Unid Medida TMS'
		'UNITMS'            , ;    // 02 - Campo
		'@!'                , ;    // 03 - Picture
		3                   , ;    // 04 - Tamanho
		0                   , ;    // 05 - Decimal
		''			        , ;    // 06 - Valid
		''                  , ;    // 07 - Usado
		'C'                 , ;    // 08 - Tipo
		''                  , ;    // 09 - F3
		'V'                 , ;    // 10 - Contexto
		''                  , ;    // 11 - ComboBox
		''                  , ;    // 12 - Relacao
		''                  , ;    // 13 - Alterar
		''                  , ;    // 14 - Visual
		''                  } )    // 15 - Valid Usuario

	aAdd( aHead, { ;
		STR0162             , ;    // 01 - Titulo //'Unid Medida FE'
		'UNIFE'             , ;    // 02 - Campo
		'@A!'               , ;    // 03 - Picture
		2                   , ;    // 04 - Tamanho
		0                   , ;    // 05 - Decimal
		'VldCampo()'        , ;    // 06 - Valid
		''				    , ;    // 07 - Usado
		'C'                 , ;    // 08 - Tipo
		'SAH'               , ;    // 09 - F3
		'R'                 , ;    // 10 - Contexto
		''                  , ;    // 11 - ComboBox
		''                  , ;    // 12 - Relacao
		''                  , ;    // 13 - Alterar
		''                  , ;    // 14 - Visual
		''                  } )    // 15 - Valid Usuario
Return aHead

Static Function DefBrwTpDc()

	Local aHead    := {}	// Campos da temp-table de Tabela de Frete

	aAdd( aHead, { ;
		"De Cod. Tp NF TMS"  	, ;    // 01 - Titulo //'Unid Medida TMS'
		'CDTPDCTMS'          	, ;    // 02 - Campo
		'@!'                  	, ;    // 03 - Picture
		2                   	, ;    // 04 - Tamanho
		0                   	, ;    // 05 - Decimal
		''			        	, ;    // 06 - Valid
		''                 	 	, ;    // 07 - Usado
		'C'                 	, ;    // 08 - Tipo
		''                  	, ;    // 09 - F3
		'R'                 	, ;    // 10 - Contexto
		''                  	, ;    // 11 - ComboBox
		''                  	, ;    // 12 - Relacao
		''                  	, ;    // 13 - Alterar
		''                  	, ;    // 14 - Visual
		''                  	} )    // 15 - Valid Usuario

	aAdd( aHead, { ;
		"De Tp NF TMS"             , ;    // 01 - Titulo //'Unid Medida TMS'
		'TPDCTMS'            , ;    // 02 - Campo
		'@!'                , ;    // 03 - Picture
		3                   , ;    // 04 - Tamanho
		0                   , ;    // 05 - Decimal
		''			        , ;    // 06 - Valid
		''                  , ;    // 07 - Usado
		'C'                 , ;    // 08 - Tipo
		''                  , ;    // 09 - F3
		'R'                 , ;    // 10 - Contexto
		''                  , ;    // 11 - ComboBox
		''                  , ;    // 12 - Relacao
		''                  , ;    // 13 - Alterar
		''                  , ;    // 14 - Visual
		''                  } )    // 15 - Valid Usuario

	aAdd( aHead, { ;
		"Para Cod. Tp NF GFE"             , ;    // 01 - Titulo //'Unid Medida FE'
		'CDTPDCGFE'             , ;    // 02 - Campo
		'@!'               , ;    // 03 - Picture
		5                   , ;    // 04 - Tamanho
		0                   , ;    // 05 - Decimal
		'ExistTpNf()'  , ;    // 06 - Valid
		''				    , ;    // 07 - Usado
		'C'                 , ;    // 08 - Tipo
		'GV5'                  , ;    // 09 - F3
		'R'                 , ;    // 10 - Contexto
		''                  , ;    // 11 - ComboBox
		''                  , ;    // 12 - Relacao
		''                  , ;    // 13 - Alterar
		''                  , ;    // 14 - Visual
		''                  } )    // 15 - Valid Usuario

Return aHead

Function ExistEmit()

	Local nId      := oBrwFil:aCols[oBrwFil:nAt,4]
	Local aAreaSM0 := SM0->(GetArea())
	Local lRet     := .F.
	Local cFil     := GDFieldGet( 'EMIFIL' , , .T. , aHeadBrwFil )

	dbSelectArea("GU3")
	dbSetOrder(1)
	If !dbSeek(xFilial("GU3") + cFil )
	   	Alert( "Emitente não existe." ) //"Filial não existe no Frete Embarcador"
		Return .F.
	Else

		dbSelectArea("SM0")
		dbSetOrder(1)
		dbGoTop()
		While !Eof()
		    If Alltrim(SM0->M0_CGC) == Alltrim(GU3->GU3_IDFED) .And. Alltrim(SM0->M0_CODFIL) == Alltrim(GDFieldGet( 'FILFE' , , .T. , aHeadBrwFil ))
				lRet := .T.
				Exit
			Endif
			dbSelectArea("SM0")
			dbSkip()
		EndDo

		If !lRet
			Alert("CNPJ/CPF do emitente é diferente do CNPJ da filial")
			Return .F.
		Endif

		IF GU3->GU3_EMFIL != "1"
			Alert("Emitente não está cadastrado como filial.")
			Return .F.
		Else
			aColsFil[nId,3] := cFil
		Endif

	Endif

	RestArea(aAreaSM0)

Return .T.

Function ExistTpNf()

	Local nId      := oBrwFil:aCols[oBrwTpNf:nAt,4]
	Local cTpNf     := GDFieldGet( 'CDTPDCGFE' , , .T. , aHeadBrwTpNf )

	If GFEExistC("GV5",,,"GV5->GV5_SIT== '1'")
		aColsTpNf[nId,3] := cTpNf
	Else
		Return .F.
	EndIf

Return .T.


Function VldCampo()

	Local nId := oBrwUni:aCols[oBrwUni:nAt,3]

	aColsUni[nId,2]  := GDFieldGet( 'UNIFE', oBrwUni:nAt,.T., oBrwUni:aHeader, oBrwUni:aCols )

Return .T.

Function ExistFil()
	Local lRet
	Local nId := oBrwFil:aCols[oBrwFil:nAt,4]
	
	IIf(!Empty(GetAdvFVal( 'SM0', 'M0_FILIAL' , cEmpAnt + GDFieldGet( 'FILFE' , , .T. , aHeadBrwFil ) , 1, '' )), lRet := .T. , lRet := .F.)

	If !lRet
		Alert( STR0140 ) // "Filial não existe no Frete Embarcador"
		Return .F.
	Else
		aColsFil[nId,2] := GDFieldGet( 'FILFE' , oBrwFil:nAt , .T. , oBrwFil:aHeader , oBrwFil:aCols )
		aColsFil[nId,3] := Space(14)
		GDFieldPut( 'EMIFIL' , Space(14) , oBrwFil:nAt , oBrwFil:aHeader , oBrwFil:aCols )
	Endif

Return lRet

Static Function BtOk()

	Local nI
	Local cGerarLog

	If Empty(dDataIni) .Or. Empty(dDataFim)
		Help( ,, 'Help',, STR0156 ,1,0) //"Data Inicial/Final das movimentações devem ser preenchidas"
		Return .F.
	Endif

	If dDataIni > dDataFim
		Help( ,, 'Help',, STR0157 ,1,0) //"A data da movimentação Inicial deve ser menor que a data Final"
		Return .F.
	Endif

	If lCkTabFr != .T. .And. lCkDocCa != .T. .And. lCkRoman != .T. .And. lCkCalcs  != .T. .And.;
	   lCkDocFr  != .T. .And. lCkFatFr  != .T. .And. lCkPreFa != .T. .And. lCkMovCt != .T. .And. lCkOcorr != .T. .And. lCkConTr  != .T. .And.;
	   lCkIntErp != .T. .And. lCkParVen != .T. .And. lCkParCtFr != .T. .And. lCkPConEmb != .T. .And. lCkParTrib != .T. .And.;
	   lCkParCont != .T. .And. lCkCidTr != .T. .And. lCkCdMot != .T. .And. lCkCdEmb != .T. .And. lCkMotOco != .T. .And.;
	   lCkTpOco != .T. .And. lCkTpMOco != .T. .And. lCkCalCom != .T. .And. lCkFxIr != .T. .And. lCkGrCli != .T. .And. lCkRegCep != .T. .And.;
	   lCkRegCid != .T. .And. lCkRegTr != .T. .And. lCkTabIr != .T. .And. lCkTpVei != .T. .And. lCkUsuEst != .T. .And. lCkCdVei != .T. .And.;
	   lCkConEmi != .T. .And. lCkTpNf != .T. .And. lCkTpOp != .T. .And. lCkTFProd != .T. .And. lCkTfTpProd != .T. .And. lCkUfTr != .T. .And.;
	   lCkEmitTr != .T. .And. lCkEstTr != .T. .And. lCkConCon != .T. .And. lCkConEmb != .T. .And. lCkTabSuf != .T. .And. lCkProCli != .T.
	   	Help( ,, 'Help',, "Deve ser selecionada pelo menos uma opção para a conversão ser executada." ,1,0)
		Return .F.
	Endif

	If lCkTabFr
		If Empty( cCompFrMin ) .Or. Empty( cCompImpo   ) .Or. Empty( cCompFrUn  ) .Or. Empty( cCompPcVl  ) .Or.;
		   Empty( cCompTxSf  ) .Or. Empty( cCompTxItr  ) .Or. Empty( cCompEntr  ) .Or. Empty( cCompGrnt  ) .Or.;
		   Empty( cCompTxDe  ) .Or. Empty( cCompTxCrtc ) .Or. Empty( cCompTxCol ) .Or. Empty( cCompGris  ) .Or. Empty( cCompPeda  ) .Or. Empty( cCompTxEnt ) .Or.;
		   Empty( cCompTxPer ) .Or. Empty( cCompVlVei  ) .Or. Empty( cCompOutro )
			Help( ,, 'Help',, STR0158 ,1,0) //"Todos os componentes de frete devem ser informados."
			Return .F.
		Endif
	Endif

	If lCkDocFr == .T.
		If Empty(cDocFrIcms) .Or. Empty(cDocFrIss)
			Help( ,, 'Help',, STR0143 ,1,0) //"Devem ser preenchidos as 'Espécies do Documento de Frete'."
			Return .F.
		Endif

		If cDocFrIcms == cDocFrIss
			Help( ,, 'Help',, STR0144 ,1,0) //"As 'Espécies do Documento de Frete' não podem ser identicas."
			Return .F.
		Endif
	Endif

	For nI := 1 to len(aColsFil)
		If Empty(aColsFil[nI,2])
			Help( ,, 'Help',, "Devem ser preenchidas todas as 'Filiais' para o 'Frete Embarcador'" ,1,0) //"Devem ser preenchidas todas as 'Filiais' para o 'Frete Embarcador'"
			Return .F.
		Endif

		If lCkTabFr == .T.
			If Empty(aColsFil[nI,3])
				Help( ,, 'Help',, "Devem ser preenchidos todos os códigos de emitentes." ,1,0) //"Deve-se ser preenchidas todas as 'Filiais' para o 'Frete Embarcador'"
				Return .F.
			Endif
		Endif
	Next nI


	For nI := 1 to len(aColsUni)
		If Empty(aColsUni[nI,2])
			Help( ,, 'Help',, "Devem ser preenchidos todas as 'Unidades de Medida' para o Frete Embarcador" ,1,0) //"Devem ser preenchidos todas as 'Unidades de Medida' para o Frete Embarcador"
			Return .F.
		Endif
	Next nI


	Processa({|| Processtab() }, "Importando dados") //"Processando Tabelas do TMS 4.01 ..."
	//Grava no log do AppServer a data/hora de término da conversão.
	conout( Time() + " - Fim do Processo de Conversão" )

	MsgInfo("Processo Finalizado","Processo Finalizado")
	//Help( ,, 'Help',, "Processo finalizado com sucesso" ,1,0) //"Deve-se ser preenchidos todas as 'Unidades de Medida' para o 'Frete Embarcador'"

	CleanSelec()

Return .F.

/*Função que limpa a seleção(checkbox) da tela principal do programa de conversão.*/
Static Function CleanSelec()

	lCkTabFr := .F.
	lCkDocCa := .F.
	lCkRoman := .F.
	lCkCalcs := .F.
	lCkDocFr := .F.
	lCkFatFr := .F.
	lCkPreFa := .F.
	lCkMovCt := .F.
	lCkOcorr := .F.
	lCkConTr := .F.
	lCkIntErp := .F.
	lCkParVen := .F.
	lCkParCtFr := .F.
	lCkPConEmb := .F.
	lCkParTrib := .F.
	lCkParCont := .F.
	lCkCidTr := .F.
	lCkCdMot := .F.
	lCkCdEmb := .F.
	lCkMotOco := .F.
	lCkTpOco := .F.
	lCkTpMOco := .F.
	lCkCalCom := .F.
	lCkFxIr := .F.
	lCkGrCli := .F.
	lCkRegCep  := .F.
	lCkRegCid  := .F.
	lCkRegTr   := .F.
	lCkTabIr   := .F.
	lCkTpVei   := .F.
	lCkUsuEst  := .F.
	lCkCdVei   := .F.
	lCkConEmi  := .F.
	lCkTpNf    := .F.
	lCkTpOp    := .F.
	lCkTFProd  := .F.
	lCkTfTpProd:= .F.
	lCkUfTr    := .F.
	lCkUfTrBrasil := .T.
	lCkEmitTr  := .F.
	lCkEstTr   := .F.
	lCkConCon  := .F.
	lCkConEmb  := .F.
	lCkTabSuf  := .F.
	lCkProCli  := .F.

	oIntERP  	:Refresh()
	oParVen     :Refresh()
	oParCtFr    :Refresh()
	oParConEmb  :Refresh()
	oParTrib    :Refresh()
	oParCont    :Refresh()
	oUfTr       :Refresh()
	oUfTrBrasil :Refresh()
	oCidTr      :Refresh()
	oRegCep     :Refresh()
	oRegCid     :Refresh()
	oRegTr      :Refresh()
	oConEmi     :Refresh()
	oGrCli      :Refresh()
	oEmitTr     :Refresh()
	oEstTr      :Refresh()
	oUsuEst     :Refresh()
	oCalCom     :Refresh()
	oFxIr       :Refresh()
	oTabIr      :Refresh()
	oConCon     :Refresh()
	oConEmb     :Refresh()
	oTabSuf     :Refresh()
	oCdMot      :Refresh()
	oTpVei      :Refresh()
	oCdVei      :Refresh()
	oTpOp       :Refresh()
	oCdEmb      :Refresh()
	oProdCli    :Refresh()
	oTpNf       :Refresh()
	oTFProd     :Refresh()
	oTfTpProd   :Refresh()
	oMotOco     :Refresh()
	oTpOco      :Refresh()
	oTpMOco     :Refresh()
	oGroupMovs  :Refresh()
	oDocCa      :Refresh()
	oRoman      :Refresh()
	oCalcs      :Refresh()
	oDocFr      :Refresh()
	oPreFa      :Refresh()
	oFatFr      :Refresh()
	oMovCt      :Refresh()
	oOcorr      :Refresh()
	oConTr      :Refresh()

Return

Static Function LoadUni(cTabela)

	Local aCampos
	Local oDBCnx
	Local cDriver   := "ODBC"
	Local cDatabase := cODBCC
	Local cServidor := cServerIP
	Local nQtd      := 0
	Local aArea     := GetArea()

	Private lGravaLog := .F.
	Private cAlias

	aColsUni := {}

	// conexao com o banco de dados do tms 4.01 **********************
	////conout( Time() + " - " + 'Abriu CNX 3' )
	oDBCnx := connectDB(cDriver, cDatabase, cServidor, .T.)
	If oDBCnx == NIL
		Return NIL
	EndIf

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )
		nQtd ++

		AADD(aColsUni,Array(Len(aHeadBrwUni)+2))
		aColsUni[Len(aColsUni),1] := Alltrim((cAlias)->CD_UNIDADE)
		aColsUni[Len(aColsUni),2] := BuscaUniEq( Alltrim((cAlias)->CD_UNIDADE) ) //Space(2)
		aColsUni[Len(aColsUni),3] := nQtd
		aColsUni[Len(aColsUni),Len(aHeadBrwUni)+2] := .F.

		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	// Finaliza a conexão com o banco de dados
	////conout( Time() + " - " + "Fechou CNX 3" )
	oDBCnx:CloseConnection()
	oDBCnx:Finish()

	RestArea( aArea )

	If Len(aColsUni) > 0
		// Atualiza os dados da grid de Tabela de Frete
		oBrwUni:SetArray(aColsUni, .T.)
		oBrwUni:GoTop()
	Else
		oBrwUni:SetArray({}, .T.)
	EndIf

	oBrwUni:Refresh()

Return

//************************************************************
// Busca a unidade de Medida equivalente no GFE  ************
//************************************************************
Static Function BuscaUniEq(UniMedTMS)

	Local cUniMed := Space(2)

	dbSelectArea("SAH")
	dbSetOrder(1)
	If dbSeek(xFilial("SAH")+UniMedTMS)
		cUniMed := SAH->AH_UNIMED
	EndIf

Return cUniMed

//************************************************************

Static Function LoadEstab(cTabela)

	Local aCampos
	Local oDBCnx
	Local cDriver   := "ODBC"
	Local cDatabase := cODBCC
	Local cServidor := cServerIP
	Local nQtd      := 0
	Local aArea     := GetArea()

	Private lGravaLog := .F.
	Private cAlias

	aColsFil := {}

	// conexao com o banco de dados do tms 4.01 **********************
	////conout( Time() + " - " + 'Abriu CNX 4' )
	oDBCnx := connectDB(cDriver, cDatabase, cServidor, .T.)
	If oDBCnx == NIL
		Return NIL
	EndIf

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )
		nQtd ++

		AADD(aColsFil,Array(Len(aHeadBrwFil)+2))
		aColsFil[Len(aColsFil),1] := Alltrim((cAlias)->STABEL)
		// aColsFil[Len(aColsFil),2] := Space(TamSX3("GW1_FILIAL")[1])
		// TODO BRITANIA
		aColsFil[Len(aColsFil),2] := "1" + Space(TamSX3("GW1_FILIAL")[1] - 1)
		aColsFil[Len(aColsFil),3] := Space(14)
		aColsFil[Len(aColsFil),4] := nQtd
		aColsFil[Len(aColsFil),Len(aHeadBrwFil)+2] := .F.
		
		// GDFieldPut( 'EMIFIL' , aColsFil[Len(aColsFil),2], oBrwFil:nAt , oBrwFil:aHeader , oBrwFil:aCols )
		
		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	//Finaliza a conexão com o banco de dados
	//conout( Time() + " - " + "Fechou CNX 4" )
	oDBCnx:CloseConnection()
	oDBCnx:Finish()

	RestArea( aArea )

	If Len(aColsFil) > 0
		// Atualiza os dados da grid de Tabela de Frete
		oBrwFil:SetArray(aColsFil, .T.)
		oBrwFil:GoTop()
	Else
		oBrwFil:SetArray({}, .T.)
	EndIf

	oBrwFil:Refresh()
Return

//************************************************************
Static Function LoadTpNf(cTabela)

	Local aCampos
	Local oDBCnx
	Local cDriver   := "ODBC"
	Local cDatabase := cODBCC
	Local cServidor := cServerIP
	Local nQtd      := 0
	Local aArea     := GetArea()

	Private lGravaLog := .F.
	Private cAlias

	aColsTpNf := {}

	//conexao com o banco de dados do tms 4.01 **********************
	////conout( Time() + " - " + 'Abriu CNX 4' )
	oDBCnx := connectDB(cDriver, cDatabase, cServidor, .T.)
	If oDBCnx == NIL
		Return NIL
	EndIf

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )
		nQtd ++

		AADD(aColsTpNf,Array(Len(aHeadBrwTpNf)+2))
		aColsTpNf[Len(aColsTpNf),1] := Alltrim(Str((cAlias)->cod_tipo))
		aColsTpNf[Len(aColsTpNf),2] := Alltrim((cAlias)->ds_tipo)
		aColsTpNf[Len(aColsTpNf),3] := Space(5)
		aColsTpNf[Len(aColsTpNf),4] := nQtd
		aColsTpNf[Len(aColsTpNf),Len(aHeadBrwTpNf)+2] := .F.
		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	//Finaliza a conexão com o banco de dados
	////conout( Time() + " - " + "Fechou CNX 4" )
	oDBCnx:CloseConnection()
	oDBCnx:Finish()

	RestArea( aArea )

	If Len(aColsFil) > 0
		// Atualiza os dados da grid de Tabela de Frete
		oBrwTpNf:SetArray(aColsTpNf, .T.)
		oBrwTpNf:GoTop()
	Else
		oBrwTpNf:SetArray({}, .T.)
	EndIf

	oBrwTpNf:Refresh()
Return

/*Função para verificar a tabela e a negociação de provisão
cTabela -> Recebe a tabela para ser conectada no banco de dado */
/*Static Function Provisao(cTabela)
	Local aCampos
	Local oDBCnx
	Local cDriver   := "ODBC"
	Local cDatabase := cODBCC
	Local cServidor := cServerIP
	Local aSX6      := {}
	Local nPosFil
	Local nPosSx6
	Local nI
	Local nJ
	Local nTamFil   := Len( SX6->X6_FIL )
	Local nTamVar   := Len( SX6->X6_VAR )
	Local cCodEstab
	Local nPosEstab
	Local cCgcEstab
	Local aArea   := GetArea()

	Private lGravaLog := .F.
	Private cAlias

	aEstrut := { "X6_FIL"    , "X6_VAR"  , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , "X6_DSCSPA1",;
	             "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", "X6_CONTENG", "X6_PROPRI" , "X6_PYME" }

	// conexao com o banco de dados do tms 4.01 **********************
	////conout( Time() + " - " + 'Abriu CNX 5' )
	oDBCnx := connectDB(cDriver, cDatabase, cServidor)
	If oDBCnx == NIL
		Return NIL
	EndIf

	cAlias  := GetNextAlias()
	aCampos := getDbFields( cTabela , oDBCnx )
	If aCampos == NIL
		Return NIL
	EndIf

	readData( cTabela , aCampos, oDBCnx )

	While !(cAlias)->( EOF() )
		/*Verifica se existe tabela informada para criar o parametro
		If !Empty(SubString((cAlias)->CHAR_1,1,4)) .And. !Empty(SubString((cAlias)->CHAR_1,4,4))

			If SubString((cAlias)->CHAR_1,4,4) != "0" .And. SubString((cAlias)->CHAR_1,8,4) != "0"

				/*Posiciona nos estabelecimentos que foram informados no Browse do programa de conversão para buscar a filial
				nPosFil := aScan( aColsFil , { |x| x[1] == Alltrim((cAlias)->STABEL) } )

				/*Se for maior do que 0 entra no IF
				If nPosFil > 0

					/*Posiciona no array para verificar se já existe o parametro para ser criado no SX6
					nPosSx6 := aScan( aSX6 , { |x| x[1] == aColsFil[nPosFil][2] } )

					/*Se não existir cria o parametro
					If nPosSx6 == 0
						aAdd( aSX6, { ;
							aColsFil[nPosFil][2]													, ; //X6_FIL
							'MV_TABPRO'																, ; //X6_VAR
							'C'																		, ; //X6_TIPO
							'Numero da tabela de frete usada para calculo dos v'					, ; //X6_DESCRIC
							'Nº de la tabla de flete util. para calculo de los'						, ; //X6_DSCSPA
							'Number of freight table used to calculate'								, ; //X6_DSCENG
							'alores de provisao.'													, ; //X6_DESC1
							'valores de provision.'													, ; //X6_DSCSPA1
							'provision values.'														, ; //X6_DSCENG1
							''																		, ; //X6_DESC2
							''																		, ; //X6_DSCSPA2
							''																		, ; //X6_DSCENG2
							SubString((cAlias)->CHAR_1,1,4)											, ; //X6_CONTEUD
							SubString((cAlias)->CHAR_1,1,4)											, ; //X6_CONTSPA
							SubString((cAlias)->CHAR_1,1,4)											, ; //X6_CONTENG
							'S'																		, ; //X6_PROPRI
							'S'																		} ) //X6_PYME

						aAdd( aSX6, { ;
							aColsFil[nPosFil][2]													, ; //X6_FIL
							'MV_NEGPRO'																, ; //X6_VAR
							'C'																		, ; //X6_TIPO
							'Numero da negociacao da tabela de frete usada para'					, ; //X6_DESCRIC
							'Numero de negociac. de la tabla de flete usada p/'						, ; //X6_DSCSPA
							'Number in freight table negotiation used to'							, ; //X6_DSCENG
							'calculo dos valores de provisao.'										, ; //X6_DESC1
							'calculo de valores de provision.'										, ; //X6_DSCSPA1
							'calculate provision values.'											, ; //X6_DSCENG1
							''																		, ; //X6_DESC2
							''																		, ; //X6_DSCSPA2
							''																		, ; //X6_DSCENG2
							SubString((cAlias)->CHAR_1,4,4)											, ; //X6_CONTEUD
							SubString((cAlias)->CHAR_1,4,4)											, ; //X6_CONTSPA
							SubString((cAlias)->CHAR_1,4,4)											, ; //X6_CONTENG
							'S'																		, ; //X6_PROPRI
							'S'																		} ) //X6_PYME

							/*Busca o Codigo do Emitente pelo CGC do estabelecimento
							cCgcEstab := Alltrim((cAlias)->CGC)

							nPosEstab := aScan(aEmitenteTr , {|x| x[1] == cCgcEstab })

							If nPosEstab > 0
								cCodEstab := aEmitenteTr[nPosEstab][2]
							Else
								cCodEstab := ""
							Endif
							/*------------------------------------------------------

						aAdd( aSX6, { ;
							aColsFil[nPosFil][2]													, ; //X6_FIL
							'MV_EMIPRO'																, ; //X6_VAR
							'C'																		, ; //X6_TIPO
							'Código do emitente da tabela de frete usada para c'					, ; //X6_DESCRIC
							'Código del emisor de la tabla de flete usada para'						, ; //X6_DSCSPA
							'Issuer code of freight table used to'									, ; //X6_DSCENG
							'álculo de provisão.'													, ; //X6_DESC1
							'calcular la provision.'												, ; //X6_DSCSPA1
							'calculate provision.'													, ; //X6_DSCENG1
							''																		, ; //X6_DESC2
							''																		, ; //X6_DSCSPA2
							''																		, ; //X6_DSCENG2
							cCodEstab																, ; //X6_CONTEUD
							cCodEstab																, ; //X6_CONTSPA
							cCodEstab																, ; //X6_CONTENG
							'S'																		, ; //X6_PROPRI
							'S'																		} ) //X6_PYME
		             Endif
				Endif
			Endif
		Endif
		(cAlias)->( dbSkip() )
	EndDo

	(cAlias)->( DbCloseArea() )
	GFEDelTab(cAlias)

	// Finaliza a conexão com o banco de dados
	//
	//conout( Time() + " - " + "Fechou CNX 5" )
	oDBCnx:CloseConnection()
	oDBCnx:Finish()

	RestArea( aArea )

	dbSelectArea( "SX6" )
	dbSetOrder( 1 )

	For nI := 1 to Len(aSx6)
		If !SX6->( dbSeek( PadR( aSX6[nI][1], nTamFil ) + PadR( aSX6[nI][2], nTamVar ) ) )
			lReclock  := .T.
		Else
			lReclock  := .F.
		Endif

		RecLock( "SX6", lReclock )
	    For nJ := 1 To Len( aSx6[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX6[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
	Next nI

Return*/

/*Acerta o grupo contábil, exemplo: se o grupo estiver com 01 ele tem o valor trocado para apenas 1*/
Static Function ActGrupo( Grupo )

	Local lRet

	Do Case
		Case Alltrim( Grupo ) == "01"
			lRet := PadR( "1" , 20 )
		Case Alltrim( Grupo ) == "02"
			lRet := PadR( "2" , 20 )
		Case Alltrim( Grupo ) == "03"
			lRet := PadR( "3" , 20 )
		Case Alltrim( Grupo ) == "04"
			lRet := PadR( "4" , 20 )
		Case Alltrim( Grupo ) == "05"
			lRet := PadR( "5" , 20 )
		Case Alltrim( Grupo ) == "06"
			lRet := PadR( "6" , 20 )
		Case Alltrim( Grupo ) == "07"
			lRet := PadR( "7" , 20 )
		Case Alltrim( Grupo ) == "08"
			lRet := PadR( "8" , 20 )
		Case Alltrim( Grupo ) == "09"
			lRet := PadR( "9" , 20 )
		OtherWise
			lRet := PadR( Grupo , 20 )
	EndCase

Return lRet
/*-------------------*/
//Limpa as tabelas do GFE
/*-------------------*/
Static Function ZeraTab(cTab)

	Local aTabelasC := { "GU1", "GU2", "GU3", "GU4", "GU5", "GU6", "GU7", ;
							"GUB", "GUC", "GUD", "GUE", "GUF", "GUG", "GUH",;
							"GUI", "GU8", "GU9", "GUA", "GUJ", "GUK", "GUL",;
							"GUM", "GUP", "GUQ", "GUR", "GUS", "GUT", "GUU",;
							"GUV", "GUW", "GUX", "GUY", "GUZ", "GV0", "GV1",;
							"GV3", "GV4", "GV5", "GV6", "GV7", "GV8", "GUG",;
							"GV9", "GVA", "GVB", "GVC", "GVD", "GVE", "GVF",;
							"GVG", "GVH", "GVI", "GVJ", "GVK", "GVL", "GVM",;
							"GVN", "GVO", "GVP", "GVT" }

	Local aTabelasM := { "GXL", "GXJ", "GXI", "GXH", "GXG", "GXF", "GXE", "GWU", "GWO", ;
							"GWN", "GWM", "GWL", "GWK", "GWJ", "GWI", "GWH", "GWG", "GWF", ;
							"GWD", "GWB", "GWA", "GW9", "GW8", "GW7", "GW6", "GW5", "GW4", ;
							"GW3", "GW2", "GW1" }


	Local nCont, lErro := .F.


	If cTab == "cadastro"
		For nCont := 1 to len(aTabelasC)
			cQuery := "DELETE " + RetSQLName(aTabelasC[nCont])
			If TCSQLExec(cQuery) < 0
				MSGINFO("A exclusão dos registros da tabela " +  RetSQLName(aTabelasC[nCont]) + " não pode ser efetuada por um erro desconhecido. Exclua os registros manualmente." )
			    lErro := .T.
			EndIf
		Next nCont
	ElseIf cTab == "movimentacao"
		For nCont := 1 to len(aTabelasM)
			cQuery := "DELETE " + RetSQLName(aTabelasM[nCont])
			If TCSQLExec(cQuery) < 0
				MSGINFO("A exclusão dos registros da tabela " +  RetSQLName(aTabelasM[nCont]) + " não pode ser efetuada por um erro desconhecido. Exclua os registros manualmente." )
			    lErro := .T.
			EndIf
		Next nCont
	EndIf

	If !lErro
		MSGINFO("Todos os registros foram excluidos")
	EndIf

Return

/*retira os caracteres de acentuação e outros*/
Static Function Acento( cTexto )

	Local cAcentos     := "Ç ç Ä Á À Â Ã Å . + ¦ à á ã ä å É È Ê Ë ^ ' è é ê ë Ì Í Î Ï ¡ ? Ò Ó Ô Õ Ö ¢ § ð ö õ Ù Ú Û Ü £ ? ù ú û ü Ñ ñ"
	Local cAcSubst     := "C c A A A A A A a a a a a a a a E E E E e e e e e e I I I I i i O O O O O o o o o o U U U U u u u u u u N n"
	Local cImpCar      := ""
	Local cImpLin      := ""
	Local nChar        := 0.00
	Local nChars       := 0.00
	Local nAt          := 0.00

	cTexto := IF( Empty( cTexto ) .or. ValType( cTexto ) != "C", "" , cTexto )

	nChars := Len( cTexto )
	For nChar := 1 To nChars
	     cImpCar := SubStr( cTexto , nChar , 1 )
	     IF ( nAt := At( cImpCar , cAcentos ) ) > 0
	          cImpCar := SubStr( cAcSubst , nAt , 1 )
	     EndIF
	     cImpLin += cImpCar
	Next nChar

Return( cImpLin )

/*Faz o tratamento de tamanhos de campo diferentes do TMS para o GFE
Exemplo: O campo Volume tem tamanho 15 no TMS, e tamanho 8 no GFE.
Caso o valor do campo seja 854.652.974 ele será transformado automaticamente para 99.999.999*/
Static Function TratValor(cCampo, nValor)

    If ValType(nValor) == "C"
    	nValor := Val(nValor)
    EndIf

	nValor := IIf("E" $ X3Picture(cCampo), StrTran(StrTran( StrTran( Transform(nValor, X3Picture(cCampo)), "*", "9"), ".", "") , ",", "."), StrTran(StrTran( Transform(nValor, X3Picture(cCampo)), "*", "9") , ",", "") )

	nValor := Val(nValor)

Return nValor

/*Tela que traz as opções para exclusão das tabelas de movimentação, cadastro, ou ambas.*/
Static Function ZeraReg()

	Local oButton1
	Local oButton2
	Local oCheckBo1
	Local lCheckBo1 := .F.
	Local oCheckBo2
	Local lCheckBo2 := .F.
	Local oSay1
	Local lRet := .F.
	Static oDlg

	  DEFINE MSDIALOG oDlg TITLE "Exclusão de Registros" FROM 000, 000  TO 180, 340 COLORS 0, 16777215 PIXEL

	    @ 030, 050 CHECKBOX oCheckBo1 VAR lCheckBo1 PROMPT "Cadastros" SIZE 044, 012 OF oDlg COLORS 0, 16777215 PIXEL
	    @ 005, 011 SAY oSay1 PROMPT "Selecione as tabelas do Frete Embarcador que deseja apagar:" SIZE 149, 023 OF oDlg COLORS 0, 16777215 PIXEL
	    @ 043, 050 CHECKBOX oCheckBo2 VAR lCheckBo2 PROMPT "Movimentações" SIZE 048, 012 OF oDlg COLORS 0, 16777215 PIXEL
	    @ 073, 087 BUTTON oButton1 PROMPT "Ok" SIZE 037, 012 OF oDlg PIXEL ACTION {||Iif((lCheckBo1 == .T. .Or. lCheckBo2 == .T.), Iif(MSGYESNO( "Tem certeza que deseja excluir o grupo de tabelas selecionado?", "Exclusão" ) == .T., .T., .F.), .T.)/*lRet := .T.*/ , oDlg:End()}
	    @ 073, 126 BUTTON oButton2 PROMPT "Cancelar" SIZE 037, 012 OF oDlg PIXEL ACTION {||oDlg:End()}

	  ACTIVATE MSDIALOG oDlg CENTERED

	  If lRet
	  	If lCheckBo1
	  		ZeraTab("cadastro")
	  	ElseIf lCheckBo2
	  		ZeraTab("movimentacao")
	  	EndIf
	  EndIf

Return .T.


/*Retorna o Código do Emitente, passando como parâmetro o seu CNPJ*/
Static Function verifEmit(cCgc)

	Local cCdEmit
	Local nNovoPos

    cCdEmit := POSICIONE("GU3",11,XFILIAL("GU3")+Padr(Alltrim(cCgc), TamSX3("GU3_IDFED")[1]),"GU3_CDEMIT")
    If Empty(cCdEmit)
    	nNovoPos := aScan( aEmitentetr, {|x| x[1] == Alltrim( cCgc ) } )
		IIf(nNovoPos > 0 ,	cCdEmit := aEmitentetr[nNovoPos][2] , cCdEmit := "")
	EndIf

Return cCdEmit

/*Retorna o CNPJ do emitente, passando como parâmetro o seu Código*/
Static Function verifCdE(cCdemit)

	Local cCgc
	Local nNovoPos

    cCgc := POSICIONE("GU3",1,XFILIAL("GU3")+Padr(Alltrim(cCdemit), TamSX3("GU3_CDEMIT")[1]),"GU3_IDFED")
    If Empty(cCgc)
    	nNovoPos := aScan( aEmitentetr, {|x| x[2] == Alltrim( cCdEmit ) } )
		IIf(nNovoPos > 0 ,	cCgc := aEmitentetr[nNovoPos][1] , cCgc := "")
	EndIf

Return cCgc

/*Função para padronizar todos os números de notas fiscais do TMS*/
Static Function padNrDc(cNrDc)

	Local cPadNrDc

	cPadNrDc := StrZero(Val(cNrDc), TamSx3("GW1_NRDC")[1])

Return cPadNrDc

Static Function AddLog(cMsg, nIdent)
	Local cMsgLog := ""
	Default nIdent := 0
	
	If .T.
		cMsgLog += "[" + DToC(Date()) + " : " + Time() + "] "
	EndIf
	
	cMsgLog += cMsg
	
	ConvLog:Add(cMsgLog, nIdent)
Return

Static Function AddLogHeader(cMsg)
	ConvLog:NewLine()
	ConvLog:Add(Replicate("-", 60))
	AddLog(cMsg)
Return


Static Function AddLogDetail(cMsg, nIdent)
	Default nIdent := 0
	
	If .T.
		AddLog(cMsg, nIdent)
	EndIf
Return


Static Function AddLogError(cMsg, nIdent)
	Default nIdent := 0
	
	If .T.
		ConvLog:Add("** " + cMsg, nIdent)
	EndIf
Return

Static Function RelInicio()
	nRelTimeIni := TIME()
Return

Static Function RelAdd(cProcesso, cTabelaGFE, cDescricao, nRegistros, nTotal)
	ResultLog:Add(PadR(cProcesso, 22) + " " + ;
				  PadR(cTabelaGFE, 3) + " " + ;
				  PadR(cDescricao, 41) + " " + ;
				  PadL(ELAPTIME(nRelTimeIni, TIME()), 12) + " " + ;
				   PadL(AllTrim(Str(nRegistros)), 10) + " " + ;
				   PadL(AllTrim(Str(nTotal)), 10))
				  
	ResultLog:Save()
Return

Static Function AddLogRecord(cTabela, aCampos, nIdent, cCompl)
	Local nI
	Local cStr := ""
	Default nIdent := 0
	Default cCompl := ""
	
	For nI := 1 To Len(aCampos)
		If !Empty(cStr)
			cStr += ", "
		EndIf
		
		cStr += TituloSX3(aCampos[nI]) + ": [" + &(cTabela + "->" + aCampos[nI]) + "]"
	Next
	
	AddLogDetail("> " + cStr + " " + cCompl, nIdent)
Return

Static Function TituloSX3(cCampo)
	dbSelectArea("SX3")
	dbSetOrder(2)
	If dbSeek(cCampo)
		Return AllTrim(X3Titulo())
	EndIf
Return cCampo
