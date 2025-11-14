#INCLUDE "PROTHEUS.CH"
#INCLUDE "Fisr502.CH"
#INCLUDE "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma. ³Fisr502   º Autor ³                      º Fecha³  30/10/16 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescripcio³ Listado de Libro Compras y Ventas                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Fisr502()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracion de Variables                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aOrd := {}
Local cDesc1         := STR0001
Local cDesc2         := STR0002//"de acuerdo con los parámetros informados por el usuario."
Local cDesc3         := STR0003//"LIBRO DE COMPRAS IVA" //Ley 125 / 91
lOCAL cDesc4         := STR0004//"LIBRO DE VENTAS IVA"
Local cPict          := ""
Local cTitulo        := STR0003//"LIBRO DE COMPRAS IVA"//"Libro de Compras - Ley 125 / 91"
Local cTitulv        := STR0004//"LIBRO DE VENTAS IVA"
Local nLin           := 75
Local Cabec1       	:=	" Nº  |        FECHA     |   	  R.U.C.            |       DOCUMENTO       |   IMPORTE TOTAL FATURADO   |              IMPORTES GRAVADOS DIFERENCIADOS POR TASAS DEL IVA              | IMPORTES NO GRAVADOS|
Local Cabec2       	:=	"     |     D / M / A    |    DEL PROVEEDOR      |    TIPO  |   Nº       |      COM IVA INCLUIDO      |  IMP SIN IVA 10% | CREDITO FISCAl 10% | IMP SIN IVA 5% | CREDITO FISCAL 5%  |        O EXENTOS			|
Local Cabec3       	:=	" Nº  |        FECHA     |    RUC O CEDULA       |       DOCUMENTO        |  IMPORTE TOTAL FATURADO  |              IMPORTES GRAVADOS DIFERENCIADOS POR TASAS DEL IVA              |  IMPORTES EXENTOS |
Local Cabec4       	:=	"     |     D / M / A    |    DEL COMPRADOR      |     TIPO  |   Nº       |     COM IVA INCLUIDO     |  IMP SIN IVA 10% | CREDITO FISCAl 10% | IMP SIN IVA 5% | CREDITO FISCAL 5%  |       OTROS       |
Local imprime        := .T.
Private cString
Private lAbortPrint  := .F.
Private limite       := 220
Private tamanho      := "G"
Private nomeprog     := "Fisr502" 
Private nTipo        := 15
Private aReturn      := { STR0005, 1,STR0006, 1, 2, 1, "", 1}
Private nLastKey     := 0
Private cPerg        := "LIBREN"+Space((Len(SX1->X1_GRUPO)-6))
Private m_Pag        := 01
Private wnrel        := "Fisr502" 
Private nBas5        := 0, nVal5:= 0, nExentas:=0, nImport:= 0, nTotal := 0	// Sumadores de Linea
Private nBas10       := 0, nVal10:= 0
Private nTBas5       := 0, nTVal5:= 0, nTotExe:= 0, nTotImp:= 0, nTotTot:= 0	// Sumadores de Pagina
Private nTBas10      := 0, nTVal10:= 0
Private nTGBas5      := 0, nTGVal5:= 0, nGenExe:= 0, nGenImp:= 0, nGenTot:= 0	// Sumadores Generales
Private nTGBas10     := 0, nTGVal10:= 0
Private cFactura     := "", dFecha                                              // Numero factura - Fecha de factura
Private lPrimero     := .T., lSalto := .F. 
Private lTodo        := .F.
Private nBa5Ant      := 0
Private nTVa5Ant     := 0
Private nTBa10Ant    := 0
Private nTVa10Ant    := 0
Private nTExeAnt     := 0
Private nTotAnt      := 0
Private nNumero      := 1

AjustaSX1()
Pergunte(cPerg,.T.)


If MV_PAR04 == 2 .And. MV_PAR16 == 1
	cTitulo := STR0007	
Elseif MV_PAR04 == 2 .And. MV_PAR16 == 2
	cTitulv := STR0008
EndIF

If AllTrim(MV_PAR07) <> ""
	m_Pag  := AllTrim(MV_PAR07)
EndIf	

If  MV_PAR16 == 1
	wnrel := SetPrint(cString,NomeProg,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.F.)
Else
	wnrel := SetPrint(cString,NomeProg,cPerg,@cTitulv,cDesc1,cDesc1,cDesc4,.T.,aOrd,.T.,Tamanho,,.F.)
EndIf

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

If  MV_PAR16 == 1
	RptStatus({|| RunReport(Cabec1,Cabec2,cTitulo,nLin) },cTitulo)
Else
	RptStatus({|| RunReport(Cabec3,Cabec4,cTitulv,nLin) },cTitulv)
EndIf

DbSelectArea("QRYSF3")
DbCloseArea("QRYSF3") 

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncion   ³RUNREPORT º Autor ³                    º Fecha ³  30/10/16  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RunReport(Cabec1,Cabec2,cTitulo,nLin)
Local lPriPag  := .T.
Local cQuant   := 0
Local nTot5    := 0
Local nTot5v   := 0
Local nTot10   := 0
Local nTot10v  := 0
Local nTExent  := 0

	cQuery := "SELECT * FROM "+RetSqlName("SF3")
	cQuery += " WHERE F3_FILIAL >= '"+MV_PAR05+"' "
	cQuery += "AND    F3_FILIAL <= '"+MV_PAR06+"' "
	cQuery += "AND    F3_ENTRADA >= '"+Dtos(MV_PAR01)+"' "
	cQuery += "AND    F3_ENTRADA <= '"+Dtos(MV_PAR02)+"' "		
	cQuery += "AND    D_E_L_E_T_ <> '*' "
	If MV_PAR16 == 1
		cQuery += "AND    (F3_ESPECIE IN ('NDP','NDE','NCI','NCC') OR (F3_ESPECIE='NF ' AND F3_TIPOMOV  ='C' ))"
	Else	
		cQuery += "AND     (F3_ESPECIE IN ('NDC','NCP','NDI','NCE') OR (F3_ESPECIE='NF ' AND F3_TIPOMOV  ='V' ))"
	EndIf
		
If MV_PAR03 == 1
	cQuery += "AND F3_DTCANC = '' "	
ElseIf	MV_PAR03 == 2
	cQuery += "AND F3_DTCANC <> '' "	
EndIf

If MV_PAR08 = 1
	cQuery += "ORDER BY F3_EMISSAO,F3_NFISCAL "
Else
	cQuery += "ORDER BY F3_ENTRADA,F3_NFISCAL "
EndIf

TcQuery cQuery New Alias "QRYSF3"
Private cFilSa2 := xFilial("SA2")
Private cFilSa1 := xFilial("SA1")

dbSelectArea("QRYSF3")
SetRegua(Contar("QRYSF3", ".T."))
dbGoTop()

