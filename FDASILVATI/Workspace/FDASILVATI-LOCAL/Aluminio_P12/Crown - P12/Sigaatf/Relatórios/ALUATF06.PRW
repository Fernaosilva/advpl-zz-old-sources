#include "SIGAWIN.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "RWMAKE.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "protheus.ch"
#include "topconn.ch"   

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณALUATF06  บ Autor ณ Luiz Cesar         บ Data ณ  21/07/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relat๓rio de Projecao de Depreciacoes                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Ativo Fixo                                                 บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณData      ณAlterado porณ Motivo                                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ22/09/2009ณLuiz Cesar  ณ Nao considerar baixa parcial                  ณฑฑ
ฑฑณ23/09/2009ณLuiz Cesar  ณ Ajuste Projecao Anual                         ณฑฑ
ฑฑณ04/08/2010ณAllan Bonfimณ Adi็ใo da coluna Data Inicio Deprecia็ใo -    ณฑฑ
ฑฑณ			 ณ			  ณ Chamado 201078							      ณฑฑ
ฑฑณ14/09/2010ณJose Franc. ณ Contemplar moeda 5 Fiscal Chamado 204612      ณฑฑ
ฑฑณ			 ณ			  ณ e alterar nome do programa no paramentro de   ณฑฑ
ฑฑณ			 ณ			  ณ impressao de ALUEST06 para ALUATF06           ณฑฑ
ฑฑณ19/01/2011ณJose Franc. ณ Chamado 190014 - totalizar todos os campos    ณฑฑ
ฑฑณ			 ณ			  ณ disponiveis no relatorio                      ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function ALUATF06()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local _cdesc1       := "Este programa tem como objetivo imprimir relatorio "
Local _cdesc2       := "de acordo com os parametros informados pelo usuario."
Local _cdesc3       := "Relat๓rio de Projecao de Depreciacoes "
Local _cPict        := ""
Local _ctitulo       := "Relat๓rio de Projecao de Depreciacoes "
Local _nLin         := 80
Local _cCabec1       := ""
Local _cCabec2       := ""                   
Local _aOrd := {}
Private _cCabec      := ""
Private lEnd       := .F.
Private lAbortPrint:= .F.
Private _CbTxt      := ""
Private _climite     := 132
Private _cTamanho    := "G"
*---------------------------------------------------* 
*  Alterado por Jose Franc. - 14/09/2010   				   *
*---------------------------------------------------*
Private _cnomeprog   := "ALUATF06" // Coloque aqui o nome do programa para impressao no cabecalho
*---------------------------------------------------*
Private _nTipo      := 18
Private aReturn    := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey   := 0

*---------------------------------------------------* 
*  Alterado por Jose Franc. - 14/09/2010   				   *
*---------------------------------------------------*
Private _cPerg      := "ALUATF06PG"
*---------------------------------------------------*
Private _cbtxt      := Space(10)
Private _cbcont     := 00
Private m_pag      := 01
*---------------------------------------------------* 
*  Alterado por Jose Franc. - 14/09/2010   				   *
*---------------------------------------------------*
Private _wnrel      := "ALUATF06" // Coloque aqui o nome do arquivo usado para impressao em disco
*---------------------------------------------------*

Private _cString := "SN1"

dbSelectArea("SN1")
dbSetOrder(1)

VerPerg()
pergunte(_cPerg,.F.)

