#INCLUDE "TMSA215.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

#define CTFILDOC 	01
#define CTDOCTO  	02
#define CTSERIE  	03
#define CTQTDVOL 	04
#define CTSERTMS 	05
#define CTTIPTRA 	06
#define CTFILATU 	07
#define CTLOCAL 	08
#define CTLOCALI	09
#define CTPESOTP 	10
#define CTFILDPC	11
#define CTUNITIZ	12
#define CTCODANA	13

Static __oDlg           
Static aPanel	 	:= {}
Static nPanel   	:= 1
Static nPanelBkp	:= 1
Static nTotUni	:= 0
Static nTotBkp	:= 0	
Static __nOcuAnt	:= 0
Static __cImgEstr	:= ''
Static __nLarObj 	:= 0
Static __nComObj 	:= 0


//===========================================================================================================
/* Carregamento Grafico por Unitizador
@author  	Leandro Paulino
@version 	P11 R11.80
@build		700120420A
@since 	30/01/2013
@return 	NIL */
//===========================================================================================================

Function TMSA215 ( )

Local oMBrowse	:= Nil

Private aRotina	:= MenuDef()

//===========================================================================================================
// Funcao de BROWSE
//===========================================================================================================
oMBrowse:= FWMBrowse():New()
oMBrowse:SetAlias("DDK")
oMBrowse:SetDescription( OemToAnsi( STR0005 ) ) //--"Carregamento Grafico"
//--Valida qual versao do carregamento grafico será utilizada
If DDL->(ColumnPos('DDL_FILCAR')) ==  0
	Alert('Necessário Atualizar o dicionario de dados')
	Return .F.	
EndIf
oMBrowse:Activate()

Return                         

//===========================================================================================================
/* Retorna o modelo de Dados da rotina Carregamento Grafico por Unitizador
@author  	Leandro Paulino
@version 	P11 R11.80
@build		700120420A
@since 		30/01/2013
@return 	oModel - Modelo de Dados */
//===========================================================================================================
Static Function ModelDef()                           

Local oModel		:= Nil
Local oStruDDK	:= FwFormStruct( 1, "DDK" )   
Local oStruDDL	:= FwFormStruct( 1, "DDL" )
Local oStruFake	:= DefStrModel( "DTA" )
Local oStrucX		:= Nil

oModel := MpFormModel():New( "TMSA215",,,{ |oMdl| CommitMdl( oMdl ) }, { |oMdl| CancelMdl(oMdl) } )

oModel:AddFields( "MdFieldDDK", Nil, oStruDDK )

oModel:SetDescription( STR0007 )  //--Carregamento

oModel:GetModel('MdFieldDDK'):SetDescription( 'MdFieldDDK' )

oModel:SetPrimaryKey( { "DDK_FILIAL", "DDK_FILCAR", "DDK_CARREG", "DDK_VERSAO", "DDK_CODVEI"})

oModel:AddGrid( "MdGridFAKE", "MdFieldDDK", oStruFake,,,,,{ | oModelGrid, lLoad | LoadMdlFak( oModelGrid, lLoad ) } )

oModel:AddGrid( "MdGridDDL" , "MdGridFAKE", oStruDDL,{ | oModelGrid | PreVldDDL(oModelGrid) })

oModel:SetRelation( "MdGridDDL" , { { "DDL_FILIAL", "xFilial( 'DDL' )" }, { "DDL_FILCAR", "DDK_FILCAR" },  { "DDL_CARREG", "DDK_CARREG" }, { "DDL_VERSAO", "DDK_VERSAO" }, { "DDL_CODPOS", "DTA_POS" } }, DDL->( IndexKey( 2 ) ) )

oModel:GetModel( "MdGridDDL" ):SetUniqueLine( { "DDL_FILCAR", "DDL_CARREG", "DDL_UNITIZ", "DDL_CODANA" } )

oModel:GetModel( 'MdGridFAKE' ):SetOnlyQuery ( .T. )

oModel:GetModel( "MdGridFAKE" ):SetOptional( .T. )

oModel:GetModel( "MdGridDDL"):SetOptional( .T. )

oModel:GetModel( "MdGridDDL" ):SetMaxLine( 1 )

Return( oModel )

//===========================================================================================================
/* Retorna a View (tela) da rotina Carregamento Grafico por Unitizador
@author  	Leandro Paulino
@version 	P11 R11.80
@build		700120420A
@since 		30/01/2013
@return 		oView*/
//===========================================================================================================
Static Function ViewDef()

Local oModel		:= FwLoadModel( "TMSA215" )
Local oView		:= Nil
Local oStruDDK	:= FwFormStruct( 2, "DDK" )                                                         
Local oStruDDL	:= FwFormStruct( 2, "DDL" )
Local oStruFake	:= DefStrView( "DTA" )
Local aSetKey 	:= {}
Local bPreenche	:= {|| TA215CalPn ( oModel, .T.)}
Local bPergunte	:= {|| AcessaPerg ("TMB144",.T.)}
Local lAtuPerVis	:= .T.
Local lDelete		:= .T.
Local cOcupac		:= ''                                                                                         
Local lAtuUnitiz	:= .T.
Local cCodVei		:= ""
Local cUnitiz		:= DDK->DDK_UNITIZ
Local cVeiCar		:= DDK->DDK_VEICAR
Local lTercRbq    := DDK->(ColumnPos("DDK_CODRB3")) > 0

//-- Array das Teclas de Atalhos
Aadd(aSetKey, { VK_F5 ,  bPreenche } )
Aadd(aSetKey, { VK_F12 , bPergunte } )
//-- Array das Teclas de Atalhos

//-- Inicializa Teclas de Atalhos
TmsKeyOn(aSetKey)

oStruDDL:RemoveField( 'DDL_FILCAR' )
oStruDDL:RemoveField( 'DDL_CARREG' )
oStruDDL:RemoveField( 'DDL_VERSAO' )
oStruDDL:RemoveField( 'DDL_CODPOS' )
If IsInCallStack('Tmsa215Car') .or. IsInCallStack('Tmsa215Alt')//inclusão//alteracao  
	oStruDDK:RemoveField( 'DDK_DATDSC' )
	oStruDDK:RemoveField( 'DDK_DTFDSC' )
	oStruDDK:RemoveField( 'DDK_HORDSC' )
	oStruDDK:RemoveField( 'DDK_HRFDSC' )
	oStruDDK:RemoveField( 'DDK_NOMDSC' )
	oStruDDK:RemoveField( 'DDK_RESDSC' )	
	oStruDDL:RemoveField( 'DDL_FILDSC' )
	oStruDDL:RemoveField( 'DDL_DATDSC' )
	oStruDDL:RemoveField( 'DDL_HORDSC' )	
	oStruDDL:RemoveField( 'DDL_NOMRDS' )
	oStruDDL:RemoveField( 'DDL_RESDSC' )
	oStruDDL:RemoveField( 'DDL_DESCAR' )
ElseIf IsInCallStack('Tmsa215Dsc') //descarregamento
	oStruDDK:RemoveField( 'DDK_DATCAR' )
	oStruDDK:RemoveField( 'DDK_DTFCAR' )
	oStruDDK:RemoveField( 'DDK_HORCAR' )
	oStruDDK:RemoveField( 'DDK_HRFCAR' )
	oStruDDK:RemoveField( 'DDK_NOMCAR' )
	oStruDDK:RemoveField( 'DDK_RESCAR' )	
	oStruDDL:RemoveField( 'DDL_FILCAR' )
	oStruDDL:RemoveField( 'DDL_DATCAR' )
	oStruDDL:RemoveField( 'DDL_HORCAR' )	
	oStruDDL:RemoveField( 'DDL_NOMCAR' )
	oStruDDL:RemoveField( 'DDL_RESCAR' )
	oStruDDL:RemoveField( 'DDL_OCUPAC' )
EndIf

oView := FwFormView():New()
oView:SetModel( oModel )

//-Horizontal Box
If !IsInCallStack("Tmsa215Imp")
	oView:CreateHorizontalBox( "Field"	 , 034 )
EndIf

oView:CreateHorizontalBox( "Graphic", 046 )

If !IsInCallStack("Tmsa215Imp")
	oView:CreateHorizontalBox( "Grid"	 , 020 )
	//--Vertical Box
	oView:CreateVerticalBox	 ( "Right", 100, "Field" )
EndIf


oView:AddOtherObject( "VwGraphic", { |oGraphic| TA215CarGr( oGraphic ) } )

If !IsInCallStack("Tmsa215Imp")
	oView:AddField( "VwFieldDDK", oStruDDK, "MdFieldDDK"	)

	oView:AddGrid( "VwGridFAKE", oStruFake, "MdGridFAKE" )                                                              
	oView:AddGrid( "VwGridDDL" , oStruDDL , "MdGridDDL" )

	oView:EnableTitleView( 'VwFieldDDK',STR0008  ) //--"Dados do Carregamento"
	
	oView:EnableTitleView( 'VwGridDDL' ,STR0010  ) //--"Dados do Unitizador"

	oView:SetOwnerView( "VwFieldDDK","Right"		)

	oView:SetOwnerView( "VwGridFAKE","Grid"		)
	oView:SetOwnerView( "VwGridDDL" ,"Grid"		)

	oView:SetFieldAction( 'DDL_OCUPAC', { |oView, cIDView, cField, xValue| TA215Color( oView, xValue, , , ,lAtuPerVis,lAtuUnitiz ) } )
	oView:SetFieldAction( 'DDK_UNITIZ', { |oModel,lPreenche | TA215CalPn( oModel,.T. ) } )
	oView:SetFieldAction( 'DDK_CODVEI', { |oModel,lPreenche | TA215CalPn( oModel,.T.,,,,,,,,,.T.),oView:Refresh("VwGridFAKE") ,oView:Refresh("VwGraphic") ,oView:Refresh("VwGridDDL")  } )
	oView:SetFieldAction( 'DDK_VEICAR', { |oModel,lPreenche | TA215CalPn( oModel,.T.,,,,,,,,,.T.) } )
	oView:SetFieldAction( 'DDK_VIAGEM', { |oModel,lLmpUnitiz,lLmpCodVei| T215LmpPan( oModel,.T.,.T.) } )
	oView:SetFieldAction( 'DDK_FILORI', { |oModel,lLmpUnitiz,lLmpCodVei| T215LmpPan( oModel,.T.,.T.) } )
	oView:SetFieldAction( 'DDL_DESCAR', { |oView,cOcupac,cField,xValue| TA215Color( oView,(FwFldGet("DDL_OCUPAC")),,,,.t.,lAtuUnitiz) } )
	oView:SetFieldAction( 'DDL_FILDCA', { |oView,cOcupac| TA215Color( oView,(FwFldGet("DDL_OCUPAC")),,,,,lAtuUnitiz) } )
EndIf

oView:EnableTitleView( 'VwGraphic' ,STR0009  ) //--"Grafico"					
oView:SetOwnerView( "VwGraphic" ,"Graphic"	)	

If !IsInCallStack('TMSA215Car')
	If cVeiCar == '0'
		cCodVei := DDK->DDK_CODVEI
	ElseIf cVeiCar == '1'		
		cCodVei	:= DDK->DDK_CODRB1
	ElseIf cVeiCar == '2'	
		cCodVei := DDK->DDK_CODRB2
	ElseIf cVeiCar == '3' .And. lTercRbq
		cCodVei := DDK->DDK_CODRB3
	EndIf

	oView:SetAfterViewActivate( { | oView | TA215CalPn( , .T., oView, Tmsa215Vei(DDK->DDK_VEICAR), DDK->DDK_UNITIZ) } )
EndIf
							

Return( oView )  

//===========================================================================================================
/* Limpa o Array que contém os Panels
@author  	Leandro Paulino
@version 	P11 R11.80
@build		700120420A
@since 	30/01/2013
@return 	oView	*/
//===========================================================================================================
Static Function CancelMdl(oMdl)

	RollBackSX8()
	T215LmpPan(oMdl)

Return .T.

//===========================================================================================================
/* Limpa o Array que contém os Panels
@author  	Leandro Paulino
@version 	P11 R11.80
@build		700120420A
@since 	30/01/2013
@return 	oView	*/
//===========================================================================================================
Static Function T215LmpPan(oMdl,lLmpUnitiz,lLmpCodVei)  
             
Local nX := 1                  
Local oView		:= FwViewActive()
Local aAreaDA3	:= DA3->(GetArea())
Local lTercRbq    := DDK->(ColumnPos("DDK_CODRB3")) > 0
 
Default lLmpUnitiz := .F.
Default lLmpCodVei := .F.

If lLmpUnitiz                                                                   
	oMdl:GetModel('MdFieldDDK'):LoadValue( 'DDK_UNITIZ', Space(Len(DDK_UNITIZ))) 
EndIf	                                                                          
If lLmpCodVei     
	SX3->(dbSetOrder(2))
		
	oMdl:GetModel('MdFieldDDK'):LoadValue( 'DDK_CODVEI', Space(Len(DDK_CODVEI))) 
	oMdl:GetModel('MdFieldDDK'):LoadValue( 'DDK_CODRB1', Space(Len(DDK_CODRB1))) 
	oMdl:GetModel('MdFieldDDK'):LoadValue( 'DDK_CODRB2', Space(Len(DDK_CODRB2))) 
	If SX3->(MsSeek("DDK_VEICAR"))
		oMdl:GetModel('MdFieldDDK'):LoadValue( 'DDK_VEICAR', SX3->X3_RELACAO)
	EndIf
	If lTercRbq
		oMdl:GetModel('MdFieldDDK'):LoadValue( 'DDK_CODRB3', Space(Len(DDK_CODRB3)))
	EndIf	 																 
	oMdl:GetModel('MdFieldDDK'):LoadValue( 'DDK_OCPVIS', 0)
EndIf                                      

For nx:= 1 To nTotBkp
	__ODlg:DeleteItem (nX)
Next 

If oMdl:GetOperation() == MODEL_OPERATION_INSERT .And. oView:GetBrowseOpc() <> 8	 .And. !ISInCallStack('TMSA215Ult')	  
	oMdl:GetModel('MdGridDDL'):ClearData()
	oMdl:GetModel('MdGridFAKE'):ClearData()
EndIf	

T215SetPan(1)          

__oDlg:FreeChildren()

If !IsInCallStack("Tmsa215Imp")
	oView:Refresh("VwGridFAKE")          
	oView:Refresh("VwGridDDL")   
EndIf

oView:Refresh("VwGraphic") 

RestArea( aAreaDA3 )

Return Nil

//===========================================================================================================
/* Cria Painel Principal do Carregamento
@author  	Leandro Paulino
@version 	P11 R11.80
@build		700120420A
@since 	30/01/2013
@return 	oView	*/
//===========================================================================================================
Static Function TA215CarGr(oOther)

Local nShapeAtu	:= 0
Local cCor			:= '#FFFFFF'//bRANCA
Default oOther   	:= Nil   

__nLarObj 		:= oOther:NWIDTH - (oOther:NWIDTH * 0.02)
__nLarObjFak 	:= oOther:NWIDTH
__nComObjFak	:= oOther:NHEIGHT - (oOther:NHEIGHT *0.08)  
__nComObj 		:= oOther:NHEIGHT - (oOther:NHEIGHT * 0.14) 

__oDlg := TPaintPanel():new(014,03,__nLarObj,__nComObj,oOther,,.t.)

//Busca a medida do Unitizador a ser alterado		
__oDlg:addShape("id="+cValtoChar(nShapeAtu)+";type=1;top='10'+;left='00';width="+cValtoChar(__nLarObjFak)+";height="+cValToChar(__nComObjFak);
					+";gradient=1,0,0,0,0,0.0,"+cCor+";pen-width=1;pen-color="+cCor+";is-container=1;")
Return 


//===========================================================================================================
/* Calcula a quuantidade de panel's que serao craidos   
@author  	Leandro Paulino
@version 	P11 R11.80
@build		700120420A
@since 	30/01/2013
@return 	aRotina - Array com as opçoes de Menu */
//===========================================================================================================
Static Function TA215CalPn( oModel, lPreenche, oView, cCodVei, cUnitiz, nQtdUniVer, nQtdUniHor, lUnico, nShapeAtu, cCor,cTexto,lLmpPan)

Local lRet		:= .F.
Local nLarVei 	:= 0
Local nComVei 	:= 0                                                               
Local nLarUni 	:= 0
Local nComUni 	:= 0 //cm
Local cVeiCar	:= ""
Local lPosFixa	:= DUT->(FieldPos('DUT_QTUNIH')>0) .And. DUT->(FieldPos('DUT_QTUNIV')>0) 
Local lTercRbq    := DDK->(ColumnPos("DDK_CODRB3")) > 0

Default oModel   		:= FwModelActive()
Default oView			:= FwViewActive()
Default lPreenche		:= .F.
Default cCodVei		:= ''
Default cUnitiz		:= ''
Default nQtdUniVer	:= 0
Default nQtdUniHor	:= 0
Default lUnico		:= .F. //--Desenha apenas uma posicao do unitizador
Default nShapeAtu 	:= 0
Default cCor			:= ''
Default cTexto		:= ''
Default lLmpPan		:= .F.

If lLmpPan .And. __oDlg:ShapeAtu > 0
	T215LmpPan(oModel,.T.)
EndIf

lRet := oModel <> Nil                   
If lRet .And. oModel:GETOPERATION() == MODEL_OPERATION_INSERT
	cVeiCar := oModel:GetValue('MdFieldDDK','DDK_VEICAR')
	If cVeiCar == '0'
		cCodVei := oModel:GetValue('MdFieldDDK','DDK_CODVEI')
	ElseIf cVeiCar == '1'		
		cCodVei	:= oModel:GetValue('MdFieldDDK','DDK_CODRB1')
	ElseIf cVeiCar == '2'	
		cCodVei := oModel:GetValue('MdFieldDDK','DDK_CODRB2')
	ElseIf cVeiCar == '3' .And. lTercRbq
		cCodVei := oModel:GetValue('MdFieldDDK','DDK_CODRB3')
	EndIf                                                   
	cUnitiz	:= oModel:GetValue('MdFieldDDK','DDK_UNITIZ')
