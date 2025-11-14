#INCLUDE "QMTR100.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "Report.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QMTR100   ºAutor  ³Leandro Sabino      º Data ³  09/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Referencia cruzada. Padrao Secundario por instrumento       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAQMT                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                            
Function QMTR100()
Local oReport

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajuste do SX1                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1()

If !FindFunction("TRepInUse") .Or. !TRepInUse()
	Return QMTR100R3()	// Executa versão anterior do fonte
Else                 
	Pergunte("QMR100",.F.) 
    oReport := ReportDef()
    oReport:PrintDialog()
EndIF   

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ReportDef()   ³ Autor ³ Leandro Sabino   ³ Data ³ 09/08/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Montar a secao				                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportDef()				                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QMTR100                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()

Local ctitulo := OemToAnsi(STR0003) // "Ref. Cruzada: Padrao Secundario x Instrumento"
Local cDesc1  := OemToAnsi(STR0001) // "Este programa ir  emitir o relat¢rio de Referˆncia "
Local cDesc2  := OemToAnsi(STR0002) // "cruzada entre padr”es secund rios e instrumentos. "

Local oSection1 

DEFINE REPORT oReport NAME "QMTR100" TITLE cTitulo PARAMETER "QMR100" ACTION {|oReport| PrintReport(oReport)} DESCRIPTION (cDesc1+cDesc2)
oReport:SetLandscape(.T.)

DEFINE SECTION oSection1 OF oReport TABLES "QMS","QM2" Title OemToAnsi(STR0010) //"Padrao Secundario x Instrumentos"    

DEFINE CELL NAME "cPADSEC" OF oSection1 ALIAS "" TITLE TITSX3("QMS_PADSEC")[1]	SIZE TamSx3("QMS_PADSEC")[1]
DEFINE CELL NAME "cESCALA" OF oSection1 ALIAS "" TITLE TITSX3("QMS_ESCALA")[1]	SIZE TamSx3("QMS_ESCALA")[1]
DEFINE CELL NAME "cPONTO"  OF oSection1 ALIAS "" TITLE TITSX3("QMS_PONTO")[1] 	SIZE TamSx3("QMS_PONTO")[1]
DEFINE CELL NAME "cTIPPS" OF oSection1 ALIAS "" TITLE OemToAnsi(STR0009)     	SIZE TamSx3("QM2_TIPO")[1]	//"Familia Pad. Sec."
DEFINE CELL NAME "cINSTR"  OF oSection1 ALIAS "" TITLE TITSX3("QM2_INSTR")[1] 	SIZE TamSx3("QM2_INSTR")[1]
DEFINE CELL NAME "cREVINS" OF oSection1 ALIAS "" TITLE TITSX3("QM2_REVINS")[1]	SIZE TamSx3("QM2_REVINS")[1]
DEFINE CELL NAME "cTIPQM2" OF oSection1 ALIAS "" TITLE TITSX3("QM2_TIPO")[1]  	SIZE TamSx3("QM2_TIPO")[1]
DEFINE CELL NAME "cDEPQM2" OF oSection1 ALIAS "" TITLE TITSX3("QM2_DEPTO")[1] 	SIZE TamSx3("QM2_DEPTO")[1]
DEFINE CELL NAME "cRESQM2" OF oSection1 ALIAS "" TITLE TITSX3("QM2_RESP")[1]  	SIZE TamSx3("QM2_RESP")[1]

Return oReport

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PrintReport   ³ Autor ³ Leandro Sabino   ³ Data ³ 09/08/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Referencia cruzada. Instr.Utiizado(s) x Instrumento(s)   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PrintReport(ExpO1)  	     	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oPrint                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QMTR100                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                  
Static Function PrintReport(oReport) 
Local oSection1   := oReport:Section(1) 
Local cStrAnt     := ""
Local cStrEscAnt  := ""	
#IFNDEF TOP
	Local cQuery
#ENDIF	
Local TRB_INSTR	
Local TRB_REVINS
Local TRB_PADSEC
Local TRB_ESCALA
Local TRB_PONTO	
Local TRB_FILQM2
Local TRB_REVQM2
Local TRB_DEPQM2
Local TRB_RESQM2
Local TRB_TIPQM2
Local TRB_DATA  
Local lFirst := .T.

dbSelectArea("QMS")
dbSetOrder(1)

