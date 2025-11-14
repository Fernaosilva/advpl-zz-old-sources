#INCLUDE "QIER290.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QIER290   ºAutor  ³Telso Carneiro      º Data ³  09/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatorio NNC X Fornecedor                 				  º±±
±±º          ³ (Versao Relatorio Personalizavel)                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function QIER290()
Local oReport
	

If FindFunction("TRepInUse") .AND. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametros                             ³
	//³ mv_par01  // Data da NNC de										 ³
	//³ mv_par02  // Data da NNC ate									 ³
	//³ mv_par03  // Fornecedor de           	                 		 ³
	//³ mv_par04  // Fornecedor ate           	             			 ³
	//³ mv_par05  // Loja de 	 										 ³
	//³ mv_par06  // Loja ate                               			 ³
	//³ mv_par07  // Produto de 										 ³
	//³ mv_par08  // Produto ate 										 ³
	//³ mv_par09  // Fechamento/NNC										 ³
	//³ mv_par10  // Resposta /NNC 										 ³
	//³ mv_par11  // Considera Entradas? 1)Normal 2)Beneficiamento       ³
	//³ 								 3)Devolucoes				  	 ³      
	//³ mv_par12  // Lista Não Conformidades ?						     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	Pergunte("QER290",.F.)
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	Return QIER290R3()	// Executa versão anterior do fonte
EndIf

Return     


Static Function ReportDef()
Local wnrel	   := "QIER290"
Local cDesc1   := OemToAnsi(STR0001)	//"Ser„o relacionadas as Notificacoes de Nao Conformidades associadas a cada Fornecedor."
Local cTitulo  := OemToAnsi(STR0002)	//"Referencia Cruzada : NNC x Fornecedor"
Local cPerg    := "QER290"
Local aTab	   := {}                
Local oQEK
Local oQEM
Local oQEU
Local cTitNNC	:= TitSX3("QEM_NNC")[1]
Local cTitDTNNC	:= Subs(TitSX3("QEM_DTNNC")[1],1,10)
Local cTitProd	:= TitSX3("QE6_PRODUT")[1]
Local cTitDTent	:= Subs(TitSX3("QEK_DTENTR")[1],1,10)
Local cTitLote	:= TitSX3("QEK_LOTE")[1]
Local cTitDTres	:= Subs(TitSX3("QEM_DTRESP")[1],1,10)
Local cTitDTFec	:= Subs(TitSX3("QEM_DTFECH")[1],1,10)
Local cTitCodCli:= AllTrim(TitSx3("A6_CODCLI")[1])
Local cTitFornec:= AllTrim(TitSx3("QEK_FORNEC")[1]) 
Local cTitLojfor:= AllTrim(TitSx3("QEK_LOJFOR")[1])  
Local cTitNONC  := AllTrim(TitSx3("QEU_NUMNC")[1])
Local nTamCls  	:= TamSX3("QEE_DESCPO")[1]
Local nTamPro  	:= TamSx3("QEM_PRODUTO")[1]+TamSX3("QEM_DESPRO")[1]+1
Local nTamFor  	:= TamSx3("QEK_FORNEC")[1]
Local nTamLoj  	:= TamSx3("QEK_LOJFOR")[1]
Local nTamNnc  	:= TamSx3("QEK_NNC")[1]
Local nTamDtn  	:= TamSx3("QEM_DTNNC")[1]
Local nTamDte  	:= TamSx3("QEK_DTENTR")[1]
Local nTamLot  	:= TamSx3("QEK_LOTE")[1]
Local nTamRep  	:= TamSx3("QEM_DTRESP")[1]
Local nTamFec  	:= TamSx3("QEM_DTFECH")[1]
Local aNcont 	:={}
Private cAliasQEK:= "TRB"
Private cAliasQEU:= "QEU"

DEFINE REPORT oReport NAME wnrel TITLE cTitulo PARAMETER cPerg ACTION {|oReport| PrintReport(oReport)} DESCRIPTION (cDesc1)

DEFINE SECTION oQEK OF oReport TITLE TitSX3("QEK_FORNEC")[1] TABLES "TRB"
DEFINE CELL NAME "FORNEC"      OF oQEK ALIAS "TRB" TITLE cTitFornec SIZE nTamFor
DEFINE CELL NAME "LOJFOR"      OF oQEK ALIAS "TRB" TITLE cTitLojfor SIZE nTamLoj
DEFINE CELL NAME "cDESFOR"     OF oQEK ALIAS "TRB" TITLE TITSX3("A1_NOME")[1] SIZE 100     

DEFINE SECTION oQEM OF oQEK TITLE TitSX3("QEM_NNC")[1] TABLES "TRB"
DEFINE CELL NAME "NNC"     	   OF oQEM ALIAS "TRB" TITLE cTitNNC   SIZE nTamNnc
DEFINE CELL NAME "DTNNC"   	   OF oQEM ALIAS "TRB" TITLE cTitDTNNC SIZE nTamDtn BLOCK {|| STOD(TRB->DTNNC) }
DEFINE CELL NAME "PRODUT"      OF oQEM ALIAS "TRB" TITLE cTitProd  SIZE nTamPro BLOCK {|| TRB->PRODUT+"-"+Posicione("QE6",1,xFilial("QE6")+TRB->PRODUT+Inverte(TRB->REVI),"QE6_DESCPO") }
DEFINE CELL NAME "DTENTR"      OF oQEM ALIAS "TRB" TITLE cTitDTent SIZE nTamDte BLOCK {|| STOD(TRB->DTENTR) }
DEFINE CELL NAME "LOTE"        OF oQEM ALIAS "TRB" TITLE cTitLote  SIZE nTamLot
DEFINE CELL NAME "DTRESP"      OF oQEM ALIAS "TRB" TITLE cTitDTres SIZE nTamRep BLOCK {|| STOD(TRB->DTRESP) }
DEFINE CELL NAME "DTFECH"      OF oQEM ALIAS "TRB" TITLE cTitDTFec SIZE nTamFec BLOCK {|| STOD(TRB->DTFECH) }

