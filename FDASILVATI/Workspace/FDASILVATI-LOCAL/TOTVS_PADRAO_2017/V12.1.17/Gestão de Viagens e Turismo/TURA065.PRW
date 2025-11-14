#INCLUDE "TURA065.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

Static cOpt065  := ""
Static cCliPsq  := Space(TamSx3('G9I_CLIENT')[1])
Static cLjPsq   := Space(TamSx3('G9I_LOJA'  )[1])
Static cFFatPsq := Space(TamSx3('G9J_FILFAT')[1])
Static cPfxPsq  := Space(TamSx3('G9J_PREFIX')[1])

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA065()

CONTROLE DE PROTOCOLOS - SIGATUR

@sample 	TURA085()
@return                             
@author  	ServiÃ§os
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Function TURA065()

Local oBrowse	:= Nil

cOpt065 := "" 
//================
// Cria o Browse 
//================
dbSelectArea("G84")
dbSelectArea("G9I")
dbSelectArea("G9J")

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('G9I')
oBrowse:SetMenudef('TURA065')
oBrowse:SetDescription(STR0001) //"Controle de Protocolos"
oBrowse:SetUseCaseFilter(.T.)
oBrowse:AddLegend('G9I_STATUS == "1"',"BR_BRANCO"  ,STR0002) //'Aberto'
oBrowse:AddLegend('G9I_STATUS == "2"',"BR_AMARELO" ,STR0003) //'Conferido'
oBrowse:AddLegend('G9I_STATUS == "3"',"BR_LARANJA" ,STR0004) //'Enviado'
oBrowse:AddLegend('G9I_STATUS == "4" .And. !G9I_MOTIVO $ "1|3" ',"BR_VERMELHO",STR0005) //'Finalizado com Ressalva'
oBrowse:AddLegend('G9I_STATUS == "4" .And.  G9I_MOTIVO $ "1|3" ',"BR_VERDE"   ,STR0006) //'Finalizado sem Ressalva'

oBrowse:Activate()

cOpt065 := ""

Return(.T.)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Menudef
	Criacao do MenuDef

@sample 	Menudef() 
@param		Nenhum
@return	 	aMenu, Array, Opção para seleção no Menu
@since		10/06/2015       
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function Menudef()

aRotina := {}

AAdd(aRotina,{STR0007,'TURA065ATU("PESQUISAR")' ,0, 1,0,.T.}) // "Pesquisar"
AAdd(aRotina,{STR0008,'TURA065ATU("VISUALIZAR")',0, 2,0,.T.}) // "Visualizar"
AAdd(aRotina,{STR0009,'TURA065ATU("INCLUIR")'   ,0, 3,0,.T.}) // "Incluir"
AAdd(aRotina,{STR0010,'TURA065ATU("ALTERAR")'   ,0, 4,0,.T.}) // "Altrar"
AAdd(aRotina,{STR0011,'TURA065ATU("EXCLUIR")'   ,0, 5,0,.T.}) // "Excluir"
AAdd(aRotina,{STR0012,'TURA065ATU("CONFERIR")'  ,0, 4,0,.T.}) // "Conferir"
AAdd(aRotina,{STR0013,'TURA065ATU("ENVIAR")'    ,0, 4,0,.T.}) // "Enviar"
AAdd(aRotina,{STR0014,'TURA065ATU("FINALIZAR")' ,0, 4,0,.T.}) // "Finalizar"
AAdd(aRotina,{STR0015,'TURA065ATU("ESTORNAR")'  ,0, 4,0,.T.}) // "Estornar"
AAdd(aRotina,{STR0016,'TURA065PTC()'            ,0,10,0,.T.}) // "Protocolo"
AAdd(aRotina,{STR0017,'TURA065ETQ()'            ,0,11,0,.T.}) // "Etiquetas"

Return (aRotina)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA065ATU()

Chamada das funções do programa a partir do menu

@sample 	TURA065()
@return     oModel                       
@author  	ServiÃ§os
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Function TURA065ATU(cOpt)

Local aAreaG9I := G9I->(GetArea())
Local aAreaG9J := G9J->(GetArea())
Local nLinAtu  := 0
Local nX       := 0
Local cCodPsq  := Space(TamSx3('G9I_CODIGO')[1])
Local cBarPsqP := Space(TamSx3('G9I_CODIGO')[1])
Local cBarPsqF := Space((TamSx3('G9J_FILIAL')[1] * 3) + (TamSx3('G9J_PREFIX')[1] * 3) + TamSx3('G9J_FATURA')[1])
Local cFatPsq  := Space(TamSx3('G9J_FATURA')[1])
Local cCodigo  := ""
Local cNReduz  := Space(TamSx3('A1_NOME'   )[1])
Local lRet     := .T.
Local bOk      := {|| lRet := .T.} 
Local aEnbBtn  := {{.F.,Nil}, {.F.,Nil}, {.F.,Nil}, {.F.,Nil}, {.F.,Nil}, {.F.,Nil}, {.T.,STR0018}, {.T.,STR0019}, {.T.,Nil}, {.F.,Nil}, {.F.,Nil}, {.F.,Nil}, {.F.,Nil}, {.F.,Nil}}   // "Confirmar"   "Fechar"

cCliPsq  := Space(TamSx3('G9I_CLIENT')[1])
cLjPsq   := Space(TamSx3('G9I_LOJA'  )[1])
cFFatPsq := Space(TamSx3('G9J_FILFAT')[1])
cPfxPsq  := Space(TamSx3('G9J_PREFIX')[1])

dbSelectArea("G9I")
cOpt065 := cOpt

TxSetFilAnt(cFilAnt)

