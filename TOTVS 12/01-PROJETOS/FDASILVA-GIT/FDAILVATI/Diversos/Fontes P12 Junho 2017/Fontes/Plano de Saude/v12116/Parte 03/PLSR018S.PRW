#include "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSR018S³ Autor ³ Luciano Aparecido      ³ Data ³ 22.03.07 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Demonstrativo de Pagamento                                 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PLSR018S()                                                 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial                               ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSR018S(cRda,cAno,cMes)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL cCodOpe
LOCAL cRdaDe
LOCAL cRdaAte
LOCAL cClaPre
LOCAL wnrel
LOCAL lEnd	    := .T.
LOCAL aRet 	    := {.T.,""}
LOCAL cDesc1   	:= "Emite Relatório de Pagamento RDA"
LOCAL cDesc2   	:= ""
LOCAL cDesc3 	:= ""
LOCAL cString  	:= "BMR"
Local tamanho 	:= "G"
PRIVATE cTitulo	:= "DEMONSTRATIVO DE PAGAMENTO"
PRIVATE aReturn := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
PRIVATE cPerg   := "PL018N"
PRIVATE nomeprog:= "PLSR018S"
PRIVATE nLastKey:=0
PRIVATE cabec1  := ""
PRIVATE cabec2  := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := "PLSR018S"+AllTrim(cRda)    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama SetPrint                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,{},.F.,tamanho,{},.T.,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acessa parametros do relatorio...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCodOpe   := PlsIntPad()
cRdaDe    := cRda
cRdaAte   := cRda
cClaPre   := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configura impressora (padrao)                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetPrintFile(wnrel)
SetDefault(aReturn,cString)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Emite relat¢rio                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
R018Imp(@lEnd,wnRel,cString,cCodOpe, cRdaDe, cRdaAte, cAno, cMes, cClaPre,@aRet)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Flush																	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Ms_Flush()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ R018Imp  ³ Autor ³ Luciano Aparecido     ³ Data ³ 22.03.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Chamada do Relatorio                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/

