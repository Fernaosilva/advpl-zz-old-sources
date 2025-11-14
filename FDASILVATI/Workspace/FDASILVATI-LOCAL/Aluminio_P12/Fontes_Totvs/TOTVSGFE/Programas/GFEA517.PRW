#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"             
#INCLUDE "GFEA517.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA517

Agendamento de entradas e saídas

@author Jorge Matos Valcanaia
@since 28/09/10
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFEA517()
	Private oBrowse

	If !GFEA510COMP()
		MsgStop( "Necessário aplicar o update U_GFE11I20 para utilizar o processo de pátios e portarias." )
		Return .F.
	EndIf

	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("GWV")			// Alias da tabela utilizada
	oBrowse:SetMenuDef("GFEA517")	// Nome do fonte onde esta a função MenuDef
	oBrowse:SetDescription(STR0001)	// "Agendamento de entradas e saídas"

	oBrowse:AddLegend("GWV_SIT=='1'", "GREEN" , "Aberto")
	oBrowse:AddLegend("GWV_SIT=='2'", "BLACK" , "Concluído")
	oBrowse:AddLegend("GWV_SIT=='3'", "RED"   , "Cancelado")
	
	oBrowse:Activate()                                                                             

Return(Nil)

//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}
Local aRotAdic := {}
//-------------------------------------------------------
// Adiciona botões do browse
//-------------------------------------------------------
ADD OPTION aRotina TITLE STR0002 ACTION "AxPesqui"        OPERATION 1 ACCESS 0 //"Pesquisar"
ADD OPTION aRotina TITLE STR0003 ACTION "VIEWDEF.GFEA517" OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE STR0004 ACTION "VIEWDEF.GFEA517" OPERATION 3 ACCESS 0 //"Incluir"
ADD OPTION aRotina TITLE STR0005 ACTION "VIEWDEF.GFEA517" OPERATION 4 ACCESS 0 //"Alterar"
ADD OPTION aRotina TITLE STR0006 ACTION "GFEA517ENV()"	  OPERATION 4 ACCESS 0 //"Enviar Email"
ADD OPTION aRotina TITLE STR0007 ACTION "GFEA517CAN()"    OPERATION 6 ACCESS 0 //"Cancelar"
ADD OPTION aRotina TITLE STR0008 ACTION "GFEA517EXC()"	  OPERATION 5 ACCESS 0 //"Excluir"
ADD OPTION aRotina TITLE STR0009 ACTION "GFEA517PAR()"    OPERATION 3 ACCESS 0 //"Parâmetros"
ADD OPTION aRotina TITLE "Confirmar" ACTION "GFEA517CON()" OPERATION 10 ACCESS 0 //"Confirmar"

If ExistBlock("GFEA5171")
	aRotAdic := ExecBlock("GFEA5171",.F.,.F.)
	If ValType(aRotAdic) == "A"
		AEval(aRotAdic, {|x| AAdd(aRotina ,x)})
	EndIf
EndIf
Return aRotina

