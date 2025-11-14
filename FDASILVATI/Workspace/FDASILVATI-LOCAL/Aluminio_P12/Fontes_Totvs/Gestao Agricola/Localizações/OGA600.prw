#Include 'Protheus.ch'
#Include "FWMVCDEF.CH"
#INCLUDE "DBINFO.CH"
#Include "OGA600.CH"

/*
+=================================================================================================+
| Progama   : OGA600                                                                              |
| Descrição : Liquidação do Certificado                                                           |
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 29/02/2016                                                                          |
+=================================================================================================+ 
*/ 
Function OGA600(cCodCet)   
Local oMBrowse    := FWMBrowse():New()
Private lLeCodCet := If(cCodCet = Nil,.t.,.f.),oView	:= Nil
Private aMatCaNJC := AGRBUSREGIS("SX3","NJC",1,.T.,.F.,"SX3->X3_ARQUIVO = 'NJC'",{{"X3_CAMPO"}},,"M")
Private aRotina   := MenuDef() 
Private nTotDes	  := 0,nVLRBru := 0,nVLRIVA := 0
							   			  
oMBrowse:SetAlias('NJC')
oMBrowse:SetDescription(Posicione("SX2",1,"NJC","X2_NOMESPA"))
oMBrowse:DisableDetails()
If cCodCet <> Nil
	oMBrowse:SetFilterDefault("NJC_FILIAL = '"+Xfilial("NJC")+"' .And. NJC_CODCET = '"+cCodCet+"'")
EndiF

//1=Pendente;2=Autorizada;3=Cancelada
oMBrowse:AddLegend("NJC_STATUS = '1'","RED"		,X3CboxDesc("NJC_STATUS","1")) 
oMBrowse:AddLegend("NJC_STATUS = '2'","GREEN"	,X3CboxDesc("NJC_STATUS","2")) 
oMBrowse:AddLegend("NJC_STATUS = '3'","BLACK"	,X3CboxDesc("NJC_STATUS","3")) 
                                                                                             
oMBrowse:Activate()
      
Return (Nil)
/*
+=================================================================================================+
| Função    : MenuDef                                                                             |
| Descrição : Menu                                                                                |
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 29/02/2016                                                                          |
+=================================================================================================+ 
*/ 
Static Function MenuDef()
Local aMenu := {}
ADD OPTION aMenu Title OemToAnsi(STR0001)	Action 'Axpesqui'			OPERATION 1 ACCESS 0	  
ADD OPTION aMenu Title OemToAnsi(STR0002)	Action 'VIEWDEF.OGA600'	OPERATION 2 ACCESS 0	  
ADD OPTION aMenu Title OemToAnsi(STR0003)	Action 'VIEWDEF.OGA600'	OPERATION 3 ACCESS 0	  
ADD OPTION aMenu Title OemToAnsi(STR0004)	Action 'VIEWDEF.OGA600'	OPERATION 4 ACCESS 0	  
ADD OPTION aMenu Title OemToAnsi(STR0005)	Action 'VIEWDEF.OGA600'	OPERATION 5 ACCESS 0	
Return aMenu

/*
+=================================================================================================+
| Função    : ModelDef                                                                            |
| Descrição : Prepara o modelDef                                                                  |
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 29/02/2015                                                                          |
+=================================================================================================+ 
*/       
Static Function ModelDef()
Local oModel   := MpFormModel():New('OGA600',,,{|oModel|OGA600GRV(oModel)},)
Local oStruNJC := FwFormStruct(1,"NJC")

oModel:SetDescription(STR0009)
	
// identificador (ID) dado ao componente.
oModel:AddFields("NJCMASTER",Nil,oStruNJC)

//Adicionamos a descrição dos componentes do modelo de dados: 
oModel:GetModel('NJCMASTER'):SetDescription(AGRSX2NOME("NJC"))

oStruNJC:SetProperty("NJC_CODCET",MODEL_FIELD_INIT,{|| 	If(!lLeCodCet,NJA->NJA_CODCET,Space(Len(NJC->NJC_CODCET)))})

oModel:SetVldActivate({|oModel|OGA600AcM(oModel,oStruNJC)})
Return oModel

/*
+=================================================================================================+
| Função    : OGA600AcM                                                                           |
| Descrição : Prepara inicializadores                                                             |
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 29/02/2015                                                                          |
+=================================================================================================+ 
*/  
Static Function OGA600AcM(oModel,oStruNJC)
Local nOpc  := oModel:GetOperation()
local lInic := If(!lLeCodCet,.t.,If(nOpc <> 3,.t.,.f.))

