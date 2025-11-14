#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "SDIC.CH"

#DEFINE VBOX      070
#DEFINE VSPACE    006
#DEFINE HSPACE    006
#DEFINE HMARGEM   030
#DEFINE VMARGEM   030
#DEFINE MAXITEM   028
#DEFINE MAXITEMP2 070
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PrtNfeSef ³ Autor ³ Eduardo Riera         ³ Data ³16.11.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rdmake de exemplo para impressão da DANFE no formato Retrato³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function PrtNfeSef(cIdEnt)

Local aArea     := GetArea()

Local oDanfe    
Local cTexto := ""

oDanfe 	:= TMSPrinter():New("DANFE - Documento Auxiliar da Nota Fiscal Eletrônica")
oDanfe:SetPortrait()
oDanfe:Setup()
	
RptStatus({|lEnd| DanfeProc(@oDanfe,@lEnd,cIdEnt)},"Imprimindo Danfe...")
DanfeProc(@oDanfe,.T.,cIdEnt)
oDanfe:Preview()

RestArea(aArea)
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³DANFEProc ³ Autor ³ Eduardo Riera         ³ Data ³16.11.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rdmake de exemplo para impressão da DANFE no formato Retrato³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto grafico de impressao                    (OPC) ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function DanfeProc(oDanfe,lEnd,cIdEnt)

Local aArea      := GetArea()
Local aNotas     := {}
Local aXML       := {}
//Local aAutoriza  := {}
Local cNaoAut    := ""

//Local cAliasSF3  := "SF3"
//Local cWhere     := ""
Local cAviso     := ""
Local cErro      := ""
Local cAutoriza  := ""
Local cModalidade:= "" 

//Local lQuery     := .F.

Local nX         := 0

Local oNfe 

Local aPerg := {;
{"NFSIGW","01","Da Nota Fiscal ?",		"?De Factura ?",		"From invoice ?",	"MV_CH1","C",09,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""},;
{"NFSIGW","02","Ate a Nota Fiscal ?",	"?A Factura ?",			"To invoice ?",		"MV_CH2","C",09,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""},;
{"NFSIGW","03","Da Serie ?",			"?De Serie ?",			"From Series ?",	"mv_ch3","C",03,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""},;
{"NFSIGW","04","Tipo de Operacao ?",	"?Tipo de Operacion ?",	"Operation Type ?",	"mv_ch4","N",01,0,2,"C","","mv_par04","NF. Entrada","Factura Entrada","Inflow Invoice","","","NF. Saida","Factura Salida","Outflow Invoice","","","","","","","","","","","","","","","","",""} }

Local cDocIni	:= ""
Local cDocFin	:= ""
Local cSerie	:= ""
Local nTipDoc	:= ""

CreateSX1(aPerg)     

