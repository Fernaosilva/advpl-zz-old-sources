#INCLUDE "TMSA014.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

/*---------------------------------------------------------------------------------------------------------------------------------
{Protheus.doc} TMSA014()
Manutenção de Agendamento de Entrega

Uso: SIGATMS

@sample
//TMSA014()                                                                                      

@author Marcelo Corrêa Coutinho
@since 17/08/2012
@version 1.0
//---------------------------------------------------------------------------------------------------------------------------------
*/

Function TMSA014()
Local lRet    := .t.
Local oBrowse := Nil
Local cRetCor
Local cCorDYK
Local cFiltro
Local lAgdEntrNew  := Iif(FindFunction("TMSA018Agd"),.T.,.F.)   //-- Novo Agendamento de Entrega.

If lAgdEntrNew
	Help('', 1,STR0014,,STR0015,1)// "Rotina Fora de Uso" ## "Esta Rotina está fora de uso, favor acessar a nova Rotina 'Monitor de Agendamento'(TMSA018)"
	Return Nil
Endif

Private aRotina 	 := MenuDef()
Private aLegEntreg := {}
Private aLegStatus := { { "BR_VERDE"  , STR0001 },;
                        { "BR_AMARELO", STR0002 },;
                        { "BR_PRETO"  , STR0003 } }

//---
AjustaHelp()
AjustaSX1()

//---
If Pergunte("TMSA014")
	cFiltro := "!Empty(DT6_NUMAGD) .And. "
	cFiltro += "DT6_FILORI >= '" +      MV_PAR01    + "' .And. "
	cFiltro += "DT6_FILORI <= '" +      MV_PAR02    + "' .And. "
	If !Empty(MV_PAR03)
		cFiltro += "DT6_DATEMI >=  " + DTOS(MV_PAR03)   + "  .And. "     
	EndIf
	If !Empty(MV_PAR04)
		cFiltro += "DT6_DATEMI <=  " + DTOS(MV_PAR04)   + "  .And. " 
	EndIf
	cFiltro += "DT6_CLIREM >= '" +      MV_PAR05    + "' .And. "
	cFiltro += "DT6_LOJREM >= '" +      MV_PAR06    + "' .And. "
	cFiltro += "DT6_CLIREM <= '" +      MV_PAR07    + "' .And. "
	cFiltro += "DT6_LOJREM <= '" +      MV_PAR08    + "' .And. "
	cFiltro += "DT6_CLIDES >= '" +      MV_PAR09    + "' .And. "
	cFiltro += "DT6_LOJDES >= '" +      MV_PAR10    + "' .And. "
	cFiltro += "DT6_CLIDES <= '" +      MV_PAR11    + "' .And. "
	cFiltro += "DT6_LOJDES <= '" +      MV_PAR12    + "' .And. "
	If MV_PAR13 <> 5
		cFiltro += "DT6_STATUS >= '" +  Str(MV_PAR13,1) + "' .And. "
	EndIf		
	cFiltro += "DT6_STATUS <= '" +  Str(MV_PAR14,1) + "'"
Else
	lRet := .f.
EndIf

//---

If lRet
	dbSelectArea("DYK")
	dbSetOrder(1)
	dbGoTop()

	While DYK->(!EOF())
		aRetCor := RetSx3Box( Posicione('SX3', 2, 'DYK_CORPRI', 'X3CBox()' ),,, Len(DYK->DYK_CORPRI))

		cCorDYK := Upper( "BR_" + StrTran(AllTrim(aRetCor[Ascan(aRetCor, {|x| AllTrim(x[2]) == AllTrim(DYK->DYK_CORPRI)}), 3 ]),"Rosa","Pink"))

		Aadd( aLegEntreg, { cCorDYK, DYK_DESPRI, DYK_CODPRI } )

		DYK->(DbSkip())
	End

	//------

	dbSelectArea("DYD")
	dbSetOrder(1)
	dbGoTop()

	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("DT6")			   // Alias da tabela utilizada
	oBrowse:SetMenuDef("TMSA014")		// Nome do fonte onde esta a função MenuDef
	oBrowse:SetDescription(STR0004)  // Manutenção de Agendamento de Entrega
	
	oBrowse:SetFilterDefault( cFiltro )

	oBrowse:Activate()
EndIf

Return Nil

