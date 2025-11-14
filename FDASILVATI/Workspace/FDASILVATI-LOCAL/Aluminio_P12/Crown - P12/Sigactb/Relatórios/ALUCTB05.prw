#INCLUDE "rwmake.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ALUCTB05  º Autor ³ Alberto            º Data ³  12/06/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio de alteracoes na contabilizacao                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³25/06/07³Alteracao no posicionamento do comando           ³±±
±±³            ³        ³dbclosearea("TBR4")                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³05/10/07³Alteracao no tratamento do campo CT2_VALOR       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³12/12/07³Nao considerar lote da folha qdo for inclusao    ³±±
±±³Alberto     ³12/12/07³Gravar cabecalho relatorio na planilha excel     ³±±
±±³Alberto     ³12/12/07³Alteracao no filtro da conta credito,conta debito³±±
±±³            ³        ³centro custo debito,centro custo credito.        ³±±
±±³Alberto     ³19/12/07³Impressao dos campos CT2_EMPORI e CT2_FILORI     ³±±
±±³Cristiane   ³04/11/09³Alteracao conforme feito no plastico(180281)     ³±±
±±³Fernando    ³24/03/10³Nao considerar origem CTBE102 como manual        ³±±
±±³Cristiane   ³02/03/10³total-linhas impressas por tipo de movimentacao  ³±±
±±³            ³        ³chamado(191677)                                  ³±±
±±³Alberto     ³27/04/10³Revisao geral para adequar as alteracoes ja      ³±±
±±³            ³        ³efetuadas no plastico.                           ³±±
±±³J.Francisco ³13/05/10³Alteracao no criterio de Inclusao automatica     ³±±
±±³            ³        ³O controle passa a ser pelo campo CT2_MANUAL = 2 ³±±
±±³            ³        ³campo atualizado pelo ponto de entrada CTBGRV    ³±±
±±³Alberto     ³17/05/10³Nao considerar complemento de historico nos      ³±±
±±³            ³        ³lancamentos incluidos.Considerar apenas moeda 1  ³±±
±±³            ³        ³nos lancamentos alterados.                       ³±±
±±³J.Francisco ³17/05/10³Foi incluido dois parametros para contemplar     ³±±
±±³            ³        ³ a moeda                                         ³±±
±±³J.Francisco ³28/05/10³Foi alterado para desprezar registro gerados     ³±±
±±³            ³        ³por rateio CTK_TABORI = 'SD3' na op alteracao    ³±±
±±³Ricardo Lima³24/01/11³Formatacao no campo valor que vai para o Excel.  ³±±
±±³            ³        ³Chamado: 211841                                  ³±±  
±±³Allan Bonfim³25/01/11³Correção na impressão da moeda 2 - Chamado 211841³±±
±±³Fernando    ³04/02/13*Correção do nome do usuário com alteracao da roti³±±
±±³            ³        *na EMBARALHA para P11 - Chamado 261521           ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function ALUCTB05

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local _cDesc1         := "Este programa tem como objetivo imprimir relatorio "
Local _cDesc2         := "de acordo com os parametros informados pelo usuario."
Local _cDesc3         := "Relatorio de alteracoes na contabilizacao"
Local _ctitulo       := "Relatorio de alteracoes na contabilizacao"
Local _nLin         := 80
Local _cCabec1       := "Data     Lote   Sub Docum  Lin      Campo    Conteudo                                  Conteudo                              Empresa Usuário         Data     Usuário         Data      "
Local _cCabec2       := "               Lote              Alterado    Anterior                                  Atual                                 Origem  Inclusão        Inclusao Alteração       Alteração "
//                     99/99/99 999999 999 999999 999 xxxxxxxxxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx 99/99   xxxxxxxxxxxxxxx 99/99/99 xxxxxxxxxxxxxxx 99/99/99  
//                     0        10        20        30        40        50        60        70        80        90       100       110       120       130        14        15        16        17        18        19        20        21        22
//                     01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890

Local _aOrd := {}
Private lAbortPrint:= .F.
Private limite     := 220
Private tamanho    := "G"
Private nomeprog   := "ALUCTB05" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo      := 18
Private aReturn    := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey  := 0
Private _cPerg     := "ACTB05"
Private m_pag      := 01
Private wnrel      := "ALUCTB05" // Coloque aqui o nome do arquivo usado para impressao em disco
Private _cString := "CT2"
Private _aDados    := {}
Private _aDados2   := {}
Private _aDados3   := {}
Private _aStru     := {}
Private _aStru2    := {}
Private _aStru3    := {}

Private _lCTKLGI  := .T. // Identifica se foi criado o campo CTK_USERGI.

If Alltrim(SM0->M0_CODIGO) $ "12/15/20/25/26"  //Empresas consolidadas ainda nao tem o campo CTK_
	_lCTKLGI  := .F.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01		    // Data de            ?                  ³
//³ mv_par02            // Data ate           ?                  ³
//³ mv_par03		    // Lote  de           ?                  ³
//³ mv_par04            // Lote ate           ?                  ³
//³ mv_par05            // Documento de       ?                  ³
//³ mv_par06            // Documento ate      ?                  ³
//³ mv_par07            // Conta  de          ?                  ³
//³ mv_par08            // Conta ate          ?                  ³
//³ mv_par09            // Centro Custo de    ?                  ³
//³ mv_par10            // Centro Custo ate   ?                  ³
//³ mv_par11            // Tipo relatorio     ?                  ³
//³ mv_par12            // Gera planilha Excel?                  ³
//³ mv_par13		// Filial  de         ?                  ³
//³ mv_par14            // Filial ate         ?                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AJUSTASX1()
pergunte(_cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(_cString,NomeProg,_cPerg,@_ctitulo,_cDesc1,_cDesc2,_cDesc3,.T.,_aOrd,.T.,tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,_cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RunReport(_cCabec1,_cCabec2,_cTitulo,_nLin) },_cTitulo)

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  04/06/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(_cCabec1,_cCabec2,_cTitulo,_nLin)

Local nOrdem

dbSelectArea("CT2")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem da Query - para o arquivo SD3                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SX2")
dbSeek("CTK")
cArqCTK := AllTrim(SX2->X2_ARQUIVO)
dbSeek("CT2")
cArqCT2 := AllTrim(SX2->X2_ARQUIVO)

cFilCTK  := xFilial("CTK")
cFilCT2  := xFilial("CT2")

dbSelectArea("CTK")

//Query compara diferenca entre os campos Debito,Credito,C.CustoCred.,C.Custo Deb. e Historico
If mv_par11 == 1 .or. mv_par11 == 4  // Imprime somente o relatorio com alteracoes ou todos
//	cQuery := "SELECT CTK_FILIAL,CTK_SEQUEN,CTK_DC,CTK_DEBITO,CTK_CREDIT,CTK_HIST,CTK_CCD,CTK_CCC,CTK_RECDES,CTK_VLR01,CT2_FILIAL,CT2_SEQUEN,CT2_DC,CT2_DEBITO,CT2_CREDIT,CT2_HIST,CT2_CCD,CT2_CCC,CT2_LOTE,CT2_SBLOTE,CT2_DOC,CT2_LINHA,CT2_USERGA,CT2_USERGI,CT2_DATA,CT2_VALOR,CT2_EMPORI,CT2_FILORI FROM "+cArqCTK+","+cArqCT2
    cQuery := "SELECT CTK_FILIAL,CTK_SEQUEN,CTK_DC,CTK_DEBITO,CTK_CREDIT,CTK_HIST,CTK_CCD,CTK_CCC,CTK_RECDES,CTK_VLR01,CTK_LP,CTK_LPSEQ,CT2_FILIAL,CT2_SEQUEN,CT2_DC,CT2_DEBITO,CT2_CREDIT,CT2_HIST,CT2_CCD,CT2_CCC,CT2_LOTE,CT2_SBLOTE,CT2_DOC,CT2_LINHA,CT2_USERGA,CT2_USERGI,CT2_DATA,CT2_VALOR,CT2_EMPORI,CT2_FILORI FROM "+cArqCTK+","+cArqCT2

      *---------------------*
      *Cristiane - 04/11/09 *
      *---------------------*