If cOpt == "PESQUISAR"

	G9J->(dbGoTop())
	G9I->(dbGoTop())

	If AVISO(STR0007, STR0026, { STR0016 , STR0027 }, 1) == 1 //"Pesquisar"#"Selecione a pesquisa desejada"#"Protocolo"#"Fatura"

		Define MsDialog oDlg TITLE STR0041 FROM 000, 000 To 090,320 Pixel		// "Pesquisa por PROTOCOLO"  
	
		@ 003,005 SAY STR0016 OF oDlg PIXEL SIZE oDlg:nClientWidth/2-85,10		// "Protocolo"  
		@ 012,005 MSGET cCodPsq OF oDlg PICTURE "@!" PIXEL SIZE 040,010
	
		@ 014,050 SAY STR0037 OF oDlg PIXEL SIZE oDlg:nClientWidth/2-5, 10 		// "ou"

		@ 003,060 SAY STR0038 OF oDlg PIXEL SIZE oDlg:nClientWidth/2-5, 10		// "Cód. Barras" 
		@ 012,060 MSGET cBarPsqP OF oDlg PICTURE "@!" PIXEL SIZE 95,010
	
		@ 030,050 Button oBtn1 Prompt "Ok" Of oDlg Size 035, 010 Pixel 
		oBtn1:bAction := {|| IIF(!Empty(cCodPsq) .Or. !Empty(cBarPsqP), (cCodigo := TA065BrwPsq(1, '', '', cCodPsq, cBarPsqP), oDlg:End()), Nil)}
		
		@ 030,090 Button oBtn2 Prompt STR0029 Of oDlg Size 035, 010 Pixel		// "Cancelar" 
		oBtn2:bAction := {|| lOk := .F., oDlg:End() }
	ELse

		Define MsDialog oDlg TITLE STR0031 FROM 000, 000 To 150,520 Pixel		// "Pesquisa por FATURA" 
	
		@ 003,005 SAY STR0032 OF oDlg PIXEL SIZE oDlg:nClientWidth/2-85,10		// "Cód. Cliente" 
		@ 012,005 MSGET cCliPsq OF oDlg VALID (IIF(!Empty(cCliPsq) .And. !Empty(cLjPsq), (cNReduz := Posicione('SA1', 1, xFilial('SA1') + cCliPsq + cLjPsq, 'A1_NREDUZ'), .T.), '')) F3 "SA1" PICTURE "@!" PIXEL SIZE TamSx3('G9I_CLIENT')[1],010
	
		@ 003,056 SAY STR0033 OF oDlg PIXEL SIZE oDlg:nClientWidth/2-85,10		// "Loja" 
		@ 012,056 MSGET cLjPsq OF oDlg VALID (IIF(!Empty(cCliPsq) .And. !Empty(cLjPsq), (cNReduz := Posicione('SA1', 1, xFilial('SA1') + cCliPsq + cLjPsq, 'A1_NREDUZ'), .T.), '')) PICTURE "@!" PIXEL SIZE TamSx3('G9I_LOJA')[1],010
	
		@ 003,088 SAY STR0034 OF oDlg PIXEL SIZE oDlg:nClientWidth/2-85,10		// "Nome Fantasia" 
		@ 012,088 MSGET cNReduz OF oDlg PICTURE "@!" WHEN .F. PIXEL SIZE 120,010
	
		@ 030,005 SAY STR0044 OF oDlg PIXEL SIZE oDlg:nClientWidth/2-85,10		// "Fil. Fatura" 
		@ 039,005 MSGET cFFatPsq OF oDlg PICTURE "@!" F3 "G84FIL" PIXEL SIZE TamSx3('G84_FILIAL')[1],010
	
		@ 030,055 SAY STR0035 OF oDlg PIXEL SIZE oDlg:nClientWidth/2-85,10		// "Prefixo" 
		@ 039,055 MSGET cPfxPsq OF oDlg PICTURE "@!" F3 "G84PFX" PIXEL SIZE TamSx3('G84_PREFIX')[1],010
	
		@ 030,088 SAY STR0036 OF oDlg PIXEL SIZE oDlg:nClientWidth/2-5, 10		// "Núm. Fatura" 
		@ 039,088 MSGET cFatPsq OF oDlg F3 "G84FAT" PICTURE "@!" PIXEL SIZE TamSx3('G84_NUMFAT')[1],010
	
		@ 040,137 SAY STR0037 OF oDlg PIXEL SIZE oDlg:nClientWidth/2-5, 10 		// "ou"

		@ 030,148 SAY STR0038 OF oDlg PIXEL SIZE oDlg:nClientWidth/2-5, 10		// "Cód. Barras" 
		@ 039,148 MSGET cBarPsqF OF oDlg PICTURE "@!" PIXEL SIZE 108,010
	
		@ 060,100 Button oBtn1 Prompt "Ok" Of oDlg Size 035, 010 Pixel 
		oBtn1:bAction := {|| IIF(!Empty(cFatPsq) .Or. !Empty(cBarPsqF), (cCodigo := TA065BrwPsq(2, cFFatPsq, cPfxPsq, cFatPsq, cBarPsqF), oDlg:End()), Nil)}
		
		@ 060,140 Button oBtn2 Prompt STR0029 Of oDlg Size 035, 010 Pixel		// "Cancelar" 
		oBtn2:bAction := {|| lOk := .F., oDlg:End() }
	EndIf
	
	Activate MsDialog oDlg Centered

	cFilAnt := TxGetFilAnt()
	RestArea(aAreaG9J)
	RestArea(aAreaG9I)

	DbSelectArea('G9I')
	G9I->(DbSetOrder(1))		// G9I_FILIAL+G9I_CODIGO
	G9I->(DBSeek(xFilial("G9I") + cCodigo))

ElseIf cOpt == "VISUALIZAR"
	
	FWExecView(STR0008,'TURA065',MODEL_OPERATION_VIEW,,{|| .T. })

ElseIf cOpt == "INCLUIR"
	
	FWExecView(STR0009,'TURA065',MODEL_OPERATION_INSERT,,{|| .T. })

ElseIf cOpt == "ALTERAR"
	
	If G9I->G9I_STATUS == "1" //Incluido
		FWExecView(STR0010,'TURA065',MODEL_OPERATION_UPDATE,,{|| .T. })
	Else
		Help(,,"Tura065Status",,STR0020,1,0) //"Operação Inválida."
	EndIf
	
ElseIf cOpt == "EXCLUIR"
	
	If G9I->G9I_STATUS == "1" //Incluido
		FWExecView(STR0011,'TURA065',MODEL_OPERATION_DELETE,,{|| .T. })
	Else
		Help(,,"Tura065Status",,STR0020,1,0)
	EndIf

ElseIf cOpt == "CONFERIR"
	
	If G9I->G9I_STATUS == "1" //Aberto
		FWExecView(STR0012,'TURA065',MODEL_OPERATION_UPDATE,,{|| .T. })
	Else
		Help(,,"Tura065Status",,STR0020,1,0)
	EndIf
	
ElseIf cOpt == "ENVIAR"
	
	If G9I->G9I_STATUS == "2" //Conferido
		FWExecView(STR0013,'TURA065',MODEL_OPERATION_UPDATE,,{|| .T. })
	Else
		Help(,,"Tura065Status",,STR0020,1,0)
	EndIf
	
ElseIf cOpt == "FINALIZAR"
 	
 	If G9I->G9I_STATUS == "3" //Enviado
 		FWExecView(STR0014,'TURA065',MODEL_OPERATION_UPDATE,,{|| .T. })
	Else
		Help(,,"Tura065Status",,STR0020,1,0)
 	EndIf

