#Include	"PROTHEUS.Ch"
#INCLUDE "RPTDEF.CH"
#Include 'ISAMQry.ch'

#Define cEol CHR(13)+CHR(10)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ SmBoleto  ³ Autor ³ Rafael O. de Almeida ³ Data ³ 25/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Configurador de Layout de Boleto bancario.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/             
Function SmBoleto()

Local oDlg
Local oWnd
Local aSize		:= {}
Local aObjects	:= {}
Local aInfo		:= {}
Local aPosObj	:= {}
Local lOk 		:= .F.
Local nOpc 		:= 3
Local nMode 	:= 4
Local cCombo	:= ""  
Local cCombo1	:= ""
Local cCombo2	:= ""     

Local cAviso	:= ""
Local cBuffer	:= "" 
Local cErro		:= ""       
Local nTamArq	:= 0         
Local cArquivo	:= ""   

Local cLayout    := Space(30)
Local cPath      := "SERVIDOR"+GetSOPath("\XML_BOLETO\")
Local cTipo      := ""
Local cValidCont := ""

Private oBoleto              
Private nHandle1:= 0
Private aCols	:= {}
Private aHeader := {}
Private oGetDados 
Private nOpcx := 3                            

If MsgYesNo("Deseja abrir um layout existente?")
	cArquivo := cGetFile("*.XML|*.XML",OemToAnsi("Abrir Arquivo..."),,cPath,.T.,GETF_NOCHANGEDIR,.T.)
	If !Empty(cArquivo)
		nHandle1 := FOpen(cArquivo,64)
		FSEEK(nHandle1,0,0)
		nTamArq := FSEEK(nHandle1,0,2)
		FSEEK(nHandle1,0,0)   
		FREAD(nHandle1,@cBuffer,nTamArq)
		oBoleto := XmlParser(cBuffer,"",@cAviso,@cErro)	
		nMode:=4
	Else
		nMode:=3
	EndIf
Else
	nMode:=3	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Habilita o uso de palavras acentudas na GetDados e no Get.   ³
//³ Rafael Almeida 25/05/2009         			 				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PtSetAcento(.T.)

cCombo 	:= "TX=Texto;LI=Linha;IM=Imagem;CB=Cod. de barras;MS=Mensagem" 
cCombo1 := "S=SIM;N=NÃO"    
cCombo2 := "T=Times New Roman;A=Arial;C=Courier New"     
cTipo   := "1=Digitado;2=Recuperado"

cValidCont := cValidCont := "Empty(M->XX_EXPRESS) .Or. If(M->XX_TIPOGET=='1',.T.,ExistCpo('SZ7',Left(M->XX_EXPRESS,6)))"

aHeader := {}       

AADD(aHeader,{"Tipo"                      ,"XX_TIPOGET"  ,""   ,01 ,0,"",,"C","","",cTipo,"'1'",.T.,.F.,".T.",{}})	//"Tipo" # "1=Digitado;2=Recuperado"
AADD(aHeader,{"Comando        "  			,"XX_COMAND" ,""	  	 ,01,0,FieldFunction({},nMode),"","C","","",cCombo ,'"TX"',.F.,.F.,FieldFunction({},nMode),{}})
AADD(aHeader,{"Linha Inicial"				,"XX_LININI" ,"@R 9999.9",04,1,FieldFunction({},nMode),"","N","","",""		,""   ,.F.,.F.,FieldFunction({},nMode),{}})
AADD(aHeader,{"Linha Final"					,"XX_LINFIN" ,"@R 9999.9",04,1,FieldFunction({},nMode),"","N","","",""		,""   ,.F.,.F.,FieldFunction({},nMode),{}})
AADD(aHeader,{"Coluna Inicial"				,"XX_COLINI" ,"@R 9999.9",04,1,FieldFunction({},nMode),"","N","","",""		,""   ,.F.,.F.,FieldFunction({},nMode),{}})
AADD(aHeader,{"Coluna Final"				,"XX_COLFIN" ,"@R 9999.9",04,1,FieldFunction({},nMode),"","N","","",""		,""   ,.F.,.F.,FieldFunction({},nMode),{}})
AADD(aHeader,{"Expressão"					,"XX_EXPRESS","@R"   	,300,0,cValidCont,"","C","SZ7","",""		,""   ,.F.,.F.,FieldFunction({},nMode),{}})
AADD(aHeader,{"Fonte                       ","XX_FONTE"  ,""      	 ,01,0,FieldFunction({},nMode),"","C","","",cCombo2,'"A"',.F.,.F.,FieldFunction({},nMode),{}})
AADD(aHeader,{"Tamanho"						,"XX_TAMFONT","99"    	 ,00,0,FieldFunction({},nMode),"","N","","",""		,""   ,.F.,.F.,FieldFunction({},nMode),{}})
AADD(aHeader,{"Negrito"						,"XX_NEGRITO",""      	 ,01,0,FieldFunction({},nMode),"","C","","",cCombo1,'"N"',.F.,.F.,FieldFunction({},nMode),{}})
AADD(aHeader,{"Italico"						,"XX_ITALICO",""      	 ,01,0,FieldFunction({},nMode),"","C","","",cCombo1,'"N"',.F.,.F.,FieldFunction({},nMode),{}})
AADD(aHeader,{"Sublinhado"					,"XX_SUBLINH",""      	 ,01,0,FieldFunction({},nMode),"","C","","",cCombo1,'"N"',.F.,.F.,FieldFunction({},nMode),{}})

If Type("oBoleto")<>"U"
	FMontaACols(oBoleto,aHeader,@aCols) 
	cLayout := oBoleto:_CFG_BOLETO:_BANCO:TEXT
Else 
	
	Aadd(aCols,Array(Len(aHeader)+1))

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz o calculo automatico de dimensoes de objetos     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize := MsAdvSize(,.F.,400)
aObjects := {} 

AAdd( aObjects, { 300, 60, .t., .f.} )
AAdd( aObjects, { 290, 93, .T., .T. } )

aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects, .T. )

DEFINE MSDIALOG oDlg TITLE "Configurador Boleto" From aSize[7],0 to aSize[6],aSize[5] of oWnd PIXEL  

	@ aPosObj[1,1]+3,aPosObj[1,2] SAY OemToAnsi( "Nome Layout: " ) SIZE 80,09	OF oDlg PIXEL  
	@ aPosObj[1,1], aPosObj[1,2]+40 MSGET cLayout Picture '@' Of oDlg PIXEL SIZE 80,9

	oGetDados := MsGetDados():New( aPosObj[2,1]-45,aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],aHeader,nOpc,,,"FBolLinOk()","FBolTudOk()",,,,,,,,"AllWaysTrue()",)
	If nMode == 4
		oGetDados:aCols := aCols              
	EndIf
	
	oGetDados:Refresh()

ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,{||lOk:=.T.,oDlg:End()},{||oDlg:End()},,{}),)    

If nHandle1 > 0  
	FClose(nHandle1)
EndIf

If lOk
	CriaXmlBol(cLayout,oGetDados:aHeader,oGetDados:aCols)

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desabilita o uso de palavras acentudas na GetDados e no Get. ³
//³ Rafael Almeida 25/05/2009         			 				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PtSetAcento(.F.)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FBolLinOk ³ Autor ³ Rafael O. de Almeida ³ Data ³ 25/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida as Linhas da getdados                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                   
Function FBolLinOk()  

Local aColsAux 	:= oGetDados:aCols
Local aHeadAux	:= oGetDados:aHeader
Local nLinAtu	:= oGetDados:nAt

Local lDigitado  := aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_TIPOGET"})]=="1"
Local cExp       := aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_EXPRESS"})]
Local cCodCpo    := ""

