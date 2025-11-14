#INCLUDE "DLGA322.CH"  
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "DBINFO.CH"

//Esta função é só para o TDS reconhecer o fonte e poder gerar patch
Function WMSA322DUMMY()
Return Nil

//----------------------------------------------------------
// ModelDef
//----------------------------------------------------------
Static Function ModelDef()
Local oModel     := Nil
Local oStructDCW := FWFormStruct(1,'DCW')
Local oStructDC1 := FWFormStruct(1,'DCZ')
Local oStructDCZ := FWFormStruct(1,'DCZ')
Local aTamSX3    := TamSx3('DCZ_PROD')
Local bValCod    := FwBuildFeature(STRUCT_FEATURE_VALID,'StaticCall(WMSA322,ValidField,A,B,C)')

   oStructDC1:AddField(RetTitle('DCZ_PROD'),'Código do produto ou código de barras do mesmo.','DCZ_CODBAR','C',aTamSX3[1],aTamSX3[2],bValCod,Nil,Nil,Nil,Nil,Nil,Nil,.T.)

   oStructDC1:SetProperty('DCZ_PROD'  , MODEL_FIELD_KEY     , .F.)
   oStructDC1:SetProperty('DCZ_LOTE'  , MODEL_FIELD_KEY     , .F.)
   oStructDC1:SetProperty('DCZ_SUBLOT', MODEL_FIELD_KEY     , .F.)
   oStructDC1:SetProperty('DCZ_QTCONF', MODEL_FIELD_KEY     , .F.)

   oStructDC1:SetProperty('DCZ_DPROD' , MODEL_FIELD_INIT    , Nil)
   oStructDC1:SetProperty('DCZ_EMBARQ', MODEL_FIELD_OBRIGAT , .F.)
   oStructDC1:SetProperty('DCZ_OPER'  , MODEL_FIELD_OBRIGAT , .F.)
   oStructDC1:SetProperty('DCZ_PROD'  , MODEL_FIELD_OBRIGAT , .F.)
   oStructDC1:SetProperty('DCZ_QTCONF', MODEL_FIELD_OBRIGAT , .F.)

   oStructDC1:SetProperty('DCZ_LOTE'  , MODEL_FIELD_WHEN    , FwBuildFeature(STRUCT_FEATURE_WHEN,'StaticCall(WMSA322,WhenField,A,B)'))
   oStructDC1:SetProperty('DCZ_SUBLOT', MODEL_FIELD_WHEN    , FwBuildFeature(STRUCT_FEATURE_WHEN,'StaticCall(WMSA322,WhenField,A,B)'))
   // cID     Identificador do modelo
   // bPre    Code-Block de pre-edição do formulário de edição. Indica se a edição esta liberada
   // bPost   Code-Block de validação do formulário de edição
   // bCommit Code-Block de persistência do formulário de edição
   // bCancel Code-Block de cancelamento do formulário de edição
   oModel := MPFormModel():New('WMSA322', /*bPre*/, /*bPost*/,{|oModel| GravaDados(oModel)},/*bCancel*/)
   // cId          Identificador do modelo
   // cOwner       Identificador superior do modelo
   // oModelStruct Objeto com  a estrutura de dados
   // bPre         Code-Block de pré-edição do formulário de edição. Indica se a edição esta liberada
   // bPost        Code-Block de validação do formulário de edição
   // bLoad        Code-Block de carga dos dados do formulário de edição

   oModel:AddFields('WMSA322DCW', Nil, oStructDCW,/*bPre*/, /*bPost*/,/*bLoad*/)
   oModel:AddFields('WMSA322GER', 'WMSA322DCW', oStructDC1,/*bPre*/,/*bPost*/,{ |oModel| ''} /*bLoad*/)

   oModel:AddRules('WMSA322GER', 'DCZ_LOTE'  , 'WMSA322GER', 'DCZ_PROD', 3)
   oModel:AddRules('WMSA322GER', 'DCZ_SUBLOT', 'WMSA322GER', 'DCZ_LOTE', 3)
   oModel:AddRules('WMSA322GER', 'DCZ_QTCONF', 'WMSA322GER', 'DCZ_PROD', 3)

   aTamSX3 := TamSx3('DCZ_QTCONF')
   //Adiciona um campo para descontar o que já estava gravado em outra conferência
   oStructDCZ:AddField(RetTitle('DCZ_QTCONF'),'Quantidade conferida anterior.','DCZ_QTCFAT','N',aTamSX3[1],aTamSX3[2],Nil,Nil,Nil,Nil,{||DCZ->DCZ_QTCONF},Nil,Nil,.T.)
   oModel:AddGrid( 'WMSA322DCZ', 'WMSA322DCW', oStructDCZ, /*bLinePre*/ , /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )
   oModel:SetRelation( 'WMSA322DCZ',{{'DCZ_FILIAL',"xFilial('DCZ')"},{'DCZ_EMBARQ','DCW_EMBARQ'}} , DCZ->( IndexKey(1) ))
   oModel:GetModel('WMSA322DCZ'):SetNoInsertLine( .T. )
   oModel:GetModel('WMSA322DCZ'):SetNoDeleteLine( .T. )
   oModel:GetModel('WMSA322DCZ'):SetOptional( .T. )

   oModel:GetModel('WMSA322DCW'):SetDescription(STR0001) //Conferência
   oModel:GetModel('WMSA322DCW'):SetOnlyQuery ( .T. )

   oModel:SetDescription('WMSA322DCW')
   oModel:SetPrimaryKey({'DCZ_EMBARQ','DCZ_OPER','DCZ_PRDORI','DCZ_PROD','DCZ_LOTE','DCZ_SUBLOT'})

   oModel:GetModel('WMSA322GER'):SetDescription(STR0001) //Conferência
   oModel:GetModel('WMSA322GER'):SetOnlyQuery ( .T. )

