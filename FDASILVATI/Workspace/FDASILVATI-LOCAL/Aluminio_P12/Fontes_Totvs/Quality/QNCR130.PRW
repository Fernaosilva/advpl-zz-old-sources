#INCLUDE "QNCR130.ch"
#include "PROTHEUS.CH"
#INCLUDE "Report.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QNCR130  ³ Autor ³ Leandro S. Sabino     ³ Data ³ 07/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime as Nao-Conformidades por Projeto                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Obs:      ³ (Versao Relatorio Personalizavel) 		                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQNC	                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/

Function QNCR130()
Local oReport 
Private cPerg   := "QNR130"

If FindFunction("TRepInUse") .And. TRepInUse()
	Pergunte(cPerg,.F.) 
    oReport := ReportDef()
    oReport:PrintDialog()
Else
    QNCR130R3() //Executa versão anterior do fonte
EndIf
           
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ReportDef()   ³ Autor ³ Leandro Sabino   ³ Data ³ 07/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Montar a secao				                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportDef()				                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QNCR130                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()
Local oReport                                             
Local oSection1 
Local oSection2
Local oTotaliz

oReport   := TReport():New("QNCR130",OemToAnsi(STR0001),"QNR130",{|oReport| PrintReport(oReport)},OemToAnsi(STR0002)+OemToAnsi(STR0003))
oReport:SetPortrait()
//"Relacao de Nao-Conformidades por Projeto"##"Emite as Nao-Conformidades por Projeto"##"conforme os parametros informados"

oSection1 := TRSection():New(oReport,OemToAnsi(STR0030),{"QI2"}) // "Cabecalho FNC"
TRCell():New(oSection1,"QI2_FNC"    ,"QI2")
TRCell():New(oSection1,"QI2_REV"    ,"QI2",OemToAnsi(STR0025)  ,,03) 
TRCell():New(oSection1,"QI2_NUMAUD" ,"QI2",OemToAnsi(STR0026)  ,,08) 
TRCell():New(oSection1,"QI2_REGIST" ,"QI2") 
TRCell():New(oSection1,"cClaNFC"    ,"",TitSX3("QI2_TPFIC")[1] ,,20)
TRCell():New(oSection1,"cResp"      ,"",STR0029,,30)
TRCell():New(oSection1,"cStatus"    ,"",OemToAnsi(STR0027),,10,,{||IIf (Empty( QI2->QI2_CONREA ),OemToAnsi(STR0015),OemToAnsi(STR0016))}) //"Pendente"###"Baixada"
TRCell():New(oSection1,"cCausa"     ,"",OemToAnsi(STR0028),,40)


oSection2 := TRSection():New(oSection1,OemToAnsi(STR0024)) // "Total"
TRCell():New(oSection2,"cProjeto"  ,"   ",OemToAnsi(STR0021),,20)	
TRCell():New(oSection2,"cBaixada"  ,"   ",OemToAnsi(STR0022),,20)
TRCell():New(oSection2,"cPendente" ,"   ",OemToAnsi(STR0023),,20)
TRCell():New(oSection2,"cTotal"    ,"   ",OemToAnsi(STR0024),,20)

Return oReport


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PrintReport   ³ Autor ³ Leandro Sabino   ³ Data ³ 07/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Imprimir os campos do relatorio                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PrintReport(ExpO1) 	     	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oPrint                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQNC                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PrintReport( oReport )
Local oSection1  := oReport:Section(1)
Local oSection2  := oReport:Section(1):Section(1)
Local cCodProd   := ""
Local cDesDat    := ""
Local cClaNFC    := ""
Local nTotFNC    := 0
Local nTotBaixa  := 0
Local nTotPende  := 0
Local aRetBox1   := {}
Local aTotal     := {}
Local aTotGer    := {}
Local nPos       := 0
Local nInd       := 0
Local cbTxt	     := Space(10)  // Variavel do Rodape
Local cbCont     := 00 // Variavel do Rodape
Local cFiltro    := "" // Filtro do IndRegua
Local cInd       := ""
Local cKey       := ""
Local cAlias     := ""
Local nTotCAU    := 0 
Local aTotCAU	 := {}
Local nPosCAU	 := 0
Local cCodProj   := "" 