Do While !EOF()

   If lAbortPrint
      @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif
   
   lPrimero1 := .F.                                               
   If nLin > 57 //.Or. lSalto 57
      If !lPriPag
      	m_Pag  :=Soma1(Alltrim(m_Pag))
      EndIf
      lPriPag:=.F.
      If !lPrimero .Or. lSalto
      
      	 lPrimero1 := .T.	
         SubTotal(@nLin)
         lPrimero := .F.
         If lSalto
            Totales(@nLin)
            lPrimero := .T.
            lSalto   := .F.
         EndIf
      Else
		 lPrimero := .F.
	  EnDif     
	  	  
	  nLin := Cabec(cTitulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)	  
      nLin++
	  If !lTodo
  	     nLin++
	  EndiF
	  @nLin,008 PSAY "Desde Fecha "+dtoc(MV_PAR01)+" Hasta Fecha "+dtoc(MV_PAR02)
	  nLin++
	  
	  If lPrimero1 .And. MV_PAR04 == 1
		  @nLin,008 PSAY STR0009 //SALDO ACUMULADO DE LA PAGINA ANTERIOR 
		  @nLin,130 PSAY nBa5Ant		Picture Tm(F3_BASIMP1,20,0)
		  @nLin,148 PSAY nTVa5Ant		Picture Tm(F3_VALIMP1,20,0)
		  @nLin,091 PSAY nTBa10Ant		Picture Tm(F3_BASIMP1,20,0)
		  @nLin,110 PSAY nTVa10Ant		Picture Tm(F3_VALIMP1,20,0)
		  @nLin,169 PSAY nTExeAnt		Picture Tm(F3_EXENTAS,20,0)
		  @nLin,065 PSAY nTotAnt		Picture Tm(F3_VALCONT,20,0) 
	  
	  nLin++
	  EndIf	 
      
	@nLin,000 PSAY Replicate("-",limite)
	nLin++
	Endif
	
	If MV_PAR04 == 2 .and. Posicione("SA2",1,cFilSa2+QRYSF3->F3_CLIEFOR+QRYSF3->F3_LOJA,"A2_NOME") <> "  "
		nSinal:=1 // conforme contato com analista sandra. não pode haver valores negativos para as notas NCC e NCI
		/*
		IF Alltrim(QRYSF3->F3_ESPECIE)$ "NCI|NCC"
			nSinal:=-1
		EndIf
		*/
		SumaFact(nSinal)
	EndIf
	
	If Posicione("SA2",1,cFilSa2+QRYSF3->F3_CLIEFOR+QRYSF3->F3_LOJA,"A2_NOME") <> "A2_NOME" .AND. MV_PAR04 == 1

		@nLin,001 PSAY nNumero++  			              //Número de itens
	    @nLin,051 PSAY QRYSF3->F3_ESPECIE  			      Picture PesqPict ("SF3","F3_ESPECIE")	    		
		@nLin,056 PSAY StrTran(QRYSF3->F3_NFISCAL,"-","") Picture PesqPict ("SF3","F3_NFISCAL")
		@nLin,008 PSAY STOD(QRYSF3->F3_ENTRADA)			  Picture PesqPict ("SF3","F3_ENTRADA")
				 
        nImport := SF1->F1_VALBRUT
        nTotImp     += nImport //QRYSF3->F3_VALCONT//0  	
		nGenImp     += nImport
		If QRYSF3->F3_TIPOMOV =="C" .OR. AllTrim(QRYSF3->F3_ESPECIE) $ "NDC|NCP|NDI|NCE" 
			If MV_PAR03 == 3 .And. QRYSF3->F3_DTCANC <> " "
				Posicione("SA2",1,xFilial("SA2")+QRYSF3->F3_CLIEFOR+QRYSF3->F3_LOJA,"A2_NOME") 	
				@nLin,027 PSAY QRYSF3->F3_OBSERV				Picture PesqPict ("SF3","F3_OBSERV")
			Else
				Posicione("SA2",1,xFilial("SA2")+QRYSF3->F3_CLIEFOR+QRYSF3->F3_LOJA,"A2_NOME") 	
				If Empty(SA2->A2_CGC)
					@nLin,027 PSAY "XXX"
				Else	
					@nLin,027 PSAY SA2->A2_CGC					Picture PesqPict ("SA2","A2_CGC")
				EndIf	
			EndIf	
		Else
			If MV_PAR03 == 3 .And. QRYSF3->F3_DTCANC <> " "
				Posicione("SA1",1,xFilial("SA1")+QRYSF3->F3_CLIEFOR+QRYSF3->F3_LOJA,"A1_NOME") 	
				@nLin,027 PSAY QRYSF3->F3_OBSERV				Picture PesqPict ("SF3","F3_OBSERV")
			Else	
				Posicione("SA1",1,xFilial("SA1")+QRYSF3->F3_CLIEFOR+QRYSF3->F3_LOJA,"A1_NOME") 	
				If Empty(SA1->A1_CGC)
					@nLin,027 PSAY "XXX"
				Else
					@nLin,027 PSAY SA1->A1_CGC					Picture PesqPict ("SA1","A1_CGC")
				EndIf			
			EndIf
		EndIf
		nSinal:=1 // conforme contato com analista sandra. não pode haver valores negativos para as notas NCC e NCI
		/*
		IF Alltrim(QRYSF3->F3_ESPECIE)$ "NCI|NCC"
			nSinal:=-1
		EndIf
		*/
		
		SumaFact(nsinal)
	
		cQuant++
		@nLin,131 PSAY nBas5		Picture Tm(F3_BASIMP1,20,0)
		@nLin,148 PSAY nVal5		Picture Tm(F3_VALIMP1,20,0)
		@nLin,091 PSAY nBas10		Picture Tm(F3_BASIMP1,20,0)
		@nLin,110 PSAY nVal10		Picture Tm(F3_VALIMP1,20,0)
		@nLin,169 PSAY nExentas		Picture Tm(F3_EXENTAS,20,0)
		@nLin,065 PSAY nTotal		Picture Tm(F3_VALCONT,20,0)
		
		//			data	       ruc           documento
		//			                            tipo | Nº	    importe tot     imp iva     credito fis        importe iva         credito fiscal     importes gravados
		//		  10/01/01		TPAA946130Y	    000025375     999999999999  
		//           1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        210       22
		// 01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
		
		// Zerar valores																																																	
		nBas5 	 := 0
		nVal5	 := 0
		nBas10 	 := 0
		nVal10 	 := 0
		nExentas := 0
		nTotal   := 0
		nImport	 := 0			
								
		nLin     := nLin + 1               
	Else
		
		If Posicione("SA1",1,cFilSa1+QRYSF3->F3_CLIEFOR+QRYSF3->F3_LOJA,"A1_NOME") <> "A1_NOME" .AND. MV_PAR04 == 1 

			@nLin,001 PSAY nNumero++  			              //Número de itens
		    @nLin,051 PSAY QRYSF3->F3_ESPECIE  			      Picture PesqPict ("SF3","F3_ESPECIE")//PesqPict ("SF3","F3_ESPECIE")			    
			@nLin,056 PSAY StrTran(QRYSF3->F3_NFISCAL,"-","") Picture "@R 999-999-9999999"//PesqPict ("SF3","F3_NFISCAL")
			@nLin,008 PSAY STOD(QRYSF3->F3_ENTRADA)			  Picture PesqPict ("SF3","F3_ENTRADA")
					 
	        nImport := SF2->F2_VALBRUT
	        nTotImp     += nImport //QRYSF3->F3_VALCONT//0  	
			nGenImp     += nImport
			If QRYSF3->F3_TIPOMOV =="V" .OR. AllTrim(QRYSF3->F3_ESPECIE) $ "NDP|NDE|NCI|NCC"
				If MV_PAR03 == 3 .And. QRYSF3->F3_DTCANC <> " "
					Posicione("SA1",1,xFilial("SA1")+QRYSF3->F3_CLIEFOR+QRYSF3->F3_LOJA,"A1_NOME") 	
					@nLin,027 PSAY QRYSF3->F3_OBSERV				Picture PesqPict ("SF3","F3_OBSERV")
				Else
					Posicione("SA1",1,xFilial("SA1")+QRYSF3->F3_CLIEFOR+QRYSF3->F3_LOJA,"A1_NOME") 	
					If Empty(SA1->A1_CGC)
						@nLin,027 PSAY "XXX"					//Picture PesqPict ("SA2","A2_CGC")
					Else	
						@nLin,027 PSAY SA1->A1_CGC					Picture PesqPict ("SA1","A1_CGC")
					EndIf	
				EndIf	
			Else
				If MV_PAR03 == 3 .And. QRYSF3->F3_DTCANC <> " "
					Posicione("SA2",1,xFilial("SA2")+QRYSF3->F3_CLIEFOR+QRYSF3->F3_LOJA,"A2_NOME") 	
					@nLin,027 PSAY QRYSF3->F3_OBSERV				Picture PesqPict ("SF3","F3_OBSERV")
				Else	
					Posicione("SA2",1,xFilial("SA2")+QRYSF3->F3_CLIEFOR+QRYSF3->F3_LOJA,"A2_NOME") 	
					If Empty(SA2->A2_CGC)
						@nLin,027 PSAY "XXX"					//Picture PesqPict ("SA1","A1_CGC")	
					Else
						@nLin,027 PSAY SA2->A2_CGC					Picture PesqPict ("SA2","A2_CGC")
					EndIf			
				EndIf
			EndIf
			nSinal:=1 // conforme contato com analista sandra. não pode haver valores negativos para as notas NCC e NCI
			/*
			IF Alltrim(QRYSF3->F3_ESPECIE)$ "NCI|NCC"
				nSinal:=-1
			EndIf
			*/
		
			SumaFact(nsinal)
	
			cQuant++
			@nLin,131 PSAY nBas5		Picture Tm(F3_BASIMP1,20,0)
			@nLin,148 PSAY nVal5		Picture Tm(F3_VALIMP1,20,0)
			@nLin,091 PSAY nBas10		Picture Tm(F3_BASIMP1,20,0)
			@nLin,110 PSAY nVal10		Picture Tm(F3_VALIMP1,20,0)
			@nLin,169 PSAY nExentas		Picture Tm(F3_EXENTAS,20,0)
			@nLin,065 PSAY nTotal		Picture Tm(F3_VALCONT,20,0)	
			
			//			data	       ruc           documento
			//			                            tipo | Nº	    importe tot     imp iva     credito fis        importe iva         credito fiscal     importes gravados
			//		  10/01/01		TPAA946130Y	    000025375     999999999999  
			//           1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        210       22
			// 01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
		
			// Zerar valores																																																	
			nBas5 	 := 0
			nVal5	 := 0
			nBas10 	 := 0
			nVal10 	 := 0
			nExentas := 0
			nTotal   := 0
			nImport	 := 0			
								
			nLin     := nLin + 1  		
		
		EndIf
				
	 	If MV_PAR04 == 1
	 		dbSkip()
	 	EndIf	 
	Endif

