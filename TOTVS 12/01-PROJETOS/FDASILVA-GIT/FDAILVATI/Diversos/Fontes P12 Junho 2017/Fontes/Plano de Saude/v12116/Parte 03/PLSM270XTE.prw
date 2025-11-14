// #########################################################################################
// Projeto: Monitoramento TISS
// Modulo : SIGAPLS
// Fonte  : PLSM270XTE
// ---------+-------------------+-----------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+-----------------------------------------------------------
// 01/09/16 | Jonatas Almeida   | Gerador do arquivo Operadora para ANS
// ---------+-------------------+-----------------------------------------------------------

#include "fileIO.ch"
#include "protheus.ch"
#include "xmlxfun.ch"
#include "totvs.ch"
#define F_BLOCK  512
#define CRLF chr( 13 ) + chr( 10 )

Static cNmHash    := "hashMonitoramento.tmp"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSM270XTE
Gerador do arquivo Operadora para ANS - Tela Inicial

@author    Jonatas Almeida
@version   1.xx
@since     1/09/2016
/*/
//------------------------------------------------------------------------------------------
function PLSM270XTE()
	local cTitulo	:= "Gerar arquivo para ANS - TISS"
	local cTexto	:= CRLF + CRLF + "Gerador do arquivo Operadora para ANS"

	local aOpcoes	:= { "Gerar arquivo","Cancelar" }
	local nTaman	:= 3
	local nOpc		:= aviso( cTitulo,cTexto,aOpcoes,nTaman )
	local lEnd		:= .T.
	
	If B4M->B4M_STATUS == '2' .And. !MsgYesNo("Lote possui criticas. Deseja gerar o arquivo assim mesmo ?")
		nOpc := 0
	EndIf
	
	if( nOpc == 1 )
		processa( { | lEnd | geraArquivo(@lEnd) }, "Aguarde...","Carregando dados...",lEnd )
	endIf
return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} geraArquivo
Gerador do arquivo Operadora para ANS - Processamento dos dados

@author    Jonatas Almeida
@version   1.xx
@since     1/09/2016
/*/
//------------------------------------------------------------------------------------------
static function geraArquivo(lEnd)
	local cMascara	:= "Arquivos .XTE | *.xte"
	local cTitulo	:= "Selecione o local"
	local nMascpad	:= 0
	local cRootPath	:= ""
	local lSalvar	:= .F.	//.F. = Salva || .T. = Abre
	local nOpcoes	:= nOR( GETF_LOCALHARD,GETF_ONLYSERVER,GETF_RETDIRECTORY )
	local cNomeArq	:= getNomeArq()
	local cPathXTE	:= ""
	local nCabXml	:= 0
	local nArqFull	:= 0
	local nBytes	:= 0
	local cCabTMP	:= ""
	local cDetTMP	:= ""
	local cXmlTMP	:= ""
	local cBuffer	:= ""
	local lFinal	:= .F.
	local lFlagTmp	:= .F.
	local cPath		:= ""
	local cNewPath	:= ""
	local aPerg		:= {}
	local aRetP		:= {}
	local lFlagDef	:= .F.
	local l3Server:= .F.
	local lPrcXTE	:= .T.//Processa gravacao do arquivo .XTE
	private nNmHash 
	private _cHashCtd	:= ""
	default lEnd	:= .F. 

	cPathXTE := cGetFile( cMascara,cTitulo,nMascpad,cRootPath,lSalvar,nOpcoes,l3Server )
	
	If  !Empty(cPathXTE)
	 
		aadd( aPerg,{ 2,"Gerar arquivo ","2",{ "1=Definitivo","2=Conferencia" },50,/*'.T.'*/,.T. } )
		
		If paramBox( aPerg,"Parâmetros - Processa arquivo de envio ANS",aRetP,/*bOK*/,/*aButtons*/,/*lCentered*/,/*nPosX*/,/*nPosy*/,/*oDlgWizard*/,/*cLoad*/'PLSM270XTEflg',/*lCanSave*/.T.,/*lUserSave*/.T. ) 
			lFlagDef := iif( allTrim( aRetP[ 1 ] ) == "1",.T.,.F. )
		Else
			lPrcXTE := .F.
		EndIf
				
		If lPrcXTE//Continua com a gravacao 
		
			nArqFull := fCreate( cPathXTE+cNomeArq,FC_NORMAL )
	
			If nArqFull > 0 		
		
				nNmHash := fCreate( lower( cPathXTE+cNmHash ),0,,.F. )
				cCabTMP := geraCabec( cPathXTE,cNomeArq )
				cDetTMP := geraGuias(@lEnd)
			
				If !lEnd
	
					//-------------------------------------------------------------------
					//--< Append cabecalho TMP >--
					//-------------------------------------------------------------------
					nCabXml := fOpen( cCabTMP,FO_READ )
	
					if( nCabXml <= 0 )
						msgAlert( "Não foi possível abrir o arquivo " + cCabTMP )
					else
						lFinal	:= .F.
						nBytes	:= 0
						cBuffer	:= ""
					
						Do While !lFinal
							nBytes := fRead( nCabXml,@cBuffer,F_BLOCK )
							
							if( fWrite( nArqFull,cBuffer,nBytes ) < nBytes )
								lFinal := .T.
							else
								lFinal := ( nBytes == 0 )
							endIf
						EndDo
			
						fClose( nCabXml )
						fErase( cCabTMP )
					endIf
					//-------------------------------------------------------------------
					//--< Append detalhes TMP >--		
					//-------------------------------------------------------------------
					nTmpXml := fOpen( cDetTMP,FO_READ )
	
					if( nTmpXml <= 0 )
						msgAlert( "Não foi possível abrir o arquivo " + cDetTMP )
					else
						lFinal	:= .F.
						nBytes	:= 0
						cBuffer	:= ""
							
						Do While !lFinal
							nBytes := fRead( nTmpXml,@cBuffer,F_BLOCK )
							if( fWrite( nArqFull,cBuffer,nBytes ) < nBytes )
								lFinal := .T.
							Else
								lFinal := ( nBytes == 0 )
							EndIf
						EndDo
					
						fClose( nTmpXml )
						fErase( cDetTMP )
					endIf
			
					//-------------------------------------------------------------------
					//--< Calculo e inclusao do HASH no arquivo >--		
					//-------------------------------------------------------------------
					fClose( nNmHash )
					cHash := A270Hash( cPathXTE+cNmHash,nNmHash )
					cXmlTMP := A270Tag( 1,'ans:epilogo','',.T.,.F.,.T. )
					cXmlTMP += A270Tag( 2,'ans:hash',upper( cHash ),.T.,.T.,.T. )
					cXmlTMP += A270Tag( 1,'ans:epilogo','',.F.,.T.,.T. )
					cXmlTMP += A270Tag( 0,"ans:mensagemEnvioANS",'',.F.,.T.,.T. )
					fWrite( nArqFull,cXmlTMP )
					fClose( nArqFull )
						
					if( at( ":\",cPathXTE ) <> 0 )
						cPath := getNewPar( "MV_TISSDIR","\TISS\" ) + "TEMP\"
					
						if( !existDir( cPath ) )
							makeDir( cPath )
						endIf
					
						if( cpyT2S( cPathXTE+cNomeArq,cPath ) )
							cNewPath := cPath
							lFlagTmp := .T.
						endIf
					else
						cNewPath := cPathXTE 
					endIf
				
					if( validXML( cNewPath+cNomeArq,GetNewPar( "MV_TISSDIR","\TISS\" ) + "schemas\tissMonitoramentoV"+ allTrim( strTran( B4M->B4M_TISVER,".","_" ) ) +".xsd" ) )
				
						If B4M->B4M_STATUS <> '2'//Diferente de criticado no processametno
							if( lFlagDef )
								atualizaCabec( cNomeArq,allTrim( time() ) )
								flgGuias( B4M->B4M_NUMLOT,B4M->B4M_CMPLOT,B4M->B4M_SUSEP )	
					
								aCampos := { }
								aadd( aCampos,{ "B4M_FILIAL"	,xFilial( "B4M" ) } )	// filial
								aadd( aCampos,{ "B4M_SUSEP"		,B4M->B4M_SUSEP } )		// operadora
								aadd( aCampos,{ "B4M_CMPLOT"	,B4M->B4M_CMPLOT } )	// competencia lote
								aadd( aCampos,{ "B4M_NUMLOT"	,B4M->B4M_NUMLOT } )	// numero de lote
								aadd( aCampos,{ "B4M_STATUS"	,'3' } )				// Arq. envio (sem criticas)
								gravaMonit( 4,aCampos,'MODEL_B4M','PLSM270' )
		 
								
							endIf
					
							msgInfo( 'Arquivo gerado com sucesso!' )
				
						Else//If B4M->B4M_STATUS <> '2'
							MsgInfo("Nao enviar para a ANS!" + CRLF + "Arquivo de conferencia gerado. Lote possui criticas e nao foi atualizado")
						EndIf
	
					else//if( validXML(
						
						aCampos := { }
						aadd( aCampos,{ "B4M_FILIAL"	,xFilial( "B4M" ) } )	// filial
						aadd( aCampos,{ "B4M_SUSEP"		,B4M->B4M_SUSEP } )		// operadora
						aadd( aCampos,{ "B4M_CMPLOT"	,B4M->B4M_CMPLOT } )	// competencia lote
						aadd( aCampos,{ "B4M_NUMLOT"	,B4M->B4M_NUMLOT } )	// numero de lote
						aadd( aCampos,{ "B4M_STATUS"	,'4' } )				// Arq. envio (criticado)
						gravaMonit( 4,aCampos,'MODEL_B4M','PLSM270' )
						
						If lFlagDef 
							atualizaCabec( cNomeArq,allTrim( time() ) )
							flgGuias( B4M->B4M_NUMLOT,B4M->B4M_CMPLOT,B4M->B4M_SUSEP )	
						EndIf						
						
					endIf
				Else
				
					If File(cPathXTE+cNomeArq)
						fClose( nArqFull )
						fErase(cPathXTE+cNomeArq)
					EndIf
				
					If File(cPathXTE+cNmHash)
						fClose( nNmHash )
						fErase(cPathXTE+cNmHash)
					EndIf
			
				EndIf//If !lEnd
			Else//If nArqFull > 0
				MsgInfo("Nao foi possivel criar o arquivo: " + allTrim( cNomeArq ) )		
			EndIf
		EndIf//If lPrcXTE
	EndIf//If  !Empty(cPathXTE)
return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} geraCabec
Compoe os dados do cabecalho do arquivo

@author    Jonatas Almeida
@version   1.xx
@since     1/09/2016

@param     cPathXTE = caminho do arquivo
@param     cNomeArq = nome do arquivo
@return    cNMCabTMP = nome do arquivo
/*/
//------------------------------------------------------------------------------------------
static function geraCabec( cPathXTE,cNomeArq )
	local cXTE := ""
	local cHorComp		:= allTrim( time() )
	local cNMCabTMP		:= allTrim( getNextAlias() ) + ".tmp"
	local nArqCabTMP	:= fCreate( cNMCabTMP,FC_NORMAL )
	
	cXTE := '<?xml version="1.0" encoding="ISO-8859-1"?>' + CRLF
	cXTE += '<ans:mensagemEnvioANS xmlns:ans="http://www.ans.gov.br/padroes/tiss/schemas" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://www.ans.gov.br/padroes/tiss/schemas">' + CRLF
	cXTE += A270Tag( 1,"ans:cabecalho",'',.T.,.F.,.T. )
	cXTE += A270Tag( 2,"ans:identificacaoTransacao",'',.T.,.F.,.T. )
	cXTE += A270Tag( 3,"ans:tipoTransacao",'MONITORAMENTO',.T.,.T.,.T. )
	cXTE += A270Tag( 3,"ans:numeroLote",allTrim( B4M->( B4M_NUMLOT ) ),.T.,.T.,.T. )
	cXTE += A270Tag( 3,"ans:competenciaLote",allTrim( B4M->( B4M_CMPLOT ) ),.T.,.T.,.T. )
	cXTE += A270Tag( 3,"ans:dataRegistroTransacao", convDataXML( dDataBase ) ,.T.,.T.,.T. )
	cXTE += A270Tag( 3,"ans:horaRegistroTransacao",cHorComp,.T.,.T.,.T.,.F. )
	cXTE += A270Tag( 2,"ans:identificacaoTransacao",'',.F.,.T.,.T. )
	cXTE += A270Tag( 2,"ans:registroANS",allTrim( B4M->( B4M_SUSEP ) ),.T.,.T.,.T. )
	cXTE += A270Tag( 2,"ans:versaoPadrao",allTrim( B4M->( B4M_TISVER ) ),.T.,.T.,.T.,.F. )
	cXTE += A270Tag( 1,"ans:cabecalho",'',.F.,.T.,.T. )

	if( nArqCabTMP == -1 )
		msgAlert( "Não conseguiu criar o arquivo!" )
	else	
		fWrite( nArqCabTMP,cXTE )
		fClose( nArqCabTMP )
		
		fwrite( nNmHash,_cHashCtd )
	endIf	
return cNMCabTMP

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} atualizaCabec
Gerador do arquivo Operadora para ANS - Tela Inicial

@author    Jonatas Almeida
@version   1.xx
@since     1/09/2016

@param     cPath = caminho do arquivo
@param     cNome = nome do arquivo
@param     cConteudo = conteudo do arquivo
@param     cHorComp = horario de geracao do arquivo

@return    lRet = Flag indicando se atualizou ou nao os dados de cabecalho (B4M)
/*/
//------------------------------------------------------------------------------------------
static function atualizaCabec( cNome,cHorComp )
	local aCampos	:= {}
	local lRet		:= .F.
			
	aadd( aCampos,{ "B4M_NMAREN"	,cNome		} )
	aadd( aCampos,{ "B4M_DTPREN"	,dDataBase	} )
	aadd( aCampos,{ "B4M_HRPREN"	,cHorComp	} )
	
	lRet := gravaMonit( 4,aCampos,'MODEL_B4M','PLSM270' )
return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} getNomeArq
Gerador de numerico sequencial para controle da nomenclatura do arquivo

@author    Jonatas Almeida
@version   1.xx
@since     1/09/2016

@return    cNumSeq = Numero sequencial
/*/
//------------------------------------------------------------------------------------------
static function getNomeArq()
	local cWhere	:= ""
	local cAlias	:= getNextAlias()
	local cNumSeq	:= superGetMv( "MV_PLSQXTE",.F.,"" )
	local aPergs	:= { }
	local __aRet		:= { }
	
	if( empty( B4M->B4M_NMAREN ) )
		cWhere	:= "%B4M.B4M_SUSEP = '"+ B4M->( B4M_SUSEP ) + "' AND "
		cWhere	+= "B4M.B4M_CMPLOT = '"+ B4M->( B4M_CMPLOT ) +"' AND "
		cWhere	+= "B4M.B4M_NMAREN <> ' ' %"

		beginSQL Alias cAlias
			SELECT MAX( B4M.B4M_NMAREN ) NUMSEQ
			FROM
			%table:B4M% B4M
			WHERE
			B4M.B4M_FILIAL = %xFilial:B4M% AND
			%exp:cWhere% AND
			B4M.%notDel%
		endSQL

		( cAlias )->( dbGoTop() )

		if( !empty( ( cAlias )->( NUMSEQ ) ) )
			cNumSeq := strTran( ( cAlias )->( NUMSEQ ),".xte","" )
			cNumSeq := allTrim( soma1( cNumSeq ) )
			cNumSeq := cNumSeq + ".xte"
		else
			if( !empty( cNumSeq ) .and. B4M->B4M_CMPLOT < cNumSeq )
				aadd( aPergs,{ 1,"Num. Seq. p/ o lote: " + allTrim( B4M->B4M_CMPLOT ),space( 4 ),"@!",'.T.',''/*F3*/,/*'.T.'*/,70,.T. } )
				if( paramBox( aPergs,"Parâmetros - Numero Sequencial",__aRet,/*bOK*/,/*aButtons*/,/*lCentered*/.T.,/*nPosX*/,/*nPosy*/,/*oDlgWizard*/,/*cLoad*/'PLSM270XTE',/*lCanSave*/.T.,/*lUserSave*/.T. ) )
					cNumSeq	:= allTrim( B4M->B4M_SUSEP ) + allTrim( B4M->B4M_CMPLOT ) + allTrim( __aRet[ 1 ] ) + ".xte"
				endIf
			else
				cNumSeq := allTrim( B4M->B4M_SUSEP ) + allTrim( B4M->B4M_CMPLOT ) + "0001.xte"
			endIf
		endIf

		( cAlias )->( dbCloseArea() )
	else
		cNumSeq := allTrim( B4M->B4M_NMAREN )
	endIf

return cNumSeq

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} geraGuias
Grava os dados obtidos na consulta no arquivo .XTE

@author    Jonatas Almeida
@version   1.xx
@since     1/09/2016

@return    cNMArq = Nome do arquivo
/*/
//------------------------------------------------------------------------------------------
static function geraGuias(lEnd) 
	local cAlias	:= getGuias()
	local cNMArq	:= allTrim( getNextAlias() ) + ".tmp"
	local nArq		:= fCreate( cNMArq,FC_NORMAL )
	local cXTEAux	:= ""
	local cXTEPac	:= ""
	local cGuia		:= ""
	local cItemGuia:= ""
	local cChvPct		:= ""
	default lEnd	:= .F.
	
	if( nArq == -1 )
		msgAlert( "Não foi possível criar o arquivo!" )
	else	
	    cXTEAux := A270Tag( 1,"ans:Mensagem",'',.T.,.F.,.T. )
	    cXTEAux += A270Tag( 2,"ans:operadoraParaANS",'',.T.,.F.,.T. )
	    fWrite( nArq,cXTEAux )
		
		procRegua( ( cAlias )->( recCount() ) )
		
		while( ( cAlias )->( !eof() ) )
		
			ProcessMessage()
			
			If lEnd
				alert( 'Execução cancelada pelo usuário.' )
				exit
			EndIf

			cXTEAux := ""
			_cHashCtd := ""
			
			incProc( "Gerando dados para o arquivo de envio" )
			 
			/* Dados da guia - inicio */
			If cGuia <> ( cAlias )->(B4N_SUSEP+B4N_CMPLOT+B4N_NUMLOT+B4N_NMGOPE+B4N_CODRDA)

				cGuia := ( cAlias )->(B4N_SUSEP+B4N_CMPLOT+B4N_NUMLOT+B4N_NMGOPE+B4N_CODRDA)
				cXTEAux += A270Tag( 3,"ans:guiaMonitoramento",'',.T.,.F.,.T. )
				cXTEAux += A270Tag( 4,"ans:tipoRegistro",allTrim( ( cAlias )->( B4N_TPRGMN ) ),.T.,.T.,.T. )
				cXTEAux += A270Tag( 4,"ans:versaoTISSPrestador", getVerTISS( allTrim( ( cAlias )->( B4N_VTISPR ) ) ) ,.T.,.T.,.F. )
				cXTEAux += A270Tag( 4,"ans:formaEnvio",allTrim( ( cAlias )->( B4N_FORENV ) ),.T.,.T.,.T. )
				cXTEAux += A270Tag( 4,"ans:dadosContratadoExecutante",'',.T.,.F.,.T. )
			
				if( ! empty( allTrim( ( cAlias )->( B4N_CNES ) ) ) )
					cXTEAux += A270Tag( 5,"ans:CNES",allTrim( ( cAlias )->( B4N_CNES ) ),.T.,.T.,.T. )
				else
					cXTEAux += A270Tag( 5,"ans:CNES",'1',.T.,.T.,.T. )
				endIf
			
				cXTEAux += A270Tag( 5,"ans:identificadorExecutante",iif( allTrim( ( cAlias )->( B4O_IDEEXC ) ) == 'F','2','1'),.T.,.T.,.T. )
				cXTEAux += A270Tag( 5,"ans:codigoCNPJ_CPF",allTrim( ( cAlias )->( B4O_CPFCNP ) ),.T.,.T.,.T. )
				cXTEAux += A270Tag( 5,"ans:municipioExecutante",allTrim( ( cAlias )->( B4N_CDMNEX ) ),.T.,.T.,.T. )
				cXTEAux += A270Tag( 4,"ans:dadosContratadoExecutante",'',.F.,.T.,.T. )
				cXTEAux += A270Tag( 4,"ans:registroANSOperadoraIntermediaria",allTrim( ( cAlias )->( B4N_RGOPIN ) ),.T.,.T.,.F. )
				cXTEAux += A270Tag( 4,"ans:dadosBeneficiario",'',.T.,.F.,.T. )
				cXTEAux += A270Tag( 5,"ans:identBeneficiario",'',.T.,.F.,.T. )
			
				if( ! empty( allTrim( ( cAlias )->( B4N_NUMCNS ) ) ) )
					cXTEAux += A270Tag( 6,"ans:numeroCartaoNacionalSaude",allTrim( ( cAlias )->( B4N_NUMCNS ) ),.T.,.T.,.T. )
				else
					cXTEAux += A270Tag( 6,"ans:dadosSemCartao",'',.T.,.F.,.T. )
					cXTEAux += A270Tag( 7,"ans:sexo",allTrim( ( cAlias )->( B4N_SEXO ) ),.T.,.T.,.T. )
					cXTEAux += A270Tag( 7,"ans:dataNascimento",convDataXML( ( cAlias )->( B4N_DATNAS ) ),.T.,.T.,.T. )
					cXTEAux += A270Tag( 7,"ans:municipioResidencia",allTrim( ( cAlias )->( B4N_CDMNRS ) ),.T.,.T.,.T. )
					cXTEAux += A270Tag( 6,"ans:dadosSemCartao",'',.F.,.T.,.T. )
				endIf

				cXTEAux += A270Tag( 5,"ans:identBeneficiario",'',.F.,.T.,.T. )
				cXTEAux += A270Tag( 5,"ans:numeroRegistroPlano",allTrim( ( cAlias )->( B4N_SCPRPS ) ),.T.,.T.,.T. )
				cXTEAux += A270Tag( 4,"ans:dadosBeneficiario",'',.F.,.T.,.T. )
				cXTEAux += A270Tag( 4,"ans:tipoEventoAtencao",allTrim( ( cAlias )->( B4N_TPEVAT ) ),.T.,.T.,.T. )
			
				if( ! empty( allTrim( ( cAlias )->( B4N_OREVAT ) ) ) )
					cXTEAux += A270Tag( 4,"ans:origemEventoAtencao",allTrim( ( cAlias )->( B4N_OREVAT ) ),.T.,.T.,.T. )
				else
					cXTEAux += A270Tag( 4,"ans:origemEventoAtencao",'1',.T.,.T.,.T. )
				endIf
				
				if( empty( ( cAlias )->( B4N_NMGPRE ) ) )
					cXTEAux += A270Tag( 4,"ans:numeroGuia_prestador",allTrim( ( cAlias )->( B4N_NMGOPE ) ),.T.,.T.,.T. )
				else
					cXTEAux += A270Tag( 4,"ans:numeroGuia_prestador",allTrim( ( cAlias )->( B4N_NMGPRE ) ),.T.,.T.,.T. )
				endIf

				cXTEAux += A270Tag( 4,"ans:numeroGuia_operadora",allTrim( ( cAlias )->( B4N_NMGOPE ) ),.T.,.T.,.T. )
			
				if( ! empty( allTrim( ( cAlias )->( B4N_IDEREE ) ) ) )
					cXTEAux += A270Tag( 4,"ans:identificacaoReembolso",allTrim( ( cAlias )->( B4N_IDEREE ) ),.T.,.T.,.T. )
				else
					cXTEAux += A270Tag( 4,"ans:identificacaoReembolso",'1',.T.,.T.,.T. )
				endIf

				cXTEAux += A270Tag( 4,"ans:guiaSolicitacaoInternacao",allTrim( ( cAlias )->( B4N_SOLINT ) ),.T.,.T.,.F. )
			
				if( B4M->B4M_TISVER == "3.03.00" )//Esse tratamento foi realizado devido a sequencia das tags
					cXTEAux += A270Tag( 4,"ans:numeroGuiaSPSADTPrincipal",allTrim( ( cAlias )->( B4N_NMGPRI ) ),.T.,.T.,.F. )
					if( ! empty( ( cAlias )->( B4O_DATSOL ) ) )
						cXTEAux += A270Tag( 4,"ans:dataSolicitacao",convDataXML( ( cAlias )->( B4O_DATSOL ) ),.T.,.T.,.T. )
					endIf
				elseIf( B4M->B4M_TISVER >= "3.03.01" )
					if( ! empty( ( cAlias )->( B4O_DATSOL ) ) )
						cXTEAux += A270Tag( 4,"ans:dataSolicitacao",convDataXML( ( cAlias )->( B4O_DATSOL ) ),.T.,.T.,.T. )
					EndIf
					cXTEAux += A270Tag( 4,"ans:numeroGuiaSPSADTPrincipal",allTrim( ( cAlias )->( B4N_NMGPRI ) ),.T.,.T.,.F. )
				endIf

				If !Empty( (cAlias)->(B4O_DATAUT) )
					cXTEAux += A270Tag( 4,"ans:dataAutorizacao",convDataXML( ( cAlias )->( B4O_DATAUT ) ),.T.,.T.,.T. )
				EndIf
			
				if( ! empty( ( cAlias )->( B4O_DATREA ) ) )
					cXTEAux += A270Tag( 4,"ans:dataRealizacao",convDataXML( ( cAlias )->( B4O_DATREA ) ),.T.,.T.,.F. )
				endIf
			
				if( ! empty( ( cAlias )->( B4O_DTINFT ) ) )
					cXTEAux += A270Tag( 4,"ans:dataInicialFaturamento",convDataXML( ( cAlias )->( B4O_DTINFT ) ),.T.,.T.,.T. )
				endIf
			
				if( ! empty( ( cAlias )->( B4O_DTFIFT ) ) )
					cXTEAux += A270Tag( 4,"ans:dataFimPeriodo",convDataXML( ( cAlias )->( B4O_DTFIFT ) ),.T.,.T.,.F. )
				endIf
			
				if( ! empty( ( cAlias )->( B4O_DTPROT ) ) )
					cXTEAux += A270Tag( 4,"ans:dataProtocoloCobranca",convDataXML( ( cAlias )->( B4O_DTPROT ) ),.T.,.T.,.F. )
				endIf
			
				if( ! empty( ( cAlias )->( B4O_DTPAGT ) ) )
					cXTEAux += A270Tag( 4,"ans:dataPagamento",convDataXML( ( cAlias )->( B4O_DTPAGT ) ),.T.,.T.,.F. )
				endIf
			
				cXTEAux += A270Tag( 4,"ans:dataProcessamentoGuia",convDataXML( ( cAlias )->( B4N_DTPRGU ) ),.T.,.T.,.T. )
				cXTEAux += A270Tag( 4,"ans:tipoConsulta",allTrim( ( cAlias )->( B4O_TIPCON ) ),.T.,.T.,.F. )
				cXTEAux += A270Tag( 4,"ans:cboExecutante",allTrim( ( cAlias )->( B4O_CBOS ) ),.T.,.T.,.F. )
				cXTEAux += A270Tag( 4,"ans:indicacaoRecemNato",allTrim( ( cAlias )->( B4N_INAVIV ) ),.T.,.T.,.F. )
				cXTEAux += A270Tag( 4,"ans:indicacaoAcidente",allTrim( ( cAlias )->( B4N_INDACI ) ),.T.,.T.,.F. )
				cXTEAux += A270Tag( 4,"ans:caraterAtendimento",allTrim( ( cAlias )->( B4N_TIPADM ) ),.T.,.T.,.F. )
				cXTEAux += A270Tag( 4,"ans:tipoInternacao",allTrim( ( cAlias )->( B4N_TIPINT ) ),.T.,.T.,.F. )
				cXTEAux += A270Tag( 4,"ans:regimeInternacao",allTrim( ( cAlias )->( B4N_REGINT ) ),.T.,.T.,.F. )
			
				if( ! empty( allTrim( ( cAlias )->( B4N_CODCID ) ) ) )
					cXTEAux += A270Tag( 4,"ans:diagnosticosCID10",'',.T.,.F.,.T. )
					cXTEAux += A270Tag( 5,"ans:diagnosticoCID",allTrim( ( cAlias )->( B4N_CODCID ) ),.T.,.T.,.F. )
					cXTEAux += A270Tag( 4,"ans:diagnosticosCID10",'',.F.,.T.,.T. )
				endIf
			
				cXTEAux += A270Tag( 4,"ans:tipoAtendimento",allTrim( ( cAlias )->( B4N_TIPATE ) ),.T.,.T.,.F. )
				cXTEAux += A270Tag( 4,"ans:tipoFaturamento",allTrim( ( cAlias )->( B4N_TIPFAT ) ),.T.,.T.,.F. )
				cXTEAux += A270Tag( 4,"ans:diariasAcompanhante",allTrim( ( cAlias )->( B4N_DIAACP ) ),.T.,.T.,.F. )
				cXTEAux += A270Tag( 4,"ans:diariasUTI",allTrim( ( cAlias )->( B4O_DIAUTI ) ),.T.,.T.,.F. )
				cXTEAux += A270Tag( 4,"ans:motivoSaida",allTrim( ( cAlias )->( B4N_MOTSAI ) ),.T.,.T.,.F. )
				cXTEAux += A270Tag( 4,"ans:valoresGuia",'',.T.,.F.,.T. )
				cXTEAux += A270Tag( 5,"ans:valorTotalInformado",allTrim( str( round( ( cAlias )->( B4N_VLTINF ),2 ) ) ),.T.,.T.,.T.,.F. )
				cXTEAux += A270Tag( 5,"ans:valorProcessado",allTrim( str( round( ( cAlias )->( B4N_VLTPRO ),2 ) ) ),.T.,.T.,.T.,.F. )
				cXTEAux += A270Tag( 5,"ans:valorTotalPagoProcedimentos",allTrim( str( round( ( cAlias )->( B4N_VLTPGP ),2 ) ) ),.T.,.T.,.T.,.F. )
				cXTEAux += A270Tag( 5,"ans:valorTotalDiarias",allTrim( str( round( ( cAlias )->( B4N_VLTDIA ),2 ) ) ),.T.,.T.,.T.,.F. )
				cXTEAux += A270Tag( 5,"ans:valorTotalTaxas",allTrim( str( round( ( cAlias )->( B4N_VLTTAX ),2 ) ) ),.T.,.T.,.T.,.F. )
				cXTEAux += A270Tag( 5,"ans:valorTotalMateriais",allTrim( str( round( ( cAlias )->( B4N_VLTMAT ),2 ) ) ),.T.,.T.,.T.,.F. )
				cXTEAux += A270Tag( 5,"ans:valorTotalOPME",allTrim( str( round( ( cAlias )->( B4N_VLTOPM ),2 ) ) ),.T.,.T.,.T.,.F. )
				cXTEAux += A270Tag( 5,"ans:valorTotalMedicamentos",allTrim( str( round( ( cAlias )->( B4N_VLTMED ),2 ) ) ),.T.,.T.,.T.,.F. )
				cXTEAux += A270Tag( 5,"ans:valorGlosaGuia",allTrim( str( round( ( cAlias )->( B4N_VLTGLO ),2 ) ) ),.T.,.T.,.T.,.F. )
				cXTEAux += A270Tag( 5,"ans:valorPagoGuia",allTrim( str( round( ( cAlias )->( B4N_VLTGUI ),2 ) ) ),.T.,.T.,.T.,.F. )
				cXTEAux += A270Tag( 5,"ans:valorPagoFornecedores",allTrim( str( round( ( cAlias )->( B4N_VLTFOR ),2 ) ) ),.T.,.T.,.T.,.F. )
				cXTEAux += A270Tag( 5,"ans:valorTotalTabelaPropria",allTrim( str( round( ( cAlias )->( B4N_VLTTBP ),2 ) ) ),.T.,.T.,.T.,.F. )
				cXTEAux += A270Tag( 5,"ans:valorTotalCoParticipacao",allTrim( str( round( ( cAlias )->( B4N_VLTCOP ),2 ) ) ),.T.,.T.,.T.,.F. )
				cXTEAux += A270Tag( 4,"ans:valoresGuia",'',.F.,.T.,.T. )
				cXTEAux += A270Tag( 4,"ans:declaracaoNascido",allTrim( ( cAlias )->( B4N_NRDCNV ) ),.T.,.T.,.F. )
				cXTEAux += A270Tag( 4,"ans:declaracaoObito",allTrim( ( cAlias )->( B4N_NRDCOB ) ),.T.,.T.,.F. )

				/* Procedimentos da Guia - inicio */
							
				cCodTab		:= "" //Codigo da tabela
				cCodGru		:= "" //Codigo do grupo
				cCodPro		:= "" //Codigo do procedimento
				cCNPJFn		:= "" //CNPJ do fornecedor
				nQtdInf		:= 0 //Quantidade informada
				nVlrInf		:= 0 //Valor informado
				nQtdPag		:= 0 //Quantidade paga
				nVlrPag		:= 0 //Valor pago
				nVlrPgFn		:= 0 //Valor pago ao fornecedor
				nVlrCoPar	:= 0 //Valor de coparticipacao
			
				cCodGru := AllTrim( ( cAlias )->( B4O_CODGRU ) )
				cCodPro := AllTrim( ( cAlias )->( B4O_CODPRO ) )			
				cCNPJFn := AllTrim( ( cAlias )->( B4O_CNPJFR ) )
				cCdDent	:= allTrim( ( cAlias )->( B4O_CDDENT ) )
				cCdRegi	:= allTrim( ( cAlias )->( B4O_CDREGI ) )
				cCdFace	:= allTrim( ( cAlias )->( B4O_CDFACE ) )
				
				cItemGuia := ( cAlias )->(B4N_SUSEP+B4N_CMPLOT+B4N_NUMLOT+B4N_NMGOPE+B4O_CODGRU+B4O_CODTAB+B4O_CODPRO+B4N_CODRDA)
				fWrite( nArq,cXTEAux )
				cXTEAux := ""
				cXTEPac := ""

				while ( cAlias )->( !eof() ) .And. cGuia == ( cAlias )->(B4N_SUSEP+B4N_CMPLOT+B4N_NUMLOT+B4N_NMGOPE+B4N_CODRDA) .And.;
					cItemGuia == ( cAlias )->(B4N_SUSEP+B4N_CMPLOT+B4N_NUMLOT+B4N_NMGOPE+B4O_CODGRU+B4O_CODTAB+B4O_CODPRO+B4N_CODRDA)
			
					//Quando for pacote eu atualizo os valores apenas uma vez para o procedimento
					If Empty(( cAlias )->( B4U_CDTBIT )) .Or. (cChvPct <> cItemGuia)
					
						nQtdInf		+= ( cAlias )->( B4O_QTDINF )
						nVlrInf		+= ( cAlias )->( B4O_VLRINF )
						nQtdPag		+= ( cAlias )->( B4O_QTDPAG )
						nVlrPag		+= ( cAlias )->( B4O_VLPGPR )
						nVlrPgFn	+= ( cAlias )->( B4O_VLRPGF )
						nVlrCoPar	+= ( cAlias )->( B4O_VLRCOP )
						nQtPrPc		:= ( cAlias )->( B4U_QTPRPC )
						cChvPct 	:= cItemGuia
						
					EndIf

					cCdTbPc	:= ( cAlias )->( B4U_CDTBIT )
					cCdPrPc	:= ( cAlias )->( B4U_CDPRIT )
			
					if( allTrim( ( cAlias )->( B4O_CODTAB ) ) $ "18|19|20|22|90|98|00" )
						cCodTab := AllTrim( ( cAlias )->( B4O_CODTAB ) )
					else
						cCodTab := '22'
					endIf
						
					if( ! empty( cCdTbPc ) .and. ! empty( cCdPrPc ) .and. ! empty( nQtPrPc ) )
						cXTEPac += A270Tag( 5,"ans:detalhePacote",'',.T.,.F.,.T. )
						cXTEPac += A270Tag( 6,"ans:codigoTabela",allTrim( cCdTbPc ),.T.,.T.,.T. )
						cXTEPac += A270Tag( 6,"ans:codigoProcedimento",allTrim( cCdPrPc ),.T.,.T.,.T. )
						cXTEPac += A270Tag( 6,"ans:quantidade",allTrim( Str(nQtdPag) ),.T.,.T.,.T.,.F. )
						cXTEPac += A270Tag( 5,"ans:detalhePacote",'',.F.,.T.,.T. )
					Else
						cXTEPac := ""
					endIf
			
					( cAlias )->( dbSkip() )
					
					//Mudou o item
					If cItemGuia <> ( cAlias )->(B4N_SUSEP+B4N_CMPLOT+B4N_NUMLOT+B4N_NMGOPE+B4O_CODGRU+B4O_CODTAB+B4O_CODPRO+B4N_CODRDA)
					
						cItemGuia := ( cAlias )->(B4N_SUSEP+B4N_CMPLOT+B4N_NUMLOT+B4N_NMGOPE+B4O_CODGRU+B4O_CODTAB+B4O_CODPRO+B4N_CODRDA)
						cXTEAux += A270Tag( 4,"ans:procedimentos",'',.T.,.F.,.T. )
						cXTEAux += A270Tag( 5,"ans:identProcedimento",'',.T.,.F.,.T. )
						cXTEAux += A270Tag( 6,"ans:codigoTabela",cCodTab,.T.,.T.,.T. )			
						cXTEAux += A270Tag( 6,"ans:Procedimento",'',.T.,.F.,.T. )
			
						if ! empty(cCodGru)
							cXTEAux += A270Tag( 7,"ans:grupoProcedimento",cCodGru,.T.,.T.,.T. )
						else
							cXTEAux += A270Tag( 7,"ans:codigoProcedimento",cCodPro,.T.,.T.,.T. )
						endIf

						cXTEAux += A270Tag( 6,"ans:Procedimento",'',.F.,.T.,.T. )
						cXTEAux += A270Tag( 5,"ans:identProcedimento",'',.F.,.T.,.T. )
			
						if( ! empty( cCdDent ) )
							cXTEAux += A270Tag( 5,"ans:denteRegiao",'',.T.,.F.,.T. )
							cXTEAux += A270Tag( 6,"ans:codDente",cCdDent,.T.,.T.,.T. )
							cXTEAux += A270Tag( 5,"ans:denteRegiao",'',.F.,.T.,.T. )
						endIf
						
						if( ! empty( cCdRegi ) )
							cXTEAux += A270Tag( 5,"ans:denteRegiao",'',.T.,.F.,.T. )							
							cXTEAux += A270Tag( 6,"ans:codRegiao",cCdRegi,.T.,.T.,.T. )
							cXTEAux += A270Tag( 5,"ans:denteRegiao",'',.F.,.T.,.T. )
						endIf			
						cXTEAux += A270Tag( 5,"ans:denteFace",cCdFace,.T.,.T.,.F. )

						cXTEAux += A270Tag( 5,"ans:quantidadeInformada",allTrim( str( nQtdInf ) ),.T.,.T.,.T.,.F. )
						cXTEAux += A270Tag( 5,"ans:valorInformado",allTrim( str( round( nVlrInf,2 ) ) ),.T.,.T.,.T.,.F. )
						cXTEAux += A270Tag( 5,"ans:quantidadePaga",allTrim( str( nQtdPag ) ),.T.,.T.,.T.,.F. )
						cXTEAux += A270Tag( 5,"ans:valorPagoProc",allTrim( str( round( nVlrPag,2 ) ) ),.T.,.T.,.T.,.F. )
						cXTEAux += A270Tag( 5,"ans:valorPagoFornecedor",allTrim( str( round( nVlrPgFn,2 ) ) ),.T.,.T.,.T.,.F. )
						cXTEAux += A270Tag( 5,"ans:CNPJFornecedor",allTrim( cCNPJFn ),.T.,.T.,.F. )
						cXTEAux += A270Tag( 5,"ans:valorCoParticipacao",allTrim( str( round( nVlrCoPar,2 ) ) ),.T.,.T.,.T.,.F. )
						
						If !Empty(cXTEPac)
							cXTEAux += cXTEPac
						EndIf

						cXTEAux += A270Tag( 4,"ans:procedimentos",'',.F.,.T.,.T. )
			
						cCodGru := AllTrim( ( cAlias )->( B4O_CODGRU ) )
						cCodPro := AllTrim( ( cAlias )->( B4O_CODPRO ) )			
						cCNPJFn := AllTrim( ( cAlias )->( B4O_CNPJFR ) )
						cCdDent	:= allTrim( ( cAlias )->( B4O_CDDENT ) )
						cCdRegi	:= allTrim( ( cAlias )->( B4O_CDREGI ) )
						cCdFace	:= allTrim( ( cAlias )->( B4O_CDFACE ) )
						nQtdInf	:= 0
						nVlrInf	:= 0
						nQtdPag	:= 0
						nVlrPag	:= 0
						nVlrPgFn := 0
						nVlrCoPar := 0
						fWrite( nArq,cXTEAux )
						cXTEAux := ""

					EndIf//If cItemGuia <> ( cAlias )->(B4N_SUSEP+B4N_CMPLOT+B4N_NUMLOT+B4N_NMGOPE+B4O_CODGRU+B4O_CODTAB+B4O_CODPRO+B4N_CODRDA)
					
					If cGuia <> ( cAlias )->(B4N_SUSEP+B4N_CMPLOT+B4N_NUMLOT+B4N_NMGOPE+B4N_CODRDA)
						Exit//Trocou a guia
					EndIf

				EndDo 

				/* Procedimentos da Guia - termino */
			
				cXTEAux += A270Tag( 3,"ans:guiaMonitoramento",'',.F.,.T.,.T. )
				fWrite( nArq,cXTEAux )
				cXTEAux := ""
			EndIf
			
			fWrite( nNmHash,_cHashCtd )

			/*Dados da guia - termino*/

			If cGuia == ( cAlias )->(B4N_SUSEP+B4N_CMPLOT+B4N_NUMLOT+B4N_NMGOPE+B4N_CODRDA)
				( cAlias )->( dbSkip() )
			EndIf
		endDo
		
		cXTEAux := ""
		cXTEAux += A270Tag( 2,"ans:operadoraParaANS",'',.F.,.T.,.T. )
		cXTEAux += A270Tag( 1,"ans:Mensagem",'',.F.,.T.,.T. )
		
		fWrite( nArq,cXTEAux )
		fClose( nArq )
	endIf

	( cAlias )->( dbCloseArea() )
return cNMArq

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} getGuias
Consulta ao banco de dados

