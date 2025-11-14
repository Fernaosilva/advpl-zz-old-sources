#Include 'PROTHEUS.CH'
#Include 'FWMBROWSE.CH'
#Include 'FWMVCDEF.CH'
#Include 'MATA967.CH' 

#Define C_CABEC 'CCF_NUMERO|CCF_TIPO|CCF_DTINI|CCF_DTFIN' 

 
/*/{Protheus.doc} MATA967
Cadastro dos processos referenciados a serem utilizados nos documentos fiscais.
@author Paulo Krüger
@since 07/02/2018
@obs 
/*/ 

Function MATA967() 
 
	Local oBrowse
	
	Processa({|| AJUSTMODL2()}, STR0008, STR0009,.F.) //'Aguarde!'
	
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias('CCF')
	oBrowse:SetDescription(STR0001)	//Cadastro de processos referenciados
	oBrowse:Activate()
	
Return

/*/{Protheus.doc} MenuDef
Definicao do MenuDef para o MVC
@author Paulo Krüger
@since 07/02/2018
/*/

Static Function MenuDef()

	Local aRotina := {} 
	
	ADD OPTION aRotina TITLE STR0002 ACTION 'VIEWDEF.MATA967' OPERATION 2 ACCESS 0	// "Visualizar"
	ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.MATA967' OPERATION 3 ACCESS 0	// "Incluir"
	ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.MATA967' OPERATION 4 ACCESS 0	// "Alterar"
	ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.MATA967' OPERATION 5 ACCESS 0	// "Excluir"
		
Return aRotina

/*/{Protheus.doc} ModelDef
Definicao do ModelDef para o MVC
@author Paulo Krüger
@since 07/02/2018
/*/ 

Static Function ModelDef()

	Local oModel := nil
	Local oStructCab := FWFormStruct(1,'CCF',{|cCampo| COMP11STRU('CAB',cCampo)})
	Local oStructIte := FWFormStruct(1,'CCF',{|cCampo| COMP11STRU('ITE',cCampo)})
	Local bLinePre	:= {|oGridModel, nLine, cAction, cIDField, xValue, xCurrentValue| bLinePre(oGridModel, nLine, cAction, cIDField, xValue, xCurrentValue)}
	Local aRelaCCF := {}
	
	oModel := MPFormModel():New('MATA967',,{|oModel|ValidForm(oModel)})
	
	oModel:AddFields('MATA967MOD',,oStructCab)
    
	oModel:AddGrid('MATA967ITE','MATA967MOD',oStructIte,bLinePre)
 	
	oModel:GetModel('MATA967ITE'):SetUseOldGrid()

	Aadd(aRelaCCF,{'CCF_FILIAL',"FWxFilial('CCF')"})
	Aadd(aRelaCCF,{'CCF_NUMERO','CCF_NUMERO'})
	Aadd(aRelaCCF,{'CCF_TIPO'  ,'CCF_TIPO'})
	Aadd(aRelaCCF,{'CCF_DTINI' ,'CCF_DTINI'})
	Aadd(aRelaCCF,{'CCF_DTFIN' ,'CCF_DTFIN'})

	oModel:SetRelation("MATA967ITE",aRelaCCF,CCF->(IndexKey(01)))

	If CCF->(FieldPos('CCF_IDITEM')) > 0
		oModel:SetPrimaryKey({'CCF_FILIAL'},{'CCF_NUMERO'},{'CCF_TIPO'},{'CCF_INDAUT'},{'CCF_IDITEM'})
	Else
		oModel:SetPrimaryKey({'CCF_FILIAL'},{'CCF_NUMERO'},{'CCF_TIPO'},{'CCF_INDAUT'})
	EndIf		
	oModel:SetDescription(STR0001) //'Cadastro de processos referenciados'
	oModel:GetModel('MATA967MOD'):SetDescription(STR0001) //'Cadastro de processos referenciados'
	oModel:GetModel('MATA967ITE'):SetDescription(STR0006) //'Insumos e seus respectivos valores'
	oModel:GetModel('MATA967ITE'):SetMaxLine(9999) // Maximo de linhas
	If CCF->(FieldPos('CCF_IDITEM')) > 0
		oModel:GetModel('MATA967ITE'):SetUniqueLine({'CCF_IDITEM'})
	EndIf	
