#INCLUDE "KEXR820.ch"
#INCLUDE "rwmake.ch"

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁKEXR820   ╨ Autor Ё Rodrigo Gomes      ╨ Data Ё  11/02/04   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Descricao Ё Relatorio mensal de desperdicio.				                 ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё Especifico Kodak                                           ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Function KEXR820()

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Declaracao de Variaveis                                             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local cDesc1  := STR0001 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2  := STR0002 //"de acordo com os parametros informados pelo usuario."
Local cDesc3  := STR0003 //"Relatorio mensal de desperdicio"
Local cPict   := ""
Local titulo  := STR0003 //"Relatorio mensal de desperdicio"

Local Cabec1  := ""
Local Cabec2  := ""
Local imprime := .T.
Local aOrd    := {}

Private nLin         := 80
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 220
Private tamanho      := "G"
Private nomeprog     := "KEXR820" // Coloque aqui o nome do programa para impressao no cabecalho
Private cPerg        := "KEXR82"
Private nTipo        := 18
Private aReturn      := { STR0004, 1, STR0005, 2, 2, 1, "", 1} //"Zebrado"###"Administracao"
Private aOrdem       := {STR0023,STR0024} // Filial+Produto / Produto+Filial
Private nLastKey     := 0
Private cbtxt      	:= Space(10)
Private cbcont     	:= 00
Private CONTFL     	:= 01
Private m_pag      	:= 01
Private wnrel      	:= "KEXR820" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString := "SD3"

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁCaso os registros contendo os parametros do relatorio nao existam no SX1, Cria-osЁ
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AjustaSX1()

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica as perguntas selecionadas                                        Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//| mv_par01  Filial de ?                      			                        |
//| mv_par02  Filial ate ?                                                    |
//| mv_par03  Data de ?                                                       |
//| mv_par04  Data ate ?                                                      |
//| mv_par05  Produto de ?                                                    |
//| mv_par06  Produto ate ?                                                   |
//| mv_par07  Custo: --> 1 = Medio / 2 = Ultimo Preco de Compra               |
//| mv_par08  Tipo de Relatorio:  --> 1 = Analitico / 2 = Sintetico           |
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

Pergunte(cPerg,.F.)

dbSelectArea("SD3")
dbSetOrder(6)

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta a interface padrao com o usuario...                           Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrdem,,Tamanho)
          
If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Adiciona ao titulo do relatorio os complementos da opcao...         Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
titulo := STR0003 + " - " + If(aReturn[8]==1,STR0023,STR0024) + " - " + If(MV_PAR08==1,STR0020,STR0021)

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processamento. RPTSTATUS monta janela com a regua de processamento. Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
RptStatus({|| RunReport(Cabec1,Cabec2,Titulo) },Titulo)

//здддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁApos a geracao do relatorio fecha a area de trabalhoЁ
//юдддддддддддддддддддддддддддддддддддддддддддддддддддды
#IFDEF TOP
	dbSelectArea("TMP")
	dbCloseArea()
#ELSE
	DbSelectArea( "SD3" )
	RetIndex("SD3")
#ENDIF

dbSelectArea("SD3")
dbSetOrder(1)

Return

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Fun┤└o    ЁRUNREPORT ╨ Autor Ё Rodrigo Gomes      ╨ Data Ё  09/02/04   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Descri┤└o Ё Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS ╨╠╠
╠╠╨          Ё monta a janela com a regua de processamento.               ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё Programa principal                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo)

Local cQuery   := ""
Local cFiltro  := ""			
Local cInd     := ""
Local cKey     := ""
Local cDescPrd := ""
Local cCabNew  := ""
Local cCondicao:= ""
Local cFil     := ""
Local aAreaSM0 := SM0->(GetArea())

Private aTotProd := {0,0,0,0,0}
Private aTotFil  := {0,0,0,0,0}
Private aTotGer  := {0,0,0,0,0}	
Private nCusto,nCusQua,nPerc,nPerda,nProd := 0
Private lImpri   := .T.
Private cFilSD3  := ""
Private cLinha   := ""
Private cSD3     := ""
Private cSB1     := ""
Private cSB2     := ""
Private cProdSD3 := ""