#IFDEF TOP
	MakeSqlExpr(oReport:uParam)

	If TcSrvType() != "AS/400"
		
		oSection1:BeginQuery()
    	BeginSQL alias  "TRB"


			SELECT QMS.QMS_FILIAL,QMS.QMS_PADSEC,QMS.QMS_INSTR,QMS.QMS_REVINS,QMS.QMS_DATA,QMS.QMS_ESCALA,QMS.QMS_PONTO,
			       QM2.QM2_FILIAL,QM2.QM2_INSTR,QM2.QM2_REVINS,QM2.QM2_RESP,QM2.QM2_DEPTO,QM2.QM2_TIPO,QM2.QM2_FABR 
			FROM %table:QMS% QMS, %table:QM2% QM2
			WHERE 
				QMS.QMS_FILIAL = %xFilial:QMS%  AND 
				QM2.QM2_FILIAL = QMS.QMS_FILIAL AND 
				QM2.QM2_INSTR  = QMS.QMS_PADSEC AND 
				QMS.QMS_PADSEC BetWeen %Exp:mv_par01% AND  %Exp:mv_par02% AND  
				QMS.QMS_DATA   BetWeen %Exp:Dtos(mv_par03)% AND %Exp:Dtos(mv_par04)% AND  
				QM2.QM2_DEPTO  BetWeen %Exp:mv_par05% AND %Exp:mv_par06% AND  				
				QM2.QM2_TIPO   BetWeen %Exp:mv_par12% AND %Exp:mv_par13% AND  
				QM2.QM2_RESP   BetWeen %Exp:mv_par14% AND %Exp:mv_par15% AND  
				QM2.QM2_FABR   BetWeen %Exp:mv_par16% AND %Exp:mv_par17% AND  
				QMS.%notDel% AND 
				QM2.%notDel% 
			ORDER BY QMS_FILIAL,QMS_PADSEC,QMS_REVINS,QMS_ESCALA,QMS_PONTO		
		EndSql	
		oSection1:EndQuery()
		
	Else	

#ELSE
		MakeAdvplExpr(oReport:uParam)	
		
		cQuery	:= 'QMS_FILIAL=="'+xFilial("QMS")+ '".AND. '
		cQuery  += 'QMS_PADSEC  >= "'			+mv_par01+			'".AND. ' 
		cQuery  += 'QMS_PADSEC  <= "'			+mv_par02+			'".AND. ' 
		cQuery  += 'DTOS(QMS_DATA) >= "'+DTOS(mv_par03)+'" .AND. DTOS(QMS_DATA) <= "'+DTOS(mv_par04)+'"'

		oSection1:SetFilter(cQuery,"QMS_FILIAL,QMS_PADSEC,QMS_REVINS,QMS_ESCALA,QMS_PONTO")
	    
		dbSelectArea("QMS")
		dbGoTop()
#ENDIF	

#IFDEF TOP
	EndIf
#ENDIF	

