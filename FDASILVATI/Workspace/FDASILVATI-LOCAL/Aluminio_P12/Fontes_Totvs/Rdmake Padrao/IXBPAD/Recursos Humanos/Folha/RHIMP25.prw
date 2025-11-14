#INCLUDE 'PROTHEUS.CH'
#INCLUDE "TBICONN.CH"
#INCLUDE "TOPCONN.CH"

/*******#**************************************************************************
***********************************************************************************
***********************************************************************************
***Funcão.....: RHIMP25.PRW  Autor: PHILIPE.POMPEU  Data:20/01/2016 			   ***
***********************************************************************************
***Descrição..:	Importa o arquivo de Beneficiários								   ***
***********************************************************************************
***Uso........:        																   ***
***********************************************************************************
***Parâmetros.:		${param}, ${param_type}, ${param_descr}					   ***
***********************************************************************************
***Retorno....: ${return} - ${return_description}                           	   ***
***********************************************************************************
***					Alterações feitas desde a construção inicial               	   ***
***********************************************************************************
***Chamado....:                                                                 ***
**********************************************************************************/
/*/{Protheus.doc} RHIMP25
	Função responsável pela importação do arquivo de Beneficiários;
@author PHILIPE.POMPEU
@since 20/01/2016
@version P11
@param cArquivo, caractere, arquivo para ser importado(caminho completo, ex: "C:\logix\arquivo.unl")
@return nil, Nulo
/*/
User Function RHIMP25(cArquivo)	
	Local cBuffer := ""
	Local aLinha := {}	
	Local cEmpresa :=""
	Local cFil := ""
	Local lProcede := .F.
	Local lInvalido:= .F.
	Local aErros := {}
	Local nNumLinha := 0
	Local cNumLinha := ""
	Local lNew := .T.	
	Local cNext:= ""
	Private aIgnore := {}

	FT_FUSE(cArquivo)
	ProcRegua(FT_FLASTREC())
	FT_FGOTOP()	
	
	RpcClearEnv()
	RpcSetType(3)
	OpenSm0Excl()
	SM0->(dbGoTop())
	PREPARE ENVIRONMENT EMPRESA (SM0->M0_CODIGO) FILIAL (SM0->M0_CODFIL) MODULO "GPE"
	
	SRA->(DbSetOrder(1))
	SRV->(DbSetOrder(1))
	SRQ->(DbSetOrder(2))
	
	WHILE !FT_FEOF()
		nNumLinha++
		cNumLinha := cValToChar(nNumLinha)
					
		lInvalido:= .F.
		cBuffer 	:= FT_FREADLN()
		aLinha 	:= Separa(cBuffer,'|')/*Tamanho 13*/	
		cEmpresa 	:= aLinha[1]
		cFil 		:= aLinha[2]
		
		if((cEmpresa == cEmpAnt .And. cFil == cFilAnt) .Or. (cEmpresa == cEmpAnt .And. cFil = ''))
			lProcede := .T.	
		Else
			lProcede := SetEnv(cEmpresa,cFil)			
		endIf
		
		if(lProcede)
			
			if(Empty(aLinha[3]) .Or. (!SRA->(DbSeek(xFilial('SRA')+aLinha[3]))))			
				if(Empty(aLinha[3]))
					aAdd(aErros,"[Linha "+cNumLinha+"]:"+'Campo [Matrícula] é obrigatório.')
				else
					aAdd(aErros,"[Linha "+cNumLinha+"]:"+'Campo [Matrícula] inválido.')
				endIf					
				lInvalido := .T.			
			endIf
			
			if(Empty(aLinha[4]))			
				aAdd(aErros,"[Linha "+cNumLinha+"]:"+'Campo [Nome] é obrigatório.')	
				lInvalido := .T.			
			endIf
			
			if(!Empty(aLinha[7]))				
				if(!SRV->(dbSeek(xFilial("SRV")+ aLinha[7])))
					aAdd(aErros,"[Linha "+cNumLinha+"]:"+'Campo [Verba] inválido.')	
					lInvalido := .T.	
				endIf		
			endIf
			
			if(Empty(aLinha[12]))			
				aAdd(aErros,"[Linha "+cNumLinha+"]:"+'Campo [Data Inicio] é obrigatório.')	
				lInvalido := .T.			
			endIf
			
			if(lInvalido)
				IncProc("Beneficiário com erro.")
			Else				
				if(Empty(aLinha[5]))				
					lNew := .T.
				else				
					cChave := xFilial("SRQ")
					cChave += SRA->RA_MAT
					cChave += aLinha[5]					
					lNew := !SRQ->(DbSeek(cChave))
				endIf
				
				cNext := GetNextSeq(SRA->RA_MAT)
				
				RecLock("SRQ",lNew)
				
				SRQ->RQ_FILIAL	:= xFilial("SRQ")
				SRQ->RQ_MAT		:= SRA->RA_MAT
				SRQ->RQ_NOME		:= aLinha[4]
				SRQ->RQ_CIC		:= aLinha[5]
				//aLinha[6] -> Data de Nascimento
				SRQ->RQ_VERBFOL	:= aLinha[7]				
				SRQ->RQ_BCDEPBE	:= aLinha[8]				
				SRQ->RQ_CTDEPBE	:= aLinha[9]
				SRQ->RQ_PERCENT	:= Val(aLinha[10])
				SRQ->RQ_PERFGTS	:= Val(aLinha[11])
				SRQ->RQ_DTINI		:= CtoD(aLinha[12])					
				
				if(lNew)					
					SRQ->RQ_ORDEM 	:= cNext
					SRQ->RQ_SEQUENC	:= cNext							
				endIf
				
				SRQ->(MsUnlock())
				
				IncProc("Beneficiário["+aLinha[3]+"/"+aLinha[7]+"] importado.")
			endIf
					
		Else
			IncProc("Beneficiário ignorado.")			
		endIf
		
		FT_FSKIP()			
	EndDo
	FT_FUSE()/*Libera o Arquivo.*/
	
	aEval(aIgnore,{|x|aAdd(aErros,"Empresa["+x[1]+"]/Filial["+x[2]+"] inválidas, registros ignorados.")})
	
	U_RIM01ERA(aErros)	
