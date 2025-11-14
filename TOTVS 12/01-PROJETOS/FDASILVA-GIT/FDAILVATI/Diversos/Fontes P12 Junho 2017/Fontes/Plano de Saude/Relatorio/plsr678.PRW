
#INCLUDE "rwmake.ch"

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPLSR678   ╨ Autor ЁRafael P. Rizzatto  ╨ Data Ё  15/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Descricao Ё Composicao de Pagamento                                    ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP6 IDE                                                    ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Function PLSR678()

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Declaracao de Variaveis                                             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := "de acordo com os parametros informados pelo usuario."
Local cDesc3         := "Composicao de Pagamento"
Local cPict          := ""
Local imprime        := .T.
Local aOrd           := {}
Private cTitulo      := "Composicao de Pagamento"
Private cCabec1      := "Pfx Numero P  Fornec.   Nome Fornecedor                          Emissao  "
Private cCabec2      := "  Cod Descricao                                Debito/Credito   /   Produto                  Orig   C.Custo                       Valor"
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 220
Private cTamanho     := "G"
Private cNomeprog    := "PLSR678" // Coloque aqui o nome do programa para impressao no cabecalho
Private nCaracter    := 18
Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey    := 0
Private cbcont      := 00
Private CONTFL      := 01
Private m_pag       := 01
Private nLimite	    := 220
Private wnrel       := "PLSR678" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cPerg       := "PLR678"
Private cAlias      := "SE2"
Private nLi          := 70
Private nLinPag      := 58
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ajusta perguntas                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
CriaSX1() //nova pergunta...
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta a interface padrao com o usuario...                           Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
wnrel := SetPrint(cAlias,cNomeProg,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,cTamanho,,.T.)
If  nLastKey == 27
	Return
