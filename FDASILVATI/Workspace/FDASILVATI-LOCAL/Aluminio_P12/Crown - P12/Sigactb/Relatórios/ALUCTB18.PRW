#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ALUCTB18  º Autor ³ Luiz Cesar Silva   º Data ³  19/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio comparativo dos Lancamentos Contabeis            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ ALUCTB18()                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Estoque/custos                                             º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar  ³01/10/09³      ³Considerar custo do Item                  ³±±
±±³Cristiane   ³10/01/10³      ³Considerar so conta de estoque(116)       ³±±
±±³Allan Bonfim³10/08/10³      ³Desconsiderar condição da query que não   ³±±
±±³            ³        ³      ³buscava notas sem ICMS - Chamado 198132   ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUCTB18


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local _cDesc1         := "Este programa tem como objetivo imprimir relatorio "
Local _cDesc2         := "de acordo com os parametros informados pelo usuario."
Local _cDesc3         := "Comparativo de Lancamentos Contabeis"
Local _cPict          := ""
Local _titulo       := "Comparativo de Lancamentos Contabeis"
Local _nLin         := 80
Local _cCabec1       := "" 
Local _cCabec2       := ""     
Local _imprime      := .T.
Local _aOrd := {}
Local _cQuery
Local _cdatai
Local _cdataf

Private _apos        := {}
Private _aCabec      := {}
Private _aDados      := {}

_aCabec := "Conta;Data;Nota;Serie;Cliente_Fornec;Loja;Razao;Vlr_Contabil;Vlr_Estoque;Diferenca;Origem" 
		//0         1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
		//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
_cCabec1:="Conta                Data       Documento      Cli/Fornec Loja Razao                                      Vlr Contabil    Vlr Estoque      Diferenca Origem" 
//        99999999999999999999 99/99/9999 999999999 XXX      999999   99 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX 999,999,999.99 999,999,999.99 999,999,999.99 XXXXXXXXXXXXXXXXXXXX 
_apos  :={0,                   21,        32,      42,      51,     59, 63,                                     104,            119,           134,          149  }
//        1                     2          3        4        5       6   7                                         8              9             10             11

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private _climite           := 80
Private _ctamanho          := "G"
Private _cnomeprog         := "ALUCTB18" // Coloque aqui o nome do programa para impressao no cabecalho
Private _ntipo            := 18
Private aReturn          := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey        := 0
Private _cperg       := "ALUCTB18PG"
Private _cbtxt      := Space(10)
Private _cbcont     := 00
Private m_pag      := 01
Private _wnrel      := "ALUCTB18" // Coloque aqui o nome do arquivo usado para impressao em disco            

Private _cstring := "CT2"                                                                             

VldPerg()

