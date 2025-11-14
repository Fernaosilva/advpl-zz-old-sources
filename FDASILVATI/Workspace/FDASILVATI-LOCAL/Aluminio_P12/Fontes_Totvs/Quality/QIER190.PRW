#INCLUDE "QIER190.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH"

#DEFINE ESPACO_DISPONIVEL 30

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QIER190   ºAutor  ³Telso Carneiro      º Data ³  19/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Referencia Cruzada : NC x Produto 	      				  º±±
±±º          ³ (Versao Relatorio Personalizavel)                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function QIER190()
Local oReport	

If !FindFunction("TRepInUse") .Or. !TRepInUse()
	Return QIER190R3()	// Executa versão anterior do fonte
Endif               

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Interface de impressao                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("QER190",.F.)
oReport := ReportDef()
oReport:PrintDialog()		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a Integridade dos dados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QEK")
Set Filter to
RetIndex("QEK")
dbSetOrder(1)
	
Return     

Static Function ReportDef()
Local wnrel	   	:= "QIER190"
Local cDesc1   	:= OemToAnSi(STR0001)	//"Ser„o relacionadas as Nao Conformidades associadas a cada Produto"
Local cTitulo  	:= OemToAnSi(STR0002)	//"Referencia Cruzada : NC x Produto"
Local cPerg  	:= "QER190"
Local oReport
Local oSection1		 
Local oBreak1 
Local oBreak2
Local nTamForn	:=TamSX3("QEK_FORNEC")[1]+TamSX3("QEK_LOJFOR")[1]
Local nTamProd	:=TamSX3("QEK_PRODUT")[1]+30
Local nTamDten	:=TamSX3("QEK_DTENTR")[1]
Local nTamLote	:=TamSX3("QEK_LOTE")[1]
Local nTamEnsa	:=TamSX3("QER_ENSAIO")[1]
Local nTamDtMe	:=TamSX3("QER_DTMEDI")[1]
Local nTamNaoC	:=TamSX3("QEU_NAOCON")[1]
Local nTamHRme	:=TamSX3("QER_HRMEDI")[1]
Local nTamNumc	:=TamSX3("QEU_NUMNC")[1]
Local nTamDemi	:=TamSX3("QEU_DEMIQI")[1]
		
DEFINE REPORT oReport NAME wnrel TITLE cTitulo PARAMETER cPerg ACTION {|oReport| PrintReport(oReport)} DESCRIPTION (cDesc1)

DEFINE SECTION oSection1 OF oReport TITLE TitSX3("QEK_FORNEC")[1] TABLES "TRB","QEK","QEU"

DEFINE CELL NAME "TRB_FORNEC"      OF oSection1 ALIAS "TRB" TITLE TitSX3("QEK_FORNEC")[1] 	SIZE nTamForn
DEFINE CELL NAME "TRB_PRODUT"      OF oSection1 ALIAS "TRB" TITLE TitSX3("QEK_PRODUT")[1] 	SIZE nTamProd  LINE BREAK
DEFINE CELL NAME "TRB_DTENTR"      OF oSection1 ALIAS "TRB" TITLE Left(TitSX3("QEK_DTENTR")[1],nTamDten) SIZE nTamDten
DEFINE CELL NAME "TRB_LOTE"        OF oSection1 ALIAS "TRB" TITLE TitSX3("QEK_LOTE")[1] 	SIZE nTamLote
DEFINE CELL NAME "TRB_ENSAIO"      OF oSection1 ALIAS "TRB" TITLE TitSX3("QER_ENSAIO")[1] 	SIZE nTamEnsa
DEFINE CELL NAME "TRB_NAOCON"      OF oSection1 ALIAS "TRB" TITLE Left(TitSX3("QEU_NAOCON")[1],nTamNaoC) SIZE nTamNaoC
DEFINE CELL NAME "TRB_DTMEDI"      OF oSection1 ALIAS "TRB" TITLE TitSX3("QER_DTMEDI")[1]  SIZE nTamDtMe
DEFINE CELL NAME "TRB_HRMEDI"      OF oSection1 ALIAS "TRB" TITLE Left(TitSX3("QER_HRMEDI")[1],5)  		SIZE nTamHRme
DEFINE CELL NAME "TRB_NUMNC"       OF oSection1 ALIAS "TRB" TITLE TitSX3("QEU_NUMNC")[1] SIZE nTamNumC Picture "99999
DEFINE CELL NAME "TRB_DEMIQI"      OF oSection1 ALIAS "TRB" TITLE Left(TitSX3("QEU_DEMIQI")[1],12)		SIZE nTamDemi 

