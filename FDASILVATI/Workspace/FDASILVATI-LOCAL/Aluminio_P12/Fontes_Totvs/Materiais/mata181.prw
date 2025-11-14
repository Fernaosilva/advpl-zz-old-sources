#include "MATA181.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TBICONN.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Definicao do Modelo
@author Leonardo Quintania
@since 28/01/2013
@version 1.0
@return oModel
/*/
//-------------------------------------------------------------------
Static Function ModelDef()  
Local oStruCab := FWFormStruct(1,"DBJ") //Estrutura Cabecalho 
Local oStruDBH := FWFormStruct(1,"DBH") //Estrutura Itens DBH 
Local oStruDBI := FWFormStruct(1,"DBI")//Estrutura Itens DBI
Local lCPM		 := AliasInDic("CPM")
Local oStruCPM := Iif(lCPM,FWFormStruct(1,"CPM"),Nil) //Estrutura da CPM
Local oModel   := MPFormModel():New("MATA181",/*Pre-Validacao*/, /*Pos-Validacao*/, /*bCommit*/,/*Cancel*/)
//------------------------------------------------------
//Ajusta Parametros		                                   
//------------------------------------------------------
AjustaSX6()
//------------------------------------------------------
//		Adiciona o componente de formulario no model 
//     Nao sera usado, mas eh obrigatorio ter
//------------------------------------------------------	
oModel:AddFields("DBJMASTER",/*cOwner*/ ,oStruCab) //Cabecalho
oModel:AddGrid("DBHDETAILS","DBJMASTER" ,oStruDBH) //Itens DBH
oModel:AddGrid("DBIDETAILS","DBHDETAILS",oStruDBI) //Itens DBI
If lCPM
	oModel:AddGrid("CPMDETAILS","DBIDETAILS",oStruCPM) //Doc CPM
EndIf
//--------------------------------------
//		Configura o model
//--------------------------------------
oModel:SetPrimaryKey( {} ) //Obrigatorio setar a chave primaria (mesmo que vazia)

oModel:SetRelation("DBHDETAILS",{{"DBH_FILIAL",'xFilial("DBH")'},{"DBH_SUGEST","DBJ_SUGEST"}},DBH->(IndexKey(1)))
oModel:SetRelation("DBIDETAILS",{{"DBI_FILIAL",'xFilial("DBI")'},{"DBI_SUGEST","DBH_SUGEST"},{"DBI_FILABA","DBH_FILABA"}},DBI->(IndexKey(1)))
If lCPM
	oModel:SetRelation("CPMDETAILS",{{"CPM_SUGEST","DBI_SUGEST"},{"CPM_FILABA","DBH_FILABA"},{"CPM_PRODUT","DBI_PRODUT"}},CPM->(IndexKey(1)))
EndIf

oModel:GetModel("DBHDETAILS" ):SetDescription(STR0001) //STR0001//"Abastecidas"
oModel:GetModel("DBIDETAILS" ):SetDescription(STR0002) //STR0002//"Produtos"

//Seta permissoes somente para nao incluir linhas
oModel:GetModel( "DBHDETAILS" ):SetNoInsertLine( .T. )
oModel:GetModel( "DBIDETAILS" ):SetNoInsertLine( .T. )

//Seta permissoes somente para nao deletar linhas
oModel:GetModel( "DBHDETAILS" ):SetNoDeleteLine( .T. )
oModel:GetModel( "DBIDETAILS" ):SetNoDeleteLine( .T. )

oModel:GetModel( "DBIDETAILS" ):SetOptional( .T. )



//Modelo de preechimento opcional
If lCPM
	oModel:GetModel("CPMDETAILS" ):SetDescription(STR0029) // Documentos
	oModel:GetModel( "CPMDETAILS" ):SetNoInsertLine( .T. )
	oModel:GetModel( "CPMDETAILS" ):SetNoDeleteLine( .T. )
	oModel:GetModel( "CPMDETAILS" ):SetNoUpdateLine( .T. )
	oModel:GetModel( "CPMDETAILS" ):SetOptional( .T. )
	
EndIf

//--------------------------------------
//		Validacao para nao permitir execucao de registros ja processados
//--------------------------------------
oModel:SetVldActivate( {|oModel| A181VLMod(oModel) } )

oStruDBI:SetProperty( "DBI_NECINF" , MODEL_FIELD_VALID, {|a,b,c,d,e| Positivo() .And. A181SldDis(a,b,c,d,e)} )
oStruDBI:SetProperty( "DBI_SLDTRA" , MODEL_FIELD_VALID, {|a,b,c,d,e| Positivo() .And. A181SldTra(a,b,c,d,e)} )

//--------------------------------------
//		Realiza carga dos grids antes da exibicao
//--------------------------------------
oModel:SetActivate( { |oModel| A181ActMod( oModel ) } )

//Muda comportamento de grid não criando acols
oModel:GetModel( 'DBHDETAILS' ):SetUseOldGrid( .F. )
oModel:GetModel( 'DBIDETAILS' ):SetUseOldGrid( .F. )

//--------------------------------------
//		Nao gravar dados de um componente do modelo de dados
//--------------------------------------
oModel:GetModel( "DBJMASTER"):SetOnlyQuery ( .T. )


Return oModel 

//--------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()
Definicao da View
@author Leonardo Quintania
@since 28/01/2013
@version 1.0
@return oView
/*/
//--------------------------------------------------------------------
Static Function ViewDef()  
Local oModel   	:= FWLoadModel( "MATA181" )	 //Carrega model definido
Local oStruCab 	:= FWFormStruct(2,"DBJ",{|cCampo|  AllTrim(cCampo) $ "DBJ_FILDIS|DBJ_NFILDI|DBJ_SUGEST"}) //Estrutura Cabecalho 
Local oStruDBH 	:= FWFormStruct(2,"DBH",{|cCampo| !AllTrim(cCampo) $ "DBH_FILDIS|DBH_NFILDI|DBH_SUGEST|DBH_NECTOT"}) //Estrutura Itens DBH 
Local oStruDBI 	:= FWFormStruct(2,"DBI",{|cCampo| !AllTrim(cCampo) $ "DBI_SUGEST|DBI_FILABA|DBI_COND"})//Estrutura Itens 
Local lCPM			:= AliasInDic("CPM")
Local oStruCPM 	:= Iif(lCPM,FWFormStruct(2,"CPM",{|cCampo|  AllTrim(cCampo) $ "CPM_FILABA|CPM_TIPO|CPM_NUMDOC"}),Nil)//Estrutura da CPM 
Local oView	  	:= FWFormView():New()

//--------------------------------------
//		Associa o View ao Model
//--------------------------------------
oView:SetModel(oModel)  //-- Define qual o modelo de dados será utilizado
oView:SetUseCursor(.F.) //-- Remove cursor de registros'

//--------------------------------------
//		Insere os componentes na view
//--------------------------------------
oView:AddField("MASTER_DBJ",oStruCab,"DBJMASTER")   //Cabecalho da matriz de abastecimento
oView:AddGrid("DETAILS_DBH",oStruDBH,"DBHDETAILS")   //Cabecalho da matriz de abastecimento
oView:AddGrid("DETAILS_DBI",oStruDBI,"DBIDETAILS")	  //Itens da matriz de abastecimento
If lCPM
	oView:AddGrid("DETAILS_CPM",oStruCPM,"CPMDETAILS")	//Ites do documento
EndIf

//--------------------------------------
//		Cria os Box's
//--------------------------------------
If lCPM
	oView:CreateHorizontalBox("CABEC",07)
	oView:CreateHorizontalBox("GRIDDBH",24)
	oView:CreateHorizontalBox("GRIDDBI",45)
	oView:CreateHorizontalBox("GRIDCPM",24)
Else
oView:CreateHorizontalBox("CABEC",10)
oView:CreateHorizontalBox("GRIDDBH",40)
oView:CreateHorizontalBox("GRIDDBI",50)
EndIf		

//--------------------------------------
//		Associa os componentes
//--------------------------------------
oView:SetOwnerView("MASTER_DBJ" ,"CABEC")
oView:SetOwnerView("DETAILS_DBH","GRIDDBH")
oView:SetOwnerView("DETAILS_DBI","GRIDDBI")
If lCPM
	oView:SetOwnerView("DETAILS_CPM","GRIDCPM")
EndIf

oView:EnableTitleView("DBHDETAILS",STR0003)//"Abastecidas"
oView:EnableTitleView("DBIDETAILS",STR0004)//"Produtos"
If lCPM
	oView:EnableTitleView("CPMDETAILS",STR0029) //"Documentos"
EndIf

oView:AddUserButton( STR0006	, "" , {|oView| A181ConSB1()} )//"Histórico do Produtos"
oView:AddUserButton( STR0007	, "" , {|oView| A181ConSA2()} )//"Histórico do Fornecedor"
oView:AddUserButton( STR0008	, "" , {|oView| A181Histor()} )//"Parâmetros" 
oView:AddUserButton( STR0009	, "" , {|oView| A181Cal183(oModel)} )//"Alteração Massiva"
oView:AddUserButton( STR0025	, "" , {|oView| A181VisDoc()} )//"Visualiza Documento

//--------------------------------------
//		Permissoes dos campos
//--------------------------------------
oStruCab:SetProperty( "DBJ_FILDIS" , MVC_VIEW_CANCHANGE,.F.)

//--------------------------------------
//		Remove os campos de acordo com o tipo de sugestao
//--------------------------------------
If DBJ->DBJ_TPSUG == "1"
	oStruDBI:RemoveField("DBI_SLDTRA")
Else
	oStruDBI:RemoveField("DBI_NECINF")
	oStruDBI:RemoveField("DBI_QTDCOM")
	oStruDBI:RemoveField("DBI_DOCOMP")
	oStruDBI:RemoveField("DBI_FORNEC")
	oStruDBI:RemoveField("DBI_LOJA")
	oStruDBI:RemoveField("DBI_COMPNA")
	oStruDBI:RemoveField("DBI_ENTRNA")
	oStruDBI:RemoveField("DBI_QTDCOM")
	oStruDBI:RemoveField("DBI_PRECO")
	oStruDBH:RemoveField("DBH_VALTOT")
EndIf

//--------------------------------------
//		Remove os campos de acordo com o tipo de aglutinacao
//--------------------------------------
If DBJ->DBJ_TPAGLU == "1"
	oStruDBH:RemoveField("DBH_CONTOT")
	oStruDBH:RemoveField("DBH_ABATOT")
Else
	oStruDBH:RemoveField("DBH_VALTOT")
EndIf

Return oView

//--------------------------------------------------------------------
/*/{Protheus.doc} A181VLMod()
Validacao do modelo para nao permitir alterar registros efetivados
@author Leonardo Quintania
@since 28/01/2013
@version 1.0
@return aReturn
/*/
//--------------------------------------------------------------------
Static Function A181VLMod(oModel)
Local lRet := .T.
Local nOperation := oModel:GetOperation()
Local aSaveLines := FWSaveRows()

If DBJ->DBJ_FLAG # "1" 
	If nOperation == MODEL_OPERATION_UPDATE
		Help(" ",1,"A179ALTER")//"A sugestao esta efetivada, nao sera possível alteracao"
		lRet:= .F.
	ElseIf nOperation == MODEL_OPERATION_DELETE
		Help(" ",1,"A179DEL")//"A sugestao esta efetivada, nao sera possível exclusao"
		lRet:= .F.
	EndIf
EndIf

FWRestRows( aSaveLines )
Return lRet

//--------------------------------------------------------------------
/*/{Protheus.doc} A181ConSB1()
Funcao que chama historico do produto MATC050
@author Leonardo Quintania
@since 28/01/2013
@version 1.0
@return aReturn
/*/
//--------------------------------------------------------------------
Function A181ConSB1()
Local oModel	:= FWModelActive()
Local oModelDBH	:= oModel:GetModel("DBHDETAILS")
Local oModelDBI	:= oModel:GetModel("DBIDETAILS")
Local cFilAba	:= xFilial("SB1",oModelDBH:GetValue("DBH_FILABA"))
Local cProduto	:= oModelDBI:GetValue("DBI_PRODUT")
Local aSaveLines:= FWSaveRows()

SB1->(dbSeek(cFilAba + cProduto))
If Pergunte("MTC050",.T.)
	MsgRun(STR0010,STR0011,{|| MC050Con()})//"Aguarde..."//"Processando"
EndIf

FWRestRows( aSaveLines )
Return .T.

//--------------------------------------------------------------------
/*/{Protheus.doc} A181ConSA2()
Funcao que chama funcao do historico do fornecedor FINC030
@author Leonardo Quintania
@since 28/01/2013
@version 1.0
@return aReturn
/*/
//--------------------------------------------------------------------
Function A181ConSA2()
Local oModel	:= FWModelActive()
Local oModelDBH	:= oModel:GetModel("DBHDETAILS")
Local oModelDBI	:= oModel:GetModel("DBIDETAILS")
Local cFilAba	:= xFilial("SA2",oModelDBH:GetValue("DBH_FILABA"))
Local cFornec	:= oModelDBI:GetValue("DBI_FORNEC")
Local aSaveLines:= FWSaveRows()

If !Empty(cFornec)
	SA2->(dbSeek(cFilAba + cFornec))
	If Pergunte("FIC030",.T.)
		MsgRun(STR0012,STR0013,{|| Finc030("Fc030Con")})//"Aguarde..."//"Processando"
	EndIf
EndIf

FWRestRows( aSaveLines )
Return .T.

//--------------------------------------------------------------------
/*/{Protheus.doc} A181Histor()
Funcao que visualiza os parametros informados do processamento 
@author Leonardo Quintania
@since 28/01/2013
@version 1.0
@return aReturn
/*/
//--------------------------------------------------------------------
Function A181Histor()
Local aSaveLines := FWSaveRows()

FWExecView (STR0014, "MATA179", MODEL_OPERATION_VIEW ,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ , /*bCancel*/ )//"Parâmetros"

