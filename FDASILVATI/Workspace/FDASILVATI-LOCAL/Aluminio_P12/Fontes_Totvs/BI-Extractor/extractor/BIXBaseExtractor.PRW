#INCLUDE "BIXDEFS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "DBINFO.CH"
#INCLUDE "BIXBASEEXTRACTOR.CH"

#DEFINE INSERT_LIMIT_DIM  	100
#DEFINE INSERT_LIMIT_FACT  	50

Static nBIXConn 	:= 0
Static aPrimaryKey  := {}
Static cBuild		:= GetBuild()
Static lSharedFile	:= BIXGetParam( "BIX_CMPEMP", "L", .F. )
Static __cInstance	:= ""

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProcess
Responsável por executar todo o procedimento da extração de dados para o projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11
@since   21/07/2010
/*/
//-------------------------------------------------------------------
Class BIXProcess
	data cTabStage
	data dDataExtract
	data nTypeExtract

	method BIXProcess() constructor
	method BIXExtractor()
	method BIXInsertStage()
	method BIXCheckStage()
	method BIXCleanStage()
	method BIXAdvPL()
	method BIXVldMonth()
	method BIXGetType()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProcess
Responsável por executar todo o procedimento da extração de dados
para o projeto Extrator TOTVS B.I.
@param aParam			Parâmetros necessário à execução deste extrator
	aParam[1] -> data inícial para a pesquisa
	aParam[2] -> data final para a pesquisa
@param aOrigAlias		Array com mapeamento de campos com tabelas do Protheus
@param cDestAlias		Area de dados no Stage
@param lWithoutConcept	Define se a dimensão/fato é sem conceito no Protheus

@author  BI TEAM
@version P11
@since   23/06/2010
/*/
//-------------------------------------------------------------------
method BIXProcess(aParam, aOrigAlias, cDestAlias, lWithoutConcept) class BIXProcess
  	Local bError		:= NiL
	Public __bixerror	:= BIXException():BIXException()
	
  	Default aOrigAlias := {}
  	Default lWithoutConcept := .F.

	//-------------------------------------------------------------------
	// Inicializa os atributos da classe. 
	//------------------------------------------------------------------- 
	::cTabStage 	:= cDestAlias
	::dDataExtract	:= BIXStartRunning()
	::nTypeExtract	:= BIXGetType( aParam )  
  	bError 			:= ErrorBlock( { |e| __bixerror:setError(e)})

	//-------------------------------------------------------------------
	// Define o status como RUNNING na HJK. 
	//------------------------------------------------------------------- 	
	BIXSaveParam(PARM_STATUS, PARM_STATUS_RUNNING, cDestAlias)
	
	//-------------------------------------------------------------------
	// Inicia o processo de extração. 
	//------------------------------------------------------------------- 
	BEGIN SEQUENCE
		::BIXExtractor( aParam, aOrigAlias, cDestAlias, lWithoutConcept )
	END SEQUENCE

	//-------------------------------------------------------------------
	// Define o status como ERROR ou OK na HJK. 
	//------------------------------------------------------------------- 
	If ( __bixerror:hasError() )
		sysout('BIXProcess', STR0001 + " - " + cDestAlias, ERROR, __bixerror:getErrorMsg()) //"Atenção: o processo de extração terminou com ERRO"
		BIXSaveParam(PARM_STATUS, PARM_STATUS_ERROR, cDestAlias)
	Else
		BIXSaveParam(PARM_STATUS, PARM_STATUS_OK, cDestAlias)
	EndIf

   	ErrorBlock(bError)  	
return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXExtractor
Responsável por executar o procedimento da extração de dados do TOTVS BA
@param aParam			Parâmetros necessário à execução deste extrator
	aParam[1] -> data inícial para a pesquisa
	aParam[2] -> data final para a pesquisa
@param aOrigAlias		Array com mapeamento de campos com tabelas do Protheus
@param cDestAlias		Area de dados no Stage
@param lWithoutConcept	Define se a dimensão/fato é sem conceito no Protheus

