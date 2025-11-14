#INCLUDE "plsr023.ch"
#include "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSR023    ºAutor  ³Luciano Aparecido  º Data ³  12/02/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Resumo Débitos/Créditos por Rede de Atendimento             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Plano de Saúde - PLS                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSR023() 
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local wnrel
Local cDesc1     := STR0001 //"Este programa tem como objetivo imprimir Resumo Débitos/Créditos "
Local cDesc2     := ""
Local cDesc3     := ""
Local cString    := "BMS"
Local tamanho    := "M"
	
Private cTitulo  := FunDesc() //"Resumo Débito / Crédito"
Private aReturn  := { STR0003, 1,STR0004, 1, 1, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg    := "PLR023"
Private nomeprog := "PLSR023" 
Private nLastKey := 0
Private cabec1   := ""
Private cabec2   := ""	   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaração parametros do relatorio...                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cOperad  := ""  
Private cRdaDe   := "" 
Private cRdaAte  := "" 
Private cAnoDe   := "" 
Private cAnoAte  := ""
Private cMesDe   := ""
Private cMesAte  := ""
Private cClaRda  := ""
Private cTpLanc  := ""
Private cTpRel   := ""
Private cLotDe   := ""
Private cLotAte  := ""
Private cTipPes  := "" 
Private cIncIR   := ""
Private cIncINS  := ""
Private cIncPIS  := ""
Private cIncCOF  := ""
Private cIncCSL  := ""
Private cResumo  := ""
    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel            := "PLSR023"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza SX1                                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AtuSXB()
CriaSX1()
	
Pergunte(cPerg,.F.)      
	
wnrel    := SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,"",,tamanho,,.F.)
    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acessa parametros do relatorio...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
cOperad  := mv_par01 // Operadora do pagamento
cRdaDe	 := mv_par02 // Código da RDA De
cRdaAte  := mv_par03 // Código da RDA Até
cClaRda  := mv_par04 // Classe RDA-> se preencher filtra, senão exibe todos.
cAnoDe   := mv_par05 // Ano do pagamento De
cAnoAte  := mv_par06 // Ano do pagamento Até
cMesDe   := mv_par07 // Mes do pagamento De
cMesAte  := mv_par08 // Mes do pagamento Até
cTpLanc  := mv_par09 // Tipo de Lancto-> Débito / Crédito / Ambos
cTpRel   := mv_par10 // Tipo Relatório-> Analítico / Sintético
cLotDe   := mv_par11 // Numero Lote Pagto De
cLotAte  := mv_par12 // Numero Lote Pagto Ate
cTipPes  := mv_par13 // Tipo Pessoa ( Física / jurídica ou Ambas )  
cIncIR   := mv_par14 // Incide IR ?
cIncINS  := mv_par15 // Incide INSS ?
cIncPIS  := mv_par16 // Incide PIS ?
cIncCOF  := mv_par17 // Incide COFINS ?
cIncCSL  := mv_par18 // Incide CSL ?
cResumo  := mv_par19 // Imprime Resumo?
	
If nLastKey == 27
   Return
End
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configura impressora (padrao)                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetDefault(aReturn,cString) 
	
If nLastKey == 27
   Return ( NIL )
End
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Emite relat¢rio                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|lEnd| PLSR023Imp(@lEnd,wnRel,cString)},cTitulo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³PLSR023Imp³ Autor ³ Luciano Aparecido     ³ Data ³ 12/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³Impressao 											       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³PLSR023Imp(lEnd,wnRel,cString)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function PLSR023Imp(lEnd,wnRel,cString)
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cbcont,cbtxt
Local cSQL
Local cArqTrab  := CriaTrab(nil,.F.)
Local tamanho   := "M"
Local nTotCre   := 0    
Local nTotDeb   := 0 
Local nTotCrGer := 0 
Local nTotDeGer := 0 
Local CCodRda   := ""
Local cCodRDAnt := ""
Local lRdaIgual :=.F.
Local cMesAno   := ""  
Local nSomResu  := 0
Local nPula     := 1
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt           := SPACE(10)
cbcont          := 0
li              := 80
m_pag           := 1

nTipo := GetMv("MV_COMP")		
dbSelectArea("BMS")
		    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta query                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
If cTpRel = 2 //Sintetico
	cSQL := " SELECT BMS_FILIAL, BMS_OPELOT, BMS_CODRDA, BMS_ANOLOT, BMS_MESLOT, BMS_DEBCRE, sum(BMS_VLRPAG)  BMS_VLRPAG"