ElseIf cOpt == "ESTORNAR"
	
	If G9I->G9I_STATUS == "1" //Aberto
		Help(,,"Tura065Status",,STR0020,1,0)
	Else
		
		nRet := FWExecView(STR0015,'TURA065',MODEL_OPERATION_UPDATE,,{|| TURA065Dados() },bOk,,aEnbBtn)
		
		If nRet == 0
			
			oModel := FWLoadModel("TURA065")
			oModel:SetOperation(MODEL_OPERATION_UPDATE)
			oModel:Activate()
			
			If G9I->G9I_STATUS == "2" //Conferido
	
				nLinAtu := oModel:GetModel("G9J_ITENS"):GetLine()
				For nx := 1 To oModel:GetModel("G9J_ITENS"):Length()
					oModel:GetModel("G9J_ITENS"):GoLine(nx)
					oModel:GetModel("G9J_ITENS"):LoadValue("G9J_DTCONF",StoD(""))
				Next nx
				oModel:GetModel("G9J_ITENS"):GoLine(nLinAtu)

				oModel:GetModel("G9I_MASTER"):LoadValue("G9I_STATUS","1"      )
				oModel:GetModel("G9I_MASTER"):LoadValue("G9I_DTCONF",StoD("") )
			
			ElseIf G9I->G9I_STATUS == "3" //Enviado
			
				oModel:GetModel("G9I_MASTER"):LoadValue("G9I_STATUS","2"      )
				oModel:GetModel("G9I_MASTER"):LoadValue("G9I_MOTOB" ," "      )
				oModel:GetModel("G9I_MASTER"):LoadValue("G9I_DESCMB"," "      )
				oModel:GetModel("G9I_MASTER"):LoadValue("G9I_DTENV" ,StoD("") )
			
			ElseIf G9I->G9I_STATUS == "4" //Finalizado
			
				oModel:GetModel("G9I_MASTER"):LoadValue("G9I_STATUS","3"      )
				oModel:GetModel("G9I_MASTER"):LoadValue("G9I_MOTIVO"," "      ) 
				oModel:GetModel("G9I_MASTER"):LoadValue("G9I_RESPON"," "      )
				oModel:GetModel("G9I_MASTER"):LoadValue("G9I_DTRET" ,StoD("") )
			
			EndIf	
			
			oModel:GetModel("G9I_MASTER"):LoadValue("G9I_ESTORN",dDataBase)
							
			FwFormCommit(oModel)
				
		EndIf
		
	EndIf
	
EndIf

cFilAnt := TxGetFilAnt()

Return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()

CONTROLE DE PROTOCOLO - DEFINE MODELO DE DADOS (MVC) 

@sample 	TURA065()
@return     oModel                       
@author  	ServiÃ§os
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Static Function ModelDef()

Local oModel
Local oStruG9I := FWFormStruct(1,"G9I",/*bAvalCampo*/,/*lViewUsado*/)
Local oStruG9J := FWFormStruct(1,"G9J",/*bAvalCampo*/,/*lViewUsado*/)
Local nTamanho := (TAMSX3('G84_FILIAL')[1] * 3) + (TAMSX3('G84_PREFIX')[1] * 3) + TAMSX3('G84_NUMFAT')[1]
Local aAux     := {}
Local xAux     := Nil

If cOpt065 == "INCLUIR" .Or. cOpt065 == "ALTERAR"
	aAux := FwStruTrigger('G9I_LOJA', 'G9I_NOME','Posicione("SA1",1,xFilial("SA1")+FwFldGet("G9I_CLIENT")+FwFldGet("G9I_LOJA"),"SA1->A1_NOME")', .F. )
	oStruG9I:AddTrigger( aAux[1], aAux[2], aAux[3], aAux[4])

	oStruG9J:SetProperty('G9J_FATURA', MODEL_FIELD_VALID, {|| TURA65VldCpo("G9J_FATURA")})

	If  cOpt065 == "ALTERAR"
		oStruG9J:AddField("",STR0021,"G9J_LEGENDA","BT",1,0,{|| Tur065leg()},Nil,Nil,.F.,{|| TURA65Init('G9J_LEGENDA')},Nil,Nil,.T.) //"Legenda"
	EndIf

	oStruG9J:AddField(STR0028, STR0028, "G9J_CODBAR", "C", nTamanho, 0, {|oModel, nLine, cAction| TURA65VldCpo('G9J_CODBAR', oModel, nLine, cAction)}, , , .F., , , , .T.)	// "Código de Barras"
Else
	oStruG9J:AddField("",STR0021,"G9J_LEGENDA","BT",1,0,{|| Tur065leg()},Nil,Nil,.F.,{|| TURA65Init('G9J_LEGENDA')},Nil,Nil,.T.) //"Legenda" 

	If cOpt065 == "CONFERIR"
		oStruG9J:AddField("","","G9J_MARK","L",1,0,{|oMdlG9J| TURA65Mark(oMdlG9J)},Nil,Nil,Nil,{|| TURA65Init('G9J_MARK')},Nil,Nil,.T.)
	EndIf
EndIf

oStruG9I:SetProperty("G9I_CLIENT", MODEL_FIELD_WHEN, {|| IIF(cOpt065 == "INCLUIR", .T.,.F.)})
oStruG9I:SetProperty("G9I_LOJA"  , MODEL_FIELD_WHEN, {|| IIF(cOpt065 == "INCLUIR", .T.,.F.)})

oStruG9J:SetProperty('G9J_FILFAT' , MODEL_FIELD_OBRIGAT, .T. )
oStruG9J:SetProperty('G9J_PREFIX' , MODEL_FIELD_OBRIGAT, .T. )
oStruG9J:SetProperty('G9J_FATURA' , MODEL_FIELD_OBRIGAT, .T. )

xAux := FwStruTrigger('G9J_FILFAT', 'G9J_PREFIX', '""', .F.)
oStruG9J:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

xAux := FwStruTrigger('G9J_FILFAT', 'G9J_FATURA', '""', .F.)
oStruG9J:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

oModel:= MPFormModel():New("TURA065", /*bPreValidacao*/, {|| TURA065TDOK()}, /*bCancel*/)
oModel:SetDescription(STR0001) //"Controle de Protocolo"

oModel:AddFields("G9I_MASTER",/*cOwner*/  ,oStruG9I,/*bPreValidacao*/,/*bPosValidacao*/,/*bCarga*/)
oModel:AddGrid("G9J_ITENS", "G9I_MASTER", oStruG9J, {|oModel, nLine, cAction| TURA65LNG9J(oModel, nLine, cAction)}/*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/)

oModel:SetRelation("G9J_ITENS",{{"G9J_FILIAL","xFilial('G9J')"},{"G9J_CODIGO" ,"G9I_CODIGO"}},G9J->(IndexKey(1)))
oModel:SetPrimaryKey({})

If cOpt065 == "INCLUIR" .Or. cOpt065 == "ALTERAR"

	oModel:GetModel('G9J_ITENS'):SetNoInsertLine(.F.)
	oModel:GetModel('G9J_ITENS'):SetNoDeleteLine(.F.)
Else

	oModel:GetModel("G9J_ITENS"):SetNoInsertLine(.T.)
	oModel:GetModel("G9J_ITENS"):SetNoDeleteLine(.T.)
	
	If cOpt065 == 'FINALIZAR'
		oStruG9I:SetProperty('G9I_MOTIVO', MODEL_FIELD_OBRIGAT, .T.)	
		oStruG9I:SetProperty('G9I_RESPON', MODEL_FIELD_OBRIGAT, .T.)
	EndIf
EndIf

oModel:GetModel("G9J_ITENS"):SetOptional(.F.)
oModel:GetModel("G9J_ITENS"):SetOnlyQuery(.F.)
oModel:GetModel("G9J_ITENS"):SetUniqueLine({"G9J_FILFAT","G9J_PREFIX","G9J_FATURA"})

Return(oModel)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()

CONTROLE DE PROTOCOLO - DEFINE A INTERFACE DO CADASTRO (MVC) 

@sample 	TURA065()
@return     oView                       
@author  	ServiÃ§os
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Static Function ViewDef()

Local aArea    := GetArea()
Local oView
Local oModel   := FWLoadModel('TURA065')
Local oStruG9I := FWFormStruct(2,"G9I",/*bAvalCampo*/,/*lViewUsado*/)
Local oStruG9J := FWFormStruct(2,"G9J",/*bAvalCampo*/,/*lViewUsado*/)