@author    Jonatas Almeida
@version   1.xx
@since     1/09/2016

@return    cAlias = retorna consulta
/*/
//------------------------------------------------------------------------------------------
static function getGuias()
	local cAlias := getNextAlias()
	local cWhere := ""
	
	cWhere	:= "%B4M.B4M_SUSEP = '"+ B4M->( B4M_SUSEP ) +"' AND "
	cWhere	+= "B4M.B4M_CMPLOT = '"+ B4M->( B4M_CMPLOT ) +"' AND "
	cWhere	+= "B4M.B4M_NUMLOT = '"+ B4M->( B4M_NUMLOT ) +"'%"
	
	beginSQL Alias cAlias
		SELECT B4N_SUSEP,B4N_CMPLOT,B4N_NUMLOT,B4N_CODRDA, 
			B4N_CDMNEX,B4N_CDMNRS,B4N_CNES,B4N_CODCID,B4N_DATNAS,B4N_DIAACP,B4N_DTPRGU,B4N_FORENV,
			B4N_IDEREE,B4N_INAVIV,B4N_INDACI,B4N_MOTSAI,B4N_NMGOPE,B4N_NMGPRE,B4N_NMGPRI,B4N_NRDCNV,
			B4N_NRDCOB,B4N_NUMCNS,B4N_OREVAT,B4N_REGINT,B4N_RGOPIN,B4N_SCPRPS,B4N_SEXO,B4N_SOLINT,
			B4N_TIPADM,B4N_TIPATE,B4N_TIPFAT,B4N_TIPINT,B4N_TPEVAT,B4N_TPRGMN,B4N_VLTCOP,B4N_VLTDIA,
			B4N_VLTFOR,B4N_VLTGLO,B4N_VLTGUI,B4N_VLTINF,B4N_VLTMAT,B4N_VLTMED,B4N_VLTOPM,B4N_VLTPGP,
			B4N_VLTPRO,B4N_VLTTAX,B4N_VLTTBP,B4N_VTISPR,
			
			B4O_CBOS,B4O_CDDENT,B4O_CDFACE,B4O_CDREGI,B4O_CNPJFR,B4O_CODGRU,B4O_CODPRO,B4O_CODTAB,
			B4O_CPFCNP,B4O_DATAUT,B4O_DATREA,B4O_DATSOL,B4O_DIAUTI,B4O_DTFIFT,B4O_DTINFT,B4O_DTPAGT,
			B4O_DTPROT,B4O_IDEEXC,B4O_QTDINF,B4O_QTDPAG,B4O_TIPCON,B4O_VLPGPR,B4O_VLRCOP,B4O_VLRINF,
			B4O_VLRPGF,B4U_CDTBPC,B4U_CDPRIT,B4U_QTPRPC,B4U_CDTBIT
		FROM
			%table:B4M% B4M INNER JOIN
			%table:B4N% B4N ON //B4N_FILIAL+B4N_SUSEP+B4N_CMPLOT+B4N_NUMLOT+B4N_NMGOPE+B4N_CODRDA
				B4N.B4N_FILIAL	= B4M.B4M_FILIAL AND
				B4N.B4N_SUSEP	= B4M.B4M_SUSEP AND
				B4N.B4N_CMPLOT	= B4M.B4M_CMPLOT AND
				B4N.B4N_NUMLOT	= B4M.B4M_NUMLOT AND
				B4N.%notDel% INNER JOIN
			%table:B4O% B4O ON //B4O_FILIAL+B4O_SUSEP+B4O_CMPLOT+B4O_NUMLOT+B4O_NMGOPE+B4O_CODGRU+B4O_CODTAB+B4O_CODPRO+B4O_CODRDA
				B4O.B4O_FILIAL	= B4N.B4N_FILIAL AND
				B4O.B4O_SUSEP	= B4N.B4N_SUSEP AND
				B4O.B4O_CMPLOT	= B4N.B4N_CMPLOT AND
				B4O.B4O_NUMLOT	= B4N.B4N_NUMLOT AND
				B4O.B4O_NMGOPE	= B4N.B4N_NMGOPE AND
				B4O.B4O_CODRDA = B4N.B4N_CODRDA AND
				B4O.%notDel% LEFT JOIN
			%table:B4U% B4U ON
				B4U.B4U_FILIAL	= B4O.B4O_FILIAL AND
				B4U.B4U_SUSEP	= B4O.B4O_SUSEP AND
				B4U.B4U_CMPLOT	= B4O.B4O_CMPLOT AND
				B4U.B4U_NUMLOT	= B4O.B4O_NUMLOT AND
				B4U.B4U_NMGOPE	= B4O.B4O_NMGOPE AND                 
				B4U.B4U_CDTBPC = B4O.B4O_CODTAB AND
				B4U.B4U_CDPRPC = B4O.B4O_CODPRO AND
				B4U.%notDel%
		WHERE
			B4M.B4M_FILIAL = %xFilial:B4M% AND
			%exp:cWhere% AND
			B4M.%notDel%
		ORDER BY 
			B4N_SUSEP,B4N_CMPLOT,B4N_NUMLOT,B4N_NMGOPE,B4N_CODRDA

	endSQL
	
	( cAlias )->( dbGoTop() )
return cAlias

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} A270Tag
Formata a TAG XML a ser escrita no arquivo

@author    Jonatas Almeida
@version   1.xx
@since     02/09/2016

@param nSpc    = quantidade de tabulacao para identar o arquivo
@param cTag    = nome da tab
@param cVal    = valor da tag
@param lIni    = abertura de tag
@param lFin    = fechamento de tag
@param lPerNul = permitido nulo na tag
@param lRetPto = retira caracteres especiais
@param lEnvTag = retorna o conteudo da tag

@return cRetTag= tag ou vazio
/*/
//------------------------------------------------------------------------------------------
static function A270Tag( nSpc,cTag,cVal,lIni,lFin,lPerNul,lRetPto,lEnvTag )
	local	cRetTag := "" // Tag a ser gravada no arquivo texto
	
	Default lRetPto	:= .T.
	Default lEnvTag	:= .T.

	if( !empty( cVal ) .or. lPerNul )
		if( lIni ) // Inicializa a tag ?
			cRetTag += '<' + cTag + '>'
			cRetTag += allTrim( iif( lRetPto,retPonto( cVal ),cVal ) )
		endIf

		if( lFin ) // Finaliza a tag ?
			cRetTag += '</' + cTag + '>'
		EndIf
		
		if( nNmHash > 0 ) // Escreve conteudo da tag no temporario pra calculo do hash
			_cHashCtd += iif( lRetPto,retPonto( cVal ),cVal ) 
		endIf

		cRetTag := replicate( "	", nSpc ) + cRetTag + CRLF // Identa o arquivo
	endIf
