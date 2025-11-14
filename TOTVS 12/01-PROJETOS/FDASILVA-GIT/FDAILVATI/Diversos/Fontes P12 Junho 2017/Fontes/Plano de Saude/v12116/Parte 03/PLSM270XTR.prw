// #########################################################################################
// Projeto: Monitoramento TISS
// Modulo : SIGAPLS
// Fonte  : PLSM270XTR
// ---------+-------------------+-----------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+-----------------------------------------------------------
// 23/08/16 | Jonatas Almeida   | Leitura e importação de dados do arquivo .XTR
// ---------+-------------------+-----------------------------------------------------------
#DEFINE CRLF chr( 13 ) + chr( 10 )
#include "totvs.ch"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSM270XTR
Importação do arquivo de retorno .XTR

@author    Jonatas Almeida
@version   1.xx
@since     23/08/2016
/*/
//------------------------------------------------------------------------------------------
function PLSM270XTR()
	local cTitulo	:= "Importar arquivo de retorno - TISS"
	local cTexto	:= CRLF + CRLF +;
		"Esta opção irá efetuar a leitura do arquivo de retorno .XTR" + CRLF +;
		"a ser disponibilizado pela ANS e importado pela operadora"
	local aOpcoes	:= { "Processar","Cancelar" }
	local nTaman	:= 3
	local nOpc		:= aviso( cTitulo,cTexto,aOpcoes,nTaman )
	
	if( nOpc == 1 )
		obterArquivo()
	endIf
return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} obterArquivo
Abre janela de dialogo para importacao do arquivo

@author    Jonatas Almeida
@version   1.xx
@since     23/08/2016
/*/
//------------------------------------------------------------------------------------------
static function obterArquivo()
	Local cMascara	:= "Arquivos .XTR | *.xtr"
	Local cTitulo	:= "Selecione o arquivo "
	Local nMascpad	:= 0
	Local cRootPath	:= ""
	Local lSalvar	:= .T.	//.F. = Salva || .T. = Abre
	Local nOpcoes	:= nOR( GETF_LOCALHARD,GETF_ONLYSERVER )
	Local l3Server	:= .T.	//.T. = apresenta o árvore do servidor || .F. = não apresenta
	Local cFileXTR	:= ""
	Local cPath		:= ""
	Local cArqTmp	:= ""

	cFileXTR := cGetFile( cMascara,cTitulo,nMascpad,cRootPath,lSalvar,nOpcoes,l3Server )
	
	if( !empty( cFileXTR ) )
		if( at( ":\",cFileXTR ) <> 0 )	//--< COPIA ARQUIVO TEMPORARIO PARA SERVIDOR >---
			cPath := getNewPar( "MV_TISSDIR","\TISS\" ) + "TEMP\"
			
			if( !existDir( cPath ) )
				makeDir( cPath )
			endIf
			
			if( cpyT2S( cFileXTR,cPath ) )
				cArqTmp := cPath + substr( cFileXTR,rat( "\",cFileXTR ) + 1 )
				lerArquivo( cArqTmp )
				if( fErase( cArqTmp ) == -1 )	//--< EXCLUI ARQUIVO TEMPORARIO >---
					conout( "[ ERRO ]: PLSM270XTR - falha na exclusao do arquivo temporario: '" + cArqTmp + "'"  )
				endIf
			endIf
		else	//--< ARQUIVO SERVIDOR >---
			lerArquivo( cFileXTR )
		endIf
	endIf
return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} LerArquivo
Leitura do arquivo .XTR utilizado a classe TXmlManager

@author    Jonatas Almeida
@version   1.xx
@since     24/08/2016
@param     Arquivo .XTR
/*/
//------------------------------------------------------------------------------------------
static function LerArquivo( cFileXTR )
	local oXML
	local cError	:= ""
	local lOK		:= .F.
	local aCabec	:= { }
	local aGuias	:= { }
	local ans		:= { }

		oXML := TXmlManager():New()
		lOK := oXML:ReadFile( cFileXTR,,oXML:Parse_nsclean )
		
		if( !lOK )
			cError := "Erro: " + oXML:Error()
			msgalert( cError )
		else
			//--< REGISTRO NAMESPACE 'ANS' >--
			aNS := oXML:XPathGetRootNsList()
			oXML:XPathRegisterNs( aNS[ 1 ][ 1 ],aNS[ 1 ][ 2 ] )
		
			aCabec := getCabecalho( oXML )
			if( gravaCabec( 4,aCabec ) ) 
				processa( { || ( aGuias := processaGuias( oXML,aCabec ) ) },"Por favor, aguarde!","Gravando os dados do arquivo de retorno...",.F. )
				
				if( msgYesNo( "Processo finalizado com sucesso!" + CRLF + "Deseja abrir os detalhes do arquivo recém importado?" ) )
					msgRun( "Abrindo janela de detalhes...","Processando, por favor aguarde",{ || staticCall( PLSM270,PLSM270Det ) } )
				endIf
			else
				msgAlert( "Registro não encontrado no Monitoramento TISS (B4M)" )
			endIf
		endIf

return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} gravaCabec
Gravacao dos dados do cabecalho do arquivo - B4M

@author    Jonatas Almeida
@version   1.xx
@since     29/08/2016
@param     nOpc(tipo de operacao) ,aCabec(dados do cabecalho)
/*/
//------------------------------------------------------------------------------------------
static function gravaCabec( nOpc,aCabec )
	local aCampos	:= {}
	local lRet		:= .F.
	local nStatus	:= 1
	local cStatus	:= ''
	
	If Len(aCabec) > 8// 8 eh o tamanho do cabecalho retornado quando o arquivo enviado foi invalido 
		nStatus := val( aCabec[ 12 ][ 3 ] )
	EndIf
	
	if( nStatus == 0 )
		cStatus := '5'	//arq retorno sem criticas
	else
		cStatus := '6'	//arq retorno criticado
	endIf

	aadd( aCampos,{ "B4M_FILIAL"	,xFilial( "B4M" ) } )	// filial
	aadd( aCampos,{ "B4M_SUSEP"		,aCabec[ 06 ][ 3 ] } )	// operadora
	aadd( aCampos,{ "B4M_STATUS"	,cStatus } )			// Status - Arquivo de retorno
	aadd( aCampos,{ "B4M_CODUSR"	,retCodUsr() } )		// codigo usuario corrente
	aadd( aCampos,{ "B4M_TISVER"	,aCabec[ 07 ][ 3 ] } ) 	// versao TISS
	aadd( aCampos,{ "B4M_CMPLOT"	,aCabec[ 03 ][ 3 ] } )	// competencia lote
	aadd( aCampos,{ "B4M_DTPRRE"	,stod( strTran( aCabec[ 04 ][ 3 ],"-","" ) ) } )	// data de processamento do retorno
	aadd( aCampos,{ "B4M_HRPRRE"	,aCabec[ 05 ][ 3 ] } )	// hora de processamento do retorno
	//aadd( aCampos,{ "B4M_NMAREN"	,aCabec[ 08 ][ 3 ] } )	// Nome do arquivo
	If Len(aCabec) > 8
		aadd( aCampos,{ "B4M_QTRGIN"	,val( aCabec[ 09 ][ 3 ] ) } )	// Quantidade de registros incluidos
		aadd( aCampos,{ "B4M_QTRGAL"	,val( aCabec[ 10 ][ 3 ] ) } )	// Quantidade de registros alterados
		aadd( aCampos,{ "B4M_QTRGEX"	,val( aCabec[ 11 ][ 3 ] ) } )	// Quantidade de registros excluidos
		aadd( aCampos,{ "B4M_QTRGER"	,val( aCabec[ 12 ][ 3 ] ) } )	// Quantidade de registros com erros
		aadd( aCampos,{ "B4M_PRORET"	,"S" } )						// N-Nao, S-Sim
	Else
		aadd( aCampos,{ "B4M_CODREJ"	,aCabec[ 8 ][ 3 ] } )		// Codigo Rejeicao 5001	MENSAGEM ELETRÔNICA FORA DO PADRÃO TISS
	EndIf
	
	if( len( aCabec ) > 13 )
		aadd( aCampos,{ "B4M_CODREJ"	,aCabec[ 14 ][ 3 ] } )		// Codigo Rejeicao
	endIf
	
	B4M->( dbSetOrder( 1 ) ) //B4M_FILIAL+B4M_SUSEP+B4M_CMPLOT+B4M_NUMLOT+B4M_NMAREN
	if( B4M->( dbSeek( xFilial( "B4M" ) + aCabec[ 06 ][ 3 ] + aCabec[ 03 ][ 3 ] + Iif( aCabec[ 02 ][ 3 ] <> "999999999999",aCabec[ 02 ][ 3 ],"") ) ) )
		lRet := gravaMonit( nOpc,aCampos,'MODEL_B4M','PLSM270' )
	endIf
return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} getCabecalho
Leitura dos dados do cabecalho

@author    Jonatas Almeida
@version   1.xx
@since     24/08/2016

@param     oXML(XML convertido em objeto)
@return    Array contendo os dados do cabecalho
/*/
//------------------------------------------------------------------------------------------
static function getCabecalho( oXML )
	local nx		:= 0
	local aCabec	:= {}
	local aPathTag	:= {}
	local cPathTag	:= ""

	cPathTag := "/ans:mensagemEnvioANS/ans:cabecalho"

	if( oXml:XPathHasNode( cPathTag ) )
		aPathTag := { "/ans:mensagemEnvioANS/ans:cabecalho/ans:identificacaoTransacao/ans:tipoTransacao",;
			"/ans:mensagemEnvioANS/ans:cabecalho/ans:identificacaoTransacao/ans:numeroLote",;
			"/ans:mensagemEnvioANS/ans:cabecalho/ans:identificacaoTransacao/ans:competenciaLote",;
			"/ans:mensagemEnvioANS/ans:cabecalho/ans:identificacaoTransacao/ans:dataRegistroTransacao",;
			"/ans:mensagemEnvioANS/ans:cabecalho/ans:identificacaoTransacao/ans:horaRegistroTransacao",;
			"/ans:mensagemEnvioANS/ans:cabecalho/ans:registroANS",;
			"/ans:mensagemEnvioANS/ans:cabecalho/ans:versaoPadrao",;
			"/ans:mensagemEnvioANS/ans:Mensagem/ans:ansParaOperadora/ans:resumoProcessamento/ans:nomeArquivo",;
			"/ans:mensagemEnvioANS/ans:Mensagem/ans:ansParaOperadora/ans:resumoProcessamento/ans:resumoProcessamentoTotais/ans:registrosIncluidos",;
			"/ans:mensagemEnvioANS/ans:Mensagem/ans:ansParaOperadora/ans:resumoProcessamento/ans:resumoProcessamentoTotais/ans:registrosAlterados",;
			"/ans:mensagemEnvioANS/ans:Mensagem/ans:ansParaOperadora/ans:resumoProcessamento/ans:resumoProcessamentoTotais/ans:registrosExcluidos",;
			"/ans:mensagemEnvioANS/ans:Mensagem/ans:ansParaOperadora/ans:resumoProcessamento/ans:resumoProcessamentoTotais/ans:registrosComErros",;
			"/ans:mensagemEnvioANS/ans:Mensagem/ans:ansParaOperadora/ans:resumoProcessamento/ans:arquivoProcessadoPelaANS",;
			"/ans:mensagemEnvioANS/ans:Mensagem/ans:ansParaOperadora/ans:arquivoRejeitado/ans:codigoRejeicao";
		}
				
		for nx:=1 to len( aPathTag )
			if( oXml:XPathHasNode( aPathTag[ nx ] ) )
				aadd( aCabec,{ subStr( aPathTag[ nx ],rat( ":",aPathTag[ nx ])+1 ),aPathTag[ nx ],oXML:XPathGetNodeValue( aPathTag[ nx ] ) } )
			endIf
		next nx
	endIf
return aCabec

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} processaGuias
Leitura dos dados da Guia

@author    Jonatas Almeida
@version   1.xx
@since     24/08/2016

@param     oXML(arquivo .xtr),aCabec(dados do cabecalho)
@return    aray de guias processadas
/*/
//------------------------------------------------------------------------------------------
static function processaGuias( oXML,aCabec )
	local nx			:= 0
	local nz			:= 0
	local ny			:= 0
	local nCountReg		:= 0
	local nErrosGuia	:= 0
	local aGuias		:= { }
	local aErroGuia		:= { }
	local aErroItens	:= { }
	local aErroG		:= { }
	local aErroIG		:= { }
	local aPathTag		:= { }
	local aRegRej		:= { }
	local cPathTag		:= ""

	cPathTag := "/ans:mensagemEnvioANS/ans:Mensagem/ans:ansParaOperadora/ans:resumoProcessamento"

	if( oXml:XPathHasNode( cPathTag ) )
		nCountReg := oXML:XPathChildCount( cPathTag )

		//--< Leitura das tags 'registrosRejeitados' >--
		procRegua( nCountReg )
		
		for nx:=1 to nCountReg
			incProc( nCountReg )
		
			cPathTag := "/ans:mensagemEnvioANS/ans:Mensagem/ans:ansParaOperadora/ans:resumoProcessamento/ans:registrosRejeitados["+ allTrim( str( nx ) ) +"]"
			nErrosGuia := oXML:XPathChildCount( cPathTag )
			
			aPathTag := { cPathTag + "/ans:contratadoExecutante/ans:CNES",;
				cPathTag + "/ans:contratadoExecutante/ans:identificadorExecutante",;
				cPathTag + "/ans:contratadoExecutante/ans:codigoCNPJ_CPF",;
				cPathTag + "/ans:numeroGuiaPrestador",;
				cPathTag + "/ans:numeroGuiaOperadora",;
				cPathTag + "/ans:identificadorReembolso",;
				cPathTag + "/ans:dataProcessamento";
			}
			
			aRegRej		:= { }
			
			for nz:=1 to len( aPathTag )
				if( oXml:XPathHasNode( aPathTag[ nz ] ) )
					aadd( aRegRej, { subStr( aPathTag[ nz ],rat( ":",aPathTag[ nz ] )+1 ),aPathTag[ nz ],oXML:XPathGetNodeValue( aPathTag[ nz ] ) } )
				endIf
			next nz
			
			//--< ERROS E ITENS DE ERRO DA GUIA >--
			aErroGuia	:= { }
			aErroItens	:= { }
			
			for nz:=1 to nErrosGuia
				aPathTag := { cPathTag + "/ans:errosGuia["+ allTrim( str( nz ) ) +"]/ans:identificadorCampo",;
					cPathTag + "/ans:errosGuia["+ allTrim( str( nz ) ) +"]/ans:codigoErro",;
					cPathTag + "/ans:errosItensGuia["+ allTrim( str( nz ) ) +"]/ans:identProcedimento/ans:codigoTabela",;
					cPathTag + "/ans:errosItensGuia["+ allTrim( str( nz ) ) +"]/ans:identProcedimento/ans:Procedimento/ans:grupoProcedimento",;
					cPathTag + "/ans:errosItensGuia["+ allTrim( str( nz ) ) +"]/ans:identProcedimento/ans:Procedimento/ans:codigoProcedimento",;
					cPathTag + "/ans:errosItensGuia["+ allTrim( str( nz ) ) +"]/ans:denteFace",;
					cPathTag + "/ans:errosItensGuia["+ allTrim( str( nz ) ) +"]/ans:denteRegiao/ans:codDente",;
					cPathTag + "/ans:errosItensGuia["+ allTrim( str( nz ) ) +"]/ans:denteRegiao/ans:codRegiao",;
					cPathTag + "/ans:errosItensGuia["+ allTrim( str( nz ) ) +"]/ans:relacaoErros/ans:identificadorCampo",;
					cPathTag + "/ans:errosItensGuia["+ allTrim( str( nz ) ) +"]/ans:relacaoErros/ans:codigoErro";
				}
				
				aErroG  := { }
				aErroIG := { }

				for ny:=1 to len( aPathTag )
					if( oXml:XPathHasNode( allTrim( aPathTag[ nY ] ) ) )
						if( "errosGuia" $ aPathTag[ ny ] )
							aadd( aErroG, { subStr( aPathTag[ ny ],rat( ":",aPathTag[ ny ] ) + 1 ),aPathTag[ ny ],oXML:XPathGetNodeValue( aPathTag[ ny ] ) } )
						elseIf( "errosItensGuia" $ aPathTag[ ny ] )
							aadd( aErroIG, { subStr( aPathTag[ ny ],rat( ":",aPathTag[ ny ] ) + 1 ),aPathTag[ ny ],oXML:XPathGetNodeValue( aPathTag[ ny ] ) } )
						endIf
					endif
				next ny
				
				if( len( aErroG )  > 0 )
					aadd( aErroGuia,aErroG )
				endIf
				
				if( len( aErroIG )  > 0 )
					aadd( aErroItens,aErroIG )
				endIf
			next nz

			if( len( aErroGuia ) > 0 )
				aadd( aRegRej,aErroGuia )
			endIf
			
			if( len( aErroItens ) > 0 )
				aadd( aRegRej,aErroItens )
			endIf
			
			if( len( aRegRej ) > 0 )
				aadd( aGuias,aRegRej )
				gravaGuia( aCabec,aRegRej )
			endIf
		next nx
	endIf
return aGuias

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} gravaGuia
Efetua a gravação dos dados da Guia

@author    Jonatas Almeida
@version   1.xx
@since     24/08/2016

@param     aCabec(dados do cabecalho),aGuia(dados da guia)
/*/
//------------------------------------------------------------------------------------------
static function gravaGuia( aCabec,aGuia )
	local aCposB4N	:= { }
	local aCposB4O	:= { }
	local aCposB4P	:= { }
	local aErros	:= { }

	local cRegANS	:= ""
	local cCmpLote	:= ""
	local cNumLote	:= ""
	local cNGuiaOP	:= ""
	local cNGuiaPR	:= ""
	local cVerTiss	:= ""
	local cCodPro	:= ""
	local cCodGrp	:= ""
	local nPosCodErro := 0
	local nPosIDCampo := 0
	local nPosCodTabe := 0
	local nPosCodProc := 0
	local nPosGrpProc := 0

	local nx		  := 0
	local nOpc		  := 0
	
	local lRet		:= .T.
	
	cRegANS		:= aCabec[ 6 ][ 3 ]	// Registro ANS
	cCmpLote	:= aCabec[ 3 ][ 3 ]	// Competencia do lote
	cNumLote	:= aCabec[ 2 ][ 3 ]	// Numero do lote
	cVerTiss	:= aCabec[ 7 ][ 3 ] // Versao TISS
	cNGuiaOP	:= aGuia[ 5 ][ 3 ]	// Numero guia operadora
	cNGuiaPR	:= aGuia[ 4 ][ 3 ]	// Numero guia prestador
	
	//--< GUIA - B4N >--	
	B4N->( dbSetOrder( 1 ) )
	if( B4N->( dbSeek( xFilial( "B4N" ) + cRegANS + cCmpLote + cNumLote + cNGuiaOP ) ) )
		aAdd( aCposB4N,{ "B4N_STATUS",'2' } )							// Status
		lRet := gravaMonit( 4,aCposB4N,'MODEL_B4N','PLSM270B4N' )

		//--< ERROS DA GUIA - B4P >--
		aErros := aGuia[ 8 ]
		
		B4P->( dbSetOrder( 2 ) ) //B4P_FILIAL+B4P_CMPLOT+B4P_NUMLOT+B4P_NMGOPE+B4P_NMGPRE 
		for nx:=1 to len( aErros )
			if( !B4P->( dbSeek( xFilial( "B4P" ) + cCmpLote + cNumLote + cNGuiaOP + cNGuiaPR ) ) )
				cCodErro := aErros[ nx ][ 2 ][ 3 ]
				BTQ->( dbSetOrder( 1 ) ) //BTQ_FILIAL, BTQ_CODTAB, BTQ_CDTERM
				BTQ->( msSeek( xFilial( "BTQ" ) + '38' + cCodErro ) )
				cDescErro := allTrim( BTQ->BTQ_DESTER )
			
				aCposB4P := { }
				aAdd( aCposB4P,{ "B4P_FILIAL"	,xFilial( "B4P" ) } )			// Filial
				aAdd( aCposB4P,{ "B4P_CDCMGU"	,aErros[ nx ][ 1 ][ 3 ] } )		// ID campo GUIA
				aAdd( aCposB4P,{ "B4P_CDCMER"	,aErros[ nx ][ 2 ][ 3 ] } )		// Codigo Erro
				aadd( aCposB4P,{ "B4P_DESERR"	,cDescErro } ) 					// Descricao do Erro
				aAdd( aCposB4P,{ "B4P_SUSEP"	,cRegANS } )					// Registro ANS
				aAdd( aCposB4P,{ "B4P_CMPLOT"	,cCmpLote } )					// Competencia do lote
				aAdd( aCposB4P,{ "B4P_NUMLOT"	,cNumLote } )					// Numero do lote
				aAdd( aCposB4P,{ "B4P_NMGOPE"	,cNGuiaOP } )					// Numero guia operadora
				aAdd( aCposB4P,{ "B4P_NMGPRE"	,cNGuiaPR } )					// Numero guia prestador
				aAdd( aCposB4P,{ "B4P_NIVERR"	,"G" } )						// Nivel do erro
				aAdd( aCposB4P,{ "B4P_ORIERR"	,"2" } )						// 1-sistema | 2-retorno | 3-qualidade
				
				lRet := gravaMonit( 3,aCposB4P,'MODEL_B4P','PLSM270B4P' )
			endIf
		next nx
		
		//--< ERROS ITENS DA GUIA - B4P >--
		aErros := aGuia[ 9 ]
	
		B4P->( dbSetOrder( 1 ) ) //B4P_FILIAL+B4P_SUSEP+B4P_CMPLOT+B4P_NUMLOT+B4P_NMGOPE+B4P_CODPAD+B4P_CODPRO+B4P_CDCMER
		for nx:=1 to len( aErros )
			nPosCodTabe := ascan( aErros[ nx ],{ | x | x[ 1 ] == "codigoTabela" } )
			nPosCodProc := ascan( aErros[ nx ],{ | x | x[ 1 ] == "codigoProcedimento" } )
			nPosCodErro := ascan( aErros[ nx ],{ | x | x[ 1 ] == "codigoErro" } )
			nPosIDCampo := ascan( aErros[ nx ],{ | x | x[ 1 ] == "identificadorCampo" } )
			nPosGrpProc := ascan( aErros[ nx ],{ | x | x[ 1 ] == "grupoProcedimento" } )
			
			if( nPosCodErro <> 0 .and. nPosCodProc <> 0 )
				//--< ATUALIZA STATUS B4O - EVENTOS >---
				cCodPro := ""
				cCodGrp := ""
				
				if( nPosCodProc == 0 )
					cCodPro := space( tamSX3( "B4O_CODPRO" )[ 1 ] )
				else
					cCodPro := aErros[ nx ][ nPosCodProc ][ 3 ]
				endIf
				
				if( nPosGrpProc == 0 )
					cCodGrp := space( tamSX3( "B4O_CODGRU" )[ 1 ] )
				else
					cCodGrp := aErros[ nx ][ nPosGrpProc ][ 3 ]
				endIf
				
				B4O->( dbSetOrder( 5 ) ) //B4O_FILIAL+B4O_SUSEP+B4O_CMPLOT+B4O_NUMLOT+B4O_NMGOPE+B4O_CODGRU+B4O_CODTAB+B4O_CODPRO
				if( B4O->( dbSeek( xFilial( "B4O" ) + cRegANS + cCmpLote + cNumLote + cNGuiaOP + cCodGrp + cCodPro ) ) )
					aadd( aCposB4O,{ "B4O_STATUS"	,'2' } )									// Alteracao de Status
					lRet := gravaMonit( 4,aCposB4O,'MODEL_B4O','PLSM270B4O' )
				endIf

				//if( !B4P->( dbSeek( xFilial( "B4P" ) + cRegANS + cCmpLote + cNumLote + cNGuiaOP + aErros[ nx ][ nPosCodTabe ][ 3 ] + aErros[ nx ][ nPosCodProc ][ 3 ] +  aErros[ nx ][ nPosCodErro ][ 3 ] ) ) )
				B4P->( dbSetOrder( 1 ) )
				if( !B4P->( dbSeek( xFilial( "B4P" ) + cRegANS + cCmpLote + cNumLote + cNGuiaOP + aErros[ nx ][ nPosCodTabe ][ 3 ] + aErros[ nx ][ nPosCodProc ][ 3 ] ) ) )
					cCodErro := aErros[ nx ][ nPosCodErro ][ 3 ]
					BTQ->( dbSetOrder( 1 ) ) //BTQ_FILIAL, BTQ_CODTAB, BTQ_CDTERM
					BTQ->( msSeek( xFilial( "BTQ" ) + '38' + cCodErro ) )
					cDescErro := allTrim( BTQ->BTQ_DESTER )
				
					aCposB4P := { }
					aAdd( aCposB4P,{ "B4P_FILIAL"	,xFilial( "B4P" ) } )					// Filial
					aAdd( aCposB4P,{ "B4P_CDCMGU"	,aErros[ nx ][ nPosIDCampo ][ 3 ] } )	// ID campo GUIA
					aAdd( aCposB4P,{ "B4P_CDCMER"	,aErros[ nx ][ nPosCodErro ][ 3 ] } )	// Codigo Erro
					aadd( aCposB4P,{ "B4P_DESERR"	,cDescErro } ) 							// Descricao do Erro
					aAdd( aCposB4P,{ "B4P_SUSEP"	,cRegANS } )							// Registro ANS
					aAdd( aCposB4P,{ "B4P_CMPLOT"	,cCmpLote } )							// Competencia do lote
					aAdd( aCposB4P,{ "B4P_NUMLOT"	,cNumLote } )							// Numero do lote
					aAdd( aCposB4P,{ "B4P_NMGOPE"	,cNGuiaOP } )							// Numero guia operadora
					aAdd( aCposB4P,{ "B4P_NMGPRE"	,cNGuiaPR } )							// Numero guia prestador
					aAdd( aCposB4P,{ "B4P_CODPRO"	,aErros[ nx ][ nPosCodProc ][ 3 ] } )	// Codigo Procedimento
					aAdd( aCposB4P,{ "B4P_CODPAD"	,aErros[ nx ][ nPosCodTabe ][ 3 ] } )	// Codigo Tabela Padrao
					aAdd( aCposB4P,{ "B4P_NIVERR"	,"E" } )								// Nivel do erro
					aAdd( aCposB4P,{ "B4P_ORIERR"	,"2" } )								// 1-sistema | 2-retorno | 3-qualidade
					lRet := gravaMonit( 3,aCposB4P,'MODEL_B4P','PLSM270B4P' )
				endIf
			endIf
		next nx
	endIf
return lRet
//--< fim de arquivo >----------------------------------------------------------------------