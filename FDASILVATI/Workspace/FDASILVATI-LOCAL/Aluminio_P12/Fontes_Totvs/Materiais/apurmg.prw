#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ApurMG
Gera as informações necessárias a geração do meio magnético da Apuração de Estoque - MG

@author    Simone Oliveira
@version   11.90
@since     02/12/2016
/*/
//------------------------------------------------------------------------------------------
function ApurMG()                

	local aTRB			:= ApurMGTemp()  //Cria tabela temporária
	local dDtFechEst	:= ''
	local nModalidade	:= 0

	if pergunte("APURMG",.T.)   
	
		dDtFechEst		:= MV_PAR01						//Data Fechamento:
		nModalidade		:= MV_PAR02 					//1- Pagamento ST# 2- Pagamento FEM # 3- Aumento da Carga Tributária# 4- Restituição
	
		if ! empty(dDtFechEst) .and. nModalidade > 0 
	
			ApurMGProc(dDtFechEst,nModalidade)
			
		endif
	endif
	
return {aTRB,nModalidade}

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ApurMGProc
Processa a apuração do estoque 

@author    Simone Oliveira
@version   11.90
@since     02/12/2016
/*/
//------------------------------------------------------------------------------------------
static function ApurMGProc(dDtFechEst,nModalidade)

	
	local cQuant		:= ''
	local cBaseICM		:= ''
	local cValICM		:= ''
	local cMVA			:= ''
	local cPRedBC		:= ''
	local cAliq			:= ''
	local cFECP			:= ''
	local cCrgTrib		:= ''
	local cICMRET		:= ''
	local cMsgHelp		:= ''
	local cAlias		:= ''
	
	local lRetF0Q		:= .f.
	local lRetF0M		:= .f.
	local lCmposNec		:= F0Q->(fieldpos("F0Q_FECP")) 	> 0 .and. F0Q->(fieldpos("F0Q_CRGTRB")) > 0 .and. F0Q->(fieldpos("F0Q_PREDBS")) > 0 .and. F0Q->(fieldpos("F0Q_MVA")) > 0 .and. F0Q->(fieldpos("F0Q_MODAL")) > 0 .and. F0M->(fieldpos("F0M_TOTICM")) > 0 .and. F0M->(fieldpos("F0M_ALIQ")) 	> 0

	local nModal		:= 0
			
	default nModalidade	:= 0
	
    	
	//Primeiro verifico se a base de Dados contém as Tabelas F0Q e F0M, e se tem os novos campos criados para o devido tratamento
	
	dbSelectArea("F0Q")
	if  AliasIndic("F0Q") 
		lRetF0Q	:= .t.
	endif
	
	dbSelectArea("F0M")
	if  AliasIndic("F0M") 
		lRetF0M	:= .t.
	endif
	
	cMsgHelp := 'Os campos necessários para a correta execução da rotina de Apuração de Estoque não existem na base de Dados.Execute o compatibilizador UPDFIS para a criação destes campos.'
	
	if lRetF0Q .and. lRetF0M  
		
		//Verifico se contém os campos criados através do update 
		
		if !lCmposNec
			help("",1,"Help","Help",cMsgHelp,1,0)  										  
			return
		endif
		
	else
		help("",1,"Help","Help",'Tabela F0Q ou F0M não existe(m) na base de Dados.',1,0) 
		return
	endif
	           
	//Tratamento Modalidade para realizar o filtro na Query conforme informado no Pergunte pelo cliente
	if nModalidade == 1 .or. nModalidade == 2	//Pagamento ST ou FECP (entrada)
		nModal := 1								
	elseif nModalidade == 4						//Restituição ST (saída)
		nModal := 2
	elseif nModalidade == 3						//Aumento Carga Tributária
		nModal := 3
	endif
		
	// Processamento dos Produtos em estoque
	
	cAlias	:=	GetNextAlias()
			      
	BeginSql Alias cAlias
		   	
			COLUMN F0Q_DTFECH AS DATE
			COLUMN F0M_DTFECH AS DATE
								
			SELECT	F0Q.F0Q_DTFECH,
					F0Q.F0Q_CODIGO,
					F0Q.F0Q_FECP,
					F0Q.F0Q_CRGTRB,
					F0Q.F0Q_PREDBS,
					F0Q.F0Q_MVA,
					F0Q.F0Q_MODAL,
					F0Q.F0Q_FILIAL,
					F0M.F0M_DTFECH,
					F0M.F0M_CODIGO,
					F0M.F0M_BASICM,
					F0M.F0M_TOTICM,
					F0M.F0M_QUANT,
					F0M.F0M_REGRA,
					F0M.F0M_VALICM,
					F0M.F0M_ALIQ,
					F0M.F0M_FILIAL,
					SB1.B1_COD,
					SB1.B1_DESC,
					SB1.B1_UM,	
					SB1.B1_POSIPI,
					SB1.B1_CODBAR		
			FROM
					%TABLE:F0Q% F0Q
					INNER JOIN %TABLE:F0M% F0M
			ON(F0M.F0M_FILIAL=%XFILIAL:F0M%
					AND F0Q.F0Q_CODIGO = F0M.F0M_CODIGO
					AND F0M.%NOTDEL%)
			LEFT JOIN %TABLE:SB1% SB1
			ON(SB1.B1_FILIAL=%XFILIAL:SB1%
					AND F0Q.F0Q_CODIGO = SB1.B1_COD
					AND SB1.%NOTDEL%)
			WHERE
					F0Q.F0Q_FILIAL=%XFILIAL:F0Q%
					AND F0Q.F0Q_DTFECH = %EXP:DTOS(DDTFECHEST)%
					AND F0Q.F0Q_MODAL = %EXP:nModal%
					AND F0Q.%NOTDEL%
					ORDER BY F0Q.F0Q_CODIGO
	EndSql
			
	dbselectarea (cAlias)
	(cAlias)->(dbgotop())
				
	do while (cAlias)->(!EOF())
	
	
		//Formatação de Valores
		cQuant		:= transform((cAlias)->F0M_QUANT,	"@E 9999999.9999")
		cBaseICM	:= transform((cAlias)->F0M_BASICM,	"@E 999999999.99")
		cValICM		:= transform((cAlias)->F0M_VALICM,	"@E 999999999.99")
		cICMRET		:= transform((cAlias)->F0M_TOTICM,	"@E 99999.99")
		cAliq		:= transform((cAlias)->F0M_ALIQ,	"@E 99999.99")
		cMVA		:= transform((cAlias)->F0Q_MVA,		"@E 999999999.99")
		cPRedBC		:= transform((cAlias)->F0Q_PREDBS,	"@E 999999999.99")
		cFECP		:= transform((cAlias)->F0Q_FECP,	"@E 99999.99")
		cCrgTrib	:= transform((cAlias)->F0Q_CRGTRB,	"@E 99999.99")
					
	
		if nModalidade == 1 	.and. (cAlias)->F0Q_MODAL == '1'							//Registro Pagamento: ST  ##Modalidade -   entrada
		
			R00->(dbGoTop())
			R00->(dbSetOrder(1))      
			if !R00->(dbSeek(alltrim((cAlias)->F0Q_CODIGO)))		
				RecLock("R00",.T.)			
					R00->CDSPED		:= alltrim( (cAlias)->F0Q_CODIGO )						// Código SPED
					R00->NCM		:= alltrim( (cAlias)->B1_POSIPI )						// Código NCM		
					R00->CDEAN		:= alltrim( (cAlias)->B1_CODBAR )						// Código EAN-13 (Código de Barras)
					R00->PRODMERC	:= alltrim( (cAlias)->B1_DESC )							// Descrição Produto/Mercadoria NCM
					R00->UNIDADE	:= (cAlias)->B1_UM										// Tipo de Unidade de Medida
					R00->QTDPROD	:= cQuant												// Quantidade Produto / Mercadoria
					R00->VRUNIT		:= cValICM												// Valor Unitário
					R00->TPVALOR	:= iif( (cAlias)->F0M_REGRA == '1', '1','2' )			// Tipo Valor: 1 - PMPF (Preço Médio Praticado a Consumidor Final) ou 2- Outros
					R00->PCMVA		:= cMVA													// Percentual da Margem de Valor Agregrado (%)
					R00->REDUCAOBC	:= cPRedBC												// Percentual de Redução da base de cálculo
					R00->ALIQICMST	:= cAliq												// Alíquota Interna
				R00->(MSunlock()) 
			endif	
		
		elseif nModalidade == 2  .and. (cAlias)->F0Q_MODAL == '1'							//Registro Pagamento: FEM	##Modalidade -   entrada
		
			R01->(dbGoTop())
			R01->(dbSetOrder(1))      
			if !R01->(dbSeek(alltrim((cAlias)->F0Q_CODIGO)))		
				RecLock("R01",.T.)			
					R01->CDSPED		:= alltrim( (cAlias)->F0Q_CODIGO )						// Código SPED
					R01->NCM		:= alltrim( (cAlias)->B1_POSIPI )						// Código NCM		
					R01->CDEAN		:= alltrim( (cAlias)->B1_CODBAR )						// Código EAN-13 (Código de Barras)
					R01->PRODMERC	:= alltrim( (cAlias)->B1_DESC )							// Descrição Produto/Mercadoria NCM
					R01->UNIDADE	:= (cAlias)->B1_UM										// Tipo de Unidade de Medida
					R01->QTDPROD	:= cQuant												// Quantidade Produto / Mercadoria
					R01->VRBC		:= cBaseICM												// Vr. Base de Cálculo: Preenchido pelo contribuinte
					R01->ALQFEM		:= cFECP												// Alíquota FEM
				R01->(MSunlock())
			endif
		
		
		elseif nModalidade == 3	.and. (cAlias)->F0Q_MODAL == '3'						//Registro Pagamento: Aumento da Carga Tributária  ##Modalidade -   Aumento Carga
		
			R02->(dbGoTop())
			R02->(dbSetOrder(1))      
			if !R02->(dbSeek(alltrim((cAlias)->F0Q_CODIGO)))
				RecLock("R02",.T.)			
					R02->CDSPED		:= alltrim( (cAlias)->F0Q_CODIGO )						// Código SPED
					R02->NCM		:= alltrim( (cAlias)->B1_POSIPI )						// Código NCM		
					R02->CDEAN		:= alltrim( (cAlias)->B1_CODBAR )						// Código EAN-13 (Código de Barras)
					R02->PRODMERC	:= alltrim( (cAlias)->B1_DESC )							// Descrição Produto/Mercadoria NCM
					R02->UNIDADE	:= (cAlias)->B1_UM										// Tipo de Unidade de Medida
					R02->QTDPROD	:= cQuant												// Quantidade Produto / Mercadoria
					R02->VRBC		:= cBaseICM												// Vr. Base de Cálculo: Preenchido pelo contribuinte
					R02->CARGATRIB	:= cCrgTrib												// % Carga Tributária
				R02->(MSunlock())
			endif
		
		
		elseif nModalidade == 4 .and. (cAlias)->F0Q_MODAL == '2' 						//Registro Restituição  ##Modalidade -   saída
			
			R03->(dbGoTop())
			R03->(dbSetOrder(1))      
			if !R03->(dbSeek(alltrim((cAlias)->F0Q_CODIGO)))
				RecLock("R03",.T.)			
					R03->CDSPED		:= alltrim( (cAlias)->F0Q_CODIGO )						// Código SPED
					R03->NCM		:= alltrim( (cAlias)->B1_POSIPI )						// Código NCM		
					R03->CDEAN		:= alltrim( (cAlias)->B1_CODBAR )						// Código EAN-13 (Código de Barras)
					R03->PRODMERC	:= alltrim( (cAlias)->B1_DESC )							// Descrição Produto/Mercadoria NCM
					R03->UNIDADE	:= (cAlias)->B1_UM										// Tipo de Unidade de Medida
					R03->QTDPROD	:= cQuant												// Quantidade Produto / Mercadoria
					R03->VRICMSST	:= cICMRET												// ICMS a restituir: preenchido pelo contribuinte	
				R03->(MSunlock())
			endif	
			
		endif	
		(cAlias)->(dbSkip())			
	enddo
   (cAlias)->(DbCloseArea())
