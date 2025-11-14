#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TECA930.CH"

#DEFINE _TFLFILIAL	1
#DEFINE _TFLCODIGO 	2
#DEFINE _TFLLOCAL 	3
#DEFINE _TFLDESC 		4
#DEFINE _TFLUSO 		5
#DEFINE _TFLDISP 		6
#DEFINE _TFLMOB 		7
#DEFINE _TFLTOTAL		8
#DEFINE _TFLDTINI		9
#DEFINE _TFLDTFIM		10
#DEFINE _TFLCODPAI	11
#DEFINE _TFLPREV 		11

#DEFINE _TFIFILIAL 	1
#DEFINE _TFICODIGO 	2
#DEFINE _TFIPRODUT 	3
#DEFINE _TFICODPAI 	4
#DEFINE _TFIUSO 		5
#DEFINE _TFIDISP 		6
#DEFINE _TFIMOB 		7
#DEFINE _TFITOTAL 	8
#DEFINE _TFIPERINI 	9
#DEFINE _TFIPERFIM	10
#DEFINE _TFIPREV 		10

#DEFINE _TEVFILIAL 	1
#DEFINE _TEVCODLOC 	2
#DEFINE _TEVITEM 		3
#DEFINE _TEVMODCOB 	4
#DEFINE _TEVTOTAL 	5
#DEFINE _TEVCODTFL 	6
#DEFINE _TEVCODTFI 	7
#DEFINE _TEVQTDE 		8
#DEFINE _TEVQTDEAPU	9
#DEFINE _TEVVLRUNI 	10
#DEFINE _TEVPREV	 	10

STATIC lMedExt

//------------------------------------------------------------------------------
/*/{Protheus.doc} TECA930

Apuração / Medição de atendimentos do contrato

@sample 	TECA930() 

@param		Nenhum
	
@return	ExpL	Verdadeiro / Falso

@since		01/11/2013
@author	Serviços       
@version	P11.9   
/*/
//------------------------------------------------------------------------------
Function TECA930()

Local oMBrowse

oMBrowse:= FWmBrowse():New() 
oMBrowse:SetAlias("TFV")
oMBrowse:SetDescription(STR0001)   // "Apuração / Medição de Atendimentos"
	
oMBrowse:Activate()
	
Return


//------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Define o menu funcional. 

@sample 	MenuDef() 

@param		Nenhum
	
@return	ExpA Opções da Rotina.

@since		01/11/2013
@author	Serviços         
@version	P11.9   
/*/
//------------------------------------------------------------------------------
Static Function MenuDef()    

Local aRotina := {}

ADD OPTION aRotina TITLE STR0076 ACTION "At930GerMed" OPERATION 3 ACCESS 0 	// "Medir/Apurar Contrato"
ADD OPTION aRotina TITLE STR0077 ACTION "At930GerMed" OPERATION 3 ACCESS 0 	// "Medir/Apurar Fora do Contrato"
ADD OPTION aRotina TITLE STR0003 ACTION "At930GerMed" OPERATION 5 ACCESS 0 	// "Estornar"
	
Return(aRotina)


//------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definição do Model

@sample 	ModelDef() 

@param		Nenhum
	
@return	ExpO Objeto FwFormModel 

@since		01/11/2013
@author	Serviços       
@version	P11.9   
/*/
//------------------------------------------------------------------------------
Static Function ModelDef()

Local oModel
Local oStruTFV := FWFormStruct( 1, "TFV" )
Local oStruTFW := FWFormStruct( 1, "TFW" )
Local oStruTFX := FWFormStruct( 1, "TFX" )
Local oStruTFY := FWFormStruct( 1, "TFY" )
Local oStruTFL := FWFormStruct( 1, "TFL" )
Local oStruTFI := FWFormStruct( 1, "TFI", {|cCampo| AllTrim(cCampo)$ "TFI_FILIAL#TFI_PRODUT#TFI_COD#TFI_CODPAI"} )
Local oStruTFZ := FWFormStruct( 1, "TFZ" )
Local oStruZZP := FWFormModelStruct():New()
Local oStruTCV := FWFormStruct( 1, "TCV" )
Local aAux  	 :=	{}
Local bCommit  := {|oModel| At930Commit(oModel) }

oStruZZP:AddTable("ZZP",{},STR0006)

aAux := FwStruTrigger("TFZ_QTDAPU","TFZ_QTDAPU","At930GatQdt()",.F.,Nil,Nil,Nil) 					//Gatilho do material de consumo, preenche produto, descrição do produto e saldo
oStruTFZ:AddTrigger(aAux[1],aAux[2],aAux[3],aAux[4])

aAux := FwStruTrigger( "TFW_VLRMED", "TFW_VLRMED", "At930TrgRH( 'TFWDETAIL', 'TFW_VLRMED', 'ZZPDETAIL', 'ZZP_VLRTOT', 1 )", .F. )
oStruTFW:AddTrigger( aAux[1], aAux[2], aAux[3], aAux[4])

aAux := FwStruTrigger( "TFW_VLREXT", "TFW_VLREXT", "At930TrgRH( 'TFWDETAIL', 'TFW_VLREXT', 'ZZPDETAIL', 'ZZP_VLREXT', 1 )", .F. )
oStruTFW:AddTrigger( aAux[1], aAux[2], aAux[3], aAux[4])

aAux := FwStruTrigger( "TFX_VLRMED", "TFX_VLRMED", "At930TrgGer( 'TFXDETAIL', 'TFX_VLRMED', 'ZZPDETAIL', 'ZZP_VLRTOT', 2 )", .F. )
oStruTFX:AddTrigger( aAux[1], aAux[2], aAux[3], aAux[4])

aAux := FwStruTrigger( "TFY_VLRMED", "TFY_VLRMED", "At930TrgGer( 'TFYDETAIL', 'TFY_VLRMED', 'ZZPDETAIL', 'ZZP_VLRTOT', 3 )", .F. )
oStruTFY:AddTrigger( aAux[1], aAux[2], aAux[3], aAux[4])

oStruTFX:AddField(	STR0004	 	,;  	// [01] C Titulo do campo # Local
					  	STR0004	 	,;   	// [02] C ToolTip do campo # Local
     					"TFX_LOCAL"	,;    	// [03] C identificador (ID) do Field
         				"C" 			,;    	// [04] C Tipo do campo
            			8 				,;    	// [05] N Tamanho do campo
              			0 				,;    	// [06] N Decimal do campo
                		Nil 			,;    	// [07] B Code-block de validação do campo
                 		Nil				,;     // [08] B Code-block de validação When do campo
                  		Nil 			,;    	// [09] A Lista de valores permitido do campo
                   		Nil 			,;  	// [10] L Indica se o campo tem preenchimento obrigatório
                    	{ || At930IniEst(2,"TFX_LOCAL") },;   	// [11] B Code-block de inicializacao do campo
                    	Nil 			,;  	// [12] L Indica se trata de um campo chave
                    	Nil 			,;     // [13] L Indica se o campo pode receber valor em uma operação de update.
                    	.T. )             	// [14] L Indica se o campo é virtual
                    	
oStruTFX:AddField(	STR0005 	,;  	// [01] C Titulo do campo # Descrição
					  	STR0005 	,;   	// [02] C ToolTip do campo # Descrição
     					"TFX_DESCRI"	,;    	// [03] C identificador (ID) do Field
         				"C" 			,;    	// [04] C Tipo do campo
            			50 				,;    	// [05] N Tamanho do campo
              			0 				,;    	// [06] N Decimal do campo
                		Nil 			,;    	// [07] B Code-block de validação do campo
                 		Nil				,;     // [08] B Code-block de validação When do campo
                  		Nil 			,;    	// [09] A Lista de valores permitido do campo
                   		Nil 			,;  	// [10] L Indica se o campo tem preenchimento obrigatório
                    	{ || At930IniEst(2,"TFX_DESCRI") },;   	// [11] B Code-block de inicializacao do campo
                    	Nil 			,;  	// [12] L Indica se trata de um campo chave
                    	Nil 			,;     // [13] L Indica se o campo pode receber valor em uma operação de update.
                    	.T. )             	// [14] L Indica se o campo é virtual
                    	
oStruTFY:AddField(	STR0004	 	,;  	// [01] C Titulo do campo # Local
					  	STR0004	 	,;   	// [02] C ToolTip do campo # Local
     					"TFY_LOCAL"	,;    	// [03] C identificador (ID) do Field
         				"C" 			,;    	// [04] C Tipo do campo
            			8 				,;    	// [05] N Tamanho do campo
              			0 				,;    	// [06] N Decimal do campo
                		Nil 			,;    	// [07] B Code-block de validação do campo
                 		Nil				,;     // [08] B Code-block de validação When do campo
                  		Nil 			,;    	// [09] A Lista de valores permitido do campo
                   		Nil 			,;  	// [10] L Indica se o campo tem preenchimento obrigatório
                    	{ || At930IniEst(3,"TFY_LOCAL") },;   	// [11] B Code-block de inicializacao do campo
                    	Nil 			,;  	// [12] L Indica se trata de um campo chave
                    	Nil 			,;     // [13] L Indica se o campo pode receber valor em uma operação de update.
                    	.T. )             	// [14] L Indica se o campo é virtual
                    	
oStruTFY:AddField(	STR0005 	,;  	// [01] C Titulo do campo # Descrição
					  	STR0005 	,;   	// [02] C ToolTip do campo # Descrição
     					"TFY_DESCRI"	,;    	// [03] C identificador (ID) do Field
         				"C" 			,;    	// [04] C Tipo do campo
            			50 				,;    	// [05] N Tamanho do campo
              			0 				,;    	// [06] N Decimal do campo
                		Nil 			,;    	// [07] B Code-block de validação do campo
                 		Nil				,;     // [08] B Code-block de validação When do campo
                  		Nil 			,;    	// [09] A Lista de valores permitido do campo
                   		Nil 			,;  	// [10] L Indica se o campo tem preenchimento obrigatório
                    	{ || At930IniEst(3,"TFY_DESCRI") },;   	// [11] B Code-block de inicializacao do campo
                    	Nil 			,;  	// [12] L Indica se trata de um campo chave
                    	Nil 			,;     // [13] L Indica se o campo pode receber valor em uma operação de update.
                    	.T. )             	// [14] L Indica se o campo é virtual                    	

oStruTFZ:AddField(	STR0004	 	,;  	// [01] C Titulo do campo # Local
					  	STR0004	 	,;   	// [02] C ToolTip do campo # Local
     					"TFZ_LOCAL"	,;    	// [03] C identificador (ID) do Field
         				"C" 			,;    	// [04] C Tipo do campo
            			8 				,;    	// [05] N Tamanho do campo
              			0 				,;    	// [06] N Decimal do campo
                		Nil 			,;    	// [07] B Code-block de validação do campo
                 		Nil				,;     // [08] B Code-block de validação When do campo
                  		Nil 			,;    	// [09] A Lista de valores permitido do campo
                   		Nil 			,;  	// [10] L Indica se o campo tem preenchimento obrigatório
                    	{ || At930IniEst(4,"TFZ_LOCAL") },;   	// [11] B Code-block de inicializacao do campo
                    	Nil 			,;  	// [12] L Indica se trata de um campo chave
                    	Nil 			,;     // [13] L Indica se o campo pode receber valor em uma operação de update.
                    	.T. )            	// [14] L Indica se o campo é virtual
                    	
oStruTFZ:AddField(	STR0005 	,;  	// [01] C Titulo do campo # Descrição
					  	STR0005 	,;   	// [02] C ToolTip do campo # Descrição
     					"TFZ_DESCRI"	,;    	// [03] C identificador (ID) do Field
         				"C" 			,;    	// [04] C Tipo do campo
            			50 				,;    	// [05] N Tamanho do campo
              			0 				,;    	// [06] N Decimal do campo
                		Nil 			,;    	// [07] B Code-block de validação do campo
                 		Nil				,;     // [08] B Code-block de validação When do campo
                  		Nil 			,;    	// [09] A Lista de valores permitido do campo
                   		Nil 			,;  	// [10] L Indica se o campo tem preenchimento obrigatório
                    	{ || At930IniEst(4,"TFZ_DESCRI") },;   	// [11] B Code-block de inicializacao do campo
                    	Nil 			,;  	// [12] L Indica se trata de um campo chave
                    	Nil 			,;     // [13] L Indica se o campo pode receber valor em uma operação de update.
                    	.T. )             	// [14] L Indica se o campo é virtual                    	
                   	
oStruTFW:AddField(	STR0004	 	,;  	// [01] C Titulo do campo # Local
					  	STR0004	 	,;   	// [02] C ToolTip do campo # Local
     					"TFW_LOCAL"	,;    	// [03] C identificador (ID) do Field
         				"C" 			,;    	// [04] C Tipo do campo
            			8 				,;    	// [05] N Tamanho do campo
              			0 				,;    	// [06] N Decimal do campo
                		Nil 			,;    	// [07] B Code-block de validação do campo
                 		Nil				,;     // [08] B Code-block de validação When do campo
                  		Nil 			,;    	// [09] A Lista de valores permitido do campo
                   		Nil 			,;  	// [10] L Indica se o campo tem preenchimento obrigatório
                    	{ || At930IniEst(1,"TFW_LOCAL") },;   	// [11] B Code-block de inicializacao do campo
                    	Nil 			,;  	// [12] L Indica se trata de um campo chave
                    	Nil 			,;     // [13] L Indica se o campo pode receber valor em uma operação de update.
                    	.T. )             	// [14] L Indica se o campo é virtual
                    	
oStruTFW:AddField(	STR0005 	,;  	// [01] C Titulo do campo # Descrição
					  	STR0005 	,;   	// [02] C ToolTip do campo # Descrição
     					"TFW_DESCRI"	,;    	// [03] C identificador (ID) do Field
         				"C" 			,;    	// [04] C Tipo do campo
            			50 				,;    	// [05] N Tamanho do campo
              			0 				,;    	// [06] N Decimal do campo
                		Nil 			,;    	// [07] B Code-block de validação do campo
                 		Nil				,;     // [08] B Code-block de validação When do campo
                  		Nil 			,;    	// [09] A Lista de valores permitido do campo
                   		Nil 			,;  	// [10] L Indica se o campo tem preenchimento obrigatório
                    	{ || At930IniEst(1,"TFW_DESCRI") },;   	// [11] B Code-block de inicializacao do campo
                    	Nil 			,;  	// [12] L Indica se trata de um campo chave
                    	Nil 			,;     // [13] L Indica se o campo pode receber valor em uma operação de update.
                    	.T. )             	// [14] L Indica se o campo é virtual
                    	
oStruTFW:AddField(	STR0063	 	,;  	// [01] C Titulo do campo # Total apurado
					  	STR0063	 	,;   	// [02] C ToolTip do campo # Total apurado
     					"TFW_TOTHOR"	,;    	// [03] C identificador (ID) do Field
         				"N" 			,;    	// [04] C Tipo do campo
            			16 				,;    	// [05] N Tamanho do campo
              			2 				,;    	// [06] N Decimal do campo
                		Nil 			,;    	// [07] B Code-block de validação do campo
                 		Nil				,;     // [08] B Code-block de validação When do campo
                  		Nil 			,;    	// [09] A Lista de valores permitido do campo
                   		Nil 			,;  	// [10] L Indica se o campo tem preenchimento obrigatório
                    	{ || At930IniEst(1,"TFW_TOTHOR") },;   	// [11] B Code-block de inicializacao do campo
                    	Nil 			,;  	// [12] L Indica se trata de um campo chave
                    	Nil 			,;     // [13] L Indica se o campo pode receber valor em uma operação de update.
                    	.T. )             	// [14] L Indica se o campo é virtual
                    	
oStruTFW:AddField(	STR0055	,;  	// [01] C Titulo do campo # Total
					  	STR0055 	 ,;   	// [02] C ToolTip do campo # Total
     					"TFW_VLRTOT",;    	// [03] C identificador (ID) do Field
         				"N" 			,;    	// [04] C Tipo do campo
            			16 				,;    	// [05] N Tamanho do campo
              			2 				,;    	// [06] N Decimal do campo
                		Nil 			,;    	// [07] B Code-block de validação do campo
                 		Nil				,;     // [08] B Code-block de validação When do campo
                  		Nil 			,;    	// [09] A Lista de valores permitido do campo
                   		Nil 			,;  	// [10] L Indica se o campo tem preenchimento obrigatório
                    	{ || At930IniEst(1,"TFW_VLRTOT") },;   	// [11] B Code-block de inicializacao do campo
                    	Nil 			,;  	// [12] L Indica se trata de um campo chave
                    	Nil 			,;     // [13] L Indica se o campo pode receber valor em uma operação de update.
                    	.T. )             	// [14] L Indica se o campo é virtual
                    	
oStruTFW:AddField(	STR0038 	,;  	// [01] C Titulo do campo # Produto
					  	STR0038 	 ,;   	// [02] C ToolTip do campo # Produto
     					"TFW_PRODUT",;    	// [03] C identificador (ID) do Field
         				"C" 			,;    	// [04] C Tipo do campo
            			TamSX3("B1_COD")[1] 				,;    	// [05] N Tamanho do campo
              			0 				,;    	// [06] N Decimal do campo
                		Nil 			,;    	// [07] B Code-block de validação do campo
                 		Nil				,;     // [08] B Code-block de validação When do campo
                  		Nil 			,;    	// [09] A Lista de valores permitido do campo
                   		Nil 			,;  	// [10] L Indica se o campo tem preenchimento obrigatório
                    	{ || At930IniEst(1,"TFW_PRODUT") },;   	// [11] B Code-block de inicializacao do campo
                    	Nil 			,;  	// [12] L Indica se trata de um campo chave
                    	Nil 			,;     // [13] L Indica se o campo pode receber valor em uma operação de update.
                    	.T. )             	// [14] L Indica se o campo é virtual
                    	
oStruTFW:AddField(	STR0064 	,;  	// [01] C Titulo do campo # Desc. Produto
					  	STR0064	 ,;   	// [02] C ToolTip do campo # Desc. Produto
     					"TFW_DSCPRO",;    	// [03] C identificador (ID) do Field
         				"C" 			,;    	// [04] C Tipo do campo
            			TamSX3("B1_DESC")[1] 				,;    	// [05] N Tamanho do campo
              			0 				,;    	// [06] N Decimal do campo
                		Nil 			,;    	// [07] B Code-block de validação do campo
                 		Nil				,;     // [08] B Code-block de validação When do campo
                  		Nil 			,;    	// [09] A Lista de valores permitido do campo
                   		Nil 			,;  	// [10] L Indica se o campo tem preenchimento obrigatório
                    	{ || At930IniEst(1,"TFW_DSCPRO") }	,;   	// [11] B Code-block de inicializacao do campo
                    	Nil 			,;  	// [12] L Indica se trata de um campo chave
                    	Nil 			,;     // [13] L Indica se o campo pode receber valor em uma operação de update.
                    	.T. )             	// [14] L Indica se o campo é virtual                    	

oStruTFX:AddField(	STR0038 	,;  	// [01] C Titulo do campo # Produto
					  	STR0038 	 ,;   	// [02] C ToolTip do campo # Produto
     					"TFX_PRODUT",;    	// [03] C identificador (ID) do Field
         				"C" 			,;    	// [04] C Tipo do campo
            			TamSX3("B1_COD")[1] 				,;    	// [05] N Tamanho do campo
              			0 				,;    	// [06] N Decimal do campo
                		Nil 			,;    	// [07] B Code-block de validação do campo
                 		Nil				,;     // [08] B Code-block de validação When do campo
                  		Nil 			,;    	// [09] A Lista de valores permitido do campo
                   		Nil 			,;  	// [10] L Indica se o campo tem preenchimento obrigatório
                    	{ || At930IniEst(2,"TFW_PRODUT") },;   	// [11] B Code-block de inicializacao do campo
                    	Nil 			,;  	// [12] L Indica se trata de um campo chave
                    	Nil 			,;     // [13] L Indica se o campo pode receber valor em uma operação de update.
                    	.T. )             	// [14] L Indica se o campo é virtual
                    	
oStruTFX:AddField(	STR0064 	,;  	// [01] C Titulo do campo # Desc. Produto
					  	STR0064 	 ,;   	// [02] C ToolTip do campo # Desc. Produto
     					"TFX_DSCPRO",;    	// [03] C identificador (ID) do Field
         				"C" 			,;    	// [04] C Tipo do campo
            			TamSX3("B1_DESC")[1] 				,;    	// [05] N Tamanho do campo
              			0 				,;    	// [06] N Decimal do campo
                		Nil 			,;    	// [07] B Code-block de validação do campo
                 		Nil				,;     // [08] B Code-block de validação When do campo
                  		Nil 			,;    	// [09] A Lista de valores permitido do campo
                   		Nil 			,;  	// [10] L Indica se o campo tem preenchimento obrigatório
                    	{ || At930IniEst(2,"TFX_DSCPRO") },;   	// [11] B Code-block de inicializacao do campo
                    	Nil 			,;  	// [12] L Indica se trata de um campo chave
                    	Nil 			,;     // [13] L Indica se o campo pode receber valor em uma operação de update.
                    	.T. )             	// [14] L Indica se o campo é virtual
                    	
oStruTFY:AddField(	STR0038 	,;  	// [01] C Titulo do campo # Produto
					  	STR0038 	 ,;   	// [02] C ToolTip do campo # Produto
     					"TFY_PRODUT",;    	// [03] C identificador (ID) do Field
         				"C" 			,;    	// [04] C Tipo do campo
            			TamSX3("B1_COD")[1] 				,;    	// [05] N Tamanho do campo
              			0 				,;    	// [06] N Decimal do campo
                		Nil 			,;    	// [07] B Code-block de validação do campo
                 		Nil				,;     // [08] B Code-block de validação When do campo
                  		Nil 			,;    	// [09] A Lista de valores permitido do campo
                   		Nil 			,;  	// [10] L Indica se o campo tem preenchimento obrigatório
                    	{ || At930IniEst(3,"TFY_PRODUT") },;   	// [11] B Code-block de inicializacao do campo
                    	Nil 			,;  	// [12] L Indica se trata de um campo chave
                    	Nil 			,;     // [13] L Indica se o campo pode receber valor em uma operação de update.
                    	.T. )             	// [14] L Indica se o campo é virtual
                    	
oStruTFY:AddField(	STR0064 	,;  	// [01] C Titulo do campo # Desc. Produto
					  	STR0064	 ,;   	// [02] C ToolTip do campo # Desc. Produto
     					"TFY_DSCPRO",;    	// [03] C identificador (ID) do Field
         				"C" 			,;    	// [04] C Tipo do campo
            			TamSX3("B1_DESC")[1]				,;    	// [05] N Tamanho do campo
              			0 				,;    	// [06] N Decimal do campo
                		Nil 			,;    	// [07] B Code-block de validação do campo
                 		Nil				,;     // [08] B Code-block de validação When do campo
                  		Nil 			,;    	// [09] A Lista de valores permitido do campo
                   		Nil 			,;  	// [10] L Indica se o campo tem preenchimento obrigatório
                    	{ || At930IniEst(3,"TFY_DSCPRO") },;   	// [11] B Code-block de inicializacao do campo
                    	Nil 			,;  	// [12] L Indica se trata de um campo chave
                    	Nil 			,;     // [13] L Indica se o campo pode receber valor em uma operação de update.
                    	.T. )             	// [14] L Indica se o campo é virtual                    	

oStruTFL:AddField(STR0055,STR0055,'TFL_VALTOT','N',11,2,/* */,/*bValid*/, /*bWhen*/, .F., {|| At930IniEst(4,"TFL_VALTOT") },/*lKey*/, /*lNoUpd*/, .T./*lVirtual*/,/*cValid*/)//"Total"#"Total"
oStruTFL:AddField(STR0056,STR0057,'TFL_DISP','N',11,2,/* */,/*bValid*/, /*bWhen*/, .F., {|| At930IniEst(4,"TFL_DISP") },/*lKey*/, /*lNoUpd*/, .T./*lVirtual*/,/*cValid*/)//"Tot.Disp"#"Tot.Disp"
oStruTFL:AddField(STR0058,STR0058,'TFL_USO','N',11,2,/* */,/*bValid*/, /*bWhen*/, .F.,  {|| At930IniEst(4,"TFL_USO" ) },/*lKey*/, /*lNoUpd*/, .T./*lVirtual*/,/*cValid*/)//"Tot.Uso"#"Tot.Uso"
oStruTFL:AddField(STR0059,STR0060,'TFL_MOBILI','N',11,2,/* */,/*bValid*/, /*bWhen*/, .F., {|| At930IniEst(4,"TFL_MOBILI") },/*lKey*/, /*lNoUpd*/, .T./*lVirtual*/,/*cValid*/)//"Tot.Mobi."#"Tot.Mobilização"

oStruTFI:AddField(STR0056,STR0057,'TFI_DISP','N',11,2,/* */,/*bValid*/, /*bWhen*/, .F., {|| At930IniEst(4,"TFI_DISP") },/*lKey*/, /*lNoUpd*/, .T./*lVirtual*/,/*cValid*/)//"Tot.Disp"#"Tot.Disp"
oStruTFI:AddField(STR0058,STR0058,'TFI_USO','N',11,2,/* */,/*bValid*/, /*bWhen*/, .F., {|| At930IniEst(4,"TFI_USO") },/*lKey*/, /*lNoUpd*/, .T./*lVirtual*/,/*cValid*/)//"Tot.Uso"#"Tot.Uso"
oStruTFI:AddField(STR0059,STR0060,'TFI_MOBILI','N',11,2,/* */,/*bValid*/, /*bWhen*/, .F., {|| At930IniEst(4,"TFI_MOBILI") },/*lKey*/, /*lNoUpd*/, .T./*lVirtual*/,/*cValid*/)//"Tot.Mobi."#"Tot.Mobilização"

oStruTFZ:AddField(STR0061,STR0061,'TFZ_QTDE','N',11,2,/* */,/*bValid*/, /*bWhen*/, .F., {|| At930IniEst(4,"TFZ_QTDE") },/*lKey*/, /*lNoUpd*/, .T./*lVirtual*/,/*cValid*/)//"Quant.Previs"#"Quant.Previs"

oStruTFW:SetProperty("TFW_VLRAPU",MODEL_FIELD_OBRIGAT, .F.)
oStruTFX:SetProperty("TFX_VLRAPU",MODEL_FIELD_OBRIGAT, .F.)
oStruTFY:SetProperty("TFY_VLRAPU",MODEL_FIELD_OBRIGAT, .F.)

oStruTFX:SetProperty("TFX_VLRMED",MODEL_FIELD_OBRIGAT, .F.)
oStruTFZ:SetProperty("TFZ_QTDAPU",MODEL_FIELD_OBRIGAT, .F.)
oStruTFZ:SetProperty("TFZ_TOTAL",MODEL_FIELD_OBRIGAT, .F.)

oStruTFW:SetProperty("TFW_APURAC",MODEL_FIELD_OBRIGAT, .F.)
oStruTFX:SetProperty("TFX_APURAC",MODEL_FIELD_OBRIGAT, .F.)
oStruTFY:SetProperty("TFY_APURAC",MODEL_FIELD_OBRIGAT, .F.)
oStruTFZ:SetProperty("TFZ_APURAC",MODEL_FIELD_OBRIGAT, .F.)

oStruTFW:SetProperty("TFW_NUMMED",MODEL_FIELD_OBRIGAT, .F.)
oStruTFX:SetProperty("TFX_NUMMED",MODEL_FIELD_OBRIGAT, .F.)
oStruTFY:SetProperty("TFY_NUMMED",MODEL_FIELD_OBRIGAT, .F.)
oStruTFZ:SetProperty("TFZ_NUMMED",MODEL_FIELD_OBRIGAT, .F.)

oStruTFW:SetProperty("TFW_ITMED",MODEL_FIELD_OBRIGAT, .F.)
oStruTFX:SetProperty("TFX_ITMED",MODEL_FIELD_OBRIGAT, .F.)
oStruTFY:SetProperty("TFY_ITMED",MODEL_FIELD_OBRIGAT, .F.)
oStruTFZ:SetProperty("TFZ_ITMED",MODEL_FIELD_OBRIGAT, .F.)

oStruTCV:SetProperty("TCV_NUMAPU",MODEL_FIELD_OBRIGAT, .F.)

If lMedExt 
	oStruTFV:SetProperty("TFV_HREXTR",MODEL_FIELD_OBRIGAT, .F.)
EndIf

oStruTFL:SetProperty("TFL_DESLOC", MODEL_FIELD_INIT, { || Posicione("ABS",1,xFilial("ABS")+TFL->TFL_LOCAL,"ABS_DESCRI") } )

// Realiza a criação da estrutura com os campos que receberão as informações dos grupos
LoadStruZZP( oStruZZP )

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New("TECA930",/*bPreValid*/,/*bPosValid*/, bCommit )
oModel:AddFields("TFVMASTER",/*cOwner*/,oStruTFV)

// Cria a lista de grupos de faturamento
oModel:AddGrid( "ZZPDETAIL", "TFVMASTER", oStruZZP,,,,,{|| At930LoadZZP()} )

// Janela Locacao de equipamentos
oModel:AddGrid("TFWDETAIL","TFVMASTER",oStruTFW)
oModel:SetRelation("TFWDETAIL",{{"TFW_FILIAL","xFilial('TFW')"},{"TFW_APURAC" ,"TFV_CODIGO" }},TFW->(IndexKey(1)))

// Pedidos fora do contrato
oModel:AddGrid("TCVDETAIL","TFVMASTER",oStruTCV)
oModel:SetRelation("TCVDETAIL",{{"TCV_FILIAL","xFilial('TCV')"},{"TCV_NUMAPU" ,"TFV_CODIGO" }},TCV->(IndexKey(1)))

oModel:AddGrid("TFXDETAIL","TFVMASTER",oStruTFX)
oModel:SetRelation("TFXDETAIL",{{"TFX_FILIAL","xFilial('TFX')"},{"TFX_APURAC" ,"TFV_CODIGO" }},TFX->(IndexKey(1)))

oModel:AddGrid("TFYDETAIL","TFVMASTER",oStruTFY)
oModel:SetRelation("TFYDETAIL",{{"TFY_FILIAL","xFilial('TFY')"},{"TFY_APURAC" ,"TFV_CODIGO" }},TFY->(IndexKey(1)))
	
oModel:AddGrid("TFLDETAIL","TFVMASTER",oStruTFL)
oModel:SetRelation("TFLDETAIL",{{"TFL_FILIAL","xFilial('TFL')"},{"TFL_CONTRT" ,"TFV_CONTRT" },{"TFL_CONREV" ,"TFV_REVISA" }},TFL->(IndexKey(4)))

oModel:AddGrid("TFIPRODUT","TFLDETAIL",oStruTFI)
oModel:SetRelation("TFIPRODUT",{{"TFI_FILIAL","xFilial('TFI')"},{"TFI_CODPAI" ,"TFL_CODIGO" }},TFI->(IndexKey(3)))

oModel:AddGrid("TFZDETAIL","TFIPRODUT",oStruTFZ)
oModel:SetRelation("TFZDETAIL",{{"TFZ_FILIAL","xFilial('TFZ')"},{"TFZ_APURAC" ,"TFV_CODIGO" }, {"TFZ_CODTFI" ,"TFI_COD" }},TFZ->(IndexKey(1)))

oModel:GetModel( "ZZPDETAIL" ):SetDescription( STR0006 ) // "Grupo de faturamento"

oModel:GetModel("TCVDETAIL"):SetOptional(.T.)
oModel:GetModel("TFWDETAIL"):SetOptional(.T.)
oModel:GetModel("TFXDETAIL"):SetOptional(.T.)
oModel:GetModel("TFYDETAIL"):SetOptional(.T.)
oModel:GetModel("TFZDETAIL"):SetOptional(.T.)
oModel:GetModel("TFLDETAIL"):SetOptional(.T.)
oModel:GetModel("TFIPRODUT"):SetOptional(.T.)

oModel:GetModel("ZZPDETAIL"):SetOnlyQuery(.T.)
oModel:GetModel("ZZPDETAIL"):SetNoDeleteLine(.T.)

oModel:GetModel('TFLDETAIL'):SetOnlyQuery()
oModel:GetModel('TFIPRODUT'):SetOnlyQuery()

oModel:SetVldActivate( {|oModel| AT930VldCt(oModel)} )
oModel:SetActivate( {|oModel| InitDados( oModel ) } )

Return(oModel)


//------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definição da View

@sample 	ViewDef()

@param		Nenhum
	
