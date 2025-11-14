#include 'totvs.ch'

CLASS InventoryVision
	DATA 	aLevels 			//-- Array com os níveis da visão. Ex {Produto,Armazem,Endereço,Lote/Sublote}
	DATA 	aLevelsSing		//-- Array com os níveis da visão. Ex {Produto,Armazem,Endereço,Lote/Sublote}
	DATA	aFields 			//-- Array com os campos para cada nível. 
								//-- Ex Nivel Armazen:{Código Produto,Descrição do Produto, Código armazém, Descrição do Armazem}(códigos utilizado na criação da tabela temporária)
	DATA	aTabels 			//-- Array com as tabelas criadas para aquela visão e inventario. Ex:{V01N02I005708}, onde V01 é visão 1 , N02 Nivel 2 e I005708 é o código do inventário
	DATA 	aRelationDowns  	//-- Array com as relações entre as tabelas de pai para filho. Ex Nivel 2 {N02_PRODUTO+N02_ARMAZEM,N03_PRODUTO+N03_ARMAZEM }
	DATA 	aRelationUps 		//-- Array com as relações entre as tabelas de filho para pai. Ex Nivel 2 {N02_PRODUTO,N01_PRODUTO}
	DATA	aFilter			//-- Array com filtros  
	DATA	aRelQuery
	DATA	aIn4Query
	DATA 	cInventory 		//-- código do inventário selecionado
	DATA	aVisions 			//-- código da visão selecionada
	DATA	cVision 			//-- código da visão selecionada
	DATA	lActive			//-- Indica se objeto está ativo
	DATA	lOpenArea			//-- Indica se objeto está ativo
	DATA 	cRelCampos 		//-- Conteudo do campo selecionado
	
	METHOD New() CONSTRUCTOR
	METHOD Activate() 
	METHOD DeActivate()	
	METHOD SetInventory()
	METHOD GetInventory()
	METHOD SetVision()
	METHOD GetVision()
	METHOD GetVisions()
	METHOD AfterDeleteItens()
	METHOD AfterInsertItens()
	METHOD AfterUpdateItens()
	METHOD GetLevelsSing()
	METHOD GetLevels()
	METHOD GetFields()	
	METHOD GetTable()
	METHOD GetDownRelation()
	METHOD GetUpRelation()
	METHOD GetRelQuery()
	METHOD GetFilterFields()
	METHOD GetFilter()
	METHOD GetWhereSQL()
	METHOD OpenArea()
	
ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc} New
Metodo contrutor da classe 

@author Leonardo Quintania
@since 03/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD New() CLASS InventoryVision
	//-- Inicia as variaveis
	Self:aVisions			:= Array(2) //-- Duas visões disponiveis
	
	Self:aVisions[1] := {"001","Por Produto" }
	Self:aVisions[2] := {"002","Por Armazém" }
	Self:aLevels			:= {}
	Self:aLevelsSing		:= {}
	Self:aTabels			:= {}
	Self:aRelationDowns	:= {}
	Self:aRelationUps		:= {}
	Self:aFilter			:= {}
	Self:aRelQuery		:= {}
	Self:aIn4Query		:= {}
	Self:cRelCampos		:= ""
	Self:cInventory		:= ""
	Self:cVision			:= ""
	Self:lActive			:= .T.
	Self:lOpenArea		:= .T.

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} Activate
Ativa a classe (antes de executar o método é obrigatório atribuir o inventário e a visão)

@author Leonardo Quintania
@since 03/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD Activate() CLASS InventoryVision
Local nX := 0