//-------------------------------------------------------------------
Static Function ModelDef()
	Local oModel     := Nil
	Local oStructGWV := FWFormStruct(1,"GWV")
	Local oStructGWW := FWFormStruct(1,"GWW")
	Local oStructGWX := FWFormStruct(1,"GWX")
	Local oStructGX1 := FWFormStruct(1,"GX1")
	Local oStructGWZ := FWFormStruct(1,"GWZ")
	Local oStructGWY := FWFormStruct(1,"GWY")

	// cID     Identificador do modelo
	// bPre    Code-Block de pre-edição do formulário de edição. Indica se a edição esta liberada
	// bPost   Code-Block de validação do formulário de edição
	// bCommit Code-Block de persistência do formulário de edição
	// bCancel Code-Block de cancelamento do formulário de edição
	oModel := MPFormModel():New("GFEA517", /*bPre*/, {|oModel| GFEA517POS(oModel)}, /*bCommit*/, /*bCancel*/)
	
	// cId          Identificador do modelo
	// cOwner       Identificador superior do modelo
	// oModelStruct Objeto com  a estrutura de dados
	// bPre         Code-Block de pré-edição do formulário de edição. Indica se a edição esta liberada
	// bPost        Code-Block de validação do formulário de edição
	// bLoad        Code-Block de carga dos dados do formulário de edição
	oModel:AddFields("GFEA517_GWV", Nil, oStructGWV,/*bPre*/,/*bPost*/,/*bLoad*/)

	oModel:AddGrid("GFEA517_GWW","GFEA517_GWV",oStructGWW,/*bLinePre*/,{|oModel| GFEA517GWW(oModel)},/*bLinePost*/,/*bPre*/,/*bPost*/,/*bLoad*/)
	oModel:SetRelation("GFEA517_GWW",{{"GWW_FILIAL",'xFilial("GWW")'},{"GWW_NRAGEN","GWV_NRAGEN"}},"GWW_FILIAL+GWW_NRAGEN")
	oModel:SetPrimaryKey({"GWV_FILIAL","GWV_NRAGEN"})
	oModel:GetModel("GFEA517_GWW"):SetDelAllLine(.T.)
	oModel:GetModel("GFEA517_GWW"):SetUniqueLine({"GWW_FILIAL","GWW_NRAGEN","GWW_NRDC","GWW_CDTPDC","GWW_EMISDC","GWW_SERDC"})

	oModel:AddGrid("GFEA517_GWX","GFEA517_GWV",oStructGWX,/*bLinePre*/,/*bLinePost*/,/*bPre*/,/*bPost*/,/*bLoad*/)
	oModel:SetRelation("GFEA517_GWX",{{"GWX_FILIAL",'xFilial("GWX")'},{"GWX_NRAGEN","GWV_NRAGEN"}},"GWX_FILIAL+GWX_NRAGEN")
	oModel:SetPrimaryKey({"GWV_FILIAL","GWV_NRAGEN"})
	oModel:GetModel("GFEA517_GWX"):SetDelAllLine(.T.)
	oModel:GetModel("GFEA517_GWX"):SetUniqueLine({"GWX_FILIAL","GWX_NRAGEN","GWX_CDENDE"})

	oModel:AddGrid("GFEA517_GX1","GFEA517_GWV",oStructGX1,/*bLinePre*/,/*bLinePost*/,/*bPre*/,/*bPost*/,/*bLoad*/)
	oModel:SetRelation("GFEA517_GX1",{{"GX1_FILIAL",'xFilial("GX1")'},{"GX1_NRAGEN","GWV_NRAGEN"}},"GX1_FILIAL+GX1_NRAGEN")
	oModel:SetPrimaryKey({"GWV_FILIAL","GWV_NRAGEN"})
	oModel:GetModel("GFEA517_GX1"):SetDelAllLine(.T.)
	oModel:GetModel("GFEA517_GX1"):SetUniqueLine({"GX1_FILIAL","GX1_NRAGEN","GX1_CDMTR"})

	oModel:AddGrid("GFEA517_GWZ","GFEA517_GWV",oStructGWZ,/*bLinePre*/,/*bLinePost*/,/*bPre*/,/*bPost*/,/*bLoad*/)
	oModel:SetRelation("GFEA517_GWZ",{{"GWZ_FILIAL",'xFilial("GWZ")'},{"GWZ_NRAGEN","GWV_NRAGEN"}},"GWZ_FILIAL+GWZ_NRAGEN")
	oModel:SetPrimaryKey({"GWV_FILIAL","GWV_NRAGEN"})
	oModel:GetModel("GFEA517_GWZ"):SetDelAllLine(.T.)
	oModel:GetModel("GFEA517_GWZ"):SetUniqueLine({"GWZ_FILIAL","GWZ_NRAGEN","GWZ_CDVISI"})

	oModel:AddGrid("GFEA517_GWY","GFEA517_GWV",oStructGWY,/*bLinePre*/,/*bLinePost*/,/*bPre*/,/*bPost*/,/*bLoad*/)
	oModel:SetRelation("GFEA517_GWY",{{"GWY_FILIAL",'xFilial("GWY")'},{"GWY_NRAGEN","GWV_NRAGEN"}},"GWY_FILIAL+GWY_NRAGEN")
	oModel:SetPrimaryKey({"GWV_FILIAL","GWV_NRAGEN"})
	oModel:GetModel("GFEA517_GWY"):SetDelAllLine(.T.)
	oModel:GetModel("GFEA517_GWY"):SetUniqueLine({"GWY_FILIAL","GWY_NRAGEN","GWY_CDTPVC"})

	oModel:SetOptional("GFEA517_GWW", .T. )
	oModel:SetOptional("GFEA517_GWX", .T. )
	oModel:SetOptional("GFEA517_GX1", .T. )
	oModel:SetOptional("GFEA517_GWZ", .T. )
	oModel:SetOptional("GFEA517_GWY", .T. )

	oModel:setVldActivate({|oModel| GFEA517VLD(oModel)})

Return oModel