dbSelectArea("SB2") 
dbSetOrder(1)

dbSelectArea("SB1") 
dbSetOrder(1)

//здддддддддддддддддддддд©
//ЁDefinicao do CabecalhoЁ
//юдддддддддддддддддддддды
//                   1         2         3         4         5         6         7         8         9         100       110       120       130       140       150       160       170       180       190
//         012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Cabec1 := STR0006 //"Produto           Descricao                        Custo Unitario   % Desperdicio   Total Desperdicio   Custo ma Qualidade      Producao"
                  // XXXXXXXXXXXXXXX   XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX   999,999,999.99           99:99         99999999.99       9,999,999.9999   99999999.99

Do Case
   Case MV_PAR08 == 1 .AND. aReturn[8]==2
        Cabec1 := STR0006 // Analitico por Produto + Filial
   Case MV_PAR08 == 1 .AND. aReturn[8]==1
        Cabec1 := STR0027 // Analitico por Filial + Produto
        cLinha := "---------------------------------------------      --------------   -------------   -----------------   ------------------   ---------------"
   Case MV_PAR08 == 2 .AND. aReturn[8]==1
        Cabec1 := STR0029 // Sintetico por Filial
        cLinha := "                                                                  -------------       -----------------   ------------------   -------------"
   Case MV_PAR08 == 2 .AND. aReturn[8]==2
        Cabec1 := STR0029 // Sintetico por Produto
        cLinha := "                                                                  -------------       -----------------   ------------------   -------------"
EndCase   
   
#IFNDEF TOP	

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Trabalha os dados dos arquivos gerados pela IndRegua         Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cInd:= Criatrab(Nil,.F.)
	DbSelectArea("SD3")
	dbSetOrder(1)
   If aReturn[8]==1
	   cKey    := "D3_FILIAL+D3_COD" // Filial + Produto
   Else
	   cKey    := "D3_COD+D3_FILIAL" // Produto + Filial
   Endif
	cFiltro += "D3_FILIAL >= '" + mv_par01 + "' .And. "
	cFiltro += "D3_FILIAL <= '" + mv_par02 + "' .And. "
	cFiltro += "Dtos(D3_EMISSAO) >= '" + Dtos(mv_par03) + "' .And. "
	cFiltro += "Dtos(D3_EMISSAO) <= '" + Dtos(mv_par04) + "' .And. "
	cFiltro += "(!Empty(D3_ENVELO) .OR. (Empty(D3_ENVELO) .And. D3_PA8PERD = '1')) .And. " 	
	cFiltro += "D3_COD >= '" + mv_par05 + "' .And. "
	cFiltro += "D3_COD <= '" + mv_par06 + "' "
	IndRegua("SD3",cInd,cKey,,cFiltro,STR0007) //"Selecionando Registro no SD3..."
	
	nIndSD3 := RetIndex("SD3")
	dbSelectArea("SD3")
	dbSetIndex(cInd+OrdBagExt())
	dbSetOrder(nIndSD3 + 1)
	dbGoTop()
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё SETREGUA -> Indica quantos registros serao processados para a regua Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	SetRegua(RecCount())
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд--д©
	//ЁVarre o SD3 enquanto nao for fim de arquivo, listando os desperdiciosЁ
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд--ды
	While SD3->( !EOF() )

		//здддддддддддддддддддддддддддддддддд©
		//ЁVerifica se posiciona o SB2 ou naoЁ
		//юдддддддддддддддддддддддддддддддддды
		If mv_par07 == 1 
			cFilB2 := IIf(xFilial("SB2") == "  ", xFilial("SB2"), SD3->D3_FILIAL)
			SB2->(dbSeek( cFilB2 + SD3->D3_COD + SD3->D3_LOCAL))
	   EndIf
	   	
	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁPosiciona no arquivo de produtos para atraves do campoЁ
		//ЁD3_COD, pegar a descricao do produto.                 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды	
		cFilB1 := IIf(xFilial("SB1") == "  ", xFilial("SB1"), SD3->D3_FILIAL)
		SB1->(dbSeek( cFilB1 + SD3->D3_COD))
					
		cSD3 := "SD3"
		cSB1 := "SB1"
		cSB2 := "SB2"
		