EndIf
If lPosFixa
	If !Empty(cTipVei:= Posicione('DA3',1,xFilial('DA3')+cCodVei,'DA3_TIPVEI'))	
		If !(((nQtdUniHor:= Posicione('DUT',1,xFilial('DUT')+cTipVei,'DUT_QTUNIH')) > 0) .And. ((nQtdUniVer := DUT->DUT_QTUNIV) > 0))			
			lPosFixa := .F.
		EndIf				
	Else
		lPosFixa := .F.
	EndIf	
EndIf 
If !lPosFixa	
	nLarVei := Posicione('DA3',1,xFilial('DA3')+cCodVei,'DA3_LARINT') * 100 //Convertido em Centímetros
	nComVei := DA3->(DA3_COMINT) * 100 //Convertido em centímetros
	
	nLarUni := Posicione('DC1',1,xFilial('DC1')+cUnitiz,'DC1_LRGMAX') * 100 //Convertido em Centímetros
	nComUni := DC1->(DC1_CMPMAX) * 100 //Convertido em centímetros
		
	nQtdUniVer:= Int(nLarVei / nLarUni)   
	nQtdUniHor:= Int(nComVei / nComUni)
EndIf
	                                 
nTotBkp := nTotUni	
nTotUni := nQtdUniVer * nQtdUniHor
	
If lPreenche .And. lRet
	TA215Preen(oModel, nQtdUniVer, nQtdUniHor, lUnico, nShapeAtu, cCor, cTexto)
EndIf	

Return nTotUni

//===========================================================================================================
/* Preenche os unitizadores possiveis dentro do caminhao
@author  	Leandro Paulino
@version 	P11 R11.80
@build		700120420A
@since 	30/01/2013
@return 	aRotina - Array com as opçoes de Menu */
//===========================================================================================================
Static Function TA215Preen(oModel,nQtdUniVer , nQtdUniHor, lUnico, nShapeAtu,cCor, cTexto)

Local nX 		  		:= 0
Local nY 		  		:= 0             
Local nComVisUni 		:= 0 //Comprimento Visual do Unitizador
Local nLarVisUni 		:= 0 //Largura     Visual do Unitizador
Local nQtdUni			:= 0 //Quantidade de Unitizadores
Local nOpcx			:= 0 
Local nPerc			:= 0
Local cUnitiz			:= ''                                                 
Local cCodAna			:= ''
Local oView   		:= FwViewActive() //--Busca View Ativa para obter qual foi a opção selecionada (Operation), através da posição do aRotina
Local cImgEstru		:= ''
Local nPosTop			:= 003 //--Posição do Unitizador Largura
Local nPosLeft		:= 003 //--Posição do Unitizador Comprimento 

Default cCor			:= ''
Default cTexto		:= ''
Default oModel    	:= FwModelActive()
Default nQtdUniVer	:= 0
Default nQtdUniHor	:= 0
Default lUnico		:= .F. 
Default nShapeAtu		:= 0

nOpcx := oModel:GetOperation()            

//-	-Variaveis que recebem seu conteudo de acordo com o tamanho do objeto oOtherObject
__nLarObj 		:= (__oDlg:NWIDTH/2)- (__oDlg:NWIDTH*0.007)
__nComObj 		:= __oDlg:NHEIGHT/2
nComVisUni 	:= __nLarObj/nQtdUniHor //--Largura do objeto é o comprimento do veículo.         
nLarVisUni 	:= __nComObj/nQtdUniVer //--Comprimento do objeto é a largura do veículo.

nTotPanel := 0

If oModel:GETOPERATION() == MODEL_OPERATION_INSERT .And. oView:GetBrowseOpc() <> 8
	If lUnico
	
		For nX:=1 To nQtdUniVer		
			If nShapeAtu == nQtdUni		
				Exit
			EndIf
			For nY:=1 To nQtdUniHor		            
				nQtdUni++     
				If nShapeAtu == nQtdUni			
					Exit
				Else
					nPosLeft += nComVisUni
				EndIf		
	       Next nY 
			If nShapeAtu <> nQtdUni 	
		       nPosleft := 03
				nPosTop += nLarVisUni + 3
			EndIf	
		Next nX
	
		//Busca a medida do Unitizador a ser alterado		
		__oDlg:addShape("id="+cValtoChar(nShapeAtu)+";type=1;top="+cValToChar(nPosTop)+";left="+cValToChar(nPosLeft);
					+";width="+cValtoChar(nComVisUni)+";height="+cValToChar(nLarVisUni);
					+";gradient=1,0,0,0,0,0.0,"+cCor+";tooltip="+cValtoChar(nShapeAtu)+";pen-width=1;pen-color=#030203;is-container=0;")
	
		//--INCLUSÃO DO TEXTO DO UNITIZADOR
		__oDlg:addShape("id="+cValToChar(nShapeAtu)+";type=7;pen-width=1;font=arial,6,0,0,1;left="+cValToChar(nPosLeft)+";top="+cValToChar(nPosTop)+";width="+cValtoChar(nComVisUni)+";height="+cValToChar(nLarVisUni)+";text= "+cTexto+ " ;gradient=0,0,0,0,0,0,#000000;")
	
			//--Evento Click no Shape
		__oDlg:blClicked:= &("{|oPanel| TMsa215Set(), T215AtuGrd(oPanel)}")
	
	Else
		T215LmpPan(oModel)
	
		//CALCULAR A QUANTIDADE DE UNIIZADORES ATRAVES DA LARGURA DO VEICULO                                         
		For nX:=1 To nQtdUniVer
			For nY:=1 To nQtdUniHor
				nQtdUni ++			
				cPanel := 'P'+AllTrim(StrZero(nQtdUni,3))
				//--INCLUSÃO DA POSIÇÃO DO UNITIZADOR
				__oDlg:addShape	("id="+cValtoChar(nQtdUni)+";type=1;top="+cValToChar(nPosTop)+";left="+cValToChar(nPosLeft);
					+";width="+cValtoChar(nComVisUni)+";height="+cValToChar(nLarVisUni);
					+";gradient=1,0,0 ,0,0,0.0,#FFFFFF;tooltip="+cValtoChar(nQtdUni)+";pen-width=1;pen-color=#030203;is-container=0;")
				//--INCLUSÃO DO TEXTO DO UNITIZADOR			
				__oDlg:addShape("id="+cValToChar(nQtdUni)+";type=7;pen-width=1;font=arial,6,0,0,1;left="+cValToChar(nPosLeft)+";top="+cValToChar(nPosTop)+";width="+cValtoChar(nComVisUni)+";height="+cValToChar(nLarVisUni)+";text= "+"POSICAO: " +AllTrim(StrZero(nQtdUni,3))+ " ;gradient=0,0,0,0,0,0,#000000;")
				nPosLeft += nComVisUni
				//--Evento Click no Shape		
				__oDlg:blClicked:= &("{|oPanel| TMsa215Set(), T215AtuGrd(oPanel)}")
				If nOpcx == MODEL_OPERATION_INSERT .And. oView:GetBrowseOpc() <> 8	.And. !ISInCallStack('TMSA215Ult') //--Verifica se a opção selecionada foi Ultimo Carreg.(O GetbrowseOc(), retorna a posição do aRotina). 
					oModel:GetModel( 'MdGridFAKE' ):AddLine()
					oModel:GetModel( 'MdGridFAKE' ):SetValue( 'DTA_POS', SubStr( cPanel,2 ) )
				EndIf			
			Next nY
			nPosleft := 03
			nPosTop += nLarVisUni + 3
		Next nX		
	EndIf
Else

	If lUnico
	
		For nX:=1 To nQtdUniVer		
			If nShapeAtu == nQtdUni		
				Exit
			EndIf
			For nY:=1 To nQtdUniHor		            
				nQtdUni++     
				If nShapeAtu == nQtdUni			
					Exit
				Else
					nPosLeft += nComVisUni
				EndIf		
	       Next nY 
			If nShapeAtu <> nQtdUni 	
	       	nPosleft := 03
				nPosTop += nLarVisUni + 3
			EndIf	
		Next nX
	
		//Busca a medida do Unitizador a ser alterado		
		__oDlg:addShape("id="+cValtoChar(nShapeAtu)+";type=1;top="+cValToChar(nPosTop)+";left="+cValToChar(nPosLeft);
					+";width="+cValtoChar(nComVisUni)+";height="+cValToChar(nLarVisUni);
					+";gradient=1,0,0,0,0,0.0,"+cCor+";pen-width=1;tooltip="+cValtoChar(nShapeAtu)+";pen-color=#030203;is-container=0;")
	
		//--INCLUSÃO DO TEXTO DO UNITIZADOR
		__oDlg:addShape("id="+cValToChar(nShapeAtu)+";type=7;pen-width=1;font=arial,6,0,0,1;left="+cValToChar(nPosLeft)+";top="+cValToChar(nPosTop)+";width="+cValtoChar(nComVisUni)+";height="+cValToChar(nLarVisUni)+";text= "+cTexto+ " ;gradient=0,0,0,0,0,0,#000000;")
	
			//--Evento Click no Shape
		__oDlg:blClicked:= &("{|oPanel| TMsa215Set(), T215AtuGrd(oPanel)}")

	Else
		For nX:=1  To nQtdUniVer	
			For nY:=1 To nQtdUniHor //--Preenche unitizadores na horizontal	                           	
				cCor:= '#FFFFFF'
				nQtdUni ++	
				cPanel := 'P'+AllTrim(StrZero(nQtdUni,3))
						
				If oModel:GetModel( "MdGridFAKE" ):SeekLine( { {'DTA_POS', SubStr(cPanel,2) } } )
					cUnitiz	:= oModel:GetModel( 'MdGridDDL' ):GetValue( 'DDL_UNITIZ' )
					nPerc		:= oModel:GetModel( 'MdGridDDL' ):GetValue( 'DDL_OCUPAC' )  
					cCodAna  	:= oModel:GetModel( 'MdGridDDL' ):GetValue( 'DDL_CODANA' )  										
					//RETORNA AS CORES  E TEXTO DOS UNITIZADORES//
					TA215Color( Nil,nPerc,cUnitiz,cCodAna,.F.,.F.,.F.,@cCor,@cTexto)						
					//Busca a medida do Unitizador a ser alterado		                            
	
					//Busca a medida do Unitizador a ser alterado		
					__oDlg:addShape("id="+cValtoChar(nShapeAtu)+";type=1;top="+cValToChar(nPosTop)+";left="+cValToChar(nPosLeft);
						+";width="+cValtoChar(nComVisUni)+";height="+cValToChar(nLarVisUni);
						+";gradient=1,0,0,0,0,0.0,"+cCor+";pen-width=1;tooltip="+cValtoChar(nShapeAtu)+";pen-color=#030203;is-container=0;")
			
					__oDlg:addShape("id="+cValToChar(nQtdUni)+";type=1;top="+cValToChar(nPosTop)+";left="+cValToChar(nPosLeft);
						+";width="+cValToChar(nComVisUni)+";height="+cValToChar(nLarVisUni);
						+";gradient=1,0,0,0,0,0.0,"+cCor+"+;pen-width=1;pen-color=#030203;is-container=0;")
					//--INCLUSÃO DO TEXTO DO UNITIZADOR
					__oDlg:addShape("id="+cValToChar(nQtdUni)+";type=7;pen-width=1;font=arial,6,0,0,1;left="+cValToChar(nPosLeft)+";top="+cValToChar(nPosTop)+";width="+cValtoChar(nComVisUni)+";height="+cValToChar(nLarVisUni)+";text= "+cTexto+ " ;gradient=0,0,0,0,0,0,#000000;")
					//--Evento Click no Shape
			
					__oDlg:blClicked:= &("{|oPanel| TMsa215Set(), T215AtuGrd(oPanel)}")
					nPosLeft += nComVisUni
								
					//T215SetPan(nQtdUni)
					
				EndIf  
			Next nY                      
			nPosleft := 03
			nPosTop += nLarVisUni + 3                                                            		
		Next nX
		If !oModel:GetModel( 'MdGridFAKE' ):IsEmpty()
			oModel:GetModel( 'MdGridFAKE' ):GoLine(1)
		EndIf
	
	EndIf	
EndIf	                                     

	If IsInCallStack('Tmsa215Imp')			
 		__oDlg:SaveToPng(0,0,1200,400,__cImgEstr+".png")								
	EndIf	

Tmsa215Set(1)
T215AtuGrd()

Return

//===========================================================================================================
/* Atualiza Grid de acordo com o panel escolhido
@author  	Leandro Paulino
@version 	P11 R11.80
@build		700120420A
@since 		30/01/2013
@return 		aRotina - Array com as opçoes de Menu */
//===========================================================================================================
Function T215AtuGrd ()

Local oModel := FWModelActive()

Local nPosAtu := IIf(__Odlg:ShapeAtu>0,__Odlg:ShapeAtu,1)
                   
If oModel:GetModel( "MdGridFAKE" ):SeekLine( { {'DTA_POS', sTRZERO(nPosAtu,3) } } )
	oX := FwViewActive()
	If !IsInCallStack("Tmsa215Imp")
		oX:Refresh("VwGridFAKE")
		oX:Refresh("VwGridDDL")
	EndIf
	oX:Refresh("VwGraphic")
Else
	Help("",1, "TMSA21518") //Informe os dados do Unitizador: Unitizador e Cod.Analico	
	T215SetPan(nPanelBkp)
EndIf

Return
//===========================================================================================================
/* Retorna as operações disponiveis para o Cadastramento de Motorista
@author  	Leandro Paulino
@version 	P11 R11.80
@build		700120420A
@since 	30/01/2013
@return 	aRotina - Array com as opçoes de Menu */
//===========================================================================================================
Static Function MenuDef()

Local aRotina := {}
						
						
//--Ao inclur uma nova opção no aRotina, atentar-se com a  posição da opção Versionamento, já que a rotina de versionamento verifica através da 
//--função GetBrowseOpc se a posição acionada foi a 8.
ADD OPTION aRotina Title STR0013 	Action 'AxPesqui' 			OPERATION 1 ACCESS 0 //--Pesquisar
ADD OPTION aRotina Title STR0014   Action 'VIEWDEF.TMSA215'		OPERATION 2 ACCESS 0 //--Visualizar
ADD OPTION aRotina Title STR0015   Action 'Tmsa215Car()' 		OPERATION 3 ACCESS 0 //--Carregar
ADD OPTION aRotina Title STR0016 	Action 'Tmsa215Alt()' 		OPERATION 4 ACCESS 0 //--Alterar
ADD OPTION aRotina Title STR0017 	Action 'VIEWDEF.TMSA215'		OPERATION 5 ACCESS 0 //--Excluir
ADD OPTION aRotina Title STR0035	Action 'Tmsa215Dsc()' 		OPERATION 4 ACCESS 0 //--Descarregar
ADD OPTION aRotina Title STR0036 	Action 'U_RTMSR30'			OPERATION 2 ACCESS 0 //--Imprimir
ADD OPTION aRotina Title STR0037	Action 'VIEWDEF.TMSA215'		OPERATION 9 ACCESS 0 //Versionamento

Return( aRotina ) 
//-------------------------------------------------------------------
Static Function DefStrModel( cAlias )
Local aArea    := GetArea()
Local bValid   := { || }
Local bWhen    := { || }
Local bRelac   := { || }
Local aAux     := {}

oStruct := FWFormModelStruct():New()

//-------------------------------------------------------------------
// Tabela
//-------------------------------------------------------------------
oStruct:AddTable( ;
cAlias          , ;  // [01] Alias da tabela
{}              , ;                // [02] Array com os campos que correspondem a primary key
"FAKE"          )                 // [03] Descrição da tabela



	//bValid := FwBuildFeature( 1, {||.T.}   ) 
	//bWhen  := FwBuildFeature( 2, SX3->X3_WHEN ) 
	//bRelac := FwBuildFeature( 3, SX3->X3_RELACAO ) 

	oStruct:AddField( ;
	"Posicao"         , ;              // [01] Titulo do campo
	"Posicao"         , ;              // [02] ToolTip do campo
	cAlias+"_POS"     , ;              // [03] Id do Field
	'C'               , ;              // [04] Tipo do campo
	3                 , ;              // [05] Tamanho do campo
	0                 , ;              // [06] Decimal do campo
	{||.T.}           , ;              // [07] Code-block de validação do campo
	NIL            	, ;              // [08] Code-block de validação When do campo
	NIL               , ;        // [09] Lista de valores permitido do campo
	.F.               , ;              // [10] Indica se o campo tem preenchimento obrigatório
	NIL                         , ;              // [11] Code-block de inicializacao do campo
	NIL                            , ;              // [12] Indica se trata-se de um campo chave
	NIL                            , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.F.     )                // [14] Indica se o campo é virtual


RestArea( aArea )

Return oStruct


//-------------------------------------------------------------------
Static Function DefStrView( cAlias )
Local aArea     := GetArea()
Local oStruct   := FWFormViewStruct():New()
Local aCombo    := {}
Local cGSC      := ''


//-------------------------------------------------------------------
// Campos
//-------------------------------------------------------------------
	aCombo := {}


	cGSC     := IIf( Empty( X3Cbox() ) , IIf( SX3->X3_TIPO == 'L', 'CHECK', 'GET' ) , 'COMBO' )

	oStruct:AddField( ;
	cAlias+"_POS"    , ;                // [01] Campo
	'01'             , ;                // [02] Ordem
	'Posicao'        , ;                // [03] Titulo
	'Posicao'        , ;                // [04] Descricao
	NIL              , ; 					// [05] Help
	'GET'            , ;   					// [06] Tipo do campo   COMBO, Get ou CHECK
	'@!'             , ;                // [07] Picture
	NIL              , ;         			// [08] PictVar
	''               , ;            		// [09] F3
	.T.   	 		  , ;               	// [10] Editavel
	''               , ;                // [11] Folder
	''               , ;                // [12] Group
	{}               , ;         			// [13] Lista Combo
	NIL              , ;           		// [14] Tam Max Combo
	''               , ;                // [15] Inic. Browse
	.F.     )               				// [16] Virtual


