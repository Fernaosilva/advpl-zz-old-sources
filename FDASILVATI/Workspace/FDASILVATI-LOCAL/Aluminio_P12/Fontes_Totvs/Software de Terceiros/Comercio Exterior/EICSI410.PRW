#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "AVERAGE.CH"
#INCLUDE "Eicsi410.ch" 

/*
Funcao      : EasySI410
Parametros  : 
Retorno     : 
Objetivos   : Adaptar a rotina de SI para integração com o Logix
Autor       : Jacomo Abenathar Fernandes Lisa	
Data/Hora   : 06/05/2014
Revisao     : 
Obs.        : 
*/


*------------------------*
Function EICSI410()
*------------------------*
Local oBrowse

Private cWork := "",; //nome da work
        aGetDados := {},; // array com informações da GetDados
        cError := ""

SetCadSY(.T.)//AWF - 08/07/2014

//CRIAÇÃO DA MBROWSE
oBrowse := FWMBrowse():New() //Instanciando a Classe    
oBrowse:SetAlias("SW1") //Informando o Alias 
oBrowse:SetMenuDef("EICSI410") //Nome do fonte do MenuDef
oBrowse:SetExecuteDef(2) //No duplo clique execulta a visualização
oBrowse:SetFilterDefault( "SW1->W1_SEQ == '0'" ) 
oBrowse:SetOnlyFields(AtuSX3()) //Carrega os campos do Sx3 no browse
oBrowse:SetDescription(STR0001) //"Solicitação de Importação"
//Legendas no browse
oBrowse:AddLegend( "W1_STATUS=='A'", "GREEN"  , STR0002) //"Pendente"
oBrowse:AddLegend( "W1_STATUS=='B'", "BLUE"   , STR0003) //"Em processo de cotação"
oBrowse:AddLegend( "W1_STATUS=='C'", "GRAY"   , STR0004) //"Cotado no mercado nacional"
oBrowse:AddLegend( "W1_STATUS=='D'", "YELLOW" , STR0005) //"Aguardando Purchase Order"
oBrowse:AddLegend( "W1_STATUS=='E'", "BLACK"  , STR0006) //"Cancelado"
oBrowse:AddLegend( "W1_STATUS=='F'", "RED"    , STR0007) //"Atendida - em fase de Purchase Order"
//oBrowse:AddLegend( "W1_STATUS==''" , "WHITE"  , "Não Preenchido" )

//oBrowse:SetFilterDefault("SW1->W1_MODULO == cModulo")
oBrowse:Activate()

Return Nil
*------------------------*
Static Function MenuDef()
*------------------------*
Local aRotina := {}

//igor chiba 03/06/14 incluri um atalho para as cotaçoes
ADD OPTION aRotina TITLE STR0008 ACTION "CallQC400"    OPERATION 4 ACCESS 0 //"Concorrências"
//Adiciona os botões na MBROWSE
ADD OPTION aRotina TITLE STR0009 ACTION "VIEWDEF.EICSI410" OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE "Conhecimento" ACTION "MsDocument" OPERATION 4 ACCESS 0 //"Conhecimento"
Return aRotina


/*
FUNCAO   : CallQC400()
AUTOR    :IGOR CHIBA
DATA     : 03/06/14
OBJETIVO : CHAMAR A ROTINA DE COTAÇÕES COM O PARAMETRO DO ITEM PARA SER FILTRADO
*/                
*------------------------*
Function CallQC400()
*------------------------*
EICQC400(SW1->W1_COD_I,SW1->W1_FILIAL,SW1->W1_CC,SW1->W1_SI_NUM)
Return .t.

