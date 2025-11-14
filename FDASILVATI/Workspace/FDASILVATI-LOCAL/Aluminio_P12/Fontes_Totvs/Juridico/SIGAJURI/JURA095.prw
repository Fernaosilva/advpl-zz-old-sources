#INCLUDE "JURA095.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE 'FWBROWSE.CH'
#INCLUDE "FWMVCDEF.CH"

//*******************************************************************************************
//Campos para montar o grupo de instancia, inclusão de campo NSZ_COD devido validação no SX9
//*******************************************************************************************
#DEFINE CAMPOSCAB 'NSZ_COD|NSZ_DCOMAR|NSZ_NUMPRO|NSZ_DLOC2N|NSZ_DLOC3N|NSZ_DNATUR|NSZ_DTIPAC|NSZ_PATIVO|NSZ_PPASSI|NSZ_DSITUA|NSZ_TIPOPR|NSZ_QTINCI|NSZ_QTVINC|NSZ_QTRELA|'
#DEFINE CAMPOSSOC 'NSZ_COD|NSZ_PATIVO|NSZ_PPASSI|NSZ_DSITUA|'
//-------------------------------------------
//Cabeçalho dos perfis Contrato e Procurações
//-------------------------------------------

Static aShow  := {{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,"Confirmar"},{.T.,"Fechar"},{.T.,Nil},{.T.,Nil}}
//Utilização de variável static para não utilizar a função FWAliasInDic a cada validação, comprometendo a performance das rotinas
Static lNY2InDic := Nil
Static lNYJInDic := Nil
Static lNYPInDic := Nil
Static cCajVinc  := '' // Necessário qdo for utilizado a tela de vincular processos.

Static cGrpRest  := JurGrpRest()

Static aModelos  := {}   //Modelos do Model com um campo que deve estar preenchido para poder copiar os dados.
Static oModelANT := Nil  //Modelo anterior para passagem dos valores para o modelo novo.
Static lCopiou   := .F.  //Controla o Setactive() do modelo para passa os dados do Modelo Anterior ao novo somente uma vez.

Static lXLiminar := .F.  //Variavel para controle de passagem de dados pela FwExecView().
Static cXStatus  := ''   //Variavel para inicializar o Status da liminar pela FwExecView().
Static cXObserv  := ''   //Variavel para inicializar a Observacao da liminar pela FwExecView().


//-------------------------------------------------------------------
/*/{Protheus.doc} JURA095
  Assuntos Juridicos

@author Romeu Calmon Braga Mendonça
@since 07/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
*/
Function JURA095(cProcesso)
Local  oBrowse
Public cGrpRest := JurGrpRest()
//RegToMemory("NSZ",.T.,,.F.)
oBrowse := FWMBrowse():New()
oBrowse:SetDescription(STR0007)
oBrowse:SetAlias( "NSZ" )
oBrowse:SetLocate()
oBrowse:DisableDetails()
oBrowse:SetCacheView(.F.)
//oBrowse:SetUseCursor(.F.)
JurSetLeg( oBrowse, "NSZ" )
//JurSetBSize( oBrowse )

oBrowse:Activate()

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
[n,1] Nome a aparecer no cabecalho
[n,2] Nome da Rotina associada
[n,3] Reservado
[n,4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - Simplesmente Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author Romeu Calmon Braga Mendonça
@since 07/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA095", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA095", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA095", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA095", 0, 5, 0, NIL } ) // "Excluir"

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Assuntos Juridicos

@author Romeu Calmon Braga Mendonça
@since 07/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel     := FWLoadModel( "JURA095" )
Local oStructNT9 := FWFormStruct( 2, "NT9", { | cCampo | JURCPO(cCampo, xFilial('NT9'), NSZ->NSZ_COD) } )
Local oStructNUQ := FWFormStruct( 2, "NUQ", { | cCampo | JURCPO(cCampo, xFilial('NUQ'), NSZ->NSZ_COD) } )
Local oStructNXY := FWFormStruct( 2, "NXY", { | cCampo | JURCPO(cCampo, xFilial('NXY'), NSZ->NSZ_COD) } )
Local oStructNYJ
Local oStructNYP
//***************************************
//Campos para montar o grupo de instancia
//***************************************
//Local oStruct    := FWFormStruct( 2, "NSZ", { | cCampo | JURCPO(cCampo, xFilial('NSZ'), NSZ->NSZ_COD) } )
Local oStruct    := FWFormStruct( 2, "NSZ", { | cCampo | J95VldCpo(cCampo, 'NSZ', NSZ->NSZ_COD) } )
Local oStruct2   := Nil
Local oModelSAVE
Local aBotoes    := {}
Local lChgAll	   := .F.
Local cTabs      := ''
Local lNUQ       := .T. // Indica se o Model NUQ está sendo usado, pois caso não esteja configurado nas guias dos assuntos jurídicos não será usado
Local lNT9       := .T. // Indica se o Model NT9 está sendo usado, pois caso não esteja configurado nas guias dos assuntos jurídicos não será usado
Local lNXY       := .T. // Indica se o Model NXY está sendo usado, pois caso não esteja configurado nas guias dos assuntos jurídicos não será usado
Local lNYJ       := FWAliasInDic("NYJ")		// Indica se o Model NXJ está sendo usado, pois caso não esteja configurado nas guias dos assuntos jurídicos não será usado
Local lNYP       := FWAliasInDic("NYP")		// Indica se o Model NYP está sendo usado, pois caso não esteja configurado nas guias dos assuntos jurídicos não será usado
Local lEnvTab    := (SuperGetMV('MV_JENVENT',, '2') == '1')

Default lNYJInDic := FWAliasInDic("NYJ")
Default lNYPInDic := FWAliasInDic("NYP")

lCopiou  := .F.  //Copiar do modelo antigo para o novo

If lNYJInDic
	oStructNYJ := FWFormStruct( 2, "NYJ", { | cCampo | JURCPO(cCampo, xFilial('NYJ'), NSZ->NSZ_COD) } ) //Unidades
EndIf

If lNYPInDic
	oStructNYP := FWFormStruct( 2, "NYP", { | cCampo | JURCPO(cCampo, xFilial('NYP'), NSZ->NSZ_COD) } ) //Acordo
EndIf

If Type("cTipoAsJ") == "U"
	cTabs := 'NUQ|NT9|NXY'
	If lNYJInDic
		cTabs += '|NYJ'
		oStructNYJ := FWFormStruct( 2, "NYJ" )
	EndIf

	If lNYPInDic
		cTabs += '|NYP'
		oStructNYJ := FWFormStruct( 2, "NYP" )
	EndIf

	cTipoAsJ := 'CFG' //Indica que se trata da configuração de papeis de trabalho feitos pelo SIGACFG

	oStructNT9 := FWFormStruct( 2, "NT9" )
	oStructNUQ := FWFormStruct( 2, "NUQ" )
	oStructNXY := FWFormStruct( 2, "NXY" )
	oStruct    := FWFormStruct( 2, "NSZ" )

Else
	cTabs := JA095TabAj(cTipoAsJ)
EndIf

If Type("c162TipoAs") == "U"
	c162TipoAs := 'CFG'
EndIf

If !("NUQ" $ cTabs)
	lNUQ := .F.
EndIf

If !("NT9" $ cTabs)
	lNT9 := .F.
EndIf

If !("NXY" $ cTabs)
	lNXY := .F.
EndIf

If !("NYJ" $ cTabs)
	lNYJ := .F.
EndIf

If !("NYP" $ cTabs)
	lNYP := .F.
EndIf

If c162TipoAs > '050' .And. c162TipoAs != 'CFG'
	c162TipoAs := JurGetDados('NYB', 1, xFilial('NYB') + c162TipoAs, 'NYB_CORIG')
EndIf

If cTipoAsJ != 'CFG'
	JGetNmFld(oStruct   , cTipoAsJ, c162TipoAs)
	JGetNmFld(oStructNUQ, cTipoAsJ, c162TipoAs)
	JGetNmFld(oStructNT9, cTipoAsJ, c162TipoAs)
	JGetNmFld(oStructNXY, cTipoAsJ, c162TipoAs)
	If lNYJInDic
		JGetNmFld(oStructNYJ, cTipoAsJ, c162TipoAs)
	EndIf
	If lNYPInDic
		JGetNmFld(oStructNYP, cTipoAsJ, c162TipoAs)
	EndIf
EndIf

If Type("c162TipoAs") == "C"
	If c162TipoAs $ "001/002/003/004/CFG"
		oStruct2 := FWFormStruct( 2, "NSZ", { | cCampo | AllTrim( cCampo ) + '|' $ CAMPOSCAB } )
	Else
		oStruct2 := FWFormStruct( 2, "NSZ", { | cCampo | AllTrim( cCampo ) + '|' $ CAMPOSSOC } )
	EndIf
EndIf


//***************************************************
//Para não aparecer as folders no grupo de instância
//***************************************************
oStruct2:aFolders := {}
//*******************************************************************************************************
//Campo é repetido no model devido rotina de validação na SX9 ao excluir registro, mas escondido no view
//*******************************************************************************************************
oStruct2:RemoveField( "NSZ_COD" )
oStruct:RemoveField( "NSZ_CPART1" )
oStruct:RemoveField( "NSZ_CPART2" )
oStruct:RemoveField( "NSZ_CPART3" )
oStruct:RemoveField( "NSZ_CRESCO" )
oStruct:RemoveField( "NSZ_CODRES" )

oStructNT9:RemoveField( "NT9_CAJURI" )
oStructNUQ:RemoveField( "NUQ_CAJURI" )
oStructNXY:RemoveField( "NXY_CAJURI" )
If lNYJInDic
	oStructNYJ:RemoveField( "NYJ_CAJURI" )
EndIf
If lNYPInDic
	oStructNYP:RemoveField( "NYP_CAJURI" )
EndIf

If !lEnvTab
	//valida se os campos estão na tela e caso estejam, retirar os mesmos.
	If (oStructNT9:HasField( "NT9_ENTIDA" ))
		oStructNT9:RemoveField( "NT9_ENTIDA" )
	Endif

	If (oStructNT9:HasField( "NT9_CODENT" ))
		oStructNT9:RemoveField( "NT9_CODENT" )
	Endif
ElseIf !IsBlind()
	//Envolvidos tabelados ativado
	J95CPONT9(oStructNT9, "NT9_TIPOCL")
	J95CPONT9(oStructNT9, "NT9_TFORNE")
	J95CPONT9(oStructNT9, "NT9_CEMPCL")
	J95CPONT9(oStructNT9, "NT9_LOJACL")
	J95CPONT9(oStructNT9, "NT9_CFORNE")
	J95CPONT9(oStructNT9, "NT9_LFORNE")
	J95CPONT9(oStructNT9, "NT9_NOME")
EndIf

oView := FWFormView():New()
oView:SetModel( oModel )

//Comum de todos
oView:AddField("JURA095_VIEW",oStruct,"NSZMASTER")
oView:CreateFolder("FOLDER_01")

//-------------------------------------------------
//Estrutura de telas para Consultivo
//-------------------------------------------------
If Type("c162TipoAs") == "C" .And. c162TipoAs == '005' //Consultivo
	oView:AddSheet("FOLDER_01", "ABA_01_01", STR0120 )
	oView:createHorizontalBox("BOX_01_F01_A01", 100,,,"FOLDER_01","ABA_01_01")
	oView:SetOwnerView( "JURA095_VIEW", "BOX_01_F01_A01"  )
//-------------------------------------------------
//Estrutura de telas para Contrato
//-------------------------------------------------
ElseIf Type("c162TipoAs") == "C" .And. c162TipoAs $ "006/007/008/009/010/011" //Contratos/Licitacoes/Procuracoes/Societario/Oficios/Marcas e Patentes
	oView:AddField( "JURA095_VIEW2"  , oStruct2  , "NSZMASTER2" )
	oView:AddSheet("FOLDER_01", "ABA_01_01", STR0120 ) //"Detalhe"

	oView:createHorizontalBox("BOX_01_F01_A011", 10,,,"FOLDER_01","ABA_01_01")
	oView:createHorizontalBox("BOX_01_F01_A01" , 90,,,"FOLDER_01","ABA_01_01")

	oView:SetOwnerView( "JURA095_VIEW"   , "BOX_01_F01_A01"  )
	oView:SetOwnerView( "JURA095_VIEW2"  , "BOX_01_F01_A011" )
Else
	oView:AddField( "JURA095_VIEW2"  , oStruct2  , "NSZMASTER2" )
	oView:AddSheet("FOLDER_01", "ABA_01_01", STR0007 )

	oView:createHorizontalBox("BOX_01_F01_A011", 30,,,"FOLDER_01","ABA_01_01")
	oView:createHorizontalBox("BOX_01_F01_A01" , 70,,,"FOLDER_01","ABA_01_01")

	oView:SetOwnerView( "JURA095_VIEW"   , "BOX_01_F01_A01"  )
	oView:SetOwnerView( "JURA095_VIEW2"  , "BOX_01_F01_A011" )
Endif

//Continuação da parte comum (Abas)
If lNUQ
	oView:AddGrid(  "JURA095_GRIDNUQ", oStructNUQ, "NUQDETAIL"  )
	oView:AddSheet("FOLDER_01", "ABA_01_02", IIF(c162TipoAs == '008', STR0130, STR0014) )//STR0130 "Unidades"  e STR0014 "Instâncias" )
	oView:createHorizontalBox("BOX_01_F01_A02" ,100,,,"FOLDER_01","ABA_01_02")
	oView:SetOwnerView( "JURA095_GRIDNUQ", "BOX_01_F01_A02"  )
	//oView:AddIncrementField( 'JURA095_GRIDNUQ', 'NUQ_COD' )
EndIf

If lNYJ
	oView:AddGrid(  "JURA095_GRIDNYJ", oStructNYJ, "NYJDETAIL"  )
	oView:AddSheet("FOLDER_01", "ABA_01_03", STR0130 ) //"Unidades"
	oView:createHorizontalBox("BOX_01_F01_A03" ,100,,,"FOLDER_01","ABA_01_03")
	oView:SetOwnerView( "JURA095_GRIDNYJ", "BOX_01_F01_A03"  )
EndIf

If lNT9
	oView:AddGrid(  "JURA095_GRIDNT9", oStructNT9, "NT9DETAIL"  )
	oView:AddSheet("FOLDER_01", "ABA_01_04", IIF(c162TipoAs == '008', STR0129, STR0010) )//STR0129 "Adm/Part. Acionária"  e STR0010 "Envolvidos" )
	oView:createHorizontalBox("BOX_01_F01_A04" ,100,,,"FOLDER_01","ABA_01_04")
	oView:SetOwnerView( "JURA095_GRIDNT9", "BOX_01_F01_A04"  )
	//oView:AddIncrementField( 'JURA095_GRIDNT9', 'NT9_COD' )
EndIf

If lNXY
	oView:AddGrid(  "JURA095_GRIDNXY", oStructNXY, "NXYDETAIL"  )
	oView:AddSheet("FOLDER_01", "ABA_01_05", STR0128 ) //"Aditivos"
	oView:createHorizontalBox("BOX_01_F01_A05" ,100,,,"FOLDER_01","ABA_01_05")
	oView:SetOwnerView( "JURA095_GRIDNXY", "BOX_01_F01_A05"  )
	oView:AddIncrementField( 'JURA095_GRIDNXY', 'NXY_COD' )
EndIf

If lNYP
	oView:AddGrid(  "JURA095_GRIDNYP", oStructNYP, "NYPDETAIL"  )
	oView:AddSheet("FOLDER_01", "ABA_01_06", STR0205 )  //"Acordos"
	oView:createHorizontalBox("BOX_01_F01_A06" ,100,,,"FOLDER_01","ABA_01_06")
	oView:SetOwnerView( "JURA095_GRIDNYP", "BOX_01_F01_A06"  )
EndIf

oView:SetDescription( STR0007 ) // "Assuntos Juridicos"
oView:EnableControlBar( .T. )

If Existblock( 'JA95RETBOT' )
	aBotoes := Execblock('JA95RETBOT', .F., .F.)
EndIf

if Type("c162TipoAs") == "C" .And. c162TipoAs $ "001/002/003/004/008"
	If ( Empty(aBotoes) .Or. (Valtype( aBotoes ) == 'A' .And. aScan(aBotoes, {|x| AllTrim(x)=="BT01"} ) <= 0 ) ) .And. JA162AcRst('01')
		oView:AddUserButton( STR0040, "APTIMG32", { | oView | oModelSAVE := FWModelActive(), MenuPop(FwFldGet('NSZ_FILIAL'), FwFldGet('NSZ_CPRORI'), FwFldGet('NSZ_COD'),oView,c162TipoAs), FWModelActive(oModelSAVE),oView:Refresh()})
	EndIf
Endif //"Incidentes"

if Type("c162TipoAs") == "C" .And. c162TipoAs $ "001/002/003/004/009"
	If ( Empty(aBotoes) .Or. (Valtype( aBotoes ) == 'A' .And. aScan(aBotoes, {|x| AllTrim(x)=="BT02"} ) <= 0 ) ) .And. JA162AcRst('02') .And. NSZ->NSZ_TIPOAS <> '08'
		oView:AddUserButton( STR0064, "GACIMG32", { | oView | oModelSAVE := FWModelActive(), JA095Tela(FwFldGet('NSZ_FILIAL'), FwFldGet('NSZ_COD'),'2',c162TipoAs), FWModelActive(oModelSAVE),oView:Refresh()} )
	EndIf
Endif	//"Vinculados"

If ( Empty(aBotoes) .Or. (Valtype( aBotoes ) == 'A' .And. aScan(aBotoes, {|x| AllTrim(x)=="BT03"} ) <= 0 ) ) .And. JA162AcRst('03')
	oView:AddUserButton( STR0016, "CLIPS",    { | oView | MenuAnexos(lNUQ,oModel) } )
EndIf //"Anexos"

If  !IsInCallStack('JURA100TOK')
	If ( Empty(aBotoes) .Or. (Valtype( aBotoes ) == 'A' .And. aScan(aBotoes, {|x| AllTrim(x)=="BT04"} ) <= 0 ) ) .And. JA162AcRst('04')
	 	oView:AddUserButton( STR0015, "PCOIMG32",{ |oView| IIF(J95AcesBtn(), (oModelSAVE := FWModelActive(), JCall100(FwFldGet('NSZ_COD'),.F.,@oModelSAVE,aModelos,lChgAll,FwFldGet('NSZ_FILIAL')), FWModelActive(oModelSAVE)),)})
	EndIf //"Andamentos"
EndIf

If ( Empty(aBotoes) .Or. (Valtype( aBotoes ) == 'A' .And. aScan(aBotoes, {|x| AllTrim(x)=="BT05"} ) <= 0 ) ) .And. JA162AcRst('05')
	oView:AddUserButton( STR0030, "AGENDA",   { | oView | IIF(J95AcesBtn(), (oModelSAVE := FWModelActive(), JCall106(FwFldGet('NSZ_COD'),.F.,lChgAll, FwFldGet('NSZ_FILIAL')), FWModelActive(oModelSAVE)),)})
EndIf //"Follow-ups"

if Type("c162TipoAs") == "C" .And. c162TipoAs $ "008"
	If ( Empty(aBotoes) .Or. (Valtype( aBotoes ) == 'A' .And. aScan(aBotoes, {|x| AllTrim(x)=="BT12"} ) <= 0 ) ) .And. JA162AcRst('15') .And. 'MATRIZ' $ cGrpRest
	// ANALISAR A HIPOTESE DE ADICIONAR A FUNÇÃO J95AcessBtn()
		oView:AddUserButton( STR0132, "GACIMG32", { | oView | oModelSAVE := FWModelActive(), JCall124(FwFldGet('NSZ_COD')), FWModelActive(oModelSAVE)} )
	EndIf
Endif	//"Concessões"

If Type("c162TipoAs") == "C" .And. c162TipoAs $ "001/002/003/004"
	If ( Empty(aBotoes) .Or. (Valtype( aBotoes ) == 'A' .And. aScan(aBotoes, {|x| AllTrim(x)=="BT06"} ) <= 0 ) ) .And. JA162AcRst('06')
		oView:AddUserButton( STR0031, "BUDGET",   { | oView | IIF(J95AcesBtn(), (oModelSAVE := FWModelActive(), JCall094(FwFldGet('NSZ_COD'), oModelSAVE,, lChgAll, FwFldGet('NSZ_FILIAL')), FWModelActive(oModelSAVE)),)})
	EndIf //"Valores"

	If ( Empty(aBotoes) .Or. (Valtype( aBotoes ) == 'A' .And. aScan(aBotoes, {|x| AllTrim(x)=="BT07"} ) <= 0 ) ) .And. JA162AcRst('07')
		oView:AddUserButton( STR0032, "COMPTITL", { | oView | IIF(J95AcesBtn(), (oModelSAVE := FWModelActive(), JCall098(FwFldGet('NSZ_COD'),lChgAll,FwFldGet('NSZ_FILIAL') ), FWModelActive(oModelSAVE)),) } )
	EndIf //"Garantias"

	If ( Empty(aBotoes) .Or. (Valtype( aBotoes ) == 'A' .And. aScan(aBotoes, {|x| AllTrim(x)=="BT08"} ) <= 0 ) ) .And. JA162AcRst('08')
		oView:AddUserButton( STR0033, "LJPRECO",  { | oView | IIF(J95AcesBtn(), (oModelSAVE := FWModelActive(), JCall099(FwFldGet('NSZ_COD'),lChgAll,FwFldGet('NSZ_FILIAL')), FWModelActive(oModelSAVE)),) } )
	EndIf //"Despesas"

	If ( Empty(aBotoes) .Or. (Valtype( aBotoes ) == 'A' .And. aScan(aBotoes, {|x| AllTrim(x)=="BT09"} ) <= 0 ) ) .And. JA162AcRst('09') .And. lNUQ
		oView:AddUserButton( STR0034, "ESTIMG32", { | oView | IIF(J95AcesBtn(), (oModelSAVE := FWModelActive(), IIF(JUR095Cont(FwFldGet('NSZ_COD'), ;
		FwFldGet('NUQ_COD'), FwFldGet('NUQ_CCORRE')), JCall088(FwFldGet('NSZ_COD'), FwFldGet('NUQ_INSTAN'), FwFldGet('NUQ_CCORRE'), ;
		FwFldGet('NUQ_LCORRE'),Nil,Nil,Nil,lChgAll,FwFldGet('NUQ_FILIAL')),),FWModelActive(oModelSAVE)),)})
	EndIf //"Contr.Corr"

	If ( Empty(aBotoes) .Or. (Valtype( aBotoes ) == 'A' .And. aScan(aBotoes, {|x| AllTrim(x)=="BT10"} ) <= 0 ) ) .And. JA162AcRst('10')
		oView:AddUserButton( STR0077, "ALT_CAD",  { | oView | IIF(J95AcesBtn(), (MenuFatura(oView,lChgAll)),)} )
	EndIf //"Faturamento"
Endif

If ( Empty(aBotoes) .Or. (Valtype( aBotoes ) == 'A' .And. aScan(aBotoes, {|x| AllTrim(x)=="BT11"} ) <= 0 ) ) .And. JA162AcRst('11')
	oView:AddUserButton( STR0101,"CTBREPLA", { | oView | IIF(J95AcesBtn(), (J095MenuHist(oView)),)})
Endif //"Histórico"

If ( Empty(aBotoes) .Or. (Valtype( aBotoes ) == 'A' .And. aScan(aBotoes, {|x| AllTrim(x)=="BT13"} ) <= 0 ) ) .And. JA162AcRst('17')
	oView:AddUserButton( STR0142, "GACIMG32", { | oView | oModelSAVE := FWModelActive(), JA095Tela(FwFldGet('NSZ_FILIAL'),FwFldGet('NSZ_COD'),'3',c162TipoAs), FWModelActive(oModelSAVE),oView:Refresh()} )
EndIf //"Relacionados"

If Existblock( 'JA95VIEW' )
	ExecBlock( 'JA95VIEW', .F., .F., oView )
EndIf

If Type("c162TipoAs") == "C" .And. !Empty(cGrpRest)// .And. !('MATRIZ' $ cGrpRest)
	If !(JA162AcRst('14',3) .Or. JA162AcRst('14',4) .Or. JA162AcRst('14',5))
		oView:SetViewProperty("*","DISABLELOOKUP")
	EndIf
Endif

If Type("c162TipoAs") == "C" .And. c162TipoAs == '006'
	oStruct:setProperty("NSZ_SITUAC",  MVC_VIEW_COMBOBOX, {STR0158,STR0160})
EndIf

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Assuntos Juridicos
@author Romeu Calmon Braga Mendonça
@since 07/07/09
@version 1.0
@obs NSZMASTER - Dados do Assuntos Juridicos
/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local nAux       := 0
Local oStructNT9 := FWFormStruct( 1, "NT9" )
Local oStructNUQ := FWFormStruct( 1, "NUQ" )
Local oStructNXY := FWFormStruct( 1, "NXY" )
Local oStructNYJ
Local oStructNYP
//***************************************
//Campos para montar o grupo de instancia
//***************************************
Local oStruct    := FWFormStruct( 1, "NSZ")
Local oStruct2   := Nil //FWFormStruct( 1, "NSZ", { | cCampo |  AllTrim( cCampo ) + '|' $ CAMPOSCAB } )
//*********************************************************************************************
// Inclusão apenas no model para apagar os registros relacionados ao excluir o registro da NSZ
//*********************************************************************************************/
Local oStructNUV := FWFormStruct( 1, "NUV" )
Local cTabs      := ''
Local lNUQ       := .T. // Indica se o Model NUQ está sendo usado, pois caso não esteja configurado nas guias dos assuntos jurídicos não será usado
Local lNT9       := .T. // Indica se o Model NT9 está sendo usado, pois caso não esteja configurado nas guias dos assuntos jurídicos não será usado
Local lNXY       := .T. // Indica se o Model NXY está sendo usado, pois caso não esteja configurado nas guias dos assuntos jurídicos não será usado
Local lNYJ       := .T. // Indica se o Model NYJ está sendo usado, pois caso não esteja configurado nas guias dos assuntos jurídicos não será usado
Local lNYP       := .T. // Indica se o Model NXP está sendo usado, pois caso não esteja configurado nas guias dos assuntos jurídicos não será usado

Default lNYJInDic := FWAliasInDic("NYJ")
Default lNYPInDic := FWAliasInDic("NYP")

oModelANT := FwModelActive(,.T.) //Obtem o ultimo modelo ativo, qdo vem do JURA100 pode ser o primeiro Modelo do JURA095.

If  (ValType(oModelANT) != 'O') .Or. (oModelANT:cID != "JURA095") .Or. IsInCallStack("JA095Tela") .Or. !IsInCallStack("JURA100TOK")
	oModelANT := nil  //Se nao for o modelo do JURA095 anterior anula o modelo ou se a janela de vinculados/relacionados ou incidentes estiver aberta.
EndIf

If lNYJInDic
	oStructNYJ := FWFormStruct( 1, "NYJ" )
EndIf

If lNYPInDic
	oStructNYP := FWFormStruct( 1, "NYP" )
EndIf

If Type("cTipoAsJ") == "U"
	cTabs := 'NUQ|NT9|NXY'
	If lNYJInDic
		cTabs += '|NYJ'
	EndIf
	If lNYPInDic
		cTabs += '|NYP'
	EndIf
	cTipoAsJ := 'CFG' //Indica que se trata da configuração de papeis de trabalho feitos pelo SIGACFG
Else
	cTabs := JA095TabAj(cTipoAsJ)
EndIf

If Type("c162TipoAs") == "U"
	c162TipoAs := 'CFG'
EndIf

If !("NUQ" $ cTabs)
	lNUQ := .F.
EndIf

If !("NT9" $ cTabs)
	lNT9 := .F.
EndIf

If !("NXY" $ cTabs)
	lNXY := .F.
EndIf

If !("NYJ" $ cTabs)
	lNYJ := .F.
Else
	If !lNYJInDic
		lNYJ := .F.
		lNUQ := .T.
	EndIf
EndIf

If lNYPInDic
	If !("NYP" $ cTabs)
		lNYP := .F.
	EndIf
Else
	lNYP := .F.
EndIF

If c162TipoAs > '050' .And. c162TipoAs != 'CFG'
	c162TipoAs := JurGetDados('NYB', 1, xFilial('NYB') + c162TipoAs, 'NYB_CORIG')
EndIf

If Type("c162TipoAs") == "C"
	If c162TipoAs $ "001/002/003/004/CFG"
		oStruct2 := FWFormStruct( 1, "NSZ", { | cCampo | AllTrim( cCampo ) + '|' $ CAMPOSCAB } )
	Else
		oStruct2 := FWFormStruct( 1, "NSZ", { | cCampo | AllTrim( cCampo ) + '|' $ CAMPOSSOC } )
	EndIf
Endif

//*********************************************************************************************
//Alteração de propriedade do campo NSZ_COD para não incluir registro em branco
//*********************************************************************************************
nAux := aScan( oStruct2:aFields, {  |aX| PadR( aX[3], 10 ) == PadR( 'NSZ_COD', 10 ) } )
//obrigatório?
oStruct2:aFields[nAux][10] := .F.
//inicializador padrão
oStruct2:aFields[nAux][11] := {|A,B,C| FWINITCPO(A,B,C), LRETORNO := IF(!INCLUI,NSZ->NSZ_COD,''),FWCLOSECPO(A,B,C,.T.),LRETORNO }
// virtual?
oStruct2:aFields[nAux][14] := .T.

oStructNT9:RemoveField( "NT9_CAJURI" )
oStructNUQ:RemoveField( "NUQ_CAJURI" )
oStructNUV:RemoveField( "NUV_CAJURI" )
oStructNXY:RemoveField( "NXY_CAJURI" )
If lNYJInDic
	oStructNYJ:RemoveField( "NYJ_CAJURI" )
EndIf
If lNYPInDic
	oStructNYP:RemoveField( "NYP_CAJURI" )
EndIf

J95AtSalDb() //Atualiza saldo antes de montar o modelo


//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA095", /*Pre-Validacao*/, {|oX| JURA095TOK(oX, lNUQ, lNT9, lNXY, lNYJ, lNYP)}/*Pos-Validacao*/,{|oX| JA095CMT(oX) }/*Commit*/,/*Cancel*/)
oModel:AddFields( "NSZMASTER", NIL, oStruct , /*Pre-Validacao*/,/*Pos-Validacao*/ )

//--------------------------------------
//Estrutura para Contratos, Procurações e Societário
//--------------------------------------

oModel:AddFields( "NSZMASTER2", "NSZMASTER", oStruct2, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetOnlyQuery( "NSZMASTER2", .T. )
JurSetRules( oModel, "NSZMASTER",, "NSZ" )

aModelos := {} //Ira obter os modelos utilizados pelo usuario para a passagem de valores do Modelo Anterior ao Modelo novo.

If Type("c162TipoAs") == "C" .And. c162TipoAs $ '006/007/008/009/010/011'

	If lNT9
		oModel:AddGrid( "NT9DETAIL", "NSZMASTER" /*cOwner*/, oStructNT9, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
		If Type("c162TipoAs") == "C" .And. c162TipoAs $ '008'
			oModel:GetModel( "NT9DETAIL" ):SetDescription( STR0129 ) // "Adm/Part. Acionária"
		Else
			oModel:GetModel( "NT9DETAIL" ):SetDescription( STR0010 ) // "Envolvidos"
		EndIf
		oModel:GetModel( "NT9DETAIL" ):SetUniqueLine( { "NT9_COD" } )
		oModel:SetRelation( "NT9DETAIL", { { "NT9_FILIAL", "XFILIAL('NT9')" }, { "NT9_CAJURI", "NSZ_COD" } }, NT9->( IndexKey( 1 ) ) )
		JurSetRules( oModel, "NT9DETAIL",, "NT9" )
	EndIf

	If Type("c162TipoAs") == "C" .And. c162TipoAs $ '006/010' .And. lNXY
		oModel:AddGrid( "NXYDETAIL", "NSZMASTER" /*cOwner*/, oStructNXY, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
		oModel:GetModel( "NXYDETAIL" ):SetDescription( STR0128 ) // "Aditivo"
		oModel:GetModel( "NXYDETAIL" ):SetUniqueLine( { "NXY_COD" } )
		oModel:SetRelation( "NXYDETAIL", { { "NXY_FILIAL", "XFILIAL('NXY')" }, { "NXY_CAJURI", "NSZ_COD" } }, NXY->( IndexKey( 1 ) ) )
		JurSetRules( oModel, "NXYDETAIL",, "NXY" )
		oModel:SetOptional( "NXYDETAIL" , .T. )
	EndIf

  If Type("c162TipoAs") == "C" .And. c162TipoAs $ '008/009' .AND. lNYJ
		oModel:AddGrid( "NYJDETAIL", "NSZMASTER" /*cOwner*/, oStructNYJ, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
		oModel:GetModel( "NYJDETAIL" ):SetDescription( STR0130) // "Unidades"
		oModel:GetModel( "NYJDETAIL" ):SetUniqueLine( { "NYJ_COD" } )
		oModel:SetRelation( "NYJDETAIL", { { "NYJ_FILIAL", "XFILIAL('NYJ')" }, { "NYJ_CAJURI", "NSZ_COD" } }, NYJ->( IndexKey( 1 ) ) )
		oModel:SetOptional( "NYJDETAIL" , .T. )
		JurSetRules( oModel, "NYJDETAIL",, "NYJ" )
	EndIf

	If Type("c162TipoAs") == "C" .And. c162TipoAs $ '008/009' .AND. lNUQ
		oModel:AddGrid( "NUQDETAIL", "NSZMASTER" /*cOwner*/, oStructNUQ, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
		oModel:GetModel( "NUQDETAIL" ):SetDescription( STR0097 ) // "Instâncias"
		oModel:GetModel( "NUQDETAIL" ):SetUniqueLine( { "NUQ_COD" } )
		oModel:SetRelation( "NUQDETAIL", { { "NUQ_FILIAL", "XFILIAL('NUQ')" }, { "NUQ_CAJURI", "NSZ_COD" } }, NUQ->( IndexKey( 1 ) ) )
		JurSetRules( oModel, "NUQDETAIL",, "NUQ" )
	EndIf

	oModel:AddGrid( "NUVDETAIL", "NSZMASTER" /*cOwner*/, oStructNUV, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
	oModel:GetModel( "NUVDETAIL" ):SetUniqueLine( { "NUV_COD" } )
	oModel:SetRelation( "NUVDETAIL", { { "NUV_FILIAL", "XFILIAL('NUV')" }, { "NUV_CAJURI", "NSZ_COD" } }, NUV->( IndexKey( 2 ) ) )
	oModel:SetOptional( "NUVDETAIL" , .T. )

	If Type("c162TipoAs") == "C" .And. c162TipoAs == '006'
		oModel:SetDescription( STR0123 )   //Contratos
		oModel:GetModel( "NSZMASTER" ):SetDescription( STR0123 )
	ElseIf Type("c162TipoAs") == "C" .And. c162TipoAs == '007'
		oModel:SetDescription( STR0124 )  //Procurações
		oModel:GetModel( "NSZMASTER" ):SetDescription( STR0124 )
	ElseIf Type("c162TipoAs") == "C" .And. c162TipoAs == '008'
		oModel:SetDescription( STR0122 )  //Societário
		oModel:GetModel( "NSZMASTER" ):SetDescription( STR0122 )
	ElseIf Type("c162TipoAs") == "C" .And. c162TipoAs == '009'
		oModel:SetDescription( STR0123 )  //Ofícios
		oModel:GetModel( "NSZMASTER" ):SetDescription( STR0123 )
	ElseIf Type("c162TipoAs") == "C" .And. c162TipoAs == '010'
		oModel:SetDescription( STR0172 )  //Licitações
		oModel:GetModel( "NSZMASTER" ):SetDescription( STR0172 )
	ElseIf Type("c162TipoAs") == "C" .And. c162TipoAs == '011'
		oModel:SetDescription( STR0171 )  //Marcas e Patentes
		oModel:GetModel( "NSZMASTER" ):SetDescription( STR0171 )
	EndIf

Else

	If Type("c162TipoAs") == "C" .And. !(c162TipoAs $ '005')
		If lNT9
			aAdd(aModelos, {"NT9DETAIL","NT9_CEMPCL"})
			oModel:AddGrid( "NT9DETAIL", "NSZMASTER" /*cOwner*/, oStructNT9, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
			oModel:GetModel( "NT9DETAIL" ):SetDescription( STR0096 ) // "Envolvidos"
			oModel:GetModel( "NT9DETAIL" ):SetUniqueLine( { "NT9_COD" } )
			oModel:SetRelation( "NT9DETAIL", { { "NT9_FILIAL", "XFILIAL('NT9')" }, { "NT9_CAJURI", "NSZ_COD" } }, NT9->( IndexKey( 1 ) ) )
			JurSetRules( oModel, "NT9DETAIL",, "NT9" )
		EndIf
		If lNUQ
			aAdd(aModelos, {"NUQDETAIL", "NUQ_NUMPRO"})
			oModel:AddGrid( "NUQDETAIL", "NSZMASTER" /*cOwner*/, oStructNUQ, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
			oModel:GetModel( "NUQDETAIL" ):SetDescription( STR0097 ) // "Instâncias"
			oModel:GetModel( "NUQDETAIL" ):SetUniqueLine( { "NUQ_COD" } )
			oModel:SetRelation( "NUQDETAIL", { { "NUQ_FILIAL", "XFILIAL('NUQ')" }, { "NUQ_CAJURI", "NSZ_COD" } }, NUQ->( IndexKey( 1 ) ) )
			JurSetRules( oModel, "NUQDETAIL",, "NUQ" )
		EndIf
		If lNXY
			aAdd(aModelos, {"NXYDETAIL", "NXY_ADITIV"})
			oModel:AddGrid( "NXYDETAIL", "NSZMASTER" /*cOwner*/, oStructNXY, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
			oModel:GetModel( "NXYDETAIL" ):SetDescription( STR0128 ) // "Aditivo"
			oModel:GetModel( "NXYDETAIL" ):SetUniqueLine( { "NXY_COD" } )
			oModel:SetRelation( "NXYDETAIL", { { "NXY_FILIAL", "XFILIAL('NXY')" }, { "NXY_CAJURI", "NSZ_COD" } }, NXY->( IndexKey( 1 ) ) )
			JurSetRules( oModel, "NXYDETAIL",, "NXY" )
			oModel:SetOptional( "NXYDETAIL" , .T. )
		EndIf
		If lNYJ
			aAdd(aModelos, {"NYJDETAIL", "NYJ_UNIDAD"})
			oModel:AddGrid( "NYJDETAIL", "NSZMASTER" /*cOwner*/, oStructNYJ, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
			oModel:GetModel( "NYJDETAIL" ):SetDescription( STR0097 ) // "Instâncias"
			oModel:GetModel( "NYJDETAIL" ):SetUniqueLine( { "NYJ_COD" } )
			oModel:SetRelation( "NYJDETAIL", { { "NYJ_FILIAL", "XFILIAL('NYJ')" }, { "NYJ_CAJURI", "NSZ_COD" } }, NYJ->( IndexKey( 1 ) ) )
			oModel:SetOptional( "NYJDETAIL" , .T. )
			JurSetRules( oModel, "NYJDETAIL",, "NYJ" )
		EndIf
		If lNYP
			oModel:AddGrid( "NYPDETAIL", "NSZMASTER" /*cOwner*/, oStructNYP, /*bLinePre*/, {|oGridModel, nLinha| J95LPRONYP(oGridModel, nLinha)}/*bLinePost*/, /*bPre*/, /*bPost*/ )
			oModel:GetModel( "NYPDETAIL" ):SetDescription( STR0205 ) // "Acordos"
			oModel:GetModel( "NYPDETAIL" ):SetUniqueLine( { "NYP_COD" } )
			oModel:SetRelation( "NYPDETAIL", { { "NYP_FILIAL", "XFILIAL('NYP')" }, { "NYP_CAJURI", "NSZ_COD" } }, NYP->( IndexKey( 1 ) ) )
			oModel:SetOptional( "NYPDETAIL" , .T. )
			JurSetRules( oModel, "NYPDETAIL",, "NYP" )
		EndIf
	EndIf

	oModel:AddGrid( "NUVDETAIL", "NSZMASTER" /*cOwner*/, oStructNUV, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
	oModel:GetModel( "NUVDETAIL" ):SetUniqueLine( { "NUV_COD" } )
	oModel:SetRelation( "NUVDETAIL", { { "NUV_FILIAL", "XFILIAL('NUV')" }, { "NUV_CAJURI", "NSZ_COD" } }, NUV->( IndexKey( 2 ) ) )
	oModel:SetOptional( "NUVDETAIL" , .T. )

	If Type("c162TipoAs") == "C" .And. c162TipoAs == '005'
		oModel:SetDescription( STR0114 )   //Consultivo
		oModel:GetModel( "NSZMASTER" ):SetDescription( STR0114 )
	Else
		oModel:SetDescription( STR0008 ) // "Modelo de Dados de Assuntos Juridicos"
		oModel:GetModel( "NSZMASTER" ):SetDescription( STR0009 ) // "Dados de Assuntos Juridicos"
	EndIf

	If Existblock( 'JA95MOD' )
		ExecBlock( 'JA95MOD', .F., .F., oModel )
	EndIf

Endif

oModel:SetActivate( {|o| J95ACTVMOD(o) .And. J95ACTVNYP(o, lNYP) } )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} J95ACTVNYP
Pré-validação dos dados do Acordo para nao manipular os dados caso haja um registro como realizado.
Uso no cadastro de Acordos.

@author Antonio Carlos Ferreira
@since 11/02/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function J95ACTVNYP(oModel, lNYP)
Local nCt := 0 //Contador para o for/next
Local nVz := 0 //Vezes que encontrar o registro de acordo realizado, ja gravado na NYP e nao incluido agora na grid pelo usuario.

If lNYP
	nVz := 0
	For nCt := 1 To oModel:GetModel( "NYPDETAIL" ):GetQtdLine()
		If (oModel:GetModel( "NYPDETAIL" ):GetValue("NYP_REALIZ", nCt) == "1")
			nVz += 1 //Contar os Acordos realizados.
		EndIf
	Next

	If (nVz > 0)
		oModel:GetModel( "NYPDETAIL" ):SetOnlyView( .T. ) //Somente visualizar a aba de Acordos
	EndIf
EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} J95LPRONYP
Pós-validação da linha dos dados do Acordo jurídico para registrar o usuário de alteração.
Uso no cadastro de Acordos.

@author Antonio Carlos Ferreira
@since 14/02/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function J95LPRONYP(oModelNYP, nLinha)
Local aSaveLines := Nil

If !( oModelNYP:IsInserted(nLinha) ) .And. oModelNYP:IsUpdated(nLinha)
	aSaveLines := FWSaveRows()
	oModelNYP:GoLine(nLinha)
	oModelNYP:SetValue("NYP_DATALT",DATE())                   //Atualiza a data de alteracao da linha da grid.
	oModelNYP:SetValue("NYP_USUAL" ,USRRETNAME(__CUSERID))    //Atualiza o usuario de alteracao da linha da grid.
	FWRestRows( aSaveLines )
EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA095FUN
Preenche as informações funcionais do envolvido conforme o cadastro de funcionários.
Uso no cadastro de Envolvidos.

@author Juliana Iwayama Velho
@since 17/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA095FUN()
Local aArea    := GetArea()
Local aAreaSRA := SRA->( GetArea() )
Local oModel   := FWModelActive()
Local oModelNT9:= oModel:GetModel('NT9DETAIL')
Local cQuery   := ""
Local cAlias   := Nil
Local nI       := 0
Local lRet     := .T.
Local aDePara  := {}

if !Empty(oModelNT9:GetValue("NT9_CGC")) .And. SuperGetMV('MV_JINTERH',, '2') == '1' ;
	.AND. oModelNT9:GetValue("NT9_TFORNE") = '2' .AND. oModelNT9:GetValue("NT9_TIPOCL") = '2'

	cQuery := "SELECT SRA.R_E_C_N_O_ RARECNO "
	cQuery += " FROM "+RetSqlName("RD0")+" RD0,"+RetSqlName("SRA")+" SRA,"+RetSqlName("RDZ")+" RDZ"
	cQuery += " WHERE RD0_FILIAL = '" + xFilial( "RD0" ) + "'"
	cQuery += " AND RA_FILIAL = '" + xFilial("SRA") + "'"
	cQuery += " AND RDZ_FILIAL = '" + xFilial("RDZ") + "'"
	cQuery += " AND RDZ_CODRD0 = RD0_CODIGO "
	cQuery += " AND RDZ_ENTIDA = 'SRA' "
	cQuery += " AND RA_FILIAL = SUBSTRING( RDZ_CODENT, 1," + AllTrim( Str( TamSX3('RA_FILIAL')[1] ) ) + ")"
	cQuery += " AND RA_MAT    = SUBSTRING( RDZ_CODENT, 3," + AllTrim( Str( TamSX3('RA_MAT')[1] ) ) + ")"
	cQuery += " AND SRA.D_E_L_E_T_ = ' '"
	cQuery += " AND RD0.D_E_L_E_T_ = ' '"
	cQuery += " AND RDZ.D_E_L_E_T_ = ' '"
	cQuery += " AND SRA.RA_CIC = '"+AllTrim(oModelNT9:GetValue("NT9_CGC"))+"'"
	cQuery := ChangeQuery(cQuery)

	uRetorno := ''

	cAlias := GetNextAlias()
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cAlias, .T., .F. )
	uRetorno := (cAlias)->RARECNO

	If !Empty(uRetorno)

		SRA->( dbGoto( uRetorno ) )

		aDePara := {}
		aAdd( aDePara, { "NT9_NOME"  ,SRA->RA_NOME    } )
		aAdd( aDePara, { "NT9_DTADM" ,SRA->RA_ADMISSA } )
		aAdd( aDePara, { "NT9_DTNASC",SRA->RA_NASC    } )
		aAdd( aDePara, { "NT9_DTDEMI",SRA->RA_DEMISSA } )
		aAdd( aDePara, { "NT9_EMAIL" ,SRA->RA_EMAIL   } )
		aAdd( aDePara, { "NT9_TELEFO",SRA->RA_TELEFON } )
		aAdd( aDePara, { "NT9_CTPS"  ,SRA->RA_NUMCP   } )
		aAdd( aDePara, { "NT9_SERIE" ,SRA->RA_SERCP   } )
		aAdd( aDePara, { "NT9_VLRUSA",SRA->RA_SALARIO } )
		aAdd( aDePara, { "NT9_PIS"   ,SRA->RA_PIS     } )
		aAdd( aDePara, { "NT9_CCRGDP",SRA->RA_CARGO   } )
		aAdd( aDePara, { "NT9_CFUNDP",SRA->RA_CODFUNC } )

		oModelNT9:SetValue("NT9_NOME"  ,SRA->RA_NOME )

		//Erro no setValue - pendente framework
		For nI := 1 To Len( aDePara )
			If !oModelNT9:SetValue(aDePara[nI][1],aDePara[nI][2])
				lRet := .F.
				JurMsgErro( STR0035 + aDePara[nI][1] + STR0036 + AllToChar( aDePara[nI][2] ) )
				Exit
			EndIf
		Next

	EndIf

	(cAlias)->( dbcloseArea() )

Else
	JurMsgErro( STR0018 +RetTitle('NT9_CGC'))
EndIf

RestArea( aAreaSRA )
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA095TOK
Valida informações ao salvar.
Uso no cadastro de Assunto Jurídico.

@param 	oModel  	Model a ser verificado
				lNUQ 			Indica se o Model NUQ está sendo usado, pois caso não
									esteja configurado nas guias dos assuntos jurídicos
									não será usado
				lNT9			Indica se o Model NT9 está sendo usado, pois caso não
									esteja configurado nas guias dos assuntos jurídicos
									não será usado
				lNXY			Indica se o Model NXY está sendo usado, pois caso não
									esteja configurado nas guias dos assuntos jurídicos
									não será usado
@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 20/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA095TOK(oModel, lNUQ, lNT9, lNXY, lNYJ, lNYP)
Local lRet      := .T.
Local nOpc      := oModel:GetOperation()
Local oModelNUQ := oModel:GetModel('NUQDETAIL')
Local oModelNYP
Local cParam    := AllTrim( SuperGetMv('MV_JDOCUME',,'1'))
Local cTipo     := ''
Local nCt       := 0
Local nVz       := 0
Local dDataPrev := cTod('')
Local dDtAcordo := cTod('')
Local aArea     := GetArea()
Local aAreaNUQ  := NUQ->(GetArea()) // Tabela de Instâncias
Local aAreaNT9  := NT9->(GetArea()) // Tabela de Envolvidos
Local aAreaNXY  := NXY->(GetArea()) // Tabela de Aditivos
Local aAreaNYJ  // Tabela de Aditivos
Local atmpError := {}
Local lManual   := .F.
Local lEncerrar := .F.
Local lAchouNQI := .F.
Local cMotivo   := ""
Local oView     := nil
Local lAnoMesHist := (SuperGetMV('MV_JVLHIST',, '2') == '1')
Local lIntContabl := (SuperGetMV('MV_JINTVAL',, '2') == '1')


Default lNYJInDic := FWAliasInDic("NYJ")
Default lNYPInDic := FWAliasInDic("NYP")

If lNYJInDic
	aAreaNYJ := NYJ->(GetArea())
EndIf

If lNYPInDic
	oModelNYP := oModel:GetModel('NYPDETAIL')
EndIf

If (Type("c162TipoAs") != "C") .Or. Empty(c162TipoAs)
	c162TipoAs := oModel:GetValue("NSZMASTER","NSZ_TIPOAS")
EndIf

If nOpc == 3 .Or. nOpc == 4// Se for Inclusão ou Alteração

	If lRet
		lRet := JA095VlDt1()
	Endif

	//validação de alteração nos valores para atualização do histórico
	If nOpc == 4 .And. JurExTabH() .And. lAnoMesHist
		J95AltValH(oModel:GetModel('NSZMASTER'),"NSZ")
	EndIf

	//Limpar campos de valores atualizados quando o tipo de correção for modificado
	If nOpc == 4 .And. lRet // Alteração
		J095FCLMP(oModel:GetModel('NSZMASTER'),"NSZ")
	EndIf

	If lRet .And. (c162TipoAs $ '006\010') .And. lNXY
		lRet := JA095VlDt2(oModel)
	Endif

	If lRet
		lRet :=  J95CPgador()
	EndIf


	If lRet .And. JA095CAut() .And. Empty(oModel:GetValue('NSZMASTER','NSZ_NUMCAS'))
		JurMsgErro(STR0083)			//"É necessário preenchimento do campo de número do caso, verificar"
		lRet := .F.
	Endif

	// Verificação de alteração de Cod Cliente e Loja para alteração do numero do caso,
	// Se o novo Cliente/Loja conter o Caso Automático ativado.
	If lRet
	    lRet := J95AltNCAut(oModel)
	Endif

	if lRet
		lRet := JA095VLD() //Validação de grupo, cliente, loja e caso
	Endif


	if lRet
		lRet := JURA95DTEN()
	Endif

	if lRet .And. !(c162TipoAs $ '005') .And. lNT9 // Se não forem: Consultivou e Procurações
		lRet := JA095ENVOL() //Validação do grid de envolvidos
	Endif

	If lRet
		lRet := JURA95VCAU()
	EndIf

	If lRet
		lRet := JURA95VPRO()
	EndIf

	If lRet
		lRet := JURA95VALOR()
	EndIf

	If lRet
		lRet := JURA95VHIS()
	EndIf


	If lRet .And. c162TipoAs == '008' //Validação campos de capital
		lRet :=	 JA095VCAPT()

		If lRet
			If lNYJInDic
				If lNYJ
					lRet := J095VLDTSC('NYJ')
				ElseIf lNUQ
					lRet := J095VLDTSC('NUQ')
				EndIf
			ElseIf lNUQ
				lRet := J095VLDTSC('NUQ')
			EndIf
		EndIf

	Endif

	//Validação Aba Unidades
	If lRet .And. lNYJ
		lRet := JURA95VUNI()
	EndIf

	If lRet
		If !Empty(oModel:GetValue('NSZMASTER','NSZ_CCORRE')) .And. oModelNUQ != Nil
			JurMsgErro(STR0184)			//"Para este assunto jurídico, utilizar os campos de correspondente da instância, verifique."
			lRet := .F.
		Endif
	Endif

	If lRet	.And. !(c162TipoAs $ "005/006/007/010/011") .And. lNUQ// Se não for dos tipos: Consultivo, Contratos, Procurações
		dDataPrev := JURA95PRVT()

		If oModel:GetValue('NSZMASTER','NSZ_PRETER') <> dDataPrev
			lRet:= oModel:LoadValue('NSZMASTER','NSZ_PRETER', dDataPrev)
		EndIf

		If lRet
			lRet := JA095PRO(nOpc)		//Trava de numero de processo duplicado
		EndIf

		If lRet
			For nCt := 1 To oModelNUQ:GetQtdLine()
				If oModelNUQ:GetValue('NUQ_INSATU', nCt) == '1' .And. !oModelNUQ:IsDeleted(nCt)
					cTipo := JurGetDados('NQ1', 1 , xFilial('NQ1') + oModelNUQ:GetValue('NUQ_CNATUR', nCt) , 'NQ1_TIPO')
					Exit
				EndIf
			Next
		EndIf

		If lRet .And. !(c162TipoAs $ "009")
			//*******************************************************************
			//Verifica se o processo é um desdobramento, para bloqueio de campos
			//*******************************************************************
			If !Empty( FwFldGet('NSZ_CPRORI')) .And. SuperGetMV('MV_JBLQINC',, .T.) == .T.
				If !Empty(FwFldGet('NSZ_COBJET')) .Or. !Empty(FwFldGet('NSZ_CPROGN'))

					JurMsgErro(STR0023 + AllTrim(RetTitle('NSZ_COBJET'))+', '+AllTrim(RetTitle('NSZ_CPROGN')))		// "Este processo é um incidente, não preencher o(s) campo(s) "
					lRet:= .F.
					//se a natureza for recurso ou incidente, não deixar preencher o valor envolvido nem alterar o inestimável
				ElseIf cTipo == '2' .Or. cTipo == '3'

					If FwFldGet('NSZ_VLINES') == '1'
						JurMsgErro(STR0024+RetTitle('NSZ_VLINES'))		// "Este processo é um incidente, alterar o campo "
						lRet:= .F.
					ElseIf !Empty(FwFldGet('NSZ_VLENVO')) .Or. !Empty(FwFldGet('NSZ_DTENVO')) .Or. !Empty(FwFldGet('NSZ_CMOENV'))
						JurMsgErro(STR0023+AllTrim(RetTitle('NSZ_VLENVO'))+','+AllTrim(RetTitle('NSZ_DTENVO'))+','+AllTrim(RetTitle('NSZ_CMOENV')))
						lRet:= .F.
					EndIf
				EndIf

				// Termino da verificação se o processo é um desdobramento
			Endif
		Endif

		If lRet
			//****************************************************************************************************
			// Validar o valor envolvido quando o processo for principal ou, quando for desdobramento e de natureza
			// do tipo natureza
			//****************************************************************************************************
			If lRet .And. ( Empty( FwFldGet('NSZ_CPRORI') )	.Or. ( !Empty( FwFldGet('NSZ_CPRORI') ) .And. cTipo == '1') )
				lRet := JURA95VENV()
			EndIf
		EndIf

		//validação da aba instância
		//<--- Perfis que não possuem aba de instância:
		//<---  (05-Consultivo,06-Contratos,07-Procuracoes,08-Societario(apesar de ser NUQ como Unidades),10- Licitacoes, 11- Marcas e Patentes -->
		If lRet .And. lNUQ
			lRet := JURA95VINS()
		Endif

		//validação da aba de envolvidos
		If lRet .And. lNT9
			lRet := 	JURA95VNT9()
		Endif

	EndIf

	If lRet .And. !(c162TipoAs $ "005") .And. lNT9
		lRet := JURA105TOK(oModel) //Validação de envolvidos
	EndIf

	//***********************************************************************
	// Verifica se alguma instância foi excluída para excluir os docs anexos
	//***********************************************************************
	If lRet .And. nOpc == 4 .And. !(c162TipoAs $ "005/006/007/010/011") .And. lNUQ
		For nCt := 1 To oModelNUQ:GetQtdLine()
			If oModelNUQ:IsDeleted(nCt)
				If cParam == '1'
					lRet := JurExcAnex('NUQ', oModelNUQ:GetValue("NUQ_COD", nCt))
				Else
					lRet := JurExcAnex('NUQ', oModelNUQ:GetValue("NUQ_COD", nCt), FwFldGet('NSZ_COD'),'2')
				EndIf
			EndIf
		Next
	EndIf

	//*******************************
	//* Validacao do Acordos - NYP  *
	//*******************************
	If lRet .And. lNYP
		nVz := 0
		For nCt := 1 To oModelNYP:GetQtdLine()
			If !( oModelNYP:IsDeleted(nCt) )
				If (oModelNYP:GetValue("NYP_REALIZ", nCt) == "1")
					nVz += 1  //Contar qtos Acordos estao como realizados, permitido somente 1.
					dDtAcordo := oModelNYP:GetValue("NYP_DATA", nCt)  //Data do Acordo
				EndIf
			EndIf
		Next nCt

		If (nVz > 1)
			JurMsgErro(STR0206)	 // "Permitido apenas um acordo como realizado na Aba Acordo! Favor corrigir!"
			lRet:= .F.
		EndIf

		If lRet .And. (nVz == 1) .And. oModel:IsFieldUpdated("NSZMASTER","NSZ_SITUAC") .And. (oModel:GetValue("NSZMASTER","NSZ_SITUAC") == "1") //Processo Encerrado sendo reaberto
			JurMsgErro(STR0225)	// "Não é permitido alterar a situação do processo pois já existe acordo realizado"
			lRet:= .F.
		EndIf

		If lRet .And. (nVz == 1) .And. (FwFldGet('NSZ_SITUAC') != '2')  //Acordo realizado e processo nao encerrado!
			lManual   := (SuperGetMV('MV_JENCACR',,"2") == "2"/*Manual*/)
			lEncerrar := !( lManual ) .Or. ApMsgYesNo(STR0207)  //"Acordo realizado, deseja encerrar o processo?"

			If lEncerrar
				cMotivo   := Alltrim(SuperGetMV('MV_JTPENAC',,""))
				lAchouNQI := !( Empty(Posicione("NQI",1,xFilial("NQI")+cMotivo,"NQI_COD")) )

				If !( lManual ) .And. ( Empty(cMotivo) .Or. !(lAchouNQI) )
					JurMsgErro(STR0208)	// "Parâmetro para configurar o código do motivo do encerramento (MV_JTPENAC) com valor inválido!"
					lRet:= .F.
				Else
					oView := FwViewActive()
					oModel:SetValue("NSZMASTER","NSZ_SITUAC","2")
					oModel:SetValue("NSZMASTER","NSZ_DETENC",STR0209 + DtoC(dDtAcordo))  //"Acordo realizado em "
					If lAchouNQI
						oModel:SetValue("NSZMASTER","NSZ_CMOENC",cMotivo)
					EndIf
					oView:Refresh()  //Atualiza os dados na tela

					If lManual
						oView:SelectFolder("FOLDER_01",1,2)    //Muda para a aba Processo
						oView:SelectFolder("JURA095_VIEW",3,1) //Muda para a aba Encerramento da aba Processo

						JurMsgOk(STR0210)		// "Favor verificar a sugestão de encerramento na Aba Encerramento e, em seguida, confirma novamente os dados para gravação!"
						oModelNYP:SetNoUpdateLine( .T. ) //Nao alterar os campos da grid.
						oModelNYP:SetOnlyView( .T. )     //Somente visualizar a aba de Acordos
						lRet:= .F. //Retorna falso para permanecer na tela.
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf

	//*********************************************************************************************************************
	// Verifica, pelo Parametro: MV_JTVENPR, se é possivel alterar o processo já encerrado, com Tela de justificativa
	//*********************************************************************************************************************
	If lRet
		lRet := JURSITPROC(oModel:GetValue('NSZMASTER',"NSZ_COD"), 'MV_JTVENPR',oModel:IsFieldUpdated('NSZMASTER','NSZ_SITUAC'))
	Endif

	If lRet
		lRet := JURA95ENC( oModel:GetValue('NSZMASTER',"NSZ_CCLIEN") , oModel:GetValue('NSZMASTER',"NSZ_LCLIEN") )
	Endif


	//Validação do encerramento dos contratos da instância anterior
	If lRet .And. !(c162TipoAs $ "005/006/007/010/011") .And. lNUQ
		lRet := JA095EnCnt(oModel)
	End

	//== Tania - 25/07/2012 - Inclusão de rotina para atualização da NSZ - novos campos de sigla do socio e executor
	If lRet .And. ExistBlock("JA162SOEX") .And. nOpc <> 4
		ExecBlock("JA162SOEX",.F.,.F.,{oModel:GetValue('NSZMASTER','NSZ_NUMCAS'),oModel:GetValue('NSZMASTER','NSZ_COD'),nOpc})
	Endif
	//== Tania - fim da rotina

	//Deixa a view disponível para usar a função hasField
	//If oView == Nil
	//	oView := FwViewActive()
	//Endif

	//************************
	//* Validacao de Liminar *
	//************************
	If lRet .And. (c162TipoAs == "001"/*Contencioso*/) .And. oModel:GetModel("NSZMASTER"):HasField("NSZ_CSTATL")
		If (oModel:GetValue("NSZMASTER","NSZ_CSITUL") == "1") //Especifica
			If Empty(oModel:GetValue("NSZMASTER","NSZ_DTINLI")) .Or. Empty(oModel:GetValue("NSZMASTER","NSZ_DTFILI"))
				JurMsgErro(STR0211)	// "Campos Data de Início e de Término da Liminar devem ser preenchidos quando o campo Situação for igual a Específica!"
				lRet:= .F.
			EndIf
		EndIf

		If lRet .And. oModel:GetModel("NSZMASTER"):HasField("NSZ_DTINLI") .And. oModel:GetModel("NSZMASTER"):HasField("NSZ_DTFILI") .And. !Empty(oModel:GetValue("NSZMASTER","NSZ_DTINLI")) .And. !Empty(oModel:GetValue("NSZMASTER","NSZ_DTFILI"))
			If oModel:GetValue("NSZMASTER","NSZ_DTINLI") > oModel:GetValue("NSZMASTER","NSZ_DTFILI")
				lRet := .F.
				JurMsgErro(STR0218)//"Data de início da liminar deve ser maior que a data de término. Verifique!"
			EndIf
		EndIf

		// Processo Encerrado
		If lRet .And. ( oModel:IsFieldUpdated("NSZMASTER","NSZ_SITUAC") .And. (oModel:GetValue("NSZMASTER","NSZ_SITUAC") == "2")) .And. !Empty(oModel:GetValue("NSZMASTER","NSZ_CSTATL"))
			If ( oModel:GetValue("NSZMASTER","NSZ_CSTATL") != "2" ) //Nao Revogado
				JurMsgErro(STR0212)	// "Permitido encerrar o processo somente se o campo Status da Liminar for igual a Revogada!"
				lRet:= .F.
			EndIf
		EndIf
	EndIf

	If lRet .And. lIntContabl .And. ( oModel:IsFieldUpdated("NSZMASTER","NSZ_SITUAC") .And. (oModel:GetValue("NSZMASTER","NSZ_SITUAC") == "2"))
		If oModel:GetModel("NSZMASTER"):HasField("NSZ_VLPROV") .And. ( oModel:GetValue("NSZMASTER","NSZ_VLPROV") > 0 ) //Possui valor de provisão
			JurMsgErro(STR0234)	// "Permitido encerrar o processo somente se não houver valor de provisão"
			lRet:= .F.
		EndIf
	EndIf

	//**********************************************************************************************
	// Verificação da rotina de abertura automática de caso - DEIXAR SEMPRE COMO ULTIMA VALIDAÇÃO
	//**********************************************************************************************
	If lRet .And. nOpc == 3 .AND.!JA095CAut()
		// <-Verifica se ha informações do cliente na NUH->
		lRet := J95CliCS()
		// <- Tratamento para verificar erros na criação de caso automático->
		If lRet
			atmpError := JA095NCaso()
			IF !(atmpError[1])
				lRet := .F.

				If atmpError[2] == 'NVE_SIGLA2'
					//JurMsgErro("Para clientes com geração de 'Caso Automático', será necessário preencher o campo de " + RetTitle('NUH_SIGLA')+ " no cadastro do cliente !" )
					JurMsgErro(STR0202 + RetTitle('NUH_SIGLA')+ STR0203 )
				ELSE
				 	JurMsgErro(atmpError[2]+ ' - ' +atmpError[3]) // Erro do valid do model da Jura070
				EndIf
			EndIf
		EndIF
	Endif

	//*******************************************************
	//* Valor de Provisão - Historico de Movimentacao - NV3 *
	//*******************************************************
	If lRet .And. (SuperGetMV('MV_JINTVAL',, '2') == '1') .And. oModel:GetModel("NSZMASTER"):HasField("NSZ_VLPROV")
		If ( Empty(FwFldGet("NSZ_CFCORR")) .Or. (oModel:IsFieldUpdated("NSZMASTER","NSZ_VLPROV") .And. (FwFldGet("NSZ_VLPROV") = 0)) ) .And.;
		   (oModel:IsFieldUpdated("NSZMASTER","NSZ_DTPROV") .Or. oModel:IsFieldUpdated("NSZMASTER","NSZ_VLPROV"))
		//.And. !Empty(FwFldGet("NSZ_DTPROV")) .And. !Empty(FwFldGet("NSZ_VLPROV"))
			lRet := JurHisCont(FwFldGet("NSZ_COD"),,FwFldGet("NSZ_DTPROV"),FwFldGet("NSZ_VLPROV"),'1','1','NSZ', nOpc)
		EndIf
	EndIf

	//*****************************************************
	//* Valor Envolvido - Historico de Movimentacao - NV3 *
	//*****************************************************
	If lRet .And. oModel:GetModel("NSZMASTER"):HasField("NSZ_VLENVO")
		If Empty(FwFldGet("NSZ_CFCORR")) .And. (oModel:IsFieldUpdated("NSZMASTER","NSZ_DTENVO") .Or. oModel:IsFieldUpdated("NSZMASTER","NSZ_VLENVO")) .And.;
		                                        !Empty(FwFldGet("NSZ_DTENVO")) .And. !Empty(FwFldGet("NSZ_VLENVO"))
			lRet := JurHisCont(FwFldGet("NSZ_COD"),,FwFldGet("NSZ_DTENVO"),FwFldGet("NSZ_VLENVO"),'1','8','NSZ', nOpc)
		EndIf
	EndIf
	//******************************************************

EndIf

If nOpc == 5 .And. lRet // 5 -> Exclusão
	//******************************************************
	// Verifica de incidentes vinculados ao processo
	//******************************************************
	if !(c162TipoAs $ "005/006/007/009/010/011")
		lRet := JA095IncOk(oModel:GetValue("NSZMASTER","NSZ_COD"))
	Endif

	If lRet

		If oModel:IsFieldUpdated('NSZMASTER','NSZ_SITUAC')
			lRet := JURSITPROC(oModel:GetValue('NSZMASTER',"NSZ_COD"), 'MV_JTVENPR',oModel:IsFieldUpdated('NSZMASTER','NSZ_SITUAC'))
		Endif

	EndIf

	//******************************************************
	// Verifica de vinculo entre processos
	//******************************************************
	If lRet .And. !(c162TipoAs $ "005/006/007/008/010/011")
		lRet := JA095VincOk(oModel:GetValue("NSZMASTER","NSZ_COD"))
	Endif

	If lRet .And. !(c162TipoAs $ "005/006/007/010/011") .And. lNUQ
		//*************************************************
		// Exclui os docs da(s) instância(s) e do processo
		//*************************************************
		For nCt := 1 To oModelNUQ:GetQtdLine()
			Do Case
				Case cParam == '1'
					If !JurExcAnex ('NUQ',oModelNUQ:GetValue("NUQ_COD", nCt ))
						lRet := .F.
						Exit
					EndIf

				Case cParam != '1'
					If !JurExcAnex ('NUQ',oModelNUQ:GetValue("NUQ_COD", nCt ),FwFldGet('NSZ_COD'),'2')
						lRet := .F.
						Exit
					EndIf
			EndCase
		Next
	Endif

	If lRet
		lRet := JurExcAnex('NSZ',oModel:GetValue("NSZMASTER","NSZ_COD"))
	EndIf

	If lRet .And. (SuperGetMV('MV_JINTVAL',, '2') == '1')
		lRet	:= JurHisCont(oModel:GetValue("NSZMASTER","NSZ_COD"),,oModel:GetValue("NSZMASTER","NSZ_DTPROV"),oModel:GetValue("NSZMASTER","NSZ_VLPROV"),'1','1','NSZ', nOpc)
	Endif

EndIf

If nOpc == 4
	if lRet .And. SuperGetMV('MV_JGEDATU',,'2') == '1' .And. oModel:IsFieldUpdated('NSZMASTER','NSZ_SITUAC')
		JA095AtuGed(oModel:GetValue('NSZMASTER','NSZ_COD'), oModel:GetValue('NSZMASTER','NSZ_SITUAC') == '2')
	Endif
Endif

//***********************************************************************
//Verificação da rotina de encerramento automático - Reabertura de caso
//***********************************************************************
If lRet .And. SuperGetMV('MV_JENCAUT',, '2') == '1' .And. nOpc == 4 .And. NSZ->NSZ_SITUAC == '2'  .And. FwFldGet('NSZ_SITUAC') == '1'
	JUR095Rea(FwFldGet('NSZ_CCLIEN'),FwFldGet('NSZ_LCLIEN'),FwFldGet('NSZ_NUMCAS'))
Endif

//== Tania - 23/07/2012 - Inclusão de rotina para gravação
If lRet .And. ExistBlock("JA095SOEX")
	ExecBlock("JA095SOEX",.F.,.F.,{FwFldGet('NSZ_NUMCAS')})
Endif

If lRet .And. SuperGetMV('MV_JINTJUR',, '2') == '1'
	JurIntJuri(oModel:GetValue("NSZMASTER","NSZ_COD"),oModel:GetValue("NSZMASTER","NSZ_COD"), "1", Str(nOpc))
Endif


If lNYJInDic
	RestArea( aAreaNYJ )
EndIf


RestArea( aAreaNT9 )
RestArea( aAreaNUQ )
RestArea( aAreaNXY )
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA095SIT
Preenchimento automatico da descricao da situacao do processo (NSZ_DSITUA)

@param 	cSituacao  	Situação do processo
@Return cRet	 	Descrição da situação do processo

@author Romeu Calmon Braga Mendonça
@since 17/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA095SIT(cSituacao)
Local oModel   := FwModelActive()
Local cAssJuri := ''

If oModel != Nil
	cAssJuri := NSZ->NSZ_TIPOAS
EndIf

If cSituacao == '1'
	If cAssJuri == '006'
 		cRet := SubStr( alltrim(STR0158),3, len(alltrim(STR0158)) ) //"Vigente"
	Else
		cRet := STR0011 //"Em andamento"
	EndIF
Else
	cRet := STR0012 //Encerrado
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95VENV
Valida os campos de valor envolvido
Uso no cadastro de Processo.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 27/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95VENV()
Local lRet      := .T.
Local aArea     := GetArea()

If (SuperGetMV('MV_JVLENOB',, '2') == '1' .And. FwFldGet('NSZ_VLINES') == '2')
	If Empty(FwFldGet('NSZ_DTENVO')) .Or. Empty(FwFldGet('NSZ_CMOENV')) .Or. Empty(FwFldGet('NSZ_VLENVO'))
		JurMsgErro(STR0013)
		lRet:= .F.
	Else
	  lRet := JurVinMoe(FwFldGet('NSZ_DTENVO'), FwFldGet('NSZ_CMOENV'))
	EndIf
ElseIf FwFldGet('NSZ_VLINES') == '2'
	If (!Empty(FwFldGet('NSZ_DTENVO')) .Or. !Empty(FwFldGet('NSZ_CMOENV')) .Or. !Empty(FwFldGet('NSZ_VLENVO'))) .And.;
		!(!Empty(FwFldGet('NSZ_DTENVO')) .And. !Empty(FwFldGet('NSZ_CMOENV')) .And. !Empty(FwFldGet('NSZ_VLENVO')))
		JurMsgErro(STR0013)
		lRet:= .F.
	Else
	  lRet := JurVinMoe(FwFldGet('NSZ_DTENVO'), FwFldGet('NSZ_CMOENV'))
	EndIf
EndIf

If lRet
    lRet := JurVDtDist("NSZ_COD",'NSZ_DTENVO')
EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95L2OK
Valida se o campo de Localização de 2. Nivel está vinculado ao de
Comarca e se o digitado é da instância
Uso no cadastro de Instância.

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 28/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95L2OK()
Local lRet     := .F.
Local aArea    := GetArea()
Local aAreaNQC := NQC->( GetArea() )
Local oModel   := FWModelActive()
Local cComarca := oModel:GetValue("NUQDETAIL","NUQ_CCOMAR")
Local cLoc2N   := oModel:GetValue("NUQDETAIL","NUQ_CLOC2N")
Local cInst    := oModel:GetValue("NUQDETAIL","NUQ_INSTAN")

If Empty(cInst)

	JurMsgErro(STR0018+RetTitle("NUQ_INSTAN"))

Else

	NQC->( dbSetOrder( 3 ) )
	NQC->( dbSeek( xFilial( 'NQC' ) + cLoc2N + cInst) )

	While !NQC->( EOF() ) .AND. xFilial( 'NQC' ) + cLoc2N + cInst == NQC->NQC_FILIAL + NQC->NQC_COD + NQC->NQC_INSTAN
		If cComarca == NQC->NQC_CCOMAR
			lRet := .T.
		Endif
		NQC->( dbSkip() )
	End

	If !lRet
		JurMsgErro(STR0165) //"Foro ou Tribunal não compatíveis com a Comarca e/ou Instancia informadas"
		lRet := .F.
	EndIf
EndIf
RestArea( aAreaNQC )
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95L3OK
Valida se o campo de Localização de 3. Nivel está vinculado ao de
Localização de 2. Nivel
Uso no cadastro de Instância.

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 28/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95L3OK()
Local lRet     := .F.
Local aArea    := GetArea()
Local aAreaNQE := NQE->( GetArea() )
Local oModel   := FWModelActive()
Local cLoc2N   := oModel:GetValue("NUQDETAIL","NUQ_CLOC2N")
Local cLoc3N   := oModel:GetValue("NUQDETAIL","NUQ_CLOC3N")

If !Empty(cLoc3N)

	NQE->( dbSetOrder( 1 ) )
	NQE->( dbSeek( xFilial( 'NQE' ) + cLoc3N ) )

	While !NQE->( EOF() ) .AND. xFilial( 'NQE' ) + cLoc3N == NQE->NQE_FILIAL + NQE->NQE_COD
		If cLoc2N == NQE->NQE_CLOC2N
			lRet := .T.
		Endif
		NQE->( dbSkip() )
	End

	If !lRet
		JurMsgErro(STR0166) // "Vara ou Camara não compatíveis com o Foro e/ou Tribunal"
		lRet := .F.
	EndIf

EndIf

RestArea( aAreaNQE )
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95NQU
Monta a query de tipo de ação partir de parâmetro de natureza
Uso no cadastro de Instância.

@Return cNatureza   Campo de código de Natureza
@Return cQuery	 	Query montada

@author Juliana Iwayama Velho
@since 28/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURA95NQU(cNatureza)
Local aArea    := GetArea()
Local cQuery   := ""

		cQuery += "SELECT NQU_COD, NQU_DESC, NQU.R_E_C_N_O_ NQURECNO "
		cQuery += " FROM "+RetSqlName("NQU")+" NQU "
		cQuery += " WHERE NQU_FILIAL = '"+xFilial("NQU")+"'"
		cQuery += " AND NQU.D_E_L_E_T_ = ' '"

	If !Empty(cNatureza)
		cQuery += " AND NQU_ORIGEM IN ( "
		cQuery += "  SELECT DISTINCT NQ1_TIPO FROM "+RetSqlName("NQ1")+" NQ1 "
		cQuery += " 	WHERE NQ1_FILIAL = '"+xFilial("NQ1")+"'"
		cQuery += "     AND NQ1_COD = '"+cNatureza+"'"
		cQuery += "     AND NQ1.D_E_L_E_T_ = ' ')"
	EndIf

RestArea( aArea )

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} J95F3NQU
Customiza a consulta padrão de tipo de ação conforme a natureza
Uso no cadastro de Instância.

@param 	cMaster  	NUQDETAIL - Dados da Instância
@Return cCampo	    NUQ_CNATUR - Campo de código da natureza
@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 28/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function J95F3NQU(cMaster, cCampo)
Local lRet   := .F.
Local aArea  := GetArea()
Local oModel
Local cQuery
Local aPesq  := {"NQU_COD","NQU_DESC"}

Default cMaster := ''
Default cCampo 	:= ''

	If IsPesquisa()
		cQuery   := JURA95NQU(M->NUQ_CNATUR)
	Else
		oModel   := FWModelActive()
		cQuery   := JURA95NQU(oModel:GetValue(cMaster,cCampo))
	EndIF

	cQuery := ChangeQuery(cQuery, .F.)
	uRetorno := ''
	RestArea( aArea )

	If JurF3Qry( cQuery, 'JURA95F3', 'NQURECNO', @uRetorno, , aPesq,,,,,'NQU' )
		NQU->( dbGoto( uRetorno ) )
		lRet := .T.
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J95VLNQU
Verifica se o valor do campo de tipo de ação é válido
Uso no cadastro de Instância.

@param 	cMaster  	NUQDETAIL - Dados da Instância
@Return cCampo	    NUQ_CNATUR - Campo de código da natureza
@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 28/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function J95VLNQU(cMaster, cCampo)
Local lRet     := .F.
Local aArea    := GetArea()
Local oModel   := FWModelActive()
Local cQuery   := JURA95NQU(oModel:GetValue(cMaster,cCampo))
Local cAlias   := GetNextAlias()

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

(cAlias)->( dbSelectArea( cAlias ) )
(cAlias)->( dbGoTop() )

While !(cAlias)->( EOF() )
	If (cAlias)->NQU_COD == oModel:GetValue(cMaster,'NUQ_CTIPAC')
		lRet := .T.
		Exit
	EndIf
	(cAlias)->( dbSkip() )
End

If !lRet
	JurMsgErro(STR0188) //"O código não é válido para a origem do processo!"
EndIf

(cAlias)->( dbcloseArea() )
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95NQ1
Filtra consulta padrão de natureza conforme o processo é principal ou desdobramento
Uso no cadastro de Instância.

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 28/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95NQ1()
Local lRet := .F.

	If IsPesquisa()
	  	lRet:= .T.
	Else
		lRet:= IIF(EMPTY(FwFldGet('NSZ_CPRORI')), NQ1->NQ1_ORIGEM == '1', NQ1->NQ1_ORIGEM == '2')
	EndIf

return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95NQC
Filtra consulta padrão de localização de 2. nivel conforme instância e comarca
Uso no cadastro de Instância.

@Return cRet	 	Comando para filtro
@sample
@#JURA95NQC()

@author Juliana Iwayama Velho
@since 28/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95NQC()
Local aArea    := GetArea()
Local oModel 	 := FWModelActive()
Local cInstan
Local cComar
Local cRet 		:= "@#@#"

	If !IsPesquisa()

   	//Devido ao cadastro de restição deve efetuar o reload da JURA095
		//oModel  := FWLoadModel( "JURA095" )
		//oModel:Activate()

		//oModelNUQ := oModel:GetModel( 'NUQDETAIL' )

		//	For nI := 1 to len(aSaveLines)
		//		If aSaveLines[nI][1] == 'NUQDETAIL'
		//			oModelNUQ:GoLine(aSaveLines[nI][2])
		//			If aSaveLines[nI][2] == oModelNUQ:GetLine()
						/*
						cInstan := oModel:GetValue('NUQDETAIL', 'NUQ_INSTAN')
						cComar  := oModel:GetValue('NUQDETAIL', 'NUQ_CCOMAR')
						*/
						cInstan := oModel:GetValue('NUQDETAIL', 'NUQ_INSTAN')
						cComar  := oModel:GetValue('NUQDETAIL', 'NUQ_CCOMAR')

		//			EndIf
		//			Exit
		//		EndIf
		//	Next
	EndIf

	If Empty(Alltrim(cInstan))
		cInstan := Alltrim(M->NUQ_INSTAN)
	EndIf
	If Empty(Alltrim(cComar))
		cComar  := Alltrim(M->NUQ_CCOMAR)
	EndIf

	If IsPesquisa() .and. !IsInCallStack('JA095INC')
		If !Empty(cInstan) .And. !Empty(cComar)
			cRet := "@#NQC->NQC_INSTAN == '"+cInstan+"' .AND. NQC->NQC_CCOMAR == '"+cComar+"'@#"
		Elseif 	!Empty(M->NUQ_CCOMAR)
			cRet := "@#NQC->NQC_CCOMAR == '"+cComar+"'@#"
		Endif

	Else
		If Empty(cComar)
			Ret := "@#NQC->NQC_INSTAN == '"+FwFldGet('NUQ_INSTAN')+"' .AND. NQC->NQC_CCOMAR == '"+FwFldGet('NUQ_CCOMAR')+"'@#"
		Else
		 cRet := "@#NQC->NQC_INSTAN == '"+ cInstan +"' .AND. NQC->NQC_CCOMAR == '"+cComar+"'@#"
		Endif
	EndIf

RestArea( aArea )

Return cRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95NQE
Filtra consulta padrão de localização de 3. nivel conforme localização de 2. nivel
Uso no cadastro de Instância.

@Return cRet	 	Comando para filtro
@#JURA95NQE()

@author Juliana Iwayama Velho
@since 28/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95NQE()
Local aArea     		:= GetArea()
Local aSaveLines
Local oModel
Local oModelNUQ
Local c2Loc				:= ''
Local cRet 				:= "@#@#"

If !IsPesquisa()
	oModel			:= FwModelActive()

	If (oModel:cId != 'JURA095')			// Se o Model que vier carregado for diferente do JURA095, carrega o Modelo correspondente do JURA095
		oModel		:= FWLoadModel( 'JURA095' )
		oModel:Activate()	// Ativa o model.
		aSaveLines	:= FWSaveRows()
	Else
		aSaveLines	:= FWSaveRows()		// salva o contexto da linha em que esta posicionado.
	EndIf

	oModelNUQ	:= oModel:GetModel( 'NUQDETAIL' )

//	For nI := 1 to len(aSaveLines)
//		If aSaveLines[nI][1] == 'NUQDETAIL'
//			oModelNUQ:GoLine(aSaveLines[nI][2])
//			If aSaveLines[nI][2] == oModelNUQ:GetLine()
				//c2Loc := oModel:GetValue('NUQDETAIL', 'NUQ_CLOC2N', nI)

				//c2Loc := oModel:GetValue('NUQDETAIL', 'NUQ_CLOC2N')
				c2Loc := oModelNUQ:GetValue('NUQ_CLOC2N')
//			EndIf
//			Exit
//		EndIf
//	Next
EndIf

	If Empty(Alltrim(c2Loc))
		c2Loc := M->NUQ_CLOC2N
	EndIf

	If IsPesquisa() .and. !IsInCallStack('JA095INC')
		If !Empty(c2Loc/*M->NUQ_CLOC2N*/)
			cRet := "@#NQE->NQE_CLOC2N == '"+c2Loc/*M->NUQ_CLOC2N*/+"'@#"
		Endif
	Else
		If FwFldGet('NUQ_CLOC2N') == Nil .Or. Empty(FwFLdGet('NUQ_CLOC2N'))
			cRet := "@#NQE->NQE_CLOC2N == '"+c2Loc/*M->NUQ_CLOC2N*/+"'@#"
		Else
			cRet := "@#NQE->NQE_CLOC2N == '"+FwFldGet('NUQ_CLOC2N')+"'@#"
		EndIf
	EndIf

RestArea( aArea )
FWRestRows( aSaveLines )

return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95VNQ1
Verifica se o valor do campo de natureza é válido
Uso no cadastro de Instância.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 28/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95VNQ1()
Local lRet     := .F.
Local aArea    := GetArea()
Local aAreaNQ1 := NQ1->( GetArea() )

NQ1->( dbSetOrder( 1 ) )
NQ1->( dbSeek( xFilial( 'NQ1' ) + FwFldGet('NUQ_CNATUR') ) )

If !NQ1->( EOF() ) .AND. xFilial( 'NQ1' ) + FwFldGet('NUQ_CNATUR') == NQ1->NQ1_FILIAL + NQ1->NQ1_COD

	lRet:= IIF(EMPTY(FwFldGet('NSZ_CPRORI')), NQ1->NQ1_ORIGEM == '1', NQ1->NQ1_ORIGEM == '2')

EndIf

If !lRet
	JurMsgErro(STR0188)  //"O código não é válido para a origem do processo!"
EndIf

RestArea( aAreaNQ1 )
RestArea( aArea )

return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95SPRO
Sugere o prognóstico conforme o objeto
Uso no Gatilho de Processo, com configuração de parâmetro 'MV_JSUGPRO'.

@Return cRet	 	Código do Prognóstico

@author Juliana Iwayama Velho
@since 29/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95SPRO()
Local cRet := FwFldGet('NSZ_CPROGN')
Local cProg:= ""
Local aArea := GetArea()

If !Empty(FwFldGet('NSZ_COBJET'))
	cProg := Posicione('NQ4', 1 , xFilial('NQ4') + FwFldGet('NSZ_COBJET') , 'NQ4_CPROG')
	If !Empty(cProg)
		cRet := cProg
	EndIf
EndIf

RestArea( aArea )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95DTEN
Validação da data de entrada a partir de parâmetro
Uso no cadastro de Processo.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 31/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95DTEN()
Local oModel:= FWModelActive()
Local nOpc  := oModel:GetOperation()
Local dData := Date() - SuperGetMV('MV_JDTENTR',, 0)
Local lRet  := .T.
Local aArea := GetArea()

If nOpc == 3 .Or. (nOpc == 4 .And. oModel:IsFieldUpdated('NSZMASTER','NSZ_DTENTR'))

	If FwFldGet('NSZ_DTENTR') < dData
		JurMsgErro(STR0019 + DTOC(dData))
		lRet := .F.
	EndIf

EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95ENC()
Validação dos campos de encerramento, ao encerrar o processo
Uso no cadastro de Processo.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 31/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95ENC()
Local lRet  := .T.
Local oModel:= FWModelActive()
Local nOpc  := oModel:GetOperation()
Local dData := Date() - SuperGetMV('MV_JDTENCE',, 0)
Local aArea := GetArea()
Local aSaldo	:= {}
Local nRet		:= 0
Local nI		:= 0

If FwFldGet('NSZ_SITUAC') == '2'

	If Empty(FwFldGet('NSZ_CMOENC'))
		JurMsgErro(STR0018+RetTitle("NSZ_CMOENC"))
		lRet:= .F.
	EndIf

	If lRet

		If SuperGetMV('MV_JOBRENC',, '2') == '1'

			If Empty(FwFldGet('NSZ_DTENCE')) .Or. Empty(FwFldGet('NSZ_CMOFIN')) .Or.;
				Empty(FwFldGet('NSZ_VLFINA')) .Or. Empty(FwFldGet('NSZ_DETENC'))
				JurMsgErro(STR0018+RetTitle('NSZ_DTENCE')+', '+RetTitle('NSZ_CMOFIN')+', '+RetTitle('NSZ_VLFINA')+' e '+RetTitle('NSZ_DETENC'))
				lRet := .F.
			EndIf

		Else

			lRet:= JURA95VFIN()

		EndIf

	EndIf

	If lRet .And. nOpc == 4

		If oModel:IsFieldUpdated('NSZMASTER','NSZ_DTENCE') .And. !Empty(FwFldGet('NSZ_DTENCE'))

			If FwFldGet('NSZ_DTENCE') < dData
				JurMsgErro(STR0021 + DTOC(dData))
				lRet := .F.
			ElseIf FwFldGet('NSZ_DTENCE') > Date()
				JurMsgErro(STR0022)
				lRet := .F.
			EndIf

		EndIf

	EndIf

	If lRet .And. SuperGetMV('MV_JLEVGAR',,'2') == '1' //Verifica se Processo pode ser encerrado, desde que o Saldo em Juízo das garantias deste esteja Zerado
 		aSaldo := JA098CriaS(FwfldGet('NSZ_COD'))
 		nRet   := 0

    	If Len(aSaldo) > 0
		    For nI:= 1 to Len(aSaldo)
		    	If aSaldo[nI][4] == 'TTSA'
			    	nRet := nRet + Round(aSaldo[nI][5],2)
			    	If nRet > 0
		    			JurMsgErro(STR0134)//'Verificar o valor em juízo antes de encerrar este processo.'
		    			lRet := .F.
		    			Exit
		    		EndIf
			    EndIf
		    Next
	    EndIf
 	EndIf
EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95PRVT
Realiza o cálculo da previsão de término do processo
Uso no cadastro de Processo.

@Return dData	 	Data de previsão de término

@author Juliana Iwayama Velho
@since 01/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95PRVT()
Local dData     := ctod('')
Local nCt       := 0
Local aArea     := GetArea()
Local oModel    := FWModelActive()
Local oModelNUQ := oModel:GetModel('NUQDETAIL')

For nCt := 1 To oModelNUQ:GetQtdLine()

	If oModelNUQ:GetValue('NUQ_INSATU',nCt) == '1'
		If oModelNUQ:GetValue('NUQ_EXECUC',nCt) == '1'
			dData := JurPrxData(oModelNUQ:GetValue('NUQ_DTDECI',nCt),1)
		ElseIf oModelNUQ:GetValue('NUQ_INSTAN',nCt) == '1' .And. !Empty(GetMV('MV_JQMES1A'))
			dData := JurPrxData(oModelNUQ:GetValue('NUQ_DTDECI',nCt), GetMV('MV_JQMES1A'))
		ElseIf oModelNUQ:GetValue('NUQ_INSTAN',nCt) == '2' .And. !Empty(GetMV('MV_JQMES2A'))
			dData := JurPrxData(oModelNUQ:GetValue('NUQ_DTDECI',nCt), GetMV('MV_JQMES2A'))
		ElseIf oModelNUQ:GetValue('NUQ_INSTAN',nCt) == '3' .And. !Empty(GetMV('MV_JQMESTS'))
			dData := JurPrxData(oModelNUQ:GetValue('NUQ_DTDECI',nCt), GetMV('MV_JQMESTS'))
		ElseIf !Empty(FwFldGet('NUQ_DTDIST')) .And. !Empty(GetMV('MV_JQMESDT'))
			dData := JurPrxData(FwFldGet('NUQ_DTDIST'), GetMV('MV_JQMESDT'))
		EndIf

		Exit

	EndIf

Next

RestArea( aArea )

Return dData

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95VINS
Validação dos campos de instância
Uso no cadastro de instância.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 01/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95VINS()
Local lRet			:= .T.
Local aArea		:= GetArea()
Local oModel		:= FWModelActive()
Local oModelNUQ	:= oModel:GetModel('NUQDETAIL')
Local nLineAtual	:= oModelNUQ:GetLine()
Local nCt			:= 0
Local lInstAtual	:= .F.
Local lDupInstAt	:= .F.

For nCt := 1 To oModelNUQ:GetQtdLine()

	If !oModelNUQ:IsDeleted(nCt)

		IF oModelNUQ:GetValue('NUQ_INSATU',nCt) == '1'

			//<- Verifica se já há alguma Inst Atual ->
			IF lInstAtual
				lDupInstAt := .T.  	// Duplicidade de Instância Atual
			Else
				lInstAtual := .T.
			EndIF

			If oModelNUQ:GetValue('NUQ_EXECUC',nCt) == '1' .And. Empty(oModelNUQ:GetValue('NUQ_DTEXEC',nCt))
				JurMsgErro(STR0025) // "Preencher os dados da execução "
				lRet:= .F.
				Exit
			EndIf
		EndIf

		If lRet
			If (!Empty(oModelNUQ:GetValue('NUQ_CCORRE',nCt)) .Or. !Empty(oModelNUQ:GetValue('NUQ_LCORRE',nCt))) .And.;
					!(!Empty(oModelNUQ:GetValue('NUQ_CCORRE',nCt)) .And. !Empty(oModelNUQ:GetValue('NUQ_LCORRE',nCt)))
				JurMsgErro(STR0037)  // "É necessário preencher os campos de correspondente"
				lRet:= .F.
				Exit
			EndIf
		EndIf

		If lRet .AND. Empty(oModelNUQ:GetValue('NUQ_CLOC3N',nCt))
			If !Empty( JurGetDados('NQE', 3 , xFilial('NQE') + oModelNUQ:GetValue('NUQ_CLOC2N',nCt) , 'NQE_COD') )
				JurMsgErro(STR0018 + RetTitle('NUQ_CLOC3N') ) //"É necessário preencher o(s) campo(s) de "
				lRet := .F.
				Exit
			EndIf
		EndIf

		If lRet .And. oModelNUQ:GetValue('NUQ_EXECUC',nCt) = '1' .And. Empty(oModelNUQ:GetValue('NUQ_DTEXEC',nCt))
			JurMsgErro(STR0091)   //"O campo de data de execução precisa ser preenchido."
			lRet := .F.
			Exit
		Endif

		If lRet .AND. ( oModelNUQ:IsFieldUpdated('NUQ_CCORRE',nCt) .Or. oModelNUQ:IsFieldUpdated('NUQ_LCORRE', nCt) )
			lRet := JA095CORRES(oModelNUQ, nCt) //Verificação do preenchimento do histórico do Correspondente
		Endif

		If lRet  //Valida os campos de Decisão
			If (!Empty(FwFldGet('NUQ_DTDECI')) .Or. !Empty(FwFldGet('NUQ_CDECIS')) .Or. !Empty(FwFldGet('NUQ_OBSERV'))) ;          //Se um destes campos estiver preenchido...
				.AND. !(!Empty(FwFldGet('NUQ_DTDECI')) .And. !Empty(FwFldGet('NUQ_CDECIS')) .And. !Empty(FwFldGet('NUQ_OBSERV'))) //... mas um deles estiver em branco, deve ser preenchido!

				JurMsgErro(STR0026+RetTitle('NUQ_DTDECI')+', '+RetTitle('NUQ_CDECIS')+', '+RetTitle('NUQ_OBSERV'))  // "Preencher os dados da decisão. "
				lRet:= .F.
				Exit

			EndIf
		EndIf

	ElseIf lRet .And. !Empty( oModelNUQ:GetValue('NUQ_INSTAN',nCt) )	// Se o registro estiver deletado e
		lRet:= JUR095CORR() //verificar se há Contrato Correspondente Vigente, caso esteja deletando a linha!!!
	EndIF
Next

If lRet
	If lDupInstAt
		JurMsgErro(STR0219) //'Não é permitido ter mais de uma instância atual. Verificar.'
		lRet:= .F.
	ElseIf !lInstAtual  //Verifica se instancia não é atual!!!!
		JurMsgErro(STR0029) //"É necessário ter uma instância atual, verificar"
		lRet:= .F.
	EndIf
EndIf

// Retorna a linha qdo ocorreu a chamada
oModelNUQ:GoLine( nLineAtual )

RestArea( aArea )

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95VCAU
Validação o preenchimento dos campos de valor da causa
Uso no cadastro de Processo.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 01/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95VCAU()
Local lRet     := .T.
Local aArea    := GetArea()

If (!Empty(FwFldGet('NSZ_DTCAUS')) .Or. !Empty(FwFldGet('NSZ_CMOCAU')) .Or. !Empty(FwFldGet('NSZ_VLCAUS'))) .And.;
	!(!Empty(FwFldGet('NSZ_DTCAUS')) .And. !Empty(FwFldGet('NSZ_CMOCAU')) .And. !Empty(FwFldGet('NSZ_VLCAUS')))

	JurMsgErro(STR0027)
	lRet:= .F.

Else
  lRet := JurVinMoe(FwFldGet('NSZ_DTCAUS'), FwFldGet('NSZ_CMOCAU'))

EndIf

If lRet
    lRet := JurVDtDist("NSZ_COD",'NSZ_DTCAUS')
EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95VPRO
Validação do preenchimento dos campos de valor de provisão do processo
Uso no cadastro de Processo.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Leandro Figueredo Chaves
@since 14/05/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95VPRO()
Local lRet     := .T.
Local aArea    := GetArea()

If (!Empty(FwFldGet('NSZ_DTPROV')) .Or. !Empty(FwFldGet('NSZ_CMOPRO')) .Or. !Empty(FwFldGet('NSZ_VLPROV'))) .And.;
	!(!Empty(FwFldGet('NSZ_DTPROV')) .And. !Empty(FwFldGet('NSZ_CMOPRO')) .And. !Empty(FwFldGet('NSZ_VLPROV')))

	JurMsgErro(STR0215)
	lRet:= .F.

EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95VALOR
Validação do preenchimento dos campos de valores (Moeda e Valor)
Uso no cadastro de Processo.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Leandro Figueredo Chaves
@since 14/05/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95VALOR()
Local lRet := .T.
Local aArea    := GetArea()

If (!Empty(FwFldGet('NSZ_CMOEDA')) .Or. !Empty(FwFldGet('NSZ_VALOR'))) .And. !(!Empty(FwFldGet('NSZ_CMOEDA')) .And. !Empty(FwFldGet('NSZ_VALOR')))
	JurMsgErro(STR0217)
	lRet:= .F.
EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95VHIS
Validação o preenchimento dos campos de valor histórico
Uso no cadastro de Processo.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 01/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95VHIS()
Local lRet     := .T.
Local aArea    := GetArea()

If (!Empty(FwFldGet('NSZ_DTHIST')) .Or. !Empty(FwFldGet('NSZ_CMOHIS')) .Or. !Empty(FwFldGet('NSZ_VLHIST'))) .And.;
	!(!Empty(FwFldGet('NSZ_DTHIST')) .And. !Empty(FwFldGet('NSZ_CMOHIS')) .And. !Empty(FwFldGet('NSZ_VLHIST')))

	JurMsgErro(STR0028)
	lRet:= .F.

Else
	lRet := JurVinMoe(FwFldGet('NSZ_DTHIST'), FwFldGet('NSZ_CMOHIS'))
EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95VFIN
Validação o preenchimento dos campos de valor final (encerramento)
Uso no cadastro de Processo.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 01/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95VFIN()
Local lRet     := .T.
Local aArea    := GetArea()

If (!Empty(FwFldGet('NSZ_CMOFIN')) .Or. !Empty(FwFldGet('NSZ_VLFINA'))) .And.;
	!(!Empty(FwFldGet('NSZ_CMOFIN')) .And. !Empty(FwFldGet('NSZ_VLFINA')))

	JurMsgErro(STR0020)
	lRet := .F.

EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95CCOM
Preenchimento automatico da descricao da comarca do processo, conforme
a instância atual

@param 	cComarca  	Código da comarca
@Return cRet	 	Descrição da comarca do processo

@author Juliana Iwayama Velho
@since 02/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95CCOM(cComarca)
Local cRet := POSICIONE('NQ6',1,XFILIAL('NQ6')+cComarca,'NQ6_DESC')
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95CL2N
Preenchimento automatico da descricao da localização de 2º nível do processo,
conforme a instância atual

@param 	cLoc2n  	Código da localização de 2º nivel
@Return cRet	 	Descrição da localização de 2º nivel do processo

@author Juliana Iwayama Velho
@since 02/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95CL2N(cLoc2n)
Local cRet := Posicione('NQC',1,xFilial('NQC')+cLoc2n,'NQC_DESC')
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95CL3N
Preenchimento automatico da descricao da localização de 3º nível do processo,
conforme a instância atual

@param 	cLoc3n  	Código da localização de 3º nivel
@Return cRet	 	Descrição da localização de 3º nivel do processo

@author Juliana Iwayama Velho
@since 02/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95CL3N(cLoc3n)
Local cRet := Posicione('NQE',1,xFilial('NQE')+cLoc3n,'NQE_DESC')
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95CNAT
Preenchimento automatico da descricao da natureza do processo,
conforme a instância atual

@param 	cNatureza  	Código da natureza
@Return cRet	 	Descrição da natureza do processo

@author Juliana Iwayama Velho
@since 02/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95CNAT(cNatureza)
Local cRet := Posicione('NQ1',1,xFilial('NQ1')+cNatureza,'NQ1_DESC')
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95CTPA
Preenchimento automatico da descricao do tipo de ação do processo,
conforme a instância atual

@param 	cTipoAcao  	Código do tipo de ação
@Return cRet	 	Descrição do tipo de ação do processo

@author Juliana Iwayama Velho
@since 02/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95CTPA(cTipoAcao)
Local cRet := Posicione('NQU',1,xFilial('NQU')+cTipoAcao,'NQU_DESC')
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95MES
Quando o processo está encerrado, verifica a quantidade de meses entre
a data de encerramento e a de distribuição do processo. Quando o processo
está em andamento, verifica a data atual e a data de distribuição.
@Return nRet	 	Quantidade de meses
@author Juliana Iwayama Velho
@since 03/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95MES()
Local nRet       := 0
Local cSituacao  := FwFldGet('NSZ_SITUAC')
Local cDtDistrib := POSICIONE('NUQ',2,XFILIAL('NUQ')+FwFldGet('NSZ_COD')+'1','NUQ_DTDIST')
Local cDtEncerra := FwFldGet('NSZ_DTENCE')

If !Empty(cSituacao) .And. !Empty(cDtDistrib)

	If cSituacao == '1'

		nRet := DateDiffMonth(Date(),cDtDistrib)

	Elseif cSituacao == '2'

		If !Empty(cDtEncerra)
			nRet := DateDiffMonth(cDtEncerra, cDtDistrib)
		Endif

	EndIf

Endif

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA95SU5
Monta a query de advogado a partir de parâmetro para filtro de
correspondente
Uso no cadastro de Instância.

@Param cCorresp    Campo de código de Correspondente
@Return cQuery	 	Query montada

@author Juliana Iwayama Velho
@since 29/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA95SU5(cCorresp , cLjCorr)
Local cQuery   := ""

Default cLjCorr := "##"

If !Empty(cCorresp)
	cQuery += "SELECT DISTINCT U5_CODCONT, U5_CONTAT, SU5.R_E_C_N_O_ SU5RECNO "
	cQuery += " FROM "+RetSqlName("SU5")+" SU5,"+RetSqlName("SA2")+" SA2,"+RetSqlName("AC8")+" AC8"
	cQuery += " WHERE U5_FILIAL = '"+xFilial("SU5")+"'"
	cQuery += " AND A2_FILIAL = '"+xFilial("SA2")+"'"
	cQuery += " AND AC8_FILIAL = '"+xFilial("AC8")+"'"
	cQuery += " AND AC8_CODCON = U5_CODCONT"
	cQuery += " AND AC8_ENTIDA = 'SA2'"
	cQuery += " AND A2_COD     = SUBSTRING( AC8_CODENT, 1," + AllTrim( Str( TamSX3('A2_COD')[1] ) ) + ")"
	cQuery += " AND A2_LOJA    = SUBSTRING( AC8_CODENT, 7," + AllTrim( Str( TamSX3('A2_LOJA')[1] ) ) + ")"
	cQuery += " AND A2_MJURIDI = '1'"
	cQuery += " AND A2_MSBLQL  = '2'"
	cQuery += " AND SU5.D_E_L_E_T_ = ' '"
	cQuery += " AND SA2.D_E_L_E_T_ = ' '"
	cQuery += " AND AC8.D_E_L_E_T_ = ' '"
	cQuery += " AND SA2.A2_COD = '"+cCorresp+"'"

	If !Empty(cLjCorr) .AND. cLjCorr != "##"
		cQuery += " AND SA2.A2_LOJA = '"+cLjCorr+"'"
	EndIf
Else
	cQuery += "SELECT U5_CODCONT, U5_CONTAT, SU5.R_E_C_N_O_ SU5RECNO "
	cQuery += " FROM "+RetSqlName("SU5")+" SU5"
	cQuery += " WHERE U5_FILIAL = '--'"
EndIf

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} JA95F3SU5
Customiza a consulta padrão de advogado para verificar o correspondente
da instância
Uso no cadastro de Instância

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 29/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA95F3SU5()
Local lRet      := .F.
Local aArea     := GetArea()
Local aPesq     := {"U5_CODCONT","U5_CONTAT"}
Local oModel
Local oModelNUQ
Local cQuery


	If IsPesquisa()
		cQuery   := JA95SU5(M->NUQ_CCORRE)
	Else
		oModel    := FWModelActive()
		oModelNUQ := oModel:GetModel('NUQDETAIL')

		//<-- Verifica se o campo esta no model  ->
		IF oModelNUQ:HasField('NUQ_LCORRE')
			cQuery    := JA95SU5( oModelNUQ:GetValue('NUQ_CCORRE') , oModelNUQ:GetValue('NUQ_LCORRE') )
		Else
			cQuery    := JA95SU5( oModelNUQ:GetValue('NUQ_CCORRE') )
		EndIf
	EndIf

	cQuery := ChangeQuery(cQuery, .F.)
	uRetorno := ''
	RestArea( aArea )

	If JurF3Qry( cQuery, 'JURA95F3', 'SU5RECNO', @uRetorno,,aPesq )
		SU5->( dbGoto( uRetorno ) )
		lRet := .T.
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA95VSU5
Verifica se o valor do campo de advogado é válido
Uso no cadastro de Instância

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 29/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA95VSU5()
Local lRet      := .F.
Local aArea     := GetArea()
Local oModel    := FWModelActive()
Local oModelNUQ := oModel:GetModel('NUQDETAIL')
Local cQuery    := JA95SU5( oModelNUQ:GetValue('NUQ_CCORRE') )
Local cAlias    := GetNextAlias()

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

(cAlias)->( dbSelectArea( cAlias ) )
(cAlias)->( dbGoTop() )

While !(cAlias)->( EOF() )
	If (cAlias)->U5_CODCONT == oModel:GetValue('NUQDETAIL','NUQ_CADVOG')
		lRet := .T.
		Exit
	EndIf
	(cAlias)->( dbSkip() )
End

If !lRet
	JurMsgErro(STR0126) //"Campo inválido "
EndIf

(cAlias)->( dbcloseArea() )
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095TICAS
Verifica o título do caso do processo
Uso Geral.

@Param cAssJur     Código do Assunto Jurídico
@Param cCliente    Código do Cliente
@Param cLoja       Código da Loja
@Param cNumCaso    Código do Número do Caso

@Return cRet	   Título do Caso

@author Juliana Iwayama Velho
@since 30/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095TICAS(cAssJur,cCliente,cLoja,cNumCaso)

Local cRet := IF(!EMPTY(M->&(cAssJur)),POSICIONE('NVE',1,XFILIAL('NVE')+M->&(cCliente)+;
				M->&(cLoja)+M->&(cNumCaso),'NVE_TITULO'),'')

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095CASO
Verifica o título do caso do processo
Uso Geral. Campos de inicialização padrão

@Return cRet	   Título do Caso

@author Juliana Iwayama Velho
@since 30/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095CASO()
Local cRet := POSICIONE('NVE',1,XFILIAL('NVE')+NSZ->NSZ_CCLIEN+NSZ->NSZ_LCLIEN+NSZ->NSZ_NUMCAS,'NVE_TITULO')
Return cRet



//-------------------------------------------------------------------
/*/{Protheus.doc} JA095CLI
Filtra a consulta de cliente conforme grupo ou restrição
Uso no cadastro de Processo.

@Return lRet	.T./.F. As informações são válidas ou não
@sample
@author Clóvis Eduardo Teixeira
@since 09/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095CLI()
Local aArea   := GetArea()
Local aAreaSA1:= SA1->(GetArea())
Local lRet    := .F.
Local aSearch := {{'A1_COD',1},{'A1_NOME',2}}
Local aCampos := {'A1_COD','A1_LOJA','A1_NOME'}
Local aFiltro := {}
Local aRestr  := {}
Local cRetFim := ""
Local cRet    := ""
Local nPos    := 0
Local cSQL		:= ""
Local aTemp 	:= {}
Local TABLANC :=  ""
Local aFields	:= {}
Local aOrder  := {}
Local aFldsFilt := {}

Default lNY2InDic:= FWAliasInDic("NY2")

If IsPesquisa() .OR. IsInCallStack("JURA162")

	aRestr:= JA162RstUs()

	If !Empty(aRestr)

		cSQL := "	SELECT SA1.A1_COD, SA1.A1_LOJA, SA1.A1_NOME,  SA1.R_E_C_N_O_ RECNOLAN " + CRLF
		cSQL += 	" FROM " + RetSqlName("SA1") + " SA1 " + CRLF

		If 'CORRESPONDENTES' $ cGrpRest

			cSQL +=        " INNER JOIN " + RetSqlName("NSZ") + " NSZ ON (NSZ.NSZ_FILIAL = '"+xFilial("NSZ")+"' AND "+ CRLF
			cSQL +=                                                     " NSZ.NSZ_CCLIEN = SA1.A1_COD AND " + CRLF
			cSQL +=                                                     " NSZ.NSZ_LCLIEN = SA1.A1_LOJA AND " + CRLF
			cSQL += 																										 " NSZ.NSZ_TIPOAS IN (" + JurSetTAS(.F.) + ") AND" + CRLF
			cSQL +=                                                     " NSZ.D_E_L_E_T_ = ' ') " + CRLF

			cSQL +=         " LEFT JOIN " + RetSqlName("NUQ") + " NUQ ON (NUQ.NUQ_FILIAL = '"+xFilial("NUQ")+"' AND "+ CRLF
		  cSQL +=                                                     " NUQ.NUQ_CAJURI = NSZ.NSZ_COD AND " + CRLF
		  cSQL +=                                                     "	NUQ.NUQ_INSATU = '1' AND " + CRLF
		  cSQL +=                                                     "	NUQ.D_E_L_E_T_ = ' ') " + CRLF
			cSQL += "	INNER JOIN " + RetSqlName("NVK") + " NVK ON (NVK.NVK_FILIAL = '"+xFilial("NVK")+"' AND "+ CRLF
		  cSQL +=                                              " NVK.NVK_CUSER = '"+__CUSERID+"' AND "+ CRLF
		  cSQL +=                                              " NVK.NVK_CCORR = NUQ.NUQ_CCORRE AND "+ CRLF
		  cSQL +=                                              " NVK.NVK_CLOJA = NUQ.NUQ_LCORRE AND "+ CRLF
		  cSQL +=                                              " NVK.NVK_COD   = '" + aRestr[1][1] + "' AND "+ CRLF
		  cSQL +=                                              " NVK.D_E_L_E_T_ = ' ') "+ CRLF

		  cSQL += " UNION " + CRLF

		  cSQL += "	SELECT SA1.A1_COD, SA1.A1_LOJA, SA1.A1_NOME,  SA1.R_E_C_N_O_ RECNOLAN " + CRLF
			cSQL += 	" FROM " + RetSqlName("SA1") + " SA1 " + CRLF

		  cSQL +=        " INNER JOIN " + RetSqlName("NSZ") + " NSZ ON (NSZ.NSZ_FILIAL = '"+xFilial("NSZ")+"' AND "+ CRLF
			cSQL +=                                                     " NSZ.NSZ_CCLIEN = SA1.A1_COD AND " + CRLF
			cSQL +=                                                     " NSZ.NSZ_LCLIEN = SA1.A1_LOJA AND " + CRLF
			cSQL += 																										 " NSZ.NSZ_TIPOAS IN (" + JurSetTAS(.F.) + ") AND" + CRLF
			cSQL +=                                                     " NSZ.D_E_L_E_T_ = ' ') " + CRLF

		  cSQL += "	INNER JOIN " + RetSqlName("NVK") + " NVK ON (NVK.NVK_FILIAL = '"+xFilial("NVK")+"' AND "+ CRLF
			cSQL +=   " NVK.NVK_CUSER = '"+__CUSERID+"' AND "+ CRLF
			cSQL +=   " NVK.NVK_CCORR = NSZ.NSZ_CCORRE AND "+ CRLF
			cSQL +=   " NVK.NVK_CLOJA = NSZ.NSZ_LCORRE AND "+ CRLF
			cSQL +=   " NVK.NVK_COD   = '" + aRestr[1][1] + "' AND "+ CRLF
			cSQL +=   " NVK.D_E_L_E_T_ = ' ') "+ CRLF

		EndIf

		If 'CLIENTES' $ cGrpRest

			cSQL += "	INNER JOIN " + RetSqlName("NWO") + " NWO ON (NWO.NWO_FILIAL = '"+xFilial("NWO")+"' AND "+ CRLF
			cSQL +=                                              " NWO.NWO_CCONF = '" + aRestr[1][1] + "' AND " + CRLF
			cSQL +=                                              " NWO.NWO_CCLIEN = SA1.A1_COD AND "+ CRLF
			cSQL +=                                              " NWO.NWO_CLOJA = SA1.A1_LOJA AND "+ CRLF
			cSQL +=                                              " NWO.D_E_L_E_T_ = ' ') "+ CRLF

			cSQL += "	WHERE	SA1.A1_FILIAL = '"+xFilial("SA1")+"'"+ CRLF
			cSQL +=   " AND SA1.D_E_L_E_T_ = ' ' "+ CRLF

			If lNY2InDic

				cSQL += " UNION " + CRLF

				cSQL += "	SELECT SA1.A1_COD, SA1.A1_LOJA, SA1.A1_NOME,  SA1.R_E_C_N_O_ RECNOLAN " + CRLF
				cSQL += 	" FROM " + RetSqlName("SA1") + " SA1 " + CRLF

				cSQL +=        " INNER JOIN " + RetSqlName("NSZ") + " NSZ ON (NSZ.NSZ_FILIAL = '"+xFilial("NSZ")+"' AND "+ CRLF
				cSQL +=                                                     " NSZ.NSZ_CCLIEN = SA1.A1_COD AND " + CRLF
				cSQL +=                                                     " NSZ.NSZ_LCLIEN = SA1.A1_LOJA AND " + CRLF
				cSQL +=                                                     " NSZ.D_E_L_E_T_ = ' ') " + CRLF
				cSQL +=         " LEFT JOIN " + RetSqlName("NUQ") + " NUQ ON (NUQ.NUQ_FILIAL = '"+xFilial("NUQ")+"' AND "+ CRLF
				cSQL +=                                                     " NUQ.NUQ_CAJURI = NSZ.NSZ_COD AND " + CRLF
				cSQL +=                                                     "	NUQ.NUQ_INSATU = '1' AND " + CRLF
				cSQL +=                                                     "	NUQ.D_E_L_E_T_ = ' ') " + CRLF

				cSQL += "	INNER JOIN " + RetSqlName("NY2") + " NY2 ON (NY2.NY2_FILIAL = '"+xFilial("NY2")+"' AND "+ CRLF
				cSQL +=                                              " NY2.NY2_CCONF = '" + aRestr[1][1] + "' AND " + CRLF
				cSQL +=                                              " NY2.NY2_CGRUP = SA1.A1_GRPVEN AND "+ CRLF
				cSQL +=                                              " NY2.D_E_L_E_T_ = ' ') "+ CRLF

				cSQL += "	WHERE	SA1.A1_FILIAL = '"+xFilial("SA1")+"'"+ CRLF
				cSQL +=   " AND SA1.D_E_L_E_T_ = ' ' "+ CRLF

			Endif

		EndIf

		cSQL += "	GROUP BY SA1.A1_COD, SA1.A1_LOJA, SA1.A1_NOME, SA1.R_E_C_N_O_  " + CRLF

		cSQL := ChangeQuery(cSQL, .F.)

		nPos   := Len(AllTrim(cRet))
		cRetFim:= SUBSTRING(cRet,1,nPos-4)

		aTemp 		:=	JATabFilt('SA1', cSQL)
		TABLANC 	:= aTemp[1]
		aFields		:= aTemp[2]
		aOrder  	:= aTemp[3]
		aFldsFilt 	:= aTemp[4]

		RestArea( aArea )
		RestArea(aAreaSA1)

		dbSelectArea(TABLANC)
		If JurF3Tab( aSearch, TABLANC, {}, aCampos, 'JURA148')
			dbSelectArea("SA1")
			SA1->( dbSetOrder(1) )
			SA1->( dbSeek( xFilial( 'SA1' ) + (TABLANC)->A1_COD+(TABLANC)->A1_LOJA ) )
			lRet := .T.
		EndIf

		//Apaga a Tabela temporária
		( TABLANC )->( dbCloseArea() )
		FErase( TABLANC + IndexExt() )
		FErase( TABLANC + GetDBExtension() )

	Else
		cRetFim := "A1_FILIAL == '"+FwxFilial("SA1",cFilAnt)+"'"

		aAdd( aFiltro, {!Empty(cRetFim) , 'A', 'Filtro', cRetFim} )

		If JurF3Tab( aSearch, 'SA1', aFiltro, aCampos, 'JURA148')
			lRet := .T.
		EndIf

	EndIf

Else
	oModel := FWModelActive()


	if !Empty(oModel:GetValue('NSZMASTER','NSZ_CGRCLI'))
		cRetFim += " .And. A1_GRPVEN == '"+oModel:GetValue('NSZMASTER','NSZ_CGRCLI')+"'"
	endif

	/* Filtro
	[1] Condição para adicionar o filtro ou não
	[2] Tipo = A(Comando ADVPL) / S(Comando SQL)
	[3] Titulo do filtro
	[4] Comando
	[5] Tabela para filtro relacional (apenas para comando SQL)
	*/
	aAdd( aFiltro, {!Empty(cRetFim) , 'A', 'Filtro', cRetFim} )

	If JurF3Tab( aSearch, 'SA1', aFiltro, aCampos, 'JURA148')
		lRet := .T.
	EndIf

EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095VLD
Validação dos campo de Grupo, Cliente e Caso
Verifica se o Cliente, Loja, Caso pertence ao grupo selecionado
@Return lRet	.T./.F. As informações são válidas ou não
@sample
@author Clóvis Eduardo Teixeira
@since 09/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095VLD()
Local oM     := FWModelActive()
Local lRet   := .T.
Local cGrupo := ''

if !Empty(oM:GetValue('NSZMASTER','NSZ_CGRCLI'))

  cGrupo := JurGetDados('SA1', 1, xFilial('SA1') + oM:GetValue('NSZMASTER','NSZ_CCLIEN') + oM:GetValue('NSZMASTER','NSZ_LCLIEN'), 'A1_GRPVEN')

  if cGrupo <> oM:GetValue('NSZMASTER','NSZ_CGRCLI')
	  JurMsgErro(STR0038)
	  lRet := .F.
	  Return lRet
  Endif

Endif
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095PRO
Verificação de Numero de Duplicado por tipo de assunto jurídico
@Return lRet	.T./.F. As informações são válidas ou não
@param  nOpc    Número da operação
@author Clóvis Eduardo Teixeira
@since 09/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095PRO(nOpc)
Local lRet      := .T.
Local oM        := FWModelActive()
Local oMNUQ     := oM:GetModel('NUQDETAIL')
Local cAlias    := Nil
Local cQuery    := ''
Local aArea     := GetArea()
Local cProcDpl  := SuperGetMV('MV_JNUMPRO',.F.,'2')
Local lAterado  := .F.
Local nCt

If nOpc == 4

	For nCt := 1 To oMNUQ:GetQtdLine()

		oMNUQ:GoLine( nCt )

		If oMNUQ:IsFieldUpdated('NUQ_NUMPRO') .And. !oMNUQ:IsDeleted()
			lAterado := .T.
			Exit
		EndIf

	Next

EndIf

If nOpc == 3 .Or. lAterado

	cQuery += "SELECT COUNT(*) QTDE "
	cQuery += "  FROM "+RetSqlName("NUQ")+" NUQ,"+RetSqlName("NSZ")+" NSZ"
	cQuery += " WHERE NUQ_FILIAL = '"+xFilial("NUQ")+"' AND NSZ_FILIAL = '"+xFilial("NSZ")+"'"
	cQuery += "   AND NUQ.D_E_L_E_T_ = ' ' AND NSZ.D_E_L_E_T_ = ' '"
	cQuery += "   AND NSZ_COD = NUQ_CAJURI"
	cQuery += "   AND NUQ_NUMPRO =  '"+AllTrim(oM:GetValue('NUQDETAIL','NUQ_NUMPRO'))+"'"
	cQuery += "   AND NUQ_COD   <>  '"+oM:GetValue('NUQDETAIL','NUQ_COD')+"'"
	cQuery += "   AND NSZ_TIPOAS =  '"+oM:GetValue('NSZMASTER','NSZ_TIPOAS')+"'"
	cQuery += "   AND NUQ_CAJURI <> '"+oM:GetValue('NSZMASTER','NSZ_COD')+"'"
	
	cQuery := ChangeQuery(cQuery)

	cAlias := GetNextAlias()
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

	If !(cAlias)->( EOF() )
		If (cAlias)->QTDE > 0
			If cProcDpl == '2'
				If  FWViewActive() == NIL // Webservice de integração
					lRet := .T.
				ElseIf !(lRet := ApMsgYesNo(STR0085) )
					JurMsgErro(STR0086)
				EndIf
			ElseIf cProcDpl == '1'
				JurMsgErro(STR0039)
				lRet := .F.
			EndIf
		EndIf
	End

	(cAlias)->( dbcloseArea() )

EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuPop(cCajurOri, cCajur, oView, c162TipoAs)
Função utilizada para não permitir que processo seja origem
e incidentes dentro da mesma familia de incidentes.
Uso Geral.
@author Clóvis Eduardo Teixeira
@since 27/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function MenuPop(cFilOri, cCajurOri, cCajur, oView, c162TipoAs)
Local oMenu
Local oMenuItem	 := {}
MENU oMenu POPUP
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Opcoes do MENU.  	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( oMenuItem, MenuAddItem( STR0062,,, .T.,,,, oMenu, { || JA095Tela(cFilOri, cCajur,'1',c162TipoAs),oView:Refresh() },,,,, { || .T. } ) )
aAdd( oMenuItem, MenuAddItem( STR0063,,, .T.,,,, oMenu, { || JA095ProcOrig(cFilOri, cCajurOri) },,,,, { || .T. } ) )

ENDMENU
ACTIVATE POPUP oMenu AT CoordX(), CoordY()
Return NIL

Static Function CoordX()
Local nRet := 850
If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()
	nRet := 1005
EndIf
Return nRet

Static Function CoordY()
Local nRet := 720
If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()
	nRet := 730
EndIf
Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095ProcOrig(cFilOri, cCajur)
Função utilizada para não permitir que processo seja origem e incidentes
dentro da mesma familia de incidentes.
Uso Geral.
@author Clóvis Eduardo Teixeira
@since 27/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095ProcOrig(cFilOri, cCajur)
Local cRotina := 'JURA095'
Local aArea   := GetArea()
Local cTipoAS  := JurGetDados("NSZ",1,cFilOri + cCajur, "NSZ_TIPOAS")

If !Empty(cCajur)
	NSZ->(DBSetOrder(1))

	If NSZ->(dbSeek(cFilOri + cCajur))
		MsgRun(STR0047, STR0061,{|| FWExecView( STR0061, cRotina, 4,, { || lOk := .T., lOk },,,aShow) }) //Carregando... Processo Origem
	Endif

Else
 JurMsgErro( STR0060 )
EndIf

RestArea(aArea)

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095Tela(cFilOri, cAssJur, cTela, c162TipoAs)
Função para visualização e alteração do Incidente
@Return lRet	.T./.F. As informações são válidas ou não
@sample
@param cAssJur - Código do assunto jurídico
@param cTela - 1 - Incidentes 2 - Vinculo
@param c162TipoAs Tipo Assunto Jurídico Pai

@author Clóvis Eduardo Teixeira
@since 20/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095Tela(cFilOri, cAssJur, cTela, c162TipoAs)
Local aArea      := GetArea()
Local aAreaNSZ   := NSZ->( GetArea() )
Local aAreaNT9   := NT9->( GetArea() )
Local aAreaNUQ   := NUQ->( GetArea() )
Local oM         := FWModelActive()
Local nOpc       := oM:GetOperation()
Local cTipoAJ    := oM:GetValue('NSZMASTER','NSZ_TIPOAS')
Local cIdBrowse  := ''
Local cIdRodape  := ''
Local cQuery     := ''
Local cCajur     := ''
Local nI         := 0
Local nAt        := 0
Local cTrab      := GetNextAlias()
Local cCaJur2    := ''
Local cQryAlias  := ''
Local cNameCpo   := ''
Local aCampos    := {}
Local aStru      := {}
Local aAux       := {}
Local aDesdobra  := {}
Local cRotina    := 'JA095Tela'
Local cTitle     := ''//IIF(cTela == '1', STR0040, STR0066)
Local oBrowse, oColumn, oDlg, oTela, oPnlBrw, oPnlRoda
Local oBtnIncluir, oBtnAlterar, oBtnExcluir, oBtnVincular, oBtnSair, oBtnVisual
Local bVBtnInc		:= .T.
Local bVBtnAlt		:= .T.
Local bVBtnVis		:= .T.
Local bVBtnExc		:= .T.
Local bVBtnVin		:= .T.
Local cTabPadrao
Local lBntIncl    := .T.

Default lNYJInDic := FWAliasInDic("NYJ")

If cTela == '1'
	cTitle := STR0040
ElseIf cTela == '2'
	cTitle := STR0066
Else
	cTitle := STR0137
EndIf

if !nOpc == 3

	If cTela == '1' //Verificação do tipo de tela para montagem da query

		cTabPadrao := "NSZ"

		/*Estrutura aCampos
		1- Campo
		2- Título
		3- Tabela
		4- Apelido tabela
		5- Filtro
		6- Tabela pai
		7- Apelido tabela pai
		8- Nome do campo na consulta (Algum apelido caso necessário)
		9- Relacionamento (.T. Join, .F. Outer Join)*/

		/*Em alguns casos o título usado não é do próprio campo do grid
		pois algumas tabelas não ficam disponíveis na NUZ.*/

		aCampos := {}

		If c162TipoAs != '008' .Or. !lNYJInDic
			aAdd(aCampos, {"NSZ_FILIAL",J95TitCpo("NSZ_FILIAL",cTipoAJ),"NSZ","NSZ001",Nil,"NSZ","NSZ001","NSZ_FILIAL",.T.})
			aAdd(aCampos, {"NSZ_COD",J95TitCpo("NSZ_COD",cTipoAJ),"NSZ","NSZ001","NSZ001.NSZ_CPRORI='" + cAssJur + "'","NSZ","NSZ001","NSZ001.NSZ_COD",.T.})
			aAdd(aCampos, {"NSZ_CCLIEN",J95TitCpo("NSZ_CCLIEN",cTipoAJ),"NSZ","NSZ001",Nil,"NSZ","NSZ001","NSZ_CCLIEN",.T.})
			aAdd(aCampos, {"NSZ_LCLIEN",J95TitCpo("NSZ_LCLIEN",cTipoAJ),"NSZ","NSZ001",Nil,"NSZ","NSZ001","NSZ_LCLIEN",.T.})
			aAdd(aCampos, {"NSZ_NUMCAS",J95TitCpo("NSZ_NUMCAS",cTipoAJ),"NSZ","NSZ001",Nil,"NSZ","NSZ001","NSZ_NUMCAS",.T.})
			aAdd(aCampos, {"NSZ_SITUAC",J95TitCpo("NSZ_SITUAC",cTipoAJ),"NSZ","NSZ001",Nil,"NSZ","NSZ001","NSZ_SITUAC",.T.})
			aAdd(aCampos, {"NUQ_INSTAN",J95TitCpo("NUQ_INSTAN",cTipoAJ),"NUQ","NUQ001","NUQ001.NUQ_INSATU = '1'","NSZ","NSZ001","NUQ_INSTAN",.T.})
			aAdd(aCampos, {"NUQ_NUMPRO",J95TitCpo("NUQ_NUMPRO",cTipoAJ),"NUQ","NUQ001","NUQ001.NUQ_INSATU = '1'","NSZ","NSZ001","NUQ_NUMPRO",.T.})
			aAdd(aCampos, {"NQU_DESC",J95TitCpo("NUQ_DTIPAC",cTipoAJ),"NQU","NQU001",Nil,"NUQ","NUQ001","NQU_DESC",.T.})
			aAdd(aCampos, {"NYB_DESC",J95TitCpo("NSZ_DTIPAS",cTipoAJ),"NYB","NYB001",Nil,"NSZ","NSZ001","NYB_DESC",.T.})
		Else
			aAdd(aCampos, {"NSZ_FILIAL",J95TitCpo("NSZ_FILIAL",cTipoAJ),"NSZ","NSZ001",Nil,"NSZ","NSZ001","NSZ_FILIAL",.T.})
			aAdd(aCampos, {"NSZ_COD",J95TitCpo("NSZ_COD",cTipoAJ),"NSZ","NSZ001","NSZ001.NSZ_CPRORI='" + cAssJur + "'","NSZ","NSZ001","NSZ_COD",.T.})
			aAdd(aCampos, {"NSZ_CCLIEN",J95TitCpo("NSZ_CCLIEN",cTipoAJ),"NSZ","NSZ001",Nil,"NSZ","NSZ001","NSZ_CCLIEN",.T.})
			aAdd(aCampos, {"NSZ_LCLIEN",J95TitCpo("NSZ_LCLIEN",cTipoAJ),"NSZ","NSZ001",Nil,"NSZ","NSZ001","NSZ_LCLIEN",.T.})
			aAdd(aCampos, {"NSZ_NUMCAS",J95TitCpo("NSZ_NUMCAS",cTipoAJ),"NSZ","NSZ001",Nil,"NSZ","NSZ001","NSZ_NUMCAS",.T.})
			aAdd(aCampos, {"NSZ_SITUAC",J95TitCpo("NSZ_SITUAC",cTipoAJ),"NSZ","NSZ001",Nil,"NSZ","NSZ001","NSZ_SITUAC",.T.})
			If lNYJInDic
				aAdd(aCampos, {"NYJ_NOMEFT",J95TitCpo("NYJ_NOMEFT",cTipoAJ),"NYJ","NYJ001","NYJ001.NYJ_UNIDAD='1'","NSZ","NSZ001","NYJ_NOMEFT",.F.})
				aAdd(aCampos, {"NYJ_CTPSOC",J95TitCpo("NYJ_CTPSOC",cTipoAJ),"NYJ","NYJ001","NYJ001.NYJ_UNIDAD='1'","NSZ","NSZ001","NYJ_CTPSOC",.F.})
			EndIf
			aAdd(aCampos, {"NYB_DESC",J95TitCpo("NSZ_DTIPAS",cTipoAJ),"NYB","NYB001",Nil,"NSZ","NSZ001","NYB_DESC",.T.})
		Endif

	ElseIf cTela == '2'

		cTabPadrao := "NSZ"

		aCampos := {}

		If c162TipoAs != '008'
			aAdd(aCampos, {"NSZ_FILIAL",J95TitCpo("NSZ_FILIAL",cTipoAJ),"NSZ","NSZ001",Nil,"NSZ","NSZ001","NSZ_FILIAL",.T.})
			aAdd(aCampos, {"NVO_CAJUR2",J95TitCpo("NSZ_COD",cTipoAJ),"NVO","NVO001","NVO001.NVO_CAJUR2 = NSZ001.NSZ_COD AND NVO001.NVO_CAJUR1 = '" + cAssJur + "' AND NVO001.NVO_CAJUR2 <> NVO001.NVO_CAJUR1","NSZ","NSZ001","NVO_CAJUR2",.T.})
			aAdd(aCampos, {"NSZ_CCLIEN",J95TitCpo("NSZ_CCLIEN",cTipoAJ),"NSZ","NSZ001",Nil,"NSZ","NSZ001","NSZ_CCLIEN",.T.})
			aAdd(aCampos, {"NSZ_LCLIEN",J95TitCpo("NSZ_LCLIEN",cTipoAJ),"NSZ","NSZ001",Nil,"NSZ","NSZ001","NSZ_LCLIEN",.T.})
			aAdd(aCampos, {"NSZ_NUMCAS",J95TitCpo("NSZ_NUMCAS",cTipoAJ),"NSZ","NSZ001",Nil,"NSZ","NSZ001","NSZ_NUMCAS",.T.})
			aAdd(aCampos, {"NSZ_SITUAC",J95TitCpo("NSZ_SITUAC",cTipoAJ),"NSZ","NSZ001",Nil,"NSZ","NSZ001","NSZ_SITUAC",.T.})
			aAdd(aCampos, {"NUQ_INSTAN",J95TitCpo("NUQ_INSTAN",cTipoAJ),"NUQ","NUQ001","NUQ001.NUQ_INSATU = '1'","NSZ","NSZ001","NUQ_INSTAN",.T.})
			aAdd(aCampos, {"NUQ_NUMPRO",J95TitCpo("NUQ_NUMPRO",cTipoAJ),"NUQ","NUQ001","NUQ001.NUQ_INSATU = '1'","NSZ","NSZ001","NUQ_NUMPRO",.T.})
			aAdd(aCampos, {"NQU_DESC",J95TitCpo("NUQ_DTIPAC",cTipoAJ),"NQU","NQU001",Nil,"NUQ","NUQ001","NQU_DESC",.T.})
			aAdd(aCampos, {"NYB_DESC",J95TitCpo("NSZ_DTIPAS",cTipoAJ),"NYB","NYB001",Nil,"NSZ","NSZ001","NYB_DESC",.T.})
		Else
			aAdd(aCampos, {"NSZ_FILIAL",J95TitCpo("NSZ_FILIAL",cTipoAJ),"NSZ","NSZ001",Nil,"NSZ","NSZ001","NSZ_FILIAL",.T.})
			aAdd(aCampos, {"NVO_CAJUR2",J95TitCpo("NSZ_COD",cTipoAJ),"NVO","NVO001","NVO001.NVO_CAJUR2 = NSZ001.NSZ_COD AND NVO001.NVO_CAJUR1 = '" + cAssJur + "' AND NVO001.NVO_CAJUR2 <> NVO001.NVO_CAJUR1","NSZ","NSZ001","NVO_CAJUR2",.T.})
			aAdd(aCampos, {"NSZ_CCLIEN",J95TitCpo("NSZ_CCLIEN",cTipoAJ),"NSZ","NSZ001",Nil,"NSZ","NSZ001","NSZ_CCLIEN",.T.})
			aAdd(aCampos, {"NSZ_LCLIEN",J95TitCpo("NSZ_LCLIEN",cTipoAJ),"NSZ","NSZ001",Nil,"NSZ","NSZ001","NSZ_LCLIEN",.T.})
			aAdd(aCampos, {"NSZ_NUMCAS",J95TitCpo("NSZ_NUMCAS",cTipoAJ),"NSZ","NSZ001",Nil,"NSZ","NSZ001","NSZ_NUMCAS",.T.})
			aAdd(aCampos, {"NSZ_SITUAC",J95TitCpo("NSZ_SITUAC",cTipoAJ),"NSZ","NSZ001",Nil,"NSZ","NSZ001","NSZ_SITUAC",.T.})
			If lNYJInDic
				aAdd(aCampos, {"NYJ_NOMEFT",J95TitCpo("NYJ_NOMEFT",cTipoAJ),"NYJ","NYJ001","NYJ001.NYJ_UNIDAD='1'","NSZ","NSZ001","NYJ_NOMEFT",.F.})
				aAdd(aCampos, {"NYJ_CTPSOC",J95TitCpo("NYJ_CTPSOC",cTipoAJ),"NYJ","NYJ001","NYJ001.NYJ_UNIDAD='1'","NSZ","NSZ001","NYJ_CTPSOC",.F.})
			EndIf
			aAdd(aCampos, {"NYB_DESC",J95TitCpo("NSZ_DTIPAS",cTipoAJ),"NYB","NYB001",Nil,"NSZ","NSZ001","NYB_DESC",.T.})
		Endif

	ElseIf cTela == '3'

		cTabPadrao := "NSZ"

		aCampos := {}
		aAdd(aCampos, {"NSZ_FILIAL",J95TitCpo("NSZ_FILIAL",cTipoAJ),"NSZ","NSZ001",Nil,"NSZ","NSZ001","NSZ_FILIAL",.T.})
		aAdd(aCampos, {"NXX_CAJURD",J95TitCpo("NSZ_COD",cTipoAJ),"NXX","NXX001","NXX001.NXX_CAJURD = NSZ001.NSZ_COD AND NXX001.NXX_CAJURO = '" + cAssJur + "' AND NXX001.NXX_CAJURO <> NXX001.NXX_CAJURD","NSZ","NSZ001","NXX001.NXX_CAJURD",.T.})
		aAdd(aCampos, {"NSZ_CCLIEN",J95TitCpo("NSZ_CCLIEN",cTipoAJ),"NSZ","NSZ001",Nil,"NSZ","NSZ001","NSZ001.NSZ_CCLIEN",.T.})
		aAdd(aCampos, {"NSZ_LCLIEN",J95TitCpo("NSZ_LCLIEN",cTipoAJ),"NSZ","NSZ001",Nil,"NSZ","NSZ001","NSZ001.NSZ_LCLIEN",.T.})
		aAdd(aCampos, {"NSZ_NUMCAS",J95TitCpo("NSZ_NUMCAS",cTipoAJ),"NSZ","NSZ001",Nil,"NSZ","NSZ001","NSZ001.NSZ_NUMCAS",.T.})
		aAdd(aCampos, {"NSZ_SITUAC",J95TitCpo("NSZ_SITUAC",cTipoAJ),"NSZ","NSZ001",Nil,"NSZ","NSZ001","NSZ001.NSZ_SITUAC",.T.})
		aAdd(aCampos, {"NYB_DESC",J95TitCpo("NSZ_DTIPAS",cTipoAJ),"NYB","NYB001",Nil,"NSZ","NSZ001","NYB001.NYB_DESC",.T.})

	Endif

	Define MsDialog oDlg FROM 0, 0 To 400, 600 Title cTitle Pixel style DS_MODALFRAME

	oTela     := FWFormContainer():New( oDlg )
	cIdBrowse := oTela:CreateHorizontalBox( 84 )
	cIdRodape := oTela:CreateHorizontalBox( 16 )
	oTela:Activate( oDlg, .F. )

	oPnlBrw   := oTela:GeTPanel( cIdBrowse )
	oPnlRoda  := oTela:GeTPanel( cIdRodape )

	//-------------------------------------------------------------------
	// Define o Browse
	//-------------------------------------------------------------------
	oBrowse := TJurBrowse():New(oPnlBrw)
	oBrowse:SetAlias(cTrab)
	oBrowse:SetDataQueryX3(aCampos,cTabPadrao)
	oBrowse:SetDoubleClick({||JA095ALT((cTrab)->(FieldGet(1)), AllTrim((cTrab)->(FieldGet(2))),cTela)})
	oBrowse:Activate()

	//<--- Botão Visualizar --->
	If cTela == '3'
		@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 073 Button oBtnVisual Prompt STR0002;
		Size 25 , 12 Of oPnlRoda Pixel Action ( JA095VIS((cTrab)->(FieldGet(1)),AllTrim((cTrab)->(FieldGet(2))), cTela))
	Else
		/*<---	 Se a origem for Incidente ou Vinculados,será necessário passar pela função de restrição de acesso. --->	*/
		// Incidente
		If cTela == '1'.And.JA162AcRst('01', 2)
			@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 073 Button oBtnVisual Prompt STR0002;
			Size 25 , 12 Of oPnlRoda Pixel Action ( JA095VIS((cTrab)->(FieldGet(1)), AllTrim((cTrab)->(FieldGet(2))), cTela))
		ElseIf cTela == '1'
			bVBtnVis := .F.
		EndIF
		// Vinculado
		If cTela == '2'.And.JA162AcRst('02', 2)
			@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 073 Button oBtnVisual Prompt STR0002;
			Size 25 , 12 Of oPnlRoda Pixel Action ( JA095VIS((cTrab)->(FieldGet(1)), AllTrim((cTrab)->(FieldGet(2))), cTela))
		ElseIf cTela == '2'
			bVBtnVis := .F.
		EndIF
	EndIF

	//<--- Botão Alterar --->
	If cTela == '3'
		@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 110 Button oBtnAlterar Prompt STR0004;
		Size 25 , 12 Of oPnlRoda Pixel Action ( JA095ALT((cTrab)->(FieldGet(1)), AllTrim((cTrab)->(FieldGet(2))), cTela), ;
		                                                 oBrowse:DeActivate(.T.), oBrowse:Activate() )
	Else
		/*<---	 Se a origem for Incidente ou Vinculados,será necessário passar pela função de restrição de acesso. --->	*/
		// Incidente
		If cTela == '1'.And.JA162AcRst('01', 4)
			@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 110 Button oBtnAlterar Prompt STR0004;
			Size 25 , 12 Of oPnlRoda Pixel Action ( JA095ALT((cTrab)->(FieldGet(1)), AllTrim((cTrab)->(FieldGet(2))), cTela), ;
			    													oBrowse:DeActivate(.T.), oBrowse:Activate() )
		ElseIf cTela == '1'
			bVBtnAlt := .F.	// Se a origem for cTela = 1, mas não passou pela restrição, a variavel ficará como falsa para não mostrar em tela
		EndIf
		// Vinculado
		If cTela == '2'.And.JA162AcRst('02', 4)
			@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 110 Button oBtnAlterar Prompt STR0004;
			Size 25 , 12 Of oPnlRoda Pixel Action ( JA095ALT((cTrab)->(FieldGet(1)), AllTrim((cTrab)->(FieldGet(2))), cTela), ;
			 														oBrowse:DeActivate(.T.), oBrowse:Activate() )
		ElseIf cTela == '2'
			bVBtnAlt := .F.
		EndIF
	EndIF

	//<--- Botão Vincular --->
	If cTela ==  '3'
		@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 147 Button oBtnVincular Prompt STR0052;
		Size 25 , 12 Of oPnlRoda Pixel Action ( JA095VIN(cFilOri, cAssJur,cTipoAJ, cTela), oBrowse:DeActivate(.T.), oBrowse:Activate())
	Else
		/*<---	 Se a origem for Incidente ou Vinculados,será necessário passar pela função de restrição de acesso. --->	*/
		//Incidente
		If cTela == '1'.And.JA162AcRst('01', 3)
			@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 147 Button oBtnVincular Prompt STR0052;
			Size 25 , 12 Of oPnlRoda Pixel Action ( JA095VIN(cFilOri, cAssJur,cTipoAJ, cTela), oBrowse:DeActivate(.T.), oBrowse:Activate())
		ElseIf cTela == '1'
			bVBtnVin  := .F.
		Endif
		// Vinculo
		If cTela == '2'.And.JA162AcRst('02', 3)
			@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 147 Button oBtnVincular Prompt STR0052;
			Size 25 , 12 Of oPnlRoda Pixel Action ( JA095VIN(cFilOri, cAssJur,cTipoAJ, cTela), oBrowse:DeActivate(.T.), oBrowse:Activate())
		ElseIf cTela == '2'
			bVBtnVin  := .F.
		Endif
	EndIF

	//<---- Botão Incluir --->
	If Existblock( "JA95TELA_PNA" )
		If Valtype(lBntIncl := ExecBlock( 'JA95TELA_PNA', .T., .F.)	) != 'L' //<-- Ponto de Entrada para que o botão "incluir" não seja visualizado
			lBntIncl := .T.
		EndIf
	EndIf

	If cTela == '3'
		@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 184 Button oBtnIncluir Prompt STR0003;
		Size 25 , 12 Of oPnlRoda Pixel Action (JA095INC(cTipoAJ,,cTela), oBrowse:DeActivate(.T.), oBrowse:Activate())
	Else
		/*<---	 Se a origem for Incidente ou Vinculados,será necessário passar pela função de restrição de acesso. -->*/
		//Incidente
		If cTela == '1'.And.JA162AcRst('01', 3)
			@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 184 Button oBtnIncluir Prompt STR0003;
			Size 25 , 12 Of oPnlRoda Pixel Action (JA095INC(cTipoAJ,,cTela), oBrowse:DeActivate(.T.), oBrowse:Activate())
		ElseIf cTela == '1'
			bVBtnInc  := .F.
		Endif
		// Vinculo
		If lBntIncl
			If cTela == '2'.And.JA162AcRst('02', 3)
				@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 184 Button oBtnIncluir Prompt STR0003;
				Size 25 , 12 Of oPnlRoda Pixel Action (JA095INC(cTipoAJ, cAssJur, cTela ), oBrowse:DeActivate(.T.), oBrowse:Activate())
			ElseIf cTela == '2'
				bVBtnInc  := .F.
			Endif
		EndIf
	EndIf


	//<---- Botão Excluir --->
	If cTela == '3'
		@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 221 Button oBtnExcluir  Prompt STR0005 ;
		Size 25 , 12 Of oPnlRoda Pixel Action ( JA095DEL((cTrab)->(FieldGet(1)), AllTrim((cTrab)->(FieldGet(2))), cFilOri, cAssJur, cTela), ;
		oBrowse:DeActivate(.T.), oBrowse:Activate() )
	Else
		/*<---	 Se a origem for Incidente ou Vinculados,será necessário passar pela função de restrição de acesso. --->	*/
		// Incidente
		If cTela == '1'.And.JA162AcRst('01', 5)
			@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 221 Button oBtnExcluir  Prompt STR0005 ;
			Size 25 , 12 Of oPnlRoda Pixel Action ( JA095DEL((cTrab)->(FieldGet(1)), AllTrim((cTrab)->(FieldGet(2))), cFilOri, cAssJur, cTela), ;
			oBrowse:DeActivate(.T.), oBrowse:Activate() )
		ElseIf cTela == '1'
			bVBtnExc := .F.	// Se a origem for cTela = 1, mas não passou pela restrição, a variavel ficará como falsa para não mostrar em tela
		EndIf
		// Vinculado
		If cTela == '2'.And.JA162AcRst('02', 5)
			@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 221 Button oBtnExcluir  Prompt STR0005 ;
			Size 25 , 12 Of oPnlRoda Pixel Action ( JA095DEL((cTrab)->(FieldGet(1)), AllTrim((cTrab)->(FieldGet(2))), cFilOri, cAssJur, cTela), ;
			oBrowse:DeActivate(.T.), oBrowse:Activate() )
		ElseIf cTela == '2'
			bVBtnExc := .F.	// Se a origem for cTela = 1, mas não passou pela restrição, a variavel ficará como falsa para não mostrar o botão em tela
		EndIf
	EndIf

	//<---- Botão Sair ---->
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 273 Button oBtnSair Prompt STR0051;
	Size 25 , 12 Of oPnlRoda Pixel Action ( oDlg:End() )

	If cTela <> '3'
		If bVBtnVis.AND.!JA162AcRst('01')
			oBtnVisual:Disable()
		EndIf

		If nOpc < 3
			If bVBtnAlt
				oBtnAlterar:Disable()
			EndIF
			If bVBtnVin
				oBtnVincular:Disable()
			EndIF
			If bVBtnInc.And.cTela == '1'
				oBtnIncluir:Disable()
			Endif
			If bVBtnExc
				oBtnExcluir:Disable()
			EndIF
		Else
			IF bVBtnAlt
				oBtnAlterar:Enable()
			EndIf
			If bVBtnVin
				oBtnVincular:Enable()
			EndIf
			if bVBtnInc.And.cTela == '1'
				oBtnIncluir:Enable()
			Endif
			If bVBtnExc
				oBtnExcluir:Enable()
			EndIF
		Endif
	Else
		If nOpc < 3
			If bVBtnVis
				If !JA162AcRst('17')
					oBtnVisual:Disable()
				Else
					oBtnVisual:Enable()
				EndIf
			EndIf

			If bVBtnAlt
				oBtnAlterar:Disable()
			EndIf

			IF bVBtnVin
				oBtnVincular:Disable()
			EndIF
			If bVBtnExc
				oBtnExcluir:Disable()
			EndIF
		Else
			If JA162AcRst('17', 4)
				If bVBtnAlt
					oBtnAlterar:Enable()
				EndIF

				IF bVBtnVin
					oBtnVincular:Enable()
				EndIF
			Else
				IF bVBtnAlt
					oBtnAlterar:Disable()
				EndIF

				If bVBtnVin
					oBtnVincular:Disable()
				EndIf
			EndIf

			If bVBtnExc.And.JA162AcRst('17', 5)
				oBtnExcluir:Enable()
			ElseIf bVBtnExc
				oBtnExcluir:Disable()
			EndIf
		Endif
	EndIf

	//-------------------------------------------------------------------
	// Ativação do janela
	//-------------------------------------------------------------------
	Activate MsDialog oDlg Centered
	If (nOpc == 3 .Or. nOpc == 4) .And. !(c162TipoAs $ '006/008/009/010/011')

		//<-- Verifica se o campo esta no model 'NSZMASTER2' ->
		IF oM:GetModel('NSZMASTER2'):HasField('NSZ_QTINCI')
			oM:LoadValue('NSZMASTER2','NSZ_QTINCI',JA095Qtde(cAssJur,'1'))
		EndIf

		//<-- Verifica se o campo esta no model 'NSZMASTER2' ->
		IF oM:GetModel('NSZMASTER2'):HasField('NSZ_QTVINC')
			oM:LoadValue('NSZMASTER2','NSZ_QTVINC',JA095Qtde(cAssJur,'2'))
		EndIf
		//<-- Verifica se o campo esta no model 'NSZMASTER2' ->
		IF oM:GetModel('NSZMASTER2'):HasField('NSZ_QTRELA')
			oM:LoadValue('NSZMASTER2','NSZ_QTRELA',JA095Qtde(cAssJur,'3'))
		EndIf
	EndIf

Else
	If cTela == '1'
		JurMsgErro(STR0057) //Para acessar a tela de incidentes é preciso salvar o registro!
	ElseIf cTela == '2'
		JurMsgErro(STR0065) //Para acessar a tela de vinculo é preciso salvar o registro!
	ElseIf cTela == '3'
		JurMsgErro(STR0143) //Para acessar a tela de relacionamentos é preciso salvar o registro!
	Endif
Endif

RestArea( aAreaNT9 )
RestArea( aAreaNUQ )
RestArea( aAreaNSZ )
RestArea( aArea )

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095VIS(cCajur, cTela)
Função para visualização do Incidente
@Return lRet	.T./.F. As informações são válidas ou não
@sample JA095VIS(NSZ->NSZ_COD)
@author Clóvis Eduardo Teixeira
@since 20/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095VIS(cFilOri, cCajur, cTela)
Local cRotina  := 'JURA095'
Local cMsg     := ''//IIF (cTela == '1', STR0046 , STR0066 )
Local cMsgErro := ''//IIF (cTela == '1', STR0049 , STR0067 )
Local cTipoAS  := JurGetDados("NSZ",1, cFilOri + cCajur, "NSZ_TIPOAS")

//If Fwfldget('NSZ_TIPOAS') == '05' .Or. Fwfldget('NSZ_TIPOAS') == '06' .Or. Fwfldget('NSZ_TIPOAS') == '07' .Or. Fwfldget('NSZ_TIPOAS') == '08'
//If NSZ->NSZ_TIPOAS == '05' .Or. NSZ->NSZ_TIPOAS == '06' .Or. NSZ->NSZ_TIPOAS == '07' .Or. NSZ->NSZ_TIPOAS == '08'

If cTela == '1'
	cMsg     := STR0046
	cMsgErro := STR0049
ElseIf cTela == '2'
	cMsg     := STR0066
	cMsgErro := STR0067
Else
	cMsg     := STR0137
	cMsgErro := STR0139
EndIf

If !Empty(cCajur)
	NSZ->(DBSetOrder(1))

	If NSZ->(dbSeek(cFilOri + cCajur))
 		MsgRun(STR0047, cMsg,{|| FWExecView( cMsg, cRotina, 1,, { || lOk := .T., lOk },,,aShow) }) //Carregando... Incidentes do Processo/Vinculo do Processo
	Endif

Else
  JurMsgErro( cMsgErro )
EndIf

Return NIL
//-------------------------------------------------------------------
/*/{Protheus.doc} JA095ALT(cFilOri, cCajur, cTela)
Função para visualização e alteração do Incidente
@Return lRet	.T./.F. As informações são válidas ou não
@sample JA095ALT(NSZ->NSZ_COD)
@author Clóvis Eduardo Teixeira
@since 20/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095ALT(cFilOri, cCajur, cTela)
Local cRotina  := 'JURA095'
Local cMsg       := ''//IIF (cTela == '1', STR0046 , STR0066 )
Local cMsgErro  := ''//IIF (cTela == '1', STR0049 , STR0067 )
Local cTipoAS   := JurGetDados("NSZ",1, cFilOri + cCajur, "NSZ_TIPOAS")

If cTela == '1'
	cMsg     := STR0046
	cMsgErro := STR0049
ElseIf cTela == '2'
	cMsg     := STR0066
	cMsgErro := STR0067
Else
	cMsg     := STR0137
	cMsgErro := STR0139
EndIf

If !Empty(cCajur)
	NSZ->(DBSetOrder(1))

	If NSZ->(dbSeek(cFilOri + cCajur))
 		MsgRun(STR0047, cMsg,{|| FWExecView( cMsg, cRotina, 4,, { || lOk := .T., lOk },,,aShow) }) //Carregando... Incidentes do Processo/Vinculo do Processo
	Endif

Else
  JurMsgErro( cMsgErro )
EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095DEL(cCajur, cCajurPai, cTela)
Função para desvincular um incidente de seu processo origem
@Return lRet	.T./.F. As informações são válidas ou não
@author Clóvis Eduardo Teixeira
@since 20/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
JA095DEL((cTrab)->(FieldGet(1)), AllTrim((cTrab)->(FieldGet(2))), cFilOri, cAssJur, cTela)
Function JA095DEL(cFilDes, cCajur, cFilOri, cCajurPai, cTela)
Local cMsgConf := ''//IIF (cTela == '1', STR0053 , STR0068 )
Local cMsgErro := ''//IIF (cTela == '1', STR0049 , STR0067 )
local lErro	:= .F.

If cTela == '1'
	cMsgConf := STR0053
	cMsgErro := STR0049
ElseIf cTela == '2'
	cMsgConf := STR0068
	cMsgErro := STR0067
Else
	cMsgConf := STR0138
	cMsgErro := STR0139
EndIf

If !Empty(cCajur) .And. ApMsgYesNo(cMsgConf)

	Do Case
		Case cTela == '1'
			//Exclusão de Incidente
			If NSZ->(dbSeek(cFilDes + cCajur))
				RecLock('NSZ', .F.)
				NSZ->NSZ_CPRORI := ''
				MsUnlock()

				If __lSX8
				  ConFirmSX8()
				  ApMsgInfo(STR0070)
				EndIf
			Else
				JurMsgErro(STR0054)
			Endif

		Case cTela == '2'
			//Exclusão de Vinculo
			// Pai
			If NVO->(dbSeek(xFilial('NVO') +cFilDes +cCajur +cFilOri +cCajurPai))
				  RecLock('NVO', .F.)
				  dbDelete()
				  MsUnlock()
			Else
				 lErro := .T.
			EndIf

			// Filho
			If NVO->(dbSeek(xFilial('NVO') +cFilOri +cCajurPai +cFilDes +cCajur))
				  RecLock('NVO', .F.)
				  dbDelete()
				  MsUnlock()
			Else
				 lErro := .T.
			EndIf

			If lErro
				JurMsgErro(STR0054)// 'Erro ao desvincular o processo'
			Else
				If __lSX8
					ConFirmSX8()
					ApMsgInfo(STR0071)
				EndIf
			EndIf

		Case cTela == '3'
			// Relacinados
			// Pai
			If NXX->(dbSeek(xFilial('NXX') +cFilOri +cCajurPai +cFilDes +cCajur))
				  RecLock('NXX', .F.)
				  dbDelete()
				  MsUnlock()
			Else
				 lErro := .T.
			EndIf

			// Filho
			If NXX->(dbSeek(xFilial('NXX') +cFilDes +cCajur +cFilOri + cCajurPai))
				  RecLock('NXX', .F.)
				  dbDelete()
				  MsUnlock()
			Else
					lErro := .T.
			EndIf

			If lErro
				JurMsgErro(STR0144)//'Erro ao desvincular os processos'
			Else
				If __lSX8
					ConFirmSX8()
					ApMsgInfo(STR0071)
				EndIf
			EndIf

	End Case

ElseIf Empty(cCajur)
  	JurMsgErro( cMsgErro )
EndIf

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} JA095INC(cTpAssJur, cAsJROri, cTelaOr)
Função que exibe a tela de incidentes.
@parame cTpAssJur --> Codigo do tipo de assunto jurídico
@Return lRet NIL
@sample
@author Clóvis Eduardo Teixeira
@since 20/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA095INC(cTpAssJur, cAsJROri, cTelaOr)
Local nExec		    := 99
Local cRotina     := 'JURA095'
Local nOper       := 3
Local oM          := FWModelActive()
Private cFilOri   := oM:GetValue('NSZMASTER','NSZ_FILIAL')
Private cAssJur   := oM:GetValue('NSZMASTER','NSZ_COD')
Private cTipoAJ   := oM:GetValue('NSZMASTER','NSZ_TIPOAS')
Private cGrupo    := oM:GetValue('NSZMASTER','NSZ_CGRCLI')
Private cCodCli   := oM:GetValue('NSZMASTER','NSZ_CCLIEN')
Private cCodLoja  := oM:GetValue('NSZMASTER','NSZ_LCLIEN')
Private cNumCaso  := oM:GetValue('NSZMASTER','NSZ_NUMCAS')
Private cCodEsc   := oM:GetValue('NSZMASTER','NSZ_CESCRI')
Private cCodArea  := oM:GetValue('NSZMASTER','NSZ_CAREAJ')
Private cCodSArea := oM:GetValue('NSZMASTER','NSZ_CSUBAR')
Private cCord     := oM:GetValue('NSZMASTER','NSZ_CPART1')
Private cAdvg     := oM:GetValue('NSZMASTER','NSZ_CPART2')
Private cEstag    := oM:GetValue('NSZMASTER','NSZ_CPART3')

Private cSCord     := oM:GetValue('NSZMASTER','NSZ_SIGLA1')
Private cSAdvg     := oM:GetValue('NSZMASTER','NSZ_SIGLA2')
Private cSEstag    := oM:GetValue('NSZMASTER','NSZ_SIGLA3')

Private cComarc   //:= oM:GetValue('NUQDETAIL','NUQ_CCOMAR')

Default cTpAssJur	 := ''
Default cAsJROri	 := ''
Default cTelaOr	 := ''

If c162TipoAs > '050'
	c162TipoAs := JurGetDados('NYB', 1, xFilial('NYB') + c162TipoAs, 'NYB_CORIG')
EndIf

//<-- Se o campo NUQ_CCOMAR existir em NUQDETAIL e o perfil não forem dos tipos: Consultivo (05). Licitações (10) ou Marcas e Paten (11) não popula a variavel.-->
If ( oM:GetModel('NUQDETAIL') <> NIL .AND. oM:GetModel('NUQDETAIL'):HasField('NUQ_CCOMAR') ).AND. !(c162TipoAs $ "005/010/011")
	cComarc   := oM:GetValue('NUQDETAIL','NUQ_CCOMAR')
EndIF

INCLUI := .T.
ALTERA := .F.

MsgRun(STR0047, STR0046,{|| nExec := FWExecView(STR0046,cRotina, nOper,,{|| lRet := .T., lRet},,,aShow) }) //"Carregando..." e "Incidentes do Processos"

//<- Se a execução do FWExecView for bem sucedida, chame a função para vincular o novo processo cadastrado ->
If nExec == 0
	cAsJROri := IIF( EMPTY(cAsJROri), cAssJur, cAsJROri) 	// Codigo anterior a FWExecView
	VincProc(cFilOri, cCajVinc, cFilOri, cAsJROri, cTelaOr, .F. )
EndIf

//<- Limpa a variavel Static que conterá o código de Cajuri "filho", ou seja do registro cadastrado pelo FWExecView ->
cCajVinc := ''
nExec	  := 99

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} J095Incid()
Rotina para preparação para Automação da inclusão de processos
A rotina inicializa os campos da inclusão de processos/inicidente em modo IsBlind()

@Return cRet    Retorna o conteúdo da variavel private da rotina JA095INC, fonte JURA095.prw

@author Luciano Pereira dos Santos
@since 25/10/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function J095Incid()
Local cRet      := ''
Local IsJura162 := IsInCallStack('JURA162')
Local IsJa95Inc := IsInCallStack('JA095INC')
Local IsInclui  := INCLUI
Local cCampo    := __ReadVar

Do Case
Case 'NSZ_TIPOAS' $ cCampo
	If (IsJura162 .Or. IsJa95Inc .Or. IsBlind()) .And. IsInclui
		cRet := cTipoAJ
	EndIf
EndCase

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA095VIN(cCajurPai,cTipoAs,cTela)
Função para vincular como incidente um processo já cadastrado
@Return lRet	.T./.F. As informações são válidas ou não
@sample
@author Clóvis Eduardo Teixeira
@since 20/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095VIN(cFilOri, cCajurPai, cTipoAs, cTela)
Local cTitulo					        := STR0041 //Incidentes do Processo
Local oGetNumPro, cGetNumPro := CriaVar('NSZ_NUMPRO', .F.)
Local oGetCodPro, cGetCodPro := CriaVar('NSZ_COD'		, .F.)
Local oGetCaso  , cGetCaso   := CriaVar('NSZ_NUMCAS', .F.)
Local oGetAJ    , cGetAJ   	 := CriaVar('NSZ_TIPOAS', .F.)
Local oGetDetail, cGetDetail := CriaVar('NSZ_DETALH', .F.)
Local oGetTombo , cGetTombo  := CriaVar('NSZ_TOMBO' , .F.)
Local oDescPro, oDescCli, oDescCaso, oDescDetail, oDescTombo, oDescLoja, oDescAJ
Local oPnlPesq, oPnlList, oPnlBtn
Local oDlg, oLbx
Local aVetor := {}
Local cTitle := IIF (cTela == '3', STR0145 , STR0048 )

Private oGetClien, cGetClien := CriaVar('NSZ_CCLIEN', .F.)
Private oGetLoja, cGetLoja   := CriaVar('NSZ_LCLIEN', .F.)

DEFINE MSDIALOG oDlg TITLE cTitle FROM 0, 0 TO 400, 600 OF oDlg PIXEL //"Pesquisa de Processos"
	oPnlPesq       := TPanel():New(0,0,'',oDlg,,,,,,0,50)
	oPnlList       := TPanel():New(0,0,'',oDlg,,,,,,0,00)
	oPnlBtn        := TPanel():New(0,0,'',oDlg,,,,,,0,20)
	oPnlPesq:Align := CONTROL_ALIGN_TOP
	oPnlList:Align := CONTROL_ALIGN_ALLCLIENT
	oPnlBtn:Align  := CONTROL_ALIGN_BOTTOM

	If cTela == '3'
		oDescPro     := TSay():New(003,170,{||J95TitCpo("NSZ_COD",cTipoAs)},oPnlPesq,,,,,,.T.,,,40,10)
		oGetCodPro   := TGet():New(010,170,{|u| if(Pcount()>0, cGetCodPro := u, cGetCodPro)},oPnlPesq,075,0,;
		                PesqPict('NSZ','NSZ_COD'),{|| },,,,,,.T.,,,,,,,,,'JURNSZ','cGetCodPro',,,,.T.)
	Else
		If cTipoAs != '008'
		oDescPro     := TSay():New(003,170,{||J95TitCpo('NSZ_NUMPRO',cTipoAs)},oPnlPesq,,,,,,.T.,,,40,10)
		oGetNumPro   := TGet():New(010,170,{|u| if(Pcount()>0, cGetNumPro := u, cGetNumPro)},oPnlPesq,075,0,;
		                PesqPict('NSZ','NSZ_NUMPRO'),{|| },,,,,,.T.,,,,,,,,,,'cGetNumPro')
		EndIf
	EndIf

	oDescCli       := TSay():New(003,010,{||J95TitCpo('NSZ_CCLIEN',cTipoAs)},oPnlPesq,,,,,,.T.,,,40,10)
	oGetClien      := TGet():New(010,010,{|u| if(Pcount()>0, cGetClien  := u, cGetClien )},oPnlPesq,050,0,;
	                  PesqPict('NSZ','NSZ_CCLIEN'),{|| },,,,,,.T.,,,,,,,,,'SA1','cGetClien',,,,.T.)

	oDescLoja      := TSay():New(003,065,{||J95TitCpo('NSZ_LCLIEN',cTipoAs)},oPnlPesq,,,,,,.T.,,,40,10)
	oGetLoja       := TGet():New(010,065,{|u| if(Pcount()>0, cGetLoja  := u, cGetLoja )},oPnlPesq,040,0,;
	                  PesqPict('NSZ','NSZ_LCLIEN'),{|| },,,,,,.T.,,,,,,,,,,'cGetLoja',,,,.T.)

	oDescCaso      := TSay():New(003,115,{||J95TitCpo('NSZ_NUMCAS',cTipoAs)},oPnlPesq,,,,,,.T.,,,40,10)
	oGetCaso       := TGet():New(010,115,{|u| if(Pcount()>0, cGetCaso   := u, cGetCaso  )},oPnlPesq,050,0,;
	                  PesqPict('NSZ','NSZ_NUMCAS'),{|| },,,,,,.T.,,,,,,,,,'NVEPES','cGetCaso',,,,.T.)

	If cTela == '3'
		oDescAJ      	 := TSay():New(023,010,{||J95TitCpo('NSZ_TIPOAS',cTipoAs)},oPnlPesq,,,,,,.T.,,,40,10)
		oGetAJ         := TGet():New(030,010,{|u| if(Pcount()>0, cGetAJ   := u, cGetAJ  )},oPnlPesq,025,0,;
		                  PesqPict('NSZ','NSZ_TIPOAS'),{|| },,,,,,.T.,,,,,,,,,'NYBALL','cGetAJ',,,,.T.)
	Else
		If cTipoAs != '008'
			oDescDetail  := TSay():New(023,010,{||J95TitCpo('NSZ_DETALH',cTipoAs)},oPnlPesq,,,,,,.T.,,,40,10)
			oGetDetail   := TMultiget():New(030,10,{|u| if(Pcount()>0, cGetDetail := u, cGetDetail) },oPnlPesq,135,12,,,,,,.T.)

			oDescTombo   := TSay():New(023,150,{||J95TitCpo('NSZ_TOMBO',cTipoAs)},oPnlPesq,,,,,,.T.,,,40,10)
			oGetTombo    := TGet():New(030,150,{|u| if(Pcount()>0, cGetTombo  := u, cGetTombo )},oPnlPesq,100,0,;
			                PesqPict('NSZ','NSZ_TOMBO'),{|| },,,,,,.T.,,,,,,,,,,'cGetTombo')
	  EndIf
  EndIf

	oLbx := MsNewGetDados():New(000,000,000,000,0,,,,,,,,,,oPnlList,ListaHead(cTipoAs),{})
	oLbx:oBrowse:blDblClick := {||VincProc(GetListaCod(oLbx,'NSZ_FILIAL'), GetListaCod(oLbx), cFilOri, cCajurPai,cTela), oDlg:End()}
	oLbx:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

	If cTela == '3'
		oLbx:oBrowse:lReadOnly := .T.
	EndIf
	oLbx:ACOLS := ListaCol(oLbx:aHEADER)
	oLbx:Refresh()

  @ oPnlPesq:nTop+ 010, oPnlPesq:nLeft+ 263 Button oBtnPesquisar Prompt STR0001; //Botão Pesquisar
	  Size 25,12 Of oPnlPesq Pixel Action IIF (cTela == '3', AtuLista(oLbx, cTipoAs, cCajurPai, cTela, '', ;
	                                               cGetClien, cGetLoja, cGetCaso, '', '', cGetCodPro, cGetAJ, cFilOri) , ;
	                                                         AtuLista(oLbx, cTipoAs, cCajurPai, cTela, cGetNumPro, ;
	                                               cGetClien, cGetLoja, cGetCaso, cGetDetail, cGetTombo, '', '',cFilOri) )

  @ oPnlPesq:nTop+ 030, oPnlPesq:nLeft+ 263 Button oBtnLimpar Prompt STR0072; //Botão Limpar
	  Size 25,12 Of oPnlPesq Pixel Action {||cGetNumPro := CriaVar('NSZ_NUMPRO', .F.), cGetClien  := CriaVar('NSZ_CCLIEN', .F.),;
	                                         cGetLoja   := CriaVar('NSZ_LCLIEN', .F.), cGetCaso   := CriaVar('NSZ_NUMCAS', .F.),;
	                                         cGetAJ     := CriaVar('NSZ_TIPOAS', .F.), cGetCodPro := CriaVar('NSZ_COD'   , .F.),;
	                                         cGetDetail := CriaVar('NSZ_DETALH', .F.), cGetTombo  := CriaVar('NSZ_TOMBO' , .F.) }

  @ oPnlBtn:nTop + 005, oPnlBtn:nLeft + 221 Button oBtnVincular Prompt STR0052; //Botão Vincular
	  Size 25,12 Of oPnlBtn  Pixel Action Eval({||VincProc(GetListaCod(oLbx,'NSZ_FILIAL'), GetListaCod(oLbx), cFilOri, cCajurPai,cTela), oDlg:End()})

  @ oPnlBtn:nTop + 005, oPnlBtn:nLeft + 273 Button oBtnSair Prompt STR0051; //Botão Sair
	  Size 25,12 Of oPnlBtn  Pixel Action oDlg:End()

	Activate MsDialog oDlg Center

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} ListaHead(cTipoAs)
Função utilizada para configurar o cabeçalho da lista
Uso Geral.

@param cTipoAs Código do tipo de assunto jurídico. Usado para diferenciar as
colunas do cabeçalho

@Return		aHead	Array com o cabeçalho
@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ListaHead(cTipoAs)
Local aHead  := {}
Local nUsado := 0
Local aCampos:= {'NSZ_FILIAL','NSZ_COD','NSZ_CCLIEN','NSZ_NUMCAS','NSZ_SITUAC'}

If (cTipoAs != "008")
	aAdd(aCampos,'NSZ_NUMPRO')
Endif

dbSelectArea('SX3')
SX3->( dbSetOrder(2) )

For nUsado := 1 to LEN(aCampos)

	SX3->( dbSeek(aCampos[nUsado]) )
	If X3_CAMPO == 'NSZ_FILIAL'
		aAdd( aHead, { ;
		J95TitCpo(SX3->X3_CAMPO,cTipoAJ), ;  // 01 - Titulo
		SX3->X3_CAMPO      , ;    // 02 - Campo
		SX3->X3_PICTURE    , ;    // 03 - Picture
		SX3->X3_TAMANHO    , ;    // 04 - Tamanho
		SX3->X3_DECIMAL    , ;    // 05 - Decimal
		SX3->X3_VALID      , ;    // 06 - Valid
		SX3->X3_USADO      , ;    // 07 - Usado
		SX3->X3_TIPO       , ;    // 08 - Tipo
		SX3->X3_F3         , ;    // 09 - F3
		SX3->X3_CONTEXT    , ;    // 10 - Contexto
		SX3->X3_CBOX       , ;    // 11 - ComboBox
		SX3->X3_RELACAO    , ;    // 12 - Relacao
		SX3->X3_WHEN       , ;    // 13 - Alterar
		SX3->X3_VISUAL     , ;    // 14 - Visual
		SX3->X3_VLDUSER      } )  // 15 - Valid Usuario

	ElseIf X3USO( SX3->X3_USADO ) .AND. cNivel >= SX3->X3_NIVEL
		aAdd( aHead, { ;
		J95TitCpo(SX3->X3_CAMPO,cTipoAJ), ;  // 01 - Titulo
		SX3->X3_CAMPO      , ;    // 02 - Campo
		SX3->X3_PICTURE    , ;    // 03 - Picture
		SX3->X3_TAMANHO    , ;    // 04 - Tamanho
		SX3->X3_DECIMAL    , ;    // 05 - Decimal
		SX3->X3_VALID      , ;    // 06 - Valid
		SX3->X3_USADO      , ;    // 07 - Usado
		SX3->X3_TIPO       , ;    // 08 - Tipo
		SX3->X3_F3         , ;    // 09 - F3
		SX3->X3_CONTEXT    , ;    // 10 - Contexto
		SX3->X3_CBOX       , ;    // 11 - ComboBox
		SX3->X3_RELACAO    , ;    // 12 - Relacao
		SX3->X3_WHEN       , ;    // 13 - Alterar
		SX3->X3_VISUAL     , ;    // 14 - Visual
		SX3->X3_VLDUSER      } )  // 15 - Valid Usuario
	EndIf

Next

Return aHead

//-------------------------------------------------------------------
/*/{Protheus.doc} ListaCol(aHead, cTipoAs, cCajur, cTela, cNumPro,
                           cClien, cLoja, cCaso, cDetail, cTombo, cFilOri)
Função utilizada para preencher a lista.
Uso Geral.
@author Clóvis Eduardo Teixeira
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ListaCol(aHead, cTipoAs, cCajur, cTela, cNumPro, ;
                         cClien, cLoja, cCaso, cDetail, cTombo, cCodPro, cAJ, cFilOri)
Local aCol      := {}
Local aArea     := GetArea()
Local nCols     := 0
Local cLista    := GetNextAlias()
Local nX        := 0
Local nQtd      := 0
Local cSQL	      := ''
Local aSQLRest  := {}
Local aFilUsr   := JURFILUSR( __CUSERID, 'NSZ' )

Default cTipoAs   := ''
Default cCajur    := ''
Default cTela     := ''
Default cNumPro   := ''
Default cClien    := ''
Default cLoja     := ''
Default cCaso     := ''
Default cDetail   := ''
Default cTombo    := ''
Default cCodPro   := ''
Default cAJ		    := ''
Default lNYJInDic := FWAliasInDic("NYJ")

If Empty(cNumPro) .And. Empty(cClien) .And. Empty(cCaso) .And. Empty(cDetail) .And. Empty(cTombo) .And. cTela <> '3'
	cSQL := "SELECT NSZ_FILIAL, NSZ_COD, NSZ_CCLIEN, NSZ_NUMCAS, NSZ_SITUAC, NSZ_TIPOAS "
	cSQL += "  FROM "+RetSqlName("NSZ")+" NSZ  WHERE 1=2"
ElseIf Empty(cCodPro) .And. Empty(cClien) .And. Empty(cLoja) .And. Empty(cCaso) .And. Empty(cAJ) .And. cTela == '3'
	cSQL := "SELECT NSZ_FILIAL, NSZ_COD, NSZ_CCLIEN, NSZ_LCLIEN, NSZ_NUMCAS, NSZ_SITUAC, NSZ_TIPOAS "
	cSQL += "  FROM "+RetSqlName("NSZ")+" NSZ  WHERE 1=2"
Else
	If cTela == '3'
		cSQL := "SELECT NSZ_FILIAL, NSZ_COD, NSZ_CCLIEN, NSZ_LCLIEN, NSZ_NUMCAS, NSZ_SITUAC, NSZ_TIPOAS "
		cSQL += "  FROM "+RetSqlName("NSZ")+" NSZ "

		If ( VerSenha(114) .or. VerSenha(115) )
			cSQL += " WHERE NSZ.NSZ_FILIAL IN " + FORMATIN(aFilUsr[1],aFilUsr[2])
		Else
			cSQL += " WHERE NSZ.NSZ_FILIAL = '"+xFilial("NSZ")+"'"
		Endif

		cSQL += "   AND NSZ.D_E_L_E_T_ = ' '"

		cSQL += "   AND NSZ.NSZ_CPRORI = ' '"
		cSQL += "   AND NSZ_FILIAL||NSZ.NSZ_COD <> '"+cFilOri+cCaJur+"'"
	Else
		If cTipoAs != '008' .Or. !lNYJInDic
			cSQL := "SELECT NSZ_FILIAL, NSZ_COD, NSZ_CCLIEN, NSZ_NUMCAS, NSZ_SITUAC, NUQ_NUMPRO, NSZ_TIPOAS "
			cSQL += "  FROM "+RetSqlName("NSZ")+" NSZ,"+RetSqlName("NUQ")+" NUQ "
			cSQL += " WHERE NSZ.NSZ_COD    = NUQ.NUQ_CAJURI "
			cSQL += "   AND NUQ.NUQ_FILIAL = '"+xFilial("NUQ")+"'"
			cSQL += "   AND NSZ.NSZ_FILIAL = '"+xFilial("NSZ")+"'"
			cSQL += "   AND NUQ.D_E_L_E_T_ = ' '"
			cSQL += "   AND NSZ.D_E_L_E_T_ = ' '"
			cSQL += "   AND NSZ.NSZ_CPRORI = ' '"
			cSQL += "   AND NSZ.NSZ_COD <> '"+cCaJur+"'"
		Else
			cSQL := "SELECT NSZ_FILIAL, NSZ_COD, NSZ_CCLIEN, NSZ_NUMCAS, NSZ_SITUAC, NSZ_TIPOAS "
			cSQL += "  FROM "+RetSqlName("NSZ")+" NSZ LEFT JOIN "+RetSqlName("NYJ")+" NYJ "
			cSQL += " ON( NSZ.NSZ_COD    = NYJ.NYJ_CAJURI "
			cSQL += "   AND NYJ.NYJ_FILIAL = '"+xFilial("NUQ")+"'"
			cSQL += "   AND NYJ.NYJ_UNIDAD = '1'"
			cSQL += "   AND NYJ.D_E_L_E_T_ = ' ')"
			cSQL += "   WHERE NSZ.NSZ_FILIAL = '"+xFilial("NSZ")+"'"
			cSQL += "   AND NSZ.D_E_L_E_T_ = ' '"
			cSQL += "   AND NSZ.NSZ_CPRORI = ' '"
			cSQL += "   AND NSZ.NSZ_COD <> '"+cCaJur+"'"
		EndIf

		If !Empty(cNumPro)
			cSQL += " AND NUQ.NUQ_NUMPRO LIKE "+"'%" +AllTrim(cNumPro)+ "%'"
		Endif
	EndIf

	if !Empty(cClien)
		cSQL += " AND NSZ.NSZ_CCLIEN LIKE "+"'%"+ ALLTRIM(cClien) +"%'"
	Endif

	if !Empty(cLoja)
		cSQL += " AND NSZ.NSZ_LCLIEN = '"+cLoja+"'"
	Endif

	if !Empty(cCaso)
		cSQL += " AND NSZ.NSZ_NUMCAS LIKE "+"'%"+ ALLTRIM(cCaso) +"%'"
	Endif

	if !Empty(cTombo)
		cSQL += " AND NSZ.NSZ_TOMBO LIKE "+"'%" +AllTrim(cTombo)+ "%'"
	Endif

	If !Empty(cCodPro)
		cSQL += " AND NSZ.NSZ_COD = '"+AllTrim(cCodPro)+"'"
	Endif

	If !Empty(cAJ)
		cSQL += " AND NSZ.NSZ_TIPOAS = '"+AllTrim(cAJ)+"'"
	Endif

	if cTela == '1'
		If cTipoAs != '008'
			cSQL += "   AND NUQ.NUQ_INSATU = '1' "
		Endif

		cSQL += "   AND NSZ.NSZ_COD NOT IN (SELECT NSZ_COD "
		cSQL += "                             FROM "+RetSqlName("NSZ")
		cSQL += "                            WHERE NSZ.NSZ_FILIAL = '"+xFilial("NSZ")+"'"
		cSQL += "                              AND NSZ.D_E_L_E_T_ = ' '"
		cSQL += "                              AND NSZ.NSZ_CPRORI <> ''"
		cSQL += "   AND NSZ_TIPOAS IN (" + JurTpAsPesq(__CUSERID) + ")"
	Elseif cTela == '2'
		cSQL += "   AND NUQ.NUQ_INSATU = '1' "
		cSQL += "   AND NSZ.NSZ_COD NOT IN (SELECT NVO_CAJUR1 "
		cSQL += "                             FROM "+RetSqlName("NVO")
		cSQL += "                            WHERE NVO_FILIAL = '"+xFilial("NVO")+"'"
		cSQL += "                              AND D_E_L_E_T_ = ' ' "
		cSQL +=                              " AND NVO_FILDES = '"+cFilOri+"'"
		cSQL += "                              AND NVO_CAJUR2 = '"+cCaJur+"')"
		cSQL += "   AND NUQ.NUQ_INSATU = '1'  "
		cSQL += "   AND NSZ_TIPOAS IN (" +JurTpAsPesq(__CUSERID) + ")"
  Elseif cTela == '3'
		cSQL +=   " AND NSZ.NSZ_COD NOT IN (SELECT NXX_CAJURO "
		cSQL +=                             " FROM "+RetSqlName("NXX")
		cSQL +=                            " WHERE NXX_FILIAL = '"+xFilial("NXX")+"'"
		cSQL +=                              " AND D_E_L_E_T_ = ' ' "
		cSQL +=                              " AND NXX_FILDES = '"+cFilOri+"'"
		cSQL +=                              " AND NXX_CAJURD = '"+cCaJur+"')"
  	cSQL +=   " AND NSZ_TIPOAS IN (" +JA095Relac(__CUSERID) + ")"
  Endif

Endif

If ExistBlock('J95FVINC')
	cSQL += ExecBlock('J95FVINC',.F.,.F.,{cTela})
EndIf

cSQL := ChangeQuery(cSQL)
dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cLista, .T., .F.)

dbSelectArea(cLista)
(cLista)->(dbGoTop())

NSZ->(DBSetOrder(1))

If Empty((cLista)->(NSZ_COD)) .And. (!Empty(cNumPro) .Or. !Empty(cClien) .Or.;
!Empty(cCaso) .Or. !Empty(cDetail) .Or. !Empty(cTombo))
 	Alert(STR0102) //"Não foi localizado nenhum processo com os critérios da sua pesquisa. Tente novamente!"
Else
	While (cLista)->(!Eof())
		aAdd(aCol,Array(LEN(aHead)+1))
		nCols++
		nQtd++

		For nX := 1 To LEN(aHead)
			NSZ->(dbSeek((cLista)->NSZ_FILIAL+(cLista)->NSZ_COD))
			If ( aHead[nX][10] != "V")
				aCol[nCols][nX] := (cLista)->(FieldGet(FieldPos(aHead[nX][2])))
			Else
				aCol[nCols][nX] := CriaVar(aHead[nX][2],.T.)
			Endif
		Next nX

		aCol[nCols][LEN(aHead)+1] := .F.
		dbSelectArea(cLista)
		(cLista)->(dbSkip())

	End
Endif

(cLista)->( dbCloseArea() )
RestArea( aArea )

Return aCol

//-------------------------------------------------------------------
/*/{Protheus.doc} JurTpAsJr
Função que verifica os tipo de assuntos jurídicos que o usuário esta
habilitado para filtrar os registros e o tipo que esta sendo utilizado no momento da pesquisa
 dos cadastros filhos, como Andamento,Follow-up, Garantias, Despesas.

@Param  	cUser       Código do usuário
@param  	lSepara 	Boleano para concatenar os tipos para consulta padrão (.T./.F.)

@Return 	cTipoAj		Código(s) do(s) tipo(s) de assunto jurídico

@author Juliana Iwayama Velho
@since 05/07/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurTpAsPesq(cUser,lSepara,dConf)
Local aArea     := GetArea()
Local cAliasQry := GetNextAlias()
Local aVetor    := {}
Local cTipoAj   := '000'
Local nI
Local cCodP			:= J162GetPesq()

Default lSepara := .T.
Default dConf   :=  ''

If Empty(dConf)

	BeginSql Alias cAliasQry
		SELECT DISTINCT NVJ.NVJ_CASJUR
		FROM %table:NVJ% NVJ, %table:NYB% NYB, %table:NVK% NVK
		WHERE NVJ.NVJ_FILIAL	= %xFilial:NVJ%
		AND NYB.NYB_FILIAL		= %xFilial:NYB%
		AND NVK.NVK_FILIAL		= %xFilial:NVK%
		AND NVJ.NVJ_CASJUR		= NYB.NYB_COD
		AND NVK.NVK_CPESQ			= NVJ.NVJ_CPESQ
		AND NVK.NVK_CPESQ			= %Exp:cCodP%
		AND NVK_CUSER					= %Exp:cUser%
		AND NVK.%notDel%
		AND NVJ.%notDel%
		AND NYB.%notDel%
	EndSql

Else
	BeginSql Alias cAliasQry
		SELECT DISTINCT NVJ.NVJ_CASJUR
		FROM %table:NVJ% NVJ, %table:NYB% NYB, %table:NVK% NVK
		WHERE NVJ.NVJ_FILIAL	= %xFilial:NVJ%
		AND NYB.NYB_FILIAL		= %xFilial:NYB%
		AND NVK.NVK_FILIAL		= %xFilial:NVK%
		AND NVJ.NVJ_CASJUR		= NYB.NYB_COD
		AND NVK.NVK_CPESQ			= NVJ.NVJ_CPESQ
		AND NVK.NVK_CPESQ			= %Exp:cCodP%
		AND NVK_CUSER					= %Exp:cUser%
		AND NVK.%notDel%
		AND NVJ.%notDel%
		AND NYB.%notDel%
//		AND NVJ.NVJ_PESQUI = %Exp:dconf%
	EndSql
EndIf

dbSelectArea(cAliasQry)
(cAliasQry)->(DbgoTop())

While !(cAliasQry)->( EOF())

	aAdd(aVetor, (cAliasQry)->NVJ_CASJUR )
	(cAliasQry)->(DbSkip())

End

If Len(aVetor) == 0
	Return cTipoAj
ElseIf Len(aVetor) == 1
	cTipoAj := "'"+aVetor[1]+"'"
Else
	If lSepara
		cTipoAj := "''"
		For nI := 1 to LEN(aVetor)
			cTipoAj += ", '"+aVetor[nI]+"'"
		Next
	Else
		cTipoAj := "'  "
		For nI := 1 to LEN(aVetor)
			cTipoAj += "/"+aVetor[nI]+""
		Next
		cTipoAj += "'"
	EndIf
Endif

(cAliasQry)->(dbCloseArea())

RestArea(aArea)

Return cTipoAj

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuLista(oLbx, cTipoAs, cCajurPai, cTela, cGetNumPro,
cGetClien, cGetLoja, cGetCaso, cGetDetail, cGetTombo
Função utilizada para preencher a lista.
Uso Geral.
@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtuLista(oLbx, cTipoAs, cCajur, cTela, cNumPro,;
                         cClien, cLoja, cCaso, cDetail, cTombo, cCodPro, cAJ, cFilOri)

	oLbx:ACOLS := ListaCol(oLbx:aHEADER, cTipoAs, cCajur, cTela, cNumPro,;
                         cClien, cLoja, cCaso, cDetail, cTombo, cCodPro, cAJ, cFilOri)
	If cTela == '3'
		If Empty(oLbx:ACOLS)
			oLbx:oBrowse:lReadOnly := .T.
		Else
			oLbx:oBrowse:lReadOnly := .F.
		EndIf
	EndIf
	oLbx:Refresh()
	oLbx:goTop()

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} VincProc(cCajur,cCajurPai,cTela)
Função utilizada para vincular um incidente ao processo origem
Uso Geral.
@param cCajur - Código do incidente
@param cCajurPi - Código do processo origem
@author Clóvis Eduardo Teixeira
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function VincProc(cFilDes, cCajur, cFilOri, cCajurPai, cTela, lMensagem)
Local cMsg  := ''//IIF (cTela == '1', STR0055 , STR0069 )
Local lRet	 := .T.

Default lMensagem := .T.

If cTela == '1'
	cMsg := STR0055
ElseIf cTela == '2'
	cMsg := STR0069
Else
	cMsg := STR0140
EndIf

if !Empty(cCajur)

  If lMensagem
		lRet := ApMsgYesNo(cMsg)
	Else	// Se o parametro lMensagem for falso, o sistema não ira realizar o ApMsgYesNo
		lRet := .T.
	EndIF

  If lRet
  	//Incidentes do Processo
  	If cTela == '1' .And. NSZ->(dbSeek(cFilDes + cCajur))
      If  lIncdtTOK(cFilOri, cCajurPai, cCajur)
		    RecLock('NSZ', .F.)
		    NSZ->NSZ_FPRORI := cFilOri
		    NSZ->NSZ_CPRORI := cCajurPai

		    NSZ->( dbCommit() )
		    NSZ->( MsUnlock() )
		 	ApMsgInfo(STR0059)
      Endif

  	//Vinculo entre Processos
		ElseIf cTela == '2'
		  RecLock('NVO', .T.)
		  NVO->NVO_FILIAL	 := xFilial('NVO')
		  NVO->NVO_FILORI := cFilOri
		  NVO->NVO_CAJUR1 := cCajurPai
		  NVO->NVO_FILDES := cFIlDes
		  NVO->NVO_CAJUR2 := cCajur

		  NVO->( dbCommit() )
		  NVO->( MsUnlock() )

		  RecLock('NVO', .T.)
		  NVO->NVO_FILIAL	 := xFilial('NVO')
		  NVO->NVO_FILDES := cFilOri
		  NVO->NVO_CAJUR2 := cCajurPai
		  NVO->NVO_FILORI := cFilDes
		  NVO->NVO_CAJUR1 := cCajur

		  NVO->( dbCommit() )
		  NVO->( MsUnlock() )

	 	  ApMsgInfo(STR0059) // "Processo vinculado com sucesso!"
 	  ElseIf cTela == '3'
		  RecLock('NXX', .T.)
		  NXX->NXX_FILORI := cFilOri
		  NXX->NXX_CAJURO := cCajurPai
		  NXX->NXX_FILDES := cFilDes
		  NXX->NXX_CAJURD := cCajur
		  NXX->( dbCommit() )
		  NXX->( MsUnlock() )

		  RecLock('NXX', .T.)
		  NXX->NXX_FILDES := cFilOri
		  NXX->NXX_CAJURD := cCajurPai
		  NXX->NXX_FILORI := cFilDes
		  NXX->NXX_CAJURO := cCajur
		  NXX->( dbCommit() )
		  NXX->( MsUnlock() )

	 	  ApMsgInfo(STR0141)//'Processo Relacionado com Sucesso'
    Endif
  Else
	JurMsgErro(STR0050)
  Endif
End

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} GetListaCod(oLstPesq)
Função utilizada para pegar o código(NSZ_COD) do registro.
Uso Geral.
@author Clóvis Eduardo Teixeira
@param oLstPesq - Objeto ListBox
@since 27/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetListaCod(oLstPesq, cCampo)
Local nPos := 1
Local nX

Default cCampo := 'NSZ_COD'

For nX := 1 To LEN(oLstPesq:aHeader)
  if AllTrim(oLstPesq:aHeader[nX][2]) == cCampo
    nPos := nX
    Exit
  Endif
Next

Return IIF( LEN(oLstPesq:aCols)>0, oLstPesq:aCols[oLstPesq:NAT][nPos], )
//-----------------------------------------------------------------------
/*/{Protheus.doc} lIncdtTOK(cProcOrigem, cIncidente)
Função utilizada para não permitir que processo seja origem e incidentes
dentro da mesma familia de incidentes.
Uso Geral.
@author Clóvis Eduardo Teixeira
@since 27/10/09
@version 1.0
/*/
//-----------------------------------------------------------------------
Static Function lIncdtTOK(cFilOrigem, cProcOrigem, cIncidente)
Local aArea     := GetArea()
Local lRet      := .T.
Local cAliasQry := GetNextAlias()

 BeginSql Alias cAliasQry

   SELECT NSZ_FILIAL, NSZ.NSZ_COD, NSZ_FPRORI, NSZ.NSZ_CPRORI
     FROM %table:NSZ% NSZ
    WHERE NSZ.NSZ_COD    = %Exp:cProcOrigem%
      AND NSZ.NSZ_FILIAL = %Exp:cFilOrigem%
      AND NSZ.%notDEL%

 EndSql
 dbSelectArea(cAliasQry)

 if !Empty((cAliasQry)->NSZ_CPRORI)
   lRet:= lIncdtTOK((cAliasQry)->NSZ_FPRORI, (cAliasQry)->NSZ_CPRORI, cIncidente)

 Elseif cIncidente == (cAliasQry)->NSZ_COD
   JurMsgErro(STR0058)
   lRet := .F.
 Endif

 (cAliasQry)->( dbCloseArea() )

RestArea( aArea )

Return lRet

//----------------------------------------------------------------------
/*/{Protheus.doc} JA095Ini(cCajur)
Função inicial para encerramento de desdobramentos automático
Uso Geral.
@param cCajur - Código do Assunto Jurídico
@author Clóvis Eduardo Teixeira
@since 05/11/09
@version 1.0
/*/
//----------------------------------------------------------------------
Function JA095Ini(cCajur)
Local lRet := .T.

cCajurPai := JurCodPai(cCajur)
lRet := JA095EncInc(cCajurPai)
lRet := JA095UpdInc(cCajurPai)

Return lRet

//----------------------------------------------------------------------
/*/{Protheus.doc} JA095EncInc(cCajur)
Função que verifica se o assunto jurídico possui incidentes vinculados,
caso tenha ele efetua o encerramento automatico dos incidentes.
Uso Geral.
@param cCajur - Código do Assunto Jurídico
@author Clóvis Eduardo Teixeira
@since 27/10/09
@version 1.0
/*/
//----------------------------------------------------------------------
Static Function JA095EncInc(cCajur)
Local aArea     := GetArea()
Local cAliasQry := GetNextAlias()
Local lRet      := .T.

  BeginSql Alias cAliasQry
  	SELECT NSZ.NSZ_COD
  	  FROM %Table:NSZ% NSZ
     WHERE NSZ.NSZ_CPRORI = %Exp:cCajur%
	     AND NSZ.NSZ_FILIAL = %xFilial:NSZ%
   		 AND NSZ.%notDEL%
	EndSql
	dbSelectArea(cAliasQry)

  While !(cAliasQry)->( EOF())
    lRet := JA095UpdInc((cAliasQry)->NSZ_COD)
    lRet := JA095EncInc((cAliasQry)->NSZ_COD)
		(cAliasQry)->( dbSkip())
	End

	(cAliasQry)->(dbCloseArea())

	RestArea( aArea )

Return lRet

//----------------------------------------------------------------------
/*/{Protheus.doc} JA095UpdInc(cCajur)
Função que encerra o processo e preenche as informações de encerramento
de acordo com os dados preenchidos no oModel
Uso Geral.
@author Clóvis Eduardo Teixeira
@since 27/10/09
@version 1.0
/*/
//----------------------------------------------------------------------
Static Function JA095UpdInc(cCajur)
Local oModel    := FWModelActive()
Local dDtEnc    := oModel:GetValue('NSZMASTER','NSZ_DTENCE')
Local cMoeda    := oModel:GetValue('NSZMASTER','NSZ_CMOFIN')
Local cVlFinal  := oModel:GetValue('NSZMASTER','NSZ_VLFINA')
Local cMotivo   := oModel:GetValue('NSZMASTER','NSZ_CMOENC')
Local cDetalhe  := oModel:GetValue('NSZMASTER','NSZ_DETENC')
Local cUserEnc  := oModel:GetValue('NSZMASTER','NSZ_USUENC')
Local aArea     := GetArea()
Local aAreaNSZ  := NSZ->(GetArea() )
Local aAreaNT9  := NT9->(GetArea() )
Local aAreaNUQ  := NUQ->(GetArea() )
Local lRet      := .T.

	If NSZ->(dbSeek(xFilial('NSZ') + cCajur))
	  RecLock('NSZ', .F.)
		  NSZ->NSZ_DTENCE := dDtEnc
		  NSZ->NSZ_CMOFIN := cMoeda
		  NSZ->NSZ_VLFINA := cVlFinal
		  NSZ->NSZ_CMOENC := cMotivo
		  NSZ->NSZ_DETENC := cDetalhe
		  NSZ->NSZ_USUENC := cUserEnc
		  NSZ->NSZ_SITUAC := '2'
	  MsUnlock()

	  If __lSX8
	  	ConFirmSX8()
	  EndIf
	Else
	  JurMsgErro(STR0054)
	  lRet := .F.
	Endif

  RestArea( aAreaNT9 )
  RestArea( aAreaNUQ )
	RestArea( aAreaNSZ )
	RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuAnexos
Monta o menu de opções de anexos
Uso no cadastro de Assunto Jurídico.

@author Juliana Iwayama Velho
@since 11/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function MenuAnexos(lNUQ,oModel)
Local oMenuAnexo
Local oMenuItem	 := {}
MENU oMenuAnexo POPUP

aAdd( oMenuItem, MenuAddItem( STR0007,,, .T.,,,, oMenuAnexo, { || JURANEXDOC("NSZ","NSZMASTER","NSZ_COD","NSZ_COD") },,,,, { || .T. } ) )
If lNUQ
	aAdd( oMenuItem, MenuAddItem( STR0014,,, .T.,,,, oMenuAnexo, { || J095RetRecno("NUQ_COD", "NSZ_COD"), JURANEXDOC("NSZ","NSZMASTER","NSZ_COD","NSZ_COD","NUQ","NUQDETAIL","NUQ_COD") },,,,, { || .T. } ) )
EndIf
ENDMENU
ACTIVATE POPUP oMenuAnexo AT CoordXAnex(), CoordY()

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} CoordXAnex
Monta as coordenadas do menu de anexos
Uso no cadastro de Assunto Jurídico.

@author Juliana Iwayama Velho
@since 11/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function CoordXAnex()
Local nRet := 850
If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()
	nRet := 1005
EndIf
Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JU095CAS
Filtra a consulta padrão de caso conforme o cliente
Uso na pesquisa de processo da tela de vinculo.
@Return lRet	.T./.F. As informações são válidas ou não
@author Clóvis Eduardo Teixeira
@since 13/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JU095CAS()
Local cRet := "@#@#"

	If !(Empty(cGetClien) .And. Empty(cGetLoja))
		cRet := "@#NVE->NVE_CCLIEN == '"+cGetClien+"' .AND. NVE->NVE_LCLIEN == '"+cGetLoja+"'@#"
	EndIF

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095ENVOL
Validação dos campos de Envolvido
Uso na pesquisa de processo para vinculo.
@Return lRet	.T./.F. As informações são válidas ou não
@author Clóvis Eduardo Teixeira
@since 13/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095ENVOL()
Local oModel      := FWModelActive()
Local oModelNT9  := oModel:GetModel('NT9DETAIL')
Local aArea       := GetArea()
Local nEnvolvido := 0
Local nEmpPolAti := 0
Local nEmpPolPas := 0
Local lRet        := .T.
Local nLine       := oModelNT9:nLine
Local nI
Local lIsFornec  := ( JURCPO("NT9_TFORNE", xFilial("NT9"), NSZ->NSZ_COD) ) .and. ;
 			          ( JURCPO("NT9_CFORNE", xFilial("NT9"), NSZ->NSZ_COD) ) .and. ;
 			          ( JURCPO("NT9_LFORNE", xFilial("NT9"), NSZ->NSZ_COD) )

oModelNT9:GoLine( nI )

For nI := 1 To oModelNT9:GetQtdLine()

	If !oModelNT9:IsDeleted(nI)

		If !oModelNT9:IsDeleted(nI) .and. !Empty(oModelNT9:GetValue('NT9_TIPOEN', nI))
			nEnvolvido++
		EndIf

		If SuperGetMV('MV_JENVTAB',, '2') == '1' //Indica se o cadastro de envolvidos sera tabelado, obrigando ou nao preenchimento de Cliente/Fornecedor e Loja (1=Sim; 2=Nao)
			If lIsFornec
				if Empty(oModelNT9:GetValue('NT9_CEMPCL', nI)) .and. Empty(oModelNT9:GetValue('NT9_CEMPCL', nI)) .and. ;
					Empty(oModelNT9:GetValue("NT9_CFORNE", nI)) .and. Empty(oModelNT9:GetValue("NT9_LFORNE", nI))
					    if 	(!oModelNT9:GetValue("NT9_ENTIDA", nI) $ 'SA2/SA1' .and. SuperGetMV('MV_JENVENT',, '2') == '1' )
					        lRet := .T.
					    Else
					    	JurMsgErro(STR0177)//"Favor preencher os campos de Código e Loja do Envolvido (Cliente ou Fornecedor)"
					    	lRet := .F.
					    	Exit
					    Endif
				Endif

				if !Empty(oModelNT9:GetValue('NT9_CEMPCL', nI)) .and. !Empty(oModelNT9:GetValue('NT9_CEMPCL', nI)) .and. ;
						!Empty(oModelNT9:GetValue("NT9_CFORNE", nI)) .and. !Empty(oModelNT9:GetValue("NT9_LFORNE", nI))
					JurMsgErro(STR0178)//"Um envolvido não pode ser cliente e fornecedor simultaneamente."
					lRet := .F.
					Exit
				Endif
			Else
				if Empty(oModelNT9:GetValue('NT9_CEMPCL', nI)) .Or. Empty(oModelNT9:GetValue('NT9_CEMPCL', nI))
					JurMsgErro(STR0110) //"Favor preencher os campos de Cliente e Loja do Envolvido"
					lRet := .F.
					Exit
				Endif
			Endif

			If lIsFornec
			  		//Verifica o Polo Ativo e Passivo
				If !Empty( oModelNT9:GetValue("NT9_TIPOEN", nI) ) .and. !Empty( oModelNT9:GetValue("NT9_CFORNE", nI) )
					If oModelNT9:GetValue("NT9_TIPOEN", nI) == "1"
						nEmpPolAti++
					Elseif oModelNT9:GetValue("NT9_TIPOEN", nI) == "2"
						nEmpPolPas++
					Endif
				Endif
			Endif
		Else
			If oModelNT9:GetValue("NT9_TIPOCL",nI) == "1" .and. oModelNT9:GetValue("NT9_TFORNE", nI) == "1"
				JurMsgErro(STR0178)//"Um envolvido não pode ser cliente e fornecedor simultaneamente."
				lRet := .F.
				Exit
			Endif

			 	//Valida Cliente
			If oModelNT9:GetValue("NT9_TIPOCL", nI) == "1"
				if Empty(oModelNT9:GetValue('NT9_CEMPCL', nI)) .Or. Empty(oModelNT9:GetValue('NT9_CEMPCL', nI))
					JurMsgErro(STR0110) //"Favor preencher os campos de Cliente e Loja do Envolvido"
					lRet := .F.
					Exit
				Endif
			Endif

			  	//Valida o Fornecedor
			If lIsFornec .and. oModelNT9:GetValue("NT9_TFORNE", nI) == "1"
				If Empty( oModelNT9:GetValue("NT9_CFORNE", nI) ) .or. Empty( oModelNT9:GetValue("NT9_LFORNE", nI) )
					JurMsgErro(STR0179)//"Favor preencher os campos de Fornecedor e Loja do Envolvido"
					lRet := .F.
					Exit
				Endif
			Endif
		Endif

		If oModelNT9:GetValue('NT9_DTENTR', nI) < oModel:GetValue('NSZMASTER','NSZ_DTCONS')
			JurMsgErro(STR0112) //"O campo de data de entrada do cadastro de envolvido nao pode ser inferior a data de Constituicao"
			lRet := .F.
			Exit
		Endif

		If oModelNT9:GetValue('NT9_DTENTR', nI) > Date()
			JurMsgErro(STR0162) //"Data de entrada do cadastro de envolvido não pode ser maior que a data atual. Verifique"
			lRet := .F.
			Exit
		Endif

		If oModelNT9:GetValue('NT9_DTSAID', nI) < oModelNT9:GetValue('NT9_DTENTR', nI) .And. !Empty(oModelNT9:GetValue('NT9_DTSAID', nI))
			JurMsgErro(STR0113) //"O campo de data de saida do cadastro de envolvido nao pode ser inferior a data de entrada"
			lRet := .F.
			Exit
		Endif

		If !Empty(oModelNT9:GetValue('NT9_DTSAID', nI)) .And. Empty(oModelNT9:GetValue('NT9_DTENTR', nI))
			JurMsgErro(STR0161) //"O campo de data de entrada do cadastro de envolvido não está preenchido, portanto não é possível ter uma data de saída do cadastro de envolvido"
			lRet := .F.
			Exit
		Endif
	Endif
Next

If lRet .And. nEnvolvido == 0
	JurMsgErro(STR0073)
	lRet:= .F.
EndIf


If lRet .and. nEmpPolAti > 1 .and. nEmpPolPas > 1
	JurMsgErro(STR0180)//"Já existe envolvido cadastrado como Fornecedor"
	lRet:= .F.
Endif

RestArea( aArea )
oModelNT9:GoLine( nLine )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095TIPOP
Preenchimento automatico do tipo de processo (principal ou incidente)
Uso no cadastro de Processos.

@return 	cRet   Descrição do tipo do processo

@author Juliana Iwayama Velho
@since 17/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095TIPOP()
Local cRet := ''
If !Empty( FwFldGet('NSZ_CPRORI') )
	cRet := STR0075
Else
	cRet := STR0074
EndIf
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095IncOk
Preenchimento automatico do tipo de processo (principal ou incidente)
Uso no cadastro de Processos.
@return 	cRet   Descrição do tipo do processo
@author Juliana Iwayama Velho
@since 17/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095IncOk(cCajur)
Local aArea     := GetArea()
Local cAliasQry := GetNextAlias()
Local lRet      := .T.

  BeginSql Alias cAliasQry
  	SELECT NSZ.NSZ_COD
  	  FROM %Table:NSZ% NSZ
     WHERE NSZ.NSZ_CPRORI = %Exp:cCajur%
	     AND NSZ.NSZ_FILIAL = %xFilial:NSZ%
   		 AND NSZ.%notDEL%
	EndSql
	dbSelectArea(cAliasQry)

	If !(cAliasQry)->(EOF())
   	JurMsgErro(STR0076)
	  lRet := .F.
	Endif

(cAliasQry)->(dbCloseArea())

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095VincOk
Preenchimento automatico do tipo de processo (principal ou incidente)
Uso no cadastro de Processos.
@return 	cRet   Descrição do tipo do processo
@author Juliana Iwayama Velho
@since 17/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA095VincOk(cCajur)
Local aArea     := GetArea()
Local cAliasQry := GetNextAlias()
Local lRet      := .T.

	BeginSql Alias cAliasQry
		SELECT NVO.NVO_CAJUR1, NVO.NVO_CAJUR2
		FROM %Table:NVO% NVO
		WHERE (NVO.NVO_CAJUR1 = %Exp:cCajur% OR NVO_CAJUR2 = %Exp:cCajur%)
		AND NVO.NVO_FILIAL  = %xFilial:NSZ%
		AND NVO.%notDEL%
	EndSql
	dbSelectArea(cAliasQry)

	If !(cAliasQry)->(EOF())
		JurMsgErro(STR0076)
		lRet := .F.
	Endif

	(cAliasQry)->(dbCloseArea())

	RestArea( aArea )

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA095NVE
Filtra a consulta padrão de caso pelo cliente, loja e situação em andamento
Uso Geral.
Return lRet	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 30/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095NVE()
Local lRet := .T.
Local oModel

	If IsPesquisa()

	  If !(Empty(M->NSZ_CCLIEN) .And. Empty(M->NSZ_LCLIEN))
			lRet := (NVE->NVE_CCLIEN == M->NSZ_CCLIEN) .AND. (NVE->NVE_LCLIEN == M->NSZ_LCLIEN)
		EndIF

	Else
    	oModel  := FWModelActive()
		lRet := (NVE->NVE_CCLIEN == FwFldGet('NSZ_CCLIEN')) .AND. (NVE->NVE_LCLIEN == FwFldGet('NSZ_LCLIEN')) .AND.;
				(NVE->NVE_SITUAC == '1')
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095NumCas
Validação do campo de numero do caso de acordo com o parametro MV_JCASO1
Uso no cadastro de Processos.
@return lRet
@author Clóvis Eduardo Teixeira
@since 03/12/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095NumCas()
Local lRet     := .T.
Local oModel   := FWModelActive()
Local cCliente := oModel:GetValue('NSZMASTER','NSZ_CCLIEN')
Local cLoja    := oModel:GetValue('NSZMASTER','NSZ_LCLIEN')
Local cNumCaso := oModel:GetValue('NSZMASTER','NSZ_NUMCAS')
//--------------------------------------------------------------------
if SuperGetMV('MV_JCASO1',, '1') == '2'
  lRet := ExistCPo('NVE', cNumCaso, 3) .Or. Vazio()
Else
  lRet := ExistCpo('NVE',cCliente +cLoja +cNumCaso,1) .OR. Vazio()
Endif

if !lRet
  JurMsgErro(STR0078) /// "Não existe registro relacionado a este código"
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095NCaso()
Função responsável pela geração automática de Caso
Uso no cadastro de Processos.
@return lRet
@author Clóvis Eduardo Teixeira
@since 07/01/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095NCaso(lMensgem)
Local oModel, oModelNSZ, oAux, oStruct
Local aAux 			:= {}
Local aCampos		:= {}
Local nI			:= 0
Local nPos			:= 0
Local lRet			:= .T.
Local cNumcas		:= ''
Local cCliente	    := ''
Local cLoja		    := ''
Local cContra		:= ''
Local cPart		    := ''
Local cSigla		:= ''
Local cCajuri		:= ''
Local cCdEscCli	    := ''
Local cErro		    := ''
Local cErrOr		:= ''
Local cIdioma		:= ''
Local lErroIdi      := .F.

Default lMensgem := .F.

	oModelNSZ := FWModelActive()

	//<- Se for alteração deverar pegar o valor em tela e não do model carregado ->
	IF oModelNSZ:GetOperation() == 4 .And. ( oModelNSZ:IsFieldUpdated("NSZMASTER","NSZ_CCLIEN") .Or. oModelNSZ:IsFieldUpdated("NSZMASTER","NSZ_LCLIEN") )
		cCliente  := M->NSZ_CCLIEN
		cLoja     := M->NSZ_LCLIEN
	Else
		cCliente  := oModelNSZ:GetValue("NSZMASTER","NSZ_CCLIEN")
		cLoja     := oModelNSZ:GetValue("NSZMASTER","NSZ_LCLIEN")
	EndIF

	cCajuri   := oModelNSZ:GetValue("NSZMASTER","NSZ_COD")

	cPart     := oModelNSZ:GetValue("NSZMASTER","NSZ_CPART1")
	cSigla    := ALLTRIM( JurGetDados("RD0",1,xFilial("RD0")+cPart,"RD0_SIGLA") )
	cCdEscCli := ALLTRIM( JurGetDados("NUH",1,xFilial("NUH")+cCliente+cLoja,"NUH_CESCR") )
	cIdioma   := ALLTRIM( JurGetDados("NUH",1,xFilial("NUH")+cCliente+cLoja,"NUH_CIDIO") )

	If lRet .And. Alltrim(cIdioma) == ""
		lRet     := .F.
		cErrOr   := "JURA070"
		cErro    := STR0224//Necessário preencher o campo 'Cód idio rel' no cadastro do Cliente para geração de casos automáticos!
        lErroIdi := .T.
	EndIf


	If !Empty(Alltrim(cCliente)) .And. !Empty(Alltrim(cLoja))
		oModel := FWLoadModel("JURA070")
		oModel:SetOperation(3)
		oModel:Activate()

		oAux    := oModel:GetModel("NVEMASTER")
		oStruct := oAux:GetStruct()

		aAux    := oStruct:GetFields()
		cNumCas := JA070Numer(cCliente, cLoja)

		aAdd( aCampos, { "NVE_CCLIEN", subStr(cCliente,1,AvSX3("NVE_CCLIEN",3)) } )
		aAdd( aCampos, { "NVE_LCLIEN", subStr(cLoja ,1, AvSX3("NVE_LClien" ,3)) } )
		aAdd( aCampos, { "NVE_NUMCAS", cNumCas  } )
		aAdd( aCampos, { "NVE_TITULO", Alltrim(JA095TCaso(oModelNSZ)) })
		aAdd( aCampos, { "NVE_CIDIO" , subStr(cIdioma ,1, AvSX3("NVE_CIDIO",3)) } )
		aAdd( aCampos, { "NVE_ENCHON", '2'      } )
		aAdd( aCampos, { "NVE_ENCDES", '2'      } )
		aAdd( aCampos, { "NVE_ENCTAB", '2'      } )
		aAdd( aCampos, { "NVE_EXITO" , '2'      } )
		aAdd( aCampos, { "NVE_VIRTUA", '2'      } )
		aAdd( aCampos, { "NVE_LANTS",  '1'      } )
		aAdd( aCampos, { "NVE_LANDSP", '1'      } )
		aAdd( aCampos, { "NVE_LANTAB", '1'      } )
		aAdd( aCampos, { "NVE_SIGLA1", subStr(cSigla,1,AvSX3("RD0_SIGLA",3))   } )
		aAdd( aCampos, { "NVE_SIGLA2", subStr(cSigla,1,AvSX3("RD0_SIGLA",3))   } )
		aAdd( aCampos, { "NVE_COBRAV", '1'      } )
		aAdd( aCampos, { "NVE_DSPDIS", '2'      } )
		aAdd( aCampos, { "NVE_CESCRI", subStr(cCdEscCli,1,AvSX3("NVE_CESCRI",3)) } )

		For nI := 1 To Len( aCampos )
			If ( nPos := aScan( aAux, {|x| AllTrim(x[3]) == AllTrim(aCampos[nI][1] ) } ) ) > 0
				If !(lAux := oModel:SetValue("NVEMASTER", aCampos[nI][1], aCampos[nI][2] ) )
					lRet := .F.
					Exit
				EndIf
			EndIf
		Next nI

		If lRet
			If ( lRet := oModel:VldData())
				oModel:CommitData()
				Begin TransAction
					oModelNSZ:LoadValue("NSZMASTER","NSZ_NUMCAS",cNumCas)
				End TransAction
			Else
				cErrOr := oModel:GetErrorMessage()[4]
				cErro  := oModel:GetErrorMessage()[6]
			EndIf
		Else
		    if lErroIdi
		    	cErrOr := "JURA070"
		    	cErro  := STR0224//Necessário preencher o campo 'Cód idio rel' no cadastro do Cliente para geração de casos automáticos!
		    Endif
		EndIf

		If !lRet .And. Empty(cErro) .And. !Empty( oModel:GetErrorMessage()[6] )
			//cErro := "JURA070 - Inclusão de Caso Automático" +CRLF + "Erro em " + Alltrim( RetTitle( oModel:GetErrorMessage()[4] )) + " " + oModel:GetErrorMessage()[6]
			cErro := STR0248  +CRLF + STR0249 + Alltrim( RetTitle( oModel:GetErrorMessage()[4] )) + " " + oModel:GetErrorMessage()[6]
		EndIF

		oModel:DeActivate()
		oModel:Destroy()
		oModelNSZ:Activate()
	Else
		lRet := .F.
		JurMsgErro(STR0084)//Preencha os campos de Cliente/Loja
	Endif

Return {lRet,cErrOr,cErro, cNumCas}

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095TCaso()
Função responsável pela composição do titulo do Caso
Uso no cadastro de Processos.
@return cTitulo Titulo do Caso
@author Clóvis Eduardo Teixeira
@since 24/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095TCaso(oModel)
Local aArea     := GetArea()
Local cTitulo   := ''
Local cAliasMaster := ''
Local cAliasQry := GetNextAlias()
Local cTipoAj   := oModel:GetValue("NSZMASTER","NSZ_TIPOAS")
Local cAreaJur  := oModel:GetValue("NSZMASTER","NSZ_CAREAJ")

BeginSql Alias cAliasQry

  SELECT NRQ_CAMPO, NRQ_ABREV, NRQ_QTDCAR, NRQ_SEPARA
    FROM %table:NRQ% NRQ
   WHERE NRQ_CTIPAS = %Exp:cTipoAj%
     AND NRQ_CAREA  = %Exp:cAreaJur%
     AND NRQ_FILIAL = %xFilial:NRQ%
     AND NRQ.%NotDel%
   ORDER BY NRQ_POSICA

EndSql

dbSelectArea(cAliasQry)
(cAliasQry)->(dbGoTop())

If (cAliasQry)->(EOF())

  /*Valida se alguma das abas não esta disponível para o usuário, para usar outro
	padrão de título de caso. Geralmente ocorre com o tipo de assunto Consultivo*/
	If (JA095Aut(oModel)=='' .And. JA095Reu(oModel)=='' .And. Ja095NPro(oModel)=='')
		cTitulo := rTrim(SubStr(JurGetDados('NYB', 1 , xFilial('NYB') + c162TipoAs, 'NYB_DESC'),1,20))+'/'+rTrim(SubStr((oModel:GetValue('NSZMASTER','NSZ_DAREAJ')),1,40))+'/'+rTrim(oModel:GetValue('NSZMASTER','NSZ_COD'))
	Else
  	cTitulo := rTrim(SubStr(JA095Aut(oModel),1,20))+'/'+ rTrim(SubStr(JA095Reu(oModel),1,20))+'/'+rTrim(SubStr(Ja095NPro(oModel),1,20))
  EndIf

Else
  While !(cAliasQry)->( EOF())
		Do case
			Case SubStr((cAliasQry)->NRQ_CAMPO,1,3) == 'NSZ'
			  cAliasMaster := "NSZMASTER"
			Case SubStr((cAliasQry)->NRQ_CAMPO,1,3) == 'NT9'
			  cAliasMaster := "NT9DETAIL"
			Case SubStr((cAliasQry)->NRQ_CAMPO,1,3) == 'NUQ'
				cAliasMaster := "NUQDETAIL"
		End Case

    If (cAliasQry)->NRQ_QTDCAR == 'S'
      cTitulo += rTrim(SubStr(oModel:GetValue(cAliasMaster,(cAliasQry)->NRQ_CAMPO),1,(cAliasQry)->NRQ_QTDCAR))
    Else
      cTitulo += rTrim(oModel:GetValue(cAliasMaster,(cAliasQry)->NRQ_CAMPO))
    Endif

    If !Empty((cAliasQry)->NRQ_SEPARA)
      cTitulo += (cAliasQry)->NRQ_SEPARA
    Endif
    (cAliasQry)->(dbSkip())
  End
Endif

(cAliasQry)->( dbCloseArea() )

RestArea (aArea)

Return cTitulo

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095Aut(cCajur)
Informa o nome do autor principal do processo
Uso no cadastro de Processos.
@param  oModel Modelo de dados do cadastro de processo
@return cAutor
@author Clóvis Eduardo Teixeira
@since 24/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA095Aut(oModel)
Local cAutor := ''
Local nI

	oModelGrid := oModel:GetModel("NT9DETAIL")

	//valida se o modelo existe
	If oModelGrid <> Nil
		For nI := 1 To Len( oModelGrid:aCols )

			If !oModelGrid:IsDeleted( nI ) .And. oModelGrid:GetValue('NT9_TIPOEN', nI) == '1' .And. oModelGrid:GetValue('NT9_PRINCI', nI) == '1'
				cAutor := (oModelGrid:GetValue('NT9_NOME', nI))
				Exit
			EndIf

		Next
	Endif

Return cAutor

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095GetCaso()
Informa o nome do réu principal do processo
Uso no cadastro de Processos.
@param  oModel Modelo de dados do cadastro de processo
@return cReu
@author Clóvis Eduardo Teixeira
@since 24/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA095Reu(oModel)
Local cReu := ''
Local nI

	oModelGrid := oModel:GetModel("NT9DETAIL")

	//valida se o modelo existe
	If oModelGrid <> Nil
		For nI := 1 To Len( oModelGrid:aCols )

			If !oModelGrid:IsDeleted( nI ) .And. oModelGrid:GetValue('NT9_TIPOEN', nI) == '2' .And. oModelGrid:GetValue('NT9_PRINCI', nI) == '1'
				cReu := (oModelGrid:GetValue('NT9_NOME', nI))
				Exit
			EndIf

		Next
	Endif

Return cReu

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095NPro(oModel)
Informa o número do processo da instância atual
Uso no cadastro de Processos.
@param  oModel Modelo de dados do cadastro de processo
@return cNumPro
@author Clóvis Eduardo Teixeira
@since 24/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA095NPro(oModel)
Local cNumPro := ''
Local nI

oModelGrid := oModel:GetModel("NUQDETAIL")

If oModelGrid <> Nil
	For nI := 1 To Len( oModelGrid:aCols )
		If !oModelGrid:IsDeleted( nI ) .And. oModelGrid:GetValue('NUQ_INSATU', nI) == '1'
			cNumPro := (oModelGrid:GetValue( 'NUQ_NUMPRO', nI ))
			Exit
		EndIf
	Next
EndIf

Return cNumPro


//-------------------------------------------------------------------
/*/{Protheus.doc} JA095EncAut(oModel)
Encerra o caso automáticamente ao encerrar o processo.
Uso no cadastro de Processos.
@param  oModel Modelo de dados do cadastro de processo
@return lRet
@author Clóvis Eduardo Teixeira
@since 24/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095EncAut(oModel)
Local aArea     := GetArea()
Local cCliente  := oModel:GetValue('NSZMASTER','NSZ_CCLIEN')
Local cLoja     := oModel:GetValue('NSZMASTER','NSZ_LCLIEN')
Local cNumCas   := oModel:GetValue('NSZMASTER','NSZ_NUMCAS')
Local cDtEnc    := oModel:GetValue('NSZMASTER','NSZ_DTENCE')
Local cDetalhe	:= oModel:GetValue('NSZMASTER','NSZ_DMOENC')
Local lRet      := .T.
Local lEnc      := .T.
Local cAliasQry := GetNextAlias()

BeginSql Alias cAliasQry

  SELECT NSZ_SITUAC
    FROM %Table:NSZ% NSZ
   WHERE NSZ_CCLIEN = %Exp:cCliente%
     AND NSZ_LCLIEN  = %Exp:cLoja%
     AND NSZ_NUMCAS = %Exp:cNumCas%
     AND NSZ_FILIAL = %xFilial:NSZ%
     AND NSZ.%NotDel%

EndSql

dbSelectArea(cAliasQry)
(cAliasQry)->(dbGoTop())

While !(cAliasQry)->( EOF())
  if (cAliasQry)->NSZ_SITUAC == '1'
    lEnc := .F.
    Exit
  Endif
  (cAliasQry)->( dbSkip())
End

If NVE->(dbSeek(xFilial('NVE') +cCliente +cLoja +cNumCas)) .And. lEnc
  Begin TransAction
    if RecLock('NVE', .F.)
		  NVE->NVE_SITUAC := '2'
  		NVE->NVE_DTENCE := cDtEnc
  		NVE->NVE_CPART3 := J095RetSig()
  		NVE->NVE_DETENC := cDetalhe
   		MsUnlock()
		//Grava na fila de sincronização a alteração
		If FindFunction("J170GRAVA")
			J170GRAVA("NVE", xFilial("NVE") + NVE->NVE_CCLIEN + NVE->NVE_LCLIEN + NVE->NVE_NUMCAS, "4")
		EndIf
    Else
      lRet := .F.
      JurMsgErro(STR0079)
    Endif
  End TransAction
Else
  lRet := .F.
  JurMsgErro(STR0080)
Endif

(cAliasQry)->( dbCloseArea())

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095EncAut(oModel)
Função que valida o numero do caso de acordo com o parametro MV_JCASO1
Uso no cadastro de Processos.
@param  cCliente Código do Cliente
@param  cLoja    Código da Loja
@param  cCaso    Código do Caso
@return lRet
@author Clóvis Eduardo Teixeira
@since 24/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095Cas(cCliente, cLoja, cNumCaso)
Local lRet      := .T.

if SuperGetMV("MV_JCASO1",, "1") == "1"
  lRet := ExistCpo('NVE',cCliente + cLoja + cNumCaso,1)
  If lRet
  	If Posicione('NVE',1,xFilial('NVE')+cCliente+ cLoja + cNumCaso ,'NVE_SITUAC') == '2' .And. !IsInCallStack("JURA101")
  		lRet := .F.
  		lRet := .F.
  	EndIf
  EndIf
Else
	If !Empty(cNumCaso)
		lRet := ExistCpo('NVE',cNumCaso,3)
    EndIf
  if !IsInCallStack("JURA101")
	  lRet := JAEXECPLAN("NSZMASTER", 'NSZ_CGRCLI', 'NSZ_CCLIEN', 'NSZ_LCLIEN', 'NSZ_NUMCAS', 'NSZ_NUMCAS')
  Endif

  If lRet
  	If Posicione('NVE',3,xFilial('NVE')+cNumCaso ,'NVE_SITUAC') == '2' .And. !IsInCallStack("JURA101")
  		lRet := .F.
  	EndIf
  EndIf
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurGetCon(cCliente, cLoja)
Função que verifica os tipo de assuntos jurídicos que o usuário esta
habilitado a incluir processo e para qual tipo de assunto jurídico
será incluído o novo processo.
Uso Geral.
@param  cUser 	Código do Usuário
@param  lTela 	Boleano para mostrar tela (.T./.F.)
@author Clóvis Teixeira
@since 02/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
/*Static Function JurGetCon(cCliente, cLoja)
Local cAliasQry := GetNextAlias()
Local aVetor    := {}
Local cContra   := ''

BeginSql Alias cAliasQry

  SELECT NT0.NT0_COD, NT0.NT0_NOME
    FROM %Table:NT0% NT0,
   WHERE NT0.NT0_CCLIEN = %Exp:cCliente%
     AND NT0.NT0_CLOJA  = %Exp:cLoja%
     AND NT0.NT0_FILIAL = %xFilial:NT0%
     AND NT0.%NotDel%

EndSql

dbSelectArea(cAliasQry)
(cAliasQry)->(DbgoTop())

While !(cAliasQry)->( EOF())

	aAdd(aVetor, {(cAliasQry)->NT0_COD , (cAliasQry)->NT0_NOME })
  (cAliasQry)->(DbSkip())

End

If Len(aVetor) == 0
  Return cContra

ElseIf Len(aVetor) == 1
  cContra := aVetor[1][1]

Else
  cContra := SelContrato(cCliente, cLoja)

Endif

(cAliasQry)->( dbCloseArea() )

Return cContra
*/
//-------------------------------------------------------------------
/*/{Protheus.doc} SelContrato(cUser)
Função utilizada para o usuário selecionar o contrato padrão
Uso Geral.
@param  cUser Código do Usuário
@author Clóvis Teixeira
@since 02/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
/*Static Function SelContrato(cCliente, cLoja)
Local cIdBrowse  := ''
Local cIdRodape  := ''
Local cQuery     := ''
Local nI         := 0
Local nAt        := 0
Local cTrab      := GetNextAlias()
Local aCampos    := {}
Local aStru      := {}
Local aAux       := {}
Local aContra    := {}
Local cRotina    := 'JA095Tela'
Local cContra    := ''
Local oBrowse, oColumn, oDlg, oTela, oPnlBrw, oPnlRoda
Local oBtnOk, oBtnCancel

cQuery += " SELECT NT0.NT0_COD, NT0.NT0_NOME "
cQuery += "   FROM "+RetSqlName("NT0")+" NT0"
cQuery += "  WHERE NT0.NT0_CCLIEN = '"+cCliente+"'"
cQuery += "    AND NT0.NT0_CLOJA  = '"+cLoja+"'"
cQuery += "    AND NT0.NT0_FILIAL = '"+xFilial("NT0")+"'"
cQuery += "    AND NT0.D_E_L_E_T_ = ' '"

Define MsDialog oDlg FROM 0, 0 To 400, 600 Title STR0081 Pixel style DS_MODALFRAME

oTela     := FWFormContainer():New( oDlg )
cIdBrowse := oTela:CreateHorizontalBox( 84 )
cIdRodape := oTela:CreateHorizontalBox( 16 )
oTela:Activate( oDlg, .F. )
oPnlBrw   := oTela:GeTPanel( cIdBrowse )
oPnlRoda  := oTela:GeTPanel( cIdRodape )

If !Empty( cRotina )
	If nAt == 0
		aAdd( aContra, { PadR( cRotina, 10 ) , cQuery, {} } )
	Else
		cQuery := aContra[nAt][2]
	EndIf
EndIf

	//-------------------------------------------------------------------
	// Define o Browse
	//-------------------------------------------------------------------
	Define FWBrowse oBrowse DATA QUERY ALIAS cTrab QUERY cQuery DOUBLECLICK {||cContra := AllTrim((cTrab)->(FieldGet(1))),oDlg:End()} NO LOCATE Of oPnlBrw

	If !Empty( cRotina )

		If nAt == 0

			aStru := ( cTrab )->( dbStruct() )

			For nI := 1 To Len( aStru )
				aAux    := {}
				aAdd( aAux, aStru[nI][1] )

				If AvSX3( aStru[nI][1],, cTrab, .T. )
					aAdd( aAux, RetTitle( aStru[nI][1] ) )
					aAdd( aAux, AvSX3( aStru[nI][1], 6, cTrab ) )
				Else
					aAdd( aAux, aStru[nI][1] )
					aAdd( aAux, '' )
				EndIf

				aAdd( aCampos, aAux )
			Next

			If !Empty( cRotina )
				aContra[Len( aContra ) ][3] := aCampos
			EndIf
		Else
			aCampos := aClone( aContra[nAt][3] )
		EndIf

	EndIf

	//-------------------------------------------------------------------
	// Adiciona as colunas do Browse
	//-------------------------------------------------------------------
	For nI := 1 To Len( aCampos )
		ADD COLUMN oColumn DATA &( ' { || ' + aCampos[nI][1] + ' } ' ) Title aCampos[nI][2]  PICTURE aCampos[nI][3] Of oBrowse
	Next

	//-------------------------------------------------------------------
	// Ativação do Browse
	//-------------------------------------------------------------------
	Activate FWBrowse oBrowse

	//Botão Ok
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 221 Button oBtnOk  Prompt 'Ok' ;
	  Size 25 , 12 Of oPnlRoda Pixel Action ( cContra := AllTrim((cTrab)->(FieldGet(1))), oDlg:End())

	//Botão Cancelar
//	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 273 Button oBtnCancel Prompt 'Cancelar';
//	  Size 25 , 12 Of oPnlRoda Pixel Action ( oDlg:End() )

	//-------------------------------------------------------------------
	// Ativação do janela
	//-------------------------------------------------------------------
	Activate MsDialog oDlg Centered

Return cContra
*/

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095CAut()
Função utilizada para verificar se o cliente possui abertura automática
de caso
Uso Geral.
@param  cUser Código do Usuário
@author Clóvis Teixeira
@since 09/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095CAut()
Local aArea     := GetArea()
Local aAreaNUH  := NUH->(GetArea())
Local oModel    := Nil
Local cCliente  := ''
Local cLoja     := ''
Local cCajuri 	:= ''
Local lRet      := .T.

If !IsInCallStack("JURA063") //habilita o campo caso para o remanejamento

	If IsInCallStack("JURA076") .Or. isPesquisa()  	// Se a origem do chamado da função foi o fonte Jura076 ou a tela de pesquisa, resgata o valor da menoria, senão resgata por GetValue no MVC
		cCliente 	:= M->NSZ_CCLIEN
		cLoja		:= M->NSZ_LCLIEN
	Else
		oModel   := FWModelActive()
		cCliente := oModel:GetValue("NSZMASTER","NSZ_CCLIEN")
		cLoja    := oModel:GetValue("NSZMASTER","NSZ_LCLIEN")
	EndIf

	If !Empty(cCliente) .And. !Empty(cLoja)

		NUH->(DbsetOrder(1))//NUH_FILIAL+NUH_COD+NUH_LOJA
		If NUH->(DbSeek(xFilial("NUH")+cCliente+cLoja))
			If NUH->NUH_CASAUT == '1'
				lRet := .F.
			EndIf
		EndIf

	EndIf

EndIf

RestArea(aAreaNUH)
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SelContrato(cCliente, cLoja, cNumCaso)
Função para reabertura automático do caso
de caso
Uso Geral.
@param  cCliente Código do Cliente
@param  cLoja    Código da Loja
@param  cNumCaso Código do Caso
@author Clóvis Teixeira
@since 09/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR095Rea(cCliente, cLoja, cNumCaso)
Local aArea     := GetArea()
Local cAliasQry := GetNextAlias()
Local lRet      := .T.

BeginSQL Alias cAliasQry

  SELECT NVE_SITUAC
    FROM %Table:NVE% NVE
   WHERE NVE.NVE_CCLIEN = %Exp:cCliente%
     AND NVE.NVE_LCLIEN = %Exp:cLoja%
     AND NVE.NVE_NUMCAS = %Exp:cNumCaso%
     AND NVE.NVE_FILIAL = %xFilial:NVE%
     AND NVE.%NotDel%

EndSQL

dbSelectArea(cAliasQry)

if (cAliasQry)->NVE_SITUAC == '2'

	If NVE->(dbSeek(xFilial('NVE') +cCliente +cLoja +cNumCaso))
	  Begin TransAction
	    if RecLock('NVE', .F.)
			  NVE->NVE_SITUAC := '1'
	  		NVE->NVE_DTREAB := Date()
	  		NVE->NVE_CPART4 := J095RetSig()
	  		NVE->NVE_DETREA := STR0082
	   		MsUnlock()
			//Grava na fila de sincronização a alteração
			If FindFunction("J170GRAVA")
				J170GRAVA("NVE", xFilial("NVE") + NVE->NVE_CCLIEN + NVE->NVE_LCLIEN + NVE->NVE_NUMCAS, "4")
			EndIf
	    Endif
	  End TransAction
	Endif
Endif

(cAliasQry)->(dbCloseArea())

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SelContrato(cCliente, cLoja, cNumCaso)
Função para reabertura automático do caso
de caso
Uso Geral.
@param  cCliente Código do Cliente
@param  cLoja    Código da Loja
@param  cNumCaso Código do Caso
@author Clóvis Teixeira
@since 09/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR095Cont(cCajuri, cCodInstan, cCodCorresp)
Local lRet := .F.

If !Empty(cCodCorresp) .And. !Empty(cCodInstan)
	NUQ->( dbSetOrder( 5 ))
	If NUQ->(dbSeek(xFilial('NUQ') + cCajuri + cCodInstan))
	  lRet := .T.
	Else
	  JurMsgErro(STR0088)  //"Não foi possível localizar os dados de instância deste processo. Operação cancelada!"
  Endif
Else
  JurMsgErro(STR0087) //"Os campos: Instância e Cód. Correspondente do cadastro de instância devem estar preenchidos para acessar este cadastro. Operação cancelada!"
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095VSA2
Validação o correspondente conforme a disponibilidade do módulo
Jurídico
Uso no cadastro de Instância.

@Return lRet	 	.T./.F. As informações são válidas ou não

@param  cCorresp	Código do correspondente
@param  cLoja		Loja do correspondente

@author Juliana Iwayama Velho
@since 06/05/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095VSA2(cCorresp, cLoja)
Local lRet     := .T.
Default cCorresp := ''
Default cLoja    := ''

/*
If cCorresp = '' .OR. cLoja = ''
	If isPesquisa()
		cCorresp := M->NUQ_CCORRE
		cLoja    := M->NUQ_LCORRE
	Else
		If c162TipoAs $ '05/06/07'
			cCorresp := FWFldGet('NSZ_CCORRE')
			cLoja    := FWFldGet('NSZ_LCORRE')
		Else
			cCorresp := FWFldGet('NUQ_CCORRE')
			cLoja    := FWFldGet('NUQ_LCORRE')
		Endif
	EndIf
EndIf
*/

If JurGetDados('SA2', 1 , xFilial('SA2') + cCorresp + cLoja , 'A2_MJURIDI') <> '1' .Or.;
   JurGetDados('SA2', 1 , xFilial('SA2') + cCorresp + cLoja , 'A2_MSBLQL') <> '2'
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurGetCliente
Função para trazer a descrição do campo de nome do cliente

@return cResultPad	 	Descrição do código

IIF(!INCLUI,Posicione('NQM',1,xFilial('NQM')+NTA->NTA_CPREPO,'NQM_DESC'), JurGatilho('NTA_CPREPO','NQM','NQM_DESC' ))
@author Clóvis Eduardo Teixeira
@since 01/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurGetCliente()
Local aArea       := GetArea()
Local cClient	  := ''
Local cLoja 	  := ''
Local cResult     := ''

If INCLUI

	cClient := M->NSZ_CCLIEN
	cLoja	:= M->NSZ_LCLIEN

	If !Empty(cClient) .AND. !Empty(cLoja)

		cResult := Posicione('SA1', 1 , xFilial('SA1') + cClient + cLoja , 'A1_NOME')

	EndIf

EndIf

RestArea( aArea )

Return cResult


//-------------------------------------------------------------------
/*/{Protheus.doc} JurGetTitulo
Função para trazer o titulo do caso

@param 	cCod 	     	Campo de código a ser verificado
@param 	cCod2           Campo de código2 a ser verificado
@return cResultPad	 	Descrição do código

IIF(!INCLUI,Posicione('NQM',1,xFilial('NQM')+NTA->NTA_CPREPO,'NQM_DESC'), JurGatilho('NTA_CPREPO','NQM','NQM_DESC' ))

@author Clóvis Eduardo Teixeira
@since 01/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurGetTitulo()
Local aArea  := GetArea()
Local cRPad1 := ''
Local cRPad2 := ''
Local cRPad3 := ''
Local cResultPad := ''
Local oModel := FWModelActive()
Local oM     := oModel:GetModel('NSZMASTER')

If INCLUI

	cRPad1 := oM:GetValue('NSZ_CCLIEN')
	cRPad2 := oM:GetValue('NSZ_LCLIEN')
	cRPad3 := oM:GetValue('NSZ_NUMCAS')

	If !Empty(cRPad1) .AND. !Empty(cRPad2) .AND. !Empty(cRPad3)

		cResultPad := Posicione('NVE', 1, xFilial('NVE') + cRPad1 + cRPad2 + cRPad3, 'NVE_TITULO')

	EndIf

EndIf

RestArea( aArea )

Return cResultPad

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095Qtde
Função para contabilizar a quantidade de incidentes e processos
vinculados
@Return cQtde		Quantidade de processo

@param cAssJur 		- Código do assunto jurídico
@param cTela 		- 1 - Incidentes 2 - Vinculo
@author Juliana Iwayama Velho
@since 01/07/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095Qtde(cAssJur, cTela)
Local aArea      := GetArea()
Local cQuery     := ''
Local cAlias     := GetNextAlias()
Local cQtde      := '0'

If cTela == '1' //Verificação do tipo de tela para montagem da query

	cQuery += "SELECT COUNT(*) QTDE "
	cQuery += "  FROM "+RetSqlName("NSZ")+" NSZ,"+RetSqlName("NUQ")+" NUQ"
	cQuery += " WHERE NSZ.NSZ_COD    = NUQ.NUQ_CAJURI "
	cQuery += "   AND NUQ.NUQ_FILIAL = '"+xFilial("NUQ")+"'"
	cQuery += "   AND NSZ.NSZ_FILIAL = '"+xFilial("NSZ")+"'"
	cQuery += "   AND NUQ.D_E_L_E_T_ = ' '"
	cQuery += "   AND NSZ.D_E_L_E_T_ = ' '"
	cQuery += "   AND NSZ.NSZ_CPRORI = '"+cAssJur+"'"
	cQuery += "   AND NUQ.NUQ_INSATU = '1' "
ElseIf cTela == '2'
	cQuery += "SELECT COUNT(NVO.NVO_CAJUR1) QTDE "
  cQuery += "  FROM "+RetSqlName("NVO")+" NVO"
  cQuery += "	WHERE (NVO.NVO_CAJUR1 = '"+cAssJur+"')"
  cQuery += "   AND NVO.NVO_FILIAL  = '"+xFilial("NVO")+"'"
  cQuery += "   AND NVO.D_E_L_E_T_  = ' ' "
ElseIf cTela == '3'
	cQuery += "SELECT COUNT(NXX.NXX_CAJURO) QTDE "
  cQuery +=  " FROM "+RetSqlName("NXX")+" NXX"
  cQuery += "	WHERE (NXX.NXX_CAJURO = '"+cAssJur+"')"
  cQuery +=   " AND NXX.NXX_FILIAL  = '"+xFilial("NXX")+"'"
	cQuery +=   " AND NXX.D_E_L_E_T_  = ' ' "
Endif

cQuery := ChangeQuery( cQuery )
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

If !(cAlias)->( EOF() )
	cQtde := AllTrim(Str((cAlias)->QTDE))
EndIf

(cAlias)->( dbcloseArea() )

RestArea(aArea)

Return cQtde

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095EnCnt(oModel)
Função para verificar a necessidade de encerramento dos contratos da
instancia anterior.
@Return cQtde		Quantidade de processo

@param  oModel 	- Modelo de Dados
@return lRet
@author Clóvis Eduardo Teixeira
@since 01/07/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA095EnCnt(oModel, nTipo, nIndex)
Local aArea     := GetArea()
Local cCajuri   := oModel:GetValue('NSZMASTER','NSZ_COD')
Local oModelNUQ := oModel:GetModel('NUQDETAIL')
Local nUltLin   := oModelNUQ:GetQtdLine()
Local cAlias    := Nil
Local cAlsNUQ   := Nil
Local nQtdeInst := 0
Local cFimVgn   := ''
Local cInstAtu  := ''
Local lRet      := .T.
Local cHoje     := dToS(Date())
Local nI
Local lResp			:= .F.

Default nTipo   := 1
Default nIndex  := 1

If nUltLin > 0

	cAlias    := GetNextAlias()
	cAlsNUQ   := GetNextAlias()

	If nTipo == 1

		BeginSql Alias cAlsNUQ
			SELECT COUNT(*) QTDE
			FROM %Table:NUQ% NUQ
			WHERE NUQ.NUQ_CAJURI = %Exp:cCajuri%
			AND NUQ.NUQ_FILIAL = %xFilial:NUQ%
			AND NUQ.%notDEL%
		EndSql
		dbSelectArea(cAlsNUQ)

		nQtdeInst := (cAlsNUQ)->QTDE

		If nUltLin > nQtdeInst .Or. oModel:IsFieldUpdated('NUQDETAIL','NUQ_INSATU')

			For nI := 1 To Len(oModelNUQ:aCols)

				If (!oModelNUQ:IsDeleted( nI )) .And. (oModelNUQ:GetValue('NUQ_INSATU', nI) == '1')
					cInstAtu := (oModelNUQ:GetValue('NUQ_INSTAN', nI ))
					Exit
				EndIf
			Next

			BeginSql Alias cAlias
			column NSU_FIMVGN as date
				SELECT NSU_CAJURI, NSU_CFORNE, NSU_LFORNE, NSU_INSTAN, NSU_FLGREJ
				NSU_CPADRA, NSU_CTCONT, NSU_SEQUEN, NSU_SEQORI, NSU_COD,NSU_NCAREN, NSU_FIMVGN
				FROM %Table:NSU% NSU
				WHERE (NSU.NSU_FIMVGN = %Exp:cFimVgn% OR NSU.NSU_FIMVGN >= %Exp:cHoje% OR NSU.NSU_DCAREN >= %Exp:cHoje%)
				AND NSU.NSU_CAJURI  = %Exp:cCajuri%
				AND NSU.NSU_INSTAN <> %Exp:cInstAtu%
				AND NSU.NSU_FILIAL  = %xFilial:NSU%
				AND NSU.%notDEL%
			EndSql
			dbSelectArea(cAlias)

			If !(cAlias)->(Eof())
				//Valida se o contrato está ativo em função da daa de vigência ou em função da carência para exibir a mensagem correta.
				If (cAlias)->NSU_NCAREN>0 .And. (cAlias)->NSU_FIMVGN < DATE()
					lResp := ApMsgYesNo(STR0173) // "Existe(m) contrato(s) ativo(s) da instância anterior devido a carência. Deseja encerrar este(s) contrato(s)?"
				Else
					lresp := ApMsgYesNo(STR0092) // "Existe(m) contrato(s) ativo(s) da instância anterior. Deseja encerrar este(s) contrato(s)?"
				Endif
			Endif

			If !(cAlias)->(Eof()) .And. lResp
				While !(cAlias)->(EOF())
					lRet := JA095Enc((cAlias)->NSU_CAJURI,(cAlias)->NSU_CFORNE,(cAlias)->NSU_LFORNE,;
					(cAlias)->NSU_INSTAN,(cAlias)->NSU_SEQUEN, (cAlias)->NSU_SEQORI, (cAlias)->NSU_COD)
					(cAlias)->(dbSkip())
				End
			Endif

			(cAlias)->(dbCloseArea())

		Endif

		(cAlsNUQ)->(dbCloseArea())

	Else
		cInstAtu := (oModelNUQ:GetValue('NUQ_INSTAN', nIndex))

		BeginSql Alias cAlias
		column NSU_FIMVGN as date
			SELECT NSU_CAJURI, NSU_CFORNE, NSU_LFORNE, NSU_INSTAN, NSU_FLGREJ
			NSU_CPADRA, NSU_CTCONT, NSU_SEQUEN, NSU_SEQORI, NSU_COD, NSU_NCAREN, NSU_FIMVGN
			FROM %Table:NSU% NSU
			WHERE (NSU.NSU_FIMVGN = %Exp:cFimVgn% OR NSU.NSU_FIMVGN >= %Exp:cHoje% OR NSU.NSU_DCAREN >= %Exp:cHoje%)
			AND NSU.NSU_CAJURI  = %Exp:cCajuri%
			AND NSU.NSU_INSTAN  = %Exp:cInstAtu%
			AND NSU.NSU_FILIAL  = %xFilial:NSU%
			AND NSU.%notDEL%
		EndSql
		dbSelectArea(cAlias)

		If !(cAlias)->(Eof())
				//Valida se o contrato está ativo em função da daa de vigência ou em função da carência para exibir a mensagem correta.
				If (cAlias)->NSU_NCAREN>0 .And. (cAlias)->NSU_FIMVGN < DATE()
					lResp := ApMsgYesNo(STR0173) // "Existe(m) contrato(s) ativo(s) da instância anterior devido a carência. Deseja encerrar este(s) contrato(s)?"
				Else
					lresp := ApMsgYesNo(STR0092) // "Existe(m) contrato(s) ativo(s) da instância anterior. Deseja encerrar este(s) contrato(s)?"
				Endif
			Endif

		If !(cAlias)->(Eof()) .And. lResp
			While !(cAlias)->(EOF())
				lRet := JA095Enc((cAlias)->NSU_CAJURI,(cAlias)->NSU_CFORNE,(cAlias)->NSU_LFORNE,;
				(cAlias)->NSU_INSTAN,(cAlias)->NSU_SEQUEN, (cAlias)->NSU_SEQORI, (cAlias)->NSU_COD)
				(cAlias)->(dbSkip())
			End
		Endif

		(cAlias)->(dbCloseArea())

	Endif

Endif

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095Enc(cCajuri, cCForne, cLForne, cInstan, cCodCont, , cSequen, cSeqOri)
Função para encerrar os contratos do processo.
@Return cQtde		Quantidade de processo

@param cCajuri 		- Código do Assunto Jurídico
@param cCForne 		- Código do Forncedor
@param cLForne 		- Código da Loja do Fornecedor
@param cInstan 		- Código da Instancia
@param cCodCont		- Código do Contrato
@return lRet
@author Clóvis Eduardo Teixeira
@since 05/07/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095Enc(cCajuri, cCForne, cLForne, cInstan, cSequen, cSeqOri, cCod)
Local lRet := .T.

  If NSU->(dbSeek(xFilial('NSU') + cCajuri + cCForne + cLForne + cInstan + cSequen + cSeqOri + cCod))	 //Exclusão de Incidente
    RecLock('NSU', .F.)
    NSU->NSU_FIMVGN := Date()
    NSU->NSU_NCAREN := 0
    NSU->NSU_DCAREN := Date()
    MsUnlock()
  Else
    JurMsgErro(STR0093) //"Não foi possível encerrar os contratos destes processos"
    lRet := .F.
  Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JAAtuNT9()
Função que replica a alteração dos campos: NSZ_CCLIEN e NSZ_LCLIEN, para a tabela de envolvidos (NT9)

@return lRet

@author Jacques Alves Xavier
@since 04/08/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAATUNT9()
Local lRet      := .T.
Local oModel    := FWModelActive()
Local oModelNT9 := oModel:GetModel("NT9DETAIL")
Local nI
Local nLinAnt   := 0

If oModelNT9 == NIL
	Return lRet
Endif
nLinAnt   := oModelNT9:getLine()

For nI := 1 To oModelNT9:GetQtdLine()
	oModelNT9:GoLine(nI)
	If !oModelNT9:IsDeleted() .And. oModelNT9:GetValue("NT9_TIPOCL") == '1'
		oModelNT9:SetValue("NT9_CEMPCL", FwFldGet("NSZ_CCLIEN"))
		oModelNT9:SetValue("NT9_LOJACL", FwFldGet("NSZ_LCLIEN"))
	EndIf
Next

oModelNT9:GoLine(nLinAnt)

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA095DTDIS
Função que valida a data de distribuição do prcesso para que não
seja futura.
@return lRet
@author Clóvis Eduardo Teixeira
@since 06/08/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095DTDIS()
Local lRet   := .T.
Local oModel := FWModelActive()
Local cDtIni := oModel:GetValue("NUQDETAIL","NUQ_DTDIST")
Local cDtTdy := Date()

if cDtIni > cDtTdy .And. !Empty(cDtIni)
  lRet := .F.
  JurMsgErro(STR0095)  //"A data de distribuição do processo não pode ser superior a data de hoje"
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095DTDIS
Função que valida a data de distribuição do prcesso para que não
seja futura.
@return lRet
@author Clóvis Eduardo Teixeira
@since 06/08/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA095CORRES(oModelGrid, nIndex)
Local cAlias       := GetNextAlias()
Local oModel       := FWModelActive()
Local lRet         := .T.
Local cNUQCod      := oModelGrid:GetValue('NUQ_COD', nIndex)
Local nRet         := 1
Local aArea    	   := GetArea()

Private c095Cajuri := oModel:GetValue('NSZMASTER','NSZ_COD')
Private c095NumPro := oModelGrid:GetValue('NUQ_NUMPRO', nIndex)
Private c095Instan := oModelGrid:GetValue('NUQ_INSTAN', nIndex)
Private c095cCor   := oModelGrid:GetValue('NUQ_CCORRE', nIndex)
Private c095lCor   := oModelGrid:GetValue('NUQ_LCORRE', nIndex)
Private c095dCor   := ''
Private d095Data   := Date()

	BeginSql Alias cAlias

	  SELECT NUQ_CCORRE, NUQ_LCORRE
	    FROM %Table:NUQ% NUQ
	   WHERE NUQ.NUQ_CAJURI  = %Exp:c095Cajuri%
	     AND NUQ.NUQ_COD     = %Exp:cNUQCod%
	     AND NUQ.NUQ_FILIAL  = %xFilial:NUQ%
	     AND NUQ.NUQ_CCORRE <> ' '
	     AND NUQ.NUQ_LCORRE <> ' '
	     AND NUQ.%notDEL%

	EndSql
	dbSelectArea(cAlias)

	If !(cAlias)->(EOF()) .And. ( ( (cAlias)->NUQ_CCORRE <> c095cCor ) .Or. ( (cAlias)->NUQ_LCORRE <> c095lCor ) )

	  If ApMsgYesNo(STR0098) //O(s) correspondente(s) do processo foi alterado, é necessário preencher as informações de histórico. Confirma Operação?

  	  c095cCor := (cAlias)->NUQ_CCORRE
  	  c095lCor := (cAlias)->NUQ_LCORRE
  	  c095dCor := Posicione('SA2',1,xFilial('SA2') + c095cCor + c095lCor,'A2_NOME')

      MsgRun(STR0047,STR0099,{|| nRet:= FWExecView(STR0003, 'JURA093', 3,,{||lRet := .T., lRet},,,aShow)}) //"Carregando..." e "Pesquisa de Processos"

		  If nRet == 0
			  lRet := .T.
			Else
			  lRet := .F.
			  JurMsgErro(STR0100) //Operação Cancelada
		  Endif

	  	If lRet
	      lRet := JA095EnCnt(oModel, 2, nIndex)
	  	Endif

	  Else
	    lRet := .F.
	    JurMsgErro(STR0100) //Operação Cancelada
		Endif

	Endif

  (cAlias)->(dbCloseArea())
  RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J095NT9When
Função que valida a data de distribuição do prcesso para que não
seja futura.
@return lRet
@author Clóvis Eduardo Teixeira
@since 06/08/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function J095NT9When()
Local lRet      := .T.
Local oModel    := FWModelActive()
Local oModelNT9 := oModel:GetModel("NT9DETAIL")

  If !oModelNT9:GetValue("NT9_TIPOCL") == '1'
    lRet := .F.
  Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J095NT9Cli
Função que habilita ou nao o preenchimento dos campos cliente e loja
no cadsatro de envolvidos
seja futura.
@return lRet
@author Clóvis Eduardo Teixeira
@since 06/08/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function J095NT9Cli()
Local lRet      := .T.

	If SuperGetMV('MV_JENVTAB',, '2') == '1'
    lRet := .T.
  Else
    lRet := (FwFldGet('NT9_TIPOCL') == '1')
  Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J095NT9For
Função que habilita ou nao o preenchimento dos campos Fornecedor e loja
no cadsatro de envolvidos

@return lRet
@author Rodrigo Guerato
@since 15/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function J095NT9For()
	Local lRet      := .T.

	If SuperGetMV('MV_JENVTAB',, '2') == '1'
	    lRet := .T.
  	Else
    	lRet := (FwFldGet('NT9_TFORNE') == '1')
  	Endif
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J095MenuHist(oView)
Monta o menu de opções de Histórico.

@param oView

@author Tiago Martins
@since  25/07/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function J095MenuHist(oView)
Local oMenuHist
Local oMenuItem	 := {}
Local oModelSAVE
Local lAnoMes    := (SuperGetMV('MV_JVLHIST',, '2') == '1')

MENU oMenuHist POPUP
	aAdd( oMenuItem, MenuAddItem( STR0222,,, .T.,,,, oMenuHist, {| oView | oModelSAVE := FWModelActive(), JURA093(FwFldGet('NSZ_COD')), FWModelActive(oModelSAVE) },,,,, { || .T. } ) ) //"Correspondente"
	aAdd( oMenuItem, MenuAddItem( STR0007,,, .T.,,,, oMenuHist, {| oView | oModelSAVE := FWModelActive(), JURA166(FwFldGet('NSZ_COD')), FWModelActive(oModelSAVE)  },,,,, { || .T. } ) ) //"Processo"
	If lAnoMes .And. JurExTabH()
		aAdd( oMenuItem, MenuAddItem( STR0031,,, .T.,,,, oMenuHist, {| oView | IIF(J95AcesBtn(), (oModelSAVE := FWModelActive(), JCall177(FwFldGet('NSZ_COD'),FwFldGet('NSZ_FILIAL')), FWModelActive(oModelSAVE)),)},,,,, { || .T. } ) ) //"Valores"
	EndIf
ENDMENU

ACTIVATE POPUP oMenuHist AT CoordXHist(), CoordY()
Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} CoordXHist()
Coordenadas da opção de Histórico.

@author Tiago Martins
@since  25/07/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function CoordXHist()
Local nRet := 850
If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()
	nRet := 1005
EndIf
Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA95SA2NUQ
Filtra a consulta padrão de correspondentes conforme a restrição, se
é do tipo jurídico e se está ativo

@Return cRet	 	Filtro da consulta

@author Juliana Iwayama Velho
@since 04/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA95SA2NUQ()
Local cRet     := "@#@#"
Local nPos     := 0
Local nI
Local aArea    := GetArea()
Local aRestr   := {}
Local cGrpRest := JurGrpRest()

If !IsInCallStack('JURA163') .And. 'CORRESPONDENTES' $ cGrpRest
	aRestr:= JA162RstUs()

	If LEN(aRestr) > 0
		cRet := "@#("
		For nI := 1 to LEN(aRestr)
			cRet += "( SA2->A2_COD == '"+aRestr[nI][2]+"' .AND. SA2->A2_LOJA == '"+aRestr[nI][3]+"') .OR."
		Next

		nPos   := Len(AllTrim(cRet))
		cRetFim:= SUBSTRING(cRet,1,nPos-4)
		cRet   := cRetFim+") .AND. SA2->A2_MJURIDI=='1'.AND.SA2->A2_MSBLQL=='2'@#"
	Else
		cRet   := "@# SA2->A2_MJURIDI=='1'.AND.SA2->A2_MSBLQL=='2'@#"
	EndIF
Else
	cRet := "@#SA2->A2_MJURIDI=='1'.AND.SA2->A2_MSBLQL=='2'@#"
EndIf

RestArea(aArea)
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA95NVENSZ
Filtra a consulta padrão de casos conforme a restrição de clientes ou
situação

@Return cRet	 	Filtro da consulta

@author Juliana Iwayama Velho
@since 04/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA95NVENSZ()
Local cRet     := "@#("
Local cRetFim  := "@#@#"
Local nPos     := 0
Local nPosCli  := 0
Local nPosLoj  := 0
Local aRestr   := {}
Local cMVJcaso1:= SuperGetMV("MV_JCASO1",, "1")
Local nI
Local aArea    := GetArea()

If IsPesquisa()
	aRestr:= JA162RstUs()
	If !Empty(aRestr) .And. 'CLIENTES' $ cGrpRest
		If !(Empty(M->NSZ_CCLIEN) .And. Empty(M->NSZ_LCLIEN))
			If ( nPosCli := aScan( aRestr, { | x |  x[2] == M->NSZ_CCLIEN } ) ) > 0 .And.;
   			   ( nPosLoj := aScan( aRestr,{ | x |  x[3] == M->NSZ_LCLIEN } ) ) > 0
					cRet += "( NVE->NVE_CCLIEN == '"+M->NSZ_CCLIEN+"' .AND. NVE->NVE_LCLIEN == '"+M->NSZ_LCLIEN+"') .OR."
			EndIf
		ElseIf Empty(M->NSZ_CCLIEN) .Or. Empty(M->NSZ_LCLIEN)
			For nI := 1 to LEN(aRestr)
				cRet += "( NVE->NVE_CCLIEN == '"+aRestr[nI][2]+"' .AND. NVE->NVE_LCLIEN == '"+aRestr[nI][3]+"') .OR."
			Next
		EndIf
		nPos   := Len(AllTrim(cRet))
		cRetFim:= SUBSTRING(cRet,1,nPos-4)+")@#"
	Else
		If !(Empty(M->NSZ_CCLIEN) .And. Empty(M->NSZ_LCLIEN)) .And. cMVJcaso1 == '1'
			cRetFim := "@#NVE->NVE_CCLIEN == '"+M->NSZ_CCLIEN+"' .AND. NVE->NVE_LCLIEN == '"+M->NSZ_LCLIEN+"'@#"
		EndIF
	EndIf
Else
	If !(Empty(M->NSZ_CCLIEN) .And. Empty(M->NSZ_LCLIEN)) .And. cMVJcaso1 == '1'
	  if !IsInCallStack("JURA101")
			cRetFim := "@#NVE->NVE_CCLIEN == '"+M->NSZ_CCLIEN+"' .AND. NVE->NVE_SITUAC == '1' .AND. NVE->NVE_LCLIEN == '"+M->NSZ_LCLIEN+"'@#"
		Else
			cRetFim := "@#NVE->NVE_CCLIEN == '"+M->NSZ_CCLIEN+"' .AND. NVE->NVE_LCLIEN == '"+M->NSZ_LCLIEN+"'@#"
		Endif
	Elseif !IsInCallStack("JURA101")
		cRetFim := "@#NVE->NVE_SITUAC == '1'@#"
	EndIf
EndIf

RestArea(aArea)

return cRetFim

//-------------------------------------------------------------------
/*/{Protheus.doc} JA95SA2NSZ
Filtro da consulta padrão de correspondentes, respeitando a restrição

@Return aRet	 	Lista de cliente e loja

@author André Spirigoni Pinto

@since 21/08/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA95SA2NSZ()
Local cRet     := "@#@#"
Local nPos     := 0
Local nI
Local aArea    := GetArea()
Local aRestr   := {}
Local cGrpRest := JurGrpRest()

If !IsInCallStack('JURA163') .And. 'CORRESPONDENTES' $ cGrpRest
	aRestr:= JA162RstUs()
	cRet := "@#("

	For nI := 1 to LEN(aRestr)
		cRet += "( SA2->A2_COD == '"+aRestr[nI][2]+"' .AND. SA2->A2_LOJA == '"+aRestr[nI][3]+"') .OR."
	Next

	nPos   := Len(AllTrim(cRet))
	cRetFim:= SUBSTRING(cRet,1,nPos-4)
	cRet   := cRetFim+") .AND. SA2->A2_MJURIDI=='1'.AND.SA2->A2_MSBLQL=='2'@#"
Else
	cRet := "@#SA2->A2_MJURIDI=='1'.AND.SA2->A2_MSBLQL=='2'@#"
EndIf

RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095AtuGed
Função para atualização da base de processos no Worksite
@Parameter cCajuri - Código do assunto jurídico
@Return nil
@author Clóvis Eduardo Teixeira
@since 31/12/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA095AtuGed(cCajuri, lEncerra)
Local aArea        := GetArea()
Local cAliasQry    := GetNextAlias()
Local cOldPath     := ''
Local cNewPath     := ''
Local cNewServer   := ''
Local cNewDataBase := ''
Local cOldServer   := ''
Local cOldDataBase := ''
Local nTam         := 0
Local nPosIni      := 1

  if lEncerra
      cNewServer   := SuperGetMV('MV_JGEDSEN',,'')
  	  cNewDataBase := SuperGetMV('MV_JGEDDEN',,'')
    Else
	    cNewServer   := SuperGetMV('MV_JGEDSER',,'')
  	  cNewDataBase := SuperGetMV('MV_JGEDDAN',,'')
  	End

	BeginSql Alias cAliasQry

		SELECT NUM.NUM_DOC, NUM.NUM_COD
		  FROM %Table:NUM% NUM
		 WHERE NUM_CENTID     = %Exp:cCajuri%
		   AND NUM.NUM_FILIAL = %xFilial:NUM%
    	 AND NUM.%notDel%
		 UNION
		SELECT NUM.NUM_DOC, NUM.NUM_COD
		  FROM %Table:NT4% NT4,
				   %Table:NUM% NUM
		 WHERE NT4.NT4_CAJURI = %Exp:cCajuri%
		   AND NUM.NUM_CENTID = NT4.NT4_COD
		   AND NT4.NT4_FILIAL = %xFilial:NT4%
    	 AND NUM.NUM_FILIAL = %xFilial:NUM%
    	 AND NT4.%notDel%
  		 AND NUM.%notDel%

	EndSql

	dbSelectArea(cAliasQry)
	(cAliasQry)->(DbgoTop())

	While !(cAliasQry)->(EOF())
    cOldPath     := AllTrim((cAliasQry)->NUM_DOC)
    nPosIni      := 1
    nTam         := Len(cOldPath)
    cOldServer   := ''
    cOldDataBase := ''

    While nPosIni <= nTam

			If (SUBSTR(cOldPath,nPosIni,8)) = 'session:'
			  nPosIni := nPosIni + 8
				While (nPosIni <= nTam) .And. ((SUBSTR(cOldPath,nPosIni,1)) <> ':')
				  cOldServer += SubStr(cOldPath,nPosIni,1)
					nPosIni++
				End
				cNewPath :=  StrTran(cOldPath, cOldServer, cNewServer)
			Endif

			If (SUBSTR(cOldPath,nPosIni,9)) = 'database:'
			  nPosIni := nPosIni + 9
				While (nPosIni <= nTam) .And. ((SUBSTR(cOldPath,nPosIni,1)) <> ':')
				  cOldDataBase += SubStr(cOldPath,nPosIni,1)
					nPosIni++
				End
				cNewPath :=  StrTran(cNewPath, cOldDataBase, cNewDataBase)
			Endif

			nPosIni++

		End

		NUM->(DBSetOrder(1))
    If NUM->(dbSeek(xFilial('NUM') + (cAliasQry)->NUM_COD))
      RecLock('NUM', .F.)
      NUM->NUM_DOC := cNewPath
      MsUnlock()
    Endif

		(cAliasQry)->(dbSkip())

  End

	(cAliasQry)->(dbCloseArea())
	RestArea(aArea)

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095NmPro()
Reposiciona no conforme número do processo na Instância(NUQ)

@Return cProc	Número do processo
@author Tiago Martins
@since 15/12/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095NmPro()
Local cProc     := ''

	NUQ->(DBSetOrder(2))
	If NUQ->(DBSeek(xFILIAL('NUQ')+NSZ->NSZ_COD+'1'))
		cProc := NUQ->NUQ_NUMPRO
	EndIf

Return cProc

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR095CORR()
Verifica se há Contrato de Correspondente Ativo

@Return lRet
@author Tiago Martins
@since 20/12/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JUR095CORR()
Local aArea   := GetArea()
Local lRet		:= .T.
Local cQuery	:= ''
Local cAlias	:= GetNextAlias()

cQuery	:= "SELECT NSU.NSU_FIMVGN DtFimVig, NSU.NSU_DCAREN DtCaren"
cQuery	+= "  FROM "+RetSqlName("NSU")+" NSU"
cQuery	+= " WHERE NSU.NSU_FILIAL = '"+ FwxFilial("NSU",cFilAnt) +"'"
cQuery	+= "   AND NSU.NSU_CFORNE = '"+ FwFldGet('NUQ_CCORRE') +"'"
cQuery	+= "   AND NSU.NSU_INSTAN = '"+ FwFldGet('NUQ_INSTAN') +"'"
cQuery	+= "   AND NSU.D_E_L_E_T_ = ' '"

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

(cAlias)->( dbSelectArea( cAlias ) )
(cAlias)->( dbGoTop() )

While !(cAlias)->( EOF() )
	If Empty((cAlias)->DtFimVig) .Or. dTos(Date()) < (cAlias)->DtFimVig .Or. dTos(Date()) < (cAlias)->DtCaren
		lRet := .F.
		//MsgInfo(STR0103)//"Há Contrato de Correspondente em vigência para a instância deletada."
		JurMsgErro(STR0103)//"Há Contrato de Correspondente em vigência para a instância deletada."

		Exit
	EndIf
	(cAlias)->( dbSkip() )
End

(cAlias)->(dbCloseArea())
RestArea (aArea)

return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095DTENT()
Valida Data de Entrada(NSZ_DTENTR)

@Return lRet
@author Tiago Martins
@since 27/12/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095DTENT()
Local lRet:= .T.

	If lRet:= FwFldGet('NSZ_DTENTR') > DATE()
	     JurMsgErro(STR0104) //"Data não pode ser futura"
	EndIf

Return !lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuFatura(oView,lChgAll)
Monta o menu de opções de Faturamento.

@author Tiago Martins
@since 23/01/12
@version 1.0
/*/
//-------------------------------------------------------------------
Function MenuFatura(oView,lChgAll)
Local oModelSAVE
Local oMenuFat
Local oMenuItem	 := {}
Local CoordXFat	 := 700
Default lChgAll		:= .T.
MENU oMenuFat POPUP

aAdd( oMenuItem, MenuAddItem( STR0105,,, .T.,,,, oMenuFat, { | | oModelSAVE := FWModelActive(), JURA096(FwFldGet('NSZ_CCLIEN'),;
		FwFldGet('NSZ_LCLIEN'),FwFldGet('NSZ_NUMCAS'),lChgAll), FWModelActive(oModelSAVE) },,,,, { || .F. } ) )
aAdd( oMenuItem, MenuAddItem( STR0106,,, .T.,,,, oMenuFat, { | | oModelSAVE := FWModelActive(), JURA027(FwFldGet('NSZ_CCLIEN'),;
		FwFldGet('NSZ_LCLIEN'),FwFldGet('NSZ_NUMCAS'),lChgAll), FWModelActive(oModelSAVE) },,,,, { || .T. } ) )
aAdd( oMenuItem, MenuAddItem( STR0109,,, .T.,,,, oMenuFat, { | | oModelSAVE := FWModelActive(), JURA109(FwFldGet('NSZ_CCLIEN'),;
		FwFldGet('NSZ_LCLIEN'),FwFldGet('NSZ_NUMCAS'),lChgAll), FWModelActive(oModelSAVE) },,,,, { || .T. } ) )

ENDMENU
ACTIVATE POPUP oMenuFat AT CoordXAnex(), CoordY()

Return .F.
//-------------------------------------------------------------------
/*/{Protheus.doc} J095RetRecno
Retorna o Recno para que seja feita a rotina de anexos

@author Jorge Luis Branco Martins Junior
@since 23/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J095RetRecno(cCod, cCajuri)
	POSICIONE('NUQ',5,XFILIAL('NUQ')+FwfldGet(cCajuri)+FwfldGet(cCod),'NUQ_CAJURI+NUQ_COD')
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J095RetSig
Retorna a Sigla para que seja feita a rotina de anexos

@author Jorge Luis Branco Martins Junior
@since 23/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J095RetSig()
Local cQuery    := ""
Local aArea    	:= GetArea()
Local cResQRY  	:= GetNextAlias()
Local cRet

	cQuery := "SELECT RD0_CODIGO COD FROM " + RetSqlName("RD0") + CRLF
	cQuery += "WHERE RD0_USER = '" + __cUserID + "'" + CRLF

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)

 	cRet := (cResQRY)->COD

  dbSelectArea(cResQRY)
  (cResQRY)->( dbcloseArea() )

 	RestArea( aArea )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095GRCLI
Filtra a consulta de grupo de clientes conforme grupo ou restrição
Uso no cadastro de Processo.

@Return lRet	.T./.F. As informações são válidas ou não
@sample
@author Jorge Luis Branco Martins Junior
@since 15/10/12
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095GRCLI()
Local aArea   	:= GetArea()
Local aAreaSA1	:= SA1->(GetArea())
Local aAreaACY	:= ACY->(GetArea())
Local lRet    	:= .F.
Local aSearch 	:= {{'ACY_GRPVEN',1},{'ACY_DESCRI',3}}
Local aCampos 	:= {'ACY_GRPVEN','ACY_DESCRI'}
Local aFiltro 	:= {}
Local aRestr  	:= {}
Local cRetFim 	:= ""
Local cRet    	:= ""
Local nPos    	:= 0
Local nI      	:= 0
Local cSQL			:= ""
Local aTemp 		:= {}
Local TABLANC 	:= ""
Local aFields		:= {}
Local aOrder  	:= {}
Local aFldsFilt := {}
Local cCond			:= ""
Local lCond			:= .T.

Default lNY2InDic:= FWAliasInDic("NY2")

If IsPesquisa()

	aRestr:= JA162RstUs()

		If !Empty(aRestr)
		If ('CLIENTES' $ cGrpRest)
			DbSelectArea("NWO")
			NWO->(DbSetOrder(2))
			NWO->(DbGoTop())
			For nI := 1 to LEN(aRestr)
				If NWO->(DbSeek(xFilial("NWO")+aRestr[nI][2]+aRestr[nI][3]))
					DbSelectArea("SA1")
					SA1->(DbSetOrder(1))
					If SA1->(DbSeek(xFilial("SA1")+NWO->NWO_CCLIEN+NWO->NWO_CLOJA ))
						If !Empty(AllTrim(SA1->A1_GRPVEN)) .And. lCond
				    	cCond += " NWO.NWO_CCONF = '" + aRestr[1][1] + "' AND "
				    	lCond := .F.
						EndIf
					EndIf
				EndIf
	  	Next
    EndIf
		If Empty(Alltrim(cCond))
			cCond += " NWO.NWO_CCONF = '0' AND "
		EndIf

		cSQL := "	SELECT ACY.ACY_GRPVEN GRP, ACY.ACY_DESCRI DESCRI, ACY.R_E_C_N_O_ RECNOLAN " + CRLF
		cSQL += 	" FROM " + RetSqlName("ACY") + " ACY " + CRLF

		If 'CORRESPONDENTES' $ cGrpRest

			cSQL += " INNER JOIN " + RetSqlName("SA1") + " SA1 ON (SA1.A1_FILIAL = '"+xFilial("SA1")+"' AND "+ CRLF
			cSQL += 	" SA1.A1_GRPVEN = ACY.ACY_GRPVEN AND " + CRLF
			cSQL +=   " SA1.D_E_L_E_T_ = ' ') " + CRLF

			cSQL += " INNER JOIN " + RetSqlName("NSZ") + " NSZ ON (NSZ.NSZ_FILIAL = '"+xFilial("NSZ")+"' AND "+ CRLF
			cSQL += 	" NSZ.NSZ_CCLIEN = SA1.A1_COD AND " + CRLF
			cSQL +=   " NSZ.NSZ_LCLIEN = SA1.A1_LOJA AND " + CRLF
			cSQL +=   " NSZ.NSZ_CGRCLI = SA1.A1_GRPVEN AND " + CRLF
			cSQL += 	" NSZ.NSZ_TIPOAS IN (" + JurSetTAS(.F.) + ") AND" + CRLF
			cSQL +=   " NSZ.D_E_L_E_T_ = ' ') " + CRLF

			cSQL += " LEFT JOIN " + RetSqlName("NUQ") + " NUQ ON (NUQ.NUQ_FILIAL = '"+xFilial("NUQ")+"' AND "+ CRLF
			cSQL += 	" NUQ.NUQ_CAJURI = NSZ.NSZ_COD AND " + CRLF
			cSQL +=   "	NUQ.NUQ_INSATU = '1' AND " + CRLF
			cSQL +=   "	NUQ.D_E_L_E_T_ = ' ') " + CRLF

			cSQL += "	INNER JOIN " + RetSqlName("NVK") + " NVK ON (NVK.NVK_FILIAL = '"+xFilial("NVK")+"' AND "+ CRLF
			cSQL +=   " NVK.NVK_CUSER = '"+__CUSERID+"' AND "+ CRLF
			cSQL +=   " NVK.NVK_CCORR = NUQ.NUQ_CCORRE AND "+ CRLF
			cSQL +=   " NVK.NVK_CLOJA = NUQ.NUQ_LCORRE AND "+ CRLF
			cSQL +=   " NVK.NVK_COD   = '" + aRestr[1][1] + "' AND "+ CRLF
			cSQL +=   " NVK.D_E_L_E_T_ = ' ') "+ CRLF

			cSQL += " UNION " + CRLF

			cSQL += "	SELECT ACY.ACY_GRPVEN GRP, ACY.ACY_DESCRI DESCRI, ACY.R_E_C_N_O_ RECNOLAN " + CRLF
			cSQL += 	" FROM " + RetSqlName("ACY") + " ACY " + CRLF

			cSQL += " INNER JOIN " + RetSqlName("SA1") + " SA1 ON (SA1.A1_FILIAL = '"+xFilial("SA1")+"' AND "+ CRLF
			cSQL += 	" SA1.A1_GRPVEN = ACY.ACY_GRPVEN AND " + CRLF
			cSQL +=   " SA1.D_E_L_E_T_ = ' ') " + CRLF

			cSQL += " INNER JOIN " + RetSqlName("NSZ") + " NSZ ON (NSZ.NSZ_FILIAL = '"+xFilial("NSZ")+"' AND "+ CRLF
			cSQL += 	" NSZ.NSZ_CCLIEN = SA1.A1_COD AND " + CRLF
			cSQL +=   " NSZ.NSZ_LCLIEN = SA1.A1_LOJA AND " + CRLF
			cSQL +=   " NSZ.NSZ_CGRCLI = SA1.A1_GRPVEN AND " + CRLF
			cSQL += 	" NSZ.NSZ_TIPOAS IN (" + JurSetTAS(.F.) + ") AND" + CRLF
			cSQL +=   " NSZ.D_E_L_E_T_ = ' ') " + CRLF

		  cSQL += "	INNER JOIN " + RetSqlName("NVK") + " NVK ON (NVK.NVK_FILIAL = '"+xFilial("NVK")+"' AND "+ CRLF
			cSQL +=   " NVK.NVK_CUSER = '"+__CUSERID+"' AND "+ CRLF
			cSQL +=   " NVK.NVK_CCORR = NSZ.NSZ_CCORRE AND "+ CRLF
			cSQL +=   " NVK.NVK_CLOJA = NSZ.NSZ_LCORRE AND "+ CRLF
			cSQL +=   " NVK.NVK_COD   = '" + aRestr[1][1] + "' AND "+ CRLF
			cSQL +=   " NVK.D_E_L_E_T_ = ' ') "+ CRLF


		ElseIf 'CLIENTES' $ cGrpRest

			cSQL += " INNER JOIN " + RetSqlName("SA1") + " SA1 ON (SA1.A1_FILIAL = '"+xFilial("SA1")+"' AND "+ CRLF
			cSQL += 	" SA1.A1_GRPVEN = ACY.ACY_GRPVEN AND " + CRLF
			cSQL +=   " SA1.D_E_L_E_T_ = ' ') " + CRLF

			cSQL += " INNER JOIN " + RetSqlName("NWO") + " NWO ON (NWO.NWO_FILIAL = '"+xFilial("NWO")+"' AND "+ CRLF
			cSQL +=   cCond
			cSQL +=   " NWO.NWO_CCLIEN = SA1.A1_COD AND "+ CRLF
			cSQL +=   " NWO.NWO_CLOJA = SA1.A1_LOJA AND "+ CRLF
			cSQL +=   " NWO.D_E_L_E_T_ = ' ') "+ CRLF

			cSQL += "	WHERE ACY.ACY_FILIAL = '"+xFilial("ACY")+"'"+ CRLF
			cSQL +=   " AND ACY.D_E_L_E_T_ = ' ' "+ CRLF

			If lNY2InDic

				cSQL += " UNION " + CRLF

				cSQL += "	SELECT ACY.ACY_GRPVEN GRP, ACY.ACY_DESCRI DESCRI, ACY.R_E_C_N_O_ RECNOLAN " + CRLF
				cSQL += 	" FROM " + RetSqlName("ACY") + " ACY " + CRLF

				cSQL += "	INNER JOIN " + RetSqlName("NY2") + " NY2 ON (NY2.NY2_FILIAL = '"+xFilial("NY2")+"' AND "+ CRLF
				cSQL += " NY2.NY2_CCONF = '" + aRestr[1][1] + "' AND " + CRLF
				cSQL += " NY2.NY2_CGRUP = ACY.ACY_GRPVEN AND "+ CRLF
				cSQL += " NY2.D_E_L_E_T_ = ' ') "+ CRLF

				cSQL += "	WHERE ACY.ACY_FILIAL = '"+xFilial("ACY")+"'"+ CRLF
				cSQL +=   " AND ACY.D_E_L_E_T_ = ' ' "+ CRLF

			Endif

		EndIf

		cSQL += "	GROUP BY ACY.ACY_GRPVEN, ACY.ACY_DESCRI, ACY.R_E_C_N_O_  " + CRLF

		cSQL := ChangeQuery(cSQL, .F.)

		nPos   := Len(AllTrim(cRet))
		cRetFim:= SUBSTRING(cRet,1,nPos-4)

		aTemp 		:= JATabFilt('ACY', cSQL)
		TABLANC 	:= aTemp[1]
		aFields		:= aTemp[2]
		aOrder  	:= aTemp[3]
		aFldsFilt := aTemp[4]

		RestArea( aArea )
		RestArea(aAreaSA1)
		RestArea(aAreaACY)

		dbSelectArea(TABLANC)
		If JurF3Tab( aSearch, TABLANC, {}, aCampos, 'JURA148')
			dbSelectArea("ACY")
			ACY->( dbSetOrder(1) )
			ACY->( dbSeek( xFilial( 'ACY' ) + (TABLANC)->ACY_GRPVEN ) )
			lRet := .T.
		EndIf

		//Apaga a Tabela temporária
		( TABLANC )->( dbCloseArea() )
		FErase( TABLANC + IndexExt() )
		FErase( TABLANC + GetDBExtension() )
		//    EndIf

	Else

		aAdd( aFiltro, {!Empty(cRetFim) , 'A', 'Filtro', cRetFim} )

		If JurF3Tab( aSearch, 'ACY', aFiltro, aCampos, 'JURA148')
			lRet := .T.
		EndIf

	EndIf

Else
	//oModel  := FWModelActive()
	//If !Empty(oModel:GetValue('NSZMASTER','NSZ_CGRCLI'))
	//	cRetFim := "ACY_GRPVEN == '"+oModel:GetValue('NSZMASTER','NSZ_CGRCLI')+"'"
	//endif

	/* Filtro
	[1] Condição para adicionar o filtro ou não
	[2] Tipo = A(Comando ADVPL) / S(Comando SQL)
	[3] Titulo do filtro
	[4] Comando
	[5] Tabela para filtro relacional (apenas para comando SQL)
	*/
	aAdd( aFiltro, {!Empty(cRetFim) , 'A', 'Filtro', cRetFim} )

	If JurF3Tab( aSearch, 'ACY', aFiltro, aCampos, 'JURA148')
		lRet := .T.
	EndIf

EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA055NSW
Filtra consulta padrão de subclasse por classe
@Return cRet	 	Comando para filtro
@#JA055NSW()
@author Juliana Iwayama Velho
@since 23/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095NSW()
Local lRet := .F.
	If IsPesquisa()
		lRet := (NSW->NSW_CCLASS == M->NSZ_CCLASS)
	ElseIf !Empty(FwFldGet('NSZ_CCLASS'))
		lRet := (NSW->NSW_CCLASS == FwFldGet('NSZ_CCLASS'))
	EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095NSWOK
Valida se o campo de subclasse está vinculado ao classe
@Return lRet	 	.T./.F. As informações são válidas ou não
@sample
@author Juliana Iwayama Velho
@since 23/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095NSWOK()
Local lRet     := .F.
Local aArea    := GetArea()
Local aAreaNSW := NSW->( GetArea() )
Local oModel   := FWModelActive()
Local cClasse  := oModel:GetValue("NSZMASTER","NSZ_CCLASS")
Local cSubClas := oModel:GetValue("NSZMASTER","NSZ_CSUBCL")

If !Empty(cSubClas)

	NSW->( dbSetOrder( 1 ) )
	NSW->( dbSeek( xFilial( 'NSW' ) + cSubClas ) )

	While !NSW->( EOF() ) .AND. xFilial( 'NSW' ) + cSubClas == NSW->NSW_FILIAL + NSW->NSW_COD
		If cClasse == NSW->NSW_CCLASS
			lRet := .T.
		Endif
		NSW->( dbSkip() )
	End

	If !lRet
		//JurMsgErro(STR0126+RetTitle("NSZ_CSUBCL"))
		JurMsgErro(STR0126+RetTitle("NSZ_CSUBCL"))
		lRet := .F.
	EndIf

EndIf

RestArea( aAreaNSW )
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095VCAPT
Validação o preenchimento dos campos de valor capital
@Return lRet	 	.T./.F. As informações são válidas ou não
@author Juliana Iwayama Velho
@since 24/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095VCAPT()
Local lRet     := .T.
Local aArea    := GetArea()

If (!Empty(FwFldGet('NSZ_DTCAPI')) .Or. !Empty(FwFldGet('NSZ_CMOCAP')) .Or. !Empty(FwFldGet('NSZ_VLCAPI')) .Or. !Empty(FwFldGet('NSZ_VLACAO'))) .And.;
	!(!Empty(FwFldGet('NSZ_DTCAPI')) .And. !Empty(FwFldGet('NSZ_CMOCAP')) .And. !Empty(FwFldGet('NSZ_VLCAPI')) .And. !Empty(FwFldGet('NSZ_VLACAO')))
	JurMsgErro(STR0127)
	lRet:= .F.
Else
	lRet := JurVinMoe(FwFldGet('NSZ_DTCAPI'), FwFldGet('NSZ_CMOCAP'))
EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095Relac
Validação dos Assuntos Juridicos acessíveis pelo usuário, independente
da pesquisa selecionada no momento
@Return lRet	 	.T./.F. As informações são válidas ou não
@author Jorge Luis Branco Martins Junior
@since 30/10/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA095Relac(cCod)
Local aArea 	:= GetArea()
Local cRet		:= GetNextAlias()
Local cSQL	 	:= ''
Local cTipo 	:= ''
Local cFiltro := ''


	cSQL := " SELECT NVJ_CASJUR CAJUR FROM " + RetSqlName("NVJ") + " NVJ "
	cSQL += 	" INNER JOIN " + RetSqlName("NVK") + " NVK ON ( "
	cSQL += 		  	"	NVK.NVK_FILIAL = '" + xFilial("NVK") + "' AND "
	cSQL += 		  	"	NVK.NVK_CUSER = '" + cCod + "' AND "
	cSQL += 		  	"	NVK.NVK_CPESQ = NVJ.NVJ_CPESQ AND "
	cSQL += 		  	" NVK.D_E_L_E_T_ = ' ') "
	cSQL += 	" WHERE	NVJ.NVJ_FILIAL = '" + xFilial("NVJ") + "' AND "
	cSQL += 			 	" NVJ.D_E_L_E_T_ = ' ' "
	cSQL += 	" GROUP BY NVJ.NVJ_CASJUR "

	cSQL := ChangeQuery(cSQL)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL),cRet,.T.,.T.)

  If !(cRet)->( EOF() )
 		While !(cRet)->( EOF() )
			cTipo += "'" + (cRet)->CAJUR + "',"
			(cRet)->( dbSkip() )
		End
  EndIf

  nTam := Len(AllTrim(cTipo))

	If nTam > 0
		cFiltro := SubStr(AllTrim(cTipo),1,nTam-1)
	EndIf

  (cRet)->( dbcloseArea() )
	RestArea( aArea )

Return cFiltro

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095DTNXY
Validação da Data de Assinatura do Aditivo, para que não seja
anterior à data de assinatura do contrato, e o período entre
Início e Término da Vigência.

@Return lRet	 	.T./.F. As informações são válidas ou não
@author Jorge Luis Branco Martins Junior
@since 01/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095DTNXY(cDate)
Local aArea	:= GetArea()
Local lRet  := .T.

If !EMPTY(cDate)
	If !EMPTY(M->NSZ_DTADIT)
		If cDate < M->NSZ_DTADIT
			JurMsgErro(STR0146+RetTitle('NSZ_DTADIT'))//'Data não pode ser anterior à data de assinatura do contrato'
			lRet := .F.
		EndIf
	EndIf
EndIf

RestArea( aArea )
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095VlDt1
Validação de data, para que não seja maior que a atual

@param 	cDate  	Data a ser verificada
@param 	nPar  	nPar == 1 -> Data de Inicio da Vigencia - NSZ_DTINVI
                nPar == 2 -> Data de Fim da Vigencia    - NSZ_DTTMVI

@Return lRet	 	.T./.F. As informações são válidas ou não
@author Jorge Luis Branco Martins Junior
@since 05/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095VlDt1()
Local aArea 	:= GetArea()
Local lRet 		:= .T.
Local cDTIni	:= dTos(M->NSZ_DTINVI)
Local cDTFim	:= dTos(M->NSZ_DTTMVI)

	If !Empty(Alltrim(cDTIni)) .And. !Empty(Alltrim(cDTFim))
  	If cDTIni > cDTFim
  		JurMsgErro(STR0148)//'Data inicial da vigência não pode ser maior que a data final'
			lRet := .F.
		EndIf
	EndIf

RestArea( aArea )
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095VlDt2
Validação da Data de Assinatura do Aditivo, para que não seja
anterior à data de assinatura do contrato, e o período entre
Início e Término da Vigência.

@Return lRet	 	.T./.F. As informações são válidas ou não
@author Jorge Luis Branco Martins Junior
@since 05/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095VlDt2(oModel)
Local aArea		:= GetArea()
Local lRet			:= .T.
Local oModelNXY	:= oModel:GetModel("NXYDETAIL")
Local nLine		:= oModelNXY:nLine
Local nQtd 		:= oModelNXY:GetQtdLine()
Local nI			:= 0
Local lDt			:= !EMPTY(AllTrim(DToS(oModel:GetValue('NSZMASTER','NSZ_DTADIT'))))

For nI := 1 To nQtd
	oModelNXY:GoLine( nI )

	If lDt .And. !EMPTY(AllTrim(DToS(oModelNXY:GetValue('NXY_DTASSI'))))
		If oModel:GetValue('NSZMASTER','NSZ_DTADIT') > oModelNXY:GetValue('NXY_DTASSI')
			JurMsgErro(STR0151 + RetTitle('NXY_DTASSI') + STR0153 + RetTitle('NSZ_DTADIT') + STR0154 + oModelNXY:GetValue('NXY_COD') )
			lRet := .F.
			Exit
		Endif
	ElseIf lDt .And. EMPTY(AllTrim(DToS(oModelNXY:GetValue('NXY_DTASSI'))))
		JurMsgErro(STR0151 + RetTitle('NXY_DTASSI') + STR0155 + oModelNXY:GetValue('NXY_COD') + STR0156)
		lRet := .F.
		Exit
	ElseIf !lDt .And. !EMPTY(AllTrim(DToS(oModelNXY:GetValue('NXY_DTASSI'))))
		JurMsgErro(STR0152 + RetTitle('NSZ_DTADIT') + STR0157)
		lRet := .F.
		Exit
	EndIf
Next

oModelNXY:GoLine( nLine )

RestArea( aArea )
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LstSituac
Caso seja um processo tipo Contrato, o combo de situação aparece
com a situação 'Vigente' no lugar de 'Em Andamento'

@Return cRet  					Retorno..

@param 	TipoPesq  			Identificação do codigo de Assunto Juridico.
@param 	nOrigemChamada  Identifica de origem da função (01= Dicionario,  02= Ao carregar os campos na tela de pesquisa e 03= Ao carregar os processos no grid da tela de pesquisa)


@Return lRet	 	.T./.F. As informações são válidas ou não
@author Jorge Luis Branco Martins Junior
@since 05/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function LstSituac(cRet, TipoPesq, nOrigem, lTelaPes)
Local aArea 		 := GetArea()
Local nCont 		 :=0
Local aLstPesq :={}
Local cLstPesq :=""

Default cRet					:="C"
Default TipoPesq		:= ""
Default nOrigem			:= 1
Default lTelaPes  	:= .F.

	If !isInCallStack("JURA099")
		lTelaPes := IsPesquisa()
	EndIF


	If (TipoPesq == '' ) .Or. ValType(TipoPesq) == "A" // Se o parametro vier do tipo array
	 TipoPesq = AtoC(TipoPesq,',') // A variavel TipoPesq receberá uma string com todo o conteudo do array, separado por ','
	EndIF

	If lTelaPes
	  If Empty(TipoPesq)
			TipoPesq:= JA162Assun()
		EndIf
	Else
		TipoPesq:= NSZ->NSZ_TIPOAS
	Endif

  // Verifica qual é o item para ser adicionado na opções de escolha da Situação.
  // Se o tipo de assunto juridico for igual a Contratos (TipoPesq == "06"), deverá retornar "1=Vigente" como o primeiro elemento para o array.
  // Se houver mais de um tipo e nele conter Contratos (TipoPesq == "06"), deverá retornar "1=Andam./Vigente" como o primeiro elemento para o array.
  // Se houver um, ou mais, tipos de assuntos e forem diferentes de Contratos (TipoPesq != "06"), deverá retornar "1=Em Andamento".
	If "006" $ TipoPesq
		If (TipoPesq == "006")
			If !lTelaPes .Or. nOrigem != 02
				aAdd(aLstPesq,STR0158) //1=Vigente
			Else
				aAdd(aLstPesq,STR0164) //'1=Andam./Vigente'
			EndIf
		ElseIf (nOrigem == 02) .Or.(nOrigem == 01 .And. lTelaPes)
				aAdd(aLstPesq,STR0164) //'1=Andam./Vigente'
		Else
				aAdd(aLstPesq,STR0159) //1=Em Andamento
		EndIf
  Else
			aAdd(aLstPesq,STR0159) //1=Em Andamento
  EndIf

	aAdd(aLstPesq,STR0160)//2=Encerrado

	For nCont:=1 To Len(aLstPesq)
		cLstPesq+=aLstPesq[nCont]+";"
	Next
	cLstPesq:=Substr(cLstPesq,1,Len(cLstPesq)-1)

	if Empty(cLstPesq)
		cLstPesq = "1=ERRO na montagem;2=Verificar conteudo"
	EndIF

RestArea(aArea)

Return Iif(Upper(cRet)=="C",cLstPesq,aLstPesq)

//-------------------------------------------------------------------
/*/{Protheus.doc} J95AtSalJz
Atualização do campo de saldo em juízo da tela de processos

@author Juliana Iwayama Velho
@since 22/01/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function J95AtSalJz(oModel,oView)
Local aArea  := GetArea()
Local nValor := 0
Local dData  := ctod('')
Local aCampos:= {}
Local nOper  := oModel:GetOperation()

If nOper != 5 .and. nOper != 1
	aCampos := J98AtSalJz({{oModel:GetValue('NSZMASTER','NSZ_COD'),oModel:GetValue('NSZMASTER','NSZ_FILIAL')}})

	If Len(aCampos)	 > 0
		nValor:= aCampos[1][1]
		dData := aCampos[1][2]

	EndIf

	oModel:LoadValue('NSZMASTER','NSZ_SJUIZA',nValor)
	oModel:LoadValue('NSZMASTER','NSZ_DTUASJ',dData)

	If oView <> Nil
		oView:Refresh()
	EndIf
Endif

RestArea( aArea )

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} J95AtSaldB()
Atualização do campo de saldo em juízo da tela de processos antes de montar o modelo

@author Beatriz Gomes
@since 01/09/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function J95AtSalDb()
Local aArea  := GetArea()
Local aCampos := J98AtSalJz({{NSZ->NSZ_COD, NSZ->NSZ_FILIAL}})

If Len(aCampos)	 > 0
	Reclock('NSZ', .F.)
	NSZ->NSZ_SJUIZA := aCampos[1][1]
	NSZ->NSZ_DTUASJ := aCampos[1][2]
	NSZ->(MsUnlock())
	NSZ->(DbCommit())
EndIf

RestArea( aArea )

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J95AcesBtn
Verifica se o form principal não esta em modo de inclusão
@author Clóvis Eduardo Teixeira
@since 22/03/13
@version 1.0

@Replicado da V10 para a V11 por Rafael Rezende Costa

/*/
//-------------------------------------------------------------------
Static Function J95AcesBtn()
Local oModel := FWModelActive()
Local nOpc 	:= oModel:GetOperation()
Local lRet   := .T.

  If nOpc == 3
    lRet := .F.
    JurMsgErro(STR0163) //'Para acessar este cadastro é necessário salvar o registro atual.'
  Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA12L4OK
Valida se o campo de Localização de 4. Nivel está vinculado ao de
Localização de 3. Nivel
Uso no cadastro de Instância.

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Rafael Rezende Costa
@since 08/01/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95L4OK()
Local lRet     	:= .F.
Local aArea    	:= GetArea()
Local aAreaNY3 	:= NY3->( GetArea() )
Local oModel   	:= FWModelActive() 			//Retorna o modelo de dados que esteja ativa no momento
Local cLoc3N   	:= oModel:GetValue("NUQDETAIL","NUQ_CLOC3N")
Local cLoc4N   	:= oModel:GetValue("NUQDETAIL","NUQ_CLOC4N")

If !Empty(cLoc4N)

	NY3->( dbSetOrder( 1 ) )	// Chave Indice: NY3_FILIAL + NY3_COD

	If NY3->( dbSeek( xFilial( 'NY3' ) + cLoc4N ) ) = .t.

		While !NY3->( EOF() ) .AND. ( NY3->NY3_FILIAL + NY3->NY3_COD ) == ( xFilial( 'NY3' ) + cLoc4N )
			If cLoc3N == NY3->NY3_CLOC3N
				lRet := .T.
			Endif

			NY3->( dbSkip() )
		End
	Else
		lRet := .F.
	EndIf

	If !lRet
		JurMsgErro(STR0126 + RetTitle("NUQ_CLOC4N")) //"Campo invalido "
		lRet := .F.
	EndIf

EndIf


RestArea( aAreaNY3 )
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95NY3()
Filtra consulta padrão de localização de 4. nivel conforme localização de 3. nivel
Uso no cadastro de Instância.

@Return cRet	 	Comando para filtro
@#JURA95NY3()

@author Rafael Rezende Costa
@since 04/01/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95NY3()
Local aArea     	:= GetArea()
Local aSaveLines
Local oModel
Local oModelNUQ
Local c3Loc			:= ''
Local cRet 			:= "@#@#"

	If !IsPesquisa()
		oModel			:= FwModelActive()

		If (oModel:cId != 'JURA095')			// Se o Model que vier carregado for diferente do JURA095, carrega o Modelo correspondente do JURA095
			oModel		:= FWLoadModel( 'JURA095' )
			oModel:Activate()	// Ativa o model.

			oModelNUQ	:= oModel:GetModel( 'NUQDETAIL' )
			c3Loc 			:= oModel:GetValue('NUQDETAIL', 'NUQ_CLOC3N') // parametro para pesquisa
		EndIF

		aSaveLines	:= FWSaveRows()		// salva o contexto da linha em que esta posicionado.
	EndIf

	If Empty(Alltrim(c3Loc))
		c3Loc := M->NUQ_CLOC3N
	EndIf

	If !IsPesquisa() //.and. !IsInCallStack('JA095INC')
		If FwFldGet('NUQ_CLOC4N') == Nil .Or. Empty(FwFldGet('NUQ_CLOC3N'))
			cRet := "@#NY3->NY3_CLOC3N == '"+c3Loc+"'@#"
		Else
			cRet := "@#NY3->NY3_CLOC3N == '"+FwFldGet('NUQ_CLOC3N')+"'@#"
		EndIf
	Else

	EndIf

RestArea( aArea )
FWRestRows( aSaveLines )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95VNT9
Validação dos campos dos envolvidos
Uso no cadastro dos envolvidos.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author André Spirigoni Pinto
@since 24/06/13
@version 1.0
/*/
//-------------------------------------------------------------------

Function JURA95VNT9()
Local lRet       := .T.
Local aArea      := GetArea()
Local oModel     := FWModelActive()
Local oModelNT9  := oModel:GetModel('NT9DETAIL')
Local nCt        := 0
Local aDADOS     := ARRAY(6,2)
Local nTipo
Local lPrinci    := .F.


/*
Array que guardará quantidade de registros por pólo e quantidade de principais.
1=Polo Ativo;2=Polo Passivo;3=Terceiro Interessado;4=Sociedade Envolvida;5=Participacao Societaria;6=Administracao
*/

aDADOS := {{0,0},{0,0},{0,0},{0,0},{0,0},{0,0}}

//Preenche array
	For nCt := 1 To oModelNT9:GetQtdLine()

		if (!oModelNT9:IsDeleted(nCt))
			nTipo := Val(oModelNT9:GetValue('NT9_TIPOEN',nCt))
			aDADOS[nTipo][1]++

			If (oModelNT9:GetValue('NT9_PRINCI',nCt)=="1")
				aDADOS[nTipo][2]++
			Endif
		Endif

	End

	For nCt := 1 To len(aDADOS)
		//valida se tem mais de um principal
		If (lRet .And. aDADOS[nCt][2] > 1)
		    lPrinci := .T.
			lRet    := .F.
		Endif

		//valida se tem algum principal
		If (lRet .And. aDADOS[nCt][1] > 0 .And. aDADOS[nCt][2] == 0)
			lRet    := .F.
		Endif

	End

	If (!lRet)
	  IIF (lPrinci, JurMsgErro(STR0170), JurMsgErro(STR0250))

	Endif

	RestArea( aArea )


Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J95CmpNUZ

Verifica se o campo passado como parametro existe e, se existir, se esta
configurado na tabela NUZ vinculados a ele.

@Return lRet	 	.T./.F. Se o campo existir para o codigo de assunto juridico
								enviado como parametro.
@sample

@author Rafael Rezende Costa
@since 08/07/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function J95CmpNUZ(cCampo,cTpAssJur)
Local aArea 	  := GetArea()
Local cQuery		:= ''
Local cAliasQry := nil
local lRet := .F.

Default cCampo := ''
Default cTpAssJur := ''

	If (cCampo <> '' .And. cTpAssJur <> '')

		cQuery := "SELECT NUZ_CAMPO,NUZ_CTAJUR "
		cQuery += " FROM "+RetSqlName("NUZ")+" NUZ"
		cQuery += " WHERE NUZ_FILIAL = '" + xFilial( "NUZ" ) + "'"
		cQuery += " AND NUZ_CAMPO  = '" + cCampo +"'"
		cQuery += " AND NUZ_CTAJUR  = '" + cTpAssJur +"'"
		cQuery += " AND NUZ.D_E_L_E_T_ = ' '"

		cQuery := ChangeQuery(cQuery)
		cAliasQry := GetNextAlias()

		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cAliasQry, .T., .F. )

		IiF( Empty( (cAliasQry)->(NUZ_CTAJUR) ), lRet:= .F., lRet:=.T. 	 )

	  (cAliasQry)->(dbCloseArea())
	EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J095CliNUQ

Consulta padrao para cliente da unidade respeitando a restricao

@author Rodrigo Guerato
@since 31/07/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function J095CliNUQ()
Local aArea     := GetArea()
Local aAreaSA1  := SA1->(GetArea())
Local lRet      := .F.
Local aSearch   := {{'A1_COD',1},{'A1_NOME',2}}
Local aCampos   := {'A1_COD','A1_LOJA','A1_NOME'}
Local aFiltro   := {}
Local aRestr    := {}
Local cRetFim   := ""
Local cRet      := ""
Local nPos      := 0
Local cSQL		  := ""
Local aTemp 	  := {}
Local TABLANC   := ""
Local aFields	  := {}
Local aOrder	  := {}
Local aFldsFilt := {}
Local cUser	  := ''
Local cSqlUser  := ''
Local aCodsUser := {}
Local nI		  := 0
Local nY		  := 0
Local cTmpCod	  := ''
Local cTmpCli   := ''
Local cTmpLJ    := ''

Default lNY2InDic := FWAliasInDic("NY2")

	If IsPesquisa() .OR. IsInCallStack("JURA162")

		aRestr := JA162RstUs(oCmbConfig:cvalor)

		If !Empty(aRestr)

			cSQL := "	SELECT SA1.A1_COD, SA1.A1_LOJA, SA1.A1_NOME,  SA1.R_E_C_N_O_ RECNOLAN " + CRLF
			cSQL += 	" FROM " + RetSqlName("SA1") + " SA1 " + CRLF

			If 'CLIENTES' $ cGrpRest

				cSQL += "	INNER JOIN " + RetSqlName("NWO") + " NWO ON (NWO.NWO_FILIAL = '"+xFilial("NWO")+"' AND "+ CRLF
				cSQL +=                                              " NWO.NWO_CCONF = '" + aRestr[1][1] + "' AND " + CRLF
				cSQL +=                                              " NWO.NWO_CCLIEN = SA1.A1_COD AND "+ CRLF
				cSQL +=                                              " NWO.NWO_CLOJA = SA1.A1_LOJA AND "+ CRLF
				cSQL +=                                              " NWO.D_E_L_E_T_ = ' ') "+ CRLF

				cSQL += "	WHERE	SA1.A1_FILIAL = '"+xFilial("SA1")+"'"+ CRLF
				cSQL +=   " AND SA1.D_E_L_E_T_ = ' ' "+ CRLF

				If lNY2InDic

					cSQL += " UNION " + CRLF

					cSQL += "	SELECT SA1.A1_COD, SA1.A1_LOJA, SA1.A1_NOME,  SA1.R_E_C_N_O_ RECNOLAN " + CRLF
					cSQL += 	" FROM " + RetSqlName("SA1") + " SA1 " + CRLF

					cSQL +=        " INNER JOIN " + RetSqlName("NSZ") + " NSZ ON (NSZ.NSZ_FILIAL = '"+xFilial("NSZ")+"' AND "+ CRLF
					cSQL +=                                                     " NSZ.NSZ_CCLIEN = SA1.A1_COD AND " + CRLF
					cSQL +=                                                     " NSZ.NSZ_LCLIEN = SA1.A1_LOJA AND " + CRLF
					cSQL +=                                                     " NSZ.D_E_L_E_T_ = ' ') " + CRLF
					cSQL +=         " LEFT JOIN " + RetSqlName("NUQ") + " NUQ ON (NUQ.NUQ_FILIAL = '"+xFilial("NUQ")+"' AND "+ CRLF
					cSQL +=                                                     " NUQ.NUQ_CAJURI = NSZ.NSZ_COD AND " + CRLF
					cSQL +=                                                     "	NUQ.NUQ_INSATU = '1' AND " + CRLF
					cSQL +=                                                     "	NUQ.D_E_L_E_T_ = ' ') " + CRLF

					cSQL += "	INNER JOIN " + RetSqlName("NY2") + " NY2 ON (NY2.NY2_FILIAL = '"+xFilial("NY2")+"' AND "+ CRLF
					cSQL +=                                              " NY2.NY2_CCONF = '" + aRestr[1][1] + "' AND " + CRLF
					cSQL +=                                              " NY2.NY2_CGRUP = SA1.A1_GRPVEN AND "+ CRLF
					cSQL +=                                              " NY2.D_E_L_E_T_ = ' ') "+ CRLF

					cSQL += "	WHERE	SA1.A1_FILIAL = '"+xFilial("SA1")+"'"+ CRLF
					cSQL +=   " AND SA1.D_E_L_E_T_ = ' ' "+ CRLF

				Endif
			EndIf

			cSQL += "	GROUP BY SA1.A1_COD, SA1.A1_LOJA, SA1.A1_NOME, SA1.R_E_C_N_O_  " + CRLF

			cSQL := ChangeQuery(cSQL, .F.)

			nPos   := Len(AllTrim(cRet))
			cRetFim:= SUBSTRING(cRet,1,nPos-4)

			aTemp 		:=	JATabFilt('SA1', cSQL)
			TABLANC 	:= aTemp[1]
			aFields		:= aTemp[2]
			aOrder  	:= aTemp[3]
			aFldsFilt 	:= aTemp[4]

			RestArea( aArea )
			RestArea(aAreaSA1)

			dbSelectArea(TABLANC)
			If JurF3Tab( aSearch, TABLANC, {}, aCampos, 'JURA148')
				dbSelectArea("SA1")
				SA1->( dbSetOrder(1) )
				SA1->( dbSeek( xFilial( 'SA1' ) + (TABLANC)->A1_COD+(TABLANC)->A1_LOJA ) )
				lRet := .T.
			EndIf

			//Apaga a Tabela temporária
			( TABLANC )->( dbCloseArea() )
			FErase( TABLANC + IndexExt() )
			FErase( TABLANC + GetDBExtension() )

		Else
			cRetFim := "A1_FILIAL == '"+FwxFilial("SA1",cFilAnt)+"'"

			aAdd( aFiltro, {!Empty(cRetFim) , 'A', 'Filtro', cRetFim} )

			If JurF3Tab( aSearch, 'SA1', aFiltro, aCampos, 'JURA148')
				lRet := .T.
			EndIf

		EndIf

	Else
		oModel := FWModelActive()

		if !Empty(oModel:GetValue('NSZMASTER','NSZ_CGRCLI'))
			cRetFim := "A1_GRPVEN == '"+oModel:GetValue('NSZMASTER','NSZ_CGRCLI')+"'"
		endif

		// Se o usuario conter o grupo de Cliente, deverá carregar os codigos de clientes já configurados.
		IF 'CLIENTES' $ cGrpRest
			aCodsUser := JurCodRst()

			cRetFim := ''
			For nI := 1 TO LEN(aCodsUser)
				aCods:= JurCdCliRst(aCodsUser[nI][1])

				For nY:= 1 to LEN(aCods)
					cRetFim += "A1_COD == '"+aCods[nY][1]+"'.AND.A1_LOJA=='"+aCods[nY][2]+"'"
					cRetFim += " .OR. "
				Next nY
			Next nI
			cRetFim:= LEFT(cRetFim , RAT(' .OR. ',cRetFim)-1 )
		EndIF

		/* Filtro
			[1] Condição para adicionar o filtro ou não
			[2] Tipo = A(Comando ADVPL) / S(Comando SQL)
			[3] Titulo do filtro
			[4] Comando
			[5] Tabela para filtro relacional (apenas para comando SQL)
		*/
		aAdd( aFiltro, {!Empty(cRetFim) , 'A', 'Filtro', cRetFim} )

		If JurF3Tab( aSearch, 'SA1', aFiltro, aCampos, 'JURA148')
			lRet := .T.
		EndIf

	EndIf

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} J095VLDNUQ
Validação dos campo de Grupo, Cliente para unidade
Verifica se o Cliente, Loja, pertence ao grupo selecionado

@Return lRet	.T./.F. As informações são válidas ou não
@sample
@author Rodrigo Guerato
@since 31/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function J095VLDNUQ()
Local oM     := FWModelActive()
Local lRet   := .T.
Local cGrupo := ''

If (oM:cId == 'JURA095') .And. !Empty(oM:GetValue('NSZMASTER','NSZ_CGRCLI'))

	cGrupo := JurGetDados('SA1', 1, xFilial('SA1') + oM:GetValue('NUQDETAIL','NUQ_CCLIEN') + oM:GetValue('NUQDETAIL','NUQ_LCLIEN'), 'A1_GRPVEN')
	If cGrupo <> oM:GetValue('NSZMASTER','NSZ_CGRCLI')
		JurMsgErro(STR0038)
		lRet := .F.
	EndIf

EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J095VLDTSC

Valida os Campos de Tipo de Sociedade para o perfil societario

@Return lRet	.T./.F. As informações são válidas ou não
@sample
@author Rodrigo Guerato
@since 06/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function J095VLDTSC(cTab)
Local lRet     := .T.
Local oModel   := FWModelActive()
Local oMdlNSZ  := oModel:GetModel("NSZMASTER")
Local oMdlNUQ
Local oMdlNYJ
Local nX       := 0
Local aArea    := GetArea()
Local aAreaNSZ := NSZ->( GetArea() )
Local aAreaNUQ
Local aAreaNYJ
Local lNYJ     := (cTab == 'NYJ')

If lNYJ
	oMdlNYJ  := oModel:GetModel("NYJDETAIL")
	aAreaNYJ := NYJ->( GetArea() )
Else
	oMdlNUQ  := oModel:GetModel("NUQDETAIL")
	aAreaNUQ := NUQ->( GetArea() )
EndIf

	//Valida a NSZ
	If NSZ->( FieldPos("NSZ_CTPSOC") > 0 ) .and. Empty( oMdlNSZ:GetValue("NSZ_CTPSOC") )
		JurMsgErro(STR0181)
		lRet := .F.
	Endif

	If lNYJ
		If lRet .and.( NYJ->( FieldPos("NYJ_CTPSOC")) > 0 )
			For nX := 1 to oMdlNYJ:GetQtdLine()
				If !oMdlNYJ:IsDeleted( nX )
					If Empty( oMdlNYJ:GetValue("NYJ_CTPSOC", nX) )
						JurMsgErro(STR0181)
						lRet := .F.
						Exit
					EndIf
				EndIf
			Next nX
		EndIf
	Else
		If lRet .and.( NUQ->( FieldPos("NUQ_CTPSOC")) > 0 )
			For nX := 1 to oMdlNUQ:GetQtdLine()
				If !oMdlNUQ:IsDeleted( nX )
					If Empty( oMdlNUQ:GetValue("NUQ_CTPSOC", nX) )
						JurMsgErro(STR0181)
						lRet := .F.
						Exit
					Endif
				Endif
			Next nX
		EndIf
	EndIf

RestArea( aArea )
NSZ->( RestArea( aAreaNSZ ) )
If lNYJ
	NYJ->( RestArea( aAreaNYJ ) )
Else
	NUQ->( RestArea( aAreaNUQ ) )
EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J95VNivel

Verifica se o codigo passado como parametro esta
contem algum registro para o proximo nível.

@Return lRet	.T./.F. As informações são válidas ou não

@author Rafael Rezende Costa
@since 19/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function J95VNivel(cOrigem)
Local lRet	      := .T.
Local aArea 	 		:= GetArea()
Local oModel	 		:= FWModelActive()
Local aCodsN 		:= {}
Local cSQL 			:= ''
Local cInstan
Local c1Loc	  	:= ''
Local c2Loc	  	:= ''
Local c3Loc	  	:= ''

Default cOrigem := ''

	IF (oModel:cId == 'JURA095').And.!Empty(cOrigem)
		cInstan := oModel:GetValue("NUQDETAIL", "NUQ_INSTAN")

		Do Case
			Case cOrigem == 'CLOC2N'
				c1Loc	 := oModel:GetValue("NUQDETAIL", "NUQ_CCOMAR")

				If !EMPTY(c1Loc)
					cSQL  	:= "SELECT NQC.NQC_COD FROM " + RetSqlName("NQC") + " NQC"
					cSQL    += " WHERE NQC_FILIAL = '" + xFilial( "NQC" ) + "'"
					cSQL    += " AND NQC.D_E_L_E_T_ = ' ' AND NQC.NQC_CCOMAR = '" + c1Loc + "'"
					cSQL    += " AND NQC.NQC_INSTAN = '" + cInstan + "'"

					aCodsN := JurSQL(cSQL, "NQC_COD")

					If Len(aCodsN) < 1
						lRet := .F.
					EndIf
				Else
					lRet := .F.
				EndIf

			Case cOrigem == 'CLOC3N'
				c2Loc	 := oModel:GetValue("NUQDETAIL", "NUQ_CLOC2N")

				If !EMPTY(c2Loc)
					cSQL  	:= "SELECT NQE.NQE_COD FROM " + RetSqlName("NQE") + " NQE"
					cSQL    += " WHERE NQE_FILIAL = '" + xFilial( "NQE" ) + "'"
					cSQL    += " AND NQE.D_E_L_E_T_ = ' ' AND NQE_CLOC2N = '" + c2Loc + "'"

					aCodsN := JurSQL(cSQL, "NQE_COD")

					If Len(aCodsN) < 1
						lRet := .F.
					EndIF
				Else
					lRet := .F.
				EndIf

			Case cOrigem == 'CLOC4N'
				c3Loc	 := oModel:GetValue("NUQDETAIL", "NUQ_CLOC3N")

				If !EMPTY(c3Loc)
					cSQL  	:= "SELECT NY3.NY3_COD FROM " + RetSqlName("NY3") + " NY3"
					cSQL    += " WHERE NY3_FILIAL = '" + xFilial( "NY3" ) + "'"
					cSQL    += " AND NY3.D_E_L_E_T_ = ' ' AND NY3_CLOC3N = '" + c3Loc + "'"

					aCodsN := JurSQL(cSQL, "NY3_COD")

					If Len(aCodsN) < 1
						lRet := .F.
					EndIf
				Else
				 lRet := .F.
				EndIf

		EndCase

	EndIf

	RestArea( aArea )
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA95VA2NSZ
Função utilizada para validar o correspondente preenchido no campo
NSZ_CCORRE ou NUQ_CCORRE

@Return lRet	 	Retorna se o corresp está dentro da restrição ou não.

@author André Spirigoni Pinto

@since 27/08/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA95VA2NSZ(cCodSa2)
Local lRet     := .F.
Local nI
Local aArea    := GetArea()
Local aRestr   := {}
Local cGrpRest := JurGrpRest()

If 'CORRESPONDENTES' $ cGrpRest
	aRestr:= JA162RstUs()

	For nI := 1 to LEN(aRestr)
		If (aRestr[nI][2] == cCodSa2)
			lRet := .T.
			Exit
		Endif
	Next
Else
	//se não for do grupo correspondentes, retorna .T.
	lRet := .T.
EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095CMT
Funcao para gravar os dados do Modelo

@Param oExp1: Model de dados ativo
@author Rodrigo Guerato
@since 29/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095CMT( oModel )
Local aArea    := GetArea()
Local aAreaNSZ := NSZ->( GetArea() )
Local aAreaNUQ := NUQ->( GetArea() )
Local aAreaNT9 := NT9->( GetArea() )
Local nOpc     := oModel:GetOperation()
Local lReturn  := .T.

	//Realiza a Gravaca do Model
	FwFormCommit( oModel )

	//Realiza as opreracoes retiradas do TudoOK
	If ( nOpc == MODEL_OPERATION_INSERT ) .OR. ( nOpc == MODEL_OPERATION_UPDATE )
		If oModel:GetValue("NSZMASTER", "NSZ_SITUAC") == "2" //Somente nos casos de encerramento
		 	If SuperGetMV('MV_JENCINC',.F.,'2') == '1' //Encerramento automatico de incidentes
		 	  lReturn := JA095Ini(oModel:GetValue('NSZMASTER','NSZ_COD'))
		 	Endif

			If lReturn .And. SuperGetMV('MV_JENCAUT',.F.,'2') == '1' //Encerramento automático de caso
			  lReturn := JA095EncAut(oModel)
			Endif
		Endif
	Endif

	//********************************************************
	//Rotina para exibição de mensagem de alteração no Model
	//********************************************************
	If lReturn .And. nOpc == MODEL_OPERATION_UPDATE .And. oModel:lModify .and. !IsInCallStack('JURA063')
		MsgAlert(STR0135, STR0004 ) //'Alteração realizada com sucesso!' ## 'Alterar'
	Endif

	//<- Se na pilha de chamada conter as funcoes de Inclusão (pela tela de vinculo de processos) e  a
	//<- função de vinculo do processo grava na variavel stack o conteudo do novo Cajuri, para ser
	//<- usado como parametro na função 'VincProc' ->
	If IsInCallStack("JA095INC")
		cCajVinc := oModel:GetValue('NSZMASTER','NSZ_COD')
	EndIF

	RestArea( aArea )
	NSZ->( RestArea( aAreaNSZ ) )
	NUQ->( RestArea( aAreaNUQ ) )
	NT9->( RestArea( aAreaNT9 ) )
Return lReturn

//-------------------------------------------------------------------
/*/{Protheus.doc} J95Uf
Funcao para validar os codigos de municipios em relação ao estado
nas abas de Detalhe e Instâncias do Processo.

@Param cOrimge:Indica o nome da origem da chamada.
				Exemplo:
				 'NSZMASTER' -> validar a aba de Detalhes
				 'NUQDETAIL' -> Validar a aba de Instancias / Unidades
@author Rafael Rezende Costa
@since 05/11/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function J95UF( cOrigem )
Local lRet		:= .T.
Local cMun		:= ""
Local cEst		:= ""
Local oModel  := FWModelActive()

Default cOrigem = ''

If oModel <> NIL .AND. cOrigem <> ''
	Do Case

	//<- Detalhes do Processo ->
	Case cOrigem == 'NSZMASTER'

		IF oModel:GetModel('NSZMASTER'):HasField('NSZ_ESTADO') .And. oModel:GetModel('NSZMASTER'):HasField('NSZ_CMUNIC')
			cMun := oModel:GetModel('NSZMASTER'):GetValue('NSZ_CMUNIC')
			cEst := oModel:GetModel('NSZMASTER'):GetValue('NSZ_ESTADO')

			If EMPTY(cEst) .AND. !EMPTY(cMun)
				JurMsgErro(STR0192) // "Atenção: Para escolher/digitar o código do município é necessário que haja uma UF preenchida !"
				lRet := .F.
			Else
				If __ReadVar $ 'M->NSZ_ESTADO'
					lRet := ExistCpo("SX5","12"+cEst)
				ElseIf __ReadVar $ 'M->NSZ_CMUNIC'
					lRet := ExistCpo("CC2",cEst + ALLTRIM(cMun))
				EndIf

				If !Empty(cMun)
					DBSelectArea('CC2')
					(DbSetOrder(1)) 			//CC2_FILIAL+CC2_EST+CC2_CODMUN

					If !CC2->(DbSeek(xFilial("CC2")+cEst+cMun))
						JurMsgErro(STR0191) 	//"Atenção: O Código de municipio não é válido para esta UF !"
						lRet := .F.
					EndIf
				EndIf
			EndIf
		EndIF

	//<- Aba de Instância / Unidades ->
	Case cOrigem == 'NUQDETAIL'

		IF oModel:GetModel('NUQDETAIL'):HasField('NUQ_ESTADO') .And. oModel:GetModel('NUQDETAIL'):HasField('NUQ_CMUNIC')
			cMun := oModel:GetModel('NUQDETAIL'):GetValue('NUQ_CMUNIC')
			cEst := oModel:GetModel('NUQDETAIL'):GetValue('NUQ_ESTADO')

			If EMPTY(cEst) .AND. !EMPTY(cMun)
				JurMsgErro(STR0192)  // "Atenção: Para escolher/digitar o código do município é necessário que haja uma UF preenchida !"
				lRet := .F.
			Else
				If __ReadVar $ 'M->NUQ_ESTADO'
					lRet := ExistCpo("SX5","12"+cEst)
				ElseIf __ReadVar $ 'M->NUQ_CMUNIC'
					lRet := ExistCpo("CC2",cEst + cMun)
				EndIf

				If !Empty(cMun)
					DBSelectArea('CC2')
					(DbSetOrder(1)) 			//CC2_FILIAL+CC2_EST+CC2_CODMUN
					If !CC2->(DbSeek(xFilial("CC2")+cEst+cMun))
						JurMsgErro(STR0191) 						//JurMsgErro("Atenção: O Código de municipio não é válido para esta UF !")
						lRet := .F.
					EndIf
				EndIf

			EndIf
		EndIf
	EndCase
EndIF

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095TabAj
Retorna as tabelas que são usadas para o assunto jurídico.

Uso Geral.

@return cTabelas	    Tabelas

@author Jorge Luis Branco Martins Junior
@since 28/10/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA095TabAj(cAssJur)
Local cTabelas  := ""
Local aArea     := GetArea()
Local cAliasQry := GetNextAlias()

BeginSql Alias cAliasQry
		SELECT NYC_TABELA
		FROM %table:NYC% NYC
		WHERE NYC.NYC_CTPASJ = %Exp:cAssJur%
		AND NYC.NYC_FILIAL = %xFilial:NYC%
		AND NYC.%notDel%
EndSql

dbSelectArea(cAliasQry)
(cAliasQry)->(DbgoTop())

	While !(cAliasQry)->( EOF())

		cTabelas += "|"+(cAliasQry)->NYC_TABELA

		(cAliasQry)->( dbSkip() )

	EndDo

(cAliasQry)->(dbCloseArea())
RestArea(aArea)

Return cTabelas

//-------------------------------------------------------------------
/*/{Protheus.doc} J95CliCS()
Funcao para validar conteudo do cliente com as informações
sobre Caso Automatico

@author Rafael Rezende Costa
@since 12/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function J95CliCS()
Local aArea    := GetArea()
Local aAreaNUH := NUH->(GetArea())
Local lRet 	 := .T.
Local cMsgItem := ''
Local oModel   := FWModelActive()
Local cCliente := oModel:GetValue("NSZMASTER","NSZ_CCLIEN")
Local cLoja    := oModel:GetValue("NSZMASTER","NSZ_LCLIEN")
Local nOper    := oModel:GetOperation()
Local cIntegra := SuperGetMV("MV_JFTJURI",, "2" ) //Indica se ha Integracao entre SIGAJURI e SIGAPFS (1=Sim;2=Nao)


If nOper == 3 .AND. !Empty(cCliente).AND. !Empty(cLoja)

		DbSelectArea("NUH")
		NUH->(DbSetOrder(1))

		IF !( NUH-> ( DbSeek(xFilial("NUH") + cCliente + cLoja) ) ) //NUH_FILIAL+NUH_COD+NUH_LOJA

			lRet := .F.

			cMsgItem := STR0193+CRLF+CRLF  //"Atenção. Favor complementar as informações do cadastro de cliente para criar o processo. "
			cMsgItem +="  " + RetTitle("NUH_AJNV") +CRLF
			cMsgItem +="  " + RetTitle("NUH_DSPDIS")+CRLF
			cMsgItem +="  " + RetTitle("NUH_EMFAT")+CRLF
			cMsgItem +="  " + RetTitle("NUH_FPAGTO")+CRLF
			cMsgItem +="  " + RetTitle("NUH_SITCAD")+CRLF
			cMsgItem +="  " + RetTitle("NUH_SITCLI")+CRLF
			cMsgItem +="  " + RetTitle("NUH_ATIVO")+CRLF
			cMsgItem +="  " + RetTitle("NUH_PERFIL")+CRLF
			// STR0194 "No cadastro de Clientes."
			cMsgItem += CRLF + STR0194 +CRLF

			JurMsgErro(cMsgItem)
		ElseIf cIntegra == "1" .And. Empty(NUH->NUH_CTABH)
			lRet := .F.
			//"Parametro de integração JURI/PFS ativado!"+ CHR(13)+"Favor complementar o cadastro de cliente com " + "o código da tabela de honorarios !"
			JurMsgErro(STR0198+ CHR(13)+STR0199 + STR0200)
		EndIf
EndIF

RestArea(aAreaNUH)
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JCall100
Função que chama a JURA100.

@param 	cProcesso 	Código do Assunto Jurídico \r\n
@param  lPesq   	  .T. - Indica que a rotina foi chamada pela tela de
										Pesquisa(JURA100) ou
										.F. - Indica que a rotina foi chamada por dentro
										do Processo(JURA095) via ações relacionadas

@author André Spirigoni Pinto
@since 17/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function JCall100(cProcesso, lPesq, oModel095, aModel095, lChgAll, cBrwFilial)
Local cAceAnt  := AcBrowse
Local cFunName := FunName()

// JAX/Ernani: A linha abaixo serve liberar o acesso aos botões da Browse, para não manter a regra da tela JURA100 inserida no XNU.
AcBrowse := Replicate("x",10)
SetFunName( 'JURA100' ) // Isto serve para o filtro de tela ter sua própia configuração na JURA100

JURA100(cProcesso, lPesq, lChgAll, oModel095, aModel095, cBrwFilial)

SetFunName( cFunName )
AcBrowse := cAceAnt
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JCall098
Função que chama a JURA098.

@param 	cProcesso 	Código do Assunto Jurídico

@author André Spirigoni Pinto
@since 17/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function JCall098(cProcesso, lChgAll, cBrwFilial)
Local cAceAnt  := AcBrowse
Local cFunName := FunName()

// JAX/Ernani: A linha abaixo serve liberar o acesso aos botões da Browse, para não manter a regra da tela JURA100 inserida no XNU.
AcBrowse := Replicate("x",10)
SetFunName( 'JURA098' ) // Isto serve para o filtro de tela ter sua própia configuração na JURA098

JURA098(cProcesso, lChgAll, cBrwFilial)

SetFunName( cFunName )
AcBrowse := cAceAnt
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JCall106
Função que chama a JURA106.

@param 	cProcesso 	Código do Assunto Jurídico \r\n
@param  lPesq   	  .T. - Indica que a rotina foi chamada pela tela de
										Pesquisa(JURA106) ou
										.F. - Indica que a rotina foi chamada por dentro
										do Processo(JURA095) via ações relacionadas

@author André Spirigoni Pinto
@since 17/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function JCall106(cProcesso, lPesq, lChgAll, cBrwFilial)
Local cAceAnt  := AcBrowse
Local cFunName := FunName()

// JAX/Ernani: A linha abaixo serve liberar o acesso aos botões da Browse, para não manter a regra da tela JURA100 inserida no XNU.
AcBrowse := Replicate("x",10)
SetFunName( 'JURA106' ) // Isto serve para o filtro de tela ter sua própia configuração na JURA100

JURA106(cProcesso,lPesq, lChgAll, cBrwFilial)

SetFunName( cFunName )
AcBrowse := cAceAnt
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JCall124
Função que chama a JURA124.

@param 	cProcesso 	Código do Assunto Jurídico

@author André Spirigoni Pinto
@since 17/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function JCall124(cProcesso)
Local cAceAnt  := AcBrowse
Local cFunName := FunName()

// JAX/Ernani: A linha abaixo serve liberar o acesso aos botões da Browse, para não manter a regra da tela JURA100 inserida no XNU.
AcBrowse := Replicate("x",10)
SetFunName( 'JURA124' ) // Isto serve para o filtro de tela ter sua própia configuração na JURA098

JURA124(cProcesso)

SetFunName( cFunName )
AcBrowse := cAceAnt
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JCall094
Função que chama a JURA094.

@param 	cProcesso 	Código do Assunto Jurídico

@author André Spirigoni Pinto
@since 17/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function JCall094(cProcesso, oModel095, nAtualiza, lChgAll, cBrwFilial)
Local cAceAnt  := AcBrowse
Local cFunName := FunName()

// JAX/Ernani: A linha abaixo serve liberar o acesso aos botões da Browse, para não manter a regra da tela JURA100 inserida no XNU.
AcBrowse := Replicate("x",10)
SetFunName( 'JURA094' ) // Isto serve para o filtro de tela ter sua própia configuração na JURA094

If JURA094(cProcesso,oModel095, lChgAll, cBrwFilial)
	nAtualiza := 2  //Para confirmar no JURA100 que atualizou o registro.
EndIf

SetFunName( cFunName )
AcBrowse := cAceAnt
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JCall099
Função que chama a JURA099.

@param 	cProcesso 	Código do Assunto Jurídico

@author André Spirigoni Pinto
@since 17/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function JCall099(cProcesso, lChgAll, cBrwFilial)
Local cAceAnt  := AcBrowse
Local cFunName := FunName()

// JAX/Ernani: A linha abaixo serve liberar o acesso aos botões da Browse, para não manter a regra da tela JURA100 inserida no XNU.
AcBrowse := Replicate("x",10)
SetFunName( 'JURA099' ) // Isto serve para o filtro de tela ter sua própia configuração na JURA098

JURA099(cProcesso, lChgAll, cBrwFilial)

SetFunName( cFunName )
AcBrowse := cAceAnt
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JCall088
Função que chama a JURA088.

@param 	cProcesso 	Código do Assunto Jurídico

@author André Spirigoni Pinto
@since 17/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function JCall088(cProcesso, cInstancia, cCorresp, clCorresp , ljura132 , cTpCont , cReajustado, lChgAll, cBrwFilial)
Local cAceAnt  := AcBrowse
Local cFunName := FunName()

// JAX/Ernani: A linha abaixo serve liberar o acesso aos botões da Browse, para não manter a regra da tela JURA100 inserida no XNU.
AcBrowse := Replicate("x",10)
SetFunName( 'JURA088' ) // Isto serve para o filtro de tela ter sua própia configuração na JURA098

JURA088(cProcesso, cInstancia, cCorresp, clCorresp , ljura132 , cTpCont , cReajustado, lChgAll, cBrwFilial)

SetFunName( cFunName )
AcBrowse := cAceAnt
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J95TitCpo
Função que retorna o título do campo que esta na NUZ e caso não exista
título definido, ele pega o título do SX3.

@param 	cCampo Nome do campo completo
@param 	cTipoAJ Código do tipo de assunto jurídico

@return cTitulo Retorna o título do campo

@author André Spirigoni Pinto
@since 14/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function J95TitCpo (cCampo, cTipoAJ)
Local cTitulo := ''

//Busca na NUZ o título do campo
cTitulo := JurGetDados('NUZ', 1, xFilial('NUZ') + cTipoAJ + cCampo + Replicate(" ",10-len(cCampo)), 'NUZ_DESCPO')

//Caso não tenha título, usar o do dicionário.
If Empty(cTitulo)
	cTitulo := JA160X3Des(cCampo)
Endif

Return cTitulo

//-------------------------------------------------------------------
/*/{Protheus.doc} J95CdPrOr
Funcao para gerar o número do inicializ. padrão do campo NSZ_CPRORI.

@author Rafael Rezende Costa
@since 03/01/2014
@version 1.0s
/*/
//-------------------------------------------------------------------
Function J95CdPrOr()
Local cNumPro := ''
Local oModel	:= FwModelActive()
Local nOpc

	If oModel <> NIL
		nOpc := oModel:GetOperation() // : 3 – Inclusão / 4 – Alteração / 5 - Exclusão

		If nOpc == 4
			cNumPro := NSZ->NSZ_COD
		ElseIf nOpc == 3
			If (IsInCallStack('lIncdtTOK') .AND. IsInCallStack('JA095INC'))	// Inclusão de Incidente
				cNumPro := cAssJur
			Else
				cNumPro := ''
			EndIf
		Else
			cNumPro := ''
		EndIf
	Else
		cNumPro := ''
	EndIf

Return cNumPro

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095NCLI
Retorna o nome co cliente
Uso Geral. Campos de inicialização padrão

@Return cRet	   Título do Caso

@author Juliana Iwayama Velho
@since 30/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095NCLI()
Local cRetorno := ""

cRetorno := Posicione('SA1',1,FwxFilial('SA1',NSZ->NSZ_FILIAL)+NSZ->(NSZ_CCLIEN+NSZ_LCLIEN),'A1_NOME')

Return cRetorno

//-------------------------------------------------------------------
/*/{Protheus.doc} J95CPgador
Função para validar Cliente Somente Pagador na inclusão de Processos

Uso Geral. Campos de inicialização padrão

@Return lRet	   .T. ou .F.

@author Rafael Rezende Costa
@since 05/05/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function J95CPgador()
Local lRet 	:= .T.
Local oModel	:= FWModelActive()
Local aArea	:= GetArea()
Local cCliente := ''
Local cLoja := ''

	If oModel:GetID() == 'JURA095'
		cCliente := oModel:GetModel("NSZMASTER"):GetValue("NSZ_CCLIEN")
		cLoja	:= oModel:GetModel("NSZMASTER"):GetValue("NSZ_LCLIEN")

		If !(Empty(cCliente) .And. Empty(cLoja))
			dbSelectArea('NUH')
			NUH->( dbSetOrder(1) )
			IF NUH->( DbSeek(xFilial("NUH") + cCliente + RTrim( cLoja ) ) )
				If NUH->NUH_PERFIL == '2'
					lRet := .F.
					//"Atenção: Este Cliente possui perfil 'Somente Pagador' no cadastro de Clientes."+ CRLF+ "Não é possivel cadastrar um processo com este tipo de perfil de cliente."
					JurMsgErro( STR0213+ CRLF+ STR0214 )
				EndIF
			EndIF
		EndIf
	EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J95VGCliUn
Função para validar Cliente/Loja de acordo com Grupo de Cliente
na aba de Unidades (SOCIETARIO)

@Param cTab Indica a tabela a ser usada como unidades (NUQ/NYJ)

@Return lRet	   .T. ou .F.

@author Rafael Rezende Costa
@since 14/05/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function J95VGCliUn(cTab)
Local lRet      := .T.
Local cSQL      := ""
Local aSQL      := {}
Local aRestr    := ''
Local oModel    := FWMODELACTIVE()
Local nLoc      := 0
Local cCliente  := ''
local cLoja     := ''
local cGrupo    := ''
Local cTpPesq   := IIF(INCLUI, M->NSZ_TIPOAS,NSZ->NSZ_TIPOAS)
Local aCodsUser := {}
Local aCods		  := {}
Local cRetFim   := ''
Local nI,nY     := 0
Local lSociet   := IIF(oModel:GetID()=='JURA095',JurSocieta(oModel:GetValue("NSZMASTER","NSZ_TIPOAS")),.F.)
Local lNYJ      := .F.

Default cTab := 'NUQ'
Default lNY2InDic := FWAliasInDic("NY2")

If cTab == 'NYJ'
	lNYJ := .T.
EndIf

If lSociet //Validação somente para SOCIETARIO

	aRestr	  := JA162RstUs()
	If lNYJ
		cCliente := M->NYJ_CCLIEN
		cLoja    := M->NYJ_LCLIEN
	Else
		cCliente := M->NUQ_CCLIEN
		cLoja    := M->NUQ_LCLIEN
	EndIf

	cSQL := " SELECT SA1.A1_COD, SA1.A1_LOJA, SA1.A1_NOME,  SA1.R_E_C_N_O_ RECNOLAN " + CRLF
	cSQL +=  " FROM " + RetSqlName("SA1") + " SA1 " + CRLF

	If !Empty(oModel:GetValue('NSZMASTER','NSZ_CGRCLI')) .AND. !('CLIENTES' $ cGrpRest)
		cSQL += " WHERE SA1.A1_FILIAL = '"+xFilial("SA1")+"'"+ CRLF
		cSQL +=   " AND SA1.D_E_L_E_T_ = ' ' "+ CRLF
		cSQL +=   " AND SA1.A1_GRPVEN = '"+oModel:GetValue('NSZMASTER','NSZ_CGRCLI')+"'"
	Else

		// Restrição
		If 'CLIENTES' $ cGrpRest .AND. !Empty(aRestr)
			cSQL += " INNER JOIN " + RetSqlName("NWO") + " NWO ON (NWO.NWO_FILIAL = '"+xFilial("NWO")+"' AND "+ CRLF
			cSQL +=                                              " NWO.NWO_CCONF = '" + aRestr[1][1] + "' AND " + CRLF
			cSQL +=                                              " NWO.NWO_CCLIEN = SA1.A1_COD AND "+ CRLF
			cSQL +=                                              " NWO.NWO_CLOJA = SA1.A1_LOJA AND "+ CRLF
			cSQL +=                                              " NWO.D_E_L_E_T_ = ' ') "+ CRLF
			cSQL += " WHERE SA1.A1_FILIAL = '"+xFilial("SA1")+"'"+ CRLF
			cSQL +=   " AND SA1.D_E_L_E_T_ = ' ' "+ CRLF

			If lNY2InDic

				cSQL += " UNION " + CRLF
				cSQL +=  " SELECT SA1.A1_COD, SA1.A1_LOJA, SA1.A1_NOME,  SA1.R_E_C_N_O_ RECNOLAN " + CRLF
				cSQL += 	  " FROM " + RetSqlName("SA1") + " SA1 " + CRLF
				cSQL +=        " INNER JOIN " + RetSqlName("NSZ") + " NSZ ON (NSZ.NSZ_FILIAL = '"+xFilial("NSZ")+"' AND "+ CRLF
				cSQL +=                                                     " NSZ.NSZ_CCLIEN = SA1.A1_COD AND " + CRLF
				cSQL +=                                                     " NSZ.NSZ_LCLIEN = SA1.A1_LOJA AND " + CRLF
				cSQL +=                                                     " NSZ.D_E_L_E_T_ = ' ') " + CRLF
				If lNYJ
					cSQL +=      " LEFT JOIN " + RetSqlName("NYJ") + " NYJ ON (NYJ.NYJ_FILIAL = '"+xFilial("NYJ")+"' AND "+ CRLF
					cSQL +=                                                  " NYJ.NYJ_CAJURI = NSZ.NSZ_COD AND " + CRLF
					cSQL +=                                                  " NYJ.D_E_L_E_T_ = ' ') " + CRLF
				Else
					cSQL +=      " LEFT JOIN " + RetSqlName("NUQ") + " NUQ ON (NUQ.NUQ_FILIAL = '"+xFilial("NUQ")+"' AND "+ CRLF
					cSQL +=                                                  " NUQ.NUQ_CAJURI = NSZ.NSZ_COD AND " + CRLF
					cSQL +=                                                  " NUQ.NUQ_INSATU = '1' AND " + CRLF
					cSQL +=                                                  " NUQ.D_E_L_E_T_ = ' ') " + CRLF
				EndIf
				cSQL +=        " INNER JOIN " + RetSqlName("NY2") + " NY2 ON (NY2.NY2_FILIAL = '"+xFilial("NY2")+"' AND "+ CRLF
				cSQL +=                                                     " NY2.NY2_CCONF = '" + aRestr[1][1] + "' AND " + CRLF
				cSQL +=                                                     " NY2.NY2_CGRUP = SA1.A1_GRPVEN AND "+ CRLF
				cSQL +=                                                     " NY2.D_E_L_E_T_ = ' ') "+ CRLF

			EndIf
		EndIf

		cSQL += " WHERE SA1.A1_FILIAL = '"+xFilial("SA1")+"'"+ CRLF
		cSQL +=   " AND SA1.D_E_L_E_T_ = ' ' "+ CRLF

		IF 'CLIENTES' $ cGrpRest .AND.Empty(aRestr)
			aCodsUser := JurCodRst()

			cRetFim := cSQL
			For nI := 1 TO LEN(aCodsUser)
				aCods:= JurCdCliRst(aCodsUser[nI][1])

				cRetFim += IIF( LEN(aCods) > 0, "AND (", '')

				For nY:= 1 to LEN(aCods)
					cRetFim += "(SA1.A1_COD = '"+aCods[nY][1]+"' AND SA1.A1_LOJA ='"+aCods[nY][2]+"')"
					cRetFim += " OR "
				Next nY
			Next nI

			cRetFim := LEFT(cRetFim , RAT(' OR ',cRetFim)-1 )
			cRetFim += IIF( LEN(aCods) > 0," )", '')

			cSQL := cRetFim
		EndIF

		cSQL += "	GROUP BY SA1.A1_COD, SA1.A1_LOJA, SA1.A1_NOME, SA1.R_E_C_N_O_  " + CRLF
	EndIF

	aSQL := JurSQL(cSQL, {"A1_COD", "A1_LOJA"})

	If aScan( aSQL, {|x| x[1]== cCliente .AND. x[2]== cLoja } ) < 1
		lRet := .F.
		JurMsgErro(STR0216) //"Cliente e Loja inválidos para este perfil de processo"
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JCall177
Função que chama a JURA177.

@param 	cProcesso 	Código do Assunto Jurídico
@param 	cBrwFilial 	Filial associada ao assunto jurídico

@author André Spirigoni Pinto
@since 17/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function JCall177(cProcesso,cBrwFilial)
Local cAceAnt  := AcBrowse
Local cFunName := FunName()

// JAX/Ernani: A linha abaixo serve liberar o acesso aos botões da Browse, para não manter a regra da tela JURA100 inserida no XNU.
AcBrowse := Replicate("x",10)
SetFunName( 'JURA177' ) // Isto serve para o filtro de tela ter sua própia configuração na JURA100

JURA177(cProcesso,cBrwFilial)

SetFunName( cFunName )
AcBrowse := cAceAnt

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J95AltValH
Valida alterações nos campos de valor e data dos valores
atualizáveis para ajustar o histórico conforme necessário.

@param 	oModel   Modelo de dados
@param 	cTabela   Tabela que está sendo alterada

@author André Spirigoni Pinto
@since 21/08/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J95AltValH(oModel, cTabela)
Local aArea     := GetArea()
Local aAreaNYZ  := NYZ->( GetArea() )
Local lData     := .F.
Local lForma    := .F.
Local lValor    := .F.
Local lAviso    := .F.
Local nI        := 0
Local aCampos   := J095NW8(cTabela) //1 - campo, 2 - data, 3 - historico, 4 forma

For nI := 1 to Len(aCampos)

	lData := .F.
	lValor := .F.

	If !lForma //Não precisa nem continuar no case caso a forma tenha sido alterada
		Do Case
			Case oModel:isFieldUpdated(aCampos[nI][4])
				lForma := .T.
			Case oModel:isFieldUpdated(aCampos[nI][1])
				lValor := .T.
			Case oModel:isFieldUpdated(aCampos[nI][2])
				lData  := .T.
		End Case
	Endif

	//caso a forma de correção tenha sido alterada o sistema deve recalcular tudo.
	If lForma
		dbSelectArea("NYZ")
		NYZ->(DBSetOrder(1))

		If NYZ->( dbSeek( xFilial('NYZ') + oModel:GetValue('NSZ_COD') ) )
			While !NYZ->(EOF()) .And. NYZ->NYZ_CAJURI ==  oModel:GetValue('NSZ_COD')
				Reclock( 'NYZ', .F. )
				NYZ->&(aCampos[nI][3]) := 0
				If !Empty(Replace(aCampos[nI][5],cTabela,"NYZ"))
					NYZ->&(Replace(aCampos[nI][5],cTabela,"NYZ")) := 0
				EndIf
				If !Empty(Replace(aCampos[nI][6],cTabela,"NYZ"))
					NYZ->&(Replace(aCampos[nI][6],cTabela,"NYZ")) := 0
				EndIf
				NYZ->NYZ_CFCORR := oModel:GetValue(aCampos[nI][4])
				MsUnlock()
				NYZ->( dbSkip() )
				lAviso := .T.
			End
		Endif
	//Caso a data seja alterada, a correção deve mudar a partir da mesma. Caso o valor tenha sido alterado.
	ElseIf lValor
		dbSelectArea("NYZ")
		NYZ->(DBSetOrder(1))

		If NYZ->( dbSeek( xFilial('NYZ') + oModel:GetValue('NSZ_COD') + AnoMes(oModel:GetValue(aCampos[nI][2])) ) )
			While !NYZ->(EOF()) .And. NYZ->NYZ_CAJURI ==  oModel:GetValue('NSZ_COD')
				Reclock( 'NYZ', .F. )
				NYZ->&(aCampos[nI][3]) := 0
				If !Empty(Replace(aCampos[nI][5],cTabela,"NYZ"))
					NYZ->&(Replace(aCampos[nI][5],cTabela,"NYZ")) := 0
				EndIf
				If !Empty(Replace(aCampos[nI][6],cTabela,"NYZ"))
					NYZ->&(Replace(aCampos[nI][6],cTabela,"NYZ")) := 0
				EndIf
				MsUnlock()
				NYZ->( dbSkip() )
				lAviso := .T.
			End
		Endif
	EndIf

Next

If lAviso
	ApMsgInfo(STR0221) //"Para atualizar os valores, execute a correção de valores."
Endif

RestArea(aAreaNYZ)
RestArea(aArea)

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} J095NW8()
Função utilizada para pegar o nome dos campos dos valores atualizados.
Uso Geral.

@param 	cTabela   Tabela que deve ser utilizada no filtro.

@Return 	Array com os campos da NW8
@author André Spirigoni Pinto
@since 20/08/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function J095NW8(cTabela)
Local cQuery  := ""
Local cAlias  := GetNextAlias()
Local aArea   := GetArea()
Local aCampos := {}

cQuery := "SELECT NW8_CCAMPO, NW8_CDATA , NW8_CAMPH , NW8_CFORMA, NW8_CCORRM, NW8_CJUROS, NW8_MULATU, NW8_CCMPAT  FROM "+RetSqlName("NW8")+" NW8 "+ CRLF
cQuery += " WHERE NW8_CTABEL = '" + cTabela + "'" + CRLF
cQuery += " AND NW8_FILIAL = '"+xFilial("NW8")+"' AND NW8.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

(cAlias)->( dbGoTop() )

While !(cAlias)->( EOF() )

	aAdd(aCampos,{AllTrim( (cAlias)->NW8_CCAMPO ),AllTrim( (cAlias)->NW8_CDATA ),AllTrim( (cAlias)->NW8_CAMPH ),AllTrim( (cAlias)->NW8_CFORMA ),AllTrim( (cAlias)->NW8_CCORRM ),AllTrim( (cAlias)->NW8_CJUROS ),AllTrim( (cAlias)->NW8_MULATU ),AllTrim( (cAlias)->NW8_CCMPAT )})
	(cAlias)->( dbSkip() )

End

(cAlias)->( dbcloseArea() )

RestArea(aArea)

Return aCampos

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95VUNI
Validação dos campos de unidade
Uso no cadastro de unidade

@Return lRet	 	.T./.F. As informações são válidas ou não

@author André Spirigoni Pinto
@since 31/03/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95VUNI()
Local lRet       := .T.
Local aArea      := GetArea()
Local oModel     := FWModelActive()
Local oModelNYJ  := oModel:GetModel('NYJDETAIL')
Local nCt        := 0
Local nUnidade   := 0
Local nQtd       := 0

	For nCt := 1 To oModelNYJ:GetQtdLine()

		If oModelNYJ:GetValue('NYJ_UNIDAD', nCt) == '1' .And. !oModelNYJ:IsDeleted(nCt)
			nUnidade++
		EndIf
		//conta a quantidade de linhas não apagadas e valida o preenchimento da data de abertura/encerramento
		If !oModelNYJ:IsDeleted(nCt) .And. !oModelNYJ:IsEmpty(nCt)
			nQtd++

			//Validação de datas
			If !Empty(oModelNYJ:GetValue('NYJ_DTABER',nCt)) .And. !Empty(oModelNYJ:GetValue('NYJ_DTENCE',nCt))
				If oModelNYJ:GetValue('NYJ_DTENCE',nCt) < oModelNYJ:GetValue('NYJ_DTABER',nCt)
					JurMsgErro(STR0121) //"Verifique as datas de abertura/encerramento da aba Unidades."
					lRet:= .F.
				EndIf
			EndIf

		EndIf
	Next

	If lRet .And. nQtd >=1 // o modelo pode estar vazio
		If nUnidade == 0 .Or. nUnidade > 1   //Verifica se a unidade não é atual ou se possui mais de uma
			JurMsgErro(STR0204) //"É necessário ter uma unidade matriz, verificar"
			lRet:= .F.
		EndIf
	EndIf

	RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR95CGCUN
Verifica se o envolvido é pessoa física ou jurídica para inclusão de máscara
no campo de CNPJ/CPF
Uso no cadastro de Envolvidos

@Return cRet	 		Máscara para o campo de CNPJ/CPF

@author Juliana Iwayama Velho
@since 13/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR95CGCUN()
Local cRet := ''

	cRet:= JURM1(FWFldGet('NYJ_TIPOP'))

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J095CliNYJ

Consulta padrao para cliente da unidade respeitando a restricao

@author Rodrigo Guerato
@since 31/07/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function J095CliNYJ()
Local aArea     := GetArea()
Local aAreaSA1  := SA1->(GetArea())
Local lRet      := .F.
Local aSearch   := {{'A1_COD',1},{'A1_NOME',2}}
Local aCampos   := {'A1_COD','A1_LOJA','A1_NOME'}
Local aFiltro   := {}
Local aRestr    := {}
Local cRetFim   := ""
Local cRet      := ""
Local nPos      := 0
Local cSQL		  := ""
Local aTemp 	  := {}
Local TABLANC   := ""
Local aFields	  := {}
Local aOrder	  := {}
Local aFldsFilt := {}
Local cUser	  := ''
Local cSqlUser  := ''
Local aCodsUser := {}
Local nI		  := 0
Local nY		  := 0
Local cTmpCod	  := ''
Local cTmpCli   := ''
Local cTmpLJ    := ''

Default lNY2InDic := FWAliasInDic("NY2")

	If IsPesquisa() .OR. IsInCallStack("JURA162")

		aRestr := JA162RstUs(oCmbConfig:cvalor)

		If !Empty(aRestr)

			cSQL := "	SELECT SA1.A1_COD, SA1.A1_LOJA, SA1.A1_NOME,  SA1.R_E_C_N_O_ RECNOLAN " + CRLF
			cSQL += 	" FROM " + RetSqlName("SA1") + " SA1 " + CRLF

			If 'CLIENTES' $ cGrpRest

				cSQL += "	INNER JOIN " + RetSqlName("NWO") + " NWO ON (NWO.NWO_FILIAL = '"+xFilial("NWO")+"' AND "+ CRLF
				cSQL +=                                              " NWO.NWO_CCONF = '" + aRestr[1][1] + "' AND " + CRLF
				cSQL +=                                              " NWO.NWO_CCLIEN = SA1.A1_COD AND "+ CRLF
				cSQL +=                                              " NWO.NWO_CLOJA = SA1.A1_LOJA AND "+ CRLF
				cSQL +=                                              " NWO.D_E_L_E_T_ = ' ') "+ CRLF

				cSQL += "	WHERE	SA1.A1_FILIAL = '"+xFilial("SA1")+"'"+ CRLF
				cSQL +=   " AND SA1.D_E_L_E_T_ = ' ' "+ CRLF

				If lNY2InDic

					cSQL += " UNION " + CRLF

					cSQL += "	SELECT SA1.A1_COD, SA1.A1_LOJA, SA1.A1_NOME,  SA1.R_E_C_N_O_ RECNOLAN " + CRLF
					cSQL += 	" FROM " + RetSqlName("SA1") + " SA1 " + CRLF

					cSQL +=        " INNER JOIN " + RetSqlName("NSZ") + " NSZ ON (NSZ.NSZ_FILIAL = '"+xFilial("NSZ")+"' AND "+ CRLF
					cSQL +=                                                     " NSZ.NSZ_CCLIEN = SA1.A1_COD AND " + CRLF
					cSQL +=                                                     " NSZ.NSZ_LCLIEN = SA1.A1_LOJA AND " + CRLF
					cSQL +=                                                     " NSZ.D_E_L_E_T_ = ' ') " + CRLF
					cSQL +=         " LEFT JOIN " + RetSqlName("NYJ") + " NYJ ON (NYJ.NYJ_FILIAL = '"+xFilial("NYJ")+"' AND "+ CRLF
					cSQL +=                                                     " NYJ.NYJ_CAJURI = NSZ.NSZ_COD AND " + CRLF
					cSQL +=                                                     " NYJ.D_E_L_E_T_ = ' ') " + CRLF

					cSQL += "	INNER JOIN " + RetSqlName("NY2") + " NY2 ON (NY2.NY2_FILIAL = '"+xFilial("NY2")+"' AND "+ CRLF
					cSQL +=                                              " NY2.NY2_CCONF = '" + aRestr[1][1] + "' AND " + CRLF
					cSQL +=                                              " NY2.NY2_CGRUP = SA1.A1_GRPVEN AND "+ CRLF
					cSQL +=                                              " NY2.D_E_L_E_T_ = ' ') "+ CRLF

					cSQL += "	WHERE	SA1.A1_FILIAL = '"+xFilial("SA1")+"'"+ CRLF
					cSQL +=   " AND SA1.D_E_L_E_T_ = ' ' "+ CRLF

				Endif
			EndIf

			cSQL += "	GROUP BY SA1.A1_COD, SA1.A1_LOJA, SA1.A1_NOME, SA1.R_E_C_N_O_  " + CRLF

			cSQL := ChangeQuery(cSQL, .F.)

			nPos   := Len(AllTrim(cRet))
			cRetFim:= SUBSTRING(cRet,1,nPos-4)

			aTemp 		:=	JATabFilt('SA1', cSQL)
			TABLANC 	:= aTemp[1]
			aFields		:= aTemp[2]
			aOrder  	:= aTemp[3]
			aFldsFilt 	:= aTemp[4]

			RestArea( aArea )
			RestArea(aAreaSA1)

			dbSelectArea(TABLANC)
			If JurF3Tab( aSearch, TABLANC, {}, aCampos, 'JURA148')
				dbSelectArea("SA1")
				SA1->( dbSetOrder(1) )
				SA1->( dbSeek( xFilial( 'SA1' ) + (TABLANC)->A1_COD+(TABLANC)->A1_LOJA ) )
				lRet := .T.
			EndIf

			//Apaga a Tabela temporária
			( TABLANC )->( dbCloseArea() )
			FErase( TABLANC + IndexExt() )
			FErase( TABLANC + GetDBExtension() )

		Else

			cRetFim := "A1_FILIAL == '"+FwxFilial("SA1",cFilAnt)+"'"

			aAdd( aFiltro, {!Empty(cRetFim) , 'A', 'Filtro', cRetFim} )

			If JurF3Tab( aSearch, 'SA1', aFiltro, aCampos, 'JURA148')
				lRet := .T.
			EndIf

		EndIf

	Else
		oModel := FWModelActive()

		if !Empty(oModel:GetValue('NSZMASTER','NSZ_CGRCLI'))
			cRetFim := "A1_GRPVEN == '"+oModel:GetValue('NSZMASTER','NSZ_CGRCLI')+"'"
		endif

		// Se o usuario conter o grupo de Cliente, deverá carregar os codigos de clientes já configurados.
		IF 'CLIENTES' $ cGrpRest
			aCodsUser := JurCodRst()

			cRetFim := ''
			For nI := 1 TO LEN(aCodsUser)
				aCods:= JurCdCliRst(aCodsUser[nI][1])

				For nY:= 1 to LEN(aCods)
					cRetFim += "A1_COD == '"+aCods[nY][1]+"'.AND.A1_LOJA=='"+aCods[nY][2]+"'"
					cRetFim += " .OR. "
				Next nY
			Next nI
			cRetFim:= LEFT(cRetFim , RAT(' .OR. ',cRetFim)-1 )
		EndIF

		/* Filtro
			[1] Condição para adicionar o filtro ou não
			[2] Tipo = A(Comando ADVPL) / S(Comando SQL)
			[3] Titulo do filtro
			[4] Comando
			[5] Tabela para filtro relacional (apenas para comando SQL)
		*/
		aAdd( aFiltro, {!Empty(cRetFim) , 'A', 'Filtro', cRetFim} )

		If JurF3Tab( aSearch, 'SA1', aFiltro, aCampos, 'JURA148')
			lRet := .T.
		EndIf

	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J95IniVar1
Inicializa as variaveis da liminar para a funcao FwExecView
Uso geral.

@author Antonio Carlos Ferreira
@since 07/03/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function J95IniVar1(lLiminar, cStatus, cObserv)

lXLiminar := lLiminar
cXStatus  := cStatus
cXObserv  := cObserv

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} J95ACTVMOD
Pré-validação dos dados passando os dados do Modelo Anterior, caso exista.
Uso geral.

@author Antonio Carlos Ferreira
@since 27/02/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J95ACTVMOD(oModelATU)

If (oModelANT != nil) .And. !( lCopiou )
	J95COPYMOD(@oModelANT, @oModelATU, "NSZMASTER", aModelos)
	lCopiou := .T.
EndIf

If lXLiminar  //Inicializa os campos da Liminar apos chamada da FwExecView()

	If oModelATU:GetModel("NSZMASTER"):HasField("NSZ_CSTATL")
		oModelATU:LoadValue("NSZMASTER", "NSZ_CSTATL", cXStatus)

		If (cXStatus == "1") .OR. (cXStatus == "3") //Vigor
			oModelATU:LoadValue("NSZMASTER", "NSZ_OBSLIV", cXObserv)
			oModelATU:ClearField("NSZMASTER", "NSZ_OBSLIR")
		Else
			oModelATU:LoadValue("NSZMASTER", "NSZ_OBSLIR", cXObserv)
			oModelATU:ClearField("NSZMASTER", "NSZ_OBSLIV")
		EndIf
	EndIf

	lXLiminar := .F. //Anula as variaveis staticas.
	cXStatus  := ""
	cXObserv  := ""
EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} J95COPYMOD
Copia os dados do modelo anterior para o modelo atual.
Uso geral.

@author Antonio Carlos Ferreira
@since 27/02/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function J95COPYMOD(oModelANT, oModelATU, cModelo, aModGrids)
Local nA    := 0    //Contador para o for/next
Local nX    := 0
Local nLin  := 0
Local nPos  := 0

Local oAux1    := nil
Local oAux2    := nil
Local oStruct1 := nil
Local oStruct2 := nil
Local aAux1    := {}
Local aAux2    := {}

If (ValType(oModelANT) != 'O') .Or. (ValType(oModelATU) != 'O')
	Return .T.
EndIf

// Instanciamos apenas referentes às dados
oAux1 := oModelATU:GetModel( cModelo )
oAux2 := oModelANT:GetModel( cModelo )

// Obtemos a estrutura de dados
oStruct1 := oAux1:GetStruct()
aAux1    := oStruct1:GetFields()

oStruct2 := oAux2:GetStruct()
aAux2    := oStruct2:GetFields()

For nA := 1 To Len(aAux1)
	If  ((nPos := aScan(aAux2,{|x| AllTrim( x[3] )== AllTrim(aAux1[nA][3]) } )) > 0) .And. (oModelATU:GetValue(cModelo,aAux1[nA][3]) != oModelANT:GetValue(cModelo,aAux2[nPos][3]))
		oModelATU:LoadValue( cModelo, aAux1[nA][3], oModelANT:GetValue(cModelo, aAux2[nPos][3]) )
	EndIf
Next nA

For nX := 1 to Len(aModGrids)

	// Instanciamos apenas referentes às dados
	oAux1 := oModelATU:GetModel( aModGrids[nX][1] )
	oAux2 := oModelANT:GetModel( aModGrids[nX][1] )

	// Obtemos a estrutura de dados
	oStruct1 := oAux1:GetStruct()
	aAux1    := oStruct1:GetFields()

	oStruct2 := oAux2:GetStruct()
	aAux2    := oStruct2:GetFields()

	For nLin := 1 To oAux2:GetQtdLine()

		If Empty(oModelANT:GetValue(aModGrids[nX][1], aModGrids[nX][2]))
			Loop
		EndIf

		If (nLin > oAux1:GetQtdLine())
			If (oAux1:AddLine() < nLin)
				Exit
			EndIf
		EndIf

		oAux1:GoLine(nLin)
		oAux2:GoLine(nLin)

		If oAux2:IsDeleted()
			oAux1:DeleteLine()
		Else
			For nA := 1 To Len(aAux1)
				If ((nPos := aScan(aAux2,{|x| AllTrim( x[3] )== AllTrim(aAux1[nA][3]) } )) > 0) .And. (oModelATU:GetValue(aModGrids[nX][1],aAux1[nA][3]) != oModelANT:GetValue(aModGrids[nX][1],aAux2[nPos][3]))
					oModelATU:LoadValue( aModGrids[nX][1], aAux1[nA][3], oModelANT:GetValue(aModGrids[nX][1], aAux2[nPos][3]) )
				EndIf
			Next nA
		EndIf
	Next nLin

Next nX

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} J95VldNT9
Validar os campos da tabela NT9 passados como parâmetros para a função.

@author Marcelo Araujo Dente
@since 19/09/2016
@version 2.0
/*/
//-------------------------------------------------------------------
Function J95VldNT9(cTabela)
Local lRet      := .T.
Local aArea     := GetArea()


Do Case
	Case cTabela == "SA1"
		DbSelectArea("SA1")
		SA1->(DbSetOrder(1))
		If SA1->(DbSeek(xFilial(cTabela)+FwFldGet('NT9_CEMPCL')+FwFldGet('NT9_LOJACL')))
			lRet:= JVldClRst(FwFldGet('NT9_CEMPCL'),FwFldGet('NT9_LOJACL'))
		EndIf
	Case cTabela == "SA2"
		DbSelectArea("SA2")
		SA2->(DbSetOrder(1))
		lRet:= SA2->(DbSeek(xFilial(cTabela)+FwFldGet('NT9_CFORNE')+FwFldGet('NT9_LFORNE')))

EndCase


RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J95VldCpo
Valida regras de campos que serão incluidos

@author Jorge Luis Branco Martins Junior
@since 19/05/2014
@version 1.0s
/*/
//-------------------------------------------------------------------
Function J95VldCpo(cCampo, cTabela, cProc)
Local cTipoAj := '' //JurGetDados("NSZ",1,XFILIAL("NSZ")+cProc, "NSZ_TIPOAS")
Local lRet    := .T.

If Type("cTipoAsJ") == "U"
	cTipoAj := 'CFG'
Else
	cTipoAj := cTipoASJ
Endif

If cTipoAj != 'CFG' .And. cTipoAj > '050'
	cTipoAj := JurGetDados("NYB",1,XFILIAL("NYB")+cTipoAj, "NYB_CORIG")
EndIf

//Validação LIMINAR - Somente Contencioso e filhos
If cTipoAj != 'CFG' .And. cTabela == 'NSZ' .And. JURX3INFO( cCampo, 'X3_FOLDER' ) == '4' .And. cTipoAj <> '001'
	lRet := .F.
EndIf

If lRet .And. cTipoAj != 'CFG'
	lRet := JURCPO(cCampo, xFilial(cTabela), cProc)
EndIf

Return lRet



//-------------------------------------------------------------------
/*/{Protheus.doc} J095FCLMP()
Função utilizada para encontrar campos modificados definidos na NW8 ( JURA062 )
e seus respectivos campos a sejam limpos
Uso Geral.

@param 	cModel   	Modelo vigente da rotina.
@param 	cTabela   	Tabela que deve ser utilizada no filtro.

@Return .T. Se as verificações e alterações foram válidas
@author Marcelo Araujo Dente
@since 16/12/14
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function J095FCLMP(oModel, cTabela)
Local aArea     := GetArea()
Local lAviso    := .F.
Local nI        := 0
Local aCampos   := J095NW8(cTabela) //1 - campo, 2 - data, 3 - historico, 4 forma
Local lRet      := .F.
Local aNw8		  := {}

For nI := 1 to Len(aCampos)

aNw8 := {}

	aAdd(aNw8,Iif(!Empty(aCampos[nI][1]),oModel:isFieldUpdated(aCampos[nI][1]),.F.))
	aAdd(aNw8,Iif(!Empty(aCampos[nI][2]),oModel:isFieldUpdated(aCampos[nI][2]),.F.))
	aAdd(aNw8,Iif(!Empty(aCampos[nI][4]),oModel:isFieldUpdated(aCampos[nI][4]),.F.))


		//	NW8_CCAMPO			NW8_CDATA			NW8_CFORMA
	If 		ANw8[1] 	.OR. 	ANw8[2]	.OR.	ANw8[3]


				//NW8_CCORRM
		 	If !Empty(aCampos[nI][5])
				lVal := oModel:SetValue(aCampos[nI][5],0)
			Else
				lVal := .T.
			EndIf
	lRet := lRet .And. lVal

			  //NW8_CJUROS
			If !Empty(aCampos[nI][6])
				lVal := oModel:SetValue(aCampos[nI][6],0)
			Else
				lVal := .T.
			EndIf
	lRet := lRet .And. lVal

			  //NW8_MULATU
		    If !Empty(aCampos[nI][7])
				lVal := oModel:SetValue(aCampos[nI][7],0)
			Else
				lVal := .T.
			EndIf
	lRet := lRet .And.  lVal

				  //NW8_CCMPAT
			If !Empty(aCampos[nI][8])
				lVal := oModel:SetValue(aCampos[nI][8],0)
			Else
				lVal := .T.
			EndIf

	lRet := lRet .And.  lVal


	EndIf

Next

If lAviso
	JurMsgErro(STR0221) //"Para atualizar os valores, execute a correção de valores."
Endif

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J95CPONT9
Função que desabilita a edição dos principais campos para forçar
que os usuários utilizem a origem de entidades quando o parâmetro
estiver habilitado.

@return lRet
@author André Spirigoni Pinto
@since 24/12/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function J95CPONT9(oStruct, cCampo)
Local lRet      := .T.

If oStruct:HasField(cCampo)
	oStruct:SetProperty( cCampo, MVC_VIEW_CANCHANGE, .F. )
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J95VlCEntO

Função que validará o código "Entidade Origem" na aba de Envolvidos.

@return lRet
@author Alan Carlos D' Angelo
@since 12/05/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function J95VlCEntO()
Local lRet 	 := .T.
Local aCampos  := {}
Local lEnvAut  := (SuperGetMV('MV_JENVENT',, '2') == '1')
Local oModel   := FWModelActive()
Local cContVal := ''

// Não podera passar se na validação se a chamada foi na inclusão de 'Modelo de processo'
IF IsInCallStack("J162IncMod") .Or. IsInCallStack("JURA219")
Return lRet
EndIf

IF lEnvAut

	cContVal := oModel:GetValue("NT9DETAIL", "NT9_ENTIDA")  // M->NT9_ENTIDA

	If Empty(cContVal)
		lRet:= .F.
		//JurMsgErro("Campo " + RetTitle("NT9_ENTIDA") + " em branco!")
		JurMsgErro(STR0235 + RetTitle("NT9_ENTIDA") + STR0236)
	Else
		aAdd(aCampos,"SA1")
		aAdd(aCampos,"SA2")
		aAdd(aCampos,"SU5")
		aAdd(aCampos,"NZ2")
		aAdd(aCampos,"SRA")

		If aScan(aCampos,{|x| x == cContVal}) == 0
			lRet := .F.	// Conteudo invalido
			JurMsgErro(STR0237 + RetTitle("NT9_ENTIDA") + STR0238)
		EndIf
	EndIf
EndIF
If lRet .and. ( !(FwFldGet("NT9_ENTIDA") $ "SA1|SA2|SU5|SRA|NZ2") .Or. Empty( J105GEnt() ) .OR. J105GEnt() <> FwFldGet("NT9_ENTIDA"))

	//Abre tela de consulta para retornar tambem o campo NT9_CODENT que não é editavel 
	lRet := J105SelEnt()
	If lRet
		J105LoadE()
		oModel:SetValue("NT9DETAIL", "NT9_ENTIDA", J105GEnt())
			
			//Limpa campos de entidade, mas não limpa a chave que sera utilizada no gatilho do campo
		J105SetDados("", J105GChav())
	EndIf
Else
	If lRet
		J105LoadE()
	EndIf
EndIf
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J95NumCAut

Retorna o novo numero do caso, se houver alteração em Cliente e Loja

@return lRet
@author Rafael Rezende Costa
@since 03/07/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function J95NumCAut()
local cNCasAt  := ''
Local cCliente := ''
Local cLoja	   := ''
Local lCasAut  := .F.

	 // Habilita o campo caso para o remanejamento
	 // Segue a mesma regra da function 'JA095CAut'
	 If !IsInCallStack("JURA063")
	 	cCliente 	:= M->NSZ_CCLIEN
		cLoja		:= M->NSZ_LCLIEN

		lCasAut := ( JurGetDados('NUH', 1, xFilial('NUH') + cCliente+cLoja, 'NUH_CASAUT') == '1' )

		IF lCasAut
			cNCasAt  := JA070NUMER(cCliente, cLoja)
		EndIF
	 EndIF

Return cNCasAt

//-------------------------------------------------------------------
/*/{Protheus.doc} J95AltNCAut

Verificação do número do caso automático, caso o usuario alterere
o codigo / loja do cliente e o novo tenha a opção de 'caso automatico'
ativado o sistema devera verificar qual é novo valor do codigo
e atualiza-lo em tela.

@return lRet
@author Rafael Rezende
@since 07/07/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function J95AltNCAut(oModel)
Local lRet 		:= .T.
Local cCliente  := ''
Local cLoja     := ''
Local cCajuri 	:= ''
Local lCasAut	:= .F.
Local atmpError := {}


Default oModel := FwModelActive()

IF oModel != Nil

	IF oModel:GetOperation() == 4 .And. ( oModel:IsFieldUpdated("NSZMASTER","NSZ_CCLIEN") .Or. oModel:IsFieldUpdated("NSZMASTER","NSZ_LCLIEN") )

		cCajuri  := oModel:GetValue("NSZMASTER","NSZ_COD")
		cCliente := M->NSZ_CCLIEN
		cLoja	 := M->NSZ_LCLIEN

		//<- Verifica se houve alteração de Cod Client ou Loja do Cliente ->
		If ( JurGetDados('NSZ', 1 , xFilial('NSZ') + cCajuri, "NSZ_CCLIEN") != cCliente ) .Or.( JurGetDados('NSZ', 1 , xFilial('NSZ') + cCajuri, "NSZ_LCLIEN") != cLoja )

			lCasAut := ( JurGetDados('NUH', 1, xFilial('NUH') + cCliente+cLoja, 'NUH_CASAUT') == '1' ) //Flag de 'Caso Automatico'

			If lCasAut	// Caso automático
				atmpError := JA095NCaso()	// comitt da NVE - JURA070

				IF !(atmpError[1])
					lRet := .F.

					If atmpError[2] == 'NVE_SIGLA2'
						//"Para clientes com geração de 'Caso Automático', será necessário preencher o campo de " + RetTitle('NUH_SIGLA')+ " no cadastro do cliente !"
						JurMsgErro(STR0202 + RetTitle('NUH_SIGLA')+ STR0203 )

					ElseIf !Empty(atmpError[3])
						JurMsgErro( atmpError[3] )

					Else
						JurMsgErro(atmpError[2]+ ' - ' +atmpError[3]) // Erro do valid do model da Jura070
					EndIf

				ElseIf !Empty( atmpError[4] ) // Novo numero do caso
					lRet:= oModel:LoadValue('NSZMASTER','NSZ_NUMCAS', atmpError[4] )
				EndIf
			EndIF

		EndIF
	EndIF
EndIF

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J95GCAsA

Verifica se o cliente/loja contem a flag de caso automatico,
para que se houver alteração deste no processo, o sistema
gatilhe para o campo NSZ_NUMCAS em branco.

Função para complemento da função 'J95AltNCAut'


@return lRet
@author Rafael Rezende
@since 07/07/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function J95GCAsA()
Local lRet     := .T.
Local cCajuri  := ''
Local cCliente := ''
Local cLoja    := ''
Local oModel   := FwModelActive()

	IF oModel:GetID()=='JURA095' .And. ( oModel:IsFieldUpdated("NSZMASTER","NSZ_CCLIEN") .Or. oModel:IsFieldUpdated("NSZMASTER","NSZ_LCLIEN") )

		cCajuri  := oModel:GetValue("NSZMASTER","NSZ_COD")
		cCliente := M->NSZ_CCLIEN
		cLoja	 := M->NSZ_LCLIEN

		lRet := ( JurGetDados('NUH', 1, xFilial('NUH') + cCliente+cLoja, 'NUH_CASAUT') == '1' ) //Flag de 'Caso Automatico'
	EndIf

Return lRet