//	cQuery += " WHERE CTK_FILIAL = '"+cFilCTK+"'"
//	cQuery += " AND CT2_FILIAL = '"+cFilCT2+"'"
	cQuery += " WHERE CTK_FILIAL BETWEEN '"+MV_PAR13+"' AND '"+MV_PAR14+"' "
	cQuery += " AND CT2_FILIAL BETWEEN '"+MV_PAR13+"' AND '"+MV_PAR14+"' "
	cQuery += " AND CTK_FILIAL = CT2_FILIAL "
    *---------------------*
      *---------------------*
      *J.Francisco - 28/05/10 *
      *---------------------*
    cQuery += " AND CTK_TABORI <> 'SD3' " 
    *---------------------*
	cQuery += " AND CTK_SEQUEN = CT2_SEQUEN "
	cQuery += " AND CTK_RECDES <> ' ' "
	cQuery += " AND CTK_RECDES = "+cArqCT2+".R_E_C_N_O_"
	cQuery += " AND ((CTK_DEBITO <> CT2_DEBITO) "
	cQuery += "   OR (CTK_CREDIT <> CT2_CREDIT) "
	cQuery += "   OR (CTK_CCD    <> CT2_CCD) "
	cQuery += "   OR (CTK_CCC    <> CT2_CCC) "
	cQuery += "   OR (CTK_HIST   <> CT2_HIST)) "
	cQuery += " AND CT2_DATA >= '"+DTOS(MV_PAR01)+"'"
	cQuery += " AND CT2_DATA <= '"+DTOS(MV_PAR02)+"'"
	cQuery += " AND CT2_LOTE >= '"+MV_PAR03+"'"
	cQuery += " AND CT2_LOTE <= '"+MV_PAR04+"'"
	cQuery += " AND CT2_DOC  >= '"+MV_PAR05+"'"
	cQuery += " AND CT2_DOC  <= '"+MV_PAR06+"'"
	cQuery += " AND ((CT2_DEBITO >= '"+MV_PAR07+"'"
	cQuery += " AND CT2_DEBITO <= '"+MV_PAR08+"')"
	cQuery += " OR (CT2_CREDIT >= '"+MV_PAR07+"'"
	cQuery += " AND CT2_CREDIT <= '"+MV_PAR08+"'))"
	cQuery += " AND ((CT2_CCD >= '"+MV_PAR09+"'"
	cQuery += " AND CT2_CCD <= '"+MV_PAR10+"')"
	cQuery += " OR (CT2_CCC >= '"+MV_PAR09+"'"
	cQuery += " AND CT2_CCC <= '"+MV_PAR10+"'))"
	cQuery += " AND "+cArqCT2+".D_E_L_E_T_ = ' '"
	cQuery += " AND "+cArqCTK+".D_E_L_E_T_ = ' '"
	*-----------------------
	* J.Francisco 17/05/10
	*-----------------------
	if MV_PAR15 == 1 
	   cQuery += " AND CT2_MOEDLC = '"+MV_PAR16+"' "  //Alberto - 17/05/10 - Considerar apenas moeda 1 
	   // J.Francisco 17/05/10 - Contemplar o uso da Moeda por parametro 
	*-----------------------*
	* Allan Bonfim 25/01/11    *
	*-----------------------*	   
   	  cQuery += " AND CT2_VALOR <> 0 "
   	*-----------------------* 
    Endif
	*-----------------------
	cQuery += " ORDER BY CTK_SEQUEN "
	
	cQry   := "TRB4"
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQry,.T.,.F.)
	TcSetField(cQry,"CT2_DATA","D")
	TcSetField(cQry,"CTK_DATA","D")
	
	cQuery := ChangeQuery(cQuery)
	*-----------------------*
	* Allan Bonfim 25/01/11    *
	*-----------------------*
	MEMOWRITE("ALUCTB05_1.sql", cQuery)
	*-----------------------*	
	
	//Query por valor. Aglutina os lancamentos no CTK para comparar o valor
//	cQuery := "SELECT CTK_FILIAL,CTK_SEQUEN,CTK_RECDES,CT2_FILIAL,CT2_SEQUEN,CT2_DC,CT2_DEBITO,CT2_CREDIT,CT2_HIST,CT2_VALOR,CT2_CCD,CT2_CCC,CT2_LOTE,CT2_SBLOTE,CT2_DOC,CT2_LINHA,CT2_USERGA,CT2_USERGI,CT2_DATA,CTKVLR01,(CTKVLR01-CT2_VALOR) DIFERENCA,CT2_EMPORI,CT2_FILORI "
	cQuery := "SELECT CTK_FILIAL,CTK_SEQUEN,CTK_RECDES,CT2_FILIAL,CT2_SEQUEN,CT2_DC,CT2_DEBITO,CT2_CREDIT,CT2_HIST,CT2_VALOR,CT2_CCD,CT2_CCC,CT2_LOTE,CT2_SBLOTE,CT2_DOC,CT2_LINHA,CT2_USERGA,CT2_USERGI,CT2_DATA,CTKVLR01,(CTKVLR01-CT2_VALOR) DIFERENCA,CT2_EMPORI,CT2_FILORI,CT2_LP "
	cQuery += " FROM "+cArqCT2+" INNER JOIN ("
	cQuery += "SELECT CTK_FILIAL,CTK_SEQUEN,CTK_RECDES,Sum(CTK_VLR01) CTKVLR01"
	cQuery += " FROM "+cArqCTK
    *---------------------*
    * Cristiane - 04/11/09 *
    *---------------------*
//	cQuery += " WHERE CTK_FILIAL = '"+cFilCTK+"'"
	cQuery += " WHERE CTK_FILIAL BETWEEN '"+MV_PAR13+"' AND '"+MV_PAR14+"' "
    *---------------------*
	cQuery += " AND CTK_RECDES <> ' ' "
	cQuery += " AND "+cArqCTK+".D_E_L_E_T_ = ' '"
	cQuery += " GROUP BY CTK_FILIAL,CTK_SEQUEN,CTK_RECDES) "+cArqCTK
	cQuery += "   ON  CT2_FILIAL = CTK_FILIAL "
	cQuery += "   AND CT2_SEQUEN = CTK_SEQUEN "
	cQuery += "   AND CTK_RECDES = "+cArqCT2+".R_E_C_N_O_"
	cQuery += " WHERE "+cArqCT2+".D_E_L_E_T_ = ' '"
	cQuery += "   AND (CTKVLR01 - CT2_VALOR) <> 0 "
	cQuery += " AND CT2_DATA >= '"+DTOS(MV_PAR01)+"'"
	cQuery += " AND CT2_DATA <= '"+DTOS(MV_PAR02)+"'"
	cQuery += " AND CT2_LOTE >= '"+MV_PAR03+"'"
	cQuery += " AND CT2_LOTE <= '"+MV_PAR04+"'"
	cQuery += " AND CT2_DOC  >= '"+MV_PAR05+"'"
	cQuery += " AND CT2_DOC  <= '"+MV_PAR06+"'"
	cQuery += " AND ((CT2_DEBITO >= '"+MV_PAR07+"'"
	cQuery += " AND CT2_DEBITO <= '"+MV_PAR08+"')"
	cQuery += " OR (CT2_CREDIT >= '"+MV_PAR07+"'"
	cQuery += " AND CT2_CREDIT <= '"+MV_PAR08+"'))"
	cQuery += " AND ((CT2_CCD >= '"+MV_PAR09+"'"
	cQuery += " AND CT2_CCD <= '"+MV_PAR10+"')"
	cQuery += " OR (CT2_CCC >= '"+MV_PAR09+"'"
	cQuery += " AND CT2_CCC <= '"+MV_PAR10+"'))"
    *-----------------------
	* J.Francisco 17/05/10
	*-----------------------
	if MV_PAR15 == 1 
	  cQuery += " AND CT2_MOEDLC = '"+MV_PAR16+"' "  //Alberto - 17/05/10 - Considerar apenas moeda 1
	  // J.Francisco 17/05/10 - Contemplar o uso da Moeda por parametro     
  	*-----------------------*
	* Allan Bonfim 25/01/11    *
	*-----------------------*                            
	  cQuery += " AND CT2_VALOR <> 0 "
	*-----------------------*                            	  
	Endif 
	*-----------------------
	
	cQuery := ChangeQuery(cQuery)
	*-----------------------*
	* Allan Bonfim 25/01/11    *
	*-----------------------*	
	MEMOWRITE("ALUCTB05_2.sql", cQuery)
	*-----------------------*	
	cQry   := "TRB1"
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQry,.T.,.F.)
	TcSetField(cQry,"CT2_DATA","D")
	TcSetField(cQry,"CTK_DATA","D")
	dbSelectArea("TRB1")  //Arquivo Temporario
	dbGotop()
	
	// Unifica as duas querys
	
	DBSelectArea("TRB4")
	_astruct := dbstruct()
	AADD(_astruct,{"CTKVLR01"   ,"N" ,17 ,2})
	AADD(_astruct,{"CT2VALOR"   ,"N" ,17 ,2})
	*---------------------------
	* Cristine - 04/11/09
	*---------------------------
	AADD(_astruct,{"M0_NOME"    ,"C" ,15 ,0})
	_cArqTrab:=CriaTrab(_astruct,.T.)
	dbUseArea( .T.,, _cArqTrab, "TRB",, .F. )
	Index on CTK_FILIAL+DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC+CT2_LINHA+CTK_DEBITO+CTK_CREDIT+CTK_CCD+CTK_CCC+CTK_HIST to &_cArqTrab
	*---------------------------
       Dbselectarea("SM0")
      _cChave := SM0->M0_CODIGO+SM0->M0_CODFIL
