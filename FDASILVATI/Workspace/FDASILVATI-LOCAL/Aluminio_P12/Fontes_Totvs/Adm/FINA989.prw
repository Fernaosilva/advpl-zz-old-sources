#Include 'Protheus.ch'

Static nTamFil    := TamSx3( "E2_FILIAL" )[1]
Static nTamE2Pref := TamSx3( "E2_PREFIXO" )[1]
Static nTamE2Num  := TamSx3( "E2_NUM" )[1]
Static nTamE2Par  := TamSx3( "E2_PARCELA" )[1]
Static nTamE2Tipo := TamSx3( "E2_TIPO" )[1]
Static	nTamE2For  := TamSx3("E2_FORNECE")[1]
Static nTamE2Lj   := TamSx3("E2_LOJA")[1]

Static nTamE1Pref := TamSx3( "E1_PREFIXO" )[1]
Static nTamE1Num  := TamSx3( "E1_NUM" )[1]
Static nTamE1Par  := TamSx3( "E1_PARCELA" )[1]
Static nTamE1Tipo := TamSx3( "E1_TIPO" )[1]
Static	nTamE1Cli  := TamSx3("E1_CLIENTE")[1]
Static nTamE1Lj   := TamSx3("E1_LOJA")[1]

Static nTamFTDoc  := TamSx3( "FT_NFISCAL" )[1]
Static nTamFTSer  := TamSx3( "FT_SERIE" )[1]
Static nTamF2Tip  := TamSx3( "F2_TIPO" )[1]

Static nTamNumPro := TAMSX3("C1G_NUMPRO")[1]
Static nTamDescr  := TAMSX3("C1G_DESCRI")[1]
Static nTamIDSEJU := TAMSX3("CCF_IDSEJU")[1]
Static nTamVara   := TAMSX3("C1G_VARA")[1]
Static nTamCodC18 := TAMSX3("C18_CODIGO")[1]
Static lMotNif    := SA2->(FieldPos("A2_MOTNIF")) > 0 
Static cBDname	:= Upper( TCGetDB() )
Static cSrvType := TcSrvType()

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
Default aResWiz3 := {}
Default aResWiz4 := {}
Default lEnd := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quando for chamado via JOB, as informacoes do WIZARD serao passadas como pergunte³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lJob := IsBlind() )
	Aadd(aFils,{.T., cFilAnt} )
	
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
	aResWiz2[7]	:= MV_PAR07 // Prefixo De
	aResWiz2[8]	:= MV_PAR08	// Prefixo Ate		
	aResWiz2[9]	:= MV_PAR09  // Numero de
	aResWiz2[10]	:= MV_PAR10	// Numero Ate		
	
	// alimenta array das respostas da tela de Wizard 3
	aResWiz3[1]	:= MV_PAR11	//// Considera data 1-Emissão Digita. (EMIS1) 2-Emissão Real (EMISSAO)
	aResWiz3[2]	:= MV_PAR12  // Data de 
	aResWiz3[3]	:= MV_PAR13 // Data Ate
	aResWiz3[4]	:= MV_PAR14 //"Considera Data Pagamento "1-Data Vencto Real (VENCREA)", "2-Data Vencto (VENCTO)", "3-Data baixa (BAIXA)"
	aResWiz3[5]	:= MV_PAR15 // "Pagamentos até"
	aResWiz3[6]	:= MV_PAR16 //1-Pessoa Física","2 -Pessoa Jurídica","3-Estrangeiro","4-Todas"
	aResWiz3[7]	:= MV_PAR17 // Fornecedor de 
	aResWiz3[8]	:= MV_PAR18	// Fornecedor ate 				
	aResWiz3[9]	:= MV_PAR19 // Prefixo de 
	aResWiz3[10]	:= MV_PAR20	// Prefixo ate		
	aResWiz3[11]	:= MV_PAR21 // Numero de
	aResWiz3[12]	:= MV_PAR22 // Numero ate			

	aResWiz4[1]	:= MV_PAR23 //Tipo de saída "1-Arquivo TXT", "2-Banco-a-Banco"
	aResWiz4[2]	:= MV_PAR24 // Diretório Arquivo Destino
	aResWiz4[3]	:= MV_PAR25 //Nome do arquivo destino RetFileName(MV_PAR24)
	
	aResWiz5[1] := .T.
	aResWiz5[2] := .T.
	aResWiz5[3] := If(MV_PAR26 == 1, .T., .F.) // EXPORTAR T154-CADASTRO DE TITULOS A RECEBER
	aResWiz5[4] := If(MV_PAR27 == 1 .or. MV_PAR28 == 1, .T., .F.) // EXPORTAR T154-CADASTRO DE TITULOS A PAGAR
	aResWiz5[5] := If(MV_PAR28 == 1, .T., .F.) // EXPORTAR T154AA-PAGAMENTOS DE TITULOS
	aResWiz5[6] := If(MV_PAR28 == 1, .T., .F.) // EXPORTAR T154AB-TRIBUTOS DE PAGAMENTOS DE TITULOS
	
	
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


// para integração do taf
Private cTpSaida := "2"	// "1-TXT MILE","2-Banco-a-banco","3-Nativo"
Private aDadosST1 := {} //utilizado pelas funcoes do TAF na gravacao dos dados na ST1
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
Private cPrefE1De  := ""
Private cPrefE1Ate := ""
Private cNumE1De   := ""
Private cNumE1Ate  := ""

//respostas dos perguntes do wizard contas a receber
Private nTpPgEmis := 1
Private dDataPgDe  := CTOD("  /  /    ")
Private dDataPgAte := CTOD("  /  /    ")
Private nTpPgData := 1
Private dDataBxAte := CTOD("  /  /    ")
Private nTpPgPessoa:= 1
Private cForDe		:= ""
Private cForAte		:= ""
Private cPrefE2De	:= ""
Private cPrefE2Ate	:= ""
Private cNumE2De	:= ""
Private cNumE2Ate	:= ""

Private cSubstSQL := ""
Private cIsNullSQL := ""
Private lIntTAF    := FindFunction("TAFExstInt") .AND. TAFExstInt() // Verifica Intergacao NATIVA Protheus x TAF
Private lGerT154AA := .T.
Private lGerT154AB := .T. 



Default nRecno   := 0
Default nCarteira:= 3 
Default aFils    := {}
Default aResWiz2 := {} 
Default aResWiz3 := {}
Default aResWiz4 := {}
Default aResWiz5 := Array(6)
Default oProcess := Nil

If Len(aResWiz4) > 1
	cTpSaida := Alltrim(Str(aResWiz4[1]))
	cDirSystem := Alltrim(aResWiz4[2])
	cNomeArq :=  Alltrim(aResWiz4[3])

EndIf

If cTpSaida == "2" //"2-Banco-a-banco"
	
	dbUseArea( .T.,"TOPCONN","TAFST1","TAFST1",.T.,.F.) //Abre Exclusivo
	
	lOpenST1 := Select("TAFST1") > 0
	
	If !lOpenST1
		MsgAlert( " Não foi encontrada e/ou não foi possivel a abertura Exclusiva da tabela TAFST1 no mesmo Ambiente de ERP!" )
		Return .F.
	Endif
EndIf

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

If Len(aResWiz2) > 1 // Parametros do titulo a receber
	nTpEmData 	:= aResWiz2[1]	//Considera Data 1 - Emissão Digita. (EMIS1) 2-Emissão Real (EMISSAO)
	dDataEmDe 	:= aResWiz2[2]	//Data de
	dDataEmAte	:= aResWiz2[3]	//Data até
	nTpEmPessoa:= aResWiz2[4]	//Tipo de Pessoa	"1-Pessoa Física","2-Pessoa Jurídica","3-Todas"
	cCliDe     := aResWiz2[5]	//Cliente De
	cCliAte    := aResWiz2[6]	//Cliente Ate
	cPrefE1De	:= aResWiz2[7]	//Prefixo De
	cPrefE1Ate	:= aResWiz2[8]	//Prefixo Ate
	cNumE1De	:= aResWiz2[9]	//Numero De
	cNumE1Ate	:= aResWiz2[10]	//Numero Ate
				
EndIf

If Len(aResWiz3) > 1 // Parametros do titulo a pagar e baixas 

	nTpPgEmis	:= aResWiz3[1]	//Considera Data 1 - Emissão Digita. (EMIS1) 2-Emissão Real (EMISSAO)
	dDataPgDe 	:= aResWiz3[2]	//Data de
	dDataPgAte	:= aResWiz3[3]	//Data até
	nTpPgData 	:= aResWiz3[4]	//Considera Data "1-Data Vencto Real (VENCREA)", "2-Data Vencto (VENCTO)", "3-Data baixa (BAIXA)"
	dDataBxAte	:= aResWiz3[5]	//Pagamentos até
	nTpPgPessoa:= aResWiz3[6]	//Tipo de Pessoa	"1-Pessoa Física","2-Pessoa Jurídica","3-Todas"
	cForDe     := aResWiz3[7]	//Cliente De
	cForAte    := aResWiz3[8]	//Cliente Ate
	cPrefE2De	:= aResWiz3[9]	//Prefixo De
	cPrefE2Ate	:= aResWiz3[10]	//Prefixo Ate
	cNumE2De	:= aResWiz3[11]	//Numero De
	cNumE2Ate	:= aResWiz3[12]	//Numero Ate
			
EndIf

If Empty(aFils)
	Aadd(aFils,{.T., cFilAnt} )
EndIf

If cTpSaida == "1"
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
		aResWiz5[5] := .F.
		aResWiz5[6] := .F.
	ElseIf nCarteira == 1
		aResWiz5[3] := .F.
		aResWiz5[4] := .T.
		aResWiz5[5] := .T.
		aResWiz5[6] := .T.
	EndIf
EndIf


If aResWiz5[3] .and. aResWiz5[4]
	nCarteira := 3 // todas
ElseIf aResWiz5[3]
	nCarteira := 2 // receber
ElseIf	 aResWiz5[4]
	nCarteira := 1 // pagar
EndIf
lGerT154AA := aResWiz5[5]
lGerT154AB := aResWiz5[6]

For nFil := 1 To Len( aFils )
		
	If	!aFils[ nFil ][1]
		oProcess:IncRegua1()
		Loop
	EndIf
	cFilAnt := aFils[ nFil ][2]
		
	If oProcess <> Nil
		oProcess:SetRegua1(Len(aFils))
		oProcess:IncRegua1("Processando Filial: " + cFilAnt)
		oProcess:SetRegua2(6)
		oProcess:IncRegua2( "Gerando Registro " + "T001-Informações do contribuinte..." ) //"Gerando Registro "
	Endif		

	lRet := FExpT001()

	If aResWiz5[1]
		If oProcess <> Nil
			oProcess:IncRegua2( "Gerando Registro " + "T001AB-Processos judiciais..." ) //"Gerando Registro "
		Endif		

		lRet := FExpT001AB(nRecno,nCarteira)
	EndIf
	
	If aResWiz5[2]
		If oProcess <> Nil
			oProcess:IncRegua2( "Gerando Registro " + "T003-Participantes..." ) //"Gerando Registro "
		Endif		

		lRet := FExpT003(nRecno,nCarteira)
	EndIf
		
	If aResWiz5[3]	
		If nCarteira == 2 .OR. nCarteira == 3
			If oProcess <> Nil	
				oProcess:IncRegua2( "Gerando Registro " + "T154-Titulos a receber..." ) //"Gerando Registro "
			EndIf

			//Exportação INSS contas a receber
			// Registro 2010-2030
			lRet := FExpT154CR(nRecno )

		EndIf
	EndIf
	If aResWiz5[4]	
		If nCarteira == 1 .OR. nCarteira == 3
			If oProcess <> Nil	
				oProcess:IncRegua2( "Gerando Registro " + "T154-Titulos a pagar..." ) //"Gerando Registro "
			EndIf
			//Exportação INSS contas a pagar 
			// Registro 2020-2040
			lRet := FExpT154CP(nRecno,oProcess)
		EndIf
	EndIf
Next nFil	

If cTpSaida == '1'
	FClose(nHdlTxt)
Endif	

If lOpenST1
	TAFST1->(DbCloseArea())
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

	nRetDir := MakeDir( cDirSystem )
	cNomeDir := ""
	If nRetDir != 0
		Help( ,,"CRIADIR",, "Não foi possível criar o diretório. Erro: " + cValToChar( FError() ) , 1, 0 )
	EndIf
Else
	If MsgYesNo("Já existe um arquivo de mesmo nome, deseja substituir?")
		nRetDir := FErase(cNomeDir)
		
		If nRetDir != 0
			cNomeDir := ""
			Help( ,,"DELARQ",, "Não foi possível recriar o arquivo. Erro: " + cValToChar( FError() ) , 1, 0 )
		EndIf
	Else	
		cNomeDir := ""
	EndIf		
EndIf

If !Empty( cNomeDir )
	nHdl :=  MsFCreate( cNomeDir )
	
	If nHdl < 0
		Help( ,,"CRIAARQ",, "Não foi possível criar o arquivo. Erro: " + cValToChar( FError() ) , 1, 0 )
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
		cReg,; // Registro T001-Cadastro de empresas
		cEmpAnt+cFilAnt,;//FILIAL
		"",; // EMAIL
		"",; // COD_FEBRABAN
		"",; // CRT
		"",; // IND_ESCRIT
		"",; // INI_VALIDADE
		"",; // FIM_VALIDADE
		"",; //CLASS_TRIB
		"",; // IND_ESCRITUR
		"",; // IND_DESONER
		"",; //IND_ACORDO
		"",; //NM_CONTATO
		"",; //CPF_CONTATO
		"",; // FONE FIXO		 
		"",; //FONE CEL
		"",; //EMAIL CONTATO
		"" } ) ) //ND_SIT_PJ
		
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
Function FExpT001AB(nRecno,nCarteira)
Local cQuery := ""
Local lRet := .T.
Local cPrefixCpo := ""
Local cAliasTrb := GetNextAlias()

Local aRegs    := {}
Local cReg     := "T001AB" // código do registro no TAF
Local cFilialTAF:= ""
Local lGeraT1AB := .T.
Default nRecno := 0
Default nCarteira := 3

cQuery += " SELECT DISTINCT A.* FROM ( "