Private _apos        := {}
Private _aDados      := {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

_wnrel := SetPrint(_cString,_cnomeprog,_cPerg,@_ctitulo,_cdesc1,_cdesc2,_cdesc3,.F.,_aOrd,.T.,_cTamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,_cString)

If nLastKey == 27
   Return
Endif

_nTipo := If(aReturn[4]==1,15,18)


*---------------------------------------------------* 
*  Alterado por Jose Franc. - 14/09/2010   				   *
*---------------------------------------------------*
Private _cMoeda := if(MV_PAR04=1," R$",if(MV_PAR04=2," U$"," Fiscal"))
*---------------------------------------------------*


*---------------------------------------------------* 
*  Alterado por Jose Franc. - 19/01/2011   				   *
*---------------------------------------------------*
Private _aTotais      := {0,0,0,0}
*--------------------------------------------------------------* 


*--------------------------------------------------------------* 
*  Alterado por Allan Bonfim - 04/08/2010   				   *
*--------------------------------------------------------------*
_cCabec := "Cod Base Bem;Cod Item;Descricao;Conta;Dt Ini Deprec.;Valor Original"+_cMoeda+";Tx Depreciacao"+_cMoeda+";"

		   //0         1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
           //01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
 _cCabec1 := "Cod Base Bem  Cod Item  Descricao                                          Conta            Dt Ini Deprec.       Valor Original     Tx Depreciacao    Deprec. Mes     Deprec. Acum." 
//           XXXXXXXXXX    XXXX      XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXX  999,999,999,999.99	 999,999,999,999.99  999,999,999,999.99  999,999,999,999.99  999,999,999,999.99
   _apos := {00,          14,       24,                                       75,                   95,                109,                128,                144, 					162}
//            1            2         3                                         4                     5                   6                    7                  8     					9
*--------------------------------------------------------------*
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

RptStatus({|| RunReport(_cCabec1,_cCabec2,_ctitulo,_nLin) },_ctitulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ AP6 IDE            บ Data ณ  30/11/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function RunReport(_cCabec1,_cCabec2,_ctitulo,_nLin)

Local nOrdem,_cQuery,_cCabMes

Private _aAux := {}

Private _nmeses := 0

// Calculo de meses a serem considerados
if MV_PAR01=2 // Anual

   // Calculo dos meses que faltam ate o final do ano

   _dultdepr := GETMV("MV_ULTDEPR")

   _nmeses := month(_dultdepr)
   _nmeses := 12 - _nmeses 
      
   // calculo dos meses a serem projetados
   if MV_PAR03 > 1
      _ncalc1 := MV_PAR03 - 1
      _ncalc1 := _ncalc1*12         
      _nMeses := _nmeses + _ncalc1         
   endif      
else
   _nMeses := MV_PAR03
endif   

// VERIFICA QUANDO FOI FEITO O ULTIMO CALCULO DE DEPRECIACAO
_cCabMes := MontCabMes()

_cCabec += _cCabMes

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ MONTA ARQUIVO DE TRABALHO ATRAVES DE QUERY                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
MQUERYATF()

dbSelectArea("ATF06")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ SETREGUA -> Indica quantos registros serao processados para a regua ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

ATF06->(dbgotop())
               
_aMeses := {}
_aDados := {}
        
While !ATF06->(EOF())

   //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
   //ณ Verifica o cancelamento pelo usuario...                             ณ
   //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

   If lAbortPrint
      @_nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif

   //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
   //ณ Impressao do cabecalho do relatorio. . .                            ณ
   //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

   If _nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
        Cabec(_ctitulo,_cCabec1,_cCabec2,_cnomeprog,_cTamanho,_nTipo)
        _nLin := 08
   Endif

   @_nLin,_apos[1] PSAY ATF06->N1_CBASE
   @_nLin,_apos[2] PSAY ATF06->N1_ITEM
   @_nLin,_apos[3] PSAY ATF06->N1_DESCRIC
   @_nLin,_apos[4] PSAY ATF06->N3_CCONTAB 
*--------------------------------------------------------------* 
*  Alterado por Allan Bonfim - 04/08/2010   				   *
*--------------------------------------------------------------*
   @_nLin,_apos[5] PSAY DTOC(STOD(ATF06->N3_DINDEPR)) PICTURE "@D"
   @_nLin,_apos[6] PSAY ATF06->N3_VORIG1   PICTURE  "@E 999,999,999,999.99"
   @_nLin,_apos[7] PSAY ATF06->N3_TXDEPR1  PICTURE  "@E 999,999,999,999.99"
   @_nLin,_apos[8] PSAY ATF06->N3_VRDMES1  PICTURE  "@E 999,999,999,999.99"
   @_nLin,_apos[9] PSAY ATF06->N3_VRDACM1  PICTURE  "@E 999,999,999,999.99"   
*--------------------------------------------------------------*    

*---------------------------------------------------* 
*  Alterado por Jose Franc. - 19/01/2011   				   *
*---------------------------------------------------*
   _aTotais[1] := _aTotais[1] + ATF06->N3_VORIG1
   _aTotais[2] := _aTotais[2] + ATF06->N3_TXDEPR1
   _aTotais[3] := _aTotais[3] + ATF06->N3_VRDMES1
   _aTotais[4] := _aTotais[4] + ATF06->N3_VRDACM1
*--------------------------------------------------------------*    
   
   _nLin := _nLin + 1 // Avanca a linha de impressao   

   _aValores := {}
   _aDepr    := {}

   _aDepr := fCalcDepr(ATF06->N3_VRDMES1,ATF06->N3_VRDACM1,ATF06->N3_VORIG1,ATF06->N3_TXDEPR1)
   aadd(_aValores,_aDepr)

   For _ni := 2 to _nMeses

       // Retorna Array Depreciacao Mes, Depreciacao Acumulada            
       
       _aDepr := fCalcDepr(_aValores[(_ni-1),1], _aValores[(_ni-1),2],ATF06->N3_VORIG1,ATF06->N3_TXDEPR1)
       aadd(_aValores,_aDepr)
   
   Next

*--------------------------------------------------------------* 
*  Alterado por Allan Bonfim - 04/08/2010   				   *
*--------------------------------------------------------------*                  
   aadd(_aDados,{ATF06->N1_CBASE,;
                  ATF06->N1_ITEM,;
                  ATF06->N1_DESCRIC,;
                  ATF06->N3_CCONTAB,;                           
                  DTOC(STOD(ATF06->N3_DINDEPR)),;                  
                  ATF06->N3_VORIG1,;
                  ATF06->N3_TXDEPR1,;
                  ATF06->N3_VRDMES1,;
                  ATF06->N3_VRDACM1})   
*--------------------------------------------------------------*

   if MV_PAR01 = 2 // TRATAMENTO PARA GERACAO DA PLANILHA ANUALMENTE
   
      _aVal1 := {}  
      _nAnt  := ATF06->N3_VRDACM1 // Variavel auxiliar para identificar depreciacao no Ano

      for _nm:=1 to len(_avalores) // array _aValores - coluna 1 depreciacao no ano , coluna 2 depreciacao acumulada         
          if ascan(_aAux,_nm)<>0  // Verifica quais Linhas do Array representam o Ano           
             _AValores [_nm,1] := _aValores[_nm,2] - _nAnt   // Calculo do total de depreciacoes no Ano          
             aadd(_aval1,_avalores[_nm])
             _nAnt := _aValores[_nm,2]  // Guarda o ultimo acumulo considerado
          endif   
      next
            
      aadd(_ameses,_aval1)

   else
       aadd(_ameses,_avalores)      
   endif    

   ATF06->(dbskip())   
      
End

ATF06->(dbclosearea())

*---------------------------------------------------* 
*  Alterado por Jose Franc. - 19/01/2011   				   *
*---------------------------------------------------*

if Len( _aTotais) > 0
   _nLin := _nLin + 1 // Avanca a linha de impressao   
   @_nLin,_apos[5] PSAY "Total"
   @_nLin,_apos[6] PSAY _aTotais[1]  PICTURE  "@E 999,999,999,999.99"
   @_nLin,_apos[7] PSAY _aTotais[2]  PICTURE  "@E 999,999,999,999.99"
   @_nLin,_apos[8] PSAY _aTotais[3]  PICTURE  "@E 999,999,999,999.99"
   @_nLin,_apos[9] PSAY _aTotais[4]  PICTURE  "@E 999,999,999,999.99"   
Endif

SET DEVICE TO SCREEN

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(_wnrel)
Endif

MS_FLUSH()

If len(_aDados) > 0
	Processa( { || ProcExQ(_aDados,_aMeses,_cCabec,1) } )

Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑออฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออออปฑฑ
ฑฑบPrograma  ณMQueryATF บAutor  ณLuiz Cesar          บ Data ณ  07/07/09     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta query do Arquivo QDG/QDH - Documentos qualidade        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGenerico                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function MQueryATF()

Local _cQuery := " "
Local _cConta := MV_PAR05

If SELECT("ATF06") <> 0
	ATF06->(dbCloseArea())
EndIf
                                                                                                              
if MV_PAR04=1       // REAL
*--------------------------------------------------------------* 
*  Alterado por Allan Bonfim - 04/08/2010   				   *
*--------------------------------------------------------------*
   _cQuery := " SELECT N1_CBASE,N1_ITEM,N1_DESCRIC,N3_CCONTAB,N3_DINDEPR,N3_VORIG1,N3_TXDEPR1,N3_VRDMES1,N3_VRDACM1"
elseif MV_PAR04=2   // DOLAR
   _cQuery := " SELECT N1_CBASE,N1_ITEM,N1_DESCRIC,N3_CCONTAB,N3_DINDEPR,N3_VORIG2 N3_VORIG1,N3_TXDEPR2 N3_TXDEPR1,N3_VRDMES2 N3_VRDMES1,N3_VRDACM2 N3_VRDACM1"
*--------------------------------------------------------------*   

*---------------------------------------------------* 
*  Alterado por Jose Franc. - 14/09/2010   				   *
*---------------------------------------------------*
elseif MV_PAR04=3   // FISCAL MOEDA 5
   _cQuery := " SELECT N1_CBASE,N1_ITEM,N1_DESCRIC,N3_CCONTAB,N3_DINDEPR,N3_VORIG5 N3_VORIG1,N3_TXDEPR5 N3_TXDEPR1,N3_VRDMES5 N3_VRDMES1,N3_VRDACM5 N3_VRDACM1"
*--------------------------------------------------------------*   

endif
_cQuery += "   FROM "   +RETSQLNAME('SN1')+" N1, "+RETSQLNAME('SN3')+" N3 "
_cQuery += " WHERE N1_FILIAL='"+xFilial("SN1")+"'" 
_cQuery += "   AND N1.D_E_L_E_T_<>'*' "
_cQuery += "   AND N1_FILIAL=N3_FILIAL "
_cQuery += "   AND  N1_CBASE=N3_CBASE "
_cQuery += "   AND   N1_ITEM=N3_ITEM "
_cQuery += "   AND   N1_BAIXA='        ' "
_cQuery += "   AND   N1_CBASE NOT IN "+FormatIn(_cConta,",")+" "
// Luiz Cesar - 22/09/2009 - Nao considera baixa parcial
_cQuery += "   AND   N3_DTBAIXA='        ' "
_cQuery += "   AND N3.D_E_L_E_T_<>'*' "
_cQuery += " ORDER BY N1_FILIAL,N1_CBASE,N1_ITEM "

memowrite("ALUATF06.SQL",_cQuery)

_cQuery := ChangeQuery(_cQuery)
DbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQuery), "ATF06", .F.)                  

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑออฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออออปฑฑ
ฑฑบPrograma  ณMontCabMesบAutor  ณLuiz Cesar          บ Data ณ  07/07/09     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta Cabecalho com os meses para Projecao                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGenerico                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function MontCabMes()