Do Case
	Case Self:cVision == "001"
			//-- Total de Niveís
		Self:aLevels		:= {"Produtos","Armazéns","Endereços","Lotes/SubLotes","Contagens"}
		Self:aLevelsSing	:= {"Produto","Armazém","Endereço","Lote/SubLote","Contagem"}			//-- Nome das visõoes no singular
		
		Self:lActive		:= .T.
		//-- Relacionamento com o ultimo nivel (Contagem)
		Self:aFilter := Array(Len(Self:aLevels))
		Self:aFilter[1] := {1,{{'IN4_CODPRO','CODPRO' }}										,""}
		Self:aFilter[2] := {2,{{'IN4_LOCAL' 	, 'CODARM' }}									,""}
		Self:aFilter[3] := {3,{{'IN4_LOCALI' , 'ENDERECO' },{'IN4_NUMSER' , 'NSERIE' }}	,""}
		Self:aFilter[4] := {4,{{'IN4_LOTECT ', 'LOTE' } ,{'IN4_NUMLOT ','SUBLOTE' }} 	,""}

		//-- Campos para apresentar
		Self:aFields 		:= 	Array(Len(Self:aLevels))
		Self:aFields[1]:= {}
		aAdd(Self:aFields[1],{"CODPRO"						,"Cód. Produto"		,TamSx3("B1_COD")[1] 	,.T. ,"SB1", {|a,b,c,d| VldDupBrw(a,b,c,d)} })
		aAdd(Self:aFields[1],{"DESCPRO"						,"Descrição"			,TamSx3("B1_DESC")[1]	,.F. ,""   , {|| }})
				
		Self:aFields[2]:= {}
		aAdd(Self:aFields[2],{"CODARM"						,"Cód. Armazém"		,TamSx3("NNR_CODIGO")[1]	,.T. ,"NNR", {|| }})
		aAdd(Self:aFields[2],{"DESCARM"						,"Descrição"			,TamSx3("B1_DESC")[1]	,.F. ,""	, {|| }})
		
		Self:aFields[3]:= {}
		aAdd(Self:aFields[3],{"ENDERECO"					,"Endereço"			,TamSx3("BF_LOCALIZ")[1]	,.T. ,"SBE", {|| }})
		aAdd(Self:aFields[3],{"NSERIE"  					,"Núm. Série"			,TamSx3("BF_NUMSERI")[1]	,.T. ,""	, {|| }})
						
		Self:aFields[4]:= {}
		aAdd(Self:aFields[4],{"LOTE"						,"Lote"				,TamSx3("B8_LOTECTL")[1]	,.T. ,"SB8", {|| }})
		aAdd(Self:aFields[4],{"SUBLOTE"						,"Sub-Lote"			,TamSx3("B8_NUMLOTE")[1]	,.T. ,"SB8", {|| }})
				
		Self:aFields[5]:= {}
		aAdd(Self:aFields[5],{"IN4_CODCON"					,"Cod. Contagem"		,TamSx3("IN4_CODCON")[1]	,.F. ,""	, {|| }})
		aAdd(Self:aFields[5],{"IN4_CODPRO"					,"Cód. Produto"		,TamSx3("B1_COD")[1]		,.F. ,""	, {|| }})
		aAdd(Self:aFields[5],{"IN4_LOCAL"					,"Cód. Armazém"		,TamSx3("NNR_CODIGO")[1]	,.F. ,""	, {|| }})
		aAdd(Self:aFields[5],{"IN4_LOCALI"					,"Endereço"			,TamSx3("BF_LOCALIZ")[1]	,.F. ,""	, {|| }})
		aAdd(Self:aFields[5],{"IN4_NUMSER" 				,"Núm. Série"			,TamSx3("BF_NUMSERI")[1]	,.F. ,""	, {|| }})
		aAdd(Self:aFields[5],{"IN4_LOTECT"					,"Lote"				,TamSx3("B8_LOTECTL")[1]	,.F. ,""	, {|| }})
		aAdd(Self:aFields[5],{"IN4_NUMLOT"					,"Sub-Lote"			,TamSx3("B8_NUMLOTE")[1]	,.F. ,""	, {|| }})
		aAdd(Self:aFields[5],{"IN4_PLANIL"					,"Num. Planilha"		,TamSx3("IN4_PLANIL")[1]	,.F. ,""	, {|| }})
		aAdd(Self:aFields[5],{"IN4_CODDIG"					,"Cod. Digitador"		,TamSx3("IN4_CODDIG")[1]	,.T. ,""	, {|| }})
		aAdd(Self:aFields[5],{"USRRETNAME(IN4_CODDIG)"	,"Digitador"			,20							,.F. ,""	, {|| }})
		aAdd(Self:aFields[5],{"IN4_CODOPE"					,"Cod. Operador"		,TamSx3("IN4_CODOPE")[1]	,.T. ,""	, {|| }})
		aAdd(Self:aFields[5],{"USRRETNAME(IN4_CODOPE)"	,"Operador"			,20							,.F. ,""	, {|| }})
		aAdd(Self:aFields[5],{"IN4_QTDSIS"					,"Qtd Sistema"		,TamSx3("IN4_QTDSIS")[1]	,.T. ,""	, {|| }})
		aAdd(Self:aFields[5],{"IN4_QTDCON"					,"Qtd Contada"		,TamSx3("IN4_QTDCON")[1]	,.T. ,""	, {|| }})
		aAdd(Self:aFields[5],{"IN4_DIVERG"					,"Qtd Divergente"		,TamSx3("IN4_DIVERG")[1]	,.T. ,""	, {|| }})
		
				
		//-- Array com as tabelas criadas para aquela visão e inventario.
		//-- Ex:{V01N02I005708}, onde V01 é visão 1 , N02 Nivel 2 e I005708 é o código do inventário
		Self:aTabels		:= {"V01N01I"+Self:cInventory,"V01N02I"+Self:cInventory,"V01N03I"+Self:cInventory,"V01N04I"+Self:cInventory,"IN4"}
		
		aAdd(Self:aRelationDowns,{{ 'CODPRO' , 'CODPRO'  } }) //-- Produto
		aAdd(Self:aRelationDowns,{{ 'CODPRO' , 'CODPRO'  },{ 'CODARM' , 'CODARM'  } }) //-- Armazens
		aAdd(Self:aRelationDowns,{{ 'CODPRO' , 'CODPRO'  },{ 'CODARM' , 'CODARM'  },{ 'ENDERECO' , 'ENDERECO'  },{ 'NSERIE' , 'NSERIE'  } }) //-- Endereços
		aAdd(Self:aRelationDowns,{{ 'CODPRO' , 'CODPRO'  },{ 'CODARM' , 'CODARM'  },{ 'ENDERECO' , 'ENDERECO'  },{ 'NSERIE' , 'NSERIE'  },{ 'LOTE' , 'LOTE'  },{ 'SUBLOTE' , 'SUBLOTE'  } }) //-- Lote
		aAdd(Self:aRelationDowns,{}) //-- Contagem
	
		aAdd(Self:aRelationUps,{}) //-- Produto
		aAdd(Self:aRelationUps,{{ 'CODPRO' , 'CODPRO'  } }) //-- Armazens
		aAdd(Self:aRelationUps,{{ 'CODPRO' , 'CODPRO'  },{ 'CODARM' , 'CODARM'  } }) //-- Endereços
		aAdd(Self:aRelationUps,{{ 'CODPRO' , 'CODPRO'  },{ 'CODARM' , 'CODARM'  },{ 'ENDERECO' , 'ENDERECO'  },{ 'NSERIE' , 'NSERIE'  } }) //-- Lote
		aAdd(Self:aRelationUps,{{ 'IN4_CODPRO' , 'CODPRO'  },{ 'IN4_LOCAL' , 'CODARM'  },{ 'IN4_LOCALIZ' , 'ENDERECO'  },{ 'IN4_NUMSER' , 'NSERIE'  } ,{ 'IN4_LOTECT ', 'LOTE' } ,{ 'IN4_NUMLOT ', 'SUBLOTE' }}) //-- Contagem
	
	Case Self:cVision == "002"
			//-- Total de Niveís
		Self:aLevels		:= {"Armazéns","Endereços","Produtos","Lotes/SubLotes","Contagens"}	//-- Nome das visõoes no plural
		Self:aLevelsSing	:= {"Armazém","Endereço","Produto","Lote/SubLote","Contagem"}			//-- Nome das visõoes no singular
		
		Self:lActive		:= .T.
		//-- Relacionamento com o ultimo nivel (Contagem)
		Self:aFilter := Array(Len(Self:aLevels))
		Self:aFilter[1] := {1,{{'IN4_LOCAL'	, 'CODARM' }}									,""}
		Self:aFilter[2] := {2,{{'IN4_LOCALI' 	, 'ENDERECO' },{'IN4_NUMSER' , 'NSERIE' }}	,""}
		Self:aFilter[3] := {3,{{'IN4_CODPRO'	,'CODPRO' }}										,""}		
		Self:aFilter[4] := {4,{{'IN4_LOTECT ', 'LOTE' } ,{'IN4_NUMLOT ','SUBLOTE' }} 	,""}

		//-- Campos para apresentar
		Self:aFields 		:= 	Array(Len(Self:aLevels))
		
		Self:aFields[1]:= {}
		aAdd(Self:aFields[1],{"CODARM"						,"Cód. Armazém"		,TamSx3("NNR_CODIGO")[1]	,.T. ,"NNR", {|| }})
		aAdd(Self:aFields[1],{"DESCARM"						,"Descrição"			,TamSx3("B1_DESC")[1]	,.F. ,""	, {|| }})
		
		Self:aFields[2]:= {}
		aAdd(Self:aFields[2],{"ENDERECO"					,"Endereço"			,TamSx3("BF_LOCALIZ")[1]	,.T. ,"SBE", {|| }})
		aAdd(Self:aFields[2],{"NSERIE"  					,"Núm. Série"			,TamSx3("BF_NUMSERI")[1]	,.T. ,""	, {|| }})
		
		Self:aFields[3]:= {}
		aAdd(Self:aFields[3],{"CODPRO"						,"Cód. Produto"		,TamSx3("B1_COD")[1] 	,.T. ,"SB1", {|a,b,c,d| VldDupBrw(a,b,c,d)} })
		aAdd(Self:aFields[3],{"DESCPRO"						,"Descrição"			,TamSx3("B1_DESC")[1]	,.F. ,""   , {|| }})
									
		Self:aFields[4]:= {}
		aAdd(Self:aFields[4],{"LOTE"						,"Lote"				,TamSx3("B8_LOTECTL")[1]	,.T. ,"SB8", {|| }})
		aAdd(Self:aFields[4],{"SUBLOTE"						,"Sub-Lote"			,TamSx3("B8_NUMLOTE")[1]	,.T. ,"SB8", {|| }})
				
		Self:aFields[5]:= {}
		aAdd(Self:aFields[5],{"IN4_CODCON"					,"Cod. Contagem"		,TamSx3("IN4_CODCON")[1]	,.F. ,""	, {|| }})
		aAdd(Self:aFields[5],{"IN4_CODPRO"					,"Cód. Produto"		,TamSx3("B1_COD")[1]		,.F. ,""	, {|| }})
		aAdd(Self:aFields[5],{"IN4_LOCAL"					,"Cód. Armazém"		,TamSx3("NNR_CODIGO")[1]	,.F. ,""	, {|| }})
		aAdd(Self:aFields[5],{"IN4_LOCALI"					,"Endereço"			,TamSx3("BF_LOCALIZ")[1]	,.F. ,""	, {|| }})
		aAdd(Self:aFields[5],{"IN4_NUMSER" 				,"Núm. Série"			,TamSx3("BF_NUMSERI")[1]	,.F. ,""	, {|| }})
		aAdd(Self:aFields[5],{"IN4_LOTECT"					,"Lote"				,TamSx3("B8_LOTECTL")[1]	,.F. ,""	, {|| }})
		aAdd(Self:aFields[5],{"IN4_NUMLOT"					,"Sub-Lote"			,TamSx3("B8_NUMLOTE")[1]	,.F. ,""	, {|| }})
		aAdd(Self:aFields[5],{"IN4_PLANIL"					,"Num. Planilha"		,TamSx3("IN4_PLANIL")[1]	,.F. ,""	, {|| }})
		aAdd(Self:aFields[5],{"IN4_CODDIG"					,"Cod. Digitador"		,TamSx3("IN4_CODDIG")[1]	,.T. ,""	, {|| }})
		aAdd(Self:aFields[5],{"USRRETNAME(IN4_CODDIG)"	,"Digitador"			,20							,.F. ,""	, {|| }})
		aAdd(Self:aFields[5],{"IN4_CODOPE"					,"Cod. Operador"		,TamSx3("IN4_CODOPE")[1]	,.T. ,""	, {|| }})
		aAdd(Self:aFields[5],{"USRRETNAME(IN4_CODOPE)"	,"Operador"			,20							,.F. ,""	, {|| }})
		aAdd(Self:aFields[5],{"IN4_QTDSIS"					,"Qtd Sistema"		,TamSx3("IN4_QTDSIS")[1]	,.T. ,""	, {|| }})
		aAdd(Self:aFields[5],{"IN4_QTDCON"					,"Qtd Contada"		,TamSx3("IN4_QTDCON")[1]	,.T. ,""	, {|| }})
		aAdd(Self:aFields[5],{"IN4_DIVERG"					,"Qtd Divergente"		,TamSx3("IN4_DIVERG")[1]	,.T. ,""	, {|| }})

		//-- Array com as tabelas criadas para aquela visão e inventario.
		//-- Ex:{V01N02I005708}, onde V01 é visão 1 , N02 Nivel 2 e I005708 é o código do inventário
		Self:aTabels		:= {"V02N01I"+Self:cInventory,"V02N02I"+Self:cInventory,"V02N03I"+Self:cInventory,"V02N04I"+Self:cInventory,"IN4"}
		
		aAdd(Self:aRelationDowns,{{ 'CODARM' , 'CODARM'  } }) //-- Armazens
		aAdd(Self:aRelationDowns,{{ 'CODARM' , 'CODARM'  },{ 'ENDERECO' , 'ENDERECO'  },{ 'NSERIE' , 'NSERIE'  } }) //-- Endereços
		aAdd(Self:aRelationDowns,{{ 'CODARM' , 'CODARM'  },{ 'ENDERECO' , 'ENDERECO'  },{ 'NSERIE' , 'NSERIE'  },{ 'CODPRO' , 'CODPRO'  } }) //-- Produto
		aAdd(Self:aRelationDowns,{{ 'CODARM' , 'CODARM'  },{ 'ENDERECO' , 'ENDERECO'  },{ 'NSERIE' , 'NSERIE'  },{ 'CODPRO' , 'CODPRO'  },{ 'LOTE' , 'LOTE'  },{ 'SUBLOTE' , 'SUBLOTE'  } }) //-- Lote
		aAdd(Self:aRelationDowns,{}) //-- Contagem
	
		aAdd(Self:aRelationUps,{}) //-- Armazens
		aAdd(Self:aRelationUps,{{ 'CODARM' , 'CODARM'  } }) //-- Endereços
		aAdd(Self:aRelationUps,{{ 'CODARM' , 'CODARM'  },{ 'ENDERECO' , 'ENDERECO'  },{ 'NSERIE' , 'NSERIE'  }}) //-- Produto
		aAdd(Self:aRelationUps,{{ 'CODARM' , 'CODARM'  },{ 'ENDERECO' , 'ENDERECO'  },{ 'NSERIE' , 'NSERIE'  },{ 'CODPRO' , 'CODPRO'  }}) //-- Lote
		aAdd(Self:aRelationUps,{{ 'IN4_LOCAL','CODARM' },{ 'IN4_LOCALIZ' , 'ENDERECO'  },{ 'IN4_NUMSER' , 'NSERIE'  } ,{ 'IN4_CODPRO' , 'CODPRO'  },{ 'IN4_LOTECT ', 'LOTE' } ,{ 'IN4_NUMLOT ', 'SUBLOTE' }}) //-- Contagem
	