If nCarteira == 1 .OR. nCarteira == 3
	//Processos da carteira a pagar
	cQuery += "SELECT CCF.CCF_NUMERO, "
	cQuery += "CCF.CCF_IDSEJU, CCF.CCF_IDVARA, CCF.CCF_NATJU, CCF.CCF_DESCJU, CCF.CCF_DTSENT," 
	cQuery += "CCF.CCF_TIPO,CCF.CCF_NATAC, CCF.CCF_DTADM,CCF.CCF_UF,CCF.CCF_CODMUN,CCF.CCF_MOTSUS,CCF.CCF_TPCOMP "
	cQuery += "FROM " + RetSqlName("FKG") + " FKG, " + RetSqlName("CCF") +" CCF, " + RetSqlName("FK7") +" FK7 " 
	cQuery += "," + RetSqlName("SE2") + " SE2, " + RetSqlName("SA2") + " SA2 "
	cPrefixCpo := "SE2.E2"	
	cQuery += "WHERE " 
	cQuery += "FKG_FILIAL = '" + xFilial("FKG") + "' "
	cQuery += "AND FKG.FKG_TPATRB = '004   ' "
	cQuery += "AND CCF.CCF_FILIAL = '" + xFilial("CCF") + "' "
	cQuery += "AND FKG.FKG_NUMPRO = CCF.CCF_NUMERO "
	cQuery += "AND CCF.D_E_L_E_T_ = ' ' "
	cQuery += "AND FK7.FK7_FILIAL = '" + xFilial("FK7") + "' "
	cQuery += "AND FKG.FKG_IDDOC = FK7.FK7_IDDOC "
	cQuery += "AND FK7.FK7_ALIAS = 'SE2' "
	cQuery += "AND FK7.D_E_L_E_T_ = ' ' "
	cQuery += "AND FKG.D_E_L_E_T_ = ' ' "
	
	cQuery += " AND "
	cQuery += "SE2.E2_FILIAL 	= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,1," +STR(nTamFil) + ")) AND "	
	cQuery += "SE2.E2_PREFIXO 	= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+2) +"," + STR(nTamE2Pref) + ")) AND "
	cQuery += "SE2.E2_NUM 		= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE2Pref+3) +"," + STR(nTamE2Num) + ")) AND "
	cQuery += "SE2.E2_PARCELA 	= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE2Pref+nTamE2Num+4)+","+STR(nTamE2Par)+")) AND "
	cQuery += "SE2.E2_TIPO 		= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE2Pref+nTamE2Num+nTamE2Par+5)+","+STR(nTamE2Tipo)+")) AND "
	cQuery += "SE2.E2_FORNECE 	= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE2Pref+nTamE2Num+nTamE2Par+nTamE2Tipo+6)+","+STR(nTamE2For)+")) AND "
	cQuery += "SE2.E2_LOJA 		= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE2Pref+nTamE2Num+nTamE2Par+nTamE2Tipo+nTamE2For+7)+","+STR(nTamE2Lj)+")) AND "
	cQuery += "SE2.D_E_L_E_T_ = ' ' "
	
	cQuery += "AND SA2.A2_FILIAL = '" + xFilial("SA2") + "' "
	cQuery += "AND SE2.E2_FORNECE = SA2.A2_COD  "
	cQuery += "AND SE2.E2_LOJA = SA2.A2_LOJA  "
	cQuery += "AND SA2.D_E_L_E_T_ = ' ' "
	If nRecno > 0
		cQuery += "AND SE2.R_E_C_N_O_ = " + Str(nRecno) + "  " 	
	Else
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

		If !Empty(cPrefE2De)
			cQuery += "AND SE2.E2_PREFIXO >= '" + cPrefE2De + "' "	
		EndIf
		If !Empty(cPrefE2Ate)
			cQuery += "AND SE2.E2_PREFIXO <= '" + cPrefE2Ate + "' "	
		EndIf
		
		If !Empty(cNumE2De)
			cQuery += "AND SE2.E2_NUM >= '" + cNumE2De + "' "	
		EndIf
		If !Empty(cNumE2Ate	)
			cQuery += "AND SE2.E2_NUM <= '" + cNumE2Ate + "' "	
		EndIf
	
		cQuery += " AND ("
		If !Empty(dDataPgDe) .And. !Empty(dDataPgAte)
			
			If nTpPgEmis == 1
				cQuery += " ( SE2.E2_EMIS1 >= '" + Dtos(dDataPgDe ) + "' AND SE2.E2_EMIS1 <= '" + Dtos(dDataPgAte) + "')  "
			ElseIf nTpPgEmis == 2
				cQuery += " ( SE2.E2_EMISSAO >= '" + Dtos(dDataPgDe) + "' AND SE2.E2_EMISSAO <= '" + Dtos(dDataPgAte) + "')   "
			EndIf	
		EndIf
		
				
		cQuery += " OR EXISTS (SELECT SE5.E5_NUMERO FROM " + RetSqlName("SE5") + " SE5 "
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
		If !Empty(dDataBxAte) 
			If nTpPgData == 3 // baixa  		
				cQuery += " 	AND SE5.E5_DATA <= '" + Dtos(dDataBxAte) + "' "
			ElseIf nTpPgData == 1
				cQuery += " AND SE2.E2_VENCREA <= '" + Dtos(dDataBxAte) + "' "
			ElseIf nTppgData == 2
				cQuery += "AND SE2.E2_VENCTO <= '" + Dtos(dDataBxAte) + "' "
			EndIf	
		EndIf
		
		cQuery += " )) "
		
	EndIf	
	
EndIf
If  nCarteira == 3
	cQuery += " UNION  "
EndIf

If nCarteira == 2 .OR. nCarteira == 3
	cQuery += "SELECT CCF.CCF_NUMERO, "
	cQuery += "CCF.CCF_IDSEJU, CCF.CCF_IDVARA, CCF.CCF_NATJU, CCF.CCF_DESCJU, CCF.CCF_DTSENT," 
	cQuery += "CCF.CCF_TIPO,CCF.CCF_NATAC, CCF.CCF_DTADM,CCF.CCF_UF,CCF.CCF_CODMUN,CCF.CCF_MOTSUS,CCF.CCF_TPCOMP "
	cQuery += "FROM " + RetSqlName("FKG") + " FKG, " + RetSqlName("CCF") +" CCF, " + RetSqlName("FK7") +" FK7 " 
	cQuery += "," + RetSqlName("SE1") + " SE1, " + RetSqlName("SA1") + " SA1 "
	 
	cQuery += "WHERE " 
	cQuery += "FKG_FILIAL = '" + xFilial("FKG") + "' "
	cQuery += "AND FKG.FKG_TPATRB = '004   ' "
	cQuery += "AND CCF.CCF_FILIAL = '" + xFilial("CCF") + "' "
	cQuery += "AND FKG.FKG_NUMPRO = CCF.CCF_NUMERO "
	cQuery += "AND CCF.D_E_L_E_T_ = ' ' "
	cQuery += "AND FK7.FK7_FILIAL = '" + xFilial("FK7") + "' "
	cQuery += "AND FKG.FKG_IDDOC = FK7.FK7_IDDOC "
	cQuery += "AND FK7.FK7_ALIAS = 'SE1' "
	cQuery += "AND FK7.D_E_L_E_T_ = ' ' "
	cQuery += "AND FKG.D_E_L_E_T_ = ' ' "
	
	cQuery += " AND "
	cQuery += " SE1.E1_FILIAL 	= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,1," +STR(nTamFil) + ")) AND "	
	cQuery += " SE1.E1_PREFIXO 	= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+2) +"," + STR(nTamE1Pref) + ")) AND "
	cQuery += " SE1.E1_NUM 		= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE1Pref+3) +"," + STR(nTamE1Num) + ")) AND "
	cQuery += " SE1.E1_PARCELA 	= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE1Pref+nTamE1Num+4)+","+STR(nTamE1Par)+")) AND "
	cQuery += " SE1.E1_TIPO 		= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE1Pref+nTamE1Num+nTamE1Par+5)+","+STR(nTamE1Tipo)+")) AND "
	cQuery += " SE1.E1_CLIENTE 	= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE1Pref+nTamE1Num+nTamE1Par+nTamE1Tipo+6)+","+STR(nTamE1Cli)+")) AND "
	cQuery += " SE1.E1_LOJA 		= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE1Pref+nTamE1Num+nTamE1Par+nTamE1Tipo+nTamE1Cli+7)+","+STR(nTamE1Lj)+")) "
	cQuery += "AND SE1.D_E_L_E_T_ = ' ' "
	
	cQuery += "AND SA1.A1_FILIAL = '" + xFilial("SA1") + "' "
	cQuery += "AND SE1.E1_CLIENTE = SA1.A1_COD "
	cQuery += "AND SE1.E1_LOJA = SA1.A1_LOJA "
	cQuery += "AND SA1.D_E_L_E_T_ = ' ' "
	 
	If nRecno > 0
		cQuery += "AND SE1.R_E_C_N_O_ = " + Str(nRecno) + "  " 	
	Else
		If !Empty(dDataEmDe) .And. !Empty(dDataEmAte)
			If nTpEmData == 1
				cQuery += "AND ( SE1.E1_EMIS1 >= '" + Dtos(dDataEmDe) + "' AND SE1.E1_EMIS1 <= '" + Dtos(dDataEmAte) + "')  "
			ElseIf nTpEmData == 2
				cQuery += "AND ( SE1.E1_EMISSAO >= '" + Dtos(dDataEmDe) + "' AND SE1.E1_EMISSAO <= '" + Dtos(dDataEmAte) + "')  "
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

		If !Empty(cPrefE1De)
			cQuery += "AND SE1.E1_PREFIXO >= '" + cPrefE1De + "' "	
		EndIf
		If !Empty(cPrefE1Ate)
			cQuery += "AND SE1.E1_PREFIXO <= '" + cPrefE1Ate + "' "	
		EndIf
		
		If !Empty(cNumE1De)
			cQuery += "AND SE1.E1_NUM >= '" + cNumE1De + "' "	
		EndIf
		If !Empty(cNumE1Ate	)
			cQuery += "AND SE1.E1_NUM <= '" + cNumE1Ate + "' "	
		EndIf
		
		
	EndIf	

EndIf

cQuery += " ) A  "
	

dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasTrb,.F.,.T.)

While (cAliasTrb)->( !Eof() ) 

	lGeraT1AB := .T.
	If lIntTAF
		cFilialTAF:= FTafGetFil( allTrim( cEmpAnt ) + allTrim( cFilAnt ) , {} , "C1G" )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se no TAF o registro existe e não ha alteracoes. ³
		//³Caso exista e nao haja alteracoes nos campos,NAO geramos  ³
		//³o registro na TAFST1 para a integracao.                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If C1G->( MsSeek( cFilialTAF + PadR( (cAliasTrb)->CCF_NUMERO , nTamNumPro ) + (cAliasTrb)->CCF_TIPO ))
			
			If C1G->C1G_DESCRI  == PadR((cAliasTrb)->CCF_DESCJU, nTamDescr).And. ;
				Substr(C1G->C1G_SECJUD,1,nTamIDSEJU) == (cAliasTrb)->CCF_IDSEJU .And. ;
				C1G->C1G_VARA   == PadR((cAliasTrb)->CCF_IDVARA, nTamVara)  .And. ;
				C1G->C1G_DTSENT == SToD((cAliasTrb)->CCF_DTSENT).And. ;
				C1G->C1G_DTADM  == SToD((cAliasTrb)->CCF_DTADM) 
				
				If !Empty((cAliasTrb)->CCF_NATJU)
					If C18->( MsSeek( xFilial("C18") + C1G->C1G_ACAJUD ) )
						If C18->C18_CODIGO == PadR( (cAliasTrb)->CCF_NATJU , nTamCodC18)
							lGeraT1AB := .F.
						EndIf
					EndIf
				Else
					lGeraT1AB := .F.
				EndIf
				
				If !Empty((cAliasTrb)->CCF_NATAC )
					If C19->( MsSeek( xFilial("C19") + C1G->C1G_INRCFE ) )
						If C19->C19_CODIGO == PadR((cAliasTrb)->CCF_NATAC , nTamCodC18)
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
		(cAliasTrb)->( Aadd( aRegs, {  cReg,; //REGISTRO):
		CCF_NUMERO,; //NUM_PROC
		CCF_TIPO,; //IND_PROC
		CCF_DESCJU,; //DESCRI_RESUMIDA
		CCF_IDSEJU,; //ID_SEC_JUD
		CCF_IDVARA,; //ID_VARA
		CCF_NATJU,;  //IND_NAT_ACAO_JUSTICA
		CCF_DESCJU,; //DESC_DEC_JUD
		CCF_DTSENT,; //DT_SENT_JUD
		CCF_NATAC,;  //IND_NAT_ACAO_RECEITA
		CCF_DTADM,;  //DT_DEC_ADM
		Iif(CCF_TPCOMP=="1","2","1"),; //IND_TP_PROC 1-Administrativo 2 - Judicial
		FDeParaTAF( "CCF_MOTSUS", {CCF_MOTSUS} ),; //CCF_MOTSUS - IND_SUSPENS -Indicativo de suspensão da exigibilidade
		"2",;//CCF_INDDEP - IND_DEPOSITO- Indicativo de deposito do montante integral
		CCF_UF,; 		 // UF_VARA
		CCF_CODMUN,; //COD_MUN_VARA
		"1";//CCF_INDAUT-IND_AUTORIA- Indicativo de autoria
		 } ) )
		
		FConcTxt( aRegs,nHdlTxt )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTpSaida == "2" 
			FConcST1()
		EndIf
	EndIf
	(cAliasTrb)->( DbSkip() )
	
EndDo

(cAliasTrb)->(DBCloseArea())
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FExpT003 
Gera os registros do Layout FExpT003 - Participantes (Fornecedores e Clientes) 

@return lRet Retorna .t. para final de execução

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------
Function FExpT003(nRecno,nCarteira)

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
Local cIndNif    := ""
Local aRegs      := {}
Local cReg         := "T003"

Local cQuery 		:= ""
Local cAliasQry := GetNextAlias()
Local lRet := .T.

Local cFilialTAF:= ""
Local lGeraT003 := .T.

Local cSepAba    := If("|"$MVABATIM,"|",",")

Default nRecno := 0
Default nCarteira := 3

DbSelectArea("C1H")   
C1H->(DbSetOrder(1))

DbSelectArea("C07")   
C07->(DbSetOrder(3))

DbSelectArea("C08")   
C08->(DbSetOrder(3))

DbSelectArea("C09")   
C09->(DbSetOrder(3))

