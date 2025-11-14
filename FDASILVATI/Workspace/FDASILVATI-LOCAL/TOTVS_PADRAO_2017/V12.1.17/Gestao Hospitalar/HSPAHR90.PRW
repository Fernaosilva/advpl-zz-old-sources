#INCLUDE "hspahr90.ch"
#Include "protheus.ch"
#include "TopConn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHSPAHR90  บ Autor ณ Mario Arizono      บ Data ณ  28/05/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relat๓rio Prescri็ใo Padrใo                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function HSPAHR90()


/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 ณ Declaracao de Variaveis                                             ณ
 ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู */

Local cDesc1         := STR0001 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := STR0002 //"de acordo com os parametros informados pelo usuario."
Local cDesc3         := ""
Local cPict          := ""                    
Local titulo         := STR0003 //"Prescri็๕es Padr๕es"
Local nLin           := 80 
Local Cabec1         := ""
Local Cabec2         := ""
Local imprime        := .T.
Local aOrd 				   := {}   


Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 132
Private tamanho      := "G"
Private nomeprog     := "HSPAHR90" /* Coloque aqui o nome do programa para impressao no cabecalho */
Private nTipo        := 18
Private aReturn      := {STR0004 , 1, STR0005, 2, 2, 1, "", 1}  //"Administracao"###"Zebrado"
Private nLastKey     := 0
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "HSPAHR90" /* Coloque aqui o nome do arquivo usado para impressao em disco */
Private cPerg        := "HSPR90"
Private cString  := ""

Private cSeqPreIni := "", cSeqPreFim := "", cDescriIni := "", cDescriFim := "", cCrmIni := "", cCrmFim := "", cCidIni := "", cCidFim := "", ;
           nOrdImp := 0 , nSituaca   := 0

Private cCODIMP := ""
Private nMaxLin := 0 // quantidade maxima de linhas p/ impressao

/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ PARAMETROS                                                       ณ
  ณ MV_PAR01	Da Sequencia                                            ณ
  ณ MV_PAR02	Ate a Sequencia                                         ณ
  ณ MV_PAR03	Da Descricao                                            ณ
  ณ MV_PAR04	Ate a Descricao                                         ณ  
  ณ MV_PAR05	Do Crm                                                  ณ
  ณ MV_PAR06	Ate o Crm                                               ณ
  ณ MV_PAR07	Do CID                                                  ณ
  ณ MV_PAR08	Ate o CID                                               ณ     
  ณ MV_PAR09	Ordem de Impressao                                      ณ
  ณ MV_PAR10	Situacao                                                ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู */

If !Pergunte(cPerg,.T.)
	return
EndIf

cSeqPreIni := MV_PAR01
cSeqPreFim := MV_PAR02
cDescriIni := MV_PAR03
cDescriFim := MV_PAR04
cCrmIni    := MV_PAR05
cCrmFim    := MV_PAR06
cCidIni    := MV_PAR07
cCidFim    := MV_PAR08
nOrdImp    := MV_PAR09 
nSituaca   := MV_PAR10

nMaxLin := HS_MaxLin(cCODIMP)
nLin := nMaxLin * 2

wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)


RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ Mario Arizono      บ Data ณ  28/05/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local cSQL 	   := "" 
Local cCodSeq  := "", cTipItem := ""      
Local nTotPre  := 0

 cSQL := "SELECT GHT.GHT_SEQPRE GHT_SEQPRE, GHT.GHT_ATIPRE GHT_ATIPRE, GHT.GHT_NOMPRE GHT_NOMPRE, GHT.GHT_CODCRM GHT_CODCRM, GHT.GHT_CODCID GHT_CODCID, "
 cSQL += "GHU.GHU_TPITMP GHU_TPITMP, GHU.GHU_APRESE GHU_APRESE, "
 cSQL += "SRA.RA_NOME RA_NOME, GAS.GAS_PATOLO GAS_PATOLO, SX5.X5_DESCRI DESCRI, GHU.GHU_QTDMED, GNP.GNP_DESCUI, SB1.B1_DESC "         
 cSQL += " FROM " + RetSQLName("GHT") + " GHT "                                   
 cSQL += "JOIN " + RetSQLName("GHU") + " GHU ON GHU.GHU_SEQPRE = GHT.GHT_SEQPRE AND GHU.GHU_FILIAL = '" + xFilial("GHU") + "' AND GHU.D_E_L_E_T_ <> '*' " 
 cSQL += "LEFT JOIN " + RetSQLName("SB1") + " SB1 ON SB1.B1_COD = GHU.GHU_CDMEDI AND SB1.B1_FILIAL = '" + xFilial("SB1") + "' AND SB1.D_E_L_E_T_ <> '*' " 
 cSQL += "LEFT JOIN " + RetSQLName("GNP") + " GNP ON GNP.GNP_CODCUI = GHU.GHU_CDMEDI AND GNP.GNP_FILIAL = '" + xFilial("GNP") + "' AND GNP.D_E_L_E_T_ <> '*' "  
 cSQL += "LEFT JOIN " + RetSQLName("SRA") + " SRA ON SRA.RA_CODIGO  = GHT.GHT_CODCRM AND SRA.RA_FILIAL = '" + xFilial("SRA") + "'  AND SRA.D_E_L_E_T_ <> '*' "  
 cSQL += "AND SRA.RA_CODIGO IN (SELECT GBJ_CRM FROM " + RetSQLName("GBJ") + " GBJ WHERE GBJ_FILIAL = '" + xFilial("GBJ") + "'  AND GBJ.D_E_L_E_T_ <> '*' AND GBJ.GBJ_CRM  = GHT.GHT_CODCRM )" 
 cSQL += "LEFT JOIN " + RetSQLName("GAS") + " GAS ON GAS.GAS_CODIGO = GHT.GHT_CODCID  AND GAS.GAS_FILIAL = '" + xFilial("GAS") + "' AND GAS.D_E_L_E_T_ <> '*' "  
 cSQL += "LEFT JOIN " + RetSQLName("SX5")+ " SX5 ON SX5.X5_TABELA = 'TE'AND SX5.X5_CHAVE = GHU.GHU_CDMEDI AND SX5.X5_FILIAL = ' " + xFilial("SX5") + "' AND SX5.D_E_L_E_T_ <> '*' " 
 cSQL += " WHERE"
 cSQL += "     GHT.GHT_FILIAL = '" + xFilial("GHT") + "' AND GHT.D_E_L_E_T_ <> '*' "   
 
 IF !Empty(cSeqPreFim) //Filtra por Sequencia
  cSQL += " AND GHT.GHT_SEQPRE BETWEEN '" + cSeqPreIni  + "' AND '" +  cSeqPreFim + "' " 
 ElseIf !Empty(cSeqPreIni) //Filtra o CONVENIO
  cSQL += " AND GHT.GHT_SEQPRE = '" + cSeqPreIni  + "'"
 EndIf 
 
 IF !Empty(cDescriFim) //Filtra por descricao
  cSQL += " AND GHT.GHT_NOMPRE BETWEEN '" + cDescriIni  + "' AND '" +  cDescriFim + "' " 
 ElseIf !Empty(cDescriIni) //Filtra o CONVENIO
  cSQL += " AND GHT.GHT_NOMPRE = '" + cDescriIni  + "'"
 EndIf 
 
 IF !Empty(cCrmFim) //Filtra por CRM
  cSQL += " AND GHT.GHT_CODCRM BETWEEN '" + cCrmIni  + "' AND '" +  cCrmFim + "' " 
 ElseIf !Empty(cCrmIni) //Filtra o CONVENIO
  cSQL += " AND GHT.GHT_CODCRM = '" + cCrmIni  + "'"
 EndIf 
 
 IF !Empty(cCidFim) //Filtra por CID
  cSQL += " AND GHT.GHT_CODCID BETWEEN '" + cCidIni  + "' AND '" +  cCidFim + "' " 
 ElseIf !Empty(cCidIni) //Filtra o CONVENIO
  cSQL += " AND GHT.GHT_CODCID = '" + cCidIni  + "'"
 EndIf                           
 
 If nSituaca == 1
  cSQL += " AND GHT.GHT_ATIPRE = '1' "
 ElseIf nSituaca == 2
  cSQL += " AND GHT.GHT_ATIPRE = '0' "
 Endif   

 If nOrdImp == 1
  cSQL += " ORDER BY GHT_SEQPRE "
 ElseIf nOrdImp == 2
  cSQL += " ORDER BY GHT_NOMPRE, GHU_SEQPRE "
 ElseIf nOrdImp == 3
  cSQL += " ORDER BY GHT_CODCRM, GHU_SEQPRE "
 Else
  cSQL += " ORDER BY GHT_CODCID, GHU_SEQPRE "
 Endif 
 cSQL :=  ChangeQuery(cSQL)

 TCQUERY cSQL NEW ALIAS "QRY"
 DbSelectArea("QRY")
 DbGoTop()
                                
 If Eof()
  HS_MsgInf(STR0006, STR0007, STR0008)  //"Nenhum dado foi encontrado para a selecao efetuada!"###"Aten็ใo"###"Valida็ใo Relat. Prescri็ใo Padrใo."
 Endif

