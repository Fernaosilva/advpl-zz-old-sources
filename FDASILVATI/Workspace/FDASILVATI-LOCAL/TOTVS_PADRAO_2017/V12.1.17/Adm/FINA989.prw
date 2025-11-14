#Include 'Protheus.ch'
#Include "FINA989.ch"

Static nTamFil    := nil
Static nTamE2Pref := nil
Static nTamE2Num  := nil
Static nTamE2Par  := nil
Static nTamE2Tipo := nil
Static	nTamE2For := nil
Static nTamE2Lj   := nil

Static nTamE1Pref := nil
Static nTamE1Num  := nil
Static nTamE1Par  := nil
Static nTamE1Tipo := nil
Static nTamE1Cli  := nil
Static nTamE1Lj   := nil

Static nTamFTDoc  := nil
Static nTamFTSer  := nil
Static nTamF2Tip  := nil

Static nTamNumPro := nil
Static nTamDescr  := nil
Static nTamIDSEJU := nil
Static nTamVara   := nil
Static nTamCodC18 := nil
Static cBDname	  := nil
Static cSrvType   := nil
Static _lPCCBaixa := nil
Static lAI0_INDPAA := nil

Static _oFINA989T := nil
Static lPagQry	  := .F.
Static lRecQry	  := .F.
Static cFilFiscal := nil	
Static cSubstSQL := ""
Static cIsNullSQL := ""
Static lExtFiscal := .F.
Static cAliasRQry := ""
Static cAliasPQry := ""

Static nTamCCFNum := nil
Static aT157Env	  := {}
Static aT001ABEnv := {}

//-------------------------------------------------------------------
/*/{Protheus.doc} FINA989 
Realiza a geração da TAFST1 dos titulso a pagar e receber

@param aFils Array das filiais selecionadas
@param aResWiz2 Array das resposta do wizard 2
@param aResWiz3 Array das resposta do wizard 3
@param aResWiz4 Array das resposta do wizard 4
@param aResWiz5 Array das resposta do wizard 5
@param oProcess objeto de regua de processamento se houver
@param lEnd recebido como referencia do MsNewProcess

@return lEnd Retorna .T. para indicar o fim de processamento

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------

Function FINA989(aFils,aResWiz2,aResWiz3,aResWiz4,aResWiz5,oProcess, lEnd)
Local lJob       := .F.

Default aFils := {}
Default aResWiz2 := {}
Default aResWiz3 := {}
Default aResWiz4 := {}
Default aResWiz5 := {}
Default lEnd := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quando for chamado via JOB, as informacoes do WIZARD serao passadas como pergunte³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lJob := IsBlind() )
	Aadd(aFils,cFilAnt )
	
	Pergunte("FINTAF",.F.)
	
	// alimenta array das respostas da tela de Wizard 2
	aResWiz2		:= Array(10)
	aResWiz3		:= Array(12)
	aResWiz4		:= Array(3)
	aResWiz5		:= Array(6)
	// alimenta array das respostas da tela de Wizard 2
	aResWiz2[1]	:= MV_PAR01 // Considera data 1-Emissão Digita. (EMIS1) 2-Emissão Real (EMISSAO)
	aResWiz2[2]	:= MV_PAR02 // Data de 
	aResWiz2[3]	:= MV_PAR03 // Data Ate
	aResWiz2[4]	:= MV_PAR04 //1-Pessoa Física","2 -Pessoa Jurídica","3-Estrangeiro","4-Todas"
	aResWiz2[5]	:= MV_PAR05 // Cliente De 
	aResWiz2[6]	:= MV_PAR06	// Cliente Ate				
	aResWiz2[7]	:= MV_PAR07 // Loja De
	aResWiz2[8]	:= MV_PAR08	// Loja Ate		
	
	// alimenta array das respostas da tela de Wizard 3
	aResWiz3[1]	:= MV_PAR09	//// Considera data 1-Emissão Digita. (EMIS1) 2-Emissão Real (EMISSAO)
	aResWiz3[2]	:= MV_PAR10 //"Considera Data Pagamento "1-Data Vencto Real (VENCREA)", "2-Data Vencto (VENCTO)", "3-Data baixa (BAIXA)"
	aResWiz3[3]	:= MV_PAR11  // Data de 
	aResWiz3[4]	:= MV_PAR12 // Data Ate
	aResWiz3[5]	:= MV_PAR13 //1-Pessoa Física","2 -Pessoa Jurídica","3-Estrangeiro","4-Todas"
	aResWiz3[6]	:= MV_PAR14 // Fornecedor de 
	aResWiz3[7]	:= MV_PAR15	// Fornecedor ate 				
	aResWiz3[8]	:= MV_PAR16 // Loja de 
	aResWiz3[9]	:= MV_PAR17	// Loja ate		

	aResWiz4[1]	:= MV_PAR18 //Tipo de saída "1-Arquivo TXT", "2-Banco a Banco"
	aResWiz4[2]	:= MV_PAR19 // Diretório Arquivo Destino
	aResWiz4[3]	:= MV_PAR20 //Nome do arquivo destino RetFileName(MV_PAR24)
	
	aResWiz5[1] := If(MV_PAR21 == 1, .T., .F.) // EXPORTAR T001AB-PROCESSOS REFERENCIADOS
	aResWiz5[2] := If(MV_PAR22 == 1, .T., .F.) //  EXPORTAR T003-PARTICIPANTES
	aResWiz5[3] := If(MV_PAR23 == 1, .T., .F.) // EXPORTAR T154-CADASTRO DE TITULOS A RECEBER
	aResWiz5[4] := If(MV_PAR24 == 1, .T., .F.) // EXPORTAR T154-CADASTRO DE TITULOS A PAGAR
	aResWiz5[5] := If(MV_PAR25 == 1, .T., .F.) // EXPORTAR T154AA-TIPOS DE SERVICOS
	aResWiz5[6] := .F.
	aResWiz5[7] := .F.	
	
	
EndIf

If _lPCCBaixa == nil
	IniVarStat()
EndIf	
	 
lEnd := FinExpTAF(,,aFils,aResWiz2,aResWiz3,aResWiz4,aResWiz5,oProcess)
Return lEnd
		  
//-------------------------------------------------------------------
/*/{Protheus.doc} FinExpTAF 
Função para ser chamada tanto pela rotina do Wizard (FINA988) como pelas rotinas de inclusao/baixas do contas a pagar e receber 
para fazer a migração online.

@param nRecno Deve ser enviado o recno do registro da SE1 ou SE2, caso nao esteja processando pelo Wizard.
@param nCarteira  Deve ser enviado 1 para SE2 ou 2 para SE1, caso nao esteja processando pelo Wizard.
@param aFils Array das filiais selecionadas do Wizard
@param aResWiz2 Array das resposta do wizard 2
@param aResWiz3 Array das resposta do wizard 3
@param aResWiz4 Array das resposta do wizard 4
@param aResWiz5 Array das resposta do wizard 5
@param oProcess objeto de regua de processamento do Wizard
@param lEnd recebido como referencia do MsNewProcess do Wizard

@return lEnd Retorna .T. para indicar o fim de processamento

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------
		  
Function FinExpTAF(nRecno,nCarteira,aFils,aResWiz2,aResWiz3,aResWiz4,aResWiz5,oProcess)

Local lRet  := .T.
Local nFil := 1
Local lOpenST1 	:= .F.
Local cFilBkp := cFilAnt
Local nCart := 1
Local lProcessa := .F.
Local cCtrlT154 := '0'
Local cNumNF	:= ''
Local cCodLojAnt := ""

// para integração do taf
Private cTpSaida := "2"	// "1-TXT MILE","2-Banco-a-banco","3-Nativo"
Private cInc := "000001" // utilizado pela funcao do taf
Private cDirSystem := ""
Private cNomeArq	 := "" 	
Private nHdlTxt	  := 0
Private lGeraST2TAF := .F.

//respostas dos perguntes do wizard contas a receber
Private nTpEmData := 1
Private dDataEmDe  := CTOD("  /  /    ")
Private dDataEmAte := CTOD("  /  /    ")
Private nTpEmPessoa:= 1
Private cCliDe     := ""
Private cCliAte    := ""
Private cLojaCliDe  := ""
Private cLojaCliAte := ""

//respostas dos perguntes do wizard contas a receber
Private nTpPgEmis := 1
Private dDataPgDe  := CTOD("  /  /    ")
Private dDataPgAte := CTOD("  /  /    ")
Private nTpPgData := 1
Private nTpPgPessoa:= 1
Private cForDe		:= ""
Private cForAte		:= ""
Private cLojaForDe	:= ""
Private cLojaForAte	:= ""

Private lIntTAF    := FindFunction("TAFExstInt") .AND. TAFExstInt() // Verifica Intergacao NATIVA Protheus x TAF
Private lGerT001AB := .T.
Private lGerT003   := .T.
Private lGerT154AA := .T.
Private lGerT154CR := .T.
Private lGerT154CP := .T.
Private lGerT154AD := .T.
Private lGerT157   := .T.	
Private cAliasQry  := "" // alias da query do titulos
Private cAliasTRB := "" // alias da tabela temporaria

Default nRecno   := 0
Default nCarteira:= 3 
Default aFils    := {}
Default aResWiz2 := {} 
Default aResWiz3 := {}
Default aResWiz4 := {}
Default aResWiz5 := Array(6)
Default oProcess := Nil

If _lPCCBaixa == nil
	IniVarStat()
EndIf	

If Len(aResWiz4) > 1
	cTpSaida := Alltrim(Str(aResWiz4[1]))
	cDirSystem := Alltrim(aResWiz4[2])
	cNomeArq :=  Alltrim(aResWiz4[3])
	If Len(aResWiz4) >  3
		nHdlTxt := aResWiz4[4]
	EndIf	 
EndIf


If cTpSaida == "2" .and. !lExtFiscal //"2-Banco-a-banco"
	
	dbUseArea( .T.,"TOPCONN","TAFST1","TAFST1",.T.,.F.) //Abre Exclusivo
	
	lOpenST1 := Select("TAFST1") > 0
	
	If !lOpenST1
		Help(" ",1,"EXCLTAFST1",, STR0001,1,0) //"Não foi encontrada e/ou não foi possivel a abertura Exclusiva da tabela TAFST1 no mesmo Ambiente de ERP!"
		Return .F.
	Endif
EndIf

If Len(aResWiz2) > 1 // Parametros do titulo a receber
	nTpEmData 	:= aResWiz2[1]	//Considera Data 1 - Data de Contabilização (EMIS1) 2-Data de Emissão (EMISSAO)
	dDataEmDe 	:= aResWiz2[2]	//Data de
	dDataEmAte	:= aResWiz2[3]	//Data até
	nTpEmPessoa:= aResWiz2[4]	//Tipo de Pessoa	"1-Pessoa Física","2-Pessoa Jurídica","3-Todas"
	cCliDe     := aResWiz2[5]	//Cliente De
	cCliAte    := aResWiz2[6]	//Cliente Ate
	cLojaCliDe	:= aResWiz2[7]	//Loja De
	cLojaCliAte	:= aResWiz2[8]	//Loja Ate
	
EndIf

If Len(aResWiz3) > 1 // Parametros do titulo a pagar e baixas 

	nTpPgEmis	:= aResWiz3[1]	//Considera Data 1 - Emissão Digita. (EMIS1) 2-Emissão Real (EMISSAO)
	nTpPgData 	:= aResWiz3[2]	//Considera Data "1-Data Vencto Real (VENCREA)", "2-Data Vencto (VENCTO)", "3-Data baixa (BAIXA)"
	dDataPgDe 	:= aResWiz3[3]	//Data de
	dDataPgAte	:= aResWiz3[4]	//Data até
	nTpPgPessoa:= aResWiz3[5]	//Tipo de Pessoa	"1-Pessoa Física","2-Pessoa Jurídica","3-Todas"
	cForDe     := aResWiz3[6]	//Cliente De
	cForAte    := aResWiz3[7]	//Cliente Ate
	cLojaForDe	:= aResWiz3[8]	//Loja De
	cLojaForAte	:= aResWiz3[9]	//Loja Ate
	
EndIf

If Empty(aFils)
	Aadd(aFils,cFilAnt)
EndIf

If cTpSaida == "1" .and. nHdlTxt == 0
	//Cria arquivo
	nHdlTxt := FinCriaArq(cDirSystem,cNomeArq)
	If nHdlTxt <= 0 
		Return .F.
	EndIf	
	
EndIf

// se passar o recno, define os layouts que devem ser enviados
If nRecno > 0
	aResWiz5[1] := .T.
	aResWiz5[2] := .T.
	If nCarteira == 2
		aResWiz5[3] := .T.
		aResWiz5[4] := .F.
		aResWiz5[5] := .T.
		aResWiz5[6] := .F.
		aResWiz5[7] := .F.
	ElseIf nCarteira == 1
		aResWiz5[3] := .F.
		aResWiz5[4] := .T.
		aResWiz5[5] := .T.
		aResWiz5[6] := .T.
		aResWiz5[7] := .T.
	EndIf
EndIf


nCarteira := 3 // todas
If aResWiz5[3] .and. !aResWiz5[4]
	nCarteira := 2 // receber
ElseIf	 aResWiz5[4] .and. !aResWiz5[3]
	nCarteira := 1 // pagar
EndIf
lGerT001AB := aResWiz5[1]
lGerT003   := aResWiz5[2]
lGerT154CR := aResWiz5[3]
lGerT154CP := aResWiz5[4]
lGerT154AA := aResWiz5[5]
lGerT154AC := aResWiz5[6]
lGerT154AD := aResWiz5[7]
If Len(aResWiz5) > 7
	lGerT157 := aResWiz5[8]
EndIf	

If oProcess <> Nil
	oProcess:SetRegua1(Len(aFils))
EndIf

If !lExtFiscal 
	//Cria o arquivo temporario
	CriaArqTMP(@cAliasTRB)
EndIf	

For nFil := 1 To Len( aFils )
		
	cFilAnt := aFils[ nFil ]
	
	If !lExtFiscal	
		If oProcess <> Nil
			oProcess:IncRegua1(STR0002 + cFilAnt) //STR0002 "Processando Filial: "
			oProcess:SetRegua2(6)
			oProcess:IncRegua2( STR0003 + STR0004 ) //"Gerando Registro " "T001-Informações do contribuinte..."
		Endif		
	
		lRet := FExpT001()
	EndIf	
	
	
	For nCart := 1 To 2
		
		lProcessa := .F.
		
		
		//Cria query dos titulos a pagar
		If nCart == 1 .and.  (nCarteira == 1 .OR. nCarteira == 3) 
		 	If Empty(cAliasPQry)
		 		cAliasPQry := GetNextAlias()
		 		MntQryPag(nRecno,@cAliasPQry)
		 		FI8->(DbSetOrder(1))
			EndIf
			lProcessa := .T.
			cAliasQry := cAliasPQry
		EndIf 
		
		//Cria query dos titulos a receber
		If nCart == 2 .and. (nCarteira == 2 .OR. nCarteira == 3)  
			If Empty(cAliasRQry)
				cAliasRQry := GetNextAlias()
				MntQryRec(nRecno,@cAliasRQry)
				FI7->(DbSetOrder(1))
			EndIf	
			lProcessa := .T.
			cAliasQry := cAliasRQry
		EndIf	
		
		cCodLojAnt := ""
		
		If lProcessa
			(cAliasQry)->(DbGotop())
			While (cAliasQry)->(!Eof())
	
				
				//Desconsidera titulo originador de desdobramento a pagar
				If nCart == 1 .and. (cAliasQry)->DESDOBR == "S" .and. FI8->(MsSeek(xFilial("FI8")+(cAliasQry)->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+COD+LOJA)))
					(cAliasQry)->(DBSkip())
					Loop
				EndIf	
				
				//Desconsidera titulo originador de desdobramento a receber	
				If nCart == 2 .and. (cAliasQry)->DESDOBR == "1" .and. FI7->(MsSeek(xFilial("FI7")+(cAliasQry)->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+COD+LOJA)))
					(cAliasQry)->(DBSkip())
					Loop
				EndIf
				
				//gera sempre o cadastro de obras se houver
				If lGerT157
					If oProcess <> Nil
						oProcess:IncRegua2( STR0003 +  STR0036 ) //"Gerando Registro " "T157-Cadastro de obras..."
					Endif
					lRet := FFinT157(nCart,cAliasQry)
				EndIf		
					
				If lGerT001AB
					If oProcess <> Nil
						oProcess:IncRegua2( STR0003 +  STR0005 ) //"Gerando Registro " "T001AB-Processos judiciais..."
					Endif		
			
					lRet := FFinT001AB(nRecno,nCart,(cAliasQry)->FK7_IDDOC)
					
				EndIf
				
				If lGerT003
					If oProcess <> Nil
						oProcess:IncRegua2( STR0003 +  STR0006) //"Gerando Registro " "T003-Participantes..."
					Endif		
					If cCodLojAnt <> (cAliasQry)->(COD + LOJA)
						lRet := FFinT003(nRecno,nCart, cAliasQry)
						cCodLojAnt := (cAliasQry)->(COD + LOJA)
					EndIf	
				EndIf
					
					
				If lGerT154CR .and.  nCart == 2
					If oProcess <> Nil	
						oProcess:IncRegua2( STR0003 +  STR0007) //"Gerando Registro " "T154-Titulos a receber..."
					EndIf
			
					//Exportação INSS contas a receber e pagar
					// Registro 2010-2030
					lRet := FFinT154(nRecno, nCart, cAliasQry, oProcess, @cCtrlT154, @cNumNF)
					
				EndIf
				
				If lGerT154CP .and.  nCart == 1
					If oProcess <> Nil	
						oProcess:IncRegua2( STR0003 +  STR0008) //"Gerando Registro " "T154-Titulos a pagar..."
					EndIf
					//Exportação INSS contas a pagar 
					// Registro 2020-2040
					lRet := FFinT154(nRecno, nCart, cAliasQry, oProcess, @cCtrlT154, @cNumNF)
				EndIf

				(cAliasQry)->(DBSkip())
				
				// Verifica se ‚ outro documento e atualiza controle de criacao do Reg 154
				If 	(nCart == 1 .and. lGerT154CP .and. (cAliasQry)->(E2_NUM+E2_PREFIXO) <> cNumNF) .or. ;
					(nCart == 2 .and. lGerT154CR .and. (cAliasQry)->(E1_NUM+E1_PREFIXO) <> cNumNF) 
					cCtrlT154 := '0'
					If cTpSaida == "2" .AND. Len(aDadosST1) > 0
						FConcST1()
					EndIf
					
				EndIf
			EndDo
			If !lExtFiscal
				If nCart == 1
					(cAliasPQry)->(DBCloseArea())
					cAliasPQry := ""
				Else
					(cAliasRQry)->(DBCloseArea())
					cAliasRQry := ""
				EndIf	
			EndIf
		EndIf
	Next nCart
	aT157Env := {}	
	aT001ABEnv := {}
