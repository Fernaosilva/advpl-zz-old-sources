#INCLUDE "QIER170.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH"

#DEFINE TAMANHO_ATUAL 1
#DEFINE TAMANHO_MIN   3
#DEFINE TAMANHO_MAX   4

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QIER170   ºAutor  ³Telso Carneiro      º Data ³  19/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Referˆncia Cruzada : NC x Entrada          				  º±±
±±º          ³ (Versao Relatorio Personalizavel)                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function QIER170()
Local oReport	
Local cTitulo	:= OemToAnsi(STR0001)	//"Referencia Cruzada : NC x Entrada"
Local cArqTrab
Private cMarca	:= GetMark()


If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chamada da Funcao para montar o Browse para escolha dos Laudos   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	M170BrwLau(cTitulo,@cArqTrab)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chamada da Funcao para montar o Browse para escolha das Classes NC  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF M170BrwCla(cTitulo,"R4")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Interface de impressao                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Pergunte("QER170",.F.)
		oReport := ReportDef()
		oReport:PrintDialog()		
	
	Endif
Else
	Return QIER170R3()	// Executa versão anterior do fonte
EndIf

Return     



Static Function ReportDef()
Local wnrel	   	:= "QIER170"
Local cDesc1   	:= OemToAnsi(STR0009)	//"Ser„o relacionadas as Nao Conformidades encontradas em cada Entrada."
Local cTitulo  	:= OemToAnsi(STR0010)	//"Referencia Cruzada : NC x Entrada" 
Local ctotnc    := OemToAnsi (STR0019)  //"Total de NCs:"
Local cPerg  	:= "QER170"
Local oReport
Local oSection1		 
Local oBreak1
Local nTamForn	:=TamSX3("QEK_FORNEC")[1]+TamSX3("QEK_LOJFOR")[1]+1
Local nTamProd	:=TamSX3("QEK_PRODUT")[1]
Local nTamDten	:=TamSX3("QEK_DTENTR")[1]
Local nTamLote	:=TamSX3("QEK_LOTE")[1]
Local nTamDoce	:=TamSX3("QEK_DOCENT")[1]
Local nTamLaud	:=TamSX3("QEL_LAUDO")[1]
Local nTamNaoC	:=TamSX3("QEU_NAOCON")[1]
Local nTamClas	:=TamSX3("QEU_CLASSE")[1]
Local nTamNumc	:=TamSX3("QEU_NUMNC")[1]                      
Local nTamDemi	:=TamSX3("QEU_DEMIQI")[1]
		
DEFINE REPORT oReport NAME wnrel TITLE cTitulo PARAMETER cPerg ACTION {|oReport| PrintReport(oReport)} DESCRIPTION (cDesc1)

DEFINE SECTION oSection1 OF oReport TITLE TitSX3("QEK_FORNEC")[1] TABLES "TRB2","QEK","QEU"
DEFINE CELL NAME "TRB_FORNEC"      OF oSection1 ALIAS "TRB2" TITLE TitSX3("QEK_FORNEC")[1] 	SIZE nTamForn
DEFINE CELL NAME "TRB_PRODUT"      OF oSection1 ALIAS "TRB2" TITLE TitSX3("QEK_PRODUT")[1] 	SIZE nTamProd
DEFINE CELL NAME "TRB_DTENTR"      OF oSection1 ALIAS "TRB2" TITLE Left(TitSX3("QEK_DTENTR")[1],nTamDten) SIZE nTamDten+2
DEFINE CELL NAME "TRB_LOTE"        OF oSection1 ALIAS "TRB2" TITLE TitSX3("QEK_LOTE")[1] 	SIZE nTamLote
DEFINE CELL NAME "TRB_DOCENT"      OF oSection1 ALIAS "TRB2" TITLE TitSX3("QEK_DOCENT")[1] 	SIZE nTamDoce
DEFINE CELL NAME "TRB_LAUDO"       OF oSection1 ALIAS "TRB2" TITLE Left(TitSX3("QEL_LAUDO")[1],5)  		SIZE nTamLaud
DEFINE CELL NAME "TRB_NAOCON"      OF oSection1 ALIAS "TRB2" TITLE Left(TitSX3("QEU_NAOCON")[1],nTamNaoC) SIZE nTamNaoC
DEFINE CELL NAME "TRB_CLASSE"      OF oSection1 ALIAS "TRB2" TITLE TitSX3("QEU_CLASSE")[1]  SIZE nTamClas
DEFINE CELL NAME "TRB_NUMNC"       OF oSection1 ALIAS "TRB2" TITLE Left(TitSX3("QEU_NUMNC")[1],nTamNumC) SIZE nTamNumC Picture "99999
DEFINE CELL NAME "TRB_DEMIQI"      OF oSection1 ALIAS "TRB2" TITLE Left(TitSX3("QEU_DEMIQI")[1],12)		SIZE nTamDemi 

DEFINE BREAK oBreak1 OF oSection1 WHEN {|| TRB2->TRB_FORNEC+TRB2->TRB_LOJFOR+TRB2->TRB_PRODUT+DTOS(TRB2->TRB_DTENTR)+TRB2->TRB_LOTE }  TITLE OemToAnsi(STR0019) //"Total de Ncs"

DEFINE FUNCTION oFunc FROM oSection1:Cell("TRB_NUMNC") ;
  					OF oSection1 FUNCTION SUM BREAK oBreak1 TITLE ctotnc NO END SECTION

Return(oReport)