@protected
@author  BI TEAM
@version P11
@since   23/06/2010
/*/
//-------------------------------------------------------------------
method BIXExtractor(aParam, aOrigAlias, cDestAlias, lWithoutConcept) class BIXProcess
	Local aPKOrig 			:= {} 
	Local aFields			:= {}
	Local aFldsKeys 		:= {} 
	Local aIndexes			:= {}
	Local aPeriod			:= {}
   	Local aExcFields 		:= {} 
	Local aTables			:= {} 
	Local nInd				:= 0
	Local nX 				:= 0   
	Local cOrigPrimaryKey	:= ""
	Local cDestPrimaryKey	:= ""
	Local cAlias			:= ""
	Local cTablename		:= "" 
	Local cQuery			:= ""
	Local cEmpty			:= ""
	Local cInsert			:= ""
	Local lBIUsrTab 		:= Existblock("BIUSRTAB")
	Private aOrigProt   	:= BIXGetMap()

  	Default aOrigAlias 		:= {}
  	Default lWithoutConcept	:= .F.

	//-------------------------------------------------------------------
	// Verifica se a passagem de parametros foi feita pelo SchedDef
	//-------------------------------------------------------------------
	aParam := BIXGetParms(aParam)

	//-------------------------------------------------------------------
	// Mensagem de controle do momento da inicialização
	//-------------------------------------------------------------------
	sysout("BIXExtractor", STR0003 + " - " + cDestAlias + " " + STR0004 + ": " + cEmpAnt + " " + STR0005 + ": " + cFilAnt) //"Inicio do processo de extração"###"Empresa"###"Filial"

	cTablename 	:= cDestAlias
	cAlias 		:= criatrab( , .F.)

	//-------------------------------------------------------------------
	// Recupera a Primary Key com o campo único no SX2 de Destino (Stage)
	//-------------------------------------------------------------------
	cDestPrimaryKey := BIXPrimaryKeySX2(cDestAlias)

	//-------------------------------------------------------------------
 	// Verifica a existência da chave única PK no SX2 de Destino (Stage)
 	//-------------------------------------------------------------------
 	If empty(cDestPrimaryKey)
 		sysout("BIXExtractor", STR0006 + ". Alias: " + cDestAlias, ERROR) //"Chave Única (SX2) não foi encontrada"
 	EndIf

	//-------------------------------------------------------------------
 	// Recupera os campos para a tabela no SX3 de Destino (Stage)
 	//-------------------------------------------------------------------
 	aFields := BIXFieldsSX3( cDestAlias )

	//-------------------------------------------------------------------
 	// Verifica a existência dos campos no SX3 de Origem (Protheus)
 	//-------------------------------------------------------------------
 	If valType(aFields) == NIL .OR. len(aFields) == 0
 		sysout("BIXExtractor", STR0007, ERROR) //"Campos (SX3) não foram encontrados"
 		return
 	EndIf

	//-------------------------------------------------------------------
 	// Recupera os campos para a tabela no SIX de Destino (Stage)
 	//-------------------------------------------------------------------
 	aIndexes := BIXIndexesSIX( cDestAlias )

	//-------------------------------------------------------------------
 	// Verifica a existência dos campos no SIX de Origem (Protheus)
 	//-------------------------------------------------------------------
 	If valType(aIndexes) == NIL .OR. len(aIndexes) == 0
 		sysout("BIXExtractor", STR0008, ERROR) //"Índices de campos (SIX) não forão encontrados"
 		return
 	EndIf

	//-------------------------------------------------------------------
	// Tratamento do relacionamento entre a chave desta tabela com outras tabelas do Microsiga Protheus
	//-------------------------------------------------------------------
	If len(aOrigAlias) > 0
		For nInd := 1 to len(aOrigAlias)
            cOrigPrimaryKey := BIXPrimaryKeySX2( aOrigAlias[nInd, 2] )
			// quebra a chave única pelo caracter '+'
			aAdd(aPKOrig, {aOrigAlias[nInd, 1], aBIToken(cOrigPrimaryKey, "+"), aOrigAlias[nInd, 2]} )
		Next
	EndIf

	//-------------------------------------------------------------------
	// Adiciona campos de mapeamento (Protheus) na estrutura do cursor temporário
	//-------------------------------------------------------------------
	aEval(aPKOrig, { |x| aEval(x[2], { |y| aAdd(aFldsKeys, {allTrim(y), "C", GetSx3Cache(allTrim(y), "X3_TAMANHO"), 0}) }) })

	//-------------------------------------------------------------------
	// Adiciona campos especiais na lista de exclusão
	//-------------------------------------------------------------------
	aAdd( aExcFields, cTablename + "_ISTCIA" )
	aAdd( aExcFields, cTablename + "_LINPRO" )
	aAdd( aExcFields, cTablename + "_FILIAL" )
	aAdd( aExcFields, cTablename + "_ESTABL" )
	aAdd( aExcFields, cTablename + "_UNDNEG" )
	aAdd( aExcFields, cTablename + "_EMPRES" )
	aAdd( aExcFields, cTablename + "_GRPEMP" )
	aAdd( aExcFields, cTablename + "_CDUNEG" )
	aAdd( aExcFields, cTablename + "_CDEMPR" )
	aAdd( aExcFields, cTablename + "_DTEXTR" )

	//-------------------------------------------------------------------
	// Adiciona campos que possuem mapeamento com tabelas do protheus na lista de exclusão
	//-------------------------------------------------------------------
	aEval(aOrigAlias, {|x| aAdd( aExcFields, x[1] )} )

	//-------------------------------------------------------------------
	// Monta estrutura do cursor temporário
	//-------------------------------------------------------------------
	for nInd := 1 to len(aFields)
		if !(aFields[nInd][1] $ "_FILIAL")
			if aScan( aExcFields, {|x| x == aFields[nInd][1]} ) == 0
				aAdd( aFldsKeys, aClone( aFields[nInd] ) )
			endif
		endif
	next

	//-------------------------------------------------------------------
	// Abre alias temporário. 
	//------------------------------------------------------------------- 
	FWOpenTemp(cAlias, aFldsKeys, cAlias)

	//-------------------------------------------------------------------
	// Recupera o período de extração.
	//-------------------------------------------------------------------
	aPeriod := BIXGetPeriod( cDestAlias, aParam )
	
	//-------------------------------------------------------------------
	// Define o período da extração na HJJ. 
	//------------------------------------------------------------------- 		
	BIXPeriodSave( cDestAlias, aPeriod )
	
	//-------------------------------------------------------------------
	// Executa o método específico para cada extrator.
	//-------------------------------------------------------------------
	BEGIN SEQUENCE 
		::BIXAdvPL( cAlias, aPeriod[1], aPeriod[2], aFldsKeys ) 
	END SEQUENCE

	if !( __bixerror:hasError() )
		//-------------------------------------------------------------------  
		// Este ponto de entrada visa realizar a  abertura de todas as tabelas, não utilizadas pela extração padrão, 
		// necessárias para customização das informações, uma vez que, durante a execução do ponto de entrada de customização 
		// de informações, a conexão com o banco de dados do ERP Microsiga Protheus não estará mais disponível para abertura de 
		// tabelas. Esta abertura de tabelas esta limitada a 50 tabelas.
		//-------------------------------------------------------------------  
		If ( lBIUsrTab )
			aTables := Execblock("BIUSRTAB", .F., .F., {cTableName})

			If ValType(aTables) == "A" .And. Len(aTables) <= 50
				For nX := 1 To Len(aTables)
					dbSelectArea(aTables[nX])
				Next
			EndIf
		EndIf

		//-------------------------------------------------------------------
		// Loga a quantidade de registros extraídos. 
		//------------------------------------------------------------------- 
		BIXSetLog( EVENT_RUNNING, cTablename,,,, (cAlias)->( RecCount() ) )
		
		//-------------------------------------------------------------------
		// Conecta na Fluig Smart Data. 
		//-------------------------------------------------------------------
		If ( BIXLinkStage() > 0 )	
			//-------------------------------------------------------------------
			// Cria a tabela, limpa e insere os dados extraídos na Stage. 
			//-------------------------------------------------------------------
			BEGIN SEQUENCE      
				::BIXCheckStage( cTablename, aFields, aIndexes )
				::BIXCleanStage( cTablename, cDestAlias, aFields, aParam[1], aParam[2], aPKOrig, cDestPrimaryKey )
				::BIXInsertStage( cAlias, cTablename, aPKOrig, cDestPrimaryKey, aFields, aFldsKeys, lWithoutConcept, @cEmpty, @cInsert )  
			END SEQUENCE 
		
			//-------------------------------------------------------------------
			// Desconecta da Fluig Smart Data. 
			//-------------------------------------------------------------------		
			BIXUnLinkStage()
		EndIf
	EndIf

	//-------------------------------------------------------------------
	// Loga o compartilhamento de tabelas.  
	//------------------------------------------------------------------- 
	BIXSetLog( EVENT_DEBUG, cTablename,,,,, Upper( STR0044 ) + ": " + If( lSharedFile, STR0048, STR0049 ) ) //"Tabela Compartilhadas"###"Sim"###"Não"

	//-------------------------------------------------------------------
	// Loga a instrução SQL de inclusão do registro indefinido.  
	//------------------------------------------------------------------- 
	If ! ( Empty( cEmpty ) )
		BIXSetLog( EVENT_DEBUG, cTablename,,,,, Upper( STR0045 ) + ": " + cEmpty ) //"Indefinido"
	EndIf 
	
	//-------------------------------------------------------------------
	// Loga a instrução SQL de inclusão de registros.  
	//------------------------------------------------------------------- 
	If ! ( Empty( cInsert ) )
		BIXSetLog( EVENT_DEBUG, cTablename,,,,, Upper( STR0046 ) + ": " + cInsert ) //"Registros"
	Else
		BIXSetLog( EVENT_DEBUG, cTablename,,,,, Upper( STR0047 ) ) //"Nenhum registro foi inserido"
	EndIf 

	//-------------------------------------------------------------------
	// Fecha os alias utilizados. 
	//-------------------------------------------------------------------
	FWCloseTemp( cAlias ) 

	If ( Select(cDestAlias) > 0 )
		(cDestAlias)->(dbCloseArea())
	EndIF
	
	//-------------------------------------------------------------------
	// Verifica se ocorreu erro no processamento. 
	//-------------------------------------------------------------------
	If ( __bixerror:hasError() )
		break
	EndIf

	//-------------------------------------------------------------------
	// Loga o fim do processo de extração. 
	//-------------------------------------------------------------------
	sysout("BIXExtractor", STR0010)
	conout(" ")
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXInsertStage
Responsável por iterar pelos registros recuperados do Protheus, criando
um comando Insert e executando-o na base do Stage
@param cAlias			Alias usado para abrir o cursor
@param cTablename		Nome da tabela no Protheus
@param aPKOrig			Array contendo as Primary Keys com o campo único no SX2 de Origem (Protheus)
	aPKOrig[x][1] -> contém o nome da tabela Protheus (Ex: SA1, SB1, etc.)
	aPKOrig[x][2] -> contém os campos chaves da tabela Protheus (Ex: A1_FILIAL, A1_COD, A1_LOJA)
@param cPrimaryKey		Primary Key com o campo único no SX2 de Destino (Stage)
@param aFields			Definição dos campos da tabela
@param aFldsKeys		Array contendo os campos de chave única
@param lWithoutConcept	Define se a dimensão/fato é sem conceito no Protheus

@protected
@author  BI TEAM
@version P11
@since   11/06/2010
/*/
//-------------------------------------------------------------------
method BIXInsertStage(cAlias, cTablename, aPKOrig, cPrimaryKey, aFields, aFldsKeys, lWithoutConcept, cEmpty, cInsert ) class BIXProcess
	Local cFldName		:= ""
	Local cKeyValue		:= ""
	Local cValorChave 	:= ""
	Local cTable		:= ""
	Local xValue		:= Nil
	Local xValor 		:= Nil
	Local nInd			:= 0
	Local nInd3			:= 0	
	Local nInd4			:= 0
	Local nIndC			:= 0
	Local nIncReg 		:= 0
   	Local aKeys			:= {}
  	Local aCustomiz 	:= {}
  	Local lIsCustom 	:= .F.
  	Local cInsAlias 	:= criatrab(,.F.)
  	Local aArea 		:= getArea()
	Local aTmpTab		:= BIXGetDimensao()
	Local nTmpSeek  	:=	0
	Local lIsDim		:= AScan(aTmpTab,{|x| x[1] == cTableName }) > 0
	Local cSeek			:= ""
	Local aKeySX5		:= BIXKeysSX5()
	Local cCompProt  	:= ""
	Local cBixIstcia 	:= BIXInstancia()
	Local cBixLinPro 	:= BIXLinhaProduto()
	Local cBixFil    	:= ""
	Local cBixEstabl 	:= FWFilial() + '|'
	Local cBixUndNeg 	:= FWUnitBusiness() + '|'
	Local cBixEmpres 	:= FWGrpCompany() + '|' + FWCompany() + '|'
	Local cBixGrpEmp 	:= FWGrpCompany()
	Local cBixCDUneg 	:= FWUnitBusiness()
	Local cBixCDEmpr 	:= FWCompany()
	Local cBixDtExtr 	:= ::dDataExtract
	Local lBIExtGrv  	:= Existblock("BIEXTGRV") //Define se o ponto de entrada de customização existe
	Local lNoEmp     	:= .F.
	Local cAux		 	:= ""
	Local cLayEmp	 	:= FWSM0Layout(, 1) //Retorna o layout para a empresa
	Local cLayUni	 	:= FWSM0Layout(, 2) //Retorna o layout para a unidade de negócio
	Local cCodEmp	 	:= ""
	Local cCodUneg	 	:= ""
	Local cCodFil	 	:= ""
	Local aFieldsList	:= {}
	Local aFieldsValue  := {}
	Local cValues		:= ""
	Local cFields		:= ""
	Local cQuery		:= ""
	Local nRow 			:= 0
	Local cTime			:= Time()
	Local cDatabase   	:= TCGetDB()
	Local lOk			:= .T.
	Local lHashMap		:= .F.
	Local lLog			:= .F.  
	Local lFSDTable		:= .T. 
	Local oMapFK 		:= Nil
	Local aFK			:= {}
	Local lMultInsert	:= BIXSQLNewVersion()	

	If ( cBuild > "7.00.121227P" .And. ! ( IsSrvUnix() ) )
		lHashMap := .T.
		oMapFK 	:= THashMap():New()
	EndIf	

	//Recupera o Filial da tabela no Stage
	//Tratamento para FILIAL das dimensoes que sao excecoes, e nao possuem o campo FILIAL na chave.
	If lIsDim
		nTmpSeek := aScan(aPKOrig,{|x|  x[3] != LK_EMPTY})
	    if nTmpSeek > 0
			cBIXFil := xFilial( aPKOrig[nTmpSeek, 3] )
			cBixCDEmpr	:= FWCompany( aPKOrig[nTmpSeek, 3] )
			cBixCDUneg	:= FWUnitBusiness( aPKOrig[nTmpSeek, 3] )	
		Else
			cBIXFil := Space( fwSizeFilial() )
			cBixCDEmpr	:= ""
			cBixCDUneg	:= ""
		EndIf

		If cTableName == "HKK"
			cBIXFil := cFilAnt
		EndIf

		If cTableName $ "HJ4|HJ1|HKK"
			cCodEmp		:= FWCompany()
			cBixCDEmpr 	:= cCodEmp
			cCodUneg	:= FWUnitBusiness()
			cBixCDUneg 	:= cCodUneg
			cCodFil		:= FWFilial() + "|"
		EndIf
  	Else
		//-------------------------------------------------------------------
		// Se não tiver conceito não é necessário realizar o processamento
		//------------------------------------------------------------------- 
		IF lWithoutConcept
			Return 
		EndIf
		  	
  		// Tratamento para obter a filial da tabela fato, conforme compartilhamento do Protheus
  		nTmpSeek  	 	:= aScan(aOrigProt,{|x|  x[1] == cTableName})
  		cCompProt  	:= IIf( nTmpSeek > 0, xFilial(aOrigProt[nTmpSeek][2]), cFilAnt )
		cBIXFil    	:= IIf( Empty(cCompProt), "__", cCompProt )
		cCodEmp		:= FWCompany(aOrigProt[nTmpSeek][2])
		cCodUneg		:= FWUnitBusiness(aOrigProt[nTmpSeek][2])
		cCodFil		:= FWFilial(aOrigProt[nTmpSeek][2]) + "|"
	   	cBixEstabl 	:= Iif( Empty(cCompProt), cBIXFil + "|", cBixEstabl)
   	EndIf

	DBUseArea(.T., "TOPCONN", cTablename, cInsAlias, .T., .F.)

	//-------------------------------------------------------------------
	// Se não tiver conceito não loga as mensagens no console 
	//------------------------------------------------------------------- 
	IF !lWithoutConcept
		//-------------------------------------------------------------------
		// Loga a quantidade de registros extraídos. 
		//------------------------------------------------------------------- 
		SysOut("BIXINSERTSTAGE", I18n( STR0040, { cBIStr( (cAlias)->( RecCount() ) ) } ) ) //"Incluindo #1 registros na Fluig Smart Data"
	EndIf
	
	(cAlias)->( dbGoTop() )	

   	//Verifica se o estabelecimento é indefinido
	If empty( trim( Replace(cBixEstabl, '|', '')))
		cBixEstabl := LK_EMPTY
	EndIf

	//Verifica se a unidade de negócio é indefinida
	If empty( trim( Replace(cBixUndNeg, '|', '')))
		cBixUndNeg := LK_EMPTY
	EndIf

	//Verifica se a empresa é indefinida
	If empty( trim( Replace(cBixEmpres, '|', '')))
		cBixEmpres := LK_EMPTY
	EndIf

	//Altera da data de extração para as fatos exceções
	If (cTableName == 'HKV' .OR. cTableName == 'HKU' .OR. cTableName == 'HQB')
		cBixDtExtr := LastDay(date())
	EndIf

	BEGIN SEQUENCE
		//-------------------------------------------------------------------
		// Inclui o registros INDEFINIDO, FORMULA e COMPARTILHADO.
		//------------------------------------------------------------------- 
		cEmpty := BIXEmptyRecord( cTablename, cPrimaryKey, aFields )
		
		If lHashMap
			//-------------------------------------------------------------------
			// Monta o HashMap de pesquisa rápida de FK.
			//------------------------------------------------------------------- 
			For nInd := 1 To Len( aPKOrig )
				oMapFK:Set( aPKOrig[nInd][1], { aPKOrig[nInd][2], aPKOrig[nInd][3] } )  
			Next nInd 
		EndIf
		
		//-------------------------------------------------------------------
		// Seleciona o alias temporário.
		//------------------------------------------------------------------- 	
		DBSelectArea( cAlias )
	
		//-------------------------------------------------------------------
		// Inclui os demais registros.
		//------------------------------------------------------------------- 
		While ! (cAlias)->( EoF() )
      		aFieldsValue	:= {}

			// Se existir o ponto de Entrada de Customização
			If lBIExtGrv
			    aCustomiz := {}

           		// Add no array de customização os campos para consulta e alteração
				For nIndC := 1 To Len(aFldsKeys)
                	aAdd(aCustomiz, {aFldsKeys[nIndC, FIELD_NAME], (cAlias)->&(aFldsKeys[nIndC, FIELD_NAME]) })
			    Next nIndC

			    aCustomiz := Execblock("BIEXTGRV", .F., .F., {cTableName, aCustomiz, lIsDim}) //Executa ponto de entrada

			    lIsCustom := .T. //Sinaliza que o Array de Customização esta preenchido para uso
			EndIf

			// itera pela definição de campos
			For nInd := 1 to len(aFields)
				cFldName 	:= aFields[nInd, FIELD_NAME]
				lNoEmp   	:= .F.
				cAux	 	:= ""
				xValue 	:= ""
				nIndC		:= 0
				
				// Verifica se há customização e não houve alteração no nome do campo durante customização
				If ( lIsCustom )
					nIndC  := aScan(aCustomiz, {|x| x[1] == aFields[nInd, FIELD_NAME]})
				EndIf 

				Do Case
					Case cFldName == cTablename+'_ISTCIA' // campo 'Instância'
						xValue := cBixIstcia

			 		Case cFldName == cTablename+'_LINPRO' // campo 'Linha de Produto'
			 			xValue := cBixLinPro

			 		Case cFldName == cTablename+'_FILIAL' // campo 'Filial'
						xValue := cBIXFil

			 		Case cFldName == cTablename+'_ESTABL' // 'Estabelecimento' - Chave
			 		    If LK_EMPTY $ cBixEstabl
			 		    	cCodFil := cBixEstabl
			 		    EndIf

						//---------------------------------------------------------------------------
						// Se estiver utilizando gestão de empresa, a chave gerada deve conter as
						// informações do grupo de empresas, empresa, unidade de negócio e filial
						// seguindo a definição do layout no SIGAMAT.EMP (M0_LEIAUTE)
						//---------------------------------------------------------------------------
						If !Empty(cLayEmp) .Or. !Empty(cLayUni)
							// Atribui a empresa para criação da chave (caso exista)
							if !Empty(cCodEmp)
								cAux += cCodEmp + "|"
							endif

							// Atribui a unidade de negócio para criação da chave (caso exista)
							if !Empty(cCodUneg)
								cAux += cCodUneg + "|"
							endif
						EndIf

						if !Empty( AllTrim( StrTran(cCodFil, '|', '')))
							cAux += cCodFil
						Else
							cAux += "__|" //adiciona o caracter de compartilhamento.
						endif

			 			xValue := cAux
						xValue := BIXDoKey(xValue,, lNoEmp) // gera a chave generica

			 		Case cFldName == cTablename+'_UNDNEG' // 'Unidade de Negócio' - Chave
		 		    	//---------------------------------------------------------------------------
						// Se estiver utilizando gestão de empresa, a chave gerada deve conter as
						// informações do grupo de empresas, empresa, unidade de negócio e filial
						// seguindo a definição do layout no SIGAMAT.EMP (M0_LEIAUTE)
						//---------------------------------------------------------------------------
						If LK_EMPTY $ cBixUndNeg
							lNoEmp := .T.

							cAux += cBixUndNeg
						Else
							// Atribui a empresa para criação da chave (caso exista)
							if !Empty(cBixCDEmpr)
								cAux += cBixCDEmpr + "|"
							endif

							if !Empty(cBixCDUneg)
								cAux += cBixCDUneg + "|"
							endif
			 		    EndIf

			 			xValue := cAux
						xValue := BIXDoKey(xValue,, lNoEmp) // gera a chave generica

			 		Case cFldName == cTablename+'_EMPRES' // 'Empresa' - Chave
			 		    // Verifica se for INDEFINIDO, irá gerar a chave sem a empresa
			 		    If LK_EMPTY $ cBixEmpres
			 		    	lNoEmp := .T.
			 		    EndIf

				 		xValue := cBixEmpres
						xValue := BIXDoKey(xValue,, lNoEmp) // gera a chave generica

			 		Case cFldName == cTablename+'_GRPEMP' // campo 'Código do Grupo de Empresa'
			 			xValue := cBixGrpEmp

			 		Case cFldName == cTablename+'_CDUNEG' // campo 'Código da Unidade de Negócio'
			 			xValue := cBixCDUneg

			 		Case cFldName == cTablename+'_CDEMPR' // campo 'Código da Empresa'
			 			xValue := cBixCDEmpr

					Case cFldName == cTablename+'_DTEXTR' // campo 'Data da Extração'
						xValue := cBixDtExtr

					// procura pelo Array de chaves únicas para o campo específico
					Case (lHashMap .And. oMapFK:Get( cFldName, @aFK )) .Or. ((nInd3 := aScan(aPKOrig,{|x| cFldName == x[1]})) > 0 )
						cKeyValue 	:= ""
						cTable		:= ""
						
						If ( lHashMap )
							aKeys 	:= aFK[1]
							cTable	:= aFK[2]
						Else
							aKeys 	:= aPKOrig[nInd3, 2]
							cTable 	:= aPKOrig[nInd3, 3]
						Endif

						// verifica se existe definição de chaves no SX para esta tabela
						// aKeys conterá assim as chaves do SX
						If len(aKeys) > 0
							For nInd4 := 1 to len(aKeys)
								If "_FILIAL" $ aKeys[nInd4]
									// recupera o Filial da tabela Protheus
									If lHashMap
										xValue += RTRIM(xFilial( aFK[2] )) + '|'
									Else
										xValue += RTRIM(xFilial( aPKOrig[nInd3, 3] )) + '|'
									Endif
								Else
									cKeyValue += RTRIM(cBIStr( (cAlias)->&( aKeys[nInd4] ) )) + '|'
								EndIf
							Next
						Else // se mapeou para uma tabela que não existe, define como EMPTY
							cKeyValue := LK_EMPTY + '|'
							lNoEmp := .T. // Se for INDEFINIDO, irá gerar a chave sem a empresa
						EndIf

						cValorChave := trim(Replace(cKeyValue, '|',''))
						// verifica se as CHAVES (cKeyValue) estão VAZIAS, significando que não possue ligação
						If (empty(cValorChave) .OR. cValorChave == LK_EMPTY) .And. (cFldName != cTablename+'_SITCLB' .And. cFldName != cTablename+'_MOTMOV')
							xValue := LK_EMPTY + '|'
							lNoEmp := .T. // Se for INDEFINIDO, irá gerar a chave sem a empresa
						Else
							xValue += cKeyValue
						EndIf
						
						// Verifica se for FORMULA
						If cValorChave == LK_FORM_EMPTY
							xValue := LK_FORM_EMPTY + '|'
							lNoEmp := .T. // Se sim, irá gerar a chave sem a empresa
						EndIf

						//Tratamento para chave composta com os dois valores indefinidos ou formula
          				If Len(cValorChave) > 1 .AND. ( SubStr(cKeyValue, 1, 1) == LK_EMPTY .OR. SubStr(cKeyValue, 1, 1) == LK_FORM_EMPTY )
            				xValue := BIXCompositeKeyUnd(cValorChave)
							lNoEmp := .T. // Se for INDEFINIDO ou FORMULA, irá gerar a chave sem a empresa
          				EndIf
          				
						xValue := BIXDoKey(xValue, { cTable, .F. }, lNoEmp) // gera a chave generica

				  	// verifica se o campo atual está contido no array de chaves unicas na tabela de destino
					Case  aFields[nInd, FIELD_SIZE] == 32 .And. cFldName $ cPrimaryKey
						xValue 		:= RTRIM((cAlias)->&( aFields[nInd, FIELD_NAME] )) + '|'
						xValor 		:= trim(Replace(xValue, '|',''))
						cTable 		:= cTablename
						lFSDTable 	:= .T. 
						
						If ((empty(xValor) .OR. xValor == LK_EMPTY) .And. (cFldName != cTablename+'_SITCLB' .And. cFldName != cTablename+'_MOTMOV'))
							xValue := LK_EMPTY + '|'
							lNoEmp := .T. 
						ElseIf( cFldName == ( cTablename + "_DEPOSI" ) )
							cTable 		:= "SB2"
							lFSDTable 	:= .F. 
						ElseIf( cFldName == ( cTablename + "_MICREG" ) )
							cTable 		:= "SA1"
							lFSDTable 	:= .F. 
						ElseIf( cFldName == ( cTablename + "_TRARED" ) )
							cTable 		:= "SA4"
							lFSDTable 	:= .F. 
						ElseIf( cFldName == ( cTablename + "_FORNDP" ) .Or. cFldName == ( cTablename + "_FORNFB" ) .Or. cFldName == ( cTablename + "_FORNAC" )  .Or. cFldName == ( cTablename + "_FORNSG" ) .Or. cFldName == ( cTablename + "_FORNCS" ) .Or. cFldName == ( cTablename + "_FORNDS" ) )
							cTable 		:= "SA4"
							lFSDTable 	:= .F. 		
						ElseIf( cFldName == ( cTablename + "_PAIS" ) )
							cTable 		:= "SYA"
							lFSDTable 	:= .F. 	
						ElseIf( cFldName == ( cTablename + "_ENOR06" ) .Or. cFldName ==  ( cTablename + "_ENOR07" ) .Or. cFldName ==  ( cTablename + "_ENOR08" ) .Or. cFldName ==  ( cTablename + "_ENOR09" ) )
							cTable 		:= "CV0"
							lFSDTable 	:= .F. 								
						ElseIf( cFldName == ( cTablename + "_ITMPAI" ) )
							cTable 		:= "SB1"
							lFSDTable 	:= .F. 			
						ElseIf( cFldName == ( cTablename + "_COLREC" ) .Or. cFldName == ( cTablename + "_COLABR" ) )
							cTable 		:= "SRA"
							lFSDTable 	:= .F. 						
						Else
							cSeek := substr(aFields[nInd, FIELD_NAME], at("_", aFields[nInd, FIELD_NAME]))
							cSeek := upper( alltrim(cSeek))
							if aScan( aKeySX5, {|x| x == cSeek} ) > 0
								xValue 		:= LTRIM(xFilial("SX5")) + '|' + xValue
								cTable 		:= "SX5"
								lFSDTable	:= .F. 
							EndIf
						EndIf
						
						// Verifica se é FORMULA
						If xValor == LK_FORM_EMPTY
							xValue := LK_FORM_EMPTY + '|'
							lNoEmp := .T. // Se sim, irá gerar a chave sem empresa
						EndIf

						xValue := BIXDoKey(xValue, { cTable, lFSDTable }, lNoEmp, lIsDim ) // gera a chave generica

					//Verifica se é um campo de data
					Case aFields[nInd, FIELD_TYPE] 	== "D"
						xValue := (cAlias)->( &( aFields[nInd, FIELD_NAME] ) )

						If "_LIVRE" $ aFields[nInd, FIELD_NAME] .And. lIsCustom .And. nIndC > 0
							xValue := aCustomiz[nIndC, 2] // utiliza valor customizado
						EndIf

					// campos normais da tabela (devem ser específicados na área de trabalho)
					OtherWise
						xValue := (cAlias)->( &( aFields[nInd, FIELD_NAME] ) )   // utiliza o valor padrão extraído

						If lIsCustom .And. nIndC > 0
							xValue := aCustomiz[nIndC, 2] // utiliza valor customizado
						EndIf
				EndCase

				//-------------------------------------------------------------------
				// Monta a lista de campos quando for o primeiro registro.
				//-------------------------------------------------------------------
				If nIncReg == 0
					aAdd( aFieldsList, aFields[nInd, FIELD_NAME] ) 
				EndIf
				
				//-------------------------------------------------------------------
				// Lista de valores.
				//-------------------------------------------------------------------
				If ( aFields[nInd, FIELD_TYPE] == "C" )
				  	//-------------------------------------------------------------------------------
				  	// Verifica se o campo é caracter e não chave, para limpar os espaços a direita.
				  	//-------------------------------------------------------------------------------
					If aFields[nInd, FIELD_SIZE] != 32 .And. !"_LINPRO" $ aFields[nInd, FIELD_NAME]
						aAdd( aFieldsValue, "'" + StrTran( iif( Empty( BIXClearChar(  Rtrim( xValue ) ) ), ' ', BIXClearChar(  Rtrim( xValue ) ) ) , "'", "''" ) + "'" )
					Else
						aAdd( aFieldsValue, "'" + StrTran( PadR( BIXClearChar( xValue ), aFields[nInd, 3] ) , "'", "''" ) + "'" )
					EndIf
				Else
					If ( ValType( xValue ) == "D" )
						aAdd( aFieldsValue, "'" + PadR( DToS( xValue ), aFields[nInd, 3] ) + "'" )  
					Else
						aAdd( aFieldsValue, cBIStr( xValue ) ) 
					EndIf 
				EndIf	
			Next
			
			//-------------------------------------------------------------------
			// Adiciona o R_E_C_N_O_ a lista de campos 
			//-------------------------------------------------------------------
			If nIncReg == 0
      			aAdd( aFieldsList, "R_E_C_N_O_" ) 
        		cFields 	:= cBIConcatWSep( ",", aFieldsList )
      		EndIf
        	
        	//-------------------------------------------------------------------
			// Define R_E_C_N_O_.
			//-------------------------------------------------------------------
      		aAdd( aFieldsValue, BIXRecnoFactory(cTablename) ) 
			
			//-------------------------------------------------------------------
			// Formata os valores para a instrução.
			//-------------------------------------------------------------------
			cValues 	:= cBIConcatWSep( ",", aFieldsValue )		   			
      	
  			//-------------------------------------------------------------------
			// Identifica o banco de dados.
			//-------------------------------------------------------------------    	
      		If ( cDatabase $ "ORACLE" )
	      		//-------------------------------------------------------------------
				// Formata os campos para a instrução em ORACLE.
				//-------------------------------------------------------------------	  
	      		If ( Empty( cQuery ) )	      			      			
	      			cQuery 	:= " INSERT ALL "      			
	      		EndIf	      		
	    			      		
	      		cQuery 	+= " INTO " + cTablename 
	      		cQuery 	+= " (" + cFields + ")"
				cQuery 	+= " VALUES (" + cValues + ")"		       
	      	Else	 
	      		//-------------------------------------------------------------------
				// Formata os campos para a instrução nos demais bancos.
				//-------------------------------------------------------------------     		
	      		If ( Empty( cQuery ) )
		      		cQuery 	:= " INSERT INTO " + cTablename 
		      		cQuery 	+= " (" + cFields + ")"
		      		
	      			If lMultInsert
	      				cQuery 	+= " VALUES (" + cValues + ")"
	      			Else
						cQuery += " SELECT " + cValues 
					EndIf
		       	Else
	      			If lMultInsert
			       		cQuery 	+= ",(" + cValues + ")" 			       
	      			Else
						cQuery += " UNION ALL SELECT " + cValues 
					EndIf
		       	EndIf	      				      	      	
	      	EndIf
	      	
			//-------------------------------------------------------------------
			// Limita o número de linhas em um mesma instrução.
			//------------------------------------------------------------------- 
	       	If ( nRow == Iif(lIsDim, INSERT_LIMIT_DIM, INSERT_LIMIT_FACT ) )	   
	       		//-------------------------------------------------------------------
				// Inclui Instrução final para executar o INSERT ALL.
				//-------------------------------------------------------------------     	
		       	If (cDatabase $ "ORACLE")
		       		cQuery += " SELECT 1 FROM DUAL" 
		       	EndIf
	       		
	      		//--------------------------------------------------------------------
     			// Mantém a uma instrução SQL de amostra para o log. 
    	       	//--------------------------------------------------------------------				
  				If ! ( lLog )
  					cInsert := cQuery
  					lLog 	:= .T. 
  				EndIf        		
	       		
	       		//--------------------------------------------------------------------
				// Executa a instrução. 
				//--------------------------------------------------------------------
      			If ( TCSQLExec( cQuery ) < 0 )
      				lOk 	:= .F. 
      				Exit
      			EndIf 
				
				//--------------------------------------------------------------------
				// Inicia um novo conjunto de intruções. 
				//--------------------------------------------------------------------
      			cQuery := ""
      			nRow	:= 0      			
      		EndIf

			//--------------------------------------------------------------------
			// Incrementa o contador de registros e instruções. 
			//--------------------------------------------------------------------
      		nRow++
      		nIncReg++	
			(cAlias)->( DbSkip())			
		EndDo

		If ( lOk )
			//-------------------------------------------------------------------
			// Inclui as linhas restantes.
			//-------------------------------------------------------------------   	
	      	If ( ! Empty( cQuery ) )   
	      		//-------------------------------------------------------------------
				// Inclui Instrução final para executar o INSERT ALL.
				//-------------------------------------------------------------------    		
	      		If (cDatabase $ "ORACLE")
	      			cQuery += " SELECT 1 FROM DUAL"
	      		EndIf
	      		
	      		//--------------------------------------------------------------------
     			// Mantém a uma instrução SQL de amostra para o log. 
    	       	//--------------------------------------------------------------------				
  				If ! ( lLog )
  					cInsert := cQuery
  					lLog 	:= .T. 
  				EndIf  
	      		
	      		//--------------------------------------------------------------------
				// Executa a instrução. 
				//--------------------------------------------------------------------     		
	      		lOk := ! ( TCSQLExec( cQuery ) < 0 )
	      	EndIf 
      	EndIf 
      	
		//--------------------------------------------------------------------
		// Dispara a mensagem de erro na inclusão. 
		//--------------------------------------------------------------------   
      	If ! ( lOk )
      		__bixerror:setError( TCSQLError() )
      		SysOut("BIXInsertStage", TCSQLError() )
      		MemoWrite( CriaTrab( , .F. ) + "_" + cTablename + ".log", cQuery )
      	EndIf 
	END SEQUENCE

	If lHashMap
		//-------------------------------------------------------------------
		// Libera a memória alocada pelo HashMap.
		//-------------------------------------------------------------------	
		oMapFK:Clean()	
	Endif
	
	//-------------------------------------------------------------------
	// Se não tiver conceito não loga as mensagens no console 
	//------------------------------------------------------------------- 
	IF !lWithoutConcept
		//-------------------------------------------------------------------
		// Loga o total de registros incluídos.
		//-------------------------------------------------------------------
	  	SysOut("BIXInsertStage", cBIStr(nIncReg) + I18n( STR0041, { ElapTime( cTime, Time() ) } ) ) // " registros incluídos em: #1 na Fluig Smart Data")  	
	EndIf
		  	
  	//-------------------------------------------------------------------
	// Fecha os alias utilizados. 
	//-------------------------------------------------------------------
	If ( select(cInsAlias) > 0 )
		(cInsAlias)->( DbCloseArea() )
	EndIf

	//-------------------------------------------------------------------
	// Verifica se ocorreu erro no processamento. 
	//-------------------------------------------------------------------
	If ( __bixerror:hasError() )
		break
	EndIf
	
	restArea( aArea )