@return	ExpO Objeto FwFormView 
@author	Serviços
@since		01/11/2013       
@version	P11.9   
/*/
//------------------------------------------------------------------------------
Static Function ViewDef()

Local oView	 := Nil										// Interface de visualização construída	
Local oModel   := FWLoadModel("TECA930")				// Cria um objeto de Modelo de dados baseado no ModelDef do fonte informado

Local oStruTFV := FWFormStruct( 2, "TFV", {|cCpo| !( Alltrim(cCpo)$"TFV_NUMPED") } )				// Cria as estruturas a serem usadas na View
Local oStruTFW := FWFormStruct( 2, "TFW", {|cCpo| !( Alltrim(cCpo)$"TFW_APURAC#TFW_NUMMED#TFW_ITMED#TFW_CODTFL#TFW_CODIGO") } )
Local oStruTFX := FWFormStruct( 2, "TFX", {|cCpo| !( Alltrim(cCpo)$"TFX_APURAC#TFX_NUMMED#TFX_ITMED#TFX_CODTFL#TFX_CODIGO") } )
Local oStruTFY := FWFormStruct( 2, "TFY", {|cCpo| !( Alltrim(cCpo)$"TFY_APURAC#TFY_NUMMED#TFY_ITMED#TFY_CODTFL#TFY_CODIGO") } )
 
Local oStruTFZ := FWFormStruct( 2, "TFZ", {|cCpo| !( Alltrim(cCpo)$"TFZ_CODIGO#TFZ_APURAC#TFZ_NUMMED#TFZ_ITMED#TFZ_CODTFL#TFX_CODIGO#TFZ_CODTEV#TFZ_CODLOC#TFZ_CODTFI") } )					
Local oStruTFL := FWFormStruct( 2, "TFL", {|cCpo| ( Alltrim(cCpo)$"TFL_LOCAL#TFL_DESLOC") } )
Local oStruTFI := FWFormStruct( 2, "TFI", {|cCampo| AllTrim(cCampo)$ "TFI_FILIAL#TFI_PRODUT#TFI_COD#TFI_CODPAI"} )
 
Local oStruZZP := FWFormViewStruct():New()


oStruTFX:AddField( ; // Ord. Tipo Desc.
						"TFX_LOCAL",; // [01] C Nome do Campo
						"01" 		,; // [02] C Ordem
						STR0004 	,; // [03] C Titulo do campo # "Local" 
						STR0004 	,; // [04] C Descrição do campo # "Local" 
						Nil 		,; // [05] A Array com Help
						"C" 		,; // [06] C Tipo do campo
						"@!" 		,; // [07] C Picture
						NIL 		,; // [08] B Bloco de Picture Var
						"" 			,; // [09] C Consulta F3
						.F. 		,; // [10] L Indica se o campo é editável
						NIL 		,; // [11] C Pasta do campo
						NIL 		,; // [12] C Agrupamento do campo
						NIL 		,; // [13] A Lista de valores permitido do campo (Combo)
						NIL 		,; // [14] N Tamanho Maximo da maior opção do combo
						NIL 		,; // [15] C Inicializador de Browse
						.T. 		,; // [16] L Indica se o campo é virtual
						NIL ) 			// [17] C Picture Variável
						
oStruTFX:AddField( ; // Ord. Tipo Desc.
						"TFX_DESCRI"	,; // [01] C Nome do Campo
						"02" 		  	,; // [02] C Ordem
						STR0005	,; // [03] C Titulo do campo # "Descrição"
						STR0005	,; // [04] C Descrição do campo # "Descrição"
						Nil 			,; // [05] A Array com Help
						"C" 			,; // [06] C Tipo do campo
						"@!" 			,; // [07] C Picture
						NIL 			,; // [08] B Bloco de Picture Var
						"" 				,; // [09] C Consulta F3
						.F. 			,; // [10] L Indica se o campo é editável
						NIL 			,; // [11] C Pasta do campo
						NIL 			,; // [12] C Agrupamento do campo
						NIL 			,; // [13] A Lista de valores permitido do campo (Combo)
						NIL 			,; // [14] N Tamanho Maximo da maior opção do combo
						NIL 			,; // [15] C Inicializador de Browse
						.T. 			,; // [16] L Indica se o campo é virtual
						NIL ) 				// [17] C Picture Variável		
						
						
oStruTFY:AddField( ; // Ord. Tipo Desc.
						"TFY_LOCAL",; // [01] C Nome do Campo
						"01" 		,; // [02] C Ordem
						STR0004 	,; // [03] C Titulo do campo # "Local" 
						STR0004 	,; // [04] C Descrição do campo # "Local" 
						Nil 		,; // [05] A Array com Help
						"C" 		,; // [06] C Tipo do campo
						"@!" 		,; // [07] C Picture
						NIL 		,; // [08] B Bloco de Picture Var
						"" 			,; // [09] C Consulta F3
						.F. 		,; // [10] L Indica se o campo é editável
						NIL 		,; // [11] C Pasta do campo
						NIL 		,; // [12] C Agrupamento do campo
						NIL 		,; // [13] A Lista de valores permitido do campo (Combo)
						NIL 		,; // [14] N Tamanho Maximo da maior opção do combo
						NIL 		,; // [15] C Inicializador de Browse
						.T. 		,; // [16] L Indica se o campo é virtual
						NIL ) 			// [17] C Picture Variável
						
oStruTFY:AddField( ; // Ord. Tipo Desc.
						"TFY_DESCRI"	,; // [01] C Nome do Campo
						"02" 		  	,; // [02] C Ordem
						STR0005	,; // [03] C Titulo do campo # "Descrição"
						STR0005	,; // [04] C Descrição do campo # "Descrição"
						Nil 			,; // [05] A Array com Help
						"C" 			,; // [06] C Tipo do campo
						"@!" 			,; // [07] C Picture
						NIL 			,; // [08] B Bloco de Picture Var
						"" 				,; // [09] C Consulta F3
						.F. 			,; // [10] L Indica se o campo é editável
						NIL 			,; // [11] C Pasta do campo
						NIL 			,; // [12] C Agrupamento do campo
						NIL 			,; // [13] A Lista de valores permitido do campo (Combo)
						NIL 			,; // [14] N Tamanho Maximo da maior opção do combo
						NIL 			,; // [15] C Inicializador de Browse
						.T. 			,; // [16] L Indica se o campo é virtual
						NIL ) 				// [17] C Picture Variável		

		
oStruTFW:AddField( ; // Ord. Tipo Desc.
						"TFW_LOCAL",; // [01] C Nome do Campo
						"01" 		,; // [02] C Ordem
						STR0004 	,; // [03] C Titulo do campo # "Local" 
						STR0004 	,; // [04] C Descrição do campo # "Local" 
						Nil 		,; // [05] A Array com Help
						"C" 		,; // [06] C Tipo do campo
						"@!" 		,; // [07] C Picture
						NIL 		,; // [08] B Bloco de Picture Var
						"" 			,; // [09] C Consulta F3
						.F. 		,; // [10] L Indica se o campo é editável
						NIL 		,; // [11] C Pasta do campo
						NIL 		,; // [12] C Agrupamento do campo
						NIL 		,; // [13] A Lista de valores permitido do campo (Combo)
						NIL 		,; // [14] N Tamanho Maximo da maior opção do combo
						NIL 		,; // [15] C Inicializador de Browse
						.T. 		,; // [16] L Indica se o campo é virtual
						NIL ) 			// [17] C Picture Variável
						
oStruTFW:AddField( ; // Ord. Tipo Desc.
						"TFW_DESCRI"	,; // [01] C Nome do Campo
						"02" 		  	,; // [02] C Ordem
						STR0005	,; // [03] C Titulo do campo # "Descrição"
						STR0005	,; // [04] C Descrição do campo # "Descrição"
						Nil 			,; // [05] A Array com Help
						"C" 			,; // [06] C Tipo do campo
						"@!" 			,; // [07] C Picture
						NIL 			,; // [08] B Bloco de Picture Var
						"" 				,; // [09] C Consulta F3
						.F. 			,; // [10] L Indica se o campo é editável
						NIL 			,; // [11] C Pasta do campo
						NIL 			,; // [12] C Agrupamento do campo
						NIL 			,; // [13] A Lista de valores permitido do campo (Combo)
						NIL 			,; // [14] N Tamanho Maximo da maior opção do combo
						NIL 			,; // [15] C Inicializador de Browse
						.T. 			,; // [16] L Indica se o campo é virtual
						NIL ) 				// [17] C Picture Variável		
						
						
oStruTFW:SetProperty("TFW_CODTFF", MVC_VIEW_ORDEM, "03")
 
oStruTFW:AddField( ; // Ord. Tipo Desc.
						"TFW_PRODUT"	,; // [01] C Nome do Campo
						"04" 		  	,; // [02] C Ordem
						STR0038	,; // [03] C Titulo do campo # "Produto"
						STR0038	,; // [04] C Descrição do campo # "Produto"
						Nil 			,; // [05] A Array com Help
						"C" 			,; // [06] C Tipo do campo
						"@!" 			,; // [07] C Picture
						NIL 			,; // [08] B Bloco de Picture Var
						"" 				,; // [09] C Consulta F3
						.F. 			,; // [10] L Indica se o campo é editável
						NIL 			,; // [11] C Pasta do campo
						NIL 			,; // [12] C Agrupamento do campo
						NIL 			,; // [13] A Lista de valores permitido do campo (Combo)
						NIL 			,; // [14] N Tamanho Maximo da maior opção do combo
						NIL 			,; // [15] C Inicializador de Browse
						.T. 			,; // [16] L Indica se o campo é virtual
						NIL ) 				// [17] C Picture Variável

oStruTFW:AddField( ; // Ord. Tipo Desc.
						"TFW_DSCPRO"	,; // [01] C Nome do Campo
						"05" 		  	,; // [02] C Ordem
						STR0064		,; // [03] C Titulo do campo # "Desc. Produto"
						STR0064		,; // [04] C Descrição do campo # "Desc. Produto"
						Nil 			,; // [05] A Array com Help
						"C" 			,; // [06] C Tipo do campo
						"@!" 			,; // [07] C Picture
						NIL 			,; // [08] B Bloco de Picture Var
						"" 				,; // [09] C Consulta F3
						.F. 			,; // [10] L Indica se o campo é editável
						NIL 			,; // [11] C Pasta do campo
						NIL 			,; // [12] C Agrupamento do campo
						NIL 			,; // [13] A Lista de valores permitido do campo (Combo)
						NIL 			,; // [14] N Tamanho Maximo da maior opção do combo
						NIL 			,; // [15] C Inicializador de Browse
						.T. 			,; // [16] L Indica se o campo é virtual
						NIL ) 				// [17] C Picture Variável		
						

oStruTFX:SetProperty("TFX_CODTFF", MVC_VIEW_ORDEM, "03")

oStruTFX:AddField( ; // Ord. Tipo Desc.
						"TFX_PRODUT"	,; // [01] C Nome do Campo
						"04" 		  	,; // [02] C Ordem
						STR0038	,; // [03] C Titulo do campo # "Produto"
						STR0038	,; // [04] C Descrição do campo # "Produto"
						Nil 			,; // [05] A Array com Help
						"C" 			,; // [06] C Tipo do campo
						"@!" 			,; // [07] C Picture
						NIL 			,; // [08] B Bloco de Picture Var
						"" 				,; // [09] C Consulta F3
						.F. 			,; // [10] L Indica se o campo é editável
						NIL 			,; // [11] C Pasta do campo
						NIL 			,; // [12] C Agrupamento do campo
						NIL 			,; // [13] A Lista de valores permitido do campo (Combo)
						NIL 			,; // [14] N Tamanho Maximo da maior opção do combo
						NIL 			,; // [15] C Inicializador de Browse
						.T. 			,; // [16] L Indica se o campo é virtual
						NIL ) 				// [17] C Picture Variável

oStruTFX:AddField( ; // Ord. Tipo Desc.
						"TFX_DSCPRO"	,; // [01] C Nome do Campo
						"05" 		  	,; // [02] C Ordem
						STR0064,; // [03] C Titulo do campo # "Desc. Produto"
						STR0064,; // [04] C Descrição do campo # "Desc. Produto"
						Nil 			,; // [05] A Array com Help
						"C" 			,; // [06] C Tipo do campo
						"@!" 			,; // [07] C Picture
						NIL 			,; // [08] B Bloco de Picture Var
						"" 				,; // [09] C Consulta F3
						.F. 			,; // [10] L Indica se o campo é editável
						NIL 			,; // [11] C Pasta do campo
						NIL 			,; // [12] C Agrupamento do campo
						NIL 			,; // [13] A Lista de valores permitido do campo (Combo)
						NIL 			,; // [14] N Tamanho Maximo da maior opção do combo
						NIL 			,; // [15] C Inicializador de Browse
						.T. 			,; // [16] L Indica se o campo é virtual
						NIL ) 				// [17] C Picture Variável						

oStruTFY:SetProperty("TFY_CODTFF", MVC_VIEW_ORDEM, "03")

oStruTFY:AddField( ; // Ord. Tipo Desc.
						"TFY_PRODUT"	,; // [01] C Nome do Campo
						"04" 		  	,; // [02] C Ordem
						STR0038	,; // [03] C Titulo do campo # "Produto"
						STR0038	,; // [04] C Descrição do campo # "Produto"
						Nil 			,; // [05] A Array com Help
						"C" 			,; // [06] C Tipo do campo
						"@!" 			,; // [07] C Picture
						NIL 			,; // [08] B Bloco de Picture Var
						"" 				,; // [09] C Consulta F3
						.F. 			,; // [10] L Indica se o campo é editável
						NIL 			,; // [11] C Pasta do campo
						NIL 			,; // [12] C Agrupamento do campo
						NIL 			,; // [13] A Lista de valores permitido do campo (Combo)
						NIL 			,; // [14] N Tamanho Maximo da maior opção do combo
						NIL 			,; // [15] C Inicializador de Browse
						.T. 			,; // [16] L Indica se o campo é virtual
						NIL ) 				// [17] C Picture Variável

oStruTFY:AddField( ; // Ord. Tipo Desc.
						"TFY_DSCPRO"	,; // [01] C Nome do Campo
						"05" 		  	,; // [02] C Ordem
						STR0064,; // [03] C Titulo do campo # "Desc. Produto"
						STR0064,; // [04] C Descrição do campo # "Desc. Produto"
						Nil 			,; // [05] A Array com Help
						"C" 			,; // [06] C Tipo do campo
						"@!" 			,; // [07] C Picture
						NIL 			,; // [08] B Bloco de Picture Var
						"" 				,; // [09] C Consulta F3
						.F. 			,; // [10] L Indica se o campo é editável
						NIL 			,; // [11] C Pasta do campo
						NIL 			,; // [12] C Agrupamento do campo
						NIL 			,; // [13] A Lista de valores permitido do campo (Combo)
						NIL 			,; // [14] N Tamanho Maximo da maior opção do combo
						NIL 			,; // [15] C Inicializador de Browse
						.T. 			,; // [16] L Indica se o campo é virtual
						NIL ) 				// [17] C Picture Variável

oStruTFW:SetProperty("TFW_HORAN" , MVC_VIEW_ORDEM, "06")
oStruTFW:SetProperty("TFW_VLHORN", MVC_VIEW_ORDEM, "07")
oStruTFW:SetProperty("TFW_HORAE" , MVC_VIEW_ORDEM, "08")
oStruTFW:SetProperty("TFW_VLHORE", MVC_VIEW_ORDEM, "09")
						
oStruTFW:AddField( ; // Ord. Tipo Desc.
						"TFW_TOTHOR"	,; // [01] C Nome do Campo
						"10" 		  	,; // [02] C Ordem
						STR0063	,; // [03] C Titulo do campo # "Total apurado"
						STR0063	,; // [04] C Descrição do campo # "Total apurado"
						Nil 			,; // [05] A Array com Help
						"N" 			,; // [06] C Tipo do campo
						"@E 9,999,999,999,999.99"		,; // [07] C Picture
						NIL 			,; // [08] B Bloco de Picture Var
						"" 				,; // [09] C Consulta F3
						.F. 			,; // [10] L Indica se o campo é editável
						NIL 			,; // [11] C Pasta do campo
						NIL 			,; // [12] C Agrupamento do campo
						NIL 			,; // [13] A Lista de valores permitido do campo (Combo)
						NIL 			,; // [14] N Tamanho Maximo da maior opção do combo
						NIL 			,; // [15] C Inicializador de Browse
						.T. 			,; // [16] L Indica se o campo é virtual
						NIL ) 				// [17] C Picture Variável						


oStruTFW:SetProperty("TFW_VLRAPU", MVC_VIEW_ORDEM, "11")
oStruTFW:SetProperty("TFW_VLRCON", MVC_VIEW_ORDEM, "12")
oStruTFW:SetProperty("TFW_VLRMED", MVC_VIEW_ORDEM, "13")
oStruTFW:SetProperty("TFW_VLREXT", MVC_VIEW_ORDEM, "14")

oStruTFW:AddField( ; // Ord. Tipo Desc.
						"TFW_VLRTOT"	,; // [01] C Nome do Campo
						"15" 		  	,; // [02] C Ordem
						STR0055	    ,; // [03] C Titulo do campo # "Total"
						STR0055	    ,; // [04] C Descrição do campo # "Total"
						Nil 		 	,; // [05] A Array com Help
						"N" 			,; // [06] C Tipo do campo
						"@E 9,999,999,999,999.99"		,; // [07] C Picture
						NIL 			,; // [08] B Bloco de Picture Var
						"" 				,; // [09] C Consulta F3
						.F. 			,; // [10] L Indica se o campo é editável
						NIL 			,; // [11] C Pasta do campo
						NIL 			,; // [12] C Agrupamento do campo
						NIL 			,; // [13] A Lista de valores permitido do campo (Combo)
						NIL 			,; // [14] N Tamanho Maximo da maior opção do combo
						NIL 			,; // [15] C Inicializador de Browse
						.T. 			,; // [16] L Indica se o campo é virtual
						NIL ) 				// [17] C Picture Variável

												
//Campo virtual para atribuir a quantidade a ser apurada.    
oStruTFZ:AddField( 'TFZ_QTDE', ; // cIdField
       				 '10', ; // cOrdem
                     STR0061, ; // cTitulo #"Quant.Previs"
                     STR0061, ; // cDescric#"Quant.Previs"
                     {}, ; // aHelp
                   	 'N', ; // cType
                   	 '@E 99,999,999.99', ; // cPicture
       				 Nil, ; // nPictVar
                     Nil, ; // Consulta F3
                     .T., ; // lCanChange
                     '', ; // cFolder
                     Nil, ; // cGroup
                     Nil, ; // aComboValues
                     Nil, ; // nMaxLenCombo
                     Nil, ; // cIniBrow
                     .T., ; // lVirtual
                     Nil ) // cPictVar		                   
                     
oStruTFL:AddField( 'TFL_VALTOT', ; // cIdField
       				 '05', ; // cOrdem
                     STR0065, ; // cTitulo #"Valor Total"
                     STR0065, ; // cDescric #"Valor Total"
                     {}, ; // aHelp
                   	 'N', ; // cType
                   	 '@E 99,999,999.99', ; // cPicture
       				 Nil, ; // nPictVar
                     Nil, ; // Consulta F3
                     .T., ; // lCanChange
                     '', ; // cFolder
                     Nil, ; // cGroup
                     Nil, ; // aComboValues
                     Nil, ; // nMaxLenCombo
                     Nil, ; // cIniBrow
                     .T., ; // lVirtual
                     Nil ) // cPictVar
                     
oStruTFL:AddField( 'TFL_DISP', ; // cIdField
       				 '06', ; // cOrdem
                     STR0066, ; // cTitulo #"Disponibilização"
                     STR0066, ; // cDescric #"Disponibilização"
                     {}, ; // aHelp
                   	 'N', ; // cType
                   	 '@E 99,999,999.99', ; // cPicture
       				 Nil, ; // nPictVar
                     Nil, ; // Consulta F3
                     .T., ; // lCanChange
                     '', ; // cFolder
                     Nil, ; // cGroup
                     Nil, ; // aComboValues
                     Nil, ; // nMaxLenCombo
                     Nil, ; // cIniBrow
                     .T., ; // lVirtual
                     Nil ) // cPictVar	

oStruTFL:AddField( 'TFL_USO', ; // cIdField
       				 '07', ; // cOrdem
                     STR0067, ; // cTitulo #"Uso"
                     STR0067, ; // cDescric #"Uso"
                     {}, ; // aHelp
                   	 'N', ; // cType
                   	 '@E 99,999,999.99', ; // cPicture
       				 Nil, ; // nPictVar
                     Nil, ; // Consulta F3
                     .T., ; // lCanChange
                     '', ; // cFolder
                     Nil, ; // cGroup
                     Nil, ; // aComboValues
                     Nil, ; // nMaxLenCombo
                     Nil, ; // cIniBrow
                     .T., ; // lVirtual
                     Nil ) // cPictVar	
                     
oStruTFL:AddField( 'TFL_MOBILI', ; // cIdField
       				 '08', ; // cOrdem
                     STR0068, ; // cTitulo #"Mobilização"
                     STR0068, ; // cDescric #"Mobilização"
                     {}, ; // aHelp
                   	 'N', ; // cType
                   	 '@E 99,999,999.99', ; // cPicture
       				 Nil, ; // nPictVar
                     Nil, ; // Consulta F3
                     .T., ; // lCanChange
                     '', ; // cFolder
                     Nil, ; // cGroup
                     Nil, ; // aComboValues
                     Nil, ; // nMaxLenCombo
                     Nil, ; // cIniBrow
                     .T., ; // lVirtual
                     Nil ) // cPictVar
                     	
oStruTFI:AddField( 'TFI_DISP', ; // cIdField
       				 '06', ; // cOrdem
                     STR0066, ; // cTitulo #"Disponibilização"
                     STR0066, ; // cDescric #"Disponibilização"
                     {}, ; // aHelp
                   	 'N', ; // cType
                   	 '@E 99,999,999.99', ; // cPicture
       				 Nil, ; // nPictVar
                     Nil, ; // Consulta F3
                     .T., ; // lCanChange
                     '', ; // cFolder
                     Nil, ; // cGroup
                     Nil, ; // aComboValues
                     Nil, ; // nMaxLenCombo
                     Nil, ; // cIniBrow
                     .T., ; // lVirtual
                     Nil ) // cPictVar	

oStruTFI:AddField( 'TFI_USO', ; // cIdField
       				 '07', ; // cOrdem
                     STR0067, ; // cTitulo #"Uso"
                     STR0067, ; // cDescric #"Uso"
                     {}, ; // aHelp
                   	 'N', ; // cType
                   	 '@E 99,999,999.99', ; // cPicture
       				 Nil, ; // nPictVar
                     Nil, ; // Consulta F3
                     .T., ; // lCanChange
                     '', ; // cFolder
                     Nil, ; // cGroup
                     Nil, ; // aComboValues
                     Nil, ; // nMaxLenCombo
                     Nil, ; // cIniBrow
                     .T., ; // lVirtual
                     Nil ) // cPictVar	
                     
oStruTFI:AddField( 'TFI_MOBILI', ; // cIdField
       				 '08', ; // cOrdem
                     STR0068, ; // cTitulo #"Mobilização"
                     STR0068, ; // cDescric #"Mobilização"
                     {}, ; // aHelp
                   	 'N', ; // cType
                   	 '@E 99,999,999.99', ; // cPicture
       				 Nil, ; // nPictVar
                     Nil, ; // Consulta F3
                     .T., ; // lCanChange
                     '', ; // cFolder
                     Nil, ; // cGroup
                     Nil, ; // aComboValues
                     Nil, ; // nMaxLenCombo
                     Nil, ; // cIniBrow
                     .T., ; // lVirtual
                     Nil ) // cPictVar                     	

LoadStruZZP(oStruZZP, .T.)

oStruTFZ:SetProperty("*",MVC_VIEW_CANCHANGE, .F.)

oStruTFZ:SetProperty("TFZ_QTDAPU",MVC_VIEW_CANCHANGE, .T.)
oStruTFZ:SetProperty("TFZ_MODCOB" , MVC_VIEW_ORDEM, "01")
oStruTFI:SetProperty("*",MVC_VIEW_CANCHANGE, .F.)
oStruTFL:SetProperty("*",MVC_VIEW_CANCHANGE, .F.)

oView := FWFormView():New()								// Cria o objeto de View
oView:SetModel(oModel)									// Define qual Modelo de dados será utilizado
oView:AddField("VIEW_TFV"	, oStruTFV, "TFVMASTER" )		// Adiciona no nosso View um controle do tipo formulário (antiga Enchoice)
oView:AddGrid( "VIEW_ZZP"	, oStruZZP, "ZZPDETAIL" )
oView:AddGrid( "TECA930_IRH", oStruTFW, "TFWDETAIL" )
oView:AddGrid( "TECA930_IMI", oStruTFX, "TFXDETAIL" )
oView:AddGrid( "TECA930_IMC", oStruTFY, "TFYDETAIL" )
oView:AddGrid( "TECA930_LOC", oStruTFL, "TFLDETAIL" )
oView:AddGrid( "TECA930_IPR", oStruTFI, "TFIPRODUT" )
oView:AddGrid( "TECA930_ILE", oStruTFZ, "TFZDETAIL" )

// Adiciona as visões na tela
oView:CreateHorizontalBox( "TOP"    , 15 )
oView:CreateHorizontalBox( "MIDDLE" , 15 )
oView:CreateHorizontalBox( "DOWN"   , 70 )

// Cria Folder na view
oView:CreateFolder( "ABAS", "DOWN" )
oView:AddSheet("ABAS", "ABA01", STR0007 			)	//"Recursos Humanos"
oView:AddSheet("ABAS", "ABA02", STR0008	)	//'Materiais de Implantação'
oView:AddSheet("ABAS", "ABA03", STR0009		)	//'Materiais de Consumo'
oView:AddSheet("ABAS", "ABA04", STR0010	)	//"Locação de Equipamentos"

oView:CreateHorizontalBox( "ID_ABA01" , 95,,, "ABAS", "ABA01" ) // Define a área de item de Rh
oView:CreateHorizontalBox( "ID_ABA01D", 05,,, "ABAS", "ABA01" ) // Define a área do botao detalhes do item de Rh
oView:CreateHorizontalBox( "ID_ABA02",  95,,, "ABAS", "ABA02" ) // Define a área de Materiais de Implantação
oView:CreateHorizontalBox( "ID_ABA02D", 05,,, "ABAS", "ABA02" ) // Define a área do botao detalhes de Materiais de Implantação
oView:CreateHorizontalBox( "ID_ABA03",  95,,, "ABAS", "ABA03" ) // Define a área de Materiais de Consumo
oView:CreateHorizontalBox( "ID_ABA03D", 05,,, "ABAS", "ABA03" ) // Define a área do botao detalhes Materiais de Consumo
oView:CreateHorizontalBox( "ID_ABA04",  31,,, "ABAS", "ABA04" ) // Define a área de locacao de equipamentos
oView:CreateHorizontalBox( "ID_ABA05",  31,,, "ABAS", "ABA04" ) 
oView:CreateHorizontalBox( "ID_ABA06",  31,,, "ABAS", "ABA04" )
oView:CreateHorizontalBox( "ID_ABA04D", 05,,, "ABAS", "ABA04" ) // Define a área do botao detalhes de locacao de equipamentos

// Adiciona os botoes de detalhes do local nas abas
oView:AddOtherObject("DETALHE_IRH", {|oPanel| At930Buttons(oPanel,1)	})
oView:AddOtherObject("DETALHE_IMI", {|oPanel| At930Buttons(oPanel,2)	})
oView:AddOtherObject("DETALHE_IMC", {|oPanel| At930Buttons(oPanel,3)	})
oView:AddOtherObject("DETALHE_ILE", {|oPanel| At930Buttons(oPanel,4)	})

// Relaciona o identificador (ID) da View com o "box" para exibição
oView:SetOwnerView("VIEW_TFV"	 , "TOP"		)
oView:SetOwnerView("VIEW_ZZP"   , "MIDDLE"	)
oView:SetOwnerView("TECA930_IRH", "ID_ABA01"	)
oView:SetOwnerView("DETALHE_IRH", "ID_ABA01D"	)
oView:SetOwnerView("TECA930_IMI", "ID_ABA02"	)
oView:SetOwnerView("DETALHE_IMI", "ID_ABA02D"	)
oView:SetOwnerView("TECA930_IMC", "ID_ABA03"	)
oView:SetOwnerView("DETALHE_IMC", "ID_ABA03D"	)
oView:SetOwnerView("TECA930_LOC", "ID_ABA04"	)
oView:SetOwnerView("DETALHE_ILE", "ID_ABA04D"	)
oView:SetOwnerView("TECA930_IPR", "ID_ABA05"	)
oView:SetOwnerView("TECA930_ILE", "ID_ABA06"	)

oView:SetDescription( STR0001 ) // "Apuração / Medição de Atendimentos"
oView:SetCloseOnOk({|| .T.} )

Return(oView)


//------------------------------------------------------------------------------
/*/{Protheus.doc} At930Buttons

Criação dos botões para detalhes do local nas abas da apuração do contrato

@sample 	At930Buttons(oPanel,nAba)

@param		oPanel - Painel onde deverá ser criado e exibido o botão
@param		nAba   - Numero da aba onde devera ser criado o botão
	
@return	Nil 
@author	Serviços
@since		04/11/2013       
@version	P11.9   
/*/
//------------------------------------------------------------------------------
Static Function At930Buttons( oPanel, nAba )

Local oButton

// Ancoramos os objetos no oPanel passado
@ 000, 000 Button oButton Prompt STR0011 Of oPanel Size 055, 012 Pixel //"Detalhes do Local"
oButton:Align := CONTROL_ALIGN_RIGHT // Alinhamento do botao referente ao panel

// Define a ação ao clicar no botão atraves da aba selecionada
Do Case
	Case nAba == 1	// Aba de Recursos Humanos
		oButton:bAction := { || At930DetRH() }
	Case nAba == 2	// Aba de Materiais de Implantação
		oButton:bAction := { || At930DetMat(1) }
	Case nAba == 3	// Aba de Materiais de Consumo
		oButton:bAction := { || At930DetMat(2) }
	Case nAba == 4	// Aba de Locação de Equipamentos
		oButton:bAction := { ||  At930DetLoc() }	
EndCase	

Return(Nil)


//------------------------------------------------------------------------------
/*/{Protheus.doc} At930GridZZP

Atualização da lista de grupos de faturamentos

@sample 	At930GridZZP(oPanel)

@param		Nil
	
@return	Nil 
@author	Serviços
@since		04/11/2013       
@version	P11.9   
/*/
//------------------------------------------------------------------------------
Static Function At930GridZZP(oMdlGer)

Local aSaveRows := {}
Local nVlrTotal := 0
Local nVlrExced := 0
Local nX
Local aRet		  := {}
Local cRevCtr	:= Posicione("CN9",1,xFilial("CN9")+MV_PAR01,"CN9_REVATU")

aSaveRows := FwSaveRows()
				
If !Empty(MV_PAR01)
	
	dbSelectArea( "TFJ" )
	TFJ->( dbSetOrder( 5 ) )
	TFJ->( DbSeek( xFilial("TFJ") + MV_PAR01 + cRevCtr ) )
	
	While TFJ->( !Eof() ) .AND. xFilial("TFJ")+TFJ->TFJ_CONTRT+TFJ->TFJ_CONREV == xFilial("TFJ") + MV_PAR01 + cRevCtr 	
					
		If TFJ->TFJ_STATUS <> "1"
			TFJ->(dbSkip())
			Loop
		EndIf
		
		oMdlGer:SetValue( "ZZPDETAIL", "ZZP_APU", STR0007  ) // "Recursos Humanos"
		oMdlGer:SetValue( "ZZPDETAIL", "ZZP_GRPFAT",	 TFJ->TFJ_GRPRH )
		oMdlGer:SetValue( "ZZPDETAIL", "ZZP_DESC", Posicione("SB1",1,xFilial("SB1")+TFJ->TFJ_GRPRH,"B1_DESC") )
			
		nVlrTotal := 0
		nVlrExced := 0
		
		For nX := 1 To oMdlGer:GetModel( "TFWDETAIL" ):Length()        	
        	oMdlGer:GetModel( "TFWDETAIL" ):GoLine(nX)        	
        	nVlrTotal += FwFldGet("TFW_VLRMED")
			nVlrExced += FwFldGet("TFW_VLREXT")
       Next nX
		
		oMdlGer:SetValue( "ZZPDETAIL", "ZZP_VLRTOT", nVlrTotal )
		oMdlGer:SetValue( "ZZPDETAIL", "ZZP_VLREXT", nVlrExced )
		
		oMdlGer:GetModel( "ZZPDETAIL" ):AddLine()
		
		oMdlGer:SetValue( "ZZPDETAIL", "ZZP_APU", STR0008  ) // "Materiais de Implantação"
		oMdlGer:SetValue( "ZZPDETAIL", "ZZP_GRPFAT",	 TFJ->TFJ_GRPMI )
		oMdlGer:SetValue( "ZZPDETAIL", "ZZP_DESC", Posicione("SB1",1,xFilial("SB1")+TFJ->TFJ_GRPMI,"B1_DESC") )
		
		nVlrTotal := 0
				
		For nX := 1 To oMdlGer:GetModel( "TFXDETAIL" ):Length()        	
        	oMdlGer:GetModel( "TFXDETAIL" ):GoLine(nX)        	
        	nVlrTotal += FwFldGet("TFX_VLRMED")			
       Next nX
		
		oMdlGer:SetValue( "ZZPDETAIL", "ZZP_VLRTOT", nVlrTotal )
		oMdlGer:SetValue( "ZZPDETAIL", "ZZP_VLREXT", 0  )
		
		oMdlGer:GetModel( "ZZPDETAIL" ):AddLine()
		
		oMdlGer:SetValue( "ZZPDETAIL", "ZZP_APU", STR0009  ) // "Materiais de Consumo"
		oMdlGer:SetValue( "ZZPDETAIL", "ZZP_GRPFAT",	 TFJ->TFJ_GRPMC )
		oMdlGer:SetValue( "ZZPDETAIL", "ZZP_DESC", Posicione("SB1",1,xFilial("SB1")+TFJ->TFJ_GRPMC,"B1_DESC") )
		
		nVlrTotal := 0
				
		For nX := 1 To oMdlGer:GetModel( "TFYDETAIL" ):Length()        	
        	oMdlGer:GetModel( "TFYDETAIL" ):GoLine(nX)        	
        	nVlrTotal += FwFldGet("TFY_VLRMED")			
       Next nX		
		
		oMdlGer:SetValue( "ZZPDETAIL", "ZZP_VLRTOT", nVlrTotal )
		oMdlGer:SetValue( "ZZPDETAIL", "ZZP_VLREXT", 0  )
		
		oMdlGer:GetModel( "ZZPDETAIL" ):AddLine()
		
		oMdlGer:SetValue( "ZZPDETAIL", "ZZP_APU", STR0010 ) // "Locação de Equipamentos" 
		oMdlGer:SetValue( "ZZPDETAIL", "ZZP_GRPFAT",	 TFJ->TFJ_GRPLE )
		oMdlGer:SetValue( "ZZPDETAIL", "ZZP_DESC", Posicione("SB1",1,xFilial("SB1")+TFJ->TFJ_GRPLE,"B1_DESC") )
			
		nVlrTotal := 0
				
		For nX := 1 To oMdlGer:GetModel( "TFZDETAIL" ):Length()        	
        	oMdlGer:GetModel( "TFZDETAIL" ):GoLine(nX)        	
        	nVlrTotal += FwFldGet("TFZ_TOTAL")			
       Next nX	
					
		oMdlGer:SetValue( "ZZPDETAIL", "ZZP_VLRTOT", nVlrTotal )
		oMdlGer:SetValue( "ZZPDETAIL", "ZZP_VLREXT", 0  )
	
						  
		TFJ->( DbSkip() )	
	End
	
	TFJ->(DbCloseArea())
	
EndIf

Return(aRet)


//------------------------------------------------------------------------------
/*/{Protheus.doc} At930LoadZZP

Atualização da lista de grupos de faturamentos

@sample 	At930LoadZZP(oMdlGrid)

@param		Nil
	
@return	Nil 
@author	Serviços
@since		21/11/2013       
@version	P11.9   
/*/
//------------------------------------------------------------------------------
Static Function At930LoadZZP(oMdlGrid)

Local aSaveRows := {}
Local nVlrTotal := 0
Local nVlrExced := 0
Local aRet		  := {}
Local cCodRev   := ""
Local cCodApu	  := TFV->TFV_CODIGO

Local cAliasTFW := GetNextAlias()
Local cAliasTFX := GetNextAlias()
Local cAliasTFY := GetNextAlias()
Local cAliasTFZ := GetNextAlias()

aSaveRows := FwSaveRows()

cCodRev := Posicione("CN9",1,xFilial("CN9")+TFV->TFV_CONTRT,"CN9_REVATU")
	
dbSelectArea( "TFJ" )
TFJ->( dbSetOrder( 5 ) )
TFJ->( DbSeek( xFilial("TFJ") + TFV->TFV_CONTRT + cCodRev ) )

While TFJ->( !Eof() ) .AND. xFilial("TFJ")+TFJ->TFJ_CONTRT+TFJ->TFJ_CONREV == xFilial("TFJ")+TFV->TFV_CONTRT+cCodRev	
				
	If TFJ->TFJ_STATUS <> "1"
		TFJ->(dbSkip())
		Loop
	EndIf

	// Recursos Humanos
	nVlrTotal := 0
	nVlrExced := 0		
	
	// Verificar a apuração dos itens do RH
	BeginSql Alias cAliasTFW
	
	SELECT 
		TFW.TFW_VLRMED, TFW.TFW_VLREXT 
	FROM 
		%table:TFW% TFW
	WHERE 
		TFW.TFW_FILIAL = %xFilial:TFW%	 AND
		TFW.TFW_APURAC = %Exp:cCodApu% AND
		TFW.%NotDel% 
	 
	EndSql
	
	While (cAliasTFW)->(!Eof())		
		nVlrTotal += (cAliasTFW)->TFW_VLRMED
		nVlrExced += (cAliasTFW)->TFW_VLREXT			
		(cAliasTFW)->(dbSkip())			
	EndDo	
			
	aAdd(aRet,{ 1, { STR0007,TFJ->TFJ_GRPRH,Posicione("SB1",1,xFilial("SB1")+TFJ->TFJ_GRPRH,"B1_DESC"),nVlrTotal,nVlrExced}})
	
	// "Materiais de Implantação"
	nVlrTotal := 0
	
	// Verificar a apuração dos materiais de implantação
	BeginSql Alias cAliasTFX
	
	SELECT 
		TFX.TFX_VLRMED 
	FROM 
		%table:TFX% TFX
	WHERE 
		TFX.TFX_FILIAL = %xFilial:TFX%	 AND
		TFX.TFX_APURAC = %Exp:cCodApu% AND 
		TFX.%NotDel%  
	
	EndSql
	
	While (cAliasTFX)->(!Eof())		
		nVlrTotal += (cAliasTFX)->TFX_VLRMED			
		(cAliasTFX)->(dbSkip())			
	EndDo		
			
	aAdd(aRet,{2,{STR0008,TFJ->TFJ_GRPMI,Posicione("SB1",1,xFilial("SB1")+TFJ->TFJ_GRPMI,"B1_DESC"),nVlrTotal,0}})

	// "Materiais de Consumo"
	nVlrTotal := 0
	
	// Verificar a apuração dos materiais de consumo
	BeginSql Alias cAliasTFY
	
	SELECT 
		TFY.TFY_VLRMED 
	FROM 
		%table:TFY% TFY
	WHERE 
		TFY.TFY_FILIAL = %xFilial:TFY%	 AND
		TFY.TFY_APURAC = %Exp:cCodApu% AND
		TFY.%NotDel%  
	
	EndSql
	
	While (cAliasTFY)->(!Eof())		
		nVlrTotal += (cAliasTFY)->TFY_VLRMED
		(cAliasTFY)->(dbSkip())			
	EndDo
		
	aAdd(aRet,{3,{STR0009,TFJ->TFJ_GRPMC,Posicione("SB1",1,xFilial("SB1")+TFJ->TFJ_GRPMC,"B1_DESC"),nVlrTotal,0}})
		
	// "Locação de Equipamentos"
	nVlrTotal := 0
			
	// Verificar a apuração das alocações de equipamentos
	BeginSql Alias cAliasTFZ
	
	SELECT 
		TFZ.TFZ_TOTAL 
	FROM 
		%table:TFZ% TFZ
	WHERE 
		TFZ.TFZ_FILIAL = %xFilial:TFZ%	 AND
		TFZ.TFZ_APURAC = %Exp:cCodApu% AND
		TFZ.%NotDel%  
	
	EndSql
	
	While (cAliasTFZ)->(!Eof())
		nVlrTotal += (cAliasTFZ)->TFZ_TOTAL	
		(cAliasTFZ)->(dbSkip())
	EndDo
			
	aAdd(aRet,{4,{STR0010,TFJ->TFJ_GRPLE,Posicione("SB1",1,xFilial("SB1")+TFJ->TFJ_GRPLE,"B1_DESC"),nVlrTotal,0}})
	
	If Select(cAliasTFW) > 0
		(cAliasTFW)->(dbCloseArea())
	EndIf

	If Select(cAliasTFX) > 0
		(cAliasTFX)->(dbCloseArea())
	EndIf

	If Select(cAliasTFY) > 0
		(cAliasTFY)->(dbCloseArea())
	EndIf

	If Select(cAliasTFZ) > 0
		(cAliasTFZ)->(dbCloseArea())
	EndIf				
			  
	TFJ->( DbSkip() )
		
End

TFJ->(DbCloseArea())

Return(aRet)


//------------------------------------------------------------------------------
/*/{Protheus.doc} At930GerMed