return iif( lEnvTag,cRetTag,"" )

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} retPonto
Tratamento de caracteres

@author    Jonatas Almeida
@version   1.xx
@since     1/09/2016
@return    cExp = sem tratamento
@param     cExp = tratado
/*/
//------------------------------------------------------------------------------------------
Static Function retPonto( cExp )
	cExp := StrTran( cExp,"."," " )
	cExp := StrTran( cExp,"´"," " )
	cExp := StrTran( cExp,","," " )
	cExp := StrTran( cExp,"("," " )
	cExp := StrTran( cExp,")"," " )
	cExp := StrTran( cExp,"/"," " )
	cExp := StrTran( cExp,"\"," " )
	cExp := StrTran( cExp,":"," " )
	cExp := StrTran( cExp,"^"," " )
	cExp := StrTran( cExp,"*"," " )
	cExp := StrTran( cExp,"$"," " )
	cExp := StrTran( cExp,"#"," " )
	cExp := StrTran( cExp,"!"," " )
	cExp := StrTran( cExp,"["," " )
	cExp := StrTran( cExp,"]"," " )
	cExp := StrTran( cExp,"?"," " )
	cExp := StrTran( cExp,";"," " )
	cExp := StrTran( cExp,"ç","c" )
	cExp := StrTran( cExp,"`"," " )
	cExp := StrTran( cExp,Chr( 166)," " )
	cExp := StrTran( cExp,Chr( 167)," " )
	cExp := StrTran( cExp,"á","a" )
	cExp := StrTran( cExp,"ã","a" )
	cExp := StrTran( cExp,"à","a" )
	cExp := StrTran( cExp,"â","a" )
	cExp := StrTran( cExp,"é","e" )
	cExp := StrTran( cExp,"è","e" )
	cExp := StrTran( cExp,"ê","e" )
	cExp := StrTran( cExp,"í","i" )
	cExp := StrTran( cExp,"ì","i" )
	cExp := StrTran( cExp,"ó","o" )
	cExp := StrTran( cExp,"ò","o" )
	cExp := StrTran( cExp,"õ","o" )
	cExp := StrTran( cExp,"ô","o" )
	cExp := StrTran( cExp,"ú","u" )
	cExp := StrTran( cExp,"ù","u" )
	cExp := StrTran( cExp,"Á","A" )
	cExp := StrTran( cExp,"À","A" )
	cExp := StrTran( cExp,"Â","A" )
	cExp := StrTran( cExp,"Ã","A" )
	cExp := StrTran( cExp,"É","E" )
	cExp := StrTran( cExp,"È","E" )
	cExp := StrTran( cExp,"Ê","E" )
	cExp := StrTran( cExp,"Í","I" )
	cExp := StrTran( cExp,"Ì","I" )
	cExp := StrTran( cExp,"Ó","O" )
	cExp := StrTran( cExp,"Ò","O" )
	cExp := StrTran( cExp,"Õ","O" )
	cExp := StrTran( cExp,"Ô","O" )
	cExp := StrTran( cExp,"Ú","U" )
	cExp := StrTran( cExp,"Ç","C" )
	cExp := StrTran( cExp,"@"," " )
	cExp := StrTran( cExp,"%"," " )
	cExp := StrTran( cExp,"~"," " )
	cExp := StrTran( cExp,"¨"," " )
	cExp := StrTran( cExp,"{"," " )
	cExp := StrTran( cExp,"}"," " )
	cExp := StrTran( cExp,"+"," " )
	cExp := StrTran( cExp,"="," " )
	cExp := StrTran( cExp,"_"," " )
	cExp := StrTran( cExp,"<"," " )
	cExp := StrTran( cExp,">"," " )
	cExp := StrTran( cExp,"&"," " )
	cExp := StrTran( cExp,"|"," " )
	cExp := StrTran( cExp,"	"," " ) //TAB
return( cExp )

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} A270Hash
Calculo do hash

@author    Jonatas Almeida
@version   1.xx
@since     1/09/2016
@param     cHashFile	= nome do arquivo
@param     nArqFull		= Arquivo de hash
@return    cRetHash		= Codigo Hash

/*/
//------------------------------------------------------------------------------------------
static function A270Hash( cHashFile,nArqFull )
	local cRetHash    := ""			// Hash calculado do arquivo SBX
	local cBuffer	  := ""			// Buffer lido
	local cHashBuffer := ""			// Buffer do hash calculado
	local cFnHash     := "MD5File"	// Definicao da função MD5File
	local nBytesRead  := 0			// Quantidade de bytes lidos no arquivo
	local nTamArq	  := 0			// Tamanho do arquivo em bytes
	local nFileHash	  := nArqFull	// Arquivo de hash
	local aPatch      := { }		// Conteudo do diretorio

	aPatch := directory( cHashFile,"F" )

	if( len( aPatch ) > 0 )
		nTamArq := aPatch[1,2]/1048576

		if( nTamArq > 0.9 )
			// Utilizado a macro-execucao por solicitacao da tecnologia, para evitar  
			// erro na funcao MD5File decorrente a utilizacao de binarios mais antigos
			cRetHash := &( cFnHash + "('" + cHashFile + "')" )
		else
			cBuffer   := space( F_BLOCK )
			nFileHash := fOpen( lower( cHashFile),FO_READ )
			nTamArq   := aPatch[ 1,2 ]	//Tamanho em bytes

			do while nTamArq > 0
				nBytesRead	:= fRead( nFileHash,@cBuffer,F_BLOCK )
				nTamArq		-= nBytesRead
				cHashBuffer	+= cBuffer
			endDo
			
			fClose( nFileHash )
			fErase( lower( cHashFile ) )
			cRetHash := md5( cHashBuffer,2 )
		endIf
	else
		msgInfo( "O arquivo " + cHashFile + " não foi encontrado ou não está acessível." + CRLF + "Hash do arquivo não pode ser calculado!" )
	endIf
