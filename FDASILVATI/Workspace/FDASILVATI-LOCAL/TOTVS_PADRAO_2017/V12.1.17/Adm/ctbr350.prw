#Include "ctbr350.Ch"
#Include "PROTHEUS.Ch"

// 17/08/2009 -- Filial com mais de 2 caracteres
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ Ctbr350	³ Autor ³ Simone Mie Sato       ³ Data ³ 25.04.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Comparativo de Tp Saldos (Conta)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctbr350()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctbr350()

If TRepInUse()
	CTBR350R4()
Else
    Return CTBR350R3() // Executa versão anterior do fonte
Endif

//Limpa os arquivos temporários 
CTBGerClean()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBR350R4 ºAutor  ³Paulo Carnelossi    º Data ³  06/09/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Construcao Release 4                                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ctbr350R4()

Local aArea        := GetArea()
LOCAL cString		:= "CT1"
Local cTitulo 		:= Upper(STR0013)	//"Comparativo de Conta"

Private NomeProg := FunName()

If ( !AMIIn(34) )		// Acesso somente pelo SIGACTB
	Return
EndIf

Pergunte("CTR350",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros					  	   		³
//³ mv_par01				// Data Inicial              	       		³
//³ mv_par02				// Data Final                          		³
//³ mv_par03				// Conta Inicial                       		³
//³ mv_par04				// Conta Final  					   		³
//³ mv_par05				// Imprime Contas: Sintet/Analit/Ambas 		³
//³ mv_par06				// Set Of Books				    	   		³	
//³ mv_par07				// Considera Variacao 0.00 			  		³
//³ mv_par08				// Moeda?          			     	   		³
//³ mv_par09				// Pagina Inicial  		     		   		³
//³ mv_par10				// Tipo de Saldo 1                    		³
//³ mv_par11				// Tipo de Saldo 2                    		³
//³ mv_par12				// Imprimir ate o Segmento?			   		³
//³ mv_par13				// Filtra Segmento?					   		³
//³ mv_par14				// Conteudo Inicial Segmento?		   		³
//³ mv_par15				// Conteudo Final Segmento?		       		³
//³ mv_par16				// Conteudo Contido em?				   		³
//³ mv_par17				// Salta linha sintetica ?			    	³
//³ mv_par18				// Imprime valor 0.00    ?			    	³
//³ mv_par19				// Divide por ?                   			³
//³ mv_par20				// Imprime Cod. Conta ? Normal/Reduzido 	³
//³ mv_par21				// Quebra por Grupo Contabil?           	³
//³ mv_par22				// Dados da Conta?                          ³
//³                                        1-Codigo 2-Descricao 3-Ambos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Interface de impressao                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport := ReportDef(cString, cTitulo)

If !Empty(oReport:uParam)
	Pergunte(oReport:uParam,.F.)
EndIf	

oReport:PrintDialog()

RestArea(aArea)
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBR350R4 ºAutor  ³Paulo Carnelossi    º Data ³  06/09/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Construcao Release 4                                       º±±
±±º          ³ Definicao das colunas do relatorio                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ReportDef( cString, cTitulo)

Local cPerg		:= "CTR350"
LOCAL cDesc1 		:= STR0001	//"Este programa ira imprimir o Comparativo de Tipos de Saldos de Contas"
LOCAL cDesc2 		:= STR0002  //"de acordo com os parametros solicitados pelo Usuario"
Local cDesc3 		:= ""
Local oReport
Local oConta
Local aOrdem 		:= {}
Local aCtbMoeda  	:= CtbMoeda(mv_par08)
Local cDescMoeda 	:= aCtbMoeda[2]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oReport := TReport():New("CTBR350",cTitulo, cPerg, ;
			{|oReport| If(!ct040Valid(mv_par06), oReport:CancelPrint(), ReportPrint(oReport, cString, cTitulo))},;
			cDesc1+CRLF+cDesc2+CRLF+cDesc3 )

oReport:SetTotalInLine(.F.)
oReport:SetLandScape()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da secao utilizada pelo relatorio                               ³
//³                                                                        ³
//³TRSection():New                                                         ³
//³ExpO1 : Objeto TReport que a secao pertence                             ³
//³ExpC2 : Descricao da seçao                                              ³
//³ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   ³
//³        sera considerada como principal para a seção.                   ³
//³ExpA4 : Array com as Ordens do relatório                                ³
//³ExpL5 : Carrega campos do SX3 como celulas                              ³
//³        Default : False                                                 ³
//³ExpL6 : Carrega ordens do Sindex                                        ³
//³        Default : False                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//adiciona ordens do relatorio
oConta := TRSection():New(oReport, STR0024, {cSTring,"cArqTmp"}, aOrdem, .F., .F.)  //"Plano de Contas"

TRCell():New(oConta,"CT1_CONTA"		,"CT1"	,/*Titulo*/         ,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)  //"Codigo"###"Centro de Custo"
TRCell():New(oConta,"CT1_DESC01"	,"CT1"	,STR0023 			,/*Picture*/,50/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)  //"Descricao"
TRCell():New(oConta,"MOVIM_01"		,""		,STR0021 + " (01)"	,/*Picture*/,18/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/,"RIGHT",,"CENTER")   //"Saldo"
TRCell():New(oConta,"MOVIM_02"		,""		,STR0021 + " (02)"	,/*Picture*/,18/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/,"RIGHT",,"CENTER")   //"Saldo"
TRCell():New(oConta,"VARIACAO"		,""		,STR0019 + " %"	 	,/*Picture*/,17/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/,"RIGHT",,"CENTER") //"Variacao"###"Em"
TRCell():New(oConta,"DIFERENCA"		,""		,STR0019 + " "+STR0020+" "+Capital(cDescMoeda),/*Picture*/,17/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/,"RIGHT",,"RIGHT") //"Variacao"###"Em"

oConta:Cell("CT1_DESC01"):SetLineBreak()
oConta:SetTotalInLine(.F.)
//oConta:SetHeaderPage(.T.)
//oConta:SetTotalText(STR0012)

Return(oReport)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrint ºAutor ³Paulo Carnelossi   º Data ³  06/09/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Construcao Release 4                                       º±±
±±º          ³ Funcao de impressao do relatorio acionado pela execucao    º±±
±±º          ³ do botao <OK> da PrintDialog()                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ReportPrint(oReport, cString, cTitulo)

Local nX
Local aSetOfBook
Local aCtbMoeda	:= {}
Local cDescMoeda
Local nTamConta
Local oConta		:= oReport:Section(1)
Local nDivide		:= 1
Local cMascara1  	:=	""
Local cSepara1		:=	""
Local cPicture		:=	""     
Local cTpSld1		:=	mv_par10		//Tipo de Saldo 1
Local cTpSld2		:=	mv_par11	    //Tipo de Saldo 2   
Local cDescSld1		:=	Tabela("SL",mv_par10,.F.)
Local cDescSld2		:=	Tabela("SL",mv_par11,.F.)
Local cArqTmp		:=	""
Local cSegAte   	:= mv_par12
Local cGrupo		:= ""
Local nDecimais 	:=	2
Local nMovSld1		:=	0
Local nMovSld2		:=	0
Local nGrupo1		:= 	0
Local nGrupo2		:= 	0                     
Local nTotSld1		:=	0
Local nTotSld2		:=	0
Local nDigitAte		:=	0
Local lVar0			:= Iif(mv_par07 == 1,.T.,.F.)
Local lJaPulou		:= .F.
Local lPrintZero	:= Iif(mv_par18==1,.T.,.F.)
Local lPulaSint		:= Iif(mv_par17==1,.T.,.F.) 
Local lFirstPage	:= .T.
Local dDataFim 		:= mv_par02
Local lCt1Sint		:= If(mv_par05==2,.F.,.T.)
Local nPos 			:= 0
Local nDigitos 		:= 0         
Local cTipoLanc   	:= ""   //na quebra de sintetica pular uma linha
Local cTpValor		:= GetMV("MV_TPVALOR")
//montar filtro para impressao da linha
Local bLineCondition := {|| R350FiltroLinha(nDigitAte, nPos, nDigitos) }
Local oBreakPer,oBreakMov, oTotMov1, oTotMov2, oTotPer1, oTotPer2
Local _NORMAL, _NNIVEL01                               
Local aTamVal := TAMSX3("CT2_VALOR") 
Local nTot1 := 0
Local nTot2 := 0 


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se usa Set Of Books + Plano Gerencial (Se usar Plano³
//³ Gerencial -> montagem especifica para impressao)				  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSetOfBook := CTBSetOf(mv_par06)

If mv_par19 == 2			// Divide por cem
	nDivide := 100
ElseIf mv_par19 == 3		// Divide por mil
	nDivide := 1000
ElseIf mv_par19 == 4		// Divide por milhao
	nDivide := 1000000
EndIf	

aCtbMoeda  	:= CtbMoeda(mv_par08,nDivide)

If Empty(aCtbMoeda[1])                       
	Help(" ",1,"NOMOEDA")
	oReport:CancelPrint()
	Return
Endif

cDescMoeda 	:= aCtbMoeda[2]
nDecimais 	:= DecimalCTB(aSetOfBook,mv_par08)

If Empty(aSetOfBook[2])
	cMascara1	:= GetMv("MV_MASCARA")
Else
	cMascara1	:= RetMasCtb(aSetOfBook[2],@cSepara1)
EndIf
cPicture 	:= aSetOfBook[4]

cTitulo += SPACE(01)+"( "+cDescSld1+" / "+cDescSld2+" ) "
cTitulo	+= STR0014+ Alltrim(cDescMoeda)+STR0015+Dtoc(mv_par01)
cTitulo	+= STR0016+ Dtoc(mv_par02) 

If nDivide > 1
	cTitulo  += " (" + STR0017 + Alltrim(Str(nDivide)) + ")"
EndIf

oReport:SetTitle(cTitulo)
oReport:SetPageNumber(mv_par09)
oReport:SetCustomText( {|| CtCGCCabTR(,,,,,dDataFim,oReport:Title(),,,,,oReport) } )

oConta:Cell("CT1_CONTA"	):SetTitle(UPPER(STR0022))  //"Conta"
oConta:Cell("CT1_DESC01"):SetTitle(UPPER(STR0023))  //"Descricao"
oConta:Cell("MOVIM_01"	):SetTitle(UPPER(Alltrim(cDescSld1))+CRLF+"(01)")
oConta:Cell("MOVIM_02"	):SetTitle(UPPER(Alltrim(cDescSld2))+CRLF+"(02)")
oConta:Cell("VARIACAO"	):SetTitle(UPPER(Alltrim(STR0019))+CRLF+"(01/02) "+STR0020+" %")   //"Variacao"###"Em"
oConta:Cell("DIFERENCA"	):SetTitle(UPPER(STR0019+" "+STR0020+CRLF+Alltrim(cDescMoeda)+" (01-02)"))//"Variacao"###"Em"

If !Empty(mv_par13)			//// FILTRA O SEGMENTO Nº
	If Empty(mv_par06)		//// VALIDA SE O CÓDIGO DE CONFIGURAÇÃO DE LIVROS ESTÁ CONFIGURADO
		help("",1,"CTN_CODIGO")
		oReport:CancelPrint()
		Return
	Endif
	dbSelectArea("CTM")
	dbSetOrder(1)
	If MsSeek(xFilial()+aSetOfBook[2])
		While !Eof() .And. CTM->CTM_FILIAL == xFilial() .And. CTM->CTM_CODIGO == aSetOfBook[2]
			nPos += Val(CTM->CTM_DIGITO)
			If CTM->CTM_SEGMEN == STRZERO(val(mv_par13),2)
				nPos -= Val(CTM->CTM_DIGITO)
				nPos ++
				nDigitos := Val(CTM->CTM_DIGITO)
				Exit
			EndIf
			dbSkip()
		EndDo
	Else
		help("",1,"CTM_CODIGO")
		oReport:CancelPrint()
		Return
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Arquivo Temporario para Impressao					     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
			CtbGerCmp(oMeter, oText, oDlg, @lEnd,@cArqTmp,;
			mv_par01,mv_par02,"CT7",mv_par03,mv_par04,,,,,,,;
			mv_par08,cTpSld1,cTpSld2,aSetOfBook,mv_par13,mv_par14,mv_par15,mv_par16,;
			mv_par12,lVar0,nDivide,mv_par21,,,lCt1Sint,cString,oConta:GetAdvplExp()/*aReturn[7]*/)},;
			STR0010,;  //"Criando Arquivo Tempor rio..."
			STR0006)  				//"Comparativo de Tipo de Saldos "		
					