//    _aArea:=Getarea()
	DBSelectArea("TRB4")
	DBGoTop()
	While ! EOF()
		*---------------------------
		* Cristiane - 04/11/09
		*---------------------------
        	Dbselectarea("SM0")
        	Dbseek(TRB4->CT2_EMPORI+TRB4->CT2_FILORI)
		DbSelectArea("TRB")
		*---------------------------
        	If !dbseek(TRB4->CTK_FILIAL+DTOS(TRB4->CT2_DATA)+TRB4->CT2_LOTE+TRB4->CT2_SBLOTE+TRB4->CT2_DOC+TRB4->CT2_LINHA+TRB4->CTK_DEBITO+TRB4->CTK_CREDIT+TRB4->CTK_CCD+TRB4->CTK_CCC+TRB4->CTK_HIST )
        	RecLock("TRB",.t.)
			TRB->CT2_DATA    := TRB4->CT2_DATA
			TRB->CT2_LOTE    := TRB4->CT2_LOTE
			TRB->CT2_SBLOTE  := TRB4->CT2_SBLOTE
			TRB->CT2_DOC     := TRB4->CT2_DOC
			TRB->CT2_LINHA   := TRB4->CT2_LINHA
			TRB->CT2_DEBITO  := TRB4->CT2_DEBITO
			TRB->CTK_DEBITO  := TRB4->CTK_DEBITO
			TRB->CT2_CREDIT  := TRB4->CT2_CREDIT
			TRB->CTK_CREDIT  := TRB4->CTK_CREDIT
			TRB->CT2_CCD     := TRB4->CT2_CCD
			TRB->CTK_CCD     := TRB4->CTK_CCD
			TRB->CT2_HIST    := TRB4->CT2_HIST
			TRB->CTK_HIST    := TRB4->CTK_HIST
           	If empty(TRB4->CT2_USERGA)
				TRB->CT2_USERGA  := TRB4->CT2_USERGI
            	Else
				TRB->CT2_USERGA  := TRB4->CT2_USERGA
            Endif
			TRB->CT2_USERGI  := TRB4->CT2_USERGI
			TRB->CT2_EMPORI  := TRB4->CT2_EMPORI
			TRB->CT2_FILORI  := TRB4->CT2_FILORI
			*---------------------------
			* Cristiane - 04/11/09
			*---------------------------
			TRB->CTK_LP      := TRB4->CTK_LP
			TRB->CTK_LPSEQ   := TRB4->CTK_LPSEQ
			TRB->M0_NOME     := SM0->M0_NOME
			*---------------------------
			MsUnLock()
        	Endif
		DBSelectArea("TRB4")
		DBSkip()
	EndDo
 	Dbselectarea("SM0")
      Dbseek(_cChave)
	DBSelectArea("TRB4")
	
	*--------------------------------------------------------------* 
	*  Alterado por Alberto - 25/06/2007                           *
	*--------------------------------------------------------------*
	Dbclosearea("TRB4")
	*--------------------------------------------------------------*
      Dbselectarea("SM0")
      _cChave := SM0->M0_CODIGO+SM0->M0_CODFIL
	DBSelectArea("TRB1")
	DBGoTop()
	
	While ! EOF()
		*---------------------------
		* Cristiane - 04/11/09
		*---------------------------
        	Dbselectarea("SM0")
        	Dbseek(TRB1->CT2_EMPORI+TRB1->CT2_FILORI)
		*---------------------------
		DbSelectArea("TRB")
		RecLock("TRB",.t.)
		TRB->CT2_DATA    := TRB1->CT2_DATA
		TRB->CT2_LOTE    := TRB1->CT2_LOTE
		TRB->CT2_SBLOTE  := TRB1->CT2_SBLOTE
		TRB->CT2_DOC     := TRB1->CT2_DOC
		TRB->CT2_LINHA   := TRB1->CT2_LINHA
		*---------------------------
		* Alberto - 27/04/10
		*---------------------------
		TRB->CT2VALOR    := TRB1->CT2_VALOR
       	If empty(TRB1->CT2_USERGA)
 			TRB->CT2_USERGA  := TRB1->CT2_USERGI
        	Else
			TRB->CT2_USERGA  := TRB1->CT2_USERGA
       	Endif
		*---------------------------
		TRB->CTKVLR01    := TRB1->CTKVLR01
		TRB->CT2_USERGI  := TRB1->CT2_USERGI
		TRB->CT2_EMPORI  := TRB1->CT2_EMPORI
		TRB->CT2_FILORI  := TRB1->CT2_FILORI
		TRB->CTK_LP      := TRB1->CT2_LP
		TRB->CTK_LPSEQ   := " "
		TRB->M0_NOME     := SM0->M0_NOME
		MsUnLock()
		DBSelectArea("TRB1")
		DBSkip()
	EndDo
    Dbselectarea("SM0")
    Dbseek(_cChave)
	DBSelectArea("TRB1")
	Dbclosearea("TRB1")
	
Endif

If mv_par11 == 2 .or. mv_par11 == 4  // Imprime somente o relatorio com lancamentos incluidos ou todos
	//Query para verificar itens que existem no CT2 e nao existem do CTK
	cQuery := "SELECT * "
	cQuery += " FROM "+cArqCT2
	cQuery += " WHERE CT2_FILIAL BETWEEN '"+MV_PAR13+"' AND '"+MV_PAR14+"' "
	cQuery += " AND CT2_DATA >= '"+DTOS(MV_PAR01)+"'"
	cQuery += " AND CT2_DATA <= '"+DTOS(MV_PAR02)+"'"
	cQuery += " AND CT2_LOTE >= '"+MV_PAR03+"'"
	cQuery += " AND CT2_LOTE <= '"+MV_PAR04+"'"
    *---------------------------
	* J.Francisco - 13/05/10
	*---------------------------
 //	cQuery += " AND CT2_LOTE <> '008860'"        // Rejeita o lote da folha de pagamento
    cQuery += " AND (CT2_MANUAL = '1' OR (CT2_MANUAL = '2' AND CT2_SEQUEN <> ' ' AND CT2_LP = ' '))"  
 	*---------------------------
	cQuery += " AND CT2_DOC  >= '"+MV_PAR05+"'"
	cQuery += " AND CT2_DOC  <= '"+MV_PAR06+"'"
	cQuery += " AND ((CT2_DEBITO >= '"+MV_PAR07+"'"
	cQuery += " AND CT2_DEBITO <= '"+MV_PAR08+"')"
	cQuery += " OR (CT2_CREDIT >= '"+MV_PAR07+"'"
	cQuery += " AND CT2_CREDIT <= '"+MV_PAR08+"'))"
	cQuery += " AND ((CT2_CCD >= '"+MV_PAR09+"'"
	cQuery += " AND CT2_CCD <= '"+MV_PAR10+"')"
	cQuery += " OR (CT2_CCC >= '"+MV_PAR09+"'"
	cQuery += " AND CT2_CCC <= '"+MV_PAR10+"'))"
    *-----------------------
	* J.Francisco 17/05/10
	*-----------------------
	if MV_PAR15 == 1 
	   cQuery += " AND CT2_MOEDLC = '"+MV_PAR16+"' " // J.Francisco 17/05/10 - Contemplar o uso da Moeda por parametro  
  	*-----------------------*
	* Allan Bonfim 25/01/11    *
	*-----------------------*      	   
	   cQuery += " AND CT2_VALOR <> 0 "
	*-----------------------*      	   
    Endif
	*-----------------------

    *---------------------------
	* Alberto - 17/05/10
	*---------------------------
	cQuery += " AND CT2_DC <>'4'" //Rejeita complemento de historico
	cQuery += " AND "+cArqCT2+".D_E_L_E_T_ = ' '"
    *---------------------------
	* J.Francisco - 13/05/10
	*---------------------------
//	cQuery += " AND (CT2_SEQUEN = ' ' OR (CT2_SEQUEN <>' ' AND CT2_LP=' '))"
	*---------------------------
	cQuery := ChangeQuery(cQuery)
	*-----------------------*
	* Allan Bonfim 25/01/11    *
	*-----------------------*	
	MEMOWRITE("ALUCTB05_3.sql", cQuery)
	*-----------------------*
	cQry   := "TRB2"
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQry,.T.,.F.)
	TcSetField(cQry,"CT2_DATA","D")
	TcSetField(cQry,"CTK_DATA","D")
	dbSelectArea("TRB2")  //Arquivo Temporario
	dbGotop()
Endif

If mv_par11 == 3 .or. mv_par11 == 4  // Imprime somente o relatorio com lancamentos nao incluidos ou todos
	//Query para verificar itens que existem no CTK e nao existem do CT2

	cQuery := "SELECT * "
	cQuery += " FROM "+cArqCTK
	cQuery += " WHERE CTK_FILIAL BETWEEN '"+MV_PAR13+"' AND '"+MV_PAR14+"' "
	cQuery += " AND CTK_RECDES = ' '"
	cQuery += " AND CTK_DATA >= '"+DTOS(MV_PAR01)+"'"
	cQuery += " AND CTK_DATA <= '"+DTOS(MV_PAR02)+"'"
	cQuery += " AND ((CTK_DEBITO >= '"+MV_PAR07+"'"
	cQuery += " AND CTK_DEBITO <= '"+MV_PAR08+"')"
	cQuery += " OR (CTK_CREDIT >= '"+MV_PAR07+"'"
	cQuery += " AND CTK_CREDIT <= '"+MV_PAR08+"'))"
	cQuery += " AND ((CTK_CCD >= '"+MV_PAR09+"'"
	cQuery += " AND CTK_CCD <= '"+MV_PAR10+"')"
	cQuery += " OR (CTK_CCC >= '"+MV_PAR09+"'"
	cQuery += " AND CTK_CCC <= '"+MV_PAR10+"'))"
	cQuery += " AND "+cArqCTK+".D_E_L_E_T_ = ' '"
