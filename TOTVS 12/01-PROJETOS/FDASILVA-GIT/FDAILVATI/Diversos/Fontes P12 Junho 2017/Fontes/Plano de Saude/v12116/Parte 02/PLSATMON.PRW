#Include 'Protheus.ch' 
#include "Fileio.ch"
#INCLUDE "RPTDEF.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TCBROWSE.CH"
#Include "RwMake.ch"
#Include "PLSATMON.ch"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica Versao TISS       												 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE TISVERS PGETTISVER()
#DEFINE F_BLOCK 1024
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define de pastas	  													 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static cDirRaiz	  := PLSMUDSIS( GetNewPar("MV_TISSDIR","\TISS\") )
Static cDirSchema := PLSMUDSIS( cDirRaiz+"schemas\" ) 
Static cDirMon	  := PLSMUDSIS( cDirRaiz+"Monitoramento\" )
Static cDirEnv	  := PLSMUDSIS( cDirMon+"Envio\")
Static cDirErr    := PLSMUDSIS( cDirMon+"Erro\" )
Static cTISSMoni  := "tissMonitoramentoV"+StrTran(TISVERS,".","_")+".XSD" 
Static cNmHash    := "hashMonitoramento.tmp"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSATMON  ºAutor  ³Totvs			     º Data ³  01/09/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera XML TISS Monitoramento Envio.      					  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSATMON()
Local cQuery 	 	:= ""
Local nOpca
Local cPerg 	 	:= "PLSAMON"
Local _cHashCab     := ""
Private _cCodInt 	:= ""
Private _cAnoComp 	:= ""
Private _cMesComp 	:= ""
Private _cRdaDe 	:= ""
Private _cRdaAte 	:= ""
Private _cProtocDe 	:= ""
Private _cProtocAte := ""  
Private _nSelTel	:= 1 
Private _nUsInter   := 1
Private _nInfANS    := 1
Private _nExclusao  := 1
Private _cHashCtd	:= ""

If AllTrim(TISVERS) < "3.02.00"
	MSgAlert(STR0001)//"A versão da TISS deve ser igual ou maior que 3.02.00!" 
	Return
Endif

If !File(cDirSchema+cTISSMoni) 
	MSgAlert(STR0002) //"Não existe o schema do Monitoramento para versão da TISS utilizada"
Else
	
	DEFINE MSDIALOG oDlg FROM 102,98  TO 300,680 TITLE STR0003 /*"Geração de Arquivo TISS - XML"*/ PIXEL  
	
	CriaSX1(cPerg)
	Pergunte(cPerg,.F.)
	
	@ 18, 6 TO 66, 287 LABEL "" OF oDlg  PIXEL
	@ 29, 15 SAY OemToAnsi(STR0004 /*"Está rotina irá gerar as informações necessárias para geração dos "*/) SIZE 270, 8 OF oDlg PIXEL
	@ 38, 15 SAY OemToAnsi(STR0005 /*"dados do XML de Monitoramento para envio à ANS."*/) SIZE 270, 8 OF oDlg PIXEL
	
	DEFINE SBUTTON oBtnParam FROM 80, 183 TYPE 5 ACTION Pergunte(cPerg,.T.) ENABLE OF oDlg
	oBtnParam:nWidth := 80
	DEFINE SBUTTON FROM 80, 223 TYPE 1 ACTION (oDlg:End(),nOpca:=1) ENABLE OF oDlg
	DEFINE SBUTTON FROM 80, 253 TYPE 2 ACTION oDlg:End() ENABLE OF oDlg
	
	ACTIVATE MSDIALOG oDlg CENTERED
	
	If nOpca == 1		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz Processamento.                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ         
		Processa({|lEnd| PLExpTMo(@lEnd)},STR0006 /*"Exportação Monitoramento"*/, STR0007 /*"Aguarde,Processando..."*/,.F.)
	EndIf
EndIf

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLExpTMo	  ºAutor  ³Totvs			 º Data ³  01/09/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processa Gera XML Monitoramento.        					  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLExpTMo()
Local lRet := .T.
// Validação dos parametros informados 
_cCodInt   := mv_par01  // Operadora
_cAnoComp  := mv_par02  //Ano Competência
_cMesComp  := mv_par03	//Mês Competência
_cRdaDe    := mv_par04  //RDA de
_cRdaAte   := mv_par05  //RDA Ate
_cProtocDe := mv_par06  //Protocolo de
_cProtocAte:= mv_par07  //Protocolo até
_nSelTel   := mv_par08  //Mostra Tela de Seleção de Guias
_nUsInter  := mv_par09 //Somente Usuário Intercambio?
_nInfANS   := mv_par10 // Verifica campo Informação ANS
_nExclusao := mv_par11 // Enviar como Tipo Exclusão

If Empty(_cCodInt) 
	MsgStop(STR0008)//"Operadora não pode ficar em Branco!!!"
	lRet:= .F.
Endif
If Empty(_cAnoComp) .Or. Empty(_cMesComp) 
	MsgStop(STR0009)//"Ano e Mês de Competência não podem ficar em Brancos!!!"
	lRet:= .F.
Endif
If lRet .And. len(_cAnoComp) < 4
	MsgStop(STR0010) //"Ano de Competência Inválido. Digite 4 caracteres!!!"
	lRet:= .F.
Endif
If lRet .And. (len(_cMesComp) < 2 .Or. (Val(_cMesComp) > 12 .Or. Val(_cMesComp) < 1))  
	MsgStop(STR0011) //"Mes de Competência Inválido. Digite 2 caracteres validos de 01 a 12!!!"
	lRet:= .F.
Endif

If lRet
	TISSMnInc()
Endif
	
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TISSMnInc	  ºAutor  ³Totvs			 º Data ³  01/09/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Processa Geração XML Monitoramento.        				  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TISSMnInc()
Local nOpca		:= 0 
Local lRet      := .F. 
Local lDados    := .F. 

//Cria Arquivo temporário com os dados 
lDados := PLTISSTMP()

If lDados
	// Exibe Janela com os Dados 
	If _nSelTel == 2
		nOpca := CriaBrowse()
		lRet:= nOpca == 1
	Else
		lRet:= .T.
	EndIf
Else

	If _nExclusao == 1 .And. MsgYesNo(STR0012) //"Deseja gerar XML SEM Movimentação para ANS conforme Schema do TISS ?"
	     lRet := .T.
	Endif
Endif

If lRet
	
	// Exibe Janela com os Dados 
	If _nSelTel == 2
		 If MsgYesNo(STR0013) //"Confirma a geração do XML de Monitoramento?"
			// Monta XMl de Monitoramento
			PLTXMLMO(lDados)
		Endif
	Else 
		// Monta XMl de Monitoramento
		PLTXMLMO(lDados)
	Endif	
Else
	MSGALERT( STR0014 ) //"Nenhum arquivo foi exportado!" 
EndIf

If Select("TRB") > 0
	TRB->(DbCloseArea())
Endif
	
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLTISSTMP ³ Autor ³ Totvs			     ³ Data ³ 04.09.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Cria Nova tabela Temporária                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function PLTISSTMP()
Local cQuery     := ""
Local cArq       := ""
Local cAlias	 := "TRB"
Local cIndice 	 := "TRB_FILIAL+TRB_ANO+TRB_MES+TRB_TIPGUI+TRB_CODPEG+TRB_NUMERO"
Local cAliasPri  := ""
Local lRet       := .T.
Local lReembolso := .F.  
Local _aAlias 	 := {"BD5","BE4"}
Local nI         := 0
Local aEstrutura := {	{"TRB_FILIAL"  		, "C", 4					  , 0},;  
						{"TRB_TIPGUI"		, "C",TAMSX3('BCL_TIPGUI')[1], 0},;
						{"TRB_DESGUI"		, "C",TAMSX3('BCL_DESCRI')[1], 0},;
						{"TRB_ANO"			, "C",TAMSX3('BCI_ANO')[1]   , 0},;
						{"TRB_MES"			, "C",TAMSX3('BCI_MES')[1]   , 0},;
						{"TRB_FASE"			, "C",TAMSX3('BCI_FASE')[1]  , 0},; 
						{"TRB_CODPEG"		, "C",TAMSX3('BCI_CODPEG')[1], 0},;
						{"TRB_NUMERO"		, "C",TAMSX3('BD5_NUMERO')[1], 0},;
					 	{"TRB_OPERDA"		, "C",TAMSX3('BD5_OPERDA')[1], 0},; 
						{"TRB_CODRDA"		, "C",TAMSX3('BCI_CODRDA')[1], 0},;
						{"TRB_NOMRDA"		, "C",TAMSX3('BD5_NOMRDA')[1], 0},;
						{"TRB_TIPPRE"		, "C",TAMSX3('BD5_TIPPRE')[1], 0},;
						{"TRB_CODLOC"		, "C",TAMSX3('BD5_CODLOC')[1], 0},; 
						{"TRB_LOCAL"		, "C",TAMSX3('BD5_LOCAL')[1],  0},; 
						{"TRB_CNES"		    , "C",TAMSX3('BB8_CNES')[1],   0},; 
						{"TRB_TISVER"	    , "C",TAMSX3('BAU_TISVER')[1],   0},; 
						{"TRB_REGEXE"		, "C",TAMSX3('BD5_REGEXE')[1], 0},; 
						{"TRB_IDEEXE"		, "C",1						  , 0},; 
						{"TRB_CGCEXE"		, "C",TAMSX3('BB0_CGC')[1]   , 0},; 
						{"TRB_MUNEXE"		, "C",TAMSX3('BB0_CODMUN')[1], 0},; 
						{"TRB_ENVPAP"		, "C",1						  , 0},; 
						{"TRB_CODOPE"		, "C",TAMSX3('BD5_CODOPE')[1], 0},; 
						{"TRB_CODEMP"		, "C",TAMSX3('BD5_CODEMP')[1], 0},; 
						{"TRB_MATRIC"		, "C",TAMSX3('BD5_MATRIC')[1], 0},; 
						{"TRB_TIPREG"		, "C",TAMSX3('BD5_TIPREG')[1], 0},; 
						{"TRB_DIGITO"		, "C",TAMSX3('BD5_DIGITO')[1], 0},;
						{"TRB_NOMUSR"		, "C",TAMSX3('BD5_NOMUSR')[1], 0},; 
					    {"TRB_NRCRNA"		, "C",TAMSX3('BTS_NRCRNA')[1], 0},; 
					    {"TRB_SEXO"	     	, "C",TAMSX3('BTS_SEXO')[1]  , 0},; 
					    {"TRB_DATNAS"	    , "D",TAMSX3('BTS_DATNAS')[1], 0},; 
					    {"TRB_CODMUN"	    , "C",TAMSX3('BTS_CODMUN')[1], 0},; 
						{"TRB_PLANO"	    , "C",TAMSX3('BA3_CODPLA')[1] , 0},; 
					    {"TRB_VERSAO"	    , "C",TAMSX3('BA3_VERSAO')[1], 0},;
					    {"TRB_SUSEP"	    , "C",TAMSX3('BI3_SCPA  ')[1] , 0},;
					    {"TRB_TPGRV"	    , "C",TAMSX3('BD5_TPGRV')[1] , 0},;
					    {"TRB_TIPOEV"		, "C",1						  , 0},; 
					    {"TRB_ORIGEV"		, "C",1						  , 0},; 
					    {"TRB_INDACI"	    , "C",TAMSX3('BE4_INDACI')[1], 0},;
					    {"TRB_TIPADM"       , "C",TAMSX3('BD5_TIPADM')[1], 0},;				    
						{"TRB_TIPINT"	    , "C",TAMSX3('BE4_GRPINT')[1], 0},;
						{"TRB_REGINT"	    , "C",TAMSX3('BE4_REGINT')[1], 0},;
						{"TRB_TIPATE"	    , "C",TAMSX3('BD5_TIPATE')[1], 0},;
						{"TRB_TIPFAT"	    , "C",TAMSX3('BE4_TIPFAT')[1], 0},;
					    {"TRB_GUIOPE"	    , "C",TAMSX3('BD5_NRAOPE')[1], 0},; 
					    {"TRB_GUIREE"	    , "C",20					  , 0},;
					    {"TRB_DENAVI" 		, "C",11					  , 0},; 
					    {"TRB_OBITO" 		, "C",11					  , 0},; 
					    {"TRB_GUIINT"	    , "C",TAMSX3('BE4_GUIINT')[1], 0},; 
					    {"TRB_GUIPRE"	    , "C",TAMSX3('BD5_NUMIMP')[1], 0},;
					    {"TRB_NRLBOR "	    , "C",TAMSX3('BD5_NRLBOR ')[1], 0},;
					    {"TRB_CODLDP"	    , "C",TAMSX3('BD5_CODLDP')[1], 0},;   
					    {"TRB_ORIMOV"	    , "C",TAMSX3('BD5_ORIMOV')[1], 0},; 
					    {"TRB_DATREA"	    , "D",TAMSX3('BD5_DATPRO')[1], 0},;
					    {"TRB_DATSOL"	    , "D",TAMSX3('BD5_DATPRO')[1], 0},;  
					    {"TRB_DATPRO"	    , "D",TAMSX3('BD5_DATPRO')[1], 0},; 
					    {"TRB_DATPAG"	    , "D",TAMSX3('BD5_DATPRO')[1], 0},;   
					    {"TRB_DATFIM"	    , "D",TAMSX3('BE4_DTALTA')[1], 0},;   
					    {"TRB_ARQIMP"	    , "C",TAMSX3('BE4_ARQIMP')[1], 0},;   
					    {"TRB_DATGUI"	    , "D",TAMSX3('BD5_DTDIG1')[1], 0},; 
					    {"TRB_INIFAT"	    , "D",TAMSX3('BE4_DATPRO')[1], 0},; 
					    {"TRB_TIPSAI"	    , "C",TAMSX3('BD5_TIPADM')[1], 0},; 
					    {"TRB_NUMLOT"	    , "C",TAMSX3('BD5_NUMLOT')[1], 0},; 
					   	{"TRB_TIPCON"	    , "C",TAMSX3('BD5_TIPCON')[1], 0},; 
					   	{"TRB_NASVIV"	    , "N",TAMSX3('BE4_NASVIV')[1], 0},;  
					   	{"TRB_NRDCOB"	    , "C",TAMSX3('BE4_NRDCOB')[1], 0},; 
					   	{"TRB_CBOS"	    	, "C",TAMSX3('BAQ_CBOS')[1], 0},; 
					   	{"TRB_CODESP"	    , "C",TAMSX3('BD5_CODESP')[1], 0},; 
					    {"TRB_RECNAS"		, "C",1						  , 0},;
						{"TRB_LOTMOP"		, "C",TAMSX3('BD5_LOTMOP')[1], 0},;
						{"TRB_LOTMOF"		, "C",TAMSX3('BD5_LOTMOP')[1], 0},;
						{"TRB_LOTMOE"		, "C",TAMSX3('BD5_LOTMOP')[1], 0},;
						{"TRB_ALIAS"		, "C",3						  , 0},; 
						{"TRB_RECNO"		, "N",10					  , 0},; 
					    {"TRB_MARCA"		, "C",2						  , 0},;
					    {"TRB_LEGEND"       , "C",10				      ,0},; 
					    {"TRB_TIPXML"		, "C",1						  , 0},;
					    {"TRB_DESTIP"		, "C",25					  , 0},;
					  	{"TRB_REG"			, "N",20					  ,0}}	
						
// Cria Alias Temporario
cArq:= CriaTrab(aEstrutura, .T.)
DBUseArea(.T.,, cArq, cAlias, .T., .F.)

If _nExclusao == 2
	IncProc("Verificando os dados para geração do Arquivo com Tipo EXCLUSÃO.")
Else
	IncProc(STR0015)
Endif

For nI:= 1 To Len(_aAlias)
	cAliasPri := _aAlias[nI]

	cQuery := "SELECT "+RetSqlName(cAliasPri)+".R_E_C_N_O_ AS REG "+CRLF 
	cQuery += " FROM "+RetSqlName(cAliasPri)+ ", " + RetSqlName("BA1") + " WHERE "+CRLF
	cQuery += cAliasPri+"_FILIAL = '"+xFilial(cAliasPri)+"' AND "+CRLF
	cQuery += cAliasPri+"_CODOPE = '"+_cCodInt+"' AND "+CRLF  
	If (!Empty(_cProtocDe).And.!Empty(_cProtocAte)).Or. (Empty(_cProtocDe).And.!Empty(_cProtocAte)) 
		cQuery += cAliasPri+"_CODPEG >= '"+_cProtocDe+"' AND "+CRLF
		cQuery += cAliasPri+"_CODPEG <= '"+_cProtocAte+"' AND "+CRLF
	Endif
	cQuery += cAliasPri+"_SITUAC = '1' AND " +CRLF// Pronto  
	cQuery += cAliasPri+"_FASE IN ('3','4') AND " +CRLF  // Pronto e Faturada
	If (!Empty(_cRdaDe).And.!Empty(_cRdaAte)).Or. (Empty(_cRdaDe).And.!Empty(_cRdaAte))
		cQuery += cAliasPri+"_CODRDA >= '"+_cRdaDe+"' AND "+CRLF 
		cQuery += cAliasPri+"_CODRDA <= '"+_cRdaAte+"' AND "+CRLF 
	Endif
	cQuery += cAliasPri+"_TIPGUI IN ('01','02','03','04','05','06') "+CRLF  //1 para Consulta ou 	2 - SP/SADT ou 	3 - Internação ou 	4 - Tratamento Odontológico ou 	5 - Honorarios 
	cQuery +=" AND ("+CRLF
	If _nExclusao == 2
    	cQuery += "("+cAliasPri+"_LOTMOP <> ' ' OR "+CRLF
		cQuery += cAliasPri+"_LOTMOF <> ' ' ) AND " +CRLF  
		cQuery += cAliasPri+"_LOTMOE = ' ' " +CRLF    
	Else	
	If AllTrim(TcGetDb()) = 'ORACLE'
			cQuery += "( SUBSTR("+cAliasPri+"_DTDIGI,1,6) = '"+Alltrim(_cAnoComp+_cMesComp)+"' AND "+CRLF   
	Else
			cQuery += "( SUBSTRING("+cAliasPri+"_DTDIGI,1,6) = '"+Alltrim(_cAnoComp+_cMesComp)+"' AND "+CRLF   
	Endif	
	cQuery += cAliasPri+"_LOTMOP = ' ' AND "+CRLF
		cQuery += cAliasPri+"_LOTMOF = ' ' ) AND (" +CRLF  
	If AllTrim(TcGetDb()) = 'ORACLE'
			cQuery += "SUBSTR("+cAliasPri+"_DTPAGT,1,6) <= '"+Alltrim(_cAnoComp+_cMesComp)+"' AND "+CRLF   
	Else
			cQuery += "SUBSTRING("+cAliasPri+"_DTPAGT,1,6) <= '"+Alltrim(_cAnoComp+_cMesComp)+"' AND "+CRLF   
	Endif	
		cQuery += cAliasPri+"_LOTMOF = ' ' )" +CRLF  
	Endif
	cQuery += ") AND " +CRLF    
	cQuery += RetSqlName(cAliasPri)+".D_E_L_E_T_ = ' ' "+CRLF
	cQuery += " AND "+cAliasPri+"_FILIAL = BA1_FILIAL  AND "+cAliasPri+"_OPEUSR = BA1_CODINT AND  "+cAliasPri+"_CODEMP = BA1_CODEMP AND  "+CRLF  
	cQuery += cAliasPri+"_MATRIC = BA1_MATRIC AND  "+cAliasPri+"_TIPREG = BA1_TIPREG AND " +RetSqlName("BA1")+".D_E_L_E_T_ = ' ' "//AND BA1_INFANS = '1' " 
	cQuery += "ORDER BY "+cAliasPri+"_ANOPAG,"+cAliasPri+"_MESPAG,"+cAliasPri+"_TIPGUI,"+cAliasPri+"_CODPEG,"+cAliasPri+"_NUMERO"  
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBLOTE",.F.,.T.)
	
	If !TRBLOTE->(Eof())  
		IndRegua(cAlias,cArq,cIndice,,, STR0016) //"Processando Monitoramento"
		DbSetIndex(cArq+OrdBagExt())
	
		While !TRBLOTE->(Eof())
							 	
	 		DbSelectArea(cAliasPri) 
	 		(cAliasPri)->(DbGoTo(TRBLOTE->REG))
	      	TRB->(DbSelectArea('TRB'))
			TRB->(DbSetOrder(1))
            
			IncProc(STR0017 /*"Gerando dados XML Monitoramento - Guia "*/ + Alltrim(&(cAliasPri+"->"+cAliasPri+"_CODLDP")+&(cAliasPri+"->"+cAliasPri+"_CODPEG")+&(cAliasPri+"->"+cAliasPri+"_NUMERO")))
	 	 	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ponto Entrada para validar se processa guia.						    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ExistBlock("PLSTMON1")
				lContinua:= ExecBlock("PLSTMON1",.F.,.F.,{cAliasPri,TRBLOTE->REG})
				If !lContinua  
					TRBLOTE->(dbSkip())
					loop
				Endif
			EndIf
			
			BCL->( DbSetOrder(1) )
			BCL->(MsSeek(xFilial("BCL")+AllTrim(&(cAliasPri+"->"+cAliasPri+"_CODOPE"))+AllTrim(&(cAliasPri+"->"+cAliasPri+"_TIPGUI"))))
   				   		
			BA1->( DbSetOrder(2) ) //BA1_FILIAL + BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO
			BA1->( MsSeek( xFilial("BA1")+AllTrim(&(cAliasPri+"->"+cAliasPri+"_CODOPE")+&(cAliasPri+"->"+cAliasPri+"_CODEMP")+&(cAliasPri+"->"+cAliasPri+"_MATRIC")+&(cAliasPri+"->"+cAliasPri+"_TIPREG")+&(cAliasPri+"->"+cAliasPri+"_DIGITO"))))  
	   	   	
	   	   	BAU->(DbSetOrder(1))
   			BAU->(MsSeek(xFilial("BAU") + &(cAliasPri+"->"+cAliasPri+"_CODRDA")))
   				
	   	   	// considerar Usuario Intercambio
	   	   	If _nUsInter == 1// Se Não 
		   		// Usuario de intercambio - Nao Processar
	   		    If BA1->BA1_OPEDES <> BA1->BA1_OPEORI
	   		    	TRBLOTE->(dbSkip())
					Loop
	   		    Endif
	   		    // Prestador de intercambio - Nao Processar
			    If BAU->BAU_TIPPRE == GetNewPar("MV_PLSTPIN","OPE")  
					TRBLOTE->(dbSkip())
					Loop
				Endif
            Endif                    
            
            // Verificar campo Informação ANS
            If _nInfANS == 2 // Se Sim
            	If BA1->BA1_INFANS == "0" // INF ANS igual a Não
	   		    	TRBLOTE->(dbSkip())
					Loop
	   		    Endif
	   		Endif
			
			TRB->(RecLock("TRB", .T. ))
			TRB->TRB_FILIAL := &(cAliasPri+"->"+cAliasPri+"_FILIAL") 
			TRB->TRB_ALIAS  := cAliasPri
			TRB->TRB_RECNO  := TRBLOTE->REG
			TRB->TRB_TIPGUI := BCL->BCL_TIPGUI
			TRB->TRB_DESGUI := BCL->BCL_DESCRI
			TRB->TRB_ANO   	:= &(cAliasPri+"->"+cAliasPri+"_ANOPAG") 
			TRB->TRB_MES	:= &(cAliasPri+"->"+cAliasPri+"_MESPAG") 
			TRB->TRB_CODRDA := &(cAliasPri+"->"+cAliasPri+"_CODRDA") 
			TRB->TRB_NOMRDA := &(cAliasPri+"->"+cAliasPri+"_NOMRDA") 
			TRB->TRB_CODPEG := &(cAliasPri+"->"+cAliasPri+"_CODPEG") 
			TRB->TRB_NUMERO := AllTrim(&(cAliasPri+"->"+cAliasPri+"_NUMERO")) 
			If cAliasPri <> "BE4"
				TRB->TRB_TPGRV  := &(cAliasPri+"->"+cAliasPri+"_TPGRV") 
				TRB->TRB_ENVPAP := IIF(TRB->TRB_TPGRV == "1","S","N") //1=Remote Protheus;2=Internet(RPC);3=POS;4=Importacao Manual
			Else
				TRB->TRB_ARQIMP  := &(cAliasPri+"->"+cAliasPri+"_ARQIMP") 
				TRB->TRB_ENVPAP := IIF(Empty(TRB->TRB_ARQIMP),"S","N") //1=Remote Protheus;2=Internet(RPC);3=POS;4=Importacao Manual
			Endif
			TRB->TRB_OPERDA := &(cAliasPri+"->"+cAliasPri+"_OPERDA") 
			TRB->TRB_CODLOC := &(cAliasPri+"->"+cAliasPri+"_CODLOC") 
			TRB->TRB_LOCAL := &(cAliasPri+"->"+cAliasPri+"_LOCAL") 
			
			BB8->( DbSetOrder(1) ) //BB8_FILIAL + BB8_CODIGO + BB8_CODINT + BB8_CODLOC + BB8_LOCAL
			If BB8->( MsSeek(xFilial("BB8")+TRB->TRB_CODRDA+TRB->TRB_OPERDA+TRB->TRB_CODLOC+TRB->TRB_LOCAL) )
				TRB->TRB_CNES := Alltrim(BB8->BB8_CNES)
			Else
				TRB->TRB_CNES := ""
			Endif                                                  
			
   				TRB->TRB_REGEXE:= BAU->BAU_CODIGO
			TRB->TRB_IDEEXE:= IIF(Alltrim(BAU->BAU_TIPPRE)= "J","1","2") 
			TRB->TRB_CGCEXE:= BAU->BAU_CPFCGC
			TRB->TRB_MUNEXE:= BAU->BAU_MUN
							
			TRB->TRB_CODOPE := &(cAliasPri+"->"+cAliasPri+"_CODOPE") 
			TRB->TRB_CODESP := &(cAliasPri+"->"+cAliasPri+"_CODESP")  
			
			If TRB->TRB_TIPGUI == '01'.And. !Empty(TRB->TRB_CODESP)//GUIA DE CONSULTA
				BAQ->(DbSetORder(1))
				If BAQ->( MsSeek( xFilial("BAQ")+TRB->TRB_CODOPE+TRB->TRB_CODESP ) )
					TRB->TRB_CBOS := PLSGETVINC("BTU_CDTERM", "B0X", .F.,"24",BAQ->BAQ_CBOS)
				Endif
			Else 
				TRB->TRB_CBOS := ""
			Endif													
			
			TRB->TRB_OPERDA := &(cAliasPri+"->"+cAliasPri+"_OPERDA") 
			TRB->TRB_CODLOC := &(cAliasPri+"->"+cAliasPri+"_CODLOC") 
			TRB->TRB_LOCAL  := &(cAliasPri+"->"+cAliasPri+"_LOCAL") 
			TRB->TRB_CODEMP := &(cAliasPri+"->"+cAliasPri+"_CODEMP") 
			TRB->TRB_MATRIC := &(cAliasPri+"->"+cAliasPri+"_MATRIC") 
			TRB->TRB_TIPREG := &(cAliasPri+"->"+cAliasPri+"_TIPREG") 
			TRB->TRB_DIGITO := &(cAliasPri+"->"+cAliasPri+"_DIGITO") 
			TRB->TRB_CODLDP := &(cAliasPri+"->"+cAliasPri+"_CODLDP") 
			TRB->TRB_ORIMOV := &(cAliasPri+"->"+cAliasPri+"_ORIMOV") 
			TRB->TRB_NOMUSR := &(cAliasPri+"->"+cAliasPri+"_NOMUSR") 	
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³Verifica Plano Usuario
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//BA1->( DbSetOrder(2) ) //BA1_FILIAL + BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO
			//BA1->( MsSeek( xFilial("BA1")+AllTrim(TRB->(TRB_CODOPE + TRB_CODEMP + TRB_MATRIC + TRB_TIPREG + TRB_DIGITO)) ) ) 
   			If !Empty(BA1->BA1_CODPLA)
   				TRB->TRB_PLANO    := BA1->BA1_CODPLA
	        	TRB->TRB_VERSAO   := BA1->BA1_VERSAO
	        Endif
   			
   			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Posiciona Familia
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	   		BA3->(DbSetOrder(1))
			BA3->(DbSeek(xFilial("BA3")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)))		
    		// Se nao tiver o Plano no BA1, pega do BA3
	        If Empty(TRB->TRB_PLANO)
		        TRB->TRB_PLANO    := BA3->BA3_CODPLA
		        TRB->TRB_VERSAO   := BA3->BA3_VERSAO
	        Endif
	        
	        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Posiciona no Produto
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			BI3->(DbSetOrder(1))//BI3_FILIAL + BI3_CODINT + BI3_CODIGO + BI3_VERSAO    
			If !Empty(TRB->TRB_PLANO) .And. BI3->(DbSeek(xFilial("BI3")+TRB->(TRB_CODOPE+TRB_PLANO+TRB_VERSAO)))
		   		If !Empty(BI3->BI3_SUSEP)
		   			TRB->TRB_SUSEP := BI3->BI3_SUSEP
		   		Else
		   			TRB->TRB_SUSEP := BI3->BI3_SCPA		
		   		Endif  
			Else
				TRB->TRB_SUSEP := "999999" // Ano pode ir em Branco
			Endif                   
			
			If Empty(TRB->TRB_SUSEP)
				TRB->TRB_SUSEP := "999999"
			Endif   
			
    		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Posiciona na Vida
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			BTS->(Dbsetorder(1))
			If BTS->(MsSeek(xFilial("BTS")+AllTrim(BA1->BA1_MATVID)))
	   			TRB->TRB_NRCRNA := IIF(Empty(Alltrim(BTS->BTS_NRCRNA))," ",Alltrim(BTS->BTS_NRCRNA))
	   			TRB->TRB_SEXO  	:= IIF(Alltrim(BTS->BTS_SEXO)== "1","1","3") // 1- Masculino e 3 - Feminino
	   			TRB->TRB_DATNAS	:= BTS->BTS_DATNAS
	   			TRB->TRB_CODMUN	:= IIF(Empty(AllTrim(BTS->BTS_CODMUN))," ",AllTrim(BTS->BTS_CODMUN))
	   		Else
	   		 	TRB->TRB_NRCRNA := " "
	   			TRB->TRB_SEXO  	:= " "
	   			TRB->TRB_DATNAS	:= ctod("")
	   			TRB->TRB_CODMUN	:= " "
	   		Endif 
	   		cRecNasc := &(cAliasPri+"->"+cAliasPri+"_ATERNA")
	        TRB->TRB_RECNAS   :=IIF(cRecNasc=="1","S","N")
	        TRB->TRB_INDACI   :=&(cAliasPri+"->"+cAliasPri+"_INDACI")
			If Empty(TRB->TRB_INDACI)
				TRB->TRB_INDACI   := "9"
			Endif
	        
	        cTipCon  :=&(cAliasPri+"->"+cAliasPri+"_TIPCON")
							
			// Tipo do Prestador MED, CLI, DEN...
			TRB->TRB_TIPPRE := &(cAliasPri+"->"+cAliasPri+"_TIPPRE") 
			// Tipo Evento
			// 1 para Consulta ou 	2 - SP/SADT ou 	3 - Internação ou 	4 - Tratamento Odontológico ou 	5 - Honorarios 
			Do Case
				Case TRB->TRB_TIPGUI == '01'//GUIA DE CONSULTA              
					TRB->TRB_TIPOEV  := "1" //1 para Consulta
				Case TRB->TRB_TIPGUI == '02'//GUIA DE SP_SADT / ODONTOLOGIA
					TRB->TRB_TIPOEV  := IIF(TRB->TRB_TIPPRE =="DEN","4","2") //2 - SP/SADT
				Case TRB->TRB_TIPGUI == '03' //GUIA DE SOL. INTERNACAO       
					TRB->TRB_TIPOEV  := "3" //3 - Internação 
				Case TRB->TRB_TIPGUI == '05' //Resumo Internação       
					TRB->TRB_TIPOEV  := "3" //3 - Internação 
				Case TRB->TRB_TIPGUI == "06" //GUIA DE HONORARIO INDIVIDUAL        
					TRB->TRB_TIPOEV  := "5" //5 - Honorarios 
				Otherwise
					TRB->TRB_TIPOEV  := "2"
			EndCase
			
			If TRB->TRB_TIPGUI == "04" //GUIA DE REEMBOLSO
				lReembolso := .T.
			Endif
			
   				// Origem Evento
			// Procura tabela secundaria primeiro
			TRB->TRB_ORIGEV  := PLSGETVINC("BTU_CDTERM", "BAU",.F.,"40")
			If Empty(TRB->TRB_ORIGEV) 
				//BAG_FILIAL, BAG_CODIGO
				BAG->(DbSetOrder(1)) 
				BAG->(dbSeek(xFilial("BAG")+BAU->BAU_TIPPRE))					
				TRB->TRB_ORIGEV  := PLSGETVINC("BTU_CDTERM", "BAG",.F.,"40")
			Endif
				
			TRB->TRB_TISVER := IIF(Empty(BAU->BAU_TISVER),AllTrim(TISVERS),AllTrim(BAU->BAU_TISVER))
			
			// Numero Guia Prestador
			If !lReembolso
				TRB->TRB_GUIPRE := Alltrim(&(cAliasPri+"->"+cAliasPri+"_NUMIMP"))
				If Empty(TRB->TRB_GUIPRE)
			   		TRB->TRB_GUIPRE := TRB->TRB_NUMERO  
				Endif   
			Else
				TRB->TRB_GUIPRE := '00000000000000000000'
			Endif
			
			// Numero Guia Operadora
			If !lReembolso
				TRB->TRB_GUIOPE := Alltrim(&(cAliasPri+"->"+cAliasPri+"_CODLDP")+&(cAliasPri+"->"+cAliasPri+"_CODPEG")+&(cAliasPri+"->"+cAliasPri+"_NUMERO"))						
				
				If Empty(TRB->TRB_GUIOPE) 
					TRB->TRB_GUIOPE := '00000000000000000000'
				Endif
		    Else
		    	TRB->TRB_GUIOPE := '00000000000000000000'
		    Endif
		    
		    If lReembolso
		    	TRB->TRB_GUIREE := Alltrim(&(cAliasPri+"->"+cAliasPri+"_CODLDP")+&(cAliasPri+"->"+cAliasPri+"_CODPEG")+&(cAliasPri+"->"+cAliasPri+"_NUMERO")) 
		    Else
		    	TRB->TRB_GUIREE := '00000000000000000000'
		    Endif  
		    
		    //Guia Solicitação Internação 
		    IF cAliasPri <> "BE4"
		    	TRB->TRB_GUIINT := IIF(!EMPTY(&(cAliasPri+"->"+cAliasPri+"_GUIINT")),Substr(&(cAliasPri+"->"+cAliasPri+"_GUIINT"),5,24),'')   
		    Else
		    	//TRB->TRB_GUIINT := Alltrim(&(cAliasPri+"->"+cAliasPri+"_CODLDP")+&(cAliasPri+"->"+cAliasPri+"_CODPEG")+&(cAliasPri+"->"+cAliasPri+"_NUMERO")) 
		    	TRB->TRB_GUIINT := IIF(!EMPTY(&(cAliasPri+"->"+cAliasPri+"_GUIINT")),Substr(&(cAliasPri+"->"+cAliasPri+"_GUIINT"),5,24),'')
		       	If Empty(TRB->TRB_GUIINT)
		    	TRB->TRB_GUIINT := Alltrim(&(cAliasPri+"->"+cAliasPri+"_ANOINT")+&(cAliasPri+"->"+cAliasPri+"_MESINT")+&(cAliasPri+"->"+cAliasPri+"_NUMINT")) 
		    	EndIf
		    Endif
		    
		    If !lReembolso 
		    	If !Empty(TRB->TRB_GUIINT)		    	
		    		TRB->TRB_DATSOL := &(cAliasPri+"->"+cAliasPri+"_DATPRO")
		    	Else
		    		TRB->TRB_DATSOL := ctod("")
		    	Endif
		    Else
		    	TRB->TRB_DATSOL := ctod("")
		    Endif 
		    
		    If cAliasPri =="BE4"
		    	TRB->TRB_INIFAT := &(cAliasPri+"->"+cAliasPri+"_DATPRO")
		    	TRB->TRB_DATFIM := &(cAliasPri+"->"+cAliasPri+"_DTALTA") 
		    Else                            
		    	TRB->TRB_INIFAT := ctod("")
		    	TRB->TRB_DATFIM := ctod("")	
		    Endif
		    
		    //Data Realização
		    TRB->TRB_DATREA := &(cAliasPri+"->"+cAliasPri+"_DATPRO")  
		    
		    TRB->TRB_NUMLOT := &(cAliasPri+"->"+cAliasPri+"_NUMLOT")  
		    
			If !Empty(TRB->TRB_NUMLOT) 
		 		TRB->TRB_DATPAG := &(cAliasPri+"->"+cAliasPri+"_DTPAGT") 
		    Else
		    	TRB->TRB_DATPAG := ctod("")	
		    Endif
		    			    
		    // Data Protocolo cobrança
		    TRB->TRB_DATPRO := &(cAliasPri+"->"+cAliasPri+"_DTDIG1")
		    
		    // Data Processamento Guia
		    TRB->TRB_DATGUI := &(cAliasPri+"->"+cAliasPri+"_DTDIG1")  
		    
		    // Tipo de Consulta
		    TRB->TRB_TIPCON := &(cAliasPri+"->"+cAliasPri+"_TIPCON")
		    
		    TRB->TRB_NRDCOB := ""
		    TRB->TRB_NASVIV := 0
		    If cAliasPri == "BE4"
		    	TRB->TRB_TIPINT := &(cAliasPri+"->"+cAliasPri+"_GRPINT")
		    	TRB->TRB_TIPFAT := &(cAliasPri+"->"+cAliasPri+"_TIPFAT")
		    	TRB->TRB_REGINT := &(cAliasPri+"->"+cAliasPri+"_REGINT")
		    	TRB->TRB_NRDCOB := Alltrim(&(cAliasPri+"->"+cAliasPri+"_NRDCOB"))
		    	TRB->TRB_NASVIV := &(cAliasPri+"->"+cAliasPri+"_NASVIV")
		    EndIf
		    
		    If cAliasPri == "BD5"
		    	TRB->TRB_TIPATE := &(cAliasPri+"->"+cAliasPri+"_TIPATE")
		    EndIF
		    
		    If cAliasPri == "BD5"
		    	TRB->TRB_TIPSAI := &(cAliasPri+"->"+cAliasPri+"_TIPSAI")
		    Else
		    	TRB->TRB_TIPSAI := &(cAliasPri+"->"+cAliasPri+"_TIPALT")
		    EndIf
		    If Empty(TRB->TRB_TIPSAI)
		    	TRB->TRB_TIPSAI := "11"
		    Endif
		    TRB->TRB_TIPSAI := AllTrim(PLSGETVINC("BTU_CDTERM", "BIY",.F.,"39",TRB->TRB_TIPSAI))
		    		    
		    TRB->TRB_FASE := &(cAliasPri+"->"+cAliasPri+"_FASE")
			
			TRB->TRB_LEGEND := IIF(TRB->TRB_FASE =="3","PRONTA","FATURADA")
			
			//TRB->TRB_LOTMOP := &(cAliasPri+"->"+cAliasPri+"_LOTMOP")  
			//TRB->TRB_LOTMOF := &(cAliasPri+"->"+cAliasPri+"_LOTMOF") 
			
			// Se a fase for faturada e ja tiver sido enviada
			//If TRB->TRB_FASE == "4" .And. !Empty(TRB->TRB_LOTMOP)
			//	TRB->TRB_TIPXML := "2" // Alteração
			//	TRB->TRB_DESTIP := "2 - Alteração de registro"
			//Else
			If _nExclusao ==2
				TRB->TRB_TIPXML := "3" // Exclusao 
				TRB->TRB_DESTIP := "3 - Exclusão de registro"
			Else
				TRB->TRB_TIPXML := "1" // Inclusao 
				TRB->TRB_DESTIP := "1 - Inclusão de registro"
			Endif
			
			TRB->(MsUnlock())
					
			TRBLOTE->(dbSkip())
	    End 
	Endif                                                                                        
	
	TRBLOTE->(dbCloseArea()) 
Next
IncProc(STR0018) //"Finalizando dados"
	
TRB->(DbGoTop())
If TRB->(EOF())
	lRet := .F.
	If _nExclusao ==2
		MSGALERT( "Não existe nenhum dado já enviado nesta competência que possa ser solicitado sua Exclusão." , "Exportação Monitoramento" )
	Else		
		MSGALERT(STR0019) // "Não existe nenhum dado nesta competência a ser enviado." , "Exportação Monitoramento" 
	Endif
	If Select("TRB") > 0
		TRB->(DbCloseArea())
		Iif(File(cArq + GetDBExtension()),FErase(cArq  + GetDBExtension()) ,Nil)  
	EndIf
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLSEQBZ3  ³ Autor ³ Totvs			     ³ Data ³ 04.09.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Retorna Seguencia BZ3                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function PLSEQBZ3()
Local cQryBz3   := ""
Local cSeqBZ3	:= "0001"

cQryBz3 := " SELECT  BZ3_SEQUEN FROM " + RetSqlName('BZ3')+ "  BZ3 "
cQryBz3 += " WHERE SUBSTRING(BZ3_NOMARQ,7,6) = '"+_cAnoComp+_cMesComp+"' "
//cQryBz3 += " BZ3.D_E_L_E_T_ <> '*'
cQryBz3 += " ORDER BY BZ3_SEQUEN DESC

cQryBz3 := ChangeQuery( cQryBz3 )

IF Select("QRYBZ3") > 0 
	QRYBZ3->(DbCloseArea())
EndIf
	
DbUseArea(.T., "TopConn", TCGenQry(,,cQryBz3), "QRYBZ3", .F., .F.)

If QRYBZ3->(!EOF())
	cSeqBZ3 := Soma1(QRYBZ3->BZ3_SEQUEN)
Else
	cSeqBZ3 := '0001'
Endif

QRYBZ3->(dbCloseArea())

Return cSeqBZ3

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLTXMLMO  ³ Autor ³ Totvs			     ³ Data ³ 04.09.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Monta XML de Monitoramento                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function PLTXMLMO(lDados)
Local cTmpXml	:= ""
Local nTmpXml	:= 0 
Local lRet      := .T.
Local nI,nJ     := 0
Local cErro  	:= ""
Local cAviso 	:= "" 
Local cSeqBZ3 	:= "0001"
Local cTexto 	:= ""
Local lErro     := .F.
Local nContErr  := 0
Local lPacote   := .F.
Local aDadosX	 := {}
Local aPreDadX := {}
Local _cHashCab := ""
Default lDados  := .F.

BA0->(DbSelectArea("BA0"))
BA0->(DbSetOrder(1)) 
BA0->(dbSeek(xFilial("BA0")+_cCodInt))
	
If !ExistDir(cDirMon)
	If MakeDir( cDirMon ) <> 0
		MsgInfo(STR0021 /*"Diretorio não encontrado e não foi possivel cria-lo Erro: "*/ + cDirMon + cValToChar( FError() )) 
	EndIf
	If !ExistDir(cDirEnv)
		If MakeDir( cDirEnv ) <> 0
			MsgInfo(STR0021 /*"Diretorio não encontrado e não foi possivel cria-lo Erro: "*/ + cDirEnv + cValToChar( FError() )) 
		EndIf
	EndIf
EndIf        

If !lDados // Sem Movimentação
	
	// Retorna Proxima Sequencia BZ3
	cSeqBZ3 := PLSEQBZ3()
	// Monta nome Arquivo Monitoramento
	cNumLote  := BA0->BA0_SUSEP+_cAnoComp+_cMesComp+cSeqBZ3
	cArqLocal := cNumLote+".XTE"
	
	nTmpXml	:= Fcreate(lower(cDirEnv+cArqLocal))

	If nTmpXml > 0
		// Arquivo para calculo do hash
		nNmHash := FCreate(lower(cDirEnv+cNmHash),0,,.F.) 
		_cHashCtd	:= "" 
		cTmpXml += ATagXML(0,'?xml version="1.0" encoding="ISO-8859-1"?','',.T.,.F.,.T.,.F.)
	 	cTmpXml += ATagXML(0,'ans:mensagemEnvioANS xmlns:ans="http://www.ans.gov.br/padroes/tiss/schemas" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://www.ans.gov.br/padroes/tiss/schemas"','',.T.,.F.,.T.,.F.)
	  	// Inicio Cabecalho
	    cTmpXml += ATagXML(2,'ans:cabecalho','',.T.,.F.,.T.) 
	 	cTmpXml += ATagXML(4,'ans:identificacaoTransacao','',.T.,.F.,.T.)
	 	cTmpXml += ATagXML(6,'ans:tipoTransacao','MONITORAMENTO',.T.,.T.,.F.)
	 	cTmpXml += ATagXML(6,'ans:numeroLote',Substr(cNumLote,1,12),.T.,.T.,.F.)
	 	cTmpXml += ATagXML(6,'ans:competenciaLote',_cAnoComp+_cMesComp,.T.,.T.,.F.) 
	 	cTmpXml += ATagXML(6,'ans:dataRegistroTransacao',PLSXMLDTV(dtos(dDataBase)),.T.,.T.,.F.)
	 	cTmpXml += ATagXML(6,'ans:horaRegistroTransacao',Time(),.T.,.T.,.F.,.F.) 			 
	 	cTmpXml += ATagXML(4,'ans:identificacaoTransacao','',.F.,.T.,.T.)
	 	cTmpXml += ATagXML(4,'ans:registroANS',BA0->BA0_SUSEP,.T.,.T.,.F.) 
	 	cTmpXml += ATagXML(4,'ans:versaoPadrao',Alltrim(TISVERS),.T.,.T.,.F.,.F.) 
	 	cTmpXml += ATagXML(2,'ans:cabecalho','',.F.,.T.,.T.)
	 	// Fim Cabecalho
	    cTmpXml += ATagXML(2,'ans:Mensagem','',.T.,.F.,.T.) 
	    cTmpXml += ATagXML(4,'ans:operadoraParaANS','',.T.,.F.,.T.) 
	   	cTmpXml += ATagXML(6,'ans:semMovimentoInclusao','5016',.T.,.T.,.F.) 	
		cTmpXml += ATagXML(4,'ans:operadoraParaANS','',.F.,.T.,.T.) 
	    cTmpXml += ATagXML(2,'ans:Mensagem','',.F.,.T.,.T.) 
	  	cTmpXml += ATagXML(2,'ans:epilogo','',.T.,.F.,.T.) 
	  	  
	  	Fwrite(nNmHash,_cHashCtd)
	  	FClose(nNmHash)//tenho que fechar antes pq tem um fopen nessa funcao abaixo
	  	cHash := MonitHash(lower(cDirEnv+cNmHash),.F.) // Efetuo o calculo do hash
		
		FErase(lower(cDirEnv+cNmHash))
			
		cTmpXml += ATagXML(4,'ans:hash',Upper(cHash),.T.,.T.,.F.)//Tipo string, de tamanho fixo de 32
	 	cTmpXml += ATagXML(2,'ans:epilogo','',.F.,.T.,.T.)
	   	cTmpXml += ATagXML(0,'ans:mensagemEnvioANS','',.F.,.T.,.T.)
	
		FWrite(nTmpXml,cTmpXml)
		FClose(nTmpXml)
		If !(BZ3->(DbSeek(xFilial('BZ3')+cNumLote)))
			BZ3->(RecLock("BZ3", .T. ))
			BZ3->BZ3_FILIAL := xFilial('BZ3')
			BZ3->BZ3_STATUS := "1"
			If BZ3->(FieldPos("BZ3_TIPARQ"))>0 
				BZ3->BZ3_TIPARQ := IIF(_nExclusao ==2,"3","1") 
			Endif
			BZ3->BZ3_CODINT := PlsIntPad()
			BZ3->BZ3_NOMARQ := cNumLote
			BZ3->BZ3_PROCRE := "0"
			BZ3->BZ3_NUMCRI := 0
			BZ3->BZ3_SEQUEN := cSeqBZ3
			BZ3->BZ3_DATAMV := dDataBase
			BZ3->BZ3_CODUSR := cUserName //USRFULLNAME(RETCODUSR())
			BZ3->(MsUnlock())
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Grava no Banco de Conhecimento
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			PLSINCONH(cDirEnv+cArqLocal, "BZ3", xFilial("BZ3") + cNumLote) 
		Endif
	Else
		lRet := .F.
	Endif
Else
	// Percorre as movimentaçoes
	TRB->(DbGoTop())
	While TRB->(!EOF())	 .And. lRet
		// Retorna Proxima Sequencia BZ3
		cSeqBZ3 := PLSEQBZ3()
		// Monta nome Arquivo Monitoramento
		cNumLote  := BA0->BA0_SUSEP+_cAnoComp+_cMesComp+cSeqBZ3
		cArqLocal := cNumLote+".XTE"

		// Arquivo de Erro
		cArqErro := Substr(cArqLocal,1,16)+".txt"
		If !ExistDir(cDirErr)
			If MakeDir( cDirErr ) <> 0
				MsgInfo(STR0021 /*"Diretorio não encontrado e não foi possivel cria-lo Erro: "*/ + cValToChar( FError() )) 
				lRet := .F.
			EndIf
		EndIf
				
		If lRet
			If File(lower(cDirErr+cArqErro))
				fErase(lower(cDirErr+cArqErro))
			EndIf 
		
			nTmpErro	:= Fcreate(lower(cDirErr+cArqErro)) 
			If nTmpErro <= 0
				MsgInfo(STR0022 /*"Não foi possivel cria o arquivo na pasta : "*/+cDirErr+cArqErro) 				
				lRet := .F.    
			Else
				nTmpXml	:= Fcreate(lower(cDirEnv+cArqLocal)) 
			Endif
		Endif
		
		If lRet .And. nTmpXml > 0 
		
			cTmpXml	:= ""		
			// Arquivo para calculo do hash
			nNmHash := FCreate(lower(cDirEnv+cNmHash),0,,.F.) 
			_cHashCtd	:= ""
		 	cTmpXml += ATagXML(0,'?xml version="1.0" encoding="ISO-8859-1"?','',.T.,.F.,.T.,.F.)
		 	cTmpXml += ATagXML(0,'ans:mensagemEnvioANS xmlns:ans="http://www.ans.gov.br/padroes/tiss/schemas" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://www.ans.gov.br/padroes/tiss/schemas"','',.T.,.F.,.T.,.F.)
		  	// Inicio Cabecalho
		    cTmpXml += ATagXML(2,'ans:cabecalho','',.T.,.F.,.T.) 
		 	cTmpXml += ATagXML(4,'ans:identificacaoTransacao','',.T.,.F.,.T.)
		 	cTmpXml += ATagXML(6,'ans:tipoTransacao','MONITORAMENTO',.T.,.T.,.F.)
		 	cTmpXml += ATagXML(6,'ans:numeroLote',Substr(cNumLote,1,12),.T.,.T.,.F.)
		 	cTmpXml += ATagXML(6,'ans:competenciaLote',_cAnoComp+_cMesComp,.T.,.T.,.F.) 
		 	cTmpXml += ATagXML(6,'ans:dataRegistroTransacao',PLSXMLDTV(dtos(dDataBase)),.T.,.T.,.F.)
		 	cTmpXml += ATagXML(6,'ans:horaRegistroTransacao',Time(),.T.,.T.,.F.,.F.) 			 
		 	cTmpXml += ATagXML(4,'ans:identificacaoTransacao','',.F.,.T.,.T.)
		 	cTmpXml += ATagXML(4,'ans:registroANS',BA0->BA0_SUSEP,.T.,.T.,.F.) 
		 	cTmpXml += ATagXML(4,'ans:versaoPadrao',Alltrim(TISVERS),.T.,.T.,.F.,.F.) 
		 	cTmpXml += ATagXML(2,'ans:cabecalho','',.F.,.T.,.T.)
		 	// Fim Cabecalho
		    cTmpXml += ATagXML(2,'ans:Mensagem','',.T.,.F.,.T.) 
		    cTmpXml += ATagXML(4,'ans:operadoraParaANS','',.T.,.F.,.T.) 
	    	
	    	// Grava Cabeçalho Variavel Apoio
	    	cCabecXML := cTmpXml
	    	cTmpXml	  := ""
	    		    	
	    	nContGuia:= 0 // Maximo Ocorrência 10.000 Registros
	    	nContErr := 0
			While TRB->(!EOF()) .And. nContGuia <= GetNewPar("MV_PLMOQTM",10000) // Devido ao file Overflow   
			 	cTmpXml += ATagXML(6,'ans:guiaMonitoramento','',.T.,.F.,.T.)  
		     	cTmpXml += ATagXML(8,'ans:tipoRegistro',TRB->TRB_TIPXML,.T.,.T.,.F.)// 1 - Inclusão de registro, 2 - Alteração de registro, 3 - Exclusão de registro
		     	cTmpXml += ATagXML(8,'ans:versaoTISSPrestador',TRB->TRB_TISVER,.T.,.T.,.T.,.F.) // Não é obrigatório
		   		cTmpXml += ATagXML(8,'ans:indicadorEnvioPapel',IIF(TRB->TRB_TIPGUI=="04","N",TRB->TRB_ENVPAP),.T.,.T.,.F.) // S para sim ou N para não
		   		cTmpXml += ATagXML(8,'ans:dadosContratadoExecutante','',.T.,.F.,.T.)
	   			cTmpXml += ATagXML(10,'ans:CNES',IIF(Empty(TRB->TRB_CNES),"9999999",TRB->TRB_CNES),.T.,.T.,.F.)
		   		cTmpXml += ATagXML(10,'ans:identificadorExecutante',TRB->TRB_IDEEXE,.T.,.T.,.F.)//1 para CNPJ ou 2 para CPF
		   		cTmpXml += ATagXML(10,'ans:codigoCNPJ_CPF',Alltrim(TRB->TRB_CGCEXE),.T.,.T.,.T.)//String de tamanho máximo 14
		   		cTmpXml += ATagXML(10,'ans:municipioExecutante',TRB->TRB_MUNEXE,.T.,.T.,.T.)//String de tamanho máximo 7
		   		cTmpXml += ATagXML(8,'ans:dadosContratadoExecutante','',.F.,.T.,.T.) 
		   		cTmpXml += ATagXML(8,'ans:dadosBeneficiario','',.T.,.F.,.T.)
		   		cTmpXml += ATagXML(10,'ans:identBeneficiario','',.T.,.F.,.T.)
		   		If !Empty(TRB->TRB_NRCRNA)
		   			cTmpXml += ATagXML(12,'ans:numeroCartaoNacionalSaude',TRB->TRB_NRCRNA,.T.,.T.,.T.)
		   		Else
			   		cTmpXml += ATagXML(12,'ans:dadosSemCartao','',.T.,.F.,.T.)
			   		cTmpXml += ATagXML(14,'ans:sexo',TRB->TRB_SEXO,.T.,.T.,.T.)// Prrencher somente se nao informar numeroCartaoNacionalSaude
			   		cTmpXml += ATagXML(14,'ans:dataNascimento',PLSXMLDTV(dtos(TRB->TRB_DATNAS)),.T.,.T.,.T.)// Prrencher somente se nao informar numeroCartaoNacionalSaude
			  		cTmpXml += ATagXML(14,'ans:municipioResidencia',TRB->TRB_CODMUN,.T.,.T.,.T.)// Prrencher somente se nao informar numeroCartaoNacionalSaude
			  		cTmpXml += ATagXML(12,'ans:dadosSemCartao','',.F.,.T.,.T.)
		  		Endif
		  		cTmpXml += ATagXML(10,'ans:identBeneficiario','',.F.,.T.,.T.)
		  		cTmpXml += ATagXML(10,'ans:numeroRegistroPlano',Alltrim(TRB->TRB_SUSEP),.T.,.T.,.T.)//String de tamanho máximo de 20
		    	cTmpXml += ATagXML(8,'ans:dadosBeneficiario','',.F.,.T.,.T.)
		   		cTmpXml += ATagXML(8,'ans:tipoEventoAtencao',TRB->TRB_TIPOEV,.T.,.T.,.T.)// 1 para Consulta ou 	2 - SP/SADT ou 	3 - Internação ou 	4 - Tratamento Odontológico ou 	5 - Honorarios 
		   		cTmpXml += ATagXML(8,'ans:origemEventoAtencao',TRB->TRB_ORIGEV,.T.,.T.,.T.)//1 para Rede Contratada, referenciada ou credenciada ou 2 - Rede Própria - Cooperados ou 3 - Rede Própria - Demais prestadores ou 	4 - Reembolso ao beneficiário 
		  		cTmpXml += ATagXML(20,'ans:numeroGuia_prestador',Alltrim(TRB->TRB_GUIPRE),.T.,.T.,.T.)//String de tamanho máximo de 20
				cTmpXml += ATagXML(20,'ans:numeroGuia_operadora',Alltrim(TRB->TRB_GUIOPE),.T.,.T.,.T.)//String de tamanho máximo de 20
				cTmpXml += ATagXML(20,'ans:identificacaoReembolso',Alltrim(TRB->TRB_GUIREE),.T.,.T.,.T.)//String de tamanho máximo de 20
				
				If !Empty(TRB->TRB_GUIINT)
					cTmpXml += ATagXML(8,'ans:guiaSolicitacaoInternacao',Alltrim(TRB->TRB_GUIINT),.T.,.T.,.T.)//Não Obrigatório - String de tamanho máximo de 20
				Endif
				If !Empty(TRB->TRB_DATSOL)
					cTmpXml += ATagXML(8,'ans:dataSolicitacao',PLSXMLDTV(dtos(TRB->TRB_DATSOL)),.T.,.T.,.T.)//Não Obrigatório - Campo tipo DATA
				Endif
				If !Empty(TRB->TRB_DATREA)
					cTmpXml += ATagXML(8,'ans:dataAutorizacao',PLSXMLDTV(dtos(TRB->TRB_DATREA)),.T.,.T.,.T.)//Não Obrigatório - Campo tipo DATA
					cTmpXml += ATagXML(8,'ans:dataRealizacao',PLSXMLDTV(dtos(TRB->TRB_DATREA)),.T.,.T.,.T.)//Campo tipo DATA
				Endif
				If !Empty(TRB->TRB_INIFAT)
					cTmpXml += ATagXML(8,'ans:dataInicialFaturamento',PLSXMLDTV(dtos(TRB->TRB_INIFAT)),.T.,.T.,.T.)//Não Obrigatório - Campo tipo DATA
				Endif
				If !Empty(TRB->TRB_DATFIM)
					cTmpXml += ATagXML(8,'ans:dataFimPeriodo',PLSXMLDTV(dtos(TRB->TRB_DATFIM)),.T.,.T.,.T.)//Não Obrigatório - Campo tipo DATA
				Endif
				If !Empty(TRB->TRB_DATPRO)
					cTmpXml += ATagXML(8,'ans:dataProtocoloCobranca',PLSXMLDTV(dtos(TRB->TRB_DATPRO)),.T.,.T.,.T.)//Campo tipo DATA
				Endif
				If !Empty(TRB->TRB_DATPAG)
					cTmpXml += ATagXML(8,'ans:dataPagamento',PLSXMLDTV(dtos(TRB->TRB_DATPAG)),.T.,.T.,.T.)//Não Obrigatório - Campo tipo DATA
				Endif
				If !Empty(TRB->TRB_DATGUI)
					cTmpXml += ATagXML(8,'ans:dataProcessamentoGuia',PLSXMLDTV(dtos(TRB->TRB_DATGUI)),.T.,.T.,.T.)//Campo tipo DATA
				Endif 
				IF (TRB->TRB_TIPOEV == '02' .AND. AllTrim(TRB->TRB_TIPATE) == '03') .OR. TRB->TRB_TIPOEV == '1'
					cTmpXml += ATagXML(8,'ans:tipoConsulta',iif(Empty(TRB->TRB_TIPCON),'1',TRB->TRB_TIPCON),.T.,.T.,.T.)//Não Obrigatório - String de tamanho máximo de 1
				Endif
				If !Empty(Alltrim(TRB->TRB_CBOS))
					cTmpXml += ATagXML(8,'ans:cboExecutante',Alltrim(TRB->TRB_CBOS),.T.,.T.,.T.)//Não Obrigatório - Possibilidade de resultados de acordo com a tabela 3
				Endif
				cTmpXml += ATagXML(8,'ans:indicacaoRecemNato',TRB->TRB_RECNAS,.T.,.T.,.T.)//Não Obrigatório - S para sim ou N para não
				cTmpXml += ATagXML(8,'ans:indicacaoAcidente',Alltrim(TRB->TRB_INDACI),.T.,.T.,.T.)//Não Obrigatório - 0 para Trabalho ou 1 - Trânsito ou 2 - Outros Acidentes ou 9 - Não Acidentes
				
				If TRB->TRB_TIPOEV $ '2#3'
					cTmpXml += ATagXML(8,'ans:caraterAtendimento',IIF(AllTrim(TRB->TRB_TIPADM) $ "4#5#U",'U','E'),.T.,.T.,.T.)//Não Obrigatório 
				EndIF
				
				If TRB->TRB_TIPOEV == '3'
					cTmpXml += ATagXML(8,'ans:tipoInternacao',TRB->TRB_TIPINT,.T.,.T.,.T.)//Não Obrigatório - 1 ou 2 ou 3 ou 4 ou 5 ou 6 ou 7
					cTmpXml += ATagXML(8,'ans:regimeInternacao',TRB->TRB_REGINT,.T.,.T.,.T.)//Não Obrigatório - 1 para Hospitalar ou 2 - Hospital-Dia ou 3 - Domiciliar
				EndIf
				
				//cTmpXml += ATagXML(8,'ans:diagnosticosCID10','',.T.,.F.,.T.)//Não Obrigatório 
				//cTmpXml += ATagXML(8,'ans:diagnoticoCID','',.T.,.T.,.T.)//Não Obrigatório 
				//cTmpXml += ATagXML(8,'ans:diagnosticosCID10','',.F.,.T.,.T.)//Não Obrigatório - String de tamanho máximo 4 - Poderá repetir no máximo 4 vezes 
				
				If TRB->TRB_TIPOEV == '2'
					cTmpXml += ATagXML(8,'ans:tipoAtendimento',IIF(Empty(TRB->TRB_TIPATE) .OR. TRB->TRB_TIPATE $ '00#12' ,'13',TRB->TRB_TIPATE),.T.,.T.,.T.)//Não Obrigatório - Possibilidade de resultados conforme tabela 4 */
				EndIf
				
				If TRB->TRB_TIPOEV == '3'
					cTmpXml += ATagXML(8,'ans:tipoFaturamento',IIF(Empty(TRB->TRB_TIPFAT),'4',TRB->TRB_TIPFAT),.T.,.T.,.T.)//Não Obrigatório - 	Versão 3.0 em diante: 1 para Parcial ou 2- Final ou 3- Complementar ou 4- Total ou (F ou P - final ou parcial da versão 1) ou (T ou P - total ou parcial da versão 2)
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				//³ Varre os procedimentos da guia
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				BD6->( DbSetOrder(1) )//BD6_FILIAL + BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO + BD6_ORIMOV + BD6_SEQUEN + BD6_CODPAD + BD6_CODPRO
				BD6->(MsSeek(xFilial("BD6")+TRB->(TRB_CODOPE+TRB_CODLDP+TRB_CODPEG+TRB_NUMERO+TRB_ORIMOV)))
				nQtd 	 := 0
				nVrProc  := 0
				nVrMater := 0
				nVrMedic := 0
				nVrTaxas := 0
				nVrDiar  := 0
				nVrGases := 0
				nVrOPM   := 0
				nVrInf   := 0
				nVrTot   := 0
				nVrGlo   := 0 
				nVrCalc  := 0
				nVrTabP  := 0 
				nDiaAcomp:= 0
				nDiaUTI  := 0
				aProcedimento := {}
				cTextPro:=""
				While ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == ;
										xFilial("BD6")+TRB->(TRB_CODOPE+TRB_CODLDP+TRB_CODPEG+TRB_NUMERO+TRB_ORIMOV)
										
					// Quantidade Total Procedimento
					nQtd += BD6-> BD6_QTDPRO
					
					// Valor Informado
					nVrInf  += BD6->BD6_VLRBPR //BD6->BD6_VLRAPR * nQtd
					
					//Valor Total Pago
					nVrTot  += BD6->BD6_VLRPAG
									
					//Reduzir Valor Glosa e Valor Coparticipação
					If BD6->BD6_PAGRDA == "1" .And. BD6->BD6_VLRPF > 0 .And. BD6->BD6_VLRGLO > 0;
						.And. BD6->BD6_VLRMAN <> BD6->BD6_VLRGLO
						If BD6->BD6_VLRGLO < BD6->BD6_VLRPF
							//Valor Glosa
							nVrGlo  += 0
							//Valor Processado                                                                      
							nVrCalc  += (BD6->BD6_VLRMAN - BD6->BD6_VLRGLO)
						Else
							//Valor Glosa
							nVrGlo  += BD6->BD6_VLRGLO - BD6->BD6_VLRPF
							//Valor Processado                                                                      
							If BD6->BD6_VLRMAN > BD6->BD6_VLRPF                                    
							nVrCalc  += (BD6->BD6_VLRMAN - BD6->BD6_VLRPF) 
							EndIf 
						Endif						                                                                       
					Else
						//Valor Glosa
						nVrGlo  += BD6->BD6_VLRGLO
						
						//Valor Processado                                                                      
						nVrCalc  += BD6->BD6_VLRMAN     
					Endif 
														
					//Valor Total Pago
					If BD6->BD6_VLRPAG < BD6->BD6_VLRGLO
						nVrTot  += 0
						If BD6->BD6_VLRPAG > 0
							nVrGlo	 += BD6->BD6_VLRPAG
						Else
							nVrGlo += 0
						EndIF
					Else
						nVrTot  += BD6->BD6_VLRPAG
					Endif
														
					BR8->(dbSetOrder(1))
					BR8->(dbSeek(xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO)))
					
					cCodPad := Alltrim(BR8->BR8_CODPAD)
					cCodPro := Alltrim(BR8->BR8_CODPSA)
					
					lAchou  := .F.
					lPacote := .F.
					aPacote := {}
					aRetTiss:= {}
					
					aRetTiss:= PLRETISS(cCodPad,cCodPro)
					lAchou := aRetTiss[1]
					
					If lAchou
						cCodPad := aRetTiss[2]
						cCodPro := aRetTiss[3]
						
						// Verifica se é pacote
						If Alltrim(cCodPad) $ "98,90"
							B43->(dbSetOrder(1))//B43_FILIAL, B43_CODOPE, B43_CODLDP, B43_CODPEG, B43_NUMERO, B43_ORIMOV, B43_SEQUEN, R_E_C_N_O_, D_E_L_E_T_
							If B43->(dbSeek(BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))  
								While !B43->(Eof()) .And. B43->(B43_FILIAL+B43_CODOPE+B43_CODLDP+B43_CODPEG+B43_NUMERO+B43_ORIMOV+B43_SEQUEN);
				   						= BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
									aRetTiss:= PLRETISS(B43->B43_CODPAD,B43->B43_CODPRO) 
									If PLRETPAC("64",aRetTiss[3])
										Aadd(aPacote,{aRetTiss[2],aRetTiss[3]})
								Endif
									B43->(dbSkip())
							End 
								If Len(aPacote) > 0
									lPacote := .T.
						Endif	
							Endif
						Endif
						
					Endif	
					
					If !lAchou
						cTextPro+= STR0023 /*"Tabela ["*/+Alltrim(BR8->BR8_CODPAD)+ STR0024 /*"] Procedimento ["*/+Alltrim(BR8->BR8_CODPSA)+ STR0025 /*"] não encontrado no Depara das tabelas TUSS. Por favor Verificar"*/+ CRLF
					Endif
					
					//Valor Tabela Propria
					If Alltrim(cCodPad) == "00"
						nVrTabP  += IIF(BD6->BD6_VLRPAG >0,BD6->BD6_VLRPAG,BD6->BD6_VLRMAN)    
					Endif
					
					Aadd(aProcedimento,{Alltrim(cCodPad),Alltrim(cCodPro),BD6-> BD6_QTDPRO,IIF(BD6->BD6_VLRPAG>0,BD6->BD6_VLRPAG,0),BD6->BD6_VLRBPR,lPacote,aPacote,BD6->BD6_BLOPAG})					
					
					Do Case
						Case BR8->BR8_TPPROC == "0" // Procedimento
							nVrProc  += IIF(BD6->BD6_VLRPAG>0,BD6->BD6_VLRPAG,0)
						Case BR8->BR8_TPPROC == "1" // Material
							nVrMater += IIF(BD6->BD6_VLRPAG>0,BD6->BD6_VLRPAG,0)
						Case BR8->BR8_TPPROC == "2" // Medicamento
							nVrMedic += IIF(BD6->BD6_VLRPAG>0,BD6->BD6_VLRPAG,0)
						Case BR8->BR8_TPPROC == "3" // Taxas
							nVrTaxas += IIF(BD6->BD6_VLRPAG>0,BD6->BD6_VLRPAG,0)
						Case BR8->BR8_TPPROC == "4" // Diarias
							nVrDiar  += IIF(BD6->BD6_VLRPAG>0,BD6->BD6_VLRPAG,0)
							If !Empty(BR8->BR8_TIPDIA)
								If BR8->BR8_TIPDIA == "1" // Diaria Acompanhante
									nDiaAcomp ++
								Else // Diaria UTI
									nDiaUTI ++
								Endif 
							Endif
						Case BR8->BR8_TPPROC == "7" // Gases Medicinais
							//nVrGases += BD6->BD6_VLRPAG
							nVrMater += IIF(BD6->BD6_VLRPAG>0,BD6->BD6_VLRPAG,0)
						Case BR8->BR8_TPPROC == "5" // OPM (Orteses, Proteses e Materiais Especiais)
				     		nVrOPM += IIF(BD6->BD6_VLRPAG>0,BD6->BD6_VLRPAG,0)
				     EndCase
				
					BD6->(dbSkip()) 	
				Enddo
				If TRB->TRB_ALIAS == "BE4" // Somente Internação
					cTmpXml += ATagXML(8,'ans:diariasAcompanhante',Alltrim(Str(nDiaAcomp)),.T.,.T.,.T.,.F.)//Não Obrigatório - Número com quantidade máxima de dígitos de 3
					cTmpXml += ATagXML(8,'ans:diariasUTI',Alltrim(Str(nDiaUTI)),.T.,.T.,.T.,.F.)//Não Obrigatório - Número com quantidade máxima de dígitos de 3
				Endif
				
				If TRB->TRB_TIPOEV $ '2#3'
					cTmpXml += ATagXML(8,'ans:motivoSaida',IIF(Empty(TRB->TRB_TIPSAI),'11',AllTrim(TRB->TRB_TIPSAI)),.T.,.T.,.T.)//Não Obrigatório - String de tamanho máximo de 2
				EndIf
				
				cTmpXml += ATagXML(8,'ans:valoresGuia','',.T.,.F.,.T.)
				cTmpXml += ATagXML(10,'ans:valorTotalInformado',Alltrim(Str(noround(nVrInf,2))),.T.,.T.,.T.,.F.)//Número decimal com a definição de  10-2
				cTmpXml += ATagXML(10,'ans:valorProcessado',Alltrim(Str(noround(nVrCalc,2))),.T.,.T.,.T.,.F.)//Número decimal com a definição de  10-2
				cTmpXml += ATagXML(10,'ans:valorTotalPagoProcedimentos',Alltrim(Str(noround(nVrProc,2))),.T.,.T.,.T.,.F.)//Número decimal com a definição de  10-2
				cTmpXml += ATagXML(10,'ans:valorTotalDiarias',Alltrim(Str(noround(nVrDiar,2))),.T.,.T.,.T.,.F.)//Número decimal com a definição de  10-2
				cTmpXml += ATagXML(10,'ans:valorTotalTaxas',Alltrim(Str(noround(nVrTaxas,2))),.T.,.T.,.T.,.F.)//Número decimal com a definição de  10-2
				cTmpXml += ATagXML(10,'ans:valorTotalMateriais',Alltrim(Str(noround(nVrMater,2))),.T.,.T.,.T.,.F.)//Número decimal com a definição de  10-2
				cTmpXml += ATagXML(10,'ans:valorTotalOPME',Alltrim(Str(noround(nVrOPM,2))),.T.,.T.,.T.,.F.)//Número decimal com a definição de  10-2
				cTmpXml += ATagXML(10,'ans:valorTotalMedicamentos',Alltrim(Str(noround(nVrMedic,2))),.T.,.T.,.T.,.F.)//Número decimal com a definição de  10-2
				cTmpXml += ATagXML(10,'ans:valorGlosaGuia',Alltrim(Str(noround(nVrGlo,2))),.T.,.T.,.T.,.F.)//Número decimal com a definição de  10-2
				cTmpXml += ATagXML(10,'ans:valorPagoGuia',Alltrim(Str(noround(nVrTot,2))),.T.,.T.,.T.,.F.)//Número decimal com a definição de  10-2
				cTmpXml += ATagXML(10,'ans:valorPagoFornecedores',Alltrim(Str(0)),.T.,.T.,.T.,.F.)//Número decimal com a definição de  10-2
				cTmpXml += ATagXML(10,'ans:valorTotalTabelaPropria',Alltrim(Str(noround(nVrTabP,2))),.T.,.T.,.T.,.F.)//Número decimal com a definição de  10-2
				cTmpXml += ATagXML(8,'ans:valoresGuia','',.F.,.T.,.T.)
				
				If TRB->TRB_ALIAS == "BE4" .AND. TRB->TRB_NASVIV > 0
					cTmpXml += ATagXML(8,'ans:declaracaoNascido',cValToChar(TRB->TRB_NASVIV),.T.,.T.,.T.)//Não Obrigatório - String de tamanho máximo de 11 e poderá ocorrer no máximo 8 vezes
				EndIf
				
				If AllTrim(TRB->TRB_TIPSAI) $ "41#42#43#63#64#65#66#67" .AND. !Empty(TRB->TRB_NRDCOB)
					cTmpXml += ATagXML(8,'ans:declaracaoObito',TRB->TRB_NRDCOB,.T.,.T.,.T.)//Não Obrigatório - String de tamanho máximo de 11 e poderá ocorrer no máximo 8 vezes
				EndIf
				cTmpProc := ""
				nP       := 1
				nT       := 0   
				
				aConsolid:= {}//{CODGRU,VALOR}
				aIndivid := {}//mantem uma copia do aprocedimento	
				cCodGru:= ""

				For nI:= 1 To Len(aProcedimento)
					cCodGru:= PLRETGRU("64",Alltrim(aProcedimento[nI,2]))[1]
					If !Empty(cCodGru)
						iF ( nPos:= (aScan(aConsolid, {|x| x[9] == (cCodGru)}))) ==0
							aaDD(aConsolid,{aProcedimento[nI,1],aProcedimento[nI,2],aProcedimento[nI,3],aProcedimento[nI,4],aProcedimento[nI,5],aProcedimento[nI,6],aProcedimento[nI,7],aProcedimento[nI,8],cCodGru})
						Else
							aConsolid[nPos,1] := AllTrim(aProcedimento[nI,1])
							aConsolid[nPos,2] := AllTrim(aProcedimento[nI,2])
							aConsolid[nPos,3] += aProcedimento[nI,3]
							aConsolid[nPos,4] += aProcedimento[nI,4]
							aConsolid[nPos,5] += aProcedimento[nI,5]
							aConsolid[nPos,6] := aProcedimento[nI,6]
							aConsolid[nPos,7] := aProcedimento[nI,7]
							aConsolid[nPos,8] := aProcedimento[nI,8]
						EndIf																		
					Else
						aadd(aIndivid,aProcedimento[nI])					
					EndIf
				
				Next nI
				
				For nI:= 1 To Len(aIndivid)
					cTmpProc+= ATagXML(8,'ans:procedimentos','',.T.,.F.,.T.) 
					cTmpProc += ATagXML(10,'ans:identProcedimento','',.T.,.F.,.T.) 
					cTmpProc += ATagXML(12,'ans:codigoTabela',Alltrim(aIndivid[nI,1]),.T.,.T.,.T.)//Possibilidade de resultados conforme tabela 5 
					cTmpProc += ATagXML(12,'ans:Procedimento','',.T.,.F.,.T.) 
					cTmpProc += ATagXML(14,'ans:codigoProcedimento',Alltrim(aIndivid[nI,2]),.T.,.T.,.T.)//String de tamanho máximo de 10
					cTmpProc += ATagXML(12,'ans:Procedimento','',.F.,.T.,.T.) 
					cTmpProc += ATagXML(10,'ans:identProcedimento','',.F.,.T.,.T.) 
					cTmpProc += ATagXML(10,'ans:quantidadeInformada',Alltrim(Str(aIndivid[nI,3])),.T.,.T.,.T.,.F.) //Não Obrigatório - Número decimal com a definição de  8-4
					cTmpProc += ATagXML(10,'ans:valorInformado',Alltrim(Str(noround(aIndivid[nI,5],2))),.T.,.T.,.T.,.F.) //Não Obrigatório - Número decimal com a definição de  8-4
					cTmpProc += ATagXML(10,'ans:quantidadePaga',IIF((aIndivid[nI,8] <> '1' .And. aIndivid[nI,4]>0),Alltrim(Str(noround(aIndivid[nI,3],2))),'0'),.T.,.T.,.T.,.F.) //Não Obrigatório - Número decimal com a definição de  8-4
					cTmpProc += ATagXML(10,'ans:valorPagoProc' ,IIF((aIndivid[nI,8] <> '1'),Alltrim(Str(noround(aIndivid[nI,4],2))),'0'),.T.,.T.,.T.,.F.) //Não Obrigatório - Número decimal com a definição de  8-4
					cTmpProc += ATagXML(10,'ans:valorPagoFornecedor',Alltrim(Str(0)),.T.,.T.,.T.,.F.) //Não Obrigatório - Número decimal com a definição de  8-4
					If aIndivid[nI,6]
						For nJ:= 1 to Len(aIndivid[nI,7])
							cTmpProc += ATagXML(10,'ans:detalhePacote','',.T.,.F.,.T.) //Não Obrigatório e pode ocorrer quantas vezes que for necessário
							cTmpProc += ATagXML(12,'ans:codigoTabela',Alltrim(aIndivid[nI,7,nJ,1]),.T.,.T.,.T.) //Possibilidade de resultados conforme tabela 5
							cTmpProc += ATagXML(12,'ans:codigoProcedimento',Alltrim(aIndivid[nI,7,nJ,2]),.T.,.T.,.T.) //String de tamanho máximo de 10
							cTmpProc += ATagXML(12,'ans:quantidade',Alltrim(Str(noround(aIndivid[nI,3],2))),.T.,.T.,.T.,.F.)//Número decimal com a definição de  8-4
							cTmpProc += ATagXML(10,'ans:detalhePacote','',.F.,.T.,.T.) //Não Obrigatório e pode ocorrer quantas vezes que for necessário
				Next
					Endif				
					cTmpProc += ATagXML(8,'ans:procedimentos','',.F.,.T.,.T.)
					If nP <= 1000
						nP ++
						If nI <= 1000
							cTmpXml += cTmpProc
							cTmpProc := ""
						Endif 
					Else
						nP:= 1 
						nT++
						&("cTMP"+Alltrim(Str(nT))) := cTmpProc
						cTmpProc := ""
					Endif	
				Next nI
				For nI:= 1 To Len(aConsolid)
					cTmpProc+= ATagXML(8,'ans:procedimentos','',.T.,.F.,.T.) 
					cTmpProc += ATagXML(10,'ans:identProcedimento','',.T.,.F.,.T.) 
					cTmpProc += ATagXML(12,'ans:codigoTabela',Alltrim(aConsolid[nI,1]),.T.,.T.,.T.)//Possibilidade de resultados conforme tabela 5 
					cTmpProc += ATagXML(12,'ans:Procedimento','',.T.,.F.,.T.) 
					cTmpProc += ATagXML(14,'ans:grupoProcedimento',aConsolid[nI,9],.T.,.T.,.T.) // Escolher Grupo ou codigo - String de tamanho máximo de 3
					cTmpProc += ATagXML(12,'ans:Procedimento','',.F.,.T.,.T.) 
					cTmpProc += ATagXML(10,'ans:identProcedimento','',.F.,.T.,.T.) 
					cTmpProc += ATagXML(10,'ans:quantidadeInformada',Alltrim(Str(aConsolid[nI,3])),.T.,.T.,.T.,.F.) //Não Obrigatório - Número decimal com a definição de  8-4
					cTmpProc += ATagXML(10,'ans:valorInformado',Alltrim(Str(noround(aConsolid[nI,5],2))),.T.,.T.,.T.,.F.) //Não Obrigatório - Número decimal com a definição de  8-4
					cTmpProc += ATagXML(10,'ans:quantidadePaga',IIF((aConsolid[nI,8] <> '1' .And. aConsolid[nI,4]>0),Alltrim(Str(noround(aConsolid[nI,3],2))),'0'),.T.,.T.,.T.,.F.) //Não Obrigatório - Número decimal com a definição de  8-4
					cTmpProc += ATagXML(10,'ans:valorPagoProc' ,IIF((aConsolid[nI,8] <> '1'),Alltrim(Str(noround(aConsolid[nI,4],2))),'0'),.T.,.T.,.T.,.F.) //Não Obrigatório - Número decimal com a definição de  8-4
					cTmpProc += ATagXML(10,'ans:valorPagoFornecedor',Alltrim(Str(0)),.T.,.T.,.T.,.F.) //Não Obrigatório - Número decimal com a definição de  8-4
					If aConsolid[nI,6]
						For nJ:= 1 to Len(aConsolid[nI,7])
							cTmpProc += ATagXML(10,'ans:detalhePacote','',.T.,.F.,.T.) //Não Obrigatório e pode ocorrer quantas vezes que for necessário
							cTmpProc += ATagXML(12,'ans:codigoTabela',Alltrim(aConsolid[nI,7,nJ,1]),.T.,.T.,.T.) //Possibilidade de resultados conforme tabela 5
							cTmpProc += ATagXML(12,'ans:codigoProcedimento',Alltrim(aConsolid[nI,7,nJ,2]),.T.,.T.,.T.) //String de tamanho máximo de 10
							cTmpProc += ATagXML(12,'ans:quantidade',Alltrim(Str(noround(aConsolid[nI,3],2))),.T.,.T.,.T.,.F.)//Número decimal com a definição de  8-4
							cTmpProc += ATagXML(10,'ans:detalhePacote','',.F.,.T.,.T.) //Não Obrigatório e pode ocorrer quantas vezes que for necessário
						Next
					Endif				
					cTmpProc += ATagXML(8,'ans:procedimentos','',.F.,.T.,.T.)
					If nP <= 1000
						nP ++
						If nI <= 1000
							cTmpXml += cTmpProc
							cTmpProc := ""
						Endif 
					Else
						nP:= 1 
						nT++
						&("cTMP"+Alltrim(Str(nT))) := cTmpProc
						cTmpProc := ""
					Endif	
				Next nI						
				If !Empty(cTmpProc)
					nT++
					&("cTMP"+Alltrim(Str(nT))) := cTmpProc
					cTmpProc := ""
				Endif
		   		
		   		//cTmpXml += ATagXML(6,'ans:guiaMonitoramento','',.F.,.T.,.T.) 
		  					
				// Valida cada Registro para Montar LOG por Registro
				// Solicitacao Adalberto e Cliente Vale Sinos
				// Cria um xml do registro para validar com XSD
				cArqValid := "VALIDAREGISTRO.XTE"
			    nValidXml := Fcreate(lower(cDirEnv+cArqValid)) 
				cValidXML := cCabecXML
			
				If nValidXml > 0				
					cValidXML += cTmpXml
					FWrite(nValidXml,cValidXml)
					// Trata se o procedimento for maior que 1000
					If nT > 0
						For ni:= 1 To nT
							FWrite(nValidXml,&("cTMP"+Alltrim(Str(ni))))
						Next
					Endif
					cValidXml := ATagXML(6,'ans:guiaMonitoramento','',.F.,.T.,.T.) 
					cValidXml += ATagXML(4,'ans:operadoraParaANS','',.F.,.T.,.T.) 
				    cValidXml += ATagXML(2,'ans:Mensagem','',.F.,.T.,.T.) 
				  	cValidXml += ATagXML(2,'ans:epilogo','',.T.,.F.,.T.) 
				  	cValidXml += ATagXML(4,'ans:hash','',.T.,.T.,.T.)
				 	cValidXml += ATagXML(2,'ans:epilogo','',.F.,.T.,.T.)
				   	cValidXml += ATagXML(0,'ans:mensagemEnvioANS','',.F.,.T.,.T.)
					FWrite(nValidXml,cValidXml)
					FClose(nValidXml)  
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Realiza a validação da estrutura do XML Retorno com o XSD				 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If (!XmlFVldSch(cDirEnv+cArqValid,cDirSchema+cTISSMoni, @cErro,@cAviso))
						cTexto += "***********************************************************"+ CRLF
						cTexto += STR0026 /*"************ Divergencia Validação XML com XSD ************"*/+ CRLF 
						
						//Montando array para o relatório
						If Ascan(aDadosX, cArqLocal) == 0
							Aadd(aDadosX, cArqLocal)  //Nome do arquivo ^^
						EndIF						
						Aadd(aPreDadX, Year(dDataBase)) 					//Ano ^^
						aadd(aPreDadX, CMONTH(dDataBase)) 				//mês ^^
						Aadd(aPreDadX, TRB->TRB_TIPGUI) 						//Tipo da guia ^^
						Aadd(aPreDadX, TRB->TRB_DESGUI) 						//Descrição Guia ^^	
						Aadd(aPreDadX, IIF(Empty(AllTrim(TRB->TRB_GUIPRE)), "0000000000000000", TRB->TRB_GUIPRE)) // Guia prestador
						Aadd(aPreDadX, TRB->TRB_CODPEG + TRB->TRB_NUMERO)	//num Peg + num guia operadora ^^
						Aadd(aPreDadX, TRB->TRB_CODRDA) // código RDA ^^
						Aadd(aPreDadX, TRB->TRB_NOMRDA) 	// Nome RDA ^^
						Aadd(aPreDadX, Alltrim(Str(TRB->TRB_RECNO)) ) 	//Recno ^^
						Aadd(aPreDadX, Separa(AllTrim(cErro),"Element '{")) 									//Tag ^^ + Descrição ^^ + Valor ^^
						
						Aadd(adadosX, aPreDadX)
						
						aPreDadX := {}
						
						cTexto += "Recno :"+Alltrim(Str(TRB->TRB_RECNO))+ CRLF
						cTexto += STR0027 /*"Chave :"*/+TRB->(TRB_CODOPE+TRB_CODLDP+TRB_CODPEG+TRB_NUMERO+TRB_ORIMOV)+ CRLF
						cTexto += STR0028 /*"Descricao Chave : "*/+TRB->TRB_ALIAS+"_CODOPE + "+TRB->TRB_ALIAS+"_CODLDP + "+TRB->TRB_ALIAS+"_CODPEG + "+TRB->TRB_ALIAS+"_NUMERO + "+TRB->TRB_ALIAS+"_ORIMOV" + CRLF
						cTexto += CRLF
						cTexto += cErro + CRLF + cAviso + CRLF 
						
						If !Empty(cTextPro)
							cTexto += CRLF
							cTexto += cTextPro + CRLF 
						Endif
						cTexto += CRLF
						
						// Escreve no Arquivo e inicializa a variavel para evitar over flow.
						FWrite(nTmpErro,cTexto)
						cTexto := ""
						cTExtoPro := ""
						If !lErro
							lErro := .T.
						Endif
					Else
						If !Empty(cTextPro)
						    cTexto += "***********************************************************"+ CRLF
							cTexto += STR0026 /*"************ Divergencia Validação XML com XSD ************"*/+ CRLF 
	
							//Montando array para o relatório
							If Ascan(aDadosX, cArqLocal) == 0
								Aadd(aDadosX, cArqLocal)  //Nome do arquivo ^^
							EndIF						
							Aadd(aPreDadX, Year(dDataBase)) 					//Ano ^^
							aadd(aPreDadX, CMONTH(dDataBase)) 				//mês ^^
							Aadd(aPreDadX, TRB->TRB_TIPGUI) 						//Tipo da guia ^^
							Aadd(aPreDadX, TRB->TRB_DESGUI) 						//Descrição Guia ^^	
							Aadd(aPreDadX, IIF(Empty(AllTrim(TRB->TRB_GUIPRE)), "0000000000000000", TRB->TRB_GUIPRE)) // Guia prestador
							Aadd(aPreDadX, TRB->TRB_CODPEG + TRB->TRB_NUMERO)	//num Peg + num guia operadora ^^
							Aadd(aPreDadX, TRB->TRB_CODRDA) // código RDA ^^
							Aadd(aPreDadX, TRB->TRB_NOMRDA) 	// Nome RDA ^^
							Aadd(aPreDadX, Alltrim(Str(TRB->TRB_RECNO)) ) 	//Recno ^^
							Aadd(aPreDadX, Separa(AllTrim(cErro),"Element '{")) 									//Tag ^^ + Descrição ^^ + Valor ^^
							
							Aadd(adadosX, aPreDadX)
							
							aPreDadX := {}

							cTexto += "Recno :"+Alltrim(Str(TRB->TRB_RECNO))+ CRLF
							cTexto += STR0027 /*"Chave :"*/+TRB->(TRB_CODOPE+TRB_CODLDP+TRB_CODPEG+TRB_NUMERO+TRB_ORIMOV)+ CRLF
							cTexto += STR0028 /*"Descricao Chave : "*/+TRB->TRB_ALIAS+"_CODOPE + "+TRB->TRB_ALIAS+"_CODLDP + "+TRB->TRB_ALIAS+"_CODPEG + "+TRB->TRB_ALIAS+"_NUMERO + "+TRB->TRB_ALIAS+"_ORIMOV" + CRLF
							cTexto += CRLF
							cTexto += cTextPro + CRLF 
							cTexto += CRLF
							// Escreve no Arquivo e inicializa a variavel para evitar over flow.
							FWrite(nTmpErro,cTexto)
							cTexto := ""
							cTExtoPro := ""
							If !lErro
								lErro := .T.
							Endif
					    Endif
					Endif
									
					If File(lower(cDirEnv+cArqValid))
						If fErase(lower(cDirEnv+cArqValid)) <> 0
							MsgInfo(STR0029) //"Nao foi possivel excluir o arquivo...!!!"
						EndIf
					EndIf 
				Endif
					
		  		If !lErro
			  		nContGuia ++			  	
			  		//Atualiza Registros
					(TRB->TRB_ALIAS)->(DbGoTo(TRB->TRB_RECNO))
					(TRB->TRB_ALIAS)->(RecLock(TRB->TRB_ALIAS, .F. )) 
					If _nExclusao ==2
						&(TRB->TRB_ALIAS+"->"+TRB->TRB_ALIAS+"_LOTMOE") := cNumLote
					Else
					If &(TRB->TRB_ALIAS+"->"+TRB->TRB_ALIAS+"_FASE") == "3"  // Pronta
						&(TRB->TRB_ALIAS+"->"+TRB->TRB_ALIAS+"_LOTMOP") := cNumLote
					Else
						&(TRB->TRB_ALIAS+"->"+TRB->TRB_ALIAS+"_LOTMOF") := cNumLote
					Endif
					Endif
					(TRB->TRB_ALIAS)->(MsUnlock())  
					If nContGuia == 1
						cTmpXml := cCabecXML+cTmpXML
					Endif
					// Escreve no Arquivo 
					FWrite(nTmpXml,cTmpXml)
					If nT > 0
						For ni:= 1 To nT
							FWrite(nTmpXml,&("cTMP"+Alltrim(Str(ni))))
						Next
					Endif
					cTmpXml := ATagXML(6,'ans:guiaMonitoramento','',.F.,.T.,.T.) 	
					// Escreve no Arquivo 
					FWrite(nTmpXml,cTmpXml)
					Fwrite(nNmHash,_cHashCtd)
					nContGuia ++
	  			Else
	  				nContErr++		
			    Endif
			    
			    If nContGuia > 1
			    	_cHashCtd	:= ""
			    Else 
			    	// Recebe conteudo cabeçalho
			    	_cHashCtd	:= _cHashCab
			    Endif
			    
			    //inicializa a variavel para evitar over flow.
			    cTmpXml 	:= ""
			    _cHashCtd	:= ""
			    lErro		:= .F.
			    nT       	:= 0
			                                                      
				TRB->(DbSkip())
			EndDo
		    
		    If nContGuia > 1
			    cTmpXml += ATagXML(4,'ans:operadoraParaANS','',.F.,.T.,.T.) 
			    cTmpXml += ATagXML(2,'ans:Mensagem','',.F.,.T.,.T.) 
			  	cTmpXml += ATagXML(2,'ans:epilogo','',.T.,.F.,.T.) 
			  	  
			  	FClose(nNmHash)
			  	cHash := MonitHash(lower(cDirEnv+cNmHash),.F.) // Efetuo o calculo do hash
				
				cTmpXml += ATagXML(4,'ans:hash',Upper(cHash),.T.,.T.,.F.)//Tipo string, de tamanho fixo de 32
		 		cTmpXml += ATagXML(2,'ans:epilogo','',.F.,.T.,.T.)
		   		cTmpXml += ATagXML(0,'ans:mensagemEnvioANS','',.F.,.T.,.T.)
		    	FWrite(nTmpXml,cTmpXml)
			Else
				lRet := .F.
			  	FClose(nNmHash)
			Endif
			FErase(lower(cDirEnv+cNmHash))
			FClose(nTmpXml)
			FClose(nTmpErro)
			
			If nContErr > 0 
				cTexMsg := STR0030 /*"Verificar LOG"*/ + CRLF
				cTexMsg += STR0031 /*"Foram identificadas "*/+Alltrim(Str(nContErr))+ STR0032 /*" divergências "*/ + CRLF
				cTexMsg += STR0033 /*"LOG gravado em :"*/+cDirErr+cArqErro + CRLF
				MsgInfo(cTexMsg)
			Else
				If File(lower(cDirErr+cArqErro))
					If fErase(lower(cDirErr+cArqErro)) <> 0
						MsgInfo(STR0029) //"Nao foi possivel excluir o arquivo...!!!"
					EndIf
				EndIf
			Endif
						
			If lRet .And. !(BZ3->(DbSeek(xFilial('BZ3')+cNumLote)))
				BZ3->(RecLock("BZ3", .T. ))
				BZ3->BZ3_FILIAL := xFilial('BZ3')
				BZ3->BZ3_STATUS := "1"
				If BZ3->(FieldPos("BZ3_TIPARQ"))>0 
					BZ3->BZ3_TIPARQ := IIF(_nExclusao ==2,"3","1") 
				Endif
				BZ3->BZ3_CODINT := PlsIntPad()
				BZ3->BZ3_NOMARQ := cNumLote
				BZ3->BZ3_PROCRE := "0"
				BZ3->BZ3_NUMCRI := 0
				BZ3->BZ3_SEQUEN := cSeqBZ3
				BZ3->BZ3_DATAMV := dDataBase
				BZ3->BZ3_CODUSR := cUserName //USRFULLNAME(RETCODUSR()) // RetUserName()
				BZ3->(MsUnlock())			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				//³ Grava no Banco de Conhecimento
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				PLSINCONH(cDirEnv+cArqLocal, "BZ3", xFilial("BZ3") + cNumLote) 
			Else
				MsgInfo(STR0034 /*"Não foi possível gerar o arquivo xml "*/ + cArqLocal)
				lRet:= .F.
			Endif
		Else 
			MsgInfo(STR0034 /*"Não foi possível gerar o arquivo xml "*/ + cArqLocal)
			lRet:= .F.
		EndIf
	EndDo
Endif

If lRet 
	If nContErr > 0
		MsgInfo( STR0035 ) //'Arquivo(s) XML Monitoramento gerado(s) com os registros validos. Verifique no Log os registros com erro não gerado!' 
	Else
		MsgInfo( STR0036 ) //'Arquivo(s) XML Monitoramento gerado(s) com sucesso!' 
	Endif
Endif	

If Len(aDadosX) > 0
	PLSATMONRL(aDadosX) //Chama relatório PDF
	PLSATMONEx(aDadosX) //Chama relatório XLS (excel)
EndIF

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ATagXML  º Autor ³ Microsiga          º Data ³  04/18/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Formata a TAG XML a ser escrita no arquivo                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAPLS                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
nSpc    = espaco para identar o arquivo
cTag    = nome da tab
cVal    = valor da tag
lIni    = abertura de tag
lFin    = fechamento de tag
lPerNul = permitido nulo na tag
lRetPto = retira caracteres especiais
*/
Static Function ATagXML(nSpc,cTag,cVal,lIni,lFin,lPerNul,lRetPto)
Local cRetTag := "" // Tag a ser gravada no arquivo texto
Default lRetPto := .T.

If !Empty(cVal) .Or. lPerNul

	If lIni // Inicializa a tag ?
		cRetTag += '<' + cTag + '>'
		cRetTag += Iif(lRetPto,RetPonto(cVal),cVal)
	EndIf

	If lFin // Finaliza a tag ?
		cRetTag += '</' + cTag + '>'
	EndIf

	If nNmHash > 0 // Escreve conteudo da tag no temporario pra calculo do hash
		_cHashCtd += Iif(lRetPto,RetPonto(cVal),cVal) 
	EndIf

	cRetTag := Space(nSpc) + cRetTag + CRLF // Identa o arquivo

EndIf

Return cRetTag

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MonitHash ºAutor  ³Microsiga           º Data ³  06/10/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao criada para calculo do hash do arquivo Monitoramento º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAPLS                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MonitHash(cHashFile,lCriaLog)
Local cRetHash    := "" // Hash calculado do arquivo SBX
Local cBuffer	  := "" // Buffer lido
Local cHashBuffer := "" // Buffer do hash calculado 
Local cFnHash     := "MD5File" // Definicao da função MD5File
Local nBytesRead  := 0 // Quantidade de bytes lidos no arquivo
Local nTamArq	  := 0 // Tamanho do arquivo em bytes
Local nFileHash	  := 0 // Arquivo de hash
Local aPatch      := {} // Conteudo do diretorio

IncProc(STR0037) //"Calculando hash do arquivo Monitoramento"    

aPatch := Directory(cHashFile,"F")

If Len(aPatch) > 0
	nTamArq := aPatch[1,2]/1048576

	If lCriaLog
		PlsLogFil(STR0038 /*"Atributos: "*/ + aPatch[1,5] + STR0039 /*" - Tamanho: "*/ + AllTrim(Str(aPatch[1,2])),cArqlog)
	EndIf

	If nTamArq > 0.9
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Utilizado a macro-execucao por solicitacao da tecnologia, para evitar    ³  
		//³ erro na funcao MD5File decorrente a utilizacao de binarios mais antigos  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cRetHash := &(cFnHash+"('"+cHashFile+"')")

		If lCriaLog
			PlsLogFil("MD5File: " + cRetHash,cArqlog)
		EndIf
	Else
		cBuffer   := Space(F_BLOCK)
		nFileHash := FOpen(lower(cHashFile), FO_READ)
		nTamArq   := aPatch[1,2]//Tamnho em bytes

		Do While nTamArq > 0
			nBytesRead := FRead(nFileHash, @cBuffer, F_BLOCK)
			nTamArq    -= nBytesRead
			cHashBuffer	+= cBuffer
		EndDo

		FClose(nFileHash)
		FErase(lower(cHashFile))
		cRetHash := MD5(cHashBuffer,2)

		If lCriaLog
			PlsLogFil("MD5: " + cRetHash,cArqlog)
		EndIf
	EndIf
Else
	MsgInfo(STR0040 /*"O arquivo "*/ + cHashFile + STR0041 /*" não foi encontrado ou não está acessível."*/ + CRLF + STR0042 /*"Hash do arquivo não pode ser calculado!"*/)
EndIf

Return cRetHash

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ RetPonto³ Autor ³ Tulio Cesar            ³ Data ³ 02.10.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Retina pontos e outros caracteres invalidos da expressao.  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RetPonto(cExp)
cExp := StrTran(cExp,"."," ")
cExp := StrTran(cExp,"´"," ")
cExp := StrTran(cExp,","," ")
cExp := StrTran(cExp,"("," ")
cExp := StrTran(cExp,")"," ")
cExp := StrTran(cExp,"/"," ")
cExp := StrTran(cExp,"\"," ")
cExp := StrTran(cExp,":"," ")
cExp := StrTran(cExp,"^"," ")
cExp := StrTran(cExp,"*"," ")
cExp := StrTran(cExp,"$"," ")
cExp := StrTran(cExp,"#"," ")
cExp := StrTran(cExp,"!"," ")
cExp := StrTran(cExp,"["," ")
cExp := StrTran(cExp,"]"," ")
cExp := StrTran(cExp,"?"," ")
cExp := StrTran(cExp,";"," ")
cExp := StrTran(cExp,"ç","c")
cExp := StrTran(cExp,"`"," ")
cExp := StrTran(cExp,Chr(166)," ")
cExp := StrTran(cExp,Chr(167)," ")
cExp := StrTran(cExp,"á","a")
cExp := StrTran(cExp,"ã","a")
cExp := StrTran(cExp,"à","a")
cExp := StrTran(cExp,"â","a")
cExp := StrTran(cExp,"é","e")
cExp := StrTran(cExp,"è","e")
cExp := StrTran(cExp,"ê","e")
cExp := StrTran(cExp,"í","i")
cExp := StrTran(cExp,"ì","i")
cExp := StrTran(cExp,"ó","o")
cExp := StrTran(cExp,"ò","o")
cExp := StrTran(cExp,"õ","o")
cExp := StrTran(cExp,"ô","o")
cExp := StrTran(cExp,"ú","u")
cExp := StrTran(cExp,"ù","u")
cExp := StrTran(cExp,"Á","A")
cExp := StrTran(cExp,"À","A")
cExp := StrTran(cExp,"Â","A")
cExp := StrTran(cExp,"Ã","A")
cExp := StrTran(cExp,"É","E")
cExp := StrTran(cExp,"È","E")
cExp := StrTran(cExp,"Ê","E")
cExp := StrTran(cExp,"Í","I")
cExp := StrTran(cExp,"Ì","I")
cExp := StrTran(cExp,"Ó","O")
cExp := StrTran(cExp,"Ò","O")
cExp := StrTran(cExp,"Õ","O")
cExp := StrTran(cExp,"Ô","O")
cExp := StrTran(cExp,"Ú","U")
cExp := StrTran(cExp,"Ç","C")
cExp := StrTran(cExp,"@"," ")
cExp := StrTran(cExp,"%"," ")
cExp := StrTran(cExp,"~"," ")
cExp := StrTran(cExp,"¨"," ")
cExp := StrTran(cExp,"{"," ")
cExp := StrTran(cExp,"}"," ")
cExp := StrTran(cExp,"+"," ")
cExp := StrTran(cExp,"="," ")
cExp := StrTran(cExp,"_"," ")
cExp := StrTran(cExp,"<"," ")
cExp := StrTran(cExp,">"," ")
cExp := StrTran(cExp,"&"," ")
cExp := StrTran(cExp,"|"," ")
Return(cExp)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ CriaBrowse³ Autor ³ Totvs			     ³ Data ³ 04.09.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Cria Browse Arquivo Temporario                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function CriaBrowse()
Local nOpca      := 0
Local oDlg
Local aButtons   := {}
Local aCpoBro	 := {{"TRB_MARCA"   ,, ""			," "},;
					{ "TRB_LEGEND"  ,, "Status Guia","@!"},; 
					{ "TRB_DESTIP"  ,, "Tipo Registro","@!"},; 
					{ "TRB_ANO"		,, "Ano"		,"@!"},;
					{ "TRB_MES"		,, "Mês"		,"@!"},; 
					{ "TRB_TIPGUI"	,, "Tipo Guia"	,"@!"},;
					{ "TRB_DESGUI"	,, "Descrição Guia","@!"},;
					{ "TRB_CODPEG"  ,, "Protocolo"	,"@!"},;
					{ "TRB_NUMERO"	,, "Numero Guia","@!"},; 
					{ "TRB_CODRDA"	,, "Código RDA"	,"@!"},;
					{ "TRB_NOMRDA"	,, "Nome RDA"	,"@!"},;
					{ "TRB_CODEMP"	,, "Cod. Empresa"	,"@!"},;
					{ "TRB_MATRIC"  ,, "Matricula"	,"@!"},;
					{ "TRB_TIPREG"  ,, "Tipo Usuario"	,"@!"},;
					{ "TRB_DIGITO"  ,, "Dígito"	,"@!"},;
					{ "TRB_NOMUSR"  ,, "Nome Usuário"	,"@!"}}
					
				
Private lInverte := .T.
Private cMark    := ""
Private oMark

If Empty(Alias())
	DbSelectArea("BCL")
Endif

cMark := GetMark() 

aCores := {}
aAdd(aCores,{"TRB_LEGEND = 'PRONTA'","BR_VERDE"	}) // Pronta
aAdd(aCores,{"TRB_LEGEND = 'FATURADA'","BR_VERMELHO"})// Faturada

aSize    := MsAdvSize(.T.)
aObjects := {}

aAdd( aObjects, { 100, 030, .T., .T.} )

aInfo  := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
aPObjs := MsObjSize( aInfo, aObjects, .T. )

DEFINE MSDIALOG oDlg TITLE "TISS XML" FROM aPObjs[1,1], aPObjs[1,2] To aPObjs[1,3], aPObjs[1,4] PIXEL 

	oMark := MsSelect():New("TRB","TRB_MARCA","",aCpoBro,@lInverte,@cMark,{aPObjs[1,1],oDlg:nLeft,oDlg:nBottom-50,oDlg:nRight-30},,,,,aCores)
	oMark:bMark := {| | Inverte(oMark)}
	oDlg:lMaximized := .T.

ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,{||nOpca:= 1,oDlg:End()},{||oDlg:End()},,@aButtons))

If nOpca == 1
	TRB->(DbGoTop())
	While TRB->(!EOF())
		//Apaga os arquivos que não serão exportados
		If !Empty(TRB->TRB_MARCA)    
			TRB->(RecLock("TRB", .F. ))
			TRB->(DbDelete())
			TRB->(MsUnLock())
		EndIf 
		TRB->(DbSkip())
	EndDo
EndIf                              

Return nOpca
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ Inverte   ³ Autor ³ Totvs			     ³ Data ³ 04.09.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Inverte a marcação                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function Inverte(oMark)

RecLock("TRB",.F.)
MSUNLOCK()
oMark:oBrowse:Refresh()

Return()
	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ CriaSX1   ³ Autor ³ Totvs			     ³ Data ³ 04.09.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Atualiza SX1                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function CriaSX1(cPerg)
Local aRegs := {}

AADD(aRegs,{cPerg,"01","Operadora ?  ","Operadora ?            ","Operator ?                    ","mv_ch1","C",04,00,00,"G","NaoVazio()                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","B89PLS","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"02","Ano Competência ?                    ","                 ","            ","mv_ch2","C",04,00,00,"G","NaoVazio()                                                  ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"03","Mês Competência ?                    ","               ","              ","mv_ch3","C",02,00,00,"G","NaoVazio() .And. PlsVldMes()                                ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"04","RDA De ?                      		","De RDA ?          ","From RDA ?   ","mv_ch4","C",06,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","BAUPLS","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"05","RDA Ate ?                     		","A DRA ?            ","To RDA ?    ","mv_ch5","C",06,00,00,"G","                                                           ","mv_par05       ","              ","               ","               ","ZZZZZZ                                                       ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","BAUPLS","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"06","Codigo Peg De ?        ","De codigo del PEG ?     ","From PEG code ?    ","mv_ch6","C",08,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"07","Codigo Peg Ate ?      ","A codigo del PEG ?     ","To PEG code ?        ","mv_ch7","C",08,00,00,"G","                                                            ","mv_par07       ","              ","               ","               ","ZZZZZZZZ                                                     ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"08","Mostra Tela Seleção?","Mostrar pantalla de sel?","Show Selection Screen?","mv_ch8","N",01,0,0,"C","","mv_par08","1-Não","","","","","2-Sim","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"09","Cons.Usu.Intercambio?","Usuário Intercambio?","Usuário Intercambio?","mv_ch9","N",01,0,0,"C","","mv_par09","1-Não","","","","","2-Sim","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"10","Somente Us.Inf.ANS?","Verificar Inf ANS?","Verificar Inf ANS?","mv_chA","N",01,0,0,"C","","mv_par10","1-Não","","","","","2-Sim","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"11","Enviar como Exclusão?","Enviar como Exclusão?","Enviar como Exclusão?","mv_chB","N",01,0,0,"C","","mv_par11","1-Não","","","","","2-Sim","","","","","","","","","","","","","","","","","","","",""})

PlsVldPerg( aRegs )

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} PLSATMONRL
Relatório do LOG
@author Oscar Zanin
@since 21/12/2015
@version P12
/*/
//-------------------------------------------------------------------
Function PLSATMONRL(aDados)

Local oReport  := NIL
Local nJ		 := 2
Local nL		 := 1
Local nAltura	 := 0
Local nPos1	 := 1
Local nPos2	 := 1

//Nome do arquivo que será gerado
Local cNomArq  := STR0043 /*"Erros_monitoramento_"*/+AllTrim(Str(Day(Date()))) + "_" + Alltrim(Str(month(date()))) + "_" + ( Alltrim(Str(Year(date()))) ) + "_" +;
                     Left(Time(),2) + "_" + Substr(Time(),4,2) + "_" + Right(Time(),2) 

//Local onde o arquivo será gerado
Local cDirArq	 := '/web/PP/imagens-pls/relatorios/'
 
//Os objetos abaixo definem a fonte a ser utilizada, os parâmetros são:
//cName = nome da fonte a ser utilizada				- Caractere
//os parametros uParX não são utilizados				- Nil, ou não utilizar
//lBold = define se o texto será em Negrito			- Lógico
//lUnderline = define se o texto será Sublinhado		- Lógico
//lItalic = define se o texto será em Itálico			- Lógico

//TFont(): New ( [ cName], [ uPar2], [ nHeight], [ uPar4], [ lBold], [ uPar6], [ uPar7], [ uPar8], [ uPar9], [ lUnderline], [ lItalic] ) --> oObjeto
Local oFnt10N 	:= TFont():New("Arial",,10,.T.,.f., , , , .F., .f.)
Local oFnt14N		:= TFont():New("Arial",,18,.T.,.t., , , , .t., .f.)
Local oFnt10C 	:= TFont():New("Arial",,10,.F.,.f., , , , .F., .f.)
Local oFnt6C		:= TFont():new("Arial",, 6,.F.,.F., , , , .F., .F.)

//o Objeto oReport é o objeto do próprio relatório
//Principais parâmetros:
//cFilePrintert = nome do arquivo que será gerado (sem a extensão)						- Caractere
//nDevice = dispositivo padrão da impressão, IMP_PDF gera o arquivo em .pdf			- Numérico
//cPathInServer = Local (no servidor) onde serão armazenados os arquivos gerados		- Caractere

//FWMsPrinter(): New ( < cFilePrintert >, [ nDevice], [ lAdjustToLegacy], [ cPathInServer], [ lDisabeSetup ], [ lTReport], [ @oPrintSetup], [ cPrinter], [ lServer], [ lPDFAsPNG], [ lRaw], [ lViewPDF], [ nQtdCopy] ) 
oReport := FWMSPrinter():new(cNomArq /*cFilePrintert*/, IMP_PDF /*nDevice*/, .F. /*lAdjustToLegacy*/ ,cDirArq /*cPathInServer*/ , .F. /*lDisabeSetup*/, /*lTReport*/, /*oPrintSetup*/, /*cPrinter*/, .T. /*lServer*/, /*lPDFAsPNG*/, /*lRaw*/, /*!lPortal*/ .T. /*lViewPDF*/, /*nQtdCopy*/) 

oReport:StartPage() //Inicia página
oReport:setResolution(72)
oReport:setLandScape() //Define orientação da página
oReport:SetPaperSize(9) //define tipo de papel para impressão
oReport:setMargin(35,15,05,05)

//O método Say põe a informação dentro da página, cada Say gera uma linha
//Os parâmetros são:
//1º - Posição vertical do texto, sendo Zero o Topo				- Numérico
//2º - Posição horizontal do texto, sendo Zero a Esquerda		- Numérico
//3º - O texto a ser apresentado									- Caractere
//4º - O objeto que define a fonte que o texto será gerado		- Objeto
//say( 1º, 2º, 3º, 4º)

//FWMsPrinter(): Say ( < nRow>, < nCol>, < cText>, [ oFont], [ nWidth], [ nClrText], [ nAngle] )
nAltura += 60
//oReport:say(nAltura, 20, aDados[1]+" - " + aDados[2] + ", " + aDados[3], oFnt10N) //, /*oFont*/, /*nWidth*/, /*nHeigth*/, /*nClrText*/, 2, 0/*nAlignVert*/)
oReport:say(nAltura, 350, STR0044 /*"Relatório de Insconsistências do Monitoramento"*/, oFnt10N)

nAltura += 30
oReport:say(nAltura, 370, STR0045 /*"Arquivo: "*/ + aDados[1], oFnt10N)

nAltura += 20
oReport:line(nAltura, 20, nAltura, 780, 4)

nAltura += 10
oReport:say(nAltura, 20, STR0046 /*"Ano  Mês  Tipo       Descrição                    Número Guia  Número Guia   RDA     Nome                   Número  Elemento XML                               Inconsistência  "*/, oFnt10N)
							
nAltura += 10
oReport:say(nAltura, 20, STR0047 /*"                 Guia                                            Prestador        Operadora                                               Controle                                                                                                 "*/, oFnt10N)
							
nAltura += 10
oReport:line(nAltura, 20, nAltura, 780, 4)

For nJ := 2 To Len(aDados)
	
	For nL := 2 TO Len(aDados[nJ][10])
	nAltura += 15
	nPos1 := At( '}', aDados[nJ][10][nL]) + 1
	nPos2 := At( "'", aDados[nJ][10][nL])
		oReport:say(nAltura, 20, Alltrim(Str(aDados[nJ][1])) + "  " + aDados[nJ][2] +; //, oFnt10N) //+;
								 "  " + aDados[nJ][3] + "  " +;
								 aDados[nJ][4] + SPACE(TamSX3("BCL_DESCRI")[1] - Len(AllTrim(aDados[nJ][4]))) +;
								 aDados[nJ][5] + SPACE(TamSX3("BD5_NUMIMP")[1] - Len(AllTrim(aDados[nJ][5]))) +;
								 aDados[nJ][6] + "  " +;
								 aDados[nJ][7] + "  " +;
								 aDados[nJ][8] + "  " + aDados[nJ][9] + "  " +;
								 substr(aDados[nJ][10][nL], nPos1, nPos2 - nPos1) + ;
								 IIF(Len(AllTrim(substr(aDados[nJ][10][nL], nPos1, nPos2 - nPos1))) >= 25, " ", SPACE((25 - Len(substr(aDados[nJ][10][nL], nPos1, nPos2 - nPos1)) + 1))) + ;
								 SubStr(aDados[nJ][10][nL], nPos2 + 2), oFnt6C)								 
	Next
Next

oReport:EndPage() //Finaliza página

oReport:Print() //Cria impressão

Return .T.


//-------------------------------------------------------------------
/*/{Protheus.doc} PLSATMONEx
Relatório do LOG - Excel
@author Oscar Zanin
@since 22/12/2015
@version P12
/*/
//-------------------------------------------------------------------
Function PLSATMONEx(aDados)

Local oExcel := FWMSEXCEL():New()
Local nI	:= 1
Local nJ	:= 1
Local nPos1 := 1
Local nPos2 := 1

Local cNomArq  := STR0043 /*"Erros_monitoramento_"*/+AllTrim(Str(Day(Date()))) + "_" + Alltrim(Str(month(date()))) + "_" + ( Alltrim(Str(Year(date()))) ) + "_" +;
                     Left(Time(),2) + "_" + Substr(Time(),4,2) + "_" + Right(Time(),2) + ".xls"
Local cDirArq	 := '/web/PP/imagens-pls/relatorios/'

oExcel:AddworkSheet(STR0048 /*"Monitoramento"*/)
oExcel:AddTable (STR0048 /*"Monitoramento"*/,aDados[1])

oExcel:AddColumn(STR0048 /*"Monitoramento"*/,aDados[1], STR0049 /*"Ano"*/,1,2)
oExcel:AddColumn(STR0048 /*"Monitoramento"*/,aDados[1], STR0050 /*"Mês"*/,1,1)
oExcel:AddColumn(STR0048 /*"Monitoramento"*/,aDados[1], STR0051 /*"Tipo guia"*/,1,1)
oExcel:AddColumn(STR0048 /*"Monitoramento"*/,aDados[1], STR0052 /*"Descrição Guia"*/,1,1)
oExcel:AddColumn(STR0048 /*"Monitoramento"*/,aDados[1], STR0053 /*"Número Guia Prestador"*/,1,1)
oExcel:AddColumn(STR0048 /*"Monitoramento"*/,aDados[1], STR0054 /*"Número Guia Operadora"*/,1,1)
oExcel:AddColumn(STR0048 /*"Monitoramento"*/,aDados[1], STR0055 /*"RDA"*/,1,1)
oExcel:AddColumn(STR0048 /*"Monitoramento"*/,aDados[1], STR0056 /*"Nome"*/,1,1)
oExcel:AddColumn(STR0048 /*"Monitoramento"*/,aDados[1], STR0057 /*"Recno"*/,1,1)
oExcel:AddColumn(STR0048 /*"Monitoramento"*/,aDados[1], STR0058 /*"Elemento XML"*/,1,1)
oExcel:AddColumn(STR0048 /*"Monitoramento"*/,aDados[1], STR0059 /*"Inconsistência"*/,1,1)

For nI := 2 To Len(aDados)

	For nJ := 2 TO Len(aDados[nI][10])

	nPos1 := At( '}', aDados[nI][10][nJ]) + 1
	nPos2 := At( "'", aDados[nI][10][nJ])

	oExcel:AddRow(STR0048 /*"Monitoramento"*/,aDados[1],{Str(aDados[nI][1]), aDados[nI][2], aDados[nI][3], aDados[nI][4], ;
													aDados[nI][5], aDados[nI][6], aDados[nI][7], aDados[nI][8], ;
													aDados[nI][9], ;
													substr(aDados[nI][10][nJ], nPos1, nPos2 - nPos1), ;
													SubStr(aDados[nI][10][nJ], nPos2 + 2)})
	Next
Next

oExcel:Activate()

oExcel:getXMLFile(cDirArq + cNomArq)
//oExcel:GetXMLFile("/web/PP/imagens-pls/relatorios/erro_monitoramento_Z.xls")

__CopyFile(cDirArq + cNomArq, "C:\"+cNomArq)

MsgInfo(STR0060 /*"o Arquivo "*/ + cNomArq + STR0061 /*" foi gravado em C:\"*/)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLRETISS   ³ Autor ³ Totvs			     ³ Data ³ 27.05.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Retorna Tabela TISS Terminologia                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function PLRETISS(cCodPad,cCodPro) 					
Local lAchou   := .F.  
Local cTabPro  := GetNewPar("MV_PLTABPR","00,90,98") // Tabelas Proprias.
Local cCodPadT := cCodPad

SIX->(DbSetOrder(1))
If SIX->(MsSeek("BTU7")) 
	// Para otimizar ja vou direto BTU
	BTU->(dbSetOrder(7))//BTU_FILIAL+BTU_ALIAS+BTU_VLRSIS+BTU_CODTAB
	If BTU->(dbSeek(xFilial("BTU")+"BR8"+xFilial("BR8")+cCodPad+cCodPro))
		cCodPadT:= Alltrim(BTU->BTU_CODTAB)
		cCodPro := Alltrim(BTU->BTU_CDTERM)
		lAchou := .T.
	Endif
Endif					
If !lAchou
	BTU->(dbSetOrder(2))//BTU_FILIAL, BTU_CODTAB, BTU_ALIAS, BTU_VLRSIS					
	If BTU->(dbSeek(xFilial("BTU")+"87"+"BR4"+xFilial("BR8")+cCodPad))
		While !BTU->(Eof()) .And. BTU->(BTU_FILIAL+BTU_CODTAB+BTU_ALIAS+BTU_VLRSIS);
			= xFilial("BTU")+"87"+"BR4"+xFilial("BR8")+cCodPad
		   
			cCodPadT := Alltrim(BTU->BTU_CDTERM) 
			
			// se for tabela Propria nao tem BTQ
			If cCodPadT $ cTabPro
				lAchou := .T.
			Else
				//verifica se encontra procedimento no cadastro de Itens e portanto nao necessita Depara
				BTQ->(dbSetOrder(1))//BTQ_FILIAL, BTQ_CODTAB, BTQ_CDTERM
				If BTQ->(dbSeek(xFilial("BTQ")+cCodPadT+Alltrim(cCodPro)))
					lAchou := .T.
				Endif
			Endif
			// Se encontrou Sai Loop
			If lAchou
				Exit
			Endif
		 	BTU->(dbSkip())
		End 
	Endif	
Endif		

Return {lAchou,cCodPadT,cCodPro}					
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLRETPAC   ³ Autor ³ Totvs			     ³ Data ³ 06.11.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Retorna Se Imprimi Item Pacote                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function PLRETPAC(cCodPad,cCodPro) 					
Local lPacote   := .T.  

//verifica se encontra procedimento no cadastro de Itens e portanto nao necessita Depara
BTQ->(dbSetOrder(1))//BTQ_FILIAL, BTQ_CODTAB, BTQ_CDTERM
If BTQ->(dbSeek(xFilial("BTQ")+cCodPad+Alltrim(cCodPro))) .And. Alltrim(BTQ->BTQ_FENVIO) =="Consolidado"
	lPacote := .F.
Endif

Return lPacote					

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLRETGRU   ³ Autor ³ Totvs			     ³ Data ³ 10.02.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Retorna Grupo do Procedimento                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function PLRETGRU(cCodPad,cCodPro) 					
Local cFenVio   :=""  
Local cRetGru   :=""

BTQ->(dbSetOrder(1))//BTQ_FILIAL, BTQ_CODTAB, BTQ_CDTERM
If BTQ->(dbSeek(xFilial("BTQ")+cCodPad+Alltrim(cCodPro))) .And. Alltrim(BTQ->BTQ_FENVIO) =="Consolidado"
	cRetGru := Alltrim(BTQ->BTQ_CODGRU)
	cFenVio := BTQ->BTQ_FENVIO
Endif

Return ({cRetGru,cFenVio})