Static Function PrintReport(oReport)
Local cCondAux 	:= " "
Local aCampos	:= {}
Local aTam
Local cArqTemp
Local cChave 	:= ""
Local oQEK 	 	:= oReport:Section(1)
Local cFornec 	:= ""
Local cLojFor 	:= ""
Local cProdut 	:= ""
Local cDtEntr 	:= ""
Local cLote   	:= ""   
Local cSeekQEL  := ""
Local lNFQEL   := IIF(QEL->(FieldPos('QEL_NTFISC')) > 0,.t.,.f.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a expressao para filtrar as Entradas					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par07 == 1
	cCondAux := '.And. (QEK_TIPONF == "N" .Or. QEK_TIPONF == " ")'
ElseIf mv_par07 == 2
	cCondAux := '.And. QEK_TIPONF == "B"'
ElseIf mv_par07 == 3
	cCondAux := '.And. QEK_TIPONF == "D"'
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona em outros arquivos                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QEL")
dbSetOrder(1)
dbSelectArea("QEK")
cKey  := IndexKey()
cCond := 'QEK_FILIAL == "'+xFilial("QEK")+'"'+cCondAux
cCond += '.And. QEK_FORNEC >= "'+mv_par01+'".And. QEK_FORNEC <="'+mv_par02+'"'
cCond += '.And. QEK_PRODUT >= "'+mv_par03+'".And. QEK_PRODUT <="'+mv_par04+'"'
cCond += '.And. Dtos(QEK_DTENTR) >= "'+Dtos(mv_par05)+'".And. Dtos(QEK_DTENTR)<="'+Dtos(mv_par06)+'"'
If !Empty(mv_par08) .And. !Empty(mv_par09)
	cCond += '.And. QEK_NTFISC=="'+mv_par08+'"'
	cCond += '.And. QEK_SERINF=="'+mv_par09+'"'
EndIF

cNomArq := CriaTrab(NIL,.F.)
IndRegua("QEK",cNomArq,cKey,,cCond,STR0015)		//"Selecionando Registros..."
nIndex := RetIndex("QEK")
#IFNDEF TOP
	dbSetIndex(cNomArq+OrdBagExt())
#ENDIF	
dbSetOrder(nIndex+1)
dbGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho.                        			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam:=TamSX3("QEK_FORNEC")
AADD(aCampos,{"TRB_FORNEC", "C",aTam[1],aTam[2]	})
aTam:=TamSX3("QEK_LOJFOR")
AADD(aCampos,{"TRB_LOJFOR", "C",aTam[1],aTam[2]	})
aTam:=TamSX3("QEK_PRODUT")
AADD(aCampos,{"TRB_PRODUT", "C",aTam[1],aTam[2]  })
aTam:=TamSX3("QEK_DTENTR")
AADD(aCampos,{"TRB_DTENTR", "D",aTam[1],aTam[2]  })
aTam:=TamSX3("QEK_LOTE")
AADD(aCampos,{"TRB_LOTE",	 "C",aTam[1],aTam[2]	})
aTam:=TamSX3("QEK_DOCENT")
AADD(aCampos,{"TRB_DOCENT", "C",aTam[1],aTam[2]	})
aTam:=TamSX3("QEL_LAUDO")
AADD(aCampos,{"TRB_LAUDO",	 "C",aTam[1],aTam[2]	})
aTam:=TamSX3("QEU_NAOCON")
AADD(aCampos,{"TRB_NAOCON", "C",aTam[1],aTam[2]	})
aTam:=TamSX3("QEU_CLASSE")
AADD(aCampos,{"TRB_CLASSE", "C",aTam[1],aTam[2]	})
aTam:=TamSX3("QEU_NUMNC")
AADD(aCampos,{"TRB_NUMNC",	 "N",aTam[1],aTam[2]	})
aTam:=TamSX3("QEU_DEMIQI")
AADD(aCampos,{"TRB_DEMIQI", "C",aTam[1],aTam[2]	})
If lNFQEL
	aTam:=TamSX3("QEK_NTFISC")
	AADD(aCampos,{"TRB_NTFISC", "C",aTam[1],aTam[2]	})   
	aTam:=TamSX3("QEK_SERINF")
	AADD(aCampos,{"TRB_SERINF", "C",aTam[1],aTam[2]	})   
	aTam:=TamSX3("QEK_ITEMNF")
	AADD(aCampos,{"TRB_ITEMNF", "C",aTam[1],aTam[2]	})   
	aTam:=TamSX3("QEK_TIPONF")
	AADD(aCampos,{"TRB_TIPONF", "C",aTam[1],aTam[2]	})   
EndIF

cArqTemp := CriaTrab(aCampos)
dbUseArea( .T.,, cArqTemp, "TRB2", , .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ gerar arquivo de Trabalho.            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

QEK->(dbGoTop())
While !QEK->(Eof())
   
	If lNFQEL
		QEL->(dbSetOrder(3))
		cSeekQEL := xFilial("QEL")+QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT+QEK->QEK_NTFISC+QEK->QEK_SERINF+QEK->QEK_ITEMNF+QEK->QEK_TIPONF+;
				Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE+Space(TamSX3("QEL_LABOR")[1])
	Else
		QEL->(dbSetOrder(1))
		cSeekQEL := xFilial("QEL")+QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT+;
				Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE+Space(TamSX3("QEL_LABOR")[1])
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Validacao do filtro da personalizacao  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If !Empty(AllTrim(oQEK:GetAdvplExp("QEK")))
		If !QEK->(&(oQEK:GetAdvplExp("QEK")))
			QEK->(DbSkip())
			loop
		Endif
	Endif				

	If QEL->(dbSeek(cSeekQEL))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica a escolha para Laudo.                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TRB->(dbSeek(QEL->QEL_LAUDO))
		If TRB->(Eof()) .Or. Empty(TRB->TB_OK)
			QEK->(dbSkip())
			Loop
		Endif
		
	EndIf
	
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
		QEU->(dbSetOrder(1))
		If dbSeek(xFilial("QEU")+cChave)
			
			While !Eof() .And. xFilial("QEU") == QEU_FILIAL .And. ;
				cChave == QEU_CODMED
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Validacao do filtro da personalizacao  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty(AllTrim(oQEK:GetAdvplExp("QEU")))
					If !QEU->(&(oQEK:GetAdvplExp("QEU")))
						QEU->(DbSkip())
						loop
					Endif
				Endif				
					
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica a escolha da Classe NC.                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TRB1->(dbSeek(QEU->QEU_CLASSE))
				If TRB1->(Eof()) .Or. Empty(TRB1->TB_OK)
					QEU->(dbSkip())
					Loop				
				Endif
				RecLock("TRB2",.T.)
				Replace TRB_FORNEC		With QEK->QEK_FORNEC
				Replace TRB_LOJFOR		With QEK->QEK_LOJFOR
				Replace TRB_PRODUT		With QEK->QEK_PRODUT
				Replace TRB_DTENTR		With QEK->QEK_DTENTR
				Replace TRB_LOTE		With QEK->QEK_LOTE
				Replace TRB_DOCENT		With QEK->QEK_DOCENT
				Replace TRB_LAUDO		With QEL->QEL_LAUDO
				Replace TRB_NAOCON		With QEU->QEU_NAOCON
				Replace TRB_CLASSE		With QEU->QEU_CLASSE
				Replace TRB_NUMNC		With QEU->QEU_NUMNC
				Replace TRB_DEMIQI		With QEU->QEU_DEMIQI
				If lNFQEL
					Replace TRB_NTFISC		With QEK->QEK_NTFISC
					Replace TRB_SERINF		With QEK->QEK_SERINF 
					Replace TRB_ITEMNF		With QEK->QEK_ITEMNF 
					Replace TRB_TIPONF		With QEK->QEK_TIPONF 
				EndIF
	
				MsUnLock()
				
				dbSelectArea("QEU")
				DbSkip()
				
			EndDo
		EndIf
		
		QER->(dbSkip())
	EndDo
	QEK->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a Integridade dos dados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QEK")
Set Filter to
RetIndex("QEK")
Ferase(cNomArq+OrdBagExt())
dbSetOrder(1)

dbSelectArea("TRB1")
Set Filter to
dbCloseArea()		

dbSelectArea("TRB2")
dbGoTop()

oReport:SetMeter(TRB2->(RecCount()))

While !oReport:Cancel() .And. TRB2->(!Eof())
		
	oReport:IncMeter()	
	
	If oReport:Cancel()
		Exit
	EndIf		


	If  cFornec		  # TRB2->TRB_FORNEC .Or.;
		cLojFor	 	  # TRB2->TRB_LOJFOR .Or.;
		cProdut	 	  # TRB2->TRB_PRODUT .Or.;
		Dtos(cDtEntr) #Dtos(TRB2->TRB_DTENTR) .Or.;
		cLote   	  #  TRB2->TRB_LOTE
		oQEK:Finish()
		oQEK:Init()
		 
		oQEK:Cell("TRB_FORNEC"):Show()
		oQEK:Cell("TRB_PRODUT"):Show()
		oQEK:Cell("TRB_DTENTR"):Show()
		oQEK:Cell("TRB_LOTE")  :Show()
		oQEK:Cell("TRB_LAUDO") :Show()	                           

		cFornec := TRB2->TRB_FORNEC
		cLojFor := TRB2->TRB_LOJFOR
		cProdut := TRB2->TRB_PRODUT
		cDtEntr := TRB2->TRB_DTENTR
		cLote   := TRB2->TRB_LOTE
		        	        
	Else
		oQEK:Cell("TRB_FORNEC"):Hide()
		oQEK:Cell("TRB_PRODUT"):Hide()
		oQEK:Cell("TRB_DTENTR"):Hide()
		oQEK:Cell("TRB_LOTE"):Hide()
		oQEK:Cell("TRB_LAUDO"):Hide()	                           	
    Endif                         
    
	oQEK:Cell("TRB_FORNEC"):SetValue(TRB2->TRB_FORNEC+"-"+TRB2->TRB_LOJFOR)	//Fornecedor-Loja
	oQEK:Cell("TRB_PRODUT"):SetValue(TRB2->TRB_PRODUT)	//Produto
	oQEK:Cell("TRB_DTENTR"):SetValue(TRB2->TRB_DTENTR)	//Dtentr
	oQEK:Cell("TRB_LOTE"):SetValue(TRB2->TRB_LOTE)		//Lote
	oQEK:Cell("TRB_DOCENT"):SetValue(TRB2->TRB_DOCENT)	//DocEntr
	
	If lNFQEL
		QEL->(dbSetOrder(3))
		If QEL->(dbSeek(xFilial("QEL")+TRB2->TRB_FORNEC+TRB2->TRB_LOJFOR+;
				TRB2->TRB_PRODUT+TRB2->TRB_NTFISC+TRB2->TRB_SERINF+TRB2->TRB_ITEMNF+TRB2->TRB_TIPONF+Dtos(TRB2->TRB_DTENTR)+TRB2->TRB_LOTE+;
				Space(TamSX3("QEL_LABOR")[1])))
			oQEK:Cell("TRB_LAUDO"):SetValue(TRB2->TRB_LAUDO)
		EndIf
    Else
		QEL->(dbSetOrder(1))
		If QEL->(dbSeek(xFilial("QEL")+TRB2->TRB_FORNEC+TRB2->TRB_LOJFOR+;
				TRB2->TRB_PRODUT+Dtos(TRB2->TRB_DTENTR)+TRB2->TRB_LOTE+;
				Space(TamSX3("QEL_LABOR")[1])))
			oQEK:Cell("TRB_LAUDO"):SetValue(TRB2->TRB_LAUDO)
		EndIf
    EndIf

	oQEK:Cell("TRB_NAOCON"):SetValue(TRB2->TRB_NAOCON)		//N.Conf.
	oQEK:Cell("TRB_CLASSE"):SetValue(TRB2->TRB_CLASSE)		//Classe
	oQEK:Cell("TRB_NUMNC"):SetValue(TRB2->TRB_NUMNC)		     //N.NCs.
	oQEK:Cell("TRB_DEMIQI"):SetValue(IF(TRB2->TRB_DEMIQI=="S",STR0017,STR0018))	//"Sim"###"Nao"
	oQEK:PrintLine()
	
	TRB2->(dbSkip())
	
EndDo


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga indice e o arquivo de trabalho                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB2")
dbCloseArea()
Ferase(cArqTemp+GetDBExtension())

dbSelectArea("TRB")
dbCloseArea()

Return(NIL)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QIER170  ³ Autor ³ Marcelo Pimentel      ³ Data ³ 26/08/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relat¢rio de Referˆncia Cruzada : NC x Entrada             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaQIE                                                    ³±±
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
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function qier170R3
Local cAlias	:= Alias()
Local cTitulo	:= OemToAnsi(STR0001)	//"Referencia Cruzada : NC x Entrada"
Local cArqTrab

Private cMarca := GetMark()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Funcao para montar o Browse para escolha dos Laudos   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
M170BrwLau(cTitulo,@cArqTrab)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Funcao para montar o Browse para escolha das Classes NC  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
M170BrwCla(cTitulo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta Arquivo Temporario dos Laudos                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
Set Filter to
dbCloseArea()
Ferase(cArqTrab+GetDBExtension())
Ferase(cArqTrab+OrdBagExt())

dbSelectArea(cAlias)
Return NIL

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M170BrwLau ³ Autor ³ Marcelo Pimentel    ³ Data ³ 26/08/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta browse para a escolha dos Laudos - MarkBrowse        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ M170BrwLau(ExpC1,ExpC2,ExpC3)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ qier170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function M170BrwLau(cTitulo,cArqTrab)

Local aStru		:= {}
Local nOpcA		:= 0
Local lRetu		:= .T.
Local aCpos		:= {}
Local oMark
Local oDlg

Private lInverte := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd( aStru,{ "TB_OK"    , "C",2,0} )
Aadd( aStru,{ "TB_CODFAT",	"C",TamSX3("QED_CODFAT")[1],0} )
Aadd( aStru,{ "TB_DESCRI", "C",TamSX3("QED_DESCPO")[1],0} )

cArqTrab := CriaTrab(aStru)
dbUseArea(.T.,,cArqTrab,"TRB",.F.,.F.)
IndRegua("TRB",cArqTrab,"TB_CODFAT",,,STR0002)	//"Indexando Arquivo..."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Redefinicao do acpos para utilizar no MarkBrow               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
acpos := {{"TB_OK"		,"",OemToAnsi(STR0003)},;		//"Ok"
	   	   {"TB_CODFAT"	,"",OemToAnsi(STR0004)},;		//"Fator"
		   {"TB_DESCRI"	,"",OemToAnsi(STR0005)}}		//"Descricao"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Alimenta arquivo temporario dos Laudos                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QED->(dbSetOrder(1))
QED->(dbSeek(xFilial("QED")))
While !QED->(Eof()) .And. QED->QED_FILIAL == xFilial("QED")
	RecLock("TRB",.T.)
	TRB->TB_CODFAT	:= QED->QED_CODFAT
	TRB->TB_DESCRI	:= QED->QED_DESCPO
	QED->(dbSkip())
EndDo

dbSelectArea("TRB")
dbGoTop()
If BOF() .and. EOF()
	HELP(" ",1,"RECNO")
Else
	While .T.
		DEFINE MSDIALOG oDlg TITLE cTitulo From 9,0 To 26,62 OF oMainWnd
		oMark := MsSelect():New("TRB","TB_OK",,acpos,lInverte,cMarca,{20,1,125,250})
		oMark:oBrowse:lCanAllMark:=.T.
		oMark:oBrowse:lHasMark	 :=.T.
		oMark:bMark 			:= {| | M170Escol(cMarca,lInverte,oDlg)}
		oMark:oBrowse:bAllMark	:= {| | M170MarkAll(cMarca,oDlg)}
		ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,If(M170OK(),oDlg:End(),)},{||nOpcA:=0,oDlg:End()})
		If nOpcA <> 1
			lRetu := .f.
		Endif
		Exit
	EndDo
EndIf

Return(lRetu)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M170BrwCla ³ Autor ³ Marcelo Pimentel    ³ Data ³ 26/08/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta browse para a escolha das Classes de NC - MarkBrowse ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ M170BrwCla(ExpC1,ExpC2,ExpL1)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Revisao                                            ³±±
±±³          ³ ExpC2 = Titulo da Janela                                   ³±±
±±³          ³ ExpL1 = Indica se montou o Browse para escolha dos ensaios ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ qier170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function M170BrwCla(cTitulo,cRelease)

Local aStru 	:= {}
Local nOpcA 	:= 0
Local lRetu 	:= .f.
Local cArqTrb1
Local aCpos 	:= {}
Local oMark
Local oDlg

Private lInverte := .F.
Default cRelease :="R3"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QEE")
Aadd( aStru,{ "TB_OK"   	, 	"C",2,0} )
Aadd( aStru,{ "TB_CLASSE"	,	"C",TamSX3("QEE_CLASSE")[1],0} )
Aadd( aStru,{ "TB_DESCRI"  ,  "C",TamSX3("QEE_DESCPO")[1],0} )

cArqTrb1 := CriaTrab(aStru)
dbUseArea(.T.,,cArqTrb1,"TRB1",.F.,.F.)
IndRegua("TRB1",cArqTrb1,"TB_CLASSE",,,STR0002)		//"Indexando Arquivo..."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Redefinicao do acpos para utilizar no MarkBrow               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
acpos := {{"TB_OK"		,"",OemToAnsi(STR0003)},;		//"Ok"
			{"TB_CLASSE"	,"",OemToAnsi(STR0006)},;		//"Classe NC"
			{"TB_DESCRI"	,"",OemToAnsi(STR0005)}}		//"Descricao"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Alimenta arquivo temporario das Classes de Nao Conformidade  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QEE->(dbSetOrder(1))
QEE->(dbSeek(xFilial("QEE")))
While !QEE->(Eof()) .And. QEE->QEE_FILIAL == xFilial("QEE")
	RecLock("TRB1",.T.)
	TRB1->TB_CLASSE	:= QEE->QEE_CLASSE
	TRB1->TB_DESCRI	:= QEE->QEE_DESCPO
	QEE->(dbSkip())
EndDo

dbSelectArea("TRB1")
dbGoTop()
If BOF() .and. EOF()
	HELP(" ",1,"RECNO")
Else
	While .T.
		DEFINE MSDIALOG oDlg TITLE cTitulo From 9,0 To 26,62 OF oMainWnd
		oMark := MsSelect():New("TRB1","TB_OK",,acpos,lInverte,cMarca,{20,1,125,250})
		oMark:oBrowse:lCanAllMark:=.T.
		oMark:oBrowse:lHasMark	 :=.T.
		oMark:bMark 			:= {| | M170Esc1(cMarca,lInverte,oDlg)}
		oMark:oBrowse:bAllMark	:= {| | M170M1All(cMarca,oDlg)}
		ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,If(M170OK(),oDlg:End(),)},{||nOpcA:=0,oDlg:End()})
		If nOpcA == 1
			lRetu := .t.
		Endif
		Exit
	EndDo
