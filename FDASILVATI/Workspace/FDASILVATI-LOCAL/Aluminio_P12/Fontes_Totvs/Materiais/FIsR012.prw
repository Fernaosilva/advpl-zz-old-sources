#INCLUDE "FIsR012.ch"
#INCLUDE "RwMake.ch"
#INCLUDE "Protheus.ch"
#INCLUDE "TopConn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FISR012   ³ Autor ³ Sergio Daniel	        ³ Data ³10/11/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatoriorio livro fiscal. Peru			    			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FISR012()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                      								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Livros fiscais.	                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function FISR012()

	Local clPerg		:= "FISR012"
    Local lRet          := .T.
	Private opPrint                                   
	Private opFont1		:= TFont():New("Times New Roman",,6,,.F.,,,,,.F.)
  	Private npPagina    := 0
  	
	// Determina o uso dos campos _SERIE2 para o Peru
	Private lSerie2 := SF1->(FieldPos("F1_SERIE2")) > 0 .and.;
					   SF2->(FieldPos("F2_SERIE2")) > 0 .and.;
					   SF3->(FieldPos("F3_SERIE2")) > 0 .and.;
					   GetNewPar("MV_LSERIE2",.F.)

	DbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If !DbSeek("F1_TPDOC") .Or. !DbSeek("F2_TPDOC")  
		Aviso(STR0059,STR0060,{"Ok"},3)	//"Atenção"##"Por favor solicite a última atualização do programa U_UPDCOM13 para criar os campos F1_TPDOC e F2_TPDOC e execute-o para poder emitir este livro"
		lRet	:=	.F.
	Endif
	If !DbSeek("FE_CERTDET")
		Aviso(STR0059,STR0061,{"Ok"},3)	//"Por favor solicite a última atualização do programa U_UPDfin para criar o campo FE_CERTDET e execute-o para poder emitir este livro"
		lRet	:=	.F.
	Endif
	If lRet		
		opPrint := TmsPrinter():New(STR0001)
				
		/*ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		 ³| mv_par01 - Data inicial?  - Data inicial dos livros fiscais   |³
		 ³| mv_par02 - Data Final? - Data final dos livros fiscais        |³
		 ³| mv_par03 - Imprime paginas? - se imprime nº de pag ou não     |³
		 ||         [1] - Sim	(Imprime Pagina)			              ||
		 ||         [2] - Não (Não Imprime Pagina)		                  ||
		 ³| mv_par04 - N. Pag. Inicial? - Nº da pag. que se deve iniciar  ||
		 ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
		 
		 AjustaSX1(clPerg)
	
		If Pergunte(clPerg,.T.)
			If opPrint:Setup() == .F.
				opPrint:End()
				Return
			EndIf		
			opPrint:SetPaperSize(8)
			opPrint:SetLandScape()
	  		opPrint:StartPage()
			Processa({|| FImpLivFis()},,STR0062) // Criar STRxxxx
		Endif
	Endif
    
Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FImpLivFis³ Autor ³ Sergio Daniel	        ³ Data ³10/11/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime Relatoriorio.					    			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FImpLivFis()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                      								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Livros fiscais.	                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FImpLivFis()

	Local nlBi1P      := 0
	Local nlBi2P      := 0
	Local nlBi3P      := 0
	Local nlBi1T      := 0
	Local nlBi2T      := 0
	Local nlBi3T      := 0
	Local nlIGV1P     := 0
	Local nlIGV2P     := 0
	Local nlIGV3P     := 0
	Local nlIGV1T     := 0
	Local nlIGV2T     := 0
	Local nlIGV3T     := 0
	Local nlVAGP      := 0
	Local nlVAGT      := 0
	Local nlISCP      := 0
	Local nlISCT      := 0
	Local nlOTRP      := 0
	Local nlOTRT      := 0
	Local nlImpTotP   := 0
	Local nlImpTotT   := 0 	
	Local llFlag      :=.F. 
	Local clQuery     := ""
	Local clQuery2    := ""
	Local alTrib      := {}
	Local alData      := {}
	Local cpArqTRB    := ""       
	Local cpArqTRB2   := ""
	Local clF1DOC     := ""
	Local clF1tpDOC   := ""
	Local clF1SERIE   := ""
	Local clF1EMISSAO := "" 
	Local nlFT_OTRIB  := 0  
	Local nlLinTotal  := 0 
	Local nlContador  := 0
	Local nlLinha	  := 0
	Private npLin     := 3500
	
	
	/* 
	/*ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	 ³| DECLARACAO DE STRINGS   |³
	 ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*
		
		
	STR0001 "Registro de Compras"
	STR0002 "PERIODO: "
	STR0003 "RUC: "
	STR0004 "APELLIDOS Y NOMBRES, DENOMINACIÓN O RAZÓN SOCIAL: "
	STR0005 "PÁGINA: "
    STR0006 "                                                                                                                                                                                                       "
    STR0007	 "                              N° DEL                                                                                                                                                                   "
    STR0008 "                                                    ADQUISICIONES"
    STR0009 "                  COMPROBANTE DE                                                                                                                          ADQUISICIONES                                "
    STR0010 "        GRAVADAS DESTINADAS" 
    STR0011 "                PAGO, DOCUMENTO,                                                                                                               GRAVADAS DESTINADAS A                          "
    STR0012 " A OPERACIONES GRAVADAS                                       ADQUISICIONES                                                                                                                            "
    STR0013 "                                                                                                        CONSTANCIA"
	STR0014 "                                                                                                                                                COMPROBANTE DE PAGO                      "
	STR0015 " N° DE ORDEN DEL                                                                                                                     OPERACIONES GRAVADAS                           "
	STR0016 " Y/O DE EXPORTACIÓN Y A                                 GRAVADAS DESTINADAS A                                                                                                                          "
	STR0017 "                                                                                               DE DEPÓSITO                                       REFERENCIA DEL COMPROBANTE DE PAGO O DOCUMENTO"
	STR0018 "                                                                                                                                                          O DOCUMENTO                             "
	STR0019 " FORMULARIO FÍSICO                    INFORMACIÓN DEL PROVEEDOR                                Y/O DE EXPORTACIÓN                               OPERACIONES NO GRAVADAS                        "
	STR0020 " OPERACIONES NO GRAVADAS                                                                                                                                                                               "
	STR0021 "                                 DE DETRACCIÓN (3)                                                                   ORIGINAL QUE SE MODIFICA"
	STR0022 "                                                                                                                                                                                                       "
	STR0023 "                    O VIRTUAL, N° DE"
	STR0024 "                                                                                                                                                                                                       "
	STR0025 "                         DUA, DSI O"
	STR0026 "                                                                                                                                                                                                       "
	STR0027 "                   LIQUIDACIÓN DE"
	STR0028 "                                                                                                                                                                                                       "
	STR0029 "                       COBRANZA U                       DOCUMENTO DE"
	STR0030 "                                                                                                                                                          SERIE O                                      "
	STR0031 "                      OTROS                                 IDENTIDAD                                                                                                                                  "
	STR0032 "                                                                                                                                                                                                       "
	STR0033 "                                                                                                                                            N° DE"
	STR0034 "                                                             FECHA DE                                                                        CÓDIGO                                                  "
	STR0035 " DOCUMENTOS                                                                                                                                                                                            "
	STR0036 "                                                                                                                                                                                                       "
	STR0037 "                                                                                                                         COMPROBANTE" 
	STR0038 "   NÚMERO CORRELATIVO      EMISIÓN DEL             FECHA  DE                                       DE LA                                                       EMITIDOS POR                            "
	STR0039 "                                            APELLIDOS Y                                                                                                                                                "
	STR0040 "                                                                                                                                                                                                       "
	STR0041 "                                                                          DE PAGO"
	STR0042 "         DEL REGISTRO O             COMPROBANTE    VENCIMIENTO O        TIPO      DEPENDENCIA         AÑO DE                         SUNAT PARA                                                        "
	STR0043 "                   NOMBRES,                                                                                                                                                                            "
	STR0044 "                                                                                             VALOR DE                                                                                                  "
	STR0045 "                              EMITIDO POR                                                                                                          TIPO"
	STR0046 "   CÓDIGO UNICO DE LA             DE PAGO O              FECHA DE              (TABLA      ADUANERA        EMISIÓN DE LA              ACREDITAR EL                TIPO                                 "
	STR0047 "        DENOMINACIÓN O                                                                                                                                                                                 "
	STR0048 "                                                                      LAS ADQUISICIONES                                                                                                                "
	STR0049 "        SUJETO NO                                      FECHA DE     TIPO DE                            (TABLA                                N° DEL COMPROBANTE DE"
	STR0050 "            OPERACIÓN                     DOCUMENTO            PAGO(1)                     10)         (TABLA 11)            DUA O DSI              CRÉDITO FISCAL EN          TABLA (2)     NÚMERO    "
	STR0051 "          RAZÓN SOCIAL         BASE IMPONIBLE             IGV                            BASE IMPONIBLE             IGV                              BASE IMPONIBLE             IGV                    "
	STR0052 "         NO GRAVADAS                   ISC                  OTROS TRIBUTOS Y     IMPORTE TOTAL    DOMICILIADO (2)   NÚMERO          EMISIÓN     CAMBIO     FECHA             10)            SERIE      "
	STR0053 "       PAGO O DOCUMENTO"
	STR0054 "                   LA IMPORTACIÓN                                                                                                                                                                      "
	STR0055 "                                                                        CARGOS"
	STR0056 "SEM MOVIMENTO"
	STR0057 "SUB TOTALES: "
	STR0058 "TOTALES GENERAL: "
	*/
	
	npPagina := MV_PAR04
		
	FMontQuery()
	
	DbSelectArea("TRB3")
	If TRB3->(Eof()) 
		F12CABEC()
		npLin := npLin + 60
		opPrint:SAY(npLin,2125,STR0056,opFont1)
		opPrint:EndPage()
		opPrint:Preview()
		opPrint:End()
		If Select("TRB")>0
			TRB->(dbCloseArea())
		EndIf
		If Select("TRB3")>0	
		   TRB3->(dbCloseArea())
		EndIf   
		Return
	EndIf
	
	/*ÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Tabela temporária para os registros do relatório. ³
	  ÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁ*/
	cpArqTRB2 := CriaTrab(Nil,.F.)
	
	DbSelectArea("TRB3")
	Copy To &cpArqTRB2
	TRB3->(DbCloseArea())
	DbUseArea(.T.,,cpArqTRB2,"TRB4",.F.,.F.)
	
	Index on F3_NFISCAL+F3_SERIE+F3_CLIEFOR+F3_LOJA to &cpArqTRB2
		
	F12CABEC()
	
	TRB4->(DbGoTop())
	While TRB4->(!Eof())
	
		If opPrint:Canceled()
			opPrint:Cancel()
		EndIf  
	
		If npLin > 3300

			opPrint:Box (npLin-1, 1450, npLin+30, 3650) 

			opPrint:Line( npLin-1,1660,npLin+30,1660 )
			opPrint:Line( npLin-1,1850,npLin+30,1850 )
			opPrint:Line( npLin-1,2050,npLin+30,2050 )
			opPrint:Line( npLin-1,2250,npLin+30,2250 )
			opPrint:Line( npLin-1,2450,npLin+30,2450 )
			opPrint:Line( npLin-1,2650,npLin+30,2650 )
			opPrint:Line( npLin-1,2850,npLin+30,2850 )
			opPrint:Line( npLin-1,3070,npLin+30,3070 )
			opPrint:Line( npLin-1,3260,npLin+30,3260 )
			opPrint:Line( npLin-1,3470,npLin+30,3470 )

			
			/*ÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  ³ Total Parcial, que e impressso no rodape de cada pagina. ³
			  ÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁ*/

			opPrint:SAY(npLin,1685, PadL((Transform(nlBi1P	,"@E 999,999,999.99")),14," ")		,opFont1)
			opPrint:SAY(npLin,1885, PadL((Transform(nlIGV1P	,"@E 999,999,999.99")),14," ")		,opFont1)
			opPrint:SAY(npLin,2085, PadL((Transform(nlBi2P	,"@E 999,999,999.99")),14," ")		,opFont1)
			opPrint:SAY(npLin,2295, PadL((Transform(nlIGV2P	,"@E 999,999,999.99")),14," ")		,opFont1)
			opPrint:SAY(npLin,2495, PadL((Transform(nlBi3P	,"@E 999,999,999.99")),14," ")		,opFont1)
			opPrint:SAY(npLin,2695, PadL((Transform(nlIGV3P	,"@E 999,999,999.99")),14," ")		,opFont1)
			opPrint:SAY(npLin,2900, PadL((Transform(nlVAGP	,"@E 999,999,999.99")),14," ")		,opFont1)
			opPrint:SAY(npLin,3110, PadL((Transform(nlISCP	,"@E 999,999,999.99")),14," ")		,opFont1)
			opPrint:SAY(npLin,3265, PadL((Transform(nlOTRP	,"@E 999,999,999.99")),14," ")		,opFont1)
			opPrint:SAY(npLin,3490, PadL((Transform(nlImpTotP,"@E 999,999,999.99")),14," ")		,opFont1)
	
			nlBi1P := 	nlBi2P := nlBi3P := nlIGV1P := 	nlIGV2P := nlIGV3P := nlVAGP := nlISCP := nlOTRP := nlImpTotP := 0
			
			opPrint:EndPage()
			opPrint:StartPage()
			F12CABEC()
		EndIf 
		
		opPrint:Box (npLin-1, 0005, npLin+90, 4850)
		
		opPrint:Line( npLin-1,0205,npLin+90,0205 )//1
		opPrint:Line( npLin-1,0380,npLin+90,0380 )//2
		opPrint:Line( npLin-1,0540,npLin+90,0540 )//3
		opPrint:Line( npLin-1,0650,npLin+90,0650 )//4
		opPrint:Line( npLin-1,0810,npLin+90,0810 )//5
		opPrint:Line( npLin-1,0960,npLin+90,0960 )//6
		opPrint:Line( npLin-1,1190,npLin+90,1190 )//7
		opPrint:Line( npLin-1,1300,npLin+90,1300 )//8
		opPrint:Line( npLin-1,1450,npLin+90,1450 )//9
		opPrint:Line( npLin-1,1660,npLin+90,1660 )//10
		opPrint:Line( npLin-1,1850,npLin+90,1850 )//11
		opPrint:Line( npLin-1,2050,npLin+90,2050 )//12
		opPrint:Line( npLin-1,2250,npLin+90,2250 )//13
		opPrint:Line( npLin-1,2450,npLin+90,2450 )//14
		opPrint:Line( npLin-1,2650,npLin+90,2650 )//15
		opPrint:Line( npLin-1,2850,npLin+90,2850 )//16
		opPrint:Line( npLin-1,3070,npLin+90,3070 )//17
		opPrint:Line( npLin-1,3260,npLin+90,3260 )//18
		opPrint:Line( npLin-1,3470,npLin+90,3470 )//19
		opPrint:Line( npLin-1,3650,npLin+90,3650 )//20
		opPrint:Line( npLin-1,3900,npLin+90,3900 )//21
		opPrint:Line( npLin-1,4020,npLin+90,4020 )//22
		opPrint:Line( npLin-1,4150,npLin+90,4150 )//23
		opPrint:Line( npLin-1,4252,npLin+90,4252 )//24
		opPrint:Line( npLin-1,4382,npLin+90,4382 )//25
		opPrint:Line( npLin-1,4482,npLin+90,4482 )//26
		opPrint:Line( npLin-1,4572,npLin+90,4572 )//27
		
		IF 	Alltrim(TRB4->F3_ESPECIE) == "NCP" .OR.Alltrim(TRB4->F3_ESPECIE) == "NDI" 
			opPrint:SAY(npLin,0030, TRB4->F2_NODIA				,opFont1)//1		
		Else
			opPrint:SAY(npLin,0030, TRB4->F1_NODIA				,opFont1)//1
		Endif
		opPrint:SAY(npLin,0250, DtoC(TRB4->F3_EMISSAO)		,opFont1)//2
		opPrint:SAY(npLin,0420, Dtoc(TRB4->E2_VENCTO)		,opFont1)//3
		IF 	Alltrim(TRB4->F3_ESPECIE) == "NCP" .OR.Alltrim(TRB4->F3_ESPECIE) == "NDI" 		
			opPrint:SAY(npLin,0580, TRB4->F2_TPDOC			,opFont1)//4
		Else
			opPrint:SAY(npLin,0580, Iif(Empty(TRB4->F1_TPDOC),"00",TRB4->F1_TPDOC)	,opFont1)//4		
		Endif
		If lSerie2
			opPrint:SAY(npLin,0700, TRB4->F3_SERIE2				,opFont1)//5
		Else
			opPrint:SAY(npLin,0700, TRB4->F3_SERIE				,opFont1)//5
		EndIf
		opPrint:SAY(npLin,0985, TRB4->F3_NFISCAL		   	,opFont1)//7
		opPrint:SAY(npLin,1230, TRB4->A2_TIPDOC		   		,opFont1)//8
		opPrint:SAY(npLin,1320, TRB4->A2_CGC				,opFont1)//9
		
		nlLinTotal	:= mlCount( TRB4->A2_NOME , 15)
		nlLinha		:= npLin
        
   		For nlContador := 1 To nlLinTotal
   			If !Empty(MemoLine(TRB4->A2_NOME, 15,nlContador,3,.T.)	)
				opPrint:SAY(nlLinha,1460, MemoLine(TRB4->A2_NOME, 15,nlContador,3,.T.)					,opFont1)	//10
				nlLinha := nlLinha + 30
			EndIf
		Next nlContador      
		
		opPrint:SAY(npLin,1685,PadL(Transform(TRB4->BASECRD1  ,"@E 999,999,999.99"),14," "),opFont1) //11 Base Imponible
		opPrint:SAY(npLin,1885,PadL(Transform(TRB4->VALORCRD1 ,"@E 999,999,999.99"),14," "),opFont1) //12 IGV
		opPrint:SAY(npLin,2085,PadL(Transform(TRB4->BASECRD3  ,"@E 999,999,999.99"),14," "),opFont1) //13 Base Imponible
		opPrint:SAY(npLin,2285,PadL(Transform(TRB4->VALORCRD3 ,"@E 999,999,999.99"),14," "),opFont1) //14 IGV
		opPrint:SAY(npLin,2475,PadL(Transform(TRB4->BASECRD2  ,"@E 999,999,999.99"),14," "),opFont1) //15 Base Imponible
		opPrint:SAY(npLin,2675,PadL(Transform(TRB4->VALORCRD2 ,"@E 999,999,999.99"),14," "),opFont1) //16 IGV
		opPrint:SAY(npLin,2885,PadL(Transform(TRB4->F3_EXENTAS,"@E 999,999,999.99"),14," "),opFont1) //17 Valor de las aquisiciones no gravadas
		opPrint:SAY(npLin,3095,PadL(Transform(TRB4->F3_VALIMP2,"@E 999,999,999.99"),14," "),opFont1) //18 ISC
		opPrint:SAY(npLin,3295,PadL(Transform(TRB4->OUTROS    ,"@E 999,999,999.99"),14," "),opFont1) //19 Outros tributos e cargos
		
		//Verificar se a TES é de importacao
		llAduan := .F.
		dbSelectArea("SD1")
		SD1->(dbSetOrder(1)) //D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
		If SD1->(dbSeek(xFilial("SD1")+TRB4->F3_NFISCAL+TRB4->F3_SERIE+TRB4->F3_CLIEFOR+TRB4->F3_LOJA))
			Do While SD1->(!EOF()) .And. xFilial("SD1") == SD1->D1_FILIAL .And. TRB4->F3_NFISCAL == SD1->D1_DOC .And.;
			TRB4->F3_SERIE == SD1->D1_SERIE .And. TRB4->F3_CLIEFOR == SD1->D1_FORNECE .And. TRB4->F3_LOJA == SD1->D1_LOJA
			
				dbSelectArea("SF4")
				SF4->(dbSetOrder(1)) //F4_FILIAL+F4_CODIGO
				IF SF4->(FieldPos("F4_ADUANA")) > 0
					If SF4->(dbSeek(xFilial("SF4")+SD1->D1_TES))
						If SF4->F4_ADUANA == "1"
							llAduan := .T.
							Exit
						EndIf
					EndIf
			    EndIF
				SD1->(dbSkip())
			EndDo
		EndIf
		
		If llAduan
			opPrint:SAY(npLin,3490,PadL(Transform(TRB4->BASECRD1+TRB4->VALORCRD1+TRB4->F3_EXENTAS,"@E 999,999,999.99"),14," "),opFont1)
		Else
			opPrint:SAY(npLin,3490,PadL(Transform(TRB4->F3_VALCONT,"@E 999,999,999.99"),14," "),opFont1)
		EndIf
		                                
		If TRB4->F3_EXENTAS <> 0 .and. TRB4->A2_TIPO == 'X'
			opPrint:SAY(npLin,3690, AllTrim(Transform(TRB4->F3_NFISCAL,PesqPict("SF3","F3_NFISCAL"))),opFont1) //21
		EndIf                           
		
		If TRB4->F3_VALIMP5 <> 0
			nlLinTotal	:= mlCount( TRB4->FE_CERTDET , 12)
			nlLinha		:= npLin
	   		For nlContador := 1 To nlLinTotal
	   			If !Empty(MemoLine(TRB4->FE_CERTDET, 12,nlContador,3,.T.)	)
					opPrint:SAY(nlLinha,3914, MemoLine(TRB4->FE_CERTDET, 12,nlContador,3,.T.),opFont1) //22
					nlLinha := nlLinha + 30
				EndIf
			Next nlContador
			opPrint:SAY(npLin,4045, AllTrim(Transform(TRB4->FE_EMISSAO,PesqPict("SFE","FE_EMISSAO"))),opFont1) //23
		EndIf

		IF 	Alltrim(TRB4->F3_ESPECIE) == "NCP" .OR.Alltrim(TRB4->F3_ESPECIE) == "NDI" 
			opPrint:SAY(npLin,4180, AllTrim(Transform(TRB4->F2_TXMOEDA,PesqPict("SF2","F2_TXMOEDA"))),opFont1) //24		
		Else
			opPrint:SAY(npLin,4180, AllTrim(Transform(TRB4->F1_TXMOEDA,PesqPict("SF1","F1_TXMOEDA"))),opFont1) //24
		Endif

		clF1DOC		 := ""
		clF1SERIE    := ""
		clF1EMISSAO  := ""
		clF1TpDoc	 :=	""        
		//Procura documento original para as notas de credito
		IF 	Alltrim(TRB4->F3_ESPECIE) == "NCP" .OR.Alltrim(TRB4->F3_ESPECIE) == "NDI" 
			DbSelectArea("SD2")
			DbSetOrder(3)
	 		DbSeek(xFilial("SD2") + TRB4->F3_NFISCAL + TRB4->F3_SERIE + TRB4->F3_CLIEFOR + TRB4->F3_LOJA)  			
			While xFilial("SD2") + TRB4->F3_NFISCAL + TRB4->F3_SERIE + TRB4->F3_CLIEFOR + TRB4->F3_LOJA == ;
		          SD2->D2_FILIAL + SD2->D2_DOC	    +  SD2->D2_SERIE +  SD2->D2_CLIENTE +  SD2->D2_LOJA .And.;
		          Empty(clF1TpDoc) .And. !EOF()
				If SD2->D2_ESPECIE == TRB4->F3_ESPECIE .And. !Empty(SD2->D2_NFORI)
		 			clF1DOC		 := SD2->D2_NFORI
		 			clF1SERIE    := SD2->D2_SERIORI
					DbSelectArea("SF1")
					DbSetOrder(1)
					If DbSeek(xFilial("SF1")+SD2->D2_NFORI+SD2->D2_SERIORI+SD2->D2_CLIENTE+SD2->D2_LOJA)
			 			clF1DOC		 := PADR(SF1->F1_DOC,TamSx3("F1_DOC")[1]," ")
			 			IF	lSerie2 .And. !Empty(SF1->F1_SERIE2)
							clF1SERIE    := PADR(SF1->F1_SERIE2,TamSx3("F1_SERIE2")[1]," ")
			 			Else
			 				clF1SERIE    := PADR(SF1->F1_SERIE,TamSx3("F1_SERIE")[1]," ")
			 			Endif
			 				clF1EMISSAO  := DtoC(SF1->F1_EMISSAO)
							clF1TpDoc	 :=	IIF(Empty(SF1->F1_TPDOC),"00",SF1->F1_TPDOC)
					Endif
				Endif
				DbSelectArea("SD2")
				DbSkip()							
			Enddo				
		//Procura documento original para as notas de debito
		ElseIf 	Alltrim(TRB4->F3_ESPECIE) == "NDP" .OR.Alltrim(TRB4->F3_ESPECIE) == "NCI" 
			DbSelectArea("SD1")
			DbSetOrder(1)
	 		DbSeek(xFilial("SD1") + TRB4->F3_NFISCAL + TRB4->F3_SERIE + TRB4->F3_CLIEFOR + TRB4->F3_LOJA)  			
			While xFilial("SD1") + TRB4->F3_NFISCAL + TRB4->F3_SERIE + TRB4->F3_CLIEFOR + TRB4->F3_LOJA == ;
		          SD1->D1_FILIAL + SD1->D1_DOC	    +  SD1->D1_SERIE +  SD1->D1_FORNECE +  SD1->D1_LOJA .And.;
		          Empty(clF1TpDoc).And. !EOF()
				If SD1->D1_ESPECIE == TRB4->F3_ESPECIE .And. !Empty(SD1->D1_NFORI)
		 			clF1DOC		 := SD1->D1_NFORI
		 			clF1SERIE    := SD1->D1_SERIORI
					DbSelectArea("SF1")
					DbSetOrder(1)
					If DbSeek(xFilial("SF1")+SD1->D1_NFORI+SD1->D1_SERIORI+SD1->D1_FORNECE+SD1->D1_LOJA)
			 			clF1DOC		 := PADR(SF1->F1_DOC,TamSx3("F1_DOC")[1]," ")
			 			clF1SERIE    := PADR(SF1->F1_SERIE,TamSx3("F1_SERIE")[1]," ")
			 			clF1EMISSAO  := PADR(DtoC(SF1->F1_EMISSAO),TamSx3("F1_EMISSAO")[1]," ")
						clF1TpDoc	 :=	Iif(Empty(SF1->F1_TPDOC),"00",SF1->F1_TPDOC)
					Endif
				Endif
				DbSelectArea("SD1")
				DbSkip()							
			Enddo				
		Endif

		opPrint:SAY(npLin,4280, clF1EMISSAO																,opFont1)    //25
		opPrint:SAY(npLin,4420, clF1TpDoc																,opFont1)    //26
		opPrint:SAY(npLin,4510, clF1SERIE																,opFont1)    //27
		opPrint:SAY(npLin,4645, clF1DOC																	,opFont1)    //28
	 			
	/*ÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Carregando variaveis para os totais. ³
	  ÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁ*/		
	  	nlBi1P 	+= TRB4->BASECRD1
		nlBi1T 	+= TRB4->BASECRD1
		nlIGV1P += TRB4->VALORCRD1
	  	nlIGV1T += TRB4->VALORCRD1
        
	  	nlBi2P 	+= TRB4->BASECRD3
	  	nlBi2T 	+= TRB4->BASECRD3
	  	nlIGV2P += TRB4->VALORCRD3
	  	nlIGV2T += TRB4->VALORCRD3
	  	
	  	nlBi3P += TRB4->BASECRD2 
	  	nlBi3T += TRB4->BASECRD2
	  	nlIGV3P += TRB4->VALORCRD2
	  	nlIGV3T += TRB4->VALORCRD2
	  	
	  	nlVAGP += TRB4->F3_EXENTAS
	  	nlVAGT += TRB4->F3_EXENTAS
	  	
	  	nlISCP += TRB4->F3_VALIMP2
	  	nlISCT += TRB4->F3_VALIMP2
	  	
	  	nlOTRP += TRB4->OUTROS
	  	nlOTRT += TRB4->OUTROS
	  	
	  	If llAduan
		  	nlImpTotP += TRB4->BASECRD1+TRB4->VALORCRD1+TRB4->F3_EXENTAS
		  	nlImpTotT += TRB4->BASECRD1+TRB4->VALORCRD1+TRB4->F3_EXENTAS
	  	Else
		  	nlImpTotP += TRB4->F3_VALCONT
		  	nlImpTotT += TRB4->F3_VALCONT
		EndIf
             
	  	npLin += 90
	  	              	
		TRB4->(DbSkip())
	EndDo 
                 
	/*ÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Total Geral, que e impressso no rodape da ultima pagina. ³
	  ÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁ*/

	opPrint:Box (npLin-1, 1450, npLin+30, 3650) 
	
	opPrint:Line( npLin-1,1660,npLin+30,1660 )
	opPrint:Line( npLin-1,1850,npLin+30,1850 )
	opPrint:Line( npLin-1,2050,npLin+30,2050 )
	opPrint:Line( npLin-1,2250,npLin+30,2250 )
	opPrint:Line( npLin-1,2450,npLin+30,2450 )
	opPrint:Line( npLin-1,2650,npLin+30,2650 )
	opPrint:Line( npLin-1,2850,npLin+30,2850 )
	opPrint:Line( npLin-1,3070,npLin+30,3070 )
	opPrint:Line( npLin-1,3260,npLin+30,3260 )
	opPrint:Line( npLin-1,3470,npLin+30,3470 )
		
	opPrint:SAY(npLin,1455, STR0058			   								  			,opFont1)
	opPrint:SAY(npLin,1685, PadL((Transform(nlBi1T	,"@E 999,999,999.99")),14," ")		,opFont1)
	opPrint:SAY(npLin,1885, PadL((Transform(nlIGV1T	,"@E 999,999,999.99")),14," ")		,opFont1)
	opPrint:SAY(npLin,2085, PadL((Transform(nlBi2T	,"@E 999,999,999.99")),14," ")		,opFont1)
	opPrint:SAY(npLin,2295, PadL((Transform(nlIGV2T	,"@E 999,999,999.99")),14," ")		,opFont1)
	opPrint:SAY(npLin,2495, PadL((Transform(nlBi3T	,"@E 999,999,999.99")),14," ")		,opFont1)
	opPrint:SAY(npLin,2695, PadL((Transform(nlIGV3T	,"@E 999,999,999.99")),14," ")		,opFont1)
	opPrint:SAY(npLin,2900, PadL((Transform(nlVAGT	,"@E 999,999,999.99")),14," ")		,opFont1)
	opPrint:SAY(npLin,3110, PadL((Transform(nlISCT	,"@E 999,999,999.99")),14," ")		,opFont1)
	opPrint:SAY(npLin,3265, PadL((Transform(nlOTRT	,"@E 999,999,999.99")),14," ")		,opFont1)
	opPrint:SAY(npLin,3490, PadL((Transform(nlImpTotT	,"@E 999,999,999.99")),14," ")	,opFont1)
	
	opPrint:EndPage()
	opPrint:Preview()
	opPrint:End()
	
	If File( AllTrim(cpArqTRB)+GetDBExtension())       
		Ferase(AllTrim(cpArqTRB)+GetDBExtension())       
	EndIf         

	If MV_PAR06 == 1
		GerArq(AllTrim(MV_PAR07),AllTrim(MV_PAR08))
	EndIf
	If Select("TRB4")>0
		TRB4->(dbCloseArea())
	EndIf	
	
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³F12CABEC  ³ Autor ³ Sergio Daniel	        ³ Data ³12/11/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime Cabeçalho do Relatoriorio.			    		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ F12CABEC()				                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 					             							  ³±±
±±³			 ³ Nenhum													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Livros fiscais.	                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F12CABEC() 
    
    npLin := 0010
	opPrint:SAY(npLin,0005,STR0002+AllTrim(Str(Month(MV_PAR01)))+"/"+AllTrim(Str(Year(MV_PAR01))) +" - " + AllTrim(Str(Month(MV_PAR02)))+"/"+AllTrim(Str(Year(MV_PAR02)))+padc('Formato 8.1:  "'+alltrim(STR0001)+'"',700),opFont1)
	npLin+=30
	opPrint:SAY(npLin,0005,STR0003+AllTrim(SM0->M0_CGC)											,opFont1)
	npLin+=30
	opPrint:SAY(npLin,0005,STR0004+AllTrim(Capital(SM0->M0_NOMECOM))							,opFont1)
	npLin+=30
	If mv_par03 == 1
		opPrint:SAY(npLin,0005,STR0005 + Strzero(npPagina++,6)									,opFont1)
	Endif
	npLin+=130 
	
	// BOX DO CABECALHO
	opPrint:Box ( 0220, 0005, 0730, 4850)
	 
	//LINHAS HORIZONTAIS
	opPrint:Line( 0470,0005,0470,0960 )
	opPrint:Line( 0530,1190,0530,1450 )
	opPrint:Line( 0470,1190,0470,4150 )
	opPrint:Line( 0470,4252,0470,4850 )
	
	// LINHAS VERTICAIS
	opPrint:Line( 0470,0205,0730,0205 )//1
	opPrint:Line( 0470,0380,0730,0380 )//2
	opPrint:Line( 0220,0540,0730,0540 )//3
	opPrint:Line( 0470,0650,0730,0650 )//4
	opPrint:Line( 0470,0810,0730,0810 )//5
	opPrint:Line( 0220,0960,0730,0960 )//6
	opPrint:Line( 0220,1190,0730,1190 )//7
	opPrint:Line( 0530,1300,0730,1300 )//8
	opPrint:Line( 0470,1450,0730,1450 )//9
	opPrint:Line( 0220,1660,0730,1660 )//10
	opPrint:Line( 0470,1850,0730,1850 )//11
	opPrint:Line( 0220,2050,0730,2050 )//12
	opPrint:Line( 0470,2250,0730,2250 )//13
	opPrint:Line( 0220,2450,0730,2450 )//14
	opPrint:Line( 0470,2650,0730,2650 )//15
	opPrint:Line( 0220,2850,0730,2850 )//16
	opPrint:Line( 0470,3070,0730,3070 )//17
	opPrint:Line( 0470,3260,0730,3260 )//18
	opPrint:Line( 0470,3470,0730,3470 )//19
	opPrint:Line( 0470,3650,0730,3650 )//20
	opPrint:Line( 0220,3900,0730,3900 )//21
	opPrint:Line( 0470,4020,0730,4020 )//22
	opPrint:Line( 0220,4150,0730,4150 )//23
	opPrint:Line( 0220,4252,0730,4252 )//24
	opPrint:Line( 0470,4382,0730,4382 )//25
	opPrint:Line( 0470,4482,0730,4482 )//26
	opPrint:Line( 0470,4572,0730,4572 )//27
	
	opPrint:SAY(npLin,0000,STR0006+STR0007+STR0008,opFont1)
	npLin+=30
	opPrint:SAY(npLin,0000,STR0006+STR0009+STR0010,opFont1)
	npLin+=30
	opPrint:SAY(npLin,0000,STR0006+STR0011+STR0012+STR0013,opFont1)
	npLin+=30
	opPrint:SAY(npLin,0000,STR0014+STR0015+STR0016+STR0017,opFont1)
	npLin+=30
	opPrint:SAY(npLin,0000,STR0018+STR0019+STR0020+STR0021,opFont1)
	npLin+=30                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
	opPrint:SAY(npLin,0000,STR0022+STR0023,opFont1)
	npLin+=30
	opPrint:SAY(npLin,0000,STR0024+STR0025,opFont1)
	npLin+=30
	opPrint:SAY(npLin,0000,STR0026+STR0027,opFont1)
	npLin+=30	
	opPrint:SAY(npLin,0000,STR0028+STR0029,opFont1)
	npLin+=30
	opPrint:SAY(npLin,0000,STR0030+STR0031+STR0032+STR0033,opFont1)
	npLin+=30
	opPrint:SAY(npLin,0000,STR0034+STR0035+STR0036+STR0037,opFont1)
	npLin+=30
	opPrint:SAY(npLin,0000,STR0038+STR0039+STR0040+STR0041,opFont1)
	npLin+=30
	opPrint:SAY(npLin,0000,STR0042+STR0043+STR0044+STR0045,opFont1)
	npLin+=30
	opPrint:SAY(npLin,0000,STR0046+STR0047+STR0048+STR0049,opFont1)
	npLin+=30
	opPrint:SAY(npLin,0000,STR0050+STR0051+STR0052+STR0053,opFont1)
	npLin+=30
	opPrint:SAY(npLin,0000,STR0006+STR0054+STR0006+STR0055,opFont1)
	npLin+=50
	