RestArea( aArea )

Return oStruct

//===========================================================================================================
/* Retorna a cor que sera preenchido o panel, de acordo com o unitizador
@author  	Leandro Paulino
@version 	P11 R11.80
@build		700120420A
@since 		18/02/2013
@return 		Numerico com o valor do Contexto*/
//===========================================================================================================
Static Function TA215Color(oView,nPerc,cUnitiz,cCodAna,lDelete,lAtuPerVis,lAtuUnitiz,cCor,cTexto)

Local oModel		:= FwModelActive()
Local lVazio		:= .F.
Local aUnitiz 		:= {}                                                            
Local lContUni 		:= (SuperGetMv('MV_TMSCGRF', , '1') == '1') .And. ReadVar() <> 'M->DDL_OCUPAC'//Verifica se a rotina utilizara o controle de unitizadores atrelados aos documentos do Cliente (DUH).

Default cCor		:= "#FFFFFF"
Default cTexto		:= ""
Default oView 		:= FwViewActive()
Default nPerc 		:= 0              
Default cUnitiz 	:= ""   
Default cCodAna 	:= ""                            
Default lDelete 	:= .F.                                        
Default lAtuPerVis	:= .F.
Default lAtuUnitiz	:= .T.

If oModel <> Nil .And. !lDelete  .And. Empty(cUnitiz) 
	cUnitiz :=	oModel:GetValue('MdGridDDL','DDL_UNITIZ')
EndIf 

DC1->(dbSetOrder(1))	
If !Empty (cUnitiz) .And. DC1->(dbSeek(xFilial('DC1')+ cUnitiz))
	cColor := DC1->DC1_CORUNI
	Do Case		
		Case oModel:GetValue('MdGridDDL','DDL_DESCAR') == '1'			
			cCor := '#FFFFFF'			
		Case cColor == '1' //--Amarelo
			If nPerc <= 25
				cCor := '#FFFFCE'
			ElseIf nPerc <= 50
				cCor := '#FFFF95'			
			ElseIf nPerc <= 75	    
				cCor := '#FFFF4D'			
			ElseIf nPerc <= 100				
				cCor := '#FFFC26'			
			Else				
				cCor := '#FFE800'
			EndIf		
		Case cColor == '2' //--Azul
			If nPerc <= 25
				cCor := '#A1BFDC'
			ElseIf nPerc <= 50				
				cCor := '#689ADE'			
			ElseIf nPerc <= 75	    				
				cCor := '#1E79E4'			
			ElseIf nPerc <= 100
				cCor := '#1F3FE4'			
			Else				
				cCor := '#2D4BAD'
			EndIf		
		Case cColor	== '3' //-Cinza
			If nPerc <= 25
				cCor := '#B8B8B8'
			ElseIf nPerc <= 50				
				cCor := '#949494'			
			ElseIf nPerc <= 75	    
				cCor := '#787878'			
			ElseIf nPerc <= 100
				cCor := '#5E5E5E'			
			Else				
				cCor := '#474747'
			EndIf		
		Case cColor == '4' //--Verde
			If nPerc <= 25
				cCor := '#00FAB0'
			ElseIf nPerc <= 50
				cCor := '#00FF64'			
			ElseIf nPerc <= 75	    
				cCor := '#00F233'			
			ElseIf nPerc <= 100				
				cCor := '#16AA00'			
			Else
				cCor := '#167200'
			EndIf		 	
		Case cColor == '5' //--Vermelho
			If nPerc <= 25
				cCor := '#FF6677'
			ElseIf nPerc <= 50			
				cCor := '#FF0050'
			ElseIf nPerc <= 75	    				
				cCor := "#FF000A"
			ElseIf nPerc <= 100				
				cCor := "#CF0000"
			Else				
				cCor := "#940000"
			EndIf
	EndCase
ElseIf lDelete	
	cCor := '#FFFFFF'		
EndIf            	    

If oModel:GetOperation() == MODEL_OPERATION_INSERT
	If lContUni
		If oView:GetBrowseOpc() == 8
			TA215Unit(@aUnitiz,.F.,,.T.,DDK->DDK_FILORI,DDK->DDK_VIAGEM)//--Pesquisa se Unitizador Informado está disponível na viagem.
		Else	
		 	TA215Unit(@aUnitiz,.F.,,.T.,oModel:GetValue('MdFieldDDK','DDK_FILORI'),oModel:GetValue('MdFieldDDK','DDK_VIAGEM'))//--Pesquisa se Unitizador Informado está disponível na viagem.
		EndIf	
		lVazio := Ascan(aUnitiz,{| e | e[2]+e[3]==cUnitiz+cCodAna }) == 0
	Else
		lVazio := nPerc == 0
	EndIf		
ElseIf !lDelete
	If IsInCallStack('Tmsa215Dsc') .And.  oModel:GetValue('MdGridDDL','DDL_DESCAR') == '1'
		lVazio := .T.	
	Else	
		lVazio := nPerc == 0
	EndIf	
EndIf
    
If !lDelete .And. !lVazio  
	cTexto := Posicione('DC1',1,xFilial('DC1')+oModel:GetValue('MdGridDDL','DDL_UNITIZ'),'DC1_DESUNI') + chr(10)+chr(13) 
	cTexto += oModel:GetValue('MdGridDDL','DDL_UNITIZ') + chr(10)+chr(13)
	cTexto += oModel:GetValue('MdGridDDL','DDL_CODANA') + chr(10)+chr(13)
	cTexto += AllTrim(Str(oModel:GetValue('MdGridDDL','DDL_OCUPAC'))+'%' )+ chr(10)+chr(13)
	cTexto += AllTrim(oModel:GetValue('MdGridDDL','DDL_FILDCA'))	+ chr(10)+chr(13)
	If oModel:GetValue('MdGridDDL','DDL_DESCAR') == '1'
		cTexto += STR0001 + chr(10)+chr(13) + STR0038 //UNITIZADOR //--Descarregado
	EndIf
ElseIf (!lDelete .And. lVazio .And. !IsInCallStack('TMSA215Dsc') ) .oR. nPerc == 0
	cTexto := Posicione('DC1',1,xFilial('DC1')+oModel:GetValue('MdGridDDL','DDL_UNITIZ'),'DC1_DESUNI') + chr(10)+chr(13) + 'VAZIO' + chr(10)+chr(13)//--VAZIO
	cTexto += AllTrim(oModel:GetValue('MdGridDDL','DDL_FILDCA'))
ElseIf oModel:GetValue('MdGridDDL','DDL_DESCAR') == '1'
	cTexto := Posicione('DC1',1,xFilial('DC1')+oModel:GetValue('MdGridDDL','DDL_UNITIZ'),'DC1_DESUNI') + chr(10)+chr(13) 
	cTexto += oModel:GetValue('MdGridDDL','DDL_UNITIZ') + chr(10)+chr(13)
	cTexto += oModel:GetValue('MdGridDDL','DDL_CODANA') + chr(10)+chr(13)
	cTexto += AllTrim(Str(oModel:GetValue('MdGridDDL','DDL_OCUPAC'))+'%' )+ chr(10)+chr(13)
	cTexto += STR0001 + chr(10)+chr(13) + STR0038 //UNITIZADOR //--Descarregado	
	
	//Atualiza campos de data e hora de descarregamento
	If Empty(oModel:GetValue('MdFieldDDK','DDK_DATDSC'))	
		oModel:GetModel( 'MdFieldDDK' ):SetValue( 'DDK_DATDSC', ddatabase )
	EndIf	
	If Empty(oModel:GetValue('MdFieldDDK','DDK_HORDSC'))
		oModel:GetModel( 'MdFieldDDK' ):SetValue( 'DDK_HORDSC', Left(StrTran(Time(),":",""),4) )
	EndIf		
	oModel:GetModel( 'MdFieldDDK' ):SetValue( 'DDK_DTFDSC', ddatabase )
	oModel:GetModel( 'MdFieldDDK' ):SetValue( 'DDK_HRFDSC', Left(StrTran(Time(),":",""),4) )
Else
	cTexto := STR0001 + chr(10)+chr(13) + STR0030 //UNITIZADOR //--DELETADO
EndIf	


If lAtuUnitiz
	TmA215AUni(oModel,oView,cCor,cTexto,lAtuPerVis,nPerc)
EndIf

Return Nil

//===========================================================================================================
/* Tmsa215Atu
@author  	Leandro Paulino
@			Substitui o shape criado anteriormente.
@version 	P11 R11.80
@build		700120420A
@since 		18/02/2013
@return 		Numerico com o valor do Contexto*/
//===========================================================================================================
Static Function TmA215AUni(oModel,oView,cCor,cTexto,lAtuPerVis,nPerc)

Local nShapeAtu	:= 0
Local nPercUni	:= 0 //Percentual que cada unitizador representa no veículo.
Local nOcpVis		:= 0
Local cHorCar		:= ''
Local cDatcar		:= ''
Local nQtdUniHor	:= 0
Local nQtdUniVer	:= 0


Default oModel		:= Nil
Default oView			:= Nil
Default cCor			:= ''
Default cTexto		:= ''
Default lAtuPerVis	:= .F.

//--SUBSTITUIR O SHAPE ANTIGO PELO ATUAL
nShapeAtu 	:= IIf(__Odlg:ShapeAtu>0,__Odlg:ShapeAtu,1)

__ODlg:DeleteItem (nShapeAtu )//--Exclusão do Panel	
TA215CalPn( oModel, .T., oView, oModel:GetValue('MdFieldDDK','DDK_CODVEI'), oModel:GetValue('MdFieldDDK','DDK_UNITIZ'), @nQtdUniVer, @nQtdUniHor,.T.,nShapeAtu,cCor,cTexto)

If lAtuPerVis .And. (oModel:GetOperation() == MODEL_OPERATION_INSERT .Or. oModel:GetOperation() == MODEL_OPERATION_UPDATE) 
	//Atualiza o percentual de ocupacao do veículo
	nPercUni:= 100 / nTotUni // Define percentual de cada unitizador perante ao veiculo	
	If __nOcuAnt > 0 
		//Verifica qual o percentual deverá ser retirado do cabeçalho
		nOcpVis := ( nPercUni*( __nOcuAnt/100))
		nOcpVis := oModel:GetValue('MdFieldDDK','DDK_OCPVIS') -  nOcpVis //--Retira do total o percentual anterior	
		oModel:GetModel( 'MdFieldDDK' ):SetValue( 'DDK_OCPVIS', nOcpVis )		
		If oModel:GetValue('MdGridDDL','DDL_DESCAR') <> '1'	
			//--Acrescenta o percentual atual no cabeçalho
			nOcpVis := (( nPercUni)*( nPerc/100)) //--Verifica quanto representao o valor atual
			nOcpVis += oModel:GetValue('MdFieldDDK','DDK_OCPVIS')
			oModel:GetModel( 'MdFieldDDK' ):SetValue( 'DDK_OCPVIS', nOcpVis )
		EndIf
	Else
		nOcpVis := (nPercUni*( nPerc/100))	
		nOcpVis += oModel:GetValue('MdFieldDDK','DDK_OCPVIS')	
		oModel:GetModel( 'MdFieldDDK' ):SetValue( 'DDK_OCPVIS', nOcpVis )		
	EndIf
	cHorCar := oModel:GetValue('MdFieldDDK','DDK_HORCAR')
	cDatCar := oModel:GetValue('MdFieldDDK','DDK_DATCAR')
	oModel:GetModel( 'MdGridDDL' ):SetValue( 'DDL_HORCAR', cHorCar )
	oModel:GetModel( 'MdGridDDL' ):SetValue( 'DDL_DATCAR', cDatCar )
	
		//--Gatilha campos da DDK na DDL
	If ( oModel:GetOperation() == MODEL_OPERATION_INSERT .Or. oModel:GetOperation() == MODEL_OPERATION_UPDATE ) 	
		If Empty(oModel:GetValue('MdGridDDL','DDL_RESCAR'))
			oModel:GetModel( 'MdGridDDL' ):LoadValue( 'DDL_RESCAR', oModel:GetValue('MdFieldDDK','DDK_RESCAR') )
			oModel:GetModel( 'MdGridDDL' ):LoadValue( 'DDL_NOMRCA', oModel:GetValue('MdFieldDDK','DDK_NOMRCA') )
		EndIf
		If !Empty(oModel:GetValue('MdFieldDDK','DDK_RESDSC')) .And. Empty(oModel:GetValue('MdGridDDL','DDL_RESDSC'))
			oModel:GetModel( 'MdGridDDL' ):LoadValue( 'DDL_RESDSC', oModel:GetValue('MdFieldDDK','DDK_RESCAR') )
			oModel:GetModel( 'MdGridDDL' ):LoadValue( 'DDL_NOMRDS', oModel:GetValue('MdFieldDDK','DDK_NOMRDS') )
		EndIf
	EndIf	
EndIf

	
If oView <> Nil

	If !IsInCallStack("Tmsa215Imp")
		oView:Refresh("VwGridFAKE")      
		oView:Refresh("VwGridDDL")
	EndIf
	oView:Refresh("VwGraphic")  
EndIf                  

Return (Nil)

//===========================================================================================================
/* Seta variavel nPanel para o mesmo escopo
@author  	Leandro Paulino
@version 	P11 R11.80
@build		700120420A
@since 		18/02/2013
@return 		Numerico com o valor do Contexto*/
//===========================================================================================================
Function T215SetPan(nSet)
	nPanelBkp := nPanel
	nPanel:=nSet	
Return .T.

//===========================================================================================================
/* Validacao de Campo
@author  	Leandro Paulino
@version 	P11 R11.80
@build		700120420A
@since 		18/02/2013
@return 		Numerico com o valor do Contexto*/
//===========================================================================================================               
Function TmsA215Vld	(cCampo)
                          
Local aArea		:= GetArea()
Local aAreaDA3	:= DA3->(GetArea())
Local cCodVei		:= ""
Local cCodAna		:= ''
Local cUnitiz		:= ""
Local lRet			:= .T.  
Local aUnitiz		:= {}
Local aFilDca		:= {}
Local cFilDca		:= ''                              
Local oModel		:= FwModelActive()
Local oMdlGrid	:= oModel:GetModel('MdGridFAKE')
Local oMdlDDL 	:= oModel:GetModel('MdGridDDL')
Local nZ			:= 0           
Local lPosFixa	:= .T.   
Local cTipVei		:= ""
Local cAliasQry	:= GetNextAlias()
Local cQuery		:= ""
Local lContUni	:= SuperGetMv('MV_TMSCGRF', ,'1') == '1'
Local lTercRbq    := DDK->(ColumnPos("DDK_CODRB3")) > 0            

Default cCampo		:= ReadVar()


If cCampo == "M->DDK_DATCAR"
	If dDataBase < M->DDK_DATCAR
		lRet := .F.	
	EndIf	
	If !Empty(M->DDK_HORCAR) .And. !Empty(M->DDK_DATCAR)
		lRet := ValDatHor(M->DDK_DATCAR,AllTrim(M->DDK_HORCAR))
	EndIf
	
	//lRet := ValDatHor(M->DDK_DTFCAR,IIf(!Empty(M->DDK_HRFCAR),M->DDK_HRFCAR,),M->DDK_DATCAR,M->DDK_HORCAR)
ElseIf cCampo == 'M->DDK_HORCAR
	
	If !Empty(M->DDK_HORCAR)				
		lRet := AtVldHora(M->DDK_HORCAR)								
	EndIf
	If lRet .And. !Empty(M->DDK_HORCAR)
		If lRet := ValDatHor(M->DDK_DATCAR,Alltrim(M->DDK_HORCAR))			
			If !Empty(M->DDK_DTFCAR) .And. !Empty(M->DDK_HRFCAR)
				//1º VALIDA SE A HORA DO FIM DO CARREGAMENT0 NÃO É MENOR QUE A HORA DO CARREGAMENTO.
				lRet := ValDatHor(M->DDK_DTFCAR,M->DDK_HRFCAR,M->DDK_DATCAR,M->DDK_HORCAR) 
			EndIf,
			If !Empty(M->DDK_DATDSC) .And. !Empty(M->DDK_HORDSC)
				//2º VALIDA SE A HORA DO CARREGAMENTO NÃO É MAIOR QUE A HORA DO INICIO DO DESCARREGAMENTO
				lRet := ValDatHor(M->DDK_DATDSC,M->DDK_HORDSC,M->DDK_DATCAR,M->DDK_HORCAR)
			EndIf
			If !Empty(M->DDK_DTFDSC) .And. !Empty(M->DDK_HRFDSC)
				//3º VALIDA SE A HORA DO CARREGAMENTO NÃO É MAIOR QUE A HORA DO FIM DO DESCARREGAMENTO
				lRet := ValDatHor(M->DDK_DTHDSC,M->DDK_HRFDSC,M->DDK_DATCAR,M->DDK_HORCAR)
			EndIf			
		EndIf				 
	EndIf	
ElseIf cCampo == "M->DDK_DTFCAR"

	If dDataBase < M->DDK_DTFCAR
		lRet := .F.
	EndIf	
	If !Empty(M->DDK_DTFCAR)
		lRet := ValDatHor(M->DDK_DTFCAR,IIf(!Empty(M->DDK_HRFCAR),AllTrim(M->DDK_HRFCAR),),M->DDK_DATCAR,AllTRim(M->DDK_HORCAR))
	EndIf