EndIf
If lRetu
	// Verifica se escolheu alguma classe
	TRB1->(dbGoTop())   
	IF cRelease=="R4"
		Return(lRetu)
	Else
		M170GerRC()
	Endif
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta Arquivo Temporario Classes de NC                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB1")
Set Filter to
dbCloseArea()
Ferase(cArqTrb1+GetDBExtension())
Ferase(cArqTrb1+OrdBagExt())
Return(lRetu)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M170Escol  ³ Autor ³ Marcelo Pimentel    ³ Data ³ 08/07/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Escolhe os Ensaios                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ qier170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M170Escol(cMarca,lInverte,oDlg)

If IsMark("TB_OK",cMarca,lInverte)
	RecLock("TRB",.F.)
	If !lInverte
		TRB->TB_OK	:= cMarca
	Else
		TRB->TB_OK	:= "  "
	Endif
	MsUnlock()
Else
	RecLock("TRB",.F.)
	If !lInverte
		TRB->TB_OK	:= "  "
	Else
		TRB->TB_OK	:= cMarca
	Endif
	MsUnlock()
Endif
oDlg:Refresh()
Return .T.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M170Esc1   ³ Autor ³ Marcelo Pimentel    ³ Data ³ 08/07/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Escolhe as Classes de NC                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ qier170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M170Esc1(cMarca,lInverte,oDlg)