Return oModel


//----------------------------------------------------------
// ViewDef
//----------------------------------------------------------
Static Function ViewDef()
Local oModel     := FWLoadModel('WMSA322')
Local oStructDC1 := FWFormStruct(2,'DCZ')
Local oStructDCZ := FWFormStruct(2,'DCZ')
Local oView      := FWFormView():New()

   oStructDC1:AddField('DCZ_CODBAR','01',RetTitle('DCZ_PROD'),'Código do produto ou código de barras do mesmo.',Nil,'GET', '@!', Nil, /*cLookUp*/,.T., /*cFolder*/, /*cGroup*/, /*aComboValues*/, /*nMaxLenCombo*/, /*cIniBrow*/, .T.)
   oStructDC1:RemoveField('DCZ_PRDORI') //Esconde o campo produto   
   oStructDC1:RemoveField('DCZ_PROD') //Esconde o campo produto
   oStructDC1:RemoveField('DCZ_EMBARQ')
   oStructDC1:RemoveField('DCZ_OPER')
   oStructDC1:RemoveField('DCZ_NOMFUN')

   // Objeto do model a se associar a view.
   oView:SetModel(oModel)
   // cFormModelID - Representa o ID criado no Model que essa FormField irá representar
   // oStruct - Objeto do model a se associar a view.
   // cLinkID - Representa o ID criado no Model ,Só é necessári o caso estamos mundando o ID no View.

   oView:CreateHorizontalBox( 'MASTER' , 35,/*cIDOwner*/,/*lFixPixel*/,/*cIDFolder*/,/*cIDSheet*/ )
   oView:AddField( 'WMSA322GER' , oStructDC1)
   oView:SetViewProperty('WMSA322GER','SETLAYOUT',{0,1})
   oView:CreateHorizontalBox( "DETAIL" , 65,/*cIDOwner*/,/*lFixPixel*/,/*cIDFolder*/,/*cIDSheet*/ )
   oView:AddGrid('WMSA322DCZ', oStructDCZ,,,{ || RegInfCof(oModel,oView)} )
   oView:SetOnlyView('WMSA322DCZ')

   // Associa um View a um box
   oView:SetOwnerView('WMSA322GER', 'MASTER')
   oView:SetOwnerView('WMSA322DCZ', 'DETAIL')

Return oView

//----------------------------------------------------------------------------//
//-- Função responsável por validar a edição do campo
//----------------------------------------------------------------------------//
Static Function WhenField(oModel,cField)
Local lRet     := .T.

   If cField == "DCZ_LOTE"
      lRet := Rastro(oModel:GetValue('DCZ_PROD'))
   ElseIf cField == "DCZ_SUBLOT"
      lRet := Rastro(oModel:GetValue('DCZ_PROD'),'S')
   EndIf

Return lRet