Next nFil	

If cTpSaida == '1' .and. !lExtFiscal
	FClose(nHdlTxt)
Endif	

If lOpenST1 .and. !lExtFiscal
	TAFST1->(DbCloseArea())
EndIf	

If !lExtFiscal

	If (cAliasTRB)->(RecCount()) > 0
		If MsgYesNo(STR0035) //"Deseja imprimir o log dos títulos enviados ao TAF?"
			FINR989(cAliasTRB)
		EndIf
	EndIf

	FTmpClean()
EndIf	

cFilAnt := cFilBkp
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FinCriaArq 
Validação e criação do arquivo TXT 

@param cDirSystem Diretorio onde deverá ser criado o arquivo
@param cNomeArq
@return nHdl numero do Handle da criação do arquivo 

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------
Static Function FinCriaArq(cDirSystem,cNomeArq)
Local nHdl := 0
Local cNomeDir
Local nRetDir := 0

If Right(cDirSystem,1) <> "\"
	cDirSystem := cDirSystem + "\"
EndIf
If Lower( Right( Alltrim( cNomeArq ), 4 ) ) <> ".txt"
	cNomeArq := ( cNomeArq + ".txt" )
EndIf
	
cNomeDir := cDirSystem + cNomeArq
If !File( cNomeDir )	
	
	If !ExistDir(cDirSystem)
		nRetDir := MakeDir( cDirSystem )
	EndIf
	If nRetDir != 0
		cNomeDir := ""
		Help( ,,"CRIADIR",,  STR0009 + cValToChar( FError() ) , 1, 0 ) //"Não foi possível criar o diretório. Erro: "
	EndIf
Else
	If MsgYesNo(STR0010) //"Já existe um arquivo de mesmo nome, deseja substituir?"
		nRetDir := FErase(cNomeDir)
		
		If nRetDir != 0
			cNomeDir := ""
			Help( ,,"DELARQ",,  STR0011 + cValToChar( FError() ) , 1, 0 )//"Não foi possível recriar o arquivo. Erro: "
		EndIf
	Else	
		cNomeDir := ""
	EndIf		
EndIf

If !Empty( cNomeDir )
	nHdl :=  MsFCreate( cNomeDir )
	
	If nHdl < 0
		Help( ,,"CRIAARQ",, STR0012 + cValToChar( FError() ) , 1, 0 ) //"Não foi possível criar o arquivo. Erro: "
	EndIf	
	
EndIf
Return nHdl

