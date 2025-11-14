#INCLUDE "QIER180.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH"

#DEFINE ESPACO_DISPONIVEL 30

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QIER180   ºAutor  ³Telso Carneiro      º Data ³  19/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Referˆncia Cruzada : NÆo Conformidade X Fornecedor 	      º±±
±±º          ³ (Versao Relatorio Personalizavel)                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QIER180()
Local oReport	

If FindFunction("TRepInUse") .And. TRepInUse()
	Pergunte("QER180",.F.)
	oReport := ReportDef()
	oReport:PrintDialog()		
Else
	Return QIER180R3()	// Executa versão anterior do fonte
Endif               
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a Integridade dos dados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QEK")
Set Filter to
RetIndex("QEK")
dbSetOrder(1)

Return     

Static Function ReportDef()
Local wnrel	   	:= "QIER180"                                        	
Local cDesc1   	:= OemToAnSi(STR0001)	//"Ser„o relacionadas as Nao Conformidades associadas a cada Fornecedor."
Local cTitulo  	:= OemToAnSi(STR0002)	//"Referencia Cruzada : NC x Fornecedor"
Local cPerg  	:= "QER180"
Local oReport
Local oSection1		 
Local oBreak1 
Local oBreak2
Local nTamForn	:=TamSX3("QEK_FORNEC")[1]+TamSX3("QEK_LOJFOR")[1]+TamSx3("A2_NREDUZ")[1]+15
Local nTamProd	:=TamSX3("QEK_PRODUT")[1]+5
Local nTamLote	:=TamSX3("QEK_LOTE")[1]+5
Local nTamDoce	:=TamSX3("QEK_NTFISC")[1]+5
Local nTamNaoC	:=TamSX3("QEU_NAOCON")[1]+5
Local nTamHRme	:=TamSX3("QER_HRMEDI")[1]+5
Local nTamNumc	:=TamSX3("QEU_NUMNC")[1]+5
Local nTamDemi	:=TamSX3("QEU_DEMIQI")[1]+5
		
DEFINE REPORT oReport NAME wnrel TITLE cTitulo PARAMETER cPerg ACTION {|oReport| PrintReport(oReport)} DESCRIPTION (cDesc1)

DEFINE SECTION oSection1 OF oReport TITLE SubStr(OemToAnsi(STR0002),22,20) TABLES "TRB","QEK","QER","QEU"
DEFINE CELL NAME "TRB_FORNEC"      OF oSection1 ALIAS "TRB" TITLE TitSX3("QEK_FORNEC")[1] 	SIZE nTamForn
DEFINE CELL NAME "TRB_PRODUT"      OF oSection1 ALIAS "TRB" TITLE TitSX3("QEK_PRODUT")[1] 	SIZE nTamProd
DEFINE CELL NAME "TRB_DTENTR"      OF oSection1 ALIAS "TRB" TITLE TitSX3("QEK_DTENTR")[1]  SIZE 15  
DEFINE CELL NAME "TRB_LOTE"        OF oSection1 ALIAS "TRB" TITLE TitSX3("QEK_LOTE")[1] 	SIZE nTamLote
DEFINE CELL NAME "TRB_NTFISC"      OF oSection1 ALIAS "TRB" TITLE TitSX3("QEK_NTFISC")[1] 	SIZE nTamDoce
DEFINE CELL NAME "TRB_NAOCON"      OF oSection1 ALIAS "TRB" TITLE Left(TitSX3("QEU_NAOCON")[1],nTamNaoC) SIZE nTamNaoC
DEFINE CELL NAME "TRB_DTMEDI"      OF oSection1 ALIAS "TRB" TITLE TitSX3("QER_DTMEDI")[1]   SIZE 15  
DEFINE CELL NAME "TRB_HRMEDI"      OF oSection1 ALIAS "TRB" TITLE Left(TitSX3("QER_HRMEDI")[1],5)  		SIZE nTamHRme
DEFINE CELL NAME "TRB_NUMNC"       OF oSection1 ALIAS "TRB" TITLE TitSX3("QEU_NUMNC")[1] 	SIZE nTamNumC Picture "99999"
DEFINE CELL NAME "TRB_DEMIQI"      OF oSection1 ALIAS "TRB" TITLE Left(TitSX3("QEU_DEMIQI")[1],12)		SIZE nTamDemi 

DEFINE BREAK oBreak1 OF oSection1 WHEN {|| TRB->TRB_FORNEC+TRB->TRB_LOJFOR+TRB->TRB_PRODUT+IF(VALTYPE(TRB->TRB_DTENTR)=="D",DTOS(TRB->TRB_DTENTR),TRB->TRB_DTENTR)+TRB->TRB_LOTE}  TITLE OemToAnsi(STR0015) //"Total de Ncs"
oBreak1:SetPageBreak(.F.)

DEFINE FUNCTION oFunc FROM oSection1:Cell("TRB_NUMNC") ;
					OF oSection1 FUNCTION SUM BREAK oBreak1 NO END SECTION NO END REPORT  //"Total de Ncs"