// Verifica Se existe filtragem Ate o Segmento
If !Empty(mv_par12)
	nDigitAte := CtbRelDig(mv_par12,cMascara1) 	
EndIf		

If Select("cArqTmp") == 0
	oReport:CancelPrint()
	Return
EndIf			

dbSelectArea("cArqTmp")
dbGoTop()        

//Se tiver parametrizado com Plano Gerencial, exibe a mensagem que o Plano Gerencial 
//nao esta disponivel e sai da rotina.
If RecCount() == 0 .And. !Empty(aSetOfBook[5])                                       
	dbCloseArea()
	FErase(cArqTmp+GetDBExtension())
	FErase("cArqInd"+OrdBagExt())
	oReport:CancelPrint()
	Return
Endif

If mv_par21 == 1  // Grupo Diferente - Totaliza e Quebra
	oBreakMov:= TRBreak():New(oConta, {|| cArqTmp->GRUPO }, {|| AllTrim(STR0011) + " ("+ cGrupo + ")" } )
	oBreakMov:OnBreak( { |x| cGrupo := x } )
	oBreakMov:SetPageBreak(.T.)

	// Imprime total do Movimento 01
	oTotMov1 := TRFunction():New( oConta:Cell("MOVIM_01"), ,"ONPRINT", oBreakMov,/*Titulo*/,/*cPicture*/,/*uFormula*/,.F.,.F.,.F.,oConta)
	oTotMov1:SetFormula( { || ValorCTB(nGrupo1,,,16,nDecimais,.T.,""/*cPicture*/,cArqTmp->TIPOCONTA, , , ,cTpValor , ,lPrintZero,.F./*lSay*/) } )
	
	// Imprime total do Movimento 02
	oTotMov2 := TRFunction():New( oConta:Cell("MOVIM_02"), ,"ONPRINT", oBreakMov,/*Titulo*/,/*cPicture*/,/*uForumla*/,.F.,.F.,.F.,oConta)
	oTotMov2:SetFormula( { || ValorCTB(nGrupo2,,,16,nDecimais,.T.,""/*cPicture*/,cArqTmp->TIPOCONTA, , , ,cTpValor , ,lPrintZero,.F./*lSay*/) } )