DbSelectArea("AIF")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montando a Estrutura da Query³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If nCarteira == 1 .or. nCarteira == 3
	
	cQuery += "SELECT SA2.A2_FILIAL FILIAL, SA2.A2_COD COD, SA2.A2_LOJA LOJA, SA2.A2_NOME NOME, SA2.A2_CODPAIS PAIS," 
	cQuery += "SA2.A2_CGC CGC, SA2.A2_INSCR INSCR, SA2.A2_COD_MUN CODMUN, ' ' SUFRAMA, SA2.A2_END ENDER," 
	cQuery += "SA2.A2_COMPLEM COMPLEM, SA2.A2_BAIRRO BAIRRO, SA2.A2_EST EST, SA2.A2_CEP CEP, SA2.A2_DDD DDD," 
	cQuery += "SA2.A2_TEL TEL, SA2.A2_FAX FAX, SA2.A2_EMAIL EMAIL, SA2.A2_TIPO PESSOA, 'FOR' CLIFOR,"
	cQuery += "SA2.A2_NIFEX NIF,  SA2.A2_BREEX RELFONTE,"
	If lMotNif
		cQuery += " SA2.A2_MOTNIF INDNIF, "
	Else
		cQuery += " ' ' INDNIF,"	
	EndIf	 
	cQuery += "SA2.A2_PAISEX PAISEX,SA2.A2_LOGEX ENDEX,  SA2.A2_NUMEX NUMEX, SA2.A2_COMPLR COMPLEX, SA2.A2_BAIEX BAIEX, SA2.A2_ESTEX ESTEX,SA2.A2_CIDEX MUNEX, SA2.A2_POSEX CEPEX, SA2.A2_TELRE TELEX "
	cQuery += "FROM " + RetSqlName("SA2") + " SA2 "
	cQuery += "WHERE SA2.A2_FILIAL ='" + xFilial("SA2")    +"' "
	cQuery += "AND SA2.D_E_L_E_T_ = ' ' "
	cQuery += "AND EXISTS (SELECT 1 FROM " + RetSqlName("SE2") + " SE2 "
	cQuery += "WHERE SE2.E2_FILIAL ='" + xFilial("SE2")    +"' "
	cQuery += "AND SE2.E2_FORNECE = SA2.A2_COD "
	cQuery += "AND SE2.E2_LOJA = SA2.A2_LOJA "
	cQuery += "AND SE2.D_E_L_E_T_ = ' '  "
	cQuery += "AND SE2.E2_TIPO NOT IN " + FormatIn(MVABATIM,cSepAba) + " "
	cQuery += "AND SE2.E2_TIPO NOT IN " + FormatIn(MVIRABT+"|"+MVCSABT+"|"+MVCFABT+"|"+MVPIABT+"|"+MVISS+"|"+MVTAXA+"|"+MVTXA+"|"+MVINSS+"|"+"SES","|")  + " "	
	If nRecno > 0
		cQuery += "AND SE2.R_E_C_N_O_ = " + Str(nRecno) + "  " 	
	Else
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

		If !Empty(cPrefE2De)
			cQuery += "AND SE2.E2_PREFIXO >= '" + cPrefE2De + "' "	
		EndIf
		If !Empty(cPrefE2Ate)
			cQuery += "AND SE2.E2_PREFIXO <= '" + cPrefE2Ate + "' "	
		EndIf
		
		If !Empty(cNumE2De)
			cQuery += "AND SE2.E2_NUM >= '" + cNumE2De + "' "	
		EndIf
		If !Empty(cNumE2Ate	)
			cQuery += "AND SE2.E2_NUM <= '" + cNumE2Ate + "' "	
		EndIf
	
		cQuery += " AND ("
		If !Empty(dDataPgDe) .And. !Empty(dDataPgAte)
			
			If nTpPgEmis == 1
				cQuery += " ( SE2.E2_EMIS1 >= '" + Dtos(dDataPgDe ) + "' AND SE2.E2_EMIS1 <= '" + Dtos(dDataPgAte) + "')  "
			ElseIf nTpPgEmis == 2
				cQuery += " ( SE2.E2_EMISSAO >= '" + Dtos(dDataPgDe) + "' AND SE2.E2_EMISSAO <= '" + Dtos(dDataPgAte) + "')   "
			EndIf	
		EndIf
		
				
		cQuery += " OR EXISTS (SELECT SE5.E5_NUMERO FROM " + RetSqlName("SE5") + " SE5 "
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
		If !Empty(dDataBxAte) 
			If nTpPgData == 3 // baixa  		
				cQuery += "AND SE5.E5_DATA <= '" + Dtos(dDataBxAte) + "' "
			ElseIf nTpPgData == 1
				cQuery += "AND SE2.E2_VENCREA <= '" + Dtos(dDataBxAte) + "' "
			ElseIf nTppgData == 2
				cQuery += "AND SE2.E2_VENCTO <= '" + Dtos(dDataBxAte) + "' "
			EndIf	
		EndIf
		
		cQuery += " ))"

	EndIf
	cQuery += ")"
EndIf		
If nCarteira == 2 .or. nCarteira == 3
	If nCarteira == 3 
		cQuery += " UNION "
	EndIf
	
	cQuery += "SELECT SA1.A1_FILIAL FILIAL, SA1.A1_COD COD, SA1.A1_LOJA LOJA, SA1.A1_NOME NOME, SA1.A1_CODPAIS PAIS," 
	cQuery += "SA1.A1_CGC CGC, SA1.A1_INSCR INSCR, SA1.A1_COD_MUN CODMUN, SA1.A1_SUFRAMA SUFRAMA, SA1.A1_END ENDER, "
	cQuery += "SA1.A1_COMPLEM COMPLEM, SA1.A1_BAIRRO BAIRRO, SA1.A1_EST EST, SA1.A1_CEP CEP, SA1.A1_DDD DDD, SA1.A1_TEL TEL," 
	cQuery += "SA1.A1_FAX FAX, SA1.A1_EMAIL EMAIL, SA1.A1_PESSOA PESSOA, 'CLI' CLIFOR, "
	cQuery += "' ' NIF,  ' ' RELFONTE, ' ' INDNIF, "
	cQuery += "' ' PAISEX, ' ' ENDEX,' ' NUMEX, ' ' COMPLEX, ' ' BAIEX, ' ' ESTEX,' ' MUNEX, ' ' CEPEX, ' ' TELEX "
	cQuery += "FROM " + RetSqlName("SA1") + " SA1 "
	cQuery += "WHERE SA1.A1_FILIAL  ='" + xFilial("SA1")    +"' "
	cQuery += "AND SA1.D_E_L_E_T_ = ' ' "
	cQuery += "AND EXISTS (SELECT 1 FROM " + RetSqlName("SE1") + " SE1 "
	cQuery += "WHERE "
	cQuery += "SE1.E1_FILIAL = '" + xFilial("SE1")    +"' "
	cQuery += "AND SE1.E1_CLIENTE = SA1.A1_COD "
	cQuery += "AND SE1.E1_LOJA = SA1.A1_LOJA "
	cQuery += "AND SE1.D_E_L_E_T_ = ' '  "
	cQuery += "AND SE1.E1_TIPO NOT IN " + FormatIn(MVABATIM,cSepAba) + " "
	cQuery += "AND SE1.E1_TIPO NOT IN " + FormatIn(MVIRABT+"|"+MVCSABT+"|"+MVCFABT+"|"+MVPIABT+"|"+MVISS+"|"+MVTAXA+"|"+MVTXA+"|"+MVINSS+"|"+"SES","|")  + " "	
	
	If nRecno > 0
		cQuery += "AND SE1.R_E_C_N_O_ = " + Str(nRecno) + "  " 	
	Else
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

		If !Empty(cPrefE1De)
			cQuery += "AND SE1.E1_PREFIXO >= '" + cPrefE1De + "' "	
		EndIf
		If !Empty(cPrefE1Ate)
			cQuery += "AND SE1.E1_PREFIXO <= '" + cPrefE1Ate + "' "	
		EndIf
		
		If !Empty(cNumE1De)
			cQuery += "AND SE1.E1_NUM >= '" + cNumE1De + "' "	
		EndIf
		If !Empty(cNumE1Ate	)
			cQuery += "AND SE1.E1_NUM <= '" + cNumE1Ate + "' "	
		EndIf
		
		
	EndIf	
	cQuery += ")"
EndIf

dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)

DbSelectArea( cAliasQry )
While (cAliasQry)->(!Eof())
	
	cCodPart  := ""
	cCpf      := ""
	cCgc      := ""
	cTpPessoa := ""
	cCodMun   := ""
	
	cCodPart := RetPartTAF((cAliasQry)->CLIFOR, (cAliasQry)->COD, (cAliasQry)->LOJA)
	
	// Verificar qual o Tipo de Pessoa e CPF/CGC
	If (cAliasQry)->CLIFOR $ "CLI|FOR" .And. AllTrim((cAliasQry)->PESSOA) <> "X" //Se tipo X(Outros), deve verificar se eh CPF ou CNPJ
		If AllTrim((cAliasQry)->PESSOA) == "F"
			cCpf := (cAliasQry)->CGC // CPF
			cTpPessoa := "1"
		ElseIf AllTrim((cAliasQry)->PESSOA) == "J"
			cCgc := (cAliasQry)->CGC // CGC
			cTpPessoa := "2"
		EndIf
		cPais 		:= (cAliasQry)->PAIS
		cEndereco	:= FisGetEnd( (cAliasQry)->ENDER, EST )[1] 
		cNum 		:= Iif( !Empty( FisGetEnd( (cAliasQry)->ENDER, EST )[2]) , FisGetEnd( (cAliasQry)->ENDER, EST )[3], "SN" )
		cComplem	:= (cAliasQry)->COMPLEM
		cBairro	:= (cAliasQry)->BAIRRO
		cUF 		:= (cAliasQry)->EST
		cCEP 		:= (cAliasQry)->CEP
		cTel 		:= (cAliasQry)->TEL
		cIndNif	:= ""
	Else
		If Len(AllTrim((cAliasQry)->CGC)) == 11
			cCpf := (cAliasQry)->CGC // CPF
			cTpPessoa := "1"
		ElseIf Len(AllTrim((cAliasQry)->CGC)) == 14
			cCgc := (cAliasQry)->CGC // CGC
			cTpPessoa := "2"
		EndIf
		cPais 		:= (cAliasQry)->PAISEX
		cEndereco	:= (cAliasQry)->ENDEX
		cNum 		:= Iif( !Empty( (cAliasQry)->NUMEX), (cAliasQry)->NUMEX, "SN" )
		cComplem	:= (cAliasQry)->COMPLEX
		cBairro	:= (cAliasQry)->BAIEX
		cUF 		:= "EX"
		cCEP 		:= (cAliasQry)->CEPEX
		cTel 		:= (cAliasQry)->TELEX
		cIndNif	:= IIf(!Empty((cAliasQry)->NIF),"1", IIf( (cAliasQry)->INDNIF == "1", "2", "3")  )
		
	EndIf
	cPais := padl(Alltrim(cPais),5,"0") 
	If (cAliasQry)->EST == "EX"
		cCodMun := "99999"
	Else
		cCodMun := (cAliasQry)->CODMUN
	EndIf
	
	lGeraT003 := .T.
	If lIntTAF
		cFilialTAF:= FTafGetFil( allTrim( cEmpAnt ) + allTrim( cFilAnt ) , {} , "C1H" )
		dbSelectArea(cAliasQry)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se no TAF o registro existe e não ha alteracoes. ³
		//³Caso exista e nao haja alteracoes nos campos,NAO geramos  ³
		//³o registro na TAFST1 para a integracao.                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If C1H->( MsSeek( cFilialTAF + PadR( cCodPart , TAMSX3("C1H_CODPAR")[1] ) ) )

			If  C1H->C1H_PPES   == PadR(cTpPessoa, TAMSX3("C1H_PPES")[1])  .And. ;
				C1H->C1H_NOME   == PadR((cAliasQry)->NOME, TAMSX3("C1H_NOME")[1])  .And. ;
				C1H->C1H_END    == PadR(cEndereco , TAMSX3("C1H_END")[1]) .And. ;
				C1H->C1H_NUM    == PadR(cNum , TAMSX3("C1H_NUM")[1]) .And. ;
				C1H->C1H_COMPL  == PadR(cComplem  , TAMSX3("C1H_COMPL")[1]) .And. ;
				C1H->C1H_BAIRRO == PadR(cBairro   , TAMSX3("C1H_BAIRRO")[1]).And. ;
				C1H->C1H_CEP    == PadR(cCEP      , TAMSX3("C1H_CEP")[1])   .And. ;
				C1H->C1H_DDD    == PadR((cAliasQry)->DDD, TAMSX3("C1H_DDD")[1])   .And. ;
				C1H->C1H_FONE   == PadR(cTel      , TAMSX3("C1H_FONE")[1])  .And. ;
				C1H->C1H_FAX    == PadR((cAliasQry)->FAX      , TAMSX3("C1H_FAX")[1])   .And. ;
				C1H->C1H_EMAIL  == PadR((cAliasQry)->EMAIL    , TAMSX3("C1H_EMAIL")[1]) .And. ;
				C1H->C1H_CNPJ   == PadR(cCGC     , TAMSX3("C1H_CNPJ")[1])  .And. ;
				C1H->C1H_CPF    == PadR(cCPF     , TAMSX3("C1H_CPF")[1])   .And. ;
				C1H->C1H_IE     == PadR((cAliasQry)->INSCR    , TAMSX3("C1H_IE")[1])    .And. ;
				C1H->C1H_SUFRAM == PadR((cAliasQry)->SUFRAMA  , TAMSX3("C1H_SUFRAM")[1]) 
				//C1H->C1H_INDNIF == PadR(cIndNif  , TAMSX3("C1H_INDNIF")[1]).And. ;
				//C1H->C1H_NIF == PadR((cAliasQry)->NIF  , TAMSX3("C1H_NIF")[1]).And. ;
				//C1H->C1H_RELFON== PadR((cAliasQry)->RELFONTE  , TAMSX3("C1H_RELFON")[1]) 
				

				If !Empty(cCodMun)
					If C07->( MsSeek( xFilial("C07") + C1H->C1H_CODMUN ) )
						If C07->C07_CODIGO == PadR(cCodMun , TAMSX3("C07_CODIGO")[1])
		   					lGeraT003 := .F.
						EndIf
					EndIf
				Else
					lGeraT003 := .F.
				EndIf
				
				If !Empty(PAIS)
					If C08->( MsSeek( xFilial("C08") + C1H->C1H_CODPAI ) )
						If C08->C08_CODIGO == PadR( PAIS , TAMSX3("C08_CODIGO")[1])
							lGeraT003 := .F.
						EndIf
					EndIf
				Else
					lGeraT003 := .F.
				EndIf

				If !Empty(EST)
					If C09->( MsSeek( xFilial("C09") + C1H->C1H_UF ) )
						If C09->C09_UF == PadR(EST , TAMSX3("C09_UF")[1])
							lGeraT003 := .F.
						EndIf
					EndIf
				Else
					lGeraT003 := .F.
				EndIf

            EndIf

      	EndIf
		
	EndIf
	        
	If lGeraT003
		
		aRegs := {}
		(cAliasQry)->( Aadd( aRegs, {  ;
		cReg,; 	// TIPO REGISTRO
		cCodPart,;	// CODIGO PARTIPANTE
		NOME,;		// NOME
		cPais,;		//COD_PAIS
		cCgc,;		//CNPJ
		cCpf,;		//CPF
		INSCR,;	//IE
		cCodMun,;	//COD_MUN
		SUFRAMA,;	//SUFRAMA
		"",;		//TP_LOGRA
		cEndereco,; //ENDERECO
		cNum,; //NUM
		cComplem,;	//COMPLEM_END
		"",;		//TP_BAIRRO
		cBairro,;	//BAIRRO	
		cUF,;		//UF
		cCEP,;		//CEP
		DDD,;		//DDD
		cTel,;		//FONE
		DDD,;		//DDD
		FAX,;		//FAX
		EMAIL,;	//EMAIL
		DToS( dDataBase ),; // DT_INCLUSAO
		cTpPessoa,;//TP_PESSOA
		"",;//RAMO_ATIV
		"",;//IND_COM
		"",;//ASSOC_DESPORT_CLUBE_FUTEBO
		"",;//IND_CPRB
		"",;//COD_ATV_ECON
		"",;//DT_LAUDO_MOLESTIA_GRAVE
		cIndNif,;//IND_NIF
		NIF,;//NUMERO_NIF
		RELFONTE;//REL_FONTE_PAG_RES_EXTERIOR				
		 } ) )
		
		FConcTxt( aRegs, nHdlTxt )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTpSaida == "2"
			FConcST1()
		EndIf

	EndIf

	(cAliasQry)->( DbSkip())
	