//---------------------------------------------------------------------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

	ADD OPTION aRotina TITLE STR0005 ACTION "AxPesqui"        OPERATION 1 ACCESS 0 // "Pesquisar"
	ADD OPTION aRotina TITLE STR0006 ACTION "VIEWDEF.TMSA014" OPERATION 2 ACCESS 0 // "Visualizar"
	ADD OPTION aRotina TITLE STR0007 ACTION "VIEWDEF.TMSA014" OPERATION 4 ACCESS 0 // "Reagendamento"
	
Return aRotina

//---------------------------------------------------------------------------------------------------------------------------------

Static Function ModelDef()
Local oModel    := Nil
Local oStruDT6  := Nil 
Local oStruGRID := Nil 

oStruDT6  := FwFormStruct(1,"DT6")
oStruGRID := FwFormStruct(1,"DYD")

//-- Campo Status
oStruGRID:AddField(                      ;
                    STR0008             ,; // [01] C Titulo do campo
                    STR0008             ,; // [02] C ToolTip do campo
                    "DYD_STTAGD"        ,; // [03] C identificador (ID) do Field
                    "C"                 ,; // [04] C Tipo do campo
                    11                  ,; // [05] N Tamanho do campo
                    0                   ,; // [06] N Decimal do campo
                    NIL                 ,; // [07] B Code-block de validação do campo
                    NIL                 ,; // [08] B Code-block de validação When do campo
                    NIL                 ,; // [09] A Lista de valores permitido do campo
                    NIL                 ,; // [10] L Indica se o campo tem preenchimento obrigatório
                    {|| TMSA014Leg("S")},; // [11] B Code-block de inicializacao do campo
                    NIL                 ,; // [12] L Indica se trata de um campo chave
                    NIL                 ,; // [13] L Indica se o campo pode receber valor em uma operação de update.
                    .T. )
//------ 

oStruDT6:SetProperty("*",MODEL_FIELD_WHEN,FWBuildFeature(STRUCT_FEATURE_WHEN,/*"TMSA014Pre()"*/) ) 

oModel := MPFormModel():New( "TMSA014",/*bPre*/,/*bPos*/, {|oMdl|TMSA014Cmt(oMdl)}, /*bCancel*/ )

oModel:AddFields("DT6_MASTER",,oStruDT6 ,/*bPreValid*/, /*bPosValid*/,/*Carga*/)

oModel:AddGrid("DYD_DETAIL","DT6_MASTER", oStruGRID, /*bLinePre*/, /*{ || TMSA014lOk() }*/, /*bPre*/, /*bPosVal*/,{|oGrid| TMSA014Fil(oGrid)}) 

oModel:GetModel( "DYD_DETAIL" ):SetUniqueLine( { "DYD_NUMAGD", "DYD_ITEAGD"} )
oModel:GetModel( "DYD_DETAIL" ):SetDescription(STR0009) //-- "Agendamento de Entrega - Histórico"
oModel:GetModel( "DYD_DETAIL" ):SetNoDeleteLine( .T. )

oModel:SetDescription(STR0010) 								//-- "Agendamento de Entrega"
oModel:GetModel("DT6_MASTER"):SetDescription(STR0010)	//-- "Agendamento de Entrega"
oModel:GetModel("DT6_MASTER"):SetOnlyView(.T.)
oModel:SetPrimaryKey({"DT6_FILIAL", "DT6_NUMAGD"})

Return oModel

//---------------------------------------------------------------------------------------------------------------------------------

Static Function ViewDef()
Local oView
Local oModel    := FwLoadModel("TMSA014")
Local oStruDT6  := FwFormStruct(2,"DT6") 
Local oStruGRID := FwFormStruct(2,"DYD")

oStruDT6:RemoveField("DT6_DATAGD")
oStruDT6:RemoveField("DT6_INIAGD")
oStruDT6:RemoveField("DT6_FIMAGD")
oStruDT6:RemoveField("DT6_TIPAGD")
oStruDT6:RemoveField("DT6_PRDAGD")
oStruDT6:RemoveField("DT6_DPRAGD")
oStruDT6:RemoveField("DT6_MOTAGD")
oStruDT6:RemoveField("DT6_USUAGD")

oStruGRID:RemoveField("DYD_NUMAGD")
oStruGRID:RemoveField("DYD_ITEAGD")