Static Function ViewDef()
	Local oModel := FWLoadModel("GFEA517")
	Local oView 
	Local oStructGWV := FWFormStruct(2,"GWV")
	Local oStructGWW := FWFormStruct(2,"GWW")   
	Local oStructGWX := FWFormStruct(2,"GWX")   
	Local oStructGX1 := FWFormStruct(2,"GX1") 
	Local oStructGWZ := FWFormStruct(2,"GWZ")
	Local oStructGWY := FWFormStruct(2,"GWY")
	
	oStructGWW:RemoveField( "GWW_FILIAL" )
	oStructGWW:RemoveField( "GWW_NRAGEN" )
	
	oStructGWX:RemoveField( "GWX_FILIAL" )
	oStructGWX:RemoveField( "GWX_NRAGEN" ) 
	
	oStructGX1:RemoveField( "GX1_FILIAL" )
	oStructGX1:RemoveField( "GX1_NRAGEN" )
	
	oStructGWZ:RemoveField( "GWZ_FILIAL" )
	oStructGWZ:RemoveField( "GWZ_NRAGEN" )
	
	oStructGWY:RemoveField( "GWY_FILIAL" )
	oStructGWY:RemoveField( "GWY_NRAGEN" )
	
	oView := FWFormView():New()
	oView:SetModel(oModel)
	oView:AddField( "GFEA517_GWV" ,oStructGWV ) 
	oView:AddGrid(  "GFEA517_GWW" ,oStructGWW )
	oView:AddGrid(  "GFEA517_GWX" ,oStructGWX )     
	oView:AddGrid(  "GFEA517_GX1" ,oStructGX1 )  
	oView:AddGrid(  "GFEA517_GWZ" ,oStructGWZ ) 
	oView:AddGrid(  "GFEA517_GWY" ,oStructGWY ) 
	
	oStructGWW:SetProperty( "GWW_NRDC", MVC_VIEW_LOOKUP, "GW1RID" )
	
	oView:CreateHorizontalBox( "MASTER" , 50 )
	oView:CreateHorizontalBox( "DETAIL" , 50 )
	
	oView:CreateFolder("IDFOLDER","DETAIL")
	oView:AddSheet("IDFOLDER","IDSHEET01",STR0010) //"Documentos de Carga"
	oView:AddSheet("IDFOLDER","IDSHEET02",STR0011) //"Endereços"
	oView:AddSheet("IDFOLDER","IDSHEET03",STR0012) //"Motoristas/Ajudantes"
	oView:AddSheet("IDFOLDER","IDSHEET04",STR0013) //"Visitantes"
	oView:AddSheet("IDFOLDER","IDSHEET05",STR0014) //"Tipos Veículos"
	
	oView:CreateHorizontalBox( "DETAILEND"  , 100,,,"IDFOLDER","IDSHEET02" )
	oView:CreateHorizontalBox( "DETAILMOT"  , 100,,,"IDFOLDER","IDSHEET03" )
	oView:CreateHorizontalBox( "DETAILVIS"  , 100,,,"IDFOLDER","IDSHEET04" )
	oView:CreateHorizontalBox( "DETAILTPV"  , 100,,,"IDFOLDER","IDSHEET05" )     
	
	oView:CreateVerticalBox( "EMBAIXOESQ", 90,,,"IDFOLDER","IDSHEET01"   )
	oView:CreateVerticalBox( "EMBAIXODIR", 10,,,"IDFOLDER","IDSHEET01"  )
	
	oView:SetOwnerView( "GFEA517_GWV" , "MASTER" ) 
	oView:SetOwnerView( "GFEA517_GWW" , "EMBAIXOESQ")  
	oView:SetOwnerView( "GFEA517_GWX" , "DETAILEND" )    
	oView:SetOwnerView( "GFEA517_GX1" , "DETAILMOT" )    
	oView:SetOwnerView( "GFEA517_GWZ" , "DETAILVIS" )    
	oView:SetOwnerView( "GFEA517_GWY" , "DETAILTPV" )                  
	
	oView:AddOtherObject("OTHER_PANEL", {|oPanel,oModel| GFEA517DOC(oPanel,oModel)})
	oView:SetOwnerView("OTHER_PANEL","EMBAIXODIR")     
 
Return oView                                   

Function GFEA517CAN()
	Local oDlg
	Local oGet     
	Local cMovCan
	
	If GWV->GWV_SIT == "3"
		Help( ,, 'HELP',,"Agendamento já cancelado!", 1, 0) 
		Return .F.
	EndIf 
	
	DEFINE MSDIALOG oDlg TITLE STR0015 From 4,0 To 18,61 OF oMainWnd //"Motivo Cancelamento"
	@ 08,08  SAY STR0016 SIZE 70,7 PIXEL OF oDlg //"Agendamento:"
   	@ 05,52  MSGET GWV->GWV_NRAGEN Picture "@!" Of oDlg Pixel

	    oTMultiget1 := TMultiget():New(22,09,{|u| If(Pcount()>0,cMovCan:=u,cMovCan)},;
	                           oDlg,225,60,,,,,,.T.)
	
		oButtonOK   := tButton():New(89,9,'OK',oDlg,{|| if(GFEA517OK(cMovCan),oDlg:End(),NIL)},30,10,,,,.T.)
		oButtonCanc := tButton():New(89,45,STR0017,oDlg,{||(oDlg:End())},30,10,,,,.T.) //"Cancelar"
			
	ACTIVATE MSDIALOG oDlg
	
Return .T.          

Function GFEA517OK(cMovCan)
	
	If GetMv('MV_MOTCAN') $ "1;S" .And. Empty(cMovCan)
		Help( ,, 'HELP',,STR0018, 1, 0) //"Motivo para o cancelamento deve ser informado."
		Return .F.	
	EndIf
	
	RecLock("GWV",.F.) 
		GWV->GWV_SIT    := "3"
		GWV->GWV_MOTCAN := cMovCan
		GWV->GWV_USUCAN := cUserName
	MsUnLock("GWV")                   
	
Return .T.