//-------------------------------------------------------------------
/*/{Protheus.doc} FExpT001 
Gera os registros do Layout T001 - Filial 

@return lRet Retorna .t. para final de execução

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------
Function FExpT001()
Local lRet := .T.
Local aRegs    := {}
Local cReg     := "T001" // código do registro no TAF
	
		aRegs := {}
		( Aadd( aRegs, {  ;
		cReg,; // 1 Registro T001-Cadastro de empresas
		cEmpAnt+cFilAnt,;// 2 FILIAL
		"",;// 3	EMAIL
		"",;// 4	CÓDIGO FEBRABAN
		"",;// 5	CRT
		"",;// 6	MATRIZ
		"",;// 7	DESC_RZ_SOCIAL
		"",;// 8	INSTAL_ANP
		"",;// 9	SEGMENTO
		"",;// 10	IND_ESCRITURACAO
		"",;// 11	CLASSTRIB
		"",;// 12	IND_ACORDO
		"",;// 13	NMCTT
		"",;// 14	CPFCTT
		"",;// 15	FONEFIXO
		"",;// 16	FONECEL
		"",;// 17	IDEEFR
		"",;// 18	CNPJEFR
		"",;// 19	IND_DESONERACAO
		"",;// 20	IND_SIT_PJ
		"",;// 21	INI_PER
		"",;// 22	FIM_PER
		"",;// 23	IND_ASSOC_DESPORT
		"",;// 24	IND_PROD_RURAL
		"" }))// 25 	EXECPAA
		
		
		FConcTxt( aRegs,nHdlTxt )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTpSaida == "2" 
			FConcST1()
		EndIf
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FExpT001AB 
Gera os registros do Layout T001AB - Processos 

@return lRet Retorna .t. para final de execução

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------
Static Function FFinT001AB(nRecno,nCarteira, cIdDoc)
Local cQuery := ""
Local lRet := .T.

Local aRegs    := {}
Local cReg     := "T001AB" // código do registro no TAF
Local cFilialTAF:= ""
Local lGeraT1AB := .T.
Local cDataIni	:= ""
Local cDataFin	:= ""

Default nRecno := 0
Default nCarteira := 3

DBSelectArea("CCF")
CCF->(DBSetOrder(1)) // CCF_FILIAL, CCF_NUMERO, CCF_TIPO, R_E_C_N_O_, D_E_L_E_T_

DBSelectArea("FKG")
FKG->(DBSetOrder(2)) //FKG_FILIAL, FKG_IDDOC, FKG_TPIMP, R_E_C_N_O_, D_E_L_E_T_
FKG->(DBSeek(xFilial("FKG") + cIdDoc + "INSS"))


While FKG->(!Eof()) .and. Alltrim(FKG->(FKG_FILIAL+FKG_IDDOC+FKG_TPIMP)) == xFilial("FKG") + cIdDoc + 'INSS'
	
	If Alltrim(FKG->FKG_TPATRB) == '004' // Processo judicial
		If AScan(aT001ABEnv,{ |x| x[1] == Alltrim(FKG->FKG_NUMPRO) }) == 0 .and. CCF->(DBSeek(xFilial("CCF") + padr(FKG->FKG_NUMPRO, nTamCCFNum) +  FKG->FKG_TPPROC)) 
			Aadd(aT001ABEnv,{ Alltrim(FKG->FKG_NUMPRO) })
			lGeraT1AB := .T.
			If !Empty(CCF->CCF_DTINI)
				cDataIni := STRZERO(MONTH(CCF->CCF_DTINI),2)+STRZERO(YEAR(CCF->CCF_DTINI),4) 
			EndIf

			If !Empty(CCF->CCF_DTFIN)
				cDataFin := STRZERO(MONTH(CCF->CCF_DTFIN),2)+STRZERO(YEAR(CCF->CCF_DTFIN),4) 
			EndIf
			
			If lIntTAF
				cFilialTAF:= FTafGetFil( allTrim( cEmpAnt ) + allTrim( cFilAnt ) , {} , "C1G" )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se no TAF o registro existe e não ha alteracoes. ³
				//³Caso exista e nao haja alteracoes nos campos,NAO geramos  ³
				//³o registro na TAFST1 para a integracao.                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If C1G->( MsSeek( cFilialTAF + PadR( CCF->CCF_NUMERO , nTamNumPro ) + CCF->CCF_TIPO ))
					
					If C1G->C1G_DESCRI  == PadR(CCF->CCF_DESCJU, nTamDescr).And. ;
						Substr(C1G->C1G_SECJUD,1,nTamIDSEJU) == CCF->CCF_IDSEJU .And. ;
						C1G->C1G_VARA   == PadR(CCF->CCF_IDVARA, nTamVara)  .And. ;
						C1G->C1G_DTSENT == SToD(CCF->CCF_DTSENT).And. ;
						C1G->C1G_DTADM  == SToD(CCF->CCF_DTADM) 
						
						If !Empty(CCF->CCF_NATJU)
							If C18->( MsSeek( xFilial("C18") + C1G->C1G_ACAJUD ) )
								If C18->C18_CODIGO == PadR( CCF->CCF_NATJU , nTamCodC18)
									lGeraT1AB := .F.
								EndIf
							EndIf
						Else
							lGeraT1AB := .F.
						EndIf
						
						If !Empty(CCF->CCF_NATAC )
							If C19->( MsSeek( xFilial("C19") + C1G->C1G_INRCFE ) )
								If C19->C19_CODIGO == PadR(CCF->CCF_NATAC , nTamCodC18)
									lGeraT1AB := .F.
								EndIf
							EndIf
						Else
							lGeraT1AB := .F.
						EndIf
						
					Endif
					
				EndIf
				
			EndIf
			
			If lGeraT1AB
				
				aRegs := {}
				CCF->( Aadd( aRegs, {  cReg,; //001-REGISTRO):
				CCF_NUMERO,; //002-NUM_PROC
				CCF_TIPO,; //003-IND_PROC
				CCF_DESCJU,; //004-DESCRI_RESUMIDA
				CCF_IDSEJU,; //005-ID_SEC_JUD
				CCF_IDVARA,; //006-ID_VARA
				CCF_NATJU,;  //007-IND_NAT_ACAO_JUSTICA
				CCF_DESCJU,; //008-DESC_DEC_JUD
				CCF_DTSENT,; //009-DT_SENT_JUD
				CCF_NATAC,;  //010-IND_NAT_ACAO_RECEITA
				CCF_DTADM,;  //011-DT_DEC_ADM
				CCF_TPCOMP,; //012-TP_PROC 1-Judicial 2 - Administrativo
				CCF_INDAUT,; // 015-IND_AUTORIA
				CCF_UF,; 	 // 013-UF_VARA
				CCF_CODMUN,; //014-COD_MUN_VARA
				cDataIni,; //016-DT_INI_VAL FORMATO MMAAAA
				cDataFin;  //017-DT_FIN_VAL FORMATO MMAAAA
				 } ) )

				FConcTxt( aRegs,nHdlTxt )
				
				
			EndIf
			
			
			//GERAR O BLOCO T001AO
			
			While CCF->(!Eof()) .and. CCF->(CCF_FILIAL + CCF_NUMERO + CCF_TIPO) == xFilial("CCF") + padr(FKG->FKG_NUMPRO, nTamCCFNum) + FKG->FKG_TPPROC
			
				cReg := "T001AO" 
				aRegs := {}
				CCF->( Aadd( aRegs, {  cReg,; //REGISTRO):
				CCF_INDSUS,; //COD_SUSP
				CCF_SUSEXI,; //IND_SUSPENS
				CCF_DTADM,; //DT_DEC_ADM
				IIf(CCF_MONINT == "1", "S", "N"); //IND_DEPOSITO
				 } ) )
				
				FConcTxt( aRegs,nHdlTxt )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
				CCF->(DBSkip())
				
			EndDo
				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cTpSaida == "2" 
				FConcST1()
			EndIf	
			
		EndIf
	EndIf
	
	FKG->(DBSkip())
		
EndDo


Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FFinT003 
Gera os registros do Layout FExpT003 - Participantes (Fornecedores e Clientes) 

@return lRet Retorna .t. para final de execução

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------
Function FFinT003(nRecno,nCart, cAliasQry)

Local cCodPart   := ""
Local cCgc       := ""

Local cTpPessoa  := ""
Local cCodMun    := ""
Local cEndereco  := ""
Local cNum       := ""
Local cComplem   := ""
Local cBairro    := ""
Local cUF        := ""
Local cCEP       := ""
Local cTel       := ""
Local cPais      := ""
Local cNome		 := ""
Local cDDD		 := ""
Local cFax		 := ""
Local cEmail	 := ""
Local cInscr	 := ""
Local cSuframa	 := ""
Local cIndNif    := ""
Local cNif		 := ""
Local cPaisEX	 := ""
Local cEndEX	 := ""
Local cNumEx	 := ""
Local cComplEX	 := ""
Local cBaiEX	 := "" 
Local cMunEX	 := ""
Local cCepEX	 := ""
Local cRelFont   := ""

Local aGetEnd    := {}
Local aRegs      := {}
Local cReg         := "T003"

Local cQuery 		:= ""
Local lRet := .T.

Local cFilialTAF:= ""
Local lGeraT003 := .T.
Local cINDCPRB := ""
Local cExecPAA := ""
Local cDesport := ""

Default nRecno := 0
Default nCart := 1


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montando a Estrutura da Query³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cCodPart  := ""
cCpf      := ""
cCgc      := ""
cTpPessoa := ""
cCodMun   := ""
aGetEnd	  := {}

If nCart == 1 // A PAGAR
	DbSelectArea("SA2")
	DBSetOrder(1) //A2_FILIAL, A2_COD, A2_LOJA, R_E_C_N_O_, D_E_L_E_T_
	If SA2->(DBSeek( xFilial("SA2") +  (cAliasQry)->COD + (cAliasQry)->LOJA))
		cCodPart := RetPartTAF("FOR", (cAliasQry)->COD, (cAliasQry)->LOJA)
		
		If SA2->A2_TIPO == "F" // Fisica
			cCpf := SA2->A2_CGC 
			cTpPessoa := "1"
		ElseIf SA2->A2_TIPO == "J"  // Juridica
			cCgc := SA2->A2_CGC
			cTpPessoa := "2"
		Else	//estrangeiro
			cCpf := ""
			cCGC := ""
			If Len(AllTrim(SA2->A2_CGC)) == 11
				cTpPessoa := "1"
			ElseIf Len(AllTrim(SA2->A2_CGC)) == 14
				cTpPessoa := "2"
			EndIf
			cIndNif	:= IIf(!Empty(SA2->A2_NIFEX),"1", IIf( SA2->A2_MOTNIF == "1", "2", "3")  )
			cNif	:= SA2->A2_NIFEX
			cRelFont:= SA2->A2_BREEX
			cPaisEX := SA2->A2_PAISEX
			aGetEnd 	:= FisGetEnd( SA2->A2_LOGEX, SA2->A2_EST )
			cEndEX := aGetEnd[1]
			cNumEx := Iif( !Empty( aGetEnd[2]) , aGetEnd[3], "SN" )
			cComplEX := SA2->A2_COMPLR
			cBaiEX := SA2->A2_BAIEX
			cMunEX := SA2->A2_CIDEX
			cCepEX := SA2->A2_POSEX
		EndIf
		
		aGetEnd 	:= FisGetEnd( SA2->A2_END, SA2->A2_EST ) // função do fiscal q separa o endereço
		cEndereco	:= aGetEnd[1] 
		cNum 		:= Iif( !Empty( aGetEnd[2]) , aGetEnd[3], "SN" )
		cComplem	:= SA2->A2_COMPLEM
		cBairro		:= SA2->A2_BAIRRO
		cUF 		:= SA2->A2_EST
		cCEP 		:= SA2->A2_CEP
		cTel 		:= SA2->A2_TEL
		cNome		:= SA2->A2_NOME
		cDDD		:= SA2->A2_DDD
		cFax		:= SA2->A2_FAX
		cEmail		:= SA2->A2_EMAIL
		cInscr		:= SA2->A2_INSCR
		cSuframa	:= ""
		cDesport	:= Iif(SA2->A2_DESPORT == "1", "1","2")
		cINDCPRB	:= Iif(SA2->A2_CPRB == "2" .or. Empty(SA2->A2_CPRB), "0", "1")  
		cExecPAA	:= ""
		
		If SA2->A2_EST == "EX"
			cCodMun := "99999"
		Else
			cCodMun := SA2->A2_COD_MUN
		EndIf
		
		If Empty(SA2->A2_CODPAIS)
			cPais := ""
		Else
			cPais := padl(Alltrim(SA2->A2_CODPAIS),5,"0")
		EndIf
		
	EndIf		
		

Else // A Receber
	DbSelectArea("SA1")
	DBSetOrder(1) //A1_FILIAL, A1_COD, A1_LOJA, R_E_C_N_O_, D_E_L_E_T_
	If SA1->(DBSeek( xFilial("SA1") +  (cAliasQry)->COD + (cAliasQry)->LOJA))
		cCodPart := RetPartTAF("CLI", (cAliasQry)->COD, (cAliasQry)->LOJA)
		If SA1->A1_PESSOA == "F"
			cCpf := SA1->A1_CGC 
			cTpPessoa := "1"
		ElseIf SA1->A1_PESSOA == "J" 
			cCgc := SA1->A1_CGC
			cTpPessoa := "2"
		EndIf	
		
		aGetEnd 	:= FisGetEnd( SA1->A1_END, SA1->A1_EST ) // função do fiscal q separa o endereço
		cPais 		:= SA1->A1_PAIS
		cEndereco	:= aGetEnd[1] 
		cNum 		:= Iif( !Empty( aGetEnd[2]) , aGetEnd[3], "SN" )
		cComplem	:= SA1->A1_COMPLEM
		cBairro		:= SA1->A1_BAIRRO
		cUF 		:= SA1->A1_EST
		cCEP 		:= SA1->A1_CEP
		cTel 		:= SA1->A1_TEL
		cNome		:= SA1->A1_NOME
		cDDD		:= SA1->A1_DDD
		cFax		:= SA1->A1_FAX
		cEmail		:= SA1->A1_EMAIL
		cInscr		:= SA1->A1_INSCR
		cSuframa	:= SA1->A1_SUFRAMA
		cDesport	:= ""
		If SA1->A1_EST == "EX"
			cCodMun := "99999"
		Else
			cCodMun := SA1->A1_COD_MUN
		EndIf		

		If Empty(SA1->A1_CODPAIS)
			cPais := ""
		Else
			cPais := padl(Alltrim(SA1->A1_CODPAIS),5,"0")
		EndIf
		cINDCPRB := ""
		If lAI0_INDPAA
			cExecPAA := Posicione("AI0",1, SA1->(A1_FILIAL + A1_COD + A1_LOJA), "AI0_INDPAA")
		EndIf	
		cExecPAA := Iif(cExecPAA == "1", "1", "0")
		
	EndIf

EndIf
	
	
	lGeraT003 := .T.
	If lIntTAF
	
		DbSelectArea("C1H")   
		C1H->(DbSetOrder(1))
		
		DbSelectArea("C07")   
		C07->(DbSetOrder(3))
		
		DbSelectArea("C08")   
		C08->(DbSetOrder(3))
		
		DbSelectArea("C09")   
		C09->(DbSetOrder(3))
		
		DbSelectArea("AIF")	
		cFilialTAF:= FTafGetFil( allTrim( cEmpAnt ) + allTrim( cFilAnt ) , {} , "C1H" )
		dbSelectArea(cAliasQry)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se no TAF o registro existe e não ha alteracoes. ³
		//³Caso exista e nao haja alteracoes nos campos,NAO geramos  ³
		//³o registro na TAFST1 para a integracao.                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If C1H->( MsSeek( cFilialTAF + PadR( cCodPart , TAMSX3("C1H_CODPAR")[1] ) ) )

			If  Alltrim(C1H->C1H_PPES)   == Alltrim(cTpPessoa)  .And. ;
				Alltrim(C1H->C1H_NOME)   == Alltrim(cNome)  .And. ;
				Alltrim(C1H->C1H_END)    == Alltrim(cEndereco)   .And. ;
				Alltrim(C1H->C1H_NUM)    == Alltrim(cNum)   .And. ;
				Alltrim(C1H->C1H_COMPL)  == Alltrim(cComplem) .And. ;
				Alltrim(C1H->C1H_BAIRRO) == Alltrim(cBairro).And. ;
				Alltrim(C1H->C1H_CEP)    == Alltrim(cCEP)   .And. ;
				Alltrim(C1H->C1H_DDD)    == Alltrim(cDDD)   .And. ;
				Alltrim(C1H->C1H_FONE)   == Alltrim(cTel)  .And. ;
				Alltrim(C1H->C1H_FAX)    == Alltrim(cFax)   .And. ;
				Alltrim(C1H->C1H_EMAIL)  == Alltrim(cEmail) .And. ;
				Alltrim(C1H->C1H_CNPJ)   == Alltrim(cCGC)  .And. ;
				Alltrim(C1H->C1H_CPF)    == Alltrim(cCPF)   .And. ;
				Alltrim(C1H->C1H_IE)     == Alltrim(cInscr)    .And. ;
				Alltrim(C1H->C1H_SUFRAM) == Alltrim(cSuframa) 
				
				If !Empty(cCodMun) .and. !Empty(C1H->C1H_CODMUN)
					If C07->( MsSeek( xFilial("C07") + C1H->C1H_CODMUN ) )
						If Alltrim(C07->C07_CODIGO) == Alltrim(cCodMun)
		   					lGeraT003 := .F.
		   				Else	
		   					lGeraT003 := .T.
						EndIf
					EndIf
				Else
					lGeraT003 := .T.
				EndIf
				
				If !lGeraT003 .and. !Empty(cPais) .and. !Empty(C1H->C1H_CODPAI)
					If C08->( MsSeek( xFilial("C08") + C1H->C1H_CODPAI ) )
						If Alltrim(C08->C08_CODIGO) == Alltrim( cPais )
							lGeraT003 := .F.
						EndIf
					EndIf
				Else
					lGeraT003 := .T.
				EndIf

				If !lGeraT003 .and. !Empty(cUF) .and. !Empty(C1H->C1H_UF)
					If C09->( MsSeek( xFilial("C09") + C1H->C1H_UF ) )
						If C09->C09_UF == cUF
							lGeraT003 := .F.
						EndIf
					EndIf
				Else
					lGeraT003 := .T.
				EndIf
				
				If !lGeraT003 .and. ( Alltrim(C1H->C1H_PAISEX) == Alltrim(cPaisEX) .AND. ;
					Alltrim(C1H->C1H_LOGEXT) == Alltrim(cEndEX)  .AND. ;
					Alltrim(C1H->C1H_NUMEXT) == Alltrim(cNumEx)  .AND. ;
					Alltrim(C1H->C1H_COMEXT) == Alltrim(cComplEX)  .AND. ;
					Alltrim(C1H->C1H_BAIEXT) == Alltrim(cBaiEX)  .AND. ;
					Alltrim(C1H->C1H_NMCEXT) == Alltrim(cMunEX)  .AND. ;
					Alltrim(C1H->C1H_CDPOSE) == Alltrim(cCepEX)  .AND. ;
					Alltrim(C1H->C1H_RELFON) == Alltrim(cRelFont) )
					lGeraT003 := .F.
				Else 
					lGeraT003 := .T.
				EndIf
				

            EndIf

      	EndIf
		
	EndIf
	        
	If lGeraT003
		
		aRegs := {}
		(cAliasQry)->( Aadd( aRegs, {  ;
		cReg,; 		// 001-TIPO REGISTRO
		cCodPart,;	// 002-CODIGO PARTIPANTE
		cNome,;		// 003-NOME
		cPais,;		// 004-COD_PAIS
		cCgc,;		// 005-CNPJ
		cCpf,;		// 006-CPF
		cInscr,;	// 007-IE
		cCodMun,;	// 008-COD_MUN
		cSuframa,;	// 009-SUFRAMA
		"",;		// 010-TP_LOGRA
		cEndereco,; // 011-ENDERECO
		cNum,; 		// 012-NUM
		cComplem,;	// 013-COMPLEM_END
		"",;		// 014-TP_BAIRRO
		cBairro,;	// 015-BAIRRO	
		cUF,;		// 016-UF
		cCEP,;		// 017-CEP
		cDDD,;		// 018-DDD
		cTel,;		// 019-FONE
		cDDD,;		// 020-DDD
		cFax,;		// 021-FAX
		cEmail,;	// 022-EMAIL
		DToS(dDataBase),; // 023-DT_INCLUSAO
		cTpPessoa,;	// 024-TP_PESSOA
		"",;		// 025-RAMO_ATIV
		"",;		// 026-COD_INST_ANP
		"",;		// 027-COD_ATIV
		cPaisEX,;	// 28-COD_PAIS_EXT
		cEndEX,;	// 29-LOGRAD_EXT
		cNumEx,;	// 30-NR_LOGRAD_EXT
		cComplEX,;	// 31-COMPLEM_EXT
		cBaiEX,;	// 32-BAIRRO_EXT
		cMunEX,;	// 33-NOME_CIDADE_EXT
		cCepEX,;	// 34-COD_POSTAL_EXT
		"",;		// 35-DT_LAUDO_MOLEST_GRAVE
		cRelFont,;	// 36-REL_FONTE_PAG_RESID_EXTERIOR
		"",;		// 37-INSCR_MUNICIPAL 
		"",;		// 38-SIMPLES_NACIONAL
		"",; 		//39-ENQUADRAMENTO
		"",; 		//40-OBSOLETO
		cINDCPRB,; 	//41-INDCPRB
		"",; 		//42-CODTRI
		cExecPAA,; 	//43-EXECPAA
		cDesport } ) ) //44-IND_ASSOC_DESPORT


		FConcTxt( aRegs, nHdlTxt )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTpSaida == "2"
			FConcST1()
		EndIf

	EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} FFinT154
Gera os registros do Layout FExpT154 de titulos a receber com INSS - Fatura/recibo 

@param nRecno - Caso queira exportar somente um recno em especifico
@return lRet Retorna .t. para final de execução

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------
//Função de exportação de INSS de contas a receber e a pagar 
Function FFinT154(nRecno, nCart, cAliasQry, oProcess, cCtrlT154, cRefNF )
Local lRet := .T.
Local cQuery := ""

Local aRegs		:= {}
Local cReg			:= "T154"
Local cNumTit	    := ""
Local cNumNF		:= ""
Local cPrefixo		:= ""
Local cSerie		:= ""
Local cTipoNF		:= ""
Local cParcela		:= ""
Local cContaAnlt	:= ""
Local cTpRepasse	:= ""
Local cTpServico	:= ""
Local nVlrBruto	:= 0
Local nVlrParc	:= 0
Local nVlrMat		:= 0
Local nVlrAlim	:= 0
Local nVlrTrans	:= 0
Local nVlrSub		:= 0
Local nVlrDedPr	:= 0
Local nVlrAdiPr	:= 0
Local nVlrBaseIN	:= 0
Local nVlrCP		:= 0
Local nVlrGilrat	:= 0
Local nVlrSenar	:= 0
Local nVlrRetenc:= 0



Local cTpProc	:= ""

Local nAPos15		:= 0
Local nAPos20		:= 0
Local nAPos25		:= 0
Local nVlrAdic := 0
Local cCodPart := ""
Local dDataEmis := CTOD("  /  /    ")
Local cHist		:= ""

Local aAreaSF2 := SF2->(GetArea())
Local cEspecie	:= ""
Local lCalcIssBx	:= IsIssBx("P")
Local lGera154	:= .T.
Local cCNO		:= ""
Local cTpInsc	:= ""
Local cIndProc	:= ""
Local aProcJud	:= {}
Local nI		:= 0

Default nRecno := 0
Default cCtrlT154 := '0'
Default cRefNF := ''

DbSelectArea("FKG")
FKG->(DBSetOrder(2)) //FKG_FILIAL+FKG_IDDOC+FKG_TPIMP

DbSelectArea("SFT")
SFT->(DBSetOrder(1)) //FT_FILIAL, FT_TIPOMOV, FT_SERIE, FT_NFISCAL, FT_CLIEFOR, FT_LOJA, FT_ITEM, FT_PRODUTO, R_E_C_N_O_, D_E_L_E_T_

DbSelectArea("CCF")
CCF->(DBSetOrder(1)) // CCF_FILIAL, CCF_NUMERO, CCF_TIPO, R_E_C_N_O_, D_E_L_E_T_

nVlrBruto  := 0
nVlrParc := 0
nVlrRetenc:= 0
cNumNF    := ""
cSerie     := ""
cTipoNF    := "" 		
nVlrCP     := 0
nVlrGilrat := 0
nVlrSenar  := 0
cEspecie := ""


nVlrMat		:= 0
nVlrAlim	:= 0
nVlrTrans	:= 0
nVlrDedPr	:= 0
nVlrAdiPr	:= 0
nVlrSub	:= 0


cTpProc	:= ""

nVlrAdic := 0
nAPos15  := 0
nAPos20  := 0
nAPos25  := 0 
	

DbSelectArea("FKG")
FKG->(DbSeek(xFilial("FKG") + (cAliasQry)->FK7_IDDOC + "INSS"))

While FKG->(!Eof()) .and. Alltrim(FKG->(FKG_FILIAL+FKG_IDDOC+FKG_TPIMP)) == xFilial("FKG") + (cAliasQry)->FK7_IDDOC + 'INSS'

	// APLICA 1 - BASE e DEDUÇÃO
	If FKG->FKG_APLICA == '1' .and. FKG->FKG_DEDACR == '1'
		If Alltrim(FKG->FKG_TPATRB) == '001' // MATERIAL
			nVlrMat += FKG->FKG_VALOR
		ElseIf Alltrim(FKG->FKG_TPATRB) == '002' // ALIMENTAÇAO
			nVlrAlim += FKG->FKG_VALOR
		ElseIf Alltrim(FKG->FKG_TPATRB) == '003' // TRANSPORTE
			nVlrTrans += FKG->FKG_VALOR
		EndIf
		
	
	ElseIf FKG->FKG_APLICA == '2' .and. FKG->FKG_DEDACR == '1'		//APLICA 2 - VALOR E DEDUCAO
	 	 	
	 	 If Alltrim(FKG->FKG_TPATRB) == '004' // Processo Judicial
	 	 
	 	 	If CCF->(DBSeek(xFilial("CCF") + padr(FKG->FKG_NUMPRO, nTamCCFNum) +  FKG->FKG_TPPROC)) 
	 	 		
	 	 		While CCF->(!Eof()) .and. CCF->(CCF_FILIAL + CCF_NUMERO + CCF_TIPO ) == xFilial("CCF") + padr(FKG->FKG_NUMPRO, nTamCCFNum) +  FKG->FKG_TPPROC
	 	 			If Empty(FKG->FKG_CODSUS) .or. Alltrim(CCF->CCF_INDSUS) == Alltrim(FKG->FKG_CODSUS) 
			 	 		If CCF->CCF_TRIB == '1' // Colocar tratamento para apsentadoria normal
			 	 		
			 	 			cTpProc := "1"
			 	 			cIndProc   := CCF->CCF_TIPO
					
			 	 			nVlrDedPr += FKG->FKG_VALOR
			 	 		
			 	 			AAdd(aProcJud,{cTpProc,cIndProc, FKG->FKG_VALOR, FKG->FKG_NUMPRO,'13', FKG->FKG_CODSUS}) // depois q decidir sobre o cod_SUSP incluir no array 
			 	 		ElseIf CCF->CCF_TRIB == '2' // Colocar tratamento para apsentadoria especial
				 		
			 	 			cTpProc := "2" 
				 			cIndProc   := 	CCF->CCF_TIPO
				 			
				 			nVlrAdiPr += 	FKG->FKG_VALOR
				 		
				 			AAdd(aProcJud,{cTpProc,cIndProc, FKG->FKG_VALOR,FKG->FKG_NUMPRO,'13', FKG->FKG_CODSUS}) // depois q decidir sobre o cod_SUSP incluir no array
				 		EndIf
			 		EndIf	
			 		CCF->(DBskip())
			 	EndDo	
			 	
			EndIf	
		 	
		 	
	 	 ElseIf Alltrim(FKG->FKG_TPATRB) == '005' // Subcontratada
	 	 	nVlrSub += FKG->FKG_VALOR	
	 	 EndIf
	EndIf
	
	If FKG->FKG_APLICA == '2' .and. FKG->FKG_DEDACR != '1' // Aplicacao por Valor e Acrescimo
		If Alltrim(FKG->FKG_TPATRB) == '007' //APOSENTADORIA ESPECIAL 15 ANOS                     
			If FKG->FKG_APLICA == '2'
				nAPos15 += FKG->FKG_BASECA
				nVlrAdic += FKG->FKG_VALOR
			EndIf
		ElseIf Alltrim(FKG->FKG_TPATRB) == '008' //APOSENTADORIA ESPECIAL 20 ANOS
			If FKG->FKG_APLICA == '2'
				nAPos20 += FKG->FKG_BASECA
				nVlrAdic += FKG->FKG_VALOR
			EndIf
		ElseIf Alltrim(FKG->FKG_TPATRB) == '009' //APOSENTADORIA ESPECIAL 25 ANOS                         
		 	If FKG->FKG_APLICA == '2'
		 		nAPos25 += FKG->FKG_BASECA
		 		nVlrAdic += FKG->FKG_VALOR
		 	EndIF 
		EndIf
	EndIf	
	
	FKG->( DBSkip() )
EndDo 	

If nCart == 1 // A PAGAR

	cPrefixo := (cAliasQry)->E2_PREFIXO
	
	cParcela := padr(Alltrim((cAliasQry)->E2_PARCELA), nTamE2Par)
	cCodPart := RetPartTAF("FOR", (cAliasQry)->COD, (cAliasQry)->LOJA)
	dDataEmis:= Iif(nTpEmData == 1, (cAliasQry)->E2_EMIS1,(cAliasQry)->E2_EMISSAO )
	cHist	 := (cAliasQry)->E2_HIST
	cContaAnlt := (cAliasQry)->E2_CONTAD
	cTpRepasse := (cAliasQry)->FKF_TPREPA
	cTpServico := If(!Empty((cAliasQry)->FKF_TPSERV), "1" + padl((cAliasQry)->FKF_TPSERV, 8 ,"0"), "")
	cTipoFat := "3" // 3-Titulo Avulso	2 - Desdobramento
	nVlrBruto := 0 
	If alltrim((cAliasQry)->E2_ORIGEM) $ "MATA461|MATA460|MATA103|MATA100"
		cNumNF	:= padr(Alltrim((cAliasQry)->E2_NUM), nTamFTDoc)
		cSerie	:= padr(Alltrim((cAliasQry)->E2_PREFIXO), nTamFTSer)
		If SFT->(DBseek(xFilial("SFT") + "E" +  cSerie + cNumNF + (cAliasQry)->COD + (cAliasQry)->LOJA ) )
		
			cEspecie := AModNot( SFT->FT_ESPECIE )
                
			//Tratamento para NFS
            If Empty(cEspecie) .And. AllTrim(SFT->FT_ESPECIE) $ "NFS/RPS"
            	cEspecie := "01"
            EndIf
			
			cTipoFat := "1" // Titulo oriundo de nota
			cNumNF 	:= padr(Alltrim(cNumNF), nTamE1Num)
			dDataEmis := SFT->FT_EMISSAO
			If cRefNF <> cNumNF+cSerie 
				cRefNF := cNumNF+cSerie
				cCtrlT154 := '0'
			EndIf
			
			cCtrlT154 := IF(cCtrlT154 == '0','1',cCtrlT154)
			cNumTit  := Alltrim((cAliasQry)->E2_NUM)
			nVlrBruto := 0
			While SFT->(!Eof()) .and. SFT->(FT_FILIAL+FT_TIPOMOV+FT_SERIE+FT_NFISCAL+FT_CLIEFOR+FT_LOJA) ==  (xFilial("SFT") + "E" +  cSerie + cNumNF + (cAliasQry)->COD + (cAliasQry)->LOJA)
				nVlrBruto += SFT->FT_VALCONT
				SFT->(DBSkip())
			EndDo
		Else
			If EMPTY(cTpServico) .AND. EMPTY(cTpRepasse)
				lGera154 := .F.
			EndIf
			cNumNF := ""
			cSerie  := ""		
			cEspecie := "" 
			cCtrlT154 := '0'
			cNumTit  := Alltrim((cAliasQry)->E2_NUM) + Iif(!Empty(cParcela), "-" + cParcela, "" )
		EndIf
	Else	
		cCtrlT154 := '1'
		cRefNF := ''
		cNumTit  := Alltrim((cAliasQry)->E2_NUM) + Iif(!Empty(cParcela), "-" + cParcela, "" )
	EndIf	
	
	
	nVlrBaseIN := (cAliasQry)->E2_BASEINS - nVlrMat - nVlrAlim - nVlrTrans
	
	nVlrParc := (cAliasQry)->(E2_VALOR + E2_INSS + (If( (cAliasQry)->A2_CALCIRF == "2" ,0,E2_IRRF))+;
				If(!lCalcIssBx,E2_ISS,0) + E2_SEST + If(_lPCCBaixa,0,E2_PIS+E2_COFINS+E2_CSLL))
	
	If Empty(cNumNF)
		nVlrBruto := nVlrParc
	EndIf
	
Else // A RECEBER

	cPrefixo := (cAliasQry)->E1_PREFIXO
	
	cParcela := padr(Alltrim((cAliasQry)->E1_PARCELA), nTamE1Par)
	cCodPart := RetPartTAF("CLI", (cAliasQry)->COD, (cAliasQry)->LOJA)
	dDataEmis:= Iif(nTpEmData == 1, (cAliasQry)->E1_EMIS1,(cAliasQry)->E1_EMISSAO )
	cHist	 := (cAliasQry)->E1_HIST
	cContaAnlt := (cAliasQry)->E1_CONTA
	cTpRepasse := (cAliasQry)->FKF_TPREPA
	cTpServico := If(!Empty((cAliasQry)->FKF_TPSERV), "1" + padl((cAliasQry)->FKF_TPSERV, 8 ,"0"), "")
	cTipoFat := "3" // 3-Titulo Avulso	2 - Desdobramento
	nVlrBruto := 0 
	If alltrim((cAliasQry)->E1_ORIGEM) $ "MATA461|MATA460|MATA103|MATA100"
		cNumNF	:= padr(Alltrim((cAliasQry)->E1_NUM), nTamFTDoc)
		cSerie		:= padr(Alltrim((cAliasQry)->E1_SERIE), nTamFTSer)
		If SFT->(DBseek(xFilial("SFT") + "S" +  cSerie + cNumNF + (cAliasQry)->COD + (cAliasQry)->LOJA ) )

			cEspecie := AModNot( SFT->FT_ESPECIE )
                
			//Tratamento para NFS
            If Empty(cEspecie) .And. AllTrim(SFT->FT_ESPECIE) $ "NFS/RPS"
            	cEspecie := "01"
            EndIf

			cTipoFat := "1" // Titulo oriundo de nota
			cNumNF 	:= padr(Alltrim(cNumNF), nTamE1Num)
			dDataEmis := SFT->FT_EMISSAO
			If cRefNF <> cNumNF+cSerie 
				cRefNF := cNumNF+cSerie
				cCtrlT154 := '0'
			EndIf
			
			cCtrlT154 := IF(cCtrlT154 == '0','1',cCtrlT154)
			cNumTit  := Alltrim((cAliasQry)->E1_NUM)
			nVlrBruto := 0
			While SFT->(!Eof()) .and. SFT->(FT_FILIAL+FT_TIPOMOV+FT_SERIE+FT_NFISCAL+FT_CLIEFOR+FT_LOJA) ==  (xFilial("SFT") + "S" +  cSerie + cNumNF + (cAliasQry)->COD + (cAliasQry)->LOJA)
				nVlrBruto += SFT->FT_VALCONT
				SFT->(DBSkip())
			EndDo
			
		Else
			If EMPTY(cTpServico) .AND. EMPTY(cTpRepasse)
				lGera154 := .F.
			EndIf
			cNumNF := ""
			cSerie  := ""		
			cEspecie := "" 
			cCtrlT154 := '0'
			cNumTit  := Alltrim((cAliasQry)->E1_NUM) + Iif(!Empty(cParcela), "-" + cParcela, "" )
		EndIf
	Else	
		cCtrlT154 := '1'
		cRefNF := ''
		cNumTit  := Alltrim((cAliasQry)->E1_NUM) + Iif(!Empty(cParcela), "-" + cParcela, "" )
	EndIf	
	
	
	nVlrBaseIN := (cAliasQry)->E1_BASEINS - nVlrMat - nVlrAlim - nVlrTrans
	
	nVlrParc := (cAliasQry)->E1_VALOR
	If Empty(cNumNF)
		nVlrBruto := nVlrParc
	EndIf
	

EndIf

nVlrRetenc := (cAliasQry)->FKF_ORIINS


If !Empty((cAliasQry)->FKF_CNO)
	DbSelectArea("SON")
	SON->(DBSetOrder(1)) //ON_FILIAL, ON_CODIGO, R_E_C_N_O_, D_E_L_E_T_
	If SON->(DBSeek(xFilial("SON") + (cAliasQry)->FKF_CNO ))
		cCNO := Alltrim(SON->ON_CNO)
		cTpInsc := Alltrim(SON->ON_TPINSCR)
	EndIf
EndIf

If lGera154 .AND. cCtrlT154 == '1'
	aRegs := {}
	cReg         := "T154"
	Aadd( aRegs, {  ;
	cReg,; 					//01-TIPO REGISTRO
	cNumTit,;				//02-NUMERO
	cPrefixo,; 				//03-SERIE
	cCodPart ,; 			//04-COD_PARTICIPANTE
	dDataEmis,; 			//05-EMISSAO
	Iif(nCart==1, "0","1"),;					//06-NATUREZ 0-PAGAR 1-RECEBER
	cHist,; 				//07-OBSERVACAO
	cEspecie,;				//08-CODMOD_DOC
	cNumNF,; 				//09-NUM_DOC
	cSerie,; 				//10-SER_DOC
	"",;					//11-SUBSER_DOC
	nVlrBruto,	;			//12-VLR_BRUTO
	"",;					//13-TP_PROC_RET_PRIN_N_EFET_INSS-obsoleto
	"",;					//14-NR_PROC_RET_PRIN_N_EFET_INSS-obsoleto
	"",;					//15-TP_PROC_RET_ADC_N_EFET_INSS-obsoleto
	"",;					//16-NR_PROC_RET_ADC_N_EFET_INSS-obsoleto
	"",;					//17-COD_CONT_ANAL-obsoleto
	"",;					//18-TP_REPASSE-obsoleto
	"",;					//19-TP_PROC_COMERC_RURAL-obsoleto
	"",;					//20-NR_PROC_COMERC_RURAL-obsoleto
	0,;						//21-VLR_CP-obsoleto
	0,;						//22-VLR_GILRAT-obsoleto
	0,;						//23-VLR_SENAR-obsoleto
	0,;						//24-VLR_CP_SUSP-obsoleto
	0,;						//25-VLR_RAT_SUSP-obsoleto
	0,;						//26-VLR_SENAR_SUSP-obsoleto
	0,;						//27-VLR_PREV_PRIVADA-obsoleto
	0,;						//28-VLR_FAPI-obsoleto
	0,;						//29-VLR_FUNPRESP-obsoleto
	0,;						//30-VLR_PENSAO_ALI-obsoleto
	"",;					//31-TP_PROC_RRA-obsoleto
	"",;					//32-NUM_PROC_RRA-obsoleto
	"",;					//33-NAT_RRA-obsoleto
	0,;						//34-QTD_MESES_RRA-obsoleto
	"",;					//35-NUM_PROC_DM-obsoleto
	"",;					//36-IND_ORIG_REC-obsoleto
	"",;					//37-CNPJ_ORI_REC_DM-obsoleto
	cTipoFat,;				//38-TIPO_RECIBO_FATURA
	"",;					//39-COD_SERV_MUN - 
	"",;					//40-LOC_PRESTACAO 
	"",;					//41-OBSOLETO
	"",;					//42-OBSOLETO
	"",;					//43-TIPDOC	
	cCNO,;					//44-NR_INSC_ESTAB
	cTpInsc})				//45-TP_INSCRICAO		
	
	
	FConcTxt( aRegs, nHdlTxt)
	cCtrlT154 := '2'

	If (!EMPTY(cTpServico) .OR. !EMPTY(cTpRepasse))  .AND. lGerT154AA
		If oProcess <> Nil	
			oProcess:IncRegua2( STR0003 + STR0013 ) //"Gerando Registro " "T154AA-Tipo de Serviço..."
		EndIf
	
		aRegs := {}
		cReg         := "T154AA"
		
		If !Empty(cTpServico)
			Aadd( aRegs, {  ;
			cReg,; 					//01-TIPO REGISTRO
			cTpServico,;			//02-TIP_SERV
			nVlrBaseIN,; 			//03-VLR_BASE_CALCULO_INSS
			nVlrRetenc, ; 			//04-VALOR_TRIBUTO_INSS
			nVlrSub,; 				//05-VLR_RET_SERV_SUBCONTRAT_INSS
			nVlrDedPr,;				//06-VLR_RET_PRIN_N_EFET_INSS
			nAPos15,; 				//07-VLR_SER_15_ANOS
			nAPos20,;				//08-VLR_SER_20_ANOS
			nAPos25,; 				//09-VLR_SER_25_ANOS
			nVlrAdic,; 				//10-VLR_ADICIONAL
			nVlrAdiPr,;				//11-VLR_RET_ADV_N_EFET_INSS
			cTpRepasse,	;					//12-TPREPASSE
			IIf(!Empty(cTpRepasse), Posicione("SX5",1,xFilial("SX5") + "0G" + cTpRepasse, "X5_DESCRI"),""),;					//13-DESCRECURSO
			IIf(!Empty(cTpRepasse),nVlrBruto,0),;						//14-VLRBRUTO
			IIf(!Empty(cTpRepasse),nVlrRetenc,0);						//15-VLRRETAPUR
			})
			
		EndIf
		FConcTxt( aRegs, nHdlTxt)
	EndIf
	
	For ni := 1 to Len(aProcJud)
		
		aRegs := {}
		cReg         := "T154AF" // Indicativo de Suspensão por processo judicial/administrativo
		Aadd( aRegs, {  ;
		cReg,; 						//01-TIPO REGISTRO
		aProcJud[ni][1] ,;			//02-TP_PROC
		aProcJud[ni][4],; 			//03-NUM_PROC
		aProcJud[ni][2],; 			//04-IND_PROC
		aProcJud[ni][6],; 			//05-COD_SUS
		aProcJud[ni][3],;			//06-VAL_SUS
		aProcJud[ni][5]; 			//07-COD_TRIB
		})	
		FConcTxt( aRegs, nHdlTxt)
	Next ni
	
	
EndIf	// lGera154 

If cCtrlT154 <> '0' 
	// Gera o registro T154AB: Parcelas da fatura/recibo - 
	// Para titulo avulso será 1 para 1
	If oProcess <> Nil	
		oProcess:IncRegua2( STR0003 + STR0014 ) //"Gerando Registro " "T154AB-Parcelas da fatura/recibo..."
	EndIf
	
	aRegs := {}
	cReg         := "T154AB"
	Aadd( aRegs, {  ;
	cReg,; 						//01-TIPO REGISTRO
	Iif(Empty(cParcela),"1",cParcela) ,;			//02-NUM_PARC
	nVlrParc}) 				//03-VLR_PARC
	
	//gera log
	F989Addlog(cFilAnt,Iif(nCart==1, "P","R"),cPrefixo,Iif(nCart==1, (cAliasQry)->E2_NUM,(cAliasQry)->E1_NUM),cParcela,Iif(nCart==1, (cAliasQry)->E2_TIPO,(cAliasQry)->E1_TIPO),;
	(cAliasQry)->COD,(cAliasQry)->LOJA,dDataEmis,cTpServico,cTpRepasse, nVlrParc, nVlrBaseIN, nVlrRetenc, nVlrMat+nVlrAlim+nVlrTrans+nVlrSub,nVlrDedPr)
	
	FConcTxt( aRegs, nHdlTxt)
EndIf

If (lGerT154AD .OR. lGerT154AC ).and. nCart == 1
	If oProcess <> Nil	
		oProcess:IncRegua2( STR0003 + STR0015 ) //"Gerando Registro " "T154-Titulos a pagar..."
	EndIf
	//Exportação INSS contas a pagar 
	// Registro 2020-2040
	lRet := FExpT154CP(nRecno, nCart, cAliasQry,oProcess )
EndIf


RestArea(aAreaSF2)
Return lRet



//-------------------------------------------------------------------
/*/{Protheus.doc} FExpT154AC 
Gera os registros do Layout T154AC,T154AD de baixas a pagar com IR e PCC - Pagamentos