EndDo

If nLin <> 80
	SubTotal(@nLin)
	Totales(@nLin,@nTot5,@nTot5v,@nTot10,@nTot10v,@nTExent)
EndIf	

If MV_PAR09 == 1           
	IF MSGYESNO(STR0010)
	   Processa({|| GerArq(AllTrim(MV_PAR10),cQuant,nTot5,nTot5v,nTot10,nTot10v,nTExent)},,STR0011)
	Endif   
EndIf

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Si imprime en disco, llama al gerente de impresion...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncion   ³VALIDPERG º Autor ³                    º Fecha ³  30/10/16  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX1
Local aArea := GetArea()
Local nTamF := SF3->(TamSX3("F3_FILIAL")[1])
// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Defspa1/Defeng1/Cnt01/Var02/Def02/Defspa1/Defeng1/Cnt02/Var03/Def03/Defspa3/Defeng3/Cnt03/Var04/Def04/Defspa4/Defeng4/Cnt04/Var05/Def05/Cnt05

	
	PutSx1(cPerg,"01","Fecha Inicio","Fecha Inicio","Fecha Inicio","mv_ch1","D",8,0,0,"G","","","","","MV_PAR01","","","","",;
	"","","","","","","","","","","","",{"Informe a Data Inicial"},{"Informe a Data Inicial"},{"Informe a Data Inicial"})	
	
	PutSx1(cPerg,"02","Fecha Final","Fecha Final","Fecha Final","mv_ch2","D",8,0,0,"G","","","","","MV_PAR02","","","","",;
	"","","","","","","","","","","","",{"Informe a Data Final"},{"Informe a Data Final"},{"Informe a Data Final"})	
				
	PutSx1(cPerg,"03","Incluir?","Incluir?","Incluir?","mv_ch3","N",1,0,0,"C","","","","","MV_PAR03","Activos","Activos","Activos","Anulados",;
	"Anulados","Anulados","Todos","Todos","Todos","Todos","","","","","","",{"Activos / Anulados / Todos"},{"Activos / Anulados / Todos"},{"Activos / Anulados / Todos"})
	
	PutSx1(cPerg,"04","Estilo","Estilo","Estilo","mv_ch4","C",1,0,0,"C","","","","","MV_PAR04","Analitico","Analitico","Analitico","Resumido",;
	"Resumido","Resumido","","","","","","","","","","",{"Analitico / Resumido"},{"Analitico / Resumido"},{"Analitico / Resumido"})
	
	PutSx1(cPerg,"05","Sucursal","Sucursal","Sucursal","mv_ch5","C",nTamF,0,0,"G","","SM0","033","","MV_PAR05","","","","",;
	"","","","","","","","","","","","",{"Informe a Filial Inicial"},{"Informe a Filial Inicial"},{"Informe a Filial Inicial"})
	
	PutSx1(cPerg,"06","Hasta Sucursal","Hasta Sucursal","Hasta Sucursal","mv_ch6","C",nTamF,0,0,"G","","SM0","033","","MV_PAR06","","","","",;
	"","","","","","","","","","","","",{"Informe a Filial Final"},{"Informe a Filial Final"},{"Informe a Filial Final"})

	PutSx1(cPerg,"07","Pagina de Inicio?","Pagina de Inicio?","Pagina de Inicio?","mv_ch7","C",10,0,0,"G","","","","","MV_PAR07","","","","",;
	"","","","","","","","","","","","",{"Pagina de Inicio Impresion"},{"Pagina de Inicio Impresion"},{"Pagina de Inicio Impresion"})	
	
	PutSx1(cPerg,"08","Ordenamiento?","Ordenamiento?","Ordenamiento?","mv_ch8","C",1,0,0,"C","","","","","MV_PAR08","Fecha+Comprobante","Fecha+Comprobante","Fecha+Comprobante","FechaAlta+Comprobante",;
	"FechaAlta+Comprobante","FechaAlta+Comprobante","","","","","","","","","","",{"Fecha+Comprobante"},{"Fecha+Comprobante"},{"Fecha+Comprobante"})	
	
	PutSx1(cPerg,"09","Gera Arquivo?","¿Genera Archivo?","Generates file?","MV_CH9","N",1,0,0,"C","","","","","MV_PAR09","Sim","Si","Yes","",;
	"Nao","No","No","","","","","","","","","",{"Informe se deve ser gerado o arquivo magnetico"},{"Generate a magnetic file"},{"Informe si debe generar un arquivo magnetico"})

	PutSx1(cPerg,"10","Diretorio ?","¿Directorio?","Directory?","MV_CH10","C",40,0,0,"G","","","","","MV_PAR10","","","","",;
	"","","","","","","","","","","","",{"Diretorio do arquivo"},{"Directory file determination"},{"Directorio de los archivos"})
	
	PutSx1(cPerg,"11","Tp. Reporte?","Tp. Reporte?","Tp. Reporte?","mv_ch11","N",1,0,0,"C","","","","","MV_PAR11","Original","Original","Original","Retificativa",;
	"Retificativa","Retificativa","","","","","","","","","","",{"Original / Retificativa"},{"Original / Retificativa"},{"Original / Retificativa"})
			
	PutSx1(cPerg,"12","RUC Rep. Legal?","RUC Rep. Legal?","RUC Rep. Legal?","mv_ch12","C",15,0,0,"G","","","","","MV_PAR12","","","","",;
	"","","","","","","","","","","","",{"Pagina de Inicio Impresion"},{"Pagina de Inicio Impresion"},{"Pagina de Inicio Impresion"})	
	
	PutSx1(cPerg,"13","DV Rep. Legal?","DV Rep. Legal?","DV Rep. Legal?","mv_ch13","C",1,0,0,"G","","","","","MV_PAR13","","","","",;
	"","","","","","","","","","","","",{"Pagina de Inicio Impresion"},{"Pagina de Inicio Impresion"},{"Pagina de Inicio Impresion"})		
		
	PutSx1(cPerg,"14","Nom. Rep. Legal?","Nom. Rep. Legal?","Nom. Rep. Legal?","mv_ch14","C",80,0,0,"G","","","","","MV_PAR14","","","","",;
	"","","","","","","","","","","","",{"Pagina de Inicio Impresion"},{"Pagina de Inicio Impresion"},{"Pagina de Inicio Impresion"})		
	
	PutSx1(cPerg,"15","Exportador?","Exportador?","Exportador?","mv_ch15","N",1,0,0,"C","","","","","MV_PAR15","NO","NO","NO","SI",;
	"SI","SI","","","","","","","","","","",{"NO / SI"},{"NO / SI"},{"NO / SI"})
	
	PutSx1(cPerg,"16","LIBRO IVA?","LIBRO IVA?","LIBRO IVA?","mv_ch16","N",1,0,0,"C","","","","","MV_PAR16","COMPRAS","COMPRAS","COMPRAS","VENTAS",;
	"VENTAS","VENTAS","","","","","","","","","","",{"COMPRAS / VENTAS"},{"COMPRAS / VENTAS"},{"COMPRAS / VENTAS"})
	
RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Fisr502   ºAutor                       ºFecha ³  30/10/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Suma Filas en SF3 por Factura                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SumaFact(nSinal)
cFactura := QRYSF3->F3_NFISCAL
cClieFor := QRYSF3->F3_CLIEFOR
cSerie   := QRYSF3->F3_SERIE

While  !Eof() .and. cFactura == QRYSF3->F3_NFISCAL .and.  QRYSF3->F3_CLIEFOR == cClieFor

	If AllTrim(QRYSF3->F3_DTCANC) == ""	
		dFecha:= QRYSF3->F3_ENTRADA
			
		If 	QRYSF3->F3_ALQIMP1 == 5
			nBas5 	    += QRYSF3->F3_BASIMP1*nSinal // Sumador por Linea por factura
			nVal5 	    += QRYSF3->F3_VALIMP1*nSinal
			nTGBas5 	+= QRYSF3->F3_BASIMP1*nSinal // Sumador General
			nTGVal5 	+= QRYSF3->F3_VALIMP1*nSinal
			nTBas5   	+= QRYSF3->F3_BASIMP1*nSinal // Sumador de Totales por pagina
			nTVal5  	+= QRYSF3->F3_VALIMP1*nSinal
			
		ElseIf QRYSF3->F3_ALQIMP1 == 10 .OR. QRYSF3->F3_ALQIMP1 == 100  //.and. cSerie <> 'DES'
				
			nBas10  	+= QRYSF3->F3_BASIMP1*nSinal // Sumador por Linea por factura
			nVal10  	+= QRYSF3->F3_VALIMP1*nSinal //QRYSF3->F3_VALIMP1 + QRYSF3->F3_BASIMP1
			nTGBas10 	+= QRYSF3->F3_BASIMP1*nSinal // Sumador General
			nTGVal10 	+= QRYSF3->F3_VALIMP1*nSinal //QRYSF3->F3_VALIMP1 //+ QRYSF3->F3_BASIMP1
			nTBas10 	+= QRYSF3->F3_BASIMP1*nSinal // Sumador de Totales por pagina
			nTVal10 	+= QRYSF3->F3_VALIMP1*nSinal //+ QRYSF3->F3_BASIMP1 
	 	
		EndIf
		
			nExentas	+= QRYSF3->F3_EXENTAS*nSinal
			nTotal		+= QRYSF3->F3_VALCONT*nSinal //+ nImport
			nTotExe		+= QRYSF3->F3_EXENTAS*nSinal
			nTotTot		+= QRYSF3->F3_VALCONT*nSinal //+nImport  
			nGenExe		+= QRYSF3->F3_EXENTAS*nSinal
		    nGenTot		+= QRYSF3->F3_VALCONT*nSinal
	
	Elseif Alltrim(QRYSF3->F3_DTCANC) <> "" .And. MV_PAR03 == 2
		dFecha:= QRYSF3->F3_ENTRADA
			
		If 	QRYSF3->F3_ALQIMP1 == 5
			nBas5 	    += QRYSF3->F3_BASIMP1*nSinal // Sumador por Linea por factura
			nVal5 	    += QRYSF3->F3_VALIMP1*nSinal
			nTGBas5 	+= QRYSF3->F3_BASIMP1*nSinal // Sumador General
			nTGVal5 	+= QRYSF3->F3_VALIMP1*nSinal
			nTBas5   	+= QRYSF3->F3_BASIMP1*nSinal // Sumador de Totales por pagina
			nTVal5  	+= QRYSF3->F3_VALIMP1*nSinal
			
		ElseIf QRYSF3->F3_ALQIMP1 == 10 .OR. QRYSF3->F3_ALQIMP1 == 100  //.and. cSerie <> 'DES'
				
			nBas10  	+= QRYSF3->F3_BASIMP1*nSinal // Sumador por Linea por factura
			nVal10  	+= QRYSF3->F3_VALIMP1*nSinal //QRYSF3->F3_VALIMP1 + QRYSF3->F3_BASIMP1
			nTGBas10 	+= QRYSF3->F3_BASIMP1*nSinal // Sumador General
			nTGVal10 	+= QRYSF3->F3_VALIMP1*nSinal //QRYSF3->F3_VALIMP1 //+ QRYSF3->F3_BASIMP1
			nTBas10 	+= QRYSF3->F3_BASIMP1*nSinal // Sumador de Totales por pagina
			nTVal10 	+= QRYSF3->F3_VALIMP1*nSinal //+ QRYSF3->F3_BASIMP1 
	 	
		EndIf
		
			nExentas	+= QRYSF3->F3_EXENTAS*nSinal
			nTotal		+= QRYSF3->F3_VALCONT*nSinal //+ nImport
			nTotExe		+= QRYSF3->F3_EXENTAS*nSinal
			nTotTot		+= QRYSF3->F3_VALCONT*nSinal //+nImport  
			nGenExe		+= QRYSF3->F3_EXENTAS*nSinal
		    nGenTot		+= QRYSF3->F3_VALCONT*nSinal
			
	Endif
	QRYSF3->(DbSkip())
	IncRegua()