//-- Campo Status
oStruGRID:AddField(                ; // Ord. Tipo Desc.
	   			 	  "DYD_STTAGD"  ,; // [01] C Nome do Campo
                    "01"          ,; // [02] C Ordem
                    STR0008       ,; // [03] C Titulo do campo
                    STR0008       ,; // [04] C Descrição do campo
                    NIL           ,; // [05] A Array com Help
                    "C"           ,; // [06] C Tipo do campo
                    "@BMP"        ,; // [07] C Picture
                    NIL           ,; // [08] B Bloco de Picture Var
                    ""            ,; // [09] C Consulta F3
                    .F.           ,; // [10] L Indica se o campo é evitável
                    NIL           ,; // [11] C Pasta do campo
                    NIL           ,; // [12] C Agrupamento do campo
                    NIL           ,; // [13] A Lista de valores permitido do campo (Combo)
                    NIL           ,; // [14] N Tamanho Maximo da maior opção do combo
                    NIL           ,; // [15] C Inicializador de Browse
                    .T.           ,; // [16] L Indica se o campo é virtual
                    NIL            ) // [17] C Picture Variável
//------

oView := FwFormView():New()
oView:SetModel(oModel)

oView:AddField('VIEW_DT6' , oStruDT6 , 'DT6_MASTER')
oView:AddGrid( 'VIEW_GRID', oStruGRID, 'DYD_DETAIL')

oView:CreateHorizontalBox('CABECALHO',70)
oView:CreateHorizontalBox('GRID',30)

oView:AddUserButton( STR0011     , 'PIN', {|| TMSA014CAg(oView)} ) //-- 'Cancelamento'
oView:AddUserButton( STR0012     , 'PIN', {|| BrwLegenda( STR0008, STR0013, aLegStatus )}) //-- Leganda - Status  /  "Status"  /  "Legenda"

oView:SetOwnerView('VIEW_DT6' ,'CABECALHO')
oView:SetOwnerView('VIEW_GRID','GRID'     )
oView:SetOwnerView('VIEW_GRID','GRID'     )

//oView:AddIncrementField('VIEW_GRID','DYD_ITEAGD')

Return oView

/*---------------------------------------------------------------------------------------------------------------------------------
{Protheus.doc} TMSA014RAg() Reagendamento de Entrega - Cria um novo agendamento com os dados da linha posicionada

@author Marcelo Corrêa Coutinho
@since 08/08/2012
@version 1.0   
//----------------------------------------------------------------------------------------------------------------------------------
*/

Function TMSA014RAg( oModel )

Local nX      := 0
Local nY      := 0
Local lRet    := .t.
Local nLinhas := oModel:GetModel("DYD_DETAIL"):Length()
Local aHeader := oModel:GetModel("DYD_DETAIL"):GetOldData()[1]
Local aCols   := Array(Len(aHeader))
Local cCpo
Local xValor

For nX := 1 To nLinhas

	If Empty(FwFldGet("DYD_DTCAGD",nX)) .And. (Empty(FwFldGet("DYD_TIPAGD",nX)) .Or. Empty(FwFldGet("DYD_DATAGD",nX)) .Or. Empty(FwFldGet("DYD_INIAGD",nX)) .Or. Empty(FwFldGet("DYD_FIMAGD",nX)))
	   lRet := .f.
	EndIf
Next nX

If lRet .And. Empty(FwFldGet("DYD_DTCAGD"))

	For nX := 1 To Len(aHeader)

		aCols[nX] := FwFldGet(aHeader[nX][2], nLinhas)

	Next nX

	If oModel:GetModel("DYD_DETAIL"):AddLine() > nLinhas

		For nY := 1 To Len(aCols)

			cCpo := aHeader[nY][2]

			If cCpo == "DYD_STTAGD"

				xValor := "BR_VERDE"

			ElseIf cCpo == "DYD_ITEAGD"

				xValor := StrZero((Val(FwFldGet(cCpo,nLinhas))+1), TamSX3(cCpo)[1])

			ElseIf cCpo == "DYD_DATAGD"

				xValor := Ctod('')

			ElseIf cCpo == "DYD_DTCAGD"

				xValor := Ctod('')

			ElseIf cCpo == "DYD_INIAGD" .Or. cCpo == "DYD_FIMAGD"

				xValor := Space(TamSX3(cCpo)[1])

			Else

				xValor := aCols[nY]

			EndIf

			FwFldPut(aHeader[nY][2], xValor)

		Next nY

	Else
		lRet := .f.
	EndIf
