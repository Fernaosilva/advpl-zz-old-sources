#INCLUDE "CTBR650.CH"

STATIC _oCtbr650

// 17/08/2009 -- Filial com mais de 2 caracteres

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CTBR650	³ Autor ³ Cicero J. Silva	    ³ Data ³ 01.08.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio do Cadastro de Historico (CT8)                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CTBR650(void)											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum        											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SIGACTB  												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum         											  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctbr650()

Local aArea := GetArea()
Local oReport

PRIVATE cPerg    := "CTR650"
PRIVATE nomeprog := "CTBR650"

	If FindFunction("TRepInUse") .And. TRepInUse()
		
		Pergunte(cPerg,.F.) // Precisa ativar as perguntas antes das definicoes.

		oReport := ReportDef()
		oReport:PrintDialog()
	Else
		CTBR650R3() // Executa versão anterior do fonte
	Endif
	
RestArea(aArea)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ReportDef º Autor ³ Cicero J. Silva    º Data ³  01/08/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Definicao do objeto do relatorio personalizavel e das      º±±
±±º          ³ secoes que serao utilizadas                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGACTB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local oReport 
Local oSection1
Local aOrdem := {}

#IFNDEF TOP
	Local cAliasCT8 := "CT8"	
#ELSE
	Local cAliasCT8 := GetNextAlias()
#ENDIF

oReport:= TReport():New(nomeprog,STR0003,cPerg, {|oReport| ReportPrint(oReport,cAliasCT8,aOrdem)},STR0001+" "+STR0002)// "Este programa ira emitir o cadastro de Historico."
oReport:SetLandscape()    
oReport:SetPortrait(.T.)

Aadd( aOrdem, STR0009 ) // "Por Codigo"
Aadd( aOrdem, STR0010 ) // "Por Descri‡„o"

oSection1 := TRSection():New(oReport,STR0003,{"CT8"},aOrdem) //"Relacao de Pedidos de Compras"
oSection1 :SetHeaderPage()

