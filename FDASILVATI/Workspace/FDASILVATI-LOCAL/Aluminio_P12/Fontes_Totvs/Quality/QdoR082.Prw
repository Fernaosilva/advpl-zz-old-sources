#INCLUDE  "QDOR082.CH"
#INCLUDE  "PROTHEUS.CH"
#INCLUDE  "Protheus.CH"
#INCLUDE  "Report.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QDOR082   ºAutor  ³Leandro Sabino      º Data ³  27/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Impressao de listagem para Registro de Treinamento         º±±
±±º          ³ (Versao Relatorio Personalizavel)                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                            
Function QDOR082(lTreina)
Local oReport
Private cFilFunc := xFilial("QAC")

AjustaSXB()
AjustaSx1()

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ mv_par01	// Codigo Treinamento de                               ³
	//³ mv_par02	// Codigo Treinamento ate                              ³
	//³ mv_par03	// Ano de                                              ³
	//³ mv_par04	// Ano ate                                             ³
	//³ mv_par05	// De  Documento                                       ³
	//³ mv_par06	// Revisao                                             ³
	//³ mv_par07	// Ate Documento                                       ³
	//³ mv_par08	// Revisao                                             ³
	//³ mv_par09 	// Quebra por Departamento 							   ³
	//³ mv_par10 	// Mostrar Inativos		 							   	  	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte("QDR082",.F.) 
    oReport := ReportDef(lTreina)
    oReport:PrintDialog()
Else
    QDOR082R3()	// Executa versão anterior do fonte
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ReportDef()   ³ Autor ³ Leandro Sabino   ³ Data ³ 13/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Montar a secao				                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportDef()				                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QDOR020                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef(lTreina)
Local cTitulo := OemToAnsi(STR0001) // "REGISTRO DE TREINAMENTO"
Local cDesc1  := OemToAnsi(STR0002) // "Este programa ira imprimir o registro de presenca a ser "
Local cDesc2  := OemToAnsi(STR0003) // "utilizado durante o treinamento, controlando a presenca "
Local cDesc3  := OemToAnsi(STR0004) // "dos participantes e instrutores."
Local oSection1 
Local oSection2 
Local oSection3      
Local nz	  := 0



DEFINE REPORT oReport NAME "QDOR082" TITLE cTitulo PARAMETER "QDR082" ACTION {|oReport| PrintReport(oReport,lTreina)} DESCRIPTION (cDesc1+cDesc2+cDesc3)
oReport:SetPortrait()


DEFINE SECTION oSection1 OF oReport TABLES "QDA" TITLE OemToAnsi(STR0023)
DEFINE CELL NAME "cTrein" OF oSection1 ALIAS "QDA" TITLE OemToAnsi(STR0008)  SIZE 20 BLOCK {||QDA->QDA_NUMERO+"/"+QDA->QDA_ANO }// "TREINAMENTO:"
DEFINE CELL NAME "cDoc"   OF oSection1 ALIAS "QDA" TITLE OemToAnsi(STR0009)  SIZE 20 BLOCK {||QDA->QDA_DOCTO } //Documento
DEFINE CELL NAME "cRev"   OF oSection1 ALIAS "QDA" TITLE OemToAnsi(STR0010)  SIZE 15 BLOCK {||QDA->QDA_RV}//Revisao

DEFINE SECTION oSection2 OF oSection1 TABLES "QD8" TITLE OemToAnsi(STR0018)
DEFINE CELL NAME "cTreinando" OF oSection2 ALIAS "  " TITLE OemToAnsi(STR0018) SIZE 40
DEFINE CELL NAME "cCargo"     OF oSection2 ALIAS "  " TITLE OemToAnsi(STR0019) SIZE 30
DEFINE CELL NAME "cDepto"     OF oSection2 ALIAS "  " TITLE OemToAnsi(STR0020) SIZE 40
DEFINE CELL NAME "cVisto"     OF oSection2 ALIAS "  " TITLE OemToAnsi(STR0021) SIZE 20

DEFINE SECTION oSection3 OF oSection2 TABLES "QDA" TITLE OemToAnsi(STR0022)
DEFINE CELL NAME "cTreinando" OF oSection3 ALIAS "  " TITLE OemToAnsi(STR0022) SIZE 90 //"Instrutor"
DEFINE CELL NAME "cCargo"     OF oSection3 ALIAS "  " TITLE OemToAnsi(STR0021) SIZE 12 //"Visto"

Return oReport

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PrintReport   ³ Autor ³ Leandro Sabino   ³ Data ³ 27/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Imprimir os campos do relatorio                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PrintReport(ExpO1)  	     	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oPrint                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QDOR020                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                  
Static Function PrintReport(oReport,lTreina) 
Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(1):Section(1)
Local oSection3 := oReport:Section(1):Section(1):Section(1)