#ELSE
    
	 cQuery := " SELECT D3_FILIAL, D3_COD, B1_DESC, D3_TM, D3_PA8PERD, D3_QUANT, D3_ENVELO, B2_CM1, B1_UPRC  "
	 cQuery += " FROM " +RetSQLName("SD3")+" SD3, " +RetSQLName("SB2")+" SB2, " +RetSQLName("SB1")+" SB1 " 
    cQuery += " WHERE "
    
    If xFilial("SB2") == "  "
    	cQuery += " SB2.B2_FILIAL = '" + xFilial("SB2") + "' AND "	
    Else
    	cQuery += " SB2.B2_FILIAL = SD3.D3_FILIAL AND "
    EndIf 
    
    If xFilial("SB1") == "  "
    	cQuery += " SB1.B1_FILIAL = '" + xFilial("SB1") + "' AND "	
    Else
    	cQuery += " SB1.B1_FILIAL = SD3.D3_FILIAL AND "
    EndIf    
    
    cQuery += " SD3.D3_COD   = SB2.B2_COD AND "
    cQuery += " SD3.D3_LOCAL = SB2.B2_LOCAL AND "
    cQuery += " SD3.D3_COD   = SB1.B1_COD AND "
    
    cQuery += " SD3.D3_FILIAL  BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' AND "    
    cQuery += " SD3.D3_EMISSAO BETWEEN '" + DTOS(MV_PAR03) + "' AND '" + DTOS(MV_PAR04) + "' AND "
    cQuery += " SD3.D3_COD     BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' AND "    

	 cQuery += " (SD3.D3_ENVELO <> SPACE(10) OR (SD3.D3_ENVELO = SPACE(10) AND SD3.D3_PA8PERD = '1')) AND " 
	
    cQuery += " SD3.D_E_L_E_T_ <> '*' AND "
	 cQuery += " SB1.D_E_L_E_T_ <> '*' AND "
	 cQuery += " SB2.D_E_L_E_T_ <> '*' "
    
    If aReturn[8] == 1 // Filial + Produto
       cQuery += " ORDER BY D3_FILIAL, D3_COD "
    Else             // Produto + Filial
       cQuery += " ORDER BY D3_COD, D3_FILIAL "       
    Endif
	
	 cQuery := ChangeQuery(cQuery)

	 dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'TMP', .T., .F.)
	
	 TCSetField( "TMP", "D3_QUANT", "N", 11, 2 )
	 TCSetField( "TMP", "B2_CM1",   "N", 14, 4 )
	 TCSetField( "TMP", "B1_UPRC",  "N", 12, 2 )
	
	 dbSelectArea("TMP")
	
	 SetRegua(40)
	
	 cSD3 := "TMP"
	 cSB1 := "TMP"
	 cSB2 := "TMP"
	
	 While (cSD3)->(!EOF())	   
		