FWRestRows( aSaveLines )
Return .T.

//--------------------------------------------------------------------
/*/{Protheus.doc} A181Cal183()
Funcao que visualiza tela de alteração massiva
@author Leonardo Quintania
@since 28/01/2013
@version 1.0
@return aReturn
/*/
//--------------------------------------------------------------------
Function A181Cal183(oModel)
Local cTitulo   := STR0015//"Alteração Massiva"
Local cPrograma	:= "MATA183"
Local aSaveLines:= FWSaveRows(oModel)
Local oSaveModel:= FwModelActive(,.T.)

If oModel:GetOperation() == MODEL_OPERATION_VIEW
	Help(" ",1,"A181ALTMAS")//"Operação disponível somente para alteração."
Else
	FWExecView( cTitulo , cPrograma, MODEL_OPERATION_INSERT, /*oDlg*/, {|| .T. } ,{|| A181Massiv(oSaveModel),.T. } , /*nPercReducao*/, /*aEnableButtons*/, /*bCancel*/ , /*cOperatId*/, /*cToolBar*/, A181LoadFil() )
EndIf

FWRestRows( aSaveLines )
FwModelActive(oSaveModel)
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} A181LoadFil()
Realiza Load no Exec. View para enviar dados para outro Model
@author Leonardo Quintania
@since 29/12/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function A181LoadFil()
Local oModel    := FWLoadModel( "MATA183" )
Local oModelDB5	:= oModel:GetModel("DB5DETAILS")
Local oModelDBI	:= oModel:GetModel("DBIMASTER")
Local oModelDBH	:= FWModelActive()
Local cSelFil	:= oModelDBH:GetModel("DBHDETAILS"):GetValue("DBH_FILABA")
Local cSugest	:= FwFldGet("DBH_SUGEST")
Local nLinha	:= 0
Local aSaveLines := FWSaveRows()

BeginSQL Alias "DBHTMP"
	SELECT *
   	FROM %Table:DBH% DBH
   	WHERE DBH.DBH_FILIAL=%xFilial:DBH% AND DBH.DBH_SUGEST=%Exp:cSugest% AND DBH.%NotDel%
EndSQL

//-- Cria o objeto de View
oModel:SetOperation(3)                                 
oModel:Activate() 

//-------------------------------------------------------------------
// Preenche as linhas do Grid com novos dados
//-------------------------------------------------------------------
While !DBHTMP->(EOF())
	nLinha++
	If nLinha # 1
		oModelDB5:AddLine()
	EndIf
	oModelDB5:LoadValue("DB5_FILABA", DBHTMP->DBH_FILABA) 
	oModelDB5:LoadValue("DB5_NFILAB", PadR(FwFilialName(,DBHTMP->DBH_FILABA),TamSx3("DB5_NFILAB")[1])) 
	If AllTrim(cSelFil) == AllTrim(DBHTMP->DBH_FILABA) 
		oModelDB5:LoadValue("DB5_OK"	 , .T. )
	Else
		oModelDB5:LoadValue("DB5_OK"	 , .F. )
	EndIf
	DBHTMP->(dbSkip())
EndDo

//Força atualização na estrutura principal que obrigatoriamente deve sofrer modificações
oModelDBI:SetValue("DOCOMP","2")

oModelDB5:SetNoInsertLine( .T. )
oModelDB5:SetNoDeleteLine( .T. )
DBHTMP->(dbCloseArea())

FWRestRows( aSaveLines )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} A181Massiv()
Realiza Load no Exec. View para enviar dados para outro Model
@author Leonardo Quintania
@since 29/12/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function A181Massiv(oModel)
Local oMd183	:= FwModelActive()
Local oMd183DB5	:= oMd183:GetModel("DB5DETAILS")
Local oMd183DBI	:= oMd183:GetModel("DBIMASTER")
Local oModelDBH	:= oModel:GetModel("DBHDETAILS")
Local oModelDBI	:= oModel:GetModel("DBIDETAILS") 
Local nX		:= 0
Local nY		:= 0
Local nZ		:= 0

oMd183:SetCommit({ || .T.})

For nX:= 1 To oMd183DB5:GetQtdLine()
	oMd183DB5:GoLine( nX )
	If oMd183DB5:GetValue("DB5_OK")
		For nY:= 1 To oModelDBH:GetQtdLine()
			oModelDBH:GoLine( nY )
			If oModelDBH:GetValue("DBH_FILABA") == oMd183DB5:GetValue("DB5_FILABA")
				For nZ:= 1 To oModelDBI:GetQtdLine()
					oModelDBI:GoLine( nZ )
					oModelDBI:LoadValue("DBI_DOCOMP",oMd183DBI:GetValue("DOCOMP"))
					oModelDBI:LoadValue("DBI_COMPNA",oMd183DBI:GetValue("COMPNA"))
					oModelDBI:LoadValue("DBI_ENTRNA",oMd183DBI:GetValue("ENTRNA"))
				Next nZ
				oModelDBI:GoLine( 1 )
			EndIf
		Next nY
	EndIf
Next nX

Return

//--------------------------------------------------------------------
/*/{Protheus.doc} A181VldDoc()
Realiza criação de filtro da tabela SB1
@author Leonardo Quintania
@since 28/01/2013
@version 1.0
@return aReturn
/*/
//--------------------------------------------------------------------
Function A181VldDoc()
Local lRet 		:= .T.
Local cFornec	:= FwFldGet("DBI_FORNEC")   
Local cLoja		:= FwFldGet("DBI_LOJA")
Local cDocComp	:= FwFldGet("DBI_DOCOMP")
           
If cDocComp # "1" 
	If Empty(cFornec) .Or. Empty(cLoja) 
		Help(" ",1,"A179FILCOM")//"O fornecedor informado não está cadastrado na filial de compra.
		lRet := .F.		
	EndIf
EndIf

Return lRet       

//--------------------------------------------------------------------
/*/{Protheus.doc} A181VldSA2()
Realiza criação de filtro da tabela SB1
@author Leonardo Quintania
@since 28/01/2013
@version 1.0
@return aReturn
/*/
//--------------------------------------------------------------------
Function A181VldSA2()
Local lRet 		:= .T.
Local cFilDist	:= xFilial("SA2", FwFldGet("DBJ_FILDIS") )
Local cFilAba	:= xFilial("SA2", FwFldGet("DBI_FILABA") )
Local cFornec	:= FwFldGet("DBI_FORNEC")
Local cLoja		:= FwFldGet("DBI_LOJA")
Local cCompra	:= FwFldGet("DBI_COMPNA")

If ("DBI_FORNEC" $ ReadVar() .And. !Empty(cFornec)) .Or. !Empty(cFornec)
	If !SA2->(dbSeek(If(cCompra=="1",cFilDist,cFilAba)+cFornec+If(Empty(cLoja),"",cLoja)))
		Help(" ",1,"A179FORNEC")//"O fornecedor informado não está cadastrado na filial de compra.
		lRet:= .F.
	Else
		If Empty(SA2->A2_COND)
			Help(" ",1,"A179A2COND")//"Este fornecedor não possui condição de pagamento.      
			lRet:= .F.
		EndIf
	EndIf
EndIf

Return lRet

