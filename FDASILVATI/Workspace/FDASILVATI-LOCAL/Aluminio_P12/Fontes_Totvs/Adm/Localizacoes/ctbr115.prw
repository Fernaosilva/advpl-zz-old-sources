#INCLUDE "ctbr115.ch"
#Include "PROTHEUS.Ch"

// 17/08/2009 -- Filial com mais de 2 caracteres

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBR115   ºAutor  ³Marcello Gabriel    ºFecha ³  24/04/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Livro Diario geral ordenado por lancamento.                 º±±
±±º          ³Localizacao.                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Modulo Contabilidade Gerencial                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTBR115()

Private titulo		:= ""
Private nomeprog	:= "CTBR115"
PRIVATE aSelFil   		:= {} 

If FindFunction("TRepInUse") .And. TRepInUse() 
	aSelFil := AdmGetFil(,,,,.F.) 
	CTBR115R4()
Else
	Return CTBR115R3()
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CTBR115R4 ³ Autor³ Daniel Sakavicius	 	³ Data ³ 14/08/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Livro Diario geral ordenado por lancamento - R4            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CTBR115R4										  		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGACTB                                    				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBR115R4()                           

PRIVATE CPERG	   		:= "CTR115"    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Interface de impressao                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport := ReportDef()      

IF Valtype( oReport ) == 'O'
	If ! Empty( oReport:uParam )
		Pergunte( oReport:uParam, .F. )
	EndIf	

	oReport :PrintDialog()      
Endif

oReport := nil

Return                                

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Daniel Sakavicius     ³ Data ³ 14/08/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Esta funcao tem como objetivo definir as secoes, celulas,   ³±±
±±³          ³totalizadores do relatorio que poderao ser configurados     ³±±
±±³          ³pelo relatorio.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGACTB                                  		  		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()  

Local aArea	  	 	:= GetArea()   
Local CREPORT		:= "CTBR115"
Local CTITULO		:= OemToAnsi(STR0002)		// Emissao do Diario Geral
Local CDESC			:= OemToAnsi(STR0001)		//"Este programa irá imprimir o Livro Diário, ordenado por lancamento contabil."
Local cPerg			:= "CTR115"
Local aTamData		:= TAMSX3("CT2_DATA")    
Local aTamDoc		:= TAMSX3("CT2_DOC")
Local aTamLinha		:= TAMSX3("CT2_LINHA")
Local aTamConta		:= TAMSX3("CT1_CONTA")    
Local aTamDesc		:= TAMSX3("CT1_DESC01")  
Local aTamVal		:= TAMSX3("CT2_VALOR")
Local aTamHist		:= TAMSX3("CT2_HIST")
Local aTamCD		:= TAMSX3("CT2_CCD")
Local aTamCC		:= TAMSX3("CT2_CCC")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport	:= TReport():New( CREPORT,CTITULO,CPERG, { |oReport| ReportPrint( oReport ) }, CDESC ) 

oReport:SetTotalInLine(.F.)
oReport:SetLandscape() 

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
oSection1  := TRSection():New( oReport, STR0022, {"CT2"},, .F., .F. )    //"Lançamentos"