Endif
SetDefault(aReturn,cAlias)
If  nLastKey == 27
    Return
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza perguntas                                                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Pergunte(cPerg,.F.)            
cEmissDe	:= DTOS(mv_par01)
cEmissAte   := DTOS(mv_par02)
cRDAde   	:= mv_par03
cRDAate  	:= mv_par04
cPrefixDe 	:= mv_par05
cPrefixAte	:= mv_par06
cTitDe  	:= mv_par07
cTitAte 	:= mv_par08
cForDe  	:= mv_par09                                
cForAte 	:= mv_par10                         
cClaPre     := mv_par11
nTipRel     := mv_par12
nCaracter   := If(aReturn[4]==1,15,18)
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processamento. RPTSTATUS monta janela com a regua de processamento. Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
RptStatus({|| RunReport(cCabec1,cCabec2,cTitulo) },cTitulo)
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim do programa                                                     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Fun┤└o    ЁRUNREPORT ╨ Autor Ё AP6 IDE            ╨ Data Ё  14/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Descri┤└o Ё Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS ╨╠╠
╠╠╨          Ё monta a janela com a regua de processamento.               ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё Programa principal                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function RunReport(cCabec1,cCabec2,cTitulo)

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis                                                Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local nOrdem
Local cCod  	:= ""
Local cDesc 	:= "" 
Local nTotDia  	:= 0
Local nTotGer 	:= 0
Local dEmissao 	:= CTOD("")
Local nVlDia	:= 0
Local nTotSE2   
Local aTotGer   := {}
Local nPos
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta query                                                         Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cQuery := " SELECT * FROM " + RetSqlName("SE2") 
cQuery += " WHERE E2_FILIAL = '" + xFilial("SE1") + "' "
cQuery += "   AND E2_PREFIXO >= '" + cPrefixDe + "' AND E2_PREFIXO <= '" + cPrefixAte + "' "
cQuery += "   AND E2_NUM >= '"     + cTitDe    + "' AND E2_NUM <= '"     + cTitAte    + "' "
cQuery += "   AND E2_EMISSAO >= '" + cEmissDe  + "' AND E2_EMISSAO <= '" + cEmissAte  + "' "
cQuery += "   AND E2_FORNECE >= '" + cForDe    + "' AND E2_FORNECE <= '" + cForAte    + "' "
cQuery += "   AND E2_CODRDA >= '"  + cRDAde    + "' AND E2_CODRDA <= '"  + cRDAate    + "' "
cQuery += "   AND SUBSTRING(E2_ORIGEM,1,3) = 'PLS' "
cQuery += "   AND D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY E2_EMISSAO "
PLSQUERY(cQuery,"TRB")
TRB->(DbGoTop())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona indices                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BMS->(DbSetOrder(1))
SA2->(DbSetOrder(1))
BLR->(DbSetOrder(1))
BI3->(DbSetOrder(1))
BBB->(DbSetOrder(1))   
BAU->(DbSetOrder(1))   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Incializa VARIAVEIS                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dDatAnt := TRB->E2_EMISSAO                    
nTotDia := 0
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa o arquivo de trabalho                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While ! TRB->(EOF())
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©       
	//Ё Verifica o cancelamento pelo usuario...                             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If  lAbortPrint
        @nLi,00 PSAY "*** CANCELADO PELO OPERADOR ***"
        Exit
    Endif
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Salta titulos referentes a abatimentos                              Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If  TRB->E2_TIPO $ MVABATIM .or. ;
        TRB->E2_TIPO $ "TXA,TX ,INS,ISS"
        sleep(200)
        TRB->(dbSkip())
        Loop
    Endif
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Acessa BAU-Cadastro de RDA                                          Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If  TRB->E2_CODRDA <> BAU->BAU_CODIGO
        BAU->(msSeek(xFilial("BAU")+TRB->E2_CODRDA))
    Endif
    If  ! empty(cClaPre) .and. ! BAU->BAU_TIPPRE $ cClaPre
        sleep(200)
        TRB->(dbSkip())
        Loop
    Endif
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se houve quebra de data                                    Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If  nTipRel == 1
    	If  dDatAnt <> TRB->E2_EMISSAO
            cLinha := space(02) + "Total nesta Data" + space(47) + ;
                       dtoc(dDatAnt) + space(48) + ;
		               Transform(nTotDia,"@E 999,999,999.99")
            R678Linha(cLinha,2,0)                   
		    cLinha := Replicate("-",nLimite)
            R678Linha(cLinha,1,0)
		    nTotDia := 0                   
	    Else
	        nLi++
	    Endif
	Endif                           
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©       
	//Ё Posiciona no SA2-Fornecedores                                       Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If  SA2->(A2_FILIAL+A2_COD+A2_LOJA) <> xFilial("SA2")+TRB->(E2_FORNECE+E2_LOJA)
	    SA2->(msSeek(xFilial("SA2")+TRB->(E2_FORNECE+E2_LOJA)))
	Endif
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©       
	//Ё Calcula total do titulo                                             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If  TRB->E2_TIPO == "NDF"
        nTotSE2 := TRB->E2_VALOR * -1
    Else
        nTotSE2 := TRB->E2_VALOR
    Endif
    nTotSE2 := nTotSE2 + TRB->E2_ISS + TRB->E2_IRRF + TRB->E2_INSS   
    nTotSE2 += if(empty(TRB->E2_PRETPIS),TRB->E2_PIS,0)
    nTotSE2 += if(empty(TRB->E2_PRETCOF),TRB->E2_COFINS,0)
    nTotSE2 += if(empty(TRB->E2_PRETCSL),TRB->E2_CSLL,0)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©       
	//Ё Lista SE2-Contas a Pagar                                            Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If  nTipRel == 1
	    cLinha := TRB->E2_PREFIXO + space(01) + ;
	              TRB->E2_NUM + space(01) + ;
	              TRB->E2_PARCELA  + space(02) + ;
	              TRB->E2_FORNECE+"-"+TRB->E2_LOJA + space(01) + ;
	              SA2->A2_NOME + space(01) + ;
	              dtoc(TRB->E2_EMISSAO) + space(48) + ;
	              TransForm(nTotSE2,"@E 999,999,999.99")
        R678Linha(cLinha,1,0)
    Endif
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Processa BMS-Composicao do Pagamento                                Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	BMS->(msSeek(xFilial("BMS")+TRB->(E2_PLOPELT+E2_CODRDA+E2_PLOPELT+E2_PLLOTE)))
    cCodAnt := ""
    nTotBMS := 0
	While ! BMS->(eof()) .and. BMS->(BMS_FILIAL+BMS_OPERDA+BMS_CODRDA+BMS_OPELOT+BMS_ANOLOT+BMS_MESLOT+BMS_NUMLOT) == ;
                                xFilial("BMS")+TRB->(E2_PLOPELT+E2_CODRDA+E2_PLOPELT+E2_PLLOTE)
   	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Lista BMS                                                           Ё
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
       If  cCodAnt <> BMS->BMS_CODLAN
	       BLR->(msSeek(xFilial("BLR")+BMS->BMS_OPERDA+BMS->BMS_CODLAN))
           cLanc := space(02) + BMS->BMS_CODLAN + space(01) + ;
	                SUBSTR(BLR->BLR_DESCRI,1,40)               
	   Endif
	   If  ! Empty(BMS->BMS_CODPLA)
	       BI3->(msSeek(xFilial("BI3")+BMS->BMS_OPERDA+BMS->BMS_CODPLA))//POSICIONA PRODUTO SAUDE
		   cCod  := BMS->BMS_CODPLA		
		   cDesc := substr(BI3->BI3_DESCRI+space(20),1,40)
	   Else
		   BBB->(msSeek(xFilial("BBB")+BMS->BMS_CODSER))//POSICIONA SERVICOS		
		   cCod  := BMS->BMS_CODSER + " "
	       cDesc := substr(BBB->BBB_DESCRI+space(20),1,40)
	   EndIf
       If  nTipRel == 1
	       cLinha := cLanc + space(01) + ;
	                 cCod + space(01) + ;
	                 cDesc + space(01) + ;
		             BMS->BMS_ORIGEM + space(04) + ;
		             SUBSTR(BMS->BMS_CC,1,20) + space(01) + ;
		             transform(BMS->BMS_VLRPAG,"@E 999,999,999.99")
           R678Linha(cLinha,1,0)
       Endif
       cLanc   := space(46)
   	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Acumula para o resumo total                                         Ё
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
       nPos := aScan(aTotGer,{ |x| x[1] == BMS->BMS_CODLAN .and. x[3] == cCod})
       If  nPos == 0
           aadd(aTotGer,{BMS->BMS_CODLAN,substr(BLR->BLR_DESCRI,1,40),cCod,cDesc,BMS->BMS_VLRPAG})
       Else
           aTotGer[nPos,5] += BMS->BMS_VLRPAG
       Endif
       If      BLR->BLR_DEBCRE == "1" // debito
               nTotBMS -= BMS->BMS_VLRPAG                            
       ElseIf  BLR->BLR_DEBCRE == "2" // credito
               nTotBMS += BMS->BMS_VLRPAG                            
       Endif
       cCodAnt := BMS->BMS_CODLAN
   	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
 	   //Ё Acessa proximo registro                                             Ё
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   BMS->(DbSkip())
	EndDo	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se total do BMS = E2_VALOR                                 Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If  nTiprel == 1 .and. ;
        nTotBMS <> nTotSE2
        @ nLi, 140 pSay "Dif SE2 x BMS: " + transform(nTotBMS - nTotSE2,"@E 99,999.9999")
    Endif
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©       
	//Ё Acumula no total do dia                                             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nTotDia += nTotSE2 // TRB->E2_VALOR 
	nTotGer += nTotSE2 // TRB->E2_VALOR 
    dDatAnt := TRB->E2_EMISSAO
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Acessa proximo registro                                             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	TRB->(dbSkip())
EndDo                                         
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Lista total do dia                                                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  nTipRel == 1
    cLinha := space(02) + "Total nesta data" + space(47) + ;
              dtoc(dDatAnt) + space(48) + ;
              Transform(nTotDia,"@E 999,999,999.99")
    R678Linha(cLinha,2,0)                   
    cLinha := Replicate("-",nLimite)
    R678Linha(cLinha,1,0)
