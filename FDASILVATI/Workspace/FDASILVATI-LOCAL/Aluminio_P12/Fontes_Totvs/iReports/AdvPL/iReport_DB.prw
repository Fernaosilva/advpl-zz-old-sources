#include "Protheus.ch"
#include "TbiConn.ch"  
#include "BIDefs.ch"
        
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} lIR_GetVersion     
@param 		Objeto que sera retornado ao Web Service com a versão no formato:  

			Versão_do_Protheus.AnoMesDia.Versão_do_Ireport  

@author    	Valdiney V GOMES                
@version   	P11
@since      18/06/2012
/*/
//-------------------------------------------------------------------------------------
Function lIR_GetVersion( )
Return "11.20141203.5.6.0"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} lIR_GetTables
Retorna as tabelas do sistema.

@param 		Objeto que sera retornado ao Web Service.
@param 		Grupo de Empresas.
@param		Empresa, Unidade de Negócio e Filial
@author    	Alexandre Alves da Silva
@version   	P11
@since      07/12/2006
/*/
//-------------------------------------------------------------------------------------
function lIR_GetTables(oReturn, cGrupoEmpresa, cFil )
	local oTable   			:=	 nil

	Default cGrupoEmpresa 	:= ""
	Default cFil 			:= ""

	if( lIR_OpenSXs( cGrupoEmpresa, cFil, 'lIR_GetTables' ) )
		SX2->(dbGotop())
		while ! SX2->(eof())
			oTable := WsClassNew("SysTablesStru")
			oTable:Tabela	 	:= Alltrim(SX2->X2_ARQUIVO)
			oTable:Mode 		:= ""    

			#IFDEF SPANISH
				oTable:Description	:=	Alltrim(SX2->X2_NOMESPA)
			#ELSE
				#IFDEF ENGLISH
					oTable:Description	:= Alltrim(SX2->X2_NOMEENG)	
				#ELSE
					oTable:Description	:=	Alltrim(SX2->X2_NOME)		
				#ENDIF
			#ENDIF      

			aAdd(oReturn, oTable)
			SX2->(dbskip())
		end
	endif
return .t.

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} lIR_GetFields
Retorna os campos de uma tabela.