return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCompositeKeyUnd
Verifica se é uma chave composta de valores indefinidos ou formula e, caso todos os
valores sejam, retorna a chave indefinida ou formula em formato correto.
@param cValue	Chave a ser validada

@protected
@author  BI TEAM ~ Felipe Lopes
@version P11
@since   18/04/2013
@return  String que será gravada como chave indefinida ou formula.
/*/
//-------------------------------------------------------------------
Function BIXCompositeKeyUnd( cValue )
	Local nInd
	Local lUndefined := .F.

	//Tratamento para registro INDEFINIDO
	If LK_EMPTY $ cValue
		For nInd := 1 To Len(cValue)
			If SubStr(cValue, nInd, nInd) == LK_EMPTY
				lUndefined := .T.
			Else
				lUndefined := .F.
			EndIf
		Next nInd
	
		If lUndefined
			cValue := LK_EMPTY + '|'
		EndIf
	EndIf
	
	//Tratamento para registro FORMULA	
	If LK_FORM_EMPTY $ cValue
		For nInd := 1 To Len(cValue)
			If SubStr(cValue, nInd, nInd) == LK_FORM_EMPTY
				lUndefined := .T.
			Else
				lUndefined := .F.
			EndIf
		Next nInd
	
		If lUndefined
			cValue := LK_FORM_EMPTY + '|'
		EndIf
	EndIf	
Return cValue

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCheckStage
Responsável pela verificação da tabela, ou seja, cria quando não existir
e caso contrário verifica pela sua estrutura
@param cTablename	Nome da tabela no Protheus
@param aFields		Definição dos campos da tabela
@param aIndexes		Definição dos índices da tabela

@protected
@author  BI TEAM
@version P11
@since   11/06/2010
/*/
//-------------------------------------------------------------------
method BIXCheckStage(cTablename, aFields, aIndexes) class BIXProcess
	BIXCheckStage(cTablename, aFields, aIndexes)
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCleanStage
Responsável pela limpeza da tabela do Stage. Os registros são fisicamente excluídos.
@param cTablename	Nome da tabela no Protheus
@param cDestAlias	Area de dados no Stage
@param aFields		Definição dos campos da tabela
@param cDataDe		Data inícial para a limpeza do stage
@param cDateAte		Data final para a limpeza do stage
@param aPKOrig		Array contendo as Primary Keys com o campo único no SX2 de Origem (Protheus)
@param cPrimaryKey 	Primary Key com o campo único no SX2 de Destino (Stage)

