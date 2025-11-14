#Include "FiveWin.ch"
#INCLUDE "KEXR550.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ KEXR550	³ Autor ³ Ronaldo Ricardo       ³ Data ³ 23.01.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ranking de Produtos por Preco ou por Quantidade 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ KEXR550(void)															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGALOJA 																  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXR550()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis 														  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL cDesc1     := STR0001  // Este programa ir  emitir um Ranking de Produtos por
LOCAL cDesc2     := STR0002  // Pre‡o ou Quantidade em Moeda Corrente.
LOCAL cDesc3     := ""
LOCAL cString    := "SD2"
PRIVATE aReturn  := { STR0003, 1, STR0004, 1, 2, 1, "",1 }
PRIVATE nomeprog :="KEXR550"		//"LOJR780"
PRIVATE cPerg	  :="KER550"		//"LJR780"
PRIVATE nLastKey :=0
PRIVATE Tamanho  :="G"
PRIVATE nTamanho :=0
PRIVATE wnrel    
PRIVATE titulo   := STR0005   // RANKING DE PRODUTOS
Private aImpostos := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas 								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CriaPerg()
pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros								  ³
//³ mv_par01				 // De Filial									  ³
//³ mv_par02				 // Ate Filial 								  ³
//³ mv_par03				 // De Grupo									  ³
//³ mv_par04				 // Ate o Grupo								  ³
//³ mv_par05				 // De Data 									  ³
//³ mv_par06				 // Ate a Data 								  ³
//³ mv_par07				 // De Produto 								  ³
//³ mv_par08				 // Ate o Produto 							  ³
//³ mv_par09				 // Ranking p/ Preco ou Quant.			  ³
//³ mv_par10				 // Ordem - Crescente/Decrescente		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT 							  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:="KEXR550"		//"LOJR780"
wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"")

If  nLastKey = 27
	  Return
Endif

nTamanho:=IIF(aReturn[4]==1,Getmv("MV_COMP"),Getmv("MV_NORM"))

SetDefault(aReturn,cString)
If nLastKey = 27
	Return
Endif

RptStatus({|lEnd| LJR780Imp(@lEnd,wnRel,cString)},Titulo)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ LJR780Imp³ Autor ³ Elaine F. T. Beraldo  ³ Data ³ 12.07.94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Ranking de Produtos p/ Preco ou por Quantidade³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ KEXR550(void)															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGALOJA 																  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function LJR780Imp(lEnd,wnRel,cString)
Local Cabec1,Cabec2
Local aCampos
Local aTam      := {}
LOCAL CPRODUTO  := "", cGrupo
LOCAL ccArqTra  := ""
LOCAL cIndice 	:= ""   
Local i       	:=0
Private cFilSD2, cFilSB1, cFilSF2
Private cCod, cFil, cQbrFil
Private nTotProd := 0, nTotGer := 0, nValIvd := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o Cabecalho														  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
           
Do Case
   Case cPaisLoc == "BRA" .or. cPaisLoc == "MEX" .Or. cPaisLoc == "VEN" .Or. cPaisLoc == "GUA"
		Cabec1 := STR0006  //   Produto      FIL     Descricao do Produto                                      Quantidade    Un                 Valor"
   Case cPaisLoc $ "CHI|SAL"
		Cabec1 := STR0027  //   Produto      FIL     Descricao do Produto                                      Quantidade    Un                 Valor"
	OtherWise
		Cabec1 := STR0006  //   Produto      FIL     Descricao do Produto                                      Quantidade    Un                 Valor"		
EndCase
	
Cabec2 := ""

///			1			 2 		  3			4			 5 		  6			7			 8 		  9			1			 2 		  3
///1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901
//"   Produto      FIL     Descricao do Produto                                      Quantidade    Un                 Valor"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt 	:= SPACE(10)
cbcont	:= 0
li 		:= 80
m_pag 	:= 1

