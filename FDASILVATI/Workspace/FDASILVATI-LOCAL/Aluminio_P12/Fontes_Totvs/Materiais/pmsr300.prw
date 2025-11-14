#INCLUDE "protheus.ch"
#INCLUDE "pmsr300.ch"
#DEFINE CHRCOMP If(aReturn[4]==1,15,18)

//------------------------------------RELEASE 4------------------------------------//
Function PMSR300()

If PMSBLKINT()
	Return Nil
EndIf

If FindFunction("TRepInUse") .And. TRepInUse()
	PMSR300R4()
Else
	Return PMSR300R3() // Executa versão anterior do fonte
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PMSR300R4 ºAutor  ³Paulo Carnelossi    º Data ³  21/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Release 4                                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PMSR300R4()
Local aArea := GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Interface de impressao                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport := ReportDef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica as Perguntas Seleciondas                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                             ³
//³ MV_PAR01 : Projeto   de ?                                              ³
//³ MV_PAR02 : Ate?                                                        ³
//³ MV_PAR03 : Numero de dias                                     		   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !Empty(oReport:uParam)
	Pergunte(oReport:uParam,.F.)
EndIf	

oReport:PrintDialog()

RestArea(aArea)
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Paulo Carnelossi    º Data ³  21/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Release 4                                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ReportDef()
Local cPerg		:= "PMR300"
Local cDesc1   := STR0001 //"Este relatorio ira imprimir a consulta gerencial solicitada e o cronograma financeiro previsto x realizado para execucao dos projetos/EDTs/Tarefas cadastrados na consulta."
Local cDesc2   := ""
Local cDesc3   := ""

Local oReport
Local oConsGerProj
Local oFluxo
Local nX

Local aOrdem  := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oReport := TReport():New("PMSR300",STR0002, cPerg, ;
			{|oReport| ReportPrint(oReport)},;
			cDesc1 )
//STR0002 "Consulta Gerencial - Cronograma Financeiro Previsto x Realizado"