Função para geração das medições do contrato

@sample 	At930GerMed()

@param		nenhum
	
@return	Nil 
@author	Serviços
@since		04/11/2013       
@version	P11.9   
/*/
//------------------------------------------------------------------------------
Function At930GerMed(cAlias, nReg, nOpc)

Local lUpdOk    := If( nOpc == 2, At740AVerif(), .T. )
Local lPergunte := ( lUpdOk .And. ( nOpc == 3 .Or. Pergunte("TEC930",.T.) ) )
Local nOperacao := If(nOpc <> 3, MODEL_OPERATION_INSERT, MODEL_OPERATION_DELETE )  

Local cCodContrt := ' ' 
Local cContRevis := ' ' 

If lPergunte
	cCodContrt := IIf( nOpc == 3, TFV->TFV_CONTRT, MV_PAR01 )	
	cContRevis := Posicione("CN9",1,xFilial("CN9")+cCodContrt,"CN9_REVATU")

	If At930VldCont( cCodContrt, cContRevis )
		lMedExt := (nOpc == 2)		
		FWExecView(STR0002,"VIEWDEF.TECA930",nOperacao,/*oDlg*/,/*bCloseOnOk*/,/*bOk*/,/*nPercReducao*/) // "Geração"		
	EndIf
Endif

Return(Nil)


//------------------------------------------------------------------------------
/*/{Protheus.doc} At930VldCont

Função para geração das medições do contrato

@sample 	At930VldCont(cContrato)

@param		cContrato - Numero do contrato qual deseja validar
	
@return	Nil 
@author	Serviços
@since		04/11/2013       
@version	P11.9   
/*/
//------------------------------------------------------------------------------
Function At930VldCont( cContrato, cRevisao )

Local lRet := (Posicione("CN9",1,xFilial("CN9")+cContrato+cRevisao,"CN9_SITUAC") == "05")

If ! lRet
	 Help(" ", 1, "AT930VLDCONT")
EndIf

Return(lRet)


//------------------------------------------------------------------------------
/*/{Protheus.doc} InitDados
	
Inicializa as informações de status dos contratos

@sample 	InitDados()

@param  	oMdlGer, Objeto, objeto geral do model que será alterado

@return	Nil 
@author 	Serviços
@since		28/10/2013
@version	P11.90

/*/
//------------------------------------------------------------------------------
Static Function InitDados(oMdlGer)

Local oMdlTFV	:= oMdlGer:GetModel("TFVMASTER")
Local aSaveRows := {}
Local cRevCtr := ""

aSaveRows := FwSaveRows()
				
If oMdlGer:GetOperation() == 3

	cRevCtr := Posicione("CN9",1,xFilial("CN9")+MV_PAR01,"CN9_REVATU")
	 
	oMdlTFV:SetValue( "TFV_CONTRT", MV_PAR01  )
	oMdlTFV:SetValue( "TFV_REVISA", cRevCtr  )
	oMdlTFV:SetValue( "TFV_DTINI" , MV_PAR02  )
	oMdlTFV:SetValue( "TFV_DTFIM" , MV_PAR03  )
	oMdlTFV:SetValue( "TFV_DTAPUR", dDataBase )
		
	At930LoadMat()
	At930CaRH(MV_PAR01)
	At930LoEq(MV_PAR01)
	At930GridZZP(oMdlGer)
	At930TrgGer( 'TFLDETAIL', 'TFL_VALTOT', 'ZZPDETAIL', 'ZZP_VLRTOT', 4 )	
	
	
Else
		
	cRevCtr  := Posicione("CN9",1,xFilial("CN9")+oMdlTFV:GetValue("TFV_CONTRT"),"CN9_REVATU")	
	MV_PAR01 := oMdlTFV:GetValue("TFV_CONTRT")	
	MV_PAR02 := oMdlTFV:GetValue("TFV_DTINI")
	MV_PAR03 := oMdlTFV:GetValue("TFV_DTFIM")	
					
EndIf
	
FwRestRows( aSaveRows )

oMdlGer:GetModel("TFWDETAIL"):SetNoInsertLine(.T.)
oMdlGer:GetModel("TFWDETAIL"):SetNoDeleteLine(.T.)

oMdlGer:GetModel("TFXDETAIL"):SetNoInsertLine(.T.)
oMdlGer:GetModel("TFXDETAIL"):SetNoDeleteLine(.T.)

oMdlGer:GetModel("TFYDETAIL"):SetNoInsertLine(.T.)
oMdlGer:GetModel("TFYDETAIL"):SetNoDeleteLine(.T.)

oMdlGer:GetModel("TFIPRODUT"):SetNoInsertLine(.T.)
oMdlGer:GetModel("TFIPRODUT"):SetNoDeleteLine(.T.)
//oMdlGer:GetModel("TFIPRODUT"):SetNoUpdateLine(.T.)

oMdlGer:GetModel("TFLDETAIL"):SetNoInsertLine(.T.)
oMdlGer:GetModel("TFLDETAIL"):SetNoDeleteLine(.T.)
//oMdlGer:GetModel("TFLDETAIL"):SetNoUpdateLine(.T.)

oMdlGer:GetModel("TFZDETAIL"):SetNoInsertLine(.T.)
oMdlGer:GetModel("TFZDETAIL"):SetNoDeleteLine(.T.) 

Return(Nil)


//------------------------------------------------------------------------------
/*/{Protheus.doc} At930DetRH
	
Tela de detalhes das informações adicionais dos Recursos Humanos utilizados no contrato

@sample 	At930DetRH()

@return	Nil 
@author 	Serviços
@since		06/11/2013
@version	P11.90

/*/
//------------------------------------------------------------------------------
Static Function At930DetRH()

Local cAliasMat := GetNextAlias()

Local cTitulo	  := STR0012 // "Detalhe "

Local oOk					//Objeto Confirma
Local oTop 				//Objeto Panel
Local oMiddle
Local oSup1
Local oInf1
Local oSup2
Local oInf2
Local oBottom
Local oPanel
Local oDlgCmp

Local oFolder
Local aFolder	:= {STR0013,STR0014}  // "Horas" # "Horas Extras"

Local oListBox			//Grid campos Horas
Local oListBox2			//Grid campos Horas Extras
Local oListBox3			//Grid campos Horas Extras totalizador
Local aCmpDet	  := {}
Local aCmpHrE	  := {}
Local aCmpOsE   := {}
Local aRetDet   := {}
Local oModel	  := FWModelActive()
Local oModelTFW := oModel:GetModel("TFWDETAIL")

Local cIdApur   := ""

If oModelTFW:GetOperation() == 5 // Estorno da apuracao
	cIdApur := FwFldGet("TFV_CODIGO")
EndIf

cTitulo += STR0007 // "Recursos Humanos"

// Processamento de todos os dados do detalhe do recurso humano
aRetDet := At930QDetRH( MV_PAR01, MV_PAR02, MV_PAR03,; 
						  FwFldGet("TFW_CODTFF"), FwFldGet("TFW_CODTFL"), cIdApur )

aCmpDet := aRetDet[1][1] // O.S. Horas normais
aCmpOsE := aRetDet[1][2] // O.S. Horas extras
aCmpHrE := aRetDet[1][3] // Total hora extra por motivo

If Len(aCmpHrE) = 0
	aAdd(aCmpHrE, {"","","","",""})
EndIf

If Len(aCmpOsE) = 0
	aAdd(aCmpOsE, {"","","","","","","","","","","","","","","",""})
EndIf 

