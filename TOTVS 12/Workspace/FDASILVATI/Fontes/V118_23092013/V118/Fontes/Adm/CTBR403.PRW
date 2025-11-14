#Include "Ctbr403.Ch"
#Include "PROTHEUS.Ch"

Static lCtbIsCube := FindFunction("CtbIsCube")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Ctbr403	³ Autor ³ TOTVS             	³ Data ³ 09/06/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Razao por entidade                   			 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctbr403()                              			 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso    	 ³ Generico     											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBR403( cNomeConf ) 
PRIVATE titulo		:= ""
Private nomeprog	:= "CTBR403"
Private oReport		:= Nil
Private cPlano		:= "01" // Usado pela consulta padrao CV01
Private cCodigo		:= ""   // Usado pela consulta padrao CV01

CTBR403R4( cNomeConf )

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CTBR048R4 ³ Autor³ Daniel Sakavicius		³ Data ³ 01/08/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Balancete Analitico Sintetico Modelo 1 - R4                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CTBR048R4												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGACTB                                    				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBR403R4( cNomeConf )
//Cria matriz para armazenar os parametros do filtro por entidades

Private nQtdEntid	:= If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor
Private aEntidades 	:= {}	//Array( nQtdEntid * 2)  
Private aEstrCT0	:= {}            
Private aParCubo	:= {}            
Private cArqObjeto	:= ""
Private nTamCelulas	:= 0
Private aSelFil		:= {}

Default cNomeConf := 'CTBR403'

If !lCtbIsCube .And. !CtbIsCube()
	Return()
EndIf

DbSelectArea('CT0') 
DbSetOrder(1)
If DbSeek( xFilial('CT0') ) 
	While CT0->(!Eof()) .AND. xFilial('CT0') == CT0->CT0_FILIAL 
		If !Empty(CT0->CT0_CPOCHV)
			AADD( aEstrCT0,{ CT0->CT0_ID,TamSx3(CT0->CT0_CPOCHV)[1],CT0->CT0_DSCRES,CT0->CT0_F3ENTI } )	
			AADD( aEntidades , Space(TamSx3(CT0->CT0_CPOCHV)[1]) )		// Parametro entidade inicio		 
			AADD( aEntidades , Space(TamSx3(CT0->CT0_CPOCHV)[1]) )		// Parametro entidade fim			
		EndIf
		CT0->(DbSkip())   
	EndDo
EndIf           

CtbParCubo(.t.,cNomeConf)

oReport := ReportDef( cNomeConf )

If Valtype( oReport ) == 'O'
	If ! Empty( oReport:uParam )
		//Pergunte( oReport:uParam, .F. )
	EndIf	
	
	oReport:PrintDialog()      
Endif
	
oReport := Nil

Return                                

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Daniel Sakavicius		³ Data ³ 28/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Esta funcao tem como objetivo definir as secoes, celulas,   ³±±
±±³          ³totalizadores do relatorio que poderao ser configurados     ³±±
±±³          ³pelo relatorio.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGACTB                                    				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef( cNomeConf )
local aArea	   		:= GetArea()   
Local CREPORT		:= "CTBR403"
Local CTITULO		:= STR0006				   			// "Emissao do Relat. Conf. Dig. "
Local CDESC			:= OemToAnsi(STR0001)+OemToAnsi(STR0002)+OemToAnsi(STR0003)			// "Este programa ira imprimir o Relatorio para Conferencia"
Local CCOLBAR		:= "|"                   
Local aTamConta		:= TAMSX3("CT1_CONTA")    

Local aTamVal		:= TAMSX3("CT2_VALOR")
Local aTamDesc		:= TAMSX3("CT1_CONTA")
Local cPictVal 		:= PesqPict("CT2","CT2_VALOR")
Local nDecimais
Local cMascara		:= ""
Local cSeparador	:= ""
Local nTamConta		:= TAMSX3("CT1_CONTA")[1]
Local nTamEC05		:= TAMSX3("CV0_CODIGO")[1]
Local aSetOfBook
Local nMaskFator 	:= 1
Local aParam		:= {}
Local cPerg	   		:= "CTR403"  
Local nTamLote		:= Len(CriaVar("CT2_LOTE")+CriaVar("CT2_SBLOTE")+CriaVar("CT2_DOC")+CriaVar("CT2_LINHA"))
Local aHelpEng		:= {}
Local aHelpSpa 		:= {}
Local aHelpPor 		:= {} 
Local nQtdeEntid	:= Len(aEstrCT0)
Local lEntidade1	
Local lEntidade2	
Local lEntidade3	
Local lEntidade4	
Local lEntidade5	
Local lEntidade6	
Local lEntidade7	
Local lEntidade8	
Local lEntidade9	

aPergs              := {}