*-------------------------*
Static Function ModelDef()
*-------------------------*
// Cria a estrutura a ser usada no Modelo de Dados 
Local bCps_SW1 := {|x| ALLTRIM(x) $ "W1_SI_NUM,W1_COD_I,W1_COD_DES,W1_UM,W1_QTDE,W1_SALDO_Q,W1_CC,W1_NR_CONC,W1_DT_CANC,W1_MOTCANC,W1_COMPLEM"}  //SSS - REQ 6.2 INCLUSAO CAMPO W1_UM
Local bCps_SYS := {|x| ALLTRIM(x) $ "YS_CC,YS_PERC"} 
Local oStruSW1 := FWFormStruct( 1, "SW1",bCps_SW1 )
Local oStruELD := FWFormStruct( 1, "ELD")
Local oStruSYS := FWFormStruct( 1, "SYS",bCps_SYS)
Local oModel,npos
If ( (npos := ascan( oStruSW1:aFields,{|x| alltrim(x[3]) == "W1_COD_DES"})) >0)
   oStruSW1:aFields[npos][11] := {|| Posicione("SB1",1,xFilial("SB1")+SW1->W1_COD_I,"B1_DESC") }
ENDIF

oModel := MPFormModel():New( "EICSI410", , {||.T.})

// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields( 'SW1MASTER', /*cOwner*/, oStruSW1 )

// Adiciona ao modelo uma estrutura de formulário de edição por grid
oModel:AddGrid( 'ELDDETAIL', 'SW1MASTER', oStruELD, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/ , /*bPosVal*/, /*BLoad*/ )

// Adiciona ao modelo uma estrutura de formulário de edição por grid
oModel:AddGrid( 'SYSDETAIL', 'SW1MASTER', oStruSYS, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/ , /*bPosVal*/, /*BLoad*/ )

//Modelo de relação entre Capa(SW1) e detalhe(ELD)
oModel:SetRelation('ELDDETAIL',{{"ELD_FILIAL",'xFilial("ELD")'},{"ELD_SI_NUM","W1_SI_NUM"}}, ELD->(IndexKey(1)) )
oModel:SetRelation('SYSDETAIL',{{"YS_FILIAL" ,'xFilial("SYS")'},{"YS_TPMODU","'I'"},{"YS_TIPO","'S'"},{"YS_HAWB","W1_SI_NUM"}}, SYS->(IndexKey(1)) )//YS_FILIAL+YS_TPMODU+YS_TIPO+YS_HAWB+YS_FORN+YS_FORLOJ+YS_MOEDA+YS_INVOICE+YS_CC

// Adiciona a descrição do Modelo de Dados
oModel:SetDescription(STR0001) //##"Solicitação de Importação"


// Adiciona a descrição do Componente do Modelo de Dados
oModel:GetModel( 'SW1MASTER' ):SetDescription(STR0010) //##'Dados da Capa' //Aviso
oModel:GetModel( 'ELDDETAIL' ):SetDescription(STR0011) //##"Dados da Detalhes" //Pesquisar

Return oModel


*------------------------*
Static Function ViewDef()
*------------------------*
// Cria a estrutura a ser usada na View   
Local bCps_SW1 := {|x| ALLTRIM(x) $ "W1_SI_NUM,W1_COD_I,W1_COD_DES,W1_UM,W1_QTDE,W1_SALDO_Q,W1_CC,W1_NR_CONC,W1_DT_CANC,W1_MOTCANC,W1_COMPLEM"} //SSS - REQ 6.2 INCLUSAO CAMPO W1_UM
Local bCps_SYS := {|x| ALLTRIM(x) $ "YS_CC,YS_PERC"} 
Local oStruSW1 := FWFormStruct( 2, "SW1",bCps_SW1 )
Local oStruELD := FWFormStruct( 2, "ELD")
Local oStruSYS := FWFormStruct( 2, "SYS",bCps_SYS)

// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oView
Local oModel   := FWLoadModel( "EICSI410" )
oModel:SetPrimaryKey( { "W1_FILIAL", "W1_SI_NUM", "W1_COD_I","W1_REG","W1_SEQ"})
//W1_FILIAL+W1_SI_NUM+W1_COD_I+W1_REG+W1_SEQ

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados a ser utilizado
oView:SetModel( oModel )



//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( 'VIEW_SW1', oStruSW1, 'SW1MASTER' )

//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
oView:AddGrid( 'VIEW_ELD', oStruELD, 'ELDDETAIL' )

//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
oView:AddGrid( 'VIEW_SYS', oStruSYS, 'SYSDETAIL' )