Function GFEA517PAR()   
	Local cFiltro
	Local cAgen := ""
	Local aArea := GWV->( GetArea() )
	
	If !Pergunte("GFEA517",.T.)
		Return .F.
	Else
		dbSelectArea("GWV")
		GWV->( dbSetOrder(1) )
		GWV->( dbSeek(xFilial("GWV")) )
		While !GWV->( Eof() ) .And. GWV->GWV_FILIAL == xFilial("GWV")
			
			If	(GWV->GWV_NRAGEN >= MV_PAR01 .And. GWV->GWV_NRAGEN <= MV_PAR02) .And.;
				(GWV->GWV_CDEMIT >= MV_PAR03 .And. GWV->GWV_CDEMIT <= MV_PAR04) .And.;
				(GWV->GWV_CDOPER >= MV_PAR05 .And. GWV->GWV_CDOPER <= MV_PAR06) .And.;
				(GWV->GWV_DTAGEN >= MV_PAR07 .And. GWV->GWV_DTAGEN <= MV_PAR08) .And.;
				(GWV->GWV_HRAGEN >= MV_PAR09 .And. GWV->GWV_HRAGEN <= MV_PAR10)
			
				dbSelectArea("GWW")
				GWW->( dbSetOrder(1) )
				If GWW->( dbSeek(xFilial("GWW") + GWV->GWV_NRAGEN) )
					While !GWW->( Eof() ) .And. GWW->GWW_FILIAL == xFilial("GWW") .And. GWW->GWW_NRAGEN == GWV->GWV_NRAGEN
						If If(!Empty(MV_PAR11), 	GWW->GWW_NRDC >= MV_PAR11, .T.) .And. If(!Empty(MV_PAR12), GWW->GWW_NRDC <= MV_PAR12, .T.)
							If !(GWV->GWV_NRAGEN $ cAgen)
								cAgen += GWV->GWV_NRAGEN+";"
							EndIf
						EndIf
	
						GWW->( dbSkip() )
					EndDo
				Else
					If Empty(MV_PAR11)
						If !(GWV->GWV_NRAGEN $ cAgen )
							cAgen += GWV->GWV_NRAGEN+";"
						EndIf
					EndIf
				EndIf
				
			EndIf
			
			GWV->( dbSkip() )
		EndDo	
		
		RestArea(aArea)
	
		cFiltro := " GWV_NRAGEN $ '" + cAgen + "'"
		
		oBrowse:SetFilterDefault(cFiltro)
		oBrowse:Refresh()
	EndIf

Return .T.                         

Function GFEA517EXC()               
	lRet := .T.
	 
	If GWV->GWV_SIT == "1"    
		FWExecView("",'GFEA517',5,,{||.T.})      
	Else  
		Help( ,, 'HELP',,STR0019, 1, 0) //"Apenas agendamentos com o status aberto podem ser excluídos."
		lRet := .F.
	Endif
Return lRet                                               

Function GFEA517TP()
	Local cRetorno := "1"                                                         	
	dbSelectArea("GU3")
	dbSetOrder(1)
	
	If dbSeek(xFilial("GU3")+FwFldGet("GWV_CDEMIT"))
		If GU3->GU3_TRANSP == "1"
			cRetorno := "1"
		ElseIf GU3->GU3_CLIEN == "1"
			cRetorno := "2"
		ElseIf GU3->GU3_FORN == "1"
			cRetorno := "3"
		ElseIf GU3->GU3_AUTON == "1"
			cRetorno := "4"
		EndIf		
	EndIf
	
Return cRetorno                           

