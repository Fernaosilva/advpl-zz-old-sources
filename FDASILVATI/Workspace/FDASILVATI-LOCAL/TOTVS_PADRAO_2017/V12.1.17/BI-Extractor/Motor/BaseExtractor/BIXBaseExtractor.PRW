#INCLUDE "BIXDEFS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "DBINFO.CH"
#INCLUDE "BIXBASEEXTRACTOR.CH"

Static __lShared

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProcess
Responsável por executar todo o procedimento da extração de dados para 
o projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P12
@since   21/07/2010
/*/
//-------------------------------------------------------------------
Class BIXProcess
	Data lDebug
	Data lStdStruct // Atributo responsável por verificar se a estrutura da entidade é padrão.
	Data cTabStage
	Data dDataExtract

	Method New() CONSTRUCTOR
	Method BIXProcess() CONSTRUCTOR
	Method BIXExtractor()
	Method BIXAdvPL()
	Method BIXNoSX() 
	Method BIXNoSXTable()
	Method BIXGroupBy( )
	Method BIXSetStruct( )
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Construtor padrão. Não deve ser implementado. 

@author  Valdiney V GOMES
@since   05/03/2014
/*/
//-------------------------------------------------------------------  
Method New() class BIXProcess
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProcess
Responsável por executar todo o procedimento da extração de dados
para o projeto Extrator TOTVS B.I.
@param aParam		Parâmetros necessário à execução deste extrator
	aParam[1] -> data inícial para a pesquisa
	aParam[2] -> data final para a pesquisa
@param aOrigAlias	Array com mapeamento de campos com tabelas do Protheus
@param cDestAlias	Area de dados no Stage
@param aNoSXUnq		Vetor para tratamento dos campos que compõem a chave única
					da entidade, quando a tabela está cadastrada no dicionário
					e é necessário adicionar mais campos à chave única.
@param lWithoutConcept	Define se a dimensão/fato é sem conceito no Protheus
@param lFormula		Define se o registro FORMULA deve ser criado na dimensão
@param lSnapShot	Define se a entidade não utiliza a dimensão Período
@param lExcDate		Define se a fato será considera como exceção no tratamento
					da data de extração, ou seja, se será considerado o último 
					dia do mês em que a extração é executada.