EndDo
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SubTotal  ºAutor  ³                    ºFecha ³  30/10/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³SubTotal de Pagina                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SubTotal(nLin)

If MV_PAR04 == 1

	nLin ++
	@nLin,000 PSAY Replicate("-",limite)
	nLin ++
	@nLin,008 PSAY STR0012//Totales de la Pagina Actual 

	@nLin,130 PSAY nTBas5		Picture Tm(F3_BASIMP1,20,0)
	@nLin,148 PSAY nTVal5		Picture Tm(F3_VALIMP1,20,0)
	@nLin,091 PSAY nTBas10		Picture Tm(F3_BASIMP1,20,0)
	@nLin,110 PSAY nTVal10		Picture Tm(F3_VALIMP1,20,0)
	@nLin,169 PSAY nTotExe		Picture Tm(F3_EXENTAS,20,0)
	@nLin,065 PSAY nTotTot		Picture Tm(F3_VALCONT,20,0)
		
	nBa5Ant   += nTBas5
	nTVa5Ant  += nTVal5
	nTBa10Ant += nTBas10
	nTVa10Ant += nTVal10
	nTExeAnt  += nTotExe
	nTotAnt   += nTotTot
					
	nLin ++
	
	nTBas5:= 0
	nTVal5:= 0
	nTBas10:= 0
	nTVal10:= 0
	nTotExe:= 0
	nTotImp:= 0
	nTotTot:= 0	
	
	@nLin,008 PSAY STR0013// Totales Acumulado de la Pagina -----------> 

	nBa5Ant   += nTBas5
	nTVa5Ant  += nTVal5
	nTBa10Ant += nTBas10
	nTVa10Ant += nTVal10
	nTExeAnt  += nTotExe
	nTotAnt   += nTotTot

	@nLin,130 PSAY nBa5Ant		Picture Tm(F3_BASIMP1,20,0)
	@nLin,148 PSAY nTVa5Ant		Picture Tm(F3_VALIMP1,20,0)
	@nLin,091 PSAY nTBa10Ant	Picture Tm(F3_BASIMP1,20,0)
	@nLin,110 PSAY nTVa10Ant	Picture Tm(F3_VALIMP1,20,0)
	@nLin,169 PSAY nTExeAnt		Picture Tm(F3_EXENTAS,20,0)
	@nLin,065 PSAY nTotAnt		Picture Tm(F3_VALCONT,20,0)
		

EndIf
Return       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Fisr502  ºAutor  ³                    ºFecha ³  30/10/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Total de Listado                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Totales(nLin,nTot5,nTot5v,nTot10,nTot10v,nTExent)
nlin ++
nlin ++
nlin ++
nlin ++
nLin ++

	@nLin,008 PSAY STR0014//Totales Generales

	@nLin,130 PSAY nTGBas5			Picture Tm(F3_BASIMP1,20,0)
	@nLin,148 PSAY nTGVal5			Picture Tm(F3_VALIMP1,20,0)
	@nLin,091 PSAY nTGBas10			Picture Tm(F3_BASIMP1,20,0)
	@nLin,110 PSAY nTGVal10			Picture Tm(F3_VALIMP1,20,0)
	@nLin,169 PSAY nGenExe			Picture Tm(F3_EXENTAS,20,0)
	@nLin,065 PSAY nGenTot			Picture Tm(F3_VALCONT,20,0)
	
	nLin ++
		
	nTot5  := nTGBas5
	nTot5v := nTGVal5
	nTot10 := nTGBas10	
	nTot10v:= nTGVal10
	nTExent:= nGenExe
	
	nTGBas5:= 0
	nTGVal5:= 0 
	nTGBas10:= 0
	nTGVal10:= 0
	nGenExe:= 0
	nGenImp:= 0
	nGenTot:= 0

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao     ³ GerArq   ³ Autor ³                      ³ Data ³31.10.2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao  ³ Arquivo magnético                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ cDir - Diretorio de criacao do arquivo.                    ³±±
±±³            ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno    ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Fiscal Paraguay -                    - Arquivo Magnetico   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GerArq(cDir,cQuant,nTot5,nTot5v,nTot10,nTot10v,nTExent)

Local nHdl     := 0
Local clin1    := ""
Local cSep     := CHR(9)
Local nCont    := 0
Local nRuc     := ""
Local lRucOk   := .F.
Local cTpNf    := ""
Local cCGC     := ""
Local nRucSA   := ""
Local lRucSA12 := ""
Local nBasTxt := 0
Local nValTxt := 0
Local nBasTxt1 := 0
Local nValTxt1 := 0
Local nExentxt := 0
																		
FOR nCont:=LEN(AllTrim(cDir)) TO 1 STEP -1
	IF SUBSTR(cDir,nCont,1)=='\'
		cDir:=Substr(cDir,1,nCont)
		EXIT
	ENDIF	
NEXT

nHdl := fCreate(cDir)
/*
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Cabecalho                                            ³ Data ³31.10.2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
*/
// - 01 Tipo Registro 			
clin1 += "1"
clin1 += cSep	
	
// - 02 PERIODO			
clin1 += SubStr(DTOS(MV_PAR01),1,6)
clin1 += cSep	
			
// - 03 Tipo de Reporte 										
clin1 += Transform(Round(mv_par11,1),"")					
clin1 += cSep 	
						
// - 04 Código Obligación 	
If MV_PAR16 == 1
	clin1 += "911"
Else
	clin1 += "921"
EndIF							
clin1 += cSep	
						
// - 05 Código Formulario 	
If MV_PAR16 == 1				
	clin1 += "211"
Else
	clin1 += "221"
EndIf	
clin1 += cSep				

nRuc:=Len(Alltrim(SM0->M0_CGC))
lRucOk:=Iif(Subs(SM0->M0_CGC,nRuc-1,1)=="-",.T.,.F.)	
		
// - 06 RUC Agente de Información 		
If lRucOk
	clin1 += Transform(Subs(SM0->M0_CGC,1,nRuc-2),"@R XXXXXXXXXXXXXXX")					
Else
	clin1 += Transform(Subs(SM0->M0_CGC,1,nRuc-1),"@R XXXXXXXXXXXXXXX")
EndIf			 					
clin1 += cSep 	 	
			
// - 07 DV Agente de Información 						  
clin1 += Substr(Alltrim(SM0->M0_CGC),nRuc,1)			
clin1 += cSep 	
				  
