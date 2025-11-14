#INCLUDE "TURA066.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE 'FILEIO.CH'

Static aDocEnv := {}
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA066()

ENVIO DE ARQUIVOS - SIGATUR

@sample 	TURA066()
@return                             
@author  	ServiÃ§os
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Function TURA066()

Local cAliasQry := GetNextAlias()
Local cQuery    := ""
Local lExecute  := .F.

dbSelectArea("G84")
dbSelectArea("G85")
dbSelectArea("G86")
dbSelectArea("G8T")

If Pergunte("TURA066A",.T.)
	
	cQuery    := TURA066QRY()
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),cAliasQry, .F., .T.)
	
	(cAliasQry)->(dbGoTop())
	lExecute := !(cAliasQry)->(BOF())
	(cAliasQry)->(dbCloseArea())
		
	If lExecute
		FWExecView(IIF(MV_PAR10 == 1, STR0001, STR0045), 'TURA066', MODEL_OPERATION_UPDATE, , {|| .T. }) 	// "Envio de E-mail"     "Impressão"
	Else
		Help(,,"Tura066Exec",,STR0002,1,0) //"Não existem dados para exibição."
	EndIf
		
EndIf

Return()

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()

ENVIO DE ARQUIVOS - DEFINE MODELO DE DADOS (MVC) 

@sample 	TURA065()
@return     oModel                       
@author  	ServiÃ§os
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Static Function ModelDef()

Local oModel

Local oStruMAS := FWFormModelStruct():New()
Local oStruTIP := FWFormModelStruct():New()
Local oStruG4L 
Local oStruG84 

Local bCpoG4L  := {||} 
Local bCarga   := {|| {xFilial("SA1")}}

bCpoG4L  := {|x| AllTrim(x) $ "G4L_FILIAL,G4L_CODIGO,G4L_CLIENT,G4L_LOJA,G4L_CORP,G4L_EVENTO,G4L_LAZER" } 

oStruG4L := FWFormStruct(1,"G4L",bCpoG4L,/*lViewUsado*/)
oStruG84 := FWFormStruct(1,"G84",/*bAvalCampo*/,/*lViewUsado*/)

oStruMAS:AddField("","","CPO_MASTER","C",FwSizeFilial(),0)

oStruTIP:AddField("","","TIP_FILIAL" ,"C",FwSizeFilial(),0)
oStruTIP:AddField("","","TIP_LEGENDA","C",15,0,Nil,Nil,Nil,Nil,{|| "BR_VERDE"},Nil,Nil,.T.)
oStruTIP:AddField("","","TIP_TIPO"   ,"C",15,0,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.)
oStruTIP:AddField("","","TIP_CMPCLI" ,"C",TamSx3("G84_CMPCLI")[1],0,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.)
oStruTIP:AddField("","","TIP_PREFIX" ,"C",TamSx3("G84_PREFIX")[1],0,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.)
oStruTIP:AddField("","","TIP_NUMFAT" ,"C",TamSx3("G84_NUMFAT")[1],0,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.)
oStruTIP:AddField("","","TIP_EMAIL"  ,"C",250,0,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.)
oStruTIP:AddField("","","TIP_ARQUIVO","C",500,0,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.)

oStruG4L:AddField("",STR0003,"G4L_NOMECLI","C",TamSx3("A1_NOME")[1],0,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.) //"Nome"
oStruG4L:AddField("",STR0004,"G4L_CNPJCLI","C",TamSx3("A1_CGC" )[1],0,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.) //"CNPJ"   

oStruG84:AddField("",""     ,"G84_MARK"   ,"L",1  ,0,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.)
oStruG84:AddField("",""     ,"G84_PODE"   ,"L",1  ,0,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.)
oStruG84:AddField("",STR0005,"G84_LEGENDA","C",15 ,0,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.) //"Legenda"
oStruG84:AddField("",STR0012,"G84_XEMAIL" ,"C",250,0,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.)

oStruTIP:SetProperty("*"       ,MODEL_FIELD_WHEN    ,{||.F.})
oStruG4L:SetProperty("*"       ,MODEL_FIELD_WHEN    ,{||.F.})
oStruG84:SetProperty("*"       ,MODEL_FIELD_WHEN    ,{||.F.})
oStruG84:SetProperty("G84_MARK",MODEL_FIELD_WHEN    ,{||.T.})
oStruG84:SetProperty("*"       ,MODEL_FIELD_VALID   ,{||.T.})
oStruG84:SetProperty("G84_MARK",MODEL_FIELD_VALID   ,{||TURA066Mk()})
oStruG84:SetProperty("*"	   ,MODEL_FIELD_OBRIGAT	,.F.)	

oModel:= MPFormModel():New("TURA066",/*bPreValidacao*/,/*bPosVldMdl*/,/*bCommitMdl*/,/*bCancel*/)

oModel:AddFields("TAB_MASTER",/*cOwner*/  ,oStruMAS,/*bPreValidacao*/,/*bPosValidacao*/,  bCarga  )
oModel:AddGrid(  "G4L_ITENS" ,"TAB_MASTER",oStruG4L,/*bLinPre*/,/*bLinePost*/,/*bPreVal*/,/*bPosVldGrid*/,{|oGridG4L,lCopia| TURA066G4L(oGridG4L,lCopia)})
oModel:AddGrid(  "G84_ITENS" ,"G4L_ITENS" ,oStruG84,/*bLinPre*/,/*bLinePost*/,/*bPreVal*/,/*bPosVldGrid*/,{|oGridG84,lCopia| TURA066G84(oGridG84,lCopia,oModel:GetModel("G4L_ITENS"))})
oModel:AddGrid(  "TIP_ITENS" ,"G84_ITENS" ,oStruTIP,/*bLinPre*/,/*bLinePost*/,/*bPreVal*/,/*bPosVldGrid*/,/*{|oGridTIP,lCopia| TURA066TIP(oGridTIP,lCopia)}*/{|| {} })

