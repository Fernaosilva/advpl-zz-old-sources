#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FISA052.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FISA052  บAutor  ณ Vitor Felipe       บ Data ณ 28/08/2012  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  Cadastro de Aliquotas para o ISS.                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAFIS                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FISA052() 

	Local   oBrowse
	Private EAI_MESSAGE_MVC := ""
	Private cCadastro  := ""   //usada na axinclui consulta.
	
	IF  AliasIndic("CE1")
		oBrowse := FWMBrowse():New()
		oBrowse:SetAlias( "CE1" )
		oBrowse:SetDescription(STR0001)//"Validade das aliquotas"
		oBrowse:Activate()
	Else
		Help("",1,STR0006,STR0006,STR0008,1,0)
	EndIf
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MenuDef       บAutor  ณ Vitor Felipe       บ Data ณ 28/08/2012  บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Definicao do MenuDef para o MVC                                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAFIS                                                    	   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ																   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณArray                                                            บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MenuDef()

	Local aRotina := {}
	
	
	ADD OPTION aRotina TITLE STR0002 ACTION 'VIEWDEF.FISA052' OPERATION 2 ACCESS 0 //'Visualizar'
	ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.FISA052' OPERATION 3 ACCESS 0 //'Incluir'
	ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.FISA052' OPERATION 4 ACCESS 0 //'Alterar'
	ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.FISA052' OPERATION 5 ACCESS 0 //'Excluir'
		
Return(aRotina)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ModelDef      บAutor  ณ Vitor Felipe       บ Data ณ 28/08/2012  บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Definicao do ModelDef para o MVC                         	   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAFIS                                                     	   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ																   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ Objeto                                                          บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ModelDef()

	Local oModel
	Local oStructCAB := FWFormStruct(1, "CE1" ,{|cCampo| COMP11STRU(cCampo,"CAB")})
	Local oStructITE := FWFormStruct(1, "CE1" ,{|cCampo| COMP11STRU(cCampo,"ITE")})
	Local bLinePre := {|oGridModel, nLine, cAction, cIDField, xValue, xCurrentValue| bLinePre(oGridModel, nLine, cAction, cIDField, xValue, xCurrentValue)}
	
	oModel	:=	MPFormModel():New('FISA052',,{|oModel|ValidForm(oModel)},{|oModel|Fi052Grava(oModel)})
	
	oModel:AddFields( 'FISA052MOD' ,, oStructCAB )
    
	oModel:AddGrid( 'FISA052ITE', 'FISA052MOD', oStructITE,bLinePre)
					   		 	
	oModel:SetRelation( "FISA052ITE" , { { "CE1_FILIAL" , 'xFilial("CE1")' } , { "CE1_ESTISS" , "CE1_ESTISS" } , { "CE1_CMUISS" , "CE1_CMUISS" },;
		{ "CE1_MUNISS" , "CE1_MUNISS" } , { "CE1_RETISS" , "CE1_RETISS" } ,;
		{ "CE1_FORISS" , "CE1_FORISS" } , { "CE1_LOJISS" , "CE1_LOJISS" } }, CE1->( IndexKey( 1 ) ) )
	
	oModel:SetPrimaryKey({"CE1_FILIAL"},{"CE1_CODISS"},{"CE1_ESTISS"},{"CE1_CMUISS"},{"CE1_PROISS"})
		
	oModel:SetDescription(STR0001) //"Alํquotas do ISS"
	
	oModel:GetModel( 'FISA052MOD' ):SetDescription(STR0009) // "Cadastro do Municํpio"

	oModel:GetModel( 'FISA052ITE' ):SetDescription(STR0010) // "Itens Municํpio"
	
	oModel:GetModel( 'FISA052ITE' ):SetMaxLine(9999) // "Itens Municํpio"
	
	oModel:GetModel( 'FISA052ITE' ):SetUniqueLine( { 'CE1_CODISS','CE1_PROISS'} )
	