DEFINE SECTION oQEU OF oQEM TITLE TitSX3("QEU_NAOCON")[1]
DEFINE CELL NAME "QEU_NAOCON"  OF oQEU ALIAS "" TITLE OemToAnsi(STR0010) BLOCK {|| Posicione("SAG",1,xFilial("SAG")+(TRB)->QEU_NAOCON,"AG_DESCPO")}
DEFINE CELL NAME "QEU_NUMNC"   OF oQEU ALIAS "" 
DEFINE CELL NAME "QEU_CLASSE"  OF oQEU ALIAS "" SIZE nTamCls BLOCK {|| Posicione("QEE",1,xFilial("QEE")+(TRB)->QEU_CLASSE,"QEE_DESCPO") }
DEFINE CELL NAME "QEU_DEMIQI"  OF oQEU ALIAS "" BLOCK {|| IF((TRB)->QEU_DEMIQI=="S",(OemToAnsi(STR0017)),OemToAnsi(STR0018)) } //"Sim"###"Nao"
DEFINE CELL NAME "QEE_PONTOS"  OF oQEU ALIAS "" BLOCK {|| Posicione("QEE",1,xFilial("QEE")+(TRB)->QEU_CLASSE,"QEE_PONTOS") }
DEFINE CELL NAME "REINIC"      OF oQEU ALIAS NIL   TITLE OemToAnsi(STR0014) SIZE 10 BLOCK {|| AADD(aNcont,(TRB)->QEU_NAOCON),y:=-1,aEval(aNcont,{|x| IF(x==(TRB)->QEU_NAOCON,y++,"")}), STR(y,0)+ OemToAnsi(STR0016) }//" a."###"Reincidencia"


DEFINE FUNCTION FROM oQEM:Cell("NNC") OF oQEK FUNCTION COUNT 

Return oReport


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrinºAutor  ³Telso Carneiro      º Data ³  30/05/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Relatorio Personalizavel                                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Qier290()                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
                  
Static Function PrintReport(oReport) 
Local oQEK 		   := oReport:Section(1)
Local oQEM		   := oReport:Section(1):Section(1)
Local oQEU 		   := oReport:Section(1):Section(1):Section(1)
Local aNcont       :={}
Local cCond 	   := ""			
Local cKey         := ""
Local nY           := ""
Local cFornec      := ""
Local cForDesc     := ""

#IFDEF TOP
	Local cQuery		:= "" 
	Local nTAMQEK 		:= TamSx3("QEK_NNC")[1]
	Local cAliasQEK     := GetNextAlias()
	Local cFiltro       := ""
#ELSE
	Local aTam 
	Local nIndex		:= 0
	Local cKeyQEM		:= ""
	Local aCampos		:= {}
	Local cInd			:= ""
	Local cInd2			:= ""
	Local cCondR4       := ""
#ENDIF



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho			       				     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFNDEF TOP
	aTam := TamSX3("QEK_NNC"   ); Aadd(aCampos,{"NNC"	 ,"C",aTam[1],aTam[2]})
	aTam := TamSX3("QEM_DTNNC" ); Aadd(aCampos,{"DTNNC" ,"D",aTam[1],aTam[2]})
	aTam := TamSX3("QEK_PRODUT"); Aadd(aCampos,{"PRODUT","C",aTam[1],aTam[2]})
	aTam := TamSX3("QEK_DTENTR"); Aadd(aCampos,{"DTENTR","D",aTam[1],aTam[2]})
	aTam := TamSX3("QEK_LOTE"  ); Aadd(aCampos,{"LOTE"  ,"C",aTam[1],aTam[2]}) 
	aTam := TamSX3("QEM_DTRESP"); Aadd(aCampos,{"DTRESP","D",aTam[1],aTam[2]})
	aTam := TamSX3("QEM_DTFECH"); Aadd(aCampos,{"DTFECH","D",aTam[1],aTam[2]})
	aTam := TamSX3("QEK_FORNEC"); Aadd(aCampos,{"FORNEC","C",aTam[1],aTam[2]}) 
	aTam := TamSX3("QEK_LOJFOR"); Aadd(aCampos,{"LOJFOR","C",aTam[1],aTam[2]}) 
	aTam := TamSX3("QEK_NNCINV"); Aadd(aCampos,{"NNCINV","C",aTam[1],aTam[2]}) 
	aTam := TamSX3("QE6_DESCPO"); Aadd(aCampos,{"DESCPO","C",aTam[1],aTam[2]}) 
	aTam := TamSX3("QEK_TIPONF"); Aadd(aCampos,{"TIPONF","C",aTam[1],aTam[2]})
	aTam := TamSX3("QEU_NUMNC") ; Aadd(aCampos,{"NUMNC","N",aTam[1],aTam[2]})  
	aTam := TamSX3("QEK_REVI")  ; Aadd(aCampos,{"REVI","C",aTam[1],aTam[2]})  
	
	cNomArq := CriaTrab(aCampos,.T.)
	dbUseArea( .T.,, cNomArq, "TRB", .F., .F. )
	IndRegua ( "TRB",cNomArq,"FORNEC+LOJFOR+NNCINV",,,STR0007)		//"SelecionANDo Registros..."
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Trabalha os dados dos arquivos gerados pela TCQuery     	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("QE6")
	dbSetOrder(1)
	dbSelectArea("QEM")
	dbSetOrder(1)
	dbSelectArea("QEK")
	dbSetOrder(1)

	cInd := Criatrab(Nil,.F.)
	dbSelectArea("QEM")
	cKeyQEM	:= IndexKey()
	cCond	:= 'QEM_FILIAL == "'+xFilial("QEM")+'" .AND.'
	cCond	+= 'Dtos(QEM_DTNNC) >= "'+Dtos(mv_par01)+'" .AND. Dtos(QEM_DTNNC) <= "'+ Dtos(mv_par02)+'"'
	
	If mv_par09 == 1
		cCond += ' .AND. Dtos(QEM_DTFECH) <> "'+ Space(Len(Dtos(QEM_DTFECH)))+'"'
	ElseIf mv_par09 == 2	
		cCond += ' .AND. Dtos(QEM_DTFECH) == "'+ Space(Len(Dtos(QEM_DTFECH)))+'"'
	EndIf
	
	If mv_par10 == 1
		cCond += ' .AND. Dtos(QEM_DTRESP) <> "'+ Space(Len(Dtos(QEM_DTRESP)))+'"'
	ElseIf mv_par10 == 2	
		cCond += ' .AND. Dtos(QEM_DTRESP) == "'+ Space(Len(Dtos(QEM_DTRESP)))+'"'
	EndIf
	IndRegua("QEM",cInd,cKeyQEM,,cCond,STR0007) //"SelecionANDo Registros..."
	dbGotop()

	cInd2 := Criatrab(Nil,.F.)
	dbSelectArea("QEK")
	cKey  := "QEK_FILIAL+QEK_FORNEC+QEK_LOJFOR+QEK_NNCINV"
	cCond := 'QEK_FILIAL == "'+xFilial("QEK")+'" .AND.'
	If mv_par11 == 1
		cCond += '(QEK_TIPONF == "N" .Or. QEK_TIPONF == " ")'
	ElseIf mv_par11 == 2
		cCond += 'QEK_TIPONF == "B"'
	ElseIf mv_par11 == 3
		cCond += 'QEK_TIPONF == "D"'
	EndIf

	cCond += '.AND. QEK_FORNEC >= "'+mv_par03+'".AND. QEK_FORNEC <="'+mv_par04+'"'
	cCond += '.AND. QEK_LOJFOR >= "'+mv_par05+'".AND. QEK_LOJFOR <="'+mv_par06+'"'
	cCond += '.AND. QEK_PRODUT >= "'+mv_par07+'".AND. QEK_PRODUT <="'+mv_par08+'"'
	
	IndRegua("QEK",cInd2,cKey,,cCond,STR0007)		//"SelecionANDo Registros..."
	nIndex := RetIndex("QEK")
	dbSetIndex(cInd2+OrdBagExt())
	dbSetOrder(nIndex+1)


	If !Empty(AllTrim(oReport:Section(1):GetAdvplExp("QEK")))
		cCondR4 += oReport:Section(1):GetAdvplExp("QEk")
	EndIf

	DbGotop()
	While !Eof()
		If QEM->(dbSeek(xFilial("QEM")+QEK->QEK_NNC))

			If !Empty(cCondR4)
				If !QEK->(&(cCondR4))
					QEK->(DbSkip())
					loop
				Endif
			Endif				
		   
			RecLock("TRB",.T. )
			TRB->NNC	:= QEM->QEM_NNC
			TRB->DTNNC	:= QEM->QEM_DTNNC
			TRB->PRODUT	:= QEK->QEK_PRODUT
			TRB->DTENTR	:= QEK->QEK_DTENTR
			TRB->LOTE	:= QEK->QEK_LOTE
			TRB->DTRESP	:= QEM->QEM_DTRESP
			TRB->DTFECH	:= QEM->QEM_DTFECH
			TRB->FORNEC	:= QEK->QEK_FORNEC
			TRB->LOJFOR	:= QEK->QEK_LOJFOR
			TRB->NNCINV	:= QEK->QEK_NNCINV      
			TRB->REVI	:= QEK->QEK_REVI      	
			TRB->DESCPO	:= Posicione("QE6",1,xFilial("QE6")+QEK->QEK_PRODUT+Inverte(QEK->QEK_REVI),"QE6_DESCPO")
			MsUnlock()
		Endif
		dbSelectArea("QEK") 
		dbSkip()
	Enddo			