#ENDIF  

       cFilSD3  := (cSD3)->D3_FILIAL
		 cProdSD3 := (cSD3)->D3_COD
		 lImpri 	:= .T.
	
		 nPerda   := 0 
		 nProd    := 0
		 aTotProd := {0,0,0,0,0}
	
		 If MV_PAR08 == 1

		    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		  	 //Ё Imprime o Relatorio Analitico...                                    Ё
		    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		    If aReturn[8] == 1 // Filial + Produto
		   	 cCondicao := {|| (cSD3)->( !EOF() ) .And. (cSD3)->D3_FILIAL == cFilSD3 .And. (cSD3)->D3_COD == cProdSD3 }
		    Else             // Produto + Filial
		  	    cCondicao := {|| (cSD3)->( !EOF() ) .And. (cSD3)->D3_COD == cProdSD3 }
		    Endif
	
		  	 While Eval(cCondicao)

		   	 IncRegua()
          
		  		 //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		  		 //Ё Verifica o cancelamento pelo usuario...                             Ё
		  		 //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		  		 If lAbortPrint
		  		  	 @nLin,00 PSAY STR0008 //"*** CANCELADO PELO OPERADOR ***"
		  			 Exit
		  		 Endif
		
		  		 //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		  		 //Ё Impressao do cabecalho do relatorio. . .                            Ё
		  		 //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		  		 If nLin > 55
   		       If (MV_PAR08==1 .AND. aReturn[8]==2)
	            	 cCabNew := Cabec1 
		 			    nLin    := 8
		          Else
		             cCabNew := ""
		  			    nLin    := 6
		          Endif            
		  			 Cabec(Titulo,cCabNew,Cabec2,NomeProg,Tamanho,nTipo)
		  		 Endif
			
		  		 //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		  		 //Ё Opcao Filial + Produto. . .                                         Ё
		  		 //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		  	    If aReturn[8] == 1
		  	       If ((cSD3)->D3_FILIAL <> cFil)
		  		       If (!Empty(cFil), nLin+=2 ,)
		     	          cFil := (cSD3)->D3_FILIAL
		     		       @nLin,000 PSAY STR0025 + cFil + " " + Posicione("SM0",1,cEmpAnt+cFil,"M0_NOME")
			             nLin += 2
			             @nLin,000 PSAY cabec1
					       nLin ++
					       @nLin,000 PSAY cLinha
					       nLin ++		
			          Endif
			       Endif

					 //здддддддддддддддддддддддддддддддддддддддддддд---ддддддддддд©
					 //ЁVerifica se esta na mesma filial, caso nao seja, aglutina Ё
					 //ЁTotal Desperdicio e Producao.                             Ё
					 //юдддддддддддддддддддддддддддддддддддддддддддд---ддддддддддды
					 If cFilSD3 <> (cSD3)->D3_FILIAL 
						 ImpRelato(.F.)
						 lImpri  := .T.		            
					 EndIf

					 //здддддддддддддддддддддддддддддддддддддддддддддддддддд©
					 //ЁImprime os dados corrente do relatorio sem os totaisЁ
					 //юдддддддддддддддддддддддддддддддддддддддддддддддддддды
					 If lImpri	
					
						 //зддддддддддддддддддддддддддддддддддддддддд©
						 //Ё Busca o Nome das Filiais parametrizadas Ё
						 //юддддддддддддддддддддддддддддддддддддддддды
						 dbSelectArea("SM0")
						 dbSetOrder(1)
						 If dbSeek( cEmpAnt + (cSD3)->D3_FILIAL )
							 cFilD3  :=  SM0->M0_FILIAL
						 EndIf
				
						 RestArea(aAreaSM0)
		
						 dbSelectArea(cSD3)
				
						 nCusto := IIf(mv_par07 == 1, (cSB2)->B2_CM1, (cSB1)->B1_UPRC )
					
						 //зддддддддддддддддддддддддддддддддд©
						 //ЁImpressao dos dados do relatorio.Ё
						 //юддддддддддддддддддддддддддддддддды
						 @nLin,000 PSAY (cSD3)->D3_COD
						 @nLin,018 PSAY (cSB1)->B1_DESC
			
			          If aReturn[8] == 1
						    @nLin,051 PSAY Transform(nCusto,  PesqPict("SB2", "B2_CM1"))
			          Else
						    @nLin,051 PSAY AllTrim(cFilD3)
						    @nLin,068 PSAY Transform(nCusto,  PesqPict("SB2", "B2_CM1"))
			          Endif
			
						 cFilSD3  := (cSD3)->D3_FILIAL
			          cDescPrd := (cSB1)->B1_DESC
						 lImpri   := .F.
			
				    EndIf
		    
					 //зддддддддддддддддддддддддддддддддддддддддддддддддддд©
					 //ЁSoma a quantidade de producao, onde, D3_TM > 500 e Ё
					 //Ё!Empty(D3_ENVELO)                                  Ё
					 //юддддддддддддддддддддддддддддддддддддддддддддддддддды
					 If (cSD3)->D3_TM > "500"
						 If !Empty((cSD3)->D3_ENVELO) .And. (cSD3)->D3_PA8PERD != "1"
							 nProd += (cSD3)->D3_QUANT
						 ElseIf (cSD3)->D3_PA8PERD == "1"
							 nPerda += (cSD3)->D3_QUANT
						 EndIf
					 Else // menor ou igual a 500
						 If (cSD3)->D3_PA8PERD == "1"
							 nPerda -= (cSD3)->D3_QUANT
						 ElseIf !Empty((cSD3)->D3_ENVELO) .And. (cSD3)->D3_PA8PERD != "1"
							 nProd -= (cSD3)->D3_QUANT	
						 EndIf
					 EndIf
		
					 (cSD3)->( dbSkip() ) // Avanca o ponteiro do registro no arquivo

		    EndDo

			 //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			 //ЁCaso a quebra acontece por produto e por filial, imprime o restante,Ё
			 //Ёda coluna com os valores e imprime o total desse produto.           Ё
			 //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
			 ImpRelato(.T.)
		
			 //здддддддддддддддддддддддддддд©
			 //ЁImprime o total por filial. Ё
			 //юдддддддддддддддддддддддддддды
			 If (MV_PAR08 == 1 .AND. aReturn[8] == 1)
			    If ((cSD3)->D3_FILIAL <> cFil)
				    nLin ++
				    If nLin > 55
					    Cabec(Titulo,"",Cabec2,NomeProg,Tamanho,nTipo)
					    nLin := 6
				    Endif
			       @ nLin,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
			       nLin ++
			       @ nLin,000 PSay STR0025 //"TOTAL FILIAL - "
			       If Len(aTotFil) > 0
			          @nLin,016 PSAY cFilSD3 + " " + Posicione("SM0",1,cEmpAnt+cFil,"M0_NOME") // Filial
				       @nLin,074 PSAY Transform((aTotFil[3] / aTotFil[5]) * 100, PesqPict("SA3", "A3_COMIS"))
				       @nLin,092 PSAY Transform( aTotFil[3], PesqPict("SD3", "D3_QUANT"))
				       @nLin,108 PSAY Transform( aTotFil[4], PesqPict("SB2", "B2_CM1"))
				       @nLin,129 PSAY Transform( aTotFil[5], PesqPict("SD3", "D3_QUANT"))
			          aTotFil := {0,0,0,0,0}
			       Endif
			       nLin ++
			       @ nLin,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
			       nLin ++
			    Endif
			 Endif
	   
			 //здддддддддддддддддддддддддддд©
			 //ЁImprime o total por produto.Ё
			 //юдддддддддддддддддддддддддддды
		    If MV_PAR08 == 1 .AND. aReturn[8] == 2
			    @ nLin,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
			    nLin ++
			    @ nLin,000 PSay STR0009 //"TOTAL DO PRODUTO - "
			    If Len(aTotProd) > 0
      		    @nLin,020 PSAY cDescPrd  // Descricao do Produto
				    @nLin,093 PSAY Transform((aTotProd[3] / aTotProd[5]) * 100, PesqPict("SA3", "A3_COMIS"))
				    @nLin,107 PSAY Transform(aTotProd[3], PesqPict("SD3", "D3_QUANT"))
				    @nLin,125 PSAY Transform(aTotProd[4], PesqPict("SB2", "B2_CM1"))
				    @nLin,142 PSAY Transform(aTotProd[5], PesqPict("SD3", "D3_QUANT"))
		          nLin ++
		      	 @ nLin,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
		      	 nLin += 2
			    EndIf
		    Endif
		
       Else
   
          //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
        	 //Ё Imprime o Relatorio Sintetico...                                    Ё
       	 //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
          ImpRelSint(Cabec1,Cabec2,Titulo)

       Endif

	 EndDo
    
    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	 //Ё Impressao do cabecalho do relatorio. . .                            Ё
	 //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	 If nLin > 55
		 If (MV_PAR08==1 .AND. aReturn[8]==2)
		    cCabNew := Cabec1 
	 	    nLin    := 9
	    Else
	       cCabNew := ""
	       nLin    := 6
	    Endif            
	  	 Cabec(Titulo,cCabNew,Cabec2,NomeProg,Tamanho,nTipo)
	 Endif

	 //здддддддддддддддддддддддддддддд©
	 //ЁImprime o Rodape do relatorio.Ё
	 //юдддддддддддддддддддддддддддддды
    If MV_PAR08==2
	    nLin += 2
	    @ nLin,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
	    nLin ++
    Endif

	 If (MV_PAR08==1 .AND. aReturn[8]==2) // Opcao Produto+ Filial
	    -- nLin
	 Endif

	 @ nLin,000 PSay STR0028 // Total Geral
	 If Len(aTotGer) > 0
	    If (MV_PAR08==2 .or. aReturn[8]==1)
	  	    @nLin,074 PSAY Transform(aTotGer[2], PesqPict("SA3", "A3_COMIS"))
	 	    @nLin,092 PSAY Transform(aTotGer[3], PesqPict("SD3", "D3_QUANT"))
		    @nLin,108 PSAY Transform(aTotGer[4], PesqPict("SB2", "B2_CM1"))
	       @nLin,129 PSAY Transform(aTotGer[5], PesqPict("SD3", "D3_QUANT"))
       Else
	       @nLin,093 PSAY Transform(aTotGer[2], PesqPict("SA3", "A3_COMIS"))
   	    @nLin,107 PSAY Transform(aTotGer[3], PesqPict("SD3", "D3_QUANT"))
	       @nLin,125 PSAY Transform(aTotGer[4], PesqPict("SB2", "B2_CM1"))
	       @nLin,142 PSAY Transform(aTotGer[5], PesqPict("SD3", "D3_QUANT"))
       Endif
    EndIf

	 nLin ++
	 @ nLin,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
	 nLin ++

	 roda(CbCont,cbtxt,Tamanho)// Rodape do relatorio

	 //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	 //Ё Finaliza a execucao do relatorio...                                 Ё
	 //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	 Set Device To Screen

	 //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	 //Ё Se impressao em disco, chama o gerenciador de impressao...          Ё
	 //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	 If aReturn[5]==1
	 	 dbCommitAll()
	    SET PRINTER TO
	    OurSpool(wnrel)
	 Endif

    MS_FLUSH()