If Pergunte("NFSIGW",.T.)
	
	cDocIni	:= AllTrim(MV_PAR01)
	cDocFin	:= AllTrim(MV_PAR02)
	cSerie	:= MV_PAR03
	nTipDoc	:= MV_PAR04

	//Filtra as NFs do dia - FIRST -  Rafael Almeida - 28/07/2008
	If (nTipDoc == 2) //Saída
		dbSelectArea("SF2")  
		dbSetOrder(1)//F2_FILIAL+F2_DOC+F2_SERIE+F2_PESSOA+F2_TIPO       
			
		dbSelectArea("SD2")
		dbSelectArea(1)//D2_FILIAL+D2_DOC+D2_SERIE+D2_PESSOA+D2_TIPO+D2_ITEM      

		SF2->(dbSeek(xFilial("SF2")+cDocIni+cSerie))
		While 	SF2->(!Eof()) .And. xFilial("SF2") == SF2->F2_FILIAL .And.;
				SF2->F2_SERIE == cSerie .And. SF2->F2_DOC <= cDocFin   
			
			SD2->(dbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA+SF2->F2_TIPO))
			While	(SD2->(!Eof()) .And.; 
					(SF2->F2_DOC == SD2->D2_DOC) 		.And. (SF2->F2_SERIE == SD2->D2_SERIE)	.And.;
					(SF2->F2_PESSOA == SD2->D2_PESSOA)	.And. (SF2->F2_TIPO == SD2->D2_TIPO))			
	
				aadd(aNotas,{})
				aadd(Atail(aNotas),.F.)
				aadd(Atail(aNotas),"S")
				aadd(Atail(aNotas),SF2->F2_EMISSAO)
				aadd(Atail(aNotas),SF2->F2_SERIE)
				aadd(Atail(aNotas),SF2->F2_DOC)
				aadd(Atail(aNotas),SF2->F2_PESSOA)
				
				SD2->(dbSkip())          
							
				If (Len(aNotas) >= 50 .Or. SD2->(Eof()) ) .Or. ((SF2->F2_DOC <> SD2->D2_DOC) .Or. (SF2->F2_SERIE <> SD2->D2_SERIE)	.Or.;
					(SF2->F2_PESSOA <> SD2->D2_PESSOA))    
					aXml := GetXML(cIdEnt,aNotas,@cModalidade)
					For nX := 1 To Len(aNotas)
						If !Empty(aXml[nX])
							cAutoriza := aXML[nX][1] 
							//cAutoriza := "S" //Marreta pq nao consigo resposta da sefaz Rafael 28/07/08
						Else
							cAutoriza := ""
							//cAutoriza := "N" //Marreta pq nao consigo resposta da sefaz Rafael 28/07/08
						EndIf
						If (!Empty(cAutoriza) .Or. cModalidade == "2")
		    			   RecLock("SF2")
		    			   SF2->F2_FIMP := "S"
		    			   MsUnlock()
							cAviso := ""
							cErro  := ""
							oNfe := XmlParser(aXML[nX][2],"_",@cAviso,@cErro)					
							If Empty(cAviso) .And. Empty(cErro)				
							    ImpDet(@oDanfe,oNFe,cAutoriza)					    
							EndIf
						Else				
							cNaoAut += aNotas[nX][04]+aNotas[nX][05]+CRLF			
						EndIf
					Next nX
					aNotas := {}
				EndIf		
			EndDo
	
			SF2->(dbSkip())
			
		EndDo    
	Else         
		dbSelectArea("SF1")  
		dbSetOrder(1)//F1_FILIAL+F1_DOC+F1_SERIE+F1_PESSOA+F1_TIPO       
			
		dbSelectArea("SD1")
		dbSelectArea(1)//D1_FILIAL+D1_DOC+D1_SERIE+D1_PESSOA+D1_TIPO+D1_ITEM      

		SF1->(dbSeek(xFilial("SF1")+cDocIni+cSerie))
		While 	SF1->(!Eof()) .And. xFilial("SF1") == SF1->F1_FILIAL .And.;
				SF1->F1_SERIE == cSerie .And.	SF1->F1_DOC <= cDocFin   
				
			SD1->(dbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO))
			While	(SD1->(!Eof()) .And.; 
					(SF1->F1_DOC == SD1->D1_DOC) 		.And. (SF1->F1_SERIE == SD1->D1_SERIE)	.And.;
					(SF1->F1_PESSOA == SD1->D1_PESSOA)	.And. (SF1->F1_TIPO == SD1->D1_TIPO))			
	
				aadd(aNotas,{})
				aadd(Atail(aNotas),.F.)
				aadd(Atail(aNotas),"E")
				aadd(Atail(aNotas),SF1->F1_EMISSAO)
				aadd(Atail(aNotas),SF1->F1_SERIE)
				aadd(Atail(aNotas),SF1->F1_DOC)
				aadd(Atail(aNotas),SF1->F1_PESSOA)
				SD1->(dbSkip())
				
				If (Len(aNotas) >= 50 .Or. SD1->(Eof())).And.; 
					(SF1->F1_DOC <> SD1->D1_DOC) 		.Or. (SF1->F1_SERIE <> SD1->D1_SERIE)	.Or.;
					(SF1->F1_PESSOA <> SD1->D1_PESSOA)	.Or. (SF1->F1_TIPO <> SD1->D1_TIPO)
					aXml := GetXML(cIdEnt,aNotas,@cModalidade)
					For nX := 1 To Len(aNotas)
						If !Empty(aXml[nX])
							cAutoriza := aXML[nX][1]
						Else
							cAutoriza := ""
						EndIf
						If (!Empty(cAutoriza) .Or. cModalidade == "2")
		    				RecLock("SF1")
		    				SF1->F1_FIMP := "S"
		    				MsUnlock()
							cAviso := ""
							cErro  := ""
							oNfe := XmlParser(aXML[nX][2],"_",@cAviso,@cErro)					
							If Empty(cAviso) .And. Empty(cErro)				
							    ImpDet(@oDanfe,oNFe,cAutoriza)					    
							EndIf
						Else				
							cNaoAut += aNotas[nX][04]+aNotas[nX][05]+CRLF			
						EndIf
					Next nX
					aNotas := {}
				EndIf		
			EndDo
	
			SF1->(dbSkip())
		EndDo    
		
	EndIf
	/*
	dbSelectArea("SF3")
	dbSetOrder(5)
	#IFDEF TOP
		If MV_PAR04==1
			cWhere := "%SubString(SF3.F3_CFO,1,1) < '5' AND SF3.F3_FORMUL='S'%"
		ElseIf MV_PAR04==2
			cWhere := "%SubString(SF3.F3_CFO,1,1) >= '5'%"
		EndIf	
		cAliasSF3 := GetNextAlias()
		lQuery    := .T.
		
		If Empty(cWhere)
	
			BeginSql Alias cAliasSF3
			
			COLUMN F3_ENTRADA AS DATE
			COLUMN F3_DTCANC AS DATE
					
			SELECT	F3_FILIAL,F3_ENTRADA,F3_NFELETR,F3_CFO,F3_FORMUL,F3_NFISCAL,F3_SERIE,F3_CLIEFOR,F3_LOJA,F3_ESPECIE,F3_DTCANC
					FROM %Table:SF3% SF3
					WHERE
					SF3.F3_FILIAL = %xFilial:SF3% AND
					SF3.F3_SERIE = %Exp:MV_PAR03% AND 
					SF3.F3_NFISCAL >= %Exp:MV_PAR01% AND 
					SF3.F3_NFISCAL <= %Exp:MV_PAR02% AND 
					SF3.F3_DTCANC = %Exp:Space(8)% AND
					SF3.%notdel%
			EndSql	
	
		Else
			BeginSql Alias cAliasSF3
			
			COLUMN F3_ENTRADA AS DATE
			COLUMN F3_DTCANC AS DATE
					
			SELECT	F3_FILIAL,F3_ENTRADA,F3_NFELETR,F3_CFO,F3_FORMUL,F3_NFISCAL,F3_SERIE,F3_CLIEFOR,F3_LOJA,F3_ESPECIE,F3_DTCANC
					FROM %Table:SF3% SF3
					WHERE
					SF3.F3_FILIAL = %xFilial:SF3% AND
					SF3.F3_SERIE = %Exp:MV_PAR03% AND 
					SF3.F3_NFISCAL >= %Exp:MV_PAR01% AND 
					SF3.F3_NFISCAL <= %Exp:MV_PAR02% AND 
					%Exp:cWhere% AND 
					SF3.F3_DTCANC = %Exp:Space(8)% AND
					SF3.%notdel%
			EndSql	
		
		EndIf
	
	#ELSE
		MsSeek(xFilial("SF3")+MV_PAR03+MV_PAR01,.T.)
	#ENDIF
	If MV_PAR04==1
		cWhere := "SubStr(F3_CFO,1,1) < '5' .AND. F3_FORMUL=='S'"
	Elseif MV_PAR04==2
		cWhere := "SubStr(F3_CFO,1,1) >= '5'"
	Else
		cWhere := ".T."
	EndIf	
	While !Eof() .And. xFilial("SF3") == (cAliasSF3)->F3_FILIAL .And.;
		(cAliasSF3)->F3_SERIE == MV_PAR03 .And.;
		(cAliasSF3)->F3_NFISCAL >= MV_PAR01 .And.;
		(cAliasSF3)->F3_NFISCAL <= MV_PAR02
		
		dbSelectArea(cAliasSF3)
		If  Empty((cAliasSF3)->F3_DTCANC) .And. &cWhere //.And. AModNot((cAliasSF3)->F3_ESPECIE)=="55"
		
			If (SubStr((cAliasSF3)->F3_CFO,1,1)>="5" .Or. (cAliasSF3)->F3_FORMUL=="S") .And. aScan(aNotas,{|x| x[4]+x[5]+x[6]+x[7]==(cAliasSF3)->F3_SERIE+(cAliasSF3)->F3_NFISCAL+(cAliasSF3)->F3_CLIEFOR+(cAliasSF3)->F3_LOJA})==0
				
				aadd(aNotas,{})
				aadd(Atail(aNotas),.F.)
				aadd(Atail(aNotas),IIF((cAliasSF3)->F3_CFO<"5","E","S"))
				aadd(Atail(aNotas),(cAliasSF3)->F3_ENTRADA)
				aadd(Atail(aNotas),(cAliasSF3)->F3_SERIE)
				aadd(Atail(aNotas),(cAliasSF3)->F3_NFISCAL)
				aadd(Atail(aNotas),(cAliasSF3)->F3_CLIEFOR)
				aadd(Atail(aNotas),(cAliasSF3)->F3_LOJA)
							
			EndIf
		EndIf
		
		dbSelectArea(cAliasSF3)
		dbSkip()
		If lEnd
			Exit
		EndIf	
		If Len(aNotas) >= 50 .Or. 	(cAliasSF3)->(Eof())
			aXml := GetXML(cIdEnt,aNotas,@cModalidade)
			For nX := 1 To Len(aNotas)
				If !Empty(aXml[nX])
					cAutoriza := aXML[nX][1]
				Else
					cAutoriza := ""
				EndIf
				If (!Empty(cAutoriza) .Or. cModalidade == "2")
					If aNotas[nX][02]<"5"
			    		dbSelectArea("SF1")
			    		dbSetOrder(1)
			    		If MsSeek(xFilial("SF1")+aNotas[nX][05]+aNotas[nX][04]+aNotas[nX][06]+aNotas[nX][07]) .And. SF1->(FieldPos("F1_FIMP"))<>0 .And. cModalidade <> "2"
		    			   RecLock("SF1")
		    			   SF1->F1_FIMP := "S"
		    			   MsUnlock()
		    			EndIf
					Else
			    		dbSelectArea("SF2")
			    		dbSetOrder(1)
			    		If MsSeek(xFilial("SF2")+aNotas[nX][05]+aNotas[nX][04]+aNotas[nX][06]+aNotas[nX][07]) .And. cModalidade <> "2"
		    			   RecLock("SF2")
		    			   SF2->F2_FIMP := "S"
		    			   MsUnlock()
		    			EndIf
					EndIf
					cAviso := ""
					cErro  := ""
					oNfe := XmlParser(aXML[nX][2],"_",@cAviso,@cErro)					
					If Empty(cAviso) .And. Empty(cErro)				
					    ImpDet(@oDanfe,oNFe,cAutoriza)					    
					EndIf
				Else				
					cNaoAut += aNotas[nX][04]+aNotas[nX][05]+CRLF			
				EndIf
			Next nX
			aNotas := {}
		EndIf		
		dbSelectArea(cAliasSF3)
	EndDo
	If lQuery
		dbSelectArea(cAliasSF3)
		dbCloseArea()
		dbSelectArea("SF3")
	EndIf*/
	If !Empty(cNaoAut)
		Aviso("SPED","As seguintes notas não foram autorizadas: "+CRLF+CRLF+cNaoAut,{"Ok"},3)
	EndIf
EndIf
RestArea(aArea)
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ ImpDet   ³ Autor ³ Eduardo Riera         ³ Data ³16.11.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Controle de Fluxo do Relatorio.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto grafico de impressao                    (OPC) ³±±
±±³          ³ExpC2: String com o XML da NFe                              ³±±
±±³          ³ExpC3: Codigo de Autorizacao do fiscal                (OPC) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpDet(oDanfe,oNfe,cCodAutSef)

PRIVATE oFont06    := TFont():New("Arial",06,06,,.F.,,,,.T.,.F.)
PRIVATE oFont07N   := TFont():New("Arial",07,07,,.T.,,,,.T.,.F.)
PRIVATE oFont09    := TFont():New("Arial",09,09,,.F.,,,,.T.,.F.)  
PRIVATE oFont10    := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
PRIVATE oFont10n   := TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
PRIVATE oFont11    := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
PRIVATE oFont18N   := TFont():New("Arial",18,18,,.T.,,,,.T.,.F.)

PrtDanfe(@oDanfe,oNfe,cCodAutSef)

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PrtDanfe  ³ Autor ³Eduardo Riera          ³ Data ³16.11.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao do formulario DANFE grafico conforme laytout no   ³±±
±±³          ³formato retrato                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PrtDanfe()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto grafico de impressao                          ³±±
±±³          ³ExpO2: Objeto da NFe                                        ³±±
±±³          ³ExpC3: Codigo de Autorizacao do fiscal                (OPC) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PrtDanfe(oDanfe,oNFE,cCodAutSef)