//--------------------------------------------------------------------
/*/{Protheus.doc} A181SldDis()
Recalcula saldo a distribuir conforme necessidade informada
@author Leonardo Quintania
@since 28/01/2013
@version 1.0
@return aReturn
/*/
//--------------------------------------------------------------------
Function A181SldDis(oModel,cField,xConteud,nLine,xOldValue)
Local oMaster		:= oModel:GetModel()
Local oModelDBH	:= oMaster:GetModel("DBHDETAILS")
Local oModelDBI	:= oMaster:GetModel("DBIDETAILS")
Local aSaveLines := FWSaveRows(oMaster)
Local cProduto	:= FwFldGet("DBI_PRODUT")	
Local nX			:= 0
Local nY			:= 0
Local nSldDis		:= 0
Local nNecTot		:= A181CalNec(oModel,cProduto)
Local nNecLine	:= 0
Local lRet 		:= .T.
Local nPrcTot		:= 0

For nX:= 1 To oModelDBH:GetQtdLine()
	oModelDBH:GoLine( nX )
	nPrcTot := 0
	For nY:= 1 To oModelDBI:GetQtdLine()
		oModelDBI:GoLine( nY )
		If cProduto == oModelDBI:GetValue("DBI_PRODUT")
			If !Empty(oModelDBI:GetValue("DBI_SLDDIS"))
				nSldDis:= (oModelDBI:GetValue("DBI_SLDDIS")+ xOldValue) - xConteud 
			Else
				nSldDis:= oModelDBI:GetValue("DBI_SLDFIS")-nNecTot
				oModelDBI:LoadValue("DBI_SLDDIS", Max(0,nSldDis ) )
			EndIf
			oModelDBI:LoadValue("DBI_QTDCOM", Max(0,oModelDBI:GetValue("DBI_NECINF")- Max(0,(oModelDBI:GetValue("DBI_SLDFIS")- nNecLine ) ) ) )
			oModelDBI:LoadValue("DBI_SLDDIS", Max(0,nSldDis ) )
			nNecLine:= nNecLine + oModelDBI:GetValue("DBI_NECINF")
		EndIf		
		nPrcTot += ( oModelDBI:GetValue("DBI_QTDCOM") * oModelDBI:GetValue("DBI_PRECO") )
	Next nY
	oModelDBH:LoadValue("DBH_VALTOT",nPrcTot)
	oModelDBI:GoLine( 1 )
Next nX

FWRestRows( aSaveLines )

Return lRet


//--------------------------------------------------------------------
/*/{Protheus.doc} A181CalNec()
Retorna o valor total da necessidade do produto em todas as filiais
@author Leonardo Quintania
@since 28/01/2013
@version 1.0
@return aReturn
/*/
//--------------------------------------------------------------------
Function A181CalNec(oModel,cProduto)
Local oMaster		:= oModel:GetModel()
Local oModelDBH	:= oMaster:GetModel("DBHDETAILS")
Local oModelDBI	:= oMaster:GetModel("DBIDETAILS")
Local aSaveLines := FWSaveRows(oMaster)
Local nX			:= 0
Local nY			:= 0
Local nTotNec		:= 0

cProduto := FwFldGet("DBI_PRODUT")	

For nX:= 1 To oModelDBH:GetQtdLine()
	oModelDBH:GoLine( nX )
	For nY:= 1 To oModelDBI:GetQtdLine()
		oModelDBI:GoLine( nY )
		If cProduto == oModelDBI:GetValue("DBI_PRODUT")
			nTotNec+= oModelDBI:GetValue("DBI_NECINF")
		EndIf		
	Next nY
Next nX

FWRestRows( aSaveLines )

Return nTotNec

//--------------------------------------------------------------------
/*/{Protheus.doc} A181SldTra()
Recalcula saldo a distribuir conforme necessidade informada
@author Leonardo Quintania
@since 28/01/2013
@version 1.0
@return aReturn
/*/
//--------------------------------------------------------------------
Function A181SldTra(oModel,cField,xConteud,nLine,xOldValue)
Local oMaster		:= oModel:GetModel()
Local oModelDBH	:= oMaster:GetModel("DBHDETAILS")
Local oModelDBI	:= oMaster:GetModel("DBIDETAILS")
Local aSaveLines := FWSaveRows(oMaster)
Local cProduto	:= ""
Local nX			:= 0
Local nY			:= 0
Local lRet 		:= .T.

cProduto := FwFldGet("DBI_PRODUT")	

For nX:= 1 To oModelDBH:GetQtdLine()
	oModelDBH:GoLine( nX )
	If lRet
		For nY:= 1 To oModelDBI:GetQtdLine()
			oModelDBI:GoLine( nY )
			If cProduto == oModelDBI:GetValue("DBI_PRODUT")
				If ((oModelDBI:GetValue("DBI_SLDDIS")+ xOldValue) - xConteud 	) >= 0 
					oModelDBI:LoadValue("DBI_SLDDIS",(oModelDBI:GetValue("DBI_SLDDIS")+ xOldValue) - xConteud 	)						
				Else
					Help(" ",1,"QTDEV")//Quantidade solicitada e maior que o saldo disponivel.
					lRet := .F.
				EndIf
				Exit
			EndIf		
		Next nY
	EndIf
Next nX

FWRestRows( aSaveLines )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A181IniSld()
Inicializa Nome dos campos
@author Leonardo Quintania
@since 28/01/2013
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function A181IniSld(cFilDist,cProduto)
Local oModel   	:= FWModelActive()
Local nSaldo		:= 0  
Local aAreaSB2	:= SB2->(GetArea())

If ValType(oModel) != "U"
	If oModel:GetOperation() != MODEL_OPERATION_INSERT
		SB2->(dbSetOrder(1))
		SB2->(dbSeek(xFilial("SB2",cFilDist)+cProduto))
		While SB2->(!Eof())  .And. SB2->(B2_FILIAL+B2_COD) == xFilial("SB2",cFilDist)+cProduto
			nSaldo += SaldoSB2()
		SB2->(DbSkip())
		EndDo	
	EndIf
EndIf

RestArea(aAreaSB2)

Return nSaldo

