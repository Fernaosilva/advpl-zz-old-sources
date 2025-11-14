#INCLUDE "TOPCONN.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ XESTR02 ³ Autor ³ Eduardo Arcieri        ³ Data ³17.02.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Simulacao de Necessidades                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padrao para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ OS ³Motivo da Alteracao                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Eduardo Arc ³17/02/04³1182³Atualizacao AP6 com Top connect e SLQ Server³±±
±±³            ³        ³    ³                                            ³±±
±±³            ³        ³    ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function XESTR02_()

SetPrvt("CDESC1,CDESC2,CDESC3,CSTRING,TAMANHO")
SetPrvt("NOMEPROG,ARETURN,CPERG,TITULO")
SetPrvt("NLASTKEY,CBTXT,CBCONT")
SetPrvt("LI,WNREL,CABEC1,CABEC2")
SetPrvt("_DESCRICAO,M_PAG")
SetPrvt("cArqTemp, c1ViewTemp, aEstoque, aSimula,aEstrutura" )

// Define Variaveis
cDesc1     := "Simula necessidade de componentes de Ordem de Producao"
cDesc2     := ""
cDesc3     := ""
cString    := "SB1"
tamanho    := "M"
nomeprog   := "XESTR02"
aReturn    := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
cPerg      := "ESTR02_   "
titulo     := "Listagem de simulacao de necessidade de componentes"
nLastKey   := 0

// Variaveis utilizadas para Impressao do Cabecalho e Rodape
cbtxt      := Space(10)
cbcont     := 00
li         := 80
wnrel      := "RESTR02"
cabec1     := ""
cabec2     := ""
M_PAG      := 1

// Inicializa parametros do processamento

dbSelectArea("SX1")
dbSetOrder(1)
dbGotop()
if !dbseek(cPerg)
   AjustaSX1()
Endif

Pergunte(cPerg,.T.)

// forma nova de perguntas
// Parametros do relatorio
// mv_par01:    Codigo da Peca
// mv_par02:	Revisao de estrutura
// mv_par03:    Quantidade a ser simulada para producao
// mv_par04:    Nivel da estrutura que sera exibido
// mv_par05:    Exibe apenas componentes em falta
// mv_par06:    Almoxarifado
// mv_par07:    Tipo Material 1-importa. 2-nacional  3-Ambos


// forma antiga de perguntas
// Parametros do relatorio
// mv_par01:    Codigo da Peca
// mv_par02:    Quantidade a ser simulada para producao
// mv_par03:    Nivel da estrutura que sera exibido
// mv_par04:    Exibe apenas componentes em falta
// mv_par05:    Almoxarifado
// mv_par06:    Tipo Material 1-importa. 2-nacional  3-Ambos

// Inicializa o processo de impressao

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,,Tamanho,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

aEstoque := {}

aSimula  := {}

Processa({||fColeta() })

RptStatus({||fImprime()})

Set Device To Screen
if aReturn[5] == 1
   Set Printer TO
   dbcommitAll()
   ourspool(wnrel)
endif