Function GFEA517GWW(oModel)
	Local lRet 	  := .T.
	Local nLine 	  := oModel:getLine()   
	Local aAreaGWW  := GWW->( GetArea() )   
	Local aAreaGW1  := GW1->( GetArea() )
	Local aAreaGWV  := GWV->( GetArea() )
	Local lRoman 	  := GetMV("MV_GFEPP04")
	Local cNRROM	  := ""
	Local nI		  := 0
	Local aAreaGXA  := GXA->( GetArea() )
	Local aAreaGX3  := GX3->( GetArea() )
	Local cChaveGWW := FwFldGet("GWW_CDTPDC",nLine)+FwFldGet("GWW_EMISDC",nLine)+FwFldGet("GWW_SERDC",nLine)+FwFldGet("GWW_NRDC",nLine)
	
  //Valida se o Número do Documento de Carga é valido na troca de linha
	dbSelectArea("GW1")
	dbSetOrder(8)
	If !dbSeek(xFilial("GW1")+FwFldGet("GWW_NRDC",nLine))
		Help( ,, 'HELP',, STR0020, 1, 0) //"Número do Documento de Carga inexistente"
		lRet :=  .F.
	Endif

	If lRet
		//Valida se o Tipo de Documento para o Documento de Carga é valido na troca de linha
		dbSelectArea("GV5")
		dbSetOrder(1)
		If !dbSeek(xFilial("GV5")+FwFldGet("GWW_CDTPDC",nLine))
			Help( ,, 'HELP',, STR0021, 1, 0) //"Tipo de Documento de Carga Invalido"
			lRet := .F.
		EndIf
	EndIf
	
	If lRet
		//Valida se o Emissor do Documento de Carga é valido na troca de linha
		dbSelectArea("GU3")
		dbSetOrder(1)
		If !dbSeek(xFilial("GU3")+FwFldGet("GWW_EMISDC",nLine))
			Help( ,, 'HELP',, STR0022, 1, 0) //"Emitente Informando não existe"
			lRet := .F.                                                      
		EndIf
	EndIf
	
	If lRet
		dbSelectArea("GW1")
		dbSetOrder(1)
		If !dbSeek(xFilial("GW1")+FwFldGet("GWW_CDTPDC",nLine)+FwFldGet("GWW_EMISDC",nLine)+FwFldGet("GWW_SERDC",nLine)+FwFldGet("GWW_NRDC",nLine))
			Help( ,, 'HELP',, STR0023, 1, 0) //"Série do Documento de Carga não existe"
			lRet := .F.                                               
		Else
			If Empty(GW1->GW1_NRROM)
				Help( ,, 'HELP',, STR0024, 1, 0) //"Documento de Carga não está vinculado a um romaneio"
				lRet := .F.
			Else
				dbSelectArea("GWN")
				GWN->(  dbSetOrder(1) )
				If GWN->( dbSeek(xFilial("GWN")+GW1->GW1_NRROM) )
					cNRROM := GW1->GW1_NRROM
					If !(GWN->GWN_SIT $ '3;4')              
						Help( ,, 'HELP',, STR0025, 1, 0) //"Documento de carga deve estar vinculado a um romaneio que esteja 'Liberado' ou 'Embarcado'"
						lRet := .F.                                               										
					Endif
				Else
					Help( ,, 'HELP',, "Romaneio do documento de carga não existe", 1, 0)
					lRet := .F.
				Endif
			Endif
		EndIf 
	EndIf
	
	If lRet
		dbSelectArea("GWW") 
		GWW->( dbSetOrder(2) )
		If GWW->( dbSeek(xFilial("GWW")+FwFldGet("GWW_CDTPDC",nLine)+FwFldGet("GWW_EMISDC",nLine)+FwFldGet("GWW_SERDC",nLine)+FwFldGet("GWW_NRDC",nLine)) )
			dbSelectArea("GWV")
			GWV->( dbSetOrder(1) )
			If GWV->( dbSeek(xFilial("GWV") + GWW->GWW_NRAGEN) )
				If GWV->GWV_SIT != "3"
					Help( ,, 'HELP',, STR0026, 1, 0) //"Documento de carga já esta vinculado a outro agendamento"
					RestArea(aAreaGWV)
					lRet := .F.
				EndIf			
			EndIf	
		EndIf
	EndIf
	
	dbSelectArea("GXA") 
	GXA->( dbSetOrder(2) )
	dbSelectArea("GX3") 
	GX3->( dbSetOrder(1) )
	If GXA->(dbSeek(xFilial("GXA")+cChaveGWW))
		While !GXA->(Eof()) .And. xFilial("GXA")+cChaveGWW == GXA->(GXA_FILIAL+GXA_CDTPDC+GXA_EMISDC+GXA_SERDC+GXA_NRDC) .And. GX3->(dbSeek(GXA->(GXA_FILIAL+GXA_NRMOV)))
			If GX3->GX3_SIT != "5"
				Help( ,, 'HELP',, "Documento de carga já esta vinculado a outra movimentação", 1, 0)
				RestArea(aAreaGXA)
				RestArea(aAreaGX3)
				lRet := .F.
			EndIf 
			GXA->(dbSkip())
		EndDo
	EndIf

	// valida o parâmetro "Permite relacionar mais de 1 romaneio nas movimentações" - .
	If lRet .And. !lRoman
		If oModel:GetQtdLine() > 1
			For nI := 1 To oModel:GetQtdLine()
				oModel:GoLine( nI )

				If !oModel:IsDeleted()
					dbSelectArea("GW1")
					GW1->( dbSetOrder(1) )
					If GW1->( dbSeek(xFilial("GW1")+FwFldGet("GWW_CDTPDC")+FwFldGet("GWW_EMISDC")+FwFldGet("GWW_SERDC")+FwFldGet("GWW_NRDC")) )
						If GW1->GW1_NRROM != cNRROM
							// mais de 1 romaneio
							Help( ,, 'HELP',, "Não podem ser informados documentos de carga de diferentes romaneios.", 1, 0)
							lRet := .F.
						EndIf
					EndIf			
				EndIf		
			Next nI
			oModel:GoLine( nLine )
		EndIf
	EndIf
	
	RestArea(aAreaGWV)
	RestArea(aAreaGW1)
	RestArea(aAreaGWW)
	RestArea(aAreaGXA)
	RestArea(aAreaGX3)
Return lRet                        

Function GFEA517GWX()

	GVD->(DbSetOrder(1))
	If GVD->(DbSeek(xFilial("GVD")+M->GWX_CDENDE))
		If GVD->GVD_SIT <> "1"
			Help( ,, 'HELP',, STR0027, 1, 0) // "O endereço informado está com situação igual a 'Inativo'"
			Return .F.
		EndIf
	EndIf
	
Return .T.

//----------------------------------------------------

Function GFEA517Cpo(nTpEmit)
	Local cCampo  := ReadVar()
	Local cCdEmit := PadR(&cCampo,TamSX3("GVM_CDEMIT")[1])
	Local cTpEmit := AllTrim(Str(nTpEmit))
	Local cMsg    := ""

	// O Emitente deve ser Transportador ou Autônomo
	If nTpEmit == 1
		GU3->(DbSetOrder(1))
		If GU3->(DbSeek(xFilial('GU3')+cCdEmit))
			If GU3->GU3_SIT != "1"
				Help( ,, 'HELP',, "Emitente não está ativo.", 1, 0)
				Return .F.
			ElseIf GU3->GU3_TRANSP == "2" .And. GU3->GU3_AUTON == "2"
				Help( ,, 'HELP',, "Emitente não é transportador.", 1, 0)
				Return .F.
			EndIf
		EndIf
	EndIf

	// Verifica se existe algum tipo de restrição cadastrado para o emitente
	GVM->(DbSetOrder(1))
	If GVM->(DbSeek(xFilial("GVM")+cTpEmit+cCdEmit)) .And.;
	   dDataBase >= GVM->GVM_DTINRE .And. Iif(!Empty(GVM->GVM_DTFIRE), dDataBase <= GVM->GVM_DTFIRE , .T.)

		If GVM->GVM_IDBLOQ == "1"
			// Emitente#Motorista/Ajudante#Visitante está bloqueado no cadastro de restrições,
			// portanto, não pode ser incluído em Agendamentos ou Movimentações.
			// Motivo:
			// ##########
			cMsg := Iif(nTpEmit==1,STR0049,Iif(nTpEmit==2,STR0028,STR0051)) + CRLF + CRLF
			cMsg += STR0056 + CRLF
			cMsg += AllTrim(GVM->GVM_RESTRI)
			Help(,,"HELP",,cMsg,1,0)
			Return .F.
		Else
			// Emitente#Motorista/Ajudante#Visitante está cadastrado no programa de restrições.
			// Motivo:
			// ##########
			cMsg := Iif(nTpEmit==1,STR0050,Iif(nTpEmit==2,STR0029,STR0052)) + CRLF + CRLF
			cMsg += STR0056 + CRLF
			cMsg += AllTrim(GVM->GVM_RESTRI)
			MsgAlert(cMsg,STR0030)
		EndIf

	EndIf