EndIf

oBreakPer:= TRBreak():New(oConta, {|| } , {|| AllTrim(STR0012) } )
oBreakPer:OnBreak( { || cArqTmp->(Eof()) } )
//oBreakPer:SetPageBreak(.T.)

// Imprime total do Periodo 01
oTotPer1 := TRFunction():New( oConta:Cell("MOVIM_01"), ,"ONPRINT", oBreakPer,/*Titulo*/,/*cPicture*/,/*uFormula*/,.F.,.F.,.F.,oConta)
oTotPer1:SetFormula( { || ValorCTB(nTotSld1,,,16,nDecimais,.T.,""/*cPicture*/,cArqTmp->TIPOCONTA, , , ,cTpValor , ,lPrintZero,.F./*lSay*/) } )

// Imprime total do Periodo 02
oTotPer2 := TRFunction():New( oConta:Cell("MOVIM_02"), ,"ONPRINT", oBreakPer,/*Titulo*/,/*cPicture*/,/*uForumla*/,.F.,.F.,.F.,oConta)
oTotPer2:SetFormula( { || ValorCTB(nTotSld2,,,16,nDecimais,.T.,""/*cPicture*/,cArqTmp->TIPOCONTA, , , ,cTpValor , ,lPrintZero,.F./*lSay*/) } )


oConta:OnPrintLine({||(If( lPulaSint .and. cArqTmp->TIPOCONTA == "2" .And. cTipoLanc=="1", oReport:SkipLine(),NIL), cTipoLanc := cArqTmp->TIPOCONTA ) })

If mv_par22 == 2
	oConta:Cell("CT1_CONTA"):Disable()
Else    //	Se imprime o Codigo da Conta
	If mv_par20 == 2 //Se Imprime Codigo Reduzido
		oConta:Cell("CT1_CONTA"):SetBlock( { || EntidadeCTB(cArqTmp->CTARES,,,20,.F.,cMascara1,cSepara1,/*cAlias*/,/*nOrder*/,.F./*lGraf*/,/*oPrint*/,.F./*lSay*/)})
	Else    //Se Imprime Codigo Normal  
		oConta:Cell("CT1_CONTA"):SetBlock( { || EntidadeCTB(cArqTmp->CONTA,,,20,.F.,cMascara1,cSepara1,/*cAlias*/,/*nOrder*/,.F./*lGraf*/,/*oPrint*/,.F./*lSay*/)})
	EndIf
EndIf

If mv_par22 == 1
	oConta:Cell("CT1_DESC01"):Disable()
Else	
	oConta:Cell("CT1_DESC01"):SetBlock( { || Substr(cArqTmp->DESCCTA,1,40) })
EndIf

oConta:Cell("MOVIM_01"	):SetBlock( { || ValorCTB(cArqTmp->MOVIMENTO1,,,16,nDecimais,.T.,cPicture,cArqTmp->TIPOCONTA, , , ,cTpValor , ,lPrintZero,.F./*lSay*/) } )
oConta:Cell("MOVIM_02"	):SetBlock( { || ValorCTB(cArqTmp->MOVIMENTO2,,,16,nDecimais,.T.,cPicture,cArqTmp->TIPOCONTA, , , ,cTpValor , ,lPrintZero,.F./*lSay*/) } )
oConta:Cell("VARIACAO"	):SetBlock( { || ValorCTB(cArqTmp->(MOVIMENTO1/MOVIMENTO2)*100,,,17,nDecimais,.F.,cPicture,cArqTmp->TIPOCONTA, , , ,cTpValor , ,lPrintZero,.F./*lSay*/) } )
oConta:Cell("DIFERENCA"	):SetBlock( { || ValorCTB(cArqTmp->(MOVIMENTO1-MOVIMENTO2),,,17,nDecimais,.T.,cPicture,cArqTmp->TIPOCONTA, , , ,cTpValor , ,lPrintZero,.F./*lSay*/) } )