@protected
@author  BI TEAM
@version P11
@since   29/06/2010
/*/
//-------------------------------------------------------------------
method BIXCleanStage(cTablename, cDestAlias, aFields, cDataDe, cDateAte, aPKOrig, cPrimaryKey) class BIXProcess
	Local cSQL
	Local cValue
	Local aFldDel
	Local nInd
	Local nTmpSeek 	:= 0
	Local cCompProt 	:= ""
	Local cWhere		:= ""
	Local aArea 		:= getArea()
	Local cTpFil		:= ""
	Local aTmpTab 	:= BIXGetDimensao()
	Local lIsDim  	:= aScan(aTmpTab, {|x| x[1] == cTableName }) > 0
	Local cBixIstcia := BIXInstancia()
	Local cBixLinPro := BIXLinhaProduto()
	Local cBixGrpEmp := FWGrpCompany()
	Local cBixCDUneg := FWUnitBusiness()
	Local cBixCDEmpr := FWCompany()
	Local lNoEmp	 	:= .F.

	sysout("BIXCleanStage", STR0017) //"Inicio do processo de limpeza"

	cSQL := "DELETE FROM " + cDestAlias

	//Verifica se é uma tabela com tratamento diferenciado de exclusão
	aFldDel := BIXDelFields(cDestAlias, cDataDe, cDateAte)

	For nInd := 1 to len( aFldDel )
		If !Empty( cWhere )
			cWhere += " AND "
		Else
			cWhere += " WHERE "
		EndIf

		do case
			case aFldDel[nInd] == "_FILIAL"
				//Tratamento para FILIAL das dimensoes que sao excecoes, e nao possuem o campo FILIAL na chave.
				If lIsDim
					nTmpSeek := aScan(aPKOrig,{|x|  x[3] != LK_EMPTY})
	                if nTmpSeek > 0
						cTpFil := xFilial( aPKOrig[nTmpSeek, 3] )
						
						cBixCDEmpr	:= FWCompany( aPKOrig[nTmpSeek, 3] )
						cBixCDUneg	:= FWUnitBusiness( aPKOrig[nTmpSeek, 3] )	
					Else
						cTpFil := Space( fwSizeFilial() )
						cBixCDEmpr	:= ""
						cBixCDUneg	:= ""
					EndIf

					If cTableName == "HKK"
						cTpFil := cFilAnt
					EndIf
					
					If cTableName $ "HJ4|HJ1|HKK"
						cBixCDEmpr 	:= FWCompany()
						cBixCDUneg 	:= FWUnitBusiness()
					EndIf
				Else
					// Tratamento para obter a filial da tabela fato, conforme compartilhamento do Protheus
			  		nTmpSeek  := aScan(aOrigProt,{|x|  x[1] == cTableName})
			  		cCompProt := IIf( nTmpSeek > 0, xFilial(aOrigProt[nTmpSeek][2]), cFilAnt )
					cTpFil    := IIf( Empty(cCompProt), "__", cCompProt )
				EndIf

				cWhere += cDestAlias + "_FILIAL = '" + PADR(cTpFil, FWSizeFilial()) + "'"

			case aFldDel[nInd] == "_ISTCIA"
				cWhere += cDestAlias + "_ISTCIA = '" + PADR(cBixIstcia,2) + "'"

			case aFldDel[nInd] == "_LINPRO"
				cWhere += cDestAlias + "_LINPRO = '" + PADR(cBixLinPro,2) + "'"

			case aFldDel[nInd] == "_EMPRES"
		 		cValue := cBixGrpEmp + "|"
	 			cValue += cBixCDEmpr + "|"

				If empty (trim(Replace(cValue, '|','')))
					cValue := LK_EMPTY
				EndIf

				cValue := BIXDoKey( cValue ) 

				cWhere += cDestAlias + "_EMPRES = '" + PADR(cValue,32) + "'"

	 		Case aFldDel[nInd] == '_UNDNEG' 
				cValue := ''

				If LK_EMPTY $ cBixCDUneg
					lNoEmp := .T.

					cValue += cBixUndNeg
				Else
					if !Empty(cBixCDEmpr)
						cValue += cBixCDEmpr + "|"
					endif

					if !Empty(cBixCDUneg)
						cValue += cBixCDUneg + "|"
					endif
	 		    EndIf

				cValue := BIXDoKey(cValue,, lNoEmp) 

				cWhere += cDestAlias + "_UNDNEG = '" + PADR(cValue, 32) + "'"
						
			case aFldDel[nInd] == "_GRPEMP"
				cWhere += cDestAlias + "_GRPEMP = '" + PADR(cBixGrpEmp, 10) + "'"

			case aFldDel[nInd] == "_CDUNEG"
				cWhere += cDestAlias + "_CDUNEG = '" + PADR(cBixCDUneg, 10) + "'"

			case aFldDel[nInd] == "_CDEMPR"
				cWhere += cDestAlias + "_CDEMPR = '" + PADR(cBixCDEmpr, 10) + "'"

			otherwise
				cWhere += aFldDel[nInd]

		EndCase
	Next

	cSQL += cWhere
	
	//--------------------------------------------------------------------
	// Executa a instrução. 
	//--------------------------------------------------------------------
	If ( TcSQLExec( cSQL ) < 0 )
		sysout("BIXCleanStage", "TCSQLError():" + TCSQLError(), ERROR)
	Else
		TcRefresh( cTablename )
	EndIf

	//--------------------------------------------------------------------
	// Loga o fim do processo de limpeza. 
	//--------------------------------------------------------------------
	SysOut("BIXCleanStage", STR0018) 
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus
@param cAlias	Alias usado para abrir o cursor
@param cDataDe	Data de pesquisa no Protheus
@param cDataAte	Data de pesquisa no Protheus
@param aStruct	Estrutura da tabela corrente do extrator

@protected
@author  BI TEAM
@version P11
@since   22/07/2010
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXProcess
	sysout("BIXAdvPL", STR0019 + ": BIXAdvPL", WARNING) //"Método padrão e sem processamento"
return

//-------------------------------------------------------------------
/*/{Protheus.doc} sysout
Função responsável pela exibição de uma mensagem de log conforme
o tipo de mensagem no parâmetro sysoutType
@param cLocation	Localização aonde ocorreu o evento
@param cMessage		Mensagem a ser exibida
@param sysoutType	Tipo de mensagem: INFO, EXCEPTION, ERROR, WARNING ou FATAL. Default INFO
@param cStackMsg	Descrição do erro

@protected
@author  BI TEAM
@version P11
@since   22/07/2010
/*/
//-------------------------------------------------------------------
function sysout(cLocation, cMessage, sysoutType, cStackMsg )
	default sysoutType	:= INFO
	default cStackMsg 	:= ""

	If sysoutType == INFO
		conout( cBIStr( Date() ) + " " + Time() + " - " + cMessage )
	ElseIf sysoutType == ERROR
		conout( cBIStr( Date() ) + " " + Time() + " - " + STR0021 + ": " + cMessage ) //"ERRO GRAVE"
		conout( replicate("-", 61) )
		If ! Empty( cStackMsg )
			conout( cStackMsg )
			conout( replicate("-", 61) )
	    EndIf
		conout("")
	ElseIf sysoutType == WARNING
		conout( cBIStr( Date() ) + " " + Time() + " - " + STR0022 + ": " + cMessage ) //"ATENÇÃO"
		conout("")
	EndIf
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVldMonth
Tratamento para Fatos Mensais.
Verifica se o periodo informado no aParam é mensal
@param aParam	Parâmetros necessário para executar o extrator
	aParam[1] -> data inícial para a pesquisa
	aParam[2] -> data final para a pesquisa
@param cDesc	Descrição da fato

@protected
@author  BI TEAM
@version P11
@since   23/06/2010
@return aParms	Vetor contendo os períodos de extração mensal
/*/
//-------------------------------------------------------------------
method BIXVldMonth(aParam, cDesc) class BIXProcess
	local aParms   	:= aClone(aParam)
	local cDataDe  	:= aParms[1]
	local cDataAte 	:= aParms[2]
	Local dDataDe	:= SToD( cDataDe )
	local dDataAte  := SToD( cDataAte )
	local cMsg	   	:= ""
	local lHist		:= ( Month(dDataDe) <> Month(dDataAte) )
	local nMes 		:= Month(Date()) - 1
	Local dMesAnt	:= STod( cBiStr( Year( Date() ) ) + StrZero( nMes, 2 ) + '01' )
    
	Do Case  
		//--------------------------------------------------------------------
		// Período de Extração Mensal e somente para o mês corrente
		//--------------------------------------------------------------------                                        	
		Case ( "HKV" $ cDesc .OR. "HKU" $ cDesc ) 
			aParms[1] := DToS( firstDay( Date() ) )
			aParms[2] := DToS( lastDay( Date() ) )
			cMsg += cDesc + " " + STR0033 + CRLF 
			
		//--------------------------------------------------------------------
		// Período de Extração considera os meses completos de extração
		//--------------------------------------------------------------------	
		Case ( "HKR" $ cDesc .OR. "HL9" $ cDesc .OR.  "HLA" $ cDesc .OR. "HLC" $ cDesc .OR. "HYG" $ cDesc )
			aParms[1] := DToS( firstDay( dDataDe ) )
			aParms[2] := DToS( lastDay( dDataAte ) )
			
		//--------------------------------------------------------------------
		// Caso a carga seja histórica, o Período de Extração considera
		// os registros até o mês anterior a data de extração
		// Mas caso a casga seja incremental, o Período de Extração considera
		// somente o mês corrente
		//--------------------------------------------------------------------				
		Case (  "HQB" $ cDesc )
			if lHist 
				aParms[1] := DToS( firstDay( dDataDe ) )		
				aParms[2] := DToS( lastDay( dMesAnt ) )
			Else
				aParms[1] := DToS( firstDay( Date() ) )
				aParms[2] := DToS( lastDay( Date() ) )			
			EndIf
			
		//--------------------------------------------------------------------
		// Período de Extração considera somente o mês indicado como mês
		// final de extração
		//--------------------------------------------------------------------				
		OtherWise
			aParms[1] := DToS( firstDay( dDataAte ) )
			aParms[2] := DToS( lastDay( dDataAte ) )
			cMsg += cDesc + " " + STR0024 + CRLF 
	EndCase
	
	if !(aParms[1] == cDataDe) .OR. !(aParms[2] == cDataAte)
		cMsg += STR0025 + CRLF //"O valor informado para importação foi:"
		cMsg += STR0026 + " " + cDataDe + CRLF //"Data De:"
		cMsg += STR0027 + " " + cDataAte + CRLF //"Data Até:"

		cMsg += STR0028 + CRLF //"O valor foi alterado para:"
		cMsg += STR0026 + " " + aParms[1] + CRLF //"Data De:"
		cMsg += STR0027 + " " + aParms[2] + CRLF //"Data Ate:"

		sysout("BIXExtractor", cMsg, WARNING)
	endif