Local _cQuery
Local _aSiglaMes
Local _ni
Local _cUltDepr,_cAno,_cMes,_cCabMes             

_dultdepr := GETMV("MV_ULTDEPR")

_cUltdepr := dtos(_dultdepr)

_aSiglaMes := {"JAN/","FEV/","MAR/","ABR/","MAI/","JUN/","JUL/","AGO/","SET/","OUT/","NOV/","DEZ/"}

_cAno := substr(_cUltDepr,1,4)
_cMes := substr(_cUltDepr,5,2)
    
_cCabMes := ""
_cCabMes:= "Depr Mes "+_aSiglaMes[val(_cMes)]+_cAno+_cmoeda +";"+"Depr Acum " +_aSiglaMes[val(_cMes)]+_cAno+_cmoeda +";"

For _ni := 1 to _nMeses

    _cMes := strzero(val(_cMes)+1,2,0)

    if _cMes = "13"
       _cMes := "01"
       _cAno := str(val(_cAno)+1,4,0)
    endif

   if _cmes="12"  .and. MV_PAR01=2 // Projecao Anual so monta valores do mes 12
      aadd(_aaux,_ni)
// Luiz Cesar - 23/09/2009 - Ajuste Projecao Anual
      _cCabMes+= "Depr Ano " +_cAno+_cmoeda  +";"+"Depr Acum " +_cAno+_cmoeda  +";"
   elseif MV_PAR01=1  // Projecao Mensal
      _cCabMes+= "Depr Mes " +_aSiglaMes[val(_cMes)]+_cAno+_cmoeda  +";"+"Depr Acum " +_aSiglaMes[val(_cMes)]+_cAno+_cmoeda  +";"
   endif
                                 