Static Function R018Imp(lEnd, wnRel, cString,cCodOpe, cRdaDe, cRdaAte, cAno, cMes, cClaPre,aRet)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL cbcont,cbtxt
LOCAL aDados := {}
LOCAL i,j,x,x1
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := SPACE(10)
cbcont   := 0
m_pag    := 1
nTipo	 := GetMv("MV_COMP")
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
		
		For i := 14 To 21
			If Len(aDados[x, i]) < 1
				For j := Len(aDados[x, i]) + 1 To 20
					If AllTrim(Str(i)) $ "16"
						aAdd(aDados[x, i], StoD(""))
					ElseIf AllTrim(Str(i)) $ "18,19,20,21"
						aAdd(aDados[x, i], 0)
					Else
						aAdd(aDados[x, i], "")
					EndIf
				Next j
			EndIf
		Next i
		
		For i := 27 To 27
			If Len(aDados[x, i]) < 1
				aAdd(aDados[x, i], { "", 0 })
			EndIf
		Next i
		
		
		For x1 := 1 To Len(aDados[x, 04])
			li := 80
			IF li > 58
				li := CabImp(.T.)
			End
			
			@ li, 0002 PSay "1 - Registro ANS"
			@ li, 0025 PSay "2 - Nome da Operadora"
			@ li, 0085 PSay "3 - CNPJ Operadora"
			@ li, 0115 PSay "4 - Número do Demonstrativo"
			@ li, 0155 PSay "5 - Data Emissão do Demonstrativo"
			li++
			@ li, 0005 PSay (aDados[x, 01])
			@ li, 0025 PSay (aDados[x, 02])
			@ li, 0085 PSay (aDados[x, 03])
			@ li, 0115 PSay (aDados[x, 04, x1])
			@ li, 0155 PSay (DtoC(aDados[x, 05, x1]))
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			@ li, 0005 PSay "Dados do Prestador"
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			@ li, 0002 PSay "6 - Código Prestador / CNPJ / CPF"
			@ li, 0045 PSay "7 - Nome"
			@ li, 0115 PSay "8 - Código CNES"
			li++
			@ li, 0005 PSay (aDados[x, 06, x1])
			@ li, 0045 PSay (aDados[x, 07, x1])
			@ li, 0115 PSay (aDados[x, 08, x1])
			
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			@ li, 0005 PSay "Dados do Pagamento"
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			@ li, 0002 PSay "9 - Data do Pagamento"
			@ li, 0030 PSay "10 - Forma de Pagamento"
			@ li, 0115 PSay "11 - Banco"
			@ li, 0135 PSay "12 - Agência"
			@ li, 0155 PSay "13 - Número da conta/Cheque"
			
			li++
			@ li, 0005 PSay (DtoC(aDados[x, 09, x1]))
			@ li, 0030 PSay if(Empty(aDados[x, 10, x1,1]),Space(01),aDados[x, 10, x1,1])
			@ li, 0033 PSay "Crédito em Conta"
			@ li, 0057 PSay if(Empty(aDados[x, 10, x1,2]),Space(01),aDados[x, 10, x1,2])
			@ li, 0060 PSay "Carteira"
			@ li, 0077 PSay if(Empty(aDados[x, 10, x1,3]),Space(01),aDados[x, 10, x1,3])
			@ li, 0080 PSay "Boleto Bancário"
			@ li, 0115 PSay (aDados[x, 11, x1])
			@ li, 0135 PSay (aDados[x, 12, x1])
			@ li, 0155 PSay (aDados[x, 13, x1])
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			@ li, 0005 PSay "Dados do Resumo"
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			@ li, 0002 PSay "14 - Número da Fatura"
			@ li, 0025 PSay "15 - Número do Lote"
			@ li, 0047 PSay "16 - Data de Envio do Lote"
			@ li, 0076 PSay "17 - Número do Protocolo"
			@ li, 0103 PSay "18 - Valor Informado (R$)"
			@ li, 0131 PSay "19 - Valor Processado (R$)"
			@ li, 0160 PSay "20 - Valor Liberado (R$)"
			@ li, 0188 PSay "21 - Valor da Glosa (R$)"
			li++
			For i := 1 To Len(aDados[x, 14, x1])
				
				@ li, 0005 PSay (aDados[x, 14, x1, i])
				@ li, 0028 PSay (aDados[x, 15, x1, i])
				@ li, 0050 PSay (IIf(Empty(aDados[x, 14, x1, i]), "", DtoC(aDados[x, 16, x1, i])))
				@ li, 0079 PSay (aDados[x, 17, x1, i])
				@ li, 0106 PSay (IIf(Empty(aDados[x, 14, x1, i]), "", Transform(aDados[x, 18, x1, i], "@E 999,999,999.99")))
				@ li, 0134 PSay (IIf(Empty(aDados[x, 14, x1, i]), "", Transform(aDados[x, 19, x1, i], "@E 999,999,999.99")))
				@ li, 0163 PSay (IIf(Empty(aDados[x, 14, x1, i]), "", Transform(aDados[x, 20, x1, i], "@E 999,999,999.99")))
				@ li, 0191 PSay (IIf(Empty(aDados[x, 14, x1, i]), "", Transform(aDados[x, 21, x1, i], "@E 999,999,999.99")))
				IF li > 58
					li := CabImp()
				End
				li++
			Next i
			
			IF li > 58
				li := CabImp()
			End
			li++
			
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			@ li, 0005 PSay "Total Geral"
			@ li, 0103 PSay "22 - Total Geral "
			@ li, 0131 PSay "23 - Total Geral "
			@ li, 0160 PSay "24 - Total Geral "
			@ li, 0188 PSay "25 - Total Geral "
			li++
			@ li, 0103 PSay " Valor Informado (R$)"
			@ li, 0131 PSay " Valor Processado (R$)"
			@ li, 0160 PSay " Valor Liberado (R$)"
			@ li, 0188 PSay "     Glosa (R$)"
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			
			@ li, 0106 PSay (Transform(aDados[x, 22, x1], "@E 999,999,999.99"))
			@ li, 0134 PSay (Transform(aDados[x, 23, x1], "@E 999,999,999.99"))
			@ li, 0163 PSay (Transform(aDados[x, 24, x1], "@E 999,999,999.99"))
			@ li, 0191 PSay (Transform(aDados[x, 25, x1], "@E 999,999,999.99"))
			
			IF li > 58
				li := CabImp()
			End
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			@ li, 0005 PSay "26 - Total Valor"
			@ li, 0191 PSay(Transform(aDados[x, 26, x1], "@E 999,999,999.99"))
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			IF li > 58
				li := CabImp()
			End
		
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			@ li, 0005 PSay "27 - Demais Descontos ou Créditos"
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			For i := 1 To Len(aDados[x, 27, x1])
				@ li, 0005 Psay (aDados[x, 27, x1, i, 1])
				@ li, 0191 Psay (IIf(Empty(aDados[x, 27, x1, i, 1]), "", Transform(aDados[x, 27, x1, i, 2], "@E 999,999,999.99")))
				IF li > 58
					li := CabImp()
				End
				li++
			Next i
			
			IF li > 58
				li := CabImp()
			End
			
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			@ li, 0005 PSay "28 - Total Valor Liberado"
			@ li, 0191 Psay (Transform(aDados[x, 28, x1], "@E 999,999,999.99"))
			li++
			@ li, 000 PSAY Replicate("-",220)
			li++
			
		Next x1
		
		IF li > 58
			li := CabImp()
		End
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
Static Function CabImp(cTp)
LOCAL li := 5
DEFAULT cTp := .F.

If cTp
	@ li, 000 PSAY Replicate("*",220)
	li++
    @ li, 000 PSAY Space(87)+"DEMONSTRATIVO DE PAGAMENTO"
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
±±³Descricao  ³ chama a funcao "PLSDPGT"                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/

Static Function MtaDados(cCodOpe, cRdaDe, cRdaAte, cAno, cMes, cClaPre)

LOCAL aDados := {}

// Funcao que monta o array com os dados da guia
aDados := PLSDPGT(cCodOpe, cRdaDe, cRdaAte, cAno, cMes, cClaPre)

Return aDados
	