If IsMark("TB_OK",cMarca,lInverte)
	RecLock("TRB1",.F.)
	If !lInverte
		TRB1->TB_OK	:= cMarca
	Else
		TRB1->TB_OK	:= "  "
	Endif
	MsUnlock()
Else
	RecLock("TRB1",.F.)
	If !lInverte
		TRB1->TB_OK	:= "  "
	Else
		TRB1->TB_OK	:= cMarca
	Endif
	MsUnlock()
Endif
oDlg:Refresh()
Return .T.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M170MarkAll³ Autor ³Marcelo Pimentel     ³ Data ³ 08/07/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inverte os Ensaios Marcados/Desmarcados                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ qier170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M170MarkAll(cMarca,oDlg)
Local nRecno:=Recno()

dbGotop() 
While !Eof()
	RecLock("TRB",.F.)
	If Empty(TRB->TB_OK)
		TRB->TB_OK	:= cMarca
	Else
		TRB->TB_OK	:= "  "
	Endif
	MsUnlock()
	dbSkip()
EndDo
dbGoto(nRecno)
oDlg:Refresh()
Return .T.
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M170M1All  ³ Autor ³Marcelo Pimentel     ³ Data ³ 08/07/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inverte as Classes NC Marcadas/Desmarcadas                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ qier170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M170M1All(cMarca,oDlg)
Local nRecno:=Recno()

