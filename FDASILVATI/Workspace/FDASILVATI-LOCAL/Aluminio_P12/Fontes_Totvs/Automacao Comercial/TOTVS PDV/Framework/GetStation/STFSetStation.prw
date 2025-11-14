#INCLUDE "PROTHEUS.CH"

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/{Protheus.doc} STFSetStat
Grava o(s) valor(es) do(s) campo(s) da SLG

@param   	uCampos - Informa o campo ou os campos que deseja atualizar o valor da SLG
@author  	Vendas & CRM
@version 	P12
@since   	30/03/2012
@return  	lSet - Retorna se o campo foi gravado ou não
@obs     
@sample
/*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
Function STFSetStat(aCampos)

	Local aArea		:= GetArea() 				//Salva area
	Local lSet		:= .T. //Retorno da função
	Local nI		:= 0
	Local lMobile			:= STFGetCfg("lMobile", .F.)	//Smart Client Mobile  
	Local lFound	:= .F. //Localizou o registro

	lMobile := ValType(lMobile) == "L" .AND. lMobile  	
	
	
	DbSelectArea("SLG")                                      
	DbSetOrder(1)
	If (lFound := DbSeek(xFilial("SLG") + cEstacao))  .OR. lMobile
		
		If RecLock("SLG", !lFound)
	
			If !lFound //Mobile pode ter a estação configurada diretamente pelo Wizard
				Replace LG_FILIAL With xFilial("SLG") 
				Replace LG_CODIGO With cEstacao
			EndIf
				
			For nI := 1 To Len(aCampos)
			
				FieldPut( FieldPos( If(! Left(aCampos[nI, 1],3) == "LG_","LG_","") + aCampos[nI, 1]), aCampos[nI, 2])
				
				
			Next nI			
		
			
			SLG->(MsUnLock())
			

		
		EndIf
			

	Else
		lSet := .F.
	EndIf
	
RestArea(aArea)	

Return lSet

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/{Protheus.doc} STFSendSta
Grava o(s) valor(es) do(s) campo(s) da SLG recebido via componente de comunicação

@param1   	cFilStation - Filial da Estação
@param2   	cCodigo - Codigo da Estação
@param3   	aDados - Dados da Estação
@author  	Vendas & CRM
@version 	P12
@since   	30/03/2012
@return  	lSet - Retorna se o campo foi gravado ou não
@obs     
@sample
/*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ

Function STFSendSta( cFilStation , cCodigo , aDados )
 
Local aArea		:= GetArea()	 //	Guarda area 
Local lRet      :=    .T.		//  Retorno
Local nX		:= 0            //contado

Default cFilstation 	:= ""
Default cCodigo         := "" 
Default aDados          := {}  

DbSelectArea("SLG")
DbSetOrder(1)//LG_FILIAL+LG_CODIGO

If DbSeek( cFilstation + cCodigo  )

      Reclock( "SLG", .F. )   
            
      For nX := 1 To Len(aDados)
            Replace SLG->&(aDados[nX][1])      with aDados[nX][2]
      Next nI
            
      MsUnlock()
      
      lRet := .T.
      
EndIf

RestArea(aArea)

Return lRet


//--------------------------------------------------------
/*/{Protheus.doc} STFSetTefStat
Grava o(s) valor(es) do(s) campo(s) da MDG

@param   	aCampos - Informa o campo ou os campos que deseja atualizar o valor da MDG
@author  	Varejo
@version 	P11.8
@since   	02/036/2015
@return  	lSet - Retorna se o campo foi gravado ou não
@obs     
@sample
/*/
//--------------------------------------------------------
Function STFSetTefStat(aCampos)

Local aArea		:= GetArea()	//Salva area
Local lSet			:= .T. 		//Retorno da função 
Local nI			:= 0			//Contador
Local lMobile			:= STFGetCfg("lMobile", .F.)	//Smart Client Mobile  
Local lFound	:= .F. //Localizou o registro

	lMobile := ValType(lMobile) == "L" .AND. lMobile
	
Default aCampos := {}
	
DbSelectArea("MDG")                                      
DbSetOrder(1)//MDG_FILIAL+MDG_CODEST	
If (lFound := DbSeek(xFilial("MDG") + cEstacao) ) .OR. lMobile 
	
	If RecLock("MDG", !lFound)
		//Mobile pode tef o TEF configurado pelo Wizard sem criar a estação
		If !lFound
			REPLACE MDG_FILIAL With xFilial("MDG")
			REPLACE MDG_CODEST With cEstacao
		EndIf
			
		For nI := 1 To Len(aCampos)
			FieldPut( FieldPos( If(! Left(aCampos[nI, 1],3) == "MDG_","MDG_","") + aCampos[nI, 1]), aCampos[nI, 2])
		Next nI			
		
		MDG->(MsUnLock())
	
	EndIf

Else
	lSet := .F.
EndIf
	
RestArea(aArea)	

Return lSet