While ! Eof() 
	#IFDEF TOP
		If TcSrvType() != "AS/400"
			TRB_INSTR	:= TRB->QMS_INSTR
			TRB_REVINS	:= TRB->QMS_REVINS
			TRB_PADSEC	:= TRB->QMS_PADSEC
			TRB_ESCALA	:= TRB->QMS_ESCALA
			TRB_PONTO	:= TRB->QMS_PONTO
			TRB_FILQM2	:= TRB->QM2_FILIAL
			TRB_INSQM2	:= TRB->QM2_INSTR
			TRB_REVQM2	:= TRB->QM2_REVINS
			TRB_DEPQM2	:= TRB->QM2_DEPTO
			TRB_RESQM2	:= TRB->QM2_RESP
			TRB_TIPQM2	:= TRB->QM2_TIPO  
			TRB_DATA	:= DtoS(TRB->QMS_DATA)
		Else	
	#ENDIF

			If !Empty(AllTrim(oReport:Section(1):GetAdvplExp("QMS")))
				If !QMS->(&(oReport:Section(1):GetAdvplExp("QMS")))
					QMS->(dbSkip())
					Loop
				Endif
			EndIf


			If !Empty(AllTrim(oReport:Section(1):GetAdvplExp("QM2")))
				If !QM2->(&(oReport:Section(1):GetAdvplExp("QM2")))
					QMS->(dbSkip())
					Loop
				Endif
			EndIf

			TRB_INSTR	:= QMS->QMS_INSTR
			TRB_REVINS	:= QMS->QMS_REVINS
			TRB_PADSEC	:= QMS->QMS_PADSEC
			TRB_ESCALA	:= QMS->QMS_ESCALA
			TRB_PONTO	:= QMS->QMS_PONTO
			TRB_DATA	:= DtoS(QMS->QMS_DATA)			
	#IFDEF TOP
		Endif
	#ENDIF	
	
	// Encontro o padrao secundario
	
	#IFDEF TOP
		If TcSrvType() != "AS/400"
		Else
	#ENDIF	
			dbSelectArea("QM2")
			dbSetOrder(1)
			dbSeek(xFilial("QM2")+TRB_PADSEC)
			dbSelectArea("QMS")

			If QM2->QM2_DEPTO < mv_par05 .or. QM2->QM2_DEPTO > mv_par06
				dbSkip()
				Loop
			EndIf
	
	
			If QM2->QM2_TIPO < mv_par12 .or. QM2->QM2_TIPO > mv_par13
				dbSkip()
				Loop
			EndIf
	
			If QM2->QM2_RESP < mv_par14 .or. QM2->QM2_RESP > mv_par15
				dbSkip()
				Loop
			EndIf
	
			If QM2->QM2_FABR < mv_par16 .or. QM2->QM2_FABR > mv_par17
				dbSkip()
				Loop
			EndIf
			TRB_FILQM2	:= QM2->QM2_FILIAL
			TRB_REVQM2	:= QM2->QM2_REVINS
			TRB_DEPQM2	:= QM2->QM2_DEPTO
			TRB_RESQM2	:= QM2->QM2_RESP
			TRB_TIPQM2	:= QM2->QM2_TIPO
	#IFDEF TOP
    	Endif
	#ENDIF
	If mv_par07 == 1
		If ! Calibrador(0,mv_par08,mv_par09,mv_par10,mv_par11,TRB_PADSEC,TRB_REVQM2)
			dbSkip()
			Loop
		EndIf
	EndIf

	If mv_par07 == 2
	//Verifico orgao calibrador interno
		If ! Calibrador(1,mv_par08,mv_par09,,,TRB_PADSEC,TRB_REVQM2)
			dbSkip()
			Loop
		EndIf
	EndIf

	If mv_par07 == 3
	//	Verifico orgao calibrador externo
		If ! Calibrador(2,,,mv_par10,mv_par11,TRB_PADSEC,TRB_REVQM2)
			dbSkip()
			Loop
		EndIf
	EndIf

	If cStrAnt != TRB_PADSEC
        If !lFirst
			oReport:ThinLine()
	    Else
	        oSection1:Init()
	    EndIf
		
		cStrAnt := TRB_PADSEC
		oSection1:Cell("cPADSEC"):SetValue(cStrAnt)
	Else                                   
		oSection1:Cell("cPADSEC"):SetValue(" ")
	EndIf

	If cStrEscAnt != TRB_PADSEC+TRB_INSTR+TRB_ESCALA+TRB_PONTO
		lFirst := .F.
			        
		cStrEscAnt := TRB_PADSEC+TRB_INSTR+TRB_ESCALA+TRB_PONTO
		
		oSection1:Cell("cESCALA"):SetValue(TRB_ESCALA)
		oSection1:Cell("cPONTO"):SetValue(TRB_PONTO)
		oSection1:Cell("cTIPPS"):SetValue(TRB_TIPQM2)
		
		// Encontro o instrumento que est  utilizando o padrao secundario
		#IFDEF TOP
			If TcSrvType() != "AS/400"
			Else
		#ENDIF	
				dbSelectArea("QM2")
				dbSetOrder(1)
				dbSeek( TRB_FILQM2 + TRB_INSTR + Inverte(TRB_REVINS) )
				TRB_INSTR	:= QM2->QM2_INSTR
				TRB_REVINS  := QM2->QM2_REVINS
				TRB_TIPQM2  := QM2->QM2_TIPO
				TRB_DEPQM2  := QM2->QM2_DEPTO
				TRB_RESQM2  := QM2->QM2_RESP
		#IFDEF TOP
			Endif
		#ENDIF	
	    
		oSection1:Cell("cINSTR"):SetValue(TRB_INSTR)
		oSection1:Cell("cREVINS"):SetValue(TRB_REVINS)
		oSection1:Cell("cTIPQM2"):SetValue(TRB_TIPQM2)
		oSection1:Cell("cDEPQM2"):SetValue(TRB_DEPQM2)
		oSection1:Cell("cRESQM2"):SetValue(TRB_RESQM2)
   		oSection1:PrintLine()
	EndIf
	