TRCell():New( oSection1, "CT2_DATA"		,"CT2" ,/*Titulo*/,/*Picture*/,aTamData[1]/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CT2_LOTE"		,	    ,STR0028/*Titulo*/,/*Picture*/,6/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)			//"Lote"
TRCell():New( oSection1, "CT2_SBLOTE"		,	    ,STR0029/*Titulo*/,/*Picture*/,3/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)			//"SubLote"
TRCell():New( oSection1, "CT2_DOC"		,"CT2" ,/*Titulo*/,/*Picture*/,aTamDoc[1]/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CT2_LINHA"	,"CT2" ,STR0023/*Titulo*/,/*Picture*/,aTamLinha[1]/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)		//"Seq"
TRCell():New( oSection1, "CCONTADD"		,	    ,STR0024/*Titulo*/,/*Picture*/,aTamConta[1]/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)		//"Conta Debito"
TRCell():New( oSection1, "CDESCDD"		,	    ,STR0021+" "+STR0007/*Titulo*/,/*Picture*/,aTamDesc[1]/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)		//"Descrição Debito"
TRCell():New( oSection1, "CCONTADC"		,	    ,STR0025/*Titulo*/,/*Picture*/,aTamConta[1]/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)		//"Conta Credito"
TRCell():New( oSection1, "CDESCDC"		,	    ,STR0021+" "+STR0008/*Titulo*/,/*Picture*/,aTamDesc[1]/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)		//"Descrição Credito"
TRCell():New( oSection1, "CVALDEB"		, 	    ,STR0007/*Titulo*/,"@E 999,999,999.99"/*Picture*/,aTamVal[1]/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CVALCRED"		,	    ,STR0008/*Titulo*/,"@E 999,999,999.99"/*Picture*/,aTamVal[1]/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CT2_HIST"		,"CT2" ,/*Titulo*/,/*Picture*/,aTamHist[1]/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "CCD"			,	    ,STR0026/*Titulo*/,/*Picture*/,aTamCD[1]/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)		//"C Custo Déb."
TRCell():New( oSection1, "CDESCCD"		,	    ,STR0021/*Titulo*/,/*Picture*/,20/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)		//"Descricao C Custo Déb."
TRCell():New( oSection1, "CCC"			,	    ,STR0027/*Titulo*/,/*Picture*/,aTamCC[1]/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)		//"C Custo Cred."
TRCell():New( oSection1, "CDESCCC"		,	    ,STR0021/*Titulo*/,/*Picture*/,20/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)		//"Descricao C Custo Cred."

oSection1:Cell("CCD"   ) :Disable()
oSection1:Cell("CDESCCD"):Disable()
oSection1:Cell("CCC"   ) :Disable()
oSection1:Cell("CDESCCC"):Disable()

oSection1:SetTotalInLine(.F.)                                         
oSection1:SetLineBreak()

oReport:SetUseGC(.f.)
Return(oReport)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³ Daniel Sakavicius	³ Data ³ 14/08/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime o relatorio definido pelo usuario de acordo com as  ³±±
±±³          ³secoes/celulas criadas na funcao ReportDef definida acima.  ³±±
±±³          ³Nesta funcao deve ser criada a query das secoes se SQL ou   ³±±
±±³          ³definido o relacionamento e filtros das tabelas em CodeBase.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportPrint(oReport)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³EXPO1: Objeto do relatório                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint( oReport )  

Local oSection1 	:= oReport:Section(1)       
Local cMascara 		:= GetMv("MV_MASCARA")         
Local i				:= 0     
Local lImpLivro		:= .F.
Local lImpTermos	:= .F.
Local cChave		:= ''
Local cFilter		:= ''

IF cPaisLoc $ "ARG"
	lImpLivro	:= (mv_par09==1 .or. mv_par09==2)
	lImpTermos	:= (mv_par09==2 .or. mv_par09==3)
Endif

aCtbMoeda := CtbMoeda( mv_par03 )
If Empty( aCtbMoeda[1] )
	Help( " " , 1 , "NOMOEDA" )
	Return
Endif

Titulo := STR0005 //"Livro Diario Geral "
Titulo += If(Empty(mv_par01),"",STR0018+Dtoc(mv_par01)) //" de "
Titulo += If(Empty(mv_par02),"",STR0019+Dtoc(mv_par02)) //" a "
Titulo += " ("+STR0006+Alltrim(aCtbMoeda[2])+")" //"lancamentos em " 

oReport:SetCustomText( {|| CtCGCCabTR(,,,,,mv_par02,titulo,,,,,oReport) } )

For i:=1 to LEN(aSelFil)
	cFilter+="CT2->CT2_FILIAL =='" + xFilial("CT2",aSelFil[i])	+"' .or. "
Next
If len(aSelFil) >0
	cFilter:="("+ left(cFilter,len(cFilter)-5)+") .and. " 
Endif
 
cFilter += "(DTOS(CT2->CT2_DATA) >=  '" + DTOS(mv_par01) + "' .and. "
cFilter += "DTOS(CT2->CT2_DATA) <=  '" + DTOS(mv_par02) + "' .and. "
cFilter += "CT2->CT2_MOEDLC  =  '" + mv_par03 + "')  "

oSection1:SetFilter( cFilter )       

oSection1:Cell("CT2_LOTE"):SetBlock( { || CT2_LOTE } )  
oSection1:Cell("CT2_SBLOTE"):SetBlock( { || CT2_SBLOTE } )	   

oSection1:Cell("CCONTADD"):SetBlock( { || MascaraCTB(CT2_DEBITO ) } )  
oSection1:Cell("CCONTADC"):SetBlock( { || MascaraCTB(CT2_CREDITO) } )		

oSection1:Cell("CDESCDD" ):SetBlock( { || CT1->(MsSeek(xFilial("CT1")+CT2->CT2_DEBITO)),;
														 CT1->CT1_DESC01 } )

oSection1:Cell("CDESCDC" ):SetBlock( { || CT1->(MsSeek(xFilial("CT1")+CT2->CT2_CREDITO)),;
														 CT1->CT1_DESC01 } )

oSection1:Cell("CVALDEB" ):SetBlock( { || Iif(CT2_DC=="1",CT2_VALOR,Iif(CT2_DC=="3",CT2_VALOR,0)) } )		
oSection1:Cell("CVALCRED"):SetBlock( { || Iif(CT2_DC=="2",CT2_VALOR,Iif(CT2_DC=="3",CT2_VALOR,0)) } )	   

If Valtype( mv_par11 ) == 'N'  .And. mv_par11 == 1		//Imprime Centro de Custo?

	oSection1:Cell("CCD"   ) :Enable()
	oSection1:Cell("CDESCCD"):Enable()
	oSection1:Cell("CCC"   ) :Enable()
	oSection1:Cell("CDESCCC"):Enable()
	
	TRPosition():New(oSection1,"CTT",1,{|| xFilial("CTT")+Iif(CT2->CT2_DC=="1",CT2->CT2_CCD,CT2->CT2_CCC) })
	oSection1:Cell("CCD"   ) :SetBlock( { || CT2->CT2_CCD } )
	oSection1:Cell("CDESCCD"):SetBlock( { || CTT->(MsSeek(xFilial("CTT")+CT2->CT2_CCD)),CTT->CTT_DESC01 } )		
	oSection1:Cell("CCC"   ) :SetBlock( { || CT2->CT2_CCC } )		
	oSection1:Cell("CDESCCC"):SetBlock( { || CTT->(MsSeek(xFilial("CTT")+CT2->CT2_CCC)),CTT->CTT_DESC01 } )			                                              
EndIf

oBreak1 := TRBreak():New( oSection1, { || CT2->(DTOS(CT2_DATA)+CT2_DOC)}, STR0011 )			//"Total lancamento ==>"	
oBreak2 := TRBreak():New( oSection1, { || CT2->CT2_DATA }, STR0012 )	 							//"Total dia "
oBreak3 := TRBreak():New( oSection1, { || Substr(CT2->(DTOS(CT2_DATA)),5,2) }, STR0013 )	//"Total do mes "	

oReport:SetTotalText(STR0015)		//"Total geral ==>"
	           
oFunc1 := TRFunction():New( oSection1:Cell("CVALDEB" ), , "SUM", oBreak1, , , , .F.,.F. )
oFunc2 := TRFunction():New( oSection1:Cell("CVALCRED"), , "SUM", oBreak1, , , , .F.,.F. )
oFunc1 := TRFunction():New( oSection1:Cell("CVALDEB" ), , "SUM", oBreak2, , , , .F.,.F. )
oFunc2 := TRFunction():New( oSection1:Cell("CVALCRED"), , "SUM", oBreak2, , , , .F.,.F. )
oFunc1 := TRFunction():New( oSection1:Cell("CVALDEB" ), , "SUM", oBreak3, , , , .F.,.T. )
oFunc2 := TRFunction():New( oSection1:Cell("CVALCRED"), , "SUM", oBreak3, , , , .F.,.T. )

oSection1:Print()

If lImpTermos   //impressao dos termos de abertura e encerramento
	cArqAbert := GetMv( "MV_LDIARAB" )
	cArqEncer := GetMv( "MV_LDIAREN" )

	dbSelectArea("SM0")
	aVariaveis:={}

	For i:=1 to FCount()	
		If FieldName(i) == "M0_CGC"
			AADD(aVariaveis,{FieldName(i),Transform(FieldGet(i),"@R 99.999.999/9999-99")})
		Else
            If FieldName(i) == "M0_NOME"
                Loop
            EndIf
			AADD(aVariaveis,{FieldName(i),FieldGet(i)})
		Endif
	Next

	dbSelectArea( "SX1" )

    cChave := Padr( "CTR115" , Len( x1_grupo ) , ' ' )

	dbSeek( cChave + "01" )
	While ( SX1->X1_GRUPO == cChave ) .And. ! SX1->( Eof() )
		AADD( aVariaveis,{Rtrim(Upper(X1_VAR01)),&(X1_VAR01)})

		SX1->( dbSkip() )
	EndDo

	If ! File( cArqAbert )
		aSavSet   := __SetSets()
		cArqAbert := CFGX024(,STR0016) // Editor de Termos de Livros //"Diario Geral."
		__SetSets( aSavSet )

		Set(24,Set(24),.t.)
	Endif

	If ! File( cArqEncer )
		aSavSet	  := __SetSets()
		cArqEncer := CFGX024(,STR0016) // Editor de Termos de Livros //"Diario Geral."
		__SetSets( aSavSet )

		Set(24,Set(24),.t.)
	Endif

	If cArqAbert # NIL
		oReport:EndPage()

		ImpTerm2(cArqAbert,aVariaveis,,,,oReport)				
	Endif

	If cArqEncer # NIL
		oReport:EndPage()

		ImpTerm2(cArqEncer,aVariaveis,,,,oReport)				
	Endif	 
Endif
                                                         
Return

/*
-------------------------------------------------------- RELEASE 3 -------------------------------------------------------------
*/
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBR115R3 ºAutor  ³Marcello Gabriel    ºFecha ³  24/04/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Livro Diario geral ordenado por lancamento.                 º±±
±±º          ³Localizacao.                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Modulo Contabilidade Gerencial                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTBR115R3()

Local WnRel
Local aCtbMoeda	:={}
Local cString	:= "CT2"
Local cDesc1 	:= OemToAnsi(STR0001) //"Este programa ir  imprimir o Livro Di rio, ordenado por lancamento contabil."
Local cDesc2	:= ""
Local cDesc3	:= ""
Local Titulo 	:= OemToAnsi(STR0002) //"Emision do Diario Geral"

Private Tamanho		:= "G"
Private aReturn 	:= { OemToAnsi(STR0003), 1,OemToAnsi(STR0004), 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"
Private nomeprog	:= "CTBR115"
Private aLinha  	:= {}
Private nLastKey	:= 0
Private cPerg   	:= "CTR115"
Private cTitCab		:= STR0005 //"Livro Diario Geral "
Private cMoeda		:= ""
Private cbtxt := Space(10)
Private cbcont:= 0

Pergunte(cPerg,.F.)

wnrel:=nomeprog
wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho,,.F.)
If nLastKey = 27
	DbClearFilter()
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se usa Set Of Books + Plano Gerencial (Se usar Plano³
	//³ Gerencial -> montagem especifica para impressao)		     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ct040Valid(mv_par04)
		aSetOfBook:=CTBSetOf(mv_par04)
		aCtbMoeda:=CtbMoeda(mv_par03)
		If Empty(aCtbMoeda[1])
			Help(" ",1,"NOMOEDA")
        Else
			SetDefault(aReturn,cString)
			If nLastKey = 27
				DbClearFilter()
			Else
				RptStatus({|lEnd| CTBR115Imp(@lEnd,wnRel,cString,aSetOfBook,aCtbMoeda)})
			Endif
		Endif
	Endif
Endif
Return 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBR115IMPºAutor  ³Marcello Gabriel    ºFecha ³  24/04/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao do Livro Diario                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³CTBR115                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTBR115Imp(lEnd,WnRel,cString,aSetOfBook,aCtbMoeda)
Local aCredito:={},aDebito:={}
Local nTotLDB,nTotLCR   //totais a debito e a credito por lancamento
Local nTotGDB,nTotGCR   //totais a debito e a credito (geral)
Local nTotDDB,nTotDCR   //totais a debito e a credito diarios
Local nTotMDB,nTotMCR	//totais a debito e a credito mensais
Local nLin,nG,nX,nValor,nMes,i
Local nPosVlrDb,nPosVlrCr
Local cLancam,cCpoVlr,cCondic,cCab,cAux
Local cEspaco			//espacos para separacao dos campos
Local cFilCT2
Local dDtInicial,dDtFinal,dDtDetal
Local lImpLivro,lImpTermos
Local nTamPag
Local nDif
Local lFirst := .T.

Private cMascara,cSeparador,cPicture

cSeparador:=""
cMascara:=""
If Empty(aSetOfBook[2])
	cMascara := GetMv("MV_MASCARA")
Else
	cMascara := RetMasCtb(aSetOfBook[2],@cSeparador)
EndIf
cPicture 	:= aSetOfBook[4]

CT1->(DbSetOrder(1))
CTT->(DbSetOrder(1))
DbSelectArea("CT2")
DbSetorder(1)
cFilCT2:=xFilial("CT2")
dDtInicial:=MV_PAR01
dDtFinal:=MV_PAR02
cCondic:="!Eof()"
If !Empty(dDtInicial)
	MsSeek(cFilCT2+Dtos(dDtInicial),.T.)
	cCondic	+=	" .and. DtoS(CT2_DATA)>='"+DtoS(dDtInicial)+"'"
Else
	MsSeek(cFilCT2,.T.)
Endif
If !Empty(dDtFinal)
	cCondic	+= " .and. DtoS(CT2_DATA)<='"+DtoS(dDtFinal)+"'"
Endif
SetRegua(Reccount())

cTitCab+=If(Empty(dDtInicial),"",STR0018+Dtoc(dDtInicial)) //" de "
cTitCab+=If(Empty(dDtFinal),"",STR0019+Dtoc(dDtFinal)) //" a "
cTitCab+=" ("+STR0006+Alltrim(aCtbMoeda[2])+")" //"lancamentos em "
nTotLDB:=0
nTotLCR:=0
nTotGDB:=0
nTotGCR:=0
nTotDDB:=0
nTotDCR:=0
nTotMDB:=0
nTotMCR:=0
nLin:=0
nTamPag:=55     //numero de linhas por pagina 
cLancam:=""
cEspaco:="  "	//espacos para separacao dos campos
aCredito:={}
aDebito:={}

m_pag:=mv_par06
cMoeda:=mv_par03
cCpoVlr:="CT2_VALOR"
nDif:=10**(-(TamSX3("CT2_VALOR")[2]))  //diferenca permitida para lancamentos desbalanceados
lImpLivro:=(mv_par09==1 .or. mv_par09==2)
lImpTermos:=(mv_par09==2 .or. mv_par09==3)

//campos do cabecalho
cCab1:=Padr(RetTitle("CT2_DATA"),10)+cEspaco
cCab1+=Padr(STR0017,TamSX3("CT2_LOTE")[1]+TamSX3("CT2_SBLOTE")[1]+1)+cEspaco //"Lote/SubLote"
cCab1+=Padr(RetTitle("CT2_DOC"),TamSX3("CT2_DOC")[1])+cEspaco
cCab1+=Padr(RetTitle("CT2_SEQLAN"),TamSX3("CT2_SEQLAN")[1])+cEspaco
cCab1+=Padr(RetTitle("CT1_CONTA"),TamSX3("CT1_CONTA")[1]+Len(cMascara)-1)+cEspaco
cCab1+=Padr(STR0021,35)+cEspaco //"Descricao"
nPosVlrDb:=Len(cCab1)
cCab1+=Padl(STR0007,Len(Transform(0.00,PesqPict("CT2",cCpoVlr))))+cEspaco //"Debito"
nPosVlrCr:=Len(cCab1)
cCab1+=Padl(STR0008,Len(Transform(0.00,PesqPict("CT2",cCpoVlr))))+cEspaco //"Credito"
cCab1+=Padr(RetTitle("CT2_HIST"),TamSX3("CT2_HIST")[1])+cEspaco

If Valtype( mv_par11 ) == 'N'  .And. mv_par11 == 1		//Imprime Centro de Custo?
	cCab1+=Padr(RetTitle("CTT_CUSTO"),TamSX3("CTT_CUSTO")[1])+cEspaco
	cCab1+=Padr(STR0021,22)
Endif

While &cCondic .and. !lEnd .and. CT2_FILIAL==cFilCT2 .and. lImpLivro
	If m_pag>mv_par07
		m_pag:=mv_par08
	Endif
	If !lFirst
		Roda(cbcont,cbtxt,Tamanho)
	Endif
	CtCGCCabec(.F.,.F.,.F.,cCab1,"",MV_PAR02,cTitCab,,"2",Tamanho)
	lFirst	:=	.F.
	nLin:=Prow()+1
	If nTotLDB<>0 .or. nTotLCR<>0
		cAux:=STR0009 //"De transporte ==>"
		@nLin,nPosVlrDb-Len(cAux)-1 Psay cAux
		@nLin,nPosVlrDb Psay nTotLDB Picture PesqPict("CT2",cCpoVlr)
		@nLin,nPosVlrCr Psay nTotLCR Picture PesqPict("CT2",cCpoVlr)
		nLin+=2
	Endif
	While &cCondic .and. !lEnd .and. CT2_FILIAL==cFilCT2 .and. nLin<nTamPag
		cLancam:=Dtos(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC
		dDtDetal:=CT2_DATA
		nMes:=Month(dDtDetal)
	 	While &cCondic .and. !lEnd .and. CT2_FILIAL==cFilCT2 .and. Dtos(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC==cLancam
	 		If CT2_TPSALD==mv_par05 .or. (mv_par05$"* ")
			 	nValor := CT2_VALOR
			 	If nValor<>0 .and. CT2_MOEDLC==mv_par03
			 		If CT2_DC$"13" //debito ou duplo lancamento
				 		Aadd(aDebito,{CT2_DATA,CT2_LOTE,CT2_SBLOTE,CT2_DOC,CT2_SEQLAN,CT2_DEBITO,nValor,CT2_HIST,CT2_CCD})
				 		nTotLDB+=nValor
					Endif
					If CT2_DC$"23"  //credito ou duplo lancamento
						Aadd(aCredito,{CT2_DATA,CT2_LOTE,CT2_SBLOTE,CT2_DOC,CT2_SEQLAN,CT2_CREDITO,nValor,CT2_HIST,CT2_CCC})
				 		nTotLCR+=nValor
					Endif	
				Endif
			Endif
			IncRegua()
			DbSkip()
		Enddo
		If Dtos(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC<>cLancam  .or. CT2_FILIAL<>cFilCT2
		    If mv_par10==1 .or. Abs(nTotLDB-nTotLCR)>nDif 
				nG:=Len(aDebito)
				nX:=0
				nTotLDB:=0
				nTotLCR:=0
				While nX<nG .and. !lEnd
					If nLin>=nTamPag
						If m_pag>mv_par07
							m_pag:=mv_par08
						Endif
						If !lFirst
							Roda(cbcont,cbtxt,Tamanho)
						Endif
						CtCGCCabec(.F.,.F.,.F.,cCab1,"",MV_PAR02,cTitCab,,"2",Tamanho)
						lFirst	:=	.F.
						nLin:=Prow()+1
						cAux:=STR0009 //"De transporte ==>"
						@nLin,nPosVlrDb-Len(cAux)-1 Psay cAux
						@nLin,nPosVlrDb Psay nTotLDB Picture PesqPict("CT2",cCpoVlr)
						@nLin,nPosVlrCr Psay nTotLCR Picture PesqPict("CT2",cCpoVlr)
						nLin+=2
					Endif
					While nX<nG .and. nLin<nTamPag .and. !lEnd
						nX++
						nLin:=CTBR115LIN(nLin,cEspaco,"D",cMascara,cSeparador,aDebito[nX][1],aDebito[nX][2],aDebito[nX][3],aDebito[nX][4],aDebito[nX][5],aDebito[nX][6],aDebito[nX][7],aDebito[nX][8],aDebito[nX][9])
						nTotLDB+=aDebito[nX][7]		//acumulo total credito lancamento
						nTotDDB+=aDebito[nX][7]		//acumulo total credito diario
						nTotMDB+=aDebito[nX][7]		//acumulo total debito mensal
						nTotGDB+=aDebito[nX][7]		//acumulo total credtio geral
					Enddo 
					If nX<nG
						cAux:=STR0010 //"A transportar ==>"
						@++nLin,nPosVlrDb-Len(cAux)-1 Psay cAux
						@nLin,nPosVlrDb Psay nTotLDB Picture PesqPict("CT2",cCpoVlr)
						@nLin,nPosVlrCr Psay 0.00 Picture PesqPict("CT2",cCpoVlr)
					Endif
				Enddo
				nG:=Len(aCredito)
				nX:=0
				While nX<nG .and. !lEnd
					If nLin>=nTamPag
						If m_pag>mv_par07
							m_pag:=mv_par08
						Endif
						If !lFirst
							Roda(cbcont,cbtxt,Tamanho)
						Endif
						CtCGCCabec(.F.,.F.,.F.,cCab1,"",MV_PAR02,cTitCab,,"2",Tamanho)
						lFirst	:=	.F.
						nLin:=Prow()+1
						cAux:=STR0009
						@nLin,nPosVlrDb-Len(cAux)-1 Psay cAux
						@nLin,nPosVlrDb Psay nTotLDB Picture PesqPict("CT2",cCpoVlr)
						@nLin,nPosVlrCr Psay nTotLCR Picture PesqPict("CT2",cCpoVlr)
						nLin+=2
					Endif
					While nX<nG .and. nLin<nTamPag .and. !lEnd
						nX++
						nLin:=CTBR115LIN(nLin,cEspaco,"C",cMascara,cSeparador,aCredito[nX][1],aCredito[nX][2],aCredito[nX][3],aCredito[nX][4],aCredito[nX][5],aCredito[nX][6],aCredito[nX][7],aCredito[nX][8],aCredito[nX][9])					
						nTotLCR+=aCredito[nX][7]		//acumulo total credito lancamento
						nTotDCR+=aCredito[nX][7]		//acumulo total credito diario
						nTotMCR+=aCredito[nX][7]		//acumulo total debito mensal
						nTotGCR+=aCredito[nX][7]		//acumulo total credtio geral
					Enddo
					If nX<nG
						cAux:=STR0010
						@++nLin,nPosVlrDb-Len(cAux)-1 Psay cAux
						@nLin,nPosVlrDb Psay nTotLDB Picture PesqPict("CT2",cCpoVlr)
						@nLin,nPosVlrCr Psay nTotLCR Picture PesqPict("CT2",cCpoVlr)
					Endif
				Enddo
				If Abs(nTotLDB)+Abs(nTotLCR) > 0
					If Abs(nTotLDB-nTotLCR) > nDif
						cAux:=STR0020 //"ERRO ==>"
					Else
						cAux:=STR0011 //"Total Lancamento ==>"
					Endif
					@nLin,nPosVlrDb-Len(cAux)-1 Psay cAux
					@nLin,nPosVlrDb Psay nTotLDB Picture PesqPict("CT2",cCpoVlr)
					@nLin,nPosVlrCr Psay nTotLCR Picture PesqPict("CT2",cCpoVlr)
					nLin+=2
				Endif
			Endif
			aDebito={}
			aCredito={}
			nTotLDB:=0
			nTotLCR:=0
		Endif
		If CT2_DATA<>dDtDetal .or. CT2_FILIAL<>cFilCT2
			If nTotDDB<>0 .or. nTotDCR<>0
				cAux:=STR0012+Dtoc(dDtDetal)+" ==>" //"Total (dia "
				@nLin,nPosVlrDb-Len(cAux)-1 Psay cAux
				@nLin,nPosVlrDb Psay nTotDDB Picture PesqPict("CT2",cCpoVlr)
				@nLin,nPosVlrCr Psay nTotDCR Picture PesqPict("CT2",cCpoVlr)
				nTotDDB:=0
				nTotDCR:=0
				nLin+=2
				If nMes<>Month(CT2_DATA)
					If nLin > 59
						If !lFirst
							Roda(cbcont,cbtxt,Tamanho)
						Endif	
						CtCGCCabec(.F.,.F.,.F.,cCab1,"",MV_PAR02,cTitCab,,"2",Tamanho)
						lFirst	:=	.F.
					Endif
					cAux:=STR0013+strzero(nMes,2)+" ==>" //"Total do mes "
					@nLin,nPosVlrDb-Len(cAux)-1 Psay cAux
					@nLin,nPosVlrDb Psay nTotMDB Picture PesqPict("CT2",cCpoVlr)
					@nLin,nPosVlrCr Psay nTotMCR Picture PesqPict("CT2",cCpoVlr)
					nTotMDB:=0
					nTotMCR:=0
					nLin++
				Endif
				nLin++
			Endif
		Endif
	Enddo
Enddo
If lEnd
	nLin+=2
	@nLin,000 Psay STR0014 //"* * *   I M P R E S S A O   C A N C E L A D A   * * *"
	lImpTermos:=.F.
Else
	If nTotGDB<>0 .or. nTotGCR<>0
		If nLin > 59
			If !lFirst
					Roda(cbcont,cbtxt,Tamanho)
			Endif	
			CtCGCCabec(.F.,.F.,.F.,cCab1,"",MV_PAR02,cTitCab,,"2",Tamanho)
			lFirst	:=	.F.
		Endif
		cAux:=STR0015 //"Total Geral ==>"
		@nLin,nPosVlrDb-Len(cAux)-1 Psay cAux
		@nLin,nPosVlrDb Psay nTotGDB Picture PesqPict("CT2",cCpoVlr)
		@nLin,nPosVlrCr Psay nTotGCr Picture PesqPict("CT2",cCpoVlr)
		nTotGDB:=0
		nTotGCR:=0
		Roda(cbcont,cbtxt,Tamanho)
	Endif
Endif
If lImpTermos   //impressao dos termos de abertura e encerramento
	cArqAbert:=GetMv("MV_LDIARAB")
	cArqEncer:=GetMv("MV_LDIAREN")
	dbSelectArea("SM0")
	aVariaveis:={}
	For i:=1 to FCount()	
		If FieldName(i)=="M0_CGC"
			AADD(aVariaveis,{FieldName(i),Transform(FieldGet(i),"@R 99.999.999/9999-99")})
		Else
            If FieldName(i)=="M0_NOME"
                Loop
            EndIf
			AADD(aVariaveis,{FieldName(i),FieldGet(i)})
		Endif
	Next
	dbSelectArea("SX1")
	dbSeek(padr( "CTR115" , Len(x1_grupo) , ' ' )+"01")
	While SX1->X1_GRUPO==padr( "CTR115" , Len(x1_grupo) , ' ' )
		AADD(aVariaveis,{Rtrim(Upper(X1_VAR01)),&(X1_VAR01)})
		dbSkip()
	End
	If !File(cArqAbert)
		aSavSet:=__SetSets()
		cArqAbert:=CFGX024(,STR0016) // Editor de Termos de Livros //"Diario Geral."
		__SetSets(aSavSet)
		Set(24,Set(24),.t.)
	Endif
	If !File(cArqEncer)
		aSavSet:=__SetSets()
		cArqEncer:=CFGX024(,STR0016) // Editor de Termos de Livros //"Diario Geral."
		__SetSets(aSavSet)
		Set(24,Set(24),.t.)
	Endif
	If cArqAbert#NIL
		ImpTerm(cArqAbert,aVariaveis,AvalImp(132))
	Endif
	If cArqEncer#NIL
		ImpTerm(cArqEncer,aVariaveis,AvalImp(132))
	Endif	 
Endif

If aReturn[5] = 1
	Set Printer To
	Commit
	Ourspool(wnrel)
End
MS_FLUSH()
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBR115LINºAutor  ³Marcello Gabriel    ºFecha ³  24/04/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime a linha detalhe do relatorio                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³CTBR115                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTBR115LIN(nLin,cEspaco,cTipo,cMascara,cSeparador,dData,cLote,cSbLote,cDoc,cSeqLan,cConta,nValor,cHist,cCC)
Local cCpo,cAux
          
CT1->(DbSeek(xFilial("CT1")+cConta)) 
CTT->(DbSeek(xFilial("CTT")+cCC))

@nLin,000 Psay Padr(Dtoc(dData),10) + cEspaco
cAux:=Trim(cLote)
If !Empty(cSBLote)
	cAux+="/"+Trim(cSbLote)
Endif
cAux:=Padr(cAux,TamSX3("CT2_LOTE")[1]+TamSX3("CT2_SBLOTE")[1]+1)
@nLin,Pcol() Psay cAux + cEspaco
@nLin,Pcol() Psay cDoc + cEspaco
@nLin,Pcol() Psay cSeqLan + cEspaco
@nLin,Pcol() Psay MascaraCTB(cConta,cMascara,Len(cConta)+Len(cMascara)-1,cSeparador)  + cEspaco
cAux:=&("CT1->CT1_DESC"+cMoeda)
@nLin,Pcol() Psay Left(cAux,35) + cEspaco
If cTipo=="D"
	@nLin,Pcol() Psay nValor Picture PesqPict("CT2","CT2_VALOR")
	@nLin,Pcol() Psay cEspaco
	@nLin,Pcol() Psay Space(Len(Transform(0.00,PesqPict("CT2","CT2_VALOR"))))
Else
	@nLin,Pcol() Psay Space(Len(Transform(0.00,PesqPict("CT2","CT2_VALOR"))))+cEspaco
	@nLin,Pcol() Psay nValor Picture PesqPict("CT2","CT2_VALOR")
Endif
@nLin,Pcol() Psay cEspaco
@nLin,Pcol() Psay cHist + cEspaco

If Valtype( mv_par11 ) == 'N'  .And. mv_par11 == 1		//Imprime Centro de Custo?
	If ! Empty(cCC)
		@nLin,Pcol() Psay cCC Picture PesqPict("CTT","CTT_CUSTO")
		@nLin,Pcol() Psay cEspaco
		cCpo:=&("CTT->CTT_DESC"+cMoeda)
		@nLin,Pcol() Psay Left(cCpo,22)
	Endif
Endif

nLin++

Return(nLin)