ElseIf cCampo == "M->DDK_HRFCAR"
	
	If !Empty(M->DDK_HRFCAR)				
		lRet := AtVldHora(M->DDK_HRFCAR)								
	EndIf
	If lRet .And. !Empty(M->DDK_HRFCAR) .And. !Empty(M->DDK_DTFCAR)
		lRet := ValDatHor(M->DDK_DTFCAR,AllTRim(M->DDK_HRFCAR),M->DDK_DATCAR,AllTRim(M->DDK_HORCAR))
	EndIf	
ElseIf cCampo == "M->DDK_DATDSC"
	If dDataBase < M->DDK_DATDSC
		lRet := .F.
	EndIf	
	If !Empty(M->DDK_DATDSC)
		lRet := ValDatHor(M->DDK_DATDSC,IIf(!Empty(M->DDK_HORDSC),AllTrim(M->DDK_HORDSC),),M->DDK_DTFCAR,AllTRim(M->DDK_HRFCAR))
	EndIf
ElseIf cCampo == "M->DDK_HORDSC" 

	If !Empty(M->DDK_HORDSC)				
		lRet := AtVldHora(M->DDK_HORDSC)								
	EndIf
	If lRet .And. !Empty(M->DDK_HORDSC) .And. !Empty(M->DDK_DATDSC)
		lRet := ValDatHor(M->DDK_DATDSC,AllTrim(M->DDK_HORDSC),M->DDK_DTFCAR,AllTRim(M->DDK_HRFCAR))
	EndIf	

ElseIf cCampo == "M->DDK_DTFDSC"
	If dDataBase < M->DDK_DTFDSC
		lRet := .F.
	EndIf	
	If lRet .And. !Empty(M->DDK_DTFDSC)
		lRet := ValDatHor(M->DDK_DTFDSC,IIf(!Empty(M->DDK_HRFDSC),AllTrim(M->DDK_HRFDSC),),M->DDK_DATDSC,AllTRim(M->DDK_HORDSC))
	EndIf
ElseIf cCampo == "M->DDK_HRFDSC"

	If !Empty(M->DDK_HRFDSC)				
		lRet := AtVldHora(M->DDK_HRFDSC)								
	EndIf
	If lRet .And. !Empty(M->DDK_HRFDSC) .And. !Empty(M->DDK_DTFDSC)
		lRet := ValDatHor(M->DDK_DTFDSC,AllTrim(M->DDK_HRFDSC),M->DDK_DATDSC,AllTRim(M->DDK_HORDSC))
	EndIf	

ElseIf cCampo == 'M->DDK_CODVEI'           
	cCodVei := M->DDK_CODVEI
	If !Empty(cCodVei)
		If !ExistCpo("DA3")
			Help("",1,"TMSA21506") //"Veículo inválido ou não está sendo utilizado na viagem"
			lRet := .F.
		EndIf
					
		If lRet .And. !Empty(M->DDK_FILORI+M->DDK_VIAGEM)		
			DTR->(dbSetOrder(3))
			If DTR->(!dbSeek(xFilial("DTR")+M->DDK_FILORI+M->DDK_VIAGEM+M->DDK_CODVEI))
				Help("",1,"TMSA21506") //"Veículo inválido ou não está sendo utilizado na viagem"
				lRet := .F.
			EndIf
			If lRet
				M->DDK_CODRB1 := DTR->DTR_CODRB1
				M->DDK_CODRB2 := DTR->DTR_CODRB2
				If lTercRbq
					M->DDK_CODRB3 := DTR->DTR_CODRB3
				EndIf
				If lTercRbq
					If Empty(M->DDK_CODRB1) .And. Empty(M->DDK_CODRB2) .And. Empty(M->DDK_CODRB3)
						M->DDK_VEICAR := '0'
					Else	                 
						M->DDK_VEICAR := '1'
					EndIf
				Else
					If Empty(M->DDK_CODRB1) .And. Empty(M->DDK_CODRB2)
						M->DDK_VEICAR := '0'
					Else	                 
						M->DDK_VEICAR := '1'
					EndIf
				EndIf
			EndIf
		ElseIf lRet
			DA3->(dbSetOrder(1))
			If DA3->(dbSeek(xFilial('DA3')+cCodVei))
				If DA3->DA3_STATUS == '3'
					Help("",1,"TMSA21506") //"Veículo não se encontra disponível na filial. Verifique o status do veículo!"
					lRet := .F.
				EndIf				
			Else
				lRet := .F.
			EndIf					
		EndIf
		If lRet
			cQuery := "SELECT COUNT (*) QTDVEI "
			cQuery += "			FROM " + RetSqlName("DDK") + " DDK "
			cQuery += "			WHERE DDK.DDK_FILIAL = '" + xFilial("DDK")+ "' "
			cQuery += "				AND DDK.DDK_CODVEI =  '" + cCodVei 	+ "' "
			cQuery += "				AND DDK.DDK_VIAGEM = ' ' "
			cQuery += "				AND DDK.D_E_L_E_T_ = ' '
			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)						
			If (cAliasQry)->QTDVEI > 0
				Help("",1, "TMSA21516") //Veiculo utilizado em outro carregamento grafico que não possui viagem.
			 	lRet := .F.
			EndIf
			(cAliasQry)->(dbCloseArea())
			
			If lRet
				cQuery := " SELECT COUNT (*) QTDEMVIAG "
				cQuery += " 	FROM " + RetSqlName("DDK") + " DDK "
				cQuery += "	INNER JOIN " + RetSqlName("DTQ") + " DTQ ON "
				cQuery += " 		DDK_FILORI = DTQ_FILORI AND DDK_VIAGEM = DTQ_VIAGEM " 
				cQuery += "	WHERE DDK.DDK_FILIAL = '" + xFilial("DDK")+ "' "
				cQuery += " 		AND DTQ.DTQ_STATUS <> '3' "
				cQuery += "		AND DTQ.DTQ_FILIAL = '" + xFilial("DTQ")+ "' "
				cQuery += " 		AND DDK.DDK_CODVEI = '" + cCodvei + "' "
				cQuery += "		AND DTQ.D_E_L_E_T_ = ' ' "
				cQuery += "		AND DDK.D_E_L_E_T_ = ' ' "
				cQuery := ChangeQuery(cQuery)
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)						
				If (cAliasQry)->QTDEMVIAG > 0					
  					If MsgYesNo(STR0039 + " " + STR0052 ) //--Veiculo utilizado em outro carregamento gráfico, no qual sua viagem não foi encerrada. 'Desejar utiliza-lo mesmo assim???'
						lRet := .T.
					Else
						lRet := .F.
					EndIf	
				EndIf     				
				(cAliasQry)->(dbCloseArea())		
			EndIf	 		
					 
		EndIf
		
	Else	
		M->DDK_CODRB1 := Space(Len(DDK_CODRB1))
		M->DDK_CODRB2 := Space(Len(DDK_CODRB2))
		If lTercRbq
			M->DDK_CODRB3 := Space(Len(DDK_CODRB3))	
		EndIf
	EndIf	
ElseIf  cCampo == 'M->DDK_FILORI' .Or. cCampo == 'M->DDK_VIAGEM'
	
	//-- Posiciona o DTQ(Geracao de Viagem).
	
	If !Empty(M->DDK_FILORI) .And. !Empty(M->DDK_VIAGEM) 
		DTQ->(dbSetOrder(2))
		DTR->(dbSetOrder(1))
		If DTQ->(dbSeek(FwXFilial('DTQ')+M->DDK_FILORI+M->DDK_VIAGEM))
			If !TmsA210Srv(DTQ->DTQ_SERTMS)
				lRet := .F.	
			ElseIf DTQ->DTQ_SERTMS <> '2'
				Help(" ",1,"TMSA21512") //--O carregamento por Grafico por Unitizador, é permitido apenas para Viagens de Transporte.
				lRet := .F.
				// Verifica se existe complemento de viagem
			ElseIf  !DTR->(MsSeek(xFilial('DTR')+M->DDK_FILORI+M->DDK_VIAGEM))
				Help( " ", 1, "TMSA24002",, 'Viagem :' + ' : '+ M->DDK_FILORI + " " + M->DDK_VIAGEM, 4, 1 ) //"Complemento de viagem nao encontrado (DTR)" ### "Viagem : "
				lRet := .F.
			ElseIf !DTQ->DTQ_STATUS $ ('14') 
				Help(" ", 1, "TMSA21519") //Viagem indisponivel para inclusao do carregamento grafico.#//--Verifique o status da viagem.
				lRet := .F.
			ElseIf DTQ->DTQ_FILATU <> cFilAnt
				Help(' ', 1, 'TMSXFUNA16') //-- Viagem nao esta Disponivel para esta Filial
				lRet := .F. 
			EndIf
		Else
			lRet:= .F.	          
			Help(' ', 1, 'TMSXFUNA7') //-- Viagem nao encontrada (DTQ).
		EndIf
	EndIf	                                                      	
ElseIf cCampo == 'M->DDK_VEICAR'
	If M->DDK_VEICAR == '0' .And. !Empty(M->DDK_CODRB1)
		Help("",1,"TMSA21504") //--Quando existir reboque, o carregamento nao pode ser feito no veiculo.
		lRet := .F.	
	EndIf	                       
	If M->DDK_VEICAR == '0'
		cCodVei := M->DDK_CODVEI
	ElseIf M->DDK_VEICAR == '1'		
		cCodVei := M->DDK_CODRB1
	ElseIf M->DDK_VEICAR == '2'	
		cCodVei := M->DDK_CODRB2
	ElseIf M->DDK_VEICAR == '3' .And. lTercRbq
		cCodVei := M->DDK_CODRB3
	EndIf
	If !Empty(Posicione('DA3',1,xFilial('DA3')+cCodVei,'DA3_TIPVEI'))		
		If !(Posicione('DUT',1,xFilial('DUT')+DA3->DA3_TIPVEI,'DUT_QTUNIH') > 0 .And. (DUT->DUT_QTUNIV) > 0)
			lRet := .F.
		EndIf
		lRet := .F.
	EndIf			
	If !lRet .And. Posicione('DA3',1,xFilial('DA3')+cCodVei,'DA3_LARINT') <= 0 .Or. DA3->(DA3_COMINT) <= 0//Convertido em Centímetros
		Help (" ",1,"TMSA21501")// 'No cadastro do Veiculo informado é necessario informar a Largura Interna e Comprimento Interno do Veiculo!'
		lRet := .F.
	Else
		lRet := .T.
	EndIf					
ElseIf cCampo == 	'M->DDK_UNITIZ'
	cUnitiz := M->DDK_UNITIZ	
	If lRet .And. Posicione('DC1',1,xFilial('DC1')+cUnitiz,'DC1_LRGMAX') <= 0 .Or. DC1->(DC1_CMPMAX) <= 0 //Convertido em Centímetros
		Help (" ",1,"TMSA21502")// 'No cadastro do unitizador informado é necessario informar a Largura Interna e Comprimento Interno do Veiculo!'	
		lRet := .F.			
	EndIf
	If lRet  	
		If M->DDK_VEICAR == '0'
			cCodVei := M->DDK_CODVEI
		ElseIf M->DDK_VEICAR == '1'		
			cCodVei := M->DDK_CODRB1
		ElseIf M->DDK_VEICAR == '2'	
			cCodVei := M->DDK_CODRB2
		ElseIf M->DDK_VEICAR == '3' .And. lTercRbq
			cCodVei := M->DDK_CODRB3
		EndIf                                                   	
		If !Empty(cTipVei:= Posicione('DA3',1,xFilial('DA3')+cCodVei,'DA3_TIPVEI'))
			If DUT->(FieldPos('DUT_QTUNIH') > 0)  .And. DUT->(FieldPos('DUT_QTUNIV') > 0) 
				If !((Posicione('DUT',1,xFilial('DUT')+cTipVei,'DUT_QTUNIH')) > 0 .And. DUT->DUT_QTUNIV > 0)
					lPosFixa := .F.
				EndIf				
			Else
				lPosFixa := .F.
			EndIf	
		Else
			lPosFixa := .F.
		EndIf	
		If !lPosFixa
			If DA3->DA3_LARINT <= 0 .Or. DA3->(DA3_COMINT) <= 0//Convertido em Centímetros
				oModel:SetErrorMessage (,,,,,STR0034)//--'"No cadastro do Veiculo informado é necessario informar a Largura Interna e Comprimento Interno do Veiculo!'
				lRet := .F.
			EndIf
		EndIf
		//--Nao é necessario validar se o unitizador está disponível ao preenche-lo no cabeçalho, já que o cabeçalho serve apenas para inficar a qtd.de posições no veículo
		/*TA215Unit(@aUnitiz,.F.)//--Pesquisa se Unitizador Informado está disponível na viagem
		If Ascan(aUnitiz ,{ | e | e[2] == M->DDK_UNITIZ }) <= 0
			Help("",1,"TMSA21508")//--Unitizador não está disponível na viagem!
			lRet := .F.
		EndIf*/
	EndIf	
	
ElseIf cCampo == 'M->DDL_UNITIZ'
	TA215Unit(@aUnitiz,.F.,, lContUni ,oModel:GetValue('MdFieldDDK','DDK_FILORI'),oModel:GetValue('MdFieldDDK','DDK_VIAGEM'))//--Pesquisa se Unitizador Informado está disponível na viagem	
	If !Empty(FwFldGet("DDL_CODANA"))
		If Ascan(aUnitiz ,{ | e | e[2]+e[3] == FwFldGet("DDL_UNITIZ")+FwFldGet("DDL_CODANA") }) <= 0
			If MsgYesNo(STR0049 + STR0050) //--Unitizador nao pertence a viagem//'. Deseja Incluir como unitizador vazio???'				
				TA215Color(,FwFldGet("DDL_OCUPAC"),FwFldGet("DDL_UNITIZ"),FwFldGet("DDL_CODANA"))
			Else
				oMdlDDL:DeleteLine()
			EndIf
		EndIf
	EndIf	
		               
ElseIf cCampo == 'M->DDL_CODANA'
	TA215Unit(@aUnitiz,.F., , lContUni ,oModel:GetValue('MdFieldDDK','DDK_FILORI'),oModel:GetValue('MdFieldDDK','DDK_VIAGEM'))//--Pesquisa se Unitizador Informado está disponível na viagem		
	If Ascan(aUnitiz ,{ | e | e[2]+e[3] == FwFldGet("DDL_UNITIZ")+FwFldGet("DDL_CODANA") }) <= 0
		If MsgYesNo(STR0049 + STR0050) //--Unitizador nao pertence a viagem//'. Deseja Incluir como unitizador vazio???'						
			TA215Color(,FwFldGet("DDL_OCUPAC"),FwFldGet("DDL_UNITIZ"),FwFldGet("DDL_CODANA"))
		Else
			oMdlDDL:DeleteLine()	
		EndIf		
	Else
		TA215Color(,FwFldGet("DDL_OCUPAC"),FwFldGet("DDL_UNITIZ"),FwFldGet("DDL_CODANA"))
	EndIf
    
	//--Gatilha a Filial de Descarga
	If oModel <> Nil
		DTQ->(dbSetOrder(2))                                                 		
		If DTQ->(MsSeek(xFilial("DTQ")+oModel:GetValue('MdFieldDDK','DDK_FILORI')+oModel:GetValue('MdFieldDDK','DDK_VIAGEM')))
			aFilDca := TMSRegDca(DTQ->DTQ_ROTA,,.F.)
			cFilDca := IIf(Len(aFilDca) == 1, aFilDca[1][3],'')
		EndIf	
	EndIf	
	oModel:GetModel( 'MdGridDDL' ):SetValue( 'DDL_FILDCA', cFilDca )

ElseIf cCampo == 'M->DDL_FILDCA'

	If oModel <> Nil
		DTQ->(dbSetOrder(2))
		If DTQ->(MsSeek(xFilial("DTQ")+oModel:GetValue('MdFieldDDK','DDK_FILORI')+oModel:GetValue('MdFieldDDK','DDK_VIAGEM')))
			aFilDca := TMSRegDca(DTQ->DTQ_ROTA,,.F.)                                               
			cFilDca := oModel:GetValue( 'MdGridDDL','DDL_FILDCA')
			If AsCan(aFilDca,{|e| e[3] == cFilDca}) == 0
				Help('',1,'TMSA21511') //-- Na viagem atual não existe descarga programa para a filial informada.
				lRet := .F.
			EndIf
		Else
			lRet := TMSValidEmp(cEmpAnt+oModel:GetValue( 'MdGridDDL','DDL_FILDCA'))			
		EndIf
		
	EndIf
EndIf

RestArea( aArea )
RestArea( aAreaDA3 )
Return lRet


//===========================================================================================================
/* Load Grid Fake
@author  	Leandro Paulino
@version 	P11 R11.80
@build		700120420A
@since 		18/02/2013
@return 		array com todos os panels criados no carregamento na operação de inclusão*/
//===========================================================================================================
Static Function LoadMdlFak( oObj, lLoad )

Local aRet 	:= aClone( FormLoadGrid( oObj, lLoad ) )
Local nQtdPos	:= 0//
Local nCount	:= 0
Local cVeiCar	:= Tmsa215Vei(DDK->DDK_VEICAR)
Local cUnitiz := DDK->DDK_UNITIZ
Local lTercRbq    := DDK->(ColumnPos("DDK_CODRB3")) > 0

nQtdPos:= TA215CalPn( , , , cVeiCar, cUnitiz )

For nCount := 1 To nQtdPos
	Aadd( aRet, { nCount, {  AllTrim(StrZero(nCount,3)), .F.  } } )
Next nCount

Return( aRet )


//===========================================================================================================
/* Pesquisa Unitizadores disponíveis para a viagem
@author  	Leandro Paulino
@version 	P11 R11.80
@build		700120420A
@since 		18/02/2013
@return 		Unitizador e Código analitico disponiveis para a viagem*/
//===========================================================================================================
Function TA215Unit(aUnitiz,lBrowse,lInclui,lUnitizDoc,cFilOri,cViagem)

Local cAliasQry:= ""
Local cQuery 	 := ""
Local lRet 	 := .T.             
Local oModel 	 := Nil
Local nLine 	 := 0
Local aSaveLine:= FWSaveRows()
Local cUnitBkp := ""
Local cCdAnBkp := ""               