Next

Return(_cCabMes)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑออฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออออปฑฑ
ฑฑบPrograma  ณfCalcDepr บAutor  ณLuiz Cesar          บ Data ณ  07/07/09     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออออนฑฑ
ฑฑบDesc.     ณ Calcula Depreciacao prevista                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGenerico                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fCalcDepr(_nVrdmes,_nVrdacm,_nvOrig,_nTxdepr)

Local _nDprMes:=0
Local _nDprAno:=0

IF _nVorig >=0

   if (_nVrdacm+_nVrdmes)>=_nVorig                     
      _nDprMes := _nVOrig - _nVrdacm
   else
      _nDprMes := Round(_nVorig* ((_nTxdepr/100) / 12),2)           
   endif      
   
Else

   if (_nVrdacm+_nVrdmes)<=_nVorig                     
      _nDprMes := _nVOrig - _nVrdacm
   else
      _nDprMes := Round(_nVorig* ((_nTxdepr/100) / 12),2)           
   endif      
endif   

_nDprAno := _nVrdacm + _nDprMes

Return ({_nDprMes,_nDprAno})


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao    ณ    ProcExQณ Autor ณ Luiz Cesar           ณ Data ณ 21-07-2009 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณProcessa a exportacao da planilha de trabalho para o Excel.   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso                                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ProcExQ(_aDados,_aMeses,_cCabec,_nOpcao)