Return(oReport)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PrintReporºAutor  ³Denis Martins       º Data ³             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Criado                                                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QIER180                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PrintReport(oReport)
#IFDEF TOP
	Local cKey   	:= ""
#ELSE
	Local cChave 	:= ""
	Local aCampos	:= {}	
	Local aTam
	Local cArqTemp
#ENDIF
Local cCondAux 	:= " "
Local oQEK 	 	:= oReport:Section(1)
Local cFornec 	:= ""
Local cLojFor 	:= ""
Local cProdut 	:= ""
Local cDtEntr 	:= ""
Local cLote   	:= ""
Local cStrUsado := ""
Local nTotGNc	:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a expressao para filtrar as Entradas                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par05 == 1
	cCondAux := '.And. (QEK_TIPONF == "N" .Or. QEK_TIPONF == " ")'
ElseIf mv_par05 == 2
	cCondAux := '.And. QEK_TIPONF == "B"'
ElseIf mv_par05 == 3
	cCondAux := '.And. QEK_TIPONF == "D"'
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona em outros arquivos                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QEL")
dbSetOrder(1)
dbSelectArea("SA2")
dbSetOrder(1)

dbSelectArea("QEK")

#IFNDEF TOP
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros Range em expressao Advpl                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeAdvplExpr(oReport:uParam)

	cKey  := IndexKey()
	cCond := 'QEK_FILIAL == "'+xFilial("QEK")+'"'+cCondAux
	cCond += '.And. Dtos(QEK_DTENTR) >= "'+Dtos(mv_par01)+'".And. Dtos(QEK_DTENTR)<="'+Dtos(mv_par02)+'"'
	cCond += '.And. QEK_FORNEC >= "'+mv_par03+'".And. QEK_FORNEC <="'+mv_par04+'"'

	If !Empty(AllTrim(oReport:Section(1):GetAdvplExp("QEK")))
		cCond += oReport:Section(1):GetAdvplExp("QEK") 
	EndIf

	cNomArq := CriaTrab(NIL,.F.)
	IndRegua("QEK",cNomArq,cKey,,cCond,STR0007)		//"Selecionando Registros..."
	nIndex := RetIndex("QEK")
	dbSetIndex(cNomArq+OrdBagExt())
	dbSetOrder(nIndex+1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria Arquivo de Trabalho.                          			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aTam:=TamSX3("QEK_FORNEC")
	AADD(aCampos,{"TRB_FORNEC",	"C",aTam[1],aTam[2]	})
	aTam:=TamSX3("QEK_LOJFOR")
	AADD(aCampos,{"TRB_LOJFOR",	"C",aTam[1],aTam[2]	})
	aTam:=TamSX3("QEK_PRODUT")
	AADD(aCampos,{"TRB_PRODUT",	"C",aTam[1],aTam[2]  })
	aTam:=TamSX3("QEK_DTENTR")
	AADD(aCampos,{"TRB_DTENTR", "C",aTam[1],aTam[2]  })
	aTam:=TamSX3("QEK_LOTE")
	AADD(aCampos,{"TRB_LOTE",	"C",aTam[1],aTam[2]	})
	aTam:=TamSX3("QEK_NTFISC")
	AADD(aCampos,{"TRB_NTFISC",	"C",aTam[1],aTam[2]	})
	aTam:=TamSX3("QEU_NAOCON")
	AADD(aCampos,{"TRB_NAOCON",	"C",aTam[1],aTam[2]	})
	aTam:=TamSX3("QER_DTMEDI")
	AADD(aCampos,{"TRB_DTMEDI",	"D",aTam[1],aTam[2]	})
	aTam:=TamSX3("QER_HRMEDI")
	AADD(aCampos,{"TRB_HRMEDI",	"C",aTam[1],aTam[2]	})
	aTam:=TamSX3("QEU_NUMNC")
	AADD(aCampos,{"TRB_NUMNC",		"N",aTam[1],aTam[2]	})
	aTam:=TamSX3("QEU_DEMIQI")
	AADD(aCampos,{"TRB_DEMIQI",	"C",aTam[1],aTam[2]	})
	
	cArqTemp := CriaTrab(aCampos)

	dbUseArea( .T.,, cArqTemp, "TRB", , .F. )
	
	QEK->(dbGoTop())
	While !QEK->(Eof())

		dbSelectArea("QER")
		dbSetOrder(1)
		dbSeek(xFilial("QER")+QEK->QEK_PRODUT+QEK->QEK_REVI+QEK->QEK_FORNEC+;
				QEK->QEK_LOJFOR+Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE)

		While !QER->(Eof()) .And. QER->QER_FILIAL == xFilial("QER") .And.;
			QER->QER_PRODUT+QER->QER_REVI+QER->QER_FORNEC+QER->QER_LOJFOR+;
			Dtos(QER->QER_DTENTR)+QER->QER_LOTE == QEK->QEK_PRODUT+QEK->QEK_REVI+;
			QEK->QEK_FORNEC+QEK->QEK_LOJFOR+Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Chave de ligacao com o QEU - Nao Conformidade das Entradas   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cChave := QER->QER_CHAVE
		
			dbSelectArea("QEU")	
			dbSetOrder(1)
			If dbSeek(xFilial("QEU")+cChave)
		
				While !Eof() .And. xFilial("QEU") == QEU_FILIAL .And. ;
					cChave == QEU_CODMED
				
					RecLock("TRB",.T.)
					Replace TRB_FORNEC		With QEK->QEK_FORNEC
					Replace TRB_LOJFOR		With QEK->QEK_LOJFOR
					Replace TRB_PRODUT		With QEK->QEK_PRODUT
					Replace TRB_DTENTR		With Dtos(QEK->QEK_DTENTR)
					Replace TRB_LOTE		With QEK->QEK_LOTE
					Replace TRB_NTFISC		With QEK->QEK_NTFISC
					Replace TRB_NAOCON		With QEU->QEU_NAOCON
					Replace TRB_DTMEDI		With QER->QER_DTMEDI
					Replace TRB_HRMEDI		With QER->QER_HRMEDI
					Replace TRB_NUMNC		With QEU->QEU_NUMNC
					Replace TRB_DEMIQI		With QEU->QEU_DEMIQI
					MsUnLock()
					dbSelectArea("QEU")
					DbSkip()
				
				EndDo
			EndIf
		
			QER->(dbSkip())
		EndDo
		QEK->(dbSkip())
	EndDo
#ELSE
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros Range em expressao SQL                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	MakeSqlExpr(oReport:uParam) 
	 
	cQuery:="% "
	If mv_par05 == 1
		cQuery += " AND QEK.QEK_TIPONF IN ( 'N', ' ') "	
	Elseif mv_par05 == 2
		cQuery += " AND QEK.QEK_TIPONF = 'B' "			
	Elseif mv_par05 == 3
		cQuery += " AND QEK.QEK_TIPONF = 'D' "			
	Endif       
	cQuery+=" %"    
        
    BEGIN REPORT QUERY oQEK
    
    BeginSql Alias "TRB"
    
	SELECT QEK.QEK_TIPONF TRB_TIPONF, QEK.QEK_FORNEC TRB_FORNEC, QEK.QEK_LOJFOR TRB_LOJFOR, QEK.QEK_PRODUT TRB_PRODUT,
		QEK.QEK_DTENTR TRB_DTENTR, QEK.QEK_LOTE TRB_LOTE, QEK.QEK_NTFISC TRB_NTFISC, 
		QEU.QEU_NAOCON TRB_NAOCON, QEU.QEU_NUMNC TRB_NUMNC, QEU.QEU_DEMIQI TRB_DEMIQI,
		QEU.QEU_CODMED TRB_CODMED, QER.QER_DTMEDI TRB_DTMEDI, QER.QER_HRMEDI TRB_HRMEDI							
	FROM  %table:QEK% QEK, 	%table:QER% QER, %table:QEU% QEU

		WHERE QEK.QEK_FILIAL  = %xFilial:QEK%  and 
			QER.QER_FILIAL    = %xFilial:QER% and 
			QEU.QEU_FILIAL    = %xFilial:QEU% and 
			QEK.QEK_DTENTR BETWEEN %exp:Dtos(mv_par01)% and %exp:Dtos(mv_par02)% and	
			QEK.QEK_FORNEC BETWEEN %exp:mv_par03% and %exp:mv_par04% and 
			QEU.QEU_CODMED = QER.QER_CHAVE and 
			QER.QER_PRODUT = QEK.QEK_PRODUT	and 
 			QER.QER_REVI   = QEK.QEK_REVI	and 
			QER.QER_FORNEC = QEK.QEK_FORNEC	and 
			QER.QER_LOJFOR = QEK.QEK_LOJFOR	and 
			QER.QER_LOTE   = QEK.QEK_LOTE	and 
			QEK.%notdel% and QER.%notdel% and 	QER.%notdel%
			%exp:cQuery%
			ORDER BY QEK_FORNEC,QEK_LOJFOR,QEK_PRODUT,QEU_CODMED,QEU_NAOCON	
	
	EndSql 
	
	END REPORT QUERY oQEK

#ENDIF

dbSelectArea("TRB")
dbGoTop()

oReport:SetMeter(TRB->(RecCount()))

oQEK:Init()
While !EOF()

	oReport:IncMeter()	
	
	If oReport:Cancel()
		Exit
	EndIf		
	
	If (cFornec					# TRB_FORNEC	.Or.;
		cLojFor					# TRB_LOJFOR 	.Or.;
		cProdut	  		   		# TRB_PRODUT 	.Or.;
		Dtos(Ctod(cDtEntr)) 	# TRB_DTENTR	.Or.;
		cLote					# TRB_LOTE 		.Or.;
		cNota   				# TRB_NTFISC         )

		cFornec := TRB_FORNEC           
		cLojFor := TRB_LOJFOR
		cProdut := TRB_PRODUT
		cDtEntr := TRB_DTENTR
		cLote   := TRB_LOTE	        
		cNota   := TRB_NTFISC
		
		IF ValType(cDtEntr)=="C" .and. !Empty(cDtEntr)
			cDtEntr := SUBSTR(cDtEntr,7,2)+"/"+SUBSTR(cDtEntr,5,2)+"/"+SUBSTR(cDtEntr,1,4)
    	Endif

		oQEK:Cell("TRB_DTENTR"):SetValue(cDtEntr)
		oQEK:Cell("TRB_FORNEC"):Show()
		oQEK:Cell("TRB_PRODUT"):Show()
		oQEK:Cell("TRB_DTENTR"):Show()
		oQEK:Cell("TRB_LOTE"):Show()	                           
		oQEK:Cell("TRB_NTFISC"):Show()
	Else
		oQEK:Cell("TRB_FORNEC"):Hide()
		oQEK:Cell("TRB_PRODUT"):Hide()
		oQEK:Cell("TRB_DTENTR"):Hide()
		oQEK:Cell("TRB_LOTE"):Hide()
		oQEK:Cell("TRB_NTFISC"):Hide()
    Endif                         

	cFornec := TRB->TRB_FORNEC
	cLojFor := TRB->TRB_LOJFOR
	cProdut := TRB->TRB_PRODUT
	cDtEntr := TRB->TRB_DTENTR
	cLote   := TRB->TRB_LOTE	        
	cNota   := TRB->TRB_NTFISC
	nTotGNc += TRB->TRB_NUMNC

    cNaoConfo := TRB->TRB_NAOCON

	If	SA2->(dbSeek(xFilial("SA2")+TRB->TRB_FORNEC+TRB->TRB_LOJFOR)) .AND. TRB->TRB_TIPONF == 'N'
		cStrUsado := "-"+AllTrim(SA2->A2_NREDUZ)
	Elseif SA1->(dbSeek(xFilial("SA1")+TRB->TRB_FORNEC+TRB->TRB_LOJFOR)) .AND. ( TRB->TRB_TIPONF $ "B/D" ) 
		cStrUsado := "-"+AllTrim(SA1->A1_NREDUZ)
	Else
		cStrUsado := "" // Se nÆo encontra nÆo imprime nada.
	EndIf


	IF ValType(cDtEntr)=="C" .and. !Empty(cDtEntr)
		cDtEntr := SUBSTR(cDtEntr,7,2)+"/"+SUBSTR(cDtEntr,5,2)+"/"+SUBSTR(cDtEntr,1,4)
	Else
		cDtEntr := TRB->TRB_DTMEDI			
   	Endif

	If Valtype(TRB->TRB_DTMEDI) == "C" .and. !Empty(TRB->TRB_DTMEDI)	
		cDatMed := SUBSTR(TRB->TRB_DTMEDI,7,2)+"/"+SUBSTR(TRB->TRB_DTMEDI,5,2)+"/"+SUBSTR(TRB->TRB_DTMEDI,1,4)	
	Else
		cDatMed := TRB->TRB_DTMEDI		
	Endif

	oQEK:Cell("TRB_FORNEC"):SetValue(TRB->TRB_FORNEC+"/"+TRB->TRB_LOJFOR+cStrUsado)	//Fornecedor-Loja
	oQEK:Cell("TRB_PRODUT"):SetValue(TRB->TRB_PRODUT)	//Produto
	oQEK:Cell("TRB_DTENTR"):SetValue(cDtEntr)	//Dtentr
	oQEK:Cell("TRB_LOTE"):SetValue(TRB->TRB_LOTE)		//Lote
	oQEK:Cell("TRB_NTFISC"):SetValue(TRB->TRB_NTFISC)	
	oQEK:Cell("TRB_DTMEDI"):SetValue(cDatMed)	
	oQEK:Cell("TRB_HRMEDI"):SetValue(TRB->TRB_HRMEDI)	
		
	oQEK:Cell("TRB_NAOCON"):SetValue(TRB->TRB_NAOCON)		//N.Conf.
	oQEK:Cell("TRB_NUMNC"):SetValue(TRB->TRB_NUMNC)		     //N.NCs. TRB_NUMNC
	oQEK:Cell("TRB_DEMIQI"):SetValue(IF(TRB->TRB_DEMIQI=="S",STR0011,STR0012))	//"Sim"###"Nao"
	oQEK:PrintLine()
	
	TRB->(dbSkip())
EndDo
oQEK:Finish()
oReport:PrintText(STR0016 + Alltrim(Str(nTotGNc))) //"Total Geral de NCs : "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga indice e o arquivo de trabalho                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbCloseArea()
#IFNDEF TOP
	Ferase(cArqTemp+GetDBExtension())
#ENDIF	
	
Return(NIL)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QIER180   ³ Autor ³ Marcelo Pimentel      ³ Data ³ 26/08/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Referˆncia Cruzada : NÆo Conformidade X Fornecedor         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QIER120(Void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQIE                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ BOPS ³  Motivo da Alteracao 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Vera        ³19/04/99³------³ Inclusao da Loja do Fornecedor           ³±±
±±³Antonio     ³10/01/00³------³ Ajustar Lay-out para mudan‡as de tam.    ³±±
±±³            ³        ³------³  no c¢digo do fornecedor.                ³±±
±±³Paulo Emidio³25/05/01³META  ³ Alterado programa para que possa ser sele³±±
±±³       	   ³		³	   ³ cionado o Tipo da Nota Fiscal de Entrada ³±±
±±³       	   ³		³	   ³ sendo a mesma 1)Normal 2)Beneficiamento  ³±±
±±³       	   ³		³	   ³ 3)Devolucao.							  ³±±
±±³Robson Ramir|20/11/02³      ³ Insercao de Query para melhoria de perf. ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function QIER180R3()   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis do relatorio                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local wnrel
Local cDesc1   := STR0001	//"Ser„o relacionadas as Nao Conformidades associadas a cada Fornecedor."
Local cDesc2   := ""
Local cDesc3   := ""
Local cString  := "QEK"
Local cTitulo  := STR0002	//"Referencia Cruzada : NC x Fornecedor"