Default aUnitiz   := {}
Default lBrowse   := .T.
Default lInclui   := .T. //--Se for Inclusão traz apenas unitizadores que estão disponíveis, caso contrário trará todos unitizadores independente do Status
Default lUnitizDoc:= .F.
Default cFilOri   := ''
Default cViagem   := ''


If lUnitizDoc //--Para consultar Unitizadores que possuem Doctos
	CursorWait()
	cQuery := "SELECT DUH_UNITIZ, DUH_CODANA, DUH_STATUS, DUD_FILORI, DUD_VIAGEM "
	cQuery += "	FROM " + RetSqlName("DUD")+ " DUD "
	cQuery += " 	INNER JOIN " + RetSqlName("DTC") + " DTC ON"
	cQuery += "  		DTC_FILIAL		= DUD_FILIAL AND"
	cQuery += "		DTC_FILORI		= DUD_FILORI AND"
	cQuery += "		DTC_DOC   		= DUD_DOC AND"
	cQuery += "		DTC.D_E_L_E_T_= ''"
	cQuery += "	INNER JOIN " + RetSqlName("DUH") + " DUH ON"
	cQuery += " 		DTC_FILIAL		= DUH_FILIAL AND"
	cQuery += " 		DTC_FILORI  	= DUH_FILORI AND"
	cQuery += "		DTC_NUMNFC  	= DUH_NUMNFC AND"
	cQuery += "		DTC_SERNFC  	= DUH_SERNFC		"
	cQuery += "	WHERE DUH.DUH_FILIAL  	= '" + xFilial('DUH') + "'"
	cQuery += "	  	AND DUH.DUH_FILORI  	= '" + cFilOri + "'"
	cQuery += "   	AND DUH.DUH_UNITIZ 	<> ' '"       
	cQuery += "   	AND DUH.D_E_L_E_T_  	= ' '"
	cQuery += "	  	AND DUD.DUD_FILORI  	IN ('" + cFilOri + "', '" + Space(Len(DUD->DUD_FILORI)) + "')"
	cQuery += "	  	AND DUD.DUD_VIAGEM  	IN ('" + cViagem + "', '" + Space(Len(DUD->DUD_VIAGEM)) + "')"	
	cQuery += "   	AND DUD.D_E_L_E_T_  	= ' '"
	cQuery += " GROUP BY DUH_UNITIZ, DUH_CODANA, DUH_STATUS, DUD_FILORI, DUD_VIAGEM"
	cQuery 	:= ChangeQuery(cQuery)
	cAliasQry 	:= GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
	While (cAliasQry)->(!Eof())                             	
		If (cFilOri + cViagem) == (cAliasQry)->(DUD_FILORI + DUD_VIAGEM)        
			Aadd( aUnitiz, { .F., (cAliasQry)->DUH_UNITIZ,(cAliasQry)->DUH_CODANA })
		EndIf			
		(cAliasQry)->(dbSkip())
	EndDo
	(cAliasQry)->(dbCloseArea())
	CursorArrow()
Else				      
	oModel:= FwModelActive()
	If oModel <> Nil
		If Empty(cFilOri) .And. Empty(cViagem)
			cFilOri := oMOdel:GetModel( 'MdFieldDDK' ):Getvalue("DDK_FILORI")
			cViagem := oMOdel:GetModel( 'MdFieldDDK' ):Getvalue("DDK_VIAGEM") 
		EndIf
		nLine := oModel:GetModel( 'MdGridDDL' ):GetLine()
		If oModel:GETOPERATION() == MODEL_OPERATION_UPDATE .And. oMOdel:GetModel( 'MdGridDDL' ):Length() > 1	
			//--Busca os dados da linha Deletada
			IIf((nLine == 1),nLine++,nLine--) 
			oModel:GetModel( 'MdGridDDL' ):GoLine(nLine)
			cUnitBkp := oModel:GetModel( 'MdGridDDL' ):Getvalue("DDL_UNITIZ")
			cCdAnBkp := oModel:GetModel( 'MdGridDDL' ):Getvalue("DDL_CODANA")	
		EndIf 
	EndIf	                                                               
	CursorWait()
	cQuery := "SELECT DCO_UNITIZ, DCO_CODANA, DCO_STATUS, DC1_DESUNI "
	cQuery += " 	FROM " + RetSqlName("DCO")+ " DCO "
	cQuery += " 	INNER JOIN " + RetSqlName("DC1") + " DC1 ON"
	cQuery += "  		DC1_FILIAL 		= DCO_FILIAL AND"
	cQuery += "			DC1_CODUNI 		= DCO_UNITIZ AND"	
	cQuery += "			DC1.D_E_L_E_T_ 	= ''"	
	cQuery += " 	WHERE (DCO_FILATU IN ('" + cFilAnt + "', '" +Space(Len(DCO->DCO_FILATU)) + "')"
	If lInclui
		cQuery += " 	AND DCO_STATUS IN ('1','2') "
	EndIf	
	cQuery += "	   		AND DCO_FILORI  IN ('" + cFilOri + "', '" + Space(Len(DCO->DCO_FILORI)) + "')"
	cQuery += "	   		AND DCO_VIAGEM  IN ('" + cViagem + "', '" + Space(Len(DCO->DCO_VIAGEM)) + "'))"
	cQuery += "			OR (DCO_STATUS = '3'"
	cQuery += "			AND DCO_FILATU = '" + cFilAnt + "'"
	cQuery += "			AND DCO_FILORI = '" + cFilOri + "'"
	cQuery += "			AND DCO_VIAGEM = '" + cViagem + "')"
	cQuery += " 		AND DCO.D_E_L_E_T_ = '' "	
	cQuery += "ORDER BY DCO_UNITIZ, DCO_CODANA"
	cQuery := ChangeQuery(cQuery)
	cAliasQry := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
	
	CursorArrow()
	
	DC1->(dbSetOrder(1))               
	While (cAliasQry)->(!Eof())                             	
		If (cAliasQry)->DCO_UNITIZ+(cAliasQry)->DCO_CODANA <> cUnitBkp + cCdAnBkp //-- Só traz Unitizadores que não foram informados no Grid FAKE
			Aadd( aUnitiz, { .F., (cAliasQry)->DCO_UNITIZ,(cAliasQry)->DCO_CODANA, (cAliasQry)->DC1_DESUNI,(cAliasQry)->DCO_STATUS  })	
		EndIf	
		(cAliasQry)->(dbSkip())
	EndDo
	(cAliasQry)->(dbCloseArea())		
	
	dbSelectArea("DUH")
	
EndIf	

If Len(aUnitiz) > 0 .And. lBrowse
	lRet := TMSABrowse(aUnitiz,STR0002,,,,.T.,{ RetTitle("DUH_UNITIZ"), RetTitle("DUH_CODANA"),RetTitle("DC1_DESUNI")  }) //--"Unitizadores Disponíveis"
	If lRet
		cUnitiz := aUnitiz[Ascan(aUnitiz,{ | e | e[1] == .T. })][2]
		cCodAna := aUnitiz[Ascan(aUnitiz,{ | e | e[1] == .T. })][3]
		DCO->(dbSetOrder(1))
		DCO->(dbSeek(xFilial('DCO')+cUnitiz+cCodAna))
	EndIf
ElseIf Len(aUnitiz) < 1 .And. lBrowse		
  	Help('',1,'TMSA21517')//Nao existe unitizador disponivel
	lRet := .F.
EndIf
	
FWRestRows( aSaveLine )

Return (lRet)

//======================================================================================
/* Pre Validacao do Model DDL
@author  	Leandro Paulino
@version 	P11 R11.80
@build		700120420A
@since 		18/02/2013
@return 		Logico*/
//======================================================================================
Static Function PreVldDDL()

Local lRet 		:= .T.    
Local nOperation 	:= 0
Local aSaveLine 	:= FWSaveRows()
LOcal oModel 		:= FwModelActive() 
Local oMdlDDL 	:= oModel:GetModel('MdGridDDL')
Local nLine 		:= oMdlDDL:GetLine()
Local cUnitiz    	:= "" 
Local cCodAna		:= ""

If lRet := nTotUni > 0
	
	If !Empty(oMdlDDL:GetValue('DDL_UNITIZ') ) .And. !Empty(oMdlDDL:GetValue('DDL_CODANA'))
		cUnitiz := oMdlDDL:GetValue('DDL_UNITIZ')
		cCodAna := oMdlDDL:GetValue('DDL_CODANA')
	Else
		cUnitiz := DCO->DCO_UNITIZ
		cCodAna := DCO->DCO_CODANA
	EndIf
	
	nOperation := oModel:GetOperation()                                             
	
	If nOperation == MODEL_OPERATION_INSERT
		If Empty(M->DDK_CODVEI)//.Or. Empty(M->DDK_VEICAR)
			Help("",1,"TMSA21503") // Preencha a sessão dados do carregamento.
			lRet := .F.			               		
		EndIf        
		//--Nao permite incluir uma nova linha no Grid na operação de inclusão
		If nLine > 1 .And. !IsInCallStack('DeleteLine')
			lRet := .F.	
			oMdlDDL:DeleteLine()
		EndIf
	EndIf	      
	
	If nOperation == MODEL_OPERATION_UPDATE .And. !IsInCallStack('DeleteLine')
		If oMdlDDL:Length() > 1
			If nLine == 1
				nLine++
			   oMdlDDL:GoLine(nLine)	
			   If !oMdlDDL:IsDeleted()
		     		lRet := .F.
					oMdlDDL:GoLine(1)
			  		oMdlDDL:DeleteLine()	
					Help("",1,"TMSA21514") //--Existem duas linhas ativas para o mesmo Unitizador.
			  	Else	                                                                           
				  	oMdlDDL:GoLine(1)
				EndIf  	
			  	
			ElseIf nLine == 2
				//Se a primeira linha não estiver deletada 
		   	nLine--
			   oMdlDDL:GoLine(nLine)	
		   	If !oMdlDDL:IsDeleted()
		   		lRet := .F.
				   oMdlDDL:GoLine(2)
					oMdlDDL:DeleteLine()                                                          
		   	Else   	
					oMdlDDL:GoLine(2)
				EndIf	
			EndIf
		EndIf	
	EndIf
	
	If lRet
		If IsInCallStack('Tmsa215')
			If IsInCallStack('DeleteLine')
				TA215Color( Nil, 0, , ,.T.  )
			/*Else  	
				TA215Color( Nil,oMdlDDL:GetValue('DDL_OCUPAC'),cUnitiz,cCodAna,.F.  )*/
			EndIf                     
		EndIf
		__nOcuAnt :=   oMdlDDL:GetValue('DDL_OCUPAC')	
		If nOperation == MODEL_OPERATION_DELETE
			lRet := .F.
			oMdlDDL:DeleteLine()
		EndIf 
	EndIf	
EndIf
FWRestRows( aSaveLine )
			
Return lRet

//===========================================================================================================
/* Segura a Transação para gravar o DTA 
@author  	Leandro Paulino
@version 	P11 R11.80
@build		700120420A
@since 		18/02/2013
@return 		Numerico com o valor do Contexto*/
//===========================================================================================================
Static Function CommitMdl( oModel )

Local lRet 		:= .T.
Local nOpcX		:= oModel:GetOperation()            
Local oMdlDDK		:= oModel:GetModel('MdFieldDDK')            		
Local oMdlGrid	:= oModel:GetModel('MdGridFAKE')
Local oMdlDDL		:= oModel:GetModel('MdGridDDL' )
Local cUnitiz		:= ""
Local cCodAna		:= ""                                 
Local cFilDca		:= ""
Local cFilOri		:= ""
Local cViagem		:= ""
Local nZ			:= 0
Local nX			:= 0   
Local aUnitGrv	:= {}       
Local lEstorno	:= .F.
Local lAltera		:= .F.           
Local nQtdUniGrv	:= 0
Local aUnitRec	:= {}
Local nRecno		:= 0
Local nCount		:= 0
Local aUnitAti	:= {}
Local aUnitiz		:= {}
Local aUnitErr	:= {}
Local cMsgErro	:= ""        
Local lGrvDTA		:= .T.                           
Local cStatus    := ""
Local nAcaoUniti	:= 0
Local cStatusUni	:= ""
Local cLocal 		:= SuperGetMv('MV_TMSLOCP',,'99')               
Local cLocaliz	:= Posicione("SBE",1,xFilial("SBE")+cLocal,"BE_LOCALIZ")
Local bExistDoc  	:= {||}
Local lViagem 	:= .T. //Define se possui viagem no carregamento gráfico.
Local lContUni 	:= (SuperGetMv('MV_TMSCGRF', , '1') == '1') //Verifica se a rotina utilizara o controle de unitizadores atrelados aos documentos do Cliente (DUH).
Local cRet			:= '' //Retorno da gravaçao do TMSA148 - Controle de Unitizador...
Local aUnitDel	:= {}                          
Local oModel14	:= Nil
Local cStaDsc		:= ''
Local nPosUnit	:= 0                            

