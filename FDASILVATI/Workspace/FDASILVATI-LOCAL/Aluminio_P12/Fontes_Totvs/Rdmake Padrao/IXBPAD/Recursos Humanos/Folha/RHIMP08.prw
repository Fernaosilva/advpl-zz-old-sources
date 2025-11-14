#INCLUDE "fileio.ch"
#INCLUDE "protheus.ch"
#INCLUDE "folder.ch"
#INCLUDE "tbiconn.ch"
#INCLUDE "topconn.ch"   
#INCLUDE "RHIMP08.ch"
                            
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºMetodo    ³RHIMP08Mat       ºAutor  ³Josias de Afelis    º Data ³ 09/03/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Responsavel em Processar a Importacao dos funcionarios para a 	º±±
±±º          ³Tabela SRA.                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Integracao do Modulo de RH dos Sistemas Logix X Protheus.         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³fName - Nome do Arquivo 						                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³                                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º27/12/2013³ Daniel .A.Braga  ³TIEAUH³ Adicionando AllTrim nos campo de Filialº±±
±±º          ³                  ³      ³ Implementação com campo RA_NUMENDE()   º±±
±±º15/06/2014³ Luis Trombini	³  	   ³ Ajuste eSocial						    º±±
±±º12/01/2015³ Luis Trombini	³  	   ³ Ajuste nas gravações dos campos RA_ZONAº±±
±±º          ³           	    ³  	   ³ RA_SECAO, RA_ENDERECO, RA_lOGRADO, 	º±±
±±º          ³           	    ³  	   ³ RA_NUNLOGR,RA_TPLOGR, RA_RGORG,RA_RGEXPº±±
±±º15/07/2015³ Renan Borges	    ³TSH758³ Ajuste para migrar corretamente, funci-º±±
±±º          ³           	    ³  	   ³ nários mesmo quando a mensagem única deº±±
±±º          ³           	    ³  	   ³ funcionários estiver ativa.            º±±
±±º11/08/2015³ Luís Trombini    ³TTBOQP³ Nova carga dos fontes de integração    º±±
±±º          ³                  ³      ³ Logix Protheus.						º±±
±±º17/09/2015³ Christiane Vieira³TTHNVM³ Implementação da carga dos campos do   º±±
±±º          ³                  ³      ³ eSocial.        						º±±
±±º11/11/2015³ Renan Borges	    ³TTMTHX³ Ajuste para migrar funcionários corretaº±±
±±º          ³           	    ³  	   ³ mente quando estes possuem CPF  e o ar-º±±
±±º          ³           	    ³  	   ³ quivo MSRELRDZ é lido internamente paraº±±
±±º          ³           	    ³  	   ³ realizar o relacionamento dos funcioná-º±±
±±º          ³           	    ³  	   ³ rios com participantes.                º±±
±±º24/02/2016³ M. Silveira	    ³TUKDUJ³ Substituida StrTokArr2 por StrTokArr pqº±±
±±º          ³           	    ³  	   ³ o BIN do RoboPath eh inferior a 2014.  º±±
±±º          ³           	    ³  	   ³ Corrigida a chamada da AjusSX7SRA.     º±±
±±º14/03/2016³ M. Silveira      ³TUQTHG³ Corrigida a quantidade de elementos do º±±
±±º          ³           	    ³  	   ³ E-Social na validacao do arquivo.      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function RHIMP08Mat(fName)
Local cBuffer       := ""
Local cBufAux   	:= ""
Local cEmpresaArq   := ""
Local cFilialArq    := ""
Local cRA_mat	    := ""
Local cEmpAux	    := ""
Local cFilAux       := ""
Local cDescErro	   	:= ""
Local cRAtpContr    := ""
Local cEmpOrigem    := '00'
Local cFilialOrigem := '00'
Local lIncluiu 	    := .F.
Local lExiste       := .F.
Local lMsBlQl		:= .F.
Local nPos			:= 0
Local nPosIni       := 0
Local nPosFim       := 0
Local nPosFimFilial := 0
Local nCount        := 0
Local nlidos        := 0
Local iX			:= 0
Local nAux			:= 1
Local aCampos       := {}
Local aRotina       := {}
Local aLinha		:= {}
Local dRAvctoExp2   := CtoD('  /  /    ')
Local dRAvctoExp    := CtoD('  /  /    ')
Local lErroAuto	    := .F.
Local nPosArq		:= 0

Private aErro := {}
Private lMsErroAuto   := .F.
Private lAutoErrNoFile := .T.
Private BaseObri := .T.
Private lItemClVl := .T.

nCount := U_RIM01Line(fName)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Numero de registros a importar                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua(nCount)

FT_FUSE(fName)
FT_FGOTOP()

AAdd(aRotina, {"Pesquisar"    , "PesqBrw",    0, 1, NIL, .F.})		//"Pesquisar"
AAdd(aRotina, {"Visualizar" , "Gpea010Vis", 0, 2})	 	   		//"Visualizar"
AAdd(aRotina, {"Incluir", "Gpea010Inc", 0, 3, 81})	//"Incluir"
AAdd(aRotina, {"Alterar", "Gpea010Alt", 0, 4, 82})	//"Alterar"
AAdd(aRotina, {"Excluir", "Gpea010Del", 0, 5, 3}) 	//"Excluir"
AAdd(aRotina, {"Legenda", "GpLegend",   0, 6,, .F.})		//"Legenda"
AAdd(aRotina, {"Conhecimento", "MsDocument", 0, 4})           //"Conhecimento"


