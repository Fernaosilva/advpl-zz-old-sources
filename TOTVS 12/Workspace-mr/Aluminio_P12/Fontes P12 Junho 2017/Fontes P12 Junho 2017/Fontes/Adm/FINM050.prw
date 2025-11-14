#Include 'Protheus.ch'
#INCLUDE 'FWMVCDEF.CH'

STATIC aDeParaFK5 := FINListaCampos('FK5')
STATIC aDeParaFK8 := FINListaCampos('FK8')
STATIC aDeParaFK9 := FINListaCampos('FK9')

Function FINM050()

Return

/*/{Protheus.doc}ModelDef
Criação do Modelo de dados - Adiantamento a Receber.
@author William Matos Gundim Junior
@since  14/03/2014
@version 12
/*/
Static Function ModelDef()
Local oModel 	 := MPFormModel():New('FINM040' ,/*PreValidacao*/,/*{|oModel| FINM050Pos(oModel)}*/, {|oModel| FINM050Grv(oModel)},/*bCancel*/ )
Local oCab		 := FWFormModelStruct():New()
Local oStruFKA := FWFormStruct(1,'FKA') //
Local oStruFK3 := FWFormStruct(1,'FK3') //
Local oStruFK4 := FWFormStruct(1,'FK4') //
Local oStruFK5 := FWFormStruct(1,'FK5') //
Local oStruFK7 := FWFormStruct(1,'FK7') //
Local oStruFK8 := FWFormStruct(1,'FK8') //
Local oStruFK9 := FWFormStruct(1,'FK9') //
Local aRelacFK5 := {}
Local aRelacFK3 := {}
Local aRelacFK8 := {}
Local aRelacFK9 := {}
Local aRelacFK4 := {}

//Criado master falso para a alimentação dos detail.
oCab:AddTable('FK5',,'MASTER')

FIN030Master(oCab,oStruFKA)

//Cria os modelos relacionados.
oModel:AddFields('MASTER', /*cOwner*/, oCab , , ,{|o|{}} )
oModel:AddGrid('FK7DETAIL','MASTER'	,oStruFK7)
oModel:AddGrid('FKADETAIL','MASTER'	,oStruFKA)
oModel:AddGrid('FK5DETAIL','FK7DETAIL',oStruFK5)
oModel:AddGrid('FK3DETAIL','FK5DETAIL',oStruFK3)
oModel:AddGrid('FK4DETAIL','FK3DETAIL',oStruFK4)
oModel:AddGrid('FK8DETAIL','FK5DETAIL',oStruFK8)
oModel:AddGrid('FK9DETAIL','FK5DETAIL',oStruFK9)

oModel:SetPrimaryKey( {} )

//Seta os modelos como opcionais - FK5, FK7 e FKA são obrigatorias.
oModel:GetModel( 'FK3DETAIL' ):SetOptional( .T. )
oModel:GetModel( 'FK4DETAIL' ):SetOptional( .T. )
oModel:GetModel( 'FK8DETAIL' ):SetOptional( .T. )
oModel:GetModel( 'FK9DETAIL' ):SetOptional( .T. )
oModel:GetModel( 'FKADETAIL' ):SetOptional( .T. )

//Cria relacionamentos FK5->FK7.
aAdd(aRelacFK5,{'FK5_IDMOV','FK7_IDDOC'})
oModel:SetRelation( 'FK5DETAIL', aRelacFK5 , FK5->(IndexKey(1)))

//Cria relacionamentos FK3->FK5.
aAdd(aRelacFK3,{'FK3_IDORIG','FK5_IDMOV'})
aAdd(aRelacFK3,{'FK3_TABORI','FK5'})
oModel:SetRelation( 'FK3DETAIL', aRelacFK3 , FK3->(IndexKey(1)))

aAdd(aRelacFK8,{'FK8_IDMOV','FK5_IDMOV'})
oModel:SetRelation( 'FK8DETAIL', aRelacFK8 , FK8->(IndexKey(1)))

aAdd(aRelacFK9,{'FK9_IDMOV','FK5_IDMOV'})
oModel:SetRelation( 'FK9DETAIL', aRelacFK9 , FK9->(IndexKey(1)))

aAdd(aRelacFK4,{'FK4_IDFK4','FK3_IDFK3'})
oModel:SetRelation( 'FK4DETAIL', aRelacFK4 , FK4->(IndexKey(1)))

Return oModel

/*/{Protheus.doc}FINM050Grv
Gravação do modelo e de outras entidades.
@param oModel - Modelo de dados
@author William Matos Gundim Ju nior
@since  04/04/2014
@version 12
/*/
Function FINM050Grv(oModel)
Local oFK5	 := oModel:GetModel('FK5DETAIL')
Local oFKA	 := oModel:GetModel('FKADETAIL')
Local oFK7  := oModel:GetModel('FK7DETAIL')
Local oFK8	 := oModel:GetModel('FK8DETAIL')
Local oFK9	 := oModel:GetModel('FK9DETAIL')
Local cIdProd := GetSx8Num('FKA','FKA_IDPROC')		
Local nOper := oModel:GetOperation()
Local lRet	 := .T.
Local nX,nY := 0
Local aValores := {}
Local aCamposFK5 := FK5->(DbStruct())
Local aCamposFK8 := FK8->(DbStruct())
Local aCamposFK9 := FK9->(DbStruct())

