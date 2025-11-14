#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CRWEST03  º Autor ³ Luiz Cesar Silva   º Data ³  22/06/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio comparativo dos Saldos do SB2,SBF,CB0            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ CRWEST03()                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Estoque/custos                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marion         ³24/07/07³ Projeto CEMA                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto        ³19/10/07³ Inclusao de parametros para tratar o produto ³±±
±±³               ³        ³ e a localizacao .                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³15/04/09³ Acrescimo de filtro para endereco na 2a query³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³08/08/11³ Imprime ruas que compoem o saldo do endereco ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³16/09/11³ Em alguns casos o produto era impressos duas ³±±
±±³               ³        ³ pois na query TRBSLD a mesma nao igualava a  ³±±
±±³               ³        ³ filial entre as tabelas envolvidas (SB1/SB2) ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function CRWEST03


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local _cDesc1         := "Este programa tem como objetivo imprimir relatorio "
Local _cDesc2         := "de acordo com os parametros informados pelo usuario."
Local _cDesc3         := "Comparativo de Saldos"
Local _cPict          := ""
Local _titulo       := "Comparativo de Saldos"
Local _nLin         := 80
Local _Cabec1       := "" 
Local _Cabec2       := ""     
Local _imprime      := .T.
Local _aOrd := {}
Local _cQuery

Private _apos        := {}

//                     0        10        20        30        40        50        60        70        80        90       100       110       120       130        14        15        16        17        18        19        20        21        22
//                     01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
_Cabec1             := "Produto             Saldo_Atual  Saldo_Coletor     Saldo_Ruas      Diferenca"
//                     9999999999999999  9,999,999,999  9,999,999,999  9,999,999,999  9,999,999,999
_apos              :={ 0,                18,            33,            48,            63 }
//                     1                  2              3             4              5


// Variaveis reservadas do Protheus
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite           := 80
Private tamanho          := "P"
Private nomeprog         := "CRWEST03" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo            := 18
Private aReturn          := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}

Private m_pag      := 01
Private wnrel      := "CRWEST03" // Coloque aqui o nome do arquivo usado para impressao em disco            

Private _cPerg       := "CRWE03"
Private _nLastKey        := 0
Private _cString := "SB1"                                                                             

AJUSTASX1()
pergunte(_cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(_cString,NomeProg,_cPerg,@_titulo,_cDesc1,_cDesc2,_cDesc3,.T.,_aOrd,.T.,Tamanho,,.T.)

If _nLastKey == 27
	Return
Endif

SetDefault(aReturn,_cString)

If _nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

_cQuery := ""
_cEol := CHR(13)+CHR(10)

If ( Select ( "TRBSLD" ) <> 0 )
	dbSelectArea ("TRBSLD")
	dbCloseArea ()
Endif

_cQuery := "SELECT B2.B2_COD COD,B2.B2_QATU SLDATU,(SELECT Sum(B0.CB0_QTDE) FROM "+RetSqlName('CB0')+" B0 "  + _cEol 
_cQuery += "                                                               WHERE B0.CB0_FILIAL='"+xfilial("CB0")+"'" + _cEol 
_cQuery += "                                                                 AND B0.CB0_LOCAL='01' " + _cEol 
_cQuery += "                                                                 AND B0.CB0_CODPRO=B2.B2_COD " + _cEol 
_cQuery += "                                                                 AND B0.CB0_NFSAI=' ' " + _cEol 
_cQuery += "                                                                 AND B0.CB0_LOCALI BETWEEN '"+mv_par04+ "' AND '" + mv_par05 + "' " + _cEol 
_cQuery += "                                                                 AND B0.D_E_L_E_T_<>'*'  ) SLDETIQ, " + _cEol 
_cQuery += "                                       (SELECT Sum(BF.BF_QUANT) FROM "+RetSqlName('SBF')+" BF "+_cEol
_cQuery += "                                                               WHERE BF.BF_FILIAL='"+xfilial('SBF')+"' " + _cEol 
_cQuery += "                                                                 AND BF.BF_LOCAL='01' " + _cEol 
_cQuery += "                                                                 AND BF.BF_PRODUTO=B2.B2_COD " + _cEol 
_cQuery += "                                                                 AND BF.BF_LOCALIZ BETWEEN '"+mv_par04+ "' AND '" + mv_par05 + "' " + _cEol 
_cQuery += "                                                                 AND BF.D_E_L_E_T_<>'*'  ) SLDRUAS " + _cEol 
_cQuery += "  FROM "+RetSqlName('SB2')+" B2,"+RetSqlName('SB1')+" B1 " + _cEol 
_cQuery += " WHERE B2_FILIAL='" + xfilial("SB2") + "'" + _cEol 
_cQuery += "   AND B2_LOCAL='01' " + _cEol 
_cQuery += "   AND B2.B2_COD=B1.B1_COD " + _cEol 
_cQuery += "   AND B2.B2_FILIAL=B1.B1_FILIAL " + _cEol //Felipe - 16/09/11 - Iguala a filial entre SB1 e SB2
_cQuery += "   AND B1.B1_LOCALIZ='S' " + _cEol 
_cQuery += "   AND B2.B2_COD BETWEEN '"+mv_par02+ "' AND '" + mv_par03 + "' "+ _cEol 
_cQuery += "   AND B2_QATU <> 0 " + _cEol 
_cQuery += "   AND B2.D_E_L_E_T_<>'*' " + _cEol 
_cQuery := ChangeQuery(_cQuery)
MemoWrite("\SYSTEM\QUERY\CRWEST03a.SQL",_cQuery)
DbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQuery), "TRBSLD", .F.)