oView:CreateHorizontalBox( 'ACIMA'  , 25 /*,,,"IDFOLDER","IDSHEET01"*/)
oView:CreateHorizontalBox( 'ABAIXO' , 75 /*,,,"IDFOLDER","IDSHEET01"*/)    

oView:CreateVerticalBox( 'ESQUERDA' , 70 ,'ABAIXO')
oView:CreateVerticalBox( 'DIREITA'  , 30 ,'ABAIXO')


// Relaciona o ID da View com o "box" para exibição
oView:SetOwnerView( 'VIEW_SW1', 'ACIMA'  )
oView:SetOwnerView( 'VIEW_ELD', 'ESQUERDA' )
oView:SetOwnerView( 'VIEW_SYS', 'DIREITA' )

// Liga a identificação do componente
oView:EnableTitleView( 'VIEW_SW1', STR0001, /*Color - */RGB(240, 248, 255 )) //##"Solicitação de Importação"
oView:EnableTitleView( 'VIEW_ELD', STR0012, /*Color - */RGB(240, 248, 255 ) )//##"Programação de Entregas"
oView:EnableTitleView( 'VIEW_SYS', STR0013, /*Color - */RGB(240, 248, 255 ) )//##"SYS" //"Rateio"  

//Habilita ButtonsBar
oView:EnableControlBar(.T.)

Return oView

/*
Função  : AtuSX3
Autor   : JACOMO LISA
Data    : 07/05/2014
Objetivo: Atualiza o dicionario para aparecer no browse apenas os campos do aBrowse na nova funcionalidade.
*/ 
*-----------------------------------------------------*          
Static Function AtuSX3()                               
*-----------------------------------------------------*
LOCAL aBrowse:= {"W1_CC","W1_SI_NUM","W1_COD_I","W1_UM","W1_QTDE","W1_NR_CONC","W1_DT_CANC","W1_MOTCANC"}  //SSS - REQ 6.2 INCLUSAO CAMPO W1_UM
LOCAL aCpo_SW1 := {}
SX3->(DbSetOrder(1)) 
If SX3->(DbSeek("SW1"))// .And. 
   Do While SX3->( !EOF() ) .And. SX3->X3_ARQUIVO == "SW1"
      IF (ASCAN(aBrowse,ALLTRIM(SX3->X3_CAMPO))>0) .OR. ( (SX3->X3_PROPRI == "U") .AND. (SX3->X3_BROWSE == "S") )
        AADD(aCpo_SW1,ALLTRIM(SX3->X3_CAMPO))
      ENDIF
      SX3->(dbskip())
   ENDDO
EndIf

SX3->(DbSetOrder(1))

Return aCpo_SW1

/* ====================================================*
* Função: IntegDef
* Parametros: cXML, nTypeTrans, cTypeMessage
* Objetivo: Efetua integração com Logix 
* Auto: Jacomo Abenathar Fernandes Lisa - 15/05/2014
* =====================================================*/
*--------------------------------------------------------------------*
Static Function IntegDef(cXML, nTypeTrans, cTypeMessage)
*--------------------------------------------------------------------*
Local oEasyIntEAI
Local cAlias:="SG1"
Private aOrderAuto
   
    aOrderAuto := {{"SW1",2}}//Para mudar a ordem da validacao da chave

	oEasyIntEAI := EasyIntEAI():New(cXML, nTypeTrans, cTypeMessage)
	
	oEasyIntEAI:oMessage:SetVersion("1.007")
	oEasyIntEAI:oMessage:SetMainAlias("SW0")
	oEasyIntEAI:oMessage:SetBFunction( {|oEasyMessage| EICSI400(oEasyMessage:GetEAutoArray("SW0"),;
	                                                            oEasyMessage:GetEAutoArray("SW1"),;
	                                                            oEasyMessage:GetOperation()      ,;
	                                                            oEasyMessage:GetEAutoArray("ELD"),;
	                                                            oEasyMessage:GetEAutoArray("SYS"))} )
	oEasyIntEAI:SetModule("EIC",17)
	// Recebimento
	oEasyIntEAI:SetAdapter("RECEIVE", "MESSAGE",  "SI400RECB") //RECEBIMENTO DE BUSINESS MESSAGE     (->Business)
	oEasyIntEAI:SetAdapter("RESPOND", "MESSAGE",  "SI400RESB") //RESPOSTA SOBRE O RECEBIMENTO        (<-Response)
	//
	oEasyIntEAI:Execute()