return aParms


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetType
Retorna o tipo de extração que está sendo efetuada.

@protected
@author  Marcia Junko
@version P11
@since   05/06/2017
@return ::nTypeExtract, numérico, [1] - Completo ou [2] - CONDICIONAL
/*/
//-------------------------------------------------------------------
method BIXGetType() class BIXProcess
Return ::nTypeExtract

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXInstancia
Função responsável pela recuperação da instância da instalação do extrator corrente

@protected
@author  BI TEAM
@version P11
@since   30/07/2010
@return string contendo a instância da instalação
/*/
//-------------------------------------------------------------------
function BIXInstancia()
	Local nInstance := 0

	If( Empty( __cInstance ) )
		__cInstance		:= "01"
		nInstance 		:= nBIVal( GetSrvProfString( "BIINSTANCE", "01" ) )
	
		If ( nInstance >= 1 .And. nInstance <= 99 )
			__cInstance := StrZero( nInstance, 2 )
		EndIf
	EndIf 
return __cInstance

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLinhaProduto
Função responsável pela recuperação da linha de produto para o extrator corrente

@protected
@author  BI TEAM
@version P11
@since   30/07/2010
@return string contendo a linha de produto
/*/
//-------------------------------------------------------------------
function BIXLinhaProduto()
return LINHA_PRODUTO

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLinkStage
Responsável pela criação do TcLink apontando para o Stage

@protected
@author  BI TEAM
@version P11
@since   11/06/2010
@return nRet	Número da conexão aberta
/*/
//-------------------------------------------------------------------
function BIXLinkStage()
	Local cType			:= BIXLinkProperty(,"CONNECTION")	// Tipo de conexão ao top connect
	Local cDbStage		:= BIXLinkProperty(,"DATABASE") 	// Tipo do banco de dados
	Local cAliasStage	:= BIXLinkProperty(,"ALIAS")		// Alias do dbAcess
	Local cServerStage	:= BIXLinkProperty(,"SERVER")		// Servidor de Banco de Dados
	Local nPortStage	:= BIXLinkProperty(,"PORT")			// Porta do servidor de banco de dados
	Local nRet			:= -1

	nPortStage := nBIVal( nPortStage )

	if ( nBIXConn == 0 )
		If ( Empty( cType ) .And. Empty( cDbStage ) .And. Empty( cAliasStage ) .And. Empty( cServerStage ) )
			return nRet
		ElseIf !( Empty( cType ) .Or. Empty( cDbStage ) .Or. Empty( cAliasStage ) .Or. Empty( cServerStage ) )
			nRet := nBIOpenDB( cDbStage, cAliasStage, cServerStage, cType, , nPortStage )
			
			If ( nRet < 0 )
				sysout("BIXExtractor", STR0030 + cBIStr( nRet ), INFO) //"Atenção: conexão com a base do Stage falhou. Por favor, verifique a conexão e seus parâmetros."
			else
				nBIXConn += 1
			EndIf
		EndIf
	else
		nBIXConn += 1
		nRet := 1
	endif
return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUnlinkStage
Responsável pela destruição do TcLink apontando para o Stage

@protected
@author  BI TEAM
@version P11
@since   11/06/2010
/*/
//-------------------------------------------------------------------
function BIXUnlinkStage()
	nBIXConn -= 1

	if nBIXConn  == 0
		BICloseDB(.F., .F., .T.)
	elseif nBIXConn  < 0
 		sysout("BIXExtractor", STR0034, ERROR) // Número de conexões inválido, por favor, revise seus parâmetros.
	endif
return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCheckStage
Responsável pela verificação da tabela, ou seja, cria quando não existir
e caso contrário verifica pela sua estrutura

@param cTable			Nome da tabela no Protheus
@param aFields			Definição dos campos da tabela
@param aIndexes		Definição dos índices da tabela

@protected
@author  BI TEAM
@version P11
@since   11/06/2010
/*/
//-------------------------------------------------------------------
function BIXCheckStage( cTable, aFields, aIndexes )
	Local oTable		:= TBITable():New( cTable, cTable )
	Local aKey			:= {}
	Local nField		:= 0  
	Local nIndex		:= 0  

	//-------------------------------------------------------------------
	// Habilita o log. 
	//-------------------------------------------------------------------       
	oTable:bLogger( {|x| Sysout("BIXEXTRACTOR", cTable + " " + x, INFO )} )

	//-------------------------------------------------------------------
	// Recupera os campos e os índices da tabela. 
	//-------------------------------------------------------------------
	If ( aFields == Nil )
	   	aFields := BIXFieldsSX3( cTable ) 		
	EndIf

	If ( aIndexes == Nil )
		aIndexes := BIXIndexesSIX( cTable )
	EndIf
            
	//-------------------------------------------------------------------
	// Verifica a integridade da estrutura da tabela. 
	//-------------------------------------------------------------------  
 	If ( aFields == Nil .Or. Len( aFields ) == 0 )  
 		Sysout( "BIXEXTRACTOR", cTable + STR0007, ERROR ) //" estrutura de campos não encontrada!" 
 		Return  
 	EndIf           
    
 	If ( aIndexes == Nil .Or. Len( aIndexes ) == 0 )
 		Sysout( "BIXEXTRACTOR", cTable + STR0008, ERROR ) //" estrutura de índices não encontrada!"
 		Return 
 	EndIf

	//-------------------------------------------------------------------
	// Monta a estrutura de campos da tabela. 
	//-------------------------------------------------------------------
	For nField := 1 To Len( aFields )
 		oTable:addField( TBIField():New( aFields[nField][FIELD_NAME], aFields[nField][FIELD_TYPE], aFields[nField][FIELD_SIZE], aFields[nField][FIELD_DECIMAL] ))		
	Next nField    

	//-------------------------------------------------------------------
	// Monta a estrutura de índices da tabela. 
	//-------------------------------------------------------------------
	For nIndex := 1 To Len( aIndexes )  
		If ( ValType( aIndexes[nIndex] ) == "C" ) 
			aKey := aBIToken( aIndexes[nIndex], "+", .F. )  
		Else
			aKey := aIndexes[nIndex]	
		EndIf 

		oTable:addIndex(TBIIndex():New( cTable + cBIStr(nIndex), aKey, .F.) )  
	Next nIndex
 
	//-------------------------------------------------------------------
	// Cria/Atualiza a tabela no banco. 
	//-------------------------------------------------------------------	             
	oTable:ChkStruct( .F., .F., .T., .T. )
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEmptyRecord
Insere o registro INDEFINIDO, FORMULA e COMPARTILHADO em um dimensão. 

@param cEntity			Dimensão na qual o registro INDEFINIDO, FORMULA e COMPARTILHADO será inserido.
@param cPrimaryKey	Chave primária da origem da dimensão. 	
@param aFields			Lista de campos da dimensão
					
@author  BI TEAM
@version P11
@since   14/01/2011
/*/
//-------------------------------------------------------------------
Static Function BIXEmptyRecord( cEntity, cPrimaryKey, aFields )
	Local aFieldsList		:= {}
   	Local aFieldsValue		:= {} 	
	Local aDimension		:= BIXGetDimensao()
	Local nDimension		:= 0 
	Local nField			:= 0
	Local nValue			:= 0
	Local nHandle			:= ""	
	Local cLock 			:= BIXLock( "EMPTY", cEntity, .F. )	
	Local cQuery 			:= ""
	Local lPeriod 			:= ( cEntity == "HK2" )
	
	Default cEntity 		:= ""
	Default cPrimaryKey 	:= ""
	Default aFields 		:= {}
	
	nDimension		:= aScan( aDimension, {|x| x[1] == AllTrim( cEntity ) } ) 
	
	If ( nDimension > 0 .And. ! lPeriod )
		//-------------------------------------------------------------------
		// Lock.
	   	//-------------------------------------------------------------------                              
		While ( ( nHandle := FCreate( cLock, 1 ) ) == -1 )
			Sleep( 5000 ) 
		EndDo 	

		//-------------------------------------------------------------------
		// Lista de campos.
		//-------------------------------------------------------------------
		For nField := 1 to len( aFields )
			aAdd( aFieldsList, aFields[nField, FIELD_NAME] ) 
		Next nField

		aAdd( aFieldsList, "R_E_C_N_O_" )

		//-------------------------------------------------------------------
		// Remove os registros INDEFINIDO, FORMULA e COMPARTILHADO.
		//-------------------------------------------------------------------	
		BIXRemoveEmpty( cEntity )

		//-------------------------------------------------------------------
		// Insere o registro INDEFINIDO.
		//-------------------------------------------------------------------	
		BIXUndefined( cEntity, cPrimaryKey, aFields, aFieldsValue )
		
		//-------------------------------------------------------------------
		// Insere o registro FORMULA.
		//-------------------------------------------------------------------
		BIXFormula( cEntity, cPrimaryKey, aFields, aFieldsValue )
		
		//-------------------------------------------------------------------
		// Insere o registro COMPARTILHADO.
		//-------------------------------------------------------------------
		BIXShared( cEntity, cPrimaryKey, aFields, aFieldsValue )
		
		//-------------------------------------------------------------------
		// Lista de valores.
		//-------------------------------------------------------------------
		For nValue := 1 To Len( aFieldsValue )
			//-------------------------------------------------------------------
			// Formata a instrução.
			//-------------------------------------------------------------------
			cFields 	:= cBIConcatWSep( ",", aFieldsList )
	  		cValues 	:= cBIConcatWSep( ",", aFieldsValue[nValue] )		   		
	  		cQuery 	:= " INSERT INTO " + cEntity 
	  		cQuery 	+= " (" + cFields + ")"
			cQuery 	+= " VALUES (" + cValues + ")" 		
		
	       //--------------------------------------------------------------------
			// Executa a instrução. 
			//--------------------------------------------------------------------
  			If ( TCSQLExec( cQuery ) < 0 )
  				SysOut("BIXEmptyRecord", TCSQLError() )
  			EndIf 	
		Next nField
		
		//-------------------------------------------------------------------
		// Unlock.
	   	//------------------------------------------------------------------- 
		FClose( nHandle )  
		FErase( cLock )
	EndIf 
Return cQuery 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRemoveEmpty
Responsável pela limpeza do registro indefinido da tabela do Stage.

@param cEntity	 	Dimensão na qual os registros INDEFINIDO seão removidos. 
@return cQuery		Instrução SQL para remoção dos registros.

@author  Marcia Junko
@version P11
@since   25/10/2013
/*/
//-------------------------------------------------------------------
Static Function BIXRemoveEmpty( cEntity )
   	Local cQuery		:= ""

   	Default cEntity	:= ""

	//-------------------------------------------------------------------	
	// Instrução de remoção de INDEFINIDO, FORMULA e COMPARTILHADO.. 
	//-------------------------------------------------------------------	
   	cQuery += " DELETE FROM " + cEntity
	cQuery += " WHERE "
	cQuery += 		cEntity + "_FILIAL = '__'" 
	cQuery += " AND "
	cQuery += "(" 
	cQuery +=  	cEntity + "_GRPEMP = '" + cEmpAnt + "'" 
	cQuery += " 	OR " 
	cQuery += 		cEntity + "_GRPEMP = 'INDEFINIDO'" 
	cQuery += " 	OR " 
	cQuery += 		cEntity + "_GRPEMP = 'FORMULA'" 
	cQuery += " 	OR " 
	cQuery +=    	cEntity + "_GRPEMP = 'COMPARTILH'" 
	cQuery += ")"				
	
	//-------------------------------------------------------------------	
	// Executa a instrução. 
	//-------------------------------------------------------------------			
	If ( TcSQLExec( cQuery ) < 0 )
		SysOut("BIXRemoveEmpty", TCSQLError())
	EndIf
return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUndefined
Insere o registro INDEFINIDO em um dimensão. 