if MV_PAR01=1
   _cQuery := ""
   _cEol := CHR(13)+CHR(10)

   If ( Select ( "TRBRUAS" ) <> 0 )
	  dbSelectArea ("TRBRUAS")
      dbCloseArea ()
   Endif                                                  

// Luiz Cesar - 15/04/2009 - Acrescimo do filtro por localizacao
   
   _cQuery := "SELECT BF.BF_PRODUTO,BF.BF_LOCALIZ,BF.BF_QUANT,(SELECT Sum(B0.CB0_QTDE) FROM "+RetSqlName('CB0')+" B0 " + _cEol 
   _cQuery += "                                                                       WHERE B0.CB0_FILIAL='"+XFilial('CB0')+"'"+ _cEol
   _cQuery += "                                                                         AND B0.CB0_LOCAL='01'" + _cEol 
   _cQuery += "                                                                         AND B0.CB0_CODPRO=BF.BF_PRODUTO" + _cEol 
   _cQuery += "                                                                         AND B0.CB0_LOCALI=BF.BF_LOCALIZ" + _cEol 
   _cQuery += "                                                                         AND B0.CB0_NFSAI=' '" + _cEol 
   _cQuery += "                                                                         AND B0.D_E_L_E_T_<>'*'  ) QTDE" + _cEol 
   _cQuery += "                                       FROM "+RetSqlName('SBF')+" BF " + _cEol 
   _cQuery += "                                      WHERE BF.BF_FILIAL='" + xfilial("SBF")+ "'" + _cEol 
   _cQuery += "                                        AND BF.BF_PRODUTO BETWEEN '"+mv_par02+ "' AND '" + mv_par03 + "' "+ _cEol 
   _cQuery += "                                        AND BF.BF_LOCALIZ BETWEEN '"+mv_par04+ "' AND '" + mv_par05 + "' " + _cEol 
   _cQuery += "                                        AND BF.BF_LOCAL='01'" + _cEol 
   _cQuery += "                                        AND BF.D_E_L_E_T_<>'*'" + _cEol 
   _cQuery := ChangeQuery(_cQuery)
   MemoWrite("\SYSTEM\QUERY\CRWEST03b.SQL",_cQuery)   
   DbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQuery), "TRBRUAS", .F.)                  
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RunReport(_Cabec1,_Cabec2,_titulo,_nLin) },_titulo)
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

Static Function RunReport(_Cabec1,_Cabec2,_titulo,_nLin)

Local nOrdem

dbSelectArea("TRBSLD")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetRegua(RecCount())
dbGoTop()
While !TRBSLD->(EOF())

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
      Cabec(_titulo,_Cabec1,_Cabec2,NomeProg,Tamanho,nTipo)
      _nLin := 8
   Endif
                                                     
   // Calcula se ha alguma diferenca
   _ndif := 0
   _ndif := TRBSLD->SLDATU - TRBSLD->SLDETIQ
   _ndif := if(_ndif=0,TRBSLD->SLDATU - TRBSLD->SLDRUAS,_ndif)
   
   If _ndif <> 0 // _imprime apenas se houve diferenca
      @_nLin,_apos[1] PSAY TRBSLD->COD 
      @_nLin,_apos[2] PSAY TRBSLD->SLDATU  Picture "@E 9,999,999.999"
      @_nLin,_apos[3] PSAY TRBSLD->SLDETIQ Picture "@E 9,999,999.999"
      @_nLin,_apos[4] PSAY TRBSLD->SLDRUAS Picture "@E 9,999,999.999"
      @_nLin,_apos[5] PSAY _ndif           Picture "@E 9,999,999.999"

      _nLin := _nLin + 1 // Avanca a linha de impressao
      
      // Felipe em 08/08/2011 - Imprime as ruas que compoem o saldo
      If MV_PAR06 = 2
         dbSelectArea("SBF")
         dbSetOrder(2)
         If dbSeek( xFilial("SBF") + TRBSLD->COD + "01" )
            While SBF->(!Eof()) .AND. SBF->BF_FILIAL + SBF->BF_PRODUTO + SBF->BF_LOCAL == xFilial("SBF") + TRBSLD->COD + "01"
               If SBF->BF_LOCALIZ >= MV_PAR04 .AND. SBF->BF_LOCALIZ <= MV_PAR05
                  If _nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
      	             Cabec(_titulo,_Cabec1,_Cabec2,NomeProg,Tamanho,nTipo)
	     	         _nLin := 8
                  Endif
			      @_nLin,_apos[1] PSAY " -> Rua: " + Alltrim(SBF->BF_LOCALIZ)                  
   	              @_nLin,_apos[4] PSAY SBF->BF_QUANT Picture "@E 9,999,999.999"
                  _nLin := _nLin + 1 // Avanca a linha de impressao
               EndIf
               SBF->(dbSkip())
            End
         EndIf
      EndIf
      
   EndIf   

   dbSelectArea("TRBSLD")
   TRBSLD->(dbSkip()) // Avanca o ponteiro do registro no arquivo
   
