#INCLUDE "GFEA083.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA084
Geração Cálculos Adicionais
Uso Geral.

@author Jorge Matos Valcanaia
@since 28/04/10
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFEA083()

	Alert("Funcionalidade descontinuada, favor usar o registro de ocorrências.")
	Return

Private oBrowse
Private lCarregaVls := .T.
Private oModelGWI   := 1
Private cTpCalc  := ""
private cNrCalcNovo
PRIVATE nMaxReent := 0
Private _cFiltroAnt := ""
Public _nNrCalc //Variavel publica para guardar o número do cálculo
Public aDocCalc  := {}

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("GWF")						        	// Alias da tabela utilizada
oBrowse:SetMenuDef("GFEA083")				         	// Nome do fonte onde esta a função MenuDef
oBrowse:SetDescription(STR0001)           	// Descrição do browse              //"Geração Cálculos Adicionais"

If !GFEA083PAR()
	Return Nil
EndIf

oBrowse:Activate()

Return(Nil)

//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}         
//-------------------------------------------------------
// Adiciona botões do browse
//-------------------------------------------------------
ADD OPTION aRotina TITLE STR0002  ACTION "GFEA083RE()"     OPERATION 0  ACCESS 0 //"Reentrega"
ADD OPTION aRotina TITLE STR0003  ACTION "GFEA083DEV()"    OPERATION 0  ACCESS 0 //"Devolução"
ADD OPTION aRotina TITLE STR0004  ACTION "GFEA083SER()"    OPERATION 0  ACCESS 0 //"Serviço"
ADD OPTION aRotina TITLE STR0005  ACTION "GFEA083PAR()"    OPERATION 3  ACCESS 0 //"Parâmetros"
ADD OPTION aRotina TITLE STR0006  ACTION "VIEWDEF.GFEA083" OPERATION 9  ACCESS 0 //"Copiar"

Return aRotina

//-------------------------------------------------------
//Função ModelDef
//-------------------------------------------------------

Static Function ModelDef()

Local oModel 
Local oStructGWF := FWFormStruct(1,"GWF")
Local oStructGWI := FWFormStruct(1,"GWI")
Local aGatilho := {}

//Modificado o valor incial dos campos de descrição, pois, a busca é específica para este fonte que traz sempre tipo de operação 9(copiar).
oStructGWF:SetProperty("GWF_NMREM" , MODEL_FIELD_INIT, {|a,b,c| FWInitCpo(a,b,c),lRetorno:= Posicione("GU3",1,xFilial("GU3")+GWF->GWF_EMIREM,"GU3_NMEMIT") ,FWCloseCpo(a,b,c,.t.),lRetorno })
oStructGWF:SetProperty("GWF_NMDEST", MODEL_FIELD_INIT, {|a,b,c| FWInitCpo(a,b,c),lRetorno:= Posicione("GU3",1,xFilial("GU3")+GWF->GWF_EMIDES,"GU3_NMEMIT") ,FWCloseCpo(a,b,c,.t.),lRetorno })
oStructGWF:SetProperty("GWF_NMRED" , MODEL_FIELD_INIT, {|a,b,c| FWInitCpo(a,b,c),lRetorno:= Posicione("GU3",1,xFilial("GU3")+GWF->GWF_EMIRED,"GU3_NMEMIT") ,FWCloseCpo(a,b,c,.t.),lRetorno })
oStructGWF:SetProperty("GWF_NMPAG" , MODEL_FIELD_INIT, {|a,b,c| FWInitCpo(a,b,c),lRetorno:= Posicione("GU3",1,xFilial("GU3")+GWF->GWF_EMIPAG,"GU3_NMEMIT") ,FWCloseCpo(a,b,c,.t.),lRetorno })
oStructGWF:SetProperty("GWF_NMTRP" , MODEL_FIELD_INIT, {|a,b,c| FWInitCpo(a,b,c),lRetorno:= Posicione("GU3",1,xFilial("GU3")+GWF->GWF_TRANSP,"GU3_NMEMIT") ,FWCloseCpo(a,b,c,.t.),lRetorno })
oStructGWF:SetProperty("GWF_NMCIOR", MODEL_FIELD_INIT, {|a,b,c| FWInitCpo(a,b,c),lRetorno:= Posicione("GU7",1,xFilial("GU7")+GWF->GWF_CIDORI,"GU7_NMCID")  ,FWCloseCpo(a,b,c,.t.),lRetorno })
oStructGWF:SetProperty("GWF_NMCIDE", MODEL_FIELD_INIT, {|a,b,c| FWInitCpo(a,b,c),lRetorno:= Posicione("GU7",1,xFilial("GU7")+GWF->GWF_CIDDES,"GU7_NMCID")  ,FWCloseCpo(a,b,c,.t.),lRetorno })