Return .T.

Function GFEA517CON()
	Local dData := dDataBase
	Local cHora := Space(TamSX3("GWV_HRCONF")[1])
	
	If GWV->GWV_IDENVI == '1' // Se enviou o e-mail
		If AllTrim(cValToChar(GWV->GWV_DTCONF)) == "//" .Or. AllTrim(GWV->GWV_HRCONF) == ""		
			DEFINE MSDIALOG oDlg TITLE "Confirmar" From 4,0 To 09,36 OF oMainWnd
		
				@ 5, 16 Say "Data" OF oDlg Pixel
				@ 5, 76 Say "Hora" OF oDlg Pixel
				
				oData := TGet():New(04,30,bSETGET(dData),oDlg,45,09,"",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,'dData',,,,.T.)
				oHora := TGet():New(04,90,bSETGET(cHora),oDlg,10,09,"@R 99:99",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,'cHora',,,,)
				
				oButtonOK   := tButton():New(19,30,'OK',oDlg,{|| GFEA517CDT(dData,cHora) },40,10,,,,.T.)
				oButtonCanc := tButton():New(19,75,STR0007,oDlg,{||(oDlg:End())},40,10,,,,.T.)
				
			ACTIVATE MSDIALOG oDlg
		Else
			MsgAlert('Este agendamento já foi confirmado.','Atenção')
		EndIf
	Else
		MsgAlert('Necessário enviar e-mail para poder confirmar um agendamento.','Atenção')
	EndIf

Return

Function GFEA517CDT(dData,cHora)
	If AllTrim(cValToChar(dData)) == "//" .Or. AllTrim(cHora) == ""
		MsgAlert('Campo Data e Hora devem ser informados.','Atenção')
	Else
		RecLock("GWV",.F.)
			GWV->GWV_DTCONF := dData
			GWV->GWV_HRCONF := cHora
			GWV->GWV_IDCONF := "1"
		MsUnlock("GWV")
		
		oDlg:End()
		
		MsgAlert('Confirmação realizada com sucesso.','Aviso')
	EndIf
Return 

//----------------------------------------------------

Function GFEA517POS(oModel)
	Local nI        := 0
	Local nLineaUX  := 0   
	Local nPesoIten := 0     
	Local nPesoVeic := 0        
	Local lIten     := .F. 
	Local lVeic     := .F.    
	Local nOpc      := (oModel:GetOperation())

	If nOpc == MODEL_OPERATION_UPDATE 
		If FwFldGet("GWV_IDCONF") == "1"
			If Empty(FwFldGet("GWV_DTCONF")) .Or. Empty(FwFldGet("GWV_HRCONF"))
				Help( ,, 'HELP',, STR0031, 1, 0) //"Deve-se ser informados a Data e a Hora da confirmação."
				Return .F.
			Endif 
		Endif 
	Endif
	
	If nOpc == MODEL_OPERATION_DELETE
		DelTabFilho("GWW", oModel)
		DelTabFilho("GWX", oModel)
		DelTabFilho("GX1", oModel)
		DelTabFilho("GWZ", oModel)
		DelTabFilho("GWY", oModel)
	Else

		oModelGWW := oModel:GetModel( "GFEA517_GWW" )
		nLineaUX  := oModelGWW:nLine
		For nI := 1 To oModelGWW:GetQtdLine()
			oModelGWW:GoLine( nI )

			If !oModelGWW:IsDeleted()  		   
				dbSelectArea("GW1")
				GW1->( dbSetOrder(1) )
				If GW1->( dbSeek(xFilial("GW1")+FwFldGet("GWW_CDTPDC")+FwFldGet("GWW_EMISDC")+FwFldGet("GWW_SERDC")+FwFldGet("GWW_NRDC")) )
					dbSelectArea("GW8")
					GW8->( dbSetOrder(1) )
					GW8->( dbSeek(xFilial("GW8")+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC) )
					While GW8->( !Eof() )  .And. xFilial("GW8") == GW8->GW8_FILIAL .And. GW8->GW8_CDTPDC == GW1->GW1_CDTPDC .And. GW8->GW8_EMISDC == GW1->GW1_EMISDC .And. GW8->GW8_SERDC == GW1->GW1_SERDC .And. GW8->GW8_NRDC == GW1->GW1_NRDC
						If GW8->GW8_PESOR >= GW8->GW8_PESOC
							nPesoIten += GW8->GW8_PESOR
						ElseIf GW8->GW8_PESOR <= GW8->GW8_PESOC
							nPesoIten += GW8->GW8_PESOC
						Endif                           
						lIten := .T. 
										
						GW8->( dbSkip() )
					EndDo
				EndIf			
			EndIf						
		Next
		oModelGWW:GoLine( nLineaUX )   	

		oModelGWY := oModel:GetModel( "GFEA517_GWY" )
		nLineaUX  := oModelGWY:nLine
		For nI := 1 To oModelGWY:GetQtdLine()
			oModelGWY:GoLine( nI )

			If !oModelGWY:IsDeleted() 
				If !Empty(FwFldGet("GWY_CDTPVC"))
					dbSelectArea("GV3")
					dbSetOrder(1)
					If dbSeek(xFilial("GV3")+FwFldGet("GWY_CDTPVC"))
						nPesoVeic += GV3_CARGUT
						lVeic     := .T. 
					Endif
				Endif
			EndIf
						
		Next
		oModelGWY:GoLine( nLineaUX )    
	
		If lIten .And. lVeic
			If nPesoIten > nPesoVeic
				Help( ,, 'HELP',, STR0032 + Alltrim(STR(nPesoIten)) + STR0033 + AllTrim(STR(nPesoVeic)) + "", 1, 0) //"O peso dos itens somados ultrapassou a capacidade do veiculo informado. Peso Itens: " ###	" <> Carga Util Veiculo : "
				Return .F.
			EndIf
		Endif

		If AllTrim(Posicione("GVI",1,xFilial("GVI") + FwFldGet("GWV_CDOPER") + FwFldGet("GWV_SEQ"),"GVI_CDOPER")) == ""
			Help( ,, 'HELP',, "Configuração da Operação não cadastrada.", 1, 0)
			Return .F.
		EndIf

	EndIf