Local cTreinamento := ""
Local cDepto	:= ""
Local cDoc      := ""
Local cAnoNum	:= ""
Local cORDER    := ""
Local lAchouQda := .T.
Local lList		:= .F.
Local nz		:= 0
Local cAlias	:= "QD8"
Local lAtivo	:= .T.
Local nContLin := 1


dbSelectArea("QDH")
dbSetOrder(1)

dbSelectArea("QDA")
dbSetOrder(1)

dbSelectArea("QD8")
dbSetOrder(1)

#IFDEF TOP

	MakeSqlExpr(oReport:uParam)
	
	If TcSrvType() <> "AS/400"		
	
		oSection2:BeginQuery()
		
		If	Upper(TcGetDb()) $ 'ORACLE'                          
		  	 cORDER += "%1,2,3,4,5,6,7%"
		Else
			 cORDER += "%QD8_FILIAL,QD8_ANO,QD8_NUMERO,QD8_FILMAT,QD8_DEPTO,QD8_CARGO,QD8_MAT%"
	   	Endif
	
		cAlias := GetNextAlias()
		
		BeginSQL Alias cAlias
		
			SELECT QD8.QD8_FILIAL,QD8.QD8_ANO,QD8.QD8_NUMERO,QD8.QD8_FILMAT,QD8.QD8_DEPTO,QD8.QD8_CARGO,QD8.QD8_MAT,QD8.QD8_SELECA
			
			FROM %table:QD8% QD8
				
			WHERE	QD8_FILIAL = %xFilial:QD8% And 	
				    QD8_NUMERO >= %Exp:mv_par01% And QD8_NUMERO <= %Exp:mv_par02% And
				    QD8_ANO >= %Exp:mv_par03% And QD8_ANO <= %Exp:mv_par04% and 
		 		    QD8.%notDel%
			 		    
			ORDER BY %Exp:cOrder%
				
	    EndSql
    
		oSection2:EndQuery()
	Endif
	
#ELSE
 
	MakeAdvplExpr(oReport:uParam)

	cFiltro := 'QD8->QD8_FILIAL="'+xFilial("QD8")+'" .And. '	
	cFiltro += 'QD8->QD8_NUMERO >= "' + mv_par01 + '" .And. QD8->QD8_NUMERO <= "' + mv_par02 + '" .And. '
	cFiltro += 'QD8->QD8_ANO >= "' + mv_par03 + '" .And. QD8->QD8_ANO <= "' + mv_par04+'"'      
	
	oSection2:SetFilter(cFiltro)

	dbGotop()

#ENDIF                         