nTot1 := cArqTmp->MOVIMENTO1
nTot2 := cArqTmp->MOVIMENTO2

oReport:SetMeter(RecCount())
oConta:Init()

cGrupo 	 := cArqTmp->GRUPO
_NNIVEL01 := cArqTmp->NIVEL1

dbSelectArea("cArqTmp")
DbGotop()

_NORMAL := cArqTmp->NORMAL 
cGrupo := cArqTmp->GRUPO

While cArqTmp->( ! Eof() )

	If oReport:Cancel()
		Exit
	EndIF

	oReport:IncMeter()
	
	//Atualizacao de totalizadores 
	
	CTR350Tot(@nTotSld1,@nTotSld2,@nGrupo1,@nGrupo2)
	            
	If ! Eval(bLineCondition)

		cArqTmp->(dbSkip())
		
		_NORMAL := cArqTmp->NORMAL 
		cGrupo := cArqTmp->GRUPO

		Loop
	EndIf
    
	oConta:PrintLine()
    
	If(cArqTmp->NIVEL1)
		_NNIVEL01 := cArqTmp->NIVEL1
	EndIf	
    
	cArqTmp->(dbSkip())        

	IF Alltrim(cGrupo) <> Alltrim(cArqTmp->GRUPO) 
       	IF ! EMPTY(cArqTmp->CONTA)
			oConta:PrintLine() 
			// Zera Grupos
			nGrupo1	:= 0
			nGrupo2	:= 0
			CTR350Tot(@nTotSld1,@nTotSld2,@nGrupo1,@nGrupo2)
			cArqTmp->(dbSkip())
		ENDIF		
    ENDIF
   
	_NORMAL := cArqTmp->NORMAL 
	cGrupo := cArqTmp->GRUPO
EndDo

oConta:Finish()

dbSelectArea("cArqTmp")
dbClearFilter()
dbCloseArea()
FErase(cArqTmp+GetDBExtension())
FErase("cArqInd"+OrdBagExt())
dbselectArea("CT1")


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³R350FiltroLinha ºAutor³Paulo Carnelossi  º Data ³ 06/09/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Construcao Release 4                                       º±±
±±º          ³ Filtro da Linha a ser impressa                             º±±
±±º          ³ Retorno : .F. - nao imprime    .T. - imprime linha         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R350FiltroLinha(nDigitAte, nPos, nDigitos)
Local lRet := .T.

If mv_par05 == 1					// So imprime Sinteticas
	If cArqTmp->TIPOCONTA == "2"
		lRet := .F.
	EndIf
ElseIf mv_par05 == 2				// So imprime Analiticas
	If cArqTmp->TIPOCONTA == "1"
		lRet := .F.
	EndIf
EndIf
	
If lRet	
	If mv_par07 == 1 
		If cArqTmp->MOVIMENTO1 == 0 .And. cArqTmp->MOVIMENTO2 == 0
			If CtbExDtFim("CT1") 
				dbSelectArea("CT1")
				dbSetOrder(1)
				If MsSeek(xFilial()+cArqTmp->CONTA)
					If !CtbVlDtFim("CT1",mv_par01) 
			     		dbSelectArea("cArqTmp")
						lRet := .F.
					EndIf
				EndIf		
			EndIf
			dbSelectArea("cArqTmp")		
		EndIf	
	EndIf
EndIf

If lRet	
	//Filtragem ate o Segmento da Conta( antigo nivel do SIGACON)		
	If !Empty(mv_par12)
		If Len(Alltrim(cArqTmp->CONTA)) > nDigitAte
			lRet := .F.
		Endif
	EndIf
EndIf	

/*If lRet	
	If !Empty(mv_par13)
		If Empty(mv_par14) .And. Empty(mv_par15) .And. !Empty(mv_par16)
			If  !(Substr(cArqTMP->CONTA,nPos,nDigitos) $ (mv_par16) ) 
				lRet := .F.
			EndIf	
		Else
			If Substr(cArqTMP->CONTA,nPos,nDigitos) < Alltrim(mv_par14) .Or. ;
				Substr(cArqTMP->CONTA,nPos,nDigitos) > Alltrim(mv_par15)
				lRet := .F.
			EndIf	
		Endif
	EndIf
EndIf*/	

dbSelectArea("cArqTmp")

Return(lRet)

//--------------------------------RELEASE 3--------------------------------//

#DEFINE 	COL_SEPARA1			1
#DEFINE 	COL_CONTA			2
#DEFINE 	COL_SEPARA2			3
#DEFINE 	COL_DESCRICAO		4
#DEFINE 	COL_SEPARA3			5
#DEFINE 	COL_MOV01			6
#DEFINE 	COL_SEPARA4			7
#DEFINE 	COL_MOV02			8
#DEFINE 	COL_SEPARA5			9
#DEFINE 	COL_VARIACAO		10
#DEFINE 	COL_SEPARA6			11
#DEFINE	COL_DIFERENCA		12
#DEFINE	COL_SEPARA7			13

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ Ctbr350R3³ Autor ³ Simone Mie Sato       ³ Data ³ 25.04.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Comparativo de Tp Saldos (Conta)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctbr350R3()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbR350R3()

Local aSetOfBook
Local aCtbMoeda	:= {}
LOCAL cDesc1 		:= STR0001	//"Este programa ira imprimir o Comparativo de Tipos de Saldos de Contas"
LOCAL cDesc2 		:= STR0002  //"de acordo com os parametros solicitados pelo Usuario"
LOCAL wnrel
LOCAL cString		:= "CT1"
Local titulo 		:= Upper(STR0013)	//"Comparativo de Conta"
Local lRet			:= .T.
Local nDivide		:= 1