//----------------------------------------------------------------------------//
//-- Função responsável pela validação dos campos
//----------------------------------------------------------------------------//
Static Function ValidField(oModel,cField,xValue)
Local lRet      := .T.
Local oView     := FWViewActive()
Local aProduto  := {}
Local cProduto  := ""
Local cPrdOri   := ""
Local cLoteCtl  := ""
Local cSubLote  := ""
Local nQtde     := 0

   If cField == "DCZ_CODBAR"
      aProduto := CBRetEtiEAN(xValue)
      If Len(aProduto) > 0
         cProduto := aProduto[1]
         If ExistBlock("CBRETEAN")
            nQtde := aProduto[2]
         EndIf
         cLoteCtl := Padr(aProduto[3],Len(SDB->DB_LOTECTL))
      Else
         aProduto := CBRetEti(xValue, '01')
         If Len(aProduto) > 0
            cProduto := aProduto[1]
            nQtde    := aProduto[2]
            cLoteCtl := Padr(aProduto[16],Len(SDB->DB_LOTECTL))
            cSubLote := Padr(aProduto[17],Len(SDB->DB_NUMLOTE))
         EndIf
      EndIf
      If Empty(cProduto)
         oModel:oFormModel:SetErrorMessage('WMSA322GER', 'DCZ_PROD','WMSA322GER','DCZ_PROD',,STR0002,STR0006)// Produto inválido/Informar o código do produto código de barras ou EAN do produto!
         oModel:ClearField('DCZ_CODBAR')
         oModel:ClearField('DCZ_PRDORI')
         oModel:ClearField('DCZ_PROD'  )
         oModel:ClearField('DCZ_DPROD' )
         oModel:ClearField('DCZ_LOTE'  )
         oModel:ClearField('DCZ_SUBLOT')
         oModel:ClearField('DCZ_QTCONF')
   
         oView:Refresh()
         lRet := .F.
       Else
         cPrdOri := cProduto
         oModel:LoadValue('DCZ_PRDORI', cProduto)
         oModel:LoadValue('DCZ_PROD',cProduto)
         oModel:LoadValue('DCZ_DPROD',RetField('SB1',1,xFilial('SB1')+cProduto,'SB1->B1_DESC'))         
         oModel:LoadValue('DCZ_LOTE',cLoteCtl)
         oModel:LoadValue('DCZ_LOTE',cSubLote)
         oModel:LoadValue('DCZ_QTCONF',nQtde)
      EndIf
   EndIf
Return lRet