While !oReport:Cancel() .And. (cAlias)->(!Eof())
 
	If 	!lTreina 
		If QDA->(DbSeek(xFilial("QD8")+(cAlias)->QD8_ANO+(cAlias)->QD8_NUMERO))
			If QDA->QDA_DOCTO >= mv_par05 .And. QDA->QDA_DOCTO <= mv_par07 .And. QDA->QDA_RV >= mv_par06 .And.QDA->QDA_RV <= mv_par08
				lAchouQda := .T.

				If !Empty(AllTrim(oReport:Section(1):GetAdvplExp("QDA")))
					If !QDA->(&(oReport:Section(1):GetAdvplExp("QDA")))
						lAchouQda := .F.
					Endif
				Endif
			Else
				lAchouQda := .F.
			Endif
		Else
			lAchouQda := .F.
		Endif
	Endif

   	If (cAlias)->QD8_SELECA == "S" .And. lAchouQda
      	lList := .T.
        
        If cTreinamento <> QDA->QDA_NUMERO 
	   		cDepto:= (cAlias)->QD8_DEPTO
	        cTreinamento := QDA->QDA_NUMERO
	   		QDO082Cabec(oReport)
      	Else
   		If 	cDepto <> (cAlias)->QD8_DEPTO .And. mv_par09 == 1 
	   		cDepto:= (cAlias)->QD8_DEPTO
		   	QDO082Cabec(oReport)
		Endif
   		
      	Endif
       
   		If FWModeAccess("QAC")=="E"  //!Empty(xFilial("QAC"))
			cFilFunc:= (cAlias)->QD8_FILMAT
		EndIf           
        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inserindo linha em branco para melhorar³
		//³  a visualização da assinatura          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oSection2:Cell("cTreinando"):SetValue(Space(1))
		oSection2:Cell("cCargo"):SetValue(Space(1))
		oSection2:Cell("cDepto"):SetValue(Space(1))
		oSection2:Cell("cVisto"):SetValue(Space(1))
		
		oSection2:PrintLine()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprimindo dados do treinando          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If nContLin = 1 
			nContLin ++
		oReport:SkipLine(3)
		EndIF
		
		
      	If QAA->(dbSeek((cAlias)->QD8_FILMAT+(cAlias)->QD8_MAT)) .And. ;
      			 (Empty(QAA->QAA_INICIO) .Or. Dtos(QAA->QAA_INICIO) <= Dtos(dDataBase))
   
	       If lAtivo := mv_par10 == 2 .Or. ( (Empty(QAA->QAA_FIM) .And. QAA->QAA_STATUS <> '2') .Or. ;
					 	 (! Empty(QAA->QAA_FIM) .And. QAA->QAA_FIM >= dDataBase) )		
					oReport:SkipLine(1) 			
					oSection2:Cell("cTreinando"):SetValue({||Substr(QA_nUsr((cAlias)->QD8_FILMAT,(cAlias)->QD8_MAT,.t.),1,30)})
					oSection2:Cell("cCargo"):SetValue({||Substr(QA_NFUNC((cAlias)->QD8_CARGO,.T.,cFilFunc),1,20)})
					oSection2:Cell("cDepto"):SetValue({||Substr(QA_nDept((cAlias)->QD8_DEPTO,.t.,(cAlias)->QD8_FILMAT),1,25)})
					oSection2:Cell("cVisto"):SetValue({||Replicate( "_", 150 )})
				
					oSection2:PrintLine()  	 
			EndIf   

		EndIf

	EndIf
	
	cAnoNum := (cAlias)->QD8_ANO+(cAlias)->QD8_NUMERO
   	(cAlias)->(DbSkip())
   	
	   	If cAnoNum # (cAlias)->QD8_ANO+(cAlias)->QD8_NUMERO
			If lList
			   	If !Empty(QDA->QDA_MAT1) .Or. !Empty(QDA->QDA_MAT2) .Or. !Empty(QDA->QDA_MAT3)
				   	For nZ:= 1 To 3
	            		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Inserindo linha em branco para melhorar³
						//³  a visualização da assinatura          ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			            IF lAtivo
				            If nZ==1 
				            	IF lAtivo 
									oReport:SkipLine(2)
								EndIF	
								oSection3:Finish()
								oSection3:Init()           
		   						oSection3:CELL("cTreinando"):SetValue(SPACE(1))
								oSection3:CELL("cCargo"):SetValue(SPACE(1))
								oSection3:PrintLine()						
							Endif	
						EndIF
						IF !Empty(&("QDA->QDA_MAT"+Str(nZ,1)))	
							IF lAtivo	
								oReport:SkipLine(2)
							EndIF	
	   						oSection3:CELL("cTreinando"):SetValue(QA_nUsr(&("QDA->QDA_FILF"+Str(nZ,1)),&("QDA->QDA_MAT"+Str(nZ,1))))
							oSection3:CELL("cCargo"):SetValue(Replicate("_",35))
							oSection3:PrintLine()
						 Endif
				   	Next nZ			      	
			   	EndIf
			EndIf
			lList := .F.	
		Endif
EndDo

oSection1:Finish()
oSection2:Finish()
oSection3:Finish()

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QDO082Cabec ºAutor  ³Leandro Sabino    º Data ³  27/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Imprimir as secoes 01 e 02 do relatorio de acordo com o    º±±
±±º          ³ parametro mv_par09					                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QDOR082                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                            
Function QDO082Cabec(oReport)
Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(1):Section(1)
	   		
oSection1:SetPageBreak(.T.) 
oSection1:Finish()
oSection1:Init()
oSection1:PrintLine()
oReport:SkipLine(1)	
       		 	    
If QDH->(DbSeek(xFilial("QDH")+QDA->QDA_DOCTO+QDA->QDA_RV))
  	oReport:SkipLine(1) 
	oReport:ThinLine()
   	If Len(AllTrim(QDH->QDH_TITULO)) > 70
 		oReport:PrintText(Substr(AllTrim(QDH->QDH_TITULO),1,50),oReport:Row(),075) 
		oReport:SkipLine(1)	
		oReport:PrintText(Substr(AllTrim(QDH->QDH_TITULO),51,50),oReport:Row(),075) 
		oReport:SkipLine(1)	
   	Else
		oReport:PrintText(AllTrim(QDH->QDH_TITULO),oReport:Row(),075) 
		oReport:SkipLine(1)	
   	EndIf
Endif

oReport:ThinLine()
oReport:SkipLine(1)	
        
oReport:PrintText(OemToAnsi(STR0011)+Space(1)+QDA->QDA_LOCAL,oReport:Row(),025)  // "LOCAL:"
oReport:SkipLine(1)	
            