Local aSitTrib   := {}
Local aTransp    := {}
Local aDest      := {}
Local aFaturas   := {}
Local aItens     := {}
Local aISSQN     := {}
Local aTotais    := {}
Local nHPage     := 0 
Local nPosV      := 0
Local nPosVOld   := 0
Local nPosH      := 0
Local nPosHOld   := 0
Local nAux       := 0
Local nX         := 0
Local nY         := 0
Local nFolha     := 1
Local nFolhas    := 0
Local nItem      := 0
Local nBaseICM   := 0
Local nValICM    := 0
Local nValIPI    := 0
Local nPICM      := 0
Local nPIPI      := 0
Local nFaturas   := 0
Local nVTotal    := 0
Local nQtd       := 0
Local nVUnit     := 0
Local cAux       := ""
Local cSitTrib   := ""
Local aMensagem  := {}
Local lPreview   := .F.
Private oNF        := oNFe:_NFe
Private oEmitente  := oNF:_InfNfe:_Emit
Private oIdent     := oNF:_InfNfe:_IDE
Private oDestino   := oNF:_InfNfe:_Dest
Private oTotal     := oNF:_InfNfe:_Total
Private oTransp    := oNF:_InfNfe:_Transp
Private oDet       := oNF:_InfNfe:_Det
Private oFatura    := IIf(Type("oNF:_InfNfe:_Cobr")=="U",Nil,oNF:_InfNfe:_Cobr)
Private oImposto
nFaturas   := IIf(oFatura<>Nil,IIf(ValType(oNF:_InfNfe:_Cobr:_Dup)=="A",Len(oNF:_InfNfe:_Cobr:_Dup),1),0)
oDet := IIf(ValType(oDet)=="O",{oDet},oDet)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega as variaveis de impressao                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSitTrib,"00")
aadd(aSitTrib,"10")
aadd(aSitTrib,"20")
aadd(aSitTrib,"30")
aadd(aSitTrib,"40")
aadd(aSitTrib,"41")
aadd(aSitTrib,"50")
aadd(aSitTrib,"51")
aadd(aSitTrib,"60")
aadd(aSitTrib,"70")
aadd(aSitTrib,"90")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro Destinatario                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aDest := {oDestino:_EnderDest:_Xlgr:Text+", "+oDestino:_EnderDest:_NRO:Text,;
			oDestino:_EnderDest:_XBairro:Text,;
			IIF(Type("oDestino:_EnderDest:_Cep")=="U","",Transform(oDestino:_EnderDest:_Cep:Text,"@r 99999-999")),;
			oIdent:_DSaiEnt:Text,;
			oDestino:_EnderDest:_XMun:Text,;
			IIF(Type("oDestino:_EnderDest:_fone")=="U","",oDestino:_EnderDest:_fone:Text),;
			oDestino:_EnderDest:_UF:Text,;
			oDestino:_IE:Text,;
			""}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calculo do Imposto                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTotais := {"","","","","","","","","","",""}
