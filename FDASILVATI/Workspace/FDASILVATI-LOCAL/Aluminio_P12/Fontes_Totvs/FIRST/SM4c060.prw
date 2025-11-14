#INCLUDE "Sm4c060.ch"
#INCLUDE "SDIC.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ SM4C060  ³ Autor ³ Silvia Taguti         ³ Data ³ 25/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relacao de Notas de Credito/Debito                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SM4C060()

Local cTitulo := OemToAnsi(STR0001) //"Relacao de Notas de Debito e Notas de Credito ao Cliente"
Local cPerg   := "M4C060"
Local Tamanho := "M"
Local aPerg   := {}

Aadd(aPerg,{"M4C060","01","Produto de         ?","¨De Producto       ?","From Product       ?","mv_ch1","C",15,0,0,"G"," ","mv_par01"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"})
Aadd(aPerg,{"M4C060","02","Produto ate        ?","¨A  Producto       ?","To Product         ?","mv_ch2","C",15,0,0,"G"," ","mv_par02"," "," "," ","ZZZZZZZZZZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"})
Aadd(aPerg,{"M4C060","03","Data de            ?","¨De Fecha          ?","From Date          ?","mv_ch3","D",8,0,0,"G"," ","mv_par03"," "," "," ","'01/01/02'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M4C060","04","Data ate           ?","¨A  Fecha          ?","To Date            ?","mv_ch4","D",8,0,0,"G"," ","mv_par04"," "," "," ","'31/12/05'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M4C060","05","Lista os Itens     ?","¨Listar los Items  ?","List the items     ?","mv_ch5","N",1,0,1,"C"," ","mv_par05","Sim","Si","Yes"," "," ","Nao","No","No"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M4C060","06","Cliente de         ?","¨De Proveedor      ?","From Supplier      ?","mv_ch6","C",6,0,0,"G"," ","mv_par06"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SA1"})
Aadd(aPerg,{"M4C060","07","Cliente ate        ?","¨A  Proveedor      ?","To Supplier        ?","mv_ch7","C",6,0,0,"G"," ","mv_par07"," "," "," ","ZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SA1"})
Aadd(aPerg,{"M4C060","08","Imprime            ?","¨Imprime           ?","Print              ?","mv_ch8","N",1,0,1,"C"," ","mv_par08","Nota de Credito","Nota de Credito","Nota de Credito"," "," ","Nota de Debito","Nota de Debito","Nota de Debito"," "," ","Ambos","Ambos","Ambos"," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M4C060","09","Qual moeda         ?","¨Cual moneda       ?","Which currency     ?","mv_ch9","N",1,0,1,"C"," ","mv_par09","","","",'&GetMv("MV_MOEDA1")',"","","","",'&GetMv("MV_MOEDA2")',"","","","",'&GetMv("MV_MOEDA3")',"","","","",'&GetMv("MV_MOEDA4")',"","","","",'&GetMv("MV_MOEDA5")',""})
Aadd(aPerg,{"M4C060","10","Outras moedas      ?","Otras monedas      ?","Other currencies   ?","mv_chA","N",1,0,1,"C"," ","mv_par10","Converter","Convertir","Convert"," "," ","Nao Imprimir","No Imprimir","Do Not Print"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})

CreateSX1(aPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01 // Produto de                                       ³
//³ mv_par02 // Produto ate                                      ³
//³ mv_par03 // Data de                                          ³
//³ mv_par04 // Data ate                                         ³
//³ mv_par05 // Lista os itens da nota                           ³
//³ mv_par06 // Fornecedor de                                    ³
//³ mv_par07 // Fornecedor ate                                   ³
//³ mv_par08 // Imprime                                          ³
//³ mv_par09 // Qual moeda                                       ³
//³ mv_par10 // Outras moedas                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//SetPrint(<nome do programa>,<titulo>,<pergunta>,<tamanho*>,<impressao sem interface>,<mostrar janela de impressao)
wnRel:= SetPrint("SM4C060",cTitulo,cPerg,Tamanho,.F.,.T.)

SetDefault()

RptStatus({|lEnd| SM4C060Imp(@lEnd,cTitulo,wnRel,Tamanho)},cTitulo)

EndPrint()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³SM4C060Imp³ Autor ³ Eduardo de Souza      ³ Data ³ 08/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Envia para funcao que faz a impressao do relatorio.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM4C060Imp(ExpL1,ExpC1,ExpC2,ExpC3)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 - lEnd                                               ³±±
±±³          ³ ExpC1 - Titulo do Relatorio                                ³±±
±±³          ³ ExpC2 - Nome do Relatorio                                  ³±±
±±³          ³ ExpC3 - Tamanho do Relatorio (P/M/G)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM4C060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SM4C060Imp(lEnd,cTitulo,wnRel,Tamanho)
   
Local nI   := 0
Local nIni := 0

Private cAliasSD   := ""
Private cAliasSF   := ""
Private cPontArqSF := ""
Private cPontArqSD := ""
Private cArqSF     := ""
Private cArqSD     := ""
Private cCamSF     := ""
Private cCamSD     := ""

If MV_PAR08 <> 3
	nIni := MV_PAR08
Else
	nIni     := 1
	MV_PAR08 := 2
EndIf

For nI := nIni To MV_PAR08
	cAliasSD   := "SD"+AllTrim(Str(nI))
	cAliasSF   := "SF"+AllTrim(Str(nI))
	cPontArqSF := cAliasSF+"->"
	cPontArqSD := cAliasSD+"->"
	cArqSF     := cAliasSF+"->F"+AllTrim(Str(nI))+"_" 
	cArqSD     := cAliasSD+"->D"+AllTrim(Str(nI))+"_"
	cCamSD     := "D"+AllTrim(Str(nI)) 
	cCamSF     := "F"+AllTrim(Str(nI)) 
	If mv_par05 == 2
		ImpSintet(@lEnd,cTitulo,wnRel,Tamanho)
	Else
		ImpAnalit(@lEnd,cTitulo,wnRel,Tamanho)
	EndIf
Next nI

Roda()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpSintet³ Autor ³ Silvia Taguti         ³ Data ³ 25/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime as NCPs e NDPs sem os Itens 	                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImprSintet(Void)                               	   		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM4C060.PRW                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
STATIC Function ImpSintet(lEnd,cTitulo,wnRel,Tamanho)

Local cCabec1    := " "
Local cCabec2    := " "
Local nLin       := 080
Local cNomeprog  := "SM4C060"
Local nTotGeral  := 0
Local nValMerc   := 0
Local nValBruto  := 0
Local nTotValBrut:= 0
Local lOper      := .T. 
Local cEmissao, cArq,cNotAnt    
Local nMoeda     := 1
Local aInfImps   := {}  //Array com as Informacoes dos Impostos "amarrados" a TES
Local cArray     := " " //Variavel que contera o nome do array a ser utilizado
Local nImpIncl   := 0
Local nImpDisc   := 0
Local nI		 := 0

Private aImposto := {}
Private aImpsInc := {0,0}  //Array dos Impostos Incluidos
Private aImpsDisc:= {0,0}  //Array dos Impostos Discriminidos
Private cFilAliaSF := ""
Private cFilAliaSD := ""


// 0        1         2         3         4         5         6         7         8         9        10        11        12        13
//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012//
//N O T A S   D E   D E B I T O  
//-------------------------------------------------------------------------------------------------------------------------------------
//NUMERO         SER  DATA      FORNECEDOR                                             TOTAL MERCADORIA   
//XXXXXXXXXXXXX  XXX  99/99/99  XXXXXX      XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  99,999,999,999.99  
//
//N O T A S   D E   C R E D I T O   
//-------------------------------------------------------------------------------------------------------------------------------------
//NUMERO         SER  DATA      FORNECEDOR                                             TOTAL MERCADORIA   
//XXXXXXXXXXXXX  XXX  99/99/99  XXXXXX      XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  99,999,999,999.99  

DbSelectArea("SA1")
DbSetOrder(1)
		
DbselectArea("SF4")
DbSetOrder(1)
             
DbSelectArea(cAliasSD)
DbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se e nova pagina           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nLin > 56
	nLin:=Cabec(cTitulo,cCabec1,cCabec2,cNomeprog,Tamanho)+1
   If cAliasSD == "SD1"
		@ nLin,000 PSAY OemToAnsi(STR0002) //"N O T A S   D E   C R E D I T O"
	Else
		@ nLin,000 PSAY OemToAnsi(STR0003) //"N O T A S   D E   D E B I T O"
	Endif	
	nLin++
	@ nLin,000 PSAY __PrtThinLine()
	nLin++
	@ nLin,000 PSAY OemToAnsi(STR0004)    //"NUMERO         SER  EMISSAO   CLIENTE                                INCLUIDO      DISCRIMINADO      TOTAL MERCAD.      TOTAL BRUTO "
	nLin++
Endif

DbselectArea(cAliasSF)
DbSetOrder(5)
DbSeek(xFilial(cAliasSF)+Dtos(MV_PAR03),.T.) //Emissao

SetRegua(RecCount()) // Total de Elementos da regua

cFilAliaSF := xFilial(cAliasSF)
While cAliasSF->&cArqSF.FILIAL == cFilAliaSF .And. ;
	  !&(cPontArqSF+"(Eof())") .and. Dtos(&cArqSF.EMISSAO) >= Dtos(MV_PAR03) .and. ;
      Dtos(&cArqSF.EMISSAO) <= Dtos(MV_PAR04)
                            
	IncRegua()				// Incrementa a regua
	If lEnd
		@PROW()+1,001 PSAY OemToAnsi(STR0005) //"CANCELADO PELO OPERADOR"
		loper:= .F.
		Exit
	Endif

	IF &cArqSF.PESSOA < MV_PAR06 .Or. &cArqSF.PESSOA > MV_PAR07
		Dbskip()
		Loop
	Endif

  	If cAliasSD == "SD1"
  		If &cArqSF.TIPO <> "2" //Filtrar Documentos diferentes de NCP
  			Dbskip()
		   Loop
  		EndIf       
   Else
   	If &cArqSF.TIPO <> "3" //Filtrar Documentos diferentes de NDP
  			Dbskip()
		   Loop
  		EndIf       
   Endif
    
  	nMoeda := Max(Val(&cArqSF.MOEDA),1)
	If MV_PAR10 == 2
    	If nMoeda != MV_PAR09
			Dbskip()
         Loop
		EndIf
  	EndIf              

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se e nova pagina           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nLin > 56
		nLin:=Cabec(cTitulo,cCabec1,cCabec2,cNomeprog,Tamanho)+1
		@ nLin,000 PSAY OemToAnsi(STR0006) //"NUMERO         SER  DATA      FORNECEDOR                                             TOTAL MERCADORIA"
		nLin++
	Endif

	nValMerc := 0
	nValBruto:= 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Incluido para acumular valores considerando parametros  	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea(cAliasSD)
	dbSetOrder(1)
	If DbSeek(xFilial(cAliasSD)+&cArqSF.DOC + &cArqSF.SERIE + &cArqSF.PESSOA + &cArqSF.TIPO)
		cNotAnt := &cArqSF.DOC + &cArqSF.SERIE + &cArqSF.PESSOA + &cArqSF.TIPO
		cFilAliaSD := xFilial(cAliasSD)
		While cAliasSD->&cArqSD.FILIAL == cFilAliaSD .And. !Eof() .And. ;
			  cNotAnt == &cArqSD.DOC + &cArqSD.SERIE + &cArqSD.PESSOA+&cArqSD.TIPO
			If lEnd
				@PROW()+1,001 PSAY OemToAnsi(STR0005) //"CANCELADO PELO OPERADOR"
				loper:= .F.
				Exit
			Endif

			IF &cArqSD.PESSOA < MV_PAR06 .Or. &cArqSD.PESSOA > MV_PAR07
				Dbskip()
				Loop
			Endif

			If &cArqSD.CODPROD < MV_PAR01 .Or. &cArqSD.CODPROD > MV_PAR02
				Dbskip()
				Loop
			Endif

			If &cArqSD.DTDIGIT < MV_PAR03 .Or. &cArqSD.DTDIGIT > MV_PAR04
				Dbskip()
				Loop
			Endif

			nValMerc := nValMerc + xMoeda(&cArqSD.TOTAL,nMoeda,MV_PAR09,&cArqSF.EMISSAO,,IIf(&cArqSF.TXMOEDA>0,&cArqSF.TXMOEDA,0));
	                    - xMoeda(&cArqSD.VALDESC,nMoeda,MV_PAR09,&cArqSF.EMISSAO,,IIf(&cArqSF.TXMOEDA>0,&cArqSF.TXMOEDA,0))	           	         	           
			
			aInfImps := TesImpInf(&cArqSD.TES)
			For nI := 1 To Len(aInfImps)
				cArray := If(aInfImps[nI][2]=="1","aImpsDisc","aImpsInc")
				&(cArray)[01] += xMoeda(&(cArqSD+"VALIMP"+aInfImps[nI][5]),Val(&cArqSF.MOEDA),mv_par09,&cArqSF.EMISSAO,,IIf(&cArqSF.TXMOEDA>0,&cArqSF.TXMOEDA,0))						
				&(cArray)[02] += xMoeda(&(cArqSD+"BASIMP"+aInfImps[nI][5]),Val(&cArqSF.MOEDA),mv_par09,&cArqSF.EMISSAO,,IIf(&cArqSF.TXMOEDA>0,&cArqSF.TXMOEDA,0))						
			Next nI
													
			dbSelectArea(cAliasSD)
			DbSkip()
		End
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime a linha da nota fiscal                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@nLin,000 PSAY &cArqSF.DOC
	@nLin,015 PSAY &cArqSF.SERIE
	@nLin,020 PSAY &cArqSF.EMISSAO
	@nLin,030 PSAY &cArqSF.PESSOA
		
	SA1->(DbSeek(xFilial("SA1")+&cArqSF.PESSOA))
	@nLin,037 PSAY Substr(SA1->A1_NOME,1,23)
	
	@nLin,060 PSAY aImpsInc[1]  Picture PesqPict(cAliasSD,cCamSD+"_VALIMP1")
	@nLin,078 PSAY aImpsDisc[1] Picture PesqPict(cAliasSD,cCamSD+"_VALIMP1")		
	nImpDisc  := nImpDisc+aImpsDisc[1]
	nImpIncl  := nImpIncl+aImpsInc[1]
	nValBruto := nValMerc + aImpsDisc[1]	
	@nLin,097 PSAY nValMerc  Picture PesqPict(cAliasSD,cCamSD+"_TOTAL")
	@nLin,114 PSAY nValBruto Picture PesqPict(cAliasSD,cCamSD+"_TOTAL")	    
	
	nLin++
  	nTotGeral:= nTotGeral + nValMerc 
  	nTotValBrut += nValBruto  	
	aImpsInc[1] := 0
	aImpsDisc[1]:= 0 
	
	dbSelectArea(cAliasSF)
	DbSkip()
EndDo

If lOper
	nLin++
	@nLin,000 PSAY __PrtThinLine()
	nLin++
	@nLin,000 PSAY OemToAnsi(STR0007) //"TOTAL MERCADORIA: "
	@nLin,114 PSAY nTotGeral Picture PesqPict(cAliasSD,cCamSD+"_TOTAL")
	nLin++
	@nLin,000 PSAY OemToAnsi(STR0008) //"TOTAL IMPOSTO INCLUIDO: "
	@nLin,114 PSAY nImpIncl Picture  PesqPict(cAliasSD,cCamSD+"_VALIMP1")		  
	nLin++
	@nLin,000 PSAY OemToAnsi(STR0009) //"TOTAL IMPOSTO DISCRIMINADO:"
	@nLin,114 PSAY nImpDisc Picture  PesqPict(cAliasSD,cCamSD+"_VALIMP1")		  
   nLin++
	@nLin,000 PSAY OemToAnsi(STR0010) //"TOTAL GERAL(MERCADORIA + IMP.DISCRIMINADO): "
	@nLin,114 PSAY nTotValBrut Picture PesqPict(cAliasSD,cCamSD+"_TOTAL")
	nLin++
	@nLin,000 PSAY __PrtThinLine()
Endif

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpAnalit³ Autor ³ Silvia Taguti         ³ Data ³ 25/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime as notas de credito/debito com os itens			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImpAnalit( Void )                              	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM4C060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ImpAnalit(lEnd,cTitulo,wnRel,Tamanho)
          
Local nFirst      := 0
Local nTotGeral   := 0
Local cCabec1     := " "
Local cCabec2     := " "
Local cNomeProg   := "SM4C060"
Local nSavOrder   := 0
Local loper		  := .T.
Local nValDesc    := 0
Local nTotDesco   := 0
Local cQuery	  := " "
Local cIndex 	  := CriaTrab("",.F.)
Local nIndex	  := 0
Local nLin        := 80
Local nMoeda      := 1
Local nValUnit    := 0
Local nValMerc    := 0
Local nTotal      := 0
Local cDocAnt     := ""
Local aInfImps   := {}  //Array com as Informacoes dos Impostos "amarrados" a TES
Local cArray     := " " //Variavel que contera o nome do array a ser utilizado
Local nImpIncl   := 0
Local nImpDisc   := 0
Local nI		 := 0

Private aImpostos :={}
Private dDtDig    := CTOD("  /  /  ")
Private aImpsInc := {0,0,0}  //Array dos Impostos Incluidos
Private aImpsDisc:= {0,0,0}  //Array dos Impostos Discriminidos
Private cFilAliaSF := ""
Private cFilAliaSD := ""
          
// 0        1         2         3         4         5         6         7         8         9        10        11        12        13
//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012//
//CODIGO DO MATERIAL  DESCRICAO                     CFO   TES INCL. DIS.   LOCAL      QUANTIDADE       VALOR UNITARIO  VALOR TOTAL      
//XXXXXXXXXXXXXXXX    XXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXX XXX         	   XX         999999999.99     999,999,999.99  99,999,999,999.99
DbSelectArea("SB1")
DbSetOrder(1)
                   
DbSelectArea("SF4")
DbSetOrder(1)

DbselectArea(cAliasSF)
DbSetOrder(5)
DbSeek(xFilial(cAliasSF)+Dtos(MV_PAR03),.T.) //Emissao

DbSelectArea(cAliasSD)
DbSetOrder(1)

cQuery 	+= "("+cCamSD+"_TIPO == '2' .Or. "+cCamSD+"_TIPO == '3') .And. "
cQuery 	+= cCamSD+"_CODPROD >= '"+MV_PAR01+"' .And. "
cQuery  += cCamSD+"_CODPROD <= '"+MV_PAR02+"' .And. "
cQuery 	+= cCamSD+"_PESSOA  >= '"+MV_PAR06+"' .And. "
cQuery  += cCamSD+"_PESSOA  <= '"+MV_PAR07+"' .And. "
cQuery 	+= "DTOS("+cCamSD+"_DTDIGIT) >= '"+DTOS(MV_PAR03)+"' .And. "
cQuery  += "DTOS("+cCamSD+"_DTDIGIT) <= '"+DTOS(MV_PAR04)+"' .And. "
cQuery  += cCamSD+"_FILIAL  == '"+xFilial("SD2")+"'"

IndRegua(cAliasSD,cIndex,IndexKey(),,cQuery)
nIndex := RetIndex(cAliasSD)
#IFNDEF TOP
	DbSetIndex(cIndex+OrdBagExt())
#ENDIF
DbSetOrder(nIndex+1)
xFilial(cAliasSD)

SetRegua(RecCount())	// Total de Elementos da regua

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se e nova pagina                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nLin > 56
	nLin:=Cabec(cTitulo,cCabec1,cCabec2,cNomeProg,Tamanho)+1
   If cAliasSD == "SD1"
		@ nLin,000 PSAY OemToAnsi(STR0002) //"N O T A S   D E   C R E D I T O"
	Else
		@ nLin,000 PSAY OemToAnsi(STR0003) //"N O T A S   D E   D E B I T O"
	Endif	
	nLin++
	@nLin,000 PSAY __PrtThinLine()	
	nLin++
	If nFirst != 0
		nLin++
	EndIf
Endif

DbSelectArea(cAliasSF)
DbSetOrder(5)

cFilAliaSF := xFilial(cAliasSF)
While cAliasSF->&cArqSF.FILIAL == cFilAliaSF .And. !&(cPontArqSF+"(Eof())") .and. ;
	  Dtos(&cArqSF.EMISSAO) >= Dtos(MV_PAR03) .and. ;
 		   Dtos(&cArqSF.EMISSAO) <= Dtos(MV_PAR04)

	IncRegua()			// Incrementa a Regua de processamento
	If lEnd
		@PROW()+1,001 PSAY OemToAnsi(STR0005) //"CANCELADO PELO OPERADOR"
		loper:= .F.
		Exit
	Endif 

	IF &cArqSF.PESSOA < MV_PAR06 .Or. &cArqSF.PESSOA > MV_PAR07
		Dbskip()
		Loop
	Endif

  	If cAliasSD == "SD1"
  		If &cArqSF.TIPO <> "2" //Filtrar Documentos diferentes de NCP
  			Dbskip()
		   Loop
  		EndIf       
   Else
   	If &cArqSF.TIPO <> "3" //Filtrar Documentos diferentes de NDP
  			Dbskip()
		   Loop
  		EndIf       
   Endif
   
   nMoeda := Max(Val(&cArqSF.MOEDA),1)
  	If MV_PAR10 == 2
    	If nMoeda != MV_PAR09
			DbSkip()         
     		Loop			
   	EndIf   
   EndIf
	
	DbSelectArea(cAliasSD)
	DbSetOrder(1)
	If DbSeek(xFilial(cAliasSD)+&cArqSF.DOC + &cArqSF.SERIE + &cArqSF.PESSOA + &cArqSF.TIPO)
		cDocAnt  := &cArqSF.DOC + &cArqSF.SERIE + &cArqSF.PESSOA + &cArqSF.TIPO
		cFilAliaSD := xFilial(cAliasSD)
		While cAliasSD->&cArqSD.FILIAL == cFilAliaSD .And. !Eof() .And. ;
			  cDocAnt == &cArqSD.DOC + &cArqSD.SERIE + &cArqSD.PESSOA+&cArqSD.TIPO
			If lEnd
				@PROW()+1,001 PSAY OemToAnsi(STR0005) //"CANCELADO PELO OPERADOR"
				loper:= .F.
				Exit
			Endif
			
			IF &cArqSD.PESSOA < MV_PAR06 .Or. &cArqSD.PESSOA > MV_PAR07
				Dbskip()
				Loop
			Endif

			If &cArqSD.CODPROD < MV_PAR01 .Or. &cArqSD.CODPROD > MV_PAR02
				Dbskip()
				Loop
			Endif

			If &cArqSD.DTDIGIT < MV_PAR03 .Or. &cArqSD.DTDIGIT > MV_PAR04
				Dbskip()
				Loop
			Endif

			aInfImps := TesImpInf(&cArqSD.TES)
			For nI := 1 To Len(aInfImps)
				cArray := If(aInfImps[nI][2]=="1","aImpsDisc","aImpsInc")
				&(cArray)[01] += xMoeda(&(cArqSD+"VALIMP"+aInfImps[nI][5]),Val(&cArqSF.MOEDA),mv_par09,&cArqSF.EMISSAO,,IIf(&cArqSF.TXMOEDA>0,&cArqSF.TXMOEDA,0))						
				&(cArray)[02] += xMoeda(&(cArqSD+"BASIMP"+aInfImps[nI][5]),Val(&cArqSF.MOEDA),mv_par09,&cArqSF.EMISSAO,,IIf(&cArqSF.TXMOEDA>0,&cArqSF.TXMOEDA,0))						
				&(cArray)[03] += &(cArqSD+"ALQIMP"+aInfImps[nI][5])						
			Next nI		
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se e nova pagina                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nLin > 56
				nLin:=Cabec(cTitulo,cCabec1,cCabec2,cNomeProg,Tamanho)+1
				If nFirst != 0
					nLin++
				EndIf
			Endif
		
			If nFirst == 0
				nFirst := 1
				ImprCabec(@nLin)
				nLin++
				@ nLin,000 Psay OemToAnsi(STR0011) //"CODIGO MATERIAL DESCRICAO                      TES  INCL. DIS. LOCAL NOTA ORIG.  SER.OR. QUANTIDADE    VLR UNITARIO      VALOR TOTAL"   
				nLin++
			Endif

			@nLin,000 PSay &cArqSD.CODPROD
		
			If SB1->(DbSeek(xFilial("SB1")+&cArqSD.CODPROD))
				@nLin,016 PSAY SubStr(SB1->B1_DESCRI,1,28)
			Endif
		
	 		nValUnit  := xMoeda(&cArqSD.PRCUNI,nMoeda,MV_PAR09,&cArqSF.EMISSAO,,IIf(&cArqSF.TXMOEDA>0,&cArqSF.TXMOEDA,0))
	  		nTotal    := xMoeda(&cArqSD.TOTAL,nMoeda,MV_PAR09,&cArqSF.EMISSAO,,IIf(&cArqSF.TXMOEDA>0,&cArqSF.TXMOEDA,0))
	   	    nValDesc  += xMoeda(&cArqSD.VALDESC,nMoeda,MV_PAR09,&cArqSF.EMISSAO,,IIf(&cArqSF.TXMOEDA>0,&cArqSF.TXMOEDA,0))
			nTotDesco += xMoeda(&cArqSD.VALDESC,nMoeda,MV_PAR09,&cArqSF.EMISSAO,,IIf(&cArqSF.TXMOEDA>0,&cArqSF.TXMOEDA,0))		   
			
			@nLin,047 PSAY &cArqSD.TES
			@nLin,050 PSAY aImpsInc[3]  Picture PesqPict(cAliasSD,cCamSD+"_ALQIMP1")
			@nLin,056 PSAY aImpsDisc[3] Picture PesqPict(cAliasSD,cCamSD+"_ALQIMP1")		
   		    @nLin,064 PSAY &cArqSD.LOCAL
            @nLin,069 PSAY &cArqSD.NFORI
            @nLin,082 PSAY &cArqSD.SERIORI
			@nLin,087 PSAY &cArqSD.QUANT   Picture PesqPict(cAliasSD,cCamSD+"_QUANT")
			@nLin,101 PSAY nValUnit        Picture Pesqpict(cAliasSD,cCamSD+"_PRCUNI")
			@nLin,114 PSAY nTotal          Picture PesqPict(cAliasSD,cCamSD+"_TOTAL") 
			nLin++
		
	   	    nValMerc  += xMoeda(&cArqSD.TOTAL,nMoeda,MV_PAR09,&cArqSF.EMISSAO,,IIf(&cArqSF.TXMOEDA>0,&cArqSF.TXMOEDA,0))
	   	    nTotGeral += xMoeda(&cArqSD.TOTAL,nMoeda,MV_PAR09,&cArqSF.EMISSAO,,IIf(&cArqSF.TXMOEDA>0,&cArqSF.TXMOEDA,0));
		  		     - xMoeda(&cArqSD.VALDESC,nMoeda,MV_PAR09,&cArqSF.EMISSAO,,IIf(&cArqSF.TXMOEDA>0,&cArqSF.TXMOEDA,0))
				
			DbSelectArea(cAliasSD)
  			DbSkip()
  			aImpsInc[3]   := 0
  			aImpsDisc[3]  := 0  			  			
		EndDo
		nFirst   := 0
		nImpDisc  += aImpsDisc[1]
   		nImpIncl  += aImpsInc[1]		
	Endif	
   
   DbSelectArea(cAliasSF)
  	If nValMerc > 0
		nLin++
		@nLin,000 PSAY OemToAnsi(STR0012) //"TOTAL INCL.:"
		@nLin,012 PSAY Val(Right(Str(aImpsInc[1]),16)) Picture PesqPict(cAliasSF,cCamSF+"_VALIMP1")
		@nLin,030 PSAY OemToAnsi (STR0013) //"TOTAL DISC.:"
		@nLin,042 PSAY aImpsDisc[1] Picture PesqPict(cAliasSF,cCamSF+"_VALIMP1")		
		@nLin,060 PSAY OemToAnsi(STR0014) //"DESC.:"
		@nLin,067 PSAY nValDesc Picture PesqPict(cAliasSF,cCamSF+"VALDESC")
		@nLin,096 PSAY OemToAnsi(STR0016) //"TOTAL MERCADORIA:"
		@nLin,115 PSAY nValMerc Picture PesqPict(cAliasSF,cCamSF+"_VALMERC")
		nLin++
		@nLin,000 PSAY __PrtThinLine()

		//Zera as variaveis acumuladoras das notas
	    nValUnit  := 0
	    nTotal    := 0
	    nValDesc  := 0
		nTotDesco := 0 
	 	nValMerc  := 0
  	    aImpsInc  := {0,0,0}
  		aImpsDisc := {0,0,0}  			
	Endif
	DbSkip()
EndDo

If (nTotGeral > 0) .and. lOper
    If nLin > 54
       nLin:=Cabec(cTitulo,cCabec1,cCabec2,cNomeProg,Tamanho)+1
	Endif		
	nLin+=2
	@nLin,000 PSAY OemToAnsi(STR0016) //"TOTAL MERCADORIA:"
	@nLin,115 PSAY nTotGeral Picture  PesqPict(cAliasSF,cCamSF+"_VALMERC")		  
	nLin++
	@nLin,000 PSAY OemToAnsi(STR0017) //"TOTAL IMPOSTO INCLUIDO:"
	@nLin,115 PSAY nImpIncl Picture  PesqPict(cAliasSF,cCamSF+"_VALIMP1")		  
	nLin++
	@nLin,000 PSAY OemToAnsi(STR0009) //"TOTAL IMPOSTO DISCRIMINADO:"
	@nLin,115 PSAY nImpDisc Picture  PesqPict(cAliasSF,cCamSF+"_VALIMP1")		  
   nLin++
	@nLin,000 PSAY OemToAnsi(STR0018) //"TOTAL GERAL (MERCADORIA + IMP.DISCR.): "
	@nLin,115 PSAY nTotGeral+nImpDisc Picture PesqPict(cAliasSF,cCamSF+"_VALMERC")
Endif

dbSelectArea(cAliasSD)
RetIndex(cAliasSD)

If File(cIndex+OrdBagExt())
	Ferase(cIndex+OrdBagExt())
Endif

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ImprCabec ³ Autor ³ Julio Cesar           ³ Data ³ 09/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime o Corpo da nota de debito/credito    		  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImprCabec(ExpN1)                  		             	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Posicao da Linha         		             	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM4C060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function ImprCabec(nLin)

DbSelectArea("SA1")
DbSetOrder(1)

// 0        1         2         3         4         5         6         7         8         9        10        11        12        13
//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012//
//NUMERO: XXXXXXXXXXXXX XXX  EMISSAO: 99/99/99  FORNECEDOR : XXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
nLin++
@nLin,000 PSAY OemToAnsi(STR0019)+&cArqSD.DOC+" "+&cArqSD.SERIE //"NUMERO: "
@nLin,027 PSAY OemToAnsi(STR0020)+Dtoc(&cArqSD.EMISSAO) //"EMISSAO: "
SA1->(DbSeek(xFilial("SA1")+&cArqSD.PESSOA))
@nLin,046 PSAY OemToAnsi(STR0021)+&cArqSD.PESSOA+" "+SA1->A1_NOME //"FORNECEDOR: "
nLin++    
@nLin,000 PSAY __PrtThinLine()

Return .T.