oReport:PrintText( OemToAnsi(STR0012)+Space(1)+DtoC(QDA->QDA_DTINIC)+" "+(Substr(QDA->QDA_HORAI,1,2)+":"+Substr(QDA->QDA_HORAI,3,2))+" "+OemToAnsi(STR0013)+" "+DTOC(QDA->QDA_DTFIM)+" "+(Substr(QDA->QDA_HORAF,1,2)+":"+Substr(QDA->QDA_HORAF,3,2)),oReport:Row(),025) // Periodo de
oReport:SkipLine(1)	

If !Empty(QDA->QDA_OBS)
	If Len(AllTrim(QDA->QDA_OBS)) > 65
		oReport:PrintText(OemToAnsi(STR0017)+Space(1)+Substr(AllTrim(QDA->QDA_OBS),1,65),oReport:Row(),025) // "OBSERVACAO:"
		oReport:SkipLine(1)	

		oReport:PrintText(Substr(AllTrim(QDA->QDA_OBS),66,65),oReport:Row(),025) 
		oReport:SkipLine(1)	

		If Len(AllTrim(QDA->QDA_OBS)) > 130				
			oReport:PrintText(Substr(AllTrim(QDA->QDA_OBS),131,65),oReport:Row(),025) 
			oReport:SkipLine(1)	
		EndIf
	Else
        oReport:PrintText(OemToAnsi(STR0017)+Space(1)+QDA->QDA_OBS,oReport:Row(),025)// "OBSERVACAO:" 
		oReport:SkipLine(1)	
	EndIf
Endif	

oSection2:Finish()
oSection2:Init()

Return ()
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ QDOR082R3  ³ Autor ³Wagner Mobile Costa    ³ Data ³ 20/03/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Impressao de listagem para Registro de Treinamento           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QDOR082()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaQdo                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function QDOR082R3()

Local cTitulo := OemToAnsi(STR0001) // "REGISTRO DE TREINAMENTO"
Local cDesc1  := OemToAnsi(STR0002) // "Este programa ira imprimir o registro de presenca a ser "
Local cDesc2  := OemToAnsi(STR0003) // "utilizado durante o treinamento, controlando a presenca "
Local cDesc3  := OemToAnsi(STR0004) // "dos participantes e instrutores."
Local cString := "QD8"
Local wnrel   := "QDOR082"
Local Tamanho := "P"      

Private cPerg := "QDR082"
Private aReturn := {OemToAnsi(STR0005),1,OemToAnsi(STR0006),2,2,1,"",1} // "Zebrado" ### "Administracao"
Private nLastKey:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	// Codigo Treinamento de                               ³
//³ mv_par02	// Codigo Treinamento ate                              ³
//³ mv_par03	// Ano de                                              ³
//³ mv_par04	// Ano ate                                             ³
//³ mv_par05	// De  Documento                                       ³
//³ mv_par06	// Revisao                                             ³
//³ mv_par07	// Ate Documento                                       ³
//³ mv_par08	// Revisao                                             ³
//³ mv_par09 	// Quebra por Departamento 							   ³
//³ mv_par10 	// Mostrar Inativos		 							   	  	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If ! Pergunte(cPerg,.T.)
	Return
Endif

wnrel := SetPrint(cString,wnrel,cPerg,ctitulo,cDesc1,cDesc2,cDesc3,.f.,,,Tamanho)

If nLastKey == 27
	Return
EndIf

SetDefault( aReturn, cString )

If nLastKey == 27
	Return
EndIf


RptStatus( { |lEnd| A080IDetRg( @lEnd, ctitulo, wnRel, tamanho, mv_par09 = 1,;
			"QD8_FILIAL='"+xFilial("QD8")+"' .And. QD8_NUMERO >= '" + mv_par01 + "' .And. " +;
			"QD8_NUMERO <= '" + mv_par02 + "' .And. " +;
			"QD8_ANO >= '" + mv_par03 + "' .And. " +;
			"QD8_ANO <= '" + mv_par04 + "'",;
			{ || 	QDA->QDA_DOCTO >= mv_par05 .And.;
					QDA->QDA_DOCTO <= mv_par07 .And.;
					QDA->QDA_RV >= mv_par06 .And.;
					QDA->QDA_RV <= mv_par08 } ) }, ctitulo )
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ A080IDetRg ³ Autor ³ Newton R. Ghiraldelli ³ Data ³ 10/08/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Envia para funcao que faz a impressao do relatorio.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A080IDetRg(ExpL1,ExpC1,ExpC2,ExpC3)                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 - Cancela Relatorio                                    ³±±
±±³          ³ ExpC1 - Titulo do Relatorio                                  ³±±
±±³          ³ ExpC2 - Nome do Relatorio                                    ³±±
±±³          ³ ExpC3 - Tamanho do Relatorio                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QDOA080                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A080IDetRg(lEnd,cTitulo,wnRel,tamanho, lQuebraCC, cFiltro, bFilQda)

