#INCLUDE 'PROTHEUS.CH'
#INCLUDE "TBICONN.CH"
#INCLUDE "TOPCONN.CH"

/**********************************************************************************
***********************************************************************************
***********************************************************************************
***Funcão.....: RHIMP27.PRW  Autor: PHILIPE.POMPEU  Data:20/01/2016 			   ***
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
/*/{Protheus.doc} RHIMP27
	Função responsável pela importação do arquivo de Beneficiários;
@author PHILIPE.POMPEU
@since 20/01/2016
@version P11
@param cArquivo, caractere, arquivo para ser importado(caminho completo, ex: "C:\logix\arquivo.unl")
@return nil, Nulo
/*/
User Function RHIMP27(cArquivo)	
	Local aLinha 		:= {}
	Local aErros 		:= {}
	Local aDePara		:= {}
	Local aFunc		:= {}		
	Local cBuffer 	:= ""
	Local cEmpresa 	:= ""
	Local cFil 		:= ""
	Local cChave		:= ""
	Local cNumLinha 	:= ""
	Local cCgcForn	:= ""	
	Local lProcede 	:= .F.
	Local lInvalido	:= .F.
	Local lNew 		:= .T.
	Local lAssMed 	:= .T.
	Local lDependente	:= .F.		
	Local nNumLinha 	:= 0
	Local nPosTab		:= 0
	Local cCompPla	:= ''	
	Private aIgnore := {}

	If(ValType(cArquivo) == "C")
		FT_FUSE(cArquivo)
		ProcRegua(FT_FLASTREC())
		FT_FGOTOP()
	ElseIf(ValType(cArquivo) == "A")		
		aDePara := CarDePara(cArquivo[2])		
		FT_FUSE(cArquivo[1])
		ProcRegua(FT_FLASTREC())
		FT_FGOTOP()
	EndIf	
	
	RpcClearEnv()
	RpcSetType(3)
	OpenSm0Excl()
	SM0->(dbGoTop())
	PREPARE ENVIRONMENT EMPRESA (SM0->M0_CODIGO) FILIAL (SM0->M0_CODFIL) MODULO "GPE"	
	DelPLA()
	
	SRA->(DbSetOrder(1))
	RHS->(DbSetOrder(1))
	RHK->(DbSetOrder(1))
	RHL->(DbSetOrder(1))
	
	lInvalido:= .F.
	
	While !FT_FEOF()
		nNumLinha++
		cNumLinha := cValToChar(nNumLinha)
		
		IncProc("Processando Linha ["+ cNumLinha +"]...")

		cBuffer 	:= FT_FREADLN()
		aLinha 	:= Separa(cBuffer,'|')/*Tamanho 13*/			
		aFunc 		:= findFunc(aLinha[1],StrTran(aLinha[2],'.'),aDePara)
		
		If Empty(aFunc)/*Se não encontrar no De/Para procurar no Protheus*/
			aAdd(aFunc,aLinha[1])
			aAdd(aFunc,"")
			aAdd(aFunc,StrTran(aLinha[2],'.'))
		/*Else			
			lProcede := .F.
			aAdd(aErros,"Linha["+ cNumLinha+"]Funcionário não encontrado no De/Para:"+ aLinha[1]+" / "+ StrTran(aLinha[2],'.'))*/
		EndIf
		
		cEmpresa 	:= aFunc[1]
		cFil 		:= aFunc[2]
				
		If((cEmpresa == cEmpAnt .And. cFil == cFilAnt) .Or. (cEmpresa == cEmpAnt .And. cFil = ''))
			lProcede := .T.	
		Else
			lProcede := SetEnv(cEmpresa,cFil)				
			if(cCompPla != xFilial("RHS"))					
				DelPLA()
				cCompPla := xFilial("RHS")		
			endIf
		EndIf

		/*RHS - Tabela Protheus		
		
			Tabela Logix
			    [1]empresa          	CHAR(2) NOT NULL,
			    [2]matricula        	DECIMAL(8,0) NOT NULL,
			    [3]dat_refer        	DATETIME YEAR to MONTH NOT NULL,
			    [4]dat_pagto        	DATE NOT NULL,
			    [5]tip_processamento	SMALLINT NOT NULL,
			    [6]eh_simul_calculo 	CHAR(1) NOT NULL,
			    [7]tip_base_irrf    	CHAR(1) NOT NULL,
			    [8]cod_reten_irrf   	INTEGER NOT NULL,
			    [9]cnpj             	CHAR(14) NOT NULL,
			    [10]cpf              	CHAR(11) NOT NULL,
			    [11]num_depend       	DECIMAL(2,0) NOT NULL,
			    [12]cpf_dependente   	CHAR(11),
			    [13]cod_entid_saude  	SMALLINT NOT NULL,
			    [14]val_depend       	DECIMAL(15,2) NOT NULL
		*/	
					
		If(lProcede)			
			cChave := xFilial("RHS") + aFunc[3] + AnoMes(ConvDtLg(aLinha[3]))	+ If((Val(aLinha[11]) == 0),"2","1") + If((Val(aLinha[11]) == 0), "0" + AllTrim(Str(Val(aLinha[11]))),"  ") + aLinha[5]			
			lNew := !RHS->(DbSeek(cChave))
			
			If cCgcForn <> aLinha[9]
				lInvalido := .F.
				cCgcForn := aLinha[9]
				nPosTab := fPosTab( "S016",cCgcForn,"==",6)
				If nPosTab > 0
					cCodFor := fTabela("S016",nPosTab,4)
					lAssMed := .T.
				Else
					nPosTab := fPosTab( "S017",cCgcForn,"==",6)
					If nPosTab > 0
						cCodFor := fTabela("S017",nPosTab,4)
						lAssMed := .F.
					Else
						aAdd(aErros,"Fornecedor " + cCgcForn + " não encontrado.")
						lInvalido := .T.
					EndIf
				EndIf
			EndIf
			If(Val(aLinha[11]) == 0)
				cChave := xFilial("RHK") + aFunc[3]
				If !(RHK->(DbSeek(cChave)))
					aAdd(aErros,"Plano ativo não encontrado. Filial: " + xFilial("RHK") + " - Matrícula: " + aFunc[3])
					lInvalido := .T.
				EndIf
				lDependente := .F.
			Else
				cChave := xFilial("RHL") + aFunc[3]
				If !(RHL->(DbSeek(cChave)))
					aAdd(aErros,"Plano ativo do dependente não encontrado. Filial: " + xFilial("RHK") + " - Matrícula: " + aFunc[3])
					lInvalido := .T.
				EndIf
			EndIf
			
			if(Empty(aFunc[3]) .Or. !SRA->(dbSeek(xFilial("SRA") + aFunc[3])))
				aAdd(aErros,"Funcionário não encontrado ou em branco. Filial: " + xFilial("SRA") + " - Matrícula: " + aFunc[3])
				lInvalido := .T.
			endIf
			
			If !lInvalido
			
				Begin Sequence
					RecLock("RHS",lNew)	
					
					//RHK
					RHS->RHS_FILIAL	:= xFilial("RHS")				
					RHS->RHS_MAT		:= aFunc[3]
					RHS->RHS_DATA		:= ConvDtLg(aLinha[3])
					RHS->RHS_ORIGEM	:= If(lDependente,"2","1")
					RHS->RHS_CODIGO	:= If(lDependente, "0" + AllTrim(Str(Val(aLinha[11]))),"")
					RHS->RHS_TPLAN	:= aLinha[5]
					RHS->RHS_TPFORN	:= If(lAssMed,"1","2")
					RHS->RHS_CODFOR	:= cCodFor
					RHS->RHS_TPPLAN	:= If(lDependente,RHL->RHL_TPPLAN,RHK->RHK_TPPLAN)
					RHS->RHS_PLANO	:= If(lDependente,RHL->RHL_PLANO,RHK->RHK_PLANO)
					RHS->RHS_PD		:= aLinha[8]
					RHS->RHS_VLRFUN	:= Val(aLinha[14])
					RHS->RHS_VLREMP	:= 0
					RHS->RHS_COMPPG	:= AnoMes(RHS->RHS_DATA)				
					RHS->RHS_DATPGT	:= ConvDtLg(aLinha[4])
					RHS->RHS_TIPO		:= ""
									
					RHS->(MsUnlock())					
				End Sequence
				
			EndIf
					
		EndIf
		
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
	Default cBranch := ''	
	
	If(!Empty(cBranch))		
		cFilOri := PadR(cBranch,FWSizeFilial())
	EndIf
	
	If(aScan(aIgnore,{|x|x[1] == cCompany .And. x[2] == cFilOri}) > 0)
		lResult := .F.
	Else
		SM0->(DbSetOrder(1))
		lResult := SM0->(DbSeek(cCompany + cFilOri))
		If(lResult)
			PREPARE ENVIRONMENT EMPRESA (SM0->M0_CODIGO) FILIAL (SM0->M0_CODFIL) MODULO "GPE"
		Else		
			aAdd(aIgnore,{cCompany,cFilOri})	
		EndIf		
	EndIf	