MakeAdvplExpr("QNR130")
              
DbSelectArea("QI2")
dbSetOrder(8)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz o filtro baseado nos parametros estabelecidos pelo usuario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFiltro := "QI2_FILIAL >= '" + mv_par01 + "' .AND. QI2_FILIAL <= '" + mv_par02 + "' .AND. "
cFiltro += "QI2_PROJET >= '" + mv_par03 + "' .AND. QI2_PROJET <= '" + mv_par04 + "' .AND. "
If mv_par05 != 4 // Caso seja ambos nao aplica o filtro
	cFiltro += "QI2_TPFIC == '" + StrZero(mv_par05,Len(QI2->QI2_TPFIC)) + "' .AND. "
EndIf
If mv_par06 != 3 // Caso seja ambos nao aplica o filtro
	If mv_par06 == 1 // Pendente
		If Upper(TcGetDb()) $ "DB2/400"
			cFiltro += "Dtos(QI2_CONREA)=='        ' .AND. "
		Else
			cFiltro += "Empty(Dtos(QI2_CONREA)) .AND. "
		Endif	
	Else
		If Upper(TcGetDb()) $ "DB2/400"
		    cFiltro += "Dtos(QI2_CONREA)=='        ' .AND. "
		Else
			cFiltro += "!Empty(Dtos(QI2_CONREA)) .AND. "
		Endif
	EndIf
EndIf
// Verifica se filtra pela Data de Registro ou pela Data de Ocorrencia
cDesDat := IIf ( mv_par07 == 1, "QI2_OCORRE", "QI2_REGIST" )
cFiltro += "Dtos(" + cDesDat + ") >= '" + Dtos(mv_par08) + "' .And. Dtos(" + cDesDat + ") <= '" + Dtos(mv_par09) + "' .AND. "
// filtra pela Causa
cFiltro += "QI2_CODCAU >= '" + mv_par10 + "' .And. QI2_CODCAU <= '" + mv_par11 + "' "

oSection1:SetFilter(cFiltro)