ms_flush()


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fImprime   ³ Autor ³ Eduardo Arcieri     ³ Data ³17.02.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
/*/
Static function fColeta()
nEstru    := 0
aEstrutura := {}
aEstrutura := Estrut(MV_par01)
mv_par01   := Alltrim(mv_par01)
nSequencial:= 1

c1ViewTemp:= "VIEW_RESTR02_INICIAL_"+SUBS(TIME(),4,2)+SUBS(TIME(),7,2)
_cQueryVW := "CREATE VIEW "+c1ViewTemp
_cQueryVW += " AS "
//INICIO
_cQueryVW += "SELECT G1_NIV        AS NIVEL, "
_cQueryVW += "       '"+mv_par01+"'      AS PRODUTO, "
_cQueryVW += "       SG1.G1_COD    AS PROD_BASE, "
_cQueryVW += "       SG1.G1_COMP   AS COMPONENTE, "
_cQueryVW += "       SG1.G1_QUANT  AS QTDE_BASE, "
_cQueryVW += "       SB1.B1_TIPO   AS TIPO, "
_cQueryVW += "       SB1.B1_DESC   AS DESCRICAO, "
_cQueryVW += "       SB1.B1_UM     AS UNIDADE, "
_cQueryVW += "       SB1.B1_ORIGEM AS ORIGEM, " 
_cQueryVW += "       "+STR(nSEQUENCIAL)+" AS SEQUENCIAL " 
_cQueryVW += "FROM "+retsqlname("SG1")+" SG1 "
_cQueryVW += "INNER JOIN "+retsqlname("SB1")+" SB1 ON (SB1.B1_COD = SG1.G1_COMP AND SB1.D_E_L_E_T_ <> '*' AND SB1.B1_FILIAL = '"+xFILIAL("SB1")+"') "  //cFILANT
_cQueryVW += "WHERE SG1.D_E_L_E_T_ <> '*' AND SG1.G1_COD LIKE '"+mv_par01+"' "
if !empty(mv_par02)
	_cQueryVW += "and SG1.G1_REVINI <= '"+mv_par02+"' and SG1.G1_REVFIM >= '"+mv_par02+"' "
endif
//FIM

// Formacao de Codigo p/ View
//INICIO
_cQuery := "SELECT SG1.G1_COMP  AS COMPONENTE, "
_cQuery += "       SB1.B1_TIPO  	AS TIPO, "
_cQuery += "       SB1.B1_REVATU  	AS REVISAO "
_cQuery += "FROM "+retsqlname("SG1")+" SG1 "
_cQuery += "INNER JOIN "+retsqlname("SB1")+" SB1 ON (SB1.B1_COD = SG1.G1_COMP AND SB1.D_E_L_E_T_ <> '*' AND SB1.B1_FILIAL = '"+xFILIAL("SB1")+"') "  //cFILANT
_cQuery += "WHERE SG1.D_E_L_E_T_ <> '*' AND SG1.G1_COD LIKE '"+mv_par01+"' "
_cQuery += " AND (SB1.B1_TIPO = 'PI' OR SB1.B1_TIPO = 'PA') "
//FIM

cArqTemp:= "SEL_RESTR02_INICIAL_"+SUBS(TIME(),4,2)+SUBS(TIME(),7,2)
TCQUERY _cQuery ALIAS &cArqTemp NEW
dbSelectArea(cArqTemp) //Result Set de Query com dados de movimentacao ja pre-compilados
dbgotop()

aPIs := {}
While !Eof()
//    If TIPO = "PI"
       AADD(aPIs, {Alltrim(COMPONENTE),REVISAO, .T.} )
//    Endif
    dbSkip()
Enddo       
dbCloseArea()

If !Empty(aPIs)
   lContinua := .T.
   nInicio   := 1
   While lContinua
       lContinua := .F.
       For I := nInicio To Len(aPIs)
          If aPIs[I,3]
             nInicio := I
             aPIs[I,3] := .F.
             lContinua := .T.
             nSEQUENCIAL := I + 1
             //INICIO
             _cQueryVW += " UNION "
             _cQueryVW += "SELECT G1_NIV       AS NIVEL, "
             _cQueryVW += "       '"+mv_par01+"'      AS PRODUTO, "
             _cQueryVW += "       SG1.G1_COD   AS PROD_BASE, "
             _cQueryVW += "       SG1.G1_COMP  AS COMPONENTE, "
             _cQueryVW += "       SG1.G1_QUANT AS QTDE_BASE, "
             _cQueryVW += "       SB1.B1_TIPO  AS TIPO, "
             _cQueryVW += "       SB1.B1_DESC  AS DESCRICAO, "
             _cQueryVW += "       SB1.B1_UM    AS UNIDADE, "
             _cQueryVW += "       SB1.B1_ORIGEM AS ORIGEM, "
             _cQueryVW += "       "+STR(nSEQUENCIAL)+" AS SEQUENCIAL "              
             _cQueryVW += "FROM "+retsqlname("SG1")+" SG1 "
             _cQueryVW += "INNER JOIN "+retsqlname("SB1")+" SB1 ON (SB1.B1_COD = SG1.G1_COMP AND SB1.D_E_L_E_T_ <> '*' AND SB1.B1_FILIAL = '"+xFILIAL("SB1")+"') "  //cFILANT
             _cQueryVW += "WHERE SG1.D_E_L_E_T_ <> '*' AND SG1.G1_COD LIKE '"+aPIs[I,1]+"' "
             if !empty(aPIs[I,2])
	             _cQueryVW += "and SG1.G1_REVINI <= '"+aPIs[I,2]+"' and SG1.G1_REVFIM >= '"+aPIs[I,2]+"' "
	         endif
             // FIM
             //aPIs[I,1] INICIO
             _cQuery := "SELECT SG1.G1_COMP  AS COMPONENTE, "
             _cQuery += "       SB1.B1_TIPO  AS TIPO, "
             _cQuery += "       SB1.B1_REVATU  	AS REVISAO "
             _cQuery += "FROM "+retsqlname("SG1")+" SG1 "
             _cQuery += "INNER JOIN "+retsqlname("SB1")+" SB1 ON (SB1.B1_COD = SG1.G1_COMP AND SB1.D_E_L_E_T_ <> '*' AND SB1.B1_FILIAL = '"+xFILIAL("SB1")+"') "  //cFILANT
             _cQuery += "WHERE SG1.D_E_L_E_T_ <> '*' AND SG1.G1_COD LIKE '"+aPIs[I,1]+"' "
             _cQuery += " AND (SB1.B1_TIPO = 'PI' OR  SB1.B1_TIPO = 'PA') "
             //aPIs[I,1] FIM
             cArqTemp:= "SEL_RESTR02_COLETA_"+SUBS(TIME(),4,2)+SUBS(TIME(),7,2)
             TCQUERY _cQuery ALIAS &cArqTemp NEW
             dbSelectArea(cArqTemp) //Result Set de Query com dados de movimentacao ja pre-compilados
             dbgotop()
             While !Eof()
               //  If TIPO = "PI"
                    AADD(aPIs, {Alltrim(COMPONENTE),Revisao, .T.} )
               //  Endif
                 dbSkip()
             Enddo       
             dbCloseArea()
             Exit
          Endif   
       Next      
   Enddo
Endif

//CRIACAO DA VIEW COM TODA A COMPOSICAO DE PIs DA ESTRUTURA
nRetorno := TCSQLExec(_cQueryVW)

If nRetorno <> 0
   Alert("Nao existem dados para os parametros especificados !")
   Return
Endif
                                     

//RESULT SET FINAL PARA RELATORIO DE SIMULACAO DE NECESSIDADES
_cQuery := "SELECT VRT.*, "
_cQuery += "       SB1.B1_DESC                                   AS DESCRICAO_PROD, "
_cQuery += "       SB1.B1_UM                                     AS UNIDADE_PROD, "
_cQuery += "       (VRT.QTDE_BASE * "+STR(mv_par03)+")           AS NECESSIDADE, "
_cQuery += "       CASE "
_cQuery += "          WHEN SB2.B2_QATU IS NULL THEN 0 "
_cQuery += "          ELSE (SB2.B2_QATU-SB2.B2_QEMP)
_cQuery += "       END                                           AS DISPONIBILIDADE, "
_cQuery += "       CASE "
_cQuery += "          WHEN (VRT.QTDE_BASE * "+STR(mv_par03)+") <= (SB2.B2_QATU-SB2.B2_QEMP) THEN 0 "
_cQuery += "          WHEN (VRT.QTDE_BASE * "+STR(mv_par03)+") >  (SB2.B2_QATU-SB2.B2_QEMP) THEN (VRT.QTDE_BASE * "+STR(mv_par03)+") - (SB2.B2_QATU-SB2.B2_QEMP) "
_cQuery += "       END                                           AS FALTA, "
_cQuery += "       SB2.B2_SALPEDI                                AS PREVISAO "
_cQuery += "FROM "+c1ViewTemp+" VRT " 
_cQuery += " INNER JOIN "+retsqlname("SB1")+" SB1 ON (SB1.B1_COD = PRODUTO AND SB1.D_E_L_E_T_ <> '*' AND SB1.B1_FILIAL = '"+xFILIAL("SB1")+"') "  //cFILANT
_cQuery += " LEFT  JOIN "+retsqlname("SB2")+" SB2 ON (SB2.B2_COD = COMPONENTE AND SB2.B2_LOCAL = '"+mv_par06+"' AND SB2.D_E_L_E_T_ <> '*' AND SB2.B2_FILIAL = '"+xFILIAL("SB2")+"') "  //cFILANT
//_cQuery += " WHERE NIVEL <= "+STRZERO(mv_par04,2)
//_cQuery += Iif(MV_Par05 == 1, " AND   (QTDE_BASE * "+STR(mv_par03)+") - (SB2.B2_QATU-SB2.B2_QEMP) > 0 ", "")
_cQuery += Iif(MV_Par07 == 1, " WHERE (ORIGEM = '1' OR ORIGEM = '4') ", Iif(MV_Par07 == 2, " WHERE (ORIGEM <> '1') AND (ORIGEM <> '4') ",""))   //Iif(MV_Par07 == 1, " AND   (ORIGEM = '1' OR ORIGEM = '4')", Iif(MV_Par07 == 2, " AND   (ORIGEM <> '1') AND (ORIGEM <> '4')",""))
_cQuery += " ORDER BY NIVEL DESC, PRODUTO, PROD_BASE, COMPONENTE "

cArqTemp:= "SEL_RESTR02_RELATORIO_"+SUBS(TIME(),4,2)+SUBS(TIME(),7,2)
TCQUERY _cQuery ALIAS &cArqTemp NEW
dbSelectArea(cArqTemp) //Result Set de Query com dados de movimentacao ja pre-compilados
dbgotop()
_descricao := DESCRICAO_PROD + " - " + UNIDADE_PROD
dbCloseArea()


//SALDOS EM ESTOQUE
//RESULT SET FINAL PARA RELATORIO DE SIMULACAO DE NECESSIDADES
_cQuery := "SELECT DISTINCT COMPONENTE, "
_cQuery += "                CASE WHEN SB2.B2_QATU IS NULL THEN 0 ELSE SB2.B2_QATU-SB2.B2_QEMP END AS B2_SALDO, "
_cQuery += "                CASE WHEN SB2.B2_SALPEDI IS NULL THEN 0 ELSE SB2.B2_SALPEDI       END AS B2_SALPEDI, "
_cQuery += "                CASE WHEN SB2.B2_NAOCLAS IS NULL THEN 0 ELSE SB2.B2_NAOCLAS       END AS B2_NAOCLAS,  "
_cQuery += "                SB1.B1_DESC                AS DESCRICAO,  "
_cQuery += "                SB1.B1_UM                  AS UNIDADE,  "
_cQuery += "                SB1.B1_TIPO                AS TIPO  "
_cQuery += "FROM "+c1ViewTemp+" VRT " 
_cQuery += " INNER JOIN "+retsqlname("SB1")+" SB1 ON (SB1.B1_COD = COMPONENTE AND SB1.D_E_L_E_T_ <> '*' AND SB1.B1_FILIAL = '"+xFILIAL("SB1")+"') "  //cFILANT
_cQuery += " LEFT  JOIN "+retsqlname("SB2")+" SB2 ON (SB2.B2_COD = COMPONENTE AND SB2.B2_LOCAL = '"+mv_par06+"' AND SB2.D_E_L_E_T_ <> '*' AND SB2.B2_FILIAL = '"+xFILIAL("SB2")+"') "  //cFILANT
_cQuery += Iif(MV_Par07 == 1, " AND   (ORIGEM = '1' OR ORIGEM = '4')", Iif(MV_Par07 == 2, " AND   (ORIGEM <> '1') AND (ORIGEM <> '4')",""))
_cQuery += " ORDER BY COMPONENTE "
cArqTemp:= "SEL_RESTR02_RELATORIO_SALDO_DISPONIVEL_"+SUBS(TIME(),4,2)+SUBS(TIME(),7,2)

TCQUERY _cQuery ALIAS &cArqTemp NEW

dbSelectArea(cArqTemp) //Result Set de Query com dados de movimentacao ja pre-compilados
dbgotop()
While !Eof()
    
    AADD( aEstoque, {	COMPONENTE,;
						B2_SALDO,;
						B2_SALPEDI,;
						B2_NAOCLAS,;
						DESCRICAO,;
						UNIDADE,;
						TIPO} )      
    
    dbSkip()
    
Enddo
dbCloseArea()


//Carregando Simulacao
ProcRegua(Len(aEstrutura))

For I := Len(aEstrutura) to 1 Step -1

    If aEstrutura[I,1] <= mv_par04
       nPos := 0
       nPos := ASCAN(aEstoque, {|aVal| aVal[1] == aEstrutura[I,3]})
       /*
       If nPos == 0
          AADD(aEstoque, {	aEstrutura[I,3],;          //Componente
							0,;                        //Saldo Disponivel
							0,;                        //Saldo em Pedido de Compra
							0,;                        //Saldo a Classificar
							"",;                       //Descricao
							"",;                       //UNIDADE 
							""})                      //Tipo          
       Endif     
       */
       xNecessidade := aEstrutura[I,4] * mv_par03

       AADD(aSimula, {	StrZero(aEstrutura[I,1],2),;                      //Nivel
						SUBSTR(aEstrutura[I,3], 1,15),;                   //Componente
						SUBSTR(Iif(nPos==0,"",aEstoque[nPos,5]) , 1,34),; //Descricao
						SUBSTR(Iif(nPos==0,"",aEstoque[nPos,6]) , 1, 2),; //Unidade
						SUBSTR(Iif(nPos==0,"",aEstoque[nPos,7]) , 1, 2),; //Tipo
						xNecessidade,;                                    //Necessidade
						Iif(nPos == 0, 0, aEstoque[nPos,2]),;             //DISPONIBILIDADE;
						Iif(nPos == 0,xNECESSIDADE, Iif(aEstoque[nPos,2]-xNECESSIDADE < 0, (aEstoque[nPos,2]-xNECESSIDADE)*(-1), 0) ),;    //FALTA;
						Iif(nPos == 0, 0, Iif(aEstoque[nPos,3]<0,0,aEstoque[nPos,3])),;                                                    //Saldo em Pedido de Compras
						Iif(nPos == 0, 0, Iif(aEstoque[nPos,4]<0,0,aEstoque[nPos,4])) })                                                  //Saldo a Classificar

       If nPos <> 0
          aEstoque[nPos,2] := aEstoque[nPos,2] - xNECESSIDADE
          aEstoque[nPos,3] := aEstoque[nPos,3] - xNECESSIDADE
          aEstoque[nPos,4] := aEstoque[nPos,4] - xNECESSIDADE
       Endif
          
    Endif
    
    IncProc()       