Return 

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁImpRelSint╨Autor  ЁVanderlei Piasse    ╨ Data Ё  12/03/2004 ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Imprime os dados do Relatorio Sintetico                    ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё Kodak                                                      ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function ImpRelSint(Cabec1,Cabec2,Titulo)

Local cFil      := ""
Local cCondicao := ""
Local cDescPrd  := ""
Local cCabNew   := ""
Local aAreaSM0  := SM0->(GetArea())

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime o cabecalho. . .                                            Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nLin > 55
   Cabec(Titulo,"",Cabec2,NomeProg,Tamanho,nTipo)
   nLin := 6
   @nLin,000 PSAY cabec1
   nLin ++
   @nLin,000 PSAY cLinha
Endif

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime o Relatorio Sintetico...                                    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If aReturn[8] == 1 // Filial + Produto
 	cCondicao := {|| (cSD3)->( !EOF() ) .And. (cSD3)->D3_FILIAL == cFilSD3 }
Else             // Produto + Filial
   cCondicao := {|| (cSD3)->( !EOF() ) .And. (cSD3)->D3_COD == cProdSD3 }
Endif
	
While Eval(cCondicao)

   IncRegua()
          
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Verifica o cancelamento pelo usuario...                             Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If lAbortPrint
    	@nLin,00 PSAY STR0008 //"*** CANCELADO PELO OPERADOR ***"
	   Exit
   Endif
	
   //здддддддддддддддддддддддддддддддддддддддддддд---ддддддддддд©
   //ЁVerifica se esta na mesma filial, caso nao seja, aglutina Ё
   //ЁTotal Desperdicio e Producao.                             Ё
   //юдддддддддддддддддддддддддддддддддддддддддддд---ддддддддддды
   If (cSD3)->D3_FILIAL <> cFilSD3
  	   ImpRelato(.F.)
   	lImpri  := .T.		            
   EndIf

   //здддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //ЁImprime os dados corrente do relatorio sem os totaisЁ
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддды
   If lImpri	
					
		nCusto   := IIf(mv_par07 == 1, (cSB2)->B2_CM1, (cSB1)->B1_UPRC )					
	   cFilSD3  := (cSD3)->D3_FILIAL
      cDescPrd := (cSB1)->B1_DESC
 	   lImpri   := .F.
			
   EndIf
		    
   //зддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //ЁSoma a quantidade de producao, onde, D3_TM > 500 e Ё
   //Ё!Empty(D3_ENVELO)                                  Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддды
   If (cSD3)->D3_TM > "500"
    	If !Empty((cSD3)->D3_ENVELO) .And. (cSD3)->D3_PA8PERD != "1"
		   nProd += (cSD3)->D3_QUANT
	   ElseIf (cSD3)->D3_PA8PERD == "1"
		   nPerda += (cSD3)->D3_QUANT
      EndIf
   Else // menor ou igual a 500
   	If (cSD3)->D3_PA8PERD == "1"
		   nPerda -= (cSD3)->D3_QUANT
	   ElseIf !Empty((cSD3)->D3_ENVELO) .And. (cSD3)->D3_PA8PERD != "1"
		   nProd -= (cSD3)->D3_QUANT	
  	   EndIf
	EndIf
		
	(cSD3)->( dbSkip() ) // Avanca o ponteiro do registro no arquivo