While  QI2->(!Eof())

	If 	cCodProj <> QI2->QI2_PROJET 
		cCodProj   := QI2->QI2_PROJET
		oSection1:Init()
		oReport:SkipLine(1) 
		oReport:ThinLine()
		oReport:PrintText((TitSx3("QI2_PROJET")[1])+": "+QI2->QI2_PROJET,oReport:Row(),025) 
		oReport:SkipLine(1)	
		oReport:ThinLine()
	Endif

	nTotFNC	:= 0
	nTotCAU	:= 0
	cCodCau := QI2->QI2_CODCAU
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Enquanto for o mesmo produto faz-se as somas e imprime os campos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !Eof() .And. QI2->QI2_PROJET == cCodProj
		IF  cCodCau!= QI2->QI2_CODCAU
		   	IF mv_par12==1
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Gera total da causa de Projeto.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 			oReport:SkipLine(1) 
				oReport:FatLine()
				oReport:PrintText(OemToAnsi(STR0011)+Alltrim(cCodCau)+" - "+Alltrim(FQNCNTAB("1",cCodCau))+" = "+Alltrim(Transform(nTotCAU,"99999")) + OemToAnsi(STR0012),oReport:Row(),025) //"TOTAL DA CAUSA ===> "###" FICHA(S)"
				oReport:SkipLine(1)	
			Endif	

			nPosCAU:=Ascan(aTotCAU,{|X| X[1]==cCodCau})
			
			IF nPosCAU == 0 
				Aadd(aTotCAU,{cCodCau,nTotCAU})
			Else
				aTotCAU[nPosCAU,2]+=nTotCAU 
			Endif	
		
			nTotCAU	:=0
			cCodCau	:= QI2->QI2_CODCAU
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Esse array traz todas as descricoes existentes no ComboBox do campo QI2_TPFIC. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRetBox1   := RetSx3Box( Posicione('SX3', 2, 'QI2_TPFIC', 'X3CBox()' ),,, 1 )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Pega do array a descricao da NFC que foi pego pela funcao RetSx3Box.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cClaNFC := AllTrim( aRetBox1[ Ascan( aRetBox1, { |x| x[ 2 ] == QI2->QI2_TPFIC } ) , 3 ] )
         
		oSection1:Cell("cClaNFC"):SetValue(cClaNFC)
	  	oSection1:Cell("cResp"):SetValue(QI2->QI2_FILRES+"-"+QI2->QI2_MATRES+"-"+Alltrim(QA_NUSR(QI2->QI2_FILRES,QI2->QI2_MATRES,.T.,"A")))
		oSection1:Cell("cCausa"):SetValue(QI2->QI2_CODCAU+" "+Alltrim(FQNCNTAB("1",QI2->QI2_CODCAU)))
		
	
		// Pesquisa pelo produto no array aTotal
		nPos := Ascan( aTotal, {|x| AllTrim(x[1]) == AllTrim(cCodProj) })
		
		nTotBaixa += IIf (Empty( QI2->QI2_CONREA),0,1) // Soma FNC Baixada
		nTotPende += IIf (Empty( QI2->QI2_CONREA),1,0) // Soma FNC Pendente
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso seja o mesmo projeto soma quantidade, senao ³
		//³gera novo produto com a quantidade inicial.      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nPos > 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Soma NFC Baixada e FNC Pendente.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aTotal[nPos,2] += IIf (Empty( QI2->QI2_CONREA),0,1) // Soma FNC Baixada
			aTotal[nPos,3] += IIf (Empty( QI2->QI2_CONREA),1,0) // Soma FNC Pendente
			nTotBaixa := 0
			nTotPende := 0
		Else
			nTotBaixa -= IIf( nTotBaixa > 1, 1, 0)
			nTotPende -= IIf( nTotPende > 1, 1, 0)
			Aadd(aTotal,{cCodProj,nTotBaixa,nTotPende})
			nTotBaixa := 0
			nTotPende := 0
		Endif
		nTotFNC ++
		nTotCAU ++		
		
		oSection1:PrintLine()
		("QI2")->(dbSkip())

	EndDo

	nPosCAU:=Ascan(aTotCAU,{|X| X[1]==cCodCau})
	IF nPosCAU == 0 
		Aadd(aTotCAU,{cCodCau,nTotCAU})
	Else
		aTotCAU[nPosCAU,2]+=nTotCAU 
	Endif	

	IF mv_par12==1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gera total da causa de Projeto.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oReport:ThinLine()
		oReport:PrintText(OemToAnsi(STR0011)+Iif(!empty(cCodCau),cCodCau,SPACE(8))+" - "+;
			         IIf(!Empty(cCodCau),FQNCNTAB("1",cCodCau),SPACE(TAMSX3("QI0_DESC")[1]))+" = "+;
			         Alltrim(Transform(nTotCAU,"99999")) + OemToAnsi(STR0012),oReport:Row(),025) //"TOTAL DA CAUSA ===> "###" FICHA(S)" 
		oReport:SkipLine(1)	
		oReport:ThinLine()
		oReport:SkipLine(1)	
		nTotCAU	:=0
		cCodCau	:=QI2->QI2_CODCAU
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera total da quantidade de Projeto.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:ThinLine()
	oReport:PrintText(OemToAnsi(STR0017)+Alltrim(cCodProj)+" = "+Alltrim(Transform(nTotFNC,"99999")) + OemToAnsi(STR0012),oReport:Row(),025) //"TOTAL POR PROJETO ===> "###" FICHA(S)"
	oReport:SkipLine(1)	
	oReport:ThinLine()
	oReport:SkipLine(1)	
EndDo