Return oModel   

/*/{Protheus.doc} ViewDef
Definicao da Visualizacao para o MVC
@author Paulo Krüger
@since 07/02/2018
@return
/*/ 

Static Function ViewDef() 
	
	Local oView		:= FWFormView():New()
	Local oModel	:= FWLoadModel('MATA967')
	Local oStructCab:= FWFormStruct(2,'CCF',{|cCampo| COMP11STRU('CAB',cCampo)})
	Local oStructIte:= FWFormStruct(2,'CCF',{|cCampo| COMP11STRU('ITE',cCampo)})
    
	oView:SetModel(oModel)
	oView:AddField('VIEW_CAB',oStructCab,'MATA967MOD')
	oView:AddGrid( 'VIEW_ITE',oStructIte,'MATA967ITE')

	oView:CreateHorizontalBox('SUPERIOR',20)
	oView:CreateHorizontalBox('INFERIOR',80)

	oView:SetOwnerView('VIEW_CAB',"SUPERIOR")
	oView:SetOwnerView('VIEW_ITE',"INFERIOR")
	
	//Inclui campo incremental
	If CCF->(FieldPos('CCF_IDITEM')) > 0
		oView:AddIncrementalField('VIEW_ITE','CCF_IDITEM')
	EndIf	
	//Ajusta ordem dos campos
	
	oStructCab:SetProperty('CCF_NUMERO'	, MVC_VIEW_ORDEM	,    '01')
	oStructCab:SetProperty('CCF_TIPO'	, MVC_VIEW_ORDEM	,    '02')
	oStructCab:SetProperty('CCF_DTINI'	, MVC_VIEW_ORDEM	,    '03')
	oStructCab:SetProperty('CCF_DTFIN'	, MVC_VIEW_ORDEM	,    '04')
		
	oStructIte:SetProperty('CCF_IDITEM'	, MVC_VIEW_ORDEM	,    '01')
	oStructIte:SetProperty('CCF_TPCOMP'	, MVC_VIEW_ORDEM	,    '02')
	oStructIte:SetProperty('CCF_IDSEJU'	, MVC_VIEW_ORDEM	,    '03')
	oStructIte:SetProperty('CCF_IDVARA'	, MVC_VIEW_ORDEM	,    '04')
	oStructIte:SetProperty('CCF_NATJU'	, MVC_VIEW_ORDEM	,    '05')
	oStructIte:SetProperty('CCF_DESCJU'	, MVC_VIEW_ORDEM	,    '06')
	oStructIte:SetProperty('CCF_DTSENT'	, MVC_VIEW_ORDEM	,    '07')
	oStructIte:SetProperty('CCF_NATAC'	, MVC_VIEW_ORDEM	,    '08')
	oStructIte:SetProperty('CCF_DTADM'	, MVC_VIEW_ORDEM	,    '09')
	oStructIte:SetProperty('CCF_TIPCRE'	, MVC_VIEW_ORDEM	,    '10')
	oStructIte:SetProperty('CCF_TIPCOM'	, MVC_VIEW_ORDEM	,    '11')
	oStructIte:SetProperty('CCF_NRDCOM'	, MVC_VIEW_ORDEM	,    '12')
	oStructIte:SetProperty('CCF_UF'		, MVC_VIEW_ORDEM	,    '13')
	oStructIte:SetProperty('CCF_CODMUN'	, MVC_VIEW_ORDEM	,    '14')
	oStructIte:SetProperty('CCF_MOTSUS'	, MVC_VIEW_ORDEM	,    '15')
	oStructIte:SetProperty('CCF_CNPJ'	, MVC_VIEW_ORDEM	,    '16')
	oStructIte:SetProperty('CCF_IDDEP'	, MVC_VIEW_ORDEM	,    '17')
	oStructIte:SetProperty('CCF_PERAPU'	, MVC_VIEW_ORDEM	,    '18')
	oStructIte:SetProperty('CCF_CODREC'	, MVC_VIEW_ORDEM	,    '19')
	oStructIte:SetProperty('CCF_RESACA'	, MVC_VIEW_ORDEM	,    '20')
	oStructIte:SetProperty('CCF_INDAUT'	, MVC_VIEW_ORDEM	,    '21')
	If CCF->(FieldPos('CCF_TRIB')) > 0
		oStructIte:SetProperty('CCF_TRIB'	, MVC_VIEW_ORDEM	,    '25')
	EndIf
	If CCF->(FieldPos('CCF_INDSUS')) > 0
		oStructIte:SetProperty('CCF_INDSUS'	, MVC_VIEW_ORDEM	,    '26')
	EndIf
	If CCF->(FieldPos('CCF_SUSEXI')) > 0
		oStructIte:SetProperty('CCF_SUSEXI'	, MVC_VIEW_ORDEM	,    '27')
	EndIf
	oStructIte:SetProperty('CCF_MONINT'	, MVC_VIEW_ORDEM	,    '28')