Return .T.

Function GFEA517ENV()
	Local cPara
	Local cAssunto 
	Local cMensagem                   
	Local dData   
	Local cHora	
	
	If GWV->GWV_SIT $ "2;3"
		MsgAlert('Envio de E-mail não pode ser realizado, agendamento deve estar aberto.','Aviso')
		Return .F. 
	Endif
	
	If GWV->GWV_IDENVI <> "1"
		dData := Substring(DTOS(GWV->GWV_DTAGEN),7,2)
		dData += "/" + Substring(DTOS(GWV->GWV_DTAGEN),5,2)
		dData += "/" + Substring(DTOS(GWV->GWV_DTAGEN),1,4)
		 
		cHora := Substring(GWV->GWV_HRAGEN,1,2)
		cHora += ":" + Substring(GWV->GWV_HRAGEN,3,2)
		
		cPara := Posicione("GU3",1,xFilial("GU3")+GWV->GWV_CDEMIT,"GU3_EMAIL") 

		If Empty(cPara)
			Help( ,, 'HELP',, STR0034 + Alltrim(GWV->GWV_CDEMIT) + STR0035, 1, 0) //"Emitente " ### " não possui email cadastrado"
			Return .F.   		
		Endif
		
		cAssunto  := STR0036 //"Confirmação de Agendamento"
		cMensagem := STR0037 + GWV->GWV_NRAGEN + STR0038 + GWV->GWV_CDEMIT + STR0039 + GWV->GWV_CDOPER + " " //"O Agendamento nr " ### ", do Emitente " ### ", da operação "
		cMensagem += StrTran(STR0040,"[id_type]",{STR0053, STR0054}[Val(GWV->GWV_IDTIPO)]) + dData + STR0041 + cHora + STR0042 //"Tipo [id_tipo], para o dia " ### "Esporádico" ### "Recorrente" ###" às " ### " está programado para ser realizado. "
		cMensagem += STR0043 + CRLF + CRLF + CRLF //"Favor confirmar esta operação. Caso haja algum problema ou divergência, favor entrar em contato."
		cMensagem += STR0044 //"Obrigado"
	    
		If GFEEnvMail(cPara,cAssunto,cMensagem, .T.)
			RecLock("GWV",.F.)
			GWV_IDENVI := "1"
			GWV_DTENVI := DDATABASE
			GWV_HRENVI := TIME()
			MsUnLock("GWV")
			MsgAlert('Envio de E-mail realizado com sucesso.','Aviso')
		EndIf
	Else
		Help( ,, 'HELP',, STR0045, 1, 0) //"Agendamento já foi enviado por email"
		Return .F.
	EndIf

Return    

Static Function GFEA517DOC(oPanel,oView)
	Local lOk := .F.

	//@ nLinha,nColuna BUTTON cTexto SIZE nLargura,nAltura UNIDADE OF oObjetoRef ACTION AÇÃO
	@ 10, 10 Button STR0046 Size 36, 13 Message STR0047 Pixel Action GFEA517CRG(FwFldGet("GWW_CDTPDC",1),FwFldGet("GWW_EMISDC",1),FwFldGet("GWW_SERDC",1),FwFldGet("GWW_NRDC",1)) of oPanel //"Doc.Relac." ### "Documentos Relacionados"

Return .T.

