#INCLUDE "plsr018o.ch"
#include "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLSR018OD³ Autor ³ Alexander			    ³ Data ³ 22.03.07 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Demonstrativo de Pagamento  (Odontológico)                 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSR018OD(cRda,cAnoP,cMesP)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis padroes para todos os relatorios...                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL wnRel		 := ""
LOCAL cDesc1   	 := STR0001 //"Relatório de Pagamento RDA Odontológico"
LOCAL cDesc2   	 := ""
LOCAL cDesc3   	 := " "
LOCAL Tamanho  	 := "M"
LOCAL cString  	 := "BD7"
LOCAL cCodOpe  	 := PlsIntPad()
LOCAL cRdaDe   	 := cRda
LOCAL cRdaAte  	 := cRda
LOCAL cAno     	 := cAnoP
LOCAL cMes     	 := cMesP
LOCAL cClaPre  	 := ""
LOCAL nLayout  	 := 2
LOCAL lEnd	     := .T.
LOCAL aOrd     	 := {}
LOCAL aRet 	    := {.T.,""}
PRIVATE cNomeProg:= "PLSR018OD"
PRIVATE cPerg    := "PL018O"
PRIVATE Titulo   := STR0002 //"Demonstrativo de Pagamento Odontológico"
PRIVATE aReturn  := { "Zebrado", 1,"Administração", 2, 2, 1, "", 1 }
PRIVATE nLastKey :=0
PRIVATE cabec1   := ""
PRIVATE cabec2   := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza variavel														 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnRel := "PLSR018OD"+AllTrim(cRda)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Altera o Set Epch para 1910                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
nEpoca := SET(5, 1910)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama SetPrint                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
wnRel := SetPrint(cString, wnRel,cPerg, @Titulo, cDesc1, cDesc2, cDesc3, .T., aOrd, .F., Tamanho)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configura impressora                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetPrintFile(wnRel)
SetDefault(aReturn,cString)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Emite relat¢rio                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
R018OImp(@lEnd, wnRel, cString,cCodOpe,cRdaDe,cRdaAte,cAno,cMes,cClaPre,nLayout,aRet)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Flush																	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Ms_Flush()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return aRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ R018OImp ³ Autor ³ Alexander		     ³ Data ³ 22.03.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Chamada do Relatorio                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function R018OImp(lEnd, wnRel, cString, cCodOpe, cRdaDe, cRdaAte, cAno, cMes, cClaPre, nLayout,aRet)
LOCAL i,j,x			:= 0
LOCAL x1,x2,x3,x4	:= 0
LOCAL aDados 		:= {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta dados												 	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aDados, MtaDados(cCodOpe, cRdaDe, cRdaAte, cAno, cMes, cClaPre))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se teve retorno									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aDados[1]) > 0

	For x := 1 To Len(aDados)
	
		If Len(aDados[x]) == 0
			Loop
		EndIf
		
		For i:= 13 To 23
			If Len(aDados[x, i]) < 15
				For j := Len(aDados[x, i]) + 1 To 15
					If AllTrim(Str(i)) $ "19,20,21,22"
						aAdd(aDados[x, i], 0)
					ElseiF AllTrim(Str(i)) $ "18"
						aAdd(aDados[x, i], CToD(""))
					Else
						aAdd(aDados[x, i],"")
					EndIf
				Next j
			EndIf
		Next i
		
		For i := 33 To 33
			If Len(aDados[x, i]) < 1
				aAdd(aDados[x, i], { "", 0 })
			EndIf
		Next i
		
		
		For x1 := 1 To Len(aDados[x, 02])
			li := 80
			IF li > 58
				li := CabImp(.T.,aDados[x, 02,x1])
			End
			
			@ li, 0002 PSay "1-Registro ANS"
			@ li, 0040 PSay "3-Nome da Operadora"
			@ li, 0098 PSay "4-CNPJ Operadora"
			@ li, 0176 PSay "5-Periodo de Processamento"
			li++
			@ li, 0002 PSay aDados[x, 01]
			@ li, 0040 PSay PadR(aDados[x, 03, x1],36)
			@ li, 0098 PSay aDados[x, 04, x1]
			@ li, 0176 PSay DToC(aDados[x, 05,x1,1])
			@ li, 0185 PSay " à "
			@ li, 0188 PSay DToC(aDados[x, 05,x1,2])
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			@ li, 000 PSay "Dados do Prestador"
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			@ li, 0002 PSay "6-Código na Operadora"
			@ li, 0076 PSay "7-Nome do Contratado"
			@ li, 0176 PSay "8-CPF/CNPJ Contratado"
			li++
			@ li, 0002 PSay (aDados[x, 06, x1])
			@ li, 0076 PSay (aDados[x, 07, x1])
			@ li, 0176 PSay (aDados[x, 08, x1])
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++ 
			@ li, 000 PSay "Dados do Pagamento"
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
		                    
			For x2 := 1 To Len(aDados[x, 09,x1])
			
				@ li, 0002 PSay "9-Numero do Lote"           

				For x3 := 1 To Len(aDados[x, 12,x1, x2])
					if x3 <> 1 
						li++
						@ li, 000 PSAY Replicate("-",220)
						li++                                  
                    EndIf
					@ li, 0028 PSay "10-Código do Beneficiário"
					@ li, 0111 PSay "11-Nome do Beneficiário"
					@ li, 0176 PSay "12-Numero da Guia"
					li++
					if x3 == 1 
						@ li, 0002 PSay aDados[x, 09,x1, x2]
					EndIf	
					@ li, 0028 PSay aDados[x, 10,x1, x2, x3]
					@ li, 0111 PSay AllTrim(aDados[x, 11,x1, x2, x3])
					@ li, 0176 PSay AllTrim(aDados[x, 12,x1, x2, x3])
					li++
					@ li, 000 PSAY Replicate("-",220)
					li++                                  
					@ li, 0002 PSay "13-Tab"                                
					@ li, 0010 PSay "14-Cód Proc"
					@ li, 0023 PSay "15-Descrição"
					@ li, 0102 PSay "16-Den/Reg"
					@ li, 0114 PSay "17-Face"
					@ li, 0124 PSay "18-Dt Rea"
					@ li, 0135 PSay "19-Qtd"
					@ li, 0143 PSay "20-Vlr Pro(R$)"
					@ li, 0159 PSay "21-Vlr Glo/Est(R$)"
					@ li, 0179 PSay "22-Vlr Lib(R$)"
					@ li, 0201 PSay "23-Mot Glosa"
					li++                                  
				
					For x4 := 1 To Len(aDados[x, 13,x1, x2, x3])
						@ li, 0002 PSay aDados[x, 13,x1,  x2, x3 , x4]
						@ li, 0010 PSay PadR(aDados[x, 14,x1,  x2, x3 , x4],11)
						@ li, 0023 PSay PadR(aDados[x, 15,x1,  x2, x3 , x4],77)
						@ li, 0102 PSay aDados[x, 16,x1,  x2, x3 , x4]
						@ li, 0114 PSay aDados[x, 17,x1,  x2, x3 , x4]
						@ li, 0124 PSay AllTrim( DtoC(aDados[x, 18,x1,  x2, x3 , x4]) )
						@ li, 0135 PSay IIF( Empty( aDados[x, 19 ,x1, x2, x3 , x4]), "", Transform(aDados[x, 19 ,x1, x2, x3 , x4], "@E 9999.99"))
						@ li, 0143 PSay IIF(Empty(aDados[x, 20 ,x1, x2, x3 , x4]), "", Transform(aDados[x, 20 ,x1, x2, x3 , x4], "@E 99,999,999.99"))
						@ li, 0159 PSay IIF(Empty(aDados[x, 21 ,x1, x2, x3 , x4]), "", Transform(aDados[x, 20 ,x1, x2, x3 , x4], "@E 99,999,999.99"))
						@ li, 0179 PSay IIF(Empty(aDados[x, 22 ,x1, x2, x3 , x4]), "", Transform(aDados[x, 20 ,x1, x2, x3 , x4], "@E 99,999,999.99"))
						@ li, 0201 PSay aDados[x, 23,x1, x2, x3 , x4]
						
						IF li > 58
							li := CabImp()
						End
						li++
						
					Next
					
					@ li, 000 PSAY Replicate("-",220)
					li++
					@ li, 0128 PSay "24-Vlr Tot Proc Guia (R$)"
					@ li, 0155 PSay "25-Vlr Tot Glosa Guia (R$"
					@ li, 0183 PSay "26-Vlr Tot Liber Guia (R$)"
					li++
					@ li, 0128 PSay Transform(aDados[x, 24,x1,x2,x3], "@E 999,999,999.99")
					@ li, 0155 PSay Transform(aDados[x, 25,x1,x2,x3], "@E 999,999,999.99")
					@ li, 0183 PSay Transform(aDados[x, 26,x1,x2,x3], "@E 999,999,999.99")
					li++
					@ li, 000 PSAY Replicate("-",220)
					li++
					@ li, 0000 PSay "Total Lote"                                            
					@ li, 0129 PSay "Total Geral" 
					li++
					@ li, 000 PSAY Replicate("-",220)
					li++     
					@ li, 0002 PSay "27-Vlr Tot Proc Lote (R$)"               
					@ li, 0029 PSay "28-Vlr Tot Glosa Lote (R$)"
					@ li, 0057 PSay "29-Vlr Tot Liber Lote (R$)"
					@ li, 0129 PSay "30-Vlr Geral Proc (R$))"               
					@ li, 0153 PSay "31-Vlr Geral Glosa (R$)"
					@ li, 0178 PSay "32-Vlr Geral Liber (R$)"
					li++
					@ li, 0002 PSay Transform(aDados[x, 27,x1,x2], "@E 999,999,999.99")
					@ li, 0029 PSay Transform(aDados[x, 28,x1,x2], "@E 999,999,999.99")
					@ li, 0057 PSay Transform(aDados[x, 29,x1,x2], "@E 999,999,999.99")
					@ li, 0129 PSay Transform(aDados[x, 30,x1,1], "@E 999,999,999.99")
					@ li, 0153 PSay Transform(aDados[x, 31,x1], "@E 999,999,999.99")
					@ li, 0178 PSay Transform(aDados[x, 32,x1], "@E 999,999,999.99")
					
					IF li > 58
						li := CabImp()
					End
					li++
				Next
		    Next
		    
			@ li, 000 PSAY Replicate("-",220)
			li++
			@ li, 000 PSay "Demais débitos/créditos"
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			@ li, 0002 PSay "33-Descrição"                                
			@ li, 0034 PSay "34-Valor (R$)"
			li++
			
			nCon:=0
			For i := 1 To Len(aDados[x, 33,x1])
				@ li, 0002+nCon Psay PadR(aDados[x, 33,x1, i, 1],30)
				@ li, 0034+nCon Psay IIf(Empty(aDados[x, 33,x1, i, 1]), "", Transform(aDados[x, 33,x1, i, 2], "@E 999,999,999.99"))
                nCon += 48
				If Mod(i,4)== 0
					li++
					IF li > 58
						li := CabImp()
					End
				EndIf	
			Next i
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			@ li, 0002 PSay "Demais débitos/créditos não tributaveis"
			@ li, 0105 PSay "Impostos"
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			@ li, 002 PSay "35-Descrição"                                
			@ li, 068 PSay "36-Valor (R$)"
			@ li, 105 PSay "37-Descrição"                                
			@ li, 195 PSay "38-Valor (R$)"
			li++       
			
            liOld := li
			For i := 1 To Len(aDados[x, 34, x1] )
				@ li, 0002 Psay PadR(aDados[x, 34,x1, i, 1],63)
				@ li, 0068 Psay IIf(Empty(aDados[x, 34,x1, i, 2]), "", Transform(aDados[x, 34,x1, i, 2], "@E 999,999,999.99"))
				If Mod(i,2)== 0  
					li++
					IF li > 58
						li := CabImp()
					End
				EndIf	
			Next
			lUlt 	 := li			
            li 	 	 := liOld
			nTotVlrT := 0
			For i := 1 To Len(aDados[x, 35, x1])
				@ li, 0105 Psay PadR(aDados[x, 35,x1, i, 1],63)
				@ li, 0195 Psay Transform((aDados[x,35,x1,i,2]*aDados[x,40,x1,1]/aDados[x,41,x1,1]), "@E 999,999,999.99")
				nTotVlrT += (aDados[x,35,x1,i,2]*aDados[x,40,x1,1]/aDados[x,41,x1,1])
				If Mod(i,2)== 0  
					li++
					IF li > 58
						li := CabImp()
					End
				EndIf	
			Next 
            If lUlt>li
            	li := lUlt
            EndIf
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			@ li, 0059 PSay "Totais"
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			@ li, 0002 PSay "39-Data do Pagamento"                                
			@ li, 0036 PSay "40-Valor Total Tributável (R$)"
			@ li, 0080 PSay "41-Valor Total Impostos Retidos (R$)"                                
			@ li, 0128 PSay "42-Valor Total Não Tributável (R$)"
			@ li, 0176 PSay "43-Valor Final a Receber (R$)"
			li++
			@ li, 0002 Psay DtoC(aDados[x, 36,x1])
			@ li, 0036 Psay Transform(aDados[x, 37,x1], "@E 999,999,999.99")
			@ li, 0080 Psay Transform(nTotVlrT, "@E 999,999,999.99")
			@ li, 0128 Psay Transform(aDados[x, 39, x1], "@E 999,999,999.99")
			@ li, 0176 Psay Transform(aDados[x, 32, x1], "@E 99,999,999.99")
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			@ li, 0002 PSay "44-Observação"
			li++
			@ li, 0002 Psay AllTrim(BEA->BEA_MSG01) + " " + AllTrim(BEA->BEA_MSG02)
			
		Next x1
	Next x
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Libera impressao                                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Set Printer To
	If aReturn[5] = 1
		dbCommitAll()
	Endif
Else
	aRet := {.F.,"Não existe movimentação"}
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim do Relat¢rio                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aRet)       
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ CabImp    ³ Autor ³ Alexander            ³ Data ³ 22.03.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Imprime cabecalho										   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function CabImp(cTp,cVal)
LOCAL li := 5
DEFAULT cTp := .F.

If cTp
	@ li, 000 PSAY Replicate("*",220)
	li++
    @ li, 000 PSAY Space(87)+"DEMONSTRATIVO DE PAGAMENTO"+Space(87)+"2-Nº "+cVal
	li++
	@ li, 000 PSAY Replicate("*",220)
	li++
Else 
	@ li, 000 PSAY Replicate("*",220)
	li++
EndIf	

Return(li)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ MtaDados  ³ Autor ³ Luciano Aparecido    ³ Data ³ 22.03.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ chama a funcao "PLSDPGTOD"                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/

Static Function MtaDados(cCodOpe, cRdaDe, cRdaAte, cAno, cMes, cClaPre)

Local aDados := {}
	
	// Funcao que monta o array com os dados da guia
	aDados := PLSDPGTOD(cCodOpe, cRdaDe, cRdaAte, cAno, cMes, cClaPre) 
	
Return aDados