@param 		Objeto que sera retornado ao Web Service.
@param 		Alias da tabela.
@param 		Grupo de Empresas.
@param		Empresa, Unidade de Negócio e Filial
@author    	Alexandre Alves da Silva
@version   	P11
@since      07/12/2006
/*/
//-------------------------------------------------------------------------------------
function lIR_GetFields(oReturn, cTabAlias, cGrupoEmpresa, cFil)
	local oField 			:=	nil

	Default cTabAlias 		:= ""
	Default cGrupoEmpresa 	:= ""
	Default cFil 			:= ""

	if( lIR_OpenSXs(cGrupoEmpresa, cFil, 'lIR_GetFields') )
		SX3->(dbSetOrder(1))
		if	SX3->(dBSeek(cTabAlias))
			while ! SX3->(eof()) .and. alltrim(SX3->X3_ARQUIVO)  == cTabAlias

				oField := WsClassNew("SysFieldsStru")
				oField:Name	    	:= SX3->X3_CAMPO
				oField:Description  := alltrim(X3Titulo())
				oField:Type			:= SX3->X3_TIPO

				aadd(oReturn, oField)
				SX3->(dbskip())
			end
		endif
	endif
return .t.

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} lIR_TableRel
Retorna as relacoes entre tabelas.

@param 		Objeto que sera retornado ao Web Service.
@param 		Lista com as tabelas para montar o relacionamento.
@param 		Grupo de Empresas.
@param		Empresa, Unidade de Negócio e Filial
@author    	Alexandre Alves da Silva
@version   	P11
@since      07/12/2006
/*/
//-------------------------------------------------------------------------------------
function lIR_TableRel(oReturn, cTabList, cGrupoEmpresa, cFil)
	local oRelation 		:=	nil
	local oConnection		:=	nil
	local nTabela			:=	0
	local nField			:=	0
	local aTables			:=  aBIToken(cTabList,"|")
	local aFieldDom			:=	{}
	local aFieldCDom		:=	{}

	Default cTabList		:= ""
	Default cGrupoEmpresa 	:= ""
	Default cFil 			:= ""

	if( lIR_OpenSXs( cGrupoEmpresa, cFil, 'lIR_TableRel' ) )
		SX9->(dbSetOrder(1))
		for nTabela := 1 to len(aTables)
			oRelation := WsClassNew("lstRelations")
			oRelation:Name := aTables[nTabela]
			oRelation:listConnection := {}
			if	SX9->(dBSeek(aTables[nTabela]))
				while ! SX9->(eof()) .and. alltrim(SX9->X9_DOM)  == aTables[nTabela]
					aFieldDom		:=	aBIToken(SX9->X9_EXPDOM,"+")
					aFieldCDom		:=	aBIToken(SX9->X9_EXPCDOM,"+")
					if(len(aFieldDom) > 0 .and. len(aFieldDom) ==len(aFieldCDom) )
						for nField := 1 to len(aFieldDom)
							//Verifica se a tabela de contra dominio existe na tabela de requisicoes
							if ascan(aTables,SX9->X9_CDOM) > 0 .and. !(alltrim(SX9->X9_CDOM) == alltrim(aTables[nTabela]))
								oConnection := WsClassNew("lstConnection")
								oConnection:TableCDom	:= 	SX9->X9_CDOM		//Tabela de Contra Dominio
								oConnection:FieldDom	:=	aFieldDom[nField]	//Campo de Dominio
								oConnection:FieldCDom	:= 	aFieldCDom[nField]	//Campo de Contra Dominio
								aadd(oRelation:listConnection, oConnection)
							endif
						next nField
					endif
					SX9->(dbskip())
				end
			endif
			if len(oRelation:LISTCONNECTION) > 0
				aadd(oReturn, oRelation)
			endif
		next n
	endif
return .t.

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} lIR_SX2TabName
Retorna o nome das tabelas.