#ELSE                                                
	
	MakeSqlExpr(oReport:uParam)
		
	cWhere:="% "
	If mv_par11 == 1
		cWhere += "  QEK.QEK_TIPONF IN ('N',' ') AND"
	ElseIf mv_par11 == 2
		cWhere += "  QEK.QEK_TIPONF = 'B' AND"			
	ElseIf mv_par11 == 3
		cWhere += "  QEK.QEK_TIPONF = 'D' AND"			
	EndIf

	If mv_par09 == 1
		cWhere += "  QEM.QEM_DTFECH <> '"+ Space(10)+" AND "
	ElseIf mv_par09 == 2
		cWhere += "  QEM.QEM_DTFECH = '"+ Space(10)+" AND "
	EndIf
	
	If mv_par10 == 1
		cWhere += "  QEM.QEM_DTRESP <> '"+ Space(10)+" AND "
	ElseIf mv_par10 == 2
		cWhere += "  QEM.QEM_DTRESP = '"+ Space(10)+" AND "
	EndIf             	                                

   	cWhere+=" %"

	cFiltro+= cWhere
	
	oQEK:BeginQuery()		
    
		BeginSQL alias "TRB"

		 	SELECT 
			 	QEM.QEM_NNC NNC, QEM.QEM_DTNNC DTNNC, QEK.QEK_PRODUT PRODUT, 
				QEK.QEK_DTENTR DTENTR, QEK.QEK_LOTE LOTE, QEM.QEM_DTRESP DTRESP,
				QEM.QEM_DTFECH DTFECH, QEK.QEK_FORNEC FORNEC, QEK.QEK_LOJFOR LOJFOR, 
				QEK.QEK_NNCINV NNCINV, QEK.QEK_TIPONF TIPONF, QE6.QE6_DESCPO DESCPO, QEK.QEK_REVI REVI
		
			FROM %table:QEK% QEK, %table:QEM% QEM, %table:QE6% QE6
		
			WHERE 
				QEK.QEK_FILIAL  = %xFilial:QEK% AND
				QEM.QEM_FILIAL  = %xFilial:QEM% AND
				QE6.QE6_FILIAL  = %xFilial:QE6% AND 
				QEK.QEK_NNC	<> %Exp:Space(nTAMQEK)% AND
				QEK.QEK_FORNEC Between %Exp:mv_par03%  AND %Exp:mv_par04%  AND 
				QEK.QEK_LOJFOR Between %Exp:mv_par05%  AND %Exp:mv_par06%  AND 
				QEK.QEK_PRODUT Between %Exp:mv_par07%  AND %Exp:mv_par08%  AND 
				QEK.QEK_NNC    = QEM.QEM_NNC AND 							
				QEK.QEK_PRODUT = QE6.QE6_PRODUT AND 
				QEK.QEK_REVI   = QE6.QE6_REVI AND 
				QEM.QEM_DTNNC Between %Exp:Dtos(mv_par01)% AND %Exp:Dtos(mv_par02)%  AND
				%Exp:cFiltro% 	    
				QEK.%notDel% AND
				QEM.%notDel% AND 
				QE6.%notDel% 
				ORDER BY QEK_FORNEC,QEK_LOJFOR,QEK_NNCINV
		EndSql
		oQEK:EndQuery() 
 

#ENDIF 