If Len(aTotal) > 0		
	oReport:SkipLine(1) 
	oReport:ThinLine()
	oReport:PrintText(OemToAnsi(STR0020),oReport:Row(),025) //Total Geral
	//oReport:SkipLine(1)	
	oSection2:Init()
	Aadd(aTotGer,{0,0,0})
	For nInd := 1 to Len(aTotal)	
		// Array contendo o total geral do relatorio
		aTotGer[Len(aTotGer),1] += aTotal[nInd,2]
		aTotGer[Len(aTotGer),2] += aTotal[nInd,3]
		aTotGer[Len(aTotGer),3] += aTotal[nInd,2] + aTotal[nInd,3]
	
		oSection2:Cell("cProjeto"):SetValue(AllTrim(aTotal[nInd,1]))
		oSection2:Cell("cBaixada"):SetValue(Alltrim(Transform(aTotal[nInd,2],"99999")))
		oSection2:Cell("cPendente"):SetValue(Alltrim(Transform(aTotal[nInd,3],"99999")))
		oSection2:Cell("cTotal"):SetValue(Alltrim(Transform(aTotal[nInd,2] + aTotal[nInd,3] ,"99999")))
		oSection2:PrintLine()
	Next		
Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Total Geral³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
If len(aTotGer) >0
	oReport:FatLine()                                 	
	oReport:PrintText(Alltrim(Transform(aTotGer[Len(aTotGer),1],"99999")),oReport:Row(),0305) 
	oReport:PrintText(Alltrim(Transform(aTotGer[Len(aTotGer),2],"99999")),oReport:Row(),0597) 
	oReport:PrintText(Alltrim(Transform(aTotGer[Len(aTotGer),3],"99999")),oReport:Row(),0893) 
	oReport:SkipLine(1) 
	oReport:FatLine()
Endif    

oReport:SkipLine(2) 
oReport:SkipLine(1)

If len(aTotCAU) >0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Total Geral da Causa³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:ThinLine()
	oReport:PrintText(OemToAnsi(STR0019),oReport:Row(),025) 
	oReport:SkipLine(1)	
	oReport:ThinLine()
	    

	For nInd := 1 to Len(aTotCAU)
		oReport:PrintText(IIf(!empty(aTotCAU[nInd,1]),aTotCAU[nInd,1],SPACE(8))+" - "+iif(!Empty(aTotCAU[nInd,1]),FQNCNTAB("1",aTotCAU[nInd,1]),SPACE(TAMSX3("QI0_DESC")[1]))+" = "+Alltrim(Transform(aTotCAU[nInd,2],"99999")) + OemToAnsi(STR0012),oReport:Row(),025) 
		oReport:SkipLine(1)	
	Next
	oReport:FatLine()          
Endif

	oSection1:Finish()
	oSection2:Finish()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ QNCR130R3³ Autor ³ Telso Carneiro        ³ Data ³02/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime as Nao-Conformidades por Projeto                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QNCR130()	   			                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 												              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQNC                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function QNCR130R3()

// Variaveis genericas

Local wnrel   := "QNCR130"			//'Nome do Arquivo utilizado no Spool'

Local cDesc1  := OemToAnsi(STR0001) //"Relacao de Nao-Conformidades por Projeto"
Local cDesc2  := OemToAnsi(STR0002) //"Emite as Nao-Conformidades por Projeto"
Local cDesc3  := OemToAnsi(STR0003) //"conforme os parametros informados"
Local Tamanho := "M" 				// P/M/G

Private cString := "QI2" 	//'Alias utilizado na Filtragem'
Private aReturn := { STR0004, 1, STR0005, 1, 2, 1, '', 1 } //"Zebrado"###"Administracao"
Private nLastKey:= 0  //' Controla o cancelamento da SetPrint e SetDefault'
Private Titulo  := OemToAnsi(STR0006) //"Não-Conformidades por Projeto"
Private lEnd    := .F.	//'Controle de cancelamento do relatorio'
Private nomeprog:= "QNCR130"
Private cPerg   := "QNR130"

IF QI2->(FieldPos("QI2_PROJET")) == 0 .AND. QI2->(FieldPos("QI2_NUMAUD")) == 0
	Return(NIL)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Filial de ?   	                             ³