Return lResult

Static Function ConvDtLg(cData)
	Local dDate
	Local cTemp :=""
	
	cTemp := SubStr(cData,1,10)
	cTemp := StrTran(cTemp,'-')
	dDate := StoD(cTemp)
Return dDate

Static Function CarDePara(cFile)
	Local cBuffer := ""
	Local aLinha 	:= {}	
	Local aPara	:= {}
	Local aDePara := {}
	
	if(File(cFile))
		FT_FUSE(cFile)	
		FT_FGOTOP()
		While !FT_FEOF()
			cBuffer 	:= FT_FREADLN()
			aLinha 	:= Separa(cBuffer,'|')
			
			aSize(aPara,0)
			aAdd(aPara,StrTran(aLinha[6],"\\",""))
			aAdd(aPara,StrTran(aLinha[7],"\\",""))
			aAdd(aPara,aLinha[8])
			
			aAdd(aDePara,{SubStr(aLinha[3],1,2),StrTran(aLinha[4],'.'),aPara})
			FT_FSKIP()	
		EndDo	
	endIf
	
Return (aDePara)

Static Function findFunc(cEmp,cMat,aLook)
	Local nIndex := 0
	
	nIndex := aScan(aLook,{|x|x[1]==cEmp .And. x[2] == cMat})
	If(nIndex > 0)
		Return aLook[nIndex,3]
	Else
		Return {}
	EndIf
	
Return nil

Static Function DelPLA()
	Local aArea	:= GetArea()	
	Local cQuery := ''
		
	cQuery := " DELETE FROM " + InitSqlName("RHS") + " WHERE RHS_FILIAL='"+ xFilial("RHS") + "'"
	
	TcSqlExec( cQuery )
	TcRefresh( InitSqlName("RHS") )
	
	RestArea(aArea)
Return nil