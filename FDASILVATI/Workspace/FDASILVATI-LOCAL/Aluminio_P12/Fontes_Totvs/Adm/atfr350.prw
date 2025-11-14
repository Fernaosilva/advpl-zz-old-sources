#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH"
#INCLUDE "ATFR350.CH" 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Defines do array que representa das 1 perguntas³
//³do relatorio                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE PERIODO_DE			1
#DEFINE PERIODO_ATE			2
#DEFINE DEMONSTRAR			3
#DEFINE TAXA_DE				4
#DEFINE TAXA_ATE				5
#DEFINE QUEBRA					6
#DEFINE ENTIDADE_BASE			7
#DEFINE CODIGO					08
#DEFINE REVISAO				09
#DEFINE TIPO_MOV				10
#DEFINE COND_FILIAL			11
#DEFINE COND_TIPDEP			12

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tipos de Entidades Base³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE CONTA				1
#DEFINE CCUSTO				2
#DEFINE SUBCONTA			3
#DEFINE CLASSE				4

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tipos de relatorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE ANALITICO		1
#DEFINE SINTETICO		2

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tipos de quebra³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE TODAS			1
#DEFINE DATA_MOV		2
#DEFINE ENTIDADE		3 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tipos de Movimentos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE TODOS_MOV				1
#DEFINE SIMUL_TODOS_MOV		2
#DEFINE SIMUL_REAL_MOV		3
#DEFINE SIMUL_MOD_MOV			4
#DEFINE SALDO_MOV				5

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ATFR350   ºAutor  ³Alvaro Camillo Neto º Data ³  12/02/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Relatorio de movimentos de Simulação                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAATF - Ativo Fixo                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ATFR350()
Local oReport			:= nil
Local aRet				:= Array(12)
Local cPerg1			:= "AF350A"
Local cPerg2			:= "AF350B"  
Local cTitulo			:= STR0001 //"Projeção da Depreciação"
Local cAliasQry		:= GetNextAlias()
Local lRet				:= .T.
Local lSelTpDep		:= FindFunction("ATFGeTpDp")
Local lTpDepr			:= SNS->(FieldPos('NS_TPDEPR')) > 0

Private aSelFil	:= {}
Private aSelTpDep	:= {}      

If FindFunction("TRepInUse") .And. TRepInUse()
	AjustaSX1A(cPerg1)
	If (lRet := Pergunte(cPerg1, .T.))	
		lSelFil	:= (MV_PAR11 == 1)
		lSelTpDep	:= lTpDepr .And. lSelTpDep .AND. (MV_PAR12 == 1)
			
		aRet[PERIODO_DE] 		:= MV_PAR01
		aRet[PERIODO_ATE] 	:= MV_PAR02
		aRet[DEMONSTRAR] 		:= MV_PAR03	
		aRet[TAXA_DE] 			:= MV_PAR04	
		aRet[TAXA_ATE] 		:= MV_PAR05		
		aRet[QUEBRA]			:= MV_PAR06	
		aRet[ENTIDADE_BASE]	:= MV_PAR07
		aRet[CODIGO]			:= MV_PAR08
		aRet[REVISAO]			:= MV_PAR09
		aRet[TIPO_MOV]		:= MV_PAR10
		aRet[COND_FILIAL]		:= MV_PAR11
		aRet[COND_TIPDEP]		:= MV_PAR12

		If lRet
			If lSelFil .And. Len( aSelFil ) <= 0
				aSelFil := AdmGetFil()
				If Len( aSelFil ) <= 0
					Return
				EndIf
			EndIf
			
			If lSelTpDep .AND. lTpDepr
				aSelTpDep := ATFGeTpDp()	
				If Len( aSelTpDep ) <= 0
					Return
				EndIf 		
			EndIf
		EndIf
		
		AjustaSX1B(cPerg2)
		Pergunte(cPerg2, .T.)
		  
		oReport := ReportDef(aRet,cTitulo,cAliasQry,lTpDepr,cPerg1,cPerg2) 
		oReport:PrintDialog()  
	Endif 
Else
	Alert(STR0002) //"Este relatório só está disponível a partir da Release 4."
EndIf