//³ mv_par02	 // Filial ate ?      							 |
//³ mv_par03	 // Projeto de ?   	                             ³
//³ mv_par04	 // Projeto ate ?      							 |
//| mv_par05	 // Tipo nao-conformidade                        |
//|                     1- Nao-Conf.Potencial                    ³
//|                     2- Nao-Conf.Existente                    ³
//| 					3- Melhoria                              |
//|                     4- Ambos                                 ³
//| mv_par06	 // Status da FNC                                |
//|                     1- Pendente                              ³
//|                     2- Baixada                               ³
//|                     3- Ambos                                 ³
//| mv_par07	 // Filtra por                                   |
//|                     1- Data de Ocorrencia                    ³
//|                     2- Data de Registro                      ³
//| mv_par08	 // Data de ?                                    ³
//| mv_par09	 // Data ate ?  								 ³
//| mv_par10    // Causa De: 									 ³
//| mv_par11    // Causa Até:									 ³
//| mv_par12    // Totalizar por Projeto: 1-Sim ; 2-Não			 ³
//| mv_par13    // Totalizar por Causa: 1-Sim ; 2-Não			 ³
//| mv_par14    // Pular pagina por projeto: 1-Sim ;2-Não        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

// Envia para a SetPrinter
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,,Tamanho)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	Set Filter to
	Return
Endif

SetDefault(aReturn,cString)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	Set Filter to
	Return
Endif

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd| QNCR130Imp(@lEnd,wnRel,cString,nomeprog,Titulo,Tamanho,)},Titulo)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³QNCR130Imp³ Autor ³Telso Carneiro	        ³ Data ³02/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao da Relacao de Nao-Conformidades por Projeto 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function QNCR130Imp(lEnd,wnrel,cString,nomeprog,Titulo,Tamanho)

Local cCodProd   := ""
Local cDesDat    := ""
Local cClaNFC    := ""
Local nTotFNC    := 0
Local nTotBaixa  := 0
Local nTotPende  := 0
Local aRetBox1   := {}
Local aTotal     := {}
Local aTotGer    := {}
Local nPos       := 0
Local nInd       := 0
Local cbTxt	     := Space(10)  // Variavel do Rodape
Local cbCont     := 00 // Variavel do Rodape
Local cFiltro    := "" // Filtro do IndRegua
Local cInd       := ""
Local cCabTot    := ""
Local cKey       := ""
Local cAlias     := ""
Local nTotCAU    := 0 
Local aTotCAU	 := {}
Local nPosCAU	 := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nTipo	:= IIF(aReturn[4]==1,GetMV('MV_COMP'),GetMV('MV_NORM'))
Private Cabec1  := " "
Private Cabec2  := " "
Private li      := 80
Private m_pag	:=1

// Monta o cabecalho da pagina
If  mv_par07 == 1									
	Cabec1 := OemToAnsi(STR0007)//"Codigo FNC Rev Audit. Dt Ocorren. Classif.NC                 Responsavel FNC        Status    Cod.Causa      Descricao Causa"
Else
	Cabec1 := OemToAnsi(STR0008)//"Codigo FNC Rev Audit. Dt Registro Classif.NC                 Responsavel FNC        Status    Cod.Causa      Descricao Causa"
Endif
cCabTot :=OemToAnsi(STR0009) //"TOTAL ===>    Projeto                                  Baixada    Pendente    Total"
//                        XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX 99999      99999       99999

// Guarda o nome do alias
cAlias := "QI2"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trabalha os dados dos arquivos gerados pela IndRegua         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cInc := CriaTrab(NIL,.F.)
QI2->(dbSetOrder(8)) //QI2_FILIAL+QI2_PROJET+QI2_CODCAU+QI2_ANO+QI2_FNC+QI2_REV
cKey := IndexKey()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz o filtro baseado nos parametros estabelecidos pelo usuario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFiltro := "QI2_FILIAL >= '" + mv_par01 + "' .AND. QI2_FILIAL <= '" + mv_par02 + "' .AND. "
cFiltro += "QI2_PROJET >= '" + mv_par03 + "' .AND. QI2_PROJET <= '" + mv_par04 + "' .AND. "
If mv_par05 != 4 // Caso seja ambos nao aplica o filtro
	cFiltro += "QI2_TPFIC == '" + StrZero(mv_par05,Len(QI2->QI2_TPFIC)) + "' .AND. "