While TRB->(!EOF())
	
	If oReport:Cancel()
		Exit
	EndIf
	
		If cFornec != TRB->FORNEC .Or.	cLojFor != TRB->LOJFOR
			IF !Empty(cFornec)
				oQEK:Finish()
			Endif
			oQEK:Init()
			cFornec  := TRB->FORNEC
			cLojFor  := TRB->LOJFOR
			oQEK:Cell("FORNEC"):SetValue(cFornec)
			oQEK:Cell("LOJFOR"):SetValue(cLojFor)
			
			
			If TRB->TIPONF $ "BD"
				SA1->(dbSetOrder(1))
				If SA1->(dbSeek(xFilial("SA1")+TRB->FORNEC+TRB->LOJFOR))
					cForDesc	:= SA1->A1_NREDUZ
				EndIf
			Else
				SA2->(dbSetOrder(1))
				If SA2->(dbSeek(xFilial("SA2")+TRB->FORNEC+TRB->LOJFOR))
					cForDesc	:= SA2->A2_NREDUZ
				EndIf
			EndIf
			
			oQEK:Cell("cDESFOR"):SetValue(cForDesc)
			
			
			oQEK:PrintLine()
		EndIf
		aRet      := QER290INC(.T.)
		aNConf    := aRet[1]
		nTotNC    := aRet[2]

		oQEM:Init()
		oQEM:Cell("NNC"):SetValue(TRB->NNC)
		oQEM:Cell("DTNNC"):SetValue(STOD(TRB->DTNNC))
		oQEM:Cell("PRODUT"):SetValue(TRB->PRODUT+"-"+Posicione("QE6",1,xFilial("QE6")+TRB->PRODUT+Inverte(TRB->REVI),"QE6_DESCPO") )
		oQEM:Cell("DTENTR"):SetValue(STOD(TRB->DTENTR))
		oQEM:Cell("LOTE"):SetValue(TRB->LOTE)
		oQEM:Cell("DTRESP"):SetValue(STOD(TRB->DTRESP))
		oQEM:Cell("DTFECH"):SetValue(STOD(TRB->DTFECH))
		oQEM:PrintLine()
		
	If mv_par12==1
			oQEU:Init()
			For nY:=1 to Len(aNConf)
				oQEU:Cell("QEU_NAOCON"):SetValue(aNConf[nY,1])
				oQEU:Cell("QEU_NUMNC"):SetValue(aNConf[nY,2])
				oQEU:Cell("QEU_CLASSE"):SetValue(aNConf[nY,3])
				If aNConf[nY,5] == "S"
					oQEU:Cell("QEU_DEMIQI"):SetValue(OemToAnsi(STR0017)) //"Sim"
				Else
					oQEU:Cell("QEU_DEMIQI"):SetValue(OemToAnsi(STR0018)) //"Nao"
				EndIf
				oQEU:Cell("QEE_PONTOS"):SetValue(aNConf[nY,6])
				oQEU:Cell("REINIC"):SetValue(Eval({|| AADD(aNcont,aNConf[nY,1]),y:=-1,aEval(aNcont,{|x| IF(x==aNConf[nY,1],y++,"")}), STR(y,0)+ OemToAnsi(STR0016) }))  //" a."
				oQEU:PrintLine()
			Next nY
			oQEU:Finish()
			
	EndIF
		oQEM:Finish()
		
		TRB->(dbSkip())
EndDo

dbSelectArea("TRB")
dbCloseArea()	

oQEK:Finish()				
dbSelectArea("QEK")
Set Filter To
RetIndex("QEK")
dbSelectArea("QEM")
Set Filter To
RetIndex("QEM")
dbSelectArea("QER")
Set Filter To
RetIndex("QER")


Return NIL



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QIER290   ³ Autor ³ Antonio Aurelio F C   ³ Data ³ 10/09/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ NNC X Fornecedor                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QIER290(Void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQIE                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ BOPS ³  Motivo da Alteracao 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Vera       ³13/12/99³------³Incluir selecao pela Data da Resposta     ³±±
±±³Paulo Emidio³18/05/00³------³Retirada da Funcao de ajuste do SX1       ³±±
±±³Paulo Emidio³23/05/00³------³Ajustes nos parametros da RPTStatus       ³±±
±±³Paulo Emídio³16/08/00³Melhor³ Revisao e compatibilizacao da funcao     ³±±
±±³            ³        ³      ³ CTOD().                                  ³±±
±±³Paulo Emidio³21/05/01³META  ³ Alterado programa para que possa ser sele³±±
±±³       	   ³		³	   ³ cionado o Tipo da Nota Fiscal de Entrada ³±±
±±³       	   ³		³	   ³ sendo a mesma 1)Normal 2)Beneficiamento  ³±±
±±³       	   ³		³	   ³ 3)Devolucao.							  ³±± 
±±³Cleber Souza³04/07/05³META  ³ Impressao das Nao conormidades relaciona ³±±
±±³       	   ³		³	   ³ das a Notificação impressa.			  ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function QIER290R3()   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis do relatorio                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local wnrel
Local cDesc1   := STR0001	//"Ser„o relacionadas as Notificacoes de Nao Conformidades associadas a cada Fornecedor."
Local cDesc2   := ""
Local cDesc3   := ""
Local cString  := "QEK"
Local cTitulo  := STR0002	//"Referencia Cruzada : NNC x Fornecedor"
Local cPerg    := "QER290"
Local cProg    := "QIER290" 

Private aReturn		:= { STR0003, 1,STR0004, 1, 2, 1, "",1 }		//"Zebrado"###"Administracao"
Private nLastKey	:= 0
Private lEnd		:= .F.
Private cNomArq		:= ""
Private cTamanho    := "M"
Private cProduto     := CRIAVAR("QEK_PRODUT")  

If Len(cProduto)>15
   cTamanho := "G"
Endif 

wnrel := "QIER290"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                             ³
//³ mv_par01  // Data da NNC de										 ³
//³ mv_par02  // Data da NNC ate									 ³
//³ mv_par03  // Fornecedor de           	                 		 ³
//³ mv_par04  // Fornecedor ate           	             			 ³
//³ mv_par05  // Loja de 	 										 ³
//³ mv_par06  // Loja ate                               			 ³
//³ mv_par07  // Produto de 										 ³
//³ mv_par08  // Produto ate 										 ³
//³ mv_par09  // Fechamento/NNC										 ³
//³ mv_par10  // Resposta /NNC 										 ³
//³ mv_par11  // Considera Entradas? 1)Normal 2)Beneficiamento       ³
//³ 								 3)Devolucoes				  	 ³      
//³ mv_par12  // Lista Não Conformidades ?						     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,"",,cTamanho)
If nLastKey == 27
	Set Filter To
	Return .F.
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return .F.
Endif

RptStatus({|| R290Imp(wnrel,cTitulo,cTamanho,cProg)} ,cTitulo)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R290IMP  ³ Autor ³ Antonio Aurelio F C   ³ Data ³ 10/09/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QIER290			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R290Imp(wnrel,cTitulo,cTamanho,cProg)