Else
	cSQL := " SELECT BMS_FILIAL, BMS_OPELOT, BMS_CODRDA, BMS_ANOLOT, BMS_MESLOT, BMS_NUMLOT, BMS_CODLAN,BMS_DEBCRE,sum(BMS_VLRPAG)  BMS_VLRPAG"
EndIf
cSQL += "  FROM " + RetSQLName("BMS")+" BMS , "+ RetSQLName("BBB") + " BBB " 
cSQL += "  WHERE BMS_FILIAL = '" + xFilial("BMS") + "' " 
cSQL += "    AND BBB_FILIAL = '" + xFilial("BBB") + "' "
cSQL += "    AND BMS_OPELOT = '" + cOperad + "' "
cSQL += "    AND BMS_CODRDA >= '" + cRdaDe + "' "
cSQL += "    AND BMS_CODRDA <= '" + cRdaAte + "' "
cSQL += "    AND BMS_ANOLOT >= '" + cAnoDe + "' "
cSQL += "    AND BMS_ANOLOT <= '" + cAnoAte + "' "
cSQL += "    AND BMS_MESLOT >= '" + cMesDe + "' "
cSQL += "    AND BMS_MESLOT <= '" + cMesAte + "' " 
cSQL += "    AND BMS_NUMLOT >= '" + cLotDe + "' "
cSQL += "    AND BMS_NUMLOT <= '" + cLotAte + "' " 
If cTpLanc = 1 .OR. cTpLanc = 2 
	cSQL += "    AND BMS_DEBCRE = '" + Alltrim(Str(cTpLanc)) + "' "
Else
	cSQL += "    AND BMS_DEBCRE IN ('1','2') "
Endif
cSQL += "    AND BMS_ORIGEM IN ('BBC','BGQ') " 
cSQL += "    AND BMS_CODSER = BBB_CODSER "
If cIncIR <> 3 
	cSQL += "    AND BBB_INCIR ='" + Alltrim(Str(cIncIR)) + "' "
EndIf
If cIncINS <> 3 
   	cSQL += "    AND BBB_INCINS ='" + Alltrim(Str(cIncINS)) + "' "
EndIf
If cIncPIS <> 3 
   	cSQL += "    AND BBB_INCPIS ='" + Alltrim(Str(cIncPIS)) + "' "
EndIf
If cIncCOF <> 3 
   	cSQL += "    AND BBB_INCCOF ='" + Alltrim(Str(cIncCOF)) + "' "
EndIf
If cIncCSL <> 3 
   	cSQL += "    AND BBB_INCCSL ='" + Alltrim(Str(cIncCSL)) + "' "
EndIf
cSQL += "    AND BMS.D_E_L_E_T_ = ' ' "
cSQL += "    AND BBB.D_E_L_E_T_ = ' ' "
If cTpRel = 2 //Sintetico
	cSQL += " GROUP BY BMS_FILIAL, BMS_OPELOT, BMS_CODRDA, BMS_ANOLOT, BMS_MESLOT, BMS_DEBCRE "
Else
	cSQL += " GROUP BY BMS_FILIAL, BMS_OPELOT, BMS_CODRDA, BMS_ANOLOT, BMS_MESLOT, BMS_NUMLOT, BMS_CODLAN, BMS_DEBCRE "
EndIf

cSQL := ChangeQuery(cSQL)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),cArqTrab,.F.,.T.)
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trata se nao existir registros...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
(cArqTrab)->(DbGoTop())

dbSelectArea(cArqTrab)
SetRegua(RecCount())
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicio da impressao dos detalhes...                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
If li > 58
	cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
End
	
dbSelectArea("BA0")
BA0->(dbSetOrder(1))
If BA0->(MsSeek(xFilial("BA0")+(cArqTrab)->(BMS_OPELOT)))
	@ li, 000 PSay PadC(Alltrim(BA0->BA0_NOMINT),132)
	li++
	@ li, 000 PSay PadC(Alltrim(BA0->BA0_END)+" - CEP "+AllTrim(BA0->BA0_CEP)+" "+;
	AllTrim(BA0->BA0_CIDADE)+" ("+BA0->BA0_EST+")",132)
	li++
	@ li, 000 PSay Padc("C.G.C. "+Alltrim(Transform(BA0->BA0_CGC,PesqPict("BA0","BA0_CGC")))+ ;
			If(BA0->(FieldPos("BA0_INCEST"))>0, "  Insc.Est.: "+AllTrim(BA0->BA0_INCEST),"");
	, 132)
	li:=li+3
EndIf 
	
BAU->(DbSetOrder(1))   

//           1         2         3         4         5         6         7         8         9        10        11        12        13         
// 01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
// RDA     Descricao                       Mes/Ano  Cod - Descr.Lancto.                   Lote  Vlr.Débito      Vlr.Crédito
// 999999  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  99/9999  999 - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  9999  999,999,999.99  999,999,999.99