return cRetHash

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} convDataXML
Formatador de datas para o arquivo XML

@author    Jonatas Almeida
@version   1.xx
@since     5/09/2016
@param     cDataAnt	= Data nao formatada
@return    cNovaData = Data formatada para o XML

/*/
//------------------------------------------------------------------------------------------
static function convDataXML( cDataAnt )
	local cNovaData := ""
	
	if( cDataAnt <> nil )
		if( valType( cDataAnt ) == "D" )
			cDataAnt := DtoS( cDataAnt )
		else
			cDataAnt := allTrim( cDataAnt )
		endIf
		
		if(! empty( cDataAnt ))
			cNovaData := subStr( cDataAnt,1,4 ) + "-"
			cNovaData += subStr( cDataAnt,5,2 ) + "-"
			cNovaData += subStr( cDataAnt,7,2 )
		endIf
	endIf
return cNovaData

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} validXML
Validador do arquivo XML em cima do arquivo XSD

@author    Jonatas Almeida
@version   1.xx
@since     5/09/2016
@param     cDataAnt	= Data nao formatada
@return    [lRet], lógica 

/*/
//------------------------------------------------------------------------------------------
static function validXML( cXML,cXSD )
	local cError	:= ""
	local cWarning	:= ""
	local aErrors	:= { }
	local lRet		:= .F.

	//--< Valida um arquivo XML com o XSD >--
	if( xmlFVldSch( cXML,cXSD,@cError,@cWarning ) )
		lRet := .T.
	else		
		aErrors := strTokArr( cError,CRLF )
	endIf

	if( !lRet )
		if( msgYesNo( "Existem erros na validação do arquivo XML. Deseja salvar o arquivo de LOG?" ) )
			geraLogErro( cError )
		endIf
	endIf