Next

nRetorno := TCSQLExec("DROP VIEW "+c1ViewTemp)

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fImprime   ³ Autor ³ Eduardo Arcieri     ³ Data ³17.02.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
/*/
Static function fImprime()

li:= 80
SetRegua(len(aSimula))

For I := Len(aSimula) To 1 Step -1

    If li > 56
       x1Cabec()
       li++
    Endif

    li++
    @ li, 000 PSay aSimula[I,1]
    @ li, 004 PSay aSimula[I,2]
    @ li, 021 PSay aSimula[I,3]+"|"
    @ li, 056 PSay aSimula[I,4]+"|"
    @ li, 059 PSay aSimula[I,5]+"|"
    @ li, 062 PSay TRANSFORM(aSimula[I,6] ,"@E 999999.999999")+"|"
    @ li, 076 PSay TRANSFORM(aSimula[I,7] ,"@E 999999.999999")+"|"
    @ li, 090 PSay TRANSFORM(aSimula[I,8] ,"@E 999999.999999")+"|"
    @ li, 104 PSay TRANSFORM(aSimula[I,9] ,"@E 999999.999999")+"|"
    @ li, 118 PSay TRANSFORM(aSimula[I,10],"@E 999999.999999")

    Incregua()

Next

Roda(cbcont,cbtxt,tamanho)

Return


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fImprime   ³ Autor ³ Eduardo Arcieri     ³ Data ³ 06.01.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
/*/