@ li, 000 pSay STR0005 //"RDA"
@ li, 008 pSay STR0006 //"Descrição RDA"
@ li, 040 pSay STR0007 //"Mes/Ano"
If cTpRel <> 2 //Sintetico
	@ li, 049 pSay STR0008+" -" //"Cod"
	@ li, 055 pSay STR0009 //"Descrição Lançamento"
	@ li, 087 pSay STR0010  //"Lote"
	@ li, 093 pSay STR0011 //"Vlr.Débito"
	@ li, 109 pSay STR0012 //"Vlr.Crédito"
Else
	@ li, 093 pSay STR0011 //"Vlr.Débito"
	@ li, 109 pSay STR0012 //"Vlr.Crédito"
EndIf 
li++
@ li, 000 PSAY Replicate("-",132)
nTotCre := 0    
nTotDeb := 0
nTotCrGer := 0 
nTotDeGer := 0 
cCodRDA :=(cArqTrab)->BMS_CODRDA 
cMesAno := ""      		
While !(cArqTrab)->(Eof())
	
	cTipPes  := mv_par13 
 		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acessa BAU-Cadastro de RDA                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If  (cArqTrab)->BMS_CODRDA <> BAU->BAU_CODIGO
        BAU->(msSeek(xFilial("BAU")+(cArqTrab)->BMS_CODRDA))
    EndIf
    Do Case	
    	Case cTipPes == 1
    		cTipPes:='F'
    	Case cTipPes == 2
    		cTipPes:='J'
    	Otherwise
    		cTipPes:='O'
    EndCase
    If (! empty(cClaRda) .and. ! BAU->BAU_TIPPRE $ cClaRda) .Or.;
    	( cTipPes <> 'O' .and. BAU->BAU_TIPPE <> cTipPes) // Tipo Pessoa Física ou Jurídica
        nPula:= 0
        (cArqTrab)->(dbSkip())
        Loop
    EndIf
	
	If li > 58
		cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		@ li, 000 pSay STR0005 //"RDA"
		@ li, 008 pSay STR0013 //"Descrição"
		@ li, 040 pSay STR0007 //"Mes/Ano"
		If cTpRel <> 2 //Sintetico
			@ li, 049 pSay STR0008+" -" //"Cod"
			@ li, 055 pSay STR0009  //"Descrição Lançamento"
			@ li, 087 pSay STR0010  //"Lote"
			@ li, 093 pSay STR0011 //"Vlr.Débito"
			@ li, 109 pSay STR0012 //"Vlr.Crédito"
		Else
			@ li, 093 pSay STR0011 //"Vlr.Débito"
			@ li, 109 pSay STR0012 //"Vlr.Crédito"
		EndIf 
		li++
		@ li, 000 PSAY Replicate("-",132)
	EndIf
	
	If cTpRel <> 2 .And. nPula > 0//Sintetico ## 	
		li++
   	EndIf
   	nPula ++ 
      	
   	If cTpRel = 2 .AND. Alltrim((cArqTrab)->(BMS_MESLOT+BMS_ANOLOT)) <> cMesAno;
   	.and. LEN(cArqTrab) <> (cArqTrab)->(RECNO())
   	  li++
   	EndIf
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ Imprime 												           ³
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
      	
   	If cCodRda == (cArqTrab)->BMS_CODRDA 
      		
      	If !lRdaIgual
      		@ li, 000 pSay (cArqTrab)->BMS_CODRDA  // Data do atendimento      		
      		@ li, 008 pSay Subs(Posicione("BAU", 1, xFilial("BAU")+(cArqTrab)->BMS_CODRDA, "BAU_NOME"),1,30) // Descrição 
      	EndIf 
			
		If cTpRel <> 2 //Sintetico
			If Alltrim((cArqTrab)->(BMS_MESLOT+BMS_ANOLOT)) <> cMesAno .or. !lRdaIgual
	    		@ li, 040 pSay (cArqTrab)->BMS_MESLOT+"/"+ (cArqTrab)->BMS_ANOLOT //Mes/Ano 
	    		lRdaIgual:=.T.
		    EndIf
			@ li, 049 pSay (cArqTrab)->BMS_CODLAN//Cod. Lanc.
			@ li, 055 pSay SUBS(Posicione("BLR", 1, xFilial("BLR")+(cArqTrab)->(BMS_OPELOT+BMS_CODLAN), "BLR_DESCRI"),1,30)	//Descrição Lançamento 
			@ li, 087 pSay (cArqTrab)->BMS_NUMLOT//Numero Lote.
			If (cArqTrab)->BMS_DEBCRE == "1"
				@ li, 093 PSay Transform((cArqTrab)->BMS_VLRPAG ,"@E 999,999,999.99") // Vlr. Débito
				nTotDeb += (cArqTrab)->(BMS_VLRPAG) 
				@ li, 122 PSay ("-")  
			Else
			    @ li, 106 PSay ("-")
				@ li, 109 PSay Transform((cArqTrab)->BMS_VLRPAG ,"@E 999,999,999.99") // Vlr. Crédito
				nTotCre += (cArqTrab)->(BMS_VLRPAG)  
		    EndIf
		    cMesAno:= Alltrim((cArqTrab)->(BMS_MESLOT+BMS_ANOLOT))
	    Else
	    	If Alltrim((cArqTrab)->(BMS_MESLOT+BMS_ANOLOT)) <> cMesAno .or. !lRdaIgual
	    		@ li, 040 pSay (cArqTrab)->BMS_MESLOT+"/"+ (cArqTrab)->BMS_ANOLOT //Mes/Ano 
	    		lRdaIgual:=.T.
		    EndIf
		    
	    	If (cArqTrab)->BMS_DEBCRE == "1"
				@ li, 093 PSay Transform((cArqTrab)->BMS_VLRPAG ,"@E 999,999,999.99") // Vlr. Débito
				nTotDeb += (cArqTrab)->(BMS_VLRPAG) 
				@ li, 122 PSay ("-")  
			Else
				@ li, 106 PSay ("-")
				@ li, 109 PSay Transform((cArqTrab)->BMS_VLRPAG ,"@E 999,999,999.99") // Vlr. Crédito
				nTotCre += (cArqTrab)->(BMS_VLRPAG) 
		    EndIf
		    cMesAno:= Alltrim((cArqTrab)->(BMS_MESLOT+BMS_ANOLOT))
	    EndIf
	    	      	
      	If li > 58
			cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)  
			@ li, 000 pSay STR0005 //"RDA"
			@ li, 008 pSay STR0006 //"Descrição RDA"
			@ li, 040 pSay STR0007 //"Mes/Ano"
			If cTpRel <> 2 //Sintetico
				@ li, 049 pSay STR0008+" -" //"Cod"
				@ li, 055 pSay STR0009 //"Descrição Lançamento"
				@ li, 087 pSay STR0010  //"Lote"
				@ li, 093 pSay STR0011 //"Vlr.Débito"
				@ li, 109 pSay STR0012 //"Vlr.Crédito"
			Else
				@ li, 093 pSay STR0011 //"Vlr.Débito"
				@ li, 109 pSay STR0012 //"Vlr.Crédito"
			EndIf 		 
			Li++
			@ li, 000 PSAY Replicate("-",132)
		EndIf
		cCodRDAnt :=(cArqTrab)->BMS_CODRDA		
    Else
    	
	   	If !Empty(Alltrim(cCodRDAnt)) // tratamento para não imprimir em branco quado pular BAU
		    
		    If cTpRel == 2 
		    	li++ 
		    EndIf
		      	
	      	If li > 58
				cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
				@ li, 000 pSay STR0005 //"RDA"
				@ li, 008 pSay STR0006 //"Descrição RDA"
				@ li, 040 pSay STR0007 //"Mes/Ano"
				If cTpRel <> 2 //Sintetico
					@ li, 049 pSay STR0008+" -" //"Cod"
					@ li, 055 pSay STR0009 //"Descrição Lançamento"
					@ li, 087 pSay STR0010  //"Lote"
					@ li, 093 pSay STR0011 //"Vlr.Débito"
			   		@ li, 109 pSay STR0012 //"Vlr.Crédito"
				Else
					@ li, 093 pSay STR0014 //"Vlr. Débito"
					@ li, 109 pSay STR0015 //"Vlr. Crédito"
				EndIf 
				li++
				@ li, 000 PSAY Replicate("-",132)
			EndIf
		    
	       	@ li, 008 PSay STR0016+" ( "+Alltrim(cCodRDAnt)+" ) --> "  //"Total da Rda"
	       	
	       	If cTpRel <> 2 //Sintetico
	  			@ li, 093 PSay Transform(nTotDeb,"@E 999,999,999.99")// Total Vlr. Débito
	  			@ li, 109 PSay Transform(nTotCre,"@E 999,999,999.99")// Total Vlr. Crédito
	 	   	Else
	 	   		@ li, 093 PSay Transform(nTotDeb,"@E 999,999,999.99")// Total Vlr. Débito
	  			@ li, 109 PSay Transform(nTotCre,"@E 999,999,999.99")// Total Vlr. Crédito		
	 	   	EndIf
	 		
	 		li++
	 		@ li, 000 PSAY Replicate("-",132)
	 			
	 		If cTpRel == 2 
	 	   		li++
  		    EndIf
  			
  		EndIf
  		
  		cCodRDA :=(cArqTrab)->BMS_CODRDA
  		nTotCrGer += nTotCre  
		nTotDeGer += nTotDeb
  		nTotCre := 0    
		nTotDeb := 0
  		lRdaIgual:=.F.
  			
  		If li > 58
			cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
			@ li, 000 pSay STR0005 //"RDA"
			@ li, 008 pSay STR0006 //"Descrição RDA"
			@ li, 040 pSay STR0007 //"Mes/Ano"
			If cTpRel <> 2 //Sintetico
				@ li, 049 pSay STR0008+" -" //"Cod"
				@ li, 055 pSay STR0009 //"Descrição Lançamento"
				@ li, 087 pSay STR0010  //"Lote"
				@ li, 093 pSay STR0011 //"Vlr.Débito"
				@ li, 109 pSay STR0012 //"Vlr.Crédito"
			Else
				@ li, 093 pSay STR0011 //"Vlr.Débito"
				@ li, 109 pSay STR0012 //"Vlr.Crédito"
			EndIf 
			li++
   			@ li, 000 PSAY Replicate("-",132)
		EndIf
  	
  	EndIf
  		
  	If lRdaIgual
  		(cArqTrab)->(dbSkip()) 
   	EndIf