DEFINE BREAK oBreak1 OF oSection1 WHEN {|| TRB_FORNEC+TRB_LOJFOR+TRB_PRODUT+IF(VALTYPE(TRB_DTENTR)=="D",DTOS(TRB_DTENTR),TRB_DTENTR)+TRB_LOTE }  TITLE OemToAnsi(STR0013) //"Total de Ncs"
//DEFINE BREAK oBreak2 OF oSection1 WHEN {|| TRB_PRODUT }  TITLE TitSX3("QEK_PRODUT")[1]+"-"+OemToAnsi(STR0013) //"Total de Ncs"

DEFINE FUNCTION oFunc FROM oSection1:Cell("TRB_NUMNC") ;
					OF oSection1 FUNCTION SUM BREAK oBreak1 TITLE OemToAnsi(STR0013)  NO END SECTION //"Total de Ncs"

//DEFINE FUNCTION oFunc FROM oSection1:Cell("TRB_NUMNC") ;
//					OF oSection1 FUNCTION SUM BREAK oBreak2 TITLE TitSX3("QEK_PRODUT")[1]+"-"+OemToAnsi(STR0013)  NO END SECTION //"Total de Ncs"

Return(oReport)

Static Function PrintReport(oReport)
Local cKey   	:= ""
Local cChave 	:= ""
Local aCampos	:= {}	
Local aTam
Local cArqTemp
Local cCondAux 	:= " "
Local oQEK 	 	:= oReport:Section(1)
Local cFornec 	:= ""
Local cLojFor 	:= ""
Local cProdut 	:= ""
Local cDtEntr 	:= ""
Local cLote   	:= ""
Local cStrUsado := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona em outros arquivos                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QEL")
dbSetOrder(1)
dbSelectArea("SA2")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta expressao para filtrar as Entradas					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par07 == 1     
	cCondAux := '.And. (QEK_TIPONF == "N" .Or. QEK_TIPONF == " ")'
ElseIf mv_par07 == 2
	cCondAux := '.And. QEK_TIPONF == "B"'
ElseIf mv_par07 == 3
	cCondAux := '.And. QEK_TIPONF == "D"'
EndIf                                  
//

dbSelectArea("QEK")
cKey  := IndexKey()
cCond := 'QEK_FILIAL == "'+xFilial("QEK")+'"'+cCondAux
cCond += '.And. Dtos(QEK_DTENTR) >= "'+Dtos(mv_par01)+'".And. Dtos(QEK_DTENTR)<="'+Dtos(mv_par02)+'"'
cCond += '.And. QEK_PRODUT >= "'+mv_par03+'".And. QEK_PRODUT <="'+mv_par04+'"'
cCond += '.And. QEK_REVI   >= "'+mv_par05+'".And. QEK_REVI   <="'+mv_par06+'"' 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Realiza os filtros de usuario                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(AllTrim(oReport:Section(1):GetAdvplExp("QEK")))
	cCond += '.And. QEK->('+oReport:Section(1):GetAdvplExp("QEK")+')'
EndIf

cNomArq := CriaTrab(NIL,.F.)
IndRegua("QEK",cNomArq,cKey,,cCond,STR0007)		//"Selecionando Registros..."
nIndex := RetIndex("QEK")
#IFNDEF TOP
	dbSetIndex(cNomArq+OrdBagExt())