EndDo

(cAliasQry)->( DbCloseArea() )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FExpT154CP 
Gera os registros do Layout FExpT154 de titulos a pagar com INSS, IR e PCC- Fatura/recibo 

@param nRecno - Caso queira exportar somente um recno em especifico
@param oProcess objeto de regua de processamento do Wizard
@return lRet Retorna .t. para final de execução

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------

Function FExpT154CP(nRecno,oProcess)
Local lRet := .T.
Local cQuery := ""

Local aRegs		:= {}
Local cReg			:= "T154"
Local cNumFat		:= ""
Local cSerie		:= ""
Local nVlrBruto	:= 0
Local nVlrMat		:= 0
Local nVlrAlim	:= 0
Local nVlrTrans	:= 0
Local nVlrSub		:= 0
Local nVlrDedPr	:= 0
Local nVlrAdiPr	:= 0
Local nVlrBase	:= 0
Local cDedProc	:= ""
Local cAdiProc	:= ""
Local cTpDedProc	:= ""
Local cTpAdiProc	:= ""
Local nAPos15		:= 0
Local nAPos20		:= 0
Local nAPos25		:= 0
Local nVlrAdic	:= 0
Local lCalcIssBx	:= IsIssBx("P")

Local lPCCBaixa	:= SuperGetMv("MV_BX10925",.T.,"2") == "1"

Local cAliasQry := GetNextAlias() 

Local aAreaSE2  := SE2->(GetArea())
Local cTipoDoc	:= ""
Local cSepAba    := If("|"$MVABATIM,"|",",")
Local cSepNeg    := If("|"$MV_CRNEG,"|",",")
Local cSepProv   := If("|"$MVPROVIS,"|",",")
Local cSepRec    := If("|"$MVRECANT,"|",",")
Local cSepNeg2   := If("|"$MV_CPNEG,"|",",")

Default nRecno := 0

DbSelectArea("FKF")
FKF->(DBSetOrder(1))

DbSelectArea("FKG")
FKG->(DBSetOrder(2)) //FKG_FILIAL+FKG_IDDOC+FKG_TPIMP

DbSelectArea("SFT")
SFT->(DBSetOrder(1)) ////FT_FILIAL, FT_TIPOMOV, FT_SERIE, FT_NFISCAL, FT_CLIEFOR, FT_LOJA, FT_ITEM, FT_PRODUTO, R_E_C_N_O_, D_E_L_E_T_

DbSelectArea("CCF")
CCF->(DBSetOrder(1)) //CCF_FILIAL, CCF_NUMERO, CCF_TIPO

	cQuery := "SELECT SE2.E2_PREFIXO, SE2.E2_NUM, SE2.E2_PARCELA, SE2.E2_TIPO, SE2.E2_FORNECE, SE2.E2_LOJA, SE2.E2_EMIS1,SE2.E2_EMISSAO,"
	cQuery += "SE2.E2_VENCTO, SE2.E2_VENCREA, SE2.E2_NATUREZ,SE2.E2_TPESOC, SE2.E2_HIST, SE2.R_E_C_N_O_ RECNO, "
	cQuery += "SE2.E2_VALOR, SE2.E2_IRRF, SE2.E2_INSS, SE2.E2_PIS, SE2.E2_COFINS, SE2.E2_CSLL, SE2.E2_ISS, "
	cQuery += "SE2.E2_SEST, SE2.E2_BASEINS, SE2.E2_ORIGEM, SE2.E2_CONTAD, SE2.E2_CODRET,E2_VRETPIS,E2_VRETCOF,E2_VRETCSL,"   
	cQuery += "SA2.A2_CGC, SA2.A2_NOME, SA2.A2_END, SA2.A2_BAIRRO, SA2.A2_MUN, SA2.A2_EST, SA2.A2_CEP, SA2.A2_NUMDEP, SA2.A2_CALCIRF,SA2.A2_RECINSS,SED.ED_CODIGO, SED.ED_CALCINS, "
	cQuery += "SED.ED_TPAPOS, SED.ED_PERAPOS," 
	cQuery += cIsNullSQL + "(FK7.FK7_IDDOC,' ') FK7_IDDOC, "
	cQuery += cIsNullSQL + "(FKF.FKF_CPRB,' ')  FKF_CPRB, "
	cQuery += cIsNullSQL + "(FKF.FKF_CNAE,' ')  FKF_CNAE, "
	cQuery += cIsNullSQL + "(FKF.FKF_TPREPA,' ') FKF_TPREPA, "
	cQuery += cIsNullSQL + "(FKF.FKF_INDSUS,' ') FKF_INDSUS, "
	cQuery += cIsNullSQL + "(FKF.FKF_INDDEC,' ') FKF_INDDEC "
	//cQuery += cIsNullSQL + "(FKF.FKF_INSS15,0) FKF_INSS15, "
	//cQuery += cIsNullSQL + "(FKF.FKF_INSS20,0) FKF_INSS20, "
	//cQuery += cIsNullSQL + "(FKF.FKF_INSS25,0) FKF_INSS25 "
	cQuery += " FROM " + RetSqlName("SE2") + " SE2 "
	cQuery += " LEFT JOIN " + RetSqlName("FK7") + " FK7 ON (FK7.FK7_ALIAS = 'SE2' AND FK7.D_E_L_E_T_ = ' ' AND "
	cQuery += " SE2.E2_FILIAL 	= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,1," +STR(nTamFil) + ")) AND "	
	cQuery += " SE2.E2_PREFIXO 	= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+2) +"," + STR(nTamE2Pref) + ")) AND "
	cQuery += " SE2.E2_NUM 		= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE2Pref+3) +"," + STR(nTamE2Num) + ")) AND "
	cQuery += " SE2.E2_PARCELA 	= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE2Pref+nTamE2Num+4)+","+STR(nTamE2Par)+")) AND "
	cQuery += " SE2.E2_TIPO 		= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE2Pref+nTamE2Num+nTamE2Par+5)+","+STR(nTamE2Tipo)+")) AND "
	cQuery += " SE2.E2_FORNECE 	= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE2Pref+nTamE2Num+nTamE2Par+nTamE2Tipo+6)+","+STR(nTamE2For)+")) AND "
	cQuery += " SE2.E2_LOJA 		= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE2Pref+nTamE2Num+nTamE2Par+nTamE2Tipo+nTamE2For+7)+","+STR(nTamE2Lj)+")) "
	cQuery += ") LEFT JOIN " + RetSqlName("FKF") + " FKF ON (FK7.FK7_IDDOC = FKF.FKF_IDDOC AND FKF.D_E_L_E_T_ = ' ' ), "
	cQuery +=  RetSqlName("SA2") + " SA2, "+  RetSqlName("SED") + " SED "
	cQuery += " WHERE E2_FILIAL = '" + xFilial("SE2") + "' and "
	cQuery += " SE2.E2_TIPO NOT IN " + FormatIn(MVABATIM,cSepAba) + " and "
	cQuery += " SE2.E2_TIPO NOT IN " + FormatIn(MV_CRNEG,cSepNeg)  + " and "
	cQuery += " SE2.E2_TIPO NOT IN " + FormatIn(MVPROVIS,cSepProv) + " and "
	cQuery += " SE2.E2_TIPO NOT IN " + FormatIn(MVRECANT,cSepRec)  + " and "
	cQuery += " SE2.E2_TIPO NOT IN " + FormatIn(MV_CPNEG,cSepNeg2)  + " and "
	cQuery += " SE2.E2_TIPO NOT IN " + FormatIn(MVIRABT+"|"+MVCSABT+"|"+MVCFABT+"|"+MVPIABT+"|"+MVISS+"|"+MVTAXA+"|"+MVTXA+"|"+MVINSS+"|"+"SES","|")  + " and "
	cQuery += " SE2.E2_FILORIG = '" + cFilAnt + "' AND "	
	cQuery += " (SE2.E2_DESDOBR != 'S' OR	(SE2.E2_DESDOBR = 'S' AND SE2.E2_STATUS != 'D')) AND " // desconsidera titulo original desdobrado	
	cQuery += " SE2.D_E_L_E_T_ = ' ' AND "
	
	cQuery += " SA2.A2_FILIAL = '" + xFilial("SA2") + "' AND "
	cQuery += " SA2.A2_COD = SE2.E2_FORNECE AND "
	cQuery += " SA2.A2_LOJA = SE2.E2_LOJA AND "
	cQuery += " SE2.D_E_L_E_T_ = ' ' AND " 
	
	cQuery += " SED.ED_FILIAL = '" + xFilial("SED") + "' AND "			
	cQuery += " SED.ED_CODIGO = SE2.E2_NATUREZ AND "			
	cQuery += " SED.D_E_L_E_T_ = ' '  "
		
	If nRecno > 0
		cQuery += "AND SE2.R_E_C_N_O_ = " + Str(nRecno) + "  " 	
	Else
		//cQuery += "AND (SA2.A2_RECINSS = 'S' AND SED.ED_CALCINS = 'S') "
		cQuery += " AND (SE2.E2_INSS + SE2.E2_IRRF + SE2.E2_PIS + SE2.E2_COFINS +  SE2.E2_CSLL) > 0 "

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

		If !Empty(cPrefE2De)
			cQuery += "AND SE2.E2_PREFIXO >= '" + cPrefE2De + "' "	
		EndIf
		If !Empty(cPrefE2Ate)
			cQuery += "AND SE2.E2_PREFIXO <= '" + cPrefE2Ate + "' "	
		EndIf
		
		If !Empty(cNumE2De)
			cQuery += "AND SE2.E2_NUM >= '" + cNumE2De + "' "	
		EndIf
		If !Empty(cNumE2Ate	)
			cQuery += "AND SE2.E2_NUM <= '" + cNumE2Ate + "' "	
		EndIf
	
		cQuery += " AND ("
		If !Empty(dDataPgDe) .And. !Empty(dDataPgAte)
			
			If nTpPgEmis == 1
				cQuery += " ( SE2.E2_EMIS1 >= '" + Dtos(dDataPgDe ) + "' AND SE2.E2_EMIS1 <= '" + Dtos(dDataPgAte) + "')  "
			ElseIf nTpPgEmis == 2
				cQuery += " ( SE2.E2_EMISSAO >= '" + Dtos(dDataPgDe) + "' AND SE2.E2_EMISSAO <= '" + Dtos(dDataPgAte) + "')   "
			EndIf	
		EndIf
		
				
		cQuery += " OR EXISTS (SELECT SE5.E5_NUMERO FROM " + RetSqlName("SE5") + " SE5 "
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
		If !Empty(dDataBxAte) 
			If nTpPgData == 3 // baixa  		
				cQuery += "AND SE5.E5_DATA <= '" + Dtos(dDataBxAte) + "' "
			ElseIf nTpPgData == 1
				cQuery += "AND SE2.E2_VENCREA <= '" + Dtos(dDataBxAte) + "' "
			ElseIf nTppgData == 2
				cQuery += "AND SE2.E2_VENCTO <= '" + Dtos(dDataBxAte) + "' "
			EndIf	
		EndIf
		
		cQuery += " )) "

		
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³PE permite regra customizada para o retorno de titulos     ³
	//³para a REINF, podendo por exemplo trazer titulos com valor ³
	//³de INSS zerado.                                            ³
	//³Caso contrario segue a regra padrao, de descartar os que   ³
	//³nao sofreram retencao de INSS                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If ExistBlock("F989CPIN")                        			
	 	cQuery += ExecBlock("F989CPIN",.F.,.F.)
	Endif			
	cQuery += " ORDER BY SE2.E2_FILIAL,SE2.E2_FORNECE,SE2.E2_LOJA,SE2.E2_PREFIXO,SE2.E2_NUM,SE2.E2_PARCELA,SE2.E2_TIPO"

 	dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)

 	While (cAliasQry)->(!Eof())
 	
 		nVlrBruto := 0
		cNumFat	:= ""
		cSerie		:= ""
 		cTipoDoc	:= ""
 		If alltrim((cAliasQry)->E2_ORIGEM) $ "MATA461|MATA460|MATA103|MATA100|"
 			cNumFat	:= padr(Alltrim((cAliasQry)->E2_NUM), nTamFTDoc)
			cSerie		:= padr(Alltrim((cAliasQry)->E2_PREFIXO), nTamFTSer)
			
			If SFT->(DBseek(xFilial("SFT") + "E" +  cSerie + cNumFat + (cAliasQry)->E2_FORNECE + (cAliasQry)->E2_LOJA ) )
				//Tratamento para Tipo do Documento Fiscal
				cTipoDoc := FDeParaTAF( "SFT_TIPO", { AllTrim( SFT->FT_TIPO ) } )
			Else	
				cNumFat := ""
				cSerie  := ""
				cTipoDoc:= ""
			EndIf
		EndIf	
 	
 		If (cAliasQry)->E2_TIPO $ MVPAGANT
 			nVlrBruto := (cAliasQry)->(E2_VALOR + E2_INSS + E2_IRRF + E2_ISS + E2_SEST + E2_PIS + E2_COFINS + E2_CSLL)
 		Else
			nVlrBruto := (cAliasQry)->(E2_VALOR + E2_INSS + (If( (cAliasQry)->A2_CALCIRF == "2" ,0,E2_IRRF))+;
						If(!lCalcIssBx,E2_ISS,0) + E2_SEST + If(lPCCBaixa,0,E2_PIS+E2_COFINS+E2_CSLL))
 		EndIf
 		// para pegar as regras de impostos
 		/*cQuery := "SELECT FKG.FKG_VALOR,FKG.FKG_APLICA,FKG.FKG_DEDACR,FKG.FKG_TPATRB, FKG.FKG_NUMPRO, "
		cQuery += cIsNullSQL + "(CCF.CCF_TPCOMP,' ') CCF_TPCOMP " 
 		cQuery += "FROM " 
 		cQuery += RetSqlName("FKG")+ " FKG LEFT JOIN " + RetSqlName("CCF") + " CCF ON "
 		cQuery += "(CCF.CCF_FILIAL ='" + xFilial("CCF") + "' AND FKG.FKG_NUMPRO = CCF.CCF_NUMERO AND CCF.D_E_L_E_T_ = ' ') " 
 		cQuery += "WHERE "
		cQuery += "FKG.FKG_FILIAL ='" + xFilial("FKG") + "' "
		cQuery += "AND FKG.FKG_IDDOC = '" + (cAliasQry)->FK7_IDDOC + "' "
		cQuery += "AND FKG.FKG_TPIMP = 'INSS' "
		cQuery += "AND FKG.D_E_L_E_T_ = ' '"
		*/
		
 		//dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasFKG,.F.,.T.)
 		
		nVlrMat	:= 0
		nVlrAlim	:= 0
		nVlrTrans	:= 0
		nVlrDedPr	:= 0
		nVlrAdiPr	:= 0
		nVlrSub	:= 0
		cDedProc	:= ""
		cAdiProc	:= ""
		cTpDedProc	:= ""
		cTpAdiProc	:= ""
 		nVlrBase	:= 0
	 	nVlrAdic	:= 0
	 	nAPos15  	:= 0
	 	nAPos20  	:= 0
	 	nAPos25  	:= 0 
		
		
		If (cAliasQry)->E2_INSS > 0 .OR. ((cAliasQry)->A2_RECINSS = 'S' .AND. (cAliasQry)->ED_CALCINS = 'S')
			FKG->(DbSetOrder(2))
			FKG->(DbSeek(xFilial("FKG") + (cAliasQry)->FK7_IDDOC + "INSS"))
			While FKG->(!Eof()) .and. Alltrim(FKG->(FKG_FILIAL+FKG_IDDOC+FKG_TPIMP)) == xFilial("FKG") + (cAliasQry)->FK7_IDDOC + 'INSS'
				If FKG->FKG_APLICA == '1' .and. FKG->FKG_DEDACR == '1'
					If Alltrim(FKG->FKG_TPATRB) == '001'
						nVlrMat += FKG->FKG_VALOR
					ElseIf Alltrim(FKG->FKG_TPATRB) == '002'
						nVlrAlim += FKG->FKG_VALOR
					ElseIf Alltrim(FKG->FKG_TPATRB) == '003'
						nVlrTrans += FKG->FKG_VALOR
					EndIf
					
				ElseIf FKG->FKG_APLICA == '2' .and. FKG->FKG_DEDACR == '1'		
				 	 If Alltrim(FKG->FKG_TPATRB) == '004' // Processo Judicial
				 	 	nVlrDedPr += FKG->FKG_VALOR
						cDedProc  := FKG->FKG_NUMPRO
						cTpDedProc := FDeParaTAF( "CCF_TPCOMP", {CCF->CCF_TPCOMP} )
				 	 ElseIf Alltrim(FKG->FKG_TPATRB) == '005' // Subcontratada
				 	 	nVlrSub += FKG->FKG_VALOR	
				 	 EndIf
				ElseIf FKG->FKG_APLICA == '2' .and. FKG->FKG_DEDACR == '1'	
					If Alltrim(FKG->FKG_TPATRB) == '004' // Processo Judicial
						
						nVlrAdiPr += FKG->FKG_VALOR
						cAdiProc  := FKG->FKG_NUMPRO
						cTpAdiProc := "1"
						If CCF->(DbSeek(xFilial("CCF") + Alltrim(FKG->FKG_NUMPRO) ))
							cTpAdiProc:= FDeParaTAF( "CCF_TPCOMP", {CCF->CCF_TPCOMP} )
						EndIf	
					EndIF	 	
				EndIf
				
				FKG->( DBSkip() )
			EndDo 	
	 		nVlrBase := (cAliasQry)->E2_BASEINS - nVlrMat - nVlrAlim - nVlrTrans
	 		If (cAliasQry)->ED_TPAPOS  == "2" // Aposentadoria especial 15 anos
	 			nAPos15  := nVlrBase		
	 			nVlrAdic := nVlrBase * (cAliasQry)->((ED_PERCINS-ED_PERAPOS)/100) //(cAliasQry)->(FKF_INSS15 * (ED_PERAPOS/100))
	 		ElseIf	(cAliasQry)->ED_TPAPOS  == "3"	//Aposentadoria especial 20 anos
	 			nAPos20  := nVlrBase		
	 			nVlrAdic := nVlrBase * (cAliasQry)->((ED_PERCINS-ED_PERAPOS)/100) //(cAliasQry)->(FKF_INSS20 * (ED_PERAPOS/100))
			ElseIf	(cAliasQry)->ED_TPAPOS  == "4"	//Aposentadoria especial 25 anos
				nAPos25  := nVlrBase		
				nVlrAdic := nVlrBase * (cAliasQry)->((ED_PERCINS-ED_PERAPOS)/100)//(cAliasQry)->(FKF_INSS25 * (ED_PERAPOS/100))
			EndIf 	

 		EndIf
 		
		aRegs := {}
		cReg         := "T154"
		(cAliasQry)->( Aadd( aRegs, {  ;
		cReg,; 				// 01-TIPO REGISTRO
		E2_PREFIXO+E2_NUM+E2_PARCELA,;	//02-NUMERO
		E2_PREFIXO,; 			// 03-SERIE
 		RetPartTAF("FOR", (cAliasQry)->E2_FORNECE, (cAliasQry)->E2_LOJA) , ; // 04-COD_PARTICIPANTE
 		Iif(nTpEmData == 1, E2_EMIS1,E2_EMISSAO ),; //05-EMISSAO
 		"1",;			//06-NATUREZ 1-PAGAR 2-RECEBER
 		E2_TPESOC,;			//07-TIP_SERV
 		E2_HIST,; 				//08-OBSERVACAO
 		cTipoDoc,;				//09-CODMOD_DOC
 		cNumFat,; 				//10-NUM_DOC
 		cSerie,; 				//11-SER_DOC
 		"",;					//12-SUBSER_DOC
 		nVlrBruto,	;			//13-VLR_BRUTO
 		nVlrMat,;				//14-VLR_ EQUIP_DED_INSS
 		nVlrAlim,;				//15-VLR_ ALIMENT_DED_INSS
 		nVlrTrans,;			//16-VLR_TRANSP_DED_INSS
 		nVlrBase,; 			//17-VLR_BASE_CALCULO_INSS
 		E2_INSS,;  			//18-VALOR_TRIBUTO_INSS
 		nVlrSub,;				//19-VLR_RET_SERV_SUBCONT
 		nVlrDedPr,;			//20-VLR_RET_PRIN_N_EFET_INSS
 		cTpDedProc,;			//21-TP_PROC_RET_PRIN_N_EFET_INSS
 		cDedProc,;				//22-NR_PROC_RET_PRIN_N_EFET_INSS
 		nAPos15,;				//23-VLR_SER_15_ANOS
 		nAPos20,;				//24-VLR_SER_20_ANOS
 		nAPos25,;				//25-VLR_SER_25_ANOS
 		nVlrAdic,;				//26-VLR_ADICIONAL
 		nVlrAdiPr,;			//27-VLR_RET_ADC_N_EFET_INSS
 		cTpAdiProc,;			//28-TP_PROC_RET_ADC_N_EFET_INSS
 		cAdiProc,;				//29-NR_PROC_RET_ADC_N_EFET_INSS
 		E2_CONTAD,;			//30-COD_CONT_ANAL
 		If(FKF_CPRB=="1", "1","0" ),;			//31-IND_CPRB
 		StrTran(Strtran(FKF_CNAE,"-"),"/"),;	//32-COD_ATV_ECON
 		FKF_TPREPA,;			//33-TP_REPASSE 
 		"",;					//34-TP_PROC_COMERC_RURAL
 		"",;					//35-NR_PROC_COMERC_RURAL
 		0,;						//36-VLR_CP
 		0,;						//37-VLR_GILRAT
 		0,;						//38-VLR_SENAR
 		0,;						//39-VLR_CP_SUSP
 		0,;						//40-VLR_RAT_SUSP
 		0}))					//41-VLR_SENAR_SUSP
 								
 								//42-INDNIF
 								//43-NIF_BENEFIC
 								//44-REL_FONTE_PAG
								//45-DES_REND_ISE
 		
	
		FConcTxt( aRegs, nHdlTxt)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existe baixa.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lGerT154AA
			If oProcess <> Nil	
				oProcess:IncRegua2( "Gerando Registro " + "T154AA-Pagamentos de títulos..." ) //"Gerando Registro "
			EndIf

			//Exportação Pagamentos contas a pagar 
			// Registro 2070
			FExpT154AA((cAliasQry)->RECNO)
		EndIf
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTpSaida == "2"
			FConcST1()
		EndIf
	
 		(cAliasQry)->( DBSkip() )
 		
 	EndDo


