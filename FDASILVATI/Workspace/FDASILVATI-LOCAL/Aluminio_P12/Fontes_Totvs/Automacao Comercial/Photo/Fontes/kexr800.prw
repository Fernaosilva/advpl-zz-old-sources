#INCLUDE "KEXR800.ch"
#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXR800   º Autor ³ Rodrigo Gomes      º Data ³  09/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio historico de transacoes por data.                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Kodak                                           º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ DATA     ³ BOPS ³Prograd.³ALTERACAO                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 11.05.05 ³081545³Machima ³Nao considerar os brindes para SAL,GUA e NIC³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

/*/

Function KEXR800()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1  := STR0001 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2  := STR0002 //"de acordo com os parametros informados pelo usuario."
Local cDesc3  := STR0003 //"Relatorio historico de transacoes por data"
Local cPict   := ""
Local titulo  := STR0003 //"Relatorio historico de transacoes por data"
Local nLin    := 80

Local Cabec1  := ""
Local Cabec2  := ""
Local imprime := .T.
Local aOrd    := {}

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 220
Private tamanho      := "G"
Private nomeprog     := "KEXR800" // Coloque aqui o nome do programa para impressao no cabecalho
Private cPerg        := "KEXR80"
Private nTipo        := 18
Private aReturn      := { STR0004, 1, STR0005, 2, 2, 1, "", 1} //"Zebrado"###"Administracao"
Private nLastKey     := 0
Private cbtxt      	 := Space(10)
Private cbcont     	 := 00
Private CONTFL     	 := 01
Private m_pag      	 := 01
Private wnrel      	 := "KEXR800" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString := "SF2"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso os registros contendo os parametros do relatorio nao existam no SX1, Cria-os³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| mv_par01  Filial de ?                      			        |
//| mv_par02  Filial ate ?                                      |
//| mv_par03  Numero de ?                                       |
//| mv_par04  Numero ate ?                                      |
//| mv_par05  Cliente de ?                                      |
//| mv_par06  Cliente ate ?                                     |
//| mv_par07  Loja de ?                                         |
//| mv_par08  Loja ate ?                                        |
//| mv_par09  Vendedor de ?                                     |
//| mv_par10  Vendedor ate ?                                    |
//| mv_par11  Data de ?                                         |
//| mv_par12  Data ate ?                                        |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte(cPerg,.F.)

dbSelectArea("SF2")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,,Tamanho)
          
If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Apos a geracao do relatorio fecha a area de trabalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF TOP
	dbSelectArea("TMP")
	dbCloseArea()
#ENDIF

dbSelectArea("SF2")
dbSetOrder(1)
SET(11,"ON")

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ Rodrigo Gomes      º Data ³  09/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local cQuery  := ""
Local cFilA1  := ""
Local cFilA3  := ""
Local cSF2    := ""
Local cSA1    := ""
Local cSA3    := ""
Local cFil    := ""
Local cLinha  := ""
Local dEmissao:= Ctod("")
Local nTotFil := 0
Local nTotEmi := 0
Local nTotGer := 0 
Local nVlrBrinde  := 0       //Valor corresponde a brindes por NF
Local nTotLiq := 0           //Total liquido da NF, sem somar os brindes
Local aArea   := GetArea()

dbSelectArea("SA1") // A1_FILIAL+A1_COD+A1_LOJA
dbSetOrder(1)

dbSelectArea("SA3") // A3_FILIAL+A3_COD
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao do Cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//                   1         2         3         4         5         6         7         8         9         100       110       120       130       140       150       160       170       180       190
//         012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Cabec1 := STR0006     //"Data      Hora   Numero Doc  Cliente    Nome Cliente                              Vendedor   Valor Total"
							 // 99/99/99  99:99  XXXXXX/XXX  XXXXXX/XX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XXXXXX  999,999,999.99
cLinha := "--------  -----  ----------  ---------  ----------------------------------------  --------   -----------"

#IFNDEF TOP
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Varre o SF2 enquanto nao for fim de arquivo, listando os historicos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SF2")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprimir todos os registros, mesmo os deletados						 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SET(11,"OFF")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ordena os registros por Data de Emissao + Filial						 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cChave := "DTOS(F2_EMISSAO)+F2_FILIAL"
   cArq   := CriaTrab(NIL,.F.)           
   IndRegua("SF2",cArq,cChave,,,,.F.) 
   dbGoTop()

	SF2->(dbSeek(DTOS(MV_PAR11)+MV_PAR01,.T.))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SetRegua(RecCount())
	
	While SF2->(!EOF()) .And. SF2->F2_FILIAL  <= MV_PAR02 .And.;
							   SF2->F2_EMISSAO <= MV_PAR12 
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Efetua o Filtro dos parametros³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (SF2->F2_DOC     < MV_PAR03 .Or. SF2->F2_DOC     > MV_PAR04) .Or.;
			(SF2->F2_CLIENTE < MV_PAR05 .Or. SF2->F2_CLIENTE > MV_PAR07) .Or.;
			(SF2->F2_LOJA    < MV_PAR06 .Or. SF2->F2_LOJA    > MV_PAR08) .Or.;
			(SF2->F2_VEND1   < MV_PAR09 .Or. SF2->F2_VEND1   > MV_PAR10)
			SF2->( dbSkip() )
	      Loop
	    EndIf

	   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona no arquivo de vendedores para atra ves do campo³
		//³F2_VEND1, para pegar os dados do vendedor.               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		cFilA3 := IIf(xFilial("SA3") == "  ", xFilial("SA3"), SF2->F2_FILIAL)
		SA3->(dbSeek( cFilA3 + SF2->F2_VEND1))
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona no Arquivo de Clientes atraves do campo, F2_COD+F2_LOCAL³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cFilA1 := IIf(xFilial("SA1") == "  ", xFilial("SA1"), SF2->F2_FILIAL)
		SA1->(dbSeek( cFilA1 + SF2->F2_CLIENTE + SF2->F2_LOJA))
		
		cSF2 := "SF2"
		cSA1 := "SA1"
		cSA3 := "SA3"

#ELSE
    
    cQuery := " SELECT F2_FILIAL,F2_EMISSAO,F2_HORA,F2_VALBRUT, F2_DOC, F2_SERIE, F2_CLIENTE, F2_LOJA, A1_COD, "		    
    cQuery += " A1_LOJA, A1_NOME, A3_COD, A3_NOME "    
    If cPaisLoc == "GUA"
	    cQuery += " , F2_KNOMCLI "
    EndIf
    cQuery += " FROM " +RetSQLName("SF2")+" SF2, " +RetSQLName("SA1")+" SA1, " +RetSQLName("SA3")+" SA3 "
	 cQuery += " WHERE SF2.F2_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' AND "    
    
    If xFilial("SA1") == "  "
    	cQuery += " SA1.A1_FILIAL = '" + xFilial("SA1") + "' AND "	
    Else
    	cQuery += " SA1.A1_FILIAL = SF2.F2_FILIAL AND "
    EndIf 
    
    cQuery += " SA1.A1_COD    = SF2.F2_CLIENTE AND "
 	 cQuery += " SA1.A1_LOJA   = SF2.F2_LOJA AND	 "
    cQuery += " SA1.D_E_L_E_T_ = ' ' AND "	

    If xFilial("SA3") == "  "
    	cQuery += " SA3.A3_FILIAL = '" + xFilial("SA3") + "' AND "	
    Else
    	cQuery += " SA3.A3_FILIAL = SF2.F2_FILIAL AND "
    EndIf 
	
	cQuery += " SA3.A3_COD    = SF2.F2_VEND1 AND "
   cQuery += " SA3.D_E_L_E_T_ = ' ' AND "	
   cQuery += " SF2.F2_EMISSAO BETWEEN '" + DTOS(MV_PAR11) + "' AND '" + DTOS(MV_PAR12) + "' AND "
	cQuery += " SF2.F2_DOC     BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "' AND "    
	cQuery += " SF2.F2_CLIENTE BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR07 + "' AND "    
	cQuery += " SF2.F2_LOJA    BETWEEN '" + MV_PAR06 + "' AND '" + MV_PAR08 + "' AND "    
	cQuery += " SF2.F2_VEND1   BETWEEN '" + MV_PAR09 + "' AND '" + MV_PAR10 + "' "    
   cQuery += " ORDER BY F2_EMISSAO,F2_FILIAL"
	
	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'TMP', .T., .F.)
	
	TCSetField( "TMP", "F2_EMISSAO", "D", 8, 0 )
	TCSetField( "TMP", "F2_VALBRUT", "N", 14, 2 )
	
	dbSelectArea("TMP")
	
	SetRegua(40)
	
	cSF2 := "TMP"
	cSA1 := "TMP"
	cSA3 := "TMP"
	
	While (cSF2)->(!EOF())
	
#ENDIF  
  
	IncRegua()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAbortPrint
		@nLin,00 PSAY STR0007 //"*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao do cabecalho do relatorio. . .                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,"",Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 6
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Quebra por Filial.					³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( (cSF2)->F2_FILIAL <> cFil .or. (cSF2)->F2_EMISSAO <> dEmissao )
		If (!Empty(cFil), nLin+=2 ,)
  	   cFil := (cSF2)->F2_FILIAL
		@nLin,000 PSAY STR0020+" - "+cFil+" "+ Posicione("SM0",1,cEmpAnt+cFil,"M0_NOME")
		nLin += 2
		@nLin,000 PSAY cabec1
		nLin ++
		@nLin,000 PSAY cLinha
		nLin ++		
    Endif

	dEmissao := (cSF2)->F2_EMISSAO
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Nao considerar os brindes     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	    
	If cPaisLoc $ "SAL|GUA|NIC"        
	   nVlrBrinde  := 0
	   SD2->(DbSetOrder(3))	        	        
	   SD2->(DbSeek(xFilial("SD2")+(cSF2)->F2_DOC+(cSF2)->F2_SERIE+(cSF2)->F2_CLIENTE+(cSF2)->F2_LOJA))	        
	   While !SD2->(Eof()) .AND. xFilial("SD2")+(cSF2)->F2_DOC+(cSF2)->F2_SERIE+(cSF2)->F2_CLIENTE+(cSF2)->F2_LOJA == ;
	      SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA
	      
	      If SD2->D2_BRINDE == "S"
	         nVlrBrinde  += SD2->D2_TOTAL
	      EndIf   
	      SD2->(DbSkip())
	   EndDo
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Impressao dos dados do relatorio.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@nLin,000 PSAY (cSF2)->F2_EMISSAO
	@nLin,010 PSAY Transform((cSF2)->F2_HORA,    PesqPict("SF2", "F2_HORA"))
	@nLin,017 PSAY (cSF2)->F2_DOC+"/"+(cSF2)->F2_SERIE
	@nLin,029 PSAY (cSA1)->A1_COD+"/"+(cSA1)->A1_LOJA

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime o campo f2_knomcli caso esteja preenchido, ³
	//³senao considera o nome do a1_nome.                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If cPaisLoc == "GUA"
       If !Empty((cSF2)->F2_KNOMCLI)
          @nLin,040 PSAY (cSF2)->F2_KNOMCLI
       Else 
          @nLin,040 PSAY (cSA1)->A1_NOME
       Endif
    Else
    	@nLin,040 PSAY (cSA1)->A1_NOME   
    Endif
    
    nTotLiq  := (cSF2)->F2_VALBRUT - nVlrBrinde
	@nLin,082 PSAY (cSA3)->A3_COD
	@nLin,090 PSAY Transform(nTotLiq, PesqPict("SF2", "F2_VALBRUT"))
	
	nTotFil += nTotLiq
	nTotEmi += nTotLiq
	nTotGer += nTotLiq

	nLin ++ // Avanca a linha de impressao
	
	(cSF2)->( dbSkip() ) // Avanca o ponteiro do registro no arquivo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Total por Filial.					   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( (cSF2)->F2_FILIAL <> cFil )
		nLin ++
		If nLin > 55
			Cabec(Titulo,"",Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 6
		Endif
		@nLin,000 PSAY STR0021 + " " + cFil
		@nLin,090 PSAY Transform( nTotFil , "@E 999,999,999.99" )
		nTotFil := 0
		nLin ++
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Total por Data de Emissao.		   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( (cSF2)->F2_EMISSAO <> dEmissao )
		nLin ++
		If nLin > 55
			Cabec(Titulo,"",Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 6
		Endif

	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³Totaliza por Data + Filial.	   ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If ( (cSF2)->F2_FILIAL == cFil )
			@nLin,000 PSAY STR0021 + " " + cFil
		   @nLin,090 PSAY Transform( nTotFil , "@E 999,999,999.99" )
		   nTotFil := 0
		   nLin += 2
		Endif
		@nLin,000 PSAY STR0022 + " " + Dtoc(dEmissao)
		@nLin,090 PSAY Transform( nTotEmi , "@E 999,999,999.99" )
		nTotEmi := 0
      nLin ++
	Endif

EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do cabecalho do relatorio. . .                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
	Cabec(Titulo,"",Cabec2,NomeProg,Tamanho,nTipo)
	nLin := 6
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do Total Geral do relatorio. . .                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLin += 2
@nLin,000 PSAY STR0023
@nLin,090 PSAY Transform( nTotGer , "@E 999,999,999.99" )

Roda(0,"",Tamanho)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

RestArea(aArea)

Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³Rodrigo Gomes       º Data ³  23/10/2003 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria as perguntas no SX1                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ VIVA140 AP6                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()

PutSx1( "KEXR80", "01",STR0008,STR0008,STR0008,"mv_ch1","C",02,0,0,"G","","SM0","","",; //"Filial de ?"###"Filial de ?"###"Filial de ?"
"mv_par01","","","","","","","","","","","","","","","","")
PutSx1( "KEXR80", "02",STR0009,STR0009,STR0009,"mv_ch2","C",02,0,0,"G","","SM0","","",; //"Filial ate ?"###"Filial ate ?"###"Filial ate ?"
"mv_par02","","","","","","","","","","","","","","","","")
PutSx1( "KEXR80", "03",STR0010,STR0010,STR0010,"mv_ch3","C",TamSX3("F2_DOC")[1],0,0,"G","","","","",; //"Numero de ?"###"Numero de ?"###"Numero de ?"
"mv_par03","","","","","","","","","","","","","","","","")
PutSx1( "KEXR80", "04",STR0011,STR0011,STR0011,"mv_ch4","C",TamSX3("F2_DOC")[1],0,0,"G","","","","",; //"Numero ate ?"###"Numero ate ?"###"Numero ate ?"
"mv_par04","","","","","","","","","","","","","","","","")
PutSx1( "KEXR80", "05",STR0012,STR0012,STR0012,"mv_ch5","C",06,0,0,"G","","SA1","","",; //"Cliente de ?"###"Cliente de ?"###"Cliente de ?"
"mv_par05","","","","","","","","","","","","","","","","")
PutSx1( "KEXR80", "06",STR0013,STR0013,STR0013,"mv_ch6","C",02,0,0,"G","","","","",; //"Loja de ?"###"Loja de ?"###"Loja de ?"
"mv_par06","","","","","","","","","","","","","","","","")
PutSx1( "KEXR80", "07",STR0014,STR0014,STR0014,"mv_ch7","C",06,0,0,"G","","SA1","","",; //"Cliente ate ?"###"Cliente ate ?"###"Cliente ate ?"
"mv_par07","","","","","","","","","","","","","","","","")
PutSx1( "KEXR80", "08",STR0015,STR0015,STR0015,"mv_ch8","C",02,0,0,"G","","","","",; //"Loja ate ?"###"Loja ate ?"###"Loja ate ?"
"mv_par08","","","","","","","","","","","","","","","","")
PutSx1( "KEXR80", "09",STR0016,STR0016,STR0016,"mv_ch9","C",06,0,0,"G","","SA3","","",; //"Vendedor de ?"###"Vendedor de ?"###"Vendedor de ?"
"mv_par09","","","","","","","","","","","","","","","","")
PutSx1( "KEXR80", "10",STR0017,STR0017,STR0017,"mv_cha","C",06,0,0,"G","","SA3","","",; //"Vendedor ate ?"###"Vendedor ate ?"###"Vendedor ate ?"
"mv_par06","","","","","","","","","","","","","","","","")
PutSx1( "KEXR80", "11",STR0018,STR0018,STR0018,"mv_chb","D",8,0,0,"G","","","","",; //"Data de ?"###"Data de ?"###"Data de ?"
"mv_par11","","","","","","","","","","","","","","","","")
PutSx1( "KEXR80", "12",STR0019,STR0019,STR0019,"mv_chc","D",8,0,0,"G","","","","",; //"Data ate ?"###"Data ate ?"###"Data ate ?"
"mv_par12","","","","","","","","","","","","","","","","")

Return(Nil)