//	cQuery += " AND CT2_SEQUEN IS NULL"
	cQuery += " ORDER BY CTK_SEQUEN,CTK_DC"	
	cQuery := ChangeQuery(cQuery)
	*-----------------------*
	* Allan Bonfim 25/01/11    *
	*-----------------------*	
	MEMOWRITE("ALUCTB05_4.sql", cQuery)
	*-----------------------*	
	cQry   := "TRB3"
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQry,.T.,.F.)
	TcSetField(cQry,"CT2_DATA","D")
	TcSetField(cQry,"CTK_DATA","D")
	dbSelectArea("TRB3")  //Arquivo Temporario
	dbGotop()
Endif

If mv_par11 == 1 .or. mv_par11 == 4  // Imprime somente o relatorio com alteracoes ou todos
    *---------------------*
    *Cristiane - 02/03/10   *
    *---------------------*
    _nTotLin1 := 0             
    *---------------------*
	dbSelectArea("TRB")  //Arquivo Temporario
	dbGotop()
	_cQuebra:= DTOS(TRB->CT2_DATA)+TRB->CT2_LOTE+TRB->CT2_SBLOTE+TRB->CT2_DOC
      _cChave1 := " "
	_lImprLot:=.f.
	SetRegua(RecCount())
	
	While !EOF()
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o cancelamento pelo usuario...                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If lAbortPrint
			@__nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
		
		*---------------------------
		* Alberto - 24/04/10
		*---------------------------
        If empty(_cChave1)
		    _cChave1 :=DTOS(TRB->CT2_DATA)+TRB->CT2_LOTE+TRB->CT2_SBLOTE+TRB->CT2_DOC+CT2_LINHA+CTK_DEBITO+CTK_CREDIT+CTK_CCD+CTK_CCC+CTK_HIST
        Else
            If _cChave1 ==DTOS(TRB->CT2_DATA)+TRB->CT2_LOTE+TRB->CT2_SBLOTE+TRB->CT2_DOC+CT2_LINHA+CTK_DEBITO+CTK_CREDIT+CTK_CCD+CTK_CCC+CTK_HIST
               dbskip()
               loop
            Else
			    _cChave1 :=DTOS(TRB->CT2_DATA)+TRB->CT2_LOTE+TRB->CT2_SBLOTE+TRB->CT2_DOC+CT2_LINHA+CTK_DEBITO+CTK_CREDIT+CTK_CCD+CTK_CCC+CTK_HIST
            Endif   
        Endif 
		*---------------------------

		If _cQuebra <> DTOS(TRB->CT2_DATA)+TRB->CT2_LOTE+TRB->CT2_SBLOTE+TRB->CT2_DOC
			@ _nLin,001 PSAY Replicate("-",limite)
			_nLin := _nLin + 1 // Avanca a linha de impressao
			_cQuebra:= DTOS(TRB->CT2_DATA)+TRB->CT2_LOTE+TRB->CT2_SBLOTE+TRB->CT2_DOC
			_lImprLot:=.f.
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Impressao do cabecalho do relatorio. . .                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If _nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
			Cabec(_cTitulo,_cCabec1,_cCabec2,NomeProg,Tamanho,nTipo)
			_nLin := 9
		Endif

		cCampo 	:= "CT2_USERGI"
		cUserLG := Embaralha(&cCampo,1)
      //cUsuarioI := If (!Empty(cUserLg),Subs(cUserLg,1,15),"")
		cUsuarioI := If (!Empty(cUserLg),UsrRetName(SubStr(Embaralha(CT2_USERGI,1),3,6)),"") //Fernando Avelar 04/02/13 CH 261521

		cDataI := IIF(!Empty(cUserLg),CTOD("01/01/96","DDMMYY") + Load2in4(Substr(cUserLg,16)),"")
		
		cCampo 	:= "CT2_USERGA"
		cUserLG := Embaralha(&cCampo,1)
      //cUsuarioI := If (!Empty(cUserLg),Subs(cUserLg,1,15),"")
		cUsuarioA := If (!Empty(cUserLg),UsrRetName(SubStr(Embaralha(CT2_USERGA,1),3,6)),"") //Fernando Avelar 04/02/13 CH 261521
		cDataA := IIF(!Empty(cUserLg),CTOD("01/01/96","DDMMYY") + Load2in4(Substr(cUserLg,16)),"")

		If !_lImprLot
			@_nLin,000 PSAY TRB->CT2_DATA
			@_nLin,009 PSAY TRB->CT2_LOTE
			@_nLin,016 PSAY TRB->CT2_SBLOTE
			@_nLin,020 PSAY TRB->CT2_DOC
			@_nLin,027 PSAY TRB->CT2_LINHA
			_lImprLot:=.t.
		Endif
		If TRB->CTK_DEBITO <> TRB->CT2_DEBITO
			@_nLin,031 PSAY "Debito"
			@_nLin,045 PSAY SUBSTR(TRB->CTK_DEBITO,1,15)
			@_nLin,086 PSAY SUBSTR(TRB->CT2_DEBITO,1,15)
			@_nLin,127 PSAY ALLTRIM(TRB->CT2_EMPORI)+"/"+ALLTRIM(TRB->CT2_FILORI)
			@_nLin,135 PSAY cUsuarioI
			@_nLin,151 PSAY cDataI
			@_nLin,160 PSAY cUsuarioA
			@_nLin,176 PSAY cDataA
			@_nLin,186 PSAY TRB->CTK_LP
			@_nLin,190 PSAY TRB->CTK_LPSEQ
			@_nLin,194 PSAY TRB->M0_NOME
			_nLin := _nLin + 1 // Avanca a linha de impressao
			If mv_par12 == 1 // Gera planilha Excel
				aAdd(_aDados, {	TRB->CT2_DATA			        ,;	//  1 Data
				"'"+TRB->CT2_LOTE			        ,;	//  2 Lote
				"'"+TRB->CT2_SBLOTE  		        ,;	//  3 SubLote
				"'"+TRB->CT2_DOC			        ,;	//  4 Doc
				"'"+TRB->CT2_LINHA		         	,;	//  5 Linha
				'Debito'  			        	,;	//  6 Campo Alterado
				"'"+SUBSTR(TRB->CTK_DEBITO,1,15)   ,;	//  7 Conteudo Anterior
				"'"+SUBSTR(TRB->CT2_DEBITO,1,15)   ,;	//  8 Conteudo Atual
				cUsuarioI       				,;	//  9 Usuario inclusao
				cDataI          				,;	//  10 Data inclusao
				cUsuarioA        				,;	//  11 Usuario alteracao
				cDataA           				,;	//  12 Data alteracao
				"'"+TRB->CTK_LP     				,;	//  13 Lancamento padrao
				"'"+TRB->CTK_LPSEQ    				,;	//  14 Lancamento padra seq
				"'"+TRB->CT2_EMPORI    				,;	//  15 Empresa origem
				"'"+TRB->CT2_FILORI    				,;  //  16 Filial origem
				TRB->M0_NOME    				})	//  17 EMPRESA
				
			Endif
			_nTotLin1 := _nTotLin1 + 1   
		Endif
		If TRB->CTK_CREDIT <> TRB->CT2_CREDIT
			@_nLin,031 PSAY "Credito"
			@_nLin,045 PSAY SUBSTR(TRB->CTK_CREDIT,1,15)
			@_nLin,086 PSAY SUBSTR(TRB->CT2_CREDIT,1,15)
			@_nLin,127 PSAY ALLTRIM(TRB->CT2_EMPORI)+"/"+ALLTRIM(TRB->CT2_FILORI)
			@_nLin,135 PSAY cUsuarioI
			@_nLin,151 PSAY cDataI
			@_nLin,160 PSAY cUsuarioA
			@_nLin,176 PSAY cDataA
			@_nLin,186 PSAY TRB->CTK_LP
			@_nLin,190 PSAY TRB->CTK_LPSEQ
			@_nLin,194 PSAY TRB->M0_NOME
			_nLin := _nLin + 1 // Avanca a linha de impressao
			If mv_par12 == 1 // Gera planilha Excel
				aAdd(_aDados, {	TRB->CT2_DATA			        ,;	//  1 Data
				"'"+TRB->CT2_LOTE			        ,;	//  2 Lote
				"'"+TRB->CT2_SBLOTE  		        ,;	//  3 SubLote
				"'"+TRB->CT2_DOC			        ,;	//  4 Doc
				"'"+TRB->CT2_LINHA		         	,;	//  5 Linha
				'Credito'  			        	,;	//  6 Campo Alterado
				"'"+SUBSTR(TRB->CTK_CREDIT,1,15)   ,;	//  7 Conteudo Anterior
				"'"+SUBSTR(TRB->CT2_CREDIT,1,15)   ,;	//  8 Conteudo Atual
				cUsuarioI       				,;	//  9 Usuario inclusao
				cDataI          				,;	//  10 Data inclusao
				cUsuarioA        				,;	//  11 Usuario alteracao
				cDataA           				,;	//  12 Data alteracao
				"'"+TRB->CTK_LP     				,;	//  13 Lancamento padrao
				"'"+TRB->CTK_LPSEQ    				,;	//  14 Lancamento padra seq
				"'"+TRB->CT2_EMPORI    				,;	//  15 Empresa origem
				"'"+TRB->CT2_FILORI    				,;  //  16 Filial origem
				TRB->M0_NOME    				})	//  17 Filial origem
			Endif
			_nTotLin1 := _nTotLin1 + 1   
		Endif
		If TRB->CTK_CCD <> TRB->CT2_CCD
			@_nLin,031 PSAY "C.Custo Deb."
			@_nLin,045 PSAY TRB->CTK_CCD
			@_nLin,086 PSAY TRB->CT2_CCD
			@_nLin,127 PSAY ALLTRIM(TRB->CT2_EMPORI)+"/"+ALLTRIM(TRB->CT2_FILORI)
			@_nLin,135 PSAY cUsuarioI
			@_nLin,151 PSAY cDataI
			@_nLin,160 PSAY cUsuarioA
			@_nLin,176 PSAY cDataA
			@_nLin,186 PSAY TRB->CTK_LP
			@_nLin,190 PSAY TRB->CTK_LPSEQ
			@_nLin,194 PSAY TRB->M0_NOME
			_nLin := _nLin + 1 // Avanca a linha de impressao
			If mv_par12 == 1 // Gera planilha Excel
				aAdd(_aDados, {	TRB->CT2_DATA			        ,;	//  1 Data
				"'"+TRB->CT2_LOTE			        ,;	//  2 Lote
				"'"+TRB->CT2_SBLOTE  		        ,;	//  3 SubLote
				"'"+TRB->CT2_DOC			        ,;	//  4 Doc
				"'"+TRB->CT2_LINHA		         	,;	//  5 Linha
				'C.Custo Deb.'  			   	,;	//  6 Campo Alterado
				"'"+TRB->CTK_CCD                    ,;	//  7 Conteudo Anterior
				"'"+TRB->CT2_CCD                    ,;	//  8 Conteudo Atual
				cUsuarioI       				,;	//  9 Usuario inclusao
				cDataI          				,;	//  10 Data inclusao
				cUsuarioA        				,;	//  11 Usuario alteracao
				cDataA           				,;	//  12 Data alteracao
				"'"+TRB->CTK_LP     				,;	//  13 Lancamento padrao
				"'"+TRB->CTK_LPSEQ    				,;	//  14 Lancamento padra seq
				"'"+TRB->CT2_EMPORI    				,;	//  15 Empresa origem
				"'"+TRB->CT2_FILORI    				,;  //  16 Filial origem
				TRB->M0_NOME    				})	//  17 Filial origem
			Endif
			_nTotLin1 := _nTotLin1 + 1   
		Endif
		If TRB->CTK_CCC <> TRB->CT2_CCC
			@_nLin,031 PSAY "C.Custo Cred."
			@_nLin,045 PSAY TRB->CTK_CCC
			@_nLin,086 PSAY TRB->CT2_CCC
			@_nLin,127 PSAY ALLTRIM(TRB->CT2_EMPORI)+"/"+ALLTRIM(TRB->CT2_FILORI)
			@_nLin,135 PSAY cUsuarioI
			@_nLin,151 PSAY cDataI
			@_nLin,160 PSAY cUsuarioA
			@_nLin,176 PSAY cDataA
			@_nLin,186 PSAY TRB->CTK_LP
			@_nLin,190 PSAY TRB->CTK_LPSEQ
			@_nLin,194 PSAY TRB->M0_NOME
			_nLin := _nLin + 1 // Avanca a linha de impressao
			If mv_par12 == 1 // Gera planilha Excel
				aAdd(_aDados, {	TRB->CT2_DATA			        ,;	//  1 Data
				"'"+TRB->CT2_LOTE			        ,;	//  2 Lote
				"'"+TRB->CT2_SBLOTE  		        ,;	//  3 SubLote
				"'"+TRB->CT2_DOC			        ,;	//  4 Doc
				"'"+TRB->CT2_LINHA		         	,;	//  5 Linha
				'C.Custo Cred'  			   	,;	//  6 Campo Alterado
				"'"+TRB->CTK_CCC                    ,;	//  7 Conteudo Anterior
				"'"+TRB->CT2_CCC                    ,;	//  8 Conteudo Atual
				cUsuarioI       				,;	//  9 Usuario inclusao
				cDataI          				,;	//  10 Data inclusao
				cUsuarioA        				,;	//  11 Usuario alteracao
				cDataA           				,;	//  12 Data alteracao
				"'"+TRB->CTK_LP     				,;	//  13 Lancamento padrao
				"'"+TRB->CTK_LPSEQ    				,;	//  14 Lancamento padra seq
				"'"+TRB->CT2_EMPORI    				,;	//  15 Empresa origem
				"'"+TRB->CT2_FILORI    				,;  //  16 Filial origem
				TRB->M0_NOME    				})	//  17 Filial origem
			Endif
			_nTotLin1 := _nTotLin1 + 1   
		Endif
		
		If TRB->CTK_HIST <> TRB->CT2_HIST
			@_nLin,031 PSAY "Historico"
			@_nLin,045 PSAY TRB->CTK_HIST
			@_nLin,086 PSAY TRB->CT2_HIST
			@_nLin,127 PSAY ALLTRIM(TRB->CT2_EMPORI)+"/"+ALLTRIM(TRB->CT2_FILORI)
			@_nLin,135 PSAY cUsuarioI
			@_nLin,151 PSAY cDataI
			@_nLin,160 PSAY cUsuarioA
			@_nLin,176 PSAY cDataA
			@_nLin,186 PSAY TRB->CTK_LP
			@_nLin,190 PSAY TRB->CTK_LPSEQ
			@_nLin,194 PSAY TRB->M0_NOME
			_nLin := _nLin + 1 // Avanca a linha de impressao
			If mv_par12 == 1 // Gera planilha Excel
				aAdd(_aDados, {	TRB->CT2_DATA			        ,;	//  1 Data
				"'"+TRB->CT2_LOTE			        ,;	//  2 Lote
				"'"+TRB->CT2_SBLOTE  		        ,;	//  3 SubLote
				"'"+TRB->CT2_DOC			        ,;	//  4 Doc
				"'"+TRB->CT2_LINHA		         	,;	//  5 Linha
				'Historico'      			   	,;	//  6 Campo Alterado
				"'"+TRB->CTK_HIST                   ,;	//  7 Conteudo Anterior
				"'"+TRB->CT2_HIST                   ,;	//  8 Conteudo Atual
				cUsuarioI       				,;	//  9 Usuario inclusao
				cDataI          				,;	//  10 Data inclusao
				cUsuarioA        				,;	//  11 Usuario alteracao
				cDataA           				,;	//  12 Data alteracao
				"'"+TRB->CTK_LP     				,;	//  13 Lancamento padrao
				"'"+TRB->CTK_LPSEQ    				,;	//  14 Lancamento padra seq
				"'"+TRB->CT2_EMPORI    				,;	//  15 Empresa origem
				"'"+TRB->CT2_FILORI    				,;  //  16 Filial origem
				TRB->M0_NOME    				})	//  17 Filial origem
			Endif
			_nTotLin1 := _nTotLin1 + 1   
		Endif
		
		If TRB->CTKVLR01 <> 0
			@_nLin,031 PSAY "Valor"
			@_nLin,045 PSAY TRB->CTKVLR01   Picture "@E 999,999,999.99"