Local cbTxt 
Local cbCont  :=00
Local cCabec1 :=""
Local cCabec2 :=""
Local cComp   := GetMV("MV_COMP")
Local cFornec := ""
Local cLojFor := ""
Local cForDesc:= ""
Local cProdut := ""
Local cTitNNC	:= TitSX3("QEM_NNC")[1]
Local cTitDTNNC	:= Subs(TitSX3("QEM_DTNNC")[1],1,10)
Local cTitProd	:= TitSX3("QE6_PRODUT")[1]
Local cTitDTent	:= Subs(TitSX3("QEK_DTENTR")[1],1,10)
Local cTitLote	:= TitSX3("QEK_LOTE")[1]
Local cTitDTres	:= Subs(TitSX3("QEM_DTRESP")[1],1,10)
Local cTitDTFec	:= Subs(TitSX3("QEM_DTFECH")[1],1,10)
Local cTitCodCli:= AllTrim(TitSx3("A6_CODCLI")[1])
Local cTitFornec:= AllTrim(TitSx3("QEK_FORNEC")[1])  
Local cTitNONC  := AllTrim(TitSx3("QEU_NUMNC")[1])
Local nTotNCC   := 0  
Local nTotNC    := 0
Local aNConf    := {}      
Local aRet      := {} 
Local nY        := 0   

Private Li := 0

cCabec1 := STR0005+Dtoc(mv_par01) + STR0006 + Dtoc(mv_par02)		//"Periodo de Entrada : "###" a "
cbtxt   := Space(10)
Li      := 80
m_pag   := 01

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Funcao para gerar arquivo de Trabalho		     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QER290Trb()

dbSelectArea("TRB")
dbGoTop()
SetRegua(TRB->(RecCount()))

While TRB->(!EOF())
	IncRegua()
	
	If lEnd
		@PRow()+1,001 PSAY STR0008		//"CANCELADO PELO OPERADOR"
		Exit
	Endif
	cProdut  := AllTrim(TRB->PRODUT)+" - "+AllTrim(TRB->DESCPO)
	
	// 01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123
	//           1         2         3         4         5         6         7         8         9         10        11        12         13
	// Not.N.Conf.  Data da NN Produto                                                    Data Entre No. do Lote     Data Respo Data Fecha
	// ------------ ---------- ---------------------------------------------------------- ---------- --------------- ---------- ----------
	// 012345678901 99/99/1999 012345678901234 - 0123456789012345678901234567890123456789 99/99/1999 012345678901234 99/99/1999 99/99/1999 
	//                         0123456789012345678901234567890123456789
	// 012345678901                          1         2         3         4 

	If Li > 58
		cabec(cTitulo,cCabec1,cCabec2,cProg,cTamanho,cComp)
		Li-- // ajusta a linha
	EndIf
	
	If cFornec != TRB->FORNEC .Or.	cLojFor != TRB->LOJFOR
	
		If nTotNCC > 0 
			Li++
			@Li,000 PSAY STR0009 + Alltrim(Str(nTotNCC))//"Total de NNCs : "
		EndIF
			
	    nTotNCC  := 0
		cFornec  := TRB->FORNEC
		cLojFor  := TRB->LOJFOR

		If TRB->TIPONF $ "BD"
			SA1->(dbSetOrder(1))
			If SA1->(dbSeek(xFilial("SA1")+TRB->FORNEC+TRB->LOJFOR))
				cForDesc	:= cTitCodCli+": "+AllTrim(TRB->FORNEC)+" - "+SA1->A1_LOJA+" - "+SA1->A1_NREDUZ
			EndIf
		Else
			SA2->(dbSetOrder(1))
			If SA2->(dbSeek(xFilial("SA2")+TRB->FORNEC+TRB->LOJFOR))
				cForDesc	:= cTitFornec+": "+AllTrim(TRB->FORNEC)+" - "+SA2->A2_LOJA+" - "+SA2->A2_NREDUZ
			EndIf
		EndIf
		
		If Len(cProduto)>15
			Li+=2
			@Li,000 PSAY cForDesc
			Li+=2
			@Li,000 PSAY cTitNNC
			@Li,013 PSAY cTitDTNNC
			@Li,024 PSAY cTitProd  
			@Li,090 PSAY cTitNONC
			@Li,102 PSAY cTitDTent
			@Li,118 PSAY cTitLote
			@Li,134 PSAY cTitDTres
			@Li,146 PSAY cTitDTFec
			Li++ 
		Else
			Li+=2
			@Li,000 PSAY cForDesc
			Li+=2
			@Li,000 PSAY cTitNNC
			@Li,013 PSAY cTitDTNNC
			@Li,024 PSAY cTitProd  
			@Li,072 PSAY cTitNONC
			@Li,083 PSAY cTitDTent
			@Li,094 PSAY cTitLote
			@Li,110 PSAY cTitDTres
			@Li,121 PSAY cTitDTFec
			Li++  
        Endif
	    If mv_par12==1
				@Li,024 PSAY STR0010  //"Nao Conformidade(s) encontrada(s)"
   	 			@Li,064 PSAY STR0011  //"No."
   	 			@Li,074 PSAY STR0012  //"Classe"
  		  		@Li,097 PSAY STR0013  //"Fator Criticidade"
  		   		@Li,118 PSAY STR0014  //"Reincidencia"	
	    		Li++
        EndIF
        If Len(cProduto)>15	    
			@Li,000 PSAY "------------------------------------------------------------------------------------------------------------------------------------------------------------"
	    Else
			@Li,000 PSAY "-----------------------------------------------------------------------------------------------------------------------------------"
	    Endif
	EndIf
        
    aRet      := QER290INC(.F.) 
	aNConf    := aRet[1]
	nTotNC    := aRet[2]  
		
	Li++
If Len(cProduto)>15
	@Li,000 PSAY TRB->NNC
	@Li,013 PSAY TRB->DTNNC
	@Li,024 PSAY cProdut 
	@Li,090 PSAY Alltrim(Str(nTotNC))
	@Li,102 PSAY TRB->DTENTR
	@Li,118 PSAY TRB->LOTE
	If !Empty(TRB->DTRESP)
		@Li,134 PSAY TRB->DTRESP
	EndIf
	If !Empty(TRB->DTFECH)
		@Li,146 PSAY TRB->DTFECH
	EndIf
Else
	@Li,000 PSAY TRB->NNC
	@Li,013 PSAY TRB->DTNNC
	@Li,024 PSAY cProdut 
	@Li,072 PSAY Alltrim(Str(nTotNC))
	@Li,083 PSAY TRB->DTENTR
	@Li,094 PSAY TRB->LOTE
	If !Empty(TRB->DTRESP)
		@Li,110 PSAY TRB->DTRESP
	EndIf
	If !Empty(TRB->DTFECH)
		@Li,121 PSAY TRB->DTFECH
	EndIf       