EndDo

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁCaso a quebra acontece por produto e por filial, imprime o restante,Ё
//Ёda coluna com os valores e imprime o total desse produto.           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
ImpRelato(.T.)
		
//здддддддддддддддддддддддддддд©
//ЁImprime o total por filial. Ё
//юдддддддддддддддддддддддддддды
If (MV_PAR08 == 2 .AND. aReturn[8] == 1)
   If ((cSD3)->D3_FILIAL <> cFil)
      nLin ++
      @ nLin,000 PSay STR0025 //"TOTAL FILIAL - "
      If Len(aTotFil) > 0
         @nLin,016 PSAY cFilSD3 + " " + Posicione("SM0",1,cEmpAnt+cFilSD3,"M0_NOME") // Filial
         @nLin,074 PSAY Transform((aTotFil[3] / aTotFil[5]) * 100, PesqPict("SA3", "A3_COMIS"))
         @nLin,092 PSAY Transform( aTotFil[3], PesqPict("SD3", "D3_QUANT"))
			@nLin,108 PSAY Transform( aTotFil[4], PesqPict("SB2", "B2_CM1"))
			@nLin,129 PSAY Transform( aTotFil[5], PesqPict("SD3", "D3_QUANT"))
			aTotFil := {0,0,0,0,0}
      Endif
      cFil := (cSD3)->D3_FILIAL
   Endif