@author  BI TEAM
@version P12
@since   23/06/2010
/*/
//-------------------------------------------------------------------
Method BIXProcess( aParam, aOrigAlias, cTable, aNoSXUnq, lWithoutConcept, lFormula, lSnapShot, lExcDate ) class BIXProcess
  	Local bError    	:= Nil

	Private lFamCom		:= LoadFamCom() //Define a utilização da chave de negócio consolidada para a Família Comercial
  	Private lUnItem		:= LoadUnItem() //Define a utilização da chave de negócio consolidada para a Unid. Medida Item
  	Private lCMoeda		:= LoadCMoeda() //Define a utilização da chave de negócio consolidada para a Moeda
	
	Public __BIXError 	:= BIXException():BIXException() 
	
  	Default aOrigAlias 	:= {} 
  	Default aNoSXUnq	:= {}
  	Default lWithoutConcept := .F.
  	Default lFormula	:= .F.
  	Default lSnapShot	:= .F.
  	Default lExcDate	:= .F.

	//-------------------------------------------------------------------
	// Inicializa os atributos da classe. 
	//------------------------------------------------------------------- 
	::lStdStruct	:= .T.
	::cTabStage 	:= cTable
	::dDataExtract	:= BIXStartRunning()   
	bError			:= ErrorBlock( { |e| __bixerror:setError(e)})   

	//-------------------------------------------------------------------
	// Define o status como RUNNING na HJK. 
	//------------------------------------------------------------------- 	
	BIXSaveParam( PARM_STATUS, PARM_STATUS_RUNNING, cTable )

	//-------------------------------------------------------------------
	// Inicia o processo de extração. 
	//------------------------------------------------------------------- 
	BEGIN SEQUENCE
		::BIXExtractor( aParam, aOrigAlias, cTable, aNoSXUnq, lWithoutConcept, lFormula, lSnapShot, lExcDate  )
	END SEQUENCE
        
	//-------------------------------------------------------------------
	// Define o status como ERROR ou OK na HJK. 
	//------------------------------------------------------------------- 
	If ( __BIXError:hasError() )
		BIXSaveParam(PARM_STATUS, PARM_STATUS_ERROR, cTable)
		BIXSysOut('BIXPROCESS', STR0001 + " - " + cTable, ERROR, __BIXError:getErrorMsg()) //"Atenção: o processo de extração terminou com ERRO"
	Else  	
		BIXSaveParam(PARM_STATUS, PARM_STATUS_OK, cTable)
	EndIf

   	ErrorBlock( bError )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXExtractor
Responsável por executar o procedimento da extração de dados do TOTVS BA
@param aParam		Parâmetros necessário à execução deste extrator
	aParam[1] -> data inícial para a pesquisa
	aParam[2] -> data final para a pesquisa
@param aOrigAlias	Array com mapeamento de campos com tabelas do Protheus
@param cDestAlias	Area de dados no Stage
@param aNoSXUnq		Vetor para tratamento dos campos que compõem a chave única
					da entidade, quando a tabela está cadastrada no dicionário
					e é necessário adicionar mais campos à chave única.
@param lWithoutConcept	Define se a dimensão/fato é sem conceito no Protheus
@param lFormula		Define se o registro FORMULA deve ser criado na dimensão
@param lSnapShot	Define se a entidade não utiliza a dimensão Período
@param lExcDate		Define se a fato será considera como exceção no tratamento
					da data de extração, ou seja, se será considerado o último 
					dia do mês em que a extração é executada.

@protected
@author  BI TEAM
@version P11
@since   23/06/2010
/*/
//-------------------------------------------------------------------
Method BIXExtractor( aParam, aOrigAlias, cDestAlias, aNoSXUnq, lWithoutConcept, lFormula, lSnapShot, lExcDate ) class BIXProcess
	Local aPKOrig 			:= {} 
	Local aFields			:= {}
	Local aFldsKeys 		:= {} 
	Local aIndexes			:= {}
	Local aPeriod			:= {}
   	Local aExcFields 		:= {} 
	Local aTables			:= {}
	Local aNoSXStruct		:= {}
	Local aUnifier			:= {} 
	Local nInd				:= 0
	Local nX 				:= 0  		
	Local cOrigPrimaryKey	:= ""
	Local cDestPrimaryKey	:= ""
	Local cAlias			:= ""
	Local cTablename		:= ""
	Local cEmpty			:= ""
	Local cInsert			:= ""
	Local lBIUsrTab 		:= Existblock("BIUSRTAB")

	Private nStartLoad		:= 0
	Private lLogLoad 		:= .F.
	
  	Default aOrigAlias 		:= {} 
  	Default aNoSXUnq		:= {}
  	Default lWithoutConcept	:= .F.
  	Default lFormula	:= .F.
  	Default lSnapShot	:= .F.
  	Default lExcDate	:= .F.

   	//-------------------------------------------------------------------
	// Loga o início da extração. 
	//------------------------------------------------------------------- 
	BIXSysOut("BIXExtractor", STR0003 + " - " + cDestAlias + " " + STR0004 + ": " + cEmpAnt + " " + STR0005 + ": " + cFilAnt) //"Inicio do processo de extração"###"Empresa"###"Filial"
	  
   	//-------------------------------------------------------------------
	// Recupera o parâmetro de compartilhamento entre empresas. 
	//-------------------------------------------------------------------
	If ( __lShared == Nil )
		__lShared := BIXParInfo( "BIX_CMPEMP", "L", .F. )
	EndIf	  
	  
   	//-------------------------------------------------------------------
	// Recupera os parâmetros do agendamento e define os alias. 
	//-------------------------------------------------------------------  
	aParam 		:= BIXVerParam(aParam)   
	cTablename 	:= cDestAlias
	cAlias 		:= CriaTrab( , .F.)
           
	If ! ( Self:BIXNoSX() ) 
		//-------------------------------------------------------------------
		// Recupera a PK da tabela. 
		//------------------------------------------------------------------- 
		If ( Len( aNoSXUnq ) == 0 )		
			cDestPrimaryKey := BIXBEX2Unico( cDestAlias ) 
		Else
			cDestPrimaryKey := cBIConcatWSep( "+", aNoSXUnq )  
		EndIf 

	   	//-------------------------------------------------------------------
		// Recupera os campos e índices da tabela.  
		//------------------------------------------------------------------- 	
	 	aFields 			:= BIXBEFields( cDestAlias )  	
	 	aIndexes 			:= BIXBEIndex( cDestAlias ) 
	Else  
		aNoSXStruct 		:= Self:BIXNoSXTable() 

	   	//-------------------------------------------------------------------
		// Recupera a FK, PK campos e índices da tabela. 
		//-------------------------------------------------------------------   
		aOrigAlias			:= BIXBESxFK( aNoSXStruct[1] )  		
		cDestPrimaryKey 	:= cBIConcatWSep( "+", BIXBESxUnq( aNoSXStruct[1] ) )  
	 	aFields 			:= BIXBENSXField( aNoSXStruct[1], cDestAlias, ::lStdStruct )   	
	 	aIndexes 			:= BIXBENSXIndex( aNoSXStruct[2] )	 
    EndIf 

	//-------------------------------------------------------------------
	// Verifica a integridade da estrutura da tabela. 
	//-------------------------------------------------------------------     
	If ! ( Self:BIXNoSX() )
		If ( Empty( cDestPrimaryKey ) )
	 		BIXSysOut( "BIXEXTRACTOR", cDestAlias + STR0006, ERROR ) //" chave única não encontrada!"
	 	EndIf  
 	EndIf
	
	If ( ValType( aFields ) == Nil .Or. Len( aFields ) == 0 )
 		BIXSysOut( "BIXEXTRACTOR", cDestAlias + STR0007, ERROR ) //" estrutura de campos não encontrada!"
 		Return
 	EndIf 

 	If ( ValType( aIndexes ) == Nil .Or. Len( aIndexes ) == 0 )
 		BIXSysOut( "BIXEXTRACTOR", cDestAlias + STR0008, ERROR ) //" estrutura de índices não encontrada!"
 		Return
 	EndIf

	//-------------------------------------------------------------------
	// Relacionamento entre a chave desta tabela com outras tabelas do Microsiga Protheus. 
	//------------------------------------------------------------------- 
	If len(aOrigAlias) > 0
		For nInd := 1 to len(aOrigAlias)
            cOrigPrimaryKey := BIXBEX2Unico( aOrigAlias[nInd, 2] )

			aAdd(aPKOrig, {aOrigAlias[nInd, 1], aBIToken(cOrigPrimaryKey, "+"), aOrigAlias[nInd, 2]} )
			
			For nX := 1 to len(aPKOrig[len(aPKOrig)][2])
				If Ascan(aFldsKeys, {|x| x[1] == aPKOrig[len(aPKOrig)][2][nX]}) == 0
					aAdd(aFldsKeys, {aPKOrig[len(aPKOrig)][2][nX], "C", GetSx3Cache(allTrim(aPKOrig[len(aPKOrig)][2][nX]), "X3_TAMANHO"), 0})
				EndIf
			Next
		Next
	EndIf

	aExcFields := BIXBEExcField()

	//-------------------------------------------------------------------
	// Adiciona campos que possuem mapeamento com tabelas do protheus na lista de exclusão. 
	//------------------------------------------------------------------- 
	aEval(aOrigAlias, {|x| aAdd( aExcFields, cTablename + x[1] )} )

	//-------------------------------------------------------------------
	// Monta estrutura do cursor temporário . 
	//------------------------------------------------------------------- 
	for nInd := 1 to len(aFields)
		if !(aFields[nInd][1] $ "_FILIAL")
			if aScan( aExcFields, {|x| x == aFields[nInd][1]} ) == 0
				aAdd( aFldsKeys, aClone( aFields[nInd] ) )
			Endif
		Endif
	Next
	
	//-------------------------------------------------------------------
	// Abre alias temporário. 
	//------------------------------------------------------------------- 
	FWOpenTemp(cAlias, aFldsKeys, cAlias)

	//-------------------------------------------------------------------
	// Recupera o período de extração.
	//-------------------------------------------------------------------
	aPeriod := BIXPrfGPeriod( cDestAlias, aParam )
	
	//-------------------------------------------------------------------
	// Define o período da extração na HJJ. 
	//-------------------------------------------------------------------
	BIXSavePeriodo( cDestAlias, aPeriod, lSnapShot)
	
	//-------------------------------------------------------------------
	// Executa o método específico para cada extrator.
	//-------------------------------------------------------------------
	BEGIN SEQUENCE 
		::BIXAdvPL( cAlias, aPeriod[1], aPeriod[2], aFldsKeys ) 
	END SEQUENCE

	If !( __BIXError:hasError() )
		//-------------------------------------------------------------------  
		// Este ponto de entrada visa realizar a  abertura de todas as tabelas, não utilizadas pela extração padrão, 
		// necessárias para customização das informações, uma vez que, durante a execução do ponto de entrada de customização 
		// de informações, a conexão com o banco de dados do ERP Microsiga Protheus não estará mais disponível para abertura de 
		// tabelas. Esta abertura de tabelas esta limitada a 50 tabelas.
		//-------------------------------------------------------------------  
		If ( lBIUsrTab )
			aTables := Execblock("BIUSRTAB", .F., .F., {cTableName} ) 

			If ValType(aTables) == "A" .And. Len(aTables) <= 50
				For nX := 1 To Len(aTables)
					dbSelectArea(aTables[nX])
				Next
			EndIf
		EndIf
		
		//-------------------------------------------------------------------
		// Loga a quantidade de registros extraídos. 
		//------------------------------------------------------------------- 
		BIXLogAdd( EVENT_RUNNING, cTablename,,,, (cAlias)->( RecCount() ) ) 

		//-------------------------------------------------------------------
		// Recupera o atributo consolidador.  
		//------------------------------------------------------------------- 
		aUnifier := BIXGetUnifier( cTablename )

		//-------------------------------------------------------------------
		// Conecta na Fluig Smart Data. 
		//-------------------------------------------------------------------
		If ( BIXBELinkFSD() > 0 )	

			//-------------------------------------------------------------------
			// Cria a tabela, limpa e insere os dados extraídos na Stage. 
			//-------------------------------------------------------------------
			BEGIN SEQUENCE                
				BIXBECheck( cTablename, aFields, aIndexes )
				BIXBEClean( cTablename, cDestAlias, aFields, aParam[1], aParam[2], aPKOrig, cDestPrimaryKey )
				BIXBEInsert( self, cAlias, cTablename, aPKOrig, cDestPrimaryKey, aFields, aFldsKeys, lWithoutConcept, aUnifier, @cEmpty, @cInsert  )
			END SEQUENCE 
		
			//-------------------------------------------------------------------
			// Desconecta da Fluig Smart Data. 
			//-------------------------------------------------------------------		
			BIXBEUnlinkFSD()
		EndIf
	EndIf

	//-------------------------------------------------------------------
	// Loga o compartilhamento de tabelas.  
	//------------------------------------------------------------------- 
	BIXLogAdd( EVENT_DEBUG, cTablename,,,,, Upper( STR0044 ) + ": " + Upper( If( __lShared, STR0048, STR0049 ) ) ) //"Tabela Compartilhadas"###"Sim"###"Não"

	//-------------------------------------------------------------------
	// Loga o consolidador de dados.  
	//------------------------------------------------------------------- 
	If ! Empty( aUnifier )
		BIXLogAdd( EVENT_DEBUG, cTablename,,,,, Upper( STR0050 ) + ": " + cBIConcatWSep( Upper( STR0051 + ": " ), aUnifier ) ) //"Consolidador"###" Chave"
	EndIf 

	//-------------------------------------------------------------------
	// Loga a instrução SQL de inclusão do registro indefinido.  
	//------------------------------------------------------------------- 
	If ! ( Empty( cEmpty ) )
		BIXLogAdd( EVENT_DEBUG, cTablename,,,,, Upper( STR0045 ) + ": " + cEmpty ) //"Indefinido"
	EndIf 
	
	//-------------------------------------------------------------------
	// Loga a instrução SQL de inclusão de registros.  
	//------------------------------------------------------------------- 
	If ! ( Empty( cInsert ) )
		BIXLogAdd( EVENT_DEBUG, cTablename,,,,, Upper( STR0046 ) + ": " + cInsert ) //"Registros"
	Else
		BIXLogAdd( EVENT_DEBUG, cTablename,,,,, Upper( STR0047 ) ) //"Nenhum registro foi inserido"
	EndIf 

	//-------------------------------------------------------------------
	// Fecha os alias utilizados. 
	//-------------------------------------------------------------------
	FWCloseTemp( cAlias ) 

	If ( Select(cDestAlias) > 0 )
		(cDestAlias)->(dbCloseArea())
	EndIF

	//-------------------------------------------------------------------
	// Verifica ocorrência de erro no processamento. 
	//-------------------------------------------------------------------
	If ( __BIXError:hasError() )
		break
	EndIf

	//-------------------------------------------------------------------
	// Loga o fim do processamento. 
	//-------------------------------------------------------------------
	BIXSysOut("BIXExtractor", STR0010 + CRLF ) //"Fim do processo de extração"
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus
@param cAlias	Alias usado para abrir o cursor
@param cDataDe	Data de pesquisa no Protheus
@param cDataAte	Data de pesquisa no Protheus
@param aStruct	Estrutura da tabela corrente do extrator