#ENDIF	
dbSetOrder(nIndex+1)
dbGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho.                          			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam:=TamSX3("QEK_FORNEC")
AADD(aCampos,{"TRB_FORNEC",	"C",aTam[1],aTam[2]	})
aTam:=TamSX3("QEK_LOJFOR")
AADD(aCampos,{"TRB_LOJFOR",	"C",aTam[1],aTam[2]	})
aTam:=TamSX3("QEK_PRODUT")
AADD(aCampos,{"TRB_PRODUT",	"C",aTam[1],aTam[2]  })
aTam:=TamSX3("QEK_REVI")
AADD(aCampos,{"TRB_REVI",	"C",aTam[1],aTam[2]	})
aTam:=TamSX3("QEK_DTENTR")
AADD(aCampos,{"TRB_DTENTR", "D",aTam[1],aTam[2]  })
aTam:=TamSX3("QEK_LOTE")
AADD(aCampos,{"TRB_LOTE",	"C",aTam[1],aTam[2]	})
aTam:=TamSX3("QER_ENSAIO")
AADD(aCampos,{"TRB_ENSAIO",	"C",aTam[1],aTam[2]	})
aTam:=TamSX3("QEU_NAOCON")
AADD(aCampos,{"TRB_NAOCON",	"C",aTam[1],aTam[2]	})
aTam:=TamSX3("QER_DTMEDI")
AADD(aCampos,{"TRB_DTMEDI",	"D",aTam[1],aTam[2]	})
aTam:=TamSX3("QER_HRMEDI")
AADD(aCampos,{"TRB_HRMEDI",	"C",aTam[1],aTam[2]	})
aTam:=TamSX3("QEU_NUMNC")
AADD(aCampos,{"TRB_NUMNC",	"N",aTam[1],aTam[2]	})
aTam:=TamSX3("QEU_DEMIQI")
AADD(aCampos,{"TRB_DEMIQI",	"C",aTam[1],aTam[2]	})
	
cArqTemp := CriaTrab(aCampos)
dbUseArea( .T.,, cArqTemp, "TRB", , .F. )


While !QEK->(Eof())

	dbSelectArea("QER")
	dbSetOrder(1)
	dbSeek(xFilial("QER")+QEK->QEK_PRODUT+QEK->QEK_REVI+QEK->QEK_FORNEC+;
			QEK->QEK_LOJFOR+Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE)
			
	While !QER->(Eof()) .And. QER->QER_FILIAL == xFilial("QER") .And.;
		QER->QER_PRODUT+QER->QER_REVI+QER->QER_FORNEC+QER->QER_LOJFOR+;
		Dtos(QER->QER_DTENTR)+QER->QER_LOTE == QEK->QEK_PRODUT+QEK->QEK_REVI+;
		QEK->QEK_FORNEC+QEK->QEK_LOJFOR+Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE
		
		If !Empty(AllTrim(oReport:Section(1):GetAdvplExp("QER")))
			If !QER->(&(oReport:Section(1):GetAdvplExp("QER")))
				QER->(dbSkip())
				Loop
			Endif
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Chave de ligacao com o QEU - Nao Conformidade das Entradas   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cChave := QER->QER_CHAVE
		
		dbSelectArea("QEU")	
		QEU->(dbSetOrder(1))
		If dbSeek(xFilial("QEU")+cChave)
		
			While !Eof() .And. xFilial("QEU") == QEU_FILIAL .And. ;
				cChave == QEU_CODMED

				If !Empty(AllTrim(oReport:Section(1):GetAdvplExp("QEU")))
					If !QEU->(&(oReport:Section(1):GetAdvplExp("QEU")))
						QEU->(DbSkip())
						loop
					Endif
				Endif				
			
				RecLock("TRB",.T.)
				Replace TRB_FORNEC		With QEK->QEK_FORNEC
				Replace TRB_LOJFOR		With QEK->QEK_LOJFOR
				Replace TRB_PRODUT		With QEK->QEK_PRODUT
				Replace TRB_REVI			With QEK->QEK_REVI
				Replace TRB_DTENTR		With QEK->QEK_DTENTR
				Replace TRB_LOTE			With QEK->QEK_LOTE
				Replace TRB_ENSAIO		With QER->QER_ENSAIO
				Replace TRB_NAOCON		With QEU->QEU_NAOCON
				Replace TRB_DTMEDI		With QER->QER_DTMEDI
				Replace TRB_HRMEDI		With QER->QER_HRMEDI
				Replace TRB_NUMNC			With QEU->QEU_NUMNC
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a Integridade dos dados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QEK")
Set Filter to
RetIndex("QEK")
Ferase(cNomArq+OrdBagExt())
dbSetOrder(1)