Endif    
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Lista total geral                                                   Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  nLi > (nLinPag - len(aTotGer) - 7)
    nLin := 80
Endif
cLinha := "Resumo final:"
R678Linha(cLinha,1,0)
aSort(aTotGer,,, { |x, y| x[1]+x[3] < y[1]+y[3] })
For nPos := 1 to len(aTotGer)
    cLinha := space(2) + ;
              aTotGer[nPos,1] + ;
              aTotGer[nPos,2] + space(2) + ;
              aTotGer[nPos,3] + space(2)  + ;
              aTotGer[nPos,4] + space(28)  + ;
              Transform(aTotGer[nPos,5],"@E 999,999,999.99")
    R678Linha(cLinha,1,0)
Next
cLinha := space(1)
R678Linha(cLinha,1,0)
cLinha := space(02) + "Total geral     " + space(103) + ;
           Transform(nTotGer,"@E 999,999,999.99")
R678Linha(cLinha,1,0)
cLinha := Replicate("-",nLimite)
R678Linha(cLinha,1,0)
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha arquivo de trabalho                                           Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
TRB->(DbCloseArea())
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Finaliza a execucao do relatorio...                                 Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SET DEVICE TO SCREEN
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se impressao em disco, chama o gerenciador de impressao...          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  aReturn[5]==1
    dbCommitAll()
    SET PRINTER TO
    OurSpool(wnrel)
