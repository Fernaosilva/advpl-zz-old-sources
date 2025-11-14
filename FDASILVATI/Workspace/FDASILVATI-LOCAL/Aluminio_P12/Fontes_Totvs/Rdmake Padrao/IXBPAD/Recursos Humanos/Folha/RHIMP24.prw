#INCLUDE 'PROTHEUS.CH'
#INCLUDE "TBICONN.CH"
#INCLUDE "TOPCONN.CH"

/***************#******************************************************************
***********************************************************************************
***********************************************************************************
***Funcão.....: RHIMP24.PRW  Autor: PHILIPE.POMPEU  Data:20/01/2016 			   ***
***********************************************************************************
***Descrição..:	Importa o arquivo de bancos										   ***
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
/*/{Protheus.doc} RHIMP24
	Função responsável pela importação do arquivo de Bancos;
@author PHILIPE.POMPEU
@since 20/01/2016
@version P11
@param cArquivo, caractere, arquivo para ser importado(caminho completo, ex: "C:\logix\arquivo.unl")
@return nil, Nulo
/*/
User Function RHIMP24(cArquivo)	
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
	Local nTamAgen := 0
	Local nTamCod := 0
	Private aIgnore := {}

	FT_FUSE(cArquivo)
	ProcRegua(FT_FLASTREC())
	FT_FGOTOP()	
	
	RpcClearEnv()
	RpcSetType(3)
	OpenSm0Excl()
	SM0->(dbGoTop())
	PREPARE ENVIRONMENT EMPRESA (SM0->M0_CODIGO) FILIAL (SM0->M0_CODFIL) MODULO "GPE"	
	
	nTamAgen := TamSx3("A6_AGENCIA")[1]
	nTamCod := TamSx3("A6_COD")[1]
	SA6->(DbSetOrder(1))
	
	WHILE !FT_FEOF()
		nNumLinha++
		cNumLinha := cValToChar(nNumLinha)
					
		lInvalido:= .F.
		cBuffer 	:= FT_FREADLN()
		aLinha 	:= Separa(cBuffer,'|')		
		cEmpresa 	:= aLinha[1]
		cFil 		:= aLinha[2]
		
		if((cEmpresa == cEmpAnt .And. cFil == cFilAnt) .Or. (cEmpresa == cEmpAnt .And. cFil = ''))
			lProcede := .T.	
		Else
			lProcede := SetEnv(cEmpresa,cFil)			
		endIf
		
		if(lProcede)
			
			if(Empty(aLinha[3]))			
				aAdd(aErros,"[Linha "+cNumLinha+"]:"+'Campo [Código] é obrigatório.')	
				lInvalido := .T.			
			endIf
			if(Empty(aLinha[4]))
				aAdd(aErros,"["+cNumLinha+"]:"+'Campo [Nome] é obrigatório.')
				lInvalido := .T.
			endIf
			if(Empty(aLinha[5]))
				aAdd(aErros,"["+cNumLinha+"]:"+'Campo [Agência] é obrigatório.')
				lInvalido := .T.
			endIf
			if(Empty(aLinha[7]))
				aAdd(aErros,"["+cNumLinha+"]:"+'Campo [Número Conta] é obrigatório.')
				lInvalido := .T.
			endIf
			
			if(lInvalido)
				IncProc("Banco/Agência com erro.")
			Else
				cChave := xFilial("SA6")
				cChave += PadR(aLinha[3],nTamCod)
				cChave += PadR(SubStr(aLinha[5],1,4),nTamAgen) 
				cChave += aLinha[7]				
				
				lNew := !SA6->(DbSeek(cChave))
				
				RecLock("SA6",lNew)
				
				SA6->A6_FILIAL:= xFilial("SA6")
				SA6->A6_COD 	:= aLinha[3]
				SA6->A6_NOME 	:= aLinha[4]
				SA6->A6_AGENCIA:= SubStr(aLinha[5],1,4)
				
				if(Len(aLinha[5]) > 4)
					SA6->A6_DVAGE:= SubStr(aLinha[5],5,1)	
				Else
					SA6->A6_DVAGE:= ""
				endIf
				
				SA6->A6_NOMEAGE	:= aLinha[6]
				SA6->A6_NUMCON	:= aLinha[7]
				SA6->A6_DVCTA		:= aLinha[8]
				
				SA6->(MsUnlock())
				
				IncProc("Banco/Agência["+aLinha[3]+"/"+aLinha[7]+"] importado.")
			endIf
					
		Else
			IncProc("Banco/Agência ignorado.")			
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