//-------------------------------------------------------------------
/*/{Protheus.doc} A181ActMod()
Realiza soma do preco e alimenta o campo DBH_VALTOT
@author Leonardo Quintania
@since 29/12/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function A181ActMod(oModel)
Local oMaster		:= oModel:GetModel()
Local oModelDBH	:= oMaster:GetModel("DBHDETAILS")
Local oModelDBI	:= oMaster:GetModel("DBIDETAILS")
Local aSaveLines	:= FWSaveRows()
Local cDbj_FilDis	:= FwFldGet("DBJ_FILDIS")
Local lDbj_EstSeg	:= DBJ->(FieldPos("DBJ_ESTSEG")) > 0 .And. FwFldGet("DBJ_ESTSEG")
Local lDbj_ConEst	:= FwFldGet("DBJ_CONEST")
Local lDbj_Reserv	:= FwFldGet("DBJ_RESERV")
Local lDbj_Empenh	:= FwFldGet("DBJ_EMPENH")
Local lDbj_PrvEnt	:= FwFldGet("DBJ_PRVENT")
Local lDbj_PdcArt	:= FwFldGet("DBJ_PDCART")
Local lDbj_SldTra	:= FwFldGet("DBJ_SLDTRA")
Local lA179ARMZ  	:= ExistBlock("A179ARMZ")
Local nOperation	:= oModel:GetOperation()
Local nI			:= 0
Local nJ			:= 0
Local nTot			:= 0
Local nSldDis		:= 0
Local lRet			:= .F.
Local lEfet		:= IsInCallStack("A181EFET") //Variavel utilizada para saber se foi utilizada a opção de efetivação.
Local lCalc		:= IsInCallStack("A179CALCEN") //Calculando as filiais
Local lExistSldF	:= DBI->(FieldPos("DBI_SLDFIS")) > 0

If lExistSldF .And. !lEfet .And. FwFldGet("DBJ_TPAGLU") == "1" //Se não for efetivação prossegue com a atualização dos saldos.
	If(nOperation == MODEL_OPERATION_UPDATE)
		If !lCalc
			lRet:= MsgYesNo("O saldo atual pode estar desatualizado em relação a data da sugestão. Deseja atualizar os saldos das filiais?. Este procedimento pode demorar alguns minutos.","Atenção")//"O saldo atual pode estar desatualizado em relação a data da sugestão. Deseja atualizar os saldos das filiais?. Este procedimento pode demorar alguns minutos."//"Atenção"
		Else
			lRet:= .T.
		EndIf
		//Calcula valor total 
		If lRet
			For nI:= 1 To oModelDBH:GetQtdLine()
				oModelDBH:GoLine( nI )
				For nJ:= 1 To oModelDBI:GetQtdLine()
					oModelDBI:GoLine( nJ )
					nSldDis:= A179SldFil(cDbj_FilDis,oModelDBI:GetValue("DBI_PRODUT"),.T.,lDbj_EstSeg,lDbj_ConEst,lDbj_Reserv,lDbj_Empenh,lDbj_PrvEnt,lDbj_PdcArt,lDbj_SldTra,lA179ARMZ)
					oModelDBI:LoadValue("DBI_SLDFIS",Max(nSldDis,0))
				Next nJ
				oModelDBI:GoLine( 1 )
			Next nI
		EndIf
	EndIf
EndIf
FWRestRows( aSaveLines )

Return .T.

//--------------------------------------------------------------------
/*/{Protheus.doc} A181VldSld()
Realiza criação de filtro da tabela SB1
@author Leonardo Quintania
@since 28/01/2013
@version 1.0
@return aReturn
/*/
//--------------------------------------------------------------------
Function A181VldSld()
Local lRet 		:= .T.
Local nSldDistri	:= FwFldGet("DBI_SLDFIS")
Local nSldTransf	:= FwFldGet("DBI_SLDTRA")
Local aSaveLines := FWSaveRows()

If nSldTransf > nSldDistri
	Help(" ",1,"QTDEV")//Quantidade solicitada e maior que o saldo disponivel.
	lRet:= .F.
EndIf

FWRestRows( aSaveLines )
Return lRet

//--------------------------------------------------------------------
/*/{Protheus.doc} A181Efet()
Instancia os modelos de dados da rotina Central de Compras - DBJ/DBH/DBI
@author Rodrigo Toledo
@since 22/02/2013
@version 1.0
@return aReturn
/*/
//--------------------------------------------------------------------
Function A181Efet()
Local oModel		:= Nil
Local cSugest		:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Instancia modelo de dados(Model) do Central de Compras - DBH e DBI  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel := FWLoadModel("MATA181")
oModel:SetOperation(4)
If (lRet := oModel:Activate())
	cSugest := oModel:GetModel("DBJMASTER"):GetValue("DBJ_SUGEST")
	If MsgYesNo(STR0017 + cSugest + ' ?',STR0016)//'Central de Compras'//'Confirma a efetivação da sugestão de compra: '
		BEGIN TRANSACTION
			oProcess := MSNewProcess():New( { | lEnd | lOk := A181GerDoc( @lEnd,oModel,cSugest) }, STR0019, STR0018, .F. ) //'Aguarde, gerando os documentos...'//'Efetivando'
			oProcess:Activate()
		END TRANSACTION()
	EndIf
EndIf    

Return .T.

//--------------------------------------------------------------------
/*/{Protheus.doc} A181GerDoc()
Efetiva as necessidades e cria os documentos(Solicitacao, Pedido de Compra ou Pedido de Venda)
@author Rodrigo Toledo
@since 22/02/2013
@version 1.0
@return aReturn
/*/
//--------------------------------------------------------------------
Static Function A181GerDoc(lEnd,oModel,cSugest)
Local oModelDBH	:= NIL
Local oModelDBI	:= NIL

Local aAreaSC7	:= SC7->(GetArea())
Local aAreaSC1	:= SC1->(GetArea())
Local aAreaSB1	:= SB1->(GetArea())
Local aAreaDBI	:= DBI->(GetArea())
Local aCabDoc		:= {}
Local aItemDoc	:= {} 
Local aCliFor		:= {}
Local aRefImp  	:= {} 
Local aPedVenda	:= {}
Local aDocVenda	:= {}
Local aErro		:= {}    
local aQuebraPC	:= {}
local aQuebraSC	:= {}
Local aNecessCalc	:= {}
Local aMedicoes	:= {}
Local aGerado		:= {}
Local aQuebraSI	:= {}
Local aCabSolic	:= {}
Local aItemSolic	:= {}
Local aProds		:= {}
Local aFilial		:= {}

Local nI			:= 0
Local nX			:= 0
Local nY			:= 0
Local nA			:= 0
Local nSaveSX8 	:= GetSX8Len()
Local nTotal		:= 0
Local nQTDCOM		:= 0
Local nQtdComBk	:= 0
Local nSaldoGrd	:= 0
Local nSaldoPq	:= 0
Local nSldGerado	:= 0
Local nUsa			:= 0
Local nNecess		:= 0
Local nPos			:= 0
Local nCountBar1	:= 0
Local nCountBar2	:= 0
Local nLE			:= 0

Local cFilCompNa	:= ""
Local cFilEntrNa	:= ""
Local cNumDoc		:= " "
Local cQuery		:= ""
Local cItemDoc 	:= StrZero(0, Len( SC7->C7_ITEM ))
Local cNumSol		:= ""
Local cItemSol 	:= StrZero(0, Len( SC1->C1_ITEM ))
Local cErro		:= ""
Local cFilAntBkp	:= ""
Local cQuebra		:= ""
Local cAliasGrd	:= GetNextAlias()
Local cAliasPq	:= GetNextAlias()
Local cDbj_TpSug	:= oModel:GetModel("DBJMASTER"):GetValue("DBJ_TPSUG")
Local cDbj_FilDis	:= oModel:GetModel("DBJMASTER"):GetValue("DBJ_FILDIS")
Local cDbj_TsTran	:= oModel:GetModel("DBJMASTER"):GetValue("DBJ_TSTRAN")
Local cGroup1		:='%DBJ_FILDIS, DBI_COMPNA, DBI_ENTRNA,DBI_PRODUT%'
Local cGroup2		:='%DBJ_FILDIS, DBI_FILABA, DBI_COMPNA,DBI_ENTRNA,DBI_PRODUT%'
Local cOrder		:='%COMPNA, ENTRNA,DBI_PRODUT%'
Local cOrderPq	:='%DBI_COMPNA, DBI_ENTRNA,DB5_PRIORI,DBI_FORNEC,DBI_LOJA,DBI_DOCOMP,DBI_COND,DBI_PRECO%'
Local cUndRequi	:= SuperGetMv("MV_CCUNREQ",.F.,"")
Local cUser		:= Alltrim(RetCodUsr())
Local cCodCompr	:= ""

Local lRet			:= .F.
Local lLiberaPC	:= .F.
Local lQuebraPC	:= .T.
Local lQuebraSC	:= .T.
Local lComEntDis	:= .F.
Local lQuebra		:= .T.
Local lMvCcGct	:= SuperGetMV("MV_CCGCT",.F.,.F.)

Private lMsErroAuto	:= .F. 

SY1->(dbSetOrder(3))	
If SY1->(dbSeek(xFilial("SY1")+cUser))
	cCodCompr := SY1->Y1_COD
End

If FWFormCommit(oModel) 
	If cDbj_TpSug == "1"
		SB1->(dbSetOrder(1))
		//--------------------------------
		// Compra
		// GCT(Medição), AE, PC ou SC		
		//--------------------------------
		
		//QGrd (Aglutinada)
			//While QGrd
			//QPq (Dbi registros)
			//nSldGrd
			//If Parametro .and. comprana = entregana
				//nGerado := GeraGct()
				//nSldGrd -= nGerado
				//nSldPq := AtuSldPq(nGerado,nSldPq)
			//EndIf
			//If nSldGrd
				//nGerado := MatGeraAE()
				//nSldGrd -= nGerado
				//nSldPq := AtuSldPq(nGerado,nSldPq)
			//EndIf
			//GerarPC(nSldPq)	
			//QGrd->skip()
		//End

		BeginSQL Alias cAliasGrd
			SELECT 
					DBJ_FILDIS COMPNA, DBJ_FILDIS ENTRNA,DBI_PRODUT, SUM(DBI_QTDCOM) QTDCOM
				FROM 
					%table:DBI% DBI	
					JOIN %table:DBJ% DBJ ON 	
						DBJ.%NotDel% AND
						DBJ_FILIAL = %xfilial:DBJ% AND
						DBJ_SUGEST = DBI_SUGEST
				WHERE 
					DBI.%NotDel% AND 
					DBI_FILIAL = %xfilial:DBI% AND 
					DBI_SUGEST = %exp:cSugest% AND
					DBI_QTDCOM > 0 AND 
					DBI_COMPNA = '1' AND 
					DBI_ENTRNA = '1'
					
				GROUP BY %exp:cGroup1%
			UNION
				SELECT 
						CASE WHEN DBI_COMPNA = '1' 
							THEN DBJ_FILDIS
							ELSE DBI_FILABA 
						END COMPNA,
						CASE WHEN DBI_ENTRNA = '1' 
							THEN DBJ_FILDIS
							ELSE DBI_FILABA 
						END ENTRNA,
						DBI_PRODUT,SUM(DBI_QTDCOM) QTDCOM
					FROM 
						%table:DBI% DBI	
						JOIN %table:DBJ% DBJ ON 	 
							DBJ.%NotDel% AND
							DBJ_FILIAL = %xfilial:DBJ% AND
							DBJ_SUGEST = DBI_SUGEST
						WHERE 
							DBI.%NotDel% AND 
							DBI_FILIAL = %xfilial:DBI% AND 
							DBI_SUGEST = %exp:cSugest% AND
							DBI_QTDCOM > 0 AND  
								(DBI_COMPNA = '2' OR 
								 DBI_ENTRNA = '2')
					GROUP BY %exp:cGroup2%
				ORDER BY %exp:cOrder%							
		EndSql
		
		// - Process query Produtos.
		nCountBar1 := 0
		While (cAliasGrd)->(!Eof())	
			nCountBar1++
			(cAliasGrd)->(dbSkip())	
		End
		(cAliasGrd)->(dbGoTop())
		oProcess:SetRegua1(nCountBar1)
		
		While (cAliasGrd)->(!Eof())
			oProcess:IncRegua1(STR0033+(cAliasGrd)->DBI_PRODUT)			

			BeginSQL Alias cAliasPq
				SELECT 
						CASE	
							WHEN DBI_COMPNA = '1' THEN DBJ_FILDIS
		 	          		ELSE DBI_FILABA 
		 	          	END COMPNA,
	       			CASE
	       				WHEN DBI_ENTRNA = '1' THEN DBJ_FILDIS
	           			ELSE DBI_FILABA
	           		END ENTRNA,
						DBI_COMPNA, DBI_ENTRNA, DBJ_FILDIS, DBI_FILABA, DBI_DOCOMP, DBI_FORNEC,
					 	DBI_LOJA, DBI_COND, DBI_PRODUT, DBI_QTDCOM, DBI_PRECO, DBI.R_E_C_N_O_ DBIRECNO
					FROM 
						%table:DBI% DBI	
						JOIN %table:DBJ% DBJ ON 
							DBJ.%NotDel% AND
							DBJ_FILIAL = %xfilial:DBJ% AND
							DBJ_SUGEST = DBI_SUGEST
							
						JOIN  %table:DB5% DB5 ON 
							DB5.%NotDel% AND
							DB5_FILIAL = %xfilial:DB5% AND
							DB5_FILDIS = DBJ.DBJ_FILDIS AND 
							DB5_FILABA = DBI_FILABA	
							
						WHERE 
							DBI.%NotDel% AND 
							DBI_FILIAL = %xfilial:DBI% AND 
							DBI_SUGEST = %exp:cSugest% AND
							DBI_QTDCOM > 0 AND 
							(	CASE   
									WHEN DBI_COMPNA = '1' THEN DBJ_FILDIS
		 	          				ELSE DBI_FILABA 
		 	          			END ) = %exp:(cAliasGrd)->COMPNA% AND 
							(	CASE	
									WHEN DBI_ENTRNA = '1' THEN DBJ_FILDIS
		 	          				ELSE DBI_FILABA 
		 	          			END ) = %exp:(cAliasGrd)->ENTRNA% AND 
							DBI_PRODUT = %exp:(cAliasGrd)->DBI_PRODUT%
			EndSql
			
			// - Process query Produtos.
			nCountBar2 := 2 // Pc ou SC
			oProcess:SetRegua2(nCountBar2)
			nSaldoGrd := (cAliasGrd)->QTDCOM
			nLE := 0 
			cFilAntBkp := cFilAnt
			A179AltFil((cAliasGrd)->COMPNA)
			
			//--------------------------------------
			// Considera lote economico e embalagem
			//--------------------------------------
			If DBJ->(FieldPos("DBJ_LTEEMB")) > 0 .And.  DBJ->DBJ_LTEEMB
				aNecessCalc := CalcLote((cAliasGrd)->DBI_PRODUT,nSaldoGrd,"C")
				If Len(aNecessCalc) > 0
					For nX := 1 to Len(aNecessCalc)
						nLE += aNecessCalc[nX]
					Next nX
				EndIf					
			EndIf
			If nLE > 0 
				nLE -= nSaldoGrd
				nSaldoGrd += nLE
			EndIf	
			
			SB1->(dbSeek(xFilial("SB1")+(cAliasGrd)->DBI_PRODUT))
			If !SB1->B1_IMPORT = 'S' .And. cCodCompr <> '' 
				//--------------------------------
				// Existe Dicionario 11.I9
				//--------------------------------
				oProcess:IncRegua2(STR0038)//"Processando Contratos"
				If AliasInDic("CPM")
					//-------------------
					// Gera Medição GCT
					//-------------------
					aGerado := {}
					aEval(aMedicoes,{|x| IIF(x[1] == (cAliasGrd)->DBI_PRODUT  .And. x[2] == (cAliasGrd)->COMPNA,Aadd(aGerado,{x[3],x[4]}),Nil)}) 
					If Len(aGerado) > 0 //--Verifica se ja ocorreram medições para o produto
						nSldGerado := 0
						For nX = 1 to Len(aGerado)
							nSldGerado	+= aGerado[nX][1]
						Next nX
						nSaldoGrd -= nSldGerado
						If Len(aGerado) > 0
							nSaldoPq := a181ASldPq(aGerado,nSaldoPq,cAliasPq,"5"/*Medição*/,cSugest)
						EndIf				
					End	
	
					If lMvCcGct .And. ( (cAliasGrd)->COMPNA == (cAliasGrd)->ENTRNA )
						aGerado := MatGeraGCT((cAliasGrd)->DBI_PRODUT,nSaldoGrd,@aMedicoes,DBJ->DBJ_DIASCO,"MATA181")
						nSldGerado := 0
						For nX = 1 to Len(aGerado)
							nSldGerado	+= aGerado[nX][1]
						Next nX
						nSaldoGrd -= nSldGerado
						If Len(aGerado) > 0
							nSaldoPq := a181ASldPq(aGerado,nSaldoPq,cAliasPq,"5"/*Medição*/,cSugest)
						EndIf 		
					EndIf
					//-------------------------------
					// Gera Autorização de Entrega
					//-------------------------------
					If nSaldoGrd > 0  .And. SB1->B1_CONTRAT $ 'SA'
						aGerado := MatGeraAE((cAliasGrd)->DBI_PRODUT,nSaldoGrd,{{"FILENT",(cAliasGrd)->ENTRNA}},"MATA181")	
						nSldGerado := 0
						For nX = 1 to Len(aGerado)
							nSldGerado	+= aGerado[nX][1]
						Next nX
						nSaldoGrd -= nSldGerado
						If Len(aGerado) > 0
							nSaldoPq := a181ASldPq(aGerado,nSaldoPq,cAliasPq,"3"/*AE*/,cSugest)
						EndIf	
					EndIf		
				EndIf
				//-------------------------------
				// Gera Pc ou SC (Conforme DBJ)		
				//-------------------------------
				oProcess:IncRegua2(STR0039) //"Processando Solicitações e Pedidos de Compras"
				If nSaldoGrd > 0
					If nSaldoGrd < nLE 
						nLE := nSaldoGrd
					EndIf
					a181GerCom(nSaldoGrd,nSaldoPq,cAliasGrd,cAliasPq,cSugest,@aQuebraPC,@aQuebraSC,nLE)
				EndIf
			ElseIf cUndRequi <> '' .And. cCodCompr <> ''
				MontaImp(nSaldoGrd,nSaldoPq,cAliasGrd,cAliasPq,cSugest,@aQuebraSI,@aCabSolic,@aItemSolic,@aProds,@aFilial)
			Else
				Help(" ",1,"A181COMP") //A Solicitação não pode ser gerada, pois, existem informações pendentes. // Verifique se o usuário é um comprador e se parâmetro MV_CCUNREQ está configurado com a Unidade Requisitante.
			EndIf					
			A179AltFil(cFilAntBkp)
			(cAliasPq)->(DbCloseArea())
			(cAliasGrd)->(DbSkip())
		End
		a181GerImp(aCabSolic,aItemSolic,aFilial,cSugest)
		(cAliasGrd)->(DbCloseArea())
	ElseIf cDbj_TpSug == "2"
		oModelDBH := oModel:GetModel("DBHDETAILS")
		oModelDBI := oModel:GetModel("DBIDETAILS")
		//--------------------------
		// Transferencia (Doc Venda)			
		//--------------------------
		oProcess:SetRegua1(oModelDBH:GetQtdLine())
		//--------------------------------------------------------------------------------
		// Seta a quantidade de registros para ser utilizado na barra de processamento 
		//--------------------------------------------------------------------------------
		For nI:= 1 To oModelDBH:GetQtdLine()
			oModelDBH:GoLine(nI)
			oProcess:IncRegua1(STR0020) //'Aguarde... Gerando os documentos da filial abastecida'//"Aguarde... Gerando os documentos para filial abastecida..."
			For nX:=1 To oModelDBI:GetQtdLine() 
				oModelDBI:GoLine(nX)
				If cDbj_FilDis == oModelDBI:GetValue("DBI_FILABA") // Não permite gera PV para ela propia.
					Loop
				EndIf
				cFilCompNa := IIf(oModelDBI:GetValue("DBI_COMPNA") == "1",cDbj_FilDis,oModelDBI:GetValue("DBI_FILABA"))
				cFilEntrNa := IIf(oModelDBI:GetValue("DBI_ENTRNA") == "1",cDbj_FilDis,oModelDBI:GetValue("DBI_FILABA"))
				SB1->(dbSetOrder(1))
				DBI->(dbSetOrder(1))
				SB1->(dbSeek(xFilial("SB1",cFilEntrNa)))
				DBI->(dbSeek(xFilial("DBI",cFilEntrNa)+cSugest))
				If cDbj_TpSug == "2" .And. oModelDBI:GetValue("DBI_SLDTRA") > 0 
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Gera o Pedido de Venda ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aCliFor := {'', '', ''}
					aCliFor[1] := oModelDBI:GetValue("DBI_FORNEC")
					aCliFor[2] := oModelDBI:GetValue("DBI_LOJA")
					aCliFor[3] := oModelDBI:GetValue("DBI_COND")
					If AScan(aPedVenda, {|x| x[1,3,2] + x[1,4,2] == aCliFor[1] + aCliFor[2]} ) == 0
						cNumDoc	:= Criavar('C5_NUM',.T.)
						While ( GetSX8Len() > nSaveSX8) 
							ConfirmSx8() 
						EndDo
						AAdd(aPedVenda, Array(2))
						ATail(aPedVenda)[1] := {}
						ATail(aPedVenda)[2] := {}
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Monta o cabecalho do pedido de venda ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						AAdd( ATail(aPedVenda)[1], {"C5_NUM"		, cNumDoc		, NIL})
						AAdd( ATail(aPedVenda)[1], {"C5_TIPO"		, 'N'			, NIL})
						AAdd( ATail(aPedVenda)[1], {"C5_CLIENTE"	, aCliFor[1]	, NIL})
						AAdd( ATail(aPedVenda)[1], {"C5_LOJACLI"	, aCliFor[2]	, NIL})
						AAdd( ATail(aPedVenda)[1], {"C5_TIPOCLI"	, 'F'			, NIL})
						AAdd( ATail(aPedVenda)[1], {"C5_CONDPAG"	, aCliFor[3]	, NIL})
						cItemPV := StrZero(0, Len(SC6->C6_ITEM))
					EndIf
					cItemPV := Soma1(cItemPV)
					//Consulta se cadastro possui TES Inteligente
					cTes	 := MaTesInt(2,M->DBJ_TPOPER,aCliFor[1],aCliFor[2],,oModelDBI:GetValue("DBI_PRODUT"))
					AAdd( ATail(aPedVenda)[2],{	{ "C6_NUM"		, cNumDoc									, NIL },;
													{ "C6_ITEM"	, cItemPV									, NIL },;
													{ "C6_TES"		, Iif(!Empty(cTes),cTes,cDbj_TsTran)	, NIL },;
													{ "C6_PRODUTO", oModelDBI:GetValue("DBI_PRODUT")		, NIL },;
													{ "C6_QTDVEN"	, oModelDBI:GetValue("DBI_SLDTRA")		, NIL },;
													{ "C6_PRUNIT"	, oModelDBI:GetValue("DBI_PRECO")		, NIL }} )
													
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualiza o numero do documento  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If AliasInDic("CPM")
						A181GRVCPM(cSugest,oModelDBI:GetValue("DBI_FILABA"),oModelDBI:GetValue("DBI_PRODUT"),cNumDoc,"4",cDbj_FilDis)
					Else
						DBI->(dbSeek(xFilial("DBI")+cSugest+oModelDBI:GetValue("DBI_FILABA")+oModelDBI:GetValue("DBI_PRODUT")))
						RecLock("DBI",.F.)
						DBI->DBI_NUMDOC := cNumDoc
						DBI->(MsUnlock())				
					EndIf
				EndIf
			Next nX
		Next nI
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o controle de alcadas e envia a mensagem do pedido de compra para o TOTVS Colaboracao  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If Len(aQuebraPC) > 0
		SC7->(dbSetOrder(3))
		For nX := 1 To Len(aQuebraPC)
			SC7->(dbSeek(aQuebraPC[nX][4]))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifico o controle de alcadas  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lLiberaPC := MaAlcDoc({SC7->C7_NUM,"PC",aQuebraPC[nX][5],,,SC7->C7_APROV,,SC7->C7_MOEDA,SC7->C7_TXMOEDA,SC7->C7_EMISSAO},dDataBase,1)
			While !SC7->(Eof()) .And. SC7->(C7_FILIAL+C7_FORNECE+C7_LOJA+C7_NUM) == aQuebraPC[nX][4]
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifico o controle de alcadas  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cQuery := "UPDATE "
				cQuery += RetSqlName("SC7")+" "	
				cQuery += "SET C7_CONAPRO = '"+ IIf(!lLiberaPC .Or. GetNewPar("MV_SIGAGSP","0") == "1" , "B" , "L" ) + "' "
				cQuery += "WHERE C7_FILIAL='"+xFilial("SC7",cFilCompNa)+"' AND C7_NUM='"+SC7->C7_NUM+"' AND D_E_L_E_T_=' '"
				TcSqlExec(cQuery)	
				SC7->(dbSkip())
			EndDo
		Next nX
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava o pedido de venda via ExecAuto()³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aPedVenda) > 0
		cFilAntBkp := cFilAnt
		A179AltFil(cDbj_FilDis) //Realiza alteração para a filial distribuidora
		A181PedVend(aPedVenda) //Efetua entrada do pedido de venda
		A179AltFil(cFilAntBkp) //Retorna para a filial logada
	EndIf

	If lMsErroAuto
		MostErCCom(cErro) //"Os produtos a seguir não foram efetivados pois ocorreram os seguintes erros: "
		DisarmTransaction()
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza a FLAG da sugestao de compra para que nao seja mas calculado  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DBJ->(dbSetOrder(1))
		DBJ->(dbSeek(xFilial("DBJ")+cDbj_FilDis+cSugest))
		RecLock("DBJ",.F.)
		DBJ->DBJ_FLAG := "2"
		DBJ->(MsUnlock())
	EndIf