aTotais[01] := Transform(Val(oTotal:_ICMSTOT:_vBC:TEXT),"@ze 999,999,999.99")
aTotais[02] := Transform(Val(oTotal:_ICMSTOT:_vICMS:TEXT),"@ze 9,999,999.99")
aTotais[03] := Transform(Val(oTotal:_ICMSTOT:_vBCST:TEXT),"@ze 999,999,999.99")
aTotais[04] := Transform(Val(oTotal:_ICMSTOT:_vST:TEXT),"@ze 9,999,999.99")
aTotais[05] := Transform(Val(oTotal:_ICMSTOT:_vProd:TEXT),"@ze 9,999,999.99")
aTotais[06] := Transform(Val(oTotal:_ICMSTOT:_vFrete:TEXT),"@ze 9,999,999.99")
aTotais[07] := Transform(Val(oTotal:_ICMSTOT:_vSeg:TEXT),"@ze 9,999,999.99")
aTotais[08] := Transform(Val(oTotal:_ICMSTOT:_vDesc:TEXT),"@ze 9,999,999.99")
aTotais[09] := Transform(Val(oTotal:_ICMSTOT:_vOutro:TEXT),"@ze 9,999,999.99")
aTotais[10] := 	Transform(Val(oTotal:_ICMSTOT:_vIPI:TEXT),"@ze 9,999,999.99")
aTotais[11] := 	Transform(Val(oTotal:_ICMSTOT:_vNF:TEXT),"@ze 999,999,999.99")	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro Faturas                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nFaturas > 0
	For nX := 1 To Min(3,nFaturas)
		aadd(aFaturas,{PadR("Titulo",20),PadR("Vencto",15),PadR("Valor",16)})
	Next nX
	For nX := Len(aFaturas)+1 To 3
		aadd(aFaturas,{PadR("",20),PadR("",15),PadR("",20)})
	Next nX
	If nFaturas > 1
		For nX := 1 To nFaturas
			aadd(aFaturas,{PadR(oFatura:_Dup[nX]:_nDup:TEXT,20),PadR(oFatura:_Dup[nX]:_dVenc:TEXT,15),PadR(TransForm(Val(oFatura:_Dup[nX]:_vDup:TEXT),"@e 9999,999,999.99"),16)})
		Next nX
	Else
		aadd(aFaturas,{PadR(oFatura:_Dup:_nDup:TEXT,20),PadR(oFatura:_Dup:_dVenc:TEXT,15),PadR(TransForm(Val(oFatura:_Dup:_vDup:TEXT),"@e 9999,999,999.99"),16)})
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro transportadora                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTransp := {"","1","","","","","","","","","","","","","",""}
If Type("oTransp:_Transporta")<>"U"
	aTransp[01] := IIf(Type("oTransp:_Transporta:_xNome:TEXT")<>"U",oTransp:_Transporta:_xNome:TEXT,"")
	aTransp[02] := IIF(oTransp:_ModFrete:TEXT=="0","1","2")
	aTransp[03] := IIf(Type("oTransp:_Transporta:_RNTC")=="U","",oTransp:_Transporta:_RNTC:TEXT)
	aTransp[04] := IIf(Type("oTransp:_VeicTransp:_Placa:TEXT")<>"U",oTransp:_VeicTransp:_Placa:TEXT,"")
	aTransp[05] := IIf(Type("oTransp:_VeicTransp:_UF:TEXT")<>"U",oTransp:_VeicTransp:_UF:TEXT,"")
	If Type("oTransp:_Transporta:_CNPJ:TEXT")<>"U"
		aTransp[06] := Transform(oTransp:_Transporta:_CNPJ:TEXT,IIf(Len(oTransp:_Transporta:_CNPJ:TEXT)<>14,"@r 999.999.999-99","@r 99.999.999/9999-99"))
	EndIf
	aTransp[07] := IIf(Type("oTransp:_Transporta:_xEnder:TEXT")<>"U",oTransp:_Transporta:_xEnder:TEXT,"")
	aTransp[08] := IIf(Type("oTransp:_Transporta:_xMun:TEXT")<>"U",oTransp:_Transporta:_xMun:TEXT,"")
	aTransp[09] := IIf(Type("oTransp:_Transporta:_UF:TEXT")<>"U",oTransp:_Transporta:_UF:TEXT,"")
	aTransp[10] := IIf(Type("oTransp:_Transporta:_IE:TEXT")<>"U",oTransp:_Transporta:_IE:TEXT,"")
	aTransp[11] := IIf(Type("oTransp:_Vol:_qVol:TEXT")<>"U",oTransp:_Vol:_qVol:TEXT,"")
	aTransp[12] := IIf(Type("oTransp:_Vol:_Esp")=="U","",oTransp:_Vol:_Esp:TEXT)
	aTransp[13] := IIf(Type("oTransp:_Vol:_Marca")=="U","",oTransp:_Vol:_Marca:TEXT)
	aTransp[14] := IIf(Type("oTransp:_Vol:_nVol:TEXT")<>"U",oTransp:_Vol:_nVol:TEXT,"")
	aTransp[15] := IIf(Type("oTransp:_Vol:_PesoB:TEXT")<>"U",oTransp:_Vol:_PesoB:TEXT,"")
	aTransp[16] := IIf(Type("oTransp:_Vol:_PesoL:TEXT")<>"U",oTransp:_Vol:_PesoL:TEXT,"")
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro Dados do Produto / Serviço                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 To Len(oDet)
	nVTotal  := Val(oDet[nX]:_Prod:_vProd:TEXT)-Val(IIF(Type("oDet[nX]:_Prod:_vDesc")=="U","",oDet[nX]:_Prod:_vDesc:TEXT))
	nQtd     := Val(oDet[nX]:_Prod:_qTrib:TEXT)
	nVUnit   := nVTotal / nQtd
	nBaseICM := 0
	nValICM  := 0
	nValIPI  := 0
	nPICM    := 0
	nPIPI    := 0
	oImposto := oDet[nX]
	cSitTrib := ""
	If Type("oImposto:_Imposto")<>"U"
		If Type("oImposto:_Imposto:_ICMS")<>"U"
			For nY := 1 To Len(aSitTrib)
		 		If Type("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY])<>"U"
		 			If Type("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_VBC:TEXT")<>"U"
			 			nBaseICM := Val(&("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_VBC:TEXT"))
			 			nValICM  := Val(&("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_vICMS:TEXT"))
			 			nPICM    := Val(&("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_PICMS:TEXT"))
			 		EndIf
			 		cSitTrib := &("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_ORIG:TEXT")
			 		cSitTrib += &("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_CST:TEXT")
		 		EndIf
			Next nY
		EndIf
		If Type("oImposto:_Imposto:_IPI")<>"U"
			If Type("oImposto:_Imposto:_IPI:_IPITrib:_vIPI:TEXT")<>"U"
				nValIPI := Val(oImposto:_Imposto:_IPI:_IPITrib:_vIPI:TEXT)
			EndIf
			If Type("oImposto:_Imposto:_IPI:_IPITrib:_pIPI:TEXT")<>"U"
				nPIPI   := Val(oImposto:_Imposto:_IPI:_IPITrib:_pIPI:TEXT)
			EndIf
		EndIf
	EndIf
   /*aadd(aItens,{oDet[nX]:_Prod:_cProd:TEXT,;
					SubStr(oDet[nX]:_Prod:_xProd:TEXT,1,25),;
					IIF(Type("oDet[nX]:_Prod:_NCM")=="U","",oDet[nX]:_Prod:_NCM:TEXT),;
					cSitTrib,;
					oDet[nX]:_Prod:_CFOP:TEXT,;
					oDet[nX]:_Prod:_utrib:TEXT,;
					TransForm(nQtd,TM(nQtd,TamSX3("D2_QUANT")[1],TamSX3("D2_QUANT")[2])),;
					TransForm(nVUnit,TM(nVUnit,TamSX3("D2_TOTAL")[1],TamSX3("D2_TOTAL")[2])),;
					TransForm(nVTotal,TM(nVTotal,TamSX3("D2_TOTAL")[1],TamSX3("D2_TOTAL")[2])),;
					TransForm(nBaseICM,TM(nBaseICM,TamSX3("D2_BASEICM")[1],TamSX3("D2_BASEICM")[2])),;
					TransForm(nValICM,TM(nValICM,TamSX3("D2_VALICM")[1],TamSX3("D2_VALICM")[2])),;
					TransForm(nValIPI,TM(nValIPI,TamSX3("D2_VALIPI")[1],TamSX3("D2_BASEIPI")[2])),;
					TransForm(nPICM,TM(nPICM,TamSX3("D2_PICM")[1],TamSX3("D2_PICM")[2])),;
					TransForm(nPIPI,TM(nPIPI,TamSX3("D2_IPI")[1],TamSX3("D2_IPI")[2]))})   */
				
					aadd(aItens,{oDet[nX]:_Prod:_cProd:TEXT,;
								SubStr(oDet[nX]:_Prod:_xProd:TEXT,1,25),;
								IIF(Type("oDet[nX]:_Prod:_NCM")=="U","",oDet[nX]:_Prod:_NCM:TEXT),;
								cSitTrib,;
								oDet[nX]:_Prod:_CFOP:TEXT,;
								oDet[nX]:_Prod:_utrib:TEXT,;                                           
								Transform(nQtd,PesqPict("SD2","D2_QUANT")),;
								Transform(nVUnit,PesqPict("SD2","D2_TOTAL")),;
								Transform(nVTotal,PesqPict("SD2","D2_TOTAL")),;								
								Transform(nBaseICM,PesqPict("SD2","D2_BASEICM")),;								
								Transform(nValICM,PesqPict("SD2","D2_VALICM")),;								
								Transform(nValIPI,PesqPict("SD2","D2_VALIPI")),;								
								Transform(nPICM,PesqPict("SD2","D2_PICM")),;								
								Transform(nPIPI,PesqPict("SD2","D2_IPI"))})   
					
	cAux := AllTrim(SubStr(oDet[nX]:_Prod:_xProd:TEXT,26))
	While !Empty(cAux)
		aadd(aItens,{"",;
					SubStr(cAux,26,25),;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					""})
		cAux := SubStr(cAux,26)
	EndDo
Next nX
For nX := Len(aItens) To MAXITEM-1
		aadd(aItens,{"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					""})
Next nX
nFolhas := 1
If Len(aItens)>30
	nFolhas += Int((Len(aItens)-30)/60)
	If Mod(Len(aItens)-30,60)>0
		nFolhas++
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro ISSQN                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aISSQN := {"","","",""}
If Type("oEmitente:_IM:TEXT")<>"U"
	aISSQN[1] := oEmitente:_IM:TEXT
EndIf
If Type("oTotal:_ISSQN")<>"U"
	/*aISSQN[2] := TransForm(Val(oTotal:_ISSQN:_vServ:TEXT),TM(Val(oTotal:_ISSQN:_vServ:TEXT),TamSx3("D2_TOTAL")[1],TamSx3("D2_TOTAL")[2]))
	aISSQN[3] := TransForm(Val(oTotal:_ISSQN:_vBC:TEXT),TM(Val(oTotal:_ISSQN:_vBC:TEXT),TamSx3("D2_BASEICM")[1],TamSx3("D2_BASEICM")[2]))
	aISSQN[4] := TransForm(Val(oTotal:_ISSQN:_vISS:TEXT),TM(Val(oTotal:_ISSQN:_vISS:TEXT),TamSx3("D2_VALICM")[1],TamSx3("D2_VALICM")[2]))*/
	aISSQN[2] := TransForm(Val(oTotal:_ISSQN:_vServ:TEXT),PesqPict("SD2","D2_TOTAL"))
	aISSQN[3] := TransForm(Val(oTotal:_ISSQN:_vBC:TEXT),PesqPict("SD2","D2_BASEICM"))
	aISSQN[4] := TransForm(Val(oTotal:_ISSQN:_vISS:TEXT),PesqPict("SD2","D2_VALICM"))

EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro de informacoes complementares                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aMensagem := {}
If Type("oNF:_InfNfe:_infAdic:_infAdFisco:TEXT")<>"U"
	cAux := oNF:_InfNfe:_infAdic:_infAdFisco:TEXT
	While !Empty(cAux)
		aadd(aMensagem,SubStr(cAux,1,90))
		cAux := SubStr(cAux,91)
	EndDo
EndIf
If Type("oNF:_InfNfe:_infAdic:_infCpl:TEXT")<>"U"
	cAux := oNF:_InfNfe:_infAdic:_InfCpl:TEXT
	While !Empty(cAux)
		aadd(aMensagem,SubStr(cAux,1,90))
		cAux := SubStr(cAux,91)
	EndDo
EndIf
//If !Empty(cCodAutSef)
//	aadd(aMensagem,"Protocolo: "+cCodAutSef)
//EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializacao do objeto grafico                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If oDanfe == Nil
	lPreview := .T.
	oDanfe 	:= TMSPrinter():New("DANFE - Documento Auxiliar da Nota Fiscal Eletrônica")
	oDanfe:SetPortrait()
	oDanfe:Setup()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializacao da pagina do objeto grafico                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oDanfe:StartPage()
oDanfe:SetPaperSize(Val(GetProfString(GetPrinterSession(),"PAPERSIZE","1",.T.)))
nHPage := oDanfe:nHorzRes()
nHPage *= (300/odanfe:nLogPixelX())
nHPage -= HMARGEM

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao do Box - Recibo de entrega                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosV    := VBOX+VMARGEM
nPosVOld := VMARGEM
nPosHOld := HMARGEM
nPosH    := nHPage*.8
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nPosHOld+010,"Recebemos de "+oEmitente:_xNome:Text+" os produtos constantes da nota fiscal indicada ao lado",oFont07N)
nPosH    += HSPACE
	oDanfe:Box(nPosVOld,nPosH,nPosV+VBOX,nHPage)
nPosVOld := nPosV+VSPACE
nPosV += VBOX
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nHPage*.8)
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nHPage*.2)
	oDanfe:Say(nPosVOld+Char2PixV("x",oFont06),nPosHOld+005,"Data de recebimento",oFont06)
	oDanfe:Say(nPosVOld+Char2PixV("x",oFont06),(nHPage*.2)+005,"Identificação e assinatura do recebedor",oFont06)
	oDanfe:Say(nPosVOld+Char2PixV("x",oFont06),(nHPage*.85),"Nf-e: "+StrZero(Val(oIdent:_NNf:Text),9),oFont10N)
nPosVOld := nPosV
nPosV += VBOX/2
	oDanfe:Line(nPosV,nPosHOld,nPosV,nHPage) 
	