EndIf
If mv_par06 != 3 // Caso seja ambos nao aplica o filtro
	If mv_par06 == 1 // Pendente
		If Upper(TcGetDb()) $ "DB2/400"
			cFiltro += "Dtos(QI2_CONREA)=='        ' .AND. "
		Else
			cFiltro += "Empty(Dtos(QI2_CONREA)) .AND. "
		Endif	
	Else
		If Upper(TcGetDb()) $ "DB2/400"
		    cFiltro += "Dtos(QI2_CONREA)=='        ' .AND. "
		Else
			cFiltro += "!Empty(Dtos(QI2_CONREA)) .AND. "
		Endif
	EndIf
EndIf
// Verifica se filtra pela Data de Registro ou pela Data de Ocorrencia
cDesDat := IIf ( mv_par07 == 1, "QI2_OCORRE", "QI2_REGIST" )
cFiltro += "Dtos(" + cDesDat + ") >= '" + Dtos(mv_par08) + "' .And. Dtos(" + cDesDat + ") <= '" + Dtos(mv_par09) + "' .AND. "
// filtra pela Causa
cFiltro += "QI2_CODCAU >= '" + mv_par10 + "' .And. QI2_CODCAU <= '" + mv_par11 + "' "

IndRegua("QI2",cInc,cKey,,cFiltro,OemToAnsi(STR0010)) //"Selecionando Registro no QI2..."

// Posiciona no primeiro registro para o while varrer
DbGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Impressao do Relatorio tanto Top quanto CDX usando a³
//³area cAlias estabelecidos no processamento          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea(cAlias)
SetRegua(&(cAlias + "->(RecCount())"))
While !Eof()
	
	cCodProj   := &(cAlias + "->QI2_PROJET")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o relatorio ja foi totalizado por projeto, caso tenha sido³
	//³imprime a descricao do novo produto.                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nTotFNC > 0
		If Li > 59 .OR. MV_par13==1
			Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
		EndIf
		@ li, 000 PSay OemToAnsi(STR0013) + AllTrim(cCodProj) //"Projeto: "
		li += 2
	EndIf
	
	nTotFNC	:= 0
	nTotCAU	:= 0
	
	cCodCau:=&(cAlias + "->QI2_CODCAU")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Enquanto for o mesmo projeto faz-se as somas e imprime os campos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !Eof() .And. &(cAlias + "->QI2_PROJET") == cCodProj
		
		IF  cCodCau!=&(cAlias + "->QI2_CODCAU")
		   	IF mv_par12==1
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Gera total da causa de Projeto.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
				li ++
				@ li,005 PSay OemToAnsi(STR0011)+Alltrim(cCodCau)+" - "+Alltrim(FQNCNTAB("1",cCodCau))+" = "+Alltrim(Transform(nTotCAU,"99999")) + OemToAnsi(STR0012) //"TOTAL DA CAUSA ===> "###" FICHA(S)"
				li ++ // Pula uma linha
				@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
				li ++
			Endif	

			nPosCAU:=Ascan(aTotCAU,{|X| X[1]==cCodCau})
			IF nPosCAU == 0 
				Aadd(aTotCAU,{cCodCau,nTotCAU})
			Else
				aTotCAU[nPosCAU,2]+=nTotCAU 
			Endif	
		
			nTotCAU	:=0
			cCodCau	:=&(cAlias + "->QI2_CODCAU")
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Esse array traz todas as descricoes existentes no ComboBox do campo QI2_TPFIC. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRetBox1   := RetSx3Box( Posicione('SX3', 2, 'QI2_TPFIC', 'X3CBox()' ),,, 1 )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Pega do array a descricao da NFC que foi pego pela funcao RetSx3Box.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cClaNFC := AllTrim( aRetBox1[ Ascan( aRetBox1, { |x| x[ 2 ] == &(cAlias + "->QI2_TPFIC") } ) , 3 ] )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime o Cabecalho da pagina de impressao.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Li > 59
			Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18))
			@ li, 000 PSay OemToAnsi(STR0013) + AllTrim(cCodProj) //"Projeto: "
			li += 2
		EndIf
		
		IncRegua()
		
		If lEnd
			li++
			@ PROW()+1,001 PSAY OemToAnsi(STR0014) //"CANCELADO PELO OPERADOR"
			Exit
		EndIf  
		
		