oConsGerProj := TRSection():New(oReport, STR0011, { "AJ8" }, aOrdem /*{}*/, .F., .F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da secao utilizada pelo relatorio                               ³
//³                                                                        ³
//³TRSection():New                                                         ³
//³ExpO1 : Objeto TReport que a secao pertence                             ³
//³ExpC2 : Descricao da seçao                                              ³
//³ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   ³
//³        sera considerada como principal para a seção.                   ³
//³ExpA4 : Array com as Ordens do relatório                                ³
//³ExpL5 : Carrega campos do SX3 como celulas                              ³
//³        Default : False                                                 ³
//³ExpL6 : Carrega ordens do Sindex                                        ³
//³        Default : False                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRCell():New(oConsGerProj,	"AJ8_CODPLA"	,"AJ8",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
oConsGerProj:SetLineStyle()

//-------------------------------------------------------------
oFluxo := TRSection():New(oReport, STR0012, , /*{aOrdem}*/, .F., .F.)
TRCell():New(oFluxo, "AJ8_CONTAG"		,"AJ8"	,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oFluxo, "AJ8_DESCCG"		,"AJ8"	,/*Titulo*/,/*Picture*/,20/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oFluxo, "AJ8_INDIC" ,"","P/R"/*Titulo*/,"@!"/*Picture*/,1/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)

For nX := 1 TO 6   // no relatório deve ter sempre 6 periodos
	TRCell():New(oFluxo, "PERIODO-"+Str(nX,1)+"_V","","Periodo-"+Str(nX,1)+CRLF+STR0009/*Titulo*/,"@E 999,999,999,999.99"/*Picture*/,15/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/,,,"RIGHT")  //"Valor"
	TRCell():New(oFluxo, "PERIODO-"+Str(nX,1)+"_P","","Periodo-"+Str(nX,1)+CRLF+STR0010/*Titulo*/,"@E 999%"/*Picture*/,4/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/,,,"RIGHT")  //"Perc."
Next

oFluxo:Cell("AJ8_DESCCG"):SetLineBreak()
oFluxo:SetHeaderPage()
oFluxo:SetColSpace(0) 

Return(oReport)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrint ºAutor  ³Paulo Carnelossi    º Data ³ 21/08/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Release 4                                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ReportPrint(oReport)

Local dAuxFim
Local dAuxIni
Local aAuxImp  := {}

Private lIniData	:= Empty(mv_par02).Or.empty(mv_par03)

oReport:SetMeter(Max(100,AJ8->(LastRec())))

dbSelectArea("AJ8")
dbSetOrder(1)
If dbSeek(xFilial()+mv_par01)
	aHandleTot1	:= PmsIniGCRE(mv_par01,CTOD("31/12/2025"))
	aHandleTot2 := PmsIniGCTP(mv_par01,CTOD("31/12/2025"))
	aAuxImp  := {}
	dAuxFim	 := Nil
	Do Case
		Case mv_par04==1
			dAuxIni := mv_par02
		Case mv_par04==2
			dAuxIni := mv_par02
			If DOW(dAuxIni)<>1
				dAuxIni -= DOW(dAuxIni)-1
			EndIf
		Case mv_par04==3
			dAuxIni := CTOD("01/"+StrZero(MONTH(mv_par02),2,0)+"/"+StrZero(YEAR(mv_par02),4,0))-1
	EndCase
	While dAuxFim==Nil .Or. dAuxFim < mv_par03
		Do Case
			Case mv_par04 == 1
				dAuxFim := dAuxIni+5
			Case mv_par04==2
				dAuxFim := dAuxIni+(5*7)
			Case mv_par04==3
				dAuxFim := dAuxIni+(5*31)
				dAuxFim := CTOD("01/"+StrZero(MONTH(dAuxFim),2,0)+"/"+StrZero(YEAR(dAuxFim),4,0))-1
		EndCase
		dx := dAuxIni
		While dx <= dAuxFim
			aHandle	:= PmsIniGCRE(mv_par01,dx)
			aHandle2:= PmsIniGCTP(mv_par01,dx)
			AJ8->(dbSeek(xFilial()+mv_par01))
			While !Eof() .And. AJ8->AJ8_FILIAL+AJ8->AJ8_CODPLAN==xFilial()+mv_par01
				PmR300_Add(oReport,aAuxImp,2,AJ8->AJ8_CONTAG,AJ8->(RecNo()))
				PmR300_Add(oReport,aAuxImp,4,AJ8->AJ8_CONTAG,AJ8->(RecNo()))				
				dbSkip()
			End
			Do Case
				Case mv_par04 == 1
					dx++
				Case mv_par04==2
					dx+= 7
				Case mv_par04==3
					dx+= 35
					dx := CTOD("01/"+StrZero(MONTH(dx),2,0)+"/"+StrZero(YEAR(dx),4,0))-1
			EndCase
		End
		dAuxIni := dx
	End
	
	PmR300_Imp(oReport, aAuxImp)      
	oReport:EndPage()
	
EndIf

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ PMR300_Add  ³ Autor ³ Edson Maricate      ³ Data ³21.06.2001³±±
±±³          ³             ³       ³ Paulo Carnelossi(R4)³      ³21.08.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega o array de impressao                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PMR300_Add()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PmR300_Add(oReport, aAuxImp,nPosArray,cEntidade,nRecno)
Local aArea    := {}
Local x        := 0

Aadd( aArea, AJ8->( GetArea() ) )
Aadd( aArea, GetArea() )

oReport:IncMeter()

nPosAux := aScan(aAuxImp,{|x|x[1]=="AJ8" .And. x[2]==nRecNo })
If nPosAux <= 0
	aAdd(aAuxImp,{"AJ8",nRecNo,{},0,.T.,0,0,.T.,0})
	nPosAux := Len(aAuxImp)
EndIf
If nPosArray==4
	aAuxImp[nPosAux][4] := PmsRetCGER(aHandleTot1,cEntidade)[1]
	aAuxImp[nPosAux][7] := PmsRetCGER(aHandleTot2,cEntidade)[1]
Else
	aAdd(aAuxImp[nPosAux][3],{dx,PmsRetCGER(aHandle,cEntidade)[1],PmsRetCGER(aHandle2,cEntidade)[1]})
EndIf

For x := 1 to Len(aArea)
	RestArea(aArea[x])
Next
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ PMR300_Imp  ³ Autor ³ Edson Maricate      ³ Data ³21.06.2001³±±
±±³          ³             ³       ³ Paulo Carnelossi(R4)³      ³21.08.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega o array de impressao                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PMR300_Imp()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Pmr300_Imp(oReport, aAuxImp)

Local oConsGerProj := oReport:Section(1)
Local oFluxo := oReport:Section(2)

Local dAuxFim
Local dAuxIni
Local dCabFim
Local nX		:= 0


Do Case
	Case mv_par04==1
		dAuxIni := mv_par02
	Case mv_par04==2
		dAuxIni := mv_par02
		If DOW(dAuxIni)<>1
			dAuxIni -= DOW(dAuxIni)-1
		EndIf
	Case mv_par04==3
		dAuxIni := CTOD("01/"+StrZero(MONTH(mv_par02),2,0)+"/"+StrZero(YEAR(mv_par02),4,0))-1
EndCase
dCabIni := dAuxIni

Do Case
	Case mv_par04 == 1
		dCabFim := dCabIni+5
	Case mv_par04==2
		dCabFim := dCabIni+(5*7)
	Case mv_par04==3
		dCabFim := dCabIni+(5*31)
		dCabFim := CTOD("01/"+StrZero(MONTH(dCabFim),2,0)+"/"+StrZero(YEAR(dCabFim),4,0))-1
EndCase

dx := dCabIni
nPeriodo := 1

While dx <= dCabFim
	oFluxo:Cell("PERIODO-"+Str(nPeriodo,1)+"_V"):SetTitle(CRLF+STR0009)  //"Valor"
	oFluxo:Cell("PERIODO-"+Str(nPeriodo,1)+"_P"):SetTitle(DTOC(dx)+CRLF+"%"+STR0010)  //"Perc."
	nPeriodo++
	Do Case
		Case mv_par04 == 1
			dx++
		Case mv_par04==2
			dx+= 7
		Case mv_par04==3
			dx+= 35
			dx := CTOD("01/"+StrZero(MONTH(dx),2,0)+"/"+StrZero(YEAR(dx),4,0))-1
	EndCase
End

If Len(aAuxImp) > 0
	AJ8->(dbGoto(aAuxImp[1,2]))
EndIf

oConsGerProj:Init()
oConsGerProj:PrintLine()
oConsGerProj:Finish()

oReport:SkipLine()

oFluxo:Init()

While dAuxFim==Nil .Or. dAuxFim < mv_par03

	If oReport:Cancel()
		Exit
	Endif

	oReport:IncMeter()

	Do Case
		Case mv_par04 == 1
			dAuxFim := dAuxIni+5
		Case mv_par04==2
			dAuxFim := dAuxIni+(5*7)
		Case mv_par04==3
			dAuxFim := dAuxIni+(5*31)
			dAuxFim := CTOD("01/"+StrZero(MONTH(dAuxFim),2,0)+"/"+StrZero(YEAR(dAuxFim),4,0))-1
	EndCase
	For nx := 1 to Len(aAuxImp)
		AJ8->(dbGoto(aAuxImp[nx,2])) 
		If mv_par06==1 .Or. AJ8->AJ8_TIPO=='1'
			nColuna := 0
			dx := dAuxIni
			oFluxo:Cell("AJ8_INDIC"):SetValue("P")
			oFluxo:Cell("AJ8_CONTAG"):Show()
			oFluxo:Cell("AJ8_DESCCG"):Show()
			nPeriodo := 1
			
			While dx <= dAuxFim
				If !Empty(aAuxImp[nx,3]) 
					nPos := aScan(aAuxImp[nx][3],{|x|x[1]==dx})
					If nPos > 0 .And. aAuxImp[nx,8]
						
						If (aAuxImp[nx,3,npos,3]/aAuxImp[nx,7]*100) >= 100
							aAuxImp[nx,8] := .F.
						EndIf
						oFluxo:Cell("PERIODO-"+Str(nPeriodo,1)+"_V"):SetValue(If(mv_par05==1,aAuxImp[nx,3,npos,3],aAuxImp[nx,3,npos,3]-aAuxImp[nx,9]))
						oFluxo:Cell("PERIODO-"+Str(nPeriodo,1)+"_P"):SetValue(If(mv_par05==1,aAuxImp[nx,3,npos,3],aAuxImp[nx,3,npos,3]-aAuxImp[nx,9])/aAuxImp[nx,7]*100)
						aAuxImp[nx][9] := aAuxImp[nx,3,npos,3]
					Else
						oFluxo:Cell("PERIODO-"+Str(nPeriodo,1)+"_V"):SetValue(0)
						oFluxo:Cell("PERIODO-"+Str(nPeriodo,1)+"_P"):SetValue(0)
					EndIf
					nPeriodo++
				EndIf
				Do Case
					Case mv_par04 == 1
						dx++
					Case mv_par04==2
						dx+= 7
					Case mv_par04==3
						dx+= 35
						dx := CTOD("01/"+StrZero(MONTH(dx),2,0)+"/"+StrZero(YEAR(dx),4,0))-1
				EndCase
				nColuna++
			End
			oFluxo:PrintLine()

			nColuna := 0
			dx := dAuxIni
			oFluxo:Cell("AJ8_INDIC"):SetValue("R")
			oFluxo:Cell("AJ8_CONTAG"):Hide()
			oFluxo:Cell("AJ8_DESCCG"):Hide()
			nPeriodo := 1
			
			
			While dx <= dAuxFim
				If !Empty(aAuxImp[nx,3])
					nPos := aScan(aAuxImp[nx][3],{|x|x[1]==dx})
					If nPos > 0 .And. aAuxImp[nx,5]
						If (aAuxImp[nx,3,npos,2]/aAuxImp[nx,4]*100) >= 100
							aAuxImp[nx,5] := .F.
						EndIf
						oFluxo:Cell("PERIODO-"+Str(nPeriodo,1)+"_V"):SetValue(If(mv_par05==1,aAuxImp[nx,3,npos,2],aAuxImp[nx,3,npos,2]-aAuxImp[nx,6]))
						oFluxo:Cell("PERIODO-"+Str(nPeriodo,1)+"_P"):SetValue(If(mv_par05==1,aAuxImp[nx,3,npos,2],aAuxImp[nx,3,npos,2]-aAuxImp[nx,6])/aAuxImp[nx,4]*100)
						aAuxImp[nx][6] := aAuxImp[nx,3,npos,2]
					Else
						oFluxo:Cell("PERIODO-"+Str(nPeriodo,1)+"_V"):SetValue(0)
						oFluxo:Cell("PERIODO-"+Str(nPeriodo,1)+"_P"):SetValue(0)
					EndIf
					nPeriodo++
				EndIf
				Do Case
					Case mv_par04 == 1
						dx++
					Case mv_par04==2
						dx+= 7
					Case mv_par04==3
						dx+= 35
						dx := CTOD("01/"+StrZero(MONTH(dx),2,0)+"/"+StrZero(YEAR(dx),4,0))-1
				EndCase
				nColuna++
			End
			oFluxo:PrintLine()
		EndIf
	Next
	
	dAuxIni := dx
	dCabIni := dx
	Do Case
		Case mv_par04 == 1
			dCabFim := dCabIni+5
		Case mv_par04==2
			dCabFim := dCabIni+(5*7)
		Case mv_par04==3
			dCabFim := dCabIni+(5*31)
			dCabFim := CTOD("01/"+StrZero(MONTH(dCabFim),2,0)+"/"+StrZero(YEAR(dCabFim),4,0))-1
	EndCase
	
	dx := dCabIni
	nPeriodo := 1
	
	While dx <= dCabFim

		oFluxo:Cell("PERIODO-"+Str(nPeriodo,1)+"_V"):SetTitle(CRLF+STR0009)  //"Valor"
		oFluxo:Cell("PERIODO-"+Str(nPeriodo,1)+"_P"):SetTitle(DTOC(dx)+CRLF+"%"+STR0010)  //"Perc."
		nPeriodo++
		
		Do Case
			Case mv_par04 == 1
				dx++
			Case mv_par04==2
				dx+= 7
			Case mv_par04==3
				dx+= 35
				dx := CTOD("01/"+StrZero(MONTH(dx),2,0)+"/"+StrZero(YEAR(dx),4,0))-1
		EndCase
	End

	If dAuxFim < mv_par03
		oReport:EndPage()
	EndIf

End

oFluxo:Finish()

Return

//------------------------------------RELEASE 3------------------------------------//

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PMSR300R3³ Autor ³ Edson Maricate        ³ Data ³ 23.04.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao do cronograma financeiro previsto x realizado.    ³±±
±±³          ³baseado nas consultas gerenciais.                           ³±±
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

Function PMSR300R3()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define Variaveis                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1   := STR0001 //"Este relatorio ira imprimir a consulta gerencial solicitada e o cronograma financeiro previsto x realizado para execucao dos projetos/EDTs/Tarefas cadastrados na consulta."
Local cDesc2   := ""
Local cDesc3   := ""
Local cString  := "AJ8"
Local lDic     := .F.
Local lComp    := .T.
Local lFiltro  := .F.
Local wnrel    := "PMSR300"

Private nomeprog 	:= "PMSR300"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso ultrapasse, utiliza o tamanho grande de Lay-Out                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private Titulo  := STR0002 //"Consulta Gerencial - Cronograma Financeiro Previsto x Realizado"
Private Tamanho := "G"   // P/M/G
Private Limite  := 220 // 80/132/220
Private nli     := 100 // Contador de Linhas
Private aOrdem  := {}  // Ordem do Relatorio
Private cPerg   := "PMR300"  // Pergunta do Relatorio
Private aReturn := { STR0007, 1,STR0008, 1, 2, 1, ,1 }   //"Zebrado"###"Administracao"
//[1] Reservado para Formulario
//[2] Reservado para N§ de Vias
//[3] Destinatario
//[4] Formato => 1-Comprimido 2-Normal
//[5] Midia   => 1-Disco 2-Impressora
//[6] Porta ou Arquivo 1-LPT1... 4-COM1...
//[7] Expressao do Filtro
//[8] Ordem a ser selecionada
//[9]..[10]..[n] Campos a Processar (se houver)

Private lEnd    := .F.// Controle de cancelamento do relatorio
Private m_pag   := 1  // Contador de Paginas
Private nLastKey:= 0  // Controla o cancelamento da SetPrint e SetDefault

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica as Perguntas Seleciondas                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                             ³
//³ MV_PAR01 : Codigo do Plano ?                                           ³
//³ mv_par02 : Data inicial ?                                              ³
//³ mv_par03 : Data inicial ?                                              ³
//³ mv_par04 : Priodo   - 1:Diario 2:Semanal 3:Mensal                      ³
//³ mv_par05 : Projecao do valor 1:Acumulado , 2:Saldo                     ³
//³ mv_par06 : Imprime Detalhes ? 1:Sim , 2:Nao                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Envia para a SetPrint                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,lDic,aOrdem,lComp,Tamanho,,lFiltro)
If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	dbClearFilter() // Set Filter to
	Return
Endif
SetDefault(aReturn,cString)
If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	dbClearFilter() // Set Filter to
	Return
Endif

RptStatus({|lEnd| PMRDet300(@lEnd,wnRel,cString,nomeprog,Titulo)},Titulo)

Set Device To Screen
Set Printer To
If ( aReturn[5] = 1 )
	dbCommitAll()
	OurSpool(wnrel)
Endif
MS_FLUSH()

Return(.T.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ PMRDet300   ³ Autor ³ Edson Maricate      ³ Data ³28.11.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a impressao do detalhe da estrutura e do cronograma.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PmrDet270()                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PmrDet300(lEnd,wnRel,cString,NomeProg,Titulo)
Local dAuxFim
Local dAuxIni
Local aAuxImp  := {}

PRIVATE nValPrj	:= 0
Private Cabec1 		:= ""
Private Cabec2 		:= ""
Private lIniData	:= Empty(mv_par02).Or.empty(mv_par03)

PmsNewProc()

dbSelectArea("AJ8")
dbSetOrder(1)
If dbSeek(xFilial()+mv_par01)
	aHandleTot1	:= PmsIniGCRE(mv_par01,CTOD("31/12/2025"))
	aHandleTot2 := PmsIniGCTP(mv_par01,CTOD("31/12/2025"))
	aAuxImp  := {}
	dAuxFim	 := Nil
	Do Case
		Case mv_par04==1
			dAuxIni := mv_par02
		Case mv_par04==2
			dAuxIni := mv_par02
			If DOW(dAuxIni)<>1
				dAuxIni -= DOW(dAuxIni)-1
			EndIf
		Case mv_par04==3
			dAuxIni := CTOD("01/"+StrZero(MONTH(mv_par02),2,0)+"/"+StrZero(YEAR(mv_par02),4,0))-1
	EndCase
	While dAuxFim==Nil .Or. dAuxFim < mv_par03
		Do Case
			Case mv_par04 == 1
				dAuxFim := dAuxIni+5
			Case mv_par04==2
				dAuxFim := dAuxIni+(5*7)
			Case mv_par04==3
				dAuxFim := dAuxIni+(5*31)
				dAuxFim := CTOD("01/"+StrZero(MONTH(dAuxFim),2,0)+"/"+StrZero(YEAR(dAuxFim),4,0))-1
		EndCase
		dx := dAuxIni
		While dx <= dAuxFim
			aHandle	:= PmsIniGCRE(mv_par01,dx)
			aHandle2:= PmsIniGCTP(mv_par01,dx)
			AJ8->(dbSeek(xFilial()+mv_par01))
			While !Eof() .And. AJ8->AJ8_FILIAL+AJ8->AJ8_CODPLAN==xFilial()+mv_par01
				PmR300Add(aAuxImp,2,AJ8->AJ8_CONTAG,AJ8->(RecNo()))
				PmR300Add(aAuxImp,4,AJ8->AJ8_CONTAG,AJ8->(RecNo()))				
				dbSkip()
			End
			Do Case
				Case mv_par04 == 1
					dx++
				Case mv_par04==2
					dx+= 7
				Case mv_par04==3
					dx+= 35
					dx := CTOD("01/"+StrZero(MONTH(dx),2,0)+"/"+StrZero(YEAR(dx),4,0))-1
			EndCase
		End
		dAuxIni := dx
	End
	PmR300Imp(aAuxImp)      
	Roda(0,"",Tamanho)
EndIf

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ PMR300Add   ³ Autor ³ Edson Maricate      ³ Data ³21.06.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega o array de impressao                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PMR300Add()                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PmR300Add(aAuxImp,nPosArray,cEntidade,nRecno)
Local aArea    := {}
Local x        := 0

Aadd( aArea, AJ8->( GetArea() ) )
Aadd( aArea, GetArea() )

PmsIncProc()

nPosAux := aScan(aAuxImp,{|x|x[1]=="AJ8" .And. x[2]==nRecNo })
If nPosAux <= 0
	aAdd(aAuxImp,{"AJ8",nRecNo,{},0,.T.,0,0,.T.,0})
	nPosAux := Len(aAuxImp)
EndIf
If nPosArray==4
	aAuxImp[nPosAux][4] := PmsRetCGER(aHandleTot1,cEntidade)[1]
	aAuxImp[nPosAux][7] := PmsRetCGER(aHandleTot2,cEntidade)[1]
Else
	aAdd(aAuxImp[nPosAux][3],{dx,PmsRetCGER(aHandle,cEntidade)[1],PmsRetCGER(aHandle2,cEntidade)[1]})
EndIf

For x := 1 to Len(aArea)
	RestArea(aArea[x])
Next
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ PMR300Imp   ³ Autor ³ Edson Maricate      ³ Data ³21.06.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega o array de impressao                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PMR300Imp()                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Pmr300Imp(aAuxImp)

Local dAuxFim
Local dAuxIni
Local dCabFim
Local nX		:= 0


//                 ENTIDADE                        |          01/01/2002       |          01/01/2002       |          01/01/2002       |          01/01/2002       |          01/01/2002       |          01/01/2002       |
//                                                 |       Valor        |%Perc.|       Valor        |%Perc.|       Valor        |%Perc.|       Valor        |%Perc.|       Valor        |%Perc.|       Valor        |%Perc.|
//12345678901234567890 012345678901234567890123456 | 999,999,999,999.99 | 999% | 999,999,999,999.99 | 999% | 999,999,999,999.99 | 999% | 999,999,999,999.99 | 999% | 999,999,999,999.99 | 999% | 999,999,999,999.99 | 999% |

Cabec1 := STR0003 //"                  ENTIDADE                        |"
Cabec2 := STR0004 //"                                                  |       Valor        |%Perc.|       Valor        |%Perc.|       Valor        |%Perc.|       Valor        |%Perc.|       Valor        |%Perc.|       Valor        |%Perc.|"
Do Case
	Case mv_par04==1
		dAuxIni := mv_par02
	Case mv_par04==2
		dAuxIni := mv_par02
		If DOW(dAuxIni)<>1
			dAuxIni -= DOW(dAuxIni)-1
		EndIf
	Case mv_par04==3
		dAuxIni := CTOD("01/"+StrZero(MONTH(mv_par02),2,0)+"/"+StrZero(YEAR(mv_par02),4,0))-1
EndCase
dCabIni := dAuxIni

Do Case
	Case mv_par04 == 1
		dCabFim := dCabIni+5
	Case mv_par04==2
		dCabFim := dCabIni+(5*7)
	Case mv_par04==3
		dCabFim := dCabIni+(5*31)
		dCabFim := CTOD("01/"+StrZero(MONTH(dCabFim),2,0)+"/"+StrZero(YEAR(dCabFim),4,0))-1
EndCase

dx := dCabIni
While dx <= dCabFim
	Cabec1 += SPACE(10)+DTOC(dx)+SPACE(17-Len(DTOC(dx)))+STR0005 //"|"
	Do Case
		Case mv_par04 == 1
			dx++
		Case mv_par04==2
			dx+= 7
		Case mv_par04==3
			dx+= 35
			dx := CTOD("01/"+StrZero(MONTH(dx),2,0)+"/"+StrZero(YEAR(dx),4,0))-1
	EndCase
End
nLi	:= 0
nli := cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
nLi++
@ nLi,000 PSAY STR0006+mv_par01 //"Consulta : "
nLi++
nLi++
While dAuxFim==Nil .Or. dAuxFim < mv_par03
	PmsIncProc(,.5)
	Do Case
		Case mv_par04 == 1
			dAuxFim := dAuxIni+5
		Case mv_par04==2
			dAuxFim := dAuxIni+(5*7)
		Case mv_par04==3
			dAuxFim := dAuxIni+(5*31)
			dAuxFim := CTOD("01/"+StrZero(MONTH(dAuxFim),2,0)+"/"+StrZero(YEAR(dAuxFim),4,0))-1
	EndCase
	For nx := 1 to Len(aAuxImp)
		If nli > 58
			nLi	:= 0
			nli := cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
			nLi++
		EndIf
		AJ8->(dbGoto(aAuxImp[nx,2])) 
		If mv_par06==1 .Or. AJ8->AJ8_TIPO=='1'
			@ nli,000 PSAY AJ8->AJ8_CONTAG
			@ nli,022 PSAY Substr(AJ8->AJ8_DESCCG,1,26)
			nColuna := 0
			dx := dAuxIni
			@ nli,049+(nColuna*28) PSAY "P"
			While dx <= dAuxFim
				If !Empty(aAuxImp[nx,3]) 
					nPos := aScan(aAuxImp[nx][3],{|x|x[1]==dx})
					If nPos > 0 .And. aAuxImp[nx,8]
						@ nli,050+(nColuna*28) PSAY STR0005 //"|"
						@ nli,052+(nColuna*28) PSAY If(mv_par05==1,aAuxImp[nx,3,npos,3],aAuxImp[nx,3,npos,3]-aAuxImp[nx,9]) Picture "@E 999,999,999,999.99"
						@ nli,071+(nColuna*28) PSAY STR0005 //"|"
						@ nli,073+(nColuna*28) PSAY If(mv_par05==1,aAuxImp[nx,3,npos,3],aAuxImp[nx,3,npos,3]-aAuxImp[nx,9])/aAuxImp[nx,7]*100 Picture "@E 999%"
						aAuxImp[nx][9] := aAuxImp[nx,3,npos,3]
						If (aAuxImp[nx,3,npos,3]/aAuxImp[nx,7]*100) >= 100
							aAuxImp[nx,8] := .F.
						EndIf
					Else
						@ nli,050+(nColuna*28) PSAY STR0005 //"|"
						@ nli,052+(nColuna*28) PSAY 0 Picture "@E 999,999,999,999.99"
						@ nli,071+(nColuna*28) PSAY STR0005 //"|"
						@ nli,073+(nColuna*28) PSAY 0 Picture "@E 999%"
					EndIf
					If nColuna == 5
						@ nli,078+(nColuna*28) PSAY STR0005 //"|"
					EndIf
				EndIf
				Do Case
					Case mv_par04 == 1
						dx++
					Case mv_par04==2
						dx+= 7
					Case mv_par04==3
						dx+= 35
						dx := CTOD("01/"+StrZero(MONTH(dx),2,0)+"/"+StrZero(YEAR(dx),4,0))-1
				EndCase
				nColuna++
			End
			nLi++
			nColuna := 0
			dx := dAuxIni
			@ nli,049+(nColuna*28) PSAY "R"		
			While dx <= dAuxFim
				If !Empty(aAuxImp[nx,3])
					nPos := aScan(aAuxImp[nx][3],{|x|x[1]==dx})
					If nPos > 0 .And. aAuxImp[nx,5]
						@ nli,050+(nColuna*28) PSAY STR0005 //"|"
						@ nli,052+(nColuna*28) PSAY If(mv_par05==1,aAuxImp[nx,3,npos,2],aAuxImp[nx,3,npos,2]-aAuxImp[nx,6]) Picture "@E 999,999,999,999.99"
						@ nli,071+(nColuna*28) PSAY STR0005 //"|"
						@ nli,073+(nColuna*28) PSAY If(mv_par05==1,aAuxImp[nx,3,npos,2],aAuxImp[nx,3,npos,2]-aAuxImp[nx,6])/aAuxImp[nx,4]*100 Picture "@E 999%"
						aAuxImp[nx][6] := aAuxImp[nx,3,npos,2]
						If (aAuxImp[nx,3,npos,2]/aAuxImp[nx,4]*100) >= 100
							aAuxImp[nx,5] := .F.
						EndIf
					Else
						@ nli,050+(nColuna*28) PSAY STR0005 //"|"
						@ nli,052+(nColuna*28) PSAY 0 Picture "@E 999,999,999,999.99"
						@ nli,071+(nColuna*28) PSAY STR0005 //"|"
						@ nli,073+(nColuna*28) PSAY 0 Picture "@E 999%"
					EndIf
					If nColuna == 5
						@ nli,078+(nColuna*28) PSAY STR0005 //"|"
					EndIf
				EndIf
				Do Case
					Case mv_par04 == 1
						dx++
					Case mv_par04==2
						dx+= 7
					Case mv_par04==3
						dx+= 35
						dx := CTOD("01/"+StrZero(MONTH(dx),2,0)+"/"+StrZero(YEAR(dx),4,0))-1
				EndCase
				nColuna++
			End
			nLi++
		EndIf
	Next
	dAuxIni := dx
	Cabec1 := STR0003 //"                  ENTIDADE                        |"
	dCabIni := dx
	Do Case
		Case mv_par04 == 1
			dCabFim := dCabIni+5
		Case mv_par04==2
			dCabFim := dCabIni+(5*7)
		Case mv_par04==3
			dCabFim := dCabIni+(5*31)
			dCabFim := CTOD("01/"+StrZero(MONTH(dCabFim),2,0)+"/"+StrZero(YEAR(dCabFim),4,0))-1
	EndCase
	dx := dCabIni
	While dx <= dCabFim
		Cabec1 += SPACE(10)+DTOC(dx)+SPACE(17-Len(DTOC(dx)))+STR0005 //"|"
		Do Case
			Case mv_par04 == 1
				dx++
			Case mv_par04==2
				dx+= 7
			Case mv_par04==3
				dx+= 35
				dx := CTOD("01/"+StrZero(MONTH(dx),2,0)+"/"+StrZero(YEAR(dx),4,0))-1
		EndCase
	End
	If dAuxFim < mv_par03
		nLi	:= 0
		nli := cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
		nLi++
	EndIf
End

Return