EndIf
RestArea(aAreaSC7)
RestArea(aAreaSC1)
RestArea(aAreaSB1)
RestArea(aAreaDBI)
Return lRet
                           
//--------------------------------------------------------------------
/*/{Protheus.doc} A181VisDoc()
Visualiza os documento que foram gerados pelo Central de Compras
@author Rodrigo Toledo
@since 28/02/2013
@version 1.0
@return aReturn
/*/
//--------------------------------------------------------------------
Function A181VisDoc()
Local aArea		:= GetArea()
Local cFilDoc		:= IIf(FwFldGet("DBI_COMPNA") == "1",FwFldGet("DBJ_FILDIS"),FwFldGet("DBH_FILABA"))
Local cFilAba		:= FwFldGet("DBH_FILABA")
Local cSugest		:= FwFldGet("DBJ_SUGEST")
Local cProd		:= FwFldGet("DBI_PRODUT")
Local cTpSug 		:= ''
Local cDocCom		:= ''
Local cNumDoc		:= ''
Local cCpmTp		:= ''
Local cFilDocBkp	:= '' 

// Foi necessario criar essas variaveis para que fosse possivel usar a funcao padrao do sistema A120Pedido()
Private aRotina   	:= {}
Private INCLUI      := .F.
Private ALTERA      := .F.
Private nTipoPed    := 1  
Private cCadastro   := STR0027  
Private l120Auto    := .F.  