(cAliasQry)->(DBCloseArea())

RestArea(aAreaSE2)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FExpT154CR 
Gera os registros do Layout FExpT154 de titulos a receber com INSS e funrural- Fatura/recibo 

@param nRecno - Caso queira exportar somente um recno em especifico
@return lRet Retorna .t. para final de execução

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------
//Função de exportação de INSS de contas a receber
Function FExpT154CR(nRecno )
Local lRet := .T.
Local cQuery := ""

Local aRegs		:= {}
Local cReg			:= "T154"
Local cNumFat		:= ""
Local cSerie		:= ""
Local cTipoNF		:= ""
Local cParcela	:= ""
Local nVlrBruto	:= 0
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
Local nVlrBaseFU	:= 0

Local cDedProc	:= ""
Local cAdiProc	:= ""
Local cTpDedProc	:= ""
Local cTpAdiProc	:= ""
Local nAPos15		:= 0
Local nAPos20		:= 0
Local nAPos25		:= 0
Local nVlrAdic := 0

Local cAliasQry := GetNextAlias() 
Local aAreaSE1 := SE1->(GetArea())
Local aAreaSF2 := SF2->(GetArea())
Local cTipoDoc	:= ""
Local cSepAba    := If("|"$MVABATIM,"|",",")
Local cSepAnt    := If("|"$MVPAGANT,"|",",")	
Local cSepNeg    := If("|"$MV_CRNEG,"|",",")
Local cSepProv   := If("|"$MVPROVIS,"|",",")
Local cSepRec    := If("|"$MVRECANT,"|",",")
Local cSepNeg2   := If("|"$MV_CPNEG,"|",",")
Local lCpoRecFun := SED->(FieldPos("ED_RECFUN")) > 0

Default nRecno := 0

DbSelectArea("FKG")
FKG->(DBSetOrder(2)) //FKG_FILIAL+FKG_IDDOC+FKG_TPIMP