nTotDes := 0
nVLRBru := NJC->NJC_LIQUID*NJC->NJC_PRECO
nVLRIVA := nVLRBru*If(NJC->NJC_ALIIVA = '1',.1050,.2100)
oStruNJC:SetProperty("NJC_PROD"		,MODEL_FIELD_INIT,{|| If(lInic,NJA->NJA_PROD																				   				,Space(Len(NJA->NJA_PROD)))})
oStruNJC:SetProperty("NJC_NOMPRO"	,MODEL_FIELD_INIT,{|| If(lInic,Posicione("SB1",1,Xfilial("SB1")+NJA->NJA_PROD,'B1_DESC')								,Space(40))})
oStruNJC:SetProperty("NJC_SALDO" 	,MODEL_FIELD_INIT,{|| If(lInic,NJA->NJA_SALDO,0)})
oStruNJC:SetProperty("NJC_CODSAF"	,MODEL_FIELD_INIT,{|| If(lInic,NJA->NJA_CODSAF		   																					,Space(Len(NJA->NJA_CODSAF)))})
oStruNJC:SetProperty("NJC_DEPOSI"	,MODEL_FIELD_INIT,{|| If(lInic,NJA->NJA_DEPOSI																								,Space(Len(NJA->NJA_DEPOSI)))})
oStruNJC:SetProperty("NJC_LOJA"	 	,MODEL_FIELD_INIT,{|| If(lInic,NJA->NJA_LOJA																									,Space(Len(NJA->NJA_LOJA)))})
oStruNJC:SetProperty("NJC_NOMDEP"	,MODEL_FIELD_INIT,{|| If(lInic,Posicione("NJ0",1,Xfilial("NJ0")+NJA->NJA_DEPOSI+NJA->NJA_LOJA	,'NJ0_NOME')	,Space(40))})
oStruNJC:SetProperty("NJC_NOMEPO"	,MODEL_FIELD_INIT,{|| If(lInic,Posicione("DBD",1,Xfilial("DBD")+NJC->NJC_PORTO							,'DBD_DESCR')	,Space(40))})
oStruNJC:SetProperty("NJC_NOMVED"	,MODEL_FIELD_INIT,{|| If(lInic,Posicione("SA3",1,Xfilial("SA3")+NJC->NJC_VENDED					  	,'A3_NOME')	,Space(40))})
oStruNJC:SetProperty("NJC_NOMCOR"	,MODEL_FIELD_INIT,{|| If(lInic,Posicione("SYW",1,Xfilial("SYW")+NJC->NJC_CORRED						,'YW_NOME')	,Space(40))})
oStruNJC:SetProperty("NJC_VALORB"	,MODEL_FIELD_INIT,{|| If(nOpc <> 3,nVLRBru,0)})
oStruNJC:SetProperty("NJC_VLBIVA"	,MODEL_FIELD_INIT,{|| If(nOpc <> 3,nVLRIVA,0)})
oStruNJC:SetProperty("NJC_VLRDED"	,MODEL_FIELD_INIT,{|| If(nOpc <> 3,OGA600CALI(,"NJC_TAXADE",.F.),0)})
oStruNJC:SetProperty("NJC_VLRARM"	,MODEL_FIELD_INIT,{|| If(nOpc <> 3,OGA600CALI(,"NJC_TAXIVA",.F.),0)})
oStruNJC:SetProperty("NJC_VLRIVA"	,MODEL_FIELD_INIT,{|| If(nOpc <> 3,OGA600CALI(,"NJC_ALRIVA",.F.),0)})
oStruNJC:SetProperty("NJC_VLRIMP"	,MODEL_FIELD_INIT,{|| If(nOpc <> 3,OGA600CALI(,"NJC_ALIIMP",.F.),0)})
oStruNJC:SetProperty("NJC_VLRDES"	,MODEL_FIELD_INIT,{|| If(nOpc <> 3,OGA600CALI(,"NJC_ALIDES",.F.),0)})
oStruNJC:SetProperty("NJC_VLROUT"	,MODEL_FIELD_INIT,{|| If(nOpc <> 3,OGA600CALI(,"NJC_ALIOUT",.F.),0)})
oStruNJC:SetProperty("NJC_VLRLIQ"	,MODEL_FIELD_INIT,{|| If(nOpc <> 3,nVLRBru+nVLRIVA-nTotDes,0)})
Return .t.