//--Monta o aRotina para compatibilizacao
AAdd( aRotina, { '' , '' , 0, 1 } )
AAdd( aRotina, { '' , '' , 0, 2 } )
AAdd( aRotina, { '' , '' , 0, 3 } )
AAdd( aRotina, { '' , '' , 0, 4 } )
AAdd( aRotina, { '' , '' , 0, 5 } )

If AliasInDic("CPM")	
	cNumDoc := FwFldGet("CPM_NUMDOC")
	cCpmTp	 := FwFldGet("CPM_TIPO")
	If  Empty(cNumDoc)
		DBI->(dbSetOrder(1)) //	DBI_FILIAL+DBI_SUGEST+DBI_FILABA+DBI_PRODUT
		If	DBI->(dbSeek(xFilial("DBI")+cSugest+cFilAba+cProd))
			If !Empty(DBI->(DBI_NUMDOC))
				MsgInfo(STR0030) //Rodar compatibilizador
			Else
				MsgInfo(STR0028)	//Não existe documento gerado para esse produto.			
			EndIf
		EndIf
	Else
		cFilDocBkp:= cFilDoc
		A179AltFil(cFilDoc)
		If cCpmTp == '1' //--Visualizacao da Solicitacao de Compras			
			If SC1->(DbSeek(xFilial("SC1")+cNumDoc))
				A110Visual	("SC1",SC1->(Recno()),2)
			EndIf
		ElseIf cCpmTp $ '23' //--Visualizacao do Pedido de Compra ou Autorização de Entrega
			If SC7->(DbSeek(xFilial("SC7")+cNumDoc)) 
				A120Pedido("SC7",SC7->( Recno()),2)
			EndIf
		ElseIf cCpmTp $ '4'  //--Visualizacao do Pedido de Vendas
			If SC5->(DbSeek( xFilial("SC5") + cNumDoc))
				A410Visual	("SC5",SC5->(Recno()),2)
			EndIf		
		Else //--Visualizacao da Medição de Contrato
			dbSelectArea("CND")
			dbSetOrder(4)
			If CND->(dBSeek(xFilial("CND")+cNumDoc))
				CN130Manut("CND",CND->( Recno() ),2)
			Endif 
		EndIf  
		A179AltFil(cFilDocBkp)    	
	EndIf	
Else
	//--Roda Dicionario 11.8
	cTpSug	:= FwFldGet("DBJ_TPSUG")
	cDocCom:= FwFldGet("DBI_DOCOMP")
	cNumDoc:= FwFldGet("DBI_NUMDOC")
	
If !Empty(cNumDoc)   
	cFilDocBkp:= cFilDoc
	A179AltFil(cFilDoc)	
	If cTpSug == "1"
		If cDocCom == "1"
			If SC1->( DbSeek( xFilial("SC1") + cNumDoc ) )
				//--Visualizacao da Solicitacao de Compras
				A110Visual	( "SC1", SC1->( Recno() ), 2 )
			EndIf		
		Else
			If SC7->( DbSeek( xFilial("SC7") + cNumDoc ) )
				//--Visualizacao do Pedido de Compra
				A120Pedido( "SC7", SC7->( Recno() ), 2 )
			EndIf
		EndIf
	Else
		If SC5->( DbSeek( xFilial("SC5") + cNumDoc ) )
			//--Visualizacao do Pedido de Vendas
			A410Visual	( "SC5", SC5->( Recno() ), 2 )
		EndIf		
	EndIf                
	A179AltFil(cFilDocBkp)
Else
	 MsgInfo(STR0028)//"Não existe documento gerado para esse produto.
EndIf	
EndIf

RestArea(aArea)

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} A181GRVCPM(cSugest,cFilAba,cProd,cNumDoc,cTipo,cFilProc)
Grava o documento gerado na tabela CPM. 
@author antenor.silva
@since 18/11/2013
@version 1.0
@return Nil
/*/
//-------------------------------------------------------------------
Function A181GRVCPM(cSugest,cFilAba,cProd,cNumDoc,cTipo,cFilProc)
Local aAreaCPM	:= CPM->(GetArea())

Default cFilProc := cFilAnt

Begin Transaction
	RecLock("CPM",.T.)
	CPM->CPM_FILIAL	:=	xFilial("CPM",cFilProc)
	CPM->CPM_SUGEST	:=	cSugest
	CPM->CPM_FILABA	:=	cFilAba
	CPM->CPM_PRODUT	:=	cProd
	CPM->CPM_NUMDOC	:=	cNumDoc
	CPM->CPM_TIPO 	:=	cTipo
	CPM->(MsUnLock())
End Transaction()    
RestArea(aAreaCPM)		

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} A181EXCCPM(cTipo,cNumDoc)
Exclui o documento gerado na tabela CPM quando houver uma exclusão na SC1, SC7 e SC5. 
Tipo: 
	1=Solicitacao de Compra
	2=Pedido de Compra
	3=Autorizacao de Entrega
	4=Pedido de Venda 
@author antenor.silva
@since 18/11/2013
@version 1.0
@return Nil
/*/
//-------------------------------------------------------------------
Function A181EXCCPM(cTipo,cNumDoc)
Local aAreaCPM	:= CPM->(GetArea())

CPM->(dbSetOrder(2)) //CPM_FILIAL+CPM_TIPO+CPM_NUMDOC
If CPM->(dbSeek(xFilial("CPM")+cTipo+cNumDoc))
	While !CPM->(Eof()) 
		If CPM->(dbSeek(xFilial("CPM")+cTipo+cNumDoc))
			RecLock("CPM", .F.)
			CPM->(dbDelete())
			CPM->(MsUnLock())
			CPM->(dbSkip())
		Else
			Exit
		EndIf
	End