oModel:SetRelation("G4L_ITENS",{{"G4L_FILIAL","xFilial('G4L')"}},G4L->(IndexKey(1)))
oModel:SetRelation("G84_ITENS",{{"G84_FILIAL","xFilial('G84')"},{"G84_CLIENT" ,"G4L_CLIENT"},{"G84_LOJA"   ,"G4L_LOJA"  },{"G84_CMPCLI" ,"G4L_CODIGO"}},"G84_FILIAL+G84_CLIENT+G84_LOJA+G84_CMPCLI")
oModel:SetRelation("TIP_ITENS",{{"TIP_FILIAL","xFilial('G4P')"},{"TIP_CMPCLI" ,"G84_CMPCLI"},{"TIP_PREFIX" ,"G84_PREFIX"},{"TIP_NUMFAT" ,"G84_NUMFAT"}},"TIP_FILIAL+TIP_CMPCLI+TIP_PREFIX+TIP_NUMFAT")

oModel:SetPrimaryKey({})

oModel:GetModel("TIP_ITENS"):SetNoInsertLine(.T.)
oModel:GetModel("TIP_ITENS"):SetNoDeleteLine(.T.)
oModel:GetModel("TIP_ITENS"):SetOptional(.T.)
oModel:GetModel("TIP_ITENS"):SetOnlyQuery(.T.)

oModel:GetModel("G4L_ITENS"):SetNoInsertLine(.T.)
oModel:GetModel("G4L_ITENS"):SetNoDeleteLine(.T.)
oModel:GetModel("G4L_ITENS"):SetOptional(.T.)
oModel:GetModel("G4L_ITENS"):SetOnlyQuery(.T.)

oModel:GetModel("G84_ITENS"):SetNoInsertLine(.T.)
oModel:GetModel("G84_ITENS"):SetNoDeleteLine(.T.)
oModel:GetModel("G84_ITENS"):SetOptional(.T.)
oModel:GetModel("G84_ITENS"):SetOnlyQuery(.T.)

oModel:SetDescription(STR0006) //"Envio Eletrônico de Fatura"

oModel:GetModel('TAB_MASTER'):SetDescription("MASTER")
oModel:GetModel('G4L_ITENS' ):SetDescription(STR0007) //"Complemento"
oModel:GetModel('G84_ITENS' ):SetDescription(STR0008) //"Faturas"
oModel:GetModel('TIP_ITENS' ):SetDescription(STR0009) //"Documentos"

oModel:SetActivate({|oModel| TURA066TIP(oModel) })

If mv_par10 == 1 //1=Envio de E-mail; 2=Impressão
	oModel:SetCommit({||TURA066ENV()} )
Else
	oModel:SetCommit({||TURA066PRT()} )
EndIf

Return(oModel)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()

ENVIO DE ARQUIVOS - DEFINE A INTERFACE DO CADASTRO (MVC) 

@sample 	TURA065()
@return     oView                       
@author  	ServiÃ§os
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Static Function ViewDef()

Local oView
Local oModel   := FWLoadModel('TURA066')
Local bCpoG4L  := {||} 

Local oStruTIP := FWFormViewStruct():New()
Local oStruG4L 
Local oStruG84 

bCpoG4L  := {|x| AllTrim(x) $ "G4L_CODIGO,G4L_CLIENT,G4L_LOJA,G4L_CORP,G4L_EVENTO,G4L_LAZER" } 

oStruTIP:AddField("TIP_LEGENDA" ,"01" ,""      ,STR0005 ,{STR0005},"C","@BMP"                      ,Nil,"" ,.F.,Nil,Nil,Nil,Nil,Nil,.T.,Nil,.F.) //"Legenda"
oStruTIP:AddField("TIP_TIPO"    ,"04" ,STR0010 ,STR0010 ,{STR0011},"C",PesqPict("G84","G84_CMPCLI"),Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.,Nil,.F.) //"Tipo"#"Tipo de Documento"

oStruG4L := FWFormStruct(2,"G4L",bCpoG4L,/*lViewUsado*/)
oStruG84 := FWFormStruct(2,"G84",/*bAvalCampo*/,/*lViewUsado*/)

oStruG4L:AddField("G4L_NOMECLI" ,"05" ,STR0003 ,STR0003 ,{STR0003},"C","@!"   ,Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.,Nil,.F.) //"Nome"
oStruG4L:AddField("G4L_CNPJCLI" ,"05" ,STR0004 ,STR0004 ,{STR0004},"C","@!"   ,Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.,Nil,.F.) //"CNPJ"

oStruG84:AddField("G84_MARK"    ,"01" ,""      ,""      , {}        ,"L" ,"@BMP"                      ,Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.,Nil,.F.)
oStruG84:AddField("G84_LEGENDA" ,"01" ,""      ,STR0005 , {STR0005} ,"C" ,"@BMP"                      ,Nil,"" ,.F.,Nil,Nil,Nil,Nil,Nil,.T.,Nil,.F.) //"Legenda"
oStruG84:AddField("G84_XEMAIL"  ,"06" ,STR0012 ,STR0012 , {STR0012} ,"C" ,PesqPict("G4P","G4P_EMAIL") ,Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.,Nil,.F.) //"E-mail"

oStruG84:RemoveField('G84_ENVIA')

oView := FWFormView():New()
oView:SetModel(oModel)

oView:AddGrid('VIEW_G4L',oStruG4L,'G4L_ITENS')
oView:AddGrid('VIEW_G84',oStruG84,'G84_ITENS')
oView:AddGrid('VIEW_TIP',oStruTIP,'TIP_ITENS')

oView:CreateHorizontalBox('SUPERIOR',33)
oView:CreateHorizontalBox('MEIO'    ,33)
oView:CreateHorizontalBox('INFERIOR',34)

oView:SetOwnerView('VIEW_G4L','SUPERIOR')
oView:SetOwnerView('VIEW_G84','MEIO'    )
oView:SetOwnerView('VIEW_TIP','INFERIOR')

oView:EnableTitleView('VIEW_G4L',STR0007) //'Complementos'
oView:EnableTitleView('VIEW_G84',STR0008) //'Faturas'
oView:EnableTitleView('VIEW_TIP',STR0009) //'Documentos'

oView:AddUserButton(STR0005,STR0005,{|| TURA066LGD() },,, ) //'Legenda'

oView:SetUpdateMessage(STR0006, STR0066) //"Envio Eletrônico de Fatura" # "Processo finalizado."

Return(oView)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA066G4L()

ENVIO DE ARQUIVOS

@sample 	TURA066()
@return     oView                       
@author  	Servicos
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Function TURA066G4L(oGridG4L,lCopia)

Local cAliasQry := GetNextAlias()
Local cQuery    := TURA066QRY()
Local nConta    := 0
Local nx        := 0
Local oStruct   := oGridG4L:GetStruct() 
Local aCampos   := oStruct:GetFields()  
Local aLoad     := {}

dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),cAliasQry, .F., .T.)

(cAliasQry)->(dbGoTop())

While (cAliasQry)->(!Eof())
	
	nConta++

	aAdd(aLoad,{nConta,Array(Len(aCampos))})
	
	For nx:=1 To Len(aCampos)
		If AllTrim(aCampos[nx,3]) == "G4L_FILIAL"
			aLoad[nConta,2,nx] := xFilial("G4L")
		
		ElseIf AllTrim(aCampos[nx,3]) == "G4L_LEGENDA"
			aLoad[nConta,2,nx] := "BR_VERDE"
		
		ElseIf AllTrim(aCampos[nx,3]) == "G4L_CODIGO"
			aLoad[nConta,2,nx] := (cAliasQry)->G4L_CODIGO
		
		ElseIf AllTrim(aCampos[nx,3]) == "G4L_CLIENT"
			aLoad[nConta,2,nx] := (cAliasQry)->G4L_CLIENT
	
		ElseIf AllTrim(aCampos[nx,3]) == "G4L_LOJA"
			aLoad[nConta,2,nx] := (cAliasQry)->G4L_LOJA
		
		ElseIf AllTrim(aCampos[nx,3]) == "G4L_CORP"
			aLoad[nConta,2,nx] := (cAliasQry)->G4L_CORP   == "T"
		
		ElseIf AllTrim(aCampos[nx,3]) == "G4L_EVENTO"
			aLoad[nConta,2,nx] := (cAliasQry)->G4L_EVENTO == "T"
		
		ElseIf AllTrim(aCampos[nx,3]) == "G4L_LAZER"
			aLoad[nConta,2,nx] := (cAliasQry)->G4L_LAZER  == "T"
		
		ElseIf AllTrim(aCampos[nx,3]) == "G4L_NOMECLI"
			aLoad[nConta,2,nx] := (cAliasQry)->A1_NOME
		
		ElseIf AllTrim(aCampos[nx,3]) == "G4L_CNPJCLI"
			aLoad[nConta,2,nx] := (cAliasQry)->A1_CGC
		
		Else
			aLoad[nConta,2,nx] := (cAliasQry)->&(aCampos[nx,3])
		
		EndIf
	Next
	
	(cAliasQry)->(dbSkip())
EndDo

(cAliasQry)->(dbCloseArea())

Return(aLoad)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA066G84()

ENVIO DE ARQUIVOS

@sample 	TURA066()
@return     oView                       
@author  	Servicos
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Function TURA066G84(oGridG84,lCopia,oModel)

Local cAliasQ2  := GetNextAlias()
Local cQuery    := TURA066QRY(2)
Local nConta    := 0
Local nx        := 0
Local oStruct   := oGridG84:GetStruct() 
Local aCampos   := oStruct:GetFields()  
Local aLoad     := {}
Local aAreaG84	:= G84->( GetArea() )
Local xAux

cquery += "AND G4L.G4L_CODIGO = '"+oModel:GetValue("G4L_CODIGO")+"' "

dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),cAliasQ2, .F., .T.)

(cAliasQ2)->(dbGoTop())

dbSelectArea("G84")
G84->(dbSetOrder(1))

While (cAliasQ2)->(!Eof())

	nConta++

	aAdd(aLoad,{nConta,Array(Len(aCampos))})
	
	For nx:=1 To Len(aCampos)

		If AllTrim(aCampos[nx,3]) == "G84_NOME"
			aLoad[nConta,2,nx] := (cAliasQ2)->A1_NOME
		ElseIf AllTrim(aCampos[nx,3]) == "G84_MARK"
			aLoad[nConta,2,nx] := .F.
		ElseIf AllTrim(aCampos[nx,3]) == "G84_PODE"
			aLoad[nConta,2,nx] := .F.
		ElseIf AllTrim(aCampos[nx,3]) == "G84_LEGENDA"
			aLoad[nConta,2,nx] := "BR_VERMELHO"
		ElseIf AllTrim(aCampos[nx,3]) == "G84_XEMAIL"
			aLoad[nConta,2,nx] := " "
		ElseIf (aCampos[nx,3] == "G84_MSGOBS")
			If G84->(dbSeek((cAliasQ2)->G84_FILIAL+(cAliasQ2)->G84_PREFIX+(cAliasQ2)->G84_NUMFAT))
				aLoad[nConta,2,nx] := G84->G84_MSGOBS
			EndIf
		ElseIf (aCampos[nx,3] == "G84_MOTDES")
			If G84->(dbSeek((cAliasQ2)->G84_FILIAL+(cAliasQ2)->G84_PREFIX+(cAliasQ2)->G84_NUMFAT))
				aLoad[nConta,2,nx] := G84->G84_MOTDES
			EndIf
		ElseIf (aCampos[nx,3] != "G84_ENVIA")
			If !(aCampos[nx,14]) //Não é campo virtual
				aLoad[nConta,2,nx] := (cAliasQ2)->&(aCampos[nx,3])
			ElseIf !Empty(aCampos[nx,11]) //Se for campo virtual, tenta executar o inicializador padrão
				xAux := &(AllTrim(Posicione('SX3',2,Padr(aCampos[nx,3] ,10),'X3_RELACAO')))
				If !Empty(xAux)
					aLoad[nConta,2,nx] := xAux
				EndIf
			EndIf
		EndIf	
	Next nx
	
	(cAliasQ2)->(dbSkip())
EndDo

(cAliasQ2)->(dbCloseArea())

RestArea( aAreaG84 )

Return(aLoad)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA066QRY()

ENVIO DE ARQUIVOS - QUERY

@sample 	TURA066()
@return     oView                       
@author  	Servicos
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Function TURA066QRY(nTipo)

Local cQuery    := ""
Local cTpVend   := ""
Default nTipo   := 1

If mv_par08 == 1
	cTpVend += "'1'"
EndIf
	
If mv_par09 == 1
	If !Empty(cTpVend)
		cTpVend += ","
	EndIf
	cTpVend += "'2'"
EndIf	

cQuery := "SELECT DISTINCT "

If nTipo == 1
	cQuery += "G4L.G4L_CODIGO, G4L.G4L_CLIENT, G4L.G4L_LOJA  , "
	cQuery += "G4L.G4L_CORP  , G4L.G4L_EVENTO, G4L.G4L_LAZER , " 
	cQuery += "SA1.A1_CGC    , SA1.A1_NOME "