EndCase


aAdd(Self:aRelQuery,{'CODPRO'	,'IN2_CODPRO'	}) //-- 
aAdd(Self:aRelQuery,{'CODARM'	,'IN2_LOCAL'	}) //-- 
aAdd(Self:aRelQuery,{'LOTE'		,'IN2_LOTECT'	}) //-- 
aAdd(Self:aRelQuery,{'SUBLOTE'	,'IN2_NUMLOT'}) //-- 
aAdd(Self:aRelQuery,{'ENDERECO'	,'IN2_LOCALI'	}) //-- 
aAdd(Self:aRelQuery,{'NSERIE'	,'IN2_NUMSER'	}) //-- 


aAdd(Self:aIN4Query,{'CODPRO'	,'IN4_CODPRO'	}) //-- 
aAdd(Self:aIN4Query,{'CODARM'	,'IN4_LOCAL'	}) //-- 
aAdd(Self:aIN4Query,{'LOTE	'	,'IN4_LOTECT'	}) //-- 
aAdd(Self:aIN4Query,{'SUBLOTE'	,'IN4_NUMLOT'}) //-- 
aAdd(Self:aIN4Query,{'ENDERECO'	,'IN4_LOCALI'	}) //-- 
aAdd(Self:aIN4Query,{'NSERIE'	,'IN4_NUMSER'	}) //--