@param cEntity			Dimensão na qual o registro INDEFINIDO será inserido
@param cPrimaryKey	Chave primária da origem da dimensão. 	
@param aFields			Lista de campos da dimensão
@param aFieldsValue	Lista com os valores para os campos da dimensão. 	
@return aFieldsValue	Lista com os valores para os campos da dimensão. 	
			
@author  Valdiney V GOMES
@version P11
@since   24/02/2015
/*/
//-------------------------------------------------------------------
Static Function BIXUndefined( cEntity, cPrimaryKey, aFields, aFieldsValue )
   	Local aValue			:= {}	 
   	Local nField			:= 0
	Local xValue			:= Nil 
	
	Default cEntity		:= ""
	Default cPrimaryKey	:= ""
	Default aFields		:= {}
	Default aFieldsValue	:= {}

	For nField := 1 to len( aFields )
		//-------------------------------------------------------------------
		// Define o valor dos campos.
		//-------------------------------------------------------------------	
		If ( "_FILIAL" $ aFields[nField, FIELD_NAME] )
			xValue := "__"

		ElseIf ( "_LINPRO" $ aFields[nField, FIELD_NAME] )
			xValue := BIXLinhaProduto()

		ElseIf ( "_ISTCIA" $ aFields[nField, FIELD_NAME] )
			xValue := BIXInstancia()

		ElseIf ( aFields[nField, FIELD_NAME] $ cPrimaryKey ) .And. ( aFields[nField, FIELD_SIZE] == 32 )
			xValue := BIXDoKey(LK_EMPTY + '|',, .T.) 

		ElseIf ( aFields[nField, FIELD_TYPE] == "C" )
			xValue := Left( LK_DESC_EMPTY, aFields[nField, FIELD_SIZE] ) 
			
		ElseIf ( aFields[nField, FIELD_TYPE] == "N" )
			xValue := NUM_EMPTY

		ElseIf ( aFields[nField, FIELD_TYPE] == "D" )
			xValue := DATE_EMPTY

		ElseIf ( aFields[nField, FIELD_TYPE] == "L" )
			xValue := BOL_EMPTY
		EndIf
		
		//-------------------------------------------------------------------
		// Lista de valores.
		//-------------------------------------------------------------------
		If ( aFields[nField, FIELD_TYPE] == "C" ) 
			aAdd( aValue, "'" + StrTran( PadR( BIXClearChar( xValue ), aFields[nField, 3] ) , "'", "''" ) + "'" ) 
		Else
			If ( ValType( xValue ) == "D" )
				aAdd( aValue, "'" + PadR( DToS( xValue ), aFields[nField, 3] ) + "'" ) 
			Else
				aAdd( aValue, cBIStr( xValue ) ) 
			EndIf 
		EndIf	
	Next nField

	//-------------------------------------------------------------------
	// Define o R_E_C_N_O_.
	//-------------------------------------------------------------------
	aAdd( aValue, BIXRecnoFactory( cEntity ) ) 
	
	//-------------------------------------------------------------------
	// Retorna a lista de valores para os campos.
	//-------------------------------------------------------------------
	aAdd( aFieldsValue, aValue )		      	      	
Return aFieldsValue  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFormula
Insere o registro FORMULA em um dimensão. 

@param cEntity			Dimensão na qual o registro FORMULA será inserido
@param cPrimaryKey	Chave primária da origem da dimensão. 	
@param aFields			Lista de campos da dimensão
@param aFieldsValue	Lista com os valores para os campos da dimensão. 	
@return aFieldsValue	Lista com os valores para os campos da dimensão. 
					
@author  Valdiney V GOMES
@version P11
@since   24/02/2015
/*/
//-------------------------------------------------------------------
Static Function BIXFormula( cEntity, cPrimaryKey, aFields, aFieldsValue )
   	Local aValue			:= {}
	Local aFormula   		:= {"HJ5", "HG8", "HHM", "HHL", "HHO", "HHP", "HHQ", "HHR", "HHS", "HG9", "HHN", "HHT"}
   	Local nFormula 		:= 0
   	Local nField			:= 0
	Local xValue			:= Nil 

	Default cEntity		:= ""
	Default cPrimaryKey	:= ""
	Default aFields		:= {}
	Default aFieldsValue	:= {}

	nFormula 	:= aScan( aFormula , cEntity)

	If ( nFormula > 0 )  
		For nField := 1 to len( aFields )			
			//-------------------------------------------------------------------
			// Define o valor dos campos.
			//-------------------------------------------------------------------	
			If ( "_FILIAL" $ aFields[nField, FIELD_NAME] )
				xValue := "__"

			ElseIf ( "_LINPRO" $ aFields[nField, FIELD_NAME] )
				xValue := BIXLinhaProduto()

			ElseIf ( "_ISTCIA" $ aFields[nField, FIELD_NAME] )
				xValue := BIXInstancia()

			ElseIf ( aFields[nField, FIELD_NAME] $ cPrimaryKey ) .And. ( aFields[nField, FIELD_SIZE] == 32 )
				xValue := BIXDoKey(LK_FORM_EMPTY + '|',, .T.) 

			ElseIf ( aFields[nField, FIELD_TYPE] == "C" )
				xValue := Left( LK_DESC_FORMUL, aFields[nField, FIELD_SIZE] ) 
				
			ElseIf ( aFields[nField, FIELD_TYPE] == "N" )
				xValue := NUM_EMPTY

			ElseIf ( aFields[nField, FIELD_TYPE] == "D" )
				xValue := DATE_EMPTY

			ElseIf ( aFields[nField, FIELD_TYPE] == "L" )
				xValue := BOL_EMPTY
			EndIf
	
			//-------------------------------------------------------------------
			// Lista de valores.
			//-------------------------------------------------------------------
			If ( aFields[nField, FIELD_TYPE] == "C" ) 
				aAdd( aValue, "'" + StrTran( PadR( BIXClearChar( xValue ), aFields[nField, 3] ) , "'", "''" ) + "'" ) 
			Else
				If ( ValType( xValue ) == "D" )
					aAdd( aValue, "'" + PadR( DToS( xValue ), aFields[nField, 3] ) + "'" ) 
				Else
					aAdd( aValue, cBIStr( xValue ) ) 
				EndIf 
			EndIf	
		Next nField
	
		//-------------------------------------------------------------------
		// Define o R_E_C_N_O_.
		//-------------------------------------------------------------------
		aAdd( aValue, BIXRecnoFactory( cEntity ) ) 
		
		//-------------------------------------------------------------------
		// Retorna a lista de valores para os campos.
		//-------------------------------------------------------------------
		aAdd( aFieldsValue, aValue )   	      	
	EndIf 
Return aFieldsValue 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXShared
Insere o registro COMPARTILHADO em um dimensão. 

@param cEntity			Dimensão na qual o registro COMPARTILHADO será inserido
@param cPrimaryKey	Chave primária da origem da dimensão. 	
@param aFields			Lista de campos da dimensão
@param aFieldsValue	Lista com os valores para os campos da dimensão. 	
@return aFieldsValue	Lista com os valores para os campos da dimensão. 
					
@author  Valdiney V GOMES
@version P11
@since   24/02/2015
/*/
//-------------------------------------------------------------------
Static Function BIXShared( cEntity, cPrimaryKey, aFields, aFieldsValue )
   	Local aValue			:= {}
	Local aShared   		:= {"HKK"}
	Local aSM0				:= FWLoadSM0()
	Local aEntity			:= {}
	Local nEntity			:= 0
	Local nShared			:= 0
   	Local nField			:= 0
	Local cGroup 			:= FWGrpCompany()
	Local cCompany		:= ""
	Local cUnitBusiness	:= ""
	Local xValue			:= Nil 

	Default cEntity		:= ""
	Default cPrimaryKey	:= ""
	Default aFields		:= {}
	Default aFieldsValue	:= {}

	nShared 	:= aScan( aShared , cEntity)

	If ( nShared > 0 )
		//-------------------------------------------------------------------
		// Recupera todas as entidades quando houver gestão de empresa.  
		//------------------------------------------------------------------- 	
		For nEntity := 1 To Len( aSM0 )
			If ( aSM0[nEntity][1] == cGroup )
				// Gera registro para o grupo. 
				// Esta adição foi necessária para quando as informações são completamente 
				// compartilhadas na origem. Adiciona-se o item em branco para que, 
				// ao gerar a chave na função correspondente, a empresa não seja duplicada na chave.  
				//-------------------------------------------------------------------			
				If ( aScan( aEntity, {|x| x[1] == ""}) == 0 )
					aAdd( aEntity, { "", "", "", ""} )
				EndIf							
			
				//-------------------------------------------------------------------
				// Recupera as empresas.  
				//-------------------------------------------------------------------
				If !( Empty( aSM0[nEntity][3] ) )
					cCompany := aSM0[nEntity][3]
	
					If ( aScan( aEntity, {|x| x[1] == cCompany}) == 0 )
						aAdd( aEntity, { cCompany, aSM0[nEntity][3], "", aSM0[nEntity][2] } )
					EndIf
					
					//-------------------------------------------------------------------
					// Recupera a unidades de negócio.  
					//-------------------------------------------------------------------
					If !( Empty(aSM0[nEntity][4]) )
						cUnitBusiness := aSM0[nEntity][3] + "|" + aSM0[nEntity][4]
	
						If Ascan( aEntity, {|x| x[1] == cUnitBusiness}) == 0
							aAdd( aEntity, {cUnitBusiness, aSM0[nEntity][3], aSM0[nEntity][4], aSM0[nEntity][2] } )
						EndIf
					EndIf
				EndIf
			EndIf
		Next nEntity
		
		//-------------------------------------------------------------------
		// Recupera a entidade corrente quando não houver gestão de empresa.  
		//-------------------------------------------------------------------
		If ( Len( aEntity ) == 0 )
			aAdd( aEntity, { "", "", "", "" } )
		EndIf 
		
		//-------------------------------------------------------------------
		// Insere todos os possíveis compatilhamentos.  
		//-------------------------------------------------------------------	
		For nEntity := 1 To Len( aEntity )
			aValue			:= {}
			cDescription 	:= ""
	
			For nField := 1 To Len( aFields )
				//-------------------------------------------------------------------
				// Define o valor dos campos.
				//-------------------------------------------------------------------	
				If "_FILIAL" $ aFields[nField, FIELD_NAME]
					xValue := "__"
	
				ElseIf "_LINPRO" $ aFields[nField, FIELD_NAME]
					xValue := BIXLinhaProduto()
	
				ElseIf "_ISTCIA" $ aFields[nField, FIELD_NAME]
					xValue := BIXInstancia()
	
		 		ElseIf '_GRPEMP' $ aFields[nField, FIELD_NAME] 
		 			xValue := cGroup
	
		 		ElseIf '_CDUNEG' $ aFields[nField, FIELD_NAME]
		 			xValue := aEntity[nEntity][3]
	
		 		ElseIf '_CDEMPR' $ aFields[nField, FIELD_NAME]
		 			xValue := aEntity[nEntity][2]
	
				ElseIf "_ESTABL" $ aFields[nField, FIELD_NAME]
					IF !Empty(aEntity[nEntity][1])
						xValue := BIXDoKey( aEntity[nEntity][1] + '|__|' )
					Else 
						xValue := BIXDoKey("__|" )  // Se for INDEFINIDO, irá gerar a chave sem a empresa
					EndIf
				ElseIf "_CODIGO" $ aFields[nField, FIELD_NAME]
					//-------------------------------------------------------------------
					// Preenchimento do código do Grupo
					// Necessário devido a adicição do item com parâmetros em branco no array.
					// Vide início da função.  
					//-------------------------------------------------------------------					
					if Empty( aEntity[nEntity][1] )
						xValue := cGroup
					Else		
						xValue := aEntity[nEntity][1]
					EndIf  
	
				ElseIf "_NOME" $ aFields[nField, FIELD_NAME]
					//-------------------------------------------------------------------
					// Descrição do Grupo.  
					//-------------------------------------------------------------------					
					if Empty( aEntity[nEntity][1] )
						cDescription += Trim( FWGrpName())
					EndIf
					//-------------------------------------------------------------------
					// Descrição da empresa.  
					//-------------------------------------------------------------------
					If ! ( Empty( aEntity[nEntity][2] ) )
						cDescription += Trim( FWCompanyName( cGroup, aEntity[nEntity][4] ) )
					EndIf
					
					//-------------------------------------------------------------------
					// Descrição da unidade de negócio.  
					//-------------------------------------------------------------------
					If ! ( Empty( aEntity[nEntity][3] ) )
						If ! ( Empty( cDescription ) )
							cDescription += "|"
						EndIf
						cDescription += Trim(FWUnitName(cGroup, aEntity[nEntity][4] ))
					EndIf
	
					xValue := Left( cDescription + " " + STR0039, aFields[nField, FIELD_SIZE]) //"(Compartilhado)"
	
				ElseIf aFields[nField, FIELD_NAME] $ cPrimaryKey .AND. aFields[nField, FIELD_SIZE] == 32
					xValue := BIXDoKey(LK_FORM_EMPTY + '|' )
	
				ElseIf aFields[nField, FIELD_TYPE] == "C"
					xValue := left( LK_DESC_SHARED, aFields[nField, FIELD_SIZE] )
	
				ElseIf aFields[nField, FIELD_TYPE] == "N"
					xValue := NUM_EMPTY
	
				ElseIf aFields[nField, FIELD_TYPE] == "D"
					xValue := DATE_EMPTY
	
				ElseIf aFields[nField, FIELD_TYPE] == "L"
					xValue := BOL_EMPTY
				EndIf
				
				//-------------------------------------------------------------------
				// Lista de valores.
				//-------------------------------------------------------------------
				If ( aFields[nField, FIELD_TYPE] == "C" ) 
					aAdd( aValue, "'" + StrTran( PadR( BIXClearChar( xValue ), aFields[nField, 3] ) , "'", "''" ) + "'" ) 
				Else
					If ( ValType( xValue ) == "D" )
						aAdd( aValue, "'" + PadR( DToS( xValue ), aFields[nField, 3] ) + "'" ) 
					Else
						aAdd( aValue, cBIStr( xValue ) ) 
					EndIf 
				EndIf	
			Next nField
		
			//-------------------------------------------------------------------
			// Define o R_E_C_N_O_.
			//-------------------------------------------------------------------
			aAdd( aValue, BIXRecnoFactory( cEntity ) ) 
			
			//-------------------------------------------------------------------
			// Retorna a lista de valores para os campos.
			//-------------------------------------------------------------------
			aAdd( aFieldsValue, aValue ) 
		Next nEntity
	EndIf
Return aFieldsValue 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFieldsSX3
Recupera todos os campos que serão criados no Stage a partir de uma tabela
do SX, nome desta que deverá ser passado no parâmetro cSXTablename
@param cSXTablename	Nome da tabela no SX

@protected
@author  BI TEAM
@version P11
@since   28/06/2010
@return aTblFields	Array cujos elementos são os campos no SX3.
	Sendo que cada elemento contém um array com:
		[1] - nome, [2] - tipo, [3] - tamanho, [4] - casas decimais
/*/
//-------------------------------------------------------------------
function BIXFieldsSX3(cSXTablename)
	Local aTblFields := {}
	Local aField

	dbSelectArea("SX3")
	SX3->( dbSetOrder(1) )

	If SX3->( dbSeek(cSXTablename) )
		While SX3->(! EoF() ) .AND. SX3->X3_ARQUIVO == cSXTablename
			aField := {}

			aAdd( aField, AllTrim(SX3->X3_CAMPO) )
			aAdd( aField, SX3->X3_TIPO )
			aAdd( aField, SX3->X3_TAMANHO )
			aAdd( aField, SX3->X3_DECIMAL )

			aAdd( aTblFields, aField )
			SX3->( dbSkip() )
		EndDo
	EndIf