// - 08 Nombre o Denominación Agente de Información 
clin1 += SM0->M0_NOME					
clin1 += cSep	
		
// - 09 RUC Representante Legal 
clin1 += Alltrim(mv_par12)					
clin1 += cSep

// - 10 DV Representante Legal 								
clin1 += Alltrim(mv_par13)					
clin1 += cSep	
			
// - 11 Apellidos y Nombres Representante Legal 		  			  
clin1 += Alltrim(mv_par14)						
clin1 += cSep 
				  		
// - 12 Cantidad Registros 				
clin1 += Transform(Round(cQuant,0),"")					
clin1 += cSep
																						  																						  
// - 13 Monto Total 
If MV_PAR16 == 1			
	clin1 += Transform(Round(nTot5 + nTot10 + nTExent,1),"")	
Else
	clin1 += Transform(Round(nTot5 + nTot5v + nTot10  + nTot10v + nTExent,1),"")			
EndIf		
clin1 += cSep 		
							  										  
// - 14 Exportador		
If MV_PAR15 == 1		  				  
	clin1 += "NO"	
Else
	clin1 += "SI"	
EndIf				
clin1 += cSep 	
			
// - 15 Versión 			
clin1 += "2"						
clin1 += cSep 

clin1 += chr(13)+chr(10)				 	
fWrite(nHdl,clin1)


If nHdl <= 0
	ApMsgStop(STR0015)
Else
			
/*
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Itens do Arquivo                                     ³ Data ³31.10.2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
*/
			
		dbSelectArea("QRYSF3")
		QRYSF3->(dbGoTop())
		cFactura := QRYSF3->F3_NFISCAL
		cClieFor := QRYSF3->F3_CLIEFOR
		
		Do While QRYSF3->(!EOF()) .and. cFactura == QRYSF3->F3_NFISCAL 
				
				If QRYSF3->F3_TIPOMOV =="C"
					If AllTrim(QRYSF3->F3_ESPECIE) $ "NF|NDI|NCP|NCI|NCP"
						If MV_PAR03 == 3 .And. QRYSF3->F3_DTCANC <> " "
							Posicione("SA2",1,xFilial("SA2")+QRYSF3->F3_CLIEFOR+QRYSF3->F3_LOJA,"A2_NOME") 	
							cCGC+= QRYSF3->F3_OBSERV			
						Else
							Posicione("SA2",1,xFilial("SA2")+QRYSF3->F3_CLIEFOR+QRYSF3->F3_LOJA,"A2_NOME") 	
							cCGC+= SA2->A2_CGC	
						EndIf
					EndIf		
				Else
					If MV_PAR03 == 3 .And. QRYSF3->F3_DTCANC <> " "
						Posicione("SA1",1,xFilial("SA1")+QRYSF3->F3_CLIEFOR+QRYSF3->F3_LOJA,"A1_NOME") 	
						cCGC+= QRYSF3->F3_OBSERV	
					Else	
						Posicione("SA1",1,xFilial("SA1")+QRYSF3->F3_CLIEFOR+QRYSF3->F3_LOJA,"A1_NOME") 	
						cCGC+= SA1->A1_CGC				
					EndIf
				EndIf
					
								
				//  Número de Timbrado	
				If AllTrim(QRYSF3->F3_ESPECIE) $ "NDP|NDE|NCI|NCC" .Or. QRYSF3->F3_TES < "500" 						
					dbSelectArea("SF1")
					SF1->(DbSetOrder(1))
					SF1->(MsSeek(xFilial("SF1")+QRYSF3->F3_NFISCAL+QRYSF3->F3_SERIE+QRYSF3->F3_CLIEFOR+QRYSF3->F3_LOJA+QRYSF3->F3_ESPECIE))	
					If Alltrim(SF1->F1_TIPNOTA) == "01"  .OR. EMPTY(Alltrim(SF1->F1_TIPNOTA)) .AND. Alltrim(SF1->F1_TIPODOC) == "10"
						cTpNf:="1"
					ElseIf Alltrim(QRYSF3->F3_ESPECIE) $ "NDP|NDE"  //DEBITO
						cTpNf:="2"                                          
					ElseIf Alltrim(QRYSF3->F3_ESPECIE) $ "NCI|NCC"  // CREDITO
		                cTpNf:="3"				
					ElseIf Alltrim(SF1->F1_TIPNOTA) == "04"  .Or. Alltrim(QRYSF3->F3_NFISCAL+QRYSF3->F3_LOJA) == "99999901" .Or. QRYSF3->F3_ESTADO == "EX" // Despacho
	 	                cTpNf:="4"
		            ElseIf Alltrim(SF1->F1_TIPNOTA) == "05" // Auto factura 
		                cTpNf:="5"	
		            ElseIf Alltrim(SF1->F1_TIPNOTA) == "07" //Pasaje Aéreo 
		                cTpNf:="7"
		            ElseIf Alltrim(SF1->F1_TIPNOTA) == "08" //Factura del Exterior 
		                cTpNf:="8"
		            ElseIf Alltrim(SF1->F1_TIPNOTA) == "11" //Retención Absorbida 
		                cTpNf:="11"
		            ElseIf Alltrim(SF1->F1_TIPNOTA) == "13" //Pasaje Aéreo Electrónico 
		                cTpNf:="13"	                   		                   		                   		                   						
		            Endif
		         Else		         
		         	dbSelectArea("SF2")
		         	SF2->(DbSetOrder(1))
		         	SF2->(MsSeek(xFilial("SF2")+QRYSF3->F3_NFISCAL+QRYSF3->F3_SERIE+QRYSF3->F3_CLIEFOR+QRYSF3->F3_LOJA+QRYSF3->F3_FORMUL+QRYSF3->F3_ESPECIE))
		         	If Alltrim(SF2->F2_TIPNOTA) == "01"  .OR. EMPTY(Alltrim(SF2->F2_TIPNOTA)) .AND. Alltrim(SF2->F2_TIPODOC) == "01"
						cTpNf:="1"
					ElseIf Alltrim(QRYSF3->F3_ESPECIE) $ "NDI|NDC"  //DEBITO
						cTpNf:="2"                                          
					ElseIf Alltrim(QRYSF3->F3_ESPECIE) $ "NCP|NCE"  // CREDITO
		                cTpNf:="3"				
					ElseIf Alltrim(SF2->F2_TIPNOTA) == "06" //Boleta de Venta
	 	                cTpNf:="6"	
		            ElseIf Alltrim(SF2->F2_TIPNOTA) == "07" //Pasaje Aéreo 
		                cTpNf:="7"
		            ElseIf Alltrim(SF2->F2_TIPNOTA) == "12" //Factura Exporación
		                cTpNf:="12"
		            ElseIf Alltrim(SF2->F2_TIPNOTA) == "13" //Pasaje Aéreo Electrónico 
		                cTpNf:="13"	                   		                   		                   		                   						
		            Endif
		         EndIf
		         
		         
	            clin1   := ""
	            
	            // - 01 Tipo Registro 			
				clin1 += "2"
				clin1 += cSep
						
				// - 02 RUC Proveedor  
				If QRYSF3->F3_TIPOMOV =="C"
					nRucSA:=Len(Alltrim(SA2->A2_CGC))
					lRucSA12:=Iif(Subs(SA2->A2_CGC,nRucSA-1,1)=="-",.T.,.F.)
				Else
					nRucSA:=Len(Alltrim(SA1->A1_CGC))
					lRucSA12:=Iif(Subs(SA1->A1_CGC,nRucSA-1,1)=="-",.T.,.F.)
				EndIf		
				/*
				If cTpNf == "11"
					clin1 += "22222201"	
				ElseIf MV_PAR16 == 2 .And. cTpNf == "12"			
					clin1 += "66666601"	
				Else
				*/
					If QRYSF3->F3_TIPOMOV =="C"
						If lRucSA12
							clin1 += Transform(Subs(SA2->A2_CGC,1,nRucSA-2),"@R XXXXXXXXXXXXXXX")			
						Else
							clin1 += Transform(Subs(SA2->A2_CGC,1,nRucSA-1),"@R XXXXXXXXXXXXXXX")
						EndIf	
					Else
						If lRucSA12
							clin1 += Transform(Subs(SA1->A1_CGC,1,nRucSA-2),"@R XXXXXXXXXXXXXXX")			
						Else
							clin1 += Transform(Subs(SA1->A1_CGC,1,nRucSA-1),"@R XXXXXXXXXXXXXXX")
						EndIf	
					EndIf			 								 	
	//			EndIf	
				clin1 += cSep
								
				// - 03 DV Proveedor 
				/* 
				If cTpNf == "11"
					clin1 += "8"
				ElseIf MV_PAR16 == 2 .And. cTpNf == "12"	
					clin1 += "6"
				Else
				*/
					If QRYSF3->F3_TIPOMOV =="C"
						clin1 += Substr(Alltrim(SA2->A2_CGC),nRucSA,1)	
					Else
						clin1 += Substr(Alltrim(SA1->A1_CGC),nRucSA,1)	
					EndIf	