dbSelectArea('FKA')

If nOper == MODEL_OPERATION_INSERT

	For nX := 1 To oFK5:Length()
			
		If oModel:GetValue("MASTER", "E5_GRV") 
		
			If !oFK5:IsEmpty()
				RecLock("SE5",.T.)

				For nY := 1 To Len(aCamposFK5)		
					If oFK5:IsFieldUpdated(aCamposFK5[nY][3])  //Retorna se campo foi atualizado.
						If ( nPos := aScan(aDeParaFK5,{|x| AllTrim( x[1] ) ==  aCamposFK5[nY][3] } ) ) > 0  
							&(aDeParaFK5[nPos,2]) := oFK5:GetValue(aCamposFK5[nY][3],nX)			
						EndIf						          	
					EndIf
				Next nX
				
				E5_FILIAL  := xFilial("SE5")
				E5_TABORI  := "FK5"
				E5_MOVFKS	:= 'S'	// Campo de controle para migração dos dados.
				E5_MOVCX    :=  Iif( Alltrim(oFK5:GetValue('FK5_ORIGEM' ,nX)) == "FINA550", "S", "" )
				
			EndIf	
			
			If !oFK8:IsEmpty()
				
				For nY := 1 To Len(aCamposFK5)
		
					If oFK8:IsFieldUpdated(aCamposFK8[nY][3])  //Retorna se campo foi atualizado.
					
						If ( nPos := aScan(aDeParaFK8,{|x| AllTrim( x[1] ) ==  aCamposFK8[nY][3] } ) ) > 0  
							&(aDeParaFK8[nPos,2]) := oFK5:GetValue(aDeParaFK8[nY][3],nX)			
						EndIf
							          	
					EndIf
					
				Next nX
				
			EndIf
		   
		    If !oFK9:IsEmpty()
		      
		   		For nY := 1 To Len(aCamposFK5)
		
					If oFK9:IsFieldUpdated(aCamposFK9[nY][3])  //Retorna se campo foi atualizado.
					
						If ( nPos := aScan(aDeParaFK9,{|x| AllTrim( x[1] ) ==  aCamposFK9[nY][3] } ) ) > 0  
							&(aDeParaFK9[nPos,2]) := oFK5:GetValue(aDeParaFK9[nY][3],nX)			
						EndIf
							          	
					EndIf
					
				Next nX
		      		          
		    EndIf
		    
		    If !Empty(oModel:GetValue('MASTER','E5_CAMPOS'))
		    	
		    	aValores := Separa(oModel:GetValue('MASTER','E5_CAMPOS'),'|')
		    	
		    	For nY := 1 To Len(aValores)
		    		cVetAux := aValores[nY]
		    		aAux := aClone(&(cVetAux))
					&(aAux[1]) := aAux[2]		  			 
		    	Next nY	 
		    
		    EndIf
		   	SE5->(MsUnlock()) 
		    
		EndIf    
						
		//Grava FKA - Rastreio de Movimentos.
		oFKA:SetValue('FKA_IDFKA', GetSx8Num('FKA', 'FKA_IDFKA')) 
		oFKA:SetValue('FKA_IDPROC',If(!Empty(oModel:GetValue('MASTER','IDPROC')),oModel:GetValue('MASTER','IDPROC'),cIdProd))
		oFKA:SetValue('FKA_IDORIG' ,oFK5:GetValue('FK5_IDMOV', nX))	
		oFKA:SetValue('FKA_TABORI' ,'FK5')		
		oFKA:AddLine()
		
		//Grava FK7 - Auxiliar SE1|SE2.
		oFK7:SetValue('FK7_IDDOC',FWUUIDV4())
		oFK7:SetValue('FK7_ALIAS','SE1')
					
	Next nX
	
	For nX := 1 To oFK7:Length()
		//Grava FK7 - Auxiliar SE1|SE2.
		If !oFKA:IsEmpty()
			oFKA:AddLine()
		EndIf
		oFKA:SetValue('FKA_IDFKA', GetSx8Num('FKA', 'FKA_IDFKA')) 
		oFKA:SetValue('FKA_IDPROC',If(!Empty(oModel:GetValue('MASTER','IDPROC')),oModel:GetValue('MASTER','IDPROC'),cIdProd))
		oFKA:SetValue('FKA_IDPROC',GetSx8Num('FKA', 'FKA_IDPROC'))
		oFKA:SetValue('FKA_IDORIG' ,oFK7:GetValue('FK7_IDDOC', nX))	
		oFKA:SetValue('FKA_TABORI' ,'FK7')		

	Next nX	