EndDo

// SEQUENCIA PARA IMPRESSAO DE DIFERENCAS DAS RUAS (ENDERECOS)

IF MV_PAR01=1
   // MONTAGEM DO NOVO LAY-OUT
   //                     0        10        20        30        40        50        60        70        80        90       100       110       120       130        14        15        16        17        18        19        20        21        22
   //                     01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
   _Cabec1             := "Produto           Ruas     Saldo_Ruas  Saldo_Coletor      Diferenca"
   //                     9999999999999999  9999  9,999,999,999  9,999,999,999  9,999,999,999
   _apos              :={ 0,                18,   24,            39,            54 }
  //                      1                 2     3              4              5

   _titulo:="Comparativo de Saldos por Enderecos"
   dbSelectArea("TRBRUAS")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   SetRegua(RecCount())
   dbGoTop()
   _nLin := 70
   While !TRBRUAS->(EOF())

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
         Cabec(_titulo,_Cabec1,_Cabec2,NomeProg,Tamanho,nTipo)
         _nLin := 8
      Endif
                                                     
   // Calcula se ha alguma diferenca
      _ndif := 0
      _ndif := TRBRUAS->BF_QUANT - TRBRUAS->QTDE
   
      if _ndif <> 0 // _imprime apenas se houve diferenca
         @_nLin,_apos[1] PSAY TRBRUAS->BF_PRODUTO 
         @_nLin,_apos[2] PSAY Alltrim(TRBRUAS->BF_LOCALIZ)
         @_nLin,_apos[3] PSAY TRBRUAS->BF_QUANT Picture "@E 9,999,999.999"
         @_nLin,_apos[4] PSAY TRBRUAS->QTDE     Picture "@E 9,999,999.999"
         @_nLin,_apos[5] PSAY _ndif             Picture "@E 9,999,999.999"

         _nLin := _nLin + 1 // Avanca a linha de impressao
      endif   

      TRBRUAS->(dbSkip()) // Avanca o ponteiro do registro no arquivo
   EndDo

Endif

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
   OurSpool(wnrel)
Endif

MS_FLUSH()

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
Static Function AjustaSX1 ()

Local	lRet		:=	.T.
Local	aHelpPor	:=	{}
Local	aHelpEng	:=	{}
Local	aHelpSpa	:=	{}
//
PutSx1(_cPerg,"01","Verifica Ruas?  ","","","mv_ch1","N",01,0,0,"C","","   ","","","mv_par01","Sim","","","","Nao","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"02","Produto de ?    ","","","mv_ch2","C",15,0,0,"G","","SB1","","","MV_PAR02","","","","","","","","","","","","","","","","",{"",""},{},{})	
PutSx1(_cPerg,"03","Produto ate ?   ","","","mv_ch3","C",15,0,0,"G","","SB1","","","MV_PAR03","","","","","","","","","","","","","","","","",{"",""},{},{})	
PutSx1(_cPerg,"04","Endereco de?    ","","","mv_ch4","C",15,0,0,"G","","   ","","","MV_PAR04","","","","","","","","","","","","","","","","",{"",""},{},{})	
PutSx1(_cPerg,"05","Endereco ate?   ","","","mv_ch5","C",15,0,0,"G","","   ","","","MV_PAR05","","","","","","","","","","","","","","","","",{"",""},{},{})	
PutSx1(_cPerg,"06","Mostra Endereços?","","","mv_ch6","N",01,0,0,"C","","   ","","","mv_par06","Nao","","","","Sim","","","","","","","","","","","",{"",""},{},{})
Return (lRet)