return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ApurMGTemp
Cria os arquivos temporarios 

@author    Simone Oliveira
@version   11.80
@since     02/12/2016
/*/
//------------------------------------------------------------------------------------------
static function ApurMGTemp()

	local aTrbs	  	:= {}
	Local aStruR00	:= {}	
	Local aStruR01	:= {}
	Local aStruR02	:= {}
	Local aStruR03	:= {}
		
	Local cArqR00	:= ''
	Local cArqR01	:= ''
	Local cArqR02	:= ''
	Local cArqR03	:= ''
	
	//Pagamento ST
	aadd(aStruR00,{"CDSPED"		,"C",TamSX3("F0Q_CODIGO")[1],0})			// Código SPED
	aadd(aStruR00,{"NCM"		,"C",008,0})								// Código NCM		
	aadd(aStruR00,{"CDEAN"		,"C",015,0})								// Código EAN-13 (Código de Barras)
	aadd(aStruR00,{"PRODMERC"	,"C",030,0})								// Descrição Produto/Mercadoria NCM
	aadd(aStruR00,{"UNIDADE"	,"C",002,0})								// Tipo de Unidade de Medida
	aadd(aStruR00,{"QTDPROD"	,"C",015,0})								// Quantidade Produto / Mercadoria
	aadd(aStruR00,{"VRUNIT"		,"C",015,0})								// Valor Unitário
	aadd(aStruR00,{"TPVALOR"	,"C",001,0})								// Tipo Valor : 1 - PMPF (Preço Médio Praticado a Consumidor Final) ou  2- Outros
	aadd(aStruR00,{"PCMVA"		,"C",012,0})								// Percentual da Margem de Valor Agregrado (%)
	aadd(aStruR00,{"REDUCAOBC"	,"C",012,0})								// Percentual de Redução da base de cálculo
	aadd(aStruR00,{"ALIQICMST"	,"C",008,0})								// Alíquota Interna 
	
	cArqR00	:=	CriaTrab(aStruR00)
	dbusearea(.T.,__LocalDriver,cArqR00,"R00")
	IndRegua("R00",cArqR00,"CDSPED")
	
	
	//Pagamento FEM
	aadd(aStruR01,{"CDSPED"		,"C",TamSX3("F0Q_CODIGO")[1],0})			// Código SPED
	aadd(aStruR01,{"NCM"		,"C",008,0})								// Código NCM		
	aadd(aStruR01,{"CDEAN"		,"C",015,0})								// Código EAN-13 (Código de Barras)
	aadd(aStruR01,{"PRODMERC"	,"C",030,0})								// Descrição Produto/Mercadoria NCM
	aadd(aStruR01,{"UNIDADE"	,"C",002,0})								// Tipo de Unidade de Medida
	aadd(aStruR01,{"QTDPROD"	,"C",015,0})								// Quantidade Produto / Mercadoria
	aadd(aStruR01,{"VRBC"		,"C",015,0})								// Vr. Base de Cálculo: Preenchido pelo contribuinte
	aadd(aStruR01,{"ALQFEM"		,"C",008,0})								// Alíquota FEM
	
	cArqR01	:=	CriaTrab(aStruR01)
	dbusearea(.T.,__LocalDriver,cArqR01,"R01")
	IndRegua("R01",cArqR01,"CDSPED")
	
	
	//Aumento da Carga Tributária
	aadd(aStruR02,{"CDSPED"		,"C",TamSX3("F0Q_CODIGO")[1],0})			// Código SPED
	aadd(aStruR02,{"NCM"		,"C",008,0})								// Código NCM		
	aadd(aStruR02,{"CDEAN"		,"C",015,0})								// Código EAN-13 (Código de Barras)
	aadd(aStruR02,{"PRODMERC"	,"C",030,0})								// Descrição Produto/Mercadoria NCM
	aadd(aStruR02,{"UNIDADE"	,"C",002,0})								// Tipo de Unidade de Medida
	aadd(aStruR02,{"QTDPROD"	,"C",015,0})								// Quantidade Produto / Mercadoria
	aadd(aStruR02,{"VRBC"		,"C",015,0})								// Vr. Base de Cálculo: Preenchido pelo contribuinte
	aadd(aStruR02,{"CARGATRIB"	,"C",008,0})								// % Carga Tributária
	
	cArqR02	:=	CriaTrab(aStruR02)
	dbusearea(.T.,__LocalDriver,cArqR02,"R02")
	IndRegua("R02",cArqR02,"CDSPED")
	
	
	//Restituição
	aadd(aStruR03,{"CDSPED"		,"C",TamSX3("F0Q_CODIGO")[1],0})			// Código SPED
	aadd(aStruR03,{"NCM"		,"C",008,0})								// Código NCM		
	aadd(aStruR03,{"CDEAN"		,"C",015,0})								// Código EAN-13 (Código de Barras)
	aadd(aStruR03,{"PRODMERC"	,"C",030,0})								// Descrição Produto/Mercadoria NCM
	aadd(aStruR03,{"UNIDADE"	,"C",002,0})								// Tipo de Unidade de Medida
	aadd(aStruR03,{"QTDPROD"	,"C",015,0})								// Quantidade Produto / Mercadoria
	aadd(aStruR03,{"VRICMSST"	,"C",015,0})								// ICMS a restituir: preenchido pelo contribuinte
		
	cArqR03	:=	CriaTrab(aStruR03)
	dbusearea(.T.,__LocalDriver,cArqR03,"R03")
	IndRegua("R03",cArqR03,"CDSPED")
	
	aTrbs := {{cArqr00,"R00"},{cArqr01,"R01"},{cArqr02,"R02"},{cArqr03,"R03"}}

return aTrbs
 

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ApurMGDel
Deleta os arquivos temporários processados

@author    Simone Oliveira
@version   11.80
@since     02/12/2016
/*/
//------------------------------------------------------------------------------------------
function ApurMGDel(aDelArqs)

	local aAreaDel	:= GetArea()
	local nI 		:= 0
	
	for nI:= 1 to len(aDelArqs)
		if file(aDelArqs[nI,1]+GetDBExtension())
			dbselectarea(aDelArqs[ni,2])
			dbclosearea()
			ferase(aDelArqs[nI,1]+GetDBExtension())
			ferase(aDelArqs[nI,1]+OrdBagExt())
		endif	
	next
	
	RestArea(aAreaDel)
	
return