// cID     Identificador do modelo 
// bPre    Code-Block de pre-edição do formulário de edição. Indica se a edição esta liberada
// bPost   Code-Block de validação do formulário de edição
// bCommit Code-Block de persistência do formulário de edição
// bCancel Code-Block de cancelamento do formulário de edição
oModel := MPFormModel():New("GFEA083", /*bPre*/,{ |oModel| GFE083POS( oModel ) }, { |oModel| GFE083COM( oModel ) }, /*bCancel*/)
// cId          Identificador do modelo
// cOwner       Identificador superior do modelo
// oModelStruct Objeto com  a estrutura de dados
// bPre         Code-Block de pré-edição do formulário de edição. Indica se a edição esta liberada
// bPost        Code-Block de validação do formulário de edição
// bLoad        Code-Block de carga dos dados do formulário de edição
oModel:AddFields("GFEA083_GWF", Nil, oStructGWF,/*bPre*/,/*bPost*/,/*bLoad*/)

oModel:AddGrid("GFEA083_GWI","GFEA083_GWF",oStructGWI,/*bLinePre*/,/*{ | oModel | GFEA84GWIP( oModel ) }*/,/*bPre*/,/*bPost*/, {|oGrid| GFEA83L( oGrid ) })
oModel:SetRelation("GFEA083_GWI",{{"GWI_FILIAL","xFilial('GWI')"},{"GWI_NRCALC","GWF_NRCALC"}},"GWI_FILIAL+GWI_NRCALC")  

oModel:GetModel("GFEA083_GWF"):SetOnlyQuery(.T.)

if cTpCalc == "4"
	if SuperGetMV('MV_CALREN',,'N') $ "2N"
		oModel:GetModel("GFEA083_GWI"):SetOnlyQuery(.T.)
	endif
elseif cTpCalc == "5"
	if SuperGetMV('MV_CALDEV',,'N') $ "2N"
		oModel:GetModel("GFEA083_GWI"):SetOnlyQuery(.T.)                                                                                                              
	endif
endif
aGatilho := FwStruTrigger('GWI_VLFRET', 'GWI_QTCALC','0')
oStructGWI:AddTrigger(aGatilho[1],aGatilho[2],aGatilho[3],aGatilho[4])    

Return oModel 


//-------------------------------------------------------
//Função viewDef
//-------------------------------------------------------

Static Function ViewDef()

Local oModel := FWLoadModel("GFEA083")
Local oView                              
Local oStructGWF := FWFormStruct(2,"GWF")
Local oStructGWI := FWFormStruct(2,"GWI") 

oStructGWF:RemoveField( "GWF_TPTRIB" )
oStructGWF:RemoveField( "GWF_BASISS" ) 
oStructGWF:RemoveField( "GWF_PCISS" ) 
oStructGWF:RemoveField( "GWF_VLISS" )
oStructGWF:RemoveField( "GWF_BASICM" )
oStructGWF:RemoveField( "GWF_PCICMS" ) 
oStructGWF:RemoveField( "GWF_VLICMS" ) 
oStructGWF:RemoveField( "GWF_PCREIC" ) 
oStructGWF:RemoveField( "GWF_ICMRET" )
oStructGWF:RemoveField( "GWF_BAPICO" ) 
oStructGWF:RemoveField( "GWF_VLPIS" ) 
oStructGWF:RemoveField( "GWF_VLCOFI" ) 
oStructGWF:RemoveField( "GWF_IMPOST" ) 

if cTpCalc == "4"
	if SuperGetMV('MV_CALREN',,'N') $ "2N"
		oStructGWI:SetProperty("GWI_VLFRET", MVC_VIEW_CANCHANGE ,.F.)
	endif
elseif cTpCalc == "5"
	if SuperGetMV('MV_CALDEV',,'N') $ "2N"
		oStructGWI:SetProperty("GWI_VLFRET", MVC_VIEW_CANCHANGE ,.F.)
	endif
endif

oStructGWI:SetProperty("GWI_QTCALC", MVC_VIEW_CANCHANGE ,.F.)

oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField( "GFEA083_GWF" ,oStructGWF) 

oView:AddGrid( "GFEA083_GWI" , oStructGWI)       