Return oEasyIntEAI:GetResult() 

*------------------------------------------------*
Function SI400RECB(oMessage) 
*------------------------------------------------* 
Local oBusinessCont     := oMessage:GetMsgContent(),nCont
Local oBusinesEvent     := oMessage:GetEvtContent()
Local oRequestItem      //:= oBusinessCont:_ListOfRequestItem:_RequestItem
Local oDeliverySchedule //:= oRequestItem:_ListOfDeliverySchedule:_DeliverySchedule
Local oApportionRequestItem //:= oRequestItem:_ListOfApportionRequestItem:_ApportionRequestItem
Local cEvento       := Upper(EasyGetXMLinfo(,oBusinesEvent,"_Event"))

      
Local oBatch     := EBatch():New()
Local oSW0       := ERec():New()//Arrays com os Registros da capa da SI
Local oSW1s      := ETab():New()//Registros da SW1
Local oSW1       := ERec():New()//Arrays com os Registros da SW1
Local oELDs      := ETab():New()//Registros da ELD
Local oSYSs      := ETab():New()//Registros da ELD

Local oExecAuto  := EExecAuto():New()
LOCAL cCodUnReq  := AVKEY("99999","W0__CC")
LOCAL cComprador := AVKEY("999","W0_COMPRA")
LOCAL aArrayELD  := {}

//Caso não possua um cadatro padrão, irá cria-lo 
SW1->(DBSETORDER(1))
SetCadSY(.F.)

cSi_Num  := EasyGetXMLinfo("W1_SI_NUM" , oBusinessCont, "_Number")
cSi_Num  := AvKey(cSi_Num, "W1_SI_NUM")

If cEvento = "DELETE"	

	SW1->(DbSeek(xFilial("SW1")+cCodUnReq+cSi_Num))
   	
	//SW0
	oSW0:SetField("W0__NUM", cSi_Num) //Codigo da SI (W1_SI_NUM)
   	oSW0:SetField("W0__CC" , cCodUnReq) //Codigo da Unidade Requisitante

   	oExecAuto:SetField("SW0",oSW0)//Registros da Capa
   
   	//SW1
   	oSW1:SetField("W1_SI_NUM", cSi_Num) //Codigo da SI (W1_SI_NUM)
   	oSW1:SetField("W1_COD_I" , SW1->W1_COD_I) //Codigo do Item (W1_COD_I)
   	oSW1:SetField("W1_DTENTR_", SW1->W1_DTENTR_) //Data de Entrega Prevista(W1_DTENTR_)
  	oSW1:SetField("W1_REG"     , SW1->W1_REG ) 
 	oSW1:SetField("W1_SALDO_Q" , SW1->W1_SALDO_Q) //Saldo
	oSW1:SetField("W1_QTDE"   , SW1->W1_QTDE) //Quantidade Solicitada(W1_QTDE)       
   	oSW1s:AddRec(oSW1)//Arrays com os Registros dos Itens
   	oExecAuto:SetField("SW1",oSW1s)//Arrays com os Registros dos Itens