Endif
	   
//здддддддддддддддддддддддддддд©
//ЁImprime o total por produto.Ё
//юдддддддддддддддддддддддддддды
If (MV_PAR08 == 2 .AND. aReturn[8] == 2)
   nLin ++
   @ nLin,000 PSay STR0009 //"TOTAL DO PRODUTO - "
   If Len(aTotProd) > 0
      @nLin,020 PSAY cDescPrd  // Descricao do Produto
		@nLin,074 PSAY Transform((aTotProd[3] / aTotProd[5]) * 100, PesqPict("SA3", "A3_COMIS"))
		@nLin,092 PSAY Transform(aTotProd[3], PesqPict("SD3", "D3_QUANT"))
		@nLin,108 PSAY Transform(aTotProd[4], PesqPict("SB2", "B2_CM1"))
		@nLin,129 PSAY Transform(aTotProd[5], PesqPict("SD3", "D3_QUANT"))
	EndIf
Endif

Return

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  Ё ImpRelato╨Autor  ЁRodrigo Gomes       ╨ Data Ё  12/02/2004 ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Imprime os dados do Relatorio                              ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё Kodak                                                      ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function ImpRelato(lTotal)               

Local cFilD3   := ""

nCusQua := nCusto * nPerda        // Custo Unitario * Total Desperdicio
nPerc   := (nPerda / nProd) * 100 // Total Desperdicio/Producao * 100

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁSoma valores no array Por Produto.                             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aTotProd[1] += nCusto
aTotProd[2] += nPerc
aTotProd[3] += nPerda
aTotProd[4] += nCusQua
aTotProd[5] += nProd

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁSoma valores no array Por Filial.                              Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aTotFil[1] += nCusto
aTotFil[2] += nPerc
aTotFil[3] += nPerda
aTotFil[4] += nCusQua
aTotFil[5] += nProd

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁSoma do Total Geral do relatorio.                              Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aTotGer[1] += nCusto
aTotGer[2] += nPerc
aTotGer[3] += nPerda
aTotGer[4] += nCusQua
aTotGer[5] += nProd

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁImprime o total do produto de acordo com a ordem do relatorio. Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If (MV_PAR08 == 1 .AND. aReturn[8] == 1)
   @nLin,074 PSAY Transform(nPerc,   PesqPict("SA3", "A3_COMIS"))
   @nLin,092 PSAY Transform(nPerda,  PesqPict("SD3", "D3_QUANT"))
   @nLin,108 PSAY Transform(nCusQua, PesqPict("SB2", "B2_CM1"))
   @nLin,129 PSAY Transform(nProd,   PesqPict("SD3", "D3_QUANT"))
   nLin ++