Return

	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Alvaro Camillo Neto º Data ³  13/02/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Definição do Relatorio                                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ATFR350                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef(aParam,cTitulo,cAliasQry,lTpDepr,cPerg1,cPerg2)  

Local oReport  	 	:= nil
Local cReport 		:= "ATFR350"
Local oSNS   			:= nil
Local oBreak	   		:= nil
Local cQuebra			:= ""
Local cCpoBase		:= ""
Local cTotal			:= ""
Local cOrdem 			:= ""
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define a quebra do relatório³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aParam[QUEBRA] == TODAS  
	cQuebra := "NS_FILIAL+NS_DATA"
	cOrdem  := "NS_FILIAL,NS_DATA"
Else
	cQuebra := "NS_FILIAL"
	cOrdem  := "NS_FILIAL"
EndIf

If aParam[QUEBRA] == DATA_MOV
	cQuebra += "+NS_DATA"
	cOrdem += ",NS_DATA"
	cCpoBase := "%NS_DATA%"
	cTotal := STR0004 //"Total da Data" 
Else
	Do Case
		Case aParam[ENTIDADE_BASE] == CONTA
			cQuebra += "+NS_CONTA"
			cOrdem  += ",NS_CONTA"
			cTotal := STR0005 //"Total da Conta"	
		Case aParam[ENTIDADE_BASE] == CCUSTO
			cQuebra += "+NS_CONTA+NS_CCUSTO"
			cOrdem  += ",NS_CONTA,NS_CCUSTO"
			cTotal := STR0006 //"Total do C Custo" 
		Case aParam[ENTIDADE_BASE] == SUBCONTA
			cQuebra += "+NS_CONTA+NS_CCUSTO+NS_SUBCTA"
			cOrdem  += ",NS_CONTA,NS_CCUSTO,NS_SUBCTA"
			cTotal := STR0007 //"Total da SubConta"
		Case aParam[ENTIDADE_BASE] == CLASSE
			cQuebra += "+NS_CONTA+NS_CCUSTO+NS_SUBCTA+NS_CLVL"
			cOrdem  += ",NS_CONTA,NS_CCUSTO,NS_SUBCTA,NS_CLVL"
			cTotal := STR0008 //"Total da Classe Vlr"		
	EndCase
EndIf

If  aParam[DEMONSTRAR] == ANALITICO
	cOrdem += ",NS_CBASE,NS_ITEM"	
EndIf	

/*
 * Definição padrão do relatório TReport
 */