EndIf
RestArea(aAreaCPM)

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} a181GerCom(nSaldoGrd,nSldPq,cAlias,cTipo,cSugest)
Função para gerar documentos de compras.
@author alexandre.gimenez
@since 25/11/2013
@version 1.0
@return Nil
/*/
//-------------------------------------------------------------------
Static Function a181GerCom(nSaldoGrd,nSaldoPq,cAliasGrd,cAliasPq,cSugest,aQuebraPC,aQuebraSC,nLE)
Local aRefImp  	:= {} 
Local aEntSB1		:= MTGETFEC("SB1","B1")
Local nSaveSX8 	:= GetSX8Len()
Local cFilCompNa	:= (cAliasGrd)->COMPNA
Local cFilEntrNa	:= (cAliasGrd)->ENTRNA
Local cNumSC		:= ""
Local cItemSC 	:= ""
Local cNumPC		:= ""
Local cItemPC		:= "" 
Local nQtdeSC		:= 0
Local nQtdePC		:= 0
Local nPrcQbr		:= 0
Local nY			:= 0 
Local nP			:= 0
Local lFirst		:= .T.
Local cFornec		:= ""
Local cLoja		:= ""
Local cCond		:= ""
Local lForcaLE	:= nLE > 0 .And. (cAliasPq)->DBI_DOCOMP <> '1' 	

While (cAliasPq)->(!(EOF())) .Or. lForcaLE
	//-- Verifica quebra de documentos
	If ((cAliasPq)->DBI_DOCOMP == "1" .Or. lForcaLE) .And. Empty(cNumSC)
		If lForcaLE
			If ( nPosSC := aScan(aQuebraSC,{|x| x[1] == DBJ->(DBJ_COMPRA+DBJ_ENTREG)} ) ) == 0
				aAdd(aQuebraSC,{ DBJ->(DBJ_COMPRA+DBJ_ENTREG),CriaVar("C1_NUM",.T.),StrZero(0,Len(SC1->C1_ITEM))})
				nPosSC := Len(aQuebraSC)
			EndIf			
		Else
			If ( nPosSC := aScan(aQuebraSC,{|x| x[1] == (cAliasPq)->(DBI_COMPNA+DBI_ENTRNA)} ) ) == 0
				aAdd(aQuebraSC,{(cAliasPq)->(DBI_COMPNA+DBI_ENTRNA),CriaVar("C1_NUM",.T.),StrZero(0,Len(SC1->C1_ITEM))})
				nPosSC := Len(aQuebraSC)
			EndIf
		EndIf
		cNumSC  := aQuebraSC[nPosSC,2]
		cItemSC := Soma1(aQuebraSC[nPosSC,3])
		aQuebraSC[nPosSC,3] := cItemSC
		
		//-- Tratamento para quando estoura qtde de itens
		If cItemSC == Replicate("9",Len(SC1->C1_ITEM))
			aDel(aQuebraSC,nPosSC)
			aSize(aQuebraSC,Len(aQuebraSC)-1)
		EndIf		
	ElseIf (cAliasPq)->DBI_DOCOMP == "2" .And. (Empty(cNumPC) .Or. !Empty(nPrcQbr))
		If (nPosPC := aScan(aQuebraPC,{|x| x[1] == (cAliasPq)->(DBI_COMPNA+DBI_ENTRNA+DBI_FORNEC+DBI_LOJA+DBI_COND)})) == 0
			aAdd(aQuebraPC,{(cAliasPq)->(DBI_COMPNA+DBI_ENTRNA+DBI_FORNEC+DBI_LOJA+DBI_COND),CriaVar("C7_NUM",.T.),StrZero(0,Len(SC7->C7_ITEM)),/*Chave Colaboração*/"",/*Valor Total*/""})
			nPosPC := Len(aQuebraPC)
		EndIf
		cNumPC	:= aQuebraPC[nPosPC,2]
		cItemPc:= Soma1(aQuebraPC[nPosPC,3])
		aQuebraPC[nPosPC,3] := cItemPC
	EndIf
	
	//--------------------------------------------
	// Importante: Ordem de Quebra invertida,
	// para forçar while e processar solicitação
	// e pedido em momentos diferentes.
	//---------------------------------------------
	If lForcaLE
		nQtdeSC := nLE
	Else
		If (cAliasPq)->DBI_DOCOMP == '2'
			nPrcQbr := (cAliasPq)->DBI_PRECO
			cFornec := (cAliasPq)->DBI_FORNEC	
			cLoja	 := (cAliasPq)->DBI_LOJA
			cCond   := (cAliasPq)->DBI_COND
	
			While (cAliasPq)->(!(EOF())) .And. nPrcQbr == (cAliasPq)->DBI_PRECO  			
				If lFirst 
					nQtdePC += IIF(nSaldoPq == 0,(cAliasPq)->DBI_QTDCOM,nSaldoPq)
					lFirst := .F.
				Else
					nQtdePC += (cAliasPq)->DBI_QTDCOM
				EndIf
				
				If AliasInDic("CPM")
					A181GrvCPM(cSugest,(cAliasPq)->DBI_FILABA,(cAliasPq)->DBI_PRODUT,cNumPC,(cAliasPq)->DBI_DOCOMP)
				Else
					DBI->(dbGoTo((cAliasPq)->DBIRECNO))
					RecLock("DBI",.F.)
					DBI->DBI_NUMDOC := cNumPC
					DBI->(MsUnlock())
				EndIf
				(cAliasPq)->(dbSkip())
			End
			//--Atualiza Quebra Totvs Colaboração
			aQuebraPc[nPosPC][4] := xFilial("SC7")+cFornec+cLoja+cNumPC
			aQuebraPc[nPosPC][5] := NoRound(nQtdePC * nPrcQbr)
		EndIf
				
		While (cAliasPq)->(!(EOF())) .And. (cAliasPq)->DBI_DOCOMP == '1' 
			If lFirst 
				nQtdeSC += IIF(nSaldoPq == 0,(cAliasPq)->DBI_QTDCOM,nSaldoPq)
				nQtdeSC += nLE
				nLE := 0
				lFirst := .F.
			Else
				nQtdeSC += (cAliasPq)->DBI_QTDCOM
			EndIf
			
			If AliasInDic("CPM")
				A181GrvCPM(cSugest,(cAliasPq)->DBI_FILABA,(cAliasPq)->DBI_PRODUT,cNumSC,(cAliasPq)->DBI_DOCOMP)
			Else
				DBI->(dbGoTo((cAliasPq)->DBIRECNO))
				RecLock("DBI",.F.)
				DBI->DBI_NUMDOC := cNumSC
				DBI->(MsUnlock())
			EndIf
			(cAliasPq)->(dbSkip())
		End
	EndIf
	
	//-- Grava solicitacao compra
	If nQtdeSC > 0 .Or. lForcaLE
		RecLock("SC1",.T.)
					
		//-- Inicializa os campos Solicitação de Compras
		For nY := 1 To SC1->(FCount())
			If SC1->(Field(nY))# "C1_NUM" //Verifica se e o campo de codigo para que nao inicie novamente
				SC1->&(Field(nY)) := CriaVar(SC1->(Field(nY)))
			EndIf
		Next nY
		
		SC1->C1_FILIAL	:= xFilial("SC1",cFilCompNa)
		SC1->C1_NUM		:= cNumSC
		SC1->C1_ITEM		:= cItemSC
		SC1->C1_PRODUTO	:= (cAliasGrd)->DBI_PRODUT
		SC1->C1_DESCRI	:= Posicione("SB1",1,xFilial("SB1",cFilCompNa)+(cAliasGrd)->DBI_PRODUT,"B1_DESC")
		SC1->C1_QUANT		:= nQtdeSC
		SC1->C1_UM			:= SB1->B1_UM
		SC1->C1_LOCAL		:= SB1->B1_LOCPAD
		SC1->C1_DESCRI	:= SB1->B1_DESC
		SC1->C1_SEGUM		:= SB1->B1_SEGUM
		SC1->C1_QTSEGUM	:= ConvUm((cAliasGrd)->DBI_PRODUT,SC1->C1_QUANT,0,2)
		SC1->C1_GRUPCOM	:= MaRetComSC((cAliasGrd)->DBI_PRODUT,UsrRetGrp(),RetCodUsr())
		SC1->C1_USER		:= RetCodUsr()
		SC1->C1_SOLICIT	:= UsrRetName(RetCodUsr())
		//-- Grava Entidades contabeis
		For nP := 1 to len(aEntSB1)
			If aEntSB1[nP] == "B1_ITEMCC"
				SC1->C1_ITEMCTA := SB1->B1_ITEMCC
			ElseIf FieldPos("C1" + substr(aEntSB1[nP],3)) > 0							
				SC1->&("C1" + substr(aEntSB1[nP],3)) := SB1->&(aEntSB1[nP])							
			EndIf
		Next nP
		SC1->C1_QTDORIG	:= SC1->C1_QUANT
		SC1->C1_IMPORT	:= "N"
		SC1->C1_FILENT	:= xFilial("SC1",cFilEntrNa)
		SC1->C1_REVISAO	 := Posicione("SB5",1,xFilial("SB5",cFilEntrNa)+(cAliasGrd)->DBI_PRODUT,"B5_VERSAO")
		
		If lForcaLE
			SC1_C1_OBS		:= STR0036 + cSugest + STR0037//"Solicitação gerada pela Central de Compras, Sugestão :" + " para atender a necessidade de lote economico." 
		EndIf		
		
		If !Empty(SB1->B1_PROC)
			SC1->C1_FORNECE:=SB1->B1_PROC
			SC1->C1_LOJA:=SB1->B1_LOJPROC
		Else
			SC1->C1_FORNECE:=Posicione("DBI",1,xFilial("DBI")+cSugest+(cAliasGrd)->COMPNA+(cAliasGrd)->DBI_PRODUT,"DBI_FORNEC")
			SC1->C1_LOJA:=Posicione("DBI",1,xFilial("DBI")+cSugest+(cAliasGrd)->COMPNA+(cAliasGrd)->DBI_PRODUT,"DBI_LOJA")
		EndIf
		
		SC1->(MsUnlock())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza os acumulados da SC  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MaAvalSC("SC1",1)
		
		nQtdeSC := 0
		lForcaLE := .F.
	EndIf	
	
	If nQtdePC > 0
		RecLock("SC7",.T.)
		
		//-- Inicializa os Campos Pedido de Compra
		For nY := 1 To SC7->(FCount())
			If SC7->(Field(nY)) # "C7_NUM" //Verifica se e o campo de codigo para que nao inicie novamente
				SC7->&(Field(nY)) := CriaVar(SC7->(Field(nY)))
			EndIf
		Next nY 
		
		SC7->C7_FORNECE	:= cFornec	
		SC7->C7_LOJA   	:= cLoja
		SC7->C7_COND   	:= cCond
		
		//-- Verifica a quais impostos devem ser gravados
		aRefImp := MaFisRelImp('MT100',{"SC7"})
		MaFisIni(SC7->C7_FORNECE,SC7->C7_LOJA,"F","N",Nil,aRefImp,,.T.)
		MaFisIniLoad(1)
		For nY := 1 To Len(aRefImp)
			MaFisLoad(aRefImp[nY][3],FieldGet(FieldPos(aRefImp[nY][2])),1)
		Next nY
		MaFisEndLoad(1)
		MaFisEnd()
		
		//-- Grava Pedido de Compra
		SC7->C7_FILIAL	:= xFilial("SC7",cFilCompNa)
		SC7->C7_NUM		:= cNumPc
		SC7->C7_ITEM		:= cItemPC
		SC7->C7_EMISSAO	:= dDataBase
		SC7->C7_FILENT 	:= xFilial("SC7",cFilEntrNa)
		SC7->C7_MOEDA  	:= 1
		SC7->C7_TIPO   	:= 1
		SC7->C7_PRODUTO	:= (cAliasGrd)->DBI_PRODUT
		SC7->C7_DESCRI	:= Posicione("SB1",1,xFilial("SB1",cFilCompNa)+(cAliasGrd)->DBI_PRODUT,"B1_DESC")
		SC7->C7_QUANT		:= nQtdePC
		SC7->C7_PRECO		:= nPrcQbr
		SC7->C7_TOTAL		:= NoRound(nQtdePC * nPrcQbr)
		SC7->C7_LOCAL 	:= SB1->B1_LOCPAD
		SC7->C7_DESCRI	:= SB1->B1_DESC
		SC7->C7_UM    	:= SB1->B1_UM
		SC7->C7_SEGUM 	:= SB1->B1_SEGUM
		SC7->C7_QTSEGUM	:= ConvUm((cAliasGrd)->DBI_PRODUT,nQtdePC,0,2)
		SC7->C7_USER		:= RetCodUsr()
		SC7->C7_GRUPCOM	:= SY1->Y1_GRUPCOM
		SC7->C7_APROV   	:= If(!Empty(SY1->Y1_GRAPROV),SY1->Y1_GRAPROV,SuperGetMv("MV_PCAPROV"))
		SC7->C7_FISCORI 	:= SC7->C7_FILIAL
		
		//-- grava entidades contabeis
		For nP := 1 to len(aEntSB1)
			If aEntSB1[nP] == "B1_ITEMCC"
				SC7->C7_ITEMCTA := SB1->B1_ITEMCC
			ElseIf FieldPos("C7" + substr(aEntSB1[nP],3)) > 0
				SC7->&("C7" + substr(aEntSB1[nP],3)) := SB1->&(aEntSB1[nP])							
			EndIf
		Next nP
					
		//-- Atualizo os acumulados do Pedido de Compra
		CriaSB2(SC7->C7_PRODUTO,SC7->C7_LOCAL,xFilial("SC7",cFilEntrNa))
		SB2->(DbSetOrder(1))
		If SB2->(dbSeek(SC7->(C7_FILENT+C7_PRODUTO+C7_LOCAL)))
			SB2->(GravaB2Pre("+",SC7->C7_QUANT,"F"))
		EndIf

		SC7->(MsUnlock())
		
		nQtdePC := 0
	EndIf