LOCAL _cDirDocs   := MsDocPath()

Local _cArquivo := alltrim(MV_PAR02)
Local _cPath		:= AllTrim(GetTempPath())

Local _cFileName := Alltrim(MV_PAR02)
Local _cDirPad	 := ""

Local _oExcelApp
Local _nHandle
Local _cCrLf 	:= Chr(13) + Chr(10)
Local _nX
Local _aCont
Local _nCabec

ProcRegua(Len(_aDados)+2)

_cArquivo := cGetFile(_cDirPad, "Selecione o diret๓rio para salvar o arquivo EXCEL...",,,,GETF_RETDIRECTORY+GETF_LOCALHARD+GETF_LOCALFLOPPY+GETF_NETWORKDRIVE)

_cArquivo += _cFileName

_nHandle := MsfCreate(_cArquivo+".CSV",0)

If _nHandle > 0
	
	// Grava o cabecalho do arquivo
	IncProc("Aguarde! Gerando arquivo de integra็ใo com Excel...") //
//	aEval(_aCabec, {|e, nX| fWrite(nHandle, e[1] + If(nX < Len(_aCabec), ";", "") ) } )

    fWrite(_nHandle,_cCabec)
	fWrite(_nHandle, _cCrLf ) // Pula linha
	
	For _nX := 1 to Len(_aDados)
		IncProc("Aguarde! Gerando arquivo de integra็ใo com Excel...") 

			fWrite(_nHandle, Transform(_aDados[_nX,1],"@!") + ";" )                           
			fWrite(_nHandle, Transform(_aDados[_nX,2],"@!") + ";" )                           
			fWrite(_nHandle, Transform(_aDados[_nX,3],"@!") + ";" )                           
			fWrite(_nHandle, Transform(_aDados[_nX,4],"@!") + ";" )                           
*--------------------------------------------------------------* 
*  Alterado por Allan Bonfim - 04/08/2010   				   *
*--------------------------------------------------------------*
			fWrite(_nHandle, Transform(_aDados[_nx,5],"@D") + ";" )
			fWrite(_nHandle, Transform(_aDados[_nx,6],"@E 999,999,999,999.99") + ";" )                           
			fWrite(_nHandle, Transform(_aDados[_nx,7],"@E 999,999,999,999.99") + ";" )                          
			fWrite(_nHandle, Transform(_aDados[_nx,8],"@E 999,999,999,999.99") + ";" )                           
			fWrite(_nHandle, Transform(_aDados[_nx,9],"@E 999,999,999,999.99") + ";" )                          
*--------------------------------------------------------------*
			
            _aAux := _aMeses[1] // verifica o numero de meses para calculo
               
            FOR _naux := 1 to Len(_aAux)                                

                fWrite(_nHandle, Transform(_aMeses[_nx,_naux,1],"@E 999,999,999,999.99") +";" )
                fWrite(_nHandle, Transform(_aMeses[_nx,_naux,2],"@E 999,999,999,999.99") +";" )
            Next

			fWrite(_nHandle, _cCrLf ) // Pula linha

	Next
