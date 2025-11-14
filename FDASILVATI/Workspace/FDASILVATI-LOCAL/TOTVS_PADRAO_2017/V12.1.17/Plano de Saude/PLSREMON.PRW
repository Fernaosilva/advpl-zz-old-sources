#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'FONT.CH'
#INCLUDE "REPORT.CH"
#INCLUDE 'TBICONN.CH'
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica Versao TISS       												 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE TISVERS PGETTISVER()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define de pastas	  													 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static cDirRaiz	  := PLSMUDSIS( GetNewPar("MV_TISSDIR","\TISS\") )
Static cDirEnv 	  := PLSMUDSIS( cDirRaiz+"Monitoramento\Envio\" )
Static cDirRet    := PLSMUDSIS( cDirRaiz+"Monitoramento\Retorno\" )
Static cDirErr    := PLSMUDSIS( cDirRaiz+"Monitoramento\Erro\" )
Static cDirSchema := PLSMUDSIS( cDirRaiz+"schemas\" )
Static cTISSMoni  := "tissMonitoramentoV"+StrTran(TISVERS,".","_")+".XSD" 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variáveis Static             											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static aMatXCab := {}
Static aMatXMsg := {}
Static aMatXEpi := {}

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PLSREMON  ³ Autor ³ Ivandro Santos        ³ Data ³ 12/09/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³                  ³Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatório que busca as informações dos arquivos XML confor-³±±
±±³          ³ me monitoramento da ANS. Os relatório deverão tratar as im-³±±
±±³          ³ pressões de envio de arquivo com e sem movimentos e também ³±±
±±³          ³ os retornos da ANS.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fonte     ³ 															  ³±±
±±³Padrao    ³ 				                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PLSREMON() 
Local opReport  

If File(cDirRet+Alltrim(BZ3->BZ3_NOMARQ)+".XTR")
	
	PLSRELXML(cDirRet,Alltrim(BZ3->BZ3_NOMARQ)+".XTR")

	If len(aMatXCab) > 0 .And. len(aMatXMsg) > 0 .And. Len(aMatXEpi) > 0 
		opReport := ReportDef()
		opReport:PrintDialog()
	Endif  
Else
	MsgStop("Não encontrado nenhum Arquivo de Retorno: [ "+cDirRet+Alltrim(BZ3->BZ3_NOMARQ)+".XTR ] para exibir o Relatório!")
Endif

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Descri‡…o ³ Criacao do Layout do relatorio personalizavel              |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAPLS  			                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()
Local opReport
Local oSection1
Local oSection2
Local oSection3
Local oSection4
Local oSection5
Local cXML  	:= ""
Local cStrXML  	:= ""
Local cTipo 	:= ""
Local lRegRej 	:= .F.
Local lSomReg 	:= .F.
Local nQtdRej 	:= 1
Local nX,nM,nN  := 0
Local nY,nD,nE  := 0

opReport:= TReport():New("PLSRELXML","Relatório XML Monitoramento","PLSRELXML",{|opReport| PrintReport(opReport,@aMatXCab,@aMatXMsg,@aMatXEpi)},"Este relatorio irá imprimir os dados do XML")
opReport:HideParamPage()   // Desabilita a impressao da pagina de parametros.
opReport:SetLandScape(.T.)
opReport:onPageBreak( { || opReport:SkipLine(),oSection3:PrintLine(),opReport:SkipLine()})

Pergunte(opReport:GetParam(),.F.)          

oSection1 := TRSection():New(opReport,OemToAnsi(aMatXCab[2,2,1]),)
oSection2 := TRSection():New(opReport)
oSection3 := TRSection():New(opReport)
oSection4 := TRSection():New(opReport)
oSection5 := TRSection():New(opReport)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define as colunas a serem mostradas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define as colunas do cabeçalho ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 2 to len(aMatXCab[2,2,2])
	cXML := Substring((aMatXCab[2,nX,1]),4,len(aMatXCab[2,nX,1])-3)
	TRCell():New(oSection1,cXML,"",cXML		,"@!"		,len(aMatXCab[2,nX,2]),,{|| aMatXCab[2][nX][1] })
Next

cXML := Substring((aMatXMsg[2,2,2,1]),4,len(aMatXMsg[2,2,2,1])-3)
	TRCell():New(oSection1,cXML,"",cXML		,"@!"		,len(aMatXMsg[2,2,2,2]),,{|| aMatXMsg[2,2,2,1] })

	cXML := Substring((aMatXMsg[2,2,3,1]),4,len(aMatXMsg[2,2,3,1])-3)
	TRCell():New(oSection1,cXML,"",cXML		,"@!"		,len(aMatXMsg[2,2,3,2]),,{|| aMatXMsg[2,2,3,1] })
	
	cXML := Substring((aMatXMsg[2,2,4,2,2,1]),4,len(aMatXMsg[2,2,4,2,2,1])-3)
	TRCell():New(oSection1,cXML,"",cXML		,"@!"		,len(aMatXMsg[2,2,4,2,2,2]),,{|| aMatXMsg[2,2,4,2,2,1]})
	
	cXML := Substring((aMatXMsg[2,2,4,2,3,1]),4,len(aMatXMsg[2,2,4,2,3,1])-3)
	TRCell():New(oSection1,cXML,"",cXML		,"@!"		,len(aMatXMsg[2,2,4,2,3,2]),,{|| aMatXMsg[2,2,4,2,3,1]})
	
	cXML := Substring((aMatXMsg[2,2,4,2,4,1]),4,len(aMatXMsg[2,2,4,2,4,1])-3)
	TRCell():New(oSection1,cXML,"",cXML		,"@!"		,len(aMatXMsg[2,2,4,2,4,2]),,{|| aMatXMsg[2,2,4,2,4,1]})
	
	cXML := Substring((aMatXMsg[2,2,4,3,1]),4,len(aMatXMsg[2,2,4,3,1])-3)
	TRCell():New(oSection1,cXML,"",cXML		,"@!"		,len(aMatXMsg[2,2,4,3,2]),,{|| aMatXMsg[2,2,4,3,1]})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define as colunas da mensagem ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTipo := aMatXMsg[2,2,1]
If cTipo == "ARQUIVOREJEITADO"   //Caso o arquivo foi rejeitado pela ANS
	For nM:= 2 to len(aMatXMsg[2,2])
		cXML := Substring((aMatXMsg[2,2,nM,1]),4,len(aMatXMsg[2,2,nM,1])-3)
		TRCell():New(oSection2,cXML,"",cXML		,"@!"		,len(aMatXMsg[2,2,nM,2]),,{|| aMatXMsg[2][2][nM][1] })
	Next
Elseif cTipo == "CP_SEMMOVIMENTOINCLUSAO"
	cXML := cTipo
	TRCell():New(oSection2,cXML,"",cXML		,"@!"		,len(aMatXMsg[2,2,1]),,{|| aMatXMsg[2][2][1] })
Else //Arquivo aprovados ou com rejeições 
TRCell():New(oSection2,"DESCRIÇÃO ERROR","","DESCRIÇÃO ERROR"		,"@!"		,100,,)	 
	For nM:= 4 to len(aMatXMsg[2,2])
		lSomReg := Right(aMatXMsg[2,2,nM,1],19) == "PROCESSAMENTOTOTAIS"
		For nY:=4 to len(aMatXMsg[2,2,nM])
			If len(aMatXMsg[2,2,nM]) > 2
				lRegRej := aMatXMsg[2,2,nM,nY,1] == "SITENSGUIA"
				For nN := 2 to len(aMatXMsg[2,2,nM,nY])
					If len(aMatXMsg[2,2,nM,nY]) > 2
						For nE := 2 to len(aMatXMsg[2,2,nM,nY,nN])
							If len(aMatXMsg[2,2,nM,nY,nN]) > 2
								For nD := 2 to len(aMatXMsg[2,2,nM,nY,nN,nE])
									If len(aMatXMsg[2,2,nM,nY,nN,nE]) > 2
										cXML := (aMatXMsg[2,2,nM,nY,nN,nE,nD,1])
										If lRegRej .And. !(cXML $ cStrXML)
											TRCell():New(oSection3,cXML,"",cXML		,"@!",len(aMatXMsg[2,2,nM,nY,nN,nE,nD,2]),,)
											cStrXML += cXML
										ElseIf lSomReg .And. !(cXML $ cStrXML)
											TRCell():New(oSection4,cXML,"",cXML		,"@!",len(aMatXMsg[2,2,nM,nY,nN,nE,nD,2]),,)
											cStrXML += cXML
										Elseif !(cXML $ cStrXML) 
											TRCell():New(oSection2,cXML,"",cXML		,"@!",len(aMatXMsg[2,2,nM,nY,nN,nE,nD,2]),,)
											cStrXML += cXML
										Endif
								    Else
										If Valtype(aMatXMsg[2,2,nM,nY,nN,nE,2]) <> "A"
											cXML := aMatXMsg[2,2,nM,nY,nN,nE,1]
											If lRegRej .And. !(cXML $ cStrXML)
												TRCell():New(oSection3,cXML,"",cXML		,"@!",len(aMatXMsg[2,2,nM,nY,nN,nE,2]),,)
												cStrXML += cXML
											Elseif lSomReg .And. !(cXML $ cStrXML)
												TRCell():New(oSection4,cXML,"",cXML		,"@!",len(aMatXMsg[2,2,nM,nY,nN,nE,2]),,)
												cStrXML += cXML
											Elseif !(cXML $ cStrXML)
												TRCell():New(oSection2,cXML,"",cXML		,"@!",len(aMatXMsg[2,2,nM,nY,nN,nE,2]),,)
												cStrXML += cXML
											Endif
										Else
											cXML := aMatXMsg[2,2,nM,nY,nN,nE,nD,1]
											If lRegRej .And. !(cXML $ cStrXML)
												TRCell():New(oSection3,cXML,"",cXML		,"@!",len(aMatXMsg[2,2,nM,nY,nN,nE,nD,2]),,)
												cStrXML += cXML
			                                Elseif lSomReg .And. !(cXML $ cStrXML)
												TRCell():New(oSection4,cXML,"",cXML		,"@!",len(aMatXMsg[2,2,nM,nY,nN,nE,nD,2]),,)
												cStrXML += cXML												
			                                Elseif !(cXML $ cStrXML)
												TRCell():New(oSection2,cXML,"",cXML		,"@!",len(aMatXMsg[2,2,nM,nY,nN,nE,nD,2]),,)
												cStrXML += cXML
			                                Endif
										Endif
									Endif                                                                   
								Next nD
							Else
								If Valtype(aMatXMsg[2,2,nM,nY,nN,2]) <> "A"
									cXML := aMatXMsg[2,2,nM,nY,nN,1]
									If lRegRej .And. !(cXML $ cStrXML) 
										TRCell():New(oSection3,cXML,"",cXML		,"@!"		,len(aMatXMsg[2,2,nM,nY,nN,2]),,)
										cStrXML += cXML
									Elseif lSomReg .And. !(cXML $ cStrXML)
										TRCell():New(oSection4,cXML,"",cXML		,"@!"		,len(aMatXMsg[2,2,nM,nY,nN,2]),,)
										cStrXML += cXML
									Elseif !(cXML $ cStrXML)
										TRCell():New(oSection2,cXML,"",cXML		,"@!"		,len(aMatXMsg[2,2,nM,nY,nN,2]),,)
										cStrXML += cXML
									Endif
								Else
									cXML := aMatXMsg[2,2,nM,nY,nN,nE,1]
									If lRegRej .And. !(cXML $ cStrXML)
										TRCell():New(oSection3,cXML,"",cXML		,"@!"		,len(aMatXMsg[2,2,nM,nY,nN,nE,2]),,)
										cStrXML += cXML										
									Elseif lSomReg .And. !(cXML $ cStrXML)
										TRCell():New(oSection4,cXML,"",cXML		,"@!"		,len(aMatXMsg[2,2,nM,nY,nN,nE,2]),,)
										cStrXML += cXML										
									Elseif (cXML $ cStrXML)
										TRCell():New(oSection2,cXML,"",cXML		,"@!"		,len(aMatXMsg[2,2,nM,nY,nN,nE,2]),,)
										cStrXML += cXML										
									Endif
								Endif
							Endif
						Next nE
					Else
						If Valtype(aMatXMsg[2,2,nM,nY,2]) <> "A"
							cXML := aMatXMsg[2,2,nM,nY,1]
							If lRegRej .And. !(cXML $ cStrXML)
								TRCell():New(oSection3,cXML,"",cXML		,"@!"		,len(aMatXMsg[2,2,nM,nY,2]),,)
								cStrXML += cXML								
							ElseIf lSomReg .And. !(cXML $ cStrXML)
								TRCell():New(oSection4,cXML,"",cXML		,"@!"		,len(aMatXMsg[2,2,nM,nY,2]),,)
								cStrXML += cXML								
							Elseif !(cXML $ cStrXML)
								TRCell():New(oSection2,cXML,"",cXML		,"@!"		,len(aMatXMsg[2,2,nM,nY,2]),,)
								cStrXML += cXML								
							Endif
						Else
							cXML := aMatXMsg[2,2,nM,nY,nN,1]
							If lRegRej .And. !(cXML $ cStrXML)
								TRCell():New(oSection3,cXML,"",cXML		,"@!"		,len(aMatXMsg[2,2,nM,nY,nN,2]),,)
								cStrXML += cXML
							Elseif lSomReg .And. !(cXML $ cStrXML)
								TRCell():New(oSection4,cXML,"",cXML		,"@!"		,len(aMatXMsg[2,2,nM,nY,nN,2]),,)
								cStrXML += cXML
							Elseif !(cXML $ cStrXML)
								TRCell():New(oSection2,cXML,"",cXML		,"@!"		,len(aMatXMsg[2,2,nM,nY,nN,2]),,)
								cStrXML += cXML
							Endif
						Endif           
					Endif
				Next nN
			Else
				If Valtype(aMatXMsg[2,2,nM,2]) <> "A"
					cXML := aMatXMsg[2,2,nM,1]
					If !(cXML $ cStrXML)
						TRCell():New(IIf(lRegRej,oSection3,IIf(lSomReg,oSection4,oSection2)),cXML,"",cXML		,"@!"		,len(aMatXMsg[2,2,nM,2]),,)
						cStrXML += cXML						
					Endif
				Elseif !(cXML $ cStrXML)
					cXML := aMatXMsg[2,2,nM,nY,1]
					TRCell():New(IIf(lRegRej,oSection3,IIf(lSomReg,oSection4,oSection2)),cXML,"",cXML		,"@!"		,len(aMatXMsg[2,2,nM,nY,2]),,)
					cStrXML += cXML
				Endif
			Endif
			lRegRej := .F.
		Next nY
		lSomReg := .F.
	Next nM
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define o rodapé ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXML := aMatXEpi[2,1]
TRCell():New(oSection5,cXML,"",cXML,"@!"		,len(aMatXEpi[2,2]),,)                                                                                    

Return (opReport)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Descri‡…o ³ 												              |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ PrintReport			                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PrintReport(opReport,aMatXCab,aMatXMsg,aMatXEpi)
Local oSection1 := opReport:Section(1)
Local oSection2 := opReport:Section(2)
Local oSection3 := opReport:Section(3)
Local oSection4 := opReport:Section(4)
Local oSection5 := opReport:Section(5)
Local cXML      := ""
Local _cStrXML  := ""
Local lRegRej 	:= .F.
Local lSomReg 	:= .F.
Local cTipo		:= ""
Local nX,nM,nN  := 0
Local nY,nD,nE, nPos  := 0
Local aDescs   := {}
Local cDescError := "DESCRIÇÃO ERROR"

oSection1:SetTotalInLine(.F.)
opReport:OnPageBreak(,.T.)
oSection1:Init()
oSection2:Init()

cAliasTrb	:= GetNextAlias()
	BeginSql Alias cAliasTrb
		SELECT BTQ.BTQ_CDTERM, BTQ.BTQ_DESTER, R_E_C_N_O_ FROM %table:BTQ% BTQ
		WHERE BTQ.BTQ_FILIAL = %exp:xFilial("BTQ")% AND 
		BTQ.BTQ_CODTAB = "38" AND
		BTQ.%NotDel%
	Endsql
		
	While !(cAliasTrb)->(Eof())   
		aadd(aDescs,{(cAliasTrb)->BTQ_CDTERM,(cAliasTrb)->BTQ_DESTER,(cAliasTrb)->R_E_C_N_O_})
		(cAliasTrb)->(dbSkip())   
	Enddo
	(cAliasTrb)->(DbCloseArea())

For nX:=2 To Len(aMatXCab[2,2,2])
			cTeste:= Substring((aMatXCab[2][nX][1]),4,len(aMatXCab[2,nX,1])-3)
			cXML:= (aMatXCab[2][nX][2])
			oSection1:Cell(cTeste):SetValue(cXML)
Next
	cTeste := Substring(aMatXMsg[2,2,2,1],4,len(aMatXMsg[2,2,2,1])-3)
	cXML:= aMatXMsg[2,2,2,2]
	oSection1:Cell(cTeste):SetValue(cXML)

	cTeste := Substring((aMatXMsg[2,2,3,1]),4,len(aMatXMsg[2,2,3,1])-3)
	cXML := aMatXMsg[2,2,3,2]
	oSection1:Cell(cTeste):SetValue(cXML)
	
	cTeste := Substring((aMatXMsg[2,2,4,2,2,1]),4,len(aMatXMsg[2,2,4,2,2,1])-3)
	cXML := aMatXMsg[2,2,4,2,2,2]
	oSection1:Cell(cTeste):SetValue(cXML)
	
	cTeste := Substring((aMatXMsg[2,2,4,2,3,1]),4,len(aMatXMsg[2,2,4,2,3,1])-3)
	cXML := aMatXMsg[2,2,4,2,3,2]
	oSection1:Cell(cTeste):SetValue(cXML)
	
	cTeste := Substring(aMatXMsg[2,2,4,2,4,1],4,len(aMatXMsg[2,2,4,2,4,1])-3)
	cXML := aMatXMsg[2,2,4,2,4,2]
	oSection1:Cell(cTeste):SetValue(cXML)
	
	cTeste := Substring((aMatXMsg[2,2,4,3,1]),4,len(aMatXMsg[2,2,4,3,1])-3)
	cXML := aMatXMsg[2,2,4,3,2]
	oSection1:Cell(cTeste):SetValue(cXML)
	
oSection1:PrintLine()
cTipo := aMatXMsg[2,2,1]
If cTipo == "ARQUIVOREJEITADO"
	For nM:= 2 to len(aMatXMsg[2,2])
		cTeste:= Substring((aMatXMsg[2,2,nM,1]),4,len(aMatXMsg[2,2,nM,1])-3)
		cXML := aMatXMsg[2,2,nM,2]
		oSection2:Cell(cTeste):SetValue(cXML)
	Next
	oSection2:PrintLine()
Elseif cTipo == "CP_SEMMOVIMENTOINCLUSAO"
	cTeste:= aMatXMsg[2,2,1]
	cXML := cTipo
	oSection2:Cell(cTeste):SetValue(cXML)
Else
	oSection3:Init()
	oSection4:Init()
	For nM:= 4 to len(aMatXMsg[2,2])      //Tratar a situação quando XML vem com correçoes ou movimentos
		lSomReg := Right(aMatXMsg[2,2,nM,1],19) == "PROCESSAMENTOTOTAIS"
		For nY:=4 to len(aMatXMsg[2,2,nM])
			If len(aMatXMsg[2,2,nM]) > 2
				lRegRej := aMatXMsg[2,2,nM,nY,1] == "SITENSGUIA"
				For nN := 2 to len(aMatXMsg[2,2,nM,nY])
					If len(aMatXMsg[2,2,nM,nY]) > 2
						For nE := 2 to len(aMatXMsg[2,2,nM,nY,nN])
							If len(aMatXMsg[2,2,nM,nY,nN]) > 2
								For nD := 2 to len(aMatXMsg[2,2,nM,nY,nN,nE])
									If len(aMatXMsg[2,2,nM,nY,nN,nE]) > 2
										cTeste:= (aMatXMsg[2,2,nM,nY,nN,nE,nD,1])
										//If !(cTeste $ _cStrXML)
											cXML := (aMatXMsg[2,2,nM,nY,nN,nE,nD,2])
											If(cTeste == "CP_CODIGOERRO")
												nPos := Ascan(aDescs,{|x| AllTrim(x[1]) == cXML})
												If nPos > 0
													oSection2:Cell(cDescError):SetValue(aDescs[nPos][2])
												Else
													oSection2:Cell(cDescError):SetValue("Crítica não encontrada na tabela de Terminologia 38")
												EndIf	
											EndIf
											IIf(lRegRej,oSection3:Cell(cTeste):SetValue(cXML),IIf(lSomReg,oSection4:Cell(cTeste):SetValue(cXML),oSection2:Cell(cTeste):SetValue(cXML)))
											_cStrXML += cTeste
										//Endif
									Else
										cTeste:= IIF(Valtype(aMatXMsg[2,2,nM,nY,nN,nE,2])<>"A",aMatXMsg[2,2,nM,nY,nN,nE,1],aMatXMsg[2,2,nM,nY,nN,nE,nD,1])
										//If !(cTeste $ _cStrXML)
											cXML := IIF(Valtype(aMatXMsg[2,2,nM,nY,nN,nE,2])<>"A",aMatXMsg[2,2,nM,nY,nN,nE,2],aMatXMsg[2,2,nM,nY,nN,nE,nD,2])
											If(cTeste == "CP_CODIGOERRO")
												nPos := Ascan(aDescs,{|x| AllTrim(x[1]) == cXML})
												If nPos > 0
													oSection2:Cell(cDescError):SetValue(aDescs[nPos][2])
												Else
													oSection2:Cell(cDescError):SetValue("Crítica não encontrada na tabela de Terminologia 38")
												EndIf	
											EndIf
											IIf(lRegRej,oSection3:Cell(cTeste):SetValue(cXML),IIf(lSomReg,oSection4:Cell(cTeste):SetValue(cXML),oSection2:Cell(cTeste):SetValue(cXML)))
											_cStrXML += cTeste
										//Endif
									Endif
								Next nD
						    Else
								cTeste:= IIF(Valtype(aMatXMsg[2,2,nM,nY,nN,2])<>"A",aMatXMsg[2,2,nM,nY,nN,1],aMatXMsg[2,2,nM,nY,nN,nE,1])
								//If !(cTeste $ _cStrXML)
									cXML := IIF(Valtype(aMatXMsg[2,2,nM,nY,nN,2])<>"A",(aMatXMsg[2,2,nM,nY,nN,2]),(aMatXMsg[2,2,nM,nY,nN,nE,2]))
									If(cTeste == "CP_CODIGOERRO")
										nPos := Ascan(aDescs,{|x| AllTrim(x[1]) == cXML})
										If nPos > 0
											oSection2:Cell(cDescError):SetValue(aDescs[nPos][2])
										Else
											oSection2:Cell(cDescError):SetValue("Crítica não encontrada na tabela de Terminologia 38")
										EndIf	
									EndIf
									IIf(lRegRej,oSection3:Cell(cTeste):SetValue(cXML),IIf(lSomReg,oSection4:Cell(cTeste):SetValue(cXML),oSection2:Cell(cTeste):SetValue(cXML)))
									_cStrXML += cTeste
								//Endif
							Endif
						Next nE
					Else
						cTeste:= IIf(Valtype(aMatXMsg[2,2,nM,nY,2])<>"A",aMatXMsg[2,2,nM,nY,1],aMatXMsg[2,2,nM,nY,nN,1])
						//If !(cTeste $ _cStrXML)
							cXML := IIF(Valtype(aMatXMsg[2,2,nM,nY,2])<>"A",(aMatXMsg[2,2,nM,nY,2]),(aMatXMsg[2,2,nM,nY,nN,2]))
							If(cTeste == "CP_CODIGOERRO")
								nPos := Ascan(aDescs,{|x| AllTrim(x[1]) == cXML})
								If nPos > 0
									oSection2:Cell(cDescError):SetValue(aDescs[nPos][2])
								Else
									oSection2:Cell(cDescError):SetValue("Crítica não encontrada na tabela de Terminologia 38")
								EndIf	
							EndIf
							IIf(lRegRej,oSection3:Cell(cTeste):SetValue(cXML),IIf(lSomReg,oSection4:Cell(cTeste):SetValue(cXML),oSection2:Cell(cTeste):SetValue(cXML)))
							_cStrXML += cTeste
						//Endif
					Endif
				Next nN
			Else
				cTeste:= IIf(Valtype(aMatXMsg[2,2,nM,2])<>"A",aMatXMsg[2,2,nM,1],aMatXMsg[2,2,nM,nY,1])
				//If !(cTeste $ _cStrXML)
					cXML := IIf(Valtype(aMatXMsg[2,2,nM,2])<>"A",aMatXMsg[2,2,nM,2],aMatXMsg[2,2,nM,nY,2])
					If(cTeste == "CP_CODIGOERRO")
						nPos := Ascan(aDescs,{|x| AllTrim(x[1]) == cXML})
						If nPos > 0
							oSection2:Cell(cDescError):SetValue(aDescs[nPos][2])
						Else
							oSection2:Cell(cDescError):SetValue("Crítica não encontrada na tabela de Terminologia 38")
						EndIf	
					EndIf
					IIf(lRegRej,oSection3:Cell(cTeste):SetValue(cXML),IIf(lSomReg,oSection4:Cell(cTeste):SetValue(cXML),oSection2:Cell(cTeste):SetValue(cXML)))
					_cStrXML += cTeste
				//Endif
			Endif
			oSection2:PrintLine()
			If lRegRej
				oSection3:PrintLine()
				lRegRej := .F.
			Endif 
		Next nY
		lSomReg := .F.
	Next nM
Endif
oSection5:Init()
cTeste 	:= aMatXEpi[2,1]
cXml 	:= aMatXEpi[2,2]
oSection5:Cell(cTeste):SetValue(cXML)

If cTipo <> "ARQUIVOREJEITADO" 
	//oSection2:PrintLine()
	oSection4:PrintLine()
Endif

oSection5:PrintLine()
opReport:IncMeter()
oSection1:Finish()
oSection2:Finish()
oSection3:Finish()
oSection4:Finish()
oSection5:Finish()

Return(opReport)         

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Descri‡…o ³ Função que transforma XML em array para tratar arquivo     |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAPLS   			                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSRELXML(cDirXml,cFileMoni)
LOCAL cErro  		:= ""
LOCAL cAviso 		:= "" 
LOCAL nI            := 0

If (!XmlFVldSch(cDirXml+cFileMoni, cDirSchema+cTISSMoni, @cErro,@cAviso)) .And. !Empty(cFileMoni)
	cTexto := "Erro na validação XML com XSD!" + CRLF
	cTexto += "LOG gravado em :"+cDirErr+Substr(cFileMONI,1,16)+".txt" + CRLF
	MsgAlert(cTexto)
	cTexto := cErro + CRLF + cAviso + CRLF
	cTexto += Replicate( "-", 128 ) + CRLF 
	If !ExistDir(cDirErr)
		If MakeDir( cDirErr ) <> 0
			FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "Diretorio não encontrado e não foi possivel cria-lo ["+cDirErr+")" , 0, 0, {}) 
		EndIf
	EndIf
	PLSLogFil(cTexto,cDirErr+Substr(cFileMONI,1,16)+".txt")
	cTexto := ""
Else
	oXml := XmlParserFile(cDirXml+cFileMoni,"_",@cErro,@cAviso)
	If Empty(cErro)
	
		aDados := classDataArr(oXml)
		
		nPos 		:= ( At("_",SubStr( aDados[Len(aDados),1],2 ) )+1 )
		cNameSpace 	:= Upper( SubStr( aDados[Len(aDados),1],1,nPos ) )
		cNameEleme 	:= Upper( SubStr( aDados[Len(aDados),1],(nPos+1) ) )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estrutura bruta															 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oObjXml := XmlChildEx(oXml,cNameSpace+cNameEleme)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica cabecalho														 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If XmlNodeExist(oObjXml,cNameSpace+"CABECALHO")
			If ValType( &( "oObjXml:"+cNameSpace+"CABECALHO" ) ) == "O"
				aAux := PLSMONSTR( PLSAJMAT(cNameSpace, classDataArr( &( "oObjXml:"+cNameSpace+"CABECALHO" ) ) ) ,Len(cNameSpace) )
				AaDd( aMatXCab,"CABECALHO" )
				For nI:=1 To Len(aAux)
					AaDd(aMatXCab,aAux[nI])
				Next
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica Mensagem														 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If XmlNodeExist(oObjXml,cNameSpace+"MENSAGEM")
			If ValType( &( "oObjXml:"+cNameSpace+"MENSAGEM" ) ) == "O"
				aMatXMsg := { "MENSAGEM",PLSMONSTR( PLSAJMAT(cNameSpace, classDataArr( &( "oObjXml:"+cNameSpace+"MENSAGEM" ) ) ) ,Len(cNameSpace) )[1] }
			EndIf
		EndIf
		//Verificar a necessidade de trazer o hash do arquivo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica Epilogo														 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If XmlNodeExist(oObjXml,cNameSpace+"EPILOGO")
			If ValType( &( "oObjXml:"+cNameSpace+"EPILOGO" ) ) == "O"
				aMatXEpi := { "EPILOGO",PLSMONSTR( PLSAJMAT(cNameSpace, classDataArr( &( "oObjXml:"+cNameSpace+"EPILOGO" ) ) ) ,Len(cNameSpace) )[1] }
			EndIf
		EndIf
	Endif
Endif

Return (aMatXCab,aMatXMsg,aMatXEpi)