@param 		Objeto que sera retornado ao Web Service.
@param 		Grupo de Empresas.
@param		Empresa, Unidade de Negócio e Filial
@param 		Lista com as tabela para obtencao do nome das tabelas.
@author    	Alexandre Alves da Silva
@version   	P11
@since      07/12/2006
/*/
//-------------------------------------------------------------------------------------
function lIR_SX2TabName(oReturn, cGrupoEmpresa, cFil, cListaAlias)
	local aAlias			:=	aBIToken( Upper( cListaAlias ),"|",.F.)
	local nItem				:=	0
	local oTable			:=	nil

	Default cGrupoEmpresa 	:= ""
	Default cFil 			:= ""
	Default cListaAlias		:= ""

	if( lIR_OpenSXs( cGrupoEmpresa, cFil, 'lIR_SX2TabName' ) )
		for nItem := 1 to len(aAlias)
			if	SX2->(dBSeek(aAlias[nItem]))
				oTable := WsClassNew("SysTablesStru")
				oTable:Tabela	 	:= Alltrim( SX2->X2_ARQUIVO )  
				
				#IFDEF SPANISH
					oTable:Description	:=	Alltrim(SX2->X2_NOMESPA)
				#ELSE
					#IFDEF ENGLISH
						oTable:Description	:= Alltrim(SX2->X2_NOMEENG)	
					#ELSE
						oTable:Description	:=	Alltrim(SX2->X2_NOME)		
					#ENDIF
				#ENDIF  
									
				oTable:Mode 		:= Alltrim( SX2->X2_MODO )
				oTable:ModeUn 		:= Alltrim( Iif( SX2->( FieldPos( "X2_MODOUN" ) ) > 0 , SX2->X2_MODOUN  , "C") )
				oTable:ModeEmp 		:= Alltrim( Iif( SX2->( FieldPos( "X2_MODOEMP" ) ) > 0, SX2->X2_MODOEMP , "C") )

				aadd(oReturn, oTable)
			endif
		next nItem
	endif
return .t.

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} lIR_GetPerguntas
Retorna o conteúdo de perguntas relacionada com o relatório.

@param 		Objeto que sera retornado ao Web Service.
@param 		Grupo de Empresas.
@param		Empresa, Unidade de Negócio e Filial
@param 		Nome do relatório.
@author    	Alexandre Alves da Silva
@version   	P11
@since      07/12/2006
/*/
//-------------------------------------------------------------------------------------
function lIR_GetPerguntas( oReturn, cGrupoEmpresa, cFil, cNome )
	Local cResposta			:=	""
	Local oPergunta			:=	Nil
	Local aPergunta			:= {}
	Local nPergunta			:= 1

	Default cGrupoEmpresa	:= ""
	Default cFil          	:= ""
	Default cNome         	:= ""

	aPergunta := aIR_GetQuestions( AllTrim( cNome ), cGrupoEmpresa, cFil )

	For nPergunta := 1 To Len( aPergunta )
		cResposta 				:= cBIStr( aPergunta[nPergunta][2] )
		oPergunta 				:= WsClassNew("lstParameters")
		oPergunta:ParName		:= aPergunta[nPergunta][1]		//Nome do parametro.
		oPergunta:ParOrder		:= aPergunta[nPergunta][3]		//Ordem do parametro.
		oPergunta:ParValue		:= cResposta					//Valor do parametro.

		aAdd(oReturn, oPergunta)
	Next nPergunta
return .T.

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} lIR_OpenSXs
Prepara o ambiente para uso de acordo com o Grupo de Empresas e Filial do relatório.

@param 		Grupo de Empresas.
@param		Empresa, Unidade de Negócio e Filial
@author    	Alexandre Alves da Silva
@version   	P11
@since      07/12/2006
/*/
//-------------------------------------------------------------------------------------
function lIR_OpenSXs( cGrupoEmpresa, cFil, cFuncao )
	Default cGrupoEmpresa	:= ""
	Default cFil          	:= ""
	Default cFuncao 		:= 'lIR_OpenSXs'

	WFPrepEnv( cGrupoEmpresa, cFil, cFuncao )
return .T.
 
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} lIR_PutQuestions
/*/
//-------------------------------------------------------------------------------------
function lIR_PutQuestions( cNome, cGrupoEmpresa, aPerguntas )
	Local oPerguntas 	:= oIR_GetSX1Table( cGrupoEmpresa )
	Local aValores		:= {} 
	Local nPergunta		:= 1
	                         
	Default aPerguntas  	:= {}
	Default cGrupoEmpresa  	:= ""	
	Default aPerguntas  	:= {}		
	
	// ---------------------------------------------
   	// Grava as 'Default Questions'.
	// ---------------------------------------------
	oPerguntas:lOpen(.T., .T.)
	
	For nPergunta := 1 To Len( aPerguntas ) 
		aAdd(aValores, {"IIR_NOME"	, cNome}) 
		aAdd(aValores, {"IIR_ORDEM"	, aPerguntas[nPergunta][3]}) 
		aAdd(aValores, {"IIR_PERG"	, aPerguntas[nPergunta][1]}) 
		aAdd(aValores, {"IIR_RESP"	, aPerguntas[nPergunta][2]}) 		
	
		If ( oPerguntas:lSeek( 1, { cNome, aPerguntas[nPergunta][3] } ) )   
			oPerguntas:lUpdate( aValores )
		Else    
		  	oPerguntas:lAppend( aValores ) 	  
		EndIf                               
	Next nPerguntas
	
	oPerguntas:Free()                                                                                    