Enddo

nTotCrGer += nTotCre  
nTotDeGer += nTotDeb
li++
 	
If li > 58
	cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	@ li, 000 pSay STR0005 //"RDA"
	@ li, 008 pSay STR0006 //"Descrição RDA"
	@ li, 040 pSay STR0007 //"Mes/Ano"
	If cTpRel <> 2 //Sintetico
		@ li, 049 pSay STR0008+" -" //"Cod"
		@ li, 055 pSay STR0009 //"Descrição Lançamento"
		@ li, 087 pSay STR0010  //"Lote"
		@ li, 093 pSay STR0014 //"Vlr. Débito"
		@ li, 109 pSay STR0015 //"Vlr. Crédito"
	Else
		@ li, 093 pSay STR0014 //"Vlr. Débito"
		@ li, 109 pSay STR0015 //"Vlr. Crédito"
	EndIf 
	li++
	@ li, 000 PSAY Replicate("-",132)
EndIf
	
@ li, 000 PSay STR0016+" ( "+Alltrim(cCodRDAnt)+" ) --> "  //"Total da Rda"
If cTpRel <> 2 //Sintetico
	@ li, 093 PSay Transform(nTotDeb,"@E 999,999,999.99")// Total Vlr. Débito
	@ li, 109 PSay Transform(nTotCre,"@E 999,999,999.99")// Total Vlr. Crédito