// PRECO / QUANTIDADE   // Crescente/Decrescente
titulo := titulo+" - "+IIF(mv_par09==1,STR0007,STR0008)+" - "+IIF(mv_par10==1,STR0022,STR0023)	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera arquivo de Trabalho																	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCampos := {}
aTam:=TamSX3("B1_FILIAL")
AADD(aCampos,{"FILIAL" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("B1_GRUPO")
AADD(aCampos,{"GRUPO" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("B1_COD")
AADD(aCampos,{"COD" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("D2_QUANT")
AADD(aCampos,{"QUANT" ,"N",aTam[1] + 4,aTam[2]})
aTam:=TamSX3("D2_TOTAL")
AADD(aCampos,{"VALOR" ,"N",aTam[1] + 4,aTam[2]})


cArqTra := CriaTrab(aCampos)
dbUseArea( .T.,, cArqTra,cArqTra, .T. , .F. )
cArqTra1:=Substr(cArqTra,1,7)+"1"
/*
dbSelectArea("SB1")
SB1 -> ( dbSetOrder ( 1 ) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Localiza registro inicial 											  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSeek(MV_PAR01+MV_PAR07,.T.) // filial +  produto
SetRegua(RecCount())

While !Eof() .AND. B1_FILIAL	>= MV_PAR01 .AND. B1_FILIAL <= MV_PAR02; 
             .AND. B1_COD     >= MV_PAR07 .AND. B1_COD    <= MV_PAR08 

	   // Implementa Regua
	   IncRegua()
	   IF B1_GRUPO < mv_par03 .Or. B1_GRUPO > mv_par04
	   	dbSkip()
	   	loop
	   ENDIF
	   
	   dbSelectArea(cArqTra)
   	Reclock(cArqTra,.T.)
   	Replace GRUPO	with SB1->B1_GRUPO
   	Replace COD 	with SB1->B1_COD
   	msUnLock()
    	dbSelectArea("SB1")
	   dbSkip()
End
*/
dbSelectArea(cArqTra)
index on FILIAL+COD to &cArqTra1
                
dbSelectArea("SD2")
SD2 -> ( dbSetOrder ( 6 ) )

dbSeek(MV_PAR01+MV_PAR07,.T. )
SetRegua(RecCount())

While SD2->D2_FILIAL <= mv_par02 .And. !Eof()

	cFilSD2 := SD2->D2_FILIAL
	
	While !SD2->(Eof()) .And. SD2->D2_FILIAL == cFilSD2
		
		cFilSB1 := KxRetFil("SB1","SD2->D2_FILIAL")
		DbSelectArea("SB1")
		DbSetOrder(1)
		DbSeek(&(cFilSB1)+SD2->D2_COD)
		IF B1_GRUPO < mv_par03 .Or. B1_GRUPO > mv_par04
			DbSelectArea("SD2")		
			dbSkip()
			loop
		ENDIF

		DbSelectArea("SD2")
		
		If ! (SD2->D2_COD >= mv_par07) .or. ! (SD2->D2_COD <= mv_par08)
			DbSelectArea("SD2")		
			dbSkip( )
			Loop
		Endif

		IF SD2->D2_EMISSAO < mv_par05 .Or. SD2->D2_EMISSAO > mv_par06
			DbSelectArea("SD2")		
			dbSkip()
			Loop
		End
		
		cProduto := SD2->D2_COD
		cGrupo   := SB1->B1_GRUPO
		nQuant   := nValor:=0

		While !SD2->(Eof()) .And. SD2->D2_FILIAL == cFilSD2	.And. cProduto = SD2->D2_COD .And.;
				(SD2->D2_EMISSAO	>= mv_par05 .And. SD2->D2_EMISSAO <= mv_par06)			

			// Implementa Regua
			IncRegua()
/*			
			If L2_VENDIDO != "S"
				DbSelectArea("SD2")						
				dbSkip( )
				Loop
			End
*/			
			dbSelectArea( "SF4" )
			If ( dbSeek (xFilial("SF4")+ SD2->D2_TES ) )
				IF SF4->F4_DUPLIC != "S"
					dbSelectArea("SD2")
					dbSkip()
					Loop
				End
			End
			
			dbSelectArea("SD2")
			nQuant += SD2->D2_QUANT
			
			If cPaisLoc == "BRA"
				nValor+=SD2->D2_TOTAL + SD2->D2_VALIPI
				
			Else

			   aImpostos := {}	       
		       dbSelectArea("SF4")
		   	   dbSetOrder(1)
   			   dbSeek(xFilial("SF4")+SD2->D2_TES)  //TES

		      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		      //³ Armazena no array aImpostos todos os impostos cadastrados na TES do ³
		 	   //³ item 															   ³
		      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	   
		   	   aImpostos := TesImpInf(SD2->D2_TES)	   

               nValIvd := 0		                         
               If Len(aImpostos) > 0
			      For i:=1 to Len(aImpostos)
			         cCampo := aImpostos[i][2]  //Nome do campo onde grava os impostos
			         aTam:=TamSX3(cCampo)
			         cCampo := "SD2->"+cCampo
		             If aImpostos[i][3]=="1"  
			            nVALIVD	+=	Round(&(cCampo),aTam[2])	         
			         EndIf   
			      Next i 
               Endif 	 
               		      
               nValor+=SD2->D2_TOTAL + nVALIVD  
			EndIf
			
			SD2->(dbSkip())
		End
		
		dbSelectArea(cArqTra)
		Reclock(cArqTra,.T.)
		Replace FILIAL with cFilSD2
		Replace COD    with cProduto
		Replace GRUPO	with cGrupo
		Replace QUANT  with nQuant
		Replace VALOR  with nValor
		msUnLock()

		dbSelectArea("SD2")
		
	End
   
End


dbSelectArea(cArqTra)
SetRegua(RecCount())

cArqTra2 := Substr(cArqTra,1,7)+"2"
IF mv_par09==1 
   IF MV_PAR10 = 1
   	index on FILIAL+STR(VALOR,17,3) to &cArqTra2
   ELSE
	   index on FILIAL+DESCEND(STR(VALOR,17,3)) to &cArqTra2
   ENDIF
ELSE
   IF MV_PAR10 = 1
	   index on FILIAL+STR(QUANT,9,3) to &cArqTra2
   ELSE
	   index on FILIAL+DESCEND(STR(QUANT,9,3)) to &cArqTra2
   ENDIF
ENDIF
Set Index to &cArqTra2
dbGoTop()

If	RecCount()	==	0
	MsgInfo(OemToAnsi("Nao existem Dados para os Parametros Selecionados. Verifique."))	//	"Nao existem Dados para os Parametros Selecionados. Verifique."
	SET DEVICE TO SCREEN
	
	dbSelectArea( cArqTra )
	dbCloseArea()
	cDelArq := cArqTra+".DBF"
	FERASE(cDelArq)
	cDelArq := SubStr(cArqTra,1,7)+"*"+OrdBagExt()
	FERASE(cDelArq)
	
	RetIndex("SF2")
	RetIndex("SD2")
	
	Return
Endif

SetRegua(RecCount())

cQbrFil := FILIAL

While !Eof()

	 // Implementa Regua
	 IncRegua()

	IF (mv_par09==1 .And. VALOR==0) .Or. (mv_par09==2 .And. QUANT==0)
		dbSkip()
		loop
	ENDIF

	cCod:=COD
	cFil:=FILIAL
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Localiza registro no SD2												  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SD2")
	SD2 -> ( dbSetOrder ( 6 ) )
	dbSeek(cFil+cCod)

	dbSelectArea(cArqTra)

	IF lEnd
		@PROW()+1,001 PSAY STR0009   // CANCELADO PELO OPERADOR
		Exit
	Endif

	IF li > 55
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTamanho)
		li++
	ENDIF
	
   If cQbrFil <> FILIAL
      li := li + 1  
      @ li,000 PSAY STR0024 + cQbrFil		//"Total da Filial "
      @ li,024 PSAY Transform(nTotProd,"@E 9,999,999")  + STR0026	//" produtos"
      nTotProd := 0
      li := li + 2 
      cQbrFil := FILIAL      
   EndIf
   
	 @ li,000 PSAY SubsTr(SD2->D2_COD,1,15)
	 @ li,018 PSAY FILIAL
	 //* - Manutencao: Mon  04-22-1996   - BOPS N§ 4442
	 dbSelectArea("SB1")
	 dbSetOrder(1)
	 cFilSB1 := KxRetFil("SB1","SD2->D2_FILIAL")	 
	 dbSeek(&(cFilSB1)+SD2->D2_COD)
	 @ li,024 PSAY SubsTr(SB1->B1_DESC,1,50) 
	 
	 dbSelectArea(cArqTra)

	 @ li,080 PSAY QUANT picture PesqPict( "SD2" , "D2_QUANT",14)
	 @ li,096 PSAY SD2->D2_UM                                  
	 
	 Do Case
	    Case cPaisLoc == "BRA" .or. cPaisLoc == "MEX"  .Or. cPaisLoc == "VEN" .Or. cPaisLoc == "GUA"
			 @ li,108 PSAY VALOR picture PesqPict( "SD2" , "D2_TOTAL",14)
        Case cPaisLoc $ "CHI|SAL"
			 @ li,108 PSAY VALOR picture PesqPict( "SD2" , "D2_TOTAL")     
		  OtherWise
			 @ li,108 PSAY VALOR picture PesqPict( "SD2" , "D2_TOTAL",14)		  	 
    EndCase
     
	 li++
	 nTotProd := nTotProd + 1
	 nTotGer  := nTotGer  + 1
    dbSelectArea(cArqTra)
	 dbSkip()
End

IF li > 55
	cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTamanho)
	li++
ENDIF

li := li + 1  
@ li,000 PSAY STR0024 + cQbrFil		//"Total da Filial "
@ li,024 PSAY Transform(nTotProd,"@E 9,999,999") + STR0026		//" produtos"
li := li + 2 
@ li,000 PSAY STR0025		//"Total Geral "
@ li,024 PSAY Transform(nTotGer,"@E 9,999,999")  + STR0026		//" produtos"
li := li + 1 

IF li != 80
	roda(cbcont,cbtxt,tamanho)
EndIF

dbSelectArea( cArqTra )
dbCloseArea()
cDelArq := cArqTra+".DBF"
FERASE(cDelArq)
cDelArq := SubStr(cArqTra,1,7)+"*"+OrdBagExt()
FERASE(cDelArq)

RetIndex("SF2")
RetIndex("SD2")
dbSelectArea("SD2")
Set Filter To
Set Device To Screen
If aReturn[5] = 1
	Set Printer TO
	dbcommitAll()
	OurSpool(wnrel)
Endif
MS_FLUSH()
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CriaPerg	³ Autor ³ Ronaldo Ricardo       ³ Data ³ 23.01.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria as perguntas do relatorio									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGALOJA 																  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function CriaPerg()

LOCAL nFor1, nFor2
LOCAL aPerg    

aPerg := {}

 AADD(aPerg,{cPerg,"01",STR0010,STR0010,STR0010,"MV_CH1","C",02	,0	,0	,"G",""		,"mv_par01",""				,""		,""		,""					,""	,""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""})
 AADD(aPerg,{cPerg,"02",STR0011,STR0011,STR0011,"MV_CH2","C",02	,0	,0	,"G","(mv_par02>=mv_par01)"		,"mv_par02",""				,""		,""		,"ZZ"				,""	,""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""})
 AADD(aPerg,{cPerg,"03",STR0012,STR0012,STR0012,"MV_CH3","C",04	,0	,0	,"G",""		,"mv_par03",""				,""		,""		,""					,""	,""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SBM"	,""})
 AADD(aPerg,{cPerg,"04",STR0013,STR0013,STR0013,"MV_CH4","C",04	,0	,0	,"G","(mv_par04>=mv_par03)"		,"mv_par04",""				,""		,""		,""					,""	,""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SBM"		,""})
 AADD(aPerg,{cPerg,"05",STR0014,STR0014,STR0014,"MV_CH5","D",08	,0	,0	,"G",""		,"mv_par05",""				,""		,""		,""					,""	,""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""})
 AADD(aPerg,{cPerg,"06",STR0015,STR0015,STR0015,"MV_CH6","D",08	,0	,0	,"G","(mv_par06>=mv_par05)"		,"mv_par06",""				,""		,""		,"ZZ"					,""	,""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""}) 
 AADD(aPerg,{cPerg,"07",STR0016,STR0016,STR0016,"MV_CH7","C",15	,0	,0	,"G",""		,"mv_par07",""				,""		,""		,""					,""	,""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SB1"		,""})
 AADD(aPerg,{cPerg,"08",STR0017,STR0017,STR0017,"MV_CH8","C",15	,0	,0	,"G","(mv_par08>=mv_par07)"		,"mv_par08",""				,""		,""		,""			,""	,""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SB1"		,""})
 AADD(aPerg,{cPerg,"09",STR0018,STR0018,STR0018,"MV_CH9","N",01	,0	,0	,"C",""		,"mv_par09",STR0020				,STR0020		,STR0020		,""					,""	,STR0021       		,STR0021		,STR0021		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""})
 AADD(aPerg,{cPerg,"10",STR0019,STR0019,STR0019,"MV_CHA","N",01	,0	,0	,"C",""		,"mv_par10",STR0022				,STR0022		,STR0022		,""			,""	,STR0023        		,STR0023		,STR0023		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""})

ValidPerg(aPerg,cPerg)

Return(Nil)