return .T.

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} aIR_GetQuestions
/*/
//-------------------------------------------------------------------------------------
function aIR_GetQuestions( cNome, cGrupoEmpresa, cFil )
	Local oPerguntas 	:= oIR_GetSX1Table( cGrupoEmpresa )
	Local aValores		:= {} 
	Local cPergunta		:= ""
	Local cResposta		:= ""
	Local cOrdem		:= ""  
	Local nPergunta		:= 1 
	Local nValores		:= 1
	
	Default cNome  			:= ""
	Default cGrupoEmpresa  	:= ""	
     
 	// ---------------------------------------------
   	// Recupera as 'Default Questions'.
	// ---------------------------------------------  
	oPerguntas:lOpen(.F., .T.)

	If ( oPerguntas:lSoftSeek( 1, { cNome } ) )   
		While( ! oPerguntas:lEof() .And. AllTrim( oPerguntas:xValue("IIR_NOME") ) == cNome )     
			cPergunta 	:= AllTrim( oPerguntas:xValue("IIR_PERG") )
		 	cResposta	:= AllTrim( oPerguntas:xValue("IIR_RESP") )		
		   	cOrdem		:= AllTrim( oPerguntas:xValue("IIR_ORDEM") )
		
			aAdd( aValores , { cPergunta, cResposta, cOrdem } )
			oPerguntas:_Next()
		End
	EndIf     
	
	oPerguntas:Free() 
    
	// ---------------------------------------------
   	// Recupera as 'Entry Point Questions'.
	// --------------------------------------------- 
   	If ( ExistBlock( "IREPORTX1" ) )
		aPergunta 	:= ExecBlock( "IREPORTX1", .F., .F., { cNome, cGrupoEmpresa, cFil } )
  		cOrdem		:= ""  
            
		For nPergunta := 1 To Len( aPergunta ) 
			nValores 	:= Len(aValores)
	    	cPergunta 	:= AllTrim( cBIStr( aPergunta[nPergunta][1] ) )	
	  		cResposta 	:= AllTrim( cBIStr( aPergunta[nPergunta][2] ) )  
            cOrdem		:= Iif ( Empty( cOrdem ), "100", Soma1( aValores[nValores][3] ) )

	   		aAdd( aValores , { Upper( cPergunta ), cResposta, cOrdem } ) 
   		Next nPergunta
	EndIf 	
return aValores    
               
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} oIR_GetSX1Table
/*/
//-------------------------------------------------------------------------------------
function oIR_GetSX1Table( cGrupoEmpresa )
	Local oPerguntas 	:= Nil
	Local cTableName 	:= "IIR" + cGrupoEmpresa + "0" 
	Local cAliasName 	:= "IIR" 

	// ---------------------------------------------
   	// Definição da tabela.
	// --------------------------------------------- 
	oPerguntas := TBITable():New() 
	oPerguntas:NewTable( cTableName + GetDbExtension() , cAliasName ) 
	oPerguntas:lLocal(.T.)

	// ---------------------------------------------
   	// Definição dos campos.
	// --------------------------------------------- 
	oPerguntas:addField(TBIField():New("IIR_NOME"	, "C",	10))	
	oPerguntas:addField(TBIField():New("IIR_ORDEM"	, "C",	2))
	oPerguntas:addField(TBIField():New("IIR_PERG"	, "C",	30))
	oPerguntas:addField(TBIField():New("IIR_RESP"	, "C",	255))
   
	// ---------------------------------------------
   	// Definição dos Índices.
	// --------------------------------------------- 
	oPerguntas:addIndex(TBIIndex():New( cTableName, {"IIR_NOME", "IIR_ORDEM"}, .T.) )  

	// ---------------------------------------------
   	// Cria/Atualiza a tabela.
	// --------------------------------------------- 	
	oPerguntas:ChkStruct(.F., .T.)     
return oPerguntas 