/*			*---------------------------
			* Alberto - 05/10/07
			*---------------------------
			@_nLin,086 PSAY TRB->CT2_VALOR  Picture "@E 999,999,999.99"   */
			*-----------------------*
			* Allan Bonfim 25/01/11    *
			*-----------------------* 
			@_nLin,086 PSAY TRANSFORM(TRB->CT2VALOR,"@E 99,999,999.99")
			*-----------------------* 
			@_nLin,127 PSAY ALLTRIM(TRB->CT2_EMPORI)+"/"+ALLTRIM(TRB->CT2_FILORI)
			@_nLin,135 PSAY cUsuarioI
			@_nLin,151 PSAY cDataI
			@_nLin,160 PSAY cUsuarioA
			@_nLin,176 PSAY cDataA
			@_nLin,186 PSAY TRB->CTK_LP
			@_nLin,190 PSAY TRB->CTK_LPSEQ
			@_nLin,194 PSAY TRB->M0_NOME
			_nLin := _nLin + 1 // Avanca a linha de impressao
			
			*------------------------------------------------------------*
			*  RICARDO LIMA - 24/01/2011                                        *
			*------------------------------------------------------------*
			
			aAdd(_aDados, {	TRB->CT2_DATA			        ,;	//  1 Data
			"'"+TRB->CT2_LOTE			        ,;	//  2 Lote
			"'"+TRB->CT2_SBLOTE  		        ,;	//  3 SubLote
			"'"+TRB->CT2_DOC			        ,;	//  4 Doc
			"'"+TRB->CT2_LINHA		         	,;	//  5 Linha
			'Valor'         			   		,;	//  6 Campo Alterado
			TRB->CTKVLR01				   		,;	//  7 Conteudo Anterior
			TRANSFORM(TRB->CT2VALOR,"@E 99,999,999.99") ,;	//  8 Conteudo Atual
			cUsuarioI       					,;	//  9 Usuario inclusao
			cDataI          					,;	//  10 Data inclusao
			cUsuarioA        					,;	//  11 Usuario alteracao
			cDataA           					,;	//  12 Data alteracao
				"'"+TRB->CTK_LP     			,;	//  13 Lancamento padrao
				"'"+TRB->CTK_LPSEQ    			,;	//  14 Lancamento padra seq
				"'"+TRB->CT2_EMPORI    			,;	//  15 Empresa origem
				"'"+TRB->CT2_FILORI    			,;  //  16 Filial origem
				TRB->M0_NOME    				})	//  17 Filial origem
			_nTotLin1 := _nTotLin1 + 1   
			*------------------------------------------------------------*
		Endif
		dbSkip() // Avanca o ponteiro do registro no arquivo
	EndDo
	_nLin := _nLin + 1
	@ _nLin,001 PSAY Replicate("-",limite)
	_nLin := _nLin + 1 // Avanca a linha de impressao
    *---------------------*
    *Cristiane - 02/03/10   *
    *---------------------*
	@_nLin,010 PSAY "Total de linhas"
	@_nLin,033 PSAY _nTotLin1   Picture "@E 9,999,999,999"
    *---------------------*	
	_nLin := _nLin + 1
	@ _nLin,001 PSAY Replicate("-",limite)
	_nLin := _nLin + 1 // Avanca a linha de impressao
	
	Dbclosearea("TRB")
	If mv_par12 == 1 // Gera planilha Excel
		_aStru := {	{"Data"	, "D",  08, 0},;
		{"Lote"	, "C", 06, 0},;
		{"Sub Lote"	, "C", 03, 0},;
		{"Documento"	, "C", 06, 0},;
		{"Linha"	, "C", 03, 0},;
		{"Campo Alterado"	, "C", 20, 0},;
		{"Conteudo Anterior", "C", 40, 0},;
		{"Conteudo Atual   ", "C", 40, 0},;
		{"Usuario Inclusao"	, "C", 20, 0},;
		{"Data    Inclusao"	, "D", 08, 0},;
		{"Usuario Alteracao", "C", 20, 0},;
		{"Data Alteracao"	, "D", 08, 0},;
		{"LP origem"        , "C", 03, 0},;
		{"LP Seq origem"    , "C", 03, 0},;
		{"Empresa origem"   , "C", 02, 0},;
		{"Filial Origem"    , "C", 02, 0},;
		{"Nome empresa"     , "C", 15, 0}}		
	Endif