Else
	@ li, 093 PSay Transform(nTotDeb,"@E 999,999,999.99")// Total Vlr. Débito
	@ li, 109 PSay Transform(nTotCre,"@E 999,999,999.99")// Total Vlr. Crédito		
EndIf
li++
        
If li > 58
	cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	@ li, 000 pSay STR0005 //"RDA"
	@ li, 008 pSay STR0006 //"Descrição RDA"
	@ li, 040 pSay STR0007 //"Mes/Ano"
	If cTpRel <> 2 //Sintetico
		@ li, 049 pSay STR0008+" -" //"Cod"
		@ li, 055 pSay STR0009 //"Descrição Lançamento"
   		@ li, 087 pSay STR0010  //"Lote"
		@ li, 093 pSay STR0014 //"Vlr. Débito"
		@ li, 109 pSay STR0015 //"Vlr. Crédito"
	Else
		@ li, 093 pSay STR0014 //"Vlr. Débito"
		@ li, 109 pSay STR0015 //"Vlr. Crédito"
	EndIf 
	li++
   	@ li, 000 PSAY Replicate("-",132)
EndIf
	 	
@ li, 000 PSAY Replicate("-",132)       	
li++
If li > 58
	cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	@ li, 000 pSay STR0005 //"RDA"
	@ li, 008 pSay STR0006 //"Descrição RDA"
	@ li, 040 pSay STR0007 //"Mes/Ano"
	If cTpRel <> 2 //Sintetico
		@ li, 049 pSay STR0008+" -" //"Cod"
		@ li, 055 pSay STR0009 //"Descrição Lançamento"
   		@ li, 087 pSay STR0010  //"Lote"
		@ li, 093 pSay STR0014 //"Vlr. Débito"
		@ li, 109 pSay STR0015 //"Vlr. Crédito"
	Else
		@ li, 093 pSay STR0014 //"Vlr. Débito"
		@ li, 109 pSay STR0015 //"Vlr. Crédito"
	EndIf 
	li++
   	@ li, 000 PSAY Replicate("-",132)