return aTblFields

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXIndexesSIX
Recupera todos os indexes que serão criados no Stage a partir de uma tabela
do SX, nome desta que deverá ser passado no parâmetro cSXTablename
@param cSXTablename	Nome da tabela no SX

@protected
@author  BI TEAM
@version P11
@since   28/06/2010
@return aTblIndexes	Vetor cujos elementos são os índices no SIX.
/*/
//-------------------------------------------------------------------
function BIXIndexesSIX(cSXTablename)
	Local aTblIndexes := {}

	dbSelectArea("SIX")
	SIX->( dbSetOrder(1) )

	If SIX->( dbSeek(cSXTablename) )
		While SIX->(! EoF() ) .AND. SIX->INDICE == cSXTablename
			aAdd( aTblIndexes, AllTrim(SIX->CHAVE) )
			SIX->( dbSkip() )
		EndDo
	EndIf
return aTblIndexes

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrimaryKeySX2
Recupera o campo chave primária (Primary Key - PK)
@param cSXTablename	Nome da tabela no SX
@param lFunction 	Define se adiciona funções na expressão

@protected
@author  BI TEAM
@version P11
@since   28/06/2010
@return cReturn		Retorna a chave única cadastrada
/*/
//-------------------------------------------------------------------
static function BIXPrimaryKeySX2(cSXTablename, lFunction)
	Local cReturn := ""
	Local nInd
	Local aAux
	Local cAux
	Local nPos 	  := 0

	Default lFunction := .F.

	If (nPos := Ascan(aPrimaryKey, {|x| x[1] == cSXTablename } ) ) == 0
		if cSXTablename != "SX5"
			dbSelectArea("SX2")
			SX2->( dbSetOrder(1) )
	
			If SX2->( dbSeek(cSXTablename) )
				cReturn := AllTrim(SX2->X2_UNICO)
	
				// Tratamento caso o campo X2_UNICO não esteja preenchido, busca do SIX
				If Empty(cReturn)
					dbSelectArea("SIX")
					SIX->( dbSetOrder(1) )
					If SIX->( dbSeek(cSXTablename) )
						cReturn := AllTrim(SIX->CHAVE)
					EndIf
				EndIf
	
				If !lFunction
					// verifica a existência de alguma função na chave primária
					If at("(", cReturn) > 0 .AND. at(")", cReturn) > 0
						aAux := aBIToken(cReturn, '+')
						cReturn := ""
						For nInd := 1 to len(aAux)
							cAux := aAux[nInd]
							If at("(", cAux) > 0 .AND. at(")", cAux) > 0
								cAux := substr( cAux, at("(", cAux) + 1 )
	
								If at(",", cAux) > 0
									cAux := substr( cAux, 0, at(",", cAux) - 1 )
								Else
									cAux := substr( cAux, 0, at(")", cAux) - 1 )
								EndIf
							EndIf
							cReturn += '+' + cAux
						Next
						cReturn := subStr(cReturn, 2)
					EndIf
				EndIf
			EndIf
		Else
			cReturn := "X5_FILIAL+X5_CHAVE"
		EndIf
		Aadd(aPrimaryKey, {cSXTablename, cReturn})
	Else
		cReturn := aPrimaryKey[nPos][2]
	EndIF
return cReturn

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDoKey
Gera a chave do registro de acordo com os parâmetros configurados. 

@param xValue, indefinido, Conteúdo para geração da chave
@param aEntity, array, Entidade no formato { TABELA, .T. ou .F. } onde T = Tabela da Stage e F = Tabela do ERP. 
@param lNoCompany, lógico, Indica se monta a chave sem empresa ou arquivo. 
@param lDimension, lógico, Indica se a entidade para a qual a chave será gerada é uma dimensão. 
@return cKey Chave do registro. 

@author  BI TEAM
@version P11
@since   14/02/2011
/*/
//-------------------------------------------------------------------
function BIXDoKey( xValue, aEntity, lNoCompany, lDimension )
	Local cKey 		:= ""
	Local cTable	:= ""
	Local cFile		:= ""
	Local cEntity	:= ""
	Local lFSD		:= .F. 

	Default xValue 		:= Nil
	Default aEntity		:= {}
	Default lNoCompany 	:= .F.
	Default lDimension 	:= .F. 

   	//-------------------------------------------------------------------
	// Monta a chave do registro... 
	//-------------------------------------------------------------------
	If ( lNoCompany )
		//-------------------------------------------------------------------
		// ...sem considerar a empresa e nem arquivo. 
		//-------------------------------------------------------------------
		cKey := BIXLinhaProduto() + '|'+ BIXInstancia() + '|'+ LK_EMPTY + '|' + BIXCompositeKeyUnd( RTrim( cBIStr( xValue ) ) )
	Else
		If ( lSharedFile )
			//-------------------------------------------------------------------
			// Identifica se a chave será gerada para uma entidade.
			//-------------------------------------------------------------------
			If ! ( Empty( aEntity ) )	
				cEntity := aEntity[1]
				lFSD 	:= aEntity[2]
		
				//-------------------------------------------------------------------
				// Identifica se é uma entidade do Protheus ou da FSD. 
				//-------------------------------------------------------------------
				If( lFSD )
					//-------------------------------------------------------------------
					// Identifica se a entidade é uma dimensão. 
					//-------------------------------------------------------------------
					If ( lDimension )
						//-------------------------------------------------------------------
						// Recupera a tabela do fluxo principal da dimensão. 
						//-------------------------------------------------------------------
						cTable := BIXGetTable( cEntity )
					EndIf				
				Else
					cTable := cEntity	
				EndIf  
			EndIf

			//-------------------------------------------------------------------
			// Identifica se é uma tabela do dicionário. 
			//-------------------------------------------------------------------	
			If ( ! Empty( cTable ) .And. ! cTable == "BIX" .And. AliasInDic( cTable ) )
				SX2->( DBSetOrder(1) )
				
				If ( SX2->( MSSeek( cTable ) ) )
					cFile := AllTrim( SX2->X2_ARQUIVO )	
				EndIf			
			Else
				cFile := cEmpAnt		
			EndIf 	

			//-------------------------------------------------------------------
			// Monta a chave do registro considerando arquivo. 
			//-------------------------------------------------------------------
			cKey := BIXLinhaProduto() + '|'+ BIXInstancia() + '|'+ cFile + '|' + BIXCompositeKeyUnd( RTrim( cBIStr( xValue ) ) )
		Else
			//-------------------------------------------------------------------
			// ...considerando a empresa. 
			//-------------------------------------------------------------------
			cKey := BIXLinhaProduto() + '|'+ BIXInstancia() + '|'+ cEmpAnt + '|' + BIXCompositeKeyUnd( RTrim( cBIStr( xValue ) ) )	
		EndIf 
	EndIf
	
   	//-------------------------------------------------------------------
	// Transforma a chave em MD5 quando excede 32 posições. 
	//-------------------------------------------------------------------
	If ( Len( cKey ) > 32 )
		cKey := Upper( MD5( cKey, 2 ) )
	EndIf
return cKey

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetMoeda
Retorna a quantidade de moedas utilizadas pelo sistema

@protected
@author  BI TEAM
@version P11
@since   14/02/2011
@return aBIMoedas	Array de Moedas do sistema, ou da fato requisitada.
/*/
//-------------------------------------------------------------------
function BIXGetMoeda()
	local aBiMoeda	:= {}
	local aFinMoeda	:= fDescMoed()
	local nCount	:= 0

	for nCount := 1 to len(aFinMoeda)
		aadd(aBiMoeda,{ val( left( aFinMoeda[nCount], 2)), Alltrim( substr( aFinMoeda[nCount], 3, len( aFinMoeda[nCount] ) - 2))})
	next nCount
return aBiMoeda

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetParms
Normaliza parâmetros de entrada
@param aParam	Parâmetros de execução

@protected
@author  BI TEAM
@version P11
@return aParam	Vetor com os parâmetros para extração
	aParam[1] -> Data de
	aParam[2] -> Data até
	aParam[3] -> Áreas para execução do extrator
	aParam[4] -> Perfil de extração
/*/
//-------------------------------------------------------------------
function BIXGetParms(aParam)
	Local dStartDate := BIXStartRunning()

	//Verifica se a passagem de parametros foi feita pelo SchedDef
	If ! ( valtype(aParam) == "A" )
		aParam := {}

		Do Case
			Case MV_PAR01 == 1 //Dia Atual
				aAdd(aParam, dtos( dStartDate ))
				aAdd(aParam, dtos( dStartDate ))
			Case MV_PAR01 == 2 //Dia Anterior
				aAdd(aParam, dtos( dStartDate - 1 ))
				aAdd(aParam, dtos( dStartDate - 1 ))
			Case MV_PAR01 == 3 //Mês Atual
				aAdd(aParam, dtos( FirstDay( dStartDate )))
				aAdd(aParam, dtos( LastDay( dStartDate )))
			Case MV_PAR01 == 4 //Mês Anterior
				aAdd(aParam, dtos( FirstDay( FirstDay( dStartDate ) - 1 )))
				aAdd(aParam, dtos( LastDay( FirstDay( dStartDate ) - 1 )))
			Otherwise
				aAdd(aParam, dtos( MV_PAR02 )) //Data De
				aAdd(aParam, dtos( MV_PAR03 )) //Data Ate
		EndCase

		//-------------------------------------------------------------------
		// Áreas para carga da stage.
		//-------------------------------------------------------------------
		If !( Type( "MV_PAR04" ) == "U" )
			aAdd( aParam, MV_PAR04 )

			//-------------------------------------------------------------------
			// Perfil de extração.
			//-------------------------------------------------------------------
			If !( Type( "MV_PAR05" ) == "U" )
				aAdd( aParam, MV_PAR05 )
			EndIf
		EndIf
	EndIf
return aParam


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDelFields
Retorna campos utilizados na limpeza de tabelas
@param cAlias	Nome da tabela
@param cDataDe	Data início
@param cDataAte	Data final

@protected
@author  BI TEAM
@version P11
@param aEsp	Vetor com os campos utilizados na limpeza
/*/
//-------------------------------------------------------------------
function BIXDelFields( cAlias, cDataDe, cDataAte )
	local aEsp := {}

	do case
		case cAlias == "HK2" //Período
			aAdd( aEsp, "HK2_DATA>='" + cDataDe + "'" )
			aAdd( aEsp, "HK2_DATA<='" + cDataAte + "'" )

		case cAlias == "HJ1" //Unidade de negócio
			aAdd( aEsp, "_FILIAL" )
			aAdd( aEsp, "_ISTCIA" )
			aAdd( aEsp, "_LINPRO" )
			aAdd( aEsp, "_GRPEMP" )
			aAdd( aEsp, "_CDEMPR" )
			aAdd( aEsp, "_UNDNEG" )

		case cAlias == "HJ4" //Empresa
			aAdd( aEsp, "_ISTCIA" )
			aAdd( aEsp, "_LINPRO" )
			aAdd( aEsp, "_GRPEMP" )
			aAdd( aEsp, "_EMPRES" )

		otherwise
			if aScan( BIXGetFato(), {|x| x[1] == cAlias} ) > 0 //Fato
				aAdd( aEsp, "_FILIAL" )
				aAdd( aEsp, "_EMPRES" )
				aAdd( aEsp, "_LINPRO" )
			else //Dimensão
				aAdd( aEsp, "_FILIAL" )
				aAdd( aEsp, "_ISTCIA" )
				aAdd( aEsp, "_LINPRO" )
				aAdd( aEsp, "_GRPEMP" )
				aAdd( aEsp, "_CDEMPR" )
				aAdd( aEsp, "_CDUNEG" )
			endif
	endcase
