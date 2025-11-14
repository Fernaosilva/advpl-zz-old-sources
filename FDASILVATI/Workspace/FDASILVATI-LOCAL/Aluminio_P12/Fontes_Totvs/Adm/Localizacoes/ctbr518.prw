#INCLUDE "ctbr518.ch"
#Include "Protheus.ch"


// 17/08/2009 -- Filial com mais de 2 caracteres


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CTBR518      ³Autor ³  Paulo Augusto       ³Data³ 22/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Este relatorio imprime a declaracao de pagtos provisorios  ³±±
±±³          ³ do IMPAC                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function CTBR518()
Local  nomeprog:="CTBR518"
Local cPerg:= "CTR518"
Local ApERG:={}
Local aArea:={}
Local dDataFim:=dDatabase

fCriaSx1(cPerg)

Pergunte( CPERG, .T. )
AaDD(aPerg,MV_PAR01)
AaDD(aPerg,MV_PAR02)
AaDD(aPerg,MV_PAR03)
AaDD(aPerg,MV_PAR04)
AaDD(aPerg,MV_PAR05)
AaDD(aPerg,MV_PAR06)



cTitulo:=OemToAnsi(STR0001) //"DEMONSTRATIVO DE CALCULO PROVISORIO  DE IMPAC"
cDesc:=	OemToAnsi(STR0002) +; //"Este programa irá imprimir o Demonstrativo"
			 	OemToAnsi(STR0003) //"de Calculo de Pagamentos Provisorios do IMPAC"

aArea:=GetArea()
dbSelectArea("CTG")
dbSetOrder(1)
CTG->(DbSeek(xFilial() + mv_par01))
While CTG->CTG_FILIAL = xFilial("CTG") .And. CTG->CTG_CALEND = mv_par01
	dDataFim	:= CTG->CTG_DTFIM
	CTG->(DbSkip())
EndDo
RestArea(aArea)


aDescCab:={} 
Aadd(aDescCab,".          " + STR0004 ) //"CALCULO DE PAGAMENTOS PROVISORIOS DO IMPAC      ."
Aadd(aDescCab,	".          " + STR0005 + Alltrim(Str(year(dDataFim))) +" / "+ "FATOR DE ACTUALIZACION: " +Alltrim(STR(MV_PAR06))+ "       ." ) //"EXERCICIO "

                                    
CtbR511(.T.,aPerg,"CTBR518",cTitulo,cDesc,nomeprog,cPerg,aDescCab)  
Return()                         

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CTR518V      ³Autor ³  Paulo Augusto       ³Data³ 22/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualizacao da pergunta 06 ref. a taxa do periodo contabil ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function CTR518V()
Local nTaxaCor:=0 
Local nTaxaAtu:=0
Local nTaxaAnt:=0
Local cMesAtu:= ""
Local cAnoAtu:= ""
Local cMesIn:= ""
Local cAnoIn:= ""
Local aArea:=Getarea() 
Local dDataFim:=dDataBase 


dbSelectArea("CTG")
dbSetOrder(1)
CTG->(DbSeek(xFilial() + mv_par01))
dIni:=CTG->CTG_DTINI
While CTG->CTG_FILIAL = xFilial("CTG") .And. CTG->CTG_CALEND = mv_par01
	dDataFim	:= CTG->CTG_DTFIM
	CTG->(DbSkip())
EndDo
If Month(dIni) ==1               
	cMesIn:= StrZero(12,2,0)
	cAnoIn:= Str(Year(dIni)-1,4,0) 
Else
	cMesIn:= StrZero(Month(dIni)-1,2,0)
	cAnoIn:= Str(Year(dIni),4,0) 
EndIf	
cMesAtu:= StrZero(Month(dDataFim),2,0) 
cAnoAtu:= Str(Year(dDataFim),4,0) 

DbSelectArea("SIE")   

If DbSeek( xFilial("SIE")+cAnoAtu +cMesAtu) 
	nTaxaAtu:=SIE->IE_INDICE