return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} geraLogErro
Grava arquivo de log

@author    Jonatas Almeida
@version   1.xx
@since     8/09/2016
@param     cError = lista de erros encontrados

/*/
//------------------------------------------------------------------------------------------
static function geraLogErro( cError )
	local cMascara	:= "Arquivos .LOG | *.log"
	local cTitulo	:= "Selecione o local"
	local nMascpad	:= 0
	local cRootPath	:= ""
	local lSalvar	:= .F.	//.F. = Salva || .T. = Abre
	local nOpcoes	:= nOR( GETF_LOCALHARD,GETF_ONLYSERVER,GETF_RETDIRECTORY )
	local l3Server	:= .T.	//.T. = apresenta o árvore do servidor || .F. = não apresenta
	local cNomeArq	:= allTrim( B4M->B4M_SUSEP ) + allTrim( B4M->B4M_CMPLOT ) + "_" + dtos( date() ) + "_" + strTran( allTrim( time() ),":","" ) + ".log"
	local cPathLOG	:= ""	
	local nArqLog	:= 0	

	cPathLOG	:= cGetFile( cMascara,cTitulo,nMascpad,cRootPath,lSalvar,nOpcoes,l3Server )
	nArqLog		:= fCreate( cPathLOG+cNomeArq,FC_NORMAL )
	
	fWrite( nArqLog,cError )
	fClose( nArqLog )
return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} FlgGuias
Caso a geração do arquivo não contenha erros será gravado um Flag nas guias BD5/BE4 para marcar se ja foram enviadas
@author    Lucas Nonato
@since     09/09/2016
/*/
//------------------------------------------------------------------------------------------
Static Function flgGuias( cLote,cComp,cSusep )
Local cAliasFlg	:= GetNextAlias()
Local cAliasGui	:= ""
Local cCodInt	:= ""
Local cLotGrv	:= ""
//TODO Essa função não deve existir na central de obrigações.