//				EndIf					
				clin1 += cSep
							
				// - 04 Nombre o Denominación Proveedor 
				If QRYSF3->F3_TIPOMOV =="C"		
					clin1 += AllTrim(SA2->A2_NOME)
				Else
					clin1 += AllTrim(SA1->A1_NOME)
				EndIf	
				clin1 += cSep

			
				If MV_PAR16 == 2								
		            // - 05 tipo de Documento Ventas
					clin1 += cTpNf						
					clin1 += cSep 
					
					// - 06 Número Documento 	
					If cTpNf $ "1|2|3" .Or. cTpNf == "12" .Or. cTpNf == "6"
						clin1 += Transform(StrTran(QRYSF3->F3_NFISCAL,"-",""),"@R XXX-XXX-XXXXXXX")
					Else	
						clin1 += Transform(StrTran(QRYSF3->F3_NFISCAL,"-",""),"@R XXXXXXXXXXXXXXX") 
					EndIf	
					clin1 += cSep	
					
					// - 07 Fecha Documento 
					clin1 += Substr(QRYSF3->F3_EMISSAO,7,2)+"/"+Substr(QRYSF3->F3_EMISSAO,5,2)+"/"+Substr(QRYSF3->F3_EMISSAO,1,4)				
					clin1 += cSep
				

					// - 08 Monto de la Compra a la Tasa 10% 
					If 	QRYSF3->F3_ALQIMP1 == 10
						nBasTxt += QRYSF3->F3_BASIMP1 
						clin1 += Transform(noRound(nBasTxt,1),"")	
					Else
						clin1 += Transform(noRound(nBasTxt,1),"")										
					EndIf
					clin1 += cSep
					
					// - 09 IVA Crédito 10% 
					If 	QRYSF3->F3_ALQIMP1 == 10
						nValTxt += QRYSF3->F3_VALIMP1
						clin1 += Transform(noRound(nValTxt,1),"")	
					Else
						clin1 += Transform(noRound(nValTxt,1),"")							
					EndIf
					clin1 += cSep
									
					// - 10 Monto de la Compra a la Tasa 5% 
					If 	QRYSF3->F3_ALQIMP1 == 5		
						nBastxt1 += QRYSF3->F3_BASIMP1 
						clin1 += Transform(noRound(nBastxt1,1),"")	
					Else
						clin1 += Transform(noRound(nBastxt1,1),"")	
					EndIf					
					clin1 += cSep 
					  		
					// - 11 IVA Crédito 5% 
					If 	QRYSF3->F3_ALQIMP1 == 5	
						nValTxt1+= QRYSF3->F3_VALIMP1
						clin1 += Transform(noRound(nValTxt1,1),"")	
					Else
						clin1 += Transform(noRound(nValTxt1,1),"")	
					EndIf						
					clin1 += cSep
																			  																						  
					// - 12 Monto de Compra no Gravada o Exenta 
					nExenTxt += QRYSF3->F3_EXENTAS 				
					clin1 += Transform(noRound(nExenTxt,1),"")						
					clin1 += cSep  
										  										  
					// - 13 Monto del Ingresso
					clin1 += Transform(noRound(nBasTxt + nValTxt + nBastxt1 + nValTxt1 + nExenTxt,1),"")					
					clin1 += cSep 
				
					// - 14 Condición Compra 
					cSoma:= 0
					SF1->(DbCloseArea())
					dbSelectArea("SE2")
					SE2->(dbGoTop())
					SE2->(DbSetOrder(1))
					SE2->(MsSeek(xFilial("SE2")+QRYSF3->F3_SERIE+QRYSF3->F3_NFISCAL))
					If ALLTRIM(SE2->E2_TIPO)$ "NCP|NCI|NDP|NDI" .Or. ALLTRIM(SE2->E2_ORIGEM) == "MATA100"
						SE2->(MsSeek(xFilial("SE2")+QRYSF3->F3_SERIE+QRYSF3->F3_NFISCAL))															
						Do While AllTrim(SE2->E2_NUM) == AllTrim(QRYSF3->F3_NFISCAL) .AND. AllTrim(se2->e2_TIPO) == AllTrim(QRYSF3->F3_ESPECIE) 															
							cSoma++
							SE2->(DbSkip())  
						EndDo						
					Else
						SE2->(DbCloseArea())
						dbSelectArea("SE1")
						SE1->(dbGoTop())
						SE1->(DbSetOrder(1))
						SE1->(MsSeek(xFilial("SE1")+QRYSF3->F3_SERIE+QRYSF3->F3_NFISCAL)) //+QRYSF3->F3_ESPECIE))															
						Do While AllTrim(SE1->E1_NUM) == AllTrim(QRYSF3->F3_NFISCAL) .AND. AllTrim(SE1->E1_TIPO) == AllTrim(QRYSF3->F3_ESPECIE)  
							cSoma++
							SE1->(DbSkip())  
						EndDo
					EndIf
					
					If cSoma > 1
						clin1 += "2"
					Else
						clin1 += "1"
					EndIf	
						
					clin1 += cSep 
				
					// - 15 Cantidad Cuotas 
					If Transform(Round(cSoma ,0),"@E") > "1"
						clin1 += Transform(Round(cSoma ,0),"@E")
					Else
						clin1 += "0"
					EndIf	
					clin1 += cSep 				
				
					SE1->(DbCloseArea())
						
					
					// - 16 Numero Timbrado
					If cTpNf == "7" .Or. cTpNf == "13"
						clin1 += "0"//Replicate("0",8)						
					ElseIf Empty(AllTrim(SF2->F2_NUMTIM))
						clin1 += Replicate("0",8)					
					Else
						clin1 += AllTrim(SF2->F2_NUMTIM)						
					EndIf					
					clin1 += cSep
					
					
					QRYSF3->(dbSkip())	
					
					If cfactura == QRYSF3->F3_NFISCAL .and. QRYSF3->(!EOF())
						
						cfactura := QRYSF3->F3_NFISCAL
					Else
					
						clin1 += chr(13)+chr(10)	
						 	
						fWrite(nHdl,clin1)
						cFactura := QRYSF3->F3_NFISCAL	
						
						nBasTxt := 0
						nValTxt := 0
						nBasTxt1 := 0
						nValTxt1 := 0
						nExentxt := 0
															
					EndIf					
				Else	
				
					// - 05 Número de Timbrado					 
					If cTpNf $ "4|7|8|" .Or. cTpNf == "11" .Or. cTpNf == "13"
						clin1 += "0"//Replicate("0",13)						
					ElseIf Empty(AllTrim(SF1->F1_NUMTIM))
						clin1 += Replicate("0",20)					
					Else
						clin1 += AllTrim(SF1->F1_NUMTIM)						
					EndIf					
					clin1 += cSep 	 
					
					// - 06 tipo de Documento 
										  
					clin1 += cTpNf						
					clin1 += cSep 
					
					// - 07	Número Documento 
					If cTpNf == "11"
						clin1 += "0"
					ElseIf cTpNf $ "4|7|8" .Or. cTpNf == "13"
						clin1 += Transform(StrTran(QRYSF3->F3_NFISCAL,"-",""),"@R XXXXXXXXXXXXXXX")
					Else	
						clin1 += Transform(StrTran(QRYSF3->F3_NFISCAL,"-",""),"@R XXX-XXX-XXXXXXX") 
					EndIf	
					clin1 += cSep 
							  
					// - 08 Fecha Documento 
					clin1 += Substr(QRYSF3->F3_EMISSAO,7,2)+"/"+Substr(QRYSF3->F3_EMISSAO,5,2)+"/"+Substr(QRYSF3->F3_EMISSAO,1,4)				
					clin1 += cSep
					
	
					// - 09 Monto de la Compra a la Tasa 10% 
					If 	QRYSF3->F3_ALQIMP1 == 10
						nBastxt += QRYSF3->F3_BASIMP1
						clin1 += Transform(Round(nBasTxt,1),"")	
					Else
						clin1 += Transform(Round(nBasTxt,1),"")										
					EndIf
					clin1 += cSep
					
					// - 10 IVA Crédito 10% 
					If 	QRYSF3->F3_ALQIMP1 == 10
						nValTxt += QRYSF3->F3_VALIMP1
						clin1 += Transform(Round(nValTxt,1),"")	
					Else
						clin1 += Transform(Round(nValTxt,1),"")							
					EndIf
					clin1 += cSep
									
					// - 11 Monto de la Compra a la Tasa 5% 
					If 	QRYSF3->F3_ALQIMP1 == 5		
						nBastxt1 += QRYSF3->F3_BASIMP1
						clin1 += Transform(Round(nBastxt1,1),"")	
					Else
						clin1 += Transform(Round(nBastxt1,1),"")	
					EndIf					
					clin1 += cSep 
					  		
					// - 12 IVA Crédito 5% 
					If 	QRYSF3->F3_ALQIMP1 == 5	
						nValTxt1+= QRYSF3->F3_VALIMP1
						clin1 += Transform(Round(nValTxt1,1),"")	
					Else
						clin1 += Transform(Round(nValTxt1,1),"")	
					EndIf						
					clin1 += cSep
																			  																						  
					// - 13 Monto de Compra no Gravada o Exenta 
					nExenTxt += QRYSF3->F3_EXENTAS 				
					clin1 += Transform(Round(nExenTxt,1),"")						
					clin1 += cSep 
											  										  
					// - 14 Tipo de Operación 
					If MV_PAR15 == 1  				  
						clin1 += "0"	
					Else
						clin1 += "8"
					EndIf						
					clin1 += cSep 
					
					// - 15 Condición Compra 
					cSoma:= 0
					SF1->(DbCloseArea())
					dbSelectArea("SE2")
					SE2->(dbGoTop())
					SE2->(DbSetOrder(1))
					SE2->(MsSeek(xFilial("SE2")+QRYSF3->F3_SERIE+QRYSF3->F3_NFISCAL))
					If ALLTRIM(SE2->E2_TIPO)$ "NCP|NCI|NDP|NDI" .Or. AllTrim(SE2->E2_ORIGEM) == "MATA100"																					
						Do While alltrim(SE2->E2_NUM) == AllTrim(QRYSF3->F3_NFISCAL) .AND. AllTrim(SE2->E2_TIPO) == AllTrim(QRYSF3->F3_ESPECIE) .AND. AllTrim(DTOS(SE2->E2_VENCTO)) <> AllTrim(QRYSF3->F3_ENTRADA) .AND. AllTrim(SE2->E2_TIPO) <> "TX"															
							cSoma++
							SE2->(DbSkip()) 
						EndDo						
					Else
						SE2->(DbCloseArea())
						dbSelectArea("SE1")
						SE1->(dbGoTop())
						SE1->(DbSetOrder(1))
						SE1->(MsSeek(xFilial("SE1")+QRYSF3->F3_SERIE+QRYSF3->F3_NFISCAL+QRYSF3->F3_ESPECIE))															
						Do While alltrim(SE1->E1_NUM) == alltrim(QRYSF3->F3_NFISCAL) .AND. alltrim(SE1->E1_TIPO) == AllTrim(QRYSF3->F3_ESPECIE) .AND. AllTrim(DTOS(SE1->E1_VENCTO)) <> AllTrim(QRYSF3->F3_ENTRADA) .AND. AllTrim(SE1->E1_TIPO) <> "TX"	
							cSoma++
							SE1->(DbSkip()) 
						EndDo
					EndIf
					
					If cSoma >= 1
						clin1 += "2"
					Else
						clin1 += "1"
					EndIf	
						
					clin1 += cSep 
					
					// - 16 Cantidad Cuotas 
					If Transform(Round(cSoma ,0),"@E") >= "1"
						clin1 += Transform(Round(cSoma ,0),"@E")
					Else
						clin1 += "0"
					EndIf	
					clin1 += cSep 				
					
					SE1->(DbCloseArea())
												
					QRYSF3->(dbSkip())	
					
					If cfactura == QRYSF3->F3_NFISCAL .and. QRYSF3->(!EOF())						
						cfactura := QRYSF3->F3_NFISCAL
					Else					
						clin1 += chr(13)+chr(10)	
						 	
						fWrite(nHdl,clin1)
						cFactura := QRYSF3->F3_NFISCAL	
						
						nBasTxt  := 0
					    nValTxt  := 0
						nBasTxt1 := 0
						nValTxt1 := 0
						nExentxt := 0
										
					EndIf
				EndIf
		EndDo	
		
		fClose(nHdl)
		MsgAlert(STR0011)
EndIf
Return Nil
  