Else
	lRet := .f.
EndIf

Return lRet

/*---------------------------------------------------------------------------------------------------------------------------------
{Protheus.doc} TMSA014CAg() Cancelamento do agendamento existente (Atualiza a Data de Cancelamento e Legenda da linha)

@author Marcelo Corrêa Coutinho
@since 08/08/2012
@version 1.0   
//----------------------------------------------------------------------------------------------------------------------------------
*/

Function TMSA014CAg()

Local oModel := FwModelActive()
Local nOpcx := 0

nOpcx := oModel:GetOperation()

If nOpcx == MODEL_OPERATION_UPDATE  
	If aScan(oModel:GetModel( "DYD_DETAIL" ):aCOLS, {|x| Empty(x[13] == "BR_AMARELO")}) == 0
		Help("",1,"TMSA01404") //-- Permitido Cancelar apenas registros com status 'Ativo'	 
	ElseIf FwFldGet("DYD_STTAGD") == "BR_VERDE" //-- Permitido cancelar apenas o ultimo
  		FwFldPut("DYD_DTCAGD", dDataBase )
  		FwFldPut("DYD_STTAGD", "BR_PRETO")
 	Else
 		Help("",1,"TMSA01403") //-- Permitido Cancelar apenas registros com status 'Ativo'	 
 	EndIf
Else
		Help("",1,"TMSA01402") //-- Essa função não está disponível para essa operação.
EndIf		     	                     
Return .t.


/*---------------------------------------------------------------------------------------------------------------------------------
{Protheus.doc} TMSA014Leg() Verifica os valores informados e retorna a cor correspontente

@author Marcelo Corrêa Coutinho
@since 08/08/2012
@version 1.0   
//----------------------------------------------------------------------------------------------------------------------------------
*/

Function TMSA014Leg(cModo)

Local cCor

If !Empty(DYD->DYD_DTCAGD)
	cCor := "BR_PRETO"
ElseIf DYD->DYD_ITEAGD < DT6->DT6_ITEAGD
	cCor := "BR_AMARELO"
Else
	cCor := "BR_VERDE"
EndIf

Return cCor


/*---------------------------------------------------------------------------------------------------------------------------------
{Protheus.doc} TMSA014lOk() Valida última linha editada

@author Marcelo Corrêa Coutinho
@since 08/08/2012
@version 1.0   
//----------------------------------------------------------------------------------------------------------------------------------
*/

Function TMSA014lOk()

Local lRet := .t.

If Empty(FwFldGet("DYD_DTCAGD")) .And. ( Empty(FwFldGet("DYD_TIPAGD")) .Or. Empty(FwFldGet("DYD_DATAGD")) .Or. Empty(FwFldGet("DYD_INIAGD")) .Or. Empty(FwFldGet("DYD_FIMAGD")))
   lRet := .f.
EndIf

Return lRet


/*---------------------------------------------------------------------------------------------------------------------------------
{Protheus.doc} TMSA014VEd() Valida Edição dos campos Tipo/Data/Hora/Prioridade/Motivo

@author Marcelo Corrêa Coutinho
@since 08/08/2012
@version 1.0   
//----------------------------------------------------------------------------------------------------------------------------------
*/
Function TMSA14VEd()

Local lRet := .t.

If !Empty(FwFldGet("DYD_ITEAGD"))
	If DYD->(dbSeek(xFilial("DYD")+FwFldGet("DT6_NUMAGD")+FwFldGet("DYD_ITEAGD")))
		lRet := .f.
	ElseIf !Empty(FwFldGet("DYD_DTCAGD"))
		lRet := .f.
	EndIf
Else
	lRet := .f.
EndIf

Return lRet


/*---------------------------------------------------------------------------------------------------------------------------------
{Protheus.doc} TMSA014VPr() Validação do campo prioridade

@author Marcelo Corrêa Coutinho
@since 08/08/2012
@version 1.0   
//----------------------------------------------------------------------------------------------------------------------------------
*/
/*Function TMSA14VPr()

Local nPos := Ascan(aLegEntreg, {|x| x[3] == M->DYD_PRIORI})

If nPos > 0
	FwFldPut("DYD_LEGEND", aLegEntreg[nPos][1])
EndIf

Return .T.*/

