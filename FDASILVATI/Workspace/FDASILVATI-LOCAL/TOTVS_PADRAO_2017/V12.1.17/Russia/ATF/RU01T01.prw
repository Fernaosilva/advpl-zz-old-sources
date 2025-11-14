#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'RU01T01.CH'

//-----------------------------------------------------------------------
/*/{Protheus.doc} RU01T01

Putting into operation

@param		None
@return		LOGICAL lRet
@author 	victor.rezende
@since 		11/01/2018
@version 	1.3
@project	MA3
@see        None
/*/
//-----------------------------------------------------------------------
Function RU01T01()
Local lRet			AS LOGICAL
Local oBrowse		AS OBJECT
Private cCadastro	AS CHARACTER

lRet		:= .T.
cCadastro	:= STR0024	//"Putting into Operation"

dbSelectArea("F4Q")
dbSetOrder(1)	//F4Q_FILIAL+F4Q_LOT

oBrowse		:= BrowseDef()
oBrowse:Activate()

Return lRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} BrowseDef

Browse defition

@param		None
@return		OBJECT oBrowse
@author 	victor.rezende
@since 		11/01/2018
@version 	1.3
@project	MA3
@see        None
/*/
//-----------------------------------------------------------------------
Static Function BrowseDef()
Local oBrowse		AS OBJECT
oBrowse		:= FWMBrowse():New()
oBrowse:SetDescription(STR0024) //"Putting into Operation"
oBrowse:SetAlias("F4Q")
Return oBrowse

//-----------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Menu defition

@param		None
@return		ARRAY aRotina
@author 	victor.rezende
@since 		11/01/2018
@version 	1.3
@project	MA3
@see        None
/*/
//-----------------------------------------------------------------------
Static Function MenuDef()
Local aRotina	:= {}
aRotina	:= FWMVCMenu("RU01T01")
Return aRotina

//-----------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

MVC model defition

@param		None
@return		OBJECT oModel MPFormModel()
@author 	victor.rezende
@since 		11/01/2018
@version 	1.3
@project	MA3
@see        None
/*/
//-----------------------------------------------------------------------
Static Function ModelDef()
Local oStruF4Q		AS OBJECT
Local oStruF4R		AS OBJECT
Local oModel		AS OBJECT

oStruF4Q	:= FWFormStruct(1, "F4Q")
oStruF4R	:= FWFormStruct(1, "F4R")

oModel		:= MPFormModel():New("RU01T01", /* Pre-valid */, /* Pos-Valid */, /* Commit */)

oModel:AddFields("F4QMASTER", /*cOwner*/, oStruF4Q)
oModel:AddGrid("F4RDETAIL", "F4QMASTER", oStruF4R, /* bLinePre */, /* bLinePost */, /* bPre */, /* bLinePost */, /* bLoadGrid */)
oModel:SetDescription(STR0024) //"Putting into Operation"
oModel:GetModel("F4QMASTER"):SetDescription(STR0024) //"Putting into Operation"
oModel:GetModel("F4RDETAIL"):SetDescription(STR0024) //"Putting into Operation"

oModel:GetModel("F4RDETAIL"):SetUniqueLine({"F4R_ITEM"})
oModel:GetModel("F4RDETAIL"):SetOptional(.T.)
oModel:GetModel("F4RDETAIL"):SetNoInsertLine(.F.)

aRelat	:= {}
aAdd(aRelat, {"F4R_FILIAL", "F4Q_FILIAL"})
aAdd(aRelat, {"F4R_LOTE", "F4Q_LOT"})
oModel:SetRelation("F4RDETAIL", aRelat, F4R->(IndexKey(1)))

Return oModel

//-----------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

MVC view defition