If cOpt065 == "INCLUIR" .Or. cOpt065 == "ALTERAR"
	oStruG9J:AddField("G9J_CODBAR", "02", STR0028, STR0028, {}, "C", "")
EndIf 

If cOpt065 <> "INCLUIR"
	oStruG9J:AddField("G9J_LEGENDA", "01", "", STR0021, {STR0021}, "BT", "@BMP", Nil, "", .F., Nil, Nil, Nil, Nil, Nil, .T., Nil) // "Legenda" 
		
	If cOpt065 == "CONFERIR"
		oStruG9J:AddField("G9J_MARK", "02", STR0003, STR0003, {}, "L", "", Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, .T.)	// "Conferido"
	EndIf
EndIf

oStruG9I:SetProperty('G9I_CODIGO', MVC_VIEW_ORDEM, '01')
oStruG9I:SetProperty('G9I_STATUS', MVC_VIEW_ORDEM, '02')
oStruG9I:SetProperty('G9I_CLIENT', MVC_VIEW_ORDEM, '03')
oStruG9I:SetProperty('G9I_LOJA'  , MVC_VIEW_ORDEM, '04')
oStruG9I:SetProperty('G9I_NOME'  , MVC_VIEW_ORDEM, '05')
oStruG9I:SetProperty('G9I_EMISS' , MVC_VIEW_ORDEM, '06')
oStruG9I:SetProperty('G9I_USER'  , MVC_VIEW_ORDEM, '07')
oStruG9I:SetProperty('G9I_NOMUSU', MVC_VIEW_ORDEM, '08')
oStruG9I:SetProperty('G9I_DTCONF', MVC_VIEW_ORDEM, '09')
oStruG9I:SetProperty('G9I_USRCON', MVC_VIEW_ORDEM, '10')
oStruG9I:SetProperty('G9I_NOMCON', MVC_VIEW_ORDEM, '11')
oStruG9I:SetProperty('G9I_FATURA', MVC_VIEW_ORDEM, '12')
oStruG9I:SetProperty('G9I_DTENV' , MVC_VIEW_ORDEM, '13')
oStruG9I:SetProperty('G9I_USRENV', MVC_VIEW_ORDEM, '14')
oStruG9I:SetProperty('G9I_NOMENV', MVC_VIEW_ORDEM, '15')
oStruG9I:SetProperty('G9I_MOTOB' , MVC_VIEW_ORDEM, '16')
oStruG9I:SetProperty('G9I_DESCMB', MVC_VIEW_ORDEM, '17')
oStruG9I:SetProperty('G9I_DTRET' , MVC_VIEW_ORDEM, '18')
oStruG9I:SetProperty('G9I_USRRET', MVC_VIEW_ORDEM, '19')
oStruG9I:SetProperty('G9I_NOMRET', MVC_VIEW_ORDEM, '20')
oStruG9I:SetProperty('G9I_MOTIVO', MVC_VIEW_ORDEM, '21')
oStruG9I:SetProperty('G9I_RESPON', MVC_VIEW_ORDEM, '22')
oStruG9I:SetProperty('G9I_OBSERV', MVC_VIEW_ORDEM, '23')
oStruG9I:SetProperty('G9I_ESTORN', MVC_VIEW_ORDEM, '24')
oStruG9I:SetProperty('G9I_DTETGR', MVC_VIEW_ORDEM, '25')

oStruG9J:RemoveField('G9J_CODIGO')
oStruG9J:RemoveField('G9J_DTCONF')
oStruG9J:SetProperty('G9J_ITEM'  , MVC_VIEW_ORDEM, '03')
oStruG9J:SetProperty('G9J_FILFAT', MVC_VIEW_ORDEM, '04')
oStruG9J:SetProperty('G9J_PREFIX', MVC_VIEW_ORDEM, '05')
oStruG9J:SetProperty('G9J_EMISS' , MVC_VIEW_ORDEM, '07')
oStruG9J:SetProperty('G9J_VALOR' , MVC_VIEW_ORDEM, '08')

DbSelectArea('SX3')
SX3->(DbSetOrder(1))	// X3_ARQUIVO+X3_ORDEM
SX3->(DbSeek('G9I'))
While SX3->(!EOF()) .And. SX3->X3_ARQUIVO == 'G9I'
	If SX3->X3_PROPRI <> 'U' .And. oStruG9I:HasField(SX3->X3_CAMPO)
  		oStruG9I:SetProperty(SX3->X3_CAMPO, MVC_VIEW_CANCHANGE, .F.)
 	Endif
 	SX3->(DbSkip())
EndDo	

If cOpt065 == "INCLUIR" .Or. cOpt065 == "ALTERAR" 

	oStruG9I:SetProperty('G9I_CLIENT' , MVC_VIEW_CANCHANGE, .T.)
	oStruG9I:SetProperty('G9I_LOJA'   , MVC_VIEW_CANCHANGE, .T.)

Else
	oStruG9J:SetProperty('*', MVC_VIEW_CANCHANGE, .F.)

	If G9I->G9I_STATUS == "1" //Aberto
		If cOpt065 == "CONFERIR"
			oStruG9I:SetProperty('G9I_MOTOB' , MVC_VIEW_CANCHANGE, .T.)	
			oStruG9I:SetProperty('G9I_FATURA', MVC_VIEW_CANCHANGE, .T.)
			oStruG9J:SetProperty('G9J_MARK'  , MVC_VIEW_CANCHANGE, .T.)
		Else
			oStruG9J:RemoveField('G9J_MARK')
		EndIf

	ElseIf G9I->G9I_STATUS == "2" //Conferido
		If cOpt065 == "ENVIAR"
			oStruG9I:SetProperty('G9I_MOTOB' , MVC_VIEW_CANCHANGE, .T.)	
		EndIf

	ElseIf G9I->G9I_STATUS == "3" //Enviado
		If cOpt065 == "FINALIZAR"
			oStruG9I:SetProperty('G9I_MOTIVO', MVC_VIEW_CANCHANGE,.T.)	
			oStruG9I:SetProperty('G9I_RESPON', MVC_VIEW_CANCHANGE,.T.)
			oStruG9I:SetProperty('G9I_DTETGR', MVC_VIEW_CANCHANGE, .T.)
		Else
			oStruG9I:RemoveField('G9I_MOTIVO')	
			oStruG9I:RemoveField('G9I_RESPON')
		EndIf
		
	EndIf