/*---------------------------------------------------------------------------------------------------------------------------------
{Protheus.doc} TMSA014Fil() Filtra linhas do Grid

@author Marcelo Corrêa Coutinho
@since 08/08/2012
@version 1.0   
//----------------------------------------------------------------------------------------------------------------------------------
*/
Function TMSA014Fil()
Local nI         := 0
Local nPos       := 0
Local aRet       := {}
Local aCpos      := {}
Local cCorStatus := ""
Local cQuery     := ""
Local aAreaAtu   := GetArea()
Local cAliasDYD  := GetNextAlias()

//-----
SX3->(dbSetOrder(1))
SX3->(dbSeek("DYD"))

While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DYD"

	Aadd( aCpos, ALLTRIM(SX3->X3_CAMPO) )
	
	SX3->(dbSkip())
EndDo

Aadd( aCpos, "DYD_STTAGD" )

//-----------
cQuery := "SELECT * FROM ( 
cQuery += "SELECT DYD1.DYD_NUMAGD DYD_NUMAGD, DYD1.DYD_ITEAGD DYD_ITEAGD, DYD1.R_E_C_N_O_ DYDRECNO"
cQuery += "  FROM "
cQuery += RetSqlName("DYD") + " DYD1"
cQuery += "    WHERE DYD1.DYD_FILIAL = '" + xFilial('DYD')  + "'"
cQuery += "      AND DYD1.DYD_NUMAGD = '" + DT6->DT6_NUMAGD + "'"
cQuery += "      AND DYD1.D_E_L_E_T_ = ' ' "
cQuery += " UNION ALL "
cQuery += "SELECT DYD2.DYD_NUMAGD DYD_NUMAGD, DYD2.DYD_ITEAGD DYD_ITEAGD, DYD2.R_E_C_N_O_ DYDRECNO"
cQuery += "  FROM "
cQuery += RetSqlName("DYJ") + " DYJ, "
cQuery += RetSqlName("DYD") + " DYD2 "
cQuery += "    WHERE DYJ.DYJ_FILIAL = '" + xFilial('DYJ')  + "'"
cQuery += "      AND DYJ.DYJ_FILDOC = '" + DT6->DT6_FILDOC + "'"
cQuery += "      AND DYJ.DYJ_DOC    = '" + DT6->DT6_DOC    + "'"
cQuery += "      AND DYJ.DYJ_SERIE  = '" + DT6->DT6_SERIE  + "'"
cQuery += "      AND DYJ.D_E_L_E_T_ = ' ' " 
cQuery += "      AND DYD2.DYD_FILIAL = '" + xFilial('DYD')  + "'"
cQuery += "      AND DYD2.DYD_NUMAGD = DYJ_NUMAGD "
cQuery += "      AND DYD2.DYD_ITEAGD = DYJ_ITEAGD "
cQuery += "      AND DYD2.D_E_L_E_T_ = ' ' ) QRYAGD "  
cQuery += "    GROUP BY DYD_NUMAGD, DYD_ITEAGD, DYDRECNO""
cQuery += "    ORDER BY DYD_NUMAGD, DYD_ITEAGD"
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasDYD,.T.,.T.)

While (cAliasDYD)->(!Eof())

	DYD->( dbGoTo( (cAliasDYD)->DYDRECNO ) )

	If !Empty(DYD->DYD_DTCAGD)
		cCorStatus := "BR_PRETO"
	ElseIf DYD->DYD_ITEAGD < DT6->DT6_ITEAGD
		cCorStatus := "BR_AMARELO"
	Else
		cCorStatus := "BR_VERDE"
	EndIf

	Aadd( aRet, { (cAliasDYD)->DYDRECNO, Array(Len(aCpos)+1) })

	For nI := 1 To Len(aCpos)

		If aCpos[nI] == "DYD_STTAGD"
			aRet[Len(aRet)][2][nI] := cCorStatus
		ElseIf aCpos[nI] == "DYD_NOMUSR"
			aRet[Len(aRet)][2][nI] := CriaVar('DYD_NOMUSR')
		ElseIf aCpos[nI] == "DYD_NOMREM"
			aRet[Len(aRet)][2][nI] := CriaVar('DYD_NOMREM')
		ElseIf aCpos[nI] == "DYD_NOMDES"
			aRet[Len(aRet)][2][nI] := CriaVar('DYD_NOMDES')
      Else
			aRet[Len(aRet)][2][nI] := DYD->(&(aCpos[nI]))
      EndIf
   Next nI

	aRet[Len(aRet)][2][Len(aCpos)+1] := .F.

	(cAliasDYD)->(dbSkip())