ElseIf nOper == MODEL_OPERATION_UPDATE 

	//Atualiza os campos na SE5.
	RecLock("SE5",.F.)
	For nX := 1 To Len(aCamposFK5)
		
		If oFK5:IsFieldUpdated(aCamposFK5[nX][3])  //Retorna se campo foi atualizado.
		
			If ( nPos := aScan(aDeParaFK5,{|x| AllTrim( x[1] ) ==  aCamposFK5[nX][3] } ) ) > 0  
				&(aDeParaFK5[nPos,2]) := oFK5:GetValue(aCamposFK5[nX][3])			
			EndIf
				          	
		EndIf
		
	Next nX
	SE5->(MsUnlock())	
	
	If nOperSE5 > 0
	
		//Gera registro na SE5 com E5_TIPODOC = 'ES'
		nX := oFK5:GetLine() //Linha Atual.
		If oFK5:AddLine() == oFK5:Lenght() + 1 
			
			oFK5:SetValue('FK5_LA',oFK5:GetValue('FK5_LA',nX))
			oFK5:SetValue('FK5_MOEDA',oFK5:GetValue('FK5_MOEDA',nX))
			oFK5:SetValue('FK5_DATA',oFK5:GetValue('FK5_DATA' ,nX))
			oFK5:SetValue('FK5_VALOR',oFK5:GetValue("FK5_VALOR",nX))
			oFK5:SetValue('FK5_NATURE',oFK5:GetValue("FK5_NATURE",nX))
			oFK5:SetValue('FK5_BANCO',oFK5:GetValue("FK5_BANCO", nX))
			oFK5:SetValue('FK5_AGENCI',oFK5:GetValue("FK5_AGENCI",nX))
			oFK5:SetValue('FK5_CONTA',oFK5:GetValue("FK5_CONTA" ,nX))
			oFK5:SetValue('FK5_RECPAG',oFK5:GetValue("FK5_RECPAG",nX))
			oFK5:SetValue('FK5_HISTOR',oFK5:GetValue("FK5_HISTOR",nX))
			oFK5:SetValue('FK5_TPDOC','ES')
			oFK5:SetValue('FK5_IDMOV',oFK5:GetValue("FK5_IDMOV", nX))
			
			//Grava FKA - Rastreio de Movimentos.
			oFKA:SetValue('FKA_IDFKA', GetSx8Num('FKA', 'FKA_IDFKA')) 
			oFKA:SetValue('FKA_IDPROC',GetSx8Num('FKA','FKA_IDPROC'))
			oFKA:SetValue('FKA_IDORIG' ,oFK5:GetValue('FK5_IDMOV', nX))	
		
			//Atualiza a SE5 - Mov. Bancaria conforme a operação.
			Do Case
				
				Case nOperSE5 == 1 //Exclusão(Atualiza SITUACA = 'C') 
					
					RecLock("SE5",.F.)
					E5_SITUACA := 'C'
					SE5->(MsUnlock())
					
				Case nOperSE5 == 2 //	Estorno
				
					RecLock("SE5",.T.)
					E5_FILIAL  := xFilial("SE5")
					E5_LA 		:= oFK5:GetValue('FK5_LA',nX)
					E5_MOEDA	:= oFK5:GetValue('FK5_MOEDA',nX)
					E5_DATA	:= oFK5:GetValue('FK5_DATA' ,nX)
					E5_VALOR	:= oFK5:GetValue("FK5_VALOR",nX)
					E5_NATUREZ := oFK5:GetValue("FK5_NATURE",nX)
					E5_BANCO	:= oFK5:GetValue("FK5_BANCO", nX)
					E5_AGENCIA := oFK5:GetValue("FK5_AGENCI",nX)
					E5_CONTA	:= oFK5:GetValue("FK5_CONTA" ,nX)
					E5_RECPAG  := oFK5:GetValue("FK5_RECPAG",nX)
					E5_HISTOR	:= oFK5:GetValue("FK5_HISTOR",nX)
					E5_TIPODOC	:= 'ES'
					E5_IDORIG  := oFK5:GetValue("FK5_IDMOV", nX)
					E5_TABORI  := "FK5"
					E5_VENCTO  := oFK5:GetValue('FK5_DATA' ,nX)
					E5_DTDIGIT := oFK5:GetValue('FK5_DATA' ,nX)
					E5_DTDISPO := oFK5:GetValue('FK5_DTDISP' ,nX)
					E5_FILORIG := oFK5:GetValue('FK5_FILORI' ,nX)
					E5_MOVCX    :=  Iif( Alltrim(oFK5:GetValue('FK5_ORIGEM' ,nX)) == "FINA550", "S", "" )
					E5_MOVFKS	:= 'S'	// Campo de controle para migração dos dados.
					SE5->(MsUnlock())
			
				Case nOperSE5 == 3 //Exclui registro. 
				
					RecLock("SE5", .F.)
					SE5->(dbDelete())
					SE5->(MsUnlock())
			
			End Case
			
		EndIf	
	
	EndIf
	
EndIf

FWFormCommit( oModel )

Return lRet