If !oMdlGrid:IsEmpty()
	cFilOri:= oMdlDDK:GetValue("DDK_FILORI")
	cViagem:= oMdlDDK:GetValue("DDK_VIAGEM")
	lViagem := !Empty(cFilori) .And. !Empty(cViagem)
	Begin Transaction
		lAltera := nOpcx == MODEL_OPERATION_UPDATE
		If lViagem .And. lContUni //Se possui viagem e controla unitizadores para gravacao DTA.
		
			If oModel:GetOperation() == MODEL_OPERATION_DELETE .And. lViagem
				If !TMSChkViag( cFilOri, cViagem,.T.,.F.,.F.,.F., .F., .F., , .T., , , ,.T. )
					oModel:SetErrorMessage (,,,,,STR0006,STR0012)//--'Viagem nao esta em Aberto'//--Efetue o estorno do fechamento da Viagem
					lRet := .F.
				EndIf
			EndIf
			If oModel:GetOperation() == MODEL_OPERATION_DELETE
				cStatus := '3'
			EndIf
			If lRet .And. (!IsInCallStack('TMSA210'))
				
				If nOpcx == MODEL_OPERATION_INSERT
					lRet := TmsA215TOK(@cUnitiz,@cCodAna,.T.,@aUnitiz) 	/*	FUNCAO QUE VERIFICA SE TODOS UNITIZADORES DOS DOCUMENTOS INFORMADOS FORAM CARREGADOS*/
					If lRet
						aUnitiz := {}
						cStatus := '2'
						TA215Unit(@aUnitiz,.F.,nOpcx == MODEL_OPERATION_INSERT)//--Pesquisa se Unitizador Informado está disponível na viagem
						bExistDoc := {|| Ascan(aUnitiz,{| e | e[2]+e[3]+e[5]==cUnitiz+cCodAna+cStatus }) > 0 }  //--Se Unitizador tiver documento atrelado, grava TMSA210
					EndIf
				Else
					TA215Unit(@aUnitiz,.F.,.F.,.T.,oModel:GetValue('MdFieldDDK','DDK_FILORI'),oModel:GetValue('MdFieldDDK','DDK_VIAGEM'))//--Pesquisa se Unitizador Informado possui documento.
					bExistDoc:= {|| Ascan(aUnitiz,{| e | e[2]+e[3]==cUnitiz+cCodAna }) > 0 }
				EndIf
				If lRet .And. lViagem
					For nZ := 1 To oMdlGrid:Length()
						If lRet
							oMdlGrid:GoLine( nZ )
							If !oModel:GetModel( 'MdGridDDL' ):IsEmpty()
								oModel:GetModel( 'MdGridDDL' ):GoLine( 1 )
								For nx := 1 To oMdlDDL:Length()
									oModel:GetModel( 'MdGridDDL' ):GoLine( nx )
									lEstorno  := oModel:GetModel( 'MdGridDDL' ):IsDeleted()  .Or. nOpcx == MODEL_OPERATION_DELETE
									nAcaoUniti:= IIf(lEstorno,2,4)
									cStatusUni:= IIf(lEstorno,'2','3')
									cUnitiz:= oModel:GetModel( 'MdGridDDL' ):Getvalue("DDL_UNITIZ")
									cCodAna:= oModel:GetModel( 'MdGridDDL' ):Getvalue("DDL_CODANA")
									cFilDca:= oModel:GetModel( 'MdGridDDL' ):Getvalue("DDL_FILDCA")
									nRecno := oModel:GetModel( 'MdGridDDL' ):GetDataId()
									cStaDsc:= oModel:GetModel( 'MdGridDDL' ):GetValue("DDL_DESCAR")
			 						//--Verifica se o Unitizador Informado possui Documentos Vinculados		
			 						//--Se possuir efetua gravação do DTA, caso contrário não faz nada
									If lAltera
										cStatus := IIf(lEstorno,'3','2')  //--Status em que o Unitizador deve estar para incluir/estornar DTA (Estorno==3,Inclusão==2)
									EndIf
									If Eval(bExistDoc)
										If lAltera //--Sendo Alteracao separaremos os registros a serem deletados e os que serão incluídos
										
											//--Verifica se não se trata de descarregamento
											//--Se for descarregamento verifica se o mesmo unitizador está descarregado em uma posição e carregado em outra.
											If IsInCallStack('Tmsa215Dsc')
												nPosUnit := Ascan(aUnitGrv,{| e | e[1]+e[2] == cUnitiz+cCodAna })
												If nPosUnit > 0
													If aUnitgrv[nPosUnit,8] <> cStaDsc
														oModel:SetErrorMessage (,,,,,STR0040,STR0041)//--''Descarregamento não pode ser realizado, existe unitizador informado em posições diferentes com status diferente.//--"Descarregue o unitizador em todas posições." 
														lRet := .F.
														Exit
													EndIf 
												EndIf
											EndIf
											If IsInCallStack('Tmsa215Dsc')
												If cStaDsc == '1' 
													Aadd( aUnitGrv, { cUnitiz, cCodAna,cFilDca,IIf(lEstorno,'D','A'),nAcaoUniti,cStatusUni,,cStaDsc,lEstorno })
												EndIf	
											Else	
												Aadd( aUnitGrv, { cUnitiz, cCodAna,cFilDca,IIf(lEstorno,'D','A'),nAcaoUniti,cStatusUni,,cStaDsc,lEstorno })
											EndIf
											If (nRecno <> 0)
												Aadd( aUnitRec, { cUnitiz, cCodAna,nRecno})
											EndIf
										Else //--No caso de Inclusao ou Exclusao grava ou estorno do Carregamento.
											If Ascan(aUnitGrv ,{ | e | e[1]+e[2] == cUnitiz + cCodAna }) > 0
												Loop
											Else
												Aadd(aUnitGrv,{cUnitiz,cCodAna,cFilDca,IIf(lEstorno,'D','A'),nAcaoUniti,cStatusUni,,,lEstorno })	
											EndIf
											
										EndIf
									Else
										Aadd(aUnitGrv,{cUnitiz,cCodAna,cFilDca,IIf(lEstorno,'D','A'),nAcaoUniti,cStatusUni,,,,lEstorno })
									EndIf
								Next nX
								
							EndIf
						Else
							Exit
						EndIf
					Next nZ
					If IsInCallStack('TMSA215') .And. !T215GrvDTA(nOpcX,aUnitGrv,cFilDca,,lEstorno)
						DisarmTransaction()
						lRet := .F.
						oModel:SetErrorMessage (,,,,,STR0011)//--'Nao foi possivel efetuar/excluir o carregamento automatico por documento.'
					EndIf
												 
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
					//³Após separarmos os unitizadores verificaremos se houve apenas mudança no posicionamento                      		³
					//³Existinto não faremos movimentação no Carregamento, pois os documentos do unitizador permanecerão carregados.		³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
					If lAltera .And. !IsInCallStack('Tmsa215Dsc')
						aSort( aUnitGrv,,,{|x,y| x[1]+x[2]+x[4] < y[1]+y[2]+y[4]})
						nCount := 1
						//-- Exclui itens repetidos no array
						While nCount <= Len(aUnitGrv)
							If aUnitGrv[nCount,4] == "A"
								If Ascan(aUnitRec ,{ | e | e[1]+e[2] == aUnitGrv[nCount,1]+aUnitGrv[nCount,2] }) > 0 //-Verifica se existe Recno
								//--Não Permite Inclusao do Unitizador pois ja existe Recno
									Aadd(aUnitAti,{aUnitGrv[nCount,1],aUnitGrv[nCount,2]})
									aDel( aUnitGrv , nCount )
									aSize( aUnitGrv , Len(aUnitGrv) - 1 )
								ElseIf Ascan(aUnitAti ,{ | e | e[1]+e[2] == aUnitGrv[nCount,1]+aUnitGrv[nCount,2] }) > 0 //-Se nao existir Recno Verifica se ja existe no Array AUnitAti
									aDel( aUnitGrv , nCount )
									aSize( aUnitGrv , Len(aUnitGrv) - 1 )
								Else //--Caso nao exista Recno e não esteja no aUnitAti, passara a integrar o aUnitAti para evitar duplicidade
									Aadd(aUnitAti,{aUnitGrv[nCount,1],aUnitGrv[nCount,2]})
									nCount++
								EndIf
							Else
								If Ascan(aUnitAti ,{ | e | e[1]+e[2] == aUnitGrv[nCount,1]+aUnitGrv[nCount,2] }) > 0 //-Se for Deletado Verifica se não tem um unitizador ativo
									aDel( aUnitGrv , nCount )
									aSize( aUnitGrv , Len(aUnitGrv) - 1 )
								ElseIf Ascan(aUnitRec ,{ | e | e[1]+e[2] == aUnitGrv[nCount,1]+aUnitGrv[nCount,2] }) <= 0 //-Verifica se não existe Recno
									aDel( aUnitGrv , nCount )
									aSize( aUnitGrv , Len(aUnitGrv) - 1 )
								Else
									Aadd(aUnitAti,{aUnitGrv[nCount,1],aUnitGrv[nCount,2]})
									nCount++
								EndIf
							EndIf
						EndDo
						aUnitRec := aSize(aUnitRec,0)
						aUnitRec := Nil
						aUnitAti := aSize(aUnitAti,0)
						aUnitAti := Nil
	
						nQtdUniGrv := Len(aUnitGrv)
						//--Efetua Gravação dos Itens                                          
						aUnitErr:= {} //--Array armazenará Unitizadores com alguma Inconsistêcia.
						aSort( aUnitGrv,,,{|x,y| x[4]+x[1]+x[2] < y[4]+y[1]+y[2]})
						For nX:= 1 To nQtdUniGrv
							cUnitiz := aUnitGrv[nX,1]
							cCodAna := aUnitGrv[nX,2]
							lRet := Tmsa215TOK(@cUnitiz, @cCodAna, aUnitGrv[nX,4]=='A',@aUnitErr)
							If !lRet
								Exit
							EndIf
						Next nX
						If lRet
							For nX := 1 To nQtdUniGrv
							//--VALIDA SE O UNITIZADOR FOI INCLUIDO NESTA VERSÃO
								If IsInCallStack('TMSA215') .And. !T215GrvDTA(IIf((aUnitGrv[nX,4]=='A'),MODEL_OPERATION_INSERT,MODEL_OPERATION_DELETE),aUnitGrv[nX,1],aUnitGrv[nX,2],aUnitGrv[nX,3],,IIf(aUnitGrv[nx,4]=='D',.T.,.F.))					
									lRet := .F.
									oModel:SetErrorMessage (,,,,,STR0011)//--'Nao foi possivel efetuar/excluir o carregamento automatico por documento.'
									DisarmTransaction()
									Exit									
								EndIf
							Next nX
						Else
							For nx := 1 To Len(aUnitErr)
								cMsgErro += chr(10)+chr(13)+StrZero(nX,2)+'º ' + AUnitErr[nX,1] + ' - ' + AUnitErr[nx,2] + IIf (nX == Len(AUnitErr),'. ','')
							Next nX
							oModel:SetErrorMessage (,,,,,STR0027 + cMsgErro,STR0028+STR0029)//--''Existem Unitizadores deletados e ativos para o mesmo documento.//-- São Eles: '//--"Deixe Todos Unitizadores do documento com o mesmo status.(Deletados ou Ativos.)"
							lRet := .F.
						EndIf
					EndIf
				Else
					For nX := 1 To Len(AUnitErr)
						cMsgErro += chr(10)+chr(13)+StrZero(nX,2)+'º ' + AUnitErr[nX,1] + ' - ' + AUnitErr[nx,2] + IIf (nX == Len(AUnitErr),'. ',' ; ')
					Next nX
					oModel:SetErrorMessage (,,,,,STR0031+ STR0028  + cMsgErro,STR0032)//--''Existem Unitizadores que não foram carregados. '//--São Eles //--"Efetue o Carregamento do Unitizador!"
					lRet := .F.
				EndIf
			EndIf
		
			If nOpcx == 5
				For nCount := 1 To Len(aUnitiz)
					If !Empty(aUnitDel)
						nPosUnit := Ascan(aUnitDel ,{ | e | e[1]+e[2] == aUnitiz[nCount,2]+aUnitiz[nCount,3] })  //-Se for Deletado Verifica se não tem um unitizador ativo
						If nPosUnit == 0
							Aadd(aUnitDel,{aUnitiz[nCount,2],aUnitiz[nCount,3]})
						EndIf
					Else
						Aadd(aUnitDel,{aUnitiz[nCount,2],aUnitiz[nCount,3]})
					EndIf
				Next
			EndIf
		Else
			If IsInCallStack('Tmsa215Dsc')
				cFilOri:= oMdlDDK:GetValue("DDK_FILORI")
				cViagem:= oMdlDDK:GetValue("DDK_VIAGEM")
				If !Empty(cFilori) .And. !Empty(cViagem) .And. TmsChkViag ( cFilOri, cViagem,.T.,.F.,.F.,.F., .F.,.F.,.T.,.T.,.T., , ,.T.,.T. )
					lRet := .F.
				EndIf
			EndIf
		EndIf
		//CASO NAO TENHA DOCUMENTO ATRELADO A VIAGEM
		//APENAS ATUALIZA O STATUS DO UNITIZADOR		
		If lRet .And. Empty(aUnitGrv)
			bExistDoc := {|| Ascan(aUnitGrv,{| e | e[1]+e[2]==cUnitiz+cCodAna }) > 0 }  //--Evita duplicidade de unitizadores		
			For nZ := 1 To oMdlGrid:Length()
				If lRet
					oMdlGrid:GoLine( nZ )
					If !oModel:GetModel( 'MdGridDDL' ):IsEmpty()
						oModel:GetModel( 'MdGridDDL' ):GoLine( 1 )
						For nx := 1 To oMdlDDL:Length()
							oModel:GetModel( 'MdGridDDL' ):GoLine( nx )
							lEstorno  := oModel:GetModel( 'MdGridDDL' ):IsDeleted()  .Or. nOpcx == MODEL_OPERATION_DELETE
							nAcaoUniti:= IIf(lEstorno,2,4)
							cStatusUni:= IIf(lEstorno,'1','3')
							cUnitiz:= oModel:GetModel( 'MdGridDDL' ):Getvalue("DDL_UNITIZ")
							cCodAna:= oModel:GetModel( 'MdGridDDL' ):Getvalue("DDL_CODANA")
							cFilDca:= oModel:GetModel( 'MdGridDDL' ):Getvalue("DDL_FILDCA")
							nRecno := oModel:GetModel( 'MdGridDDL' ):GetDataId()
							cStaDsc:= oModel:GetModel( 'MdGridDDL' ):GetValue("DDL_DESCAR")
		 					//--Verifica se o Unitizador Informado possui Documentos Vinculados		
		 					//--Se possuir efetua gravação do DTA, caso contrário não faz nada
							If lAltera
								cStatus := IIf(lEstorno,'3','2')  //--Status em que o Unitizador deve estar para incluir/estornar DTA (Estorno==3,Inclusão==2)
							EndIf							
							If !(Eval(bExistDoc))
								Aadd(aUnitGrv,{cUnitiz,cCodAna,cFilDca,IIf(lEstorno,'D','A'),nAcaoUniti,cStatusUni,lEstorno,cStaDsc})								
							Else
								//Se for descarregamento e o unitizador estiver em posições diferentes não poderá ter status diferentes
								If IsInCallStack('Tmsa215Dsc')
									nPosUnit := Ascan(aUnitGrv,{| e | e[1]+e[2] == cUnitiz+cCodAna })
									If aUnitgrv[nPosUnit,8] <> cStaDsc
										oModel:SetErrorMessage (,,,,,STR0044,STR0045)//--"Descarregamento não pode ser realizado, existe unitizador informado em posições diferentes com status diferente." '//--"Descarregue o unitizador em todas posições."
										lRet := .F.
										exit
									EndIf 
								EndIf
							EndIf
						Next nX
					EndIf
				Else
					Exit
				EndIf
			Next nZ
		EndIf								
	
	
		If lRet .And. lViagem .And. AliasIndic('DIZ') .And. FindFunction('TMSA148')//Atualização dos Unitizadores da viagem
			
			oModel148 := FwLoadModel("TMSA148")
			oModel148:SetOperation(nOpcx)
			oModel148:Activate()
		
			If nOpcx == 5 //--Estornar
				DIZ->(dbSetOrder(1))
				For nX:=1 To Len(aUnitDel)
				
					If  DIZ->(dbSeek(FwxFilial("DIZ")+cFilOri+cViagem+aUnitDel[nx][1]+aUnitDel[nX][2]))
					
						oModel := FWLoadModel( 'TMSA148' )
						oModel:SetOperation( MODEL_OPERATION_DELETE )
						oModel:Activate()
					
						lRet := oModel:VldData()
					                            	
						If lRet
							lRet := oModel:CommitData()
						EndIf
					
						oModel:DeActivate()
					EndIf
					nX++
				
				Next
			EndIf
			
		ElseIf lRet .And. !lContUni //--Verifica se unitizadores ja foram atualizados...Caso não, força atualização.
			For nX:= 1 To Len(aUnitGrv)
				DLGA010sta(aUnitGrv[nX,5], aUnitGrv[nX,1],aUnitGrv[nX,2], cLocal, cLocaliz, aUnitGrv[nX,3], cFilOri, cViagem, aUnitGrv[nX,6], aUnitGrv[nX,7])				
			Next
		EndIf
						
		If lRet//Grava o modelo DDK e DDL e atualiza unitizador caso não tenha atualizada.
			FwFormCommit(oModel)
			If __lSX8
				ConfirmSX8()
			EndIf
		EndIf
		
		If !lRet
			DisarmTransaction()
		EndIf		

	End Transaction		

	aUnitiz  := aSize(aUnitiz,0)
	aUnitiz  := Nil
	aUnitErr := aSize(aUnitErr,0)
	aUnitErr := Nil
	aUnitGrv := aSize(aUniTGrv,0)
	aUnitGrv := Nil		
EndIf
 
Return ( lRet )

//======================================================================================
/* Efetua Gravação do DTA (Carregamento)
@author  	Leandro Paulino
@version 	P11 R11.80
@build		700120420A
@since 		18/02/2013
@return 		Logico*/
//======================================================================================
Static Function T215GrvDTA(nOpcX, aUnitiz, cFilDca, oModel, lEstorno)

Local lRet 		:= .T.
Local aDocto 		:= {}
Local nX			:= 0
Local nDocto   	:= 0  
Local lAlianca 	:= TmsAlianca() //-- Verifica se utiliza Alianca
Local lLocaliz	:= GetMv('MV_LOCALIZ') == 'S'
Local nCntFor		:= 0    
Local aVisual  	:= {}
Local aNoFields	:= {}
Local aYesFields	:= {}
Local cFilOri 	:= ""
Local cViagem 	:= ""                                 
Local cStatusDUH	:= ""                                 
Local nOpcAuto  	:= ""
Local cVeiCar 	:= ""
Local cCodVei 	:= ""
Local cCodRb1		:= ""
Local cCodRb2 	:= ""
Local cCodRb3		:= ""
Local lTercRbq    := DDK->(ColumnPos("DDK_CODRB3")) > 0	
Local cVersao		:= ""
Local lDocEmViag	:= .T.

Private aHeader	:= {}
Private cSerTMS 	:= ""
Private cTipTra 	:= ""
Private aCols  	:= {}         

Default nOpcX 	:= 3
Default aUnitiz 	:= {}   
Default oModel	:= FwModelActive()                       
Default cFilDca	:= ""
Default lEstorno	:= .F.

cCodRb1	:= oModel:GetValue('MdFieldDDK','DDK_CODRB1')
cCodRb2	:= oModel:GetValue('MdFieldDDK','DDK_CODRB2')
If lTercRbq
	cCodRb3	:= oModel:GetValue('MdFieldDDK','DDK_CODRB3')
EndIf
If nOpcx==MODEL_OPERATION_INSERT 
	cStatusDUH := '1'
ElseIf nOpcx==MODEL_OPERATION_DELETE .Or. lEstorno
	cStatusDUH := '2'
Else  
	cStatusDUH := '1'
EndIf
If (Left(FunName(),7) == 'TMSA215')
	cFilOri := oModel:GetValue('MdFieldDDK','DDK_FILORI')                                                          
	cViagem := oModel:GetValue('MdFieldDDK','DDK_VIAGEM')       
	cVeiCar := oModel:GetValue('MdFieldDDK','DDK_VEICAR')
	cCodVei := oModel:GetValue('MdFieldDDK','DDK_CODVEI')
	cCodRb1 := oModel:GetValue('MdFieldDDK','DDK_CODRB1')
	cCodRb2 := oModel:GetValue('MdFieldDDK','DDK_CODRB2') 
	If lTercRbq
		cCodRb3 := oModel:GetValue('MdFieldDDK','DDK_CODRB3')
	EndIf           
	cVersao := oModel:GetValue('MdFieldDDK','DDK_VERSAO')
Else
	cFilOri := DDK->DDK_FILORI
	cViagem := DDK->DDK_VIAGEM
	cVeiCar := DDK->DDK_VEICAR
	cCodVei := DDK->DDK_CODVEI
	cCodRb1 := DDK->DDK_CODRB1
	cCodRb2 := DDK->DDK_CODRB2
	If lTercRbq
		cCodRb3 := DDK->DDK_CODRB3
	EndIf
	cVersao := DDK->DDK_VERSAO
EndIf	
//--Pesquisa Todos os documentos do Unitizador
aDocto := T215PsqDoc (aUnitiz, cFilOri, cViagem, cStatusDUH,lDocEmViag,cVersao)	