BeginSql Alias cAliasFlg
	SELECT
	B4N_NMGOPE, B4N_TPEVAT, B4N_TPRGMN
	FROM
	%table:B4N% B4N 	/*Guias*/
	WHERE
	B4N_FILIAL	= %xfilial:B4N% AND
	B4N_SUSEP 	= %exp:cSusep% AND
	B4N_NUMLOT	= %exp:cLote% AND
	B4N_CMPLOT	= %exp:cComp% AND
	B4N.%notDel%
EndSql

cDebug := getLastQuery()[ 2 ]	//Para debugar a query

BD5->( dbSetOrder( 1 ) ) // BD5_FILIAL, BD5_CODOPE, BD5_CODLDP, BD5_CODPEG, BD5_NUMERO, BD5_SITUAC, BD5_FASE, BD5_DATPRO, BD5_OPERDA, BD5_CODRDA,
BE4->( dbSetOrder( 1 ) ) // BE4_FILIAL, BE4_CODOPE, BE4_CODLDP, BE4_CODPEG, BE4_NUMERO, BE4_SITUAC, BE4_FASE
BA0->( dbSetOrder( 5 ) ) // BA0_FILIAL, BA0_SUSEP, R_E_C_N_O_, D_E_L_E_T_

if( BA0->( dbSeek( xFilial( "BA0" ) + allTrim( cSusep ) ) ) )
	cCodInt := BA0->( BA0_CODIDE + BA0_CODINT )