Do Case
	Case aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_COMAND"})] == "LI" .And.;
			!(aColsAux[nLinAtu][Len(aHeadAux)+1]).And.;
			(Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_LININI"})]) .Or.;     
			Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_LINFIN"})]) .Or.;
			Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_COLINI"})]) .Or.;
			Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_COLFIN"})])) 
			
			Help(2,"ERRLIN","Erro ao incluir uma linha. Verifique os campos de linha inicial e final, coluna inicial e final.",;
			"Verifique os campos.")
			Return .F.
			
	Case aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_COMAND"})] == "TX" .And.;
			!(aColsAux[nLinAtu][Len(aHeadAux)+1]).And.;
			(Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_LININI"})]) .Or.;     
			Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_COLINI"})]) .Or.;
			Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_EXPRESS"})]))  
			
			Help(2,"ERRLIN","Erro ao incluir uma linha. Verifique os campos de linha inicial, coluna inicial ou expressão.",;
			"Verifique os campos.")
			Return .F.
			
	Case aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_COMAND"})] == "IM".And.;
			!(aColsAux[nLinAtu][Len(aHeadAux)+1]).And.;
			(Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_LININI"})]) .Or.;     
			Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_LINFIN"})]) .Or.;
			Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_COLINI"})]) .Or.;
			Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_COLFIN"})]) .Or.;
			Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_EXPRESS"})]))  
			
			Help(2,"ERRLIN","Erro ao incluir uma linha. Verifique os campos de linha inicial e final, coluna inicial e final.",;
			"Verifique os campos.")
			Return .F.
	
	Case aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_COMAND"})] == "CB".And.;
			!(aColsAux[nLinAtu][Len(aHeadAux)+1]).And.;
			(Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_LININI"})]) .Or.;     
			Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_COLINI"})]) .Or.;
			Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_EXPRESS"})]))
			
			Help(2,"ERRLIN","Erro ao incluir uma linha. Verifique os campos de linha inicial e final, coluna inicial e final.",;
			"Verifique os campos.")
			Return .F.
			
	Case aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_COMAND"})] == "MS" .And.;
			!(aColsAux[nLinAtu][Len(aHeadAux)+1]).And.;
			(Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_LININI"})]) .Or.;     
			Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_COLINI"})]) .Or.;
			Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_EXPRESS"})]))  
			
			Help(2,"ERRLIN","Erro ao incluir uma linha. Verifique os campos de linha inicial, coluna inicial ou expressão.",;
			"Verifique os campos.")
			Return .F.
EndCase   

//Se for recuperado, verifica a Existência de um campo correspondente
If !lDigitado
	cCodCpo := Left(cExp,6)
	Return ExistCpo("SZ7",cCodCpo)
EndIf              

Return .T.              
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FBolTudOk ³ Autor ³ Rafael O. de Almeida ³ Data ³ 25/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida as Linhas da getdados na confirmação                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                   
Function FBolTudOk()
Local aColsAux 	:= oGetDados:aCols
Local aHeadAux	:= oGetDados:aHeader
Local nLinAtu	:= 0


For nLinAtu := 1 To Len(aCols)

	Do Case
		Case aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_COMAND"})] == "LI" .And.;
				!(aColsAux[nLinAtu][Len(aHeadAux)+1]).And.;
				(Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_LININI"})]) .Or.;     
				Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_LINFIN"})]) .Or.;
				Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_COLINI"})]) .Or.;
				Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_COLFIN"})])) 
				
				Help(2,"ERRLIN","Erro ao incluir uma linha. Verifique os campos de linha inicial e final, coluna inicial e final.",;
				"Verifique os campos.")
				Return .F.
				
		Case aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_COMAND"})] == "TX" .And.;
				!(aColsAux[nLinAtu][Len(aHeadAux)+1]).And.;
				(Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_LININI"})]) .Or.;     
				Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_COLINI"})]) .Or.;
				Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_EXPRESS"})]))  
				
				Help(2,"ERRLIN","Erro ao incluir uma linha. Verifique os campos de linha inicial, coluna inicial ou expressão.",;
				"Verifique os campos.")
				Return .F.
				
		Case aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_COMAND"})] == "IM".And.;
				!(aColsAux[nLinAtu][Len(aHeadAux)+1]).And.;
				(Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_LININI"})]) .Or.;     
				Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_LINFIN"})]) .Or.;
				Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_COLINI"})]) .Or.;
				Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_COLFIN"})]) .Or.;
				Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_EXPRESS"})]))  
				
				Help(2,"ERRLIN","Erro ao incluir uma linha. Verifique os campos de linha inicial e final, coluna inicial e final.",;
				"Verifique os campos.")
				Return .F.
		
		Case aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_COMAND"})] == "CB".And.;
				!(aColsAux[nLinAtu][Len(aHeadAux)+1]).And.;
				(Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_LININI"})]) .Or.;     
				Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_COLINI"})]) .Or.;
				Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_EXPRESS"})]))
				
				Help(2,"ERRLIN","Erro ao incluir uma linha. Verifique os campos de linha inicial e final, coluna inicial e final.",;
				"Verifique os campos.")
				Return .F.
		Case aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_COMAND"})] == "TX" .And.;
				!(aColsAux[nLinAtu][Len(aHeadAux)+1]).And.;
				(Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_LININI"})]) .Or.;     
				Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_COLINI"})]) .Or.;
				Empty(aColsAux[nLinAtu][aScan(aHeadAux,{|x|Alltrim(x[2])=="XX_EXPRESS"})]))  
				
				Help(2,"ERRLIN","Erro ao incluir uma linha. Verifique os campos de linha inicial, coluna inicial ou expressão.",;
				"Verifique os campos.")
				Return .F.
	EndCase                 
Next	
Return FBolLinOk() //Executa um último LinhaOk
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ CriaXmlBol³ Autor ³ Rafael O. de Almeida ³ Data ³ 25/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera ou atualiza arquivo de layout já configurado.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                   
Static Function CriaXmlBol(cLayout,aHeader,aCols)

Local cArquivo  := "\XML_BOLETO\"
Local cXml		  := ""  
Local nHandle	  := 0    
Local nXj		  := 0  
Local nTamAH	  := 0
Local nTamAC	  := 0
Local lDigitado := .T.
Local cExp      := ""

Default cLayout := DtoS(Date())+STRTRAN(TIME(),":","")
Default aHeader	:= {}
Default aCols	:= {}

nTamAH	:= Len(aHeader)
nTamAC	:= Len(aCols)

MakeDir(cArquivo)
cArquivo += AllTrim(cLayout)+".XML"

nHandle:=MsFCreate(cArquivo,0)

cXml := '<?xml version="1.0" encoding="ISO-8859-1" ?>'+cEol
cXml += "<CFG_BOLETO>"+cEol
cXml += "<BANCO>"+AllTrim(cLayOut)+"</BANCO>"+cEol
cXml += "<ITENS>"+cEol


For nXj:=1 To nTamAC
	If !(aCols[nXj][nTamAH+1]) 
		lDigitado := aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_TIPOGET"})] == "1"  
		cExp := AllTrim(aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_EXPRESS"})])   
		Do Case
			Case aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COMAND"})] == "LI"  
				cXml += "<LINHA>"+cEol		                
				cXml += "<LIN_INI>"+Transform(aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_LININI"})],"@R 9999.9")+"</LIN_INI>"+cEol
				cXml += "<LIN_FIN>"+Transform(aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_LINFIN"})],"@R 9999.9")+"</LIN_FIN>"+cEol
				cXml += "<COL_INI>"+Transform(aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COLINI"})],"@R 9999.9")+"</COL_INI>"+cEol
				cXml += "<COL_FIN>"+Transform(aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COLFIN"})],"@R 9999.9")+"</COL_FIN>"+cEol
				cXml += "</LINHA>"+cEol
			Case aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COMAND"})] == "TX"   	
				cXml += "<TEXTO>"+cEol		
				cXml += "<LIN_INI>"+Transform(aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_LININI"})],"@R 9999.9")+"</LIN_INI>"+cEol
				cXml += "<COL_INI>"+Transform(aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COLINI"})],"@R 9999.9")+"</COL_INI>"+cEol
   				cXml += "<CMSG>"+BuildExp(lDigitado,cExp)+"</CMSG>"+cEol
   				cXml += "<FONTE>"+aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_FONTE"})]+"</FONTE>"+cEol
   				cXml += "<TAMANHO>"+AllTrim(Str(aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_TAMFONT"})]))+"</TAMANHO>"+cEol
   				cXml += "<NEGRITO>"+aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_NEGRITO"})]+"</NEGRITO>"+cEol
   				cXml += "<ITALICO>"+aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_ITALICO"})]+"</ITALICO>"+cEol
   				cXml += "<SUBLINHADO>"+aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_SUBLINH"})]+"</SUBLINHADO>"+cEol  					
				cXml += "</TEXTO>"+cEol 				
			Case aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COMAND"})] == "IM"  
				cXml += "<IMAGEM>"+cEol		                
				cXml += "<LIN_INI>"+Transform(aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_LININI"})],"@R 9999.9")+"</LIN_INI>"+cEol
				cXml += "<LIN_FIN>"+Transform(aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_LINFIN"})],"@R 9999.9")+"</LIN_FIN>"+cEol
				cXml += "<COL_INI>"+Transform(aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COLINI"})],"@R 9999.9")+"</COL_INI>"+cEol
				cXml += "<COL_FIN>"+Transform(aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COLFIN"})],"@R 9999.9")+"</COL_FIN>"+cEol      
				cXml += "<CMSG>"+BuildExp(lDigitado,cExp)+"</CMSG>"+cEol
				cXml += "</IMAGEM>"+cEol
			Case aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COMAND"})] == "CB"  
				cXml += "<CODBARRA>"+cEol		                
				cXml += "<LIN_INI>"+Transform(aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_LININI"})],"@R 9999.9")+"</LIN_INI>"+cEol
				cXml += "<COL_INI>"+Transform(aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COLINI"})],"@R 9999.9")+"</COL_INI>"+cEol
				cXml += "<CMSG>"+BuildExp(lDigitado,cExp)+"</CMSG>"+cEol
				cXml += "</CODBARRA>"+cEol              
			Case aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COMAND"})] == "MS"   	
				cXml += "<MENSAGEM>"+cEol		
				cXml += "<LIN_INI>"+Transform(aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_LININI"})],"@R 9999.9")+"</LIN_INI>"+cEol
				cXml += "<COL_INI>"+Transform(aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COLINI"})],"@R 9999.9")+"</COL_INI>"+cEol
   				cXml += "<CMSG>"+BuildExp(lDigitado,cExp)+"</CMSG>"+cEol
   				cXml += "<FONTE>"+aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_FONTE"})]+"</FONTE>"+cEol
   				cXml += "<TAMANHO>"+AllTrim(Str(aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_TAMFONT"})]))+"</TAMANHO>"+cEol
   				cXml += "<NEGRITO>"+aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_NEGRITO"})]+"</NEGRITO>"+cEol
   				cXml += "<ITALICO>"+aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_ITALICO"})]+"</ITALICO>"+cEol
   				cXml += "<SUBLINHADO>"+aCols[nXj][aScan(aHeader,{|x|Alltrim(x[2])=="XX_SUBLINH"})]+"</SUBLINHADO>"+cEol  					
				cXml += "</MENSAGEM>"+cEol 				
			
		EndCase
	EndIf
Next

cXml += "</ITENS>"+cEol
cXml += "</CFG_BOLETO>"+cEol

FWrite(nHandle,cXml,Len(cXml))
FClose(nHandle)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FMontaACols³Autor ³ Rafael O. de Almeida ³ Data ³ 25/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta aCols da GetDados do Configurador.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/              
Static Function FMontaACols(oBoleto,aHeader,aCols)

Local nXi        := 0
Local cExp       := ""
Local lDigitado  := .T.
Default aHeader := {}
Default aCols	:= {} 
Private lFWMS      := SmIsHtml()                              

If Type("oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM")=="A"
	For nXi := 1 To Len(oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM)
		Aadd(aCols,Array(Len(aHeader)+1))
		
		cExp := oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM[nXi]:_CMSG:TEXT+Space(300-(Len(oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM[nXi]:_CMSG:TEXT)))
		lDigitado :=  IsDigitado(cExp)
		
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_TIPOGET"})]	:= If(lDigitado,"1","2")
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COMAND"})]	:= "IM"  
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_LININI"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM[nXi]:_LIN_INI:TEXT)
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_LINFIN"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM[nXi]:_LIN_FIN:TEXT)
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COLINI"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM[nXi]:_COL_INI:TEXT)
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COLFIN"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM[nXi]:_COL_FIN:TEXT)
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_EXPRESS"})]	:= If(lDigitado,cExp,Padr(SZ7->(Z7_COD+" - "+Z7_DESC),300))
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_FONTE"})]	:= "T"
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_TAMFONT"})]	:= 0
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_NEGRITO"})]	:= "N"
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_ITALICO"})]	:= "N"
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_SUBLINH"})]	:= "N"
		aCols[Len(aCols)][Len(aHeader)+1]	:= .F.
	Next
ElseIf Type("oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM")=="O"
	Aadd(aCols,Array(Len(aHeader)+1))    
	
	cExp := oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM:_CMSG:TEXT+Space(300-(Len(oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM:_CMSG:TEXT)))
	lDigitado :=  IsDigitado(cExp)
	    
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_TIPOGET"})]	:= If(lDigitado,"1","2")                                 
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COMAND"})]	:= "IM"
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_LININI"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM:_LIN_INI:TEXT)
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_LINFIN"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM:_LIN_FIN:TEXT)
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COLINI"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM:_COL_INI:TEXT)
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COLFIN"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM:_COL_FIN:TEXT)
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_EXPRESS"})]	:= If(lDigitado,cExp,Padr(SZ7->(Z7_COD+" - "+Z7_DESC),300))
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_FONTE"})]	:= "T"
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_TAMFONT"})]	:= 0
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_NEGRITO"})]	:= "N"
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_ITALICO"})]	:= "N"
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_SUBLINH"})]	:= "N"
	aCols[Len(aCols)][Len(aHeader)+1]	:= .F.
EndIf

If Type("oBoleto:_CFG_BOLETO:_ITENS:_LINHA")=="A"
	For nXi := 1 To Len(oBoleto:_CFG_BOLETO:_ITENS:_LINHA)
		Aadd(aCols,Array(Len(aHeader)+1))
		
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_TIPOGET"})]	:= "1"
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COMAND"})]	:= "LI"
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_LININI"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_LINHA[nXi]:_LIN_INI:TEXT)
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_LINFIN"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_LINHA[nXi]:_LIN_FIN:TEXT)
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COLINI"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_LINHA[nXi]:_COL_INI:TEXT)
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COLFIN"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_LINHA[nXi]:_COL_FIN:TEXT)
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_EXPRESS"})]	:= Space(300)
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_FONTE"})]	:= "T"
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_TAMFONT"})]	:= 0
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_NEGRITO"})]	:= "N"
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_ITALICO"})]	:= "N"
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_SUBLINH"})]	:= "N"

		aCols[Len(aCols)][Len(aHeader)+1]	:= .F.
	Next                                    		
	
ElseIf Type("oBoleto:_CFG_BOLETO:_ITENS:_LINHA")=="O"
	Aadd(aCols,Array(Len(aHeader)+1))         
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_TIPOGET"})]	:= "1"
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COMAND"})]	:= "LI"
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_LININI"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_LINHA:_LIN_INI:TEXT)
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_LINFIN"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_LINHA:_LIN_FIN:TEXT)
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COLINI"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_LINHA:_COL_INI:TEXT)
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COLFIN"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_LINHA:_COL_FIN:TEXT)
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_EXPRESS"})]	:= Space(300)
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_FONTE"})]	:= "T"
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_TAMFONT"})]	:= 0
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_NEGRITO"})]	:= "N"
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_ITALICO"})]	:=  "N"
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_SUBLINH"})]	:=  "N"
	aCols[Len(aCols)][Len(aHeader)+1]	:= .F.                 

EndIf

If Type("oBoleto:_CFG_BOLETO:_ITENS:_TEXTO")=="A"    
	For nXi := 1 To Len(oBoleto:_CFG_BOLETO:_ITENS:_TEXTO)
		Aadd(aCols,Array(Len(aHeader)+1))
		
		cExp := oBoleto:_CFG_BOLETO:_ITENS:_TEXTO[nXi]:_CMSG:TEXT+Space(300-(Len(oBoleto:_CFG_BOLETO:_ITENS:_TEXTO[nXi]:_CMSG:TEXT)))
		lDigitado :=  IsDigitado(cExp)
		
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_TIPOGET"})]	:= If(lDigitado,"1","2")
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COMAND"})] := "TX"
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_LININI"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_TEXTO[nXi]:_LIN_INI:TEXT)
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_LINFIN"})] 	:= 0 
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COLINI"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_TEXTO[nXi]:_COL_INI:TEXT)  
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COLFIN"})] := 0
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_EXPRESS"})]	:= If(lDigitado,cExp,Padr(SZ7->(Z7_COD+" - "+Z7_DESC),300))
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_FONTE"})]	:= oBoleto:_CFG_BOLETO:_ITENS:_TEXTO[nXi]:_FONTE:TEXT
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_TAMFONT"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_TEXTO[nXi]:_TAMANHO:TEXT)
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_NEGRITO"})]	:= oBoleto:_CFG_BOLETO:_ITENS:_TEXTO[nXi]:_NEGRITO:TEXT
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_ITALICO"})] := oBoleto:_CFG_BOLETO:_ITENS:_TEXTO[nXi]:_ITALICO:TEXT
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_SUBLINH"})]	:= oBoleto:_CFG_BOLETO:_ITENS:_TEXTO[nXi]:_SUBLINHADO:TEXT  
		aCols[Len(aCols)][Len(aHeader)+1]	:= .F.	
		
	Next
	
ElseIf  Type("oBoleto:_CFG_BOLETO:_ITENS:_TEXTO")=="O"
	Aadd(aCols,Array(Len(aHeader)+1))   
	
	cExp := oBoleto:_CFG_BOLETO:_ITENS:_TEXTO:_CMSG:TEXT+Space(300-(Len(oBoleto:_CFG_BOLETO:_ITENS:_TEXTO:_CMSG:TEXT)))
	lDigitado :=  IsDigitado(cExp)
	
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_TIPOGET"})]	:= If(lDigitado,"1","2")
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COMAND"})]	:= "TX"
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_LININI"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_TEXTO:_LIN_INI:TEXT)  
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_LINFIN"})] 	:= 0
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COLINI"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_TEXTO:_COL_INI:TEXT)
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COLFIN"})] 	:= 0
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_EXPRESS"})]	:= If(lDigitado,cExp,Padr(SZ7->(Z7_COD+" - "+Z7_DESC),300))
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_FONTE"})]	:= oBoleto:_CFG_BOLETO:_ITENS:_TEXTO:_FONTE:TEXT
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_TAMFONT"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_TEXTO:_TAMANHO:TEXT)
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_NEGRITO"})]	:= oBoleto:_CFG_BOLETO:_ITENS:_TEXTO:_NEGRITO:TEXT
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_ITALICO"})] := oBoleto:_CFG_BOLETO:_ITENS:_TEXTO:_ITALICO:TEXT
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_SUBLINH"})]	:= oBoleto:_CFG_BOLETO:_ITENS:_TEXTO:_SUBLINHADO:TEXT      
	aCols[Len(aCols)][Len(aHeader)+1]	:= .F.                                            
Endif
	
If Type("oBoleto:_CFG_BOLETO:_ITENS:_CODBARRA")=="A"
	For nXi := 1 To Len(oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM)
		Aadd(aCols,Array(Len(aHeader)+1))
		
		cExp := oBoleto:_CFG_BOLETO:_ITENS:_CODBARRA[nXi]:_CMSG:TEXT+Space(300-(Len(oBoleto:_CFG_BOLETO:_ITENS:_CODBARRA[nXi]:_CMSG:TEXT)))
		lDigitado :=  IsDigitado(cExp)
		
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_TIPOGET"})]	:= If(lDigitado,"1","2")
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COMAND"})]	:= "CB"  
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_LININI"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_CODBARRA[nXi]:_LIN_INI:TEXT)
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_LINFIN"})]	:= 0
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COLINI"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_CODBARRA[nXi]:_COL_INI:TEXT)
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COLFIN"})]	:= 0
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_EXPRESS"})]	:= If(lDigitado,cExp,Padr(SZ7->(Z7_COD+" - "+Z7_DESC),300))
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_FONTE"})]	:= "T"
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_TAMFONT"})]	:= 0
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_NEGRITO"})]	:= "N"
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_ITALICO"})]	:= "N"
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_SUBLINH"})]	:= "N"
		aCols[Len(aCols)][Len(aHeader)+1]	:= .F.
	Next
ElseIf Type("oBoleto:_CFG_BOLETO:_ITENS:_CODBARRA")=="O"
	Aadd(aCols,Array(Len(aHeader)+1))  
	
	cExp := oBoleto:_CFG_BOLETO:_ITENS:_CODBARRA:_CMSG:TEXT+Space(300-(Len(oBoleto:_CFG_BOLETO:_ITENS:_CODBARRA:_CMSG:TEXT)))
	lDigitado :=  IsDigitado(cExp)
	
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_TIPOGET"})]	:= If(lDigitado,"1","2")	                                       
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COMAND"})]	:= "CB"
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_LININI"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_CODBARRA:_LIN_INI:TEXT)
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_LINFIN"})]	:= 0
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COLINI"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_CODBARRA:_COL_INI:TEXT)
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COLFIN"})]	:= 0
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_EXPRESS"})]	:= If(lDigitado,cExp,Padr(SZ7->(Z7_COD+" - "+Z7_DESC),300))
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_FONTE"})]	:= "T"
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_TAMFONT"})]	:= 0
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_NEGRITO"})]	:= "N"
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_ITALICO"})]	:= "N"
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_SUBLINH"})]	:= "N"
	aCols[Len(aCols)][Len(aHeader)+1]	:= .F.
EndIf

If Type("oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM")=="A"    
	For nXi := 1 To Len(oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM)
		Aadd(aCols,Array(Len(aHeader)+1))
		
		cExp := oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM[nXi]:_CMSG:TEXT+Space(300-(Len(oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM[nXi]:_CMSG:TEXT)))
		lDigitado :=  IsDigitado(cExp)
		
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_TIPOGET"})]	:= If(lDigitado,"1","2")
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COMAND"})] := "MS"
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_LININI"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM[nXi]:_LIN_INI:TEXT)
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_LINFIN"})] 	:= 0 
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COLINI"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM[nXi]:_COL_INI:TEXT)  
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COLFIN"})] := 0
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_EXPRESS"})]	:= If(lDigitado,cExp,Padr(SZ7->(Z7_COD+" - "+Z7_DESC),300))
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_FONTE"})]	:= oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM[nXi]:_FONTE:TEXT
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_TAMFONT"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM[nXi]:_TAMANHO:TEXT)
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_NEGRITO"})]	:= oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM[nXi]:_NEGRITO:TEXT
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_ITALICO"})] := oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM[nXi]:_ITALICO:TEXT
		aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_SUBLINH"})]	:= oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM[nXi]:_SUBLINHADO:TEXT  
		aCols[Len(aCols)][Len(aHeader)+1]	:= .F.	
		
	Next
	
ElseIf  Type("oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM")=="O"
	Aadd(aCols,Array(Len(aHeader)+1))      
	
	cExp := oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM:_CMSG:TEXT+Space(300-(Len(oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM:_CMSG:TEXT)))
	lDigitado :=  IsDigitado(cExp)
	
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_TIPOGET"})]	:= If(lDigitado,"1","2")	       
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COMAND"})]	:= "MS"
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_LININI"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM:_LIN_INI:TEXT)  
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_LINFIN"})] 	:= 0
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COLINI"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM:_COL_INI:TEXT)
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_COLFIN"})] 	:= 0
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_EXPRESS"})]	:= If(lDigitado,cExp,Padr(SZ7->(Z7_COD+" - "+Z7_DESC),300))
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_FONTE"})]	:= oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM:_FONTE:TEXT
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_TAMFONT"})]	:= &(oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM:_TAMANHO:TEXT)
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_NEGRITO"})]	:= oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM:_NEGRITO:TEXT
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_ITALICO"})] := oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM:_ITALICO:TEXT
	aCols[Len(aCols)][aScan(aHeader,{|x|Alltrim(x[2])=="XX_SUBLINH"})]	:= oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM:_SUBLINHADO:TEXT      
	aCols[Len(aCols)][Len(aHeader)+1]	:= .F.                                            
Endif


Return aCols  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ SmPrtBol   ³Autor ³ Rafael O. de Almeida ³ Data ³ 25/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime boleto de acordo com layout escolhido.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/              
Function SmPrtBol(cAlias,nBolPorPag,cOrig,aImpBol,cArquivo,cNumIni,cNumFin,cSerIni,cSerFin,cParIni,cParFin,cTipIni,cTipFin,cPesIni,cPesFin, lRecursive, cFilOri)

Local lRestCall   := !Empty(SmRestContent())
Local aAreas := GetAreas({"SE1"}, .t.)
Local aNomeFonte	:= {}
Local nXi 			:= 0   
Local nXj 			:= 0   
Local nLinIni		:= 0
Local nLinFin		:= 0
Local nColIni		:= 0
Local nColFin		:= 0 
Local cFilter       := ""
Local cAviso		:= ""
Local cBuffer		:= "" 
Local cErro			:= ""       
Local nTamArq		:= 0               
Local cBcoPdr 		:= Iif( !lRestCall, AllTrim(GetMv("MV_BANCO")), SE1->E1_BANCO) 
Local lBrowse       := cAlias <> Nil
Local cAliasRel     := cAlias//"SE1"
Local nAuxBolPag    := 0
Local nLine         := 1
Local nColumn       := 1
Local nFontFactor   := 1
Local nLinText      := 1
Local nColText      := 1
Local cPDFName      := SE1->(Alltrim(E1_NUM)+""+Alltrim(E1_PARCELA)+""+Alltrim(E1_TIPO)+""+Alltrim(E1_PESSOA)+""+Alltrim(E1_SERIE))
Local cPDFContent   := ""
Local cLayoutz
Local nCount
Local cLocal  := "\spool\"
Local cLocDest:= Iif(!lRestCall, GetMv("MV_BOLLOC"), "\cache\boleto\")
Local oLogger
Local lBOLPDF := GetMV("MV_BOLPDF") .Or. lRestCall
Local lRet       := .T.
Local lContinua  := .T. 
Local nHdl       := 0

Default lRecursive := .F.
Default nBolPorPag := 0
Default cFilOri    := ""

If !lRecursive
	Private aFontes    := {}  
	Private cNomeFonte := ""
	Private nTamFonte  := 0
	Private lItalico   := .F.
	Private lNegrito   := .F.
	Private lSublinha  := .F.
	Private lFWMS      := SmIsHtml() .Or. GetMV("MV_BOLPDF") .or. lRestCall  
	
	Private oPrint	
	// ----------------------------------------------
	// Ordem obrigatória de definição de parametros
	// ----------------------------------------------
	
	Private nHandle1	:= 0
	Private oBoleto        
	Private oBankRule
	
	Private cEndEmp := SmCfgCnab("RUAEMP")+" "+SmCfgCnab("NUMEMP")+" "+SmCfgCnab("COMPEMP") 
	Private cCepEmp	:= SmCfgCnab("CEPEMP")
	Private cCidEmp := SmCfgCnab("CIDADEEMP")
	Private cEstEmp := SmCfgCnab("UFEMP")
	
	MakeDir("\XML_BOLETO\")
EndIf

If lBOLPDF
	If lRestcall
		If !File("\cache\boleto\" + cPDFName + ".pdf")		
			If !ExistDir("\cache\boleto\")
				If !ExistDir("\cache\")
					MakeDir("\cache\")
				EndIf
				MakeDir("\cache\boleto")
			EndIf
			lContinua := .T.
		Else
			lContinua := .F.
		EndIf	
	ElseIf !SmIsHTML() .And. lFWMS
		oLogger := Logger():New("BOLETOS")
	
		If Empty(cLocDest)
			cLocDest := "c:\Boletos\"
		EndIf	
		If !xMakeDir(cLocDest)
			SmHelp(2, "", "Não foi possível criar o diretório " + cLocDest, " Verifique o local informado. ")
			lFWMS:= .F.
		EndIf
	EndIf
EndIf

If lContinua
	If lFWMS
		//Fatores de conversão levantados para facilitar a conversão
		//dos layouts de boleto existentes hoje
		nLine         := 0.8785 //Fator de conversão para o posicionamento vertical de linhas
		nColumn       := 1      //Fator de conversão para o posicionamento horizontal de linhas
		nFontFactor   := 1.4    //Fator de conversão do tamanho da fonte
		nLinText      := 0.89   //Fator de conversão para o posicionamento vertical de textos
		nColText      := 1      //Fator de conversão para posicionamento horizontal de textos
	EndIf
	
	If !lBrowse .And. cAlias == Nil
		Default cNumIni    := mv_par01
		Default cNumFin    := mv_par02
		Default cParIni    := mv_par03
		Default cParFin    := mv_par04
		Default cTipIni    := mv_par05
		Default cTipFin    := mv_par06
		Default cPesIni    := mv_par07
		Default cPesFin    := mv_par08
		Default cSerIni    := mv_par09
		Default cSerFin    := mv_par10
	EndIf		
	//corrige o valor de nBolPorPag de 1 a 3 para ficar de 0 a 2
	nBolPorPag := nBolPorPag -1
	
	If !(cOrig == "SM4M010" .Or. cOrig == "SM4M030")
		If !Empty(cBcoPdr)
			Default cArquivo := "\XML_BOLETO\B"+cBcoPdr+".XML"
		Else
			If lRestCall .And. Empty(cBcoPdr)
				help(2, "BOLETO", "Banco da conta a receber está em branco", "Informe um banco para esta conta.")
				Return lRet:= .F.
			Else
				Default cArquivo := cGetFile("*.XML|*.XML",OemToAnsi("Abrir Arquivo..."),,GetSOPath("SERVIDOR\XML_BOLETO\"),.T.,GETF_NOCHANGEDIR,.T.)
			EndIf
		EndIf
		
		If Empty(cArquivo) .And. !lRestCall
			Help(2,"ERRIMPR","Nenhum layout de impressão foi selecionado!","Escolha um Layout!")
			Return Nil
		EndIf
	EndIf
	
	If lRestCall .And. SE1->E1_CNAB != "1"
		help(2, "BOLETO", "Configurações do Cnab não foram informadas para esta conta a Receber.", "Altere a conta e informe os dados CNAB.")
		Return lRet:= .F.
	EndIf
	
	If !Empty(cArquivo)
		nHandle1	:= FOpen(cArquivo,64)
	EndIf
	
	If nHandle1 < 0
		Help(2,"ERRIMPR","Arquivo de layout não encontrado!")
		lRet:= .F.
		Return lRet
	EndIf
	
	FSEEK(nHandle1,0,0)
	nTamArq := FSEEK(nHandle1,0,2)
	FSEEK(nHandle1,0,0)   
	FREAD(nHandle1,@cBuffer,nTamArq)
	oBoleto := XmlParser(cBuffer,"",@cAviso,@cErro)	
	
	cLayout    := oBoleto:_CFG_BOLETO:_BANCO:TEXT
	oBankRule  := SmBankRule(cLayout)
		
	//TFont (): New (Nome,Tam,Tam,,Negrito,,,,,Sublinhado,Italico) 
	
	aNomeFonte := {{"T","Times New Roman"},;
				   {"A","Arial"},;
				   {"C","Courier New"}}       
				   
	dbSelectArea("SF2")			   
	dbSetOrder(1)       
	dbSelectArea("SD2")			   
	dbSetOrder(1)       
	
	dbSelectArea("SA1")			   
	dbSetOrder(1)       
	dbSeek(xFilial("SA1")+SE1->E1_PESSOA)        
	
	dbSelectArea("SA2")			   
	dbSetOrder(1)       
	
	dbSelectArea("SA6")
	dbSetOrder(1)
	       
	dbSelectArea("SE4")
	dbSetOrder(1)
	dbSeek(xFilial("SE4")+SE1->E1_BANCO+SE1->E1_AGENCIA+SE1->E1_CONTA)
	
	dbSelectArea("SEN")
	dbSetOrder(1)
	dbSeek(xFilial("SEN")+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_PESSOA+SE1->E1_SERIE)
	
	If !lRecursive
	
		If Type("oBoleto:_CFG_BOLETO:_ITENS:_TEXTO")=="A" 
			For nXi := 1 To Len(oBoleto:_CFG_BOLETO:_ITENS:_TEXTO)  
			
				cNomeFonte	:= aNomeFonte[aScan(aNomeFonte,{|x|Alltrim(x[1])==oBoleto:_CFG_BOLETO:_ITENS:_TEXTO[nXi]:_FONTE:TEXT})][2]     
				nTamFonte	:= &(oBoleto:_CFG_BOLETO:_ITENS:_TEXTO[nXi]:_TAMANHO:TEXT)*nFontFactor
				lNegrito	:= oBoleto:_CFG_BOLETO:_ITENS:_TEXTO[nXi]:_NEGRITO:TEXT == "S"
				lItalico 	:= oBoleto:_CFG_BOLETO:_ITENS:_TEXTO[nXi]:_ITALICO:TEXT == "S"
				lSublinha	:= oBoleto:_CFG_BOLETO:_ITENS:_TEXTO[nXi]:_SUBLINHADO:TEXT == "S"			
				
				//Verifica se já existe a fonte no array de fontes.
				If FPosFonte() <= 0
								
					Aadd(aFontes,{cNomeFonte,;
								AllTrim(Str(nTamFonte)),;
								Iif(lNegrito,"S","N"),;
								Iif(lSublinha,"S","N"),;
								Iif(lItalico,"S","N"),;                 						
								TFont():New(cNomeFonte,nTamFonte,nTamFonte,.T.,lNegrito,5,.T.,5,lSublinha,lItalico)}) 
		
				EndIf
			Next				
				
		ElseIf Type("oBoleto:_CFG_BOLETO:_ITENS:_TEXTO")=="O"    
			cNomeFonte	:= aNomeFonte[aScan(aNomeFonte,{|x|Alltrim(x[1])==oBoleto:_CFG_BOLETO:_ITENS:_TEXTO:_FONTE:TEXT})][2]     
			nTamFonte	:= &(oBoleto:_CFG_BOLETO:_ITENS:_TEXTO:_TAMANHO:TEXT)*nFontFactor
			lNegrito	:= oBoleto:_CFG_BOLETO:_ITENS:_TEXTO:_NEGRITO:TEXT == "S"
			lItalico	:= oBoleto:_CFG_BOLETO:_ITENS:_TEXTO:_ITALICO:TEXT == "S"
			lSublinha	:= oBoleto:_CFG_BOLETO:_ITENS:_TEXTO:_SUBLINHADO:TEXT == "S"			
				
			//Verifica se já existe a fonte no array de fontes.
			If FPosFonte() <= 0
								
				Aadd(aFontes,{cNomeFonte,;
							AllTrim(Str(nTamFonte)),;
							Iif(lNegrito,"S","N"),;
							Iif(lSublinha,"S","N"),;
							Iif(lItalico,"S","N"),;
							TFont():New(cNomeFonte,nTamFonte,nTamFonte,.T.,lNegrito,5,.T.,5,lSublinha,lItalico)}) 
		
			EndIf
		EndIf
		
		If Type("oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM")=="A" 
			For nXi := 1 To Len(oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM)  
			
				cNomeFonte	:= aNomeFonte[aScan(aNomeFonte,{|x|Alltrim(x[1])==oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM[nXi]:_FONTE:TEXT})][2]     
				nTamFonte	:= &(oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM[nXi]:_TAMANHO:TEXT)*nFontFactor
				lNegrito	:= oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM[nXi]:_NEGRITO:TEXT == "S"
				lItalico 	:= oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM[nXi]:_ITALICO:TEXT == "S"
				lSublinha	:= oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM[nXi]:_SUBLINHADO:TEXT == "S"			
				
				//Verifica se já existe a fonte no array de fontes.
				If FPosFonte() <= 0
								
					Aadd(aFontes,{cNomeFonte,;
								AllTrim(Str(nTamFonte)),;
								Iif(lNegrito,"S","N"),;
								Iif(lSublinha,"S","N"),;
								Iif(lItalico,"S","N"),;                 						
								TFont():New(cNomeFonte,nTamFonte,nTamFonte,.T.,lNegrito,5,.T.,5,lSublinha,lItalico)}) 
		
				EndIf
			Next				
				
		ElseIf Type("oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM")=="O"    
			cNomeFonte	:= aNomeFonte[aScan(aNomeFonte,{|x|Alltrim(x[1])==oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM:_FONTE:TEXT})][2]     
			nTamFonte	:= &(oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM:_TAMANHO:TEXT)*nFontFactor
			lNegrito	:= oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM:_NEGRITO:TEXT == "S"
			lItalico	:= oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM:_ITALICO:TEXT == "S"
			lSublinha	:= oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM:_SUBLINHADO:TEXT == "S"			
				
			//Verifica se já existe a fonte no array de fontes.
			If FPosFonte() <= 0
								
				Aadd(aFontes,{cNomeFonte,;
							AllTrim(Str(nTamFonte)),;
							Iif(lNegrito,"S","N"),;
							Iif(lSublinha,"S","N"),;
							Iif(lItalico,"S","N"),;
							TFont():New(cNomeFonte,nTamFonte,nTamFonte,.T.,lNegrito,5,.T.,5,lSublinha,lItalico)}) 
		
			EndIf
		EndIf
	EndIf
	
	If !lBrowse .And. cAlias == Nil
		cAliasRel := "SE1"
		DbSelectArea(cAliasRel)
	
		(cAliasRel)->( dbSetOrder(1) )
			
		cFilter := " E1_FILIAL == '" + xFilial("SE1") + "' .And. "
		cFilter += " E1_NUM    >= '" + cNumIni + "' .And. E1_NUM     <= '" + cNumFin + "' .And. "
		cFilter += " E1_SERIE  >= '" + cSerIni + "' .And. E1_SERIE   <= '" + cSerFin + "' .And. "
		cFilter += " E1_PARCELA>= '" + cParIni + "' .And. E1_PARCELA <= '" + cParFin + "' .And. "
		cFilter += " E1_TIPO   >= '" + cTipIni + "' .And. E1_TIPO    <= '" + cTipFin + "' .And. "
		cFilter += " E1_PESSOA >= '" + cPesIni + "' .And. E1_PESSOA  <= '" + cPesFin + "' "
		
		If !Empty(cFilOri)
			cFilter := " E1_FILIAL == '" + xFilial("SE1") + "' .And. "
			cFilter += " E1_NUM    >= '" + cNumIni + "' .And. E1_NUM     <= '" + cNumFin + "' .And. "
			cFilter += " E1_SERIE  >= '" + cSerIni + "' .And. E1_SERIE   <= '" + cSerFin + "' .And. "
			cFilter += " E1_PARCELA>= '" + cParIni + "' .And. E1_PARCELA <= '" + cParFin + "' .And. "
			cFilter += " E1_TIPO   >= '" + cTipIni + "' .And. E1_TIPO    <= '" + cTipFin + "' .And. "
			cFilter += " E1_PESSOA >= '" + cPesIni + "' .And. E1_PESSOA  <= '" + cPesFin + "' .And. "
			cFilter += " E1_FILORIG == '"+ cFilOri + "' "
		EndIf
		
		nCount := XSELECT #COUNT(.T.) FROM (TAB SE1 WHERE &cFilter)
		
		(cAliasRel)->( dbSetFilter({|| &cFilter },cFilter)  ) 
		(cAliasRel)->( DbGoTop() )
	Else
		nCount := 1
	EndIf	
	
	If lBOLPDF
		If !(nCount > 1 .And. lFWMS .And. !lRecursive)
			If !lRestCall
				oPrint := IIF(lFWMS .Or. SmIsHtml(), FWMSPrinter():New(cPDFName+".PDF", IMP_PDF, .T., "\system\", .T.), TMSPrinter():New("Boleto"))
				If lFWMS .Or. SmIsHtml()
					//oPrint:lInJob:= .T.
					oPrint:lServer := .T.
					oPrint:lPDFAsPNG := .T.
					oPrint:cPrinter	:=	""
					oPrint:SetResolution(78) // Tamanho estipulado para a Danfe
					oPrint:SetPortrait()
					oPrint:SetPaperSize(DMPAPER_A4)
					oPrint:SetMargin(60,60,60,60)
					oPrint:SetSysInterval(4000)
					oPrint:nDevice := IMP_PDF
					//oPrint:SetViewPDF(.F.)
				EndIf		
			EndIf
			
		EndIf
	Else
		If !(nCount > 1 .And. lFWMS .And. !lRecursive)
		oPrint := IIF(lFWMS, FWMSPrinter():New(cPDFName+".PDF", IMP_PDF, .T., "\system\", .T.), TMSPrinter():New("Boleto"))
		If lFWMS
			//oPrint:lInJob:= .T.
			oPrint:lServer := .T.
			oPrint:lPDFAsPNG := .T.
			oPrint:cPrinter	:=	""
			oPrint:SetResolution(78) // Tamanho estipulado para a Danfe
			oPrint:SetPortrait()
			oPrint:SetPaperSize(DMPAPER_A4)
			oPrint:SetMargin(60,60,60,60)
			oPrint:SetSysInterval(4000)
			oPrint:nDevice := IMP_PDF
			//oPrint:SetViewPDF(.F.)
		EndIf
	EndIf
	
	
	EndIf
	
	If cOrig == "SM1M140" .Or. cOrig == "SM4M010" .Or. cOrig == "SM4M030" .Or. cOrig == "SM1M01M"
		lBrowse := .F.
	EndIf
	
	Do While (cAliasRel)->( !Eof() )
		If nCount > 1 .And. lFWMS .And. !lRecursive
			SE1->(SmPrtBol(cAlias,nBolPorPag,cOrig,aImpBol,cArquivo ;
						, E1_NUM, E1_NUM ;
						, E1_SERIE, E1_SERIE ;
						, E1_PARCELA, E1_PARCELA ;
						, E1_TIPO, E1_TIPO ;
						, E1_PESSOA, E1_PESSOA, .T.))
			(cAliasRel)->( dbSkip() )
			Loop
		EndIf
		
		If cOrig == "SM1M140" .OR. cOrig == "SM1M01M"
			If aScan(aImpBol,{|x| x[1] == SE1->E1_FILIAL .And. x[2] == SE1->E1_NUM .And. x[3] == SE1->E1_PARCELA .And. x[4] == SE1->E1_TIPO .And. x[5] == SE1->E1_PESSOA .And. x[6] == SE1->E1_SERIE}) == 0
				(cAliasRel)->( DbSkip() )
				Loop
			EndIf
		EndIf
		
		If lBOLPDF
			cPDFName := SE1->(Alltrim(E1_NUM)+""+Alltrim(E1_PARCELA)+""+Alltrim(E1_TIPO)+""+Alltrim(E1_PESSOA)+""+Alltrim(E1_SERIE))
			If !(nCount > 1 .And. lFWMS .And. !lRecursive) .And. !SmIsHtml()		
				IF !lRestCall
					oPrint := FWMSPrinter():New(cPDFName+".PDF", IMP_PDF, .T., cLocal, .T.)
					oPrint:lPDFAsPNG := .T.
					oPrint:cPrinter	:=	""
					oPrint:SetResolution(78)
					oPrint:SetPortrait()
					oPrint:SetPaperSize(DMPAPER_A4)
					oPrint:SetMargin(60,60,60,60)
					oPrint:SetSysInterval(4000)
					oPrint:nDevice := IMP_PDF
					oPrint:lViewPDF := .F.
				Else
					oPrint := FWMSPrinter():New(cPDFName+".PDF", IMP_PDF, .T., cLocDest, .T., , , , , , .F., .F. )
					oPrint:SetMargin(60,60,60,60)
					oPrint:cPathPDF := cLocDest
					oPrint:SetPortrait()
					oPrint:SetResolution(78)		
					oPrint:SetPaperSize(DMPAPER_A4)	
				EndIf
			EndIf
		EndIf
		
		//Posiciona a pessoa
		SA1->(	DbSeek(xFilial("SA1")+(cAliasRel)->E1_PESSOA)	)
		
		//Posiciona o borderô
		SEN->(	DbSeek(xFilial("SEN")+(cAliasRel)->(E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE) ) )
	
		oPrint:StartPage()
		If Type("oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM")=="A" 
			For nXi := 1 To Len(oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM)      
			
				xExpress	:= oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM[nXi]:_CMSG:TEXT
				nLinIni		:= (&(oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM[nXi]:_LIN_INI:TEXT) + (1100 * nAuxBolPag)) * nLine
				nLinFin		:= (&(oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM[nXi]:_LIN_FIN:TEXT) + (1100 * nAuxBolPag)) * nLine
				nColIni		:= &(oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM[nXi]:_COL_INI:TEXT) * nColumn
				nColFin		:= &(oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM[nXi]:_COL_FIN:TEXT) * nColumn
				
				If Type("&xExpress") == "U"
					Help(2,"ERRLAYOUT","Erro na expressão: "+xExpress,"Corrija o Layout!")
					FClose(nHandle1)
					lRet:= .F.
					Return lRet
				EndIf		
				oPrint:SayBitmap(nLinIni,nLinFin, &xExpress,nColIni,nColFin)
			Next
			
		ElseIf Type("oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM")=="O"
		
			xExpress	:= oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM:_CMSG:TEXT
			nLinIni		:= (&(oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM:_LIN_INI:TEXT) + (1100 * nAuxBolPag)) * nLine
			nLinFin		:= (&(oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM:_LIN_FIN:TEXT) + (1100 * nAuxBolPag)) * nLine
			nColIni		:= &(oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM:_COL_INI:TEXT) * nColumn
			nColFin		:= &(oBoleto:_CFG_BOLETO:_ITENS:_IMAGEM:_COL_FIN:TEXT) * nColumn
			
			If Type("&xExpress") == "U"
				Help(2,"ERRLAYOUT","Erro na expressão: "+xExpress,"Corrija o Layout!")
				FClose(nHandle1)
				lRet:= .F.
				Return lRet
			EndIf		
		
			oPrint:SayBitmap(nLinIni,nLinFin,&xExpress,nColIni,nColFin)
			
		EndIf
		
		
		If Type("oBoleto:_CFG_BOLETO:_ITENS:_LINHA")=="A"
			For nXi := 1 To Len(oBoleto:_CFG_BOLETO:_ITENS:_LINHA)    
			
				nLinIni	:= (&(oBoleto:_CFG_BOLETO:_ITENS:_LINHA[nXi]:_LIN_INI:TEXT) + (1100 * nAuxBolPag)) * nLine
				nLinFin	:= (&(oBoleto:_CFG_BOLETO:_ITENS:_LINHA[nXi]:_LIN_FIN:TEXT) + (1100 * nAuxBolPag)) * nLine
				nColIni	:= &(oBoleto:_CFG_BOLETO:_ITENS:_LINHA[nXi]:_COL_INI:TEXT) * nColumn
				nColFin	:= &(oBoleto:_CFG_BOLETO:_ITENS:_LINHA[nXi]:_COL_FIN:TEXT) * nColumn
		
				oPrint:Line( nLinIni , nColIni  , nLinFin, nColFin )
			Next
		
		
		ElseIf Type("oBoleto:_CFG_BOLETO:_ITENS:_LINHA")=="O"   
			nLinIni	:= (&(oBoleto:_CFG_BOLETO:_ITENS:_LINHA:_LIN_INI:TEXT) + (1100 * nAuxBolPag)) * nLine
			nLinFin	:= (&(oBoleto:_CFG_BOLETO:_ITENS:_LINHA:_LIN_FIN:TEXT) + (1100 * nAuxBolPag)) * nLine
			nColIni	:= &(oBoleto:_CFG_BOLETO:_ITENS:_LINHA:_COL_INI:TEXT) * nColumn
			nColFin	:= &(oBoleto:_CFG_BOLETO:_ITENS:_LINHA:_COL_FIN:TEXT) * nColumn
		
			oPrint:Line( nLinIni , nColIni  , nLinFin, nColFin )
		
		EndIf
		
		
		If Type("oBoleto:_CFG_BOLETO:_ITENS:_TEXTO")=="A" 
			For nXi := 1 To Len(oBoleto:_CFG_BOLETO:_ITENS:_TEXTO)      
		               
				xExpress	:= oBoleto:_CFG_BOLETO:_ITENS:_TEXTO[nXi]:_CMSG:TEXT
				nLinIni		:= (&(oBoleto:_CFG_BOLETO:_ITENS:_TEXTO[nXi]:_LIN_INI:TEXT) + (1100 * nAuxBolPag)) * nLinText
				nColIni		:= (&(oBoleto:_CFG_BOLETO:_ITENS:_TEXTO[nXi]:_COL_INI:TEXT)) * nColText
				cNomeFonte	:= aNomeFonte[aScan(aNomeFonte,{|x|Alltrim(x[1])==oBoleto:_CFG_BOLETO:_ITENS:_TEXTO[nXi]:_FONTE:TEXT})][2]     
				nTamFonte	:= &(oBoleto:_CFG_BOLETO:_ITENS:_TEXTO[nXi]:_TAMANHO:TEXT)*nFontFactor
				lNegrito	:= oBoleto:_CFG_BOLETO:_ITENS:_TEXTO[nXi]:_NEGRITO:TEXT == "S"
				lItalico	:= oBoleto:_CFG_BOLETO:_ITENS:_TEXTO[nXi]:_ITALICO:TEXT == "S"
				lSublinha	:= oBoleto:_CFG_BOLETO:_ITENS:_TEXTO[nXi]:_SUBLINHADO:TEXT == "S"  
				
				If Type("&xExpress") == "U"
					Help(2,"ERRLAYOUT","Erro na expressão: "+xExpress,"Corrija o Layout!")
					FClose(nHandle1)
					lRet:= .F.
					Return lRet
				EndIf		
				
				oPrint:Say( nLinIni,nColIni,&xExpress,aFontes[FPosFonte()][6],,,,0)
			Next				
			
		
				
		ElseIf Type("oBoleto:_CFG_BOLETO:_ITENS:_TEXTO")=="O"    
				xExpress	:= oBoleto:_CFG_BOLETO:_ITENS:_TEXTO:_CMSG:TEXT
				nLinIni		:= (&(oBoleto:_CFG_BOLETO:_ITENS:_TEXTO:_LIN_INI:TEXT) + (1100 * nAuxBolPag)) * nLinText
				nColIni		:= (&(oBoleto:_CFG_BOLETO:_ITENS:_TEXTO:_COL_INI:TEXT)) * nColText
				cNomeFonte	:= aNomeFonte[aScan(aNomeFonte,{|x|Alltrim(x[1])==oBoleto:_CFG_BOLETO:_ITENS:_TEXTO:_FONTE:TEXT})][2]     
				nTamFonte	:= &(oBoleto:_CFG_BOLETO:_ITENS:_TEXTO:_TAMANHO:TEXT)*nFontFactor
				lItalico	:= oBoleto:_CFG_BOLETO:_ITENS:_TEXTO:_NEGRITO:TEXT == "S"
				lNegrito	:= oBoleto:_CFG_BOLETO:_ITENS:_TEXTO:_ITALICO:TEXT == "S"
				lSublinha	:= oBoleto:_CFG_BOLETO:_ITENS:_TEXTO:_SUBLINHADO:TEXT == "S"  
				
				If Type("&xExpress") == "U"
					Help(2,"ERRLAYOUT","Erro na expressão: "+xExpress,"Corrija o Layout!")
					FClose(nHandle1)
					lRet:= .F.
					Return lRet
				EndIf		
				
				oPrint:Say( nLinIni,nColIni,&xExpress,aFontes[FPosFonte()][6],,,,0)
			
		EndIf           
		
		If Type("oBoleto:_CFG_BOLETO:_ITENS:_CODBARRA")=="A" 
			For nXi := 1 To Len(oBoleto:_CFG_BOLETO:_ITENS:_CODBARRA)      
				xExpress	:= oBoleto:_CFG_BOLETO:_ITENS:_TEXTO:_CMSG:TEXT
				nLinIni	:= (&(oBoleto:_CFG_BOLETO:_ITENS:_LINHA[nXi]:_LIN_INI:TEXT) + (1100 * nAuxBolPag)) * nLinText
				nColIni	:= &(oBoleto:_CFG_BOLETO:_ITENS:_LINHA[nXi]:_COL_INI:TEXT) * nColText
				If Type("&xExpress") == "U"
					Help(2,"ERRLAYOUT","Erro na expressão: "+xExpress,"Corrija o Layout!")
					FClose(nHandle1)
					lRet:= .F.
					Return lRet
				EndIf		   
				
				If lFWMS
					oPrint:FwMSBAR("INT25"	,nLinIni,nColIni,&xExpress  ,oPrint,.F.,,,.02960,1)
				Else
					MSBAR3("INT25",nLinIni,nColIni,&xExpress  ,oPrint,.F.,/*Color*/,/*lHorz*/,.02960,1  ,/*lBanner*/,/*cFont*/,"C",.F.)
				EndIf
			Next
		ElseIf Type("oBoleto:_CFG_BOLETO:_ITENS:_CODBARRA")=="O"        
			xExpress:= oBoleto:_CFG_BOLETO:_ITENS:_CODBARRA:_CMSG:TEXT
			nLinIni	:= (&(oBoleto:_CFG_BOLETO:_ITENS:_CODBARRA:_LIN_INI:TEXT) + (1100 * nAuxBolPag)) * nLinText
			nColIni	:= &(oBoleto:_CFG_BOLETO:_ITENS:_CODBARRA:_COL_INI:TEXT) * nColText
			If Type("&xExpress") == "U"
				Help(2,"ERRLAYOUT","Erro na expressão: "+xExpress,"Corrija o Layout!")
				FClose(nHandle1)
				lRet:= .F.
				Return lRet
			EndIf		
		
			If lFWMS
				oPrint:FwMSBAR("INT25"	,nLinIni,nColIni,&xExpress  ,oPrint,.F.,,,0.02960,1)
			Else
				MSBAR3("INT25",nLinIni,nColIni,&xExpress  ,oPrint,.F.,/*Color*/,/*lHorz*/,.02960,1  ,/*lBanner*/,/*cFont*/,"C",.F.)
			EndIf
		
		EndIf
		
		If Type("oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM")=="A" 
			For nXi := 1 To Len(oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM)      
			
				xExpress	:= oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM[nXi]:_CMSG:TEXT
				nLinIni		:= (&(oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM[nXi]:_LIN_INI:TEXT) + (1100 * nAuxBolPag)) * nLinText
				nColIni		:= &(oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM[nXi]:_COL_INI:TEXT) * nColText
				cNomeFonte	:= aNomeFonte[aScan(aNomeFonte,{|x|Alltrim(x[1])==oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM[nXi]:_FONTE:TEXT})][2]     
				nTamFonte	:= &(oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM[nXi]:_TAMANHO:TEXT)*nFontFactor
				lNegrito	:= oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM[nXi]:_NEGRITO:TEXT == "S"
				lItalico	:= oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM[nXi]:_ITALICO:TEXT == "S"
				lSublinha	:= oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM[nXi]:_SUBLINHADO:TEXT == "S"  
				
				If Type("&xExpress") <> "A" .And. Type("&xExpress[1]") <> "C" .And. Type("&xExpress[2]") <> "N" .And. Type("&xExpress[3]") <> "N" 
					Help(2,"ERRLAYOUT","Erro na expressão: "+xExpress,"Corrija o Layout!")
					FClose(nHandle1)
					lRet:= .F.
					Return lRet
				EndIf		
		
		        //Impressão da mensagem do boleto fazendo a quebra de linha.
				For nXj := 1 to MlCount(AllTrim(&xExpress[1]),&xExpress[2])
					If &xExpress[3] < nXj
						Exit
					EndIf
					oPrint:Say( nLinIni,;
								nColIni,;
								MemoLine(AllTrim(&xExpress[1]),&xExpress[2],nXj),;
								aFontes[FPosFonte()][6],,,,0)
		
					// Cálculo da próxima linha.
					nLinIni := nLinIni+(nTamFonte * 50)/9
								
				Next nXj		
				
			Next nXi				
				
		ElseIf Type("oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM")=="O"    
				xExpress	:= oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM:_CMSG:TEXT
				nLinIni		:= (&(oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM:_LIN_INI:TEXT) + (1100 * nAuxBolPag)) * nLinText
				nColIni		:= (&(oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM:_COL_INI:TEXT)) * nColText
				cNomeFonte	:= aNomeFonte[aScan(aNomeFonte,{|x|Alltrim(x[1])==oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM:_FONTE:TEXT})][2]     
				nTamFonte	:= &(oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM:_TAMANHO:TEXT)*nFontFactor
				lItalico	:= oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM:_NEGRITO:TEXT == "S"
				lNegrito	:= oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM:_ITALICO:TEXT == "S"
				lSublinha	:= oBoleto:_CFG_BOLETO:_ITENS:_MENSAGEM:_SUBLINHADO:TEXT == "S"  
				
				If Type("&xExpress") <> "A" .And. Type("&xExpress[1]") <> "C" .And. Type("&xExpress[2]") <> "N" .And. Type("&xExpress[3]") <> "N" 
					Help(2,"ERRLAYOUT","Erro na expressão: "+xExpress,"Corrija o Layout!")
					FClose(nHandle1)
					lRet:= .F.
					Return lRet
				EndIf		
				
		        //Impressão da mensagem do boleto fazendo a quebra de linha.
				For nXj := 1 to MlCount(AllTrim(&xExpress[1]),&xExpress[2])
					If &xExpress[3] < nXj
						Exit
					EndIf
					oPrint:Say( nLinIni,;
								nColIni,;
								MemoLine(AllTrim(&xExpress[1]),&xExpress[2],nXi),;
								aFontes[FPosFonte()][6],,,,0)
		
					// Cálculo da próxima linha.
					nLinIni := nLinIni+(nTamFonte * 50)/9
								
				Next nXj		
			
		EndIf           
		
		If lBOLPDF
			If lFWMS .And. !SmIsHTml()
				
				If !lRestCall
					SmProtExec("File2Printer", {cLocal+cPDFName+".rel", "PDF"})
					WaitFGen(cLocal + cPDFName + ".PDF", 60, 2)	
					CpyS2T(cLocal + cPDFName + ".pdf", cLocDest)
					FErase(cLocal + cPDFName + ".pdf" )	
					FErase(oPrint:cFileName)
					FErase(oPrint:cFilePrint)
					oLogger:Put("Boletos salvos no diretorio " + cLocDest, cPDFName)
				Else
					WaitFGen(cLocDest + cPDFName + ".PDF", 60, 2)
				EndIF
				
			EndIf
		EndIf
						
		If nBolPorPag > 0 .And. nAuxBolPag < nBolPorPag
			nAuxBolPag++
		Else
			nAuxBolPag := 0
			oPrint:EndPage()
		EndIf
	
		If lBrowse
			Exit
		Else
			(cAliasRel)->( DbSkip() )
		EndIf
	EndDo
	
	If !lRecursive
		(cAliasRel)->( DbClearFilter() )
	EndIf
	
	FClose(nHandle1)
EndIf

If lFWMS .And. !lRestCall
	EndPrinter(oPrint, lFWMS)
 	SmProtExec("File2Printer", {cPDFName+".rel", "PDF"})
 	IF !FILE(cLocDest + cPDFName+".PDF")
		WaitFGen(cPDFName+".PDF", 60, 2)
	EndIf
	SmMoveFile(cPDFName+".PDF", "c:\")
	FErase(cPDFName+".rel")
ElseIf !lRestCall
	oPrint:Preview()
EndIf

If lBOLPDF
	If lFWMS .And. !SmIsHTML() .And. !lRestCall
		oLogger:Show()
	EndIF
	
	If lRestCall
		If !lContinua
			nHdl := fOpen("\cache\boleto\" + cPDFName + ".pdf")
			nHandle1 := fSeek(nHdl,0,2)
			fClose(nHdl)
		EndIf
		If !File(cLocDest + cPDFName + ".PDF")
			Help(2, "BOLETO", "Problemas na geração do boleto.", "")
			lRet := .F.
		Else
			cPDFContent := Encode64(SmMemoRead(cLocDest+cPDFName+".PDF"))
			SmRestResponse('{ "fileContent": "' + cPDFContent + '", "fileName":' + SmTrimJson(cPDFName+".PDF");
				+',"fileMD5":' + SmTrimJson(MD5(cPDFContent, 2)) + '}')
			lRet:= .T.
		EndIf
	EndIf
EndIf

RestAreas(aAreas)

Return lRet         
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FPosFonte  ³Autor ³ Rafael O. de Almeida ³ Data ³ 25/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna a posição da fonte no array de fontes.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/   
Static Function FPosFonte()

Local nPosFonte := aScan(aFontes,{|x|Alltrim(x[1])==cNomeFonte;
							.And. Alltrim(x[2])==AllTrim(Str(nTamFonte));
							.And. Alltrim(x[2])==AllTrim(Str(nTamFonte));
  							.And. Alltrim(x[3])==Iif(lNegrito,"S","N");
  							.And. Alltrim(x[4])==Iif(lSublinha,"S","N");
							.And. Alltrim(x[5])==Iif(lItalico,"S","N")})


Return nPosFonte

//-------------------------------------------------------------------
/*/{Protheus.doc} IsDigitado
Verifica se existe algum campo na SZ7 com conteúdo identico

@param cCont   Tipo: CHARACTER Conteúdo

@author Felipe Leno
@since 22/01/2013
/*/
//-------------------------------------------------------------------
Static Function IsDigitado(cCont)
Local lRet       := .T.

SZ7->(DBSetOrder(1))
//Se encontrou alguma configuração para esta Filial
If SZ7->(DBSeek(xFilial("SZ7")))
	//Enquanto não encontrar e se tratar de registros desse banco
	While lRet .And. SZ7->(Z7_FILIAL==xFilial("SZ7") .And. !EOF())
		//Compara os conteúdos
		If AllTrim(SZ7->Z7_CONT) == AllTrim(cCont)
			lRet := .F.
		EndIf
		
		If lRet
			SZ7->(DBSkip())
		EndIf
	EndDo
EndIf


Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} BuildExp
Constroi a expressão a ser gravada no arquivo XML.

@param lDigitado TIPO: BOOLEAN Trata-se de um campo digitado?
@param cExp      TIPO: CHARACTER Expressão

@return Caso seja digitado, retorna a própria expressão, caso contrário,
procura o conteúdo do campo cadastrado correspondente.

@author Felipe Leno
@since 22/01/2013
*/
//-------------------------------------------------------------------
Static Function BuildExp(lDigitado,cExp)
Local cRet       := cExp

If !lDigitado .And. !Empty(cExp)
	//Localiza o campo e atribui o conteudo.
	If(SZ7->(DBSeek(xFilial("SZ7")+Left(cExp,6))))
		cRet := SZ7->Z7_CONT
	EndIf
EndIf

Return AllTrim(cRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} Nro341LD
Monta a linha digitável do boleto bancário do itau.

@return a linha digitável .

@author Wilson Jorge Tedokon
@since 29/01/2013
/*/
//-------------------------------------------------------------------
Function Nro341LD()
Local cRet       := ""
 
cRet := 	SE1->E1_BANCO+"91.09"+SUBSTR(SE1->E1_NUMBCO,8,2)+;
			modulo10(SE1->E1_BANCO+"9109"+SUBSTR(SE1->E1_NUMBCO,8,2))+" "+;
			SUBSTR(SE1->E1_NUMBCO,10,5)+"."+SUBSTR(SE1->E1_NUMBCO,15,1)+;
			modulo10(SUBSTR(SE1->E1_AGENCIA,1,4)+SUBSTR(SE1->E1_CONTA,1,5)+"109"+SUBSTR(SE1->E1_NUMBCO,8,8))+;
			SUBSTR(SE1->E1_AGENCIA,1,3)+;
			modulo10(	SUBSTR(SE1->E1_NUMBCO,10,5)+;
						SUBSTR(SE1->E1_NUMBCO,15,1)+;
						modulo10(SUBSTR(SE1->E1_AGENCIA,1,4)+SUBSTR(SE1->E1_CONTA,1,5)+"109"+SUBSTR(SE1->E1_NUMBCO,8,8))+;
						SUBSTR(SE1->E1_AGENCIA,1,3);
						)+" "+;
			SUBSTR(SE1->E1_AGENCIA,4,1)+SUBSTR(SE1->E1_CONTA,1,4)+"."+SUBSTR(SE1->E1_CONTA,5,1)+;
			ALLTRIM(POSICIONE("SA6",1,SE1->E1_BANCO+SE1->E1_AGENCIA+SE1->E1_CONTA,"A6_DVCTA"))+"000"+;
			modulo10(	SUBSTR(SE1->E1_AGENCIA,4,1)+;
						SUBSTR(SE1->E1_CONTA,1,4)+;
						SUBSTR(SE1->E1_CONTA,5,1)+;
						ALLTRIM(POSICIONE("SA6",1,SE1->E1_BANCO+SE1->E1_AGENCIA+SE1->E1_CONTA,"A6_DVCTA"))+;
						"000")+" "+;
			IIF(	modulo11(;
						SE1->E1_BANCO+"9"+AllTrim(Str(SE1->E1_VENCREA-StoD("19971007")))+;
						StrZero(SE1->E1_SALDO*100,10)+"109"+SUBSTR(SE1->E1_NUMBCO,8,8)+;
						modulo10(SUBSTR(SE1->E1_AGENCIA,1,4)+SUBSTR(SE1->E1_CONTA,1,5)+"109"+SUBSTR(SE1->E1_NUMBCO,8,8))+;
						SUBSTR(SE1->E1_AGENCIA,1,4)+SUBSTR(SE1->E1_CONTA,1,5)+;
						ALLTRIM(POSICIONE("SA6",1,SE1->E1_BANCO+SE1->E1_AGENCIA+SE1->E1_CONTA,"A6_DVCTA"))+;
						"000") $"0|10",;
					"1",;
					modulo11(SE1->E1_BANCO+"9"+AllTrim(Str(SE1->E1_VENCREA-StoD("19971007")))+;
					StrZero(SE1->E1_SALDO*100,10)+"109"+SUBSTR(SE1->E1_NUMBCO,8,8)+;
					modulo10(SUBSTR(SE1->E1_AGENCIA,1,4)+SUBSTR(SE1->E1_CONTA,1,5)+"109"+SUBSTR(SE1->E1_NUMBCO,8,8))+;
					SUBSTR(SE1->E1_AGENCIA,1,4)+SUBSTR(SE1->E1_CONTA,1,5)+;
					ALLTRIM(POSICIONE("SA6",1,SE1->E1_BANCO+SE1->E1_AGENCIA+SE1->E1_CONTA,"A6_DVCTA"))+"000"))+;
					" "+AllTrim(Str(SE1->E1_VENCREA-StoD("19971007")))+StrZero(SE1->E1_SALDO*100,10)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Nro341CB
Monta o código de barras do boleto bancário do itau.

@return o código de barras do boleto.

@author Wilson Jorge Tedokon
@since 29/01/2013
*/
//-------------------------------------------------------------------
Function Nro341CB()
Local cRet       := ""

cRet := 	SE1->E1_BANCO+"9"+;
			IIF(	modulo11(;
					SE1->E1_BANCO+"9"+AllTrim(Str(SE1->E1_VENCREA-StoD("19971007")))+;
					StrZero((SE1->E1_SALDO*100),10)+"109"+SUBSTR(SE1->E1_NUMBCO,8,8)+;
					modulo10(SUBSTR(SE1->E1_AGENCIA,1,4)+SUBSTR(SE1->E1_CONTA,1,5)+"109"+SUBSTR(SE1->E1_NUMBCO,8,8))+;
					SUBSTR(SE1->E1_AGENCIA,1,4)+SUBSTR(SE1->E1_CONTA,1,5)+;
					ALLTRIM(POSICIONE("SA6",1,SE1->E1_BANCO+SE1->E1_AGENCIA+SE1->E1_CONTA,"A6_DVCTA"))+;
					"000") $"0|10",;
					"1",;
					modulo11(SE1->E1_BANCO+"9"+AllTrim(Str(SE1->E1_VENCREA-StoD("19971007")))+;
					StrZero((SE1->E1_SALDO*100),10)+"109"+SUBSTR(SE1->E1_NUMBCO,8,8)+;
					modulo10(SUBSTR(SE1->E1_AGENCIA,1,4)+SUBSTR(SE1->E1_CONTA,1,5)+"109"+SUBSTR(SE1->E1_NUMBCO,8,8))+;
					SUBSTR(SE1->E1_AGENCIA,1,4)+SUBSTR(SE1->E1_CONTA,1,5)+;
					ALLTRIM(POSICIONE("SA6",1,SE1->E1_BANCO+SE1->E1_AGENCIA+SE1->E1_CONTA,"A6_DVCTA"))+"000"))+;
			AllTrim(Str(SE1->E1_VENCREA-StoD("19971007")))+;
			StrZero((SE1->E1_SALDO*100),10)+"109"+SUBSTR(SE1->E1_NUMBCO,8,8)+;
			modulo10(SUBSTR(SE1->E1_AGENCIA,1,4)+SUBSTR(SE1->E1_CONTA,1,5)+"109"+SUBSTR(SE1->E1_NUMBCO,8,8))+;
			SUBSTR(SE1->E1_AGENCIA,1,4)+SUBSTR(SE1->E1_CONTA,1,5)+;
			ALLTRIM(POSICIONE("SA6",1,SE1->E1_BANCO+SE1->E1_AGENCIA+SE1->E1_CONTA,"A6_DVCTA"))+"000"

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} Instr34101
Monta a primeira instrução Itau

@return a primeira instrução Itau.

@author Wilson Jorge Tedokon
@since 29/01/2013
/*/
//-------------------------------------------------------------------
Function Instr34101()
Local cRet       := ""

cRet := 	IIF(	SE1->E1_TXMULTA > 0 ,;
					"APÓS "+DTOC(SE1->E1_VENCREA)+" MULTA DE R$ "+;
					AllTrim(Transform(SE1->E1_SALDO*SE1->E1_TXMULTA/100,PesqPict("SE1","E1_SALDO")))+".",;
					"")

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Instr34102
Monta a segunda instrução Itau

@return a segunda instrução Itau.

@author Wilson Jorge Tedokon
@since 29/01/2013
/*/
//-------------------------------------------------------------------
Function Instr34102()
Local cRet       := ""

cRet := 	IIF(	SE1->E1_INSTR1 == "34",;
					"PROTESTAR APÓS "+AllTrim(Transform(SE1->E1_DPROST,PesqPict("SE1","E1_DPROST")))+" DIAS CORRIDOS.",;
					IIF(	SE1->E1_INSTR2 == "34",;
							"PROTESTAR APÓS "+AllTrim(Transform(SE1->E1_DPROST,PesqPict("SE1","E1_DPROST")))+" DIAS CORRIDOS.",;
							IIF(	SE1->E1_INSTR1 == "35",;
									"PROTESTAR APÓS "+AllTrim(Transform(SE1->E1_DPROST,PesqPict("SE1","E1_DPROST")))+" DIAS ÚTEIS.",;
									IIF(	SE1->E1_INSTR2 == "35",;
											"PROTESTAR APÓS "+AllTrim(Transform(SE1->E1_DPROST,PesqPict("SE1","E1_DPROST")))+" DIAS ÚTEIS.","";
										);
								);
						);
				)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Instr34103
Monta a terceira instrução Itau

@return a terceira instrução Itau.

@author Wilson Jorge Tedokon
@since 29/01/2013
/*/
//-------------------------------------------------------------------
Function Instr34103()
Local cRet       := ""

cRet := 	IIF(	SE1->E1_TXJUROS > 0 .AND. SE1->E1_TPJUROS == "1",;
					"APÓS VENCIMENTO COBRAR MORA DE R$ "+;
					AllTrim(Transform(SE1->E1_SALDO*SE1->E1_TXJUROS/100,PesqPict("SE1","E1_SALDO")))+" AO DIA.",;
					IIF(	SE1->E1_TXJUROS > 0 .AND. SE1->E1_TPJUROS == "2",;
							"APÓS VENCIMENTO COBRAR MORA DE R$ "+;
							AllTrim(Transform(SE1->E1_SALDO*SE1->E1_TXJUROS/100,PesqPict("SE1","E1_SALDO")))+" AO MÊS","";
						);
				)	
				
Return cRet
				
				
//-------------------------------------------------------------------
/*/{Protheus.doc} Instr34104
Monta a quarta instrução Itau

@return a quarta instrução Itau.

@author Wilson Jorge Tedokon
@since 29/01/2013
*/
//-------------------------------------------------------------------
Function Instr34104()
Local cRet       := ""

cRet := 	IIF(	SE1->E1_INSTDES == "1",;
					"Concedido desconto de R$ "+ALLTRIM(TRANSFORM(SE1->E1_VLRDESC, PesqPict("SE1","E1_SALDO")))+"reais , neste documento.",;
					IIF(	SE1->E1_INSTDES == "2",;
							"Concedido desconto de "+ALLTRIM(TRANSFORM(SE1->E1_VLRDESC, PesqPict("SE1","E1_SALDO")))+" %, neste documento.","";
						);
				)				
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Nro237LD
Monta a linha digitável do boleto bancário do bradesco.

@return a linha digitável .

@author Wilson Jorge Tedokon
@since 29/01/2013
*/
//-------------------------------------------------------------------
Function Nro237LD()
Local cRet       := ""
 
cRet := 	FCODBARBCO((	SE1->E1_BANCO+"9"+;
							IIF(	SMMODULO11(	SE1->E1_BANCO+"9"+;
													AllTrim(Str(SE1->E1_VENCREA-StoD("19971007")))+;
													StrZero(SE1->E1_SALDO*100,10)+;
													StrZero(Val(SubStr(SE1->E1_AGENCIA,1,4)),4)+;
													IIF(Alltrim(SE1->(Posicione("SE4",1,E1_BANCO+E1_AGENCIA+E1_CONTA,"E4_CNTCRE"))) == "02", "02","09")+;
													SubStr(SE1->E1_NUMBCO,5,15)+StrZero(Val(SubStr(SE1->E1_CONTA,1,7)),7)+"0";
												)>0,;
									StrZero(	SMMODULO11(	SE1->E1_BANCO+"9"+AllTrim(Str(SE1->E1_VENCREA-StoD("19971007")))+;
																StrZero(SE1->E1_SALDO*100,10)+;
																StrZero(Val(SubStr(SE1->E1_AGENCIA,1,4)),4)+;
																IIF(Alltrim(SE1->(Posicione("SE4",1,E1_BANCO+E1_AGENCIA+E1_CONTA,"E4_CNTCRE"))) == "02", "02","09")+;
																SubStr(SE1->E1_NUMBCO,5,15)+;
																StrZero(Val(SubStr(SE1->E1_CONTA,1,7)),7)+"0";
															);
												,1;
											),;
									"1")+;
									AllTrim(Str(SE1->E1_VENCREA-StoD("19971007")))+;
									StrZero(SE1->E1_SALDO*100,10)+;
									StrZero(Val(SubStr(SE1->E1_AGENCIA,1,4)),4)+;
									IIF(Alltrim(SE1->(Posicione("SE4",1,E1_BANCO+E1_AGENCIA+E1_CONTA,"E4_CNTCRE"))) == "02", "02","09")+;
									SubStr(SE1->E1_NUMBCO,5,15)+;
									StrZero(Val(SubStr(SE1->E1_CONTA,1,7)),7)+"0"),;
								"CB",{5,5,5,6,5,6,1,14},{"."," ","."," ","."," "," "},"0")

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Nro237CB
Monta o código de barras do boleto bancário do bradesco.

@return o código de barras do boleto.

@author Wilson Jorge Tedokon
@since 29/01/2013
/*/
//-------------------------------------------------------------------
Function Nro237CB()
Local cRet       := ""

cRet := 	SE1->E1_BANCO+"9"+;
			IIF(	SMMODULO11(	SE1->E1_BANCO+"9"+AllTrim(Str(SE1->E1_VENCREA-StoD("19971007")))+;
									StrZero(SE1->E1_SALDO*100,10)+StrZero(Val(SubStr(SE1->E1_AGENCIA,1,4)),4)+;
									IIF(Alltrim(SE1->(Posicione("SE4",1,E1_BANCO+E1_AGENCIA+E1_CONTA,"E4_CNTCRE"))) == "02", "02","09")+;
									SubStr(SE1->E1_NUMBCO,5,15)+StrZero(Val(SubStr(SE1->E1_CONTA,1,7)),7)+"0")>0,;
					StrZero(	SMMODULO11	(	SE1->E1_BANCO+"9"+AllTrim(Str(SE1->E1_VENCREA-StoD("19971007")))+;
												StrZero(SE1->E1_SALDO*100,10)+StrZero(Val(SubStr(SE1->E1_AGENCIA,1,4)),4)+;
												IIF(Alltrim(SE1->(Posicione("SE4",1,E1_BANCO+E1_AGENCIA+E1_CONTA,"E4_CNTCRE"))) == "02", "02","09")+;
												SubStr(SE1->E1_NUMBCO,5,15)+StrZero(Val(SubStr(SE1->E1_CONTA,1,7)),7)+"0";
											),;
								1),;
					"1")+;
			AllTrim(Str(SE1->E1_VENCREA-StoD("19971007")))+StrZero(SE1->E1_SALDO*100,10)+;
			StrZero(VAL(SE1->E1_AGENCIA),4) +;
			 IIF(Alltrim(SE1->(Posicione("SE4",1,E1_BANCO+E1_AGENCIA+E1_CONTA,"E4_CNTCRE"))) == "02", "02","09")+;
			 SubStr(SE1->E1_NUMBCO,5,15)+StrZero(Val(SE1->E1_CONTA),7)+"0"

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Instr23701
Monta a primeira instrução Bradesco

@return a primeira instrução  Bradesco.

@author Wilson Jorge Tedokon
@since 29/01/2013
*/
//-------------------------------------------------------------------
Function Instr23701()
Local cRet       := ""

cRet := 	IIF(	SE1->E1_TXJUROS > 0 ,;
					"APÓS VENCIMENTO COBRAR MORA DE R$ "+;
					AllTrim(Transform(SE1->E1_SALDO*SE1->E1_TXJUROS/3000,PesqPict("SE1","E1_SALDO")))+;
					" AO DIA.",;
					"";
				)
				
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Instr23702
Monta a segunda instrução Bradesco

@return a segunda instrução  Bradesco.

@author Wilson Jorge Tedokon
@since 29/01/2013
*/
//-------------------------------------------------------------------
Function Instr23702()
Local cRet       := ""

cRet := 	IIF(	SE1->E1_TXMULTA > 0 ,;
					"APÓS "+DTOC(SE1->E1_VENCREA)+" MULTA DE R$ "+;
					AllTrim(Transform(SE1->E1_SALDO*SE1->E1_TXMULTA/100,PesqPict("SE1","E1_SALDO")))+".";
					,"";
				)
				
Return cRet			

//-------------------------------------------------------------------
/*/{Protheus.doc} Instr23703
Monta a terceira instrução Bradesco

@return a terceira instrução  Bradesco.

@author Wilson Jorge Tedokon
@since 29/01/2013
/*/
//-------------------------------------------------------------------
Function Instr23703()
Local cRet       := ""

cRet := 	IIF(	SE1->E1_PROST == "1",;
					"PROTESTAR APÓS "+AllTrim(Transform(SE1->E1_DPROST,PesqPict("SE1","E1_DPROST")))+;
					" DIAS CORRIDOS.",;
					IIF(	SE1->E1_PROST == "2",;
							"PROTESTAR APÓS "+AllTrim(Transform(SE1->E1_DPROST,PesqPict("SE1","E1_DPROST")))+;
							" DIAS ÚTEIS.";
							,"";
						);
				)
				
Return cRet

Static Function EndPrinter(oPrinter, lFWMS)
	If lFWMS
		FClose(oPrinter:nHandle)
	EndIf
Return

/*/{Protheus.doc} BoletoGBco
	Função para verificar se existe cadastrado um banco padrao no sistema

@param cProcFil, character, filial a utilizar o banco padrão
@param lListAll, boolean, define se o array retornado será uma lista com todos os bancos padrões encontrados para a empresa atual

@author Bruno Akyo Kubagawa
@since 21/02/2014
/*/
Function BoletoGBco(cProcFil, lListAll)
Local nCount     := 0
Local cWhere     := "A6_FILIAL == ?xFilial('SA6')?"
Local aRet       := {}
Local nX         := 0
Local aArea      := getArea()
Local nRecno
Default cProcFil := cFilAnt
Default lListAll := .F.

cWhere += " .And. !Empty(A6_PADRAO) .And. (A6_PADRAO == '3' .Or. (A6_PADRAO == '2' .And. A6_FILORIG == ?cProcFil?))"

aRet := XSELECT #(Recno()), #(A6_PADRAO), #(A6_FILORIG) ;
			FROM (TAB SA6 WHERE &cWhere) ;
			PARAMS { {"cProcFil", cProcFil} } ;
			COUNT TO nCount

If nCount > 0
	//Ao fim dessa função teremos um array com apenas uma posição
	//Pois devido a regra utilizada no cadastro do banco não é possível haver mais de um banco padrão por filial.
	//Também há a possibilidade de o array sair vazio, caso nenhum banco seja padrão na filial selecionada.
	For nX := 1 to Len(aRet)
		nRecno := aRet[nX, 1]
		If aRet[nX, 2] == "2"
			Exit
		EndIf
	Next nX
EndIf


If !lListAll
	FWFREEObj(aRet)

	If !Empty(nRecno)
		aRet := { nRecno }
	EndIf
EndIf

If Empty(aRet)
	aRet := {}
EndIf

RestArea(aArea)
Return aRet

/*/{Protheus.doc} BoletoXML
	Função para tratar a informação que esta no campo do layout do banco para o boleto

@author Bruno Akyo Kubagawa
@since 21/02/2014
/*/
Function BoletoXML(cArquivo)
Local cRet       := ""
Default cArquivo  := ""
If !Empty(cArquivo := AllTrim(Upper(cArquivo)))
	If At("XML_BOLETO",cArquivo) == 0
		cArquivo := "\XML_BOLETO\" + cArquivo 
	EndIf
	
	If At(".XML",cArquivo) == 0
		cArquivo += ".XML" 
	EndIf
	If IsSrvUnix()
		cArquivo := StrTran(cArquivo,"//","/")
	Else
		cArquivo := StrTran(cArquivo,"\\","\")  
	EndIf
EndIf	
cRet := cArquivo
Return cRet


/*/{Protheus.doc} CpLSIGCB()
Retorna o campo livre do código de barras do banco 104 - SIGCB

@author Rafael Machado
@since 10/09/2014
/*/
Function CpLSIGCB()
Local cConvenio := Alltrim(SE1->(Posicione("SE4",1,E1_BANCO+E1_AGENCIA+E1_CONTA,"E4_CONTRA")))
Local cRet       := ""

cRet := cConvenio + MODULO11(cConvenio) + LEFT(SE1->E1_NUMBCO, 3) + "1"
cRet += SUBSTR(SE1->E1_NUMBCO, 4, 3) + "4" + SUBSTR(SE1->E1_NUMBCO, 7, 9) 

Return cRet

/*/{Protheus.doc} CBarSIGCB()
Retorna o código de barras do banco 104 - SIGCB

@author Rafael Machado
@since 10/09/2014
/*/
Function CBarSIGCB()
Local cRet      := ""
Local cPartCod
Local cDvConv
Local cConvenio := Alltrim(SE1->(Posicione("SE4",1,E1_BANCO+E1_AGENCIA+E1_CONTA,"E4_CONTRA")))
Local cDVGeral

cDvConv := MODULO11(cConvenio)

cPartCod := AllTrim(Str(SE1->E1_VENCREA-StoD("19971007")))+StrZero((SE1->E1_SALDO*100),10)
cPartCod += CpLSIGCB()
cPartCod += MODULO11(CpLSIGCB())

cDvGeral := MODULO11(SE1->E1_BANCO + "9" + cPartCod)

cRet := SE1->E1_BANCO + "9" + IIF(cDvGeral $ "0|1|10", "1", cDvGeral)
cRet += cPartCod

Return cRet

/*/{Protheus.doc} LDSIGCB()
Retorna o código de linha digitável do banco 104 - SIGCB

@author Rafael Machado
@since 10/09/2014
/*/
Function LDSIGCB()
Local cRet       := ""
Local cCodBar    := CBarSIGCB()

cRet := LEFT(cCodBar, 4) + SUBSTR(cCodBar, 20, 1) + "." + SUBSTR(cCodBar, 21, 4) + MODULO10(LEFT(cCodBar, 4) + SUBSTR(cCodBar, 20, 5)) + " "
cRet += SUBSTR(cCodBar, 25, 5) + "." + SUBSTR(cCodBar, 30, 5) + MODULO10(SUBSTR(cCodBar, 25, 10)) + " "
cRet += SUBSTR(cCodBar, 35, 5) + "." + SUBSTR(cCodBar, 40, 5) + MODULO10(SUBSTR(cCodBar, 35, 10)) + " "
cRet += SUBSTR(cCodBar, 5, 1) + " "
cRet += SUBSTR(cCodBar, 6, 4) + SUBSTR(cCodBar, 10, 10) 

Return cRet