dbSelectArea("TRB")
dbGoTop()

oReport:SetMeter(TRB->(RecCount()))

oQEK:Init()
While !EOF()

	oReport:IncMeter()	
	
	If oReport:Cancel()
		Exit
	EndIf		

	If cFornec		  # TRB_FORNEC .Or.;
		cLojFor	 	  # TRB_LOJFOR .Or.;
		cProdut	 	  # TRB_PRODUT .Or.;
		(IF(ValType(cDtEntr)=="D",Dtos(cDtEntr),cDtEntr)) #(IF(ValType(TRB_DTENTR)=="D",Dtos(TRB_DTENTR),TRB_DTENTR)) .Or.;
		cLote   	  #  TRB_LOTE

		oQEK:Cell("TRB_FORNEC"):Show()
		oQEK:Cell("TRB_PRODUT"):Show()
		oQEK:Cell("TRB_DTENTR"):Show()
		oQEK:Cell("TRB_LOTE"):Show()	                           

		cFornec := TRB_FORNEC
		cLojFor := TRB_LOJFOR
		cProdut := TRB_PRODUT
		cDtEntr := TRB_DTENTR
		cLote   := TRB_LOTE	        
	Else
		oQEK:Cell("TRB_FORNEC"):Hide()
		oQEK:Cell("TRB_PRODUT"):Hide()
		oQEK:Cell("TRB_DTENTR"):Hide()
		oQEK:Cell("TRB_LOTE"):Hide()	                           	
    Endif                         

   	QE6->(dbSetOrder(1))
	QE6->(dbSeek(xFilial("QE6")+TRB->TRB_PRODUT))
	cStrUsado :=QE6->QE6_DESCPO 
	
	oQEK:Cell("TRB_FORNEC"):SetValue(TRB_FORNEC+"/"+TRB_LOJFOR)//Fornecedor-Loja
	oQEK:Cell("TRB_PRODUT"):SetValue(TRB_PRODUT+cStrUsado)	//Produto
	oQEK:Cell("TRB_DTENTR"):SetValue(TRB_DTENTR)	//Dtentr
	oQEK:Cell("TRB_LOTE"):SetValue(TRB_LOTE)		//Lote
	oQEK:Cell("TRB_ENSAIO"):SetValue(TRB_ENSAIO)	
	oQEK:Cell("TRB_DTMEDI"):SetValue(TRB_DTMEDI )	
	oQEK:Cell("TRB_HRMEDI"):SetValue(TRB_HRMEDI)	
		
	oQEK:Cell("TRB_NAOCON"):SetValue(TRB_NAOCON)		//N.Conf.
	oQEK:Cell("TRB_NUMNC"):SetValue(TRB_NUMNC)		     //N.NCs.
	oQEK:Cell("TRB_DEMIQI"):SetValue(IF(TRB_DEMIQI=="S",STR0011,STR0012))	//"Sim"###"Nao"
	oQEK:PrintLine()
	
	TRB->(dbSkip())