If Self:lOpenArea
	For nX:= 1 To Len(Self:aTabels)-1
		dbUseArea(.T., "TOPCONN", Self:aTabels[nX] , Self:aTabels[nX], .T., .F.)
		dbSetIndex(Self:aTabels[nX]+"1")
	Next nX
EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} DeActivate
Metodo para desativar a classe (Limpa todos os atributos da classe)

@author Leonardo Quintania
@since 03/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD DeActivate() CLASS InventoryVision
Local nX := 0
	
	If Self:lOpenArea
	For nX:= 1 To Len(Self:aTabels)-1
		(Self:aTabels[nX] )->(dbCloseArea())
	Next nX
	EndIf
	
	Asize( Self:aLevels, 0)
	aLevels := Nil
	
	Asize( Self:aFields, 0)
	aFields := Nil
	
	Asize( Self:aTabels, 0)
	aTabels := Nil
	
	Asize( Self:aRelationDowns, 0)
	aRelationDowns := Nil
	
	Asize( Self:aLevelsSing, 0)
	aLevelsSing := Nil
		
	
	Asize( Self:aRelationUps, 0)
	aRelationUps := Nil
	
	Self:cInventory		:= NIL
	Self:cVision			:= NIL
	Self:lActive			:= NIL

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} SetInventory
Metodo para atualizar o valor da variavel cInventory