@param		None
@return		OBJECT oView FWFormView()
@author 	victor.rezende
@since 		11/01/2018
@version 	1.3
@project	MA3
@see        None
/*/
//-----------------------------------------------------------------------
Static Function ViewDef()
Local oStruF4Q		AS OBJECT
Local oStruF4R		AS OBJECT
Local oModel		AS OBJECT
Local oView			AS OBJECT

oStruF4Q	:= FWFormStruct(2, "F4Q")
oStruF4R	:= FWFormStruct(2, "F4R")
oModel		:= FWLoadModel("RU01T01")

oView 		:= FWFormView():New()
oView:SetModel(oModel)
oView:AddField("VIEW_F4Q", oStruF4Q, "F4QMASTER")
oView:AddGrid("VIEW_GRID", oStruF4R, "F4RDETAIL")
oView:CreateHorizontalBox("MAIN", 70)
oView:CreateHorizontalBox("GRID", 30)
oView:SetOwnerView("VIEW_F4Q", "MAIN")
oView:SetOwnerView("VIEW_GRID", "GRID")

Return oView

//-----------------------------------------------------------------------
/*/{Protheus.doc} RU01T01LOG()

Create log in the table F43 for the current SN3 record 

@param		cOperation - 	'P' = Process Put in Operation
							'S' = Put in Operation Storno
							'R' = Revaluation process
							'T' = Revaluation storno
							'M' = Modernization
							'U' = Modernization storno
			lCtbOn - 		.T. = Ctb online, .F. = Ctb offline				
@return		nRecF43 - 		Record number (F43 Log table of Putting and Storno)
@author 	Fabio Cazarini
@since 		14/02/2017
@version 	1.0
@project	MA3
/*/
//-----------------------------------------------------------------------
Function RU01T01LOG(cOperation as Char, lCtbOn as Logical)
Local aArea 	as Array
Local cSeq 		as Char
Local nSeq 		as Numeric
Local nTamChave	as Numeric
Local nRecF43 	as Numeric

aArea 		:= GetArea()
nTamChave	:= TAMSX3("F43_SN3KEY")[1]
nRecF43		:= 0

//-----------------------------------------------------------------------
// Search the last sequence number
//-----------------------------------------------------------------------
nSeq := 1
DbSelectArea("F43")
DbSetOrder(1) // F43_FILIAL + F43_SN3KEY +F43_DATA + F43_SEQ + F43_OPER + F43_USER                                                                                               
If DbSeek( xFilial("F43") + SN3->( N3_CBASE+N3_ITEM+N3_TIPO+N3_BAIXA+N3_SEQ ) )
	Do While !F43->( Eof() ) .and. xFilial("F43")+Padr(SN3->( N3_CBASE+N3_ITEM+N3_TIPO+N3_BAIXA+N3_SEQ),nTamChave) == F43->F43_FILIAL+Padr(F43->F43_SN3KEY,nTamChave)
		nSeq++
		F43->( DbSkip() )
	Enddo
Endif
cSeq := Strzero(nSeq, len(F43->F43_SEQ))

DbSelectArea("F43")
RecLock("F43", .T.)

F43->F43_FILIAL	:= xFilial("F43") 
F43->F43_DATA	:= dDatabase  
F43->F43_HORA	:= Time()  
F43->F43_TIPO	:= SN3->N3_TIPO   
F43->F43_USER	:= RetCodUsr() 
F43->F43_OPER	:= cOperation
F43->F43_SN3REC	:= SN3->( RecNo() )
F43->F43_SN3KEY	:= PADR( SN3->( N3_CBASE+N3_ITEM+N3_TIPO+N3_BAIXA+N3_SEQ ), nTamChave )
F43->F43_SEQ	:= cSeq 
F43->F43_CBASE	:= SN1->N1_CBASE	
F43->F43_ITEM	:= SN1->N1_ITEM
F43->F43_DESCRI	:= SN1->N1_DESCRIC
F43->F43_LA     := Iif(lCtbOn, "S", "N")

F43->( MsUnLock() )

nRecF43:= F43->( RecNo() )

RestArea( aArea )

Return nRecF43

