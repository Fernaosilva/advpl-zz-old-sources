#INCLUDE "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLSR005  º Autor ³ Angelo Sperandio   º Data ³  26/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Emite relatorio de sinistralidade.                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PLSR005()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1         := "Este programa tem como objetivo listar o relatorio"
Local cDesc2         := "de sinistralidade referente aos ultimos 12 meses,"
Local cDesc3         := "a partir da data de referencia informada."
Local cPict          := ""
Local imprime        := .T.
Local aOrd           := {}
Local nMes
Local nAno       
Local nPos1			 := 0
Local nPos2			 := 0
Private cTitulo      := "Sinistralidade"
Private cCabec1      := "                    "
Private cCabec2      := ""
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 220
Private cTamanho     := "G"
Private cNomeprog    := "PLSR005" // Coloque aqui o nome do programa para impressao no cabecalho
Private nCaracter    := 18
Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey     := 0
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag		 := 01
Private wnrel		 := "PLSR005" // Coloque aqui o nome do arquivo usado para impressao em disco
Private nLimite		 := 220
Private cPerg        := "PLR005"
Private cAlias       := "BX9"
Private cSintetico   := ""
Private nLi          := 70
Private nLinPag      := 58
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta perguntas                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CriaSX1() //nova pergunta...
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cAlias,cNomeProg,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,cTamanho,,.T.)
If  nLastKey == 27
	Return
Endif
SetDefault(aReturn,cAlias)
If  nLastKey == 27
    Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza perguntas                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)            
dDatRef  	:= mv_par01
cOper    	:= mv_par02
cEmpDe   	:= mv_par03
cEmpAte  	:= mv_par04
cConDe    	:= mv_par05
cConAte   	:= mv_par06
cSubDe  	:= mv_par07
cSubAte 	:= mv_par08
cMatDe      := mv_par09
cMatAte     := mv_par10
cUsuDe      := mv_par11
cUsuAte     := mv_par12
nListar     := mv_par13 // 1-Grupo/Empresa  2-Contrato  3-Subcontrato  4-Familia  5-Usuario
nLinPag     := mv_par14
nMes    := month(dDatRef) - 11
nAno    := year(dDatRef)
If  nMes <= 0
    nAno -= 1
    If  nMes == 0
        nMes := 1
    Else
        nMes += 12
    Endif
Endif    
nMesIni := nMes
nMesFim := month(dDatRef)
cMesIni := strzero(nMes,2)
cMesFim := strzero(month(dDatRef),2)
cAnoIni := strzero(nAno,4)
cAnoFim := strzero(year(dDatRef),4)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta descricao do cabecalho                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aDesMes := {"        Jan","        Fev","        Mar","        Abr","        Mai","        Jun",;
             "        Jul","        Ago","        Set","        Out","        Nov","        Dez"}
nPos1 := nMesIni
cAno  := substr(cAnoIni,3,2)
For nPos2 := 1 to 12
    cCabec1 += aDesMes[nPos1] + "/" + cAno
    nPos1 += 1
    If  nPos1 > 12
        nPos1 := 1
        cAno  := substr(cAnoFim,3,2)
    Endif