Return(oModel)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ViewDef       บAutor  ณ Vitor Felipe       บ Data ณ 28/08/2012  บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Definicao da Visualizacao para o MVC                    	       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAFIS                                                     	   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ																   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ Objeto                                                          บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ViewDef()

	Local oView      := FWFormView():New()  
	Local oModel     := FWLoadModel( "FISA052" )
	Local oStructCAB := FWFormStruct(2, "CE1",{|cCampo| COMP11STRU(cCampo,"CAB")})
	Local oStructITE := FWFormStruct(2, "CE1",{|cCampo| COMP11STRU(cCampo,"ITE")})
    
	oView:SetModel(oModel)
    
	oView:AddField( 'VIEW_ZA1', oStructCAB, 'FISA052MOD' )
	
	oView:AddGrid( 'VIEW_ZA2', oStructITE, 'FISA052ITE' )
			
	oView:CreateHorizontalBox( 'SUPERIOR', 20 )
	
	oView:CreateHorizontalBox( 'INFERIOR', 80 )

	oView:SetOwnerView( 'VIEW_ZA1', 'SUPERIOR' )
	
	oView:SetOwnerView( 'VIEW_ZA2', 'INFERIOR' )

Return(oView)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ValidForm     บAutor  ณ Vitor Felipe       บ Data ณ 28/08/2012  บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida็ใo das informa็๕es digitadas no form.	        	       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAFIS                                                         บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ Objeto													       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ Logico de validacao da Digitacao.                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ValidForm(oModel)
	Local lRet	       	:=	.T.
	Local oModelCE1  	:=  oModel:GetModel('FISA052ITE')
	Local oModmCE1   	:=  oModel:GetModel('FISA052MOD')
	Local cCodISS	   	:=	oModel:GetValue ('FISA052ITE','CE1_CODISS')
	Local cEstISS	   	:=	oModel:GetValue ('FISA052MOD','CE1_ESTISS')
	Local cCMuISS	   	:=	oModel:GetValue ('FISA052MOD','CE1_CMUISS')
	Local cCProd	   	:=	oModel:GetValue ('FISA052ITE','CE1_PROISS')	
	Local nOperation 	:= 	oModel:GetOperation()
	Local nCount      	:= 	0
	Local aCE1	:= CE1->(getArea())
	
	If nOperation == 3 //Inclusใo de informa็๕es.
		DbSelectArea ("CE1")  //Valores de exclusใo de PIS e Cofins para sociedade cooperativa.
		CE1->(DbSetOrder (1))
		If CE1->(DbSeek(xFilial("CE1")+ cCodISS + cEstISS + cCMuISS + cCProd))
			lRet := .F.
			Help("",1,STR0006,STR0006,STR0007,1,0) //"Codigo do ISS, Estado,Codigo de Municipio e Produto jแ cadastrados!"
		EndIF		                                                     
	EndIF