@author Leonardo Quintania
@since 03/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD SetInventory(cValue) CLASS InventoryVision
//-- Insere Valor da Variavel
	Self:cInventory := cValue
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GetInventory
Metodo para recuperar o valor da variavel cInventory

@author Leonardo Quintania
@since 03/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD GetInventory() CLASS InventoryVision
//-- Devolve Valor da Variavel
Return Self:cInventory

//-------------------------------------------------------------------
/*/{Protheus.doc} SetVision 
Metodo para atualizar o valor da variavel cVision

@author Leonardo Quintania
@since 03/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD SetVision(cValue) CLASS InventoryVision
//-- Insere Valor da Variavel
	Self:cVision := cValue
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GetVision
Metodo para recuperar o valor da variavel cVision

@author Leonardo Quintania
@since 03/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD GetVision() CLASS InventoryVision
//-- Devolve Valor da Variavel
Return Self:cVision

//-------------------------------------------------------------------
/*/{Protheus.doc} AfterDeleteItens
Gatilho executado após a exclusão de um registro na gestão analítica, deleta o registro do level indicado e seus filhos.

@author Leonardo Quintania
@since 03/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD AfterDeleteItens(nLevel,xValue)  CLASS InventoryVision


Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} AfterInsertItens
Gatilho executado após a inclusão de um registro na gestão analítica, incluir o registro do level indicado e 
questionará o usuário se deseja carregar todos os níveis seguintes automaticamente(mesmo método setando o próximo nivel).
Obs: Deverá ser criado métodos separados para inclusão de registro por visão.