Endif

//Imprime registros que existem no CT2  e nao existem no CTK
If mv_par11 == 2 .or. mv_par11 == 4  // Imprime somente o relatorio com lancamentos incluidos ou todos
    *---------------------*
    *Cristiane - 02/03/10   *
    *---------------------*
    _nTotLin2 := 0
    *---------------------*    
	dbSelectArea("TRB2")  //Arquivo Temporario
	dbGotop()
       
	_ctitulo       := "Relatorio de alteracoes na contabilizacao - Lancamentos incluidos manualmente"
	_cCabec1       := "Data     Lote   Sub Docum  Lin Debito               Credito              Valor            Historico                                C.Custo   C.Custo  Empresa Usuário         Data     Usuário         Usuário    "
	_cCabec2       := "               Lote                                                                                                                Debito    Credito  Origem  Inclusão        Inclusão Alteração       Alteração  "
	//               99/99/99 999999 999 999999 999 xxxxxxxxxxxxxxxxxxxx xxxxxxxxxxxxxxxxxxxx 9,999,999,999.99 xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx xxxxxxxxx xxxxxxxxx  99/99   xxxxxxxxxxxxxxx 99/99/99 xxxxxxxxxxxxxxx 99/99/99  
	//               0        10        20        30        40        50        60        70        80        90       100       110       120       130        14        15        16        17        18        19        20        21        22
	//               01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	_nLin := 80
	_nTotal := 0
	SetRegua(RecCount())
	
	While !EOF()
		
	  *--------------------------------------------------------------*
	  *  Alterado por Fernando - 24/03/2010                          *
	  *--------------------------------------------------------------*		

      If TRB2->CT2_ORIGEM <> "CTBE102"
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
			Cabec(_cTitulo,_cCabec1,_cCabec2,NomeProg,Tamanho,nTipo)
			_nLin := 9
		Endif

		cCampo 	:= "CT2_USERGI"
		cUserLG := Embaralha(&cCampo,1)
      //cUsuarioI := If (!Empty(cUserLg),Subs(cUserLg,1,15),"")
		cUsuarioI := If (!Empty(cUserLg),UsrRetName(SubStr(Embaralha(CT2_USERGI,1),3,6)),"") //Fernando Avelar 04/02/13 CH 261521
		cDataI := IIF(!Empty(cUserLg),CTOD("01/01/96","DDMMYY") + Load2in4(Substr(cUserLg,16)),"")

		cCampo 	:= "CT2_USERGA"
		cUserLG := Embaralha(&cCampo,1)
	  //cUsuarioI := If (!Empty(cUserLg),Subs(cUserLg,1,15),"")
		cUsuarioA := If (!Empty(cUserLg),UsrRetName(SubStr(Embaralha(CT2_USERGA,1),3,6)),"") //Fernando Avelar 04/02/13 CH 261521
		cDataA := IIF(!Empty(cUserLg),CTOD("01/01/96","DDMMYY") + Load2in4(Substr(cUserLg,16)),"")
		
		@_nLin,000 PSAY TRB2->CT2_DATA
		@_nLin,009 PSAY TRB2->CT2_LOTE
		@_nLin,016 PSAY TRB2->CT2_SBLOTE
		@_nLin,020 PSAY TRB2->CT2_DOC
		@_nLin,027 PSAY TRB2->CT2_LINHA
		@_nLin,031 PSAY TRB2->CT2_DEBITO
		@_nLin,052 PSAY TRB2->CT2_CREDIT
		@_nLin,073 PSAY TRB2->CT2_VALOR   Picture "@E 9,999,999,999.99"
		@_nLin,090 PSAY TRB2->CT2_HIST
		@_nLin,131 PSAY TRB2->CT2_CCD
		@_nLin,141 PSAY TRB2->CT2_CCC
		@_nLin,152 PSAY ALLTRIM(TRB2->CT2_EMPORI)+"/"+ALLTRIM(TRB2->CT2_FILORI)
		@_nLin,160 PSAY cUsuarioI
		@_nLin,176 PSAY cDataI
		@_nLin,185 PSAY cUsuarioA
		@_nLin,201 PSAY cDataA
   	    	Dbselectarea("SM0")
	    	_cChave := SM0->M0_CODIGO+SM0->M0_CODFIL
       	Dbseek(TRB2->CT2_EMPORI+TRB2->CT2_FILORI)
		@_nLin,211 PSAY SUBSTR(SM0->M0_NOME,1,9)

		_nLin := _nLin + 1 // Avanca a linha de impressao
    *---------------------*
    *Cristiane - 02/03/10   *
    *---------------------*
		_nTotLin2 := _nTotLin2 + 1
    *---------------------*		
		_nTotal += TRB2->CT2_VALOR
		
		If mv_par12 == 1 // Gera planilha Excel
				aAdd(_aDados2, {TRB2->CT2_DATA			        ,;	//  1 Data
				"'"+TRB2->CT2_LOTE			        ,;	//  2 Lote
				"'"+TRB2->CT2_SBLOTE  		        ,;	//  3 SubLote
				"'"+TRB2->CT2_DOC			        ,;	//  4 Doc
				"'"+TRB2->CT2_LINHA		         	,;	//  5 Linha
				"'"+TRB2->CT2_DEBITO	         	,;	//  6 DEBITO
				"'"+TRB2->CT2_CREDIT	         	,;	//  7 CREDITO
				TRB2->CT2_VALOR                 ,;	//  8 Conteudo Atual
				STRTRAN(TRB2->CT2_HIST,";"," ") ,;	//  9 Historico
				"'"+TRB2->CT2_CCD                 ,;	//  10 Conteudo Atual
				"'"+TRB2->CT2_CCC                 ,;	//  11 Conteudo Atual
				cUsuarioI       				,;	//  12 Usuario inclusao
				cDataI          				,;	//  13 Data inclusao
				cUsuarioA        				,;	//  14 Usuario alteracao
				cDataA           				,;	//  15 Data alteracao
				"'"+TRB2->CT2_EMPORI  			,;	//  16 Empresa origem
				"'"+TRB2->CT2_FILORI  			,;	//  17 Filial origem
				SM0->M0_NOME         			,;	//  18 nome empresa
				"'"+TRB2->CT2_ORIGEM   			})	//  19 ORIGEM  // Alberto 30/10/08		
		Endif
            Dbselectarea("SM0")
       	Dbseek(_cChave)
     Endif
	 dbSelectArea("TRB2")  //Arquivo Temporario
	 dbSkip() // Avanca o ponteiro do registro no arquivo
	EndDo
	_nLin := _nLin + 1
	@ _nLin,001 PSAY Replicate("-",limite)
	_nLin := _nLin + 1 // Avanca a linha de impressao
    *---------------------*
    *Cristiane - 02/03/10   *
    *---------------------*
	@_nLin,010 PSAY "Total de linhas"
	@_nLin,030 PSAY _nTotLin2   Picture "@E 9,999,999,999"
    *---------------------*	
	@_nLin,052 PSAY "Total"
	@_nLin,073 PSAY _nTotal   Picture "@E 9,999,999,999.99"

	Dbclosearea("TRB2")
	If mv_par12 == 1 // Gera planilha Excel
		_aStru2 := {	{"Data"	, "D",  08, 0},;
		{"Lote"	, "C", 06, 0},;
		{"Sub Lote"	, "C", 03, 0},;
		{"Documento"	, "C", 06, 0},;
		{"Linha"	, "C", 03, 0},;
		{"Debito"	, "C", 20, 0},;
		{"Credito", "C", 20, 0},;
		{"Valor  ", "N", 17, 2},;
		{"Historico"	, "C", 40, 0},;
		{"C.Custo Debito"	, "C", 09, 0},;
		{"C.Custo Credito"	, "C", 09, 0},;
		{"Usuario Inclusao", "C", 20, 0},;
		{"Data    Inclusao"	, "D", 08, 0},;
		{"Usuario Alteracao", "C", 20, 0},;
		{"Data Alteracao"	, "D", 08, 0},;
		{"Empresa Origem"   , "C", 02, 0},;
		{"Filial Origem"    , "C", 02, 0},;
		{"Nome empresa"    , "C", 15, 0},;
		{"Lancamento padrao", "C", 15, 0}}
	Endif