//		    "Codigo FNC Rev Audit. Dt Ocorren. Classif.NC                 Responsavel FNC        Status    Cod.Causa      Descricao Causa"
//                    1         2         3         4         5         6         7         8         9         100		 110	   120       130       140  
//         	012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123
//          X----10--X XX  X--6-X 99/99/9999  X--------19-------X X--X----10---XXX-----15------X X---9---X X--8--x X--------------40----------------------X
		                                                                         
		// Impressao dos campos
		@ li, 000 PSay &(cAlias + "->QI2_FNC")
		@ li, 016 PSay &(cAlias + "->QI2_REV")
		@ li, 019 PSay &(cAlias + "->QI2_NUMAUD")
		If  mv_par07 == 1
			@ li, 022 PSay &(cAlias + "->QI2_OCORRE")
		Else
			@ li, 022 PSay &(cAlias + "->QI2_REGIST")
		Endif
		@ li, 034 PSay cClaNFC
		@ li, 054 PSay &(cAlias + "->QI2_FILRES")+"-"+&(cAlias + "->QI2_MATRES")+"-"+Alltrim(QA_NUSR(&(cAlias + "->QI2_FILRES"),&(cAlias + "->QI2_MATRES"),.T.,"A"))
		@ li, 085 PSay IIf (Empty( &(cAlias + "->QI2_CONREA") ),OemToAnsi(STR0015),OemToAnsi(STR0016)) //"Pendente"###"Baixada"
		@ li, 095 PSay &(cAlias + "->QI2_CODCAU")+" "+Alltrim(FQNCNTAB("1",&(cAlias + "->QI2_CODCAU")))
		li++ // Pula uma linha
		
		// Pesquisa pelo produto no array aTotal
		nPos := Ascan( aTotal, {|x| AllTrim(x[1]) == AllTrim(cCodProj) })
		
		nTotBaixa += IIf (Empty( &(cAlias + "->QI2_CONREA")),0,1) // Soma FNC Baixada
		nTotPende += IIf (Empty( &(cAlias + "->QI2_CONREA")),1,0) // Soma FNC Pendente
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso seja o mesmo projeto soma quantidade, senao ³
		//³gera novo produto com a quantidade inicial.      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nPos > 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Soma NFC Baixada e FNC Pendente.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aTotal[nPos,2] += IIf (Empty( &(cAlias + "->QI2_CONREA")),0,1) // Soma FNC Baixada
			aTotal[nPos,3] += IIf (Empty( &(cAlias + "->QI2_CONREA")),1,0) // Soma FNC Pendente
			nTotBaixa := 0
			nTotPende := 0
		Else
			nTotBaixa -= IIf( nTotBaixa > 1, 1, 0)
			nTotPende -= IIf( nTotPende > 1, 1, 0)
			Aadd(aTotal,{cCodProj,nTotBaixa,nTotPende})
			nTotBaixa := 0
			nTotPende := 0
		Endif
		nTotFNC ++
		nTotCAU ++		
		
		dbSelectArea(cAlias)
		dbSkip() // Vai para o proximo registro
	EndDo

	nPosCAU:=Ascan(aTotCAU,{|X| X[1]==cCodCau})
	IF nPosCAU == 0 
		Aadd(aTotCAU,{cCodCau,nTotCAU})
	Else
		aTotCAU[nPosCAU,2]+=nTotCAU 
	Endif	

	IF mv_par12==1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gera total da causa de Projeto.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
		li ++   
		@ li,005 PSay OemToAnsi(STR0011)+Iif(!empty(cCodCau),cCodCau,SPACE(8))+" - "+;
		         iif(!Empty(cCodCau),FQNCNTAB("1",cCodCau),SPACE(TAMSX3("QI0_DESC")[1]))+" = "+;
		         Alltrim(Transform(nTotCAU,"99999")) + OemToAnsi(STR0012) //"TOTAL DA CAUSA ===> "###" FICHA(S)"
		li ++ // Pula uma linha
		@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
		li ++
		nTotCAU	:=0
		cCodCau	:=&(cAlias + "->QI2_CODCAU")
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera total da quantidade de Projeto.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
	li ++
	@ li, 000 PSay OemToAnsi(STR0017)+Alltrim(cCodProj)+" = "+Alltrim(Transform(nTotFNC,"99999")) + OemToAnsi(STR0012) //"TOTAL POR PROJETO ===> "###" FICHA(S)"
	li ++ // Pula uma linha
	@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
	li += 2