oView:CreateHorizontalBox( "MASTER" ,70 )
oView:CreateHorizontalBox( "DETAIL" ,30 )

oView:CreateFolder("IDFOLDER","DETAIL")
oView:AddSheet("IDFOLDER","IDSHEET01",STR0007) //"Componentes de Frete"
                                                                                                
oView:CreateHorizontalBox( "DETAIL_GWI"  , 100,,,"IDFOLDER","IDSHEET01" )

oView:SetOwnerView( "GFEA083_GWF" , "MASTER" )
oView:SetOwnerView( "GFEA083_GWI" , "DETAIL_GWI" )

oView:AddUserButton( STR0008, 'GCTIMG32', {|oX|GFEA083DOC(oX)}  ) //'Negociação'     //"Doc. Carga."

Return oView 


Function GFEA083SER()

local lRet := .T.
Local lServ := .F.
local lMostraSer := .F.
local nQuant := 0
Local nServ  := 0      
Local oDlg
Local oGet

nServ := GFEVlServ(GWF->GWF_NRCALC)
lServ := nServ > 0

If lServ
	if SuperGetMV('MV_CALSER',,'S') $ "1S"
		lMostraSer  := .T.  
	endif

	DEFINE MSDIALOG oDlg TITLE STR0004 From 4,0 To 12,40 OF oMainWnd //"Liberar" //"Serviço"
			
		@ 4, 006  SAY STR0009    SIZE 70,7 PIXEL OF oDlg //"Data de Saída:" //"Quantidade"
		@ 19, 006 SAY STR0010 SIZE 70,7 PIXEL OF oDlg  //"Hora de Saída:" //"Valor Serviço"
		@ 3, 060  MSGET nQuant When .T. Picture "9,999999" SIZE 40,7 PIXEL OF oDlg
		@ 18, 060 MSGET nServ  When lMostraSer Picture "@E 999,999,999.99" SIZE 50,7 PIXEL OF oDlg
		oButtonOK :=tButton():New(45,5,STR0011,oDlg,{||if(GFEA083BTO(nQuant,nServ),oDlg:End(),NIL)},25,10,,,,.T.) //'OK'
		oButtonCanc :=tButton():New(45,35,STR0012,oDlg,{||(oDlg:End())},25,10,,,,.T.) //'Cancelar'
		
	ACTIVATE MSDIALOG oDlg
else 
	Help( ,, 'Help',, STR0013, 1, 0 ) //'Cálculo não possui componente de serviço'
	lRet := .F.	
endif
	
Return lRet


Function GFE083POS( oModel )

Local lRet := .T.
Local oModelGWI := oModel:GetModel( "GFEA083_GWI" ) 
Local nI        := 0   
Local nVlTotComp := 0

For nI := 1 To oModelGWI:GetQtdLine()
	oModelGWI:GoLine( nI )
	If !oModelGWI:IsDeleted()
		nVlTotComp += oModelGWI:GetValue( 'GWI_VLFRET' ) 			
	EndIf
Next 

If  nVlTotComp  <= 0
	Help( ,, 'Help',, STR0014, 1, 0 ) //"Valor do componente não pode ser zero!"
	lRet := .F.
EndIf 

if empty(aDocCalc) .and. lRet
	Help( ,, 'Help',, STR0015, 1, 0 ) //'Não foi informado nenhum documento de carga'
	lRet := .F.		
endif

Return lRet


Function GFEA083RE()

local oModel := FWMODELACTIVE()

cTpCalc := "4"  

GFEA083B(oModel)
dbSelectArea("GWI")
dbSetOrder(01)
dbSeek(xFilial("GWI")+GWF->GWF_NRCALC)	 
while !eof() .and. GWI->GWI_NRCALC == GWF->GWF_NRCALC

	dbSelectArea("GWG")
	dbSetOrder(01)
	if dbSeek(xFilial("GWG")+GWI->GWI_NRCALC) 
		dbSelectArea("GV8")
		dbSetOrder(01)                 
		if dbSeek(xFilial("GV8")+GWG->GWG_CDEMIT+GWG->GWG_NRTAB+GWG->GWG_NRNEG+GWG->GWG_NRROTA)

   		       	M->GWI_VLFRET :=  GWI->GWI_VLFRET * (GV8->GV8_PCREEN/100)

		endif		
	endif			
    dbSelectArea("GWI")
	dbSkip()
enddo

return


Function GFEA083DEV()

local oModel := FWMODELACTIVE() 
	