/*
+=================================================================================================+
| Função    : ViewDef                                                                             |
| Descrição : Prepara ViewDef                                                                     |
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 29/02/2015                                                                          |
+=================================================================================================+ 
*/   
Static Function ViewDef()
Local oModel	  	:= FwLoadModel("OGA600"),nx,vVetGA := {}
Local oStruNJC 	:= FwFormStruct(2,"NJC") 
Local vVetOG		:= {"NJC_CODEDU","NJC_VLRDED","NJC_TAXADE","NJC_CODARM","NJC_VLRARM","NJC_TAXIVA","NJC_CODIVA",;
	                 "NJC_ALRIVA","NJC_VLRIVA","NJC_CODIMP","NJC_ALIIMP","NJC_VLRIMP","NJC_CODDES","NJC_ALIDES",;
	                 "NJC_VLRDES","NJC_CODDOU","NJC_ALIOUT","NJC_VLROUT"}
Local vVetGB		:= {"NJC_CODEDU","NJC_VLRDED","NJC_TAXADE"}
Local vVetGC		:= {"NJC_CODARM","NJC_VLRARM","NJC_TAXIVA"}
Local vVetGD		:= {"NJC_CODIVA","NJC_ALRIVA","NJC_VLRIVA"}
Local vVetGE		:= {"NJC_CODIMP","NJC_ALIIMP","NJC_VLRIMP"}
Local vVetGF		:= {"NJC_CODDES","NJC_ALIDES","NJC_VLRDES"}
Local vVetGG		:= {"NJC_CODDOU","NJC_ALIOUT","NJC_VLROUT"}
	                 
For nx := 1 To len(aMatCaNJC[2])
	If X3USADO(Alltrim(aMatCaNJC[2,nx,1])) .And. Ascan(vVetOG,{|x| x = Alltrim(aMatCaNJC[2,nx,1])}) = 0
		Aadd(vVetGA,Alltrim(aMatCaNJC[2,nx,1]))
	EndIf 
Next nx               

// Instancia a View
oView := FwFormView():New()

// Seta o modelo de dados
oView:SetModel(oModel)

// Adiciona os atributos da estrutura da view
oView:AddField('VIEW_NJC',oStruNJC,'NJCMASTER')

// Monta o box horizontal
oView:CreateHorizontalBox('TOTAL',100)

// Seta Owner da Interface
oView:SetOwnerView('VIEW_NJC','TOTAL')

//	Adicionando Grupos na view	
oStruNJC:AddGroup('GRUPOA',STR0010,'',1)
oStruNJC:AddGroup('GRUPOB',STR0011,'',2)	
oStruNJC:AddGroup('GRUPOC',STR0012,'',3)
oStruNJC:AddGroup('GRUPOD',STR0013,'',4)
oStruNJC:AddGroup('GRUPOE',STR0014,'',5)
oStruNJC:AddGroup('GRUPOF',STR0015,'',6)
oStruNJC:AddGroup('GRUPOG',STR0016,'',7)

For nx := 1 To Len(vVetGA)
	oStruNJC:SetProperty(vVetGA[nx],MVC_VIEW_GROUP_NUMBER,'GRUPOA')
Next nx

For nx := 1 To Len(vVetGB)
	oStruNJC:SetProperty(vVetGB[nx],MVC_VIEW_GROUP_NUMBER,'GRUPOB')
Next nx
	
For nx := 1 To Len(vVetGC)
	oStruNJC:SetProperty(vVetGC[nx],MVC_VIEW_GROUP_NUMBER,'GRUPOC')
Next nx
	
For nx := 1 To Len(vVetGD)
	oStruNJC:SetProperty(vVetGD[nx],MVC_VIEW_GROUP_NUMBER,'GRUPOD')
Next nx
	
For nx := 1 To Len(vVetGE)
	oStruNJC:SetProperty(vVetGE[nx],MVC_VIEW_GROUP_NUMBER,'GRUPOE')
Next nx	

For nx := 1 To Len(vVetGF)
	oStruNJC:SetProperty(vVetGF[nx],MVC_VIEW_GROUP_NUMBER,'GRUPOF')
Next nx	

For nx := 1 To Len(vVetGG)
	oStruNJC:SetProperty(vVetGG[nx],MVC_VIEW_GROUP_NUMBER,'GRUPOG')
Next nx
Return oView

/*
+=================================================================================================+
| Função    : OGA600GRV                                                                           |
| Descrição : Atualiza o certificado                                                              |
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 29/02/2015                                                                          |
+=================================================================================================+ 
*/
Static Function OGA600GRV(oModel)
DbSelectArea("NJC")
nLiqui := NJC->NJC_LIQUID
FWFormCommit(oModel)
DbSelectArea("NJA")
RecLock("NJA",.F.)
If oModel:GetOperation() = 3 .Or. oModel:GetOperation() = 4
	If oModel:GetOperation() = 4
		NJA->NJA_SALDO 	+= nLiqui
		NJA->NJA_LIQDAD -= nLiqui
	EndIf	
	NJA->NJA_SALDO 	-= NJC->NJC_LIQUID
	NJA->NJA_LIQDAD += NJC->NJC_LIQUID