End

@ li, 000 PSay STR0017+" -->"  //"Total GERAL"
If cTpRel <> 2 //Sintetico
	@ li, 093 PSay Transform(nTotDeGer,"@E 999,999,999.99")// Total Vlr. Débito
	@ li, 109 PSay Transform(nTotCrGer,"@E 999,999,999.99")// Total Vlr. Crédito
Else
	@ li, 093 PSay Transform(nTotDeGer,"@E 999,999,999.99")// Total Vlr. Débito
	@ li, 109 PSay Transform(nTotCrGer,"@E 999,999,999.99")// Total Vlr. Crédito		
EndIf
 	
// Para imprimir ou nao o Resumo do parametro 19. 
If cResumo = 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta query do Resumo                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	cSQL := " SELECT BMS_OPELOT, BMS_CODLAN, sum(BMS_VLRPAG)  BMS_VLRPAG"
	cSQL += "  FROM " + RetSQLName("BMS")+" BMS , "+ RetSQLName("BBB") + " BBB " 
	cSQL += "  WHERE BMS_FILIAL = '" + xFilial("BMS") + "' " 
	cSQL += "    AND BBB_FILIAL = '" + xFilial("BBB") + "' "
	cSQL += "    AND BMS_OPELOT = '" + cOperad + "' "
	cSQL += "    AND BMS_CODRDA >= '" + cRdaDe + "' "
	cSQL += "    AND BMS_CODRDA <= '" + cRdaAte + "' "
	cSQL += "    AND BMS_ANOLOT >= '" + cAnoDe + "' "
	cSQL += "    AND BMS_ANOLOT <= '" + cAnoAte + "' "
	cSQL += "    AND BMS_MESLOT >= '" + cMesDe + "' "
	cSQL += "    AND BMS_MESLOT <= '" + cMesAte + "' " 
	cSQL += "    AND BMS_NUMLOT >= '" + cLotDe + "' "
	cSQL += "    AND BMS_NUMLOT <= '" + cLotAte + "' " 
	If cTpLanc = 1 .OR. cTpLanc = 2 
		cSQL += "    AND BMS_DEBCRE = '" + Alltrim(Str(cTpLanc)) + "' "
	Else
		cSQL += "    AND BMS_DEBCRE IN ('1','2') "
	Endif
	cSQL += "    AND BMS_ORIGEM IN ('BBC','BGQ') " 		
	cSQL += "    AND BMS_CODSER = BBB_CODSER " 
	If cIncIR <> 3 
		cSQL += "    AND BBB_INCIR ='" + Alltrim(Str(cIncIR)) + "' "
	EndIf
	If cIncINS <> 3 
	   	cSQL += "    AND BBB_INCINS ='" + Alltrim(Str(cIncINS)) + "' "
	EndIf
	If cIncPIS <> 3 
	   	cSQL += "    AND BBB_INCPIS ='" + Alltrim(Str(cIncPIS)) + "' "
	EndIf
	If cIncCOF <> 3 
	   	cSQL += "    AND BBB_INCCOF ='" + Alltrim(Str(cIncCOF)) + "' "
	EndIf
	If cIncCSL <> 3 
	   	cSQL += "    AND BBB_INCCSL ='" + Alltrim(Str(cIncCSL)) + "' "
	EndIf
	cSQL += "    AND BMS.D_E_L_E_T_ = ' ' "
	cSQL += "    AND BBB.D_E_L_E_T_ = ' ' "
	cSQL += " GROUP BY BMS_OPELOT,BMS_CODLAN "
	    
 	cSQL := ChangeQuery(cSQL)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TrbRes",.F.,.T.)	
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Trata se nao existir registros...                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TrbRes->(DbGoTop())
       
	cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
   	@ li, 000 PSay PadC(Alltrim("--- "+STR0018+" ---"),132) //"RESUMO POR CODIGO"
   	li++
   	li++
    @ li, 000 pSay STR0019 //"Cod Lançto"
	@ li, 025 pSay STR0020 //"Descrição "
	@ li, 085 pSay STR0021 //"Valor"
	li++
    @ li, 000 PSAY Replicate("-",132)
    li++
           
	While ! TrbRes->(EOF())
		@ li, 000 pSay TrbRes->BMS_CODLAN//Cod. Lanc.
	 	@ li, 025 pSay Subs(Posicione("BLR", 1, xFilial("BLR")+TrbRes->(BMS_OPELOT+BMS_CODLAN), "BLR_DESCRI"),1,30)
	    @ li, 085 PSay Transform(TrbRes->BMS_VLRPAG ,"@E 999,999,999.99")
	    nSomResu += TrbRes->BMS_VLRPAG
	    li++     		
	    If li > 58
			cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
			@ li, 000 pSay STR0019 //"Cod Lançto"
			@ li, 025 pSay STR0013 //"Descrição"
			@ li, 085 pSay STR0021 //"Valor"
			li++
	    	@ li, 000 PSAY Replicate("-",132)
	    	li++
	    EndIf
		
		TrbRes->(dbSkip())
  	Enddo
  		
  	TrbRes->(dbCloseArea())
  	  		
  	@ li, 000 PSAY Replicate("-",132)
    li++
    If li > 58
		cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		@ li, 000 pSay STR0019 //"Cod Lançto"
		@ li, 025 pSay STR0020 //"Descrição "
		@ li, 085 pSay STR0021 //"Valor"
		li++
    	@ li, 000 PSAY Replicate("-",132)
    	li++
    EndIf
  	@ li, 000 pSay STR0022+" --> " //"Total Resumo"
	@ li, 085 PSay Transform(nSomResu,"@E 999,999,999.99")		// Total Vlr. Crédito 
    	
 EndIf   
	