pergunte(_cperg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

_wnrel := SetPrint(_cstring,_cnomeprog,_cperg,@_titulo,_cDesc1,_cDesc2,_cDesc3,.T.,_aOrd,.T.,_ctamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,_cstring)

If nLastKey == 27
   Return
Endif

_ntipo := If(aReturn[4]==1,15,18)

_cQuery := ""
_cEol := CHR(13)+CHR(10)

_cdatai  := dtos(MV_PAR01)
_cdataf  := dtos(MV_PAR02)
_ccontai := MV_PAR03
_ccontaf := MV_PAR04

If ( Select ( "TRBCTB" ) <> 0 )
	dbSelectArea ("TRBCTB")
	dbCloseArea ()
Endif                       

// QUERY PARA VERIFICACAO DAS SAIDAS
                                                                       
// Luiz Cesar - 01/10/2009 - Substituir D2_TOTAL por D2_CUSTO1

_cQuery :="SELECT CT2_DATA,(CASE WHEN CT2_DEBITO<>' ' THEN CT2_DEBITO WHEN CT2_CREDIT<>' ' THEN CT2_CREDIT END) CONTA," + _cEol
_cQuery +="       CT2_DEBITO,CT2_CREDIT,CT2_HIST,CT2_ORIGEM,CT2_ROTINA,CT2_LP,CT2_SEQLAN,CT2_A_NF,CT2_VALOR," + _cEol
_cQuery +="       TOTAL TOTAL,ICMS,D2_CLIENTE EMPRESA,D2_LOJA LOJA,D2_TIPO TIPO"  + _cEol
_cquery +="  FROM " +Retsqlname("CT2")+" CT2 " + _cEol
// 
_cQuery +="INNER JOIN "  + _cEol
_cQuery +="   (SELECT D2_SERIE,D2_DOC,D2_CLIENTE,D2_LOJA,D2_TIPO,Sum(D2_CUSTO1) TOTAL,Sum(D2_VALICM) ICMS"  + _cEol
_cquery +="      FROM " +Retsqlname("SD2")+" D2" + _cEol
_cquery +="     WHERE D2_FILIAL='"+xFilial("SD2")+"'" + _cEol
_cQuery +="       AND D2.D_E_L_E_T_<>'*'"  + _cEol
_cQuery +="     GROUP BY D2_SERIE,D2_DOC,D2_CLIENTE,D2_LOJA,D2_TIPO"  + _cEol
_cQuery +="     ORDER BY D2_SERIE,D2_DOC,D2_CLIENTE,D2_LOJA,D2_TIPO) D2A"  + _cEol
_cQuery +="   ON D2_SERIE=SubStr(CT2_A_NF,1,3)"  + _cEol
_cQuery +="  AND D2_DOC=SubStr(CT2_A_NF,4,9)"  + _cEol
_cQuery +="  AND D2_CLIENTE=SubStr(CT2_A_NF,13,6)"  + _cEol
_cQuery +="  AND D2_LOJA=SubStr(CT2_A_NF,19,2)"  + _cEol
//
_cquery +=" WHERE CT2_FILIAL='"+xFilial("CT2")+"'" + _cEol
_cquery +="   AND CT2_DATA BETWEEN '" +_cdatai+"' AND '"+_cdataf+"'" + _cEol
_cquery +="   AND (CT2_CREDIT BETWEEN '"+_ccontai+"' AND '"+_ccontaf+"'  OR" + _cEol
_cquery +="        CT2_DEBITO BETWEEN '"+_ccontai+"' AND '"+_ccontaf+"')" + _cEol
_cQuery +="   AND CT2_A_NF<>' '"  + _cEol
_cQuery +="   AND CT2_DC<>'4'" + _cEol
_cQuery +="   AND CT2_ROTINA IN('CTBANFS')"  + _cEol
*------------------------------------------------*
* Alterado por Allan Bonfim - 10/08/2010		 *
*------------------------------------------------*  
//_cQuery +="   AND CT2_VALOR<>(D2A.TOTAL-D2A.ICMS)"  + _cEol
*------------------------------------------------*  
_cQuery +="   AND D_E_L_E_T_<>'*'"  + _cEol
_cQuery +=" ORDER BY CONTA,CT2_DATA"  + _cEol
//
memoWrite("qryctb6.sql", _cQuery)

// MONTAGEM DA ESTRUTURA DO ARQUIVO DE TRABALHO
_aStru := {}
_aCampos := {"CT2_DATA","CT2_DEBITO","CT2_HIST","CT2_ORIGEM","CT2_ROTINA","CT2_LP","CT2_SEQLAN","CT2_A_NF","CT2_VALOR"}

For i:=1 to Len(_aCampos)
    SX3->(dbsetorder(2))
    IF SX3->(dbseek(_aCampos[i]))
       // array contendo os campos que serão vistos na markbrowse
       aadd(_aStru,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
    endif   
Next

aadd(_aStru, {"TOTAL"  ,"N",17,2})
aadd(_aStru, {"ICMS"   ,"N",17,2})
aadd(_aStru, {"EMPRESA","C", 6,0})
aadd(_aStru, {"CONTA"  ,"C", 20,0})
aadd(_aStru, {"LOJA"   ,"C", 2,0})
aadd(_aStru, {"TIPO"   ,"C", 1,0})
                                             
// --------------------------------------------------------------------------

// CRIACAO DE ARQUIVO TEMPORARIO TRBCTB
cArqTrab := CriaTrab(_aStru,.T.) // Nome do arquivo temporario
dbUseArea(.T.,__LocalDriver,cArqTrab,"TRBCTB",.T.,.F.)

// TRANSFERE RESULTADO DA QUERY PARA O ARQUIVO DE TRABALHO TRBCTB
Processa({||SqlToTrb(_cQuery, _aStru, "TRBCTB")}) 
                                                                 
// QUERY PARA VERIFICACAO DAS ENTRADAS
//*---------------------------
//* Cristiane - 10/01/10 -SUBSTR(D1_CONTA,1,3)='116'"  
//* Luiz Cesar - 01/10/2009 - Substituir D1_TOTAL por D1_CUSTO
//*---------------------------   

_cQuery :="SELECT CT2_DATA,(CASE WHEN CT2_DEBITO<>' ' THEN CT2_DEBITO WHEN CT2_CREDIT<>' ' THEN CT2_CREDIT END) CONTA,"  + _cEol
_cQuery +="       CT2_DEBITO,CT2_CREDIT,CT2_HIST,CT2_ORIGEM,CT2_ROTINA,CT2_LP,CT2_SEQLAN,CT2_A_NF,CT2_VALOR," + _cEol
_cQuery +="       TOTAL TOTAL,ICMS,D1_FORNECE EMPRESA,D1_LOJA LOJA,D1_TIPO TIPO" + _cEol
_cquery +="  FROM " +Retsqlname("CT2")+" CT2" + _cEol

_cQuery +="INNER JOIN "  + _cEol
_cQuery +="    (SELECT D1_SERIE,D1_DOC,D1_FORNECE,D1_LOJA,D1_TIPO,Sum(D1_CUSTO) TOTAL,Sum(D1_VALICM) ICMS"  + _cEol
_cquery +="       FROM " +Retsqlname("SD1")+" D1" + _cEol
_cquery +="      WHERE D1_FILIAL='"+xFilial("SD1")+"'" + _cEol
_cQuery +="        AND D_E_L_E_T_<>'*'"  + _cEol
_cQuery +="        AND SUBSTR(D1_CONTA,1,3)='116'"   + _cEol
_cQuery +="     GROUP BY D1_SERIE,D1_DOC,D1_FORNECE,D1_LOJA,D1_TIPO"  + _cEol
_cQuery +="     ORDER BY D1_SERIE,D1_DOC,D1_FORNECE,D1_LOJA,D1_TIPO ) D1A" + _cEol
_cQuery +="  ON  D1_SERIE=SubStr(CT2_A_NF,1,3)" + _cEol
_cQuery +="  AND D1_DOC=SubStr(CT2_A_NF,4,9)" + _cEol 
_cQuery +="  AND D1_FORNECE=SubStr(CT2_A_NF,13,6)" + _cEol
_cQuery +="  AND D1_LOJA=SubStr(CT2_A_NF,19,2)" + _cEol
//
_cquery +=" WHERE CT2_FILIAL='"+xFilial("CT2")+"'" + _cEol
_cquery +="   AND CT2_DATA BETWEEN '" +_cdatai+"' AND '"+_cdataf+"'" + _cEol
_cquery +="   AND (CT2_CREDIT BETWEEN '"+_ccontai+"' AND '"+_ccontaf+"' OR " + _cEol
_cquery +="        CT2_DEBITO BETWEEN '"+_ccontai+"' AND '"+_ccontaf+"')" + _cEol
_cQuery +="   AND CT2_A_NF<>' '" + _cEol
_cQuery +="   AND CT2_DC<>'4'" + _cEol
_cQuery +="   AND CT2_ROTINA IN('CTBANFE')" + _cEol
*------------------------------------------------*
* Alterado por Allan Bonfim - 10/08/2010		 *
*------------------------------------------------*  
//_cQuery +="   AND CT2_VALOR<>(D1A.TOTAL-D1A.ICMS)" + _cEol
*------------------------------------------------*
_cQuery +="   AND D_E_L_E_T_<>'*'" + _cEol
_cQuery +=" ORDER BY CONTA,CT2_DATA" + _cEol

memoWrite("qryctb7.sql", _cQuery)

// TRANSFERE RESULTADO DA QUERY PARA O ARQUIVO DE TRABALHO TRBCTB
Processa({||SqlToTrb(_cQuery, _aStru, "TRBCTB")}) // Cria arquivo temporario
              
IndRegua ("TRBCTB",cArqTrab,"CONTA+DTOS(CT2_DATA)",,,"Selecionando Registros...")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RunReport(_cCabec1,_cCabec2,_titulo,_nLin) },_titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  22/06/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(_cCabec1,_cCabec2,_titulo,_nLin)

Local _nOrdem
Local _nVlrOrig := 0
Local _nVlrDif  := 0
Local _nTotCT2  := 0
Local _nTotOrig := 0
Local _nTotgCT2  := 0
Local _nTotgOrig := 0
Local _cContas := GETMV("CE_CTANF")

dbSelectArea("TRBCTB")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetRegua(RecCount())
dbGoTop()
While !TRBCTB->(EOF())
                                 
   if !Alltrim(TRBCTB->CONTA)$_cContas   
       TRBCTB->(dbskip())
       Loop
   endif                     
   
   _cConta := TRBCTB->CONTA
   _dData  := TRBCTB->CT2_DATA
   
   _nTotCT2  := 0
   _nTotOrig := 0
   
   If _nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
      Cabec(_titulo,_cCabec1,_cCabec2,_cnomeprog,_ctamanho,_ntipo)
      _nLin := 8
      @_nLin, _apos[1]  PSAY TRBCTB->CONTA
      @_nLin, _apos[2]  PSAY TRBCTB->CT2_DATA
   else   
      @_nLin, _apos[1]  PSAY TRBCTB->CONTA
      @_nLin, _apos[2]  PSAY TRBCTB->CT2_DATA
   Endif
   
   While _cConta = TRBCTB->CONTA .and. !TRBCTB->(EOF())
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Verifica o cancelamento pelo usuario...                             ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

      If lAbortPrint
         @_nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif

      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Impressao do cabecalho do relatorio. . .                            ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

      If _nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
         Cabec(_titulo,_cCabec1,_cCabec2,_cnomeprog,_ctamanho,_ntipo)
        _nLin := 8
         @_nLin, _apos[1]  PSAY TRBCTB->CONTA
         @_nLin, _apos[2]  PSAY TRBCTB->CT2_DATA
         _ddata := TRBCTB->CT2_DATA         
      Endif

      _nVlrOrig := TRBCTB->TOTAL
      _nVlrDif  := TRBCTB->CT2_VALOR - _nVlrOrig
                                                     
      if Alltrim(TRBCTB->CT2_ROTINA)='CTBANFS'
          IF TRBCTB->TIPO $ 'DB'
             SA2->(dbsetorder(1))
             SA2->(dbseek(xFilial("SA2")+TRBCTB->EMPRESA+TRBCTB->LOJA))
             _cRazao := Subs(SA2->A2_NOME,1,40)
          else
             SA1->(dbsetorder(1))
             SA1->(dbseek(xFilial("SA1")+TRBCTB->EMPRESA+TRBCTB->LOJA))
             _cRazao := Subs(SA1->A1_NOME,1,40)
          endif   
      elseif Alltrim(TRBCTB->CT2_ROTINA)='CTBANFE'
          IF TRBCTB->TIPO $ 'DB'
             SA1->(dbsetorder(1))
             SA1->(dbseek(xFilial("SA1")+TRBCTB->EMPRESA+TRBCTB->LOJA))
             _cRazao := Subs(SA1->A1_NOME,1,40)
          Else      
             SA2->(dbsetorder(1))
             SA2->(dbseek(xfilial("SA2")+TRBCTB->EMPRESA+TRBCTB->LOJA))
             _crazao := substr(SA2->A2_NOME,1,40)
          endif   
      Endif

      if _ddata<>TRBCTB->CT2_DATA
         @_nLin, _apos[2]  PSAY TRBCTB->CT2_DATA
         _ddata := TRBCTB->CT2_DATA
      endif  
      
      @_nLin, _apos[3]  PSAY substr(TRBCTB->CT2_A_NF,4,9) // DOC
      @_nLin, _apos[4]  PSAY substr(TRBCTB->CT2_A_NF,1,3) // SERIE      
      @_nLin, _apos[5]  PSAY TRBCTB->EMPRESA
      @_nLin, _apos[6]  PSAY TRBCTB->LOJA
      @_nLin, _apos[7]  PSAY _cRazao
      @_nLin, _apos[8]  PSAY TRBCTB->CT2_VALOR  PICTURE "@E 999,999,999.99"  
      @_nLin, _apos[9]  PSAY _nVlrOrig          PICTURE "@E 999,999,999.99"
      @_nLin, _apos[10]  PSAY _nVlrDif           PICTURE "@E 999,999,999.99"
      @_nLin, _apos[11] PSAY TRBCTB->CT2_ORIGEM

      // ACUMULA TOTAL POR CONTA
      _nTotCT2   += TRBCTB->CT2_VALOR
      _nTotOrig  += _nVlrOrig
   
      _nLin := _nLin + 1 // Avanca a linha de impressao

      if MV_PAR05=1 // Gera Planilha Excel
         aadd(_aDados,{TRBCTB->CONTA,;
                    TRBCTB->CT2_DATA,;
    				substr(TRBCTB->CT2_A_NF,4,9),;
    				substr(TRBCTB->CT2_A_NF,1,3),;
                    TRBCTB->EMPRESA,;
                    TRBCTB->LOJA,;
    				_cRazao,;
                    TRBCTB->CT2_VALOR,;  
                    _nVlrOrig,;  
                    _nVlrDif,;  
                    TRBCTB->CT2_ORIGEM})
      endif

      TRBCTB->(dbSkip()) // Avanca o ponteiro do registro no arquivo     
   End   // CONTA                                           
   
   if _nTotCT2<>0 .OR. _nTotOrig <> 0
   
      _nLin := _nLin + 1           
      // IMPRIME TOTAIS POR CONTA
      @ _nlin, _apos[7] PSAY "TOTAL CONTA " + Alltrim(_cConta)
      @ _nLin, _apos[8] PSAY _nTotCT2  PICTURE "@E 999,999,999.99"  
      @ _nLin, _apos[9] PSAY _nTotOrig PICTURE "@E 999,999,999.99"  
      _nLin := _nLin + 2

      // ACUMULA TOTAL GERAL
      _nTotgCT2  += _nTotCT2
      _nTotgOrig += _nTotOrig      
   endif   
End

if _nTotgCT2<>0 .OR. _nTotgOrig <> 0   
   _nLin := _nLin + 1           
   // IMPRIME TOTAIS POR CONTA
   @ _nlin, _apos[7] PSAY "TOTAL GERAL "
   @ _nLin, _apos[8] PSAY _nTotgCT2  PICTURE "@E 999,999,999.99"  
   @ _nLin, _apos[9] PSAY _nTotgOrig PICTURE "@E 999,999,999.99"  
   _nLin := _nLin + 1
endif   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(_wnrel)
Endif

MS_FLUSH()

If mv_par05 = 1 // Gera planilha Excel
	If len(_aDados) > 0
		Processa( { || ProcEx(_aDados,_acabec,1) } )
	Endif
Endif

return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³     ProcEx³ Autor ³ Luiz Cesar           ³ Data ³ 06-07-2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Processa a exportacao da planilha de trabalho para o Excel.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso                                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProcEx(_aCont,_aCabec,_nOpcao)
//User Function ProcEx()
LOCAL _cDirDocs   := MsDocPath()
Local _cArquivo := CriaTrab(,.F.)
Local _cPath		:= AllTrim(GetTempPath())
Local _oExcelApp
Local _nHandle
Local _cCrLf 	:= Chr(13) + Chr(10)
Local _nX
Local _aCont
Local _aCabec
Local _nCabec

ProcRegua(Len(_aDados)+2)

_nHandle := MsfCreate(_cDirDocs+"\"+_cArquivo+".CSV",0)

If _nHandle > 0
	
	// Grava o cabecalho do arquivo
	IncProc("Aguarde! Gerando arquivo de integração com Excel...") //
//	aEval(_aCabec, {|e, nX| fWrite(nHandle, e[1] + If(nX < Len(_aCabec), ";", "") ) } )

    fWrite(_nHandle,_aCabec)
	fWrite(_nHandle, _cCrLf ) // Pula linha
	
	For _nX := 1 to Len(_aCont)
		IncProc("Aguarde! Gerando arquivo de integração com Excel...") //
			fWrite(_nHandle, Transform(_aCont[_nX,1],"@!") + ";" )
			fWrite(_nHandle, Transform(_aCont[_nX,2],"@!") + ";" )
			fWrite(_nHandle, Transform(_aCont[_nX,3],"@!") + ";" )
			fWrite(_nHandle, Transform(_aCont[_nx,4],"@!") + ";" )
			fWrite(_nHandle, Transform(_aCont[_nx,5],"@!") + ";" )
			fWrite(_nHandle, Transform(_aCont[_nx,6],"@!") + ";" )
			fWrite(_nHandle, Transform(_aCont[_nx,7],"@!") + ";" )
			fWrite(_nHandle, Transform(_aCont[_nx,8],"@E 9999,999,999.9999") + ";" )
			fWrite(_nHandle, Transform(_aCont[_nx,9],"@E 999,999,999.99999") + ";" )
			fWrite(_nHandle, Transform(_aCont[_nx,10],"@E 999,999,999.99999") + ";" )
			fWrite(_nHandle, Transform(_aCont[_nX,11],"@!") + ";" )
			fWrite(_nHandle, _cCrLf ) // Pula linha
	Next
	
	IncProc("Aguarde! Abrindo o arquivo...") //
	
	fClose(_nHandle)
	CpyS2T( _cDirDocs+"\"+_cArquivo+".CSV" , _cPath, .T. )
	
	If ! ApOleClient( 'MsExcel' )
		MsgAlert('MsExcel nao instalado') //
		Return
	EndIf
	
	_oExcelApp := MsExcel():New()
	_oExcelApp:WorkBooks:Open( _cPath+_cArquivo+".CSV" ) // Abre uma planilha
	_oExcelApp:SetVisible(.T.)
Else
	MsgAlert( "Falha na criação do arquivo" ) //
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX1  ³ Autor ³Luiz Cesar             ³ Data ³ 12/01/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Inclui Perguntas no SX1                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function VldPerg()

_cAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
_aRegs := {}
//
AADD(_aRegs,{_cperg,"01","Data de"             ,"","","mv_ch1","D",08,0,0,"G","","mv_par01",""   ,"" ,"","","",""   ,"","","","","","","","","","","","","","","","","","","",""})
AADD(_aRegs,{_cperg,"02","Data ate"            ,"","","mv_ch2","D",08,0,0,"G","","mv_par02",""   ,"" ,"","","",""   ,"","","","","","","","","","","","","","","","","","","",""})
AADD(_aRegs,{_cperg,"03","Conta de"            ,"","","mv_ch3","C",20,0,0,"G","","mv_par03",""   ,"" ,"","","",""   ,"","","","","","","","","","","","","","","","","","","CT1",""})
AADD(_aRegs,{_cperg,"04","Conta ate"           ,"","","mv_ch4","C",20,0,0,"G","","mv_par04",""   ,"" ,"","","",""   ,"","","","","","","","","","","","","","","","","","","CT1",""})
AADD(_aRegs,{_cperg,"05","Gera planilha Excel?","","","mv_ch5","N",01,0,0,"C","","mv_par05","SIM","" ,"","","","NAO","","","","","","","","","","","","","","","","","","","",""})

For _ni:=1 to Len(_aRegs)
	If !dbSeek(_cperg+_aRegs[_ni,2])
		RecLock("SX1",.T.)
		For _nj:=1 to FCount()
			If _nj <= Len(_aRegs[i])
				FieldPut(_nj,_aRegs[_ni,_nj])
			Endif
		Next
		MsUnlock()
	Endif
Next
dbSelectArea(_cAlias)

Return 