@param nRecno - Caso queira exportar somente um recno em especifico
@return lRet Retorna .t. para final de execução

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------
//Função de exportação de pagamentos do contas a pagar com IR e PCC
Function FExpT154CP(nRecno, nCart, cAliasQry,oProcess )
Local cQuery     := ""
Local cAliasBx  := GetNextAlias()
Local lRet       := .T.
Local aAreaSE2   := SE2->(GetArea())
Local aAreaSA2   := SA2->(GetArea())
Local cRegAC     := "T154AC"
Local aRegsAC    := {}
Local aRegsAD    := {}
Local cRegAD     := "T154AD"
Local lCalcIssBx := IsIssBx("P")

Local lJurMulDes := (SuperGetMv("MV_IMPBAIX",.t.,"2") == "1")  //1-Considera juros, multas, desconto 2 - Não considera
Local lLiquido	:= SuperGetMv("MV_BP10925",.T.,"1") == "2" //1- Valor bruto da baixa parcial / 2- Valor da baixa parcial menos os impostos
Local lIRBaixa   := .F.
Local nValorBx   := 0
Local cTitPai    := ""
Local cLojUniao  := Replicate("0",Len(SA2->A2_LOJA))
Local cForUniao  := padr(GetMv("MV_UNIAO"),Len(SA2->A2_COD))
Local cNatPis    := GetMv("MV_PISNAT",.F.,"PIS")
Local cNatCof    := GetMv("MV_COFINS",.F.,"COF")
Local cNatCsl    := GetMv("MV_CSLL",.F.,"CSL")
Local cNatIrf    := &(GetMv("MV_IRF"))
Local cNaturs    := ""	
Local lF241Nat   := ExistBlock("F241NAT")
Local cQryImp    := ""
Local nValorbase := 0
Local cIdDoc     := ""
Local nPropBx    := 0
Local nBaseImp   := 0
Local nPropImp   := 0
Local nAcumPis:=0
Local nAcumCsl:=0
Local nAcumCof:=0
Local nAcumIrf:=0


Default nRecno := 0

SA2->(	DbSetOrder(1) )
If SA2->( MsSeek(xFilial("SA2")+cForUniao+cLojUniao))
	cForUniao	:= SA2->A2_COD
	cLojUniao	:= SA2->A2_LOJA