@protected
@author  BI TEAM
@version P12
@since   22/07/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXProcess
  	BIXSysOut("BIXAdvPL", STR0019 + ": BIXAdvPL", WARNING) //"Método padrão e sem processamento"
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX  
Identifica que a criação das tabelas do Fluig Smart Data não será
feita através do dicionário de dados do Protheus. Deve ser sobrescrita
nas classes em que as tabelas serão criada automaticamente. 

@Return lRet, boolean, Indica se a classe usa dicionário para criar tabela. 

@author  Valdiney V GOMES
@since   26/02/2014
/*/
//-------------------------------------------------------------------  
Method BIXNoSX() class BIXProcess
Return .F.                         

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Retorna os campos da tabela de uma determinada entidade. Deve ser usada
apenas em classe em que o método BIXNoSX seja definido como .T.    

@Return aRet, array, Lista com os campos da tabela. 

@author  Valdiney V GOMES
@since   26/02/2014
/*/
//-------------------------------------------------------------------  
Method BIXNoSXTable() class BIXProcess
Return {}

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGroupBy
Identifica os campos que serão utilizados para consolidação de dados.  
           
@Return aGroup, array, Array no formato { [ENTITY], { <CAMPO_STAGE>, [CAMPO_PROTHEUS] } }  

@author  Valdiney V GOMES
@version P12 
@since   04/03/2016
/*/
//-------------------------------------------------------------------  
Method BIXGroupBy() class BIXProcess
Return {}

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSetStruct
Setter responsável por informar se a estrutura da entidade é padrão.

@param lStandard, boolean, .T. indica que a estrutura é padrão, .F. indica que a estrutura não é padrão (Só criara o campo Filial + Campos livres).

@Return Nil  

@author  Helio Leal
@version P12 
@since   24/11/2016
/*/
//-------------------------------------------------------------------  
Method BIXSetStruct( lStandard ) class BIXProcess
	::lStdStruct := lStandard
Return Nil