Endif

//Imprime registros que existem no CTK  e nao existem no CT2
If mv_par11 == 3 .or. mv_par11 == 4  // Imprime somente o relatorio com registros nao incluidos ou todos
    *---------------------*
    *Cristiane - 02/03/10   *
    *---------------------*
    _nTotLin3 := 0           
    *---------------------*    
	dbSelectArea("TRB3")  //Arquivo Temporario
	dbGotop()
	_ctitulo       := "Relatorio de alteracoes na contabilizacao - Lancamentos não incluidos"
	_cCabec1       := "Data     Sequencia             Debito               Credito              Valor            Historico                                C.Custo   C.Custo    Usuário         Data     Usuário         Usuário"
	_cCabec2       := "                                                                                                                                   Debito    Credito    Inclusão        Inclusão Alteração       Alteração    "
	//               99/99/99 9999999999            xxxxxxxxxxxxxxxxxxxx xxxxxxxxxxxxxxxxxxxx 9,999,999,999.99 xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx xxxxxxxxx xxxxxxxxx  xxxxxxxxxxxxxxx 99/99/99 xxxxxxxxxxxxxxx 99/99/99
	//               0        10        20        30        40        50        60        70        80        90       100       110       120       130        14        15        16        17        18        19        20        21        22
	//               01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	_nLin := 80
	
	SetRegua(RecCount())
	
	While !EOF()                                  
		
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
			Cabec(_cTitulo,_cCabec1,_cCabec2,NomeProg,Tamanho,nTipo)
			_nLin := 9
		Endif
		If _lCTKLGI
			cCampo 	:= "CTK_USERGI"
		    cUserLG := Embaralha(&cCampo,1)			
		  //cUsuarioI := If (!Empty(cUserLg),Subs(cUserLg,1,15),"")			
			cUsuarioI := If (!Empty(cUserLg),UsrRetName(SubStr(Embaralha(CTK_USERGI,1),3,6)),"") //Fernando Avelar 04/02/13 CH 261521
			cDataI := IIF(!Empty(cUserLg),CTOD("01/01/96","DDMMYY") + Load2in4(Substr(cUserLg,16)),"")
		Endif
		
		@_nLin,000 PSAY TRB3->CTK_DATA
		@_nLin,009 PSAY TRB3->CTK_SEQUEN
		@_nLin,031 PSAY TRB3->CTK_DEBITO
		@_nLin,052 PSAY TRB3->CTK_CREDIT
		@_nLin,073 PSAY TRB3->CTK_VLR01   Picture "@E 9,999,999,999.99"
		@_nLin,090 PSAY TRB3->CTK_HIST
		@_nLin,131 PSAY TRB3->CTK_CCD
		@_nLin,141 PSAY TRB3->CTK_CCC
		If _lCTKLGI
			@_nLin,152 PSAY cUsuarioI
			@_nLin,168 PSAY cDataI
		Endif
		@_nLin,178 PSAY TRB3->CTK_LP
		@_nLin,182 PSAY TRB3->CTK_LPSEQ
   	      Dbselectarea("SM0")
	      _cChave := SM0->M0_CODIGO+SM0->M0_CODFIL
       	Dbseek(SM0->M0_CODIGO+TRB3->CTK_FILIAL)
		@_nLin,186 PSAY ALLTRIM(SM0->M0_CODIGO)+"/"+ALLTRIM(TRB3->CTK_FILIAL)
		@_nLin,192 PSAY SM0->M0_NOME
    	dbSelectArea("TRB3")  //Arquivo Temporario
		_nLin := _nLin + 1 // Avanca a linha de impressao
    *---------------------*
    *Cristiane - 02/03/10   *
    *---------------------*
        _nTotLin3 := _nTotLin3 + 1		
    *---------------------*        
        
		If mv_par12 == 1 // Gera planilha Excel
			dbSelectArea("TRB3")  //Arquivo Temporario
			If _lCTKLGI
				aAdd(_aDados3, {TRB3->CTK_DATA			        ,;	//  1 Data
				"'"+TRB3->CTK_SEQUEN	        ,;	//  2 Sequencia
				"'"+TRB3->CTK_DEBITO	        ,;	//  3 Debito
				"'"+TRB3->CTK_CREDIT            ,;	//  4 Credito
				TRB3->CTK_VLR01             	,;	//  5 Valor
				"'"+STRTRAN(TRB3->CTK_HIST,";"," ")      	,;	//  6 Historico
				"'"+TRB3->CTK_CCD            	,;	//  7 Centro Custo Debito
				"'"+TRB3->CTK_CCC            	,;	//  8 Centro Custo Credito
				cUsuarioI       				,;	//  9 Usuario inclusao
				cDataI          				,;	//  10 Data inclusao
				"'"+TRB3->CTK_LP            	,;	//  11 LP 
				"'"+TRB3->CTK_LPSEQ            	,;	//  12 LP SEq
				"'"+SM0->M0_CODIGO           	,;	//  13 EMPRESA ORIGEM 
				"'"+TRB3->CTK_FILIAL           	,;	//  14 FILIL ORIGEM
				SM0->M0_NOME         			})	//  15 nome empresa
			Else
				aAdd(_aDados3, {TRB3->CTK_DATA			        ,;	//  1 Data
				"'"+TRB3->CTK_SEQUEN	        ,;	//  2 Sequencia
				"'"+TRB3->CTK_DEBITO	        ,;	//  3 Debito
				"'"+TRB3->CTK_CREDIT            ,;	//  4 Credito
				TRB3->CTK_VLR01             	,;	//  5 Valor
				"'"+STRTRAN(TRB3->CTK_HIST,";"," ") 	,;	//  6 Historico
				"'"+TRB3->CTK_CCD            	,;	//  7 Centro Custo Debito
				"'"+TRB3->CTK_CCC            	,;	//  8 Centro Custo Credito
				"'"+TRB3->CTK_LP            	,;	//  09 LP 
				"'"+TRB3->CTK_LPSEQ            	,;	//  10 LP SEq
				"'"+SM0->M0_CODIGO           	,;	//  11 EMPRESA ORIGEM 
				"'"+TRB3->CTK_FILIAL           	,;	//  12 FILIL ORIGEM
				SM0->M0_NOME         			})	//  13 nome empresa
			Endif
		Endif     
		dbSelectArea("TRB3")  //Arquivo Temporario
		dbSkip() // Avanca o ponteiro do registro no arquivo
	EndDo
      Dbselectarea("SM0")
   	Dbseek(_cChave)
	dbSelectArea("TRB3")  //Arquivo Temporario
	Dbclosearea("TRB3")
	If mv_par12 == 1 // Gera planilha ExcelIf
		If _lCTKLGI
			_aStru3 := {{"Data"	, "D",  08, 0},;
			{"Sequencia"	, "C", 10, 0},;
			{"Debito"	, "C", 20, 0},;
			{"Credito"	, "C", 20, 0},;
			{"Valor  ", "N", 17, 2},;
			{"Historico"	, "C", 40, 0},;
			{"C.Custo Debito"	, "C", 09, 0},;
			{"C.Custo Credito"	, "C", 09, 0},;
			{"Usuario Inclusao", "C", 20, 0},;
			{"Data    Inclusao"	, "D", 08,0},;
			{"LP origem"        , "C", 3, 0},;
			{"LP seq origem"    , "C", 3, 0},;
			{"Empresa Origem"   , "C", 02, 0},;
			{"Filial Origem"    , "C", 02, 0},;
			{"Nome empresa"    , "C", 15, 0}}
		Else
			_aStru3 := {{"Data"	, "D",  08, 0},;
			{"Sequencia"	, "C", 10, 0},;
			{"Debito"	, "C", 20, 0},;
			{"Credito"	, "C", 20, 0},;
			{"Valor  ", "N", 17, 2},;
			{"Historico"	, "C", 40, 0},;
			{"C.Custo Debito"	, "C", 09, 0},;
			{"C.Custo Credito"	, "C", 09, 0},;
			{"LP origem"        , "C", 3, 0},;
			{"LP seq origem"    , "C", 3, 0},;
			{"Empresa Origem"   , "C", 02, 0},;
			{"Filial Origem"    , "C", 02, 0},;
			{"Nome empresa"    , "C", 15, 0}}
		Endif
	Endif
	_nLin := _nLin + 1
	@ _nLin,001 PSAY Replicate("-",limite)
	_nLin := _nLin + 1 // Avanca a linha de impressao
    *---------------------*
    *Cristiane - 02/03/10   *
    *---------------------*
	@_nLin,010 PSAY "Total de linhas"
	@_nLin,033 PSAY _nTotLin3   Picture "@E 9,999,999,999"
    *---------------------*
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