EndIf

oStruG9I:SetProperty('G9I_OBSERV', MVC_VIEW_CANCHANGE, .T.)

oView := FWFormView():New()
oView:SetModel(oModel)

oView:AddField('VIEW_G9I',oStruG9I,'G9I_MASTER')
oView:AddGrid( 'VIEW_G9J',oStruG9J,'G9J_ITENS' )

oView:AddIncrementField('G9J_ITENS','G9J_ITEM')

oView:CreateHorizontalBox('SUPERIOR',40)
oView:CreateHorizontalBox('INFERIOR',60)

oView:SetOwnerView('VIEW_G9I','SUPERIOR')
oView:SetOwnerView('VIEW_G9J','INFERIOR')

oView:EnableTitleView('VIEW_G9I', STR0016)	// "Protocolo"
oView:EnableTitleView('VIEW_G9J', STR0027)	// "Fatura"

oView:GetViewObj("G9J_ITENS")[3]:SetDoubleClick({|oVw,cCpo,nLn,nLn2| TA65DblClick(oVw,cCpo,nLn,nLn2) })

RestArea(aArea)

Return(oView)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA065Dados()

CONTROLE DE PROTOCOLO - PROTOCOLO 

@sample 	TURA065()
@return     oView                       
@author  	Servicos
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Static Function  TURA065Dados()

Local oModel := FwModelActive()
Local oView  := FwViewActive()

oModel:lModify := .T.
oView:lModify := .T.

Return(.T.)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA065PTC()

CONTROLE DE PROTOCOLO - PROTOCOLO 

@sample 	TURA065()
@return     oView                       
@author  	Servicos
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Function TURA065PTC()

Local cRdmakeRel := SuperGetMv("MV_TURPTC",,"TURR02REL()")

If !Empty(cRdmakeRel)
	&(cRdmakeRel)
Else
	TURR02REL(.F.)
EndIf

Return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA065ETQ()

CONTROLE DE PROTOCOLO - ETIQUETA 

@sample 	TURA065()
@return     oView                       
@author  	ServiÃ§os
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Function TURA065ETQ()


Local cRdmakeRel := SuperGetMv("MV_TURETQ",,"TURR003()")

If !Empty(cRdmakeRel)
	&(cRdmakeRel)
Else
	TURR003()
EndIf

Return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA65Mark()

CONTROLE DE PROTOCOLO - PROTOCOLO 

@sample 	TURA065()
@return     oView                       
@author  	Servicos
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Static Function  TURA65Mark(oMdlG9J)

Local oView   := FwViewActive()
Local nLinAtu := oMdlG9J:GetLine()  
Local lMark   := oMdlG9J:GetValue("G9J_MARK")

If lMark
	oMdlG9J:LoadValue("G9J_LEGENDA", 'BR_VERDE')
	oMdlG9J:LoadValue("G9J_DTCONF", dDataBase)
Else
	oMdlG9J:LoadValue("G9J_LEGENDA", 'BR_VERMELHO')
	oMdlG9J:LoadValue("G9J_DTCONF", StoD(""))
EndIf

oView:Refresh()

Return .T.

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA65Init()

CONTROLE DE PROTOCOLO - PROTOCOLO 

@sample 	TURA065()
@return     oView                       
@author  	Servicos
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Static Function TURA65Init(cCampo)

Local xRet := Nil

Do Case 
	Case cCampo == 'G9J_LEGENDA'
		If !Empty(G9J->G9J_DTCONF)
			xRet := "BR_VERDE"
		Else
			xRet := "BR_VERMELHO"
		EndIf

	Case cCampo == 'G9J_MARK'
		If !Empty(G9J->G9J_DTCONF)
			xRet := .T.
		Else
			xRet := .F.
		EndIf
EndCase

Return xRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA65VldCpo()

CONTROLE DE PROTOCOLO - PROTOCOLO 

@sample 	TURA065()
@return     oView                       
@author  	Servicos
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Static Function  TURA65VldCpo(cCampo)

Local aArea      := GetArea()
Local lRetorna   := .T.
Local oModel     := FwModelActive()
Local cConteudo  := oModel:GetModel(Iif("G9J_" $ cCampo,"G9J_ITENS","G9I_MASTER")):GetValue(cCampo)
Local cCliFat    := oModel:GetModel("G9I_MASTER"):GetValue("G9I_CLIENT")
Local cLojFat    := oModel:GetModel("G9I_MASTER"):GetValue("G9I_LOJA"  )
Local cCodigo    := oModel:GetModel("G9I_MASTER"):GetValue("G9I_CODIGO")
Local cItem      := oModel:GetModel("G9J_ITENS" ):GetValue("G9J_ITEM")
Local cFilFat    := oModel:GetModel("G9J_ITENS" ):GetValue("G9J_FILFAT")
Local cPrefix    := oModel:GetModel("G9J_ITENS" ):GetValue("G9J_PREFIX")
Local cFilialAux := ''
Local cPrefixAux := ''
Local cFatura	 := ''
Local nIndexPre  := 1
Local nIndexPre2 := 1
Local nLineAux   := oModel:GetModel("G9J_ITENS"):GetLine()
Local nTamFilFat := TAMSX3('G84_FILIAL')[1]
Local nTamPrefix := TAMSX3('G84_PREFIX')[1]
Local nTamFatura := TAMSX3('G84_NUMFAT')[1]

If Empty(cConteudo)
	lRetorna := .F.
EndIf