dbGotop()
While !Eof()
	RecLock("TRB1",.F.)
	If Empty(TRB1->TB_OK)
		TRB1->TB_OK	:= cMarca
	Else
		TRB1->TB_OK	:= "  "
	Endif
	MsUnlock()
	dbSkip()
EndDo
dbGoto(nRecno)
oDlg:Refresh()
Return .T.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M170M1     ³ Autor ³ Marcelo Pimentel    ³ Data ³ 26/08/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Avalia Marca.                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ qier170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M170M1()

dbSelectArea("TRB1")
If LastKey() == K_ENTER
	RecLock("TRB1",.F.)
	TRB1->TB_OK := Iif(Empty(TRB1->TB_OK),cMarca," ")
	MsUnlock()
ElseIf LastKey() == K_ALT_M				// Marca todos
	dbGotop()
	While !Eof()
		RecLock("TRB1",.F.)
		TRB1->TB_OK := cMarca
		MsUnlock()
		dbSkip()
	EndDo
	dbGotop()
ElseIf LastKey() == K_ALT_R				// Remove todas as marcas
	dbGotop()
	While !Eof()
		RecLock("TRB1",.F.)
		TRB1->TB_OK := "  "
		MsUnlock()
		dbSkip()
	EndDo
	dbGotop()
EndIf
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ M170OK   ³ Autor ³ Marcelo Pimentel      ³ Data ³ 06.07.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Mensagem de OK antes de executar o processamento           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ qier170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M170OK()
Return (MsgYesNo(OemToAnsi(STR0007),OemToAnsi(STR0008)))		//"Confirma Sele‡„o?"###"Aten‡„o"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M170GerRC ³ Autor ³ Marcelo Pimentel      ³ Data ³ 26/08/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera Referˆncia Cruzada : NC x Entrada                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ M170GerRC(ExpC1,ExpL1)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ qier170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function M170GerRC()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis do relatorio                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local wnrel
Local cDesc1   :=STR0009	//"Ser„o relacionadas as Nao Conformidades encontradas em cada Entrada."
Local cDesc2   :=""
Local cDesc3   :=""
Local cString  :="QEK"