@author Leonardo Quintania
@since 03/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD AfterInsertItens(nLevel,xValue,lClass) CLASS InventoryVision


Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} AfterUpdateItens
Gatilho executado ao identificar uma divergência ou falta de contagem, também 
executado na correção dos problemas.Deve ser executado para todos os registros das 
tabelas temporárias que se enquadrarem nos valores do parametro.
@author Leonardo Quintania
@since 03/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD AfterUpdateItens(aValue,cStatus) CLASS InventoryVision


Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} GetLevels
Metodo para recuperar o valor do array com os níveis da visão

@author Leonardo Quintania
@since 03/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD GetLevels() CLASS InventoryVision
//-- Devolve Valor da Variavel
Return Self:aLevels

//-------------------------------------------------------------------
/*/{Protheus.doc} GetFields(nLevel) 
Metodo para recuperar o array com os campos do nivel selecionado

@author Leonardo Quintania
@since 03/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD GetFields(nLevel)  CLASS InventoryVision
//-- Devolve Valor da Variavel
Return Self:aFields[nLevel]

//-------------------------------------------------------------------
/*/{Protheus.doc} GetTable(nLevel) 
Metodo para recuperar a tabela do nivel selecionado.

@author Leonardo Quintania
@since 03/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD GetTable(nLevel)  CLASS InventoryVision
//-- Devolve Valor da Variavel
Return Self:aTabels[nLevel]