Static Function GFEA517CRG(cCdTpDc,cEmisDc,cSerDc,nNrdoc)
	Local aAreaGW1
	Local oModelGWV := FWMODELACTIVE()
	Local oModelGWW := oModelGWV:GetModel("GFEA517_GWW")
	Local nI        := 0
	Local nLineaUX  := 0
	Local oView     := FWViewActive()
	Local lExist    := .F.
	Local nLine 	  := oModelGWW:nLine


	If AllTrim( FwFldGet("GWV_NRROM") ) == ""

		dbSelectArea("GW1")
		GW1->( dbSetOrder(1) )
		If GW1->( dbSeek(xFilial("GW1")+cCdTpDc+cEmisDc+cSerDc+nNrdoc) )
			dbSelectArea("GWN")
			GWN->( dbSetOrder(1) )
			If GWN->( dbSeek(xFilial("GWN")+GW1->GW1_NRROM))
			
				aAreaGW1 := GW1->(GetArea())
					dbSelectArea("GW1")
					GW1->( dbSetOrder(9) )
					GW1->( dbSeek(xFilial("GW1")+GWN->GWN_NRROM))
					While GW1->( !Eof() ) .And. xFilial("GW1") == GW1->GW1_FILIAL .And. GW1->GW1_NRROM == GWN->GWN_NRROM
						lExist := .F.

						nLineaUX := oModelGWW:nLine
						For nI := 1 To oModelGWW:GetQtdLine()
							oModelGWW:GoLine(nI)
							If !oModelGWW:IsDeleted()
								If FwFldGet("GWW_CDTPDC") == GW1->GW1_CDTPDC .And. FwFldGet("GWW_EMISDC") == GW1->GW1_EMISDC .And. FwFldGet("GWW_SERDC") == GW1->GW1_SERDC .And. FwFldGet("GWW_NRDC") == GW1->GW1_NRDC
									lExist := .T.  
									Exit
							   	EndIf
							EndIf
						Next
						oModelGWW:GoLine( nLineaUX )
	
						If !lExist 
							If !oModelGWW:IsEmpty() 
								oModelGWW:AddLine()
							EndIf
							oModelGWW:SetValue('GWW_CDTPDC',	GW1->GW1_CDTPDC)
							oModelGWW:SetValue('GWW_EMISDC',	GW1->GW1_EMISDC)
							oModelGWW:SetValue('GWW_SERDC',		GW1->GW1_SERDC)
							oModelGWW:SetValue('GWW_NRDC',		GW1->GW1_NRDC)
							If !oModelGWW:VldLineData()
								Help(,,'HELP',,GW1->GW1_NRDC + ": " + oModelGWV:Geterrormessage(.T.)[6],1,0)
								Exit
							EndIf
						EndIf
						
						GW1->( dbSkip() )
					EndDo
			
				RestArea(aAreaGW1)
						                  
			EndIf
		EndIf

	Else

		// Busca de Romaneios
		dbSelectArea("GW1")
		GW1->( dbSetOrder(9) )
		GW1->( dbSeek( xFilial("GW1") + FwFldGet("GWV_NRROM") ) )
		While GW1->( !Eof() ) .And. xFilial("GW1") == GW1->GW1_FILIAL .And. GW1->GW1_NRROM == FwFldGet("GWV_NRROM") 

			lExist := .F.

			nLineaUX := oModelGWW:nLine
			For nI := 1 To oModelGWW:GetQtdLine()
				oModelGWW:GoLine(nI)
				If !oModelGWW:IsDeleted()
					If FwFldGet("GWW_CDTPDC") == GW1->GW1_CDTPDC .And. FwFldGet("GWW_EMISDC") == GW1->GW1_EMISDC .And. FwFldGet("GWW_SERDC") == GW1->GW1_SERDC .And. FwFldGet("GWW_NRDC") == GW1->GW1_NRDC
						lExist := .T.  
						Exit
				   	EndIf
				EndIf
			Next
			oModelGWW:GoLine( nLineaUX )

			If !lExist
				If !oModelGWW:IsEmpty()
					oModelGWW:AddLine()
				EndIf
				oModelGWW:SetValue('GWW_CDTPDC',	GW1->GW1_CDTPDC)
				oModelGWW:SetValue('GWW_EMISDC',	GW1->GW1_EMISDC)
				oModelGWW:SetValue('GWW_SERDC',		GW1->GW1_SERDC)
				oModelGWW:SetValue('GWW_NRDC',		GW1->GW1_NRDC)
				If !oModelGWW:VldLineData()
					Help(,,'HELP',,GW1->GW1_NRDC + ": " + oModelGWV:GetErrorMessage(.T.)[6],1,0)
					Exit
				EndIf
			EndIf

			GW1->( dbSkip() )
		EndDo

	EndIf

	oModelGWW:GoLine( nLine )
	
	oView:Refresh()                                                                                                   

Return .T.     

//------------------------------------

Function GFEA517VLD(oModel)
	Local nOp := oModel:GetOperation()
	
	If nOp == MODEL_OPERATION_UPDATE
		If GWV->GWV_SIT $ "2;3"
			Help( ,, 'HELP',, STR0055, 1, 0) //"Só pode ser alterado um agendamento com status 'Aberto'."
			Return .F.
		EndIf
	EndIf

Return .T.

Static Function DelTabFilho(cTab, oModel)
	dbSelectArea(cTab)
	dbSetOrder(1)
	dbSeek(xFilial(cTab)+oModel:getValue("GFEA517_GWV","GWV_NRAGEN"))
	While !Eof().AND.;
		&(cTab + "->" + cTab + "_FILIAL") == xFilial("GWV").AND.;
		&(cTab + "->" + cTab + "_NRAGEN") == oModel:getValue("GFEA517_GWV","GWV_NRAGEN")
		RecLock(cTab,.F.)
			dbDelete()
		MsUnlock(cTab)
	
		dbSelectArea(cTab)
		dbSkip()
	EndDo

Return .T.