*---------------------------------------------------* 
*  Alterado por Jose Franc. - 19/01/2011   				   *
*---------------------------------------------------*

	fWrite(_nHandle, _cCrLf ) // Pula linha
	fWrite(_nHandle, Transform('',"@!") + ";" )                           
	fWrite(_nHandle, Transform('',"@!") + ";" )                           
	fWrite(_nHandle, Transform('Total',"@!") + ";" )                           
	fWrite(_nHandle, Transform('',"@!") + ";" )                           
	fWrite(_nHandle, Transform('',"@!") + ";" )
	fWrite(_nHandle, '=SOMA(F2:F'+Strzero(Len(_aDados)+1,6)+')' + ";" )                           
	fWrite(_nHandle, '=SOMA(G2:G'+Strzero(Len(_aDados)+1,6)+')' + ";" )                           
	fWrite(_nHandle, '=SOMA(H2:H'+Strzero(Len(_aDados)+1,6)+')' + ";" )                           
	fWrite(_nHandle, '=SOMA(I2:I'+Strzero(Len(_aDados)+1,6)+')' + ";" )                           
    _cCar1 := ' '
    _cCar2 := 'J'
    FOR _nA := 1 to Len(_aAux)
        fWrite(_nHandle, '=SOMA('+_cCar1+_cCar2+'2:'+_cCar1+_cCar2+Strzero(Len(_aDados)+1,6)+')' +";" )
        _cCar2 := Soma1(_cCar2)
        IF _cCar2 > 'Z' .OR. _cCar2 < 'A'
           _cCar2 := 'A'
           _cCar1 := Soma1(_cCar1)
           IF _cCar1 < 'A' .or. _cCar1 > 'Z'
              _cCar1 := 'A'
           Endif
        Endif   
        fWrite(_nHandle, '=SOMA('+_cCar1+_cCar2+'2:'+_cCar1+_cCar2+Strzero(Len(_aDados)+1,6)+')' +";" )
        _cCar2 := Soma1(_cCar2)
        IF _cCar2 > 'Z'
           _cCar2 := 'A'
           _cCar1 := Soma1(_cCar1)
           IF _cCar1 < 'A' .or. _cCar1 > 'Z'
              _cCar1 := 'A'
           Endif
        Endif   
    Next _nA
	
*---------------------------------------------------*
	
	IncProc("Aguarde! Abrindo o arquivo...") //

	fClose(_nHandle)
	
    alert("Gerada Planilha em " + _cArquivo)

	If ! ApOleClient( 'MsExcel' )
		MsgAlert('Falha ao Abrir Excel') //
		Return
	EndIf
	
	_oExcelApp := MsExcel():New()
	_oExcelApp:WorkBooks:Open( _cArquivo+".CSV" ) // Abre uma planilha
	_oExcelApp:SetVisible(.T.)
Else
	MsgAlert( "Falha na cria็ใo do arquivo excel" ) //
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao    ณVerperg    ณ Autor ณ Luiz Cesar           ณ Data ณ 21-07-2009 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณMonta pergunta no SX1                                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso                                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

 Static Function VerPerg()

// cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng,cVar,cTipo ,nTamanho,nDecimal,nPresel,cGSC,cValid,cF3, cGrpSxg,cPyme,;
// cVar01,cDef01,cDefSpa1,cDefEng1,cCnt01,cDef02,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4, cDef05,cDefSpa5,cDefEng5
PutSx1(_cPerg,"01","Mensal ou Anual    ?","","","mv_ch1","N",01,0,0,"C","","   ","","","mv_par01","Mensal","","","","Anual","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"02","Nome Arquivo Excel ?","","","mv_ch2","C",20,0,0,"G","",""	,"",,"mv_par02","","","","","","","","","","","","","","","","",{"",""})
PutSX1(_cPerg,"03","Projecao           ?","","","mv_ch3","N",03,0,0,"G","",""	,"",,"mv_par03","","","","","","","","","","","","","","","","",{"",""})
PutSx1(_cPerg,"04","Moeda              ?","","","mv_ch4","N",01,0,0,"C","","   ","","","mv_par04","Real","","","","Dolar","","","Fiscal","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"05","Conta para Omitir  ?","","","mv_ch5","C",30,0,0,"G","",""	,"",,"mv_par05","","","162010112","","","","","","","","","","","","","",{"",""})

Return