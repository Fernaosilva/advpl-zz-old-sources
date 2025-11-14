#INCLUDE 'PROTHEUS.CH'
#INCLUDE "TBICONN.CH"
#INCLUDE "TOPCONN.CH"

/**********************************************************************************
***********************************************************************************
***********************************************************************************
***Funcão.....: RHIMP26.PRW  Autor: PHILIPE.POMPEU  Data:28/01/2016 			   ***
***********************************************************************************
***Descrição..:	Importa o arquivo de Vale Refeição								   ***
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
	Função responsável pela importação do arquivo de Vale Refeição	;
@author PHILIPE.POMPEU
@since 28/01/2016
@version P11
@param cArquivo, caractere, arquivo para ser importado(caminho completo, ex: "C:\logix\arquivo.unl")
@return nil, Nulo
/*/
User Function RHIMP26(cArquivo)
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
	Local cTipo:=""
	Local cChave:=''
	Local cEmpOri	:= Nil
	Local aArea := {}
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
	RFO->(DbSetOrder(1))
	SR0->(DbSetOrder(3))	
	
	WHILE !FT_FEOF()
		nNumLinha++
		cNumLinha := cValToChar(nNumLinha)
		IncProc("Processando Linha ["+ cNumLinha +"]...")
					
		lInvalido:= .F.
		cBuffer 	:= FT_FREADLN()
		aLinha 	:= Separa(cBuffer,'|')/*Tamanho 13*/
		
		cTipo	 	:= aLinha[1]
		
		Do Case
			Case (cTipo == "1")/*RFO*/				
				
				SM0->(dbGoTop())				
				
				while ( SM0->(!Eof()) )					
					PREPARE ENVIRONMENT EMPRESA (SM0->M0_CODIGO) FILIAL (SM0->M0_CODFIL) MODULO "GPE"
					
					if(xFilial("RFO") != cEmpOri)
						cEmpOri := xFilial("RFO")
						
						RFO->(DbSetOrder(1))
						cChave := xFilial("RFO")
						cChave += aLinha[3]							
						cChave += aLinha[2]
						
						lNew := !RFO->(DbSeek(cChave))
						
						RecLock("RFO",lNew)
						RFO->RFO_FILIAL := xFilial("RFO")
						RFO->RFO_CODIGO := aLinha[2]							
						RFO->RFO_TPVALE := aLinha[3]
						RFO->RFO_DESCR  := aLinha[4]																			
						RFO->RFO_VALOR  := Val(aLinha[6])
						RFO->RFO_PERC   := Val(aLinha[7])
						RFO->(MsUnlock())												
					endIf
					
					SM0->(dbSkip())
				EndDo	
				cEmpOri := Nil							
			Case (cTipo == "2")/*SR0*/			
				cEmpresa 	:= aLinha[2]
				cFil		:= aLinha[3]
				if((cEmpresa == cEmpAnt .And. cFil == cFilAnt) .Or. (cEmpresa == cEmpAnt .And. cFil = ''))
					lProcede := .T.
				Else
					lProcede := SetEnv(cEmpresa,cFil)
				endIf
				
				if(lProcede)
				
					if(Empty(aLinha[4]) .Or. (!SRA->(DbSeek(xFilial('SRA')+aLinha[4]))))
						if(Empty(aLinha[4]))
							aAdd(aErros,"[Linha "+cNumLinha+"]:"+'Campo [Matrícula] é obrigatório.')
						else
							aAdd(aErros,"[Linha "+cNumLinha+"]:"+'Campo [Matrícula] inválido.')
						endIf
						lInvalido := .T.
					endIf
					
					if(!lInvalido)					
						cChave := xFilial("SR0")
						cChave += SRA->RA_MAT
						cChave += aLinha[6]
						cChave += aLinha[5]
						lNew := !SR0->(DbSeek(cChave))			
						
						RecLock("SR0",lNew)
						SR0->R0_FILIAL := xFilial("SR0")
						SR0->R0_MAT	 := SRA->RA_MAT
						SR0->R0_CODIGO := aLinha[5]
						SR0->R0_TPVALE := aLinha[6]
						SR0->R0_DIASPRO:= Val(aLinha[7])						
						SR0->(MsUnlock())
					endIf				
					
				endIf
		EndCase		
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