Local cCabec1	:= ""
Local cCabec2	:= ""
Local cbtxt		:= Space(10)
Local cbcont	:= 0
Local nz		:= 0
Local lList		:= .f.
Local cDepto	:= ""
Local cFilFunc	:= xFilial("QAC")
Local cAnoNum	:= ""
Local lAchouQda := .T.
Local cQuery	:= ""
Local cIndex	
Local aARea		:=GetARea()
Local lAtivo  := .T.

DEFAULT cFiltro	:= "QD8_FILIAL = '"+QDA->QDA_FILIAL+"' .AND. QD8_ANO ='"+QDA->QDA_ANO+"' .AND. QD8_NUMERO = '"+QDA->QDA_NUMERO+"'"

QDH->(DbSetOrder(1))
#IFDEF TOP
	If TcSrvType() <> "AS/400"		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Retirada do "." para compabilidade com linguagem SQL³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While  AT(".",cFiltro) <> 0 
		 	cFiltro:=STUFF(cFiltro,At(".",cFiltro),1,"")
		Enddo           

		cQuery :="SELECT QD8_FILIAL,QD8_ANO,QD8_NUMERO,QD8_FILMAT,QD8_DEPTO,QD8_CARGO,QD8_MAT,QD8_SELECA "
		cQuery +="FROM " + RetSqlName("QD8")+" QD8 "
		cQuery +="WHERE " 		       		         
		cQuery += cFiltro +" AND "
		cQuery +=" QD8.D_E_L_E_T_ <> '*' " 

		If Upper(TcGetDb()) $ "ORACLE.INFORMIX"
			cQuery += " ORDER BY 1,2,3,4,5,6,7"
		Else
			cQuery += " ORDER BY " + SqlOrder("QD8_FILIAL+QD8_ANO+QD8_NUMERO+QD8_FILMAT+QD8_DEPTO+QD8_CARGO+QD8_MAT")
		Endif
		
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TMPQD8",.T.,.T.)
		cAliasQry:="TMPQD8"
	Else		
#ENDIF	
		cIndex := CriaTrab(Nil,.F.)
		cQuery :=  cFiltro
		IndRegua("QD8",cIndex,QD8->(IndexKey()),,cQuery) 
		cAliasQry:="QD8"
#IFDEF TOP		
	Endif
#ENDIF                         

SetRegua(0)

Li    := 80
m_pag := 1