ElseIf oModel:GetOperation() = 5
	NJA->NJA_SALDO 	+= NJC->NJC_LIQUID
	NJA->NJA_LIQDAD -= NJC->NJC_LIQUID
Endif
MsUnlock()
Return .T.

/*
+=================================================================================================+
| Função    : OGA600CER                                                                           |
| Descrição : Validação do certificado                                                            |
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 29/02/2015                                                                          |
+=================================================================================================+ 
*/
Function OGA600CER() 
If lLeCodCet

   If !ExistCpo("NJA",FwFldGet("NJC_CODCET"))
   	Return .f.
   EndIf
   If !OGA500VLSS(STR0017)
   	Return .f.
   EndIf
EndIf
Return .t.

/*
+=================================================================================================+
| Função    : OGA600VAL                                                                           |
| Descrição : Validação do valor a liquidar                                                       |
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 29/02/2015                                                                          |
+=================================================================================================+ 
*/
Function OGA600VAL()
If FwFldGet("NJC_LIQUID") > FwFldGet("NJC_SALDO")
	Help(,1,"HELP",,STR0018,1,0)
	Return .f.
EndIf	
OGA600VLB()
Return .t.

/*
+=================================================================================================+
| Função    : OGA600VLB                                                                           |
| Descrição : Calcula os valores                                                                  |
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 01/03/2015                                                                          |
+=================================================================================================+ 
*/
Function OGA600VLB()
Local oModel	:= FwModelActive(),nx
Local oNJC   := oModel:GetModel():GetModel("NJCMASTER")
Local aMatCa := {{"NJC_VLRDED","NJC_TAXADE"},{"NJC_VLRARM","NJC_TAXIVA"},{"NJC_VLRIVA","NJC_ALRIVA"},;  
						 {"NJC_VLRIMP","NJC_ALIIMP"},{"NJC_VLRDES","NJC_ALIDES"},{"NJC_VLROUT","NJC_ALIOUT"}}

oNJC:SetValue("NJC_VALORB",0)
oNJC:SetValue("NJC_VLBIVA",0)
If !Naovazio(FwFldGet("NJC_PRECO")) .Or. !Positivo(FwFldGet("NJC_PRECO"))
	Return .f.
EndIf	
If !Empty(FwFldGet("NJC_LIQUID"))
	oNJC:SetValue("NJC_VALORB",FwFldGet("NJC_LIQUID")*FwFldGet("NJC_PRECO"))
	oNJC:SetValue("NJC_VLBIVA",FwFldGet("NJC_VALORB")*If(FwFldGet("NJC_ALIIVA") = '1',.1050,.2100))
EndIf

For nx := 1 To Len(aMatCa)
	OGA600CALI(aMatCa[nx,1],aMatCa[nx,2])  
Next nx
OGA600LIQ()
Return .t.

/*
+=================================================================================================+
| Função    : OGA600CALI                                                                          |
| Descrição : Calcula o valor dedução,retenção,impostos e outros                                  |
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 02/03/2015                                                                          |
+=================================================================================================+ 
*/
Function OGA600CALI(cCamp,cPerc,lNotIn)
If lNotIn = Nil
	oModel1	:= FwModelActive()
	oNJC1   := oModel1:GetModel():GetModel("NJCMASTER")
	oNJC1:SetValue(cCamp,0)
	If !Empty(FwFldGet("NJC_VALORB"))
		oNJC1:SetValue(cCamp,FwFldGet("NJC_VALORB")*FwFldGet(cPerc)/100)
	EndIf
	OGA600LIQ()
Else
	nValRet := nVLRBru*&("NJC->"+cPerc)/100
	nTotDes += nValRet
EndIf	
Return If(lNotIn = Nil,.t.,nValRet)

/*
+=================================================================================================+
| Função    : OGA600LIQ                                                                           |
| Descrição : Calcula o valor líquido                                                             |
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 02/03/2015                                                                          |
+=================================================================================================+ 
*/
Static Function OGA600LIQ()
Local oModel	:= FwModelActive()
Local oNJC   := oModel:GetModel():GetModel("NJCMASTER")
oNJC:SetValue("NJC_VLRLIQ",0)

If !Empty(FwFldGet("NJC_VALORB"))
	oNJC:SetValue("NJC_VLRLIQ",FwFldGet("NJC_VALORB")+FwFldGet("NJC_VLBIVA")-(FwFldGet("NJC_VLRARM")+FwFldGet("NJC_VLRDED")+;
											 FwFldGet("NJC_VLRIVA")+FwFldGet("NJC_VLRIMP")+FwFldGet("NJC_VLRDES")+FwFldGet("NJC_VLROUT"))) 
EndIf
Return .t.