End

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} a181ASldPq(nGerado,nSldPq,cAlias)
Função para gerar CPM e Atualizando e controlando saldo de query 
dos itens individualmente.
@author alexandre.gimenez
@since 22/11/2013
@version 1.0
@return nRet
/*/
//-------------------------------------------------------------------
Static Function a181ASldPq(aGerado,nSldPq,cAlias,cTipo,cSugest)
Local nRet		:= 0
Local lFirst	:= .T.
Local nX		:= 0
Local nGerado := 0
Local nDocs	:= Len(aGerado)
local nDocAtu	:= 1
local nSldDoc	:= 0	
Local lNextDoc:= .T.

For nX = 1 to Len(aGerado)
	nGerado	+= aGerado[nX][1]
Next nX

// Saldo doc igual item
nSldDoc  := aGerado[nDocAtu][1]	

While (cAlias)->(!(EOF())) .And. nGerado > 0
	If lFirst 
		nRet := IIF(nSldPq == 0,(cAlias)->DBI_QTDCOM,nSldPq)
		lFirst := .F.
	Else
		nRet := (cAlias)->DBI_QTDCOM
	EndIf
	//-------------------------
	// Controle de Documentos
	//-------------------------
	lNextDoc:= .T. 
	While  nDocAtu <= nDocs .And. lNextDoc
		A181GRVCPM(cSugest,(cAlias)->DBI_FILABA,(cAlias)->DBI_PRODUT,aGerado[nDocAtu][2],cTipo)
		If  nRet >=  nSldDoc 
			If ++nDocAtu <=  nDocs
				nSldDoc  += aGerado[nDocAtu][1]
			EndIf	
		Else
			nSldDoc -= nRet
			lNextDoc := .F.
		EndIf		
	End	
	//----------------------
	// Atualiza Item
	//----------------------
	nGerado -= nRet
	If nGerado > 0
		(cAlias)->(DbSkip())
	EndIf	
End


Return Abs(nRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} MontaImp()
Função para montar o array do cabeçalho e itens da solicitação de importação. 
@author taniel.silva
@since 03/11/2014
@version P12
@return Nil
/*/
//-------------------------------------------------------------------
Function MontaImp(nSaldoGrd,nSaldoPq,cAliasGrd,cAliasPq,cSugest,aQuebraSI,aCabSolic,aItemSolic,aProds,aFilial)
Local cItemSI 	:= ""
Local cNumSI		:= ""
Local cFilCompNa	:= (cAliasGrd)->COMPNA
Local cFilEntrNa	:= (cAliasGrd)->ENTRNA
Local cUndRequi	:= SuperGetMv("MV_CCUNREQ",.F.,"")
Local cUser		:= Alltrim(RetCodUsr())
Local cCodCompr	:= ""
Local nQtdeCom	:= 0

Default aProds 	:= {}

SY1->(dbSetOrder(3))	
If SY1->(dbSeek(xFilial("SY1")+cUser))
	cCodCompr := SY1->Y1_COD
End
	
While (cAliasPq)->(!(EOF()))
	If (cAliasPq)->DBI_DOCOMP == "1" .And. Empty(cNumSI)
		If ( nPosSI := aScan(aQuebraSI,{|x| x[1] == (cFilCompNa+cFilEntrNa)} ) ) == 0
			aAdd(aQuebraSI,{(cFilCompNa+cFilEntrNa),NextNumero("SW0",2,"W0__NUM",.T.),StrZero(0,Len(SW1->W1_POSIT))})
				nPosSI := Len(aQuebraSI)				
				//Para cada Cabecalho, guardar a filial de compra
				aAdd(aFilial,{cFilCompNa,(cAliasPq)->DBI_FILABA,(cAliasPq)->DBI_DOCOMP})
				aAdd(aCabSolic,{})
				aAdd(aItemSolic,{})
				aAdd(ATail(aCabSolic), {'W0_FILIAL', xFilial("SW0",cFilCompNa), Nil})
				aAdd(ATail(aCabSolic), {'W0__CC',    cUndRequi,    				 Nil})
				aAdd(ATail(aCabSolic), {'W0__NUM',   '',        					 Nil})
				aAdd(ATail(aCabSolic), {'W0__DT', 	  dDataBase,					 NIl})
				aAdd(ATail(aCabSolic), {'W0_COMPRA', cCodCompr,  			    Nil})						
		EndIf			 
		
		If (nPos := aScan(aProds,(cAliasGrd)->DBI_PRODUT+cFilCompNa+cFilEntrNa)) > 0 	
			nQtdeCom := nQtdeCom + (cAliasPq)->DBI_QTDCOM
			aItemSolic[1,nPos,3,2] += nQtdeCom
		Else						
			cItemSI := Soma1(aQuebraSI[nPosSI,3])
			aQuebraSI[nPosSI,3] := cItemSI
			
			aAdd(aItemSolic[nPosSI],{})					
			aAdd(ATail(aItemSolic[nPosSI]),{'W1_POSIT', cItemSI               , Nil})
			aAdd(ATail(aItemSolic[nPosSI]),{'W1_COD_I', (cAliasGrd)->DBI_PRODUT, Nil})
			aAdd(ATail(aItemSolic[nPosSI]),{'W1_QTDE' , (cAliasPq)->DBI_QTDCOM , Nil})			
			Aadd(aProds, (cAliasGrd)->DBI_PRODUT+cFilCompNa+cFilEntrNa)			
		EndIf	
	EndIf
	
	(cAliasPq)->(dbSkip())
EndDO

Return nil 

//-------------------------------------------------------------------
/*/{Protheus.doc} a181GerImp()
Função que chama msexecauto para a criação da solicitação de importação. 
@author taniel.silva
@since 03/11/2014
@version P12
@return Nil
/*/
//-------------------------------------------------------------------
Function a181GerImp(aCabSolic,aItemSolic,aFilial,cSugest)
Local Nx := 0
Local nZ := 0

cFilAntBkp := cFilAnt
SY1->(dbSetOrder(1))
For nX := 1 To Len(aCabSolic)
	A179AltFil(aFilial[nX][1])
	aCabSolic[nX][3][2] := NextNumero("SW0",2,"W0__NUM",.T.)
	MSExecAuto( {|x,y,z| EICSI400(x, y, z) },aCabSolic[nX], aItemSolic[nX], 3)
	If lMsErroAuto
		MostraErro()
		Exit
	ElseIf AliasInDic("CPM")
		For nZ := 1 To Len(aItemSolic[nX])			
			A181GrvCPM(cSugest,aFilial[nX][2],aItemSolic[nX][nZ][2][2],aCabSolic[nX][3][2],aFilial[nX][3])					
		Next nZ
	EndIf	
Next nX

A179AltFil(cFilAntBkp)		
		
Return nil		

//--------------------------------------------------------------------
/*/{Protheus.doc} A181PedVend()
Geração de Pedido de Vendas
@author Leonardo Quintania
@since 25/11/2014
@version 1.0
@return cError
/*/
//--------------------------------------------------------------------
Static Function A181PedVend(aPedVenda)
Local oIPC
Local nX
Local aCabDoc 	:= {}
Local aItemDoc 	:= {}
Local cSemaphore 	:= "MATA181"
Local cError		:= ""
Local nThreads   	:= SuperGetMv('MV_M179THR',.F.,10)

//-- Verifica Limite Maximo de 40 Threads
If nThreads > 40
	nThreads := 40
EndIf

oIPC := FWIPCWait():New(cSemaphore,10000)
oIPC:SetThreads( nThreads )
oIPC:SetEnvironment(cEmpAnt,cFilAnt)
oIPC:Start("A181GerPV")
oIPC:SetNoErrorStop(.T.) //Se der erro em alguma thread sai imadiatamente

For nX := 1 To Len(aPedVenda)
	aCabDoc  := aPedVenda[nX, 1]
	aItemDoc := aPedVenda[nX, 2]			
	oIPC:Go(aCabDoc,aItemDoc)
Next nX

oIPC:Stop()
cError:= oIPC:GetError()

If !Empty(cError)
	Help(,,"ERROR",,cError,1,0)
EndIf

Return	cError

//--------------------------------------------------------------------
/*/{Protheus.doc} A181GerPV()
Geração de Pedido de Vendas
@author Leonardo Quintania
@since 25/11/2014
@version 1.0
@return aReturn
/*/
//--------------------------------------------------------------------
Function A181GerPV(aCabDoc, aItemDoc)
Local cDetalhe	:= ""
Local aLog			:= {}
Local nI			:= 0

Private lMsErroAuto 		:= .F.
Private lMsHelpAuto		:= .T.
Private lAutoErrNoFile	:= .T.

MSExecAuto( {|x,y,z| MATA410(x, y, z) },aCabDoc, aItemDoc, 3)

If lMsErroAuto
	aLog := GETAUTOGRLOG()
	For nI := 1 to Len(aLog)
		cDetalhe += aLog[nI]
	Next nI
	lMsErroAuto := .F.
	UserException(cDetalhe)
EndIf

Return Nil


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX6 ºAutor  ³Equipe Mat          º Data ³ 15/12/2014  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cria o parametro MV_CCUNREQ                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATA120                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX6()
Local aAreaSX6 := SX6->(GetArea())

SX6->(dbSetOrder(1))

If !SX6->(MsSeek(xFilial("SX6")+"MV_CCUNREQ"))
	RecLock("SX6",.T.)
	SX6->X6_FIL		    := xFilial("SX6")
	SX6->X6_VAR		    := "MV_CCUNREQ"
	SX6->X6_TIPO	 	:= "C"
	SX6->X6_DESCRIC 	:= "Define a unidade requisitante na Solicitacao de"
	SX6->X6_DESC1 	 	:= "Importacao"
	SX6->X6_DSCSPA  	:= "Define la unidad requirente en la solicitud "
	SX6->X6_DSCSPA1	    := "de importacion"
	SX6->X6_DSCENG 	    := ""
	SX6->X6_DSCENG1	    := ""
	SX6->X6_CONTEUD 	:= ""
	SX6->X6_CONTSPA 	:= ""
	SX6->X6_CONTENG 	:= ""
	SX6->X6_PROPRI		:= "S"
	SX6->X6_PYME	 	:= "S"
	SX6->X6_DEFPOR	    := ""
	SX6->X6_DEFSPA	    := ""
	SX6->X6_DEFENG	    := ""
	MsUnlock()
Endif

RestArea(aAreaSX6)

Return .T.