Next
cCabec1 += "         Total"
cCabec1 += "         Media"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|| RunReport(cCabec1,cCabec2,cTitulo) },cTitulo)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim do programa                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  08/04/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(cCabec1,cCabec2,cTitulo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aRecDes := {}
Local aMes    := array(12)
Local nPos
Local nPos1
Local nPos2
Local nMes    
Local cLinha         
Local cCodEmp
Local cConEmp
Local cSubCon
Local cMatric
Local cTipReg
Local nTotVid
Local nTotRec
Local nTotDes
Local nIndice
Local lFlag
Local cPict   := "@E 99,999,999.99"
Local cPictv  := "@E 9,999,999,999"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Determina os 12 meses                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nMes := nMesIni
For nPos := 1 to 12
    If  nMes > 12
        nMes := 1
    Endif
    aMes[nPos] := nMes
    nMes += 1
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Expressao de filtro...                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
   Case nListar == 1 // Grupo/Empresa
        cQuery := " SELECT BM1_CODEMP, BM1_ANO, BM1_MES, BM1_TIPO, SUM(BM1_VALOR) VALOR "
   Case nListar == 2 // Contrato
        cQuery := " SELECT BM1_CODEMP, BM1_CONEMP, BM1_ANO, BM1_MES, BM1_TIPO, SUM(BM1_VALOR) VALOR "
   Case nListar == 3 // Subcontrato
        cQuery := " SELECT BM1_CODEMP, BM1_CONEMP, BM1_SUBCON, BM1_ANO, BM1_MES, BM1_TIPO, SUM(BM1_VALOR) VALOR "
   Case nListar == 4 // Familia
        cQuery := " SELECT BM1_CODEMP, BM1_CONEMP, BM1_SUBCON, BM1_MATRIC, BM1_ANO, BM1_MES, BM1_TIPO, SUM(BM1_VALOR) VALOR "
   Case nListar == 5 // Usuario
        cQuery := " SELECT BM1_CODEMP, BM1_CONEMP, BM1_SUBCON, BM1_MATRIC, BM1_TIPREG, BM1_ANO, BM1_MES, BM1_TIPO, SUM(BM1_VALOR) VALOR "
EndCase
cQuery += " FROM " + RetSqlName("BM1")
cQuery += " WHERE BM1_FILIAL  = '" + xFilial("BM1") + "' "
cQuery += "   AND BM1_CODINT =  '" + cOper     + "' "
cQuery += "   AND BM1_CODEMP >= '" + cEmpDe    + "' AND BM1_CODEMP <= '" + cEmpAte + "' "
cQuery += "   AND BM1_CONEMP >= '" + cConDe    + "' AND BM1_CONEMP <= '" + cConAte + "' "
cQuery += "   AND BM1_VERCON >= '   ' "
cQuery += "   AND BM1_SUBCON >= '" + cSubDe    + "' AND BM1_SUBCON <= '" + cSubAte + "' "
cQuery += "   AND BM1_VERSUB >= '   ' "
cQuery += "   AND BM1_MATRIC >= '" + cMatDe    + "' AND BM1_MATRIC <= '" + cMatAte + "' "
cQuery += "   AND BM1_TIPREG >= '" + cUsuDe    + "' AND BM1_TIPREG <= '" + cUsuAte + "' "
cQuery += "   AND BM1_CODTIP >= '   ' "
cQuery += "   AND BM1_ANO    >= '" + cAnoIni   + "' AND BM1_ANO    <= '" + cAnoFim + "' "
cQuery += "   AND " + RetSqlName("BM1")+".D_E_L_E_T_ = ' ' " 
Do Case
   Case nListar == 1 // Grupo/Empresa
        cQuery += " GROUP BY BM1_CODEMP, BM1_ANO, BM1_MES, BM1_TIPO "
        cQuery += " ORDER BY BM1_CODEMP, BM1_ANO, BM1_MES, BM1_TIPO "
   Case nListar == 2 // Contrato
        cQuery += " GROUP BY BM1_CODEMP, BM1_CONEMP, BM1_ANO, BM1_MES, BM1_TIPO "
        cQuery += " ORDER BY BM1_CODEMP, BM1_CONEMP, BM1_ANO, BM1_MES, BM1_TIPO "
   Case nListar == 3 // Subcontrato
        cQuery += " GROUP BY BM1_CODEMP, BM1_CONEMP, BM1_SUBCON, BM1_ANO, BM1_MES, BM1_TIPO "
        cQuery += " ORDER BY BM1_CODEMP, BM1_CONEMP, BM1_SUBCON, BM1_ANO, BM1_MES, BM1_TIPO "
   Case nListar == 4 // Familia
        cQuery += " GROUP BY BM1_CODEMP, BM1_CONEMP, BM1_SUBCON, BM1_MATRIC, BM1_ANO, BM1_MES, BM1_TIPO "
        cQuery += " ORDER BY BM1_CODEMP, BM1_CONEMP, BM1_SUBCON, BM1_MATRIC, BM1_ANO, BM1_MES, BM1_TIPO "
   Case nListar == 5 // Usuario
        cQuery += " GROUP BY BM1_CODEMP, BM1_CONEMP, BM1_SUBCON, BM1_MATRIC, BM1_TIPREG, BM1_ANO, BM1_MES, BM1_TIPO "
        cQuery += " ORDER BY BM1_CODEMP, BM1_CONEMP, BM1_SUBCON, BM1_MATRIC, BM1_TIPREG, BM1_ANO, BM1_MES, BM1_TIPO "
EndCase
PLSQUERY(cQuery,"TRB")
TRB->(DbGoTop())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa o arquivo de trabalho                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While ! TRB->(EOF())        
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿       
   //³ Verifica o cancelamento pelo usuario...                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If  lAbortPrint
       @nLi,00 PSAY "*** CANCELADO PELO OPERADOR ***"
       Exit
   Endif
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Salta registros                                                     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If  TRB->BM1_ANO+TRB->BM1_MES < cAnoIni+cMesIni .or. ;
       TRB->BM1_ANO+TRB->BM1_MES > cAnoFim+cMesFim 
       TRB->(dbSkip())
       Loop
   Endif
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se eh debito ou credito                                    ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//   nValor := TRB->VALOR - TRB->IRRF - TRB->ISS - TRB->INSS - TRB->CSLL - TRB->COFINS - TRB->PIS
   nValor := TRB->VALOR
   If  TRB->BM1_TIPO <> "1"
       nValor := nValor * -1
   Endif
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Posiciona array                                                     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If  nListar >= 1 // Grupo/Empresa
       If  nListar == 1
           lFlag := .T.
       Else
           lFlag := .F.
       Endif
       nPos1 := aScan(aRecDes,{|x| (x[1] == TRB->BM1_CODEMP .and. ;
                                     x[2] == ""              .and. ;
                                     x[3] == ""              .and. ;
                                     x[4] == ""              .and. ;
                                     x[5] == "")})
       If  nPos1 == 0
           aadd(aRecDes,{TRB->BM1_CODEMP,"","","","",lFlag,;
                         0,0,0,0,0,0,0,0,0,0,0,0,;
                         0,0,0,0,0,0,0,0,0,0,0,0,;
                         0,0,0,0,0,0,0,0,0,0,0,0})
           nPos1 := len(aRecDes)
       Endif
       aRecDes[nPos1,6+val(TRB->BM1_MES)] += nValor
   Endif
   If  nListar >= 2 .and. ! empty(TRB->BM1_CONEMP)  // Contrato
       If  nListar == 2
           lFlag := .T.
       Else
           lFlag := .F.
       Endif
       nPos1 := aScan(aRecDes,{|x| (x[1] == TRB->BM1_CODEMP .and. ;
                                     x[2] == TRB->BM1_CONEMP .and. ;
                                     x[3] == ""              .and. ;
                                     x[4] == ""              .and. ;
                                     x[5] == "")})
       If  nPos1 == 0
           aadd(aRecDes,{TRB->BM1_CODEMP,TRB->BM1_CONEMP,"","","",lFlag,;
                         0,0,0,0,0,0,0,0,0,0,0,0,;
                         0,0,0,0,0,0,0,0,0,0,0,0,;
                         0,0,0,0,0,0,0,0,0,0,0,0})
           nPos1 := len(aRecDes)
       Endif
       aRecDes[nPos1,6+val(TRB->BM1_MES)] += nValor
   Endif
   If  nListar >= 3 .and. ! empty(TRB->BM1_SUBCON)  // Subcontrato
       If  nListar == 3
           lFlag := .T.
       Else
           lFlag := .F.
       Endif
       nPos1 := aScan(aRecDes,{|x| (x[1] == TRB->BM1_CODEMP .and. ;
                                     x[2] == TRB->BM1_CONEMP .and. ;
                                     x[3] == TRB->BM1_SUBCON .and. ;
                                     x[4] == ""              .and. ;
                                     x[5] == "")})
       If  nPos1 == 0
           aadd(aRecDes,{TRB->BM1_CODEMP,TRB->BM1_CONEMP,TRB->BM1_SUBCON,"","",lFlag,;
                         0,0,0,0,0,0,0,0,0,0,0,0,;
                         0,0,0,0,0,0,0,0,0,0,0,0,;
                         0,0,0,0,0,0,0,0,0,0,0,0})
           nPos1 := len(aRecDes)
       Endif
       aRecDes[nPos1,6+val(TRB->BM1_MES)] += nValor
   Endif
   If  nListar >= 4 // Familia
       If  nListar == 4
           lFlag := .T.
       Else
           lFlag := .F.
       Endif
       nPos1 := aScan(aRecDes,{|x| (x[1] == TRB->BM1_CODEMP .and. ;
                                     x[2] == TRB->BM1_CONEMP .and. ;
                                     x[3] == TRB->BM1_SUBCON .and. ;
                                     x[4] == TRB->BM1_MATRIC .and. ;
                                     x[5] == "")})
       If  nPos1 == 0
           aadd(aRecDes,{TRB->BM1_CODEMP,TRB->BM1_CONEMP,TRB->BM1_SUBCON,TRB->BM1_MATRIC,"",lFlag,;
                         0,0,0,0,0,0,0,0,0,0,0,0,;
                         0,0,0,0,0,0,0,0,0,0,0,0,;
                         0,0,0,0,0,0,0,0,0,0,0,0})
           nPos1 := len(aRecDes)
       Endif
       aRecDes[nPos1,6+val(TRB->BM1_MES)] += nValor
   Endif
   If  nListar >= 5 // Usuario
       If  nListar == 5
           lFlag := .T.
       Else
           lFlag := .F.
       Endif
       nPos1 := aScan(aRecDes,{|x| (x[1] == TRB->BM1_CODEMP .and. ;
                                     x[2] == TRB->BM1_CONEMP .and. ;
                                     x[3] == TRB->BM1_SUBCON .and. ;
                                     x[4] == TRB->BM1_MATRIC .and. ;
                                     x[5] == TRB->BM1_TIPREG)})
       If  nPos1 == 0
           aadd(aRecDes,{TRB->BM1_CODEMP,TRB->BM1_CONEMP,TRB->BM1_SUBCON,TRB->BM1_MATRIC,TRB->BM1_TIPREG,lFlag,;
                         0,0,0,0,0,0,0,0,0,0,0,0,;
                         0,0,0,0,0,0,0,0,0,0,0,0,;
                         0,0,0,0,0,0,0,0,0,0,0,0})
           nPos1 := len(aRecDes)
       Endif
       aRecDes[nPos1,6+val(TRB->BM1_MES)] += nValor
   Endif
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Acessa proximo registro                                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   TRB->(dbSkip())
EndDo                                         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha arquivo de trabalho                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB->(DbCloseArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Expressao de filtro...                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
   Case nListar == 1 // Grupo/Empresa
        cQuery := " SELECT BA3_CODEMP, SUBSTRING(BD7_NUMLOT,1,4) BD7_ANO, SUBSTRING(BD7_NUMLOT,5,2) BD7_MES, SUM(BD7_VLRPAG) VALOR "
   Case nListar == 2 // Contrato
        cQuery := " SELECT BA3_CODEMP, BA3_CONEMP, SUBSTRING(BD7_NUMLOT,1,4) BD7_ANO, SUBSTRING(BD7_NUMLOT,5,2) BD7_MES, SUM(BD7_VLRPAG) VALOR "
   Case nListar == 3 // Subcontrato
        cQuery := " SELECT BA3_CODEMP, BA3_CONEMP, BA3_SUBCON, SUBSTRING(BD7_NUMLOT,1,4) BD7_ANO, SUBSTRING(BD7_NUMLOT,5,2) BD7_MES, SUM(BD7_VLRPAG) VALOR "
   Case nListar == 4 // Familia
        cQuery := " SELECT BA3_CODEMP, BA3_CONEMP, BA3_SUBCON, BD7_MATRIC, SUBSTRING(BD7_NUMLOT,1,4) BD7_ANO, SUBSTRING(BD7_NUMLOT,5,2) BD7_MES, SUM(BD7_VLRPAG) VALOR "
   Case nListar == 5 // Usuario
        cQuery := " SELECT BA3_CODEMP, BA3_CONEMP, BA3_SUBCON, BD7_MATRIC, BD7_TIPREG, SUBSTRING(BD7_NUMLOT,1,4) BD7_ANO, SUBSTRING(BD7_NUMLOT,5,2) BD7_MES, SUM(BD7_VLRPAG) VALOR "
EndCase
cQuery += " FROM " + RetSqlName("BD7") + " BD7, "  + RetSqlName("BA3") + " BA3 "
cQuery += " WHERE BD7_FILIAL =  '" + xFilial("BD7") + "' "
cQuery += "   AND BD7_OPEUSR =  '" + cOper     + "' "
cQuery += "   AND BD7_CODEMP >= '" + cEmpDe    + "' AND BD7_CODEMP <= '" + cEmpAte + "' "
cQuery += "   AND SUBSTRING(BD7_NUMLOT,1,6) >= '" + cAnoIni+cMesIni + "' "
cQuery += "   AND SUBSTRING(BD7_NUMLOT,1,6) <= '" + cAnoFim+cMesFim + "' "
cQuery += "   AND BD7.D_E_L_E_T_ = ' ' " 
cQuery += "   AND BA3_FILIAL =  '" + xFilial("BA3") + "' "
cQuery += "   AND BA3_CODINT =  BD7_OPEUSR "
cQuery += "   AND BA3_CODEMP =  BD7_CODEMP "
cQuery += "   AND BA3_CONEMP >= '" + cConDe    + "' AND BA3_CONEMP <= '" + cConAte + "' "
cQuery += "   AND BA3_VERCON >= '   ' "
cQuery += "   AND BA3_SUBCON >= '" + cSubDe    + "' AND BA3_SUBCON <= '" + cSubAte + "' "
cQuery += "   AND BA3_VERSUB >= '   ' "
cQuery += "   AND BA3_MATRIC =  BD7_MATRIC "
cQuery += "   AND BA3.D_E_L_E_T_ = ' ' " 
Do Case
   Case nListar == 1 // Grupo/Empresa
        cQuery += " GROUP BY BA3_CODEMP, SUBSTRING(BD7_NUMLOT,1,4), SUBSTRING(BD7_NUMLOT,5,2) "
        cQuery += " ORDER BY BA3_CODEMP, SUBSTRING(BD7_NUMLOT,1,4), SUBSTRING(BD7_NUMLOT,5,2) "
   Case nListar == 2 // Contrato
        cQuery += " GROUP BY BA3_CODEMP, BA3_CONEMP, SUBSTRING(BD7_NUMLOT,1,4), SUBSTRING(BD7_NUMLOT,5,2) "
        cQuery += " ORDER BY BA3_CODEMP, BA3_CONEMP, SUBSTRING(BD7_NUMLOT,1,4), SUBSTRING(BD7_NUMLOT,5,2) "
   Case nListar == 3 // Subcontrato
        cQuery += " GROUP BY BA3_CODEMP, BA3_CONEMP, BA3_SUBCON, SUBSTRING(BD7_NUMLOT,1,4), SUBSTRING(BD7_NUMLOT,5,2) "
        cQuery += " ORDER BY BA3_CODEMP, BA3_CONEMP, BA3_SUBCON, SUBSTRING(BD7_NUMLOT,1,4), SUBSTRING(BD7_NUMLOT,5,2) "
   Case nListar == 4 // Familia
        cQuery += " GROUP BY BA3_CODEMP, BA3_CONEMP, BA3_SUBCON, BD7_MATRIC, SUBSTRING(BD7_NUMLOT,1,4), SUBSTRING(BD7_NUMLOT,5,2) "
        cQuery += " ORDER BY BA3_CODEMP, BA3_CONEMP, BA3_SUBCON, BD7_MATRIC, SUBSTRING(BD7_NUMLOT,1,4), SUBSTRING(BD7_NUMLOT,5,2) "
   Case nListar == 5 // Usuario
        cQuery += " GROUP BY BA3_CODEMP, BA3_CONEMP, BA3_SUBCON, BD7_MATRIC, BD7_TIPREG, SUBSTRING(BD7_NUMLOT,1,4), SUBSTRING(BD7_NUMLOT,5,2) "
        cQuery += " ORDER BY BA3_CODEMP, BA3_CONEMP, BA3_SUBCON, BD7_MATRIC, BD7_TIPREG, SUBSTRING(BD7_NUMLOT,1,4), SUBSTRING(BD7_NUMLOT,5,2) "
EndCase
PLSQUERY(cQuery,"TRB")
TRB->(DbGoTop())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa o arquivo de trabalho                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While ! TRB->(EOF())        
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿       
   //³ Verifica o cancelamento pelo usuario...                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If  lAbortPrint
       @nLi,00 PSAY "*** CANCELADO PELO OPERADOR ***"
       Exit
   Endif
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Posiciona array                                                     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If  nListar >= 1 // Grupo/Empresa
       If  nListar == 1
           lFlag := .T.
       Else
           lFlag := .F.
       Endif
       nPos1 := aScan(aRecDes,{|x| (x[1] == TRB->BA3_CODEMP .and. ;
                                     x[2] == ""              .and. ;
                                     x[3] == ""              .and. ;
                                     x[4] == ""              .and. ;
                                     x[5] == "")})
       If  nPos1 == 0
           aadd(aRecDes,{TRB->BA3_CODEMP,"","","","",lFlag,;
                         0,0,0,0,0,0,0,0,0,0,0,0,;
                         0,0,0,0,0,0,0,0,0,0,0,0,;
                         0,0,0,0,0,0,0,0,0,0,0,0})
           nPos1 := len(aRecDes)
       Endif
       aRecDes[nPos1,6+12+val(TRB->BD7_MES)] += TRB->VALOR
   Endif
   If  nListar >= 2 .and. ! empty(TRB->BA3_CONEMP)  // Contrato
       If  nListar == 2
           lFlag := .T.
       Else
           lFlag := .F.
       Endif
       nPos1 := aScan(aRecDes,{|x| (x[1] == TRB->BA3_CODEMP .and. ;
                                     x[2] == TRB->BA3_CONEMP .and. ;
                                     x[3] == ""              .and. ;
                                     x[4] == ""              .and. ;
                                     x[5] == "")})
       If  nPos1 == 0
           aadd(aRecDes,{TRB->BA3_CODEMP,TRB->BA3_CONEMP,"","","",lFlag,;
                         0,0,0,0,0,0,0,0,0,0,0,0,;
                         0,0,0,0,0,0,0,0,0,0,0,0,;
                         0,0,0,0,0,0,0,0,0,0,0,0})
           nPos1 := len(aRecDes)
       Endif
       aRecDes[nPos1,6+12+val(TRB->BD7_MES)] += TRB->VALOR
   Endif
   If  nListar >= 3 .and. ! empty(TRB->BA3_SUBCON)  // Subcontrato
       If  nListar == 3
           lFlag := .T.
       Else
           lFlag := .F.
       Endif
       nPos1 := aScan(aRecDes,{|x| (x[1] == TRB->BA3_CODEMP .and. ;
                                     x[2] == TRB->BA3_CONEMP .and. ;
                                     x[3] == TRB->BA3_SUBCON .and. ;
                                     x[4] == ""              .and. ;
                                     x[5] == "")})
       If  nPos1 == 0
           aadd(aRecDes,{TRB->BA3_CODEMP,TRB->BA3_CONEMP,TRB->BA3_SUBCON,"","",lFlag,;
                         0,0,0,0,0,0,0,0,0,0,0,0,;
                         0,0,0,0,0,0,0,0,0,0,0,0,;
                         0,0,0,0,0,0,0,0,0,0,0,0})
           nPos1 := len(aRecDes)
       Endif
       aRecDes[nPos1,6+12+val(TRB->BD7_MES)] += TRB->VALOR
   Endif
   If  nListar >= 4 // Familia
       If  nListar == 4
           lFlag := .T.
       Else
           lFlag := .F.
       Endif
       nPos1 := aScan(aRecDes,{|x| (x[1] == TRB->BA3_CODEMP .and. ;
                                     x[2] == TRB->BA3_CONEMP .and. ;
                                     x[3] == TRB->BA3_SUBCON .and. ;
                                     x[4] == TRB->BD7_MATRIC .and. ;
                                     x[5] == "")})
       If  nPos1 == 0
           aadd(aRecDes,{TRB->BA3_CODEMP,TRB->BA3_CONEMP,TRB->BA3_SUBCON,TRB->BD7_MATRIC,"",lFlag,;
                         0,0,0,0,0,0,0,0,0,0,0,0,;
                         0,0,0,0,0,0,0,0,0,0,0,0,;
                         0,0,0,0,0,0,0,0,0,0,0,0})
           nPos1 := len(aRecDes)
       Endif
       aRecDes[nPos1,6+12+val(TRB->BD7_MES)] += TRB->VALOR
   Endif
   If  nListar >= 5 // Usuario
       If  nListar == 5
           lFlag := .T.
       Else
           lFlag := .F.
       Endif
       nPos1 := aScan(aRecDes,{|x| (x[1] == TRB->BA3_CODEMP .and. ;
                                     x[2] == TRB->BA3_CONEMP .and. ;
                                     x[3] == TRB->BA3_SUBCON .and. ;
                                     x[4] == TRB->BD7_MATRIC .and. ;
                                     x[5] == TRB->BD7_TIPREG)})
       If  nPos1 == 0
           aadd(aRecDes,{TRB->BA3_CODEMP,TRB->BA3_CONEMP,TRB->BA3_SUBCON,TRB->BD7_MATRIC,TRB->BD7_TIPREG,lFlag,;
                         0,0,0,0,0,0,0,0,0,0,0,0,;
                         0,0,0,0,0,0,0,0,0,0,0,0,;
                         0,0,0,0,0,0,0,0,0,0,0,0})
           nPos1 := len(aRecDes)
       Endif
       aRecDes[nPos1,6+12+val(TRB->BD7_MES)] += TRB->VALOR
   Endif
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Acessa proximo registro                                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   TRB->(dbSkip())
EndDo                                         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha arquivo de trabalho                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB->(DbCloseArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula numero de vidas                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nPos1 := 1 to len(aRecDes)
    If  ! aRecDes[nPos1,6] .and. ;
       (nListar == 1 .or. nListar == 2 .or. nListar == 3) .and. ;
        Posicione("BG9",1,xFilial("BG9")+cOper+aRecDes[nPos1,1],"BG9_TIPO") == "1"
        aRecDes[nPos1,6] := .T.
    Endif
    nMes := nMesIni
    nAno := val(cAnoIni)
    For nPos2 := 1 to 12
        If  aRecDes[nPos1,6]
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Inicializa variaveis                                                     ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            cCodEmp := aRecDes[nPos1,1]
            cConEmp := aRecDes[nPos1,2]
            cSubCon := aRecDes[nPos1,3]
            cMatric := aRecDes[nPos1,4]
            cTipReg := aRecDes[nPos1,5]
            dData   := ctod("01/" + strzero(nMes,2) + "/" + strzero(nAno,4))
            dData   := lastday(dData)
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Monta Expressao de filtro...                                             ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            cQuery := " SELECT COUNT(*) QTD "
            cQuery += " FROM " + RetSqlName("BA1")
            cQuery += " WHERE BA1_FILIAL =  '" + xFilial("BA1") + "' "
            cQuery += "   AND BA1_CODINT =  '" + cOper     + "' "
            Do Case
               Case ! empty(aRecDes[nPos1,1]) .and. empty(aRecDes[nPos1,2]+aRecDes[nPos1,3]+aRecDes[nPos1,4]+aRecDes[nPos1,5])
                    cQuery += "   AND BA1_CODEMP =  '" + cCodEmp   + "' "
                    cQuery += "   AND BA1_CONEMP >= '            ' "
                    cQuery += "   AND BA1_VERCON >= '   ' "
                    cQuery += "   AND BA1_SUBCON >= '         ' "
                    cQuery += "   AND BA1_VERSUB >= '   ' "
                    cQuery += "   AND BA1_MATRIC >= '      ' "
                    cQuery += "   AND BA1_TIPREG >= '  ' "
               Case ! empty(aRecDes[nPos1,2]) .and. empty(aRecDes[nPos1,3]+aRecDes[nPos1,4]+aRecDes[nPos1,5])
                    cQuery += "   AND BA1_CODEMP =  '" + cCodEmp   + "' "
                    cQuery += "   AND BA1_CONEMP =  '" + cConEmp   + "' "
                    cQuery += "   AND BA1_VERCON >= '   ' "
                    cQuery += "   AND BA1_SUBCON >= '         ' "
                    cQuery += "   AND BA1_VERSUB >= '   ' "
                    cQuery += "   AND BA1_MATRIC >= '      ' "
                    cQuery += "   AND BA1_TIPREG >= '  ' "
               Case ! empty(aRecDes[nPos1,3]) .and. empty(aRecDes[nPos1,4]+aRecDes[nPos1,5])
                    cQuery += "   AND BA1_CODEMP =  '" + cCodEmp   + "' "
                    cQuery += "   AND BA1_CONEMP =  '" + cConEmp   + "' "
                    cQuery += "   AND BA1_VERCON >= '   ' "
                    cQuery += "   AND BA1_SUBCON =  '" + cSubCon   + "' "
                    cQuery += "   AND BA1_VERSUB >= '   ' "
                    cQuery += "   AND BA1_MATRIC >= '      ' "
                    cQuery += "   AND BA1_TIPREG >= '  ' "
               Case ! empty(aRecDes[nPos1,4]) .and. empty(aRecDes[nPos1,5])
                    cQuery += "   AND BA1_CODEMP =  '" + cCodEmp   + "' "
                    cQuery += "   AND BA1_CONEMP =  '" + cConEmp   + "' "
                    cQuery += "   AND BA1_VERCON >= '   ' "
                    cQuery += "   AND BA1_SUBCON =  '" + cSubCon   + "' "
                    cQuery += "   AND BA1_VERSUB >= '   ' "
                    cQuery += "   AND BA1_MATRIC =  '" + cMatric   + "' "
                    cQuery += "   AND BA1_TIPREG >= '  ' "
               Case ! empty(aRecDes[nPos1,5])
                    cQuery += "   AND BA1_CODEMP =  '" + cCodEmp   + "' "
                    cQuery += "   AND BA1_CONEMP =  '" + cConEmp   + "' "
                    cQuery += "   AND BA1_VERCON >= '   ' "
                    cQuery += "   AND BA1_SUBCON =  '" + cSubCon   + "' "
                    cQuery += "   AND BA1_VERSUB >= '   ' "
                    cQuery += "   AND BA1_MATRIC =  '" + cMatric   + "' "
                    cQuery += "   AND BA1_TIPREG =  '" + cTipReg   + "' "
            EndCase
            cQuery += "   AND BA1_DATINC <= '" + dtos(dData) + "' "
            cQuery += "   AND (BA1_DATBLO = '        ' OR BA1_DATBLO > '" + dtos(dData) + "') "
            cQuery += "   AND D_E_L_E_T_ =  ' ' " 
            PLSQUERY(cQuery,"TRB")
            If  ! TRB->(eof())
                aRecDes[nPos1,6+24+nMes] := TRB->QTD
                If  ! empty(cCodEmp+cConEmp+cSubCon+cMatric+cTipReg)
                    nPos := aScan(aRecDes,{|x| (x[1] == cCodEmp .and. ;
                                                 x[2] == ""      .and. ;
                                                 x[3] == ""      .and. ;
                                                 x[4] == ""      .and. ;
                                                 x[5] == "")})
                    If  nPos > 0 .and. ! aRecDes[nPos,6]
                        aRecDes[nPos,6+24+nMes] += TRB->QTD
                    Endif
                Endif                     
                If  ! empty(cConEmp+cSubCon+cMatric+cTipReg)
                    nPos := aScan(aRecDes,{|x| (x[1] == cCodEmp .and. ;
                                                 x[2] == cConEmp .and. ;
                                                 x[3] == ""      .and. ;
                                                 x[4] == ""      .and. ;
                                                 x[5] == "")})
                    If  nPos > 0 .and. ! aRecDes[nPos,6]
                        aRecDes[nPos,6+24+nMes] += TRB->QTD
                    Endif
                Endif                     
                If  ! empty(cSubCon+cMatric+cTipReg)
                    nPos := aScan(aRecDes,{|x| (x[1] == cCodEmp .and. ;
                                                 x[2] == cConEmp .and. ;
                                                 x[3] == cSubCon .and. ;
                                                 x[4] == ""      .and. ;
                                                 x[5] == "")})
                    If  nPos > 0 .and. ! aRecDes[nPos,6]
                        aRecDes[nPos,6+24+nMes] += TRB->QTD
                    Endif
                Endif                     
                If  ! empty(cMatric+cTipReg)
                    nPos := aScan(aRecDes,{|x| (x[1] == cCodEmp .and. ;
                                                 x[2] == cConEmp .and. ;
                                                 x[3] == cSubCon .and. ;
                                                 x[4] == cMatric .and. ;
                                                 x[5] == "")})
                    If  nPos > 0 .and. ! aRecDes[nPos,6]
                        aRecDes[nPos,6+24+nMes] += TRB->QTD
                    Endif
                Endif                     
            Endif
            TRB->(dbCloseArea())
        Endif
        nMes += 1
        If  nMes > 12
            nMes := 1
            nAno += 1
        Endif
    Next
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordena array                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRecDes1 := aSort(aRecDes,,, { |x, y| x[1]+x[2]+x[3]+x[4]+x[5] < y[1]+y[2]+y[3]+y[4]+y[5] })
aRecDes  := {}
aRecDes  := arecDes1
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do relatorio                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nPos1 := 1 to len(aRecDes)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Imprime cabecalho                                                   ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    cLinha := aRecDes[nPos1,1] + space(01) + ;
              aRecDes[nPos1,2] + space(01) + ;
              aRecDes[nPos1,3] + space(01) + ;
              aRecDes[nPos1,4] + space(01) + ;
              aRecDes[nPos1,5] + space(01) 
    Do Case
       Case ! empty(aRecDes[nPos1,1]) .and. empty(aRecDes[nPos1,2]+aRecDes[nPos1,3]+aRecDes[nPos1,4]+aRecDes[nPos1,5])
            cLinha  := ". Grupo/Empresa: " + cLinha + Posicione("BG9",1,xFilial("BG9")+cOper+aRecDes[nPos1,1],"BG9_DESCRI") + space(01)
            cAntes  := "  "
            cDepois := "    "
            If  nListar <> 1
                nLi     := 99
            Endif
       Case ! empty(aRecDes[nPos1,2]) .and. empty(aRecDes[nPos1,3]+aRecDes[nPos1,4]+aRecDes[nPos1,5])
            cLinha  := ".. Contrato:     " + cLinha
            cAntes  := "   "
            cDepois := "   "
			If	BT5->(FieldPos("BT5_DESCRI")) > 0
                cLinha += Posicione("BT5",1,xFilial("BT5")+cOper+aRecDes[nPos1,1]+aRecDes[nPos1,2],"BT5_DESCRI") + space(01)
            Endif
       Case ! empty(aRecDes[nPos1,3]) .and. empty(aRecDes[nPos1,4]+aRecDes[nPos1,5])
            cLinha  := "... SubContrato: " + cLinha + Posicione("BQC",1,xFilial("BQC")+cOper+aRecDes[nPos1,1]+aRecDes[nPos1,2]+"001"+aRecDes[nPos1,3],"BQC_DESCRI") + space(01)
            cAntes  := "    "
            cDepois := "  "
       Case ! empty(aRecDes[nPos1,4]) .and. empty(aRecDes[nPos1,5])
            cLinha  := ".... Familia:    " + cLinha + Posicione("BA1",1,xFilial("BA1")+cOper+aRecDes[nPos1,1]+aRecDes[nPos1,4]+"T","BA1_NOMUSR") + space(01)
            cAntes  := "     "
            cDepois := " "
       Case ! empty(aRecDes[nPos1,5])
            cLinha  := "..... Usuario:   " + cLinha + Posicione("BA1",2,xFilial("BA1")+cOper+aRecDes[nPos1,1]+aRecDes[nPos1,4]+aRecDes[nPos1,5],"BA1_NOMUSR") + space(01)
            cAntes  := "      "
            cDepois := ""
    EndCase
    R005Linha(cLinha,2,0,.T.)
    aTemMes := {0,0,0,0,0,0,0,0,0,0,0,0}
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Imprime vidas                                                       ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    cLinha  := cAntes + "Vidas          " + cDepois
    nTotVid := 0
    For nPos2 := 31 to 42
        cLinha  += transform(aRecDes[nPos1,nPos2],cPictv) + space(01)
        nTotVid += aRecDes[nPos1,nPos2]
        
    Next
    cLinha += transform(nTotVid   ,cPictv) + space(01)
    cLinha += transform(nTotVid/12,cPictv) + space(01)
    R005Linha(cLinha,1,0,.F.)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Imprime receitas                                                    ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    cLinha  := cAntes + "Receitas       " + cDepois
    nTotRec := 0
    For nPos2 := 7 to 18
        cLinha  += transform(aRecDes[nPos1,nPos2],cPict) + space(01)
        nTotRec += aRecDes[nPos1,nPos2]
    Next
    cLinha += transform(nTotRec   ,cPict) + space(01)
    cLinha += transform(nTotRec/12,cPict) + space(01)
    R005Linha(cLinha,1,0,.F.)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Imprime despesas                                                    ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    cLinha  := cAntes + "Despesas       " + cDepois
    nTotDes := 0
    For nPos2 := 19 to 30
        cLinha  += transform(aRecDes[nPos1,nPos2],cPict) + space(01)
        nTotDes += aRecDes[nPos1,nPos2]
    Next
    cLinha += transform(nTotDes   ,cPict) + space(01)
    cLinha += transform(nTotDes/12,cPict) + space(01)
    R005Linha(cLinha,1,0,.F.)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Imprime sinistralidade                                              ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    cLinha  := cAntes + "Sinistralidade " + cDepois
    For nPos2 := 7 to 18
        nIndice := (aRecDes[nPos1,nPos2+12] / aRecDes[nPos1,nPos2]) * 100
        cLinha  += transform(nIndice,cPict) + space(01)
    Next
    nIndice := (nTotDes / nTotRec) * 100
    cLinha  += transform(nIndice,cPict) + space(01)
    nIndice := ((nTotDes/12) / (nTotRec/12)) * 100
    cLinha  += transform(nIndice,cPict) + space(01)
    R005Linha(cLinha,1,0,.F.)
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SET DEVICE TO SCREEN
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif
MS_FLUSH()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ R005Linha ³ Autor ³ Angelo Sperandio     ³ Data ³ 03.02.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Imprime linha de detalhe                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/


Static Function R005Linha(cLinha,nAntes,nApos,lCabec)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declara variaveis                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL i 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salta linhas antes                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For i := 1 to nAntes
    nli++
Next    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime cabecalho                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  lCabec .and. nli > nLinPag
    nli := Cabec(cTitulo,cCabec1,cCabec2,cNomeProg,cTamanho,nCaracter)
    nli++
Endif    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime linha de detalhe                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ nLi, 0 pSay cLinha
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salta linhas apos                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For i := 1 to nApos
    nli++
Next    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ CriaSX1   ³ Autor ³ Angelo Sperandio     ³ Data ³ 03.02.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Atualiza SX1                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/

Static Function CriaSX1()

Local aRegs	:=	{}

aadd(aRegs,{cPerg,"01","Data de Referencia"          ,"","","mv_ch1","D", 8,0,0,"G","","mv_par01",""             ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","",""       ,"","","",""   ,""})
aadd(aRegs,{cPerg,"02","Operadora"                   ,"","","mv_ch2","C", 4,0,0,"G","","mv_par02",""             ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","",""       ,"","","","BA0",""})
aadd(aRegs,{cPerg,"03","Grupo/Empresa De"            ,"","","mv_ch3","C", 4,0,0,"G","","mv_par03",""             ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","",""       ,"","","","B7A",""})
aadd(aRegs,{cPerg,"04","Grupo/Empresa Ate"           ,"","","mv_ch4","C", 4,0,0,"G","","mv_par04",""             ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","",""       ,"","","","B7A",""})
aadd(aRegs,{cPerg,"05","Contrato De"                 ,"","","mv_ch5","C",12,0,0,"G","","mv_par05",""             ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","",""       ,"","","","B7B",""})
aadd(aRegs,{cPerg,"06","Contrato Ate"                ,"","","mv_ch6","C",12,0,0,"G","","mv_par06",""             ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","",""       ,"","","","B7B",""})
aadd(aRegs,{cPerg,"07","Subcontrato De"              ,"","","mv_ch7","C", 9,0,0,"G","","mv_par07",""             ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","",""       ,"","","","B7C",""})
aadd(aRegs,{cPerg,"08","SubcontratoAte"              ,"","","mv_ch8","C", 9,0,0,"G","","mv_par08",""             ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","",""       ,"","","","B7C",""})
aadd(aRegs,{cPerg,"09","Familia De"                  ,"","","mv_ch9","C", 6,0,0,"G","","mv_par09",""             ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","",""       ,"","","",""   ,""})
aadd(aRegs,{cPerg,"10","Familia Ate"                 ,"","","mv_cha","C", 6,0,0,"G","","mv_par10",""             ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","",""       ,"","","",""   ,""})
aadd(aRegs,{cPerg,"11","Usuario De"                  ,"","","mv_chb","C", 2,0,0,"G","","mv_par11",""             ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","",""       ,"","","",""   ,""})
aadd(aRegs,{cPerg,"12","Usuario Ate"                 ,"","","mv_chc","C", 2,0,0,"G","","mv_par12",""             ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","",""       ,"","","",""   ,""})
aadd(aRegs,{cPerg,"13","Listar"                      ,"","","mv_chd","N", 1,0,0,"C","","mv_par13","Grupo/Empresa","","","","","Contrato"       ,"","","","","Subcontrato"   ,"","","","","Familia","","","","","Usuario","","","",""   ,""})
aadd(aRegs,{cPerg,"14","Linhas por pagina"           ,"","","mv_che","N", 3,0,0,"G","","mv_par14",""             ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","",""       ,"","","",""   ,""})

PlsVldPerg( aRegs )
    
Return