Return oView

/*/{Protheus.doc} COMP11STRU
Função de controle dos campos de cabeçalho e itens
@author Paulo Krüger
@since 07/02/2018
@param cTipo, caracter, contem o tipo se é cabeçalho ou item
@param cCampo, caracter, contem o campo da tabela
@return logico, se o campo referencia deve ser usado ou não.
/*/

Static Function COMP11STRU(cTipo,cCampo)

	Local lRet		:= .T.
	
	Default cTipo	:= ''
	Default cCampo	:= ''
	
	If cTipo == 'CAB'		// Se for a construcao do cabecalho
		// Se o campo não estiver informado nos campos do cabeçalho retorna falso
		lRet := IIf(!(AllTrim(cCampo) $ C_CABEC),.F.,.T.)
	ElseIf cTipo == 'ITE'	// Se for a construcao do item
		// Se o campos estiver informado nos campos do cabeçalho retorna falso
		lRet := IIf((AllTrim(cCampo) $ C_CABEC),.F.,.T.)
	EndIf

Return lRet

/*/{Protheus.doc} ValidForm
Validação das informações digitadas no form
@author Paulo Krüger
@since 07/02/2018
@param oModel, objeto, contem o model
@return logico, se foi validado ou não.  
/*/

Static Function ValidForm(oModel)
	
	Local aAreaCCF	:=	CCF->(GetArea())
	Local lRet 		:=	.T.
	Local nOperation:=	oModel:GetOperation()
	Local cNumero	:=	oModel:GetValue('MATA967MOD','CCF_NUMERO') 	
	Local cTipo		:=	oModel:GetValue('MATA967MOD','CCF_TIPO'  )

	// Inclusão de informações.
	If nOperation == 3
		DbSelectArea('CCF')
		CCF->(DbSetOrder(01))
		If CCF->(DbSeek(FWxFilial('CCF') + cNumero + cTipo))
			lRet := .F.
			Help('',1,'','HELP',STR0007,1,0)
		EndIf
	EndIf
	
	RestArea(aAreaCCF)
	
Return lRet

/*/{Protheus.doc} bLinePre
Atribuição de valores do grid
@author	Paulo Krüger
@since 02/08/2018
@return logico, contém o tipo se é cabeçalho ou item
/*/

Static Function bLinePre(oModel,oGridModel, nLine, cAction, cIDField, xValue, xCurrentValue)
	Local lRet	:=	.T.
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A967TIPCRD
Cria opcoes e o valid para o campo CCF_TIPCRE (X3_CBOX)
Parametro: nOpc -> 0 retorna validacao para funcao pertence
				   1 retorna as opcoes de escolha para o usuario