Endif
	          
    If mv_par12==1 
       	Li++                                                                                  
    	For nY:=1 to Len(aNConf)
		   	@Li,024 PSAY Alltrim(aNConf[nY,1])
		   	@Li,063 PSAY AllTrim(Str(aNConf[nY,2]))
		   	@Li,073 PSAY aNConf[nY,3]
		   	If aNConf[nY,5] == "S"
				@Li,100 PSAY STR0017 +  AllTrim(aNConf[nY,6]) + STR0015 //"Sim"###" pontos"	
			Else
				@Li,100 PSAY STR0018 //"Nao"
			EndIf
	   		If aNConf[nY,4] > 1
			   	@Li,121 PSAY AllTrim(Str(aNConf[nY,4] - 1)) + STR0016 //" a."
			EndIf
    	   	Li++  
		Next nY 
	EndIF           
	
	nTotNCC++
	TRB->(dbSkip())
EndDo		

If nTotNCC > 0 
	Li++
	@Li,000 PSAY STR0009 + Alltrim(Str(nTotNCC))  //"Total de NNCs : "
EndIF

If Li != 80
	roda(cbCont,cbtxt)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a Integridade dos dados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QEK")
Set Filter To
RetIndex("QEK")
dbSelectArea("TRB")
dbCloseArea()

#IFNDEF TOP
	Ferase(cNomArq+GetDbExtension())
	Ferase(cNomArq+OrdBagExt())
#ENDIF

Set device to Screen
If aReturn[5] == 1
	Set Printer To 
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ QER290Trb³ Autor ³ Marcelo Pimentel      ³ Data ³ 17/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento arquivo de trabalho             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ Sigaqie                       				              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function QER290Trb()
Local cCond 		:= ""			
Local cKey          := ""
#IFDEF TOP
	Local cQuery		:= ""
#ELSE
	Local aTam 
	Local nIndex		:= 0
	Local cKeyQEM		:= ""
	Local aCampos		:= {}
	Local cInd			:= ""
	Local cInd2			:= ""
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho			       				     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFNDEF TOP
	aTam := TamSX3("QEK_NNC"   ); Aadd(aCampos,{"NNC"	 ,"C",aTam[1],aTam[2]})
	aTam := TamSX3("QEM_DTNNC" ); Aadd(aCampos,{"DTNNC" ,"D",aTam[1],aTam[2]})
	aTam := TamSX3("QEK_PRODUT"); Aadd(aCampos,{"PRODUT","C",aTam[1],aTam[2]})
	aTam := TamSX3("QEK_DTENTR"); Aadd(aCampos,{"DTENTR","D",aTam[1],aTam[2]})
	aTam := TamSX3("QEK_LOTE"  ); Aadd(aCampos,{"LOTE"  ,"C",aTam[1],aTam[2]}) 
	aTam := TamSX3("QEM_DTRESP"); Aadd(aCampos,{"DTRESP","D",aTam[1],aTam[2]})
	aTam := TamSX3("QEM_DTFECH"); Aadd(aCampos,{"DTFECH","D",aTam[1],aTam[2]})
	aTam := TamSX3("QEK_FORNEC"); Aadd(aCampos,{"FORNEC","C",aTam[1],aTam[2]}) 
	aTam := TamSX3("QEK_LOJFOR"); Aadd(aCampos,{"LOJFOR","C",aTam[1],aTam[2]}) 
	aTam := TamSX3("QEK_NNCINV"); Aadd(aCampos,{"NNCINV","C",aTam[1],aTam[2]}) 
	aTam := TamSX3("QE6_DESCPO"); Aadd(aCampos,{"DESCPO","C",aTam[1],aTam[2]}) 
	aTam := TamSX3("QEK_TIPONF"); Aadd(aCampos,{"TIPONF","C",aTam[1],aTam[2]})
	aTam := TamSX3("QEU_NUMNC") ; Aadd(aCampos,{"NUMNC","N",aTam[1],aTam[2]})  
	aTam := TamSX3("QEK_REVI")  ; Aadd(aCampos,{"REVI","C",aTam[1],aTam[2]})  
	
	cNomArq := CriaTrab(aCampos,.T.)
	dbUseArea( .T.,, cNomArq, "TRB", .F., .F. )
	IndRegua ( "TRB",cNomArq,"FORNEC+LOJFOR+NNCINV",,,STR0007)		//"SelecionANDo Registros..."
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Trabalha os dados dos arquivos gerados pela TCQuery     	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("QE6")
	dbSetOrder(1)
	dbSelectArea("QEM")
	dbSetOrder(1)
	dbSelectArea("QEK")
	dbSetOrder(1)

	cInd := Criatrab(Nil,.F.)
	dbSelectArea("QEM")
	cKeyQEM	:= IndexKey()
	cCond	:= 'QEM_FILIAL == "'+xFilial("QEM")+'" .AND.'
	cCond	+= 'Dtos(QEM_DTNNC) >= "'+Dtos(mv_par01)+'" .AND. Dtos(QEM_DTNNC) <= "'+ Dtos(mv_par02)+'"'
	
	If mv_par09 == 1
		cCond += ' .AND. Dtos(QEM_DTFECH) <> "'+ Space(Len(Dtos(QEM_DTFECH)))+'"'
	ElseIf mv_par09 == 2	
		cCond += ' .AND. Dtos(QEM_DTFECH) == "'+ Space(Len(Dtos(QEM_DTFECH)))+'"'
	EndIf
	
	If mv_par10 == 1
		cCond += ' .AND. Dtos(QEM_DTRESP) <> "'+ Space(Len(Dtos(QEM_DTRESP)))+'"'
	ElseIf mv_par10 == 2	
		cCond += ' .AND. Dtos(QEM_DTRESP) == "'+ Space(Len(Dtos(QEM_DTRESP)))+'"'
	EndIf
	IndRegua("QEM",cInd,cKeyQEM,,cCond,STR0007) //"SelecionANDo Registros..."
	dbGotop()

	cInd2 := Criatrab(Nil,.F.)
	dbSelectArea("QEK")
	cKey  := "QEK_FILIAL+QEK_FORNEC+QEK_LOJFOR+QEK_NNCINV"
	cCond := 'QEK_FILIAL == "'+xFilial("QEK")+'" .AND.'
	If mv_par11 == 1
		cCond += '(QEK_TIPONF == "N" .Or. QEK_TIPONF == " ")'
	ElseIf mv_par11 == 2
		cCond += 'QEK_TIPONF == "B"'
	ElseIf mv_par11 == 3
		cCond += 'QEK_TIPONF == "D"'
	EndIf

	cCond += '.AND. QEK_FORNEC >= "'+mv_par03+'".AND. QEK_FORNEC <="'+mv_par04+'"'
	cCond += '.AND. QEK_LOJFOR >= "'+mv_par05+'".AND. QEK_LOJFOR <="'+mv_par06+'"'
	cCond += '.AND. QEK_PRODUT >= "'+mv_par07+'".AND. QEK_PRODUT <="'+mv_par08+'"'
	
	
	IndRegua("QEK",cInd2,cKey,,cCond,STR0007)		//"SelecionANDo Registros..."
	nIndex := RetIndex("QEK")
	dbSetIndex(cInd2+OrdBagExt())
	dbSetOrder(nIndex+1)
	DbGotop()
	While !Eof()
		If QEM->(dbSeek(xFilial("QEM")+QEK->QEK_NNC))
			RecLock( "TRB",.T. )
			TRB->NNC	:= QEM->QEM_NNC
			TRB->DTNNC	:= QEM->QEM_DTNNC
			TRB->PRODUT	:= QEK->QEK_PRODUT
			TRB->DTENTR	:= QEK->QEK_DTENTR
			TRB->LOTE	:= QEK->QEK_LOTE
			TRB->DTRESP	:= QEM->QEM_DTRESP
			TRB->DTFECH	:= QEM->QEM_DTFECH
			TRB->FORNEC	:= QEK->QEK_FORNEC
			TRB->LOJFOR	:= QEK->QEK_LOJFOR
			TRB->NNCINV	:= QEK->QEK_NNCINV      
			TRB->REVI	:= QEK->QEK_REVI      	
			TRB->DESCPO	:= Posicione("QE6",1,xFilial("QE6")+QEK->QEK_PRODUT+Inverte(QEK->QEK_REVI),"QE6_DESCPO")
			MsUnlock()
		Endif
		dbSelectArea("QEK") 
		dbSkip()
	Enddo