cTpCalc := "5"
GFEA083B(oModel)                                   

return   


/*
*/
Function GFE083COM( oModel )

Local nRegGWF     := GWF->( Recno() )                              
Local nRegGWFNovo := 0                              
Local aArea       := GetArea()

cNrCalcNovo :=  FwFldGet('GWF_NRCALC')

If IsInCallStack( 'GFEA083B' )
	oModel:GetModel():LoadValue( 'GFEA083_GWF', 'GWF_TPCALC', cTpCalc )
EndIf

FWFormCommit( oModel )

If IsInCallStack( 'GFEA083B' )
	nRegGWFNovo := GWF->( Recno() )
	GWF->( dbGoTo( nRegGWF ) )
	
	cCalcBase:=GWF->GWF_NRCALC
	if !empty(aDocCalc)
		// Gravacao
		_cFiltroAnt := oBrowse:GetFilterDefault()
		oBrowse:SetFilterDefault("")
		GFECalcMan(aDocCalc,cNrCalcNovo,cCalcBase,cTpCalc,,,.F.)
		oBrowse:SetFilterDefault(_cFiltroAnt)
		oBrowse:Refresh()
		ConfirmSX8()    
		
		aDocCalc := {}
	endif
		
	GWF->( dbGoTo( nRegGWFNovo ) )
EndIf
      
RestArea( aArea )

Return NIL 


/*
*/
function GFEA083BTO(nQt, nServ)
local lRet := .T.
	// Gravacao                                                     
	cCalcBase := GWF->GWF_NRCALC
    cNewCalc  := GETSXENUM("GWF","GWF_NRCALC")      
	cTpCalc   := "7" // Serviço
	
	ConfirmSX8()
	
	dbSelectArea("GWH")
	dbSetOrder(01)
	dbSeek(xFilial("GWH")+GWF->GWF_NRCALC)
	While !eof() .and. GWH->GWH_NRCALC == GWF->GWF_NRCALC

		//ARRAY de Documentos de Carga
		aAdd(aDocCalc,{	GWH->GWH_EMISDC,; //Emitente do Documento
						GWH->GWH_SERDC ,; //Serie do Documento
						GWH->GWH_NRDC  ,; //Numero do Documento
						GWH->GWH_CDTPDC})
		dbSelectArea("GWH")
		dbSkip()	 
	enddo	 
	
	_cFiltroAnt := oBrowse:GetFilterDefault()
	oBrowse:SetFilterDefault("")
	GFECalcMan(aDocCalc,cNewCalc,cCalcBase,cTpCalc,nQt,nServ,.F.) 
	oBrowse:SetFilterDefault(_cFiltroAnt)
	oBrowse:Refresh()
	
return lRet


/*
*/
Function GFEA083DOC(oModel) 

local lRet := .T.

GFEA083A(aDocCalc)                                                                           

return lRet


/*
*/
function GFEA083PAR()

Local lRet     := .T.
Local cnumDoc  := ""
Local cFilDflt := " GWF_TPCALC $ '16' "

If !Pergunte("GFEA083",.T.)
     Return .F.
EndIf

cnumDoc := MV_PAR05

If MV_PAR01 == 1	    
	dbSelectArea("GW1")
	dbSetOrder(1)
	If dbSeek(xFilial("GW1") + MV_PAR02 + MV_PAR03 + MV_PAR04 + cnumDoc)
		dbSelectArea("GWH")
		dbSetOrder(2)
		If GWH->(dbSeek( xFilial( 'GWH' ) + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC))
			dbselectArea("GWF")
			dbSetOrder(1)
			If dbSeek(xFilial('GWF') + GWH->GWH_NRCALC)					
		    	oBrowse:SetFilterDefault( "GWF_NRCALC == '" + GWH->GWH_NRCALC+ "' .And. " + cFilDflt)
	    	EndIf
    	EndIf
	EndIf
ElseIf MV_PAR01 == 2
	dbSelectArea("GWN")
	dbSetOrder(1)
	If dbSeek(xFilial("GWN") + SubStr(cnumDoc,1,TamSx3("GWN_NRROM")[1]))
		dbselectArea("GWF")
		dbSetOrder(4)
		If dbSeek(xFilial('GWF') + GWN->GWN_NRROM)					
	    	oBrowse:SetFilterDefault( "GWF_NRROM == '" + GWN->GWN_NRROM+ "' .And. " + cFilDflt)
    	EndIf
	EndIf			
EndIf 

