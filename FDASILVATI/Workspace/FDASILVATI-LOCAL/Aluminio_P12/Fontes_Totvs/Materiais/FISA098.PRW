#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FISA098.CH"
//-------------------------------------------------------------------
/*/{Protheus.doc} FISA098
Tabela de Movimentação Acumulada de Produtos

@author Mauro Afonso Gonçalves
@since 14.04.2015
@version 1.0

/*/
//-------------------------------------------------------------------
Function FISA098()
Local oBrowse

IF  AliasIndic("F0D") 
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("F0D")
	oBrowse:SetDescription(STR0001) //Movimentação Acumulada de Produtos
	oBrowse:Activate()
Else
	Help("",1,"Help","Help",STR0002,1,0) //Tabela F0D não cadastrada no sistema!
EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc}MenuDef                                     
Funcao generica MVC com as opcoes de menu

@author Mauro Afonso Gonçalves
@since 16.02.2015
@version 1.0

/*/
//-------------------------------------------------------------------                                                                                            
Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.FISA098' OPERATION 2 ACCESS 0 //'Visualizar'
ADD OPTION aRotina TITLE STR0004 ACTION 'GerAcuProd()'    OPERATION 3 ACCESS 0 // 'Gerar'
ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.FISA098' OPERATION 5 ACCESS 0 //'Excluir'
		
Return aRotina
//-------------------------------------------------------------------
/*/{Protheus.doc}  ModelDef
Funcao generica MVC do model

@author Mauro Afonso Gonçalves
@since 16.02.2015
@version 1.0