else
	msgInfo( "Operadora não encontrada: " + cSusep )
	return
endIf

cLotGrv :=  cComp + cLote 

//Quando estiver gerando o arquivo como exclusão atualizar BE4/BD5_LOTMOE com o numero do lote gerado
//Quando estiver gerando o arquivo como inclusão / alteração atualizar BE4/BD5_LOTMOP com o numero do lote gerado
while( ( cAliasFlg )->( !eof() ) )
	cAliasGui := iif( allTrim( (cAliasFlg)->( B4N_TPEVAT ) ) == "3","BE4","BD5" )
	
	if( ( cAliasGui )->( dbSeek( xFilial( cAliasGui ) + cCodInt + ( cAliasFlg )->( B4N_NMGOPE ) ) ) )
		if( ( cAliasFlg )->B4N_TPRGMN == '3' )
			( cAliasGui )->( recLock( cAliasGui,.F.) )
			( cAliasGui )->&( cAliasGui + "_LOTMOE" ) := cLotGrv
			( cAliasGui )->( msUnlock() )
		else
			( cAliasGui )->( recLock( cAliasGui,.F. ) )
			If ( cAliasGui )->&( cAliasGui + "_FASE" ) == "3"
				( cAliasGui )->&( cAliasGui + "_LOTMOP" ) := cLotGrv
			Else
				( cAliasGui )->&( cAliasGui + "_LOTMOF" ) := cLotGrv
			EndIf
			( cAliasGui )->( msUnlock() )
		endIf
	endIf
	
	( cAliasFlg )->( dbSkip() )