TRCell():New(oSection1,"CT8_HIST"	,"CT8",STR0009,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"CT8_IDENT"	,"CT8",STR0012,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"CT8_DESC"	,"CT8",STR0010,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"CT8_SEQUEN"	,"CT8",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oSection1:Cell("CT8_SEQUEN"):Disable()

Return oReport

Static Function ReportPrint(oReport,cAliasCT8,aOrdem)

Local oSection1 := oReport:Section(1) 
Local nOrdem    := oReport:Section(1):GetOrder() 

#IFNDEF TOP
	Local cCondicao := ""
#ELSE
	Local cWhere := ""
#ENDIF

dbSelectArea("CT8")
dbSetOrder(nOrdem)

oReport:SetTitle( oReport:Title()+STR0013+ aOrdem[nOrdem] ) // " - POR CODIGO / DESCRICAO" 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtragem do relatório                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF TOP
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros Range em expressao SQL                            ³	
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeSqlExpr(oReport:uParam)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Query do relatório da secao 1                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:Section(1):BeginQuery()	

	cWhere :="%"
	cWhere += ""	
	cWhere +="%"	
                   
	BeginSql Alias cAliasCT8

	SELECT CT8.*
	
	FROM %table:CT8% CT8
	
	WHERE CT8_FILIAL = %xFilial:CT8% AND
	      CT8_SEQUEN = '000001' AND
		  CT8_HIST BETWEEN %Exp:mv_par01% AND %Exp:mv_par02% AND
		  CT8.%NotDel% 
		  %Exp:cWhere%
		  
	ORDER BY %Order:CT8%
			
	EndSql

	oReport:Section(1):EndQuery(/*Array com os parametros do tipo Range*/)

#ELSE

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros Range em expressao Advpl                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeAdvplExpr(oReport:uParam)

	cCondicao := 'CT8_FILIAL == "'+xFilial("CT8")+'" .And. ' 
	cCondicao += 'CT8_SEQUEN == "000001" .And. '
	cCondicao += 'CT8_HIST >= "'+mv_par01+'" .And. '
	cCondicao += 'CT8_HIST <= "'+mv_par02+'"'

	oReport:Section(1):SetFilter(cCondicao,IndexKey())
#ENDIF		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicio da impressao do fluxo do relatório                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:SetMeter(CT8->(LastRec()))

oSection1:Print()

Return NIL

/*

----------------------------------------------- RELESE 4 ---------------------------------------------

*/

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ CTBR650R3    ³ Autor ³ Simone Mie Sato       ³ Data ³ 31.01.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio do Cadastro de Historico (CT8)                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACTB                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ctbr650R3()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

LOCAL aOrd	 	:= {OemToAnsi(STR0009),OemToAnsi(STR0010)}  //"Codigo"###"Descri‡„o"
LOCAL cString 	:= "CT8"
LOCAL cDesc1    := STR0001 // "Este programa ira emitir o cadastro de Historico."
LOCAL cDesc2    := STR0002 // ""
LOCAL cDesc3    := ""
LOCAL wnrel

PRIVATE aReturn  := { STR0006, 1,STR0007, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
PRIVATE aLinha   := { }
PRIVATE cPerg    := "CTR650"
PRIVATE nomeprog := "CTBR650"
PRIVATE nLastKey := 0
PRIVATE tamanho  := "P"

PRIVATE titulo  := STR0003 // "Cadastro de Historico"
PRIVATE cabec1	:= ""  
PRIVATE cabec2 	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros       							³
//³ mv_par01    Codigo Historico De    									³
//³ mv_par02    Codigo Historico Ate   									³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

pergunte(cPerg,.F.)

wnrel := NomeProg
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,Tamanho,,.F.)

If nLastKey == 27
	Return
End

SetDefault( aReturn,cString )

If nLastKey == 27
   Return
Endif

RptStatus({|lEnd| Ctr650Imp(@lEnd,wnRel,cString,aOrd)})

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Ctr650Imp³ Autor ³ Simone Mie Sato       ³ Data ³ 31/01/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime o relatorio do cadastro de historico               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctr650IMP(lEnd,wnRel,cString)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Ctr650Imp(lEnd,wnRel,cString,aOrd)

Local aFormat 	:= {}
Local aArquivos	:= {}
Local CbTxt
Local cbCont
Local cCodHist	:= ""                                    
Local cLinha
Local cCondicao
Local cArqTmp
Local oMemo             
Local nOrdem
Local nTamDesc	:= 0
Local limite	:= 80
Local nCont		:= 0
Local l1St	:= .T.

#DEFINE COL_TRACO00  	000
#DEFINE COL_CODIGO   	002
#DEFINE COL_TRACO01  	010
#DEFINE COL_TIPOHIST 	012
#DEFINE COL_TRACO02  	018
#DEFINE COL_DESCRI   	019
#DEFINE COL_TRACO03  	079

/*
| CODIGO  | TIPO | DESCRICAO                                                    |
012345678901234567890123456789012345678901234567890123456789012345678901234567890
                                                                                                                                                                                                            
*/
cabec1  := STR0004 // "| CODIGO  | TIPO | DESCRICAO                                                    |"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbTxt   := SPACE(10)
cbCont  := 0
li      := 80
m_pag   := 1
cLinha	:= "+" + Replicate("-",(limite-2)) + "+"


// Verifica ordem a ser impressa                                
nOrdem := aReturn[8]
IF nOrdem == 1
	dbSelectArea("CT8")
	dbSetOrder(1)
	dbSeek(xFilial("CT8")+mv_par01,.T.)
	cCondicao	:=	"CT8_FILIAL == xFilial('CT8') .And. CT8_HIST <= mv_par02 .And. !Eof()"
	Titulo      += (STR0011 + aOrd[1])
Else
	aArquivos 	:= Ctr650Tmp()
	cArqTmp 	:= aArquivos[1]
	cIndex		:= aArquivos[2]
	cCondicao 	:= "!Eof()"
	dbSelectArea("cArqTmp")
	dbSetOrder(1)
	dbGoTop()
	Titulo      += (STR0011 + aOrd[2])
EndIf

SetRegua(RecCount())	

While &cCondicao
        
	If lEnd
		@PROW()+1,001 PSAY STR0005 // "CANCELADO PELO OPERADOR"
		Exit
	End       
	
	IncRegua()	
    
	If li > 58
		CtCGCCabec(,,,Cabec1,Cabec2,dDataBase,Titulo,,"2",Tamanho)	
	End        

   	@li,COL_TRACO00	PSAY cLinha
   	li++
		
	If nOrdem == 1 			// Nao usa o arquivo temporario -> Ordem por Codigo
		If CT8_IDENT == "I"	//Se for Historico Inteligente
			If CT8_SEQUEN = '000001'                        
				cCodHist	:= CT8_HIST
				dbSkip()                                     
				While !Eof() .And. CT8_HIST == cCodHist .And. CT8_IDENT == 'I'
					IF CT8_DESC <> "<<EOL()>>"
				   		Aadd(aFormat,CT8_DESC)
				   	ENDIF	
					dbSkip()
				Enddo
		
			If l1St
				oMemo:=MsHGet():New(110,001,144,35,,aFormat,,.F.) 
				l1St := .F.
			Endif
			
				For nCont := 1 to Len(aFormat) 			
					@li,COL_TRACO00		PSAY "|"     
					If nCont == 1
						@li,COL_CODIGO		PSAY cCodHist
					EndIf
					@li,COL_TRACO01		PSAY "|"
					If nCont == 1
						@li,COL_TIPOHIST	PSAY "I"
					EndIf										
					@li,COL_TRACO02		PSAY "|"	
					@li,COL_DESCRI		PSAY Subst(aFormat[nCont],9,len( Alltrim( aFormat[nCont] ) )- 11 )
					@li,COL_TRACO03		PSAY "|"	
					li++
	        	Next
	        	@li,COL_TRACO00		PSAY cLinha
	        	li++
	        	aFormat	:= {}
			EndIf
		Else	//Se for Historico Padrao
			@li,COL_TRACO00		PSAY "|"
			@li,COL_CODIGO		PSAY CT8_HIST
			@li,COL_TRACO01		PSAY "|"
			@li,COL_TIPOHIST	PSAY CT8_IDENT
			@li,COL_TRACO02		PSAY "|"	
			@li,COL_DESCRI		PSAY CT8_DESC		
			@li,COL_TRACO03		PSAY "|"	      
			li++
	       	@li,COL_TRACO00		PSAY cLinha
	       	li++
	       	dbSkip()
		EndIf	       		
	Else	       	// Usa o arquivo temporario
		@li,COL_TRACO00		PSAY "|"
		@li,COL_CODIGO		PSAY CT8_HIST
		@li,COL_TRACO01		PSAY "|"
		@li,COL_TIPOHIST	PSAY CT8_IDENT
		@li,COL_TRACO02		PSAY "|"	
		@li,COL_DESCRI		PSAY CT8_DESC		
		@li,COL_TRACO03		PSAY "|"	      
		li++
       	@li,COL_TRACO00		PSAY cLinha
       	li++	
       	dbSkip()		
	EndIf
EndDo
       
If li < 59
	Roda(cbcont,cbtxt,Tamanho)
End

If nOrdem == 2
	dbSelectArea("cArqTmp")
	Set Filter To
	dbCloseArea() 
	If Select("cArqTmp") == 0
		If _oCtbr650 <> Nil
			_oCtbr650:Delete()
			_oCtbr650 := Nil
		Endif
	EndIF	
EndIf

dbSelectArea("CT8")
dbSetOrder(1)

If aReturn[5] = 1
	Set Printer To
	dbCommitAll()
	Ourspool(wnrel)
End

MS_FLUSH()

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Ctr650Tmp³ Autor ³ Simone Mie Sato       ³ Data ³ 25/04/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera arquivo temporario para ordem = descricao             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctr650Tmp()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ctr650Tmp()

Local aCampos 	:= {}
Local aFormat	:= {}
Local cCodHist
Local cIdent
Local cTexto
Local cArqTmp
Local cChave
Local cIndex
Local oMemo

aCampos := 	{{ "CT8_HIST"	, "C", 03, 0 },;  	// Codigo do Historico
			 { "CT8_DESC"	, "C", 60, 0 },;	// Descricao	
			 { "CT8_IDENT"  , "C", 01, 0 }}		// Identificador de tipo de historico

If _oCtbr650 <> Nil
	_oCtbr650:Delete()
	_oCtbr650 := Nil
Endif

_oCtbr650 := FWTemporaryTable():New( "cArqTmp" )  
_oCtbr650:SetFields(aCampos) 
_oCtbr650:AddIndex("1", {"CT8_DESC","CT8_HIST"})

//------------------
//Criação da tabela temporaria
//------------------
_oCtbr650:Create()

dbSelectArea("CT8")
dbSetOrder(1)
dbSeek(xFilial()+mv_par01,.t.)
//cria objeto fora do laco (while)
aAdd(aFormat, " ")
oMemo:=MsHGet():New(110,001,144,35,,aFormat,,.F.) 

While !Eof() .And. CT8->CT8_FILIAL == xFilial('CT8') .And. CT8->CT8_HIST <= mv_par02

	If CT8->CT8_IDENT == "I"	//Se for Historico Inteligente
		If CT8->CT8_SEQUEN = '000001'                        
			cCodHist	:= CT8->CT8_HIST
			cIdent		:= CT8->CT8_IDENT
			dbSkip()                                     
			While !Eof() .And. CT8->CT8_HIST == cCodHist .And. CT8->CT8_IDENT == 'I'
				Aadd(aFormat,CT8->CT8_DESC)
				dbSkip()
			Enddo
			oMemo:Restart(aFormat)			                                            
			cTexto:=oMemo:GetText() 
			aFormat	:= {}		
			dbSelectArea("cArqTmp")
			dbSetOrder(1)
			// Só grava os primeiros 60 caracteres do historico, pois o que se quer é colocar
			// em ordem alfabetica o inicio do historico
			dbAppend()
			Replace cArqTmp->CT8_HIST 	With cCodHist
			Replace cArqTmp->CT8_DESC 	With Substr(cTexto,1,60)
			Replace cArqTmp->CT8_IDENT  With cIdent
			dbSelectArea("CT8")
			dbSetOrder(1)
		EndIf	
	Else
		dbSelectArea("cArqTmp")
		dbAppend()
		Replace cArqTmp->CT8_HIST 	With CT8->CT8_HIST
		Replace cArqTmp->CT8_DESC 	With Substr(CT8->CT8_DESC,1,60)
		Replace cArqTmp->CT8_IDENT  With CT8->CT8_IDENT
		dbSelectArea("CT8")
		dbSetOrder(1)
		dbSkip()		
	EndIf
EndDo	

FreeObj(oMemo)

Return {cArqTmp,cIndex}