DbSelectArea("SFT")
SFT->(DBSetOrder(1)) ////FT_FILIAL, FT_TIPOMOV, FT_SERIE, FT_NFISCAL, FT_CLIEFOR, FT_LOJA, FT_ITEM, FT_PRODUTO, R_E_C_N_O_, D_E_L_E_T_

	cQuery := "SELECT SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_TIPO, SE1.E1_CLIENTE, SE1.E1_LOJA, SE1.E1_EMIS1,SE1.E1_EMISSAO,"
	cQuery += "SE1.E1_VENCTO, SE1.E1_VENCREA, SE1.E1_NATUREZ,SE1.E1_TPESOC, SE1.E1_HIST, SE1.R_E_C_N_O_, "
	cQuery += "SE1.E1_VALOR, SE1.E1_IRRF, SE1.E1_INSS, SE1.E1_PIS, SE1.E1_COFINS, SE1.E1_CSLL, SE1.E1_ISS, "
	cQuery += "SE1.E1_BASEINS, SE1.E1_ORIGEM, SE1.E1_CONTA,SE1.E1_SERIE, "   
	cQuery += "SA1.A1_CGC, SA1.A1_NOME, SA1.A1_END, SA1.A1_BAIRRO, SA1.A1_MUN, SA1.A1_EST, SA1.A1_CEP, SA1.A1_RECINSS,SED.ED_CODIGO, SED.ED_CALCINS, "
	cQuery += "SED.ED_TPAPOS, SED.ED_PERAPOS," 
	cQuery += cIsNullSQL + "(FK7.FK7_IDDOC,' ') FK7_IDDOC, "
	cQuery += cIsNullSQL + "(FKF.FKF_CPRB,' ')  FKF_CPRB, "
	cQuery += cIsNullSQL + "(FKF.FKF_CNAE,' ')  FKF_CNAE, "
	cQuery += cIsNullSQL + "(FKF.FKF_TPREPA,' ') FKF_TPREPA, "
	cQuery += cIsNullSQL + "(FKF.FKF_INDSUS,' ') FKF_INDSUS, "
	cQuery += cIsNullSQL + "(FKF.FKF_INDDEC,' ') FKF_INDDEC "
	//cQuery += cIsNullSQL + "(FKF.FKF_INSS15,0) FKF_INSS15, "
	//cQuery += cIsNullSQL + "(FKF.FKF_INSS20,0) FKF_INSS20, "
	//cQuery += cIsNullSQL + "(FKF.FKF_INSS25,0) FKF_INSS25 "
	cQuery += " FROM " + RetSqlName("SE1") + " SE1 "
	cQuery += " LEFT JOIN " + RetSqlName("FK7") + " FK7 ON (FK7.FK7_ALIAS = 'SE1' AND FK7.D_E_L_E_T_ = ' ' AND "
	cQuery += " SE1.E1_FILIAL 	= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,1," +STR(nTamFil) + ")) AND "	
	cQuery += " SE1.E1_PREFIXO 	= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+2) +"," + STR(nTamE1Pref) + ")) AND "
	cQuery += " SE1.E1_NUM 		= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE1Pref+3) +"," + STR(nTamE1Num) + ")) AND "
	cQuery += " SE1.E1_PARCELA 	= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE1Pref+nTamE1Num+4)+","+STR(nTamE1Par)+")) AND "
	cQuery += " SE1.E1_TIPO 		= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE1Pref+nTamE1Num+nTamE1Par+5)+","+STR(nTamE1Tipo)+")) AND "
	cQuery += " SE1.E1_CLIENTE 	= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE1Pref+nTamE1Num+nTamE1Par+nTamE1Tipo+6)+","+STR(nTamE1Cli)+")) AND "
	cQuery += " SE1.E1_LOJA 		= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE1Pref+nTamE1Num+nTamE1Par+nTamE1Tipo+nTamE1Cli+7)+","+STR(nTamE1Lj)+")) "
	cQuery += ") LEFT JOIN " + RetSqlName("FKF") + " FKF ON (FK7.FK7_IDDOC = FKF.FKF_IDDOC AND FKF.D_E_L_E_T_ = ' ' ), "
	cQuery +=  RetSqlName("SA1") + " SA1, "+  RetSqlName("SED") + " SED "
	cQuery += " WHERE E1_FILIAL = '" + xFilial("SE1") + "' and "
	cQuery += " SE1.E1_TIPO NOT IN " + FormatIn(MVABATIM,cSepAba) + " and "
	cQuery += " SE1.E1_TIPO NOT IN " + FormatIn(MVPAGANT,cSepAnt) + " and "
	cQuery += " SE1.E1_TIPO NOT IN " + FormatIn(MV_CRNEG,cSepNeg)  + " and "
	cQuery += " SE1.E1_TIPO NOT IN " + FormatIn(MVPROVIS,cSepProv) + " and "
	cQuery += " SE1.E1_TIPO NOT IN " + FormatIn(MVRECANT,cSepRec)  + " and "
	cQuery += " SE1.E1_TIPO NOT IN " + FormatIn(MV_CPNEG,cSepNeg2)  + " and "
	cQuery += " SE1.E1_TIPO NOT IN " + FormatIn(MVTAXA+"|"+MVTXA+"|"+MVINSS+"|"+"SES","|")  + " and "
	cQuery += " SE1.E1_FILORIG = '" + cFilAnt + "' AND "
	cQuery += " (SE1.E1_DESDOBR != '1' OR	(SE1.E1_DESDOBR = '1' AND SE1.E1_EMIS1 != ' ')) AND " // desconsidera titulo original desdobrado
	cQuery += " SE1.D_E_L_E_T_ = ' ' AND "
	
	cQuery += " SA1.A1_FILIAL = '" + xFilial("SA2") + "' AND "
	cQuery += " SA1.A1_COD = SE1.E1_CLIENTE AND "
	cQuery += " SA1.A1_LOJA = SE1.E1_LOJA AND "
	cQuery += " SE1.D_E_L_E_T_ = ' ' AND " 
	
	cQuery += " SED.ED_FILIAL = '" + xFilial("SED") + "' AND "			
	cQuery += " SED.ED_CODIGO = SE1.E1_NATUREZ AND "			
	cQuery += " SED.D_E_L_E_T_ = ' ' "
		
	If nRecno > 0
		cQuery += "AND SE1.R_E_C_N_O_ = " + Str(nRecno) + "  " 	
	Else
	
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

		If !Empty(cPrefE1De)
			cQuery += "AND SE1.E1_PREFIXO >= '" + cPrefE1De + "' "	
		EndIf
		If !Empty(cPrefE1Ate)
			cQuery += "AND SE1.E1_PREFIXO <= '" + cPrefE1Ate + "' "	
		EndIf
		
		If !Empty(cNumE1De)
			cQuery += "AND SE1.E1_NUM >= '" + cNumE1De + "' "	
		EndIf
		If !Empty(cNumE1Ate	)
			cQuery += "AND SE1.E1_NUM <= '" + cNumE1Ate + "' "	
		EndIf
		
	EndIf	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³PE permite regra customizada para o retorno de titulos     ³
	//³para a REINF, podendo por exemplo trazer titulos com valor ³
	//³de INSS zerado.                                            ³
	//³Caso contrario segue a regra padrao, de descartar os que   ³
	//³nao sofreram retencao de INSS                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If ExistBlock("F989CPIN")                        			
	 	cQuery += ExecBlock("F989CPIN",.F.,.F.)
	Else
		cQuery += "AND ((SA1.A1_RECINSS = 'S' AND SED.ED_CALCINS = 'S') OR " // se recolhe INSS
		cQuery += " (SA1.A1_TIPO IN ('L','F')) " // se recolhe funrural no contas a pagar
		If lCpoRecFun   
			cQuery := " OR (SA1.SA1_TIPO = 'R' AND SE2.ED_RECFUN !='1' ) " // se recolhe funrural no contas a pagar
		EndIf
		cQuery += ")"
		
	Endif			
	cQuery += " ORDER BY SE1.E1_FILIAL,SE1.E1_CLIENTE,SE1.E1_LOJA,SE1.E1_PREFIXO,SE1.E1_NUM,SE1.E1_PARCELA,SE1.E1_TIPO"

 	dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
 	
 	SE2->(DbSetOrder(1)) //E2_FILIAL, E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_FORNECE, E2_LOJA, R_E_C_N_O_, D_E_L_E_T_
 	SF2->(DbSetOrder(1)) //FT_FILIAL, FT_TIPOMOV, FT_SERIE, FT_NFISCAL, FT_CLIEFOR, FT_LOJA, FT_ITEM, FT_PRODUTO, R_E_C_N_O_, D_E_L_E_T_
 	
 	While (cAliasQry)->(!Eof())
 	
 		nVlrBruto  := 0
		cNumFat    := ""
		cSerie     := ""
		cTipoNF    := "" 		
		nVlrBaseFU := 0
		nVlrCP     := 0
		nVlrGilrat := 0
		nVlrSenar  := 0
		cTipoDoc := ""
			 
 		If alltrim((cAliasQry)->E1_ORIGEM) $ "MATA461|MATA460|MATA103|MATA100"
 			cNumFat	:= padr(Alltrim((cAliasQry)->E1_NUM), nTamFTDoc)
			cSerie		:= padr(Alltrim((cAliasQry)->E1_SERIE), nTamFTSer)
			If ! SFT->(DBseek(xFilial("SFT") + "S" +  cSerie + cNumFat + (cAliasQry)->E1_CLIENTE + (cAliasQry)->E1_LOJA ) )
				cTipoDoc := FDeParaTAF( "SFT_TIPO", { AllTrim( SFT->FT_TIPO ) } )
			Else
			
				cNumFat := ""
				cSerie  := ""		
				cTipoDoc := "" 
			EndIf
			cPrefixo	:= IIf(Empty(SF2->F2_PREFIXO) .Or. SuperGetMv("MV_CMPDEVC",.F.,.F.),&(GetMv("MV_1DUPREF")),SF2->F2_PREFIXO)
			cPrefixo	:= padr(Alltrim(cPrefixo), nTamE2Pref) 
			cNumFat 	:= padr(Alltrim(cNumFat), nTamE2Num)
			cParcela	:= padr(Alltrim((cAliasQry)->E1_PARCELA), nTamE2Par)
			cTipoNF	:= padr(Alltrim(MVTAXA), nTamE2Tipo)
			IF SE2->(DBseek(xFilial("SE2") + cPrefixo + cNumFat + cParcela + cTipoNF ))
				// Se encontrou titulo Funrural a pagar deverá ir para o TAF
				nVlrCP := SF2->F2_CONTSOC // ISSO SERÁ SEGMENTADO PELO FISCAL em CP, Gilrat e Senar
				nVlrGilrat := 0
				nVlrSenar  := 0
				nVlrBaseFU:= SF2->F2_BASEFUN
			EndIf

		EndIf	

		// Se título nao teve retenção de FUNRURAL E não tem retenção de INSS, NAO DEVE ENVIAR O REGISTRO
		If nVlrBaseFU == 0 .and. nVlrCP == 0 .And. !((cAliasQry)->A1_RECINSS = 'S' .AND. (cAliasQry)->ED_CALCINS = 'S') 
			(cAliasQry)->( DBSkip() )
			Loop 
 		EndIf
 		
 		// para pegar as regras de impostos
 		/*cQuery := "SELECT FKG.FKG_VALOR,FKG.FKG_APLICA,FKG.FKG_DEDACR,FKG.FKG_TPATRB, FKG.FKG_NUMPRO, "
		cQuery += cIsNullSQL + "(CCF.CCF_TPCOMP,' ') CCF_TPCOMP " 
 		cQuery += "FROM " 
 		cQuery += RetSqlName("FKG")+ " FKG LEFT JOIN " + RetSqlName("CCF") + " CCF ON "
 		cQuery += "(CCF.CCF_FILIAL ='" + xFilial("CCF") + "' AND FKG.FKG_NUMPRO = CCF.CCF_NUMERO AND CCF.D_E_L_E_T_ = ' ') " 
 		cQuery += "WHERE "
		cQuery += "FKG.FKG_FILIAL ='" + xFilial("FKG") + "' "
		cQuery += "AND FKG.FKG_IDDOC = '" + (cAliasQry)->FK7_IDDOC + "' "
		cQuery += "AND FKG.FKG_TPIMP = 'INSS' "
		cQuery += "AND FKG.D_E_L_E_T_ = ' '"
 		dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasFKG,.F.,.T.)
		*/
		
		nVlrMat	:= 0
		nVlrAlim	:= 0
		nVlrTrans	:= 0
		nVlrDedPr	:= 0
		nVlrAdiPr	:= 0
		nVlrSub	:= 0
		cDedProc	:= ""
		cAdiProc	:= ""
		cTpDedProc	:= ""
		cTpAdiProc	:= ""
		FKG->(DbSetOrder(2))
		FKG->(DbSeek(xFilial("FKG") + (cAliasQry)->FK7_IDDOC + "INSS"))
		While FKG->(!Eof()) .and. Alltrim(FKG->(FKG_FILIAL+FKG_IDDOC+FKG_TPIMP)) == xFilial("FKG") + (cAliasQry)->FK7_IDDOC + 'INSS'
			If FKG->FKG_APLICA == '1' .and. FKG->FKG_DEDACR == '1'
				If Alltrim(FKG->FKG_TPATRB) == '001'
					nVlrMat += FKG->FKG_VALOR
				ElseIf Alltrim(FKG->FKG_TPATRB) == '002'
					nVlrAlim += FKG->FKG_VALOR
				ElseIf Alltrim(FKG->FKG_TPATRB) == '003'
					nVlrTrans += FKG->FKG_VALOR
				EndIf
				
			ElseIf FKG->FKG_APLICA == '2' .and. FKG->FKG_DEDACR == '1'		
			 	 If Alltrim(FKG->FKG_TPATRB) == '004' // Processo Judicial
			 	 	nVlrDedPr += FKG->FKG_VALOR
					cDedProc  := FKG->FKG_NUMPRO
					cTpDedProc := FDeParaTAF( "CCF_TPCOMP", {FKG->CCF_TPCOMP} )
			 	 ElseIf Alltrim(FKG->FKG_TPATRB) == '005' // Subcontratada
			 	 	nVlrSub += FKG->FKG_VALOR	
			 	 EndIf
			ElseIf FKG->FKG_APLICA == '2' .and. FKG->FKG_DEDACR == '1'	
				If Alltrim(FKG->FKG_TPATRB) == '004' // Processo Judicial
					nVlrAdiPr += 	FKG->FKG_VALOR
					cAdiProc  := FKG->FKG_NUMPRO
					cTpAdiProc := "1"
					If CCF->(DbSeek(xFilial("CCF") + Alltrim(FKG->FKG_NUMPRO) ))
						cTpAdiProc:= FDeParaTAF( "CCF_TPCOMP", {CCF->CCF_TPCOMP} )
					EndIf	
				EndIF	 	
			EndIf
			
			FKG->( DBSkip() )
		EndDo 	
 	
 		nVlrBaseIN := (cAliasQry)->E1_BASEINS - nVlrMat - nVlrAlim - nVlrTrans
 		
		nVlrBruto := (cAliasQry)->E1_VALOR
 	
 		nVlrAdic := 0
 		nAPos15  := 0
 		nAPos20  := 0
 		nAPos25  := 0 
 		If (cAliasQry)->ED_TPAPOS  == "2" // Aposentadoria especial 15 anos
 			nAPos15  := nVlrBaseIN		
 			nVlrAdic := nVlrBaseIN * (cAliasQry)->((ED_PERCINS-ED_PERAPOS)/100) //(cAliasQry)->(FKF_INSS15 * (ED_PERAPOS/100))
 		ElseIf	(cAliasQry)->ED_TPAPOS  == "3"	//Aposentadoria especial 20 anos
 			nAPos20  := nVlrBaseIN		
 			nVlrAdic := nVlrBaseIN * (cAliasQry)->((ED_PERCINS-ED_PERAPOS)/100) //(cAliasQry)->(FKF_INSS20 * (ED_PERAPOS/100))
		ElseIf	(cAliasQry)->ED_TPAPOS  == "4"	//Aposentadoria especial 25 anos
			nAPos25  := nVlrBaseIN		
			nVlrAdic := nVlrBaseIN * (cAliasQry)->((ED_PERCINS-ED_PERAPOS)/100)//(cAliasQry)->(FKF_INSS25 * (ED_PERAPOS/100))
		EndIf 	

 		
		aRegs := {}
		cReg         := "T154"
		(cAliasQry)->( Aadd( aRegs, {  ;
		cReg,; 				//01-TIPO REGISTRO
		E1_NUM+E1_PARCELA,;	//02-NUMERO
		E1_PREFIXO,; 			//03-SERIE
 		RetPartTAF("CLI", (cAliasQry)->E1_CLIENTE, (cAliasQry)->E1_LOJA) , ; //04-COD_PARTICIPANTE
 		Iif(nTpEmData == 1, E1_EMIS1,E1_EMISSAO ),; //05-EMISSAO
 		"2",;					//06-NATUREZ 1-PAGAR 2-RECEBER
 		E1_TPESOC,;			//07-TIP_SERV
 		E1_HIST,; 				//08-OBSERVACAO
 		cTipoDoc,;				//09-CODMOD_DOC
 		cNumFat,; 				//10-NUM_DOC
 		cSerie,; 				//11-SER_DOC
 		"",;					//12-SUBSER_DOC
 		nVlrBruto,	;			//13-VLR_BRUTO
 		nVlrMat,;				//14-VLR_ EQUIP_DED_INSS
 		nVlrAlim,;				//15-VLR_ ALIMENT_DED_INSS
 		nVlrTrans,;			//16-VLR_TRANSP_DED_INSS
 		nVlrBaseIN,; 			//17-VLR_BASE_CALCULO_INSS
 		E1_INSS,;  			//18-VALOR_TRIBUTO_INSS
 		nVlrSub,;				//19-VLR_RET_SERV_SUBCONT
 		nVlrDedPr,;			//20-VLR_RET_PRIN_N_EFET_INSS
 		cTpDedProc,;			//21-TP_PROC_RET_PRIN_N_EFET_INSS
 		cDedProc,;				//22-NR_PROC_RET_PRIN_N_EFET_INSS
 		nAPos15,;				//23-VLR_SER_15_ANOS
 		nAPos20,;				//24-VLR_SER_20_ANOS
 		nAPos25,;				//25-VLR_SER_25_ANOS
 		nVlrAdic,;				//26-VLR_ADICIONAL
 		nVlrAdiPr,;			//27-VLR_RET_ADC_N_EFET_INSS
 		cTpAdiProc,;			//28-TP_PROC_RET_ADC_N_EFET_INSS
 		cAdiProc,;				//29-NR_PROC_RET_ADC_N_EFET_INSS
 		E1_CONTA,;				//30-COD_CONT_ANAL
 		If(FKF_CPRB=="1", "1","0" ),;				//31-IND_CPRB
 		StrTran(Strtran(FKF_CNAE,"-"),"/"),;		//32-COD_ATV_ECON
 		FKF_TPREPA,;			//33-TP_REPASSE 
 		"",;					//34-TP_PROC_COMERC_RURAL
 		"",;					//35-NR_PROC_COMERC_RURAL
 		nVlrCP,;				//36-VLR_CP
 		nVlrGilrat,;			//37-VLR_GILRAT
 		nVlrSenar,;			//38-VLR_SENAR
 		0,;						//39-VLR_CP_SUSP
 		0,;						//40-VLR_RAT_SUSP
 		0,}))					//41-VLR_SENAR_SUSP
	
		FConcTxt( aRegs, nHdlTxt)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTpSaida == "2"
			FConcST1()
		EndIf
	
 		(cAliasQry)->( DBSkip() )
 	EndDo

(cAliasQry)->(DBCloseArea())
RestArea(aAreaSE1)
RestArea(aAreaSF2)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FExpT154AA 
Gera os registros do Layout T154AA de baixas a pagar com IR e PCC - Pagamentos