aAdd(aPergs,{"Data inicial              ?","¿Fecha de inicio    	  ?","Initial date      		?","mv_ch1","D",8,0,0,"G","" ,"mv_par01","" ,"" ,""  ,"01/01/2009","","","","","","","","","","","","","","","","","","","","","   ","","S"})
aAdd(aPergs,{"Data Final                ?","¿Fecha final          	  ?","Final Date       			?","mv_ch2","D",8,0,0,"G","" ,"mv_par02","" ,"" ,""  ,"31/12/2009","","","","","","","","","","","","","","","","","","","","","   ","","S"})
aAdd(aPergs,{"Moeda                     ?","¿ Moneda                  ?","Currency                  ?","mv_ch3","C",2,0,0,"G","" ,"mv_par03","" ,"" ,"" ,"" ,"" ,"" ,"" ,"","","","","","","","","","","","","","","","","","CTO","","S"})
aAdd(aPergs,{"Tipo de Saldo             ?","¿Tipo de Saldo            ?","Balance Type              ?","mv_ch4","C",1,0,0,"G","VldTpSald( MV_PAR04 , .T. )","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SLD","","S"})
aAdd(aPergs,{"Num.linhas p/ o Razão     ?","Num.linhas p/ o Razao     ?","Num.linhas p/ o Razão     ?","mv_ch5","N",2,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","","","S"})
aAdd(aPergs,{"Descricao na moeda        ?","¿Descricao na moeda       ?","Descricao na moeda        ?","mv_ch6","C",2,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","CTO","","S"}) 
aAdd(aPergs,{"Impr. Ate Entidade        ?","Impr. Ate Entidade        ?","Impr. Ate Entidade        ?","mv_ch7","C",2,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","CT0","","S"}) 
aAdd(aPergs,{"Seleciona filiais         ?","Seleciona filiais         ?","Seleciona filiais         ?","mv_ch8","N",1,0,0,"C","","mv_par08","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","S"})

DbSelectArea("SX1")
DbSetOrder(1)
AjustaSX1(CPERG,aPergs)

aHelpEng := {}
aHelpSpa := {}
aHelpPor := {} 
Aadd( aHelpPor, 'Data inicial que será considerada no' )
Aadd( aHelpPor, 'filtro.' )
Aadd( aHelpSpa, 'Fecha inicial que se considerara en' )  
Aadd( aHelpSpa, 'el filtro.' )
Aadd( aHelpEng, 'Start date to be considered in the' ) 
Aadd( aHelpEng, 'filter.' )
PutSX1Help("P." + CPERG + "01.",aHelpPor,aHelpEng,aHelpSpa)

aHelpEng := {}
aHelpSpa := {}
aHelpPor := {}  
Aadd( aHelpPor, 'Data final que será considerada no' )
Aadd( aHelpPor, 'filtro.' )
Aadd( aHelpSpa, 'Fecha final que se considerara en' )
Aadd( aHelpSpa, 'el filtro.' )
Aadd( aHelpEng, 'Final date to be considered in the' )
Aadd( aHelpEng, 'filter.' )
PutSX1Help("P." + CPERG + "02.",aHelpPor,aHelpEng,aHelpSpa)

aHelpEng := {}
aHelpSpa := {}
aHelpPor := {} 
Aadd( aHelpPor, 'Informe a moeda em que devem  ser') 
Aadd( aHelpPor, 'mostrados os valores.' )
Aadd( aHelpSpa, 'Informe la moneda en que se mostrar')
Aadd( aHelpSpa, 'los valores.' ) 
Aadd( aHelpEng, 'Enter the currency in which the value')
Aadd( aHelpEng, 'will be displayed.')
PutSX1Help("P." + CPERG + "03.",aHelpPor,aHelpEng,aHelpSpa)

aHelpEng := {}
aHelpSpa := {}
aHelpPor := {} 
Aadd(aHelpPor,"Informar o tipo de saldo que deve  " )
Aadd(aHelpPor,"ser considerado na impressão do    " )
Aadd(aHelpPor,"relatório.                         " )
Aadd(aHelpSpa,"Informar el tipo de saldo que      " )
Aadd(aHelpSpa," debe considerarse en la impresion " )
Aadd(aHelpSpa," del informe.                      " )
Aadd(aHelpEng,"Indicate balance type that must    " )
Aadd(aHelpEng,"be considered in report print.     " )
PutSX1Help("P." + CPERG + "04.",aHelpPor,aHelpEng,aHelpSpa)

aHelpEng := {}
aHelpSpa := {}
aHelpPor := {} 
Aadd(aHelpPor,"Informe a quantidade de linhas ")			
Aadd(aHelpPor,"que serao impressas em cada pag.")
Aadd(aHelpPor,"do diario.")

Aadd(aHelpEng,"Enter the number of rows to ")
Aadd(aHelpEng,"be printed in each daybook ")
Aadd(aHelpEng,"page.")

Aadd(aHelpSpa,"Indique la cantidad de lineas ")
Aadd(aHelpSpa,"que imprimiran en cada pag. ")
Aadd(aHelpspa,"del libro diario.") 
PutSX1Help("P." + CPERG + "05.",aHelpPor,aHelpEng,aHelpSpa)

aHelpEng := {}
aHelpSpa := {}
aHelpPor := {} 
Aadd(aHelpPor,"Informe a moeda para a descrição.")
Aadd(aHelpSpa,"Informe la moneda para la descripcion.")
Aadd(aHelpEng,"Indicate currency for description.")
PutSX1Help("P." + CPERG + "06.",aHelpPor,aHelpEng,aHelpSpa)

aHelpEng := {}
aHelpSpa := {}
aHelpPor := {} 
Aadd(aHelpPor,"Informe até qual entidade será impresso.")
Aadd(aHelpSpa,"Informe hasta que entidad se imprimira.")
Aadd(aHelpEng,"Indicate up to which entity will be")
Aadd(aHelpEng,"printed.")
PutSX1Help("P." + CPERG + "07.",aHelpPor,aHelpEng,aHelpSpa)

aHelpEng := {}
aHelpSpa := {}
aHelpPor := {}
aHelpPor :=	{"Selecione sim se deseja selecionar as",;
				" filiais. Selecione não para não"," selecionar as filiais."}                           
aHelpEng :=	{"Select Yes to select the branches."}
aHelpSpa :=	{"Seleccione sí si desea seleccionar las",;
				" sucursales.Seleccione no para no"," seleccionar las sucursales"}
PutSX1Help("P." + CPERG + "08.",aHelpPor,aHelpEng,aHelpSpa)

If !Pergunte(CPERG,.T.) 
	Return
EndIf 

If Val(Mv_par07) > nQtdeEntid
	Help( " " , 1 , "nQtdeEntid" ,, STR0057 + " :" + Mv_par07 ,3,0)  //"Entidade não parametrizado"
	Return
EndIf 

If Mv_Par05 < 10
	ShowHelpDlg("MINQTDELIN", {STR0058,STR0059},5,{STR0060,STR0061},5)     //"Valor informado inválido do"##"'Num. linhas p/ o razão'"##"Favor preencher uma quantidade"##"mínima de 10 linhas"
	Return
EndIf 

If Mv_Par08 == 1 
	aSelFil := AdmGetFil()
	If Len( aSelFil ) <= 0
		ShowHelpDlg("MINSELFIL", {STR0062},5,{STR0063},5)   //"Seleção de filial inválido."##"Favor selecionar no mínimo de uma filial."
		Return
	EndIf 
EndIf

lEntidade1	:= Val(Mv_par07) >=1 
lEntidade2	:= Val(Mv_par07) >=2
lEntidade3	:= Val(Mv_par07) >=3
lEntidade4	:= Val(Mv_par07) >=4
lEntidade5	:= Val(Mv_par07) >=5
lEntidade6	:= Val(Mv_par07) >=6
lEntidade7	:= Val(Mv_par07) >=7
lEntidade8	:= Val(Mv_par07) >=8
lEntidade9	:= Val(Mv_par07) ==9

aParCubo := CtbCfCubo(Mv_par07,cNomeConf)
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se usa Set Of Books + Plano Gerencial (Se usar Plano³
//³ Gerencial -> montagem especifica para impressao)	    	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSetOfBook := CTBSetOf( "" )
cMascara := RetMasCtb( aSetOfBook[2], @cSeparador )

If ! Empty( cMascara )
	nTamConta := aTamConta[1] + ( Len( Alltrim( cMascara ) ) / 2 )
Else
	nTamConta := aTamConta[1]
EndIf

cPicture := aSetOfBook[4]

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

//"Este programa tem o objetivo de emitir o Cadastro de Itens Classe de Valor "
//"Sera impresso de acordo com os parametros solicitados pelo"
//"usuario"
oReport	:= TReport():New( cReport,Capital(CTITULO),CPERG, { |oReport| /*Pergunte(cPerg , .F. ),*/ If(! ReportPrint( oReport ), oReport:CancelPrint(), .T. ) }, CDESC ) 
oReport:SetLandScape(.T.)
oReport:DisableOrientation()
oReport:SetEdit(.F.)     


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
oSection1  := TRSection():New( oReport, STR0027, {"cArqTmp"},, .F., .F. ) //"Plano de contas"                   

// Entidades
If lEntidade1
	TRCell():New( oSection1, "NIV01"	,,aEstrCT0[1][3]/*Titulo*/	,/*Picture*/, aEstrCT0[1][2] /*Tamanho*/, /*lPixel*/, {||cArqTmp->NIV01}/*CodeBlock*/  )
	nTamCelulas += oSection1:Cell("NIV01"):GetSize()	
EndIf	
If lEntidade2
	TRCell():New( oSection1, "NIV02"	,,aEstrCT0[2][3]/*Titulo*/	,/*Picture*/, aEstrCT0[2][2] /*Tamanho*/, /*lPixel*/, {||cArqTmp->NIV02}/*CodeBlock*/  )
	nTamCelulas += oSection1:Cell("NIV02"):GetSize()		
EndIf		
If lEntidade3
	TRCell():New( oSection1, "NIV03"	,,aEstrCT0[3][3]/*Titulo*/	,/*Picture*/, aEstrCT0[3][2] /*Tamanho*/, /*lPixel*/, {||cArqTmp->NIV03}/*CodeBlock*/  )
	nTamCelulas += oSection1:Cell("NIV03"):GetSize()		
EndIf		
If lEntidade4
	TRCell():New( oSection1, "NIV04"	,,aEstrCT0[4][3]/*Titulo*/	,/*Picture*/, aEstrCT0[4][2] /*Tamanho*/, /*lPixel*/, {||cArqTmp->NIV04}/*CodeBlock*/  )
	nTamCelulas += oSection1:Cell("NIV04"):GetSize()		
EndIf		
If lEntidade5
	TRCell():New( oSection1, "NIV05"	,,aEstrCT0[5][3]/*Titulo*/	,/*Picture*/, aEstrCT0[5][2] /*Tamanho*/, /*lPixel*/, {||cArqTmp->NIV05}/*CodeBlock*/  )
	nTamCelulas += oSection1:Cell("NIV05"):GetSize()		
EndIf		
If lEntidade6
	TRCell():New( oSection1, "NIV06"	,,aEstrCT0[6][3]/*Titulo*/	,/*Picture*/, aEstrCT0[6][2] /*Tamanho*/, /*lPixel*/, {||cArqTmp->NIV06}/*CodeBlock*/  )
	nTamCelulas += oSection1:Cell("NIV06"):GetSize()		
EndIf		
If lEntidade7
	TRCell():New( oSection1, "NIV07"	,,aEstrCT0[7][3]/*Titulo*/	,/*Picture*/, aEstrCT0[7][2] /*Tamanho*/, /*lPixel*/, {||cArqTmp->NIV07}/*CodeBlock*/  ) 
	nTamCelulas += oSection1:Cell("NIV07"):GetSize()		
EndIf		
If lEntidade8	
	TRCell():New( oSection1, "NIV08"	,,aEstrCT0[8][3]/*Titulo*/	,/*Picture*/, aEstrCT0[8][2] /*Tamanho*/, /*lPixel*/, {||cArqTmp->NIV08}/*CodeBlock*/  )
	nTamCelulas += oSection1:Cell("NIV08"):GetSize()		
EndIf		
If lEntidade9	
	TRCell():New( oSection1, "NIV09"	,,aEstrCT0[9][3]/*Titulo*/	,/*Picture*/, aEstrCT0[9][2] /*Tamanho*/, /*lPixel*/, {||cArqTmp->NIV09}/*CodeBlock*/  )		
	nTamCelulas += oSection1:Cell("NIV09"):GetSize()		
EndIf		
                                                                                                                                                          
TRCell():New( oSection1,"CT2_DATA" 	,,STR0069/*Titulo*/			,/*Picture*/, 10/*Tamanho*/, /*lPixel*/, {||cArqTmp->CT2_DATA}/*CodeBlock*/)//"Data"
TRCell():New( oSection1,"DOCUMENTO"	,,STR0070		,/*Picture*/,If(nTamLote < 20, 20,nTamLote),/*lPixel*/,{|| cArqTmp->CT2_LOTE+cArqTmp->CT2_SBLOTE+cArqTmp->CT2_DOC+cArqTmp->CT2_LINHA },/*"LEFT"*/,,/*"LEFT"*/,,,.F.)//"LOTE/SUB/DOC/LINHA"
TRCell():New( oSection1,"VLRDEB"  	,,STR0071/*Titulo*/		,/*Picture*/, aTamVal[1] + 2/*Tamanho*/, /*lPixel*/, /*CodeBlock*/,"RIGHT",,"RIGHT")//"Debito"
TRCell():New( oSection1,"VLRCRED" 	,,STR0072/*Titulo*/		,/*Picture*/, aTamVal[1] + 2/*Tamanho*/, /*lPixel*/, /*CodeBlock*/,"RIGHT",,"RIGHT") //"Credito"
TRCell():New( oSection1,"VLRSLDATU"	,,STR0073/*Titulo*/	,/*Picture*/, aTamVal[1] + 2/*Tamanho*/, /*lPixel*/, /*CodeBlock*/,"RIGHT",,"RIGHT")//"Saldo Atual"
                                                                                 
//TRPosition():New( oSection1,/*"CT1"*/, 1, {|| DbGoTop() })

oSection1:SetTotalInLine(.F.)          
oSection1:SetTotalText('') //STR0011) //"T O T A I S  D O  P E R I O D O: "   
oSection1:SetHeaderPage(.T.)
//********************************
// Imprime linha saldo anterior  *
//********************************
           
//oSection1_1 - Totalizadores Conta               

oSection1_1 := TRSection():New(oReport,STR0050,/*{"cArqTmp","CT2"}*/,/*aOrder*/,/*lLoadCells*/,/*lLoadOrder*/)

// Tamanho da coluna descrição da seção Section1_1
//nTamDesc := nTamData + nTamLote + nTamHist

TRCell():New(oSection1_1,"DESCRSALDOANT","cArqTmp","",/*Picture*/,nTamCelulas,/*lPixel*/,{|| })
TRCell():New(oSection1_1,"SALDOANT"	,"cArqTmp","",/*Picture*/,aTamVal[1] + 20,/*lPixel*/,{|| },"RIGHT",,"RIGHT")

oSection1_1:SetHeaderSection(.F.)  
oSection1_1:SetReadOnly()  


Return( oReport )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³ Daniel Sakavicius	³ Data ³ 28/07/06 ³±±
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
Local oSection1_1	:= oReport:Section(2) 
Local aSetOfBook
Local dDataFim 		:= MV_PAR02
Local lFirstPage	:= .T.
Local lJaPulou		:= .F.
Local lRet			:= .T.
Local lPrintZero	:= .T. //IIF(MV_PAR07==1,.T.,.F.) 
Local lPula			:= .F. //IIF(MV_PAR09==1,.T.,.F.) 
Local lNormal		:= .T. 
Local lVlrZerado	:= .F. //IIF(MV_PAR03==1,.T.,.F.)
Local lQbGrupo		:= .T. 
Local lQbConta		:= .T.
Local l132			:= .T.
Local nDecimais
Local nDivide		:= 1
Local nTotDeb		:= 0
Local nTotCrd		:= 0
Local nTotMov		:= 0
Local nGrpDeb		:= 0
Local nGrpCrd		:= 0                     
Local cSegAte   	:= "" 
Local nDigitAte		:= 0
Local lImpSint		:= .T.
Local n
Local oMeter
Local oText
Local oDlg
Local oBreak
Local lImpPaisgm	:= .F.	
Local nMaxLin   	:=  MV_PAR05
Local nLinReport	:= 8
Local cMoedaDsc		:=  MV_PAR06 
Local aCtbMoeda		:= {}
Local aCtbMoedadsc	:= {}
Local CCOLBAR		:= "|"                   
Local cTipoAnt		:= ""
Local cGrupoAnt		:= ""
Local cArqTmp		:= ""
Local Tamanho		:= "M"
Local cSeparador	:= ""
Local aTamVal		:= TAMSX3("CT2_VALOR")
Local oTotDeb		
Local oTotCrd
Local oTotGerDeb		
Local oTotGerCrd
Local cPicture
Local cContaSint
Local cBreak		:= "2"
Local cGrupo		:= ""
Local nTotGerDeb	:= 0
Local nTotGerCrd	:= 0
Local nTotGerMov	:= 0
Local nCont			:= 0
Local cFilUser		:= ""
Local cRngFil		:= "" 
Local nMasc			:= 0
Local cMasc			:= ""
Local cNormal		:= ""

Local aEntidIni		:= {}
Local aEntidFim		:= {}
Local nX			:= 0

Local aSaldoAnt		:= {}//{0,0,0,0,0,1200}
Local bBloco 		:= Nil 
Local cEntiAtual	:= ""
Local aNiveis          
Local aEntParIni	:= {}
Local aEntParFim	:= {}
Local cTmpCT2Fil

Private cCpoQuebra	:= ""
                               
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se usa Set Of Books + Plano Gerencial (Se usar Plano³
//³ Gerencial -> montagem especifica para impressao)	    	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSetOfBook := CTBSetOf( "" )

If lRet
	aCtbMoeda := CtbMoeda(  MV_PAR03 , nDivide )

	If Empty(aCtbMoeda[1])                       
		Help(" ",1,"NOMOEDA")
		lRet := .F.
		Return lRet
	Endif

    // validação da descrição da moeda
	if lRet .And. ! Empty(  MV_PAR06 ) .and.  MV_PAR06 <> nil
		aCtbMoedadsc := CtbMoeda(  MV_PAR06 , nDivide )

		If Empty( aCtbMoedadsc[1] )                       
    		Help( " " , 1 , "NOMOEDA")
	        lRet := .F.
    	    Return lRet
	    Endif
	Endif
Endif

aCtbMoeda  	:= CtbMoeda( MV_PAR03,nDivide)                

cDescMoeda 	:= Alltrim(aCtbMoeda[2])
nDecimais 	:= DecimalCTB(aSetOfBook,MV_PAR03)

If Empty(aSetOfBook[2])
	cMascara := GetMv("MV_MASCARA")
Else
	cMascara 	:= RetMasCtb(aSetOfBook[2],@cSeparador)
EndIf
cPicture 		:= aSetOfBook[4]

lPrintZero	:= .T. //Iif( MV_PAR07==1,.T.,.F.)

Titulo:=	OemToAnsi("RAZÃO ")	
Titulo += 	DTOC(MV_PAR01) + OemToAnsi(STR0007) + Dtoc(MV_PAR02) + ;
			OemToAnsi(STR0008) + cDescMoeda + CtbTitSaldo(MV_PAR04)           

oReport:SetCustomText( {|| nCtCGCCabTR(dDataFim, MV_PAR01,titulo,oReport)}) 

oSection1:OnPrintLine( {|| CTR403Maxl(@nMaxLin,@nLinReport)} )	  
oSection1_1:OnPrintLine( {|| CTR403Maxl(@nMaxLin,@nLinReport)} )	  

oReport:OnPageBreak( {|| CTR403Maxl(@nMaxLin,@nLinReport)} )	 

cFilUser := oSection1:GetAdvplExpr("CT2")
If Empty(cFilUser)
	cFilUser := ".T."
EndIf	

For nX:=1 To Len(aParCubo) 
	AADD( aEntidIni,If(MsAscii(aParCubo[nX][1])== 13,"",aParCubo[nX][1]))
	AADD( aEntidFim,If(MsAscii(aParCubo[nX][2])== 13,"",aParCubo[nX][2]))
Next nX					

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Arquivo Temporario para Impressao			  		     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
				R403PROC(aEntidIni,aEntidFim,Mv_Par01,Mv_Par02,MV_PAR10,MV_PAR03,MV_PAR04,aSelFil,@cTmpCT2Fil)},;
				OemToAnsi(OemToAnsi(STR0015)),;    //"Criando Arquivo Tempor rio..."
				OemToAnsi(STR0064))   //"Ficha Razão"
                
nCount := cArqTmp->(RecCount())

oReport:SetMeter(nCont)

lRet := !(nCount == 0 .And. !Empty(aSetOfBook[5]))   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Impressao do Saldo Anterior do Centro de Custo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1_1:Cell("DESCRSALDOANT"):SetBlock( {|| STR0074 } ) //"SALDO ANTERIOR: "
//oSection1_1:Cell("SALDOANT"):SetBlock( {|| ValorCTB(aSaldoAnt[6],,,aTamVal[1],nDecimais,.T.,cPicture,cNormal,,,,,,lPrintZero,.F.) } )

oSection1_1:Cell("DESCRSALDOANT"):HideHeader() 
oSection1_1:Cell("SALDOANT"):HideHeader() 

//******************************
// Total Geral do relatorio    *
//******************************
oBrkConta 	:= TRBreak():New( oSection1, { || cEntiAtual == Eval(&bBloco) }, OemToAnsi(STR0067), )   //" T O T A I S "
  
oTotDeb 	:= TRFunction():New( oSection1:Cell("VLRDEB")	, ,"ONPRINT", oBrkConta,/*Titulo*/,cPicture,;
					{ || ValorCTB(nTotDeb  ,,,aTamVal[1] + 2,nDecimais,.F.,cPicture,"1",,,,,,lPrintZero,.F.) },.F.,.F.,.F.,oSection1)

oTotCred	:= TRFunction():New( oSection1:Cell("VLRCRED")	, ,"ONPRINT", oBrkConta,/*Titulo*/,cPicture,;
					{ || ValorCTB(nTotCrd  ,,,aTamVal[1] + 2,nDecimais,.F.,cPicture,"2",,,,,,lPrintZero,.F.) },.F.,.F.,.F.,oSection1)

oBrkEnd 	:= TRBreak():New( oReport, { || /*cArqTmp->(Eof())*/	}, OemToAnsi(STR0068), )  //"T O T A L  G E R A L  ==> "
oTotGerDeb 	:= TRFunction():New( oSection1:Cell("VLRDEB")	, ,"ONPRINT", oBrkEnd,/*Titulo*/,cPicture,;
			{ || ValorCTB(nTotGerDeb  ,,,aTamVal[1] + 2,nDecimais,.F.,cPicture,"1",,,,,,lPrintZero,.F.) },.F.,.F.,.F.,oSection1)
oTotGerCred	:= TRFunction():New( oSection1:Cell("VLRCRED")	, ,"ONPRINT", oBrkEnd,/*Titulo*/,cPicture,;
			{ || ValorCTB(nTotGerCrd  ,,,aTamVal[1] + 2,nDecimais,.F.,cPicture,"2",,,,,,lPrintZero,.F.) },.F.,.F.,.F.,oSection1)
			
If lRet  

	If cArqTmp->(EoF())              
		Aviso(STR0065,STR0066,{"Ok"})  //"Atencao"###"Nao existem dados para os parâmetros especificados."
		oReport:CancelPrint()
		Return
	Else
		cArqTmp->(dbGoTop())
		While cArqTmp->(!Eof()) .And. !oReport:Cancel()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³INICIO DA 1a SECAO             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If oReport:Cancel()
		    	Exit
		    EndIf 
		    
		    dDataAnt := cArqTmp->CT2_DATA - 1 
			bBloco	:= '{||'+cCpoQuebra+' }' 
			
			cEntiAtual := Eval(&bBloco)
	                  
			oSection1:Init()   
   			
		    aNiveis := StrToKArr( cCpoQuebra, "+" )  
			                         
			aEntParIni:= {}
			aEntParFim:= {}
			aEval(aNiveis,{|z| AADD(aEntParIni,&(z)) } )
			aEntParFim := aClone(aEntParIni)		
            
			aSaldoAnt := CtbSldCubo(aEntParIni,aEntParFim,Mv_Par01,Mv_Par02,MV_PAR03,MV_PAR04,aSelFil)

			nSaldoAtu := aSaldoAnt[6]   
			
			oSection1_1:Cell("SALDOANT"):SetBlock( {|| ValorCTB(aSaldoAnt[6],,,aTamVal[1],nDecimais,.T.,cPicture,cNormal,,,,,,lPrintZero,.F.) } )			
			
			oSection1_1:Init()   
			nLin := 2
	     	oSection1_1:PrintLine()
		    oSection1_1:Finish()  
			
			nTotDeb	:= 0
			nTotCrd := 0

			While cArqTmp->(!Eof()) .And. !oReport:Cancel() .And. cEntiAtual == Eval(&bBloco)	/*dDataAnt == cArqTmp->CT2_DATA*/	
			
				nSaldoAtu 	:= nSaldoAtu - cArqTmp->VLRDEB + cArqTmp->VLRCRED 
				
				nTotDeb		+= cArqTmp->VLRDEB
				nTotCrd		+= cArqTmp->VLRCRED	
				nTotGerDeb	+= cArqTmp->VLRDEB
				nTotGerCrd	+= cArqTmp->VLRCRED 			                         
	
				oSection1:Cell("VLRDEB"):SetBlock( { || ValorCTB(cArqTmp->VLRDEB,,,aTamVal[1],nDecimais,.F.,cPicture,"1",,,,,,lPrintZero,.F.) } )
				oSection1:Cell("VLRCRED"):SetBlock( { || ValorCTB(cArqTmp->VLRCRED,,,aTamVal[1],nDecimais,.F.,cPicture,"2",,,,,,lPrintZero,.F.) } ) 
				oSection1:Cell("VLRSLDATU"):SetBlock( { || ValorCTB(nSaldoAtu,,,aTamVal[1],nDecimais,.F.,cPicture,cNormal,,,,,,lPrintZero,.F.) } )				
					
		     	oSection1:PrintLine() 	  
		     	
			    oReport:IncMeter()		     					
	                                                                        
				cArqTmp->(DbSkip())
				
			EndDo		   
		
			oSection1:Finish()   		
			
	    EndDo
	EndIf	    
EndIf

dbSelectArea("cArqTmp")
Set Filter To
dbCloseArea()
CtbTmpErase(cTmpCT2Fil)
If Select("cArqTmp") == 0
	FErase(cArqTmp+GetDBExtension())
	FErase(cArqTmp+OrdBagExt())
EndIF	

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Ct403Valid³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Perguntas                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ct048Valid(cSetOfBook)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo da Config. Relatorio                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctr403Valid(cSetOfBook)

Local aSaveArea:= GetArea()
Local lRet		:= .T.	

If !Empty(cSetOfBook)
	dbSelectArea("CTN")
	dbSetOrder(1)
	If !dbSeek(xfilial()+cSetOfBook)
		aSetOfBook := ("","",0,"","")
		Help(" ",1,"NOSETOF")
		lRet := .F.
	EndIf
EndIf
	
RestArea(aSaveArea)

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTR403MaxLºAutor ³ Eduardo Nunes Cirqueira º Data ³  31/01/07 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Baseado no parametro MV_PAR11 ("Num.linhas p/ o Balancete      º±±
±±º          ³ Modelo 1"), cujo conteudo esta na variavel "nMaxLin", controla º±±
±±º          ³ a quebra de pagina no TReport                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTR403MaxL(nMaxLin,nLinReport)

nLinReport++

If nLinReport > nMaxLin
	oReport:EndPage()
	nLinReport := 10
EndIf

Return Nil
                                                                          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ nCtCGCCabTR  º Autor ³ Fabio Jadao Caires      º Data ³ 31/01/07º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Chama a funcao padrao CtCGCCabTR reiniciando o contador de      º±±
±±º          ³ linhas para o controle do relatorio.                            º±±
±±º          ³                                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION nCtCGCCabTR(dDataFim,dDataIni,titulo,oReport)

nLinReport := 10

RETURN CtCGCCabTR(,,,,,dDataFim,titulo,,,,,oReport,,,,,,,,,,dDataIni)   


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³R403PROC    ºAutor  ³TOTVS               º Data ³  08/06/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                              º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function R403PROC(aEntdIni,aEntdFim,dDataIni,dDataFim,cCodCubo,cMoeda,cTpSald,aSelFil,cTmpCT2Fil)
Local nY		:= 0
Local nEntidade	:= Len(aEntdIni)
Local cQry		:= "" 
Local cQryDeb	:= ""
Local cQryCre	:= "" 
Local cQryEntDeb:= "" 
Local cQryEntCre:= ""
Local cQryOrder	:= ""
Local aTam		:= TamSx3('CT2_VALOR')  
Local cQryFil	:= "" 
Local cCodEntInicial
Local cCodEntFinal

// trataviva para o filtro de multifiliais 
cQryFil := " CT2_FILIAL " + GetRngFil( aSelFil, "CT2", .T., @cTmpCT2Fil )

For nY:=1 To nEntidade
	If nY == 1
		cQryDeb += "CT2_DEBITO NIV01,"
		cQryCre += "CT2_CREDIT NIV01," 
		cCpoQuebra += "cArqTmp->NIV01+"
		cQryOrder += "NIV01,"
		cCodEntInicial	:= If(Empty(aEntdIni[nY]),Space(TamSx3('CT2_DEBITO')[1]),aEntdIni[nY]) 
		cCodEntFinal	:= If(Empty(aEntdFim[nY]),Repl('z',TamSx3('CT2_DEBITO')[1]),aEntdFim[nY]) 
		cQryEntDeb += "AND CT2_DEBITO BETWEEN '"+cCodEntInicial+"' AND '"+cCodEntFinal+"' "  + CRLF 
		cQryEntCre += "AND CT2_CREDIT BETWEEN '"+cCodEntInicial+"' AND '"+cCodEntFinal+"' " + CRLF
	ElseIf nY == 2		
		cQryDeb += "CT2_CCD NIV02,"
		cQryCre += "CT2_CCC NIV02,"    
		cCpoQuebra += "cArqTmp->NIV02+"		
		cQryOrder += "NIV02,"		
		cCodEntInicial	:= If(Empty(aEntdIni[nY]),Space(TamSx3('CT2_CCD')[1]),aEntdIni[nY]) 
		cCodEntFinal	:= If(Empty(aEntdFim[nY]),Repl('z',TamSx3('CT2_CCD')[1]),aEntdFim[nY]) 		
		cQryEntDeb += "AND CT2_CCD BETWEEN '"+cCodEntInicial+"' AND '"+cCodEntFinal+"' " + CRLF
		cQryEntCre += "AND CT2_CCC BETWEEN '"+cCodEntInicial+"' AND '"+cCodEntFinal+"' " + CRLF
	ElseIf nY == 3		
		cQryDeb += "CT2_ITEMD NIV03,"
		cQryCre += "CT2_ITEMC NIV03,"                                                           
		cCpoQuebra += "cArqTmp->NIV03+"
		cQryOrder += "NIV03,"		
		cCodEntInicial	:= If(Empty(aEntdIni[nY]),Space(TamSx3('CT2_ITEMD')[1]),aEntdIni[nY]) 
		cCodEntFinal	:= If(Empty(aEntdFim[nY]),Repl('z',TamSx3('CT2_ITEMD')[1]),aEntdFim[nY])		
		cQryEntDeb += "AND CT2_ITEMD BETWEEN '"+cCodEntInicial+"' AND '"+cCodEntFinal+"' " + CRLF   
		cQryEntCre += "AND CT2_ITEMC BETWEEN '"+cCodEntInicial+"' AND '"+cCodEntFinal+"' " + CRLF		
	ElseIf nY == 4		
		cQryDeb += "CT2_CLVLDB NIV04,"
		cQryCre += "CT2_CLVLCR NIV04,"                                      
		cCpoQuebra += "cArqTmp->NIV04+"		
		cQryOrder += "NIV04,"		
		cCodEntInicial	:= If(Empty(aEntdIni[nY]),Space(TamSx3('CT2_CLVLDB')[1]),aEntdIni[nY]) 
		cCodEntFinal	:= If(Empty(aEntdFim[nY]),Repl('z',TamSx3('CT2_CLVLDB')[1]),aEntdFim[nY])		
		cQryEntDeb += "AND CT2_CLVLDB BETWEEN '"+cCodEntInicial+"' AND '"+cCodEntFinal+"' " + CRLF   
		cQryEntCre += "AND CT2_CLVLCR BETWEEN '"+cCodEntInicial+"' AND '"+cCodEntFinal+"' " + CRLF				
	Else
		cQryDeb += "CT2_EC"+StrZero(nY,2)+"DB NIV"+StrZero(nY,2)+","
		cQryCre += "CT2_EC"+StrZero(nY,2)+"CR NIV"+StrZero(nY,2)+","        
		cCpoQuebra += "cArqTmp->NIV"+StrZero(nY,2)+"+"		
		cQryOrder += "NIV"+StrZero(nY,2)+","		
		cCodEntInicial	:= If(Empty(aEntdIni[nY]),Space(TamSx3("CT2_EC"+StrZero(nY,2)+"DB")[1]),aEntdIni[nY]) 
		cCodEntFinal	:= If(Empty(aEntdFim[nY]),Repl('z',TamSx3("CT2_EC"+StrZero(nY,2)+"DB")[1]),aEntdFim[nY])		
		cQryEntDeb += "AND "+"CT2_EC"+StrZero(nY,2)+"DB BETWEEN '"+cCodEntInicial+"' AND '"+cCodEntFinal+"' " + CRLF  
		cQryEntCre += "AND "+"CT2_EC"+StrZero(nY,2)+"CR BETWEEN '"+cCodEntInicial+"' AND '"+cCodEntFinal+"' " + CRLF			
	EndIF		

Next nY

cCpoQuebra := Substr(cCpoQuebra,1,Len(cCpoQuebra)-1)      
cQryOrder += "CT2_FILIAL,CT2_DATA,CT2_LOTE,CT2_SBLOTE,CT2_DOC,CT2_LINHA"
cQry += "SELECT CT2_FILIAL,CT2_DATA,CT2_LOTE,CT2_SBLOTE,CT2_DOC,CT2_LINHA,"
cQry += cQryDeb + "CT2_VALOR VLRDEB, 0 VLRCRED" + CRLF
cQry += " FROM " + RetSqlName('CT2') + CRLF
cQry += " WHERE " + cQryFil   
cQry += " AND CT2_DATA >= '"+DTOS(dDataIni)+ "' AND CT2_DATA <= '"+DTOS(dDataFim)+"'"
cQry += " AND CT2_TPSALD = '"+ cTpSald + "'"
cQry += " AND CT2_MOEDLC = '" + cMoeda +"'"
cQry += " AND (CT2_DC = '1' OR CT2_DC = '3') AND CT2_VALOR <> 0 " + cQryEntDeb + " AND D_E_L_E_T_ = ' ' "   
cQry += " UNION ALL " + CRLF
cQry += " SELECT CT2_FILIAL,CT2_DATA,CT2_LOTE,CT2_SBLOTE,CT2_DOC,CT2_LINHA,"
cQry += cQryCre + "0 VLRDEB, CT2_VALOR VLRCRED" + CRLF
cQry += " FROM " + RetSqlName('CT2') + CRLF
cQry += " WHERE " + cQryFil   
cQry += " AND CT2_DATA >= '"+DTOS(dDataIni)+ "' AND CT2_DATA <= '"+DTOS(dDataFim)+"'"
cQry += " AND CT2_TPSALD = '"+ cTpSald + "'"
cQry += " AND CT2_MOEDLC = '" + cMoeda +"'"
cQry += " AND (CT2_DC = '2' OR CT2_DC = '3') AND CT2_VALOR <> 0 " + cQryEntCre + " AND D_E_L_E_T_ = ' ' " 
cQry += " ORDER BY " + CRLF
cQry += cQryOrder
                        
// Se o arquivo temporario de trabalho esta aberto
If ( Select ( "cArqTmp" ) > 0 )
	cArqTmp->(dbCloseArea())
EndIf

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"cArqTmp",.T.,.F.)
                                                          
TCSetField("cArqTmp","CT2_DATA", "D",8,0)	  
TCSetField("cArqTmp","VLRDEB", "N",aTam[1],aTam[2])	  
TCSetField("cArqTmp","VLRCRED","N",aTam[1],aTam[2])	 

DbSelectArea("cArqTmp")

Return()