If cCampo == "G9J_FATURA"

	DbSelectArea('G9J')
	G9J->(dbSetOrder(4))		// G9J_FILIAL+G9J_FILFAT+G9J_PREFIX+G9J_FATURA
	If G9J->(dbSeek(xFilial("G9J") + cFilFat + cPrefix + cConteudo))
		If G9J->G9J_CODIGO <> cCodigo .Or. G9J->G9J_ITEM <> cItem
			If G9J->G9J_CODIGO == cCodigo .And. G9J->G9J_ITEM <> cItem
				oModel:GetModel("G9J_ITENS"):GoLine(1)
				If oModel:GetModel("G9J_ITENS"):SeekLine({{'G9J_FILFAT', cFilFat}, {'G9J_PREFIX', cPrefix}, {'G9J_FATURA', cConteudo}}) .And. !oModel:GetModel("G9J_ITENS"):IsDeleted() .And. !oModel:GetModel("G9J_ITENS"):IsInserted()
					lRetorna := .F.
				EndIf
			Else
				lRetorna := .F.
			EndIf
			oModel:GetModel("G9J_ITENS"):GoLine(nLineAux)
		EndIf
	EndIf
	G9J->(DbCloseArea())
	
	If lRetorna
		DbSelectArea('G84')
		G84->(dbSetOrder(1))		// G84_FILIAL+G84_PREFIX+G84_NUMFAT

		If !Empty(cCliFat)
			If G84->(dbSeek(cFilFat + cPrefix + cConteudo))
				If	AllTrim(cCliFat) <> AllTrim(G84->G84_CLIENT) .Or. AllTrim(cLojFat) <> AllTrim(G84->G84_LOJA)
					lRetorna := .F.
					Help(,,"Tura065Fatura",,STR0022,1,0)
				EndIf
			Else
				lRetorna := .F.
				Help(,,"Tura065Fatura",,STR0024,1,0) // "Fatura não encontrada."
			EndIf
		Else
			If G84->(dbSeek(cFilFat + cPrefix + cConteudo))
				oModel:GetModel("G9I_MASTER"):LoadValue("G9I_CLIENT",AllTrim(G84->G84_CLIENT))
				oModel:GetModel("G9I_MASTER"):SetValue("G9I_LOJA"   ,AllTrim(G84->G84_LOJA))
			Else
				lRetorna := .F.
				Help(,,"Tura065Fatura",,STR0024,1,0) // "Fatura não encontrada."
			EndIf
		EndIf
		
		If lRetorna
			oModel:GetModel("G9J_ITENS"):LoadValue("G9J_EMISS" ,G84->G84_EMISS)
			oModel:GetModel("G9J_ITENS"):LoadValue("G9J_VALOR" ,G84->G84_TOTAL)
			oModel:GetModel("G9J_ITENS"):LoadValue("G9J_DTCONF",StoD("")      )
		EndIf
		
		G84->(DbCloseArea())
	Else
		oModel:GetModel("G9J_ITENS"):LoadValue("G9J_PREFIX", "")
		oModel:GetModel("G9J_ITENS"):LoadValue("G9J_FATURA" , "")
		Help(,,"Tura065Fatura",,STR0025,1,0) //"Fatura já utilizada"
	EndIf
ElseIf cCampo == "G9J_CODBAR"

	cFilialAux := SUBSTR(cConteudo, 1, (nTamFilFat * 3))
	cPrefixAux := SUBSTR(cConteudo, (nTamFilFat * 3) + 1, (nTamPrefix * 3))
	cFatura	   := SUBSTR(cConteudo, (nTamFilFat * 3) + (nTamPrefix * 3) + 1, nTamFatura)
	cFilFat    := ''
	cPrefix	   := ''
	
	If Empty(AllTrim(cFilialAux + cPrefixAux + cFatura))
		lRetorna := .T.
	Else
		nIndexPre2 := 1
		For nIndexPre := 1 TO nTamFilFat
			cFilFat    +=  CHR(VAL(SUBSTRING(cFilialAux, nIndexPre2, 3)))
			nIndexPre2 := (nIndexPre2 + 3) 
		Next nIndexPre
		cFilAnt := cFilFat
		
		nIndexPre2 := 1
		For nIndexPre := 1 TO nTamPrefix
			cPrefix    +=  CHR(VAL(SUBSTRING(cPrefixAux, nIndexPre2, 3)))
			nIndexPre2 := (nIndexPre2 + 3) 
		Next nIndexPre
	
		DbSelectArea('G9J')
		G9J->(dbSetOrder(4))		// G9J_FILIAL+G9J_FILFAT+G9J_PREFIX+G9J_FATURA
		If G9J->(dbSeek(xFilial("G9J") + cFilFat + cPrefix + cFatura )) 
			If G9J->G9J_CODIGO <> cCodigo .Or. G9J->G9J_ITEM <> cItem 
				lRetorna := .F.
				Help(,,"Tura065Fatura",,STR0025,1,0) //"Fatura já utilizada"
			EndIf 
		EndIF
		G9J->(DbCloseArea())
		
		If lRetorna
			DbSelectArea('G84')
			G84->(dbSetOrder(1))		// G84_FILIAL+G84_PREFIX+G84_NUMFAT
	
			If !Empty(cCliFat)
				If G84->(DbSeek(cFilFat + cPrefix + cFatura))
					If	AllTrim(cCliFat) <> AllTrim(G84->G84_CLIENT) .Or. AllTrim(cLojFat) <> AllTrim(G84->G84_LOJA)
						lRetorna := .F.
						Help(,,"Tura065Fatura",,STR0022,1,0)
					EndIf
				Else
					lRetorna := .F.
					Help(,,"Tura065Fatura",,STR0024,1,0) // "Fatura não encontrada."
				EndIf
			Else
				If G84->(dbSeek(cFilFat + cPrefix + cFatura))
					oModel:GetModel("G9I_MASTER"):LoadValue("G9I_CLIENT",AllTrim(G84->G84_CLIENT))
					oModel:GetModel("G9I_MASTER"):SetValue("G9I_LOJA"   ,AllTrim(G84->G84_LOJA))
				Else
					lRetorna := .F.
					Help(,,"Tura065Fatura",,STR0024,1,0) // "Fatura não encontrada."
				EndIf
			EndIf
			
			If lRetorna
				oModel:GetModel("G9J_ITENS"):LoadValue("G9J_FILFAT", cFilFat)
				oModel:GetModel("G9J_ITENS"):LoadValue("G9J_PREFIX", cPrefix)
				oModel:GetModel("G9J_ITENS"):LoadValue("G9J_FATURA", cFatura)
				oModel:GetModel("G9J_ITENS"):LoadValue("G9J_EMISS" , G84->G84_EMISS)
				oModel:GetModel("G9J_ITENS"):LoadValue("G9J_VALOR" , G84->G84_TOTAL)
				oModel:GetModel("G9J_ITENS"):LoadValue("G9J_DTCONF", StoD(""))
			EndIf	
			
			G84->(DbCloseArea())	
		EndIf
	EndIf

EndIf

RestArea(aArea)

Return(lRetorna)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA065TDOK()

CONTROLE DE PROTOCOLO - PROTOCOLO 

@sample 	TURA065()
@return     oView                       
@author  	Servicos
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Function TURA065TDOK()

Local oModel  := FwModelActive()
Local lRet    := .T.
Local lConf   := .T.
Local cMsg    := ""
Local nx      := 0
Local nLinAtu := 0

cFilAnt := TxGetFilAnt()

If cOpt065 == "INCLUIR"
	
	oModel:GetModel("G9I_MASTER"):SetValue("G9I_EMISS" ,dDataBase)
	oModel:GetModel("G9I_MASTER"):SetValue("G9I_USER"  ,__cUserId)
	oModel:GetModel("G9I_MASTER"):SetValue("G9I_NOMUSU",UsrRetName(__cUserId))
	