nPosV := DanfeCab(oDanfe,nPosV,oNFe,oIdent,oEmitente,@nFolha,nFolhas)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro destinatário/remetente                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosVOld := nPosV+VSPACE
nPosV += VBOX
nPosHOld := HMARGEM
nPosH    := nHPage
	oDanfe:Say(nPosVOld,nPosHold,"DESTINATÁRIO/REMETENTE",oFont06)
nPosV    += Char2PixV("XX",oFont06)
nPosVOld += Char2PixV("XX",oFont06)
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH*.9)
	nAux := nPosHOld+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Nome/Razão social",oFont06)	
	nAux += Char2Pix(Repl("X",120),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH*.9)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"CNPJ/CPF",oFont06)	
	nAux := nPosH - Char2Pix(Repl("X",15),oFont06)
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Data de emissão",oFont06)	
	
	nAux := nPosHOld+010
	nPosVOld+=Char2PixV("X",oFont06)*3.5
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,oDestino:_XNome:TEXT,oFont06)
	nAux += Char2Pix(Repl("X",120),oFont06)+010
	Do Case
		Case Type("oDestino:_CNPJ")=="O"
			oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,TransForm(oDestino:_CNPJ:TEXT,"@r 99.999.999/9999-99"),oFont06)	
		Case Type("oDestino:_CPF")=="O"
			oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,TransForm(oDestino:_CPF:TEXT,"@r 999.999.999-99"),oFont06)	
		OtherWise
			oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,Space(14),oFont06)				
	EndCase
		
	nAux := nPosH - Char2Pix(Repl("X",15),oFont06)+005
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,oIdent:_DEmi:TEXT,oFont06)		

nPosVOld := nPosV+VSPACE
nPosV += VBOX
nPosHOld := HMARGEM
nPosH    := nHPage
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH*.9)
	nAux := nPosHOld+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Endereço",oFont06)	
	nAux += Char2Pix(Repl("X",80),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH*.9)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Bairro/Distrito",oFont06)	
	nAux += Char2Pix(Repl("X",20),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH*.9)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"CEP",oFont06)	
	nAux := nPosH - Char2Pix(Repl("X",15),oFont06)
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Data entrada/saida",oFont06)
	
	nAux := nPosHOld+010
	nPosVOld+=Char2PixV("X",oFont06)*3.5
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aDest[1],oFont06)
	nAux += Char2Pix(Repl("X",080),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aDest[2],oFont06)	
	nAux += Char2Pix(Repl("X",020),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aDest[3],oFont06)
	nAux := nPosH - Char2Pix(Repl("X",15),oFont06)+005
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aDest[4],oFont06)		

nPosVOld := nPosV+VSPACE
nPosV += VBOX
nPosHOld := HMARGEM
nPosH    := nHPage
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH*.9)
	nAux := nPosHOld+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Municipio",oFont06)	
	nAux += Char2Pix(Repl("X",40),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH*.9)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Fone/Fax",oFont06)	
	nAux += Char2Pix(Repl("X",40),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH*.9)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"UF",oFont06)	
	nAux += Char2Pix(Repl("X",10),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH*0.9)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Inscriçao estadual",oFont06)	
	nAux := nPosH - Char2Pix(Repl("X",15),oFont06)
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Hora entrada/saída",oFont06)
	
	nAux := nPosHOld+010
	nPosVOld+=Char2PixV("X",oFont06)*3.5
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aDest[5],oFont06)
	nAux += Char2Pix(Repl("X",040),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aDest[6],oFont06)	
	nAux += Char2Pix(Repl("X",040),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aDest[7],oFont06)
	nAux += Char2Pix(Repl("X",010),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aDest[8],oFont06)	
	nAux := nPosH - Char2Pix(Repl("X",15),oFont06)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aDest[9],oFont06)
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro fatura                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosVOld := nPosV+VSPACE
nPosV += VBOX
nPosV += VBOX*((Int((Len(aFaturas)-3)/3)/2))
nPosHOld := HMARGEM
nPosH    := nHPage
	oDanfe:Say(nPosVOld,nPosHold,"FATURA",oFont06)
nPosVOld += Char2PixV("XX",oFont06)
nPosV    += Char2PixV("XX",oFont06)
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH)	
	nAux := nPosHOld+010
	For nX := 1 To Len(aFaturas)
		oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aFaturas[nX,1],oFont06)	
		nAux += Char2Pix(Repl("X",Len(aFaturas[1,1])),oFont06)+010
		If nX == 1
			oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
		EndIf
		oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aFaturas[nX,2],oFont06)	
		nAux += Char2Pix(Repl("X",Len(aFaturas[1,2])),oFont06)+010
		If nX == 1
			oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
		EndIf
		oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aFaturas[nX,3],oFont06)		                                
		If Mod(nX,3) == 0
			If nX <> Len(aFaturas)
				nPosVOld += Char2PixV("XX",oFont06)
				nPosV    += Char2PixV("XX",oFont06)
				nPosHOld := HMARGEM
				nPosH    := nHPage			
				nAux := nPosHOld+010
			EndIf
		Else
			nAux += Char2Pix(Repl("X",Len(aFaturas[1,3])),oFont06)+010
			If nX == 1
				oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)		
			EndIf
		EndIf
	Next nX	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calculo do imposto                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosVOld := nPosV+VSPACE
nPosV += VBOX
nPosHOld := HMARGEM
nPosH    := nHPage
	oDanfe:Say(nPosVOld,nPosHold,"CALCULO DO IMPOSTO",oFont06)
nPosV    += Char2PixV("XX",oFont06)
nPosVOld += Char2PixV("XX",oFont06)
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH)
	nAux := nPosHOld+010
	oDanfe:Say(nPosVOld+Char2PixV("x",oFont06),nAux,"Base de calculo do ICMS",oFont06)	
	nAux += Char2Pix(Repl("X",30),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Valor do ICMS",oFont06)	
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Base de calculo do ICMS substituição",oFont06)	
	nAux += Char2Pix(Repl("X",30),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Valor do ICMS substituição",oFont06)	
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Valor total dos produtos",oFont06)
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	
	nAux := nPosHOld+010
	nPosVOld+=Char2PixV("X",oFont06)*3.5
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aTotais[01],oFont06)
	nAux += Char2Pix(Repl("X",30),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aTotais[02],oFont06)	
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aTotais[03],oFont06)
	nAux += Char2Pix(Repl("X",30),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aTotais[04],oFont06)
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aTotais[05],oFont06)
	nAux += Char2Pix(Repl("X",25),oFont06)+010

nPosVOld := nPosV+VSPACE
nPosV += VBOX
nPosHOld := HMARGEM
nPosH    := nHPage
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH)
	nAux := nPosHOld+010
	oDanfe:Say(nPosVOld+Char2PixV("x",oFont06),nAux,"Valor do Frete",oFont06)	
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Valor do Seguro",oFont06)	
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Desconto",oFont06)	
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Outras despesas acessórias",oFont06)	
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Valor do IPI",oFont06)
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Valor Total da Nota",oFont06)
	
	nAux := nPosHOld+010
	nPosVOld+=Char2PixV("X",oFont06)*3.5
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aTotais[06],oFont06)
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aTotais[07],oFont06)	
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aTotais[08],oFont06)
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aTotais[09],oFont06)
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aTotais[10],oFont06)
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aTotais[11],oFont06)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Transportador/Volumes transportados                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosVOld := nPosV+VSPACE
nPosV += VBOX
nPosHOld := HMARGEM
nPosH    := nHPage
	oDanfe:Say(nPosVOld,nPosHold,"TRANSPORTADOR/VOLUMES TRANSPORTADOS",oFont06)