Static Function x1Cabec()

cabec(titulo, cabec1, cabec2, nomeprog, tamanho)
li := 07
@ li , 00 PSAY REPLICATE("*",133)

li++
@ li , 00 PSAY "Codigo ....................: " + mv_par01 +  "           Descricao.........: "+_descricao

li++
@ li , 00 PSAY "Quantidade a ser Produzida : " + Transfor(mv_par03,'@E 99999999.9999')

li++
li++
@ li , 00 PSAY "Nivel da estrutura exibido : " + StrZero(mv_par04,2) + "                         Exibe apenas falta:"+ If(mv_par05 == 1," Sim"," Nao")

li++
@ li , 00 PSAY "Tipo Material............. : " + Iif(mv_par07 == 1,"Importado ",Iif(mv_par07 == 1,"Nacional  ","Ambos     ")) +  "                 Almoxarifado......: "+ mv_par06

li++
@ li , 00 PSAY replicate("*",133)

li++
@ li , 00 PSAY "NV  Componente       Descricao                          |UN|Tp|  Necessidade|   Disponivel|        Falta|     Previsao|Sld.a Classif"
//               XX  123456789012345  1234567890123456789012345678901234|XX|XX|999999.999999|999999.999999|999999.999999|999999.999999|999999.999999
//                         1         2         3         4         5         6         7         8         9        10        11        12        13                      
//               01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789