If Len(aDocto) > 0
	//-- Cria variaveis de memoria para operacoes de carregamento
	RegToMemory('DTA',.T.)
	M->DTA_FILIAL	:= xFilial('DTA')
	M->DTA_FILORI	:= cFilOri 	
	M->DTA_VIAGEM	:= cViagem
	M->DTA_CODVEI	:= cCodVei
	M->DTA_VEICAR	:= cVeiCar
	
	AAdd(aVisual, 'DTA_FILORI')
	AAdd(aVisual, 'DTA_VIAGEM')
	
	AAdd(aNoFields, 'DTA_FILORI')
	AAdd(aNoFields, 'DTA_VIAGEM')
	
	If !lAlianca .And. DTA->(FieldPos("DTA_FILDPC")) > 0
		AAdd(aNoFields, "DTA_FILDPC")
	EndIf
	
	If	!lLocaliz
		AAdd(aNoFields, 'DTA_LOCAL')
		AAdd(aNoFields, 'DTA_LOCALI')
	EndIf                     
	
	//-- Monta o aHeader e aCols
	TMSFillGetDados( 3, 'DTA', 2, xFilial('DTA') + M->DTA_FILORI + M->DTA_VIAGEM, {|| ''}, {|| .T. }, aNoFields, aYesFields )
	If Len(aDocto) <= 0
		oModel:SetErrorMessage (,,,,,STR0046)//--"Carregamento/Descarregameto nao sera realizado, pois nao foi encontrado o enderecamento do Unitizador" 
		lRet := .F.         	
	Else
		DTA->( DbSetOrder(1) )
		For nDocto := 1 To Len(aDocto)					
		   nOpcAuto := nOpcx
			If nDocto > 1
				//-- Cria uma linha no aCols
				AAdd( aCols, Array( Len( aHeader ) + 1 ) )
			EndIf                                          					
		 	nItem := Len( aCols )					
			cSerTms := aDocto[ nDocto, CTSERTMS ]
			cTipTra := aDocto[ nDocto, CTTIPTRA ]
			For nCntFor := 1 To Len( aHeader )
				cCampo := aHeader[nCntFor,2]
				GdFieldPut( cCampo, CriaVar( cCampo ), nItem )
			Next
						
			If nOpcX == MODEL_OPERATION_DELETE .Or. (nOpcX == MODEL_OPERATION_UPDATE .And. lEstorno)
				aCols[nItem][GdFieldPos('DTA_ESTCAR')] := "1" //--Estorno Sim
				nOpcAuto := 4
			EndIf	
			If lLocaliz
				GDFieldPut('DTA_LOCAL' , aDocto[ nDocto, CTLOCAL ]	, nItem )
				GDFieldPut('DTA_LOCALI', aDocto[ nDocto, CTLOCALI ]	, nItem )
			EndIf
			GDFieldPut('DTA_FILDOC', aDocto[ nDocto, CTFILDOC ] 		, nItem )
			GDFieldPut('DTA_DOC'   , aDocto[ nDocto, CTDOCTO  ] 		, nItem )
			GDFieldPut('DTA_SERIE' , aDocto[ nDocto, CTSERIE  ] 		, nItem )     
			GDFieldPut('DTA_SERTMS', aDocto[ nDocto, CTSERTMS ] 		, nItem )     
			GDFieldPut('DTA_TIPTRA', aDocto[ nDocto, CTTIPTRA ] 		, nItem )     
			GDFieldPut('DTA_FILATU', aDocto[ nDocto, CTFILATU ] 		, nItem )     
			GDFieldPut('DTA_UNITIZ', aDocto[ nDocto, CTUNITIZ ] 		, nItem )     
			GDFieldPut('DTA_CODANA', aDocto[ nDocto, CTCODANA ]		, nItem )     			
			GDFieldPut('DTA_TIPCAR', StrZero(2,Len(DTA->DTA_TIPCAR)), nItem )
			GDFieldPut('DTA_QTDVOL', aDocto[ nDocto, CTQTDVOL ]		, nItem )
			GDFieldPut('DTA_PESO'  , aDocto[ nDocto, CTPESOTP ]		, nItem )
			GDFieldPut('DTA_FILDCA', cFilDca							, nItem )
			GDFieldPut('DTA_VEICAR', cVeiCar							, nItem )
			GDFieldPut('DTA_CODVEI', cCodVei							, nItem )
			GDFieldPut('DTA_CODRB1', cCodRb1							, nItem )
			GDFieldPut('DTA_CODRB2', cCodRb2							, nItem )
		If lTercRbq
			GDFieldPut('DTA_CODRB3', cCodRb3						    , nItem )
		EndIf
			If DTA->(FieldPos('DTA_FILDPC')) > 0 .And. lAlianca
				GDFieldPut('DTA_FILDPC', aDocto[ nDocto, CTFILDPC ]	, nItem )
			EndIf					
					
			aCols[ nItem, Len( aHeader ) + 1 ] := .F.   
								  					
		Next
		If	! Empty(aCols)
			lRet := TmsA210Grv( aVisual, nOpcAuto, .T., ,cVersao )
		EndIf	                                            

	EndIf	 
EndIf
Return lRet 

//======================================================================================
/* Pesquisa Todos os Documentos do Unitizador
@author  	Leandro Paulino
@version 	P11 R11.80
@build		700120420A
@since 		18/02/2013
@return 		Logico*/
//======================================================================================
Static Function T215PsqDoc(aUnitiz, cFilOri, cViagem, cStatusDUH, lDocViag, cVersao )

Local cQuery  	 	 := ""
Local aDoctos   	 := {}
Local nX			:= 0

Default aUnitiz 	 := {}   
Default cFilOri 	 := ""
Default cViagem 	 := ""                                                     
Default cStatusDUH := ""
Default lDocViag   := .F. //--Traz Apenas Documentos em Viagem
Default cVersao 	 := ''

CursorWait()
cQuery := "SELECT DT6_FILDOC, DT6_DOC, DT6_SERIE, DTC_QTDVOL, DT6_SERTMS, DT6_TIPTRA, DUD_FILATU, DUD_FILDCA, DUH_LOCAL, DUH_LOCALI, DT6_PESO, DUD_FILDPC, DUH_UNITIZ, DUH_CODANA"
cQuery += "	 	FROM " + RetSqlName("DUH")+ " DUH "
cQuery += " 		INNER JOIN " + RetSqlName("DTC") + " DTC ON"
cQuery += "				DTC_FILORI 	 	= DUH_FILORI "
cQuery += "			AND DTC_NUMNFC  	 	= DUH_NUMNFC "
cQuery += "			AND DTC_SERNFC  	 	= DUH_SERNFC "
cQuery += "			AND DTC.D_E_L_E_T_ 	= ''"
cQuery += " 		INNER JOIN " + RetSqlName("DUD") + " DUD ON"
cQuery += "      			DUD_FILIAL 	 = DTC_FILIAL "
cQuery += "			AND DUD_FILORI 	 = DTC_FILORI "
cQuery += "			AND DUD_DOC    	 = DTC_DOC 	"
If lDocViag
	cQuery += "	   	AND DUD.DUD_FILORI  ='" +cFilOri + "'"
	cQuery += "    	AND DUD.DUD_VIAGEM  ='" +cViagem + "'"
Else                                                                                                
	cQuery += "	   	AND DUD.DUD_FILORI  IN ('" + cFilOri + "', '" + Space(Len(DUD->DUD_FILORI)) + "')"
	cQuery += "    	AND DUD.DUD_VIAGEM  IN ('" + cViagem + "', '" + Space(Len(DUD->DUD_VIAGEM)) + "')"
EndIf	
cQuery += "			AND DUD.D_E_L_E_T_ = ''"
cQuery += "		INNER JOIN " + RetSqlName("DT6") + " DT6 ON"
cQuery += " 	 		DT6_FILIAL 	 	= DTC_FILIAL "
cQuery += " 		AND	DT6_FILDOC 	 	= DTC_FILDOC "
cQuery += "		AND	DT6_DOC  		 	= DTC_DOC    "
cQuery += "		AND	DT6_SERIE  	 	= DTC_SERIE  "
cQuery += "    	AND DT6.D_E_L_E_T_ 	= ' '"
cQuery += "	WHERE DUH.DUH_FILIAL  	= '" + xFilial('DUH')+ "'"
cQuery += "		AND	DUH.DUH_FILORI  	= '" + cFilAnt 	 	+ "'"
For nX:= 1 To Len(aUnitiz)	
	If nX == 1
		cQuery += "   AND	DUH.DUH_UNITIZ  	= '" + aUnitiz[nX,1] 	 	+ "'"
		cQuery += "   AND	DUH.DUH_CODANA  	= '" + aUnitiz[nX,2] 	 	+ "'" 
	Else	
		cQuery += " 	OR ( DUH.DUH_UNITIZ = '" 	+ aUnitiz[nX,1] 	 	+ "'"
		cQuery += "   AND	DUH.DUH_CODANA  	= '" 	+ aUnitiz[nX,2] 	 	+ "')"		
	EndIf
	
Next nX	

cQuery += "   	AND	DUH.DUH_STATUS  	= '" + cStatusDUH 	+ "'"
//Se for estorno verifica, so estorna os documentos que estejam com o mesmo numero da versao
If DUH->(FieldPos('DUH_VERINC')) > 0
	If cStatusDUH == '2'
		cQuery += "	AND	DUH.DUH_VERINC	= '" + cVersao 	+ "'"
	EndIf