#IFDEF TOP
	If TcSrvType() != "AS/400"
		dbSelectArea("TRB")	
	Else
#ENDIF
		dbSelectArea("QMS")
#IFDEF TOP
	Endif
#ENDIF	 
  
	dbSkip()
	
EndDo

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ QMTR100R3³ Autor ³ Alessandro B. Freire  ³ Data ³ 01.07.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Referencia cruzada. Padrao Secundario por instrumento      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ QMTR100(void)											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function QMTR100R3()                       
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis 										     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1		:= OemToAnsi(STR0001) // "Este programa ir  emitir o relat¢rio de Referˆncia "
Local cDesc2		:= OemToAnsi(STR0002) // "cruzada entre padr”es secund rios e instrumentos. "
Local cDesc3		:= ""
Local cString		:="QMS"
Local wnrel

Private titulo    := OemToAnsi(STR0003) // "Ref. Cruzada: Padrao Secundario x Instrumento"
Private cabec1 	:= OemToAnsi(STR0004) // "Padrao Secundario Escala           Ponto            Famila Pad. Sec. Instrumento      Rev Familia          Depto.    Resp.    "
Private cabec2    := ""

Private aReturn	:= {OemToAnsi(STR0005),1,OemToAnsi(STR0006),1,2,1,"",1} // "Zebrado"###"Administra‡„o"
Private nomeprog	:= "QMTR100"
Private nLastKey	:= 0
Private cPerg		:= "QMR100"
Private cTamanho := "G"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas 							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte("QMR100",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros						      ³
//³ mv_par01				// Padrao Secundario Inicial			  ³
//³ mv_par02				// Padrao Secundario Final                ³
//³ mv_par03            // Per¡odo Inicial                            ³
//³ mv_par04            // Per¡odo Final                              ³
//³ mv_par05            // Departamento Inicial                       ³
//³ mv_par06            // Departamento Final                         ³
//³ mv_par07            // Orgao Calibrador Todos/Interno/Externo     ³
//³ mv_par08            // Org. Calibr. Interno Inicial               ³
//³ mv_par09            // Org. Calibr. Interno Final                 ³
//³ mv_par10            // Org. Calibr. Externo Inicial               ³
//³ mv_par11            // Org. Calibr. Externo Final                 ³
//³ mv_par12            // Familia Inicial                            ³
//³ mv_par13            // Familia Final                              ³
//³ mv_par14            // Usu rio Inicial                            ³
//³ mv_par15            // Usu rio Final                              ³
//³ mv_par16            // Fabricante Inicial                         ³
//³ mv_par17            // Fabricante Final                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT 						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:="QMTR100"
wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",.F.,cTamanho)

If nLastKey = 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	Return
Endif

RptStatus({|lEnd| MTR100Imp(@lEnd,wnRel,cString)},Titulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ MTR100IMP³ Autor ³ Alessandro B.Freire   ³ Data ³ 29.08.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime REFERENCIA CRUZADA: PADR. SECUNDARIO x INSTRUMENTO ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ MTR100IMP(lEnd,wnRel,cString) 							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd	  - A‡Æo do Codeblock								  ³±±
±±³			 ³ wnRel   - T¡tulo do relat¢rio 							  ³±±
±±³			 ³ cString - Mensagem										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MTR100Imp(lEnd,wnRel,cString)

Local CbCont
Local CbTxt
Local cStrAnt     := ""
Local cStrEscAnt  := ""	
Local lImpLinha   := .T.
Local cIndex := ""
Local cQuery
Local cChave

Local TRB_INSTR	
Local TRB_REVINS
Local TRB_PADSEC
Local TRB_ESCALA
Local TRB_PONTO	
Local TRB_FILQM2
Local TRB_INSQM2
Local TRB_REVQM2
Local TRB_DEPQM2
Local TRB_RESQM2
Local TRB_FABQM2
Local TRB_TIPQM2
Local TRB_DATA
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt 	:= SPACE(10)
cbcont	:= 0
li 		:= 80
m_pag 	:= 1

dbSelectArea("QMS")
dbSetOrder(2)

#IFDEF TOP
	If TcSrvType() != "AS/400"
		cChave	:= "QMS_FILIAL+QMS_PADSEC+QMS_REVINS+QMS_ESCALA+QMS_PONTO"
		cQuery := "SELECT QMS_FILIAL,QMS_PADSEC,QMS_INSTR,QMS_REVINS,QMS_DATA,QMS_ESCALA,QMS_PONTO,"
		cQuery += "QM2_FILIAL,QM2_INSTR,QM2_REVINS,QM2_RESP,QM2_DEPTO,QM2_TIPO,QM2_FABR "
		cQuery += "FROM "+RetSqlName("QMS")+" QMS, "
		cQuery += RetSqlName("QM2")+" QM2 "
		cQuery += "WHERE "
		cQuery += "QMS.QMS_FILIAL = '"					+ xFilial("QMS")+		"' AND "
		cQuery += "QMS.QMS_PADSEC  >= '"				+ mv_par01 +			"' AND " 
		cQuery += "QMS.QMS_PADSEC  <= '"				+ mv_par02 +			"' AND " 
		cQuery += "QMS.QMS_DATA BetWeen '"				+ Dtos(mv_par03) +		"' AND '" + Dtos(mv_par04) + 			"' AND " 
		cQuery += "QM2.QM2_FILIAL = QMS.QMS_FILIAL "	+ " AND " 
		cQuery += "QM2.QM2_INSTR  = QMS.QMS_PADSEC "	+ " AND "
		cQuery += "QM2.QM2_DEPTO BetWeen '"				+ mv_par05 +			"' AND '" + mv_par06 + 			"' AND " 				
		cQuery += "QM2.QM2_TIPO BetWeen '"				+ mv_par12 +			"' AND '" + mv_par13 + 			"' AND " 
		cQuery += "QM2.QM2_RESP BetWeen '"				+ mv_par14 +			"' AND '" + mv_par15 + 			"' AND " 
		cQuery += "QM2.QM2_FABR BetWeen '"				+ mv_par16 +			"' AND '" + mv_par17 + 			"' AND " 
		cQuery += "QMS.D_E_L_E_T_= ' ' "				+ " AND "  +			"QM2.D_E_L_E_T_= ' ' "
		cQuery += " ORDER BY " + SqlOrder(cChave)

		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB",.T.,.T.)
		TcSetField("TRB","QMS_DATA","D",8,0)
		dbSelectArea( "TRB" )
	Else	
#ENDIF
		dbSetOrder(1)
		cIndex	:= CriaTrab(nil,.F.) // nome de indice valido
		cChave	:= "QMS_FILIAL,QMS_PADSEC,QMS_REVINS,QMS_ESCALA,QMS_PONTO"
		cQuery	:= 'QMS_FILIAL=="'+xFilial("QMS")+ '".AND. '
		cQuery  += 'QMS_PADSEC  >= "'			+mv_par01+			'".AND. ' 
		cQuery  += 'QMS_PADSEC  <= "'			+mv_par02+			'".AND. ' 
		cQuery  += 'DTOS(QMS_DATA) >= "'+DTOS(mv_par03)+'" .AND. DTOS(QMS_DATA) <= "'+DTOS(mv_par04)+'"'
		// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		// ³ A IndRegua cria o indice e o coloca como corrente    ³
		// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IndRegua("QMS",cIndex,cChave,,cQuery,OemToAnsi(STR0008)) //Selecionando Registros. . .
		nIndex := RetIndex("QMS") //Retorna o ultimo indice
		#IFNDEF TOP
			dbSetIndex(cIndex+OrdBagExt())
		#ENDIF	
		dbSetOrder(nIndex+1)	
		dbSelectArea("QMS")
		dbGoTop()
#IFDEF TOP
	Endif
#ENDIF	

SetRegua(RecCount())

While ! Eof() 
	#IFDEF TOP
		If TcSrvType() != "AS/400"
			TRB_INSTR	:= TRB->QMS_INSTR
			TRB_REVINS	:= TRB->QMS_REVINS
			TRB_PADSEC	:= TRB->QMS_PADSEC
			TRB_ESCALA	:= TRB->QMS_ESCALA
			TRB_PONTO	:= TRB->QMS_PONTO
			TRB_FILQM2	:= TRB->QM2_FILIAL
			TRB_INSQM2	:= TRB->QM2_INSTR
			TRB_REVQM2	:= TRB->QM2_REVINS
			TRB_DEPQM2	:= TRB->QM2_DEPTO
			TRB_RESQM2	:= TRB->QM2_RESP
			TRB_FABQM2	:= TRB->QM2_FABR
			TRB_TIPQM2	:= TRB->QM2_TIPO  
			TRB_DATA	:= DtoS(TRB->QMS_DATA)
		Else	
	#ENDIF
			TRB_INSTR	:= QMS->QMS_INSTR
			TRB_REVINS	:= QMS->QMS_REVINS
			TRB_PADSEC	:= QMS->QMS_PADSEC
			TRB_ESCALA	:= QMS->QMS_ESCALA
			TRB_PONTO	:= QMS->QMS_PONTO
			TRB_DATA	:= DtoS(QMS->QMS_DATA)			
	#IFDEF TOP
		Endif
	#ENDIF	
	
	IncRegua()
	
	IF lEnd
		@Prow()+1,001 PSAY OemToAnsi(STR0007) // "CANCELADO PELO OPERADOR"
		Exit
	ENDIF
	
	// Encontro o padrao secundario
	
	#IFDEF TOP
		If TcSrvType() != "AS/400"
		Else
	#ENDIF	
			dbSelectArea("QM2")
			dbSetOrder(1)
			dbSeek(xFilial("QM2")+TRB_PADSEC)
			dbSelectArea("QMS")

			If QM2->QM2_DEPTO < mv_par05 .or. QM2->QM2_DEPTO > mv_par06
				dbSkip()
				Loop
			EndIf
	
	
			If QM2->QM2_TIPO < mv_par12 .or. QM2->QM2_TIPO > mv_par13
				dbSkip()
				Loop
			EndIf
	
			If QM2->QM2_RESP < mv_par14 .or. QM2->QM2_RESP > mv_par15
				dbSkip()
				Loop
			EndIf
	
			If QM2->QM2_FABR < mv_par16 .or. QM2->QM2_FABR > mv_par17
				dbSkip()
				Loop
			EndIf
			TRB_FILQM2	:= QM2->QM2_FILIAL
			TRB_INSQM2	:= QM2->QM2_INSTR
			TRB_REVQM2	:= QM2->QM2_REVINS
			TRB_DEPQM2	:= QM2->QM2_DEPTO
			TRB_RESQM2	:= QM2->QM2_RESP
			TRB_FABQM2	:= QM2->QM2_FABR
			TRB_TIPQM2	:= QM2->QM2_TIPO
	#IFDEF TOP
    	Endif
	#ENDIF
		If mv_par07 == 1
			If ! Calibrador(0,mv_par08,mv_par09,mv_par10,mv_par11,TRB_PADSEC,TRB_REVQM2)
				dbSkip()
				Loop
			EndIf
		EndIf
	
		If mv_par07 == 2
		//Verifico orgao calibrador interno
			If ! Calibrador(1,mv_par08,mv_par09,,,TRB_PADSEC,TRB_REVQM2)
				dbSkip()
				Loop
			EndIf
		EndIf
	
		If mv_par07 == 3
		//	Verifico orgao calibrador externo
			If ! Calibrador(2,,,mv_par10,mv_par11,TRB_PADSEC,TRB_REVQM2)
				dbSkip()
				Loop
			EndIf
		EndIf
	
	/*
	          1 		2		  3			4 		  5			6		  7 	    8	   	  9		    0 		  1			2		  3 		4		  5		    6 		  7			8		  9 	    0			1
	0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
	Padrao Secundario           Escala                   Ponto                    Famila Pad. Sec.          Instrumento           Rev         Familia                  Departamento                Responsavel
	xxxxxxxxxxxxxxxx            xxxxxxxxxxxxxxxx         xxxxxxxxxxxxxxxx         xxxxxxxxxxxxxxxx          xxxxxxxxxxxxxxxx      xx          xxxxxxxxxxxxxxxx         xxxxxxxxxxxxx               xxxxxxxxxx
	*/
	
	If li > 58
		cabec(titulo,cabec1,cabec2,nomeprog,ctamanho,IIF(aReturn[4]==1,15,18))
		lImpLinha := .F.
	EndIf
	
	If cStrAnt != TRB_PADSEC
		
		cStrAnt := TRB_PADSEC
		
		If lImpLinha
			@li,000 PSAY Repl("-",230)
			li++
		EndIf
		
		@li,000 PSAY TRB_PADSEC
		lImpLinha := .T.
	EndIf

	If cStrEscAnt != TRB_PADSEC+TRB_INSTR+TRB_ESCALA+TRB_PONTO
		
		cStrEscAnt := TRB_PADSEC+TRB_INSTR+TRB_ESCALA+TRB_PONTO
		
		@li,028 PSAY TRB_ESCALA
		@li,053 PSAY TRB_PONTO
		@li,078 PSAY TRB_TIPQM2
		// Encontro o instrumento que est  utilizando o padrao secundario
		#IFDEF TOP
			If TcSrvType() != "AS/400"
			Else
		#ENDIF	
				dbSelectArea("QM2")
				dbSetOrder(1)
				dbSeek( TRB_FILQM2 + TRB_INSTR + Inverte(TRB_REVINS) )
				TRB_INSTR	:= QM2->QM2_INSTR
				TRB_REVINS  := QM2->QM2_REVINS
				TRB_TIPQM2  := QM2->QM2_TIPO
				TRB_DEPQM2  := QM2->QM2_DEPTO
				TRB_RESQM2  := QM2->QM2_RESP
		#IFDEF TOP
			Endif
		#ENDIF	
		@li,104 PSAY TRB_INSTR
		@li,126 PSAY TRB_REVINS
		@li,138 PSAY TRB_TIPQM2
		@li,163 PSAY TRB_DEPQM2
		@li,191 PSAY TRB_RESQM2
	
		li++

	EndIf
	
	#IFDEF TOP
		If TcSrvType() != "AS/400"
			dbSelectArea("TRB")	
		Else
	#ENDIF
			dbSelectArea("QMS")
	#IFDEF TOP
		Endif
	#ENDIF	 
	dbSkip()
	
EndDo

Roda( cbCont, cbTxt, ctamanho )

Set Device To Screen
If File(cIndex+OrdBagExt())
	Set Filter To
	RetIndex("QMS")
	dbClearInd()
	FErase(cIndex+OrdBagExt())
	dbCloseArea()
Else	
	dbSelectArea("TRB")
	dbCloseArea()
	dbSelectArea("QMS")
	dbSetOrder(1)
EndIf

If aReturn[5] = 1
	Set Printer TO
	dbCommitall()
	ourspool(wnrel)
End

MS_FLUSH()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AjustaSX1 ³ Autor ³ Robson Ribeiro        ³ Data ³ 16.05.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta pergunte o de Confirmacao Metrologica por Escala    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AjustaSX1()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QMTR100                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX1()

Local aArea := GetArea() 
Local nTamDepto := TamSX3("QAD_CUSTO")[1]
Local nTamSX1 := Len(SX1->X1_GRUPO)

SX1->(dbSetOrder(1))

If SX1->(MsSeek(PADR("QMR100",nTamSX1)+"05"))
    If SX1->X1_TAMANHO <> nTamDepto
		RecLock("SX1",.F.)
		Replace SX1->X1_TAMANHO With nTamDepto  
		MsUnLock()
	EndIf
EndIf

If SX1->(MsSeek(PADR("QMR100",nTamSX1)+"06"))
    If SX1->X1_TAMANHO <> nTamDepto
		RecLock("SX1",.F.)
		Replace SX1->X1_TAMANHO With nTamDepto  
		MsUnLock()
	EndIf
EndIf

If SX1->(MsSeek(PADR("QMR100",nTamSX1)+"08"))
    If SX1->X1_TAMANHO <> nTamDepto
		RecLock("SX1",.F.)
		Replace SX1->X1_TAMANHO With nTamDepto  
		MsUnLock()
	EndIf
EndIf   

If SX1->(MsSeek(PADR("QMR100",nTamSX1)+"09"))
    If SX1->X1_TAMANHO <> nTamDepto
		RecLock("SX1",.F.)
		Replace SX1->X1_TAMANHO With nTamDepto  
		MsUnLock()
	EndIf
EndIf

RestArea(aArea)

Return()