Private cPerg     := "QER180"
Private cTamanho  := "M"
Private aReturn   := { STR0003, 1,STR0004, 1, 2, 1, "",1 }		//"Zebrado"###"Administracao"
Private cNomeProg := "QIER180"
Private nLastKey  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte("QER180",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01            // Da Data de Entrada        	         ³
//³ mv_par02            // At‚ Data de Entrada       	         ³
//³ mv_par03            // Do  Fornecedor          	             ³
//³ mv_par04            // At‚ Fornecedor           	         ³
//³ mv_par05  			// Considera Entrada? 1)Normal			 ³
//³											  2)Beneficiamento   ³
//³											  3)Devolucoes       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := "QIER180"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,"",.T.,cTamanho)

If nLastKey == 27
	Set Filter To
	Return .F.
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return .F.
Endif

RptStatus({|lEnd| R180Imp(@lEnd,wnrel,cString,cTitulo)},cTitulo)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R180IMP  ³ Autor ³ Marcelo Pimentel      ³ Data ³ 26/08/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QIER180			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R180Imp(lEnd,wnrel,cString,cTitulo)
#IFNDEF TOP
	Local aCampos	:= {}
	Local cCond 	:= ""
	Local cKey  	:= ""
	Local nIndex	:= ""
#ENDIF
Local cCbTxt 	:= Space(10)
Local nCbCont	:= 00
Local Cabec1	:= ""
Local Cabec2	:= ""
Local cComp 	:= GetMV("MV_COMP")
Local cNomArq	:= ""
Local cFornec	:= ""
Local cLojFor	:= ""
Local cProdut	:= ""
Local cDtEntr	:= ""
Local cLote		:= ""
Local cArqTemp	:= ""
Local nTamUsado:= 0
Local cStrUsado:= ""
Local lNovaLin := .T.
Local lAjuste  := .F.
Local cCondAux := " "
Local nTotNC   := 0
Local nTotGNC  := 0
aReturn[4] = 2 // Forcar Paisagem

Cabec1 := STR0005+Dtoc(mv_par01) + STR0006 + Dtoc(mv_par02)		//"Periodo de Entrada : "###" a "
Li     := 80
m_pag  := 01


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a expressao para filtrar as Entradas                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par05 == 1
	cCondAux := '.And. (QEK_TIPONF == "N" .Or. QEK_TIPONF == " ")'
ElseIf mv_par05 == 2
	cCondAux := '.And. QEK_TIPONF == "B"'
ElseIf mv_par05 == 3
	cCondAux := '.And. QEK_TIPONF == "D"'
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona em outros arquivos                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QEL")
dbSetOrder(1)
dbSelectArea("SA2")
dbSetOrder(1)

dbSelectArea("QEK")

#IFNDEF TOP
	cKey  := IndexKey()
	cCond := 'QEK_FILIAL == "'+xFilial("QEK")+'"'+cCondAux
	cCond += '.And. Dtos(QEK_DTENTR) >= "'+Dtos(mv_par01)+'".And. Dtos(QEK_DTENTR)<="'+Dtos(mv_par02)+'"'
	cCond += '.And. QEK_FORNEC >= "'+mv_par03+'".And. QEK_FORNEC <="'+mv_par04+'"'

	cNomArq := CriaTrab(NIL,.F.)
	IndRegua("QEK",cNomArq,cKey,,cCond,STR0007)		//"Selecionando Registros..."
	nIndex := RetIndex("QEK")
	dbSetIndex(cNomArq+OrdBagExt())
	dbSetOrder(nIndex+1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria Arquivo de Trabalho.                          			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aTam:=TamSX3("QEK_TIPONF")
	AADD(aCampos,{"TRB_TIPONF",	"C",aTam[1],aTam[2]	})
	aTam:=TamSX3("QEK_FORNEC")
	AADD(aCampos,{"TRB_FORNEC",	"C",aTam[1],aTam[2]	})
	aTam:=TamSX3("QEK_LOJFOR")
	AADD(aCampos,{"TRB_LOJFOR",	"C",aTam[1],aTam[2]	})
	aTam:=TamSX3("QEK_PRODUT")
	AADD(aCampos,{"TRB_PRODUT",	"C",aTam[1],aTam[2]  })
	aTam:=TamSX3("QEK_DTENTR")
	AADD(aCampos,{"TRB_DTENTR",   "D",aTam[1],aTam[2]  })
	aTam:=TamSX3("QEK_LOTE")
	AADD(aCampos,{"TRB_LOTE",		"C",aTam[1],aTam[2]	})
	aTam:=TamSX3("QEK_NTFISC")
	AADD(aCampos,{"TRB_NTFISC",	"C",aTam[1],aTam[2]	})
	aTam:=TamSX3("QEU_NAOCON")
	AADD(aCampos,{"TRB_NAOCON",	"C",aTam[1],aTam[2]	})
	aTam:=TamSX3("QER_DTMEDI")
	AADD(aCampos,{"TRB_DTMEDI",	"D",aTam[1],aTam[2]	})
	aTam:=TamSX3("QER_HRMEDI")
	AADD(aCampos,{"TRB_HRMEDI",	"C",aTam[1],aTam[2]	})
	aTam:=TamSX3("QEU_NUMNC")
	AADD(aCampos,{"TRB_NUMNC",		"N",aTam[1],aTam[2]	})
	aTam:=TamSX3("QEU_DEMIQI")
	AADD(aCampos,{"TRB_DEMIQI",	"C",aTam[1],aTam[2]	})
	
	cArqTemp := CriaTrab(aCampos)

	dbUseArea( .T.,, cArqTemp, "TRB", , .F. )
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da funcao para gerar arquivo de Trabalho.            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GeraTrab()

dbSelectArea("TRB")
dbGoTop()

// Lay-out:
// 012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//           1         2         3         4         5         6         7         8         9         10        11        12         13
//"Fornecedor                     Produto         Data Entrada Lote            Nota Fiscal          Data/Hora Med.   N.Conform. No. NCs Dem. IQI
//"------------------------------ --------------- ------------ --------------- -------------------- ---------------- ---------- ------- --------
// 012345/78-01234567890123456789 XXXXXXXXXXXXXXX 99/99/9999   XXXXXXXXXXXXXXX XXXXXXXXXXXX         99/99/9999-99:99 XXXXXXXX   99999    XXX

// Caso nao utilize tamanho min, ‚ adicionado uma linha com o restante do Nome 
// Fantasia (NREDUZ). 
// 012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//           1         2         3         4         5         6         7         8         9         10        11        12         13
//"Fornecedor                     Produto         Data Entrada Lote            Nota Fiscal          Data/Hora Med.   N.Conform. No. NCs Dem. IQI
//"------------------------------ --------------- ------------ --------------- -------------------- ---------------- ---------- ------- --------
// 01234567890123456789/0123-0123 XXXXXXXXXXXXXXX 99/99/9999   XXXXXXXXXXXXXXX XXXXXXXXXXXX         99/99/9999-99:99 XXXXXXXX   99999   XXX
// 01234567890123456              

SetRegua(RecCount())

While !EOF()
	
	If lEnd
		@PROW()+1,001 PSAY STR0008		//"CANCELADO PELO OPERADOR"
		Exit
	Endif

	IncRegua()
	
	If Li > 60
		ImpCab(cTitulo,cabec1,cabec2,cNomeProg,cTamanho,cComp)
		lNovaLin := .F.
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se o tamanho usado for maior do que o espaco dispon¡vel        ³
	//³ entao utiliza mais uma linha para imprimir o restante do nome. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	If nTamUsado > ESPACO_DISPONIVEL
		@Li,00 PSAY Substr(cStrUsado,ESPACO_DISPONIVEL+1,ESPACO_DISPONIVEL)
		nTamUsado :=0
		lAjuste := .T.   
		lNovaLin := .T.
	Else
		lAjuste := .F. // A linha acrescentada nÆo foi aproveitada
	EndIf

	If cFornec		  != TRB_FORNEC .Or.;
		cLojFor	 	  != TRB_LOJFOR .Or.;
		cProdut	 	  != TRB_PRODUT .Or.;
		Dtos(cDtEntr) != Dtos(TRB_DTENTR) .Or.;
		cLote   		  != TRB_LOTE

		If nTotNC > 0          
       		@Li,00 PSAY STR0014 + Alltrim(STR(nTotNC)) //"Total de NCs : " 
       		Li++	
		EndIf
		nTotNC := 0

		If lNovaLin  
			Li++
			If lAjuste   // Se imprimir cStrUsado e entrar direto aqui...
				Li++      // ‚ preciso acrescentar uma linha pois a £ltima j  esta usada.
				lAjuste := .F.
			EndIf
		Else
			lNovaLin := .T.
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Recalculo nTamUsado para cada fornecedor. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If	SA2->(dbSeek(xFilial("SA2")+TRB->TRB_FORNEC+TRB->TRB_LOJFOR)) .AND. TRB->TRB_TIPONF == 'N'
			cStrUsado := "-"+AllTrim(SA2->A2_NREDUZ)
		Elseif SA1->(dbSeek(xFilial("SA1")+TRB->TRB_FORNEC+TRB->TRB_LOJFOR)) .AND. ( TRB->TRB_TIPONF $ "B/D" ) 
			cStrUsado := "-"+AllTrim(SA1->A1_NREDUZ)
		Else
			cStrUsado := "" // Se nÆo encontra nÆo imprime nada.
		EndIf
		cStrUsado :=  AllTrim(TRB_FORNEC)+"/"+;
						  AllTrim(TRB_LOJFOR)+cStrUsado
		nTamUsado := Len(cStrUsado)
		@Li,00 PSAY Subs(cStrUsado,1,ESPACO_DISPONIVEL) //Fornec+Loja+Nome de Fantasia
		@Li,31 PSAY TRB_PRODUT	//Produto
		@Li,62 PSAY TRB_DTENTR	//Dtentr
		@Li,75 PSAY TRB_LOTE	//Lote
		@Li,91 PSAY TRB_NTFISC	//Nota Fiscal
				
		cFornec := TRB_FORNEC
		cLojFor := TRB_LOJFOR
		cProdut := TRB_PRODUT
		cDtEntr := TRB_DTENTR
		cLote   := TRB_LOTE
	EndIf

	@Li,112 PSAY Dtoc(TRB_DTMEDI)+"-"+TRB_HRMEDI		//Data/Hora Medi‡Æo
	@Li,130 PSAY TRB_NAOCON				//N.Conf.
	@Li,141 PSAY Str(TRB_NUMNC,TamSx3("QEU_NUMNC")[1])
	@Li,149 PSAY Iif(TRB_DEMIQI=="S",STR0011,STR0012)		//"SIM"###"NAO"
	Li++
	nTotNc += TRB_NUMNC
	nTotGNc += TRB_NUMNC
	TRB->(dbSkip())
EndDo		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se o tamanho usado for maior do que o espaco dispon¡vel        ³
//³ entao utiliza mais uma linha para imprimir o restante do nome. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
If nTamUsado > ESPACO_DISPONIVEL
	If Li > 60
		ImpCab(cTitulo,cabec1,cabec2,cNomeProg,cTamanho,cComp)
	EndIf
	@Li,00 PSAY Substr(cStrUsado,ESPACO_DISPONIVEL+1,ESPACO_DISPONIVEL)
EndIf

If nTotNC > 0          
	@Li,00 PSAY STR0014 + Alltrim(STR(nTotNC)) //"Total de NCs : "
	Li++	
EndIf

If nTotGNC > 0          
	Li++
	@Li,00 PSAY STR0016 + Alltrim(STR(nTotGNC)) //"Total Geral de NCs : "
EndIf

If Li != 80
	roda(nCbCont,cCbtxt)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga indice e o arquivo de trabalho                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbCloseArea()
Ferase(cArqTemp+GetDBExtension())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a Integridade dos dados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QEK")
Set Filter to
RetIndex("QEK")
Ferase(cNomArq+OrdBagExt())
dbSetOrder(1)

Set device to Screen
If aReturn[5] == 1
	Set Printer To 
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()
Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GeraTrab  ³ Autor ³ Marcelo Pimentel      ³ Data ³ 31.08.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gera arquivo de Trabalho                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GeraTrab()                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static FuncTion GeraTrab()                                             
#IFDEF TOP
	Local cKey   := ""
#ELSE
	Local cChave := ""
#ENDIF

#IFNDEF TOP
	QEK->(dbGoTop())
	SetRegua(RecCount())

	While !QEK->(Eof())

		dbSelectArea("QER")
		dbSetOrder(1)
		dbSeek(xFilial("QER")+QEK->QEK_PRODUT+QEK->QEK_REVI+QEK->QEK_FORNEC+;
				QEK->QEK_LOJFOR+Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE)

		While !QER->(Eof()) .And. QER->QER_FILIAL == xFilial("QER") .And.;
			QER->QER_PRODUT+QER->QER_REVI+QER->QER_FORNEC+QER->QER_LOJFOR+;
			Dtos(QER->QER_DTENTR)+QER->QER_LOTE == QEK->QEK_PRODUT+QEK->QEK_REVI+;
			QEK->QEK_FORNEC+QEK->QEK_LOJFOR+Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Chave de ligacao com o QEU - Nao Conformidade das Entradas   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cChave := QER->QER_CHAVE
		
			dbSelectArea("QEU")	
			dbSetOrder(1)
			If dbSeek(xFilial("QEU")+cChave)
		
				While !Eof() .And. xFilial("QEU") == QEU_FILIAL .And. ;
					cChave == QEU_CODMED
				
					RecLock("TRB",.T.)
					Replace TRB_TIPONF		With QEK->QEK_TIPONF
					Replace TRB_FORNEC		With QEK->QEK_FORNEC
					Replace TRB_LOJFOR		With QEK->QEK_LOJFOR
					Replace TRB_PRODUT		With QEK->QEK_PRODUT
					Replace TRB_DTENTR		With QEK->QEK_DTENTR
					Replace TRB_LOTE		With QEK->QEK_LOTE
					Replace TRB_NTFISC		With QEK->QEK_NTFISC
					Replace TRB_NAOCON		With QEU->QEU_NAOCON
					Replace TRB_DTMEDI		With QER->QER_DTMEDI
					Replace TRB_HRMEDI		With QER->QER_HRMEDI
					Replace TRB_NUMNC		With QEU->QEU_NUMNC
					Replace TRB_DEMIQI		With QEU->QEU_DEMIQI
					MsUnLock()
					dbSelectArea("QEU")
					DbSkip()
				
				EndDo
			EndIf
		
			QER->(dbSkip())
		EndDo
		QEK->(dbSkip())
	EndDo
#ELSE 
    cKey   := " QEK_FORNEC+QEK_LOJFOR+QEK_PRODUT+QEU_CODMED+QEU_NAOCON "
	cQuery := " SELECT QEK.QEK_TIPONF TRB_TIPONF, QEK.QEK_FORNEC TRB_FORNEC, QEK.QEK_LOJFOR TRB_LOJFOR, QEK.QEK_PRODUT TRB_PRODUT,"
	cQuery += " QEK.QEK_DTENTR TRB_DTENTR, QEK.QEK_LOTE TRB_LOTE, QEK.QEK_NTFISC TRB_NTFISC, "	
	cQuery += " QEU.QEU_NAOCON TRB_NAOCON, QEU.QEU_NUMNC TRB_NUMNC, QEU.QEU_DEMIQI TRB_DEMIQI,"
	cQuery += " QEU.QEU_CODMED TRB_CODMED, QER.QER_DTMEDI TRB_DTMEDI, QER.QER_HRMEDI TRB_HRMEDI "							
	cQuery += "FROM " + RetSQLName("QEK") + " QEK, "	
	cQuery += "	" + RetSQLName("QER") + " QER, "	
	cQuery += "	" + RetSQLName("QEU") + " QEU  "	

	cQuery += "WHERE QEK.QEK_FILIAL  = '" + xFilial("QEK") +"' and "
	cQuery += " QER.QER_FILIAL  = '" + xFilial("QER") +"' and "
	cQuery += " QEU.QEU_FILIAL  = '" + xFilial("QEU") +"' and "

	If mv_par05 == 1
		cQuery += " QEK.QEK_TIPONF IN ( 'N', ' ') and "	
	Elseif mv_par05 == 2
		cQuery += " QEK.QEK_TIPONF = 'B' and "			
	Elseif mv_par05 == 3
		cQuery += " QEK.QEK_TIPONF = 'D' and "			
	Endif
	
	cQuery += " QEK.QEK_DTENTR BETWEEN '"+Dtos(mv_par01)+"' and '" +  Dtos(mv_par02)+"' and "	
	cQuery += " QEK.QEK_FORNEC BETWEEN '"+mv_par03+"'and '" + mv_par04+"' and "
	cQuery += " QEU.QEU_CODMED = QER.QER_CHAVE and "

	cQuery += " QER.QER_PRODUT = QEK.QEK_PRODUT	and "
 	cQuery += " QER.QER_REVI   = QEK.QEK_REVI	and "
	cQuery += " QER.QER_FORNEC = QEK.QEK_FORNEC	and "
	cQuery += " QER.QER_LOJFOR = QEK.QEK_LOJFOR	and "
	cQuery += " QER.QER_LOTE   = QEK.QEK_LOTE	and "

	cQuery += " QEK.D_E_L_E_T_ <> '*' and "	
	cQuery += " QER.D_E_L_E_T_ <> '*' and "	
	cQuery += " QER.D_E_L_E_T_ <> '*' "		
	cQuery += "ORDER BY " + SqlOrder(cKey)
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)
	TcSetField( "TRB", "TRB_DTMEDI"	,"D")
	TcSetField( "TRB", "TRB_DTENTR"	,"D")
#ENDIF

Return .T.


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ImpCab    ³ Autor ³ Antonio Aurelio F C   ³ Data ³ 13.01.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime o cab. e o t¡tulos.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QIER180()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpCab(cTitulo,cabec1,cabec2,cNomeProg,cTamanho,cComp)

cabec(cTitulo,cabec1,cabec2,cNomeProg,cTamanho,cComp)
@Li,000 PSAY TitSX3("QEK_FORNEC")[1]
@Li,031 PSAY TitSX3("QEK_PRODUT")[1]
@Li,062 PSAY TitSX3("QEK_DTENTR")[1]
@Li,075 PSAY TitSX3("QEK_LOTE")[1]
@Li,091 PSAY TitSX3("QEK_NTFISC")[1]
@Li,112 PSAY STR0009	//"Data/Hora Med."
@Li,130 PSAY Left(TitSX3("QEU_NAOCON")[1],10)
@Li,141 PSAY STR0013    //"No. NCs"
@Li,149 PSAY STR0010	//"Dem. IQI"
Li++
@Li,000 PSAY "------------------------------ ------------------------------ ------------ --------------- -------------------- ----------------  ---------- ------- --------"
Li++
Return .T.
