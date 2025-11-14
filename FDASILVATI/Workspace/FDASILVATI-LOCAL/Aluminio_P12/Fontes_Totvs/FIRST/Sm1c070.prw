#INCLUDE "SM1C070.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ SM1C070  ³ Autor ³ Eduardo de Souza      ³ Data ³ 26/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Orcado x Real                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1C070                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SM1C070()

Local cTitulo := OemToAnsi(STR0001) //"Orcado x Real"
Local cPerg   := "M1C070"
Local Tamanho := "M"
Local aPerg   := {}

Aadd(aPerg,{"M1C070","01","De Categoria       ?","De Categoria       ?","To Category        ?","mv_ch1","C",10,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SED"})
Aadd(aPerg,{"M1C070","02","Ate Categoria      ?","A Categoria        ?","Fron Category      ?","mv_ch2","C",10,0,0,"G","","mv_par02","","","","ZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","SED"})
Aadd(aPerg,{"M1C070","03","Moeda              ?","¨Cual moneda       ?","Which currency     ?","mv_ch3","N", 1,0,1,"C","","mv_par03","","","",'&GetMv("MV_MOEDA1")',"","","","",'&GetMv("MV_MOEDA2")',"","","","",'&GetMv("MV_MOEDA3")',"","","","",'&GetMv("MV_MOEDA4")',"","","","",'&GetMv("MV_MOEDA5")',""})

CreateSX1(aPerg)

NewMv("MV_MASCNAT","0","C",	"Mascara do codigo da natureza do titulo financeiro. Devera ser informado o numero de digitos para cada nível. Ex.: '242' = '99.9999.99'",;			//PORTUGUES
							"Mascara del  codigo de la modalidad del titulo financiero, debe ser informado el numero de dígito para cada nivel. Ex.: '242' = '99.9999.99'",;	//ESPANHOL
							"Mask of the class code of the financial bill, the number of digits for each level must be informed. Ex.: '242' = '99.9999.99'")					//INGLES

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01    De Categoria                                     ³
//³ mv_par02    Ate Categoria                                    ³
//³ mv_par03    Moeda                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnRel:= SetPrint("SM1C070",cTitulo,cPerg,Tamanho,.F.,.T.)

SetDefault()

RptStatus({|lEnd| SM1C070Imp(@lEnd,cTitulo,wnRel,Tamanho)},cTitulo)

EndPrint()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³SM1C070Imp³ Autor ³ Eduardo de Souza      ³ Data ³ 26/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Envia para funcao que faz a impressao do relatorio.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM1C070Imp(ExpL1,ExpC1,ExpC2,ExpC3)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 - lEnd                                               ³±±
±±³          ³ ExpC1 - Titulo do Relatorio                                ³±±
±±³          ³ ExpC2 - Nome do Relatorio                                  ³±±
±±³          ³ ExpC3 - Tamanho do Relatorio (P/M/G)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1C070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SM1C070Imp(lEnd,cTitulo,wnRel,Tamanho)

Local cCabec1   := " "
Local cCabec2   := " "
Local nLin      := 080
Local nVlrOrc := 0
Local nVlrReal:= 0
Local oSetPrint := GetObjPrinter()
Local cCodAnt:="",nTotMasc:=0,nValor:=0,nRealiz:=0
Local lPriVez:=.t., nI
Local aNiveis := {}
Local cMascNat := GetMv("MV_MASCNAT")
Private cFilSED := ""
Private cFilSE9 := ""
Private cFilSE5 := ""

// 0        1         2         3         4         5         6         7         8         9        10        11        12        13
//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012//
//CATEGORIA             DESCRICAO                                 DT INICIAL  DT FINAL              ORCADO            REALIZADO  PERC.

cCabec1:= OemToAnsi(STR0002) //CATEGORIA             DESCRICAO                                 DT INICIAL DT FINAL               ORCADO            REALIZADO PERC.

DbSelectArea("SE9")
DbSetOrder(1)

DbSelectArea("SE5")
DbSetOrder(6)

DbSelectArea("SED") 
DbSetOrder(1)          

oSetPrint:SendPrtInfo()

DbSeek(xFilial("SED")+mv_par01,.T.)
    
cFilSED := xFilial("SED")
While SED->ED_FILIAL == cFilSED .And. !Eof() .And. SED->ED_CODCAT >= mv_par01 .And. SED->ED_CODCAT <= mv_par02
	
	If lEnd
		nLin++
		@ PROW()+1,001 PSAY OemToAnsi(STR0003) // "CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	If cMascNat <> "0" 
	
		If lPriVez
			cCodAnt := 	SED->ED_CODCAT
			nTotMasc := 0
			For nI := 1 to len(cMascNat)
				nTotMasc += Val(Subs(cMascNat,nI,1))
				aadd(aNiveis,{Subs(SED->ED_CODCAT,1,nTotMasc),0,0})
			Next nI
			lPriVez := .F.
		EndIf	
		
		If cCodAnt <> SED->ED_CODCAT
			// Imprimo ultimo nivel
			If aNiveis[len(cMascNat),2] > 0 .OR. aNiveis[len(cMascNat),3] > 0
				@ nlin, 001 PSay "Total - " + Mascara(aNiveis[len(cMascNat),1])
				@ nlin, 086 PSay Transform(aNiveis[len(cMascNat),2],PesqPict("SE9","E9_VALOR"))
				@ nlin, 107 PSay Transform(aNiveis[len(cMascNat),3],PesqPict("SE5","E5_VALPAG"))
				@ nLin, 128 PSay Transform(((aNiveis[len(cMascNat),3]/aNiveis[len(cMascNat),2])*100),"999")+"%"
				nLin+=2
			EndIf	
			aNiveis[len(cMascNat),1] := SED->ED_CODCAT // ultimo nivel eh completo
			aNiveis[len(cMascNat),2] := 0  
			aNiveis[len(cMascNat),3] := 0  
			nI := nTotMasc - Val(Right(cMascNat,1))
			Do While nI > 0
	   		nPos := ascan(aNiveis, {|x| x[1] = Subs(cCodAnt,1,nI)})
				If Subs(SED->ED_CODCAT,1,nI) <> Subs(cCodAnt,1,nI)
					If nLin > 62
						Cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho)
						nLin:= 8
	   				EndIf
	   				If aNiveis[nPos,2] > 0 .OR. aNiveis[nPos,3] > 0
						@ nLin, 001 PSay "Total - " + Mascara(aNiveis[nPos,1])
						@ nLin, 086 PSay Transform(aNiveis[nPos,2],PesqPict("SE9","E9_VALOR"))
						@ nLin, 107 PSay Transform(aNiveis[nPos,3],PesqPict("SE5","E5_VALPAG"))
						@ nLin, 128 PSay Transform(((aNiveis[nPos,3]/aNiveis[nPos,2])*100),"999")+"%"
						nLin+=2
					EndIf	
					aNiveis[nPos,1] := Subs(SED->ED_CODCAT,1,nI)
					aNiveis[nPos,2] := 0
					aNiveis[nPos,3] := 0
				EndIf
				nI := If(nPos>1,Len(aNiveis[nPos-1,1]),0)
			EndDo
			cCodAnt := 	SED->ED_CODCAT
		EndIf		
		
	EndIf
	
	nValor := 0
	nRealiz := 0
	lOrcMoeda := If( SE9->(DbSeek(xFilial("SE9")+SED->ED_CODCAT+Str(mv_par03,1))) , .T., .F. )

	If lOrcMoeda 
	   bCond := {|| E9_CODCAT == SED->ED_CODCAT .And. E9_MOEDA == Str(mv_par03,1) }
	   bOrc  := {|| SE9->E9_VALOR}
	Else
	   SE9->(DbSeek(xFilial("SE9")+SED->ED_CODCAT+"1"))  //assume orcamento na moeda 1
	   bCond := {|| E9_CODCAT == SED->ED_CODCAT .And. E9_MOEDA == "1" }   
	   bOrc  := {|| xMoeda(SE9->E9_VALOR,Val(SE9->E9_MOEDA),mv_par03,dDataBase()) }
	EndIf
	
	If SE9->(Eof())
		dbSelectArea("SED")
		dbSkip()
		Loop
	EndIf   
		
	cFilSE9 := xFilial("SE9")
	While SE9->E9_FILIAL == cFilSE9 .And. SE9->(!Eof() .And. Eval(bCond) )

		If nLin > 60
			Cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho)
			nLin:= 8
		EndIf

		@ nLin,000 PSay If (cMascNat<>"0",Mascara(SED->ED_CODCAT),SED->ED_CODCAT)
		@ nLin,022 PSay SED->ED_DESCRI
	   	@ nLin,065 PSay DTOC(SE9->E9_DTINIC)
		@ nLin,076 PSay DTOC(SE9->E9_DTFINAL)
		   	
		nVlrOrc := Eval(bOrc)
		nValor  += nVlrOrc
		@ nLin,086 PSay nVlrOrc PICTURE PesqPict("SE9","E9_VALOR")

		nVlrReal:= 0

	    //Pesquisa e acumula valor real
		If SE5->(DbSeek(xFilial("SE5")+SED->ED_CODCAT))
			cFilSE5 := xFilial("SE5")
			While SE5->E5_FILIAL == cFilSE5 .And. SE5->(!Eof() .And. E5_CODCAT == SED->ED_CODCAT)
				If SE5->(E5_DTCRED >= SE9->E9_DTINIC .And. E5_DTCRED <= SE9->E9_DTFINAL)
					nVlrReal += xMoeda(SE5->E5_VALPAG, 1, mv_par03, SE5->E5_DTCRED )   //SE5->E5_VALPAG
				EndIf
				SE5->(DbSkip())
			EndDo
		EndIf
		nRealiz += nVlrReal
		@ nLin,107 PSay nVlrReal PICTURE PesqPict("SE5","E5_VALPAG")
		@ nLin,128 PSay Transform(((nVlrReal/nVlrOrc)*100),"999")+"%"
		nLin++
			
		SE9->(DbSkip())

	EndDo
	
	If cMascNat <> "0"
		//acumulo os valores em todo os niveis 
		For nI := 1 to len(cMascNat)
			aNiveis[nI,2] += nValor
			aNiveis[nI,3] += nRealiz
		Next nI
	Endif
			
	dbSelectArea("SED")
	DbSkip()