If Empty(oBrowse:GetFilterdefault()) 
	oBrowse:SetFilterDefault( cFilDflt )
EndIf	                                

oBrowse:Refresh()	

return lRet


Static Function GFEA83L( oGrid ) 

Local aRet    := {} 
Local aStruc  := {} 
Local nPosCpo := 0 
Local lCopia  := IsInCallStack(  'GFEA083B' )

aRet := FormLoadGrid(oGrid,lCopia) 
 
If lCopia
	aStruc   := oGrid:GetStruct()
	nPosCpo  := aScan( aStruc:AFIELDS , { |x| x[3] ==  'GWI_VLFRET' } )
	nPosCpo2 := aScan( aStruc:AFIELDS , { |x| x[3] ==  'GWI_CDCOMP' } )
	nPosCpo3 := aScan( aStruc:AFIELDS , { |x| x[3] ==  'GWI_QTCALC' } )
	nPosCpo4 := aScan( aStruc:AFIELDS , { |x| x[3] ==  'GWI_CDCLFR' } )
	
	nValorTotC := GFEA083VLT(GWF->GWF_NRCALC)
	nPercCalc  := GFEA083PERC(GWF->GWF_NRCALC)
	
	If cTpCalc == "4"
		if nMaxReent < (nValorTotC * nPercCalc)
			dbSelectArea("GWI")
			dbSetOrder(01)
			dbSeek(xFilial("GWI")+GWF->GWF_NRCALC)	 
			while !eof() .and. GWI->GWI_NRCALC == GWF->GWF_NRCALC
				
				nLinha := aScan( aRet, { |x| AllTrim(x[2][nPosCpo2]) == allTrim(GWI->GWI_CDCOMP) .and. AllTrim(x[2][nPosCpo4]) == allTrim(GWI->GWI_CDCLFR) } )  
				
				aRet[nLinha][2][nPosCpo] := GWI->GWI_VLFRET * ((nMaxReent)/nValorTotC)
				aRet[nLinha][2][nPosCpo3] := GWI->GWI_QTCALC * ((nMaxReent)/nValorTotC)
				
				dbSelectArea("GWI")
				dbSkip()   				
			enddo
		else		
			dbSelectArea("GWI")
			dbSetOrder(01)
			dbSeek(xFilial("GWI")+GWF->GWF_NRCALC)	 
			while !eof() .and. GWI->GWI_NRCALC == GWF->GWF_NRCALC
				
				nLinha := aScan( aRet, { |x| AllTrim(x[2][nPosCpo2]) == allTrim(GWI->GWI_CDCOMP) .and. AllTrim(x[2][nPosCpo4]) == allTrim(GWI->GWI_CDCLFR) } )  
				
				aRet[nLinha][2][nPosCpo] := GWI->GWI_VLFRET * nPercCalc
				aRet[nLinha][2][nPosCpo3] := GWI->GWI_QTCALC * nPercCalc
				
				dbSelectArea("GWI")
				dbSkip()   
			enddo
		endif
	elseif cTpCalc == "5" 
		dbSelectArea("GWI")
		dbSetOrder(01)
		dbSeek(xFilial("GWI")+GWF->GWF_NRCALC)	 
		while !eof() .and. GWI->GWI_NRCALC == GWF->GWF_NRCALC
			
			nLinha := aScan( aRet, { |x| AllTrim(x[2][nPosCpo2]) == allTrim(GWI->GWI_CDCOMP) .and. AllTrim(x[2][nPosCpo4]) == allTrim(GWI->GWI_CDCLFR) } )  
			
			aRet[nLinha][2][nPosCpo]  := GWI->GWI_VLFRET * nPercCalc
			aRet[nLinha][2][nPosCpo3] := GWI->GWI_QTCALC * nPercCalc
			
			dbSelectArea("GWI")
			dbSkip()   
		enddo
	endif	
EndIf

Return aRet
                                                

// Retorna os percentuais de reentrega/devolução
static function  GFEA083PERC(cNrCalc)

Local nPerc := 0
Local aAux  := GFEPcReenDev(cNrCalc)

if cTpCalc == "4" // Reentrega
	nPerc     := (aAux[1] / 100)
	nMaxReent := aAux[2]
Elseif cTpCalc == "5" // Devolucao
	nPerc := (aAux[3] / 100)
EndIf

return nPerc


// Retorna o valor de frete do cálculo informado
Static function GFEA083VLT(cNrCalc)
	
Return VlTotFret(cNrCalc)      