EndDo

(cAliasDYD)->(dbCloseArea()) 

RestArea(aAreaAtu)
	 	   
Return aRet

/*---------------------------------------------------------------------------------------------------------------------------------
{Protheus.doc} TMSA014CMt() Gravação do agendamento

@author Marcelo Corrêa Coutinho
@since 08/08/2012
@version 1.0   
//----------------------------------------------------------------------------------------------------------------------------------
*/
Function TMSA014Cmt(oModel)

Local nX
Local cSeek    := xFilial("DYD")+DT6->DT6_NUMAGD
Local nLinhas  := oModel:GetModel("DYD_DETAIL"):Length()
Local cItemAgd := ""
Local aArea    := GetArea()
Local cUltAgd  := ""   
Local lRet		:= .T. 

If aScan(oModel:GetModel( "DYD_DETAIL" ):aCOLS, {|x| Empty(x[10])}) == 0 //-- Valida todos registros tem dt. cancelamento preenchida
	lRet := .F.
EndIf

If lRet
	For nX := 1 To nLinhas
		If Empty(FwFldGet("DYD_ITEAGD", nX))
	   	cItemAgd := StrZero((Val(cItemAgd)+1),3)
			While DYD->(dbSeek(cSeek+cItemAgd))
		   	cItemAgd := StrZero((Val(cItemAgd)+1),3)
			EndDo
		Else
			cItemAgd := FwFldGet("DYD_ITEAGD", nX)
	   EndIf 
	   
	   If Empty(FwFldGet("DYD_DTCAGD", nX))
	   	cUltAgd := cItemAgd
	   EndIf	
	
		If DYD->(!dbSeek(cSeek+cItemAgd))
			RecLock("DYD",.T.)
			DYD->DYD_FILIAL := xFilial("DYD")
			DYD->DYD_NUMAGD := DT6->DT6_NUMAGD
			DYD->DYD_ITEAGD := cItemAgd
			DYD->DYD_TIPAGD := FwFldGet("DYD_TIPAGD", nX)
			DYD->DYD_DATAGD := FwFldGet("DYD_DATAGD", nX)
			DYD->DYD_PRDAGD := FwFldGet("DYD_PRDAGD", nX)
			DYD->DYD_INIAGD := FwFldGet("DYD_INIAGD", nX)
			DYD->DYD_FIMAGD := FwFldGet("DYD_FIMAGD", nX)
			DYD->DYD_MOTAGD := FwFldGet("DYD_MOTAGD", nX)
			DYD->DYD_USUAGD := FwFldGet("DYD_USUAGD", nX)
		
			
			MsUnLock()
	
			RecLock("DYJ",.T.)
			DYJ->DYJ_FILIAL := xFilial("DYJ")
			DYJ->DYJ_FILDOC := DT6->DT6_FILDOC
			DYJ->DYJ_DOC    := DT6->DT6_DOC
			DYJ->DYJ_SERIE  := DT6->DT6_SERIE
			DYJ->DYJ_NUMAGD := DT6->DT6_NUMAGD
			DYJ->DYJ_ITEAGD := cItemAgd
			MsUnLock()
		
			RecLock("DT6",.F.)
			DT6->DT6_ITEAGD := cItemAgd
			MsUnLock()
			
		ElseIf !Empty(FwFldGet("DYD_DTCAGD", nX))
			RecLock("DYD",.F.)
			DYD->DYD_DTCAGD := FwFldGet("DYD_DTCAGD", nX)
			MsUnLock()  
		
			RecLock("DT6",.F.)
			DT6->DT6_ITEAGD := cUltAgd
			MsUnLock()
		EndIf		
	Next nX  
EndIf

DYD->(DbGoTop())

RestArea(aArea)

Return lRet

/*---------------------------------------------------------------------------------------------------------------------------------
{Protheus.doc} TMSA014Whe()

@author Marcelo Corrêa Coutinho
@since 08/08/2012
@version 1.0   
//----------------------------------------------------------------------------------------------------------------------------------
*/
Function TMSA014Whe(cCampo)