EndDo
oQEK:Finish()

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
±±³Fun‡…o    ³QIER190   ³ Autor ³ Marcelo Pimentel      ³ Data ³ 26/08/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Referˆncia Cruzada : NÆo Conformidade X Produto            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QIER190(Void)                                              ³±±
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
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function QIER190R3()
Local wnrel
Local cDesc1   := STR0001	//"Ser„o relacionadas as Nao Conformidades associadas a cada Produto"
Local cDesc2   := ""
Local cDesc3   := ""
Local cString  := "QEK"
Local cTitulo  := STR0002	//"Referencia Cruzada : NC x Produto"

Private cPerg     := "QER190"
Private cTamanho  := "M"
Private aReturn   := { STR0003, 1,STR0004, 1, 2, 1, "",1 }		//"Zebrado"###"Administracao"
Private cNomeProg := "QIER190"
Private nLastKey  := 0
Private cProdut   := CRIAVAR("QEK_PRODUT") 

If Len(cProdut)>15
   cTamanho := "G"
Endif 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte("QER190",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01            // Da Data de Entrada        	         ³
//³ mv_par02            // At‚ Data de Entrada       	         ³
//³ mv_par03            // Do  Produto             	             ³
//³ mv_par04            // At‚ Produto              	         ³
//³ mv_par05            // Da RevisÆo               	         ³
//³ mv_par06            // At‚ RevisÆo              	         ³
//³ mv_par07            // Considera Entrada 1)Normal 			 ³
//³											 2)Beneficiamento    ³
//³ 										 3)Devolucao         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := "QIER190"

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

RptStatus({|lEnd| R190Imp(@lEnd,wnrel,cString,cTitulo)},cTitulo)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R190IMP  ³ Autor ³ Marcelo Pimentel      ³ Data ³ 26/08/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QIER190			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R190Imp(lEnd,wnrel,cString,cTitulo)

Local cCbTxt  := Space(10)
Local nCbCont := 00
Local Cabec1  := ""
Local Cabec2  := ""
Local cComp   := GetMV("MV_COMP")
Local cCond   := ""
Local cKey    := ""
Local nIndex  := ""
Local cNomArq := ""
Local cFornec := ""
Local cLojFor := ""
Local cDtEntr := ""
Local cLote   := ""
Local aCampos := {}
Local cArqTemp:= ""
Local nTamUsado:= 30
Local cReduz  := ""
Local cStrUsado:=""
Local lNovaLin	:= .T.
Local lAjuste  := .F.
Local cCondAux := " "
Local nTotNNC  := 0

Cabec1 := STR0005+Dtoc(mv_par01) + STR0006 + Dtoc(mv_par02)	//"Periodo de Entrada : "###" a "

Li    := 80
m_pag := 01

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona em outros arquivos                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QEL")
dbSetOrder(1)
dbSelectArea("SA2")
dbSetOrder(1)
dbSelectArea("SA1")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta expressao para filtrar as Entradas					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par07 == 1     
	cCondAux := '.And. (QEK_TIPONF == "N" .Or. QEK_TIPONF == " ")'
ElseIf mv_par07 == 2
	cCondAux := '.And. QEK_TIPONF == "B"'
ElseIf mv_par07 == 3
	cCondAux := '.And. QEK_TIPONF == "D"'
EndIf                                  
//

dbSelectArea("QEK")
cKey  := IndexKey()
cCond := 'QEK_FILIAL == "'+xFilial("QEK")+'"'+cCondAux
cCond += '.And. Dtos(QEK_DTENTR) >= "'+Dtos(mv_par01)+'".And. Dtos(QEK_DTENTR)<="'+Dtos(mv_par02)+'"'
cCond += '.And. QEK_PRODUT >= "'+mv_par03+'".And. QEK_PRODUT <="'+mv_par04+'"'
cCond += '.And. QEK_REVI   >= "'+mv_par05+'".And. QEK_REVI   <="'+mv_par06+'"' 

cNomArq := CriaTrab(NIL,.F.)
IndRegua("QEK",cNomArq,cKey,,cCond,STR0007)		//"Selecionando Registros..."
nIndex := RetIndex("QEK")
#IFNDEF TOP
	dbSetIndex(cNomArq+OrdBagExt())
#ENDIF	
dbSetOrder(nIndex+1)
dbGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho.                          			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam:=TamSX3("QEK_FORNEC")
AADD(aCampos,{"TRB_FORNEC",	"C",aTam[1],aTam[2]	})
aTam:=TamSX3("QEK_LOJFOR")
AADD(aCampos,{"TRB_LOJFOR",	"C",aTam[1],aTam[2]	})
aTam:=TamSX3("QEK_PRODUT")
AADD(aCampos,{"TRB_PRODUT",	"C",aTam[1],aTam[2]})
aTam:=TamSX3("QEK_REVI")
AADD(aCampos,{"TRB_REVI",	"C",aTam[1],aTam[2]	})
aTam:=TamSX3("QEK_DTENTR")
AADD(aCampos,{"TRB_DTENTR", "D",aTam[1],aTam[2]})
aTam:=TamSX3("QEK_LOTE")
AADD(aCampos,{"TRB_LOTE",	"C",aTam[1],aTam[2]	})
aTam:=TamSX3("QER_ENSAIO")
AADD(aCampos,{"TRB_ENSAIO",	"C",aTam[1],aTam[2]	})
aTam:=TamSX3("QEU_NAOCON")
AADD(aCampos,{"TRB_NAOCON",	"C",aTam[1],aTam[2]	})
aTam:=TamSX3("QER_DTMEDI")
AADD(aCampos,{"TRB_DTMEDI",	"D",aTam[1],aTam[2]	})
aTam:=TamSX3("QER_HRMEDI")
AADD(aCampos,{"TRB_HRMEDI",	"C",aTam[1],aTam[2]	})
aTam:=TamSX3("QEU_NUMNC")
AADD(aCampos,{"TRB_NUMNC",	"N",aTam[1],aTam[2]	})
aTam:=TamSX3("QEU_DEMIQI")
AADD(aCampos,{"TRB_DEMIQI",	"C",aTam[1],aTam[2]	})
	
cArqTemp := CriaTrab(aCampos)
dbUseArea( .T.,, cArqTemp, "TRB", , .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da funcao para gerar arquivo de Trabalho.            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GeraTrab()

dbSelectArea("TRB")
dbGoTop()

// 01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123
//           1         2         3         4         5         6         7         8         9         10        11        12         13
//"Fornecedor                     Produto         Data Entrada Lote            Ensaio   Data/Hora Med.   Nao Conform. No. de NCs Dem. IQI
//"------------------------------ --------------- ------------ --------------- -------- ---------------- ------------ ---------- --------
// XXXXXX/XX-XXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXX 99/99/9999   XXXXXXXXXXXXXXX XXXXXXX  99/99/9999-99:99   XXXXXXXX      99999      XXX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso nao utilize tamanho min, ‚ adicionado uma linha com o   ³
//³  restante do Nome Fantasia (NREDUZ).                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// 01234567890123456789/0123-0123 
// 01234567890123456789

SetRegua(RecCount())
While !EOF()
	
	If lEnd
		@PROW()+1,001 PSAY STR0008		//"CANCELADO PELO OPERADOR"
		Exit
	Endif

	IncRegua()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se o tamanho usado for maior do que o espaco dispon¡vel        ³
	//³ entao utiliza mais uma linha para imprimir o restante do nome. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If nTamUsado > ESPACO_DISPONIVEL
		@Li,00 PSAY Substr(cStrUsado,ESPACO_DISPONIVEL+1,ESPACO_DISPONIVEL)
		nTamUsado := 0
		lNovaLin := .T.
		lAjuste  := .T.
	Else
		lAjuste  := .F. // A linha acrescentada nÆo foi aproveitada
	EndIf
	
	If cProdut != TRB_PRODUT .Or. Li > 60
		If Li > 60
			cabec(cTitulo,cabec1,cabec2,cNomeProg,cTamanho,cComp)
		EndIf	
		cFornec := ""
		If lAjuste  // Se a linha nÆo foi aproveitada nÆo ‚ necess rio
			Li++     // pular a linha (lAjuste := .F.).
			lAjuste := .F.
		EndIf
        If nTotNNC> 0 .and. cProdut != TRB_PRODUT  
       		@Li,00 PSAY STR0013 + Alltrim(STR(nTotNNC))  //"Total de NCs : "
            nTotNNC := 0
            Li++ 
        EndIF
		ImpTit()
		lNovaLin := .F.
	EndIf
	
	If cFornec		  != TRB_FORNEC .Or.;
		cLojFor	 	  != TRB_LOJFOR .Or.;
		cProdut	 	  != TRB_PRODUT .Or.;
		Dtos(cDtEntr) != Dtos(TRB_DTENTR) .Or.;
		cLote   		  != TRB_LOTE
		If lNovaLin
			Li++
			If lAjuste  // Verifica se a linha j  foi aproveitada.
				Li++
				lAjuste := .F.
			EndIf
		Else
			lNovaLin := .T.
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Recalculo nTamUsado para cada fornecedor. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If mv_par07 <> 2
			If	SA2->(dbSeek(xFilial("SA2")+TRB->TRB_FORNEC+TRB->TRB_LOJFOR))
				cReduz := "-"+AllTrim(SA2->A2_NREDUZ)
			Else
				cReduz := "" // Se nÆo encontra nÆo imprime nada.
			EndIf
		Else
			If	SA1->(dbSeek(xFilial("SA1")+TRB->TRB_FORNEC+TRB->TRB_LOJFOR))
				cReduz := "-"+AllTrim(SA1->A1_NREDUZ)
			Else
				cReduz := "" // Se nÆo encontra nÆo imprime nada.
			EndIf
		EndIf				

		cStrUsado := AllTrim(TRB_FORNEC)+"/"+;
						 AllTrim(TRB_LOJFOR)+cReduz
		nTamUsado := Len(cStrUsado)
		@Li,00 PSAY Subs(cStrUsado,1,ESPACO_DISPONIVEL) //Fornec+Loja+Nome de Fantasia
		If Len(cProdut)>15
			@Li,31 PSAY TRB_PRODUT	//Produto
			@Li,66 PSAY TRB_DTENTR	//Dtentr
			@Li,79 PSAY TRB_LOTE	//Lote
		Else
		    @Li,31 PSAY TRB_PRODUT	//Produto
			@Li,47 PSAY TRB_DTENTR	//Dtentr
			@Li,60 PSAY TRB_LOTE	//Lote
		Endif
			cFornec := TRB_FORNEC
			cLojFor := TRB_LOJFOR
			cProdut := TRB_PRODUT
			cDtEntr := TRB_DTENTR
			cLote   := TRB_LOTE	
	EndIf
	If Len(cProdut)>15	
		@Li,096 PSAY TRB_ENSAIO	//Nota Fiscal
		@Li,105 PSAY Dtoc(TRB_DTMEDI)+"-"+TRB_HRMEDI		//Data/Hora Medi‡ao
		@Li,124 PSAY TRB_NAOCON				//N.Conf.
		@Li,138 PSAY Str(TRB_NUMNC,TamSx3("QEU_NUMNC")[1])
		@Li,149 PSAY Iif(TRB_DEMIQI=="S",STR0011,STR0012)		//"SIM"###"NAO"
		Li++
		nTotNNC+=TRB_NUMNC
		TRB->(dbSkip())
	Else
	  	@Li,076 PSAY TRB_ENSAIO	//Nota Fiscal
		@Li,085 PSAY Dtoc(TRB_DTMEDI)+"-"+TRB_HRMEDI		//Data/Hora Medi‡ao
		@Li,100 PSAY TRB_NAOCON				//N.Conf.
		@Li,114 PSAY Str(TRB_NUMNC,TamSx3("QEU_NUMNC")[1])
		@Li,125 PSAY Iif(TRB_DEMIQI=="S",STR0011,STR0012)		//"SIM"###"NAO"
		Li++
		nTotNNC+=TRB_NUMNC
		TRB->(dbSkip())	
	Endif	
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se o tamanho usado for maior do que o espaco dispon¡vel        ³
//³ entao utiliza mais uma linha para imprimir o restante do nome. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
If nTamUsado > ESPACO_DISPONIVEL
	If Li > 60
		cabec(cTitulo,cabec1,cabec2,cNomeProg,cTamanho,cComp)
		ImpTit()
	EndIf
	@Li,00 PSAY Substr(cStrUsado,ESPACO_DISPONIVEL+1,ESPACO_DISPONIVEL)
EndIf

If nTotNNC> 0  
	@Li,00 PSAY STR0013 + Alltrim(STR(nTotNNC))  //"Total de NCs : "
EndIF

If Li != 80
	Roda(nCbCont,cCbTxt)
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
Local cChave :=""

dbGoTop()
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
		QEU->(dbSetOrder(1))
		If dbSeek(xFilial("QEU")+cChave)
		
			While !Eof() .And. xFilial("QEU") == QEU_FILIAL .And. ;
				cChave == QEU_CODMED
				
				RecLock("TRB",.T.)
				Replace TRB_FORNEC		With QEK->QEK_FORNEC
				Replace TRB_LOJFOR		With QEK->QEK_LOJFOR
				Replace TRB_PRODUT		With QEK->QEK_PRODUT
				Replace TRB_REVI		With QEK->QEK_REVI
				Replace TRB_DTENTR		With QEK->QEK_DTENTR
				Replace TRB_LOTE		With QEK->QEK_LOTE
				Replace TRB_ENSAIO		With QER->QER_ENSAIO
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

Return .T.


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ImpTit    ³ Autor ³ Antonio Aurelio F C   ³ Data ³ 31.08.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime o sub-cabec. de cada produto.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GeraTrab()                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpTit()

Li++
QE6->(dbSetOrder(1))
QE6->(dbSeek(xFilial("QE6")+TRB->TRB_PRODUT))
@Li,00 PSAY TitSX3("QEK_PRODUT")[1] +": "+TRB_PRODUT +" - "+;
						TRB_REVI+" - "+ QE6->QE6_DESCPO
Li+=2
If Len(cProdut)>15	
	@Li,000 PSAY TitSX3("QEK_FORNEC")[1]
	@Li,031 PSAY TitSX3("QEK_PRODUT")[1]
	@Li,066 PSAY TitSX3("QEK_DTENTR")[1]
	@Li,079 PSAY TitSX3("QEK_LOTE")[1]
	@Li,096 PSAY Left(TitSX3("QER_ENSAIO")[1],8)
	@Li,105 PSAY STR0009	//"Data/Hora Med."
	@Li,124 PSAY TitSX3("QEU_NAOCON")[1]
	@Li,138 PSAY Left(TitSX3("QEU_NUMNC")[1],10)
	@Li,149 PSAY STR0010	//"Dem. IQI"
	Li++
	@Li,000 PSAY "------------------------------ ------------------------------     ------------ ---------------  -------- ----------------   ------------  ---------- --------"
	Li++
Else
	@Li,000 PSAY TitSX3("QEK_FORNEC")[1]
	@Li,031 PSAY TitSX3("QEK_PRODUT")[1]
	@Li,047 PSAY TitSX3("QEK_DTENTR")[1]
	@Li,060 PSAY TitSX3("QEK_LOTE")[1]
	@Li,076 PSAY Left(TitSX3("QER_ENSAIO")[1],8)
	@Li,085 PSAY STR0009	//"Data/Hora Med."
	@Li,100 PSAY TitSX3("QEU_NAOCON")[1]
	@Li,114 PSAY Left(TitSX3("QEU_NUMNC")[1],10)
	@Li,125 PSAY STR0010	//"Dem. IQI"
	Li++
	@Li,000 PSAY "------------------------------ --------------- ------------ --------------- -------- --------------- ------------ ---------- --------"
	Li++
Endif	
Return 		