//----------------------------------------------------------
/*/{Protheus.doc}
Validação para confirmação de inclusão no grid

@author  Alexsander Burigo Corrêa
@version P11 R7
@Since   01/08/12
@obs     Validação para confirmação de inclusão no grid

/*/
//----------------------------------------------------------
Static Function RegInfCof(oModel,oView)
Local oModelDCW := oModel:GetModel('WMSA322DCW')
Local oModelDC1 := oModel:GetModel('WMSA322GER')
Local oModelDCZ := oModel:GetModel('WMSA322DCZ')
Local cPrdOri   := oModelDC1:GetValue('DCZ_PROD')
Local cProduto  := oModelDC1:GetValue('DCZ_PRDORI')
Local lConfirma := .T.

   // Verifica produto
   If Empty(cProduto)
      lConfirma := .F.
   EndIf

   // Verifica lote
   If lConfirma .And. Rastro(cProduto) .And. Empty(oModelDC1:GetValue('DCZ_LOTE'))
      lConfirma := .F.
   EndIf

   //Verifica sub-lote
   If lConfirma .And. Rastro(cProduto,'S') .And. Empty(oModelDC1:GetValue('DCZ_SUBLOT'))
      lConfirma := .F.
   EndIf

   //Verifica quantidade
   If lConfirma .And. oModelDC1:GetValue('DCZ_QTCONF') <= 0
      lConfirma := .F.
   EndIf

   // Gera Tabela temporária
   If lConfirma
      oModelDCZ:GoLine(oModelDCZ:Length())
      If oModelDCZ:IsEmpty()
         oModelDCZ:SetValue('DCZ_FILIAL', xFilial('DCZ'))
         oModelDCZ:SetValue('DCZ_EMBARQ', oModelDCW:GetValue('DCW_EMBARQ'))
         oModelDCZ:SetValue('DCZ_OPER'  , __cUserID)
         oModelDCZ:SetValue('DCZ_NOMFUN', RetField('DCD',1,xFilial('DCD')+__cUserID,'DCD->DCD_NOMFUN'))
         oModelDCZ:SetValue('DCZ_PRDORI', cPrdOri)
         oModelDCZ:SetValue('DCZ_PROD'  , cProduto)
         oModelDCZ:SetValue('DCZ_DPROD' , RetField('SB1',1,xFilial('SB1')+oModelDC1:GetValue('DCZ_PROD'),'SB1->B1_DESC'))
         oModelDCZ:SetValue('DCZ_LOTE'  , oModelDC1:GetValue('DCZ_LOTE'))
         oModelDCZ:SetValue('DCZ_SUBLOT', oModelDC1:GetValue('DCZ_SUBLOT'))
         oModelDCZ:SetValue('DCZ_QTCONF', oModelDC1:GetValue('DCZ_QTCONF'))
         oModelDCZ:SetValue('DCZ_QTCFAT', 0)
      ElseIf oModelDCZ:SeekLine({{'DCZ_OPER'   , __cUserID},;
                                  {'DCZ_PRDORI', cPrdOri},;
                                  {'DCZ_PROD'  , cProduto},;
                                  {'DCZ_LOTE'  , oModelDC1:GetValue('DCZ_LOTE')},;
                                  {'DCZ_SUBLOT', oModelDC1:GetValue('DCZ_SUBLOT')}})
         oModelDCZ:SetValue('DCZ_QTCONF', oModelDCZ:GetValue('DCZ_QTCONF') + oModelDC1:GetValue('DCZ_QTCONF'))
      Else
         oModelDCZ:SetNoInsertLine( .F. )
         oModelDCZ:addLine()
         oModelDCZ:SetValue('DCZ_FILIAL', xFilial('DCZ'))
         oModelDCZ:SetValue('DCZ_EMBARQ', oModelDCW:GetValue('DCW_EMBARQ'))
         oModelDCZ:SetValue('DCZ_OPER'  , __cUserID)
         oModelDCZ:SetValue('DCZ_NOMFUN', RetField('DCD',1,xFilial('DCD')+__cUserID,'DCD->DCD_NOMFUN'))
         oModelDCZ:SetValue('DCZ_PRDORI', cPrdOri)
         oModelDCZ:SetValue('DCZ_PROD'  , cProduto)
         oModelDCZ:SetValue('DCZ_DPROD' , RetField('SB1',1,xFilial('SB1')+oModelDC1:GetValue('DCZ_PROD'),'SB1->B1_DESC'))
         oModelDCZ:SetValue('DCZ_LOTE'  , oModelDC1:GetValue('DCZ_LOTE'))
         oModelDCZ:SetValue('DCZ_SUBLOT', oModelDC1:GetValue('DCZ_SUBLOT'))
         oModelDCZ:SetValue('DCZ_QTCONF', oModelDC1:GetValue('DCZ_QTCONF'))
         oModelDCZ:SetValue('DCZ_QTCFAT', 0)
         oModelDCZ:SetNoInsertLine( .T. )
      EndIf
      oModelDCZ:GoLine(1)
   EndIf

   oModelDC1:ClearField('DCZ_CODBAR')
   oModelDC1:ClearField('DCZ_PRDORI')
   oModelDC1:ClearField('DCZ_PROD'  )
   oModelDC1:ClearField('DCZ_DPROD' )
   oModelDC1:ClearField('DCZ_LOTE'  )
   oModelDC1:ClearField('DCZ_SUBLOT')
   oModelDC1:ClearField('DCZ_QTCONF')

   oView:Refresh()
Return .T.

//----------------------------------------------------------
/*/{Protheus.doc} GravaDados
Realiza o commit dos dados no model e atualiza as informações
na DCY e DCW

@author  Guilherme Alexandre Metzger
@version P11
@since   18/11/14
/*/
//----------------------------------------------------------
Static Function GravaDados(oModel)
Return FwFormCommit(oModel, , {|oModel,cID,cAlias| PosAtuMVC(oModel,cID,cAlias)})

//-------------------------------------------------------------------
//Função para atualização das informações complemtares com base no
//produto/lote que está sendo inserido no processo de conferência
//-------------------------------------------------------------------
Static Function PosAtuMVC(oModel,cID,cAlias)
Local lRet := .T.
   If cID == 'WMSA322DCZ' //Se está gravando os documentos
      lRet := WmsCofDCY('1',;
                        oModel:GetValue('DCZ_EMBARQ'),;
                        oModel:GetValue('DCZ_PRDORI'),;
                        oModel:GetValue('DCZ_PROD'),;
                        oModel:GetValue('DCZ_LOTE'),;
                        oModel:GetValue('DCZ_SUBLOT'),;
                        oModel:GetValue('DCZ_QTCONF')-oModel:GetValue('DCZ_QTCFAT'))
   EndIf
Return lRet