Local lRet     := .T.

Default cCampo := ReadVar()

If cCampo $ 'DYD_INIAGD'

	lRet := (FwFldGet('DYD_PRDAGD',n)<>'2')

ElseIf cCampo $ 'DYD_FIMAGD'

	lRet := (FwFldGet('DYD_PRDAGD',n)$'2.3')

EndIf

Return( lRet )


/*---------------------------------------------------------------------------------------------------------------------------------
{Protheus.doc} TMSA014Val()

@author Marcelo Corrêa Coutinho
@since 08/08/2012
@version 1.0   
//----------------------------------------------------------------------------------------------------------------------------------
*/
Function TMSA014Val(cCampo)

Local lRet     := .T.

Default cCampo := ReadVar()

If cCampo $ 'DYD_INIAGD'

	lRet := (Val(FwFldGet('DYD_INIAGD',n))>=0 .And. Val(FwFldGet('DYD_INIAGD',n))<=2359)

ElseIf cCampo $ 'DYD_FIMAGD'

	lRet := VAL(FwFldGet('DYD_FIMAGD')) >= 0 .And. VAL(FwFldGet('DYD_FIMAGD')) <= 2359
	
	If lRet .And. (FwFldGet('DYD_PRDAGD',n)$'2.3')

		lRet := VAL(FwFldGet('DYD_FIMAGD')) >= VAL(FwFldGet('DYD_INIAGD'))

	EndIf

ElseIf cCampo $ 'DYD_PRDAGD'

	If GdFieldGet('DYD_PRDAGD',n) $ '1.4'

		FwFldPut('DYD_FIMAGD',Space(TamSX3('DYD_INIAGD')[1]))

	ElseIf GdFieldGet('DYD_PRDAGD',n) == '2'

		FwFldPut('DYD_INIAGD',Space(TamSX3('DYD_FIMAGD')[1]))
	EndIf
EndIf

Return( lRet )

/*---------------------------------------------------------------------------------------------------------------------------------
{Protheus.doc} TMSA014Agd()

@author Marcelo Corrêa Coutinho
@since 08/08/2012
@version 1.0   
//----------------------------------------------------------------------------------------------------------------------------------
*/
Function TMSA014Agd()

Local lAgdEntr := SuperGetMv( "MV_AGDENTR", .F., .F., )	//-- Parametro do Agendamento de Entrega.

If lAgdEntr
	If FindFunction("AliasIndic") .And. AliasInDic("DYD")
		If !(DTC->(FieldPos("DTC_NUMAGD"))>0) .Or.;
		   !(DT6->(FieldPos("DT6_NUMAGD"))>0) .Or.;
		   !(DYD->(FieldPos("DYD_NUMAGD"))>0)
			lAgdEntr := .F.
		EndIf
	Else
		lAgdEntr := .F.
	EndIf
	If !lAgdEntr
		Help("",1,"TMSA01401")
	EndIf
EndIf

Return lAgdEntr


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³AjustaHelp ³ Autor:³ Marcelo Coutinho       ³ Data:³17/01/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Ajusta todos os helps do TMSA014.PRW                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³AjustaHelp()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMSA014                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaHelp()
Local aHelp    := {}
Local aSolucao := {}

aHelp := {}
AAdd(aHelp,{"O parâmetro MV_AGDENTR está habilitado," ,"porém os campos do processo não","estão criados na base de dados."})
AAdd(aHelp,{"The parameter MV_AGDENTR enabled, but "  ," the fields of the process are ","not created in the database."   })
AAdd(aHelp,{"El MV_AGDENTR parámetro está habilitado,"," pero los campos del proceso no","se crean en la base de datos."  })
PutHelp("PTMSA01401",aHelp[1],aHelp[2],aHelp[3],.F.)

aSolucao := {}
AAdd(aSolucao,{"Execute o UpDate do projeto!"          })
AAdd(aSolucao,{"Run the project UpDate!"               })
AAdd(aSolucao,{"Ejecute la actualización del proyecto!"})
PutHelp("STMSA01401",aSolucao[1],aSolucao[2],aSolucao[3],.F.)  