ElseIf cOpt065 <> "ALTERAR"
	
	If G9I->G9I_STATUS == "1" //Aberto

		nLinAtu := oModel:GetModel("G9J_ITENS"):GetLine()

		For nx := 1 To oModel:GetModel("G9J_ITENS"):Length()
			oModel:GetModel("G9J_ITENS"):GoLine(nx)
			If Empty(oModel:GetModel("G9J_ITENS"):GetValue("G9J_DTCONF"))
				If !oModel:GetModel("G9J_ITENS"):IsDeleted()
					lConf := .F.
				EndIf
			EndIf
			If Empty(oModel:GetModel("G9J_ITENS"):GetValue("G9J_FATURA"))
				cMsg += TURX3Title("G9J_FATURA")
				lRet := .F.
			EndIf
		Next nx	
		
		oModel:GetModel("G9J_ITENS"):GoLine(nLinAtu)
		
		If lConf .And. lRet
			oModel:GetModel("G9I_MASTER"):SetValue("G9I_DTCONF",dDataBase)
			
			// caso o motoboy esteja informado colocar o status "3-Enviado"
			If Empty(oModel:GetModel("G9I_MASTER"):GetValue("G9I_MOTOB"))
				oModel:GetModel("G9I_MASTER"):SetValue("G9I_STATUS", "2")
			Else
				oModel:GetModel("G9I_MASTER"):SetValue("G9I_STATUS", "3")
				oModel:GetModel("G9I_MASTER"):SetValue("G9I_DTENV" , dDataBase)
				oModel:GetModel("G9I_MASTER"):SetValue("G9I_USRENV", __cUserId)
				oModel:GetModel("G9I_MASTER"):SetValue("G9I_NOMENV", UsrRetName(__cUserId))
			EndIf
							
			oModel:GetModel("G9I_MASTER"):SetValue("G9I_USRCON", __cUserId)
			oModel:GetModel("G9I_MASTER"):SetValue("G9I_NOMCON", UsrRetName(__cUserId))
		EndIf

	ElseIf G9I->G9I_STATUS == "2" //Conferido
		
		If Empty(oModel:GetModel("G9I_MASTER"):GetValue("G9I_MOTOB"))
			cMsg += TURX3Title("G9I_MOTOB")
			lRet := .F.
		EndIf
	
		If Empty(oModel:GetModel("G9I_MASTER"):GetValue("G9I_DESCMB"))
			If !Empty(cMsg)
				cMsg += STR0045 // " e "
			EndIf
			cMsg += TURX3Title("G9I_DESCMB")
			lRet := .F.
		EndIf

		If lRet
			oModel:GetModel("G9I_MASTER"):SetValue("G9I_DTENV",dDataBase)
			oModel:GetModel("G9I_MASTER"):SetValue("G9I_STATUS","3")
			oModel:GetModel("G9I_MASTER"):SetValue("G9I_USRENV",__cUserId)
			oModel:GetModel("G9I_MASTER"):SetValue("G9I_NOMENV",UsrRetName(__cUserId))
		EndIf

	ElseIf G9I->G9I_STATUS == "3" //Enviado

		If Empty(oModel:GetModel("G9I_MASTER"):GetValue("G9I_MOTIVO"))
			cMsg += TURX3Title("G9I_MOTIVO")
			lRet := .F.
		EndIf

		If oModel:GetModel("G9I_MASTER"):GetValue("G9I_MOTIVO") $ "1|3"
			If Empty(oModel:GetModel("G9I_MASTER"):GetValue("G9I_RESPON"))
				If !Empty(cMsg)
					cMsg += STR0045 // " e "
				EndIf
				cMsg += TURX3Title("G9I_RESPON")
				lRet := .F.
			EndIf
		EndIf

		If lRet
			oModel:GetModel("G9I_MASTER"):SetValue("G9I_DTRET",dDataBase)
			oModel:GetModel("G9I_MASTER"):SetValue("G9I_STATUS","4")
			oModel:GetModel("G9I_MASTER"):SetValue("G9I_USRRET",__cUserId)
			oModel:GetModel("G9I_MASTER"):SetValue("G9I_NOMRET",UsrRetName(__cUserId))
		EndIf	

	EndIf
EndIf

If lRet
	cOpt065 := ""
Else
	cMsg := STR0023+cMsg		// "Informe "	
	Help(,,"Tura065Campos",,cMsg,1,0)
EndIf

Return(lRet)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tur065leg()

CONTROLE DE PROTOCOLO - DEFINE MODELO DE DADOS (MVC) 

@sample 	TURA065()
@return     oModel                       
@author  	ServiÃ§os
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Static Function Tur065leg()

Local oLegenda  :=  FWLegend():New()

oLegenda:Add("","BR_VERDE"	 	,STR0003)	// "Conferido"	
oLegenda:Add("","BR_VERMELHO"	,STR0030)	// "Não Conferido"

oLegenda:Activate() 
oLegenda:View() 
oLegenda:DeActivate() 

DelClassIntf()

Return .T.

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TA65DblClick()

CONTROLE DE PROTOCOLO - DEFINE MODELO DE DADOS (MVC) 

@sample 	TURA065()
@return     oModel                       
@author  	ServiÃ§os
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Static Function TA65DblClick(oViewGrd,cCampo,nLine,nLine2)

If ( Alltrim(cCampo) == "G9J_LEGENDA" )
	Tur065leg()
Endif

Return(.T.) 

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA65LNG9J()

Função utilizada para validar se o item do grid pode ser excluído

@sample 	TURA065()
@return     oView                       
@author  	Servicos
@since   	13/01/2017
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Function TURA65LNG9J(oMdlG9J, nLinha, cAcao)

Local lRet := .T.

If cOpt065 == 'ALTERAR' .And. !Empty(oMdlG9J:GetValue('G9J_DTCONF'))
	lRet := .F.
	Help( , , "TURA65LNG9J" , , STR0039, 1, 0) // "Exclusão não permitida pois a fatura já foi conferida."
EndIf

Return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA65Conf()

Função utilizada para localizar a fatura na conferência

@sample 	TURA065()
@return     oView                       
@author  	Servicos
@since   	13/01/2017
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Function TURA65Conf()

Local oModel  := FwModelActive()
Local oView   := FwViewActive()
Local oMdlG9J := oModel:GetModel('G9J_ITENS')
Local cValor  := oModel:GetValue('G9I_MASTER', 'G9I_FATURA') 
Local cFilAux := ''
Local cFilFat := ''
Local cPfxAux := ''
Local cPrefix := ''
Local cFatura := ''
Local nX, nY  := 1
Local nTamFil := TAMSX3('G84_FILIAL')[1]
Local nTamPfx := TAMSX3('G84_PREFIX')[1]
Local nTamFat := TAMSX3('G84_NUMFAT')[1]
Local lRet    := .T.

cFilAux := SUBSTR(cValor, 1, nTamFil * 3)
cPfxAux := SUBSTR(cValor, (nTamFil * 3) + 1, (nTamPfx * 3))
cFatura := SUBSTR(cValor, (nTamFil * 3) + (nTamPfx * 3) + 1 , nTamFat)
	
For nX := 1 TO nTamFil
	cFilFat +=  CHR(VAL(SUBSTRING(cFilAux, nY, 3)))
	nY := (nY + 3) 
Next nIndexPre
	
nY := 1
For nX := 1 TO nTamPfx
	cPrefix += CHR(VAL(SubString(cPfxAux, nY, 3)))
	nY := (nY + 3) 