@param nRecno - Caso queira exportar somente um recno em especifico
@return lRet Retorna .t. para final de execução

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------
//Função de exportação de pagamentos do contas a pagar com IR e PCC
Function FExpT154AA(nRecno )
Local cQuery     := ""
Local cAliasQry  := GetNextAlias()
Local lRet       := .T.
Local aAreaSE2   := SE2->(GetArea())
Local aAreaSA2   := SA2->(GetArea())
Local cRegAA     := "T154AA"
Local aRegsAA    := {}
Local aRegsAB    := {}
Local cRegAB     := "T154AB"
Local lCalcIssBx := IsIssBx("P")
Local lPCCBaixa  := SuperGetMv("MV_BX10925",.T.,"2") == "1"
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
Local cChavefk7  := ""
Local cIdDoc     := ""
Local cIndSus    := ""
Local cIndDec    := ""
Local nRecAnt    := 0
Local lPA        := .F.
Local cAliasPA   := GetNextAlias()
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

If nRecno > 0
	SE2->(DBGoto(nRecno))
	If SE2->E2_TIPO $ MVPAGANT
		lPA := .T.
	EndIf
EndIf	

If !lPA
	//Busca os pagamentos de titulos NF, desconsidera a compensação
	cQuery := "SELECT SE5.E5_VALOR, SE5.E5_VLJUROS, SE5.E5_VLMULTA, SE5.E5_VLCORRE, SE5.E5_VLDESCO,SE5.E5_SEQ,"
	cQuery += "SE5.E5_VRETISS, SE5.E5_VRETIRF,SE5.E5_VRETPIS, SE5.E5_VRETCOF , SE5.E5_VRETCSL, SE5.E5_DATA, "
	cQuery += "SE2.E2_VENCTO, SE2.E2_VENCREA, SE2.E2_PIS, SE2.E2_CSLL, SE2.E2_COFINS, SE2.E2_IRRF, SE2.E2_BASEPIS, "
	cQuery += "SE2.E2_ISS, SE2.E2_INSS,"
	cQuery += "SE2.E2_PREFIXO, SE2.E2_NUM, SE2.E2_BASECOF, SE2.E2_BASECSL, SE2.E2_BASEIRF, SE2.E2_SALDO, "   
	cQuery += "SA2.A2_CALCIRF, "
	cQuery += cIsNullSQL + "(FKF.FKF_INDSUS,' ') FKF_INDSUS, "
	cQuery += cIsNullSQL + "(FKF.FKF_INDDEC,' ') FKF_INDDEC, "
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
	cQuery += "FROM " + RetSqlName("SE5")+" SE5, "
	cQuery += RetSqlName("SA2") + " SA2, "
	cQuery += RetSqlName("SE2") + " SE2 "  
	cQuery += " LEFT JOIN " + RetSqlName("FK7") + " FK7 ON (FK7.FK7_ALIAS = 'SE2' AND FK7.D_E_L_E_T_ = ' ' AND "
	cQuery += " SE2.E2_FILIAL 	= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,1," +STR(nTamFil) + ")) AND "	
	cQuery += " SE2.E2_PREFIXO 	= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+2) +"," + STR(nTamE2Pref) + ")) AND "
	cQuery += " SE2.E2_NUM 		= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE2Pref+3) +"," + STR(nTamE2Num) + ")) AND "
	cQuery += " SE2.E2_PARCELA 	= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE2Pref+nTamE2Num+4)+","+STR(nTamE2Par)+")) AND "
	cQuery += " SE2.E2_TIPO 		= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE2Pref+nTamE2Num+nTamE2Par+5)+","+STR(nTamE2Tipo)+")) AND "
	cQuery += " SE2.E2_FORNECE 	= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE2Pref+nTamE2Num+nTamE2Par+nTamE2Tipo+6)+","+STR(nTamE2For)+")) AND "
	cQuery += " SE2.E2_LOJA 		= RTRIM("+cSubstSQL+"(FK7.FK7_CHAVE ,"+STR(nTamFil+nTamE2Pref+nTamE2Num+nTamE2Par+nTamE2Tipo+nTamE2For+7)+","+STR(nTamE2Lj)+")) "
	cQuery += ") LEFT JOIN " + RetSqlName("FKF") + " FKF ON (FK7.FK7_IDDOC = FKF.FKF_IDDOC AND FKF.D_E_L_E_T_ = ' ' ) "
	
	cQuery += "WHERE "
	cQuery += " SE5.E5_FILIAL = '" + xFilial("SE5") + "'"
	cQuery += " AND SE5.E5_FILORIG = '" + cFilAnt + "'"
	cQuery += " AND SE5.E5_RECPAG = 'P' "
	cQuery += " AND SE5.D_E_L_E_T_ = ' ' "
	cQuery += " AND SE5.E5_TIPODOC NOT IN ('DC','D2','JR','J2','TL','MT','M2','CM','C2','TR','TE','E2','CH','ES','PA') "
	cQuery += " AND SE5.E5_SITUACA NOT IN ('C','E','X')"
	cQuery += " AND SE5.E5_MOTBX != 'CMP' "
	cQuery += " AND SA2.A2_FILIAL = '" + xFilial("SA2")  + "' "
	cQuery += " AND SE5.E5_CLIFOR = SA2.A2_COD "
	cQuery += " AND SE5.E5_LOJA = SA2.A2_LOJA "
	cQuery += " AND SA2.D_E_L_E_T_ = ' ' "
	cQuery += " AND SE2.E2_FILIAL = '" + xFilial("SE2")  + "' "
	cQuery += " AND SE5.E5_PREFIXO= SE2.E2_PREFIXO " 
	cQuery += " AND SE5.E5_NUMERO=SE2.E2_NUM " 
	cQuery += " AND SE5.E5_PARCELA=SE2.E2_PARCELA " 
	cQuery += " AND SE5.E5_TIPO=SE5.E5_TIPO " 
	cQuery += " AND SE5.E5_CLIFOR=SE2.E2_FORNECE" 
	cQuery += " AND SE5.E5_LOJA=SE2.E2_LOJA " 
	cQuery += " AND SE2.D_E_L_E_T_ = ' ' "
	If nRecno > 0
		cQuery += "AND SE2.R_E_C_N_O_ = " + str(nRecno)
	Else
		If nTpPgPessoa = 1 // Pessoa física
			cQuery += "AND SA2.A2_TIPO = 'F' "
		ElseIf nTpPgPessoa = 2 // Pessoa Juridica
			cQuery += "AND SA2.A2_TIPO = 'J' "
		ElseIf nTpPgPessoa = 3 // Pessoa Juridica
			cQuery += "AND SA2.A2_TIPO = 'X' "
		Else	
			cQuery += "AND SA2.A2_TIPO IN('F','J','X') "
		EndIf
		
		If !Empty(cForDe)
			cQuery += "AND SE2.E2_FORNECE >= '" + cForDe + "' "	
		EndIf
		If !Empty(cForAte)
			cQuery += "AND SE2.E2_FORNECE <= '" + cForAte + "' "	
		EndIf
	
		If !Empty(cPrefE2De)
			cQuery += "AND SE2.E2_PREFIXO >= '" + cPrefE2De + "' "	
		EndIf
		If !Empty(cPrefE2Ate)
			cQuery += "AND SE2.E2_PREFIXO <= '" + cPrefE2Ate + "' "	
		EndIf
			
		If !Empty(cNumE2De)
			cQuery += "AND SE2.E2_NUM >= '" + cNumE2De + "' "	
		EndIf
		If !Empty(cNumE2Ate	)
			cQuery += "AND SE2.E2_NUM <= '" + cNumE2Ate + "' "	
		EndIf
			
	EndIf
	If nTpPgData == 3 .and. !Empty(dDataBxAte)// baixa  		
		cQuery += " AND SE5.E5_DATA <= '" + Dtos(dDataBxAte) + "' "
	ElseIf nTpPgData == 1 .and. !Empty(dDataBxAte)
		cQuery += " AND SE2.E2_VENCREA <= '" + Dtos(dDataBxAte) + "' "
	ElseIf nTpPgData == 2 .and. !Empty(dDataBxAte)
		cQuery += " AND SE2.E2_VENCTO <= '" + Dtos(dDataBxAte) + "' "
	EndIf

	//SOMENTE titulo que teve retenção de IR e PCC
	cQuery += " AND ((SE5.E5_VRETPIS + SE5.E5_VRETCOF + SE5.E5_VRETCSL + SE5.E5_VRETIRF) > 0 "
	cQuery += " OR (SE2.E2_IRRF + SE2.E2_PIS + SE2.E2_COFINS + SE2.E2_CSLL ) > 0) 
	//Não considera faturas, liquidações e devoluções
	cQuery += " AND SE5.E5_MOTBX NOT IN ('FAT','LIQ','DEV') " 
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
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)
	
	While (cAliasQry)->(!Eof())
	
		lIRBaixa :=  (cAliasQry)->A2_CALCIRF == "2"
		
		nValorbase := 0
		nValorBx := 0
		//RECOMPOE VALOR DA BAIXA
		If ((cAliasQry)->E5_SEQ == (cAliasQry)->SEQMAX .and. (cAliasQry)->E2_SALDO == 0)  .or. lLiquido// se for a ultima baixa
	
			If ((cAliasQry)->E5_SEQ == (cAliasQry)->SEQMAX .and. (cAliasQry)->E2_SALDO == 0) 
				nValorBx :=(cAliasQry)->(E5_VALOR) + ;
					If(lIRBaixa, (cAliasQry)->E5_VRETIRF,(cAliasQry)->E2_IRRF)+If(lPccBaixa,(cAliasQry)->(E5_VRETPIS+E5_VRETCOF+E5_VRETCSL),(cAliasQry)->(E2_PIS+E2_COFINS+E2_CSLL )) +;
					If(!lCalcIssBx,(cAliasQry)->E5_VRETISS,(cAliasQry)->E2_ISS) + (cAliasQry)->E2_INSS
			Else
				nValorBx :=(cAliasQry)->(E5_VALOR) + ;
					If(lIRBaixa, (cAliasQry)->E5_VRETIRF,0)+If(lPccBaixa,(cAliasQry)->(E5_VRETPIS+E5_VRETCOF+E5_VRETCSL),0) +;
					If(!lCalcIssBx,(cAliasQry)->E5_VRETISS,0)

			EndIf		
		
			If lJurMulDes
					
				nValorbase := nValorBx
			Else
				nValorbase := nValorBx - (cAliasQry)->E5_VLJUROS - (cAliasQry)->E5_VLMULTA + (cAliasQry)->E5_VLDESCO
			EndIf	 		
		Else // baixa parcial
			
				nValorBx := (cAliasQry)->E5_VALOR
				If lJurMulDes
					nValorbase := (cAliasQry)->(E5_VALOR)+ ;
					If(lIRBaixa, (cAliasQry)->E5_VRETIRF,0)+If(lPccBaixa,(cAliasQry)->(E5_VRETPIS+E5_VRETCOF+E5_VRETCSL),0) +;
					If(!lCalcIssBx,(cAliasQry)->E5_VRETISS,0)
	
				Else	
					nValorbase := (cAliasQry)->(E5_VALOR - E5_VLJUROS - E5_VLMULTA + E5_VLDESCO)+ ;
					If(lIRBaixa, (cAliasQry)->E5_VRETIRF,0)+If(lPccBaixa,(cAliasQry)->(E5_VRETPIS+E5_VRETCOF+E5_VRETCSL),0) +;
					If(!lCalcIssBx,(cAliasQry)->E5_VRETISS,0)
				EndIf	
				
		EndIf			
						
		//*******INICIO REGISTRO 154 - BAIXAS 					
		If nTpPgData == 3 // baixa  		
			dDataPg := (cAliasQry)->E5_DATA 
		ElseIf nTpPgData == 1
			dDataPg := (cAliasQry)->E2_VENCREA
		ElseIf nTpPgData == 2
			dDataPg := (cAliasQry)->E2_VENCTO
		EndIf
			
		//envia o registro de pagamentos do titulo	
		aRegsAA := {}
		cRegAA         := "T154AA"
		(cAliasQry)->( Aadd( aRegsAA, {  ;
		cRegAA,; 				// TIPO REGISTRO
		E5_SEQ,;				//NUM_PARC
		nValorBx,;				//VLR_PARC
		dDataPg,;				//DT_PGTO
		FKF_INDSUS,;			//IND_SUSP_EXIGIB
		FKF_INDDEC	}))			//IND_DEC_TERC
			
		FConcTxt( aRegsAA, nHdlTxt)
		
		//*******FIM REGISTRO 154 - BAIXAS 
		
		//*******INICIO REGISTRO 154AB -TRIBUTOS GERADOS NA BAIXA 
		If lGerT154AB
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
			
			cQryImp := " SELECT E2_NATUREZ,E2_VALOR,E2_CODRET, E2_SEQBX  FROM " + RetSqlName("SE2")
			cQryImp += " WHERE " 
			cQryImp += " E2_FILIAL = '" + xFilial("SE2") +"' "
			cQryImp += " AND E2_PREFIXO = '" + (cAliasQry)->E2_PREFIXO + "' "
			cQryImp += " AND E2_NUM = '" + (cAliasQry)->E2_NUM + "' "
			cQryImp += " AND E2_TIPO IN " + FormatIn(MVTAXA+"|"+MVTXA+"|","|") 
			cQryImp += " AND E2_NATUREZ IN " + FormatIn(cNaturs,"|") 
			cQryImp += " AND E2_FORNECE = '" + cForUniao + "' "
			cQryImp += " AND E2_LOJA = '" + cLojUniao + "' "
			cQryImp += " AND (E2_SEQBX = '" + (cAliasQry)->E5_SEQ + "' OR  E2_SEQBX = ' ' )"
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
						aRegsAB := {}
						cRegAB         := "T154AB"
						IMPBXA->( Aadd( aRegsAB, {  ;
							cRegAB,; 				// TIPO REGISTRO
							cCodTrib,;				// TRIBUTO Ver codigo correspondente do imposto no TAF
							E2_CODRET,;			// COD_PAGTO
							nValorbase,;			//BASE_CALCULO
							E2_VALOR}))			//VLR_TRIBUTO
						
						FConcTxt( aRegsAB, nHdlTxt)
					EndIf
				Else
					// imposto gerado na emissao
					//aplica proporção do valor baixado					
					nPropBx := Round((nValorbase * 100 ),2)/ nBaseImp
					nPropImp := Round((IMPBXA->E2_VALOR * nPropBx),2) / 100

					If (cAliasQry)->E5_SEQ == (cAliasQry)->SEQMAX .and. (cAliasQry)->E2_SALDO == 0//ultima baixa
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
						aRegsAB := {}
						cRegAB         := "T154AB"
						IMPBXA->( Aadd( aRegsAB, {  ;
							cRegAB,; 				// TIPO REGISTRO
							cCodTrib,;				// TRIBUTO Ver codigo correspondente do imposto no TAF
							E2_CODRET,;			// COD_PAGTO
							nValorbase,;			//BASE_CALCULO
							nPropImp}))			//VLR_TRIBUTO
							
						FConcTxt( aRegsAB, nHdlTxt)
					EndIf	
				
				EndIf		
				IMPBXA->( DBSkip() )
			EndDo
		
			IMPBXA->(DBCloseArea())
			
		EndIf
		//*******FIM REGISTRO 154AB -TRIBUTOS GERADOS NA BAIXA	
			
			
		(cAliasQry)->(DbSkip())
	EndDo
	(cAliasQry)->(DBCloseArea())