aHelp := {}
AAdd(aHelp,{"Essa função não está disponível" ,"para essa operação."})
AAdd(aHelp,{"Essa função não está disponível" ,"para essa operação."})
AAdd(aHelp,{"Essa função não está disponível" ,"para essa operação."})
PutHelp("PTMSA01402",aHelp[1],aHelp[2],aHelp[3],.F.)
                                                            
aHelp := {}
AAdd(aHelp,{"Permitido Cancelar apenas registros" ,"com status 'Ativo'"})
AAdd(aHelp,{"Permitido Cancelar apenas registros" ,"com status 'Ativo'"})
AAdd(aHelp,{"Permitido Cancelar apenas registros" ,"com status 'Ativo'"})
PutHelp("PTMSA01403",aHelp[1],aHelp[2],aHelp[3],.F.)   

aHelp := {}
AAdd(aHelp,{"Permitido Cancelamento " ,"apenas com histórico"})
AAdd(aHelp,{"Permitido Cancelamento " ,"apenas com histórico"})
AAdd(aHelp,{"Permitido Cancelamento " ,"apenas com histórico"})
PutHelp("PTMSA01404",aHelp[1],aHelp[2],aHelp[3],.F.)   

Return

//===========================================================================================================
/* Ajuste do grupo de perguntas SX1.
@author  	Jefferson / Rafael
@version 	P11 R11.8
@build		700121227P
@since 		30/07/2013
@return 	*/
//===========================================================================================================

Static Function AjustaSX1()
Local aArea	:= GetArea()
Local lRet 	:= .T.
Local nCount	:= 0 
Local aSx1 	:= {}
Local nTamFil	:= TamSX3( 'DTC_FILIAL')[1]
Local nTamCli	:= TamSX3( 'DTC_CLIREM')[1]
Local nTamLoj	:= TamSX3( 'DTC_LOJREM')[1]

SX1->( DbSetOrder( 1 ) )

Aadd( aSx1, { Padr( "TMSA014", Len(SX1->X1_GRUPO) ), Padr( "01", Len( SX1->X1_ORDEM) ), nTamFil, '033' } )
Aadd( aSx1, { Padr( "TMSA014", Len(SX1->X1_GRUPO) ), Padr( "02", Len( SX1->X1_ORDEM) ), nTamFil, '033' } )
Aadd( aSx1, { Padr( "TMSA014", Len(SX1->X1_GRUPO) ), Padr( "05", Len( SX1->X1_ORDEM) ), nTamCli, '001' } )
Aadd( aSx1, { Padr( "TMSA014", Len(SX1->X1_GRUPO) ), Padr( "06", Len( SX1->X1_ORDEM) ), nTamLoj, '002' } )
Aadd( aSx1, { Padr( "TMSA014", Len(SX1->X1_GRUPO) ), Padr( "07", Len( SX1->X1_ORDEM) ), nTamCli, '001' } )
Aadd( aSx1, { Padr( "TMSA014", Len(SX1->X1_GRUPO) ), Padr( "08", Len( SX1->X1_ORDEM) ), nTamLoj, '002' } )
Aadd( aSx1, { Padr( "TMSA014", Len(SX1->X1_GRUPO) ), Padr( "09", Len( SX1->X1_ORDEM) ), nTamCli, '001' } )
Aadd( aSx1, { Padr( "TMSA014", Len(SX1->X1_GRUPO) ), Padr( "10", Len( SX1->X1_ORDEM) ), nTamLoj, '002' } )
Aadd( aSx1, { Padr( "TMSA014", Len(SX1->X1_GRUPO) ), Padr( "11", Len( SX1->X1_ORDEM) ), nTamCli, '001' } )
Aadd( aSx1, { Padr( "TMSA014", Len(SX1->X1_GRUPO) ), Padr( "12", Len( SX1->X1_ORDEM) ), nTamLoj, '002' } )

For nCount:= 1 To Len( aSx1 )
	If SX1->( DbSeek( aSx1[ nCount, 1 ] + aSx1[ nCount, 2 ] ) ) .And. SX1->X1_TAMANHO <> aSx1[ nCount, 3 ] 
		RecLock( 'SX1', .F. )
			SX1->X1_TAMANHO 	:= aSx1[ nCount, 3 ]
			SX1->X1_GRPSXG	:= aSx1[ nCount, 4 ]
		SX1->( MsUnLock() )
	EndIf 
Next nCount

RestArea( aArea )
Return( lRet )