nPosV    += Char2PixV("XX",oFont06)+Char2PixV("XX",oFont06)/2
nPosVOld += Char2PixV("XX",oFont06)
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH)
	nAux := nPosHOld+010
	oDanfe:Say(nPosVOld+Char2PixV("x",oFont06),nAux,"Razão Social",oFont06)	
	nAux += Char2Pix(Repl("X",40),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Frete por Conta",oFont06)	
	nAux += Char2Pix(Repl("X",15),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Codigo ANTT",oFont06)	
	nAux += Char2Pix(Repl("X",20),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Placa do veículo",oFont06)	
	nAux += Char2Pix(Repl("X",15),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"UF",oFont06)
	nAux += Char2Pix(Repl("X",05),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"CNPJ/CPF",oFont06)
	
	nAux := nPosHOld+010
	nPosVOld+=Char2PixV("X",oFont06)*3.5
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aTransp[01],oFont06)
	nAux += Char2Pix(Repl("X",40),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X" ,oFont06),nAux,"1-emitente              [" + aTransp[02] + "]",oFont06)
	oDanfe:Say(nPosVOld+Char2PixV("XX",oFont06),nAux,"2-destinatário",oFont06)	
	nAux += Char2Pix(Repl("X",15),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aTransp[03],oFont06)
	nAux += Char2Pix(Repl("X",20),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aTransp[04],oFont06)
	nAux += Char2Pix(Repl("X",15),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aTransp[05],oFont06)
	nAux += Char2Pix(Repl("X",05),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aTransp[06],oFont06)

nPosVOld := nPosV+VSPACE
nPosV += VBOX
nPosHOld := HMARGEM
nPosH    := nHPage
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH)
	nAux := nPosHOld+010
	oDanfe:Say(nPosVOld+Char2PixV("x",oFont06),nAux,"Endereço",oFont06)	
	nAux += Char2Pix(Repl("X",60),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Municipio",oFont06)	
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"UF",oFont06)	
	nAux += Char2Pix(Repl("X",10),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Inscrição Estadual",oFont06)	
	nAux += Char2Pix(Repl("X",20),oFont06)+010
	
	nAux := nPosHOld+010
	nPosVOld+=Char2PixV("X",oFont06)*3.5
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aTransp[07],oFont06)
	nAux += Char2Pix(Repl("X",60),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aTransp[08],oFont06)	
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aTransp[09],oFont06)
	nAux += Char2Pix(Repl("X",10),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aTransp[10],oFont06)

nPosVOld := nPosV+VSPACE
nPosV += VBOX
nPosHOld := HMARGEM
nPosH    := nHPage
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH)
	nAux := nPosHOld+010
	oDanfe:Say(nPosVOld+Char2PixV("x",oFont06),nAux,"Quantidade",oFont06)	
	nAux += Char2Pix(Repl("X",30),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Especie",oFont06)	
	nAux += Char2Pix(Repl("X",30),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Marca",oFont06)	
	nAux += Char2Pix(Repl("X",20),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Numeração",oFont06)	
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Peso Bruto",oFont06)
	nAux += Char2Pix(Repl("X",20),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Peso Liquido",oFont06)
	
	nAux := nPosHOld+010
	nPosVOld+=Char2PixV("X",oFont06)*3.5
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aTransp[11],oFont06)
	nAux += Char2Pix(Repl("X",30),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aTransp[12],oFont06)
	nAux += Char2Pix(Repl("X",30),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aTransp[13],oFont06)
	nAux += Char2Pix(Repl("X",20),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aTransp[14],oFont06)
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aTransp[15],oFont06)
	nAux += Char2Pix(Repl("X",20),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aTransp[16],oFont06)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do produto ou servico                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosVOld := nPosV+VSPACE
nPosV += VBOX*.75
nPosHOld := HMARGEM
nPosH    := nHPage
	oDanfe:Say(nPosVOld,nPosHold,"DADOS DO PRODUTO / SERVIÇO",oFont06)
nPosV    += Char2PixV("XX",oFont06)
nPosVOld += Char2PixV("XX",oFont06)
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH)
	nAux := nPosHOld+005
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Cod.Prod.",oFont06)	
	//nAux += Char2Pix(Repl("X",TamSX3("B1_CODPROD")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",FieldDic("B1_CODPROD",SD_FSIZE,"SB1")),oFont06)+010	
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Descrição do Produto/Serviço",oFont06)	
	nAux += Char2Pix(Repl("X",30),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"NCM/SH",oFont06)	
	//nAux += Char2Pix(Repl("X",TamSX3("B1_POSIPI")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",10),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"CST",oFont06)	
	nAux += Char2Pix(Repl("X",03),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"CFOP",oFont06)
	nAux += Char2Pix(Repl("X",005),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"UN",oFont06)
	nAux += Char2Pix(Repl("X",002),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Quantidade",oFont06)
	//nAux += Char2Pix(Repl("X",TamSX3("D2_QUANT")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",FieldDic("D2_QUANT",SD_FSIZE,"SD2")),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"V.Unitário",oFont06)
	//nAux += Char2Pix(Repl("X",TamSX3("D2_TOTAL")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",FieldDic("D2_TOTAL",SD_FSIZE,"SD2")),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"V.Total",oFont06)
	//nAux += Char2Pix(Repl("X",TamSX3("D2_TOTAL")[1]),oFont06)+010   
	nAux += Char2Pix(Repl("X",FieldDic("D2_TOTAL",SD_FSIZE,"SD2")),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"BC.ICMS",oFont06)
	//nAux += Char2Pix(Repl("X",TamSX3("D2_BASEICM")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",FieldDic("D2_BASEICM",SD_FSIZE,"SD2")),oFont06)+010
	//nAux += Char2Pix(Repl("X",9),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"V.ICMS",oFont06)
	//nAux += Char2Pix(Repl("X",TamSX3("D2_VALICM")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",FieldDic("D2_VALICM",SD_FSIZE,"SD2")),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"V.IPI",oFont06)
	//nAux += Char2Pix(Repl("X",TamSX3("D2_VALIPI")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",FieldDic("D2_VALIPI",SD_FSIZE,"SD2")),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"A.ICM",oFont06)
	nAux += Char2Pix(Repl("X",005),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"A.IPI",oFont06)

nPosVOld := nPosV+2
nPosV += VBOX*0.5
For nX := 1 To MAXITEM
	nPosHOld := HMARGEM
	nPosH    := nHPage
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH)
	nAux := nPosHOld+Char2PixV("X",oFont06)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aItens[nX][01],oFont06)	
	//nAux += Char2Pix(Repl("X",TamSX3("B1_CODPROD")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",FieldDic("B1_CODPROD",SD_FSIZE,"SB1")),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aItens[nX][02],oFont06)	
	nAux += Char2Pix(Repl("X",30),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aItens[nX][03],oFont06)	
	//nAux += Char2Pix(Repl("X",TamSX3("B1_POSIPI")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",10),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aItens[nX][04],oFont06)	
	nAux += Char2Pix(Repl("X",03),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aItens[nX][05],oFont06)
	nAux += Char2Pix(Repl("X",005),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aItens[nX][06],oFont06)
	nAux += Char2Pix(Repl("X",002),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aItens[nX][07],oFont06)
	//nAux += Char2Pix(Repl("X",TamSX3("D2_QUANT")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",FieldDic("D2_QUANT",SD_FSIZE,"SD2")),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aItens[nX][08],oFont06)
	//nAux += Char2Pix(Repl("X",TamSX3("D2_TOTAL")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",FieldDic("D2_TOTAL",SD_FSIZE,"SD2")),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aItens[nX][09],oFont06)
	//nAux += Char2Pix(Repl("X",TamSX3("D2_TOTAL")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",FieldDic("D2_TOTAL",SD_FSIZE,"SD2")),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aItens[nX][10],oFont06)
	//nAux += Char2Pix(Repl("X",TamSX3("D2_BASEICM")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",FieldDic("D2_BASEICM",SD_FSIZE,"SD2")),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aItens[nX][11],oFont06)
	//nAux += Char2Pix(Repl("X",TamSX3("D2_VALICM")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",FieldDic("D2_VALICM",SD_FSIZE,"SD2")),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aItens[nX][12],oFont06)
	//nAux += Char2Pix(Repl("X",TamSX3("D2_VALIPI")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",FieldDic("D2_VALIPI",SD_FSIZE,"SD2")),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aItens[nX][13],oFont06)
	nAux += Char2Pix(Repl("X",005),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aItens[nX][14],oFont06)
	nPosVOld := nPosV+2
	nPosV += VBOX*0.5
Next nX	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calculo do ISSQN                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosVOld := nPosV+(VSPACE/2)
nPosV += VBOX
nPosHOld := HMARGEM
nPosH    := nHPage
	oDanfe:Say(nPosVOld,nPosHold,"CáLCULO DO ISSQN",oFont06)