EndDo

// Imprime ultimos totais dos niveis quando impressao for por natureza
If cMascNat <> "0"
	
	nI := nTotMasc
	Do While nI > 0
		nPos := ascan(aNiveis, {|x| x[1] = Subs(cCodAnt,1,nI)})
		If Subs(SED->ED_CODCAT,1,nI) <> Subs(cCodAnt,1,nI)
			If nLin > 62
				Cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho)
				nLin:= 8
    		EndIf
    		If aNiveis[nPos,2] > 0 .OR. aNiveis[nPos,3] > 0
				@ nLin, 001 PSay "Total - " + Mascara(aNiveis[nPos,1])
				@ nLin, 086 PSay Transform(aNiveis[nPos,2],"@E 99,999,999,999.99")
				@ nLin, 107 PSay Transform(aNiveis[nPos,3],"@E 99,999,999,999.99")
				@ nLin, 128 PSay Transform(((aNiveis[nPos,3]/aNiveis[nPos,2])*100),"999")+"%"
				nLin+=2
			EndIf	
			aNiveis[nPos,1] := Subs(SED->ED_CODCAT,1,nI)
			aNiveis[nPos,2] := 0
			aNiveis[nPos,3] := 0
		EndIf
		nI := If(nPos>1,Len(aNiveis[nPos-1,1]),0)
	EndDo
EndIf

If nLin <> 80
	Roda()
EndIf

SE5->(DbSetOrder(1))

Return