#ELSE                                                
    cKey   := "QEK_FORNEC+QEK_LOJFOR+QEK_NNCINV"
 	cQuery := "SELECT " + Chr(13)+Chr(10)
 	cQuery += " QEM.QEM_NNC NNC, QEM.QEM_DTNNC DTNNC, QEK.QEK_PRODUT PRODUT, "			+ Chr(13)+Chr(10)
	cQuery += " QEK.QEK_DTENTR DTENTR, QEK.QEK_LOTE LOTE, QEM.QEM_DTRESP DTRESP, "		+ Chr(13)+Chr(10)
	cQuery += " QEM.QEM_DTFECH DTFECH, QEK.QEK_FORNEC FORNEC, QEK.QEK_LOJFOR LOJFOR, "	+ Chr(13)+Chr(10)
	cQuery += " QEK.QEK_NNCINV NNCINV, QEK.QEK_TIPONF TIPONF, QE6.QE6_DESCPO DESCPO, QEK.QEK_REVI REVI"	+ Chr(13)+Chr(10)

	cQuery += "FROM " 								+ Chr(13)+Chr(10)
	cQuery += "	" + RetSQLName("QEM") + " QEM, "	+ Chr(13)+Chr(10)
	cQuery += "	" + RetSQLName("QEK") + " QEK, "	+ Chr(13)+Chr(10)
	cQuery += "	" + RetSQLName("QE6") + " QE6 "		+ Chr(13)+Chr(10)

	cQuery += "Where "  + Chr(13)+Chr(10)
	cQuery += " QEK.QEK_FILIAL  = '" + xFilial("QEK") +"' AND "	+ Chr(13)+Chr(10)
	cQuery += " QEM.QEM_FILIAL  = '" + xFilial("QEM") +"' AND "	+ Chr(13)+Chr(10)
	cQuery += " QE6.QE6_FILIAL  = '" + xFilial("QE6") +"' AND "	+ Chr(13)+Chr(10)

	cQuery += " QEK.QEK_NNC		<> '"+ Space(Len(QEK_NNC))+"' AND "				+ Chr(13)+Chr(10)
	cQuery += " QEK.QEK_FORNEC Between '"+mv_par03+"'AND '" + mv_par04+"' AND "+ Chr(13)+Chr(10)
	cQuery += " QEK.QEK_LOJFOR Between '"+mv_par05+"'AND '" + mv_par06+"' AND "+ Chr(13)+Chr(10)
	cQuery += " QEK.QEK_PRODUT Between '"+mv_par07+"'AND '" + mv_par08+"' AND "+ Chr(13)+Chr(10)
	cQuery += " QEK.QEK_NNC = QEM.QEM_NNC AND "									+ Chr(13)+Chr(10)
	cQuery += " QEK.QEK_PRODUT = QE6.QE6_PRODUT AND "							+ Chr(13)+Chr(10)
	cQuery += " QEK.QEK_REVI = QE6.QE6_REVI AND "												+ Chr(13)+Chr(10)
	cQuery += " QEM.QEM_DTNNC Between '"+Dtos(mv_par01)+"' AND '" +  Dtos(mv_par02)+"' AND "	+ Chr(13)+Chr(10)

	If mv_par09 == 1
		cQuery += " QEM.QEM_DTFECH <> '"+ Space(10)+"' AND "	+ Chr(13)+Chr(10)
	ElseIf mv_par09 == 2
		cQuery += " QEM.QEM_DTFECH = '"+ Space(10)+"' AND "	+ Chr(13)+Chr(10)
	EndIf
	
	If mv_par10 == 1
		cCond += " QEM.QEM_DTRESP <> '"+ Space(10)+"' AND "	+ Chr(13)+Chr(10)
	ElseIf mv_par10 == 2
		cCond += " QEM.QEM_DTRESP = '"+ Space(10)+"' AND "	+ Chr(13)+Chr(10)
	EndIf

	If mv_par11 == 1
		cQuery += " QEK.QEK_TIPONF IN ('N',' ') AND "	+ Chr(13)+Chr(10)
	ElseIf mv_par11 == 2
		cQuery += " QEK.QEK_TIPONF = 'B' AND "			+ Chr(13)+Chr(10)
	ElseIf mv_par11 == 3
		cQuery += " QEK.QEK_TIPONF = 'D' AND "			+ Chr(13)+Chr(10)
	EndIf

	cQuery += " QEK.D_E_L_E_T_ <> '*' AND "	+ Chr(13)+Chr(10)
	cQuery += " QEM.D_E_L_E_T_ <> '*' AND "	+ Chr(13)+Chr(10)
	cQuery += " QE6.D_E_L_E_T_ <> '*' "		+ Chr(13)+Chr(10)
	cQuery += " ORDER BY " + SqlOrder(cKey)
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)
	TcSetField( "TRB", "DTNNC"	,"D")
	TcSetField( "TRB", "DTENTR"	,"D")
	TcSetField( "TRB", "DTRESP"	,"D")
	TcSetField( "TRB", "DTFECH"	,"D")