While !FT_FEOF() //.and. Baseobri
	
	cBuffer := FT_FREADLN()
	
	If Empty(cBuffer)
		FT_FUSE(fName)
		FT_FSKIP()
		cBuffer := FT_FREADLN()
	EndIf
	
	nPosArq := FT_FRecno()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³**** Tratamento especifico devido ao RoboPath nao compilar a funcao StrTokArr2 **** ³
	//³Foi utilizada a funcao StrTokArr, porem, como ela nao considera espacos em branco,  |
	//³o contudo do arquivo esta sendo ajustado de || para | | somente para que a contagem |
	//³dos elementos seja feita corretamente na validacao dos campos do E-Social.          |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cBufAux := cBuffer
	For iX := 1 To Len(cBufAux)
		nPos 	:= AT("||",cBufAux)
		cBufAux := STRTRAN( cBufAux, "||", "| |" )
		iX := If( nPos > 0, nPos, Len(cBufAux) )
	Next iX
	
	aLinha:= {}
	aLinha := StrTokArr(cBufAux,"|")
	If Len(aLinha) < 117
		//Não foram gerados os campos do eSocial
		MsgAlert(OemToAnsi(STR0004), OemToAnsi(STR0002))//Informe a pasta dos arquivo a serem importados!
		Return(Nil)		
		Exit
	Endif
		
	nAux++
	
	nPosFimFilial := At("|", cBuffer)
	cEmpresaArq      := Substr(cBuffer, 1, nPosFimFilial - 1)
	
	nPosIni := nPosFimFilial
	cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	nPosFim := At("|", cBuffer)
	
	cFilialArq := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
	If Empty(cFilialArq)
		cFilialArq := "  "
	EndIf
	
	IF (cEmpresaArq <> cEmpOrigem) .OR. (cFilialArq <> cFilialOrigem)
		lExiste:= .F.
		dbSelectArea("SM0")
		dbGoTop()
		
		RpcClearEnv()
		OpenSm0Excl()
		
		While ! Eof()
			cEmpAux := SM0->M0_CODIGO
			cFilAux := SM0->M0_CODFIL
			
			IF cEmpAux == cEmpresaArq .AND. (Empty(cFilialArq) .OR. allTrim(cFilialArq) == allTrim(cFilAux))
				lExiste := .T.
				SM0->(dbSkip())
				EXIT
			EndIf
			SM0->(dbSkip())
		EndDo
		
		IF lExiste == .T.
			RpcSetType(3)
			PREPARE ENVIRONMENT EMPRESA (cEmpAux) FILIAL (cFilAux) MODULO "GPE" USER "ADMIN" FUNNAME "GPEA010"
			CHKFILE("SR9")
			CHKFILE("SRA")
			CHKFILE("SR3")
			CHKFILE("QAA")
			CHKFILE("SR7")
			CHKFILE("SQ3")
			CHKFILE("RB6")
			CHKFILE("ST1")
			CHKFILE("RD4")
			CHKFILE("RHK")
			CHKFILE("RDk")
			CHKFILE("SRC")
			CHKFILE("CTT")
			CHKFILE("CT0")
			CHKFILE("CTD")
			CHKFILE("CVJ")
			CHKFILE("CVA")
			CHKFILE("CT5")
			CHKFILE("CVG")
			CHKFILE("CW0")
			CHKFILE("CTK")
			CHKFILE("CT2")
			CHKFILE("AKI")
			CHKFILE("AKA")
			CHKFILE("SRF")
			CHKFILE("SPA")
			CHKFILE("SA6")
			CHKFILE("SR6")
			CHKFILE("RCE")
			CHKFILE("SQB")
			CHKFILE("RD0")
			CHKFILE("RDZ")
			AjusSX3SRA()
			AjusSX7()
			AjusSX7SRA()
		Else
			lIncluiu := .F.
			cDescErro := "Funcionários cujo código da empresa igual a " + AllTrim(cEmpresaArq)+'/'+ AllTrim(cFilialArq)+" não foram importados."
			//U_RIM01ERR(cDescErro)
			aAdd(aErro,cDescErro)
		EndIf
		
	EndIf
    

	IF lExiste == .T.
	    cFilAnt:= cFilialArq
		lItemClVl := SuperGetMv( "MV_ITMCLVL", .F., "2" ) $ "13"
		
		// CAMPO 01 ARQUIVO EMPRESA
		aCampos := {}
		
		nlidos   += 1
		lIncluiu := .T.
		lMsBlQl  := .F.
		
		// cAMPO 02 FILIAL
		If 1 == nPosFimFilial
			aAdd(aCampos,{'RA_FILIAL','',NIL})
		Else
			aAdd(aCampos,{'RA_FILIAL',cFilialArq,NIL})
		EndIf
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		cRA_mat  := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
		
		// CAMPO 03 MATRICULA
		If Empty(cRA_mat)
			aAdd(aCampos,{'RA_MAT','',NIL})
		Else
			aAdd(aCampos,{'RA_MAT',cRA_mat,NIL})
		EndIf
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 04 CENTRO DE CUSTO
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_CC',CriaVar("RA_CC"),NIL})
		Else
			aAdd(aCampos,{'RA_CC',Substr(cBuffer, nPosIni + 1, nPosFim  - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		// CAMPO 05 NOME
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_NOME','',NIL})
		Else
			aAdd(aCampos,{'RA_NOME',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*-------------------------------area e linha----------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 06 ITEM CONTABIL
		if lItemClVl
			If (nPosIni + 1) == nPosFim
				aAdd(aCampos,{'RA_ITEM',CriaVar("RA_ITEM"),NIL})
			Else
				aAdd(aCampos,{'RA_ITEM',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
			EndIf
		Endif		
		/*-----------------------------------------------------------------------*/
		
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
				
		// CAMPO 07 DEPARTAMENTO
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_DEPTO',CriaVar("RA_DEPTO"),NIL})
		Else
			aAdd(aCampos,{'RA_DEPTO',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// cAMPO 08 CODIGO FUNÇÃO
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_CODFUNC',CriaVar("RA_CODFUNC"),NIL})
		Else
			aAdd(aCampos,{'RA_CODFUNC',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 09 DATA ADMISSÃO
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_ADMISSA',CriaVar("RA_ADMISSA"),NIL})
		Else
			aAdd(aCampos,{'RA_ADMISSA',CtoD(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 10 DATA OPÇÃO
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_OPCAO ',CriaVar("RA_OPCAO"),NIL})
		Else
			aAdd(aCampos,{'RA_OPCAO ',CtoD(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 11 DATA DEMISSÃO
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_DEMISSA ',CriaVar("RA_DEMISSA"),NIL})
		Else
			aAdd(aCampos,{'RA_DEMISSA ',CtoD(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 12 BANCO DEPOSITO
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_BCDEPSA',CriaVar("RA_BCDEPSA"),NIL})
		Else
			aAdd(aCampos,{'RA_BCDEPSA',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 13 CONTA DEPOSITO
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_CTDEPSA',CriaVar("RA_CTDEPSA"),NIL})
		Else
			aAdd(aCampos,{'RA_CTDEPSA',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 14 BANCO DEPOSITO FGTS
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_BCDPFGT',CriaVar("RA_BCDPFGT"),NIL})
		Else
			aAdd(aCampos,{'RA_BCDPFGT',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 15 CONTA DEPOSITO FGTS
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_CTDPFGT',CriaVar("RA_CTDPFGT"),NIL})
		Else
			aAdd(aCampos,{'RA_CTDPFGT',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 16 HORAS MES
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_HRSMES',CriaVar("RA_HRSMES"),NIL})
		Else
			aAdd(aCampos,{'RA_HRSMES',Val(AllTrim(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)))),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*----------------------------hora semana trab---------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 17 HORAS SEMANAS
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_HRSEMAN',CriaVar("RA_HRSEMAN"),NIL})
		Else
			aAdd(aCampos,{'RA_HRSEMAN',Val(AllTrim(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)))),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 18 TURNO DE TRABALHO
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_TNOTRAB',CriaVar("RA_TNOTRAB"),NIL})
		Else
			aAdd(aCampos,{'RA_TNOTRAB',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 19 PERCENTUAL ADIANTAMENTO
		 
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_PERCADT',CriaVar("RA_PERCADT"),NIL})
		Else
			aAdd(aCampos,{'RA_PERCADT',Val(AllTrim(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)))),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 20 CATEGORIA fUNCIONAL
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_CATFUNC',CriaVar("RA_CATFUNC"),NIL})
		Else
			aAdd(aCampos,{'RA_CATFUNC',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		
		/*-----------------------------------------------------------------------*/
		
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 21 vINCULO EMPREGATICIO RAIS
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_VIEMRAI',CriaVar("RA_VIEMRAI"),NIL})
		Else
			aAdd(aCampos,{'RA_VIEMRAI',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*--------------------qtde dependentes para irrf-------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO  22 NUMERO DEPENDENTES IR
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_DEPIR',CriaVar("RA_DEPIR"),NIL})
		Else
			aAdd(aCampos,{'RA_DEPIR',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*--------------------qtde dependentes salário familia-------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 23 NUMERO DEPENDENTES SAL FAMILIA
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_DEPSF',CriaVar("RA_DEPSF"),NIL})
		Else
			aAdd(aCampos,{'RA_DEPSF',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*--------------------nome completo--------------------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 24 NOME COMPLETO
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_NOMECMP',CriaVar("RA_NOMECMP"),NIL})
		Else
			aAdd(aCampos,{'RA_NOMECMP',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*--------------------situação--------------------------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 25 SITUAÇÃO DA FOLHA
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_SITFOLH',CriaVar("RA_SITFOLH"),NIL})
		Else
			aAdd(aCampos,{'RA_SITFOLH',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
			If Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)) == "D"
				lMsBlQl := .T.
			EndIf
		EndIf
		
		If lMsBlQl
			aAdd(aCampos,{'RA_MSBLQL',"1",NIL}) //Se funcionario esta demitido, bloqueia registro.
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*--------------------contribuição sindical------------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO  26 PAGA CONTRIBUIÇÃO SOCIAL
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_PGCTSIN',CriaVar("RA_PGCTSIN"),NIL})
		Else
			aAdd(aCampos,{'RA_PGCTSIN',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		
		/*--------------------------periculosidade-------------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 27 PERICULOSIDADE
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_PERICUL',CriaVar("RA_PERICUL"),NIL})
		Else
			aAdd(aCampos,{'RA_PERICUL',Val(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*--------------------------insalbridade min-----------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 28 INSALUBRIDADE MINIMA
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_INSMIN',CriaVar("RA_INSMIN"),NIL})
		Else
			aAdd(aCampos,{'RA_INSMIN',Val(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*-------------------------------isalubridade med------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 29 INSALUBRIDADE MEDIA
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_INSMED',CriaVar("RA_INSMED"),NIL})
		Else
			aAdd(aCampos,{'RA_INSMED',Val(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*-------------------------------insalubridade max-----------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 30 INSALUBRIDADE MAXIMA
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_INSMAX',CriaVar("RA_INSMAX"),NIL})
		Else
			aAdd(aCampos,{'RA_INSMAX',Val(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*--------------------------------Tipo de Admissão-----------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 31 TIPO DE ADMISSAO
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_TIPOADM',CriaVar("RA_TIPOADM"),NIL})
		Else
			aAdd(aCampos,{'RA_TIPOADM',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*--------------------------------Categoria SEFIP------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 32 CATEGORIA FUNCIONAL
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_CATEG',CriaVar("RA_CATEG"),NIL})
		Else
			aAdd(aCampos,{'RA_CATEG', padL(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)), 2, "0"), NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*-------------------------Contrato de Trabalho--------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 33 TIPO CONTRATO
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_TPCONTR',CriaVar("RA_TPCONTR"),NIL})
		Else
			cRAtpContr := AllTrim(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)))
			IF cRAtpContr = 'I'
				cRAtpContr := '1'
			ElseIf cRAtpContr = 'D'
				cRAtpContr:= '2'
				aAdd(aCampos,{'RA_CLAURES','2',NIL})
			ElseIf cRAtpContr = 'C'
				cRAtpContr:= '2'
				aAdd(aCampos,{'RA_CLAURES','1',NIL})
			EndIf
			
			aAdd(aCampos,{'RA_TPCONTR',cRAtpContr,NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*--------------Ocorrência SEFIP (exposição a agentes nocivos)-----------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 34 OCORRENCIA
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_OCORREN',CriaVar("RA_OCORREN"),NIL})
		Else
			IF length(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))) = 1
				aAdd(aCampos,{'RA_OCORREN','0' + Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
			Else
				aAdd(aCampos,{'RA_OCORREN',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
			EndIf
		EndIf
		//Edna OCORRÊNCIA SEFIP (EXPOSIÇÃO A AGENTES NOCIVOS): RHU_SEFIP_30_FUN.OCORREN_SEFIP (LOGIX) ?SRAXX0.RA_OCORREN (PROTHEUS) I. PARA OS REGISTROS QUE TENHAM VALORES, EXPORTAR COM UM 0 NA FRENTE. NO LOGIX COMO É UM CAMPO NUMÉRICO, NÃO ARMAZENA ESTE 0, MAS
		/*-----------------------------------------------------------------------*/
		
		/*--------------------Número do Registro---------------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 35 FICHA
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_FICHA',CriaVar("RA_FICHA"),NIL})
		Else
			aAdd(aCampos,{'RA_FICHA',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*--------------------Forma de Demissão para a RAIS--------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 36 CODIGO RESCISÃO RAIS
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_RESCRAI',CriaVar("RA_RESCRAI"),NIL})
		Else
			aAdd(aCampos,{'RA_RESCRAI',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		M_ENDE := SPACE(20)
		/*-------------------------------Endereço--------------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO  37 eNDEREÇO
		If (nPosIni + 1) == nPosFim
//			aAdd(aCampos,{'RA_ENDEREC',CriaVar("RA_ENDEREC"),NIL})
			aAdd(aCampos,{'RA_LOGRDSC',CriaVar("RA_LOGRDSC"),NIL})
		Else
			aAdd(aCampos,{'RA_LOGRDSC',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
			M_ENDE:= Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
		EndIf

		

		/*-----------------------------------------------------------------------*/
		
		/*-------------------------------Complemento do Endereço-----------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 38 COMPLEMENTO DO ENDEREÇO
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_COMPLEM',CriaVar("RA_COMPLEM"),NIL})
		Else
			aTam := TAMSX3("RA_COMPLEM")
			IF aTam[1] < length(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)))
				cDescErro := "Funcionário: "+AllTrim(cEmpresaArq)+'/'+AllTrim(cFilialArq)+'/'+alltrim(cRA_mat)+" - Campo complemento do endereço foi importado com a limitação definida no configurador. Tam. Protheus:" + ALLTRIM(AllToChar(aTam[1]))+ " Tam. Sist. Ext:"+ ALLTRIM(AllToChar(length(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))))) + "."
				//U_RIM01ERR(cDescErro)
				aAdd(aErro,cDescErro)
			EndIf
			aAdd(aCampos,{'RA_COMPLEM',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*--------------------------------CEP------------------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 39 CEP
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_CEP',CriaVar("RA_CEP"),NIL})
		Else
			aAdd(aCampos,{'RA_CEP',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*------------------------------Denominação da Cidade--------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 40 MUNICIPIO
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_MUNICIP',CriaVar("RA_MUNICIP"),NIL})
		Else
			aTam := TAMSX3("RA_MUNICIP")
			IF aTam[1] < length(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)))
				cDescErro := "Funcionário: "+AllTrim(cEmpresaArq)+'/'+AllTrim(cFilialArq)+'/'+alltrim(cRA_mat)+" - Campo descrição do município foi importado com a limitação definida no configurador. Tam. Protheus:" + ALLTRIM(AllToChar(aTam[1]))+ " Tam. Sist. Ext:"+ ALLTRIM(AllToChar(length(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))))) + "."
				//U_RIM01ERR(cDescErro)
				aAdd(aErro,cDescErro)
			EndIf
			aAdd(aCampos,{'RA_MUNICIP',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*-----------------------Código da Unidade de Federação------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO  41 ESTADO
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_ESTADO',CriaVar("RA_ESTADO"),NIL})
		Else
			aAdd(aCampos,{'RA_ESTADO',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		
		/*-----------------------------------------------------------------------*/
		
		/*-----------------------Bairro------------------------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 42 BAIRRO 
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_BAIRRO',CriaVar("RA_BAIRRO"),NIL})
		Else
			aTam := TAMSX3("RA_BAIRRO")
			IF aTam[1] < length(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)))
				cDescErro := "Funcionário: "+AllTrim(cEmpresaArq)+'/'+AllTrim(cFilialArq)+'/'+alltrim(cRA_mat)+" - Campo descrição do bairro foi importado com a limitação definida no configurador. Tam. Protheus:" + ALLTRIM(AllToChar(aTam[1]))+ " Tam. Sist. Ext:"+ ALLTRIM(AllToChar(length(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))))) + "."
				//U_RIM01ERR(cDescErro)
				aAdd(aErro,cDescErro)
			EndIf
			aAdd(aCampos,{'RA_BAIRRO',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*-----------------------Número do Telefone------------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 43 TELEFONE
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_TELEFON',CriaVar("RA_TELEFON"),NIL})
		Else
			aAdd(aCampos,{'RA_TELEFON',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*-----------------------Data de Nascimento------------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 44 DATA NASCIMENTO
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_NASC','',NIL})
		Else
			aAdd(aCampos,{'RA_NASC',CtoD(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*-----------------------Naturalidade------------------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 45 NATURALIDADE
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_NATURAL',CriaVar("RA_NATURAL"),NIL})
		Else
			aAdd(aCampos,{'RA_NATURAL',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*------------------------------Nacionalidade----------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 46 NACIONALIDADE
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_NACIONA',CriaVar("RA_NACIONA"),NIL})
		Else
			aAdd(aCampos,{'RA_NACIONA',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*-------------------------------CPF-------------------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 47 CPF
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_CIC',CriaVar("RA_CIC"),NIL})
		Else
			aAdd(aCampos,{'RA_CIC',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*-------------------------------PIS-------------------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 48 PIS
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_PIS',CriaVar("RA_PIS"),NIL})
		Else
			aAdd(aCampos,{'RA_PIS',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*------------------------------Número do título eleitoral---------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 49 TITULO ELEITOR
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_TITULOE',CriaVar("RA_TITULOE"),NIL})
		Else
			aAdd(aCampos,{'RA_TITULOE',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*----------------------Zona eleitoral / Seção--------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		m_zonasec := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
		m_zona  := "0" + substr(m_zonasec,1,3)
		m_secao := "0" + substr(m_zonasec,5,3)
		// CAMPO 50 ZONA TITULO
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_ZONASEC',CriaVar("RA_ZONASEC"),NIL})
			aAdd(aCampos,{'RA_SECAO',CriaVar("RA_SECAO"),NIL})
		Else
//			aAdd(aCampos,{'RA_ZONASEC',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
			aAdd(aCampos,{'RA_ZONASEC',m_zona,NIL})
			aAdd(aCampos,{'RA_SECAO',m_secao,NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*-----------------------------Número da Carteira de Reservista----------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 51 RESERVISTA
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_RESERVI',CriaVar("RA_RESERVI"),NIL})
		Else
			aAdd(aCampos,{'RA_RESERVI',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		
		/*---------------Número da Carteira de Identifidade----------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 52 RG
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_RG',CriaVar("RA_RG"),NIL})
		Else
			aAdd(aCampos,{'RA_RG',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*------------------Orgão emissor da Carteira de Identifidade------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 53 EMISSOR RG
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_RGORG',CriaVar("RA_RGORG"),NIL})
			aAdd(aCampos,{'RA_RGEXP',CriaVar("RA_RGEXP"),NIL})
			aAdd(aCampos,{'RA_ORGEMRG',CriaVar("RA_ORGEMRG"),NIL})
		Else
			aAdd(aCampos,{'RA_RGORG',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
			aAdd(aCampos,{'RA_RGEXP',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
			aAdd(aCampos,{'RA_ORGEMRG',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		
		
		/*-----------------------------------------------------------------------*/
		
		/*-----------Unidade da Federação da Carteira de Identifidade------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 54 ESTADO EMISSOR
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_RGUF',CriaVar("RA_RGUF"),NIL})
		Else
			aAdd(aCampos,{'RA_RGUF',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*----------------------------Sexo---------------------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 55 SEXO
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_SEXO',CriaVar("RA_SEXO"),NIL})
		Else
			aAdd(aCampos,{'RA_SEXO',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*------------------------------Grau de Instrução------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 56 GRAU INSTRUÇÃO
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_GRINRAI',CriaVar("RA_GRINRAI"),NIL})
		Else
			cGrauIns := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
			
			If cGrauIns == "1"     	//Analfabeto
				cGrauIns := "10"
			ElseIf cGrauIns == "2"	//4a serie incompleta
				cGrauIns := "20"
			ElseIf cGrauIns == "3"	//4a serie completa
				cGrauIns := "25"
			ElseIf cGrauIns == "4"	//Primeiro grau incompleto
				cGrauIns := "30"
			ElseIf cGrauIns == "5"	//Primeiro grau completo
				cGrauIns := "35"
			ElseIf cGrauIns == "6"	//Segundo grau incompleto
				cGrauIns := "40"
			ElseIf cGrauIns == "7"	//Segundo grau completo
				cGrauIns := "45"
			ElseIf cGrauIns == "8"	//Superior incompleto
				cGrauIns := "50"
			ElseIf cGrauIns == "9" //.or. (cGrauCampo == "85")	//Superior completo ou Pos-Graduacao (Especializacao)
				cGrauIns := "55"
			ElseIf cGrauIns == "10"	//Mestrado
				cGrauIns := "65"
			ElseIf cGrauIns == "11" //.or. (cGrauCampo == "95")	//Doutorado ou Pos-Doutorado
				cGrauIns := "75"
			EndIf
			
			aAdd(aCampos,{'RA_GRINRAI',cGrauIns,NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*-------------------------------Estado Civil----------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 57 ESTADO CIVIL
				
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_ESTCIVI',CriaVar("RA_ESTCIVI"),NIL})
		Else
			aAdd(aCampos,{'RA_ESTCIVI',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*--------------------------Salário--------------------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 58 SALARIO
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_SALARIO',CriaVar("RA_SALARIO"),NIL})
		Else
			aAdd(aCampos,{'RA_SALARIO',Val(AllTrim(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)))),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*-------------------------------Data de emissão do CTPS-----------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 59 DATA EXPEDIÇÃO CART. PROF.
		
		If !(Type('SRA->RA_DTCPEXP') == "U")
			If (nPosIni + 1) == nPosFim
				aAdd(aCampos,{'RA_DTCPEXP',CriaVar("RA_DTCPEXP"),NIL})
			Else
				aAdd(aCampos,{'RA_DTCPEXP',CtoD(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))),NIL})
			EndIf
		EndIf
		
		/*----------------Data de Emissão da Carteira de Identidade--------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 60 DATA EMISSÃO RG
		
		If !(Type('SRA->RA_DTRGEXP') == "U")
			If (nPosIni + 1) == nPosFim
				aAdd(aCampos,{'RA_DTRGEXP',CriaVar("RA_DTRGEXP"),NIL})
			Else
				aAdd(aCampos,{'RA_DTRGEXP',CtoD(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))),NIL})
			EndIf
		EndIf
		
		/*---------------------Número da Carteira de Habilitação-----------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 61 CARTEIRA DE HABILITAÇÃO
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_HABILIT',CriaVar("RA_HABILIT"),NIL})
		Else
			aAdd(aCampos,{'RA_HABILIT',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*-------------------------Número da Inscrição do INSS-------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 62 NUMERO DE iNSCRIÇÃO INSS
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_NUMINSC',CriaVar("RA_NUMINSC"),NIL})
		Else
			aAdd(aCampos,{'RA_NUMINSC',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*--------------------------Número da Carteira Profissional--------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 63 CARTEIRA PROFISSIONAL
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_NUMCP',CriaVar("RA_NUMCP"),NIL})
		Else
			aAdd(aCampos,{'RA_NUMCP',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*---------------------Série da Carteira Profissional--------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 64 NUMERO SERIE cp
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_SERCP',CriaVar("RA_SERCP"),NIL})
		Else
			aAdd(aCampos,{'RA_SERCP',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*-------------Unidade de Federação da Carteira Profissional-------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 65 ESTADO CP
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_UFCP',CriaVar("RA_UFCP"),NIL})
		Else
			aAdd(aCampos,{'RA_UFCP',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*---------------------------Raça/Cor------------------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 66 RAÇA COR
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_RACACOR',CriaVar("RA_RACACOR"),NIL})
		Else
			aAdd(aCampos,{'RA_RACACOR',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*-----------------------------E-mail------------------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 67 EMAIL
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_EMAIL',CriaVar("RA_EMAIL"),NIL})
		Else
			aTam := TAMSX3("RA_EMAIL")
			IF aTam[1] < length(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)))
				cDescErro := "Funcionário: "+AllTrim(cEmpresaArq)+'/'+AllTrim(cFilialArq)+'/'+alltrim(cRA_mat)+" - Não foi importado o e-mail do funcionário. Alterar o tamanho do campo no Configurador. Tam. Protheus:" + ALLTRIM(AllToChar(aTam[1]))+ " Tam. Sist. Ext:"+ ALLTRIM(AllToChar(length(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))))) + "."
				//U_RIM01ERR(cDescErro)
				aAdd(aErro,cDescErro)
				lIncluiu := .F.
			Else
				aAdd(aCampos,{'RA_EMAIL',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
			EndIf
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*--------------------------Data de chegada no Brasil--------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
   		
   		// CAMPO 68 ANO CHEGADA BRASIL
   		
   		If (nPosIni + 1) == nPosFim
				aAdd(aCampos,{'RA_ANOCHEG',CriaVar("RA_ANOCHEG"),NIL})
		Else
				aAdd(aCampos,{'RA_ANOCHEG',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
	
		/*-----------------------------------------------------------------------*/
		
		/*--------------------------Deficiência Física--------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 69  DEFICIENCIA fISICA
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_DEFIFIS',CriaVar("RA_DEFIFIS"),NIL})
		Else
			aAdd(aCampos,{'RA_DEFIFIS',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		
		/*-----------------------Tipo de deficiência física---------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 70 TIPO DEFICIENCIA
		 
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_TPDEFFI',CriaVar("RA_TPDEFFI"),NIL})
		Else
			aAdd(aCampos,{'RA_TPDEFFI',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*---------------------------Sindicato Representativo--------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 71 SINDICATO
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_SINDICA',CriaVar("RA_SINDICA"),NIL})
		Else
			aAdd(aCampos,{'RA_SINDICA',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*-----------Data de Vencimento do 1º período de experiência-------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 72 VENCIMENTO EXPERIENCIA
		If !(Type('SRA->RA_VCTOEXP') == "U")
			If (nPosIni + 1) == nPosFim
				aAdd(aCampos,{'RA_VCTOEXP',CriaVar("RA_VCTOEXP"),NIL})
			Else
				dRAvctoExp := CTOD(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)))
				aAdd(aCampos,{'RA_VCTOEXP',CTOD(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))),NIL})
			EndIf
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*-------------Data de Vencimento do 2º período de experiência-----------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 73 VENCIMENTO EXPERIENCIA 2
		
		If !(Type('SRA->RA_VCTEXP2') == "U")
			If (nPosIni + 1) == nPosFim
				aAdd(aCampos,{'RA_VCTEXP2',CriaVar("RA_VCTEXP2"),NIL})
			Else
				dRAvctoExp2 := CTOD(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)))
				aAdd(aCampos,{'RA_VCTEXP2',CTOD(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))),NIL})
			EndIf
		EndIf
		/*-----------------------------------------------------------------------*/
		If cRAtpContr == '2'
			If Empty(dRAvctoExp) .AND. Empty(dRAvctoExp2)
				cDescErro := "Funcionário: "+AllTrim(cEmpresaArq)+'/'+AllTrim(cFilialArq)+'/'+alltrim(cRA_mat)+" - É obrigatório a informação da Data de término do contrato devido o tipo de contrato ser Determinado."
				//U_RIM01ERR(cDescErro)
				aAdd(aErro,cDescErro)
				lIncluiu := .F.
			Else
				If !Empty(dRAvctoExp) .AND. dRAvctoExp > dRAvctoExp2
					aAdd(aCampos,{'RA_DTFIMCT',dRAvctoExp,NIL})
				Else
					aAdd(aCampos,{'RA_DTFIMCT',dRAvctoExp2,NIL})
				EndIf
			EndIf
		EndIf
		
		/*----------------------Nome do Pai--------------------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 74 PAI
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_PAI',CriaVar("RA_PAI"),NIL})
		Else
			aTam := TAMSX3("RA_PAI")
			IF aTam[1] < length(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)))
				cDescErro := "Funcionário: "+AllTrim(cEmpresaArq)+'/'+AllTrim(cFilialArq)+'/'+alltrim(cRA_mat)+" - Não foi importado o nome do pai. Alterar o tamanho do campo no configurador. Tam. Protheus:" + ALLTRIM(AllToChar(aTam[1]))+ " Tam. Sist. Ext:"+ ALLTRIM(AllToChar(length(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))))) + "."
				//U_RIM01ERR(cDescErro)
				aAdd(aErro,cDescErro)
				lIncluiu := .F.
			Else
				aAdd(aCampos,{'RA_PAI',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
			EndIf
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*--------------------------Nome do Mãe----------------------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 75 MAE
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_MAE',CriaVar("RA_MAE"),NIL})
		Else
			aTam := TAMSX3("RA_MAE")
			IF aTam[1] < length(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)))
				cDescErro := "Funcionário: "+AllTrim(cEmpresaArq)+'/'+AllTrim(cFilialArq)+'/'+alltrim(cRA_mat)+" - Campo Nome da Mãe foi importado com a limitação definida no Configurador. Tam. Protheus:" + ALLTRIM(AllToChar(aTam[1]))+ " Tam. Sist. Ext:"+ ALLTRIM(AllToChar(length(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))))) + "."
				//U_RIM01ERR(cDescErro)
				aAdd(aErro,cDescErro)
			EndIf
			aAdd(aCampos,{'RA_MAE',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*-----------------------------Data de Reintegração----------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 76 DATA REINTEGRAÇÃO
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_FECREI',CriaVar("RA_FECREI"),NIL})
		Else
			aAdd(aCampos,{'RA_FECREI',CTOD(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))),NIL})
		EndIf
		/*-----------------------------------------------------------------------*/
		
		/*-------------------Data de Vencimento da Estabilidade------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 77 DATA VENC ESTABILIDADE
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_DTVTEST',CriaVar("RA_DTVTEST"),NIL})
		Else
			aAdd(aCampos,{'RA_DTVTEST',CTOD(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))),NIL})
		EndIf
		/*-------------------Número do Crachá------------------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 78 CRACHA
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_CRACHA',CriaVar("RA_CRACHA"),NIL})
		Else
			aAdd(aCampos,{'RA_CRACHA',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
		
		/*--------------------Número do Endereço ----------*/
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)

		// CAMPO  79 NUMERO ENDEREÇO
		
		If (nPosIni + 1) == nPosFim 
			aAdd(aCampos,{'RA_LOGRNUM',CriaVar("RA_LOGRNUM"),NIL})
			aAdd(aCampos,{'RA_NUMENDE',CriaVar("RA_NUMENDE"),NIL})
		Else
			aAdd(aCampos,{'RA_NUMENDE',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
			aAdd(aCampos,{'RA_LOGRNUM',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		ENDIF
		

			
		/*-------------------------Tipo de Logradouro----------------------------------------------*/
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)

		// CAMPO 80 TIPO LOGRADOURO
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_LOGRTP',CriaVar("RA_LOGRTP"),NIL})
			if !empty(M_ENDE)
				aAdd(aCampos,{'RA_ENDEREC',M_ENDE,NIL})
			Endif
		Else
			aAdd(aCampos,{'RA_LOGRTP',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
			M_ENDE := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))+" "+ M_ENDE
			aAdd(aCampos,{'RA_ENDEREC',M_ENDE,NIL})
		ENDIF
		
	
			/*-------------------------Matricula Esocial ----------------------------------------------*/
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
        lExisteCpo := ( SRA->(FieldPos( "RA_MATMIG" )) # 0 )
        // CAMPO 81 MATRICULA ESOCIAL
        IF lExisteCpo
			If (nPosIni + 1) == nPosFim
				aAdd(aCampos,{'RA_MATMIG',CriaVar("RA_MATMIG"),NIL})
			Else
				aAdd(aCampos,{'RA_MATMIG',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
			ENDIF
		Endif
	/*-------------------------Nacionalidade do Trabalhador ----------------------------------------------*/
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		// CAMPO 82 nacionaidade
        If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_NACIONC',CriaVar("RA_NACIONC"),NIL})
		Else
			cnaciona := AllTrim(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)))
		   	If len(cnaciona) > 2
		   		cnaciona:= "0"+cnaciona 
		   	Else
		   		cnaciona:= "00"+cnaciona
		   	Endif
		   	IF cnaciona ==  "0001"
		   	   cnaciona:= "01058"
		    EndIF	   
		   	dbSelectArea("CCH")
		   	dbSetOrder(1)   
		   	IF 	(DbSeek(xFilial("CCH") + cnaciona))
		       	cnaciona:= CCH->CCH_CODIGO
		   	Endif  
			aAdd(aCampos,{'RA_NACIONC',cnaciona,NIL})	
		ENDIF
		
		/*-------------------------Tipo de Jornada ----------------------------------------------*/
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)

		// CAMPO 83 tipo jornada
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_TPJORNA',CriaVar("RA_TPJORNA"),NIL})
		Else
			aAdd(aCampos,{'RA_TPJORNA',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		ENDIF
	
	/*-------------------------Codigo Municipio Endereço trab. ----------------------------------------------*/
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 84  codigo municipio
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_CODMUN',CriaVar("RA_CODMUN"),NIL})
		Else
			aAdd(aCampos,{'RA_CODMUN',Substr(cBuffer, nPosIni + 3, nPosFim - (nPosIni + 3)),NIL})
		ENDIF		
		
	
	/*-------------------------Codigo Pais de nascimento do Trabalhador. ----------------------------------------------*/
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
       
       // CAMPO 85 pais origem
       
        If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_CPAISOR',CriaVar("RA_CPAISOR"),NIL})
		Else
		    cpaisor := AllTrim(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)))
		    If len(cpaisor) > 2
		   	   cpaisor:= "0"+cpaisor 
		   	Else
		   		cpaisor:= "00"+cpaisor
		   	Endif
		   	IF cpaisor ==  "0001"
		   	   cpaisor:= "01058"
		    EndIF	   
		   	dbSelectArea("CCH")
		   	dbSetOrder(1)   
		   	IF 	(DbSeek(xFilial("CCH") + cpaisor))
		       	cpaisor:= CCH->CCH_CODIGO
		   	Endif  
			aAdd(aCampos,{'RA_CPAISOR',cpaisor,NIL})
		ENDIF		
		
	/*-------------------------Codigo Municipio nascimento trab. ----------------------------------------------*/
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 86 codigo municipio nacimento
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_CODMUNN',CriaVar("RA_CODMUNN"),NIL})
		Else
			aAdd(aCampos,{'RA_CODMUNN',Substr(cBuffer, nPosIni + 3, nPosFim - (nPosIni + 3)),NIL})
		ENDIF		

	/*-------------------------Data de Chegada do Traba. Estrangeiro. ----------------------------------------------*/
	
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)		
		
		// CAMPO 87 data de chegada
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_DATCHEG',CriaVar("RA_DATCHEG"),NIL})
		Else
			aAdd(aCampos,{'RA_DATCHEG',CtoD(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))),NIL})
		EndIf
		

/*-------------------------Data de Naturalização do Traba. Estrangeiro. ----------------------------------------------*/
	
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)		
		
		// CAMPO 88 data de naturalização
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_DATNATU',CriaVar("RA_DATNATU"),NIL})
		Else
			aAdd(aCampos,{'RA_DATNATU',CtoD(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))),NIL})
		EndIf
			
	/*---------------------Trab. Estrangeiro Casado com Brasileiro ----------------------------------------------*/
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)

		// CAMPO 89 casado com brasileiro
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_CASADBR',CriaVar("RA_CASADBR"),NIL})
		Else
			cCasad := AllTrim(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)))
	        If cCasad == "S"
	           cCasad :="1"
	        	aAdd(aCampos,{'RA_CASADBR',cCasad,NIL})  	 
			Else
				cCasad :="2"
				aAdd(aCampos,{'RA_CASADBR',cCasad,NIL})
			EndIf  	 
		ENDIF		
		
	/*---------------------Trab. Estrangeiro com filho Brasileiro ----------------------------------------------*/
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)

		// CAMPO 90 filho com brasileiros
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_FILHOBR',CriaVar("RA_FILHOBR"),NIL})
		Else
			cFilho := AllTrim(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)))
	        If cFilho == "S"
	        	cFilho :="1"
	        	aAdd(aCampos,{'RA_FILHOBR',cFilho,NIL})  	 
			Else
				cFilho :="2"
				aAdd(aCampos,{'RA_FILHOBR',cFilho,NIL})
			EndIf
		ENDIF		
		
		
			
		/*---------------------PORTADOR DE DEFICIENCIA FISICA ----------------------------------------------*/
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)

		// CAMPO 91 Portador deficiencia
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_PORTDEF',CriaVar("RA_PORTDEF"),NIL})
		Else
			aAdd(aCampos,{'RA_PORTDEF',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		ENDIF		
		
		/*---------------------Numero Celular dar tratamento RA_DDDCELu----------------------------------------------*/
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)

		// CAMPO 92  numero celular
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_NUMCELU',CriaVar("RA_NUMCELU"),NIL})
		Else
			aAdd(aCampos,{'RA_NUMCELU',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		ENDIF		
		
		/*---------------------Email Alternativo----------------------------------------------*/
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 93 email
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_EMAIL2',CriaVar("RA_EMAIL2"),NIL})
		Else
			aAdd(aCampos,{'RA_EMAIL2',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		ENDIF		
		
		
	/*---------------------Categoria  ESOCIAL----------------------------------------------*/
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO  94 categoria esocial
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_CATEFD',CriaVar("RA_CATEFD"),NIL})
		Else
			aAdd(aCampos,{'RA_CATEFD',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		ENDIF		
		
	
	/*---------------------Tipo Reintegração ESocial----------------------------------------------*/
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 95 tipo de reintegração
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_TPREINT',CriaVar("RA_TPREINT"),NIL})
		Else
			aAdd(aCampos,{'RA_TPREINT',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		ENDIF		
	
	/*---------------------Nr. Processo Reintegração----------------------------------------------*/
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
	
		// CAMPO 97 nr processo reintegração
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_NRPROC',CriaVar("RA_NRPROC"),NIL})
		Else
			aAdd(aCampos,{'RA_NRPROC',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		ENDIF		
	
	
	/*---------------------Nr. Legislação Reintegração----------------------------------------------*/
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		// CAMPO 98 legislação reintegração
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_NRLEIAN',CriaVar("RA_NRLEIAN"),NIL})
		Else
			aAdd(aCampos,{'RA_NRLEIAN',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		ENDIF		
	
	/*-------------------------Data de reintegração do Trabalhador ----------------------------------------------*/
	
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)		
		
		// CAMPO 99 data reintegração
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_DTEFRET',CriaVar("RA_DTEFRET"),NIL})
		Else
			aAdd(aCampos,{'RA_DTEFRET',CtoD(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))),NIL})
		EndIf
		
	/*-------------------------Data de efetivo retorno do Trabalhador ----------------------------------------------*/
	
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)		
		
		// CAMPO 100 data do retorno efetivo
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_DTEFRTN',CriaVar("RA_DTEFRTN"),NIL})
		Else
			aAdd(aCampos,{'RA_DTEFRTN',CtoD(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))),NIL})
		EndIf
		
	/*---------------------Trabalhador aposentado----------------------------------------------*/
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)

		// CAMPO 101 trabalhador aposentado
		
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_EAPOSEN',CriaVar("RA_EAPOSEN"),NIL})
		Else
			cAposen := AllTrim(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)))
	        If cAposen == "S"
	        	cAposen :="1"
	        	aAdd(aCampos,{'RA_EAPOSEN',cAposen,NIL})  	 
			Else
				cAposen :="2"
				aAdd(aCampos,{'RA_EAPOSEN',cAposen,NIL})
			EndIf
		ENDIF		
	
	/*-------------------------Data de vencimento CNH ----------------------------------------------*/
	
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)		
		
		// Campo 102 data vencimento CNH
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_DTVCCNH',CriaVar("RA_DTVCCNH"),NIL})
		Else
			aAdd(aCampos,{'RA_DTVCCNH',CtoD(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))),NIL})
		EndIf

	/*-------------------------Data de expedição CNH ----------------------------------------------*/
	
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)		
		
		// Campo 103 data expedição CNH
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_DTEMCNH',CriaVar("RA_DTEMCNH"),NIL})
		Else
			aAdd(aCampos,{'RA_DTEMCNH',CtoD(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))),NIL})
		EndIf

	/*-------------------------Data da primeira habilitação CNH ----------------------------------------------*/
	
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)		
		
		// Campo 104 data 1a habilitação -  CNH
		// Não temos esse campo no Protheus
		
		
	/*-------------------------UF CNH ----------------------------------------------*/
	
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)		
		
		// Campo 105 UF CNH
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_UFCNH',CriaVar("RA_UFCNH"),NIL})
		Else
			aAdd(aCampos,{'RA_UFCNH',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
				

	/*-------------------------Categoria CNH ----------------------------------------------*/
	
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)		
		
		// Campo 106 categoria CNH
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_CATCNH',CriaVar("RA_CATCNH"),NIL})
		Else
			aAdd(aCampos,{'RA_CATCNH',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
				

	/*-------------------------------------RNE ----------------------------------------------*/
	
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)		
		
		// Campo 107 RNE
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_RNE',CriaVar("RA_RNE"),NIL})
		Else
			aAdd(aCampos,{'RA_RNE',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf					
				

	/*-------------------------------Classificação do Estrangeiro----------------------------*/
	
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)		
		
		// Campo 108 Classificação Estrangeiro
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_CLASEST',CriaVar("RA_CLASEST"),NIL})
		Else
			aAdd(aCampos,{'RA_CLASEST',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf
				

	/*-------------------------------RNE - ÓRGÃO EMISSOR ------------------------------------*/
	
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)		
		
		// Campo 109 Orgão Emissor RNE
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_RNEORG',CriaVar("RA_RNEORG"),NIL})
		Else
			aAdd(aCampos,{'RA_RNEORG',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf		


	/*-------------------------Data de expedição RNE ----------------------------------------------*/
	
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)		
		
		// Campo 110 data expedição RNE
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_RNEDEXP',CriaVar("RA_RNEDEXP"),NIL})
		Else
			aAdd(aCampos,{'RA_RNEDEXP',CtoD(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))),NIL})
		EndIf
		

	/*------------------------------Remunerações pagas em juízo --------------------------------------*/
	
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)		
		
		// Campo 111 Remunerações pagas em juízo
		// Não temos esse campo no Protheus
		
	/*-------------------------------RIC - NUMERO -------------------------------------------*/
	
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)		
		
		// Campo 112 Orgão Emissor RNE
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_NUMRIC',CriaVar("RA_NUMRIC"),NIL})
		Else
			aAdd(aCampos,{'RA_NUMRIC',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf		


	/*-------------------------------RIC - ÓRGÃO EMISSOR ------------------------------------*/
	
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)		
		
		// Campo 113 Orgão Emissor RIC
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_EMISRIC',CriaVar("RA_EMISRIC"),NIL})
		Else
			aAdd(aCampos,{'RA_EMISRIC',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf		


	/*-------------------------Data de expedição RIC ---------------------------------------------*/
	
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)		
		
		// Campo 114 data expedição RIC
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_DEXPRIC',CriaVar("RA_DEXPRIC"),NIL})
		Else
			aAdd(aCampos,{'RA_DEXPRIC',CtoD(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))),NIL})
		EndIf

		
	/*-------------------------------OC - NUMERO -------------------------------------------*/
	
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)		
		
		// Campo 115 Orgão Emissor RNE
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_CODIGO',CriaVar("RA_CODIGO"),NIL})
		Else
			aAdd(aCampos,{'RA_CODIGO',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf		


	/*-------------------------------OC - ÓRGÃO EMISSOR ------------------------------------*/
	
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)		
		
		// Campo 116 Orgão Emissor RIC
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_OCEMIS',CriaVar("RA_OCEMIS"),NIL})
		Else
			aAdd(aCampos,{'RA_OCEMIS',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
		EndIf		


	/*-------------------------Data de expedição OC ---------------------------------------------*/
	
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)		
		
		// Campo 117 data expedição RIC
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_OCDTEXP',CriaVar("RA_OCDTEXP"),NIL})
		Else
			aAdd(aCampos,{'RA_OCDTEXP',CtoD(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))),NIL})
		EndIf


	/*-------------------------Data de validade  OC ---------------------------------------------*/
	
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)		
		
		// Campo 118 data expedição RIC
		If (nPosIni + 1) == nPosFim
			aAdd(aCampos,{'RA_OCDTVAL',CriaVar("RA_OCDTVAL"),NIL})
		Else
			aAdd(aCampos,{'RA_OCDTVAL',CtoD(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))),NIL})
		EndIf		
		
	/*-------------------------------------------------------------------------------------------*/
		
		DbSelectArea("SPA")
		DbSetOrder(1)
		
		IF 	(DbSeek(xFilial("SPA") + '01'))
			aAdd(aCampos,{'RA_REGRA','01',Nil})
			aAdd(aCampos,{'RA_SEQTURN','01',Nil})
		EndIf
		
		/*Campos fixos devido a estrutura do LOGIX*/
		
		/*-------------------Tipo Pagamento---------------------*/
		aAdd(aCampos,{'RA_TIPOPGT','M',NIL})
		/*------------------------------------------------------*/
		
		/*-------------------Contrato parcial-------------------*/
		aAdd(aCampos,{'RA_HOPARC','2',NIL})
		/*------------------------------------------------------*/
		
		/*-------------------Sabado Compensado------------------*/
		aAdd(aCampos,{'RA_COMPSAB','2',NIL})
		/*------------------------------------------------------*/
		
		aAdd(aCampos,{'RA_ADTPOSE','***N**',Nil})
		aAdd(aCampos,{'RA_ASSIST',CriaVar("RA_ASSIST"),Nil})
		aAdd(aCampos,{'RA_CONFED',CriaVar("RA_CONFED"),Nil})
		aAdd(aCampos,{'RA_MENSIND',CriaVar("RA_MENSIND"),Nil})
		aAdd(aCampos,{'RA_RESEXT',CriaVar("RA_RESEXT"),Nil})
		aAdd(aCampos,{'RA_TPMAIL',CriaVar("RA_TPMAIL"),Nil})
		
		MSUnLock()
		IncProc()
	EndIf
	
	IF  lIncluiu == .T.
		Begin Transaction
		
		lMsErroAuto := .F.
		DBSelectArea("SRA")
		DBSetOrder(1)
		If !DbSeek(xFilial('SRA') + aCampos[2,2])
			MSExecAuto({|x,y,w,z| GPEA010(x,y,w,z)},Nil,aRotina,aCampos,3)
		Else
			MSExecAuto({|x,y,w,z| GPEA010(x,y,w,z)},Nil,aRotina,aCampos,4)
		EndIf
		
		If lMsErroAuto
			DisarmTransaction()
			aLog := GetAutoGrLog()
			Aeval(aLog, { |x| aAdd(aErro, x)  } )
		Else
			If lMsBlQl
				If DbSeek(xFilial("SRA") + aCampos[2,2])
					RecLock("SRA",.F.)
					SRA->RA_MSBLQL := "1" //Deixa registro bloqueado (apenas quando situacao do func é deletado)
					SRA->(MsUnLock())
				EndIf
			EndIf
		EndIf
		End Transaction
	Endif
	
	FT_FUSE(fName)
	FT_FGoto(nPosArq)
	
	cEmpOrigem 		:= cEmpresaArq
	cFilialOrigem 	:= cFilialArq
	
	FT_FSKIP()
	  
EndDo

U_RIM01ERA(aErro)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Libera o arquivo                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FT_FUSE()

Return

Static Function AjusSX3SRA()

Local aSaveArea   := GetArea()

dbSelectArea("SX3")
dbSetOrder(2)

If cPaisLoc =="BRA"
	If SX3->(dbSeek("RA_DTCPEXP"))
		If Alltrim(SX3->X3_VALID) == 'Ctod("//")'                                                                                                            
			RecLock("SX3",.F.)
			SX3->X3_Valid := space(20)
			MsUnlock()
		EndIf
	Endif 

	If SX3->(dbSeek("RA_DTEFRET"))
		If Alltrim(SX3->X3_VALID) == 'Ctod("//")'
			RecLock("SX3",.F.)
			SX3->X3_Valid := space(20)
			MsUnlock()
		EndIf
	Endif 

	If SX3->(dbSeek("RA_DTEFRTN"))
		If Alltrim(SX3->X3_VALID) == 'Ctod("//")'
			RecLock("SX3",.F.)
			SX3->X3_Valid := space(20)
			MsUnlock()
		EndIf
	Endif 

	If SX3->(dbSeek("RA_DTEMCNH"))
		If Alltrim(SX3->X3_VALID) == 'Ctod("//")'
			RecLock("SX3",.F.)
			SX3->X3_Valid := space(20)
			MsUnlock()
		EndIf
	Endif 

	If SX3->(dbSeek("RA_DTEGEXP"))
		If Alltrim(SX3->X3_VALID) == 'Ctod("//")'
			RecLock("SX3",.F.)
			SX3->X3_Valid := space(20)
			MsUnlock()
		EndIf
	Endif 

	If SX3->(dbSeek("RA_DTVCCNH"))
		If Alltrim(SX3->X3_VALID) == 'Ctod("//")'
			RecLock("SX3",.F.)
			SX3->X3_Valid := space(20)
			MsUnlock()
		EndIf
	Endif 

EndIf
	
RestArea(aSaveArea)

Return Nil


Static Function AjusSX7()

Local aSaveArea   := GetArea()

dbSelectArea("SX7")
dbSetOrder(1)

dbSelectArea("SX7")
SX7->( DbSetorder(1) )
SX7->( dbSeek( "RA_LOGRTP" ) )
While SX7->(!EOF()) .And. AllTrim(SX7->X7_CAMPO) == "RA_LOGRTP"
	// Deleta as demais, deixando apenas a primeira ocorrencia
	SX7->( recLock("SX7",.F.,.T.) )
	SX7->( dbDelete() )
	SX7->( msUnlock() )
	SX7->( dbSkip() )
EndDo
SX7->( dbSeek( "RA_LOGRDSC" ) )
While SX7->(!EOF()) .And. AllTrim(SX7->X7_CAMPO) == "RA_LOGRDSC"
	// Deleta as demais, deixando apenas a primeira ocorrencia
	SX7->( recLock("SX7",.F.,.T.) )
	SX7->( dbDelete() )
	SX7->( msUnlock() )
	SX7->( dbSkip() )
EndDo		
RestArea(aSaveArea)

Return Nil

Static Function AjusSX7SRA()

dbSelectArea("SX7")
dbSetOrder(1)
SET DELE OFF
dbSelectArea("SX7")
SX7->( dbSeek( "RA_LOGRTP" ) )

While SX7->(!EOF()) .And. AllTrim(SX7->X7_CAMPO) == "RA_LOGRTP"
	// Deleta as demais, deixando apenas a primeira ocorrencia
	SX7->( recLock("SX7",.F.,.T.) )
	SX7->( dbRECALL() )
	SX7->( msUnlock() )
	SX7->( dbSkip() )
EndDo
SX7->( dbSeek( "RA_LOGRDSC" ) )
While SX7->(!EOF()) .And. AllTrim(SX7->X7_CAMPO) == "RA_LOGRDSC"
	// Deleta as demais, deixando apenas a primeira ocorrencia
	SX7->( recLock("SX7",.F.,.T.) )
	SX7->( dbRECALL() )
	SX7->( msUnlock() )
	SX7->( dbSkip() )
EndDo	

Return Nil
