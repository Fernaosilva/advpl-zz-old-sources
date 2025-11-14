#INCLUDE "TOTVS.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "MSOLE.CH"

#DEFINE oleWdFormatPDF '17'
#DEFINE oleWdPrintBack

// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : ALUEST59
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Andre (MRC)       | Formulário de ARMC                         | 358797
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function ALUEST60
	LOCAL cPerg		:= "ALUEST60"

	PUBLIC oPrn
	PUBLIC cARMC	:= SPACE( 06 )
	PUBLIC oWord	:= Nil

	PUBLIC cBitMap	:= "\\VSERVER10\Protheus11_hom\Protheus_Data\dirdoc\armc\logoCROWN.png"
	PUBLIC cArqSAI	:= GetMV("CE_PATHARM")
	PUBLIC cPathDOC	:= cGetFile("Modelos Word(.DOT ou .DOTX)|*.DOT", "Selecione o Modelo", 0, "C:\TEMP\", .T., GETF_LOCALHARD+GETF_NETWORKDRIVE, .T. )

	If Pergunte( cPerg, .T.)
		cARMC  := MV_PAR01

		//CHAMANDO FUNCAO PARA IMPRESSAO
		fPrepara( cARMC )
	Endif

Return



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : fPrepara
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Andre (MRC)       | Função que prepara a impressao             | 358797
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function fPrepara( cARMC )

	If ( OLE_CreateLink() < "0")
		Alert("MS-WORD nao encontrado nessa maquina!!!")
		Return
	Endif

	Processa( {|| fImprimir( cARMC ) }, "Aguarde..." )

	//FINALIZANDO OBJETO DE IMPRESSAO
	MS_Flush()
Return



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : fImprimir
// ( 0=Bloqueado;1=Aprovado N1;2=Aguar. Aprovação N1/N2;3=Aguar. ARMC;4=Aguard. NFE;5=Processo Finalizado )
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Andre (MRC)       | Função que monta o relatório	             | 358797
// ---------+-------------------+--------------------------------------------+---------------
// 31/05/16 | Andre (MRC)       | Ajustado condição para impressao da OBS    | 364706
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function fImprimir( cARMC )

	LOCAL nLinhas
	LOCAL cOBSINC	:= ""
	LOCAL nXi		:= 0
	LOCAL cTxtLinha	:= ""
	LOCAL cNFCLIE	:= ""
	LOCAL cProd		:= ""
	LOCAL nQtdTot	:= 0
	LOCAL nPesTot	:= 0

	//POSICIONANDO NO REGISTRO DE CABECALHO DO PROCESSO DE DEVOLUÇÃO
	dbSelectArea("ZA4")
	dbSetOrder( 1 )
	If dbSeek( xFilial("ZA4") + cARMC ) .AND. ZA4->ZA4_STATUS $ "4|5|"

		//POSICIONANDO NO REGISTRO DE ITENS DO PROCESSO DE DEVOLUÇÃO
		dbSelectArea("ZA5")
		dbSetOrder( 1 )
		If dbSeek( xFilial("ZA5") + ZA4->ZA4_CODIGO )

			//Chamado : 364706
			//Data    : 31/05/17
			//Montando texto do campo memo
	        cOBSINC := AllTrim( ZA4->ZA4_OBSINC )

	        While !EOF() .AND. ZA5->ZA5_FILIAL = ZA4->ZA4_FILIAL .AND. ZA5->ZA5_CODIGO = ZA4->ZA4_CODIGO

	        	cProd	:= cProd + AllTrim( ZA5->ZA5_CODPRO ) + " - " + AllTrim( ZA5->ZA5_DSCPRO ) + " ; "
				nQtdTot	:= nQtdTot + ZA5->ZA5_QUANT
				nPesTot	:= nPesTot + ZA5->ZA5_PESTOT

				dbSelectArea("ZA5")
				dbSkip()

			Enddo

			//POSICIONANDO NO REGISTRO DE DETALHES DA DEVOLUÇÃO
			dbSelectArea("ZA6")
			dbSetOrder( 1 )
			If dbSeek( xFilial("ZA6") + ZA4->ZA4_CODIGO )

				//INICIALIZA O OLE COM O MS-WORD E CRIA LINK DO PROTHEUS COM WORD
				oWord := OLE_CreateLink()

				//CRIA NOVO ARQUIVO BASEADO NO MODELO
				OLE_NewFile( oWord, cPathDOC )

				//EXIBE OU OCULTA A JANELA DO APLICATIVO WORD NO MOMENTO DO CARREGAMENTO DOS VALORES
				OLE_SetProperty( oWord, oleWdVisible, .F. )

				//EXIBE OU OCULTA APLICAÇÃO WORD
				OLE_SetProperty( oWord, oleWdWindowState, '1' )

				//PREENCHENDO INFORMAÇÕES DO DOCUMENTO
				OLE_SetDocumentVar( oWord, "armc"			, ZA4->ZA4_CODIGO 																														)
				OLE_SetDocumentVar( oWord, "emissao"		, DTOC( ZA4->ZA4_EMISSA )																												)

				//Chamado : 364706
				//Data    : 31/05/17
				OLE_SetDocumentVar( oWord, "rac"			, STR( ZA4->ZA4_NUMRAC ) + " - " + AllTrim( ZA4->ZA4_NRAC )																				)

				OLE_SetDocumentVar( oWord, "ctrc"			, ZA6->ZA6_CTRC 																														)
				OLE_SetDocumentVar( oWord, "motorista"		, AllTrim( ZA6->ZA6_MOTORI ) 																											)
				OLE_SetDocumentVar( oWord, "placa"			, ZA6->ZA6_PLCAVA + " / " + ZA6->ZA6_PLCARR 																							)
				OLE_SetDocumentVar( oWord, "cliente"		, AllTrim( ZA4->ZA4_NOMCLI ) 																											)
				OLE_SetDocumentVar( oWord, "problema"		, AllTrim( ZA4->ZA4_DSCINC ) 																											)
				OLE_SetDocumentVar( oWord, "data"			, DTOC( ZA4->ZA4_EMISSA ) 																												)
				OLE_SetDocumentVar( oWord, "responsavel"	, AllTrim( ZA4->ZA4_USER ) 																												)
				OLE_SetDocumentVar( oWord, "disposicao"		, AllTrim( NGRetSX3Box("ZA6_DIPOSI", ZA6->ZA6_DIPOSI ) ) 																				)
				OLE_SetDocumentVar( oWord, "produto"		, AllTrim( cProd )																														)
				OLE_SetDocumentVar( oWord, "quantidade"		, STR( nQtdTot ) 																														)
				OLE_SetDocumentVar( oWord, "volume"			, AllTrim( GetAdvFVal("SX5", "X5_DESCRI", xFilial("SX5") + "ZE" + ZA6->ZA6_TPVOLU, 1, "" ) ) + " " + AllTrim( STR( ZA6->ZA6_VOLUM ) )	)
				OLE_SetDocumentVar( oWord, "peso"			, STR( nPesTot )																														)

				//Chamado : 364706
				//Data    : 31/05/17
				//Adcionando a variavel cOBSINC
				OLE_SetDocumentVar( oWord, "CAB_OBS"		, cOBSINC																																)

				//Montando variavel contendo informações de nota fiscal cliente
				dbSelectArea("ZB8")
				dbSetOrder( 1 )
				If dbSeek( xFilial("ZB8") + ZA4->ZA4_CODIGO )
					While !EOF() .AND. ZB8->ZB8_FILIAL = ZA4->ZA4_FILIAL .AND. ZB8->ZB8_CODIGO = ZA4->ZA4_CODIGO

						cNFCLIE := cNFCLIE + ZB8->ZB8_NFCLIE + " ; "

						dbSelectArea("ZB8")
						dbSkip()
					Enddo
				Endif

				OLE_SetDocumentVar( oWord, "nota"			, cNFCLIE 																																)

				//ATUALIZANDO VARIAVEIS DO WORD
				OLE_UpDateFields( oWord )

				//IMPRIMINDO ARQUIVO
				//OLE_SetProperty( oWord, oleWdPrintBack, .F. )		//IMPRIMINDO DIRETAMENTE NA IMPRESSORA
				//OLE_PrintFile( oWord, "ALL", , , )

				//SALVANDO EM FORMATO PDF
				OLE_SaveAsFile( oWord, cArqSAI + "ARMC_" + cARMC + "_" + AllTrim( ZA5->ZA5_CODPRO ) + ".PDF", "", "", .F., oleWdFormatPDF )

				Alert("Arquivo gerado no diretorio : " + cArqSAI )

				//FECHANDO DOCUMENTO
				OLE_CloseFile( oWord )

				//---Fecha o Link com o Word
				OLE_CloseLink( oWord )

			Endif

		Endif
	Else

		Alert("Devolução não possui Etapa 02 digitada, ou seja, detalhes da ARMC")

	Endif

Return