/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 ณ SETREGUA -> Indica quantos registros serao processados para a regua ณ
 ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู */

 SetRegua(100)

 While !EOF()

	 IncRegua()
   
   If lAbortPrint
      @nLin,00 PSAY STR0009 //"*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif
   
   If nLin > nMaxLin
/*              	    			   1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21
        		     	 0123456789.123456789.123456789.123456789.123456789.123456789.123456789.123456789.123456789.123456789.123456789.123456789.123456789.123456789.123456789.123456789.123456789.123456789.123456789.123456789.123456789.123456789 */
      Cabec1 := STR0010 //"Sequencia   Descricao                                  CRM Medico                                CID                                                                                Status"
      Cabec2 := STR0011 //"            Itens da Prescricao "
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 10
   Endif

   If cCodSeq <> QRY->GHT_SEQPRE  
    If !Empty(cCodSeq)
     nLin++
    Endif  
    @nLin,000 PSAY QRY->GHT_SEQPRE
    @nLin,012 PSAY SUBSTR(QRY->GHT_NOMPRE,1,40)
    @nLin,055 PSAY IIF(!Empty(QRY->GHT_CODCRM), ALLTRIM(QRY->GHT_CODCRM) + "-" + SUBSTR(QRY->RA_NOME, 1, 30), SPACE(37))
    @nLin,097 PSAY IIF(!Empty(QRY->GHT_CODCID), ALLTRIM(QRY->GHT_CODCID) + "-" + SUBSTR(QRY->GAS_PATOLO, 1, 70),SPACE(79))
    @nLin,180 PSAY IIF(QRY->GHT_ATIPRE == "1", STR0012, STR0013) //"Ativo"###"Suspenso"
    nLin +=2
    nTotPre++
   EndIf
    
   cCodSeq := QRY->GHT_SEQPRE
   
   cTipItem := IIF(QRY->GHU_TPITMP == "1", STR0014, IIF(QRY->GHU_TPITMP == "2", STR0015, IIF(QRY->GHU_TPITMP == "3", STR0016, STR0017))) //"Medicamento"###"Dieta"###"Cuidados"###"Excecao"
                                 
   @nLin,012 PSAY cTipItem 
   @nLin,032 PSAY QRY->GHU_APRESE
   @nLin,082 PSAY QRY->DESCRI
   @nLin,083 PSAY IIF(Empty(QRY->GHU_APRESE), "",QRY->B1_DESC)
   @nLin,083 PSAY QRY->GNP_DESCUI
   @nLin,140 PSAY QRY->GHU_QTDMED
   
   dbSkip() /* Avanca o ponteiro do registro no arquivo */  
  
   nLin ++
 EndDo
                                                                                        
 If Eof() 
  If nLin > nMaxLin
   Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   nLin := 10
  Endif
  nLin++ 
  @nLin,000 PSAY Replicate("-",220)
  nLin++
  @nLin,000 PSAY STR0018 + ALLTRIM(TRANSFORM(nTotPre, "@E 999999"))     //"Total Prescricoes Padroes..: "
 Endif


/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 ณ Finaliza a execucao do relatorio...                                 ณ
 ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู */

SET DEVICE TO SCREEN

/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 ณ Se impressao em disco, chama o gerenciador de impressao...          ณ                                           	
 ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู */

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()
DBCloseArea()

Return  

                  
 