Private cTitulo	  := STR0010	//"Referencia Cruzada : NC x Entrada"
Private cPerg     := "QER170"
Private cTamanho  := "M"
Private aReturn   := { STR0011, 1,STR0012, 1, 2, 1, "",1 }		//"Zebrado"###"Administracao"
Private cNomeprog := "QIER170",nLastKey := 0
Private cProduto   := CRIAVAR("QEK_PRODUT")

If Len(cProduto)>15
   cTamanho := "G"
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte("QER170",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01            // Do  Fornecedor          	             ³
//³ mv_par02            // At‚ Fornecedor            	         ³
//³ mv_par03            // Do  Produto             	             ³
//³ mv_par04            // At‚ Produto              	         ³
//³ mv_par05            // Da  Data de Entrada     	             ³
//³ mv_par06            // At‚ Data de Entrada     	             ³
//³ mv_par07  			// Considera Entrada? 1)Normal           ³
//³            								  2)Beneficiamento   ³
//³             							  3)Devolucao        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := "QIER170"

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

RptStatus({|lEnd| M170Imp(@lEnd,wnrel,cString,cTitulo)},cTitulo)
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M170IMP  ³ Autor ³ Marcelo Pimentel      ³ Data ³ 26/08/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ qier170			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function M170Imp(lEnd,wnrel,cString,cTitulo)
Local cCbTxt	:= Space(10)
Local nCbCont	:= 0
Local Cabec1	:= ""
Local Cabec2	:= ""
Local cComp		:= GetMV("MV_COMP")
Local cCond 	:= ""
Local cKey		:= ""
Local nIndex	:= ""
Local cNomArq	:= ""
Local cFornec	:= ""
Local cLojFor	:= ""
Local cProdut	:= ""
Local cDtEntr	:= ""
Local cLote		:= ""
Local aCampos	:= {}
Local cArqTemp	:= ""
Local nPosProd
Local nPosDtEnt
Local nTamDtETit
Local nPosLote
Local nPosLaudo
Local nPosNC    
Local nTamNCTit
Local nPosClasse
Local nPosNoNC  
Local nTamNNCTit
Local nPosDemtr
Local aTamSXG  := TamSXG("001")  // Grupo de Fornecedor/Cliente
Local cCondAux := " "
Local nTotNC   := 0
Local lNFQEL   := IIF(QEL->(FieldPos('QEL_NTFISC')) > 0,.t.,.f.)

Cabec1 := STR0013+Dtoc(mv_par05) + STR0014 + Dtoc(mv_par06)		//"Periodo de Entrada : "###" a "

Li    := 80
m_pag := 01
                
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a expressao para filtrar as Entradas					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par07 == 1
	cCondAux := '.And. (QEK_TIPONF == "N" .Or. QEK_TIPONF == " ")'
ElseIf mv_par07 == 2
	cCondAux := '.And. QEK_TIPONF == "B"'
ElseIf mv_par07 == 3
	cCondAux := '.And. QEK_TIPONF == "D"'
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona em outros arquivos                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QEL")
dbSetOrder(1)
dbSelectArea("QEK")
cKey  := IndexKey()
cCond := 'QEK_FILIAL == "'+xFilial("QEK")+'"'+cCondAux
cCond += '.And. QEK_FORNEC >= "'+mv_par01+'".And. QEK_FORNEC <="'+mv_par02+'"'
cCond += '.And. QEK_PRODUT >= "'+mv_par03+'".And. QEK_PRODUT <="'+mv_par04+'"'
cCond += '.And. Dtos(QEK_DTENTR) >= "'+Dtos(mv_par05)+'".And. Dtos(QEK_DTENTR)<="'+Dtos(mv_par06)+'"'
If !Empty(mv_par08) .And. !Empty(mv_par09)
	cCond += '.And.QEK_NTFISC=="'+mv_par08+'"'
	cCond += '.And.QEK_SERINF=="'+mv_par09+'"'
EndIF

cNomArq := CriaTrab(NIL,.F.)
IndRegua("QEK",cNomArq,cKey,,cCond,STR0015)		//"Selecionando Registros..."
nIndex := RetIndex("QEK")
#IFNDEF TOP
	dbSetIndex(cNomArq+OrdBagExt())
#ENDIF	
dbSetOrder(nIndex+1)
dbGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho.                        			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam:=TamSX3("QEK_FORNEC")
AADD(aCampos,{"TRB_FORNEC", "C",aTam[1],aTam[2]	})
aTam:=TamSX3("QEK_LOJFOR")
AADD(aCampos,{"TRB_LOJFOR", "C",aTam[1],aTam[2]	})
aTam:=TamSX3("QEK_PRODUT")
AADD(aCampos,{"TRB_PRODUT", "C",aTam[1],aTam[2]  })
aTam:=TamSX3("QEK_DTENTR")
AADD(aCampos,{"TRB_DTENTR", "D",aTam[1],aTam[2]  })
aTam:=TamSX3("QEK_LOTE")
AADD(aCampos,{"TRB_LOTE",	 "C",aTam[1],aTam[2]	})
aTam:=TamSX3("QEK_DOCENT")
AADD(aCampos,{"TRB_DOCENT", "C",aTam[1],aTam[2]	})
aTam:=TamSX3("QEL_LAUDO")
AADD(aCampos,{"TRB_LAUDO",	 "C",aTam[1],aTam[2]	})
aTam:=TamSX3("QEU_NAOCON")
AADD(aCampos,{"TRB_NAOCON", "C",aTam[1],aTam[2]	})
aTam:=TamSX3("QEU_CLASSE")
AADD(aCampos,{"TRB_CLASSE", "C",aTam[1],aTam[2]	})
aTam:=TamSX3("QEU_NUMNC")
AADD(aCampos,{"TRB_NUMNC",	 "N",aTam[1],aTam[2]	})
aTam:=TamSX3("QEU_DEMIQI")
AADD(aCampos,{"TRB_DEMIQI", "C",aTam[1],aTam[2]	})   
If lNFQEL
	aTam:=TamSX3("QEK_NTFISC")
	AADD(aCampos,{"TRB_NTFISC", "C",aTam[1],aTam[2]	})   
	aTam:=TamSX3("QEK_SERINF")
	AADD(aCampos,{"TRB_SERINF", "C",aTam[1],aTam[2]	})   
	aTam:=TamSX3("QEK_ITEMNF")
	AADD(aCampos,{"TRB_ITEMNF", "C",aTam[1],aTam[2]	})   
	aTam:=TamSX3("QEK_TIPONF")
	AADD(aCampos,{"TRB_TIPONF", "C",aTam[1],aTam[2]	})   
EndIF

cArqTemp := CriaTrab(aCampos)
dbUseArea( .T.,, cArqTemp, "TRB2", , .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da funcao para gerar arquivo de Trabalho.            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GeraTrab()

dbSelectArea("TRB2")
dbGoTop()




//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso nao use o tamanho m¡nimo considero o m x     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aTamSXG[TAMANHO_ATUAL] != aTamSXG[TAMANHO_MIN]

	// 01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123
	//           1         2         3         4         5         6         7         8         9         10        11        12        13
	//"Fornecedor                    Produto         Dt. Entrada Lote           Doc. Entrada    Laudo Nao Conf. Classe NC.No. Demerito IQI"
	//"----------------------------- --------------- ----------- -------------- --------------- ----- --------- ------ ------ ------------"
	// 01234567890123456789-01234567 XXXXXXXXXXXXXXX 99/99/9999  XXXXXXXXXXXXXX XXXXXXXXXXXXXXX   X   XXXXXX       X    99999 XXX
	nPosProd  := 30
	nPosDtEnt := 46
	nTamDtETit:= 11
	nPosLote  := 58
	nPosDoc   := 73
	nPosLaudo := 89
	nPosNC    := 95
	nTamNCTit :=  8
	nPosClasse:=105
	nPosNoNC  :=112
	nTamNNCTit:=  6 
	nPosDemtr :=119		   
	cDetalhe  := "----------------------------- --------------- ----------- -------------- --------------- ----- --------- ------ ------ ------------"

Else

	// 01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123
	//           1         2         3         4         5         6         7         8         9         10        11        12        13
	//"Fornecedor  Produto          Data Entrada  Lote            Doc. Entrada     Laudo  Nao Conform  Classe  No. de NCs  Demerito IQI"
	//"----------  ---------------  ------------  --------------  ---------------  -----  -----------  ------  ----------  ------------"
	// XXXXXX-XX   XXXXXXXXXXXXXXX  99/99/9999    XXXXXXXXXXXXXX  XXXXXXXXXXXXXXX    X    XXXXXX         X     99999       XXX
	nPosProd  := 12
	nPosDtEnt := 29
	nTamDtETit:= 12
	nPosLote  := 43
	nPosDoc   := 59
	nPosLaudo := 76
	nPosNC    := 83
	nTamNCTit := 11
	nPosClasse:= 96
	nPosNoNC  :=104
	nPosDemtr :=116
	nTamNNCTit:= 10
	cDetalhe  := "----------  ---------------  ------------  --------------  ---------------  -----  -----------  ------  ----------  ------------"
EndIf
If Len(cProduto)>15
    nPosProd  := 14
    nPosDtEnt := 45
    nPosLote  := 62
    nPosDoc   := 79
    nPosLaudo := 96
    nPosNC    := 102
    nPosClasse:= 115
    nPosNoNC  := 123
    nPosDemtr := 136
	nTamDtETit:= 12
	nTamNCTit := 11
	nTamNNCTit:= 10
	cDetalhe  := "-----------   ------------------------------ ---------------- --------------  ---------------   ----- -----------  ------  ----------  ------------"
Endif
	
SetRegua(RecCount())
While !EOF()
	
	If lEnd
		@PROW()+1,001 PSAY STR0016		//"CANCELADO PELO OPERADOR"
		Exit
	Endif

	IncRegua()
	If Li > 60
		Cabec(cTitulo,cabec1,cabec2,cNomeprog,cTamanho,cComp)
		
		@Li,000        PSAY TitSX3("QEK_FORNEC")[1]
		@Li,nPosProd   PSAY TitSX3("QEK_PRODUT")[1]
		@Li,nPosDtEnt  PSAY Left(TitSX3("QEK_DTENTR")[1],nTamDtETit)
		@Li,nPosLote   PSAY TitSX3("QEK_LOTE")[1]
		@Li,nPosDoc    PSAY TitSX3("QEK_DOCENT")[1]
		@Li,nPosLaudo  PSAY Left(TitSX3("QEL_LAUDO")[1],5)
		@Li,nPosNC     PSAY Left(TitSX3("QEU_NAOCON")[1],nTamNCTit)
		@Li,nPosClasse PSAY Left(TitSX3("QEU_CLASSE")[1],6)
		@Li,nPosNoNC   PSAY Left(TitSX3("QEU_NUMNC")[1],nTamNNCTit)
		@Li,nPosDemtr  PSAY Left(TitSX3("QEU_DEMIQI")[1],12)
		Li++
		@Li,000 PSAY cDetalhe // "----------  ---------------  ------------  --------------  ---------------  -----  ------------ ------  ----------  ------------"
		Li++

	EndIf

	If cFornec		  # TRB_FORNEC .Or.;
		cLojFor	 	  # TRB_LOJFOR .Or.;
		cProdut	 	  # TRB_PRODUT .Or.;
		Dtos(cDtEntr)#Dtos(TRB_DTENTR) .Or.;
		cLote   	  #  TRB_LOTE
		
		If nTotNC > 0          
       		@Li,00 PSAY STR0019 + Alltrim(STR(nTotNC)) //"Total de NCs : "
       		Li++	
		EndIf
		
		nTotNC := 0
		Li++
		@Li,00        PSAY TRB_FORNEC+"-"+TRB_LOJFOR	//Fornecedor-Loja
		@Li,nPosProd  PSAY TRB_PRODUT	//Produto
		@Li,nPosDtEnt PSAY TRB_DTENTR	//Dtentr
		@Li,nPosLote  PSAY TRB_LOTE		//Lote
		@Li,nPosDoc   PSAY TRB_DOCENT	//DocEntr
		If lNFQEL
			QEL->(dbSetOrder(3))
			If QEL->(dbSeek(xFilial("QEL")+TRB2->TRB_FORNEC+TRB2->TRB_LOJFOR+;
					TRB2->TRB_PRODUT+TRB2->TRB_NTFISC+TRB2->TRB_SERINF+TRB2->TRB_ITEMNF+TRB2->TRB_TIPONF+Dtos(TRB2->TRB_DTENTR)+TRB2->TRB_LOTE+;
					Space(TamSX3("QEL_LABOR")[1])))
				@Li,nPosLaudo+2 PSAY TRB_LAUDO
			EndIf
        Else
			QEL->(dbSetOrder(1))
			If QEL->(dbSeek(xFilial("QEL")+TRB2->TRB_FORNEC+TRB2->TRB_LOJFOR+;
					TRB2->TRB_PRODUT+Dtos(TRB2->TRB_DTENTR)+TRB2->TRB_LOTE+;
					Space(TamSX3("QEL_LABOR")[1])))
				@Li,nPosLaudo+2 PSAY TRB_LAUDO
			EndIf
        EndIf
        
		cFornec := TRB_FORNEC
		cLojFor := TRB_LOJFOR
		cProdut := TRB_PRODUT
		cDtEntr := TRB_DTENTR
		cLote   := TRB_LOTE
	EndIf

	@Li,nPosNC       PSAY TRB_NAOCON		//N.Conf.
	@Li,nPosClasse+3 PSAY TRB_CLASSE		//Classe
	@Li,nPosNoNC     PSAY TRB_NUMNC		Picture "99999" //N.NCs.
	@Li,nPosDemtr    PSAY Iif(TRB_DEMIQI=="S",STR0017,STR0018)	//"Sim"###"Nao"
	Li++
	nTotNC += TRB_NUMNC
	
	TRB2->(dbSkip())
EndDo		

If nTotNC > 0          
	@Li,00 PSAY STR0019 + Alltrim(STR(nTotNC))  //"Total de NCs : "	
EndIf

If Li != 80
	roda(nCbCont,cCbTxt)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga indice e o arquivo de trabalho                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB2")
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
Return(.T.)
            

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
Static Function GeraTrab()
Local cChave   := ""
Local lNFQEL   := IIF(QEL->(FieldPos('QEL_NTFISC')) > 0,.t.,.f.)
Local cSeekQEL := ""

dbGoTop()
SetRegua(RecCount())

While !QEK->(Eof())

	If lNFQEL
		QEL->(dbSetOrder(3))
		cSeekQEL := xFilial("QEL")+QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT+QEK->QEK_NTFISC+QEK->QEK_SERINF+QEK->QEK_ITEMNF+QEK->QEK_TIPONF+;
				Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE+Space(TamSX3("QEL_LABOR")[1])
	Else
		QEL->(dbSetOrder(1))
		cSeekQEL := xFilial("QEL")+QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT+;
				Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE+Space(TamSX3("QEL_LABOR")[1])
	EndIf
	If QEL->(dbSeek(cSeekQEL))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica a escolha para Laudo.                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TRB->(dbSeek(QEL->QEL_LAUDO))
		If TRB->(Eof()) .Or. Empty(TRB->TB_OK)
			QEK->(dbSkip())
			Loop
		Endif
		
	EndIf
	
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
		QEU->(dbSetOrder(1))
		If dbSeek(xFilial("QEU")+cChave)
		
			While !Eof() .And. xFilial("QEU") == QEU_FILIAL .And. ;
				cChave == QEU_CODMED
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica a escolha da Classe NC.                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TRB1->(dbSeek(QEU->QEU_CLASSE))
				If TRB1->(Eof()) .Or. Empty(TRB1->TB_OK)
					QEU->(dbSkip())
					Loop
				Endif
				RecLock("TRB2",.T.)
				Replace TRB_FORNEC		With QEK->QEK_FORNEC
				Replace TRB_LOJFOR		With QEK->QEK_LOJFOR
				Replace TRB_PRODUT		With QEK->QEK_PRODUT
				Replace TRB_DTENTR		With QEK->QEK_DTENTR
				Replace TRB_LOTE			With QEK->QEK_LOTE
				Replace TRB_DOCENT		With QEK->QEK_DOCENT
				Replace TRB_LAUDO			With QEL->QEL_LAUDO
				Replace TRB_NAOCON		With QEU->QEU_NAOCON
				Replace TRB_CLASSE		With QEU->QEU_CLASSE
				Replace TRB_NUMNC			With QEU->QEU_NUMNC
				Replace TRB_DEMIQI		With QEU->QEU_DEMIQI 
				If lNFQEL
					Replace TRB_NTFISC		With QEK->QEK_NTFISC
					Replace TRB_SERINF		With QEK->QEK_SERINF 
					Replace TRB_ITEMNF		With QEK->QEK_ITEMNF 
					Replace TRB_TIPONF		With QEK->QEK_TIPONF 
				EndIF
				MsUnLock()
				
				dbSelectArea("QEU")
				DbSkip()
				
			EndDo
		EndIf
		
		QER->(dbSkip())
	EndDo
	QEK->(dbSkip())
EndDo

Return .T.