EndIf 
cQuery += "   	AND	DUH.D_E_L_E_T_  	= ' '" 
cQuery += " GROUP BY DT6_FILDOC, DT6_DOC, DT6_SERIE, DTC_QTDVOL, DT6_SERTMS, DT6_TIPTRA, DUD_FILATU, DUD_FILDCA, DUH_LOCAL, DUH_LOCALI, DT6_PESO, DUD_FILDPC, DUH_UNITIZ, DUH_CODANA"
cQuery := ChangeQuery(cQuery)
cAliasQry := GetNextAlias()
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
While (cAliasQry)->(!Eof())
	Aadd( aDoctos, { (cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE, (cAliasQry)->DTC_QTDVOL, (cAliasQry)->DT6_SERTMS, (cAliasQry)->DT6_TIPTRA, (cAliasQry)->DUD_FILATU, (cAliasQry)->(DUH_LOCAL), (cAliasQry)->DUH_LOCALI,(cAliasQry)->DT6_PESO,(cAliasQry)->DUD_FILDPC,(cAliasQry)->DUH_UNITIZ,(cAliasQry)->DUH_CODANA })
	(cAliasQry)->(dbSkip())
EndDo
(cAliasQry)->(dbCloseArea())
CursorArrow()

Return aDoctos

//=====================================================================================
/* Validação When dos Campos
@author  	Leandro Paulino
@version 	P11 R11.80
@build		700120420A
@since 		18/02/2013
@return 		Logico*/
//======================================================================================
Function TMSA215Whe()

Local lVerify	  := IsInCallStack('TMSA215')
Local cCampo    := ReadVar()
Local lRet      := .T.    
Local oModel 	  := FwModelActivate()						 
Local nLine     := IIf(lVerify,oModel:GetModel( 'MdGridDDL' ):GetLine(),0)
Local aUnitiz   := {}
Local cUnitiz   := IIf(lVerify,oModel:GetModel( 'MdGridDDL' ):GetValue('DDL_UNITIZ'),'')
Local cCodAna   := IIf(lVerify,oModel:GetModel( 'MdGridDDL' ):GetValue('DDL_CODANA'),'')
Local nOper	  := IIf(lVerify,oModel:GetOperation(),3)
Local cCpoAlt   := "" 
Local lContUni  := (SuperGetMv('MV_TMSCGRF', ,'1') == '1') //Verifica se a rotina utilizara o controle de unitizadores atrelados aos documentos do Cliente (DUH). 

If IsInCallStack('Tmsa215Dsc')
	cCpoAlt := "M->DDK_FILDSC|M->DDK_DATDSC|M->DDK_HORDSC|M->DDK_DTFDSC|M->DDK_HRFDSC|M->DDK_RESDSC|M->DDL_FILDSC|M->DDL_DATDSC|M->DDL_HORDSC|M->DDL_RESDSC|"
EndIf

If lVerify
	If cCampo $ 'M->DDL_UNITIZ'		                                                                                                
		//--Verifica se o campo está vazio;Se Operation for Inclusão; ou se Não Existe Recno para aquela Linhas
		lRet := (Empty(&cCampo) .Or. oModel:GetOperation() == MODEL_OPERATION_INSERT .Or. oMOdel:GetModel( 'MdGridDDL' ):GetDataId() == 0 )
	ElseIf cCampo $ 'M->DDL_CODANA'
		//--Verifica se o campo está vazio;Se Operation for Inclusão; ou se Não Existe Recno para aquela Linhas
		lRet := (Empty(&cCampo) .Or. oModel:GetOperation() == MODEL_OPERATION_INSERT .Or. oMOdel:GetModel( 'MdGridDDL' ):GetDataId() == 0 ) .And. !Empty(oMOdel:GetModel( 'MdGridDDL' ):GetValue('DDL_UNITIZ')) 
	ElseIf cCampo $ 'M->DDK_FILORI'	
		lRet := oModel:GetOperation() == MODEL_OPERATION_INSERT .And. M->DDK_VERSAO == "01"
	ElseIf cCampo $ 'M->DDK_VIAGEM'	
		lRet := oModel:GetOperation() == MODEL_OPERATION_INSERT  .And. M->DDK_VERSAO == "01"
	ElseIf cCampo $ 'M->DDL_OCUPAC' .And. lContUni
		If Empty(M->DDK_FILORI) .OR. Empty(M->DDK_VIAGEM)
			lRet := .F.
		Else
			TA215Unit(@aUnitiz,.F., ,.T.,M->DDK_FILORI,M->DDK_VIAGEM )//--Pesquisa se Unitizador Informado está disponível na viagem	
			lRet := Ascan(aUnitiz,{| e | e[2]+e[3]==cUnitiz+cCodAna }) > 0
		EndIf		
	ElseIf cCampo $ 'M->DDK_FILCAR' .Or. cCampo $ 'M->DDK_CARREG' .Or. cCampo $ 'M->DDK_VERSAO'
		lRet := .F.
	ElseIf (cCampo $ 'M->DDK_DATCAR' .Or. cCampo $ 'M->DDK_HORCAR' .Or. cCampo $ 'M->DDK_HRFCAR' .Or. cCampo $  'M->DDK_RESCAR') 
		lRet := !IsInCallStack('Tmsa215Dsc')
	ElseIf cCampo $ 'M->DDK_VEICAR'
		lRet := !Empty(M->DDK_FILORI) .And. !Empty(M->DDK_VIAGEM) .And. !Empty(M->DDK_CODRB2) .And. oModel:GetOperation() == MODEL_OPERATION_INSERT  
	EndIf	
	If  !Empty(cCpoAlt)
		lRet := cCampo $ (cCpoAlt)	
	EndIf
ElseIf cCampo $ 'M->DDK_CODVEI'
	lRet := .F.		 	
EndIf
	
Return lRet

//=====================================================================================
/* Validação de todos Documentos Carregados
@author  	Leandro Paulino
@version 	P11 R11.80
@build		700120420A
@since 		04/06/2013
@return 		Logico*/
//======================================================================================
Static Function TmsA215TOK(cUnitiz, cCodAna, lInclui, aUnitiz)

Local oModel		:= FwModelActive()
Local oMdlDDL		:= oModel:GetModel('MdGridDDL')
Local oMdlGrid	:= oModel:GetModel('MdGridFAKE')
Local nX				:= 0
Local lRet			:= .T.
Local nTamGrid		:= 0

Default cUnitiz := ""
Default cCodAna := ""                            
Default aUnitiz := {}
Default lInclui := .T.

nTamGrid := oMdlGrid:Length()
If oModel:GetOperation() == MODEL_OPERATION_INSERT 
	//Se for Inclusão - Verifica
	For nX:= 1 To nTamGrid        		
		If IIf(lInclui,oMdlDDL:IsDeleted(),!oMdlDDL:IsDeleted())
			Loop
		EndIf		 
	  oMdlGrid:GoLine( nX )
	  If oMdlGrid:SeekLine( { {'DTA_POS', StrZero(nX,3) } } )	  
		  cUnitiz := oMdlDDL:GetValue('DDL_UNITIZ')
		  cCodAna := oMdlDDL:GetValue('DDL_CODANA')           
	  Endif	  
	  If !T215UpdGrd(cUnitiz,cCodAna,.T.,@aUnitiz)
			lRet := .F.
			Exit
		EndIf	
	Next nX                                      
ElseIf oModel:GetOperation() == MODEL_OPERATION_UPDATE	
	If !T215UpdGrd(cUnitiz,cCodAna,lInclui,@aUnitiz)
		lRet := .F.
	EndIf
EndIf		

Return lRet
//=====================================================================================
/* Verifica se possui outros unitizadores a serem deletados
@author  	Leandro Paulino
@version 	P11 R11.80
@build		700120420A
@since 		06/06/2013
@return 		Logico*/
//======================================================================================
Static Function T215UpdGrd(cUnitiz, cCodAna, lInclui, aUnitiz)

Local oModel		:= FwModelActive()
Local oMdlDDL		:= oModel:GetModel('MdGridDDL')
Local oMdlGrid	:= oModel:GetModel('MdGridFAKE')
Local nY			:= 0
Local nZ			:= 0
Local nTamGrid	:= oMdlGrid:Length()
Local aDoctos  	:= {}           
Local nTamDoctos 	:= 0
Local lAchou  	:= .F.
Local lRet  	  	:= .T.        
Local lExistUni	:= .T.                               
Local cFilOri	:= IIf(IsInCallStack('Tmsa240Grv'),M->DTQ_FILORI,M->DDK_FILORI)
Local cViagem	:= IIf(IsInCallStack('Tmsa240Grv'),M->DTQ_VIAGEM,M->DDK_VIAGEM)

Default aUnitiz 	:= {}
Default cUnitiz 	:= ""
Default cCodAna 	:= "" 

If !Empty(cUnitiz) .And. !Empty(cCodAna)                                                  
	If !lInclui .Or. Empty(aUnitiz)                                          
		Aadd(aUnitiz,{cUnitiz,cCodAna})
	EndIf	
	
	aDoctos 		:= 	T215PsqDoc(aUnitiz, cFilOri , cViagem, IIf(lInclui,'1','2'),.T. ) //--Traz todos os documentos contidos para o Unitizador na viagem.
	aUnitiz := {}
	nTamDoctos  := Len (aDoctos)			

	For nY:= 1 To nTamDoctos
		If IIF(lInclui,!lAchou,.T.)
			cFilDoc := aDoctos[nY,1]
			cDoc    := aDoctos[nY,2]
			cSerie  := aDoctos[nY,3]
		
			//-- Posiciona no documento
			DT6->(dbSetOrder(1))
			DT6->(MsSeek(xFilial("DT6")+cFilDoc+cDoc+cSerie))				    
	                   
		   //-- Se for documento de Devolucao, posiciona na NotaR Fiscal de Origem
			If DT6->DT6_DOCTMS == StrZero(6,Len(DT6->DT6_DOCTMS)) .And. !Empty(DT6->DT6_DOCDCO)
				cSeekDTC := DT6->(DT6_FILDCO + DT6_DOCDCO + DT6_SERDCO)
			Else
			   cSeekDTC := cFilDoc+cDoc+cSerie                                     	
		   EndIf
		
			DUH->(dbSetOrder(1))
			DTC->(dbSetOrder(3))
			DTC->(MsSeek(xFilial("DTC")+cSeekDTC))
			Do While DTC->( !Eof() ) .And. DTC->DTC_FILIAL+DTC->DTC_FILDOC+DTC->DTC_DOC+DTC->DTC_SERIE == xFilial("DTC")+cSeekDTC
				If DTC->DTC_SERIE == 'PED' .Or. Empty(DTC->DTC_DOC)
					DTC->(dbSkip())
					Loop
				EndIf

				DUH->(MsSeek( cSeekDUH := xFilial("DUH")+cFilAnt+DTC->DTC_NUMNFC+DTC->DTC_SERNFC+DTC->DTC_CLIREM+DTC->DTC_LOJREM ) )
				Do While DUH->( !Eof() .And. DUH_FILIAL+DUH_FILORI+DUH_NUMNFC+DUH_SERNFC+DUH_CLIREM+DUH_LOJREM == cSeekDUH ) 
 					For nZ:=1  To nTamGrid
						If oMdlGrid:SeekLine( { {'DTA_POS', StrZero(nZ,3) } } )					
							lAchou := oMdlDDL:SeekLine( { {'DDL_UNITIZ', DUH->DUH_UNITIZ },{'DDL_CODANA',DUH->DUH_CODANA} } ) .And. !oMdlDDL:IsDeleted()
							If lAchou
								If !lInclui
									lExistUni := .F.
									Exit
								Else
									lExistUni := .T. 
									If lRet
										aUnitiz := {}
									EndIf	
									Exit	
								EndIf	
							ElseIf lInclui
								lExistUni := .F.
							EndIf										
						EndIf
					Next nZ        					
					//--Se nao achou o Unitizador do DTC posicionado deve retornar lRet := .F. porem continuar a pesquisa para saber se existem outros nao informados
					If !lExistUni  			
						If Ascan(aUnitiz,{| e | e[1]+e[2]==DUH->DUH_UNITIZ+DUH->DUH_CODANA }) <= 0
							Aadd(aUnitiz,{DUH->DUH_UNITIZ,DUH->DUH_CODANA})
						EndIf
						lRet := .F.
					EndIf
					DUH->(dbSkip())					
				EndDo				
				DTC->(dbSkip())
			EndDo
		EndIf
	Next nY
EndIf	            
                        
Return ( lRet )

//=====================================================================================
/* Retorna o número da versão do carregamento gráfico
@author  	Leandro Paulino
@version 	P11 R11.80
@build		700120420A
@since 	11/06/2014
@return	Logico*/
//======================================================================================
Function T215Versao(nAcao)

Local cRet		:= "01"
Local cNumCrg := DDK->(DDK_FILCAR+DDK_CARREG)
Local aAreaDDK := DDK->(GetArea())
Local cCodVei	:= ""
Local oView   := FwViewActive() //--Busca View Ativa para obter qual foi a opção selecionada (Operation), através da posição do aRotina
Local l215Ult	:=  IsInCallStack ('Tmsa215Ult')

Default nAcao := 1

If IsInCallStack ('Tmsa215') .Or. l215Ult 
	If nAcao == 1 //Retorna o número do carregamento
		If oView:GetBrowseOpc() == 8 .Or. l215Ult	//--Verifica se a opção selecionada foi Ultimo Carreg.(O GetbrowseOc(), retorna a posição do aRotina).
			cRet:= DDK->DDK_CARREG
		Else
			cRet := GetSx8Num("DDK","DDK_CARREG")			
		EndIf			
	ElseIf nAcao == 2 //Retorna o número da versão do carregamento
		If oView:GetBrowseOpc() == 8 .Or. l215Ult//--Verifica se a opção selecionada foi Ultimo Carreg.(O GetbrowseOc(), retorna a posição do aRotina). 
			DDK->(dbSetOrder(2))
			While DDK->(!Eof()) .And. DDK->(dbSeek(xFilial('DDK')+cNumCrg+cRet))		
				cRet  := Val(RetAsc(cRet,2,.F.)) + 1
				cRet  := RetAsc(Str(cRet),2,.T.)
				DDK->(dbSkip())
			EndDo
		EndIf		
	ElseIf nAcao == 3 //Retorna o código do veículo
		If oView:GetBrowseOpc() == 8 .Or. l215Ult//--Verifica se a opção selecionada foi VERSIONAMENTO.(O GetbrowseOc(), retorna a posição do aRotina).
			DDK->(dbSetOrder(2))
			While DDK->(!Eof()) .And. DDK->(dbSeek(xFilial('DDK')+cNumCrg+cRet))						
				cRet  	:= Val(RetAsc(cRet,2,.F.)) + 1
				cRet  	:= RetAsc(Str(cRet),2,.T.)
				cCodVei:= DDK->DDK_CODVEI
				DDK->(dbSkip())
			EndDo
			cRet := cCodVei
		Else
			cRet := Space(Len(DDK->DDK_CODVEI))
		EndIf
		
	ElseIf nAcao == 4 .Or. nAcao == 5
		If oView:GetBrowseOpc() == 8 .Or. l215Ult//--Verifica se a opção selecionada foi VERSIONAMENTO.(O GetbrowseOc(), retorna a posição do aRotina). 
			cRet := Iif(nAcao==4,DDK->DDK_FILORI,DDK->DDK_VIAGEM)
		Else
			cRet := Space(Len(Iif(nAcao==4,DDK->DDK_FILORI,DDK->DDK_VIAGEM)))			
		EndIf		
	EndIf	
ElseIf nAcao == 1
	cRet := Space(Len(DDK->DDK_CARREG))
ElseIf nAcao == 2	
	cRet := Space(Len(DDK->DDK_VERSAO))
ElseIf nAcao == 3	
	//Chama função pra saber qual veículo será utilizado no vínculo
	//Se só existir um veículo (Truck) este será utilizado
	//Se existir O conjunto cavalo + carreta a carreta será utilizada para o vínculo
	//Se exitir o conjunto cavalor + carreta1+ carreta 2 o usuário deverá informar uma das duas carretas para vínculo...
	cRet := T240VeiVin()
EndIf
RestArea( aAreaDDK )
	
Return cRet


/*/-----------------------------------------------------------
{Protheus.doc} T215AtuDDK()
Carregamento Grafico

Uso: TMSA240

@sample
//T215AtuDDK()

@author Leandro Paulino
@since 23/04/2015
@version 1.0
-----------------------------------------------------------/*/
Function T215AtuDDK(nAcao) 

Local oModelDDK := FwLoadModel( 'TMSA215')
Local lRet := .T.

Default nAcao := 1 //nAcao == 1 (Inclui Viagem ao carregamento grafico); nAcao = 2 (Limpa a viagem do carregamento grafico)

If Valtype(oModelDDK) <> NIL
	//ATUALIZA OS DADOS DOS CARREGAMENTOS GRAFICOS VINCULADOS A VIAGEM	
	oModelDDK:SetOperation( MODEL_OPERATION_UPDATE )
	oModelDDK:Activate()
	If nAcao == 2
		oModelDDK:LoadValue( "MdFieldDDK","DDK_FILORI", Space(Len(M->DTR_FILORI)))
		oModelDDK:LoadValue( "MdFieldDDK","DDK_VIAGEM", Space(Len(M->DTR_VIAGEM)))
	ElseIf nacao == 1
		oModelDDK:LoadValue( "MdFieldDDK","DDK_FILORI", M->DTR_FILORI)
		oModelDDK:LoadValue( "MdFieldDDK","DDK_VIAGEM", M->DTR_VIAGEM)
	EndIf	
	
	If oModelDDK:VldData()
		oModelDDK:CommitData()	
	Else
		cMsg := STR0051+CRLF+CRLF+oModelDDK:GetErrorMessage()[6]//"Inconsistência no Carregamento Grafico : "##//"Erro"					
		TMSLogMsg("Error",cMsg)
		DisarmTransaction()
		lRet := .F.
	EndIf	
	oModelDDK:Deactivate()
EndIf

Return lRet
/*/-----------------------------------------------------------
{Protheus.doc} TMSA215Car()
Carregamento Grafico

Uso: TMSA215

@sample
//TMSA215Car()

@author Leandro Paulino.
@since 22/10/2014
@version 1.0
-----------------------------------------------------------/*/
Function TMSA215Car() 
		
// Executa a View para inclusão do carregamento grafico.	 
FWExecView(STR0015,'TMSA215',MODEL_OPERATION_INSERT,, { || .T. },{ || .T. },,,{ || .T. })  // "Carregar" 

Return NIL

/*/-----------------------------------------------------------
{Protheus.doc} TMSA215Alt()
Alteração Carregamento Grafico

Uso: TMSA215

@sample
//TMSA215Alt()

@author Leandro Paulino.
@since 22/10/2014
@version 1.0
-----------------------------------------------------------/*/
Function TMSA215Alt() 
		
Local lRet := .T.		
		
// Verifica se o carregamento gráfico pode ser alterado.
If 	!Empty(DDK->DDK_FILORI) .And. !Empty(DDK->DDK_VIAGEM) 
	DTQ->(dbSetOrder(2))
	DTQ->(dbSeek(FwxFilial('DTQ')+DDK->(DDK_FILORI+DDK_VIAGEM)))		 
	If DDK->DDK_VERSAO == '01'
		If DTQ->DTQ_STATUS <> '1'				
			Help(' ', 1, 'TMSXFUNA03') //-- Viagem nao esta em Aberto
			lRet := .F.			
		EndIf
	ElseIf DTQ->DTQ_STATUS == '4' 
		If DTQ->DTQ_FILATU <> DDK->DDK_FILCAR
			Help(' ', 1, 'TMSXFUNA16') //-- Carregamento não disponível para esta filial
			lRet := .F.
		EndIf
	Else		
		Help(' ', 1, 'TMSXFUNA16') //-- Carregamento não disponível para esta filial
		lRet := .F.    	
	EndIf

EndIf	  	

If lRet 	
	FWExecView(STR0016,'TMSA215',MODEL_OPERATION_UPDATE,, { || .T. },{ || .T. },,,{ || .T. })  // "Alterar"
EndIf 

Return NIL

/*/-----------------------------------------------------------
{Protheus.doc} TMSA215Dsc()
Alteração Carregamento Grafico

Uso: TMSA215

@sample
//TMSA215Dsc()

@author Leandro Paulino.
@since 22/10/2014
@version 1.0
-----------------------------------------------------------/*/
Function TMSA215Dsc() 

Local lRet := .T.		

// Executa a View para descarregameto
If 	!Empty(DDK->DDK_FILORI) .And. !Empty(DDK->DDK_VIAGEM) 
	DTQ->(dbSetOrder(2))
	If DTQ->(dbSeek(FwxFilial('DTQ')+DDK->(DDK_FILORI+DDK_VIAGEM)))		 
		If DTQ->DTQ_STATUS <> '4' .And. DTQ->DTQ_FILATU ==	cFilAnt			
			Help(' ', 1, 'TMSXFUNA16') //-- Viagem nao esta Disponivel para esta Filial	
			lRet := .F.			
		EndIf
	EndIf
EndIf
If lRet 
	FWExecView(STR0035,'TMSA215',MODEL_OPERATION_UPDATE,, { || .T. },{ || .T. },,,{ || .T. })  // "Descarregar" 
EndIf

Return NIL

//=====================================================================================
/* Ultimo Carregamento Grafico
@author  	Leandro Paulino
@version 	P11 R11.80
@build		700120420A
@since 	18/06/2015
@return 	Logico*/
//======================================================================================
Function TMSA215Ult() 

Local cQuery 		:= ''
Local cAliasQry 	:= ''
Local aCarGrf		:= {}  
Local cFilCar		:= ''
Local cCarreg		:= ''
Local cVersao		:= ''
Local aSaveLine:= FWSaveRows()
Local aAreaDDK	:= DDK->(GetArea()) 

	CursorWait()
	
	cQuery := "SELECT DDK_FILCAR, DDK_CARREG, DDK_VERSAO, DDK_VERSAO, DDK_CODVEI, DDK_DATCAR "
	cQuery += "	 FROM " + RetSqlName("DDK")+ " DDK "
	cQuery += "		WHERE DDK.DDK_FILIAL  	= '" + xFilial('DDK')+ "'"
	cQuery += "		AND DDK.DDK_FILORI    	= '" + M->DTQ_FILORI + "'"
	cQuery += "   	AND	DDK.DDK_VIAGEM 		= '" + M->DTQ_VIAGEM + "'"       
	cQuery += "   	AND DDK.D_E_L_E_T_  	= ' '"	
	cQuery := ChangeQuery(cQuery)
	cAliasQry := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
	While (cAliasQry)->(!EOF())                             	        
		Aadd( aCarGrf, { .F., (cAliasQry)->DDK_FILCAR, (cAliasQry)->DDK_CARREG,(cAliasQry)->DDK_VERSAO, (cAliasQry)->DDK_CODVEI, (cAliasQry)->DDK_DATCAR })
		(cAliasQry)->(dbSkip())
	EndDo
	(cAliasQry)->(dbCloseArea())
	CursorArrow()		


	If Len(aCarGrf) > 0
		lRet := TMSABrowse(aCarGrf,STR0047,,,,.T.,{ RetTitle("DDK_FILCAR"), RetTitle("DDK_CARREG"),RetTitle("DDK_VERSAO"),RetTitle("DDK_CODVEI"),RetTitle("DDK_DATCAR")   }) //--""Carregamentos Graficos da Viagem"
		If lRet
			cFilCar := aCarGrf[Ascan(aCarGrf,{ | e | e[1] == .T. })][2]
			cCarreg := aCarGrf[Ascan(aCarGrf,{ | e | e[1] == .T. })][3]
			cVersao := aCarGrf[Ascan(aCarGrf,{ | e | e[1] == .T. })][4]
			DDK->(dbSetOrder(2))
			If DDK->(dbSeek(xFilial('DDK')+cFilCar+cCarreg+cVersao))
				FWExecView(STR0048,'TMSA215',9,, { || .T. },{ || .T. },,,{ || .T. })  // "Ultimos Carreg.Grf".
			EndIf		
		ElseIf Len(aCarGrf) <= 0
		  	Help('',1,'REGNOIS')
			lRet := .F.
		EndIf
	EndIf	
	FWRestRows( aSaveLine )

	RestArea(aAreaDDK)

Return NIL


/*/-----------------------------------------------------------
{Protheus.doc} TMSA215Vei()
Veiculo do carregamento grafico

Uso: TMSA215

@sample
//TMSA215Vei()

@author Leandro Paulino.
@since 28/05/2015
@version 1.0
-----------------------------------------------------------/*/
Function Tmsa215Vei(cVeiCar)
Local lTercRbq    := DDK->(ColumnPos("DDK_CODRB3")) > 0
Default cVeiCar := ''

If cVeiCar == '0'
	cCodVei := DDK->DDK_CODVEI
ElseIf cVeiCar == '1'		
	cCodVei	:= DDK->DDK_CODRB1
ElseIf cVeiCar == '2'	
	cCodVei := DDK->DDK_CODRB2
ElseIf cVeiCar == '3'.And. lTercRbq
	cCodVei := DDK->DDK_CODRB3
EndIf

Return cCodVei 


/*/-----------------------------------------------------------
{Protheus.doc} TMSA215Set()
Chama a função T215SetPan, com o conteudo do panel

Uso: TMSA215

@sample
//TMSA215Set()

@author Leandro Paulino.
@since 28/05/2015
@version 1.0
-----------------------------------------------------------/*/
Function Tmsa215Set(nSet)

Default nSet := __oDlg:ShapeAtu 

T215SetPan(nSet)
	
Return 

/*/-----------------------------------------------------------
{Protheus.doc} TMSA215Imp()
Grava arquivo .png para impressão do carregamento gráfico

Uso: TMSA215

@sample
//TMSA215Imp()

@author Leandro Paulino.
@since 28/05/2015
@version 1.0
-----------------------------------------------------------/*/
Function Tmsa215Imp(cCaminho,cFilCar,cCarreg,cVersao)

Local oPanel 		:= ''
Local oView		:= Nil
Local oBmp			:= Nil

Default cCaminho	:= GetTempPath()
Default cFilcar	:= ''
Default cCarreg	:= ''
Default cVersao  	:= ''
 

__cImgEstr :=cCaminho +"RTMSR30_"+ cFilCar+cCarreg+cVersao

DDK->(dbSetOrder(2))
If DDK->(dbSeek(FwxFilial('DDK')+cFilcar+cCarreg+cVersao))
	
	oPanel:= TPaintPanel():new(-1000,-1000,618,450)
	oView := FwLoadView('Tmsa215')
	
	oView:SetOwner(oPanel)
	oView:SetUseCursor(.F.)
	oView:Activate()
	
	oview:Deactivate()
	oPanel:Destroy()
	oView:Destroy()
EndIf

While !File( __cImgEstr+".png" )
	Sleep( 1000 )
End While

//Exporta imagem para BMP para funcionar com o TMSPrinter
oBmp := TBitmap():New(0,0,0,0,,,.T.,,,,,.F.,,,,,.T.)
oBmp:Hide()
If !oBmp:Load(,__cImgEstr+".png")
	Return .F.
EndIf

oBmp:lStretch		:= .T.
oBmp:lTransparent	:= .T.
oBmp:nHeight 		:= __nComObj 
oBmp:nWidth  		:= __nLarObj  
oBmp:nClrPane 	:= CLR_WHITE
oBmp:SaveAsBmp(__cImgEstr+".bmp")
oBmp:Free()

Return