Next nX

If oMdlG9J:SeekLine({{'G9J_FILFAT', cFilFat}, {'G9J_PREFIX', cPrefix}, {'G9J_FATURA', cFatura}})
	oMdlG9J:LoadValue("G9J_LEGENDA", 'BR_VERDE')
	oMdlG9J:LoadValue("G9J_MARK"   , .T.)
	oMdlG9J:LoadValue("G9J_DTCONF" , dDataBase)
Else
	lRet := .F.
	Help( , , "TURA65Conf" , , STR0024, 1, 0) // "Fatura não encontrada." 
EndIf

oView:Refresh()

Return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TA65SXBG84()

Função utilizada para filtrar as faturas

@sample 	TURA065()
@return     oView                       
@author  	Servicos
@since   	13/01/2017
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Function TA65SXBG84(cCampo)

Local oModel  := FwModelActive()
Local cCodCli := ''
Local cLoja   := ''
Local cFilFat := ''
Local cPrefix := ''
Local cRet    := ''

If ValType(oModel) == 'O'
	cCodCli := oModel:GetValue('G9I_MASTER', 'G9I_CLIENT')
	cLoja   := oModel:GetValue('G9I_MASTER', 'G9I_LOJA'  )
	cFilAnt := oModel:GetValue('G9J_ITENS' , 'G9J_FILFAT')
	cFilFat := oModel:GetValue('G9J_ITENS' , 'G9J_FILFAT')
	cPrefix := oModel:GetValue('G9J_ITENS' , 'G9J_PREFIX')
Else
	cCodCli := cCliPsq
	cLoja   := cLjPsq	
	cFilAnt := cFFatPsq
	cFilFat := cFFatPsq
	cPrefix := cPfxPsq
EndIf

If !Empty(cCodCli) .And. !Empty(cLoja) 
	cRet := "@G84_FILIAL = '" + cFilFat + "' AND G84_CLIENT = '" + cCodCli + "' AND G84_LOJA = '" + cLoja + "' "

	If cCampo == 'G9J_FATURA' .And. !Empty(cPrefix)
		cRet +=  " AND G84_PREFIX = '" + cPrefix + "' "
	EndIf
EndIf

Return cRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TA065BrwPsq()

Função que realiza a pesquisa do protocolo ou fatura no browser

@sample 	TURA065()
@return     oView                       
@author  	Servicos
@since   	16/01/2017
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Function TA065BrwPsq(nPesq, cPsqFil, cPsqPfx, cPsqFat, cPsqBar)

Local aArea   := GetArea()
Local cCodigo := ''
Local cFilAux := ''
Local cFilFat := ''
Local cPfxAux := ''
Local cPrefix := ''
Local cFatura := ''
Local cProtoc := IIF(nPesq == 1 .And. !Empty(cPsqBar), cPsqBar, cPsqFat)
Local nX, nY  := 1
Local nTamFil := TAMSX3('G84_FILIAL')[1]
Local nTamPfx := TAMSX3('G84_PREFIX')[1]
Local nTamFat := TAMSX3('G84_NUMFAT')[1]

If nPesq == 1		
	// pesquisa por protocolo
	DbSelectArea('G9I')
	G9I->(DbSetOrder(1))		// G9I_FILIAL+G9I_CODIGO
	If G9I->(DbSeek(xFilial('G9I') + cProtoc))
		cCodigo := G9I->G9I_CODIGO
		MsgInfo(I18N(STR0043, {cProtoc}))		// "Protocolo #1 encontrado. Clique em Fechar para ser direcionado." 
	Else
		MsgInfo(STR0042)		// "Protocolo não encontrado."
	EndIf
	G9I->(DbCloseArea())

Else
	// pesquisa por fatura
	If !Empty(cPsqBar)
		cFilAux := SUBSTR(cPsqBar, 1, nTamFil * 3)
		cPfxAux := SUBSTR(cPsqBar, (nTamFil * 3) + 1, (nTamPfx * 3))
		cFatura := SUBSTR(cPsqBar, (nTamFil * 3) + (nTamPfx * 3) + 1 , nTamFat)

		For nX := 1 TO nTamFil
			cFilFat +=  CHR(VAL(SUBSTRING(cFilAux, nY, 3)))
			nY := (nY + 3) 
		Next nIndexPre
	
		nY := 1
		For nX := 1 TO nTamPfx
			cPrefix += CHR(VAL(SubString(cPfxAux, nY, 3)))
			nY := (nY + 3) 
		Next nX
	Else
		cFilFat := cPsqFil
		cPrefix := cPsqPfx
		cFatura := cPsqFat
	EndIf
	
	DbSelectArea('G9J')
	G9J->(DbSetOrder(4))	// G9J_FILIAL+G9J_FILFAT+G9J_PREFIX+G9J_FATURA
	If G9J->(DbSeek(xFilial('G9J') + cFilFat + cPrefix + cFatura))
		cCodigo := G9J->G9J_CODIGO
		MsgInfo(I18N(STR0040, {cCodigo}))		// "Fatura encontrada no registro de código: #1"
	Else
		MsgInfo(STR0024)		// "Fatura não encontrada."
	EndIf
	G9J->(DbCloseArea())
EndIf

RestArea(aArea)

Return cCodigo

//------------------------------------------------------------------------------
/*/{Protheus.doc} TXFilFat

Funcao utilizada na consulta específica G84FAT

@sample	TXFilFat()
@param		cCodCli - Caractere, código do cliente
			cLoja - Caracter, loja do cliente
@return  	lRet - consulta realizada com sucesso ou não
@author  	Thiago Tavares 
@since	  	06/03/2017
@version 	12.1.14
/*/
//------------------------------------------------------------------------------
Function TXFilFat(cCodCli, cLoja)

Local aButtons := {}
Local aIndice  := {}
Local aRetorno := {}
Local cQuery   := ""          
Local lRet     := .F.
Local oLookUp  := Nil

cCodCli := IIF(!Empty(cCodCli), cCodCli, cCliPsq)
cLoja   := IIF(!Empty(cLoja)  , cLoja  , cLjPsq )

cQuery := " SELECT DISTINCT G84_FILIAL, 'TR50GetEmpFil(#' + G84_FILIAL + '#, #M0_FILIAL#)' M0_FILIAL " 
cQuery += " FROM " + RetSqlName("G84")
cQuery += " WHERE D_E_L_E_T_ = ' '
If !Empty(cCodCli) .And. !Empty(cLoja)
	cQuery += " AND G84_CLIENT = '" + cCodCli + "' AND G84_LOJA = '" + cLoja + "'"
EndIf
oLookUp := TurXLookUp():New(StrTran(cQuery, '#', '"'), {"G84_FILIAL"})
                                                       
oLookUp:AddIndice("Filial", "G84_FILIAL")

If oLookUp:Execute()
	lRet       := .T.
	aRetorno   := oLookUp:GetReturn()
	TxSetFilFat(aRetorno[1])
EndIf   

Return lRet