//Valida็ใo nใo mais necessแria, tratamento realizado por fun็ใo do MVC.
/*	If nOperation == 4//alteracao de informa็๕es.    
	
	
		For nCount := 1 to oModelCE1:Length()
			oModelCE1:GoLine(nCount)
			If !oModelCE1:IsInserted() .and. !oModelCE1:IsDeleted() 
			
				DbSelectArea ("CE1")  //Valores de exclusใo de PIS e Cofins para sociedade cooperativa.
				CE1->(DbSetOrder (1))
				If !CE1->(DbSeek(xFilial("CE1")+ cCodISS + cEstISS + cCMuISS + cCProd))												 
					lRet := .F.
					Exit
				EndIf
			EndIf
		Next nCount 	
				
		If !lRet
			Help("",1,STR0011,STR0011,STR0012,1,0) //Nใo ้ possํvel alterar Cod. Servico/Cod. Produto de um registro jแ cadastrado
		EndIf 
	EndIF */
	RestArea(aCE1)
Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Fi052Grava    บAutor  ณ Vitor Felipe       บ Data ณ 28/08/2012  บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava็ใo na Tabela CE1.						        	       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAFIS                                                         บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ Objeto.													       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ Logico de validacao do Bloco.                                   บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/	
Static Function Fi052Grava(oModel)

	Local nX		 := 0
	Local aHeader    := oModel:GetModel('FISA052ITE'):GetOldData()[1]
	Local aCols      := oModel:GetModel('FISA052ITE'):GetOldData()[2]
	Local nOperation := oModel:GetOperation()    
	
	Local lCE1_RMUISE := CE1->(FieldPos("CE1_RMUISE")) > 0
	Local lCE1_CNAE   := CE1->(FieldPos("CE1_CNAE")) > 0
	Local lCE1_TRIBMU := CE1->(FieldPos("CE1_TRIBMU")) > 0
		
	Local cEstIss 	:= oModel:GetValue ('FISA052MOD',"CE1_ESTISS")
	Local cCMunISS	:= oModel:GetValue ('FISA052MOD',"CE1_CMUISS")
	Local cMunISS	:= oModel:GetValue ('FISA052MOD',"CE1_MUNISS")
	Local cRetISS	:= oModel:GetValue ('FISA052MOD',"CE1_RETISS")
	Local cRMuISS	:= oModel:GetValue ('FISA052ITE',"CE1_RMUISS")
	Local cForISS	:= oModel:GetValue ('FISA052MOD',"CE1_FORISS")
	Local cLojISS	:= oModel:GetValue ('FISA052MOD',"CE1_LOJISS")
	Local cRMuISE	:= IIf(lCE1_RMUISE, oModel:GetValue('FISA052ITE',"CE1_RMUISE"), "")
	Local cCnae		:= IIf(lCE1_CNAE, oModel:GetValue ('FISA052ITE',"CE1_CNAE"), "")
	Local cTribMu	:= IIf(lCE1_TRIBMU, oModel:GetValue ('FISA052ITE',"CE1_TRIBMU"), "")
	
	Local nCodISS	:= Ascan(aHeader,{|x|Alltrim(x[2])=="CE1_CODISS"})
	Local nAliqISS	:= Ascan(aHeader,{|x|Alltrim(x[2])=="CE1_ALQISS"})
	Local nProISS	:= Ascan(aHeader,{|x|Alltrim(x[2])=="CE1_PROISS"})
	Local nCToISS	:= Ascan(aHeader,{|x|Alltrim(x[2])=="CE1_CTOISS"})
	Local nCprISS	:= Ascan(aHeader,{|x|Alltrim(x[2])=="CE1_CPRISS"})
	Local nDescpro	:= Ascan(aHeader,{|x|Alltrim(x[2])=="CE1_DESPRO"})
	
	
	Local lAtl := .F. // Verifica se o registro foi alterado
	Local nLinNov := 0 // Guarda o valor da nova linha a ser INSERIDA na altera็ใo
	
	If nOperation == 3 	// --- Valida a INCLUSAO ---
		For nX := 1 to Len(aCols)			
				If !aCols[nX,Len(aCols[Nx])]
					RecLock("CE1",.T.)
						CE1_FILIAL := xFilial("CE1")
						CE1_ESTISS := cEstIss
						CE1_CMUISS := cCMunISS
						CE1_MUNISS := cMunISS
						CE1_RETISS := cRetISS
						CE1_RMUISS := cRMuISS						
						If lCE1_RMUISE						
							CE1_RMUISE := cRMuISE
						EndIf						
						If lCE1_CNAE
							CE1_CNAE   := cCnae
						EndIf						
						If lCE1_TRIBMU
							CE1_TRIBMU := cTribMu
						EndIf												
						CE1_FORISS := cForISS
						CE1_LOJISS := cLojISS
						CE1_CODISS := aCols[nX,nCodISS]
						CE1_ALQISS := aCols[nX,nAliqISS]
						CE1_PROISS := aCols[nX,nProISS]
						CE1_CTOISS := aCols[nX,nCToISS]
						CE1_CPRISS := aCols[nX,nCprISS]
						CE1_DESPRO := aCols[nX,nDescpro]					
					MsUnLock()
				EndIf
			
		Next(nX)
	EndIf
		
	If nOperation == 4 // --- Valida a ALTERACAO ---
	   	FWFormCommit(oModel)
	Endif
		
		If nOperation == 5 // --- Valida a EXCLUSAO ---
			For nx = 1 to Len(aCols)
				If CE1->(msSeek(xFilial("CE1")+aCols[nX,nCodISS]+cEstIss+cCMunISS+aCols[nX,nProISS]))	
					RecLock("CE1",.F.)
						CE1->(dbDelete())
					MsUnLock()
				EndIF	
			Next(nX)
		EndIf