If !Empty(aCmpDet)

	//	Cria a tela para a pesquisa dos campos e define a area a ser utilizada na tela 
	Define MsDialog oDlgCmp TITLE cTitulo FROM 000, 000 To 600, 1100 Pixel		
	
	// Cria o panel as informaçoes do local e total
	@ 000, 000 MsPanel oTop Of oDlgCmp Size 000, 040 // Coordenada para o panel
	oTop:Align := CONTROL_ALIGN_TOP //Indica o preenchimento e alinhamento do panel (nao necessita das coordenadas)
		
	@ 005,005 SAY STR0015 OF oTop PIXEL SIZE 120,9  // "Contrato"
	@ 015,005 MsGet aCmpDet[1][09] OF oTop SIZE 60,10 PIXEL WHEN .F.
	@ 005,075 SAY STR0016 OF oTop PIXEL SIZE 120,9 // "Revisão"
	@ 015,075 MsGet aCmpDet[1][10] OF oTop SIZE 20,10 PIXEL WHEN .F.
	@ 005,105 SAY STR0004 OF oTop PIXEL SIZE 120,9 // "Local"
	@ 015,105 MsGet aCmpDet[1][11] OF oTop SIZE 40,10 PIXEL WHEN .F.
	@ 005,155 SAY STR0005 OF oTop PIXEL SIZE 120,9 // "Descrição"
	@ 015,155 MsGet aCmpDet[1][12] OF oTop SIZE 190,10 PIXEL WHEN .F.
	
	oFolder	:=	TFolder():New(0,0,aFolder,aFolder,oDlgCmp,,,,.T., , 354, 200) 
	oFolder:Align := CONTROL_ALIGN_ALLCLIENT
	
	@ 000, 000 MsPanel oSub1 Of oFolder:aDialogs[1] Size 000,040
	oSub1:Align := CONTROL_ALIGN_TOP
	
	@ 005,005 SAY STR0017 OF oSub1 PIXEL SIZE 60,9 // "Horas Normais:"
	@ 015,005 MsGet FWFLDGET("TFW_HORAN") OF oSub1 SIZE 60,10 PIXEL WHEN .F.
	
	@ 005,075 SAY STR0018 OF oSub1 PIXEL SIZE 60,9 // "Valor Hr Normal:"
	@ 015,075 MsGet FWFLDGET("TFW_VLHORN") OF oSub1 SIZE 60,10 PICTURE "@E 99,999,999.99" PIXEL WHEN .F.
	
	@ 005,145 SAY STR0019 OF oSub1 PIXEL SIZE 60,9 // "Horas Extras:"
	@ 015,145 MsGet FWFLDGET("TFW_HORAE") OF oSub1 SIZE 60,10 PIXEL WHEN .F.
	
	@ 005,215 SAY STR0020 OF oSub1 PIXEL SIZE 60,9 // "Valor Hr Extra"
	@ 015,215 MsGet FWFLDGET("TFW_VLHORE") OF oSub1 SIZE 60,10 PICTURE "@E 99,999,999.99" PIXEL WHEN .F. //FWFLDGET REALMENTE ATENDE?
	
	@ 050, 000 MsPanel oInf1 Of oFolder:aDialogs[1] Size 000,030
	oInf1:Align := CONTROL_ALIGN_ALLCLIENT
	
	// Criação do grid para o panel	
	oListBox := TWBrowse():New(000,000,000,000,,{STR0021,STR0022,STR0023,STR0024,STR0025,STR0026,STR0027,STR0028,; 
												      STR0029,STR0030},,oInf1,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
 													// "OS"#"Seq"#"Horas"#"Data Emissão"#"Data Chegada"#"Hora Chegada"#
 													//"Data Saída"#"Hora Saída"#"Cód. Atendente"#"Atendente"												      
												       	  
	oListBox:SetArray(aCmpDet) // Atrela os dados do grid com a matriz	
	oListBox:bLine := { ||{aCmpDet[oListBox:nAT][1],;
							  aCmpDet[oListBox:nAT][2],;
							  aCmpDet[oListBox:nAT][3],;
							  aCmpDet[oListBox:nAT][4],;
							  aCmpDet[oListBox:nAT][5],;
							  aCmpDet[oListBox:nAT][6],;
							  aCmpDet[oListBox:nAT][7],;
							  aCmpDet[oListBox:nAT][8],;
							  aCmpDet[oListBox:nAT][13],;
							  aCmpDet[oListBox:nAT][14]}} // Indica as linhas do grid	
	oListBox:Align := CONTROL_ALIGN_ALLCLIENT //Indica o preenchimento e alinhamento do browse
	
	@ 000, 000 MsPanel oSub2 Of oFolder:aDialogs[2] Size 000,100
	oSub2:Align := CONTROL_ALIGN_TOP
	
	// Criação do grid do totalizador de horas extas	
	oListBox3 := TWBrowse():New(000,000,000,000,,{STR0031,STR0032,STR0023,STR0054,STR0034},,oSub2,,,,,,,,,,,,.F.,,.T.,,.F.,,,) 	  
												      // "Motivo"#"Descrição"#"Horas"#"Valor Hora"#"Valor"
 													
	oListBox3:SetArray(aCmpHrE) // Atrela os dados do grid com a matriz
	oListBox3:bLine := { ||{aCmpHrE[oListBox3:nAT][1],;
							  aCmpHrE[oListBox3:nAT][2],;
							  aCmpHrE[oListBox3:nAT][3],;
							  aCmpHrE[oListBox3:nAT][4],;
							  aCmpHrE[oListBox3:nAT][5]}} // Indica as linhas do grid	
	oListBox3:Align := CONTROL_ALIGN_ALLCLIENT //Indica o preenchimento e alinhamento do browse

	@ 050, 000 MsPanel oInf2 Of oFolder:aDialogs[2] Size 000,030
	oInf2:Align := CONTROL_ALIGN_ALLCLIENT	
	
	// Criação do grid para o panel	
	oListBox2 := TWBrowse():New(000,000,000,000,,{ STR0021,STR0022,STR0031,STR0032,STR0023,STR0024,STR0025,STR0026,STR0027,STR0028,; 
												      STR0029,STR0030},,oInf2,,,,,,,,,,,,.F.,,.T.,,.F.,,,) 	  
												      // "OS"#"Seq"#"Horas"#"Data Emissão"#"Data Chegada"#"Hora Chegada"#
 													//"Data Saída"#"Hora Saída"#"Cód. Atendente"#"Atendente"
 													
	oListBox2:SetArray(aCmpOsE) // Atrela os dados do grid com a matriz
	oListBox2:bLine := { ||{aCmpOsE[oListBox2:nAT][1],;
							  aCmpOsE[oListBox2:nAT][2],;
							  aCmpOsE[oListBox2:nAT][3],;
							  aCmpOsE[oListBox2:nAT][4],;
							  aCmpOsE[oListBox2:nAT][5],;
							  aCmpOsE[oListBox2:nAT][6],;
							  aCmpOsE[oListBox2:nAT][7],;
							  aCmpOsE[oListBox2:nAT][8],;
							  aCmpOsE[oListBox2:nAT][9],;
							  aCmpOsE[oListBox2:nAT][10],;
							  aCmpOsE[oListBox2:nAT][15],;
							  aCmpOsE[oListBox2:nAT][16]}} // Indica as linhas do grid	
	oListBox2:Align := CONTROL_ALIGN_ALLCLIENT //Indica o preenchimento e alinhamento do browse
	
	// Cria o panel para o botao OK	
	@ 000, 000 MsPanel oBottom Of oDlgCmp Size 000, 012 // Corrdenada para o panel dos botoes (size)
	oBottom:Align := CONTROL_ALIGN_BOTTOM //Indica o preenchimento e alinhamento do panel (nao necessita das coordenadas)

	// Botao de acao OK	
	@ 000, 000 Button oOk Prompt STR0035  Of oBottom Size 030, 000 Pixel //"Ok"
	oOk:bAction := { || oDlgCmp:End() }
	oOk:Align   := CONTROL_ALIGN_RIGHT	
		
	// Ativa a tela exibindo conforme a coordenada
	Activate MsDialog oDlgCmp Centered
	
Else

	Help(" ", 1, "AT930DETRH")
	
EndIf

Return .T.

//------------------------------------------------------------------------------
/*/{Protheus.doc} At930DetMat
	
Tela de detalhes das informações adicionais dos materiais utilizados no contrato

@sample 	At930DetMat(nTipo,cCodRel)

@param  	nTipo   - 1 = Materiais de Implantacao / 2 = Materiais de Consumo
@param  	cCodRel - Codigo do relacionamento para levantamentos dos dados adicionais
			dos produtos.

@return	Nil 
@author 	Serviços
@since		06/11/2013
@version	P11.90

/*/
//------------------------------------------------------------------------------
Static Function At930DetMat(nTipo,cCodRel)

Local cAliasMat := GetNextAlias()
Local aCmpDet	  := {}
Local oModel    := FwModelActive()
Local cTitulo	  := STR0012 // "Detalhe "
Local cLocal	  := ""
Local cIdApur   := ""
Local cCodTFF   := ""
Local cWhereCob := ""
Local nTotalApu  

Local oListBox			//Grid campos
Local oOk					//Objeto Confirma
Local oTop 				//Objeto Panel
Local oMiddle
Local oBottom
Local oDlgCmp
Local cRevCtr := Posicione("CN9",1,xFilial("CN9")+MV_PAR01,"CN9_REVATU")

Default cCodRel := ""

If oModel:GetOperation() == 5 // Estorno da apuracao
	cIdApur := FwFldGet("TFV_CODIGO")
EndIf

If nTipo == 1 // Materiais de implantacao

	cLocal    := FwFldGet("TFX_LOCAL")	
	nTotalApu := FwFldGet("TFX_VLRAPU")
	cCodTFF   := FwFldGet("TFX_CODTFF")	
	cTitulo 	+= STR0008 // "Materiais de implantacao"
	
	If lMedExt
		cWhereCob := "%TFL.TFL_CONTRT = '" + MV_PAR01 + "' AND "
		cWhereCob += "TFL.TFL_CONREV = '" + cRevCtr + "' AND "
		cWhereCob += "TFG.TFG_COBCTR = '2' AND TFG.TFG_PRCVEN > 0%" 
	Else
		cWhereCob := "%TFF.TFF_CONTRT = '" + MV_PAR01 + "' AND "
		cWhereCob += "TFF.TFF_CONREV = '" + cRevCtr + "' AND " 
	 	cWhereCob += "TFG.TFG_COBCTR <> '2' %"
	EndIf
	
	BeginSql Alias cAliasMat
	
	SELECT 
		TFF.TFF_CONTRT CONTRT, TFF.TFF_CONREV CONREV,
		TFF.TFF_LOCAL LOCCONT, ABS.ABS_DESCRI DESCLOC,  
		TFS.TFS_DTAPON DTAPON, TFG.TFG_PRODUT PRODUT,
		SB1.B1_DESC DESCP, TFS.TFS_QUANT QUANT, TFG.TFG_PRCVEN PRCVEN,
		(TFS.TFS_QUANT * TFG.TFG_PRCVEN) VLR_TOTAL
	FROM 
		%table:TFS% TFS
	JOIN %table:TFG% TFG ON
		TFG.TFG_FILIAL = %xFilial:TFG% AND 
		TFS.TFS_CODTFG = TFG.TFG_COD AND
		TFG.%NotDel%
	LEFT JOIN %table:SB1% SB1 ON
		SB1.B1_FILIAL = %xFilial:SB1% AND 
		SB1.B1_COD = TFG.TFG_PRODUT AND 
		SB1.%NotDel%
	LEFT JOIN %table:TFF% TFF ON
		TFF.TFF_FILIAL = %xFilial:TFF% AND 
		TFF.TFF_COD = TFG.TFG_CODPAI   AND 
		TFF.TFF_COD = %Exp:cCodTFF%    AND
		TFF.%NotDel%
	LEFT JOIN %table:ABS% ABS ON
		ABS.ABS_FILIAL = %xFilial:ABS% AND 
		ABS.ABS_LOCAL = TFF.TFF_LOCAL AND 
		ABS.%NotDel%		
	LEFT JOIN %table:TFL% TFL ON 
		TFL.TFL_FILIAL = %xFilial:TFL%  AND 
		TFL.TFL_CODIGO = TFF.TFF_CODPAI AND 
		TFL.TFL_CONTRT = %Exp:MV_PAR01% AND 
		TFL.TFL_CONREV = %Exp:cRevCtr% 	AND 
		TFL.D_E_L_E_T_= ' '
	WHERE
		TFS.TFS_FILIAL = %xFilial:TFS%  			 AND
		RTrim(LTrim(TFS.TFS_ITAPUR))=%Exp:cIdApur% AND
		TFS.TFS_DTAPON >= %Exp:MV_PAR02% 			 AND
		TFS.TFS_DTAPON <= %Exp:MV_PAR03% 			 AND 
		TFF.TFF_LOCAL = %Exp:cLocal%				 AND			
		TFS.%NotDel%						 	  		 AND
		%Exp:cWhereCob%
	
	EndSql
	
ElseIf nTipo == 2 // Materiais de consumo
		
	cLocal    := FwFldGet("TFY_LOCAL")
	nTotalApu := FwFldGet("TFY_VLRAPU")
	cCodTFF   := FwFldGet("TFY_CODTFF")	
	cTitulo 	+= STR0009 // "Materiais de consumo"
	
	If lMedExt
		cWhereCob := "%TFL.TFL_CONTRT = '" + MV_PAR01 + "' AND "
		cWhereCob += "TFL.TFL_CONREV = '" + cRevCtr + "' AND "
		cWhereCob += "TFH.TFH_COBCTR = '2' AND TFH.TFH_PRCVEN > 0%" 
	Else
		cWhereCob := "%TFF.TFF_CONTRT = '" + MV_PAR01 + "' AND "
		cWhereCob += "TFF.TFF_CONREV = '" + cRevCtr + "' AND " 
 		cWhereCob += "TFH.TFH_COBCTR <> '2' %"
	EndIf
	
	BeginSql Alias cAliasMat
	
	SELECT
		TFF.TFF_CONTRT CONTRT, TFF.TFF_CONREV CONREV,
		TFF.TFF_LOCAL LOCCONT, ABS.ABS_DESCRI DESCLOC, 
		TFT.TFT_DTAPON DTAPON, TFH.TFH_PRODUT PRODUT,
		SB1.B1_DESC DESCP, TFT.TFT_QUANT QUANT, TFH.TFH_PRCVEN PRCVEN,
		(TFT.TFT_QUANT * TFH.TFH_PRCVEN) VLR_TOTAL
	FROM 
		%table:TFT% TFT
	JOIN %table:TFH% TFH ON
		TFH.TFH_FILIAL = %xFilial:TFH% AND 
		TFT.TFT_CODTFH = TFH.TFH_COD AND
		TFH.%NotDel%
	LEFT JOIN %table:SB1% SB1 ON
		SB1.B1_FILIAL = %xFilial:SB1% AND 
		SB1.B1_COD = TFH.TFH_PRODUT AND 
		SB1.%NotDel%
	LEFT JOIN %table:TFF% TFF ON
		TFF.TFF_FILIAL = %xFilial:TFF% AND 
		TFF.TFF_COD = TFH.TFH_CODPAI   AND 
		TFF.TFF_COD = %Exp:cCodTFF%    AND
		TFF.%NotDel%
	LEFT JOIN %table:ABS% ABS ON
		ABS.ABS_FILIAL = %xFilial:ABS% AND 
		ABS.ABS_LOCAL = TFF.TFF_LOCAL AND 
		ABS.%NotDel%
	LEFT JOIN %table:TFL% TFL ON 
		TFL.TFL_FILIAL = %xFilial:TFL%  AND 
		TFL.TFL_CODIGO = TFF.TFF_CODPAI AND 
		TFL.TFL_CONTRT = %Exp:MV_PAR01% AND 
		TFL.TFL_CONREV = %Exp:cRevCtr% 	AND 
		TFL.D_E_L_E_T_= ' '		
	WHERE
		TFT.TFT_FILIAL = %xFilial:TFT% 				 AND 
		RTrim(LTrim(TFT.TFT_ITAPUR))=%Exp:cIdApur% AND
		TFT.TFT_DTAPON >= %Exp:MV_PAR02% 			 AND
		TFT.TFT_DTAPON <= %Exp:MV_PAR03% 			 AND
		TFF.TFF_LOCAL = %Exp:cLocal%				 AND
		TFT.%NotDel%									 AND
		%Exp:cWhereCob%
		
	EndSql

EndIf 

(cAliasMat)->(dbGoTop())

While (cAliasMat)->(!Eof())		

	aAdd( aCmpDet, { StoD((cAliasMat)->DTAPON), (cAliasMat)->PRODUT,;
					   (cAliasMat)->DESCP,   (cAliasMat)->QUANT,;
					   (cAliasMat)->PRCVEN,  (cAliasMat)->VLR_TOTAL,;
					   (cAliasMat)->CONTRT,  (cAliasMat)->CONREV,;
					   (cAliasMat)->LOCCONT, (cAliasMat)->DESCLOC  } )
	
	(cAliasMat)->(dbSkip())
	
EndDo

If Len(aCmpDet) > 0

	//	Cria a tela para a pesquisa dos campos e define a area a ser utilizada na tela 
	Define MsDialog oDlgCmp TITLE cTitulo FROM 000, 000 To 450, 700 Pixel		
	
	// Cria o panel as informaçoes do local e total
	@ 000, 000 MsPanel oTop Of oDlgCmp Size 000, 070 // Coordenada para o panel
	oTop:Align := CONTROL_ALIGN_TOP //Indica o preenchimento e alinhamento do panel (nao necessita das coordenadas)
	
	@ 005,005 SAY STR0015 OF oTop PIXEL SIZE 120,9 // "Contrato"
	@ 015,005 MsGet aCmpDet[1][07] OF oTop SIZE 60,10 PIXEL WHEN .F.
	@ 005,075 SAY STR0016 OF oTop PIXEL SIZE 120,9 // "Revisão"
	@ 015,075 MsGet aCmpDet[1][08] OF oTop SIZE 20,10 PIXEL WHEN .F.
	@ 005,105 SAY STR0004 OF oTop PIXEL SIZE 120,9 // "Local"
	@ 015,105 MsGet aCmpDet[1][09] OF oTop SIZE 40,10 PIXEL WHEN .F.
	@ 005,155 SAY STR0005 OF oTop PIXEL SIZE 120,9 // "Descrição"
	@ 015,155 MsGet aCmpDet[1][10] OF oTop SIZE 190,10 PIXEL WHEN .F.
	
	@ 035,005 SAY STR0036 OF oTop PIXEL SIZE 120,9 // "Total apurado"
	@ 045,005 MsGet nTotalApu OF oTop SIZE 60,10 PICTURE "@E 99,999,999.99" PIXEL WHEN .F. 
			
	// Cria o panel o browse dos itens dos materiais
	@ 000, 000 MsPanel oMiddle Of oDlgCmp Size 000, 150 // Coordenada para o panel
	oMiddle:Align := CONTROL_ALIGN_ALLCLIENT //Indica o preenchimento e alinhamento do panel (nao necessita das coordenadas)	
		
	// Criação do grid para o panel	
	oListBox := TWBrowse():New(000,000,000,000,,{STR0037,STR0038,STR0005,STR0038,STR0040,;
													   STR0041},,oMiddle,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
												      //"Data"#"Produto"#"Descrição"#"Quant."#"Vlr.Unitario"#"Vlr.Total"	
												       	  
	oListBox:SetArray(aCmpDet) // Atrela os dados do grid com a matriz
	oListBox:bLine := { ||{aCmpDet[oListBox:nAT][1],;
							  aCmpDet[oListBox:nAT][2],;
							  aCmpDet[oListBox:nAT][3],;
							  aCmpDet[oListBox:nAT][4],;
							  aCmpDet[oListBox:nAT][5],;
							  aCmpDet[oListBox:nAT][6]}} // Indica as linhas do grid	
	oListBox:Align := CONTROL_ALIGN_ALLCLIENT //Indica o preenchimento e alinhamento do browse
	
	// Cria o panel para o botao OK	
	@ 000, 000 MsPanel oBottom Of oDlgCmp Size 000, 012 // Corrdenada para o panel dos botoes (size)
	oBottom:Align := CONTROL_ALIGN_BOTTOM //Indica o preenchimento e alinhamento do panel (nao necessita das coordenadas)
	
	// Botao de acao OK	
	@ 000, 000 Button oOk Prompt STR0035  Of oBottom Size 030, 000 Pixel //Ok
	oOk:bAction := { || oDlgCmp:End() }
	oOk:Align   := CONTROL_ALIGN_RIGHT	
		
	// Ativa a tela exibindo conforme a coordenada
	Activate MsDialog oDlgCmp Centered
	
Else
	
	Help(" ", 1, "AT930DETMAT")

EndIf
		
Return(Nil)

//------------------------------------------------------------------------------
/*/{Protheus.doc} At930DetLoc

Load das informações da tela de detalhes Locação de Equipamento

@sample 	At930DetLoc() 

@param		Nenhum
	
@return	ExpL	Nil

@since		22/11/2013
@author	Serviços       
@version	P11.9   
/*/
//------------------------------------------------------------------------------
Static Function At930DetLoc()

Local aCmpDet	  := {}
Local cTitulo	  := STR0012 // "Detalhe "
Local cAliasTEW := "TEW"
Local cLocalABS :=""
Local oListBox			//Grid campos
Local oOk					//Objeto Confirma
Local oTop 				//Objeto Panel
Local oMiddle
Local oBottom
Local oDlgCmp
Local cMotivo	:= ""
Local cQuery    := ''

cTitulo += STR0010 // "Locação de Equipamentos"
DbSelectArea("TEW")
DbsetOrder(1)	
cAliasTEW	:= GetNextAlias()
	cQuery		:= "SELECT TEW_MOTIVO, TEW_CODMV, TEW_PRODUT, TEW_DTRINI, TEW_DTRFIM, TEW_SUBSTI "
	cQuery		+= " FROM " + RetSQLName("TEW") + " TEW "
	cQuery		+= " WHERE TEW_CODEQU = '"+FWFLDGET("TFI_COD")+"' AND "
	cQuery		+= " TEW_FILIAL = '" + xFilial("TEW")+"' AND "		
	cQuery		+= " TEW.TEW_DTRINI <= '"+DTOS(FWFLDGET("TFV_DTFIM"))+"' AND "
	cQuery		+= " ( "
	cQuery		+= " (LTRIM(RTRIM(TEW.TEW_DTRFIM)) = ' ' OR TEW.TEW_DTRFIM >= '"+DTOS(FWFLDGET("TFV_DTINI"))+"') AND "
	cQuery		+= " (LTRIM(RTRIM(TEW.TEW_DTAMNT)) = ' ' OR TEW.TEW_DTAMNT >= '"+DTOS(FWFLDGET("TFV_DTINI"))+"') "
	cQuery		+= " ) AND "	
	cQuery		+= " TEW.D_E_L_E_T_ = ' ' "
	
	cQuery		:= ChangeQuery(cQuery)
	DbUseArea(.T., "TOPCONN",TcGenQry(,,cQuery), cAliasTEW, .T., .T.)
	
	TcSetField( cAliasTEW, 'TEW_DTRFIM', 'D', 8, 0 )
	TcSetField( cAliasTEW, 'TEW_DTRINI', 'D', 8, 0 )
	
While (cAliasTEW)->(!Eof())		
	If (cAliasTEW)->TEW_MOTIVO == "1"
		cMotivo:= "Substituição"//"Substituição"
	ElseIf (cAliasTEW)->TEW_MOTIVO == "2"
		cMotivo:= "Cancelamento"//"Cancelamento"
	Else
		cMotivo:=""
	EndIf
	aAdd( aCmpDet, { (cAliasTEW)->TEW_CODMV,	(cAliasTEW)->TEW_PRODUT,;
					   Posicione("SB1",1,xFilial("SB1")+(cAliasTEW)->TEW_PRODUT,"B1_DESC"),(cAliasTEW)->TEW_DTRINI,; 
					   (cAliasTEW)->TEW_DTRFIM,(cAliasTEW)->TEW_SUBSTI,; 
					   cMotivo })
					   
	(cAliasTEW)->(DbSkip())				
EndDo

If !Empty(aCmpDet)

	//	Cria a tela para a pesquisa dos campos e define a area a ser utilizada na tela 
	Define MsDialog oDlgCmp TITLE cTitulo FROM 000, 000 To 450, 700 Pixel		
	
	// Cria o panel as informaçoes do local e total
	@ 000, 000 MsPanel oTop Of oDlgCmp Size 000, 070 // Coordenada para o panel
	oTop:Align := CONTROL_ALIGN_TOP //Indica o preenchimento e alinhamento do panel (nao necessita das coordenadas)
	
	@ 005,005 SAY STR0015 OF oTop PIXEL SIZE 120,9 // "Contrato"
	@ 015,005 MsGet FWFLDGET("TFV_CONTRT") OF oTop SIZE 60,10 PIXEL WHEN .F.
	cLocalABS:= Posicione("TFL",1,xFilial("TFL")+FWFLDGET("TFZ_CODTFL"),"TFL_LOCAL")
	@ 005,105 SAY STR0004 OF oTop PIXEL SIZE 120,9 // "Local"
	@ 015,105 MsGet cLocalABS OF oTop SIZE 40,10 PIXEL WHEN .F.
	@ 005,155 SAY STR0005 OF oTop PIXEL SIZE 120,9 // "Descrição"
	@ 015,155 MsGet Posicione("ABS",1,xFilial("ABS")+cLocalABS,"ABS_DESCRI") OF oTop SIZE 190,10 PIXEL WHEN .F.
			
	// Cria o panel o browse dos itens dos materiais
	@ 000, 000 MsPanel oMiddle Of oDlgCmp Size 000, 150 // Coordenada para o panel
	oMiddle:Align := CONTROL_ALIGN_ALLCLIENT //Indica o preenchimento e alinhamento do panel (nao necessita das coordenadas)	
		
	// Criação do grid para o panel	
	oListBox := TWBrowse():New(000,000,000,000,,{STR0042,STR0038,STR0005,STR0043,;
												      STR0044,STR0045,STR0046},,oMiddle,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
												      //"Movimentações"#"Produto"#"Descrição"#"Data Inicial"#
												      //"Data Final"#"Substituto"#"Motivo da Substituição"												      
												       	  
	oListBox:SetArray(aCmpDet) // Atrela os dados do grid com a matriz
	oListBox:bLine := { ||{aCmpDet[oListBox:nAT][1],;
							  aCmpDet[oListBox:nAT][2],;//				 ,;
							  aCmpDet[oListBox:nAT][3],;
							  aCmpDet[oListBox:nAT][4],;
							  aCmpDet[oListBox:nAT][5],;
							  aCmpDet[oListBox:nAT][6],;
							  aCmpDet[oListBox:nAT][7]}} // Indica as linhas do grid	
	oListBox:Align := CONTROL_ALIGN_ALLCLIENT //Indica o preenchimento e alinhamento do browse
	
	// Cria o panel para o botao OK	
	@ 000, 000 MsPanel oBottom Of oDlgCmp Size 000, 012 // Corrdenada para o panel dos botoes (size)
	oBottom:Align := CONTROL_ALIGN_BOTTOM //Indica o preenchimento e alinhamento do panel (nao necessita das coordenadas)
	
	// Botao de acao OK	
	@ 000, 000 Button oOk Prompt STR0035  Of oBottom Size 030, 000 Pixel //Ok
	oOk:bAction := { || oDlgCmp:End() }
	oOk:Align   := CONTROL_ALIGN_RIGHT	
		
	// Ativa a tela exibindo conforme a coordenada
	Activate MsDialog oDlgCmp Centered
Else
	Help(" ", 1, "AT930DETMAT")
EndIf
	
Return(Nil)

//------------------------------------------------------------------------------
/*/{Protheus.doc} At930LoadMat
	
Carga de dados para os grid de materiais de implantação e consumo

@sample 	At930LoadMat()

@param  	Nenhum

@return	Nil 
@author 	Serviços
@since		07/11/2013
@version	P11.90

/*/
//------------------------------------------------------------------------------
Static Function At930LoadMat() 

Local cAliasIMI := GetNextAlias()
Local cAliasIMC := GetNextAlias()
Local oMdlAtivo := FwModelActive()
Local oMdlIMI	  := oMdlAtivo:GetModel("TFXDETAIL")
Local oMdlIMC	  := oMdlAtivo:GetModel("TFYDETAIL")
Local nDifDias  := 0
Local nDifCalc  := 0
Local nPerCalc  := 0
Local cWhereCob := ""
Local cRevCtr := Posicione("CN9",1,xFilial("CN9")+MV_PAR01,"CN9_REVATU")

If lMedExt
	cWhereCob := "%TFL.TFL_CONTRT = '" + MV_PAR01 + "' AND "
	cWhereCob += "TFL.TFL_CONREV = '" + cRevCtr + "' AND "
	cWhereCob += "TFG.TFG_COBCTR = '2' AND TFG.TFG_PRCVEN > 0%" 
Else
	cWhereCob := "%TFF.TFF_CONTRT = '" + MV_PAR01 + "' AND "
	cWhereCob += "TFF.TFF_CONREV = '" + cRevCtr + "' AND " 
 	cWhereCob += "TFG.TFG_COBCTR <> '2' %"
EndIf

//Diferença de dias para o calculo do valor do contrato
nDifDias := (MV_PAR03 - MV_PAR02) + 1	   

// Materiais de Implantação
BeginSql Alias cAliasIMI

	SELECT 
		TFL.TFL_CODIGO, TFL.TFL_LOCAL, ABS.ABS_DESCRI, TFG.TFG_PERINI, TFG.TFG_PERFIM,
 		SUM(TFG.TFG_VALDES) VAL_DSC, SUM(TFS.TFS_QUANT) QUANTIDADE, 
	 	(
	 		SELECT 
				SUM((TFG2.TFG_QTDVEN * (TFG2.TFG_PRCVEN - (TFG2.TFG_PRCVEN * TFG2.TFG_DESCON)/100))) 
			FROM %table:TFG% TFG2
			WHERE TFG2.TFG_FILIAL =  %xFilial:TFG% AND 
				TFG2.TFG_LOCAL = TFL.TFL_LOCAL AND 
				TFG2.TFG_CODPAI = TFF.TFF_COD AND
				TFG2.TFG_COD = TFG.TFG_COD AND
				TFG2.%NotDel%				
			GROUP BY TFG2.TFG_FILIAL,TFG2.TFG_LOCAL, TFG2.TFG_CODPAI
		) VLR_CONT,			
 		SUM(TFS.TFS_QUANT * (TFG.TFG_PRCVEN - (TFG.TFG_PRCVEN * TFG.TFG_DESCON)/100)) VLR_APU, TFF.TFF_COD,
 		TFG.TFG_PRODUT, 
 		
 		SB1.B1_DESC 
	FROM 
		%table:TFG% TFG		
	LEFT JOIN %table:TFS% TFS ON
		TFS.TFS_FILIAL = %xFilial:TFS% AND 
		TFS.TFS_CODTFG = TFG.TFG_COD AND 
		RTrim(LTrim(TFS.TFS_ITAPUR))=' '  AND 
		TFS.TFS_DTAPON >= %Exp:MV_PAR02% AND
		TFS.TFS_DTAPON <= %Exp:MV_PAR03% AND 
		TFS.%NotDel%
	LEFT JOIN %table:TFF% TFF ON
		TFF.TFF_FILIAL = %xFilial:TFF% AND 
		TFF.TFF_COD = TFG.TFG_CODPAI AND 
		TFF.%NotDel%
	LEFT JOIN %table:TFL% TFL ON
		TFL.TFL_FILIAL = %xFilial:TFL% AND 
		TFL.TFL_CODIGO = TFF.TFF_CODPAI AND 
		TFL.%NotDel%		
	LEFT JOIN %table:ABS% ABS ON
		ABS.ABS_FILIAL = %xFilial:ABS% AND 
		ABS.ABS_LOCAL = TFL.TFL_LOCAL AND 
		ABS.%NotDel%
	LEFT JOIN %table:SB1% SB1 ON
		SB1.B1_FILIAL = %xFilial:SB1% AND 
		SB1.B1_COD = TFG.TFG_PRODUT AND 
		SB1.%NotDel%		
	WHERE 
		TFG.TFG_FILIAL = %xFilial:TFG% AND
		TFG.%NotDel% AND 
		%Exp:cWhereCob%  
	GROUP BY 
		TFL.TFL_CODIGO, TFL.TFL_LOCAL, ABS.ABS_DESCRI, TFL.TFL_CODIGO, TFG.TFG_COD,  
 		TFG.TFG_PERINI, TFG.TFG_PERFIM, TFF.TFF_COD, TFF.TFF_PRODUT, TFG_PRODUT, SB1.B1_DESC		
			
EndSql

(cAliasIMI)->(dbGoTop())

While (cAliasIMI)->(!Eof())		
	
	nDifCalc := (StoD((cAliasIMI)->TFG_PERFIM) - StoD((cAliasIMI)->TFG_PERINI)) + 1
	 	
	If nDifCalc > nDifDias
	
		nPerCalc := (nDifDias / nDifCalc) * 100
		
		oMdlIMI:SetValue( "TFX_VLRCON", (((cAliasIMI)->VLR_CONT * nPerCalc) / 100) )	
		oMdlIMI:SetValue( "TFX_VLRMED", (((cAliasIMI)->VLR_CONT * nPerCalc) / 100) )		
	
	Else
		
		oMdlIMI:SetValue( "TFX_VLRCON", (cAliasIMI)->VLR_CONT )	
		oMdlIMI:SetValue( "TFX_VLRMED", (cAliasIMI)->VLR_CONT )		
					
	Endif
	
	oMdlIMI:SetValue( "TFX_LOCAL" , (cAliasIMI)->TFL_LOCAL  )
	oMdlIMI:SetValue( "TFX_DESCRI", (cAliasIMI)->ABS_DESCRI )
	oMdlIMI:SetValue( "TFX_CODTFL", (cAliasIMI)->TFL_CODIGO )		
	oMdlIMI:SetValue( "TFX_VLRAPU", (cAliasIMI)->VLR_APU    )
	
	oMdlIMI:SetValue( "TFX_CODTFF", (cAliasIMI)->TFF_COD	    )	
	oMdlIMI:SetValue( "TFX_PRODUT", (cAliasIMI)->TFG_PRODUT )							
	oMdlIMI:SetValue( "TFX_DSCPRO", (cAliasIMI)->B1_DESC    )
		
	(cAliasIMI)->(dbSkip())
	
	If (cAliasIMI)->(!Eof())
		oMdlIMI:AddLine()
	Endif 
	
EndDo

If lMedExt
	cWhereCob := "%TFL.TFL_CONTRT = '" + MV_PAR01 + "' AND "
	cWhereCob += "TFL.TFL_CONREV = '" + cRevCtr + "' AND "
	cWhereCob += "TFH.TFH_COBCTR = '2' AND TFH.TFH_PRCVEN > 0%" 
Else
	cWhereCob := "%TFF.TFF_CONTRT = '" + MV_PAR01 + "' AND "
	cWhereCob += "TFF.TFF_CONREV = '" + cRevCtr + "' AND " 
 	cWhereCob += "TFH.TFH_COBCTR <> '2' %"
EndIf

// Materiais de Consumo
BeginSql Alias cAliasIMC

	SELECT 
		TFL.TFL_CODIGO, TFL.TFL_LOCAL, ABS.ABS_DESCRI, TFH.TFH_PERINI,	TFH.TFH_PERFIM,
		SUM(TFH.TFH_VALDES) VAL_DSC, SUM(TFT.TFT_QUANT) QUANTIDADE,			
		(
			SELECT 
				SUM((TFH2.TFH_QTDVEN * (TFH2.TFH_PRCVEN - (TFH2.TFH_PRCVEN * TFH2.TFH_DESCON)/100))) 
			FROM %table:TFH% TFH2
			WHERE TFH2.TFH_FILIAL =  %xFilial:TFH% AND 
				TFH2.TFH_LOCAL = TFL.TFL_LOCAL AND 
				TFH2.TFH_CODPAI = TFF.TFF_COD AND
				TFH2.TFH_COD = TFH.TFH_COD AND
				TFH2.%NotDel%
			GROUP BY TFH2.TFH_FILIAL, TFH2.TFH_LOCAL, TFH2.TFH_CODPAI
		) VLR_CONT,						
		SUM(TFT.TFT_QUANT * (TFH.TFH_PRCVEN - (TFH.TFH_PRCVEN * TFH.TFH_DESCON)/100)) VLR_APU,
		TFF.TFF_COD, TFH.TFH_PRODUT, SB1.B1_DESC			 	
	FROM 
		%table:TFH% TFH
	LEFT JOIN %table:TFT% TFT ON
		TFT.TFT_FILIAL = %xFilial:TFT% AND 
		TFT.TFT_CODTFH = TFH.TFH_COD AND 
		RTrim(LTrim(TFT.TFT_ITAPUR))=' '  AND
		TFT.TFT_DTAPON >= %Exp:MV_PAR02% AND
		TFT.TFT_DTAPON <= %Exp:MV_PAR03% AND
		TFT.%NotDel%
	LEFT JOIN %table:TFF% TFF ON
		TFF.TFF_FILIAL = %xFilial:TFF% AND 
		TFF.TFF_COD = TFH.TFH_CODPAI AND 
		TFF.%NotDel%
	LEFT JOIN %table:TFL% TFL ON
		TFL.TFL_FILIAL = %xFilial:TFL% AND 
		TFL.TFL_CODIGO = TFF.TFF_CODPAI AND 
		TFL.%NotDel%		
	LEFT JOIN %table:ABS% ABS ON
		ABS.ABS_FILIAL = %xFilial:ABS% AND 
		ABS.ABS_LOCAL = TFL.TFL_LOCAL AND 
		ABS.%NotDel%
	LEFT JOIN %table:SB1% SB1 ON
		SB1.B1_FILIAL = %xFilial:SB1% AND 
		SB1.B1_COD = TFH.TFH_PRODUT AND 
		SB1.%NotDel%		
	WHERE
		TFH.TFH_FILIAL = %xFilial:TFH% AND
		TFH.%NotDel% AND
		%Exp:cWhereCob%  
	GROUP BY 
		TFL.TFL_CODIGO, TFL.TFL_LOCAL, ABS.ABS_DESCRI, TFL.TFL_CODIGO, TFH.TFH_COD, 
		TFH.TFH_PERINI, TFH.TFH_PERFIM, TFF.TFF_COD, TFF.TFF_PRODUT, TFH.TFH_PRODUT, SB1.B1_DESC
		
EndSql

(cAliasIMC)->(dbGoTop())

While (cAliasIMC)->(!Eof())		

	nDifCalc := StoD((cAliasIMC)->TFH_PERFIM) - StoD((cAliasIMC)->TFH_PERINI) + 1
	 	
	If nDifCalc > nDifDias
	
		nPerCalc := (nDifDias / nDifCalc) * 100
		
		oMdlIMC:SetValue( "TFY_VLRCON", (((cAliasIMC)->VLR_CONT * nPerCalc) / 100) )	
		oMdlIMC:SetValue( "TFY_VLRMED", (((cAliasIMC)->VLR_CONT * nPerCalc) / 100) )
	
	Else
		oMdlIMC:SetValue( "TFY_VLRCON", (cAliasIMC)->VLR_CONT )
		oMdlIMC:SetValue( "TFY_VLRMED", (cAliasIMC)->VLR_CONT )	
	EndIf

	oMdlIMC:SetValue( "TFY_LOCAL" , (cAliasIMC)->TFL_LOCAL  )
	oMdlIMC:SetValue( "TFY_DESCRI", (cAliasIMC)->ABS_DESCRI )
	oMdlIMC:SetValue( "TFY_CODTFL", (cAliasIMC)->TFL_CODIGO	)
	oMdlIMC:SetValue( "TFY_VLRAPU", (cAliasIMC)->VLR_APU		)
	
	oMdlIMC:SetValue( "TFY_CODTFF", (cAliasIMC)->TFF_COD	    )	
	oMdlIMC:SetValue( "TFY_PRODUT", (cAliasIMC)->TFH_PRODUT )						
	oMdlIMC:SetValue( "TFY_DSCPRO", (cAliasIMC)->B1_DESC    )
		
	(cAliasIMC)->(dbSkip())
	
	If (cAliasIMC)->(!Eof())
		oMdlIMC:AddLine()
	Endif 
	
EndDo

Return(Nil)



//------------------------------------------------------------------------------
/*/{Protheus.doc} At930CaRH

Load das informações da tela de Recursos Humanos

@sample 	At930CaRH() 

@param		cContrato - Contrato que será apurado
	
@return	ExpL	Nil

@since		22/11/2013
@author	Serviços       
@version	P11.9   
/*/
//------------------------------------------------------------------------------//
Static Function At930CaRH(cContrato)

Local aArea	  := GetArea()
Local cAliasAB9 := GetNextAlias()
Local cOperConc := if(Trim(Upper(TcGetDb())) $ "ORACLE,POSTGRES,DB2,INFORMIX","||","+")
Local cIdcABQ   := ""
Local oModel	  := FWModelActive()
Local oModelTFW := oModel:GetModel("TFWDETAIL")
Local aBusca	  := {}
Local lExiste   := .F.
Local nVlrHor	  := 0
Local nHorTot	  := 0
Local nDifDias  := 0
Local nDifCalc  := 0
Local nPerCalc  := 0
Local nTotal   := 0
Local nTotHora := 0
Local nVlrTot  := 0
Local cHora    := ""
Local cMinutos := ""
Local cRevCtr  := Posicione("CN9",1,xFilial("CN9")+MV_PAR01,"CN9_REVATU")
Local lFilTFF  := FindFunction("ExistFilTFF") .And. ExistFilTFF()

If Trim(Upper(TcGetDb())) $ "ORACLE,POSTGRES,DB2,INFORMIX"	
	
	//Calculo para horas
	cHora    := "(SUM(CAST(LEFT(ABR.ABR_TEMPO,2) AS INTEGER)) * 60)"
	
	//Calculo para minutos
	cMinutos := "SUM(CAST(RIGHT(ABR.ABR_TEMPO,2) AS INTEGER))" 
	
	cMod := "%Right( Concat( '00', Cast((" + cHora + "+" + cMinutos + ") / 60 as VarChar(2))),2)"
	cMod += " || ':' || "
	cMod += "Right( Concat( '00', Cast(Mod((" + cHora + "+" + cMinutos + "), 60) as VarChar(2))),2)%" 

Else

	//Calculo para horas
	cHora := "( Sum(datepart(hh,convert(varchar,ABR.ABR_TEMPO,108))) * 60 + " 
	cHora += "Sum(datepart(mi,convert(varchar,ABR.ABR_TEMPO,108))) ) / 60"
	
	//Calculos para os minutos
	cMinutos := "( Sum(datepart(hh,convert(varchar,ABR.ABR_TEMPO,108))) * 60 + " 
	cMinutos += "Sum(datepart(mi,convert(varchar,ABR.ABR_TEMPO,108))) ) % 60"

	//Horas formatadas
	cMod := "%Replicate('0', 2 - DataLength(LTrim(RTrim(Convert(Varchar, " + cHora + " ))))) + "
	cMod += "Convert(Varchar," + cHora + ") + ':' + "
 	cMod += "Replicate('0', 2 - DataLength(Ltrim(Rtrim(Convert(Varchar, " + cMinutos + "))))) + " 
	cMod += "Convert(Varchar," + cMinutos + ")%"	
	   
EndIF 

If lMedExt
	cWhereCob := "%TFL.TFL_CONTRT = '" + MV_PAR01 + "' AND "
	cWhereCob += "TFL.TFL_CONREV = '" + cRevCtr + "' AND "
	cWhereCob += "TFF.TFF_COBCTR = '2' AND TFF.TFF_PRCVEN > 0%" 
Else
	cWhereCob := "%TFF.TFF_CONTRT = '" + MV_PAR01 + "' AND "
	cWhereCob += "TFF.TFF_CONREV = '" + cRevCtr + "' AND " 
 	cWhereCob += "TFF.TFF_COBCTR <> '2' %"
EndIf

//		TFF.TFF_CONTRT = %Exp:MV_PAR01% AND
//		TFF.TFF_CONREV = %Exp:cRevCtr%  AND 

nDifDias := (MV_PAR03 - MV_PAR02) + 1	  

cIdcABQ := "%ABQ.ABQ_CONTRT" + cOperConc + "ABQ.ABQ_ITEM" + cOperConc + "ABQ.ABQ_ORIGEM%"

IF !lFilTFF

	//Levanatamento de apontamentos dos apontamentos efetuados
	BeginSql Alias cAliasAB9
		
		SELECT 
			TFL.TFL_CODIGO, TFL.TFL_LOCAL, ABS.ABS_DESCRI, TFF.TFF_COD, TFF.TFF_PRODUT, 
			SB1.B1_DESC, SUM(ABA.ABA_QUANT) TOT_HOR, ABQ.ABQ_TOTAL, TFF.TFF_QTDVEN, 
			TFF.TFF_PRCVEN, TFF.TFF_VALDES, TFF.TFF_PERINI, TFF.TFF_PERFIM,
			%Exp:cMod% TOT_HOREXT, TFU.TFU_VALOR, ABN.ABN_TIPO 
		FROM 
			%table:TFF% TFF
			
		LEFT JOIN %table:ABQ% ABQ ON 
			ABQ.ABQ_FILIAL = %xFilial:ABQ% AND 
			ABQ.ABQ_CODTFF = TFF.TFF_COD AND
			ABQ.%NotDel%
			
		LEFT JOIN %table:ABB% ABB ON
			ABB.ABB_FILIAL = %xFilial:ABB% AND 
			ABB.ABB_IDCFAL = ABQ.ABQ_CONTRT || ABQ.ABQ_ITEM || ABQ.ABQ_ORIGEM AND 
			ABB.ABB_CHEGOU = 'S' AND ABB.ABB_ATENDE = '1' AND 
			ABB.ABB_DTINI >= %Exp:MV_PAR02% AND 
			ABB.ABB_DTINI <= %Exp:MV_PAR03% AND 
			ABB.ABB_DTFIM >= %Exp:MV_PAR02% AND 
			ABB.ABB_DTFIM <= %Exp:MV_PAR03% AND 
			ABB.%NotDel%
			
		LEFT JOIN %table:AB9% AB9 ON 
			AB9.AB9_FILIAL = %xFilial:AB9% AND 
			AB9.AB9_ATAUT = ABB.ABB_CODIGO AND 
			AB9.AB9_NUMOS = ABB.ABB_CHAVE  AND
			RTrim(LTrim(AB9.AB9_ITAPUR))=' ' AND		 
			AB9.%NotDel%
			
		LEFT JOIN %table:ABA% ABA ON 
			ABA.ABA_FILIAL = %xFilial:ABA% AND
			ABA.ABA_NUMOS = AB9.AB9_NUMOS AND
			ABA.ABA_SEQ  =  AB9.AB9_SEQ AND
			ABA.ABA_CODTEC  =  ABB.ABB_CODTEC AND  
			ABA.%NotDel%
	
		LEFT JOIN %table:TFL% TFL ON
			TFL.TFL_FILIAL = %xFilial:TFL% AND 
			TFL.TFL_CODIGO = TFF.TFF_CODPAI AND 
			TFL.TFL_CONTRT = %Exp:MV_PAR01% AND 
			TFL.TFL_CONREV = %Exp:cRevCtr% AND 
			TFL.%NotDel%
			
		LEFT JOIN %table:ABS% ABS ON
			ABS.ABS_FILIAL = %xFilial:ABS% AND 
			ABS.ABS_LOCAL = TFL.TFL_LOCAL AND 
			ABS.%NotDel%
			
		LEFT JOIN %table:SB1% SB1 ON
	  		SB1.B1_FILIAL = %xFilial:SB1% AND 
	  		SB1.B1_COD = TFF.TFF_PRODUT AND 
	  		SB1.%NotDel% 
	  		
		LEFT JOIN %table:ABR% ABR ON
			ABR.ABR_FILIAL = %xFilial:ABR% AND 
			ABR.ABR_AGENDA = ABB.ABB_CODIGO AND
			ABR.ABR_DTINI >= %Exp:MV_PAR02% AND 
			ABR.ABR_DTFIM <= %Exp:MV_PAR03% AND
			ABR.%NotDel%
	
		LEFT JOIN %table:ABN% ABN ON
			ABN.ABN_FILIAL = %xFilial:ABN% AND 
			ABN.ABN_CODIGO = ABR.ABR_MOTIVO AND	
			ABN.ABN_TIPO = '04' 				AND 	 
			ABN.%NotDel%	 
			
		LEFT JOIN %table:TFU% TFU ON
			TFU.TFU_FILIAL = %xFilial:TFU%  AND
			TFU.TFU_CODTFF = TFF.TFF_COD    AND		 
			TFU.TFU_CODABN = ABR.ABR_MOTIVO AND		 
			TFU.%NotDel%  
			 		
		WHERE
			TFF.TFF_FILIAL = %xFilial:TFF% AND
			TFF.%NotDel%					   AND
			%Exp:cWhereCob% 		
		
		GROUP BY 
			TFL.TFL_CODIGO, TFL.TFL_LOCAL, ABS.ABS_DESCRI, TFF.TFF_COD, TFF.TFF_PRODUT, 
			SB1.B1_DESC, ABQ.ABQ_TOTAL, TFF.TFF_QTDVEN, TFF.TFF_PRCVEN, TFF.TFF_VALDES, 
			TFF.TFF_PERINI, TFF.TFF_PERFIM, TFU.TFU_VALOR, ABN.ABN_TIPO
			
		ORDER BY TFF_COD
			
	EndSql
ELSE
	//Levanatamento de apontamentos dos apontamentos efetuados
	BeginSql Alias cAliasAB9
		
		SELECT 
			TFL.TFL_CODIGO, TFL.TFL_LOCAL, ABS.ABS_DESCRI, TFF.TFF_COD, TFF.TFF_PRODUT, 
			SB1.B1_DESC, SUM(ABA.ABA_QUANT) TOT_HOR, ABQ.ABQ_TOTAL, TFF.TFF_QTDVEN, 
			TFF.TFF_PRCVEN, TFF.TFF_VALDES, TFF.TFF_PERINI, TFF.TFF_PERFIM,
			%Exp:cMod% TOT_HOREXT, TFU.TFU_VALOR, ABN.ABN_TIPO 
		FROM 
			%table:TFF% TFF
			
		LEFT JOIN %table:ABQ% ABQ ON 
			ABQ.ABQ_FILIAL = %xFilial:ABQ% AND
			ABQ.ABQ_FILTFF = TFF.TFF_FILIAL AND 
			ABQ.ABQ_CODTFF = TFF.TFF_COD AND
			ABQ.%NotDel%
			
		LEFT JOIN %table:ABB% ABB ON
			ABB.ABB_FILIAL = %xFilial:ABB% AND 
			ABB.ABB_IDCFAL = ABQ.ABQ_CONTRT || ABQ.ABQ_ITEM || ABQ.ABQ_ORIGEM AND 
			ABB.ABB_CHEGOU = 'S' AND ABB.ABB_ATENDE = '1' AND 
			ABB.ABB_DTINI >= %Exp:MV_PAR02% AND 
			ABB.ABB_DTINI <= %Exp:MV_PAR03% AND 
			ABB.ABB_DTFIM >= %Exp:MV_PAR02% AND 
			ABB.ABB_DTFIM <= %Exp:MV_PAR03% AND 
			ABB.%NotDel%
			
		LEFT JOIN %table:AB9% AB9 ON 
			AB9.AB9_FILIAL = %xFilial:AB9% AND 
			AB9.AB9_ATAUT = ABB.ABB_CODIGO AND 
			AB9.AB9_NUMOS = ABB.ABB_CHAVE  AND
			RTrim(LTrim(AB9.AB9_ITAPUR))=' ' AND		 
			AB9.%NotDel%
			
		LEFT JOIN %table:ABA% ABA ON 
			ABA.ABA_FILIAL = %xFilial:ABA% AND
			ABA.ABA_NUMOS = AB9.AB9_NUMOS AND
			ABA.ABA_SEQ  =  AB9.AB9_SEQ AND
			ABA.ABA_CODTEC  =  ABB.ABB_CODTEC AND  
			ABA.%NotDel%
	
		LEFT JOIN %table:TFL% TFL ON
			TFL.TFL_FILIAL = %xFilial:TFL% AND 
			TFL.TFL_CODIGO = TFF.TFF_CODPAI AND 
			TFL.TFL_CONTRT = %Exp:MV_PAR01% AND 
			TFL.TFL_CONREV = %Exp:cRevCtr% AND 
			TFL.%NotDel%
			
		LEFT JOIN %table:ABS% ABS ON
			ABS.ABS_FILIAL = %xFilial:ABS% AND 
			ABS.ABS_LOCAL = TFL.TFL_LOCAL AND 
			ABS.%NotDel%
			
		LEFT JOIN %table:SB1% SB1 ON
	  		SB1.B1_FILIAL = %xFilial:SB1% AND 
	  		SB1.B1_COD = TFF.TFF_PRODUT AND 
	  		SB1.%NotDel% 
	  		
		LEFT JOIN %table:ABR% ABR ON
			ABR.ABR_FILIAL = %xFilial:ABR% AND 
			ABR.ABR_AGENDA = ABB.ABB_CODIGO AND
			ABR.ABR_DTINI >= %Exp:MV_PAR02% AND 
			ABR.ABR_DTFIM <= %Exp:MV_PAR03% AND
			ABR.%NotDel%
	
		LEFT JOIN %table:ABN% ABN ON
			ABN.ABN_FILIAL = %xFilial:ABN% AND 
			ABN.ABN_CODIGO = ABR.ABR_MOTIVO AND	
			ABN.ABN_TIPO = '04' 				AND 	 
			ABN.%NotDel%	 
			
		LEFT JOIN %table:TFU% TFU ON
			TFU.TFU_FILIAL = %xFilial:TFU%  AND
			TFU.TFU_CODTFF = TFF.TFF_COD    AND		 
			TFU.TFU_CODABN = ABR.ABR_MOTIVO AND		 
			TFU.%NotDel%  
			 		
		WHERE
			TFF.TFF_FILIAL = %xFilial:TFF% AND
			TFF.%NotDel%					   AND
			%Exp:cWhereCob% 		
		
		GROUP BY 
			TFL.TFL_CODIGO, TFL.TFL_LOCAL, ABS.ABS_DESCRI, TFF.TFF_COD, TFF.TFF_PRODUT, 
			SB1.B1_DESC, ABQ.ABQ_TOTAL, TFF.TFF_QTDVEN, TFF.TFF_PRCVEN, TFF.TFF_VALDES, 
			TFF.TFF_PERINI, TFF.TFF_PERFIM, TFU.TFU_VALOR, ABN.ABN_TIPO
			
		ORDER BY TFF_COD
			
	EndSql
ENDIF

nTotHrE  := 0
nHorExt  := 0
nHorTotE := 0
nValHorE := 0
nTotal   := 0
nTotHora := 0
nVlrTot  := 0
nLinha   := 0
nValTHe  := 0
nValTHn  := 0
nTotHre  := 0

(cAliasAB9)->(dbGoTop())
  
While (cAliasAB9)->(!Eof())
 	   	
 	nTotHrE  := 0
 	nValHorE := 0
 	nHorTotE := 0
	nValTHe := 0
	nValHorE := 0
	 	
	aBusca := {}
	AAdd( aBusca, { "TFW_CODTFL", (cAliasAB9)->TFL_CODIGO } )
	AAdd( aBusca, { "TFW_CODTFF", (cAliasAB9)->TFF_COD    } )
	
	lExiste := oModelTFW:SeekLine( aBusca )
		
	If (cAliasAB9)->ABN_TIPO == "04"
		nTotHrN  := (cAliasAB9)->TOT_HOR - HoraToInt((cAliasAB9)->TOT_HOREXT)
	Else
		nTotHrN  := (cAliasAB9)->TOT_HOR
	EndIf
	
	nVlrCont := ((cAliasAB9)->TFF_PRCVEN - (cAliasAB9)->TFF_VALDES) * (cAliasAB9)->TFF_QTDVEN  
	nVlrHor  := nVlrCont / (cAliasAB9)->ABQ_TOTAL   
	nHorTot  := nTotHrN * nVlrHor
	
	If (cAliasAB9)->ABN_TIPO == "04"  
		If !Empty((cAliasAB9)->TFU_VALOR) // Campos de hora extra		
			nHorTotE  := HoraToInt((cAliasAB9)->TOT_HOREXT) * (cAliasAB9)->TFU_VALOR
		Else
			nHorTotE  := HoraToInt((cAliasAB9)->TOT_HOREXT) * nVlrHor		
		EndIf	
	EndIf
			
	If ! lExiste	
						
		 If nLinha > 0
 			oModelTFW:AddLine()
 		Else 
 			nLinha ++	
 		EndIf 
		
		nTotHora := (cAliasAB9)->TOT_HOR
		
		nHorExt  := HoraToInt((cAliasAB9)->TOT_HOREXT)
		 
		nValHorE := nHorTotE
		nVlrTot  := nHorTotE + nHorTot
		nValTHn  := nHorTot
		nValTHe  := nHorTotE		
		nTotHre  := nTotHrN			
				
	Else	
		
		nTotHora := oModelTFW:GetValue( "TFW_TOTHOR" ) + (cAliasAB9)->TOT_HOR
				
		nHorExt  := oModelTFW:GetValue( "TFW_HORAE"  ) + HoraToInt((cAliasAB9)->TOT_HOREXT)
		
		nValHorE := oModelTFW:GetValue( "TFW_VLREXT" ) + nHorTotE		
		nVlrTot  := oModelTFW:GetValue( "TFW_VLRAPU" ) + nHorTotE + nHorTot		
		nValTHn  := oModelTFW:GetValue( "TFW_VLHORN" ) + nHorTot
		nValTHe  := oModelTFW:GetValue( "TFW_VLHORE" ) + nHorTotE
		nTotHre  := oModelTFW:GetValue( "TFW_HORAN" ) + nTotHrN			
						
	Endif
		
	oModelTFW:SetValue( "TFW_CODTFL", (cAliasAB9)->TFL_CODIGO )
	oModelTFW:SetValue( "TFW_LOCAL" , (cAliasAB9)->TFL_LOCAL  )
	oModelTFW:SetValue( "TFW_DESCRI", (cAliasAB9)->ABS_DESCRI )	
	oModelTFW:SetValue( "TFW_HORAN" , nTotHre 	  			  )
	oModelTFW:SetValue( "TFW_VLHORN", nValTHn  	  			  )
	oModelTFW:SetValue( "TFW_HORAE" , nHorExt 				  )
	oModelTFW:SetValue( "TFW_VLHORE", nValTHe 				  ) 
	oModelTFW:SetValue( "TFW_VLRAPU", nVlrTot					  )
	oModelTFW:SetValue( "TFW_VLREXT", nValHorE  				  ) 
	oModelTFW:SetValue( "TFW_TOTHOR", nTotHora				  ) 
	oModelTFW:SetValue( "TFW_CODTFF", (cAliasAB9)->TFF_COD	  )	
	oModelTFW:SetValue( "TFW_PRODUT", (cAliasAB9)->TFF_PRODUT )						
	oModelTFW:SetValue( "TFW_DSCPRO", (cAliasAB9)->B1_DESC    )	
	 	
 	nDifCalc := StoD((cAliasAB9)->TFF_PERFIM) - StoD((cAliasAB9)->TFF_PERINI) + 1
	 	
	If nDifCalc > nDifDias
	
		nPerCalc := (nDifDias / nDifCalc) * 100
		
		oModelTFW:SetValue( "TFW_VLRCON", ((nVlrCont * nPerCalc) / 100) )	
		oModelTFW:SetValue( "TFW_VLRMED", ((nVlrCont * nPerCalc) / 100) )
		oModelTFW:SetValue( "TFW_VLRTOT", ((nVlrCont * nPerCalc) / 100) + nValHorE ) 
		
 	Else
 		oModelTFW:SetValue( "TFW_VLRCON", nVlrCont )
		oModelTFW:SetValue( "TFW_VLRMED", nVlrCont )
		oModelTFW:SetValue( "TFW_VLRTOT", nVlrCont + nValHorE )	 	
 	EndIf	
 	
 	(cAliasAB9)->(dbSkip()) 	
 	 
EndDo

RestArea(aArea)

Return(Nil)

//------------------------------------------------------------------------------
/*/{Protheus.doc} getVlrProp

Retorna o valor proporcional dentro de um periodo

@sample 	getVlrProp() 

@param		dIni - Data inicial para a primeira consistencia
@param		dFim - Data final para a primeira consistencia
@param		nVlr - Valor para a consistencia
@param		dParIni - Data inicial para a segunda consistencia
@param		dParFim - Data final para a segunda consistencia
	
@return	ExpL	Nil

@since		03/01/2014
@author		Serviços       
@version	P11.9   
/*/
//------------------------------------------------------------------------------//
Static Function getVlrProp(dIni, dFim, nVlr, dParIni, dParFim)
	Local nDifDias := (dParFim - dParIni) + 1	
	Local nDifCalc := 0//(dFim - dIni) + 1
	Local nRet := 0
	 	
	If valType(dIni) == "C"
		dIni := STOD(dINI)
	EndIf
	
	If ValType(dFim) == "C"
		dFim := STOD(dFim)
	EndIf
	
	nDifCalc := (dFim - dIni) + 1
	
	If nDifCalc > nDifDias
		nPerCalc := (nDifDias / nDifCalc) * 100
		nRet := (nVlr * nPerCalc)/100
	Else
		nRet := nVlr
	EndIf	

Return Round(nRet, 2)


//------------------------------------------------------------------------------
/*/{Protheus.doc} At930LoEq

Load das informações da tela de locação de Equipamentos

@sample 	At930LoEq() 

@param		cContrato - Contrato que será apurado
	
@return	ExpL	Nil

@since		22/11/2013
@author	Serviços       
@version	P11.9   
/*/
//------------------------------------------------------------------------------//
Static Function At930LoEq(cContrato)
Local aArea	:= GetArea()
Local aAreaTFI	
Local aAreaTEV
Local cAliasTFL	:=	GetNextAlias()
Local cAliasTFI	:=	GetNextAlias()
Local cAliasQry	:= GetNextAlias()
Local cAliasTFI2	:=	"TFI"
Local cAliasTEV	:=	"TEV"
Local cAliasTEW	:=  "TEW"
Local cCodTfi		:=	""
Local cQuery	:=	""
Local nExistMv :=0
Local nDisp	:= 0
Local nUso		:= 0
Local nMob		:= 0
Local nCont	:= 0

Local nX		:= 0
//Local nPos		:= 1
Local oModel	:= FWModelActive()
Local oModelTFL	:= oModel:GetModel("TFLDETAIL")
Local oModelTFI	:= oModel:GetModel("TFIPRODUT")
Local oModelTFZ	:= oModel:GetModel("TFZDETAIL")
Local aLocais	:= {}
Local aProdut	:= {{0,0}}
Local nTotDat	:= 0
Local nDiv		:= 0
Local nPosR	:= 0

Local aTEV := {}
Local aTFI := {}
Local aTFL := {}
Local nPOs := 0
Local nI := 0
Local nY := 0
Local nZ := 0


Local nContTFI := 0
Local nContTEV:= 0 
Local aQtdTFL := {}
Local aQtdTFI := {}
Local aEquip := {}
Local nPosEquip := 0
Local cRevCtr := Posicione("CN9",1,xFilial("CN9")+MV_PAR01,"CN9_REVATU")

BeginSql Alias cAliasQry
	
	SELECT 
		ABS.ABS_DESCRI,
		TFL.TFL_FILIAL,
		TFL.TFL_CODIGO,
		TFL.TFL_LOCAL,
		TFL.TFL_DTINI,
		TFL.TFL_DTFIM,
		TFL.TFL_CODPAI,
		TFI.TFI_FILIAL,
		TFI.TFI_COD,		
		TFI.TFI_PRODUT,
		TFI.TFI_PERINI,
		TFI.TFI_PERFIM,
		TEV.TEV_FILIAL,
		TEV.TEV_CODLOC,
		TEV.TEV_ITEM,		
		TEV.TEV_MODCOB,		
		TEV.TEV_QTDE,
		TEV.TEV_VLRUNI,
		(TEV.TEV_VLRUNI*TEV.TEV_QTDE) TEV_TOTAL
	FROM %table:TEV% TEV
			
	INNER JOIN %table:TFI% TFI ON
		TFI.TFI_FILIAL  = %xFilial:TFI% AND 
		TFI.TFI_COD = TEV.TEV_CODLOC AND  
		TFI.%NotDel% 		
	INNER JOIN %table:TFL% TFL ON
		TFL.TFL_FILIAL = %xFilial:TFL% AND 
		TFL.TFL_CODIGO = TFI.TFI_CODPAI AND
		TFL.%NotDel% 	
	LEFT JOIN %table:ABS% ABS  ON
		ABS.ABS_FILIAL = %xFilial:ABS% AND 
		ABS.ABS_LOCAL = TFL.TFL_LOCAL AND 
		ABS.%NotDel%  
	WHERE		
		TEV.TEV_FILIAL  = %xFilial:TEV% AND 
		TEV.%NotDel%	AND 		
		TFI.TFI_CONTRT = %Exp:MV_PAR01% AND 
		TFI.TFI_CONREV = %Exp:cRevCtr% AND
		TFI.TFI_PERINI <= %Exp:MV_PAR03% AND
		TFI.TFI_PERFIM >= %Exp:MV_PAR02%
EndSql 

nCalcDisp := 0
nCalcUso  := 0
nCalcMob  := 0

aEquip := getPerDisp(MV_PAR01, cRevCtr, MV_PAR02, MV_PAR03)

While (cAliasQry)->(!Eof())	 
		
	nPos := aScan(aTFL, {|x| x[_TFLCODIGO] == (cAliasQry)->TFL_CODIGO}) 
	If nPos == 0
		aAdd(aTFL, Array(_TFLPREV)) 
		aTfl[Len(aTFL)][_TFLFILIAL] := (cAliasQry)->TFL_FILIAL
		aTfl[Len(aTFL)][_TFLCODIGO] := (cAliasQry)->TFL_CODIGO
		aTfl[Len(aTFL)][_TFLLOCAL] := (cAliasQry)->TFL_LOCAL
		aTfl[Len(aTFL)][_TFLDTINI] := STOD((cAliasQry)->TFL_DTINI)
		aTfl[Len(aTFL)][_TFLDTFIM] := STOD((cAliasQry)->TFL_DTFIM)
		aTfl[Len(aTFL)][_TFLCODPAI] := (cAliasQry)->TFL_CODPAI
		aTfl[Len(aTFL)][_TFLDESC] := (cAliasQry)->ABS_DESCRI
		aTfl[Len(aTFL)][_TFLUSO] := 0
		aTfl[Len(aTFL)][_TFLDISP] := 0
		aTfl[Len(aTFL)][_TFLMOB] := 0
		aTfl[Len(aTFL)][_TFLTOTAL] := 0		
	EndIf
				
	nPos := aScan(aTFI, {|x| x[_TFICODIGO] == (cAliasQry)->TFI_COD})
	If nPos == 0
		aAdd(aTFI, Array(_TFIPREV))
		aTFI[Len(aTFI)][_TFIFILIAL] := (cAliasQry)->TFI_FILIAL 
		aTFI[Len(aTFI)][_TFICODIGO] := (cAliasQry)->TFI_COD
		aTFI[Len(aTFI)][_TFICODPAI] := (cAliasQry)->TFL_CODIGO
		aTFI[Len(aTFI)][_TFIPRODUT] := (cAliasQry)->TFI_PRODUT
		aTFI[Len(aTFI)][_TFIUSO] := 0
		aTFI[Len(aTFI)][_TFIDISP] := 0
		aTFI[Len(aTFI)][_TFIMOB] := 0
		aTFI[Len(aTFI)][_TFITOTAL] := 0		
	EndIf	
		
	aAdd(aTEV, Array(_TEVPREV))
	aTEV[Len(aTEV)][_TEVFILIAL] := (cAliasQry)->TEV_FILIAL
	aTEV[Len(aTEV)][_TEVCODLOC] := (cAliasQry)->TEV_CODLOC
	aTEV[Len(aTEV)][_TEVITEM] := (cAliasQry)->TEV_ITEM
	aTEV[Len(aTEV)][_TEVTOTAL] := (cAliasQry)->TEV_TOTAL
	aTEV[Len(aTEV)][_TEVMODCOB] := (cAliasQry)->TEV_MODCOB
	aTEV[Len(aTEV)][_TEVCODTFI] := (cAliasQry)->TFI_COD
	aTEV[Len(aTEV)][_TEVCODTFL] := (cAliasQry)->TFL_CODIGO
	aTEV[Len(aTEV)][_TEVQTDE] := GetVlrProp((cAliasQry)->TFI_PERINI, (cAliasQry)->TFI_PERFIM, (cAliasQry)->TEV_QTDE, MV_PAR02, MV_PAR03)	//TFZ_QTDE
	aTEV[Len(aTEV)][_TEVQTDEAPU] := 0
			
	If (cAliasQry)->TEV_MODCOB == "2"	
		nPosEquip := aScan(aEquip, {|x|x[1] == (cAliasQry)->TFI_COD})
		If nPosEquip > 0	
			aTEV[Len(aTEV)][_TEVQTDEAPU] :=  aEquip[nPosEquip][2]//Calcula valor da disponibilidade
		EndIf
	Else
		aTEV[Len(aTEV)][_TEVQTDEAPU] := aTEV[Len(aTEV)][_TEVQTDE]
	EndIf
		
	aTEV[Len(aTEV)][_TEVVLRUNI] := (cAliasQry)->TEV_VLRUNI	//TFZ_VLRUNI		
	
	(cAliasQry)->(dbSkip())

EndDo

For nI:= 1 To Len(aTFL)		
	If nI != 1
		oModelTFL:AddLine()
	EndIf

	oModel:LoadValue("TFLDETAIL", "TFL_FILIAL",  aTFL[nI][_TFLFILIAL]  )
	oModel:LoadValue("TFLDETAIL", "TFL_CODIGO",  aTFL[nI][_TFLCODIGO]  )
	oModel:SetValue("TFLDETAIL", "TFL_LOCAL",  aTFL[nI][_TFLLOCAL] )
	oModel:SetValue("TFLDETAIL", "TFL_DESLOC", aTFL[nI][_TFLDESC] )
	oModel:SetValue("TFLDETAIL", "TFL_DTINI",  aTFL[nI][_TFLDTINI] )
	oModel:SetValue("TFLDETAIL", "TFL_DTFIM",  aTFL[nI][_TFLDTFIM] )
	oModel:SetValue("TFLDETAIL", "TFL_CODPAI",  aTFL[nI][_TFLCODPAI] )		
	oModel:SetValue("TFLDETAIL", "TFL_DISP",  aTFL[nI][_TFLDISP] )
	oModel:SetValue("TFLDETAIL", "TFL_USO",  aTFL[nI][_TFLUSO] )
	oModel:SetValue("TFLDETAIL", "TFL_MOBILI",  aTFL[nI][_TFLMOB] )
	oModel:SetValue("TFLDETAIL", "TFL_VALTOT",  aTFL[nI][_TFLTOTAL] )
	
	aAdd(aQtdTfl, {aTFL[nI][_TFLCODIGO], .F.})
	
Next nI	

For nY:=1 To Len(aTFI)			
		
	oModelTFL:SeekLine({ {"TFL_CODIGO",aTFI[nY][_TFICODPAI]} })	
	
	nPos := aScan(aQtdTfl, {|x| x[1]==aTFI[nY][_TFICODPAI]})	
	If nPos > 0
		If aQtdTfl[nPos][2]
			oModelTFI:AddLine()
		Else
			aQtdTfl[nPos][2] := .T.			
		EndIf
	EndIf	
							
	oModel:LoadValue("TFIPRODUT", "TFI_FILIAL", aTFI[nY][_TFIFILIAL])
	oModel:SetValue("TFIPRODUT", "TFI_PRODUT", aTFI[nY][_TFIPRODUT])
	oModel:SetValue("TFIPRODUT", "TFI_CODPAI", aTFI[nY][_TFICODPAI])
	oModel:LoadValue("TFIPRODUT", "TFI_COD", aTFI[nY][_TFICODIGO])
	oModel:SetValue("TFIPRODUT", "TFI_DISP",  aTFI[nY][_TFIDISP])
	oModel:SetValue("TFIPRODUT", "TFI_USO",  aTFI[nY][_TFIUSO])
	oModel:SetValue("TFIPRODUT", "TFI_MOBILI",  aTFI[nY][_TFIMOB])
	
	aAdd(aQtdTfi, {aTFI[nY][_TFICODIGO], .F.})	
	
Next nY

For nZ:=1 To Len(aTEV)		
	If oModelTFL:SeekLine({ {"TFL_CODIGO",aTEV[nZ][_TEVCODTFL]} })
		If oModelTFI:SeekLine({ {"TFI_COD",aTEV[nZ][_TEVCODTFI]},{"TFI_CODPAI",aTEV[nZ][_TEVCODTFL]} })	
			
			nPos := aScan(aQtdTfi, {|x| x[1]==aTEV[nZ][_TEVCODTFI]})	
			If nPos > 0
				If aQtdTfi[nPos][2]
					oModelTFZ:AddLine()
				Else
					aQtdTfi[nPos][2] := .T.			
				EndIf
			EndIf
				
			oModel:LoadValue("TFZDETAIL", "TFZ_LOCAL",		oModel:GetModel( "TFLDETAIL" ):GetValue( "TFL_LOCAL" ))
			oModel:LoadValue("TFZDETAIL", "TFZ_DESCRI",	oModel:GetModel( "TFLDETAIL" ):GetValue( "TFL_DESLOC" ))
			oModel:LoadValue("TFZDETAIL", "TFZ_CODTFL", 	oModel:GetModel( "TFLDETAIL" ):GetValue( "TFL_CODIGO" ) )			
			oModel:LoadValue("TFZDETAIL", "TFZ_CODTFI",  	aTEV[nZ][_TEVCODTFI] )
			oModel:LoadValue("TFZDETAIL", "TFZ_CODTEV",  	aTEV[nZ][_TEVITEM] )
			oModel:LoadValue("TFZDETAIL", "TFZ_QTDE",		aTEV[nZ][_TEVQTDE])			
			oModel:LoadValue("TFZDETAIL", "TFZ_VLRUNI", 	aTEV[nZ][_TEVVLRUNI])			
			oModel:LoadValue("TFZDETAIL", "TFZ_TOTAL", 	aTEV[nZ][_TEVQTDEAPU]*aTEV[nZ][_TEVVLRUNI] )
			oModel:LoadValue("TFZDETAIL", "TFZ_QTDAPU", 	aTEV[nZ][_TEVQTDEAPU] )	
			oModel:LoadValue("TFZDETAIL", "TFZ_MODCOB", 	aTEV[nZ][_TEVMODCOB] )
			oModel:LoadValue("TFZDETAIL", "TFZ_APURAC", 	oModel:GetModel( "TFVMASTER" ):GetValue( "TFV_CODIGO" ) )
			
			
			Do Case//Totaliza valores de acordo com o modo de cobrança
				Case aTEV[nZ][_TEVMODCOB] == "1"//Uso					
					oModel:LoadValue("TFLDETAIL", "TFL_USO", oModel:GetModel( "TFLDETAIL" ):GetValue("TFL_USO")+aTEV[nZ][_TEVQTDEAPU]*aTEV[nZ][_TEVVLRUNI])
					oModel:LoadValue("TFIPRODUT", "TFI_USO", oModel:GetModel( "TFIPRODUT" ):GetValue("TFI_USO")+aTEV[nZ][_TEVQTDEAPU]*aTEV[nZ][_TEVVLRUNI])			
				Case aTEV[nZ][_TEVMODCOB] == "2"//Disponibilizada					
					oModel:LoadValue("TFLDETAIL", "TFL_DISP", oModel:GetModel( "TFLDETAIL" ):GetValue("TFL_DISP")+aTEV[nZ][_TEVQTDEAPU]*aTEV[nZ][_TEVVLRUNI])
					oModel:LoadValue("TFIPRODUT", "TFI_DISP", oModel:GetModel( "TFIPRODUT" ):GetValue("TFI_DISP")+aTEV[nZ][_TEVQTDEAPU]*aTEV[nZ][_TEVVLRUNI])					
				Case aTEV[nZ][_TEVMODCOB] == "3"//Mobilização					
					oModel:LoadValue("TFLDETAIL", "TFL_MOBILI", oModel:GetModel( "TFLDETAIL" ):GetValue("TFL_MOBILI")+aTEV[nZ][_TEVQTDEAPU]*aTEV[nZ][_TEVVLRUNI])
					oModel:LoadValue("TFIPRODUT", "TFI_MOBILI", oModel:GetModel( "TFIPRODUT" ):GetValue("TFI_MOBILI")+aTEV[nZ][_TEVQTDEAPU]*aTEV[nZ][_TEVVLRUNI])					
			EndCase
			
			oModel:LoadValue("TFLDETAIL", "TFL_VALTOT", oModel:GetModel( "TFLDETAIL" ):GetValue("TFL_VALTOT")+aTEV[nZ][_TEVQTDEAPU]*aTEV[nZ][_TEVVLRUNI])
										
		EndIf
	EndIf	
Next nZ

oModelTFL:GoLine(1)
oModelTFI:GoLine(1)
oModelTFZ:GoLine(1)

RestArea(aArea)

Return .T.

//------------------------------------------------------------------------------
/*/{Protheus.doc} getPerDisp
	
@since 06/01/2014
@version 11.9
		
@param cContrt, character
@param cRevisa, character
@param dDtIni, Date
@param dDtFim, Date

@return aEquip, Array com equipamento e quantidade de dias utilizados para disponibilidade

@description

Recupera estrutura de dados com quantidade de dias dos equipamentos locados 
/*/
//------------------------------------------------------------------------------//
Static Function getPerDisp(cContrt, cRevisa, dDtIni, dDtFim)

Local cAliasTEW := GetNextAlias()
Local aArea := GetArea()
Local aEquip := {}
Local nPos := 0
Local dIni := STOD("")
Local dFim := STOD("")
        
BeginSql Alias cAliasTEW
	SELECT 
		TFI.TFI_COD,
		TEW.TEW_DTRINI, 
		TEW.TEW_DTRFIM, 
		TEW.TEW_DTAMNT
	FROM  %table:TEW% TEW
	INNER JOIN %table:TFI% TFI ON
		TFI.TFI_FILIAL = %xFilial:TFI% AND 
		TFI.TFI_COD = TEW.TEW_CODEQU AND
		TFI.%NotDel%
	WHERE TEW.TEW_FILIAL = %xFilial:TEW% AND
		TEW.%NotDel% AND 
		TFI.TFI_CONTRT = %Exp:cContrt% AND
		TFI.TFI_CONREV = %Exp:cRevisa% AND
		TEW.TEW_DTRINI <> ' '
       AND ( 
			( TEW.TEW_DTRINI BETWEEN %Exp:dDtIni% AND %Exp:dDtFim% )
			OR 
			( TEW.TEW_MOTIVO <> ' '
				AND LTRIM(RTRIM(TEW.TEW_DTAMNT)) <> ' ' 
				AND TEW.TEW_DTAMNT BETWEEN %Exp:dDtIni% AND %Exp:dDtFim% )
			OR
			( TEW.TEW_MOTIVO = ' '
				AND LTRIM(RTRIM(TEW.TEW_DTRFIM)) <> ' ' 
				AND LTRIM(RTRIM(TEW.TEW_DTAMNT)) = ' ' 
				AND TEW.TEW_DTRFIM BETWEEN %Exp:dDtIni% AND %Exp:dDtFim% )
			OR
			( TEW.TEW_DTRINI < %Exp:dDtIni% AND 
				( 
					( TEW.TEW_MOTIVO <> ' ' AND ( LTRIM(RTRIM(TEW.TEW_DTAMNT))=' ' OR TEW.TEW_DTAMNT > %Exp:dDtFim% ) )
					OR
					( TEW.TEW_MOTIVO = ' ' AND ( LTRIM(RTRIM(TEW.TEW_DTRFIM))=' ' OR TEW.TEW_DTRFIM > %Exp:dDtFim% ) )
				)
			)
		)
		
	ORDER BY TFI.TFI_COD
EndSql

While (cAliasTEW)->(!EOF())
	If (cAliasTEW)->TEW_DTRINI >= DtoS(dDtIni)
		dIni:= StoD((cAliasTEW)->TEW_DTRINI)
	Else
		dIni := dDtIni
	EndIf
	
	If !Empty((cAliasTEW)->TEW_DTRFIM)
		If (cAliasTEW)->TEW_DTRFIM < DToS(dDtFim)
			dFim := StoD((cAliasTEW)->TEW_DTRFIM)			
		Else
			dFim := dDtFim
		EndIf 			
	ElseIf !Empty((cAliasTEW)->TEW_DTAMNT)
		If (cAliasTEW)->TEW_DTAMNT < DToS(dDtFim)
			dFim := StoD((cAliasTEW)->TEW_DTAMNT)			
		Else
			dFim := dDtFim
		EndIf 	
		 
	Else
		dFim := dDtFim 
	EndIf
	
	nPos := aScan(aEquip, {|x| x[1] ==(cAliasTEW)->TFI_COD})
	If nPos > 0		
		aEquip[nPos][2]+= (dFim-dIni)+1
	Else
		aAdd(aEquip, {(cAliasTEW)->TFI_COD, (dFim-dIni)+1})	
	EndIf

	(cAliasTEW)->(DbSkip())
End

 RestArea(aArea)      
           

Return aEquip

//------------------------------------------------------------------------------
/*/{Protheus.doc} At930GatQdt

Quatilho para quantidade total da TFZ

@sample 	At930GatQdt() 

@param		Nenhum
	
@return	ExpL	nQntAtu - Quantidade Atual

@since		22/11/2013
@author	Serviços       
@version	P11.9   
/*/
//------------------------------------------------------------------------------//
Function At930GatQdt()
Local oModel		:= FWModelActive()
Local oModelTFL	:= oModel:GetModel("TFLDETAIL")
Local nVlrAtu	:= 	0
Local nVlrAnt	:=	oModel:GetModel( "TFZDETAIL" ):GetValue( "TFZ_TOTAL" )
Local nVlTot	:=0
Local nVlTotAnt:=0
Local nVlrTFI := 0
Local nVlrTFL := 0

nVlrAtu := oModel:GetModel("TFZDETAIL"):GetValue("TFZ_QTDAPU")*oModel:GetModel("TFZDETAIL"):GetValue("TFZ_VLRUNI")
oModel:SetValue("TFZDETAIL", "TFZ_TOTAL", nVlrAtu)

nVlTotAnt := oModel:GetValue("TFLDETAIL", "TFL_USO") + oModel:GetValue("TFLDETAIL", "TFL_DISP") + oModel:GetValue("TFLDETAIL", "TFL_MOBILI")

//Atualiza grid TEV TFI TFL
Do Case//Totaliza valores de acordo com o modo de cobrança
Case oModel:GetValue("TFZDETAIL", "TFZ_MODCOB") == "1"//Uso	

	nVlrTFI := oModel:GetValue("TFIPRODUT", "TFI_USO") - nVlrAnt + nVlrAtu
	oModel:LoadValue("TFIPRODUT", "TFI_USO", nVlrTFI)
	
	nVlrTFL := oModel:GetValue("TFLDETAIL", "TFL_USO") - nVlrAnt + nVlrAtu
	oModel:LoadValue("TFLDETAIL", "TFL_USO", nVlrTFL)
								
Case oModel:GetValue("TFZDETAIL", "TFZ_MODCOB") == "2"//Disponibilidade

	nVlrTFI := oModel:GetValue("TFIPRODUT", "TFI_DISP") - nVlrAnt + nVlrAtu
	oModel:LoadValue("TFIPRODUT", "TFI_DISP", nVlrTFI)
	
	nVlrTFL := oModel:GetValue("TFLDETAIL", "TFL_DISP") - nVlrAnt + nVlrAtu	
	oModel:LoadValue("TFLDETAIL", "TFL_DISP", nVlrTFL)
	
Case oModel:GetValue("TFZDETAIL", "TFZ_MODCOB") == "3"//Mobilização

	nVlrTFI := oModel:GetValue("TFIPRODUT", "TFI_MOBILI") - nVlrAnt + nVlrAtu
	oModel:LoadValue("TFIPRODUT", "TFI_MOBILI", nVlrTFI)
	
	nVlrTFL := oModel:GetValue("TFLDETAIL", "TFL_MOBILI") - nVlrAnt + nVlrAtu
	oModel:LoadValue("TFLDETAIL", "TFL_MOBILI", nVlrTFL)
	
EndCase

//Atualiza Total TFL
nVlTot := oModel:GetValue("TFLDETAIL", "TFL_USO") + oModel:GetValue("TFLDETAIL", "TFL_DISP") + oModel:GetValue("TFLDETAIL", "TFL_MOBILI")

oModelTFL:LoadValue("TFL_VALTOT", oModel:GetValue("TFLDETAIL", "TFL_VALTOT")-nVlTotAnt + nVlTot)

At930TrgGer( 'TFLDETAIL', 'TFL_VALTOT', 'ZZPDETAIL', 'ZZP_VLRTOT', 4 )

Return (0)


//-------------------------------------------------------------------
/*/{Protheus.doc} LoadStruZZP
Realiza a criação de campos para um model específico para totalizar
Será responsável pelos campos de atualização dos Totalizadores

@author Serviços
@since 19/11/2013
@version P11.9
@params
	oPar1  --> Objeto com a estrutura dos dados para alteração
		a passagem deve ocorrer por parametro
	lPar1  --> indica qual tipo de estrutura carregar
		-----> .T. = Model (Default)
		-----> .F. = View
/*/
//-------------------------------------------------------------------
Static Function LoadStruZZP( oStruct, lView )

Default lView := .F.

If ! lView
	oStruct:AddField( ;
						STR0047  		, ;               // [01] Titulo do campo # "Apuração"
						STR0047	, ;               // [02] ToolTip do campo # "Apuração"
						"ZZP_APU"     			, ;               // [03] Id do Field
						"C"                  		, ;            	  // [04] Tipo do campo
						25		          	 		, ;               // [05] Tamanho do campo
						0			            	, ;               // [06] Decimal do campo
						/*NIL*/                     , ;               // [07] Code-block de validação do campo
						/*NIL*/                     , ;               // [08] Code-block de validação When do campo
						/*NIL*/ 					, ;         	  // [09] Lista de valores permitido do campo
						/*.F.*/     				, ;               // [10] Indica se o campo tem preenchimento obrigatório
						/*NIL*/                     , ;               // [11] Code-block de inicializacao do campo
						/*.F.*/                     , ;               // [12] Indica se trata-se de um campo chave
						.T.							, ;               // [13] Indica se o campo pode receber valor em uma operação de update.
						/*.F.*/     )                 				  // [14] Indica se o campo é virtual
		
	oStruct:AddField( ;
						STR0006	, ;               // [01] Titulo do campo # "Grupo de faturamento"
						STR0006	, ;               // [02] ToolTip do campo # "Grupo de faturamento"
						"ZZP_GRPFAT"     			, ;               // [03] Id do Field
						"C"                  	, ;            	  // [04] Tipo do campo
						TamSX3("B1_COD")[1]		, ;               // [05] Tamanho do campo
						0			            	, ;               // [06] Decimal do campo
						/*NIL*/                     , ;               // [07] Code-block de validação do campo
						/*NIL*/                     , ;               // [08] Code-block de validação When do campo
						/*NIL*/ 					, ;         	  // [09] Lista de valores permitido do campo
						/*.F.*/     				, ;               // [10] Indica se o campo tem preenchimento obrigatório
						/*NIL*/                     , ;               // [11] Code-block de inicializacao do campo
						/*.F.*/                     , ;               // [12] Indica se trata-se de um campo chave
						.T.							, ;               // [13] Indica se o campo pode receber valor em uma operação de update.
						/*.F.*/     )                 				  // [14] Indica se o campo é virtual
	
	oStruct:AddField( ;
						STR0005	, ;               // [01] Titulo do campo # "Descrição"
						STR0005	, ;               // [02] ToolTip do campo # "Descrição"
						"ZZP_DESC"     			, ;               // [03] Id do Field
						"C"                  	, ;            	  // [04] Tipo do campo
						TamSX3("B1_DESC")[1]		, ;               // [05] Tamanho do campo
						0			            	, ;               // [06] Decimal do campo
						/*NIL*/                     , ;               // [07] Code-block de validação do campo
						/*NIL*/                     , ;               // [08] Code-block de validação When do campo
						/*NIL*/ 					, ;         	  // [09] Lista de valores permitido do campo
						/*.F.*/     				, ;               // [10] Indica se o campo tem preenchimento obrigatório
						/*NIL*/                     , ;               // [11] Code-block de inicializacao do campo
						/*.F.*/                     , ;               // [12] Indica se trata-se de um campo chave
						.T.							, ;               // [13] Indica se o campo pode receber valor em uma operação de update.
						/*.F.*/     )                 				  // [14] Indica se o campo é virtual
						
	oStruct:AddField( ;
						STR0034	, ;               // [01] Titulo do campo # "Valor"
						STR0034	, ;               // [02] ToolTip do campo  # "Valor"
						"ZZP_VLRTOT"     			, ;               // [03] Id do Field
						"N"                  	, ;            	  // [04] Tipo do campo
						14		, ;               // [05] Tamanho do campo
						2			            	, ;               // [06] Decimal do campo
						/*NIL*/                     , ;               // [07] Code-block de validação do campo
						/*NIL*/                     , ;               // [08] Code-block de validação When do campo
						/*NIL*/ 					, ;         	  // [09] Lista de valores permitido do campo
						/*.F.*/     				, ;               // [10] Indica se o campo tem preenchimento obrigatório
						/*NIL*/                     , ;               // [11] Code-block de inicializacao do campo
						/*.F.*/                     , ;               // [12] Indica se trata-se de um campo chave
						.T.							, ;               // [13] Indica se o campo pode receber valor em uma operação de update.
						/*.F.*/     )                 				  // [14] Indica se o campo é virtual
						
	oStruct:AddField( ;
						STR0048	, ;               // [01] Titulo do campo # "Excedente"
						STR0048	, ;               // [02] ToolTip do campo # "Excedente"
						"ZZP_VLREXT"     			, ;               // [03] Id do Field
						"N"                  	, ;            	  // [04] Tipo do campo
						14		, ;               // [05] Tamanho do campo
						2			            	, ;               // [06] Decimal do campo
						/*NIL*/                     , ;               // [07] Code-block de validação do campo
						/*NIL*/                     , ;               // [08] Code-block de validação When do campo
						/*NIL*/ 					, ;         	  // [09] Lista de valores permitido do campo
						/*.F.*/     				, ;               // [10] Indica se o campo tem preenchimento obrigatório
						/*NIL*/                     , ;               // [11] Code-block de inicializacao do campo
						/*.F.*/                     , ;               // [12] Indica se trata-se de um campo chave
						.T.							, ;               // [13] Indica se o campo pode receber valor em uma operação de update.
						/*.F.*/     )                 				  // [14] Indica se o campo é virtual
						
Else

	oStruct:AddField( ;
						"ZZP_APU"   			 	, ;             	// [01] Campo
						"1"			                , ;             	// [02] Ordem
						STR0047		, ;             	// [03] Titulo # "Apuração"
						STR0047    , ;             	// [04] Descricao # "Apuração"
						/*{}*/                     	, ;             	// [05] Help
						'C'                     	, ;             	// [06] Tipo do campo   COMBO, Get ou CHECK
						Nil	, ;             	// [07] Picture
						/*''*/                  	, ;             	// [08] PictVar
						/*NIL*/            			, ;            		// [09] F3
						.F.						 	, ;             	// [10] Editavel
						''                	 	, ;        			// [11] Folder
						/*''*/           		   	, ;            		// [12] Group
						/*{}*/                     	, ;            		// [13] Lista Combo
						/*10*/                     	, ;            		// [14] Tam Max CombO
						/*''*/               		, ;            		// [15] Inic. Browse
						.F.  )               							// [16] Virtual
						
	oStruct:AddField( ;
						"ZZP_GRPFAT"   			 	, ;             	// [01] Campo
						"2"			                , ;             	// [02] Ordem
						STR0006		, ;             	// [03] Titulo # "Grupo de faturamento"
						STR0006    , ;             	// [04] Descricao # "Grupo de faturamento"
						/*{}*/                     	, ;             	// [05] Help
						'C'                     	, ;             	// [06] Tipo do campo   COMBO, Get ou CHECK
						Nil	, ;             	// [07] Picture
						/*''*/                  	, ;             	// [08] PictVar
						/*NIL*/            			, ;            		// [09] F3
						.F.						 	, ;             	// [10] Editavel
						''                 	 	, ;        			// [11] Folder
						/*''*/           		   	, ;            		// [12] Group
						/*{}*/                     	, ;            		// [13] Lista Combo
						/*10*/                     	, ;            		// [14] Tam Max CombO
						/*''*/               		, ;            		// [15] Inic. Browse
						.F.  )               							// [16] Virtual
						
	oStruct:AddField( ;
						"ZZP_DESC"   			 	, ;             	// [01] Campo
						"3"			                , ;             	// [02] Ordem
						STR0005		, ;             	// [03] Titulo  # "Descrição"
						STR0005    , ;             	// [04] Descricao  # "Descrição"
						/*{}*/                     	, ;             	// [05] Help
						'C'                     	, ;             	// [06] Tipo do campo   COMBO, Get ou CHECK
						Nil	, ;             	// [07] Picture
						/*''*/                  	, ;             	// [08] PictVar
						/*NIL*/            			, ;            		// [09] F3
						.F.						 	, ;             	// [10] Editavel
						''                 	 	, ;        			// [11] Folder
						/*''*/           		   	, ;            		// [12] Group
						/*{}*/                     	, ;            		// [13] Lista Combo
						/*10*/                     	, ;            		// [14] Tam Max CombO
						/*''*/               		, ;            		// [15] Inic. Browse
						.F.  )               							// [16] Virtual						
	
	oStruct:AddField( ;
						"ZZP_VLRTOT"   			 	, ;             	// [01] Campo
						"4"			                , ;             	// [02] Ordem
						STR0034		, ;             	// [03] Titulo # "Valor"
						STR0034    , ;             	// [04] Descricao  # "Valor"
						/*{}*/                     	, ;             	// [05] Help
						'N'                    	, ;             	// [06] Tipo do campo   COMBO, Get ou CHECK
						"@E 999,999,999,999.99"	, ;             	// [07] Picture
						/*''*/                  	, ;             	// [08] PictVar
						/*NIL*/            			, ;            		// [09] F3
						.F.						 	, ;             	// [10] Editavel
						''                 	 	, ;        			// [11] Folder
						/*''*/           		   	, ;            		// [12] Group
						/*{}*/                     	, ;            		// [13] Lista Combo
						/*10*/                     	, ;            		// [14] Tam Max CombO
						/*''*/               		, ;            		// [15] Inic. Browse
						.F.  )               							// [16] Virtual	

	oStruct:AddField( ;
						"ZZP_VLREXT"   			 	, ;             	// [01] Campo
						"5"			                , ;             	// [02] Ordem
						STR0048		, ;             	// [03] Titulo # "Excedente"
						STR0048   , ;             	// [04] Descricao # "Excedente"
						/*{}*/                     	, ;             	// [05] Help
						'N'                     	, ;             	// [06] Tipo do campo   COMBO, Get ou CHECK
						"@E 999,999,999,999.99"	, ;             	// [07] Picture
						/*''*/                  	, ;             	// [08] PictVar
						/*NIL*/            			, ;            		// [09] F3
						.F.						 	, ;             	// [10] Editavel
						''                 	 	, ;        			// [11] Folder
						/*''*/           		   	, ;            		// [12] Group
						/*{}*/                     	, ;            		// [13] Lista Combo
						/*10*/                     	, ;            		// [14] Tam Max CombO
						/*''*/               		, ;            		// [15] Inic. Browse
						.F.  )               							// [16] Virtual

		
EndIf						
			
Return


//------------------------------------------------------------------------------
/*/{Protheus.doc} At930TrgGer
	

@sample 	At930TrgGer( "CALC_TFH", "TOT_MC", "TFF_RH", "TFF_TOTMC" )

@since		19/11/2013       
@version	P11.90

/*/
//------------------------------------------------------------------------------
Function At930TrgGer( cMdlCalc, cCpoTot, cMdlCDom, cCpoCDOM, nLine )

Local nValor := 0
Local nX
Local oMdl   := FwModelActive()
Local nLineAnt := oMdl:GetModel( cMdlCalc ):GetLine()

If oMdl:GetModel( cMdlCDom ):Length() >= 4
					
	For nX := 1 To oMdl:GetModel( cMdlCalc ):Length()        	
        	oMdl:GetModel( cMdlCalc ):GoLine(nX)        	
        	nValor += oMdl:GetModel( cMdlCalc ):GetValue( cCpoTot )		
    Next nX	
	
	oMdl:GetModel( cMdlCDom ):GoLine(nLine)
	oMdl:GetModel( cMdlCDom ):SetValue( cCpoCDOM, nValor )
	
EndIf

oMdl:GetModel( cMdlCalc ):GoLine(nLineAnt)

Return(0)


//------------------------------------------------------------------------------
/*/{Protheus.doc} At930TrgRh
	

@sample 	At930TrgRh( "CALC_TFH", "TOT_MC", "TFF_RH", "TFF_TOTMC" )

@since		12/12/2013       
@version	P11.90

/*/
//------------------------------------------------------------------------------
Function At930TrgRH( cMdlCalc, cCpoTot, cMdlCDom, cCpoCDOM, nLine )
	
Local oMdl      := FwModelActive()
Local nVlrTotal := 0
Local nLinha 	  := oMdl:GetModel(cMdlCalc):GetLine()
	
At930TrgGer( cMdlCalc, cCpoTot, cMdlCDom, cCpoCDOM, nLine )
		   	
oMdl:GetModel(cMdlCalc):GoLine(nLinha)

nVlrTotal :=	oMdl:GetModel(cMdlCalc):GetValue("TFW_VLRMED") + ;
				oMdl:GetModel(cMdlCalc):GetValue("TFW_VLREXT")
				
oMdl:GetModel(cMdlCalc):SetValue("TFW_VLRTOT", nVlrTotal )			   	
	
Return(0)


//------------------------------------------------------------------------------
/*/{Protheus.doc} At930Grv
	Interface para gravação e geração da apuração/medição
	
@sample 	At930Grv(oMdlGeral)
@author 	Serviços 
@since		19/11/2013       
@version	P11.90
@param  	oExp, Objeto, objeto do modelo de dados a ser gravado
@return  	lRet, Logico, status da gravação
/*/
//------------------------------------------------------------------------------
Function At930Grv( oModel )

Local cAliasTFI := GetNextAlias()
Local cCodTFL	  := ""

Local lRet      := .T.
Local cAliasTFL := GetNextAlias()
Local cMV_PAR01 := oModel:GetModel("TFVMASTER"):GetValue("TFV_CONTRT")  // Contrato
Local cMV_PAR02 := oModel:GetModel("TFVMASTER"):GetValue("TFV_DTINI")   // Data Inicial
Local cMV_PAR03 := oModel:GetModel("TFVMASTER"):GetValue("TFV_DTFIM")   // Data Final
Local aCabApu	:= {} // Dados para o cabecalho da apuração
Local aIteApu	:= {} // Dados para os dados da medicao normal
Local aItExApu  := {} // Dados para a medicao dos valores excedentes
Local aCmboCmp  := {}
Local aCabe	    := {}
Local aItem	    := {}
Local aItemExc  := {}
Local nPosPlan  := 0
Local nPosCab	:= 0
Local nPosExt   := 0
Local nTotMed   := 0 
Local nTotExt   := 0
Local nTotCab   := 0
Local cOpcApu	:= oModel:GetModel("TFVMASTER"):GetValue("TFV_HREXTR")
Local cAliasAB9 := GetNextAlias()
Local cAliasIMI := GetNextAlias()
Local cAliasIMC := GetNextAlias()
Local cAliasTEW := GetNextAlias()
Local cOperConc := if(Trim(Upper(TcGetDb())) $ "ORACLE,POSTGRES,DB2,INFORMIX","||","+")
Local nVlrTot   := 0 
Local cRevCtr := ''  // inicializa vazio para conseguir carregar o pergunte correto

Local nI        := 0
Local nJ        := 0
Local nX        := 0
Local nY        := 0
Local cIdcABQ   := ''
Local cLocal    := ''
Local xAux      := Nil
Local xAuxPed   := Nil
Local nPosIAP   := 0
Local aMedGCT   := {}
Local cNumMed   := ""
Local cWhereCob := ""
Local nPos		  := 0
Local aPedCabec := {}
Local aPedItens := {}
Local aLocPed   := {}
Local aItePed   := {}
Local aAreaSX3  := {}
Local nItePed   := 0
Local nPosLocal := 0
Local aTEVUpdate := {}
Local nDecTFW    	:= 2
Local nDecTFX		:= 2
Local nDecTFY 	:= 2

Local lFilTFF		:= FindFunction("ExistFilTFF") .And. ExistFilTFF()

Pergunte("TEC930",.F.)  // garante que o pergunte da apuração seja o ativo
cRevCtr := Posicione("CN9",1,xFilial("CN9")+MV_PAR01,"CN9_REVATU")

Private lMsErroAuto    := .F.
Private lMsHelpAuto    := .T.
Private lAutoErrNoFile := .F.

cIdcABQ := "%ABQ.ABQ_CONTRT" + cOperConc + "ABQ.ABQ_ITEM" + cOperConc + "ABQ.ABQ_ORIGEM%"

// Sql para buscar todos os locais e planilha disponiveis no contrato
BeginSql Alias cAliasTFL

	SELECT 
		TFL.TFL_CODIGO, TFL.TFL_LOCAL, TFL.TFL_CONTRT, TFL.TFL_CONREV, TFL.TFL_PLAN,
  		TFL.TFL_ITPLRH, TFL.TFL_ITPLMI, TFL.TFL_ITPLMC, TFL.TFL_ITPLLE, ABS.ABS_CCUSTO, 
  		TFJ.TFJ_CODENT, TFJ.TFJ_LOJA, TFJ.TFJ_CONDPG
  	FROM 
  		%table:TFL% TFL
	JOIN %table:ABS% ABS ON
  		ABS.ABS_FILIAL = %xFilial:ABS% AND
  		ABS.ABS_LOCAL = TFL.TFL_LOCAL AND 
  		ABS.%NotDel%  		
	JOIN %table:TFJ% TFJ ON
		TFJ.TFJ_FILIAL = %xFilial:TFJ% AND 
		TFJ.TFJ_CODIGO = TFL.TFL_CODPAI AND 
		TFJ.%NotDel%  		
	WHERE 
		TFL.TFL_FILIAL = %xFilial:TFL% AND 
		TFL.TFL_CONTRT = %Exp:cMV_PAR01%  AND 
		TFL.TFL_CONREV = %Exp:cRevCtr%  AND 
		TFL.%NotDel%

EndSql

cLocal := "%("

(cAliasTFL)->(dbGoTop())

While (cAliasTFL)->(!Eof())	
	
	If lMedExt
	
		aAdd( aLocPed, { 	(cAliasTFL)->TFL_CODIGO,; 
							(cAliasTFL)->ABS_CCUSTO,; 
							(cAliasTFL)->TFJ_CODENT,; 
							(cAliasTFL)->TFJ_LOJA,;
							(cAliasTFL)->TFJ_CONDPG } )
	
	Else 
	
		// Itens para o cabecalho da apuração
		aAdd(aCabApu, { 	(cAliasTFL)->TFL_CODIGO, (cAliasTFL)->TFL_CONTRT,; 
							(cAliasTFL)->TFL_CONREV, (cAliasTFL)->TFL_PLAN,;
							0 } )//Total da medição
			 
		If !Empty((cAliasTFL)->TFL_ITPLRH) // itens para a planilha do RH
			aAdd(aIteApu, { 1, (cAliasTFL)->TFL_CODIGO, (cAliasTFL)->TFL_PLAN,; 
								  (cAliasTFL)->TFL_ITPLRH, 0 } )
		EndIf	 
	  	
	  	If !Empty((cAliasTFL)->TFL_ITPLMI) // itens para a planila do Material de Implantacao
	  		aAdd(aIteApu, { 2, (cAliasTFL)->TFL_CODIGO, (cAliasTFL)->TFL_PLAN,; 
	  							  (cAliasTFL)->TFL_ITPLMI, 0 } )
	  	EndIf 
	  	
	  	If !Empty((cAliasTFL)->TFL_ITPLMC) // itens para a planilha do Material de Consumo
	  		aAdd(aIteApu, { 3, (cAliasTFL)->TFL_CODIGO, (cAliasTFL)->TFL_PLAN,; 
	  							  (cAliasTFL)->TFL_ITPLMC, 0 } ) 
	  	EndIf 
	  	
	  	If !Empty((cAliasTFL)->TFL_ITPLLE) // itens para a planilha da Locacao de Equipamento
	  		aAdd(aIteApu, { 4, (cAliasTFL)->TFL_CODIGO, (cAliasTFL)->TFL_PLAN,;
	  						    (cAliasTFL)->TFL_ITPLLE, 0 } ) 
	  	EndIf	
	
	EndIf
	
	cLocal += "'" + (cAliasTFL)->TFL_LOCAL + "'"
	
	(cAliasTFL)->(dbSkip())
	
	If (cAliasTFL)->(!Eof())
		cLocal += ","
	EndIf
 
EndDo

cLocal += ")%"

// Verificar a quantidade de casas decimais dos campos
aAreaSX3  := SX3->(GetArea())	
DbSelectArea("SX3")
SX3->(dbSetOrder(2))
If SX3->(DbSeek("TFW_VLRTOT"))	
	nDecTFW := SX3->X3_DECIMAL 
Endif	
If SX3->(DbSeek("TFX_VLRMED"))	
	nDecTFX := SX3->X3_DECIMAL  
Endif	
If SX3->(DbSeek("TFY_VLRMED"))	
	nDecTFY := SX3->X3_DECIMAL  
Endif	
SX3->(RestArea(aAreaSX3))


// ----- MEDIÇAO RH
//Totalizando itens da apuração do RH
For nI := 1 To oModel:GetModel("TFWDETAIL"):Length()	
		
	oModel:GetModel("TFWDETAIL"):GoLine(nI)
	
	If lMedExt
	
		nPosLocal := aScan(aItePed, { |x| x[1] == oModel:GetModel("TFWDETAIL"):GetValue("TFW_CODTFL") } )		
		
		If nPosLocal == 0
		
			aAdd( aItePed, { oModel:GetModel("TFWDETAIL"):GetValue("TFW_CODTFL"),; 
						 { { { "C6_ITEM", StrZero( 1, TamSx3('C6_ITEM')[1] ), Nil },; 
						  	{ "C6_PRODUTO", oModel:GetModel("TFWDETAIL"):GetValue("TFW_PRODUT"), Nil },;
						  	{ "C6_QTDVEN", 1, Nil },;
						  	{ "C6_PRCVEN", Round(oModel:GetModel("TFWDETAIL"):GetValue("TFW_VLRTOT"),nDecTFW), Nil },;
						  	{ "C6_PRUNIT", Round(oModel:GetModel("TFWDETAIL"):GetValue("TFW_VLRTOT"),nDecTFW), Nil },;
						  	{ "C6_VALOR", Round(oModel:GetModel("TFWDETAIL"):GetValue("TFW_VLRTOT"),nDecTFW), Nil },;
						  	{ "C6_TES", AT930Tes( "TFF", oModel:GetModel("TFWDETAIL"):GetValue("TFW_CODTFF") ), Nil } } } } )
						  	
		Else
		 
			nItePed := Len(aItePed[nPosLocal][2])+1
			
			aAdd( aItePed[nPosLocal][2], { { "C6_ITEM", StrZero( nItePed, TamSx3('C6_ITEM')[1] ), Nil },; 
						  	{ "C6_PRODUTO", oModel:GetModel("TFWDETAIL"):GetValue("TFW_PRODUT"), Nil },;
						  	{ "C6_QTDVEN", 1, Nil },;
						  	{ "C6_PRCVEN", Round(oModel:GetModel("TFWDETAIL"):GetValue("TFW_VLRTOT"),nDecTFW), Nil },;
						  	{ "C6_PRUNIT", Round(oModel:GetModel("TFWDETAIL"):GetValue("TFW_VLRTOT"),nDecTFW), Nil },;
						  	{ "C6_VALOR", Round(oModel:GetModel("TFWDETAIL"):GetValue("TFW_VLRTOT"),nDecTFW), Nil },;
						  	{ "C6_TES", AT930Tes( "TFF", oModel:GetModel("TFWDETAIL"):GetValue("TFW_CODTFF") ), Nil } } )
		 
		EndIf				
		
	Else 
	
		nPosPlan := aScan( aIteApu, { |x| x[1] == 1 .And. ; 
										      x[2] == oModel:GetModel("TFWDETAIL"):GetValue("TFW_CODTFL") } )
										      
		nPosCab := aScan( aCabApu, { |x| x[1] == oModel:GetModel("TFWDETAIL"):GetValue("TFW_CODTFL") } )							      
		
		If nPosPlan > 0	
			nTotMed := oModel:GetModel("TFWDETAIL"):GetValue("TFW_VLRMED")  
			nTotExt := oModel:GetModel("TFWDETAIL"):GetValue("TFW_VLREXT")		
			
			If cOpcApu == "1"
					
				nTotMed += nTotExt + aIteApu[nPosPlan][5]
				aIteApu[nPosPlan][5] := Round(nTotMed,2)
						
			Else				
			
				nTotMed += aIteApu[nPosPlan][5]			
				aIteApu[nPosPlan][5] := Round(nTotMed,2)	
				
				nPosExt := aScan( aItExApu, { |x| x[1] == 1 .And. ; 
										             x[2] == aIteApu[nPosPlan][2] } )
										             
				If nPosExt >  0			
					nTotExt += aItExApu[nPosExt][5]
					aItExApu[nPosExt][5] := Round(nTotExt,2)
				Else			
					aAdd(aItExApu, { 	aIteApu[nPosPlan][1], aIteApu[nPosPlan][2],;
										aIteApu[nPosPlan][3], aIteApu[nPosPlan][4], Round(nTotExt,2) } )			
				EndIf				 
			Endif	
			
			If nPosCab > 0
				aCabApu[nPosCab][5] += nTotMed +  nTotExt
			EndIf		
		EndIf
		
	EndIf

Next nI

// ----- MEDIÇAO MATERIAL DE IMPLANTACAO
//Totalizando itens do Material de Implantaçao
For nI := 1 To oModel:GetModel("TFXDETAIL"):Length()
	
	oModel:GetModel("TFXDETAIL"):GoLine(nI)
	
	If lMedExt	

		nPosLocal := aScan(aItePed, { |x| x[1] == oModel:GetModel("TFXDETAIL"):GetValue("TFX_CODTFL") } )
		
		If nPosLocal == 0
		
			aAdd( aItePed, { oModel:GetModel("TFXDETAIL"):GetValue("TFX_CODTFL"),; 
						 { { { "C6_ITEM", StrZero( 1, TamSx3('C6_ITEM')[1] ), Nil },; 
						  	{ "C6_PRODUTO", oModel:GetModel("TFXDETAIL"):GetValue("TFX_PRODUT"), Nil },;
						  	{ "C6_QTDVEN", 1, Nil },;
						  	{ "C6_PRCVEN", Round(oModel:GetModel("TFXDETAIL"):GetValue("TFX_VLRMED"),nDecTFX), Nil },;
						  	{ "C6_PRUNIT", Round(oModel:GetModel("TFXDETAIL"):GetValue("TFX_VLRMED"),nDecTFX), Nil },;
						  	{ "C6_VALOR", Round(oModel:GetModel("TFXDETAIL"):GetValue("TFX_VLRMED"),nDecTFX), Nil },;
						  	{ "C6_TES", AT930Tes( "TFG", oModel:GetModel("TFXDETAIL"):GetValue("TFX_CODTFF") ), Nil } } } } )
						  	
		Else
		 
			nItePed := Len(aItePed[nPosLocal][2])+1
			
			aAdd( aItePed[nPosLocal][2], { { "C6_ITEM", StrZero( nItePed, TamSx3('C6_ITEM')[1] ), Nil },; 
						  	{ "C6_PRODUTO", oModel:GetModel("TFXDETAIL"):GetValue("TFX_PRODUT"), Nil },;
						  	{ "C6_QTDVEN", 1, Nil },;
						  	{ "C6_PRCVEN", Round(oModel:GetModel("TFXDETAIL"):GetValue("TFX_VLRMED"),nDecTFX), Nil },;
						  	{ "C6_PRUNIT", Round(oModel:GetModel("TFXDETAIL"):GetValue("TFX_VLRMED"),nDecTFX), Nil },;
						  	{ "C6_VALOR", Round(oModel:GetModel("TFXDETAIL"):GetValue("TFX_VLRMED"),nDecTFX), Nil },;
						  	{ "C6_TES", AT930Tes( "TFG", oModel:GetModel("TFXDETAIL"):GetValue("TFX_CODTFF") ), Nil } } )
						  	
		EndIf
	
	Else
	
		nPosPlan := aScan( aIteApu, { |x| x[1] == 2 .And. ; 
										      x[2] == oModel:GetModel("TFXDETAIL"):GetValue("TFX_CODTFL") } )
										      
		nPosCab := aScan( aCabApu, { |x| x[1] == oModel:GetModel("TFXDETAIL"):GetValue("TFX_CODTFL") } )
		
		If nPosPlan > 0	
			nTotMed := oModel:GetModel("TFXDETAIL"):GetValue("TFX_VLRMED") + aIteApu[nPosPlan][5]		
			aIteApu[nPosPlan][5] := Round(nTotMed,2)
			
			If nPosCab > 0
				aCabApu[nPosCab][5] += nTotMed
			EndIf
			
		EndIf
		
	EndIf 	

Next nI

// ----- MEDIÇAO MATERIAL DE CONSUMO
//Totalizando itens do Material de Consumo
For nI := 1 To oModel:GetModel("TFYDETAIL"):Length()
	
	oModel:GetModel("TFYDETAIL"):GoLine(nI)
	
	If lMedExt	

		nPosLocal := aScan(aItePed, { |x| x[1] == oModel:GetModel("TFYDETAIL"):GetValue("TFY_CODTFL") } )
		
		If nPosLocal == 0
		
			aAdd( aItePed, { oModel:GetModel("TFYDETAIL"):GetValue("TFY_CODTFL"),; 
						 { { { "C6_ITEM", StrZero( 1, TamSx3('C6_ITEM')[1] ), Nil },; 
						  	{ "C6_PRODUTO", oModel:GetModel("TFYDETAIL"):GetValue("TFY_PRODUT"), Nil },;
						  	{ "C6_QTDVEN", 1, Nil },;
						  	{ "C6_PRCVEN", Round(oModel:GetModel("TFYDETAIL"):GetValue("TFY_VLRMED"),nDecTFY), Nil },;
						  	{ "C6_PRUNIT", Round(oModel:GetModel("TFYDETAIL"):GetValue("TFY_VLRMED"),nDecTFY), Nil },;
						  	{ "C6_VALOR", Round(oModel:GetModel("TFYDETAIL"):GetValue("TFY_VLRMED"),nDecTFY), Nil },;
						  	{ "C6_TES", AT930Tes( "TFH", oModel:GetModel("TFYDETAIL"):GetValue("TFY_CODTFF") ), Nil } } } } )
						  	
		Else
		 
			nItePed := Len(aItePed[nPosLocal][2])+1
			
			aAdd( aItePed[nPosLocal][2], { { "C6_ITEM", StrZero( nItePed, TamSx3('C6_ITEM')[1] ), Nil },; 
						  	{ "C6_PRODUTO", oModel:GetModel("TFYDETAIL"):GetValue("TFY_PRODUT"), Nil },;
						  	{ "C6_QTDVEN", 1, Nil },;
						  	{ "C6_PRCVEN", Round(oModel:GetModel("TFYDETAIL"):GetValue("TFY_VLRMED"),nDecTFY), Nil },;
						  	{ "C6_PRUNIT", Round(oModel:GetModel("TFYDETAIL"):GetValue("TFY_VLRMED"),nDecTFY), Nil },;
						  	{ "C6_VALOR", Round(oModel:GetModel("TFYDETAIL"):GetValue("TFY_VLRMED"),nDecTFY), Nil },;
						  	{ "C6_TES", AT930Tes( "TFH", oModel:GetModel("TFYDETAIL"):GetValue("TFY_CODTFF") ), Nil } } )
						  	
		EndIf
	
	Else	
	
		nPosPlan := aScan( aIteApu, { |x| x[1] == 3 .And. ; 
										      x[2] == oModel:GetModel("TFYDETAIL"):GetValue("TFY_CODTFL") } )
		nPosCab := aScan( aCabApu, { |x| x[1] == oModel:GetModel("TFYDETAIL"):GetValue("TFY_CODTFL") } )
			
		If nPosPlan > 0	
			nTotMed := oModel:GetModel("TFYDETAIL"):GetValue("TFY_VLRMED") + aIteApu[nPosPlan][5]		
			aIteApu[nPosPlan][5] := Round(nTotMed,2)
			
			If nPosCab > 0
				aCabApu[nPosCab][5] += nTotMed
			EndIf		
		EndIf		
	
	EndIf 

Next nI

// ----- MEDIÇAO LOCACAO DE EQUIPAMENTO
//Totalizando itens de Locacao de Equipamento
For nI := 1 To oModel:GetModel("TFLDETAIL"):Length()

	oModel:GetModel("TFLDETAIL"):GoLine(nI)
	
	nPosPlan := aScan( aIteApu, { |x| x[1] == 4 .And. ; 
									      x[2] == oModel:GetModel("TFLDETAIL"):GetValue("TFL_CODIGO") } )
	
	nPosCab := aScan( aCabApu, { |x| x[1] == oModel:GetModel("TFLDETAIL"):GetValue("TFL_CODIGO") } )
		
	If nPosPlan > 0	
		nTotMed := oModel:GetModel("TFLDETAIL"):GetValue("TFL_VALTOT") + aIteApu[nPosPlan][5]		
		aIteApu[nPosPlan][5] := Round(nTotMed,2)
		
		If nPosCab > 0
			aCabApu[nPosCab][5] += nTotMed
		EndIf
	EndIf

Next nI

If lMedExt

	// GERACAO DO PEDIDO PARA A MEDICAO FORA DO CONTRATO
	For nI:=1 To Len(aLocPed)	
		
		nPosLocal := aScan( aItePed, { |x| x[1] == aLocPed[nI][1] } )
		
		aPedCabec := {}
		aPedItens := {}
		xAuxPed   := {}
		aRateio   := {}		
	 
		If nPosLocal > 0
		
			For nX:=1 To Len(aItePed[nPosLocal][2])	
				aAdd( xAuxPed, {} )		
				For nY:=1 To Len(aItePed[nPosLocal][2][nX])				
					aAdd( xAuxPed[Len(xAuxPed)], aItePed[nPosLocal][2][nX][nY] )
				Next nY			
			Next nX	
			
			aPedItens := aClone( xAuxPed )		
									
		EndIf
		
		If Len(aPedItens) > 0
		
			aAdd( aPedCabec, { 'C5_TIPO'   , 'N', Nil } )
			aAdd( aPedCabec, { 'C5_CLIENTE', aLocPed[nI][3], Nil } )
			aAdd( aPedCabec, { 'C5_LOJACLI', aLocPed[nI][4], Nil } )
			aAdd( aPedCabec, { 'C5_CONDPAG', aLocPed[nI][5], Nil } )	
			
			aAdd( aRateio, { "01", { { { "AGG_ITEM"  , "01", Nil },;
										 { "AGG_PERC"  , 100, Nil },;
										 { "AGG_CC"    , aLocPed[nI][2], Nil },;
										 { "AGG_CONTA" , "", Nil },;
										 { "AGG_ITEMCT", "", Nil },;
										 { "AGG_CLVL"  , "", Nil } } } } )									
									
			lMsErroAuto := .F.
			MsExecAuto( { |w,x,y,z| MATA410( w, x, y, Nil, Nil, Nil, Nil, z ) }, aPedCabec, aPedItens, 3, aRateio )
								     
			If lMsErroAuto
				lRet := .F.
				xAuxPed := GetAutoGrLog()
				MostraErro()
			Else 
				lRet := .T.
				
				If !Empty(oModel:GetModel("TCVDETAIL"):GetValue("TCV_NUMAPU"))						
					oModel:GetModel("TCVDETAIL"):AddLine()
				EndIf
					 
				oModel:GetModel("TCVDETAIL"):SetValue("TCV_FILIAL", xFilial("TCV") )
				oModel:GetModel("TCVDETAIL"):SetValue("TCV_NUMAPU" , oModel:GetModel("TFVMASTER"):GetValue("TFV_CODIGO") )
				oModel:GetModel("TCVDETAIL"):SetValue("TCV_NUMPED" , SC5->C5_NUM )			
												
			EndIf	
						
		EndIf 
	
	Next nI
	
Else 
	
	// REALIZACAO DA MEDICAO NO GCT, ATRAVES DOS DADOS COLETADOS E TOTALIZADOS
	nPosIAP := 0
	aMedGCT := {}
	cNumMed := ""
	
	For nI:=1 To Len(aCabApu)
	
		lRet := .T.
	
		If aCabApu[nI][5] > 0
	
		    // Cria matriz para atualizar os itens dos grids com numero e item da medição
		    cNumMed := CriaVar("CND_NUMMED")
			aAdd( aMedGCT, { aCabApu[nI][1], cNumMed, "", "", "", "" } )     
		
			// Tela para seleção da competencia e parcela
			xAux := At930Compt( cMV_PAR01, cRevCtr, aCabApu[nI][4], aCabApu[nI][1] )
			
			// Quando usuário fechar sem preessionar o Ok, aborta o processo de geração/gravação
			If xAux == Nil
				lRet := .F.
				Exit
			Else
				// identifica a competência para geração da medição
				aCmboCmp := aClone( xAux ) 
				aCabe	:=	{}
				aItem	:=	{}
					
				// Cabecalho para envio da medição para o GCT	
				aAdd( aCabe, { "CND_FILIAL", xFilial("CND"), NIL } )	
				aAdd( aCabe, { "CND_CONTRA", aCabApu[nI][2], NIL } )
				aAdd( aCabe, { "CND_REVISA", aCabApu[nI][3], NIL } )
				aAdd( aCabe, { "CND_NUMERO", aCabApu[nI][4], NIL } )			
				
				//-------------------------------------
				//  Verifica se 
				If Len( aCmboCmp ) > 0
					aAdd( aCabe, { "CND_COMPET", aCmboCmp[1][1], NIL } )
					aAdd( aCabe, { "CND_PARCEL", aCmboCmp[1][2], NIL } )
				Else
					aAdd( aCabe, { "CND_COMPET", Space(TamSX3('CND_COMPET')[1]), NIL } )
					aAdd( aCabe, { "CND_PARCEL", Space(TamSX3('CND_PARCEL')[1]), NIL } )
				EndIf
					
				aAdd( aCabe, { "CND_NUMMED", cNumMed, NIL } )
				aAdd( aCabe, { "CND_VLTOT", aCabApu[nI][5], NIL } )
					
				// Itens apurados para o RH 
				nPosIAP := aScan( aIteApu, { |x| x[1] == 1 .And. x[2] == aCabApu[nI][1] } )
				
				If nPosIAP > 0
				
					aAdd( aItem, {} )
					aAdd( aItem[Len(aItem)], { "CNE_ITEM"  , aIteApu[nPosIAP][4], NIL } )
					aAdd( aItem[Len(aItem)], { "CNE_VLTOT", aIteApu[nPosIAP][5], NIL } )
					aMedGCT[Len(aMedGCT)][3] := aIteApu[nPosIAP][4] // Item da Medição
									
					If cOpcApu == "2"
						nPosPlan := aScan( aItExApu, { |x| x[1] == 1 .And. x[2] == aCabApu[nI][1] } )
						If nPosPlan > 0 .AND. aItExApu[nPosPlan][5] > 0
							aAdd( aItemExc, {} )				
							aAdd( aItemExc[Len(aItemExc)], { "CNE_ITEM"  , aItExApu[nPosPlan][4], NIL } )
							aAdd( aItemExc[Len(aItemExc)], { "CNE_QUANT"  , 1, NIL } )
							aAdd( aItemExc[Len(aItemExc)], { "CNE_VLUNIT", aItExApu[nPosPlan][5], NIL } )				
						EndIf 	
					EndIf
						
				EndIf
				
				// Itens apurados para os materiais de implantação 
				nPosIAP := aScan( aIteApu, { |x| x[1] == 2 .And. x[2] == aCabApu[nI][1] } )
				
				If nPosIAP > 0 
					aAdd( aItem, {} )
					aAdd( aItem[Len(aItem)], { "CNE_ITEM"  , aIteApu[nPosIAP][4], NIL } )
					aAdd( aItem[Len(aItem)], { "CNE_VLTOT", aIteApu[nPosIAP][5], NIL } )
					aMedGCT[Len(aMedGCT)][4] := aIteApu[nPosIAP][4] // Item da Medição		
				EndIf
				
				// Itens apurados para os materiais de consumo 
				nPosIAP := aScan( aIteApu, { |x| x[1] == 3 .And. x[2] == aCabApu[nI][1] } )
				
				If nPosIAP > 0 
					aAdd( aItem, {} )
					aAdd( aItem[Len(aItem)], { "CNE_ITEM"  , aIteApu[nPosIAP][4], NIL } )
					aAdd( aItem[Len(aItem)], { "CNE_VLTOT", aIteApu[nPosIAP][5], NIL } ) 
					aMedGCT[Len(aMedGCT)][5] := aIteApu[nPosIAP][4] // Item da Medição		
				EndIf
				
				// Itens apurados para os equipamentos de locacao 
				nPosIAP := aScan( aIteApu, { |x| x[1] == 4 .And. x[2] == aCabApu[nI][1] } )
				
				If nPosIAP > 0 
					aAdd( aItem, {} )
					aAdd( aItem[Len(aItem)], { "CNE_ITEM"  , aIteApu[nPosIAP][4], NIL } )
					aAdd( aItem[Len(aItem)], { "CNE_VLTOT", aIteApu[nPosIAP][5], NIL } )
					aMedGCT[Len(aMedGCT)][6] := aIteApu[nPosIAP][4] // Item da Medição		
				EndIf	
					
				If Len(aCmboCmp) > 0 .And. ! At930VldSld(	aCabe[2][2], aCabe[3][2], aCmboCmp[1][3], aCmboCmp[1][1], aCabe[8][2], ;
															cOpcApu, If( Len(aItExApu) > 0, aItExApu[nPosPlan][5], {} ) )
					MsgInfo(STR0070+CRLF+STR0071)//"Valor total de medição não previsto no cronograma."+CRLF+"O mesmo deve ser reestruturado."
					lRet:= .F.
					Exit
				EndIf	
				
				If Len(aCabe) > 0 .And. Len(aItem) > 0
					lMsErroAuto:= .F.
					MsExecAuto({|a,b,c,d|, CNTA120(a,b,c,Nil,Nil,Nil,d)},aCabe,aItem,3,aItemExc)
					If !lMsErroAuto
						lMsErroAuto := .F.						
						MsExecAuto({|a,b,c,d|, CNTA120(a,b,c,Nil,Nil,Nil,d)},aCabe,aItem,6,aItemExc)
						
						If lMsErroAuto
							If Empty(NomeAutoLog()) .OR. Empty(MemoRead(NomeAutoLog()))
								Help(,,'AT930ERRMD2',,STR0078,1,0)
							Else
								MostraErro()
							EndIf
							lRet:= .F.
							Exit		
						EndIf
					Else
						If Empty(NomeAutoLog()) .OR. Empty(MemoRead(NomeAutoLog()))
							Help(,,'AT930ERRMD1',,STR0079,1,0)
						Else
							MostraErro()
						EndIf
						lRet:= .F.
						Exit
					EndIf	
				EndIf
			EndIf	
		EndIf
	Next nI

EndIf 
 
// Atualiza as tabelas com dados gerados da medições do GCT
If lRet
	
	FwModelActive(oModel) // restabele o model da apuração como o ativo

	If lMedExt	
		cWhereCob := "%TFF.TFF_COBCTR = '2' AND TFF.TFF_PRCVEN > 0%" 
	Else	 
	 	cWhereCob := "%TFF.TFF_COBCTR <> '2' %"
	EndIf

	//Populando campos para a apuração do RH
	
	IF !lFilTFF
		BeginSql Alias cAliasAB9
		
			SELECT 
				AB9.AB9_FILIAL, AB9.AB9_NUMOS, AB9.AB9_CODTEC, AB9.AB9_SEQ                                                                                                                         
			FROM 
				%table:ABB% ABB
			JOIN %table:AB9% AB9 ON 
				AB9.AB9_FILIAL = %xFilial:AB9% AND 
				AB9.AB9_ATAUT = ABB.ABB_CODIGO AND 
				AB9.AB9_NUMOS = ABB.ABB_CHAVE  AND
				RTrim(LTrim(AB9.AB9_ITAPUR))=' ' AND
				AB9.%NotDel%
			JOIN %table:ABA% ABA ON 
				ABA.ABA_FILIAL = %xFilial:ABA% AND
				ABA.ABA_NUMOS = AB9.AB9_NUMOS AND 
				ABA.ABA_SEQ  =  AB9.AB9_SEQ AND
				ABA.%NotDel%
			JOIN %table:ABQ% ABQ ON 
				ABQ.ABQ_FILIAL = %xFilial:ABQ% AND 
				ABB.ABB_IDCFAL = %Exp:cIdcABQ%  AND
				ABQ.%NotDel%
			JOIN %table:TFF% TFF ON 
				TFF.TFF_FILIAL = %xFilial:TFF% AND 
				TFF.TFF_COD = ABQ.ABQ_CODTFF AND
				%Exp:cWhereCob%				   AND			 
				TFF.%NotDel%
			JOIN %table:TFL% TFL ON
				TFL.TFL_FILIAL = %xFilial:TFL% AND 
				TFL.TFL_CODIGO = TFF.TFF_CODPAI AND 
				TFL.TFL_CONTRT = %Exp:cMV_PAR01% AND 
				TFL.TFL_CONREV = %Exp:cRevCtr% AND 
				TFL.%NotDel%	
			WHERE
				ABB.ABB_FILIAL = %xFilial:ABB% AND 
				ABB.ABB_CHEGOU = 'S' AND ABB.ABB_ATENDE = '1' AND 
				ABB.ABB_DTINI >= %Exp:cMV_PAR02% AND 
				ABB.ABB_DTINI <= %Exp:cMV_PAR03% AND 
				ABB.ABB_DTFIM >= %Exp:cMV_PAR02% AND 
				ABB.ABB_DTFIM <= %Exp:cMV_PAR03% AND 
				ABQ.ABQ_CONTRT = %Exp:cMV_PAR01% AND
				ABB.%NotDel%
			GROUP BY 
				AB9.AB9_FILIAL, AB9.AB9_NUMOS, AB9.AB9_CODTEC, AB9.AB9_SEQ
		
		EndSql
	ELSE
		BeginSql Alias cAliasAB9
		
			SELECT 
				AB9.AB9_FILIAL, AB9.AB9_NUMOS, AB9.AB9_CODTEC, AB9.AB9_SEQ                                                                                                                         
			FROM 
				%table:ABB% ABB
			JOIN %table:AB9% AB9 ON 
				AB9.AB9_FILIAL = %xFilial:AB9% AND 
				AB9.AB9_ATAUT = ABB.ABB_CODIGO AND 
				AB9.AB9_NUMOS = ABB.ABB_CHAVE  AND
				RTrim(LTrim(AB9.AB9_ITAPUR))=' ' AND
				AB9.%NotDel%
			JOIN %table:ABA% ABA ON 
				ABA.ABA_FILIAL = %xFilial:ABA% AND
				ABA.ABA_NUMOS = AB9.AB9_NUMOS AND 
				ABA.ABA_SEQ  =  AB9.AB9_SEQ AND
				ABA.%NotDel%
			JOIN %table:ABQ% ABQ ON 
				ABQ.ABQ_FILIAL = %xFilial:ABQ% AND 
				ABB.ABB_IDCFAL = %Exp:cIdcABQ%  AND
				ABQ.%NotDel%
			JOIN %table:TFF% TFF ON 
				TFF.TFF_FILIAL = %xFilial:TFF% AND
				TFF.TFF_FILIAL = ABQ.ABQ_FILTFF AND 
				TFF.TFF_COD = ABQ.ABQ_CODTFF AND
				%Exp:cWhereCob%				   AND			 
				TFF.%NotDel%
			JOIN %table:TFL% TFL ON
				TFL.TFL_FILIAL = %xFilial:TFL% AND 
				TFL.TFL_CODIGO = TFF.TFF_CODPAI AND 
				TFL.TFL_CONTRT = %Exp:cMV_PAR01% AND 
				TFL.TFL_CONREV = %Exp:cRevCtr% AND 
				TFL.%NotDel%	
			WHERE
				ABB.ABB_FILIAL = %xFilial:ABB% AND 
				ABB.ABB_CHEGOU = 'S' AND ABB.ABB_ATENDE = '1' AND 
				ABB.ABB_DTINI >= %Exp:cMV_PAR02% AND 
				ABB.ABB_DTINI <= %Exp:cMV_PAR03% AND 
				ABB.ABB_DTFIM >= %Exp:cMV_PAR02% AND 
				ABB.ABB_DTFIM <= %Exp:cMV_PAR03% AND 
				ABQ.ABQ_CONTRT = %Exp:cMV_PAR01% AND
				ABB.%NotDel%
			GROUP BY 
				AB9.AB9_FILIAL, AB9.AB9_NUMOS, AB9.AB9_CODTEC, AB9.AB9_SEQ
		
		EndSql
	ENDIF		

	dbSelectArea("AB9")
	AB9->(dbSetOrder(1))
	
	While (cAliasAB9)->(!Eof())		
	
		If AB9->(dbSeek(xFilial("AB9")+(cAliasAB9)->AB9_NUMOS + ;
						 (cAliasAB9)->AB9_CODTEC + (cAliasAB9)->AB9_SEQ))  
			Reclock("AB9",.F.)
			AB9->AB9_ITAPUR := FwFldGet("TFV_CODIGO")
			MsUnlock()				
		EndIf
		(cAliasAB9)->(dbSkip())
		
	EndDo
	
	If lMedExt
		cWhereCob := "%TFG.TFG_COBCTR = '2' AND TFG.TFG_PRCVEN > 0%" 
	Else		 
	 	cWhereCob := "%TFG.TFG_COBCTR <> '2' %"
	EndIf	
	
	// Populando campos para a apuração dos Materiais de implantação
	BeginSql Alias cAliasIMI
	
		SELECT 
			TFS.TFS_CODIGO
		FROM 
			%table:TFS% TFS
		JOIN %table:TFG% TFG ON
			TFG.TFG_FILIAL = %xFilial:TFG% AND 
			TFS.TFS_CODTFG = TFG.TFG_COD AND
			%Exp:cWhereCob%				 AND			
			TFG.%NotDel%
		JOIN %table:TFF% TFF ON
			TFF.TFF_FILIAL = %xFilial:TFF% AND 
			TFF.TFF_COD = TFG.TFG_CODPAI AND 
			TFF.%NotDel%	
	 	JOIN %table:TFL% TFL ON
			TFL.TFL_FILIAL = %xFilial:TFL% AND 
			TFL.TFL_CODIGO = TFF.TFF_CODPAI AND 
			TFL.%NotDel%			
		WHERE
			TFS.TFS_FILIAL = %xFilial:TFS%  	AND
			RTrim(LTrim(TFS.TFS_ITAPUR))=' '   AND
			TFS.TFS_DTAPON >= %Exp:cMV_PAR02% 	AND
			TFS.TFS_DTAPON <= %Exp:cMV_PAR03% 	AND 
			TFL.TFL_CONTRT = %Exp:cMV_PAR01%  	AND
			TFL.TFL_CONREV = %Exp:cRevCtr%	AND
			TFF.TFF_LOCAL IN %Exp:cLocal%		AND			
			TFS.%NotDel%
								
	EndSql
	
	dbSelectArea("TFS")
	TFS->(dbSetOrder(1))
	
	While (cAliasIMI)->(!Eof())		
	
		If TFS->(dbSeek(xFilial("TFS")+(cAliasIMI)->TFS_CODIGO))
			Reclock("TFS",.F.)
			TFS->TFS_ITAPUR := FwFldGet("TFV_CODIGO")
			MsUnlock()				
		EndIf	
			
		(cAliasIMI)->(dbSkip())
		
	EndDo
	
	If lMedExt
		cWhereCob := "%TFH.TFH_COBCTR = '2' AND TFH.TFH_PRCVEN > 0%" 
	Else		 
	 	cWhereCob := "%TFH.TFH_COBCTR <> '2' %"
	EndIf		

	// Populando campos para a apuração dos Materiais de consumo
	BeginSql Alias cAliasIMC
		
		SELECT
			TFT.TFT_CODIGO
		FROM 
			%table:TFT% TFT
		JOIN %table:TFH% TFH ON
			TFH.TFH_FILIAL = %xFilial:TFH% AND 
			TFT.TFT_CODTFH = TFH.TFH_COD AND
			%Exp:cWhereCob%				 AND				
			TFH.%NotDel%
		JOIN %table:TFF% TFF ON
			TFF.TFF_FILIAL = %xFilial:TFF% AND 
			TFF.TFF_COD = TFH.TFH_CODPAI AND 
			TFF.%NotDel%
	 	JOIN %table:TFL% TFL ON
			TFL.TFL_FILIAL = %xFilial:TFL% AND 
			TFL.TFL_CODIGO = TFF.TFF_CODPAI AND 
			TFL.%NotDel%						
		WHERE
			TFT.TFT_FILIAL = %xFilial:TFT% 		AND 
			RTrim(LTrim(TFT.TFT_ITAPUR))=' '   AND
			TFT.TFT_DTAPON >= %Exp:cMV_PAR02% 	AND
			TFT.TFT_DTAPON <= %Exp:cMV_PAR03% 	AND		
			TFL.TFL_CONTRT = %Exp:cMV_PAR01%  	AND
			TFL.TFL_CONREV = %Exp:cRevCtr%  	AND 
			TFF.TFF_LOCAL IN %Exp:cLocal%		AND
			TFT.%NotDel%		
	
	EndSql
		
	DbSelectArea("TFT")
	TFT->( DbSetOrder( 1 ) )
	
	While (cAliasIMC)->(!Eof())		
	
		If TFT->(dbSeek(xFilial("TFT")+(cAliasIMC)->TFT_CODIGO))
			Reclock("TFT",.F.)
			TFT->TFT_ITAPUR := FwFldGet("TFV_CODIGO")
			MsUnlock()				
		EndIf	
		
		(cAliasIMC)->(dbSkip())
			
	EndDo

	// Populando campos para a apuração dos Equipamentos de Locação
	BeginSql Alias cAliasTEW
	
		SELECT 
			TEW.TEW_FILIAL, TEW.TEW_CODMV 
		FROM 
			%table:TEW% TEW
		JOIN %table:TFI% TFI ON
			TFI.TFI_FILIAL = %xFilial:TFI%  AND 
			TFI.TFI_COD = TEW.TEW_CODEQU    AND 
			TFI.%NotDel%
		JOIN %table:TFL% TFL ON
			TFL.TFL_FILIAL = %xFilial:TFL%  AND
			TFL.TFL_CODIGO = TFI.TFI_CODPAI AND 
			TFL.TFL_CONTRT = %Exp:cMV_PAR01% AND 
			TFL.TFL_CONREV = %Exp:cRevCtr% AND 
			TFL.%NotDel%	
		WHERE 	
			TEW.TEW_FILIAL = %xFilial:TFT%	     AND 			
			TEW.TEW_DTRINI <= %Exp:cMV_PAR03% AND 
			(
				(LTRIM(RTRIM(TEW.TEW_DTRFIM)) = ' ' OR TEW.TEW_DTRFIM >= %Exp:cMV_PAR02%) AND
				(LTRIM(RTRIM(TEW.TEW_DTAMNT)) = ' ' OR TEW.TEW_DTAMNT >= %Exp:cMV_PAR02%) 
			) AND			
			TEW.%NotDel%
	EndSql
	
	DbSelectArea("TEW")
	TEW->( DbSetOrder( 1 ) )
	
	While (cAliasTEW)->(!Eof())		
	
		If TEW->(dbSeek(xFilial("TEW")+(cAliasTEW)->TEW_CODMV))
			Reclock("TEW",.F.)
			TEW->TEW_ITAPUR := FwFldGet("TFV_CODIGO")
			MsUnlock()				
		EndIf	
		
		(cAliasTEW)->(dbSkip())	
			
	EndDo
	
	// Atualizando os grids com os dados de medição gerada pelo GCT
	//Atualizando itens da apuração do RH
	nVlrHora := 0					
	nVlrTot  := 0
	nPercHre := 0
	
	For nI := 1 To oModel:GetModel("TFWDETAIL"):Length()
			
		oModel:GetModel("TFWDETAIL"):GoLine(nI)		
		nPosPlan := aScan( aMedGCT, { |x| x[1] == oModel:GetModel("TFWDETAIL"):GetValue("TFW_CODTFL") } )
		
		If nPosPlan > 0 
			oModel:GetModel("TFWDETAIL"):SetValue("TFW_NUMMED", aMedGCT[nPosPlan][2])
			oModel:GetModel("TFWDETAIL"):SetValue("TFW_ITMED", aMedGCT[nPosPlan][3])
		EndIf
	
	Next nI
		
	//Atualizando itens do Material de Implantaçao
	For nI := 1 To oModel:GetModel("TFXDETAIL"):Length()
			
		oModel:GetModel("TFXDETAIL"):GoLine(nI)		
		nPosPlan := aScan( aMedGCT, { |x| x[1] == oModel:GetModel("TFXDETAIL"):GetValue("TFX_CODTFL") } )	
		
		If nPosPlan > 0 
			oModel:GetModel("TFXDETAIL"):SetValue("TFX_NUMMED", aMedGCT[nPosPlan][2])
			oModel:GetModel("TFXDETAIL"):SetValue("TFX_ITMED", aMedGCT[nPosPlan][4])
		EndIf		
	
	Next nI
	
	//Atualizando itens do Material de Consumo
	For nI := 1 To oModel:GetModel("TFYDETAIL"):Length()
			
		oModel:GetModel("TFYDETAIL"):GoLine(nI)		
		nPosPlan := aScan( aMedGCT, { |x| x[1] == oModel:GetModel("TFYDETAIL"):GetValue("TFY_CODTFL") } )
		
		If nPosPlan > 0 
			oModel:GetModel("TFYDETAIL"):SetValue("TFY_NUMMED", aMedGCT[nPosPlan][2])
			oModel:GetModel("TFYDETAIL"):SetValue("TFY_ITMED", aMedGCT[nPosPlan][5])
		EndIf
	
	Next nI
	
	//Atualizando itens de Locacao de Equipamento
	For xAux := 1 To oModel:GetModel("TFLDETAIL"):Length()
		oModel:GetModel("TFLDETAIL"):GoLine(xAux)

		nPosPlan := aScan( aMedGCT, { |x| x[1] == oModel:GetModel("TFLDETAIL"):GetValue("TFL_CODIGO") } )
		
		If nPosPlan > 0 
		
			For nJ := 1 To oModel:GetModel("TFIPRODUT"):Length()
				oModel:GetModel("TFIPRODUT"):GoLine(nJ)
				
				For nI := 1 To oModel:GetModel("TFZDETAIL"):Length()
				
					oModel:GetModel("TFZDETAIL"):GoLine(nI)		
					oModel:GetModel("TFZDETAIL"):SetValue("TFZ_NUMMED", aMedGCT[nPosPlan][2])
					oModel:GetModel("TFZDETAIL"):SetValue("TFZ_ITMED", aMedGCT[nPosPlan][6])
					
					aAdd( aTEVUpdate, { oModel:GetModel("TFZDETAIL"):GetValue('TFZ_CODTFI'), ;
										oModel:GetModel("TFZDETAIL"):GetValue('TFZ_CODTEV'), ;
										oModel:GetModel("TFZDETAIL"):GetValue('TFZ_QTDAPU') } )

				Next nI		
			
			Next nJ
		
		EndIf	
				
	Next xAux
	
	//Atualiza o saldo dos registros da TEV
	DbSelectArea('TEV')
	TEV->(DbSetOrder(1))  // TEV_FILIAL+TEV_CODLOC+TEV_ITEM
	For nI := 1 To Len(aTEVUpdate)
	
		If TEV->(DbSeek(xFilial('TEV')+aTEVUpdate[nI,1]+aTEVUpdate[nI,2]))
			
			nJ := TEV->TEV_SLD - aTEVUpdate[nI,3]
			Reclock('TEV', .F.)
			TEV->TEV_SLD := nJ
			TEV->(MsUnlock())
			
		EndIf
	
	Next nI
	
EndIf

Return lRet


//------------------------------------------------------------------------------
/*/{Protheus.doc} At930Est
	Estorno da medicao/apuracao dos itens gravados
	
@sample 	At930Est(oModel)
@author 	Serviços 
@since		19/11/2013       
@version	P11.90
@param  	oExp, Objeto, objeto do modelo de dados a ser gravado
@return  	lRet, Logico, status da gravação
/*/
//------------------------------------------------------------------------------
Function At930Est(oModel)

Local lRet      := .T.
Local lExtMed   := .F.
Local cCodApu	  := FwFldGet("TFV_CODIGO")  
Local nCont
Local cCodRev	  := ""
Local cCodPln	  := ""

Local nI
Local nJ
Local nK
Local nPos		 

Local aCabMed	:= {}
Local aCabTot	:= {}
Local aIteMed	:= {}
Local aItem   := {}
Local aPedApu := {}

Local cAliasAB9 := GetNextAlias()
Local cAliasIMI := GetNextAlias()
Local cAliasIMC := GetNextAlias()
Local cAliasTEW := GetNextAlias()

Local oModelTFW := oModel:GetModel("TFWDETAIL")
Local oModelTFX := oModel:GetModel("TFXDETAIL")
Local oModelTFY := oModel:GetModel("TFYDETAIL")
Local oModelTFZ := oModel:GetModel("TFZDETAIL")

Local aTEVUpdate := {}

Private lMsErroAuto    := .F.
Private lMsHelpAuto    := .T.
Private lAutoErrNoFile := .F.

dbSelectArea("TCV")
TCV->(dbSetOrder(1))
TCV->(dbSeek(xFilial("TCV")+cCodApu))

While TCV->(!Eof()) .And. TCV->TCV_NUMAPU == cCodApu	
	aAdd( aPedApu, TCV->TCV_NUMPED )
	TCV->(dbSkip())
EndDo

lExtMed := (Len(aPedApu) > 0)

// Estorno para a tabela de recursos humanos
BeginSql Alias cAliasAB9

SELECT 
	AB9.AB9_FILIAL, AB9.AB9_NUMOS, AB9.AB9_CODTEC, AB9.AB9_SEQ 
FROM 
	%table:AB9% AB9
WHERE
	AB9.AB9_FILIAL = %xFilial:AB9%  AND
	AB9.AB9_ITAPUR = %Exp:cCodApu% 	AND				
	AB9.%NotDel%						 	  

EndSql

DbSelectArea("AB9")
AB9->( DbSetOrder( 1 ) )

While (cAliasAB9)->(!Eof())
	If AB9->(dbSeek(xFilial("AB9")+(cAliasAB9)->AB9_NUMOS+(cAliasAB9)->AB9_CODTEC+(cAliasAB9)->AB9_SEQ))
		Reclock("AB9",.F.)
		AB9->AB9_ITAPUR := ""
		MsUnlock()
	EndIf
	(cAliasAB9)->(dbSkip())
EndDo

// Estorno para a tabela de materiais de implantação
BeginSql Alias cAliasIMI

SELECT 
	TFS.TFS_FILIAL, TFS.TFS_CODIGO 
FROM 
	%table:TFS% TFS
WHERE
	TFS.TFS_FILIAL = %xFilial:TFS%  	AND
	TFS.TFS_ITAPUR = %Exp:cCodApu% 	AND				
	TFS.%NotDel%						 	  

EndSql

DbSelectArea("TFS")
TFS->( DbSetOrder( 1 ) )

While (cAliasIMI)->(!Eof())		
	If TFS->(dbSeek(xFilial("TFS")+(cAliasIMI)->TFS_CODIGO))
		Reclock("TFS",.F.)
		TFS->TFS_ITAPUR := ""
		MsUnlock()				
	EndIf
	(cAliasIMI)->(dbSkip())
EndDo

// Estorno para a tabela de materiais de consumo	
BeginSql Alias cAliasIMC

SELECT
	TFT.TFT_FILIAL, TFT.TFT_CODIGO
FROM 
	%table:TFT% TFT
WHERE
	TFT.TFT_FILIAL = %xFilial:TFT% 		AND 
	TFT.TFT_ITAPUR = %Exp:cCodApu% 	AND			
	TFT.%NotDel%		
EndSql

DbSelectArea("TFT")
TFT->( DbSetOrder( 1 ) )

(cAliasIMC)->(dbGoTop())

While (cAliasIMC)->(!Eof())		
	If TFT->(dbSeek(xFilial("TFT")+(cAliasIMC)->TFT_CODIGO))
		Reclock("TFT",.F.)
		TFT->TFT_ITAPUR := ""
		MsUnlock()				
	EndIf
	(cAliasIMC)->(dbSkip())
EndDo

// Estorno para a tabela de alocação de recursos
BeginSql Alias cAliasTEW

SELECT 
	TEW.TEW_FILIAL, TEW.TEW_CODMV 
FROM 
	%table:TEW% TEW
WHERE
	TEW.TEW_FILIAL = %xFilial:TEW%  	AND
	TEW.TEW_ITAPUR = %Exp:cCodApu% 	AND				
	TEW.%NotDel%						 	  

EndSql

DbSelectArea("TEW")
TEW->( DbSetOrder( 1 ) )

While (cAliasTEW)->(!Eof())		
	If TEW->(dbSeek(xFilial("TEW")+(cAliasTEW)->TEW_CODMV))
		Reclock("TEW",.F.)
		TEW->TEW_ITAPUR := ""
		MsUnlock()				
	EndIf
	(cAliasTEW)->(dbSkip())
EndDo

If lExtMed // Verifica se a medição fora do contrato

	For nI:=1 To Len(aPedApu)
	
		lMsErroAuto := .F.
		MSExecAuto({|x,y,z| Mata410(x,y,z)},{{"C5_NUM",aPedApu[nI],NIL}},{},5)

		If lMsErroAuto
			lRet := .F.
			If Empty(NomeAutoLog()) .OR. Empty(MemoRead(NomeAutoLog()))
				Help(,,'AT930ERRMD3',,STR0080,1,0)   //"Ocorreu erro na exclusão do pedido de cobrança"                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
			Else
				MostraErro()
			EndIf
			Exit
		Endif	
	
	Next nI
	
Else

	// Verificar a apuração dos itens do RH
	For nI:=1 To oModelTFW:Length()
		oModelTFW:GoLine(nI)	
		nPos := aScan(aCabMed, {|x| x[2] == oModelTFW:GetValue("TFW_NUMMED") })		
		If nPos == 0 .And. !Empty(oModelTFW:GetValue("TFW_NUMMED"))
			cCodPln := Posicione("TFL",1,xFilial("TFL")+oModelTFW:GetValue("TFW_CODTFL"),"TFL_PLAN")
			aAdd( aCabMed, { "CND_NUMMED", oModelTFW:GetValue("TFW_NUMMED"), cCodPln } )
			//aAdd( aCabMed, { "CND_NUMERO", cCodPln								, NIL } )
			nPos := aScan(aIteMed,{ |x| x[1] == oModelTFW:GetValue("TFW_NUMMED") } )
			If nPos == 0		
				aAdd( aIteMed, { oModelTFW:GetValue("TFW_NUMMED"), oModelTFW:GetValue("TFW_ITMED") } )
			EndIf		
		EndIf
	Next nI 
	
	// Verificar a apuração dos materiais de implantação
	For nI:=1 To oModelTFX:Length()
		oModelTFX:GoLine(nI)
		nPos := aScan(aCabMed, {|x| x[2] == oModelTFX:GetValue("TFX_NUMMED") })	
		If nPos == 0 .And. !Empty(oModelTFX:GetValue("TFX_NUMMED"))
			cCodPln := Posicione("TFL",1,xFilial("TFL")+oModelTFX:GetValue("TFX_CODTFL"),"TFL_PLAN")
			aAdd( aCabMed, { "CND_NUMMED", oModelTFX:GetValue("TFX_NUMMED"), cCodPln } )
			//aAdd( aCabMed, { "CND_NUMERO", cCodPln								, NIL } )
			nPos := aScan(aIteMed,{ |x| x[1] == oModelTFX:GetValue("TFX_NUMMED") } )
			If nPos == 0		
				aAdd( aIteMed, { oModelTFX:GetValue("TFX_NUMMED"), oModelTFX:GetValue("TFX_ITMED") } )
			EndIf		
		EndIf
	Next nI
	
	// Verificar a apuração dos materiais de consumo
	For nI:=1 To oModelTFY:Length()
		oModelTFY:GoLine(nI)	
		nPos := aScan(aCabMed, {|x| x[2] == oModelTFY:GetValue("TFY_NUMMED") })	
		If nPos == 0 .And. !Empty(oModelTFY:GetValue("TFY_NUMMED"))
			cCodPln := Posicione("TFL",1,xFilial("TFL")+oModelTFY:GetValue("TFY_CODTFL"),"TFL_PLAN")
			aAdd( aCabMed, { "CND_NUMMED", oModelTFY:GetValue("TFY_NUMMED"), cCodPln } )
			//aAdd( aCabMed, { "CND_NUMERO", cCodPln								, NIL } )
			nPos := aScan(aIteMed,{ |x| x[1] == oModelTFY:GetValue("TFY_NUMMED") } )
			If nPos == 0		
				aAdd( aIteMed, { oModelTFY:GetValue("TFY_NUMMED"), oModelTFY:GetValue("TFY_ITMED") } )
			EndIf
		EndIf	
	Next nI
	
	// Verificar a apuração das alocações de equipamentos
	For nK := 1 To oModel:GetModel('TFLDETAIL'):Length()
		oModel:GetModel('TFLDETAIL'):GoLine(nK)
		
		For nJ := 1 To oModel:GetModel('TFIPRODUT'):Length()
			oModel:GetModel('TFIPRODUT'):GoLine(nJ)
			
			For nI:=1 To oModelTFZ:Length()
				oModelTFZ:GoLine(nI)
				aAdd( aTEVUpdate, { oModelTFZ:GetValue('TFZ_CODTFI'),oModelTFZ:GetValue('TFZ_CODTEV'), oModelTFZ:GetValue('TFZ_QTDAPU') } )	
				nPos := aScan(aCabMed, {|x| x[2] == oModelTFZ:GetValue("TFZ_NUMMED") })	
				If nPos == 0 .And. !Empty(oModelTFZ:GetValue("TFZ_NUMMED"))
					cCodPln := Posicione("TFL",1,xFilial("TFL")+oModelTFZ:GetValue("TFZ_CODTFL"),"TFL_PLAN")
					aAdd( aCabMed, { "CND_NUMMED", oModelTFZ:GetValue("TFZ_NUMMED"), cCodPln } )
					//aAdd( aCabMed, { "CND_NUMERO", cCodPln								, NIL } )				
					nPos := aScan(aIteMed,{ |x| x[1] == oModelTFZ:GetValue("TFZ_NUMMED") } )
					If nPos == 0		
						aAdd( aIteMed, { oModelTFZ:GetValue("TFZ_NUMMED"), oModelTFZ:GetValue("TFZ_ITMED") } )
					EndIf
				EndIf	
			Next nI
			
		Next nJ
		
	Next nK
	
	//Atualiza o saldo da tabela TEV (cobrança da locação de equipamentos)
	DbSelectArea('TEV')
	TEV->(DbSetOrder(1))  // TEV_FILIAL+TEV_CODLOC+TEV_ITEM
	For nI := 1 To Len(aTEVUpdate)
		If TEV->(DbSeek(xFilial('TEV')+aTEVUpdate[nI,1]+aTEVUpdate[nI,2]))
			nJ := TEV->TEV_SLD + aTEVUpdate[nI,3]
			Reclock('TEV', .F.)
			TEV->TEV_SLD := nJ
			TEV->(MsUnlock())
		EndIf
	Next nI
	
	// Estorno para o GCT
	If Len(aCabMed) > 0
			
		For nI:=1 To Len(aCabMed)
			
			aCabTot := {}
			aItem   := {}
			
			aAdd( aCabTot, { aCabMed[nI][1], aCabMed[nI][2], NIL } )
			
			cCodRev := Posicione("CN9",1,xFilial("CN9")+FwFldGet("TFV_CONTRT"),"CN9_REVATU")
					
			aAdd( aCabTot, { "CND_CONTRA", FwFldGet("TFV_CONTRT"), NIL } )
			aAdd( aCabTot, { "CND_REVISA", cCodRev					 , NIL } )
			aAdd( aCabTot, { "CND_NUMERO", aCabMed[nI][3]			 , NIL } )				
			
			nPos := aScan(aIteMed,{ |x| x[1] == aCabMed[nI][2] } )		
			If nPos > 0
				aAdd( aItem, {} )	
				aAdd( aItem[Len(aItem)], { "CNE_ITEM", Alltrim(aIteMed[nPos][2]), Nil } ) 
			EndIf
	
			// Estorno da medição/apuração
			MsExecAuto({|a,b,c|, CNTA120(a,b,c)},aCabTot,aItem,7)
			If !LMsErroAuto
				lMsErroAuto:= .F.
				// Exclusão da medição/apuração
				MsExecAuto({|a,b,c|, CNTA120(a,b,c)},aCabTot,aItem,5)
				If lMsErroAuto
					lRet := .F.
					If Empty(NomeAutoLog()) .OR. Empty(MemoRead(NomeAutoLog()))
						Help(,,'AT930ERRMD5',, STR0081,1,0) //'Ocorreu erro na exclusão da medição.'
					Else
						MostraErro()
					EndIf
				EndIf
			Else
				lRet:= .F.
				If Empty(NomeAutoLog()) .OR. Empty(MemoRead(NomeAutoLog()))
					Help(,,'AT930ERRMD4',, STR0082,1,0) //'Ocorreu erro no estorno da medição.'
				Else
					MostraErro()
				EndIf
			EndIf
				
		Next nI	
	
	EndIf
	
EndIf	
	
Return lRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} At930Compt

Tela de seleção da competência.

@sample 	At930Compt() 

@param		cContrato - Contrato
@param		cRevis - Revisão
@param		cNumPlan - Número da Planilha
@param		cLocal - Local x Orçamento que será selecionado a Competência
	
@return	ExpL	aRet - array com valores da competência e parcela

@since		22/11/2013
@author	Serviços       
@version	P11.9   
/*/
//------------------------------------------------------------------------------//

Static Function At930Compt(cContrato,cRevis,cNumPlan,cLocal)
Local oDlg      := Nil
Local oOk		:= Nil
Local oBottom	:= Nil
Local oCombo	:= Nil
Local aAreaCNF  :=GetArea()
Local aCmboCmp  :={}
Local cCmboCmp  :=""
Local aRet      :={}
Local cTitulo	:= STR0050 // "Seleção de Competência"
Local cAliasCNF	:= "CNF" 
Local lRet	    := .F.
lOCAL cQuery    := ""
Local lOk       := .F.
Local cCronog   := ''

If !HasMedEven( cContrato, cRevis )
	DbSelectArea(cAliasCNF)
	DbSetOrder(1)
	cAliasCNF:= GetNextAlias()
	cQuery		:= "SELECT CNA_NUMERO, CNA_CONTRA, CNA_CRONOG, CNF_COMPET " 
	cQuery		+= " FROM " + RetSQLName("CNA")
	cQuery		+= " INNER JOIN " + RetSQLName("CNF")
	cQuery		+= " ON "+ RetSQLName("CNA")+".CNA_CRONOG = "+ RetSQLName("CNF")+".CNF_NUMERO"
	cQuery		+= " WHERE CNA_NUMERO ='"+cNumPlan+"'" 
	cQuery		+= " AND CNA_CONTRA ='"+cContrato+"'"
	cQuery		+= " AND CNA_REVISA ='"+cRevis+"'"
	cQuery		+= " AND CNF_CONTRA ='"+cContrato+"'"
	cQuery		+= " AND CNF_REVISA ='"+cRevis+"'"
	
	cQuery		:= ChangeQuery(cQuery)	
	DbUseArea(.T., "TOPCONN",TcGenQry(,,cQuery), cAliasCNF, .T., .T.)
	
	cCronog	:=	(cAliasCNF)->CNA_CRONOG
	
	While!(cAliasCNF)->(Eof()) 
		Aadd(aCmboCmp,(cAliasCNF)->CNF_COMPET)
		(cAliasCNF)->(DbSkip())
	EndDo
	
//	Cria a tela para a pesquisa dos campos e define a area a ser utilizada na tela 
	Define MsDialog oDlg TITLE cTitulo FROM 000, 000 To 200, 200 Pixel	
		
	oOk:= LoadBitMap(GetResources(), "LBOK")
	@ 001,020 SAY STR0051 + cLocal OF oDlg PIXEL SIZE 120,9 // "Local x Orçamento:"
	@ 020,020 SAY STR0052 OF oDlg PIXEL SIZE 80,9 // "Selecione a Competência:"
	@ 035,020 COMBOBOX oCombo VAR cCmboCmp ITEMS aCmboCmp OF oDlg SIZE 60,10 PIXEL;
	
	@ 060,020 Button oOk Prompt STR0035  Of oDlg Size 60, 010 Pixel //"Ok"
	oOk:bAction := { || lOk := .T., oDlg:End() }
	
	Activate MsDialog oDlg Centered
	
	If lOk
		Aadd(aRet,{cCmboCmp,Posicione("CNF",2,xFilial("CNF")+cContrato+cRevis+cCronog+cCmboCmp,"CNF_PARCEL"),cCronog})
	Else
		aRet := Nil
	EndIf
EndIf
RestArea(aAreaCNF)
		
Return aRet



//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At930Commit()

Realiza a Gravação dos Dados utilizando o Model

@param ExpO:Modelo de Dados da Tela de cadastro

@return ExpL: Retorna .T. quando houve sucesso na Gravação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At930Commit(oModel)

Local lRetorno := .T.
Local lConfirm 
Local nOperation	:= oModel:GetOperation()

If nOperation == 5					// Quando a operação for de estorno, questionará se realmente deseja realizar o estorno da apuração.

	If !IsBlind()
		lConfirm:= MsgYesNo(STR0053) // "Deseja realmente estornar a Apuração?"
	Else
		lConfirm	:= .T.
	EndIf
		
	If lConfirm == .T.
	
		Begin Transaction
	
		If !(lRetorno := At930Est(oModel))
			DisarmTransacation()
		Else			
			FWModelActive(oModel)
			FWFormCommit(oModel)
		EndIf
	
		End Transaction
		
	EndIf
	
Else				//Senão for exclusão, não haverá questionamento.
		
	Begin Transaction

	If IsBlind()
		lRetorno := At930Grv(oModel)
	Else
		MsgRun( STR0074, STR0073, {|| lRetorno := At930Grv(oModel) } ) // 'Processando Apuração  ' #### 'Aguarde...'
	EndIf

	If (!lRetorno)
		DisarmTransacation()
	Else			
		FWModelActive( oModel )
		
		If !IsBlind()
			MsgRun( STR0075, STR0073, {|| FWFormCommit( oModel ) } ) // 'Gerando Medição' #### 'Aguarde...'
			MsgInfo(STR0049) // "Apuração/Medição efetuada com sucesso."
		Else
			FWFormCommit( oModel )	
		EndIf
	EndIf

	End Transaction
	
EndIf

Return( lRetorno )


//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At930IniEst()

Atualiza as informações das listas, quando for executado o estorno.

@param 		ExpN:Numero da aba qual deseja carregar os dados
@param 		ExpC:Campo qual deseja atribuir o valor

@author 	Serviços 
@since  	16/12/2013
@version	P11.9 
@return 	Nil
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At930IniEst(nAba, cCampo)

Local uRet		  := ""
Local cCodTFF   := ""
Local cCodTFL   := ""
Local cCodTFI   := ""
Local cAliasTFZ := GetNextAlias()
Local cCodApu   := ""
Local nVlrTot   := 0

Do Case
	Case nAba == 1 ; cCodTFF := TFW->TFW_CODTFF ; cCodTFL := TFW->TFW_CODTFL
	Case nAba == 2 ; cCodTFF := TFX->TFX_CODTFF ; cCodTFL := TFX->TFX_CODTFL
	Case nAba == 3 ; cCodTFF := TFY->TFY_CODTFF ; cCodTFL := TFY->TFY_CODTFL	  
EndCase

If ! INCLUI

	If Right(cCampo,6) == "PRODUT" .Or. Right(cCampo,6) == "DSCPRO"
	
		dbSelectArea("TFF")
		TFF->(dbSetOrder(1))
			
		If TFF->(dbSeek(xFilial("TFF")+cCodTFF))
			If Right(cCampo,6) == "PRODUT"
				uRet := TFF->TFF_PRODUT
			Else
				uRet := Posicione("SB1",1,xFilial("SB1")+TFF->TFF_PRODUT,"B1_DESC")
			Endif  
		Endif  
	
	ElseIf Right(cCampo,5) == "LOCAL" .Or. Right(cCampo,6) == "DESCRI"  
	
		dbSelectArea("TFL")
		TFL->(dbSetOrder(1))		
				
		If TFL->(dbSeek(xFilial("TFL")+cCodTFL))		
			If Right(cCampo,5) == "LOCAL"
				uRet := TFL->TFL_LOCAL
			Else
				uRet := Posicione("ABS",1,xFilial("ABS")+TFL->TFL_LOCAL,"ABS_DESCRI")
			EndIf
		EndIf

	ElseIf cCampo == "TFZ_QTDE"
		
		dbSelectArea("TFI")
		TFI->(dbSetOrder(1))
		
		If TFI->(dbSeek(xFilial("TFI")+TFZ->TFZ_CODTFI))
			dbSelectArea("TEV")
			TEV->(dbSetOrder(1))
			If TEV->(dbSeek(xFilial("TEV")+TFZ->TFZ_CODTFI+TFZ->TFZ_CODTEV))		
				uRet := getVlrProp(	TFI->TFI_PERINI, TFI->TFI_PERFIM,; 
									   	TEV->TEV_QTDE, TFV->TFV_DTINI, TFV->TFV_DTFIM )
			EndIf 
		EndIf			
		
	ElseIf cCampo == "TFL_DISP" .Or. cCampo == "TFL_USO" .Or. ;
			cCampo == "TFL_MOBILI" .Or. cCampo == "TFL_VALTOT" .OR. ;
			cCampo == "TFI_DISP" .Or. cCampo == "TFI_USO" .Or. cCampo == "TFI_MOBILI"			
	
		cCodApu := TFV->TFV_CODIGO		
		
		If Left(cCampo,3) == "TFI"
			cCodTFL := TFI->TFI_CODPAI
			If !Empty(TFI->TFI_CODPAI)
				cCodTFI := "%TFZ.TFZ_CODTFI = " + TFI->TFI_COD + " AND %"
			Else
				cCodTFI := "% %"			
			EndIf		
		Else
			cCodTFL := TFL->TFL_CODIGO
			cCodTFI := "% %"
		EndIf		
		
		BeginSql Alias cAliasTFZ
		
			SELECT 
				TFZ.TFZ_APURAC, TFZ.TFZ_CODTFL, TFZ.TFZ_MODCOB, SUM(TFZ.TFZ_TOTAL) AS TOTAL 
			FROM 
				%table:TFZ% TFZ
			WHERE 
				TFZ.TFZ_FILIAL = %xFilial:TFZ% AND 
				TFZ.TFZ_APURAC = %Exp:cCodApu% AND	
				TFZ.TFZ_CODTFL = 	%Exp:cCodTFL% AND
				%Exp:cCodTFI%					 		 
				TFZ.%NotDel%
			GROUP BY 
				TFZ.TFZ_APURAC, TFZ.TFZ_CODTFL, TFZ.TFZ_MODCOB				
			
		EndSql
				
		While (cAliasTFZ)->(!Eof())						
			
			If cCampo <> "TFL_VALTOT"
				If (cAliasTFZ)->TFZ_MODCOB == "1" .And. Right(cCampo,3) == "USO"
					uRet := (cAliasTFZ)->TOTAL			
				ElseIf (cAliasTFZ)->TFZ_MODCOB == "2" .And. Right(cCampo,4) == "DISP"									
					uRet := (cAliasTFZ)->TOTAL				
				ElseIf (cAliasTFZ)->TFZ_MODCOB == "3" .And. Right(cCampo,6) == "MOBILI"
					uRet := (cAliasTFZ)->TOTAL				
				EndIf					
				
				If ! Empty(uRet)
					Exit
				EndIf 			
			Else 
				nVlrTot += (cAliasTFZ)->TOTAL
			EndIf 
			
			(cAliasTFZ)->(dbSkip())
									
		End		
		
		If cCampo == "TFL_VALTOT"
			uRet := nVlrTot
		EndIf				
				
	ElseIf cCampo == "TFW_TOTHOR" // Total apurado RH		
		uRet := TFW->TFW_HORAN + TFW->TFW_HORAE		 	
	ElseIf cCampo == "TFW_VLRTOT" // Total RH
		uRet := TFW->TFW_VLRMED + TFW->TFW_VLREXT	
	EndIf   	
	
Endif

Return(uRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  HasMedEven()
	Pesquisa se um determinado contrato possui configuração para receber medição eventual

@param 		ExpC:Código do contrato
@param 		ExpC:Sequência da Revisão

@author 	Serviços 
@since  	07/01/2014
@version	P11.9 
@return 	ExpL:possui(.T.) ou não (.F.) medição eventual configurada
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function HasMedEven( cCtr, cRev )

Local lRet := .F.

Local aSave  := GetArea()
Local aSaveCN9  := CN9->(GetArea())
Local aSaveCN1  := CN1->(GetArea())

DbSelectArea('CN9')
CN9->( DbSetOrder( 1 ) ) // CN9_FILIAL+CN9_NUMERO+CN9_REVISA

DbSelectArea('CN1')
CN1->( DbSetOrder( 1 ) ) // CN1_FILIAL+CN1_CODIGO+CN1_ESPCTR

If CN9->( DbSeek( xFilial('CN9')+cCtr+cRev ) ) .And. ;  // procura contrato
	CN1->( DbSeek( xFilial('CN1')+CN9->CN9_TPCTO + '2' ) ) .And. ;  // procura o tipo do contrato
	CN1->CN1_MEDEVE == '1' // possui medição eventual configurada

	lRet := .T.

EndIf

RestArea(aSaveCN1)
RestArea(aSaveCN9)
RestArea(aSave)

Return lRet

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At930VldSld()

Verifica se o saldo da medição do contrato, esta dentro do limite do cronograma financeiro.

@param 		ExpC:Contrato a ser utilzado na medicao
@param 		ExpC:Revisão do contrato a ser utilzado na medicao
@param 		ExpC:Cronograma financeiro do contrato a ser utilzado na medicao
@param 		ExpC:Competencia do contrato a ser utilzado na medicao
@param 		ExpN:Valor total da medição a ser consistido
@param 		ExpC:Indica o tipo de geração de excedentes selecionado pelo usuário na medição
@param 		ExpN:Valor total das horas extras

@author 	Serviços 
@since  	07/01/2014
@version	P11.9 
@return 	Nil
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At930VldSld(cContrato, cRevisao, cCronog, cComp, nValMed, cOpcHE, nVlrTotHE)

Local lRet    := .F.
Local nLimMed := 0
Local aArea   := GetArea()

Default cOpcHE 	:= "1" // por padrão considera normal+hora extra dentro do limite do contrato
Default nVlrTotHE 	:= 0

CN9->(dbSetOrder(1))

If CN9->(dbSeek(xFilial("CN9")+cContrato+cRevisao))
	
	dbSelectArea("CN1")
	CN1->(dbSetOrder(1))
	
	If CN1->(dbSeek(xFilial("CN1")+CN9->CN9_TPCTO))
	
		nLimMed := CN1->CN1_LMTMED
		
		dbSelectArea("CNF")
		CNF->(dbSetOrder(2))
				
		If CNF->(dbSeek(xFilial("CNF")+cContrato+cRevisao+cCronog+cComp))
			
			If cOpcHE == "2" // caso HE seja cobrada como excedente da medição
				nValMed -= nVlrTotHE
			EndIf
					
			lRet := ((CNF->CNF_SALDO+((CNF->CNF_VLPREV*nLimMed)/100)) >= nValMed )		
		EndIf
			 
	EndIf
	
EndIf
	
RestArea(aArea)
	
Return(lRet)


//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At930QDetRH()

Gera as informações do detalhes de horas apuradas do RH.

@param 		ExpC:Contrato a ser utilzado no detalhe
@param 		ExpC:Data Inicial da apuração/medição
@param 		ExpC:Data Final da apuração/medição
@param 		ExpC:Codigo do recurso humano a ser utilizado no detalhe
@param 		ExpC:Codigo do local a ser utilizado no detalhe
@param 		ExpC:Codigo da apuração para a pesquisa no estorno
@param 		ExpL:Para identificar se vai ser retornado dados para a tela ou processamento

@author 	Serviços 
@since  	13/02/2014
@version	P12 
@return 	ExpA: Array com os dados do detalhe do RH
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At930QDetRH(cContrato, cDataIni, cDataFim, cCodTFF, cCodTFL, cIdApur, lTela)

Local aRet      := {}
Local aHrNormal := {}
Local aTecHrN   := {}
Local aHrExtra  := {}
Local aTecHrE   := {}
Local aHrOsE    := {}
Local cHora 	  := ""
Local cMinutos  := "" 
Local cMod 	  := ""
Local cIdcABQ   := ""
Local cWhereCob := ""
Local nPos      := 0
Local nVlrTot   := 0
Local nHreTot   := 0
Local nTecHor   := 0
Local nValTot   := 0 
Local cAliasAB9 := GetNextAlias()
Local cAliasABR := GetNextAlias()

Local cRevCtr   := Posicione("CN9",7,xFilial("CN9")+cContrato+"05","CN9_REVISA")
Local cOperConc := if(Trim(Upper(TcGetDb())) $ "ORACLE,POSTGRES,DB2,INFORMIX","||","+")
Local cOperador := "%" + cOperConc + "%"

Local lFilTFF   := FindFunction("ExistFilTFF") .And. ExistFilTFF()

Default cIdApur := ""
Default lTela   := .T.

If Trim(Upper(TcGetDb())) $ "ORACLE,POSTGRES,DB2,INFORMIX"	
			
	//Calculo para horas
	cHora    := "(SUM(CAST(LEFT(ABR.ABR_TEMPO,2) AS INTEGER)) * 60)"
	
	//Calculo para minutos
	cMinutos := "SUM(CAST(RIGHT(ABR.ABR_TEMPO,2) AS INTEGER))" 
	
	cMod := "%Right( Concat( '00', Cast((" + cHora + "+" + cMinutos + ") / 60 as VarChar(2))),2)"
	cMod += " || ':' || "
	cMod += "Right( Concat( '00', Cast(Mod((" + cHora + "+" + cMinutos + "), 60) as VarChar(2))),2)%" 

Else

	//Calculo para horas
	cHora := "( Sum(datepart(hh,convert(varchar,ABR.ABR_TEMPO,108))) * 60 + " 
	cHora += "Sum(datepart(mi,convert(varchar,ABR.ABR_TEMPO,108))) ) / 60"
	
	//Calculos para os minutos
	cMinutos := "( Sum(datepart(hh,convert(varchar,ABR.ABR_TEMPO,108))) * 60 + " 
	cMinutos += "Sum(datepart(mi,convert(varchar,ABR.ABR_TEMPO,108))) ) % 60"

	//Horas formatadas
	cMod := "%Replicate('0', 2 - DataLength(LTrim(RTrim(Convert(Varchar, " + cHora + " ))))) + "
	cMod += "Convert(Varchar," + cHora + ") + ':' + "
 	cMod += "Replicate('0', 2 - DataLength(Ltrim(Rtrim(Convert(Varchar, " + cMinutos + "))))) + " 
	cMod += "Convert(Varchar," + cMinutos + ")%"
	   
EndIF	

cIdcABQ := "%ABQ.ABQ_CONTRT" + cOperConc + "ABQ.ABQ_ITEM" + cOperConc + "ABQ.ABQ_ORIGEM%"

If lMedExt	
	cWhereCob := "%TFF.TFF_COBCTR = '2' AND TFF.TFF_PRCVEN > 0%" 
Else	 
 	cWhereCob := "%TFF.TFF_COBCTR <> '2' %"
EndIf

// Aba detalhes Recursos Humanos - Horas Normais
IF !lFilTFF
	BeginSql Alias cAliasAB9
		
		SELECT
			AB9.AB9_NUMOS, AB9.AB9_SEQ, AB9.AB9_TOTFAT, AB6.AB6_EMISSA, AB9.AB9_DTCHEG,
			AB9.AB9_HRCHEG, AB9.AB9_DTSAID, AB9.AB9_HRSAID, TFF.TFF_CONTRT, TFF.TFF_CONREV, 
			TFF.TFF_LOCAL, ABS.ABS_DESCRI, ABB.ABB_CODTEC, AA1.AA1_NOMTEC, ABQ.ABQ_TOTAL, 
			TFF.TFF_PRCVEN, TFF.TFF_VALDES, TFF.TFF_QTDVEN
	  	FROM
			%table:ABB% ABB
		JOIN %table:AB9% AB9 ON 
			AB9.AB9_FILIAL = %xFilial:AB9% AND 
			AB9.AB9_ATAUT = ABB.ABB_CODIGO AND
			AB9.AB9_NUMOS = ABB.ABB_CHAVE  AND 
			RTrim(LTrim(AB9.AB9_ITAPUR))=%Exp:cIdApur% AND
			AB9.%NotDel%	
	   JOIN %table:AB7% AB7 ON 
	  		AB7.AB7_FILIAL = %xFilial:AB7% AND 
	  		AB7.AB7_NUMOS %Exp:cOperador% AB7.AB7_ITEM = AB9.AB9_NUMOS AND
			AB7.%NotDel% 
	   JOIN %table:AB6% AB6 ON 
	  		AB6.AB6_FILIAL = %xFilial:AB6% AND 
	  		AB6.AB6_NUMOS = AB7.AB7_NUMOS AND
			AB6.%NotDel% 
	  	JOIN %table:ABQ% ABQ ON 
			ABQ.ABQ_FILIAL = %xFilial:ABQ% AND 
			ABB.ABB_IDCFAL = %Exp:cIdcABQ%  AND
			ABQ.%NotDel%
		JOIN %table:TFF% TFF ON 
			TFF.TFF_FILIAL = %xFilial:TFF% AND		 
			TFF.TFF_COD = ABQ.ABQ_CODTFF   AND 
			TFF.TFF_COD = %Exp:cCodTFF%    AND
			%Exp:cWhereCob%				   AND	
			TFF.%NotDel%
		JOIN %table:TFL% TFL ON
			TFL.TFL_FILIAL = %xFilial:TFL%   AND 
			TFL.TFL_CODIGO = TFF.TFF_CODPAI  AND
			TFL.TFL_CODIGO = %Exp:cCodTFL%   AND 
			TFL.TFL_CONTRT = %Exp:cContrato% AND 
			TFL.TFL_CONREV = %Exp:cRevCtr%   AND		
			TFL.%NotDel% 
	   LEFT JOIN %table:ABS% ABS ON
			ABS.ABS_FILIAL = %xFilial:ABS% AND 
			ABS.ABS_LOCAL = TFL.TFL_LOCAL AND 
			ABS.%NotDel%
		LEFT JOIN %table:AA1% AA1 ON 
	  		AA1.AA1_FILIAL = %xFilial:AA1% AND 
	  		AA1.AA1_CODTEC = ABB.ABB_CODTEC AND 
	  		AA1.%NotDel%
		WHERE
			ABB.ABB_FILIAL = %xFilial:ABB% AND 
			ABB.ABB_CHEGOU = 'S' AND ABB.ABB_ATENDE = '1' AND 
			ABB.ABB_DTINI >= %Exp:cDataIni% AND 
			ABB.ABB_DTINI <= %Exp:cDataFim% AND 
			ABB.ABB_DTFIM >= %Exp:cDataIni% AND 
			ABB.ABB_DTFIM <= %Exp:cDataFim% AND
			ABQ.ABQ_CONTRT = %Exp:cContrato% AND
			ABB.%NotDel%  	 
		GROUP BY 
			AB9.AB9_NUMOS, AB9.AB9_SEQ, AB9.AB9_TOTFAT, AB6.AB6_EMISSA, AB9.AB9_DTCHEG,
			AB9.AB9_HRCHEG, AB9.AB9_DTSAID, AB9.AB9_HRSAID, TFF.TFF_CONTRT, TFF.TFF_CONREV, 
			TFF.TFF_LOCAL, ABS.ABS_DESCRI, ABB.ABB_CODTEC, AA1.AA1_NOMTEC, ABQ.ABQ_TOTAL, 
			TFF.TFF_PRCVEN, TFF.TFF_VALDES, TFF.TFF_QTDVEN
		ORDER BY
			ABB.ABB_CODTEC, AB9.AB9_DTCHEG,AB9.AB9_HRCHEG,AB9.AB9_DTSAID, AB9.AB9_HRSAID
				
			
	EndSql  
ELSE
	BeginSql Alias cAliasAB9
		
		SELECT
			AB9.AB9_NUMOS, AB9.AB9_SEQ, AB9.AB9_TOTFAT, AB6.AB6_EMISSA, AB9.AB9_DTCHEG,
			AB9.AB9_HRCHEG, AB9.AB9_DTSAID, AB9.AB9_HRSAID, TFF.TFF_CONTRT, TFF.TFF_CONREV, 
			TFF.TFF_LOCAL, ABS.ABS_DESCRI, ABB.ABB_CODTEC, AA1.AA1_NOMTEC, ABQ.ABQ_TOTAL, 
			TFF.TFF_PRCVEN, TFF.TFF_VALDES, TFF.TFF_QTDVEN
	  	FROM
			%table:ABB% ABB
		JOIN %table:AB9% AB9 ON 
			AB9.AB9_FILIAL = %xFilial:AB9% AND 
			AB9.AB9_ATAUT = ABB.ABB_CODIGO AND
			AB9.AB9_NUMOS = ABB.ABB_CHAVE  AND 
			RTrim(LTrim(AB9.AB9_ITAPUR))=%Exp:cIdApur% AND
			AB9.%NotDel%	
	   JOIN %table:AB7% AB7 ON 
	  		AB7.AB7_FILIAL = %xFilial:AB7% AND 
	  		AB7.AB7_NUMOS %Exp:cOperador% AB7.AB7_ITEM = AB9.AB9_NUMOS AND
			AB7.%NotDel% 
	   JOIN %table:AB6% AB6 ON 
	  		AB6.AB6_FILIAL = %xFilial:AB6% AND 
	  		AB6.AB6_NUMOS = AB7.AB7_NUMOS AND
			AB6.%NotDel% 
	  	JOIN %table:ABQ% ABQ ON 
			ABQ.ABQ_FILIAL = %xFilial:ABQ% AND 
			ABB.ABB_IDCFAL = %Exp:cIdcABQ%  AND
			ABQ.%NotDel%
		JOIN %table:TFF% TFF ON 
			TFF.TFF_FILIAL = %xFilial:TFF% AND		 
			TFF.TFF_FILIAL = ABQ.ABQ_FILTFF   AND 
			TFF.TFF_COD = ABQ.ABQ_CODTFF   AND
			TFF.TFF_COD = %Exp:cCodTFF%    AND
			%Exp:cWhereCob%				   AND	
			TFF.%NotDel%
		JOIN %table:TFL% TFL ON
			TFL.TFL_FILIAL = %xFilial:TFL%   AND 
			TFL.TFL_CODIGO = TFF.TFF_CODPAI  AND
			TFL.TFL_CODIGO = %Exp:cCodTFL%   AND 
			TFL.TFL_CONTRT = %Exp:cContrato% AND 
			TFL.TFL_CONREV = %Exp:cRevCtr%   AND		
			TFL.%NotDel% 
	   LEFT JOIN %table:ABS% ABS ON
			ABS.ABS_FILIAL = %xFilial:ABS% AND 
			ABS.ABS_LOCAL = TFL.TFL_LOCAL AND 
			ABS.%NotDel%
		LEFT JOIN %table:AA1% AA1 ON 
	  		AA1.AA1_FILIAL = %xFilial:AA1% AND 
	  		AA1.AA1_CODTEC = ABB.ABB_CODTEC AND 
	  		AA1.%NotDel%
		WHERE
			ABB.ABB_FILIAL = %xFilial:ABB% AND 
			ABB.ABB_CHEGOU = 'S' AND ABB.ABB_ATENDE = '1' AND 
			ABB.ABB_DTINI >= %Exp:cDataIni% AND 
			ABB.ABB_DTINI <= %Exp:cDataFim% AND 
			ABB.ABB_DTFIM >= %Exp:cDataIni% AND 
			ABB.ABB_DTFIM <= %Exp:cDataFim% AND
			ABQ.ABQ_CONTRT = %Exp:cContrato% AND
			ABB.%NotDel%  	 
		GROUP BY 
			AB9.AB9_NUMOS, AB9.AB9_SEQ, AB9.AB9_TOTFAT, AB6.AB6_EMISSA, AB9.AB9_DTCHEG,
			AB9.AB9_HRCHEG, AB9.AB9_DTSAID, AB9.AB9_HRSAID, TFF.TFF_CONTRT, TFF.TFF_CONREV, 
			TFF.TFF_LOCAL, ABS.ABS_DESCRI, ABB.ABB_CODTEC, AA1.AA1_NOMTEC, ABQ.ABQ_TOTAL, 
			TFF.TFF_PRCVEN, TFF.TFF_VALDES, TFF.TFF_QTDVEN
		ORDER BY
			ABB.ABB_CODTEC, AB9.AB9_DTCHEG,AB9.AB9_HRCHEG,AB9.AB9_DTSAID, AB9.AB9_HRSAID
				
			
	EndSql
ENDIF

While (cAliasAB9)->(!Eof())		

	IF lTela 
	
		aAdd( aHrNormal, { (cAliasAB9)->AB9_NUMOS		,	(cAliasAB9)->AB9_SEQ,;
						   (cAliasAB9)->AB9_TOTFAT		,	StoD((cAliasAB9)->AB6_EMISSA),;
						   StoD((cAliasAB9)->AB9_DTCHEG),	(cAliasAB9)->AB9_HRCHEG,  ;
						   StoD((cAliasAB9)->AB9_DTSAID),	(cAliasAB9)->AB9_HRSAID,;
						   (cAliasAB9)->TFF_CONTRT		,	(cAliasAB9)->TFF_CONREV,; 
						   (cAliasAB9)->TFF_LOCAL		,	(cAliasAB9)->ABS_DESCRI,;
						   (cAliasAB9)->ABB_CODTEC		,	(cAliasAB9)->AA1_NOMTEC })
						    
	Else						   
			
		nVlrCont := ((cAliasAB9)->TFF_PRCVEN - (cAliasAB9)->TFF_VALDES) * (cAliasAB9)->TFF_QTDVEN  
		nVlrHor  := nVlrCont / (cAliasAB9)->ABQ_TOTAL   
		nHorTot  := HoraToInt((cAliasAB9)->AB9_TOTFAT) * nVlrHor
		
		nPos := aScan( aTecHrN, {|x| x[1] == (cAliasAB9)->ABB_CODTEC } )
	
		If nPos == 0		
			aAdd( aTecHrN, { (cAliasAB9)->ABB_CODTEC, nVlrHor, HoraToInt((cAliasAB9)->AB9_TOTFAT), nHorTot } )		
		Else
		
			nTecHor := aTecHrN[nPos][3] + HoraToInt((cAliasAB9)->AB9_TOTFAT)
			nValTot := aTecHrN[nPos][4] + nHorTot
			
			aTecHrN[nPos][3] := nTecHor
			aTecHrN[nPos][4] := nValTot		
			 	
		EndIf
		
	EndIf	
							   	
	(cAliasAB9)->(dbSkip())
	
EndDo

// Aba detalhes Recursos Humanos - Horas Extras
IF !lFilTFF

	BeginSql Alias cAliasABR
		
		SELECT 
			AB9.AB9_NUMOS, AB9.AB9_SEQ, AB9.AB9_TOTFAT, AB6.AB6_EMISSA, AB9.AB9_DTCHEG, 
			AB9.AB9_HRCHEG, AB9.AB9_DTSAID, AB9.AB9_HRSAID, TFF.TFF_CONTRT, TFF.TFF_CONREV, 
			TFF.TFF_LOCAL, ABS.ABS_DESCRI, ABB.ABB_CODTEC, AA1.AA1_NOMTEC, ABQ.ABQ_TOTAL, 
			TFF.TFF_PRCVEN, TFF.TFF_VALDES, TFF.TFF_QTDVEN, ABR.ABR_MOTIVO, ABN.ABN_DESC, 
			TFU.TFU_CODIGO, TFU.TFU_VALOR, %Exp:cMod% TOT_HOR							 					 
		FROM 
	  		%table:ABB% ABB
		JOIN %table:AB9% AB9 ON 
			AB9.AB9_FILIAL = %xFilial:AB9% AND 
			AB9.AB9_ATAUT = ABB.ABB_CODIGO AND
			AB9.AB9_NUMOS = ABB.ABB_CHAVE  AND 
			RTrim(LTrim(AB9.AB9_ITAPUR))=%Exp:cIdApur% AND
			AB9.%NotDel%		
		JOIN %table:AB7% AB7 ON 
	  		AB7.AB7_FILIAL = %xFilial:AB7% AND 
	  		AB7.AB7_NUMOS %Exp:cOperador% AB7.AB7_ITEM = AB9.AB9_NUMOS AND
			AB7.%NotDel% 
	   JOIN %table:AB6% AB6 ON 
	  		AB6.AB6_FILIAL = %xFilial:AB6% AND 
	  		AB6.AB6_NUMOS = AB7.AB7_NUMOS AND
			AB6.%NotDel% 
	  	JOIN %table:ABQ% ABQ ON 
			ABQ.ABQ_FILIAL = %xFilial:ABQ% AND 
			ABB.ABB_IDCFAL = %Exp:cIdcABQ%  AND
			ABQ.%NotDel%		
		JOIN %table:TFF% TFF ON 
			TFF.TFF_FILIAL = %xFilial:TFF% AND 
			TFF.TFF_COD = ABQ.ABQ_CODTFF AND 
			TFF.TFF_COD = %Exp:cCodTFF%   AND
			%Exp:cWhereCob%				   AND		
			TFF.%NotDel%
		JOIN %table:TFL% TFL ON
			TFL.TFL_FILIAL = %xFilial:TFL%   AND 
			TFL.TFL_CODIGO = TFF.TFF_CODPAI  AND 
			TFL.TFL_CODIGO = %Exp:cCodTFL%   AND
			TFL.TFL_CONTRT = %Exp:cContrato% AND 
			TFL.TFL_CONREV = %Exp:cRevCtr%   AND 
			TFL.%NotDel%
		JOIN %table:ABR% ABR ON
			ABR.ABR_FILIAL = %xFilial:ABR%  AND 
			ABR.ABR_AGENDA = ABB.ABB_CODIGO AND
			ABR.ABR_DTINI >= %Exp:cDataIni% AND 
			ABR.ABR_DTFIM <= %Exp:cDataFim% AND
			ABR.%NotDel% 
		JOIN %table:ABN% ABN ON
			ABN.ABN_FILIAL = %xFilial:ABN% AND 
			ABN.ABN_CODIGO = ABR.ABR_MOTIVO AND	
			ABN.ABN_TIPO = '04' 				AND 	 
			ABN.%NotDel%
		LEFT JOIN %table:TFU% TFU ON
			TFU.TFU_FILIAL = %xFilial:TFU%  AND
			TFU.TFU_CODTFF = TFF.TFF_COD    AND		 
			TFU.TFU_CODABN = ABR.ABR_MOTIVO AND		 
			TFU.%NotDel% 
	   LEFT JOIN %table:ABS% ABS ON
			ABS.ABS_FILIAL = %xFilial:ABS% AND 
			ABS.ABS_LOCAL = TFL.TFL_LOCAL AND 
			ABS.%NotDel%
		LEFT JOIN %table:AA1% AA1 ON 
	  		AA1.AA1_FILIAL = %xFilial:AA1% AND 
	  		AA1.AA1_CODTEC = ABB.ABB_CODTEC AND 
	  		AA1.%NotDel%
		WHERE
			ABB.ABB_FILIAL = %xFilial:ABB% AND 
			ABB.ABB_CHEGOU = 'S' AND ABB.ABB_ATENDE = '1' AND 
			ABB.ABB_DTINI >= %Exp:cDataIni% AND 
			ABB.ABB_DTINI <= %Exp:cDataFim% AND 
			ABB.ABB_DTFIM >= %Exp:cDataIni% AND 
			ABB.ABB_DTFIM <= %Exp:cDataFim% AND 
			ABQ.ABQ_CONTRT = %Exp:cContrato% AND
			ABB.%NotDel%	
		GROUP BY 
			AB9.AB9_NUMOS, AB9.AB9_SEQ, AB9.AB9_TOTFAT, AB6.AB6_EMISSA, AB9.AB9_DTCHEG, 
			AB9.AB9_HRCHEG, AB9.AB9_DTSAID, AB9.AB9_HRSAID, TFF.TFF_CONTRT, TFF.TFF_CONREV, 
			TFF.TFF_LOCAL, ABS.ABS_DESCRI, ABB.ABB_CODTEC, AA1.AA1_NOMTEC, ABQ.ABQ_TOTAL, 
			TFF.TFF_PRCVEN, TFF.TFF_VALDES, TFF.TFF_QTDVEN, ABR.ABR_MOTIVO, ABN.ABN_DESC, 
			TFU.TFU_CODIGO, TFU.TFU_VALOR
		ORDER BY
			ABB.ABB_CODTEC, AB9.AB9_DTCHEG,AB9.AB9_HRCHEG,AB9.AB9_DTSAID, AB9.AB9_HRSAID
		
	
	EndSql
ELSE
	BeginSql Alias cAliasABR
		
		SELECT 
			AB9.AB9_NUMOS, AB9.AB9_SEQ, AB9.AB9_TOTFAT, AB6.AB6_EMISSA, AB9.AB9_DTCHEG, 
			AB9.AB9_HRCHEG, AB9.AB9_DTSAID, AB9.AB9_HRSAID, TFF.TFF_CONTRT, TFF.TFF_CONREV, 
			TFF.TFF_LOCAL, ABS.ABS_DESCRI, ABB.ABB_CODTEC, AA1.AA1_NOMTEC, ABQ.ABQ_TOTAL, 
			TFF.TFF_PRCVEN, TFF.TFF_VALDES, TFF.TFF_QTDVEN, ABR.ABR_MOTIVO, ABN.ABN_DESC, 
			TFU.TFU_CODIGO, TFU.TFU_VALOR, %Exp:cMod% TOT_HOR							 					 
		FROM 
	  		%table:ABB% ABB
		JOIN %table:AB9% AB9 ON 
			AB9.AB9_FILIAL = %xFilial:AB9% AND 
			AB9.AB9_ATAUT = ABB.ABB_CODIGO AND
			AB9.AB9_NUMOS = ABB.ABB_CHAVE  AND 
			RTrim(LTrim(AB9.AB9_ITAPUR))=%Exp:cIdApur% AND
			AB9.%NotDel%		
		JOIN %table:AB7% AB7 ON 
	  		AB7.AB7_FILIAL = %xFilial:AB7% AND 
	  		AB7.AB7_NUMOS %Exp:cOperador% AB7.AB7_ITEM = AB9.AB9_NUMOS AND
			AB7.%NotDel% 
	   JOIN %table:AB6% AB6 ON 
	  		AB6.AB6_FILIAL = %xFilial:AB6% AND 
	  		AB6.AB6_NUMOS = AB7.AB7_NUMOS AND
			AB6.%NotDel% 
	  	JOIN %table:ABQ% ABQ ON 
			ABQ.ABQ_FILIAL = %xFilial:ABQ% AND 
			ABB.ABB_IDCFAL = %Exp:cIdcABQ%  AND
			ABQ.%NotDel%		
		JOIN %table:TFF% TFF ON 
			TFF.TFF_FILIAL = %xFilial:TFF% AND
			TFF.TFF_FILIAL = ABQ.ABQ_FILTFF AND 
			TFF.TFF_COD = ABQ.ABQ_CODTFF AND 
			TFF.TFF_COD = %Exp:cCodTFF%   AND
			%Exp:cWhereCob%				   AND		
			TFF.%NotDel%
		JOIN %table:TFL% TFL ON
			TFL.TFL_FILIAL = %xFilial:TFL%   AND 
			TFL.TFL_CODIGO = TFF.TFF_CODPAI  AND 
			TFL.TFL_CODIGO = %Exp:cCodTFL%   AND
			TFL.TFL_CONTRT = %Exp:cContrato% AND 
			TFL.TFL_CONREV = %Exp:cRevCtr%   AND 
			TFL.%NotDel%
		JOIN %table:ABR% ABR ON
			ABR.ABR_FILIAL = %xFilial:ABR%  AND 
			ABR.ABR_AGENDA = ABB.ABB_CODIGO AND
			ABR.ABR_DTINI >= %Exp:cDataIni% AND 
			ABR.ABR_DTFIM <= %Exp:cDataFim% AND
			ABR.%NotDel% 
		JOIN %table:ABN% ABN ON
			ABN.ABN_FILIAL = %xFilial:ABN% AND 
			ABN.ABN_CODIGO = ABR.ABR_MOTIVO AND	
			ABN.ABN_TIPO = '04' 				AND 	 
			ABN.%NotDel%
		LEFT JOIN %table:TFU% TFU ON
			TFU.TFU_FILIAL = %xFilial:TFU%  AND
			TFU.TFU_CODTFF = TFF.TFF_COD    AND		 
			TFU.TFU_CODABN = ABR.ABR_MOTIVO AND		 
			TFU.%NotDel% 
	   LEFT JOIN %table:ABS% ABS ON
			ABS.ABS_FILIAL = %xFilial:ABS% AND 
			ABS.ABS_LOCAL = TFL.TFL_LOCAL AND 
			ABS.%NotDel%
		LEFT JOIN %table:AA1% AA1 ON 
	  		AA1.AA1_FILIAL = %xFilial:AA1% AND 
	  		AA1.AA1_CODTEC = ABB.ABB_CODTEC AND 
	  		AA1.%NotDel%
		WHERE
			ABB.ABB_FILIAL = %xFilial:ABB% AND 
			ABB.ABB_CHEGOU = 'S' AND ABB.ABB_ATENDE = '1' AND 
			ABB.ABB_DTINI >= %Exp:cDataIni% AND 
			ABB.ABB_DTINI <= %Exp:cDataFim% AND 
			ABB.ABB_DTFIM >= %Exp:cDataIni% AND 
			ABB.ABB_DTFIM <= %Exp:cDataFim% AND 
			ABQ.ABQ_CONTRT = %Exp:cContrato% AND
			ABB.%NotDel%	
		GROUP BY 
			AB9.AB9_NUMOS, AB9.AB9_SEQ, AB9.AB9_TOTFAT, AB6.AB6_EMISSA, AB9.AB9_DTCHEG, 
			AB9.AB9_HRCHEG, AB9.AB9_DTSAID, AB9.AB9_HRSAID, TFF.TFF_CONTRT, TFF.TFF_CONREV, 
			TFF.TFF_LOCAL, ABS.ABS_DESCRI, ABB.ABB_CODTEC, AA1.AA1_NOMTEC, ABQ.ABQ_TOTAL, 
			TFF.TFF_PRCVEN, TFF.TFF_VALDES, TFF.TFF_QTDVEN, ABR.ABR_MOTIVO, ABN.ABN_DESC, 
			TFU.TFU_CODIGO, TFU.TFU_VALOR
		ORDER BY
			ABB.ABB_CODTEC, AB9.AB9_DTCHEG,AB9.AB9_HRCHEG,AB9.AB9_DTSAID, AB9.AB9_HRSAID
		
	
	EndSql
ENDIF

While (cAliasABR)->(!Eof())
		
	If Len(Alltrim((cAliasABR)->TFU_CODIGO)) > 0 // Campos de hora extra
		nVlrHor  := (cAliasABR)->TFU_VALOR
		nHorTot  := HoraToInt((cAliasABR)->TOT_HOR) * nVlrHor
	Else
		nVlrCont := ((cAliasABR)->TFF_PRCVEN - (cAliasABR)->TFF_VALDES) * (cAliasABR)->TFF_QTDVEN  
		nVlrHor  := nVlrCont / (cAliasABR)->ABQ_TOTAL   
		nHorTot  := HoraToInt((cAliasABR)->TOT_HOR) * nVlrHor
	EndIf

	IF lTela
	
		aAdd( aHrOsE, { (cAliasABR)->AB9_NUMOS		,	(cAliasABR)->AB9_SEQ,;
						   (cAliasABR)->ABR_MOTIVO	    ,  (cAliasABR)->ABN_DESC,;
						   AllTrim((cAliasABR)->TOT_HOR),	StoD((cAliasABR)->AB6_EMISSA),;
						   StoD((cAliasABR)->AB9_DTCHEG),	(cAliasABR)->AB9_HRCHEG,  ;
						   StoD((cAliasABR)->AB9_DTSAID),	(cAliasABR)->AB9_HRSAID,;
						   (cAliasABR)->TFF_CONTRT		,	(cAliasABR)->TFF_CONREV,; 
						   (cAliasABR)->TFF_LOCAL		,	(cAliasABR)->ABS_DESCRI,;
						   (cAliasABR)->ABB_CODTEC		,	(cAliasABR)->AA1_NOMTEC })
		
		nPos := aScan( aHrExtra, {|x| x[1]== (cAliasABR)->ABR_MOTIVO } )
		
		If nPos > 0	
		
			nHreTot := HoraToInt(aHrExtra[nPos][3]) + HoraToInt((cAliasABR)->TOT_HOR)
			nVlrTot := aHrExtra[nPos][5] + nHorTot
			
			aHrExtra[nPos][3] := AllTrim(IntToHora(nHreTot))
			aHrExtra[nPos][5] := Round(nVlrTot,2)
			
		Else
			aAdd(aHrExtra, {(cAliasABR)->ABR_MOTIVO, (cAliasABR)->ABN_DESC,;
				 			 AllTrim((cAliasABR)->TOT_HOR), Round(nVlrHor,2), Round(nHorTot,2) })		 
		EndIf
		
	Else 						
				
		nPos := aScan( aTecHrE, {|x| x[1] == (cAliasABR)->ABB_CODTEC .And. x[5] == (cAliasABR)->ABR_MOTIVO } )
	
		If nPos == 0		
			
			aAdd( aTecHrE, { (cAliasABR)->ABB_CODTEC,; 
								nVlrHor,;
								HoraToInt((cAliasABR)->TOT_HOR),;
								nHorTot,; 
								(cAliasABR)->ABR_MOTIVO } )
							    		
		Else
		
			nTecHor := aTecHrE[nPos][3] + HoraToInt((cAliasABR)->TOT_HOR)
			nValTot := aTecHrE[nPos][4] + nHorTot
			
			aTecHrE[nPos][3] := nTecHor
			aTecHrE[nPos][4] := nValTot		
			 	
		EndIf
		
		nPos := aScan( aTecHrN, {|x| x[1] == (cAliasABR)->ABB_CODTEC } )
		
		If nPos > 0
		
			nTecHor := aTecHrN[nPos][3] - HoraToInt((cAliasABR)->TOT_HOR)
			nValTot := aTecHrN[nPos][2] * nTecHor
			
			aTecHrN[nPos][3] := nTecHor
			aTecHrN[nPos][4] := nValTot	
		
		EndIf
		 
	Endif 		
	
	(cAliasABR)->(dbSkip())	
	
EndDo

IF lTela 
	aAdd( aRet, { aHrNormal, aHrOsE, aHrExtra } )
Else 
	aAdd( aRet, { aTecHrN, aTecHrE } )
Endif 	

Return(aRet)


//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  AT930VldCt()

Valida se o contrato está com medição automatica

@param ExpO:Modelo de Dados da Tela de cadastro

@return ExpL: Retorna .T. quando não estiver com medição automatica
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function AT930VldCt(oModel)

Local aArea 	:= GetArea()
Local lRet 	:= .T.
Local cTpCont	:= ""

If oModel:GetOperation() != MODEL_OPERATION_DELETE
	
	If !lMedExt
	
		DbSelectArea("CN9")
		DbSetOrder(1)		
		DbSelectArea("CN1")
		DbSetOrder(1)
		
		If CN9->(DbSeek(xFilial("CN9")+MV_PAR01))
			cTpCont := CN9->CN9_TPCTO
			If CN1->(DbSeek(xFilial("CN1")+cTpCont))
				If CN1->CN1_MEDAUT == "1"
					Help(,,'AT740CLIFAT',,STR0072,1,0)		//"Não é possível a medição ou apuração para um contrato com medição automática"	
					lRet := .F.
				EndIf
			EndIf	
		Endif
		
	EndIf
		
EndIf

RestArea(aArea)

Return lRet


//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  AT930Tes()

Retorna a TES do orçamento de serviços para a geração do pedido

@param ExpC:Tipo da TES a ser retornada
@param ExpC:Codigo do recurso a ser pesquisado

@author 	Serviços 
@since  	25/04/2014
@version	P12 

/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function AT930Tes( cTipo, cCodTFF )

Local cRet      := ""
Local aArea	  := GetArea()
Local cAliasTES := GetNextAlias()

BeginSql Alias cAliasTES

	SELECT 
		TFJ.TFJ_TES 
	FROM 
		%table:TFF% TFF
	JOIN %table:TFL% TFL ON 
		TFL.TFL_FILIAL = %xFilial:TFL% AND	
		TFL.TFL_CODIGO = TFF.TFF_CODPAI AND 
		TFL.%NotDel%
	JOIN %table:TFJ% TFJ ON
		TFJ.TFJ_FILIAL = %xFilial:TFJ% AND 
		TFJ.TFJ_CODIGO = TFL.TFL_CODPAI AND 
		TFJ.%NotDel%
	WHERE 
		TFF.TFF_FILIAL = %xFilial:TFF% AND 
		TFF.TFF_COD = %Exp:cCodTFF% AND 
		TFF.%NotDel%
	
EndSql
		
cRet := (cAliasTES)->TFJ_TES
	
RestArea(aArea)

Return(cRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At930HePar()
	Valida a seleção do tipo de geração das horas extras
	Verifica se o parâmetro MV_CNBTEXC está configurado para permitir a geração de excedentes pelo GCT

@author 	Serviços 
@since  	04/09/2014
@version	P12 
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At930HePar()

Local lRet := .T.
Local lPermExce := ( GetMv("MV_CNBTEXC",.F.,"N")=="S" ) // verifica se o parãmetro está habilitado 

If M->TFV_HREXTR=="2" .And. !lPermExce
	lRet := .F.
	Help(,,"At930HePar",,STR0083,1,0)
EndIf

Return lRet