//-------------------------------------------------------------------
/*/{Protheus.doc} GetRelationDown(nLevel) 
Metodo para recuperar o array do relacionamento do nível selecionado para filho/Neto/etc

@author Leonardo Quintania
@since 03/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD GetDownRelation(nLevel) CLASS InventoryVision
//-- Devolve Valor da Variavel
Return Self:aRelationDowns[nLevel]

//-------------------------------------------------------------------
/*/{Protheus.doc} GetRelationUp() 
Metodo para recuperar o array do relacionamento do nível selecionado para Pai/Avô/etc

@author Leonardo Quintania
@since 03/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD GetUpRelation(nLevel)  CLASS InventoryVision
//-- Devolve Valor da Variavel
Return Self:aRelationUps[nLevel]

//-------------------------------------------------------------------
/*/{Protheus.doc} GetRelQuery() 
Metodo para recuperar o array de relacionamento

@author Leonardo Quintania
@since 03/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD GetRelQuery()  CLASS InventoryVision
//-- Devolve Valor da Variavel
Return Self:aRelQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} GetFilterFields() 
Metodo para recuperar o array de filtro do nivel selecionado aFilter

@author Leonardo Quintania
@since 03/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD GetFilterFields(nLevel)  CLASS InventoryVision
//-- Devolve Valor da Variavel
Return Self:aFilter[nLevel,2]

//-------------------------------------------------------------------
/*/{Protheus.doc} GetFilter() 
Metodo para recuperar o string de filtro do nivel selecionado aFilter

@author Leonardo Quintania
@since 03/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD GetFilter(nLevel)  CLASS InventoryVision
Local cFiltro	:= ""
Local nX 		:= 1
Local nY 		:= 1
  
//-- Alimenta expressão ADVPL
For nX:=1 To nLevel
	For nY:=1 To Len(Self:aFilter[nX,2])
		cFiltro += " .And. "
		cFiltro += AllTrim( Self:aFilter[nX,2,nY,1] ) + " == '" + AllTrim( (Self:aTabels[nX])-> &( Self:aFilter[nX,2,nY,2] ) ) +"' "
	Next nY
Next nX

Self:aFilter[nLevel,3]:= cFiltro

//-- Devolve Valor da Variavel
Return Self:aFilter[nLevel,3]


//-------------------------------------------------------------------
/*/{Protheus.doc} GetWhereSQL() 

@author TOTVS
@since 07/03/2016
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD GetWhereSQL(cCampo,cTable)  CLASS InventoryVision

Local	nPosic	:= 0 

Do Case
	Case cTable == 'IN2'
		nPosic := AScan( Self:aRelQuery, { |x| Alltrim(x[2]) == Alltrim(cCampo) } )
		Self:cRelCampos := Self:aRelQuery[nPosic][2]
	Case cTable == 'IN4'
		nPosic := AScan( Self:aIn4Query, { |x| Alltrim(x[2]) == Alltrim(cCampo) } )
		Self:cRelCampos := Self:aIn4Query[nPosic][1]
	Otherwise
		nPosic := AScan( Self:aIn4Query, { |x| Alltrim(x[1]) == Alltrim(cCampo) } )
		Self:cRelCampos := Self:aIn4Query[nPosic][2]
EndCase


//-- Devolve Valor da Variavel
Return Self:cRelCampos


//-------------------------------------------------------------------
/*/{Protheus.doc} aLevelsSing
Metodo para recuperar o valor do array com os níveis da visão no singular

@author Leonardo Quintania
@since 03/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD GetLevelsSing() CLASS InventoryVision
//-- Devolve Valor da Variavel
Return Self:aLevelsSing

//-------------------------------------------------------------------
/*/{Protheus.doc} GetVisions
Metodo para recuperar o valor da variavel aVisions

@author Leonardo Quintania
@since 03/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD GetVisions() CLASS InventoryVision
//-- Devolve Valor da Variavel
Return Self:aVisions

//-------------------------------------------------------------------
/*/{Protheus.doc} OpenArea 
Metodo para Verificar se deve abriras areas

@author Bruno Schmidt
@since 03/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD OpenArea(lValue) CLASS InventoryVision
//-- Insere Valor da Variavel
	Self:lOpenArea := lValue
Return