oReport  := TReport():New( cReport, cTitulo, cPerg1 , { |oReport| RepATF350(oReport,aParam,cOrdem,cAliasQry,lTpDepr,cPerg2) }, cTitulo )

	/*
	 * Desabilita o botão de parâmetros de customizações do relatório TReport
	 */
	oReport:ParamReadOnly()
	
	/*
	 * Configura o formato do relatório para 'Paisagem'
	 */
	oReport:SetLandScape()
	
	oReport:DisableOrientation()
	
	oReport:HideParamPage()
	
	DEFINE SECTION oSNS OF oReport TITLE STR0003 TABLES "SNS" //"Movimentos"
	TRCell():New(oSNS,"NS_FILIAL", "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.) 
	 
	If aParam[DEMONSTRAR] == ANALITICO
		TRCell():New(oSNS,"NS_DATA"		, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.)
		TRCell():New(oSNS,"NS_CONTA"	, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.) 
		TRCell():New(oSNS,"NS_CCUSTO"	, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.)
		TRCell():New(oSNS,"NS_SUBCTA"	, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.)
		TRCell():New(oSNS,"NS_CLVL"		, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.)
		TRCell():New(oSNS,"NS_CBASE"	, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.)
		TRCell():New(oSNS,"NS_ITEM"		, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.)
		TRCell():New(oSNS,"NS_TPMOV"	, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.)
		
		If lTpDepr
			TRCell():New(oSNS,"NS_TPDEPR"	, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.)
		EndIf
		
		TRCell():New(oSNS,"NS_VLRMOV1"	, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,{|| IIF((cAliasQry)->NS_TPMOV == "0",(cAliasQry)->NS_VLRACM1,(cAliasQry)->NS_VLRMOV1)},/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.)		 	 
		TRCell():New(oSNS,"NS_VLRMOV2"	, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,{|| IIF((cAliasQry)->NS_TPMOV == "0",(cAliasQry)->NS_VLRACM2,(cAliasQry)->NS_VLRMOV2)},/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.)
		TRCell():New(oSNS,"NS_VLRMOV3"	, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,{|| IIF((cAliasQry)->NS_TPMOV == "0",(cAliasQry)->NS_VLRACM3,(cAliasQry)->NS_VLRMOV3)},/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.)
		TRCell():New(oSNS,"NS_VLRMOV4"	, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,{|| IIF((cAliasQry)->NS_TPMOV == "0",(cAliasQry)->NS_VLRACM4,(cAliasQry)->NS_VLRMOV4)},/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.)
		TRCell():New(oSNS,"NS_VLRMOV5"	, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,{|| IIF((cAliasQry)->NS_TPMOV == "0",(cAliasQry)->NS_VLRACM5,(cAliasQry)->NS_VLRMOV5)},/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.)
	ElseIf aParam[DEMONSTRAR] == SINTETICO
		If aParam[QUEBRA] == DATA_MOV .Or. aParam[QUEBRA] == TODAS 
			TRCell():New(oSNS,"NS_DATA"		, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.)
		EndIf   
		If aParam[QUEBRA] == ENTIDADE .Or. aParam[QUEBRA] == TODAS
			Do Case
				Case aParam[ENTIDADE_BASE] == CONTA
					TRCell():New(oSNS,"NS_CONTA"	, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.) 
				Case aParam[ENTIDADE_BASE] == CCUSTO
					TRCell():New(oSNS,"NS_CONTA"	, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.) 
					TRCell():New(oSNS,"NS_CCUSTO"	, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.) 
				Case aParam[ENTIDADE_BASE] == SUBCONTA
					TRCell():New(oSNS,"NS_CONTA"	, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.) 
					TRCell():New(oSNS,"NS_CCUSTO"	, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.) 
					TRCell():New(oSNS,"NS_SUBCTA"	, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.)
				Case aParam[ENTIDADE_BASE] == CLASSE
					TRCell():New(oSNS,"NS_CONTA"	, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.) 
					TRCell():New(oSNS,"NS_CCUSTO"	, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.) 
					TRCell():New(oSNS,"NS_SUBCTA"	, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.)
					TRCell():New(oSNS,"NS_CLVL"		, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.) 
			EndCase
		EndIf
			
		TRCell():New(oSNS,"NS_VLRMOV1"	, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.)		 	 
		TRCell():New(oSNS,"NS_VLRMOV2"	, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.)
		TRCell():New(oSNS,"NS_VLRMOV3"	, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.)
		TRCell():New(oSNS,"NS_VLRMOV4"	, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.)
		TRCell():New(oSNS,"NS_VLRMOV5"	, "SNS", /*X3Titulo*/, /*cPicture*/, /*Tamanho*/,/*lPixel*/,/*bBlock*/,/*cAlign*/,/*lLineBreak*/.T.,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/.T.)
	EndIF
	 		
	DEFINE FUNCTION FROM oSNS:Cell("NS_VLRMOV1") FUNCTION SUM NO END SECTION 
	DEFINE FUNCTION FROM oSNS:Cell("NS_VLRMOV2") FUNCTION SUM NO END SECTION
	DEFINE FUNCTION FROM oSNS:Cell("NS_VLRMOV3") FUNCTION SUM NO END SECTION
	DEFINE FUNCTION FROM oSNS:Cell("NS_VLRMOV4") FUNCTION SUM NO END SECTION
	DEFINE FUNCTION FROM oSNS:Cell("NS_VLRMOV5") FUNCTION SUM NO END SECTION
      
	oSNS:SetAutoSize()

Return oReport


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RepATF350 ºAutor  ³ Alvaro Camillo Netoº Data ³  13/02/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Realiza a query dos dados da simulacao da depreciação      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ATFR350                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RepATF350(oReport,aParam,cOrdem,cAliasQry,lTpDepr,cPerg2)

Local oSecSNS		:= oReport:Section(1)
Local dDataDe		:= aParam[PERIODO_DE]
Local dDataAte	:= aParam[PERIODO_ATE]
Local nTxDe		:= aParam[TAXA_DE]
Local nTxAte		:= aParam[TAXA_ATE] 
Local cCodigo 	:= aParam[CODIGO]
Local cRevisao	:= aParam[REVISAO]
Local cTpMov		:= ""
Local cCpoBase	:= "%" + cOrdem + "%"
Local lSelFil		:= (MV_PAR11 == 1)
Local cCondFil	:= ""
Local cCondRev	:= "% %"
Local cTmpFil

/*
 * Variáveis de Campos Adicionais
 */ 
Local cCposAds	:= "%%"

/*
 * Se existir o campo de método de depreciação, o mesmo será adicionado a query
 */
If lTpDepr
	cCposAds := "% SNS.NS_TPDEPR , %"
EndIf
 
/*
 * Tratamento do Filtro de Filiais de acordo com Pergunte "Seleciona Filial ?"
 */
If lSelFil
	cCondFil 	:= "SNS.NS_FILIAL " + GetRngFil( aSelfil , "SNS", .T., @cTmpFil ) + " "
	cCondFil 	:= "%" + cCondFil + "%"
Else
	cCondFil 	:= "% SNS.NS_FILIAL = '" + XFILIAL("SNS") + "' %"
EndIf

//Filtra Classificações patrimoniais
If Len(aSelTpDep) > 0 
	cCondRev := "% AND  NS_TPDEPR IN " + FormatClass(aSelTpDep, .T.) + " %"
EndIf

Do Case
	Case aParam[TIPO_MOV] == TODOS_MOV
		cTpMov	:= "% '0','1','2' %"
	Case aParam[TIPO_MOV] == SALDO_MOV
		cTpMov	:= "% '0' %"	  
  	Case aParam[TIPO_MOV] == SIMUL_REAL_MOV
		cTpMov	:= "% '1' %"
  	Case aParam[TIPO_MOV] == SIMUL_MOD_MOV
		cTpMov	:= "% '2' %"
  	Case aParam[TIPO_MOV] == SIMUL_TODOS_MOV
		cTpMov	:= "% '1','2' %"
EndCase
cOrdem := '%'+cOrdem+'%'

MakeSqlExpr(cPerg2)

// ---------------------------------------------//
//    Query Analitico 
//----------------------------------------------//
If aParam[DEMONSTRAR] == ANALITICO  
	BEGIN REPORT QUERY oSecSNS
		BeginSql alias cAliasQry	
			SELECT
				SNS.NS_FILIAL ,
				SNS.NS_DATA ,
				SNS.NS_TPMOV NS_TPMOV,
				SNS.NS_CBASE ,
				SNS.NS_ITEM ,
				SNS.NS_TIPOCNT ,
				SNS.NS_CONTA ,
				SNS.NS_CCUSTO ,
				SNS.NS_SUBCTA ,
				SNS.NS_CLVL ,
				%exp:cCposAds%
				SNS.NS_VLRMOV1 NS_VLRMOV1,
				SNS.NS_VLRMOV2 NS_VLRMOV2,
				SNS.NS_VLRMOV3 NS_VLRMOV3,
				SNS.NS_VLRMOV4 NS_VLRMOV4,
				SNS.NS_VLRMOV5 NS_VLRMOV5,
				SNS.NS_VLRACM1 NS_VLRACM1,
				SNS.NS_VLRACM2 NS_VLRACM2,
				SNS.NS_VLRACM3 NS_VLRACM3,
				SNS.NS_VLRACM4 NS_VLRACM4,
				SNS.NS_VLRACM5 NS_VLRACM5				 		
			FROM
				%table:SNS% SNS 
			WHERE
				SNS.%notDel%								AND
				%exp:cCondFil%							AND
				SNS.NS_DATA		>= %exp:dDataDe%		AND
				SNS.NS_DATA		<= %exp:dDataAte%		AND 	
				SNS.NS_TXDEPR1	>= %exp:nTxDe%			AND 	 		
				SNS.NS_TXDEPR1	<= %exp:nTxAte%		AND
				SNS.NS_CODIGO		= %exp:cCodigo%		AND
				SNS.NS_REVISAO	= %exp:cRevisao%		AND				
				SNS.NS_TPMOV IN (%exp:cTpMov%)
				%exp:cCondRev%												 
			ORDER BY %exp:cOrdem%
		EndSql	
	END REPORT QUERY oSecSNS PARAM mv_par01, mv_par02, mv_par03, mv_par04
Else

// ---------------------------------------------//
//    Query Sintetico 
//----------------------------------------------// 
	BEGIN REPORT QUERY oSecSNS
		BeginSql alias cAliasQry	
			SELECT
				%EXP:cCpoBase% ,
				SUM(NS_VLRMOV1) NS_VLRMOV1 ,
				SUM(NS_VLRMOV2) NS_VLRMOV2 ,
				SUM(NS_VLRMOV3) NS_VLRMOV3 ,
				SUM(NS_VLRMOV4) NS_VLRMOV4 ,
				SUM(NS_VLRMOV5) NS_VLRMOV5 		
			FROM
				%table:SNS% SNS
			WHERE
				SNS.%notDel%						AND
				%exp:cCondFil%					AND
				NS_DATA		>= %exp:dDataDe% 	AND
				NS_DATA		<= %exp:dDataAte%	AND 	
				NS_TXDEPR1 	>= %exp:nTxDe% 	AND 	 		
				NS_TXDEPR1 	<= %exp:nTxAte% 	AND
				NS_CODIGO = %exp:cCodigo% 		AND
				NS_REVISAO = %exp:cRevisao% 	AND
				NS_TPMOV In (%exp:cTpMov%)
				%exp:cCondRev%  
			GROUP BY %EXP:cCpoBase%
			ORDER BY %EXP:cCpoBase% 	
		EndSql	
	END REPORT QUERY oSecSNS PARAM mv_par01, mv_par02, mv_par03, mv_par04
EndIf 
CtbTmpErase(cTmpFil)
oSecSNS:Print()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CriaSx1   ºAutor  ³Alvaro Camillo Neto º Data ³  13/02/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria as perguntas do relatório                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ATFR350                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjustaSX1A(cPerg)

Local aHlpPor := {}
Local aHlpEng := {}
Local aHlpSpa := {}
Local lTpDepr	:= SNS->(FieldPos('NS_TPDEPR')) > 0
Local aArea	:= GetArea()

aHlpPor := {"Define a data inicial do intervalo do "," período da simulação de depreciação ","a ser compreendido no filtro dos"," movimentos a serem impressos."}
aHlpEng := {"Defines the start date of period"," interval od depreciation simulation"," to be comprised in the filter of"," transactions to be printed."}
aHlpSpa := {"Define la fecha inicial del ","intervalo del periodo de la ","simulacion de depreciacion que se"," utilizara en el filtro de"," los movimientos por imprimir."}
PutSx1(cPerg,	"01","Período de ?","Periodo de ?","Period from ?","mv_ch1","D",08,0,1,;  
				"G","","","","","mv_par01","","","","","","","","","","","","","","","","",aHlpPor,aHlpEng,aHlpSpa)

aHlpPor := {"Define a data final do intervalo do "," período da simulação de depreciação ","a ser compreendido no filtro dos"," movimentos a serem impressos."}
aHlpSpa := {"Define la fecha final del intervalo"," del periodo de la simulacion de"," depreciacion que se utilizara en"," el filtro de los movimientos por"," imprimir."} 
aHlpEng := {"Defines the end date of period"," interval od depreciation simulation"," to be comprised in the filter of"," transactions to be printed."}
PutSx1(cPerg,	"02","Período até ?","Periodo a ?","Period to ?","mv_ch2","D",08,0,1,;   
				"G","","","","","mv_par02","","","","","","","","","","","","","","","","",aHlpPor,aHlpEng,aHlpSpa)
				
aHlpPor := {"Define se o relatório deve ser"," impresso no formato sintético"," ou analítico."}
aHlpSpa := {"Define si debe imprimirse el ","informe en formato sintetico"," o analitico."} 
aHlpEng := {"Defines if report must be ","printed in detailed or summarized"," format."}
PutSx1(cPerg,	"03","Demonstrar ?","Demostrar ?","Display ?","mv_ch3","N",01,0,1,;  
				"C","","","","","mv_par03","Analítico","Analitico","Detailed","","Sintético","Sintetico","Summarized","","","","","","","","","",aHlpPor,aHlpEng,aHlpSpa)
				
aHlpPor := {"Define o valor inicial do intervalo"," do taxa de depreciação dos ","movimentos da simulação de ","depreciação a ser compreendido"," no filtro dos movimentos ","a serem impressos."}
aHlpSpa := {"Define el valor inicial del intervalo"," de la tasa de depreciacion de ","los movimientos de la simulacion de"," depreciacion que se utilizara en el ","filtro de los movimientos por"," imprimir."} 
aHlpEng := {"Defines if initial value of interval"," of depreciation rate of ","transactions of depreciation ","simulation to be comprised in"," the filter of transactions ","to be printed."}
PutSx1(cPerg,	"04","Taxa Depreciação de ?","Tasa Depreciacion de ?","Depreciation Rate from ?","mv_ch4","N",TamSX3("N3_TXDEPR1")[1],TamSX3("N3_TXDEPR1")[2],1,;  
				"G","","","","","mv_par04","","","","","","","","","","","","","","","","",aHlpPor,aHlpEng,aHlpSpa)
				
aHlpPor := {"Define o valor final do intervalo do "," taxa de depreciação dos movimentos da"," simulação de depreciaçãoa ser ","compreendido no filtro dos movimentos ","a serem impressos."}
aHlpEng := {"Defines the final value of interval"," of depreciation rate of transactions"," of depreciation simulation to be ","comprised in the filter of ","transactions to be printed."}
aHlpSpa := {"Define el valor final del intervalo"," de la tasa de depreciacion de"," los movimientos de simulacion de"," depreciacion que se utilizara"," en el filtro de los movimientos"," por imprimir."}
PutSx1(cPerg,	"05","Taxa Depreciação até ?","Tasa Depreciacion a ?","Depreciation Rate to ?","mv_ch5","N",TamSX3("N3_TXDEPR1")[1],TamSX3("N3_TXDEPR1")[2],1,;  
				"G","","","","","mv_par05","","","","","","","","","","","","","","","","",aHlpPor,aHlpEng,aHlpSpa)
				
aHlpPor := {"Define como será a quebra do ","relatório:"," Todas as quebras, por Data ou ","por Entidade Contábil."}
aHlpSpa := {"Define como sera la division ","del informe: todas las divisiones"," por Fecha o por Ente contable."} 
aHlpEng := {"Defines the break of report:"," all the breaks, by Date or by"," Accounting Entity."}
PutSx1(cPerg,	"06","Quebra ?","Division ?","Break ?","mv_ch6","N",01,0,1,;  
				"C","","","","","mv_par06","Todas","","","","Data","","","Entidade","","","","","","","","",aHlpPor,aHlpEng,aHlpSpa)
				
aHlpPor := {"Define qual entidade contábil será ","utilizada na quebra do relatório quando"," selecionado a quebra por entidade ou"," todas as quebras."}
aHlpSpa := {"Define el ente contable que se ","utilizara en la division del informe"," cuando se selecciona la division por"," ente o todas las divisiones."} 
aHlpEng := {"Defines the accounting entity"," to be used in report break ","when the break by entity or ","all breaks are selected."}
PutSx1(cPerg,	"07","Entidade Base ?","Entidad Base ?","Base Entity ?","mv_ch7","N",01,0,1,;  
				"C","","","","","mv_par07","Conta Contábil","Cuenta Contable","Ledger Account","","Centro Custo","Centro Costo","Cost Center","Item Contábil","Item Contable","Accounting Item","Classe Valor","Clase Valor","Class Value","","","",aHlpPor,aHlpEng,aHlpSpa)
				
aHlpPor := {"É onde é informado o código de ","identificação da simulação de ","depreciação que deseja que os ","movimentos sejam impressos no ","relatório."}
aHlpSpa := {"Lugar en que se informa el ","codigo de identificacion de la"," simulacion de depreciacion que ","aparecera en los movimientos ","impresos en el informe."} 
aHlpEng := {"Identification code of ","depreciation simulation ","with transactions to be ","printed in the report."}
PutSx1(cPerg,	"08","Código ?","Codigo ?","Code ?","mv_ch8","C",TamSX3("NS_CODIGO")[1],0,1,;  
				"G","ExistCpo('SNQ')","SNQ","","","mv_par08","","","","","","","","","","","","","","","","",aHlpPor,aHlpEng,aHlpSpa)
				
aHlpPor := {"É onde é informado a revisão"," da simulação de depreciação informado"," no parâmetro acima, que deseja"," que os movimentos sejam impressos"," no relatório."}
aHlpSpa := {"Lugar en que se informa la ","revision de la simulacion de"," depreciacion insertada en el"," parametro arriba, cuyos movimientos"," se imprimiran en el informe."} 
aHlpEng := {"Review of depreciation ","simulation entered in parameter"," above, with transactions to be ","printed in the report."}
PutSx1(cPerg,	"09","Revisão ?","Revision ?","Review ?","mv_ch9","C",TamSX3("NS_REVISAO")[1],0,1,;  
				"G","","","","","mv_par09","","","","","","","","","","","","","","","","",aHlpPor,aHlpEng,aHlpSpa)


If SX1->(DbSeek(PADR(cPerg,10)+"10")) .And. Alltrim(SX1->X1_DEF01 ) == "Todos Simulados"
	RecLock("SX1",.F.)
    dbDelete()
	MsUnLock()
EndIf

aHlpPor := {"Define qual tipo"," de movimentos da ","simulação de"," depreciação ","serão impressos no"," relatório:"," Todos -> Todos os movimentos"," existentes na simulação;","Simulados Reais -> Movimentos"," de simulação"," de valores de bens reais;","Simulados Modif ->"," Movimentos"," simulados com"," modificadores;","Saldos Anteriores -> ","Valores acumulados"," anterior"," a simulação, como ","depreciações acumuladas."}
aHlpSpa := {"Define el tipo de"," movimientos de ","la simulacion ","de depreciacion"," que se imprimiran"," en el informe:","Todos simulados -> Todos los"," movimientos que existen en la"," simulacion;","Simulados reales -> ","Movimientos"," de simulacion de"," valores de bienes"," reales;","Simulados modif -> Movimientos"," simulados con"," modificadores;","Saldos anteriores -> Valores ","acumulados anteriores a la simulacion,"," como depreciaciones"," acumuladas."} 
aHlpEng := {"Defines which ","transaction types of"," depreciation"," simulation will be ","printed in"," the report:","All Simulated -> All ","transactions"," existing in simulation;","Real Simulated"," -> Transactions of"," simulation of real"," assets values;","Modif Simulated -> ","Transactions"," simulated with modifiers;","Previous Balances ->"," Values"," accrued before the simulation,"," as accrued depreciations."}
PutSx1(cPerg ,	"10"   , "Movimentos ?","Movimientos ?","Transactions ?","mv_cha","N"    ,01       ,0         ,1        ,"C"  ,""     ,""  ,""        ,""    ,"mv_par10","Todos","Todos","All"        ,""     ,"Todos Simulados","Todos simulados","All Simulated","Simulados Reais","Simulados reales","Real Simulated","Simulados Modif","Simulados modif ","Modif Simulated","Saldos Anteriores","Saldos anteriores","Previous Balances",aHlpPor,aHlpEng,aHlpSpa)
			
aHlpPor := {"Permite a seleção dos movimentos de"," simulação de depreciação ","de múltiplas filiais ou apenas"," da filial corrente."}
aHlpEng := {"Enables selection of transactions"," of depreciation simulation of"," multiple branches or the ","current branch only."}
aHlpSpa := {"Permite seleccionar los movimientos"," de simulacion de depreciacion ","de multiples sucursales o"," solo de la sucursal corriente."}
PutSx1(cPerg,	"11","Seleciona Filial ?","Selecciona sucursal ?","Select Branch ?","mv_chb","N",01,0,1,;  
				"C","","","","","mv_par11","Sim","Si","Yes","","Não","No","No","","","","","","","","","",aHlpPor,aHlpEng,aHlpSpa)

If lTpDepr				
	aHlpPor := {"Define se será filtrado pelo método de ","depreciação dos movimentos da simulação,"," se selecionado 'Não', serão demonstrados todos os ","movimentos."}
	aHlpEng := {"Defines if it will be filtered by"," depreciation method of simulation"," transactions, if 'No' is selected,"," all transactions are displayed."}
	aHlpSpa := {"Define si se filtrara por el metodo"," de depreciacion de los movimientos ","de la simulacion. Cuando se ","selecciona 'No', se demostraran ","todos los movimientos."}
	PutSx1(cPerg,	"12","Seleciona Tipo Depreciação ?","Selecciona tipo depreciacion ?","Select Depreciation Type ?","mv_chc","N",01,0,1,;  
					"C","","","","","mv_par12","Sim","Si","Yes","","Não","No","No","","","","","","","","","",aHlpPor,aHlpEng,aHlpSpa)
EndIf
	
RestArea(aArea)
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1BºAutor  ³Alvaro Camillo Neto º Data ³  13/02/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria Perguntas aos filtros do relatório                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Anhembi                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1B(cPerg)
Local aHlpPor := {}
Local aHlpEng := {}
Local aHlpSpa := {}
Local aArea	:= GetArea()

aHlpPor := {"Define qual conta contábil será ","considerada na quebra do relatório."}
aHlpEng := {"Defines the ledger account to be"," used in report break."}
aHlpSpa := {"Define la cuenta contable que"," se considerara en la ","division del informe."}
PutSx1(cPerg,	"01","Conta Contábil ?","Cuenta Contable ?","Ledger Account ?","mv_ch1","C",99,0,1,;  
				"R","","CT1","","","mv_par01","","","","NS_CONTA","","","","","","","","","","","","",aHlpPor,aHlpEng,aHlpSpa)

aHlpPor := {"Define qual centro de custo será ","considerado na quebra do relatório."}
aHlpEng := {"Defines the cost center to be ","considered in report break."}
aHlpSpa := {"Define el centro de costo que"," se considerara en la divison del informe."}
PutSx1(cPerg,	"02","Centro Custo ?","Centro Costo ?","Cost Center ?","mv_ch2","C",99,0,1,;   
				"R","","CTT","","","mv_par02","","","","NS_CCUSTO","","","","","","","","","","","","",aHlpPor,aHlpEng,aHlpSpa)
				
aHlpPor := {"Define qual item contábil será ","considerado na quebra do relatório."}
aHlpEng := {"Defines the accouting item to ","be considered in report break."}
aHlpSpa := {"Define el item contable ","que se considerara en la ","division del informe."}
PutSx1(cPerg,	"03","Item Contábil?","Item contable ?","Accounting Item ?","mv_ch3","C",99,0,1,;  
				"R","","CTD","","","mv_par03","","","","NS_SUBCTA","","","","","","","","","","","","",aHlpPor,aHlpEng,aHlpSpa)
				
aHlpPor := {"Define qual classe de valor será"," considerado na quebra do relatório."}
aHlpEng := {"Defines the value class to be ","considered in report break."}
aHlpSpa := {"Define la clase de valor que"," se considerara en la ","division del informe."}
PutSx1(cPerg,	"04","Classe Valor ?","Classe valor ?","Value Class ?","mv_ch4","C",99,0,1,;  
				"R","","CTH","","","mv_par04","","","","NS_CLVL","","","","","","","","","","","","",aHlpPor,aHlpEng,aHlpSpa)

If FindFunction("ATFUpdField")
	ATFUpdField("SX1", 1, "AF350B01", "X1_CNT01", "NS_CONTA")
	ATFUpdField("SX1", 1, "AF350B02", "X1_CNT01", "NS_CCUSTO")
	ATFUpdField("SX1", 1, "AF350B03", "X1_CNT01", "NS_SUBCTA")
	ATFUpdField("SX1", 1, "AF350B04", "X1_CNT01", "NS_CLVL")
EndIf
	
RestArea(aArea)				
Return