If mv_par12 == 1 // Gera planilha Excel
	If len(_aDados) > 0
		Processa( { || U_ProcEx(_aDados,_aStru,1) } )
	Endif
	If len(_aDados2) > 0
		Processa( { || U_ProcEx(_aDados2,_aStru2,2) } )
	Endif
	If len(_aDados3) > 0
		Processa( { || U_ProcEx(_aDados3,_aStru3,3) } )
	Endif
Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³     ProcEx³ Autor ³ Luis Alberto         ³ Data ³ 21-06-2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Processa a exportacao da planilha de trabalho para o Excel.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso                                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ProcEx(_aCont,_aCabec,_nOpcao)
//User Function ProcEx()
LOCAL cDirDocs   := MsDocPath()
Local cArquivo := CriaTrab(,.F.)
Local cPath		:= AllTrim(GetTempPath())
Local oExcelApp
Local nHandle
Local cCrLf 	:= Chr(13) + Chr(10)
Local nX
Local _aCont
Local _aCabec
Local _nCabec

ProcRegua(Len(_aDados)+2)

*---------------------------
* Alberto - 12/12/07
*---------------------------
If _nOpcao ==1
   cArquivo := cArquivo+ALLTRIM(SM0->M0_NOME)+' Lancamentos Alterados'
Elseif _nopcao ==2
   cArquivo := cArquivo+ALLTRIM(SM0->M0_NOME)+' Lancamentos Incluidos'
Elseif _nopcao ==3
   cArquivo := cArquivo+ALLTRIM(SM0->M0_NOME)+' Lancamentos nao Incluidos'
Endif
*---------------------------
nHandle := MsfCreate(cDirDocs+"\"+cArquivo+".CSV",0)

If nHandle > 0
	
	// Grava o cabecalho do arquivo
	IncProc("Aguarde! Gerando arquivo de integração com Excel...") //
	aEval(_aCabec, {|e, nX| fWrite(nHandle, e[1] + If(nX < Len(_aCabec), ";", "") ) } )
	fWrite(nHandle, cCrLf ) // Pula linha
	
	For nX := 1 to Len(_aCont)
		IncProc("Aguarde! Gerando arquivo de integração com Excel...") //
		If _nOpcao ==1
			fWrite(nHandle, Transform(_aCont[nX,1]," ") + ";" )
			fWrite(nHandle, Transform(_aCont[nX,2],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nX,3],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,4],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,5],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,6],"@!") + ";" )
			If _aCont[nx,6] =='Valor'
				fWrite(nHandle, Transform(_aCont[nX,7], "@E 999,999,999,999.99" )	+ ";" )
			Else
				fWrite(nHandle, Transform(_aCont[nx,7],"@!") + ";" )
			Endif
			fWrite(nHandle, Transform(_aCont[nx,8],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,9],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,10],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,11],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,12],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,13],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,14],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,15],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,16],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,17],"@!") + ";" )
			fWrite(nHandle, cCrLf ) // Pula linha
		Elseif _nOpcao == 2
			fWrite(nHandle, Transform(_aCont[nX,1]," ") + ";" )
			fWrite(nHandle, Transform(_aCont[nX,2],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nX,3],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,4],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,5],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,6],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,7],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nX,8], "@E 999,999,999,999.99" )	+ ";" )
			fWrite(nHandle, Transform(_aCont[nx,9],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,10],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,11],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,12],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,13],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,14],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,15],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,16],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,17],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,18],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,19],"@!") + ";" )
			fWrite(nHandle, cCrLf ) // Pula linha
		Elseif _nOpcao == 3
			fWrite(nHandle, Transform(_aCont[nX,1]," ") + ";" )
			fWrite(nHandle, Transform(_aCont[nX,2],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nX,3],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,4],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nX,5], "@E 999,999,999,999.99" )	+ ";" )
			fWrite(nHandle, Transform(_aCont[nx,6],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,7],"@!") + ";" )
			fWrite(nHandle, Transform(_aCont[nx,8],"@!") + ";" )
			If _lCTKLGI
				fWrite(nHandle, Transform(_aCont[nx,9],"@!") + ";" )
				fWrite(nHandle, Transform(_aCont[nx,10],"@!") + ";" )
				fWrite(nHandle, Transform(_aCont[nx,11],"@!") + ";" )
				fWrite(nHandle, Transform(_aCont[nx,12],"@!") + ";" )
				fWrite(nHandle, Transform(_aCont[nx,13],"@!") + ";" )
				fWrite(nHandle, Transform(_aCont[nx,14],"@!") + ";" )
				fWrite(nHandle, Transform(_aCont[nx,15],"@!") + ";" )
            Else
				fWrite(nHandle, Transform(_aCont[nx,9],"@!") + ";" )
				fWrite(nHandle, Transform(_aCont[nx,10],"@!") + ";" )
				fWrite(nHandle, Transform(_aCont[nx,11],"@!") + ";" )
				fWrite(nHandle, Transform(_aCont[nx,12],"@!") + ";" )
				fWrite(nHandle, Transform(_aCont[nx,13],"@!") + ";" )
			Endif
			fWrite(nHandle, cCrLf ) // Pula linha
		Endif
	Next
	
	IncProc("Aguarde! Abrindo o arquivo...") //
	
	fClose(nHandle)
	CpyS2T( cDirDocs+"\"+cArquivo+".CSV" , cPath, .T. )
	
	If ! ApOleClient( 'MsExcel' )
		MsgAlert('MsExcel nao instalado') //
		Return
	EndIf
	
	oExcelApp := MsExcel():New()
	oExcelApp:WorkBooks:Open( cPath+cArquivo+".CSV" ) // Abre uma planilha
	oExcelApp:SetVisible(.T.)
Else
	MsgAlert( "Falha na criação do arquivo" ) //
Endif

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX1  ³ Autor ³Luis Alberto           ³ Data ³ 12/01/2007 ³±±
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

PutSx1(_cPerg,"01","Data de    ?"        ,"","","MV_CH1","D",8,0,0,"G","","","","","MV_PAR01","","","","","","","","","","","","","","","","",{},{},{})
PutSx1(_cPerg,"02","Data ate   ?"        ,"","","MV_CH2","D",8,0,0,"G","","","","","MV_PAR02","","","","","","","","","","","","","","","","",{},{},{})
PutSx1(_cPerg,"03","Lote de    ?"        ,"","","MV_CH3","C",6,0,0,"G","","","","","MV_PAR03","","","","","","","","","","","","","","","","",{},{},{})
PutSx1(_cPerg,"04","Lote ate   ?"        ,"","","MV_CH4","C",6,0,0,"G","","","","","MV_PAR04","","","","","","","","","","","","","","","","",{},{},{})
PutSx1(_cPerg,"05","Documento de?       ","","","mv_ch5","C",06,0,0,"G","","","","","mv_par05","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"06","Documento ate?      ","","","mv_ch6","C",06,0,0,"G","","","","","mv_par06","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"07","Conta de?           ","","","mv_ch7","C",20,0,0,"G","","CT1","","","mv_par07","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"08","Conta ate?          ","","","mv_ch8","C",20,0,0,"G","","CT1","","","mv_par08","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"09","Centro Custo de?    ","","","mv_ch9","C",09,0,0,"G","","CTT","","","mv_par09","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"10","Centro Custo ate?   ","","","mv_cha","C",09,0,0,"G","","CTT","","","mv_par10","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"11","Tipo lancamentos    ","","","mv_chb","N",01,0,0,"C","","   ","","","mv_par11","Alterados","","","","Incluidos","","","Nao Incluidos","","","Todos","","","","","",{"",""},{},{})
PutSx1(_cPerg,"12","Gera planilha Excel?","","","mv_chc","N",01,0,0,"C","","   ","","","mv_par12","Sim","","","","Nao","","","","","","","","","","","",{"",""},{},{})
*-----------------*
*Cristiane - 04/11/09 *
*-----------------*
PutSx1(_cPerg,"13","Filial de  ?"        ,"","","MV_CHD","C",2,0,0,"G","","","","","MV_PAR13","","","","","","","","","","","","","","","","",{},{},{})
PutSx1(_cPerg,"14","Filial ate ?"        ,"","","MV_CHE","C",2,0,0,"G","","","","","MV_PAR14","","","","","","","","","","","","","","","","",{},{},{})
*-----------------*

*-----------------*
*J.Castaldi - 17/05/10 *
*-----------------*

PutSx1(_cPerg,"15","Moedas     ?"        ,"","","mv_chF","N",01,0,0,"C","","   ","","","MV_PAR15","Especifica","","","","Todas","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"16","Qual Moeda ?"        ,"","","MV_CHG","C",02,0,0,"G","","CTO","","","MV_PAR16","","","","","","","","","","","","","","","","",{},{},{})
*-----------------*

Return (.t.)