While (cAliasQry)->(!Eof())
   	IncRegua()
   	
	If bFilQda <> Nil .And. (cAliasQry)->QD8_SELECA == "S"
   		If 	QDA->(DbSeek(xFilial("QD8")+(cAliasQry)->QD8_ANO+;
   			(cAliasQry)->QD8_NUMERO)) .And. Eval(bFilQda)
			lAchouQda := .T.
		Else
			lAchouQda := .F.
		Endif
	Endif
	
   	If (cAliasQry)->QD8_SELECA == "S" .And. lAchouQda
      	lList := .t.
      	If lEnd
         	Li++
         	@ PROW()+1,001 PSAY OemToAnsi(STR0007) // "CANCELADO PELO OPERADOR"
         	Exit
      	EndIf
      	If Li > 58 .Or. (lQuebraCC .And. cDepto <> (cAliasQry)->QD8_DEPTO)
         	Cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho)
         	@ Li,000 PSay OemToAnsi(STR0008)+" "+QDA->QDA_NUMERO+"/"+QDA->QDA_ANO // "TREINAMENTO:"
         	@ Li,024 PSay OemToAnsi(STR0009)+" "+QDA->QDA_DOCTO+" "+OemToAnsi(STR0010)+" "+QDA->QDA_RV // "DOCUMENTO:" ### "REVISAO:"
         	Li++
			If QDH->(DbSeek(xFilial("QDH")+QDA->QDA_DOCTO+QDA->QDA_RV))
            	If Len(AllTrim(QDH->QDH_TITULO)) > 70
               		@ Li,000 PSay __PrtCenter(Substr(AllTrim(QDH->QDH_TITULO),1,50))
               		Li++
               		@ Li,000 PSay __PrtCenter(Substr(AllTrim(QDH->QDH_TITULO),51,50))
            	Else
					@ Li,000 PSay __PrtCenter(AllTrim(QDH->QDH_TITULO))
            	EndIf
            	Li++
         	EndIf
         	@ Li,000 PSay OemToAnsi(STR0011)+Space(1)+QDA->QDA_LOCAL // "LOCAL:"
         	Li++
         	@ Li,000 PSay OemToAnsi(STR0012)+Space(1)+DtoC(QDA->QDA_DTINIC)+" "+(Substr(QDA->QDA_HORAI,1,2)+":"+Substr(QDA->QDA_HORAI,3,2))+" "+OemToAnsi(STR0013)+" "+DTOC(QDA->QDA_DTFIM)+" "+(Substr(QDA->QDA_HORAF,1,2)+":"+Substr(QDA->QDA_HORAF,3,2)) // "PERIODO DE:" ### "A"
      		Li++
         	If !Empty(QDA->QDA_OBS)
	      		Li++
				If Len(AllTrim(QDA->QDA_OBS)) > 65
		      		@ Li,000 PSay OemToAnsi(STR0017)+Space(1)+Substr(AllTrim(QDA->QDA_OBS),1,65) // "OBSERVACAO:"
		      		Li++
		      		@ Li,012 PSay Substr(AllTrim(QDA->QDA_OBS),66,65)
					If Len(AllTrim(QDA->QDA_OBS)) > 130				
						Li++
			      		@ Li,012 PSay Substr(AllTrim(QDA->QDA_OBS),131,65)
					EndIf
				Else
		      		@ Li,000 PSay OemToAnsi(STR0017)+Space(1)+QDA->QDA_OBS // "OBSERVACAO:"
				EndIf
	      		Li++
			EndIf
      		Li++
			@ Li,000 PSay __PrtFatLine()
         	Li++
         	@ Li,000 Psay OemToAnsi(STR0014) // "TREINANDO                      FUNCAO               DEPARTAMENTO          VISTO"
         	Li++
			@ Li,000 PSay __PrtFatLine()
         	Li+=2
      	Endif
      	//Verifica se imprime os Usuarios inativos
       
      	
      	If QAA->(dbSeek((cAliasQry)->QD8_FILMAT+(cAliasQry)->QD8_MAT)) .And.;
				 (Empty(QAA->QAA_INICIO) .Or. Dtos(QAA->QAA_INICIO) <= Dtos(dDataBase))
		If	lAtivo :=  mv_par10 == 2 .Or. ((Empty(QAA->QAA_FIM) .And. QAA->QAA_STATUS <> '2') .Or. ;
				 	 (! Empty(QAA->QAA_FIM) .And. QAA->QAA_FIM >= dDataBase))
					 	 
		      	@ Li,000 PSay Substr(QA_nUsr((cAliasQry)->QD8_FILMAT,(cAliasQry)->QD8_MAT,.t.),1,27)
				If FWModeAccess("QAC")=="E"  //!Empty(xFilial("QAC"))
					cFilFunc:= QD8->QD8_FILMAT
				EndIf
		     	@ Li,028 PSay Substr(QA_NFUNC((cAliasQry)->QD8_CARGO,.T.,cFilFunc),1,18)
		      	@ Li,047 PSay Substr(QA_nDept((cAliasQry)->QD8_DEPTO,.t.,(cAliasQry)->QD8_FILMAT),1,24)
		      	@ Li,072 PSay Replicate( "_", 7)
		      	Li+=2
			   	cDepto:= (cAliasQry)->QD8_DEPTO 
		   	
		 EndIf	 
		EndIF  	
   	EndIf
   	cAnoNum := (cAliasQry)->QD8_ANO+(cAliasQry)->QD8_NUMERO
   	(cAliasQry)->(DbSkip())
   	
   	If cAnoNum # (cAliasQry)->QD8_ANO+(cAliasQry)->QD8_NUMERO
		If lList
		   	Li++
		   	If !Empty(QDA->QDA_MAT1) .Or. !Empty(QDA->QDA_MAT2) .Or. !Empty(QDA->QDA_MAT3)
			   	For nZ:= 1 To 3
			      	IF Li+3 > 58
			         	Cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho)
			         	@ Li,000 PSay OemToAnsi(STR0008)+" "+QDA->QDA_NUMERO+"/"+QDA->QDA_ANO // "TREINAMENTO:"
			         	@ Li,024 PSay OemToAnsi(STR0009)+" "+QDA->QDA_DOCTO+" "+OemToAnsi(STR0010)+" "+QDA->QDA_RV // "DOCUMENTO:" ### "REVISAO:"
			         	Li++
						If QDH->(DbSeek(xFilial("QDH")+QDA->QDA_DOCTO+QDA->QDA_RV))
			            	If Len(AllTrim(QDH->QDH_TITULO)) > 70
			               		@ Li,024 PSay Substr(AllTrim(QDH->QDH_TITULO),1,50)
			               		Li++
			               		@ Li,014 PSay Substr(AllTrim(QDH->QDH_TITULO),51,50)
			            	Else
								@ Li,014 PSay AllTrim(QDH->QDH_TITULO)
			            	EndIf
			            	Li++
			         	EndIf
			         	@ Li,000 PSay OemToAnsi(STR0011)+Space(1)+QDA->QDA_LOCAL // "LOCAL:"
			         	Li++
			         	@ Li,000 PSay OemToAnsi(STR0012)+Space(1)+DtoC(QDA->QDA_DTINIC)+" "+(Substr(QDA->QDA_HORAI,1,2)+":"+Substr(QDA->QDA_HORAI,3,2))+" "+OemToAnsi(STR0013)+" "+DTOC(QDA->QDA_DTFIM)+" "+(Substr(QDA->QDA_HORAF,1,2)+":"+Substr(QDA->QDA_HORAF,3,2)) // "PERIODO DE:" ### "A"
				      	Li++
			         	If !Empty(QDA->QDA_OBS)
				      		Li++
							If Len(AllTrim(QDA->QDA_OBS)) > 65
					      		@ Li,000 PSay OemToAnsi(STR0017)+Space(1)+Substr(AllTrim(QDA->QDA_OBS),1,65) // "OBSERVACAO:"
					      		Li++
					      		@ Li,012 PSay Substr(AllTrim(QDA->QDA_OBS),66,65)
								If Len(AllTrim(QDA->QDA_OBS)) > 130				
									Li++
						      		@ Li,012 PSay Substr(AllTrim(QDA->QDA_OBS),131,65)
								EndIf
							Else
					      		@ Li,000 PSay OemToAnsi(STR0017)+Space(1)+QDA->QDA_OBS // "OBSERVACAO:"
							EndIf
				      		Li++
						EndIf
			         	Li++
						@ Li,000 PSay __PrtFatLine()  
			         	Li+=2
			         	IF nZ > 1                         
						    @ Li,000 PSay OemToAnsi(STR0015) // "INSTRUTORES                                                              VISTO"
						    Li++
						    @ Li,000 PSay __PrtThinLine()  
						    Li+=2					   	
						Endif							    
	             	Endif
					If nZ==1 
                        IF Li+3 > 58
                        	Loop
                        Endif
						@ Li,000 PSay OemToAnsi(STR0015) // "INSTRUTORES                                                              VISTO"
					   	Li++  
					   	@ Li,000 PSay __PrtThinLine()  
					   	Li+=2					   	
			      	Endif
			      	IF !Empty(&("QDA->QDA_MAT"+Str(nZ,1)))
				      	@ Li,000 PSay Substr(QA_nUsr(&("QDA->QDA_FILF"+Str(nZ,1)),&("QDA->QDA_MAT"+Str(nZ,1)),.T.),1,30)
				      	@ Li,068 PSay Replicate("_",12)
				      	Li+=2				      	
					Endif   	
			   	Next nZ			      	
		   	EndIf
		EndIf
		lList := .F.
		Li++
	   	Roda( cbcont, cbtxt, "P" )
		Li    := 80
	Endif