Else

   oRequestItem      		:= oBusinessCont:_ListOfRequestItem:_RequestItem
   oDeliverySchedule 		:= oRequestItem:_ListOfDeliverySchedule:_DeliverySchedule
   oApportionRequestItem	:= oRequestItem:_ListOfApportionRequestItem:_ApportionRequestItem

   cCodItem := EasyGetXMLinfo("W1_COD_I"  , oRequestItem , "_ItemCode")
   cCodItem := AvKey(cCodItem, "W1_COD_I")
   	
   //SW0
   oSW0:SetField("W0__NUM"  , AVKEY(cSi_Num,"W1_SI_NUM") ) //Codigo da SI (W1_SI_NUM)
   oSW0:SetField("W0__CC"   , cCodUnReq ) //Codigo da Unidade Requisitante
   oSW0:SetField("W0__DT"   , dDataBase ) //Data da SI
   oSW0:SetField("W0_COMPRA", cComprador ) //Codigo do Comprador
   oExecAuto:SetField("SW0",oSW0)//Registros da Capa
   //SW1
   oSW1:SetField("W1_SI_NUM" , AVKEY(cSi_Num,"W1_SI_NUM") ) //Codigo da SI (W1_SI_NUM)
   oSW1:SetField("W1_COD_I"  , upper(cCodItem) ) //Codigo do Item (W1_COD_I)
   oSW1:SetField("W1_DTENTR_", EasyGetXMLinfo("W1_DTENTR_", oBusinessCont, "_DeliveryDateTime") ) //Data de Entrega Prevista(W1_DTENTR_)
   IF SW1->(DBSEEK(xFilial("SW1")+cCodUnReq+cSi_Num+cCodItem )) // Caso for Alteração, mandar Saldo e o Reg, se não, só a quantidade
      oSW1:SetField("W1_REG"     , SW1->W1_REG ) 
      oSW1:SetField("W1_SALDO_Q" , EasyGetXMLinfo("W1_SALDO_Q", oRequestItem , "_Quantity") ) //Saldo
   ELSE
      oSW1:SetField("W1_QTDE"   , EasyGetXMLinfo("W1_QTDE", oRequestItem , "_Quantity") ) //Qntidade Solicitada(W1_QTDE)   
   ENDIF
   //igor chiba 18/06/2014 campo novo
   If IsCpoInXML(oRequestItem, "_text")   
      oSW1:SetField("W1_COMPLEM"   , EasyGetXMLinfo("W1_COMPLEM", oRequestItem , "_text") )
   EndIf
      
   //WFS 31/07/14 - cancelamento do cancelamento...
   oSW1:SetField("W1_MOTCANC"   , "" )
   oSW1:SetField("W1_DT_CANC"   , StoD("") )
    
   oSW1s:AddRec(oSW1)//Arrays com os Registros dos Itens
   oExecAuto:SetField("SW1",oSW1s)//Arrays com os Registros dos Itens

   //ELD
   If ValType(oDeliverySchedule) <> "A"
      aArrayELD := {oDeliverySchedule}
   Else
      aArrayELD := oDeliverySchedule
   EndIf

   FOR nCont := 1 TO LEN(aArrayELD)
       oELD := ERec():New()//Arrays com os Registros da ELD

       oELD:SetField("ELD_SI_NUM", AVKEY(cSi_Num,"ELD_SI_NUM") ) //Codigo da SI (W1_SI_NUM)
       oELD:SetField("ELD_CC"    , cCodUnReq ) //Codigo da Unidade Requisitante
       oELD:SetField("ELD_PRGENT", EasyGetXMLinfo("ELD_PRGENT",aArrayELD[nCont],"_DeliveryID" ) )
       oELD:SetField("ELD_DTPREV", EasyGetXMLinfo("ELD_DTPREV",aArrayELD[nCont],"_EstimatedDeliveryDate" ) )
       oELD:SetField("ELD_QTSOLI", EasyGetXMLinfo("ELD_QTSOLI",aArrayELD[nCont],"_QuantityRequested" ) )
       oELD:SetField("ELD_OBSERV", EasyGetXMLinfo("ELD_OBSERV",aArrayELD[nCont],"_Observation" ) )
       oELDs:AddRec(oELD)//Arrays com os Registros dos Itens
   NEXT

   oExecAuto:SetField("ELD",oELDs)//Arrays com os Registros dos Itens

   //SYS
   If ValType(oApportionRequestItem) <> "A"
      aArraySYS := {oApportionRequestItem}
   Else
      aArraySYS := oApportionRequestItem
   EndIf

   FOR nCont := 1 TO LEN(aArraySYS)
       oSYS := ERec():New()//Arrays com os Registros da SYS
       /*
       oSYS:SetField("YS_HAWB"   , AVKEY(cSi_Num,"YS_HAWB"  ) ) //Codigo da SI (W1_SI_NUM)
       oSYS:SetField("YS_TIPO"   , AVKEY("S"    ,"YS_TIPO"  ) ) //Tipo
       oSYS:SetField("YS_TPMODU" , AVKEY("I"    ,"YS_TPMODU") ) //Tipo Modulo
       */

       cYS_CC   := EasyGetXMLinfo("YS_CC"  ,aArraySYS[nCont],"_CostCenterInternalId" )
       nYS_PERC := EasyGetXMLinfo("YS_PERC",aArraySYS[nCont],"_Percentual" )        
       IF (!EMPTY(cYS_CC)) .AND. (!EMPTY(nYS_PERC))
          oSYS:SetField("YS_CC"     , EasyGetXMLinfo("YS_CC",aArraySYS[nCont],"_CostCenterInternalId" ) )
          oSYS:SetField("YS_PERC"   , EasyGetXMLinfo("YS_PERC",aArraySYS[nCont],"_Percentual" ) )
          oSYSs:AddRec(oSYS)//Arrays com os Registros dos Itens
       ENDIF
   NEXT
   oExecAuto:SetField("SYS",oSYSs)//Arrays com os Registros dos Itens