EndIf


	//Busca os pagamentos de titulos NF, desconsidera a compensação
	cQuery := "SELECT SE5.E5_VALOR, SE5.E5_VLJUROS, SE5.E5_VLMULTA, SE5.E5_VLCORRE, SE5.E5_VLDESCO,SE5.E5_SEQ,"
	cQuery += "SE5.E5_VRETISS, SE5.E5_VRETIRF,SE5.E5_VRETPIS, SE5.E5_VRETCOF , SE5.E5_VRETCSL, SE5.E5_DATA, "
	cQuery += "(SELECT MAX(A.E5_SEQ) SEQMAX"
	cQuery += " FROM " + RetSqlName("SE5") +" A "
	cQuery += " WHERE A.E5_FILIAL = SE5.E5_FILIAL AND"
	cQuery += " A.E5_RECPAG = 'P' AND "
	cQuery += " A.E5_SITUACA != 'C' AND "
	cQuery += " A.D_E_L_E_T_ = ' ' AND "
	cQuery += " A.E5_PREFIXO =  SE5.E5_PREFIXO  AND"
	cQuery += " A.E5_NUMERO  =  SE5.E5_NUMERO AND"
	cQuery += " A.E5_PARCELA =  SE5.E5_PARCELA AND"
	cQuery += " A.E5_TIPO =  SE5.E5_TIPO  AND"
	cQuery += " A.E5_CLIFOR = SE5.E5_CLIFOR AND"
	cQuery += " A.E5_LOJA =  SE5.E5_LOJA "
	cQuery += " )SEQMAX "
	cQuery += "FROM " + RetSqlName("SE5")+" SE5 "
	cQuery += "WHERE "
	cQuery += " SE5.E5_FILIAL = '" + xFilial("SE5") + "'"
	cQuery += " AND SE5.E5_FILORIG = '" + cFilAnt + "'"
	cQuery += " AND SE5.E5_RECPAG = 'P' "
	cQuery += " AND SE5.E5_TIPODOC NOT IN ('DC','D2','JR','J2','TL','MT','M2','CM','C2','TR','TE','E2','CH','ES','PA') "
	cQuery += " AND SE5.E5_SITUACA NOT IN ('C','E','X')"
	cQuery += " AND SE5.E5_PREFIXO= '" + (cAliasQry)->E2_PREFIXO + "' "
	cQuery += " AND SE5.E5_NUMERO='" + (cAliasQry)->E2_NUM + "' "
	cQuery += " AND SE5.E5_PARCELA='" + (cAliasQry)->E2_PARCELA + "' "
	cQuery += " AND SE5.E5_TIPO= '" + (cAliasQry)->E2_TIPO + "' "
	cQuery += " AND SE5.E5_CLIFOR='" + (cAliasQry)->COD + "' "
	cQuery += " AND SE5.E5_LOJA='" + (cAliasQry)->LOJA + "' "
	cQuery += " AND SE5.D_E_L_E_T_ = ' ' "

	If !Empty(dDataPgDe) .And. !Empty(dDataPgAte) 
		If nTpPgData == 3 // baixa  		
			cQuery += "AND SE5.E5_DATA >= '" + Dtos(dDataPgDe ) + "' AND SE5.E5_DATA <= '" + Dtos(dDataPgAte) + "' "
		ElseIf nTpPgData == 1
			cQuery += "AND SE2.E2_VENCREA >= '" + Dtos(dDataPgDe ) + "' AND SE2.E2_VENCREA <= '" + Dtos(dDataPgAte) + "' "
		ElseIf nTppgData == 2
			cQuery += "AND SE2.E2_VENCTO >= '" + Dtos(dDataPgDe ) + "' AND SE2.E2_VENCTO <= '" + Dtos(dDataPgAte) + "' "
		EndIf	
	EndIf
	
	//Não considera faturas, liquidações e devoluções, compensações
	cQuery += " AND SE5.E5_MOTBX NOT IN ('FAT','LIQ','DEV', 'CMP') " 
	cQuery += " AND NOT EXISTS ( " 
	cQuery += "SELECT A.E5_NUMERO " 
	cQuery += "FROM "+RetSqlName("SE5")+" A " 
	cQuery += "WHERE A.E5_FILIAL = '"+xFilial("SE5")+"' AND " 
	cQuery += "A.E5_PREFIXO=SE5.E5_PREFIXO AND " 
	cQuery += "A.E5_NUMERO=SE5.E5_NUMERO AND " 
	cQuery += "A.E5_PARCELA=SE5.E5_PARCELA AND " 
	cQuery += "A.E5_TIPO=SE5.E5_TIPO AND " 
	cQuery += "A.E5_CLIFOR=SE5.E5_CLIFOR AND " 
	cQuery += "A.E5_LOJA=SE5.E5_LOJA AND " 
	cQuery += "A.E5_SEQ=SE5.E5_SEQ AND " 
	cQuery += "A.E5_TIPODOC='ES' AND " 
	cQuery += "A.E5_RECPAG<>'P' AND " 
	cQuery += "A.D_E_L_E_T_<>'*')"
	
	// seta a ordem de acordo com a opcao do usuario
	cQuery += " ORDER BY SE5.E5_PREFIXO,SE5.E5_NUMERO,SE5.E5_PARCELA,SE5.E5_TIPO,SE5.E5_CLIFOR,SE5.E5_LOJA, SE5.E5_SEQ "
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasBx, .F., .T.)
	
	While (cAliasBx)->(!Eof())
	
		lIRBaixa :=  (cAliasQry)->A2_CALCIRF == "2"
		
		nValorbase := 0
		nValorBx := 0
		//RECOMPOE VALOR DA BAIXA
		If ((cAliasBx)->E5_SEQ == (cAliasBx)->SEQMAX .and. (cAliasQry)->E2_SALDO == 0)  .or. lLiquido// se for a ultima baixa
	
			If ((cAliasBx)->E5_SEQ == (cAliasBx)->SEQMAX .and. (cAliasQry)->E2_SALDO == 0) 
				nValorBx :=(cAliasBx)->(E5_VALOR) + ;
					If(lIRBaixa, (cAliasBx)->E5_VRETIRF,(cAliasQry)->E2_IRRF)+If(_lPCCBaixa,(cAliasBx)->(E5_VRETPIS+E5_VRETCOF+E5_VRETCSL),(cAliasQry)->(E2_PIS+E2_COFINS+E2_CSLL )) +;
					If(!lCalcIssBx,(cAliasBx)->E5_VRETISS,(cAliasQry)->E2_ISS) + (cAliasQry)->E2_INSS
			Else
				nValorBx :=(cAliasBx)->(E5_VALOR) + ;
					If(lIRBaixa, (cAliasBx)->E5_VRETIRF,0)+If(_lPCCBaixa,(cAliasBx)->(E5_VRETPIS+E5_VRETCOF+E5_VRETCSL),0) +;
					If(!lCalcIssBx,(cAliasBx)->E5_VRETISS,0)

			EndIf		
		
			If lJurMulDes
					
				nValorbase := nValorBx
			Else
				nValorbase := nValorBx - (cAliasBx)->E5_VLJUROS - (cAliasBx)->E5_VLMULTA + (cAliasBx)->E5_VLDESCO
			EndIf	 		
		Else // baixa parcial
			
				nValorBx := (cAliasBx)->E5_VALOR
				If lJurMulDes
					nValorbase := (cAliasBx)->(E5_VALOR)+ ;
					If(lIRBaixa, (cAliasBx)->E5_VRETIRF,0)+If(_lPCCBaixa,(cAliasBx)->(E5_VRETPIS+E5_VRETCOF+E5_VRETCSL),0) +;
					If(!lCalcIssBx,(cAliasBx)->E5_VRETISS,0)
	
				Else	
					nValorbase := (cAliasBx)->(E5_VALOR - E5_VLJUROS - E5_VLMULTA + E5_VLDESCO)+ ;
					If(lIRBaixa, (cAliasBx)->E5_VRETIRF,0)+If(_lPCCBaixa,(cAliasBx)->(E5_VRETPIS+E5_VRETCOF+E5_VRETCSL),0) +;
					If(!lCalcIssBx,(cAliasBx)->E5_VRETISS,0)
				EndIf	
				
		EndIf			
						
		//*******INICIO REGISTRO 154 - BAIXAS 					
		If nTpPgData == 3 // baixa  		
			dDataPg := (cAliasBx)->E5_DATA 
		ElseIf nTpPgData == 1
			dDataPg := (cAliasQry)->E2_VENCREA
		ElseIf nTpPgData == 2
			dDataPg := (cAliasQry)->E2_VENCTO
		EndIf
			
		//envia o registro de pagamentos do titulo	
		aRegsAC := {}
		cRegAC         := "T154AC"
		Aadd( aRegsAC, {  ;
		cRegAC,; 				// TIPO REGISTRO
		dDataPg,;				//DT_PGTO
		nValorBx;				//VLR_PARC
		})
			
		FConcTxt( aRegsAC, nHdlTxt)
		
		//*******FIM REGISTRO 154 - BAIXAS 
		
		//*******INICIO REGISTRO T154AD -TRIBUTOS GERADOS NA BAIXA 
		If lGerT154AD
			cNaturs := ""
			cNaturs += cNatPis+"|"+cNatCof+"|"+cNatCsl+"|"
			cNaturs += cNatIrf+"|"
		
			//Ponto de entrada onde serao retornados os codigos de natureza utilizados
			//alternativamente pára os titulos de Pis, Cofins e Csll
			If lF241Nat
				cNaturs += ExecBlock("F241NAT",.F.,.F.)
			Endif
			cNaturs := StrTran(cNaturs,"/","|")
		
		
			// Localiza os impostos gerados nesta baixa ou na emissao
			
			cTitPai := (cAliasQry)->E2_PREFIXO+(cAliasQry)->E2_NUM+(cAliasQry)->E2_PARCELA+(cAliasQry)->E2_TIPO+(cAliasQry)->COD+(cAliasQry)->E2_LOJA
			cQryImp := " SELECT E2_NATUREZ,E2_VALOR,E2_CODRET, E2_SEQBX  FROM " + RetSqlName("SE2")
			cQryImp += " WHERE " 
			cQryImp += " E2_FILIAL = '" + xFilial("SE2") +"' "
			cQryImp += " AND E2_PREFIXO = '" + (cAliasQry)->E2_PREFIXO + "' "
			cQryImp += " AND E2_NUM = '" + (cAliasQry)->E2_NUM + "' "
			cQryImp += " AND E2_TITPAI = '" + cTitPai + "' "
			cQryImp += " AND E2_TIPO IN " + FormatIn(MVTAXA+"|"+MVTXA+"|","|") 
			cQryImp += " AND E2_NATUREZ IN " + FormatIn(cNaturs,"|") 
			cQryImp += " AND E2_FORNECE = '" + cForUniao + "' "
			cQryImp += " AND E2_LOJA = '" + cLojUniao + "' "
			cQryImp += " AND (E2_SEQBX = '" + (cAliasBx)->E5_SEQ + "' OR  E2_SEQBX = ' ' )"
			cQryImp += " AND E2_DIRF IN ('1','S') "
			cQryImp += " AND E2_CODRET != ' '  " 
			cQryImp += " AND D_E_L_E_T_ = ' '  "
				
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQryImp), "IMPBXA", .F., .T.)

			nPropBx := 0
			nBaseImp:= 0
			nPropImp:=0				
			While IMPBXA->(!Eof())
				cCodTrib := ""
				Do Case
					Case Alltrim(IMPBXA->E2_NATUREZ) $ cNatPis
						cCodTrib := "06" 
						nBaseImp := SE2->E2_BASEPIS
					Case Alltrim(IMPBXA->E2_NATUREZ) $ cNatCof
						cCodTrib := "07"
						nBaseImp := SE2->E2_BASECOF
					Case Alltrim(IMPBXA->E2_NATUREZ) $ cNatCsl
						cCodTrib := "18"
						nBaseImp := SE2->E2_BASECSL
					Case Alltrim(IMPBXA->E2_NATUREZ) $ cNatIrf
						cCodTrib := "12"
						nBaseImp := SE2->E2_BASEIRF
				EndCase
				If !Empty(IMPBXA->E2_SEQBX) 
					//imposto gerado nesta baixa
					If !Empty(cCodTrib)
						//envia o registro de impostos retidos
						aRegsAD := {}
						cRegAD         := "T154AD"
						IMPBXA->( Aadd( aRegsAD, {  ;
							cRegAD,; 				// TIPO REGISTRO
							cCodTrib,;				// TRIBUTO Ver codigo correspondente do imposto no TAF
							E2_CODRET,;			// COD_PAGTO
							nValorbase,;			//BASE_CALCULO
							E2_VALOR}))			//VLR_TRIBUTO
						
						FConcTxt( aRegsAD, nHdlTxt)
					EndIf
				Else
					// imposto gerado na emissao
					//aplica proporção do valor baixado					
					nPropBx := Round((nValorbase * 100 ),2)/ nBaseImp
					nPropImp := Round((IMPBXA->E2_VALOR * nPropBx),2) / 100

					If (cAliasBx)->E5_SEQ == (cAliasBx)->SEQMAX .and. (cAliasQry)->E2_SALDO == 0//ultima baixa
						Do Case
							Case Alltrim(IMPBXA->E2_NATUREZ) $ cNatPis
								nPropImp := SE2->E2_PIS - nAcumPis
							Case Alltrim(IMPBXA->E2_NATUREZ) $ cNatCof
								nPropImp := SE2->E2_COFINS - nAcumCof
							Case Alltrim(IMPBXA->E2_NATUREZ) $ cNatCsl
								nPropImp := SE2->E2_CSLL - nAcumCsl
							Case Alltrim(IMPBXA->E2_NATUREZ) $ cNatIrf
								nPropImp := SE2->E2_IRRF - nAcumIrf
						EndCase
					Else
						Do Case
							Case Alltrim(IMPBXA->E2_NATUREZ) $ cNatPis
								nAcumPis += nPropImp												
							Case Alltrim(IMPBXA->E2_NATUREZ) $ cNatCof
								nAcumCof += nPropImp
							Case Alltrim(IMPBXA->E2_NATUREZ) $ cNatCsl
								nAcumCsl += nPropImp							
							Case Alltrim(IMPBXA->E2_NATUREZ) $ cNatIrf
								nAcumIrf += nPropImp
						EndCase
					EndIf
					If !Empty(cCodTrib)
						//envia o registro de impostos retidos
						aRegsAD := {}
						cRegAD         := "T154AD"
						IMPBXA->( Aadd( aRegsAD, {  ;
							cRegAD,; 				// TIPO REGISTRO
							cCodTrib,;				// TRIBUTO Ver codigo correspondente do imposto no TAF
							E2_CODRET,;			// COD_PAGTO
							nValorbase,;			//BASE_CALCULO
							nPropImp}))			//VLR_TRIBUTO
							
						FConcTxt( aRegsAD, nHdlTxt)
					EndIf	
				
				EndIf		
				IMPBXA->( DBSkip() )
			EndDo
		
			IMPBXA->(DBCloseArea())
			
		EndIf
		//*******FIM REGISTRO 154AB -TRIBUTOS GERADOS NA BAIXA	
			
			
		(cAliasBx)->(DbSkip())
	EndDo
	(cAliasBx)->(DBCloseArea())


RestArea(aAreaSA2)
RestArea(aAreaSE2)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FExpT999 
Gera os registros do Layout T999 de exclusao de registro pai no TAF.
Este é utilizado somente se houver exclusao do titulo a pagar/receber.

@param nRecno - Caso queira exportar somente um recno em especifico
@param nCarteira - 1 para carteira a pagar , 2 para a receber 

@return lRet Retorna .t. para final de execução

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------
Function FExpT999(nRecno, nCarteira, cLayout)
Local cChave	:= ""
Local cReg 	:= "T999"
Local aRegs	:= {}
Local lOpenST1 := .T.

Private cTpSaida := "2" // utilizado na FConcTxt para definir se integração será banco a banco ou txt
Private lGeraST2TAF := .F.
Private aDadosST1 := {} //utilizado pelas funcoes do TAF na gravacao dos dados na ST1
Private cInc := "000001" // utilizado pela funcao do taf

Default nRecno := 0
Default nCarteira := 1
Default cLayout := "T154"

If Select("TAFST1") == 0
	dbUseArea( .T.,"TOPCONN","TAFST1","TAFST1",.T.,.F.) //Abre Exclusivo
	
	lOpenST1 := Select("TAFST1") > 0
	
	If !lOpenST1
		Help(" ",1,"EXCLTAFST1",, STR0001,1,0) //" Não foi encontrada e/ou não foi possivel a abertura Exclusiva da tabela TAFST1 no mesmo Ambiente de ERP!"
		Return .F.
	Endif
EndIf

If nCarteira == 1 // Pagar
	SE2->(DbGoto(nRecno))
	If cLayout == "T154"
	
		cChave := cLayout+"|" +;//REGISTRO
			SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA) +"|"+;//NUMERO
			RetPartTAF("FOR", SE2->E2_FORNECE, SE2->E2_LOJA) +"|" +; //COD_PARTICIPANTE
			"1"			//NATUREZ 1-PAGAR 2-RECEBER
	EndIf


Else //Receber
	SE1->(DbGoto(nRecno))
	If cLayout == "T154"
	
		cChave := cLayout+"|" +;//REGISTRO
			SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA +"|"+;//NUMERO
			RetPartTAF("CLI", SE1->E1_CLIENTE, SE1->E1_LOJA) +"|" +; //COD_PARTICIPANTE
			"2"			//NATUREZ 1-PAGAR 2-RECEBER
	EndIf
EndIf

F987Incl(cReg, cChave)
 
Aadd( aRegs, {  ;
		cReg,; 				// TIPO REGISTRO
		cChave})				// Chave
							
FConcTxt( aRegs)

FConcST1()

If lOpenST1
	TAFST1->(DbCloseArea())
EndIf	


Return .T.