EndIf
If DbSeek( xFilial("SIE")+cAnoIn +cMesIn)
	nTaxaAnt:=SIE->IE_INDICE
EndIf
nTaxaCor:= NoRound(nTaxaAtu /  nTaxaAnt,4)

MV_PAR06:=nTaxaCor
      
RestArea(aArea)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ fCriaSx1     ³ Autor ³ Acacio Egas       ³ Data ³ 15/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ valida e carrega Pergunta.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fVldFormula()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CTBA160                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function fCriaSx1(cPerg)

Local aAreaSX1
Local aPergs := {}

aAdd(aPergs,{"Exercicio Contabil ?"		,"¿Ejercicio Contable ?"	,"Fiscal Year ?"		,"mv_ch1","C",3,00,00	,"G","","mv_par01",""					,""						,""						,""		,""					,""					,""					,"","","","","","","","","","","","","","","","","","CTG","S","",".CTR51001."	,""})
aAdd(aPergs,{"Cod. Config. Livros ?"	,"¿Codigo Config Libros ?"	,"T.Recs.Conf.Code ?"	,"mv_ch2","C",3,00,00	,"G","","mv_par02",""					,""						,""						,""		,""					,""					,""					,"","","","","","","","","","","","","","","","","","CTN","S","",".CTR51002."	,""})
aAdd(aPergs,{"Moeda ?"					,"¿Moneda ?"		  		,"Currency ?"			,"mv_ch3","C",2,00,00	,"G","","mv_par03",""					,""						,""						,""		,""					,""					,""					,"","","","","","","","","","","","","","","","","","CTO","S","",".CTR51003."	,""})
aAdd(aPergs,{"Folha Inicial ?"			,"¿Pagina de Inicio ?"		,"Initial Page ?"		,"MV_CH4","N",6,00,00	,"G","","mv_par04",""					,""						,""						,""		,""					,""					,""					,"","","","","","","","","","","","","","","","","",""	 ,"S","",".CTR51007."	,""})
aAdd(aPergs,{"Considerar ?"				,"¿Considerar ?"			,"Consider ?"			,"mv_ch5","N",1,00,01	,"C","","mv_par05","Mov. do Periodo" 	,"Mov. del Periodo"		,"Mov. of the period"	,""		,"Saldo Acumulado"	,"Saldo Acumulado"	,"Accrued balance"	,"","","","","","","","","","","","","","","","","",""	 ,"S","",".CTR51013."	,""})
aAdd(aPergs,{"Variacao do IMPAC ?"		,"¿Variacion del IMPAC ?"	,"IMPAC variation ?"	,"mv_ch6","N",7,4 ,		,"G","","mv_PAR06",""					,""						,""						,""		,""					,""					,""					,"","","","","","","","","","","","","","","","","",""	 ,"S","",".CTR51806."	,""})

// Ajusta erros de Atusx
aAreaSX1 := SX1->(GetArea())
DbSelectArea("SX1")
DbSetOrder(1)
If DbSeek(Padr(cPerg, Len(SX1->X1_GRUPO)) + "05" )

	If Empty(SX1->X1_DEF02)
	
		RecLock("SX1",.F.)
		SX1->X1_DEF01	:= "Mov. do Periodo"
		SX1->X1_DEFSPA1	:= "Mov. del Periodo"
		SX1->X1_DEFENG1 := "Mov. of the period"

		SX1->X1_DEF02   := "Saldo Acumulado"
		SX1->X1_DEFSPA2 := "Saldo Acumulado"
		SX1->X1_DEFENG2 := "Accrued balance"
		MsUnlock()
	
	Endif
EndIf

If DbSeek(Padr(cPerg, Len(SX1->X1_GRUPO)) + "06" )

	If SX1->X1_HELP<>".CTR51806." .or. SX1->X1_GSC<>"G"
		RecLock("SX1",.F.)
		SX1->X1_HELP	:= ".CTR51806."
		SX1->X1_GSC		:= "G"
		MsUnlock()
	Endif
EndIf

RestArea(aAreaSX1)

AjustaSx1(cPerg,aPergs)

Return