@author Mauro A. Goncalves
@since 16/04/2014
/*/
//-------------------------------------------------------------------
Function A967TIPCRD(nOpc)
Local nI	:= 1
Local cRet	:= ""
Local aOpc	:= {}

AADD(aOpc,"01=Ressarcimento do IPI")
AADD(aOpc,"02=IRPJ Saldo Negativo Per. Anteriores - Próprio")
AADD(aOpc,"03=IRPJ Saldo Negativo Per. Anteriores - Sucedida")
AADD(aOpc,"04=CSLL Saldo Negativo Per. Anteriores - Próprio")
AADD(aOpc,"05=CSLL Saldo Negativo Per. Anteriores - Sucedida")
AADD(aOpc,"06=IRRF Cooperativas de Trabalho")
AADD(aOpc,"07=IRRF Juros sobre o Capital Próprio")
AADD(aOpc,"11=Outros")
AADD(aOpc,"12=PIS/PASEP Não-Cumulativo - Exportação")
AADD(aOpc,"13=Cofins Não-Cumulativa - Exportação")
AADD(aOpc,"14=PIS/PASEP Não-Cumulativo - Mercado Interno")
AADD(aOpc,"15=Cofins Não-Cumulativa - Mercado Interno")
AADD(aOpc,"16=PIS/PASEP Embalagens (§4º do art. 51 da Lei nº 10.833/03)")
AADD(aOpc,"17=Cofins Embalagens (§4º do art. 51 da Lei nº 10.833/03)")
AADD(aOpc,"20=Reintegra")

For nI:=1 To Len(aOpc)
	If nOpc==0
		cRet += IIf(empty(cRet),' ',';') + StrZero(nI,2)
	Else
		cRet += IIf(empty(cRet),'',';') + aOpc[nI]
	Endif
Next

If nOpc==0
	cRet := &("Pertence('"+cRet+"')")
Endif

Return (cRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} A967MOTSUS
Cria opcoes e o valid para o campo CCF_MOTSUS (X3_CBOX)
Parametro: nOpc -> 0 retorna validacao para funcao pertence
				     1 retorna as opcoes de escolha para o usuario
@author Mauro A. Goncalves
@since 26/02/2016
/*/
//-------------------------------------------------------------------
Function A967MOTSUS(nOpc)
Local nI   := 1
Local cRet := ""
Local aOpc := {}

AADD(aOpc,"01=Liminar em Mandado de Segurança")
AADD(aOpc,"02=Depósito Judicial do Montante Integral")
AADD(aOpc,"03=Antecipação de Tutela") 
AADD(aOpc,"04=Liminar em Medida Cautelar")
AADD(aOpc,"05=CSLL Saldo Negativo Per. Anteriores - Sucedida") 
AADD(aOpc,"07=Medida Judicial em que o declarante não é o autor")
AADD(aOpc,"08=Sentença em Mandado de Segurança favorável ao contribuinte")
AADD(aOpc,"09=Sentença em Ação Ordin. favorável ao contr. e conf. pelo TRF")
AADD(aOpc,"10=Acórdão do TRF favorável ao contribuinte")
AADD(aOpc,"11=Acórdão do STJ em Recurso Especial favorável ao contribuinte")
AADD(aOpc,"12=Acórdão do STF em Recurso Extraor. favorável ao contribuinte")

For nI:=1 To Len(aOpc)
	If nOpc==0
		cRet += IIf(empty(cRet),' ',';') + Left(aOpc[nI],2)
	Else
		cRet += IIf(empty(cRet),'',';') + aOpc[nI]
	Endif
Next

If nOpc==0
	cRet := &("Pertence('"+cRet+"')")
Endif

Return (cRet) 

//-------------------------------------------------------------------
/*/{Protheus.doc} A967SUSEXI
Cria opcoes e o valid para o campo CCF_SUSEXI (X3_CBOX)
Parametro: nOpc -> 0 retorna validacao para funcao pertence
				     1 retorna as opcoes de escolha para o usuario
@author Paulo Krüger
@since 09/02/2018
/*/
//-------------------------------------------------------------------

Function A967SUSEXI(nOpc)
Local nI   := 1
Local cRet := ""
Local aOpc := {}