nPosV    += Char2PixV("XX",oFont06)
nPosVOld += Char2PixV("XX",oFont06)
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH)
	nAux := nPosHOld+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Inscrição Municipal",oFont06)	
	nAux += Char2Pix(Repl("X",40),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Valor Total dos Serviços",oFont06)	
	nAux += Char2Pix(Repl("X",20),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Base de Cálculo do ISSQN",oFont06)	
	nAux += Char2Pix(Repl("X",20),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Valor do ISSQN",oFont06)	
	
	nAux := nPosHOld+010
	nPosVOld+=Char2PixV("X",oFont06)*3.5
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aISSQN[1],oFont06)
	nAux += Char2Pix(Repl("X",40),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aISSQN[2],oFont06)	
	nAux += Char2Pix(Repl("X",10),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aISSQN[3],oFont06)
	nAux += Char2Pix(Repl("X",20),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aISSQN[4],oFont06)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados Adicionais                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosVOld := nPosV+(VSPACE/2)
nPosV += VBOX*4
nPosHOld := HMARGEM
nPosH    := nHPage
	oDanfe:Say(nPosVOld,nPosHold,"DADOS ADICIONAIS",oFont06)
nPosV    += Char2PixV("XX",oFont06)
nPosVOld += Char2PixV("XX",oFont06)
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH)
	nAux := nPosHOld+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Informações complementares",oFont06)	
	nAux := (nHPage/2)+10
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Reservado ao fisco",oFont06)	
	nAux := nPosHOld+010
	nPosV    += Char2PixV("XX",oFont06)
	nPosVOld += Char2PixV("XX",oFont06)	
	For nX := 1 To Len(aMensagem)		
		nPosVOld += Char2PixV("XX",oFont06)
		oDanfe:Say(nPosVOld,nAux,aMensagem[nX],oFont06)
	Next nX
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Finalizacao da pagina do objeto grafico                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oDanfe:EndPage()
nItem := MAXITEM+1
While nItem <= Len(aItens)
	DanfeCpl(oDanfe,aItens,@nItem,oNFe,oIdent,oEmitente,@nFolha,nFolhas)
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Finaliza a Impressão                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
If lPreview
	oDanfe:Preview()
EndIf
Return(.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao do Cabecalho do documento                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function DanfeCab(oDanfe,nPosV,oNFe,oIdent,oEmitente,nFolha,nFolhas)

Local cStartPath := GetSrvProfString("Startpath","")
Local cLogo      := cStartPath + "LGRL.BMP" 
Local nHPage     := 0
Local nPosVOld   := 0
Local nPosH      := 0
Local nPosHOld   := 0
Local nAux       := 0

nHPage := oDanfe:nHorzRes()
nHPage *= (300/odanfe:nLogPixelX())
nHPage -= HMARGEM
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro 1                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosVOld := nPosV+(VBOX/2)
nPosV    := nPosV + 380
nPosHOld := HMARGEM
nPosH    := 910
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH)
	oDanfe:SayBitmap(nPosVOld+5,nPosHOld+5,cLogo,400,090)
	
	oDanfe:Say(nPosVOld+80+Char2PixV("X",oFont10N),nPosHOld+010,oEmitente:_xNome:Text,oFont10N)
	oDanfe:Say(nPosVOld+80+Char2PixV("XX",oFont10N)+Char2PixV("Xx"   ,oFont10),nPosHOld+010,oEmitente:_EnderEmit:_xLgr:Text+", "+oEmitente:_EnderEmit:_Nro:Text,oFont10)
	oDanfe:Say(nPosVOld+80+Char2PixV("XX",oFont10N)+Char2PixV("XxX"  ,oFont10),nPosHOld+010,oEmitente:_EnderEmit:_xBairro:Text+" Cep:"+TransForm(IIF(Type("oEmitente:_EnderEmit:_Cep")=="U","",oEmitente:_EnderEmit:_Cep:Text),"@r 99999-999"),oFont10)
	oDanfe:Say(nPosVOld+80+Char2PixV("XX",oFont10N)+Char2PixV("XxXX" ,oFont10),nPosHOld+010,oEmitente:_EnderEmit:_xMun:Text+"/"+oEmitente:_EnderEmit:_UF:Text,oFont10)
	oDanfe:Say(nPosVOld+80+Char2PixV("XX",oFont10N)+Char2PixV("XxXXX",oFont10),nPosHOld+010,"Fone: "+IIf(Type("oEmitente:_EnderEmit:_Fone")=="U","",oEmitente:_EnderEmit:_Fone:Text),oFont10)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro 2                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosHOld := nPosH+HSPACE
nPosH    := nPosHOld + 360
nPosHOld += Int(((360-Char2Pix("DANFE")))/3)
	nAux := nPosVOld
	oDanfe:Say(nAux,nPosHOld,"DANFE",oFont18N)
	nAux += Char2PixV("XXX",oFont18N)
	oDanfe:Say(nAux,nPosHOld-050,"Documento Auxiliar da",oFont07N)
	nAux += Char2PixV("XX",oFont06)
	oDanfe:Say(nAux,nPosHOld-050,"Nota Fiscal Eletrônica",oFont07N)
	nAux += Char2PixV("XXX",oFont06)
	oDanfe:Say(nAux,nPosHOld-050,IIf(oIdent:_TpNf:Text=="1","SAÍDA","ENTRADA"),oFont18N)
	nAux += Char2PixV("XXXX",oFont18N)-10
	oDanfe:Say(nAux-1,nPosHOld-050,"N. "+StrZero(Val(oIdent:_NNf:Text),9),oFont07N)
	nAux += Char2PixV("XX",oFont06)
	oDanfe:Say(nAux,nPosHOld-050,"Série "+oIdent:_Serie:Text,oFont07N)
	nAux += Char2PixV("XX",oFont06) 
	oDanfe:Say(nAux,nPosHOld-050,"Folha "+StrZero(nFolha,2)+"/"+StrZero(nFolhas,2),oFont06)
	nAux += Char2PixV("XX",oFont06)
nPosHOld := nPosH+HSPACE
nPosH    := nHPage
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH) 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Codigo de barra                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nFolha == 1
	MSBAR3("CODE128",1.1,5.5,SubStr(oNF:_InfNfe:_ID:Text,4),oDanfe,/*lCheck*/,/*Color*/,/*lHorz*/,.02960,2.2,/*lBanner*/,/*cFont*/,"C",.F.)//3
	//2.2,12
Else
	MSBAR3("CODE128",0.6,12,SubStr(oNF:_InfNfe:_ID:Text,4),oDanfe,/*lCheck*/,/*Color*/,/*lHorz*/,.02960,2.2,/*lBanner*/,/*cFont*/,"C",.F.)//3
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro 4                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosVOld := nPosV+VSPACE
nPosV += VBOX
nPosHOld := HMARGEM
nPosH    := nHPage
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH*.52)
	nAux := nPosHOld+010
	oDanfe:Say(nPosVOld+Char2PixV("x",oFont06),nAux,"Nat.da operação",oFont06)	
	nAux := nPosHOld+010
	nPosVOld+=Char2PixV("X",oFont06)*3.5
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,oIdent:_NATOP:TEXT,oFont06)
	
nPosVOld := nPosV+VSPACE
nPosV += VBOX
nPosHOld := HMARGEM
nPosH    := nHPage
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH)
	nAux := nPosHOld+010
	oDanfe:Say(nPosVOld+Char2PixV("x",oFont06),nAux,"Inscricao estadual",oFont06)
	nAux += Char2Pix(Repl("X",20),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Insc.Estadual do Subst.Trib.",oFont06)
	nAux += Char2Pix(Repl("X",35),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"CNPJ",oFont06)	
	nAux += Char2Pix(Repl("X",35),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Chave de acesso da NF-e - Consulta no site http://www.nfe.gov.br",oFont06)
	nAux += Char2Pix(Repl("X",30),oFont06)+010
	
	nAux := nPosHOld+010
	nPosVOld+=Char2PixV("X",oFont06)*3.5
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,oEmitente:_IE:TEXT,oFont06)
	nAux += Char2Pix(Repl("X",20),oFont06)+010
	If Type("oEmitente:_IEST:TEXT")<>"U"
		oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,oEmitente:_IEST:TEXT,oFont06)
	Else
		oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Isento",oFont06)
	EndIf
	nAux += Char2Pix(Repl("X",35),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,TransForm(oEmitente:_CNPJ:TEXT,IIf(Len(oEmitente:_CNPJ:TEXT)<>14,"@r 999.999.999-99","@r 99.999.999/9999-99")),oFont06)	
	nAux += Char2Pix(Repl("X",35),oFont06)+010
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,SubStr(oNF:_InfNfe:_ID:Text,4),oFont06)
	
nFolha++	
	
Return(nPosV)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Impressao do Complemento da NFe                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Static Function DanfeCpl(oDanfe,aItens,nItem,oNFe,oIdent,oEmitente,nFolha,nFolhas)

Local nX := 0
Local nHPage     := 0 
Local nPosV      := 0
Local nPosVOld   := 0
Local nPosH      := 0
Local nPosHOld   := 0
Local nAux       := 0

oDanfe:StartPage()
nPosV := DanfeCab(oDanfe,nPosV,oNFe,oIdent,oEmitente,@nFolha,nFolhas)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do produto ou servico                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nHPage := oDanfe:nHorzRes()
nHPage *= (300/odanfe:nLogPixelX())
nHPage -= HMARGEM

nPosVOld := nPosV+VSPACE
nPosV    += VBOX
nPosHOld := HMARGEM
nPosH    := nHPage

