#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"    
 
//-------------------------------------------------------------------
/*/{Protheus.doc} CRM980EventBRAFIS
Classe responsável pelo evento das regras de negócio da 
localização Brasil fiscal.

@type 		Classe
@author 	Squad CRM / FAT
@version	12.1.17 / Superior
@since		24/05/2017 
/*/
//-------------------------------------------------------------------
Class CRM980EventBRAFIS From FwModelEvent 
	
	Data lHistFiscal	As Logical
	Data aCmps			As Array
		
	Method New() CONSTRUCTOR
	
	//---------------------
	// PosValid do Model.
	//---------------------
	Method ModelPosVld()
		
	//-------------------------------------------------------------------
	// Bloco com regras de negócio dentro da transação do modelo de dados.
	//-------------------------------------------------------------------
	Method InTTS()
	
	Method Destroy()
			
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New
Metodo responsável pela construção da classe.

@type 		Método
@author 	Squad CRM / FAT
@version	12.1.17 / Superior
@since		24/05/2017 
/*/
//-------------------------------------------------------------------
Method New() Class CRM980EventBRAFIS
	Self:lHistFiscal	:= HistFiscal()
	Self:aCmps			:= {}	
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelPosVld
Método responsável por executar as validações das regras de negócio
do Fiscal antes da gravação do formulario.
Se retornar falso, não permite gravar.

@type 		Método

@param 		oModel	,objeto	,Modelo de dados de Clientes.
@param 		cID		,caracter	,Identificador do sub-modelo.

@author 	Squad CRM / FAT
@version	12.1.17 / Superior
@since		24/05/2017 
/*/
//-------------------------------------------------------------------
Method ModelPosVld(oModel,cID) Class CRM980EventBRAFIS
	Local lValid 		:= .T.
	Local nOperation	:= oModel:GetOperation()
	Local oMdlSA1		:= oModel:GetModel("SA1MASTER")
	Local bCampoSA1  	:= { |x| SA1->(Field(x)) }
	
	If ( nOperation == MODEL_OPERATION_UPDATE )
		
		If Self:lHistFiscal
			//---------------------------------------------
			// Salva dados antes da alteracao.
			//---------------------------------------------
			Self:aCmps := RetCmps("SA1",bCampoSA1)
			oMdlSA1:LoadValue("A1_IDHIST", IdHistFis())
		EndIf
		
	EndIf
Return lValid
 
//-------------------------------------------------------------------
/*/{Protheus.doc} InTTS
Método responsável por executar regras de negócio do Fiscal dentro da
transação do modelo de dados.

@type 		Método

@param 		oModel	,objeto	,Modelo de dados de Clientes.
@param 		cID		,caracter	,Identificador do sub-modelo.

@author 	Squad CRM / FAT
@version	12.1.17 / Superior
@since		24/05/2017 
/*/
//-------------------------------------------------------------------
Method InTTS(oModel,cID) Class CRM980EventBRAFIS
	Local nOperation	:= oModel:GetOperation()
	
	If ( nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE )
		//---------------------------------------
		// Gravacao do Historico das alterações
		//---------------------------------------
		If Self:lHistFiscal
			GrvHistFis("SA1", "SS2", Self:aCmps ) 
		EndIf
	EndIf
	
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} Destroy
Metodo responsável por destruir os atributos da classe como 
arrays e objetos.

@type 		Método
@author 	Squad CRM / FAT
@version	12.1.17 / Superior
@since		19/05/2017 
/*/
//-------------------------------------------------------------------
Method Destroy() Class CRM980EventBRAFIS
	aSize(Self:aCmps,0)
	Self:aCmps := Nil
Return Nil