++li
@li  , 00 PSAY replicate("*",133)

++li

return





////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function AjustaSX1()

Local cAlias := alias()
Local aPerg  := {}
Local nI
Local nPerg
//            1     2                      3                       4                        5         6   7   8  9  10   11   12          13          14  15  16  17   18          19  20  21  22   23       24  25  26  27   28           29  30  31  32  33  34  35  36  37        38

aadd(aPerg, {"01", "Produto            ?", "Produto  ?          ", "Produto  ?          ", "mv_pa1", "C", 15, 0, 0, "G", "", "mv_par01", "         ", "", "", "", "", "         ", "", "", "", "", "      ", "", "", "", "", "          ", "", "", "", "", "", "", "", "", "SB1REV", ""})
aadd(aPerg, {"02", "Revisao estrutura  ?", "Revisao estrutura  ?", "Revisao estrutura  ?", "mv_pa2", "C",  3, 0, 0, "G", "", "mv_par02", "         ", "", "", "", "", "         ", "", "", "", "", "      ", "", "", "", "", "          ", "", "", "", "", "", "", "", "", "SG5   ", ""})
aadd(aPerg, {"03", "Quant. p/Simulacao ?", "Quant. p/Simulacao ?", "Quant. p/Simulacao ?", "mv_pa3", "N", 12, 6, 0, "G", "", "mv_par03", "         ", "", "", "", "", "         ", "", "", "", "", "      ", "", "", "", "", "          ", "", "", "", "", "", "", "", "", "      ", ""})
aadd(aPerg, {"04", "Ate Nivel          ?", "Ate Nivel          ?", "Ate Nivel          ?", "mv_pa4", "N",  2, 0, 0, "G", "", "mv_par04", "         ", "", "", "", "", "         ", "", "", "", "", "      ", "", "", "", "", "          ", "", "", "", "", "", "", "", "", "      ", ""})
aadd(aPerg, {"05", "Exibe apenas falta ?", "Exibe apenas falta ?", "Exibe apenas falta ?", "mv_pa5", "N",  1, 0, 0, "C", "", "mv_par05", "Sim"      , "", "", "", "", "Nao"      , "", "", "", "", "      ", "", "", "", "", "          ", "", "", "", "", "", "", "", "", "      ", ""})
aadd(aPerg, {"06", "Almoxarifado       ?", "Almoxarifado       ?", "Almoxarifado       ?", "mv_pa6", "C",  2, 0, 0, "G", "", "mv_par06", "         ", "", "", "", "", "         ", "", "", "", "", "      ", "", "", "", "", "          ", "", "", "", "", "", "", "", "", "      ", ""})
aadd(aPerg, {"07", "Tipo de Materiais  ?", "Tipo de Materiais  ?", "Tipo de Materiais  ?", "mv_pa6", "N",  1, 0, 0, "C", "", "mv_par07", "Importado", "", "", "", "", "Nacional" , "", "", "", "", "Ambos" , "", "", "", "", "          ", "", "", "", "", "", "", "", "", "      ", ""})