#ENDIF

Return(.T.)  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QER290INC ºAutor  ³Cleber Souza        º Data ³  07/04/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Pesquisa as Não Conformidades relacionadas a Notificação   º±±
±±º          ³ impressa do relatorio.                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QIER290                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function QER290INC(lR4)

Local cSeek   := ""  
Local aNConf  := {}
Local nTotNC  := 0   
Local nOcor   := 0  
Local cNConf  := ""
Local cChave  := ""   
Local nPosNc  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verif. cada resultado da Entrada se possui NC ou se esta fora espec. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QER")
dbSetOrder(1)
If lR4
	dbSeek(cSeek:=xFilial("QER")+TRB->PRODUT+TRB->REVI+TRB->FORNEC+TRB->LOJFOR+TRB->DTENTR+TRB->LOTE)
Else
	dbSeek(cSeek:=xFilial("QER")+TRB->PRODUT+TRB->REVI+TRB->FORNEC+TRB->LOJFOR+Dtos(TRB->DTENTR)+TRB->LOTE)
Endif
	
While !Eof() .AND. (QER->QER_FILIAL+QER->QER_PRODUT+QER->QER_REVI+QER->QER_FORNEC+QER->QER_LOJFOR+;
	 Dtos(QER->QER_DTENTR)+QER->QER_LOTE) == cSeek
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chave de ligacao com o QEU - Nao Conformidades das Entradas  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cChave := QER->QER_CHAVE
		
	dbSelectArea("QEU")
	dbSetOrder(1)
	If dbSeek(xFilial("QEU")+cChave)
		While !Eof() .AND. xFilial("QEU") == QEU_FILIAL .AND. cChave == QEU_CODMED

			cNConf   := QEU_NAOCON
				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Monta array com nao conformidades encontradas                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SAG->(dbSetOrder(1))
			If SAG->(dbSeek(xFilial("SAG")+cNConf))
				QEE->(dbSetOrder(1))
				If QEE->(dbSeek(xFilial("QEE")+QEU->QEU_CLASSE))  
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Ser  Calculado o nr. de ocorrencias encontradas              ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nOcor := QER290cor(QEU->QEU_NAOCON,TRB->TIPONF)
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Total de Não Conformidades encontradas.						 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nTotNC += QEU->QEU_NUMNC
					
					nPosNc := aScan(aNConf,{|x| x[1] == SAG->AG_DESCPO})  
					If nPosNc > 0 
						aNConf[nPosNc,2] += QEU->QEU_NUMNC
					Else					
			    	   	AADD(aNConf,{SAG->AG_DESCPO,QEU->QEU_NUMNC,QEE->QEE_DESCPO,nOcor,QEU->QEU_DEMIQI,Str(QEE->QEE_PONTOS,2)})
                    EndIf
				EndIf
			Endif           
			dbSelectArea("QEU") 
			dbSetOrder(1)
			DbSkip()
		EndDo
 		nOcor := 0
	EndIF
				
	dbSelectArea("QER")
	dbSetOrder(1)
	dbSkip()

EndDo

Return({aNConf,nTotNC})

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QER290cor  ³ Autor ³ Cleber Souza        ³ Data ³ 05/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula a reicidencia da NC para o Produto e Fornecedor    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QER290cor()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QIER290	                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function QER290cor(cNConf,cTipoNF)
Local nOcor    := 0
Local dDtLimite
Local cFornec  := TRB->FORNEC
Local cLojFor  := TRB->LOJFOR
Local cProdut  := TRB->PRODUT
Local cCh      := ""
Local nDias	   := GetMv("MV_QDIREIN")
Local aAreaQEK := QEK->(GetArea())
Local aAreaQER := QER->(GetArea())
Local aAreaQEU := QEU->(GetArea())

dbSelectArea("QEK")
dbSetOrder(1)
If dbSeek(xFilial("QEK")+TRB->FORNEC+TRB->LOJFOR+TRB->PRODUT+Inverte(TRB->DTENTR)+Inverte(TRB->LOTE)) 
	dDtLimite := (QEK->QEK_DTENTR-nDias)
	While !QEK->(Eof()) .AND. QEK->QEK_FILIAL == xFilial("QEK") .AND. ;
		QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT == cFornec+cLojFor+cProdut
		
		If cTipoNF == " "
			If !(QEK_TIPONF $ "N ")
				QEK->(dbSkip())
				Loop
			EndIf
		Else
			If !(QEK_TIPONF == cTipoNF)
				QEK->(dbSkip())
				Loop
			EndIf
		EndIf
		
		If (QEK->QEK_DTENTR < dDtLimite)
			Exit
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Seleciona os resultados da Entrada                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		QER->(dbSetOrder(1))
		If QER->(dbSeek(xFilial("QER")+QEK->QEK_PRODUT+QEK->QEK_REVI+;
			QEK->QEK_FORNEC+QEK->QEK_LOJFOR+Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE))
			
			While !QER->(Eof()) .AND. QER->QER_FILIAL == xFilial("QER") .AND.;
				QER->QER_PRODUT+QER->QER_REVI+QER->QER_FORNEC+QER->QER_LOJFOR+;
				Dtos(QER->QER_DTENTR)+QER->QER_LOTE == QEK->QEK_PRODUT+QEK->QEK_REVI+;
				QEK->QEK_FORNEC+QEK->QEK_LOJFOR+Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Obtem chave de ligacao da medicao com os outros arquivos     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cCh := QER->QER_CHAVE
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se a medicao tem NC                                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				QEU->(dbSetOrder(1))
				QEU->(dbSeek(xFilial("QEU")+cCh))
				While !QEU->(eof()) .AND. QEU->QEU_FILIAL == xFilial("QEU") .AND.;
					QEU->QEU_CODMED == cCh
					If QEU->QEU_NAOCON == cNConf
						nOcor++
					EndIf
					QEU->(dbSkip())
				EndDo
				
				QER->(dbSkip())
			EndDo
		EndIf
		QEK->(dbSkip())
	EndDo
EndIF

//Retorna a area corrente
RestArea(aAreaQEK)
RestArea(aAreaQER)
RestArea(aAreaQEU)

Return(nOcor)