//-------------------------------------------------------------------
/*/{Protheus.doc} CriaArqTMP() 
Cria o arquivo de trabalho para armazenar os registros enviados ao TAF para relatorio

@param cAliasTRB,caracter, alias da tabela temporaria

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------

Static Function CriaArqTMP(cAliasTRB)
Local aCampos := {}
Local aCamposPg := {}

If _oFINA989T == Nil
	// TRB de titulos	
	aCampos :=	{}
	cAliasTRB := GetNextAlias() // alias da tabela temporaria
	aAdd (aCampos, {"FILIAL"	,	"C",	nTamFil						,	0})
	aAdd (aCampos, {"RECPAG"	,	"C",	01							,	0})
	aAdd (aCampos, {"PREFIXO"	,	"C",	Max(nTamE2Pref,nTamE1Pref) 	,	0})
	aAdd (aCampos, {"NUMERO"	,	"C",	Max(nTamE1Num,nTamE2Num)	,	0})
	aAdd (aCampos, {"PARCELA"	,	"C",	Max(nTamE1Par,nTamE2Par)	,	0})
	aAdd (aCampos, {"TIPO"		,	"C",	Max(nTamE1Tipo,nTamE2Tipo)	,	0})
	aAdd (aCampos, {"CLIFOR"	,	"C",	Max(nTamE1Cli,nTamE2For)	,	0})
	aAdd (aCampos, {"LOJA"		,	"C",	Max(nTamE1Lj,nTamE2Lj)		,	0})
	aAdd (aCampos, {"EMISSAO"	,	"D",	8							,	0})
	aAdd (aCampos, {"TPSERV"	,	"C",	02							,	0})
	aAdd (aCampos, {"TPREPASSE"	,	"C",	02							,	0})
	aAdd (aCampos, {"VLBRUTO"	,	"N",	18							,	2})
	aAdd (aCampos, {"VLBASEINSS",	"N",	18							,	2})
	aAdd (aCampos, {"VLINSS"	,	"N",	18							,	2})
	aAdd (aCampos, {"DEDINSS"	,	"N",	18							,	2})
	aAdd (aCampos, {"DEDPROCJD"	,	"N",	18							,	2})
	
	
	//Deleta a tabela temporária no banco de dados, caso já exista	
	FTmpClean()
	
	// Criação da Tabela Temporßria >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
	_oFINA989T := FWTemporaryTable():New( cAliasTRB )  
	_oFINA989T:SetFields(aCampos) 
	_oFINA989T:AddIndex("1", {"FILIAL","RECPAG","PREFIXO","NUMERO","PARCELA","TIPO","CLIFOR","LOJA","EMISSAO"})
	_oFINA989T:AddIndex("2", {"FILIAL","RECPAG","CLIFOR","LOJA","EMISSAO","PREFIXO","NUMERO","PARCELA","TIPO"})
	_oFINA989T:Create() 	

EndIf	

/*
	//TRB de pagamentos
	aCamposPg :=	{}
	aAdd (aCamposPg, {"FILIAL"		,	"C",	nTamFil						,	0})
	aAdd (aCamposPg, {"RECPAG"		,	"C",	01								,	0})
	aAdd (aCamposPg, {"PREFIXO"		,	"C",	Max(nTamE2Pref,nTamE1Pref) 	,	0})
	aAdd (aCamposPg, {"NUMERO"		,	"C",	Max(nTamE1Num,nTamE2Num)		,	0})
	aAdd (aCamposPg, {"PARCELA"		,	"C",	Max(nTamE1Par,nTamE2Par)		,	0})
	aAdd (aCamposPg, {"TIPO"			,	"C",	Max(nTamE1Tipo,nTamE2Tipo)	,	0})
	aAdd (aCamposPg, {"CLIFOR"		,	"C",	Max(nTamE1Cli,nTamE2For)		,	0})
	aAdd (aCamposPg, {"LOJA"			,	"C",	Max(nTamE1Lj,nTamE2Lj)		,	0})
	aAdd (aCamposPg, {"PAGTO"		,	"D",	8								,	0})
	aAdd (aCamposPg, {"CODRET"		,	"C",	04								,	0})
	aAdd (aCamposPg, {"VLBAIXA"		,	"N",	18								,	2})
	aAdd (aCamposPg, {"VLBASEIMP"	,	"N",	18								,	2})
	aAdd (aCamposPg, {"VLIMPOSTO"	,	"N",	18								,	2})
	
	cArqTrb2 := CriaTrab(aCampos,.T.)
	dbUseArea( .T.,, cArqTrb2, "TRBPGTO", .F., .F. )
	cIndTRBI2 := CriaTrab(,.F.)
	IndRegua( "TRBPGTO",cIndTRBI2,"FILIAL+RECPAG+PREFIXO+NUMERO+PARCELA+TIPO+CLIFOR+LOJA+CODRET",,,STR0016) //"Selecionando Registros..."
	DbSelectArea ("TRBPGTO")
	TRBPGTO->( dbClearIndex() )
	TRBPGTO->( dbSetIndex(cIndTRBI2+OrdBagExt()) )
*/	
	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FTmpClean        

Função para limpar o objeto da FWTemporaryTable

@Return ( Nil ) 

@author Karen Honda
@since  21/11/2017
@version 1.0

/*/   
//-------------------------------------------------------------------         
Static Function FTmpClean()

If _oFINA989T <> Nil
	_oFINA989T:Delete()
	_oFINA989T := Nil
Endif

Return  


//-------------------------------------------------------------------
/*/{Protheus.doc} F989Addlog        

Função para alimentar o objeto da FWTemporaryTable com os registros enviados ao TAF

@Return ( Nil ) 

@author Karen Honda
@since  21/11/2017
@version 1.0

/*/   
//-------------------------------------------------------------------         
Static Function F989Addlog(cFilTit,cRECPAG,cPREFIXO,cNUMERO,cPARCELA,cTIPO,cCLIFOR,cLOJA,dEMISSAO, cTpServ, cTpRepasse,nVlBruto, nVlBaseINS, nVlINSS, nVlDed,nVlProc)

If !lExtFiscal
	Reclock(cAliasTRB, .T.)
	(cAliasTRB)->FILIAL 	:= cFilTit
	(cAliasTRB)->RECPAG 	:= cRECPAG
	(cAliasTRB)->PREFIXO 	:= cPREFIXO
	(cAliasTRB)->NUMERO	 	:= cNUMERO
	(cAliasTRB)->PARCELA 	:= cPARCELA
	(cAliasTRB)->TIPO 		:= cTIPO
	(cAliasTRB)->CLIFOR 	:= cCLIFOR
	(cAliasTRB)->LOJA 		:= cLOJA
	(cAliasTRB)->EMISSAO 	:= dEMISSAO
	(cAliasTRB)->TPSERV 	:= cTpServ
	(cAliasTRB)->TPREPASSE 	:= cTpRepasse
	(cAliasTRB)->VLBRUTO 	:= nVlBruto
	(cAliasTRB)->VLBASEINSS := nVlBaseINS
	(cAliasTRB)->VLINSS 	:= nVlINSS
	(cAliasTRB)->DEDINSS 	:= nVlDed
	(cAliasTRB)->DEDPROCJD 	:= nVlProc
	(cAliasTRB)->(MsUnlock())
EndIf
Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} RetPartTaf        

Função que retorna o codigo do participante conforme cadastro de cliente/fornecedor

@Param cCliFor    -> CLI - para clientes, FOR - Fornecedor, TRA - Transportadora
@Param cCodigo    -> código do cliente/fornecedor
@Param cLoja      -> Loja
 
@Return ( Nil ) 

@author Karen Honda
@since  19/08/2016
@version 1.0

/*/                                 
//-------------------------------------------------------------------
Static Function RetPartTAF(cCliFor, cCodigo, cLoja)
Local cRet := ""
Local cSigla := ""

cCliFor := Alltrim(cCliFor)

If cCliFor == "CLI"
	cSigla := "C"
ElseIf cCliFor == "TRA"
	cSigla := "T"
Else
	cSigla := "F"
EndIf

cRet := cSigla + cCodigo + cLoja

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} MntQryRec        

Função que monta a query dos titulos a receber para envio ao TAF

@Param nRecno    -> Recno do titulo a receber posicionado, caso seja somente para mandar só ele
@Param cAliasSE1    -> Alias para receber o resultado da query 
 
@Return ( Nil ) 

@author Karen Honda
@since  19/08/2016
@version 1.0

/*/                                 
//-------------------------------------------------------------------

Static Function MntQryRec(nRecno, cAliasSE1)
Local cQuery := ""

	cQuery := "SELECT SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_TIPO, SE1.E1_CLIENTE, SE1.E1_LOJA, SE1.E1_EMIS1,SE1.E1_EMISSAO,"
	cQuery += "SE1.E1_VENCTO, SE1.E1_VENCREA, SE1.E1_NATUREZ, SE1.E1_HIST, SE1.R_E_C_N_O_, "
	cQuery += "SE1.E1_VALOR, SE1.E1_IRRF, SE1.E1_INSS, SE1.E1_PIS, SE1.E1_COFINS, SE1.E1_CSLL, SE1.E1_ISS, "
	cQuery += "SE1.E1_BASEINS, SE1.E1_ORIGEM, SE1.E1_CONTA,SE1.E1_SERIE,SE1.E1_DESDOBR DESDOBR, "   
	cQuery += "SA1.A1_CGC, SA1.A1_NOME, SA1.A1_END, SA1.A1_BAIRRO, SA1.A1_MUN, SA1.A1_EST, SA1.A1_CEP, SA1.A1_RECINSS,SED.ED_CODIGO, SED.ED_CALCINS, "
	cQuery += "' ' TPREX, ' ' TRBEX,"
	cQuery += " SED.ED_PERCINS, SA1.A1_COD COD, SA1.A1_LOJA LOJA, " 
	cQuery += cIsNullSQL + "(FK7.FK7_IDDOC,' ') FK7_IDDOC, "
	cQuery += cIsNullSQL + "(FKF.FKF_CPRB,' ')  FKF_CPRB, "
	cQuery += cIsNullSQL + "(FKF.FKF_CNAE,' ')  FKF_CNAE, "
	cQuery += cIsNullSQL + "(FKF.FKF_TPREPA,' ') FKF_TPREPA, "
	cQuery += cIsNullSQL + "(FKF.FKF_INDSUS,' ') FKF_INDSUS, "
	cQuery += cIsNullSQL + "(FKF.FKF_INDDEC,' ') FKF_INDDEC, "
	cQuery += cIsNullSQL + "(FKF.FKF_TPSERV,' ') FKF_TPSERV, "
	cQuery += cIsNullSQL + "(FKF.FKF_CNO,' ') FKF_CNO, "
	cQuery += cIsNullSQL + "(FKF.FKF_ORIINS,0) FKF_ORIINS "
	//cQuery += cIsNullSQL + "(FKF.FKF_INSS15,0) FKF_INSS15, "
	//cQuery += cIsNullSQL + "(FKF.FKF_INSS20,0) FKF_INSS20, "
	//cQuery += cIsNullSQL + "(FKF.FKF_INSS25,0) FKF_INSS25 "
	cQuery += " FROM " + RetSqlName("SE1") + " SE1 "
	cQuery += " LEFT JOIN " + RetSqlName("FK7") + " FK7 ON (FK7.FK7_ALIAS = 'SE1' AND FK7.D_E_L_E_T_ = ' ' AND "
	cQuery += " SE1.E1_FILIAL 	= "+cSubstSQL+"(FK7.FK7_CHAVE ,1," +STR(nTamFil) + ") AND "	
	cQuery += " SE1.E1_PREFIXO 	= "+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+2) +"," + STR(nTamE1Pref) + ") AND "
	cQuery += " SE1.E1_NUM 		= "+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE1Pref+3) +"," + STR(nTamE1Num) + ") AND "
	cQuery += " SE1.E1_PARCELA 	= "+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE1Pref+nTamE1Num+4)+","+STR(nTamE1Par)+") AND "
	cQuery += " SE1.E1_TIPO 		= "+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE1Pref+nTamE1Num+nTamE1Par+5)+","+STR(nTamE1Tipo)+") AND "
	cQuery += " SE1.E1_CLIENTE 	= "+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE1Pref+nTamE1Num+nTamE1Par+nTamE1Tipo+6)+","+STR(nTamE1Cli)+") AND "
	cQuery += " SE1.E1_LOJA 		= "+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE1Pref+nTamE1Num+nTamE1Par+nTamE1Tipo+nTamE1Cli+7)+","+STR(nTamE1Lj)+") "
	cQuery += ") LEFT JOIN " + RetSqlName("FKF") + " FKF ON (FK7.FK7_IDDOC = FKF.FKF_IDDOC AND FKF.D_E_L_E_T_ = ' ' ), "
	cQuery +=  RetSqlName("SA1") + " SA1, "+  RetSqlName("SED") + " SED "
	cQuery += " WHERE E1_FILIAL = '" + xFilial("SE1") + "' and "
	cQuery += " SE1.E1_TIPO NOT IN " + FormatIn(MVABATIM+"|"+MV_CRNEG +"|" +MVPROVIS+"|"+MVRECANT+"|"+MV_CPNEG+ "|"+ MVTAXA+"|"+MVTXA+"|"+MVINSS+"|"+"SES","|")  + " and "
	cQuery += " SE1.E1_FILORIG = '" + cFilAnt + "' AND "
	cQuery += " SE1.D_E_L_E_T_ = ' ' AND "

	cQuery += " SA1.A1_FILIAL = '" + xFilial("SA1") + "' AND"
	cQuery += " SA1.A1_COD = SE1.E1_CLIENTE AND"
	cQuery += " SA1.A1_LOJA = SE1.E1_LOJA AND"
	cQuery += " SA1.D_E_L_E_T_ = ' ' AND"
	
	cQuery += " SED.ED_FILIAL = '" + xFilial("SED") + "' AND "			
	cQuery += " SED.ED_CODIGO = SE1.E1_NATUREZ AND "			
	cQuery += " SED.D_E_L_E_T_ = ' ' AND "
	cQuery += " SE1.E1_FATURA NOT IN ('NOTFAT') AND " // desconsidera titulos fatura
	cQuery += " SE1.E1_NUMLIQ = ' ' " // desconsidera titulos liquidados
		
	If nRecno > 0
		cQuery += "AND SE1.R_E_C_N_O_ = " + Str(nRecno) + "  " 	
	Else
		cQuery += "AND (FKF.FKF_TPSERV != ' ' OR FKF.FKF_TPREPA != ' ' OR SE1.E1_ORIGEM IN ('MATA461','MATA460','MATA103','MATA100') ) "
		
		If !Empty(dDataEmDe) .And. !Empty(dDataEmAte)
			If nTpEmData == 1
				cQuery += "AND  ( SE1.E1_EMIS1 >= '" + Dtos(dDataEmDe) + "' AND SE1.E1_EMIS1 <= '" + Dtos(dDataEmAte) + "') "
			ElseIf nTpEmData == 2
				cQuery += "AND  ( SE1.E1_EMISSAO >= '" + Dtos(dDataEmDe) + "' AND SE1.E1_EMISSAO <= '" + Dtos(dDataEmAte) + "') "
			EndIf	
		EndIf
		
		If nTpEmPessoa = 1 // Pessoa física
			cQuery += "AND SA1.A1_PESSOA = 'F'  "
		ElseIf nTpEmPessoa = 2 // Pessoa Juridica
			cQuery += "AND SA1.A1_PESSOA = 'J'  "
		ElseIf nTpEmPessoa = 3 // Estrangeiro
			cQuery += "AND SA1.A1_PESSOA = 'X'  "
		Else
			cQuery += "AND SA1.A1_PESSOA IN ('J', 'F', 'X')  "
		EndIf
		
		If !Empty(cCliDe)
			cQuery += "AND SE1.E1_CLIENTE >= '" + cCliDe + "' "	
		EndIf
		If !Empty(cCliAte)
			cQuery += "AND SE1.E1_CLIENTE <= '" + cCliAte + "' "	
		EndIf

		If !Empty(cLojaCliDe)
			cQuery += "AND SE1.E1_LOJA >= '" + cLojaCliDe + "' "	
		EndIf
		If !Empty(cLojaCliAte)
			cQuery += "AND SE1.E1_LOJA <= '" + cLojaCliAte + "' "	
		EndIf
		
	EndIf	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³PE permite regra customizada para o retorno de titulos     ³
	//³para a REINF, podendo por exemplo trazer titulos com valor ³
	//³de INSS zerado.                                            ³
	//³Caso contrario segue a regra padrao, de descartar os que   ³
	//³nao sofreram retencao de INSS                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If ExistBlock("F989CRIN")                        			
	 	cQuery += ExecBlock("F989CRIN",.F.,.F., {cQuery})
	Else
		cQuery += "AND SA1.A1_RECINSS = 'S' AND SED.ED_CALCINS = 'S' " // se recolhe INSS
	Endif			
	cQuery += " ORDER BY SE1.E1_FILIAL,COD,LOJA,SE1.E1_PREFIXO,SE1.E1_NUM,SE1.E1_PARCELA,SE1.E1_TIPO"

 	dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasSE1,.F.,.T.)

 	lRecQry	  := .T.
 	
 	cFilFiscal	  := cFilAnt	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MntQryPag        

Função que monta a query dos titulos a pagar para envio ao TAF

@Param nRecno    -> Recno do titulo a pagar posicionado, caso seja somente para mandar só ele
@Param cAliasSE2    -> Alias para pagar o resultado da query 
 
@Return ( Nil ) 

@author Karen Honda
@since  19/08/2016
@version 1.0

/*/                                 
//-------------------------------------------------------------------