endDo

( cAliasFlg )->( dbCloseArea() )
return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} getVerTISS
Retorna versao TISS Prestador

@author    Jonatas Almeida
@version   1.xx
@since     13/10/2016
@param     cVersao = versao TISS

/*/
//------------------------------------------------------------------------------------------
static function getVerTISS( cVersao )
	local cRet := ""
	default cVersao := ""
	
	if( ! empty( cVersao ) )
		if( cVersao == "1.00.00" )
			cRet := "001"
		elseIf( cVersao == "1.01.00" )
			cRet := "002"
		elseIf( cVersao == "2.00.00" )
			cRet := "003"
		elseIf( cVersao == "2.01.01" )
			cRet := "004"
		elseIf( cVersao == "2.01.02" )
			cRet := "005"
		elseIf( cVersao == "2.01.03" )
			cRet := "006"
		elseIf( cVersao == "2.02.01" )
			cRet := "007"
		elseIf( cVersao == "2.02.02" )
			cRet := "008"
		elseIf( cVersao == "2.02.03" )
			cRet := "009"
		elseIf( cVersao == "3.00.00" )
			cRet := "010"
		elseIf( cVersao == "3.00.01" )
			cRet := "011"
		elseIf( cVersao == "3.01.00" )
			cRet := "012"
		elseIf( cVersao == "3.02.00" )
			cRet := "013"
		elseIf( cVersao == "3.02.01" )
			cRet := "014"
		elseIf( cVersao == "3.02.02" )
			cRet := "015"
		elseIf( cVersao == "3.03.00" )
			cRet := "016"
		elseIf( cVersao == "3.03.01" )
			cRet := "017"
		endIf
	endIf
return cRet