Else
	cQuery += Tura066Q84()
EndIf

cQuery += "FROM 
cQuery += RetSqlName("SA1")+" SA1, "
cQuery += RetSqlName("G4L")+" G4L, "
cQuery += RetSqlName("G4P")+" G4P, "
cQuery += RetSqlName("G84")+" G84  "

cQuery += "WHERE "
cQuery += "SA1.A1_FILIAL  = '"+xFilial("SA1")+"' AND "
cQuery += "G4L.G4L_FILIAL = '"+xFilial("G4L")+"' AND "
cQuery += "G4P.G4P_FILIAL = '"+xFilial("G4P")+"' AND "
cQuery += "G84.G84_FILIAL = '"+xFilial("G84")+"' AND "
cQuery += "SA1.A1_COD     = G4L.G4L_CLIENT AND "
cQuery += "SA1.A1_LOJA    = G4L.G4L_LOJA   AND "
cQuery += "SA1.A1_COD     = G84.G84_CLIENT AND "
cQuery += "SA1.A1_LOJA    = G84.G84_LOJA   AND "
cQuery += "G4L.G4L_CODIGO = G84.G84_CMPCLI AND "
cQuery += "G4L.G4L_CODIGO = G4P.G4P_CODIGO AND "
cQuery += "G84.G84_EMISS  BETWEEN '"+Dtos(mv_par01)+"' AND '"+Dtos(mv_par02)+"' AND "
cQuery += "G84.G84_CLIENT BETWEEN '"+ StrTran(StrTran(mv_par04, '"', ''), "'", "") + "' AND '" + StrTran(StrTran(mv_par06, '"', ''), "'", "") + "' AND "
cQuery += "G84.G84_STATUS <> '2' AND "

cQuery += "G84.G84_PREFIX  BETWEEN '" + StrTran(StrTran(mv_par11, '"', ''), "'", "") + "' AND '" + StrTran(StrTran(mv_par12, '"', ''), "'", "") + "' AND "
cQuery += "G84.G84_NUMFAT  BETWEEN '" + StrTran(StrTran(mv_par13, '"', ''), "'", "") + "' AND '" + StrTran(StrTran(mv_par14, '"', ''), "'", "") + "' AND "

If mv_par03 <> 1
	cQuery += "G84.G84_LOJA   BETWEEN '" + StrTran(StrTran(mv_par05, '"', ''), "'", "") + "' AND '" + StrTran(StrTran(mv_par07, '"', ''), "'", "") + "' AND "
EndIf

If !Empty(cTpVend)
	cQuery += "G84.G84_TPFAT  IN ("+cTpVend+") AND "	
EndIf

cQuery += "SA1.D_E_L_E_T_ <> '*' AND "
cQuery += "G4L.D_E_L_E_T_ <> '*' AND "
cQuery += "G4P.D_E_L_E_T_ <> '*' AND "
cQuery += "G84.D_E_L_E_T_ <> '*'     "

Return(cQuery)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA066TIP()

ENVIO DE ARQUIVOS

@sample 	TURA066()
@return     oView                       
@author  	Servicos
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Function TURA066TIP(oModel)

Local nw        := 0
Local nx        := 0
Local ny        := 0
Local nz        := 0
Local nn        := 0
Local nPosDir   := 0

Local aTipos    := {STR0014,STR0015,STR0016,STR0017,STR0018,STR0019} //"Fatura","Nota Fiscal","Boleto","Rel. Fatura","Apurações","Fat. Fornecedor"
Local aDiretorio:= {STR0020,STR0021,STR0022,STR0023,STR0024,STR0025} //"FAT"   ,"NF"         ,"BOL"   ,"REL"        ,"APU"      ,"FOR"            
Local aRelDir   := {}

Local cCliEnv   := ""
Local cLojEnv   := ""
Local cComple   := ""
Local cNumFat   := ""
Local cEnvio    := ""
Local cTpVen    := ""
Local cCodEAd   := ""
Local cArquivo  := ""
Local cCaminho  := TURxMkDir()
Local cMailCont := ""
Local cAliasQry := GEtNextAlias()

Local oStruTIP  := oModel:GetModel("TIP_ITENS"):GetStruct() 
Local aCposTIP  := oStruTIP:GetFields() 
Local lPode     := .F.
Local lEnviado  := .T.

G3G->(dbSetOrder(1))
G4P->(dbSetOrder(1))
G67->(dbSetOrder(1))
G85->(dbSetOrder(1))
G86->(dbSetOrder(1))
SU5->(dbSetOrder(1))

oModel:GetModel("TIP_ITENS"):SetNoInsertLine(.F.)
oModel:GetModel("TIP_ITENS"):SetNoDeleteLine(.F.)