ElseIf (MV_PAR08 == 1 .AND. aReturn[8] == 2)
   @nLin,093 PSAY Transform(nPerc,   PesqPict("SA3", "A3_COMIS"))
   @nLin,107 PSAY Transform(nPerda,  PesqPict("SD3", "D3_QUANT"))
   @nLin,125 PSAY Transform(nCusQua, PesqPict("SB2", "B2_CM1"))
   @nLin,142 PSAY Transform(nProd,   PesqPict("SD3", "D3_QUANT"))
   nLin ++
Endif

nPerda := 0
nProd  := 0

Return(Nil)

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  Ё AjustaSX1╨Autor  ЁRodrigo Gomes       ╨ Data Ё  12/02/2004 ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Cria as perguntas no SX1                                   ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё Kodak                                                      ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function AjustaSX1()

PutSx1( "KEXR82", "01",STR0010,STR0010,STR0010,"mv_ch1","C",2,0,0,"G","","SM0","","",; //"Filial de ?"###"Filial de ?"###"Filial de ?"
"mv_par01","","","","","","","","","","","","","","","","")
PutSx1( "KEXR82", "02",STR0011,STR0011,STR0011,"mv_ch2","C",2,0,0,"G","","SM0","","",;  //"Filial ate ?"###"Filial ate ?"###"Filial ate ?"
"mv_par02","","","","","","","","","","","","","","","","")
PutSx1( "KEXR82", "03",STR0012,STR0012,STR0012,"mv_ch3","D",8,0,0,"G","","","","",; //"Data de ?"###"Data de ?"###"Data de ?"
"mv_par03","","","","","","","","","","","","","","","","")
PutSx1( "KEXR82", "04",STR0013,STR0013,STR0013,"mv_ch4","D",8,0,0,"G","","","","",;  //"Data ate ?"###"Data ate ?"###"Data ate ?"
"mv_par04","","","","","","","","","","","","","","","","")
PutSx1( "KEXR82", "05",STR0014,STR0014,STR0014,"mv_ch5","C",15,0,0,"G","","SB1","","",;  //"Produto de ?"###"Produto de ?"###"Produto de ?"
"mv_par05","","","","","","","","","","","","","","","","")
PutSx1( "KEXR82", "06",STR0015,STR0015,STR0014,"mv_ch6","C",15,0,0,"G","","SB1","","",;  //"Produto ate ?"###"Produto ate ?"###"Produto de ?"
"mv_par06","","","","","","","","","","","","","","","","")
PutSx1( "KEXR82", "07",STR0016,STR0016,STR0016,"mv_ch7","N",1,0,1,"C","","","","",; //"Custo:"###"Custo:"###"Custo:"
"mv_par07",STR0017,STR0017,STR0017,"",STR0018,STR0018,STR0018,"","","","","","","","","") //"Medio"###"Medio"###"Medio"###"Ult.Pr.Compra"###"Ult.Pr.Compra"###"Ult.Pr.Compra"
PutSx1( "KEXR82", "08",STR0019,STR0019,STR0019,"mv_ch8","N",1,0,1,"C","","","","",; //"Tipo de Relatorio:"###"Tipo de Relatorio:"###"Tipo de Relatorio:"
"mv_par08",STR0020,STR0020,STR0020,"",STR0021,STR0021,STR0021,"","","","","","","","","") //"Analitico"###"Analitico"###"Analitico"###"Sintetico"###"Sintetico"###"Sintetico"

Return(Nil)