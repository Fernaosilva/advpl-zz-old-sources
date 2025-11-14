#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ALUFIN12  º Autor ³ Luis Alberto       º Data ³  18/12/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio titulos relacionado a aquisicao ativo            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ ALUFIN12()                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Estoque/custos                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±º          ³          ³                                                 º±±
±±º          ³          ³                                                 º±±
±±º          ³          ³                                                 º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUFIN12


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local _cDesc1         := "Este programa tem como objetivo imprimir relatorio "
Local _cDesc2         := "de acordo com os parametros informados pelo usuario."
Local _cDesc3         := "Titulos Ativo Imobibizado"
Local _cPict          := ""
Local _titulo       := "Titulos Ativo Imobibizado"
Local _nLin         := 80
Local _Cabec1       := "" 
Local _Cabec2       := ""     
Local _imprime      := .T.
Local _aOrd := {}
Local _cQuery

Private _apos        := {}

//                      0        10        20        30        40        50        60        70        80        90       100       110       120       130        14        15        16        17        18        19        20        21        22
//                      01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
_Cabec1             := "Documento Prefixo Parcela Fornecedor Loja Nome                 Emissao  Vencto   Baixa             Valor         Saldo"
//                      999999        xxx       x     999999   99 xxxxxxxxxxxxxxxxxxxx 99/99/99 99/99/99 99/99/99 999.999.999,99 999.999.999,99
_apos              :={ 0,            14,       24,       30,  39,42,                  63,      72,      81,      90,           105 }
//                     1              2          3         4    5  6                    7       8         9       10             11


// Variaveis reservadas do Protheus
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite           := 230
Private tamanho          := "G"
Private nomeprog         := "ALUFIN12" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo            := 18
Private aReturn          := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}

Private m_pag      := 01
Private wnrel      := "ALUFIN12" // Coloque aqui o nome do arquivo usado para impressao em disco            

Private _cPerg       := "FIN012"
Private _nLastKey        := 0
Private _cString := "SE2"   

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

//SELECT DISTINCT CP.E2_FILIAL FILIAL,CP.E2_NUM DOCUMENTO, CP.E2_PREFIXO PREFIXO ,CP.E2_PARCELA PARCELA ,CP.E2_FORNECE FORNECEDOR,CP.E2_NOMFOR NOME, CP.E2_LOJA LOJA, CP.E2_VALOR VALOR,CP.E2_EMISSAO EMISSAO ,CP.E2_VENCREA VENCTO,CP.E2_MOVIMEN BAIXA, CP.E2_SALDO SALDO
//                --NOTA.D1_EMISSAO EMISSAO_PEDIDO, NOTA.D1_EMISSAO EMISSAO_NOTA, NOTA.D1_DTDIGIT DATA_DIGITADA
//FROM aluminio.SE2010 CP, aluminio.SD1010 NOTA
//WHERE CP.D_E_L_E_T_<>'*' AND SubStr(NOTA.D1_CONTA,1,3)='162'
//      AND NOTA.D1_DOC=CP.E2_NUM AND NOTA.D1_SERIE= CP.E2_PREFIXO AND NOTA.D1_FORNECE = CP.E2_FORNECE AND NOTA.D1_LOJA = CP.E2_LOJA
//      AND NOTA.D1_FILIAL=CP.E2_FILIAL AND CP.D_E_L_E_T_<>'*'
//      --AND CP.E2_EMISSAO  BETWEEN '20071212' AND '20071212'
//ORDER BY CP.E2_FILIAL,CP.E2_EMISSAO, CP.E2_FORNECE,CP.E2_LOJA

_cQuery := "SELECT DISTINCT E2_NUM,E2_PREFIXO,E2_PARCELA,E2_FORNECE,E2_LOJA, "+_cEol 
_cQuery += "                E2_NOMFOR,E2_VALOR,E2_EMISSAO,E2_VENCREA,E2_MOVIMEN,E2_SALDO" + _cEol 

_cQuery += "FROM "+RetSqlName('SE2')+" E2, "  + _cEol 
_cQuery += "     "+RetSqlName('SD1')+" D1 "  + _cEol 
_cQuery += "     WHERE E2.E2_FILIAL='"+xfilial("SE2")+"'" + _cEol 
_cQuery += "     AND E2.D_E_L_E_T_<>'*'  " + _cEol 
_cQuery += "     AND SUBSTR(D1.D1_CONTA,1,3)='162' " + _cEol 
_cQuery += "     AND D1.D1_DOC= E2.E2_NUM " + _cEol 
_cQuery += "     AND D1.D1_SERIE= E2.E2_PREFIXO " + _cEol 
_cQuery += "     AND D1.D1_FORNECE= E2.E2_FORNECE " + _cEol 
_cQuery += "     AND D1.D1_LOJA= E2.E2_LOJA " + _cEol 
_cQuery += "     AND D1.D1_DOC= E2.E2_NUM " + _cEol 
_cQuery += "     AND D1.D1_FILIAL= E2.E2_FILIAL " + _cEol 
_cQuery += "     AND E2.E2_EMISSAO BETWEEN '" + Dtos(mv_par01) + "' AND '" + Dtos(mv_par02)+" '" +  _cEol 
_cQuery += "     ORDER BY E2.E2_EMISSAO,E2.E2_FORNECE,E2.E2_LOJA, E2.E2_PREFIXO,E2.E2_NUM, E2.E2_PARCELA " +  _cEol 


_cQuery := ChangeQuery(_cQuery)

MEMOWRITE("query.sql", _cQuery)

//DbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQuery), "TRBSLD", .F.)                  

	cQry   := "TRBSLD"
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),cQry,.T.,.F.)
	TcSetField(cQry,"E2_EMISSAO","D")
	TcSetField(cQry,"E2_VENCREA","D")
	TcSetField(cQry,"E2_MOVIMEN","D")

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
                                                     
   
    @_nLin,_apos[1] PSAY TRBSLD->E2_NUM
    @_nLin,_apos[2] PSAY TRBSLD->E2_PREFIXO
    @_nLin,_apos[3] PSAY TRBSLD->E2_PARCELA
    @_nLin,_apos[4] PSAY TRBSLD->E2_FORNECE
    @_nLin,_apos[5] PSAY TRBSLD->E2_LOJA
    @_nLin,_apos[6] PSAY TRBSLD->E2_NOMFOR
    @_nLin,_apos[7] PSAY TRBSLD->E2_EMISSAO
    @_nLin,_apos[8] PSAY TRBSLD->E2_VENCREA
    @_nLin,_apos[9] PSAY TRBSLD->E2_MOVIMEN
    @_nLin,_apos[10] PSAY TRBSLD->E2_VALOR   Picture "@E 999,999,999.999"
    @_nLin,_apos[11] PSAY TRBSLD->E2_SALDO   Picture "@E 999,999,999.999"

     _nLin := _nLin + 1 // Avanca a linha de impressao

   TRBSLD->(dbSkip()) // Avanca o ponteiro do registro no arquivo
EndDo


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
PutSx1(_cPerg,"01","Emissao de   ?  ","","","mv_ch1","D",08,0,0,"G","","   ","","","mv_par01","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"02","Emissao ate?    ","","","mv_ch2","D",08,0,0,"G","","   ","","","MV_PAR02","","","","","","","","","","","","","","","","",{"",""},{},{})	
Return (lRet)