//DbSelectArea ("CE1")
//CE1->(dbCloseArea())
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ COMP11STRU    บAutor  ณ Vitor Felipe       บ Data ณ 28/08/2012  บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ FUNCAO DE CONTROLE DOS CAMPOS DE CABECALHO E ITENS.    	       บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function COMP11STRU(cCampo,cTipo)

	Local 	lRet 		:= .T.
	Local	cCabec		:=	""
	Local	cItem		:=	""
	Local lCE1_RMUISE := CE1->(FieldPos("CE1_RMUISE")) > 0
	Local lCE1_CNAE   := CE1->(FieldPos("CE1_CNAE")) > 0
	Local lCE1_TRIBMU := CE1->(FieldPos("CE1_TRIBMU")) > 0

	cCabec	:= "CE1_FILIAL/CE1_ESTISS/CE1_CMUISS/CE1_MUNISS/CE1_RETISS/CE1_FORISS/CE1_LOJISS/"
	
	cItem	:= "CE1_CODISS/CE1_ALQISS/CE1_PROISS/CE1_CTOISS/CE1_CPRISS/CE1_DESPRO/CE1_RMUISS/"
	
	If lCE1_TRIBMU 
		cItem += "CE1_TRIBMU/"
	EndIf
	
	If lCE1_CNAE
	  cItem += "/CE1_CNAE/"
	EndIf
	
	If lCE1_RMUISE
		cItem += "/CE1_RMUISE/"
	EndIf 
	
	If cTipo = "CAB"
		If !AllTrim( cCampo ) + "/" $ cCabec
			lRet := .F.
		EndIf
	Else
		If !AllTrim( cCampo ) + "/" $ cItem
			lRet := .F.
		EndIf
	EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ bLinePre      บAutor  ณ Joใo Paulo         บ Data ณ 16/04/2014  บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atribui็ใo de valores do grid.				        	       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAFIS                                                         บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ Objeto.		     										       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ Logico de validacao do Bloco.                                   บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function bLinePre(oModel, nLine, cAction, cIDField, xValue, xCurrentValue)
				 				 
	Local lret := .T. // retorno obrigat๓rio da fun็ใo
	Local nOperation := oModel:GetOperation() // retorna n๚mero da linha da grade
	Local oStruCE1 	:= 	FWFormStruct( 2, 'CE1' )
		
	static pCodISS := ""
	static pProISS := ""
	static nNmrLin := 0			
	
	If nOperation == 4
	
/*		
		If !(oModel:IsInserted())

			oStruCE1:SetProperty( 'CE1_CODISS' , MODEL_FIELD_WHEN , {|| .T. } )
			oStruCE1:SetProperty( 'CE1_PROISS' , MODEL_FIELD_WHEN , {|| .T. } )

		EndIF
*/		
		pCodISS := oModel:GetValue("CE1_CODISS")
		pProISS := oModel:GetValue("CE1_PROISS")
		nNmrLin := oModel
		
	EndIF

Return lret