Static Function MntQryPag(nRecno, cAliasSE2)
Local cQuery := ""
Local cCampos := ""
	cCampos := "SELECT SE2.E2_FILIAL,SE2.E2_PREFIXO, SE2.E2_NUM, SE2.E2_PARCELA, SE2.E2_TIPO, SE2.E2_FORNECE COD, SE2.E2_LOJA LOJA, SE2.E2_EMIS1,SE2.E2_EMISSAO,"
	cCampos += "SE2.E2_VENCTO, SE2.E2_VENCREA, SE2.E2_NATUREZ, SE2.E2_HIST, SE2.R_E_C_N_O_ RECNO, "
	cCampos += "SE2.E2_VALOR, SE2.E2_IRRF, SE2.E2_INSS, SE2.E2_PIS, SE2.E2_COFINS, SE2.E2_CSLL, SE2.E2_ISS, SE2.E2_DESDOBR DESDOBR,"
	cCampos += "SE2.E2_SEST, SE2.E2_BASEINS, SE2.E2_ORIGEM, SE2.E2_CONTAD, SE2.E2_CODRET,SE2.E2_VRETPIS,SE2.E2_VRETCOF,SE2.E2_VRETCSL, SE2.E2_SALDO,"   
	cCampos += "SA2.A2_CGC, SA2.A2_NOME, SA2.A2_END, SA2.A2_BAIRRO, SA2.A2_MUN, SA2.A2_EST, SA2.A2_CEP, SA2.A2_NUMDEP, SA2.A2_CALCIRF,SA2.A2_RECINSS,SED.ED_CODIGO, SED.ED_CALCINS, "
	cCampos += "SA2.A2_TPREX TPREX, SA2.A2_TRBEX TRBEX,"
	cCampos += "SED.ED_PERCINS, " 
	cCampos += cIsNullSQL + "(FK7.FK7_IDDOC,' ') FK7_IDDOC, "
	cCampos += cIsNullSQL + "(FKF.FKF_CPRB,' ')  FKF_CPRB, "
	cCampos += cIsNullSQL + "(FKF.FKF_CNAE,' ')  FKF_CNAE, "
	cCampos += cIsNullSQL + "(FKF.FKF_TPREPA,' ') FKF_TPREPA, "
	cCampos += cIsNullSQL + "(FKF.FKF_INDSUS,' ') FKF_INDSUS, "
	cCampos += cIsNullSQL + "(FKF.FKF_INDDEC,' ') FKF_INDDEC, "
	cCampos += cIsNullSQL + "(FKF.FKF_TPSERV,' ') FKF_TPSERV, "
	cCampos += cIsNullSQL + "(FKF.FKF_CNO,' ') FKF_CNO, "
	cCampos += cIsNullSQL + "(FKF.FKF_ORIINS,0) FKF_ORIINS "
	//cCampos += cIsNullSQL + "(FKF.FKF_INSS15,0) FKF_INSS15, "
	//cCampos += cIsNullSQL + "(FKF.FKF_INSS20,0) FKF_INSS20, "
	//cCampos += cIsNullSQL + "(FKF.FKF_INSS25,0) FKF_INSS25 "
	cCampos += " FROM " + RetSqlName("SE2") + " SE2 "
	cCampos += " LEFT JOIN " + RetSqlName("FK7") + " FK7 ON (FK7.FK7_ALIAS = 'SE2' AND FK7.D_E_L_E_T_ = ' ' AND "
	cCampos += " SE2.E2_FILIAL 	= "+cSubstSQL+"(FK7.FK7_CHAVE ,1," +STR(nTamFil) + ") AND "	
	cCampos += " SE2.E2_PREFIXO 	= "+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+2) +"," + STR(nTamE2Pref) + ") AND "
	cCampos += " SE2.E2_NUM 		= "+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE2Pref+3) +"," + STR(nTamE2Num) + ") AND "
	cCampos += " SE2.E2_PARCELA 	= "+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE2Pref+nTamE2Num+4)+","+STR(nTamE2Par)+") AND "
	cCampos += " SE2.E2_TIPO 		= "+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE2Pref+nTamE2Num+nTamE2Par+5)+","+STR(nTamE2Tipo)+") AND "
	cCampos += " SE2.E2_FORNECE 	= "+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE2Pref+nTamE2Num+nTamE2Par+nTamE2Tipo+6)+","+STR(nTamE2For)+") AND "
	cCampos += " SE2.E2_LOJA 		= "+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE2Pref+nTamE2Num+nTamE2Par+nTamE2Tipo+nTamE2For+7)+","+STR(nTamE2Lj)+") "
	cCampos += ") LEFT JOIN " + RetSqlName("FKF") + " FKF ON (FK7.FK7_IDDOC = FKF.FKF_IDDOC AND FKF.D_E_L_E_T_ = ' ' ), "
	cCampos +=  RetSqlName("SA2") + " SA2, "+  RetSqlName("SED") + " SED "
	cCampos += " WHERE E2_FILIAL = '" + xFilial("SE2") + "' and "
	cCampos += " SE2.E2_TIPO NOT IN " + FormatIn(MVABATIM+"|"+MVPROVIS+"|"+MVPAGANT+"|"+MV_CPNEG+"|"+MVIRABT+"|"+MVCSABT+"|"+MVCFABT+"|"+MVPIABT+"|"+MVISS+"|"+ MVTAXA+"|"+MVTXA+"|"+MVINSS+"|"+"SES","|")  + " and "	
	cCampos += " SE2.E2_FILORIG = '" + cFilAnt + "' AND "	
	cCampos += " SE2.D_E_L_E_T_ = ' ' AND "
	
	cCampos += " SA2.A2_FILIAL = '" + xFilial("SA2") + "' AND "
	cCampos += " SA2.A2_COD = SE2.E2_FORNECE AND "
	cCampos += " SA2.A2_LOJA = SE2.E2_LOJA AND "
	cCampos += " SA2.D_E_L_E_T_ = ' ' AND " 
	
	cCampos += " SED.ED_FILIAL = '" + xFilial("SED") + "' AND "			
	cCampos += " SED.ED_CODIGO = SE2.E2_NATUREZ AND "			
	cCampos += " SED.D_E_L_E_T_ = ' '  AND "
	cCampos += " SE2.E2_FATURA NOT IN ('NOTFAT') AND " // desconsidera titulos fatura
	cCampos += " SE2.E2_NUMLIQ = ' ' " // desconsidera titulos liquidados

	cQuery := cCampos 
	If nRecno > 0
		cQuery += "AND SE2.R_E_C_N_O_ = " + Str(nRecno) + "  " 	
	Else
		cQuery += "AND (SA2.A2_RECINSS = 'S' AND SED.ED_CALCINS = 'S') "
		cQuery += "AND (FKF.FKF_TPSERV != ' ' OR FKF.FKF_TPREPA != ' ' OR SE2.E2_ORIGEM IN ('MATA461','MATA460','MATA103','MATA100') ) "
		If nTpPgPessoa = 1 // Pessoa física
			cQuery += "AND SA2.A2_TIPO = 'F' "
		ElseIf nTpPgPessoa = 2 // Pessoa Juridica
			cQuery += "AND SA2.A2_TIPO = 'J'  "
		ElseIf nTpPgPessoa = 3 // Pessoa Exterior
			cQuery += "AND SA2.A2_TIPO = 'X'  "
		Else	
			cQuery += "AND SA2.A2_TIPO IN ('J', 'F', 'X')  "
		EndIf

		If !Empty(cForDe)
			cQuery += "AND SE2.E2_FORNECE >= '" + cForDe + "' "	
		EndIf
		If !Empty(cForAte)
			cQuery += "AND SE2.E2_FORNECE <= '" + cForAte + "' "	
		EndIf

		If !Empty(cLojaForDe)
			cQuery += "AND SE2.E2_LOJA >= '" + cLojaForDe + "' "	
		EndIf
		If !Empty(cLojaForAte)
			cQuery += "AND SE2.E2_LOJA <= '" + cLojaForAte + "' "	
		EndIf
		
		If !Empty(dDataPgDe) .And. !Empty(dDataPgAte)
			
			If nTpPgEmis == 1
				cQuery += "AND ( SE2.E2_EMIS1 >= '" + Dtos(dDataPgDe ) + "' AND SE2.E2_EMIS1 <= '" + Dtos(dDataPgAte) + "')  "
			ElseIf nTpPgEmis == 2
				cQuery += "AND ( SE2.E2_EMISSAO >= '" + Dtos(dDataPgDe) + "' AND SE2.E2_EMISSAO <= '" + Dtos(dDataPgAte) + "')   "
			EndIf	
		EndIf
		
	EndIf
	
	cQuery += "UNION "
	cQuery += cCampos 
	If nRecno > 0
		cQuery += "AND SE2.R_E_C_N_O_ = " + Str(nRecno) + "  " 	
	Else
	
		cQuery += " AND EXISTS (SELECT SE5.E5_NUMERO FROM " + RetSqlName("SE5") + " SE5 "
		cQuery += " WHERE "  
		cQuery += " 	SE5.E5_FILIAL = SE2.E2_FILIAL "
		cQuery += " 	AND SE5.E5_PREFIXO= SE2.E2_PREFIXO " 
		cQuery += " 	AND SE5.E5_NUMERO=SE2.E2_NUM "
		cQuery += " 	AND SE5.E5_PARCELA=SE2.E2_PARCELA " 
		cQuery += " 	AND SE5.E5_TIPO=SE2.E2_TIPO "
		cQuery += " 	AND SE5.E5_CLIFOR=SE2.E2_FORNECE "
		cQuery += " 	AND SE5.E5_LOJA=SE2.E2_LOJA  "
		cQuery += " 	AND SE5.D_E_L_E_T_ = ' ' "
		cQuery += " 	AND SE5.E5_RECPAG = 'P' "
		cQuery += " 	AND SE5.E5_TIPODOC NOT IN ('DC','D2','JR','J2','TL','MT','M2','CM','C2','TR','TE','E2','CH','ES','PA') " 
		cQuery += " 	AND SE5.E5_SITUACA NOT IN ('C','E','X') "
		cQuery += " 	AND SE5.E5_MOTBX != 'CMP' "
		cQuery += " 	AND SE5.E5_MOTBX NOT IN ('FAT','LIQ','DEV') "
		
		If !Empty(dDataPgDe) .And. !Empty(dDataPgAte) 
			If nTpPgData == 3 // baixa  		
				cQuery += "AND SE5.E5_DATA >= '" + Dtos(dDataPgDe ) + "' AND SE5.E5_DATA <= '" + Dtos(dDataPgAte) + "' "
			ElseIf nTpPgData == 1
				cQuery += "AND SE2.E2_VENCREA >= '" + Dtos(dDataPgDe ) + "' AND SE2.E2_VENCREA <= '" + Dtos(dDataPgAte) + "' "
			ElseIf nTppgData == 2
				cQuery += "AND SE2.E2_VENCTO >= '" + Dtos(dDataPgDe ) + "' AND SE2.E2_VENCTO <= '" + Dtos(dDataPgAte) + "' "
			EndIf	
		EndIf
		cQuery += " ) "	
		
		cQuery += "AND SE2.E2_CODRET IN (SELECT X5_CHAVE FROM "+ RetSqlName("SX5") + " WHERE X5_TABELA = '0E' AND D_E_L_E_T_ = ' ') "
	EndIf	
		
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³PE permite regra customizada para o retorno de titulos     ³
	//³para a REINF, podendo por exemplo trazer titulos com valor ³
	//³de INSS zerado.                                            ³
	//³Caso contrario segue a regra padrao, de descartar os que   ³
	//³nao sofreram retencao de INSS                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If ExistBlock("F989CPIN")                        			
	 	cQuery += ExecBlock("F989CPIN",.F.,.F.,{cQuery})
	Endif			
	cQuery += " ORDER BY E2_FILIAL,COD,LOJA,E2_PREFIXO,E2_NUM,E2_PARCELA,E2_TIPO"

 	dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasSE2,.F.,.T.)

 	lPagQry	  := .T.
 	
 	cFilFiscal := cFilAnt	

Return



//-------------------------------------------------------------------
/*/{Protheus.doc} IniVarStat        

Inicializa as variaveis statics

@Return nil 

@author Karen Honda
@since  10/10/2017
@version 1.0

/*/                                 
//-------------------------------------------------------------------

Static Function IniVarStat()
nTamFil    := TamSx3( "E2_FILIAL" )[1]
nTamE2Pref := TamSx3( "E2_PREFIXO" )[1]
nTamE2Num  := TamSx3( "E2_NUM" )[1]
nTamE2Par  := TamSx3( "E2_PARCELA" )[1]
nTamE2Tipo := TamSx3( "E2_TIPO" )[1]
nTamE2For  := TamSx3("E2_FORNECE")[1]
nTamE2Lj   := TamSx3("E2_LOJA")[1]

nTamE1Pref := TamSx3( "E1_PREFIXO" )[1]
nTamE1Num  := TamSx3( "E1_NUM" )[1]
nTamE1Par  := TamSx3( "E1_PARCELA" )[1]
nTamE1Tipo := TamSx3( "E1_TIPO" )[1]
nTamE1Cli  := TamSx3("E1_CLIENTE")[1]
nTamE1Lj   := TamSx3("E1_LOJA")[1]

nTamFTDoc  := TamSx3( "FT_NFISCAL" )[1]
nTamFTSer  := TamSx3( "FT_SERIE" )[1]
nTamF2Tip  := TamSx3( "F2_TIPO" )[1]

nTamNumPro := TAMSX3("C1G_NUMPRO")[1]
nTamDescr  := TAMSX3("C1G_DESCRI")[1]
nTamIDSEJU := TAMSX3("CCF_IDSEJU")[1]
nTamVara   := TAMSX3("C1G_VARA")[1]
nTamCodC18 := TAMSX3("C18_CODIGO")[1]
cBDname	:= Upper( TCGetDB() )
cSrvType := TcSrvType()
_lPCCBaixa  := SuperGetMv("MV_BX10925",.T.,"2") == "1"
nTamCCFNum := TAMSX3("CCF_NUMERO")[1]


If cBDname $ "ORACLE|DB2|POSTGRES|INFORMIX" 
	cSubstSQL := "SUBSTR"
Else
	cSubstSQL := "SUBSTRING"
EndIf

If cBDname $ "INFORMIX*ORACLE"
	cIsNullSQL := "NVL"
ElseIf  cBDname $ "DB2*POSTGRES"  .OR. ( cBDname == "DB2/400" .And. Upper(cSrvType) == "ISERIES" )  
	cIsNullSQL := "COALESCE" 
Else
	cIsNullSQL := "ISNULL"
EndIf

If lAI0_INDPAA == nil
	DBSelectArea("AI0")
	lAI0_INDPAA := AI0->(FieldPos("AI0_INDPAA")) > 0
EndIf
Return




//-------------------------------------------------------------------
/*/{Protheus.doc} FINR989 
Gera o relatorio dos titulos enviados para o TAF pelo extrator financeiro 
Está no mesmo fonte, para não perder o alias da tabela temporaria, ao chamar o reportprint
@param cAliasTRB, caracter, Alias da tabela temporaria

@return Nil 

@author Karen Honda
@since 21/11/2017
@version P12
/*/
//-------------------------------------------------------------------
Function FINR989()
Local oReport := Nil

oReport := ReportDef()
oReport:PrintDialog()

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} ReportDef 
Define a estrutura do relatorio 