Return

/*/{Protheus.doc} SetEnv
Configura o ambiente de acordo com os argumentos
@author PHILIPE.POMPEU
@since 20/01/2016
@version P11
@param cCompany, caracter, Código da empresa
@param cBranch, caracter, Código da filial
@return lResult, .T. se ambiente configurado corretamente
/*/
Static Function SetEnv(cCompany,cBranch)
	Local lResult := .T.
	Local cFilOri := ""	
	
	cFilOri := PadR(cBranch,FWSizeFilial())
	
	if(aScan(aIgnore,{|x|x[1] == cCompany .And. x[2] == cFilOri}) > 0)
		lResult := .F.
	Else
		SM0->(DbSetOrder(1))
		lResult := SM0->(DbSeek(cCompany + cFilOri))
		if(lResult)
			PREPARE ENVIRONMENT EMPRESA (SM0->M0_CODIGO) FILIAL (SM0->M0_CODFIL) MODULO "GPE"
		Else		
			aAdd(aIgnore,{cCompany,cFilOri})	
		endIf		
	endIf	
Return lResult

/*/{Protheus.doc} GetNextSeq
 Pega o próximo sequencial
@author philipe.pompeu
@since 20/01/2016
@version P11
@param cMatricula, caractere, matrícula do funcionario
@return cResult, resultado
/*/
Static Function GetNextSeq(cMatricula)
	Local aArea	:= GetArea()
	Local cMyAlias := GetNextAlias()
	Local cQuery	:= ''
	Local cResult := "01"
	
	cQuery := "SELECT COUNT(RQ_ORDEM)+1 AS NEXTID FROM "
	cQuery += RetSqlName( "SRQ" )
	cQuery += " WHERE RQ_FILIAL='"+ xFilial("SRQ")+"' AND RQ_MAT ='"+cMatricula+"'"
	cQuery += " AND D_E_L_E_T_ = ' '"
	
	cQuery	:= ChangeQuery(cQuery)				
	DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cMyAlias, .F., .T.)
	
	if((cMyAlias)->(! Eof()))					
		cResult := PadL(cValToChar((cMyAlias)->NEXTID),2,'0')				
	EndIf
		
	(cMyAlias)->(dbCloseArea())
	RestArea(aArea)
Return (cResult)