PRIVATE nLastKey 	:= 0
PRIVATE cPerg	 	:= "CTR350"
PRIVATE aReturn 	:= { STR0004, 1,STR0005, 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"
PRIVATE aLinha		:= {}
PRIVATE nomeProg	:= "CTBR350"
PRIVATE Tamanho	:="G"

If ( !AMIIn(34) )		// Acesso somente pelo SIGACTB
	Return
EndIf

li 	:= 80
m_pag	:= 1

Pergunte("CTR350",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros					  	   				³
//³ mv_par01				// Data Inicial              	       				³
//³ mv_par02				// Data Final                          			³
//³ mv_par03				// Conta Inicial                       			³
//³ mv_par04				// Conta Final  					   					³
//³ mv_par05				// Imprime Contas: Sintet/Analit/Ambas 			³
//³ mv_par06				// Set Of Books				    	   				³	
//³ mv_par07				// Considera Variacao 0.00 			  				³
//³ mv_par08				// Moeda?          			     	   				³
//³ mv_par09				// Pagina Inicial  		     		   				³
//³ mv_par10				// Tipo de Saldo 1                    				³
//³ mv_par11				// Tipo de Saldo 2                    				³
//³ mv_par12				// Imprimir ate o Segmento?			   			³
//³ mv_par13				// Filtra Segmento?					   				³
//³ mv_par14				// Conteudo Inicial Segmento?		   				³
//³ mv_par15				// Conteudo Final Segmento?		       			³
//³ mv_par16				// Conteudo Contido em?				   				³
//³ mv_par17				// Salta linha sintetica ?			    				³
//³ mv_par18				// Imprime valor 0.00    ?			    				³
//³ mv_par19				// Divide por ?                   					³
//³ mv_par20				// Imprime Cod. Conta ? Normal/Reduzido 			³
//³ mv_par21				// Quebra por Grupo Contabil?           			³
//³ mv_par22				// Dados da Conta? 1-Codigo 2-Descricao 3-Ambos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel	:= "CTBR350"            //Nome Default do relatorio em Disco
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,,.F.,"",,Tamanho)

If nLastKey == 27
	dbClearFilter()
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se usa Set Of Books + Plano Gerencial (Se usar Plano³
//³ Gerencial -> montagem especifica para impressao)			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ct040Valid(mv_par06)
	lRet := .F.
Else
   aSetOfBook := CTBSetOf(mv_par06)
Endif

If mv_par19 == 2			// Divide por cem
	nDivide := 100
ElseIf mv_par19 == 3		// Divide por mil
	nDivide := 1000
ElseIf mv_par19 == 4		// Divide por milhao
	nDivide := 1000000
EndIf	


If lRet
	aCtbMoeda  	:= CtbMoeda(mv_par08,nDivide)
	If Empty(aCtbMoeda[1])                       
      Help(" ",1,"NOMOEDA")
      lRet := .F.
   Endif
Endif

If !lRet
	dbClearFilter()
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	dbClearFilter()
	Return
Endif

RptStatus({|lEnd| CTBR350Imp(@lEnd,wnRel,cString,aSetOfBook,aCtbMoeda,nDivide,titulo)})

//Limpa os arquivos temporários 
CTBGerClean()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡ao    ³Ctbr350Imp³ Autor ³ Simone Mie Sato       ³ Data ³ 25/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Impressao do Comparativo de Tipo de Saldos (CC x Conta)    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³Ctbr350Imp(lEnd,wnRel,cString)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SIGACTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ lEnd    - Acao do Codeblock                                ³±±
±±³           ³ wnRel   - T¡tulo do relat¢rio                              ³±±
±±³           ³ cString - Mensagem                                         ³±±
±±³           ³ Tamanho - Tamanho do relatorio                             ³±±
±±³           ³ Titulo	- Titulo do relatorio                              ³±±
±±³           ³ aSetOfBook - Codigo da Config. de Livros solicitada        ³±±
±±³           ³ nDivide - Fator de Divisao dos valores             		   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ctbr350Imp(lEnd,wnRel,cString,aSetOfBook,aCtbMoeda,nDivide,titulo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local CbTxt			:=	""
Local Cbcont     	:=	""
Local cabec1 		:=	""
Local cabec2		:=	""
Local cMascara1   	:=	""
Local cSepara1		:= 	""
Local cPicture		:= 	""     
Local cTpSld1		:=	mv_par10		//Tipo de Saldo 1
Local cTpSld2		:= 	mv_par11	    //Tipo de Saldo 2   
Local cDescSld1		:=	Tabela("SL",mv_par10,.F.)
Local cDescSld2		:=	Tabela("SL",mv_par11,.F.)
Local cArqTmp		:=	""
Local cSegAte   	:= mv_par12
Local cDescMoeda
Local cGrupo		:= ""
Local cTipoCtaAnt 	:= ""

Local aColunas		:= {}

Local nDecimais 	:=	2
Local nMovSld1		:=	0
Local nMovSld2		:=	0
Local nGrupo1		:= 0
Local nGrupo2		:= 0                     
Local nTotSld1		:=	0
Local nTotSld2		:=	0
Local nDigitAte	:=	0
Local nCont			:= 0

Local limite   		:= 220
Local lVar0			:= Iif(mv_par07 == 1,.T.,.F.)
Local lJaPulou		:= .F.
Local lPrintZero	:= Iif(mv_par18==1,.T.,.F.)
Local lPulaSint		:= Iif(mv_par17==1,.T.,.F.) 
Local lFirstPage	:= .T.

Local dDataFim 		:= mv_par02
Local lCt1Sint		:= If(mv_par05==2,.F.,.T.)
Local nPos := 0
Local nDigitos := 0
Local cTpValor		:= GetMV("MV_TPVALOR")           
Local nTamConta

cDescMoeda 	:= aCtbMoeda[2]
nDecimais 	:= DecimalCTB(aSetOfBook,mv_par08)

If Empty(aSetOfBook[2])
	cMascara1	:= GetMv("MV_MASCARA")
Else
	cMascara1	:= RetMasCtb(aSetOfBook[2],@cSepara1)
EndIf
cPicture 	:= aSetOfBook[4]


/* LAY-OUTS 

// Layout (1) - Paisagem - Com Codigo e Descricao da Conta
          1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20
0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567
|CONTA                                                                       |DESCRICAO                                .|12345678901234567890|12345678901234567890123| VARIACAO     |   VARIACAO EM  1234567890|
-------------------------------------------------------------------------------------------------------------------

// Layout (2) - Retrato - Somente com o CODIGO da Conta
          1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20
0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567
|CONTA                                       |12345678901234567890|12345678901234567890123| VARIACAO     |   VARIACAO EM  1234567890|
|  12345678901234567890123456789012345678901
-------------------------------------------------------------------------------------------------------------------

// Layout (3) - Retrato - Somente com a DESCRICAO da Conta
          1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20
0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567
|DESCRICAO                                .  |12345678901234567890|12345678901234567890123| VARIACAO     |   VARIACAO EM  1234567890|
-------------------------------------------------------------------------------------------------------------------

// Layout (4) - Paisagem - Somente com CODIGO da Conta
          1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20
0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567
|CONTA                                                                       |12345678901234567890|12345678901234567890123| VARIACAO     |   VARIACAO EM  1234567890|
|CONTA                                                                       
-------------------------------------------------------------------------------------------------------------------
*/

cabec1	:= STR0008	//"|CONTA                    |DESCRICAO        "
aColunas := { 000, 001, 77, 78, 120, 121, 141, 142, 165, 167, 185, 186, 212}


If mv_par22 == 3 				// Se imprime o CODIGO e a DESCRICAO da conta
	Tamanho := "G"				// Obrigatoriamente o formato sera Paisagem
ElseIf aReturn[4] == 1		//	Se selecionou Retrato e imprime somente o CODIGO ou somente a DESCRICAO da conta
	Tamanho := "M"				// Formato Retrato
EndIf	

If Tamanho == "M"
	Limite := 132

	If mv_par22 == 1
		// Layout (2) - Retrato - Somente com o CODIGO da Conta                    
		cabec1	:= Left(STR0008,45)
		aColunas := {000, 001, 000, 000, 045, 046, 066, 067, 090, 092, 105, 109, 131}
	ElseIf mv_par22 == 2
		// Layout (3) - Retrato - Somente com a DESCRICAO da Conta
		cabec1	:= SubStr(STR0008,78) + Space(02)
		aColunas := {000, 000, 000, 001, 045, 046, 066, 067, 090, 092, 105, 109, 131}
	EndIf

Else
	If mv_par22 == 1
		// Layout (4) - Retrato - Somente com o CODIGO da Conta                    
		cabec1	:= Left(STR0008,77)
		aColunas := { 000, 001, 000, 000, 077, 078, 098, 099, 122, 124, 137, 141, 164}
	ElseIf mv_par22 == 2
		// Layout (3) - Paisagem - Somente com a DESCRICAO da Conta
		cabec1	:= SubStr(STR0008,78) + Space(02)
		aColunas := {000, 000, 000, 001, 045, 046, 066, 067, 090, 092, 105, 109, 132}
	EndIf		
EndIf

cabec1	+= "|"+Padc(UPPER(cDescSld1),20)+"|"+ Padc(UPPER(cDescSld2),23)+"|"
cabec1   += Space(02) + STR0007 + Space(03) + "|"  //VARIACAO
cabec1	+= SubStr(STR0018,If(Tamanho == "G",1,2)) + cDescMoeda + "|" //"   VARIAÇÃO EM  "	 			

titulo 	+= SPACE(01)+"( "+cDescSld1+" / "+cDescSld2+" ) "
titulo	+= STR0014+ Alltrim(cDescMoeda)+STR0015+Dtoc(mv_par01)
titulo	+= STR0016+ Dtoc(mv_par02) 
If nDivide > 1
	titulo  += " (" + STR0017 + Alltrim(Str(nDivide)) + ")"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := SPACE(10)
cbcont   := 0
li       := 80
m_pag    := mv_par09     

If !Empty(mv_par13)			//// FILTRA O SEGMENTO Nº
	If Empty(mv_par06)		//// VALIDA SE O CÓDIGO DE CONFIGURAÇÃO DE LIVROS ESTÁ CONFIGURADO
		help("",1,"CTN_CODIGO")
		Return
	Endif
	dbSelectArea("CTM")
	dbSetOrder(1)
	If MsSeek(xFilial()+aSetOfBook[2])
		While !Eof() .And. CTM->CTM_FILIAL == xFilial() .And. CTM->CTM_CODIGO == aSetOfBook[2]
			nPos += Val(CTM->CTM_DIGITO)
			If CTM->CTM_SEGMEN == STRZERO(val(mv_par13),2)
				nPos -= Val(CTM->CTM_DIGITO)
				nPos ++
				nDigitos := Val(CTM->CTM_DIGITO)
				Exit
			EndIf
			dbSkip()
		EndDo
	Else
		help("",1,"CTM_CODIGO")
		Return
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Arquivo Temporario para Impressao					     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
			CtbGerCmp(oMeter, oText, oDlg, @lEnd,@cArqTmp,;
			mv_par01,mv_par02,"CT7",mv_par03,mv_par04,,,,,,,;
			mv_par08,cTpSld1,cTpSld2,aSetOfBook,mv_par13,mv_par14,mv_par15,mv_par16,;
			mv_par12,lVar0,nDivide,mv_par21,,,lCt1Sint,cString,aReturn[7])},;
			STR0010,;  //"Criando Arquivo Tempor rio..."
			STR0006)  				//"Comparativo de Tipo de Saldos "		
					
// Verifica Se existe filtragem Ate o Segmento
If !Empty(mv_par12)
	nDigitAte := CtbRelDig(mv_par12,cMascara1) 	
EndIf		

If Select("cArqTmp") == 0
	Return
EndIf			

dbSelectArea("cArqTmp")
dbGoTop()        

//Se tiver parametrizado com Plano Gerencial, exibe a mensagem que o Plano Gerencial 
//nao esta disponivel e sai da rotina.
If RecCount() == 0 .And. !Empty(aSetOfBook[5])                                       
	dbCloseArea()
	FErase(cArqTmp+GetDBExtension())
	FErase("cArqInd"+OrdBagExt())
	Return
Endif

SetRegua(RecCount())

cGrupo := GRUPO

dbSelectArea("cArqTmp")

While !Eof()

	If lEnd
		@Prow()+1,0 PSAY STR0009   //"***** CANCELADO PELO OPERADOR *****"
		Exit
	EndIF

	IncRegua()

	******************** "FILTRAGEM" PARA IMPRESSAO *************************

	If mv_par05 == 1					// So imprime Sinteticas
		If TIPOCONTA == "2"
			dbSkip()
			Loop
		EndIf
	ElseIf mv_par05 == 2				// So imprime Analiticas
		If TIPOCONTA == "1"
			dbSkip()
			Loop
		EndIf
	EndIf
	
	If lVar0 
		If MOVIMENTO1 == 0 .And. MOVIMENTO2 == 0
			If CtbExDtFim("CT1") 
				dbSelectArea("CT1")
				dbSetOrder(1)
				If MsSeek(xFilial()+cArqTmp->CONTA)
					If !CtbVlDtFim("CT1",mv_par01) 
			     		dbSelectArea("cArqTmp")
			     		dbSkip()
			     		Loop		
					EndIf
				EndIf		
			EndIf
			dbSelectArea("cArqTmp")		
		EndIf	
	EndIf

	//Filtragem ate o Segmento da Conta( antigo nivel do SIGACON)		
	If !Empty(mv_par12)
		If Len(Alltrim(CONTA)) > nDigitAte
			cArqTMP->(dbSkip())
			Loop
		Endif
	EndIf
	
	If !Empty(mv_par13)
		If Empty(mv_par14) .And. Empty(mv_par15) .And. !Empty(mv_par16)
			If  !(Substr(cArqTMP->CONTA,nPos,nDigitos) $ (mv_par16) ) 
				cArqTMP->(dbSkip())
				Loop
			EndIf	
		Else
			If Substr(cArqTMP->CONTA,nPos,nDigitos) < Alltrim(mv_par14) .Or. ;
				Substr(cArqTMP->CONTA,nPos,nDigitos) > Alltrim(mv_par15)
				cArqTMP->(dbSkip())
				Loop
			EndIf	
		Endif
	EndIf
	

	// ************************* ROTINA DE IMPRESSAO *************************
	
	    
	If mv_par21 == 1							// Grupo Diferente - Totaliza e Quebra
		If cGrupo != GRUPO
			@li,00 PSAY REPLICATE("-",limite)
			li+=2
			@li,00 PSAY REPLICATE("-",limite)
			li++
			@li,aColunas[COL_SEPARA1] PSAY "|"
			If mv_par22 <> 3              
				@li,03 PSAY AllTrim(STR0011) + " ("+ cGrupo + ")"  		//"T O T A I S  D O  G R U P O: "       
			Else
				@li,03 PSAY STR0011 + "( "+ cGrupo + ") : "  		//"T O T A I S  D O  G R U P O: "       
			EndIf
			@li,aColunas[COL_SEPARA3] PSAY "|"
			ValorCTB(nGrupo1,li,aColunas[COL_MOV01],16,nDecimais,.T.,cPicture,"1", , , ,cTpValor , ,lPrintZero)
			@li,aColunas[COL_SEPARA4] PSAY "|"
			ValorCTB(nGrupo2,li,aColunas[COL_MOV02],16,nDecimais,.T.,cPicture,"2", , , ,cTpValor , ,lPrintZero)
			@li,aColunas[COL_SEPARA5] PSAY "|"
			@li,aColunas[COL_SEPARA6] PSAY "|"
			li++
			li			:= 60
			cGrupo 		:= GRUPO
			nGrupo1		:= 0
			nGrupo2		:= 0		
		EndIf		
	EndIf
    
	IF li > 58 
		If !lFirstPage
			@Prow()+1,00 PSAY	Replicate("-",limite)
		EndIf
		CtCGCCabec(,,,Cabec1,Cabec2,dDataFim,Titulo,,"2",Tamanho)
		lFirstPage := .F.
		cTipoCtaAnt:= ""
	End
	
	If lPulaSint .and. cTipoCtaAnt == "2" .and. cArqTmp->TIPOCONTA == '1'
		@ li,aColunas[COL_SEPARA1] PSAY "|"                          
		If aColunas[COL_SEPARA2] <> aColunas[COL_SEPARA1] 
			@ li,aColunas[COL_SEPARA2] PSAY "|"             
		EndIf
		@ li,aColunas[COL_SEPARA3] PSAY "|"	
		@ li,aColunas[COL_SEPARA4] PSAY "|"
		@ li,aColunas[COL_SEPARA5] PSAY "|"
		@ li,aColunas[COL_SEPARA6] PSAY "|"
		@ li,aColunas[COL_SEPARA7] PSAY "|"
		li++
	EndIf
     
	If mv_par22 <> 2	//	Se imprime o Codigo da Conta
		@ li,aColunas[COL_SEPARA1] PSAY "|"
		nTamConta := If( mv_par22 == 1, 41, 70 )
		If mv_par20 == 2 //Se Imprime Codigo Reduzido
			If cArqTmp->TIPOCONTA == '1' //Se for Sintetico
				EntidadeCTB(CTARES,li,aColunas[COL_CONTA],nTamConta,.F.,cMascara1,cSepara1)
			Else
				EntidadeCTB(CTARES,li,aColunas[COL_CONTA]+2,nTamConta,.F.,cMascara1,cSepara1)		
			EndIf
		Else    //Se Imprime Codigo Normal  
			If cArqTmp->TIPOCONTA == '1'//Se for Sintetico
				EntidadeCTB(CONTA,li,aColunas[COL_CONTA],nTamConta,.F.,cMascara1,cSepara1)
			Else                           
				EntidadeCTB(CONTA,li,aColunas[COL_CONTA]+2,nTamConta,.F.,cMascara1,cSepara1)		
			EndIf
		EndIf	
	EndIf
	
	If mv_par22 <> 1	//	Se imprime a Descricao da Conta
		@ li,aColunas[COL_SEPARA2] PSAY "|"
		@ li,aColunas[COL_DESCRICAO] PSAY Substr(DESCCTA,1,40)
	EndIf
	@ li,aColunas[COL_SEPARA3] PSAY "|"
	ValorCTB(MOVIMENTO1,li,aColunas[COL_MOV01],16,nDecimais,.T.,cPicture,TIPOCONTA, , , ,cTpValor , ,lPrintZero)
	@ li,aColunas[COL_SEPARA4] PSAY "|"
	ValorCTB(MOVIMENTO2,li,aColunas[COL_MOV02],16,nDecimais,.T.,cPicture,TIPOCONTA, , , ,cTpValor , ,lPrintZero)
	@ li,aColunas[COL_SEPARA5] PSAY "|"	
	ValorCTB((MOVIMENTO1/MOVIMENTO2)*100,li,aColunas[COL_VARIACAO],17,nDecimais,.F.,cPicture,TIPOCONTA, , , ,cTpValor , ,lPrintZero)
	@ li,aColunas[COL_SEPARA6]-1 PSAY "%"
	@ li,aColunas[COL_SEPARA6] PSAY "|"	
	ValorCTB((MOVIMENTO1-MOVIMENTO2),li,aColunas[COL_DIFERENCA],17,nDecimais,.T.,cPicture,TIPOCONTA, , , ,cTpValor , ,lPrintZero)
	@ li,aColunas[COL_SEPARA7] PSAY "|"		
	lJaPulou := .F.
	If lPulaSint .And. TIPOCONTA == "1"				// Pula linha entre sinteticas
		li++
		@ li,aColunas[COL_SEPARA1] PSAY "|"               
		If aColunas[COL_SEPARA2] <> aColunas[COL_SEPARA1] 
			@ li,aColunas[COL_SEPARA2] PSAY "|"               
		EndIf
		@ li,aColunas[COL_SEPARA3] PSAY "|"	
		@ li,aColunas[COL_SEPARA4] PSAY "|"
		@ li,aColunas[COL_SEPARA5] PSAY "|"
		@ li,aColunas[COL_SEPARA6] PSAY "|"
		@ li,aColunas[COL_SEPARA7] PSAY "|"
		li++
		lJaPulou := .T.
	Else
		li++
	EndIf	
	
	cTipoCtaAnt := TIPOCONTA
	
	//************************* FIM   DA  IMPRESSAO *************************

	CTR350Tot(@nTotSld1,@nTotSld2,@nGrupo1,@nGrupo2)                    

	dbSkip()   	
EndDO


IF li != 80 .And. !lEnd
	IF li > 58 
		@Prow()+1,00 PSAY	Replicate("-",limite)
		CtCGCCabec(,,,Cabec1,Cabec2,dDataFim,Titulo,,"2",Tamanho)
		li++
	End
	If mv_par21 == 1							// Grupo Diferente - Totaliza e Quebra
		If cGrupo != GRUPO
			@li,00 PSAY REPLICATE("-",limite)
			li++
			@li,aColunas[COL_SEPARA1] PSAY "|"
			If mv_par22 <> 3
				@li,03 PSAY AllTrim(STR0011) + " ("+ cGrupo + ")"  		//"T O T A I S  D O  G R U P O: "       
			Else
				@li,03 PSAY STR0011 + "( "+ cGrupo + ") : "  		//"T O T A I S  D O  G R U P O: "       
			EndIf
			@li,aColunas[COL_SEPARA3] PSAY "|"
			ValorCTB(nGrupo1,li,aColunas[COL_MOV01],16,nDecimais,.T.,cPicture,TIPOCONTA , , ,cTpValor , ,lPrintZero)
			@li,aColunas[COL_SEPARA4] PSAY "|"
			ValorCTB(nGrupo2,li,aColunas[COL_MOV02],16,nDecimais,.T.,cPicture,TIPOCONTA, , , ,cTpValor , ,lPrintZero)
			@li,aColunas[COL_SEPARA5] PSAY "|"
			@li,aColunas[COL_SEPARA6] PSAY "|"
			@li,aColunas[COL_SEPARA7] PSAY "|"			
			li++
			@li,00 PSAY REPLICATE("-",limite)
			li+=2
		EndIf			
	EndIF    

	@li,00 PSAY REPLICATE("-",limite)
	li++
	@li,aColunas[COL_SEPARA1] PSAY "|"
	@li,03 PSAY STR0012  		//"T O T A I S  D O  P E R I O D O: "
	@li,aColunas[COL_SEPARA3] PSAY "|"
	ValorCTB(nTotSld1,li,aColunas[COL_MOV01],16,nDecimais,.T.,cPicture,TIPOCONTA, , , ,cTpValor , ,lPrintZero)
	@li,aColunas[COL_SEPARA4] PSAY "|"
	ValorCTB(nTotSld2,li,aColunas[COL_MOV02],16,nDecimais,.T.,cPicture,TIPOCONTA, , , ,cTpValor , ,lPrintZero)
	@li,aColunas[COL_SEPARA5] PSAY "|"
	@li,aColunas[COL_SEPARA6] PSAY "|"
	@li,aColunas[COL_SEPARA7] PSAY "|"	
	li++
	@li,00 PSAY REPLICATE("-",limite)
	li++
	@li,0 PSAY " "
	roda(cbcont,cbtxt,"M")
	dbClearFilter()
EndIF

If aReturn[5] = 1
	Set Printer To
	Commit
	Ourspool(wnrel)
EndIf

dbSelectArea("cArqTmp")
dbClearFilter()
dbCloseArea()
FErase(cArqTmp+GetDBExtension())
FErase("cArqInd"+OrdBagExt())
dbselectArea("CT1")

MS_FLUSH()     
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTR350Tot  ºAutor³Alvaro Camillo neto Data ³ 10/06/13       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função para totalização dos Valores                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CTR350Tot(nTotSld1,nTotSld2,nGrupo1,nGrupo2)
	            
If mv_par05 == 1	// So imprime Sinteticas  - Soma Sinteticas
	If cArqTmp->TIPOCONTA == "1"
		If cArqTmp->NIVEL1
			nTotSld1 	+= cArqTmp->MOVIMENTO1
			nTotSld2 	+= cArqTmp->MOVIMENTO2
			nGrupo1	+= cArqTmp->MOVIMENTO1
			nGrupo2	+= cArqTmp->MOVIMENTO2
		EndIf
	EndIf
Else         //Se soma as analiticas ou ambas
	If Empty(mv_par12)  //Se nao tiver filtragem ate o nivel
		If cArqTmp->TIPOCONTA == "2"
			nTotSld1 	+= cArqTmp->MOVIMENTO1
			nTotSld2 	+= cArqTmp->MOVIMENTO2
			nGrupo1	+= cArqTmp->MOVIMENTO1
			nGrupo2	+= cArqTmp->MOVIMENTO2
		EndIf                                              
	Else		//Se tiver filtragem ate o nivel, somo somente as sinteticas
		If cArqTmp->TIPOCONTA == "1"
			If cArqTmp->NIVEL1
				nTotSld1 	+= cArqTmp->MOVIMENTO1
				nTotSld2 	+= cArqTmp->MOVIMENTO2
				nGrupo1	+= cArqTmp->MOVIMENTO1
				nGrupo2	+= cArqTmp->MOVIMENTO2
			EndIf
		Endif
	EndIf	
EndIf
	
Return
       