EndDo

Set Device To Screen

If aReturn[5] = 1
   Set Printer To
   DbCommitAll()
   Ourspool( wnrel )
Endif            

#IFDEF TOP
	If TcSrvType() <> "AS/400"		
		(cAliasQry)->(DbCLOSEAREA())										
	Else
#ENDIF	
		RetIndex("QD8")
		QD8->(DbClearFilter())
		cIndex += OrDbagExt()
		fErase(cIndex) 
#IFDEF TOP		
	Endif
#ENDIF                         
RestARea(aArea)	   									

MS_FLUSH()

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSx1 ºAutor  ³Leandro Sabino      º Data ³  18/09/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inclusao de F3 									          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QDOR081                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSx1()
                                                                                                   
Local aArea := GetArea()
dbSelectArea("SX1")
dbSetOrder(1)

If (SX1->(DbSeek("QDR082    "+"01")))
	If Alltrim(SX1->X1_F3) <> "QDA   "
		RecLock("SX1",.F.)
		Replace SX1->X1_F3 With "QDA   "
		MsUnlock()
	Endif	
Endif

If (SX1->(DbSeek("QDR082    "+"02")) )
	If Alltrim(SX1->X1_F3) <> "QDA   "
	     RecLock("SX1",.F.)
		 Replace SX1->X1_F3 With "QDA   "
		 MsUnlock()        
	Endif		 
Endif