return aEsp

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDoPkOrigem
Prepara chave primária de acordo com valores de origem
@param aFld 	Mapeamento das chaves primárias no formato {{<campo>,<valor>} [, {<campo2>,<valor2>}, ...]}
		ex: {{"A1_COD", "1000"}, {"A1_LOJA", "01"}}
@param cAlias	Tabela origem do Protheus

@protected
@author		BI TEAM
@version	P11
@since		17/03/2011
@return	cRet 	Campos chave concatenados
/*/
//-------------------------------------------------------------------
function BIXDoPkOrigem( aFld, cAlias )
	local aSx2  := StrTokArr( BIXPrimaryKeySX2(cAlias), "+" )
	local nInd  := 0
	local nPos  := 0
	local cRet  := ""
	local cKeyValue := ""
	local cValorChave := ""

	for nInd := 1 to len( aSx2 )
		if "_FILIAL" $ aSx2[nInd]
			cRet += RTrim(xFilial(cAlias)) + '|'
		else
			If Len(aFld) >= 2
				If nInd == Len(aSx2)
					nPos := aScan( aFld, {|x| x[1] == aSx2[nInd]} )
					cKeyValue += RTrim(aFld[nPos][2])
				Else
					nPos := aScan( aFld, {|x| x[1] == aSx2[nInd]} )
					cKeyValue += RTrim(aFld[nPos][2]) + '|'
				EndIf
			Else
				nPos := aScan( aFld, {|x| x[1] == aSx2[nInd]} )
				cKeyValue += RTrim(aFld[nPos][2])
			EndIf
		endif
	next

	cValorChave := Trim(Replace(cKeyValue, '|', ''))
	If empty(cKeyValue) .OR. trim(cKeyValue) == LK_EMPTY .OR. Empty(cValorChave) .Or. trim(cValorChave) == LK_EMPTY
		cRet := LK_EMPTY
	Else
		If trim(cKeyValue) == LK_FORM_EMPTY .OR. trim(cValorChave) == LK_FORM_EMPTY
			cRet := LK_FORM_EMPTY
		Else
			cRet += cKeyValue
		EndIf
	EndIf
	

	//Tratamento para chave composta com os dois valores indefinidos
	If Len(cValorChave) > 1 .AND. (SubStr(cKeyValue, 1, 1) == LK_EMPTY .OR. SubStr(cKeyValue, 1, 1) == LK_FORM_EMPTY)
		cRet := BIXCompositeKeyUnd(cValorChave)
	EndIf
return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FuncWrapper
Responsável por executar uma função externa aos extratores
@param cFunction	Função a ser executada
@param cLocation	Área do segmento aonde a função está sendo chamada
@param aParms		Vetor com os parâmetros a serem passados para a função a ser chamada

@author  BI TEAM
@version P11
@since   16/03/2011
@return xRet 	Retorno da função chamada
/*/
//-------------------------------------------------------------------
function FuncWrapper(cFunction, cLocation, aParms)
	Local nInd
	Local xRet
	Local bFunExec
	Local cVariables 	:= ""
	Local cValues		:= ""

	default aParms 		:= {}
	default cLocation 	:= ''

	// verifica se existe a função a ser chamada
	If FindFunction(cFunction)
		For nInd := 1 to len(aParms)
			cVariables 	+=  ", var" + cBIStr(nInd)
			cValues 	+= ", aParms[" + cBIStr(nInd) + "]"
		Next
		cVariables 	:= substr(cVariables, 3)
		cValues		:= substr(cValues	, 3)

		bFunExec := "'{|" + cVariables + "| " + cFunction + "(" + cVariables + ")}'"
		bFunExec := &("{ |aParms| EVal(&(" + bFunExec + "), " + cValues + ")}")

		Begin Sequence
			xRet := EVal(bFunExec, aParms) //Executa a função a ser chamada
		End Sequence
	Else
		sysout("FuncWrapper", STR0032 + ": " + cFunction + " - " + cLocation + CRLF, ERROR) //"Função não encontrada"
		__bixerror:setError(nil)

		break
	EndIf

	// verifica se ocorreu erro
	If __bixerror:hasError()
		// cria mensagem de erro
		sysout("FuncWrapper", STR0001 + ": " + cFunction + " - " + cLocation, ERROR) //"Atenção: o processo de extração terminou com ERRO"

		__bixerror:setError(nil) //Evita duplicidade de mensagem

		break
	EndIf
return xRet

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXConvMoeda
Faz a conversão do valor para a moeda utilizada na fato.
@param nValor 		Valor a ser convertido.
@param xMoedp 		Moeda de origem.
@param cMoedd 		Moeda de destino.
@param dData  		Data da taxa da moeda de destino
@param nTxMoeda		Taxa de Conversão para o Mercado Internacional

@author  BI TEAM
@version P11
@since   16/03/2011
@return nVlrConv	Valor convertido
/*/
//-------------------------------------------------------------------
function BIXConvMoeda(nValor, xMoedp, cMoedd, dData, nTxMoeda)
	Local nVlrConv	:= nValor
	Local nMoedp	:= 1
	Local nDecimais	:= 2
	
	Default nTxMoeda := 0

	//Tratamento para a moeda padrao
	if valtype(xMoedp) == "C"
		nMoedp := val(xMoedp)
	elseif valtype(xMoedp) == "N"
		nMoedp := xMoedp
	endif

	if nMoedp < 1
		nMoedp := 1
	endif

	if nMoedp != val(cMoedd)
	  	//-------------------------------------------------------------------
  		// Passado para a função xMoeda a quantidade de decimais+1 para 
  		// evitar problemas na conversão de moedas.
  		//-------------------------------------------------------------------
		nVlrConv := xMoeda(nValor, nMoedp, val(cMoedd), dData, nDecimais+1, nTxMoeda)
		nVlrConv := Round(nVlrConv, nDecimais)
	endif
return nVlrConv

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXKeysSX5()
Retorna array com os campos que usam como base SX5 como chave

@author  CLAUDIO
@version P11
@since   29/06/2011
@return aKeysSX5	Vetor com os campos que usam a SX5 como base.
/*/
//-------------------------------------------------------------------
static function BIXKeysSX5()
	local aKeysSX5 := { "_CATSAL" ,;
						"_CFOP"   ,;
						"_ESPDOC" ,;
						"_ESTCIV" ,;
						"_FAMMAT" ,;
						"_GRAINS" ,;
						"_GRPFOR" ,;
						"_MODALI" ,;
						"_REGIAO" ,;
						"_RELTRB" ,;
						"_VIATRA" ,;
						"_SITEXP" ,;
						"_SITCLB"  }

Return aKeysSX5

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFindSX3
Verifica se o campo está cadastrado no SX3.

@param cCampo, caracter, Nome do campo a ser pesquisado

@protected
@author  Marcia Junko
@version P11
@since   13/02/2014
@return lFind	Retorna .T. se o campo for encontrado no SX3.
/*/
//-------------------------------------------------------------------
function BIXFindSX3(cCampo)
	Local aArea := SX3->(GetArea())
	Local lFind	:= .F.
	
	dbSelectArea("SX3")
	SX3->( dbSetOrder(2) )
	If SX3->( dbSeek(cCampo) )
		lFind := .T.
	EndIf
	RestArea(aArea)
return lFind

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXClearChar
Remove os caracters ASCII fora do range de 32 à 126 apenas caracteres acentuados fora deste
range são mantidos. 

@param cText, caracter, Conteúdo que será limpo. 
@return cClean, caracter, Conteúdo com apenas os caracteres ASCII de 32 à 126 e caracteres acentuados. 
					
@author  Valdiney V GOMES
@version P11
@since   15/07/2014
/*/
//-------------------------------------------------------------------
Static Function BIXClearChar( cText ) 
	Local cClean	:= ""
	Local cChar	:= ""
	Local nChar	:= 0
	Local nAsc		:= 0
	
	Default cText	:= ""
	
	//-------------------------------------------------------------------
	// Percorre todos os caracteres do texto.
	//-------------------------------------------------------------------
	For nChar := 1 To Len( cText ) 
		cChar	:= SubStr( cText, nChar, 1 ) 
		nAsc 	:= Asc( cChar )
		
		//-------------------------------------------------------------------
		// Mantém os caracteres do range ASCII de 32 à 126.
		//-------------------------------------------------------------------
		If ( nAsc >= 32 .And. nAsc <= 126 )
			cClean += cChar
		//-------------------------------------------------------------------
		// Letras aA acentuadas.
		//-------------------------------------------------------------------
		ElseIf( ( nAsc >= 192 .And. nAsc <= 196 ) .Or. ( nAsc >= 224 .And. nAsc <= 228 ) ) 
			cClean += cChar
		//-------------------------------------------------------------------
		// Letras eE acentuadas.
		//-------------------------------------------------------------------
		ElseIf( ( nAsc >= 200 .And. nAsc <= 203 ) .Or. ( nAsc >= 232 .And. nAsc <= 235 ) ) 
			cClean += cChar
		//-------------------------------------------------------------------
		// Letras iI acentuadas.
		//-------------------------------------------------------------------
		ElseIf( ( nAsc >= 204 .And. nAsc <= 207 ) .Or. ( nAsc >= 236 .And. nAsc <= 239 ) ) 
			cClean += cChar
		//-------------------------------------------------------------------
		// Letras oO acentuadas.
		//-------------------------------------------------------------------
		ElseIf( ( nAsc >= 210 .And. nAsc <= 214 ) .Or. ( nAsc >= 242 .And. nAsc <= 246 ) ) 
			cClean += cChar
		//-------------------------------------------------------------------
		// Letras uU acentuadas.
		//-------------------------------------------------------------------
		ElseIf( ( nAsc >= 217 .And. nAsc <= 220 ) .Or. ( nAsc >= 249 .And. nAsc <= 252 ) ) 
			cClean += cChar
		//-------------------------------------------------------------------
		// Letras çÇ acentuadas.
		//-------------------------------------------------------------------
		ElseIf( ( nAsc == 199 ) .Or. ( nAsc == 231 ) ) 
			cClean += cChar
		EndIf 
  	Next nChar
Return cClean

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRecnoFactory
Retorna o próximo RECNO de uma tabela da Fluig Smart Data. 

@param cTable, caracter, Tabela da qual o RECNO será retornado. 
@return cRecno, caracter, Próximo RECNO da tabela. 
					
@author  Valdiney V GOMES
@version P11
@since   09/12/2014
/*/
//-------------------------------------------------------------------
Static Function BIXRecnoFactory( cTable )
	Local cRecno 		:= ""
	Local cTemp		:= ""

	Default cTable	:= ""
        
   	//-------------------------------------------------------------------
	// Lock.
   	//-------------------------------------------------------------------                              
	While ( ! GlbLock() )
		//DO NOTHING
	EndDo 

   	//-------------------------------------------------------------------
	// Recupera o R_E_C_N_O_ armazenado em cache.
   	//-------------------------------------------------------------------
	cRecno := GetGlbValue( cTable )

	//-------------------------------------------------------------------
	// Define o próximo R_E_C_N_O_.
	//-------------------------------------------------------------------
	If ( ! Empty( cRecno ) )
		cRecno := cBIStr( nBIVal( cRecno ) + 1 )	
	Else
		cTemp := GetNextAlias()	
			
		DBUseArea(.T., "TOPCONN", TCGenQry(,,"SELECT MAX(R_E_C_N_O_) R_E_C_N_O_ FROM " + cTable ), cTemp, .T., .F.)

		If ( (cTemp)->( ! EoF() ) )
			cRecno := cBIStr( ( (cTemp)->R_E_C_N_O_ + 1 ) ) 
		EndIf	 		 

		(cTemp)->( DBCloseArea() )	
	EndIf

	//-------------------------------------------------------------------
	// Armazena o R_E_C_N_O_ em cache.
   	//-------------------------------------------------------------------
	PutGlbValue( cTable, cRecno )
	
	//-------------------------------------------------------------------
	// Unlock.
   	//------------------------------------------------------------------- 
	GlbUnlock()
Return cRecno

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSQLNewVersion
Verifica se a versão do SQL é 2000 ou 2005 para adequar a instrução de 
insert.

@return lRet, lógico, Define se está utilizando uma versão atualizada do SQL 
					
@author  Marcia Junko
@version P11
@since   27/07/2015
/*/
//-------------------------------------------------------------------
Static Function BIXSQLNewVersion( )
	Local cQuery 	:= ""
	Local lRet 		:= .T.
	Local cDatabase := TCGetDB()
	Local cRetAlias := GetNextAlias()
	
	If cDatabase $ "MSSQL"
		cQuery := "SELECT @@VERSION VERSION"
	
		dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cRetAlias, .T., .T.)
		
		IF !(cRetAlias)->(Eof())
			If (" 2000" $ (cRetAlias)->VERSION) .Or. (" 2005" $ (cRetAlias)->VERSION)
				lRet := .F.
			EndIf
		EndIf
		(cRetAlias)->(DbCloseArea())
	EndIf
Return lRet 