Else
	//Busca os impostos de pagamentos antecipados
	cQuery := "SELECT "
	cQuery += "SE2.E2_FILIAL, SE2.E2_FORNECE, SE2.E2_LOJA, SE2.E2_CODRET,SE2.E2_VENCREA, SE2.E2_PREFIXO, "
	cQuery += "SE2.E2_NUM, SE2.E2_PARCELA, SE2.E2_TIPO, SE2.E2_NATUREZ, SE2.E2_BAIXA, SE2.E2_EMIS1,SE2.E2_SEQBX, "
	cQuery += "SE2.E2_EMISSAO,SE2.E2_VENCTO, SE2.E2_VALOR, SE2.E2_INSS, SE2.E2_IRRF, SE2.E2_ISS, SE2.E2_PIS, SE2.E2_COFINS, SE2.E2_CSLL, "
	cQuery += "SE2.E2_PARCIR, SE2.E2_PARCPIS,SE2.E2_FILORIG,SE2.R_E_C_N_O_ "
	cQuery += "," + cIsNullSQL + "(PAI.R_E_C_N_O_,0) RECNOPAI "
	cQuery += ", SE2.E2_TITPAI, SA2.A2_CALCIRF"
	cQuery += " FROM " + RetSqlName("SE2") +" SE2 "
	
	cQuery += " LEFT JOIN " + RetSqlName("SE2") +" PAI ON " 
	cQuery += " (SE2.E2_FILIAL = PAI.E2_FILIAL AND " 
	If "MYSQL" $ cBDname
		cQuery += " CONCAT( PAI.E2_PREFIXO,PAI.E2_NUM,PAI.E2_PARCELA,PAI.E2_TIPO,PAI.E2_FORNECE,PAI.E2_LOJA) = SE2.E2_TITPAI AND "
	ElseIf cBDname $ "DB2|POSTGRES|MSSQL"  .OR. ( cBDname == "DB2/400" .And. Upper(cSrvType) == "ISERIES" )
		cQuery += " PAI.E2_PREFIXO = RTRIM(" + Iif(cBDname $ "DB2|POSTGRES","SUBSTR","SUBSTRING") + "(SE2.E2_TITPAI ,1," +STR(nTamE2Pref) + "))"
		cQuery += " AND PAI.E2_NUM = RTRIM(" + Iif(cBDname $ "DB2|POSTGRES","SUBSTR","SUBSTRING") + "(SE2.E2_TITPAI ,"+STR(nTamE2Pref+1) +"," + STR(nTamE2Num) + "))"
		cQuery += " AND PAI.E2_PARCELA =  RTRIM(" + Iif(cBDname $ "DB2|POSTGRES","SUBSTR","SUBSTRING") + "(SE2.E2_TITPAI ,"+STR(nTamE2Pref+nTamE2Num+1)+","+STR(nTamE2Par)+"))"
		cQuery += " AND PAI.E2_TIPO = RTRIM(" + Iif(cBDname $ "DB2|POSTGRES","SUBSTR","SUBSTRING") + "(SE2.E2_TITPAI ,"+STR(nTamE2Pref+nTamE2Num+nTamE2Par+1)+","+STR(nTamE2Tipo)+"))"
		cQuery += " AND PAI.E2_FORNECE = RTRIM(" + Iif(cBDname $ "DB2|POSTGRES","SUBSTR","SUBSTRING") + "(SE2.E2_TITPAI,"+STR(nTamE2Pref+nTamE2Num+nTamE2Par+nTamE2Tipo+1)+","+STR(nTamE2For)+"))"
		cQuery += " AND PAI.E2_LOJA = RTRIM(" + Iif(cBDname $ "DB2|POSTGRES","SUBSTR","SUBSTRING") + "(SE2.E2_TITPAI,"+STR(nTamE2Pref+nTamE2Num+nTamE2Par+nTamE2Tipo+nTamE2For+1)+","+STR(nTamE2Lj)+")) AND"
	Else
		cQuery += " PAI.E2_PREFIXO||PAI.E2_NUM||PAI.E2_PARCELA||PAI.E2_TIPO||PAI.E2_FORNECE||PAI.E2_LOJA = SE2.E2_TITPAI AND "
	EndIf	
			
	cQuery += " PAI.E2_TIPO IN " + FormatIn(MVPAGANT,"|") + " "
	
	If nRecno > 0
		cQuery += "AND PAI.R_E_C_N_O_ = " + str(nRecno) + " "
	Else 
		If !Empty(cForDe)
			cQuery += "AND PAI.E2_FORNECE >= '" + cForDe + "' "	
		EndIf
		If !Empty(cForAte)
			cQuery += "AND PAI.E2_FORNECE <= '" + cForAte + "' "	
		EndIf
		
		If !Empty(cPrefE2De)
			cQuery += "AND PAI.E2_PREFIXO >= '" + cPrefE2De + "' "	
		EndIf
		If !Empty(cPrefE2Ate)
			cQuery += "AND PAI.E2_PREFIXO <= '" + cPrefE2Ate + "' "	
		EndIf
				
		If !Empty(cNumE2De)
			cQuery += "AND PAI.E2_NUM >= '" + cNumE2De + "' "	
		EndIf
		If !Empty(cNumE2Ate	)
			cQuery += "AND PAI.E2_NUM <= '" + cNumE2Ate + "' "	
		EndIf
			
		If !Empty(dDataPgDe) .And. !Empty(dDataPgAte)
					
			If nTpPgEmis == 1
				cQuery += "AND ( PAI.E2_EMIS1 >= '" + Dtos(dDataPgDe ) + "' AND PAI.E2_EMIS1 <= '" + Dtos(dDataPgAte) + "')  "
			ElseIf nTpPgEmis == 2
				cQuery += "AND ( PAI.E2_EMISSAO >= '" + Dtos(dDataPgDe) + "' AND PAI.E2_EMISSAO <= '" + Dtos(dDataPgAte) + "')   "
			EndIf	
		EndIf
	EndIf
	cQuery += "AND PAI.D_E_L_E_T_= ' ' )"
	cQuery += " JOIN " +  RetSqlName("SA2") + " SA2 ON "
	cQuery += "(PAI.E2_FORNECE = SA2.A2_COD AND PAI.E2_LOJA = SA2.A2_LOJA AND SA2.D_E_L_E_T_ = ' ' "
	cQuery += " AND SA2.A2_FILIAL = '" + xFilial("SA2") + "' "
	If nTpPgPessoa = 1 // Pessoa física
		cQuery += "AND SA2.A2_TIPO = 'F' "
	ElseIf nTpPgPessoa = 2 // Pessoa Juridica
		cQuery += "AND SA2.A2_TIPO = 'J'  "
	ElseIf nTpPgPessoa = 3 // Pessoa Exterior
		cQuery += "AND SA2.A2_TIPO = 'X'  "
	Else	
		cQuery += "AND SA2.A2_TIPO IN ('J', 'F', 'X')  "
	EndIf
	cQuery += ") "			
	cQuery += " WHERE SE2.E2_FILIAL = '" + xFilial("SE2") + "' "
	cQuery += " AND SE2.E2_DIRF IN ('1','S')"
	cQuery += " AND SE2.E2_CODRET != ' '  "
	cQuery += " AND SE2.E2_TIPO IN " +  FormatIn(MV_CRNEG+"|"+MV_CPNEG+"|"+MVIRABT+"|"+MVCSABT+"|"+MVCFABT+"|"+MVPIABT+"|"+MVABATIM+"|"+MVISS+"|"+MVTAXA+"|"+MVTXA+"|"+MVINSS+"|"+"SES","|") + " AND "
	cQuery += " SE2.D_E_L_E_T_= ' ' "
	
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasPA, .F., .T.)
	
	DBSelectArea("FKF")
	FKF->(DBSetOrder(1)) // FKF_FILIAL, FKF_IDDOC
	While  (cAliasPA)->(!Eof())
		
		
		nValorBx := 0
		cIndSus := ""
		cIndDec := ""
		
		
		If !Empty((cAliasPA)->(RECNOPAI))
			SE2->(DbGoto((cAliasPA)->(RECNOPAI)))
		EndIf	
		
		lIRBaixa :=  (cAliasPA)->A2_CALCIRF == "2"
		If nRecAnt <> (cAliasPA)->(RECNOPAI)
			//*******INICIO REGISTRO 154 - BAIXAS 					
			If nTpPgData == 3 // baixa  		
				dDataPg := SE2->E2_EMISSAO 
			ElseIf nTpPgData == 1
				dDataPg := SE2->E2_VENCREA
			ElseIf nTpPgData == 2
				dDataPg := SE2->E2_VENCTO
			EndIf
			cChavefk7 := SE2->E2_FILIAL + "|" +  SE2->E2_PREFIXO + "|" + SE2->E2_NUM + "|" + SE2->E2_PARCELA + "|" + SE2->E2_TIPO + "|" +;
			SE2->E2_FORNECE+ "|" + SE2->E2_LOJA
		
			cIdDoc := FINGRVFK7("SE2", cChavefk7)
		
			If FKF->(DBSeek(xFilial("FKF") + cIdDoc) )
				cIndSus := FKF_INDSUS
				cIndDec := FKF_INDDEC
			EndIf
			nValorBx :=SE2->E2_VALOR + If(lIRBaixa, SE2->E2_IRRF ,0)+If(lPccBaixa,SE2->(E2_PIS+E2_COFINS+E2_CSLL),0) +;
					If(!lCalcIssBx,SE2->E2_ISS,0)
					
			
			//envia o registro de pagamentos do titulo	
			aRegsAA := {}
			cRegAA         := "T154AA"
			Aadd( aRegsAA, {  ;
			cRegAA,; 				// TIPO REGISTRO
			"01",;					//NUM_PARC
			nValorBx,;				//VLR_PARC
			dDataPg,;				//DT_PGTO
			cIndSus,;				//IND_SUSP_EXIGIB
			cIndDec	})			//IND_DEC_TERC
			
			FConcTxt( aRegsAA, nHdlTxt)
			
			nRecAnt := (cAliasPA)->(RECNOPAI)
		EndIf
	
		// PARA PAs enviar PCC e IR mesmo que nao tenha compensação, pois houve um pagamento 
		//*******INICIO REGISTRO 154AB -TRIBUTOS GERADOS NA BAIXA 
		If lGerT154AB
		
			If Alltrim((cAliasPA)->E2_NATUREZ) $ cNatPis+"|"+cNatCof+"|"+cNatCsl+"|"+cNatIrf
				cCodTrib := ""
				Do Case
					Case Alltrim((cAliasPA)->E2_NATUREZ) $ cNatPis
						cCodTrib := "06" 
					
					Case Alltrim((cAliasPA)->E2_NATUREZ) $ cNatCof
						cCodTrib := "07"
							
					Case Alltrim((cAliasPA)->E2_NATUREZ) $ cNatCsl
						cCodTrib := "18"
								
					Case Alltrim((cAliasPA)->E2_NATUREZ) $ cNatIrf
						cCodTrib := "12"
				EndCase
				If !Empty(cCodTrib)
					//envia o registro de impostos retidos
					aRegsAB := {}
					cRegAB         := "T154AB"
					(cAliasPA)->( Aadd( aRegsAB, {  ;
					cRegAB,; 				// TIPO REGISTRO
					cCodTrib,;				// TRIBUTO Ver codigo correspondente do imposto no TAF
					E2_CODRET,;			// COD_PAGTO
					nValorBx,;				//BASE_CALCULO
					E2_VALOR}))			//VLR_TRIBUTO
							
					FConcTxt( aRegsAB, nHdlTxt)
				EndIf	
			
			EndIf
		EndIf	
	
		(cAliasPA)->(DBSkip())
	
	EndDo
	
	(cAliasPA)->(DBCloseArea())
EndIf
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
		MsgAlert( " Não foi encontrada e/ou não foi possivel a abertura Exclusiva da tabela TAFST1 no mesmo Ambiente de ERP!" )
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
/*/{Protheus.doc} CriaArqTRB() 
Cria o arquivo de trabalho para armazenar os registros enviados ao TAF para relatorio

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------
Static Function CriaArqTRB()
Local aCampos := {}
Local aCamposPg := {}
Private cArqTrb := ""
Private cIndTRBI1 := ""
Private cArqTrb2 := ""
Private cIndTRBI2 := ""

	// TRB de titulos	
	aCampos :=	{}
	
	aAdd (aCampos, {"FILIAL"		,	"C",	nTamFil						,	0})
	aAdd (aCampos, {"RECPAG"		,	"C",	01								,	0})
	aAdd (aCampos, {"PREFIXO"	,	"C",	Max(nTamE2Pref,nTamE1Pref) 	,	0})
	aAdd (aCampos, {"NUMERO"		,	"C",	Max(nTamE1Num,nTamE2Num)		,	0})
	aAdd (aCampos, {"PARCELA"	,	"C",	Max(nTamE1Par,nTamE2Par)		,	0})
	aAdd (aCampos, {"TIPO"		,	"C",	Max(nTamE1Tipo,nTamE2Tipo)	,	0})
	aAdd (aCampos, {"CLIFOR"		,	"C",	Max(nTamE1Cli,nTamE2For)		,	0})
	aAdd (aCampos, {"LOJA"		,	"C",	Max(nTamE1Lj,nTamE2Lj)		,	0})
	aAdd (aCampos, {"EMISSAO"	,	"D",	8								,	0})
	aAdd (aCampos, {"TPESOC"		,	"C",	02								,	0})
	aAdd (aCampos, {"VLBRUTO"	,	"N",	18								,	2})
	aAdd (aCampos, {"DEDEQUIP"	,	"N",	18								,	2})
	aAdd (aCampos, {"DEDALIMEN"	,	"N",	18								,	2})
	aAdd (aCampos, {"DEDTRANSP"	,	"N",	18								,	2})
	aAdd (aCampos, {"VLBASEINSS",	"N",	18								,	2})
	aAdd (aCampos, {"VLINSS"		,	"N",	18								,	2})
	cArqTrb := CriaTrab(aCampos,.T.)
	dbUseArea( .T.,, cArqTrb, "TRBINSS", .F., .F. )
	cIndTRBI1 := CriaTrab(,.F.)
	IndRegua( "TRBINSS",cIndTRBI1,"FILIAL+RECPAG+PREFIXO+NUMERO+PARCELA+TIPO+CLIFOR+LOJA",,,"Selecionando Registros...")
	DbSelectArea ("TRBINSS")
	TRBINSS->( dbClearIndex() )
	TRBINSS->( dbSetIndex(cIndTRBI1+OrdBagExt()) )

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
	IndRegua( "TRBPGTO",cIndTRBI2,"FILIAL+RECPAG+PREFIXO+NUMERO+PARCELA+TIPO+CLIFOR+LOJA+CODRET",,,"Selecionando Registros...")
	DbSelectArea ("TRBPGTO")
	TRBPGTO->( dbClearIndex() )
	TRBPGTO->( dbSetIndex(cIndTRBI2+OrdBagExt()) )
	
	
Return