@author Karen Honda
@since 21/11/2017
@version P12
/*/
//-------------------------------------------------------------------
Static Function ReportDef()

Local oReport
Local oSection1
Local oSection2

oReport := TReport():New("FINR989",STR0017,,{|oReport| ReportPrint(oReport)},STR0018) //"Títulos enviados ao TAF" - "Extrator Financeiro"

//Gestao
oReport:SetUseGC(.F.)

oSection1 := TRSection():New(oReport,STR0019,,,,,,) //"Cliente/Fornecedor"
TRCell():New(oSection1,"FILIAL" ,cAliasTRB,	,,10+nTamFil  ,.F.,{|| STR0020 + (cAliasTRB)->FILIAL }) //"Filial: "
TRCell():New(oSection1,"RECPAG" ,cAliasTRB,,,20  ,.F.,{||STR0021 +  If((cAliasTRB)->RECPAG=="P", STR0022,STR0023) }) // "Carteira: " "Pagar" "Receber"
TRCell():New(oSection1,"CLIFOR" ,cAliasTRB,	,,Max(nTamE1Cli,nTamE2For)+Max(nTamE1Lj,nTamE2Lj)+15  ,.F.,{|| STR0024+ (cAliasTRB)->CLIFOR +"/"+ (cAliasTRB)->LOJA }) //"Código/Loja: "
TRCell():New(oSection1,"NOME" ,cAliasTRB,	,,30  ,.F.,{|| If((cAliasTRB)->RECPAG=="P", SA2->A2_NREDUZ,SA1->A1_NREDUZ)})
TRCell():New(oSection1,"CPFCGC" ,cAliasTRB,	,,24  ,.F.,{|| STR0025 + If((cAliasTRB)->RECPAG=="P", SA2->A2_CGC,SA1->A1_CGC)}) //"CNPJ/CPF: "
oSection1:SetHeaderPage(.F.)
oSection1:SetHeaderBreak(.F.)
oSection1:SetHeaderSection(.F.)

oSection2 := TRSection():New(oReport,STR0026,{cAliasTRB,"FKF"},,,,,.T.) //"Títulos"
TRCell():New(oSection2,"PREFIXO"	,cAliasTRB,RetTitle("E1_PREFIXO"),,Max(nTamE2Pref,nTamE1Pref),.F.,{||(cAliasTRB)->PREFIXO})
TRCell():New(oSection2,"NUMERO" 	,cAliasTRB,RetTitle("E1_NUM")  	 ,,Max(nTamE1Num,nTamE2Num)  ,.F.,{||(cAliasTRB)->NUMERO})
TRCell():New(oSection2,"PARCELA"	,cAliasTRB,RetTitle("E1_PARCELA"),,Max(nTamE1Par,nTamE2Par)  ,.F.,{||(cAliasTRB)->PARCELA})
TRCell():New(oSection2,"TIPO"		,cAliasTRB,RetTitle("E1_PREFIXO"),,Max(nTamE1Tipo,nTamE2Tipo),.F.,{||(cAliasTRB)->TIPO})
TRCell():New(oSection2,"EMISSAO"	,cAliasTRB,STR0027 				 ,,10 ,.F.,{||(cAliasTRB)->EMISSAO}) //"Emissão"
TRCell():New(oSection2,"TPSERV"		,cAliasTRB,RetTitle("FKF_TPSERV"),,02 ,.F.,{||(cAliasTRB)->TPSERV})
TRCell():New(oSection2,"TPREPASSE"	,cAliasTRB,RetTitle("FKF_TPREPA"),,02 ,.F.,{|| (cAliasTRB)->TPREPASSE   })
TRCell():New(oSection2,"VLBRUTO"	,cAliasTRB,RetTitle("E1_VALOR")  ,"@E 9,999,999,999,999.99",18 ,.F.,{||(cAliasTRB)->VLBRUTO})
TRCell():New(oSection2,"VLBASEINSS"	,cAliasTRB,RetTitle("E1_BASEINS"),"@E 9,999,999,999,999.99",18 ,.F.,{||(cAliasTRB)->VLBASEINSS})
TRCell():New(oSection2,"VLINSS"		,cAliasTRB,RetTitle("E1_INSS") 	 ,"@E 999,999,999.99",14 ,.F.,{||(cAliasTRB)->VLINSS})
TRCell():New(oSection2,"DEDINSS"	,cAliasTRB,STR0028 	 			 ,"@E 999,999,999.99",14 ,.F.,{||(cAliasTRB)->DEDINSS}) //"Deduçoes "
TRCell():New(oSection2,"DEDPROCJD"	,cAliasTRB,STR0029 				 ,"@E 999,999,999.99",14 ,.F.,{||(cAliasTRB)->DEDPROCJD}) //"Processo Jud."

oSection2:Cell("VLBRUTO"):SetHeaderAlign("RIGHT")
oSection2:Cell("VLBASEINSS"):SetHeaderAlign("RIGHT")
oSection2:Cell("VLINSS"):SetHeaderAlign("RIGHT")
oSection2:Cell("DEDINSS"):SetHeaderAlign("RIGHT")
oSection2:Cell("DEDPROCJD"):SetHeaderAlign("RIGHT")

oBreak2 := TRBreak():New(oSection2,{ || (cAliasTRB)->(FILIAL+RECPAG+CLIFOR+LOJA) },STR0030,.F.) //'Sub-Total:'
oBreak2:OnPrintTotal({||oReport:SkipLine(1)})
TRFunction():New ( oSection2:Cell("NUMERO"),, 'COUNT',oBreak2, STR0031,,,.F.,.T.,.F.,oSection2,,,) //"Total Títulos"
TRFunction():New ( oSection2:Cell("VLBRUTO"),, 'SUM',oBreak2, STR0032,,,.F.,.F.,.F.,oSection2,,,) //"Total Vl.Bruto"
TRFunction():New ( oSection2:Cell("VLBASEINSS"),, 'SUM',oBreak2, STR0033,,,.F.,.F.,.F.,oSection2,,,) //"Total Base INSS"
TRFunction():New ( oSection2:Cell("VLINSS"),, 'SUM',oBreak2, STR0034,,,.F.,.F.,.F.,oSection2,,,) //"Total Vl.INSS"

oReport:SetPortrait()

Return oReport

//-------------------------------------------------------------------
/*/{Protheus.doc} ReportPrint 
Realiza a impressão do relatorio
@param oReport, objeto, Objeto Treport 

@author Karen Honda
@since 21/11/2017
@version P12
/*/
//-------------------------------------------------------------------
Static Function ReportPrint(oReport)
Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(2)
Local cCodAnt := ""

DBSelectArea("SA1")
SA1->(DBSetOrder(1)) //A1_FILIAL, A1_COD, A1_LOJA, R_E_C_N_O_, D_E_L_E_T_

DBSelectArea("SA2")
SA2->(DBSetOrder(1)) //A1_FILIAL, A1_COD, A1_LOJA, R_E_C_N_O_, D_E_L_E_T_

DBSelectArea(cAliasTRB)
(cAliasTRB)->(DBSetOrder(2))
(cAliasTRB)->(DBGotop())

oSection1:Init()
While (cAliasTRB)->(!EOF())					
	
			
	If (cAliasTRB)->(FILIAL+RECPAG+CLIFOR+LOJA) <> cCodAnt	
				
		cCodAnt := (cAliasTRB)->(FILIAL+RECPAG+CLIFOR+LOJA)
		If (cAliasTRB)->RECPAG == "P"
			SA2->(DBSeek(xFilial("SA2",(cAliasTRB)->FILIAL) + (cAliasTRB)->CLIFOR + (cAliasTRB)->LOJA))
		Else
			SA1->(DBSeek(xFilial("SA1",(cAliasTRB)->FILIAL) + (cAliasTRB)->CLIFOR + (cAliasTRB)->LOJA))
		EndIF
		
		oReport:ThinLine()
		oSection1:PrintLine()
		
	EndIf
	oSection2:Init()
	oSection2:PrintLine()
				
	(cAliasTRB)->(DbSkip())
	
	If (cAliasTRB)->(FILIAL+RECPAG+CLIFOR+LOJA)  <> cCodAnt
		oSection2:Finish()
	EndIf	
EndDo

oSection1:Finish()
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} FFinT157 
Exporta o cadastro de obras
@param cAliasQry, caracter, Alias da query 

@author Karen Honda
@since 21/11/2017
@version P12
/*/
//-------------------------------------------------------------------
Static Function FFinT157(nCart,cAliasQry)
Local lRet := .T.
Local aRegs    := {}
Local cReg     := "T157" // código do registro no TAF
Local cFilialTAF:= ""

Local lGeraT157 := .T. 


DbSelectArea("SON")
SON->(DBSetOrder(1))
If SON->(DBSeek( xFilial("SON") + (cAliasQry)->FKF_CNO )) .and. aScan(aT157Env,{ |x| x[1] + x[2] == xFilial("SON") + SON->ON_CNO }) == 0


	If lIntTAF
		
		cFilialTAF:= FTafGetFil( allTrim( cEmpAnt ) + allTrim( cFilAnt ) , {} , "T9C" )
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se no TAF o registro existe e não ha alteracoes. ³
		//³Caso exista e nao haja alteracoes nos campos,NAO geramos  ³
		//³o registro na TAFST1 para a integracao.                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("T9C")
		T9C->(DBSetOrder(3))		
		If T9C->( MsSeek( cFilialTAF +  SON->ON_TPINSCR + SON->ON_CNO))
				
			If  Alltrim(T9C->T9C_TPINSC)   == SON->ON_TPINSCR  .And. ;
				Alltrim(T9C->T9C_NRINSC)   == Alltrim(SON->ON_CNO)  .And. ;
				Alltrim(T9C->T9C_INDOBR)   == Alltrim(SON->ON_IDOBRA)  .And. ;
				Alltrim(T9C->T9C_DSCOBR)   == Alltrim(SON->ON_DESC)  //.And. ;
				//Alltrim(T9C->T9C_INDTER)   == Alltrim(SON->ON_CNO)  		
				
				lGeraT157 := .F.
			EndIf
		EndIf
					
	EndIf
	
	If lGeraT157
	
		//Gera T157 - Cadastro de Obras
		cReg     := "T157"
		Aadd( aRegs, {  ;
		cReg,; 			// 1 Registro T157-Cadastro de Obras
		SON->ON_TPINSCR,;		// 2 TP_INSCRICAO
		SON->ON_CNO,;	// 3	NR_INSC_ESTAB
		SON->ON_IDOBRA,;// 4	IND_OBRA
		Iif(SON->ON_TPOBRA == "2","1","2"),;// 5	IND_TERCEIRO
		Substr(SON->ON_DESC,1,30);// 6	DESCRICAO
		})
		
		FConcTxt( aRegs, nHdlTxt )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTpSaida == "2" //.and. !lExtFiscal
			FConcST1()
		EndIf
	
		aAdd(aT157Env, {xFilial("SON"), SON->ON_CNO})
	EndIf
EndIF
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} FEXPT003 
Chamada pelo extrator fiscal para exportação do T003 do financeiro
@param cFilQry, caracter, filial em execução
@param cTipoSaida, caracter, "1-Arquivo TXT", "2-Banco a Banco"
@param nHandle, numérico, numero do handle, se for arquivo TXT
@param aWizard, array, informações do wizard do extrator fiscal

@author Karen Honda
@since 21/11/2017
@version P12
/*/
//-------------------------------------------------------------------

Function FEXPT003(cFilQry, cTipoSaida, nHandle, aWizard )
Local aFils := {}
Local aResWiz2 := Array(10)
Local aResWiz3 := Array(11)
Local aResWiz4 := Array(4)
Local aResWiz5 := Array(8)

FFinIniVar(cFilQry, cTipoSaida, nHandle, aWizard, @aFils, @aResWiz2, @aResWiz3, @aResWiz4, @aResWiz5, "T003")

FinExpTAF(,,aFils,aResWiz2,aResWiz3,aResWiz4,aResWiz5,)
Return
		
//-------------------------------------------------------------------
/*/{Protheus.doc} FExpT001AB 
Chamada pelo extrator fiscal para exportação do T001AB do financeiro
@param cFilQry, caracter, filial em execução
@param cTipoSaida, caracter, "1-Arquivo TXT", "2-Banco a Banco"
@param nHandle, numérico, numero do handle, se for arquivo TXT
@param aWizard, array, informações do wizard do extrator fiscal

@author Karen Honda
@since 21/11/2017
@version P12
/*/
//-------------------------------------------------------------------		
Function FExpT001AB(cFilQry, cTipoSaida, nHandle, aWizard)

Local aFils := {}
Local aResWiz2 := Array(10)
Local aResWiz3 := Array(11)
Local aResWiz4 := Array(4)
Local aResWiz5 := Array(8)

FFinIniVar(cFilQry, cTipoSaida, nHandle, aWizard, @aFils, @aResWiz2, @aResWiz3, @aResWiz4, @aResWiz5, "T001AB")

FinExpTAF(,,aFils,aResWiz2,aResWiz3,aResWiz4,aResWiz5,)

Return	

//-------------------------------------------------------------------
/*/{Protheus.doc} FExpT157 
Chamada pelo extrator fiscal para exportação do T157 do financeiro
@param cFilQry, caracter, filial em execução
@param cTipoSaida, caracter, "1-Arquivo TXT", "2-Banco a Banco"
@param nHandle, numérico, numero do handle, se for arquivo TXT
@param aWizard, array, informações do wizard do extrator fiscal

@author Karen Honda
@since 21/11/2017
@version P12
/*/
//-------------------------------------------------------------------		
Function FExpT157(cFilQry, cTipoSaida, nHandle, aWizard)

Local aFils := {}
Local aResWiz2 := Array(10)
Local aResWiz3 := Array(11)
Local aResWiz4 := Array(4)
Local aResWiz5 := Array(8)

FFinIniVar(cFilQry, cTipoSaida, nHandle, aWizard, @aFils, @aResWiz2, @aResWiz3, @aResWiz4, @aResWiz5, "T157")

FinExpTAF(,,aFils,aResWiz2,aResWiz3,aResWiz4,aResWiz5,)

Return	

//-------------------------------------------------------------------
/*/{Protheus.doc} FExpT157 
Chamada pelo extrator fiscal para exportação do T154 do financeiro
@param cFilQry, caracter, filial em execução
@param cTipoSaida, caracter, "1-Arquivo TXT", "2-Banco a Banco"
@param nHandle, numérico, numero do handle, se for arquivo TXT
@param aWizard, array, informações do wizard do extrator fiscal

@author Karen Honda
@since 21/11/2017
@version P12
/*/
//-------------------------------------------------------------------	
Function FExpT154(cFilQry, cTipoSaida, nHandle, aWizard)

Local aFils := {}
Local aResWiz2 := Array(10)
Local aResWiz3 := Array(11)
Local aResWiz4 := Array(4)
Local aResWiz5 := Array(8)

FFinIniVar(cFilQry, cTipoSaida, nHandle, aWizard, @aFils, @aResWiz2, @aResWiz3, @aResWiz4, @aResWiz5, "T154")

FinExpTAF(,,aFils,aResWiz2,aResWiz3,aResWiz4,aResWiz5,)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FFinIniVar 
Inicializa os array com as informações do wizard fiscal

@param cFilQry, caracter, filial em execução
@param cTipoSaida, caracter, "1-Arquivo TXT", "2-Banco a Banco"
@param nHandle, numérico, numero do handle, se for arquivo TXT
@param aWizard, array, informações do wizard do extrator fiscal
@param aFils, array, filial a ser executada
@param aResWiz2, array, Parametros do titulo a receber
@param aResWiz3, array, Parametros do titulo a pagar e baixas 
@param aResWiz4, array, Parametros tipo de saida
@param aResWiz5, array, Parametros layout
@param cLayout, caracter, layout que será exportado

@author Karen Honda
@since 21/11/2017
@version P12
/*/
//-------------------------------------------------------------------	
Function FFinIniVar(cFilQry, cTipoSaida, nHandle, aWizard, aFils, aResWiz2, aResWiz3, aResWiz4, aResWiz5, cLayout)

//Seta static que a execução está sendo chamada pelo extrator fiscal
lExtFiscal := .T.
Aadd(aFils,cFilQry )

//Se mudar de filial, refaz a query dos titulos 
If cFilFiscal != cFilAnt
	lPagQry := .F.
	lRecQry := .F.
EndIf

// Parametros do titulo a receber
aResWiz2[1]	 := Val(aWizard[1][1]) //Considera Data 1 - Data de Contabilização (EMIS1) 2-Data de Emissão (EMISSAO)
aResWiz2[2]	 := aWizard[1][2] //Data de
aResWiz2[3]	 := aWizard[1][3] //Data até
aResWiz2[4]  := 4	//Tipo de Pessoa	"1-Pessoa Física","2-Pessoa Jurídica","3-Todas"
aResWiz2[5]	 := ""//Cliente De
aResWiz2[6]	 := ""//Cliente Ate
aResWiz2[7]	 := ""//Loja De
aResWiz2[8]	 := ""//Loja Ate
aResWiz2[9]	 := aWizard[1][4] // Nota fiscal de
aResWiz2[10] := aWizard[1][5] // Nota fiscal Ate	

// Parametros do titulo a pagar e baixas 
aResWiz3[1]	:= Val(aWizard[2][1]) //Considera Data 1 - Emissão Digita. (EMIS1) 2-Emissão Real (EMISSAO)
aResWiz3[2]	:= 3 //Considera Data "1-Data Vencto Real (VENCREA)", "2-Data Vencto (VENCTO)", "3-Data baixa (BAIXA)"
aResWiz3[3]	:= aWizard[2][2]//Data de
aResWiz3[4]	:= aWizard[2][3]//Data até
aResWiz3[5]	:= 4
aResWiz3[6]	:= ""
aResWiz3[7]	:= ""
aResWiz3[8]	:= ""
aResWiz3[9]	:= ""
aResWiz3[10]:= aWizard[1][4] // Nota fiscal de
aResWiz3[11]:= aWizard[1][5] // Nota fiscal Ate

//Parametros tipo de saida	
aResWiz4[1] := Val(cTipoSaida)
aResWiz4[2] := ""
aResWiz4[3] := ""
aResWiz4[4] := If(Empty(nHandle), 0, nHandle)
	
	
// Parametros layout
aResWiz5 := {.F., .F., .F., .F., .F., .F., .F., .F.  }	
If  cLayout == "T001AB"
	aResWiz5[1] := .T. // T001AB
ElseIf	cLayout == "T003"	
	aResWiz5[2] := .T. // T003
ElseIf cLayout == "T154"
	aResWiz5[3] := .T. // T154CR
	aResWiz5[4] := .T. // T154CP
	aResWiz5[5] := .T. // T154AA
ElseIf cLayout == "T157"
	aResWiz5[8] := .T.	// T157
EndIf

Return	

//-------------------------------------------------------------------
/*/{Protheus.doc} FFinExtFim 
Chamada pelo extrator fiscal para finalizar a extração e fechar as tabelas do fin
@author Karen Honda
@since 21/11/2017
@version P12
/*/
//-------------------------------------------------------------------
Function FFinExtFim()
	If !Empty(cAliasRQry)
		(cAliasRQry)->(DBCloseArea())
		cAliasRQry := nil
	Endif	
		
	If !Empty(cAliasPQry)
		(cAliasPQry)->(DBCloseArea())
		cAliasPQry := nil
	EndIf	
	
	FTmpClean()	
	
	aSize(aT157Env,0)
	aT157Env := {}

	aSize(aT001ABEnv,0)
	aT001ABEnv := {}

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FFinExtOK 
Chamada pelo extrator fiscal para verificar se o ambiente está atualizado para poder chamar o fin
@author Karen Honda
@since 21/11/2017
@version P12
/*/
//-------------------------------------------------------------------
Function FFinExtOK()
Local lRet := .T.
If AliasInDic("FKG")
	If FKG->(FieldPos("FKG_CALCUL")) == 0
		lRet := .F.
	EndIf 
Else
	lRet := .F. 
EndIf
Return lRet