If li != 80
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime rodape do relatorio...                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	roda(cbcont,cbtxt,tamanho)
End
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera a Integridade dos dados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cArqTrab)
dbCloseArea()
dbSelectArea("BMS")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Libera impressao                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Set Device To Screen
	
If aReturn[5] = 1
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel)
EndIf

MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim do Relat¢rio                                                         ³	
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ CriaSX1  ³ Autor ³ Luciano Aparecido     ³ Data ³ 12/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualiza perguntas                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CriaSX1()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                 
Static Function CriaSX1()  

Local aRegs	:= {} 

cPerg := padr("PLR023",Len(SX1->X1_GRUPO))

DbSelectArea("SX1")
SX1->(DbSetOrder(1))
If SX1->(MsSeek(cPerg+"11")) .and. Alltrim(SX1->X1_F3) <> "BFAPLS" 
	MsSeek(cPerg)
	While !Eof().and. Alltrim(SX1->X1_GRUPO) == "PLR023"
		SX1->(RecLock("SX1",.F.))
		dbdelete()
		SX1->(MsUnlock())	
		SX1->(Dbskip())
	Enddo

	aadd(aRegs,{cPerg,"01","Operadora"       ,"","","mv_ch1","C", 4,0,0,"G","","mv_par01",""          ,"","","","",""            ,"","","","",""         ,"","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B89PLS","B89"),""})
	aadd(aRegs,{cPerg,"02","RDA De"          ,"","","mv_ch2","C", 6,0,0,"G","","mv_par02",""          ,"","","","",""            ,"","","","",""         ,"","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"BAUPLS","BAU"),""})
	aadd(aRegs,{cPerg,"03","RDA Até"         ,"","","mv_ch3","C", 6,0,0,"G","","mv_par03",""          ,"","","","",""            ,"","","","",""         ,"","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"BAUPLS","BAU"),""})
	aadd(aRegs,{cPerg,"04","Classes RDA"     ,"","","mv_ch4","C",30,0,0,"G","","mv_par04",""          ,"","","","",""            ,"","","","",""         ,"","","","","","","","","","","","","","BY0PL2"								  ,""})
	aadd(aRegs,{cPerg,"05","Ano De"          ,"","","mv_ch5","C", 4,0,0,"G","","mv_par05",""          ,"","","","",""            ,"","","","",""         ,"","","","","","","","","","","","","",""   									  ,""})
	aadd(aRegs,{cPerg,"06","Ano Ate"         ,"","","mv_ch6","C", 4,0,0,"G","","mv_par06",""          ,"","","","",""            ,"","","","",""         ,"","","","","","","","","","","","","",""  								   	  ,""})
	aadd(aRegs,{cPerg,"07","Mês De"          ,"","","mv_ch7","C", 2,0,0,"G","","mv_par07",""          ,"","","","",""            ,"","","","",""         ,"","","","","","","","","","","","","",""   									  ,""})
	aadd(aRegs,{cPerg,"08","Mês Ate"         ,"","","mv_ch8","C", 2,0,0,"G","","mv_par08",""          ,"","","","",""            ,"","","","",""         ,"","","","","","","","","","","","","",""   									  ,""})
	aadd(aRegs,{cPerg,"09","Tipo Lançto:"    ,"","","mv_ch9","N", 1,0,0,"C","","mv_par09","Débito"    ,"","","","","Crédito"     	,"","","","","Ambos"    ,"","","","","","","","","","","","","",""   									  ,""})
	aadd(aRegs,{cPerg,"10","Tipo Relatório:" ,"","","mv_cha","N", 1,0,0,"C","","mv_par10","Analítico" ,"","","","","Sintético"   ,"","","","",""         ,"","","","","","","","","","","","","",""   									  ,""})
	aadd(aRegs,{cPerg,"11","Lote De"		  ,"","","mv_chb","C", 8,0,0,"G","","mv_par11",""			,"","","","",""				,"","","","",""			,"","","","","","","","","","","","","","BFAPLS"								  ,""})
	aadd(aRegs,{cPerg,"12","Lote Até"		  ,"","","mv_chc","C", 8,0,0,"G","","mv_par12",""			,"","","","",""				,"","","","",""			,"","","","","","","","","","","","","","BFAPLS"   							  ,""})
	aadd(aRegs,{cPerg,"13","Tipo Pessoa:"	  ,"","","mv_chd","N", 1,0,0,"C","","mv_par13","Fisica"	,"","","","","Juridica"		,"","","","","Ambos"	,"","","","","","","","","","","","","",""										  ,""})
	aadd(aRegs,{cPerg,"14","Inc.IRF:"		  ,"","","mv_che","N", 1,0,0,"C","","mv_par14","Sim"		,"","","","","Não"			,"","","","","Ambos"	,"","","","","","","","","","","","","",""										  ,""})
	aadd(aRegs,{cPerg,"15","Inc.INS:"		  ,"","","mv_chf","N", 1,0,0,"C","","mv_par15","Sim"		,"","","","","Não"			,"","","","","Ambos"	,"","","","","","","","","","","","","",""										  ,""})
	aadd(aRegs,{cPerg,"16","Inc.PIS:"		  ,"","","mv_chg","N", 1,0,0,"C","","mv_par16","Sim"		,"","","","","Não"			,"","","","","Ambos"	,"","","","","","","","","","","","","",""										  ,""})
	aadd(aRegs,{cPerg,"17","Inc.Cof:"		  ,"","","mv_chh","N", 1,0,0,"C","","mv_par17","Sim"		,"","","","","Não"			,"","","","","Ambos"	,"","","","","","","","","","","","","",""										  ,""})
	aadd(aRegs,{cPerg,"18","Inc.CSL:"		  ,"","","mv_chi","N", 1,0,0,"C","","mv_par18","Sim"		,"","","","","Não"			,"","","","","Ambos"	,"","","","","","","","","","","","","",""										  ,""})
	aadd(aRegs,{cPerg,"19","Resumo p/Cod:"	  ,"","","mv_chj","N", 1,0,0,"C","","mv_par19","Imprime"	,"","","","","Não Imprime"	,"","","","",""			,"","","","","","","","","","","","","",""										  ,""})
			                                                                                                                                                                   
	PlsVldPerg(aRegs) 

EndIf 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSXB    ³ Autor ³ Timoteo Bega          ³ Data ³ 30/04/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para atualizar o SXB                           	  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PLSR023                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuSXB() 

Local aSXB    := {}
Local aEstrut := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}
Local i       := 0
Local j       := 0
Local bAtu	  := .F.

DbSelectArea("SXB")
SXB->(DbSetorder(1))

If !SXB->(DbSeek("BFAPLS"))        
	bAtu := .T.
    aAdd(aSXB,{"BFAPLS","1","01","DB","Numero Lote Pagto","Numero Lote Pagto","Numero Lote Pagto","BAF",""})	 
	aAdd(aSXB,{"BFAPLS","2","01","01","Operadora + Ano Lote","Operadora + Ano Lote","Operator + Lot Year","",""})	 
	aAdd(aSXB,{"BFAPLS","4","01","01","Operadora","Operadora","Operator","BAF_CODOPE",""})						 
	aAdd(aSXB,{"BFAPLS","4","01","02","Numero Lote","Num.Lote","Lot Number","BAF_NUMLOT",""})  
	aAdd(aSXB,{"BFAPLS","4","01","03","Ano Lote","Ano Lote","Lot Year","BAF_ANOLOT",""})
	aAdd(aSXB,{"BFAPLS","4","01","04","Mes Lote","Mes Lote","Lot Month","BAF_MESLOT",""})
	aAdd(aSXB,{"BFAPLS","5","01","","","","","BAF->BAF_NUMLOT",""})
EndIf

If bAtu
	For i:= 1 To Len(aSXB)
		RecLock("SXB",.T.)	
		For j:=1 To Len(aSXB[i])
			If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXB[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
			EndIf
		Next j	
		dbCommit()
		MsUnLock()
	Next i
EndIf

Return