Endif
MS_FLUSH()
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                                       Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё R678Linha Ё Autor Ё Angelo Sperandio     Ё Data Ё 03.02.05 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Imprime linha de detalhe                                   Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/

Static Function R678Linha(cLinha,nAntes,nApos)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Declara variaveis                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL i 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salta linhas antes                                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For i := 1 to nAntes
    nli++
Next    
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime cabecalho                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  nli > nLinPag
    nli := Cabec(cTitulo,cCabec1,cCabec2,cNomeProg,cTamanho,nCaracter)
    nli++
Endif    
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime linha de detalhe                                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ nLi, 0 pSay cLinha
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salta linhas apos                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For i := 1 to nApos
    nli++
Next    
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return()

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё CriaSX1   Ё Autor Ё Angelo Sperandio     Ё Data Ё 03.02.05 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Atualiza SX1                                               Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/

Static Function CriaSX1()

Local aRegs	:=	{}

aadd(aRegs,{cPerg,"01","Emissao De"         ,"","","mv_ch1","D", 8,0,0,"G","","mv_par01",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"02","Emissao Ate"        ,"","","mv_ch2","D", 8,0,0,"G","","mv_par02",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"03","RDA De"             ,"","","mv_ch3","C", 6,0,0,"G","","mv_par03",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","","BA0",""})
aadd(aRegs,{cPerg,"04","RDA Ate"            ,"","","mv_ch4","C", 6,0,0,"G","","mv_par04",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","","BA0",""})
aadd(aRegs,{cPerg,"05","Prefixo De"         ,"","","mv_ch5","C", 3,0,0,"G","","mv_par05",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"06","Prefixo Ate"        ,"","","mv_ch6","C", 3,0,0,"G","","mv_par06",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"07","Titulo De"          ,"","","mv_ch7","C", 6,0,0,"G","","mv_par07",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"08","Titulo Ate"         ,"","","mv_ch8","C", 6,0,0,"G","","mv_par08",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"09","Fornecedor De"      ,"","","mv_ch9","C", 6,0,0,"G","","mv_par09",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","","SA2",""})
aadd(aRegs,{cPerg,"10","Fornecedor Ate"     ,"","","mv_cha","C", 6,0,0,"G","","mv_par10",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","","SA2",""})
aadd(aRegs,{cPerg,"11","Classes RDA"        ,"","","mv_chb","C",30,0,0,"G","","mv_par11",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"12","Relatorio"          ,"","","mv_chc","N", 1,0,0,"C","","mv_par12","Analitico"   ,"","","","","Sintetico"      ,"","","","",""              ,"","","","",""       ,"","","","","","","","",""   ,""})

PlsVldPerg( aRegs )
    
Return