EndIf

oBatch:AddRec(oExecAuto)

Return oBatch

*-------------------------------------------------*
Function SI400RESB(oMessage) 
*-------------------------------------------------*
Local oXml
Local oBusinessCont:= oMessage:GetMsgContent()
//Local cCompanyId
   
   /*wfs 24/07/2014 
     -- tratamento de retorno */   
    If !oMessage:HasErrors()

       	cInternalId	:= EasyGetXMLinfo(, oBusinessCont, "_CompanyId")

       	oXml:= ENode():New() 
       	oXml:SetField('CompanyId', cInternalId)
       	oXml:SetField('Number', SW1->W1_SI_NUM)
    Else
       oXMl := oMessage:GetContentList("RESPONSE")
    EndIf

 
Return oXml

*-------------------------------------------------*
Static Function SetCadSY(lDicio) 
*-------------------------------------------------*
//AWF - 08/07/2014
IF lDicio
   SX3->(DBSETORDER(2))
   If SX3->(DBSEEK("W1_CC"))
      IF SX3->X3_BROWSE # "S"
         SX3->(RECLOCK("SX3",.F.))
         SX3->X3_BROWSE:="S"
         SX3->(MSUNLOCK())
      ENDIF
   ENDIF
   If SX3->(DBSEEK("W1_SI_NUM"))
      IF SX3->X3_BROWSE # "S"
         SX3->(RECLOCK("SX3",.F.))
         SX3->X3_BROWSE:="S"
         SX3->(MSUNLOCK())
      ENDIF
   ENDIF
   SX3->(DBSETORDER(1))
   RETURN .T.
ENDIF
//AWF - 08/07/2014

SY1->(DbSetOrder(1))//Y1_FILIAL+Y1_COD
SY2->(DbSetOrder(1))//Y2_FILIAL+Y2_SIGLA
SY3->(DbSetOrder(1))//Y3_FILIAL+Y3_COD
IF !SY1->(DBSEEK(xFilial("SY1")+AvKey("999","Y1_COD"))) 
   SY1->(Reclock("SY1",.T.))
   SY1->Y1_COD  := "999"
   SY1->Y1_NOME := "Comprador Padrão"
   SY1->(MSUNLOCK())
ENDIF
IF !SY2->(DBSEEK(xFilial("SY2")+AvKey("99","Y2_SIGLA"))) 
   SY2->(Reclock("SY2",.T.))
   SY2->Y2_SIGLA := "99"
   SY2->Y2_DESC  := "Local de Entrega Padrão"
   SY2->Y2_END   := "Endereço do local de entrega Padrão"
   SY2->(MSUNLOCK())
ENDIF
IF !SY3->(DBSEEK(xFilial("SY3")+AvKey("99999","Y3_COD"))) 
   SY3->(Reclock("SY3",.T.))
   SY3->Y3_COD  := "99999"
   SY3->Y3_DESC := "Unidade requisitante padrão"
   SY3->Y3_LE   := "99"
   SY3->(MSUNLOCK())
ENDIF

RETURN .T.