oDanfe:Say(nPosVOld,nPosHold,"DADOS DO PRODUTO / SERVIÇO",oFont06)
nPosV    += Char2PixV("XX",oFont06)
nPosVOld += Char2PixV("XX",oFont06)
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH)
	nAux := nPosHOld+005
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Cod.Prod.",oFont06)	
	//nAux += Char2Pix(Repl("X",TamSX3("B1_CODPROD")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",FieldDic("B1_CODPROD",SD_FSIZE,"SB1")),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Descrição do Produto/Serviço",oFont06)	
	nAux += Char2Pix(Repl("X",30),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"NCM/SH",oFont06)	
	//nAux += Char2Pix(Repl("X",TamSX3("B1_POSIPI")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",10),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"CST",oFont06)	
	nAux += Char2Pix(Repl("X",03),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"CFOP",oFont06)
	nAux += Char2Pix(Repl("X",005),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"UN",oFont06)
	nAux += Char2Pix(Repl("X",002),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"Quantidade",oFont06)
	//nAux += Char2Pix(Repl("X",TamSX3("D2_QUANT")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",FieldDic("D2_QUANT",SD_FSIZE,"SD2")),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"V.Unitário",oFont06)
	//nAux += Char2Pix(Repl("X",TamSX3("D2_TOTAL")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",FieldDic("D2_TOTAL",SD_FSIZE,"SD2")),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"V.Total",oFont06)
	//nAux += Char2Pix(Repl("X",TamSX3("D2_TOTAL")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",FieldDic("D2_TOTAL",SD_FSIZE,"SD2")),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"BC.ICMS",oFont06)
	//nAux += Char2Pix(Repl("X",TamSX3("D2_BASEICM")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",FieldDic("D2_BASEICM",SD_FSIZE,"SD2")),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"V.ICMS",oFont06)
	//nAux += Char2Pix(Repl("X",TamSX3("D2_VALICM")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",FieldDic("D2_VALICM",SD_FSIZE,"SD2")),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"V.IPI",oFont06)
	//nAux += Char2Pix(Repl("X",TamSX3("D2_VALIPI")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",FieldDic("D2_VALIPI",SD_FSIZE,"SD2")),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"A.ICM",oFont06)
	nAux += Char2Pix(Repl("X",005),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,"A.IPI",oFont06)

nPosVOld := nPosV+2
nPosV += VBOX*0.5
nX := 0
While nX < MAXITEMP2
	nX++
	nPosHOld := HMARGEM
	nPosH    := nHPage
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH)
	nAux := nPosHOld+Char2PixV("X",oFont06)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aItens[nItem][01],oFont06)	
	//nAux += Char2Pix(Repl("X",TamSX3("B1_CODPROD")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",FieldDic("B1_CODPROD",SD_FSIZE,"SB1")),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aItens[nItem][02],oFont06)	
	nAux += Char2Pix(Repl("X",30),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aItens[nItem][03],oFont06)	
	//nAux += Char2Pix(Repl("X",TamSX3("B1_POSIPI")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",10),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aItens[nItem][04],oFont06)	
	nAux += Char2Pix(Repl("X",03),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aItens[nItem][05],oFont06)
	nAux += Char2Pix(Repl("X",005),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aItens[nItem][06],oFont06)
	nAux += Char2Pix(Repl("X",002),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aItens[nItem][07],oFont06)
	//nAux += Char2Pix(Repl("X",TamSX3("D2_QUANT")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",FieldDic("D2_QUANT",SD_FSIZE,"SD2")),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aItens[nItem][08],oFont06)
	//nAux += Char2Pix(Repl("X",TamSX3("D2_TOTAL")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",FieldDic("D2_TOTAL",SD_FSIZE,"SD2")),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aItens[nItem][09],oFont06)
	//nAux += Char2Pix(Repl("X",TamSX3("D2_TOTAL")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",FieldDic("D2_TOTAL",SD_FSIZE,"SD2")),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aItens[nItem][10],oFont06)
	//nAux += Char2Pix(Repl("X",TamSX3("D2_BASEICM")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",FieldDic("D2_BASEICM",SD_FSIZE,"SD2")),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aItens[nItem][11],oFont06)
	//nAux += Char2Pix(Repl("X",TamSX3("D2_VALICM")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",FieldDic("D2_VALICM",SD_FSIZE,"SD2")),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aItens[nItem][12],oFont06)
	//nAux += Char2Pix(Repl("X",TamSX3("D2_VALIPI")[1]),oFont06)+010
	nAux += Char2Pix(Repl("X",FieldDic("D2_VALIPI",SD_FSIZE,"SD2")),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aItens[nItem][13],oFont06)
	nAux += Char2Pix(Repl("X",005),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux,aItens[nItem][14],oFont06)
	nPosVOld := nPosV+2
	nPosV += VBOX*0.5
	nItem++
	If nItem > Len(aItens)
		Exit
	EndIf
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Finalizacao da pagina do objeto grafico                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oDanfe:EndPage()
Return(.T.)

Static Function Char2Pix(cTexto,oFont)

Return(GetTextWidht(0,cTexto,oFont)*2)

Static Function Char2PixV(cChar,oFont)

Return(GetTextWidht(0,cChar,oFont)*Len(cChar))

Static Function GetXML(cIdEnt,aIdNFe,cModalidade)

Local cURL       := PadR(GetMv("MV_SPEDURL"),250)//PadR(GetNewPar("MV_SPEDURL","http://localhost:8080/sped"),250)
Local oWS
Local cRetorno   := ""
Local cProtocolo := ""
Local nX         := 0
Local nY         := 0
Local aRetorno   := {}
Local aResposta  := {}
Local aFalta     := {}
Local aExecute   := {}   

If Empty(cUrl)
	cUrl := PadR("http://localhost:8080/sped",250)
EndIf

If Empty(cModalidade)
	oWS := WsSpedCfgNFe():New()
	oWS:cUSERTOKEN := "TOTVS"
	oWS:cID_ENT    := cIdEnt
	oWS:nModalidade:= 0
	oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
	If oWS:CFGModalidade()
		cModalidade    := SubStr(oWS:cCfgModalidadeResult,1,1)
	Else
		cModalidade    := ""
	EndIf
EndIf
oWS:= WSNFeSBRA():New()
oWS:cUSERTOKEN        := "TOTVS"
oWS:cID_ENT           := cIdEnt
oWS:oWSNFEID          := NFESBRA_NFES2():New()
oWS:oWSNFEID:oWSNotas := NFESBRA_ARRAYOFNFESID2():New()
For nX := 1 To Len(aIdNFe)
	aadd(aRetorno,{"","",aIdNfe[nX][4]+aIdNfe[nX][5]})
	aadd(oWS:oWSNFEID:oWSNotas:oWSNFESID2,NFESBRA_NFESID2():New())
	Atail(oWS:oWSNFEID:oWSNotas:oWSNFESID2):cID := aIdNfe[nX][4]+aIdNfe[nX][5]
Next nX
oWS:nDIASPARAEXCLUSAO := 0
oWS:_URL := AllTrim(cURL)+"/NFeSBRA.apw"
If oWS:RETORNANOTAS()
	If Len(oWs:oWsRetornaNotasResult:OWSNOTAS:OWSNFES3) > 0
		For nX := 1 To Len(oWs:oWsRetornaNotasResult:OWSNOTAS:OWSNFES3)
			cRetorno        := oWs:oWsRetornaNotasResult:OWSNOTAS:OWSNFES3[nX]:oWSNFE:CXML
			cProtocolo      := oWs:oWsRetornaNotasResult:OWSNOTAS:OWSNFES3[nX]:oWSNFE:CPROTOCOLO
			
			nY := aScan(aIdNfe,{|x| x[4]+x[5] == SubStr(oWs:oWsRetornaNotasResult:OWSNOTAS:OWSNFES3[nX]:CID,1,Len(x[4]+x[5]))})		
			If nY > 0
				aRetorno[nY][1] := cProtocolo
				aRetorno[nY][2] := cRetorno	
	
				aadd(aResposta,aIdNfe[nY])
			EndIf
		Next nX
		For nX := 1 To Len(aIdNfe)
			If aScan(aResposta,{|x| x[4] == aIdNfe[nX,04] .And. x[5] == aIdNfe[nX,05] })==0
				aadd(aFalta,aIdNfe[nX])
			EndIf
		Next nX	
		If Len(aFalta)>0
			aExecute := GetXML(cIdEnt,aFalta,@cModalidade)
		Else
			aExecute := {}
		EndIf
		For nX := 1 To Len(aExecute)
			nY := aScan(aRetorno,{|x| x[3] == aExecute[nX][03]})
			If nY == 0
				aadd(aRetorno,{aExecute[nX][01],aExecute[nX][02],aExecute[nX][03]})
			Else
				aRetorno[nY][01] := aExecute[nX][01]
				aRetorno[nY][02] := aExecute[nX][02]
			EndIf
		Next nX
	EndIf
EndIf

Return(aRetorno)