/*/
//-------------------------------------------------------------------

Static Function ModelDef()
Local oModel
Local oStruct := FWFormStruct(1,"F0D")    
	
oModel	:=	MPFormModel():New('FISA098MOD')
oModel:AddFields('FISA098MOD',,oStruct)	   
	
Return oModel 

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@author Mauro Afonso Gonçalves
@since 16.02.2015
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView   := FWFormView():New()
Local oModel  := FWLoadModel("FISA098")
Local oStruct := FWFormStruct(2,"F0D")	

oView:SetModel(oModel)
oView:AddField("VIEW_CAB",oStruct,'FISA098MOD')	
oView:CreateHorizontalBox("CABEC",100)
oView:SetOwnerView("VIEW_CAB","CABEC")	
	
Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} GerAcuProd
Gera o acumulado dos produtos

@author Mauro Afonso Gonçalves
@since 15.04.2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function GerAcuProd(lAuto,cProd,dDtIni,dDtFim)
Local oObj
Local oTProces
Local nOpcA		:=	0
Local aSays		:=	{}
Local aButtons	:=	{}
Local bProcesso	:= { |oSelf| FSA98PROC( oSelf ) }

Pergunte("FSA098",.F.)

oTProces := tNewProcess():New( "FISA098" , STR0001 , bProcesso , STR0006 + STR0007 + STR0008, "FSA098",,,,,.T.,.T.) 
//oTProces:SaveLog(OemToAnsi(STR0008))

Return(.T.)

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuCLN
Popula a tabela CLN

@author Mauro Afonso Gonçalves
@since 15.04.2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function FSA98PROC()
Local nRazao		:=  0
Local nAlqCrPres	:=  0
Local nAliqPrev		:=  3
Local cAlsQry		:= ""
Local cSelPrd		:= ""
Local cEstEx		:= "EX"
Local dDtFim		:= LastDay(CTOD("01"+"/"+Strzero(Month(ddatabase)-1,2,0)+"/"+Alltrim(Str(Year(ddatabase)))))
Local dCalc			:= dDtFim - (VAL(MV_PAR01) * 30)
Local dDtIni		:= CTOD("01"+"/"+StrZero(Month(dCalc),2,0)+"/"+Alltrim(Str(Year(dCalc))))
Local cMVEstado		:= SuperGetMv("MV_ESTADO")

dbSelectArea("SB1")
dbSetOrder(1)
Begin Sequence   
		 
#IFDEF TOP
   	If (TcSrvType()<>"AS/400")

		cSelGrp	:= "%" + " SD1.D1_GRUPO >= '" +%Exp:(MV_PAR04)% +"' AND SD1.D1_GRUPO <= '" +%Exp:(MV_PAR05)% + "'%"		
		cSelPrd	:= "%" + " SD1.D1_COD >= '" +%Exp:(MV_PAR02)% +"' AND SD1.D1_COD <= '" +%Exp:(MV_PAR03)% +"' AND SD1.D_E_L_E_T_=''" + "%"
						
		cAlsQry	:=	GetNextAlias()
		
		BeginSql Alias cAlsQry
		
			COLUMN D1_EMISSAO AS DATE
		
			SELECT SD1.D1_COD,
					SUM(Case When SF1.F1_EST=%Exp:cMVEstado% AND SF1.F1_EST<> %Exp:cEstEx% Then SD1.D1_TOTAL End) as VlrAcuEst,
					SUM(Case When SF1.F1_EST<>%Exp:cMVEstado% AND SF1.F1_EST<> %Exp:cEstEx% Then SD1.D1_TOTAL End) as VlrAcuInt,
					SUM(Case When SF1.F1_EST=%Exp:cEstEx% Then SD1.D1_TOTAL End) as VlrAcuExt
			 
			FROM %Table:SD1% SD1
			JOIN %Table:SF1% SF1 ON(SF1.F1_FILIAL=%xFilial:SF1% AND SF1.F1_DOC=SD1.D1_DOC AND SF1.F1_SERIE=SD1.D1_SERIE AND SF1.F1_FORNECE=SD1.D1_FORNECE AND SF1.F1_LOJA=SD1.D1_LOJA AND SF1.%NotDel%)
			
			WHERE	SD1.D1_FILIAL = %xFilial:SD1% AND 
					SD1.D1_EMISSAO BETWEEN %Exp:dDtIni% AND %Exp:dDtFim% AND
					%Exp:cSelGrp% AND
					%Exp:cSelPrd%
					
			Group by SD1.D1_COD		
			
			Having	SUM(Case When SF1.F1_EST=%Exp:cMVEstado% Then SD1.D1_TOTAL End) > 0 Or
					SUM(Case When SF1.F1_EST<>%Exp:cMVEstado% Then SD1.D1_TOTAL End) > 0 Or
					SUM(Case When SF1.F1_EST=%Exp:cEstEx% Then SD1.D1_TOTAL End) > 0
		EndSql
	EndIf
#ENDIF	
While !(cAlsQry)->(EOF())
	If !F0D->(MsSeek(xFilial("F0D") + (cAlsQry)->D1_COD + DTOS(dDtIni)))
		RecLock('F0D',.T.)
		F0D->F0D_FILIAL	:= xFilial("F0D")
		F0D->F0D_CODPRD	:= (cAlsQry)->D1_COD 
		F0D->F0D_PERIOD := MV_PAR01
		F0D->F0D_DTINIP	:= dDtIni
		F0D->F0D_DTFIMP	:= dDtFim
		F0D->F0D_VLEEST	:= (cAlsQry)->VlrAcuEst 
		F0D->F0D_VLEINT	:= (cAlsQry)->VlrAcuInt
		F0D->F0D_VLEEXT := (cAlsQry)->VlrAcuExt 
		F0D->(MsUnlock())
/*
+--------------------------------------------------------------------------------------------------+
|             Exemplo do calculo para o crédito presumido sobre arroz (Santa Catarina).            |
+--------------------------------------------------------------------------------------------------+
|                                                                                                  |
| A) Percentual previsto para o crédito presumido previsto: 3%;                                    |
| B) Total de saída no período do Estabelecimento: 500.000,00;                                     |
| C) Entrada Estadual nos últimos 12 meses: 800.000,00;                                            |
| D) Estrada total nos últimos 12 meses: 1.000.000,00;                                             |
| E) Total da saída interestadual de arroz beneficiado pelo próprio estabelecimento: 200.000,00.   |
|                                                                                                  |
| Cálculo:                                                                                         |
| F) Razão: C / D (800.000 / 1.000.000) = 0,8                                                      |
| G) F * A (0,80 * 3) = 2,4                                                                        |
| H) E * G (200.000 * 2,4%) = 4.800,00                                                             |
+--------------------------------------------------------------------------------------------------+
| O resultado do item "G" será gravado na alíquota de crédito presumido no produto para utilização |
| do processo de faturamento padrão do protheus.                                                   |
+--------------------------------------------------------------------------------------------------+
*/
		nRazao 		:= F0D->F0D_VLEEST / ( F0D->F0D_VLEEST + F0D->F0D_VLEINT )
		nAlqCrPres	:= ( nRazao * nAliqPrev )
		IF SB1->(MsSeek(xFilial("F0D")+F0D->F0D_CODPRD))
			RecLock('SB1',.F.)
			SB1->B1_CRDPRES := nAlqCrPres
			SB1->(MsUnlock())
		Endif
		(cAlsQry)->(DbSkip())
	Endif	
Enddo	
(cAlsQry)->(DbCloseArea())
End Sequence
Return .T.