AADD(aOpc,"01=Liminar em Mandado de Segurança")
AADD(aOpc,"02=Depósito Judicial do Montante Integral")
AADD(aOpc,"03=Deposito administrativo do montante integral")
AADD(aOpc,"04=Antecipação de tutela")
AADD(aOpc,"05=Liminar em Medida Cautelar")
AADD(aOpc,"08=Sentença em Mandado de Segurança favorável ao contribuinte")
AADD(aOpc,"09=Sentença em Ação Ordin. favorável ao contr. e conf. pelo TRF")
AADD(aOpc,"10=Acórdão do TRF favorável ao contribuinte")
AADD(aOpc,"11=Acórdão do STJ em Recurso Especial favorável ao contribuinte")
AADD(aOpc,"12=Acórdão do STF em Recurso Extraor. favorável ao contribuinte")
AADD(aOpc,"13=Sentença 1ª instância não transitada em julgado com efeito suspensivo")
AADD(aOpc,"90=Decisão Definitiva a favor do contribuinte")
AADD(aOpc,"92=Sem suspensão da exigibilidade")

For nI:=1 To Len(aOpc)
	If nOpc==0
		cRet += IIf(empty(cRet),' ',';') + Left(aOpc[nI],2)
	Else
		cRet += IIf(empty(cRet),'',';') + aOpc[nI]
	Endif
Next

If nOpc==0
	cRet := &("Pertence('"+cRet+"')")
Endif

Return (cRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} A967TRIB
Cria opcoes e o valid para o campo CCF_TRIB (X3_CBOX)
Parametro: nOpc -> 0 retorna validacao para funcao pertence
				     1 retorna as opcoes de escolha para o usuario
@author Paulo Krüger
@since 09/02/2018
/*/
//-------------------------------------------------------------------

Function A967TRIB(nOpc)
Local nI   := 1
Local cRet := ""
Local aOpc := {}
 
AADD(aOpc,"1=Contribuição previdenciária (INSS)")
AADD(aOpc,"2=Contribuição previdenciária especial (INSS)")
AADD(aOpc,"3=FUNRURAL")
AADD(aOpc,"4=SENAR")
AADD(aOpc,"5=CPRB")
AADD(aOpc,"6=ICMS")
AADD(aOpc,"7=PIS")
AADD(aOpc,"8=COFINS")

For nI:=1 To Len(aOpc)
	If nOpc==0
		cRet += IIf(empty(cRet),' ',';') + Left(aOpc[nI],2)
	Else
		cRet += IIf(empty(cRet),'',';') + aOpc[nI]
	Endif
Next

If nOpc==0
	cRet := &("Pertence('"+cRet+"')")
Endif

Return (cRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} AJUSTMODL2
Ajusta base para manipulação em Modelo2.
@author Paulo Krüger
@since 15/02/2018
/*/ 
//-------------------------------------------------------------------
 
Static Function AJUSTMODL2()
 
Local cAlias00	:= ''
Local cAlias01	:= ''
Local cItem		:= ''
Local nTamItem	:= 0
Local nQtdReg	:= 0

If CCF->(FieldPos('CCF_IDITEM')) <= 0
	Return
EndIf

nTamItem := TamSX3('CCF_IDITEM')[01]

//Calcula quantidade de registros a serem compatibilizados
cAlias00 := GetNextAlias()
BeginSql Alias cAlias00
SELECT	COUNT(*) NREG
FROM	%Table:CCF% CCF
WHERE			CCF.%notDel%
		AND		CCF_IDITEM	= %Exp:cItem%
EndSql
  
(cAlias00)->(DbGoTop())

nQtdReg := (cAlias00)->(NREG)

(cAlias00)->(DbCloseArea())

If nQtdReg > 0 

	ProcRegua(nQtdReg) 

	cAlias01 := GetNextAlias()
	BeginSql Alias cAlias01
	SELECT	CCF.R_E_C_N_O_	RECNO
	FROM	%Table:CCF% CCF
	WHERE			CCF.%notDel%
			AND		CCF_IDITEM	= %Exp:cItem%
	EndSql

	(cAlias01)->(DbGoTop())

	While (cAlias01)->(!Eof())

		IncProc(STR0010) //Compatibilizando base de dados.

		CCF->(dBGoTo((cAlias01)->RECNO))

		RecLock('CCF',.F.)

		CCF->CCF_IDITEM := StrZero(1,nTamItem)  

		CCF->(MsUnLock())

		(cAlias01)->(dBSkip()) 		

	EndDo
	(cAlias01)->(DbCloseArea())

EndIf
Return