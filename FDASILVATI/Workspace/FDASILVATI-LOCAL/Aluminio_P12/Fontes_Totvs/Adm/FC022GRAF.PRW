#include "PROTHEUS.CH"
#include "MSGRAPHI.CH"
#INCLUDE "REPORT.CH"
#INCLUDE "FWCOMMAND.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FC220GRAF.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Fc022Graf ºAutor  ³ FSW           º Data ³  08/18/11   	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta a tela para escolher tipo do gráfico.                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 

User Function Fc022Graf(aHeader, cAliasTRB, aPeriodos)

Local aCombo := {STR0001, STR0002} //"Linha"#"Barra"
Local aCombo2 := {STR0003, STR0004} //"Gráfico 2D"#"Gráfico 3D"
Local cCombo2 := ""
Local cCombo  := ""
Local oGrafDlg, oDlg, oGraphic, oCheck1, oCombo, oCombo2
Local lPrjCni := FindFunction("PRJCNI") .or. GetRpoRelease("R6")

If lPrjCni
	DEFINE MSDIALOG oDlg TITLE STR0005 FROM 00,00 to 10,40 //"Tipo de Gráfico"
	
		@ 10, 70 COMBOBOX oCombo VAR cCombo ITEMS aCombo SIZE 80,20 PIXEL OF oDlg
		@ 01, 01 SAY STR0006 SIZE 10,10 OF oDlg  //"Escolha o Tipo de Série:"
		
	    @ 30, 70 COMBOBOX oCombo2 VAR cCombo2 ITEMS aCombo2 SIZE 80,20 PIXEL OF oDlg
	    @ 02.5, 01 SAY STR0007 SIZE 10,10 OF oDlg  //"Modo de Exibição:"
		
		@ 05, 13 BUTTON STR0008 SIZE 030,11 ACTION (Fc022ExibeGraf(cCombo,cCombo2, cAliasTRB, aHeader, aPeriodos)) //"Ok"
		@ 05, 21 BUTTON STR0009 SIZE 030,11 ACTION (oDlg:End()) //"Sair"
	
	ACTIVATE MSDIALOG oDlg 
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Fc022ExibeGraf 	ºAutor  ³FSW		 º Data ³  11/10/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta e Exibe o gráfico                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 

Static Function Fc022ExibeGraf(cTpGraf, c3D, cAliasTRB, aLegenda, aPeriodos)
Local oGrafDlg, oGraphic
Local lPrjCni := FindFunction("PRJCNI") .or. GetRpoRelease("R6")
Local nA := 0
Local aExibe := {} // Dados com valores do grafico
Local cSearch := CHR(13) + CHR(10)
Local cSubstitui := " "
Local nMaior := 0
Local nMenor := 0
Local nEscala:= 0
Local nLen := Len(aPeriodos)   
Local lInvalido := .F.

If lPrjCni
	DEFINE DIALOG oGrafDlg TITLE STR0010 FROM 00,00 TO 600,800 PIXEL //"Gráfico CNI - Fluxo por Natureza"

	// Cria o gráfico
  	oGraphic := TMSGraphic():New( 01,01,oGrafDlg,,,RGB(239,239,239),400,300)  
  	oGraphic:SetMargins(2,6,6,6)
  	oGraphic:SetLegenProp(GRP_SCRRIGHT, CLR_LIGHTGRAY, GRP_AUTO,.T.)

  	// Itens do Gráfico
  	If left(cTpGraf, 1) == "B"
  		nSerie := oGraphic:CreateSerie( 4, STR0011, 2, .T. ) //"Valor"
  	Else
  		nSerie := oGraphic:CreateSerie( 1, STR0011, 2, .T. ) //"Valor"
  	EndIf		                                                
  	
  	If Substr(c3D, 9, 1) == "2" 
  		oGraphic:l3D := .F.
  	EndIf	

	dbSelectArea(cAliasTRB)
	dbSetOrder(1)
                  
	//+------------------------------------------------+
	//|Posiciona no Final, pois sempre tenho que pegar |
	//|o Saldo Final da Consulta para gerar o Grafico  |
	//+------------------------------------------------+
	dbGoBottom()
	For nA := 1 to (nLen*3)
		//para não gerar erro log na ifs nMaior e nMenor e no obj oGraphic   
 		lInvalido := Iif (ValType((cAliasTRB)->(FieldGet(nA+3))) == "C" .OR. Empty((cAliasTRB)->(FieldGet(nA+3))), .T., .F.)
 		
 		If nMaior < Iif(lInvalido, 0, (cAliasTRB)->(FieldGet(nA+3)))
  			nMaior := (cAliasTRB)->(FieldGet(nA+3))
  		EndIf
	  		
  		If nMenor > Iif(lInvalido, 0, (cAliasTRB)->(FieldGet(nA+3))) 
	  		nMenor := (cAliasTRB)->(FieldGet(nA+3))
  		EndIf
	  		
  		AAdd (aExibe, Iif(lInvalido, 0, (cAliasTRB)->(FieldGet(nA+3))))
	  	
  	Next nA

  	//Valor de Escala
	nEscala := Val("2"+Replicate("0", Max(Len(AllTrim(Str(Int(nMenor)))), Len(AllTrim(Str(Int(nMaior)))))-2))
  	oGraphic:SetRangeY(nMenor,nMaior,nEscala)
  	
  	For nA := 2 to Len(aLegenda)
  		aLegenda[nA] := STRTRAN(aLegenda[nA],cSearch,cSubstitui ) // Tira quebra de linha da legenda para correta exibicao.
  		oGraphic:Add(nSerie, aExibe[nA-1], aLegenda[nA], CLR_BLUE) 
  	Next nA	
  	
	ACTIVATE DIALOG oGrafDlg CENTERED
EndIf
 
Return  