If (SX1->(DbSeek("QDR082    "+"06")))
	If Alltrim(Upper(SX1->X1_PERGUNT)) <> "DE REVISAO ?"
	     RecLock("SX1",.F.)
		 SX1->X1_PERGUNT := "De Revisao ?"
		 MsUnlock()        
	Endif		 
Endif

If (SX1->(DbSeek("QDR082    "+"08")))
	If Alltrim(Upper(SX1->X1_PERGUNT)) <> "ATE REVISAO ?"
	     RecLock("SX1",.F.)
		 SX1->X1_PERGUNT := "Ate Revisao ?"
		 MsUnlock()        
	Endif		 
Endif


// Mostra Usuarios Inativos
PutSx1( "QDR082    ", "10","Mostra Inativos ?","¿Mostrar Inactivos ?","Show Inactive ?","mv_cha",;
		"N",1,,1,"C","","","","","MV_PAR10","1-Não","1-No","1-No","","2-Sim","2-Sí","2-Yes",;
		"","","","","","","","","",)

RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AJUSTASXB º Autor ³Leandro Sabino		 º Data ³ 18/09/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Refaz o SXB se o mesmo tiver sem a referencia em sua chama-º±±
±±º          ³ da                                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QDOR081 e QDOR082                                          º±±                   '
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSXB()
Local aArea := GetArea()
Local aPesq := {}
Local nI    := 0

dbSelectArea("SXB")
dbSetOrder(1)

If !(SXB->(DbSeek("QDA   ")))

	Aadd(aPesq,{"QDA   ", "1", "01", "DB", "Consulta"           ,"Consulta"              ,"Consulta"               ,"QDA" })
	Aadd(aPesq,{"QDA   ", "2", "01", "02", "Cod Doc + Revisao"   ,"Documento + Num.Revi" ,"Documento Cd. + Revis"  ," "   })
	Aadd(aPesq,{"QDA   ", "4", "01", "01", "Cod Treina"          ,"Capacit"              ,"Training Cd."           ,"QDA_NUMERO" })
	Aadd(aPesq,{"QDA   ", "4", "01", "02", "Cod Doc"             ,"Documento"            ,"Document Cd. "          ,"QDA_DOCTO"  })
	Aadd(aPesq,{"QDA   ", "4", "01", "03", "Revisao"             ,"Num.Revision "        ,"Revision"               ,"QDA_RV"     })
	Aadd(aPesq,{"QDA   ", "5", "01", " ", " "   ," "   ," "  ,"QDA->QDA_NUMERO"  })
		
	For nI := 1 To Len(aPesq)
		RecLock("SXB",.T.)
		SXB->XB_ALIAS	:= aPesq[nI,1]
		SXB->XB_TIPO 	:= aPesq[nI,2]
		SXB->XB_SEQ    	:= aPesq[nI,3]
		SXB->XB_COLUNA  := aPesq[nI,4]
		SXB->XB_DESCRI	:= aPesq[nI,5]
		SXB->XB_DESCSPA	:= aPesq[nI,6]
		SXB->XB_DESCENG := aPesq[nI,7]
		SXB->XB_CONTEM	:= aPesq[nI,8]
		MsUnlock()
	Next
EndIf

If !(SXB->(DbSeek("QDA   20201")))

	Aadd(aPesq,{"QDA   ", "2", "02", "01", "Ano Treina + Cod Tre"   ,"Ano de Capac + Capac" ,"Training Yr. + Train"  ," "   })
	Aadd(aPesq,{"QDA   ", "4", "02", "01", "Cod Treina"          ,"Capacit"              ,"Training Cd."           ,"QDA_NUMERO" })
	Aadd(aPesq,{"QDA   ", "4", "02", "02", "Cod Doc"             ,"Documento"            ,"Document Cd. "          ,"QDA_DOCTO"  })
	Aadd(aPesq,{"QDA   ", "4", "02", "03", "Revisao"             ,"Num.Revision "        ,"Revision"               ,"QDA_RV"     })
		
	For nI := 1 To Len(aPesq)
		RecLock("SXB",.T.)
		SXB->XB_ALIAS	:= aPesq[nI,1]
		SXB->XB_TIPO 	:= aPesq[nI,2]
		SXB->XB_SEQ    	:= aPesq[nI,3]
		SXB->XB_COLUNA  := aPesq[nI,4]
		SXB->XB_DESCRI	:= aPesq[nI,5]
		SXB->XB_DESCSPA	:= aPesq[nI,6]
		SXB->XB_DESCENG := aPesq[nI,7]
		SXB->XB_CONTEM	:= aPesq[nI,8]
		MsUnlock()
	Next
EndIf

RestArea(aArea)

Return Nil