For nw := 1 To oModel:GetModel("G4L_ITENS"):Length()

	oModel:GetModel("G4L_ITENS"):GoLine(nw)
	cComple := oModel:GetModel("G4L_ITENS"):GetValue("G4L_CODIGO")
	cCliEnv := oModel:GetModel("G4L_ITENS"):GetValue("G4L_CLIENT")
	cLojEnv := oModel:GetModel("G4L_ITENS"):GetValue("G4L_LOJA"  )
	
	G4P->(dbSeek(xFilial("G4P")+cComple))
	
	For nx := 1 To oModel:GetModel("G84_ITENS"):Length()

		oModel:GetModel("G84_ITENS"):GoLine(nx)
		cPrefix   := oModel:GetModel("G84_ITENS"):GetValue("G84_PREFIX")
		cNumFat   := oModel:GetModel("G84_ITENS"):GetValue("G84_NUMFAT")
		cTpVen    := oModel:GetModel("G84_ITENS"):GetValue("G84_TPFAT" ) //1=Venda; 2=Apuração
		lEnviado  := oModel:GetModel("G84_ITENS"):GetValue("G84_ENVELE") == "1"

		cMailCont := ""

		If G86->(dbSeek(xFilial("G86")+cPrefix+cNumFat))
				
			While G86->(!Eof()) .And. G86->(G86_FILIAL+G86_PREFIX+G86_NUMFAT) == xFilial("G86")+cPrefix+cNumFat

				cEnvio  := G86->G86_TPAGRU	//1=Entidades Adicionais; 2=Solicitantes
	 			cCodEad := G86->G86_CODEAD //Entidade Adicional que pode estar na quebra
					
				BeginSQL Alias cAliasQry
						
					SELECT	DISTINCT G67.G67_CODEAD
					FROM	%Table:G67% G67
					WHERE	G67.%NotDel% 			   AND
							G67_FILIAL = %xFilial:G67% AND
							G67_CODIGO = %Exp:cComple% AND
							G67_TIPO   = %Exp:cTpVen%  AND
							G67_CODEAD = %Exp:cCodEad% AND
							G67_BASE   = %Exp:cEnvio%  AND
							G67_TPAGRU = '1'           AND
							G67_ENVIA  = '1'
								
				EndSQL
							
				(cAliasQry)->(dbGoTop())
							
				If (cAliasQry)->(!Eof())

					If G85->(dbSeek(xFilial("G85")+cPrefix+cNumFat))

						If cEnvio == "1" //1=Entidades Adicionais
	
							If G3G->(dbSeek(xFilial("G3G")+cCliEnv+cLojEnv+cCodEad+G85->G85_ITENT))
								If !Empty(G3G->G3G_EMAIL)
									If !AllTrim(G3G->G3G_EMAIL) $ cMailCont
										cMailCont += AllTrim(G3G->G3G_EMAIL)+" ; "
									EndIf
								EndIf
							EndIf
									
						ElseIf cEnvio == "2" //2=Solicitantes
							
							If SU5->(dbSeek(xFilial("SU5")+G85->G85_SOLIC))
								If !Empty(SU5->U5_EMAIL)
									If !AllTrim(SU5->U5_EMAIL) $ cMailCont
										cMailCont += AllTrim(SU5->U5_EMAIL)+" ; "
									EndIf
								EndIf
							EndIf
						EndIf

					EndIf

				EndIf
					
				(cAliasQry)->(dbCloseArea())
					
				G86->(dbSkip())
			EndDo

		EndIf
				
		If Empty(cMailCont)
			cMailCont := Iif(cTpVen == "1",AllTrim(G4P->G4P_EMAIL),AllTrim(G4P->G4P_EMAILR))
		Else
			cMailCont := Left(cMailCont,Len(AllTrim(cMailCont))-1)
		EndIf

		//AQUI EM DIANTE VALIDA OS DOCUMENTOS PARA ENVIO...
		lPode := .F.
		
		For ny:= 1 To Len(aTipos)
			
			If (mv_par10 == 1 .And. ((ny == 1 .And. G4P->G4P_ENVFAT == "1")   .Or. ;
				                     (ny == 2 .And. G4P->G4P_ENVNF  == "1")   .Or. ;
				                     (ny == 3 .And. G4P->G4P_ENVBOL == "1")   .Or. ;
				                     (ny == 4 .And. G4P->G4P_ENVREF == "1")   .Or. ;
				                     (ny == 5 .And. G4P->G4P_ENVREA == "1")   .Or. ;
				                     (ny == 6 .And. G4P->G4P_ENVFOR == "1"))) .Or. (mv_par10 == 2 .And. ny == 1) 

				lPode := G4P->G4P_ENVELE == '1'
			
				If 	!(oModel:GetModel("TIP_ITENS"):Length() == 1 .And. Empty( oModel:GetModel("TIP_ITENS"):GetValue("TIP_TIPO") ))
					nn := oModel:GetModel("TIP_ITENS"):AddLine()
				EndIf
				
				oModel:GetModel("TIP_ITENS"):GoLine(nn)
				
				cArquivo := cCaminho + "\" + TRXSTRTRAN(cCliEnv)+TRXSTRTRAN(cLojEnv)
				MakeDir(cArquivo)
				
				cArquivo := cArquivo + "\" + TRXSTRTRAN(cPrefix)+TRXSTRTRAN(cNumFat)
				MakeDir(cArquivo)
				
				MakeDir(cArquivo+"\"+aDiretorio[ny])				
				
				aRetDir := Directory(cArquivo+"\"+aDiretorio[ny]+"\*.*")
				
				If Len(aRetDir) > 0
					nPosDir := aScan(aDocEnv,{|x|	TRXSTRTRAN(x[2]) == TRXSTRTRAN(cCliEnv) .And. ;
													TRXSTRTRAN(x[3]) == TRXSTRTRAN(cLojEnv) .And. ;
													TRXSTRTRAN(x[4]) == TRXSTRTRAN(cNumFat) .And. ;
													TRXSTRTRAN(x[9]) == TRXSTRTRAN(cPrefix) })
					
					If nPosDir == 0							
						aAdd(aDocEnv,{lPode .And. !lEnviado,cCliEnv,cLojEnv,cNumFat,cMailCont,cArquivo,{},MV_PAR15,cPrefix})
						nPosDir := Len(aDocEnv)
					EndIf
					
					aAdd(aDocEnv[nPosDir,7],{aDiretorio[ny],aRetDir})
				EndIf
				
				For nz:=1 To Len(aCposTIP)
				
					If AllTrim(aCposTIP[nz,3]) == "TIP_FILIAL"
						oModel:GetModel("TIP_ITENS"):LoadValue(AllTrim(aCposTIP[nz,3]),xFilial("G4P"))
				
					ElseIf AllTrim(aCposTIP[nz,3]) == "TIP_LEGENDA"
						oModel:GetModel("TIP_ITENS"):LoadValue(AllTrim(aCposTIP[nz,3]),Iif(Len(aRetDir)>0,"BR_BRANCO","BR_PRETO"))
				
					ElseIf AllTrim(aCposTIP[nz,3]) == "TIP_TIPO"
						oModel:GetModel("TIP_ITENS"):LoadValue(AllTrim(aCposTIP[nz,3]),AllTrim(aTipos[ny]))
				
					ElseIf AllTrim(aCposTIP[nz,3]) == "TIP_CMPCLI"
						oModel:GetModel("TIP_ITENS"):LoadValue(AllTrim(aCposTIP[nz,3]),AllTrim(cComple))
				
					ElseIf AllTrim(aCposTIP[nz,3]) == "TIP_PREFIX"
						oModel:GetModel("TIP_ITENS"):LoadValue(AllTrim(aCposTIP[nz,3]),cPrefix)
				
					ElseIf AllTrim(aCposTIP[nz,3]) == "TIP_NUMFAT"
						oModel:GetModel("TIP_ITENS"):LoadValue(AllTrim(aCposTIP[nz,3]),cNumFat)
				
					ElseIf AllTrim(aCposTIP[nz,3]) == "TIP_EMAIL"
						oModel:GetModel("TIP_ITENS"):LoadValue(AllTrim(aCposTIP[nz,3]),AllTrim(cMailCont))
				
					ElseIf AllTrim(aCposTIP[nz,3]) == "TIP_ARQUIVO"
						oModel:GetModel("TIP_ITENS"):LoadValue(AllTrim(aCposTIP[nz,3]),AllTrim(cArquivo))
				
					Else
						oModel:GetModel("TIP_ITENS"):LoadValue(AllTrim(aCposTIP[nz,3]),"")
				
					EndIf
				Next nz
			
			EndIf
		Next ny
	
		oModel:GetModel("G84_ITENS"):LoadValue("G84_XEMAIL" , cMailCont )
		oModel:GetModel("G84_ITENS"):LoadValue("G84_PODE"   , lPode     )
		oModel:GetModel("G84_ITENS"):LoadValue("G84_MARK"   , lPode     )
		oModel:GetModel("G84_ITENS"):LoadValue("G84_LEGENDA", Iif(lPode,"BR_VERDE","BR_VERMELHO"))
		
		If lEnviado
			oModel:GetModel("G84_ITENS"):LoadValue("G84_LEGENDA","BR_AMARELO")
			oModel:GetModel("G84_ITENS"):LoadValue("G84_MARK"  , !lEnviado )
		EndIf 
	
	Next nx
	
Next nw

oModel:GetModel("G4L_ITENS"):GoLine(1)
oModel:GetModel("G84_ITENS"):GoLine(1)
oModel:GetModel("TIP_ITENS"):GoLine(1)

oModel:GetModel("TIP_ITENS"):SetNoInsertLine(.T.)
oModel:GetModel("TIP_ITENS"):SetNoDeleteLine(.T.)

Return(.T.)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA066Mk()

ENVIO DE ARQUIVOS - MARCA NA GRID

@sample 	TURA066()
@return     oView                       
@author  	Servicos
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Function TURA066Mk()

Local oModel  := FwModelActive()
Local oView   := FwViewActive()
Local lMark   := oModel:GetModel("G84_ITENS"):GetValue("G84_MARK"  )
Local lPode   := oModel:GetModel("G84_ITENS"):GetValue("G84_PODE"  )
Local cCliEnv := oModel:GetModel("G4L_ITENS"):GetValue("G4L_CLIENT")
Local cLojEnv := oModel:GetModel("G4L_ITENS"):GetValue("G4L_LOJA"  )
Local cPrefix := oModel:GetModel("G84_ITENS"):GetValue("G84_PREFIX")
Local cNumFat := oModel:GetModel("G84_ITENS"):GetValue("G84_NUMFAT")
Local nPos    := 0

If !lPode
	Help(,,"Tura066Select",,STR0026,1,0) //"Seleção inválida."
	oModel:GetModel("G84_ITENS"):LoadValue("G84_MARK",.F.)
Else
	nPos := aScan(aDocEnv,{|x|	TRXSTRTRAN(x[2]) == TRXSTRTRAN(cCliEnv) .And. ;
								TRXSTRTRAN(x[3]) == TRXSTRTRAN(cLojEnv) .And. ;
								TRXSTRTRAN(x[4]) == TRXSTRTRAN(cNumFat) .And. ;
								TRXSTRTRAN(x[9]) == TRXSTRTRAN(cPrefix) })
	If nPos > 0
		aDocEnv[nPos,1] := lMark
	EndIf
EndIf	

oView:Refresh()

Return(.T.)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA066ENV()

ENVIO DE ARQUIVOS - ENVIO DO EMAIL

@sample 	TURA066()
@return     oView                       
@author  	Servicos
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Function TURA066ENV()

Local nx       	:= 0
Local ny       	:= 0
Local nz       	:= 0
Local aRetorno 	:= {}
Local cParFrom 	:= SuperGetMv("MV_RELCTUR") //Na documentação pede para enviar pelo G4P_EMAIL. O parametro deve ser criado para o caso de não informar a conta.
Local cFrom     := AllTrim(IIf(Empty(MV_PAR15), cParFrom, MV_PAR15))
Local cTo      	:= ""
Local cSubject 	:= STR0027 //"Ref. documentos de faturamento"
Local cBody    	:= TURA066HTM()
Local cAnexo   	:= ""
Local cDoc      := ""
Local cNReduz   := ""
Local aAnexos  	:= {}
Local aCopied	:= {}
Local nHandle   := 0
Local cDirFile  := GetTempPath() + '\Log_Envio_Faturas\'
Local cArqLog	:= cDirFile + 'Envio_' + DToS(dDataBase) + '_' + FwTimeStamp() + '.log'
Local cLogEnvio := ''
Local lErro     := .F.
Local lRet      := .T.
Local cClient   := ''
Local cLoja     := ''

MakeDir(cDirFile)

// validando se os arquivos dos clientes marcdos foram encontrados
For nx := 1 To Len(aDocEnv)
	If !TR066CplCli(aDocEnv[nx])
		lRet := MsgYesNo(STR0047)	// "Para algumas faturas selecionadas não foram encontrados todos os arquivos a serem enviados, conforme parametrizado no Complemento de Cliente. Deseja que o e-mail seja enviado para o cliente mesmo assim?"
		Exit
	EndIf
Next nX

If lRet 
	If !Empty(cFrom) .And. TXVldEmail(cFrom)
		If Len(aDocEnv) > 0
			G84->(dbSetOrder(2))	// G84_FILIAL+G84_CLIENT+G84_LOJA+G84_PREFIX+G84_NUMFAT
			For nx := 1 To Len(aDocEnv)
				If aDocEnv[nx,1]
					cDoc := ''
				    cClient   := aDocEnv[nx, 2]
				    cLoja     := aDocEnv[nx, 3]
					cNReduz   := AllTrim(Posicione('SA1', 1, xFilial('SA1') + aDocEnv[nx, 2] + aDocEnv[nx, 3], 'A1_NREDUZ'))
					cLogEnvio += I18N(STR0048, {aDocEnv[nx, 2], aDocEnv[nx, 3], cNReduz})	// "- Cliente: #1 / Loja: #2 - #3"
					cLogEnvio += I18N(STR0049, {aDocEnv[nx, 9], aDocEnv[nx, 4]})			// "  Fatura: #1"
		
					cTo := AllTrim(aDocEnv[nx,5])
					If !Empty(cTo) .And. TXVldEmail(cTo)
						aAnexos := {}
						
						For ny := 1 To Len(aDocEnv[nx,7])
							For nz := 1 To Len(aDocEnv[nx,7,ny,2])
								aAdd(aAnexos,(aDocEnv[nx,6] + "\" + aDocEnv[nx,7,ny,1] + "\" + aDocEnv[nx,7,ny,2,nz,1]))
								cDoc += IIF(!Empty(cDoc), ', ', '') + aDocEnv[nx, 7, ny, 1]
							Next
						Next
						
						If Len(aAnexos) > 0
							cDoc := StrTran(cDoc, 'FAT', STR0039, ,1) //"faturas"
							cDoc := StrTran(cDoc, 'NF' , STR0040, ,1) //"notas fiscais"
							cDoc := StrTran(cDoc, 'BOL', STR0041, ,1) //"boletos"
							cDoc := IIF(At(',', cDoc) == 0, cDoc, StrTran(cDoc, ','  , STR0046, Len(Separa(cDoc, ',', .F.)) - 1, 1))	// " e"
							cLogEnvio += I18N(STR0050, {cDoc})	// "  Documento(s) enviado(s): #1"
									
							If MV_PAR16 == 1
								cAnexo := 	TRXSTRTRAN(aDocEnv[nx,6])+"\"+;
											TRXSTRTRAN(aDocEnv[nx,2])+    ;
											TRXSTRTRAN(aDocEnv[nx,3])+    ;
											TRXSTRTRAN(aDocEnv[nx,4])+".zip"
								
								If TURA66ZIP(aAnexos,cAnexo)
									aAnexos := {}
									aAdd(aAnexos,cAnexo)
								EndIf
							EndIf
														
							aCopied := TurCpyT2S(aAnexos)
							
							aRetorno := {}
							MsgRun(I18N(STR0051, {cNReduz}), STR0006, {|| aRetorno := TURXEnvMail(cFrom, cTo, '', cFrom, cSubject, cBody, aCopied)})		// "Enviando e-mail para o cliente #1..."		"Envio Eletrônico de Fatura"
							If aRetorno[1]		 
								cLogEnvio += I18N(STR0052 + CRLF, {cTo})		// "Documento(s) enviado(s) com sucesso para o(s) e-mail(s): #1"
								If G84->(dbSeek(xFilial("G84")+aDocEnv[nx,2]+aDocEnv[nx,3]+aDocEnv[nx,9]+aDocEnv[nx,4]))					
									RecLock("G84",.F.)
									G84->G84_ENVELE := "1"
									MsUnLock()
								EndIf
							Else				
								cLogEnvio += I18N(STR0053 + CRLF, {cTo, aRetorno[2]})		// "Documentos(s) não enviado(s). Houve falha no envio para o(s) e-mail(s): #1 (#2)"
								lErro     := .T.
							EndIf
						Else
							cLogEnvio += STR0059 + CRLF		// "Envio não realizado pois não foram encontrados arquivos a serem enviados, conforme parametrizado no respectivo Complemento de Cliente." 
							lErro     := .T.
						EndIf
					Else
						cLogEnvio += STR0061 + CRLF		// "Documentos(s) não enviado(s) porque nenhum e-mail para envio foi informado ou o e-mail informado não é válido."  
						lErro     := .T.
					EndIf
				EndIf
			Next
		Else
			cLogEnvio += STR0065 + CRLF		// "Envio não realizado pois não foram encontrados arquivos a serem enviados." 
			lErro     := .T.
		EndIf
	Else				
		cLogEnvio += I18N(STR0060, {CRLF})		// "Documentos(s) não enviado(s) porque nenhum e-mail de remetente foi informado ou e-mail informado não é válido. #1 Tente novamente informando um e-mail de remetente válido ou solicite ao administrador do sistema que o parâmetro de sistema MV_RELCTUR seja devidamente preenchido." 
		lErro     := .T.
	EndIf
Else
	cLogEnvio := I18N(STR0054, {CRLF})		// "Envio não realizado. #1 Para alguns clientes selecionados não foram encontrados arquivos a serem enviados, conforme parametrizado no Complemento de Cliente."
	lErro     := .T.
EndIf

aDocEnv := {}

// gravando o arquivo com o log de envio das apurações
nHandle := FCreate(cArqLog)
FSeek(nHandle, 0, FS_END)         
FWrite(nHandle, cLogEnvio, Len(cLogEnvio)) 
FClose(nHandle)

If FwAlertYesNo(IIF(!lErro, STR0055, STR0056) + STR0057, STR0058)		// "Processo finalizado com sucesso."  "Processo finalizado, mas ocorreram falhas."   " Deseja visualizar o LOG de envio?"   "Atenção" 
	ShellExecute('Open', cArqLog, '', GetTempPath(), 1)
EndIf                   

Return(.T.)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA066PRT()

ENVIO DE ARQUIVOS - PRINT DA FATURA (EM DESENVOLVIMENTO)

@sample 	TURA066()
@return     oView                       
@author  	Servicos
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Function TURA066PRT()

Local nx       := 0
Local ny       := 0
Local nz       := 0
Local nResult  := 0

Local cRootPath:= GetSrvProfString("RootPath","")

G84->(dbSetOrder(2))

For nX := 1 To Len(aDocEnv)

	If ( aDocEnv[nX,1] )
		
		For nY := 1 To Len(aDocEnv[nX,7])
		
			For nZ := 1 To Len(aDocEnv[nX,7,nY,2])
				
				aCopied := TurCpyT2S({aDocEnv[nX,6]+"\"+aDocEnv[nX,7,nY,1]+"\"+aDocEnv[nX,7,nY,2,nZ,1]})
				
				If ( At(":\",aDocEnv[nX,6]) == 0 )
					
					If ( Substr(cRootPath,Len(cRootPath),1) == "\" )
						cRootPath := Substr(cRootPath,1,Len(cRootPath)-1)
					Endif
					
					aCopied[1] := cRootPath + "\" + aCopied[1]
					
				Endif
				
				nResult := ShellExecute("Print", aCopied[1] ,"","", 0 )
				
			Next nZ
			
		Next nY

	EndIf

Next

aDocEnv := {}

Return(.T.)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA066HTM()

CONTROLE DE PROTOCOLO - PROTOCOLO 

@sample 	TURA065()
@return     oView                       
@author  	Servicos
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Function TURA066HTM()

Local cRdmakeBdy := SuperGetMv("MV_TURBDY",,"TURA66BDY()")
Local cHtml      := ""

If !Empty(cRdmakeBdy)
	cHtml := &(cRdmakeBdy)
Else
	cHtml := TURA66BDY()
EndIf

Return(cHtml)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA66BDY()

ENVIO DE ARQUIVOS - CORPO DO EMAIL

@sample 	TURA065()
@return     oView                       
@author  	Servicos
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Function TURA66BDY()

cHtml :=	'<html>'+;
				'<head>'+;
					'<style type="text/css">'+;
						'td { font-family:verdana; font-size:12px}'+;
						'p  { font-family:verdana; font-size:12px}'+;
					'</style>'+;
				'</head>'+;
				'<body>'+;
					'<p>' + STR0029 + '</p>' + ; 
					'<p>' + STR0030 + '</p>' + ;
					'<p>' + STR0031 + '<br>' + ;
					'<table cellpadding="2" width="100%">'+;
						'<tr>'+;
							'<td colspan="12" align="center" bgcolor="#08364D">'+;
							'<span style="color:white;font-size:12px;"><b>' + FWFilialName() + '<b></span>' + ;	
							'</td>'+;
						'</tr>'+;
					'</table>'+;
				'</body>'+;
			'</html>' 

Return(cHtml)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA66ZIP()

ENVIO DE ARQUIVOS - CAMPACTACAO DO ARQUIVO

@sample 	TURA065()
@return     oView                       
@author  	Servicos
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Function TURA66ZIP(aFiles,cFileFinal)
  
Local lRet := .T.
Local nRet := 99
local funcName := "FZip" 

If FindFunction(funcName) 
	nRet := &funcName.(cFileFinal,aFiles)
EndIf 
  
If nRet <> 0
	ConOut(STR0032+cFileFinal) //"Não foi possível criar o arquivo zip "
	lRet := .F.
Endif
  
Return(lRet)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA066LGD()

ENVIO DE ARQUIVOS - LEGENDA

@sample 	TURA065()
@return     oView                       
@author  	Servicos
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Function TURA066LGD()

Local aCores := {}

Aadd(aCores, {"BR_VERDE"    , OemToAnsi(STR0033)}) //"Nunca Enviado"
Aadd(aCores, {"BR_AMARELO"  , OemToAnsi(STR0034)}) //"Já Enviado"
Aadd(aCores, {"BR_VERMELHO" , OemToAnsi(STR0035)}) //"Inapto para Envio"
Aadd(aCores, {"BR_BRANCO"  	, OemToAnsi(STR0036)}) //"Possui Documento"
Aadd(aCores, {"BR_PRETO"  	, OemToAnsi(STR0037)}) //"Não Possui Documento"


BrwLegenda(STR0038,OemToAnsi(STR0005),aCores)//"Faturamento"#"Legenda"

Return(.T.)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TR066CplCli()

Verifica se já possui associação e pergunta se deseja associar os itens ainda não associados.

@sample 	 TR066CplCli(aDocEnv)
@return  	.T./.F.  
@author  	Cristiane Nishizaka
@since   	12/08/2016
@version  	12
/*/
//------------------------------------------------------------------------------------------
Static Function TR066CplCli(aDocEnv)

Local lRet 		:= .F.
Local lAux		:= .F.
Local cAliasTmp	:= GetNextAlias()
Local aParCCli	:= {}
Local cDoc		:= ""
Local nX		:= 0
Local nY		:= 0
 		
BeginSQL Alias cAliasTmp
	SELECT G4P_ENVFAT, G4P_ENVNF, G4P_ENVBOL
	FROM %table:G4P% G4P
	JOIN %table:G4L% G4L ON G4L.G4L_FILIAL = G4P.G4P_FILIAL AND G4L.G4L_CODIGO = G4P.G4P_CODIGO
	WHERE G4L.G4L_FILIAL = %xFilial:G4L%    AND 
          G4L.G4L_CLIENT = %Exp:aDocEnv[2]% AND
          G4L.G4L_LOJA   = %Exp:aDocEnv[3]% AND
          G4L.%NotDel%
EndSQL

(cAliasTmp)->(dbGoTop())
			
If (cAliasTmp)->(!Eof())
	If (cAliasTmp)->G4P_ENVFAT == "1" .Or. (cAliasTmp)->G4P_ENVNF == "1" .Or. (cAliasTmp)->G4P_ENVBOL == "1"
		aAdd(aParCCli, {"FAT", (cAliasTmp)->G4P_ENVFAT == "1"})
		aAdd(aParCCli, {"NF" , (cAliasTmp)->G4P_ENVNF  == "1"})
		aAdd(aParCCli, {"BOL", (cAliasTmp)->G4P_ENVBOL == "1"})	
	
		For nX := 1 To Len(aParCCli) 
			If aParCCli[nX][2]
				For nY := 1 To Len(aDocEnv[7]) // Procura o documento do tipo de envio parametrizado com sim
					If aParCCli[nX][1] == aDocEnv[7][nY][1]
						lAux := .T.
					EndIf
				Next nY
				If !lAux // Se não encontrar, retorna .F.
					cDoc += If(!Empty(cDoc),", ","")+aParCCli[nX][1]
				ElseIf nX < Len(aParCCli)
					lRet := .T.
					lAux := .F.
				EndIf
			EndIf
		Next nX
		
		If !Empty(cDoc)
			lRet := .F.
		EndIf
	EndIf
EndIf

(cAliasTmp)->(dbCloseArea())

Return lRet


/*/{Protheus.doc} Tura066Q84
Função para montagem de query relacionada a Fatura Turismo
@type function
@author osmar.junior
@since 29/08/2016
@version 1.0
@return ${cQueryAux}, ${Campos a serem agregados a consulta}
/*/Function Tura066Q84()
Local cQueryAux :=	'' 
Local aCampos :=		{} 
Local nCampos :=		1

	dbSelectArea("G84")
	aCampos := G84->(dbStruct())
	For nCampos := 1 To Len(aCampos)
		If (aCampos[nCampos][2] <> 'M')
			cQueryAux += " G84." + aCampos[nCampos][1] + ','
		EndIf
	Next nCampos
	
	cQueryAux += ' SA1.A1_NOME ' 	
		
Return cQueryAux