EndDo

If Li != 80
	@ li, 000 PSay cCabTot
	li ++
	Aadd(aTotGer,{0,0,0})
	If Len(aTotal) > 0
		For nInd := 1 to Len(aTotal)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprime o Cabecalho da pagina de impressao.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Li > 59
				Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18))
				@ li, 000 PSay cCabTot
				li ++
			EndIf
			
			// Array contendo o total geral do relatorio
			aTotGer[Len(aTotGer),1] += aTotal[nInd,2]
			aTotGer[Len(aTotGer),2] += aTotal[nInd,3]
			aTotGer[Len(aTotGer),3] += aTotal[nInd,2] + aTotal[nInd,3]
			
			// Imprime total
			If !Empty(AllTrim(aTotal[nInd,1]))
					@ li, 014 PSay AllTrim(aTotal[nInd,1])
			EndIf
			@ li, 055 PSay Alltrim(Transform(aTotal[nInd,2],"99999"))
			@ li, 066 PSay Alltrim(Transform(aTotal[nInd,3],"99999"))
			@ li, 078 PSay Alltrim(Transform(aTotal[nInd,2] + aTotal[nInd,3] ,"99999"))
			li++
		Next
	Endif
	If Li > 59
		Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18))
		li ++
	EndIf
	@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
	li ++
	@ li, 000 PSay OemToAnsi(STR0018) //"TOTAL GERAL  ==> "
	@ li, 055 PSay Alltrim(Transform(aTotGer[Len(aTotGer),1],"99999"))
	@ li, 066 PSay Alltrim(Transform(aTotGer[Len(aTotGer),2],"99999"))
	@ li, 078 PSay Alltrim(Transform(aTotGer[Len(aTotGer),3],"99999"))
	li ++ // Pula uma linha


	@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
	li ++       
	@ li, 000 PSay OemToAnsi(STR0019) //"TOTAL GERAL DA(S) CAUSA(S)"
	li +=2  
	For nInd := 1 to Len(aTotCAU)
		If Li > 59
			Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18))
			li ++  
		Endif
		@ li, 000 PSay Iif(!empty(aTotCAU[nInd,1]),aTotCAU[nInd,1],SPACE(8))+" - "+iif(!Empty(aTotCAU[nInd,1]),FQNCNTAB("1",aTotCAU[nInd,1]),SPACE(TAMSX3("QI0_DESC")[1]))+" = "+Alltrim(Transform(aTotCAU[nInd,2],"99999")) + OemToAnsi(STR0012) //" FICHA(S)"
		li ++  		
	Next
	@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
	li ++  
	roda(CbCont,cbtxt,Tamanho) // Chama a funcao que gera o rodape
EnDif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] == 1
	SET PRINTER TO
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios e os indeices		             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea( cAlias )
RetIndex("QI2")
If file(cInd+OrdBagExt())
	Ferase(cInd+OrdBagExt())
EndIf


Return Nil