Return(.T.)	      
	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FMontQuery³ Autor ³ Sergio Daniel	        ³ Data ³10/11/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta Querys utilizadas para a impressão do relatório.	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FMontQuery()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                      								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Livros fiscais.	                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/	
Static Function FMontQuery()

	Local nI       := 0
	Local clQuery  := ""
	Local aFiliais := MatFilCalc(MV_PAR05 == 1) //Seleciona Filiais

	/*ÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Query para trazer os registros que seraoimpressos. ³
	  ÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁ*/	

	clQuery := " SELECT  "
	clQuery += " 	SUM(F3_EXENTAS) AS F3_EXENTAS,  "
	clQuery += " 	SUM(F3_VALIMP2) AS F3_VALIMP2,  "
	clQuery += " 	SUM(F3_VALIMP5) AS F3_VALIMP5,  "
	clQuery += " 	SUM(F3_VALCONT) AS F3_VALCONT,  "
	clQuery += " 	SUM(OUTROS) 	AS OUTROS,  "
	clQuery += " 	SUM(BASECRD1) AS BASECRD1,  "
	clQuery += " 	SUM(BASECRD2) AS BASECRD2,  "
	clQuery += " 	SUM(BASECRD3) AS BASECRD3,  "
	clQuery += " 	SUM(VALORCRD1) AS VALORCRD1,  "
	clQuery += " 	SUM(VALORCRD2) AS VALORCRD2,  "
	clQuery += " 	SUM(VALORCRD3) AS VALORCRD3,  "
	clQuery += " 	F3_EMISSAO, F3_SERIE, F3_NFISCAL, A2_TIPDOC, A2_TIPO,  "
	If lSerie2
		clQuery += " (CASE WHEN F3_SERIE = '' THEN F3_SERIE2 ELSE F3_SERIE END) AS F3_SERIE2,"
	EndIf
	clQuery += "         A2_CGC, A2_NOME, E2_VENCTO, F3_ESPECIE, F3_CLIEFOR, F3_LOJA,  "
	clQuery += "         F1_NODIA,F2_NODIA,  FE_CERTDET, FE_EMISSAO, F1_TXMOEDA, F2_TXMOEDA,F1_TPDOC,F2_TPDOC      "
	clQuery += "  FROM (  "

		clQuery += " SELECT	"
		
		clQuery += " F3_EMISSAO, "
		
		clQuery += " F3_SERIE, " 
		
		If lSerie2
			clQuery += " (CASE WHEN F3_SERIE = '' THEN F3_SERIE2 ELSE F3_SERIE END) AS F3_SERIE2, "
		EndIf
		
		clQuery += " F3_NFISCAL, F1_TPDOC,F2_TPDOC, " 
		
		clQuery += " CASE	WHEN	F3_DTCANC = '' "
		clQuery += "		THEN 	A2_TIPDOC "
		clQuery += "		ELSE '06' "
		clQuery += " END			AS A2_TIPDOC, "
		
		clQuery += " A2_TIPO, "
	     
		clQuery += " CASE	WHEN	F3_DTCANC = '' "
		clQuery += "		THEN 	A2_CGC "
		clQuery += "		ELSE 'Anulado' "
		clQuery += " END			AS A2_CGC, "
	  	
	  	clQuery += " A2_NOME, "
		
		//Para F4_CREDIGV == 1
		clQuery += " CASE	WHEN	F3_DTCANC = '' AND F4_CREDIGV IN (' ','1') AND F3_ESPECIE NOT IN ('NCP','NDI') "
		clQuery += "		THEN 	SUM(F3_BASIMP1) "
		clQuery += "		WHEN	F3_DTCANC = '' AND F4_CREDIGV IN (' ','1') AND F3_ESPECIE IN ('NCP','NDI') "
		clQuery += "		THEN 	SUM(F3_BASIMP1*-1) "
		clQuery += "		ELSE 0 "
		clQuery += " END			AS BASECRD1, " 
		
		clQuery += " CASE	WHEN	F3_DTCANC = '' AND F4_CREDIGV IN (' ','1') AND F3_ESPECIE NOT IN ('NCP','NDI')"
		clQuery += "		THEN 	SUM(F3_VALIMP1) "
		clQuery += "		WHEN	F3_DTCANC = '' AND F4_CREDIGV IN (' ','1') AND F3_ESPECIE IN ('NCP','NDI') "
		clQuery += "		THEN 	SUM(F3_VALIMP1*-1) "
		clQuery += "		ELSE 0 "
		clQuery += " END			AS VALORCRD1, "  
		//Para F4_CREDIGV == 2
		clQuery += " CASE	WHEN	F3_DTCANC = '' AND F4_CREDIGV ='2' AND F3_ESPECIE NOT IN ('NCP','NDI')"
		clQuery += "		THEN 	SUM(F3_BASIMP1) "
		clQuery += "		WHEN	F3_DTCANC = '' AND F4_CREDIGV ='2' AND F3_ESPECIE IN ('NCP','NDI') "
		clQuery += "		THEN 	SUM(F3_BASIMP1*-1) "
		clQuery += "		ELSE 0 "
		clQuery += " END			AS BASECRD2, " 
		
		clQuery += " CASE	WHEN	F3_DTCANC = '' AND F4_CREDIGV ='2' AND F3_ESPECIE NOT IN ('NCP','NDI')"
		clQuery += "		THEN 	SUM(F3_VALIMP1) "
		clQuery += "        WHEN	F3_DTCANC = '' AND F4_CREDIGV ='2' AND F3_ESPECIE IN ('NCP','NDI')"
		clQuery += "		THEN 	SUM(F3_VALIMP1*-1) "
		clQuery += "		ELSE 0 "
		clQuery += " END			AS VALORCRD2, "  
		
			//Para F4_CREDIGV == 3
		clQuery += " CASE	WHEN	F3_DTCANC = '' AND F4_CREDIGV = '3'  AND F3_ESPECIE NOT IN ('NCP','NDI')"
		clQuery += "		THEN 	SUM(F3_BASIMP1) "
		clQuery += "     	WHEN	F3_DTCANC = '' AND F4_CREDIGV = '3'  AND F3_ESPECIE IN ('NCP','NDI')"
		clQuery += "		THEN 	SUM(F3_BASIMP1* -1) "
		clQuery += "		ELSE 0 "
		clQuery += " END			AS BASECRD3, " 
		
		clQuery += " CASE	WHEN	F3_DTCANC = '' AND F4_CREDIGV = '3' AND F3_ESPECIE NOT IN ('NCP','NDI')"
		clQuery += "		THEN 	SUM(F3_VALIMP1) "
		clQuery += "      	WHEN	F3_DTCANC = '' AND F4_CREDIGV = '3' AND F3_ESPECIE IN ('NCP','NDI')"
		clQuery += "		THEN 	SUM(F3_VALIMP1*-1) "
		clQuery += "		ELSE 0 "
		clQuery += " END			AS VALORCRD3, "  
		
			
		clQuery += " CASE	WHEN	F3_DTCANC = '' AND F3_ESPECIE NOT IN ('NCP','NDI') "
		clQuery += "		THEN 	(CASE WHEN F4_CALCIGV = '3' THEN SUM(F3_VALCONT) ELSE SUM(F3_EXENTAS) END) "
		clQuery += "     	WHEN	F3_DTCANC = '' AND F3_ESPECIE IN ('NCP','NDI') "
		clQuery += "		THEN 	SUM(F3_EXENTAS*-1) "
		clQuery += "		ELSE 0 "
		clQuery += " END			AS F3_EXENTAS, " 
		
		clQuery += " CASE	WHEN	F3_DTCANC = ''  AND F3_ESPECIE NOT IN ('NCP','NDI') "
		clQuery += "		THEN 	SUM(F3_VALIMP2) "
		clQuery += "        WHEN	F3_DTCANC = ''  AND F3_ESPECIE IN ('NCP','NDI') "
		clQuery += "		THEN 	SUM(F3_VALIMP2 * -1) "
		clQuery += "		ELSE 0 "
		clQuery += " END			AS F3_VALIMP2, " 
		
		clQuery += " CASE	WHEN	F3_DTCANC = '' AND F3_ESPECIE NOT IN ('NCP','NDI') "
		clQuery += "		THEN 	SUM(F3_VALIMP5) "                                  
		clQuery += "     	WHEN	F3_DTCANC = '' AND F3_ESPECIE     IN ('NCP','NDI') "
		clQuery += "		THEN 	SUM(F3_VALIMP5*-1) "                                  
		clQuery += "		ELSE 0 "
		clQuery += " END			AS F3_VALIMP5, "
		
		clQuery += " CASE	WHEN	F3_DTCANC = '' AND F3_ESPECIE NOT IN ('NCP','NDI') "
		clQuery += "		THEN 	SUM(F3_VALCONT) "
		clQuery += "      	WHEN	F3_DTCANC = '' AND F3_ESPECIE     IN ('NCP','NDI') "
		clQuery += "		THEN 	SUM(F3_VALCONT*-1) "
		clQuery += "		ELSE 0 "
		clQuery += " END			AS F3_VALCONT, " 
		
		clQuery += " E2_VENCTO, "
		clQuery += " CASE	WHEN	F3_DTCANC = '' "
		clQuery += "		THEN 	F3_ESPECIE "
		clQuery += "		ELSE '' "
		clQuery += " END			AS F3_ESPECIE, "

		clQuery += " CASE	WHEN	F3_DTCANC = '' "
		clQuery += "		THEN 	F3_CLIEFOR "
		clQuery += "		ELSE '' "
		clQuery += " END			AS F3_CLIEFOR, " 
		
		clQuery += " CASE	WHEN	F3_DTCANC = '' "
		clQuery += "		THEN 	F3_LOJA "
		clQuery += "		ELSE '' "
		clQuery += " END			AS F3_LOJA, "
		
		clQuery += " F1_NODIA, F2_NODIA, " 
		clQuery += " COALESCE(FE_CERTDET,'') FE_CERTDET, "
		clQuery += " COALESCE(FE_EMISSAO,'') FE_EMISSAO, "
		clQuery += " F1_TXMOEDA, F2_TXMOEDA, "

		DbSelectArea("SX3")
		DbSetOrder(2)
		DbSeek("F3_VALIMP3")

		clQuery += " CASE	WHEN	F3_DTCANC = ''  AND F3_ESPECIE NOT IN ('NCP','NDI') "
		clQuery += "		THEN 	SUM("
		cCampQry := ""
		While Substr(X3_CAMPO,1,9) == "F3_VALIMP" .And. !Eof()
			If Alltrim(X3_CAMPO) <> "F3_VALIMP5" 
				cCampQry += X3_CAMPO+"+"		
			Endif				
			dBSKIP()
		EndDo	         
		
		cCampQry :=	Substr(cCampQry,1,Len(cCampQry)-1) + ")"

		clQuery += cCampQry
		clQuery += " 		WHEN	F3_DTCANC = ''  AND F3_ESPECIE IN ('NCP','NDI') "
		clQuery += "		THEN 	SUM(-1*"
		clQuery += cCampQry		
		clQuery += 		"		ELSE 0 "
		clQuery += " END  AS OUTROS 
		clQuery += " FROM	" + RetSqlName("SF3") + " SF3 "
		
		clQuery += " LEFT JOIN  " +  RetSqlName("SA2") + " SA2 "
		clQuery += " ON	A2_COD = F3_CLIEFOR "
		clQuery += " AND A2_LOJA = F3_LOJA "
		clQuery += " AND A2_FILIAL = '" + XFILIAL("SA2") + "'"	
		
		If (TcSrvType()=="AS/400")	
			clQuery += " AND SA2.@DELETED@ <> '*'"
		Else
			clQuery += " AND SA2.D_E_L_E_T_ <> '*'"	
		EndIf	

		clQuery += " LEFT JOIN " + RetSqlName("SF1") + " SF1 "
		clQuery += " ON F1_DOC = F3_NFISCAL "
		clQuery += " AND F1_SERIE = F3_SERIE "
		clQuery += " AND F1_ESPECIE = F3_ESPECIE "
		clQuery += " AND F1_FORNECE = F3_CLIEFOR "
		clQuery += " AND F1_LOJA = F3_LOJA "			
		clQuery += " AND F1_FILIAL = '" + XFILIAL("SF1") + "'	" 
	
		If (TcSrvType()=="AS/400")	
			clQuery += " AND SF1.@DELETED@ <> '*'"
		Else
			clQuery += " AND SF1.D_E_L_E_T_ <> '*'"	
		EndIf
		clQuery += " LEFT JOIN " + RetSqlName("SF2") + " SF2 "
		clQuery += " ON F2_DOC = F3_NFISCAL "
		clQuery += " AND F2_SERIE = F3_SERIE "
		clQuery += " AND F2_ESPECIE = F3_ESPECIE "
		clQuery += " AND F2_CLIENTE = F3_CLIEFOR "
		clQuery += " AND F2_LOJA = F3_LOJA "			
		clQuery += " AND F2_FILIAL = '" + XFILIAL("SF2") + "'	" 
	
		If (TcSrvType()=="AS/400")	
			clQuery += " AND SF2.@DELETED@ <> '*'"
		Else
			clQuery += " AND SF2.D_E_L_E_T_ <> '*'"	
		EndIf
		
		clQuery += " LEFT JOIN " + RetSqlName("SE2") + " SE2 "
		clQuery += " ON E2_NUM  = F3_NFISCAL "
		clQuery += " AND E2_FILIAL = '" + XFILIAL("SE2") + "' "
		clQuery += " AND E2_PREFIXO = F3_SERIE "
		clQuery += " AND E2_FORNECE = F3_CLIEFOR "
		clQuery += " AND E2_LOJA = F3_LOJA "	
		clQuery += " AND E2_TIPO = F3_ESPECIE "

		If (TcSrvType()=="AS/400")	
			clQuery += " AND SE2.@DELETED@ <> '*'"
		Else
			clQuery += " AND SE2.D_E_L_E_T_ <> '*'"	
		EndIf            
		clQuery += " AND E2_PARCELA IN ( '','"+GetMv("MV_1DUP")+"')"
		clQuery += " LEFT JOIN "  + RetSqlName("SF4") + " SF4 "
		clQuery += " ON	F4_CODIGO = F3_TES "
		clQuery += " AND F4_FILIAL = '" + XFILIAL("SF4") + "' "
	
		If (TcSrvType()=="AS/400")	
			clQuery += " AND SF4.@DELETED@ <> '*'"
		Else
			clQuery += " AND SF4.D_E_L_E_T_ <> '*'"	
		EndIf
		clQuery += " LEFT JOIN " + RetSqlName("SFE") + " SFE " 
		clQuery += " ON FE_NFISCAL  = F3_NFISCAL "
		clQuery += " AND FE_FORNECE = F3_CLIEFOR "
		clQuery += " AND FE_LOJA = F3_LOJA "
		clQuery += " AND FE_SERIE = F3_SERIE " 
	 	clQuery += " AND FE_FILIAL = '" + XFILIAL("SFE") + "' "
	 	clQuery += " AND FE_TIPO = 'D' "
		If (TcSrvType()=="AS/400")
			clQuery += " AND	SFE.@DELETED@ <> '*'"
		Else
			clQuery += " AND	SFE.D_E_L_E_T_ <> '*'"
		EndIf
	
		clQuery += " WHERE	F3_TIPOMOV = 'C' "
		clQuery += " AND F3_ENTRADA BETWEEN	'" + DtoS(MV_PAR01) + "' AND '" + DtoS(MV_PAR02) + "'"
		clQuery += " AND ( F3_FILIAL = '"+Space(TamSX3("F3_FILIAL")[1])+"'"
		For nI:=1 To Len(aFiliais)
			If aFiliais[nI,1]
				clQuery += " OR F3_FILIAL = '"+aFiliais[nI,2]+"'"
			EndIf
		Next nI
		clQuery += " )"
		
		If (TcSrvType()=="AS/400")
			clQuery += " AND SF3.@DELETED@ <> '*'"
		Else 
			clQuery += " AND SF3.D_E_L_E_T_ <> '*' "
		Endif 
		
		clQuery += " GROUP BY	F3_EMISSAO, "
		clQuery += " 			F3_SERIE, "
		If lSerie2
			clQuery += " F3_SERIE2,"
		EndIf
		clQuery += " 			F3_NFISCAL, "
		clQuery += " 			A2_TIPDOC, "
		clQuery += "			A2_TIPO,
		clQuery += " 			A2_CGC, "
		clQuery += " 			A2_NOME, "
		clQuery += " 			E2_VENCTO, "
		clQuery += " 			F3_ESPECIE, "
		clQuery += " 			F3_DTCANC, " 
		clQuery += "			F3_CLIEFOR, "
		clQuery += "			F3_LOJA, "
		clQuery += " 			F4_CREDIGV, "
		clQuery += " 			F1_NODIA, "
		clQuery += " 			F2_NODIA, "
		clQuery += "			F1_TPDOC, "
		clQuery += "			F2_TPDOC, "
		clQuery += " 			FE_CERTDET, " 
		clQuery += " 			FE_EMISSAO, "
		clQuery += "			F1_TXMOEDA, "
		clQuery += "			F2_TXMOEDA, "
		clQuery += "            F4_CALCIGV "
	clQuery += " ) TMP " 
	clQuery += " GROUP BY	F3_EMISSAO, "
	clQuery += " 			F3_SERIE, "
	If lSerie2
		clQuery += " F3_SERIE2,"
	EndIf
	clQuery += " 			F3_NFISCAL, "
	clQuery += " 			A2_TIPDOC, "
	clQuery += "			A2_TIPO,
	clQuery += " 			A2_CGC, "
	clQuery += " 			A2_NOME, "
	clQuery += " 			E2_VENCTO, "
	clQuery += " 			F3_ESPECIE, "
	clQuery += "			F3_CLIEFOR, "
	clQuery += "			F3_LOJA, "
	clQuery += " 			F1_NODIA, "
	clQuery += " 			F2_NODIA, "
	clQuery += "			F1_TPDOC, "
	clQuery += "			F2_TPDOC, "
	clQuery += " 			FE_CERTDET, " 
	clQuery += " 			FE_EMISSAO, "
	clQuery += "			F1_TXMOEDA, "	
	clQuery += "			F2_TXMOEDA "

	clQuery += " ORDER BY	F3_NFISCAL "

	clQuery	:=	ChangeQuery(clQuery)	
	TcQuery clQuery New Alias "TRB3" 
	
	TcSetField("TRB3","F3_EMISSAO","D")
	TcSetField("TRB3","E2_VENCTO","D")
	TcSetField("TRB3","FE_EMISSAO","D")
	TcSetField("TRB3","BASECRD1","N",TamSx3("F3_BASIMP1")[1],TamSx3("F3_BASIMP1")[2])
	TcSetField("TRB3","BASECRD2","N",TamSx3("F3_BASIMP1")[1],TamSx3("F3_BASIMP1")[2])
	TcSetField("TRB3","BASECRD3","N",TamSx3("F3_BASIMP1")[1],TamSx3("F3_BASIMP1")[2])
	TcSetField("TRB3","VALORCRD1","N",TamSx3("F3_VALIMP1")[1],TamSx3("F3_VALIMP1")[2])
	TcSetField("TRB3","VALORCRD2","N",TamSx3("F3_VALIMP1")[1],TamSx3("F3_VALIMP1")[2])
	TcSetField("TRB3","VALORCRD3","N",TamSx3("F3_VALIMP1")[1],TamSx3("F3_VALIMP1")[2])
	TcSetField("TRB3","F3_VALIMP5","N",TamSx3("F3_BASIMP1")[1],TamSx3("F3_VALIMP5")[2])
	TcSetField("TRB3","F3_EXENTAS","N",TamSx3("F3_EXENTAS")[1],TamSx3("F3_EXENTAS")[2])
	TcSetField("TRB3","F3_VALCONT","N",TamSx3("F3_VALCONT")[1],TamSx3("F3_VALCONT")[2])
	TcSetField("TRB3","F1_TXMOEDA","N",TamSx3("F1_TXMOEDA")[1],TamSx3("F1_TXMOEDA")[2])

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ AjustaSX1 ³ Autor ³ Ivan Haponczuk      ³ Data ³ 05.12.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ajusta as perguntas usadas da SX1.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cPerg - Nome do grupo de perguntas.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nulo                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - FISR011                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX1(cPerg)

	PutSx1(cPerg,"05","Sel Filiais ?","¿Sel Sucursales?","Sel Branches?","MV_CH5","N",1,0,0,"C","","","","","MV_PAR05","Sim","Si","Yes","",;
	       "Nao","No","No","","","","","","","","","",{"Seleciona filiais para a impressao"},{"Select branches to print"},{"Selecciona sucursales para la impresion"})
	       
	PutSx1(cPerg,"06","Gera Arquivo?","¿Genera Archivo?","Generates file?","MV_CH6","N",1,0,0,"C","","","","","MV_PAR06","Sim","Si","Yes","",;
	       "Nao","No","No","","","","","","","","","",{"Informe se deve ser gerado o arquivo magnetico"},{"Generate a magnetic file"},{"Informe si debe generar un arquivo magnetico"})
	
	PutSx1(cPerg,"07","Diretorio ?","¿Directorio?","Directory?","MV_CH7","G",40,0,0,"G","","","","","MV_PAR07","","","","",;
	       "","","","","","","","","","","","",{"Diretorio do arquivo"},{"Directory file determination"},{"Directorio de los archivos"})
	       
	PutSx1(cPerg,"08","Arq. de destino ?","¿Arch de destino ?","Arch. target?","MV_CH8","G",25,0,0,"C","","","","","MV_PAR08","","","","",;
	       "","","","","","","","","","","","",{"Arquivo destino"},{"Determination of the target file"},{"Archivo destino"})
	       
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao     ³ GerArq   ³ Autor ³ Ivan Haponczuk      ³ Data ³ 15.03.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao  ³ Gera o arquivo magnético do livro de compras.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ cDir - Diretorio de criacao do arquivo.                    ³±±
±±³            ³ cArq - Nome do arquivo com extensao do arquivo.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno    ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Fiscal Peru - Livro de compra - Arquivo Magnetico          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GerArq(cDir,cArq)

	Local nHdl    := 0
	Local cLin    := ""
	Local cAux    := ""
	Local cSep    := "|"
	Local lAdu    := .F.
	Local clDoc   := ""
	Local clSerie := ""
	Local clTpDoc := ""
	Local dlEmis  := CTOD("  /  /  ")
	
	nHdl := fCreate(cDir+cArq)
	If nHdl <= 0
		ApMsgStop("Ocorreu um erro ao criar o arquivo.")
	Else

		dbSelectArea("TRB4")
		TRB4->(dbGoTop())
		Do While TRB4->(!EOF())
		
			cLin := ""
			
			//01 - Periodo
			cLin += SubStr(DTOS(TRB4->F3_EMISSAO),1,6)+"00"
			cLin += cSep
			
			
			//02 - Numero correlativo del registro
			If AllTrim(TRB4->F3_ESPECIE) $ "NCP|NDI"
				cLin += AllTrim(TRB4->F2_NODIA)
			Else
				cLin += AllTrim(TRB4->F1_NODIA)
			EndIf
			cLin += cSep
			
			
			//03 - Fecha de emision
			cLin += SubStr(DTOC(TRB4->F3_EMISSAO),1,6)+SubStr(DTOS(TRB4->F3_EMISSAO),1,4)
			cLin += cSep
			
			
			//04 - Fecha de vencimento o fecha de pago
			cLin += SubStr(DTOC(TRB4->E2_VENCTO),1,6)+SubStr(DTOS(TRB4->E2_VENCTO),1,4)
			cLin += cSep
			
			cTipo:="00"
			//05 - Tipo de comprobante
			If AllTrim(TRB4->F3_ESPECIE) $ "NCP|NDI"
				cTipo:= AllTrim(TRB4->F2_TPDOC)
			Else
				cTipo:= AllTrim(TRB4->F1_TPDOC)
			EndIf
			cLin+= Iif(!Empty(cTipo),cTipo,"00")
			cLin += cSep
			
			
			//06 - Serie del comprobante
			If lSerie2
				cAux := Alltrim(TRB4->F3_SERIE2)
			Else
				cAux := AllTrim(TRB4->F3_SERIE)
			EndIf
			cLin += If(Empty(cAux),"-",cAux)
			cLin += cSep
			

			//07 - Ano de emision de la DUA o DSI
			cLin += "0"
			cLin += cSep
			
			
			//08 - Numero del comprobante
			cLin += AllTrim(TRB4->F3_NFISCAL)
			cLin += cSep
			
			
			//09 - Numero final
			cLin += "0"
			cLin += cSep
			
			
			//10 - Documento del provedor
			If !Empty(TRB4->A2_TIPDOC)
				cLin += strzero(Val(TRB4->A2_TIPDOC),1) 
			Else
				cLin += "0"
			EndIf
			cLin += cSep
			
			
			//11 - Numero de RUC del provedor
			If !Empty(TRB4->A2_CGC)
				cLin += AllTrim(TRB4->A2_CGC)
			Else
				cLin += "-"
			EndIf
			cLin += cSep
			
			
			//12 - Razon social del provedor
			cLin += AllTrim(TRB4->A2_NOME)
			cLin += cSep
			
			
			//13 - Base Imponible
			cLin += AllTrim(StrTran(Transform(TRB4->BASECRD1,"@E 999999999.99"),",","."))
			cLin += cSep
			
			
			//14 - Monto del imposto general a las ventas
			cLin += AllTrim(StrTran(Transform(TRB4->VALORCRD1,"@E 999999999.99"),",","."))
			cLin += cSep
			
			
			//15 - Base Imponible de las adquisiciones credito
			cLin += AllTrim(StrTran(Transform(TRB4->BASECRD3,"@E 999999999.99"),",","."))
			cLin += cSep
			
			
			//16 - Monto del imposto general a las ventas
			cLin += AllTrim(StrTran(Transform(TRB4->VALORCRD3,"@E 999999999.99"),",","."))
			cLin += cSep
			
			
			//17 - Base imponible de las adquisiciones sin credito
			cLin += AllTrim(StrTran(Transform(TRB4->BASECRD2,"@E 999999999.99"),",","."))
			cLin += cSep
			
			
			//18 - Monto del imposto general a las ventas
			cLin += AllTrim(StrTran(Transform(TRB4->VALORCRD2,"@E 999999999.99"),",","."))
			cLin += cSep
			
			//19 - Valor de las adquisiciones no gravadas
			cLin += AllTrim(StrTran(Transform(TRB4->F3_EXENTAS,"@E 999999999.99"),",","."))
			cLin += cSep
			
			
			//20 - Monto del impuesto selectivo al consumo
			cLin += AllTrim(StrTran(Transform(TRB4->F3_VALIMP2,"@E 999999999.99"),",","."))
			cLin += cSep
			
			
			//21 - Outros tributos e cargos
			cLin += AllTrim(StrTran(Transform(TRB4->OUTROS,"@E 999999999.99"),",","."))
			cLin += cSep
			
			
			//22 - Importe total
			lAdu := .F.
			dbSelectArea("SD1")
			SD1->(dbSetOrder(1))
			If SD1->(dbSeek(xFilial("SD1")+TRB4->F3_NFISCAL+TRB4->F3_SERIE+TRB4->F3_CLIEFOR+TRB4->F3_LOJA))
				Do While SD1->(!EOF()) .and.;
			    xFilial("SD1")+TRB4->F3_NFISCAL+TRB4->F3_SERIE+TRB4->F3_CLIEFOR+TRB4->F3_LOJA == SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA
				
					dbSelectArea("SF4")
					SF4->(dbSetOrder(1))
					If SF4->(FieldPos("F4_ADUANA")) > 0
						If SF4->(dbSeek(xFilial("SF4")+SD1->D1_TES))
							If SF4->F4_ADUANA == "1"
								lAdu := .T.
								Exit
							EndIf
						EndIf
				    EndIf
				
					SD1->(dbSkip())
				EndDo
			EndIf
			If lAdu
				cLin += AllTrim(StrTran(Transform(TRB4->BASECRD1+TRB4->VALORCRD1+TRB4->F3_EXENTAS,"@E 999999999.99"),",",".")) 
			Else
				cLin += AllTrim(StrTran(Transform(TRB4->F3_VALCONT,"@E 999999999.99"),",","."))       
			EndIf
			cLin += cSep
			
			
			//23 - Tipo de cambio
			If AllTrim(TRB4->F3_ESPECIE) $ "NCP|NDI"
				cLin += AllTrim(StrTran(Transform(Round(TRB4->F2_TXMOEDA,3),"@E 9999.999"),",","."))
			Else
				cLin += AllTrim(StrTran(Transform(Round(TRB4->F1_TXMOEDA,3),"@E 9999.999"),",","."))
			EndIf
			cLin += cSep
			
			
            //Comprovantes que se modifica
			clDoc   := ""
			clSerie := ""
			clTpDoc := ""
			dlEmis  := CTOD("  /  /  ")
			If Alltrim(TRB4->F3_ESPECIE) $ "NCP|NDI"
				dbSelectArea("SD2")
				SD2->(dbSetOrder(3))
		 		SD2->(dbSeek(xFilial("SD2")+TRB4->F3_NFISCAL+TRB4->F3_SERIE+TRB4->F3_CLIEFOR+TRB4->F3_LOJA))
				While xFilial("SD2")+TRB4->F3_NFISCAL+TRB4->F3_SERIE+TRB4->F3_CLIEFOR+TRB4->F3_LOJA == ;
			          SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA .and.;
			          Empty(clDoc) .and. SD2->(!EOF())
			          
					If SD2->D2_ESPECIE == TRB4->F3_ESPECIE .and. !Empty(SD2->D2_NFORI)
						dbSelectArea("SF1")
						SF1->(dbSetOrder(1))
						If SF1->(dbSeek(xFilial("SF1")+SD2->D2_NFORI+SD2->D2_SERIORI+SD2->D2_CLIENTE+SD2->D2_LOJA))
				 			clDoc   := SF1->F1_DOC
				 			clSerie := SF1->F1_SERIE
				 			dlEmis  := SF1->F1_EMISSAO
							clTpDoc := SF1->F1_TPDOC
						Endif
					Endif
					
					SD2->(dbSkip())
				Enddo	
			ElseIf Alltrim(TRB4->F3_ESPECIE) $ "NDP|NCI"
				dbSelectArea("SD1")
				SD1->(dbSetOrder(1))
		 		SD1->(dbSeek(xFilial("SD1")+TRB4->F3_NFISCAL+TRB4->F3_SERIE+TRB4->F3_CLIEFOR+TRB4->F3_LOJA))
				While xFilial("SD1")+TRB4->F3_NFISCAL+TRB4->F3_SERIE+TRB4->F3_CLIEFOR+TRB4->F3_LOJA == ;
			          SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA .and.;
			          Empty(clDoc).and. SD1->(!EOF())
			          
					If SD1->D1_ESPECIE == TRB4->F3_ESPECIE .and. !Empty(SD1->D1_NFORI)
						dbSelectArea("SF1")
						SF1->(dbSetOrder(1))
						If SF1->(dbSeek(xFilial("SF1")+SD1->D1_NFORI+SD1->D1_SERIORI+SD1->D1_FORNECE+SD1->D1_LOJA))
				 			clDoc   := SF1->F1_DOC
				 			clSerie := SF1->F1_SERIE
				 			dlEmis  := SF1->F1_EMISSAO
							clTpDoc := SF1->F1_TPDOC
						EndIf
					EndIf
					
					SD1->(dbSkip())
				Enddo
			EndIf
			
			
			//24 - Fecha de emisson del comprobante que se modifica
			If !Empty(dlEmis)
				cLin += SubStr(DTOC(dlEmis),1,6)+SubStr(DTOS(dlEmis),1,4)
			Else
				cLin += "01/01/0001"
			EndIf
			cLin += cSep
			
			
			//25 - Tipo de comprobante que se modifica
			If !Empty(clTpDoc)
				cLin += AllTrim(clTpDoc)
			Else
				cLin += "00"
			EndIf
			cLin += cSep
			
			
			//26 - Numero de serie del comprobante que se modifica
			If !Empty(clSerie)
				cLin += AllTrim(clSerie)
			Else
				cLin += "-"
			EndIf
			cLin += cSep
			
			
			//27 - Numero del comprobante que se modifica
			If !Empty(clDoc)
				cLin += AllTrim(clDoc)
			Else
				cLin += "-"
			EndIf
			cLin += cSep
			
			
			//28 - Numero del comprobante sujeito domiciliado
			If TRB4->F3_EXENTAS <> 0 .and. TRB4->A2_TIPO == 'X'
				cLin += AllTrim(TRB4->F3_NFISCAL)
			Else
				cLin += "-"
			EndIf
			cLin += cSep
			
					
			//29 - Fecha de emision de la costancia de deposito
			If TRB4->F3_VALIMP5 <> 0
				cLin += SubStr(DTOC(TRB4->FE_EMISSAO),1,6)+SubStr(DTOS(TRB4->FE_EMISSAO),1,4)
			Else
				cLin += "01/01/0001"
			EndIf
			cLin += cSep
			
			
			//30 - Numero de la constancia de deposito
			If TRB4->F3_VALIMP5 <> 0
				cLin += AllTrim(TRB4->FE_CERTDET)
			Else
				cLin += "0"
			EndIf
			cLin += cSep
			
			
			//31 - Marca del comprobante de pago sujeito a retencion
			If TRB4->F3_VALIMP5 <> 0
				cLin += "1"
			Else
				cLin += "0"
			EndIf
			cLin += cSep
			
			
			//32 - Estado
			cLin += "1"
			cLin += cSep
				
		
			cLin += chr(13)+chr(10)
			fWrite(nHdl,cLin)
			TRB4->(dbSkip())
		EndDo
		fClose(nHdl)
	
	EndIf

Return Nil