nPerg := len(aPerg)

dbSelectArea("SX1")
dbSetOrder(1)
dbGotop()
for nI := 1 to nPerg
    dbSelectArea("SX1")
    dbSetOrder(1)
    dbGotop()
	if ! dbseek(cPerg + aPerg[nI][1])
		reclock("SX1", .T.)
		SX1->X1_GRUPO   := cPerg
		SX1->X1_ORDEM   := aPerg[nI][1]
		SX1->X1_PERGUNT := aPerg[nI][2]
		SX1->X1_PERSPA  := aPerg[nI][3]
		SX1->X1_PERENG  := aPerg[nI][4]
		SX1->X1_VARIAVL := aPerg[nI][5]
		SX1->X1_TIPO    := aPerg[nI][6]
		SX1->X1_TAMANHO := aPerg[nI][7]
		SX1->X1_DECIMAL := aPerg[nI][8]
		SX1->X1_PRESEL  := aPerg[nI][9]
		SX1->X1_GSC     := aPerg[nI][10]
		SX1->X1_VALID   := aPerg[nI][11]
		SX1->X1_VAR01   := aPerg[nI][12]
		SX1->X1_DEF01   := aPerg[nI][13]
		SX1->X1_DEFSPA1 := aPerg[nI][14]
		SX1->X1_DEFENG1 := aPerg[nI][15]
		SX1->X1_CNT01   := aPerg[nI][16]
		SX1->X1_VAR02   := aPerg[nI][17]
		SX1->X1_DEF02   := aPerg[nI][18]
		SX1->X1_DEFSPA2 := aPerg[nI][19]
		SX1->X1_DEFENG2 := aPerg[nI][20]
		SX1->X1_CNT02   := aPerg[nI][21]
		SX1->X1_VAR03   := aPerg[nI][22]
		SX1->X1_DEF03   := aPerg[nI][23]
		SX1->X1_DEFSPA3 := aPerg[nI][24]
		SX1->X1_DEFENG3 := aPerg[nI][25]
		SX1->X1_CNT03   := aPerg[nI][26]
		SX1->X1_VAR04   := aPerg[nI][27]
		SX1->X1_DEF04   := aPerg[nI][28]
		SX1->X1_DEFSPA4 := aPerg[nI][29]
		SX1->X1_DEFENG4 := aPerg[nI][30]
		SX1->X1_CNT04   := aPerg[nI][31]
		SX1->X1_VAR05   := aPerg[nI][32]
		SX1->X1_DEF05   := aPerg[nI][33]
		SX1->X1_DEFSPA5 := aPerg[nI][34]
		SX1->X1_DEFENG5 := aPerg[nI][35]
		SX1->X1_CNT05   := aPerg[nI][36]
		SX1->X1_F3      := aPerg[nI][37]
		SX1->X1_GRPSXG  := aPerg[nI][38]
		msunlock()
	endif
next nI

dbSelectArea(cAlias)

return